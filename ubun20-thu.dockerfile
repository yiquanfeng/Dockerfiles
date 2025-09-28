FROM ubuntu:20.04
ARG UBUNTU_MIRROR="http://mirrors.tuna.tsinghua.edu.cn/ubuntu/" # to resolve the ca-certificate problem
RUN sed -i "s|http://archive.ubuntu.com|$UBUNTU_MIRROR|g" /etc/apt/sources.list && \
    sed -i "s|http://security.ubuntu.com|$UBUNTU_MIRROR|g" /etc/apt/sources.list

WORKDIR /workspace
ENTRYPOINT ["bash"]