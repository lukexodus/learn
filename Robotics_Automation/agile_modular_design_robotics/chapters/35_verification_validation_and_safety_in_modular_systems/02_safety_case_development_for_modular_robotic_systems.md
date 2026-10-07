## Safety Case Development for Modular Robotic Systems


### Overview

A safety case is a structured, evidence-backed argument that a system is acceptably safe for a given operational context — distinct from, and broader than, either verification or validation individually. Where verification versus validation established that "meets requirements" and "meets the real need" are separate questions, a safety case adds a third, orthogonal question: **is the residual risk of harm acceptable, and can this be demonstrated with evidence a competent, skeptical reviewer would accept?** For modular robotic systems, safety case development carries a specific structural challenge: the case must remain valid as modules are independently updated, replaced, or reconfigured, rather than being a static document written once and left to decay as the underlying system evolves.

### The Structure of a Safety Case: Claim, Argument, Evidence

The dominant structural framework for safety cases is the **claim-argument-evidence (CAE)** pattern (closely related to Goal Structuring Notation, GSN, used in some regulatory contexts): a top-level safety claim is decomposed into sub-claims via an explicit argument, each ultimately grounded in concrete evidence.

```mermaid
flowchart TD
    A[Top-Level Claim: System Is Acceptably Safe for Intended Operation] --> B[Argument: Decomposed by Hazard Category]
    B --> C[Sub-Claim: Collision Hazard Adequately Mitigated]
    B --> D[Sub-Claim: Loss-of-Control Hazard Adequately Mitigated]
    B --> E[Sub-Claim: Electrical/Thermal Hazard Adequately Mitigated]
    C --> F[Evidence: HIL Test Results for Obstacle Detection Response]
    C --> G[Evidence: Field Trial Incident Data]
    D --> H[Evidence: Fault Isolation Architecture Review]
    D --> I[Evidence: BIST Coverage for Control-Critical Modules]
```

The essential discipline of this structure is that **every claim must terminate in evidence**, not in another unsupported assertion — a safety case where a sub-claim is justified only by an appeal to engineering judgment, without a corresponding test result, analysis, or field data point, has a gap that a rigorous review process is specifically designed to surface.

### Hazard Identification as the Starting Point

A safety case cannot be constructed before the hazards it must address are identified — this typically precedes case-writing via a structured hazard analysis technique:

- **Failure Mode and Effects Analysis (FMEA)**: systematically enumerating how each component/module can fail and the resulting effect on system safety, providing the raw hazard list the safety case must address — this connects directly to the BIST coverage design discipline covered earlier in this curriculum, which is itself often derived from FMEA findings.
- **Fault Tree Analysis (FTA)**: working backward from a defined top-level hazardous event (e.g., "robot collides with a person") to enumerate the combinations of underlying faults that could cause it, providing a structured basis for arguing that each contributing fault path is adequately mitigated.
- **Hazard and Operability Study (HAZOP)**: systematically applying guide words (e.g., "no," "more," "reverse") to system functions to identify deviations from intended operation that could constitute a hazard, particularly useful for identifying hazards arising from unexpected module interactions rather than single-component failure.

```mermaid
flowchart TD
    A[Hazard Identification] --> B[FMEA - Component Failure to Effect]
    A --> C[FTA - Top Event to Contributing Faults]
    A --> D[HAZOP - Deviation-Based Interaction Hazards]
    B --> E[Consolidated Hazard List]
    C --> E
    D --> E
    E --> F[Safety Case Claim Structure]
```

### Risk Assessment and Acceptability Criteria

For each identified hazard, the safety case must establish that residual risk — the risk remaining after mitigation — is acceptable, typically expressed as a function of severity and likelihood:

$$R = S \times L$$

Where $R$ is risk, $S$ is the severity of harm if the hazardous event occurs, and $L$ is its likelihood given the system's mitigations — risk acceptability criteria (what values of $R$, or what combinations of $S$ and $L$, are considered tolerable) are typically defined by an applicable safety standard, organizational policy, or regulatory requirement for the specific operating domain, rather than derived from first principles by the engineering team in isolation. [Unverified: specific risk acceptability thresholds and the exact form of the risk function vary substantially by industry, jurisdiction, and applicable standard — a given project's safety case must reference the specific framework applicable to its operating context rather than assume a universal formula.]

### The Modular Composability Problem

Standard safety case practice, developed largely for monolithic or slowly-changing systems, faces a specific structural strain in modular robotics: if module B's safety argument depends on assumptions about module A's behavior, and module A is independently updated (per the agile iteration and CI/CD practices covered earlier in this curriculum), the safety case must be re-evaluated — but re-litigating the entire case from scratch on every module update is often operationally infeasible.

```mermaid
flowchart TD
    A[Module A Updated Independently] --> B{Does Module B's Safety Sub-Claim Depend on an Assumption About Module A?}
    B -- No --> C[Module B Safety Sub-Claim Remains Valid Unmodified]
    B -- Yes --> D[Explicit Interface Safety Contract Between A and B]
    D --> E{Does Updated Module A Still Satisfy the Contract?}
    E -- Yes --> C
    E -- No --> F[Safety Sub-Claim for B Invalidated - Requires Re-Argument]
```

