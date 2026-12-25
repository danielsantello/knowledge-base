-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- CRIACAO
create sequence app_owner.seq_cliente_exemplo
  minvalue 1
  maxvalue 999999999999
  start with 1
  increment by 1
  nocycle
  cache 20;

-- CONSULTAR PROXIMO VALOR (consome um numero)
select app_owner.seq_cliente_exemplo.nextval from dual;

-- CURRVAL: somente apos NEXTVAL na mesma sessao
select app_owner.seq_cliente_exemplo.currval from dual;

-- REMOCAO
-- drop sequence app_owner.seq_cliente_exemplo;
