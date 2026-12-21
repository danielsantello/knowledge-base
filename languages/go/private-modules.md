# Módulos privados e vendoring em Go

<a href="/README.md">Base de Conhecimento</a> › <a href="/languages/go/go.md">Go</a> › Módulos privados e vendoring em Go

<a id="sumário"></a>

## Sumário

- [GOPRIVATE](#goprivate)
- [Autenticação por SSH](#ssh)
- [Vendoring](#vendoring)
- [Referências](#referências)

<a id="goprivate"></a>

## GOPRIVATE

A variável `GOPRIVATE` identifica prefixos de módulos privados. Por padrão, os caminhos correspondentes não são consultados por meio do proxy público de módulos nem do banco público de checksums. As configurações `GONOPROXY` e `GONOSUMDB` podem sobrescrever esses comportamentos.

```sh
clear
export GOPRIVATE="github.com/minha-organizacao/*"
go env GOPRIVATE
```

Substitua o exemplo pela organização ou pelo prefixo realmente privado. Evite marcar todo o GitHub como privado sem necessidade. A variável exportada vale para o shell e seus processos descendentes. Para persistir uma configuração no ambiente do Go, existe `go env -w GOPRIVATE=...`; confira o valor anterior antes de substituí-lo e preserve os padrões já necessários.

`GOPRIVATE` não autentica nem concede acesso ao repositório. Configure separadamente a autenticação do Git e confirme suas permissões.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="ssh"></a>

## Autenticação por SSH

Se o acesso aos módulos ocorre por HTTPS e a autenticação configurada é SSH, o Git pode reescrever as URLs mediante `insteadOf`.

Exemplo de trecho do arquivo `~/.gitconfig`, restrito a uma organização:

```ini
[url "ssh://git@github.com/minha-organizacao/"]
    insteadOf = https://github.com/minha-organizacao/
```

O padrão mais específico reduz o impacto sobre outros repositórios. Uma regra para todo `https://github.com/` redirecionaria também operações de outros projetos e deve ser usada somente se essa for a intenção.

A chave SSH precisa estar configurada e autorizada. Consulte [SSH - Autenticação por Chaves](/docs/ssh-keys.md).

Não inclua tokens, senhas ou chaves privadas na configuração versionada. Antes de modificar a configuração global, verifique as regras existentes.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="vendoring"></a>

## Vendoring

O comando abaixo cria ou atualiza `vendor/` a partir das dependências necessárias aos pacotes e testes do módulo principal:

```sh
clear
go mod vendor
```

O arquivo `vendor/modules.txt` registra informações dos módulos disponibilizados. Quando o modo vendor é usado, o Go lê as dependências pela pasta local.

```sh
clear
go test -mod=vendor ./...
go build -mod=vendor ./...
```

Em módulos com diretiva `go 1.14` ou superior e pasta vendor existente, o modo vendor pode ser selecionado automaticamente. A consistência com o `go.mod` precisa ser mantida.

Vendoring facilita builds que não consultam o proxy para obter dependências, mas aumenta o tamanho do repositório quando versionado. Não substitui a gestão de versões com `go.mod` e `go.sum`. Não publique código de dependências privadas em um repositório público sem autorização.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Go Modules Reference](https://go.dev/ref/mod)
- [Git config](https://git-scm.com/docs/git-config)
- `go help private` e `go help mod vendor`.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
