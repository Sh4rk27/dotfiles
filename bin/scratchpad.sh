#!/usr/bin/env bash

# Archivo donde guardaremos el ID de la ventana
ID_FILE="/tmp/scratchpad_win_id"

# Si existe el archivo, leemos el ID guardado
if [ -f "$ID_FILE" ]; then
    WIN_ID=$(cat "$ID_FILE")
    # Verificamos si ese ID de ventana sigue existiendo activamente en BSPWM
    if ! bspc query -N -n "$WIN_ID" > /dev/null 2>&1; then
        WIN_ID=""
    fi
fi

# 1. Si la ventana NO existe, la creamos
if [ -z "$WIN_ID" ]; then
    # Lanzamos gnome-terminal
    gnome-terminal --title="Scratchpad" &
    
    # Esperamos un instante a que BSPWM detecte la nueva ventana
    sleep 0.2
    
    # Capturamos el ID del nodo recién enfocado
    WIN_ID=$(bspc query -N -n focused)
    echo "$WIN_ID" > "$ID_FILE"
    
    # Le forzamos el comportamiento flotante, centrado y sticky (visible en todos los escritorios)
    bspc node "$WIN_ID" -t floating
    bspc node "$WIN_ID" -z center 1200 700
    bspc node "$WIN_ID" -g sticky=on
else
    # 2. Si la ventana YA existe, conmutamos entre oculta/visible
    is_hidden=$(bspc query -N -n "$WIN_ID.hidden")

    if [ -n "$is_hidden" ]; then
        # Mostrar y dar foco
        bspc node "$WIN_ID" -g hidden=off
        bspc node "$WIN_ID" -f
    else
        focused=$(bspc query -N -n focused)
        if [ "$WIN_ID" = "$focused" ]; then
            # Ocultar si tenemos el foco
            bspc node "$WIN_ID" -g hidden=on
        else
            # Traer al frente y enfocar si estábamos en otra ventana
            bspc node "$WIN_ID" -f
        fi
    fi
fi
