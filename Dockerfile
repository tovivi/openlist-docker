FROM openlistteam/openlist:latest

# Run as root so the data directory is always writable inside the container.
USER 0:0

# Timezone for logs and scheduled tasks.
ENV TZ=Asia/Shanghai
ENV UMASK=022

# OpenList default HTTP port.
EXPOSE 5244
