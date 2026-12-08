# VIRSTAK OS — среда сборки LineageOS 24.0 для pdx215
# База: Ubuntu 22.04 (LTS), OpenJDK 8 (требуется для Android 17 / LineageOS 24)
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive \
    LC_ALL=C.UTF-8 \
    LANG=C.UTF-8 \
    TZ=Europe/Moscow

# Пакеты сборки по официальному руководству LineageOS + инструменты для работы с git/repo
RUN apt-get update && apt-get install -y \
    bc \
    bison \
    build-essential \
    ccache \
    curl \
    flex \
    git \
    git-lfs \
    gnupg \
    gperf \
    imagemagick \
    lib32ncurses5-dev \
    lib32readline-dev \
    lib32z1-dev \
    liblz4-tool \
    libncurses5-dev \
    libsdl1.2-dev \
    libssl-dev \
    libwxgtk3.0-gtk3-dev \
    libxml2 \
    libxml2-utils \
    lzop \
    pngcrush \
    schedtool \
    squashfs-tools \
    xsltproc \
    zip \
    zlib1g-dev \
    openjdk-8-jdk \
    python3 \
    python3-pip \
    repo \
    && rm -rf /var/lib/apt/lists/*

# Java 8 по умолчанию
RUN update-alternatives --set java /usr/lib/jvm/java-8-openjdk-amd64/jre/bin/java \
    && update-alternatives --set javac /usr/lib/jvm/java-8-openjdk-amd64/bin/javac

# Пользователь для сборки (не root)
RUN useradd -m -s /bin/bash lineage
WORKDIR /home/lineage
USER lineage

# Git конфигурация по умолчанию (можно переопределить через ENV при запуске)
RUN git config --global user.name "VIRSTAK OS" \
    && git config --global user.email "virstak-os@localhost"

# Точка монтирования рабочего дерева LineageOS
VOLUME ["/home/lineage/android"]

CMD ["/bin/bash"]
