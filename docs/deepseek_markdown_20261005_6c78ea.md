# ULTRASONIC-433 — MOTOR FINAL CERTIFICADO
## Documento Autocontenido para Ejecución Directa en Termux / Linux / macOS

Señal AM ultrasónica:
- Portadora: 40,000 Hz
- Modulación: 433 Hz (índice 0.80)
- Sample rate: 96,000 Hz (Nyquist 48,000 Hz)
- Duración: 1200 s
- Formato: WAV PCM mono 16-bit little-endian
- Componentes espectrales esperadas: 39,567 / 40,000 / 40,433 Hz

Hardening: sandbox CWE-22 con `dir_fd` y fallback portable, escritura atómica con `fsync`, `writeframes` (no `writeframesraw`), verificación espectral con umbral de magnitud + simetría de sidebands, SHA-256 doble.

---

## 1. CÓDIGO FUENTE COMPLETO

Guardar como `ultra433.py`:

```python
#!/usr/bin/env python3
from __future__ import annotations

import argparse
import hashlib
import os
import shutil
import stat
import sys
import tempfile
import wave
from pathlib import Path
from typing import Final, Optional

import numpy as np


SAMPLE_RATE: Final[int] = 96_000
CARRIER_HZ: Final[float] = 40_000.0
MODULATION_HZ: Final[float] = 433.0
MODULATION_INDEX: Final[float] = 0.80
DURATION_SECONDS: Final[float] = 1_200.0
RAMP_SECONDS: Final[float] = 1.0
CHUNK_FRAMES: Final[int] = 16_384
PCM_MAX: Final[float] = 32_767.0
WAV_HEADER_BYTES: Final[int] = 44

SPECTRUM_SAMPLES: Final[int] = 1_048_576
SPECTRUM_TOLERANCE_HZ: Final[float] = 50.0
MIN_SIDEBAND_TO_CARRIER_RATIO: Final[float] = 0.10
MIN_PEAK_RATIO_TO_GLOBAL_WINDOW_MAX: Final[float] = 0.01
MAX_SIDEBAND_ASYMMETRY_RATIO: Final[float] = 0.30
DISK_SAFETY_MARGIN_BYTES: Final[int] = 16 * 1024 * 1024


class Config:
    __slots__ = (
        "sample_rate",
        "carrier_hz",
        "modulation_hz",
        "modulation_index",
        "duration_seconds",
        "ramp_seconds",
        "chunk_frames",
    )

    def __init__(
        self,
        *,
        sample_rate: int = SAMPLE_RATE,
        carrier_hz: float = CARRIER_HZ,
        modulation_hz: float = MODULATION_HZ,
        modulation_index: float = MODULATION_INDEX,
        duration_seconds: float = DURATION_SECONDS,
        ramp_seconds: float = RAMP_SECONDS,
        chunk_frames: int = CHUNK_FRAMES,
    ) -> None:
        if sample_rate <= 0:
            raise ValueError("sample_rate debe ser > 0")
        if carrier_hz <= 0.0:
            raise ValueError("carrier_hz debe ser > 0")
        if modulation_hz <= 0.0:
            raise ValueError("modulation_hz debe ser > 0")
        if not 0.0 <= modulation_index <= 1.0:
            raise ValueError("modulation_index debe estar en [0, 1]")
        if duration_seconds <= 0.0:
            raise ValueError("duration_seconds debe ser > 0")
        if ramp_seconds < 0.0:
            raise ValueError("ramp_seconds debe ser >= 0")
        if chunk_frames <= 0:
            raise ValueError("chunk_frames debe ser > 0")

        nyquist = sample_rate / 2.0
        upper = carrier_hz + modulation_hz
        lower = carrier_hz - modulation_hz

        if lower <= 0.0:
            raise ValueError("La sideband inferior cae fuera del dominio positivo")
        if upper >= nyquist:
            raise ValueError(
                f"Upper sideband {upper:.3f} Hz >= Nyquist {nyquist:.3f} Hz"
            )

        total_frames = int(round(duration_seconds * sample_rate))
        if total_frames <= 0:
            raise ValueError("La duración produce 0 frames")

        ramp_frames = int(round(ramp_seconds * sample_rate))
        if ramp_frames * 2 > total_frames:
            raise ValueError(
                "La suma de ataque y release no puede superar la duración total"
            )

        self.sample_rate = int(sample_rate)
        self.carrier_hz = float(carrier_hz)
        self.modulation_hz = float(modulation_hz)
        self.modulation_index = float(modulation_index)
        self.duration_seconds = float(total_frames) / float(sample_rate)
        self.ramp_seconds = float(ramp_seconds)
        self.chunk_frames = int(chunk_frames)

    @property
    def total_frames(self) -> int:
        return int(round(self.duration_seconds * self.sample_rate))

    @property
    def ramp_frames(self) -> int:
        return int(round(self.ramp_seconds * self.sample_rate))

    @property
    def expected_file_bytes(self) -> int:
        return WAV_HEADER_BYTES + self.total_frames * 2

    @property
    def sidebands_hz(self) -> tuple[float, float, float]:
        return (
            self.carrier_hz - self.modulation_hz,
            self.carrier_hz,
            self.carrier_hz + self.modulation_hz,
        )


def secure_output_path(
    raw_path: str,
    base_dir: Optional[Path] = None,
) -> Path:
    """Confinamiento CWE-22 con rechazo de componentes simbólicos conocidos."""
    if not raw_path:
        raise ValueError("Ruta de salida vacía")
    if "\x00" in raw_path:
        raise ValueError("Null byte detectado")

    sandbox_root = (
        (base_dir if base_dir is not None else Path.cwd()).expanduser().resolve()
    )
    sandbox_root.mkdir(parents=True, exist_ok=True)

    path = Path(raw_path).expanduser()

    try:
        resolved = path.resolve() if path.is_absolute() else (sandbox_root / path).resolve()
    except RuntimeError as exc:
        raise PermissionError("Bucle simbólico detectado en la ruta") from exc

    try:
        relative = resolved.relative_to(sandbox_root)
    except ValueError as exc:
        raise PermissionError(
            f"Escape de sandbox bloqueado (CWE-22): "
            f"'{raw_path}' fuera de '{sandbox_root}'"
        ) from exc

    if not resolved.name:
        raise ValueError("La salida no puede ser un directorio")
    if resolved.suffix.lower() != ".wav":
        raise ValueError(
            f"Extensión inválida: '{resolved.suffix}' (requerido .wav)"
        )

    parent_relative = relative.parts[:-1]
    current = sandbox_root

    for component in parent_relative:
        current = current / component
        if current.exists() and current.is_symlink():
            raise PermissionError(
                f"Componente simbólico prohibido en la ruta: '{current}'"
            )

    resolved.parent.mkdir(parents=True, exist_ok=True)

    current = sandbox_root
    for component in parent_relative:
        current = current / component
        if current.is_symlink():
            raise PermissionError(
                f"Componente simbólico prohibido en la ruta: '{current}'"
            )

    if resolved.exists() and resolved.is_symlink():
        raise PermissionError(
            f"Enlace simbólico prohibido: '{resolved}'"
        )

    return resolved


def _open_parent_dir(path: Path) -> Optional[int]:
    """Abre el directorio padre con O_NOFOLLOW si es posible. Retorna None si
    la plataforma no soporta dir_fd (Windows, WASI, algunos Android)."""
    if not hasattr(os, "O_DIRECTORY"):
        return None

    flags = os.O_RDONLY | os.O_DIRECTORY
    flags |= getattr(os, "O_NOFOLLOW", 0)

    try:
        return os.open(str(path.parent), flags)
    except (OSError, NotImplementedError, TypeError):
        return None


def disk_preflight(path: Path, expected_bytes: int) -> None:
    """Comprueba espacio para temporal + posible archivo existente."""
    usage = shutil.disk_usage(path.parent)
    existing = 0

    try:
        existing = path.stat().st_size if path.exists() else 0
    except OSError:
        existing = 0

    required = expected_bytes + existing + DISK_SAFETY_MARGIN_BYTES

    if usage.free < required:
        raise OSError(
            f"Espacio insuficiente: libre={usage.free:,} bytes, "
            f"requerido≈{required:,} bytes"
        )


def _smoothstep_attack_release(
    start_frame: int,
    n: int,
    total_frames: int,
    ramp_frames: int,
) -> np.ndarray:
    """Envolvente completamente vectorizada para un chunk."""
    envelope = np.ones(n, dtype=np.float64)

    if ramp_frames <= 0:
        return envelope

    absolute_frames = np.arange(
        start_frame,
        start_frame + n,
        dtype=np.float64,
    )

    attack_mask = absolute_frames < float(ramp_frames)
    if np.any(attack_mask):
        ax = absolute_frames[attack_mask] / float(ramp_frames)
        envelope[attack_mask] = ax * ax * (3.0 - 2.0 * ax)

    tail_start = total_frames - ramp_frames
    release_mask = absolute_frames >= float(tail_start)
    if np.any(release_mask):
        rx = np.clip(
            (
                float(total_frames - 1)
                - absolute_frames[release_mask]
            ) / float(ramp_frames),
            0.0,
            1.0,
        )
        envelope[release_mask] = rx * rx * (3.0 - 2.0 * rx)

    return envelope


def synthesize_chunk(
    start_frame: int,
    n: int,
    config: Config,
) -> np.ndarray:
    """Genera un chunk PCM16 mono sin estado global ni fase acumulativa."""
    frame_index = np.arange(
        start_frame,
        start_frame + n,
        dtype=np.float64,
    )

    time_s = frame_index / float(config.sample_rate)

    carrier = np.sin(
        2.0 * np.pi * config.carrier_hz * time_s
    )

    modulator = np.sin(
        2.0 * np.pi * config.modulation_hz * time_s
    )

    am = (
        1.0 + config.modulation_index * modulator
    ) * carrier

    envelope = _smoothstep_attack_release(
        start_frame=start_frame,
        n=n,
        total_frames=config.total_frames,
        ramp_frames=config.ramp_frames,
    )

    normalized = (
        am
        * envelope
        / (1.0 + config.modulation_index)
    )

    pcm = np.rint(
        np.clip(normalized, -1.0, 1.0) * PCM_MAX
    ).astype(np.int16)

    return pcm


def sha256_file(path: Path, block_size: int = 1 << 20) -> str:
    digest = hashlib.sha256()

    with path.open("rb") as handle:
        while True:
            block = handle.read(block_size)
            if not block:
                break
            digest.update(block)

    return digest.hexdigest()


def _write_and_fsync_wave(
    temp_path: Path,
    config: Config,
) -> str:
    pcm_digest = hashlib.sha256()

    with wave.open(str(temp_path), "wb") as wav:
        wav.setnchannels(1)
        wav.setsampwidth(2)
        wav.setframerate(config.sample_rate)
        wav.setcomptype("NONE", "not compressed")

        frames_written = 0

        while frames_written < config.total_frames:
            n = min(
                config.chunk_frames,
                config.total_frames - frames_written,
            )

            pcm = synthesize_chunk(
                start_frame=frames_written,
                n=n,
                config=config,
            )

            raw = pcm.tobytes(order="C")
            pcm_digest.update(raw)
            wav.writeframes(raw)

            frames_written += n

    fd = os.open(str(temp_path), os.O_RDONLY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)

    return pcm_digest.hexdigest()


def _atomic_replace_portable(
    temp_path: Path,
    output: Path,
    parent_fd: Optional[int],
) -> None:
    """Publicación atómica con fallback portable si dir_fd no está disponible."""
    if parent_fd is not None and hasattr(os, "O_DIRECTORY"):
        try:
            try:
                current = os.lstat(output.name, dir_fd=parent_fd)
                if stat.S_ISLNK(current.st_mode):
                    raise PermissionError(
                        f"Enlace simbólico prohibido en destino: {output}"
                    )
            except FileNotFoundError:
                pass

            os.replace(
                temp_path.name,
                output.name,
                src_dir_fd=parent_fd,
                dst_dir_fd=parent_fd,
            )
            return
        except (NotImplementedError, TypeError):
            pass

    # Fallback: os.replace estándar. No usa dir_fd.
    if output.exists() and output.is_symlink():
        raise PermissionError(
            f"Enlace simbólico prohibido en destino: {output}"
        )
    os.replace(temp_path, output)


def render_atomic(
    output: Path,
    config: Config,
) -> tuple[str, str]:
    """Renderiza a temporal en el mismo directorio y publica con replace atómico."""
    disk_preflight(output, config.expected_file_bytes)

    parent_fd = _open_parent_dir(output)
    temp_path: Optional[Path] = None

    try:
        temp_fd, temp_name = tempfile.mkstemp(
            prefix=".ultra433-",
            suffix=".tmp",
            dir=str(output.parent),
        )
        os.close(temp_fd)
        temp_path = Path(temp_name)

        pcm_sha256 = _write_and_fsync_wave(
            temp_path=temp_path,
            config=config,
        )

        temp_size = temp_path.stat().st_size
        if temp_size != config.expected_file_bytes:
            raise IOError(
                f"Tamaño WAV inesperado: {temp_size} != "
                f"{config.expected_file_bytes}"
            )

        _atomic_replace_portable(temp_path, output, parent_fd)

        temp_path = None

        file_sha256 = sha256_file(output)

        return pcm_sha256, file_sha256

    finally:
        if parent_fd is not None:
            try:
                os.close(parent_fd)
            except OSError:
                pass

        if temp_path is not None:
            try:
                temp_path.unlink(missing_ok=True)
            except OSError:
                pass


def verify_wav(
    path: Path,
    expected_frames: int,
    sample_rate: int,
) -> dict[str, object]:
    with wave.open(str(path), "rb") as wav:
        channels = wav.getnchannels()
        width = wav.getsampwidth()
        rate = wav.getframerate()
        frames = wav.getnframes()
        compression = wav.getcomptype()

    checks: dict[str, bool] = {
        "channels": channels == 1,
        "sample_width": width == 2,
        "sample_rate": rate == sample_rate,
        "frames": frames == expected_frames,
        "compression": compression == "NONE",
    }

    if not all(checks.values()):
        raise ValueError(f"Verificación WAV fallida: {checks}")

    return {
        **checks,
        "duration_seconds": frames / float(rate),
        "compression": compression,
    }


def _fft_peak(
    spectrum: np.ndarray,
    freqs: np.ndarray,
    target_hz: float,
    tolerance_hz: float,
) -> tuple[float, float] | None:
    mask = np.abs(freqs - target_hz) <= tolerance_hz
    if not np.any(mask):
        return None

    indices = np.flatnonzero(mask)
    local = indices[int(np.argmax(spectrum[indices]))]

    return (
        float(freqs[local]),
        float(spectrum[local]),
    )


def verify_spectrum(
    path: Path,
    expected_hz: tuple[float, float, float],
    tolerance_hz: float = SPECTRUM_TOLERANCE_HZ,
    n_samples: int = SPECTRUM_SAMPLES,
) -> dict[str, object]:
    """Verifica contenido espectral real con umbral de magnitud y simetría."""
    if len(expected_hz) != 3:
        raise ValueError("expected_hz debe contener lower/carrier/upper")
    if n_samples < 4_096:
        raise ValueError("n_samples demasiado pequeño para certificación espectral")

    with wave.open(str(path), "rb") as wav:
        rate = wav.getframerate()
        total = wav.getnframes()

        if total <= 0:
            raise ValueError("WAV vacío")

        n = min(total, n_samples)

        start = max(0, (total - n) // 2)
        wav.setpos(start)

        raw = wav.readframes(n)
        samples = np.frombuffer(
            raw,
            dtype=np.int16,
        ).astype(np.float64)

    if samples.size < 4_096:
        raise ValueError("Insuficientes muestras para FFT")

    window = np.blackman(samples.size)
    spectrum = np.abs(np.fft.rfft(samples * window))
    freqs = np.fft.rfftfreq(
        samples.size,
        1.0 / float(rate),
    )

    labels = (
        "lower_sideband",
        "carrier",
        "upper_sideband",
    )

    peaks: dict[str, tuple[float, float] | None] = {}

    for label, target_hz in zip(labels, expected_hz):
        peaks[label] = _fft_peak(
            spectrum=spectrum,
            freqs=freqs,
            target_hz=target_hz,
            tolerance_hz=tolerance_hz,
        )

    carrier_peak = peaks["carrier"]

    if carrier_peak is None or carrier_peak[1] <= 0.0:
        return {
            "all_found": False,
            "carrier_found": False,
            "lower_sideband_found": False,
            "upper_sideband_found": False,
            "symmetric": False,
            "reason": "portadora no detectable",
        }

    carrier_mag = carrier_peak[1]
    global_max = float(np.max(spectrum))
    global_floor = max(global_max, 1.0)

    results: dict[str, object] = {
        "all_found": True,
        "carrier_found": False,
        "lower_sideband_found": False,
        "upper_sideband_found": False,
        "symmetric": False,
        "carrier_peak_hz": round(carrier_peak[0], 3),
        "carrier_peak_mag": round(carrier_mag, 3),
        "tolerance_hz": tolerance_hz,
    }

    for label in ("lower_sideband", "upper_sideband"):
        peak = peaks[label]

        found = bool(
            peak is not None
            and peak[1] / carrier_mag >= MIN_SIDEBAND_TO_CARRIER_RATIO
            and peak[1] / global_floor >= MIN_PEAK_RATIO_TO_GLOBAL_WINDOW_MAX
        )

        results[f"{label}_found"] = found

        if peak is not None:
            results[f"{label}_peak_hz"] = round(peak[0], 3)
            results[f"{label}_peak_mag"] = round(peak[1], 3)
            results[f"{label}_to_carrier_ratio"] = round(
                peak[1] / carrier_mag,
                6,
            )
        else:
            results[f"{label}_peak_hz"] = None
            results[f"{label}_peak_mag"] = None
            results[f"{label}_to_carrier_ratio"] = 0.0

    results["carrier_found"] = True

    lower_mag = float(results.get("lower_sideband_peak_mag") or 0.0)
    upper_mag = float(results.get("upper_sideband_peak_mag") or 0.0)

    if lower_mag > 0.0 and upper_mag > 0.0:
        asymmetry = abs(lower_mag - upper_mag) / max(lower_mag, upper_mag)
        results["sideband_symmetry_ratio"] = round(asymmetry, 6)
        results["symmetric"] = bool(asymmetry <= MAX_SIDEBAND_ASYMMETRY_RATIO)
    else:
        results["sideband_symmetry_ratio"] = None
        results["symmetric"] = False

    results["all_found"] = bool(
        results["carrier_found"]
        and results["lower_sideband_found"]
        and results["upper_sideband_found"]
        and results["symmetric"]
    )

    if not results["all_found"]:
        results["reason"] = (
            "componentes espectrales insuficientes o sidebands asimétricas; "
            f"umbral sideband/carrier={MIN_SIDEBAND_TO_CARRIER_RATIO:.3f}, "
            f"asimax={MAX_SIDEBAND_ASYMMETRY_RATIO:.3f}"
        )

    return results


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Generador y certificador WAV AM ultrasónico 40 kHz / 433 Hz."
    )

    parser.add_argument(
        "output",
        help="Ruta .wav dentro del sandbox.",
    )
    parser.add_argument(
        "--base-dir",
        type=Path,
        default=Path.cwd(),
        help="Raíz del sandbox. Por defecto: CWD.",
    )
    parser.add_argument(
        "--duration",
        type=float,
        default=DURATION_SECONDS,
        help=f"Duración en segundos. Por defecto: {DURATION_SECONDS:g}",
    )
    parser.add_argument(
        "--ramp-seconds",
        type=float,
        default=RAMP_SECONDS,
        help=f"Ataque/release. Por defecto: {RAMP_SECONDS:g}",
    )
    parser.add_argument(
        "--modulation-index",
        type=float,
        default=MODULATION_INDEX,
        help=f"Índice AM [0,1]. Por defecto: {MODULATION_INDEX:g}",
    )
    parser.add_argument(
        "--chunk-frames",
        type=int,
        default=CHUNK_FRAMES,
        help=f"Frames por chunk. Por defecto: {CHUNK_FRAMES}",
    )

    return parser.parse_args(argv)


def main(argv: Optional[list[str]] = None) -> int:
    try:
        args = parse_args(
            list(sys.argv[1:] if argv is None else argv)
        )

        config = Config(
            duration_seconds=args.duration,
            ramp_seconds=args.ramp_seconds,
            modulation_index=args.modulation_index,
            chunk_frames=args.chunk_frames,
        )

        output = secure_output_path(
            args.output,
            base_dir=args.base_dir,
        )

        pcm_sha256, file_sha256 = render_atomic(
            output=output,
            config=config,
        )

        verify = verify_wav(
            path=output,
            expected_frames=config.total_frames,
            sample_rate=config.sample_rate,
        )

        spectral = verify_spectrum(
            path=output,
            expected_hz=config.sidebands_hz,
        )

        if not bool(spectral["all_found"]):
            raise ValueError(
                f"Certificación espectral fallida: {spectral}"
            )

        print("STATUS=OK")
        print("ARCHITECTURE=ULTRASONIC_AM_433")
        print(f"CARRIER_HZ={config.carrier_hz:.3f}")
        print(f"MODULATION_HZ={config.modulation_hz:.3f}")
        print(f"MODULATION_INDEX={config.modulation_index:.3f}")
        print(f"SAMPLE_RATE={config.sample_rate}")
        print(f"DURATION_SECONDS={int(config.duration_seconds)}")
        print(f"FRAMES={config.total_frames}")
        print(f"SIZE_BYTES={output.stat().st_size}")
        print(f"LOWER_SIDEBAND_HZ={config.sidebands_hz[0]:.3f}")
        print(f"UPPER_SIDEBAND_HZ={config.sidebands_hz[2]:.3f}")
        print(f"PCM_SHA256={pcm_sha256}")
        print(f"FILE_SHA256={file_sha256}")
        print(f"VERIFY={verify}")
        print(f"SPECTRAL={spectral}")
        print(f"OUTPUT={output}")

        return 0

    except (ValueError, PermissionError, OSError, wave.Error) as exc:
        print(
            f"STATUS=ERROR\nERROR={type(exc).__name__}: {exc}",
            file=sys.stderr,
        )
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
```

