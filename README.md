# CodeX_ Linux

Projeto para construir uma distribuição Linux baseada em Linux From Scratch (LFS), com objetivo de chegar a uma ISO live com LXQt.

## Estado

O repositório está a ser preparado. O workflow atual descarrega e verifica as fontes oficiais do LFS 12.3, mas ainda não produz um root filesystem, ISO ou ambiente LXQt.

## Plano

1. Automatizar toolchain temporária e sistema base conforme o livro LFS.
2. Construir kernel, initramfs e um sistema de arranque live.
3. Adicionar Xorg/Wayland e dependências do LXQt, sessão gráfica e áudio.
4. Empacotar e testar a ISO em QEMU antes de publicar releases.

A versão do livro e as fontes devem ser atualizadas em conjunto, seguindo a documentação oficial do LFS.
