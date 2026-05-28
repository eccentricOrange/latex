FROM texlive/texlive:latest

# Switch to root to install our required packages
USER root

RUN apt-get update \
    && apt-get install -y make sudo \
    && rm -rf /var/lib/apt/lists/* \
    # Allow passwordless sudo for the existing texlive user
    && echo "texlive ALL=(root) NOPASSWD:ALL" > /etc/sudoers.d/texlive \
    && chmod 0440 /etc/sudoers.d/texlive

# Switch back to the existing non-root user
USER texlive