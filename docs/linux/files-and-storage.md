# Linux - Arquivos, diretórios e discos

[Base de Conhecimento](../../README.md) › [Linux](README.md)

<a id="sumário"></a>

## Sumário

- [Listagem e padrões](#navegação)
- [Criar diretórios e arquivos](#criação)
- [Localizando arquivos e conteúdo](#busca)
- [Copiando, movendo e removendo](#cópia)
- [Espaço em disco e sistemas de arquivos](#discos)
- [Redimensionamento de discos virtuais](#resize)
- [Finais de linha CRLF e LF](#finais)
- [Referências](#referências)

<a id="navegação"></a>

## Listagem e padrões

~~~sh
pwd
pwd -L
pwd -P
cd
cd ..
cd -
cd "$HOME"
ls -lah
ls -F
ls -ltr
ls -R ./src
ls -- *.sh
ls -- ????.sh
ls -- [os]*.sh
ls -- [!os]*.sh
ls -- [A-Z]*.sh
~~~
`pwd` mostra o diretório atual. No Bash, `pwd -L` mostra o caminho lógico, que pode conter links simbólicos; `pwd -P` mostra o caminho físico, resolvendo esses links. `cd` sem argumento vai para HOME; `cd ..` sobe um nível e `cd -` volta ao diretório anterior. `-F` acrescenta indicadores de tipo aos nomes, como / para diretórios. `-l` detalha; `-a` inclui arquivos ocultos; `-h` mostra unidades legíveis; `-r` inverte a ordenação; `-R` percorre subdiretórios. Os padrões são expandidos pelo shell e distinguem maiúsculas/minúsculas conforme o ambiente. `?` corresponde a um caractere. Para visualizar uma árvore, consulte [tree](../tree.md). Para inspecionar as expansões de padrões antes de executar outro comando, use `echo *.sh` ou `printf '%s\n' *.sh`; se nenhum arquivo corresponder, no Bash padrão o padrão permanece literal. `echo "$HOME"` exibe a expansão da variável HOME.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="criação"></a>

## Criar diretórios e arquivos

~~~sh
mkdir exemplo
mkdir -p exemplo/subdiretorio
touch exemplo/arquivo.txt
touch -c exemplo/arquivo.txt
stat exemplo/arquivo.txt
~~~
mkdir cria diretórios; -p cria pais ausentes e não falha apenas porque o diretório de destino já existe. touch cria um arquivo vazio se não existir; se existir, não altera seu conteúdo, mas por padrão atualiza os tempos de acesso e modificação. -c não cria um arquivo ausente. -a e -m modificam respectivamente acesso e modificação. stat exibe metadados; a data de mudança de inode e a data de criação não são equivalentes ao tempo de modificação.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="busca"></a>

## Localizando arquivos e conteúdo

~~~sh
find . -maxdepth 1 -type f -printf '.' | wc -c
find /etc -type f -name 'php.ini'
find /etc -type f -name '*.conf'
find . -type d -name 'cache'
grep -R -n -- 'texto procurado' ./src
command -v curl
~~~
O primeiro comando conta somente arquivos regulares naquele nível (sem depender de nomes com quebra de linha). Prefira restringir o caminho a pesquisar. Em sistemas GNU/Linux, `locate` consulta um índice, não o disco diretamente. Em Debian/Ubuntu, quando disponível, instale `plocate` e atualize o índice:

~~~sh
sudo apt install plocate
sudo updatedb
locate libcurl.so.4
file arquivo.txt
file -b arquivo.txt
~~~
O índice do locate é atualizado periodicamente: arquivos recém-criados podem não aparecer. `file` identifica o tipo de conteúdo a partir de características do arquivo, não apenas da extensão; `-b` omite o nome.
Para comandos do shell, `command -v` também encontra built-ins; `which` normalmente procura executáveis no PATH.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="cópia"></a>

## Copiando, movendo e removendo

~~~sh
cp -i arquivo1.txt arquivo2.txt
cp -iv arquivo1.txt arquivo2.txt destino/
cp -ip arquivo.txt destino/
cp -a origem/ destino/
mv -i arquivo.txt novo-nome.txt
mv -iv arquivo1.txt arquivo2.txt destino/
rmdir diretorio-vazio/
rm -i arquivo.txt
rm -ri diretorio-de-teste/
~~~
Com dois arquivos, cp copia o conteúdo da origem sobre o destino (se permitido); ao copiar várias origens, o último argumento deve ser um diretório existente. `cp -p` preserva metadados possíveis; `-r` copia recursivamente, `-a` preserva links e atributos conforme permissões e filesystem. `-i` pede confirmação; `-v` exibe operações. Evite `-f` e remoções recursivas forçadas como rotina. `mv` renomeia ou move arquivos; quando o destino já existe, pode sobrescrevê-lo, por isso use -i. Em sistemas de arquivos diferentes, mover pode envolver cópia e remoção. `rmdir` remove somente diretórios vazios; `rm -r` remove uma árvore inteira, inclusive conteúdo. `-f` dispensa confirmação e ignora arquivos inexistentes, não garante superar permissões. Confira o caminho e os dados antes de qualquer exclusão; a remoção com `rm` não envia para a lixeira.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="discos"></a>

## Espaço em disco e sistemas de arquivos

~~~sh
df -h
df -h -x tmpfs -x devtmpfs
df -kh /var
du -sh ./storage
du -sb ./storage
du -sk ./storage
du -sm ./storage
lsblk -f
findmnt
~~~
`df` mede espaço do sistema de arquivos; `du` estima uso de arquivos e diretórios. No GNU du, `-b` mostra tamanho aparente em bytes; `-k` e `-m` usam blocos de 1024 e 1048576 bytes. Não combine essas opções com `-h` esperando valores fixos. A diferença entre `df` e `du` pode envolver arquivos removidos ainda abertos por processos, permissões, montagens e metadados. `lsblk -f` mostra filesystem e UUID; `findmnt` mostra pontos de montagem.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="resize"></a>

## Redimensionamento de discos virtuais

A expansão de um disco virtual não amplia automaticamente suas partições e sistemas de arquivos. Em VirtualBox, com máquina desligada, backup validado e formato de disco compatível, consulte `VBoxManage modifymedium disk` na documentação oficial. No convidado, identifique partições com `lsblk -f`, `findmnt` e `fdisk -l`. Procedimentos de expansão dependem de LVM, tipo de filesystem, posição da partição e layout. `resize2fs` é para ext2/3/4, não para XFS. Não delete a swap nem altere o fstab genericamente; preserve UUIDs e plano de recuperação. [VirtualBox - VBoxManage](https://docs.oracle.com/en/virtualization/virtualbox/7.2/user/vboxmanage.html).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="finais"></a>

## Finais de linha CRLF e LF

O erro `/bin/bash^M: bad interpreter` pode ser causado por finais de linha CRLF em scripts executados no Linux. Inspecione primeiro:

~~~sh
file meu_script.sh
sed -n '1,3l' meu_script.sh
~~~
Em um arquivo de texto sob sua responsabilidade, faça backup e converta:

~~~sh
sed -i.bak 's/\r$//' meu_script.sh
chmod u+x meu_script.sh
~~~
Alternativa: `dos2unix meu_script.sh`, após instalar o pacote dos2unix. Padronize no Git com [.gitattributes](../git/setup.md#eol).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="referências"></a>

## Referências

- [Leitura e comparação de texto](text-tools.md)
- `man file`, `man locate`, `man mkdir`, `man touch`, `man rmdir`

- `man ls`, `man cp`, `man find`, `man du`, `man df`, `man lsblk`
- [GNU Coreutils](https://www.gnu.org/software/coreutils/manual/coreutils.html)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
