# 056: Building one stage with --target
#
# --target <stage> stops the build at that stage, and makes it the image.
# Stages that the target does not need are skipped. That lets one Dockerfile
# make several images, here a debug image with extra tools and a lean
# release image. Without --target, the last stage, release, is built.
#
# The plain output shows which stages ran: the release build never runs
# the debug stage's `apk add strace`.
#
# Run: ./run 56

docker build -q --target build -t learn-target-build .
docker run --rm learn-target-build gcc --version
docker build -q --target debug -t learn-target-debug .
docker run --rm learn-target-debug which strace
docker build --progress=plain -t learn-target-release .
docker run --rm learn-target-release

# docker build --target nosuchstage .  # ERROR: target stage "nosuchstage" could not be found

# TRY IT: run `docker run --rm learn-target-debug strace hello`, which shows
# each request the program makes to the kernel.
