# Padrão de documentação

[Base de Conhecimento](../README.md) › Padrão de documentação

Convenção adotada para documentar a Base de Conhecimento, os laboratórios e os projetos. O objetivo é garantir consistência visual, navegação e uma fonte de verdade para cada assunto.

<a id="sumário"></a>

## Sumário

- [Onde documentar](#onde-documentar)
- [Estrutura e navegação](#estrutura-e-navegação)
- [Convenções visuais](#convenções-visuais)
- [Modelo para um novo documento](#modelo-para-um-novo-documento)
- [Índice de conceitos](#índice-de-conceitos)
- [Revisão antes de publicar](#revisão-antes-de-publicar)

## Onde documentar

| Repositório | Responsabilidade |
| --- | --- |
| Base de Conhecimento | Conceitos, comandos, tutoriais e referências gerais. |
| Go Labs | Laboratórios executáveis, exemplos de implementação e seu índice de conceitos. |
| Repositório de cada projeto | Requisitos, arquitetura, instalação, configuração e operação específicos do projeto. |
| Documentação interna | Decisões organizacionais, informações compartilhadas e infraestrutura, com acesso adequado. |

Evite copiar documentos entre repositórios. Aponte para a fonte de verdade quando ela estiver acessível ao leitor. Nunca publique credenciais, dados internos ou configurações sensíveis em uma base pública.

## Estrutura e navegação

- Use um título principal com `#`, seguido de navegação hierárquica para o README da raiz e para o assunto pai, quando existir.
- Introduza o assunto em poucas frases.
- Inclua um sumário clicável com as seções relevantes. Em arquivos que são apenas índices, o próprio conjunto de links pode ser o sumário.
- Prefira âncoras explícitas estáveis para novas seções. Preserve âncoras utilizadas em links existentes.
- Em documentos com várias seções, inclua um retorno ao sumário ao final de cada seção principal, acompanhado pelo separador visual.
- Use caminhos relativos para documentos no mesmo repositório.

## Convenções visuais

- Use hífen simples (`-`) em vez de travessão.
- Use listas compactas: não adicione uma linha em branco entre itens simples da mesma lista.
- Use títulos descritivos, sem níveis desnecessários.
- Identifique a linguagem dos blocos de código e mantenha exemplos reais separados de explicações.
- Não use enfeites, avisos ou separadores repetidos quando não agregarem informação.
- Não altere comandos, código, dados ou URLs somente para adaptar a formatação.

## Modelo para um novo documento

Copie a estrutura abaixo e ajuste os títulos, caminhos e âncoras à localização do arquivo.

~~~markdown
# Título do documento

[Base de Conhecimento](../README.md) › Assunto

Descrição breve do objetivo deste documento.

<a id="sumário"></a>

## Sumário

- [Conceito](#conceito)
- [Exemplo](#exemplo)

<a id="conceito"></a>

## Conceito

Explique o assunto.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="exemplo"></a>

## Exemplo

Apresente o procedimento ou código de referência.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
~~~

## Índice de conceitos

Ao adicionar ou revisar um documento:

- Adicione os termos relevantes ao [índice de conceitos](indice-de-conceitos.md).
- Inclua sinônimos, comandos e atalhos por objetivo quando forem úteis.
- Aponte diretamente para a seção correspondente, em vez de duplicar textos.
- No Go Labs, vincule também exemplos de código quando aplicável.
- Remova referências que se tornarem obsoletas ou atualize os caminhos após movimentações.

## Revisão antes de publicar

- Confira caminhos e âncoras dos links relativos.
- Verifique se os exemplos e blocos de código permanecem intactos e se não há segredo incluído.
- Revise sumário e retorno, listas e consistência de títulos.
- Atualize README e índice de conceitos quando necessário.
- Evite alterações de código em commits exclusivamente documentais.
- Documente o estado real de cada ambiente, não uma configuração histórica presumida.

Consulte também [Markdown - sintaxe e exemplos](markdown.md).
