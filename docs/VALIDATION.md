# Validação e limites

| Item | Evidência na máquina original |
|---|---|
| Ubuntu 26.04.1, Intel/i915, RAM e swap | Auditoria local |
| Sessão Caelestia pelo GDM | Usuário entrou e utilizou |
| Layout br e touchpad | Usuário confirmou ambos bons |
| PAM com senha local | Teste em terminal e desbloqueio real confirmados |
| Wallpapers em Imagens/Wallpapers | Cinco arquivos retornados pelo IPC e confirmação visual |
| Cores dinâmicas | CLI confirmou `dynamic`; acompanhamento visual após cada troca não foi formalmente medido |
| Ícones de arquivos corrigidos | Usuário confirmou todos normais; versão corrigida ativada no perfil |
| Files em Super+E, Zen em Super+W | Configuração e executáveis verificados; teste de cada tecla não formalmente registrado |
| ZRAM única após reboot | Pendente: usuário preferiu continuar sem reiniciar |
| Compartilhamento de tela | Precisa de teste funcional; serviço existente não comprova captura |
| Bluetooth, áudio, Wi-Fi, brilho e suspensão | Componentes detectados; não há registro completo de teste funcional final de todos |
| Desempenho/bateria | Sem benchmark comparativo controlado |
| Guia executado em VM limpa | Pendente |

## Checklist para outra máquina

- Login GNOME e GDM continuam disponíveis.
- Hyprland inicia com renderização de GPU, sem erros de configuração.
- Super+E/W/T funcionam; layout e touchpad adequados.
- Wallpaper aparece, `dynamic` está ativo e troca de imagem muda a paleta.
- Nexus e seletor abrem com ícones normais.
- Senha desbloqueia; uma senha incorreta não desbloqueia.
- Som, microfone, headset Bluetooth, Wi-Fi e brilho funcionam.
- Suspensão retorna com tela, áudio e rede operantes.
- Navegador compartilha monitor/janela e encerra a captura corretamente.
- ZRAM e swap estão sem gerenciadores duplicados após reboot autorizado.
- O caminho de rollback foi conferido e o backup existe.

Não publique logs contendo nomes, caminhos pessoais, redes, tokens ou outros dados privados em uma issue.
