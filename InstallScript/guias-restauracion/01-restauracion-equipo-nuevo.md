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
