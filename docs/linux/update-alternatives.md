# Linux — update-alternatives

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Como funciona](#conceito)
- [Consultar e selecionar](#comandos)
- [Registrar e remover alternativas](#registro)
- [Referências](#referências)

<a id="conceito"></a>

## Como funciona

Debian e derivados utilizam update-alternatives para gerenciar grupos de links simbólicos que selecionam implementações alternativas de um comando, por exemplo java ou editor. O modo automático escolhe a maior prioridade disponível; o modo manual preserva a seleção administrativa. Não substitua manualmente links mantidos pelo sistema.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="comandos"></a>

## Consultar e selecionar

~~~sh
update-alternatives --display java
update-alternatives --query java
update-alternatives --list java
sudo update-alternatives --config java
sudo update-alternatives --auto java
readlink -f /usr/bin/java
java -version
~~~
A seleção é global para aquele grupo, não altera automaticamente JAVA_HOME nem outros grupos como javac.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="registro"></a>

## Registrar e remover alternativas

Prefira alternativas registradas pelo gerenciador de pacotes. Exemplo para instalações manuais cujos executáveis devem existir:

~~~sh
sudo update-alternatives --install /usr/bin/java java /opt/jdk-a/bin/java 20
sudo update-alternatives --install /usr/bin/java java /opt/jdk-b/bin/java 40
~~~

Parâmetros: link genérico, nome do grupo, caminho do executável e prioridade. Para remover apenas o registro de uma alternativa:

~~~sh
sudo update-alternatives --remove java /opt/jdk-a/bin/java
~~~

--remove-all java remove o grupo inteiro, podendo deixar comandos indisponíveis; não use como rotina. Remover uma alternativa não desinstala seu executável.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- `man update-alternatives`
- [Debian — update-alternatives](https://manpages.debian.org/bookworm/dpkg/update-alternatives.1.en.html)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
