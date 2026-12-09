# Security Policy

## Supported Versions

| Version | Supported |
| :--- | :---: |
| `1.6.x` (Remote Streamable HTTP + Local `stdio` + `.mcpb`) | Yes |
| `< 1.6.0` | Upgrade to `>= 1.6.0` |

## Architecture & Security Posture

- **Zero Third-Party Runtime Dependencies:** The Python `stdio` / HTTP package uses 100% Python `>= 3.10` standard library modules (`json`, `urllib.request`, `http.server`, `argparse`), eliminating transitive PyPI supply-chain risk.
- **100% Read-Only Scientific Corpus (`readOnlyHint: true`):** All 6 canonical MCP tools (`search_founder_opportunities`, `get_disease_case_study`, `list_non_dilutive_grants`, `get_validation_communities`, `get_90_day_validation_plan`, `search_any_orphan_indication`) are strictly read-only (`readOnlyHint: true`, `destructiveHint: false`, `idempotentHint: true`) and perform zero filesystem writes or destructive mutations.
- **Zero-PII / Zero-PHI Posture:** No user authentication, session cookies, patient health information (PHI), or personal identifiers (PII) are requested or stored.
- **Cryptographic Supply-Chain Provenance:** Release bundles (`.mcpb`) carry GitHub Artifact Attestations (Sigstore SLSA build provenance), verifiable via `gh attestation verify`.
- **Transport Security:** The hosted Streamable HTTP endpoint (`https://api.rare-disease-atlas.workers.dev/mcp`) enforces TLS 1.3, `308` HTTPS redirection on plaintext HTTP, and `Strict-Transport-Security` (`HSTS` preload).

## Reporting a Vulnerability

Please **do not** report exploitable security vulnerabilities in public GitHub issues.

Instead, report vulnerabilities privately via **GitHub Private Vulnerability Reporting**:
- <https://github.com/rare-disease-atlas/orphan-disease-opportunity-mcp/security/advisories/new>

Please exclude all personal health information (PHI) and personal identifiers (PII) from reports. Validated security reports are triaged within 72 hours.
