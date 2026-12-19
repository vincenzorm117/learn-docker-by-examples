# 031: Choosing the working folder with WORKDIR
#
# WORKDIR changes the current folder for the instructions after it, such as
# COPY and RUN, and for the container's command. It works like `cd`, but
# lasts until the next WORKDIR. It saves writing the same long path again
# and again.
#
# Run: ./run 31

docker build -t learn-workdir .
docker run --rm learn-workdir
docker run --rm learn-workdir pwd
docker run --rm learn-workdir cat notes.txt run.txt

# TRY IT: add a second WORKDIR with a relative path, such as `WORKDIR data`.
# Where does it end up?
