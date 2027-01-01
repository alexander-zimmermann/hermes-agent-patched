# syntax=docker/dockerfile:1.29
FROM nousresearch/hermes-agent:v1.1.3@sha256:321d1f195d57d4662b7a3677216017ee38ca0fd461e5a01ac2ccb5cac0545527

# Hermes runs from its source tree, so the patches go straight into /opt/hermes.
RUN --mount=type=bind,source=.,target=/src \
    bash /src/scripts/apply-patches.sh /src/patches /opt/hermes
