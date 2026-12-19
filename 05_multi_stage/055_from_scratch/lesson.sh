# 055: The empty image, scratch
#
# `FROM scratch` starts from nothing at all. That is enough for a program
# that is a single file with nothing else to load, such as a C program
# compiled with -static, or a Go program. The image holds that one file, so
# it is tiny, and it has no shell or tools that an attacker could use.
#
# Run: ./run 55

docker build -t learn-scratch .
docker run --rm learn-scratch
docker image ls learn-scratch

# There is no shell in the image to run.
# docker run --rm learn-scratch sh  # ERROR: executable file not found in $PATH

# TRY IT: build with `--output type=local,dest=learn-bin` (lesson 053). As the
# image holds only the program, that is all you get, ready to copy out.
