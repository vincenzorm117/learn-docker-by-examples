# 046: What makes the cache miss
#
# For COPY and ADD, Docker compares the contents of the files being copied.
# If any of them changed, that step runs again, and so does every step after
# it, because each one builds on the layers below. The steps before it are
# still cached.
#
# The lesson copies first.txt and then second.txt to learn-message.txt, so
# the second build sees a changed file. Look for CACHED in its output.
#
# Run: ./run 46

cp first.txt learn-message.txt
docker build --progress=plain -t learn-invalidate .
docker run --rm learn-invalidate

cp second.txt learn-message.txt
docker build --progress=plain -t learn-invalidate .
docker run --rm learn-invalidate

rm learn-message.txt

# TRY IT: run `touch first.txt` between two builds of the same text. Does a
# new modification time alone make the cache miss?
