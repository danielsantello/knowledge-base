# SQL - JOINs: guia visual e prático

[Base de Conhecimento](../../../README.md) › Bancos de Dados › SQL › JOIN

Uma área de consulta dedicada a JOINs, criada a partir dos apontamentos e da ilustração original de Daniel Santello. O objetivo é decidir qual junção usar a partir do resultado desejado, sem depender de decorar diagramas. Os exemplos são de sintaxe ANSI, com preparação executável em Oracle.

<a id="sumário"></a>

## Sumário

- [Mapa visual original](#mapa)
- [Dados de exemplo - A e B](#dados)
- [LEFT JOIN - tudo de A](#left)
- [RIGHT JOIN - tudo de B](#right)
- [Somente A - sem correspondência em B](#left-only)
- [Somente B - sem correspondência em A](#right-only)
- [INNER JOIN - apenas correspondências](#inner)
- [A ou B, mas sem correspondência - FULL JOIN filtrado](#exclusive)
- [FULL OUTER JOIN - tudo de A e B](#full)
- [Resultado vazio](#vazio)
- [CROSS JOIN - todas as combinações](#cross)
- [Como escolher sem decorar](#escolha)
- [Exemplos adicionais](#aprofundar)

<a id="mapa"></a>

## Mapa visual original

![Ilustração original com oito diagramas de dois círculos representando A e B](assets/join.webp)

*Ilustração original de Daniel Santello, preservada sem alterações.*

Leia os diagramas da esquerda para a direita, primeiro a linha superior e depois a inferior. A área cinza representa quais chaves/linhas devem ser incluídas, sob a hipótese de uma correspondência simples por chave.

| Posição na imagem | O que quero retornar | Consulta |
| --- | --- | --- |
| 1. Superior, primeira | Tudo de A, com B quando houver par | [LEFT JOIN](#left) |
| 2. Superior, segunda | Tudo de B, com A quando houver par | [RIGHT JOIN](#right) |
| 3. Superior, terceira | Apenas A sem B | [LEFT JOIN + filtro](#left-only) |
| 4. Superior, quarta | Apenas B sem A | [RIGHT JOIN + filtro](#right-only) |
| 5. Inferior, primeira | Apenas correspondências | [INNER JOIN](#inner) |
| 6. Inferior, segunda | Apenas linhas sem par dos dois lados | [FULL JOIN + filtro](#exclusive) |
| 7. Inferior, terceira | Correspondências e linhas sem par dos dois lados | [FULL OUTER JOIN](#full) |
| 8. Inferior, quarta | Nenhuma área preenchida: resultado vazio | [Resultado vazio](#vazio) |

O oitavo desenho não corresponde a um tipo de JOIN independente. Um [CROSS JOIN](#cross) produz pares de linhas, não uma área de Venn. Os diagramas ajudam na escolha do tipo de junção, mas não informam quantidade de linhas quando uma chave tem vários pares, nem mostram NULLs ou filtros. Consulte [armadilhas de JOIN](pitfalls.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="dados"></a>

## Dados de exemplo - A e B

Vamos usar duas tabelas virtuais. O identificador é não nulo e único dentro de cada tabela neste exemplo.

| A.id | B.id |
| ---: | ---: |
| 1 | 2 |
| 2 | 3 |
| 3 | 4 |

As colunas acima representam duas listas independentes, não pares de linhas. Os IDs 2 e 3 ocorrem em ambas; 1 ocorre somente em A; 4, somente em B.

Antes de executar qualquer consulta das próximas seções no Oracle, coloque este WITH antes do SELECT, ou abra [examples-oracle.sql](examples-oracle.sql), que já traz os dados em cada consulta e pode ser executado sem criar tabelas.

```sql
with a (id) as (
  select 1 from dual union all
  select 2 from dual union all
  select 3 from dual
), b (id) as (
  select 2 from dual union all
  select 3 from dual union all
  select 4 from dual
)
select a.id from a order by a.id;
```

Na saída, NULL identifica uma coluna sem valor. Neste conjunto, as chaves originais são não nulas, de modo que NULL no lado opcional indica ausência de correspondência.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="left"></a>

## LEFT JOIN - tudo de A

Preserva todas as linhas de A. Quando existe correspondência em B, adiciona as colunas de B; quando não existe, as colunas de B aparecem como NULL.

```sql
select a.id as a_id, b.id as b_id
  from a left join b on b.id = a.id
 order by a.id;
```

**Resultado (3 linhas):**

| a_id | b_id |
| ---: | ---: |
| 1 | NULL |
| 2 | 2 |
| 3 | 3 |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="right"></a>

## RIGHT JOIN - tudo de B

É o espelho do LEFT JOIN. Preserva todas as linhas de B e preenche com NULL as colunas de A quando faltarem correspondências.

```sql
select a.id as a_id, b.id as b_id
  from a right join b on b.id = a.id
 order by b.id;
```

**Resultado (3 linhas):**

| a_id | b_id |
| ---: | ---: |
| 2 | 2 |
| 3 | 3 |
| NULL | 4 |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="left-only"></a>

## Somente A - sem correspondência em B

O LEFT JOIN preserva A. Depois, WHERE b.id IS NULL retém somente as linhas que não encontraram par. Também conhecido como anti-join à esquerda.

```sql
select a.id as a_id, b.id as b_id
  from a left join b on b.id = a.id
 where b.id is null
 order by a.id;
```

**Resultado (1 linha):**

| a_id | b_id |
| ---: | ---: |
| 1 | NULL |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="right-only"></a>

## Somente B - sem correspondência em A

O RIGHT JOIN preserva B. Depois, WHERE a.id IS NULL retém as linhas de B sem correspondência em A.

```sql
select a.id as a_id, b.id as b_id
  from a right join b on b.id = a.id
 where a.id is null
 order by b.id;
```

**Resultado (1 linha):**

| a_id | b_id |
| ---: | ---: |
| NULL | 4 |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="inner"></a>

## INNER JOIN - apenas correspondências

Retorna somente pares que satisfazem ON, excluindo as linhas sem correspondência nos dois lados. JOIN sem qualificador equivale a INNER JOIN.

```sql
select a.id as a_id, b.id as b_id
  from a inner join b on b.id = a.id
 order by a.id;
```

**Resultado (2 linhas):**

| a_id | b_id |
| ---: | ---: |
| 2 | 2 |
| 3 | 3 |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="exclusive"></a>

## A ou B, mas sem correspondência - FULL JOIN filtrado

Preserva os dois lados, mas elimina as correspondências. Restam apenas linhas sem par (diferença simétrica no nível de presença das chaves deste exemplo).

```sql
select a.id as a_id, b.id as b_id
  from a full outer join b on b.id = a.id
 where a.id is null or b.id is null
 order by coalesce(a.id, b.id);
```

**Resultado (2 linhas):**

| a_id | b_id |
| ---: | ---: |
| 1 | NULL |
| NULL | 4 |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="full"></a>

## FULL OUTER JOIN - tudo de A e B

Retorna os pares correspondentes e as linhas sem par de ambos os lados. Preenche o lado ausente com NULL.

```sql
select a.id as a_id, b.id as b_id
  from a full outer join b on b.id = a.id
 order by coalesce(a.id, b.id);
```

**Resultado (4 linhas):**

| a_id | b_id |
| ---: | ---: |
| 1 | NULL |
| 2 | 2 |
| 3 | 3 |
| NULL | 4 |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="vazio"></a>

## Resultado vazio

O oitavo desenho representa nenhuma linha retornada. Uma junção pode produzir um resultado vazio, por exemplo quando um INNER JOIN não encontra pares. Não há um operador de junção chamado EMPTY JOIN. Para o conjunto atual, uma condição deliberadamente falsa produz zero linhas.

```sql
select a.id as a_id, b.id as b_id
  from a inner join b on b.id = a.id
 where 1 = 0;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="cross"></a>

## CROSS JOIN - todas as combinações

Combina cada linha de A com cada linha de B, sem uma condição de correspondência. Para três linhas de cada lado, são nove pares. O desenho de Venn não representa esse produto.

```sql
select a.id as a_id, b.id as b_id
  from a cross join b
 order by a.id, b.id;
```

**Resultado (9 linhas):**

| a_id | b_id |
| ---: | ---: |
| 1 | 2 |
| 1 | 3 |
| 1 | 4 |
| 2 | 2 |
| 2 | 3 |
| 2 | 4 |
| 3 | 2 |
| 3 | 3 |
| 3 | 4 |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="escolha"></a>

## Como escolher sem decorar

1. Quero somente pares que existem nos dois lados? INNER JOIN.
2. Preciso preservar A, independentemente de B? LEFT JOIN.
3. Quero somente registros de A sem B? NOT EXISTS ou LEFT JOIN com teste de ausência.
4. Preciso preservar B? RIGHT JOIN (ou inverta a ordem e escreva LEFT JOIN).
5. Preciso preservar ambos os lados? FULL OUTER JOIN.
6. Quero somente registros sem correspondência em nenhum dos lados? FULL OUTER JOIN com filtro de ausência.
7. Preciso de todas as combinações? CROSS JOIN.

Não confunda FULL OUTER JOIN com UNION: o primeiro combina colunas lado a lado por uma condição, enquanto UNION combina resultados de consultas verticalmente e elimina duplicidades (UNION ALL preserva). Se precisar apenas da presença de uma chave, EXISTS pode evitar a multiplicação de linhas.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="aprofundar"></a>

## Exemplos adicionais

- [Armadilhas e técnicas: ON vs WHERE, duplicidades, NULL, EXISTS e SELF JOIN](pitfalls.md)
- [JOINs no Oracle: ANSI, sintaxe legada (+), USING, NATURAL e FULL equivalente](oracle.md)
- [Script executável Oracle, com todos os exemplos](examples-oracle.sql)
- [Consultas Oracle](../../oracle/queries.md#joins)
- [Documentação oficial Oracle - Joins](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/Joins.html)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
