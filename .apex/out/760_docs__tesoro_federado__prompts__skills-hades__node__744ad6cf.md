# docs/tesoro_federado/prompts/skills-hades/node_modules/adm-zip/README.md

- Unidades analizadas: 25
- Bytes: 2894 · SHA256: `9d05e156889b1475cdee97a13ed84a4abee0d752b2aaa28ded5359fcf45df901`
- Score maximo: 3.9000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L36) // reading archives var zip = new AdmZip("./my_file.zip"); var password = "1234567890"; var zipEntries = zip.getEntries(); // an array of ZipEntry records - add password parameter if entries are password protected
- (L41) zipEntries.forEach(function (zipEntry) { console.log(zipEntry.toString()); // outputs zip entries information if (zipEntry.entryName == "my_file.txt") { console.log(zipEntry.getData().toString("utf8")); } }); // outputs the content of some_
- (L57) // add file directly var content = "inner content of the file"; zip.addFile("test.txt", Buffer.from(content, "utf8"), "entry comment goes here"); // add local file zip.addLocalFile("/home/me/some_picture.png"); // get everything as a buffer
- (L78) ```javascript const AdmZip = require("adm-zip"); const OriginalFs = require("original-fs");
- (L82) // reading archives const zip = new AdmZip("./my_file.zip", { fs: OriginalFs }); 

## 2. Nucleos rankeados

### 2.1 [L36] score 3.9000 · RARO,NUM

> // reading archives var zip = new AdmZip("./my_file.zip"); var password = "1234567890"; var zipEntries = zip.getEntries(); // an array of ZipEntry records - add password parameter if entries are password protected

### 2.2 [L41] score 3.9000 · RARO,NUM

> zipEntries.forEach(function (zipEntry) { console.log(zipEntry.toString()); // outputs zip entries information if (zipEntry.entryName == "my_file.txt") { console.log(zipEntry.getData().toString("utf8")); } }); // outputs the content of some_folder/my_file.txt console.log(zip.readAsText("some_folder/my_file.txt")); // extracts the specified file to the specified location zip.extractEntryTo(/*entry name*/ "some_folder/my_file.txt", /*target path*/ "/home/me/tempfolder", /*maintainEntryPath*/ false, /*overwrite*/ true); // extracts everything zip.extractAllTo(/*target path*/ "/home/me/zipcontent/", /*overwrite*/ true);

### 2.3 [L57] score 3.9000 · RARO,NUM

> // add file directly var content = "inner content of the file"; zip.addFile("test.txt", Buffer.from(content, "utf8"), "entry comment goes here"); // add local file zip.addLocalFile("/home/me/some_picture.png"); // get everything as a buffer var willSendthis = zip.toBuffer(); // or write everything to disk zip.writeZip(/*target file name*/ "/home/me/files.zip");

### 2.4 [L78] score 3.4000 · RARO

> ```javascript const AdmZip = require("adm-zip"); const OriginalFs = require("original-fs");

### 2.5 [L82] score 3.4000 · RARO

> // reading archives const zip = new AdmZip("./my_file.zip", { fs: OriginalFs }); . . . ``` ## Security

### 2.6 [L5] score 3.3805 · RARO

> <a href="https://github.com/cthackers/adm-zip/actions/workflows/ci.yml"> <img src="https://github.com/cthackers/adm-zip/actions/workflows/ci.yml/badge.svg" alt="Build Status"> </a>

### 2.7 [L3] score 3.3511 · RARO

> ADM-ZIP is a pure JavaScript implementation for zip data compression for [NodeJS](https://nodejs.org/).

### 2.8 [L21] score 3.2000 · RARO

> - decompress zip files directly to disk or in memory buffers - compress files and store them to disk in .zip format or in compressed buffers - update content of/add new/delete files from an existing .zip

### 2.9 [L74] score 3.2000 · RARO

> ADM-ZIP has supported electron **original-fs** for years without any user interractions but it causes problem with bundlers like rollup etc. For continuing support **original-fs** or any other custom file system module. There is possible specify your module by **fs** option in ADM-ZIP constructor.

### 2.10 [L90] score 3.1758 · RARO

> Please report security vulnerabilities privately. See [SECURITY.md](./SECURITY.md).

### 2.11 [L70] score 3.1735 · RARO

> For more detailed information please check out the [wiki](https://github.com/cthackers/adm-zip/wiki).

### 2.12 [L27] score 2.5559 · RARO

> There are no other nodeJS libraries that ADM-ZIP is dependent of

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L78) score 3.4000 · RARO — ```javascript const AdmZip = require("adm-zip"); const OriginalFs = require("original-fs");
- (L82) score 3.4000 · RARO — // reading archives const zip = new AdmZip("./my_file.zip", { fs: OriginalFs }); 
- (L5) score 3.3805 · RARO — <a href="https://github.com/cthackers/adm-zip/actions/workflows/ci.yml"> <img src="https://github.com/cthackers/adm-zip/actions/workflows/ci.yml/badge.svg" alt="Build Status"> </a>
- (L3) score 3.3511 · RARO — ADM-ZIP is a pure JavaScript implementation for zip data compression for [NodeJS](https://nodejs.org/).
- (L21) score 3.2000 · RARO — - decompress zip files directly to disk or in memory buffers - compress files and store them to disk in .zip format or in compressed buffers - update content of/add new/delete files from an existing .zip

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

