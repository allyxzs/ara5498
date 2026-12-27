# 🔒 ARA 5498 · Guia · Segurança Digital Infantil

[![CI](https://github.com/allyxzs/ara5498/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5498/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5498/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5498/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5498/)

## Sobre
Agent local-first e trilíngue para **Segurança Digital Infantil** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 🔒 Mapa de segurança digital infantil
- 🔒 Diário de segurança digital infantil
- 🔒 Perguntas sobre segurança digital infantil
- 🔒 Próximos passos em segurança digital infantil

## Print
![ARA 5498 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5498 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5498.cr` with specs in `spec/ara5498_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
