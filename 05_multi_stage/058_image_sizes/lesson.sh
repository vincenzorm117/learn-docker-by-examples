# 058: Comparing image sizes
#
# The same program, in three images: the build stage with the whole
# compiler, alpine with just the program added, and scratch with nothing but
# the program. Smaller images download faster and contain less that can go
# wrong or be attacked.
#
# With Docker's newer image store, `docker image ls` shows two sizes:
# CONTENT SIZE is what is downloaded, compressed, and DISK USAGE what is
# stored after unpacking. Older setups show a single SIZE column.
#
# Run: ./run 58

docker build -q --target build -t learn-size-build .
docker build -q --target on-alpine -t learn-size-alpine .
docker build -q --target on-scratch -t learn-size-scratch .
docker image ls --filter reference='learn-size-*'
docker run --rm learn-size-scratch

# TRY IT: run `docker history learn-size-build` to see which step makes it
# so big.
