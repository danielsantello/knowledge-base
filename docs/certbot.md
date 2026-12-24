# Certbot — Certificados TLS com Let's Encrypt

[Base de Conhecimento](../README.md) › Infraestrutura

<a id="sumário"></a>

## Sumário

- [Instalação e pré-requisitos](#instalação)
- [Consultar e emitir](#emissão)
- [Renovação e validação](#renovação)
- [Revogação e remoção](#revogação)
- [Referências](#referências)

<a id="instalação"></a>

## Instalação e pré-requisitos

Certbot é um cliente ACME para emissão e renovação de certificados. Escolha o método de instalação indicado para o sistema operacional e integração em uso: [instruções oficiais](https://certbot.eff.org/instructions). Não use PPAs antigos ou misture instalações do gerenciador de pacotes com Snap sem revisar.

Antes de emitir, confirme controle do domínio, DNS, firewall e método de validação. HTTP-01 precisa de acesso público à porta 80 e ao caminho de desafio. DNS-01 usa registros DNS e pode ser útil quando a origem não está acessível publicamente. Se houver proxy/CDN/Tunnel, a forma de TLS e acesso à origem deve ser avaliada conforme a arquitetura.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="emissão"></a>

## Consultar e emitir

~~~sh
sudo certbot certificates
~~~
Exemplo webroot (substitua o domínio e o diretório pelo VirtualHost que você controla):

~~~sh
sudo certbot certonly --webroot -w /var/www/exemplo/public -d exemplo.org -d www.exemplo.org
~~~
O método cria desafios em .well-known/acme-challenge dentro do webroot; confirme que ambos os nomes apontam para o serviço e atendem o desafio. `certonly` emite sem configurar o servidor HTTP. Verifique os caminhos informados pelo Certbot.

Em Apache, configure o certificado e a chave nos campos apropriados do VirtualHost TLS:

~~~apache
SSLCertificateFile /etc/letsencrypt/live/exemplo.org/fullchain.pem
SSLCertificateKeyFile /etc/letsencrypt/live/exemplo.org/privkey.pem
~~~
Em Nginx, as diretivas correspondentes são ssl_certificate e ssl_certificate_key. Não concatene a chave privada no arquivo da cadeia ou faça cópias públicas. Mantenha permissões restritas e as referências gerenciadas pelo cliente ACME.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="renovação"></a>

## Renovação e validação

~~~sh
sudo certbot renew --dry-run
systemctl list-timers --all
~~~
Identifique o mecanismo de renovação existente antes de criar um cron adicional. Para recarregar o servidor apenas após uma renovação real, utilize um deploy hook compatível com sua instalação, por exemplo:

~~~sh
sudo certbot renew --deploy-hook "systemctl reload apache2"
~~~
Configure o hook persistente segundo a documentação, confirme o serviço real e valide a configuração TLS. `--dry-run` usa a infraestrutura de teste do ACME; não substitui a verificação da renovação e recarga reais. Evite reinícios desnecessários. Consulte logs do Certbot (normalmente /var/log/letsencrypt/letsencrypt.log).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="revogação"></a>

## Revogação e remoção

Revogar invalida um certificado; remover a configuração local é uma operação distinta. Use apenas para certificados que você administra, quando necessário, e planeje a substituição:

~~~sh
sudo certbot certificates
sudo certbot revoke --cert-name exemplo.org
~~~
O comando de revogação não é rotina de renovação. Antes de remover uma linhagem com `certbot delete --cert-name`, remova referências do servidor e valide a configuração para evitar indisponibilidade. Não apague arquivos da estrutura /etc/letsencrypt ou chaves privadas em massa. Se uma chave foi exposta, trate como comprometida, revogue conforme orientação do emissor e substitua.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Certbot — User Guide](https://eff-certbot.readthedocs.io/en/latest/using.html)
- [Let's Encrypt — Challenge Types](https://letsencrypt.org/docs/challenge-types/)
- [Apache e Nginx](web-servers.md)
- [OpenSSL — inspeção e certificados de laboratório](openssl.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
