## Safety Categories and Architectures


### Purpose and Scope

A **safety category** (B, 1, 2, 3, 4) is a structural classification from ISO 13849-1 that describes how a safety-related part of a control system (SRP/CS) is built and how it behaves when a fault occurs. A **safety architecture** is the concrete arrangement of channels, diagnostics, and voting logic that implements a category. In the IEC 62061 / IEC 61508 family, architectures are described by hardware fault tolerance (HFT), voting (for example 1oo2), and diagnostic coverage.

For PLC-based machine safety, these concepts decide:

- Whether a standard PLC, a safety relay, or a certified safety PLC is acceptable for a given safety function.
- How inputs, logic solvers, outputs, and fieldbus links must be wired and diagnosed.
- What evidence is needed to claim a Performance Level (PL) or Safety Integrity Level (SIL).

**Key Points**

- A category describes structure and fault behavior. It does not by itself give a PL.
- The achieved PL is a function of category, MTTFd, DCavg, common cause failure (CCF) measures, and systematic-failure measures.
- The safety category (B–4) is unrelated to the stop category (0, 1, 2) from IEC 60204-1.
- Safety PLCs generally implement a Category 3 or 4 style architecture internally (two processing channels that cross-compare). The external wiring and devices must also meet the claimed architecture.

---

### Standards Landscape

| Standard | Scope | Key Metrics |
| --- | --- | --- |
| ISO 13849-1 (EN ISO 13849-1) | Design principles for safety-related parts of control systems | Categories B, 1, 2, 3, 4; PL a–e; MTTFd; DC; CCF |
| ISO 13849-2 | Validation (fault lists, testing, fault exclusions) | Validation plan, fault injection |
| IEC 62061 (EN IEC 62061) | Functional safety of safety-related control systems for machinery | SIL 1–3; PFH; HFT; SFF; subsystem architectures A–D |
| IEC 61508 | Generic functional safety of E/E/PE systems | SIL 1–4; Route 1H / 2H; HFT; SFF |
| IEC 61131-6 | Functional safety requirements for PLCs | Safety PLC product requirements |
| IEC 61784-3 | Functional safety fieldbus profiles | Black channel, residual error rate |
| IEC 61800-5-2 | Safety functions of adjustable speed drives | STO, SS1, SLS, and others |
| ISO 13850 | Emergency stop function | E-stop design requirements |
| ISO 14119 | Interlocking devices with guards | Guard switch selection and defeat prevention |
| IEC 60204-1 | Electrical equipment of machines | Stop categories 0, 1, 2 |

The EU Machinery Directive 2006/42/EC currently refers to these standards for presumption of conformity. The Machinery Regulation (EU) 2023/1230 is scheduled to apply from 20 January 2027. Verify the edition and harmonization status of every standard before relying on it for conformity.

**Safety Category versus Stop Category**

These two terms are frequently confused.

| Term | Defined By | Meaning |
| --- | --- | --- |
| Safety category (B–4) | ISO 13849-1 | Structural and fault-behavior classification of a safety control |
| Stop category 0 | IEC 60204-1 | Uncontrolled stop: immediate removal of power to actuators |
| Stop category 1 | IEC 60204-1 | Controlled stop with power kept available to stop, then power removed |
| Stop category 2 | IEC 60204-1 | Controlled stop with power left available to the actuators |

---

### Foundational Concepts Refresher

**Performance Level (PL)** is a discrete level (a to e) of a safety function's ability to perform under foreseeable conditions. It is expressed through the average probability of dangerous failure per hour, $PFH_d$.

**Required Performance Level (PLr)** is the PL needed to reduce the risk adequately. It is derived from risk assessment, commonly with the ISO 13849-1 risk graph built from three parameters:

- S: Severity of injury (S1 slight, S2 serious)
- F: Frequency or exposure (F1 seldom, F2 frequent to continuous)
- P: Possibility of avoiding the hazard (P1 possible under specific conditions, P2 scarcely possible)

| S | F | P | PLr |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

**PL, PFHd, and SIL correspondence**

| PL | $PFH_d$ range (1/h) | Approximate SIL |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ | None |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ | 1 |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ | 1 |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ | 2 |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ | 3 |

**MTTFd** is the mean time to dangerous failure of a channel. ISO 13849-1 caps the value used per channel at 100 years.

| MTTFd class | Range per channel |
| --- | --- |
| Low | 3 years ≤ MTTFd < 10 years |
| Medium | 10 years ≤ MTTFd < 30 years |
| High | 30 years ≤ MTTFd ≤ 100 years |

**Diagnostic Coverage (DC)** is the fraction of dangerous failures detected by diagnostics:

$$DC = \frac{\lambda_{DD}}{\lambda_{D}}$$

where $\lambda_{DD}$ is the rate of detected dangerous failures and $\lambda_D$ is the total dangerous failure rate.

| DC class | Range |
| --- | --- |
| None | DC < 60% |
| Low | 60% ≤ DC < 90% |
| Medium | 90% ≤ DC < 99% |
| High | DC ≥ 99% |

