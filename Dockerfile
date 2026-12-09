ARG DEBIAN_RELEASE=bookworm
FROM debian:${DEBIAN_RELEASE}

RUN apt-get update -qq \
 && apt-get install -y -qq --no-install-recommends \
  build-essential \
  ca-certificates \
  gettext \
  git \
  gnupg \
  libatomic1 \
  libpq-dev \
  openssh-client \
  postgresql-client \
  python3-dev \
  python3-venv \
  redis-server \
  redis-tools \
 && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/venv \
 && /opt/venv/bin/pip install --quiet --no-cache-dir \
  'coverage[toml]' \
  prek \
  tox

ENV PATH=/opt/venv/bin:$PATH