The resolution pattern is to make cross-module safety dependencies **explicit interface contracts** — analogous to the interface contract testing described under integration testing strategies, but specifically capturing safety-relevant assumptions (e.g., "module A shall never command a velocity exceeding X without module B's explicit override") — so that a module update can be checked against the contract in isolation, rather than requiring the entire downstream safety argument to be re-derived from scratch each time.

### Modular Safety Case Architecture

This leads to a **compositional safety case structure**, where module-level safety arguments are maintained independently but are explicitly composed at defined interface boundaries into the system-level case:

```mermaid
flowchart TD
    A[System-Level Safety Case] --> B[Module A Safety Sub-Case]
    A --> C[Module B Safety Sub-Case]
    A --> D[Module C Safety Sub-Case]
    A --> E[Interface Safety Contracts Between Modules]
    B --> E
    C --> E
    D --> E
    E --> F[Composition Argument: System Safety Follows from Module Sub-Cases + Contract Satisfaction]
```

This compositional structure is what makes safety case maintenance tractable in a genuinely modular, continuously-iterating system: updating module A requires only re-verifying (a) module A's own sub-case and (b) that A still satisfies every interface contract it participates in — not re-deriving the entire system-level argument, provided the contracts were defined with sufficient rigor to actually capture every safety-relevant cross-module dependency.

### Evidence Sources Across the Verification Stack

A well-constructed safety case draws evidence systematically from across the verification tiers established throughout this curriculum, rather than relying on any single evidence source:

| Evidence Type | Source | What It Demonstrates |
| --- | --- | --- |
| Unit/integration test results | Automated CI regression suite | Component and interface conformance to specified safety requirements |
| SIL scenario suite results | Simulation regression gate | Behavioral safety properties under a broad range of modeled scenarios |
| HIL fault injection results | Hardware-in-the-loop rig | Correct response to realistic hardware-level fault conditions |
| BIST coverage analysis | Module self-test design review | Fraction of hazardous fault modes detectable in-service |
| Field incident/near-miss data | RoboOps telemetry and incident logs | Real-world confirmation (or contradiction) of assumed risk levels |
| FMEA/FTA analysis documents | Systems engineering hazard analysis | Systematic completeness of hazard identification |

### Living Safety Cases and Continuous Maintenance

Given the modular, continuously-updated nature of the systems this curriculum addresses, a safety case is best treated as a **living artifact** maintained in parallel with the system, rather than a document produced once at a program milestone and archived:

- **Safety case re-validation triggers**: defined criteria (e.g., any change to a module with an active interface safety contract, any new hazard identified through field incident review) that trigger mandatory safety case re-evaluation, rather than relying on ad-hoc judgment about when re-evaluation is needed.
- **Traceable linkage to the requirement and test infrastructure**: connecting each safety claim's supporting evidence directly to the specific automated test cases, HIL scenarios, or FMEA line items that generate it, mirroring the MBSE requirement traceability graph described earlier in this curriculum, so that evidence currency can be automatically checked rather than manually audited.
- **Field data feeding back into risk assessment**: consistent with the RoboOps engineering feedback loop, real-world incident and near-miss data should periodically update the likelihood estimates ($L$ in the risk equation above) underpinning the safety case's risk acceptability arguments, rather than treating initial risk estimates as permanently fixed.

### Common Pitfalls

- **Treating the safety case as a one-time compliance document**: producing a safety case for a program milestone or certification event and then leaving it unmaintained as the modular system continues to evolve through ongoing CI/CD-driven updates creates a growing gap between the documented argument and the actual, currently-running system.
- **Unstated cross-module safety assumptions**: a module's safety sub-case implicitly assuming behavior from another module, without that assumption being captured as an explicit, checkable interface contract, means an independent update to the assumed-upon module can silently invalidate the safety argument without any process flagging the break.
- **Evidence gaps papered over with engineering judgment**: a safety case claim justified only by assertion ("the team is confident this is safe") rather than traceable evidence from the verification stack is precisely the kind of gap a rigorous safety review process exists to catch and reject.
- **Conflating safety case adequacy with verification/validation completeness**: as established in verification versus validation, passing all tests (verification) and meeting the operational need (validation) are both necessary inputs to a safety case but neither alone constitutes a demonstration that residual risk is acceptable — the safety case is a distinct, additional argument layered on top of both.

**Related Topics:**

- FMEA, FTA, and HAZOP hazard identification techniques for modular architectures
- Interface safety contracts and compositional safety case architecture
- Risk acceptability frameworks and applicable safety standards by operating domain
- Traceability linkage between safety claims and automated verification evidence
- Living safety case maintenance triggers within continuous CI/CD-driven development
- Field incident data integration into ongoing risk likelihood reassessment