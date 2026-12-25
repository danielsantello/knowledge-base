# Postfix - Diagnóstico de e-mail e filas

[Base de Conhecimento](../README.md) › Infraestrutura

<a id="sumário"></a>

## Sumário

- [DNS e conexão SMTP](#dns)
- [Inspecionar e processar a fila](#filas)
- [Logs e configuração](#logs)
- [Referências](#referências)

<a id="dns"></a>

## DNS e conexão SMTP

~~~sh
dig MX example.org
openssl s_client -starttls smtp -connect mail.example.org:25 \\
  -servername mail.example.org -verify_hostname mail.example.org -verify_return_error
~~~
Use o MX real de um domínio que você administra. Após estabelecer TLS, EHLO identifica o cliente e QUIT encerra a sessão. Não envie mensagens de teste para terceiros sem autorização. A porta 25 é usada entre servidores e pode estar bloqueada pelo provedor; submissão autenticada normalmente usa 587 (STARTTLS) ou 465 (TLS implícito), conforme o ambiente. O antigo teste por telnet não é adequado para transmitir credenciais ou conteúdo. DNS MX informa destino de entrega, não garante funcionamento. SPF, DKIM e DMARC devem ser configurados conforme o domínio e provedor.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="filas"></a>

## Inspecionar e processar a fila

~~~sh
postqueue -p
mailq
sudo qshape deferred
postqueue -j | wc -l
~~~
postqueue -j (Postfix 3.1+) retorna registros JSON, um por mensagem, oferecendo uma contagem aproximada em uma fila ativa. qshape agrupa mensagens por idade e domínio, útil para identificar atrasos. Investigue o motivo das falhas antes de forçar nova tentativa.

Depois de corrigir a causa, um administrador pode solicitar processamento da fila:

~~~sh
sudo postqueue -f
~~~

Evite flush repetido, pois pode reduzir o desempenho. Não reduza maximal_queue_lifetime ou bounce_queue_lifetime a zero como rotina: isso pode fazer mensagens expirarem em falhas temporárias.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="logs"></a>

## Logs e configuração

~~~sh
sudo journalctl -u postfix -n 100 --no-pager
sudo tail -F /var/log/mail.log
postconf -n
postconf maximal_queue_lifetime bounce_queue_lifetime
~~~
O local de logs depende do sistema e da configuração de syslog/journald. pflogsumm pode gerar relatórios se instalado e compatível com o formato. Não zere logs ativos; utilize a rotação configurada. Evite compartilhar conteúdo de emails, endereços e detalhes de infraestrutura. Após alterações planejadas, valide com postfix check e recarregue o serviço apropriado. Este documento é diagnóstico, não um guia para provisionar servidor SMTP público.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Postfix - postqueue](https://www.postfix.org/postqueue.1.html)
- [Postfix - qshape](https://www.postfix.org/qshape.1.html)
- [Postfix - postconf](https://www.postfix.org/postconf.5.html)
- [Linux - serviços e logs](linux/services-and-logs.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
