# Problemas encontrados e correções

## Congelamento durante build

Na instalação original houve forte pressão de memória, aplicativos sem resposta e atrasos do GNOME superiores a 27 segundos. Não atribua toda falha exclusivamente ao Nix sem correlacionar sysstat/journal. O conjunto de medidas foi limitar paralelismo, priorizar substitutos binários, controlar RAM/swap do daemon e verificar espaço antes de continuar. Veja INSTALL.md.

Não rode coleta de lixo agressiva para ganhar espaço enquanto precisa de rollback. Não desative GNOME/GDM para “economizar RAM” durante o diagnóstico.

## ZRAM duplicada

Investigue antes de alterar:

```bash
systemctl status zramswap.service systemd-zram-setup@zram0.service --no-pager
systemctl is-enabled zramswap.service systemd-zram-setup@zram0.service
systemctl cat zramswap.service systemd-zram-setup@zram0.service
zramctl
swapon --show
```

Confira `/etc/default/zramswap`, `/etc/systemd/zram-generator.conf` e os diretórios `.conf.d`. zram-tools e zram-generator podem disputar o mesmo dispositivo. Escolha um gerenciador com backup e autorização; não execute `swapoff` sob pressão de memória. A confirmação de inicialização após a limpeza exige reboot autorizado. No histórico deste projeto, o reboot de confirmação ficou pendente.

## Sessão não aparece no GDM

Use launcher em `/usr/local/bin` com modo 0755 e entrada desktop com modo 0644. O GDM não deve depender de atravessar um HOME privado no `TryExec`. Preserve a sessão Ubuntu para recuperação.

## CLI retorna status 255 ao abrir Nexus

Execute `caelestia-shell list --all -j`. Se a sessão usa outro caminho `/nix/store/...`, o CLI pode procurar uma instância de outra versão. Reinicie o Shell no terminal do Hyprland depois de atualizar o perfil. Não conclua que Nexus não existe: esta revisão possui a interface.

## Senha correta não desbloqueia

O PAM do Nix esperava `/run/wrappers/bin/unix_chkpwd`, ausente no Ubuntu. A configuração original também tinha opções de faillock incompatíveis com a adaptação local. O patch usa `auth required pam_unix.so` no serviço PAM privado do Shell e um link tmpfiles para o helper Ubuntu.

Isso **não equivale a toda a política PAM de login do Ubuntu**: é uma adaptação para senha local, sem a política adicional de faillock do original. Não aplique em contas centralizadas, ambientes com política de tentativas ou MFA sem revisão especializada. Não altere `/etc/pam.d/common-auth` nem copie permissões setuid para binários Nix.

Verifique o helper nativo (`stat /usr/sbin/unix_chkpwd`) e instale o exemplo root-owned:

```bash
sudo install -m 0644 examples/caelestia-nix-pam.conf /etc/tmpfiles.d/caelestia-nix-pam.conf
sudo systemd-tmpfiles --create /etc/tmpfiles.d/caelestia-nix-pam.conf
readlink -f /run/wrappers/bin/unix_chkpwd
```

Os diretórios intermediários precisam pertencer a root e não ser graváveis por usuários comuns. O destino deve ser o helper mantido pelo Ubuntu. Na máquina original, um teste PAM em terminal e depois Super+L foram confirmados pelo usuário. Antes de testar em outra instalação, mantenha uma TTY acessível e uma sessão de recuperação. O repositório não coleta senhas nem instala um teste que armazene credenciais.

## Quadrados magenta e pretos no seletor

O diálogo é do Caelestia, não do Nautilus. O Hyprland oficial configurava `qtengine`, mas o runtime Qt disponível não tinha esse plugin. Usar `gtk3`, já presente, resolveu os ícones de pastas. Alguns ícones de arquivos continuaram falhando pelo provedor `Quickshell.iconPath` com fallback.

A solução confirmada foi o patch QML: arquivos comuns usam `Image` com o SVG correspondente de `/usr/share/icons/Papirus-Dark/64x64/mimetypes/`, e um ícone genérico existente quando necessário. Pastas e imagens mantêm seu caminho de exibição. Esse é o tema já utilizado no host; não há download de ícones.

O patch depende de **Papirus-Dark instalado e desses caminhos existirem**. Se outro computador usa Adwaita, Yaru ou outro tema, adapte a resolução de ícones antes de aplicar. O patch não promete descobrir automaticamente qualquer tema escolhido no Files.

Tentativas de herança em `~/.local/share/icons` e `~/.icons` não resolveram e foram removidas. A instalação de Breeze foi cancelada: ele não é necessário nesta solução.

## Shell sem aceleração após reiniciar

Reinicie a partir do terminal da sessão Hyprland. Um terminal GNOME/remoto pode ter WAYLAND_DISPLAY e ambiente de bibliotecas diferentes. Durante o diagnóstico houve falha EGL ao iniciar de fora da sessão; reiniciar no terminal correto recuperou a interface. Não fixe renderização por software como correção.
