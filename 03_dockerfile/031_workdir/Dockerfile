FROM alpine:3.25

# WORKDIR sets the folder that later instructions, and the container's
# command, run in. It is created if it does not exist.
WORKDIR /app

# A relative destination, such as ., means the WORKDIR: /app here.
COPY notes.txt .
RUN echo "RUN also starts in $(pwd)" > run.txt

CMD ["ls"]
