# Git - Autenticação SSH no GitHub

[Base de Conhecimento](../../README.md) › [Git](README.md)

<a id="sumário"></a>
## Sumário

- [Preparando a chave SSH no Linux ou WSL](#chave)
- [Alterando a URL do repositório remoto](#remote)

<a id="chave"></a>
## Preparando a chave SSH no Linux ou WSL

Consulte [SSH - Autenticação por Chaves](../ssh-keys.md) para entender o par de chaves. Verifique primeiro as chaves existentes:

```sh
ls -al ~/.ssh
```

Caso não possua uma chave adequada, gere uma com passphrase:

```sh
ssh-keygen -t ed25519 -C "seu-email@example.com"
```

Não sobrescreva uma chave existente sem verificar seu uso. No Bash, inicie o agente e adicione a chave (ajuste o nome do arquivo se necessário):

```sh
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
ssh-add -l
cat ~/.ssh/id_ed25519.pub
```

No GitHub, acesse Settings → SSH and GPG keys e cadastre somente a chave pública (`.pub`). Nunca envie a chave privada. Confira a identidade do servidor na [lista oficial de fingerprints](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints) antes de aceitar uma chave de host pela primeira vez.

```sh
ssh -T git@github.com
```

A resposta de autenticação bem-sucedida informa que o GitHub não oferece acesso a shell interativo; o comando pode retornar status 1 mesmo autenticando corretamente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="remote"></a>
## Alterando a URL do repositório remoto

Dentro do repositório local:

```sh
git remote -v
git remote set-url origin git@github.com:USUARIO/REPOSITORIO.git
git remote -v
git pull
```

Substitua `USUARIO/REPOSITORIO` pelo repositório correto. O comando `set-url` altera somente o endereço do remoto; não altera o histórico. `git pull` integra alterações remotas à branch atual, então confira a branch e as alterações locais antes de executá-lo.

- [Gerando uma chave SSH](https://docs.github.com/pt/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
- [Gerenciando repositórios remotos](https://docs.github.com/pt/get-started/git-basics/managing-remote-repositories)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>
