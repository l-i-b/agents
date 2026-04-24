FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Base tools
RUN apt-get update && apt-get install -y \
    curl git unzip build-essential \
    python3 python3-pip \
    nodejs npm \
    ca-certificates \
    tmux ttyd \
    && rm -rf /var/lib/apt/lists/*

# Upgrade node (optional but recommended)
RUN npm install -g n
RUN n lts

# ---- Install Agents ----

# OpenCode
RUN npm install -g opencode-ai

# Kiro
RUN npm install -g @kilocode/cli

# Gemini CLI
RUN npm install -g @google/gemini-cli

# Codex CLI (OpenAI)
RUN npm install -g @openai/codex

# Pi agent
RUN npm install -g @mariozechner/pi-coding-agent

# Claude Code
RUN npm install -g @anthropic-ai/claude-code

# Forge code
RUN npm install -g forgecode

# Qoder CLI
RUN npm install -g @qoder-ai/qodercli


WORKDIR /workspace

# Copy tmux config
COPY tmux.conf /root/.tmux.conf

# Copy startup script
COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]