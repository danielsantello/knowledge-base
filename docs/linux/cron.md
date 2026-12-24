# Linux — Cron e agendamento

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Crontab do usuário e do sistema](#crontab)
- [Sintaxe e exemplos](#sintaxe)
- [Ambiente, logs e concorrência](#execução)
- [Referências](#referências)

<a id="crontab"></a>

## Crontab do usuário e do sistema

~~~sh
crontab -l
crontab -e
sudo crontab -u exemplo -l
systemctl status cron
~~~
O crontab pessoal executa sob o usuário proprietário. `sudo crontab -e` edita o crontab de root, não o do usuário comum. Prefira executar tarefas com o usuário menos privilegiado necessário. `crontab -r` remove todos os agendamentos daquele usuário: faça backup e confirme antes de remover.
O /etc/crontab e arquivos em /etc/cron.d incluem um campo adicional para o usuário que executa a tarefa. Diretórios /etc/cron.hourly, daily, weekly e monthly dependem do setup da distribuição.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="sintaxe"></a>

## Sintaxe e exemplos

~~~text
minuto hora dia-do-mês mês dia-da-semana comando
  0–59 0–23    1–31    1–12     0–7
~~~
Use `*` para todos os valores, vírgula para lista, hífen para intervalo e barra para passo. Domingo pode ser 0 ou 7 no cron Debian.

~~~cron
*/15 * * * * /home/exemplo/bin/tarefa.sh
30 0 * * * /home/exemplo/bin/backup.sh
0 2,15-18,22 * * * /home/exemplo/bin/relatorio.sh
30 22 2,10 * * /home/exemplo/bin/tarefa.sh
~~~
O último exemplo executa somente nos dias 2 e 10 de cada mês. Se ambos os campos de dia do mês e dia da semana forem restritos, no cron tradicional Debian o casamento de qualquer um dos dois é suficiente (OR).

Em /etc/cron.d, acrescente o usuário depois dos cinco campos:

~~~cron
*/15 * * * * exemplo /home/exemplo/bin/tarefa.sh
~~~
O menor intervalo nativo é um minuto. Não replique doze entradas com sleep para executar a cada cinco segundos: use um worker persistente ou timer systemd cuidadosamente configurado.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="execução"></a>

## Ambiente, logs e concorrência

O cron executa com ambiente reduzido; utilize caminhos absolutos, variáveis explicitamente configuradas e diretório de trabalho definido. Exemplo de crontab do usuário:

~~~cron
SHELL=/bin/sh
PATH=/usr/local/bin:/usr/bin:/bin
*/15 * * * * /usr/bin/flock -n /home/exemplo/.tarefa.lock /home/exemplo/bin/tarefa.sh >> /home/exemplo/tarefa.log 2>&1
~~~
`flock -n` evita sobreposição cooperativa da tarefa quando uma execução anterior ainda detém o lock. O script e diretórios devem existir e ter permissões apropriadas. `>>` anexa a saída; `2>&1` direciona stderr para o mesmo arquivo. Planeje rotação de logs. Se precisar desabilitar emails do cron, a variável é `MAILTO=""`, não `MAIL=""`, e monitoração alternativa deve existir.

Registre horários em timezone conhecido, verifique `timedatectl` e considere mudanças de relógio. Teste manualmente o script como o usuário de execução e confira `journalctl -u cron` ou logs configurados. Em tarefas de backup, monitore sucesso e faça testes periódicos de restauração.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [crontab(5) — Debian](https://manpages.debian.org/bookworm/cron/crontab.5.en.html)
- `man crontab`, `man flock`
- [Serviços e logs](services-and-logs.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
