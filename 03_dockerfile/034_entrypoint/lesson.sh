# 034: ENTRYPOINT: making an image act like a program
#
# With ENTRYPOINT, the image always runs the same program. CMD then only
# holds default arguments for it, and anything you put after the image name
# in `docker run` replaces those arguments, not the program. The image
# behaves like a command that takes arguments.
#
# Run: ./run 34

docker build -t learn-hello .
docker run --rm learn-hello
docker run --rm learn-hello Ada
docker run --rm learn-hello Ada and Grace

# TRY IT: remove the CMD line, build, and run the image with no arguments.
