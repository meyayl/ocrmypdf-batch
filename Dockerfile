ARG IMAGE_VERSION="17.13.0-3"
ARG IMAGE_CREATED="2026-11-08"
FROM ubuntu:24.04@sha256:541f4bc68ba6724c7bbf055e3f8e9fd1be134f690a5521a22e7904249ed82f09 AS base

ARG DEBIAN_FRONTEND=noninteractive
ARG IMAGE_VERSION
ARG IMAGE_CREATED
# renovate: datasource=pypi depName=ocrmypdf
ARG OCRMYPDF_VERSION="17.15.1"

# renovate: datasource=repology depName=ubuntu_24_04/python3-defaults versioning=deb
ARG PYTHON3_VERSION="3.12.3-0ubuntu2.1"
# renovate: datasource=repology depName=ubuntu_24_04/ghostscript versioning=deb
ARG GHOSTSCRIPT_VERSION="10.02.1~dfsg1-0ubuntu7.10"
# renovate: datasource=repology depName=ubuntu_24_04/tesseract-ocr versioning=deb
ARG TESSERACT_OCR_VERSION="5.3.4-1build5"
# renovate: datasource=repology depName=ubuntu_24_04/tesseract-lang versioning=deb
ARG TESSERACT_LANG_VERSION="1:4.1.0-2"
# renovate: datasource=repology depName=ubuntu_24_04/inotify-tools versioning=deb
ARG INOTIFY_TOOLS_VERSION="3.22.6.0-4"
# renovate: datasource=repology depName=ubuntu_24_04/icc-profiles-free versioning=deb
ARG ICC_PROFILES_FREE_VERSION="2.0.1+dfsg-1.1"
# renovate: datasource=repology depName=ubuntu_24_04/libxml2 versioning=deb
ARG LIBXML2_VERSION="2.9.14+dfsg-1.3ubuntu3.10"
# renovate: datasource=repology depName=ubuntu_24_04/leptonlib versioning=deb
ARG LIBLEPT5_VERSION="1.82.0-3build4"
# renovate: datasource=repology depName=ubuntu_24_04/libsm versioning=deb
ARG LIBSM6_VERSION="2:1.2.3-1build3"
# renovate: datasource=repology depName=ubuntu_24_04/libxext versioning=deb
ARG LIBXEXT6_VERSION="2:1.3.4-1build2"
# renovate: datasource=repology depName=ubuntu_24_04/libxrender versioning=deb
ARG LIBXRENDER_DEV_VERSION="1:0.9.10-1.1ubuntu0.1"
# renovate: datasource=repology depName=ubuntu_24_04/zlib versioning=deb
ARG ZLIB1G_VERSION="1:1.3.dfsg-3.1ubuntu2.3"
# renovate: datasource=repology depName=ubuntu_24_04/qpdf versioning=deb
ARG QPDF_VERSION="11.9.0-1.1ubuntu0.1"
# renovate: datasource=repology depName=ubuntu_24_04/unpaper versioning=deb
ARG UNPAPER_VERSION="7.0.0-3build1"
# renovate: datasource=repology depName=ubuntu_24_04/jbig2enc versioning=deb
ARG JBIG2_VERSION="0.29-2.1build1"
# renovate: datasource=repology depName=ubuntu_24_04/pngquant versioning=deb
ARG PNGQUANT_VERSION="2.18.0-1build2"
# renovate: datasource=repology depName=ubuntu_24_04/apt versioning=deb
ARG APT_VERSION="2.8.4ubuntu0.1"
# renovate: datasource=repology depName=ubuntu_24_04/pcre2 versioning=deb
ARG LIBPCRE2_VERSION="10.42-4ubuntu2.2"
# renovate: datasource=repology depName=ubuntu_24_04/brotli versioning=deb
ARG LIBBROTLI1_VERSION="1.1.0-2ubuntu0.1"
# renovate: datasource=repology depName=ubuntu_24_04/glibc versioning=deb
ARG GLIBC_VERSION="2.39-0ubuntu8.13"
# renovate: datasource=repology depName=ubuntu_24_04/tar versioning=deb
ARG TAR_VERSION="1.35+dfsg-3ubuntu0.5"
# renovate: datasource=repology depName=ubuntu_24_04/util-linux versioning=deb
ARG UTIL_LINUX_VERSION="2.39.3-9ubuntu6.7"
# renovate: datasource=repology depName=ubuntu_24_04/libzstd versioning=deb
ARG LIBZSTD1_VERSION="1.5.5+dfsg2-2ubuntu0.1"

