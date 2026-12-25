# Oracle - DML e transações

[Base de Conhecimento](../../README.md) › [Oracle](README.md)

Modelos de alterações de dados, controle transacional e bloqueio. Execute somente trechos selecionados em um ambiente autorizado; os exemplos não constituem uma migration.

<a id="sumário"></a>

## Sumário

- [INSERT e INSERT ... SELECT](#insert)
- [UPDATE e DELETE](#update-delete)
- [MERGE (inserir ou atualizar)](#merge)
- [COMMIT, ROLLBACK e SAVEPOINT](#transacao)
- [SELECT FOR UPDATE e concorrência](#lock)
- [Referências](#referencias)

<a id="insert"></a>

## INSERT e INSERT ... SELECT

Use lista explícita de colunas. INSERT pode inserir uma linha ou linhas de uma consulta; INSERT ALL pode inserir em múltiplos destinos. Use sequence quando a chave não for gerada por um trigger.

```sql
insert into app_owner.cliente_exemplo (id_cliente, nome, valor, ativo)
values (app_owner.seq_cliente_exemplo.nextval, 'Cliente ficticio', 100, 'S');

insert into app_owner.tmp_cliente_exemplo (id_cliente, nome, valor)
select id_cliente, nome, valor from app_owner.cliente_exemplo
 where ativo = 'S';
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="update-delete"></a>

## UPDATE e DELETE

Use WHERE direcionado e verifique a seleção correspondente antes de alterar. UPDATE pode usar expressões ou subconsultas escalares, desde que retornem os dados esperados. DELETE sem WHERE remove todas as linhas; TRUNCATE é DDL e não admite ROLLBACK comum.

```sql
select * from app_owner.cliente_exemplo where id_cliente = 100;
-- Adaptar e executar somente apos verificar o registro:
-- update app_owner.cliente_exemplo set ativo = 'N' where id_cliente = 100;
-- delete from app_owner.cliente_exemplo where id_cliente = 100;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="merge"></a>

## MERGE (inserir ou atualizar)

MERGE compara origem e destino por ON. WHEN MATCHED atualiza e WHEN NOT MATCHED insere; a origem deve produzir no máximo uma correspondência relevante por linha de destino, evitando alterações instáveis. Oracle permite DELETE WHERE no ramo de atualização para linhas atualizadas que atendem à condição (não é um DELETE geral de linhas ausentes na origem). Não atualize colunas referenciadas no ON.

```sql
merge into app_owner.cliente_exemplo c
using (select 100 as id_cliente, 'Nome ficticio' as nome from dual) s
   on (c.id_cliente = s.id_cliente)
 when matched then
   update set c.nome = s.nome
 when not matched then
   insert (id_cliente, nome, ativo)
   values (s.id_cliente, s.nome, 'S');
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="transacao"></a>

## COMMIT, ROLLBACK e SAVEPOINT

Uma transação agrupa alterações em uma unidade lógica. COMMIT torna as mudanças permanentes e libera locks; ROLLBACK desfaz alterações ainda não confirmadas. SAVEPOINT permite desfazer parte de uma transação sem encerrá-la. Não confunda ROLLBACK normal após COMMIT com mecanismos de recuperação ou flashback. DDL válido causa commit implícito antes da execução e, se for concluído com sucesso, também depois; desligue autocommit no cliente quando a unidade lógica exigir.

```sql
savepoint antes_da_alteracao;
update app_owner.cliente_exemplo set valor = 120 where id_cliente = 100;
rollback to antes_da_alteracao;
-- COMMIT para confirmar; ROLLBACK para desfazer o restante.
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="lock"></a>

## SELECT FOR UPDATE e concorrência

FOR UPDATE bloqueia as linhas selecionadas para alterações coordenadas dentro da transação. NOWAIT falha se não conseguir o lock imediatamente; WAIT n aguarda até n segundos. SKIP LOCKED pode pular linhas bloqueadas, útil em filas concorrentes, mas não representa uma visão completa do conjunto. Finalize a transação prontamente com COMMIT ou ROLLBACK. Há restrições em consultas com agregação, DISTINCT, operações de conjunto e certas views.

```sql
select id_cliente, valor
  from app_owner.cliente_exemplo
 where id_cliente = 100
 for update nowait;
-- Executar a alteracao correspondente e finalizar a transacao.
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referencias"></a>

## Referências

- [Oracle - COMMIT](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/COMMIT.html)
- [Oracle - SELECT](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/SELECT.html)
- [SQL Language Reference](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
