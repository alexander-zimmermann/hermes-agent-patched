# syntax=docker/dockerfile:1.29
FROM nousresearch/hermes-agent:v1.0.0@sha256:0e964bd756f03328d591d12e5457259fdc494f014defc800dfe36798f9d392a8

# Hermes runs from its source tree, so the patches go straight into /opt/hermes.
RUN --mount=type=bind,source=.,target=/src \
    bash /src/scripts/apply-patches.sh /src/patches /opt/hermes
