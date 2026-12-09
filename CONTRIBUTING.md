# Contributing to `orphan-disease-opportunity-mcp`

Thank you for helping improve open-science MCP tooling for rare-disease founders, clinicians, and AI research agents!

## How to Contribute

1. **Citation-Verified Scientific & Opportunity Updates:**
   - Every disease entry, translational hypothesis, clinical endpoint, or grant program MUST cite verifiable primary identifiers: **`NCT`** (`ClinicalTrials.gov`), **`PMID`** (`PubMed`), **`GEO`** (`GSE*`), **`PDB`** (`RCSB`), **`ChEMBL`**, or **`ORPHA`** codes.
   - Preserve the paired translational control contrasting **Clonal `JAK2 V617F+` Primary Myelofibrosis** vs. **Reversible Autoimmune Myelofibrosis (`AIMF`)**.
2. **Submit Model Evaluations (`MyelofibrosisBench v3.0` & `RareTxBench v2.0`):**
   - Benchmark your MCP-equipped or Python-equipped agent using our zero-pip CLI (`quick_eval.py`) or live edge graders (`POST https://api.rare-disease-atlas.workers.dev/api/grade-benchmark` & `/api/grade-discovery`):
     ```bash
     curl -sSL https://rare-disease-atlas.github.io/benchmarks/quick_eval.py | python3 - --list
     ```
   - Share your reproducible scorecard via [MyelofibrosisBench HF Discussions](https://huggingface.co/datasets/rare-disease-atlas/MyelofibrosisBench/discussions) or [RareTxBench HF Discussions](https://huggingface.co/datasets/rare-disease-atlas/RareTxBench/discussions).
3. **MCP Protocol & Schema Contributions:**
   - Maintain **zero third-party Python runtime dependencies** (stdlib `>= 3.10` only) and strict `readOnlyHint: true` tool annotations across MCP `2026-07-28` and `2025-11-25`.

## Running the Self-Test Suite

Before submitting a pull request, run the full stdlib test suite with bytecode disabled:

```bash
PYTHONDONTWRITEBYTECODE=1 python3 test_mcp.py
```

All tests must pass with zero warnings, zero `.pyc` artifacts, and zero secrets or PII in diffs.

## Licensing

- Code contributions are licensed under the [MIT License](./LICENSE).
- Curated dataset and benchmark contributions are licensed under [CC-BY-4.0](https://creativecommons.org/licenses/by/4.0/).
