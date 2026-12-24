# Docker — Conceitos e arquitetura

[Base de Conhecimento](../README.md) / Docker — Conceitos e arquitetura

Este guia apresenta o funcionamento do Docker e a relação entre containers, imagens, armazenamento e registries. Complementa os guias de comandos e exemplos práticos da base.

<a id="sumário"></a>
## Sumário

- [Como funcionam os containers](#containers-linux)
- [Arquitetura do Docker Engine](#docker-engine)
- [Imagem, container e camadas](#imagem-container)
- [Do Dockerfile à execução](#build)
- [Ciclo de vida e persistência](#persistencia)
- [Registries, repositórios e tags](#registry)
- [Criando imagens com docker commit](#commit)
- [Referências e próximos passos](#referencias)

<a id="containers-linux"></a>
## Como funcionam os containers

Um container Linux executa processos isolados, utilizando o kernel do ambiente Linux em que o Docker Engine está sendo executado. Diferentemente de uma máquina virtual tradicional, cada container não precisa inicializar seu próprio kernel. No Windows com WSL 2 ou Docker Desktop, os containers Linux usam o kernel do ambiente Linux subjacente, não diretamente o kernel do Windows.

| Mecanismo | Responsabilidade |
| --- | --- |
| Namespaces | Isolam a visão de recursos, como processos (PID), rede e pontos de montagem. |
| Cgroups (control groups) | Contabilizam e permitem limitar o consumo de recursos, como CPU e memória. |
| Sistema de arquivos em camadas | Combina as camadas da imagem com uma camada gravável do container. OverlayFS é uma implementação comum no Linux, mas não a única. |

```mermaid
flowchart TB
    subgraph Host["Host Linux"]
        C1["Container A: processos da aplicação"]
        C2["Container B: processos do banco"]
        NS["Namespaces: isolamento"]
        CG["Cgroups: controle de recursos"]
        K["Kernel Linux compartilhado"]
        C1 --> K
        C2 --> K
        K --- NS
        K --- CG
    end
```

O isolamento não equivale a uma barreira absoluta de segurança: permissões, montagens, configuração do container e atualizações do host também importam.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="docker-engine"></a>
## Arquitetura do Docker Engine

O cliente (`docker`) envia solicitações à API do Docker Engine. O daemon (`dockerd`) gerencia os recursos do host e coordena a execução de containers com o runtime. A construção de imagens normalmente é realizada pelo BuildKit.

```mermaid
flowchart LR
    CLI["Docker CLI"] --> API["Docker Engine / API"]
    API --> C["Containers"]
    API --> V["Volumes"]
    API --> N["Networks"]
    API --> I["Imagens locais"]
    API --> B["Builder / cache de build"]
    I <-->|pull / push| R["Registry"]
    B --> I
```

| Recurso | Finalidade |
| --- | --- |
| Containers | Executar aplicações e serviços. |
| Imagens | Fornecer o ambiente inicial dos containers. |
| Volumes | Armazenar dados independentemente do container. |
| Networks | Permitir comunicação entre containers e outros ambientes. |
| Cache de build | Reaproveitar etapas de construção de imagens; não substitui volumes. |
| Registry | Distribuir e armazenar imagens. |

O cliente pode se comunicar com um daemon local ou remoto. Portanto, o host do Docker não é necessariamente a máquina que executa o comando `docker`.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="imagem-container"></a>
## Imagem, container e camadas

**Imagem** é o artefato que contém arquivos e configurações necessários para iniciar um container. Suas camadas são somente leitura. **Container** é uma instância criada a partir de uma imagem, com configuração própria e, normalmente, uma camada gravável exclusiva.

```mermaid
flowchart BT
    L1["Camada base: somente leitura"] --> L2["Dependências: somente leitura"]
    L2 --> L3["Aplicação: somente leitura"]
    L3 --> WA["Container A: camada gravável"]
    L3 --> WB["Container B: camada gravável"]
```

Containers diferentes podem compartilhar as mesmas camadas de imagem, mantendo suas próprias alterações. Modificar arquivos dentro de um container não altera a imagem original. Em sistemas de arquivos que utilizam copy-on-write, os arquivos alterados passam a ser representados na camada gravável.

Uma imagem identificada pelo conteúdo é imutável, mas uma tag pode ser atualizada para apontar para outra imagem. Containers são descartáveis por projeto, não necessariamente imutáveis por natureza. É possível configurá-los para executar com sistema de arquivos raiz somente leitura, quando apropriado.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="build"></a>
## Do Dockerfile à execução

O Dockerfile registra as instruções para construir uma imagem. Por exemplo, em um contexto contendo apenas este arquivo:

```dockerfile
FROM nginx:alpine
RUN printf 'Docker em funcionamento!\n' > /usr/share/nginx/html/index.html
EXPOSE 80
```

- `FROM`: indica a imagem base.
- `RUN`: executa uma instrução durante o build.
- `EXPOSE`: declara a porta esperada; não publica a porta no host.

```mermaid
flowchart LR
    D["Dockerfile + contexto"] -->|build| I["Imagem"]
    I -->|run| C["Container"]
```

Exemplo local:

```sh
docker build -t exemplo-web:1.0 .
docker run -d --name exemplo-web -p 127.0.0.1:8080:80 exemplo-web:1.0
curl http://127.0.0.1:8080
```

O mapeamento publica a porta 80 do container na porta 8080 do host, limitada à interface de loopback. Escolha outro nome ou porta se já estiverem em uso.

O builder pode reutilizar a imagem base e resultados de etapas anteriores. `--pull` solicita a consulta de versões mais recentes das imagens referenciadas; `--no-cache` impede o reaproveitamento do cache de etapas. São opções independentes.

Veja também o guia de [Dockerfile](dockerfile.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="persistencia"></a>
## Ciclo de vida e persistência

| Operação | Camada gravável | Volume nomeado |
| --- | --- | --- |
| Parar o container (`docker stop`) | Mantida | Mantido |
| Iniciar o mesmo container (`docker start`) | Mantida | Mantido |
| Remover o container (`docker rm`) | Removida | Mantido |
| Criar outro container a partir da mesma imagem | Nova camada | Pode ser reutilizado se montado novamente |

Para dados que devem sobreviver à recriação de um container, utilize:

- **Volume nomeado:** armazenamento cujo gerenciamento é feito pelo Docker.
- **Bind mount:** monta um caminho existente do host do daemon dentro do container.

Em um projeto com PHP e MySQL, por exemplo, a imagem contém o ambiente da aplicação, enquanto o diretório de dados do MySQL (`/var/lib/mysql`) deve ser associado a armazenamento persistente.

```mermaid
flowchart LR
    A["Container MySQL antigo"] --> V["Volume mysql-data"]
    B["Container MySQL recriado"] --> V
```

> [!WARNING]
> Volumes não são backups. Sua remoção explícita ou operações como `docker compose down -v` podem apagar dados que deveriam sobreviver ao container.

Para os comandos de gerenciamento, consulte [Docker](docker.md#volumes) e [Docker Compose](docker-compose.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="registry"></a>
## Registries, repositórios e tags

Um registry é um serviço que armazena e distribui imagens, como Docker Hub, GitHub Container Registry ou um registry privado. Um repositório de imagens agrupa versões de uma imagem.

Exemplo: `docker.io/library/nginx:alpine`.

| Parte | Valor |
| --- | --- |
| Registry | `docker.io` |
| Repositório | `library/nginx` |
| Tag | `alpine` |

- **Tag:** referência por nome, útil para identificar versões; pode ser alterada.
- **Digest:** referência baseada no conteúdo, como `sha256:...`, útil para fixar a identidade de uma imagem.

```mermaid
flowchart LR
    R["Registry"] -->|pull da base| B["Builder"]
    D["Dockerfile"] --> B
    B --> I["Imagem local"]
    I -->|push da imagem construída| R
    R -->|pull| H["Outro host Docker"]
    H -->|run| C["Container"]
```

O fluxo pressupõe que a imagem base precise ser obtida do registry; caso já esteja disponível para o builder, ela pode ser reaproveitada.

```sh
docker pull nginx:alpine
docker build --pull -t exemplo-web:1.0 .
```

Para publicar uma imagem no Docker Hub, substitua `seu-usuario` pelo namespace autorizado e confirme a visibilidade do repositório antes do envio:

```sh
docker login
docker tag exemplo-web:1.0 seu-usuario/exemplo-web:1.0
docker push seu-usuario/exemplo-web:1.0
```

Em outro host autorizado:

```sh
docker pull seu-usuario/exemplo-web:1.0
```

Não inclua credenciais ou arquivos sensíveis nas camadas da imagem.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="commit"></a>
## Criando imagens com docker commit

É possível criar uma nova imagem a partir das alterações de um container existente:

```sh
docker commit exemplo-web exemplo-web:1.1
```

Esse comando incorpora alterações do sistema de arquivos do container à nova imagem; a imagem original permanece inalterada. Os dados de volumes e outros sistemas de arquivos montados não são incluídos.

Use o recurso principalmente para investigações e experimentos pontuais. Para distribuir aplicações, prefira registrar o processo de construção no Dockerfile e versionar os arquivos necessários no Git. Assim, não é preciso depender de alterações manuais dentro de um container.

Para reproduzir a mesma construção com maior previsibilidade, também fixe as versões (ou digests) de imagens base e dependências. Não trate `docker commit` como estratégia de backup.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="referencias"></a>
## Referências e próximos passos

- [Docker Learn — What is a container?](https://docs.docker.com/learn/content/what-is-a-container/)
- [Docker Engine security](https://docs.docker.com/engine/security/)
- [Docker Storage](https://docs.docker.com/engine/storage/)
- [Storage drivers](https://docs.docker.com/engine/storage/drivers/)
- [Dockerfile reference](https://docs.docker.com/reference/dockerfile/)
- [Building best practices](https://docs.docker.com/build/building/best-practices/)
- [docker container commit](https://docs.docker.com/reference/cli/docker/container/commit/)

Documentação complementar nesta base:

- [Docker — comandos](docker.md)
- [Dockerfile — construção e publicação](dockerfile.md)
- [Docker Compose — gerenciamento de aplicações](docker-compose.md)
- [Docker Compose — exemplos práticos](docker-compose-examples.md)
- [Docker — segurança e análise de imagens](docker-security.md)
- [Red Hat — o que é o kernel Linux?](https://www.redhat.com/pt-br/topics/linux/what-is-the-linux-kernel)
- [Referência complementar — redes Docker](https://stack.desenvolvedor.expert/appendix/docker/rede.html)
- [Referência complementar — armazenamento Docker](https://stack.desenvolvedor.expert/appendix/docker/armazenamento.html)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>
