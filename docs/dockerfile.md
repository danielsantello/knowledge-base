# Dockerfile

[Base de Conhecimento](../README.md) › Dockerfile

Para entender o funcionamento das imagens, containers e recursos do Docker, consulte [Docker - Conceitos e arquitetura](docker-concepts.md).

<a id="sumário"></a>

## Sumário

- [Criando imagens](#criando-imagens)
- [Adicionando tags](#adicionando-tags)
- [Publicando imagens](#publicando-imagens)
  - [Autenticação com token de acesso](#autenticação-com-token-de-acesso)
- [Instruções](#instruções)
- [Exemplos](#exemplos)
	- [Hello World](#hello-world)
 	- [Argumentos](#argumentos)
 	- [Java](#java)
	- [Nginx com VIM](#nginx-com-vim)
	- [Nginx com Arquivos Locais](#nginx-com-arquivos-locais)
	- [Laravel](#laravel)
	- [Laravel utilizando Nginx como Proxy Reverso](#laravel-utilizando-nginx-como-proxy-reverso)
	- [Laravel com Nginx e PHP-FPM (multi-stage)](#laravel-com-nginx-e-php-fpm-multi-stage)
 	- [Node](#node)
- [Resumo dos principais comandos](#resumo-dos-principais-comandos)

## Criando imagens
> [!TIP]
> por padrão, cria-se um arquivo chamado `Dockerfile` na pasta principal do projeto.

**Sintaxe**

`docker build .`  
`docker build -t <namespace>/<nome-da-imagem>:<versão> .`  
`docker build -f <nome-do-arquivo-dockerfile> -t <namespace>/<nome-da-imagem>:<versão> .`  
`docker build --no-cache -f <nome-do-arquivo-dockerfile> -t <namespace>/<nome-da-imagem>:<versão> .`

> [!NOTE]
> - o parâmetro `--no-cache` força a execução de todas as instruções do Dockerfile novamente, ignorando o cache de camadas utilizado em builds anteriores. Para solicitar a consulta de versões mais recentes das imagens base, utilize `--pull`; essa opção é independente de `--no-cache`.

**Exemplos de uso:**
```sh
docker build -t danielsantello1982/app:latest .
```

```sh
docker build -f Dockerfile.prod -t danielsantello1982/app:latest .
```

> [!NOTE]
> - o parâmetro `-f` deve ser usado quando o nome do dockerfile não segue o padrão.  
> - o ponto (`.`) representa o contexto de build, indicando que os arquivos necessários para a construção da imagem estão no diretório atual.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

## Adicionando tags
**Sintaxe**

`docker tag <imagem-origem>:<tag> <imagem-destino>:<tag>`

**Exemplos de uso:**
```sh
docker tag danielsantello1982/app:latest danielsantello1982/app:1.0
```

> **Observação:** o comando não cria uma nova imagem. Ele apenas adiciona um novo nome apontando para a mesma imagem.

**Exemplo:**

```text
danielsantello1982/app:latest
        ↓
      IMAGE ID
      abc123
```

Após executar:

```sh
docker tag danielsantello1982/app:latest danielsantello1982/app:1.0
```

teremos:

```text
danielsantello1982/app:latest
                 ↓
               abc123

danielsantello1982/app:1.0
                 ↓
               abc123
```

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>


## Publicando imagens
```sh
docker push danielsantello1982/app:latest
```

> **Observação:** antes de publicar uma imagem, é necessário estar autenticado no Docker Hub:
>
> ```sh
> docker login
> ```

### Autenticação com token de acesso

No Docker Hub, crie um token pessoal com as permissões mínimas necessárias. No Bash, informe-o interativamente sem gravá-lo no histórico:

```sh
read -r -p "Usuário Docker Hub: " DOCKERHUB_USER
read -rs -p "Token Docker Hub: " DOCKERHUB_TOKEN
printf '\n'
printf '%s\n' "$DOCKERHUB_TOKEN" | docker login -u "$DOCKERHUB_USER" --password-stdin
unset DOCKERHUB_TOKEN
```

Depois de autenticar, use o namespace correto:

```sh
docker tag exemplo1:latest "${DOCKERHUB_USER}/exemplo1:1.0"
docker push "${DOCKERHUB_USER}/exemplo1:1.0"
```

Confirme a visibilidade do repositório antes de publicar. Configure um gerenciador de credenciais e nunca coloque tokens em comandos literais, Dockerfiles ou arquivos versionados. Em CI, use o armazenamento de segredos da plataforma. Consulte [docker login](https://docs.docker.com/reference/cli/docker/login/).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

## Instruções
- `FROM` → define a imagem base utilizada na construção da nova imagem
- `RUN` → executa comandos durante o processo de build
- `WORKDIR` → define o diretório de trabalho da imagem
- `COPY` → copia arquivos da máquina local (contexto de build) para dentro da imagem
- `CMD` → define o comando executado quando o container for iniciado
- `ENTRYPOINT` → define o comando principal executado ao iniciar o container
- `ARG` → define variáveis disponíveis apenas durante o build
- `ENV` → define variáveis de ambiente disponíveis durante o build e execução do container

| Instrução  | Quando executa  |
| ---------- | --------------- |
| ARG        | Build           |
| RUN        | Build           |
| ENV        | Build e Runtime |
| CMD        | Runtime         |
| ENTRYPOINT | Runtime         |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

## Exemplos
### Hello World
```dockerfile
FROM ubuntu:latest

CMD [ "echo", "Hello World" ]
```

```sh
docker build -t danielsantello1982/hello-world:latest .
docker run --rm danielsantello1982/hello-world:latest
```

### Argumentos
```dockerfile
FROM alpine:3.19

ARG APP_VERSION=1.0
ARG APP_NAME=MinhaApp

ENV APP_VERSION=${APP_VERSION}
ENV APP_NAME=${APP_NAME}

RUN echo "=== BUILD ===" && \
    echo "Aplicação: ${APP_NAME}" && \
    echo "Versão: ${APP_VERSION}"

CMD ["sh", "-c", "echo \"=== RUNTIME === Aplicação: ${APP_NAME} | Versão: ${APP_VERSION}\""]
```

Build:
```sh
docker build --build-arg APP_NAME=DALQ --build-arg APP_VERSION=2.5 -t danielsantello1982/args:latest .
```

Resultado:
```sh
...
=> [2/2] RUN echo "=== BUILD ===" &&     echo "Aplicação: DALQ" &&     echo "Versão: 2.5"
...
```

Execução:
```sh
docker run --rm danielsantello1982/args:latest
```

Resultado:
```sh
=== RUNTIME === Aplicação: DALQ | Versão: 2.5
```

> [!IMPORTANT]
> ```sh
> CMD echo "Olá"
> ```
> Executa através de `/bin/sh -c`.
> 
> ```sh
> CMD ["echo", "Olá"]
> ```
> Executa diretamente o comando, sem shell intermediário. É o formato recomendado.
> 
> ```sh
> CMD ["sh", "-c", "echo $APP_NAME"]
> ```
> Necessário quando se deseja utilizar recursos do shell, como variáveis de ambiente, pipes (`|`), redirecionamentos (`>`) ou operadores (`&&`).


### Java
```dockerfile
FROM alpine:3.19

RUN apk add openjdk21-jre

CMD [ "java", "-version" ]
```

```sh
docker build -t danielsantello1982/java:latest .
docker run --rm danielsantello1982/java:latest
```

> **Resultado:**  
> - criará uma imagem baseada no `Alpine Linux 3.19`  
> - instalará o `Java Runtime Environment (JRE)` versão 21 durante o processo de build  
> - executará o comando `java -version` ao iniciar o container  
> - exibirá na tela a versão do Java instalada na imagem

### Nginx com VIM
```dockerfile
FROM nginx:latest

RUN apt-get update && \
    apt-get install -y vim
```

```sh
docker build -t danielsantello1982/nginx-vim:latest .
docker run --rm -d -p 8080:80 --name nginx danielsantello1982/nginx-vim:latest
```

### Nginx com Arquivos Locais
```dockerfile
FROM nginx:latest

WORKDIR /app

RUN apt-get update && \
    apt-get install -y vim

COPY html /usr/share/nginx/html
```

```sh
docker build -t danielsantello1982/nginx-arquivos-locais:latest .
docker run --rm -d -p 8080:80 --name nginx danielsantello1982/nginx-arquivos-locais:latest
```

> **Resultado:**  
> - criará uma imagem baseada no NGINX  
> - definirá `/app` como diretório de trabalho (criando-o caso não exista)  
> - instalará o programa vim  
> - copiará o conteúdo da pasta `html` da máquina local para `/usr/share/nginx/html`

### Laravel
```dockerfile
FROM php:8.4-cli

WORKDIR /var/www

RUN apt-get update && \
    apt-get install -y libzip-dev unzip git && \
    docker-php-ext-install zip

RUN php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');" && \
    php composer-setup.php --install-dir=/usr/local/bin --filename=composer && \
    php -r "unlink('composer-setup.php');"

RUN composer create-project --prefer-dist laravel/laravel laravel

WORKDIR /var/www/laravel

ENTRYPOINT [ "php", "artisan", "serve" ]

CMD [ "--host=0.0.0.0" ]
```

```sh
docker build -t danielsantello1982/laravel:latest .
docker run --rm -d --name laravel -p 8000:8000 danielsantello1982/laravel:latest
```

**Exemplo alterando a porta padrão:**
```sh
docker run --rm -d --name laravel -p 8001:8001 danielsantello1982/laravel:latest --host=0.0.0.0 --port=8001
```

> **Observações:**  
> O comando definido em `ENTRYPOINT` será sempre executado.  
> Os parâmetros definidos em `CMD` podem ser substituídos ao executar o container.  
> Os parâmetros informados após o nome da imagem substituem os valores definidos em `CMD`.

> **Resultado:**  
> - criará uma imagem baseada em PHP  
> - instalará a extensão ZIP  
> - instalará o Composer  
> - criará um projeto Laravel  
> - iniciará o servidor embutido do Laravel  
> - permitirá alterar host e porta através dos parâmetros informados no `docker run`

### Laravel utilizando Nginx como Proxy Reverso
Fluxo do exemplo:
```text
Browser
↓
Nginx
↓
Container Laravel
↓
php artisan serve
↓
Laravel
```

Para esse exemplo, vamos criar dois arquivos Dockerfiles.

O primeiro arquivo chamado `Dockerfile.laravel`:
```dockerfile
FROM php:8.4-cli

WORKDIR /var/www

RUN apt-get update && \
    apt-get install -y libzip-dev unzip git && \
    docker-php-ext-install zip

RUN php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');" && \
    php composer-setup.php --install-dir=/usr/local/bin --filename=composer && \
    php -r "unlink('composer-setup.php');"

RUN composer create-project --prefer-dist laravel/laravel laravel

WORKDIR /var/www/laravel

ENTRYPOINT [ "php", "artisan", "serve" ]

CMD [ "--host=0.0.0.0" ]
```

O segundo arquivo chamado `Dockerfile.nginx`:

```dockerfile
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
```

Criar também `nginx.conf`:

```nginx
server {
    listen 80;
    location / {
        proxy_pass http://laravel:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

> [!NOTE]
> Este exemplo é didático: `php artisan serve` atende HTTP na porta 8000, não FastCGI na 9000. Em produção, configure um servidor adequado, como PHP-FPM com FastCGI, e faça o deploy dos arquivos da aplicação corretamente.

Criar a rede:

```sh
docker network create --driver bridge net01
```

Os containers precisam compartilhar a rede para que o nome `laravel` seja resolvido.

Fazer o build das duas imagens:
```sh
docker build -f Dockerfile.laravel -t danielsantello1982/laravel:latest .
docker build -f Dockerfile.nginx -t danielsantello1982/nginx:latest .
```

Rodar as duas imagens:
```sh
docker run --rm -d --network net01 --name laravel danielsantello1982/laravel:latest
docker run --rm -d --network net01 -p 127.0.0.1:8080:80 --name nginx danielsantello1982/nginx:latest
```

Depois, basta acessar: `http://localhost:8080`

O Nginx atuará como proxy reverso, encaminhando as requisições para o container Laravel.

> [!NOTE]
> Este exemplo tem finalidade didática e demonstra a comunicação entre containers utilizando Nginx como proxy reverso para uma aplicação Laravel executada através do comando php artisan serve. Em ambientes de produção é mais comum utilizar Nginx em conjunto com PHP-FPM.

### Laravel com Nginx e PHP-FPM (multi-stage)

Diferentemente do exemplo anterior, o Nginx encaminha requisições ao PHP-FPM por **FastCGI**, na porta 9000. O PHP-FPM não é um servidor HTTP.

```mermaid
flowchart LR
    B["Navegador"] -->|HTTP| N["Nginx"]
    N -->|FastCGI| P["PHP-FPM"]
    P --> L["Laravel"]
    N --> S["Arquivos estáticos em public/"]
```

O build multi-stage permite preparar a aplicação uma única vez e gerar duas imagens: uma com o código e as dependências PHP, outra com os arquivos públicos e a configuração Nginx. Isso evita usar um `index.php` vazio no Nginx e mantém caminhos coerentes nos dois containers.

#### Pré-requisitos

Utilize a raiz de um projeto Laravel existente, compatível com PHP 8.4, que contenha `composer.json`, `composer.lock`, `artisan`, `public/` e `storage/`. Caso esteja iniciando um projeto, crie-o previamente com o Composer. Ajuste as extensões PHP conforme as dependências reais; este exemplo inclui ZIP e PDO MySQL. Se o projeto usar Vite, gere os assets antes do build ou inclua um estágio Node para compilá-los.

Crie `.dockerignore`:

```text
.git
.env
.env.*
vendor
node_modules
storage/logs/*
```

Não inclua chaves, credenciais ou arquivos de ambiente reais na imagem. Acrescente também os arquivos específicos do projeto que contêm segredos.

#### Dockerfile multi-stage

```dockerfile
FROM php:8.4-fpm AS php-base

WORKDIR /var/www

RUN apt-get update && \
    apt-get install -y --no-install-recommends libzip-dev unzip git && \
    docker-php-ext-install zip pdo_mysql && \
    rm -rf /var/lib/apt/lists/*

FROM php-base AS builder

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
COPY . .
RUN composer install --no-dev --no-interaction --prefer-dist --optimize-autoloader

FROM php-base AS laravel

COPY --from=builder /var/www /var/www
RUN chown -R www-data:www-data storage bootstrap/cache
EXPOSE 9000
CMD ["php-fpm"]

FROM nginx:alpine AS nginx

COPY --from=builder /var/www/public /var/www/public
COPY nginx.conf /etc/nginx/conf.d/default.conf
```

O estágio `builder` instala as dependências; os estágios `laravel` e `nginx` são selecionados separadamente com `target`. Ambos recebem arquivos do mesmo estágio de build. O PHP-FPM utiliza a mesma família de imagem e extensões usadas pelo Composer, evitando incompatibilidades entre o build e o runtime.

#### nginx.conf

```nginx
server {
    listen 80;
    root /var/www/public;
    index index.php;
    charset utf-8;

    add_header X-Content-Type-Options nosniff;
    add_header X-Frame-Options SAMEORIGIN;

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    location = /index.php {
        include fastcgi_params;
        fastcgi_param SCRIPT_FILENAME /var/www/public/index.php;
        fastcgi_pass laravel:9000;
    }

    location ~* \.php(?:/|$) {
        return 404;
    }

    location ~ /\.(?!well-known(?:/|$)) {
        deny all;
    }
}
```

- `root` aponta exclusivamente para `public/`.
- `try_files` entrega arquivos estáticos existentes e encaminha outras rotas ao front controller, preservando a query string.
- `SCRIPT_FILENAME` indica o caminho do script no container PHP-FPM (não apenas no Nginx).
- Apenas `index.php` pode ser executado via FastCGI; outros caminhos PHP são bloqueados.
- `laravel` é o nome do serviço Docker na rede.

#### compose.yaml

```yaml
services:
  laravel:
    build:
      context: .
      target: laravel
    env_file:
      - .env.runtime
  nginx:
    build:
      context: .
      target: nginx
    depends_on:
      - laravel
    ports:
      - "127.0.0.1:8080:80"
```

Crie `.env.runtime` local (não versione). Para um teste simples sem banco de dados:

```dotenv
APP_ENV=local
APP_DEBUG=false
APP_KEY=
APP_URL=http://127.0.0.1:8080
SESSION_DRIVER=file
CACHE_STORE=file
QUEUE_CONNECTION=sync
LOG_CHANNEL=stderr
```

```sh
docker compose config --quiet
docker compose build
docker compose run --rm --no-deps laravel php artisan key:generate --show
```

Copie a chave gerada para `APP_KEY` em `.env.runtime`, mantendo o valor privado e estável. Depois:

```sh
docker compose up -d
docker compose ps
docker compose logs laravel nginx
curl -i http://127.0.0.1:8080/up
```

A rota `/up` é o endpoint padrão de saúde em versões recentes do Laravel, quando habilitado no projeto. Para outros projetos, teste uma rota existente.

A porta 9000 não precisa ser publicada no host. O exemplo utiliza a rede padrão do Compose e publica somente o Nginx no loopback. `depends_on` define ordem de inicialização, mas não garante prontidão.

> [!NOTE]
> Este é um modelo didático de deploy, não uma stack produtiva pronta. Em produção, selecione versões/digests, configure segredos, HTTPS, banco de dados e migrações, healthchecks e armazenamento persistente para uploads ou outros dados que devam sobreviver à recriação; configure também como servir esses arquivos pelo Nginx. Se houver alterações de dependências ou assets, reconstrua ambas as imagens. Os comandos não foram executados como parte desta documentação.

Referências:

- [Docker - Multi-stage builds](https://docs.docker.com/build/building/multi-stage/)
- [Laravel - Deployment](https://laravel.com/docs/12.x/deployment)
- [Nginx - FastCGI module](https://nginx.org/en/docs/http/ngx_http_fastcgi_module.html)
- [Docker Compose - Exemplos práticos](docker-compose-examples.md)

### Node
#### Passo 1 - Criar o projeto

Em uma pasta vazia, execute o Node.js 22 em um container temporário para inicializar a aplicação:

```sh
docker run --rm -it --user "$(id -u):$(id -g)" \
  --env HOME=/tmp \
  --mount type=bind,source="$(pwd)",target=/usr/src/app \
  -w /usr/src/app node:22 bash
```

O bind mount mantém os arquivos criados no diretório local. Em Linux/WSL, `--user` evita criar arquivos do projeto pertencentes ao root.

Dentro do container:

```sh
npm init -y
npm install --save-exact express@5.2.1
exit
```

A versão acima corresponde à dependência usada no exemplo; em projetos novos, selecione uma versão mantida. Isso cria `package.json`, `package-lock.json` e `node_modules/`. Versione os dois arquivos JSON junto ao código em um projeto real; a pasta `node_modules` é gerada e não deve ser versionada.

Crie `index.js`:

```javascript
const express = require('express')
const app = express()
const port = 3000

app.get('/', (req, res) => {
    res.send('<h1>Rodando pelo Node</h1>')
})

app.listen(port, '0.0.0.0', () => {
    console.log('Rodando na porta ' + port)
})
```

#### Passo 2 - Criar a imagem

Crie um arquivo `.dockerignore`:

```text
node_modules
.git
.env
.env.*
npm-debug.log*
```

Acrescente outros arquivos locais que contenham segredos ou não façam parte da aplicação.

Crie o Dockerfile:

```dockerfile
FROM node:22

WORKDIR /usr/src/app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY --chown=node:node . .

ENV NODE_ENV=production
USER node

EXPOSE 3000

CMD ["node", "index.js"]
```

- `npm ci` instala as dependências conforme o lockfile, dentro do ambiente Linux da imagem. Exige que `package.json` e `package-lock.json` sejam consistentes.
- `--omit=dev` evita instalar dependências de desenvolvimento no runtime.
- Copiar os manifests antes do código permite reaproveitar o cache da instalação quando apenas o código muda.
- `.dockerignore` impede que `node_modules` local sobrescreva as dependências instaladas no container. Não dependa de módulos compilados na máquina host.
- `USER node` utiliza um usuário sem privilégios de root, disponível na imagem oficial.
- `EXPOSE 3000` documenta a porta interna, sem publicá-la no host.

Fazer o build e executar:

```sh
docker build -t exemplo-node:local .
docker run --rm -p 127.0.0.1:3000:3000 --name exemplo-node exemplo-node:local
```

Em outro terminal:

```sh
curl http://127.0.0.1:3000/
```

Resultado esperado:

```html
<h1>Rodando pelo Node</h1>
```

O mapeamento publica apenas no loopback. A aplicação escuta em `0.0.0.0` dentro do container para permitir a conexão. O exemplo é didático; para uma aplicação real, utilize versões controladas e monitore vulnerabilidades.

Referências: [npm ci](https://docs.npmjs.com/cli/npm-ci/) e [Docker - Node.js](https://docs.docker.com/guides/nodejs/).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

## Resumo dos principais comandos
```sh
docker build -t danielsantello1982/minhaimagem:latest .
docker build -t danielsantello1982/minhaimagem:latest . -f DockerfileName
docker push danielsantello1982/minhaimagem:latest
docker pull danielsantello1982/minhaimagem:latest
```

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
