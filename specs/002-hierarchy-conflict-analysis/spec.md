# Feature Specification: Constitutional, EU Law & International Treaty Conflict Analysis

**Feature Branch**: `002-hierarchy-conflict-analysis`

**Created**: 2026-12-09

**Status**: Approved

**Input**: User description: "now lets add analysis if any laws contradicts constitution, EU laws or international agreements"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Constitutional Conflict & Constitutional Court Ruling Audit (Priority: P1)

A reader inspecting Czech statutes on `zurnalka.cz` can see every active statutory provision that (a) carries an official Constitutional Court (`Ústavní soud`) ruling or derogation flag in e-Sbírka (`heldUnconstitutional` / derogated), or (b) raises a concrete normative tension with the Czech Constitution (`1/1993 Sb.`) or the Charter of Fundamental Rights and Freedoms (`2/1993 Sb.`), with side-by-side quotes of the statutory provision and the superior constitutional article.

**Independent Test**: Run the analysis on the real Czech starter corpus and verify that provisions with Constitutional Court flags and constitutional tension findings appear with exact Czech quotes, `e-sbirka.cz` links, and clear `proved`/`mechanical` vs `reading` badges.

### User Story 2 - EU Law Supremacy & Superseded EU Directive/Regulation Audit (Priority: P1)

A reader can identify Czech statutory provisions that still reference repealed or superseded EU directives/regulations (such as Directive `95/46/ES` replaced by GDPR `2016/679`, Directive `95/46/EC`, `2004/18/ES`, `2004/17/ES`, `2002/21/ES`, `77/388/EHS`, `2006/48/ES`, `2006/49/ES`, `98/34/ES`, etc.) via e-Sbírka `PREDPEU` links and text citations, as well as structured EU-law normative conflict findings citing the exact EU regulation/directive and EUR-Lex URL.

**Independent Test**: Run `czlaw check` on the starter corpus and verify real Czech provisions citing repealed EU acts are flagged with both the Czech statutory quote and the superseding EU act citation.

### User Story 3 - International Treaty Precedence Audit (Art. 10 Ústavy ČR) (Priority: P2)

A reader can see Czech statutory provisions that reference repealed/superseded international agreements (`Sb. m. s.` / `MEZINAKT` from the 2,409-treaty e-Sbírka catalog) or exhibit documented normative tension with binding Article 10 human-rights treaties (such as the European Convention on Human Rights `209/1992 Sb.`, ICCPR `120/1976 Sb.`, and UN CRC `104/1991 Sb.`).

**Independent Test**: Verify the manifest captures `MEZINAKT` / `Sb. m. s.` treaties and flags citations to superseded treaties plus Art. 10 treaty conflict readings.

### User Story 4 - Dedicated Hierarchy Explorer & Accurate Corpus KPIs on `zurnalka.cz` (Priority: P1)

Visitors on `zurnalka.cz` see a dedicated **Ústavní, EU a mezinárodní kolize** (Norm Hierarchy Conflicts) overview section and filter (`Ústava / LZPS`, `Právo EU`, `Mezinárodní smlouvy`, `Nálezy ÚS`) with side-by-side Czech statute vs superior norm provenance, and see accurate non-zero KPIs for modeled provisions (`8,018+`) and Lean-verified cross-references (`9,131+`).

**Independent Test**: Render `results/index.html` and verify non-zero KPIs (`Modelovaná ustanovení`, `Lean-ověřené odkazy`) and a populated hierarchy conflicts section/filter on `https://zurnalka.cz`.

## Requirements *(mandatory)*

- **FR-001**: System MUST capture e-Sbírka Constitutional Court metadata (`maNalezyUS`, `maDerogace`, `maKonsolidacniKonflikty`) and `PREDPEU` / `MEZINAKT` links during ingestion.
- **FR-002**: System MUST detect and record deterministic hierarchy faults (`heldUnconstitutional` for Constitutional Court derogations/rulings, `refToInactive` / `outdated` for citations to repealed EU directives/regulations and repealed international treaties).
- **FR-003**: System MUST provide structured normative hierarchy-conflict analysis comparing Czech statutory text against Ústava ČR (`1/1993 Sb.`), Listina (`2/1993 Sb.`), directly applicable EU law (GDPR, EU Charter, TFEU, core directives), and Art. 10 international treaties (ECHR `209/1992 Sb.`, ICCPR `120/1976 Sb.`, UN CRC `104/1991 Sb.`), strictly classified as `basis = reading` with side-by-side citations (`target_citation`, `target_id`) and transparent `screen_note` framing.
- **FR-004**: System MUST preserve strict epistemic separation (Constitution Principles I & III): deterministic e-Sbírka / Lean kernel checks (`proved` / `mechanical`) MUST NEVER be conflated with legal-interpretation conflict readings (`reading`).
- **FR-005**: `results/summary.json` and `web/render_site.mjs` MUST accurately report modeled provisions count and Lean-verified cross-reference count (fixing the `0` display).
- **FR-006**: `zurnalka.cz` MUST provide a dedicated Norm Hierarchy section and filter chips (`constitutional`, `eu_law`, `international_treaty`) while preserving all interactive PR-review comments and verdicts on hierarchy findings.

## Success Criteria *(mandatory)*

- **SC-001**: 100% of hierarchy findings include exact quoted Czech statutory text, a valid `e-sbirka.cz` URL, and the exact superior norm citation (Constitutional article, EU CELEX/regulation, or `Sb. m. s.` treaty).
- **SC-002**: Lean 4.35.0 kernel build (`./tools/run_lake.sh && ./tools/audit.sh`) remains 100% green with zero `sorry`, zero `native_decide`, and zero custom axioms after adding hierarchy findings.
- **SC-003**: `zurnalka.cz` displays accurate non-zero KPI counts for modeled provisions and Lean-verified references, plus filterable hierarchy conflict cards live over HTTPS.
