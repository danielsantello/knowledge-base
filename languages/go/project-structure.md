# Go - Estrutura e inicialização de projetos

[Base de Conhecimento](../../README.md) › [Go](go.md)

<a id="sumário"></a>

## Sumário

- [Escolher uma estrutura proporcional](#escolha)
- [Criar a fundação mínima executável](#fundação)
- [Preparar .gitignore e a configuração](#gitignore)
- [Formatar e validar](#validar)
- [Publicar o primeiro commit](#publicar)
- [Referências](#referências)

<a id="escolha"></a>

## Escolher uma estrutura proporcional

Em Go, o ponto de partida pode ser apenas go.mod e main.go. Não há uma árvore única obrigatória para todos os projetos. Evolua a estrutura quando houver responsabilidades a separar.

Para um executável pequeno:

~~~text
my-app/
├── go.mod
└── main.go
~~~

Para um serviço HTTP com comandos e pacotes de apoio:

~~~text
my-api/
├── cmd/
│   └── my-api/
│       └── main.go
├── internal/
│   ├── cli/
│   ├── config/
│   ├── database/
│   ├── httpapi/
│   └── product/
├── docs/
├── .env.example
├── .gitignore
├── go.mod
├── go.sum
├── LICENSE
└── README.md
~~~

A árvore é ilustrativa: go.sum aparece quando necessário, LICENSE depende da distribuição/licença escolhida e os demais diretórios devem existir somente se houver conteúdo. Uma API simples não precisa começar com todas as camadas.

| Local | Responsabilidade |
| --- | --- |
| cmd/my-api | Entrada do executável (package main) e composição das dependências |
| internal/cli | Comandos e opções da CLI, como serve, quando necessários |
| internal/config | Leitura e validação da configuração |
| internal/database | Construção do pool, conexão e infraestrutura de acesso ao banco |
| internal/httpapi | Rotas, handlers, serialização JSON e middlewares |
| internal/product | Regras, modelos e casos de uso do domínio; divida conforme a necessidade |
| docs | Instalação, operação, decisões e contrato, conforme escopo |
| go.mod / go.sum | Módulo, dependências e verificação de checksums |

cmd é uma convenção para separar executáveis. internal tem regra de importação aplicada pelas ferramentas Go: somente código dentro da árvore enraizada no diretório pai de internal pode importar seus pacotes. Não crie pkg, interfaces, abstrações ou pacotes vazios apenas por convenção. Veja [organização de módulos](https://go.dev/doc/modules/layout).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="fundação"></a>

## Criar a fundação mínima executável

Exemplo genérico para um repositório novo, ainda não existente localmente. Substitua example.com/seu-usuario/my-api pelo caminho real do módulo (normalmente o caminho do repositório).

~~~sh
mkdir my-api
cd my-api
go mod init example.com/seu-usuario/my-api
git init -b main
mkdir -p cmd/my-api
~~~

Crie cmd/my-api/main.go:

~~~go
package main

import "fmt"

func main() {
    fmt.Println("my-api")
}
~~~

Execute a partir da raiz:

~~~sh
go run ./cmd/my-api
~~~

Resultado: my-api. go run compila e executa temporariamente. O /cmd/my-api é o pacote executável; não é necessário gerar um binário permanente nesse passo.
Se o remoto já possui conteúdo, clone-o em vez de iniciar outro histórico. Consulte [Git - configuração inicial](../../docs/git/setup.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="gitignore"></a>

## Preparar .gitignore e a configuração

Exemplo de .gitignore na raiz:

~~~gitignore
# Local environment
.env
.env.*
!.env.example

# Build output
bin/
/my-api
/my-api.exe

# Test and profiling output
coverage.out
*.test
*.prof
~~~

A exceção mantém o modelo .env.example versionável; ele deve conter apenas valores fictícios ou vazios, nunca segredos. A barra inicial em /my-api ignora o binário da raiz, não cmd/my-api. Registre as variáveis esperadas e como carregá-las no README. Verifique git status e git check-ignore antes de adicionar arquivos; .gitignore não remove arquivos que já foram rastreados.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="validar"></a>

## Formatar e validar

~~~sh
gofmt -w cmd/my-api/main.go
go test ./...
go vet ./...
mkdir -p bin
go build -o bin/my-api ./cmd/my-api
~~~
go test compila os pacotes e executa os testes existentes, mas não comprova comportamento quando não há testes. go vet faz análise estática e go build gera um executável. Se houver dependências, organize com go mod tidy e versione go.mod e go.sum quando criado. Consulte [Testes e análise estática](testing.md) e [Compilação](build.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="publicar"></a>

## Publicar o primeiro commit

Crie o repositório remoto vazio antes de apontar origin. Ajuste os arquivos efetivamente existentes, evite incluir segredos e revise o conteúdo preparado:

~~~sh
git status --short
git add .gitignore go.mod cmd/my-api/main.go
git diff --cached
git diff --cached --check
git commit -m "chore: initialize Go project"
~~~

Se houver go.sum, README ou .env.example já preparados e revisados, adicione-os explicitamente. Se o remoto for GitHub com SSH configurado, substitua SEU_USUARIO pelo proprietário correto:

~~~sh
git remote add origin git@github.com:SEU_USUARIO/my-api.git
git remote -v
git push -u origin main
git status -sb
~~~

-u configura o upstream. Uma saída somente com ## main...origin/main indica árvore limpa e sem divergência conhecida com a referência remota local; para verificar alterações recentes, faça git fetch origin antes de comparar. Se o projeto usa PRs, siga o fluxo acordado em vez de enviar diretamente para a main. Veja [Git - revisão de commits](../../docs/git/commit-workflow.md), [Git - remotos](../../docs/git/remotes-and-tags.md) e [SSH no GitHub](../../docs/git/github-ssh.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Go - Organizing a Go module](https://go.dev/doc/modules/layout)
- [Go - módulos e pacotes](go.md#módulos-e-pacotes)
- [Go - database/sql e MySQL](database-sql.md)
- [Arquitetura em camadas](../../docs/architecture/layered-architecture.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
