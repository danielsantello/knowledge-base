# Bash - variáveis de ambiente e medição de tempo

<a href="/README.md">Base de Conhecimento</a> › Infraestrutura › Linux › Bash - variáveis de ambiente e medição de tempo

<a id="sumário"></a>

## Sumário

- [Carregar variáveis de um arquivo](#variáveis)
- [Limitar o ambiente a uma execução](#subshell)
- [Medir tempo com time](#time)
- [Referências](#referências)

<a id="variáveis"></a>

## Carregar variáveis de um arquivo

Algumas aplicações leem configurações do ambiente. O arquivo `.env` não é carregado automaticamente pelo Bash ou Go; isso depende da aplicação.

```bash
clear
set -a
source .env
set +a
```

| Comando | Finalidade |
| --- | --- |
| `set -a` | Exportar automaticamente variáveis criadas ou alteradas para processos filhos. |
| `source .env` | Executar o arquivo no shell atual. |
| `set +a` | Desativar a exportação automática sem remover as variáveis já exportadas. |

Use somente arquivos confiáveis, com sintaxe válida para Bash, pois source executa comandos. Nunca versione arquivos de configuração com segredos.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="subshell"></a>

## Limitar o ambiente a uma execução

```bash
clear
(
  set -a
  source .env || exit 1
  set +a
  go run ./cmd/my-app serve
)
```

Os parênteses criam um subshell. As alterações de variáveis feitas dentro dele não permanecem no shell pai. Isso não desfaz gravações em disco ou alterações em bancos de dados. Ajuste o comando ao projeto.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="time"></a>

## Medir tempo com time

```bash
clear
time go test -count=1 ./...
```

O Bash também permite medir grupos de comandos:

```bash
clear
time (
  set -a
  source .env || exit 1
  set +a
  go run ./cmd/my-app process
)
```

| Campo | Significado |
| --- | --- |
| real | Tempo decorrido de relógio. |
| user | Tempo de CPU em modo usuário dos processos medidos. |
| sys | Tempo de CPU em modo kernel dos processos medidos. |

Com go run, a medição inclui a preparação/compilação e a execução. O cache pode influenciar o resultado. Compile antes se desejar medir somente a execução do binário. A CPU de serviços externos, como um MySQL em outro processo, não está necessariamente incluída; o tempo real inclui a espera pelos serviços.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Manual do Bash](https://www.gnu.org/software/bash/manual/).
- `help set`, `help source` e `help time`, no Bash.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
