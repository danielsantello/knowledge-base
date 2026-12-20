# tree

<a href="/README.md">Base de Conhecimento</a> › Infraestrutura › tree

<a id="sumário"></a>

## Sumário

- [Introdução](#introdução)
- [Instalação](#instalação)
- [Exibindo a estrutura de diretórios](#estrutura)
- [Ignorando arquivos e diretórios](#ignorando)
- [Principais opções](#opções)
- [Combinações úteis](#combinações)
- [Exportando a estrutura](#exportando)
- [Referências](#referências)

<a id="introdução"></a>

## Introdução

O comando `tree` exibe os arquivos e diretórios de forma hierárquica, permitindo visualizar a estrutura de um projeto sem precisar abrir cada pasta.

É útil para documentar a organização de um repositório, analisar sua arquitetura ou compartilhar sua estrutura com outra pessoa ou ferramenta de IA. Ao contrário de enviar o código-fonte, a listagem mostra os nomes dos arquivos e diretórios, não seus conteúdos.

Os exemplos deste documento utilizam Linux (Ubuntu ou Debian), inclusive no WSL.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="instalação"></a>

## Instalação

Verificar se o comando está disponível e identificar a versão:

```sh
tree --version
```

Caso não esteja instalado, executar no terminal Linux:

```sh
sudo apt update
sudo apt install tree
```

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="estrutura"></a>

## Exibindo a estrutura de diretórios

Exibir a estrutura a partir do diretório atual:

```sh
tree
```

Exibir um diretório específico, sem precisar acessá-lo:

```sh
tree src
```

Exemplo ilustrativo de saída:

```text
.
├── composer.json
├── composer.lock
├── public
│   └── index.php
├── src
│   ├── Customer
│   │   ├── Application
│   │   │   └── RegisterCustomerService.php
│   │   └── Domain
│   │       └── Customer.php
│   └── bootstrap.php
└── tests
    └── CustomerTest.php
```

Por padrão, ao final da listagem, o comando informa a quantidade de diretórios e arquivos exibidos.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="ignorando"></a>

## Ignorando arquivos e diretórios

A opção `-I` (letra I maiúscula) exclui da visualização os nomes que correspondem ao padrão informado.

Comando de referência para compartilhar a estrutura de um projeto sem poluir a saída com dependências, recursos visuais e arquivos auxiliares:

```sh
tree -I "files|adm|img|css|fonts|docs|vendor|.git|node_modules|cache|logs|_*|.*"
```

| Parte | Finalidade |
| --- | --- |
| `files\|adm\|img\|css\|fonts\|docs` | Ocultar nomes definidos na lista original de exclusões. |
| `vendor\|node_modules` | Ocultar diretórios normalmente destinados a dependências. |
| `.git` | Ocultar o diretório de controle de versão, caso os ocultos sejam exibidos. |
| `cache\|logs` | Ocultar nomes associados a cache e logs. |
| `_*` | Ocultar nomes que começam com sublinhado. |
| `.*` | Ocultar nomes que começam com ponto, caso os ocultos sejam exibidos. |
| `\|` | Separar padrões alternativos; basta corresponder a um deles para ser excluído. |

Os padrões são interpretados pelo `tree` como curingas, e não como expressões regulares. As aspas impedem que o shell interprete os asteriscos ou as barras verticais antes de executar o comando.

Por padrão, `tree` já omite nomes iniciados por ponto. Assim, `.git` e `.*` são redundantes sem a opção `-a`, mas foram mantidos no comando original.

A exclusão é aplicada na listagem, inclusive aos diretórios encontrados em níveis internos. Nenhum arquivo ou diretório é removido do disco.

A lista pode ser ajustada conforme o projeto. Por exemplo, retire `docs`, `adm` ou `css` se for necessário analisar essas áreas. O padrão `logs` não exclui automaticamente `log` ou arquivos terminados em `.log`.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="opções"></a>

## Principais opções

| Opção | Finalidade | Exemplo |
| --- | --- | --- |
| `-L N` | Limitar a profundidade da árvore a N níveis. | `tree -L 2` |
| `-d` | Exibir somente diretórios. | `tree -d` |
| `-a` | Incluir arquivos e diretórios ocultos. | `tree -a` |
| `-I padrão` | Ignorar nomes que correspondam ao padrão. | `tree -I "vendor\|node_modules"` |
| `-P padrão` | Filtrar arquivos por padrão, mantendo a estrutura de diretórios. | `tree -P "*.php"` |
| `--prune` | Omitir diretórios que ficarem vazios na listagem. | `tree --prune` |
| `--dirsfirst` | Exibir diretórios antes dos arquivos. | `tree --dirsfirst` |
| `--noreport` | Omitir a contagem final de arquivos e diretórios. | `tree --noreport` |
| `-n` | Desativar a colorização da saída. | `tree -n` |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="combinações"></a>

## Combinações úteis

### Visão resumida de um projeto

```sh
tree -L 3 -I "vendor|node_modules|cache|log|logs"
```

### Somente a estrutura de pastas

```sh
tree -d -L 4 -I "vendor|node_modules"
```

### Somente arquivos PHP

```sh
tree -P "*.php" -I "vendor" --prune
```

### Excluir arquivos ignorados pelo Git

Em versões que suportam a opção `--gitignore`:

```sh
tree --gitignore -I ".git|vendor|node_modules"
```

A opção considera padrões de arquivos `.gitignore`. Consulte `tree --help` para confirmar sua disponibilidade na versão instalada.

Ela não garante que a saída contenha somente arquivos versionados ou que esteja livre de informações sensíveis.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="exportando"></a>

## Exportando a estrutura

Para salvar a saída em um arquivo de texto:

```sh
tree -n -I "vendor|node_modules|cache|logs|estrutura.txt" > estrutura.txt
```

O operador `>` cria o arquivo ou substitui seu conteúdo anterior. O nome `estrutura.txt` é excluído da própria listagem para que o arquivo gerado não apareça nela.

Antes de compartilhar a listagem, revise os nomes exibidos. Mesmo sem mostrar o conteúdo dos arquivos, ela pode revelar caminhos, configurações, nomes internos ou a existência de backups. Não inclua automaticamente bancos de dados, dumps ou artefatos privados em uma documentação pública.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- Manual da versão instalada: `man tree`.
- Ajuda rápida: `tree --help`.
- [Ubuntu Manpage - tree](https://manpages.ubuntu.com/manpages/jammy/man1/tree.1.html).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
