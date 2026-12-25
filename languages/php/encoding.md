# PHP - Conversão de codificação

[Base de Conhecimento](../../README.md) › [PHP](php.md)

<a id="sumário"></a>

## Sumário

- [UTF-8 e ISO-8859-1](#conceitos)
- [Conversões com mbstring e iconv](#conversões)
- [Referências](#referências)

<a id="conceitos"></a>

## UTF-8 e ISO-8859-1

UTF-8 representa caracteres Unicode; ISO-8859-1 representa um conjunto limitado de caracteres. Uma string PHP contém bytes e não informa automaticamente sua codificação. Confirme a origem antes de converter; Windows-1252 e ISO-8859-1 não são equivalentes. Prefira UTF-8 de ponta a ponta em aplicações novas (utf8mb4 em MySQL).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="conversões"></a>

## Conversões com mbstring e iconv

~~~php
<?php
$utf8 = 'ação';
$latin1 = mb_convert_encoding($utf8, 'ISO-8859-1', 'UTF-8');
$utf8Novamente = mb_convert_encoding($latin1, 'UTF-8', 'ISO-8859-1');

$latin1Iconv = iconv('UTF-8', 'ISO-8859-1', $utf8);
if ($latin1Iconv === false) {
    throw new RuntimeException('Falha na conversão');
}
$utf8Iconv = iconv('ISO-8859-1', 'UTF-8', $latin1Iconv);
if ($utf8Iconv === false) {
    throw new RuntimeException('Falha na conversão');
}
~~~
mb_convert_encoding usa a extensão mbstring e recebe destino antes de origem; iconv recebe origem antes de destino. Conversões para Latin-1 podem perder caracteres não representáveis; revise o tratamento de substituição e valide os resultados com amostras. utf8_encode e utf8_decode foram descontinuadas no PHP 8.2: não use em código novo.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [mb_convert_encoding](https://www.php.net/manual/pt_BR/function.mb-convert-encoding.php)
- [iconv](https://www.php.net/manual/pt_BR/function.iconv.php)
- [utf8_encode - descontinuação](https://www.php.net/manual/en/function.utf8-encode.php)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
