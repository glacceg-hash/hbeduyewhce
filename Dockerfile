FROM alpine:3.19.1

ENV PORT=8080
ENV DISPLAY=:0
ENV VNC_RESOLUTION=1280x720

# Instalar dependencias
RUN apk update && \
    apk add --no-cache \
      bash xvfb x11vnc openbox chromium \
      nss alsa-lib font-noto \
      python3 py3-requests \
      curl wget unzip ca-certificates

# Instalar noVNC
RUN wget -qO /tmp/novnc.tar.gz \
      https://github.com/novnc/noVNC/archive/refs/tags/v1.4.0.tar.gz && \
    tar -xzf /tmp/novnc.tar.gz -C /opt && \
    mv /opt/noVNC-1.4.0 /opt/novnc && \
    ln -s /opt/novnc/vnc.html /opt/novnc/index.html && \
    rm /tmp/novnc.tar.gz

# Copiar script de arranque
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8080

CMD ["/start.sh"]
