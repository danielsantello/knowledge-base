# ngrok - Teste local de webhooks

[Base de Conhecimento](../README.md) › Desenvolvimento

<a id="sumário"></a>

## Sumário

- [Quando utilizar](#fluxo)
- [Abrir e encerrar um túnel](#uso)
- [Cuidados com exposição](#segurança)
- [Referências](#referências)

<a id="fluxo"></a>

## Quando utilizar

Um webhook é uma chamada HTTP enviada por outro sistema quando ocorre um evento. Um túnel ngrok encaminha o tráfego de um endereço HTTPS público para um serviço local, permitindo testes de integrações sem publicar a aplicação inteira em produção.

~~~text
Provedor de webhook → endpoint HTTPS do ngrok → aplicação local → handler de teste
~~~

Use apenas ambientes de desenvolvimento com dados fictícios ou de sandbox.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="uso"></a>

## Abrir e encerrar um túnel

Instale o agente oficial e configure a autenticação conforme [documentação do ngrok](https://ngrok.com/docs/getting-started/). Proteja o token de autenticação e não o versione.

Se o servidor local estiver na porta 8080:

~~~sh
ngrok http 8080
~~~

Copie a URL HTTPS de encaminhamento mostrada pelo agente e acrescente o caminho do handler, por exemplo /webhooks/eventos. Cadastre a URL no sandbox do provedor. Se o servidor estiver em WSL ou Docker, confirme que o agente consegue acessar a porta correta. Ctrl+C encerra a execução interativa. Confira se o endpoint foi desativado e remova a configuração de teste no provedor. Não presuma que o endereço será o mesmo em toda execução.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="segurança"></a>

## Cuidados com exposição

O túnel pode tornar qualquer rota daquela porta acessível publicamente. Restrinja o serviço exposto; nunca publique painéis administrativos, bancos de dados, debug ou segredos. Utilize autenticação ou políticas de acesso compatíveis com o webhook, valide a assinatura conforme o provedor, trate duplicatas com idempotência e evite registrar payloads sensíveis. HTTPS por si só não comprova a origem do evento.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [ngrok - Test Webhooks Locally](https://ngrok.com/docs/share-localhost/webhooks)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
