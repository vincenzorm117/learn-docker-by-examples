# 039: Not running as root, with USER
#
# Containers run as root unless the image says otherwise. If the program
# has a flaw, an attacker gets root's powers inside the container, so it is
# safer to run it as an ordinary user. USER sets the user for the
# instructions after it and for the container's command. The user must exist
# in the image, so a RUN line creates it first with adduser.
#
# -u at `docker run` (lesson 012) can still choose another user.
#
# Run: ./run 39

docker build -t learn-user .
docker run --rm learn-user
docker run --rm learn-user whoami
docker run --rm -u root learn-user whoami

# The app user cannot write outside its own folders.
# docker run --rm learn-user touch /etc/new-file  # ERROR: Permission denied

# TRY IT: move `USER app` above the RUN line. Why does the build fail now?
