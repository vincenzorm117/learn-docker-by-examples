# 113: Secrets do not belong in images
#
# Anyone who can pull an image can read everything in it, including its
# settings and how it was built. An ENV value is stored in the image's
# settings, and an ARG used by a RUN step is written into the image's
# history. The build even warns about names that look like secrets.
#
# Pass secrets when the container runs instead (with -e or a mounted file),
# or, when the build itself needs one, as a build secret (lesson 052), which
# is never stored in the image.
#
# Run: ./run 113

docker build -t learn-leaky --build-arg DB_PASSWORD=hunter2 .

docker image inspect --format '{{.Config.Env}}' learn-leaky
docker history --no-trunc --format '{{.CreatedBy}}' learn-leaky

# TRY IT: remove the ENV line, and run the image with -e API_KEY=abc123
# instead. Check that `docker image inspect` no longer shows it.
