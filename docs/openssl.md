# OpenSSL - TLS e certificados

[Base de Conhecimento](../README.md) › Infraestrutura

<a id="sumário"></a>

## Sumário

- [Consultar versão e certificados](#diagnóstico)
- [Certificado autoassinado para laboratório](#local)
- [Verificar um servidor TLS](#verificação)
- [Configuração em servidor web](#apache)
- [Referências](#referências)

<a id="diagnóstico"></a>

## Consultar versão e certificados

~~~sh
openssl version -a
openssl version -d
openssl help
openssl ciphers -v
openssl x509 -in cert.pem -noout -subject -issuer -dates
openssl x509 -in cert.pem -noout -ext subjectAltName
openssl x509 -in cert.pem -noout -sha256 -fingerprint
~~~
A lista local de cifras não indica o que um servidor efetivamente aceita. openssl speed é um benchmark que usa CPU; não execute indiscriminadamente em produção.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="local"></a>

## Certificado autoassinado para laboratório

Para um ambiente local controlado (OpenSSL 3.x), gere um certificado com SAN:

~~~sh
umask 077
openssl req -x509 -newkey rsa:3072 -sha256 -days 30 \\
  -keyout local.key -out local.crt \\
  -subj "/CN=localhost" -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"
~~~

O comando solicita uma senha para proteger a chave. A extensão .crt representa o certificado; CSR é uma solicitação de assinatura distinta. Não utilize RSA 1024 ou SHA-1 para novas emissões. Certificados autoassinados não são confiáveis publicamente por padrão; um cliente deve confiar explicitamente no certificado ou CA de teste. Não desative a validação TLS para contornar erros.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="verificação"></a>

## Verificar um servidor TLS

~~~sh
openssl s_client -connect example.org:443 -servername example.org \\
  -verify_hostname example.org -verify_return_error </dev/null
~~~
Substitua pelo domínio que administra. Verifique cadeia, hostname e validade. Para um laboratório com certificado autoassinado, forneça o certificado de teste confiável com -CAfile e utilize o hostname correspondente. A chave privada não deve entrar em Git nem ser copiada por FTP/HTTP sem proteção.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="apache"></a>

## Configuração em servidor web

Apache utiliza SSLCertificateFile para certificado e cadeia (Apache 2.4.8 ou superior permite intermediários no mesmo arquivo) e SSLCertificateKeyFile para a chave correspondente. Nginx usa ssl_certificate e ssl_certificate_key. Não publique chaves nem copie de servidores antigos sem controle de acesso. Para certificados públicos, prefira emissão e renovação automatizadas com [Certbot](certbot.md). Valide a configuração e recarregue o serviço, conforme [Apache e Nginx](web-servers.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [OpenSSL - req](https://docs.openssl.org/3.0/man1/openssl-req/)
- [OpenSSL - x509](https://docs.openssl.org/3.0/man1/openssl-x509/)
- [OpenSSL - s_client](https://docs.openssl.org/3.0/man1/openssl-s_client/)
- [Apache - mod_ssl](https://httpd.apache.org/docs/2.4/mod/mod_ssl.html)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
