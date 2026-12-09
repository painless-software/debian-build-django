# debian-build-django
Debian build image for Django projects. Comes with common software preinstalled to speed up CI jobs.

The images are rebuilt daily, and whenever changes are merged into `main`.
They are published to GitHub Container Registry:

```sh
docker pull ghcr.io/painless-software/debian-build-django:bookworm
docker pull ghcr.io/painless-software/debian-build-django:trixie
```

The `bookworm` and `trixie` tags track the latest builds for Debian 12 and
Debian 13, respectively.
