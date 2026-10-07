## TSA Pipeline and Rail Security Directives

### Overview

The Transportation Security Administration (TSA), operating under the U.S. Department of Homeland Security, issues **Security Directives (SDs)** — legally binding, non-public regulatory instruments — governing cybersecurity requirements for critical pipeline and rail transportation infrastructure. Unlike consensus-based voluntary standards (NIST CSF, IEC 62443) or notice-and-comment federal regulations, Security Directives are issued under TSA's statutory emergency authority, take effect immediately upon issuance, and are typically classified as **Sensitive Security Information (SSI)** — meaning covered owner/operators can access them, but broad public distribution and sharing with contractors/suppliers is tightly restricted.

Two directive series are relevant: the **Pipeline series (SD Pipeline-2021-02)** and the **Rail series (SD 1580-21-01 / SD 1580/82-2022-01)**. Both originated in 2021 following major incidents and threat escalation, and both have undergone iterative revisions moving from highly prescriptive to more performance/results-based requirements.

### Origin and Regulatory Authority

**Key Points**

- Issued under TSA's authority pursuant to 49 U.S.C. § 114(l)(2), which permits the agency to issue Security Directives without the standard notice-and-comment rulemaking process when required to protect transportation security
- The pipeline directives were issued in direct response to the May 2021 Colonial Pipeline ransomware attack, which disrupted fuel supply across the U.S. East Coast
- Developed by DHS in collaboration with TSA, the Cybersecurity and Infrastructure Security Agency (CISA), and — for rail — the Department of Transportation's Federal Railroad Administration (FRA)
- Applicability is determined by TSA designation: pipeline systems/facilities and freight/passenger railroads deemed critical are individually notified and brought into scope, rather than the directive applying uniformly to an entire sector by definition

```mermaid
flowchart TD
    EVENT["Colonial Pipeline (svg_diagram)<br/>Ransomware Attack (May 2021)"]
    SD01["SD Pipeline-2021-01<br/>Coordinator, Reporting, Vuln Assessment"]
    SD02["SD Pipeline-2021-02 series<br/>A/B/C/D revisions<br/>Technical cybersecurity measures"]
    RAIL1["SD 1580-21-01 series<br/>A/B/C revisions"]
    RAIL2["SD 1580/82-2022-01<br/>Mitigation Actions & Testing"]

    EVENT --> SD01
    SD01 --> SD02
    EVENT -.parallel effort.-> RAIL1
    RAIL1 --> RAIL2
```

### Pipeline Security Directive Series

#### SD Pipeline-2021-01 (May 2021)

The foundational directive, requiring TSA-designated critical pipeline owners/operators to:

- Designate a **Cybersecurity Coordinator**, available to TSA and CISA 24 hours a day, 7 days a week as primary point of contact for cybersecurity communications and coordination with law enforcement/emergency response
- Report cybersecurity incidents to CISA within a defined timeframe
- Conduct a vulnerability assessment identifying gaps in current practices

#### SD Pipeline-2021-02 Series (July 2021 onward): Technical Cybersecurity Measures

This series has undergone four major revisions (02, 02B, 02C, 02D), evolving significantly in approach:

| Revision | Effective | Key Characteristic |
| --- | --- | --- |
| SD-02 / 02B | July 2021 | Highly prescriptive, specific technical mandates; industry feedback noted many requirements were unworkable across varied OT environments |
| SD-02C | July 27, 2022 | Shift to a **results-based approach** — accommodates variance in systems/operations while requiring a TSA-approved Cybersecurity Implementation Plan |
| SD-02D | July 27, 2023 | Incremental enhancement over 02C; adds stricter audit/testing cadence requirements |

**SD-02C/D core requirements (Section III.A–III.E):**

**Key Points**

