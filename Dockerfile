# Dockerfile
FROM ubuntu:22.04
COPY --from=ghcr.io/always-further/nono:latest /usr/bin/nono /usr/bin/nono
COPY entrypoint.sh /entrypoint.sh
RUN apt-get update && \
    apt-get install -y --no-install-recommends curl libdbus-1-3 ca-certificates && \
    rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://opencode.ai/install | bash
RUN ln -s /root/.opencode/bin/opencode /usr/local/bin/opencode
RUN mkdir -p /root/.config/opencode /root/.cache/opencode /root/.local/share/opencode /root/.local/share/opentui /root/.local/state/opencode
RUN chmod +x /entrypoint.sh
ENV PATH="/root/.opencode/bin:$PATH"
ENTRYPOINT ["/entrypoint.sh"]