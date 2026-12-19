FROM alpine:3.25

RUN <<EOF
mkdir -p /app
echo "one RUN, several lines" > /app/notes.txt
echo "and still a single layer" >> /app/notes.txt
EOF

COPY <<EOF /app/greeting.txt
Hello from a heredoc.
This file was never on your disk.
EOF

CMD ["sh", "-c", "cat /app/notes.txt /app/greeting.txt"]