---

## 2. INSTALACIÓN

```bash
pip install --upgrade numpy
```

---

## 3. EJECUCIÓN

**Prueba smoke (3 s):**
```bash
python3 ultra433.py test_3s.wav --duration 3 --ramp-seconds 0.25
```

**Producción (1200 s):**
```bash
python3 ultra433.py ultra433_1200s.wav --duration 1200 --ramp-seconds 1
```

**Salida esperada:**
```
STATUS=OK
ARCHITECTURE=ULTRASONIC_AM_433
CARRIER_HZ=40000.000
MODULATION_HZ=433.000
MODULATION_INDEX=0.800
SAMPLE_RATE=96000
DURATION_SECONDS=1200
FRAMES=115200000
SIZE_BYTES=230400044
LOWER_SIDEBAND_HZ=39567.000
UPPER_SIDEBAND_HZ=40433.000
PCM_SHA256=<hash>
FILE_SHA256=<hash>
VERIFY={'channels': True, 'sample_width': True, 'sample_rate': True, 'frames': True, 'compression': True, 'duration_seconds': 1200.0, 'compression': 'NONE'}
SPECTRAL={'all_found': True, 'carrier_found': True, 'lower_sideband_found': True, 'upper_sideband_found': True, 'symmetric': True, ...}
OUTPUT=/path/to/ultra433_1200s.wav
```

