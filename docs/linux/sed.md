# Linux — sed: substituição de texto

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Substituição e visualização](#substituição)
- [Grupos e referências](#grupos)
- [Editar arquivos com segurança](#arquivos)
- [Referências](#referências)

<a id="substituição"></a>

## Substituição e visualização

sed lê texto e aplica operações de seleção e transformação. Por padrão, escreve o resultado na saída padrão, sem alterar o arquivo.

~~~sh
sed 's/antigo/novo/' arquivo.txt
sed 's/antigo/novo/g' arquivo.txt
sed -n '/erro/p' arquivo.txt
~~~

A primeira operação troca a primeira ocorrência de cada linha; g troca todas as ocorrências; -n desativa a impressão automática e p imprime linhas selecionadas.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="grupos"></a>

## Grupos e referências

~~~sh
printf '%s\n' 'nome:        joao;' 'nome:pedro;' 'nome: maria;' |
  sed -E 's/^nome:[[:space:]]*([^;]+);$/nome = \1/'
~~~
Resultado:

~~~text
nome = joao
nome = pedro
nome = maria
~~~

- ^ e $ delimitam início e fim da linha.
- [[:space:]]* corresponde a zero ou mais caracteres de espaço.
- ([^;]+) captura um ou mais caracteres diferentes de ponto e vírgula.
- \1 insere o primeiro grupo capturado.
- -E ativa expressões regulares estendidas (ERE). Sem -E, o sed usa BRE, com sintaxe diferente para grupos e quantificadores.

Para transformar datas:

~~~sh
printf '%s\n' '2020-01-01' | sed -E 's/^([0-9]{4})-([0-9]{2})-([0-9]{2})$/\3\/\2\/\1/'
~~~

A saída é 01/01/2020. Isso formata o texto, mas não valida a existência da data.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="arquivos"></a>

## Editar arquivos com segurança

~~~sh
sed -E 's/antigo/novo/g' arquivo.txt > arquivo.revisado.txt
diff -u arquivo.txt arquivo.revisado.txt
~~~
Em GNU sed, a opção -i.bak altera o arquivo e cria uma cópia de backup:

~~~sh
sed -i.bak 's/antigo/novo/g' arquivo.txt
~~~

Revise o diff antes de aplicar alterações, especialmente em configuração de serviços. A sintaxe de -i varia entre GNU e BSD/macOS. Não redirecione a saída diretamente ao mesmo arquivo de entrada.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Expressões regulares](../regex.md)
- [GNU sed — manual](https://www.gnu.org/software/sed/manual/sed.html)
- `man sed`

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
