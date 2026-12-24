
# WSL
> Para trabalhar com o WSL (Windows Subsystem for Linux), execute o PowerShell como administrador.

## Sumário

- [Atualizando o WSL](#atualizando-o-wsl)
- [Selecionando a versão](#selecionando-a-versão)
- [Mudando a versão de uma distribuição](#mudando-a-versão-de-uma-distribuição)
- [Exibindo distribuições existentes](#exibindo-distribuições-existentes)
- [Instalando distribuições](#instalando-distribuições)
- [Acessando distribuições](#acessando-distribuições)
- [Exibindo as distribuições instaladas](#exibindo-as-distribuições-instaladas)
- [Parando todas as instâncias ativas](#parando-todas-as-instâncias-ativas)
- [Parando uma distribuição](#parando-uma-distribuição)
- [Removendo uma distribuição](#removendo-uma-distribuição)
- [Limitando recursos da máquina principal](#limitando-recursos-da-máquina-principal)
- [Pacotes básicos para instalar nas distribuições Ubuntu](#pacotes-básicos-para-instalar-nas-distribuições-ubuntu)
- [Resumo dos principais comandos](#resumo-dos-principais-comandos)
- [Referências](#referências)

## Atualizando o WSL
```sh
wsl --update
```

## Selecionando a versão
**Sintaxe**

`wsl --set-default-version <numero-da-versao>`

**Exemplo de uso:**
```sh
wsl --set-default-version 2
```

## Mudando a versão de uma distribuição
**Sintaxe**

`wsl --set-version <nome-da-distribuicao> <numero-da-versao>`

**Exemplo de uso:**
```sh
wsl --set-version Ubuntu 1
```
> **Observação:** Atualmente existem apenas duas versões do WSL. O Docker funciona apenas com WSL 2.

## Exibindo distribuições existentes
```sh
wsl --list --online
```

## Instalando distribuições
**Sintaxe**

`wsl --install -d <nome-da-distribuicao>`

**Exemplo de uso:**
```sh
wsl --install -d Ubuntu
```

## Acessando distribuições
**Sintaxe**

`wsl.exe -d <nome-da-distribuicao>`

**Exemplo de uso:**
```sh
wsl.exe -d Ubuntu
```

## Exibindo as distribuições instaladas
```sh
wsl --list -v
```

## Parando todas as instâncias ativas
```sh
wsl --shutdown
```

## Parando uma distribuição
**Sintaxe**

`wsl --terminate <nome-da-distribuicao>`

**Exemplo de uso:**
```sh
wsl --terminate Ubuntu
```

## Removendo uma distribuição
**Sintaxe**

`wsl --unregister <nome-da-distribuicao>`

**Exemplo de uso:**
```sh
wsl --unregister Ubuntu
```

## Limitando recursos da máquina principal
Edite o arquivo:

`C:\Users\<seu_usuario>\.wslconfig`

```ini
[wsl2]
memory=8GB
processors=4
swap=1GB
```

## Pacotes básicos para instalar nas distribuições Ubuntu
```sh
apt-get update && \
apt-get install -y iproute2 net-tools iputils-ping dnsutils traceroute curl wget
```

## Resumo dos principais comandos
```sh
wsl --list -v
wsl --list --online
wsl --install -d Ubuntu
wsl --shutdown
wsl --unregister Ubuntu
```

## Referências

- [Configurações avançadas do WSL (.wslconfig)](https://learn.microsoft.com/pt-br/windows/wsl/wsl-config#configuration-setting-for-wslconfig)
- [WSL2 + Docker — material de estudo](https://github.com/codeedu/wsl2-docker-quickstart)
- [VS Code — Desenvolvimento remoto](vscode.md)
