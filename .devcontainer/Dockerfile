FROM mcr.microsoft.com/devcontainers/python:1-3.11-bookworm

# Keep it boring and deterministic.
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
     ca-certificates curl git bash \
  && rm -rf /var/lib/apt/lists/*

# Install uv (static binary) and lefthook (static binary)
# Note: These curl installers are common patterns; pinning versions is recommended for enterprise use.
ENV UV_INSTALL_DIR=/usr/local/bin
RUN curl -LsSf https://astral.sh/uv/install.sh | sh \
&& curl -1sLf 'https://dl.cloudsmith.io/public/evilmartians/lefthook/setup.deb.sh' | sudo -E bash \
&& apt-get update \
&& apt install lefthook
# && echo "$(which lefthook)"
# && curl -1sLf https://gets.lefthook.dev | bash
  # && mv "$(which lefthook)" /usr/local/bin/lefthook
  # && mv "$(which uv)" /usr/local/bin/uv \
  # && mv $(which uvx) /usr/local/bin/uvx \

WORKDIR /workspace
