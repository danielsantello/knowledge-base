# REST — Representational State Transfer

<a href="/README.md">Base de Conhecimento</a> › Arquitetura › REST

<a id="sumário"></a>

## Sumário

- [Introdução](#introdução)
- [Restrições arquiteturais](#restrições)
- [Modelo de maturidade de Richardson](#maturidade)
- [Formatos de hipermídia](#formatos)
- [Descoberta dos métodos HTTP](#métodos)
- [Negociação de conteúdo](#negociação)
- [Referências](#referências)

<a id="introdução"></a>

## Introdução

REST significa **Representational State Transfer** (Transferência de Estado Representacional). Foi apresentado por Roy Fielding em sua tese de doutorado, em 2000, como um estilo arquitetural para sistemas distribuídos, especialmente a Web.

REST não é um protocolo, uma biblioteca ou um formato de dados. HTTP é o protocolo mais utilizado para implementar APIs inspiradas nesse estilo, mas utilizar HTTP e JSON não torna uma API automaticamente RESTful.

Um **recurso** é uma entidade identificável, como um produto, cliente ou pedido. Uma **representação** descreve seu estado em determinado formato, como JSON, XML ou HTML. O cliente interage com o recurso por meio dessas representações.

A proposta favorece simplicidade das interações, evolução independente dos componentes e escalabilidade, respeitando as restrições arquiteturais.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="restrições"></a>

## Restrições arquiteturais

| Restrição | Significado |
| --- | --- |
| Client-server | Separar as responsabilidades do cliente e do servidor. |
| Stateless | Cada requisição contém o contexto necessário para ser processada, sem depender de uma sessão de interação armazenada no servidor. |
| Cache | As respostas indicam se podem ser reutilizadas em cache, conforme as regras aplicáveis. |
| Interface uniforme | Interagir com recursos identificáveis mediante representações, mensagens autodescritivas e hipermídia. |
| Sistema em camadas | Permitir intermediários, como proxies e gateways, sem exigir que o cliente conheça toda a topologia. |
| Code on demand (opcional) | Permitir que o servidor forneça código executável pelo cliente, como scripts. |

**Stateless não significa ausência de estado no banco de dados.** O servidor continua armazenando produtos, pedidos, usuários e outros dados persistentes. A restrição diz respeito ao contexto da interação: uma chamada não deve depender de uma sessão conversacional mantida entre chamadas.

Autenticação continua possível; cada requisição protegida deve apresentar as credenciais ou informações necessárias para sua validação. Da mesma forma, nem toda resposta deve ser armazenada em cache: dados sensíveis ou respostas específicas de usuários podem exigir restrições próprias.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="maturidade"></a>

## Modelo de maturidade de Richardson

O Richardson Maturity Model, proposto por Leonard Richardson, oferece uma forma didática de avaliar a evolução de uma API HTTP em direção a uma interface orientada a recursos e hipermídia.

| Nível | Conceito | Exemplo |
| --- | --- | --- |
| 0 | HTTP como transporte para operações | `POST /api` com uma ação no corpo. |
| 1 | Recursos identificados por URIs | `POST /products/1` com uma ação no corpo. |
| 2 | Semântica HTTP | `GET /products/1`, `POST /products`. |
| 3 | Controles de hipermídia (HATEOAS) | A resposta informa os próximos relacionamentos e ações disponíveis. |

### Nível 0 — The Swamp of POX

Um endpoint recebe diferentes operações. O HTTP é utilizado sobretudo como canal de transporte; as operações são descritas no corpo da requisição. POX significa Plain Old XML, embora o mesmo estilo também possa usar JSON.

```http
POST /api
Content-Type: application/json

{"action": "getProduct", "id": 1}
```

### Nível 1 — Recursos

Diferentes recursos passam a ter URIs próprias. As operações ainda podem ser enviadas pelo corpo, sem explorar plenamente os métodos HTTP.

```http
POST /products/1
Content-Type: application/json

{"action": "get"}
```

### Nível 2 — Métodos e códigos HTTP

O método expressa a intenção da requisição; a URI identifica o recurso e o código de resposta informa o resultado.

| Método | URI | Operação de exemplo |
| --- | --- | --- |
| GET | /products/1 | Consultar o produto. |
| POST | /products | Criar um produto na coleção. |
| PUT | /products/1 | Criar ou substituir o estado do recurso indicado. |
| PATCH | /products/1 | Aplicar uma alteração parcial. |
| DELETE | /products/1 | Solicitar a remoção do recurso. |

Observe que POST também pode representar outras operações de processamento, não apenas inserção. PUT possui semântica idempotente; não é sinônimo de alteração parcial.

### Nível 3 — HATEOAS

**HATEOAS** significa Hypermedia as the Engine of Application State. A representação apresenta controles de hipermídia que permitem ao cliente descobrir caminhos e operações disponíveis conforme o estado atual do recurso.

Exemplo didático de uma conta:

```json
{
  "account": {
    "account_number": 12345,
    "balance": {
      "currency": "USD",
      "value": 100.00
    },
    "links": {
      "self": {"href": "/accounts/12345"},
      "deposit": {"href": "/accounts/12345/deposit", "method": "POST"},
      "withdraw": {"href": "/accounts/12345/withdraw", "method": "POST"},
      "transfer": {"href": "/accounts/12345/transfer", "method": "POST"},
      "close": {"href": "/accounts/12345/close", "method": "POST"}
    }
  }
}
```

O formato de links acima é ilustrativo, não um padrão de hipermídia. Um cliente precisa conhecer a semântica das relações e dos controles do formato adotado, mas não precisa construir antecipadamente todas as URLs. Os controles podem variar com o estado da conta e as permissões; a autorização deve continuar sendo verificada pelo servidor.

O nível 3 aproxima a API da interface uniforme descrita por Fielding, mas o modelo de Richardson não substitui a avaliação de todas as restrições de REST.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="formatos"></a>

## Formatos de hipermídia

Formatos de representação podem padronizar a maneira de expressar links, recursos relacionados e ações.

| Formato | Media type | Características |
| --- | --- | --- |
| HAL (Hypertext Application Language) | `application/hal+json` | Links em `_links` e representações relacionadas em `_embedded`. |
| Collection+JSON | `application/vnd.collection+json` | Coleções, itens, links e modelos para consulta e escrita. |
| Siren | `application/vnd.siren+json` | Entidades, propriedades, subentidades, links e ações explícitas, com métodos e campos. |

### Exemplo de HAL

```json
{
  "_links": {
    "self": {"href": "/users/1"}
  },
  "id": 1,
  "name": "Ana",
  "_embedded": {
    "family": [
      {
        "_links": {
          "self": {"href": "/users/2"}
        },
        "id": 2,
        "name": "Mariana"
      }
    ]
  }
}
```

O cabeçalho da resposta indica `Content-Type: application/hal+json`. O HAL disponibiliza links e representações incorporadas; não define, por si só, um mecanismo geral para descrever formulários e métodos de ações.

A especificação HAL é publicada como Internet-Draft, não como RFC final. REST não exige a adoção de um desses três formatos específicos.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="métodos"></a>

## Descoberta dos métodos HTTP

O método `OPTIONS` permite consultar as opções de comunicação do recurso, sem solicitar uma mudança de estado.

Exemplo HTTP simplificado:

```http
OPTIONS /api/products HTTP/1.1
Host: api.example.com
```

Resposta possível:

```http
HTTP/1.1 204 No Content
Allow: GET, HEAD, POST, OPTIONS
```

O cabeçalho `Allow` informa os métodos oferecidos para aquele recurso. Uma resposta `405 Method Not Allowed` também deve incluir `Allow`. Por exemplo, caso o cliente tente executar DELETE em uma coleção que não disponibiliza esse método.

OPTIONS também é utilizado no preflight de CORS, mas a descoberta por `Allow` não é a mesma coisa que a política CORS, que utiliza cabeçalhos próprios, como `Access-Control-Allow-Methods`.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="negociação"></a>

## Negociação de conteúdo

A negociação de conteúdo permite selecionar a representação mais adequada conforme as preferências do cliente e as capacidades do servidor. Dois cabeçalhos são especialmente importantes:

| Cabeçalho | Finalidade |
| --- | --- |
| Accept | Indica os tipos de representação desejados na resposta. |
| Content-Type | Identifica o formato do conteúdo efetivamente enviado na mensagem. |

### Accept — representação desejada

```http
GET /api/products/1 HTTP/1.1
Host: api.example.com
Accept: application/json
```

Resposta possível:

```http
HTTP/1.1 200 OK
Content-Type: application/json

{"id": 1, "name": "Produto 1"}
```

Se a API não puder produzir uma representação aceitável e optar por respeitar a preferência do cliente, poderá retornar:

```http
HTTP/1.1 406 Not Acceptable
```

O HTTP também permite ao servidor ignorar a preferência e retornar outra representação; a política deve estar clara no contrato da API.

### Content-Type — representação enviada

```http
POST /api/products HTTP/1.1
Host: api.example.com
Accept: application/json
Content-Type: application/json

{"name": "Produto 1"}
```

O cliente está enviando JSON e solicitando JSON como resposta. Se o formato enviado não for aceito pela API, a resposta poderá ser:

```http
HTTP/1.1 415 Unsupported Media Type
```

Exemplo: a API aceita apenas JSON, mas recebe `Content-Type: application/xml` com um documento XML.

Não confundir `415` com `400 Bad Request`: um corpo JSON malformado pode gerar 400 mesmo quando seu media type é suportado.

Quando a representação depende de `Accept`, o servidor pode enviar `Vary: Accept` para indicar essa variação aos caches.

Os exemplos HTTP deste documento são didáticos e omitem detalhes de enquadramento das mensagens, como Content-Length em mensagens com corpo.

### Teste com curl

```bash
curl -i -X OPTIONS https://api.example.com/api/products

curl -i -H 'Accept: application/json' https://api.example.com/api/products/1

curl -i -X POST https://api.example.com/api/products \
  -H 'Accept: application/json' \
  -H 'Content-Type: application/json' \
  -d '{"name": "Produto 1"}'
```

Substitua `api.example.com` pelo endereço de uma API de teste. Os exemplos não representam um serviço real.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Full Cycle — exemplo didático de ferramentas de API](https://github.com/codeedu/api-tools-skeleton)

- [Roy Fielding — tese de doutorado, capítulo 5: REST](https://www-dev.ics.uci.edu/~fielding/pubs/dissertation/rest_arch_style.htm).
- [Martin Fowler — Richardson Maturity Model](https://martinfowler.com/articles/richardsonMaturityModel.html).
- [RFC 9110 — HTTP Semantics](https://www.rfc-editor.org/rfc/rfc9110.html).
- [HAL — Internet-Draft](https://datatracker.ietf.org/doc/html/draft-kelly-json-hal).
- [Collection+JSON — especificação](https://github.com/collection-json/spec).
- [Siren — especificação](https://github.com/kevinswiber/siren).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
