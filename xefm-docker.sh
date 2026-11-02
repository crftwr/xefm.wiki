#!/bin/sh
# Run XeFM in Docker with the given folders mounted.
# Usage: xefm-docker.sh [--update | --rebuild] [DIR[:PATH] ...]
# DIR is mounted at PATH in the container, or at its own path without one.
# The first DIR opens in the left pane, the second in the right.
# --update installs the latest XeFM in the image before starting.
# --rebuild builds the whole image again, system packages included.
set -e

IMAGE=xefm

# Folders mounted on every run, one HOST:CONTAINER per line. A missing
# HOST folder is created. The container's home folder is /home/xefm.
ALWAYS_MOUNT="
  $HOME/.xefm-docker:/home/xefm/.xefm
  $HOME/.cache/similar-files:/home/xefm/.cache/similar-files
"

build=
case $1 in
  --update)  build="--build-arg XEFM_BUILD=$(date +%s)"; shift ;;
  --rebuild) build="--pull --no-cache"; shift ;;
esac

# Mount each folder at the path given after its colon, or at the same path
# it has on the host. With none given, nothing of the host is mounted and
# XeFM opens in the container's home.
mounts= left= right= panes=
for arg in "$@"; do
  case $arg in
    *:*) dir=${arg%%:*} path=${arg#*:} ;;
    *)   dir=$arg path= ;;
  esac
  dir=$(cd "$dir" && pwd)
  path=${path:-$dir}
  case $path in
    /*) ;;
    *) echo "xefm-docker.sh: $path: the container path must start with /" >&2
       exit 2 ;;
  esac
  mounts="$mounts -v $dir:$path"
  if [ -z "$left" ]; then left=$path
  elif [ -z "$right" ]; then right=$path
  fi
done
[ -n "$left" ] && panes="--left $left --right ${right:-$left}"

# Build the image the first time, or on --update or --rebuild. The build
# prints its progress as it goes; installing ffmpeg and XeFM takes a few
# minutes. --update gives XEFM_BUILD a new value, and Docker then runs again
# only the steps after it: the system packages are reused as they are.
if [ -n "$build" ] || ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  echo "Building the $IMAGE image..." >&2
  # shellcheck disable=SC2086
  docker build $build -t "$IMAGE" - >&2 <<'EOF'
FROM python:3.12-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ffmpeg libchromaprint-tools libarchive-tools \
 && rm -rf /var/lib/apt/lists/* \
 && mkdir -p /home/xefm && chmod 1777 /home/xefm
ARG XEFM_BUILD=
RUN pip install --no-cache-dir xefm numpy
ENV HOME=/home/xefm LANG=C.UTF-8
ENTRYPOINT ["xefm"]
EOF
fi

for m in $ALWAYS_MOUNT; do
  mkdir -p "${m%%:*}"
  mounts="$mounts -v $m"
done

# Runs in the container in place of xefm. A Find Similar Files scan goes on
# after XeFM quits, but the container ends when this script does, and every
# process left in it is killed. So wait for the scans to finish; Ctrl-C
# stops them the way they stop themselves, keeping the groups found so far.
RUN_XEFM='
scans() {
  for p in /proc/[0-9]*; do
    case $(cat "$p/comm" 2>/dev/null) in
      python*) grep -qa similar_files "$p/cmdline" 2>/dev/null && echo "${p#/proc/}" ;;
    esac
  done
}
xefm "$@"; status=$?
if [ -n "$(scans)" ]; then
  echo "Waiting for Find Similar Files to finish. Ctrl-C stops it and keeps what it has found."
  trap "kill -INT \$(scans) 2>/dev/null; echo Stopping..." INT
  while [ -n "$(scans)" ]; do sleep 1; done
fi
exit $status
'

# $mounts and $panes are unquoted on purpose: they split into words.
# shellcheck disable=SC2086
exec docker run -it --rm --detach-keys=ctrl-^ \
  --user "$(id -u):$(id -g)" \
  -e TERM -e COLORTERM -e TERM_PROGRAM -e KITTY_WINDOW_ID \
  -e KONSOLE_VERSION -e TZ \
  $mounts \
  --entrypoint sh "$IMAGE" -c "$RUN_XEFM" xefm $panes
