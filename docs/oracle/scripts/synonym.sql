-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- SINONIMO PRIVADO (preferencial)
create or replace synonym cliente_exemplo
  for app_owner.cliente_exemplo;

-- SINONIMO PUBLICO (somente com privilegio e necessidade)
-- create or replace public synonym cliente_exemplo
--   for app_owner.cliente_exemplo;

-- Sinonimo nao concede acesso ao objeto: ver grants.sql.
