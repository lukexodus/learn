## Performance Level and Safety Integrity Level


### Definition and Scope

**Performance Level (PL)** and **Safety Integrity Level (SIL)** are discrete classes that express how reliably a **safety function** must perform its task of reducing risk. Both are used to specify the required reliability of the safety-related part of a machine's control system and to demonstrate that the implemented design achieves it.

| Metric | Defined In | Scale | Typical Origin |
| --- | --- | --- | --- |
| **Performance Level (PL)** | ISO 13849-1 | a, b, c, d, e (e is the highest) | Machinery sector, technology-neutral (electrical, hydraulic, pneumatic, mechanical) |
| **Safety Integrity Level (SIL)** | IEC 62061, IEC 61508 | 1, 2, 3 for machinery (IEC 61508 also defines 4) | Generic functional safety, adapted to machinery |

A **Programmable Logic Controller (PLC)** executes a cyclic scan (read inputs, execute logic, write outputs). A standard PLC gives no guaranteed behavior under internal faults, so it cannot be the sole means of performing a safety function. A **safety PLC** is a certified controller with redundant processing, self-diagnostics, and a restricted programming environment, so it can execute safety functions up to a stated PL or SIL. PL and SIL are the vocabulary used to specify, select, and prove such a controller and the sensors and actuators around it.

**Key Points**

- PL and SIL are assigned **per safety function**, not per machine, per PLC, or per component. A single machine usually has many safety functions with different levels.
- Each level is a **requirement** first (derived from risk assessment) and an **achieved value** second (derived from the design). The achieved value must be greater than or equal to the required value.
- Both metrics are anchored to the same physical quantity: the **average probability of a dangerous failure per hour**, written $PFH_d$ in ISO 13849-1 and $PFH_D$ in IEC 62061.
- A numeric $PFH$ in the right band is **necessary but not sufficient**. Architecture, diagnostics, common cause failures, systematic capability, and software practices also constrain the claimable level.
- Edition matters. ISO 13849-1 was revised in 2023 and IEC 62061 in 2021, and details differ from earlier editions. Confirm the edition cited by your regulator, customer, or Type C standard.
- This material is a technical reference, not legal advice. Compliance depends on jurisdiction and the judgment of a competent safety professional.

### Where PL and SIL Fit in the Safety Lifecycle

```mermaid
flowchart TD
    A["ISO 12100 risk assessment: hazards, tasks, risk estimation"] --> B["Define each safety function: trigger, safe state, response time"]
    B --> C{"Type C standard prescribes a level?"}
    C -- "Yes" --> D["Adopt prescribed PLr or SIL"]
    C -- "No" --> E["Determine required level: PLr (risk graph) or target SIL"]
    D --> F["Design the safety function: sensor, logic, actuator"]
    E --> F
    F --> G["Calculate achieved PL or SIL from architecture and component data"]
    G --> H{"Achieved level meets required level?"}
    H -- "No" --> I["Improve architecture, diagnostics, components, CCF measures"]
    I --> F
    H -- "Yes" --> J["Develop safety software and verify"]
    J --> K["Validate by test, including fault injection"]
    K --> L["Document and maintain under change control"]
```

### Numeric Foundation: PFH

The probability of dangerous failure per hour is the common currency. A safety function that operates in **high-demand or continuous mode** (typical for machinery, where demands occur more often than once per year, or the function is always active) is characterized by $PFH$.

| Level | $PFH$ Range (1/h) | Equivalent Mean Time Between Dangerous Failures |
| --- | --- | --- |
| PL a | $\ge 10^{-5}$ to $< 10^{-4}$ | 10,000 to 100,000 hours |
| PL b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ | 100,000 to about 333,000 hours |
| PL c / SIL 1 | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ (PL c), $\ge 10^{-6}$ to $< 10^{-5}$ (SIL 1) | about 333,000 to 1,000,000 hours |
| PL d / SIL 2 | $\ge 10^{-7}$ to $< 10^{-6}$ | 1,000,000 to 10,000,000 hours |
| PL e / SIL 3 | $\ge 10^{-8}$ to $< 10^{-7}$ | 10,000,000 to 100,000,000 hours |

The "mean time between dangerous failures" column is the reciprocal of $PFH$ and is a rough aid to intuition, not a guarantee for any individual machine.

#### Correspondence Between PL and SIL

| PL | Approximate SIL | Note |
| --- | --- | --- |
| a | None | Below SIL 1 |
| b | None | The $PFH$ band lies in the upper part of the SIL 1 range, but no SIL is assigned |
| c | SIL 1 | $PFH$ band is the lower part of the SIL 1 range |
| d | SIL 2 | $PFH$ bands coincide |
| e | SIL 3 | $PFH$ bands coincide |

