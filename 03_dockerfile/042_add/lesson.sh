# 042: ADD, and how it differs from COPY
#
# ADD works like COPY, with two extras. A local tar archive (also .tar.gz
# and similar) is unpacked into the destination. And the source can be a
# web address, which is downloaded during the build.
#
# Those extras can surprise you, so use COPY unless you want one of them.
# notes.tar.gz in this folder holds a folder called notes with two files.
#
# Run: ./run 42

docker build -t learn-add .
docker run --rm learn-add
docker run --rm learn-add cat /added/notes/one.txt

# TRY IT: use `ADD https://example.com/ /page.html` and look at the file.
