# 053: Getting files out of a build
#
# A build does not have to make an image. --output type=local,dest=FOLDER
# writes the files of the finished build into a folder on your machine
# instead. It is handy when a build compiles something you want to use
# outside Docker. Here that is the whole of alpine plus the new file;
# lesson 055 shows how to export only the file you want.
#
# Run: ./run 53

docker build --output type=local,dest=learn-out .
ls learn-out
cat learn-out/report/result.txt
rm -rf learn-out

# TRY IT: use `--output type=tar,dest=learn-out.tar` to get a single archive
# instead, and list it with `tar -tf learn-out.tar | head`.
