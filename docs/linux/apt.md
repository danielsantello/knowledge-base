# Linux - APT e gerenciamento de pacotes

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [APT, apt-get, apt-cache e dpkg](#conceitos)
- [Consulta, instalação e atualização](#comandos)
- [Fontes de pacotes](#fontes)
- [Diagnóstico de bibliotecas compartilhadas](#bibliotecas)
- [Referências](#referências)

<a id="conceitos"></a>

## APT, apt-get, apt-cache e dpkg

Em Debian/Ubuntu, dpkg administra pacotes .deb instalados, enquanto APT resolve dependências e utiliza os catálogos dos repositórios. `apt` é conveniente para uso interativo; em scripts, prefira `apt-get` e `apt-cache`, com comportamento de CLI mais estável.

| apt | Equivalente | Uso |
| --- | --- | --- |
| update | apt-get update | Atualizar catálogos |
| upgrade | apt-get upgrade | Atualizar pacotes; apt pode instalar dependências novas, sem remover pacotes |
| full-upgrade | apt-get dist-upgrade | Permite remover pacotes para resolver atualização |
| install | apt-get install | Instalar |
| remove | apt-get remove | Remover, deixando configurações de pacote |
| purge | apt-get purge | Remover também configurações de pacote |
| autoremove | apt-get autoremove | Remover dependências automáticas não mais necessárias |
| search | apt-cache search | Pesquisar |
| show | apt-cache show | Detalhes |

Não suponha que purge apague todos os dados de aplicação ou arquivos de usuários.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="comandos"></a>

## Consulta, instalação e atualização

~~~sh
cat /etc/os-release
apt list --installed
apt list --upgradable
apt list --all-versions curl
apt search curl
apt show curl
apt-cache policy curl
dpkg --get-selections
sudo apt update
sudo apt upgrade
~~~
Exemplos de seleção de pacotes:

~~~sh
sudo apt install curl ca-certificates
sudo apt install --no-upgrade curl
sudo apt install --only-upgrade curl
~~~
A forma `apt install pacote=versão` exige versão disponível. Antes de `full-upgrade`, `autoremove` ou remoções, simule e confira o plano:

~~~sh
apt-get -s dist-upgrade
apt-get -s autoremove
apt-get -s remove nome-do-pacote
~~~
Não use `-y` por padrão em servidores; leia o plano e programe a manutenção, com backup e possibilidade de recuperação.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="fontes"></a>

## Fontes de pacotes

APT lê `/etc/apt/sources.list` e arquivos `.list` ou `.sources` em `/etc/apt/sources.list.d/` (formato tradicional ou deb822). Identifique a distribuição e sua versão antes de configurar repositórios; não copie listas antigas de Debian Buster ou Ubuntu Trusty.

~~~sh
ls -l /etc/apt/sources.list.d/
apt-cache policy
~~~
Use repositórios autorizados e chaves verificadas com `Signed-By`. Faça cópias das configurações antes de editá-las e não esvazie a lista existente. Depois, valide com `sudo apt update`. [sources.list(5)](https://manpages.debian.org/bookworm/apt/sources.list.5.en.html).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="bibliotecas"></a>

## Diagnóstico de bibliotecas compartilhadas

Uma falha envolvendo libcurl.so.4 não significa obrigatoriamente que o curl de linha de comando esteja ausente. Localize o executável e consulte o cache de bibliotecas:

~~~sh
command -v curl
curl --version
ldconfig -p | grep 'libcurl.so.4'
dpkg -l | grep libcurl
apt-cache policy curl
~~~
Prefira instalar/reinstalar o pacote de biblioteca compatível com a distribuição e a arquitetura. Não crie links simbólicos manualmente em /usr/lib para uma versão arbitrária da biblioteca: isso pode quebrar a ABI e conflitar com o gerenciador de pacotes.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [apt(8)](https://manpages.debian.org/bookworm/apt/apt.8.en.html)
- `man apt-get`, `man apt-cache`, `man dpkg`, `man ldconfig`

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
