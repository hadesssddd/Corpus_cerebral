# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/README.txt

- Unidades analizadas: 37
- Bytes: 3555 · SHA256: `409765acd2efdd885e9251f1aee9214969f9a82cb92bc7bcbb35fe5e71cea1ef`
- Score maximo: 4.4000 · PROC=0 COND=0 MED=0 CAUSA=1

## 1. Sintesis extractiva

- (L3) * the SQLite library amalgamation source code file: sqlite3.c * the sqlite3.h and sqlite3ext.h header files that define the C-language interface to the sqlite3.c library file * the shell.c file used to build the sqlite3 command-line shell p
- (L51) Using Microsoft Visual C++ 2005 (or later) is recommended
- (L60) Using Microsoft Visual C++ 2012 (or later) is required
- (L86) "NSDKLIBPATH=%WindowsSdkDir%\..\10\lib\10.0.10586.0\um\x86" "PSDKLIBPATH=%WindowsSdkDir%\..\10\lib\10.0.10586.0\um\x86" "NUCRTLIBPATH=%UniversalCRTSdkDir%\..\10\lib\10.0.10586.0\ucrt\x86"
- (L95) Using Microsoft Visual C++ 2015 (or later) is required

## 2. Nucleos rankeados

### 2.1 [L3] score 4.4000 · RARO,NUM

> * the SQLite library amalgamation source code file: sqlite3.c * the sqlite3.h and sqlite3ext.h header files that define the C-language interface to the sqlite3.c library file * the shell.c file used to build the sqlite3 command-line shell program * autoconf/automake installation infrastucture for building on POSIX compliant systems * a Makefile.msc, sqlite3.rc, and Replace.cs for building with Microsoft Visual C++ on Windows

### 2.2 [L51] score 3.9000 · RARO,NUM

> Using Microsoft Visual C++ 2005 (or later) is recommended. Several Windows platform variants may be built by adding additional macros to the NMAKE command line.

### 2.3 [L60] score 3.9000 · RARO,NUM

> Using Microsoft Visual C++ 2012 (or later) is required. When using the above, something like the following macro will need to be added to the NMAKE command line as well:

### 2.4 [L86] score 3.9000 · RARO,NUM

> "NSDKLIBPATH=%WindowsSdkDir%\..\10\lib\10.0.10586.0\um\x86" "PSDKLIBPATH=%WindowsSdkDir%\..\10\lib\10.0.10586.0\um\x86" "NUCRTLIBPATH=%UniversalCRTSdkDir%\..\10\lib\10.0.10586.0\ucrt\x86"

### 2.5 [L95] score 3.9000 · RARO,NUM

> Using Microsoft Visual C++ 2015 (or later) is required. When using the above, no other macros should be needed on the NMAKE command line.

### 2.6 [L37] score 3.7000 · RARO,CAUSA

> to produce a smaller installation footprint.

### 2.7 [L101] score 3.4000 · RARO

> Additionally, preprocessor defines may be specified by using the OPTS macro on the NMAKE command line. However, not all possible preprocessor defines may be specified in this manner as some require the amalgamation to be built with them enabled (see http://www.sqlite.org/compile.html). For example, the following will work:

### 2.8 [L109] score 3.4000 · RARO

> However, the following will not compile unless the amalgamation was built with it enabled:

### 2.9 [L21] score 3.2000 · RARO

> The generic installation instructions for autoconf/automake are found in the INSTALL file.

### 2.10 [L26] score 3.2000 · RARO

> --enable-readline use readline in shell tool [default=yes] --enable-threadsafe build a thread-safe library [default=yes] --enable-dynamic-extensions support loadable extensions [default=yes]

### 2.11 [L30] score 3.2000 · RARO

> The default value for the CFLAGS variable (options passed to the C compiler) includes debugging symbols in the build, resulting in larger binaries than are necessary. Override it on the configure command line like this:

### 2.12 [L39] score 3.2000 · RARO

> Other SQLite compilation parameters can also be set using CFLAGS. For example:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L37) score 3.7000 · RARO,CAUSA — to produce a smaller installation footprint.
- (L101) score 3.4000 · RARO — Additionally, preprocessor defines may be specified by using the OPTS macro on the NMAKE command line
- (L109) score 3.4000 · RARO — However, the following will not compile unless the amalgamation was built with it enabled:
- (L21) score 3.2000 · RARO — The generic installation instructions for autoconf/automake are found in the INSTALL file.
- (L26) score 3.2000 · RARO — --enable-readline use readline in shell tool [default=yes] --enable-threadsafe build a thread-safe library [default=yes] --enable-dynamic-extensions support loadable extensions [default=yes]

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

Sin condiciones explicitas en el texto.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L37] to produce a smaller installation footprint.

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin criterios de medicion.
- Sin precondiciones.

