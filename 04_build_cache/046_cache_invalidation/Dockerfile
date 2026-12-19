FROM alpine:3.25
RUN echo "before the copy" && sleep 2
COPY learn-message.txt /message.txt
RUN echo "after the copy" && sleep 2
CMD ["cat", "/message.txt"]
