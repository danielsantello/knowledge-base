# Bootstrap — Grid responsivo e breakpoints

[Base de Conhecimento](../README.md) › Desenvolvimento

<a id="sumário"></a>

## Sumário

- [Breakpoints Bootstrap 5.3](#breakpoints)
- [Media queries e espaçamento](#css)
- [Referências](#referências)

<a id="breakpoints"></a>

## Breakpoints Bootstrap 5.3

As anotações de .col-xs- são da geração Bootstrap 3. Para projetos Bootstrap 5.3, use os breakpoints padrão abaixo (largura da viewport em pixels CSS):

| Nível | Mínimo | Classe de grid |
| --- | ---: | --- |
| xs | 0 | col-* |
| sm | 576px | col-sm-* |
| md | 768px | col-md-* |
| lg | 992px | col-lg-* |
| xl | 1200px | col-xl-* |
| xxl | 1400px | col-xxl-* |

Bootstrap 5 usa abordagem mobile-first. Uma classe aplicada a um breakpoint mínimo é válida também nos maiores, salvo outra regra.

~~~html
<div class="row g-3">
  <div class="col-12 col-md-6 col-lg-4">Item A</div>
  <div class="col-12 col-md-6 col-lg-4">Item B</div>
  <div class="col-12 col-md-6 col-lg-4">Item C</div>
</div>
~~~
Neste exemplo, uma coluna ocupa toda a largura em telas pequenas, metade a partir de md e um terço a partir de lg.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="css"></a>

## Media queries e espaçamento

~~~css
.painel { padding: 1rem; }
@media (min-width: 768px) {
  .painel { padding: 1.5rem; }
}
@media (min-width: 992px) {
  .painel { padding: 2rem; }
}
~~~
Com Sass do Bootstrap, use os mixins de breakpoints quando precisar acompanhar as variáveis do framework. Classes de espaçamento Bootstrap 5 (por exemplo p-3, mt-2, g-3) utilizam sua escala de espaçamento, não os valores em pixels anotados em uma versão antiga. Confirme a versão utilizada antes de aplicar classes de grid.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Bootstrap 5.3 — Breakpoints](https://getbootstrap.com/docs/5.3/layout/breakpoints/)
- [Bootstrap 5.3 — Grid](https://getbootstrap.com/docs/5.3/layout/grid/)
- [Bootstrap 5.3 — Spacing](https://getbootstrap.com/docs/5.3/utilities/spacing/)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
