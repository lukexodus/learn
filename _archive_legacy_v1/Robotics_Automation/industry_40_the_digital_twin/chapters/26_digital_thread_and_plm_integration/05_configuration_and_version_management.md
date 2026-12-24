## Configuration and Version Management


### Overview

Configuration and Version Management is the discipline of controlling, tracking, and governing changes to engineering artifacts — CAD models, requirements, software, BOMs, and simulation data — so that the exact state of a product at any point in time or for any specific instance can be unambiguously reconstructed. It is the enforcement mechanism that makes the Digital Thread's baseline anchors and PLM's effectivity concepts operationally real, rather than aspirational.

### Core Distinction: Version Control vs. Configuration Management

| Aspect | Version Control | Configuration Management |
| --- | --- | --- |
| Scope | Tracks changes to a single artifact over time | Tracks a coherent, valid combination of many artifacts at a point in time |
| Primary Question | "What changed in this file?" | "What complete set of artifacts constitutes Product X, Build Y?" |
| Granularity | File/object revision | System-level baseline |
| Example | CAD model revision B → C | "Vehicle Configuration: Model 2027, Trim L2, Region EU" |

### Core Concepts

1. **Revision** — A discrete, sequential change to a single artifact (e.g., Part-100 Rev A → Rev B), typically tied to an Engineering Change Order.
2. **Baseline** — A formally frozen, named snapshot of a defined set of artifacts and their specific revisions, serving as a stable reference point (e.g., "Design Baseline 2.0").
3. **Effectivity** — The condition under which a specific revision or configuration applies: date effectivity (valid from a certain date), serial-number effectivity (valid for units N and above), or lot effectivity.
4. **Variant/Option Management** — Managing multiple valid configurations of the same base product (e.g., left-hand-drive vs. right-hand-drive) without duplicating the entire product structure.
5. **Configuration Item (CI)** — Any artifact placed under formal configuration control (a part, a document, a software module, a requirement).

### Baseline and Effectivity Model

```mermaid
flowchart TD
    A[Part-100 Rev A] -->|ECO-501| B[Part-100 Rev B]
    B -->|ECO-512| C[Part-100 Rev C]
    D[Baseline: Design-2.0<br/>Frozen 2026-03-01] -.References.-> B
    E[Baseline: Design-3.0<br/>Frozen 2026-08-15] -.References.-> C
    F[Serial Units 1-500] -.Built to.-> D
    G[Serial Units 501+] -.Built to.-> E
```

### Key Points

- **A baseline is immutable once frozen**: Once "Design Baseline 2.0" is established, its referenced revisions do not change — a new requirement always produces a new baseline (e.g., "Design Baseline 3.0") rather than mutating the frozen one, preserving the ability to reconstruct exactly what any historical unit was built against.
- **Effectivity resolves the "as-designed vs. as-built" divergence problem**: Without effectivity rules, there is no way to determine which design revision a specific field unit (e.g., Serial Number 347) was actually manufactured against, which breaks backward traceability for warranty and root-cause investigations.
- **Configuration control applies beyond CAD**: Requirements (from MBSE models), software builds, test procedures, and even simulation models are all valid Configuration Items — version management is not exclusive to mechanical design.
- **Variant management avoids combinatorial explosion**: Rather than storing a fully separate product structure per option combination, mature PLM systems model variability using option/feature rules (e.g., "IF region=EU THEN use Part-220-EU") layered on a shared generic structure — commonly called a 150% BOM or generic BOM.
- **Branching and merging concepts from software version control (Git) have direct analogs in hardware PLM**: parallel design branches for exploring alternatives, followed by a formal merge/release decision, mirror software branching workflows but typically require additional engineering review since physical design changes cannot be trivially "merged" like text diffs.

### Example: Effectivity Resolution Logic (Python)

A simplified query resolving which part revision applies to a given serial number based on defined effectivity ranges.

