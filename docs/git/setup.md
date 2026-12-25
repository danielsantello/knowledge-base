# Git - Instalação e configuração inicial

<a href="/README.md">Base de Conhecimento</a> › Desenvolvimento › <a href="README.md">Git</a> › Configuração inicial

<a id="sumário"></a>

## Sumário

- [Instalando o Git](#instalação)
- [Configurando a identidade](#identidade)
- [Inicializando o repositório](#inicializacao)
- [Permissões em ambientes Windows e Linux](#permissoes)
- [Padronizando finais de linha](#eol)
- [Primeiro commit](#primeiro)

<a id="instalação"></a>

## Instalando o Git

No Linux/WSL, verifique se o Git está instalado:

```sh
git --version
```

Em Ubuntu ou Debian, se o comando não estiver disponível:

```sh
sudo apt update
sudo apt install git
```

Confira novamente com `git --version`. No Windows, utilize o [instalador oficial](https://git-scm.com/downloads/win) se precisar também do Git nativo; o Git do WSL é instalado e configurado separadamente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="identidade"></a>

## Configurando a identidade

```sh
git config --global user.name "Seu Nome"
git config --global user.email "seu-email@example.com"
git config --global init.defaultBranch main
```

O nome e o email são registrados nos commits; não servem como autenticação. Para repositórios públicos, pode-se utilizar o endereço noreply fornecido pelo GitHub ou outro endereço apropriado. A opção `--global` vale para a conta de usuário naquele ambiente. Se precisar de uma identidade específica para um projeto, execute os comandos sem `--global` dentro do repositório.

```sh
git config --global --get user.name
git config --global --get user.email
git config --show-origin --get user.email
```

O último comando mostra a origem da configuração efetiva. Para configurar o acesso remoto, veja [autenticação SSH no GitHub](github-ssh.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="inicializacao"></a>

## Inicializando o repositório

```sh
cd /caminho/do/projeto
git init -b main
git status
```

Utilize `git init` apenas quando desejar iniciar um repositório local. Se o projeto já tem um repositório remoto, prefira [cloná-lo](clone.md). Antes do primeiro commit, prepare o `.gitignore` conforme o projeto para excluir segredos, dependências geradas, caches e artefatos locais.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="permissoes"></a>

## Permissões em ambientes Windows e Linux

Em sistemas de arquivos que não preservam corretamente o bit executável (por exemplo, algumas montagens do Windows no WSL), o Git pode indicar mudanças de modo que não representam alterações intencionais.

Confira a configuração e o sistema de arquivos antes de alterá-la:

```sh
git config --show-origin --get core.fileMode
git diff --summary
```

Se necessário, ajuste somente o repositório afetado:

```sh
git config --local core.fileMode false
git config --local --get core.fileMode
```

Isso faz o Git desconsiderar diferenças do bit executável na árvore de trabalho; pode ocultar mudanças legítimas nesse atributo. Evite aplicar globalmente sem necessidade. Em repositórios no sistema de arquivos Linux do WSL, preserve a configuração padrão quando ela funciona corretamente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="eol"></a>

## Padronizando finais de linha

Adicione um arquivo `.gitattributes` à raiz do projeto para compartilhar as regras de normalização entre colaboradores:

```gitattributes
* text=auto
*.php text eol=lf
*.js text eol=lf
*.css text eol=lf
*.json text eol=lf
*.md text eol=lf
*.sh text eol=lf
```

- `text=auto`: detecta arquivos de texto para normalização.
- `eol=lf`: define finais de linha LF para os tipos listados, inclusive no checkout.
- Arquivos especiais que exigem CRLF ou são binários podem receber regras específicas.

Em um repositório já existente, renormalize somente em uma mudança planejada, com a árvore de trabalho limpa, para evitar misturar alterações:

```sh
git add .gitattributes
git add --renormalize .
git diff --cached --stat
git diff --cached
```

Confirme que a mudança não alterou binários ou conteúdo não relacionado e faça um commit separado. Consulte a [documentação de gitattributes](https://git-scm.com/docs/gitattributes).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="primeiro"></a>

## Primeiro commit

Revise os arquivos antes de adicioná-los. Em um repositório novo, após configurar o `.gitignore` e a identidade:

```sh
git status --short
git add .
git status --short
git diff --cached --check
git diff --cached
git commit -m "Initial commit"
git log --oneline
git status --short
```

O `git add .` adiciona arquivos novos e alterações não ignoradas; portanto, confira cuidadosamente o staging e não inclua senhas, tokens ou dados particulares. Em mudanças posteriores, prefira adicionar arquivos por assunto.

Veja também [Revisão e publicação de commits](commit-workflow.md).

- [Git - First-Time Git Setup](https://git-scm.com/book/en/v2/Getting-Started-First-Time-Git-Setup)
- [git config](https://git-scm.com/docs/git-config)
- [git init](https://git-scm.com/docs/git-init)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