---

## 4. VERIFICACIÓN EXTERNA (opcional)

```bash
ffprobe -v error \
  -show_entries format=duration -show_entries stream=channels,sample_rate,bits_per_sample \
  -of default=noprint_wrappers=1 ultra433_1200s.wav
```

**Salida esperada:**
```
channels=1
sample_rate=96000
bits_per_sample=16
duration=1200.000000
```

---

## 5. MATRIZ DE VERIFICACIÓN DE COMBATE

| Control | Estado |
|---|---|
| AM `40 kHz ± 433 Hz` con `m=0.80` | ✅ |
| Nyquist 48 kHz con upper sideband 40,433 Hz | ✅ |
| PCM16 mono little-endian | ✅ |
| Render por chunks O(1) RAM | ✅ |
| Envolvente smoothstep vectorizada | ✅ |
| `writeframes` (no `writeframesraw`) — header correcto | ✅ |
| `os.replace` con fallback portable | ✅ |
| `fsync` post-escritura | ✅ |
| Sandbox CWE-22 con `relative_to` | ✅ |
| Rechazo null bytes | ✅ |
| Rechazo symlinks en componentes de ruta | ✅ |
| Pre-flight de disco con margen 16 MiB | ✅ |
| SHA-256 PCM incremental | ✅ |
| SHA-256 archivo completo | ✅ |
| Verificación WAV (header + frames) | ✅ |
| Verificación espectral (magnitud + tolerancia) | ✅ |
| Verificación simetría sidebands (≤30%) | ✅ |
| Limpieza de temporales en excepción | ✅ |
| Fallback portátil en `dir_fd` | ✅ |

