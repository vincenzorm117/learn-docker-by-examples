# 054: Two stages: build in one, run in another
#
# A Dockerfile can hold several stages, each starting with its own FROM.
# Only the last stage becomes the image. An earlier stage can install a
# compiler and build the program, and the last one starts afresh and takes
# just the result, with COPY --from=<stage name>. `AS build` names a stage.
#
# The compiler, gcc, and its tools take up over 150MB, and the final image
# does not contain them. The first build downloads them with apk, Alpine's
# package manager.
#
# Run: ./run 54

docker build -t learn-two-stages .
docker run --rm learn-two-stages

# The compiler stayed behind in the build stage.
# docker run --rm learn-two-stages gcc --version  # ERROR: executable file not found in $PATH

# TRY IT: change the message in hello.c and build again. Which steps are
# cached?
