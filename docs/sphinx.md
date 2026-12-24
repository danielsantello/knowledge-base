# Sphinx Search — Conceitos e consultas

[Base de Conhecimento](../README.md) › Bancos de Dados

<a id="sumário"></a>

## Sumário

- [O que é Sphinx Search](#conceitos)
- [Consultar um índice de busca](#conexão)
- [Indexação e administração](#administração)
- [SphinxQL x MySQL FULLTEXT](#mysql)
- [Referências](#referências)

<a id="conceitos"></a>

## O que é Sphinx Search

Sphinx é um mecanismo de busca textual que mantém índices próprios para pesquisar documentos. Uma aplicação pode guardar seus dados transacionais em MySQL e enviar campos selecionados para o índice de busca. O índice não substitui a fonte de verdade; a aplicação precisa planejar atualização, atraso, reconstrução e tratamento de exclusões.

SphinxQL utiliza sintaxe semelhante a SQL e pode aceitar conexões pelo protocolo MySQL, mas não é o servidor MySQL. As funções, recursos, ranking e sintaxe dependem da versão. Manticore Search é um projeto distinto, derivado do Sphinx; consulte a documentação da versão antes de considerar migração ou compatibilidade.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="conexão"></a>

## Consultar um índice de busca

Exemplo conceitual considerando searchd local, endpoint SQL configurado na porta 9306 e um índice fictício documentos previamente criado e populado. Confirme porta e configuração; a porta não é universal.

~~~sh
mysql --protocol=TCP -h 127.0.0.1 -P 9306
~~~

Na sessão, use a sintaxe SphinxQL suportada pela versão:

~~~sql
SHOW TABLES;
DESCRIBE documentos;
SELECT id FROM documentos WHERE MATCH('tecnologia') LIMIT 0, 10;
SHOW META;
SELECT id FROM documentos WHERE MATCH('tecnologia') LIMIT 10, 10;
SHOW META;
~~~

MATCH recebe a expressão de pesquisa; LIMIT offset, quantidade seleciona uma página, não o total. SHOW META deve ser consultado imediatamente após a busca, na mesma conexão, para examinar métricas e informações de correspondência. A interpretação de total_found e limites de busca depende da versão e dos parâmetros; não use COUNT(*) com LIMIT como forma de paginar resultados individuais. Defina ordenação com critério de desempate quando precisar de paginação consistente. Não exponha o serviço diretamente à internet.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="administração"></a>

## Indexação e administração

Os componentes tradicionais são indexer (constrói índices do tipo plain/disco) e searchd (atende consultas). A versão e o tipo de índice determinam as operações disponíveis. Para uma instalação sob sua responsabilidade, consulte os comandos locais antes de qualquer alteração:

~~~sh
indexer --help
searchd --help
~~~

Use o gerenciador de serviços ou o procedimento do container para iniciar/parar o daemon. A configuração define fontes de dados, índices, caminhos, escuta e logs. Planeje reconstrução/rotação dos índices plain, espaço em disco e a disponibilidade da pesquisa. Em versões que suportam indexer --rotate, consulte o manual da instalação para reconstruir sem interromper as consultas. Índices de tempo real têm outro fluxo de atualização.

A anotação original utilizava Sphinx 3.3.1. Não replique a instalação manual desse binário antigo, não limpe searchd.log/query.log com truncamento e não encerre processos indiscriminadamente com pkill. Prefira distribuição, versão e configuração verificadas; preserve logs e use rotação apropriada. Não publique configurações de origem com credenciais nem dados indexados privados.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="mysql"></a>

## SphinxQL x MySQL FULLTEXT

No MySQL, a pesquisa textual utiliza um índice FULLTEXT e MATCH(colunas) AGAINST(expressão IN BOOLEAN MODE). No Sphinx, a pesquisa é feita no índice do mecanismo com MATCH(expressão). Um cliente MySQL conectado a searchd não transforma as duas linguagens em equivalentes. O hint MAX_EXECUTION_TIME do MySQL não deve ser transferido para SphinxQL presumindo suporte. Veja [MySQL — FULLTEXT](mysql-queries.md#fulltext). Compare qualidade de busca, latência, consistência, custo operacional e recursos da versão escolhida.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Sphinx — documentação](https://sphinxsearch.com/docs/)
- [SphinxQL — SHOW META](https://sphinxsearch.com/docs/latest/sphinxql-show-meta.html)
- [Manticore Search — manual](https://manual.manticoresearch.com/)
- [MySQL — busca textual booleana](https://dev.mysql.com/doc/refman/8.4/en/fulltext-boolean.html)
- [Linux — serviços e logs](linux/services-and-logs.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

