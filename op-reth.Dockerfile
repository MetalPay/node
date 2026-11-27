ARG OP_RETH_VERSION=v2.10.0
FROM us-docker.pkg.dev/oplabs-tools-artifacts/images/op-reth:${OP_RETH_VERSION}

COPY --chmod=755 op-reth-entrypoint /opt/conduit/bin/op-reth-entrypoint
ENTRYPOINT ["/opt/conduit/bin/op-reth-entrypoint"]