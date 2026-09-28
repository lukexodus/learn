## Certification Processes


### Overview

Certification processes are the formal mechanisms by which a robotics or automation system's safety claims are independently verified against a recognized standard before the system is permitted to operate in its target environment. Certification is distinct from internal verification and validation (V&V): it involves an external, often accredited, third-party assessor who evaluates the safety case, the development process, and the resulting evidence, and issues a certificate or approval attesting compliance.

### Certification Landscape by Domain

| Domain | Primary Standard(s) | Certifying Bodies (examples) |
| --- | --- | --- |
| Industrial robotics | ISO 10218-1/2, ISO/TS 15066 | TÜV, UL, Bureau Veritas |
| Functional safety (general) | IEC 61508 | TÜV SÜD, TÜV Rheinland, exida |
| Automotive | ISO 26262, ISO 21448 (SOTIF) | TÜV, DEKRA, national type-approval authorities |
| Machinery (EU) | Machinery Directive / Machinery Regulation 2023/1230 | Notified Bodies |
| Autonomous mobile robots (AMR) | ISO 3691-4, ANSI/RIA R15.08 | UL, TÜV |
| Aerospace | DO-178C (software), DO-254 (hardware) | FAA/EASA-designated Designated Engineering Representatives (DERs) |
| Medical robotics | IEC 62304, IEC 60601-1 | FDA, Notified Bodies (EU MDR) |
| Rail | EN 50126/128/129 | national safety authorities, Independent Safety Assessors (ISAs) |

**[Unverified]** The exact set of applicable standards for a given deployment depends on jurisdiction, application, and integration context; a formal applicability assessment (scoping study) should precede any certification program.

### The Certification Lifecycle

```mermaid
flowchart TD
    A[Scoping & Applicability Assessment] --> B[Safety Requirements Specification]
    B --> C[Hazard & Risk Analysis]
    C --> D[Safety Case Development]
    D --> E[Design & Implementation with Traceability]
    E --> F[Internal V&V]
    F --> G[Independent Assessment / Audit]
    G --> H{Assessor Findings}
    H -->|Non-conformities| E
    H -->|Accepted| I[Certificate / Type Approval Issued]
    I --> J[Post-Market Surveillance]
    J --> K{Design Change?}
    K -->|Yes| B
    K -->|No| J
```

### Stage-by-Stage Breakdown

**1. Scoping & Applicability Assessment**

Determines which standards apply based on the system's function, market, and integration boundary (e.g., a collaborative robot arm sold as a standalone component is a "partly completed machinery" under EU rules, requiring the integrator to complete conformity at the point of final installation).

**2. Hazard and Risk Analysis**

Formal techniques feed the safety case:

- **HAZOP** (Hazard and Operability Study) — guideword-based deviation analysis
- **FMEA/FMECA** — Failure Modes, Effects (and Criticality) Analysis
- **FTA** — Fault Tree Analysis, top-down deductive
- **STPA** — Systems-Theoretic Process Analysis, useful for software-intensive control loops

Risk is typically classified using a Safety Integrity Level (SIL, per IEC 61508) or Performance Level (PL, per ISO 13849-1):

$$PFH_D = \lambda_D \times (1 - DC) \times T$$

where $\lambda_D$ is the dangerous failure rate, $DC$ is diagnostic coverage, and $T$ is a proof-test or mission-time interval. **[Inference]** This simplified form omits common-cause failure and architecture-specific correction factors (e.g., $\beta$-factor for redundant channels), which the full standard's formulas address.

**3. Safety Case Development**

The safety case is the structured argument, supported by evidence, that the system is acceptably safe for a defined operating context. A common structuring notation is the **Goal Structuring Notation (GSN)**:

```mermaid
flowchart TD
    G1[Goal: System is acceptably safe] --> S1[Strategy: Argue over hazard categories]
    S1 --> G2[Sub-goal: Mechanical hazards mitigated]
    S1 --> G3[Sub-goal: Software hazards mitigated]
    G2 --> E1[Evidence: Force/pressure test reports per ISO/TS 15066]
    G3 --> E2[Evidence: Static analysis + unit test coverage reports]
    G3 --> E3[Evidence: HAZOP/FMEA records]
```

**4. Traceability**

Certifiers require bidirectional traceability from hazard → safety requirement → design element → test case → test result. This is typically maintained in a requirements management tool (DOORS, Polarion, Jama) rather than spreadsheets, since audits sample this chain directly.

**5. Independent Assessment**

An accredited body (Notified Body in the EU, or a designated certification body elsewhere) reviews:

