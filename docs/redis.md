# Redis - Conceitos e comandos

[Base de Conhecimento](../README.md) › Bancos de Dados

<a id="sumário"></a>

## Sumário

- [Conceitos e ambiente de testes](#conceitos)
- [Strings, chaves e consulta](#strings)
- [Hashes e expiração](#hashes)
- [Contadores](#contadores)
- [Bitmaps](#bits)
- [Listas e filas](#listas)
- [Sets - conjuntos](#sets)
- [Sorted sets - rankings](#ranking)
- [Referências](#referências)

<a id="conceitos"></a>

## Conceitos e ambiente de testes

Redis armazena dados em memória e oferece diferentes estruturas, expiração e opções de persistência. Pode ser usado para cache, contadores, sessões, filas simples e rankings. Persistência RDB/AOF, política de memória e replicação dependem dos requisitos; não presuma que todos os dados sobrevivem à reinicialização.

Use uma versão suportada, obtida de fonte oficial. Exemplo de laboratório local descartável com Docker (imagem de exemplo; selecione uma versão suportada e fixe o digest em ambientes reproduzíveis):

~~~sh
docker run --rm -d --name redis-lab -p 127.0.0.1:6379:6379 redis:8
docker exec -it redis-lab redis-cli
# Ao terminar, fora do redis-cli:
docker stop redis-lab
~~~

Não use esse laboratório como configuração de produção. Não exponha 6379 à internet. Em produção, controle rede, autenticação ACL com privilégios mínimos, TLS quando necessário, persistência, limites de memória e backups. Não passe senhas por argumentos nem as versione. A antiga instalação manual do Redis 3.2.3 e script SysV não são referência para novas instalações.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="strings"></a>

## Strings, chaves e consulta

~~~redis
SET cliente:1:nome "Ana"
GET cliente:1:nome
MSET cliente:2:nome "Bruno" cliente:3:nome "Carla"
TYPE cliente:1:nome
SCAN 0 MATCH cliente:* COUNT 100
DEL cliente:3:nome
~~~
Use o cursor retornado por SCAN até voltar a 0; COUNT é uma sugestão e os resultados podem incluir duplicatas. Evite KEYS * em bases grandes, pois pode bloquear o servidor. DEL remove as chaves indicadas. Prefira nomes consistentes como entidade:id:campo.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="hashes"></a>

## Hashes e expiração

~~~redis
HSET cliente:1 nome Ana cidade Santos
HGET cliente:1 nome
HGETALL cliente:1
HDEL cliente:1 cidade
HINCRBY jogador:1 pontos 1
HINCRBYFLOAT jogador:1 bonus 1.5
HSET sessao:teste usuario 1 perfil leitor
EXPIRE sessao:teste 1800
TTL sessao:teste
~~~
HSET com vários pares substitui HMSET em versões modernas. EXPIRE define a validade da chave em segundos; TTL retorna -1 para chave sem expiração e -2 quando a chave não existe. Use identificadores fictícios em testes, não dados pessoais reais.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="contadores"></a>

## Contadores

~~~redis
INCR pagina:contato:visitas
DECR pagina:contato:visitas
INCRBY compras:total 15
DECRBY compras:total 15
INCRBYFLOAT compras:valor 15.9
INCRBYFLOAT compras:valor -15.9
~~~
INCR e DECR operam sobre inteiros representados por strings; a chave ausente começa em zero. Para valores monetários exatos, prefira inteiros em centavos em vez de ponto flutuante.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="bits"></a>

## Bitmaps

~~~redis
SETBIT acesso:dia1 15 1
SETBIT acesso:dia1 30 1
SETBIT acesso:dia2 15 1
GETBIT acesso:dia1 15
BITCOUNT acesso:dia1
BITOP AND acesso:ambos acesso:dia1 acesso:dia2
BITOP OR acesso:algum acesso:dia1 acesso:dia2
BITCOUNT acesso:ambos
~~~
Bitmaps são operações sobre strings. O deslocamento do bit pode representar um identificador numérico; offsets muito grandes podem consumir memória. BITOP escreve na chave de destino.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="listas"></a>

## Listas e filas

~~~redis
LPUSH noticias "Notícia A" "Notícia B"
LINDEX noticias 0
LRANGE noticias 0 -1
LLEN noticias
LTRIM noticias 0 9
RPUSH fila:teste tarefa-1 tarefa-2
LPOP fila:teste
RPOP fila:teste
BLPOP fila:teste 30
~~~
LPUSH/RPUSH inserem à esquerda/direita; LPOP/RPOP retiram da esquerda/direita. RPUSH + LPOP implementa uma fila FIFO simples. BLPOP/BRPOP aguardam um elemento; timeout 0 aguarda indefinidamente. Os índices de LRANGE são inclusivos. Listas simples não garantem reentrega após falha do consumidor; para processamento confiável, avalie Streams e grupos de consumidores.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="sets"></a>

## Sets - conjuntos

~~~redis
SADD grupo:a ana bruno carla
SADD grupo:b bruno diego
SCARD grupo:a
SMEMBERS grupo:a
SISMEMBER grupo:a ana
SINTER grupo:a grupo:b
SDIFF grupo:a grupo:b
SUNION grupo:a grupo:b
SREM grupo:a carla
~~~
Os membros são únicos e não possuem ordem garantida. SINTER retorna a interseção, SDIFF os elementos do primeiro conjunto ausentes nos demais e SUNION a união. Para conjuntos grandes, prefira SSCAN a SMEMBERS completo.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="ranking"></a>

## Sorted sets - rankings

~~~redis
ZADD ranking 100 ana 200 bruno 150 carla
ZCARD ranking
ZRANGE ranking 0 -1 WITHSCORES
ZRANGE ranking 0 2 REV WITHSCORES
ZRANGE ranking -3 -1
ZSCORE ranking ana
ZRANK ranking ana
ZREVRANK ranking ana
ZINCRBY ranking 120 ana
~~~
Membros únicos são ordenados por score. Índices e ranks começam em zero; -1 é o último elemento. REV é suportado por ZRANGE desde Redis 6.2; ZREVRANGE é a forma antiga. ZRANGE ranking -3 -1 seleciona até os três últimos por ordem crescente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Redis - comandos](https://redis.io/docs/latest/commands/)
- [Redis - segurança](https://redis.io/docs/latest/operate/oss_and_stack/management/security/)
- [Redis - tipos de dados](https://redis.io/docs/latest/develop/data-types/)
- [Redis - persistência](https://redis.io/docs/latest/operate/oss_and_stack/management/persistence/)
- [Docker](docker.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
