# 035: Replacing ENTRYPOINT with --entrypoint
#
# The image here lists a folder: its ENTRYPOINT is `ls -1`, and its CMD the
# folder to list. Arguments after the image name replace only the CMD. To
# run a different program, such as a shell to look around, replace the
# ENTRYPOINT with --entrypoint. Its value is just the program; its
# arguments still go after the image name.
#
# Run: ./run 35

docker build -t learn-lister .
docker run --rm learn-lister
docker run --rm learn-lister /etc/apk
docker run --rm --entrypoint cat learn-lister /etc/alpine-release
docker run --rm --entrypoint sh learn-lister -c 'echo a shell instead of ls'

# Arguments are not part of --entrypoint.
# docker run --rm --entrypoint 'cat /etc/alpine-release' learn-lister  # ERROR: no such file or directory

# TRY IT: run `docker run --rm -it --entrypoint sh learn-lister` in your
# terminal for a shell inside the image.
