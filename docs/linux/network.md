# Linux - Rede, IP e DNS

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Endereços, rotas, portas e vizinhos](#diagnóstico)
- [Resolução DNS](#dns)
- [Configuração persistente de rede](#configuração)
- [Referências](#referências)

<a id="diagnóstico"></a>

## Endereços, rotas, portas e vizinhos

~~~sh
ip -br address
ip link show
ip route show
ip neigh show
ss -tuln
sudo ss -tulpn
ss -tn state established '( sport = :80 )'
~~~
`ip address` lista endereços por interface; `ip route` mostra rotas, inclusive gateway padrão; `ip neigh` lista cache de vizinhos IPv4/IPv6 (substitui consultas antigas com arp). `ss` inspeciona sockets, substituindo netstat em sistemas modernos. Uma porta escutando não garante acesso externo: há firewall, NAT e regras do provedor. Conexões TCP estabelecidas na porta 80 não equivalem à quantidade de requisições HTTP ou usuários.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="dns"></a>

## Resolução DNS

~~~sh
getent hosts example.org
cat /etc/resolv.conf
dig example.org
~~~
`dig` está no pacote dnsutils ou bind9-dnsutils, conforme a distribuição. `getent` usa a configuração de resolução do sistema, incluindo /etc/hosts quando aplicável. Em sistemas com systemd-resolved:

~~~sh
resolvectl status
resolvectl query example.org
~~~
`/etc/resolv.conf` pode ser gerenciado automaticamente; não o sobrescreva. Se for necessário limpar cache do resolvedor, `resolvectl flush-caches` é específico do systemd-resolved. O navegador pode ter cache próprio e interfaces internas mudam entre versões; use as opções de limpeza documentadas para a versão utilizada. Não confunda hostname local com registros DNS externos.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="configuração"></a>

## Configuração persistente de rede

A ferramenta responsável pela rede depende da instalação: ifupdown (Debian tradicional), Netplan, NetworkManager ou systemd-networkd. Verifique primeiro `ip address`, `ip route` e quem gerencia a interface. O antigo /etc/network/interfaces não se aplica a todos os ambientes.

Um plano de IP estático inclui interface, endereço/prefixo, gateway e DNS de acordo com a rede real. Alterações podem derrubar a sessão SSH; utilize acesso de console e procedimento de rollback. Não substitua toda a configuração nem reinicie a rede por SSH sem garantir recuperação.

Em WSL, respeite o modo de rede e as configurações do Windows. Para investigar um serviço externo, use seu hostname autorizado e a porta esperada, sem publicar configurações de redes privadas ou credenciais de modem.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- `man ip`, `man ip-neighbour`, `man ss`, `man resolvectl`
- [Debian - Network setup](https://www.debian.org/doc/manuals/debian-reference/ch05.en.html)
- [WSL](../wsl.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
