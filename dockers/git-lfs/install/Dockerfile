ARG BASED_ON="ubuntu:latest"
FROM $BASED_ON

ARG VERSION=""
ARG ARCH=""
ARG OS=""
RUN echo "Using version ${VERSION}"
RUN echo "Using architecture ${ARCH}"
RUN echo "Using OS ${OS}"

WORKDIR /working-env/git-lfs

COPY ./saved-versions/${OS}-${ARCH}-${VERSION}.tar.gz ./saved-versions/downloaded.tar.gz
COPY ./install.sh ./install.sh

RUN chmod +x ./install.sh
RUN ./install.sh

RUN rm -rf ./install.sh
RUN rm -rf ./saved-versions
