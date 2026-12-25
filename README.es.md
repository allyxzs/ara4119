# 🦜 ARA 4119 · Guía · Aves de compañía

[![CI](https://github.com/allyxzs/ara4119/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4119/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4119/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4119/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4119/)

## Acerca de
Agente de cuidado de mascotas local-first y trilingüe para **Aves de compañía** en el rol de **Guía**. Orientación educativa, mitos y verdades y preguntas frecuentes.

- 🦜 Limpieza de la jaula
- 🦜 Tiempo de vuelo
- 🦜 Verduras frescas
- 🦜 Momento de canto

## Captura
![ARA 4119 screenshot](docs/screenshot.png)

## Demostración
![ARA 4119 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos de la mascota y del tutor quedan en tu navegador (localStorage), sin cuentas y sin rastreo. El contenido de salud es educativo y no reemplaza al veterinario.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4119.cr` with specs in `spec/ara4119_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
