# Oracle - funções SQL

[Base de Conhecimento](../../README.md) › [Oracle](README.md)

Referência de funções de linha, manipulação de texto, datas, conversões e expressões condicionais. As funções podem ser usadas em expressões SQL conforme suas restrições; para agregações, consulte [consultas SQL](queries.md#agregacao).

<a id="sumário"></a>

## Sumário

- [Funções de caracteres](#caracteres)
- [Funções numéricas](#numericas)
- [Funções de data e aritmética](#datas)
- [TO_CHAR, TO_NUMBER, TO_DATE e máscaras](#conversao)
- [NVL, NVL2, NULLIF e COALESCE](#nulos)
- [CASE e DECODE](#condicionais)
- [Aspas alternativas (q-quote)](#literais)
- [REGEXP_SUBSTR - separar campos delimitados](#regexp-substr)
- [SUBSTR e INSTR - alternativa sem regex](#substr-instr)
- [Referências](#referencias)

<a id="caracteres"></a>

## Funções de caracteres

| Função | Exemplo | Resultado esperado |
| --- | --- | --- |
| LOWER / UPPER | `upper('Oracle')` | ORACLE |
| INITCAP | `initcap('oracle sql')` | Oracle Sql |
| LENGTH | `length('texto')` | 5 |
| CONCAT | `concat('A','B')` | AB (use \|\| para várias expressões) |
| INSTR | `instr('texto','t',2)` | 4 |
| SUBSTR | `substr('texto',3,4)` | xto |
| RPAD / LPAD | `lpad('7',3,'0')` | 007 |
| TRIM | `trim('  texto  ')` | texto |
| REPLACE | `replace('texto','x','y')` | teyto |

SUBSTR com posição negativa conta a partir do fim; comprimento omitido continua até o fim, posição além do limite retorna NULL. INSTR retorna zero quando não encontra. TRIM permite LEADING, TRAILING ou BOTH por um caractere (espaço por padrão). REPLACE sem substituição remove as ocorrências.

```sql
select substr('texto', -3) as sufixo,
       instr('texto', 't', 1, 2) as segunda_ocorrencia,
       trim(leading '0' from '0007') as sem_zeros,
       replace('A-B-C', '-') as sem_hifens
  from dual;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="numericas"></a>

## Funções numéricas

ROUND arredonda, TRUNC trunca, MOD calcula o resto para operandos numéricos. Casas decimais negativas deslocam a posição para a esquerda.

```sql
select round(14.9) as arredondado,
       trunc(14.9) as truncado,
       round(123.456, 2) as duas_casas,
       trunc(123.456, 2) as sem_arredondar,
       mod(14,3) as resto
  from dual;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="datas"></a>

## Funções de data e aritmética

DATE guarda horário até segundos. SYSDATE retorna a data/hora do servidor; CURRENT_DATE segue o fuso da sessão. Subtrair duas datas DATE retorna dias, inclusive frações; somar um número a DATE adiciona dias. Para TIMESTAMP e precisão de horário, considere INTERVAL. MONTHS_BETWEEN devolve quantidade de meses (pode ser fracionária); ADD_MONTHS desloca meses respeitando a regra de fim de mês. LAST_DAY obtém o último dia. NEXT_DAY retorna o primeiro dia indicado após a data informada; o nome do dia depende de NLS_DATE_LANGUAGE (não dependa de um número fixo para domingo). TRUNC e ROUND de DATE aceitam uma unidade de data.

```sql
select sysdate as agora_servidor,
       current_date as agora_sessao,
       date '2026-02-01' - date '2026-01-01' as dias,
       months_between(date '2026-04-15', date '2026-01-15') as meses,
       add_months(date '2026-01-31', 1) as proximo_mes,
       last_day(date '2026-02-15') as fim_mes,
       trunc(sysdate, 'MM') as inicio_mes,
       round(sysdate) as dia_arredondado
  from dual;

-- NEXT_DAY: use o nome de dia na lingua da sessao.
-- select next_day(date '2026-01-15', 'MONDAY') from dual;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="conversao"></a>

## TO_CHAR, TO_NUMBER, TO_DATE e máscaras

Evite conversões implícitas dependentes de NLS. TO_CHAR formata datas/números para texto; TO_DATE converte texto para DATE; TO_NUMBER converte texto para NUMBER. Para timestamps, TO_TIMESTAMP. Um literal DATE YYYY-MM-DD independe do formato padrão da sessão.

| Máscara de data | Significado |
| --- | --- |
| YYYY, RR | Ano com quatro dígitos; RR interpreta século de ano com dois dígitos (evite para novas entradas). |
| MM, MON, MONTH | Mês numérico, abreviado, por extenso. |
| DD, DDD, DY, DAY | Dia do mês, do ano, dia da semana abreviado/por extenso. |
| HH24, HH12, MI, SS | Hora 24/12h, minutos, segundos. |
| FF | Fração de segundos de TIMESTAMP. |
| FM | Suprime preenchimento em formatos. |
| FX | Exige correspondência exata da entrada com a máscara. |

| Máscara numérica | Significado |
| --- | --- |
| 9 / 0 | Posição de dígito opcional / zero obrigatório. |
| D / G | Separador decimal / agrupamento conforme NLS_NUMERIC_CHARACTERS. |
| S / L | Sinal / moeda local. |

Use NLS explícito quando necessário. TO_CHAR com máscara estreita demais pode produzir #; não use TO_NUMBER com entrada já numérica e máscara de texto para arredondar (use ROUND).

```sql
select to_char(date '2026-01-15', 'DD/MM/YYYY') as data_formatada,
       to_char(date '2026-01-15', 'FMDay', 'NLS_DATE_LANGUAGE=ENGLISH') as dia,
       to_date('15/01/2026', 'FXDD/MM/YYYY') as data_convertida,
       to_char(1234.56, 'FM9G999D00', 'NLS_NUMERIC_CHARACTERS='',.''') as valor_br,
       to_number('1.234,56', '9G999D99', 'NLS_NUMERIC_CHARACTERS='',.''') as numero
  from dual;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="nulos"></a>

## NVL, NVL2, NULLIF e COALESCE

NULL representa ausência de valor; não significa zero nem espaço. Expressões aritméticas com NULL retornam NULL. NVL retorna uma alternativa para valor nulo; NVL2 escolhe resultados conforme a nulabilidade; NULLIF retorna NULL se os argumentos forem iguais; COALESCE devolve o primeiro não nulo (todos nulos: NULL). Use tipos compatíveis, sem depender de ordem de avaliação de NVL; COALESCE possui avaliação de curto-circuito.

```sql
select nvl(null, 'padrao') as nvl_exemplo,
       nvl2('X','presente','ausente') as nvl2_exemplo,
       nullif('A','A') as igual,
       coalesce(null, null, 'alternativa') as primeiro
  from dual;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="condicionais"></a>

## CASE e DECODE

CASE simples compara valores; CASE pesquisado testa condições. Sem ELSE, quando não houver correspondência, o retorno é NULL. DECODE compara valores com pares busca/resultado e um padrão opcional, considerando dois NULL iguais de forma própria. Prefira CASE para condições e portabilidade.

```sql
select case 'S' when 'S' then 'Ativo' else 'Inativo' end as status,
       case when 150 >= 100 then 'Faixa alta' else 'Faixa baixa' end as faixa,
       decode('S', 'S', 'Ativo', 'Inativo') as status_decode
  from dual;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="literais"></a>

## Aspas alternativas (q-quote)

Use aspas simples duplicadas para representar uma aspa literal. O mecanismo q-quote permite delimitadores de pares ([] , {}, <> ou ()) ou um delimitador simples, útil para textos que contêm apóstrofos. Aspas duplas são usadas para identificadores delimitados, não para strings.

```sql
select 'D''agua' as comum,
       q'[D'agua]' as alternativa,
       q'!Texto com 'aspas'!' as outro
  from dual;
```


<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="regexp-substr"></a>

## REGEXP_SUBSTR - separar campos delimitados

`REGEXP_SUBSTR` retorna uma substring correspondente a uma expressão regular. No exemplo, `([^|]*)([|]|$)` captura o conteúdo até o próximo pipe ou fim do texto. Os argumentos selecionam posição inicial, ocorrência, parâmetros de comparação e subexpressão (o sexto argumento, disponível a partir do Oracle 11g). Capturar a primeira subexpressão conserva a posição de campos vazios, que o Oracle representa como `NULL`. O exemplo presume linhas simples, sem aspas escapadas ou delimitadores dentro do campo; use um parser apropriado para formatos mais complexos.

**Script:** [`regexp_substr.sql`](scripts/regexp_substr.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="substr-instr"></a>

## SUBSTR e INSTR - alternativa sem regex

`INSTR` localiza a ocorrência de um delimitador; `SUBSTR` extrai o texto entre duas posições. O modelo extrai o quinto campo de uma linha fictícia usando a quarta e quinta ocorrências do pipe. Verifique a existência dos delimitadores antes de calcular o comprimento, especialmente com campos finais ou linhas incompletas.

**Script:** [`regexp_substr.sql`](scripts/regexp_substr.sql).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referencias"></a>

## Referências

- [Oracle Database 19c - SQL Language Reference](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/)
- [REGEXP_SUBSTR](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/REGEXP_SUBSTR.html)
- [Expressões regulares - fundamentos](../regex.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
