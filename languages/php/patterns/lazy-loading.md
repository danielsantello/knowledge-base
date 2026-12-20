# Lazy Loading

<a href="/README.md">Base de Conhecimento</a> › <a href="/languages/php/php.md">PHP</a> › Lazy Loading

<a id="sumário"></a>

## Sumário

- [Introdução](#introdução)
- [Instanciação imediata (Eager Loading)](#eager-loading)
- [Instanciação tardia (Lazy Loading)](#lazy-loading)
- [Resolução das dependências](#resolução)
- [Quando utilizar](#quando-utilizar)

<a id="introdução"></a>

## Introdução

Lazy Loading (carregamento tardio) é uma técnica que adia a criação ou o carregamento de um objeto até que ele seja solicitado.

Em um container de injeção de dependências, podemos registrar uma função responsável por criar um serviço, em vez de criar o objeto no momento do registro.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="eager-loading"></a>

## Instanciação imediata (Eager Loading)

```php
$container[LoginService::class] =
    new LoginService(
        $container[UserRepositoryInterface::class],
        $container[ChannelValidator::class]
    );
```

O objeto `LoginService` é instanciado imediatamente durante o registro. As dependências também são consultadas nesse momento, mesmo que o serviço nunca seja utilizado.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="lazy-loading"></a>

## Instanciação tardia (Lazy Loading)

```php
$container[LoginService::class] = fn() =>
    new LoginService(
        $container[UserRepositoryInterface::class],
        $container[ChannelValidator::class]
    );
```

A expressão `fn() =>` cria uma arrow function (disponível a partir do PHP 7.4). Seu corpo somente é executado quando a função é chamada.

Nesse exemplo:

- O registro armazena uma função de fábrica, não uma instância de `LoginService`.
- A criação do serviço e a consulta às dependências são adiadas até a execução da função.
- Arrow functions capturam automaticamente as variáveis externas utilizadas por valor. Se o container for um array, isso significa que a função pode usar uma versão anterior de seus registros. Se for um objeto, é capturada a referência ao mesmo objeto.

Os nomes das classes ilustram uma aplicação de exemplo. Seus contratos e implementações não fazem parte deste documento.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="resolução"></a>

## Resolução das dependências

O comportamento depende do tipo de container:

- Um container de dependências que resolva funções de fábrica pode executá-las automaticamente ao solicitar o serviço.
- Um array comum do PHP não executa uma função automaticamente ao acessar uma posição. Se as dependências já estiverem registradas como objetos, podemos invocar a fábrica explicitamente:

```php
$factory = $container[LoginService::class];
$loginService = $factory();
```

Se as próprias dependências também forem fábricas, o container precisa resolvê-las antes de passá-las ao construtor.

**Lazy Loading não implica Singleton.** Uma fábrica pode criar uma nova instância a cada execução. O reaproveitamento de uma instância depende de como o container gerencia o ciclo de vida dos serviços.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="quando-utilizar"></a>

## Quando utilizar

O carregamento tardio é útil quando:

- Nem todos os serviços são necessários em todas as requisições.
- A construção de um objeto é custosa.
- Queremos evitar a inicialização desnecessária de recursos.

Pode reduzir o consumo inicial de memória e o tempo de inicialização. Em contrapartida, o custo da construção e eventuais erros de configuração podem aparecer somente na primeira utilização do serviço.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
