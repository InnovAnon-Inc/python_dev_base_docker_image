FROM python:3.13-slim

RUN apt-get update                             \
&&  apt-get install -y --no-install-recommends \
    binutils                                   \
    gcc                                        \
    g++                                        \
    git                                        \
    libc6-dev                                  \
    llvm                                       \
&&  rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir -U \
    pip                           \
&&  pip install --no-cache-dir -U \
    build                         \
    cython                        \
    setuptools                    \
    wheel

ENV PYTHONPATH="/app"

ENTRYPOINT ["python", "-u", "-m"]