```python
effectivity_rules = [
    {"part": "PART-100", "revision": "A", "serial_start": 1,   "serial_end": 250},
    {"part": "PART-100", "revision": "B", "serial_start": 251, "serial_end": 500},
    {"part": "PART-100", "revision": "C", "serial_start": 501, "serial_end": None},  # open-ended
]

def resolve_effective_revision(part, serial_number, rules):
    for rule in rules:
        if rule["part"] != part:
            continue
        start = rule["serial_start"]
        end = rule["serial_end"]
        if serial_number >= start and (end is None or serial_number <= end):
            return rule["revision"]
    return None

# Which revision was PART-100 for Serial Number 347?
revision = resolve_effective_revision("PART-100", 347, effectivity_rules)
```

**Output**: `'B'` — Serial Number 347 falls within the 251–500 effectivity range, so any field investigation or twin initialization for this unit must reference Revision B of PART-100, not the current Revision C, to accurately reflect the as-built configuration.

### Example: 150% BOM Concept (Simplified Structure)

```json
{
  "generic_assembly": "Vehicle-X",
  "options": [
    {
      "option_group": "steering_side",
      "condition": "region == 'EU'",
      "part": "PART-220-LHD"
    },
    {
      "option_group": "steering_side",
      "condition": "region == 'UK'",
      "part": "PART-220-RHD"
    },
    {
      "option_group": "engine",
      "condition": "trim == 'sport'",
      "part": "ENGINE-V6-TURBO"
    },
    {
      "option_group": "engine",
      "condition": "trim == 'base'",
      "part": "ENGINE-I4"
    }
  ]
}
```

**Output**: A single generic structure encodes all valid combinations; resolving `region=EU, trim=sport` deterministically selects `PART-220-LHD` and `ENGINE-V6-TURBO` without maintaining a fully duplicated BOM per configuration combination.

### Illustration: Configuration Management Scope (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.box { fill: #1e293b; stroke: #34d399; stroke-width: 2; rx: 8; }
.baseline { fill: #1e293b; stroke: #fbbf24; stroke-width: 3; stroke-dasharray: 5 3; rx: 8; }
.label { fill: #f1f5f9; font-family: monospace; font-size: 12px; }
.arrow { stroke: #94a3b8; stroke-width: 2; fill: none; }
.title { fill: #f8fafc; font-family: monospace; font-size: 14px; font-weight: bold; }
\</style\>
<text x="180" y="24" class="title">Configuration Management Scope (svg_diagram)</text>
<rect x="30" y="60" width="140" height="50" class="box" />
<text x="45" y="90" class="label">CAD Revision</text>
<rect x="30" y="140" width="140" height="50" class="box" />
<text x="45" y="170" class="label">Requirement Rev</text>
<rect x="280" y="100" width="180" height="60" class="baseline" />
<text x="300" y="135" class="label">Baseline (Frozen Set)</text>
<rect x="530" y="100" width="150" height="60" class="box" />
<text x="545" y="135" class="label">Effectivity Rule</text>
<path d="M170 85 H280 V115" class="arrow" />
<path d="M170 165 H280 V150" class="arrow" />
<path d="M460 130 H530" class="arrow" />
</svg>

### [Inference] Practical Implementation Notes

Because baselines and effectivity rules must remain consistent across PLM, ERP, and MES systems simultaneously (a serial number's effective configuration must resolve identically regardless of which system queries it), robust implementations typically centralize effectivity resolution logic in the PLM system as the single authoritative source, with ERP and MES systems querying it via API rather than maintaining independent copies of effectivity rules, since duplicated rule sets are a common source of as-designed/as-built inconsistency.

### Conclusion

Configuration and version management provides the disciplined mechanism by which "what exactly is this specific unit" remains an answerable question throughout a product's life, anchoring baselines as immutable reference points and effectivity rules as the resolution logic connecting design revisions to real manufactured instances. Without rigorous configuration management, both the Digital Thread's traceability claims and any Digital Twin initialized from PLM data risk representing an idealized design state rather than the true as-built reality of the physical asset.

**Related Topics**

- 150% BOM / generic BOM modeling for variant management
- Serial-number and date-based effectivity resolution
- Baseline freezing and release management workflows
- Branching and merging strategies adapted from software version control
- As-designed vs. as-built reconciliation for Digital Twin initialization
- Configuration Item (CI) identification across MBSE, CAD, and software artifacts
- Change Control Board (CCB) governance processes