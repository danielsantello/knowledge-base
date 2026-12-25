# MySQL - cliente de linha de comando em Docker

<a href="/README.md">Base de Conhecimento</a> › Bancos de Dados › MySQL - cliente de linha de comando em Docker

<a id="sumário"></a>

Para monitoramento, replicação, backup e metadados, consulte [MySQL 8.4 - Administração e diagnóstico](mysql-admin.md). Para exemplos de SQL e consultas hierárquicas, consulte [Consultas e técnicas SQL](mysql-queries.md).

## Sumário

- [Criar um container local](#criar-container)
- [Conexão interativa](#conexão)
- [Executar uma consulta](#consulta)
- [Automação com credenciais protegidas](#automação)
- [Referências](#referências)

<a id="criar-container"></a>

## Criar um container local

Crie um arquivo local `.env.mysql` com as variáveis abaixo (substitua os placeholders por credenciais distintas e fortes, mantenha o arquivo fora do Git e limite as permissões de leitura):

```dotenv
MYSQL_ROOT_PASSWORD=SUBSTITUA_POR_SENHA_ROOT
MYSQL_DATABASE=app_db
MYSQL_USER=app_user
MYSQL_PASSWORD=SUBSTITUA_POR_SENHA_APP
```

```sh
docker run -d --name my-mysql \
  --env-file .env.mysql \
  --mount type=volume,source=mysql_data,target=/var/lib/mysql \
  -p 127.0.0.1:3306:3306 \
  mysql:8.4
```

A porta é publicada apenas no loopback; remova o mapeamento se o banco for acessado apenas por outros containers na mesma rede. O volume persiste os dados. Variáveis configuram a inicialização de dados novos, não alteram senhas de bancos existentes. O uso de arquivo de ambiente evita senhas literais no comando, mas os valores podem ser inspecionados por administradores do Docker; utilize mecanismos de segredos apropriados em produção.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="conexão"></a>

## Conexão interativa

Exemplo considerando um container chamado my-mysql, um usuário app_user e um schema app_db:

```bash
clear
docker exec -it my-mysql mysql --user=app_user --password app_db
```

A opção password sem valor solicita a senha interativamente. Ajuste os nomes ao ambiente real e utilize credenciais com os privilégios mínimos necessários.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="consulta"></a>

## Executar uma consulta

```bash
clear
docker exec -it my-mysql mysql --user=app_user --password --batch --skip-column-names --execute="SHOW GLOBAL VARIABLES LIKE 'local_infile';"
```

| Opção | Finalidade |
| --- | --- |
| `--batch` | Produzir saída adequada para processamento textual. |
| `--skip-column-names` | Omitir os cabeçalhos das colunas. |
| `--execute` | Executar a instrução e encerrar. |

A consulta apenas verifica a configuração de local_infile, não altera seu valor.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="automação"></a>

## Automação com credenciais protegidas

Para execução não interativa, pode ser usado um arquivo de opções provisionado de forma segura dentro do container, legível somente por usuários autorizados:

```ini
[client]
user=app_user
password=SENHA_FORNECIDA_PELO_GERENCIAMENTO_DE_SEGREDOS
```

Exemplo considerando um arquivo já montado no container:

```bash
clear
docker exec my-mysql mysql --defaults-extra-file=/run/secrets/mysql-client.cnf --batch --skip-column-names --execute="SELECT 1;" app_db
```

Use defaults-extra-file como primeira opção do cliente. Não versione o arquivo de credenciais.

A forma antiga `docker exec -e MYSQL_PWD="$MYSQL_PASSWORD" ...` é desaconselhada: variáveis de ambiente podem expor a senha a processos com acesso ao ambiente. MYSQL_PWD foi marcada como deprecated no MySQL 8.4. Evite também senhas na linha de comando.

Consulte [Bash - variáveis de ambiente](bash.md) para entender o carregamento de configurações.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [MySQL 8.4 - Environment Variables](https://dev.mysql.com/doc/refman/8.4/en/environment-variables.html).
- [Opções do cliente mysql](https://dev.mysql.com/doc/refman/8.4/en/mysql-command-options.html).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
