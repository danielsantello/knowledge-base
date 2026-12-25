# Docker Compose

[Base de Conhecimento](../README.md) › Docker Compose

Para entender o funcionamento das imagens, containers e recursos do Docker, consulte [Docker - Conceitos e arquitetura](docker-concepts.md).

<a id="sumário"></a>

## Sumário

- [Validando a configuração](#validando-a-configuração)
- [Subindo Containers](#subindo-containers)
- [Parando Containers](#parando-containers)
- [Exibindo Containers](#exibindo-containers)
- [Exibindo Logs](#exibindo-logs)
- [Exemplos práticos de Compose](docker-compose-examples.md)
- [Resumo dos principais comandos](#resumo-dos-principais-comandos)

> [!TIP]
> por padrão, utilize `compose.yaml` (os nomes `docker-compose.yaml` e `docker-compose.yml` também são aceitos) na pasta principal do projeto.

## Validando a configuração

```sh
clear
docker compose config --quiet
docker compose -f compose.yaml -f compose.dev.yaml config --quiet
```

Use os mesmos arquivos, ordem e ambiente da operação pretendida. O comando valida a configuração Compose resolvida sem imprimi-la e sem criar ou reiniciar containers. Em caso de sucesso, geralmente não há saída e o código de saída é zero. Não garante que os serviços iniciem ou fiquem saudáveis. A saída sem --quiet pode conter valores sensíveis.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

## Subindo Containers
```sh
docker compose up
docker compose up -d
docker compose up --build
docker compose up -d --build
docker compose -f <nome-do-arquivo> up
```

> [!NOTE]
> - o comando `docker compose up` lê o arquivo Compose e cria/inicia os containers definidos nele.
> - o parâmetro `-d` executa os containers em segundo plano (detached mode).
> - o parâmetro `--build` solicita a construção das imagens dos serviços com `build` (o cache continua disponível) antes da inicialização dos containers.
> - o parâmetro `-f` permite utilizar um arquivo diferente de `docker-compose.yaml`.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

## Parando Containers
```sh
docker compose down
docker compose down -v
docker compose down --rmi all
docker compose down -v --rmi all
```

> [!NOTE]
> - o comando `docker compose down` remove os containers e redes criados pelo compose.
> - o parâmetro `-v` também remove os volumes declarados no `docker-compose.yaml`.
> - o parâmetro `--rmi all` remove as imagens utilizadas pelos serviços definidos no compose.
> - o parâmetro `-v --rmi all` remove containers, redes, volumes e imagens.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

## Exibindo Containers
```sh
docker compose ps
docker compose ps -a
```

> [!NOTE]
> - o comando `docker compose ps` exibe apenas os containers em execução.
> - o parâmetro `-a` exibe também os containers parados.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

## Exibindo Logs
```sh
docker compose logs
docker compose logs -f
docker compose logs <nome-do-serviço>
docker compose logs -f <nome-do-serviço>
```

> [!NOTE]
> - o comando `docker compose logs` exibe os logs de todos os serviços definidos no `docker-compose.yaml`.
> - o parâmetro -f (follow) mantém a exibição aberta, mostrando novas mensagens conforme elas são geradas.
> - o parâmetro <nome-do-servico> filtra os logs de um único serviço.
> - o parâmetro `<nome-do-serviço>` corresponde ao nome definido na seção `services` do arquivo `docker-compose.yaml`.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

## Resumo dos principais comandos
```sh
docker compose up
docker compose up -d --build
docker compose -f <nome-do-arquivo> up
docker compose ps
docker compose logs -f
docker compose down

# SOMENTE para ambientes descartáveis: remove volumes da stack e seus dados
docker compose down -v
docker compose up --build
```

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
