# 004: Sending input to a container with -i
#
# A container's output comes back to your terminal, but your input does not
# reach it unless you ask for that with -i (interactive). Without -i, the
# program sees no input at all, so tr below has nothing to change.
#
# Run: ./run 4

echo hello | docker run --rm -i alpine:3.25 tr a-z A-Z
echo hello | docker run --rm alpine:3.25 tr a-z A-Z

# TRY IT: in your terminal, run `docker run --rm -it alpine:3.25 sh`. -t gives
# the container a terminal, so -it together give you a shell inside the
# container. Look around with ls and ps, then type exit to leave.