RUN apt-get update \
    && apt-get install --yes --no-install-recommends \
        python3=${PYTHON3_VERSION} \
        python3-venv=${PYTHON3_VERSION} \
        ghostscript=${GHOSTSCRIPT_VERSION} \
        tesseract-ocr=${TESSERACT_OCR_VERSION} \
        tesseract-ocr-deu=${TESSERACT_LANG_VERSION} \
        tesseract-ocr-eng=${TESSERACT_LANG_VERSION} \
        tesseract-ocr-fra=${TESSERACT_LANG_VERSION} \
        tesseract-ocr-por=${TESSERACT_LANG_VERSION} \
        tesseract-ocr-spa=${TESSERACT_LANG_VERSION} \
        inotify-tools=${INOTIFY_TOOLS_VERSION} \
        icc-profiles-free=${ICC_PROFILES_FREE_VERSION} \
        libxml2=${LIBXML2_VERSION} \
        liblept5=${LIBLEPT5_VERSION} \
        libsm6=${LIBSM6_VERSION} libxext6=${LIBXEXT6_VERSION} libxrender-dev=${LIBXRENDER_DEV_VERSION} \
        zlib1g=${ZLIB1G_VERSION} \
        qpdf=${QPDF_VERSION} \
        unpaper=${UNPAPER_VERSION} \
        jbig2=${JBIG2_VERSION} \
        pngquant=${PNGQUANT_VERSION} \
        apt=${APT_VERSION} libapt-pkg6.0t64=${APT_VERSION} \
        libpcre2-8-0=${LIBPCRE2_VERSION} \
        libbrotli1=${LIBBROTLI1_VERSION} \
        libc6=${GLIBC_VERSION} libc-bin=${GLIBC_VERSION} \
        tar=${TAR_VERSION} \
        util-linux=${UTIL_LINUX_VERSION} mount=${UTIL_LINUX_VERSION} bsdutils=1:${UTIL_LINUX_VERSION} \
        libuuid1=${UTIL_LINUX_VERSION} libblkid1=${UTIL_LINUX_VERSION} libmount1=${UTIL_LINUX_VERSION} libsmartcols1=${UTIL_LINUX_VERSION} \
        libzstd1=${LIBZSTD1_VERSION} \
    && rm -rf /var/lib/apt/lists/* /tmp/*

RUN python3 -m venv /app \
    && /app/bin/python3 -m pip install --upgrade pip "setuptools>=84.1.0" \
    && /app/bin/pip install "ocrmypdf==${OCRMYPDF_VERSION}" \
    && rm -rf /tmp/* \
    && chmod -R a+rX /app

RUN groupadd --gid 1001 ocrmypdf \
    && useradd --uid 1001 --gid 1001 --no-create-home --shell /usr/sbin/nologin ocrmypdf \
    && mkdir -p /in /out /processed \
    && chown 1001:1001 /in /out /processed

VOLUME ["/in", "/out", "/processed"]

COPY /root/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

USER 1001:1001
ENTRYPOINT ["/entrypoint.sh"]

# Confirms the watch loop (inotifywait) is still alive; checked via /proc
# directly since procps isn't installed and pulling it in just for pgrep/ps
# isn't worth the extra package. Matches /proc/*/comm (executable name only)
# rather than cmdline, which would also match this check's own sh/grep args.
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["/bin/sh", "-c", "grep -qx inotifywait /proc/[0-9]*/comm 2>/dev/null || exit 1"]

ENV IN_FOLDER="/in"  \
    OUT_FOLDER="/out" \
    PROCESSED_FOLDER="/processed" \
    OCRMYPDF_OPTIONS="-l deu+eng"

LABEL org.opencontainers.image.title="meyay/ocrmypdf-batch"
LABEL org.opencontainers.image.description="A Docker image that wraps OCRmyPDF (with jbig2 and unpaper) for unattended batch OCR of scanned PDFs"
LABEL org.opencontainers.image.version="${IMAGE_VERSION}"
LABEL org.opencontainers.image.created="${IMAGE_CREATED}"
LABEL org.opencontainers.image.licenses="LGPL-2.1"
LABEL org.opencontainers.image.documentation="https://github.com/meyayl/ocrmypdf-batch"
LABEL org.opencontainers.image.source="https://github.com/meyayl/ocrmypdf-batch"
LABEL org.opencontainers.image.url="https://github.com/meyayl/ocrmypdf-batch"
