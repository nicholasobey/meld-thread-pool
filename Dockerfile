# syntax=docker/dockerfile:1

FROM php:8.5-zts-bookworm

# Add Composer to the development image.
COPY --from=composer/composer:2-bin /composer /usr/bin/composer

# Install parallel using PIE. The PIE executable is mounted only for this
# build step and is not included in the resulting development image.
RUN --mount=type=bind,from=ghcr.io/php/pie:1.6.4-bin,source=/pie,target=/usr/local/bin/pie \
    set -e; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        automake \
        libtool \
        unzip; \
    pie install --no-cache "pecl/parallel:1.2.16"; \
    apt-get purge -y --auto-remove \
        automake \
        libtool; \
    rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

CMD ["sleep", "infinity"]
