-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- CRIACAO
create index app_owner.ix_cliente_nome
  on app_owner.cliente_exemplo (nome);

-- Variacao: TABLESPACE nome_tablespace ONLINE NOLOGGING
-- Avalie versao, edicao, janela operacional e recuperabilidade.
-- Nao use NOLOGGING indiscriminadamente.

-- INDEXAR EXPRESSAO QUE INCLUI NULOS (valor sentinela fora do dominio)
create index app_owner.ix_cliente_grupo_nvl
  on app_owner.cliente_exemplo (nvl(id_grupo, -1));

-- Consulta usando a mesma expressao; -1 deve ser valor reservado.
select *
  from app_owner.cliente_exemplo
 where nvl(id_grupo, -1) = -1;

-- RENOMEAR (nome novo sem schema)
-- alter index app_owner.ix_cliente_nome rename to ix_cliente_nome_novo;

-- REMOCAO
-- drop index app_owner.ix_cliente_nome;
