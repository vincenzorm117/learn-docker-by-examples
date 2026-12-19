# Refuses to start without a GREETING, like many servers without their settings.
if [ -z "$GREETING" ]; then
    echo "start.sh: GREETING is not set" >&2
    exit 1
fi
echo "$GREETING from the app"
exec sleep 3600
