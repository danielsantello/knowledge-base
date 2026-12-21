# Compilação de projetos Go

<a href="/README.md">Base de Conhecimento</a> › <a href="/languages/go/go.md">Go</a> › Compilação de projetos Go

<a id="sumário"></a>

## Sumário

- [Compilação simples](#compilação)
- [Metadados do executável](#metadados)
- [Compilação para outros sistemas e arquiteturas](#cross-compilation)
- [Verificação](#verificação)
- [Referências](#referências)

<a id="compilação"></a>

## Compilação simples

```sh
clear
go build ./...
```

Verifica se os pacotes selecionados compilam. Para produzir um executável de um pacote main específico, informe a saída:

```sh
clear
go build -o bin/my-app ./cmd/my-app
```

Ajuste os caminhos conforme o projeto e crie a pasta de saída, se necessário. O binário pode ser executado em ambiente compatível com a plataforma para a qual foi compilado. `go build` não executa testes.

### Compilar o programa do diretório atual

```sh
clear
go build .
```

Se o pacote atual for main, o Go gera um executável. A opção `-o` permite escolher o nome e o caminho de saída:

```sh
clear
go build -o xpto .
```

No Windows, use explicitamente `-o xpto.exe` para gerar o nome desejado. Para um programa contido em um único arquivo, `go build main.go` também funciona, mas não inclui automaticamente os outros arquivos do pacote. Em projetos com vários arquivos, prefira indicar o pacote com `.` ou seu caminho.


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="metadados"></a>

## Metadados do executável

É possível preencher variáveis de string do programa no momento da linkedição, usando `-ldflags` com `-X`. Elas precisam existir no pacote indicado e ser compatíveis com a opção do linker (sem inicialização por função ou por outra variável).

Exemplo hipotético de um projeto com pacote `internal/buildinfo`:

```sh
clear
build_version="v0.1.0-dev"
build_commit="$(git rev-parse --short HEAD)"
build_date="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
mkdir -p bin
go build -trimpath \\
  -ldflags "-X example.com/my-app/internal/buildinfo.Version=$build_version -X example.com/my-app/internal/buildinfo.Commit=$build_commit -X example.com/my-app/internal/buildinfo.BuildDate=$build_date" \\
  -o bin/my-app ./cmd/my-app
```

`-trimpath` evita incorporar caminhos absolutos do sistema de arquivos nos metadados de compilação. A opção `-X` precisa apontar para variáveis existentes no projeto real. Não use esses metadados para transmitir segredos. O commit informado não identifica alterações locais que ainda não foram commitadas.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="cross-compilation"></a>

## Compilação para outros sistemas e arquiteturas

O compilador Go transforma nosso código e as dependências usadas (incluindo os componentes necessários do runtime Go) em código executável para a plataforma de destino. Não é necessário instalar o Go na máquina de destino para executar um binário compatível; dependências externas e bibliotecas nativas podem continuar necessárias.

### Consultar as plataformas

```sh
clear
go env GOOS GOARCH
go tool dist list
```

- GOOS: sistema operacional de destino, como linux, windows ou darwin (macOS).
- GOARCH: arquitetura de destino, como amd64, arm64 ou 386.

`x86` não é um valor de GOARCH. Para x86 de 64 bits, use amd64; para x86 de 32 bits, use 386 onde suportado. Consulte a saída de `go tool dist list` para conferir as combinações disponíveis na instalação.

### Gerar executáveis multiplataforma

Execute no diretório do pacote main (ou substitua o ponto pelo caminho do pacote):

```sh
clear
mkdir -p bin
GOOS=linux GOARCH=amd64 go build -o bin/my-app-linux-amd64 .
GOOS=windows GOARCH=amd64 go build -o bin/my-app-windows-amd64.exe .
GOOS=darwin GOARCH=amd64 go build -o bin/my-app-macos-amd64 .
GOOS=darwin GOARCH=arm64 go build -o bin/my-app-macos-arm64 .
```

Os dois últimos comandos geram executáveis para Macs Intel e Apple Silicon, respectivamente. As variáveis antes de cada comando se aplicam àquela execução, sem modificar permanentemente o ambiente.

Para código escrito exclusivamente em Go ou que ofereça alternativa sem cgo, pode ser possível usar `CGO_ENABLED=0`. Projetos que dependem de bibliotecas C podem precisar de um compilador C de destino, bibliotecas compatíveis e configuração específica. Compilar não comprova o funcionamento na plataforma de destino: execute testes nela quando possível.


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

### Reduzir o tamanho do executável

```sh
clear
mkdir -p bin
go build -trimpath -ldflags "-s -w" -o bin/my-app ./cmd/my-app
```

As opções de linkedição -s e -w omitem informações de símbolos e depuração (a primeira implica a segunda nas versões atuais). Podem reduzir o tamanho do binário, mas dificultam diagnósticos. Combine com -X para metadados e GOOS, GOARCH e CGO_ENABLED conforme a plataforma e dependências reais.

Consulte [Tags, checksums e releases no GitHub](/docs/git/releases.md) para verificar e distribuir os artefatos.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="verificação"></a>

## Verificação

```sh
clear
file bin/my-app
go version -m bin/my-app
```

O primeiro comando inspeciona o tipo do arquivo. O segundo exibe informações de build Go disponíveis no executável. Caso a aplicação implemente um comando próprio de versão, consulte-o também.

Exemplo específico: [compilação do go-cnpj-loader](https://github.com/danielsantello/go-cnpj-loader/blob/main/docs/desenvolvimento/compilacao.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Go - comando go](https://pkg.go.dev/cmd/go)
- [Go linker](https://pkg.go.dev/cmd/link).
- [Plataformas suportadas (GOOS e GOARCH)](https://go.dev/doc/install/source).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
