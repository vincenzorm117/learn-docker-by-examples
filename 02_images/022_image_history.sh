# 022: How an image was made: docker history
#
# Each layer of an image comes from one step of the recipe that built it.
# `docker history` lists those steps, newest first, with the size each one
# added. Steps that only change settings, such as CMD or ENV, add no files
# and have size 0B. <missing> means that step has no image of its own on
# your machine, because it was built elsewhere.
#
# alpine has just two steps: add the files, and set the default command.
# nginx:1.30-alpine was built on top of an alpine image, so the last two
# steps in its list are that alpine image's two steps. They name the exact
# Alpine release it used, which need not be 3.25.
#
# Run: ./run 22

docker history alpine:3.25
docker history nginx:1.30-alpine

# TRY IT: add --no-trunc to see the full command of each step.
