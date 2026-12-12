# Instalação, etapa por etapa

Execute os blocos em Bash, no seu usuário normal, a menos que apareça `sudo`. Não avance se a validação da etapa falhar. O guia não foi executado do zero em uma VM limpa: os registros distinguem os resultados confirmados.

## 1. Auditar antes de instalar

```bash
cat /etc/os-release
uname -r
lscpu
lspci -nnk
free -h
swapon --show
zramctl
df -h / /nix 2>/dev/null
cat /proc/cmdline
systemctl status gdm3 --no-pager
ls /usr/share/wayland-sessions /usr/share/xsessions
```

Confirme Intel/i915 no notebook de referência. Em AMD/NVIDIA, reavalie a integração gráfica antes de usar a receita. Não copie parâmetros `i915`, `nomodeset`, `acpi` ou economia de energia de outro computador.

Se sysstat já registra atividade, consulte `ls /var/log/sysstat`, depois `sar -r -f ARQUIVO`, `sar -S -f ARQUIVO`, `sar -u -f ARQUIVO` e `sar -W -f ARQUIVO`. Sem coleta prévia não existe histórico retroativo. Consulte também `journalctl -b -1 -k` e `journalctl -b -1 -p warning`. Não publique logs pessoais sem revisão.

Verifique `apt-cache policy sysstat` antes de instalar o coletor. Habilitá-lo agora não recupera os dados do congelamento anterior.

## 2. Backup seletivo

```bash
bash scripts/backup-config.sh
```

O script salva somente configurações relacionadas e usa permissões restritas. Não inclui imagens, documentos, histórico do shell ou senhas. O espaço do backup depende das configurações existentes: confira o tamanho impresso e `df -h /`.

Preserve GNOME/GDM. Não remova XFCE, LightDM ou outro ambiente sem inventariar dependências e autorizar explicitamente.

## 3. Pacotes Ubuntu

Confira candidatos e simule antes de instalar:

```bash
apt-cache policy nix-bin nix-setup-systemd git foot fish nautilus papirus-icon-theme
sudo apt-get --simulate install nix-bin nix-setup-systemd git foot fish nautilus papirus-icon-theme wl-clipboard cliphist fuzzel grim slurp swappy hyprpicker pavucontrol brightnessctl xdg-desktop-portal-gtk mesa-utils
```

Se algum pacote não existir nesta versão do Ubuntu, pare e resolva a origem; não adicione PPAs aleatórios. A lista cobre o caminho principal, mas os aplicativos opcionais do manifesto têm dependências próprias.

Revise o espaço adicional mostrado e então execute o mesmo comando sem `--simulate`. Não é necessário reinstalar PipeWire, WirePlumber, NetworkManager e Bluetooth se já funcionam no GNOME. Verifique-os antes.

## 4. Limitar Nix e planejar armazenamento

Faça backup de `/etc/nix/nix.conf`. Edite com `sudoedit` e mantenha as outras opções:

```ini
max-jobs = 1
cores = 2
```

Reinicie `nix-daemon.service` somente sem outro build em andamento. Nos comandos abaixo os recursos experimentais são ativados por execução; não é obrigatório habilitá-los globalmente.

Em máquinas pequenas pode-se aplicar um limite temporário:

```bash
sudo systemctl set-property --runtime nix-daemon.service MemoryMax=3G MemorySwapMax=1G
systemctl show nix-daemon.service -p MemoryMax -p MemorySwapMax
```

Esses limites são uma mitigação, não garantia de ausência de travamentos. O build pode morrer por memória. A configuração `--runtime` desaparece após reiniciar. Confira cgroup e suporte do systemd local. Não altere o serviço de swap nesta etapa.

A máquina real chegou a apenas 15–17 GiB livres. Isso não é requisito mínimo garantido: dependências e fontes mudam. A simulação do Nix estima transferências, mas não cobre o pico de espaço temporário de compilação. Se a margem for pequena, não compile.

