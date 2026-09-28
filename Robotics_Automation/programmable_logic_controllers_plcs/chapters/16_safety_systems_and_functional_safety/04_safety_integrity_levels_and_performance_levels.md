## Safety Integrity Levels and Performance Levels


### Overview

Safety Integrity Level (SIL) and Performance Level (PL) are quantitative and qualitative classification schemes used to specify and verify the reliability of safety functions. SIL originates from the process industry standards IEC 61508 (generic) and IEC 61511 (process sector-specific), while PL originates from the machinery safety standard ISO 13849-1. Both frameworks address the same underlying engineering question — how reliably must a given safety function perform — but use different metrics, calculation methods, and terminology, and are applied in different industry contexts.

### Why Safety Functions Require a Quantified Target

**Key Points**

- No safety device or system achieves perfect, zero-failure reliability — sensors drift or fail, logic solvers experience internal faults, and final elements (valves, contactors) can stick or fail to actuate.
- SIL and PL frameworks exist to formally quantify how much risk reduction a given safety function must provide, and then to verify, through calculation and architectural requirements, that the actual implemented hardware achieves that target.
- [Inference] Without such a framework, safety system design would rely on informal judgment about "how safe is safe enough," which does not provide the auditable, quantitative basis regulators, insurers, and engineering review processes generally require for safety-critical systems.

### Safety Integrity Level (SIL) — IEC 61508 / IEC 61511

**Probability of Failure on Demand (PFD)**

For safety functions that operate in **low-demand mode** (the function is invoked infrequently, typically less than once per year), SIL is defined by the average Probability of Failure on Demand, $PFD_{avg}$:

| SIL | $PFD_{avg}$ Range | Risk Reduction Factor (RRF) |
| --- | --- | --- |
| SIL 1 | $10^{-2}$ to $10^{-1}$ | 10 to 100 |
| SIL 2 | $10^{-3}$ to $10^{-2}$ | 100 to 1,000 |
| SIL 3 | $10^{-4}$ to $10^{-3}$ | 1,000 to 10,000 |
| SIL 4 | $10^{-5}$ to $10^{-4}$ | 10,000 to 100,000 |

$$RRF = \frac{1}{PFD_{avg}}$$

**Key Points**

- **Risk Reduction Factor** expresses how much the safety function reduces the likelihood of the hazardous event compared to having no safety function at all — a SIL 2 function providing an RRF of 100 to 1,000 means the hazard likelihood is reduced by that factor when the safety function is present and functioning correctly.
- [Confirmed] SIL 4 is rarely applied in the process industries in practice, since achieving and verifying such low failure probabilities typically demands architectures and testing regimes that are difficult to justify economically outside of extremely high-consequence applications; most process safety functions target SIL 1 through SIL 3.
- For **high-demand or continuous mode** functions (invoked more than once per year), SIL is instead defined by Probability of Failure per Hour ($PFH$), expressed in failures per hour rather than as a dimensionless probability per demand.

**Determining Required SIL**

**Key Points**

- The required SIL for a given safety instrumented function is typically determined through a formal hazard and risk analysis, commonly **Layer of Protection Analysis (LOPA)**, which considers the initiating event frequency, the consequence severity, and the risk reduction already provided by other independent protection layers.
- [Inference] LOPA produces the required SIL as an output of a documented, semi-quantitative risk calculation rather than an arbitrary engineering choice, which is why SIL determination is typically treated as a distinct, auditable step preceding safety system design rather than a decision made informally by the control system designer.

```mermaid
flowchart TD
    A[Identify Hazard Scenario] --> B[Determine Initiating Event Frequency]
    B --> C[Assess Consequence Severity]
    C --> D[Credit Independent Protection Layers]
    D --> E[Calculate Required Risk Reduction]
    E --> F[Assign Required SIL to Safety Instrumented Function]
```

**Achieving the Target SIL**

**Key Points**

- The overall SIL achieved by a Safety Instrumented Function (SIF) depends on the combined $PFD_{avg}$ of every component in the safety loop — sensor(s), logic solver, and final element(s) — added together, since each component contributes its own independent failure probability to the overall loop.

$$PFD_{loop} \approx PFD_{sensor} + PFD_{logic\ solver} + PFD_{final\ element}$$

- Achieving a target SIL generally requires both sufficiently reliable individual components (with known, certified failure rate data) and, for higher SILs, architectural redundancy (introduced under safety PLCs, e.g., 1oo2 or 2oo3 voting) to reduce the probability that a single component failure defeats the entire function.
- **Proof testing**: Periodic manual testing of safety function components (particularly final elements like shutdown valves, which may not be exercised during normal operation) is required to detect failures that would otherwise remain hidden until an actual demand occurs — proof test interval is itself a key input to the $PFD_{avg}$ calculation, since a longer interval between tests generally increases the calculated average probability of a hidden failure being present at any given time.

### Systematic Capability and Hardware Fault Tolerance

**Key Points**

- IEC 61508 SIL certification addresses not only random hardware failure probability (the PFD calculation above) but also **systematic capability** — confidence that the device's design and development process (software engineering rigor, design review, testing) is unlikely to contain systematic design faults that could cause it to fail in a common, correlated way not captured by simple random-failure statistics.
- **Hardware Fault Tolerance (HFT)**: The number of faults a subsystem can sustain while still performing its safety function; combined with the proportion of "safe failures" a device experiences (Safe Failure Fraction, SFF), HFT requirements constrain which architectures are permitted at a given SIL for a given device type.

