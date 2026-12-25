# Oracle - privilégios e dicionário de dados

[Base de Conhecimento](../../README.md) › [Oracle](README.md)

Consulta e administração de privilégios por meio de interfaces documentadas. Os schemas, objetos e destinatários dos exemplos são fictícios.

<a id="sumário"></a>

## Sumário

- [GRANT e REVOKE](#grants)
- [Privilégios de objetos](#objetos)
- [Privilégios de colunas](#colunas)
- [Consultar usuários](#usuarios)
- [Referências](#referencias)

<a id="grants"></a>

## GRANT e REVOKE

Conceda somente os privilégios necessários, por exemplo `SELECT` para leitura, `INSERT`/`UPDATE` para escrita e `EXECUTE` para um package. `GRANT ALL` é amplo e não deve ser o padrão. Privilégios de sistema (por exemplo `CREATE TABLE`) são distintos dos privilégios sobre objetos. `WITH GRANT OPTION` permite repassar um privilégio de objeto concedido a um usuário; não deve ser aplicado indiscriminadamente. Evite conceder a `PUBLIC`, pois alcança todos os usuários. `REVOKE` retira o privilégio concedido; confira outros grants, roles e dependências antes de alterar permissões.

**Script:** [`grants.sql`](scripts/grants.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="objetos"></a>

## Privilégios de objetos

`ALL_TAB_PRIVS` apresenta grants visíveis à sessão segundo as regras da view; `DBA_TAB_PRIVS` apresenta grants de objetos com acesso administrativo ao dicionário. Filtre por schema proprietário, objeto ou destinatário (`GRANTEE`). As colunas do proprietário são `TABLE_SCHEMA` e `OWNER`, respectivamente. `GRANTABLE` indica se o privilégio pode ser repassado.

**Script:** [`grants.sql`](scripts/grants.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="colunas"></a>

## Privilégios de colunas

`ALL_COL_PRIVS` e `DBA_COL_PRIVS` permitem consultar grants específicos de colunas. Use as visões documentadas em vez de consultas diretas a tabelas internas do schema `SYS`, que são dependentes de implementação e versão. A visibilidade das views `DBA_*` exige acesso autorizado.

**Script:** [`grants.sql`](scripts/grants.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="usuarios"></a>

## Consultar usuários

`DBA_USERS` permite identificar usuários pelo nome ou ID quando a sessão tem acesso à view. Os exemplos usam identificadores fictícios e não dependem de metadados de ambientes reais.

**Script:** [`grants.sql`](scripts/grants.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referencias"></a>

## Referências

- [Oracle Database 19c - User Privilege and Role Data Dictionary Views](https://docs.oracle.com/en/database/oracle/oracle-database/19/dbseg/user-privilege-and-role-data-dictionary-views.html)
- [ALL_COL_PRIVS](https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/ALL_COL_PRIVS.html)
- [Oracle Database Reference](https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
