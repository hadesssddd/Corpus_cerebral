# ultra433_final.md

- Unidades analizadas: 143
- Bytes: 24111 · SHA256: `045e9944fbeadd3fa0a320b83875eb42ce2ced74402e15890182e8db3722619b`
- Score maximo: 10.3000 · PROC=8 COND=2 MED=5 CAUSA=4

## 1. Sintesis extractiva

- (L790) La versión resultante elimina los cuatro defectos originales
- (L7) 1
- (L287) def synthesize_chunk( start_frame: int, n: int, config: Config, ) -> np.ndarray: """Genera un chunk PCM16 mono sin estado global ni fase acumulativa.""" frame_index = np.arange( start_frame, start_frame + n, dtype=np.float64, )
- (L757) No se deben comparar hashes esperados de antemano: los hashes son propiedades del artefacto generado en esa ejecución y deben conservarse junto con el archivo para auditoría.
- (L117) total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")

## 2. Nucleos rankeados

### 2.1 [L790] score 10.3000 · RARO,DEF,CAUSA,PROC,COND,NUM

> La versión resultante elimina los cuatro defectos originales. El punto que no se debe conservar del parche anterior es el criterio espectral de “hay un pico dentro de ±50 Hz”: por sí solo era un **falso positivo**, porque una señal con ruido o leakage FFT puede activar esa condición. La versión final exige además energía relativa suficiente de ambas sidebands frente a la portadora.

### 2.2 [L7] score 7.9000 · RARO,PROC,MED,NUM,ESTRUCT

> 1. **Envolvente**: cálculo vectorizado por chunk con NumPy; no existe iteración Python por muestra en el render. 2. **Dead code**: `import struct` eliminado. 3. **Certificación espectral**: `verify_spectrum()` no se limita a comprobar que exista un bin; exige una frecuencia próxima al objetivo y una magnitud mínima de cada sideband respecto de la portadora. 4. **Sandbox**: las rutas quedan confinadas a `base_dir`/CWD, se rechazan escapes, bytes NUL y componentes de ruta simbólicos; el `rename/replace` final se ejecuta mediante descriptor del directorio padre para evitar redirecciones posteriores del path.

### 2.3 [L287] score 7.1000 · RARO,CAUSA,PROC,NUM

> def synthesize_chunk( start_frame: int, n: int, config: Config, ) -> np.ndarray: """Genera un chunk PCM16 mono sin estado global ni fase acumulativa.""" frame_index = np.arange( start_frame, start_frame + n, dtype=np.float64, )

### 2.4 [L757] score 6.8000 · RARO,DEF,PROC

> No se deben comparar hashes esperados de antemano: los hashes son propiedades del artefacto generado en esa ejecución y deben conservarse junto con el archivo para auditoría.

### 2.5 [L117] score 6.6000 · RARO,CAUSA,MED,NUM

> total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")

### 2.6 [L496] score 6.4000 · RARO,PROC,MED,NUM

> def verify_spectrum( path: Path, expected_hz: tuple[float, float, float], tolerance_hz: float = SPECTRUM_TOLERANCE_HZ, n_samples: int = SPECTRUM_SAMPLES, ) -> dict[str, object]: """Verifica contenido espectral real con umbral de magnitud.""" if len(expected_hz) != 3: raise ValueError("expected_hz debe contener lower/carrier/upper") if n_samples < 4_096: raise ValueError("n_samples demasiado pequeño para certificación espectral")

### 2.7 [L80] score 5.9000 · RARO,PROC,NUM

> def __init__( self, *, sample_rate: int = SAMPLE_RATE, carrier_hz: float = CARRIER_HZ, modulation_hz: float = MODULATION_HZ, modulation_index: float = MODULATION_INDEX, duration_seconds: float = DURATION_SECONDS, ramp_seconds: float = RAMP_SECONDS, chunk_frames: int = CHUNK_FRAMES, ) -> None: if sample_rate <= 0: raise ValueError("sample_rate debe ser > 0") if carrier_hz <= 0.0: raise ValueError("carrier_hz debe ser > 0") if modulation_hz <= 0.0: raise ValueError("modulation_hz debe ser > 0") if not 0.0 <= modulation_index <= 1.0: raise ValueError("modulation_index debe estar en [0, 1]") if duration_seconds <= 0.0: raise ValueError("duration_seconds debe ser > 0") if ramp_seconds < 0.0: raise ValueError("ramp_seconds debe ser >= 0") if chunk_frames <= 0: raise ValueError("chunk_frames debe ser > 0")

### 2.8 [L747] score 5.5415 · RARO,CAUSA,NUM

> La prueba de 3 segundos sirve como smoke/regresión. La de 1200 segundos produce:

### 2.9 [L121] score 4.9000 · RARO,MED,NUM

> ramp_frames = int(round(ramp_seconds * sample_rate)) if ramp_frames * 2 > total_frames: raise ValueError( "La suma de ataque y release no puede superar la duración total" )

### 2.10 [L621] score 4.9000 · RARO,MED,NUM

