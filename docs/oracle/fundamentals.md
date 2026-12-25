# Oracle - fundamentos e ferramentas

[Base de Conhecimento](../../README.md) › [Oracle](README.md)

Conceitos de arquitetura, estruturas relacionais, tipos e ferramentas para trabalhar com Oracle SQL. A terminologia de materiais antigos de certificação foi atualizada; os exemplos não dependem de um schema de demonstração instalado.

<a id="sumário"></a>

## Sumário

- [Banco, instância, schema e sessão](#arquitetura)
- [Modelo relacional e normalização](#relacional)
- [Categorias de comandos SQL](#categorias-sql)
- [Tipos de dados](#tipos)
- [SQL*Plus, SQL Developer e DESCRIBE](#clientes)
- [Variáveis SQL*Plus: &, &&, DEFINE e bind](#substituicao)
- [Referências](#referencias)

<a id="arquitetura"></a>

## Banco, instância, schema e sessão

- **Banco de dados:** arquivos persistentes (datafiles, control files e redo logs).
- **Instância:** estruturas de memória (SGA) e processos de background que gerenciam o banco; em RAC, várias instâncias podem acessar o mesmo banco.
- **Schema:** conjunto de objetos pertencentes a um usuário; o schema tem o nome do proprietário. Um usuário pode acessar objetos de outros schemas mediante privilégios.
- **Sessão:** contexto lógico de uma conexão autenticada. Uma conexão não precisa ter relação permanente de um para um com uma sessão ou processo de servidor.
- **Oracle Net:** camada de comunicação entre clientes e serviços Oracle.

Oracle Application Server e a antiga terminologia de Grid não são tratados aqui como a arquitetura atual obrigatória. Oracle Enterprise Manager é uma ferramenta de administração, não um componente necessário de toda instalação.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="relacional"></a>

## Modelo relacional e normalização

A projeção escolhe colunas, a seleção filtra linhas e a junção combina relações. Chaves primárias identificam registros; chaves estrangeiras relacionam tabelas. Um diagrama entidade-relacionamento documenta entidades e cardinalidades.

| Forma normal | Objetivo |
| --- | --- |
| 1FN | Eliminar grupos repetitivos e manter valores atômicos no contexto do domínio. |
| 2FN | Eliminar dependências parciais de atributos não-chave em relação a chaves candidatas compostas. |
| 3FN | Evitar dependências transitivas indevidas de atributos não-chave em relação às chaves. |

A normalização reduz redundância e anomalias. Desnormalizações devem ser justificadas pelos requisitos e medições, não assumidas como regra.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="categorias-sql"></a>

## Categorias de comandos SQL

| Categoria | Exemplos |
| --- | --- |
| Consulta (DQL, também tratada como DML em classificações Oracle) | SELECT |
| DML | INSERT, UPDATE, DELETE, MERGE |
| DDL | CREATE, ALTER, DROP, RENAME, TRUNCATE, COMMENT |
| DCL | GRANT, REVOKE |
| Controle de transações (TCL) | COMMIT, ROLLBACK, SAVEPOINT |

Consulte [DDL](ddl.md), [privilégios](privileges.md) e [DML e transações](transactions.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="tipos"></a>

## Tipos de dados

| Tipo | Uso e detalhe |
| --- | --- |
| NUMBER(p,s) | Precisão total p e escala s; escala positiva indica casas decimais, não um mínimo de dígitos. |
| VARCHAR2(n) | Texto de comprimento variável; especifique BYTE ou CHAR quando a semântica importar. |
| CHAR(n) | Texto de comprimento fixo. |
| DATE | Data e horário até segundos, sem fuso horário. |
| TIMESTAMP | Data e horário com segundos fracionários; há variantes com fuso. |
| INTERVAL | Período ano-mês ou dia-segundo. |
| CLOB / BLOB | Texto longo ou conteúdo binário. |
| LONG | Tipo legado, restrito; prefira CLOB para novos projetos. |

SQL BOOLEAN está disponível no Oracle 23ai; em 11g/19c use outros tipos com uma restrição CHECK. Oracle trata strings de comprimento zero como NULL. Veja [funções de data e conversão](functions.md#datas).

```sql
select date '2026-01-15' as data_exemplo,
       timestamp '2026-01-15 10:30:00.123' as instante,
       interval '300' month(3) as meses,
       interval '54-2' year to month as periodo,
       interval '11:12:10.1234567' hour to second(7) as duracao
  from dual;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="clientes"></a>

## SQL*Plus, SQL Developer e DESCRIBE

SQL*Plus é cliente de linha de comando; SQL Developer é uma alternativa gráfica. Conecte usando um serviço autorizado, sem embutir senhas nos scripts. O comando `DESC` / `DESCRIBE` é um comando do cliente e descreve as colunas (nome, tipo e nulabilidade); não é uma instrução SQL do servidor.
```text
DESC app_owner.cliente_exemplo
```
Em SQL*Plus, o ponto e vírgula termina SQL e a barra em linha própria executa o buffer; não repita a barra depois de um DML já executado. Para blocos PL/SQL, a barra é usada após o ponto e vírgula do END.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="substituicao"></a>

## Variáveis SQL*Plus: &, &&, DEFINE e bind

As substituições são feitas pelo cliente antes de enviar SQL ao servidor. `&nome` solicita valor se não definido; `&&nome` define a variável para reutilização. `DEFINE` cria uma definição, `UNDEFINE` remove, `SET DEFINE OFF` desliga a expansão, `SET VERIFY OFF` oculta a exibição antes/depois da substituição. São mecanismos textuais, não substitutos de bind seguro para dados não confiáveis.
```sql
-- SQL*Plus: executar no cliente
DEFINE grupo = 10
SELECT * FROM app_owner.cliente_exemplo WHERE id_grupo = &grupo;
UNDEFINE grupo
SET VERIFY OFF
VARIABLE id NUMBER
EXEC :id := 1;
SELECT * FROM app_owner.cliente_exemplo WHERE id_cliente = :id;
```
Em código de aplicação, use bind variables com o driver e nunca concatene valores recebidos do usuário. Identificadores dinâmicos precisam de validação específica.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referencias"></a>

## Referências

- [Oracle Database 19c - Concepts](https://docs.oracle.com/en/database/oracle/oracle-database/19/cncpt/)
- [SQL Language Reference](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/)
- [SQL*Plus User's Guide and Reference](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqpug/)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
