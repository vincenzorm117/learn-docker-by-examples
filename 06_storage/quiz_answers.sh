# Worked answers for quiz 6: Storage
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. The stopped container learn-quiz-box wrote the file /note.txt. Print
# what is in that file. (Lesson 060)
read_box_note() {
    docker cp learn-quiz-box:/note.txt note.txt
    cat note.txt
}

# 2. Write the text kept into the file /data/note.txt of the volume
# learn-quiz-data, using an alpine:3.25 container. (Lesson 061)
write_to_volume() {
    docker run --rm -v learn-quiz-data:/data alpine:3.25 sh -c 'echo kept > /data/note.txt'
}

# 3. Print what is in /data/note.txt of the volume learn-quiz-data.
# (Lesson 061)
read_from_volume() {
    docker run --rm -v learn-quiz-data:/data alpine:3.25 cat /data/note.txt
}

# 4. Create an empty volume named learn-quiz-empty. (Lesson 062)
create_volume() {
    docker volume create learn-quiz-empty
}

# 5. Print the names of the volumes whose names start with learn-quiz-, one
# per line, and nothing else. (Lesson 062)
volume_names() {
    docker volume ls --filter name=^learn-quiz- --format '{{.Name}}'
}

# 6. The container learn-quiz-writer is running, and writes the file status
# into the volume learn-quiz-shared, which it has mounted at /shared. Print
# what is in that file, from a second container. (Lesson 063)
read_shared_status() {
    docker run --rm -v learn-quiz-shared:/shared alpine:3.25 cat /shared/status
}

# 7. "$1" is the full path of a folder on your machine. Print the names of
# the files in it, by mounting it into an alpine:3.25 container and running
# ls there. (Lesson 064)
list_host_folder() {
    docker run --rm -v "$1:/folder" alpine:3.25 ls /folder
}

# 8. Using an alpine:3.25 container, create the file made.txt holding the text
# made inside, in the current folder. (Lesson 065)
write_to_host() {
    docker run --rm -v "$PWD:/out" alpine:3.25 sh -c 'echo made inside > /out/made.txt'
}

# 9. Start an alpine:3.25 container named learn-quiz-reader in the background,
# running `sleep 300`, with the volume learn-quiz-data mounted read-only at
# /data. (Lesson 066)
start_read_only_reader() {
    docker run -d --name learn-quiz-reader -v learn-quiz-data:/data:ro alpine:3.25 sleep 300
}

# 10. Do the same as challenge 9, but with --mount: start learn-quiz-reader,
# running `sleep 300`, with the volume learn-quiz-data read-only at /data.
# (Lesson 067)
start_reader_with_mount() {
    docker run -d --name learn-quiz-reader --mount type=volume,source=learn-quiz-data,target=/data,readonly alpine:3.25 sleep 300
}

# 11. Start an alpine:3.25 container named learn-quiz-tmp in the background,
# running `sleep 300`, with a tmpfs mounted at /scratch. (Lesson 068)
start_with_tmpfs() {
    docker run -d --name learn-quiz-tmp --tmpfs /scratch alpine:3.25 sleep 300
}

# 12. Fill a new volume named learn-quiz-html with the files that
# nginx:1.30-alpine keeps in /usr/share/nginx/html, and then print the names
# of the files in the volume. (Lesson 069)
html_volume_files() {
    # Mounting the new volume there makes Docker copy the files in.
    docker run --rm -v learn-quiz-html:/usr/share/nginx/html nginx:1.30-alpine true
    docker run --rm -v learn-quiz-html:/html alpine:3.25 ls /html
}

# 13. Pack the files of the volume learn-quiz-data into backup.tar.gz, in the
# current folder. (Lesson 070)
back_up_volume() {
    docker run --rm -v learn-quiz-data:/data -v "$PWD:/backup" alpine:3.25 tar -czf /backup/backup.tar.gz -C /data .
}

# 14. Unpack backup.tar.gz, in the current folder, into a new volume named
# learn-quiz-restored. (Lesson 070)
restore_volume() {
    docker run --rm -v learn-quiz-restored:/data -v "$PWD:/backup" alpine:3.25 tar -xzf /backup/backup.tar.gz -C /data
}
