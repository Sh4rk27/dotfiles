#!/usr/bin/env bash

LAST_RUN_FILE="$HOME/.local/state/dotfiles_last_backup"
LOG_FILE="$HOME/.local/state/dotfiles_backup.log"
mkdir -p "$(dirname "$LAST_RUN_FILE")"
CURRENT_MONTH=$(date +"%Y-%m")

# 1. Verificar si ya se realizó el respaldo de este mes
if [ -f "$LAST_RUN_FILE" ] && [ "$(cat "$LAST_RUN_FILE")" = "$CURRENT_MONTH" ]; then
    exit 0
fi

check_internet() {
    ping -c 1 1.1.1.1 >/dev/null 2>&1 || ping -c 1 8.8.8.8 >/dev/null 2>&1
}

do_backup() {
    REPO_DIR="$HOME/.config"
    cd "$REPO_DIR" || exit 1
    DATE=$(date +"%Y-%m-%d %H:%M")

    # Respeta el .gitignore en modo lista blanca
    git add -A

    if ! git diff --cached --quiet; then
        git commit -m "chore(auto-backup): respaldo mensual automático - $DATE" >> "$LOG_FILE" 2>&1
        if git push origin master >> "$LOG_FILE" 2>&1; then
            echo "$CURRENT_MONTH" > "$LAST_RUN_FILE"
            echo "[$DATE] OK: respaldo subido a GitHub." >> "$LOG_FILE"
        else
            echo "[$DATE] ERROR: falló git push origin master." >> "$LOG_FILE"
        fi
    else
        echo "$CURRENT_MONTH" > "$LAST_RUN_FILE"
        echo "[$DATE] OK: sin cambios por respaldar." >> "$LOG_FILE"
    fi
}

# 2. Intento 1 de conexión
if check_internet; then
    do_backup
    exit 0
fi

# 3. Intento 2 (espera 15 segundos)
sleep 15
if check_internet; then
    do_backup
    exit 0
fi

# 4. Esperar en segundo plano a que regrese el internet
(
    while ! check_internet; do
        sleep 30
    done
    do_backup
) &
