# SQL - JOINs no Oracle: ANSI e sintaxe legada

[Base de Conhecimento](../../../README.md) › [JOIN](README.md)

Referência prática inspirada nos exemplos originais sobre regions, countries, employees e departments. O schema HR é ilustrativo: precisa estar instalado/acessível se você quiser executar o trecho que o utiliza. Para dados autossuficientes, use [examples-oracle.sql](examples-oracle.sql).

<a id="sumário"></a>

## Sumário

- [INNER JOIN, USING e NATURAL](#ansi)
- [LEFT e RIGHT: sintaxe antiga (+)](#outer)
- [FULL OUTER JOIN equivalente - UNION ALL](#full-emulacao)
- [CROSS JOIN e produto cartesiano](#cross)
- [Referências](#referencias)

<a id="ansi"></a>

## INNER JOIN, USING e NATURAL

JOIN ... ON é a forma explícita e preferida. USING pode ser usado para colunas de mesmo nome; não qualifique a coluna de junção resultante de USING. NATURAL JOIN infere todas as colunas de nomes iguais, o que pode gerar resultados inesperados após mudanças de estrutura; não use como padrão. As comparações abaixo são equivalentes quando REGION_ID é a única coluna comum relevante nos objetos HR.

```sql
select r.region_name
  from regions r join countries c on c.region_id = r.region_id
 where c.country_name = 'Canada';

select region_name
  from regions join countries using (region_id)
 where country_name = 'Canada';

select region_name
  from regions natural join countries
 where country_name = 'Canada';

-- Forma antiga de INNER JOIN
select r.region_name
  from regions r, countries c
 where c.region_id = r.region_id
   and c.country_name = 'Canada';
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="outer"></a>

## LEFT e RIGHT: sintaxe antiga (+)

No Oracle legado, (+) marca o lado opcional (o lado que será preenchido com NULL quando não houver par). Não indica o lado preservado. Em código novo prefira ANSI; não misture as sintaxes de junção no mesmo bloco. Se houver várias condições de correspondência envolvendo o lado opcional, a sintaxe antiga precisa preservá-lo em todas as condições aplicáveis.

```sql
-- A preservada
select a.id, b.id from a left join b on a.id = b.id;
select a.id, b.id from a, b where a.id = b.id(+);

-- B preservada
select a.id, b.id from a right join b on a.id = b.id;
select a.id, b.id from a, b where a.id(+) = b.id;
```

Essas consultas usam os dados do [guia principal](README.md#dados).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="full-emulacao"></a>

## FULL OUTER JOIN equivalente - UNION ALL

O Oracle não oferece uma forma de escrever FULL OUTER JOIN apenas com um (+) em cada lado da mesma comparação. O código legado pode combinar um LEFT JOIN e as linhas exclusivas de B com UNION ALL. O segundo ramo deve filtrar correspondências; UNION (sem ALL) é arriscado, pois elimina duplicatas legítimas do resultado SQL.

```sql
select a.id as a_id, b.id as b_id
  from a, b
 where a.id = b.id(+)
union all
select a.id as a_id, b.id as b_id
  from a, b
 where a.id(+) = b.id
   and a.id is null;
```

Para outros bancos que não implementam FULL diretamente, a mesma construção pode usar LEFT JOIN ANSI:

```sql
select a.id as a_id, b.id as b_id
  from a left join b on a.id = b.id
union all
select a.id as a_id, b.id as b_id
  from b left join a on a.id = b.id
 where a.id is null;
```

A chave usada para testar ausência deve ser não nula nas linhas correspondentes. Adicione um ORDER BY final se precisar de ordem definida. A construção retorna as mesmas quatro linhas do [FULL JOIN principal](README.md#full) neste exemplo, preservando também a multiplicidade das correspondências.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="cross"></a>

## CROSS JOIN e produto cartesiano

A forma antiga FROM a, b sem condição de junção gera o mesmo produto cartesiano que CROSS JOIN. Use CROSS JOIN explicitamente para indicar intenção. Uma condição de junção omitida pode multiplicar linhas acidentalmente.

```sql
select a.id, b.id from a cross join b;
select a.id, b.id from a, b;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referencias"></a>

## Referências

- [Oracle Database 19c - Joins](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/Joins.html)
- [Oracle Database 19c - SELECT](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/SELECT.html)
- [Oracle - consultas SQL](../../oracle/queries.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
