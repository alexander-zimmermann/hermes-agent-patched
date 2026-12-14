# syntax=docker/dockerfile:1.29
FROM nousresearch/hermes-agent:v1.0.4@sha256:d4d5a7ccb8970eb225a094b96e310c3ab72f7ce271d79e9c54e91b5e7bf2bd7b

# Hermes runs from its source tree, so the patches go straight into /opt/hermes.
RUN --mount=type=bind,source=.,target=/src \
    bash /src/scripts/apply-patches.sh /src/patches /opt/hermes
