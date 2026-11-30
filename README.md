# CodeX_ Linux

Projeto de distribuição **Linux From Scratch (LFS)** com objetivo de chegar a uma ISO live com LXQt.

## Estado atual

O workflow **LFS source preparation** descarrega os manifestos oficiais do livro LFS 12.3-systemd. O download de todos os arquivos (vários GB) é opcional e não corre no runner padrão. Esta etapa **não compila ainda o sistema, não cria root filesystem e não gera ISO**. Os scripts `scripts/check-host.sh`, `scripts/prepare-lfs-tree.sh`, `scripts/fetch-lfs-sources.sh` e `scripts/validate-lfs-workspace.sh` verificam ferramentas, preparam a árvore isolada, obtêm os manifestos e geram um relatório da preparação.

## Executar

No GitHub, abre **Actions → LFS source preparation → Run workflow**. Podes escolher se queres só os manifestos ou também descarregar e validar todos os arquivos (vários GB). O workflow também corre quando scripts ou a configuração do próprio workflow mudam em `main`.

## Etapas do projeto

1. Obter e validar fontes LFS.
2. Automatizar a toolchain temporária e o sistema base seguindo o livro LFS systemd.
3. Construir kernel e root filesystem de arranque.
4. Criar a imagem live e validar o arranque em QEMU.
5. Adicionar as dependências do BLFS para Xorg, áudio e LXQt.
6. Publicar a ISO como artefacto/release.

O runner hospedado do GitHub tem recursos e duração limitados para uma compilação LFS completa. As etapas serão separadas e medidas antes de tentar compilar toda a distribuição num único job.

Referências: [livro LFS 12.3-systemd](https://www.linuxfromscratch.org/lfs/view/12.3-systemd/) e [downloads oficiais](https://www.linuxfromscratch.org/lfs/downloads/12.3-systemd/).
