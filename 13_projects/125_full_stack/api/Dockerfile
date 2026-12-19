FROM python:3.14-alpine
ENV PYTHONUNBUFFERED=1
WORKDIR /app

# /data belongs to the app user. A new, empty volume mounted there takes on
# this owner (lesson 069), so the app can write to it.
RUN adduser -D -H app && mkdir /data && chown app /data

COPY api.py .
USER app
CMD ["python", "api.py"]
