# Electron — Aplicações desktop e empacotamento

[Base de Conhecimento](../README.md) › Desenvolvimento

<a id="sumário"></a>

## Sumário

- [Criar um projeto](#início)
- [Empacotamento e distribuição](#pacote)
- [Segurança](#segurança)
- [Referências](#referências)

<a id="início"></a>

## Criar um projeto

Electron permite criar aplicações desktop com JavaScript, HTML e CSS, utilizando Chromium e Node.js. Para um novo projeto, utilize uma versão Node.js compatível e os pré-requisitos do [Electron Forge](https://www.electronforge.io/).

~~~sh
npm init electron-app@latest meu-app
cd meu-app
npm start
~~~
O Forge prepara o projeto e ferramentas de empacotamento. Em um projeto manual, Electron deve normalmente ser instalado como dependência de desenvolvimento (`npm install --save-dev electron`); defina o script start e o processo principal conforme o tutorial oficial. Dependências de runtime são instaladas de acordo com cada projeto (por exemplo, bootstrap, bibliotecas de imagens ou timers); não fixe versões antigas sem revisão. Versione package.json e package-lock.json, não node_modules.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="pacote"></a>

## Empacotamento e distribuição

~~~sh
npm run package
npm run make
~~~
No Forge, package cria a aplicação distribuível e make gera artefatos de instalação conforme os makers configurados. Escolha os makers para os sistemas-alvo; o fabricante, nome, ícone e arquitetura devem ser configurados para cada plataforma. O Windows pode usar Squirrel; outros sistemas possuem formatos diferentes. Builds multiplataforma podem depender de ferramentas específicas e CI no sistema-alvo. Assinatura de código e notarização podem ser exigidas para distribuição conforme a plataforma.

Para projetos antigos, electron-packager e electron-winstaller são ferramentas separadas; prefira a integração suportada pelo Forge em novos projetos. Não altere globalmente a política de execução PowerShell para Unrestricted apenas para executar npm; utilize o terminal e políticas apropriados ao ambiente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="segurança"></a>

## Segurança

Mantenha Electron e dependências atualizados. Isole contextos, mantenha nodeIntegration desativado no renderer, utilize sandbox e um preload com contextBridge de escopo mínimo quando precisar de IPC. Não exponha APIs privilegiadas indiscriminadamente a conteúdo remoto. Defina CSP, valide mensagens e restrinja navegação conforme a aplicação. Não desabilite webSecurity para facilitar o desenvolvimento.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Electron — documentação](https://www.electronjs.org/docs/latest/)
- [Electron Forge](https://www.electronforge.io/)
- [Electron — recomendações de segurança](https://www.electronjs.org/docs/latest/tutorial/security)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
