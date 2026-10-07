## Integrity Levels and Rigor Allocation


### Definition and Purpose

Integrity levels (also termed Safety Integrity Levels, Design Assurance Levels, or Software Levels depending on the governing standard) are a classification mechanism that assigns a discrete category to a system, subsystem, or requirement based on the consequence of its failure. Rigor allocation is the practice of scaling V&V effort — technique selection, coverage depth, independence requirements, and documentation formality — proportionally to that classification.

The underlying principle is risk-proportionate resource allocation: applying uniform maximum rigor to every component of a system is generally cost-prohibitive, while applying uniform minimal rigor risks under-verifying safety- or mission-critical elements. Integrity-level schemes formalize the decision of *where* to concentrate finite V&V budget.

### Common Integrity Level Schemes by Domain

**Key Points**

| Standard | Domain | Scale | Basis |
| --- | --- | --- | --- |
| DO-178C | Airborne software | DAL E (no effect) → DAL A (catastrophic) | Failure condition severity per ARP4754A/ARP4761 |
| IEC 61508 | General functional safety (E/E/PE systems) | SIL 1 (lowest) → SIL 4 (highest) | Probability of dangerous failure per hour (PFH) or on-demand (PFD) |
| ISO 26262 | Automotive | QM (no ASIL), ASIL A → ASIL D | Severity × Exposure × Controllability |
| IEC 62304 | Medical device software | Class A → Class C | Possibility of injury to patient/operator |
| ISO 10218 / ISO 13849 | Machinery/robotics | PLa → PLe (Performance Level) | Risk graph: severity, frequency, avoidability |
| NASA-STD-8719.13 | Spaceflight software | Software Class A → Class E | Criticality of function to mission/crew safety |

Each scheme uses domain-specific inputs, but all share the same structural pattern: a small number of discrete categories, each mapped to a defined set of process, verification, and independence obligations.

### DAL Determination in DO-178C (Illustrative Detail)

DO-178C does not itself assign DALs to software; failure condition classification is performed at the aircraft/system level per ARP4754A and SAE ARP4761, then the associated DAL is allocated down to the software components implementing that function.

```mermaid
flowchart TD
    A[System Safety Assessment ARP4761] --> B{Failure Condition Severity}
    B -->|Catastrophic| C[DAL A]
    B -->|Hazardous/Severe-Major| D[DAL B]
    B -->|Major| E[DAL C]
    B -->|Minor| F[DAL D]
    B -->|No Safety Effect| G[DAL E]
    C --> H[Software Component Allocation]
    D --> H
    E --> H
    F --> H
    G --> H
```

The severity categories map to consequence definitions: **Catastrophic** (multiple fatalities, typically loss of aircraft), **Hazardous** (serious/fatal injury to a small number of occupants, large reduction in safety margins), **Major** (significant reduction in safety margins, physical distress to occupants), **Minor** (slight reduction in safety margins), and **No Safety Effect**.

### Rigor Scaling: What Changes Across Levels

Integrity level determines *which* V&V techniques are required, not merely *how much* testing is performed. Using DO-178C as the representative example:

**DAL A/B (highest)**

- Structural coverage: Modified Condition/Decision Coverage (MC/DC) required at DAL A
- Independence required between verification and development personnel
- Formal methods or independent low-level requirements-based testing commonly used to supplement MC/DC
- Full traceability: system requirements → software requirements → design → code → test

**DAL C**

- Structural coverage: Decision Coverage (branch coverage) rather than MC/DC
- Independence not universally required for all verification tasks
- Requirements-based testing at low level, but reduced formality on some analyses

**DAL D**

- Structural coverage: Statement Coverage only
- Reduced documentation and traceability obligations

**DAL E**

- No airworthiness-related verification objectives apply; treated as having no safety effect

[Inference] The exact objective counts (DO-178C Table A-1 through A-7 lists specific numbered objectives per DAL, including how many require independence) vary in detail across the standard's annexes; this table structure is well-documented but transcription of exact objective counts should be verified against the current DO-178C text rather than recalled from memory for compliance-critical use.

### Coverage Criteria Hierarchy

Structural code coverage criteria commonly used across integrity-level schemes, from weakest to strongest:

1. **Statement Coverage**: Every executable statement executed at least once.
2. **Decision (Branch) Coverage**: Every decision outcome (true/false) exercised, in addition to statement coverage.
3. **Condition Coverage**: Every Boolean sub-condition within a decision evaluated to both true and false, without regard to overall decision outcome.
4. **Modified Condition/Decision Coverage (MC/DC)**: Every condition shown to independently affect the decision's outcome — each condition is varied while holding all others fixed, and the decision outcome must change.

Example distinguishing Condition Coverage from MC/DC for the decision `(A or B) and C`:

Condition Coverage can be satisfied by two test cases that each toggle every sub-condition (A, B, C) between true and false at some point, even if none of the three ever independently changes the outcome of the whole decision. MC/DC additionally requires that for each of A, B, and C, there exist a pair of test cases where varying only that condition changes the decision's outcome — demonstrating that the condition's polarity is actually load-bearing to the result, which is why MC/DC catches masked logic errors that Condition Coverage misses.

