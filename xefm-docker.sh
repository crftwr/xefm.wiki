#!/bin/sh
# Run XeFM in Docker with the given folders mounted.
# Usage: xefm-docker.sh [--update] [DIR[:PATH] ...]
# DIR is mounted at PATH in the container, or at its own path without one.
# The first DIR opens in the left pane, the second in the right.
# --update rebuilds the image with the latest XeFM before starting.
set -e

IMAGE=xefm

# Folders mounted on every run, one HOST:CONTAINER per line. A missing
# HOST folder is created. The container's home folder is /home/xefm.
ALWAYS_MOUNT="
  $HOME/.xefm-docker:/home/xefm/.xefm
  $HOME/.cache/similar-files:/home/xefm/.cache/similar-files
"

build=
if [ "$1" = --update ]; then
  build="--pull --no-cache"
  shift
fi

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

# Build the image the first time, or on --update. The build prints its
# progress as it goes; installing ffmpeg and XeFM takes a few minutes.
if [ -n "$build" ] || ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  echo "Building the $IMAGE image..." >&2
  # shellcheck disable=SC2086
  docker build $build -t "$IMAGE" - >&2 <<'EOF'
FROM python:3.12-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ffmpeg libchromaprint-tools libarchive-tools \
 && rm -rf /var/lib/apt/lists/* \
 && pip install --no-cache-dir xefm \
 && mkdir -p /home/xefm && chmod 1777 /home/xefm
ENV HOME=/home/xefm LANG=C.UTF-8
ENTRYPOINT ["xefm"]
EOF
fi

for m in $ALWAYS_MOUNT; do
  mkdir -p "${m%%:*}"
  mounts="$mounts -v $m"
done

# $mounts and $panes are unquoted on purpose: they split into words.
# shellcheck disable=SC2086
exec docker run -it --rm --detach-keys=ctrl-^ \
  --user "$(id -u):$(id -g)" \
  -e TERM -e COLORTERM -e TERM_PROGRAM -e KITTY_WINDOW_ID \
  -e KONSOLE_VERSION -e TZ \
  $mounts \
  "$IMAGE" $panes
