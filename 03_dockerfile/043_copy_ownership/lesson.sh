# 043: Setting owner and permissions with COPY
#
# COPY makes root the owner of the files it copies. A program running as
# another user (lesson 039) may then be unable to change them. --chown picks
# the owner and group, and --chmod the permissions, such as 755 to make a
# script runnable by everyone. Both are cheaper than a RUN chown afterwards,
# which would store a second copy of the files in a new layer.
#
# stat prints the owner, group, permissions and name of each file.
#
# Run: ./run 43

docker build -t learn-ownership .
docker run --rm learn-ownership
docker run --rm learn-ownership /data/hello.sh

# TRY IT: copy hello.sh without --chmod, and try to run it.
