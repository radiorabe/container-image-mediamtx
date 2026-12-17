FROM bluenviron/mediamtx:1.22.1@sha256:6f34ff2cb70de9822abf090b51e9a99cebf90f763b764e2364931df9cc27219a AS upstream
FROM ghcr.io/radiorabe/ubi10-minimal:0.1.8@sha256:6327bfb9b72d5a2cd8284526fce69bb0d09aeef0c95104d6ff128f87e025c202 AS app

COPY --from=upstream /LICENSE /
COPY --from=upstream /mediamtx /
COPY --from=upstream /mediamtx.yml /

USER 1000

ENTRYPOINT [ "/mediamtx" ]
