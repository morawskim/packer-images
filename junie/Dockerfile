ARG JUNIE_VERSION="4100.11"

FROM ubuntu:latest as builder
ARG JUNIE_VERSION
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && \
    apt-get -y install \
        wget unzip ca-certificates \
        --no-install-recommends && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
RUN wget -q -Ojunie.zip https://github.com/JetBrains/junie/releases/download/$JUNIE_VERSION/junie-release-${JUNIE_VERSION}-linux-amd64.zip
RUN mkdir -p /opt/junie && unzip -q junie.zip -d /opt/junie

FROM ubuntu:latest as junie
RUN useradd --create-home --shell /bin/bash junie
COPY junie_launcher.sh /usr/local/bin/junie
COPY --from=builder /opt/junie /opt/junie
CMD ["/bin/bash"]
USER junie