**Common Cause Failure (CCF)** is a failure of multiple channels from a single cause, such as an EMC disturbance, a shared power fault, or a design flaw. It limits the benefit of redundancy.

**B10d** is the number of operations after which 10% of a sample of electromechanical components (relays, contactors, pushbuttons, valves) has failed dangerously. It is used to derive MTTFd.

**HFT, SFF, and SIL** (IEC 62061 / IEC 61508 terms):

- HFT = N means N+1 faults can cause loss of the safety function. HFT 1 means one fault is tolerated.
- Safe Failure Fraction:

$$SFF = \frac{\sum\lambda_S + \sum\lambda_{DD}}{\sum\lambda_S + \sum\lambda_{D}}$$



---

### The Five Designated Categories

ISO 13849-1 defines five "designated architectures." They are deliberately simplified reference structures.

| Category | Structure | Fault behavior | DCavg | MTTFd per channel | Max PL (simplified procedure) |
| --- | --- | --- | --- | --- | --- |
| B | Single channel | A fault can cause loss of the safety function | None | Low to medium | b |
| 1 | Single channel, well-tried components | A fault can cause loss, but is much less likely | None | High | c |
| 2 | Single channel plus test equipment | Loss can occur between tests; the test detects it | Low to medium | Low to high | d |
| 3 | Two channels | A single fault does not cause loss; some faults are detected | Low to medium | Low to high | d |
| 4 | Two channels with high diagnostics | A single fault does not cause loss; faults are detected in time so accumulation cannot cause loss | High | High | e |

#### Category B (Basic)

- The control is designed, built, and selected to relevant standards and basic safety principles, and withstands expected influences (vibration, temperature, supply variations).
- It has a single channel with no diagnostics.
- A fault can lead to loss of the safety function.
- Reliability depends on component selection only.
- It is the baseline that all other categories must also satisfy.
- It is used for low-risk functions (PLr a or b).

#### Category 1

- It adds well-tried components and well-tried safety principles to the basic requirements. Examples are positive-opening contacts, over-dimensioning, and fail-safe (de-energize-to-trip) design.
- It has a single channel and high MTTFd.
- A fault can still cause loss of the safety function, but the probability is lower than in Category B.
- Programmable electronic systems and complex electronics (PLCs, microprocessors, ASICs) are not considered equivalent to well-tried components. A standard PLC therefore cannot serve as a Category 1 logic element.
- It is typical for simple electromechanical solutions, such as an E-stop with direct-opening contacts switching a contactor.

#### Category 2

- It has a functional channel (input I, logic L, output O) plus **test equipment (TE)** and an **output of test equipment (OTE)**.
- The safety function is checked at machine start-up and periodically.
- The standard requires the test rate to be at least 100 times the demand rate of the safety function.
- If the test finds a fault, the control initiates a safe state, or gives a warning if that is not possible.
- A fault between tests can cause loss of the safety function.
- The test equipment channel should itself be reliable. The simplified approach expects its MTTFd to be at least half that of the functional channel (verify against the edition in use).

$$f_{test} \ge 100 \cdot f_{demand}$$

**Example:** If the safety function is demanded once per hour ($f_{demand} = 1\,\text{h}^{-1}$), the test must run at least 100 times per hour, which means a test period of 36 s or less. The test period plus the reaction time must also be shorter than the process safety time (the time within which a hazard develops).

#### Category 3

- It has two channels, so a single fault does not cause loss of the safety function.
- Whenever reasonably practicable, a single fault is detected.
- Not all faults need to be detected, so an accumulation of undetected faults can lead to loss of the safety function.
- CCF measures are required (a score of at least 65 points).
- Dual-channel E-stop circuits, dual-channel guard interlocks, and standard dual-contactor outputs without full monitoring typically land here.

#### Category 4

- It has two channels with high diagnostics (DCavg of at least 99%).
- A single fault is detected at or before the next demand on the safety function.
- If detection is impossible, an accumulation of undetected faults must not lead to loss of the safety function.
- MTTFd per channel is high, and CCF measures are required.
- Dynamic test pulses on inputs, force-guided feedback contacts on contactors, and cyclic internal self-tests are the usual means of achieving the required DC.

---

### Designated Architecture Diagrams

The legend for all diagrams is:

- I: input device (sensor, E-stop, light curtain)
- L: logic
- O: output device (contactor, valve, drive STO)
- TE: test equipment
- OTE: output of test equipment

**Categories B and 1**

```mermaid
flowchart LR
    I["I - Input"] --> L["L - Logic"]
    L --> O["O - Output"]
```

**Category 2**

```mermaid
flowchart LR
    I["I - Input"] --> L["L - Logic"]
    L --> O["O - Output"]
    I -. "test" .-> TE["TE - Test equipment"]
    L -. "test" .-> TE
    TE --> OTE["OTE - Output of test equipment"]
    OTE -. "monitors" .-> O
```

**Categories 3 and 4**

