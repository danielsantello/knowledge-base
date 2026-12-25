-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- CRIAR OU SUBSTITUIR VIEW
create or replace view app_owner.vw_cliente_ativo as
  select id_cliente,
         nome,
         valor,
         dt_cancelamento
    from app_owner.cliente_exemplo
   where dt_cancelamento is null;

-- CONSULTA
select * from app_owner.vw_cliente_ativo;
