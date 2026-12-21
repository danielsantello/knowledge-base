# Compilação de projetos Go

<a href="/README.md">Base de Conhecimento</a> › <a href="/languages/go/go.md">Go</a> › Compilação de projetos Go

<a id="sumário"></a>

## Sumário

- [Compilação simples](#compilação)
- [Metadados do executável](#metadados)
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

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
