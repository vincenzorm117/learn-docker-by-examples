# 059: Running tests in a build stage
#
# A stage can start FROM an earlier stage, keeping everything in it. A test
# stage builds on the build stage and runs the tests. If a test fails, its
# RUN fails, and so does the build, so a broken program never becomes an
# image. Build it with --target test, for example in your CI.
#
# Remember that a build skips stages the target does not need: building
# release alone does not run the tests. (Only the first time does the
# plain output show "test passed"; later the step is CACHED.)
#
# Run: ./run 59

docker build --progress=plain --target test -t learn-add-test .

# A failing test fails the build:
# docker build --target test --build-arg EXPECTED=6 -t learn-add-test .  # ERROR: did not complete successfully: exit code: 1

docker build -q -t learn-add .
docker run --rm learn-add 2 3
docker run --rm learn-add 40 2

# TRY IT: in the release stage, change --from=build to --from=test (the test
# stage holds /src/add too). Now release depends on test, so building it
# always runs the tests.
