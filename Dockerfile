FROM debian:stable-slim@sha256:a64d9dbf633e2a2503afac76be521dc25d9b5765150b30d31a3914d4ae969cab

# apt update/upgrade & apt-utils
RUN apt update && apt upgrade -y
RUN apt install -y apt-utils

# timezone needed for texlive
ARG DEBIAN_FRONTEND=noninteractive
ENV TZ=Europe/Berlin
RUN apt install -y tzdata

# install tex & other deps
RUN apt install -y \
    biber \
    inkscape \
    python3-pygments \
    texlive-bibtex-extra \
    texlive-latex-extra \
    texlive-latex-recommended \
    texlive-science \
    texlive-xetex

# clear apt cache
RUN apt clean && rm -rf /var/lib/apt/lists/*
