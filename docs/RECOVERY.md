# Recuperação e manutenção

## Retornar ao GNOME

Salve o trabalho e selecione **Ubuntu** no GDM ao iniciar outra sessão. Se Hyprland estiver travado, use uma TTY com Ctrl+Alt+F3. Encerrar a sessão atual perde trabalho não salvo: não mate processos indiscriminadamente.

## Rollback Nix

```bash
nix --extra-experimental-features 'nix-command flakes' profile history
nix --extra-experimental-features 'nix-command flakes' profile rollback
```

O rollback restaura a geração anterior do perfil, não arquivos de `~/.config`. Perfis de root e usuário são diferentes; confira quem instalou cada pacote. A máquina original manteve Shell antigo no perfil com prioridade 5 e corrigido com prioridade 4 (menor número vence). Uma instalação nova pode ter apenas uma versão. Reinicie o Shell no terminal Hyprland depois do rollback.

## Restaurar configurações

Liste o backup antes de extrair: `tar -tzf CAMINHO_DO_BACKUP`. Extraia em pasta temporária, compare e copie somente os arquivos necessários. Não restaure todo o HOME por cima. Preserve mudanças feitas após o backup.

## Atualizações

Registre versões e salve os arquivos antes. Atualize componentes em conjunto, revise o `flake.lock` e faça dry-run. Confirme que o patch ainda se aplica com `git apply --check`. Atualizar o Shell pode corrigir o problema a montante ou tornar o patch incompatível. Não reutilize hashes `/nix/store` de outra máquina como instrução de instalação.

Evite `caelestia update` neste fluxo Ubuntu: a rotina geral dos dotfiles foi feita para o ecossistema Arch. Use o gerenciador de pacotes correspondente a cada origem e valide o ambiente após atualizar.

## Desinstalar

Primeiro inicie uma sessão GNOME e confirme áudio, rede e login. Remova só a entrada `/usr/share/wayland-sessions/caelestia.desktop` e o launcher `/usr/local/bin/caelestia-session` criados pelo guia. Liste `nix profile list`, identifique nomes exatos e use `nix profile remove NOME` para os componentes desejados, em cada perfil onde foram instalados.

Arquive os diretórios Caelestia/Hyprland em vez de apagar suas preferências. Restaure serviços de portal de usuário a partir do backup. Retire `/etc/tmpfiles.d/caelestia-nix-pam.conf` somente quando nenhum Shell depender dele. Não remova o helper `/usr/sbin/unix_chkpwd`, que pertence ao Ubuntu. Não remova o Nix inteiro se outros aplicativos o usam.

Limpeza de gerações antigas e coleta de lixo eliminam opções de rollback. Faça somente após revisar e autorizar o que perderá. Não remova GNOME/GDM nem drivers Intel como parte da desinstalação.
