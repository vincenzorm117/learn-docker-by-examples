FROM python:3.14-alpine
COPY wordcount.py /app/wordcount.py

# Files to count are mounted here, so relative names work.
WORKDIR /data
USER nobody

# The image behaves like the program: anything after the image name in
# docker run becomes the program's arguments.
ENTRYPOINT ["python", "/app/wordcount.py"]
