# docs/.apex/cache/33489960b013dae0dcd4a3f14e581de0c32975e01e51a6bb2c8f1fd8cc585c5c.txt

- Unidades analizadas: 143
- Bytes: 25569 · SHA256: `00a94c4efdece8bae3245cf298e1360ae9e410546ee78276f0474ea48ed717ce`
- Score maximo: 8.1000 · PROC=3 COND=4 MED=8 CAUSA=2

## 1. Sintesis extractiva

- (L853) **Límites físicos (declarados, no ocultos):** - El WAV es ultrasónico (>20 kHz), inaudible para la mayoría de humanos adultos
- (L102) total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")
- (L274) def synthesize_chunk( start_frame: int, n: int, config: Config, ) -> np.ndarray: """Genera un chunk PCM16 mono sin estado global ni fase acumulativa.""" frame_index = np.arange( start_frame, start_frame + n, dtype=np.float64, )
- (L504) def verify_spectrum( path: Path, expected_hz: tuple[float, float, float], tolerance_hz: float = SPECTRUM_TOLERANCE_HZ, n_samples: int = SPECTRUM_SAMPLES, ) -> dict[str, object]: """Verifica contenido espectral real con umbral de magnitud y 
- (L204) def _open_parent_dir(path: Path) -> Optional[int]: """Abre el directorio padre con O_NOFOLLOW si es posible

## 2. Nucleos rankeados

### 2.1 [L853] score 8.1000 · RARO,DEF,COND,MED,NUM

> **Límites físicos (declarados, no ocultos):** - El WAV es ultrasónico (>20 kHz), inaudible para la mayoría de humanos adultos. - La sensación táctil de 433 Hz **no se materializa en auriculares comunes** — requiere arrays ultrasónicos enfocados de laboratorio (200+ transductores, SPL >140 dB pico) o transductores hápticos acoplados. - Un DAC 96 kHz reproduce el archivo sin pérdida, pero el filtro de reconstrucción del auricular y su respuesta en frecuencia determinan si los 40 kHz llegan al aire.

### 2.2 [L102] score 7.1000 · RARO,CAUSA,MED,NUM

> total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")

### 2.3 [L274] score 7.1000 · RARO,CAUSA,PROC,NUM

> def synthesize_chunk( start_frame: int, n: int, config: Config, ) -> np.ndarray: """Genera un chunk PCM16 mono sin estado global ni fase acumulativa.""" frame_index = np.arange( start_frame, start_frame + n, dtype=np.float64, )

### 2.4 [L504] score 6.4000 · RARO,PROC,MED,NUM

> def verify_spectrum( path: Path, expected_hz: tuple[float, float, float], tolerance_hz: float = SPECTRUM_TOLERANCE_HZ, n_samples: int = SPECTRUM_SAMPLES, ) -> dict[str, object]: """Verifica contenido espectral real con umbral de magnitud y simetría.""" if len(expected_hz) != 3: raise ValueError("expected_hz debe contener lower/carrier/upper") if n_samples < 4_096: raise ValueError("n_samples demasiado pequeño para certificación espectral")

### 2.5 [L204] score 6.2000 · RARO,DEF,COND

> def _open_parent_dir(path: Path) -> Optional[int]: """Abre el directorio padre con O_NOFOLLOW si es posible. Retorna None si la plataforma no soporta dir_fd (Windows, WASI, algunos Android).""" if not hasattr(os, "O_DIRECTORY"): return None

### 2.6 [L65] score 5.9000 · RARO,PROC,NUM

> def __init__( self, *, sample_rate: int = SAMPLE_RATE, carrier_hz: float = CARRIER_HZ, modulation_hz: float = MODULATION_HZ, modulation_index: float = MODULATION_INDEX, duration_seconds: float = DURATION_SECONDS, ramp_seconds: float = RAMP_SECONDS, chunk_frames: int = CHUNK_FRAMES, ) -> None: if sample_rate <= 0: raise ValueError("sample_rate debe ser > 0") if carrier_hz <= 0.0: raise ValueError("carrier_hz debe ser > 0") if modulation_hz <= 0.0: raise ValueError("modulation_hz debe ser > 0") if not 0.0 <= modulation_index <= 1.0: raise ValueError("modulation_index debe estar en [0, 1]") if duration_seconds <= 0.0: raise ValueError("duration_seconds debe ser > 0") if ramp_seconds < 0.0: raise ValueError("ramp_seconds debe ser >= 0") if chunk_frames <= 0: raise ValueError("chunk_frames debe ser > 0")

