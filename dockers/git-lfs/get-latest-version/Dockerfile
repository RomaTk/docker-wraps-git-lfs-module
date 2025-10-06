ARG BASED_ON="ubuntu:latest"
FROM $BASED_ON

WORKDIR /working-env/git-lfs

VOLUME [ "/working-env/git-lfs/configs" ]

COPY ./main.sh ./main.sh
RUN chmod +x ./main.sh