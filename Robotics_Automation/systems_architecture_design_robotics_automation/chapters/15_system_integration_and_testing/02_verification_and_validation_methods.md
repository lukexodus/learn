## Verification and validation methods


### Overview

Verification and validation (V&V) are complementary quality assurance disciplines that answer two distinct questions about a system: verification asks "was the system built correctly, according to its specifications?" while validation asks "was the correct system built, meeting the actual needs of its intended use?" Together, V&V provide the structured evidence base that a system—whether a robotic work cell, a control algorithm, or a full production line—performs as intended and as required before it is placed into operational service.

### Core Distinction: Verification vs Validation

| Attribute | Verification | Validation |
| --- | --- | --- |
| Guiding question | "Are we building the product right?" | "Are we building the right product?" |
| Reference point | Design specifications, requirements documents | User needs, intended operational use, real-world conditions |
| Typical timing | Throughout development, at each design stage | Often later stage, using the actual or representative final system |
| Example activity | Code review confirming a function matches its design spec | User acceptance testing confirming the system solves the intended operational problem |

[Confirmed] A system can pass verification (correctly implementing its written specifications) while still failing validation, if the specifications themselves did not accurately capture the actual operational need—illustrating why both activities are considered necessary and distinct rather than redundant.

### Verification Methods

| Method | Description | Typical Application |
| --- | --- | --- |
| Inspection | Visual/manual examination of a design, document, or physical item against requirements, without operating the system | Reviewing wiring diagrams against electrical specifications |
| Analysis | Mathematical or simulation-based evaluation to confirm a design meets requirements without physical testing | Structural load calculations, control loop stability analysis |
| Demonstration | Operating the system under specific conditions to show it performs a function, typically without detailed data collection | Showing an E-stop halts a robot cell |
| Test | Operating the system under controlled conditions with instrumented measurement to confirm quantitative requirements are met | Measuring robot repeatability against a specified tolerance using calibrated equipment |

[Confirmed] These four verification methods—commonly abbreviated as IADT (Inspection, Analysis, Demonstration, Test)—are widely used in systems engineering to categorize how a specific requirement will be verified, with the appropriate method selected based on the nature of the requirement (e.g., a quantitative performance requirement generally requires Test, while a qualitative usability requirement might be verified by Demonstration).

#### Requirement-to-Verification-Method Mapping (Example)

| Requirement | Verification Method | Rationale |
| --- | --- | --- |
| Robot repeatability ≤ 0.1mm | Test | Requires precise quantitative measurement |
| System complies with wiring diagram | Inspection | Visual/documentary comparison sufficient |
| Control loop remains stable under specified disturbance | Analysis | Can be evaluated via simulation/mathematical modeling before physical build |
| Operator can access E-stop within 2 seconds from any station location | Demonstration | Qualitative confirmation of physical accessibility |

### Validation Methods

**Key Points**

- [Confirmed] Validation is generally conducted against the actual intended operating environment and use cases, as opposed to verification's focus on specification compliance, and often involves the actual end users or operational stakeholders rather than only the development/engineering team.
- **User Acceptance Testing (UAT)**: The intended end users (operators, maintenance staff, quality personnel) exercise the system under realistic operating scenarios to confirm it meets their actual operational needs.
- **Operational validation**: Running the system under real production conditions (potentially including edge cases, varying material lots, shift changes) over an extended period to confirm sustained performance, beyond what a short-duration acceptance test can reveal.

#### Verification and Validation in the Development Lifecycle

```mermaid
flowchart TD
    A[Requirements Definition] --> B[Design]
    B --> C[Implementation]
    C --> D[Unit/Component Verification]
    D --> E[Integration Verification]
    E --> F[System Verification<br/>against specifications]
    F --> G[Validation<br/>against user needs/operational use]
    G --> H{Meets both<br/>verification and validation criteria?}
    H -->|Yes| I[System accepted for operation]
    H -->|No, verification fails| B
    H -->|No, validation fails| A
```

[Inference] A validation failure (the system correctly meets its written specifications but does not satisfy the actual operational need) generally requires revisiting the requirements definition stage rather than only the design or implementation, since the root cause lies in an incomplete or incorrect specification of user needs—this traces back to a different point in the lifecycle than a verification failure, which typically indicates a design or implementation defect relative to already-correct requirements.

### Factory Acceptance Testing (FAT) and Site Acceptance Testing (SAT)

| Test Stage | Location | Purpose |
| --- | --- | --- |
| Factory Acceptance Test (FAT) | Equipment builder's facility | Verify equipment/system functionality before shipment, typically against contractual specifications |
| Site Acceptance Test (SAT) | Final installation site | Validate system performance in its actual operating environment, including site-specific factors not present at the builder's facility |

