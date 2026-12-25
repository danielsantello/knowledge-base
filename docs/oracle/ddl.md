# Oracle - DDL e objetos de banco

[Base de Conhecimento](../../README.md) › [Oracle](README.md)

Modelos para criação, alteração e consulta de objetos. Os nomes são fictícios e os scripts não devem ser executados em lote sem adaptação.

<a id="sumário"></a>

## Sumário

- [Tabelas e tabelas temporárias](#tabelas)
- [Alterações de colunas](#colunas)
- [Constraints (PK, FK, UNIQUE, CHECK)](#constraints)
- [Sequences, NEXTVAL e CURRVAL](#sequences)
- [Índices e colunas nulas](#indices)
- [Views](#views)
- [Sinônimos privados e públicos](#sinonimos)
- [Triggers BEFORE INSERT e INSTEAD OF](#triggers)
- [Comentários de tabelas e colunas](#comentarios)
- [Referências](#referencias)

<a id="tabelas"></a>

## Tabelas e tabelas temporárias

Use `CREATE TABLE` para criar uma tabela convencional e `ALTER TABLE ... RENAME TO` para renomeá-la. `CREATE GLOBAL TEMPORARY TABLE` cria uma definição permanente com dados privados por sessão; `ON COMMIT DELETE ROWS` elimina as linhas no commit e `ON COMMIT PRESERVE ROWS` mantém os dados até o fim da sessão. Para Oracle 11g/19c, represente booleanos com `CHAR(1)` ou `NUMBER(1)` e uma restrição `CHECK`; o tipo SQL `BOOLEAN` foi introduzido no Oracle 23ai.

Também é possível criar uma tabela a partir de uma consulta (`CREATE TABLE ... AS SELECT`); ela não replica automaticamente todas as constraints, índices, grants e demais características da origem. Revise esses objetos separadamente.

**Script:** [`table.sql`](scripts/table.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="colunas"></a>

## Alterações de colunas

`ADD` inclui uma coluna, `MODIFY` altera suas características e `RENAME COLUMN` troca seu nome. `DROP COLUMN` remove a coluna e seus dados. `SET UNUSED COLUMN` torna a coluna inacessível sem necessariamente eliminar de imediato o armazenamento físico; `DROP UNUSED COLUMNS` permite a remoção posterior. Verifique restrições, dependências e conversões de tipos.

**Script:** [`column.sql`](scripts/column.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="constraints"></a>

## Constraints (PK, FK, UNIQUE, CHECK)

- `PRIMARY KEY`: identifica cada linha e exige valores não nulos.
- `FOREIGN KEY`: referencia chave primária ou única de outra tabela.
- `UNIQUE`: restringe duplicação de valores, considerando a semântica de nulos do Oracle.
- `CHECK`: valida uma condição; combine com `NOT NULL` quando necessário.
- `ENABLE NOVALIDATE`: exige a regra nas alterações subsequentes sem validar todos os dados já existentes. Corrija as inconsistências e execute `ENABLE VALIDATE` depois.

Para adicionar NOT NULL a uma coluna existente, use `ALTER TABLE app_owner.cliente_exemplo MODIFY (nome CONSTRAINT cliente_nome_nn NOT NULL)` após validar os dados. Consulte `USER_CONSTRAINTS` e `USER_CONS_COLUMNS` para examinar definições e colunas. Uma PK ou UNIQUE usa um índice adequado; não é obrigatório que seja um novo índice único em todos os casos.

`USING INDEX TABLESPACE` pode ser empregado na criação de PK/UNIQUE conforme a estratégia de armazenamento.

**Script:** [`constraint.sql`](scripts/constraint.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="sequences"></a>

## Sequences, NEXTVAL e CURRVAL

Uma sequence gera valores numéricos independentes das transações. `NEXTVAL` obtém o próximo valor e `CURRVAL` consulta o último valor obtido pela sessão após uma chamada a `NEXTVAL`. Lacunas são normais, inclusive em rollback ou cache; não trate a sequence como numeração fiscal ou contador sem lacunas. Ajuste `START WITH` ao criar uma sequence para uma tabela existente. Quando necessário e permitido, `ALTER SEQUENCE ... MAXVALUE` pode aumentar o limite de uma sequence existente; observe versão e restrições.

**Script:** [`sequence.sql`](scripts/sequence.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="indices"></a>

## Índices e colunas nulas

Um índice B-tree comum não inclui entradas em que todas as colunas da chave são nulas. Um índice baseado em função, como `NVL(id_grupo, -1)`, pode representar nulos por um valor reservado; use uma expressão correspondente na consulta e verifique o plano de execução. A alternativa `ONLINE NOLOGGING` deve ser avaliada conforme versão, edição, disponibilidade e exigências de recuperação. Evite aplicá-la como padrão. Índices bitmap podem representar valores nulos e são comuns em cargas analíticas com pouca concorrência de DML, mas não são uma escolha automática só por baixa cardinalidade. Índices compostos têm múltiplas colunas; ordem, seletividade e perfil de consultas influenciam seu uso.

**Script:** [`index.sql`](scripts/index.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="views"></a>

## Views

`CREATE OR REPLACE VIEW` define uma consulta reutilizável. A view de exemplo expõe registros ativos de uma tabela; examine dependências e permissões antes de substituí-la. Views comuns não armazenam os resultados como uma tabela materializada. Materialized views mantêm resultados de consulta de acordo com estratégia de refresh; seus comentários podem ser definidos por `COMMENT ON MATERIALIZED VIEW`. Nem todas as views aceitam DML diretamente.

**Script:** [`view.sql`](scripts/view.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="sinonimos"></a>

## Sinônimos privados e públicos

Um sinônimo fornece um nome alternativo para um objeto. Prefira sinônimos privados; os públicos têm escopo amplo e exigem privilégio específico. Um sinônimo não substitui os privilégios sobre o objeto referenciado.

**Script:** [`synonym.sql`](scripts/synonym.sql). Consulte também [privilégios](privileges.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="triggers"></a>

## Triggers BEFORE INSERT e INSTEAD OF

Para gerar uma chave, use uma sequence em `BEFORE INSERT FOR EACH ROW`, sem consultar a mesma tabela em busca de `MAX(id)+1`. Esse padrão antigo pode produzir colisões em concorrência e falhar com erro de tabela mutante (`ORA-04091`). Não esconda exceções com `WHEN OTHERS` atribuindo um ID arbitrário. Um trigger DML `INSTEAD OF` em uma view executa a operação definida no lugar da original; o exemplo transforma um `DELETE` na view em alteração da data de cancelamento na tabela base.

**Script:** [`trigger.sql`](scripts/trigger.sql). Depende da tabela, sequence e view dos modelos correspondentes.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="comentarios"></a>

## Comentários de tabelas e colunas

Use `COMMENT ON TABLE schema.tabela` e `COMMENT ON COLUMN schema.tabela.coluna` para registrar descrições no dicionário de dados. Evite inserir dados pessoais ou informações secretas nesses metadados.

**Script:** [`comment.sql`](scripts/comment.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referencias"></a>

## Referências

- [Oracle Database 19c - SQL Language Reference](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/)
- [Oracle Database 19c - PL/SQL Language Reference](https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpls/)
- [Oracle Database 23ai - recursos SQL, incluindo BOOLEAN](https://docs.oracle.com/en/learn/db23ai-sql-features/index.html)
- [CREATE INDEX](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/CREATE-INDEX.html)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
