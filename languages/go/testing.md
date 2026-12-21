# Testes e análise estática em Go

<a href="/README.md">Base de Conhecimento</a> › <a href="/languages/go/go.md">Go</a> › Testes e análise estática em Go

<a id="sumário"></a>

## Sumário

- [Introdução](#introdução)
- [Executando testes](#execução)
- [Filtrando testes pelo nome](#filtros)
- [Opções úteis](#opções)
- [Análise estática](#vet)
- [Testes de integração](#integração)
- [Referências](#referências)

<a id="introdução"></a>

## Introdução

O comando `go test` compila e executa os testes definidos em arquivos `*_test.go`. Funções de teste normalmente têm a assinatura `func TestNome(t *testing.T)`. Um teste unitário verifica uma unidade isolada; testes de integração verificam a interação com componentes reais, como um banco de dados. A separação depende de como o projeto implementa e configura os testes.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="execução"></a>

## Executando testes

```sh
clear
go test ./...
```

`./...` seleciona os pacotes do módulo sob o diretório atual. Execute na raiz do módulo quando quiser verificar o projeto inteiro. A suíte pode incluir testes de integração, dependendo da configuração; não presume que serviços externos estejam disponíveis.

```sh
clear
go test ./internal/config -run '^TestValidateLoad' -v
```

Neste exemplo, selecionamos o pacote `internal/config`, filtramos os testes cujo nome começa com `TestValidateLoad` e mostramos a saída detalhada. O caminho e o nome da função são exemplos de um projeto; ajuste-os conforme o código.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="filtros"></a>

## Filtrando testes pelo nome

```sh
clear
go test ./internal/publication -run '^TestParseSourceReturnsURL$' -v
```

A opção `-run` interpreta uma expressão regular. As aspas simples no Bash preservam os caracteres da expressão.

| Expressão | Seleção |
| --- | --- |
| `^TestParseSourceReturnsURL$` | Nome exato |
| `^TestParseSourceReturnsURL` | Nome que começa com esse trecho |
| `TestParseSourceReturnsURL` | Nome que contém esse trecho |
| `ParseSource` | Nome que contém ParseSource |

Os símbolos `^` e `$` representam início e fim. Subtestes podem ser filtrados com componentes separados por barra, por exemplo `-run '^TestPayment$/^InvalidAmount$'`.

Um filtro que não encontra testes não comprova que o comportamento foi testado. Confira a saída detalhada e se os testes esperados foram executados.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="opções"></a>

## Opções úteis

| Comando | Finalidade |
| --- | --- |
| `go test -v ./...` | Exibir saída detalhada |
| `go test -count=1 ./...` | Executar sem reutilizar resultados do cache |
| `go test -race ./...` | Detectar condições de corrida nos caminhos executados, em plataformas suportadas |
| `go test -cover ./...` | Mostrar cobertura de instruções por pacote |
| `go test -list . ./internal/config` | Listar testes de primeiro nível e outros exemplos/benchmarks correspondentes, sem executá-los |

`(cached)` indica o reaproveitamento de um resultado com sucesso. `[no test files]` indica que não existem arquivos de teste naquele pacote. Cobertura não prova ausência de defeitos.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="vet"></a>

## Análise estática

```sh
clear
go vet ./...
```

O `go vet` procura construções suspeitas, como usos inconsistentes de formatos em funções de impressão. O `go test` já aplica um subconjunto de verificações do vet; executar `go vet` separadamente amplia as verificações padrão. Não substitui testes funcionais.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="integração"></a>

## Testes de integração

Um projeto pode exigir ativação explícita de integrações, usando uma variável de ambiente que o próprio código de teste reconhece.

Exemplo ilustrativo para um projeto hipotético:

```sh
clear
(
  set -a
  source .env.test
  set +a
  RUN_INTEGRATION_TESTS=1 go test -count=1 -v ./internal/database
)
```

`set -a` exporta variáveis definidas ao carregar a configuração; `set +a` desativa esse comportamento. Os parênteses limitam essas alterações ao subshell. Carregue somente arquivos de configuração confiáveis, porque `source` executa comandos do shell.

Use ambiente isolado, credenciais próprias com os privilégios mínimos necessários e dados descartáveis. Não versione segredos nem utilize credenciais de produção.

Exemplo real de configuração, testes e limpeza de schemas: [testes do go-cnpj-loader](https://github.com/danielsantello/go-cnpj-loader/blob/main/docs/desenvolvimento/testes.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Go - comando go](https://pkg.go.dev/cmd/go)
- [Pacote testing](https://pkg.go.dev/testing)
- `go help test` e `go help testflag`.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
