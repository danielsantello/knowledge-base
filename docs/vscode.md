# VS Code - Desenvolvimento remoto e organização do Explorer

[Base de Conhecimento](../README.md)

<a id="sumário"></a>
## Sumário

- [Desenvolvimento remoto](#remoto)
- [Ocultando arquivos no Explorer](#explorer)

<a id="remoto"></a>
## Desenvolvimento remoto

O pacote de extensões **Remote Development** da Microsoft reúne ferramentas para trabalhar em ambientes remotos, incluindo WSL, Remote - SSH e Dev Containers.

No WSL, instale o VS Code no Windows, habilite a extensão WSL e, no terminal Linux, abra o diretório do projeto:

```sh
cd ~/projects/meu-projeto
code .
```

Confirme que a janela do VS Code está conectada à distribuição correta. As extensões necessárias ao projeto podem precisar ser instaladas no ambiente remoto.

- [Desenvolvimento no WSL](https://code.visualstudio.com/docs/remote/wsl)
- [Remote Development](https://code.visualstudio.com/docs/remote/remote-overview)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="explorer"></a>
## Ocultando arquivos no Explorer

Abra a paleta de comandos com Ctrl + Shift + P e selecione **Preferences: Open User Settings (JSON)**. Adicione ou mescle a propriedade abaixo no objeto JSON existente:

```json
{
  "files.exclude": {
    "**/.git": true,
    "**/.svn": true,
    "**/.hg": true,
    "**/.DS_Store": true,
    "**/Thumbs.db": true,
    "**/.cache": true,
    "**/.config": true,
    "**/.copilot": true,
    "**/.docker": true,
    "**/.dotnet": true,
    "**/.landscape": true,
    "**/.local": true,
    "**/.ssh": true,
    "**/.vscode-remote-containers": true,
    "**/.vscode-server": true,
    "**/.bash_history": true,
    "**/.bash_logout": true,
    "**/.bashrc": true,
    "**/.gitconfig": true,
    "**/.motd_shown": true,
    "**/.wget-hsts": true
  }
}
```

Esta lista é opcional e foi pensada para reduzir ruído ao navegar por diretórios Linux/WSL. Prefira abrir apenas a pasta do projeto e ajuste os padrões ao contexto. Configurações de usuário, remotas ou do workspace têm escopos distintos; use as configurações remotas quando quiser aplicar o filtro apenas naquele ambiente.

> [!IMPORTANT]
> `files.exclude` altera a visualização no Explorer, não remove arquivos e não os protege nem impede que sejam versionados. Utilize `.gitignore` e controles de acesso adequados. Ao editar JSON, não duplique a propriedade `files.exclude`.

[Configurações de usuário e workspace](https://code.visualstudio.com/docs/configure/settings).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>
