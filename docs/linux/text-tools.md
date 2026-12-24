# Linux — Leitura e comparação de texto

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [cat — exibir e concatenar arquivos](#cat)
- [head e tail — início e fim](#head-tail)
- [less — visualizar por páginas](#less)
- [grep — localizar linhas por conteúdo](#grep)
- [diff — comparar arquivos](#diff)
- [sort — ordenar linhas](#sort)
- [Referências](#referências)

<a id="cat"></a>

## cat — exibir e concatenar arquivos

~~~sh
cat arquivo.txt
cat parte1.txt parte2.txt
cat parte1.txt parte2.txt > combinado.txt
~~~
cat escreve o conteúdo na saída padrão. Com vários arquivos, concatena na ordem informada. Redirecione para um arquivo diferente dos originais; > sobrescreve o destino. Não use cat indiscriminadamente em arquivos binários ou logs muito grandes.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="head-tail"></a>

## head e tail — início e fim

~~~sh
head arquivo.txt
tail arquivo.txt
head -n 2 arquivo.txt
tail -n 50 arquivo.txt
tail -n +10000 arquivo.txt
tail -F arquivo.log
~~~
Por padrão, head e tail exibem dez linhas. tail -n +10000 começa na linha 10000, inclusive. -F acompanha um arquivo mesmo quando ele é recriado, dentro das possibilidades do GNU tail. Ctrl+C encerra. Consulte [serviços e logs](services-and-logs.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="less"></a>

## less — visualizar por páginas

~~~sh
less arquivo.txt
grep -n 'aviso' arquivo.log | less
~~~
| Tecla | Função |
| --- | --- |
| Espaço | Avançar página |
| b | Voltar página |
| /palavra | Buscar para frente |
| ?palavra | Buscar para trás |
| n / N | Próxima ocorrência / direção oposta |
| g / G | Ir para início / fim |
| q | Sair |

more é uma alternativa quando less não está instalado.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="grep"></a>

## grep — localizar linhas por conteúdo

~~~sh
grep -n 'texto' arquivo.txt
grep -i 'aviso' arquivo.log
grep -v '^#' config.txt
grep -nE 'error|fatal' arquivo.log
grep -F 'a.b' arquivo.txt
grep -R -n --include='*.txt' 'texto' ./docs
~~~
-i ignora diferença de maiúsculas/minúsculas; -v inverte a seleção; -n mostra linhas; -E usa expressões regulares estendidas; -F busca texto literal; -R pesquisa recursivamente (segue links simbólicos, portanto revise o escopo). A saída inclui nomes quando há múltiplos arquivos, salvo opções específicas. Prefira diretórios autorizados a pesquisar toda a árvore /etc. Saída 0 significa ocorrência encontrada, 1 nenhuma, 2 erro no GNU grep. Veja [expressões regulares](../regex.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="diff"></a>

## diff — comparar arquivos

~~~sh
diff arquivo1.txt arquivo2.txt
diff -u arquivo1.txt arquivo2.txt
diff -ru pasta1/ pasta2/
~~~
-u gera formato unificado; linhas com - foram removidas e linhas com + foram adicionadas, da perspectiva do primeiro para o segundo arquivo. -r compara diretórios recursivamente. Código 0 indica arquivos iguais, 1 diferenças, valores maiores indicam problemas. Use para revisar mudanças antes de sobrescrever um arquivo. Para repositórios, consulte [Git](../git/README.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="sort"></a>

## sort — ordenar linhas

~~~sh
printf '%s\n' 10 2 1 | sort
printf '%s\n' 10 2 1 | sort -n
printf '%s\n' 10 2 1 | sort -nr
sort -u arquivo.txt
sort -t ';' -k2,2n dados.txt
LC_ALL=C sort arquivo.txt
~~~
A ordenação padrão é textual e depende da localidade (locale). -n compara valores numéricos, -r inverte o resultado e -u elimina linhas equivalentes segundo a chave de ordenação. No exemplo com dados separados por ponto e vírgula, -t define o separador, -k2,2n ordena numericamente somente pela segunda coluna. Isso não é um parser CSV completo; campos entre aspas e separadores internos exigem outra ferramenta. LC_ALL=C define a localidade apenas para o comando, útil para ordenação reproduzível por bytes. Para gravar o resultado, use um destino diferente da entrada ou a opção -o do sort com cuidado.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [GNU Coreutils](https://www.gnu.org/software/coreutils/manual/coreutils.html)
- [GNU grep](https://www.gnu.org/software/grep/manual/grep.html)
- [GNU Diffutils](https://www.gnu.org/software/diffutils/manual/diffutils.html)
- `man less`, `man head`, `man tail`, `man grep`, `man diff`
- [sed — substituição de texto](sed.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
