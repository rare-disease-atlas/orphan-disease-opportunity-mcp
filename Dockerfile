FROM python:3.12-slim

LABEL io.modelcontextprotocol.server.name="io.github.rare-disease-atlas/orphan-disease-opportunity-mcp" \
      org.opencontainers.image.title="Orphan Disease Opportunity Atlas MCP Server" \
      org.opencontainers.image.version="1.6.0" \
      org.opencontainers.image.description="Zero-dependency, read-only MCP (2026-07-28) server anchored on Paired Flagships Clonal JAK2 V617F+ & Reversible Autoimmune Myelofibrosis + live 7,000-orphan-disease diligence." \
      org.opencontainers.image.url="https://rare-disease-atlas.github.io" \
      org.opencontainers.image.documentation="https://rare-disease-atlas.github.io/llms.txt" \
      org.opencontainers.image.source="https://github.com/rare-disease-atlas/orphan-disease-opportunity-mcp" \
      org.opencontainers.image.licenses="MIT"

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONIOENCODING=utf-8

WORKDIR /app

# Create dedicated non-root user for hardened sandbox execution (Glama / Smithery / OCI)
RUN groupadd --gid 10001 mcpuser \
    && useradd --uid 10001 --gid 10001 --create-home --shell /usr/sbin/nologin mcpuser

COPY pyproject.toml MANIFEST.in LICENSE README.md openapi.yaml server.json ./
COPY orphan_disease_mcp ./orphan_disease_mcp
COPY data ./data

RUN pip install --no-cache-dir . \
    && chown -R mcpuser:mcpuser /app

USER mcpuser

# Default entrypoint runs standard MCP JSON-RPC 2.0 over stdio;
# pass `--transport http --host 0.0.0.0 --port 8080` for Streamable HTTP mode.
ENTRYPOINT ["orphan-disease-opportunity-mcp"]