- **III.A — Identify Critical Cyber Systems:** owner/operators must identify Critical Cyber Systems using a risk-based methodology; TSA may require justification if it disagrees with exclusions, or require additional systems be included
- **III.B — Network segmentation policies and controls**
- **III.C — Access control measures** to secure and prevent unauthorized access
- **III.D — Continuous monitoring and detection policies and procedures** to prevent, detect, and respond to cybersecurity threats and anomalies affecting Critical Cyber Systems
- **III.E — Security patch and update management** for operating systems, applications, drivers, and firmware

All of the above must be documented in a **Cybersecurity Implementation Plan** submitted for TSA approval, alongside a separate **Cybersecurity Incident Response Plan** and a **Cybersecurity Assessment Program** for ongoing testing and auditing.

**SD-02D-specific enhancements:**

- Implementation Plans amended after prior TSA approval must be resubmitted for re-approval
- Owner/operators must test at least 2 objectives from their plan annually and identify the positions/roles who are active participants in testing
- Must include a schedule ensuring at least 30% of the policies, procedures, and capabilities in the TSA-approved plan are assessed each year, with 100% assessed over any 3-year period; annual assessment report results must be provided to TSA

### Rail Security Directive Series

#### SD 1580-21-01 Series ("Enhancing Rail Cybersecurity")

Effective December 31, 2021, applying to freight railroad carriers identified in 49 CFR 1580.101 and TSA-designated passenger/rail transit operators. This series established the same foundational requirements as the pipeline SD-01: Cybersecurity Coordinator designation, incident reporting to CISA, Cybersecurity Incident Response Plan, and Cybersecurity Vulnerability Assessment.

The series has been renewed with revisions (1580-21-01A, B, C):

- **SD 1580-21-01C** (October 2024 renewal) clarified that either the Cybersecurity Coordinator or a designated alternate — not necessarily both simultaneously — must be available to TSA and CISA 24/7, and required supplemental incident information not available at time of initial reporting to be reported within 24 hours of it becoming available.

#### SD 1580/82-2022-01 ("Rail Cybersecurity Mitigation Actions and Testing")

Issued October 18, 2022 (effective October 24, 2022), this directive parallels the pipeline SD-02 series' technical measures, applying to freight railroad carriers under 49 CFR 1580.101 and additional TSA-designated freight/passenger railroads, rail transit systems, and fixed-site facilities shipping/receiving specified hazardous materials by rail.

**Key Points**

- Requires a TSA-approved **Cybersecurity Implementation Plan** mandating:
  - **Network segmentation policies** ensuring OT systems can continue to safely operate if an IT system is compromised, and vice versa
  - **Access control measures** to secure and prevent unauthorized access to critical cyber systems
  - Continuous monitoring and detection capabilities
  - Patch management processes
- Requires establishment of a **Cybersecurity Assessment Program** with an annual plan submitted to TSA describing how the railroad will proactively test and regularly audit cybersecurity measure effectiveness, and identify/resolve device, network, and system vulnerabilities

### The IT/OT Segmentation Mandate — A Common Thread

Both the pipeline and rail directives place particular emphasis on **IT/OT segmentation as a resilience mechanism** — explicitly requiring that operational technology can continue safe operation if IT is compromised (and vice versa). This directly addresses the attack pattern seen in Colonial Pipeline, where the operational shutdown was a precautionary measure taken because uncertainty about IT/OT boundary integrity made continued safe pipeline operation unverifiable, even though the ransomware itself reportedly did not directly compromise OT systems.

```mermaid
flowchart LR
    IT["IT Environment (svg_diagram)<br/>Compromised"]
    SEG["Network Segmentation<br/>& Access Controls"]
    OT["OT Environment<br/>Continues Safe Operation"]

    IT -.blocked by.-> SEG
    SEG -.protects.-> OT
```

### Alignment with Voluntary Frameworks

Unlike NERC CIP's highly prescriptive control catalog, the post-2022 TSA directives (SD-02C onward) explicitly permit owner/operators to achieve required outcomes using existing recognized frameworks:

**Example**

- TSA's results-based approach allows implementation plans to reference and build upon **NIST Cybersecurity Framework** functions/categories or **IEC 62443** zone/conduit and control requirements as the technical basis for satisfying Sections III.A–III.E, rather than mandating a TSA-specific control taxonomy
- This mirrors the general pattern seen with NIS2 in the EU — the regulatory directive sets the *obligation*, while established technical frameworks supply the *implementation methodology*

### Compliance Structure and Enforcement

```mermaid
flowchart TD
    DESIGNATE["TSA designates (svg_diagram)<br/>critical owner/operator"]
    COORD["Designate Cybersecurity<br/>Coordinator (24/7 POC)"]
    PLAN["Submit Cybersecurity<br/>Implementation Plan"]
    APPROVE["TSA Review & Approval"]
    IMPLEMENT["Implement per<br/>approved schedule"]
    ASSESS["Annual Assessment &<br/>Audit Reporting to TSA"]
    INSPECT["TSA Inspection for<br/>Compliance"]

    DESIGNATE --> COORD --> PLAN --> APPROVE --> IMPLEMENT --> ASSESS --> INSPECT
    INSPECT -.non-compliance.-> ENFORCEMENT["Civil Penalties"]
```

- Non-compliance can result in civil penalties under TSA's enforcement authority; specific per-violation amounts are periodically adjusted and are considerably lower in typical practice than NERC CIP's maximum penalty structure, though exact figures should be verified against current TSA enforcement guidance
- Directives are typically issued with a defined validity period (e.g., one year) and are formally renewed/superseded via successor directives (indicated by the lettered suffixes A, B, C, D) rather than remaining permanently static — organizations must track the current active revision rather than assuming an older version remains in force

### Relationship to Broader Regulatory Landscape

| Instrument | Sector | Enforcement Mechanism | Relative Prescriptiveness |
| --- | --- | --- | --- |
| TSA Pipeline/Rail SDs | Pipeline, Rail | Security Directive (emergency authority) | Moderate — results-based since 2022 |
| NERC CIP | Electric | FERC-approved mandatory standards | High — detailed control requirements |
| NIS2 | EU critical sectors | National transposition law | Moderate — outcomes-based |
| NIST CSF | Voluntary, cross-sector | None (referenced by other regimes) | Low — outcome taxonomy only |

[Inference] Given that TSA's own directives explicitly permit NIST CSF and IEC 62443 as acceptable implementation bases, organizations already pursuing IEC 62443 conformance for pipeline or rail OT are likely to find substantial control overlap requiring primarily documentation/mapping effort rather than new technical control implementation, though the TSA-specific reporting timelines and Coordinator designation requirements remain unique obligations not covered by those voluntary frameworks.

### Conclusion

TSA pipeline and rail security directives represent a distinctly American regulatory pattern for critical infrastructure OT security: emergency-authority-driven, initially highly prescriptive, and evolving toward a results-based model that explicitly incorporates established voluntary frameworks as acceptable implementation pathways. Their consistent emphasis on IT/OT segmentation, a designated 24/7 cybersecurity point of contact, TSA-approved implementation planning, and recurring self-assessment/audit reporting reflects lessons directly drawn from the Colonial Pipeline incident, and organizations subject to these directives must track the current lettered revision actively in force rather than relying on the original directive text.

**Related Topics**

- IT/OT Network Segmentation Architecture Patterns (Purdue Model Application)
- Cybersecurity Implementation Plan Development and TSA Approval Process
- Colonial Pipeline Incident: Technical Root Cause Analysis
- Comparing TSA Security Directives to NERC CIP Enforcement Models
- Critical Cyber System Identification Methodologies
- CISA Incident Reporting Requirements and Timelines for Transportation Sector
- Cross-Sector U.S. Critical Infrastructure Cybersecurity Regulatory Landscape