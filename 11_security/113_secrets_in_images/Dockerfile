FROM alpine:3.25

# Both of these are mistakes: they put secrets into the image.
ARG DB_PASSWORD
ENV API_KEY=abc123-do-not-share

RUN echo "setting up with $DB_PASSWORD" > /setup.log
CMD ["echo", "running"]
