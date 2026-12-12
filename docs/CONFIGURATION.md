# Configuração e personalização

Abra o **Nexus** na sessão Hyprland:

```bash
caelestia shell nexus open
```

Também há a ação `>settings` no lançador aberto com Super. O Nexus reúne papel de parede/estilo, painéis, barra, lançador, notificações, áudio, rede e Bluetooth. Algumas opções avançadas continuam em arquivos.

| Arquivo | Finalidade |
|---|---|
| `~/.config/caelestia/shell.json` | Aparência do Shell, widgets, apps e wallpapers |
| `~/.config/caelestia/hypr-vars.lua` | Aplicativos, atalhos, blur, arredondamento, bordas e espaços |
| `~/.config/caelestia/hypr-user.lua` | Ajustes do notebook e hooks próprios |
| `~/.config/caelestia/monitors/SAIDA/shell.json` | Opções específicas por monitor |
| `~/.config/hypr/variables.lua` | Referência dos padrões oficiais |

Prefira os arquivos de usuário aos arquivos oficiais. O Hyprland desta receita usa Lua: não cole exemplos de `hyprland.conf` sem traduzir para a API da versão instalada.

## Teclado e touchpad

O exemplo configura layout brasileiro `br`, sensibilidade `0.3`, rolagem `1.0` e permite movimento durante digitação. Foi aprovado pelo usuário deste VivoBook; ajuste ao seu teclado físico. `br` não é adequado a todo teclado vendido no Brasil.

Depois de editar, execute `hyprctl reload` **no terminal do Hyprland** e confira `hyprctl configerrors` se disponível na sua versão.

## Files e navegador

Em `hypr-vars.lua`: `fileExplorer = "nautilus"` faz Super+E abrir Files. Para Zen Flatpak: `browser = "flatpak run app.zen_browser.zen"`. Antes, confira `flatpak info app.zen_browser.zen`; o guia não instala o navegador. Isso não altera o navegador padrão global.

O Shell também pode usar `general.apps.explorer = ["nautilus", "--new-window"]` em JSON para abrir diretórios pelo Files.

## Wallpapers e cores

```bash
PICTURES_DIR="$(xdg-user-dir PICTURES)"
mkdir -p "$PICTURES_DIR/Wallpapers"
```

Em `shell.json`, configure `paths.wallpaperDir` com o caminho correspondente. Não apague as imagens da pasta anterior. Coloque PNG/JPG/WebP na nova pasta e abra `>wallpaper` no lançador. Se mostrar o caminho antigo, reinicie somente o Shell, no terminal da sessão Hyprland:

```bash
caelestia shell -r -d
```

Não reinicie o Shell via terminal remoto ou GNOME copiando apenas WAYLAND_DISPLAY: faltam variáveis da sessão e da integração gráfica.

```bash
caelestia scheme set -n dynamic
caelestia scheme get -n
```

O esquema deve retornar `dynamic`. Temas como Catppuccin mantêm uma paleta fixa. `>variant ` permite variar o algoritmo. `services.smartScheme` decide a seleção automática de claro/escuro com o wallpaper; não é o mesmo que escolher `dynamic`.

## Ícone Ubuntu e desempenho

O ícone sem fundo usado aqui é `/usr/share/icons/hicolor/scalable/places/ubuntu_badge-symbolic.svg`, se existir. Configure em `general.logo`. Não é necessário gerar uma imagem nova.

O perfil de exemplo reduz blur para uma passagem e tamanho 6. O exemplo JSON desativa transparência do Shell e segundos do relógio. São preferências, não um benchmark. Mantenha `power-profiles-daemon`, evite duplicar gerenciadores de energia e compare consumo com a mesma carga antes de afirmar ganhos.