The correspondence is a statement about **numeric $PFH$ bands only**. A function that satisfies PL d is not automatically SIL 2, because SIL additionally requires hardware fault tolerance, safe failure fraction, and systematic capability to be satisfied under IEC 62061, and PL requires category, $MTTF_d$, $DC_{avg}$, and CCF conditions under ISO 13849-1.

#### PFH Bands on a Logarithmic Axis

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="880" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="880" height="330" fill="#f8fafc" />
<text x="440" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">PL and SIL Bands on a Logarithmic PFH Axis (svg_diagram)</text>

<text x="30" y="125" font-weight="bold" fill="`#0f172a`">PL</text>

<text x="30" y="205" font-weight="bold" fill="`#0f172a`">SIL</text>

<rect x="224" y="100" width="144" height="50" fill="#bbf7d0" stroke="#16a34a" />
<text x="296" y="130" text-anchor="middle" fill="#0f172a">PL e</text>
<rect x="368" y="100" width="144" height="50" fill="#bfdbfe" stroke="#2563eb" />
<text x="440" y="130" text-anchor="middle" fill="#0f172a">PL d</text>
<rect x="512" y="100" width="69" height="50" fill="#fef08a" stroke="#ca8a04" />
<text x="546" y="130" text-anchor="middle" fill="#0f172a">PL c</text>
<rect x="581" y="100" width="75" height="50" fill="#fed7aa" stroke="#ea580c" />
<text x="618" y="130" text-anchor="middle" fill="#0f172a">PL b</text>
<rect x="656" y="100" width="144" height="50" fill="#fecaca" stroke="#dc2626" />
<text x="728" y="130" text-anchor="middle" fill="#0f172a">PL a</text>
<rect x="224" y="180" width="144" height="50" fill="#bbf7d0" stroke="#16a34a" />
<text x="296" y="210" text-anchor="middle" fill="#0f172a">SIL 3</text>
<rect x="368" y="180" width="144" height="50" fill="#bfdbfe" stroke="#2563eb" />
<text x="440" y="210" text-anchor="middle" fill="#0f172a">SIL 2</text>
<rect x="512" y="180" width="144" height="50" fill="#fef08a" stroke="#ca8a04" />
<text x="584" y="210" text-anchor="middle" fill="#0f172a">SIL 1</text>
<line x1="80" y1="255" x2="800" y2="255" stroke="#334155" stroke-width="2" />
<line x1="80" y1="250" x2="80" y2="260" stroke="#334155" stroke-width="2" />
<line x1="224" y1="250" x2="224" y2="260" stroke="#334155" stroke-width="2" />
<line x1="368" y1="250" x2="368" y2="260" stroke="#334155" stroke-width="2" />
<line x1="512" y1="250" x2="512" y2="260" stroke="#334155" stroke-width="2" />
<line x1="656" y1="250" x2="656" y2="260" stroke="#334155" stroke-width="2" />
<line x1="800" y1="250" x2="800" y2="260" stroke="#334155" stroke-width="2" />
<text x="80" y="278" text-anchor="middle" fill="#0f172a">1E-9</text>
<text x="224" y="278" text-anchor="middle" fill="#0f172a">1E-8</text>
<text x="368" y="278" text-anchor="middle" fill="#0f172a">1E-7</text>
<text x="512" y="278" text-anchor="middle" fill="#0f172a">1E-6</text>
<text x="656" y="278" text-anchor="middle" fill="#0f172a">1E-5</text>
<text x="800" y="278" text-anchor="middle" fill="#0f172a">1E-4</text>
<text x="440" y="302" text-anchor="middle" font-size="12" fill="#334155">PFH per hour (lower is more reliable). The PL c / PL b boundary is at 3E-6.</text>
</svg>

### Determining the Required Level

#### Required Performance Level (PLr)

ISO 13849-1 provides an informative **risk graph** with three parameters.

| Parameter | Value | Meaning |
| --- | --- | --- |
| Severity of injury (S) | S1 | Slight, normally reversible injury |
|  | S2 | Serious, normally irreversible injury, including death |
| Frequency and/or duration of exposure (F) | F1 | Seldom to less often and/or short exposure time |
|  | F2 | Frequent to continuous and/or long exposure time |
| Possibility of avoiding the hazard or limiting harm (P) | P1 | Possible under specific conditions |
|  | P2 | Scarcely possible |

