-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- BEFORE INSERT: gerar chave com sequence (criar sequence.sql antes)
create or replace trigger app_owner.trg_cliente_bi
  before insert on app_owner.cliente_exemplo
  for each row
begin
  if :new.id_cliente is null then
    select app_owner.seq_cliente_exemplo.nextval
      into :new.id_cliente
      from dual;
  end if;
end;
/

-- Evite MAX(id)+1 na mesma tabela: concorrencia e risco de ORA-04091.
-- Nao capture WHEN OTHERS para atribuir um ID arbitrario.

-- INSTEAD OF DELETE: exclusao logica em uma VIEW (criar view.sql antes)
create or replace trigger app_owner.trg_cliente_vw_del
  instead of delete on app_owner.vw_cliente_ativo
  for each row
begin
  update app_owner.cliente_exemplo
     set dt_cancelamento = sysdate
   where id_cliente = :old.id_cliente;
end;
/
