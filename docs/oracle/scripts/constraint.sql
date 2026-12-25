-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- PRIMARY KEY
alter table app_owner.cliente_exemplo add (
  constraint pk_cliente_exemplo
  primary key (id_cliente)
);

-- Opcao: USING INDEX TABLESPACE nome_tablespace (se autorizado).

-- FOREIGN KEY (a tabela pai e a chave referenciada devem existir)
alter table app_owner.cliente_exemplo add (
  constraint fk_cliente_grupo
  foreign key (id_grupo)
  references app_owner.grupo_exemplo (id_grupo)
);

-- UNIQUE
alter table app_owner.cliente_exemplo
  add constraint uk_cliente_nome unique (nome);

-- CHECK (CHAR(1), alternativa ao BOOLEAN em SQL antigo)
alter table app_owner.cliente_exemplo
  add constraint ck_cliente_ativo check (ativo in ('N', 'S'));

-- ENABLE NOVALIDATE: valida novas alteracoes, nao garante dados anteriores
alter table app_owner.cliente_exemplo
  add constraint ck_cliente_nome_nn check (nome is not null) enable novalidate;

-- Validar posteriormente, apos corrigir dados existentes:
-- alter table app_owner.cliente_exemplo enable validate constraint ck_cliente_nome_nn;

-- REMOCAO
-- alter table app_owner.cliente_exemplo drop constraint ck_cliente_nome_nn;
