# Docker — Segurança e análise de imagens

[Base de Conhecimento](../README.md) / [Docker](docker.md)

<a id="sumário"></a>
## Sumário

- [Origem, integridade e assinatura](#origem)
- [Analisando vulnerabilidades com Trivy](#trivy)
- [Credenciais e dados sensíveis](#segredos)

<a id="origem"></a>
## Origem, integridade e assinatura

Imagens oficiais ou de fornecedores verificados são um ponto de partida, não uma garantia de ausência de vulnerabilidades. Utilize versões mantidas, fixe tags ou digests conforme a política de atualização e verifique a procedência. Um digest fixa o conteúdo, mas sozinho não prova quem publicou a imagem.

O Docker Content Trust (DCT/Notary v1), utilizado em exemplos antigos com `DOCKER_CONTENT_TRUST=1`, está em processo de descontinuação para imagens oficiais. Não o adote como padrão para novos projetos. Avalie soluções de assinatura e verificação como Sigstore/Cosign ou Notation conforme a cadeia de distribuição. Não confunda assinatura com análise de vulnerabilidades.

- [Docker Content Trust](https://docs.docker.com/engine/security/trust/)
- [Retiring Docker Content Trust](https://www.docker.com/blog/retiring-docker-content-trust/)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="trivy"></a>
## Analisando vulnerabilidades com Trivy

Trivy identifica vulnerabilidades conhecidas e outros riscos conforme os scanners habilitados. Instale uma versão mantida conforme a [documentação de instalação](https://www.trivy.dev/docs/latest/getting-started/installation/), selecionando o pacote apropriado ao sistema e à arquitetura. Evite copiar comandos antigos que fixam versões obsoletas da ferramenta.

```sh
trivy version
trivy image nginx:alpine
trivy image --severity HIGH,CRITICAL nginx:alpine
trivy image --severity HIGH,CRITICAL --exit-code 1 nginx:alpine
```

O último exemplo permite bloquear uma etapa de CI quando a análise retornar vulnerabilidades das severidades selecionadas. Mantenha o banco de vulnerabilidades atualizado; analise falsos positivos, disponibilidade de correções e contexto de execução. Um relatório sem achados não certifica a segurança da imagem.

[Referência do comando trivy image](https://trivy.dev/docs/latest/references/configuration/cli/trivy_image/).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>

<a id="segredos"></a>
## Credenciais e dados sensíveis

Nunca versione tokens de registry, chaves privadas, senhas de banco, arquivos `.env` reais ou dumps. Use placeholders em `.env.example` e ferramentas apropriadas de gestão de segredos no ambiente real. Se uma credencial for exposta, revogue ou rotacione; apagar o texto de um commit não elimina versões anteriores.

Veja [autenticação no Docker Hub](dockerfile.md#autenticação-com-token-de-acesso) e [camadas e persistência](docker-concepts.md#persistencia).

<div align="right"><a href="#sumário">Sumário [↑]</a></div>

<div align="center">· · ·</div>