```mermaid
flowchart LR
    I1["I1 - Input channel 1"] --> L1["L1 - Logic channel 1"]
    L1 --> O1["O1 - Output channel 1"]
    I2["I2 - Input channel 2"] --> L2["L2 - Logic channel 2"]
    L2 --> O2["O2 - Output channel 2"]
    L1 <-->|"m: cross monitoring"| L2
    I1 -. "m" .-> L2
    I2 -. "m" .-> L1
    O1 -. "m" .-> L1
    O2 -. "m" .-> L2
```

The dotted lines labeled `m` represent monitoring (diagnostic) paths. The difference between Category 3 and 4 is not the drawing but the diagnostic quality: Category 4 demands high DC and detection of a single fault no later than the next demand.

---

### From Category to Performance Level

The simplified procedure of ISO 13849-1 maps category, DCavg, and per-channel MTTFd to an achievable PL.

| MTTFd per channel | Cat B (DC none) | Cat 1 (DC none) | Cat 2 (DC low) | Cat 2 (DC medium) | Cat 3 (DC low) | Cat 3 (DC medium) | Cat 4 (DC high) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Low | a | not covered | a | b | b | c | not covered |
| Medium | b | not covered | b | c | c | d | not covered |
| High | not covered | c | c | d | d | d | e |

"Not covered" means the combination is not an allowed or meaningful basis for the simplified procedure. The simplified table is conservative. Detailed $PFH_d$ values are tabulated in the standard's annex, and the SISTEMA software implements the full calculation.

**Important:** Category alone never determines PL. A Category 3 design with poor MTTFd, or one that fails the CCF score, can fall below its target PL.

---

### Quantification

#### MTTFd of Electromechanical Components

$$MTTF_d = \frac{B10_d}{0.1 \cdot n_{op}}$$



$$n_{op} = \frac{d_{op}\cdot h_{op}\cdot 3600\,\text{s/h}}{t_{cycle}}$$



$$T_{10d} = \frac{B10_d}{n_{op}}$$

Here $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, $t_{cycle}$ is the mean time between operations in seconds, and $T_{10d}$ is the mean time until 10% of components have failed dangerously. The standard limits the mission time to 20 years. If $T_{10d}$ is shorter than that, the component must be replaced at the interval $T_{10d}$.

**Example: Contactor MTTFd**

A force-guided contactor has $B10_d = 1{,}300{,}000$ operations. It operates 220 days per year, 16 h per day, once every 60 s:

$$n_{op} = \frac{220 \cdot 16 \cdot 3600}{60} = 211{,}200\ \text{operations/year}$$



$$MTTF_d = \frac{1{,}300{,}000}{0.1 \cdot 211{,}200} \approx 61.6\ \text{years (High)}$$



$$T_{10d} = \frac{1{,}300{,}000}{211{,}200} \approx 6.2\ \text{years}$$

**Output:** MTTFd is high (61.6 years), but the contactor should be replaced at about 6 years, well before the 20-year mission time. This replacement interval must be written into the maintenance plan.

#### Series Combination of Blocks in One Channel

$$\frac{1}{MTTF_d} = \sum_{i=1}^{N}\frac{1}{MTTF_{d,i}}$$

#### Average Diagnostic Coverage

$$DC_{avg} = \frac{\dfrac{DC_1}{MTTF_{d,1}} + \dfrac{DC_2}{MTTF_{d,2}} + \cdots + \dfrac{DC_N}{MTTF_{d,N}}}{\dfrac{1}{MTTF_{d,1}} + \dfrac{1}{MTTF_{d,2}} + \cdots + \dfrac{1}{MTTF_{d,N}}}$$

**Example: DCavg for One Channel**

| Block | MTTFd (years) | DC |
| --- | --- | --- |
| Input device | 50 | 99% |
| Logic | 100 | 90% |
| Output device | 40 | 99% |

$$DC_{avg} = \frac{\frac{0.99}{50} + \frac{0.90}{100} + \frac{0.99}{40}}{\frac{1}{50} + \frac{1}{100} + \frac{1}{40}} = \frac{0.01980 + 0.00900 + 0.02475}{0.055} \approx 0.974$$



$$MTTF_d = \frac{1}{0.055} \approx 18.2\ \text{years (Medium)}$$

**Output:** $DC_{avg} \approx 97.4\%$ (Medium) and channel MTTFd of 18.2 years (Medium). A Category 4 claim would fail because DCavg is below 99%. Because DCavg is weighted by failure rate, the weakest blocks dominate the result.

#### Symmetrization of Two Different Channels

When two channels have different MTTFd values, the standard defines an equivalent value:

$$MTTF_d = \frac{2}{3}\left(MTTF_{d,C1} + MTTF_{d,C2} - \frac{1}{\frac{1}{MTTF_{d,C1}} + \frac{1}{MTTF_{d,C2}}}\right)$$

For $MTTF_{d,C1} = 60$ years and $MTTF_{d,C2} = 100$ years:

$$MTTF_d = \frac{2}{3}\left(160 - \frac{1}{0.01667 + 0.01}\right) = \frac{2}{3}(160 - 37.5) \approx 81.7\ \text{years}$$

