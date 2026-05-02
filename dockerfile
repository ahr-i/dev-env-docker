FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# 기본 패키지 설치
RUN apt-get update && apt-get install -y \
    git \
    curl \
    wget \
    vim \
    build-essential \
    ca-certificates \
    software-properties-common \
    bash-completion \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

# Node.js 설치
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs

# Python 설치
RUN apt-get update && apt-get install -y python3 python3-pip

# Java 설치
RUN apt-get install -y openjdk-17-jdk

# golang 설치
ENV GO_VERSION=1.22.5

RUN wget https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz \
    && rm -rf /usr/local/go \
    && tar -C /usr/local -xzf go${GO_VERSION}.linux-amd64.tar.gz \
    && rm go${GO_VERSION}.linux-amd64.tar.gz

ENV PATH="/usr/local/go/bin:${PATH}"

ENV GOPATH=/go
ENV PATH="$GOPATH/bin:${PATH}"

RUN mkdir -p $GOPATH/src $GOPATH/bin

# 작업 디렉토리
WORKDIR /workspace

CMD ["/bin/bash"]