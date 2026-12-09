# debian-build-django
Debian build image for Django projects. Comes with common software preinstalled to speed up CI jobs.

The images are rebuilt daily, and whenever changes are merged into `main`.
They are published to GitHub Container Registry:

```sh
docker pull ghcr.io/painless-software/debian-build-django:bookworm
docker pull ghcr.io/painless-software/debian-build-django:trixie
docker pull ghcr.io/painless-software/debian-build-django:bookworm-slim
docker pull ghcr.io/painless-software/debian-build-django:trixie-slim
```

The `bookworm` and `trixie` tags track the latest builds for Debian 12 and
Debian 13, respectively.

The `-slim` tags are built on Debian's slim base images. They contain the
same software, but leave out documentation, man pages and translated program
messages, which makes them about 100 MB smaller.