#### Combining Subsystems

For a safety function made of several subsystems in series (for example sensor, safety PLC, and drive), the $PFH_d$ values add:

$$PFH_{d,total} = \sum_i PFH_{d,i}$$

If only PL values are known, ISO 13849-1 provides a conservative combination table based on the lowest PL among the subsystems (PLlow) and the number of subsystems with that PL (Nlow):

| PLlow | Nlow | Resulting PL |
| --- | --- | --- |
| a | > 3 | none |
| a | ≤ 3 | a |
| b | > 2 | a |
| b | ≤ 2 | b |
| c | > 2 | b |
| c | ≤ 2 | c |
| d | > 3 | c |
| d | ≤ 3 | d |
| e | > 3 | d |
| e | ≤ 3 | e |

**Example: Total PFHd of a Safety Function**

The values below are illustrative placeholders. Real values come from manufacturer safety data sheets.

| Subsystem | PFHd (1/h) |
| --- | --- |
| Input (dual-channel E-stop and door switch) | $2.0\times10^{-8}$ |
| Logic (certified safety PLC) | $1.2\times10^{-8}$ |
| Output (two contactors with feedback) | $3.0\times10^{-8}$ |

$$PFH_{d,total} = 2.0\times10^{-8} + 1.2\times10^{-8} + 3.0\times10^{-8} = 6.2\times10^{-8}\ \text{h}^{-1}$$

**Output:** $6.2\times10^{-8}$ falls in the PL e band ($10^{-8}$ to $< 10^{-7}$), provided each subsystem satisfies its own category, CCF, and systematic requirements. [Inference] The exact PFHd of a Category 4 output subsystem read from the standard's annex would be on the order of $10^{-8}$ per hour for a high-MTTFd, high-DC design. Confirm with the annex tables or SISTEMA for the actual numbers.

---

### Common Cause Failure Scoring

For Categories 2, 3, and 4 (multi-channel or monitored designs), the standard requires a CCF score of at least **65 out of 100** points, assessed against the following measures.

| Measure | Maximum points |
| --- | --- |
| Separation / segregation (physical separation of signal paths, creepage and clearance) | 15 |
| Diversity (different technologies, designs, or physical principles) | 20 |
| Design / application / experience (over-voltage and over-current protection, well-tried components) | 20 |
| Assessment / analysis (for example FMEA) | 5 |
| Competence / training of designers | 5 |
| Environmental (EMC and other environmental influences) | 35 (25 EMC, 10 other) |

Points may only be claimed when the measure is actually implemented. Typical measures include separate cable routing for each channel, a mix of normally-open and normally-closed contacts (diversity), and EMC type testing.

---

### IEC 62061 and IEC 61508 Architectures

IEC 62061 expresses reliability with SIL and uses a subsystem approach. A **subsystem** is a part of the system with its own architecture, HFT, SFF, and $PFH_D$.

#### Voting Architectures

The notation MooN means that M out of N channels must operate for the safety function to be performed.

| Architecture | Meaning | HFT | Notes |
| --- | --- | --- | --- |
| 1oo1 | One channel; failure of the channel loses the function | 0 | Simplest |
| 1oo1D | One channel with diagnostics that force a safe state | 0 | Diagnostics need a safe reaction path |
| 1oo2 | Either of two channels can perform the function | 1 | High safety, lower availability |
| 2oo2 | Both channels must agree for the function to run | 0 | High availability; poor safety |
| 2oo3 | Majority voting of three channels | 1 | Safety and availability balanced |
| 1oo2D | Two channels with diagnostics; a detected fault moves to a 1oo1 operating mode on the healthy channel | 1 | Common in safety PLC processors |

In machine safety the safe state is typically "de-energized", so the dangerous failure is failure to de-energize. A 1oo2 structure fits this well, because either channel can remove the hazard.

#### Approximate Mapping of ISO 13849-1 Categories to Voting Architectures

| ISO 13849-1 Category | Closest IEC 62061 / 61508 architecture |
| --- | --- |
| B, 1 | 1oo1 (no diagnostics) |
| 2 | 1oo1D (single channel with test) |
| 3 | 1oo2 (HFT 1, moderate diagnostics) |
| 4 | 1oo2 with high diagnostics (often described as 1oo2D) |

This mapping is conceptual, not a normative equivalence. The two standards have different calculation methods.

#### Architectural Constraints (Route 1H)

The maximum SIL claimable for a subsystem is limited by its HFT and SFF. Type A subsystems are simple, with well-defined failure modes. Type B subsystems are complex (for example microprocessors).

**Type B (complex) subsystems**

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| < 60% | not allowed | SIL 1 | SIL 2 |
| 60% to < 90% | SIL 1 | SIL 2 | SIL 3 |
| 90% to < 99% | SIL 2 | SIL 3 | SIL 4 |
| ≥ 99% | SIL 3 | SIL 4 | SIL 4 |

