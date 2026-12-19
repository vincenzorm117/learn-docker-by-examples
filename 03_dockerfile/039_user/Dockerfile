FROM alpine:3.25

# Create a user called app (with a group of the same name).
RUN adduser -D app

# Everything after USER, including the container's command, runs as app.
USER app
WORKDIR /home/app

CMD ["sh", "-c", "id; touch mine.txt && ls -l mine.txt"]
