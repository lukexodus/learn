## Certification and compliance testing using simulation


### Conceptual Foundations

Certification and compliance testing using simulation is the practice of using SIL, HIL, and broader simulation-based evidence to satisfy regulatory and standards-body requirements for demonstrating that a robotic system meets applicable safety, functional-safety, and performance standards, in place of, or as a documented supplement to, exclusively physical testing. This closes the loop on the chapter's staged V&V progression: where earlier topics established how to build trustworthy simulation and test infrastructure, certification and compliance testing is the context in which that infrastructure's outputs must satisfy an **external, independent evaluator** — a certification body, a regulator, or a customer's compliance department — rather than only the development organization's own internal confidence standards.

The relationship between simulation-based testing and formal certification is best understood through the model credibility assessment frameworks introduced earlier in this chapter: a regulator or certification body is, in effect, a specific and often especially demanding **context of use** for a simulation's credibility evidence, and the risk-informed rigor those frameworks describe becomes concrete and largely non-negotiable once applied to a certification claim — regulatory bodies typically require specific, auditable evidence trails rather than accepting a general assertion that "the simulation is validated."

### Applicable Standards Landscape for Robotics

Certification and compliance testing for robotic systems draws on a layered set of standards, several of which are directly relevant to the simulation-based testing practices covered throughout this chapter:

- **ISO 10218-1/-2** — the foundational safety-requirements standard for industrial robots (Part 1: the robot itself) and robot systems/integration (Part 2), recently updated with a 2025 revision; national adoptions such as **ANSI/RIA R15.06 2025** (the U.S. national adoption of ISO 10218) carry direct implications for manufacturers, integrators, and end users, with the 2025 revision specifically strengthening functional safety requirements and, notably, embedding **cybersecurity requirements directly into industrial robot design, deployment, and validation** — extending certification scope beyond purely physical/mechanical safety into software and system security validation.
- **ISO/TS 15066** — the collaborative-robot technical specification (covered in depth earlier in this curriculum under safety-zone and collision-avoidance simulation), whose SSM and PFL requirements are directly relevant certification content wherever a robot is intended for collaborative operation.
- **ISO 13482** — the safety-requirements standard specifically for personal care robots (mobile servant robots and physical assistant robots operating in human-centric environments such as homes and healthcare settings), distinct from the industrial-robot focus of ISO 10218.
- **UL 3100 / UL 3300** — Underwriters Laboratories standards covering autonomous mobile robots and, specifically for UL 3300, the safety of Service, Communication, Information, Education, and Entertainment (SCIEE) robots intended for public-facing deployment in dynamic, real-world environments where the robot may encounter unpredictable human behavior; UL 3300 was added by the U.S. Department of Labor's OSHA to its list of recognized safety-certification standards, and UL Solutions has already granted certification under this standard to at least one commercially deployed public-facing autonomous mobile robot, reflecting that this is an actively operating certification pathway rather than a purely theoretical standard.
- **IEC 61508 / IEC 62061** — functional safety standards governing electrical, electronic, and programmable electronic safety-related control systems, directly relevant to certifying the software and control-system components (including safety monitors, protective-stop logic, and safety-rated I/O) that HIL testing specifically exists to validate.
- **EU Machinery Regulation (EU) 2023/1230** — the successor to the EU Machinery Directive, imposing CE-marking requirements including updated digital-safety provisions that manufacturers must address as part of their technical documentation file.

[Inference] The explicit embedding of cybersecurity requirements into the 2025 ISO 10218 revision suggests that certification-relevant simulation testing is expanding beyond purely mechanical/functional safety validation to include security-relevant test scenarios (e.g., resilience to communication-layer faults or malicious input, connecting to the fault injection practices discussed earlier in this chapter) as part of what a compliant robotic system must demonstrate, though the specific test methodologies mandated by this expanded scope were not detailed in currently available source material and should be confirmed against the standard's actual published text.

### Role of Simulation Evidence in the Certification Process

Simulation-based test evidence — SIL, HIL, and the broader statistical validation and uncertainty quantification practices covered earlier in this chapter — enters a certification process in several distinct roles:

- **Pre-certification design validation** — used internally during development to identify and correct defects before formal certification testing begins, reducing the cost and risk of failing an expensive, time-constrained formal certification evaluation.
- **Supplementary evidence alongside physical testing** — many certification pathways (reflecting standard risk-based credibility-assessment practice) accept simulation-based evidence as a documented supplement to physical testing for scenarios that are impractical, unsafe, or prohibitively expensive to reproduce physically — particularly relevant for the fault-injection and edge-case scenarios discussed earlier in this chapter, many of which are precisely the scenarios physical testing struggles to reproduce safely and repeatably.
- **Direct regulatory submission evidence** — in some domains (most explicitly documented in the medical-device context underlying the ASME V&V 40 framework discussed earlier in this chapter), computational modeling and simulation results can themselves constitute primary evidence submitted directly to a regulator, provided the simulation's credibility has been established at a rigor level matched to the regulatory risk classification of the claim being supported.
- **Ongoing/continuous compliance verification** — for systems subject to functional-safety standards with lifecycle maintenance requirements (as under IEC 61508), the continuous testing pipelines discussed earlier in this chapter can provide ongoing evidence that safety-relevant software continues to meet its certified requirements across the system's development lifecycle, rather than only at a single certification snapshot.

### Certification Evidence Pipeline

```mermaid
flowchart TD
    A[Identify Applicable Standards] --> B[ISO 10218 / TS 15066: Industrial/Collaborative Safety]
    A --> C[ISO 13482: Personal Care Robot Safety]
    A --> D[UL 3100/3300: Mobile/SCIEE Robot Safety]
    A --> E[IEC 61508/62061: Functional Safety]
    B --> F[Map Standard Requirements to Test Scenarios]
    C --> F
    D --> F
    E --> F
    F --> G[Assess Required Evidence Type per Requirement]
    G --> H{Physical Testing Feasible and Sufficient?}
    H -->|Yes| I[Physical Test Evidence]
    H -->|No - unsafe, rare, or impractical| J[Simulation-Based Evidence: SIL/HIL]
    J --> K[Establish Simulation Credibility per Risk-Informed Framework]
    K --> L[Statistical Validation Against Real-World Reference Data]
    L --> M[Uncertainty Quantification on Simulation Claims]
    I --> N[Assemble Certification Evidence Package]
    M --> N
    N --> O[Submit to Certification Body / Regulator]
    O --> P{Accepted?}
    P -->|No - Insufficient Credibility| Q[Strengthen Evidence: Additional Validation, Narrower Domain of Applicability Claim]
    Q --> K
    P -->|Yes| R[Certification Granted]
    R --> S[Ongoing Compliance via Continuous Testing Pipeline]
```

### Requirements for Simulation Evidence to Be Certification-Credible

Drawing directly on the model credibility assessment frameworks and statistical validation practices introduced earlier in this chapter, simulation-based evidence intended for certification or compliance purposes typically must satisfy several requirements beyond what internal development testing alone requires:

- **Explicit traceability from standard requirement to specific test evidence** — each applicable clause of the governing standard (e.g., a specific ISO 10218 safety requirement, a specific IEC 61508 functional-safety objective) must be mapped to the specific test case, simulation scenario, or HIL fault-injection scenario that demonstrates compliance with it, rather than presenting simulation results as generalized confidence without explicit requirement-level linkage.
- **Independently reviewable credibility documentation** — consistent with the ASME V&V 40/NASA-STD-7009-style credibility factor documentation discussed earlier in this chapter, a certification body typically requires documented evidence of verification status, validation comparator data, and stated domain of applicability for any simulation model whose results are being relied upon, since an external reviewer cannot take internal development confidence on faith.
- **Statistical rigor matched to claim consequence** — safety-critical claims (e.g., a collision-avoidance safety margin, a protective-stop response time) typically require the kind of formal statistical validation against real-world reference data described earlier in this chapter, with explicit confidence intervals and stated sample sizes, rather than qualitative or anecdotal validation claims.
- **Reproducibility and version control** — because certification evidence may be subject to audit or re-review, the specific software version, model configuration, and test scenario parameters used to generate certification-relevant simulation results must be preserved and traceable, directly connecting to the baseline-versioning and reproducibility practices discussed under regression testing earlier in this chapter.
- **Independent or third-party review where required** — higher-consequence certification claims frequently require review by parties independent of the development team that produced the simulation evidence, mirroring the independent-review credibility activity identified under risk-informed credibility frameworks for high-risk model contexts.