Durante instalação, mantenha outro terminal:

```bash
watch -n 2 'free -h; swapon --show; df -h /; cat /proc/pressure/memory'
```

Use `vmstat 2` para observar CPU, espera de I/O e swap. Interrompa o build se a interface ficar sem resposta ou a pressão crescer continuamente.

## 5. Hyprland e portal compatíveis

Use o snapshot do nixpkgs que forneceu Hyprland 0.57.2 e portal 1.5.0:

```bash
nix --extra-experimental-features 'nix-command flakes' build --dry-run   github:NixOS/nixpkgs/aa994752b268#hyprland   github:NixOS/nixpkgs/aa994752b268#xdg-desktop-portal-hyprland
```

Se propuser compilar dependências grandes, pare e avalie binários do cache oficial antes de continuar. Não ative caches desconhecidos. Depois de revisar a simulação:

```bash
nix --extra-experimental-features 'nix-command flakes' profile add   github:NixOS/nixpkgs/aa994752b268#hyprland   github:NixOS/nixpkgs/aa994752b268#xdg-desktop-portal-hyprland
```

`profile install` é o nome antigo de `profile add`. Confira `nix profile --help` na sua versão.

## 6. Obter fontes e aplicar correções locais

No clone deste guia, use caminho absoluto em `GUIDE`:

```bash
GUIDE="$PWD"
mkdir -p "$HOME/.local/src/caelestia-ubuntu"
cd "$HOME/.local/src/caelestia-ubuntu"
git clone https://github.com/caelestia-dots/shell.git shell
git -C shell checkout df1bf2a5d204d636461ab0cb6d399f49b39c139f
git -C shell apply --check "$GUIDE/patches/ubuntu.patch"
git -C shell apply "$GUIDE/patches/ubuntu.patch"
git clone https://github.com/caelestia-dots/caelestia.git dots
git -C dots checkout 66125ba4c71072fe1a290f40c9656b7917b7a8c9
```

O patch altera a autenticação local do bloqueio e o seletor de arquivos. Leia [a explicação](TROUBLESHOOTING.md) antes de aplicar. Não é uma correção universal para todas as instalações.

O `flake.lock` oficial fixa Quickshell, Qt e CLI. Não rode `nix flake update` nesta etapa.

```bash
nix --extra-experimental-features 'nix-command flakes' build --dry-run ./shell#with-cli
nix --extra-experimental-features 'nix-command flakes' build --option max-jobs 1 --option cores 2 --out-link result-shell ./shell#with-cli
nix --extra-experimental-features 'nix-command flakes' profile add ./result-shell
```

Em uma máquina nova, Quickshell pode precisar compilar: o build não é garantidamente todo binário. Na correção final da máquina original, apenas o Shell foi reconstruído offline em cerca de 6 segundos, porque as dependências já existiam.

## 7. Dotfiles e fontes

Consulte `dots/manifest.toml`: cada componente declara pacotes e arquivos. O instalador automático depende de Arch. Implemente os componentes manualmente, depois do backup.

```bash
mkdir -p "$HOME/.config/caelestia"
# Execute apenas se ~/.config/hypr ainda não existir.
test ! -e "$HOME/.config/hypr" && cp -a dots/hypr "$HOME/.config/hypr"
```

Para um perfil existente, compare e mescle; não copie por cima. A mesma regra vale para `foot`, `btop`, Fish e Starship. Alterar Fish/Starship é opcional e muda também terminais abertos no GNOME.

Os exemplos deste guia fornecem `hypr-vars.lua`, `hypr-user.lua` e `shell.json`. Copie-os para `~/.config/caelestia` somente quando esses arquivos ainda não existirem; caso contrário, mescle suas opções. Em `shell.json`, substitua `~/Imagens/Wallpapers` pela saída de `xdg-user-dir PICTURES` com `/Wallpapers` ao final.

