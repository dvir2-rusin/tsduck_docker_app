FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Install TSDuck dependencies + SRT 1.5 (native in Ubuntu 24.04)
RUN apt-get update && apt-get install -y \
    build-essential \
    gcc \
    g++ \
    make \
    cmake \
    pkg-config \
    iproute2 \
    iputils-ping \
    ffmpeg \
    curl \
    wget \
    nano \
    libcurl4 \
    libpcap0.8 \
    libedit2 \
    libsrt1.5 \
    && apt-get clean

# Copy your TSDuck packages
COPY tsduck_3.33-3139.ubuntu22_amd64.deb /tmp/
COPY tsduck-dev_3.33-3139.ubuntu22_amd64.deb /tmp/

# Install TSDuck main + dev
RUN apt-get install -y /tmp/tsduck_3.33-3139.ubuntu22_amd64.deb
RUN apt-get install -y /tmp/tsduck-dev_3.33-3139.ubuntu22_amd64.deb

# clean .deb files
RUN rm -f /tmp/tsduck*.deb

# Test
RUN tsp --version

CMD ["bash"]
