# 036: Build arguments with ARG
#
# ARG declares a variable for the build. `docker build --build-arg NAME=value`
# sets it, and otherwise it has the default from the Dockerfile. Use it for
# things that change between builds, such as a version number, without
# editing the Dockerfile.
#
# Run: ./run 36

docker build -t learn-flavor:vanilla .
docker build --build-arg FLAVOR=chocolate -t learn-flavor:chocolate .
docker run --rm learn-flavor:vanilla
docker run --rm learn-flavor:chocolate

# TRY IT: build with --build-arg FLAVR=mint, misspelled. The build quietly
# ignores a name the Dockerfile does not declare, and uses the default.
