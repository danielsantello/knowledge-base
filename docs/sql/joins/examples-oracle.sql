-- JOINs Oracle: dados ficticios, consultas independentes, sem DDL/DML.
-- Execute a consulta escolhida inteira, incluindo o WITH.
-- Resultados descritos em README.md e pitfalls.md.

-- LEFT JOIN - tudo de A (3 linhas)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id
  from a left join b on b.id = a.id
 order by a.id;

-- RIGHT JOIN - tudo de B (3 linhas)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id
  from a right join b on b.id = a.id
 order by b.id;

-- Somente A - sem correspondência em B (1 linhas)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id
  from a left join b on b.id = a.id
 where b.id is null
 order by a.id;

-- Somente B - sem correspondência em A (1 linhas)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id
  from a right join b on b.id = a.id
 where a.id is null
 order by b.id;

-- INNER JOIN - apenas correspondências (2 linhas)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id
  from a inner join b on b.id = a.id
 order by a.id;

-- A ou B, mas sem correspondência - FULL JOIN filtrado (2 linhas)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id
  from a full outer join b on b.id = a.id
 where a.id is null or b.id is null
 order by coalesce(a.id, b.id);

-- FULL OUTER JOIN - tudo de A e B (4 linhas)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id
  from a full outer join b on b.id = a.id
 order by coalesce(a.id, b.id);

-- CROSS JOIN - todas as combinações (9 linhas)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id
  from a cross join b
 order by a.id, b.id;

-- Resultado vazio (zero linhas)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id
  from a join b on a.id = b.id
 where 1 = 0;

-- EXISTS e NOT EXISTS (2 e 3; somente 1)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id from a where exists (select 1 from b where b.id = a.id) order by a.id;

with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id from a where not exists (select 1 from b where b.id = a.id) order by a.id;

-- LEFT JOIN Oracle legado (+)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id from a, b where a.id = b.id(+) order by a.id;

-- RIGHT JOIN Oracle legado (+)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id from a, b where a.id(+) = b.id order by b.id;

-- FULL equivalente (4 linhas); UNION ALL e filtro do lado sem par
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id from a left join b on a.id = b.id
union all
select a.id as a_id, b.id as b_id from b left join a on b.id = a.id where a.id is null;

-- FULL equivalente (sintaxe antiga Oracle)
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id as a_id, b.id as b_id from a, b where a.id = b.id(+)
union all
select a.id as a_id, b.id as b_id from a, b where a.id(+) = b.id and a.id is null;

-- ON versus WHERE: manter A mesmo se B nao for ativo (3 linhas)
with a (id) as (select 1 from dual union all select 2 from dual union all select 3 from dual),
     b (id, ativo) as (select 2, 'S' from dual union all select 3, 'N' from dual union all select 4, 'S' from dual)
select a.id as a_id, b.id as b_id, b.ativo
  from a left join b on b.id = a.id and b.ativo = 'S' order by a.id;

-- Filtro WHERE (somente ID 2)
with a (id) as (select 1 from dual union all select 2 from dual union all select 3 from dual),
     b (id, ativo) as (select 2, 'S' from dual union all select 3, 'N' from dual union all select 4, 'S' from dual)
select a.id as a_id, b.id as b_id, b.ativo
  from a left join b on b.id = a.id where b.ativo = 'S' order by a.id;

-- Multiplicidade: 2 x 3 = 6 pares
with a (id, rotulo) as (select 2, 'A1' from dual union all select 2, 'A2' from dual),
     b (id, rotulo) as (select 2, 'B1' from dual union all select 2, 'B2' from dual union all select 2, 'B3' from dual)
select a.rotulo as lado_a, b.rotulo as lado_b from a join b on a.id = b.id order by a.rotulo, b.rotulo;
