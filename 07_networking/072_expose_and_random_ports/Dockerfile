FROM python:3.14-alpine
WORKDIR /site
COPY index.html .
# Says that the program listens on port 8000. It does not publish anything.
EXPOSE 8000
CMD ["python", "-m", "http.server", "8000"]
