# Stage 1: turn the text pages into HTML with Python.
FROM python:3.14-alpine AS build
WORKDIR /work
COPY build.py .
COPY pages/ pages/
RUN python build.py

# Stage 2: serve the HTML with nginx. Python and the text pages stay behind.
FROM nginx:1.30-alpine
COPY --from=build /work/site/ /usr/share/nginx/html/
