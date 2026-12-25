# Linux - Sistema, usuários e processos

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Identificação e ajuda](#info)
- [Processos e memória](#processos)
- [Hostname, relógio e usuários](#identidade)
- [Consultar usuários e alterar senha](#usuários)
- [Referências](#referências)

<a id="info"></a>

## Identificação e ajuda

~~~sh
uname -a
cat /etc/os-release
hostnamectl
timedatectl
man ls
whatis ls
apropos 'search files'
help cd
~~~
`help` trata comandos internos do Bash; `man` consulta o manual. `man -k palavra` busca por palavra-chave, assim como apropos. Use `man 1 passwd` para o comando e `man 5 passwd` para o formato do arquivo. As seções normalmente são: 1 comandos, 2 chamadas de sistema, 3 bibliotecas, 4 dispositivos, 5 formatos e configurações, 6 jogos, 7 convenções e diversos, 8 administração. `ls --help` lista opções; `ls -h` não é ajuda (human-readable). Alguns programas oferecem `info comando` e documentação em /usr/share/doc. Diretórios comuns: /etc (configuração), /var/log (logs), /var/lib (estado), /home (usuários), /tmp (temporários), /usr/bin (executáveis), /usr/sbin (administração), /usr/lib (bibliotecas). Em sistemas com usrmerge, /bin e /lib podem ser links.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="processos"></a>

## Processos e memória

~~~sh
ps -ef
pgrep -a -x nginx
top
free -h
swapon --show
~~~
`htop` é uma alternativa interativa (pacote opcional). Em `free`, observe a memória disponível, não apenas a coluna free: cache é aproveitado pelo kernel. Cache elevado não justifica descartá-lo. Não use drop_caches ou swapoff como manutenção rotineira, pois podem provocar degradação, pressão de memória e falhas.

Para encerrar um processo sob sua responsabilidade, confirme o PID e tente SIGTERM:

~~~sh
ps -p 1234 -o pid,comm,args
kill -TERM 1234
~~~
Substitua o PID. SIGKILL é último recurso. Para daemons sob systemd, use o gerenciador de serviços, não `pkill -f` indiscriminado.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="identidade"></a>

## Hostname, relógio e usuários

Nos sistemas com systemd:

~~~sh
hostnamectl
timedatectl
timedatectl list-timezones
~~~
Para modificar hostname ou timezone, revise dependências e monitoração; os comandos são `hostnamectl set-hostname` e `timedatectl set-timezone`. Em Debian/Ubuntu, `sudo dpkg-reconfigure tzdata` também é possível. Alterar timezone afeta interpretação de horários e agendamentos; não reinicie serviços automaticamente sem verificar necessidade.

Criação de usuário em Debian/Ubuntu:

~~~sh
sudo adduser exemplo
id exemplo
getent passwd exemplo
~~~
Somente se houver necessidade de privilégios administrativos, um administrador autorizado pode executar `sudo usermod -aG sudo exemplo`. O usuário precisa iniciar nova sessão. Para ajustes específicos de sudoers, use `visudo`; evite conceder acesso amplo sem necessidade.

~~~sh
chmod u+x ./script.sh
ls -l ./script.sh
~~~
Para consultar e mudar o shell de login do usuário atual (sem sudo):

~~~sh
getent passwd "$USER"
cat /etc/shells
chsh -s /bin/bash
~~~
Use somente um shell existente e permitido, listado em /etc/shells. A mudança vale para novas sessões; em WSL ou ambientes administrados, confira a política local. Não altere o shell de serviço ou de outros usuários sem necessidade.

`sudo -i` abre shell root: prefira comandos específicos com sudo e encerre a sessão privilegiada quando concluir.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="usuários"></a>

## Consultar usuários e alterar senha

~~~sh
whoami
id
getent passwd
getent passwd exemplo
users
who
w
~~~
getent passwd consulta a base de usuários via NSS, que pode incluir contas locais e de serviços/diretórios configurados; cat /etc/passwd mostra apenas o arquivo local. Nem todas as contas são usuários humanos. users lista nomes de usuários registrados como conectados (pode repetir um usuário com várias sessões); who exibe sessões e w adiciona informações de atividade. Esses comandos dependem dos registros de sessão do sistema e podem não mostrar todas as conexões em containers ou WSL.

Para alterar a senha da própria conta:

~~~sh
passwd
~~~

A senha é solicitada interativamente. Não escreva credenciais em scripts, histórico ou documentação. Um administrador autorizado pode usar sudo passwd exemplo para redefinir a senha daquela conta, seguindo política de acesso. Não compartilhe /etc/shadow; ele contém hashes de senhas e dados de autenticação.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- `man passwd`, `man getent`, `man who`, `man ps`, `man free`, `man kill`, `man usermod`, `man hostnamectl`, `man timedatectl`
- [systemd - manual](https://www.freedesktop.org/software/systemd/man/latest/)
- [update-alternatives - seleção de executáveis](update-alternatives.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
