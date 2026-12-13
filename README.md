# dv7-to-dv81

Convert a Dolby Vision profile 7 **MEL** MKV to profile 8.1 without re-encoding.

## Files

- `dv7-check`: checks the first 1000 frames for profile 7 MEL
- `dv7-to-dv81`: runs the check, then converts
- `Dockerfile`: image with both scripts, ffmpeg, mkvmerge and dovi_tool
- `dv7-docker`: host launcher for the image

## Requirements

Docker only (your user must be allowed to run `docker`).

## Install

```sh
docker build -t dv7-to-dv81 .
sudo install -m 755 dv7-docker /usr/local/bin/
sudo ln -sf dv7-docker /usr/local/bin/dv7-check
sudo ln -sf dv7-docker /usr/local/bin/dv7-to-dv81
```

Run the build again after editing a script.

## Usage

```sh
cd /path/to/movie/folder
dv7-to-dv81 Movie.mkv
```

This writes `Movie.P8.1.mkv` and keeps the original. Keep free space of about
twice the movie's size. Pass files from the current folder or below.

FEL files are refused. Check playback and audio sync before deleting the original.
