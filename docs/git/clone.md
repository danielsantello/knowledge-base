# Clonagem de repositórios

<a href="/README.md">Base de Conhecimento</a> › Desenvolvimento › <a href="README.md">Git</a> › Clonagem de repositórios

<a id="sumário"></a>

## Sumário

- [Clonagem básica](#clonagem)
- [Clonar diretamente no diretório atual](#diretório)
- [Copiar somente uma pasta de um repositório](#pasta)
- [Referências](#referências)

<a id="clonagem"></a>

## Clonagem básica

```sh
clear
git clone URL_DO_REPOSITORIO
```

Substitua URL_DO_REPOSITORIO pela URL real. O Git cria um diretório, baixa o repositório e configura o remoto origin. Também é possível especificar o nome do diretório de destino:

```sh
clear
git clone URL_DO_REPOSITORIO meu-projeto
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="diretório"></a>

## Clonar diretamente no diretório atual

```sh
clear
git clone URL_DO_REPOSITORIO .
```

O ponto indica o diretório atual. Se ele já existir, precisa estar vazio, inclusive de arquivos ocultos. Confira com `ls -la` antes de clonar. Não apague conteúdo de uma pasta existente apenas para forçar a clonagem.


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="pasta"></a>

## Copiar somente uma pasta de um repositório

Quando desejamos estudar um exemplo dentro de um repositório maior sem incorporar seu histórico ao nosso projeto, podemos usar um clone temporário e copiar os arquivos necessários.

Exemplo inspirado nos estudos do curso Go Expert. Execute em um diretório novo e vazio, após confirmar que a pasta de origem existe no repositório:

```bash
clear
(
  set -e
  if [ -n "$(ls -A .)" ]; then
    echo "O diretório de destino precisa estar vazio."
    exit 1
  fi
  temp_dir="$(mktemp -d)"
  trap 'rm -rf -- "$temp_dir"' EXIT
  git clone --depth 1 https://github.com/devfullcycle/goexpert.git "$temp_dir/repo"
  test -d "$temp_dir/repo/20-CleanArch"
  cp -a "$temp_dir/repo/20-CleanArch/." .
)
```

| Parte | Finalidade |
| --- | --- |
| `mktemp -d` | Cria um diretório temporário exclusivo. |
| `--depth 1` | Limita o histórico baixado; ainda clona a árvore da branch selecionada. |
| `cp -a origem/. .` | Copia o conteúdo da pasta, inclusive arquivos ocultos, preservando atributos quando possível. |
| `trap ... EXIT` | Remove apenas o diretório temporário criado para esse procedimento quando o subshell termina. |
| `set -e` | Interrompe este fluxo se um dos comandos falhar. |

A pasta `20-CleanArch` é o exemplo das anotações originais; se ela tiver sido movida ou renomeada, identifique o caminho correto antes de copiar. O clone temporário não transfere o histórico Git da raiz para a pasta de destino. Os arquivos copiados podem depender de outros diretórios do repositório original.

Confira os arquivos copiados, a licença e atribuições antes de reutilizar código de terceiros. O procedimento não cria um novo repositório no destino; use `git init` separadamente, se necessário.


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Git clone](https://git-scm.com/docs/git-clone).
- [Revisão e publicação de commits](commit-workflow.md).


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
