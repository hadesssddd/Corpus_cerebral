# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/FORENSE_AVANZADO_20260218_193750.txt

- Unidades analizadas: 11
- Bytes: 197553 · SHA256: `d11eb122809b9fded9174afc8eaedd5d0fce261bcca4cf8984ac5eb0c584512d`
- Score maximo: 4.5000 · PROC=0 COND=2 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L390) [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/[pid]/fd/ (descriptores de archivo abiertos)" [?2004l >>> /proc/[pid]/fd/ (descriptores de archivo abiertos) [?2004h$ for pid in /proc/[0-9]*; do [?2004l [?2004h> i
- (L1331) [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/hardware (info específica)" [?2004l >>> /proc/hardware (info específica) [?2004h$ cat /proc/hardware 2>/dev/null || echo "No /proc/hardware" [?2004l No /proc/hardw
- (L1) [?2004h$ [?2004l [?2004h$ echo "════════════════════════════════════════════════════════════════════�
- (L1268) processor : 1 BogoMIPS : 26.00 Features : fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp CPU implementer : 0x41 CPU architecture: 8 CPU variant : 0x1 CPU part : 0xd05 CPU revision : 0
- (L330) === /proc/29050/environ === SHELL=/data/data/com.termux/files/usr/bin/bash COLORTERM=truecolor HISTCONTROL=ignoreboth HISTSIZE=100 PREFIX=/data/data/com.termux/files/usr JAVA_HOME=/data/data/com.termux/files/usr/lib/jvm/java-17-openjdk/ SHE

## 2. Nucleos rankeados

### 2.1 [L390] score 4.5000 · RARO,COND,NUM

> [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/[pid]/fd/ (descriptores de archivo abiertos)" [?2004l >>> /proc/[pid]/fd/ (descriptores de archivo abiertos) [?2004h$ for pid in /proc/[0-9]*; do [?2004l [?2004h> if [ -d "$pid/fd" ]; then [?2004l [?2004h> echo "=== $pid/fd ===" [?2004l [?2004h> ls -la "$pid/fd" 2>/dev/null [?2004l [?2004h> fi [?2004l [?2004h> done [?2004l === /proc/22304/fd === total 0 dr-x------. 2 u0_a374 u0_a374 4 Feb 18 19:37 . dr-xr-xr-x. 9 u0_a374 u0_a374 0 Feb 18 19:34 .. lrwx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 0 -> /dev/pts/16 l-wx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 1 -> pipe:[1320213] l-wx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 2 -> pipe:[1320213] lrwx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 255 -> /dev/pts/16 === /proc/29050/fd === total 0 dr-x------. 2 u0_a374 u0_a374 4 Feb 18 19:37 . dr-xr-xr-x. 9 u0_a374 u0_a374 0 Feb 18 19:37 .. lr-x------. 1 u0_a374 u0_a374 64 Feb 18 19:37 0 -> pipe:[1320213] lrwx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 1 -> /dev/pts/16 lrwx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 2 -> /dev/pts/16 l-wx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 3 -> /data/data/com.termux/files/home/FORENSE_AVANZADO_20260218_193750.txt [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/[pid]/maps (mapas de memoria)" [?2004l >>> /proc/[pid]/maps (mapas de memoria) [?2004h$ for

### 2.2 [L1331] score 4.5000 · RARO,COND,NUM

> [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/hardware (info específica)" [?2004l >>> /proc/hardware (info específica) [?2004h$ cat /proc/hardware 2>/dev/null || echo "No /proc/hardware" [?2004l No /proc/hardware [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/device-tree (árbol de dispositivos si existe)" [?2004l >>> /proc/device-tree (árbol de dispositivos si existe) [?2004h$ ls -la /proc/device-tree/ 2>/dev/null || echo "No device-tree" [?2004l No device-tree [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /sys/class/thermal (todas las zonas térmicas)" [?2004l >>> /sys/class/thermal (todas las zonas térmicas) [?2004h$ find /sys/class/thermal -type f -name "temp" -exec echo "=== {} ===" \; -exec cat {} \; 2>/dev/null [?2004l [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /sys/class/power_supply (estado de batería)" [?2004l >>> /sys/class/power_supply (estado de batería) [?2004h$ find /sys/class/power_supply -type f -exec echo "=== {} ===" \; -exec cat {} \; 2>/dev/null [?2004l [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /sys/class/block (dispositivos de bloque)" [?2004l >>> /sys/class/block (dispositivos de bloque) [?2004h$ ls -la /sys/class/block/ 2>/dev/null [?2004l [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/bus/inp

### 2.3 [L1] score 3.9000 · RARO,NUM

> [?2004h$ [?2004l [?2004h$ echo "═══════════════════════════════════════════════════════════════════════════════" [?2004l ═══════════════════════════════════════════════════════════════════════════════ [?2004h$ echo "FORENSE AVANZADO - $(date '+%Y-%m-%d %H:%M:%S')" [?2004l FORENSE AVANZADO - 2026-02-18 19:37:50 [?2004h$ echo "═══════════════════════════════════════════════════════════════════════════════" [?2004l ═══════════════════════════════════════════════════════════════════════════════ [?2004h$ [?2004l [?2004h$ #══════════════════════════════════════════════════════════════════════════════

### 2.4 [L1268] score 3.9000 · RARO,NUM

> processor : 1 BogoMIPS : 26.00 Features : fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp CPU implementer : 0x41 CPU architecture: 8 CPU variant : 0x1 CPU part : 0xd05 CPU revision : 0

### 2.5 [L330] score 3.4000 · RARO,NUM

> === /proc/29050/environ === SHELL=/data/data/com.termux/files/usr/bin/bash COLORTERM=truecolor HISTCONTROL=ignoreboth HISTSIZE=100 PREFIX=/data/data/com.termux/files/usr JAVA_HOME=/data/data/com.termux/files/usr/lib/jvm/java-17-openjdk/ SHELL_CMD__RUNNER_NAME=terminal-session TERMUX_APP__PACKAGE_NAME=com.termux TERMUX_APP__IS_INSTALLED_ON_EXTERNAL_STORAGE=false PWD=/data/data/com.termux/files/home TERMUX__HOME=/data/data/com.termux/files/home TERMUX_VERSION=0.119.0-beta.3 TERMUX_APP__SE_INFO=default:targetSdkVersion=28:complete TERMUX__ROOTFS_DIR=/data/data/com.termux/files SYSTEMSERVERCLASSPATH=/system/framework/com.android.location.provider.jar:/system/framework/services.jar:/system_ext/framework/miui-services.jar:/apex/com.android.adservices/javalib/service-adservices.jar:/apex/com.android.adservices/javalib/service-sdksandbox.jar:/apex/com.android.appsearch/javalib/service-appsearch.jar:/apex/com.android.art/javalib/service-art.jar:/apex/com.android.compos/javalib/service-compos.jar:/apex/com.android.configinfrastructure/javalib/service-configinfrastructure.jar:/apex/com.android.healthfitness/javalib/service-healthfitness.jar:/apex/com.android.media/javalib/service-media-s.jar:/apex/com.android.ondevicepersonalization/javalib/service-ondevicepersonalization.jar:/apex/com.android.permission/javalib/service-permission.jar:/apex/com.android.rkpd/javalib/service-rkp.jar:/apex/c

## 3. Puntos ciegos (alta rareza, baja senal superficial)

No se detectaron unidades de alta rareza fuera de estructura.

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

- [L390] [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/[pid]/fd/ (descriptores de archivo abiertos)" [?2004l >>> /proc/[pid]/fd/ (descriptores de archivo abiertos) [?2004h$ for pid in /proc/[0-9]*; do [?2004l [?2004h> if [ -d "$pid/fd" ]; then [?2004l [?2004h> echo "=== $pid/fd ===" [?2004l [?2004h> ls -la "$pid/fd" 2>/dev/null [?2004l [?2004h> fi [?2004l [?2004h> done [?2004l === /proc/22304/fd === total 0 dr-x------. 2 u0_a374 u0_a374 4 Feb 18 19:37 . dr-xr-xr-x. 9 u0_a374 u0_a374 0 Feb 18 19:34 .. lrwx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 0 -> /dev/pts/16 l-wx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 1 -> pipe:[1320213] l-wx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 2 -> pipe:[1320213] lrwx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 255 -> /dev/pts/16 === /proc/29050/fd === total 0 dr-x------. 2 u0_a374 u0_a374 4 Feb 18 19:37 . dr-xr-xr-x. 9 u0_a374 u0_a374 0 Feb 18 19:37 .. lr-x------. 1 u0_a374 u0_a374 64 Feb 18 19:37 0 -> pipe:[1320213] lrwx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 1 -> /dev/pts/16 lrwx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 2 -> /dev/pts/16 l-wx------. 1 u0_a374 u0_a374 64 Feb 18 19:37 3 -> /data/data/com.termux/files/home/FORENSE_AVANZADO_20260218_193750.txt [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/[pid]/maps (mapas de memoria)" [?2004l >>> /proc/[pid]/maps (mapas de memoria) [?2004h$ for
- [L1331] [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/hardware (info específica)" [?2004l >>> /proc/hardware (info específica) [?2004h$ cat /proc/hardware 2>/dev/null || echo "No /proc/hardware" [?2004l No /proc/hardware [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/device-tree (árbol de dispositivos si existe)" [?2004l >>> /proc/device-tree (árbol de dispositivos si existe) [?2004h$ ls -la /proc/device-tree/ 2>/dev/null || echo "No device-tree" [?2004l No device-tree [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /sys/class/thermal (todas las zonas térmicas)" [?2004l >>> /sys/class/thermal (todas las zonas térmicas) [?2004h$ find /sys/class/thermal -type f -name "temp" -exec echo "=== {} ===" \; -exec cat {} \; 2>/dev/null [?2004l [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /sys/class/power_supply (estado de batería)" [?2004l >>> /sys/class/power_supply (estado de batería) [?2004h$ find /sys/class/power_supply -type f -exec echo "=== {} ===" \; -exec cat {} \; 2>/dev/null [?2004l [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /sys/class/block (dispositivos de bloque)" [?2004l >>> /sys/class/block (dispositivos de bloque) [?2004h$ ls -la /sys/class/block/ 2>/dev/null [?2004l [?2004h$ [?2004l [?2004h$ echo "" [?2004l [?2004h$ echo ">>> /proc/bus/inp

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin mecanismo causal declarado.
- Sin criterios de medicion.

