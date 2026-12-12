# Atalhos completos

Super = tecla Windows. Os valores abaixo são os padrões da revisão instalada; os aplicativos foram personalizados para Files e Zen.

| Atalho | Ação |
|---|---|
| Super | Lançador |
| Super+S | Mostrar/ocultar área especial; fecha outra área especial aberta |
| Super+M / D / R | Áreas de música / comunicação / tarefas |
| Ctrl+Shift+Esc | Monitor btop |
| Super+T / W / E / C | Terminal / Zen / Files / editor |
| Super+Q / F | Fechar / tela cheia |
| Super+Alt+F | Maximizar com bordas |
| Super+Alt+Espaço | Janela flutuante |
| Super+P | Fixar janela |
| Super+seta | Focar janela na direção |
| Super+Shift+seta | Mover janela na direção |
| Super+Z ou Super+arrastar botão esquerdo | Arrastar janela |
| Super+X ou Super+arrastar botão direito | Redimensionar |
| Super+1…0 | Área 1…10 |
| Super+Alt+1…0 | Mover janela e acompanhar |
| Super+Shift+1…0 | Mover janela sem acompanhar |
| Super+N / K | Notificações / painéis |
| Super+L | Bloquear |
| Super+Shift+L | Suspender neste perfil |
| Super+Alt+L | Restaurar Shell e bloqueio |
| Ctrl+Alt+Delete | Sessão/energia |
| Super+V | Histórico da área de transferência |
| Super+Alt+V | Excluir itens do histórico |
| Ctrl+Shift+Alt+V | Colar item mais recente |
| Super+. | Emojis |
| Print | Captura de tela |
| Super+Shift+S | Captura com tela congelada |
| Super+Shift+Alt+S | Captura de região |
| Ctrl+Alt+R | Gravação |
| Super+Alt+R | Gravação com áudio |
| Super+Shift+Alt+R | Gravação de região |
| Super+Shift+C | Seletor de cores |
| Ctrl+Super+Alt+R | Reiniciar Shell |
| Ctrl+Super+Shift+R | Encerrar Shell |
| Super+Alt+F12 | Notificação de teste |

Os aplicativos de música/comunicação/tarefas dependem do que estiver instalado. A configuração oficial tenta usar Spotify/spicetify, Discord e Todoist, entre outros; o atalho não os instala.

A referência abaixo preserva **todos os aliases** dos atalhos declarados, inclusive grupos, redimensionamento, mídia e áreas especiais. `Comma` = vírgula, `Period` = ponto, `Backslash` = barra invertida, `Equal` = tecla igual, `Minus` = tecla menos, `mouse_up/down` = rolagem.

