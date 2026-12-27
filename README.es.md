# ☀️ ARA 5251 · Organizador · Energía Solar Doméstica

[![CI](https://github.com/allyxzs/ara5251/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5251/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5251/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5251/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5251/)

## Acerca de
Agente local-first y trilingüe para **Energía Solar Doméstica** en el rol de **Organizador**. Organiza invitados, confirmaciones, mesas y responsabilidades.

- ☀️ Metas de energía solar doméstica
- ☀️ Kit de energía solar doméstica
- ☀️ Calendario de energía solar doméstica
- ☀️ Favoritos de energía solar doméstica

## Captura
![ARA 5251 screenshot](docs/screenshot.png)

## Demostración
![ARA 5251 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir normas y servicios oficiales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5251.cr` with specs in `spec/ara5251_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
