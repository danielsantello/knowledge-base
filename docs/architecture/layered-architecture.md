# Arquitetura em camadas com DDD e Clean Architecture

<a href="/README.md">Base de Conhecimento</a> › Arquitetura › Arquitetura em camadas com DDD e Clean Architecture

<a id="sumário"></a>

## Sumário

- [Introdução](#introdução)
- [Conceitos](#conceitos)
- [Estrutura de módulos e camadas](#estrutura)
- [Fluxo de uma operação](#fluxo)
- [Regra de dependências](#dependências)
- [Aplicação na prática](#prática)

<a id="introdução"></a>

## Introdução

Uma arquitetura em camadas inspirada em DDD, com princípios de Clean Architecture, organiza o software por responsabilidades e procura manter as regras de negócio protegidas de detalhes técnicos, como banco de dados, HTTP, frameworks e serviços externos.

Essa é uma abordagem de referência, não uma garantia de que qualquer projeto organizado dessa forma implemente integralmente DDD ou Clean Architecture.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="conceitos"></a>

## Conceitos

| Conceito | Finalidade |
| --- | --- |
| Arquitetura em camadas | Separar o código conforme suas responsabilidades. |
| DDD (Domain-Driven Design) | Modelar o software a partir do domínio, da linguagem dos especialistas e dos problemas de negócio. |
| Clean Architecture | Organizar as dependências do código para proteger as regras de negócio de detalhes externos. |
| Monólito modular | Organizar a aplicação em módulos funcionais, mantendo uma única unidade de implantação. |

Esses conceitos podem coexistir, mas não são sinônimos. DDD não é definido pela presença de pastas chamadas `Domain`, nem exige microserviços. Ele envolve a compreensão do domínio, linguagem ubíqua e delimitação de contextos, podendo empregar entidades, objetos de valor, agregados e outros padrões conforme a necessidade.

Clean Architecture, por sua vez, não exige uma estrutura específica de diretórios. O ponto central é a direção das dependências.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="estrutura"></a>

## Estrutura de módulos e camadas

Exemplo de uma aplicação PHP organizada por módulos funcionais:

```text
public/
└── index.php

src/
├── bootstrap.php
└── App/
    ├── Customer/
    │   ├── Domain/
    │   ├── Application/
    │   ├── Infrastructure/
    │   └── Presentation/
    │       ├── Http/
    │       └── Views/
    ├── Order/
    │   ├── Domain/
    │   ├── Application/
    │   ├── Infrastructure/
    │   └── Presentation/
    └── Shared/
```

| Camada | Responsabilidade |
| --- | --- |
| Domain | Regras de negócio, entidades, objetos de valor e contratos do domínio, quando necessários. |
| Application | Casos de uso e coordenação das operações da aplicação, incluindo dependências e transações por meio de contratos adequados. |
| Infrastructure | Implementações de persistência, acesso a serviços externos e outros detalhes técnicos. |
| Presentation | Controllers, tratamento de requisições, respostas e views. |
| Shared | Elementos realmente compartilhados entre módulos; não deve se tornar um diretório genérico sem responsabilidades claras. |

`public/index.php` pode ser o ponto de entrada HTTP, e `src/bootstrap.php` pode concentrar a montagem das dependências (composition root).

Um módulo simples não precisa possuir todas as camadas ou todos os tipos de classe desde o início.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="fluxo"></a>

## Fluxo de uma operação

Exemplo: cadastrar um cliente.

```text
Requisição HTTP
       |
       v
Controller (Presentation)
       |
       v
Caso de uso (Application)
       |
       +--> Regras de negócio (Domain)
       |
       +--> Contrato do repositório (Domain ou Application)
                     |
                     v
            Implementação (Infrastructure)
                     |
                     v
                 Banco de dados
```

1. O controller interpreta a requisição e prepara os dados.
2. O caso de uso coordena a operação e aplica as regras pertinentes.
3. O domínio protege as regras e invariantes do negócio.
4. A persistência acontece por meio de uma implementação do contrato do repositório.
5. A apresentação transforma o resultado em uma resposta.

O diagrama representa o fluxo de execução, não a direção das dependências entre classes.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="dependências"></a>

## Regra de dependências

Na Clean Architecture, as dependências de código devem apontar para as regras internas, e não para os detalhes externos.

Por exemplo, um caso de uso conhece um contrato de persistência, enquanto a infraestrutura implementa esse contrato. O bootstrap conecta a implementação ao caso de uso por injeção de dependências.

```php
interface CustomerRepositoryInterface
{
    public function existsByEmail(string $email): bool;
}

final class CheckCustomerEmail
{
    public function __construct(
        private CustomerRepositoryInterface $customers
    ) {
    }

    public function isAvailable(string $email): bool
    {
        return !$this->customers->existsByEmail($email);
    }
}
```

A implementação concreta pode utilizar PDO, um ORM ou outra tecnologia. O caso de uso não precisa conhecê-la.

A interface deve ficar na camada interna responsável pelo contrato (Domain ou Application), e a implementação na Infrastructure. A injeção por construtor facilita essa separação, mas, se o caso de uso importar diretamente o repositório concreto da infraestrutura, a regra de dependências não estará plenamente atendida.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="prática"></a>

## Aplicação na prática

A abordagem pode ser descrita como:

> Arquitetura em camadas inspirada em DDD, com princípios de Clean Architecture.

Quando a aplicação for implantada como uma unidade e dividida em módulos funcionais, podemos complementar:

> Monólito modular com arquitetura em camadas, inspirado em DDD e nos princípios da Clean Architecture.

A descrição deve refletir a implementação efetiva de cada projeto. Não basta criar diretórios com nomes de camadas para afirmar conformidade completa.

Na prática, é possível adotar os princípios gradualmente, priorizando:

- Separação entre apresentação, casos de uso, regras de negócio e infraestrutura.
- Organização por funcionalidades e responsabilidades.
- Dependências explícitas e contratos quando houver benefício real.
- Testabilidade das regras de negócio.
- Redução do acoplamento sem introduzir abstrações desnecessárias.

As decisões específicas, simplificações e limitações devem ser registradas na documentação do próprio projeto.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
