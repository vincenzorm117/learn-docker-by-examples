FROM alpine:3.25
RUN --mount=type=secret,id=token,required=true \
    echo "the token has $(wc -c < /run/secrets/token) characters"
CMD ["sh", "-c", "cat /run/secrets/token 2>/dev/null || echo no token in the image"]
