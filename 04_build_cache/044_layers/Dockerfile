FROM alpine:3.25
RUN echo "first" > /first.txt
RUN echo "second" > /second.txt
ENV GREETING=hello
CMD ["cat", "/first.txt", "/second.txt"]
