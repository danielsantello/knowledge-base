# Linux — Sistema, usuários e processos

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Identificação e ajuda](#info)
- [Processos e memória](#processos)
- [Hostname, relógio e usuários](#identidade)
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
`help` trata comandos internos do Bash; `man` consulta o manual. Diretórios comuns: /etc (configuração), /var/log (logs), /var/lib (estado), /home (usuários), /tmp (temporários), /usr/bin (executáveis), /usr/sbin (administração), /usr/lib (bibliotecas). Em sistemas com usrmerge, /bin e /lib podem ser links.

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
`sudo -i` abre shell root: prefira comandos específicos com sudo e encerre a sessão privilegiada quando concluir.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- `man ps`, `man free`, `man kill`, `man usermod`, `man hostnamectl`, `man timedatectl`
- [systemd — manual](https://www.freedesktop.org/software/systemd/man/latest/)
- [update-alternatives — seleção de executáveis](update-alternatives.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
