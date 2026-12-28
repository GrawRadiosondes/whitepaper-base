FROM debian:stable-slim@sha256:09afc6087a444deec19abd798c3329eb75ced50e45e37455e4fe638ef4bc84db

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
