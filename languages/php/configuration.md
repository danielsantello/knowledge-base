# PHP — php.ini e configurações de execução

[Base de Conhecimento](../../README.md) › [PHP](php.md)

<a id="sumário"></a>

## Sumário

- [Identificar a configuração carregada](#localização)
- [Timezone, upload e execução](#diretivas)
- [Cookies de sessão](#sessões)
- [Referências](#referências)

<a id="localização"></a>

## Identificar a configuração carregada

~~~sh
php --ini
php -m
php -i | grep -E "Loaded Configuration File|date.timezone|upload_max_filesize|post_max_size"
~~~
CLI, Apache e PHP-FPM podem carregar arquivos distintos. Em Docker, confirme configurações no container e no SAPI utilizado pela aplicação. Não publique phpinfo() em páginas acessíveis externamente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="diretivas"></a>

## Timezone, upload e execução

~~~ini
date.timezone = America/Sao_Paulo
upload_max_filesize = 150M
post_max_size = 160M
max_execution_time = 300
~~~
Valores meramente ilustrativos para aplicações que realmente precisam desses limites. post_max_size deve comportar o arquivo e os dados extras da requisição. Considere memory_limit, max_input_time, limites no servidor web/proxy e timeouts. Ajuste conforme a carga e as necessidades de segurança; limites elevados não devem ser padrão universal. Use UTC internamente quando adequado e converta para a zona de apresentação.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="sessões"></a>

## Cookies de sessão

~~~ini
session.cookie_httponly = On
session.cookie_secure = On
session.cookie_samesite = Lax
session.use_strict_mode = On
~~~
HttpOnly impede leitura do cookie por JavaScript, não elimina todos os riscos de XSS. Secure restringe o envio a conexões seguras; valide em HTTPS, inclusive atrás de proxies. SameSite ajuda a reduzir alguns cenários de CSRF; ajuste conforme fluxos legítimos de autenticação e mantenha proteção CSRF da aplicação. Strict mode ajuda a rejeitar IDs de sessão não inicializados. Recarregue o serviço apropriado após validar a configuração, conforme a instalação.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [PHP — arquivo de configuração](https://www.php.net/manual/pt_BR/configuration.file.php)
- [PHP — diretivas centrais](https://www.php.net/manual/en/ini.core.php)
- [PHP — configuração de sessões](https://www.php.net/manual/en/session.configuration.php)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
