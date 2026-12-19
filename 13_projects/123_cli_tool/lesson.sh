# 123: A command-line tool in a container
#
# An image can package a command-line program, so that anyone with Docker can
# run it without installing its language. The ENTRYPOINT makes the image act
# like the program: arguments after the image name go to it (lesson 034).
# -i passes your input in (lesson 004), and a read-only bind mount of the
# current folder (lessons 064 and 066) lets it read your files.
#
# Run: ./run 123

docker build -t learn-wordcount .
docker run --rm learn-wordcount --help
echo 'the cat sat on the mat' | docker run --rm -i learn-wordcount
docker run --rm -v "$PWD:/data:ro" learn-wordcount poem.txt
docker run --rm -v "$PWD:/data:ro" learn-wordcount --top 3 poem.txt

# docker run --rm -v "$PWD:/data:ro" learn-wordcount missing.txt  # ERROR: wordcount: no such file: missing.txt

# TRY IT: make it feel like an installed program with
# alias wordcount='docker run --rm -i -v "$PWD:/data:ro" learn-wordcount'
# and then run `wordcount --top 5 poem.txt` from this folder.
