# Learn Docker by examples

125 small Docker examples, in order. Each one teaches a single new thing, and builds only on the ones before it. After each section, a quiz of small challenges lets you test yourself. They are written for people who can already program but are new to Docker, and they use only a handful of small official images.

## Getting started

Install [Docker Desktop](https://docs.docker.com/get-started/get-docker/) (macOS, Windows or Linux), or Docker Engine with the Compose plugin (Linux). Start it, then run a lesson by its number:

```sh
./run 1
```

The script prints each command of the lesson after a `$`, followed by what it printed. A command that runs inside `$(...)` is shown with `$$`.

The scripts need a POSIX shell, as on macOS, Linux or WSL on Windows. Without the script, open the lesson and type its commands yourself, from the folder the lesson is in.

### The images the lessons use

The lessons use only these images from Docker Hub, which are downloaded the first time a lesson needs them:

```sh
docker pull hello-world
docker pull alpine:3.25
docker pull nginx:1.30-alpine
docker pull python:3.14-alpine
docker pull registry:3
```

Docker Hub limits how many images you can download in an hour without an account. If a download fails because of too many requests, wait a while, or log in with `docker login`, which raises the limit.

## Layout

Each section has its own folder, holding its lessons in order, followed by its quiz and the worked answers. A lesson that needs files of its own, such as a Dockerfile, is a folder with a `lesson.sh` inside:

```text
01_containers/
    001_hello_world.sh
    ...
    017_removing_containers.sh
    quiz.sh            # ./quiz 1
    quiz_answers.sh
02_images/
...
03_dockerfile/
    028_first_dockerfile/
        Dockerfile
        lesson.sh      # ./run 28
...
```

## How to use a lesson

1. Open the lesson and read the comment at the top, then the commands, and any files next to them.
2. Guess what it prints, then run it.
3. Uncomment the lines marked `ERROR`, one at a time, run the lesson again, and read what Docker says. Each shows a mistake that Docker catches, with part of the message you get.
4. Do the `TRY IT` exercise at the bottom.

Some commands in the lessons fail on purpose, to show what failure looks like. The lesson's comments say so.

## Cleaning up

Everything the lessons and quizzes create, such as containers, volumes, networks and images, has a name that starts with `learn-`. Each lesson removes its own containers, volumes and networks when it finishes; the images it builds are kept, so later runs are faster. To remove all of it, for example after stopping a lesson halfway with Ctrl-C:

```sh
./cleanup
```

It removes only things whose names start with `learn-`, and keeps the downloaded images listed above.

When a lesson builds an image again after a change, the old version loses its name and shows up as `<none>` in `docker image ls`, so `./cleanup` cannot tell that it came from this course. `docker image prune` removes all such unnamed images, including ones that did not come from the course.

## Quizzes

Each section ends with a quiz, 157 challenges in all. Each challenge asks for some Docker commands, or for a file such as a Dockerfile or a compose file.

```sh
./quiz 5      # check quiz 5
./quiz 5 3    # check only challenge 3, with full details
```

1. Open the quiz file in the section folder, such as `05_multi_stage/quiz.sh`.
2. Replace each `todo` (or `TODO`, for a file) with your own answer. Every challenge names the lesson to go back to if you are stuck.
3. Run the quiz as often as you like. It lists each challenge as `ok`, `todo` or `FAILED`, and shows your score.

Worked answers are next to each quiz, in `quiz_answers.sh`. To start a quiz again, run `git restore 05_multi_stage/quiz.sh`.

## Lessons

- [Running containers](#running-containers) (001-017)
- [Images](#images) (018-027)
- [Writing a Dockerfile](#writing-a-dockerfile) (028-043)
- [Layers and the build cache](#layers-and-the-build-cache) (044-053)
- [Multi-stage builds](#multi-stage-builds) (054-059)
- [Volumes and mounts](#volumes-and-mounts) (060-070)
- [Networking](#networking) (071-081)
- [Docker Compose](#docker-compose) (082-097)
- [Health, signals and limits](#health-signals-and-limits) (098-105)
- [Sharing images](#sharing-images) (106-109)
- [Security](#security) (110-114)
- [Troubleshooting](#troubleshooting) (115-121)
- [Putting it together](#putting-it-together) (122-125)

### Running containers

- [001](01_containers/001_hello_world.sh) Hello, world
- [002](01_containers/002_run_a_command.sh) Running a command in a container
- [003](01_containers/003_containers_are_kept.sh) Containers stay after they exit
- [004](01_containers/004_input.sh) Sending input to a container with -i
- [005](01_containers/005_detached.sh) Running in the background with -d
- [006](01_containers/006_listing_containers.sh) Listing containers
- [007](01_containers/007_logs.sh) Reading a container's output with docker logs
- [008](01_containers/008_exec.sh) Running a command in a running container
- [009](01_containers/009_lifecycle.sh) The life of a container
- [010](01_containers/010_exit_codes.sh) Exit codes
- [011](01_containers/011_environment_variables.sh) Environment variables
- [012](01_containers/012_user_and_workdir.sh) Choosing the user and the working folder
- [013](01_containers/013_inspect.sh) Looking inside with docker inspect
- [014](01_containers/014_top_and_stats.sh) Processes and resource use
- [015](01_containers/015_restart_policies.sh) Restarting automatically
- [016](01_containers/016_copying_files.sh) Copying files in and out
- [017](01_containers/017_removing_containers.sh) Removing many containers

**Quiz 1:** [18 challenges](01_containers/quiz.sh) ([answers](01_containers/quiz_answers.sh))

### Images

- [018](02_images/018_pulling_images.sh) Downloading images with docker pull
- [019](02_images/019_tags.sh) Tags
- [020](02_images/020_tagging_images.sh) Giving an image another name with docker tag
- [021](02_images/021_digests.sh) Digests: names that never move
- [022](02_images/022_image_history.sh) How an image was made: docker history
- [023](02_images/023_image_config.sh) An image's settings
- [024](02_images/024_save_and_load.sh) Moving an image as a file: docker save and docker load
- [025](02_images/025_commit.sh) Making an image from a container with docker commit
- [026](02_images/026_platforms.sh) Images for other kinds of processor
- [027](02_images/027_removing_images.sh) Removing images

**Quiz 2:** [13 challenges](02_images/quiz.sh) ([answers](02_images/quiz_answers.sh))

### Writing a Dockerfile

- [028](03_dockerfile/028_first_dockerfile/) Your first Dockerfile
- [029](03_dockerfile/029_run_instruction/) Running commands at build time with RUN
- [030](03_dockerfile/030_copy/) Putting your own files into an image with COPY
- [031](03_dockerfile/031_workdir/) Choosing the working folder with WORKDIR
- [032](03_dockerfile/032_env/) Settings in the image with ENV
- [033](03_dockerfile/033_cmd_forms/) Two ways to write CMD
- [034](03_dockerfile/034_entrypoint/) ENTRYPOINT: making an image act like a program
- [035](03_dockerfile/035_overriding_at_run_time/) Replacing ENTRYPOINT with --entrypoint
- [036](03_dockerfile/036_build_args/) Build arguments with ARG
- [037](03_dockerfile/037_arg_scope/) Where an ARG can be used
- [038](03_dockerfile/038_labels/) Notes on an image with LABEL
- [039](03_dockerfile/039_user/) Not running as root, with USER
- [040](03_dockerfile/040_build_context_and_dockerignore/) The build context and .dockerignore
- [041](03_dockerfile/041_other_dockerfiles/) Other Dockerfiles, and none at all
- [042](03_dockerfile/042_add/) ADD, and how it differs from COPY
- [043](03_dockerfile/043_copy_ownership/) Setting owner and permissions with COPY

**Quiz 3:** [16 challenges](03_dockerfile/quiz.sh) ([answers](03_dockerfile/quiz_answers.sh))

### Layers and the build cache

- [044](04_build_cache/044_layers/) An image is a stack of layers
- [045](04_build_cache/045_cache_hits/) The build cache
- [046](04_build_cache/046_cache_invalidation/) What makes the cache miss
- [047](04_build_cache/047_instruction_order/) Order steps from least to most often changed
- [048](04_build_cache/048_layer_size/) Deleting a file in a later step does not shrink the image
- [049](04_build_cache/049_no_cache/) Building without the cache
- [050](04_build_cache/050_heredocs/) Several lines in one step with heredocs
- [051](04_build_cache/051_cache_mounts/) Keeping files between builds with a cache mount
- [052](04_build_cache/052_build_secrets/) Passing a secret to a build
- [053](04_build_cache/053_build_output/) Getting files out of a build

**Quiz 4:** [11 challenges](04_build_cache/quiz.sh) ([answers](04_build_cache/quiz_answers.sh))

### Multi-stage builds

- [054](05_multi_stage/054_two_stages/) Two stages: build in one, run in another
- [055](05_multi_stage/055_from_scratch/) The empty image, scratch
- [056](05_multi_stage/056_build_target/) Building one stage with --target
- [057](05_multi_stage/057_copy_from_image/) Copying from another image
- [058](05_multi_stage/058_image_sizes/) Comparing image sizes
- [059](05_multi_stage/059_test_stage/) Running tests in a build stage

**Quiz 5:** [6 challenges](05_multi_stage/quiz.sh) ([answers](05_multi_stage/quiz_answers.sh))

### Volumes and mounts

- [060](06_storage/060_throwaway_filesystem.sh) A container's files belong to that container
- [061](06_storage/061_named_volumes.sh) Keeping data in a named volume
- [062](06_storage/062_managing_volumes.sh) Managing volumes
- [063](06_storage/063_sharing_volumes.sh) Sharing a volume between containers
- [064](06_storage/064_bind_mounts/) Bind mounts: using a folder from your machine
- [065](06_storage/065_writing_through_bind_mounts.sh) Containers can write into a bind mount
- [066](06_storage/066_read_only_mounts.sh) Read-only mounts
- [067](06_storage/067_mount_flag.sh) The longer --mount syntax
- [068](06_storage/068_tmpfs.sh) tmpfs: files kept only in memory
- [069](06_storage/069_volume_from_image_content.sh) A new volume is filled from the image
- [070](06_storage/070_backing_up_volumes.sh) Backing up and restoring a volume

**Quiz 6:** [14 challenges](06_storage/quiz.sh) ([answers](06_storage/quiz_answers.sh))

### Networking

- [071](07_networking/071_publishing_ports.sh) Publishing a port
- [072](07_networking/072_expose_and_random_ports/) EXPOSE, and letting Docker pick the host port
- [073](07_networking/073_localhost_only.sh) Publishing only to your own machine
- [074](07_networking/074_default_bridge.sh) The default network has no names
- [075](07_networking/075_user_defined_networks.sh) Your own network: reaching containers by name
- [076](07_networking/076_network_aliases.sh) More names for a container
- [077](07_networking/077_multiple_networks.sh) Containers on several networks
- [078](07_networking/078_no_network.sh) No network at all
- [079](07_networking/079_sharing_a_network_namespace.sh) Sharing another container's network
- [080](07_networking/080_internal_networks.sh) Networks with no way out
- [081](07_networking/081_reaching_the_host.sh) Reaching your own machine from a container

**Quiz 7:** [13 challenges](07_networking/quiz.sh) ([answers](07_networking/quiz_answers.sh))

### Docker Compose

- [082](08_compose/082_first_compose_file/) A first compose.yaml
- [083](08_compose/083_up_ps_logs_down/) Running services in the background
- [084](08_compose/084_compose_run_and_exec/) One-off commands with run and exec
- [085](08_compose/085_services_talk_by_name/) Services reach each other by name
- [086](08_compose/086_compose_ports/) Publishing ports in Compose
- [087](08_compose/087_compose_environment/) Environment variables in Compose
- [088](08_compose/088_variable_substitution/) Filling in values with ${...}
- [089](08_compose/089_compose_build/) Building images with Compose
- [090](08_compose/090_compose_volumes/) Volumes in Compose
- [091](08_compose/091_depends_on_and_health/) Waiting for a service with depends\_on
- [092](08_compose/092_profiles/) Optional services with profiles
- [093](08_compose/093_override_files/) Layering compose files
- [094](08_compose/094_scaling/) Running several copies of a service
- [095](08_compose/095_compose_networks/) Separate networks in Compose
- [096](08_compose/096_compose_secrets_and_configs/) Secrets and configs
- [097](08_compose/097_compose_config/) Checking a compose file with config

**Quiz 8:** [20 challenges](08_compose/quiz.sh) ([answers](08_compose/quiz_answers.sh))

### Health, signals and limits

- [098](09_runtime/098_healthcheck_in_dockerfile/) Health checks in a Dockerfile
- [099](09_runtime/099_healthcheck_at_run_time.sh) Health checks with docker run
- [100](09_runtime/100_pid1_and_signals.sh) Process 1 and stopping cleanly
- [101](09_runtime/101_init.sh) A small init process with --init
- [102](09_runtime/102_stop_signal_and_timeout.sh) Choosing the stop signal and the timeout
- [103](09_runtime/103_memory_limits.sh) Limiting memory
- [104](09_runtime/104_cpu_limits.sh) Limiting CPU
- [105](09_runtime/105_process_limits.sh) Limiting processes and open files

**Quiz 9:** [12 challenges](09_runtime/quiz.sh) ([answers](09_runtime/quiz_answers.sh))

### Sharing images

- [106](10_registries/106_image_names.sh) The full name of an image
- [107](10_registries/107_local_registry/) Pushing to a registry, and pulling back
- [108](10_registries/108_registry_api/) Asking a registry what it holds
- [109](10_registries/109_pull_by_digest/) Tags move, digests do not

**Quiz 10:** [8 challenges](10_registries/quiz.sh) ([answers](10_registries/quiz_answers.sh))

### Security

- [110](11_security/110_root_by_default.sh) Containers run as root unless told otherwise
- [111](11_security/111_capabilities.sh) Capabilities: taking powers away from root
- [112](11_security/112_read_only_root.sh) A read-only root filesystem
- [113](11_security/113_secrets_in_images/) Secrets do not belong in images
- [114](11_security/114_privileged.sh) --privileged turns off the protection

**Quiz 11:** [9 challenges](11_security/quiz.sh) ([answers](11_security/quiz_answers.sh))

### Troubleshooting

- [115](12_troubleshooting/115_formatting_output.sh) Choosing what docker prints
- [116](12_troubleshooting/116_filtering.sh) Picking things out with filters
- [117](12_troubleshooting/117_docker_diff.sh) What a container changed
- [118](12_troubleshooting/118_docker_events.sh) Watching what Docker does
- [119](12_troubleshooting/119_container_exits_immediately/) When a container stops at once
- [120](12_troubleshooting/120_disk_usage.sh) How much disk Docker uses
- [121](12_troubleshooting/121_labels_and_pruning.sh) Cleaning up safely with labels

**Quiz 12:** [13 challenges](12_troubleshooting/quiz.sh) ([answers](12_troubleshooting/quiz_answers.sh))

### Putting it together

- [122](13_projects/122_python_web_app/) A web app in Python
- [123](13_projects/123_cli_tool/) A command-line tool in a container
- [124](13_projects/124_static_site/) A static site, built and served
- [125](13_projects/125_full_stack/) A whole application with Compose

**Quiz 13:** [4 challenges](13_projects/quiz.sh) ([answers](13_projects/quiz_answers.sh))