**Type A (simple) subsystems**

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| < 60% | SIL 1 | SIL 2 | SIL 3 |
| 60% to < 90% | SIL 2 | SIL 3 | SIL 4 |
| ≥ 90% | SIL 3 | SIL 4 | SIL 4 |

IEC 62061 itself limits machinery claims to SIL 3. The SIL claim limit of a subsystem is also bounded by its systematic capability (SC), so the lower of the two applies.

#### IEC 62061 Basic Subsystem Architectures

| Architecture | Description | HFT |
| --- | --- | --- |
| A | 1oo1, no diagnostic function | 0 |
| B | 1oo2, no diagnostic function | 1 |
| C | 1oo1 with diagnostic function | 0 |
| D | 1oo2 with diagnostic function | 1 |

The probability of dangerous failure per hour is calculated from the failure rate $\lambda_D$, the diagnostic coverage, the CCF factor $\beta$, the proof test or lifetime interval $T_1$, and the diagnostic test interval $T_2$.

For architecture A:

$$PFH_D = \lambda_D$$

For architecture D (exact formulation can differ between editions, so verify against the edition in use):

$$PFH_D = (1-\beta)^2\left\{\left[\lambda_{D1}\lambda_{D2}(DC_1+DC_2)\right]\frac{T_2}{2} + \left[\lambda_{D1}\lambda_{D2}(2-DC_1-DC_2)\right]\frac{T_1}{2}\right\} + \beta\,\frac{\lambda_{D1}+\lambda_{D2}}{2}$$

The CCF factor $\beta$ is chosen from a scoring table, typically 10%, 5%, 2%, or 1% for increasing scores (verify exact thresholds in the standard).

**Example: Architecture D Subsystem**

Assume the following values:

- $\lambda_{D1} = \lambda_{D2} = 2.0\times10^{-7}\,\text{h}^{-1}$
- $DC_1 = DC_2 = 0.9$
- $\beta = 0.05$
- $T_1 = 175{,}200$ h (20 years)
- $T_2 = 8$ h

$$PFH_D \approx 0.9025\left\{4\times10^{-14}\cdot1.8\cdot4 + 4\times10^{-14}\cdot0.2\cdot87{,}600\right\} + 0.05\cdot2.0\times10^{-7}$$



$$PFH_D \approx 6.3\times10^{-10} + 1.0\times10^{-8} \approx 1.06\times10^{-8}\ \text{h}^{-1}$$

**Output:** $PFH_D \approx 1.06\times10^{-8}\,\text{h}^{-1}$, within the SIL 3 band. The CCF term $\beta\lambda_D$ contributes about 94% of the total, which shows why CCF measures dominate redundant designs. If SFF is at least 90% for a Type B subsystem with HFT 1, the architectural constraint also permits SIL 3.

---

### Implementing Categories in PLC Safety Systems

#### Why Standard PLCs Are Not Used for Safety Functions

A standard (non-safety) PLC has a single processing channel, limited self-test, and no certified systematic-failure control. It cannot claim Category 3 or 4 on its own. Safety functions on standard PLCs are generally limited to non-safety supervisory roles unless a safety-rated hardware path, a safety relay, or a safety PLC carries the safety function. A hybrid arrangement is common: the standard PLC handles process control and the safety relay or safety PLC independently removes the hazard.

#### Internal Architecture of a Safety PLC

Safety PLCs are typically built as a 1oo2 or 1oo2D structure. Two processing channels run the same or diverse code, cross-compare results, and have independent watchdogs. Each output has two independent switching paths. Details differ per vendor and certification, so consult the manufacturer's safety manual for the architecture, SIL/PL claim, and proof-test intervals.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" role="img">
<title>Dual-Channel Safety PLC Architecture (svg_diagram)</title>
<rect x="0" y="0" width="820" height="440" fill="#ffffff" stroke="#333333" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Dual-Channel Safety PLC Architecture (svg_diagram)</text>
<rect x="20" y="80" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="95" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Safety Input A</text>
<text x="95" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(test pulse 1)</text>
<rect x="20" y="250" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="95" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Safety Input B</text>
<text x="95" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(test pulse 2)</text>
<rect x="300" y="80" width="170" height="60" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="385" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Channel 1 Processor</text>
<text x="385" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Logic + watchdog 1</text>
<rect x="300" y="250" width="170" height="60" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="385" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Channel 2 Processor</text>
<text x="385" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Logic + watchdog 2</text>
<rect x="620" y="80" width="150" height="60" rx="6" fill="#e6f4ea" stroke="#1e7d32" />
<text x="695" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Output Switch 1</text>
<text x="695" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(high-side)</text>
<rect x="620" y="250" width="150" height="60" rx="6" fill="#e6f4ea" stroke="#1e7d32" />
<text x="695" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Output Switch 2</text>
<text x="695" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(low-side)</text>
<rect x="560" y="350" width="210" height="50" rx="6" fill="#fde8e8" stroke="#a61e1e" />
<text x="665" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">K1 + K2 force-guided contactors</text>
<text x="665" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Hazardous power / STO</text>
<line x1="170" y1="110" x2="300" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="170" y1="280" x2="300" y2="280" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="110" x2="620" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="280" x2="620" y2="280" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="385" y1="140" x2="385" y2="250" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="395" y="200" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cross-compare</text>
<line x1="695" y1="310" x2="695" y2="350" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<path d="M770,110 H800 V375 H770" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<path d="M560,385 H385 V310" fill="none" stroke="#a61e1e" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="400" y="378" font-family="Arial, sans-serif" font-size="11" fill="#111111">EDM feedback (series NC contacts)</text>
</svg>

