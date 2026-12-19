# 052: Passing a secret to a build
#
# A build step sometimes needs a password or a token, for example to
# download private packages. Never pass it with ARG or COPY: those end up in
# the image, where anyone with the image can read them (lesson 113).
#
# `RUN --mount=type=secret,id=token` makes the secret readable as the file
# /run/secrets/token, during that one step only. `docker build --secret`
# supplies it, here from the environment variable TOKEN. required=true makes
# the build fail if no secret is given. The secret is not part of the cache
# key, so --no-cache makes the step run, and print, every time.
#
# Run: ./run 52

TOKEN=s3cr3t-value docker build --progress=plain --no-cache --secret id=token,env=TOKEN -t learn-secret .
docker history learn-secret

# The secret is nowhere in the image:
docker run --rm learn-secret

# docker build --no-cache -t learn-secret .  # ERROR: secret token: not found

# TRY IT: put the token in a file, learn-token.txt, and pass it with
# `--secret id=token,src=learn-token.txt` instead.
