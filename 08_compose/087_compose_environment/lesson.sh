# 087: Environment variables in Compose
#
# environment: sets variables in the container, like -e, and env_file: reads
# them from a file, like --env-file. When both give the same variable,
# environment: wins, so CITY is Lisbon, not the Porto from settings.env.
#
# In compose.yaml, $$ stands for a single $ that is passed on to the
# container's shell. A single $ would be filled in by Compose itself, from
# your shell's variables, which is the next lesson.
#
# Run: ./run 87

docker compose run --rm app
docker compose run --rm -e CITY=Faro app
docker compose down

# TRY IT: add LANGUAGE to environment: and see which value wins.
