# Revisão e publicação de commits

<a href="/README.md">Base de Conhecimento</a> › Desenvolvimento › <a href="README.md">Git</a> › Revisão e publicação de commits

<a id="sumário"></a>

## Sumário

- [Antes do staging](#antes)
- [Preparando um commit coeso](#staging)
- [Commit e publicação](#publicação)
- [Conventional Commits](#conventional-commits)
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
| `git diff --cached` (ou `--staged`) | Comparar o staging com o último commit (ou histórico vazio no primeiro commit) |
| `git diff HEAD` | Comparar arquivos rastreados no estado local com o último commit, quando HEAD existe |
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

<a id="conventional-commits"></a>

## Conventional Commits

Convenção de mensagens no formato tipo, escopo opcional e descrição: `tipo(escopo): descrição`. Os tipos abaixo são convenções úteis; feat e fix têm semântica definida na especificação, enquanto os demais podem variar de acordo com o projeto.

| Tipo | Finalidade |
| --- | --- |
| feat | Nova funcionalidade |
| fix | Correção de defeito |
| docs | Documentação |
| test | Testes |
| refactor | Reorganização sem alterar o comportamento pretendido |
| chore | Manutenção e preparação técnica |
| build | Compilação ou dependências |
| ci | Integração e entrega contínuas |

Exemplos: `chore: initialize Go project` e `refactor: use structured server logging`. Para uma mudança Go, formate os arquivos alterados com gofmt e execute go test ./... antes de preparar o commit. No primeiro push de uma branch autorizada, `git push -u origin main` configura seu upstream; depois, git push usa a configuração de push aplicável. Confirme remoto, branch e estado antes de publicar.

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
