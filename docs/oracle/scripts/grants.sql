-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- CONCEDER PRIVILEGIOS ESPECIFICOS (schema/roles ficticios)
grant select on app_owner.cliente_exemplo to app_leitura;
grant insert, update on app_owner.cliente_exemplo to app_escrita;
grant execute on app_owner.pkg_exemplo to app_execucao;

-- GRANT ALL: mais amplo; prefira privilegios explicitos.
-- grant all on app_owner.cliente_exemplo to app_escrita;

-- CONSULTAS AO DICIONARIO (objetos visiveis)
select grantor, grantee, table_schema, table_name, privilege, grantable
  from all_tab_privs
 where table_schema = 'APP_OWNER'
   and table_name = 'CLIENTE_EXEMPLO';

-- CONSULTAS ADMINISTRATIVAS (exigem acesso autorizado)
select grantor, grantee, owner, table_name, privilege, grantable
  from dba_tab_privs
 where owner = 'APP_OWNER'
   and table_name = 'CLIENTE_EXEMPLO';

-- Privilegios por objeto atribuidos a um usuario/role
select owner, table_name, privilege, grantable
  from dba_tab_privs
 where grantee = 'APP_LEITURA'
 order by owner, table_name, privilege;

-- Privilegios especificos por coluna
select owner, table_name, column_name, privilege, grantable
  from dba_col_privs
 where grantee = 'APP_ESCRITA'
 order by owner, table_name, column_name;

-- Alternativa conforme visibilidade da sessao
select table_schema, table_name, column_name, grantee, privilege
  from all_col_privs
 where table_schema = 'APP_OWNER';

-- Consultar usuarios pelo ID ou nome, sem tabelas internas SYS.
select username, user_id
  from dba_users
 where username = 'APP_LEITURA';

-- select username, user_id from dba_users where user_id in (123, 456);

-- REVOGAR (analise dependencias e impactos antes)
-- revoke select on app_owner.cliente_exemplo from app_leitura;
