#!/bin/bash

# openat2 is blocked (ENOSYS) because Yocto's pseudo does not intercept it:
# Ubuntu's patched tar (CVE-2026-5704) uses openat2 and breaks do_package.
SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"

docker run -it --security-opt seccomp="$SCRIPT_DIR/seccomp-pseudo.json" --workdir /home/yoctocker/ -v $1/:/home/yoctocker/ -v /home/$USER/.ssh/:/home/yoctocker/.ssh/ yoctocker:latest