```mermaid
flowchart LR
    START["Start: estimate risk for the safety function"] --> S{"Severity"}
    S -->|"S1 slight"| F1a{"Exposure"}
    S -->|"S2 serious"| F2a{"Exposure"}
    F1a -->|"F1"| P11{"Avoidance"}
    F1a -->|"F2"| P12{"Avoidance"}
    F2a -->|"F1"| P21{"Avoidance"}
    F2a -->|"F2"| P22{"Avoidance"}
    P11 -->|"P1"| a["PLr a"]
    P11 -->|"P2"| b1["PLr b"]
    P12 -->|"P1"| b2["PLr b"]
    P12 -->|"P2"| c1["PLr c"]
    P21 -->|"P1"| c2["PLr c"]
    P21 -->|"P2"| d1["PLr d"]
    P22 -->|"P1"| d2["PLr d"]
    P22 -->|"P2"| e["PLr e"]
```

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

Assessors often disagree on F and P, so record a justification for each choice (for example, "access about ten times per shift, therefore F2"). Where a **Type C** (machine-specific) standard prescribes a PLr, use that value in place of an individual estimate.

#### Target SIL (IEC 62061)

The 2005 edition of IEC 62061 used a **class-based** method: frequency and duration of exposure ($Fr$, 1 to 5), probability of the hazardous event ($Pr$, 1 to 5), and probability of avoidance ($Av$, 1, 3, or 5) were summed into a class, then combined with severity ($Se$, 1 to 4) in a table:

$$Cl = Fr + Pr + Av$$

**Example**

With $Se = 3$ (permanent injury), $Fr = 4$, $Pr = 3$, $Av = 3$:

$$Cl = 4 + 3 + 3 = 10$$

**Output**

```text
Cl = 10. With Se = 3, the 2005-edition allocation table gives SIL 2.
```

The 2021 edition aligns risk estimation with ISO 12100 and ISO/TR 14121-2 and does not rely on that normative table in the same way, so verify the allocation method for the edition you apply. Treat the example above as illustrative.

#### Required Level at a Glance

| Situation | Typical Approach |
| --- | --- |
| Machine-specific Type C standard exists | Take PLr or SIL from the standard |
| No Type C standard, ISO 13849-1 route | Risk graph gives PLr |
| No Type C standard, IEC 62061 route | Risk estimation per ISO 12100 and the edition's method gives target SIL |
| Customer or regional requirement | Follow the stricter of the contractual and regulatory requirements |

### Achieving a Performance Level (ISO 13849-1)

#### Parameters

The achieved PL of a safety function depends on the following parameters.

| Parameter | Description |
| --- | --- |
| Category | Structure and fault-handling behavior: B, 1, 2, 3, 4 |
| $MTTF_d$ | Mean time to dangerous failure per channel: low (3 to less than 10 years), medium (10 to less than 30), high (30 to 100). A per-channel value above 100 years is capped at 100. |
| $DC_{avg}$ | Average diagnostic coverage: none (less than 60%), low (60% to less than 90%), medium (90% to less than 99%), high (99% or more) |
| CCF | Common cause failure measures scored out of 100 points. At least 65 points are required for Categories 2, 3, and 4. |
| Systematic failure measures | Design, selection, and software practices that avoid and control systematic faults |
| Safety-related software | Requirements for embedded software (SRESW) and application software (SRASW) |
| Mission time $T_M$ | Default 20 years. After this time components are replaced or the function is reassessed. |

#### Categories

| Category | Principle | Fault Behavior | Typical Maximum PL |
| --- | --- | --- | --- |
| B | Basic components that withstand expected influences | A fault can cause loss of the safety function | b |
| 1 | Well-tried components and principles, single channel | Loss of function is possible and made unlikely by high reliability | c |
| 2 | Single channel with periodic automatic test | A fault between tests can cause loss of function, and the test detects it | d |
| 3 | Single-fault tolerant, commonly dual channel | A single fault does not cause loss of function. Accumulation of undetected faults can. | d |
| 4 | Single-fault tolerant with high diagnostics | Single faults are detected at or before the next demand. Fault accumulation is considered. | e |

For Category 2 the test rate should be at least 100 times the demand rate:

$$f_{test} \ge 100 \times f_{demand}$$

#### Reliability Calculations

Components in series within a channel add their failure rates:

$$MTTF_d = \frac{1}{\sum_i \frac{1}{MTTF_{d,i}}}$$

**Example**

A single channel has an input device (200 years), logic (150 years), a contactor (90 years), and a valve (120 years):

$$MTTF_d = \frac{1}{\frac{1}{200}+\frac{1}{150}+\frac{1}{90}+\frac{1}{120}} \approx \frac{1}{0.03111} \approx 32.1 \text{ years}$$

**Output**

```text
MTTFd = 32.1 years (High class, 30 to 100 years)
```

