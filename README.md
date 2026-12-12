# Caelestia no Ubuntu com Hyprland

Guia em português baseado em uma instalação real no **Ubuntu 26.04.1 LTS**, em um **ASUS VivoBook X1504VA**, com Intel i5-1334U, GPU Intel/i915 e **6,9 GiB de RAM utilizável**.

O objetivo é usar o Shell, CLI e dotfiles oficiais do Caelestia, preservando GNOME e GDM como recuperação. Este repositório é uma adaptação independente para Ubuntu; não é uma distribuição oficial do Caelestia.

**Estado: instalação original funcional; reprodução completa em máquina limpa ainda não realizada.** Exemplos refletem a base verificada em 12/12/2026. Leia cada etapa antes de executar. Os comandos estão escritos para Bash: se usa Fish, abra `bash` para seguir os blocos.

## Comece aqui

1. [Instalação completa](docs/INSTALL.md): auditoria, backup, Nix, Hyprland, Shell, dotfiles, GPU, sessão GDM e portais.
2. [Personalização](docs/CONFIGURATION.md): Nexus, wallpapers, cores dinâmicas, teclado, touchpad, Files e Zen.
3. [Todos os atalhos configurados](docs/SHORTCUTS.md).
4. [Problemas e correções](docs/TROUBLESHOOTING.md): congelamento, ZRAM, PAM, ícones e IPC.
5. [Recuperação, manutenção e desinstalação](docs/RECOVERY.md).
6. [O que realmente foi validado](docs/VALIDATION.md).

## Por que Nix?

Os dotfiles desta revisão usam `hyprland.lua`. O Hyprland 0.53.3 oferecido pelo Ubuntu auditado não atende essa configuração. Na instalação real, usamos Hyprland 0.57.2, Quickshell 0.3.2 e Qt 6.12.0 via Nix. Os componentes do Shell devem vir do mesmo flake/lock; misturar Qt do Ubuntu e bibliotecas Qt do Nix causou erro de ligação no diagnóstico.

O driver do kernel continua sendo o **i915 nativo do Ubuntu**. Nix fornece componentes do espaço de usuário; não instala um novo driver de kernel.

## Limites deste guia

- Houve congelamento severo durante build Nix sem limites adequados. Use `max-jobs = 1`, `cores = 2`, simulação e monitoramento.
- Swap e ZRAM ajudam, mas não substituem RAM. Um limite de memória pode fazer o build falhar.
- A correção PAM documentada foi testada com senha local; não representa suporte a impressão digital, reconhecimento facial, LDAP ou política corporativa.
- Não execute o instalador Arch/pacman dos dotfiles no Ubuntu.
- Não há instalador automático que substitua seus arquivos pessoais.

## Fontes oficiais

- [Caelestia Shell e configurações](https://github.com/caelestia-dots/shell)
- [Dotfiles e manifesto](https://github.com/caelestia-dots/caelestia)
- [Caelestia CLI](https://github.com/caelestia-dots/cli)
- [Hyprland](https://github.com/hyprwm/Hyprland)
- [Hyprland em outras distribuições com Nix](https://wiki.hypr.land/Nix/Hyprland-on-other-distros/)
- [nixGL](https://github.com/nix-community/nixGL)
- [Configuração do Nix](https://nix.dev/manual/nix/stable/command-ref/conf-file.html)

Os links oficiais são referência; a receita usa revisões fixadas para evitar mudanças silenciosas. Licença: GPL-3.0, incluindo os patches derivados do Caelestia. Veja [créditos](NOTICE.md).
