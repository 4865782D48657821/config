# Slim base pinned to the image tested on this machine.
FROM ghcr.io/open-webui/open-webui@sha256:4e9458e5322f4730de6abdcb33512d97b63c89bc0dfc62ffd45656c83fca9db6
RUN python -m pip install --no-cache-dir --only-binary=:all: --no-deps numpy==2.3.5 \
    && python -c "import numpy; assert numpy.__version__ == '2.3.5'"
