# Git — Remotos, tags e repositórios bare

[Base de Conhecimento](../../README.md) › [Git](README.md)

<a id="sumário"></a>

## Sumário

- [Gerenciando remotos](#remotos)
- [Publicação e consulta por tag](#versões)
- [Consultas e branches](#consulta)
- [Repositório bare](#bare)
- [Verificação de identidade do servidor SSH](#host)
- [Referências](#referências)

<a id="remotos"></a>

## Gerenciando remotos

~~~sh
git remote -v
git remote add prd git@servidor.example:repos/projeto.git
git remote get-url prd
git fetch --tags prd
git tag -l
~~~
Use apenas hosts autorizados. prd é um nome local escolhido para identificar um remoto, não uma instrução de deploy. A remoção de um remoto com `git remote remove prd` remove a configuração e referências remotas locais; não apaga o repositório no servidor. Confira antes de remover. Para mudar URL e configurar chaves, consulte [autenticação SSH](github-ssh.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="versões"></a>

## Publicação e consulta por tag

~~~sh
git log --oneline
git tag -a v1.0.8 -m "v1.0.8"
git show v1.0.8
git push prd v1.0.8
git fetch --tags prd
git switch --detach v1.0.8
~~~
Antes do push, confirme que o remoto e commit são os desejados. `git switch --detach` consulta o estado exato da tag sem mudar uma branch; commits nesse estado podem ficar sem referência se não criar uma branch. Para continuar trabalhando a partir de uma versão, use `git switch -c correcao-v1.0.8 v1.0.8`. Consulte [tags e releases](releases.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="consulta"></a>

## Consultas e branches

~~~sh
git status
git log --oneline
git branch -a
git diff HEAD -- caminho/arquivo.php
~~~
O último comando compara o arquivo incluindo mudanças no staging e na árvore de trabalho contra HEAD. `git branch -d nome` remove uma branch local que não esteja em uso e esteja suficientemente mesclada; confirme primeiro. Não utilize deleção forçada como rotina.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="bare"></a>

## Repositório bare

~~~sh
git init --bare projeto.git
~~~
Um repositório bare armazena objetos Git e referências, sem árvore de trabalho. Pode ser usado em um servidor Git administrado por você, com permissões, SSH e backup planejados. Não confunda com o deploy da aplicação; prefira procedimentos de publicação explícitos.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="host"></a>

## Verificação de identidade do servidor SSH

O arquivo known_hosts armazena chaves públicas de hosts conhecidos. Não esvazie esse arquivo nem desabilite a verificação para contornar alertas. Se a chave do host mudou, confirme o fingerprint por canal independente autorizado antes de corrigir apenas a entrada específica. Consulte [SSH](../ssh-keys.md) e `man ssh-keygen`.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [git-remote](https://git-scm.com/docs/git-remote)
- [git-switch](https://git-scm.com/docs/git-switch)
- [git-init](https://git-scm.com/docs/git-init)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
