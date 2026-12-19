FROM alpine:3.25

# ENV sets environment variables that stay in the image, so every container
# starts with them. Later instructions can use them too.
ENV APP_HOME=/srv/app
ENV GREETING=hello NAME=world

WORKDIR $APP_HOME

CMD ["sh", "-c", "echo \"$GREETING, $NAME, from $(pwd)\""]
