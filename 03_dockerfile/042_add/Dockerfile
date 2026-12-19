FROM alpine:3.25

# COPY copies the archive as it is.
COPY notes.tar.gz /copied/

# ADD unpacks a local tar archive into the folder.
ADD notes.tar.gz /added/

CMD ["ls", "-R", "/copied", "/added"]