> parser.add_argument( "output", help="Ruta .wav dentro del sandbox.", ) parser.add_argument( "--base-dir", type=Path, default=Path.cwd(), help="Raíz del sandbox. Por defecto: CWD.", ) parser.add_argument( "--duration", type=float, default=DURATION_SECONDS, help=f"Duración en segundos. Por defecto: {DURATION_SECONDS:g}", ) parser.add_argument( "--ramp-seconds", type=float, default=RAMP_SECONDS, help=f"Ataque/release. Por defecto: {RAMP_SECONDS:g}", ) parser.add_argument( "--modulation-index", type=float, default=MODULATION_INDEX, help=f"Índice AM [0,1]. Por defecto: {MODULATION_INDEX:g}", ) parser.add_argument( "--chunk-frames", type=int, default=CHUNK_FRAMES, help=f"Frames por chunk. Por defecto: {CHUNK_FRAMES}", )

### 2.11 [L800] score 4.9000 · RARO,PROC

> [LECCIÓN APRENDIDA CLAVE: La certificación de producción debe validar simultáneamente la matemática de la señal, el contenido espectral, el contenedor WAV, la integridad criptográfica y la semántica de publicación del archivo. Un único `True` derivado de un header correcto o de un bin FFT cercano no constituye evidencia suficiente.]

### 2.12 [L792] score 4.5000 · RARO,COND

> Tampoco se conserva el patrón de `resolve()` seguido de `mkdir()`/`replace()` usando nuevamente el path completo como si la validación fuese una barrera atómica. El directorio padre se abre de forma segura y la publicación se hace con `src_dir_fd`/`dst_dir_fd`.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L757) score 6.8000 · RARO,DEF,PROC — No se deben comparar hashes esperados de antemano: los hashes son propiedades del artefacto generado en esa ejecución y deben conservarse junto con el archivo para auditoría.
- (L800) score 4.9000 · RARO,PROC — [LECCIÓN APRENDIDA CLAVE: La certificación de producción debe validar simultáneamente la matemática de la señal, el contenido espectral, el contenedor WAV, la integridad criptográfica y la semántica de publicación del archivo
- (L792) score 4.5000 · RARO,COND — Tampoco se conserva el patrón de `resolve()` seguido de `mkdir()`/`replace()` usando nuevamente el path completo como si la validación fuese una barrera atómica
- (L40) score 3.7000 · RARO — import argparse import hashlib import os import shutil import stat import sys import tempfile import wave from pathlib import Path from typing import Final, Optional
- (L69) score 3.7000 · RARO — class Config: __slots__ = ( "sample_rate", "carrier_hz", "modulation_hz", "modulation_index", "duration_seconds", "ramp_seconds", "chunk_frames", )

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L7] 1. **Envolvente**: cálculo vectorizado por chunk con NumPy; no existe iteración Python por muestra en el render. 2. **Dead code**: `import struct` eliminado. 3. **Certificación espectral**: `verify_spectrum()` no se limita a comprobar que exista un bin; exige una frecuencia próxima al objetivo y una magnitud mínima de cada sideband respecto de la portadora. 4. **Sandbox**: las rutas quedan confinadas a `base_dir`/CWD, se rechazan escapes, bytes NUL y componentes de ruta simbólicos; el `rename/replace` final se ejecuta mediante descriptor del directorio padre para evitar redirecciones posteriores del path.
2. [L32] La amplitud se normaliza por `1 + m` para impedir clipping del PCM16. El render usa `float64`, fase absoluta por índice de muestra y chunks de tamaño fijo.
3. [L80] def __init__( self, *, sample_rate: int = SAMPLE_RATE, carrier_hz: float = CARRIER_HZ, modulation_hz: float = MODULATION_HZ, modulation_index: float = MODULATION_INDEX, duration_seconds: float = DURATION_SECONDS, ramp_seconds: float = RAMP_SECONDS, chunk_frames: int = CHUNK_FRAMES, ) -> None: if sample_rate <= 0: raise ValueError("sample_rate debe ser > 0") if carrier_hz <= 0.0: raise ValueError("carrier_hz debe ser > 0") if modulation_hz <= 0.0: raise ValueError("modulation_hz debe ser > 0") if not 0.0 <= modulation_index <= 1.0: raise ValueError("modulation_index debe estar en [0, 1]") if duration_seconds <= 0.0: raise ValueError("duration_seconds debe ser > 0") if ramp_seconds < 0.0: raise ValueError("ramp_seconds debe ser >= 0") if chunk_frames <= 0: raise ValueError("chunk_frames debe ser > 0")
4. [L287] def synthesize_chunk( start_frame: int, n: int, config: Config, ) -> np.ndarray: """Genera un chunk PCM16 mono sin estado global ni fase acumulativa.""" frame_index = np.arange( start_frame, start_frame + n, dtype=np.float64, )
5. [L496] def verify_spectrum( path: Path, expected_hz: tuple[float, float, float], tolerance_hz: float = SPECTRUM_TOLERANCE_HZ, n_samples: int = SPECTRUM_SAMPLES, ) -> dict[str, object]: """Verifica contenido espectral real con umbral de magnitud.""" if len(expected_hz) != 3: raise ValueError("expected_hz debe contener lower/carrier/upper") if n_samples < 4_096: raise ValueError("n_samples demasiado pequeño para certificación espectral")
6. [L757] No se deben comparar hashes esperados de antemano: los hashes son propiedades del artefacto generado en esa ejecución y deben conservarse junto con el archivo para auditoría.
7. [L790] La versión resultante elimina los cuatro defectos originales. El punto que no se debe conservar del parche anterior es el criterio espectral de “hay un pico dentro de ±50 Hz”: por sí solo era un **falso positivo**, porque una señal con ruido o leakage FFT puede activar esa condición. La versión final exige además energía relativa suficiente de ambas sidebands frente a la portadora.
8. [L800] [LECCIÓN APRENDIDA CLAVE: La certificación de producción debe validar simultáneamente la matemática de la señal, el contenido espectral, el contenedor WAV, la integridad criptográfica y la semántica de publicación del archivo. Un único `True` derivado de un header correcto o de un bin FFT cercano no constituye evidencia suficiente.]

