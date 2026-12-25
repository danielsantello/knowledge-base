# Docker Compose - Exemplos práticos

[Base de Conhecimento](../README.md) › [Docker Compose](docker-compose.md)

<a id="sumário"></a>
## Sumário

- [Laravel e Nginx - imagens disponíveis](#imagens)
- [Laravel e Nginx - construção local](#build)
- [Node.js e MySQL - healthcheck](#node-mysql)
- [WordPress e MySQL - volumes](#wordpress)
- [Referências e materiais de estudo](#referencias)

<a id="imagens"></a>
## Laravel e Nginx - imagens disponíveis

O Compose atual dispensa a propriedade `version`. Os serviços se comunicam pelo nome na rede do projeto. Neste exemplo, as imagens precisam existir localmente ou em um registry acessível e ser compatíveis entre si. O Nginx deve estar configurado para encaminhar HTTP para `http://laravel:8000` se o backend executar `php artisan serve`; para PHP-FPM, utilize FastCGI e o layout de arquivos apropriado.

```yaml
services:
  laravel:
    image: ${LARAVEL_IMAGE:?Informe a imagem Laravel}
    networks: [app-network]
  nginx:
    image: ${NGINX_IMAGE:?Informe a imagem Nginx}
    networks: [app-network]
    ports:
      - "127.0.0.1:8080:80"

networks:
  app-network:
    driver: bridge
```

Informe os nomes reais das imagens em um arquivo `.env` local ou no ambiente. Consulte o [exemplo de Dockerfile para Laravel e Nginx](dockerfile.md#laravel-utilizando-nginx-como-proxy-reverso).

```sh
docker compose config --quiet
docker compose up -d
docker compose ps
```

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="build"></a>
## Laravel e Nginx - construção local

Quando os Dockerfiles estão no projeto, declare `build` para construir a imagem a partir do respectivo contexto:

```yaml
services:
  laravel:
    build:
      context: ./laravel
      dockerfile: Dockerfile.prod
    image: exemplo-laravel:local
  nginx:
    build:
      context: ./nginx
      dockerfile: Dockerfile.prod
    image: exemplo-nginx:local
    ports:
      - "127.0.0.1:8080:80"
```

Utilize nomes adequados aos arquivos existentes. O Compose cria uma rede padrão, na qual os serviços se encontram pelo nome. Não é necessário atribuir `container_name` para isso.

```sh
docker compose config --quiet
docker compose up -d --build
```

O mesmo arquivo pode ser utilizado para desenvolver localmente, mas não incorpora por si só os requisitos de uma implantação produtiva.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="node-mysql"></a>
## Node.js e MySQL - healthcheck

O exemplo pressupõe um diretório `node` contendo um Dockerfile de aplicação Node.js mantido, configurado para iniciar um servidor em `0.0.0.0:3000` e utilizar as variáveis indicadas. Utilize `.env` local, fora do Git, para preencher `MYSQL_ROOT_PASSWORD` e `MYSQL_PASSWORD` com valores diferentes e fortes.

```yaml
services:
  app:
    build:
      context: ./node
    ports:
      - "127.0.0.1:3000:3000"
    environment:
      DB_HOST: db
      DB_PORT: "3306"
      DB_NAME: appdb
      DB_USER: app
      DB_PASSWORD: ${MYSQL_PASSWORD:?Informe MYSQL_PASSWORD}
    depends_on:
      db:
        condition: service_healthy
  db:
    image: mysql:8.4
    environment:
      MYSQL_DATABASE: appdb
      MYSQL_USER: app
      MYSQL_PASSWORD: ${MYSQL_PASSWORD:?Informe MYSQL_PASSWORD}
      MYSQL_ROOT_PASSWORD: ${MYSQL_ROOT_PASSWORD:?Informe MYSQL_ROOT_PASSWORD}
    volumes:
      - mysql_data:/var/lib/mysql
    healthcheck:
      test: ["CMD", "mysqladmin", "ping", "-h", "127.0.0.1", "--silent"]
      interval: 5s
      timeout: 5s
      retries: 20
      start_period: 30s

volumes:
  mysql_data:
```

`depends_on` com `service_healthy` espera o healthcheck; o teste verifica se o servidor responde via TCP, não se o usuário da aplicação consegue autenticar (o ping pode retornar sucesso mesmo com acesso negado). A aplicação deve verificar sua própria conexão ao banco. O aplicativo deve tratar falhas e reconexões mesmo após a inicialização.

Não é necessário publicar a porta do banco no host para comunicação entre serviços. O volume mantém os dados ao recriar o container. Em desenvolvimento, um bind mount como `./node:/usr/src/app` pode facilitar edição, mas também ocultar dependências copiadas durante o build; configure-o de acordo com o projeto.

Os exemplos antigos usavam mysql:5.7 e scripts de espera como dockerize; MySQL 8.4 e healthchecks nativos são uma alternativa para novos projetos. Não mude a versão de um banco existente sem plano de migração e backup.

[Ordem de inicialização no Compose](https://docs.docker.com/compose/how-tos/startup-order/).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="wordpress"></a>
## WordPress e MySQL - volumes

Exemplo local com armazenamento persistente e variáveis de ambiente. Use credenciais distintas para root e WordPress, mantendo o arquivo `.env` fora do Git.

```yaml
services:
  mysql:
    image: mysql:8.4
    environment:
      MYSQL_ROOT_PASSWORD: ${MYSQL_ROOT_PASSWORD:?Informe MYSQL_ROOT_PASSWORD}
      MYSQL_DATABASE: wordpress
      MYSQL_USER: wordpress
      MYSQL_PASSWORD: ${MYSQL_PASSWORD:?Informe MYSQL_PASSWORD}
    volumes:
      - mysql_data:/var/lib/mysql
    restart: unless-stopped
    healthcheck:
      test: ["CMD", "mysqladmin", "ping", "-h", "127.0.0.1", "--silent"]
      interval: 5s
      timeout: 5s
      retries: 20
      start_period: 30s
  wordpress:
    image: wordpress:latest
    depends_on:
      mysql:
        condition: service_healthy
    environment:
      WORDPRESS_DB_HOST: mysql:3306
      WORDPRESS_DB_USER: wordpress
      WORDPRESS_DB_PASSWORD: ${MYSQL_PASSWORD:?Informe MYSQL_PASSWORD}
      WORDPRESS_DB_NAME: wordpress
    ports:
      - "127.0.0.1:8080:80"
    volumes:
      - wordpress_data:/var/www/html
    restart: unless-stopped

volumes:
  mysql_data:
  wordpress_data:
```

```sh
docker compose config --quiet
docker compose up -d
docker compose ps
```

Acesse `http://127.0.0.1:8080`. A tag `latest` serve apenas como exemplo local; para implantação controlada, selecione versões verificadas e planejadas para atualização.

> [!WARNING]
> O MySQL utiliza as variáveis de inicialização ao criar um diretório de dados vazio. Alterar a senha no `.env` não muda automaticamente usuários de um banco já inicializado. Não apague o volume para atualizar credenciais. `docker compose down -v` remove os volumes declarados e pode apagar todos os dados.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="referencias"></a>
## Referências e materiais de estudo

- [Compose Specification - version e name](https://docs.docker.com/reference/compose-file/version-and-name/)
- [Full Cycle - exemplos de Docker (material de estudo)](https://github.com/devfullcycle/fc-devops-docker)
- [dockerize](https://github.com/jwilder/dockerize)
- [docker-wait-for-it](https://github.com/codeedu/docker-wait-for-it)
- [Docker healthcheck - exemplo Full Cycle](https://github.com/devfullcycle/docker-healthcheck)

Os três últimos links são referências históricas do curso, não dependências exigidas pelos exemplos acima. Os exemplos são modelos didáticos; valide o Compose, as imagens e os pré-requisitos reais antes da execução.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>
