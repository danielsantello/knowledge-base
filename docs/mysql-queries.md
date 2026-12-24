# MySQL 8.4 — Consultas e técnicas SQL

[Base de Conhecimento](../README.md) › Bancos de Dados

<a id="sumário"></a>

## Sumário

- [GROUP_CONCAT — agregar valores em uma string](#group-concat)
- [Comparar duas tabelas](#comparação)
- [INSERT IGNORE e INSERT ... SELECT](#insert-ignore)
- [Hierarquia com WITH RECURSIVE (alternativa a CONNECT BY PRIOR)](#hierarquia)
- [FULLTEXT — busca textual nativa](#fulltext)
- [Referências](#referências)

<a id="group-concat"></a>

## GROUP_CONCAT — agregar valores em uma string

~~~sql
WITH itens AS (
    SELECT 1 AS pedido_id, 'B' AS codigo
    UNION ALL SELECT 1, 'A'
    UNION ALL SELECT 1, 'A'
    UNION ALL SELECT 2, 'C'
)
SELECT pedido_id,
       GROUP_CONCAT(DISTINCT codigo ORDER BY codigo SEPARATOR ', ') AS codigos
  FROM itens
 GROUP BY pedido_id;
~~~
Resultado: pedido 1 → A, B; pedido 2 → C. GROUP_CONCAT ignora NULL e retorna NULL quando não há valores não nulos. DISTINCT é opcional; ORDER BY interno determina a ordem dos itens; SEPARATOR define o delimitador. Não confunda lista textual com relação normalizada.

O resultado é limitado por group_concat_max_len (em bytes) e pelo limite efetivo de pacote. Consulte antes de ajustar:

~~~sql
SELECT @@session.group_concat_max_len, @@max_allowed_packet;
~~~

Se houver truncamento, confira SHOW WARNINGS imediatamente após a consulta; ajuste apenas a sessão quando necessário, dimensionando o resultado e o uso de memória. Para dados estruturados e consumo via API, considere JSON_ARRAYAGG ou retornar as linhas individualmente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="comparação"></a>

## Comparar duas tabelas

Quando se deseja descobrir quais registros existem em uma origem ou em outra, identifique primeiro as colunas que definem uma linha e se duplicatas são relevantes. O padrão abaixo usa dados fictícios:

~~~sql
WITH a AS (
    SELECT 1 AS id, 'A' AS codigo
    UNION ALL SELECT 2, 'B'
    UNION ALL SELECT 2, 'B'
),
b AS (
    SELECT 1 AS id, 'A' AS codigo
    UNION ALL SELECT 3, 'C'
),
origens AS (
    SELECT id, codigo, 1 AS qtd_a, 0 AS qtd_b FROM a
    UNION ALL
    SELECT id, codigo, 0, 1 FROM b
)
SELECT id, codigo, SUM(qtd_a) AS ocorrencias_a,
       SUM(qtd_b) AS ocorrencias_b
  FROM origens
 GROUP BY id, codigo
HAVING SUM(qtd_a) <> SUM(qtd_b)
 ORDER BY id, codigo;
~~~

Resultado: id 2, B possui 2 ocorrências somente em A; id 3, C possui 1 somente em B. Se o objetivo for apenas diferença de presença (ignorar multiplicidades), troque a condição HAVING por (SUM(qtd_a) = 0 OR SUM(qtd_b) = 0). O antigo HAVING COUNT(*) = 1 com UNION ALL só representa diferença simétrica se cada combinação aparece no máximo uma vez por tabela; pode esconder registros duplicados. Para tabelas enormes, avalie índices, planos, comparações com NOT EXISTS e lotes consistentes. Use o operador NULL-safe <=> quando for necessário tratar NULL como igual a NULL em joins/comparações.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="insert-ignore"></a>

## INSERT IGNORE e INSERT ... SELECT

Útil quando uma carga precisa ignorar conflitos de unicidade já esperados. Observe que IGNORE também pode transformar outros erros de dados em avisos, dependendo do erro e modo SQL. Não é equivalente a validar dados.

Exemplo em sessão isolada MySQL, usando tabelas temporárias:

~~~sql
CREATE TEMPORARY TABLE lab_origem (
    codigo VARCHAR(20) NOT NULL,
    pendente BOOLEAN NOT NULL
);
CREATE TEMPORARY TABLE lab_destino (
    codigo VARCHAR(20) PRIMARY KEY,
    resultado VARCHAR(50) NULL
);
INSERT INTO lab_origem VALUES ('A', TRUE), ('A', TRUE),
    ('B', TRUE), ('C', FALSE);
INSERT INTO lab_destino VALUES ('A', 'existente');

INSERT IGNORE INTO lab_destino (codigo, resultado)
SELECT DISTINCT codigo, NULL
  FROM lab_origem
 WHERE pendente = TRUE;
SHOW WARNINGS;
SELECT * FROM lab_destino ORDER BY codigo;
~~~

A permanecerá com o resultado existente e B será inserido com NULL; C não corresponde ao filtro. A chave única é indispensável para impedir duplicidade. Declare explicitamente as colunas de destino, examine avisos e reconcilie origem/destino. Para upsert (atualizar em conflito) existe ON DUPLICATE KEY UPDATE, com semântica diferente. Não aplique IGNORE em importações que exigem rejeitar dados inválidos.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="hierarquia"></a>

## Hierarquia com WITH RECURSIVE (alternativa a CONNECT BY PRIOR)

Modelagem de lista de adjacência: cada registro tem id próprio e parent_id apontando para seu pai; NULL indica raiz. Oracle usa CONNECT BY PRIOR; em MySQL 8.0+ prefira CTE recursiva nativa. Os workarounds antigos com função armazenada ou procedure recursiva, variáveis de sessão e tabela temporária não são necessários hoje. A procedure antiga montava consultas dinamicamente a partir de nomes de tabelas, sem ordenação determinística por filho, com risco de injeção se identificadores não fossem validados. Não reutilize esse código como implementação moderna: a CTE evita a montagem dinâmica e a dependência do limite max_sp_recursion_depth; mantenha controle de profundidade e integridade.

Exemplo autocontido, somente leitura:

~~~sql
WITH RECURSIVE unidades AS (
    SELECT 1 AS id, CAST('Operações' AS CHAR(80)) AS nome,
           CAST(NULL AS SIGNED) AS parent_id
    UNION ALL SELECT 2, 'Financeiro', NULL
    UNION ALL SELECT 3, 'Suporte', 1
    UNION ALL SELECT 4, 'Infraestrutura', 1
    UNION ALL SELECT 5, 'Redes', 4
),
arvore AS (
    SELECT id, nome, parent_id, 0 AS nivel,
           CAST(LPAD(id, 10, '0') AS CHAR(512)) AS caminho
      FROM unidades
     WHERE parent_id IS NULL
    UNION ALL
    SELECT u.id, u.nome, u.parent_id, a.nivel + 1,
           CONCAT(a.caminho, '/', LPAD(u.id, 10, '0'))
      FROM unidades u
      JOIN arvore a ON u.parent_id = a.id
     WHERE a.nivel < 30
)
SELECT id, parent_id, nivel,
       CONCAT(REPEAT('  ', nivel), nome) AS hierarquia
  FROM arvore
 ORDER BY caminho;
~~~

O termo inicial seleciona raízes; o termo recursivo encontra filhos; nivel conta a distância à raiz. O CAST do caminho no termo inicial fornece espaço para a ampliação (o exemplo limita a profundidade a 30 e usa IDs positivos de até dez dígitos). ORDER BY caminho preserva ordem de árvore; nível zero é a convenção escolhida.

Em tabela persistente, use PRIMARY KEY(id), índice em parent_id e foreign key quando adequada. Uma FK não impede ciclos: valide relações, evite ciclos antes da gravação e use limites/controle de nós visitados quando percorrer grafos. O limite do exemplo evita crescimento indefinido, não garante integridade, e pode ocultar ramos profundos. Uma consulta iniciada só nas raízes não mostra ciclos desconectados nem registros órfãos. MySQL limita recursão por cte_max_recursion_depth; não aumente indiscriminadamente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="fulltext"></a>

## FULLTEXT — busca textual nativa

Em MySQL 8.4, índices FULLTEXT podem ser usados em colunas textuais de tabelas InnoDB e MyISAM. Para um laboratório isolado MySQL, crie uma tabela fictícia nova em schema de testes (não execute sobre tabela existente):

~~~sql
CREATE TABLE lab_documentos (
    id INT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    corpo TEXT NOT NULL,
    FULLTEXT KEY ft_documentos (titulo, corpo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
INSERT INTO lab_documentos VALUES
 (1, 'Tecnologia', 'Pesquisa e desenvolvimento'),
 (2, 'Receitas', 'Culinária caseira');
SELECT id, titulo
  FROM lab_documentos
 WHERE MATCH(titulo, corpo) AGAINST('+tecnologia' IN BOOLEAN MODE);
SELECT id, titulo
  FROM lab_documentos
 WHERE titulo = 'Tecnologia';
~~~

MATCH/AGAINST procura termos indexados (o + exige a ocorrência no modo booleano; - exclui). A igualdade compara o valor sob as regras da collation e não é busca por tokens. Stopwords, tamanho mínimo do token, parser, idioma e collation afetam os resultados. Confirme que as colunas de MATCH correspondem a um índice FULLTEXT adequado; em produção avalie custo de criação/manutenção e planos. Use parâmetros para expressões fornecidas por usuários e controle sua semântica. O Sphinx usa outra sintaxe: veja [Sphinx Search](sphinx.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [MySQL — aggregate functions](https://dev.mysql.com/doc/refman/8.4/en/aggregate-functions.html)
- [MySQL — INSERT](https://dev.mysql.com/doc/refman/8.4/en/insert.html)
- [MySQL — WITH / CTEs](https://dev.mysql.com/doc/refman/8.4/en/with.html)
- [MySQL — administração e diagnóstico](mysql-admin.md)
- [MySQL — cliente de linha de comando](mysql.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
