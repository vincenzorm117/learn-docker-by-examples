# 041: Other Dockerfiles, and none at all
#
# `docker build` looks for a file called Dockerfile in the build context.
# -f (file) names another one, so one folder can hold several recipes.
#
# With - in place of the folder, the Dockerfile is read from the input
# instead, and there is no build context at all, so COPY has nothing to copy
# from. That suits small images that need no files.
#
# Run: ./run 41

docker build -t learn-default .
docker build -f debug.Dockerfile -t learn-debug .
docker run --rm learn-default
docker run --rm learn-debug

cat debug.Dockerfile | docker build -t learn-from-input -
docker run --rm learn-from-input

# TRY IT: pipe a Dockerfile with a COPY line into `docker build -`, and read
# the error.
