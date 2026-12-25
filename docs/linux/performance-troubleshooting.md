# Linux - Diagnóstico de lentidão em aplicações web

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Roteiro de investigação](#fluxo)
- [Recursos e processos](#recursos)
- [Correlacionar logs](#logs)
- [strace - chamadas de sistema](#strace)
- [Banco de dados e aplicação](#banco)
- [Referências](#referências)

<a id="fluxo"></a>

## Roteiro de investigação

Comece delimitando horário, operação afetada, duração, taxa de erros e abrangência. Compare com uma janela saudável; correlacione métricas do servidor web, PHP-FPM, aplicação e banco de dados. Colete evidência antes de mudar parâmetros: não descarte logs, não remova .htaccess e não simule exaustão de memória em ambiente real.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="recursos"></a>

## Recursos e processos

~~~sh
uptime
free -h
vmstat 1 5
df -h
df -i
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 15
systemctl list-units --type=service
~~~
Investigue saturação de CPU, pressão de memória, swap, I/O e disco. vmstat apresenta amostras; iostat (pacote sysstat, se instalado) complementa análise de discos. Observe limites do container (docker stats --no-stream) quando aplicável. Não conclua causa apenas por um número isolado.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="logs"></a>

## Correlacionar logs

~~~sh
journalctl -u nginx --since '30 minutes ago' --no-pager
journalctl -u php8.3-fpm --since '30 minutes ago' --no-pager
journalctl -u mysql --since '30 minutes ago' --no-pager
tail -F ./storage/log/app.log
~~~
Os nomes e caminhos são exemplos; confirme os reais. Procure timestamps, IDs de requisição, status HTTP, tempos, falhas de dependências e sinais de fila. Para logs de acesso, veja quais campos de latência realmente estão configurados. Preserve logs e proteja dados sensíveis. Consulte [servidores web](../web-servers.md), [serviços e logs](services-and-logs.md) e [MySQL](../mysql-admin.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="strace"></a>

## strace - chamadas de sistema

strace é uma ferramenta de último nível para observar chamadas de sistema em um processo sob sua responsabilidade. Introduz overhead e pode expor conteúdo; use em laboratório ou janela autorizada limitada. Não anexe a todos os workers do PHP-FPM indiscriminadamente.

~~~sh
strace -c /bin/true
strace -tt -T -e trace=wait4 /bin/sh -c "sleep 1"
~~~

-c agrega contagem, erros e tempo por syscall; -tt mostra timestamps e -T duração; -e trace= filtra chamadas. wait4 indica espera de processo filho, não identifica por si só problema de PHP ou banco. -f segue processos filhos. Para um processo de teste existente, identifique o PID real (ps -p PID -o pid,comm) e, se autorizado, use strace -c -p PID durante uma janela breve, interrompendo com Ctrl+C. Respeite permissões ptrace; não reduza proteções do sistema para contorná-las.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="banco"></a>

## Banco de dados e aplicação

Verifique planos, consultas lentas, locks de transações, conexões, pool de workers e consumo de memória. Aumentar timeout ou buffer pool sem evidência pode piorar a saturação. General log e log de consultas sem índices são ferramentas temporárias que podem aumentar I/O e registrar segredos; capture com controle e restaure os parâmetros anteriores. Evite cargas artificiais de alocação ilimitada. Para reproduções, use dados fictícios e limites de CPU, memória e volume. Consulte [MySQL 8.4 - administração e tuning](../mysql-admin.md#tuning) e [PHP - configurações](../../languages/php/configuration.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [strace - manual](https://man7.org/linux/man-pages/man1/strace.1.html)
- `man vmstat`, `man ps`, `man journalctl`
- [Serviços e logs](services-and-logs.md)
- [MySQL - diagnóstico](../mysql-admin.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
