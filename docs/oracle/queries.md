# Oracle - consultas SQL

[Base de Conhecimento](../../README.md) › [Oracle](README.md)

Referência com exemplos independentes. Os modelos com tabelas supõem objetos fictícios compatíveis com os [scripts de DDL](ddl.md); adapte nomes ao ambiente.

<a id="sumário"></a>

## Sumário

- [SELECT, projeção e aliases](#select)
- [WHERE, BETWEEN, IN, LIKE e lógica](#filtros)
- [ORDER BY, NULLS FIRST e NULLS LAST](#ordenacao)
- [GROUP BY, HAVING e funções agregadas](#agregacao)
- [JOIN, INNER, OUTER, CROSS, USING e NATURAL](#joins)
- [Outer join legado (+)](#outer-legado)
- [Subconsultas escalares, correlatas, EXISTS, ANY e ALL](#subconsultas)
- [UNION, UNION ALL, INTERSECT e MINUS](#conjuntos)
- [Referências](#referencias)

<a id="select"></a>

## SELECT, projeção e aliases

SELECT escolhe as expressões retornadas; FROM fornece as fontes; WHERE filtra linhas. DISTINCT remove duplicatas da combinação de colunas projetadas. Use aliases simples ou aspas duplas para espaços/caixa. DUAL é útil para avaliar expressões sem uma tabela de negócio.

```sql
select distinct id_grupo, ativo
  from app_owner.cliente_exemplo
 where ativo = 'S';

select 2 + 3 as resultado, 'Oracle' || ' SQL' as "Texto de exemplo"
  from dual;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="filtros"></a>

## WHERE, BETWEEN, IN, LIKE e lógica

- BETWEEN inclui os limites; para datas com horário, intervalos semiabertos (`>= inicio AND < fim`) evitam excluir registros do último dia.
- IN verifica pertencimento; LIKE aceita % (zero ou mais caracteres) e _ (um caractere). ESCAPE permite pesquisar esses caracteres literalmente.
- Use parênteses ao combinar AND, OR e NOT. SQL tem lógica de três valores (TRUE, FALSE e UNKNOWN): WHERE seleciona somente TRUE.
- Teste nulos com IS NULL ou IS NOT NULL, não com = NULL; NOT IN com um valor nulo no conjunto pode produzir UNKNOWN. Confira a intenção e considere NOT EXISTS.

```sql
select id_cliente, nome
  from app_owner.cliente_exemplo
 where id_grupo in (10, 20)
   and (valor between 100 and 500 or valor is null);

select 'COD_001' as codigo from dual
 where 'COD_001' like 'COD!_%' escape '!';

select * from app_owner.cliente_exemplo
 where dt_cadastro >= date '2026-01-01'
   and dt_cadastro <  date '2026-02-01';
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="ordenacao"></a>

## ORDER BY, NULLS FIRST e NULLS LAST

ORDER BY é a única garantia explícita de ordenação de um resultado. Pode referenciar nomes, expressões, aliases e posições (estas são frágeis em manutenção). ASC usa NULLS LAST por padrão, DESC usa NULLS FIRST. Defina um segundo critério estável para desempate quando a ordem das linhas importa.

```sql
select id_cliente, nome, valor
  from app_owner.cliente_exemplo
 order by valor desc nulls last, id_cliente asc;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="agregacao"></a>

## GROUP BY, HAVING e funções agregadas

WHERE filtra as linhas antes do agrupamento; HAVING filtra os grupos. Expressões não agregadas que dependem das linhas devem ser compatíveis com GROUP BY. É possível agrupar sem usar função agregada e usar HAVING sem GROUP BY (grupo único). GROUP BY não ordena os resultados.

| Função | Comportamento |
| --- | --- |
| COUNT(*) | Conta todas as linhas. |
| COUNT(expr) | Conta valores não nulos. |
| COUNT(DISTINCT expr) | Conta valores distintos não nulos. |
| SUM, AVG | Total e média, ignorando nulos. |
| MIN, MAX | Menor e maior, ignorando nulos. |
| VARIANCE, STDDEV | Medidas de dispersão. |

A opção DISTINCT elimina valores repetidos antes de agregar. AVG(NVL(valor,0)) inclui os nulos como zero no denominador, ao contrário de AVG(valor). Em um SELECT agrupado, agregações podem ser aninhadas (por exemplo AVG(MAX(valor)) com GROUP BY), WHERE não aceita agregações do mesmo bloco de consulta; HAVING pode usar agregações para filtrar grupos.

```sql
select id_grupo,
       count(*) as total,
       count(valor) as com_valor,
       sum(valor) as soma,
       avg(valor) as media
  from app_owner.cliente_exemplo
 where ativo = 'S'
 group by id_grupo
having count(*) >= 2
 order by total desc;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="joins"></a>

## JOIN, INNER, OUTER, CROSS, USING e NATURAL

Consulte o [guia visual exclusivo de JOINs](../sql/joins/README.md) para comparar resultados e os [exemplos específicos do Oracle](../sql/joins/oracle.md), incluindo a sintaxe legada.

| Junção | Resultado |
| --- | --- |
| INNER JOIN | Linhas com correspondência na condição. |
| LEFT JOIN | Todas as linhas à esquerda e as correspondentes à direita. |
| RIGHT JOIN | Todas as linhas à direita e as correspondentes à esquerda. |
| FULL OUTER JOIN | Mantém linhas sem par de ambos os lados. |
| CROSS JOIN | Produto cartesiano. |
| SELF JOIN | A mesma tabela referenciada com aliases diferentes. |

Prefira JOIN ... ON explícito. USING usa nomes compartilhados, sem qualificar as colunas indicadas na cláusula. NATURAL JOIN usa todos os nomes comuns implicitamente e pode mudar de comportamento após alteração de schema. Uma junção não precisa usar igualdade (por exemplo, faixas).

```sql
select c.nome, g.nome as grupo
  from app_owner.cliente_exemplo c
  left join app_owner.grupo_exemplo g
    on g.id_grupo = c.id_grupo;

-- USING: id_grupo existe em ambas as tabelas
select id_grupo, c.nome
  from app_owner.cliente_exemplo c
  join app_owner.grupo_exemplo g using (id_grupo);

-- Autorrelação: id_pai é uma coluna fictícia da tabela grupo
select filho.nome, pai.nome as nome_pai
  from app_owner.grupo_exemplo filho
  left join app_owner.grupo_exemplo pai on pai.id_grupo = filho.id_pai;
```

Ao filtrar a tabela opcional de um LEFT JOIN, uma condição no WHERE pode remover as linhas que você queria preservar. Coloque no ON as condições que fazem parte da correspondência e use WHERE para filtros do resultado.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="outer-legado"></a>

## Outer join legado (+)

A sintaxe Oracle antiga coloca (+) no lado opcional da comparação. É útil para ler sistemas legados, mas prefira a sintaxe ANSI para código novo; não misture as duas sintaxes no mesmo bloco de consulta. Para FULL OUTER JOIN, use ANSI; uma emulação com UNION ALL exige excluir do segundo ramo as linhas já encontradas, preservando duplicidades quando necessárias.

```sql
select c.nome, g.nome as grupo
  from app_owner.cliente_exemplo c,
       app_owner.grupo_exemplo g
 where c.id_grupo = g.id_grupo(+);

-- Equivalente ANSI
select c.nome, g.nome as grupo
  from app_owner.cliente_exemplo c
  left join app_owner.grupo_exemplo g on c.id_grupo = g.id_grupo;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="subconsultas"></a>

## Subconsultas escalares, correlatas, EXISTS, ANY e ALL

Uma subconsulta pode aparecer em SELECT, FROM, WHERE, HAVING e em expressões de DML conforme a sintaxe. Uma escalar deve retornar uma coluna e no máximo uma linha (zero linhas resulta NULL; mais de uma gera erro). Para várias linhas, use IN, EXISTS, ANY ou ALL conforme o teste. Uma correlata referencia colunas da consulta externa; não assuma que o otimizador necessariamente a executará uma vez por linha.

```sql
select c.id_cliente, c.nome,
       (select max(g.nome) from app_owner.grupo_exemplo g
         where g.id_grupo = c.id_grupo) as grupo
  from app_owner.cliente_exemplo c
 where exists (select 1 from app_owner.grupo_exemplo g
                where g.id_grupo = c.id_grupo);

select * from app_owner.cliente_exemplo c
 where c.valor > all (select valor from app_owner.cliente_exemplo
                       where id_grupo = 10 and valor is not null);
```

ANY satisfaz a comparação com pelo menos um valor, ALL com todos; um conjunto vazio e nulos mudam a avaliação, por isso teste esses casos.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="conjuntos"></a>

## UNION, UNION ALL, INTERSECT e MINUS

As consultas devem devolver o mesmo número de colunas e tipos de grupos compatíveis. UNION elimina duplicatas, UNION ALL mantém todas, INTERSECT devolve linhas comuns distintas, MINUS devolve linhas distintas da primeira consulta ausentes da segunda. Em Oracle 19c os operadores têm a mesma precedência e são avaliados da esquerda para a direita; para evitar ambiguidades entre versões, agrupe expressões com parênteses. Não assuma ordem em UNION ou UNION ALL; use um ORDER BY final.

```sql
select id_cliente from app_owner.cliente_exemplo where ativo = 'S'
union all
select id_cliente from app_owner.cliente_exemplo where ativo = 'N'
order by id_cliente;

select id_grupo from app_owner.cliente_exemplo
minus
select id_grupo from app_owner.grupo_exemplo;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referencias"></a>

## Referências

- [Oracle Database 19c - SELECT](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/SELECT.html)
- [SQL Language Reference](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