- Documentation completeness and traceability
- Process conformance (was the safety lifecycle actually followed, not just documented post hoc)
- Test evidence, including witnessed testing for critical claims
- Tool qualification for any tools used to generate or verify safety evidence (relevant under IEC 61508-3 Annex tool classification, and DO-178C's tool qualification levels)

**6. Certificate Issuance and Post-Market Surveillance**

Certification is not a one-time event. Field data, incident reports, and any design change trigger a re-assessment of scope — a "change impact analysis" determines whether re-certification of part or all of the system is required.

### Software-Specific Certification Concerns (Robotics Control Stacks)

**Key Points:**

- **Tool qualification**: compilers, static analyzers, and code generators used to produce safety-relevant code may themselves require qualification evidence (their own defect history and validation).
- **Configuration management**: certifiers expect a controlled baseline — every certified build must be reproducible and traceable to a specific, frozen version of source, tools, and configuration data.
- **Coverage criteria**: DO-178C mandates structural coverage (statement, decision, and for the highest criticality level, Modified Condition/Decision Coverage — MC/DC) proportional to the software's Design Assurance Level (DAL A–E).
- **Freeze and delta certification**: many programs certify a baseline once, then use delta (incremental) certification for subsequent patches, scoping the re-assessment to the changed modules and their blast radius.

### Example: Certification Trace Entry (illustrative)

```json
{
  "hazard_id": "HAZ-014",
  "description": "Unexpected arm motion during human presence in collaborative workspace",
  "risk_class_initial": "PLd, Cat 3 (ISO 13849-1)",
  "safety_function": "SF-07: Speed and Separation Monitoring",
  "requirement_id": "SR-041",
  "design_element": "vision_based_zone_monitor.cpp:computeSeparationDistance()",
  "verification_method": "Unit test + HIL test + field trial",
  "test_case_id": "TC-3301",
  "test_result": "PASS",
  "evidence_artifact": "report_TC-3301_2026-08-11.pdf",
  "assessor_signoff": "pending"
}
```

### Common Certification Pitfalls

- Treating certification as a final "gate" rather than a lifecycle activity integrated from the requirements phase onward
- Insufficient evidence of process conformance (having correct outputs without demonstrable process discipline)
- Under-specifying the operational design domain (ODD), causing scope disputes during assessment
- Inadequate change-impact analysis leading to un-scoped re-certification effort
- Treating a supplier's component-level certificate (e.g., a certified motor controller) as sufficient for system-level certification without integration-level analysis

### SVG: Certification Evidence Flow (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300">
\<style\>
.box { fill: #eef2f7; stroke: #33475b; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 12px; fill: #1a1a1a; }
.arrow { stroke: #33475b; stroke-width: 1.5; marker-end: url(#arrow); }
.title { font-family: monospace; font-size: 13px; fill: #1a1a1a; font-weight: bold; }
\</style\>
<text x="10" y="20" class="title">Certification Evidence Flow (svg_diagram)</text>
<rect x="10" y="50" width="140" height="50" class="box" />
<text x="20" y="80" class="lbl">Hazard Analysis</text>
<rect x="200" y="50" width="140" height="50" class="box" />
<text x="210" y="80" class="lbl">Safety Requirement</text>
<rect x="390" y="50" width="140" height="50" class="box" />
<text x="400" y="80" class="lbl">Design Element</text>
<rect x="580" y="50" width="150" height="50" class="box" />
<text x="590" y="80" class="lbl">Test Evidence</text>
<line x1="150" y1="75" x2="195" y2="75" class="arrow" />
<line x1="340" y1="75" x2="385" y2="75" class="arrow" />
<line x1="530" y1="75" x2="575" y2="75" class="arrow" />
<rect x="200" y="170" width="340" height="60" class="box" />
<text x="215" y="195" class="lbl">Independent Assessor Review</text>
<text x="215" y="212" class="lbl">(process + evidence + traceability)</text>
<line x1="370" y1="100" x2="370" y2="165" class="arrow" />
<rect x="290" y="260" width="180" height="35" class="box" />
<text x="305" y="282" class="lbl">Certificate Issued</text>
<line x1="370" y1="230" x2="370" y2="255" class="arrow" />
</svg>

**Next Steps:**

- Failure rate modeling: PFH/PFD calculations, SIL verification per IEC 61508-6
- ISO/TS 15066 collaborative robot force and pressure limits
- Safety case argumentation patterns (GSN, CAE)
- Tool qualification requirements under DO-178C and IEC 61508-3 Annex D
- Change impact analysis and delta certification workflows
- Notified Body selection and conformity assessment routes under EU Machinery Regulation 2023/1230