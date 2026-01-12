FROM mcr.microsoft.com/devcontainers/python:1-3.11-bookworm

# Keep it boring and deterministic.
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
     ca-certificates curl git bash \
  && rm -rf /var/lib/apt/lists/*

# Install uv (static binary) and lefthook (static binary)
# Note: These curl installers are common patterns; pinning versions is recommended for enterprise use.
RUN curl -LsSf https://astral.sh/uv/install.sh | sh \
  && curl -1sLf https://gets.lefthook.dev | bash

# Ensure tools are on PATH for the devcontainer user
ENV PATH="/root/.local/bin:/usr/local/bin:${PATH}"

WORKDIR /workspace
