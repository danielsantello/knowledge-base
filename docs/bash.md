# Bash - variáveis de ambiente e medição de tempo

<a href="/README.md">Base de Conhecimento</a> › Infraestrutura › Linux › Bash - variáveis de ambiente e medição de tempo

<a id="sumário"></a>

## Sumário

- [Variáveis do shell e do ambiente](#ambiente)
- [PATH - localização de executáveis](#path)
- [Entrada, saída e redirecionamento](#redirecionamento)
- [Carregar variáveis de um arquivo](#variáveis)
- [Limitar o ambiente a uma execução](#subshell)
- [Medir tempo com time](#time)
- [Referências](#referências)

<a id="ambiente"></a>

## Variáveis do shell e do ambiente

~~~sh
STUFF=blah
printf '%s\n' "$STUFF"
export STUFF
bash -c 'printf "%s\\n" "$STUFF"'
unset STUFF
STUFF=teste bash -c 'printf "%s\\n" "$STUFF"'
~~~
Uma variável do shell existe naquele shell. export marca a variável para ser herdada pelos processos filhos iniciados depois; não altera shells independentes nem o processo pai. O último comando define STUFF apenas no ambiente do processo bash chamado. Não coloque espaços em torno do sinal de atribuição. Use aspas ao expandir valores, para evitar divisão de palavras e globbing. unset remove a variável. env mostra o ambiente exportado, mas pode revelar segredos; não cole sua saída integral em logs ou chats.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="path"></a>

## PATH - localização de executáveis

~~~sh
printf '%s\n' "$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$PATH:/opt/exemplo/bin"
command -v curl
~~~
PATH é uma lista de diretórios separados por dois-pontos, consultados para localizar executáveis. Inserir no início dá prioridade; no fim, serve como alternativa. Os comandos são exemplos independentes, ajuste aos diretórios reais e confiáveis. Evite diretórios graváveis por terceiros, entradas vazias (que podem representar o diretório atual) ou . no PATH. A exportação vale para a sessão; mudanças persistentes dependem do tipo de shell e arquivos de inicialização (por exemplo ~/.bashrc em Bash interativo não-login). Confira antes de alterar arquivos globais e evite repetir entradas.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="redirecionamento"></a>

## Entrada, saída e redirecionamento

Os descritores mais comuns são 0 (stdin, entrada padrão), 1 (stdout, saída padrão) e 2 (stderr, erros).


~~~sh
printf '%s\n' primeira > exemplo.txt
printf '%s\n' segunda >> exemplo.txt
sort < exemplo.txt > ordenado.txt
comando > saida.log 2> erros.log
comando >> saida.log 2>&1
comando | less
~~~

`>` cria ou sobrescreve o arquivo; `>>` anexa; `<` fornece a entrada; `2>` redireciona erros; `2>&1` duplica o destino de stdout para stderr. A ordem importa: `comando > saida.log 2>&1` redireciona ambos ao arquivo, enquanto `comando 2>&1 > saida.log` mantém stderr no destino anterior de stdout. O pipe `|` conecta stdout de um comando à entrada do seguinte; não mistura stderr automaticamente. A palavra comando é um placeholder. Não redirecione saída ao arquivo lido pelo mesmo comando (pode truncar antes da leitura). Para evitar sobrescrita acidental no Bash, considere set -C (noclobber), lembrando que a opção altera a sessão.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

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
