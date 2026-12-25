# SQL - JOINs: armadilhas e técnicas

[Base de Conhecimento](../../../README.md) › [JOIN](README.md)

O tipo de junção determina a preservação de linhas, mas a condição ON, os filtros e a cardinalidade dos dados determinam o resultado real. Os exemplos principais usam chaves fictícias.

<a id="sumário"></a>

## Sumário

- [ON versus WHERE no OUTER JOIN](#on-where)
- [Cardinalidade e duplicidades](#multiplicidade)
- [EXISTS e NOT EXISTS - presença sem multiplicação](#exists)
- [NULL não é igualdade](#nulos)
- [SELF JOIN e condições compostas](#self)
- [Checklist de revisão](#checklist)

<a id="on-where"></a>

## ON versus WHERE no OUTER JOIN

A condição ON define o que constitui uma correspondência. WHERE filtra o resultado já combinado. Um filtro de B colocado no WHERE depois de um LEFT JOIN pode excluir as linhas de A sem correspondência, transformando na prática o resultado em algo semelhante ao INNER JOIN.

Exemplo: A tem IDs 1, 2, 3. B tem (2, 'S'), (3, 'N'), (4, 'S'). Queremos todos de A, mas somente registros ativos de B.

```sql
select a.id, b.id, b.ativo
  from a left join b
    on b.id = a.id and b.ativo = 'S'
 order by a.id;
```

| A.id | B.id | B.ativo |
| ---: | ---: | --- |
| 1 | NULL | NULL |
| 2 | 2 | S |
| 3 | NULL | NULL |

Se trocar o filtro para WHERE b.ativo = 'S', sobrará apenas o ID 2. A ausência de correspondência à condição completa do ON não significa necessariamente que o ID não existe em B; ele pode existir e não atender ao filtro.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="multiplicidade"></a>

## Cardinalidade e duplicidades

JOIN retorna pares de linhas, não apenas o conjunto de IDs. Se A contém duas linhas com id=2 e B contém três linhas com id=2, o INNER JOIN pela igualdade devolve 2 × 3 = 6 pares. Um LEFT JOIN também devolve todos esses pares, além de eventuais linhas de A sem correspondência. Por isso o diagrama de Venn não é uma previsão de contagem.

| A.id | A.rótulo |
| ---: | --- |
| 2 | A1 |
| 2 | A2 |

| B.id | B.rótulo |
| ---: | --- |
| 2 | B1 |
| 2 | B2 |
| 2 | B3 |

| A.rótulo | B.rótulo |
| --- | --- |
| A1 | B1 |
| A1 | B2 |
| A1 | B3 |
| A2 | B1 |
| A2 | B2 |
| A2 | B3 |

Antes de adicionar DISTINCT para remover duplicidades, confira as chaves e o relacionamento. Um-para-muitos pode produzir várias linhas legitimamente; DISTINCT pode esconder um erro na condição de junção ou eliminar registros diferentes que tenham a mesma projeção.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="exists"></a>

## EXISTS e NOT EXISTS - presença sem multiplicação

EXISTS é um teste de existência (semijunção no sentido lógico): retorna uma linha de A uma vez se ao menos um par existir em B, independentemente de quantos pares haja. NOT EXISTS é uma antijunção: retorna A sem uma correspondência em B. Diferentemente de NOT IN, não é invalidado por um NULL não relacionado na subconsulta.

```sql
select a.id from a
 where exists (select 1 from b where b.id = a.id);

select a.id from a
 where not exists (select 1 from b where b.id = a.id);
```

Use EXISTS quando não precisar selecionar colunas de B. Para LEFT JOIN ... WHERE b.id IS NULL, teste uma coluna que necessariamente seja não nula em uma linha correspondente (por exemplo a PK de B), não qualquer coluna opcional.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="nulos"></a>

## NULL não é igualdade

Com a condição a.id = b.id, dois valores NULL não são iguais: a comparação produz UNKNOWN e não forma um par. FULL JOIN pode produzir uma linha sem par de cada lado, ambas exibindo NULL. Caso a regra de negócio exija considerar NULLs equivalentes, declare isso expressamente e examine o potencial de multiplicação de linhas.

```sql
select a.id, b.id from a join b
  on (a.id = b.id or (a.id is null and b.id is null));
```

Essa condição é diferente do JOIN padrão; se for necessário identificar o lado ausente depois dela, não use o id anulável como indicador de presença. Projete uma chave não nula ou um marcador constante do lado opcional.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="self"></a>

## SELF JOIN e condições compostas

SELF JOIN usa a mesma tabela em papéis distintos, por exemplo funcionário e gerente. Os aliases são essenciais. Uma condição pode ter múltiplas colunas (como chave composta) ou usar comparações não equivalentes, como valores dentro de faixas. Confira todas as partes da chave de negócio para evitar produto cartesiano acidental.

```sql
select e.nome as funcionario, g.nome as gerente
  from funcionario e
  left join funcionario g on g.id = e.id_gerente;
```

A tabela funcionario é fictícia e deve ser adaptada. LEFT JOIN mantém funcionários sem gerente. Não é uma categoria distinta de preservação; trata-se de reutilizar a mesma tabela.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="checklist"></a>

## Checklist de revisão

- Qual lado precisa ter todas as linhas preservadas? A, B, ambos ou nenhum?
- Qual é a condição completa de correspondência?
- As chaves são únicas? Há relação um-para-muitos ou muitos-para-muitos?
- Há NULLs? Como devem ser tratados?
- O filtro deve participar da correspondência (ON) ou filtrar o resultado (WHERE)?
- Preciso de colunas dos dois lados ou só de teste de existência?
- Estou inspecionando a contagem e o resultado esperado, inclusive linhas sem par?
- O banco e a versão oferecem a sintaxe utilizada? Consulte [exemplos Oracle](oracle.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
