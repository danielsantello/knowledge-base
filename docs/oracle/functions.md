# Oracle - funções SQL

[Base de Conhecimento](../../README.md) › [Oracle](README.md)

Exemplos reutilizáveis de manipulação de texto SQL.

<a id="sumário"></a>

## Sumário

- [REGEXP_SUBSTR - separar campos delimitados](#regexp-substr)
- [SUBSTR e INSTR - alternativa sem regex](#substr-instr)
- [Referências](#referencias)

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
