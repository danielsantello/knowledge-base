-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- ADICAO
alter table app_owner.cliente_exemplo
  add (observacao varchar2(100));

-- ALTERACAO DO TIPO OU TAMANHO
alter table app_owner.cliente_exemplo
  modify (observacao varchar2(200));

-- ALTERACAO DO NOME
alter table app_owner.cliente_exemplo
  rename column observacao to detalhe;

-- REMOCAO (irreversivel sem recuperacao adequada)
-- alter table app_owner.cliente_exemplo drop column detalhe;

-- ALTERNATIVA: tornar a coluna inacessivel; nao equivale a desabilitar.
-- alter table app_owner.cliente_exemplo set unused column detalhe;
-- A remocao fisica pode ser feita depois em janela planejada:
-- alter table app_owner.cliente_exemplo drop unused columns;
