ARG OP_NODE_VERSION=v1.21.0
FROM us-docker.pkg.dev/oplabs-tools-artifacts/images/op-node:${OP_NODE_VERSION} as upstream

FROM debian:bookworm-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends jq curl ca-certificates \
 && rm -rf /var/lib/apt/lists/*
COPY --from=upstream /usr/local/bin/op-node /usr/local/bin/op-node
COPY --chmod=755 op-node-entrypoint /opt/conduit/bin/op-node-entrypoint
ENTRYPOINT ["/opt/conduit/bin/op-node-entrypoint"]