# Apache e Nginx — Administração de servidores web

[Base de Conhecimento](../README.md) › Infraestrutura

<a id="sumário"></a>

## Sumário

- [Inspeção e recarga](#serviços)
- [Logs e diagnóstico](#logs)
- [Compressão de respostas HTTP no Apache](#compressão)
- [Cache de arquivos estáticos](#cache)
- [Cabeçalhos e exposição de versão](#segurança)
- [Referências](#referências)

<a id="serviços"></a>

## Inspeção e recarga

Em Debian/Ubuntu, quando instalados diretamente no host, os serviços normalmente se chamam apache2 e nginx. Identifique a instalação e o serviço real.

~~~sh
systemctl status apache2
sudo apache2ctl -S
sudo apache2ctl -M
sudo apache2ctl configtest
sudo systemctl reload apache2
~~~
O comando -S mostra VirtualHosts; -M lista módulos; configtest verifica a sintaxe. Em uma instalação própria, `apachectl -t`, `apachectl -M` e `apachectl -k graceful` são alternativas. Use reload/graceful após validar a configuração.

~~~sh
systemctl status nginx
sudo nginx -t
sudo systemctl reload nginx
~~~
Em containers, execute o teste adequado no container ou imagem e use o procedimento de deploy. Nomes de serviço personalizados não devem ser assumidos. Consulte [serviços e logs](linux/services-and-logs.md).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="logs"></a>

## Logs e diagnóstico

~~~sh
sudo tail -F /var/log/apache2/access.log
sudo tail -F /var/log/apache2/error.log
sudo tail -F /var/log/nginx/error.log
journalctl -u apache2 -n 100 --no-pager
~~~
Os caminhos acima são exemplos de pacotes Debian/Ubuntu; podem variar por VirtualHost e instalação. Consulte configurações de log. Não limpe logs ativos com dd. Para inspeção de conexões, use [ss](linux/network.md#diagnóstico).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="compressão"></a>

## Compressão de respostas HTTP no Apache

`mod_deflate` permite comprimir tipos de conteúdo textual. Em instalação Debian/Ubuntu, habilite apenas se necessário, verifique dependências e configuração:

~~~sh
sudo a2enmod deflate
sudo apache2ctl configtest
sudo systemctl reload apache2
~~~
Exemplo de configuração no VirtualHost (ajuste à aplicação):

~~~apache
<IfModule mod_deflate.c>
    AddOutputFilterByType DEFLATE text/html text/plain text/css application/javascript application/json image/svg+xml
</IfModule>
~~~
Evite recomprimir mídias e arquivos que já são compactados. O módulo administra Vary: Accept-Encoding; não adicione Vary: User-Agent indiscriminadamente. Avalie riscos de compressão em respostas HTTPS contendo segredos refletidos. Verifique, por exemplo, uma resposta GET usando curl:

~~~sh
curl -sS -D - -o /dev/null -H 'Accept-Encoding: gzip' https://example.org/arquivo.css
~~~
Use seu próprio host e recurso. Confira Content-Encoding e Vary.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="cache"></a>

## Cache de arquivos estáticos

Em Apache, `mod_expires` gera Expires e Cache-Control max-age. Exemplo restrito a uma pasta de assets versionados:

~~~apache
<Directory "/var/www/exemplo/public/assets">
    <IfModule mod_expires.c>
        ExpiresActive On
        ExpiresByType text/css "access plus 1 month"
        ExpiresByType application/javascript "access plus 1 month"
        ExpiresByType image/png "access plus 1 month"
        ExpiresByType image/jpeg "access plus 1 month"
    </IfModule>
</Directory>
~~~
Em Debian/Ubuntu, `sudo a2enmod expires` habilita o módulo; valide antes de recarregar. Para arquivos com nomes baseados em hash, prazos maiores podem ser adequados. Não defina cache longo de forma ampla para respostas autenticadas, dinâmicas ou com dados pessoais. Controle invalidação e versões; não use regras globais de no-store para todos os arquivos sem necessidade.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="segurança"></a>

## Cabeçalhos e exposição de versão

Exemplos para Apache; valide compatibilidade com a aplicação:

~~~apache
ServerTokens Prod
ServerSignature Off

<IfModule mod_headers.c>
    Header always set X-Content-Type-Options "nosniff"
    Header always set X-Frame-Options "SAMEORIGIN"
</IfModule>
~~~
ServerTokens e ServerSignature reduzem informações expostas, não corrigem vulnerabilidades. X-Frame-Options pode afetar embeds legítimos; considere CSP frame-ancestors conforme requisitos. X-XSS-Protection é legado e não deve ser tratado como proteção moderna. Use TLS, atualizações, restrições de acesso e CSP adequada. Cache de respostas privadas deve ser definido conforme sensibilidade, e não com cabeçalhos globais contraditórios.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Apache — apachectl](https://httpd.apache.org/docs/2.4/programs/apachectl.html)
- [Apache — mod_deflate](https://httpd.apache.org/docs/2.4/mod/mod_deflate.html)
- [Apache — mod_expires](https://httpd.apache.org/docs/2.4/mod/mod_expires.html)
- [Nginx — controle de processos](https://nginx.org/en/docs/control.html)
- [Certbot](certbot.md)
- [OpenSSL — TLS e certificados](openssl.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
