# Markdown - sintaxe e exemplos

[Base de Conhecimento](../README.md) › Desenvolvimento › Markdown

Referência rápida para escrever documentação Markdown renderizada no GitHub. Os blocos mostram a sintaxe a copiar e adaptar.

<a id="sumário"></a>

## Sumário

- [Títulos](#títulos)
- [Listas](#listas)
- [Links e âncoras](#links-e-âncoras)
- [Imagens, badges e ícones](#imagens-badges-e-ícones)
- [Destaques e alertas](#destaques-e-alertas)
- [Separadores](#separadores)
- [Códigos](#códigos)
- [Tabelas](#tabelas)
- [Sumários e seções recolhíveis](#sumários-e-seções-recolhíveis)
- [Referências](#referências)

## Títulos

Use um título principal e organize o conteúdo por níveis, sem saltos desnecessários.

~~~markdown
# Título do documento
## Seção
### Subseção
#### Tópico
~~~

## Listas

Não coloque linhas em branco entre itens simples para manter a lista compacta. Indente subitens.

~~~markdown
- Item 1
- Item 2
  - Subitem
  - Outro subitem

1. Primeiro passo
2. Segundo passo

- [x] Concluído
- [ ] Pendente
~~~

## Links e âncoras

Use caminhos relativos para arquivos do próprio repositório. Para apontar a uma seção, use uma âncora explícita e estável. Os links dentro deste exemplo são ilustrativos.

~~~markdown
[Base de Conhecimento](../README.md)
[Ver a seção](#exemplo)

<a id="exemplo"></a>

## Exemplo
~~~

Para voltar ao sumário, use o padrão definido em [documentação](documentation-standard.md).

## Imagens, badges e ícones

Uma imagem deve ter texto alternativo. Um badge pode ser uma imagem dentro de um link. Evite depender de imagens externas quando um recurso local for suficiente.

~~~markdown
![Logo](../logo.png)

[![Versão](https://img.shields.io/badge/version-1.0.0-blue)](https://example.org)

⚠️ Atenção
~~~

Exemplo de alinhamento central com HTML suportado pelo GitHub:

~~~html
<p align="center">
  <img src="../logo.png" alt="Logo">
</p>
~~~

## Destaques e alertas

~~~markdown
Texto com **negrito**, *itálico*, ~~riscado~~ e <kbd>Ctrl</kbd>.

> Citação ou observação.

> [!NOTE]
> Informação adicional.

> [!WARNING]
> Atenção antes de executar um comando.
~~~

Código em linha utiliza uma crase, por exemplo, `go test ./...`.

## Separadores

Uma linha formada por três hífens separa blocos de conteúdo.

~~~markdown
---
~~~

Na navegação dos nossos documentos, usamos um separador discreto após o retorno ao sumário.

## Códigos

Delimite blocos com três crases ou tils e informe a linguagem para realce de sintaxe. Os exemplos abaixo ilustram os nomes das linguagens, não são procedimentos de instalação.

~~~~markdown
```bash
echo "Hello"
```

```go
fmt.Println("Hello")
```

```json
{"nome": "Exemplo"}
```

```php
echo "Hello";
```

```javascript
console.log("Hello");
```

```proto
message Request {
  string name = 1;
}
```

```dockerfile
FROM alpine:3.19
CMD ["echo", "Hello"]
```
~~~~

## Tabelas

Use uma linha de cabeçalho e uma linha de separação. Os dois-pontos controlam alinhamento.

~~~markdown
| Item | Descrição | Quantidade |
| --- | --- | ---: |
| A | Primeiro item | 1 |
| B | Segundo item | 2 |
~~~

## Sumários e seções recolhíveis

O GitHub permite usar HTML para criar detalhes expansíveis. Nos exemplos de sumário, os destinos devem existir no documento real.

~~~markdown
<a id="sumário"></a>

## Sumário

<details open>
<summary><strong>Conceitos</strong></summary>

- [Introdução](#introdução)
- [Exemplos](#exemplos)

</details>

<a id="introdução"></a>

## Introdução

Conteúdo da introdução.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="exemplos"></a>

## Exemplos

Conteúdo dos exemplos.
~~~

## Referências

- [Padrão de documentação dos repositórios](documentation-standard.md)
- [GitHub - sintaxe básica de escrita e formatação](https://docs.github.com/pt/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax)
