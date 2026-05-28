#!/bin/bash

# Display virtual
Xvfb :0 -screen 0 ${VNC_RESOLUTION}x24 &
sleep 1

# Window manager minimo
openbox &
sleep 1

# Chromium limpio fullscreen
chromium-browser \
  --no-sandbox \
  --disable-dev-shm-usage \
  --disable-gpu \
  --no-first-run \
  --no-default-browser-check \
  --disable-sync \
  --disable-extensions \
  --disable-translate \
  --autoplay-policy=no-user-gesture-required \
  --start-maximized \
  --app=https://www.google.com &
sleep 2

# VNC sin password
x11vnc -display :0 -nopw -forever -shared -rfbport 5900 &
sleep 1

# noVNC en el puerto que Railway asigna
exec websockify --web /opt/novnc 0.0.0.0:${PORT} localhost:5900