### Independence as a Rigor Dimension

Independence (distinct from organizational IV&V) is frequently one of the parameters that scales with integrity level: at higher levels, the person who writes a test case, or reviews a design, must not be the same person who wrote the corresponding code or design artifact. This is technical/task-level independence, narrower in scope than the organizational IV&V independence, but it operates on the same underlying rationale — that the author of an artifact is a poor verifier of their own blind spots.

### ISO 26262 ASIL Determination (Automotive Example)

ASIL is derived from a risk parameter formula rather than a severity-only lookup, illustrating a different rigor-allocation input model than DO-178C's:

$$ASIL = f(S, E, C)$$

Where:

- $S$ = Severity (S0–S3): potential harm to persons
- $E$ = Exposure (E0–E4): probability of operational situation occurring
- $C$ = Controllability (C0–C3): ability of driver/system to avoid harm

A hazard with high severity, frequent exposure, and low controllability (e.g., unintended full-throttle acceleration during highway driving) yields ASIL D — the strictest category, demanding the highest rigor: redundant architectures, extensive fault injection testing, and formal safety case documentation. A hazard with low severity, rare exposure, and high controllability may be classified QM (Quality Management only — no dedicated ASIL process required), showing that not every automotive software requirement carries dedicated functional-safety rigor.

### Rigor Allocation Within a Single System

A critical and frequently misunderstood point: integrity levels are typically assigned per-function or per-component, not uniformly to an entire system. A flight management system may contain DAL A functions (autopilot control laws) alongside DAL D or E functions (in-flight entertainment interfaces) within the same physical line-replaceable unit, provided adequate **partitioning** (per DO-178C, typically implemented via ARINC 653 or equivalent) demonstrates that lower-DAL software cannot adversely affect higher-DAL software's behavior — the partitioning mechanism itself must then be verified to the higher DAL.

```mermaid
flowchart LR
    subgraph System["Integrated Modular Avionics Platform"]
        A["Autopilot Control Law (DAL A)"]
        B["Flight Data Display (DAL C)"]
        C["Cabin Entertainment Interface (DAL E)"]
        P["Partitioning Kernel (verified to DAL A)"]
    end
    P -.enforces isolation.-> A
    P -.enforces isolation.-> B
    P -.enforces isolation.-> C
```

Without a verified partitioning argument, the entire integrated system would need to be verified to the highest DAL present — a common cost driver that motivates architectural partitioning as a rigor-allocation strategy in its own right.

### Rigor Allocation in Robotics

Robotics standards generally use a **Performance Level (PL)** derived from a risk graph rather than a numeric SIL, though IEC 61508/62061 SIL concepts are also used for programmable electronic safety-related control systems in machinery:

- **Severity of injury** (S1: reversible, S2: irreversible/fatal)
- **Frequency/exposure to hazard** (F1: rare, F2: frequent)
- **Possibility of avoidance** (P1: possible, P2: rarely possible)

These combine via a risk graph to yield PLa (lowest) through PLe (highest), each mapped to required **Category** architectures (per ISO 13849-1: Category B, 1, 2, 3, 4) specifying required redundancy and fault-detection design, plus required diagnostic coverage and Mean Time To Dangerous Failure (MTTFd) targets. A collaborative robot's speed-and-separation monitoring safety function, for example, typically requires PLd/Category 3 — redundant sensing channels with cross-monitoring — while a non-safety-related positioning function on the same robot may require no formal Performance Level at all.

### Common Pitfalls in Integrity-Level Application

- **Uniform over-application**: Assigning the system's highest integrity level to every component regardless of actual function, which is safe but often economically infeasible and can be treated by auditors as evidence the classification process itself was not rigorously performed.
- **Under-classification via functional decomposition gaming**: Artificially splitting a function into smaller pieces to argue each piece individually has lower criticality, which regulators and IV&V reviewers specifically watch for.
- **Static classification without re-assessment**: Failing to re-derive integrity level when a component's role changes (e.g., a monitoring-only function is later given an actuation capability), leaving verification rigor stale relative to actual risk.
- **Coverage-metric-only compliance**: Treating structural coverage percentage as sufficient proof of adequate rigor, when standards require coverage *plus* requirements-based test derivation — 100% MC/DC on tests that do not trace to actual requirements does not satisfy DO-178C intent.

### Related Topics

- DO-178C Objectives Tables and Structural Coverage Analysis (MC/DC in depth)
- ARP4754A / ARP4761 System Safety Assessment Process
- Partitioning and ARINC 653 Integrated Modular Avionics
- ISO 13849-1 Category Architectures and MTTFd Calculation
- Independent Verification and Validation (IV&V) Principles
- Formal Methods as a Rigor-Substitution Technique at Highest Integrity Levels
- Hazard Analysis Techniques (FMEA, FTA) as Integrity-Level Inputs