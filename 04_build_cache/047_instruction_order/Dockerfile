FROM alpine:3.25
WORKDIR /app
COPY deps.txt .
RUN echo "installing $(cat deps.txt | tr '\n' ' ')" && sleep 3
COPY . .
CMD ["sh", "learn-app.sh"]
