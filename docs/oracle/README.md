# Oracle Database

[Base de Conhecimento](../../README.md) › Bancos de Dados › Oracle

Referência prática para consulta e reutilização de trechos SQL e PL/SQL. Os exemplos usam nomes e dados fictícios; foram organizados com foco em sintaxe tradicional, útil em Oracle 11g e 19c, com observações de versões recentes.

<a id="sumário"></a>

## Sumário

- [Guias de consulta](#guias)
- [Scripts para copiar e colar](#scripts)
- [Como usar](#uso)

<a id="guias"></a>

## Guias de consulta

- [Fundamentos e ferramentas](fundamentals.md)
- [Consultas SQL](queries.md)
  - [Guia visual de JOINs](../sql/joins/README.md)
- [DML e transações](transactions.md)
- [DDL e objetos de banco](ddl.md)
- [Privilégios e dicionário de dados](privileges.md)
- [Funções SQL e extração de campos](functions.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="scripts"></a>

## Scripts para copiar e colar

| Arquivo | Assunto |
| --- | --- |
| [`column.sql`](scripts/column.sql) | Alterar colunas |
| [`comment.sql`](scripts/comment.sql) | Comentários de tabelas e colunas |
| [`constraint.sql`](scripts/constraint.sql) | PK, FK, UNIQUE, CHECK e NOVALIDATE |
| [`grants.sql`](scripts/grants.sql) | GRANT e consultas de privilégios |
| [`index.sql`](scripts/index.sql) | Índices convencionais e por expressão |
| [`regexp_substr.sql`](scripts/regexp_substr.sql) | Extração de campos delimitados |
| [`sequence.sql`](scripts/sequence.sql) | Sequences, NEXTVAL e CURRVAL |
| [`synonym.sql`](scripts/synonym.sql) | Sinônimos privados e públicos |
| [`table.sql`](scripts/table.sql) | Tabelas convencionais e temporárias |
| [`trigger.sql`](scripts/trigger.sql) | Triggers BEFORE INSERT e INSTEAD OF |
| [`view.sql`](scripts/view.sql) | Views |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="uso"></a>

## Como usar

- Abra o arquivo SQL correspondente e copie somente o trecho desejado.
- Substitua schema, objetos, roles, tablespace e valores pelos do ambiente autorizado.
- Os scripts são modelos independentes, não uma migration para executar inteira. Alguns trechos exigem objetos previamente criados; comandos destrutivos estão comentados de propósito.
- DDL no Oracle pode efetuar commit implícito. Revise dependências, versão, privilégios, backups e impacto antes de executar em ambiente real.
- Os exemplos foram revisados estaticamente, não executados contra uma instância Oracle.
- Para novos assuntos, siga o [padrão de documentação](../documentation-standard.md) e atualize o [índice de conceitos](../indice-de-conceitos.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