#### Dual-Channel Input Evaluation

Dual-channel devices (E-stops, guard switches) feed two independent inputs. The logic must evaluate three things:

1. **Equivalence or antivalence:** both channels must be in the same state (equivalent, for two NC contacts) or in opposite states (antivalent, for diverse NC and NO contacts).
2. **Discrepancy time:** a short mismatch is tolerated during switching. If it persists, a fault is declared and latched.
3. **Fault reset:** after a fault, both channels must return to the safe state, followed by a deliberate operator reset, before the output is re-enabled.

**Example: Educational Structured Text Model of a Dual-Channel Guard Input**

This code illustrates the logic only. On a certified safety PLC, use the manufacturer's certified safety function blocks inside the safety program (F-program). Do not run logic like this in the standard program for safety purposes.

```iecst
FUNCTION_BLOCK FB_DualChannelGuard
VAR_INPUT
    chA          : BOOL;          // Channel A, TRUE = guard closed (NC contact conducting)
    chB          : BOOL;          // Channel B, TRUE = guard closed
    resetBtn     : BOOL;          // Manual reset pushbutton
    tDiscrepancy : TIME := T#500ms;
END_VAR
VAR_OUTPUT
    safeOut      : BOOL;          // TRUE = enable machine (hazard release permitted)
    faultActive  : BOOL;
    diag         : WORD;
END_VAR
VAR
    tonDisc      : TON;
    rtResetBtn   : R_TRIG;
    bothClosed   : BOOL;
    bothOpen     : BOOL;
    mismatch     : BOOL;
    armed        : BOOL := FALSE; // Set only after both channels were seen open
    latchedFault : BOOL := FALSE;
END_VAR

bothClosed := chA AND chB;
bothOpen   := (NOT chA) AND (NOT chB);
mismatch   := chA XOR chB;

// Discrepancy monitoring
tonDisc(IN := mismatch, PT := tDiscrepancy);
IF tonDisc.Q THEN
    latchedFault := TRUE;
    armed := FALSE;
END_IF;

// Startup and restart check: both channels must be observed open
IF bothOpen THEN
    armed := TRUE;
END_IF;

// Fault reset: both channels open AND a rising edge on reset
rtResetBtn(CLK := resetBtn);
IF latchedFault AND bothOpen AND rtResetBtn.Q THEN
    latchedFault := FALSE;
END_IF;

// Output is de-energized (FALSE) in any doubtful condition
safeOut     := bothClosed AND armed AND (NOT latchedFault);
faultActive := latchedFault;
diag        := SEL(latchedFault, 16#0000, 16#0001);
END_FUNCTION_BLOCK
```

**Output:** If channel A opens while channel B stays closed for longer than 500 ms (for example, a stuck contact), `safeOut` goes FALSE immediately, the discrepancy fault latches, and operation resumes only after both channels are open and the reset button is pressed.

#### External Device Monitoring (EDM) for Outputs

Category 3 and 4 outputs commonly use two contactors in series on the hazardous power path. The NC feedback contacts of both contactors are wired in series back to a safety input. They are force-guided, which means a welded main contact keeps the feedback contact open.

```iecst
FUNCTION_BLOCK FB_EDM
VAR_INPUT
    cmd        : BOOL;            // Request from safety logic: TRUE = energize contactors
    fbClosed   : BOOL;            // Series NC feedback: TRUE = both contactors de-energized
    tFeedback  : TIME := T#300ms; // Maximum allowed feedback time
    resetBtn   : BOOL;
END_VAR
VAR_OUTPUT
    coilCmd    : BOOL;            // Output to contactor coils
    edmFault   : BOOL;
END_VAR
VAR
    tonFb      : TON;
    rtCmd      : R_TRIG;
    rtReset    : R_TRIG;
END_VAR

rtCmd(CLK := cmd);
rtReset(CLK := resetBtn);

// Before energizing, feedback must show both contactors released
IF rtCmd.Q AND (NOT fbClosed) THEN
    edmFault := TRUE;
END_IF;

// After a command change, feedback must settle within tFeedback
tonFb(IN := (cmd = fbClosed), PT := tFeedback);
IF tonFb.Q THEN
    edmFault := TRUE;
END_IF;

IF edmFault AND (NOT cmd) AND fbClosed AND rtReset.Q THEN
    edmFault := FALSE;
END_IF;

coilCmd := cmd AND (NOT edmFault);
END_FUNCTION_BLOCK
```

