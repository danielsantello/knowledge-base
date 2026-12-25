# Índice de conceitos - Base de Conhecimento

[Base de Conhecimento](../README.md) › Índice de conceitos

Índice remissivo para encontrar assuntos, comandos e técnicas documentados na base, independentemente do diretório em que estejam. Cada entrada aponta diretamente para a seção que explica o tema, quando disponível.

<a id="sumário"></a>

## Sumário

- [Como consultar](#como-consultar)
- [Acesso rápido](#acesso-rapido)
- [Quero lembrar como…](#quero-lembrar-como)
- [Conceitos de A a Z](#conceitos-de-a-a-z)
  - [A](#letra-a)
  - [B](#letra-b)
  - [C](#letra-c)
  - [D](#letra-d)
  - [E](#letra-e)
  - [F](#letra-f)
  - [G](#letra-g)
  - [H](#letra-h)
  - [I](#letra-i)
  - [J](#letra-j)
  - [K](#letra-k)
  - [L](#letra-l)
  - [M](#letra-m)
  - [N](#letra-n)
  - [O](#letra-o)
  - [P](#letra-p)
  - [R](#letra-r)
  - [S](#letra-s)
  - [T](#letra-t)
  - [U](#letra-u)
  - [V](#letra-v)
  - [W](#letra-w)
- [Cobertura e atualização](#cobertura-e-atualizacao)

<a id="como-consultar"></a>

## Como consultar

- Procure o assunto pelo nome ou pelo comando, usando a navegação alfabética ou a busca de texto do navegador (`Ctrl+F`).
- Cada entrada traz uma descrição curta e links de **Consultar** para a documentação existente. Algumas entradas reúnem referências de áreas diferentes.
- Se você sabe o que precisa fazer, mas não lembra o nome da ferramenta, use [Quero lembrar como…](#quero-lembrar-como).
- O [README principal](../README.md) continua sendo o ponto de partida para navegar por categorias. O índice complementa essa navegação, sem substituir os documentos originais.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="acesso-rapido"></a>

## Acesso rápido

[A](#letra-a) · [B](#letra-b) · [C](#letra-c) · [D](#letra-d) · [E](#letra-e) · [F](#letra-f) · [G](#letra-g) · [H](#letra-h) · [I](#letra-i) · [J](#letra-j) · [K](#letra-k) · [L](#letra-l) · [M](#letra-m) · [N](#letra-n) · [O](#letra-o) · [P](#letra-p) · [R](#letra-r) · [S](#letra-s) · [T](#letra-t) · [U](#letra-u) · [V](#letra-v) · [W](#letra-w)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="quero-lembrar-como"></a>

## Quero lembrar como…

| Objetivo | Conceitos e referências |
| --- | --- |
| Exibir uma estrutura de pastas sem vendor, logs ou arquivos ocultos | [tree](#tree) |
| Encontrar arquivos e pesquisar conteúdo | [find, locate, which, command -v](#find-locate-which-command-v) · [grep](#grep) · [sed](#sed) |
| Medir tempo e diagnosticar lentidão | [time](#time) · [Diagnóstico de lentidão](#diagnostico-de-lentidao) · [strace](#strace) |
| Ver logs e reiniciar um serviço | [Logs](#logs) · [Serviços (systemctl, systemd)](#servicos-systemctl-systemd) · [journalctl](#journalctl) |
| Agendar um script e preparar variáveis | [Agendamento (cron, crontab)](#agendamento-cron-crontab) · [Ambiente (.env, variáveis de ambiente)](#ambiente-env-variaveis-de-ambiente) |
| Inspecionar IP, portas, DNS e TLS | [IP (endereço, rota, portas)](#ip-endereco-rota-portas) · [DNS](#dns) · [Certificados TLS/SSL](#certificados-tls-ssl) |
| Publicar um projeto no GitHub | [git init / git config](#git-init-git-config) · [git add / staging](#git-add-staging) · [git push / origin](#git-push-origin) · [GitHub (SSH)](#github-ssh) |
| Revisar alterações e distribuir uma versão | [git diff](#git-diff) · [Conventional Commits](#conventional-commits) · [git tag / releases](#git-tag-releases) · [Checksum (SHA-256)](#checksum-sha-256) |
| Construir e publicar imagens Docker | [Build de imagem Docker (docker build)](#build-de-imagem-docker-docker-build) · [Dockerfile](#dockerfile) · [docker pull / push / tag](#docker-pull-push-tag) · [Trivy](#trivy) |
| Subir containers, acessar terminal e persistir dados | [Docker Compose](#docker-compose) · [docker exec](#docker-exec) · [Volumes Docker](#volumes-docker) · [Bind mount](#bind-mount) |
| Organizar um novo projeto Go | [Projetos Go (estrutura, cmd, internal)](#projetos-go-estrutura-cmd-internal) · [go mod init / tidy](#go-mod-init-tidy) · [.gitignore](#gitignore) |
| Testar e compilar um projeto Go | [go test](#go-test) · [Análise estática (go vet)](#analise-estatica-go-vet) · [Compilação cruzada (GOOS, GOARCH)](#compilacao-cruzada-goos-goarch) |
| Consultar MySQL pelo Go e diagnosticar o banco | [database/sql (Go)](#database-sql-go) · [Pool de conexões (Go, sql.DB)](#pool-de-conexoes-go-sql-db) · [EXPLAIN (MySQL)](#explain-mysql) · [Tuning MySQL](#tuning-mysql) |
| Escolher a junção certa e localizar linhas sem correspondência | [Guia visual de JOINs](#join-guia-visual) · [LEFT JOIN](#left-join) · [INNER JOIN](#inner-join) · [FULL OUTER JOIN](#full-outer-join) · [Anti-join](#anti-join) |
| Escrever consultas e junções no Oracle | [SELECT](#select-distinct-oracle) · [JOIN](#joins-oracle) · [GROUP BY / HAVING](#group-by-having-oracle) · [Subconsultas](#subconsultas-oracle) |
| Formatar datas, valores, nulos e textos no Oracle | [Máscaras de data e número](#mascaras-oracle) · [NVL / COALESCE](#nvl-coalesce-oracle) · [Funções de caracteres](#funcoes-caracteres-oracle) |
| Alterar dados e controlar a transação no Oracle | [MERGE](#merge-oracle) · [DML](#dml-oracle) · [COMMIT / ROLLBACK](#transacao-oracle) · [FOR UPDATE](#for-update-oracle) |
| Criar objetos, consultar grants e extrair campos no Oracle | [Oracle Database](#oracle-database) · [Alter table (Oracle)](#alter-table-oracle) · [GRANT / REVOKE (Oracle)](#grant-revoke-oracle) · [REGEXP_SUBSTR (Oracle)](#regexp-substr-oracle) |
| Agregar valores, comparar tabelas ou consultar hierarquia SQL | [GROUP_CONCAT](#group-concat) · [Comparação de tabelas (SQL)](#comparacao-de-tabelas-sql) · [CTE recursiva (WITH RECURSIVE)](#cte-recursiva-with-recursive) |
| Escolher arquitetura e montar dependências PHP | [Arquitetura em camadas](#arquitetura-em-camadas) · [DDD (Domain-Driven Design)](#ddd-domain-driven-design) · [Clean Architecture](#clean-architecture) · [Lazy Loading](#lazy-loading) |
| Configurar PHP e converter encoding | [php.ini](#php-ini) · [Cookies de sessão (PHP)](#cookies-de-sessao-php) · [Encoding (PHP, mbstring, iconv)](#encoding-php-mbstring-iconv) |
| Entender e testar uma API HTTP | [API REST](#api-rest) · [Negociação de conteúdo](#negociacao-de-conteudo) · [curl](#curl) · [Modelo de Richardson](#modelo-de-richardson) |
| Armazenar chaves, filas ou rankings no Redis | [Strings e chaves (Redis)](#strings-e-chaves-redis) · [Filas e listas (Redis)](#filas-e-listas-redis) · [Sorted sets (ZSET, Redis)](#sorted-sets-zset-redis) |
| Criar e verificar certificados para servidor web | [Certbot (Let's Encrypt)](#certbot-let-s-encrypt) · [OpenSSL](#openssl) · [Nginx](#nginx) |

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="conceitos-de-a-a-z"></a>

## Conceitos de A a Z

<a id="letra-a"></a>

### A

<a id="accept"></a>

#### Accept

Cabeçalho que informa quais representações o cliente aceita.

**Consultar:** [REST: Negociação de conteúdo](architecture/rest.md#negociação).

<a id="acesso-restrito-ssh-sftp"></a>

#### Acesso restrito (SSH/SFTP)

Restrição de acesso por conta e chave pública.

**Consultar:** [SSH: Boas práticas](ssh-keys.md#boas-práticas) · [Linux - SFTP: Conta restrita a SFTP - exemplo Debian/Ubuntu](linux/sftp.md#restrito).

<a id="add-months-oracle"></a>

#### ADD_MONTHS, MONTHS_BETWEEN (Oracle)

Deslocar datas em meses e calcular diferença em meses.

**Consultar:** [Oracle - ADD_MONTHS, MONTHS_BETWEEN (Oracle)](oracle/functions.md#datas).

<a id="adduser"></a>

#### adduser

Criar uma conta no Linux.

**Consultar:** [Linux - sistema: Hostname, relógio e usuários](linux/system.md#identidade).

<a id="agendamento-cron-crontab"></a>

#### Agendamento (cron, crontab)

Executar tarefas em horários definidos.

**Consultar:** [Linux - cron: Crontab do usuário e do sistema](linux/cron.md#crontab) · [Linux - cron: Sintaxe e exemplos](linux/cron.md#sintaxe).

<a id="aliases-sql-oracle"></a>

#### Aliases SQL (Oracle)

Nomear colunas projetadas e expressões em consultas.

**Consultar:** [Oracle - Aliases SQL (Oracle)](oracle/queries.md#select).

<a id="alter-table-oracle"></a>

#### Alter table (Oracle)

Adicionar, modificar, renomear e remover colunas e alterar tabelas.

**Consultar:** [Oracle - Alter table (Oracle)](oracle/ddl.md#colunas).

<a id="ambiente-env-variaveis-de-ambiente"></a>

#### Ambiente (.env, variáveis de ambiente)

Configurar programas sem embutir valores no código.

**Consultar:** [Bash: Variáveis do shell e do ambiente](bash.md#ambiente) · [Bash: Carregar variáveis de um arquivo](bash.md#variáveis) · [Go - estrutura de projetos: Preparar .gitignore e a configuração](../languages/go/project-structure.md#gitignore).

<a id="analise-estatica-go-vet"></a>

#### Análise estática (go vet)

Verificar problemas no código Go sem executar testes.

**Consultar:** [Go - testes: Análise estática](../languages/go/testing.md#vet).

<a id="anti-join"></a>

#### Anti-join (LEFT JOIN sem par)

Identificar linhas sem correspondência, usando LEFT JOIN filtrado ou NOT EXISTS.

**Consultar:** [Guia de JOINs - Anti-join (LEFT JOIN sem par)](sql/joins/pitfalls.md#exists).

<a id="apache"></a>

#### Apache

Administrar serviço, logs, compressão e cache do servidor web.

**Consultar:** [Apache e Nginx: Inspeção e recarga](web-servers.md#serviços) · [Apache e Nginx: Compressão de respostas HTTP no Apache](web-servers.md#compressão) · [Apache e Nginx: Cache de arquivos estáticos](web-servers.md#cache).

<a id="api-rest"></a>

#### API REST

Estilo arquitetural baseado em recursos e representações.

**Consultar:** [REST: Introdução](architecture/rest.md#introdução) · [REST: Restrições arquiteturais](architecture/rest.md#restrições) · [REST: Modelo de maturidade de Richardson](architecture/rest.md#maturidade).

<a id="append-go"></a>

#### append (Go)

Acrescentar elementos a slices, observando capacidade e realocação.

**Consultar:** [Go - slice: Append](../languages/go/slice.md#append) · [Go - slice: Pré-alocando memória](../languages/go/slice.md#pré-alocando-memória).

<a id="apt-apt-apt-get-apt-cache-dpkg"></a>

#### APT (apt, apt-get, apt-cache, dpkg)

Gerenciar pacotes Debian/Ubuntu.

**Consultar:** [Linux - APT: APT, apt-get, apt-cache e dpkg](linux/apt.md#conceitos) · [Linux - APT: Consulta, instalação e atualização](linux/apt.md#comandos).

<a id="arg-dockerfile"></a>

#### ARG (Dockerfile)

Parâmetros disponíveis durante a construção da imagem.

**Consultar:** [Dockerfile: Argumentos](dockerfile.md#argumentos).

<a id="arquitetura-em-camadas"></a>

#### Arquitetura em camadas

Separar domínio, aplicação, apresentação e infraestrutura.

**Consultar:** [Arquitetura em camadas: Estrutura de módulos e camadas](architecture/layered-architecture.md#estrutura) · [Arquitetura em camadas: Fluxo de uma operação](architecture/layered-architecture.md#fluxo).

<a id="arquivos-de-texto-linux"></a>

#### Arquivos de texto (Linux)

Consultar, pesquisar, comparar e ordenar conteúdo.

**Consultar:** [Linux - texto](linux/text-tools.md).

<a id="array-go"></a>

#### Array (Go)

Coleção de tamanho fixo, inicialização e acesso por índice.

**Consultar:** [Go - array](../languages/go/array.md).

<a id="q-quote-oracle"></a>

#### Aspas alternativas (q-quote, Oracle)

Representar literais que contêm aspas simples.

**Consultar:** [Oracle - Aspas alternativas (q-quote, Oracle)](oracle/functions.md#literais).

<a id="authorized-keys"></a>

#### authorized_keys

Arquivo de chaves públicas autorizadas no servidor SSH.

**Consultar:** [SSH: authorized_keys](ssh-keys.md#authorized_keys).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-b"></a>

### B

<a id="backup-mysql-mysqldump"></a>

#### Backup MySQL (mysqldump)

Exportar e restaurar dados em formato SQL.

**Consultar:** [MySQL - administração: Backup lógico e restauração](mysql-admin.md#backup).

<a id="banco-instancia-schema-oracle"></a>

#### Banco, instância e schema (Oracle)

Distinguir arquivos, memória/processos, proprietário e sessão.

**Consultar:** [Oracle - Banco, instância e schema (Oracle)](oracle/fundamentals.md#arquitetura).

<a id="bash"></a>

#### Bash

Shell, ambiente, redirecionamentos e medição de tempo.

**Consultar:** [Bash](bash.md).

<a id="biblioteca-padrao-go"></a>

#### Biblioteca padrão (Go)

Consultar os pacotes documentados da biblioteca padrão.

**Consultar:** [Go - biblioteca padrão](../languages/go/standard-library/standard-library.md) · [Go - fmt](../languages/go/standard-library/fmt.md).

<a id="bibliotecas-compartilhadas-linux"></a>

#### Bibliotecas compartilhadas (Linux)

Diagnosticar dependências de bibliotecas no sistema.

**Consultar:** [Linux - APT: Diagnóstico de bibliotecas compartilhadas](linux/apt.md#bibliotecas).

<a id="binary-log-binlog"></a>

#### Binary log (binlog)

Registro utilizado para replicação no MySQL.

**Consultar:** [MySQL - administração: Replicação e binary logs](mysql-admin.md#replicação).

<a id="bind-mount"></a>

#### Bind mount

Mapear arquivo ou diretório do host dentro de um container.

**Consultar:** [Docker: Mapeando uma pasta local](docker.md#mapeando-uma-pasta-local) · [Docker - conceitos: Ciclo de vida e persistência](docker-concepts.md#persistencia).

<a id="bitmap-redis"></a>

#### Bitmap (Redis)

Manipular bits associados a uma chave.

**Consultar:** [Redis: Bitmaps](redis.md#bits).

<a id="boolean-oracle-sql"></a>

#### Boolean (Oracle SQL)

Usar BOOLEAN no SQL a partir do 23ai ou representar valores por CHAR/NUMBER nas versões anteriores.

**Consultar:** [Oracle - Boolean (Oracle SQL)](oracle/ddl.md#tabelas).

<a id="bootstrap"></a>

#### Bootstrap

Grid responsivo e espaçamentos por tamanho de tela.

**Consultar:** [Bootstrap: Breakpoints Bootstrap 5.3](bootstrap-breakpoints.md#breakpoints) · [Bootstrap: Media queries e espaçamento](bootstrap-breakpoints.md#css).

<a id="branch-git"></a>

#### Branch (Git)

Consultar branches e confirmar a branch antes de publicar.

**Consultar:** [Git - remotos e tags: Consultas e branches](git/remotes-and-tags.md#consulta) · [Git - commits: Commit e publicação](git/commit-workflow.md#publicação).

<a id="breakpoints"></a>

#### Breakpoints

Pontos de mudança do layout responsivo.

**Consultar:** [Bootstrap: Breakpoints Bootstrap 5.3](bootstrap-breakpoints.md#breakpoints).

<a id="buffer-pool-innodb"></a>

#### Buffer pool (InnoDB)

Investigar memória, páginas e flushing no MySQL.

**Consultar:** [MySQL - administração: Buffer pool e timeouts](mysql-admin.md#buffer-pool).

<a id="build-go"></a>

#### Build (Go)

Compilar e gerar executáveis.

**Consultar:** [Go - compilação: Compilação simples](../languages/go/build.md#compilação) · [Go - compilação: Compilação para outros sistemas e arquiteturas](../languages/go/build.md#cross-compilation).

<a id="build-de-imagem-docker-docker-build"></a>

#### Build de imagem Docker (docker build)

Construir imagens a partir de Dockerfiles.

**Consultar:** [Dockerfile: Criando imagens](dockerfile.md#criando-imagens) · [Docker - conceitos: Do Dockerfile à execução](docker-concepts.md#build).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-c"></a>

### C

<a id="cache-http"></a>

#### Cache HTTP

Configurar cache de arquivos estáticos no servidor web.

**Consultar:** [Apache e Nginx: Cache de arquivos estáticos](web-servers.md#cache).

<a id="camadas-de-imagem-docker"></a>

#### Camadas de imagem Docker

Distinguir camadas de imagem e camada gravável do container.

**Consultar:** [Docker - conceitos: Imagem, container e camadas](docker-concepts.md#imagem-container).

<a id="cap-go"></a>

#### cap (Go)

Consultar a capacidade de um slice.

**Consultar:** [Go - slice: Len e Cap](../languages/go/slice.md#len-e-cap).

<a id="cardinalidade-join"></a>

#### Cardinalidade e duplicidades (JOIN)

Entender a multiplicação de pares em relacionamentos um-para-muitos e muitos-para-muitos.

**Consultar:** [Guia de JOINs - Cardinalidade e duplicidades (JOIN)](sql/joins/pitfalls.md#multiplicidade).

<a id="case-decode-oracle"></a>

#### CASE / DECODE (Oracle)

Aplicar expressões condicionais em SQL.

**Consultar:** [Oracle - CASE / DECODE (Oracle)](oracle/functions.md#condicionais).

<a id="cat"></a>

#### cat

Visualizar e concatenar arquivos de texto.

**Consultar:** [Linux - texto: cat - exibir e concatenar arquivos](linux/text-tools.md#cat).

<a id="cd-pwd-ls"></a>

#### cd, pwd, ls

Navegar e listar arquivos e diretórios.

**Consultar:** [Linux - arquivos: Listagem e padrões](linux/files-and-storage.md#navegação).

<a id="certbot-let-s-encrypt"></a>

#### Certbot (Let's Encrypt)

Emitir, renovar e revogar certificados TLS.

**Consultar:** [Certbot: Consultar e emitir](certbot.md#emissão) · [Certbot: Renovação e validação](certbot.md#renovação) · [Certbot: Revogação e remoção](certbot.md#revogação).

<a id="certificado-autoassinado"></a>

#### Certificado autoassinado

Gerar certificado para laboratório com OpenSSL.

**Consultar:** [OpenSSL: Certificado autoassinado para laboratório](openssl.md#local).

<a id="certificados-tls-ssl"></a>

#### Certificados TLS/SSL

Consultar, emitir e verificar certificados.

**Consultar:** [OpenSSL: Consultar versão e certificados](openssl.md#diagnóstico) · [OpenSSL: Verificar um servidor TLS](openssl.md#verificação) · [Certbot: Consultar e emitir](certbot.md#emissão).

<a id="cgroups"></a>

#### Cgroups

Controlar e contabilizar recursos de containers Linux.

**Consultar:** [Docker - conceitos: Como funcionam os containers](docker-concepts.md#containers-linux) · [Docker: Limites de CPU e memória](docker.md#limites-de-cpu-e-memória).

<a id="channels-e-goroutines"></a>

#### Channels e goroutines

Consultar os projetos de estudo sobre concorrência em Go.

**Consultar:** [Projetos: Multithreading](../projects/README.md#multithreading).

<a id="chave-privada-ssh"></a>

#### Chave privada (SSH)

Conservar a chave privada e proteger seu acesso.

**Consultar:** [SSH: Chave privada](ssh-keys.md#chave-privada) · [SSH: Boas práticas](ssh-keys.md#boas-práticas).

<a id="checksum-sha-256"></a>

#### Checksum (SHA-256)

Gerar e validar a integridade de um artefato de release.

**Consultar:** [Git - releases: Gerar e validar checksum](git/releases.md#checksum).

<a id="chmod"></a>

#### chmod

Alterar permissões de execução e diagnosticar permissões de arquivos.

**Consultar:** [Linux - sistema: Hostname, relógio e usuários](linux/system.md#identidade) · [Git - configuração: Permissões em ambientes Windows e Linux](git/setup.md#permissoes).

<a id="clean-architecture"></a>

#### Clean Architecture

Direcionar dependências para as regras internas da aplicação.

**Consultar:** [Arquitetura em camadas: Conceitos](architecture/layered-architecture.md#conceitos) · [Arquitetura em camadas: Regra de dependências](architecture/layered-architecture.md#dependências).

<a id="clonagem-git-clone"></a>

#### Clonagem (git clone)

Clonar um repositório ou obter uma pasta específica.

**Consultar:** [Git - clonagem: Clonagem básica](git/clone.md#clonagem) · [Git - clonagem: Clonar diretamente no diretório atual](git/clone.md#diretório) · [Git - clonagem: Copiar somente uma pasta de um repositório](git/clone.md#pasta).

<a id="cmd-e-entrypoint"></a>

#### CMD e ENTRYPOINT

Definir o processo iniciado em um container.

**Consultar:** [Dockerfile: Instruções](dockerfile.md#instruções).

<a id="comment-on-oracle"></a>

#### COMMENT ON (Oracle)

Documentar tabelas e colunas no dicionário.

**Consultar:** [Oracle - COMMENT ON (Oracle)](oracle/ddl.md#comentarios).

<a id="commit-git"></a>

#### Commit (Git)

Preparar, revisar e publicar alterações.

**Consultar:** [Git - commits: Preparando um commit coeso](git/commit-workflow.md#staging) · [Git - commits: Commit e publicação](git/commit-workflow.md#publicação).

<a id="transacao-oracle"></a>

#### COMMIT, ROLLBACK e SAVEPOINT (Oracle)

Controlar confirmação e reversão de alterações.

**Consultar:** [Oracle - COMMIT, ROLLBACK e SAVEPOINT (Oracle)](oracle/transactions.md#transacao).

<a id="comparacao-de-tabelas-sql"></a>

#### Comparação de tabelas (SQL)

Identificar diferenças entre conjuntos de registros.

**Consultar:** [MySQL - consultas: Comparar duas tabelas](mysql-queries.md#comparação).

<a id="compilacao-cruzada-goos-goarch"></a>

#### Compilação cruzada (GOOS, GOARCH)

Gerar binários Go para outros sistemas e arquiteturas.

**Consultar:** [Go - compilação: Compilação para outros sistemas e arquiteturas](../languages/go/build.md#cross-compilation).

<a id="compressao-http-gzip"></a>

#### Compressão HTTP (gzip)

Configurar compressão de respostas no Apache.

**Consultar:** [Apache e Nginx: Compressão de respostas HTTP no Apache](web-servers.md#compressão).

<a id="conexao-mysql"></a>

#### Conexão MySQL

Conectar pelo cliente de terminal ou pela aplicação Go.

**Consultar:** [MySQL - cliente: Conexão interativa](mysql.md#conexão) · [Go - database/sql: Configurar o driver MySQL](../languages/go/database-sql.md#driver).

<a id="conjuntos-sets-redis"></a>

#### Conjuntos (Sets, Redis)

Operar com elementos únicos e conjuntos.

**Consultar:** [Redis: Sets - conjuntos](redis.md#sets).

<a id="connect-by-prior"></a>

#### CONNECT BY PRIOR

Usar CTE recursiva no MySQL como alternativa a hierarquias Oracle.

**Consultar:** [MySQL - consultas: Hierarquia com WITH RECURSIVE (alternativa a CONNECT BY PRIOR)](mysql-queries.md#hierarquia).

<a id="constraints-oracle"></a>

#### Constraints (Oracle)

Criar PK, FK, UNIQUE, CHECK e controlar validação de dados existentes.

**Consultar:** [Oracle - Constraints (Oracle)](oracle/ddl.md#constraints).

<a id="contadores-redis"></a>

#### Contadores (Redis)

Incrementar e decrementar valores numéricos.

**Consultar:** [Redis: Contadores](redis.md#contadores).

<a id="container-docker"></a>

#### Container (Docker)

Processo isolado; criar, iniciar, parar e inspecionar.

**Consultar:** [Docker - conceitos: Como funcionam os containers](docker-concepts.md#containers-linux) · [Docker: Containers](docker.md#containers).

<a id="content-type"></a>

#### Content-Type

Cabeçalho que identifica o formato da representação enviada.

**Consultar:** [REST: Negociação de conteúdo](architecture/rest.md#negociação).

<a id="controller-application-domain-infrastructure"></a>

#### Controller, Application, Domain, Infrastructure

Identificar responsabilidades e fluxo entre as camadas.

**Consultar:** [Arquitetura em camadas: Estrutura de módulos e camadas](architecture/layered-architecture.md#estrutura) · [Arquitetura em camadas: Fluxo de uma operação](architecture/layered-architecture.md#fluxo).

<a id="conventional-commits"></a>

#### Conventional Commits

Padronizar mensagens de commit.

**Consultar:** [Git - commits: Conventional Commits](git/commit-workflow.md#conventional-commits).

<a id="cookies-de-sessao-php"></a>

#### Cookies de sessão (PHP)

Configurações de cookies e sessões.

**Consultar:** [PHP - configuração: Cookies de sessão](../languages/php/configuration.md#sessões).

<a id="agregacoes-oracle"></a>

#### COUNT, SUM, AVG, MIN, MAX (Oracle)

Agregar linhas e distinguir contagem de valores não nulos.

**Consultar:** [Oracle - COUNT, SUM, AVG, MIN, MAX (Oracle)](oracle/queries.md#agregacao).

<a id="cp-mv-rm-rmdir"></a>

#### cp, mv, rm, rmdir

Copiar, mover e remover arquivos e diretórios.

**Consultar:** [Linux - arquivos: Copiando, movendo e removendo](linux/files-and-storage.md#cópia).

<a id="crlf-e-lf"></a>

#### CRLF e LF

Diagnosticar e corrigir finais de linha Windows/Linux.

**Consultar:** [Linux - arquivos: Finais de linha CRLF e LF](linux/files-and-storage.md#finais) · [Git - configuração: Padronizando finais de linha](git/setup.md#eol).

<a id="cron"></a>

#### Cron

Ver agendamento, sintaxe e ambiente de execução.

**Consultar:** [Linux - cron: Sintaxe e exemplos](linux/cron.md#sintaxe) · [Linux - cron: Ambiente, logs e concorrência](linux/cron.md#execução).

<a id="cross-join"></a>

#### CROSS JOIN (produto cartesiano)

Combinar cada linha de A com cada linha de B.

**Consultar:** [Guia de JOINs - CROSS JOIN (produto cartesiano)](sql/joins/README.md#cross).

<a id="cte-recursiva-with-recursive"></a>

#### CTE recursiva (WITH RECURSIVE)

Consultar hierarquias no MySQL.

**Consultar:** [MySQL - consultas: Hierarquia com WITH RECURSIVE (alternativa a CONNECT BY PRIOR)](mysql-queries.md#hierarquia).

<a id="curl"></a>

#### curl

Experimentar métodos HTTP e negociação de conteúdo.

**Consultar:** [REST: Teste com curl](architecture/rest.md#teste-com-curl).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-d"></a>

### D

<a id="database-sql-go"></a>

#### database/sql (Go)

Acessar banco SQL pelo pacote padrão do Go.

**Consultar:** [Go - database/sql: O que é *sql.DB](../languages/go/database-sql.md#pool) · [Go - database/sql: Configurar o driver MySQL](../languages/go/database-sql.md#driver).

<a id="ddd-domain-driven-design"></a>

#### DDD (Domain-Driven Design)

Organizar código em torno do domínio de negócio.

**Consultar:** [Arquitetura em camadas: Conceitos](architecture/layered-architecture.md#conceitos) · [Arquitetura em camadas: Estrutura de módulos e camadas](architecture/layered-architecture.md#estrutura).

<a id="categorias-sql-oracle"></a>

#### DDL, DML, DCL e TCL

Identificar categorias de instruções SQL e controle transacional.

**Consultar:** [Oracle - DDL, DML, DCL e TCL](oracle/fundamentals.md#categorias-sql).

<a id="dependencias-go-modules"></a>

#### Dependências (Go modules)

Adicionar, organizar e atualizar dependências.

**Consultar:** [Go: Adicionar e organizar dependências](../languages/go/go.md#adicionar-e-organizar-dependências) · [Go - módulos privados: Vendoring](../languages/go/private-modules.md#vendoring).

<a id="dependency-injection-injecao-de-dependencia"></a>

#### Dependency Injection (Injeção de dependência)

Usar abstrações e construir dependências na composição da aplicação.

**Consultar:** [Arquitetura em camadas: Regra de dependências](architecture/layered-architecture.md#dependências) · [PHP - Lazy Loading: Resolução das dependências](../languages/php/patterns/lazy-loading.md#resolução).

<a id="describe-oracle"></a>

#### DESCRIBE (SQL*Plus)

Consultar definição de colunas pelo cliente.

**Consultar:** [Oracle - DESCRIBE (SQL*Plus)](oracle/fundamentals.md#clientes).

<a id="df-du-lsblk"></a>

#### df, du, lsblk

Consultar espaço em disco, diretórios e dispositivos.

**Consultar:** [Linux - arquivos: Espaço em disco e sistemas de arquivos](linux/files-and-storage.md#discos).

<a id="diagnostico-de-lentidao"></a>

#### Diagnóstico de lentidão

Investigar recursos, logs, banco e aplicação.

**Consultar:** [Linux - diagnóstico: Roteiro de investigação](linux/performance-troubleshooting.md#fluxo) · [Linux - diagnóstico: Recursos e processos](linux/performance-troubleshooting.md#recursos) · [Linux - diagnóstico: Banco de dados e aplicação](linux/performance-troubleshooting.md#banco).

<a id="dicionario-de-dados-oracle"></a>

#### Dicionário de dados (Oracle)

Consultar grants de objetos, colunas e usuários pelas views documentadas.

**Consultar:** [Oracle - Dicionário de dados (Oracle)](oracle/privileges.md#objetos).

<a id="diff"></a>

#### diff

Comparar conteúdo de arquivos.

**Consultar:** [Linux - texto: diff - comparar arquivos](linux/text-tools.md#diff) · [Git - commits: Antes do staging](git/commit-workflow.md#antes).

<a id="dig-getent-hosts-resolvectl"></a>

#### dig, getent hosts, resolvectl

Consultar resolução de nomes e DNS.

**Consultar:** [Linux - redes: Resolução DNS](linux/network.md#dns).

<a id="disco-virtual"></a>

#### Disco virtual

Investigar redimensionamento de sistemas de arquivos.

**Consultar:** [Linux - arquivos: Redimensionamento de discos virtuais](linux/files-and-storage.md#resize).

<a id="dns"></a>

#### DNS

Resolver nomes e diagnosticar DNS e e-mail.

**Consultar:** [Linux - redes: Resolução DNS](linux/network.md#dns) · [Postfix: DNS e conexão SMTP](postfix.md#dns).

<a id="docker"></a>

#### Docker

Conceitos, comandos e recursos de containers.

**Consultar:** [Docker - conceitos: Arquitetura do Docker Engine](docker-concepts.md#docker-engine) · [Docker](docker.md).

<a id="docker-commit"></a>

#### docker commit

Criar uma imagem a partir de alterações de um container.

**Consultar:** [Docker - conceitos: Criando imagens com docker commit](docker-concepts.md#commit).

<a id="docker-compose"></a>

#### Docker Compose

Validar, iniciar, parar e inspecionar serviços definidos em YAML.

**Consultar:** [Docker Compose](docker-compose.md) · [Docker Compose - exemplos](docker-compose-examples.md).

<a id="docker-cp"></a>

#### docker cp

Copiar arquivos entre host e container.

**Consultar:** [Docker: Copiando arquivos entre o host e o container](docker.md#copiando-arquivos-entre-o-host-e-o-container).

<a id="docker-engine-daemon-cliente"></a>

#### Docker Engine (daemon, cliente)

Entender componentes e arquitetura do Docker.

**Consultar:** [Docker - conceitos: Arquitetura do Docker Engine](docker-concepts.md#docker-engine).

<a id="docker-exec"></a>

#### docker exec

Executar comando ou abrir terminal em container ativo.

**Consultar:** [Docker: Executando comandos dentro de um container em execução](docker.md#executando-comandos-dentro-de-um-container-em-execução) · [Docker: Acessando o terminal dentro de um container](docker.md#acessando-o-terminal-dentro-de-um-container).

<a id="docker-hub-registry"></a>

#### Docker Hub, Registry

Armazenar, localizar e publicar imagens.

**Consultar:** [Docker - conceitos: Registries, repositórios e tags](docker-concepts.md#registry) · [Dockerfile: Publicando imagens](dockerfile.md#publicando-imagens).

<a id="docker-inspect"></a>

#### docker inspect

Consultar configuração detalhada do container.

**Consultar:** [Docker: Inspecionando containers](docker.md#inspecionando-containers).

<a id="docker-logs-compose-logs"></a>

#### docker logs / compose logs

Consultar logs de containers e serviços.

**Consultar:** [Docker: Logs](docker.md#logs) · [Docker Compose: Exibindo Logs](docker-compose.md#exibindo-logs).

<a id="docker-network"></a>

#### docker network

Criar, inspecionar e conectar redes de containers.

**Consultar:** [Docker: Networks](docker.md#networks).

<a id="docker-ps"></a>

#### docker ps

Listar containers ativos ou existentes.

**Consultar:** [Docker: Listando containers](docker.md#listando-containers).

<a id="docker-pull-push-tag"></a>

#### docker pull / push / tag

Baixar, publicar e versionar imagens.

**Consultar:** [Docker: Baixando imagens da DockerHub](docker.md#baixando-imagens-da-dockerhub) · [Dockerfile: Publicando imagens](dockerfile.md#publicando-imagens) · [Dockerfile: Adicionando tags](dockerfile.md#adicionando-tags).

<a id="docker-run"></a>

#### docker run

Criar e executar containers; opções de execução.

**Consultar:** [Docker: Containers](docker.md#containers).

<a id="docker-stats"></a>

#### docker stats

Monitorar consumo de recursos dos containers.

**Consultar:** [Docker: Processos e consumo de recursos](docker.md#processos-e-consumo-de-recursos).

<a id="docker-volume"></a>

#### docker volume

Gerenciar armazenamento persistente.

**Consultar:** [Docker: Volumes](docker.md#volumes) · [Docker - conceitos: Ciclo de vida e persistência](docker-concepts.md#persistencia).

<a id="dockerfile"></a>

#### Dockerfile

Instruções para construir imagens e exemplos por tecnologia.

**Consultar:** [Dockerfile: Instruções](dockerfile.md#instruções) · [Dockerfile: Exemplos](dockerfile.md#exemplos).

<a id="documentacao-padrao"></a>

#### Documentação (padrão)

Organizar fontes de verdade, navegação, sumários, listas e índices de conceitos.

**Consultar:** [Padrão de documentação](documentation-standard.md) · [Markdown](markdown.md).

<a id="dsn-go-mysql"></a>

#### DSN (Go/MySQL)

Configurar parâmetros de conexão com o driver MySQL.

**Consultar:** [Go - database/sql: Configurar o driver MySQL](../languages/go/database-sql.md#driver).

<a id="dual-oracle"></a>

#### DUAL (Oracle)

Avaliar expressões SQL sem tabela de negócio.

**Consultar:** [Oracle - DUAL (Oracle)](oracle/queries.md#select).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-e"></a>

### E

<a id="eager-loading"></a>

#### Eager Loading

Instanciar serviços e dependências antecipadamente.

**Consultar:** [PHP - Lazy Loading: Instanciação imediata (Eager Loading)](../languages/php/patterns/lazy-loading.md#eager-loading).

<a id="electron"></a>

#### Electron

Criar, empacotar e proteger aplicações desktop.

**Consultar:** [Electron: Criar um projeto](electron.md#início) · [Electron: Empacotamento e distribuição](electron.md#pacote) · [Electron: Segurança](electron.md#segurança).

<a id="encoding-php-mbstring-iconv"></a>

#### Encoding (PHP, mbstring, iconv)

Converter textos entre codificações.

**Consultar:** [PHP - encoding: Conversões com mbstring e iconv](../languages/php/encoding.md#conversões).

<a id="env-dockerfile"></a>

#### ENV (Dockerfile)

Definir valores de ambiente na imagem.

**Consultar:** [Dockerfile: Argumentos](dockerfile.md#argumentos).

<a id="erros-fmt-errorf"></a>

#### Erros (fmt.Errorf)

Formatar uma mensagem de erro em Go.

**Consultar:** [Go - fmt: fmt.Errorf()](../languages/go/standard-library/fmt.md#fmterrorf).

<a id="exists-any-all-oracle"></a>

#### EXISTS / ANY / ALL (Oracle)

Comparar resultados de subconsultas e testar existência.

**Consultar:** [Oracle - EXISTS / ANY / ALL (Oracle)](oracle/queries.md#subconsultas).

<a id="exists-not-exists-join"></a>

#### EXISTS / NOT EXISTS (JOIN)

Testar presença ou ausência sem multiplicar as linhas da origem.

**Consultar:** [Guia de JOINs - EXISTS / NOT EXISTS (JOIN)](sql/joins/pitfalls.md#exists).

<a id="expiracao-ttl-redis"></a>

#### Expiração (TTL, Redis)

Atribuir tempo de vida a uma chave.

**Consultar:** [Redis: Hashes e expiração](redis.md#hashes).

<a id="explain-mysql"></a>

#### EXPLAIN (MySQL)

Investigar o plano de execução de uma consulta.

**Consultar:** [MySQL - administração: Planos, índices e manutenção](mysql-admin.md#planos).

<a id="expressoes-regulares-regex"></a>

#### Expressões regulares (regex)

Padrões, grupos de captura e filtros.

**Consultar:** [Regex: Sintaxe básica](regex.md#sintaxe) · [Regex: Formatos e grupos de captura](regex.md#formatos) · [Go - testes: Filtrando testes pelo nome](../languages/go/testing.md#filtros) · [Linux - sed: Grupos e referências](linux/sed.md#grupos).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-f"></a>

### F

<a id="fastcgi-php-fpm"></a>

#### FastCGI (PHP-FPM)

Comunicação entre Nginx e PHP-FPM.

**Consultar:** [Dockerfile: Laravel com Nginx e PHP-FPM (multi-stage)](dockerfile.md#laravel-com-nginx-e-php-fpm-multi-stage).

<a id="filas-e-listas-redis"></a>

#### Filas e listas (Redis)

Inserir e retirar elementos de listas.

**Consultar:** [Redis: Listas e filas](redis.md#listas).

<a id="file-stat"></a>

#### file, stat

Identificar tipo e metadados de arquivos.

**Consultar:** [Linux - arquivos: Localizando arquivos e conteúdo](linux/files-and-storage.md#busca) · [Linux - arquivos: Criar diretórios e arquivos](linux/files-and-storage.md#criação).

<a id="find-locate-which-command-v"></a>

#### find, locate, which, command -v

Localizar arquivos e executáveis no Linux.

**Consultar:** [Linux - arquivos: Localizando arquivos e conteúdo](linux/files-and-storage.md#busca).

<a id="fmt-go"></a>

#### fmt (Go)

Imprimir, formatar, ler entrada e criar erros.

**Consultar:** [Go - fmt: Principais comandos](../languages/go/standard-library/fmt.md#principais-comandos) · [Go - fmt: Strings de formatação](../languages/go/standard-library/fmt.md#strings-de-formatação).

<a id="fmt-printf-fmt-sprintf"></a>

#### fmt.Printf, fmt.Sprintf

Formatar saída ou gerar uma string.

**Consultar:** [Go - fmt: fmt.Printf()](../languages/go/standard-library/fmt.md#fmtprintf) · [Go - fmt: fmt.Sprintf()](../languages/go/standard-library/fmt.md#fmtsprintf).

<a id="fmt-scan"></a>

#### fmt.Scan

Receber entrada do usuário.

**Consultar:** [Go - fmt: fmt.Scan()](../languages/go/standard-library/fmt.md#fmtscan).

<a id="for-update-oracle"></a>

#### FOR UPDATE (Oracle)

Bloquear registros e tratar concorrência de transações.

**Consultar:** [Oracle - FOR UPDATE (Oracle)](oracle/transactions.md#lock).

<a id="formatadores-go-verbos-s-d-f-v"></a>

#### Formatadores Go (verbos %s, %d, %f, %v)

Formatar strings, números e outros valores.

**Consultar:** [Go - fmt: Verbos para Strings](../languages/go/standard-library/fmt.md#verbos-para-strings) · [Go - fmt: Verbos para Inteiros](../languages/go/standard-library/fmt.md#verbos-para-inteiros) · [Go - fmt: Verbos para Float](../languages/go/standard-library/fmt.md#verbos-para-float) · [Go - fmt: Verbos genéricos](../languages/go/standard-library/fmt.md#verbos-genéricos).

<a id="from-run-copy-workdir"></a>

#### FROM, RUN, COPY, WORKDIR

Instruções de construção de imagens Docker.

**Consultar:** [Dockerfile: Instruções](dockerfile.md#instruções).

<a id="full-outer-join"></a>

#### FULL OUTER JOIN

Preservar correspondências e linhas sem par dos dois lados.

**Consultar:** [Guia de JOINs - FULL OUTER JOIN](sql/joins/README.md#full).

<a id="fulltext-mysql"></a>

#### FULLTEXT (MySQL)

Buscar texto usando índices de texto completo.

**Consultar:** [MySQL - consultas: FULLTEXT - busca textual nativa](mysql-queries.md#fulltext) · [Sphinx Search: SphinxQL x MySQL FULLTEXT](sphinx.md#mysql).

<a id="funcoes-caracteres-oracle"></a>

#### Funções de caracteres (Oracle)

Transformar, medir, preencher e substituir texto.

**Consultar:** [Oracle - Funções de caracteres (Oracle)](oracle/functions.md#caracteres).

<a id="funcoes-data-oracle"></a>

#### Funções de data (Oracle)

Calcular datas, meses, limites e períodos.

**Consultar:** [Oracle - Funções de data (Oracle)](oracle/functions.md#datas).

<a id="funcoes-numericas-oracle"></a>

#### Funções numéricas (Oracle)

Arredondar, truncar e calcular resto.

**Consultar:** [Oracle - Funções numéricas (Oracle)](oracle/functions.md#numericas).

<a id="funcoes-variadicas-go"></a>

#### Funções variádicas (Go)

Passar quantidade variável de argumentos.

**Consultar:** [Go - fmt: Funções variádicas](../languages/go/standard-library/fmt.md#funções-variádicas).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-g"></a>

### G

<a id="gitignore"></a>

#### .gitignore

Ignorar configuração local, binários e outros arquivos gerados.

**Consultar:** [Go - estrutura de projetos: Preparar .gitignore e a configuração](../languages/go/project-structure.md#gitignore) · [tree: Excluir arquivos ignorados pelo Git](tree.md#excluir-arquivos-ignorados-pelo-git).

<a id="git"></a>

#### Git

Configurar o controle de versão e publicar alterações.

**Consultar:** [Git](git/README.md) · [Git - configuração: Inicializando o repositório](git/setup.md#inicializacao) · [Git - commits: Commit e publicação](git/commit-workflow.md#publicação).

<a id="git-add-staging"></a>

#### git add / staging

Selecionar alterações para o próximo commit.

**Consultar:** [Git - commits: Preparando um commit coeso](git/commit-workflow.md#staging).

<a id="git-diff"></a>

#### git diff

Revisar alterações locais ou preparadas.

**Consultar:** [Git - commits: Antes do staging](git/commit-workflow.md#antes) · [Git - commits: Preparando um commit coeso](git/commit-workflow.md#staging).

<a id="git-init-git-config"></a>

#### git init / git config

Inicializar o repositório e definir identidade.

**Consultar:** [Git - configuração: Inicializando o repositório](git/setup.md#inicializacao) · [Git - configuração: Configurando a identidade](git/setup.md#identidade).

<a id="git-push-origin"></a>

#### git push / origin

Publicar commits no remoto correto.

**Consultar:** [Git - commits: Commit e publicação](git/commit-workflow.md#publicação) · [Git - remotos e tags: Gerenciando remotos](git/remotes-and-tags.md#remotos).

<a id="git-remote"></a>

#### git remote

Gerenciar URLs e repositórios remotos.

**Consultar:** [Git - remotos e tags: Gerenciando remotos](git/remotes-and-tags.md#remotos) · [GitHub - SSH: Alterando a URL do repositório remoto](git/github-ssh.md#remote).

<a id="git-status"></a>

#### git status

Verificar alterações locais, staging e branch.

**Consultar:** [Git - commits: Antes do staging](git/commit-workflow.md#antes) · [Git - commits: Commit e publicação](git/commit-workflow.md#publicação).

<a id="git-tag-releases"></a>

#### git tag / releases

Identificar e distribuir versões do projeto.

**Consultar:** [Git - releases: Criar e publicar uma tag](git/releases.md#tag) · [Git - releases: Criar release em rascunho](git/releases.md#release) · [Git - remotos e tags: Publicação e consulta por tag](git/remotes-and-tags.md#versões).

<a id="github-ssh"></a>

#### GitHub (SSH)

Autenticar a conexão do Git com chaves SSH.

**Consultar:** [GitHub - SSH: Preparando a chave SSH no Linux ou WSL](git/github-ssh.md#chave) · [GitHub - SSH: Alterando a URL do repositório remoto](git/github-ssh.md#remote).

<a id="go-golang"></a>

#### Go (Golang)

Características, instalação, comandos, módulos e pacotes.

**Consultar:** [Go](../languages/go/go.md).

<a id="go-build"></a>

#### go build

Compilar a aplicação Go.

**Consultar:** [Go - compilação: Compilação simples](../languages/go/build.md#compilação).

<a id="go-mod-init-tidy"></a>

#### go mod init / tidy

Criar módulo e organizar dependências.

**Consultar:** [Go - estrutura de projetos: Criar a fundação mínima executável](../languages/go/project-structure.md#fundação) · [Go: Adicionar e organizar dependências](../languages/go/go.md#adicionar-e-organizar-dependências).

<a id="go-run-go-install"></a>

#### go run / go install

Executar e instalar programas Go.

**Consultar:** [Go: Executar, compilar e instalar](../languages/go/go.md#executar-compilar-e-instalar).

<a id="go-test"></a>

#### go test

Executar testes, filtros e opções.

**Consultar:** [Go - testes: Executando testes](../languages/go/testing.md#execução) · [Go - testes: Filtrando testes pelo nome](../languages/go/testing.md#filtros) · [Go - testes: Opções úteis](../languages/go/testing.md#opções).

<a id="gofmt"></a>

#### gofmt

Formatar código Go.

**Consultar:** [Go - estrutura de projetos: Formatar e validar](../languages/go/project-structure.md#validar).

<a id="goprivate"></a>

#### GOPRIVATE

Configurar acesso a módulos Go privados.

**Consultar:** [Go - módulos privados: GOPRIVATE](../languages/go/private-modules.md#goprivate) · [Go - módulos privados: Autenticação por SSH](../languages/go/private-modules.md#ssh).

<a id="grant-revoke-oracle"></a>

#### GRANT / REVOKE (Oracle)

Conceder, consultar e retirar privilégios de objetos.

**Consultar:** [Oracle - GRANT / REVOKE (Oracle)](oracle/privileges.md#grants).

<a id="grep"></a>

#### grep

Localizar linhas por conteúdo e pesquisar arquivos.

**Consultar:** [Linux - texto: grep - localizar linhas por conteúdo](linux/text-tools.md#grep) · [Linux - arquivos: Localizando arquivos e conteúdo](linux/files-and-storage.md#busca).

<a id="group-by-having-oracle"></a>

#### GROUP BY / HAVING (Oracle)

Agrupar linhas e filtrar resultados agregados.

**Consultar:** [Oracle - GROUP BY / HAVING (Oracle)](oracle/queries.md#agregacao).

<a id="group-concat"></a>

#### GROUP_CONCAT

Agregar valores de várias linhas numa string.

**Consultar:** [MySQL - consultas: GROUP_CONCAT - agregar valores em uma string](mysql-queries.md#group-concat).

<a id="grupos-de-captura-regex-sed"></a>

#### Grupos de captura (regex, sed)

Capturar e referenciar partes de uma expressão.

**Consultar:** [Regex: Formatos e grupos de captura](regex.md#formatos) · [Linux - sed: Grupos e referências](linux/sed.md#grupos).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-h"></a>

### H

<a id="hal-hateoas"></a>

#### HAL, HATEOAS

Formatos de hipermídia e nível 3 de Richardson.

**Consultar:** [REST: Formatos de hipermídia](architecture/rest.md#formatos) · [REST: Modelo de maturidade de Richardson](architecture/rest.md#maturidade).

<a id="hash-redis"></a>

#### Hash (Redis)

Armazenar campos e valores agrupados em uma chave.

**Consultar:** [Redis: Hashes e expiração](redis.md#hashes).

<a id="head-tail"></a>

#### head, tail

Exibir primeiras/últimas linhas ou acompanhar um arquivo.

**Consultar:** [Linux - texto: head e tail - início e fim](linux/text-tools.md#head-tail).

<a id="healthcheck-docker-compose"></a>

#### Healthcheck (Docker Compose)

Verificar disponibilidade do banco no exemplo Node.js/MySQL.

**Consultar:** [Docker Compose - exemplos: Node.js e MySQL - healthcheck](docker-compose-examples.md#node-mysql).

<a id="hostname-timezone"></a>

#### Hostname, timezone

Consultar identidade da máquina e fuso horário.

**Consultar:** [Linux - sistema: Hostname, relógio e usuários](linux/system.md#identidade).

<a id="http-metodos-status"></a>

#### HTTP (métodos, status)

Descobrir métodos suportados e entender seu papel no REST.

**Consultar:** [REST: Descoberta dos métodos HTTP](architecture/rest.md#métodos) · [REST: Modelo de maturidade de Richardson](architecture/rest.md#maturidade).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-i"></a>

### I

<a id="imagem-docker"></a>

#### Imagem Docker

Entender, listar, baixar e remover imagens.

**Consultar:** [Docker - conceitos: Imagem, container e camadas](docker-concepts.md#imagem-container) · [Docker: Imagens](docker.md#imagens).

<a id="indice-baseado-em-funcao-oracle"></a>

#### Índice baseado em função (Oracle)

Indexar expressões, inclusive valores nulos mapeados por NVL.

**Consultar:** [Oracle - Índice baseado em função (Oracle)](oracle/ddl.md#indices).

<a id="indice-de-busca-sphinx"></a>

#### Índice de busca (Sphinx)

Gerenciar índices e consultar texto indexado.

**Consultar:** [Sphinx Search: Indexação e administração](sphinx.md#administração) · [Sphinx Search: Consultar um índice de busca](sphinx.md#conexão).

<a id="indices-mysql"></a>

#### Índices MySQL

Consultar índices e investigar planos de execução.

**Consultar:** [MySQL - administração: Planos, índices e manutenção](mysql-admin.md#planos) · [MySQL - consultas: FULLTEXT - busca textual nativa](mysql-queries.md#fulltext).

<a id="inner-join"></a>

#### INNER JOIN

Retornar somente os pares correspondentes.

**Consultar:** [Guia de JOINs - INNER JOIN](sql/joins/README.md#inner).

<a id="innodb"></a>

#### InnoDB

Investigar cache de páginas, espera de locks e memória.

**Consultar:** [MySQL - administração: Buffer pool e timeouts](mysql-admin.md#buffer-pool).

<a id="dml-oracle"></a>

#### INSERT / UPDATE / DELETE (Oracle)

Inserir, modificar ou excluir dados com controle transacional.

**Consultar:** [Oracle - INSERT / UPDATE / DELETE (Oracle)](oracle/transactions.md#insert).

<a id="insert-ignore-insert-select"></a>

#### INSERT IGNORE / INSERT SELECT

Inserir dados de uma consulta e tratar duplicidades conforme o caso.

**Consultar:** [MySQL - consultas: INSERT IGNORE e INSERT ... SELECT](mysql-queries.md#insert-ignore).

<a id="instead-of-oracle"></a>

#### INSTEAD OF (Oracle)

Redefinir uma operação DML em uma view mediante trigger.

**Consultar:** [Oracle - INSTEAD OF (Oracle)](oracle/ddl.md#triggers).

<a id="integracao-cliente-servidor-go"></a>

#### Integração cliente-servidor (Go)

Consultar o projeto de estudo com persistência e timeouts.

**Consultar:** [Projetos: Client Server API](../projects/README.md#client-server-api).

<a id="interface-dependencias"></a>

#### Interface (dependências)

Separar contrato da implementação concreta.

**Consultar:** [Arquitetura em camadas: Regra de dependências](architecture/layered-architecture.md#dependências).

<a id="ip-endereco-rota-portas"></a>

#### IP (endereço, rota, portas)

Inspecionar interfaces, conexões e roteamento.

**Consultar:** [Linux - redes: Endereços, rotas, portas e vizinhos](linux/network.md#diagnóstico) · [Docker: Descobrindo o ip de um container](docker.md#descobrindo-o-ip-de-um-container).

<a id="iso-8859-1-utf-8"></a>

#### ISO-8859-1, UTF-8

Entender e converter codificações de texto no PHP.

**Consultar:** [PHP - encoding: UTF-8 e ISO-8859-1](../languages/php/encoding.md#conceitos) · [PHP - encoding: Conversões com mbstring e iconv](../languages/php/encoding.md#conversões).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-j"></a>

### J

<a id="java-docker"></a>

#### Java (Docker)

Construir imagem Java e investigar aplicação em execução.

**Consultar:** [Dockerfile: Java](dockerfile.md#java) · [Docker: Diagnóstico de aplicações Java](docker.md#diagnóstico-de-aplicações-java).

<a id="join-guia-visual"></a>

#### JOIN (guia visual)

Escolher o tipo de junção por diagramas e exemplos de resultados.

**Consultar:** [Guia de JOINs - JOIN (guia visual)](sql/joins/README.md).

<a id="joins-oracle"></a>

#### JOIN, INNER, LEFT, RIGHT, FULL, CROSS (Oracle)

Combinar tabelas com junções internas, externas e cruzadas.

**Consultar:** [Oracle - JOIN, INNER, LEFT, RIGHT, FULL, CROSS (Oracle)](oracle/queries.md#joins).

<a id="journalctl"></a>

#### journalctl

Consultar logs do systemd.

**Consultar:** [Linux - serviços e logs: Inspeção de logs](linux/services-and-logs.md#logs).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-k"></a>

### K

<a id="kill-ps-pgrep-free"></a>

#### kill, ps, pgrep, free

Identificar processos, memória e terminar um processo.

**Consultar:** [Linux - sistema: Processos e memória](linux/system.md#processos).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-l"></a>

### L

<a id="laravel-docker"></a>

#### Laravel (Docker)

Construir aplicações Laravel com Nginx e PHP-FPM.

**Consultar:** [Dockerfile: Laravel](dockerfile.md#laravel) · [Dockerfile: Laravel com Nginx e PHP-FPM (multi-stage)](dockerfile.md#laravel-com-nginx-e-php-fpm-multi-stage) · [Docker Compose - exemplos: Laravel e Nginx - construção local](docker-compose-examples.md#build).

<a id="lazy-loading"></a>

#### Lazy Loading

Instanciar uma dependência somente quando necessário.

**Consultar:** [PHP - Lazy Loading: Lazy Loading](../languages/php/patterns/lazy-loading.md#lazy-loading) · [PHP - Lazy Loading: Resolução das dependências](../languages/php/patterns/lazy-loading.md#resolução).

<a id="left-join"></a>

#### LEFT JOIN

Preservar todas as linhas de A, com B quando houver par.

**Consultar:** [Guia de JOINs - LEFT JOIN](sql/joins/README.md#left).

<a id="len-go"></a>

#### len (Go)

Consultar tamanho de array ou comprimento de slice.

**Consultar:** [Go - array: Exibindo o tamanho de um array](../languages/go/array.md#exibindo-o-tamanho-de-um-array) · [Go - slice: Len e Cap](../languages/go/slice.md#len-e-cap).

<a id="less"></a>

#### less

Ler arquivos longos paginados e buscar texto.

**Consultar:** [Linux - texto: less - visualizar por páginas](linux/text-tools.md#less).

<a id="like-escape-oracle"></a>

#### LIKE / ESCAPE (Oracle)

Pesquisar padrões e caracteres literais, combinando filtros.

**Consultar:** [Oracle - LIKE / ESCAPE (Oracle)](oracle/queries.md#filtros).

<a id="linux"></a>

#### Linux

Consultar os guias de sistema, arquivos, redes e serviços.

**Consultar:** [Linux](linux/README.md).

<a id="logrotate"></a>

#### logrotate

Rotacionar e manter logs.

**Consultar:** [Linux - serviços e logs: Rotação e retenção](linux/services-and-logs.md#retenção).

<a id="logs"></a>

#### Logs

Investigar eventos do sistema, aplicação web, containers, banco e e-mail.

**Consultar:** [Linux - serviços e logs: Inspeção de logs](linux/services-and-logs.md#logs) · [Apache e Nginx: Logs e diagnóstico](web-servers.md#logs) · [Docker: Logs](docker.md#logs) · [MySQL - administração: Logs e diagnóstico temporário](mysql-admin.md#logs) · [Postfix: Logs e configuração](postfix.md#logs).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-m"></a>

### M

<a id="make-slice-go"></a>

#### make (slice Go)

Criar slice e pré-alocar memória.

**Consultar:** [Go - slice: Declarando um slice](../languages/go/slice.md#declarando-um-slice) · [Go - slice: Pré-alocando memória](../languages/go/slice.md#pré-alocando-memória).

<a id="man-help-apropos-whatis"></a>

#### man, help, apropos, whatis

Consultar ajuda e manuais de comandos.

**Consultar:** [Linux - sistema: Identificação e ajuda](linux/system.md#info).

<a id="markdown"></a>

#### Markdown

Sintaxe, exemplos de formatação, links, imagens e tabelas.

**Consultar:** [Markdown](markdown.md).

<a id="mascaras-oracle"></a>

#### Máscaras de data e número (Oracle)

Formatar valores com FM, FX, NLS e modelos de conversão.

**Consultar:** [Oracle - Máscaras de data e número (Oracle)](oracle/functions.md#conversao).

<a id="media-queries"></a>

#### Media queries

Ajustar estilos de acordo com a largura da tela.

**Consultar:** [Bootstrap: Media queries e espaçamento](bootstrap-breakpoints.md#css).

<a id="memoria-linux-docker"></a>

#### Memória (Linux, Docker)

Monitorar memória, processos e limites dos containers.

**Consultar:** [Linux - sistema: Processos e memória](linux/system.md#processos) · [Docker: Limites de CPU e memória](docker.md#limites-de-cpu-e-memória) · [Linux - diagnóstico: Recursos e processos](linux/performance-troubleshooting.md#recursos).

<a id="merge-oracle"></a>

#### MERGE (Oracle)

Inserir ou atualizar registros de acordo com correspondência.

**Consultar:** [Oracle - MERGE (Oracle)](oracle/transactions.md#merge).

<a id="mkdir-touch"></a>

#### mkdir, touch

Criar diretórios e arquivos.

**Consultar:** [Linux - arquivos: Criar diretórios e arquivos](linux/files-and-storage.md#criação).

<a id="modelo-de-richardson"></a>

#### Modelo de Richardson

Níveis de maturidade de APIs REST.

**Consultar:** [REST: Modelo de maturidade de Richardson](architecture/rest.md#maturidade).

<a id="modulos-e-pacotes-go"></a>

#### Módulos e pacotes Go

Distinguir módulo e pacote e gerenciar dependências.

**Consultar:** [Go: Diferença entre módulo e pacote](../languages/go/go.md#diferença-entre-módulo-e-pacote) · [Go: Módulos e Pacotes](../languages/go/go.md#módulos-e-pacotes).

<a id="multi-stage-build"></a>

#### Multi-stage build

Construir em estágios para separar build e execução.

**Consultar:** [Dockerfile: Dockerfile multi-stage](dockerfile.md#dockerfile-multi-stage).

<a id="mysql"></a>

#### MySQL

Cliente SQL, administração e consultas.

**Consultar:** [MySQL - cliente](mysql.md) · [MySQL - administração](mysql-admin.md) · [MySQL - consultas](mysql-queries.md).

<a id="mysql-config-editor"></a>

#### mysql_config_editor

Armazenar parâmetros de conexão em login paths.

**Consultar:** [MySQL - administração: Conexão e mysql_config_editor](mysql-admin.md#autenticação).

<a id="mysqladmin-processlist"></a>

#### mysqladmin / processlist

Consultar sessões e métricas do servidor.

**Consultar:** [MySQL - administração: Monitoramento e sessões](mysql-admin.md#monitoramento).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-n"></a>

### N

<a id="namespaces"></a>

#### Namespaces

Isolar a visão dos recursos de um processo em container Linux.

**Consultar:** [Docker - conceitos: Como funcionam os containers](docker-concepts.md#containers-linux).

<a id="natural-join-using"></a>

#### NATURAL JOIN / USING

Comparar junções por nomes compartilhados com JOIN ON explícito.

**Consultar:** [Guia de JOINs - NATURAL JOIN / USING](sql/joins/oracle.md#ansi).

<a id="negociacao-de-conteudo"></a>

#### Negociação de conteúdo

Usar Accept e Content-Type em HTTP.

**Consultar:** [REST: Negociação de conteúdo](architecture/rest.md#negociação).

<a id="network-docker-bridge-host"></a>

#### Network Docker (bridge, host)

Escolher e gerenciar redes dos containers.

**Consultar:** [Docker: Tipos de networks](docker.md#tipos-de-networks) · [Docker: Networks](docker.md#networks).

<a id="nginx"></a>

#### Nginx

Inspecionar servidor, logs e proxy reverso.

**Consultar:** [Apache e Nginx: Inspeção e recarga](web-servers.md#serviços) · [Apache e Nginx: Logs e diagnóstico](web-servers.md#logs) · [Dockerfile: Laravel utilizando Nginx como Proxy Reverso](dockerfile.md#laravel-utilizando-nginx-como-proxy-reverso).

<a id="ngrok"></a>

#### ngrok

Expor temporariamente um serviço local para teste de webhooks.

**Consultar:** [ngrok: Abrir e encerrar um túnel](ngrok.md#uso) · [ngrok: Cuidados com exposição](ngrok.md#segurança).

<a id="node-js-docker"></a>

#### Node.js (Docker)

Exemplo de imagem Node.js e Compose com MySQL.

**Consultar:** [Dockerfile: Node](dockerfile.md#node) · [Docker Compose - exemplos: Node.js e MySQL - healthcheck](docker-compose-examples.md#node-mysql).

<a id="normalizacao-oracle"></a>

#### Normalização (modelo relacional)

Compreender primeira, segunda e terceira formas normais.

**Consultar:** [Oracle - Normalização (modelo relacional)](oracle/fundamentals.md#relacional).

<a id="null-em-join"></a>

#### NULL em JOIN

Entender a lógica de correspondência de chaves nulas e testar ausência corretamente.

**Consultar:** [Guia de JOINs - NULL em JOIN](sql/joins/pitfalls.md#nulos).

<a id="nulls-first-last-oracle"></a>

#### NULLS FIRST / NULLS LAST (Oracle)

Controlar posição de valores nulos na ordenação.

**Consultar:** [Oracle - NULLS FIRST / NULLS LAST (Oracle)](oracle/queries.md#ordenacao).

<a id="nvl-coalesce-oracle"></a>

#### NVL, NVL2, NULLIF, COALESCE (Oracle)

Tratar ausência de valor e selecionar alternativas.

**Consultar:** [Oracle - NVL, NVL2, NULLIF, COALESCE (Oracle)](oracle/functions.md#nulos).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-o"></a>

### O

<a id="on-where-join"></a>

#### ON versus WHERE (OUTER JOIN)

Distinguir condição de correspondência de filtro do resultado.

**Consultar:** [Guia de JOINs - ON versus WHERE (OUTER JOIN)](sql/joins/pitfalls.md#on-where).

<a id="openssl"></a>

#### OpenSSL

Inspecionar e verificar certificados e conexões TLS.

**Consultar:** [OpenSSL: Consultar versão e certificados](openssl.md#diagnóstico) · [OpenSSL: Verificar um servidor TLS](openssl.md#verificação).

<a id="oracle-database"></a>

#### Oracle Database

Consultar modelos SQL/PLSQL de objetos, privilégios e funções.

**Consultar:** [Oracle - Oracle Database](oracle/README.md).

<a id="order-by-oracle"></a>

#### ORDER BY (Oracle)

Ordenar resultados, incluindo critérios de desempate.

**Consultar:** [Oracle - ORDER BY (Oracle)](oracle/queries.md#ordenacao).

<a id="outer-join-legado-oracle"></a>

#### Outer join legado (+)

Interpretar a sintaxe antiga e converter para ANSI JOIN.

**Consultar:** [Oracle - Outer join legado (+)](oracle/queries.md#outer-legado).

<a id="overlayfs"></a>

#### OverlayFS

Sistema de arquivos em camadas usado em containers Linux.

**Consultar:** [Docker - conceitos: Como funcionam os containers](docker-concepts.md#containers-linux) · [Docker - conceitos: Imagem, container e camadas](docker-concepts.md#imagem-container).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-p"></a>

### P

<a id="path"></a>

#### PATH

Definir locais de busca de executáveis.

**Consultar:** [Bash: PATH - localização de executáveis](bash.md#path).

<a id="persistencia-de-dados-docker"></a>

#### Persistência de dados Docker

Entender quando dados sobrevivem à recriação de containers.

**Consultar:** [Docker - conceitos: Ciclo de vida e persistência](docker-concepts.md#persistencia) · [Docker: Volumes](docker.md#volumes).

<a id="php"></a>

#### PHP

Documentação de configuração, encoding e padrões.

**Consultar:** [PHP](../languages/php/php.md).

<a id="php-fpm"></a>

#### PHP-FPM

Executar PHP por FastCGI com Nginx.

**Consultar:** [Dockerfile: Laravel com Nginx e PHP-FPM (multi-stage)](dockerfile.md#laravel-com-nginx-e-php-fpm-multi-stage).

<a id="php-ini"></a>

#### php.ini

Localizar arquivo de configuração, revisar diretivas e sessões.

**Consultar:** [PHP - configuração: Identificar a configuração carregada](../languages/php/configuration.md#localização) · [PHP - configuração: Timezone, upload e execução](../languages/php/configuration.md#diretivas) · [PHP - configuração: Cookies de sessão](../languages/php/configuration.md#sessões).

<a id="pool-de-conexoes-go-sql-db"></a>

#### Pool de conexões (Go, sql.DB)

Reutilização, dimensionamento e monitoramento de conexões SQL.

**Consultar:** [Go - database/sql: O que é *sql.DB](../languages/go/database-sql.md#pool) · [Go - database/sql: Dimensionar e monitorar o pool](../languages/go/database-sql.md#ajustes).

<a id="portas-linux-e-docker"></a>

#### Portas (Linux e Docker)

Consultar portas abertas e publicar portas de container.

**Consultar:** [Linux - redes: Endereços, rotas, portas e vizinhos](linux/network.md#diagnóstico) · [Docker: Publicando portas no host](docker.md#publicando-portas-no-host).

<a id="postfix"></a>

#### Postfix

Investigar envio de e-mail, DNS, filas e logs.

**Consultar:** [Postfix: DNS e conexão SMTP](postfix.md#dns) · [Postfix: Inspecionar e processar a fila](postfix.md#filas) · [Postfix: Logs e configuração](postfix.md#logs).

<a id="pre-alocacao-de-slices"></a>

#### Pré-alocação de slices

Reservar capacidade para reduzir realocações.

**Consultar:** [Go - slice: Pré-alocando memória](../languages/go/slice.md#pré-alocando-memória).

<a id="primary-key-foreign-key-oracle"></a>

#### Primary key / Foreign key (Oracle)

Definir chaves primárias e relacionamentos referenciais.

**Consultar:** [Oracle - Primary key / Foreign key (Oracle)](oracle/ddl.md#constraints).

<a id="projetos-go-estrutura-cmd-internal"></a>

#### Projetos Go (estrutura, cmd, internal)

Organizar e iniciar projetos de acordo com o tamanho.

**Consultar:** [Go - estrutura de projetos: Escolher uma estrutura proporcional](../languages/go/project-structure.md#escolha) · [Go - estrutura de projetos: Criar a fundação mínima executável](../languages/go/project-structure.md#fundação).

<a id="proxy-reverso"></a>

#### Proxy reverso

Encaminhar requisições HTTP pelo Nginx.

**Consultar:** [Dockerfile: Laravel utilizando Nginx como Proxy Reverso](dockerfile.md#laravel-utilizando-nginx-como-proxy-reverso).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-r"></a>

### R

<a id="raw-strings-go"></a>

#### Raw strings (Go)

Usar literais de string com crases.

**Consultar:** [Go - fmt: Raw Strings](../languages/go/standard-library/fmt.md#raw-strings).

<a id="redirecionamento-stdin-stdout-stderr"></a>

#### Redirecionamento, stdin, stdout, stderr

Direcionar a entrada e saídas do shell.

**Consultar:** [Bash: Entrada, saída e redirecionamento](bash.md#redirecionamento).

<a id="redis"></a>

#### Redis

Banco em memória e comandos por estrutura de dados.

**Consultar:** [Redis: Conceitos e ambiente de testes](redis.md#conceitos).

<a id="regexp-substr-oracle"></a>

#### REGEXP_SUBSTR (Oracle)

Extrair campos delimitados preservando posições de campos vazios.

**Consultar:** [Oracle - REGEXP_SUBSTR (Oracle)](oracle/functions.md#regexp-substr).

<a id="release-github"></a>

#### Release (GitHub)

Preparar e distribuir uma versão do projeto.

**Consultar:** [Git - releases: Criar release em rascunho](git/releases.md#release) · [Git - releases: Gerar e validar checksum](git/releases.md#checksum).

<a id="replicacao-mysql"></a>

#### Replicação MySQL

Consultar status do source, réplica e binary logs.

**Consultar:** [MySQL - administração: Replicação e binary logs](mysql-admin.md#replicação).

<a id="repositorio-bare-git"></a>

#### Repositório bare (Git)

Entender repositórios sem árvore de trabalho.

**Consultar:** [Git - remotos e tags: Repositório bare](git/remotes-and-tags.md#bare).

<a id="repository-padrao"></a>

#### Repository (padrão)

Usar contrato de persistência sem acoplar o domínio ao banco.

**Consultar:** [Arquitetura em camadas: Regra de dependências](architecture/layered-architecture.md#dependências).

<a id="rest"></a>

#### REST

Referência de REST, restrições, maturidade e representações.

**Consultar:** [REST](architecture/rest.md).

<a id="right-join"></a>

#### RIGHT JOIN

Preservar todas as linhas de B, com A quando houver par.

**Consultar:** [Guia de JOINs - RIGHT JOIN](sql/joins/README.md#right).

<a id="round-trunc-mod-oracle"></a>

#### ROUND / TRUNC / MOD (Oracle)

Aplicar arredondamento, truncamento e resto.

**Consultar:** [Oracle - ROUND / TRUNC / MOD (Oracle)](oracle/functions.md#numericas).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-s"></a>

### S

<a id="sed"></a>

#### sed

Substituir texto, usar grupos e editar arquivos.

**Consultar:** [Linux - sed: Substituição e visualização](linux/sed.md#substituição) · [Linux - sed: Grupos e referências](linux/sed.md#grupos) · [Linux - sed: Editar arquivos com segurança](linux/sed.md#arquivos).

<a id="segredos-docker-e-git"></a>

#### Segredos (Docker e Git)

Evitar versionar credenciais e incluir segredos na imagem.

**Consultar:** [Docker - segurança: Credenciais e dados sensíveis](docker-security.md#segredos) · [Git - commits: Preparando um commit coeso](git/commit-workflow.md#staging).

<a id="select-distinct-oracle"></a>

#### SELECT / DISTINCT (Oracle)

Consultar dados e eliminar duplicatas na projeção.

**Consultar:** [Oracle - SELECT / DISTINCT (Oracle)](oracle/queries.md#select).

<a id="self-join"></a>

#### SELF JOIN

Relacionar uma tabela com ela mesma usando aliases.

**Consultar:** [Guia de JOINs - SELF JOIN](sql/joins/pitfalls.md#self).

<a id="senha-passwd"></a>

#### Senha (passwd)

Alterar a senha da própria conta Linux.

**Consultar:** [Linux - sistema: Consultar usuários e alterar senha](linux/system.md#usuários).

<a id="sequence-oracle"></a>

#### Sequence, NEXTVAL e CURRVAL (Oracle)

Gerar identificadores com uma sequence e consultar seu valor.

**Consultar:** [Oracle - Sequence, NEXTVAL e CURRVAL (Oracle)](oracle/ddl.md#sequences).

<a id="servicos-systemctl-systemd"></a>

#### Serviços (systemctl, systemd)

Consultar status, iniciar, parar e recarregar serviços.

**Consultar:** [Linux - serviços e logs: Gerenciando serviços](linux/services-and-logs.md#systemd) · [Apache e Nginx: Inspeção e recarga](web-servers.md#serviços).

<a id="set-unused-oracle"></a>

#### SET UNUSED (Oracle)

Tornar coluna inacessível e programar sua remoção física.

**Consultar:** [Oracle - SET UNUSED (Oracle)](oracle/ddl.md#colunas).

<a id="sftp"></a>

#### SFTP

Transferir arquivos via SSH e configurar conta restrita.

**Consultar:** [Linux - SFTP: Conexão e transferência](linux/sftp.md#cliente) · [Linux - SFTP: Conta restrita a SFTP - exemplo Debian/Ubuntu](linux/sftp.md#restrito).

<a id="sinonimo-oracle"></a>

#### Sinônimo (Oracle)

Criar nome alternativo privado ou público para um objeto.

**Consultar:** [Oracle - Sinônimo (Oracle)](oracle/ddl.md#sinonimos).

<a id="sistemas-de-arquivos"></a>

#### Sistemas de arquivos

Consultar discos, uso e pontos de montagem.

**Consultar:** [Linux - arquivos: Espaço em disco e sistemas de arquivos](linux/files-and-storage.md#discos).

<a id="slice-go"></a>

#### Slice (Go)

Estrutura de tamanho dinâmico com comprimento, capacidade e memória compartilhada.

**Consultar:** [Go - slice: O que é um Slice?](../languages/go/slice.md#o-que-é-um-slice) · [Go - slice: Compartilhamento de memória](../languages/go/slice.md#compartilhamento-de-memória) · [Go - slice: Len e Cap](../languages/go/slice.md#len-e-cap).

<a id="smtp"></a>

#### SMTP

Diagnóstico de conexão de e-mail no Postfix.

**Consultar:** [Postfix: DNS e conexão SMTP](postfix.md#dns).

<a id="somente-a-b-join"></a>

#### Somente A ou somente B (JOIN)

Localizar chaves sem correspondência em ambos os lados.

**Consultar:** [Guia de JOINs - Somente A ou somente B (JOIN)](sql/joins/README.md#exclusive).

<a id="sort"></a>

#### sort

Ordenar linhas de arquivos texto.

**Consultar:** [Linux - texto: sort - ordenar linhas](linux/text-tools.md#sort).

<a id="sorted-sets-zset-redis"></a>

#### Sorted sets (ZSET, Redis)

Ordenar elementos por pontuação e criar rankings.

**Consultar:** [Redis: Sorted sets - rankings](redis.md#ranking).

<a id="sparse-checkout-git"></a>

#### Sparse checkout (Git)

Copiar somente parte de um repositório.

**Consultar:** [Git - clonagem: Copiar somente uma pasta de um repositório](git/clone.md#pasta).

<a id="sphinx-search-sphinxql"></a>

#### Sphinx Search / SphinxQL

Consultar índices textuais e compará-los com FULLTEXT.

**Consultar:** [Sphinx Search: Consultar um índice de busca](sphinx.md#conexão) · [Sphinx Search: Indexação e administração](sphinx.md#administração) · [Sphinx Search: SphinxQL x MySQL FULLTEXT](sphinx.md#mysql).

<a id="sql-consultas"></a>

#### SQL (consultas)

Técnicas de agregação, comparação, inserção, hierarquia e busca textual.

**Consultar:** [MySQL - consultas](mysql-queries.md).

<a id="sqlplus-oracle"></a>

#### SQL*Plus, DEFINE e VERIFY

Usar o cliente e distinguir substituição de bind variables.

**Consultar:** [Oracle - SQL*Plus, DEFINE e VERIFY](oracle/fundamentals.md#substituicao).

<a id="ssh"></a>

#### SSH

Autenticação por chaves e configuração de conexões seguras.

**Consultar:** [SSH: Conceitos](ssh-keys.md#conceitos) · [SSH: Fluxo completo](ssh-keys.md#fluxo-completo) · [GitHub - SSH: Preparando a chave SSH no Linux ou WSL](git/github-ssh.md#chave).

<a id="ssh-config"></a>

#### SSH config

Organizar parâmetros de conexões SSH.

**Consultar:** [SSH: Arquivo config](ssh-keys.md#arquivo-config).

<a id="ssh-known-hosts"></a>

#### SSH known_hosts

Verificar a identidade do servidor e chaves conhecidas.

**Consultar:** [SSH: Arquivo known_hosts](ssh-keys.md#arquivo-known_hosts) · [Git - remotos e tags: Verificação de identidade do servidor SSH](git/remotes-and-tags.md#host).

<a id="ssh-keygen-ssh-copy-id"></a>

#### ssh-keygen / ssh-copy-id

Gerar e instalar chaves públicas do SSH.

**Consultar:** [SSH: Gerando um novo par de chaves](ssh-keys.md#gerando-um-novo-par-de-chaves) · [SSH: Copiando a chave pública para o servidor](ssh-keys.md#copiando-a-chave-pública-para-o-servidor).

<a id="strace"></a>

#### strace

Investigar chamadas de sistema de processos em execução.

**Consultar:** [Linux - diagnóstico: strace - chamadas de sistema](linux/performance-troubleshooting.md#strace).

<a id="strings-e-chaves-redis"></a>

#### Strings e chaves (Redis)

Armazenar, recuperar e listar valores.

**Consultar:** [Redis: Strings, chaves e consulta](redis.md#strings).

<a id="subconsultas-oracle"></a>

#### Subconsultas (Oracle)

Usar subconsultas escalares, correlatas e de múltiplas linhas.

**Consultar:** [Oracle - Subconsultas (Oracle)](oracle/queries.md#subconsultas).

<a id="subshell"></a>

#### Subshell

Limitar variáveis e alterações de ambiente a uma execução.

**Consultar:** [Bash: Limitar o ambiente a uma execução](bash.md#subshell).

<a id="substr-instr-oracle"></a>

#### SUBSTR e INSTR (Oracle)

Localizar delimitadores e extrair substrings sem expressão regular.

**Consultar:** [Oracle - SUBSTR e INSTR (Oracle)](oracle/functions.md#substr-instr).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-t"></a>

### T

<a id="tabela-temporaria-oracle"></a>

#### Tabela temporária (Oracle)

Criar tabela temporária global e escolher duração dos dados.

**Consultar:** [Oracle - Tabela temporária (Oracle)](oracle/ddl.md#tabelas).

<a id="tags-docker"></a>

#### Tags Docker

Identificar versões de imagens.

**Consultar:** [Dockerfile: Adicionando tags](dockerfile.md#adicionando-tags) · [Docker - conceitos: Registries, repositórios e tags](docker-concepts.md#registry).

<a id="testes-de-integracao"></a>

#### Testes de integração

Executar verificações que dependem de recursos externos.

**Consultar:** [Go - testes: Testes de integração](../languages/go/testing.md#integração).

<a id="testes-go-race-cover-cache"></a>

#### Testes Go (race, cover, cache)

Executar testes com opções de detecção de corrida e cobertura.

**Consultar:** [Go - testes: Opções úteis](../languages/go/testing.md#opções).

<a id="time"></a>

#### time

Medir duração de execução de comandos.

**Consultar:** [Bash: Medir tempo com time](bash.md#time).

<a id="timeouts-mysql"></a>

#### Timeouts MySQL

Investigar tempo de espera em locks e limitação de consultas.

**Consultar:** [MySQL - administração: Buffer pool e timeouts](mysql-admin.md#buffer-pool).

<a id="timezone-php-linux-mysql"></a>

#### Timezone (PHP, Linux, MySQL)

Consultar e configurar fusos horários nos ambientes.

**Consultar:** [PHP - configuração: Timezone, upload e execução](../languages/php/configuration.md#diretivas) · [Linux - sistema: Hostname, relógio e usuários](linux/system.md#identidade) · [MySQL - administração: Metadados, tamanho e configurações](mysql-admin.md#inventário).

<a id="tipos-dados-oracle"></a>

#### Tipos de dados (Oracle)

Consultar precisão, escala, texto, data, timestamp e intervalos.

**Consultar:** [Oracle - Tipos de dados (Oracle)](oracle/fundamentals.md#tipos).

<a id="to-char-date-number-oracle"></a>

#### TO_CHAR / TO_DATE / TO_NUMBER (Oracle)

Converter valores usando máscaras explícitas.

**Consultar:** [Oracle - TO_CHAR / TO_DATE / TO_NUMBER (Oracle)](oracle/functions.md#conversao).

<a id="tree"></a>

#### tree

Exibir árvore de diretórios, excluir padrões e exportar.

**Consultar:** [tree: Exibindo a estrutura de diretórios](tree.md#estrutura) · [tree: Ignorando arquivos e diretórios](tree.md#ignorando) · [tree: Exportando a estrutura](tree.md#exportando).

<a id="trigger-oracle"></a>

#### Trigger (Oracle)

Gerar valores na inserção ou implementar operações DML na view.

**Consultar:** [Oracle - Trigger (Oracle)](oracle/ddl.md#triggers).

<a id="trivy"></a>

#### Trivy

Analisar vulnerabilidades em imagens Docker.

**Consultar:** [Docker - segurança: Analisando vulnerabilidades com Trivy](docker-security.md#trivy).

<a id="tuning-mysql"></a>

#### Tuning MySQL

Investigar métricas, índices, memória e gargalos.

**Consultar:** [MySQL - administração: Tuning e ferramentas de diagnóstico](mysql-admin.md#tuning) · [MySQL - administração: Planos, índices e manutenção](mysql-admin.md#planos) · [MySQL - administração: Buffer pool e timeouts](mysql-admin.md#buffer-pool).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-u"></a>

### U

<a id="operadores-conjunto-oracle"></a>

#### UNION, UNION ALL, INTERSECT, MINUS (Oracle)

Combinar conjuntos e distinguir duplicidade e diferença.

**Consultar:** [Oracle - UNION, UNION ALL, INTERSECT, MINUS (Oracle)](oracle/queries.md#conjuntos).

<a id="update-alternatives"></a>

#### update-alternatives

Gerenciar alternativas de executáveis no Linux.

**Consultar:** [Linux - alternativas: Consultar e selecionar](linux/update-alternatives.md#comandos) · [Linux - alternativas: Registrar e remover alternativas](linux/update-alternatives.md#registro).

<a id="upload-php"></a>

#### Upload (PHP)

Revisar limites de upload nas diretivas PHP.

**Consultar:** [PHP - configuração: Timezone, upload e execução](../languages/php/configuration.md#diretivas).

<a id="usuarios-linux-id-getent-passwd"></a>

#### Usuários Linux (id, getent, passwd)

Consultar contas e alterar senha.

**Consultar:** [Linux - sistema: Hostname, relógio e usuários](linux/system.md#identidade) · [Linux - sistema: Consultar usuários e alterar senha](linux/system.md#usuários).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-v"></a>

### V

<a id="bind-variables-oracle"></a>

#### Variáveis de bind (Oracle)

Distinguir parâmetros ligados ao driver e substituição do cliente.

**Consultar:** [Oracle - Variáveis de bind (Oracle)](oracle/fundamentals.md#substituicao).

<a id="variaveis-do-shell"></a>

#### Variáveis do shell

Distinguir variáveis locais e exportadas.

**Consultar:** [Bash: Variáveis do shell e do ambiente](bash.md#ambiente).

<a id="vendoring-go"></a>

#### Vendoring (Go)

Copiar dependências para vendor e construir com módulos privados.

**Consultar:** [Go - módulos privados: Vendoring](../languages/go/private-modules.md#vendoring).

<a id="view-oracle"></a>

#### View (Oracle)

Criar e substituir consultas nomeadas.

**Consultar:** [Oracle - View (Oracle)](oracle/ddl.md#views).

<a id="volumes-docker"></a>

#### Volumes Docker

Persistir dados fora da camada gravável do container.

**Consultar:** [Docker: Volumes](docker.md#volumes) · [Docker - conceitos: Ciclo de vida e persistência](docker-concepts.md#persistencia) · [Docker Compose - exemplos: WordPress e MySQL - volumes](docker-compose-examples.md#wordpress).

<a id="vs-code"></a>

#### VS Code

Desenvolver remotamente e organizar o Explorer.

**Consultar:** [VS Code: Desenvolvimento remoto](vscode.md#remoto) · [VS Code: Ocultando arquivos no Explorer](vscode.md#explorer).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="letra-w"></a>

### W

<a id="webhooks"></a>

#### Webhooks

Testar notificações HTTP de serviços externos localmente com ngrok.

**Consultar:** [ngrok: Quando utilizar](ngrok.md#fluxo) · [ngrok: Abrir e encerrar um túnel](ngrok.md#uso).

<a id="where-in-between-oracle"></a>

#### WHERE / IN / BETWEEN (Oracle)

Filtrar linhas e considerar lógica de três valores.

**Consultar:** [Oracle - WHERE / IN / BETWEEN (Oracle)](oracle/queries.md#filtros).

<a id="wordpress-e-mysql-compose"></a>

#### WordPress e MySQL (Compose)

Exemplo de serviços com persistência por volumes.

**Consultar:** [Docker Compose - exemplos: WordPress e MySQL - volumes](docker-compose-examples.md#wordpress).

<a id="wsl-limites-de-recursos"></a>

#### WSL (limites de recursos)

Limitar recursos da máquina usados pelo WSL.

**Consultar:** [WSL: Limitando recursos da máquina principal](wsl.md#limitando-recursos-da-máquina-principal).

<a id="wsl-windows-subsystem-for-linux"></a>

#### WSL (Windows Subsystem for Linux)

Gerenciar distribuições, versões e recursos.

**Consultar:** [WSL](wsl.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="cobertura-e-atualizacao"></a>

## Cobertura e atualização

Este índice reúne os assuntos efetivamente documentados na Base de Conhecimento. Entradas relacionadas podem apontar para a mesma seção quando ela cobre diferentes termos de pesquisa. Não é uma lista de assuntos futuros nem uma duplicação da documentação.

Ao adicionar ou atualizar documentos:

1. Identifique os conceitos, comandos, sinônimos e objetivos que merecem consulta independente.
2. Prefira links relativos para âncoras explícitas com nomes estáveis; use o documento completo para assuntos abrangentes.
3. Inclua ou atualize entradas em ordem alfabética e os atalhos por objetivo, quando úteis.
4. Revise a existência dos caminhos e âncoras antes de publicar.
5. Use hífen simples (`-`) nos títulos e textos.

Os exemplos executáveis continuam nos respectivos projetos e laboratórios; esta base é a referência conceitual e de consulta.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
