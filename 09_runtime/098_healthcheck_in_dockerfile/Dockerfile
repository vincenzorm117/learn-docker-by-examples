FROM nginx:1.30-alpine
HEALTHCHECK --interval=2s --timeout=2s --retries=2 \
    CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
