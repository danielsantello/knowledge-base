-- Oracle SQL - modelos para consulta e copia de trechos.
-- Ajuste schema, objetos e valores. Execute somente o bloco necessario.

-- EXTRACAO DE CAMPOS DELIMITADOS POR PIPE
-- Amostra inteiramente ficticia. Oracle trata string vazia como NULL.
-- O sexto argumento retorna o grupo capturado (Oracle 11g+).
select d.linha,
       regexp_substr(d.linha, '([^|]*)([|]|$)', 1, 1, null, 1) tipo,
       regexp_substr(d.linha, '([^|]*)([|]|$)', 1, 2, null, 1) indicador,
       regexp_substr(d.linha, '([^|]*)([|]|$)', 1, 5, null, 1) descricao,
       regexp_substr(d.linha, '([^|]*)([|]|$)', 1, 6, null, 1) campo_vazio
  from (select 'TIPO|N|250|REF-001|Exemplo||OK' linha from dual) d;

-- SUBSTR/INSTR: alternativa quando os delimitadores estao presentes.
-- Extrai o quinto campo (entre o quarto e o quinto pipe).
select substr(d.linha,
              instr(d.linha, '|', 1, 4) + 1,
              instr(d.linha, '|', 1, 5) - instr(d.linha, '|', 1, 4) - 1) descricao
  from (select 'TIPO|N|250|REF-001|Exemplo||OK' linha from dual) d;
