# 045: The build cache
#
# Docker keeps every layer it builds. Before running a step, it checks
# whether it has already run the very same step on the very same layers
# below, and if so it reuses the result instead. Such a step shows CACHED.
#
# --progress=plain prints every step as plain text, with its timings, instead
# of the summary that a terminal normally shows. The first build waits for
# `sleep 3`, and the second is instant. If you have run this lesson before,
# both builds are already cached.
#
# Run: ./run 45

docker build --progress=plain -t learn-cache .
docker build --progress=plain -t learn-cache .
docker run --rm learn-cache

# TRY IT: change `sleep 3` to `sleep 4` and build again. Is it cached?
