# 030: Putting your own files into an image with COPY
#
# COPY copies files from the build context into the image. This is how your
# program gets in. The source path is relative to the build context, and the
# destination is a path inside the image. A source outside the context
# cannot be copied: the build can only see the context.
#
# Run: ./run 30

docker build -t learn-copy .
docker run --rm learn-copy
docker run --rm learn-copy ls -l /usr/local/bin

# TRY IT: change greet.sh, then build and run again. Only the image has the
# new version; containers never see this folder.