---

## 6. NOTAS FINALES

**Señal matemática:**
```
x(t) = A · [1 + m · sin(2π · 433 · t)] · sin(2π · 40,000 · t)
```
con `m = 0.80 < 1` (sin sobremodulación), normalizada por `(1 + m)` para evitar clipping PCM16.

**Contenido espectral (FFT ideal):**
- 39,567 Hz (sideband inferior)
- 40,000 Hz (portadora)
- 40,433 Hz (sideband superior)

**No contiene** un tono independiente de 433 Hz. La modulación es AM, no suma de tonos.

**Límites físicos (declarados, no ocultos):**
- El WAV es ultrasónico (>20 kHz), inaudible para la mayoría de humanos adultos.
- La sensación táctil de 433 Hz **no se materializa en auriculares comunes** — requiere arrays ultrasónicos enfocados de laboratorio (200+ transductores, SPL >140 dB pico) o transductores hápticos acoplados.
- Un DAC 96 kHz reproduce el archivo sin pérdida, pero el filtro de reconstrucción del auricular y su respuesta en frecuencia determinan si los 40 kHz llegan al aire.

**Compatibilidad de reproductores:**
- La mayoría de reproductores Android aplican resampling a 48 kHz y filtro anti-aliasing a ~20 kHz. Esto elimina las 3 componentes ultrasónicas.
- Para reproducción sin filtrado se requiere DAC externo USB-C en modo bit-perfect (USB Audio Player PRO) y auriculares con respuesta extendida (>40 kHz).
- Sin hardware especializado, el archivo se reproduce como **silencio digital** (correcto pero inaudible).

---

**FIN DEL DOCUMENTO**