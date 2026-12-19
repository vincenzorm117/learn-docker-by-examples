# 088: Filling in values with ${...}
#
# Compose replaces ${NAME} in compose.yaml with a value it finds in your
# shell's environment or, failing that, in a file called .env next to
# compose.yaml. ${NAME:-default} uses default when NAME is unset or empty.
# This lets one file serve several setups, such as development and
# production.
#
# Here .env sets ALPINE_VERSION and NAME, and GREETING has no value, so its
# default is used. A variable set in your shell beats the one in .env;
# `env NAME=value command` sets one for a single command.
#
# Run: ./run 88

docker compose run --rm app
env GREETING=hi docker compose run --rm app
env NAME=Grace docker compose run --rm app
docker compose down

# TRY IT: remove ALPINE_VERSION from .env and run it again. What does
# Compose warn about, and which image does it try to use?
