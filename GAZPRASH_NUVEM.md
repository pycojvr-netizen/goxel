# GazPrash no mesmo desktop do Goxel

Instalador do projeto original [2D to 3D Voxelizer](https://github.com/GazPrash/2d-to-3d-voxelizer),
fixado na revisão `65ccdf72b564567925a7ff3557960f08b4daed54`.

O aplicativo e a conversão executam no GitHub Codespaces. Você usa a tela remota
pela porta 6080, sem instalar o programa no seu computador. O instalador deve ser
executado no Codespace existente deste repositório; ele não cria outra máquina.

## Instalar e abrir

No **Terminal** do Codespaces, a partir da pasta do repositório, execute:

```bash
git pull --ff-only && bash .devcontainer/install-gazprash.sh
```

Aguarde a mensagem **Pronto**. A primeira instalação pode levar vários minutos.
Depois abra **PORTAS > 6080 > ícone de globo**. A janela se chama **pix2dTo3dApp**.

Para reabrir depois de fechar ou reiniciar o ambiente:

```bash
bash .devcontainer/start-gazprash.sh --background
```

## Primeiro teste

1. Clique em **Upload Image** na janela do aplicativo.
2. Abra a pasta `projetos/exemplos-gazprash` dentro do workspace e selecione
   **hatman.png**. No workspace padrão, o caminho completo é
   `/workspaces/goxel/projetos/exemplos-gazprash/hatman.png`.
3. Escolha **Single** para uma imagem, mantenha **Rounded** e os valores iniciais.
4. Clique em **Generate 3D**. Você poderá girar a prévia.
5. Use o botão de salvar do visualizador e grave o ZIP dentro de `projetos`.
   O ZIP contém OBJ e MTL; mantenha os dois arquivos juntos ao importar em outro editor.

Para usar sua arte, envie primeiro o PNG para a pasta `projetos` no explorador do
Codespaces e depois selecione-o pelo **Upload Image** do programa.

Comece com sprites pequenos, como 32×32 ou 64×64, com fundo transparente. Imagens
muito grandes geram muitos voxels; o editor original só permite edição até
50.000 voxels. A conversão de uma imagem usa a silhueta para calcular espessura;
não é uma IA que reconstrói automaticamente anatomia e detalhes escondidos.

## Dados e uso

- Código, aplicativo e exemplos ficam em `projetos/ferramentas` e
  `projetos/exemplos-gazprash`, que são ignorados pelo Git.
- A cópia do código não é sobrescrita se você tiver alterado seus arquivos.
- A instalação precisa de acesso à internet para baixar pacotes e dependências.
  Ela usa a máquina do Codespaces e consome sua cota de computação e armazenamento.
- Não há API de IA paga nem chave exigida pelo conversor.
- Baixe seus resultados antes de excluir o Codespace. Ao terminar, use
  **Stop codespace** em https://github.com/codespaces.
- Uma reconstrução do contêiner pode remover as bibliotecas do sistema. Nesse
  caso, rode novamente o instalador; os arquivos da pasta `projetos` são mantidos.

## Se não abrir

Confira o terminal da instalação. Para ler o log da janela:

```bash
cat ~/.local/state/gazprash/desktop.log
```

As bibliotecas WebKitGTK 4.1 e a tag `webkit2_41` seguem a orientação do Wails v2
para Ubuntu 24.04. O código original do conversor mantém sua licença MIT.
