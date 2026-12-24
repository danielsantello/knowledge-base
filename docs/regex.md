# Expressões regulares — fundamentos

[Base de Conhecimento](../README.md) › Desenvolvimento

<a id="sumário"></a>

## Sumário

- [Sintaxe básica](#sintaxe)
- [Formatos e grupos de captura](#formatos)
- [Referências](#referências)

<a id="sintaxe"></a>

## Sintaxe básica

Regex serve para localizar, validar formatos e transformar texto. A sintaxe varia entre motores (POSIX BRE/ERE, PCRE, JavaScript, Go etc.).

| Padrão | Significado |
| --- | --- |
| . | Um caractere (normalmente exceto quebra de linha) |
| [02] | Um caractere: 0 ou 2 |
| [0-9] | Um dígito ASCII |
| [a-z] | Uma letra minúscula dentro desse intervalo |
| * | Zero ou mais ocorrências do elemento anterior |
| + | Uma ou mais ocorrências |
| ? | Zero ou uma ocorrência |
| {6} | Exatamente seis ocorrências |
| ^ / $ | Início / fim, conforme modo e motor |
| ( ) | Grupo de captura |

Exemplos em sintaxe ERE/PCRE:

~~~text
[0-9]{6}       # seis dígitos consecutivos em qualquer posição
[0-9]{6}$      # seis dígitos ao final
^[0-9]{6}$     # exatamente seis dígitos (em uma linha)
^[0-9]+-[a-z]$ # dígitos, hífen e uma letra minúscula
~~~

Quando a validação deve abranger toda a string, considere a semântica de âncoras, quebra de linha e modo multiline do motor usado.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="formatos"></a>

## Formatos e grupos de captura

~~~text
^[0-9]{3}\.[0-9]{3}\.[0-9]{3}-[0-9]{2}$
^([0-9]{4})-([0-9]{2})-([0-9]{2})$
~~~
O primeiro padrão verifica somente o formato de CPF (por exemplo, 000.000.000-00), não os dígitos verificadores ou existência. O segundo captura ano, mês e dia de uma data, sem validar calendário.

Em editores que usam $1, $2, $3 na substituição, use $3/$2/$1 para mudar 2020-01-01 em 01/01/2020. No sed, as referências de substituição são \1, \2 etc. Confira sempre o motor da ferramenta.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [GNU sed — expressões regulares](https://www.gnu.org/software/sed/manual/html_node/sed-regular-expressions.html)
- [sed — exemplos no Linux](linux/sed.md)
- [PHP — PCRE](https://www.php.net/manual/en/book.pcre.php)
- [Go — regexp](https://pkg.go.dev/regexp)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
