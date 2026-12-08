# Goxel pelo navegador

[Abrir no GitHub Codespaces](https://codespaces.new/pycojvr-netizen/goxel)

O aplicativo e a renderização 3D executam no servidor do Codespaces. Seu navegador
exibe a tela remota e envia seus comandos. Não é necessário instalar o Goxel no PC.
Esta configuração usa Mesa/llvmpipe no processador remoto, sem depender de GPU.

## Primeira utilização

1. Abra o link acima, selecione a branch `master` e a máquina de **2 núcleos**.
2. Clique em **Create codespace**. Aguarde a construção do ambiente e a mensagem
   **Instalação concluída** no terminal. A primeira vez pode levar vários minutos.
3. Na aba **PORTS / PORTAS**, encontre **6080 — Tela do Goxel** e clique no globo
   **Open in Browser / Abrir no navegador**. A aba também pode abrir automaticamente.
4. Clique em **Connect / Conectar** e informe a senha **vscode**.
5. O Goxel abre automaticamente. Se fechar sua janela, execute no terminal:

   ```bash
   bash .devcontainer/start-goxel.sh --background
   ```

Mantenha a porta 6080 com visibilidade **Private / Privada**. O endereço de acesso
é criado pelo Codespaces para a sua sessão. Este repositório não fornece um link
fixo de desktop já em execução.

## Arquivos e modelos

Salve os modelos em `/workspaces/goxel/projetos` (ou na pasta `projetos` dentro do
repositório, caso o workspace tenha outro nome). O launcher abre o Goxel a partir
dessa pasta. Ela é ignorada pelo Git para evitar publicar modelos por acidente.

Para enviar uma referência ou modelo, use **Upload / Carregar** no explorador de
arquivos do Codespaces. Para baixar um resultado, clique com o botão direito no
arquivo e escolha **Download / Baixar**.

Os arquivos do workspace permanecem ao parar e reiniciar o mesmo Codespace.
**Antes de excluir o Codespace, baixe seus modelos ou copie-os para outro destino.**
Excluir o Codespace também exclui arquivos que não foram salvos fora dele.

## Uso gratuito e encerramento

O Codespaces tem cotas mensais de computação e armazenamento. Esta configuração
não inicia um Codespace por conta própria e não habilita cobranças. Verifique seu
saldo e orçamento antes de criar a máquina. Não aumente o orçamento pago se quiser
permanecer dentro da cota gratuita.

Ao terminar, abra [Seus Codespaces](https://github.com/codespaces), clique em **…**
ao lado deste ambiente e em **Stop codespace / Parar codespace**. Apenas fechar a
aba não garante a interrupção imediata da computação. O armazenamento continua
contando enquanto o Codespace existir, mesmo parado.

## Se a tela não abrir

- Aguarde a conclusão de `postCreateCommand`: o Goxel precisa ser compilado uma vez.
- Se criou o Codespace antes desta configuração, execute **Codespaces: Rebuild
  Container** na paleta de comandos (`Ctrl+Shift+P`).
- Para tentar novamente a instalação, execute `bash .devcontainer/setup.sh`.
- Para verificar a inicialização do aplicativo, execute:

  ```bash
  cat "$HOME/.local/state/goxel-cloud/desktop.log"
  ```

- Para conferir o suporte OpenGL remoto, execute `glxinfo -B`. O renderizador
  esperado é `llvmpipe`.
- A renderização usa CPU. Modelos grandes e ray tracing podem ficar lentos.

## Referências

- [Desktop pelo navegador: desktop-lite](https://github.com/devcontainers/features/tree/main/src/desktop-lite)
- [Cotas e cobrança do Codespaces](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces)
- [Parar e reiniciar um Codespace](https://docs.github.com/en/codespaces/developing-in-a-codespace/stopping-and-starting-a-codespace)
