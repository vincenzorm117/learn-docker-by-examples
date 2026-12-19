# 047: Order steps from least to most often changed
#
# Since a changed file reruns every step after its COPY, put the steps whose
# inputs rarely change first. A typical project copies only its list of
# dependencies, installs them (slow), and copies the rest of its code (which
# changes all the time) last.
#
# Both Dockerfiles here "install" what deps.txt lists, which takes three
# seconds. Dockerfile.slow copies everything first, so changing the app
# reruns the install. Dockerfile copies deps.txt on its own first, so the
# install stays cached. The first two builds use -q, which prints only the
# image ID.
#
# Run: ./run 47

cp app-v1.sh learn-app.sh
docker build -q -f Dockerfile.slow -t learn-order-slow .
docker build -q -t learn-order .

cp app-v2.sh learn-app.sh
docker build --progress=plain -f Dockerfile.slow -t learn-order-slow .
docker build --progress=plain -t learn-order .
docker run --rm learn-order

rm learn-app.sh

# TRY IT: add a line to deps.txt and build with Dockerfile. Which steps run
# now? Then remove the line again.
