FROM alpine:3.25
RUN head -c 20000000 /dev/urandom > /tmp/big.bin && \
    wc -c /tmp/big.bin && \
    rm /tmp/big.bin