### 2.7 [L1] score 5.4000 · RARO,NUM,ESTRUCT

> # ULTRASONIC-433 — MOTOR FINAL CERTIFICADO ## Documento Autocontenido para Ejecución Directa en Termux / Linux / macOS

### 2.8 [L12] score 5.4000 · RARO,MED,NUM

> Hardening: sandbox CWE-22 con `dir_fd` y fallback portable, escritura atómica con `fsync`, `writeframes` (no `writeframesraw`), verificación espectral con umbral de magnitud + simetría de sidebands, SHA-256 doble.

### 2.9 [L858] score 5.2000 · RARO,COND,NUM

> **Compatibilidad de reproductores:** - La mayoría de reproductores Android aplican resampling a 48 kHz y filtro anti-aliasing a ~20 kHz. Esto elimina las 3 componentes ultrasónicas. - Para reproducción sin filtrado se requiere DAC externo USB-C en modo bit-perfect (USB Audio Player PRO) y auriculares con respuesta extendida (>40 kHz). - Sin hardware especializado, el archivo se reproduce como **silencio digital** (correcto pero inaudible).

### 2.10 [L814] score 5.1000 · RARO,MED,NUM

> | Control | Estado | |---|---| | AM `40 kHz ± 433 Hz` con `m=0.80` | ✅ | | Nyquist 48 kHz con upper sideband 40,433 Hz | ✅ | | PCM16 mono little-endian | ✅ | | Render por chunks O(1) RAM | ✅ | | Envolvente smoothstep vectorizada | ✅ | | `writeframes` (no `writeframesraw`) — header correcto | ✅ | | `os.replace` con fallback portable | ✅ | | `fsync` post-escritura | ✅ | | Sandbox CWE-22 con `relative_to` | ✅ | | Rechazo null bytes | ✅ | | Rechazo symlinks en componentes de ruta | ✅ | | Pre-flight de disco con margen 16 MiB | ✅ | | SHA-256 PCM incremental | ✅ | | SHA-256 archivo completo | ✅ | | Verificación WAV (header + frames) | ✅ | | Verificación espectral (magnitud + tolerancia) | ✅ | | Verificación simetría sidebands (≤30%) | ✅ | | Limpieza de temporales en excepción | ✅ | | Fallback portátil en `dir_fd` | ✅ |

### 2.11 [L106] score 4.9000 · RARO,MED,NUM

> ramp_frames = int(round(ramp_seconds * sample_rate)) if ramp_frames * 2 > total_frames: raise ValueError( "La suma de ataque y release no puede superar la duración total" )

### 2.12 [L644] score 4.9000 · RARO,MED,NUM

