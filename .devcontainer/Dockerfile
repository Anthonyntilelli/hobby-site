FROM debian:trixie-backports

LABEL Maintainer="Anthony Tilelli"

# Make debian non interactive
ENV DEBIAN_FRONTEND=noninteractive

# Install en_US.utf8 (tested for debian 13)
RUN apt-get update && apt-get install -y locales && rm -rf /var/lib/apt/lists/* \
	&& localedef -i en_US -c -f UTF-8 -A /usr/share/locale/locale.alias en_US.UTF-8
ENV LANG=en_US.utf8

# Install Tools
# gpg        -> Needed for signed commits
# libatomic1 -> Needed for pre-commit markdownlint-cli2
# jpegoptim  -> Needed for pre-commit image optimization
# optipng    -> Needed for pre-commit image optimization
RUN apt-get update && apt-get install -y --no-install-recommends \
    gpg \
    libatomic1 \
    jpegoptim \
    optipng \
    git \
    wget \
    sudo \
    vim \
    bash-completion \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install hugo v0.173.1
RUN wget https://github.com/gohugoio/hugo/releases/download/v0.173.1/hugo_0.173.1_linux-amd64.deb && \
    echo 'b3e0fe7eb335d543c22eda01a6c47d8feacf014747f44259fb77aab12d4f1125  hugo_0.173.1_linux-amd64.deb' | sha256sum --check && \
    apt-get install -y ./hugo_0.173.1_linux-amd64.deb && \
    rm hugo_0.173.1_linux-amd64.deb

# Switch to vscode user for uv and tools installation
RUN useradd -ms /bin/bash vscode && \
    echo "vscode ALL=(ALL:ALL) NOPASSWD: ALL" >> /etc/sudoers.d/vscode && \
    chmod 440 /etc/sudoers.d/vscode

USER vscode

# Install uv (Python package manager) as vscode user
RUN wget -qO- https://astral.sh/uv/install.sh | sh

# Pre-install tools with uv and set up the bash completion
RUN /home/vscode/.local/bin/uv tool install pre-commit && \
    /home/vscode/.local/bin/uv generate-shell-completion bash >> ~/.bashrc && \
    /home/vscode/.local/bin/uvx --generate-shell-completion bash >> ~/.bashrc && \
    /home/vscode/.local/bin/uv tool install detect-secrets && \
    /home/vscode/.local/bin/uv cache clean
