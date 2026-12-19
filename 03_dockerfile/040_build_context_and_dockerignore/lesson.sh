# 040: The build context and .dockerignore
#
# At the start of a build, Docker hands the build context, the folder given
# to `docker build`, to the builder. Only those files can be copied into the
# image. A file named .dockerignore in that folder lists files to leave out,
# so that secrets, logs and other clutter never reach the image, and big
# folders do not slow the build down.
#
# Patterns are matched from the top of the context: *.log matches debug.log,
# but not logs/old.log. **/*.log matches .log files in every folder.
#
# Here the Dockerfile copies the whole context. debug.log, the secrets folder
# and lesson.sh are left out by .dockerignore.
#
# Run: ./run 40

ls -A
docker build -t learn-context .
docker run --rm learn-context

# TRY IT: add `!important.log` as the last line of .dockerignore and create
# important.log. Lines starting with ! put files back in.
