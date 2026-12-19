FROM python:3.14-alpine

# Send print() output out straight away, so docker logs shows it at once.
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# The app needs no special powers, so it runs as a user of its own.
RUN adduser -D -H app

COPY app.py .
USER app

EXPOSE 8000

# Healthy means that /health answers. While the container starts, check
# every second; after that, every 10 seconds.
HEALTHCHECK --interval=10s --timeout=3s --start-period=10s --start-interval=1s \
    CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://localhost:8000/health')"]

CMD ["python", "app.py"]
