# Tags, checksums e releases no GitHub

<a href="/README.md">Base de Conhecimento</a> › Desenvolvimento › <a href="README.md">Git</a> › Tags, checksums e releases no GitHub

<a id="sumário"></a>

## Sumário

- [Conceitos](#conceitos)
- [Gerar e validar checksum](#checksum)
- [Criar e publicar uma tag](#tag)
- [Criar release em rascunho](#release)
- [Referências](#referências)

<a id="conceitos"></a>

## Conceitos

Uma tag Git indica um ponto do histórico. Uma release no GitHub associa uma tag a notas e arquivos de distribuição. Compilar um binário com metadados de versão não cria uma tag.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="checksum"></a>

## Gerar e validar checksum

Antes de gerar o artefato, confira o commit, o estado da árvore de trabalho e os testes. O binário deve corresponder ao commit da versão. Consulte [Compilação em Go](/languages/go/build.md).

```bash
clear
(
  cd bin || exit 1
  sha256sum my-app_linux_amd64 > my-app_linux_amd64.sha256
)
```

O arquivo gerado registra o digest SHA-256 e o nome do executável. Gere-o depois de finalizar o binário; o operador > substitui um arquivo existente.

```bash
clear
cat bin/my-app_linux_amd64.sha256
(
  cd bin || exit 1
  sha256sum --check my-app_linux_amd64.sha256
)
```

O checksum verifica a integridade em relação ao digest informado, mas não autentica por si só a autoria do arquivo.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="tag"></a>

## Criar e publicar uma tag

```bash
clear
git status --short
git log -1 --oneline
```

Com o commit correto e a versão ainda não utilizada, crie uma tag anotada:

```bash
clear
git tag --annotate v0.1.0 --message "v0.1.0"
```

Ela contém metadados e uma mensagem. Sem commit explícito, aponta para HEAD.

```bash
clear
git show --no-patch --decorate v0.1.0
git rev-list -n 1 v0.1.0
```

Confirme que o commit corresponde à compilação. Publique somente a tag:

```bash
clear
git push origin refs/tags/v0.1.0
```

A publicação da tag não substitui a publicação da branch. Evite sobrescrever tags de versões já distribuídas.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="release"></a>

## Criar release em rascunho

Com GitHub CLI instalado, autenticado e no repositório correto:

```bash
clear
gh auth status
gh repo view
```

Prepare previamente o binário, o checksum e o arquivo de notas:

```bash
clear
gh release create v0.1.0 \
  bin/my-app_linux_amd64 \
  bin/my-app_linux_amd64.sha256 \
  --title "v0.1.0" \
  --notes-file bin/release-notes-v0.1.0.md \
  --verify-tag \
  --draft
```

A opção verify-tag exige que a tag já exista no remoto; draft mantém a release como rascunho. A tag em si já foi publicada. Revise notas, tag, artefatos e checksums antes da publicação da release.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Git tag](https://git-scm.com/docs/git-tag).
- [GitHub CLI - gh release create](https://cli.github.com/manual/gh_release_create).
- [GNU Coreutils - SHA utilities](https://www.gnu.org/software/coreutils/manual/html_node/sha2-utilities.html).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
