## Safety Requirements Allocation and Safety Integrity Levels


### Conceptual Foundation

Safety Requirements Allocation is the process of decomposing system-level safety requirements — derived from hazard analysis techniques such as System-Theoretic Process Analysis (STPA) or Fault Tree Analysis — into specific, verifiable requirements assigned to individual subsystems, components, and software elements. Safety Integrity Levels (SILs) are a discrete, ordinal risk-classification scheme that quantifies the required degree of rigor (in both the target failure probability and the engineering process discipline applied) for a given safety function, based on the severity and likelihood of the hazard it mitigates.

Together, these two activities form the bridge between abstract hazard identification and concrete engineering requirements: SIL determination answers "how safe must this function be," and safety requirements allocation answers "which specific component/software module is responsible for delivering that safety function, and what must it do."

**Key Points**

- SILs are not properties of a whole system; they are assigned per **safety function**, and different functions within the same system can carry different SILs.
- A SIL determines both a **quantitative target** (maximum tolerable failure probability) and **qualitative process requirements** (design techniques, verification rigor, documentation) mandated by the applicable standard.
- Safety requirements allocation must preserve **traceability**: every system-level safety constraint must trace forward to specific allocated requirements, and every allocated requirement must trace backward to the hazard/constraint that motivated it.
- SIL frameworks are standard-specific: IEC 61508 (generic), ISO 26262 (automotive, uses ASIL), DO-178C/ARP4754A (aerospace, uses Design Assurance Level/DAL), IEC 62304 (medical software, uses Software Safety Classification) all use structurally similar but not numerically interchangeable schemes.

### The SIL Determination Process (Generic, IEC 61508-based)

IEC 61508 defines the canonical Safety Integrity Level framework, from which most domain-specific variants (ASIL, DAL, etc.) are derived. The process to determine a SIL for a given Safety Instrumented Function (SIF) generally follows:

```mermaid
flowchart TD
    H[Hazard Identification
e.g., via STPA/FTA] --> R[Risk Assessment:
Severity x Likelihood x Exposure]
    R --> T[Determine Tolerable Risk]
    T --> S[Determine Required Risk Reduction]
    S --> SIL[Assign SIL to Safety Function]
    SIL --> Q[Quantitative Target: PFD/PFH]
    SIL --> P[Qualitative Process Requirements]
```

**Risk Graph / Layer of Protection Analysis (LOPA)** are the two most common structured techniques for translating a qualitative risk assessment into a specific SIL, typically evaluating factors such as:

- **Consequence severity** (minor injury, major injury, single fatality, multiple fatalities)
- **Frequency/duration of exposure** to the hazard
- **Probability of avoiding the hazard** once the failure occurs (e.g., can an operator intervene?)
- **Demand rate** on the safety function (how often is it actually called upon to act?)

### IEC 61508 SIL Table (Generic Reference)

IEC 61508 defines four SILs, with quantitative targets differing depending on whether the safety function operates in **low-demand mode** (called upon infrequently, e.g., less than once per year — target expressed as Probability of Failure on Demand, PFD) or **high-demand/continuous mode** (called upon frequently or continuously — target expressed as Probability of Failure per Hour, PFH):

| SIL | PFD (Low Demand) | PFH (High/Continuous Demand, per hour) | Risk Reduction Factor |
| --- | --- | --- | --- |
| SIL 4 | $10^{-5}$ to $<10^{-4}$ | $10^{-9}$ to $<10^{-8}$ | 100,000–10,000 |
| SIL 3 | $10^{-4}$ to $<10^{-3}$ | $10^{-8}$ to $<10^{-7}$ | 10,000–1,000 |
| SIL 2 | $10^{-3}$ to $<10^{-2}$ | $10^{-7}$ to $<10^{-6}$ | 1,000–100 |
| SIL 1 | $10^{-2}$ to $<10^{-1}$ | $10^{-6}$ to $<10^{-5}$ | 100–10 |

**[Unverified]** These numeric bands are drawn from the IEC 61508 standard's general structure; practitioners must consult the specific edition/part of the standard applicable to their jurisdiction and industry sector, since exact boundary values and demand-mode definitions can carry sector-specific interpretive guidance.

Beyond the quantitative target, each SIL mandates increasingly rigorous **qualitative** requirements — for software specifically, IEC 61508-3 prescribes techniques such as: formal specification languages, semi-formal methods, defensive programming, static analysis, structured design and coding standards, and modified condition/decision coverage (MC/DC) in testing, with the mandatory/recommended status of each technique increasing with SIL.

### Domain-Specific Variants

| Standard | Domain | Scheme | Levels |
| --- | --- | --- | --- |
| IEC 61508 | Generic/Process Industry | SIL | SIL 1–4 |
| ISO 26262 | Automotive | ASIL (Automotive SIL) | QM, ASIL A–D |
| DO-178C / ARP4754A | Aerospace (airborne software/systems) | DAL (Design Assurance Level) | DAL E–A |
| IEC 62304 | Medical Device Software | Software Safety Classification | Class A, B, C |
| EN 50128 | Railway Signaling Software | SIL | SIL 0–4 |

**ASIL Determination (ISO 26262)** uses three factors combined via a lookup table rather than a purely numeric risk graph:

- **Severity (S0–S3)** — potential injury severity
- **Exposure (E0–E4)** — probability of the operating situation occurring
- **Controllability (C0–C3)** — ability of the driver/system to avoid the harm

