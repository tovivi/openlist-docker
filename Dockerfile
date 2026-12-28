FROM cloudflare/cloudflared:latest AS cloudflared

FROM openlistteam/openlist:latest

# Run as root so the data directory is always writable inside the container.
USER 0:0

# Timezone for logs and scheduled tasks.
ENV TZ=Asia/Shanghai
ENV UMASK=022

# OpenList default HTTP port.
EXPOSE 5244

# Cloudflare Tunnel connector (static binary), started when CF_TUNNEL_TOKEN is set.
COPY --from=cloudflared /usr/local/bin/cloudflared /usr/local/bin/cloudflared
COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]