### Performance Level (PL) — ISO 13849-1

**Concept**

ISO 13849-1, used predominantly in machinery safety (as opposed to process safety), defines **Performance Level (PL)**, a discrete scale from PL a (lowest) to PL e (highest), corresponding to the average probability of a dangerous failure per hour.

| Performance Level | Average Probability of Dangerous Failure per Hour |
| --- | --- |
| PL a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| PL b | $\geq 3\times10^{-6}$ to $< 10^{-5}$ |
| PL c | $\geq 10^{-6}$ to $< 3\times10^{-6}$ |
| PL d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| PL e | $\geq 10^{-8}$ to $< 10^{-7}$ |

**Key Points**

- PL is determined through a combination of **Category** (the architectural structure — B, 1, 2, 3, 4, as introduced under emergency stop circuit design), Mean Time To Dangerous Failure (MTTF_d) of individual components, Diagnostic Coverage (DCavg), and Common Cause Failure (CCF) considerations.
- [Inference] Category alone does not determine PL — a Category 3 (redundant) architecture built from components with poor individual reliability could still fail to achieve a high PL, illustrating that PL determination requires the combined assessment of architecture, component reliability, and diagnostics rather than architecture in isolation.
- **Required Performance Level (PLr)**: Similar in purpose to a LOPA-derived required SIL, PLr for a given machine safety function is determined through a risk assessment (per ISO 12100 and the risk graph or similar method in ISO 13849-1) considering severity of injury, frequency/duration of exposure, and possibility of avoiding the hazard.

```mermaid
flowchart LR
    Severity[Injury Severity] --> RiskGraph[ISO 13849-1 Risk Graph]
    Frequency[Exposure Frequency/Duration] --> RiskGraph
    Avoidance[Possibility of Avoidance] --> RiskGraph
    RiskGraph --> PLr[Required Performance Level PLr]
```

### Comparing SIL and PL

| Characteristic | SIL (IEC 61508/61511) | PL (ISO 13849-1) |
| --- | --- | --- |
| Primary industry context | Process industries (chemical, oil & gas, power) | Machinery safety (manufacturing equipment) |
| Metric | $PFD_{avg}$ (low demand) or $PFH$ (high demand) | Average probability of dangerous failure per hour |
| Scale | SIL 1 to SIL 4 | PL a to PL e |
| Key architectural input | Voting architecture (1oo1, 1oo2, 2oo3, etc.), HFT | Category (B, 1, 2, 3, 4) |
| Typical determination method | LOPA or similar quantitative risk analysis | Risk graph per ISO 13849-1, considering severity/exposure/avoidance |

**Key Points**

- [Inference] Despite differing terminology and calculation methods, SIL and PL address the same underlying engineering concern, and rough correspondence tables between SIL and PL levels are sometimes published (e.g., relating PL d to approximately SIL 2 territory) for cross-reference purposes; however, because the underlying calculation methods and architectural assumptions differ, such correspondence should be treated as an approximate reference rather than a precise, interchangeable equivalence.
- A given piece of physical equipment (a safety PLC, a safety relay, a light curtain) is commonly certified against both frameworks by its manufacturer, since machinery builders may need PL compliance while process safety integrators need SIL compliance for functionally similar hardware.

### Verification and Ongoing Compliance

**Key Points**

- Achieving a target SIL or PL is not solely a hardware selection exercise — it requires a complete engineered safety function, including correct application, wiring, proof-test intervals, and — for SIL — documented compliance with the full IEC 61508/61511 safety lifecycle (hazard analysis, safety requirements specification, design, verification, and ongoing management of change).
- **Functional Safety Assessment (FSA)**: An independent review, often performed at multiple stages of a project, verifying that the safety lifecycle has been correctly followed and that the achieved SIL/PL genuinely matches the required target.
- [Inference] Because proof testing, maintenance practices, and management of change over the operational life of a facility all affect whether the originally certified/calculated SIL or PL continues to be actually achieved in practice, ongoing functional safety management is generally considered as important to real-world safety performance as the initial design calculation.

### Practical Example: Simplified PFD Loop Calculation

```text
// Illustrative only - simplified, not a substitute for a full IEC 61508 PFD calculation
PFD_sensor := 0.005;        // e.g., pressure transmitter
PFD_logic_solver := 0.001;  // e.g., certified safety PLC
PFD_final_element := 0.008; // e.g., shutdown valve with actuator

PFD_loop := PFD_sensor + PFD_logic_solver + PFD_final_element;
// PFD_loop = 0.014 -> approximately SIL 1 territory (within 10^-2 to 10^-1 range... 
// actual value here falls near the SIL 1/SIL 2 boundary and would require
// full calculation per IEC 61508 methodology, including common cause factors,
// to assign a certified SIL claim)
```

[Inference] This simplified additive example omits several factors required in a rigorous IEC 61508 calculation (proof test interval effects, common cause failure factors between redundant channels, diagnostic coverage), and is presented only to illustrate the general concept that loop PFD is a function of every component's individual contribution.

**Next Steps**

- Layer of Protection Analysis (LOPA) methodology in detail
- IEC 61508/61511 full safety lifecycle stages and documentation requirements
- ISO 13849-1 Category and Diagnostic Coverage determination in depth
- Common Cause Failure (CCF) analysis and beta-factor methodology
- Proof testing strategies and their effect on calculated PFD over the safety function's operational life