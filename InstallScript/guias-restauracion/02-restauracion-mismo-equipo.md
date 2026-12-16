# Guía de Restauración — Mismo Equipo (Reinstalar o reparar entorno)

## 1. Sincronizar cambios desde GitHub
cd ~/.config && git pull origin master

## 2. Reaplicar el script de instalación si faltan paquetes o permisos
chmod +x ~/.config/InstallScript/install-BRPWM-RW-V2.2.sh
~/.config/InstallScript/install-BRPWM-RW-V2.2.sh

## 3. Sincronizar ~/.zshrc y scripts de ~/.local/bin/
cp -f ~/.config/zshrc ~/.zshrc
mkdir -p ~/.local/bin
cp -f ~/.config/bin/backup_dotfiles.sh ~/.config/bin/scratchpad.sh ~/.local/bin/
chmod +x ~/.local/bin/backup_dotfiles.sh ~/.local/bin/scratchpad.sh

## 4. Probar respaldo automático
rm -f ~/.local/state/dotfiles_last_backup
~/.local/bin/backup_dotfiles.sh
cat ~/.local/state/dotfiles_backup.log