[Confirmed] FAT is generally considered primarily a verification activity (confirming the system meets its specified functional and performance requirements as built), while SAT incorporates both remaining verification elements and validation elements (confirming the system performs correctly under actual site conditions and meets the operational needs of end users at the final installation), since certain environmental, integration, and usability factors cannot be fully assessed until the system is installed in its final context.

### Requirements Traceability

**Key Points**

- A Requirements Traceability Matrix (RTM) links each individual requirement to its corresponding design element, verification method, and specific test case, providing documented evidence that every requirement has been addressed and verified.
- [Confirmed] Traceability is particularly emphasized in safety-critical or regulated industries (aerospace, medical device, automotive functional safety), where demonstrating complete requirement coverage is often a formal compliance obligation, not merely a project management convenience.

#### Requirements Traceability Matrix (Example Structure)

| Requirement ID | Requirement Description | Design Reference | Verification Method | Test Case ID | Status |
| --- | --- | --- | --- | --- | --- |
| REQ-014 | Robot cell cycle time ≤ 12 seconds | Cell design spec §4.2 | Test | TC-014 | Pass |
| REQ-022 | E-stop halts all motion within 500ms | Safety design spec §2.1 | Test | TC-022 | Pass |
| REQ-035 | HMI displays fault codes in operator's local language | UI design spec §3.4 | Demonstration | TC-035 | Not tested |

### Model-Based Verification Techniques

- **Simulation-based verification**: Uses a simulated model of the system (control logic, mechanical dynamics, or both) to verify behavior against requirements before physical implementation, as discussed in relation to hardware/software-in-the-loop testing.
- **Formal verification**: Mathematical proof techniques (e.g., model checking) that exhaustively verify certain properties of a system's logic (such as the absence of deadlock states in a control sequence) hold under all possible input conditions, rather than only the specific conditions exercised by test cases.

[Inference] Formal verification methods are generally applied selectively to safety-critical or highly complex logic (such as verifying a state machine has no unreachable or deadlock states) rather than to an entire system, since exhaustive formal proof techniques can be computationally expensive and are most justified where the cost of an undetected logic error is very high—this reflects a general engineering practice of applying more rigorous (and more resource-intensive) verification methods proportionally to risk, rather than uniformly across an entire system.

### Independent Verification and Validation (IV&V)

[Confirmed] Independent Verification and Validation refers to the practice of having V&V activities performed by a team or organization independent from the original system designers/developers, intended to reduce the risk that the same assumptions, blind spots, or biases present during design are carried over uncritically into the verification process—this is a commonly cited rationale in systems engineering literature, particularly for safety-critical or high-consequence systems, for why IV&V is sometimes mandated by industry standards or regulatory bodies rather than left to the developing organization's internal judgment alone.

### V&V Documentation and Evidence Package

| Document | Purpose |
| --- | --- |
| Verification & Validation Plan | Defines overall V&V strategy, scope, methods, and responsibilities |
| Requirements Traceability Matrix | Links requirements to verification/validation evidence |
| Test procedures | Step-by-step instructions for executing each verification/validation test |
| Test reports/results | Documented outcomes of executed tests, including any deviations |
| Non-conformance reports | Documents any failed verification/validation activity and its resolution |

### Common Pitfalls in V&V Practice

- **Conflating verification with validation**: Treating a successful verification test (specification compliance) as sufficient evidence of overall system acceptability, without separately confirming the specifications themselves correctly captured actual operational needs.
- **Incomplete traceability**: [Inference] Requirements added or modified late in a project (e.g., during design reviews or change requests) are sometimes not fully propagated into the traceability matrix and corresponding test plan, resulting in gaps in verification coverage that may not be discovered until later-stage testing or, in the worst case, after deployment—maintaining disciplined change management practice that updates the RTM whenever requirements change is a commonly recommended mitigation, though the practical rigor applied varies by project scale and organizational maturity.
- **Testing only nominal/expected conditions**: Focusing validation scenarios only on typical operating conditions while neglecting edge cases, fault conditions, or unusual but plausible operational scenarios that a real production environment will eventually present.

**Related Topics**

- Integration test planning (a specific verification activity within the broader V&V framework)
- Functional safety standards (ISO 13849, IEC 61508) and their formal V&V documentation requirements
- Manufacturing Execution Systems (MES) integration testing and validation
- Requirements engineering and systems engineering methodology
- Quality assurance automation (automated verification of production output as an ongoing operational V&V activity)