When `cmd` is TRUE the contactors should pull in and the feedback should open, so `cmd = fbClosed` indicates a mismatch. When `cmd` is FALSE they should release and the feedback should close, so the same expression again detects a mismatch.

This feedback gives the output subsystem its high diagnostic coverage (typically claimed as 99% for monitoring of contactors with mechanically linked contacts), which is what lifts a dual-contactor output from Category 3 toward Category 4.

#### PLCopen Safety Function Blocks

Many vendors expose PLCopen Safety function blocks (the names and port details vary by vendor, so check the product library). A typical interlock chain looks like this:

```iecst
// Names are representative of the PLCopen Safety function block set.
fbEStop(
    Activate    := TRUE,
    S_EStopIn   := xEStop_Safe,       // Safe input pair, already evaluated
    S_StartReset:= FALSE,
    S_AutoReset := FALSE,
    Reset       := xResetPB);

fbGuard(
    Activate        := TRUE,
    S_GuardSwitch1  := xDoorCh1,
    S_GuardSwitch2  := xDoorCh2,
    DiscrepancyTime := T#500ms,
    S_StartReset    := FALSE,
    S_AutoReset     := FALSE,
    Reset           := xResetPB);

xSafeEnable := fbEStop.S_EStopOut AND fbGuard.S_GuardMonitoring;

fbEDM(
    Activate     := TRUE,
    S_OutControl := xSafeEnable,
    S_EDM1       := xK1_Feedback,
    S_EDM2       := xK2_Feedback,
    MonitoringTime := T#300ms,
    S_StartReset := FALSE,
    Reset        := xResetPB);

qContactors := fbEDM.S_EDM_Out;
```

Each block has DiagCode and Error outputs. Route them to the standard program for HMI diagnostics. The diagnostics themselves are non-safety information.

#### Safety Communication: The Black Channel Principle

For safety signals over a fieldbus, the transport network is treated as a "black channel" with no safety claims. The safety layer in each endpoint (PROFIsafe, CIP Safety, Fail Safe over EtherCAT, openSAFETY) adds consecutive numbering, time expectation, connection authentication, and a CRC. These detect corruption, repetition, loss, insertion, delay, and masquerade. The safety communication layer's residual error rate counts toward the subsystem's PFHd, and the vendor's data sheet gives the maximum share it may consume.

#### Typical Category Realizations in PLC Applications

| Safety function | Typical implementation | Typical category |
| --- | --- | --- |
| E-stop via safety relay (single NC, direct-opening contacts) | Direct-opening contacts, well-tried principles | 1 |
| Periodic test of a guard sensor by the PLC | Standard PLC test routine plus independent shutdown path | 2 |
| Dual-channel E-stop to safety relay | Two NC contacts, two contactors, EDM feedback | 3 or 4 |
| Light curtain (Type 4) to safety PLC with OSSD outputs | Dynamic OSSD self-testing, dual-channel inputs | 4 |
| Drive STO through safety PLC and dual-channel STO inputs | Two independent shutdown paths with drive self-tests | 3 or 4 (see drive data sheet) |

---

### Selecting a Category

Select the category as part of the PL design loop, not before it:

```mermaid
flowchart TD
    A["Risk assessment: determine PLr per safety function"] --> B["Choose target architecture and category"]
    B --> C["Select components and gather B10d, MTTFd, PFHd data"]
    C --> D["Estimate DC and apply CCF measures"]
    D --> E{"Calculated PL >= PLr?"}
    E -- "No" --> F["Improve: add channel, diagnostics, better components, or CCF measures"]
    F --> C
    E -- "Yes" --> G["Software and systematic failure measures"]
    G --> H["Validation per ISO 13849-2 and fault injection tests"]
    H --> I["Document and release with maintenance intervals"]
```

**Typical starting points (guidance, not rules):**

| PLr | Typical category choices |
| --- | --- |
| a | B, 1, 2 |
| b | B (medium MTTFd), 1, 2, 3 |
| c | 1 (mechanical only), 2, 3 |
| d | 2 (with high MTTFd and medium DC), 3 |
| e | 4 |

---

### Software and Systematic Failures

Hardware metrics alone do not support a PL claim. For programmable devices the standard also requires measures against systematic faults:

- **Embedded safety software (SRESW)** in certified safety PLC firmware is covered by the product certification.
- **Application safety software (SRASW)** written by the machine builder must follow a defined lifecycle. Typical elements are a V-model, a specification, modular design, use of certified function blocks, code review, and functional testing.
- Use limited variability languages (ladder, function block diagram) with the vendor's safety instruction set. Avoid unrestricted constructs where a restricted language is defined.
- Control access to safety parameters and the safety program with passwords and checksums. Record the program signature in the validation report.
- Handle changes by re-validation of the affected safety functions, not by informal edits.

---

### Validation and Fault Injection

ISO 13849-2 requires validation by analysis and testing. Fault lists in the standard define which faults to consider (open circuit, short circuit between conductors, stuck-at, welded contacts) and which faults may be excluded with justification (for example short circuits between conductors inside a suitably protected enclosure).

