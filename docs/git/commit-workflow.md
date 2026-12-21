# Revisão e publicação de commits

<a href="/README.md">Base de Conhecimento</a> › Desenvolvimento › <a href="README.md">Git</a> › Revisão e publicação de commits

<a id="sumário"></a>

## Sumário

- [Antes do staging](#antes)
- [Preparando um commit coeso](#staging)
- [Commit e publicação](#publicação)
- [Referências](#referências)

<a id="antes"></a>

## Antes do staging

```sh
clear
git status --short
git diff --check
git diff
```

`git status --short` mostra o estado resumido. A primeira coluna representa o index (staging); a segunda, a árvore de trabalho. `??` representa arquivos não rastreados.

`git diff --check` sinaliza problemas de whitespace e marcadores de conflito introduzidos no diff ainda não preparado. Sem saída e com código de saída zero, não foram encontrados esses problemas. O diff não inclui arquivos não rastreados. Teste a aplicação também.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="staging"></a>

## Preparando um commit coeso

Adicione somente os arquivos relacionados à mudança atual. Exemplo de projeto Go:

```sh
clear
git add \\
  .env.example \\
  internal/config/config.go \\
  internal/config/config_test.go
```

Não adicione o `.env` real. Confira os arquivos e evite incluir mudanças de outros assuntos.

```sh
clear
git status --short
git diff --cached --check
git diff --cached --stat
git diff --cached
```

| Comando | Finalidade |
| --- | --- |
| `git diff` | Comparar arquivos rastreados na árvore de trabalho com o staging |
| `git diff --cached` | Comparar o staging com o último commit |
| `git diff --cached --check` | Verificar problemas no conteúdo preparado |
| `git diff --cached --stat` | Resumir arquivos e linhas alteradas |

O resumo quantitativo não substitui a leitura do diff completo. Revise segredos, escopo, arquivos e possíveis regressões.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="publicação"></a>

## Commit e publicação

Após revisão e testes, registre a alteração:

```sh
clear
git commit -m "feat: add workspace configuration"
git status --short
```

Uma saída vazia do status indica uma árvore de trabalho limpa conforme as regras do Git, mas não comprova que o commit já foi enviado.

Confirme a branch e o remoto:

```sh
clear
git status -sb
git remote -v
```

Se o fluxo autorizado for publicar a branch main diretamente:

```sh
clear
git push origin main
git status -sb
```

Em repositórios que exigem pull request, publique a branch de trabalho e siga o fluxo de revisão, sem contornar proteções. A mensagem do commit deve refletir a alteração de fato realizada.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Git status](https://git-scm.com/docs/git-status)
- [Git diff](https://git-scm.com/docs/git-diff)
- [Git commit](https://git-scm.com/docs/git-commit)
- [Conventional Commits](https://www.conventionalcommits.org/pt-br/).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
