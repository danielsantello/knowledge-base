# MySQL 8.4 — Administração e diagnóstico

[Base de Conhecimento](../README.md) › Bancos de Dados › [MySQL em Docker](mysql.md)

<a id="sumário"></a>

## Sumário

- [Conexão e mysql_config_editor](#autenticação)
- [Monitoramento e sessões](#monitoramento)
- [Metadados, tamanho e configurações](#inventário)
- [Planos, índices e manutenção](#planos)
- [Logs e diagnóstico temporário](#logs)
- [Replicação e binary logs](#replicação)
- [Backup lógico e restauração](#backup)
- [Serviço, acesso remoto e diretório de dados](#acesso)
- [Funções SQL úteis](#funções)
- [Tuning e ferramentas de diagnóstico](#tuning)
- [Buffer pool e timeouts](#buffer-pool)
- [Referências](#referências)

<a id="autenticação"></a>

## Conexão e mysql_config_editor

Conecte com privilégios mínimos e senha solicitada interativamente. Nunca informe senha anexada a -p nem armazene senhas em scripts ou histórico. Em um cliente MySQL instalado no host, um perfil local pode ser preparado:

~~~sh
mysql_config_editor set --login-path=local-admin --host=localhost --user=seu_usuario --password
mysql_config_editor print --all
mysql --login-path=local-admin
mysql_config_editor remove --login-path=local-admin
~~~
A última linha remove o perfil; execute apenas quando desejar removê-lo. O arquivo .mylogin.cnf armazena informações ofuscadas, não é um cofre criptográfico robusto; proteja-o e não o versione. Para execução dentro de containers, consulte [MySQL — cliente em Docker](mysql.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="monitoramento"></a>

## Monitoramento e sessões

~~~sh
mysqladmin --login-path=local-admin ping
mysqladmin --login-path=local-admin version status
mysqladmin --login-path=local-admin processlist
mysqladmin --login-path=local-admin extended-status
mysqladmin --login-path=local-admin variables
~~~
O ping indica resposta do servidor, mesmo se recusar autenticação; uma consulta real confirma credenciais e acesso.

~~~sql
SELECT VERSION(), CURRENT_USER(), CONNECTION_ID();
SHOW FULL PROCESSLIST;
SHOW GLOBAL STATUS LIKE 'Max_used_connections';
SHOW GLOBAL STATUS LIKE 'Threads_created';
SHOW GLOBAL STATUS LIKE 'Connections';
~~~
Em uma sessão autorizada, `KILL QUERY 123` interrompe só a instrução; `KILL CONNECTION 123` encerra a sessão. Substitua pelo ID verificado e analise transações e impacto (rollback pode demorar). Não mate processos do mysqld pelo sistema operacional para interromper uma única sessão. Para agrupar conexões por usuário/host, consulte performance_schema ou a visão processlist correspondente à versão e permissões.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="inventário"></a>

## Metadados, tamanho e configurações

~~~sql
SHOW DATABASES;
SHOW ENGINES;
SHOW INDEX FROM exemplo.tabela;
SHOW TABLE STATUS FROM exemplo;
SELECT @@datadir, @@global.time_zone, @@session.time_zone;
SELECT NOW(), @@lc_time_names;
SHOW CHARACTER SET;
SHOW COLLATION WHERE Charset = 'utf8mb4';

SELECT table_name,
       ROUND((data_length + index_length) / 1024 / 1024, 2) AS tamanho_mib
  FROM information_schema.tables
 WHERE table_schema = 'exemplo'
 ORDER BY tamanho_mib DESC;
~~~
Valores de tamanho são estimativas, especialmente para InnoDB. As variáveis de timezone do MySQL podem diferir do host. `SET SESSION lc_time_names = 'pt_BR';` altera nomes de meses e dias na sessão; não altera timezone. Teste conversões de charset/collation previamente; MySQL recomenda utf8mb4 para Unicode completo (não o antigo utf8mb3/utf8). Não migre InnoDB para MyISAM sem um motivo e planejamento.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="planos"></a>

## Planos, índices e manutenção

~~~sql
EXPLAIN SELECT COUNT(*) FROM exemplo.tabela WHERE ativo = 1;
SHOW INDEX FROM exemplo.tabela;
SELECT AUTO_INCREMENT
  FROM information_schema.tables
 WHERE table_schema = 'exemplo' AND table_name = 'tabela';
~~~
`EXPLAIN` descreve o plano. `EXPLAIN ANALYZE` executa a consulta e deve ser usado com cuidado. `ANALYZE TABLE` atualiza estatísticas e pode impactar a carga. Um índice pode melhorar leituras às custas de espaço e escritas; valide planos antes de forçar USE INDEX ou criar índices. Não redefina AUTO_INCREMENT, desabilite foreign_key_checks ou sql_safe_updates como procedimento genérico. Use alterações controladas com transações e validação.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="logs"></a>

## Logs e diagnóstico temporário

~~~sql
SHOW VARIABLES LIKE 'general_log%';
SHOW VARIABLES LIKE 'log_output';
SHOW VARIABLES LIKE 'slow_query_log%';
SHOW VARIABLES LIKE 'log_error';
~~~
O general query log pode conter dados sensíveis, aumentar I/O e espaço. Não o habilite indiscriminadamente. Se estiver habilitado com saída TABLE e houver autorização, uma consulta limitada pode ajudar na investigação:

~~~sql
SELECT event_time, command_type, argument
  FROM mysql.general_log
 WHERE command_type = 'Query'
 ORDER BY event_time DESC
 LIMIT 20;
~~~
A configuração global de general_log/log_output afeta todas as sessões; registre os valores anteriores, habilite apenas durante janela aprovada e restaure ao final, considerando também o slow log. Não apague nem trunque logs como rotina; use retenção e rotação adequadas. Para logs em container, use Docker logs; no host, journalctl e arquivos reais. [Destino dos logs](https://dev.mysql.com/doc/refman/8.4/en/log-destinations.html).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="replicação"></a>

## Replicação e binary logs

MySQL 8.4 usa a terminologia source/replica. Diagnóstico no source:

~~~sql
SHOW BINARY LOGS;
SHOW BINARY LOG STATUS;
~~~
Na réplica configurada:

~~~sql
SHOW REPLICA STATUS\G
~~~
O terminador \G é do cliente mysql. Verifique Replica_IO_Running, Replica_SQL_Running, erros e atraso. STOP REPLICA e START REPLICA são operações de administração que exigem avaliação da topologia e janela adequada.

Nunca apague arquivos de binary log ou seu índice diretamente no filesystem. A instrução PURGE BINARY LOGS deve ser planejada considerando todos os consumidores, réplicas desligadas, backups e recuperação point-in-time. Não execute RESET BINARY LOGS AND GTIDS ou RESET REPLICA como procedimento genérico de correção. Uma reconfiguração precisa de plano específico para GTID, backup consistente e posição de origem.

- [Checking Replication Status](https://dev.mysql.com/doc/refman/8.4/en/replication-administration-status.html)
- [PURGE BINARY LOGS](https://dev.mysql.com/doc/refman/8.4/en/purge-binary-logs.html)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="backup"></a>

## Backup lógico e restauração

Exemplos para schema sob sua responsabilidade e cliente compatível. Use um perfil seguro e destino com espaço e permissões restritas. Para tabelas InnoDB, sem DDL concorrente:

~~~sh
umask 077
mysqldump --login-path=local-admin --single-transaction --quick --no-tablespaces --set-gtid-purged=OFF exemplo > exemplo.sql
mysqldump --login-path=local-admin --single-transaction --no-tablespaces --set-gtid-purged=OFF exemplo tabela1 tabela2 > tabelas.sql
~~~
Esses exemplos são exportações lógicas para recuperação de objetos/dados, não um procedimento de provisionamento de réplica. Avalie routines, events, triggers, GTID, privilégios, tamanho e consistência de engines não transacionais conforme requisitos. Confira o código de saída e o conteúdo do arquivo; backup incompleto não é utilizável.

Teste a restauração em schema isolado, criado e vazio, após revisar o dump quanto a nomes de schemas e operações destrutivas:

~~~sh
mysql --login-path=local-admin exemplo_teste < exemplo.sql
~~~
Não importe sobre produção sem plano de rollback. Mantenha backups protegidos e cópia independente; teste restauração periodicamente. [mysqldump](https://dev.mysql.com/doc/refman/8.4/en/mysqldump.html).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="acesso"></a>

## Serviço, acesso remoto e diretório de dados

Verifique se o banco roda em container ou host. Em host com systemd, `systemctl status mysql` e `journalctl -u mysql` são exemplos de diagnóstico; nome da unit pode variar. Mantenha o banco em rede restrita e não publique 3306 para toda a internet. Acesso remoto exige rede privada/túnel adequado, firewall, TLS e usuários limitados. Consulte `SHOW VARIABLES LIKE 'bind_address';` para investigar a escuta.

Mudança do diretório de dados é operação planejada: backup restaurável, parada controlada, cópia consistente, permissões do usuário real do mysqld, configuração e política de segurança (AppArmor/SELinux), validação e rollback. Em Docker, planeje migração de volumes em vez de alterar caminhos internos manualmente. Nunca remova a cópia original antes de validar restauração e funcionamento. Use SQL de administração suportado (CREATE USER, ALTER USER, GRANT e REVOKE) em vez de atualizar tabelas mysql.user diretamente; não desabilite autenticação para uma recuperação genérica.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="funções"></a>

## Funções SQL úteis

~~~sql
SELECT DATE_ADD(NOW(), INTERVAL 1 YEAR);
SELECT SUBSTRING_INDEX(
         SUBSTRING_INDEX('pais/uf/cidade', '/', 2), '/', -1
       ) AS uf;
~~~
O segundo exemplo retorna uf, extraindo o segundo componente de um caminho delimitado. A função SUBSTRING_INDEX não garante ausência de valor quando a posição solicitada não existe; valide a estrutura quando extrair partes de dados reais.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="tuning"></a>

## Tuning e ferramentas de diagnóstico

O antigo tuning-primer.sh (versão 1.99, de 2018) automatizava verificações de memória, I/O, InnoDB, conexões e logs. Não é uma referência validada para MySQL 8.4. O script também procura credenciais de outros serviços, pode gravá-las em ~/.my.cnf e imprimi-las; não execute nem incorpore a cópia antiga. Para referência histórica, o projeto identificado no cabeçalho é [BMDan/tuning-primer.sh](https://github.com/BMDan/tuning-primer.sh).

Prefira as métricas nativas do servidor, coletadas durante uma janela representativa de carga:

~~~sql
SHOW GLOBAL STATUS LIKE 'Uptime';
SHOW GLOBAL STATUS LIKE 'Innodb_buffer_pool_read%';
SHOW GLOBAL STATUS LIKE 'Threads_connected';
SHOW GLOBAL STATUS LIKE 'Max_used_connections';
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';
SELECT query, exec_count, total_latency AS total_ps, avg_latency AS media_ps
  FROM sys.x$statement_analysis
 ORDER BY total_latency DESC
 LIMIT 10;
~~~

A visão x$statement_analysis retorna latências numéricas em picossegundos, adequadas para ordenação. A visão sys depende da instrumentação e permissões do Performance Schema. Os contadores acumulados devem ser avaliados ao longo do tempo e no contexto da carga. Verifique memória efetivamente disponível ao processo/container, I/O, concorrência, planos e índices. Não aplique recomendações automáticas sem testar e medir; alterações que melhorem um indicador isolado podem piorar o sistema. Consulte [MySQL 8.4 — sys Schema](https://dev.mysql.com/doc/refman/8.4/en/sys-schema.html).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="buffer-pool"></a>

## Buffer pool e timeouts

Para investigar memória, flushing e espera de locks:

~~~sql
SHOW GLOBAL VARIABLES LIKE 'innodb_buffer_pool_size';
SELECT @@GLOBAL.innodb_buffer_pool_size / 1024 / 1024 AS tamanho_mib;
SELECT 2 * 1024 * 1024 * 1024 AS bytes_em_2_gib;
SHOW GLOBAL VARIABLES LIKE 'innodb_lru_scan_depth';
SHOW GLOBAL STATUS LIKE 'Innodb_buffer_pool_pages_flushed';
SHOW VARIABLES LIKE 'innodb_lock_wait_timeout';
SHOW VARIABLES LIKE 'innodb_deadlock_detect';
SHOW VARIABLES LIKE 'max_execution_time';
~~~

MiB/GiB usam potências de 1024; o parâmetro innodb_buffer_pool_size é em bytes. MySQL 8.4 suporta ajuste dinâmico do buffer pool, sem reinício obrigatório; o novo tamanho pode ser arredondado conforme chunks/instâncias e o redimensionamento pode afetar carga e transações. Dimensione considerando todo o consumo de memória e limites do container, monitore SHOW GLOBAL STATUS LIKE 'Innodb_buffer_pool_resize_status%'; e planeje reversão e persistência da configuração. Não reaproveite tamanhos fixos de outro servidor. innodb_lru_scan_depth influencia o trabalho de flushing: analise I/O e taxa de páginas antes de alterá-lo.

innodb_lock_wait_timeout trata espera por locks de linha do InnoDB (segundos), não a duração máxima de toda consulta. Deadlocks são outra situação: com innodb_deadlock_detect ativo, o InnoDB detecta ciclos e escolhe uma transação vítima. TransactionDeadlockDetectionTimeout, anotada em exemplos antigos, não é uma variável documentada no MySQL 8.4; não assuma que exista.

Para limitar o tempo de execução de SELECT somente leitura no MySQL, quando aplicável, use o hint em milissegundos:

~~~sql
SELECT /*+ MAX_EXECUTION_TIME(1000) */ table_name
  FROM information_schema.tables
 LIMIT 1;
~~~

O hint não limita genericamente DML, tempo de conexão ou duração de transação. Ajuste conforme SLA e trate erros/cancelamento na aplicação. Consulte [Buffer Pool Resize](https://dev.mysql.com/doc/refman/8.4/en/innodb-buffer-pool-resize.html) e [variáveis InnoDB](https://dev.mysql.com/doc/refman/8.4/en/innodb-parameters.html).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Manual MySQL 8.4](https://dev.mysql.com/doc/refman/8.4/en/)
- [mysql_config_editor](https://dev.mysql.com/doc/refman/8.4/en/mysql-config-editor.html)
- [MySQL em Docker](mysql.md)
- [Consultas e técnicas SQL](mysql-queries.md)
- [Diagnóstico de lentidão em aplicações web](linux/performance-troubleshooting.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
