-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- CRIACAO (compativel com Oracle 11g/19c)
create table app_owner.cliente_exemplo (
  id_cliente number,
  nome varchar2(100),
  valor number(14,2),
  dt_cadastro date default sysdate,
  ativo char(1) default 'S' not null,
  id_grupo number,
  dt_cancelamento date
);

-- BOOLEAN como coluna SQL: Oracle 23ai ou posterior.
-- Em versoes anteriores, use CHAR(1) ou NUMBER(1) com CHECK.

-- ALTERACAO DE NOME (revise dependencias antes)
-- alter table app_owner.cliente_exemplo rename to cliente_novo;

-- TABELA TEMPORARIA (dados privados da sessao)
create global temporary table app_owner.tmp_cliente_exemplo (
  id_cliente number,
  nome varchar2(100),
  valor number(14,2)
) on commit delete rows;

-- Alternativa: ON COMMIT PRESERVE ROWS (dados ate o fim da sessao).
