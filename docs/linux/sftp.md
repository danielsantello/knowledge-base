# Linux — SFTP com OpenSSH

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Conexão e transferência](#cliente)
- [Conta restrita a SFTP — exemplo Debian/Ubuntu](#restrito)
- [Validar antes de aplicar](#validação)
- [Referências](#referências)

<a id="cliente"></a>

## Conexão e transferência

SFTP usa o protocolo SSH para transferência de arquivos (não é FTP nem FTPS). Verifique a chave do host por um canal confiável. Utilize [autenticação por chaves](../ssh-keys.md).

~~~sh
sftp usuario@example.org
# porta alternativa:
sftp -P 2222 usuario@example.org
~~~

Comandos dentro do cliente:

~~~text
pwd
lpwd
ls
lls
cd upload
put arquivo.txt
get retorno.txt
bye
~~~

pwd/ls atuam no servidor e lpwd/lls na máquina cliente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="restrito"></a>

## Conta restrita a SFTP — exemplo Debian/Ubuntu

Em uma VM de teste com OpenSSH, crie um grupo e uma conta de transferência limitada. O usuário não precisa de sudo.

~~~sh
sudo groupadd sftpusers
sudo useradd -g sftpusers -M -d /upload -s /usr/sbin/nologin sftp-exemplo
sudo install -d -o root -g root -m 755 /sftp /sftp/sftp-exemplo
sudo install -d -o sftp-exemplo -g sftpusers -m 750 /sftp/sftp-exemplo/upload
sudo install -d -o root -g root -m 755 /etc/ssh/authorized_keys
~~~

Use contas com UID exclusivo. Cadastre apenas a chave pública do cliente em /etc/ssh/authorized_keys/sftp-exemplo (arquivo de propriedade root, modo 644, sem escrita por outros). Avalie o estado de bloqueio/expiração da conta e as regras PAM da distribuição para que a autenticação por chave seja permitida; não habilite senha ou root remoto para contornar falhas.

Exemplo de bloco ao final de sshd_config (confirme compatibilidade com a versão, regras Match e política local):

~~~sshconfig
Match Group sftpusers
    ChrootDirectory /sftp/%u
    ForceCommand internal-sftp -d /upload
    AuthorizedKeysFile /etc/ssh/authorized_keys/%u
    PubkeyAuthentication yes
    AuthenticationMethods publickey
    PasswordAuthentication no
    DisableForwarding yes
    PermitTTY no
~~~

Todos os componentes do ChrootDirectory devem pertencer ao root e não podem ser graváveis por grupo/outros. A subpasta upload pode pertencer ao usuário. Cada conta recebe seu chroot próprio. Não conceda login root nem reutilize UIDs.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="validação"></a>

## Validar antes de aplicar

~~~sh
sudo sshd -t
sudo sshd -T -C user=sftp-exemplo,host=localhost,addr=127.0.0.1
sudo systemctl reload ssh
~~~
Mantenha uma sessão administrativa aberta e acesso de recuperação. O nome da unit pode ser ssh ou sshd. Teste em outra sessão se a conta consegue apenas transferir arquivos na pasta autorizada, não abrir shell, criar túneis ou acessar outros diretórios. Teste também o SSH administrativo e investigue logs sem publicar dados sensíveis.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [OpenSSH — sshd_config](https://man.openbsd.org/sshd_config)
- [OpenSSH — sftp](https://man.openbsd.org/sftp)
- [SSH — autenticação por chaves](../ssh-keys.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
