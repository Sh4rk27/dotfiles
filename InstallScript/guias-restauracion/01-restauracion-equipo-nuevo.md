# Guía de Restauración — Equipo Nuevo (Linux Mint recién instalado)

## 1. Requisitos iniciales
sudo apt update && sudo apt install -y git curl

## 2. Clonar tu repositorio de dotfiles
git clone https://github.com/Sh4rk27/dotfiles.git /tmp/dotfiles_restore

## 3. (Opcional) Clonar Neovim antes de correr el script
git clone https://github.com/NvChad/starter ~/.config/nvim

## 4. Ejecutar el script de instalación V2.2
chmod +x /tmp/dotfiles_restore/InstallScript/install-BRPWM-RW-V2.2.sh
/tmp/dotfiles_restore/InstallScript/install-BRPWM-RW-V2.2.sh

## 5. Restaurar scripts de ~/.local/bin/
mkdir -p ~/.local/bin
cp -f ~/.config/bin/backup_dotfiles.sh ~/.config/bin/scratchpad.sh ~/.local/bin/
chmod +x ~/.local/bin/backup_dotfiles.sh ~/.local/bin/scratchpad.sh

## 6. Verificación final
bash -n ~/.local/bin/backup_dotfiles.sh ~/.local/bin/scratchpad.sh
ls -la ~/.zshrc ~/.config/bspwm/bspwmrc ~/.config/polybar/launch.sh
