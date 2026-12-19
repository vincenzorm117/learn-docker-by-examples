# 124: A static site, built and served
#
# A multi-stage build (lesson 054) generates a website in one stage, and
# serves it from another. The first stage runs build.py with Python, which
# turns pages/*.txt into HTML. The second starts again from nginx, and copies
# in only the finished HTML, so the image that is run holds no Python and no
# sources. (50x.html is nginx's own error page, from its image.)
#
# Run: ./run 124

docker build -t learn-site .
docker run -d --name learn-site -p 8080:80 learn-site
curl -s --retry 10 --retry-all-errors --retry-delay 1 http://localhost:8080/
curl -s http://localhost:8080/about.html
docker exec learn-site ls /usr/share/nginx/html
docker exec learn-site sh -c 'command -v python3 || echo "no python in this image"'
docker rm -f learn-site

# TRY IT: add a page pages/contact.txt and a link to it in build.py's
# template, then build and run again. Which build steps were cached?