$$\text{ASIL} = f(S, E, C) \quad \text{via ISO 26262 lookup table}$$

**DAL Determination (DO-178C/ARP4754A)** is based directly on the **severity of the failure condition** identified during the aircraft-level Functional Hazard Assessment (FHA), independent of a separate exposure/controllability factor:

| Failure Condition Severity | DAL |
| --- | --- |
| Catastrophic | A |
| Hazardous | B |
| Major | C |
| Minor | D |
| No Safety Effect | E |

### Safety Requirements Allocation Process

Once a SIL/ASIL/DAL is assigned to a top-level safety function, that integrity requirement — along with the functional safety requirement it protects — must be **allocated** down through the system architecture to specific hardware and software elements. This allocation must satisfy two properties:

1. **Sufficiency** — the aggregate integrity of all allocated elements, combined per the actual architecture (series, redundant, voted), must achieve the required top-level SIL.
2. **Traceability** — a documented, auditable chain from system-level hazard/safety-constraint through allocated requirement to verification evidence.

```mermaid
flowchart LR
    Hz[Hazard] --> SC[System Safety Constraint]
    SC --> SF[Safety Function + SIL]
    SF --> AR1[Allocated Req: Sensor Subsystem]
    SF --> AR2[Allocated Req: Software Logic]
    SF --> AR3[Allocated Req: Actuator Subsystem]
    AR1 --> V1[Verification Evidence]
    AR2 --> V2[Verification Evidence]
    AR3 --> V3[Verification Evidence]
```

**SIL Decomposition** — when a single high-SIL safety function is implemented via multiple independent (architecturally and, ideally, causally independent per Common Cause Failure Analysis) elements, the required integrity can sometimes be distributed across those elements at a lower individual SIL each, provided independence is rigorously justified. For example, a SIL 3 requirement might be decomposed into two independent SIL 1 (or SIL 2) elements whose combined failure probability, given genuine independence, satisfies the SIL 3 target. **This decomposition is only valid if the independence assumption is verified**, not merely asserted — making it directly dependent on Common Cause Failure screening and Redundancy/Fault-Tolerant Design Verification techniques.

$$PFD_{combined} = PFD_1 \times PFD_2 \quad \text{(only valid under verified independence)}$$

### Worked Example: Allocation for an AMR Safety-Rated Stop Function

**System-level safety function:** "The AMR shall stop within the calculated safe stopping distance upon detection of a person within the protective field" — determined via risk assessment to require **SIL 2** (moderate severity, moderate exposure, limited controllability by the person at risk).

**Allocation to subsystems:**

| Allocated Element | Requirement | Target Integrity |
| --- | --- | --- |
| Safety-rated LIDAR sensor | Shall detect a person-sized object within the defined protective field with detection probability ≥ target | Contributes to overall SIL 2 budget |
| Safety PLC / Logic Solver | Shall process detection signal and issue Stop command within defined reaction time | Certified to SIL 2 per IEC 61508-2/3 |
| Motor Controller / Brake Actuation | Shall execute Stop command and achieve full stop within calculated distance under worst-case load | Contributes to overall SIL 2 budget |

**Output**

Each row above becomes a distinct, independently verifiable requirement with its own test cases, feeding into an overall safety case that must demonstrate the **combined** architecture (sensor → logic solver → actuator, potentially with the redundancy/diversity techniques from Redundancy and Fault-Tolerant Design Verification) meets the SIL 2 quantitative target, with full traceability back to the originating hazard.

### Common Pitfalls in SIL Allocation

- **SIL inflation without justification** — assigning a higher SIL than the risk assessment supports, which imposes unnecessary process/cost burden without a corresponding safety analysis basis; conversely, **SIL deflation** (under-assigning) is a direct safety-case defect.
- **Treating SIL as a whole-system property** rather than a per-safety-function property, causing inappropriate blanket application of stringent requirements to non-safety-related functions (or, worse, insufficient rigor applied to a specific high-SIL function buried within an otherwise lower-criticality system).
- **Invalid SIL decomposition** — decomposing a high SIL into multiple lower-SIL elements without adequately verifying the independence assumption via Common Cause Failure Analysis, producing an unjustified (and non-compliant) safety case.
- **Traceability gaps** — allocated requirements that cannot be traced back to a specific hazard/safety constraint, or verification evidence that cannot be traced forward to the requirement it is meant to satisfy, both of which are common findings in independent safety assessments and certification audits.

### Conclusion

Safety Requirements Allocation and Safety Integrity Levels together operationalize hazard analysis output into concrete, verifiable engineering obligations: SIL determination (via risk graphs, LOPA, or standard-specific lookup tables such as ISO 26262's ASIL table or DO-178C's DAL-by-severity mapping) sets the required rigor for a given safety function, while requirements allocation distributes that rigor across the system architecture with full bidirectional traceability. The validity of this entire framework depends critically on correctly justifying any SIL decomposition through genuine, verified independence — reinforcing that safety integrity classification cannot be treated as a purely paperwork exercise separate from the underlying reliability and common-cause verification disciplines.

**Related Topics**

- Layer of Protection Analysis (LOPA) and risk graph methodologies in depth
- ISO 26262 ASIL decomposition rules and automotive safety case structure
- DO-178C software level assignment and its relationship to ARP4754A system-level DAL
- Common Cause Failure Analysis as a prerequisite for valid SIL decomposition
- Safety Case construction and Goal Structuring Notation (GSN)
- Requirements traceability matrix design for safety-critical software