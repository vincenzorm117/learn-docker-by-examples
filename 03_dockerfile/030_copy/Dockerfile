FROM alpine:3.25

# COPY takes a file from the build context (this folder) and puts it into the
# image, at the path given last.
COPY greet.sh /usr/local/bin/greet.sh

CMD ["sh", "/usr/local/bin/greet.sh"]
