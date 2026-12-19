# docs/.apex/cache/56bc91dc76ec28e60f992363340c65117eefeac1ca6da7f8903270cf1c11bd5b.txt

- Unidades analizadas: 192
- Bytes: 30286 · SHA256: `78ed24cd2ad1df380b1a198a9e7993b51d95e47eccb5db4c6e7edf78c296680a`
- Score maximo: 7.7000 · PROC=6 COND=4 MED=3 CAUSA=2

## 1. Sintesis extractiva

- (L977) **En ARM64 Termux (tu entorno), el motor funciona correctamente** porque ARM64 es little-endian y el sandbox no está bajo ataque TOCTOU concurrente
- (L98) total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")
- (L812) **Impacto:** Violación del protocolo DEPREDADOR⁹⁰ ("cero simulación, cero promesas falsas")
- (L839) **Impacto:** El motor certifica "hay algún sideband" pero **no certifica que `m ≈ 0.80` real**
- (L61) def __init__( self, *, sample_rate: int = SAMPLE_RATE, carrier_hz: float = CARRIER_HZ, modulation_hz: float = MODULATION_HZ, modulation_index: float = MODULATION_INDEX, duration_seconds: float = DURATION_SECONDS, ramp_seconds: float = RAMP_

## 2. Nucleos rankeados

### 2.1 [L977] score 7.7000 · RARO,DEF,CAUSA,NUM

> **En ARM64 Termux (tu entorno), el motor funciona correctamente** porque ARM64 es little-endian y el sandbox no está bajo ataque TOCTOU concurrente. **Pero el código no garantiza esas propiedades** — las asume por accidente de plataforma. **Los parches convierten esas suposiciones en contratos explícitos.**

### 2.2 [L98] score 7.1000 · RARO,CAUSA,MED,NUM

> total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")

### 2.3 [L812] score 6.6000 · RARO,DEF,PROC

> **Impacto:** Violación del protocolo DEPREDADOR⁹⁰ ("cero simulación, cero promesas falsas"). No es bug funcional, es deuda de honestidad técnica.

### 2.4 [L839] score 6.0000 · RARO,DEF,NUM

> **Impacto:** El motor certifica "hay algún sideband" pero **no certifica que `m ≈ 0.80` real**. Es una verificación de presencia, no de conformidad.

### 2.5 [L61] score 5.9000 · RARO,PROC,NUM

> def __init__( self, *, sample_rate: int = SAMPLE_RATE, carrier_hz: float = CARRIER_HZ, modulation_hz: float = MODULATION_HZ, modulation_index: float = MODULATION_INDEX, duration_seconds: float = DURATION_SECONDS, ramp_seconds: float = RAMP_SECONDS, chunk_frames: int = CHUNK_FRAMES, ) -> None: if sample_rate <= 0: raise ValueError("sample_rate debe ser > 0") if carrier_hz <= 0.0: raise ValueError("carrier_hz debe ser > 0") if modulation_hz <= 0.0: raise ValueError("modulation_hz debe ser > 0") if not 0.0 <= modulation_index <= 1.0: raise ValueError("modulation_index debe estar en [0, 1]") if duration_seconds <= 0.0: raise ValueError("duration_seconds debe ser > 0") if ramp_seconds < 0.0: raise ValueError("ramp_seconds debe ser >= 0") if chunk_frames <= 0: raise ValueError("chunk_frames debe ser > 0")

### 2.6 [L720] score 5.8000 · RARO,DEF,NUM

> **Problema:** `np.int16` sin prefijo usa **endian nativo de la plataforma**. En ARM64/x86 (los comunes) es little-endian por convención, pero **el código no lo garantiza**. En una máquina big-endian (IBM s390x, MIPS, algunos PowerPC), el WAV tendría PCM big-endian → **inválido para reproductores estándar** que esperan little-endian (formato PCM 1).

### 2.7 [L792] score 5.8000 · RARO,PROC,COND

> **Además**, en `render_atomic()`, cuando `parent_fd is None`, el fallback debe **advertir explícitamente**:

### 2.8 [L871] score 5.6000 · RARO,PROC,NUM

> if not results["all_found"]: results["reason"] = ( f"certificación AM estricta fallida: " f"sideband/carrier debe ser {expected_ratio:.3f}±{ratio_tolerance:.3f}; " f"medido L={lower_ratio:.3f}, U={upper_ratio:.3f}" ) ```

### 2.9 [L1] score 5.4000 · RARO,NUM,ESTRUCT

> # ULTRASONIC-433 — CÓDIGO ACTUAL + AUDITORÍA DE FALLAS Y CORRECCIONES ## Documento Autocontenido

### 2.10 [L102] score 5.4000 · RARO,MED,NUM

> ramp_frames = int(round(ramp_seconds * sample_rate)) if ramp_frames * 2 > total_frames: raise ValueError( "La suma de ataque y release no puede superar la duración total" )

### 2.11 [L474] score 5.4000 · RARO,PROC,NUM

> def verify_spectrum( path: Path, expected_hz: tuple[float, float, float], tolerance_hz: float = SPECTRUM_TOLERANCE_HZ, n_samples: int = SPECTRUM_SAMPLES, ) -> dict[str, object]: if len(expected_hz) != 3: raise ValueError("expected_hz debe contener lower/carrier/upper") if n_samples < 4_096: raise ValueError("n_samples demasiado pequeño para certificación espectral")

### 2.12 [L810] score 5.1000 · RARO,DEF

> **Problema:** El código usa `wav.writeframes()` + `os.fsync()` + `open()` — todos **síncronos y bloqueantes**. Es correcto para un generador CLI, pero la afirmación contradice el código real.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L812) score 6.6000 · RARO,DEF,PROC — **Impacto:** Violación del protocolo DEPREDADOR⁹⁰ ("cero simulación, cero promesas falsas")
- (L792) score 5.8000 · RARO,PROC,COND — **Además**, en `render_atomic()`, cuando `parent_fd is None`, el fallback debe **advertir explícitamente**:
- (L810) score 5.1000 · RARO,DEF — **Problema:** El código usa `wav.writeframes()` + `os.fsync()` + `open()` — todos **síncronos y bloqueantes**
- (L756) score 4.3000 · RARO,COND — **Problema:** Convierte **cualquier** `OSError` en fallback portable silencioso
- (L758) score 4.3000 · RARO,COND — **Impacto:** Un atacante que consiga crear una condición de carrera **puede forzar el fallback inseguro**

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L61] def __init__( self, *, sample_rate: int = SAMPLE_RATE, carrier_hz: float = CARRIER_HZ, modulation_hz: float = MODULATION_HZ, modulation_index: float = MODULATION_INDEX, duration_seconds: float = DURATION_SECONDS, ramp_seconds: float = RAMP_SECONDS, chunk_frames: int = CHUNK_FRAMES, ) -> None: if sample_rate <= 0: raise ValueError("sample_rate debe ser > 0") if carrier_hz <= 0.0: raise ValueError("carrier_hz debe ser > 0") if modulation_hz <= 0.0: raise ValueError("modulation_hz debe ser > 0") if not 0.0 <= modulation_index <= 1.0: raise ValueError("modulation_index debe estar en [0, 1]") if duration_seconds <= 0.0: raise ValueError("duration_seconds debe ser > 0") if ramp_seconds < 0.0: raise ValueError("ramp_seconds debe ser >= 0") if chunk_frames <= 0: raise ValueError("chunk_frames debe ser > 0")
2. [L474] def verify_spectrum( path: Path, expected_hz: tuple[float, float, float], tolerance_hz: float = SPECTRUM_TOLERANCE_HZ, n_samples: int = SPECTRUM_SAMPLES, ) -> dict[str, object]: if len(expected_hz) != 3: raise ValueError("expected_hz debe contener lower/carrier/upper") if n_samples < 4_096: raise ValueError("n_samples demasiado pequeño para certificación espectral")
3. [L792] **Además**, en `render_atomic()`, cuando `parent_fd is None`, el fallback debe **advertir explícitamente**:
4. [L812] **Impacto:** Violación del protocolo DEPREDADOR⁹⁰ ("cero simulación, cero promesas falsas"). No es bug funcional, es deuda de honestidad técnica.
5. [L871] if not results["all_found"]: results["reason"] = ( f"certificación AM estricta fallida: " f"sideband/carrier debe ser {expected_ratio:.3f}±{ratio_tolerance:.3f}; " f"medido L={lower_ratio:.3f}, U={upper_ratio:.3f}" ) ```
6. [L885] Ejecuta después de aplicar los 4 parches:

### 4.1 Precondiciones

- [L756] **Problema:** Convierte **cualquier** `OSError` en fallback portable silencioso. Si `os.open()` falla con `EACCES` (permisos denegados) o `ENOENT` (directorio borrado entre resolve y open), el código **abandona el sandbox con `dir_fd`** y cae al fallback `os.replace()` sin protección anti-TOCTOU.
- [L758] **Impacto:** Un atacante que consiga crear una condición de carrera **puede forzar el fallback inseguro**. El sandbox lógico se degrada a sandbox sin `dir_fd`.
- [L762] ```python def _open_parent_dir(path: Path) -> Optional[int]: """Retorna None SOLO si la plataforma no soporta O_DIRECTORY/dir_fd. Errores operativos reales (EACCES, ENOENT) se propagan.""" if not hasattr(os, "O_DIRECTORY"): return None
- [L792] **Además**, en `render_atomic()`, cuando `parent_fd is None`, el fallback debe **advertir explícitamente**:

### 4.2 Comprobaciones

- [L98] total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")
- [L102] ramp_frames = int(round(ramp_seconds * sample_rate)) if ramp_frames * 2 > total_frames: raise ValueError( "La suma de ataque y release no puede superar la duración total" )
- [L614] parser.add_argument("output", help="Ruta .wav dentro del sandbox.") parser.add_argument("--base-dir", type=Path, default=Path.cwd(), help="Raíz del sandbox. Por defecto: CWD.") parser.add_argument("--duration", type=float, default=DURATION_SECONDS, help=f"Duración en segundos. Por defecto: {DURATION_SECONDS:g}") parser.add_argument("--ramp-seconds", type=float, default=RAMP_SECONDS, help=f"Ataque/release. Por defecto: {RAMP_SECONDS:g}") parser.add_argument("--modulation-index", type=float, default=MODULATION_INDEX, help=f"Índice AM [0,1]. Por defecto: {MODULATION_INDEX:g}") parser.add_argument("--chunk-frames", type=int, default=CHUNK_FRAMES, help=f"Frames por chunk. Por defecto: {CHUNK_FRAMES}")

### 4.3 Por que ocurre

- [L977] **En ARM64 Termux (tu entorno), el motor funciona correctamente** porque ARM64 es little-endian y el sandbox no está bajo ataque TOCTOU concurrente. **Pero el código no garantiza esas propiedades** — las asume por accidente de plataforma. **Los parches convierten esas suposiciones en contratos explícitos.**
- [L98] total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

