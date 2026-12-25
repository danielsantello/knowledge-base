# Linux - Serviços e logs

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Gerenciando serviços](#systemd)
- [Inspeção de logs](#logs)
- [Rotação e retenção](#retenção)
- [Referências](#referências)

<a id="systemd"></a>

## Gerenciando serviços

Em sistemas Linux com systemd, descubra os nomes das units em vez de assumir caminhos ou nomes de instalações antigas:

~~~sh
systemctl list-unit-files --type=service
systemctl list-units --type=service
systemctl status nginx --no-pager
systemctl is-active nginx
systemctl is-enabled nginx
~~~
Operações administrativas (exemplo com Nginx instalado no host):

~~~sh
sudo systemctl start nginx
sudo systemctl stop nginx
sudo systemctl restart nginx
sudo systemctl reload nginx
~~~
`start` e `stop` alteram o estado em execução; `restart` interrompe e reinicia; `reload` só funciona se a unit e o serviço suportarem recarga. `enable` configura inicialização futura; não necessariamente inicia imediatamente. Planeje interrupções e valide a configuração antes de recarregar.

Nomes como apache2, nginx, php8.3-fpm, mysql, cron e proftpd dependem da instalação. Serviços com sufixo -sp e scripts /etc/init.d anotados em servidores antigos não são universais. Em containers, consulte `docker compose ps` e [Docker Compose](../docker-compose.md). FTP clássico não deve ser usado para transmitir credenciais sem proteção; para transferência segura, prefira SFTP via SSH.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="logs"></a>

## Inspeção de logs

~~~sh
tail -n 50 ./storage/log/app.log
tail -F ./storage/log/app.log
less ./storage/log/app.log
grep -nEi 'error|fatal' ./storage/log/app.log
journalctl -u nginx -n 100 --no-pager
journalctl -u nginx --since '1 hour ago'
journalctl -u nginx -f
journalctl --disk-usage
~~~
`tail -f` acompanha o arquivo aberto; `tail -F` tenta continuar após sua substituição, útil com rotação. Ctrl+C encerra o acompanhamento. `journalctl` consulta eventos gerenciados pelo systemd, conforme permissões e retenção. Arquivos em /var/log e logs da aplicação dependem da configuração real; verifique os caminhos antes de acessar. Não divulgue logs com dados pessoais, tokens ou credenciais.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="retenção"></a>

## Rotação e retenção

Não esvazie logs ativos com dd, truncamento ou remoção em massa como prática de manutenção. Pode perder evidências de incidentes, quebrar a coleta ou deixar processos escrevendo em arquivos já desvinculados. Use uma política de retenção e rotação compatível com o serviço e requisitos de auditoria.

Em sistemas com logrotate, examine a configuração e faça uma simulação:

~~~sh
ls -l /etc/logrotate.d/
sudo logrotate --debug /etc/logrotate.conf
~~~
A execução em debug não altera logs nem estado. O mecanismo de reabertura do arquivo depende da aplicação; use a configuração mantida pelo serviço. Para journald, ajuste a retenção de forma planejada após verificar espaço e requisitos. Consulte [Docker - logs](../docker.md#logs) para containers.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [systemctl](https://www.freedesktop.org/software/systemd/man/latest/systemctl.html)
- [journalctl](https://www.freedesktop.org/software/systemd/man/latest/journalctl.html)
- `man logrotate`, `man tail`

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