For wear-dependent components, $MTTF_d$ is derived from $B_{10d}$, the number of cycles until 10 percent of the components fail dangerously:

$$n_{op} = \frac{d_{op} \times h_{op} \times 3600}{t_{cycle}}, \qquad MTTF_d = \frac{B_{10d}}{0.1 \times n_{op}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the mean time between cycles in seconds.

**Example**

A contactor with $B_{10d} = 1{,}000{,}000$ cycles, 220 days per year, 16 hours per day, one cycle every 120 s:

$$n_{op} = \frac{220 \times 16 \times 3600}{120} = 105{,}600 \text{ cycles/year}$$



$$MTTF_d = \frac{1{,}000{,}000}{0.1 \times 105{,}600} \approx 94.7 \text{ years}$$

**Output**

```text
n_op = 105,600 cycles/year; MTTFd = 94.7 years (High class)
```

For two redundant channels with different $MTTF_d$ values:

$$MTTF_d = \frac{2}{3}\left[MTTF_{dC1} + MTTF_{dC2} - \frac{1}{\frac{1}{MTTF_{dC1}} + \frac{1}{MTTF_{dC2}}}\right]$$

#### Combining Subsystems

When each subsystem has a known $PFH_d$, the safety function value is the sum:

$$PFH_{d,SF} = \sum_i PFH_{d,i}$$

When only PL values are available, ISO 13849-1 provides a simplified table: the resulting PL is determined by the **lowest** PL among the subsystems and the **number** of subsystems at that lowest PL. A function with several subsystems at the same low PL can end up one level below that PL, because their failure probabilities add. Confirm the exact table in the edition you apply.

#### Selection Guide (Simplified)

| Target PL | Typical Architecture | Typical Parameters |
| --- | --- | --- |
| a, b | Category B or 1 | Low to high $MTTF_d$, no diagnostics needed |
| c | Category 1, or Category 2 | High $MTTF_d$ for Category 1, medium to high for Category 2 |
| d | Category 2 or 3 | $MTTF_d$ medium to high, $DC_{avg}$ low to medium, CCF at least 65 |
| e | Category 4 | $MTTF_d$ high, $DC_{avg}$ high, CCF at least 65 |

The standard's bar chart (or a calculation tool such as SISTEMA) is used to confirm the combination, because not every row of parameters yields the listed PL.

### Achieving a Safety Integrity Level (IEC 62061)

#### Parameters

| Term | Meaning |
| --- | --- |
| Subsystem | Part of the architecture with its own failure characteristics (for example, a pair of interlock switches, a safety PLC, a drive with Safe Torque Off) |
| $\lambda_D$ | Dangerous failure rate of an element (per hour) |
| $DC$ | Diagnostic coverage: $\lambda_{DD}/\lambda_D$ |
| $SFF$ | Safe failure fraction |
| HFT | Hardware fault tolerance: the number of faults tolerated without loss of the function |
| $\beta$ | Common cause failure factor |
| $T_1$ | Proof-test interval or lifetime |
| $T_2$ | Diagnostic test interval |
| SC | Systematic capability: confidence that systematic faults are avoided and controlled to the stated SIL |
| SIL CL | SIL claim limit: the maximum SIL a subsystem can support |

Diagnostic coverage and safe failure fraction:

$$DC = \frac{\lambda_{DD}}{\lambda_{D}}, \qquad SFF = \frac{\sum \lambda_S + \sum \lambda_{DD}}{\sum \lambda_S + \sum \lambda_{D}}$$

For electromechanical components characterized by $B_{10d}$ and switching rate $C$ in cycles per hour:

$$\lambda_D = \frac{0.1 \times C}{B_{10d}}$$

#### Basic Subsystem Architectures

| Architecture | Structure | HFT | Diagnostics |
| --- | --- | --- | --- |
| A | Single channel (1oo1) | 0 | None |
| B | Dual channel (1oo2) | 1 | None |
| C | Single channel with diagnostic function | 0 | Yes |
| D | Dual channel with diagnostic function | 1 | Yes |

Simplified $PFH_D$ expressions (forms from the 2005 edition, shown for understanding, so confirm against the edition applied):

$$\text{A: } PFH_D = \lambda_{D}$$



$$\text{B: } PFH_D = (1-\beta)^2\,\lambda_{De}^2\,T_1 + \beta\,\lambda_{De}$$



$$\text{C: } PFH_D \approx (1-DC)\,\lambda_{D}$$



$$\text{D: } PFH_D = (1-\beta)^2\left[\lambda_{De}^2\,DC\,T_2 + \lambda_{De}^2\,(1-DC)\,T_1\right] + \beta\,\lambda_{De}$$

#### Architectural Constraints

The SIL a subsystem can claim is limited by HFT and SFF (route 1H of IEC 61508, shown for complex elements):

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| Less than 60% | Not allowed | SIL 1 | SIL 2 |
| 60% to less than 90% | SIL 1 | SIL 2 | SIL 3 |
| 90% to less than 99% | SIL 2 | SIL 3 | SIL 3 |
| 99% or more | SIL 3 | SIL 3 | SIL 3 |

IEC 61508 lists SIL 4 in some cells, which is capped at SIL 3 here because machinery uses SIL 1 to 3. Simpler elements have more lenient constraints.

The achieved SIL of a function is the **lowest** of the limits from:

1. The $PFH_D$ calculation for the whole safety function
2. The architectural constraints of each subsystem
3. The systematic capability of each subsystem

#### Communication

When a safety fieldbus connects subsystems, its $PFH$ contribution is added to the sum. Certified safety protocols (for example, profiles defined under IEC 61784-3) use the **black channel** principle and typically budget a small fraction of the SIL limit for the communication path [verify per profile and vendor documentation].

### Comparison of PL and SIL Methods

| Aspect | PL (ISO 13849-1) | SIL (IEC 62061) |
| --- | --- | --- |
| Scale | a to e | 1 to 3 |
| Technology | Electrical, electronic, programmable, pneumatic, hydraulic, mechanical | Electrical, electronic, programmable electronic (non-electrical subsystems integrated by their $PFH$ values) |
| Architecture concept | Categories B, 1, 2, 3, 4 | Architectures A to D with HFT and SFF |
| Main inputs | Category, $MTTF_d$, $DC_{avg}$, CCF, mission time | $\lambda_D$, $DC$, $\beta$, $T_1$, $T_2$, HFT, SFF, SC |
| Calculation | Simplified tables and bar chart, or $PFH_d$ formulas | Explicit $PFH_D$ formulas per subsystem, summed |
| Lifecycle formality | Moderate | Higher, with a functional safety plan and explicit management |
| Validation companion | ISO 13849-2 | Clauses within IEC 62061 |
| Typical tools | SISTEMA (free, from the German IFA), vendor calculators | Vendor calculators and spreadsheets |

The two methods can be mixed within one safety function. Sum the $PFH$ values of subsystems evaluated under either standard, and confirm that each subsystem's data are valid for the assumed mission time, demand rate, and environment.

### Systematic Failures and Software

Random hardware failures are addressed by the numeric calculations above. **Systematic failures** (design errors, specification errors, software defects) are not captured by $PFH$ and are controlled by process measures that scale with the level.

| Topic | Practice |
| --- | --- |
| Specification | Written safety requirements per function with trigger, safe state, response time, reset behavior, and fault reaction |
| Language | Use limited variability languages (function block diagram or ladder) with certified function blocks |
| Structure | Modular design, documented interfaces, coding standards, avoidance of unnecessary complexity |
| Lifecycle | V-model: specification, design, implementation, module test, integration test, validation |
| Review | Independent code review, with more independence expected at higher levels |
| Protection | Password or signature protection of the safety program, controlled download and online change |
| Configuration management | Version identifiers and checksums recorded in validation documents |
| Separation | Keep safety logic in the certified safety program. Only diagnostics flow out to standard logic. |

### Worked Example: Guard Door Interlock to PL d / SIL 2

**Situation:** A risk assessment yields S2, F2, P1, which gives **PLr d** (target SIL 2 on the IEC 62061 route). The function uses a dual-channel architecture.

| Block | Implementation | Illustrative Data |
| --- | --- | --- |
| Input | Two coded non-contact safety switches | $PFH = 4.0 \times 10^{-8}$ per hour |
| Logic | Certified safety PLC | $PFH = 1.0 \times 10^{-8}$ per hour |
| Output | Two contactors with force-guided feedback contacts, monitored by the safety PLC | Calculated below |

The input and logic values are placeholders. Always use the data sheets of the actual components.

**Output subsystem (Architecture D style)**

- $B_{10d} = 1{,}000{,}000$ cycles and one cycle every 120 s, so $C = 30$ cycles per hour
- $\lambda_{De} = \dfrac{0.1 \times 30}{1{,}000{,}000} = 3.0 \times 10^{-6}$ per hour per channel
- $\beta = 0.02$ and $DC = 0.99$
- $T_2 = 120\ \text{s} = 0.0333\ \text{h}$ and $T_1 = 20\ \text{years} = 175{,}200\ \text{h}$

$$PFH_D = (1-0.02)^2\left[(3\times10^{-6})^2\times0.99\times0.0333 + (3\times10^{-6})^2\times0.01\times175{,}200\right] + 0.02\times3\times10^{-6}$$



$$PFH_D \approx 0.9604 \times 1.577 \times 10^{-8} + 6.0 \times 10^{-8} \approx 7.5 \times 10^{-8}$$

**Total**

$$PFH_{SF} = 4.0\times10^{-8} + 1.0\times10^{-8} + 7.5\times10^{-8} \approx 1.25\times10^{-7}\ \text{per hour}$$

**Output**

```text
Total PFH = 1.25E-7 per hour: inside the PL d band and the SIL 2 band.
```

**Interpretation**

| Check | Result |
| --- | --- |
| Numeric band | $1.25 \times 10^{-7}$ lies between $10^{-7}$ and $10^{-6}$, so the band for PL d and SIL 2 is met |
| ISO 13849-1 conditions | Category 3 structure, $MTTF_d$ high, $DC_{avg}$ at least medium, CCF score at least 65, software and systematic measures for PL d |
| IEC 62061 conditions | HFT of 1 with adequate SFF, systematic capability and software lifecycle for SIL 2 |
| Dominant term | The common cause term $\beta\lambda_{De} = 6.0 \times 10^{-8}$ is most of the output subsystem's $7.5 \times 10^{-8}$, so better separation and diversity reduce $PFH$ more than additional diagnostics |

This example uses a simple operating pattern. The numeric margin to the PL e boundary and the PL d upper bound is a factor of about 1.25 to 8, so a design change (for example, a higher switching rate) can move the result across a band boundary.

### Sensitivity of Achieved Level to Design Choices

| Change | Effect on $PFH$ | Comment |
| --- | --- | --- |
| Doubling switching rate of a contactor | Roughly doubles $\lambda_D$ per channel | $B_{10d}$-based failure rate scales with cycles per hour |
| Raising $DC$ from 90% to 99% | Reduces the undetected-failure term roughly tenfold | Only if the diagnostic is actually executed in time |
| Improving $\beta$ from 10% to 2% | Reduces the common cause term by a factor of 5 | Dominant in well-diagnosed dual-channel designs |
| Shortening $T_1$ with a proof test | Reduces the $T_1$ term | Credit only if the proof test is specified and performed |
| Adding a series subsystem | Adds its $PFH$ to the total | Each extra subsystem uses part of the budget |

### Example Implementation

#### PL and SIL Calculator in Python

The sketch below implements the risk graph, $B_{10d}$ conversions, simplified architecture formulas, series summation, and band lookup. It is a teaching sketch and not a certified calculation tool. Verify formulas and constants against the standard editions you apply, and use validated tools and manufacturer data for real projects.

```python
RISK_GRAPH = {
    ("S1", "F1", "P1"): "a",
    ("S1", "F1", "P2"): "b",
    ("S1", "F2", "P1"): "b",
    ("S1", "F2", "P2"): "c",
    ("S2", "F1", "P1"): "c",
    ("S2", "F1", "P2"): "d",
    ("S2", "F2", "P1"): "d",
    ("S2", "F2", "P2"): "e",
}

PL_ORDER = ["a", "b", "c", "d", "e"]
MISSION_TIME_H = 20 * 8760.0   # default 20-year mission time


def required_pl(severity: str, frequency: str, avoidance: str) -> str:
    return RISK_GRAPH[(severity, frequency, avoidance)]


def lambda_d_from_b10d(b10d: float, cycles_per_hour: float) -> float:
    return 0.1 * cycles_per_hour / b10d


def mttfd_years_from_b10d(b10d: float, d_op: float, h_op: float, t_cycle_s: float) -> float:
    n_op = d_op * h_op * 3600.0 / t_cycle_s
    return b10d / (0.1 * n_op)


def mttfd_class(years: float) -> str:
    capped = min(years, 100.0)
    if capped < 3:
        return "Not acceptable"
    if capped < 10:
        return "Low"
    if capped < 30:
        return "Medium"
    return "High"


def series_mttfd(values_years):
    return 1.0 / sum(1.0 / v for v in values_years)


def pfh_arch_d(lambda_de, beta, dc, t1, t2):
    term = lambda_de ** 2 * dc * t2 + lambda_de ** 2 * (1 - dc) * t1
    return (1 - beta) ** 2 * term + beta * lambda_de


def pl_from_pfh(pfh: float) -> str:
    if pfh < 1e-7 and pfh >= 1e-8:
        return "e"
    if pfh < 1e-8:
        return "e (maximum level)"
    if pfh < 1e-6:
        return "d"
    if pfh < 3e-6:
        return "c"
    if pfh < 1e-5:
        return "b"
    if pfh < 1e-4:
        return "a"
    return "none"


def sil_from_pfh(pfh: float) -> str:
    if pfh < 1e-7:
        return "3"
    if pfh < 1e-6:
        return "2"
    if pfh < 1e-5:
        return "1"
    return "none"


def meets_requirement(achieved_pl: str, required: str) -> bool:
    a = achieved_pl.split()[0]
    return PL_ORDER.index(a) >= PL_ORDER.index(required)


if __name__ == "__main__":
    plr = required_pl("S2", "F2", "P1")
    print("PLr:", plr)

    print(f"Series MTTFd: {series_mttfd([200, 150, 90, 120]):.1f} years")
    m = mttfd_years_from_b10d(1_000_000, 220, 16, 120)
    print(f"Contactor MTTFd: {m:.1f} years ({mttfd_class(m)})")

    lam = lambda_d_from_b10d(1_000_000, 3600 / 120)
    out = pfh_arch_d(lam, 0.02, 0.99, MISSION_TIME_H, 120 / 3600)
    total = 4.0e-8 + 1.0e-8 + out
    print(f"Output PFH: {out:.3e}")
    print(f"Total PFH: {total:.3e}")
    pl = pl_from_pfh(total)
    print(f"Band PL: {pl}  Band SIL: {sil_from_pfh(total)}")
    print("Meets PLr:", meets_requirement(pl, plr))
```

**Output**

```text
PLr: d
Series MTTFd: 32.1 years
Contactor MTTFd: 94.7 years (High)
Output PFH: 7.514e-08
Total PFH: 1.251e-07
Band PL: d  Band SIL: 2
Meets PLr: True
```

The band lookup compares only $PFH$ with ranges. It does not check category, $MTTF_d$ classes, CCF scores, HFT, SFF, systematic capability, or software requirements, any of which can reduce the claimable level.

#### Safety Function Record (YAML)

An illustrative vendor-neutral record that captures both PL and SIL data for one function:

```yaml
safety_function:
  id: SF-02
  name: Guard door opens, stop hazardous motion
  hazard_ref: HZ-03
  risk_parameters: { severity: S2, frequency: F2, avoidance: P1 }
  required_pl: d
  target_sil: 2
  architecture: Category 3 (ISO 13849-1) / dual channel, HFT 1 (IEC 62061)
  subsystems:
    - { name: guard_switches, pfh: 4.0e-8, source: manufacturer data sheet, certificate: verify }
    - { name: safety_plc, pfh: 1.0e-8, source: manufacturer data sheet, certificate: verify }
    - { name: output_contactors, pfh: 7.5e-8, source: calculated from B10d }
  total_pfh: 1.25e-7
  mission_time_years: 20
  ccf_score: 70
  dc_avg: high
  software_level: PL d / SIL 2 practices
  response_time_ms: 150
  validation_ref: VAL-SF-02
  standards_edition: record the edition of each standard applied
```

### Safety Function in the PLC

```iecst
(* Illustrative safety program. Runs on a certified safety CPU only. *)
PROGRAM SF02_GuardInterlock
VAR
    fbGuard : SF_GuardMonitoring;
    fbEDM   : SF_EDM;
END_VAR

fbGuard(Activate := TRUE,
        S_GuardSwitch1 := S_Guard_Ch1,
        S_GuardSwitch2 := S_Guard_Ch2,
        DiscrepancyTime := T#200ms,
        S_StartReset := FALSE,
        S_AutoReset := FALSE,
        Reset := S_Reset_Button);

fbEDM(Activate := TRUE,
      S_OutControl := fbGuard.S_GuardMonitoring,
      S_EDM1 := S_KM1_Feedback,
      S_EDM2 := S_KM2_Feedback,
      MonitoringTime := T#300ms,
      S_StartReset := FALSE,
      Reset := S_Reset_Button);

Q_KM1_Safe := fbEDM.S_EDM_Out;
Q_KM2_Safe := fbEDM.S_EDM_Out;

(* Diagnostics only, copied to standard memory for HMI display *)
Diag_GuardError := fbGuard.Error;
Diag_EDMError   := fbEDM.Error;
```

Function block names follow the PLCopen Safety convention. Library names, parameters, and diagnostic codes vary by vendor, so treat this as illustrative.

The diagnostic function in this program is what justifies the $DC$ value used in the calculation: the discrepancy monitoring and external device monitoring must actually run at the assumed interval. If the diagnostic is disabled or the feedback contacts are not wired, the claimed $DC$ is invalid.

### Verification and Validation

| Activity | What to Check |
| --- | --- |
| Requirements | Each safety function has a PLr or target SIL, response time, reset and restart behavior, and fault reaction |
| Design verification | Category or architecture, component data, mission time, $PFH$ calculation, CCF score, fault exclusions with justification |
| Software verification | Review, module and integration tests, versions and checksums |
| Validation | Functional test of each trigger and safe state, fault injection (disconnect a channel, create a discrepancy, remove supply), response time measurement, power loss and restoration |
| Proof tests | Defined interval and procedure where the calculation credits one |
| Change control | Re-validate after changes to safety hardware, software, parameters, wiring, or stopping behavior |

ISO 13849-2 provides fault lists and fault exclusion rules for validation under the PL route.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating PL d and SIL 2 as identical in every respect | Overlooked constraints such as category, CCF, HFT, SFF, or systematic capability | Compare $PFH$ bands only, then satisfy all conditions of the chosen standard |
| Assigning PL or SIL to a component and assuming it applies to the machine | Function-level level not demonstrated | Assess the whole chain from sensor to actuator for each function |
| Using a standard PLC for a safety function | No guaranteed safe behavior on faults | Use certified safety hardware and software |
| Using outdated editions or data | Invalid calculation | Confirm the cited edition and current manufacturer data |
| Ignoring mission time and demand rate | Optimistic $B_{10d}$ figures | Calculate $n_{op}$ for the actual duty cycle |
| Overstating $DC$ | Inflated level | Justify $DC$ from tables or tested diagnostics, and confirm the test runs in time |
| Ignoring CCF | $\beta\lambda$ term dominates real results | Score measures honestly and apply separation and diversity |
| Unjustified fault exclusions | Invalid claim | Follow ISO 13849-2 and document the basis |
| Forgetting the communication path | Understated total $PFH$ | Include the safety bus contribution |
| Rounding up bands | Claiming a level just outside its band | Use the calculated value and the standard's rules |
| Ignoring stopping time | A reliable function that is too slow | Measure stopping time and apply ISO 13855 |
| No re-validation after PLC changes | Silent invalidation of the claim | Change control with re-validation triggers |
| Ignoring security | Safety functions can be manipulated via the network | Segment networks, restrict access, apply IEC TR 63074 and IEC 62443 guidance |

### Assessment Checklist

1. Each safety function is identified with its trigger, safe state, and response time.
2. A Type C standard has been checked, and the PLr or target SIL source is documented.
3. The design standard and edition (ISO 13849-1 or IEC 62061) are recorded.
4. Architecture, component data, mission time, diagnostics, and CCF are documented for each function.
5. The achieved PL or SIL is calculated and meets or exceeds the required level.
6. Systematic capability and software requirements are satisfied for the level.
7. Communication paths are included in the budget.
8. Stopping time and safety distance are measured and verified.
9. Validation includes fault injection and power loss behavior, with records.
10. Change control and re-validation triggers are defined.

**Conclusion**

Performance Level and Safety Integrity Level translate a risk assessment into a measurable reliability target for each safety function and give a common framework to prove the design meets it. Both rest on the average probability of dangerous failure per hour, with PL d matching SIL 2 and PL e matching SIL 3 numerically, but each adds its own structural conditions: categories, $MTTF_d$, $DC_{avg}$, and CCF for PL, and HFT, SFF, $\beta$, and systematic capability for SIL. The achieved level is limited by the weakest of these constraints, and by software and systematic-failure practices that no $PFH$ figure captures. On PLC-controlled machines the practical result is a specified, calculated, tested, and documented safety function implemented on certified safety hardware and software, and kept valid through disciplined change control.

**Next Steps**

- Derive the PLr of three hazards with the risk graph and document the justification for S, F, and P.
- Model one guard interlock in both ISO 13849-1 and IEC 62061 terms from manufacturer data and compare the results.
- Reproduce the calculation in a tool such as SISTEMA and cross-check it against the hand calculation.
- Explore how each design lever (switching rate, $DC$, $\beta$, proof-test interval) shifts the total $PFH$.
- Write a safety requirements specification and validation plan for one function.

**Related Topics**

- ISO 12100 risk assessment and risk reduction
- ISO 13849-2 validation and fault exclusions
- IEC 61508 and IEC 61511 functional safety
- Safety PLC architecture, safe I/O, and safety fieldbus profiles (IEC 61784-3)
- Safe drive functions: Safe Torque Off and safely limited speed (IEC 61800-5-2)
- Safety distances and stopping time (ISO 13855, ISO 13857)
- Safeguarding devices: interlocks (ISO 14119), light curtains (IEC 61496), guards (ISO 14120)
- Common cause failure analysis and diagnostic coverage estimation
- Safety software development: V-model and PLCopen Safety function blocks
- Functional safety and cybersecurity (IEC TR 63074, IEC 62443)