> parser.add_argument( "output", help="Ruta .wav dentro del sandbox.", ) parser.add_argument( "--base-dir", type=Path, default=Path.cwd(), help="Raíz del sandbox. Por defecto: CWD.", ) parser.add_argument( "--duration", type=float, default=DURATION_SECONDS, help=f"Duración en segundos. Por defecto: {DURATION_SECONDS:g}", ) parser.add_argument( "--ramp-seconds", type=float, default=RAMP_SECONDS, help=f"Ataque/release. Por defecto: {RAMP_SECONDS:g}", ) parser.add_argument( "--modulation-index", type=float, default=MODULATION_INDEX, help=f"Índice AM [0,1]. Por defecto: {MODULATION_INDEX:g}", ) parser.add_argument( "--chunk-frames", type=int, default=CHUNK_FRAMES, help=f"Frames por chunk. Por defecto: {CHUNK_FRAMES}", )

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L204) score 6.2000 · RARO,DEF,COND — def _open_parent_dir(path: Path) -> Optional[int]: """Abre el directorio padre con O_NOFOLLOW si es posible
- (L371) score 4.3000 · RARO,COND — def _atomic_replace_portable( temp_path: Path, output: Path, parent_fd: Optional[int], ) -> None: """Publicación atómica con fallback portable si dir_fd no está disponible.""" if parent_fd is not None and hasattr(os, "O_DIRECTORY"): try:
- (L24) score 3.7000 · RARO — import argparse import hashlib import os import shutil import stat import sys import tempfile import wave from pathlib import Path from typing import Final, Optional
- (L54) score 3.7000 · RARO — class Config: __slots__ = ( "sample_rate", "carrier_hz", "modulation_hz", "modulation_index", "duration_seconds", "ramp_seconds", "chunk_frames", )
- (L112) score 3.2000 · RARO — self.sample_rate = int(sample_rate) self.carrier_hz = float(carrier_hz) self.modulation_hz = float(modulation_hz) self.modulation_index = float(modulation_index) self.duration_seconds = float(total_frames) / float(sample_rate) self.ramp_sec

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L65] def __init__( self, *, sample_rate: int = SAMPLE_RATE, carrier_hz: float = CARRIER_HZ, modulation_hz: float = MODULATION_HZ, modulation_index: float = MODULATION_INDEX, duration_seconds: float = DURATION_SECONDS, ramp_seconds: float = RAMP_SECONDS, chunk_frames: int = CHUNK_FRAMES, ) -> None: if sample_rate <= 0: raise ValueError("sample_rate debe ser > 0") if carrier_hz <= 0.0: raise ValueError("carrier_hz debe ser > 0") if modulation_hz <= 0.0: raise ValueError("modulation_hz debe ser > 0") if not 0.0 <= modulation_index <= 1.0: raise ValueError("modulation_index debe estar en [0, 1]") if duration_seconds <= 0.0: raise ValueError("duration_seconds debe ser > 0") if ramp_seconds < 0.0: raise ValueError("ramp_seconds debe ser >= 0") if chunk_frames <= 0: raise ValueError("chunk_frames debe ser > 0")
2. [L274] def synthesize_chunk( start_frame: int, n: int, config: Config, ) -> np.ndarray: """Genera un chunk PCM16 mono sin estado global ni fase acumulativa.""" frame_index = np.arange( start_frame, start_frame + n, dtype=np.float64, )
3. [L504] def verify_spectrum( path: Path, expected_hz: tuple[float, float, float], tolerance_hz: float = SPECTRUM_TOLERANCE_HZ, n_samples: int = SPECTRUM_SAMPLES, ) -> dict[str, object]: """Verifica contenido espectral real con umbral de magnitud y simetría.""" if len(expected_hz) != 3: raise ValueError("expected_hz debe contener lower/carrier/upper") if n_samples < 4_096: raise ValueError("n_samples demasiado pequeño para certificación espectral")

### 4.1 Precondiciones

- [L204] def _open_parent_dir(path: Path) -> Optional[int]: """Abre el directorio padre con O_NOFOLLOW si es posible. Retorna None si la plataforma no soporta dir_fd (Windows, WASI, algunos Android).""" if not hasattr(os, "O_DIRECTORY"): return None
- [L371] def _atomic_replace_portable( temp_path: Path, output: Path, parent_fd: Optional[int], ) -> None: """Publicación atómica con fallback portable si dir_fd no está disponible.""" if parent_fd is not None and hasattr(os, "O_DIRECTORY"): try: try: current = os.lstat(output.name, dir_fd=parent_fd) if stat.S_ISLNK(current.st_mode): raise PermissionError( f"Enlace simbólico prohibido en destino: {output}" ) except FileNotFoundError: pass
- [L853] **Límites físicos (declarados, no ocultos):** - El WAV es ultrasónico (>20 kHz), inaudible para la mayoría de humanos adultos. - La sensación táctil de 433 Hz **no se materializa en auriculares comunes** — requiere arrays ultrasónicos enfocados de laboratorio (200+ transductores, SPL >140 dB pico) o transductores hápticos acoplados. - Un DAC 96 kHz reproduce el archivo sin pérdida, pero el filtro de reconstrucción del auricular y su respuesta en frecuencia determinan si los 40 kHz llegan al aire.
- [L858] **Compatibilidad de reproductores:** - La mayoría de reproductores Android aplican resampling a 48 kHz y filtro anti-aliasing a ~20 kHz. Esto elimina las 3 componentes ultrasónicas. - Para reproducción sin filtrado se requiere DAC externo USB-C en modo bit-perfect (USB Audio Player PRO) y auriculares con respuesta extendida (>40 kHz). - Sin hardware especializado, el archivo se reproduce como **silencio digital** (correcto pero inaudible).

### 4.2 Comprobaciones

- [L4] Señal AM ultrasónica: - Portadora: 40,000 Hz - Modulación: 433 Hz (índice 0.80) - Sample rate: 96,000 Hz (Nyquist 48,000 Hz) - Duración: 1200 s - Formato: WAV PCM mono 16-bit little-endian - Componentes espectrales esperadas: 39,567 / 40,000 / 40,433 Hz
- [L12] Hardening: sandbox CWE-22 con `dir_fd` y fallback portable, escritura atómica con `fsync`, `writeframes` (no `writeframesraw`), verificación espectral con umbral de magnitud + simetría de sidebands, SHA-256 doble.
- [L102] total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")
- [L106] ramp_frames = int(round(ramp_seconds * sample_rate)) if ramp_frames * 2 > total_frames: raise ValueError( "La suma de ataque y release no puede superar la duración total" )
- [L504] def verify_spectrum( path: Path, expected_hz: tuple[float, float, float], tolerance_hz: float = SPECTRUM_TOLERANCE_HZ, n_samples: int = SPECTRUM_SAMPLES, ) -> dict[str, object]: """Verifica contenido espectral real con umbral de magnitud y simetría.""" if len(expected_hz) != 3: raise ValueError("expected_hz debe contener lower/carrier/upper") if n_samples < 4_096: raise ValueError("n_samples demasiado pequeño para certificación espectral")
- [L644] parser.add_argument( "output", help="Ruta .wav dentro del sandbox.", ) parser.add_argument( "--base-dir", type=Path, default=Path.cwd(), help="Raíz del sandbox. Por defecto: CWD.", ) parser.add_argument( "--duration", type=float, default=DURATION_SECONDS, help=f"Duración en segundos. Por defecto: {DURATION_SECONDS:g}", ) parser.add_argument( "--ramp-seconds", type=float, default=RAMP_SECONDS, help=f"Ataque/release. Por defecto: {RAMP_SECONDS:g}", ) parser.add_argument( "--modulation-index", type=float, default=MODULATION_INDEX, help=f"Índice AM [0,1]. Por defecto: {MODULATION_INDEX:g}", ) parser.add_argument( "--chunk-frames", type=int, default=CHUNK_FRAMES, help=f"Frames por chunk. Por defecto: {CHUNK_FRAMES}", )
- [L814] | Control | Estado | |---|---| | AM `40 kHz ± 433 Hz` con `m=0.80` | ✅ | | Nyquist 48 kHz con upper sideband 40,433 Hz | ✅ | | PCM16 mono little-endian | ✅ | | Render por chunks O(1) RAM | ✅ | | Envolvente smoothstep vectorizada | ✅ | | `writeframes` (no `writeframesraw`) — header correcto | ✅ | | `os.replace` con fallback portable | ✅ | | `fsync` post-escritura | ✅ | | Sandbox CWE-22 con `relative_to` | ✅ | | Rechazo null bytes | ✅ | | Rechazo symlinks en componentes de ruta | ✅ | | Pre-flight de disco con margen 16 MiB | ✅ | | SHA-256 PCM incremental | ✅ | | SHA-256 archivo completo | ✅ | | Verificación WAV (header + frames) | ✅ | | Verificación espectral (magnitud + tolerancia) | ✅ | | Verificación simetría sidebands (≤30%) | ✅ | | Limpieza de temporales en excepción | ✅ | | Fallback portátil en `dir_fd` | ✅ |
- [L853] **Límites físicos (declarados, no ocultos):** - El WAV es ultrasónico (>20 kHz), inaudible para la mayoría de humanos adultos. - La sensación táctil de 433 Hz **no se materializa en auriculares comunes** — requiere arrays ultrasónicos enfocados de laboratorio (200+ transductores, SPL >140 dB pico) o transductores hápticos acoplados. - Un DAC 96 kHz reproduce el archivo sin pérdida, pero el filtro de reconstrucción del auricular y su respuesta en frecuencia determinan si los 40 kHz llegan al aire.

### 4.3 Por que ocurre

- [L102] total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")
- [L274] def synthesize_chunk( start_frame: int, n: int, config: Config, ) -> np.ndarray: """Genera un chunk PCM16 mono sin estado global ni fase acumulativa.""" frame_index = np.arange( start_frame, start_frame + n, dtype=np.float64, )

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

