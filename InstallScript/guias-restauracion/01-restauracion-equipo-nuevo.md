# KB: Restauracion Completa en Equipo Nuevo (Linux Mint recien instalado)

Objetivo: Levantar el entorno grafico Bspwm, scripts, terminal Zsh/Powerlevel10k,
Neovim y respaldo automatico partiendo de una instalacion limpia de Linux Mint.

---

## 1. Requisitos previos y verificacion de red
Verificar conexion a internet e instalar herramientas basicas para clonar:

  ping -c 2 1.1.1.1
  sudo apt update && sudo apt install -y git curl rsync

Verificacion:
  which git curl rsync

---

## 2. Clonar el repositorio maestro de dotfiles
Descargar una copia temporal limpia de Sh4rk27/dotfiles.git:

  rm -rf /tmp/dotfiles_restore
  git clone [https://github.com/Sh4rk27/dotfiles.git](https://github.com/Sh4rk27/dotfiles.git) /tmp/dotfiles_restore

Verificacion:
  ls -la /tmp/dotfiles_restore
  ls -la /tmp/dotfiles_restore/InstallScript/install-BRPWM-RW-V2.2.sh

---

## 3. (Opcional pero recomendado) Preparar Neovim (NvChad)
El script install-BRPWM-RW-V2.2.sh copia ~/.config/nvim a /root/.config/nvim.
Si el equipo es nuevo, clona NvChad antes de ejecutar el script:

  mkdir -p ~/.config
  git clone [https://github.com/NvChad/starter](https://github.com/NvChad/starter) ~/.config/nvim

Verificacion:
  ls -la ~/.config/nvim/init.lua

---

## 4. Ejecutar el script de instalacion V2.2
Dar permiso de ejecucion y lanzar el instalador interactivo:

  chmod +x /tmp/dotfiles_restore/InstallScript/install-BRPWM-RW-V2.2.sh
  /tmp/dotfiles_restore/InstallScript/install-BRPWM-RW-V2.2.sh

Modulos que ejecuta el script:
  - install_core: instala bspwm, sxhkd, polybar, picom, rofi, dunst,
    flameshot, btop, neofetch, feh, kitty, zsh, lsd, bat, fzf, zoxide,
    neovim, git, xclip, curl, jq, build-essential, cmake y librerias libxcb.
  - install_i3lock_color: clona y compila i3lock-color en /tmp/i3lock-color.
  - deploy_configs: crea carpetas en ~/.config, despliega configs de
    Sh4rk27/dotfiles.git, sincroniza nvim y asigna permisos +x.
  - setup_zsh: instala Oh My Zsh, Powerlevel10k, zsh-autosuggestions,
    zsh-syntax-highlighting, copia ~/.zshrc y cambia la shell a zsh.

Verificacion de paquetes clave:
  for cmd in bspwm sxhkd polybar picom rofi dunst flameshot kitty zsh nvim git; do
    command -v "$cmd" >/dev/null && echo "[OK] $cmd" || echo "[FALTA] $cmd"
  done

---

## 5. Verificar rutas creadas en ~/.config y ~/.local
Asegurar que existan todos los directorios necesarios:

  mkdir -p ~/.config/bspwm ~/.config/sxhkd ~/.config/polybar ~/.config/picom \
           ~/.config/rofi ~/.config/dunst ~/.config/flameshot ~/.config/btop \
           ~/.config/neofetch ~/.config/glow ~/.config/ranger ~/.config/nvim \
           ~/.local/bin ~/.local/state

Verificacion:
  ls -d ~/.config/bspwm ~/.config/sxhkd ~/.config/polybar ~/.config/picom \
        ~/.config/rofi ~/.config/dunst ~/.config/InstallScript ~/.local/bin

---

## 6. Restaurar scripts personales en ~/.local/bin/
Copiar backup_dotfiles.sh y scratchpad.sh desde ~/.config/bin/:

  cp -f ~/.config/bin/backup_dotfiles.sh ~/.config/bin/scratchpad.sh ~/.local/bin/
  chmod +x ~/.local/bin/backup_dotfiles.sh ~/.local/bin/scratchpad.sh

Verificacion de permisos y sintaxis:
  ls -la ~/.local/bin/backup_dotfiles.sh ~/.local/bin/scratchpad.sh
  bash -n ~/.local/bin/backup_dotfiles.sh ~/.local/bin/scratchpad.sh && echo "OK"

---

## 7. Revisar permisos criticos de ejecucion
Asegurar que los scripts del entorno tengan permiso +x:

  chmod +x ~/.config/bin/*
  chmod +x ~/.config/bspwm/bspwmrc
  chmod +x ~/.config/polybar/launch.sh
  chmod +x ~/.config/polybar/scripts/*
  chmod +x ~/.config/ranger/scope.sh
  chmod +x ~/.config/InstallScript/*.sh

Verificacion:
  ls -la ~/.config/bspwm/bspwmrc ~/.config/polybar/launch.sh ~/.config/ranger/scope.sh

---

## 8. Conectar ~/.config al repositorio Git (para respaldos mensuales)
Si deseas que el nuevo equipo siga respaldando automaticamente a GitHub:

  cd ~/.config
  git init
  git remote add origin [https://github.com/Sh4rk27/dotfiles.git](https://github.com/Sh4rk27/dotfiles.git)
  git fetch origin
  git checkout -f master

Verificacion:
  git -C ~/.config remote -v
  git -C ~/.config status --short
  ls -la ~/.config/.gitignore

Nota: el .gitignore en modo lista blanca evita subir cache de Brave, Chrome,
Zoho Mail, LibreOffice (.bak) y otros archivos temporales.

---

## 9. Cierre y primer arranque
  1. Cerrar sesion o reiniciar el equipo.
  2. En la pantalla de inicio de sesion (LightDM), seleccionar la sesion "bspwm".
  3. Iniciar sesion y comprobar que carguen polybar, picom, sxhkd y el fondo.
  4. Abrir una terminal y verificar zsh + powerlevel10k:
       echo "$SHELL"
       ls -la ~/.zshrc

---

## Troubleshooting

### 1. Modulos de Wi-Fi, Ethernet o VPN no cambian o muestran error en equipo nuevo
Explicacion: Los nombres de interfaces de red (por ejemplo enp2s0, eth0, wlan0,
wlp3s0) y de interfaces VPN (tun0, ppp0, etc.) cambian segun el hardware o el
cliente VPN instalado. Si un script busca un nombre fijo que no existe en el
nuevo equipo, puede no mostrar datos o marcar desconectado.

Pasos para revisarlo y solucionarlo:
  1. Listar las interfaces de red y de tunel activas en el equipo:
       ip -br link
       ip -br addr
  2. Revisar los scripts de red y VPN en ~/.config/bin/ y ~/.config/polybar/scripts/:
       grep -rnE "wlan|eth|enp|wl|tun|ppp|wg|ifconfig|ip " ~/.config/bin/ ~/.config/polybar/
  3. Actualizar el nombre de interfaz o criterio de deteccion en el script correspondiente
     y comprobar su salida directa en terminal antes de recargar Polybar:
       ~/.config/bin/wireless_status.sh 2>/dev/null || true
       ~/.config/bin/ethernet_status.sh 2>/dev/null || true
       ~/.config/bin/vpn-CCP.sh 2>/dev/null || true
  4. Recargar Polybar para aplicar el cambio visual:
       ~/.config/polybar/launch.sh &

Verificacion: Los modulos de Wi-Fi, Ethernet y VPN reflejan el estado real de
red y tunel sin mensajes de error en la barra ni en la terminal.

### 2. Resolucion o pantallas externas no cargan bien (monitor_setup.sh / set_res.sh)
Explicacion: Los conectores de video (como eDP-1, HDMI-1 o DP-1) varian entre
equipos y cables. Si el script referencia un nombre de salida que no existe,
xrandr devolvera error y no aplicara la disposicion esperada.

Pasos para revisarlo y solucionarlo:
  1. Consultar los nombres exactos de pantallas conectadas y resoluciones soportadas:
       xrandr --query | grep -E " connected|prom|x"
  2. Inspeccionar los scripts de pantalla en ~/.config/bspwm/scripts/ y ~/.config/bin/:
       ls -la ~/.config/bspwm/scripts/ ~/.config/bin/set_res.sh ~/.config/bin/disconnect_monitor.sh 2>/dev/null
  3. Ajustar los nombres de salida (eDP-1, HDMI-1, etc.) y resoluciones segun xrandr,
     luego ejecutar el script manualmente y reajustar Bspwm:
       ~/.config/bspwm/scripts/monitor_setup.sh 2>/dev/null || true
       bspc wm -r

Verificacion: Ambas pantallas o la pantalla principal muestran la resolucion
correcta y los escritorios de Bspwm se distribuyen sin errores.

### 3. Carpetas de repositorios anidados vacias o incompletas (picom/blue-sky, nvim)
Explicacion: Un repositorio clonado no descarga automaticamente el contenido de
repositorios independientes anidados o gitlinks que no forman parte del arbol
principal del commit.

Pasos para revisarlo y solucionarlo:
  1. Revisar si ~/.config/picom/blue-sky o ~/.config/nvim estan vacios o incompletos:
       ls -la ~/.config/picom/blue-sky ~/.config/nvim
  2. Si ~/.config/nvim no tiene la configuracion esperada, clonar o copiar la
     configuracion deseada y sincronizarla a /root/.config/nvim:
       mkdir -p ~/.config/nvim /root/.config/nvim
       sudo cp -rf ~/.config/nvim/. /root/.config/nvim/
  3. Si picom/blue-sky requiere su configuracion, verificar picom.conf en ~/.config/picom/:
       ls -la ~/.config/picom/picom.conf ~/.config/picom/blue-sky/picom.conf 2>/dev/null

Verificacion: Picom inicia sin errores de configuracion y Neovim abre tanto para
el usuario actual como con sudo.

### 4. Scripts que no hacen nada o arrojan "Permission denied"
Explicacion: Al copiar o crear archivos nuevos en Linux, pueden perder el bit de
ejecucion (+x) o carecer de un interprete valido en la primera linea (shebang).

Pasos para revisarlo y solucionarlo:
  1. Verificar permisos y primera linea de los scripts afectados:
       ls -la ~/.local/bin/ ~/.config/bin/ ~/.config/polybar/launch.sh
       head -n 1 ~/.local/bin/*.sh ~/.config/bin/*.sh 2>/dev/null
  2. Asignar permiso de ejecucion a los scripts:
       chmod +x ~/.local/bin/*.sh ~/.config/bin/* ~/.config/polybar/launch.sh ~/.config/polybar/scripts/* ~/.config/bspwm/bspwmrc 2>/dev/null
  3. Validar sintaxis Bash antes de ejecutarlos:
       bash -n ~/.local/bin/backup_dotfiles.sh ~/.local/bin/scratchpad.sh ~/.config/InstallScript/install-BRPWM-RW-V2.2.sh

Verificacion: Los comandos se ejecutan directamente por su ruta o nombre sin
"Permission denied" ni errores de sintaxis.
