# 050: Several lines in one step with heredocs
#
# A heredoc, `<<EOF` followed by lines and a closing EOF, lets one RUN hold
# a whole script, one command per line, without && and backslashes. It runs
# as a single step, so it makes a single layer. COPY <<EOF writes the lines
# into a file in the image, with no file needed in the build context.
#
# Heredocs work in Docker 23 and later. Any word can take the place of EOF.
#
# Run: ./run 50

docker build -q -t learn-heredoc .
docker history learn-heredoc
docker run --rm learn-heredoc

# TRY IT: add `set -e` as the first line of the RUN heredoc and a line
# `false` after the mkdir. What happens to the build?
