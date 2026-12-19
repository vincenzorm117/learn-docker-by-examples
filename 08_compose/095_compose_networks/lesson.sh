# 095: Separate networks in Compose
#
# By default, every service of a project shares one network. With a
# top-level networks: section and a networks: list on each service, you can
# split them up, so that a service can only reach the services it shares a
# network with. Here a visitor on the front network can reach web, but
# cannot even look up db, which is only on the back network; web can reach
# both. Compose names the networks learn-networks_front and
# learn-networks_back.
#
# The visitor's second fetch fails on purpose.
#
# Run: ./run 95

docker compose up -d web db
docker compose run --rm visitor wget -q -O /dev/null http://web
echo "visitor to web: $?"
docker compose exec web wget -q -O /dev/null http://db
echo "web to db: $?"
docker compose run --rm visitor wget -q -O /dev/null http://db
echo "visitor to db: $?"
docker compose down

# TRY IT: put visitor on the back network too, and run the lesson again.
