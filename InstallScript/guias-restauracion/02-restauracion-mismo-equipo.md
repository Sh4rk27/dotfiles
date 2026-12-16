# KB: Restauracion, Reparacion y Auditoria en el Mismo Equipo

Objetivo: Sincronizar, reparar permisos, verificar repositorios o reaplicar la
configuracion del entorno Bspwm sobre la laptop actual sin perder datos.

---

## 1. Verificar estado del repositorio Git en ~/.config
Antes de modificar o sobrescribir algo, comprobar la sincronizacion con GitHub:

  cd ~/.config
  git remote -v
  git branch --show-current
  git status --short

Que esperar:
  - Remoto: [https://github.com/Sh4rk27/dotfiles.git](https://github.com/Sh4rk27/dotfiles.git)
  - Rama: master
  - .gitignore en modo lista blanca activo (sin archivos ?? de Brave/Chrome/Zoho).
  - Unico aviso esperado (opcional): m picom/blue-sky (repo anidado).

Si hay cambios remotos en GitHub que quieres bajar:
  cd ~/.config && git pull origin master

---

## 2. Verificar que existan todas las rutas clave
  for d in ~/.config ~/.config/InstallScript ~/.config/bspwm ~/.config/sxhkd \
           ~/.config/polybar ~/.config/picom ~/.config/rofi ~/.config/dunst \
           ~/.config/flameshot ~/.config/btop ~/.config/neofetch ~/.config/glow \
           ~/.config/ranger ~/.config/nvim ~/.local/bin ~/.local/state; do
    [ -d "$d" ] && echo "[OK] $d" || echo "[FALTA] $d"
  done

---

## 3. Sincronizar ~/.zshrc y scripts de ~/.local/bin/
Asegurar que la copia viva en HOME coincida con el respaldo en ~/.config:

  cp -f ~/.config/zshrc ~/.zshrc
  mkdir -p ~/.local/bin
  cp -f ~/.config/bin/backup_dotfiles.sh ~/.config/bin/scratchpad.sh ~/.local/bin/

---

## 4. Restaurar y comprobar permisos de ejecucion
  chmod +x ~/.local/bin/backup_dotfiles.sh ~/.local/bin/scratchpad.sh
  chmod +x ~/.config/bin/*
  chmod +x ~/.config/bspwm/bspwmrc
  chmod +x ~/.config/polybar/launch.sh
  chmod +x ~/.config/polybar/scripts/*
  chmod +x ~/.config/ranger/scope.sh
  chmod +x ~/.config/InstallScript/*.sh

Verificacion de sintaxis en scripts principales:
  bash -n ~/.config/InstallScript/install-BRPWM-RW-V2.2.sh \
          ~/.local/bin/backup_dotfiles.sh \
          ~/.local/bin/scratchpad.sh \
          ~/.config/polybar/launch.sh && echo "Sintaxis OK"

---

## 5. Reaplicar instalacion de paquetes o configuraciones (si algo se rompio)
Si faltan binarios o configuraciones, ejecutar el script V2.2 y confirmar
unicamente el modulo necesario (respondiendo y/n):

  ~/.config/InstallScript/install-BRPWM-RW-V2.2.sh

Modulos disponibles:
  - Instalacion de Aplicaciones Core (apt)
  - i3lock-color (compilacion manual)
  - Desplegar Archivos de Configuracion
  - Configurar entorno ZSH & Temas

---

## 6. Probar manualmente el respaldo automatico mensual
Forzar una ejecucion limpia de backup_dotfiles.sh y leer el log:

  rm -f ~/.local/state/dotfiles_last_backup
  ~/.local/bin/backup_dotfiles.sh
  cat ~/.local/state/dotfiles_backup.log
  cat ~/.local/state/dotfiles_last_backup

Resultado esperado en dotfiles_backup.log:
  - "OK: sin cambios por respaldar." o "OK: respaldo subido a GitHub."

---

## 7. Comprobacion rapida de sesion grafica
Si necesitas recargar Bspwm o Polybar sin reiniciar la laptop:
  bspc wm -r
  ~/.config/polybar/launch.sh &