### Practical Example — Mapping Standard Requirements to Simulation Evidence

```python
from dataclasses import dataclass
from typing import Optional

@dataclass
class ComplianceRequirement:
    standard: str
    clause_id: str
    requirement_summary: str
    evidence_type: str  # "physical", "simulation", "hybrid"
    linked_test_scenario_ids: list[str]
    credibility_evidence_ref: Optional[str]  # pointer to V&V/UQ documentation
    reviewed_by: Optional[str]  # None if internal-only, else reviewer/body name

compliance_evidence_map = [
    ComplianceRequirement(
        standard="ISO/TS 15066",
        clause_id="SSM-5.10.4",
        requirement_summary="Protective stop triggered when separation distance "
                             "falls below computed minimum separation distance",
        evidence_type="hybrid",
        linked_test_scenario_ids=["HIL-SSM-001", "HIL-SSM-002", "PHYS-SSM-VALIDATION-01"],
        credibility_evidence_ref="VnV-DOC-SSM-Model-Rev3",
        reviewed_by="Third-Party Certification Body",
    ),
    ComplianceRequirement(
        standard="IEC 61508-2",
        clause_id="7.4.4",
        requirement_summary="Safety function responds correctly under specified "
                             "fault conditions within required diagnostic coverage",
        evidence_type="simulation",
        linked_test_scenario_ids=["FAULT-INJ-COMM-007", "FAULT-INJ-SENS-014"],
        credibility_evidence_ref="VnV-DOC-FaultInjection-Rev2",
        reviewed_by=None,  # pending independent review
    ),
]

def compliance_readiness_report(requirements: list[ComplianceRequirement]) -> dict:
    return {
        "total_requirements": len(requirements),
        "with_credibility_documentation": sum(
            1 for r in requirements if r.credibility_evidence_ref is not None
        ),
        "pending_independent_review": [
            r.clause_id for r in requirements if r.reviewed_by is None
        ],
    }
```

This explicit standard-clause-to-test-scenario mapping structure — rather than a loose association between "we ran a lot of tests" and "we believe we comply" — is what allows a certification evidence package to be systematically reviewed and audited, directly extending the traceability discipline introduced for fault injection scenario design earlier in this chapter to the certification context specifically.

### Practical and Business Drivers

Beyond regulatory necessity, simulation-based certification testing carries direct engineering and business consequences that motivate its rigor:

- **Avoiding market exclusion** — failure to meet harmonized standards such as ISO 10218 results in exclusion from major markets (EU, North America), making certification a hard commercial gate rather than merely a best-practice recommendation.
- **Avoiding operational over-conservatism** — safety logic validated with insufficient scenario coverage or excessive conservatism (to compensate for validation uncertainty) can produce excessive false-positive protective stops in deployment, materially reducing operational throughput; thorough, statistically well-characterized simulation validation supports tuning safety margins to be no more conservative than the actual, well-quantified risk requires.
- **Avoiding late-stage architectural rework** — safety and compliance requirements discovered or retrofitted late in development, after a software architecture has been finalized, frequently require expensive rework; integrating certification-relevant test scenarios into the continuous testing pipeline from early development (rather than treating certification testing as a final, separate gate) surfaces compliance gaps while they remain cheap to address.

[Unverified] The specific degree to which any given certification body or standard formally accepts pure simulation evidence versus requiring physical testing for a specific claim varies by standard, jurisdiction, and the specific certification body involved, and is evolving as standards bodies (as reflected in the 2025 ISO 10218 revision and UL 3300's growing adoption) continue updating their frameworks; organizations pursuing certification should confirm current acceptance criteria directly with the relevant certification body rather than assuming simulation evidence is universally accepted at face value.

**Related Topics:**

- Model credibility assessment frameworks as the methodology underlying certification-grade evidence
- Statistical validation against real-world data for safety-critical certification claims
- Fault injection and edge-case testing as certification-relevant evidence generation
- Continuous testing pipelines for ongoing functional-safety compliance maintenance
- Safety zone and collision-avoidance simulation as domain-specific ISO/TS 15066 compliance content
- Functional safety lifecycle management under IEC 61508 across a system's development history