### 4.1 Precondiciones

- [L790] La versión resultante elimina los cuatro defectos originales. El punto que no se debe conservar del parche anterior es el criterio espectral de “hay un pico dentro de ±50 Hz”: por sí solo era un **falso positivo**, porque una señal con ruido o leakage FFT puede activar esa condición. La versión final exige además energía relativa suficiente de ambas sidebands frente a la portadora.
- [L792] Tampoco se conserva el patrón de `resolve()` seguido de `mkdir()`/`replace()` usando nuevamente el path completo como si la validación fuese una barrera atómica. El directorio padre se abre de forma segura y la publicación se hace con `src_dir_fd`/`dst_dir_fd`.

### 4.2 Comprobaciones

- [L7] 1. **Envolvente**: cálculo vectorizado por chunk con NumPy; no existe iteración Python por muestra en el render. 2. **Dead code**: `import struct` eliminado. 3. **Certificación espectral**: `verify_spectrum()` no se limita a comprobar que exista un bin; exige una frecuencia próxima al objetivo y una magnitud mínima de cada sideband respecto de la portadora. 4. **Sandbox**: las rutas quedan confinadas a `base_dir`/CWD, se rechazan escapes, bytes NUL y componentes de ruta simbólicos; el `rename/replace` final se ejecuta mediante descriptor del directorio padre para evitar redirecciones posteriores del path.
- [L117] total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")
- [L121] ramp_frames = int(round(ramp_seconds * sample_rate)) if ramp_frames * 2 > total_frames: raise ValueError( "La suma de ataque y release no puede superar la duración total" )
- [L496] def verify_spectrum( path: Path, expected_hz: tuple[float, float, float], tolerance_hz: float = SPECTRUM_TOLERANCE_HZ, n_samples: int = SPECTRUM_SAMPLES, ) -> dict[str, object]: """Verifica contenido espectral real con umbral de magnitud.""" if len(expected_hz) != 3: raise ValueError("expected_hz debe contener lower/carrier/upper") if n_samples < 4_096: raise ValueError("n_samples demasiado pequeño para certificación espectral")
- [L621] parser.add_argument( "output", help="Ruta .wav dentro del sandbox.", ) parser.add_argument( "--base-dir", type=Path, default=Path.cwd(), help="Raíz del sandbox. Por defecto: CWD.", ) parser.add_argument( "--duration", type=float, default=DURATION_SECONDS, help=f"Duración en segundos. Por defecto: {DURATION_SECONDS:g}", ) parser.add_argument( "--ramp-seconds", type=float, default=RAMP_SECONDS, help=f"Ataque/release. Por defecto: {RAMP_SECONDS:g}", ) parser.add_argument( "--modulation-index", type=float, default=MODULATION_INDEX, help=f"Índice AM [0,1]. Por defecto: {MODULATION_INDEX:g}", ) parser.add_argument( "--chunk-frames", type=int, default=CHUNK_FRAMES, help=f"Frames por chunk. Por defecto: {CHUNK_FRAMES}", )

### 4.3 Por que ocurre

- [L790] La versión resultante elimina los cuatro defectos originales. El punto que no se debe conservar del parche anterior es el criterio espectral de “hay un pico dentro de ±50 Hz”: por sí solo era un **falso positivo**, porque una señal con ruido o leakage FFT puede activar esa condición. La versión final exige además energía relativa suficiente de ambas sidebands frente a la portadora.
- [L287] def synthesize_chunk( start_frame: int, n: int, config: Config, ) -> np.ndarray: """Genera un chunk PCM16 mono sin estado global ni fase acumulativa.""" frame_index = np.arange( start_frame, start_frame + n, dtype=np.float64, )
- [L117] total_frames = int(round(duration_seconds * sample_rate)) if total_frames <= 0: raise ValueError("La duración produce 0 frames")
- [L747] La prueba de 3 segundos sirve como smoke/regresión. La de 1200 segundos produce:

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