**Example: Fault Injection Matrix for a Dual-Channel E-Stop to Safety PLC to Two Contactors**

| Injected fault | Expected result |
| --- | --- |
| Open circuit on input channel A | Safe state; diagnostic fault logged; restart inhibited |
| Input channel A stuck high (shorted to supply) | Channel B still opens on actuation, so the function is preserved; the fault is detected by discrepancy at the next actuation or earlier with test pulses (Category 4 expectation) |
| Cross-short between channel A and channel B | Detected by test pulses or distinct pulse patterns; without them the fault may remain hidden (acceptable in Category 3 only if accumulation risk is covered) |
| Contactor K1 welded | K2 still removes power; EDM feedback stays open and prevents restart |
| K1 coil open | K2 provides the function; the EDM time-out reveals the fault |
| Loss of safety supply (24 V) | Outputs de-energized |
| Safety PLC channel 2 forced to differ | Cross-compare mismatch; module faults to the safe state |

Record each test with the date, tester, expected result, and observed result. Re-run affected tests after any hardware or software change. Behavior may vary by product and firmware version, so confirm against the safety manual of the exact device.

---

### Regional Notes

| Region / Standard | Notes |
| --- | --- |
| EU (Machinery Directive / Regulation) | EN ISO 13849-1 and EN IEC 62061 are the principal harmonized standards for safety control systems. Check edition and listing status. |
| North America (ANSI/RIA R15.06, ANSI B11.19, CSA Z432) | Older "control reliable" terminology (simple, single channel, single channel monitored, control reliable) maps approximately to Categories B/1, 1/2, 2, and 3/4. The mapping is approximate and not legally identical. |
| Robots (ISO 10218-1) | Historically required PL d with Category 3 for safety-related control functions unless the risk assessment justifies otherwise. Check the current edition. |

---

### Common Mistakes and Best Practices

**Common Mistakes**

- Treating the category as the PL. A Category 3 design can still miss PL d if MTTFd, DC, or CCF is inadequate.
- Confusing safety category (B–4) with stop category (0–2).
- Claiming Category 1 for a design that uses a PLC or other complex electronics as the logic element.
- Using the default 100-year MTTFd cap without checking that component replacement at $T_{10d}$ is actually scheduled.
- Wiring two channels in the same multicore cable without a CCF justification (separation points lost, and short circuits between channels become credible).
- Omitting EDM feedback and then claiming Category 4 diagnostics.
- Running safety logic in the standard program of a non-safety CPU.
- Forgetting that an auto-reset can defeat the restart-prevention requirement.

**Best Practices**

- Start from the risk assessment and set PLr per safety function, not per machine.
- Prefer certified safety components with published PFHd, B10d, and DC data.
- Use dynamic test pulses and force-guided feedback to reach high DC cheaply.
- Document every assumption (operation frequency, mission time, ambient conditions).
- Use SISTEMA or equivalent tooling to avoid arithmetic errors, and archive the project files.
- Plan proof tests and replacement intervals from $T_{10d}$ and the vendor's proof-test data.
- Re-validate after any change to the safety circuit, parameters, or program.

---

**Key Points**

- Categories B, 1, 2, 3, and 4 describe structure and fault behavior: single channel (B, 1), single channel with test (2), and dual channel (3, 4).
- PL results from category, MTTFd, DCavg, CCF, and systematic measures together.
- Category 2 needs a test rate of at least 100 times the demand rate, and a reaction fast enough for the process safety time.
- Category 3 tolerates a single fault. Category 4 also requires fault detection in time so that accumulated faults cannot defeat the function.
- IEC 62061 expresses the same ideas with SIL, HFT, SFF, voting architectures (1oo1, 1oo2, 1oo2D), and subsystem architectures A–D.
- The CCF factor often dominates the PFH of redundant subsystems.
- Safety PLCs implement a redundant, cross-checked structure internally. The external wiring, sensors, actuators, and software must also meet the claimed category.

**Conclusion**

Safety categories and architectures give a common vocabulary for designing and proving safety control systems. A designer who understands the structural meaning of each category, the quantitative roles of MTTFd, DC, and CCF, and the way these map into IEC 62061 subsystem architectures can choose the right PLC-based solution, justify the claimed PL or SIL, and validate it with documented fault-injection evidence.

**Related Topics**

- Risk assessment and PLr determination (ISO 12100, ISO 13849-1 risk graph)
- SISTEMA software workflow for PL calculation
- Safety PLC hardware and certification (IEC 61131-6, IEC 61508)
- Safety function blocks and PLCopen Safety programming
- Safety-related application software lifecycle (SRASW, V-model)
- Safety fieldbuses and the black channel (PROFIsafe, CIP Safety, FSoE)
- Safe drive functions (STO, SS1, SLS per IEC 61800-5-2)
- Emergency stop design (ISO 13850) and interlocking devices (ISO 14119)
- Safeguard positioning and safety distances (ISO 13855)
- Validation and verification planning (ISO 13849-2)
- Proof testing, maintenance intervals, and component replacement planning