```lua
    -- Modifier only, the actual binds will be mod + 0-9. These should be strings and not arrays.
    kbGoToWs                   = "SUPER",
    kbGoToWsGroup              = "CTRL + SUPER",
    kbMoveWinToWs              = "SUPER + ALT",
    kbMoveWinToWsSilent        = "SUPER + SHIFT",
    kbMoveWinToWsGroup         = "CTRL + SUPER + ALT",

    -- All the following binds can be either an array of binds to bind multiple keys, or a single string.

    -- Workspaces
    kbMoveWinToWsSpecial       = { "SUPER + ALT + S", "CTRL + SUPER + SHIFT + Up" },
    kbMoveWinFromWsSpecial     = "CTRL + SUPER + SHIFT + Down",
    kbMoveWinToWsNext          = { "SUPER + ALT + mouse_down", "SUPER + ALT + Page_Down", "CTRL + SUPER + SHIFT + Right" },
    kbMoveWinToWsPrev          = { "SUPER + ALT + mouse_up", "SUPER + ALT + Page_Up", "CTRL + SUPER + SHIFT + Left" },
    kbNextWs                   = { "SUPER + mouse_down", "CTRL + SUPER + Right", "SUPER + Page_Down" },
    kbPrevWs                   = { "SUPER + mouse_up", "CTRL + SUPER + Left", "SUPER + Page_Up" },
    kbNextWsGroup              = "CTRL + SUPER + mouse_down",
    kbPrevWsGroup              = "CTRL + SUPER + mouse_up",

    -- Window Group
    kbWindowCycleNext          = "ALT + TAB",
    kbWindowCyclePrev          = "SHIFT + ALT + TAB",
    kbWindowGroupCycleNext     = "CTRL + ALT + TAB",
    kbWindowGroupCyclePrev     = "CTRL + SHIFT + ALT + TAB",
    kbUngroup                  = "SUPER + U",
    kbToggleGroup              = "SUPER + Comma",
    kbGroupLockActive          = "SUPER + SHIFT + Comma",

    -- Window Actions
    kbWindowDecreaseWidth      = { "SUPER + Minus", "SUPER + ALT + Left" },
    kbWindowIncreaseWidth      = { "SUPER + Equal", "SUPER + ALT + Right" },
    kbWindowDecreaseHeight     = { "SUPER + SHIFT + Minus", "SUPER + ALT + Up" },
    kbWindowIncreaseHeight     = { "SUPER + SHIFT + Equal", "SUPER + ALT + Down" },

    kbMoveWindow               = "SUPER + Z",
    kbResizeWindow             = "SUPER + X",
    kbCenterWindow             = "CTRL + SUPER + Backslash",
    kbNormalizeWindow          = "CTRL + SUPER + ALT + Backslash",
    kbWindowPip                = "SUPER + ALT + Backslash",
    kbPinWindow                = "SUPER + P",
    kbWindowFullscreen         = "SUPER + F",
    kbWindowBorderedFullscreen = "SUPER + ALT + F",
    kbToggleWindowFloating     = "SUPER + ALT + Space",
    kbCloseWindow              = "SUPER + Q",

    -- Special workspaces toggles
    kbSpecialWs                = "SUPER + S",
    kbSystemMonitorWs          = "CTRL + SHIFT + Escape",
    kbMusicWs                  = "SUPER + M",
    kbCommunicationWs          = "SUPER + D",
    kbTodoWs                   = "SUPER + R",

    -- Apps
    kbTerminal                 = "SUPER + T",
    kbBrowser                  = "SUPER + W",
    kbEditor                   = "SUPER + C",
    kbFileExplorer             = "SUPER + E",
    kbAudioSettings            = "CTRL + ALT + V",

    -- Utilities
    kbScreenshot               = "Print",
    kbScreenshotFreeze         = "SUPER + SHIFT + S",
    kbScreenshotRegion         = "SUPER + SHIFT + ALT + S",
    kbRecord                   = "CTRL + ALT + R",
    kbRecordSound              = "SUPER + ALT + R",
    kbRecordRegion             = "SUPER + SHIFT + ALT + R",
    kbColorPicker              = "SUPER + SHIFT + C",

    -- Media
    kbMediaToggle              = "CTRL + SUPER + Space",
    kbMediaNext                = "CTRL + SUPER + Equal",
    kbMediaPrev                = "CTRL + SUPER + Minus",
    kbMediaStop                = "CTRL + SUPER + Backspace",
    kbVolumeMute               = "SUPER + SHIFT + M",

    -- Misc
    kbLauncher                 = "SUPER + SUPER_L",
    kbSession                  = "CTRL + ALT + Delete",
    kbShowSidebar              = "SUPER + N",
    kbClearNotifs              = "CTRL + ALT + C",
    kbShowPanels               = "SUPER + K",
    kbLock                     = "SUPER + L",
    kbRestoreLock              = "SUPER + ALT + L",
    kbSleep                    = "SUPER + SHIFT + L",

    -- Clipboard and emoji picker
    kbClipboard                = "SUPER + V",
    kbClipboardDel             = "SUPER + ALT + V",
    kbClipboardPasteLatest     = "CTRL + SHIFT + ALT + V",
    kbEmoji                    = "SUPER + Period",

```

Além das variáveis, o arquivo `hypr/hyprland/keybinds.lua` associa as setas, botões do mouse, teclas físicas de brilho/volume/microfone e reprodução, reinício/encerramento e notificação de teste. Teclas Fn dependem do firmware do notebook. Os atalhos são da sessão Hyprland; GNOME tem sua própria configuração.
