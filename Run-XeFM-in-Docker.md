The terminal app runs in a Docker container like in any terminal. This recipe
builds an image with XeFM and the programs some of its features call
(ffmpeg and `fpcalc` for **Find Similar Files** on videos and audio,
libarchive for `.7z`, `.rar` and `.iso`), then starts XeFM in it with the
folders you name mounted. Use it to try XeFM without installing Python, or to
keep those tools off the host.

Only the folders you mount are visible inside the container; the rest of the
host's files are not.

## One line

Paste this into bash or zsh, with your own folders in place of `~/Videos` and
`~/Music`:

```sh
docker build -t xefm - <<< $'FROM python:3.12-slim\nRUN apt-get update && apt-get install -y --no-install-recommends ffmpeg libchromaprint-tools libarchive-tools && rm -rf /var/lib/apt/lists/* && pip install --no-cache-dir xefm\nENTRYPOINT ["xefm"]' && docker run -it --rm --detach-keys=ctrl-^ -e TERM -e COLORTERM -e TERM_PROGRAM -e KITTY_WINDOW_ID -v xefm-config:/root/.xefm -v ~/Videos:/data/Videos -v ~/Music:/data/Music xefm --left /data/Videos --right /data/Music
```

- `docker build … - <<<` reads the Dockerfile from the command line, so there
  is no file to create. The first run takes a minute or two; after that the
  build is cached and finishes at once.
- Each `-v host:container` mounts one folder. Add as many as you need, and
  point `--left` and `--right` at the ones the panes should open.
- `xefm-config` is a Docker volume that keeps XeFM's settings (`~/.xefm` in
  the container) from one run to the next.
- `--detach-keys=ctrl-^` gives **Ctrl-P** back to XeFM. Docker otherwise
  holds it as the first half of its own detach key, and XeFM binds it to
  copying paths.

The container runs as root, so on a Linux host anything XeFM creates in a
mounted folder is owned by root. The script below runs as your own user.

## As a script

Save this as `xefm-docker`, make it executable (`chmod +x xefm-docker`), and
run it with the folders to open:

```sh
xefm-docker ~/Videos ~/Music ~/Downloads
```

```sh
#!/bin/sh
# Run XeFM in Docker with the given folders mounted.
# Usage: xefm-docker [--update] [DIR ...]
# The first DIR opens in the left pane, the second in the right.
# --update rebuilds the image with the latest XeFM before starting.
set -e

IMAGE=xefm
CONFIG="$HOME/.xefm-docker"     # XeFM's settings, kept on the host

build=
if [ "$1" = --update ]; then
  build="--pull --no-cache"
  shift
fi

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

mkdir -p "$CONFIG"

# Mount each folder at the same path it has on the host. With none given,
# nothing of the host is mounted and XeFM opens in the container's home.
mounts= left= right= panes=
for dir in "$@"; do
  dir=$(cd "$dir" && pwd)
  mounts="$mounts -v $dir:$dir"
  if [ -z "$left" ]; then left=$dir
  elif [ -z "$right" ]; then right=$dir
  fi
done
[ -n "$left" ] && panes="--left $left --right ${right:-$left}"

# $mounts and $panes are unquoted on purpose: they split into words.
# shellcheck disable=SC2086
exec docker run -it --rm --detach-keys=ctrl-^ \
  --user "$(id -u):$(id -g)" \
  -e TERM -e COLORTERM -e TERM_PROGRAM -e KITTY_WINDOW_ID \
  -e KONSOLE_VERSION -e TZ \
  -v "$CONFIG:/home/xefm/.xefm" \
  $mounts \
  "$IMAGE" $panes
```

What it does differently from the one-liner:

- Each folder is mounted at the **same path** it has on the host, so the paths
  XeFM shows and copies are ones you can paste into a host terminal.
- It builds the image only when there is none, and shows the build's progress
  while it does; later runs start XeFM straight away.
- Only the folders you name are mounted. With no arguments nothing of the
  host is, which is safe for a first look; run `xefm-docker .` to work on the
  current folder.
- XeFM runs as your user and group, so new files in the mounted folders are
  yours, not root's.
- Settings live in `~/.xefm-docker` on the host, where you can edit
  `config.py` with your own editor. It is kept apart from `~/.xefm`, which
  a desktop or terminal XeFM on the host uses with its own platform's
  settings.

A folder whose path contains a space cannot be mounted by this script; mount
it through a symlink or a path without one.

Run it as yourself, not with `sudo`. Under `sudo` XeFM runs as root, its new
files in the mounted folders are root's, and the settings go to root's home
folder. If `docker` itself needs `sudo` on Linux, add yourself to the `docker`
group instead (`sudo usermod -aG docker $USER`, then log in again).

## Updating XeFM

The image keeps the XeFM it was built with. To get the latest release, run the
script with `--update`:

```sh
xefm-docker --update ~/Videos ~/Music
```

For the one-liner, add `--pull --no-cache` after `docker build`, once.

## Notes

- Keys and mouse work as in any terminal, since the terminal you run Docker in
  is the one XeFM draws in.
- Pictures in the image viewer need a terminal that draws them (kitty,
  iTerm2, WezTerm, Konsole, or one with sixel). XeFM tells which one it is
  from `TERM_PROGRAM` and similar variables, which is why the commands pass
  them into the container.
- **Copy Paths** and the viewers' copy reach the host's clipboard through the
  terminal (the OSC 52 escape, which most terminals support).
- Only programs in the image can be run from XeFM. Add the ones you want to
  the `apt-get install` line.
- Times are shown in UTC unless `TZ` is set (for example
  `TZ=Asia/Tokyo xefm-docker …`).

## See also

- [Find Similar Files](https://crftwr.github.io/xefm/doc/FIND_SIMILAR_FILES_FEATURE.html):
  what ffmpeg and `fpcalc` are used for.
- [User Guide](https://crftwr.github.io/xefm/doc/XEFM_USER_GUIDE.html):
  installing the terminal app without Docker.
