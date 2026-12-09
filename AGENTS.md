# Agent Context: lean-cz-law (Žurnálka)

<!-- SPECKIT START -->
- **Constitution**: `.specify/memory/constitution.md` (v1.0.0)
- **Active Feature**: `specs/001-interactive-finding-reviews`
- **Active Spec**: `specs/001-interactive-finding-reviews/spec.md`
- **Active Plan**: `specs/001-interactive-finding-reviews/plan.md`
- **Data Model**: `specs/001-interactive-finding-reviews/data-model.md`
- **API Contract**: `specs/001-interactive-finding-reviews/contracts/openapi.yaml`
<!-- SPECKIT END -->

## Stack Summary
- **Formal Kernel**: Lean 4.35.0 (`CzLaw/Kernel/*`, `tools/run_lake.sh`, `tools/audit.sh`)
- **Ingestion/Codegen CLI**: Native Rust (`tools/czlaw/`)
- **Interactive Review API & Static Server**: Native Rust + Axum 0.8 + bundled SQLite (`tools/zurnalka-api/`)
- **Frontend**: Zero-framework vanilla HTML5/CSS/JS (`web/`) rendered into `results/`
- **Production Host**: Single Docker container `zurnalka-czlaw` on `homyak` behind Caddy and Cloudflare Tunnel (`https://zurnalka.cz`)
