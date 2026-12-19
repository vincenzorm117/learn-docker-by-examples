# Quiz 6: Storage (lessons 060-070)
#
# Replace each todo with your own commands, then run: ./quiz 6
# Check just one challenge, such as number 3: ./quiz 6 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. "$1" is the first value the check hands to the function, where a
# challenge mentions one. Each check runs in a new, empty folder, which is
# the current folder ($PWD) while your commands run.
#
# Give every container and volume you make a name that starts with
# learn-quiz. The checks remove all of those once they are done.

# 1. The stopped container learn-quiz-box wrote the file /note.txt. Print
# what is in that file. (Lesson 060)
read_box_note() {
    todo
}

# 2. Write the text kept into the file /data/note.txt of the volume
# learn-quiz-data, using an alpine:3.25 container. (Lesson 061)
write_to_volume() {
    todo
}

# 3. Print what is in /data/note.txt of the volume learn-quiz-data.
# (Lesson 061)
read_from_volume() {
    todo
}

# 4. Create an empty volume named learn-quiz-empty. (Lesson 062)
create_volume() {
    todo
}

# 5. Print the names of the volumes whose names start with learn-quiz-, one
# per line, and nothing else. (Lesson 062)
volume_names() {
    todo
}

# 6. The container learn-quiz-writer is running, and writes the file status
# into the volume learn-quiz-shared, which it has mounted at /shared. Print
# what is in that file, from a second container. (Lesson 063)
read_shared_status() {
    todo
}

# 7. "$1" is the full path of a folder on your machine. Print the names of
# the files in it, by mounting it into an alpine:3.25 container and running
# ls there. (Lesson 064)
list_host_folder() {
    todo
}

# 8. Using an alpine:3.25 container, create the file made.txt holding the text
# made inside, in the current folder. (Lesson 065)
write_to_host() {
    todo
}

# 9. Start an alpine:3.25 container named learn-quiz-reader in the background,
# running `sleep 300`, with the volume learn-quiz-data mounted read-only at
# /data. (Lesson 066)
start_read_only_reader() {
    todo
}

# 10. Do the same as challenge 9, but with --mount: start learn-quiz-reader,
# running `sleep 300`, with the volume learn-quiz-data read-only at /data.
# (Lesson 067)
start_reader_with_mount() {
    todo
}

# 11. Start an alpine:3.25 container named learn-quiz-tmp in the background,
# running `sleep 300`, with a tmpfs mounted at /scratch. (Lesson 068)
start_with_tmpfs() {
    todo
}

# 12. Fill a new volume named learn-quiz-html with the files that
# nginx:1.30-alpine keeps in /usr/share/nginx/html, and then print the names
# of the files in the volume. (Lesson 069)
html_volume_files() {
    todo
}

# 13. Pack the files of the volume learn-quiz-data into backup.tar.gz, in the
# current folder. (Lesson 070)
back_up_volume() {
    todo
}

# 14. Unpack backup.tar.gz, in the current folder, into a new volume named
# learn-quiz-restored. (Lesson 070)
restore_volume() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

c01_read_box_note() {
    docker run --name learn-quiz-box alpine:3.25 sh -c 'echo still here > /note.txt'
    expect "$(read_box_note)" "still here"
}

c02_write_to_volume() {
    write_to_volume
    expect "$(docker run --rm -v learn-quiz-data:/d alpine:3.25 cat /d/note.txt)" "kept"
}

c03_read_from_volume() {
    docker run --rm -v learn-quiz-data:/d alpine:3.25 sh -c 'echo from the volume > /d/note.txt'
    expect "$(read_from_volume)" "from the volume"
}

c04_create_volume() {
    create_volume > /dev/null
    expect "$(docker volume inspect --format '{{.Name}}' learn-quiz-empty)" "learn-quiz-empty"
}

c05_volume_names() {
    docker volume create learn-quiz-one > /dev/null
    docker volume create learn-quiz-two > /dev/null
    expect "$(volume_names | sort)" "learn-quiz-one
learn-quiz-two"
}

c06_read_shared_status() {
    docker run -d --name learn-quiz-writer -v learn-quiz-shared:/shared alpine:3.25 sh -c 'echo ready > /shared/status; sleep 300' > /dev/null
    sleep 1
    expect "$(read_shared_status)" "ready"
}

c07_list_host_folder() {
    mkdir folder
    touch folder/apple folder/pear
    expect "$(list_host_folder "$PWD/folder")" "apple
pear"
}

c08_write_to_host() {
    write_to_host
    expect "$(cat made.txt)" "made inside"
}

c09_start_read_only_reader() {
    start_read_only_reader > /dev/null
    expect "$(docker inspect --format '{{range .Mounts}}{{.Name}} {{.Destination}} {{.RW}}{{end}}' learn-quiz-reader)" "learn-quiz-data /data false"
}

c10_start_reader_with_mount() {
    start_reader_with_mount > /dev/null
    expect "$(docker inspect --format '{{range .Mounts}}{{.Name}} {{.Destination}} {{.RW}}{{end}}' learn-quiz-reader)" "learn-quiz-data /data false"
}

c11_start_with_tmpfs() {
    start_with_tmpfs > /dev/null
    expect "$(docker exec learn-quiz-tmp sh -c 'grep " /scratch " /proc/mounts | cut -d " " -f 3')" "tmpfs"
}

c12_html_volume_files() {
    expect "$(html_volume_files)" "50x.html
index.html"
    expect "$(docker volume ls --quiet --filter name=^learn-quiz-html)" "learn-quiz-html"
}

c13_back_up_volume() {
    docker run --rm -v learn-quiz-data:/d alpine:3.25 sh -c 'echo saved > /d/note.txt'
    back_up_volume
    expect_contains "$(tar -tzf backup.tar.gz)" "note.txt"
}

c14_restore_volume() {
    mkdir files
    echo restored > files/note.txt
    tar -czf backup.tar.gz -C files .
    restore_volume
    expect "$(docker run --rm -v learn-quiz-restored:/d alpine:3.25 cat /d/note.txt)" "restored"
}
