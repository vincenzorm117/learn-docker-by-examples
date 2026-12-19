# 012: Choosing the user and the working folder
#
# Unless told otherwise, the program in a container runs as root, the
# all-powerful user, in the folder the image chose, often /. -u picks another
# user, by name or by number, and -w another folder, which is created if it
# does not exist.
#
# Run: ./run 12

docker run --rm alpine:3.25 sh -c 'id; pwd'
docker run --rm -u nobody alpine:3.25 id
docker run --rm -u 1234:1234 alpine:3.25 id
docker run --rm -w /work alpine:3.25 pwd

# A user without root's powers cannot write to root's folder.
# docker run --rm -u nobody alpine:3.25 touch /root/file  # ERROR: Permission denied

# A name must exist in the image; a number need not.
# docker run --rm -u nosuchuser alpine:3.25 id  # ERROR: unable to find user nosuchuser

# TRY IT: run `docker run --rm -u nobody -w /tmp alpine:3.25 touch file`.
# Why does this one work?
