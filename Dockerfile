FROM alpine:3.24.1
WORKDIR /app
COPY catalog.sh .
USER 65532:65532
ENTRYPOINT ["/bin/sh", "/app/catalog.sh"]