Para Foot, confira `fc-match 'JetBrains Mono Nerd Font'`. O nome no arquivo oficial precisa corresponder a uma fonte instalada. Fontes empacotadas no runtime Nix do Shell não são automaticamente instaladas para todos os aplicativos Ubuntu. Confira `fc-list` e o manifesto antes de escolher outra fonte. Não aplique um arquivo Foot que use opções desconhecidas pela versão nativa: rode `foot --check-config` e ajuste as opções apontadas. A instalação real removeu `gamma-correct-blending` e `alpha-mode` não reconhecidos.

## 8. GPU Intel e nixGL

Não substitua `i915`. Use `lspci -k`, `hyprctl systeminfo` na sessão e logs para verificar renderização. O nixGL integra bibliotecas gráficas Nix ao host e não muda módulos do kernel.

```bash
nix --extra-experimental-features 'nix-command flakes' build --dry-run github:nix-community/nixGL/4306ae1d15adf3d386f1462b330d4f2648404711#nixGLDefault
nix --extra-experimental-features 'nix-command flakes' profile add github:nix-community/nixGL/4306ae1d15adf3d386f1462b330d4f2648404711#nixGLDefault
```

Na máquina original, `start-hyprland` já iniciou com aceleração na sessão GDM. Se o host apresentar falha de EGL, teste `nixGL start-hyprland` em TTY e consulte a documentação oficial; valide renderizador e logs antes de tornar o wrapper permanente. Não force renderização por software como solução de desempenho. Não replique variáveis de GPU de uma sessão GNOME em outra sessão Wayland.

## 9. Sessão GDM

Instale os exemplos, após revisar os caminhos de executáveis:

```bash
sudo install -m 0755 "$GUIDE/examples/caelestia-session" /usr/local/bin/caelestia-session
sudo install -m 0644 "$GUIDE/examples/caelestia.desktop" /usr/share/wayland-sessions/caelestia.desktop
```

O launcher procura primeiro o perfil do usuário e depois o perfil global. Valide `command -v start-hyprland` dentro do usuário. O `TryExec` da entrada GDM precisa apontar para um executável acessível ao GDM; um caminho dentro do HOME privado pode ocultar a sessão.

Saia da sessão após salvar o trabalho e selecione **Caelestia (Hyprland)** na engrenagem do GDM. Não precisa reiniciar nem trocar o gerenciador de login.

## 10. PAM, portais e teste real

Antes do primeiro bloqueio, siga a seção PAM de [solução de problemas](TROUBLESHOOTING.md). Não bloqueie a única sessão de recuperação sem validar autenticação.

Na sessão Hyprland, exporte o ambiente para D-Bus/systemd com o hook do exemplo. O portal precisa vir da mesma base do compositor. Consulte `nix profile list` e localize `libexec/xdg-desktop-portal-hyprland` no pacote instalado. O arquivo `examples/xdg-desktop-portal-hyprland.service.in` usa um marcador que deve ser substituído pelo caminho real antes de instalar como serviço de usuário. Não copie o marcador literalmente.

Disponibilize também o descritor `share/xdg-desktop-portal/portals/hyprland.portal` do pacote no caminho de dados do usuário se o serviço principal não o descobrir; o nome do backend é `hyprland`. Use o exemplo específico de desktop `hyprland-portals.conf`, preservando o portal GNOME. Não use uma configuração global que force Hyprland no GNOME.

```bash
systemctl --user daemon-reload
systemctl --user status xdg-desktop-portal xdg-desktop-portal-hyprland --no-pager
journalctl --user -b -u xdg-desktop-portal-hyprland --no-pager
wpctl status
nmcli device status
bluetoothctl show
brightnessctl info
```

Reinicie serviços de portal somente depois de importar o ambiente da sessão atual. Teste captura e compartilhamento no navegador: serviço ativo sozinho não prova funcionamento. Wi-Fi, Bluetooth, áudio e suspensão precisam de testes funcionais no hardware real. Veja [a matriz de validação](VALIDATION.md).
