# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/CMakeLists.txt

- Unidades analizadas: 11
- Bytes: 2218 · SHA256: `17782df0985fad6916bdfc333104e13ab672a3220e4747aa3d023889e8827d67`
- Score maximo: 4.9000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L22) # Check for Metal support (macOS only) if(CMAKE_SYSTEM_NAME MATCHES "Darwin") execute_process( COMMAND zsh "-c" "echo \"__METAL_VERSION__\" | xcrun -sdk macosx metal ${XCRUN_FLAGS} -E -x metal -P - | tail -1 | tr -d '\n'" OUTPUT_VARIABLE ML
- (L3) # Read MLX version from top-level file (shared with Dockerfile) file(READ "${CMAKE_SOURCE_DIR}/MLX_VERSION" MLX_C_GIT_TAG) string(STRIP "${MLX_C_GIT_TAG}" MLX_C_GIT_TAG)
- (L46) # Enable CUDA backend if CUDA architectures are specified and CUDA compiler is available if(MLX_CUDA_ARCHITECTURES AND CMAKE_CUDA_COMPILER) set(MLX_BUILD_CUDA ON CACHE BOOL "Build CUDA backend for MLX" FORCE) message(STATUS "Enabling MLX CU
- (L54) FetchContent_Declare( mlx-c GIT_REPOSITORY "https://github.com/ml-explore/mlx-c.git" GIT_TAG ${MLX_C_GIT_TAG}) FetchContent_MakeAvailable(mlx-c)
- (L40) # Map CMAKE_CUDA_ARCHITECTURES to MLX_CUDA_ARCHITECTURES if not explicitly set if(NOT MLX_CUDA_ARCHITECTURES AND CMAKE_CUDA_ARCHITECTURES) set(MLX_CUDA_ARCHITECTURES ${CMAKE_CUDA_ARCHITECTURES}) message(STATUS "Using CMAKE_CUDA_ARCHITECTURE

## 2. Nucleos rankeados

### 2.1 [L22] score 4.9000 · RARO,NUM,ESTRUCT

> # Check for Metal support (macOS only) if(CMAKE_SYSTEM_NAME MATCHES "Darwin") execute_process( COMMAND zsh "-c" "echo \"__METAL_VERSION__\" | xcrun -sdk macosx metal ${XCRUN_FLAGS} -E -x metal -P - | tail -1 | tr -d '\n'" OUTPUT_VARIABLE MLX_METAL_VERSION COMMAND_ERROR_IS_FATAL ANY)

### 2.2 [L3] score 4.4792 · RARO,ESTRUCT

> # Read MLX version from top-level file (shared with Dockerfile) file(READ "${CMAKE_SOURCE_DIR}/MLX_VERSION" MLX_C_GIT_TAG) string(STRIP "${MLX_C_GIT_TAG}" MLX_C_GIT_TAG)

### 2.3 [L46] score 4.2000 · RARO,ESTRUCT

> # Enable CUDA backend if CUDA architectures are specified and CUDA compiler is available if(MLX_CUDA_ARCHITECTURES AND CMAKE_CUDA_COMPILER) set(MLX_BUILD_CUDA ON CACHE BOOL "Build CUDA backend for MLX" FORCE) message(STATUS "Enabling MLX CUDA backend with architectures: ${MLX_CUDA_ARCHITECTURES}") elseif(MLX_CUDA_ARCHITECTURES) message(WARNING "MLX_CUDA_ARCHITECTURES specified but CUDA compiler not found, CUDA backend will be disabled") endif()

### 2.4 [L54] score 3.4000 · RARO

> FetchContent_Declare( mlx-c GIT_REPOSITORY "https://github.com/ml-explore/mlx-c.git" GIT_TAG ${MLX_C_GIT_TAG}) FetchContent_MakeAvailable(mlx-c)

### 2.5 [L40] score 3.3194 · RARO,ESTRUCT

> # Map CMAKE_CUDA_ARCHITECTURES to MLX_CUDA_ARCHITECTURES if not explicitly set if(NOT MLX_CUDA_ARCHITECTURES AND CMAKE_CUDA_ARCHITECTURES) set(MLX_CUDA_ARCHITECTURES ${CMAKE_CUDA_ARCHITECTURES}) message(STATUS "Using CMAKE_CUDA_ARCHITECTURES for MLX: ${MLX_CUDA_ARCHITECTURES}") endif()

### 2.6 [L12] score 3.2000 · RARO

> function(set_target_output_directory _target) if(TARGET ${_target}) set_target_properties(${_target} PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${OLLAMA_BUILD_DIR} LIBRARY_OUTPUT_DIRECTORY ${OLLAMA_BUILD_DIR} ARCHIVE_OUTPUT_DIRECTORY ${OLLAMA_BUILD_DIR} ) endif() endfunction()

### 2.7 [L30] score 3.2000 · RARO

> if(NOT MLX_METAL_VERSION) message(STATUS "`xcrun metal` error. Setting MLX_BUILD_METAL=OFF") set(MLX_BUILD_METAL OFF) endif() else() # On Linux, disable Metal backend message(STATUS "Non-macOS platform detected. Setting MLX_BUILD_METAL=OFF") set(MLX_BUILD_METAL OFF) endif()

### 2.8 [L60] score 2.2965 · RARO

> set_target_output_directory(mlx) set_target_output_directory(mlxc)

### 2.9 [L9] score 2.0608 · RARO

> set(MLX_BUILD_GGUF OFF) set(MLX_BUILD_SAFETENSORS ON)

### 2.10 [L1] score 1.8617 · RARO

> include(FetchContent)

### 2.11 [L7] score 0.1821 · NEUTRO

> set(MLX_C_BUILD_EXAMPLES OFF)

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L54) score 3.4000 · RARO — FetchContent_Declare( mlx-c GIT_REPOSITORY "https://github.com/ml-explore/mlx-c.git" GIT_TAG ${MLX_C_GIT_TAG}) FetchContent_MakeAvailable(mlx-c)
- (L12) score 3.2000 · RARO — function(set_target_output_directory _target) if(TARGET ${_target}) set_target_properties(${_target} PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${OLLAMA_BUILD_DIR} LIBRARY_OUTPUT_DIRECTORY ${OLLAMA_BUILD_DIR} ARCHIVE_OUTPUT_DIRECTORY ${OLLAMA_BUIL
- (L30) score 3.2000 · RARO — if(NOT MLX_METAL_VERSION) message(STATUS "`xcrun metal` error
- (L60) score 2.2965 · RARO — set_target_output_directory(mlx) set_target_output_directory(mlxc)
- (L9) score 2.0608 · RARO — set(MLX_BUILD_GGUF OFF) set(MLX_BUILD_SAFETENSORS ON)

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

Sin condiciones explicitas en el texto.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin mecanismo causal declarado.
- Sin criterios de medicion.
- Sin precondiciones.

