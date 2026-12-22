## ISO 13849 and IEC 62061 Safety Related Control Systems


### Overview

ISO 13849-1 and IEC 62061 are the two principal standards for the design and verification of **safety-related control systems (SRCS)** on machinery, including industrial robots, robot cells, and automated production lines. Both answer the same question: how reliable must a control function be if it is the protective measure that stops a machine from injuring someone, and how is that reliability demonstrated?

- **ISO 13849-1** (*Safety of machinery: Safety-related parts of control systems, Part 1: General principles for design*) expresses integrity as a **Performance Level (PL a to e)**. It uses a category-based architecture approach, with a simplified method and tabulated probabilities, and is technology-neutral (electrical, hydraulic, pneumatic, mechanical).
- **IEC 62061** (*Safety of machinery: Functional safety of safety-related control systems*) expresses integrity as a **Safety Integrity Level (SIL 1 to 3)**. It is a machinery-sector application of IEC 61508 (the generic functional safety standard) and uses subsystem architectures with explicit failure-rate arithmetic.

Both sit downstream of **ISO 12100**, the basic machinery standard that defines the risk assessment and risk reduction process. ISO 12100 identifies hazards and decides that a protective measure is needed. The control system standards define how well the control function that implements that measure must perform.

**Edition status** (verify against your contract, certification body, or Type C standard):

| Standard | Edition commonly referenced | Notes |
| --- | --- | --- |
| ISO 13849-1 | 2015, with a third edition published in 2023 | The 2023 edition restructured and clarified content. [Unverified: the exact technical delta between 2015 and 2023 should be checked against the published text] |
| ISO 13849-2 | 2012 | Validation: fault lists, fault exclusions, test and analysis requirements |
| IEC 62061 | 2021 (Edition 2) | Replaced the 2005 edition with its amendments |
| IEC 61508 | 2010 | Underlying generic standard for IEC 62061 |

### Position in the Machinery Safety Workflow

```mermaid
flowchart TD
    A["ISO 12100 risk assessment"] --> B["Hazard needs a protective measure that relies on control"]
    B --> C["Define safety function (trigger, action, safe state, response time)"]
    C --> D{"Choose method"}
    D -- "PL route" --> E["Determine required PL (PLr) via risk graph"]
    D -- "SIL route" --> F["Determine required SIL via risk estimation"]
    E --> G["Design architecture: category, MTTFd, DC, CCF"]
    F --> H["Design subsystems: HFT, SFF, PFH, beta, SC"]
    G --> I["Calculate PL and PFHd"]
    H --> J["Calculate PFH and verify SIL claim"]
    I --> K["Systematic measures and software requirements"]
    J --> K
    K --> L["Verification and validation (ISO 13849-2 or IEC 62061 clauses)"]
    L --> M{"Meets required PL or SIL?"}
    M -- "No" --> C
    M -- "Yes" --> N["Document and release; define information for use"]
```

**Safety function** means a function of the machine whose failure can increase risk immediately. Examples include "remove drive torque within 100 ms when the protective field is violated" and "limit tool speed to 250 mm/s in manual reduced-speed mode". The standards assign integrity to **safety functions**, not to products. A component is only "suitable for" or "capable of" a given PL or SIL claim.

### ISO 13849-1: Performance Level Approach

#### Performance Level and PFHd

**Performance Level (PL)** is a discrete level (a to e) expressing the ability of safety-related parts of a control system to perform a safety function under foreseeable conditions. It is tied to the average probability of a dangerous failure per hour, $PFH_D$.

| PL | $PFH_D$ (per hour) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

PL also depends on structural and qualitative aspects (category, diagnostic coverage, common cause measures, systematic failure control), not on $PFH_D$ alone.

#### Determining the Required PL (PLr)

The informative risk graph in the standard uses three parameters: **S** (severity of injury: S1 slight, reversible; S2 serious, irreversible or death), **F** (frequency and duration of exposure: F1 seldom or short, F2 frequent or long), and **P** (possibility of avoiding the hazard or limiting harm: P1 possible under specific conditions, P2 scarcely possible).

| S | F | P | $PL_r$ |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

The risk graph is a decision aid. The assessor must justify each parameter choice, and organisation-specific refinements are allowed if they are documented and defensible.

#### Designated Architectures (Categories)

A safety function is built from SRP/CS (safety-related parts of a control system), commonly modelled as input (I), logic (L), and output (O) blocks. The standard defines five categories.

| Category | Structure | Behaviour on fault | Main reliability mechanism |
| --- | --- | --- | --- |
| B | Single channel, basic safety principles | Fault can cause loss of the safety function | Component quality, resistance to expected influences |
| 1 | Single channel, well-tried components and principles | Fault can cause loss of the safety function | Well-tried components and safety principles (high MTTFd) |
| 2 | Single channel with a periodic test channel | Loss possible between tests; the test detects the fault | Testing at suitable intervals (test rate at least 100 times the demand rate) |
| 3 | Two channels with cross-monitoring | Single fault does not lose the safety function; some faults may accumulate undetected | Redundancy plus diagnostics (DC at least low) |
| 4 | Two channels with cross-monitoring and high diagnostics | Single fault does not lose the safety function; accumulation of undetected faults is considered | Redundancy plus high DC (99%) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">

<title>Category 3 and 4 dual-channel architecture (svg_diagram)</title>

<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Category 3 / 4 Dual-Channel Architecture (svg_diagram)</text>

<rect x="40" y="70" width="110" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="95" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">I1 Input</text>

<text x="95" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">sensor channel 1</text>

<rect x="300" y="70" width="110" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="355" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">L1 Logic</text>

<text x="355" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">channel 1</text>

<rect x="560" y="70" width="110" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="615" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">O1 Output</text>

<text x="615" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">contactor / STO 1</text>

<rect x="40" y="190" width="110" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="95" y="216" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">I2 Input</text>

<text x="95" y="234" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">sensor channel 2</text>

<rect x="300" y="190" width="110" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="355" y="216" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">L2 Logic</text>

<text x="355" y="234" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">channel 2</text>

<rect x="560" y="190" width="110" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="615" y="216" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">O2 Output</text>

<text x="615" y="234" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">contactor / STO 2</text>

<line x1="150" y1="100" x2="298" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#arr3)" />

<line x1="410" y1="100" x2="558" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#arr3)" />

<line x1="150" y1="220" x2="298" y2="220" stroke="currentColor" stroke-width="2" marker-end="url(#arr3)" />

<line x1="410" y1="220" x2="558" y2="220" stroke="currentColor" stroke-width="2" marker-end="url(#arr3)" />

<line x1="95" y1="132" x2="95" y2="188" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />

<line x1="355" y1="132" x2="355" y2="188" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />

<text x="105" y="165" font-family="sans-serif" font-size="11" fill="currentColor">c</text>

<text x="365" y="165" font-family="sans-serif" font-size="11" fill="currentColor">c (cross monitoring)</text>

<path d="M 615 68 Q 485 33 357 68" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr3)" />

<text x="485" y="46" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">m (output monitoring)</text>

<path d="M 615 252 Q 485 287 357 252" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr3)" />

<text x="485" y="294" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">m (output monitoring)</text>

<text x="380" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Category 3: DCavg at least low. Category 4: DCavg high, MTTFd high per channel.</text>

</svg>

#### Quantifiable Parameters

**MTTF$_D$** (mean time to dangerous failure) is the expected time to a dangerous failure of a channel, in years. The standard bounds a single channel's MTTF$_D$ at 100 years for calculation purposes so that no single channel is credited with unrealistically high reliability.

| Class | MTTF$_D$ per channel |
| --- | --- |
| Low | 3 years $\le$ MTTF$_D$ $<$ 10 years |
| Medium | 10 years $\le$ MTTF$_D$ $<$ 30 years |
| High | 30 years $\le$ MTTF$_D$ $\le$ 100 years |

**Diagnostic coverage (DC)** is the reduction in the probability of dangerous hardware failures resulting from automatic diagnostic tests. The average across the SRP/CS is $DC_{avg}$.

| Class | $DC_{avg}$ |
| --- | --- |
| None | $< 60\%$ |
| Low | $60\%$ to $< 90\%$ |
| Medium | $90\%$ to $< 99\%$ |
| High | $\ge 99\%$ |

**Typical diagnostic measures** (the Annex values are indicative, and the exact DC credit must be justified by the implementation):

| Measure | Typical DC credit |
| --- | --- |
| Direct monitoring through mechanically linked (positively guided) contacts, such as contactor feedback | Up to high (99%) |
| Cross-monitoring of redundant input signals with a dynamic test | Up to medium (90%) |
| Cross-monitoring without a dynamic test | Depends on how often the signals change in the application |
| Plausibility checks of logic or sensor data | Medium to high, depending on implementation |
| Monitoring some characteristics of a sensor | Low (60%) |

**Common cause failure (CCF)** measures are scored. For Category 2, 3, and 4 a minimum score of **65 out of 100** is required.

| Measure group | Maximum points |
| --- | --- |
| Separation and segregation | 15 |
| Diversity | 20 |
| Design, application, experience (including protection against overvoltage, use of well-tried components) | 20 |
| Assessment and analysis (failure mode analysis) | 5 |
| Competence and training | 5 |
| Environmental (EMC 25, other influences 10) | 35 |

#### Reliability Equations

Channel MTTF$_D$ is the reciprocal sum of its elements' failure rates:

$$\frac{1}{MTTF_D} = \sum_{i=1}^{N} \frac{1}{MTTF_{D,i}}$$

For two channels of unequal reliability, a symmetrised value is used:

$$MTTF_D = \frac{2}{3}\left(MTTF_{D,C1} + MTTF_{D,C2} - \frac{1}{\frac{1}{MTTF_{D,C1}} + \frac{1}{MTTF_{D,C2}}}\right)$$

Average diagnostic coverage is weighted by each element's failure rate:

$$DC_{avg} = \frac{\sum_i DC_i / MTTF_{D,i}}{\sum_i 1 / MTTF_{D,i}}$$

For electromechanical, pneumatic, and hydraulic components that wear with switching cycles, a manufacturer gives $B_{10D}$, the number of cycles until 10% of a sample fails dangerously:

$$MTTF_D = \frac{B_{10D}}{0.1\, n_{op}}, \qquad n_{op} = \frac{d_{op}\, h_{op}\, 3600}{t_{cycle}}, \qquad T_{10D} = \frac{B_{10D}}{n_{op}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, $t_{cycle}$ is the mean time between demands in seconds, and $n_{op}$ is cycles per year. $T_{10D}$ (in years) must not be shorter than the mission time (20 years by default), or the component must be replaced at $T_{10D}$.

**Example:** A contactor has $B_{10D} = 2{,}000{,}000$ cycles and operates 365 days per year, 16 hours per day, with one cycle every 600 s. Then $n_{op} = 365 \times 16 \times 3600 / 600 = 35{,}040$ cycles per year, giving $MTTF_D = 2{,}000{,}000 / 3{,}504 \approx 570.8$ years (limited to 100 years) and $T_{10D} \approx 57$ years, which exceeds the 20-year mission time.

#### Simplified PL Determination

The simplified method relates category, $DC_{avg}$, and MTTF$_D$ class to a PL. It is commonly published in the following form. Always check against the normative table of the edition you apply. [Unverified for the 2023 edition]

| Category and DC$_{avg}$ | MTTF$_D$ low | MTTF$_D$ medium | MTTF$_D$ high |
| --- | --- | --- | --- |
| B, none | a | b | not covered |
| 1, none | not covered | not covered | c |
| 2, low | a | b | c |
| 2, medium | b | c | d |
| 3, low | b | c | d |
| 3, medium | c | d | d |
| 4, high | not covered | not covered | e |

For higher precision, the standard's Annex tables give $PFH_D$ for combinations of category, MTTF$_D$, and DC, and Markov models can be used directly.

#### Combining Subsystems

A real safety function is a chain, for example light curtain, safety logic, drive STO. When each part has its own PL, two methods are available:

- **Sum of $PFH_D$:** $PFH_{D,total} = \sum_j PFH_{D,j}$, then look up the resulting PL band.
- **Lookup table:** the combined PL depends on the lowest PL in the chain and the number of subsystems with that PL. For example, PL e with no more than three subsystems at PL e remains PL e, while four or more drops to PL d. The tabulated rule varies by level, so use the table in the standard.

#### Systematic Failures and Software

- **Systematic failure avoidance and control:** use of proven components, design rules, change control, environmental stress margins, and (for programmable electronics) measures to control the effects of faults such as watchdogs and program-sequence monitoring.
- **Safety-related embedded software (SRESW):** firmware supplied by a component or PLC manufacturer, whose integrity is typically claimed through a vendor's safety manual and certification.
- **Safety-related application software (SRASW):** the application logic written by the machine builder. Limited variability languages (such as ladder logic or function block diagrams in safety PLCs) are expected for typical applications, with a V-model lifecycle, modular design, coding rules, and testing, scaled with PL. Full variability languages (general-purpose C or similar) face much stricter demands.

#### Validation (ISO 13849-2)

Validation proves the designed safety function actually achieves its required PL. It combines analysis (fault lists, fault exclusions with justification, FMEA) and testing (functional tests, fault injection, response time and stopping-distance measurement, environmental tests). A **fault exclusion** assumes a fault cannot occur, for example a short circuit in a properly protected conductor. It must be justified and documented, and it is one of the most scrutinised claims in a certification review.

### IEC 62061: SIL Approach

#### Concepts and Terminology

IEC 62061 is built on IEC 61508 (the generic standard defining Safety Integrity Levels and the safety lifecycle) and is limited to SIL 1 to SIL 3 for machinery. Key terms:

- **SRCF (safety-related control function):** the control function that implements a safety function.
- **SCS (safety-related control system):** the complete control system executing one or more SRCFs.
- **Subsystem:** a first-level part of the SCS architecture, for example sensor subsystem, logic subsystem, or final element subsystem.
- **Subsystem element:** a part of a subsystem, such as a switch, relay, or microcontroller.

**SIL** thresholds for high-demand or continuous mode (the usual mode for machinery):

| SIL | $PFH$ (per hour) |
| --- | --- |
| 3 | $\ge 10^{-8}$ to $< 10^{-7}$ |
| 2 | $\ge 10^{-7}$ to $< 10^{-6}$ |
| 1 | $\ge 10^{-6}$ to $< 10^{-5}$ |

SIL 4 exists in IEC 61508 but is outside the scope of machinery application.

#### Determining the Required SIL

The required SIL comes from a risk assessment conducted per ISO 12100, using an estimation method such as the informative example in the standard's annex. The long-standing example uses severity ($Se$) combined with a class $Cl = Fr + Pr + Av$, where $Fr$ is frequency and duration of exposure, $Pr$ is probability of a hazardous event, and $Av$ is possibility of avoidance. The first-edition scoring example looked like this. [Unverified: the Edition 2 informative annex may present estimation differently; check the edition in use]

| Severity | Cl 3 to 4 | Cl 5 to 7 | Cl 8 to 10 | Cl 11 to 13 | Cl 14 to 15 |
| --- | --- | --- | --- | --- | --- |
| Se 4 (death, loss of eye or arm) | SIL 2 | SIL 2 | SIL 2 | SIL 3 | SIL 3 |
| Se 3 (permanent, loss of fingers) | none | OM | SIL 1 | SIL 2 | SIL 3 |
| Se 2 (reversible, medical attention) | none | none | OM | SIL 1 | SIL 2 |
| Se 1 (reversible, first aid) | none | none | none | OM | SIL 1 |

"OM" means other measures (not necessarily a SIL-rated safety function) are sufficient.

#### Hardware Requirements

A subsystem's SIL claim needs three conditions at once, and the lowest limits the result:

1. **PFH** of the subsystem and of the whole SRCF meets the target.
2. **Architectural constraints:** the combination of hardware fault tolerance (HFT) and safe failure fraction (SFF) allows the claimed SIL.
3. **Systematic capability (SC):** the subsystem was developed with processes and techniques suitable for the SIL.

**Failure classification** uses $\lambda_S$ (safe), $\lambda_{DD}$ (dangerous detected), and $\lambda_{DU}$ (dangerous undetected):

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

**Architectural constraint (maximum SIL, machinery form, complex-element column of the IEC 61508 route 1H table capped at SIL 3):**

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| $< 60\%$ | not allowed | SIL 1 | SIL 2 |
| $60\%$ to $< 90\%$ | SIL 1 | SIL 2 | SIL 3 |
| $90\%$ to $< 99\%$ | SIL 2 | SIL 3 | SIL 3 |
| $\ge 99\%$ | SIL 3 | SIL 3 | SIL 3 |

**Basic subsystem architectures** provide simplified PFH equations (identical channels, dangerous failure rate $\lambda_D$ per channel, common cause factor $\beta$, proof-test interval or lifetime $T_1$, diagnostic test interval $T_2$, diagnostic coverage $DC$):

| Architecture | Description | Approximate PFH |
| --- | --- | --- |
| A | 1oo1, no diagnostic function | $\lambda_D$ |
| B | 1oo2, no diagnostic function | $(1-\beta)^2 \lambda_D^2 T_1 + \beta \lambda_D$ |
| C | 1oo1 with diagnostic function that triggers a safe state | $\lambda_D (1 - DC)$ |
| D | 1oo2 with diagnostic functions | $(1-\beta)^2\left[\lambda_D^2\, DC\, T_2 + \lambda_D^2 (1-DC)\, T_1\right] + \beta \lambda_D$ |

These are the commonly used simplified forms for identical channels (the standard's general form uses separate failure rates per channel). The diagnostic reaction must be fast enough relative to the process safety time. Confirm exact equations and applicability conditions in the edition you apply.

**Beta factor** for CCF is determined from a scoring table. In the earlier edition, the scale was:

| Overall CCF score | $\beta$ |
| --- | --- |
| $\le 35$ | 10% |
| $> 35$ to $65$ | 5% |
| $> 65$ to $85$ | 2% |
| $> 85$ to $100$ | 1% |

[Unverified for Edition 2: confirm the table and scoring measures in the current text.]

**Component failure rates** come from manufacturer data, handbooks, or field data. For switching devices that wear with use:

$$\lambda_D = \frac{0.1\, C}{B_{10D}}$$

where $C$ is the number of operations per hour.

**SRCF PFH** is the sum across series subsystems:

$$PFH_{SRCF} = \sum_j PFH_j$$

#### Systematic Capability and Software

Each subsystem has a **systematic capability** (SC 1 to 3 in this context), meaning confidence that systematic faults have been controlled. The SC of the whole SRCF is limited by its lowest-SC subsystem. Software requirements follow a V-model lifecycle with defined verification, similar to IEC 61508-3 but tailored for machinery. Application software on a safety PLC is typically written in limited variability languages using certified function blocks.

#### Functional Safety Management

IEC 62061 requires a **functional safety plan** covering activities, responsibilities, competence of people, documentation, configuration management, verification, and validation. This is lighter than the full IEC 61508 lifecycle but not optional.

### Comparison and Mapping

| Aspect | ISO 13849-1 | IEC 62061 |
| --- | --- | --- |
| Integrity measure | PL a to e | SIL 1 to 3 |
| Technology scope | All technologies, including hydraulic, pneumatic, mechanical, electrical | Primarily electrical, electronic, programmable electronic. Edition 2 allows integration of subsystems from other technologies when suitable data is available [Unverified detail] |
| Architecture approach | Five designated categories (B, 1, 2, 3, 4) | Basic subsystem architectures A to D, any structure via reliability modelling |
| Main quantities | MTTF$_D$, DC$_{avg}$, CCF score, $PFH_D$ | $\lambda_D$, DC, SFF, HFT, $\beta$, $PFH$, SC |
| Simplified method | Table lookup of PL | Closed-form PFH equations |
| Risk input | Risk graph to PLr | Risk estimation to required SIL |
| Software | Clause on SRESW and SRASW, limited and full variability languages | Software lifecycle aligned with IEC 61508-3 |
| Typical users | Machine builders with mixed technologies, safety relays and drives | Complex electronic and programmable designs, safety PLC networks |

**Approximate PL to SIL correspondence (by $PFH_D$ band):**

| PL | $PFH_D$ (per hour) | Approximate SIL |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ | none |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ | SIL 1 |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ | SIL 1 |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ | SIL 3 |

The correspondence is approximate. PL also requires category, MTTF$_D$, DC, CCF, and systematic measures, and SIL requires HFT, SFF, and SC. A subsystem designed under ISO 13849-1 can often be used inside an IEC 62061 SRCF by taking its $PFH_D$ and inferring its systematic capability from its PL. [Inference: a common mapping is PL b or c to SC 1, PL d to SC 2, PL e to SC 3; confirm the rule in the standard.]

**Choosing between them** (a practical decision aid):

```mermaid
flowchart TD
    A["Which standard applies to the safety function?"] --> B{"Type C standard or customer specification names one?"}
    B -- "Yes" --> C["Use the named method; the other may be accepted as equivalent if allowed"]
    B -- "No" --> D{"Mixed technologies (hydraulic, pneumatic) or simple architecture?"}
    D -- "Yes" --> E["ISO 13849-1 (PL, categories)"]
    D -- "No" --> F{"Complex programmable electronics or custom redundancy?"}
    F -- "Yes" --> G["IEC 62061 (SIL, subsystem architectures)"]
    F -- "No" --> E
```

### Application to Robotics and Automation

**Typical safety functions in robot systems:**

| Safety function | Notes |
| --- | --- |
| Emergency stop | Per ISO 13850; stop categories 0, 1, 2 defined in IEC 60204-1 |
| Protective stop (guard door, light curtain, scanner) | PLr or SIL from the risk assessment |
| Safe torque off (STO) | Defined in IEC 61800-5-2; removes energy to the motor |
| Safe stop 1 and 2 (SS1, SS2), safe operating stop (SOS) | Controlled stop followed by torque removal or monitored standstill |
| Safely limited speed (SLS), safely limited position (SLP), safe direction (SDI) | Monitoring of speed, position, direction |
| Safe brake control (SBC) | Safe actuation of holding brakes, important for vertical axes |
| Enabling device | Three-position device for teach and manual modes |
| Mode selection | Includes reduced speed in manual mode (250 mm/s is the usual limit for manual reduced speed) |
| Speed and separation monitoring, power and force limiting | Collaborative operation functions; see ISO 10218 and ISO/TS 15066 |

ISO 10218-1 has traditionally required that safety-related parts of the control system of an industrial robot achieve **PL d with Category 3**, or SIL 2 with HFT 1, unless the risk assessment demands more. [Unverified: confirm the requirement against the edition in force for your project, since the 2025 revision may differ.]

**Safety communication.** Safety signals travelling over industrial networks use a "black channel" principle (IEC 61784-3), where the safety protocol layer detects communication errors (corruption, delay, repetition, loss, insertion, masquerade) so the underlying standard network needs no safety rating. Common implementations include PROFIsafe, FSoE (Safety over EtherCAT), and CIP Safety. The communication subsystem contributes its own $PFH$ to the safety function budget.

**Sources of data and tools.** Manufacturers provide $B_{10D}$, $PFH_D$, $MTTF_D$, PL, SIL claim limit, and mission time in safety manuals. Calculation tools such as SISTEMA (a free tool from the IFA), Safexpert, and PAScal implement the ISO 13849-1 method and use shared component libraries. [Inference: IEC 62061 style calculations are commonly done in spreadsheets or reliability tools.]

### Example: ISO 13849-1 Calculator (Category 3)

This script computes channel MTTF$_D$, symmetrised MTTF$_D$, DC$_{avg}$, and looks up PL with the simplified table. It is an educational implementation. Verify results against the normative tables or a validated tool before any claim.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Element:
    name: str
    mttfd: float  # years
    dc: float     # 0..1


def channel_mttfd(elements):
    return 1.0 / sum(1.0 / e.mttfd for e in elements)


def symmetrised_mttfd(c1: float, c2: float) -> float:
    return (2.0 / 3.0) * (c1 + c2 - 1.0 / (1.0 / c1 + 1.0 / c2))


def dc_avg(elements) -> float:
    return sum(e.dc / e.mttfd for e in elements) / sum(1.0 / e.mttfd for e in elements)


def mttfd_class(m: float) -> str:
    m = min(m, 100.0)  # per-channel cap used by the method
    if m < 3:
        return "unacceptable"
    if m < 10:
        return "low"
    if m < 30:
        return "medium"
    return "high"


def dc_class(dc: float) -> str:
    if dc < 0.60:
        return "none"
    if dc < 0.90:
        return "low"
    if dc < 0.99:
        return "medium"
    return "high"


# Simplified-method table (commonly published form). None = not covered.
TABLE = {
    ("B", "none"):   {"low": "a",  "medium": "b",  "high": None},
    ("1", "none"):   {"low": None, "medium": None, "high": "c"},
    ("2", "low"):    {"low": "a",  "medium": "b",  "high": "c"},
    ("2", "medium"): {"low": "b",  "medium": "c",  "high": "d"},
    ("3", "low"):    {"low": "b",  "medium": "c",  "high": "d"},
    ("3", "medium"): {"low": "c",  "medium": "d",  "high": "d"},
    ("4", "high"):   {"low": None, "medium": None, "high": "e"},
}


def mttfd_from_b10d(b10d: float, d_op: float, h_op: float, t_cycle_s: float):
    n_op = d_op * h_op * 3600.0 / t_cycle_s
    return b10d / (0.1 * n_op), b10d / n_op  # (MTTFd, T10d) in years


if __name__ == "__main__":
    ch_a = [Element("A sensor", 80, 0.90), Element("A logic", 150, 0.99),
            Element("A contactor", 200, 0.99)]
    ch_b = [Element("B sensor", 60, 0.90), Element("B logic", 150, 0.99),
            Element("B contactor", 120, 0.99)]

    ma, mb = channel_mttfd(ch_a), channel_mttfd(ch_b)
    msym = symmetrised_mttfd(ma, mb)
    dcavg = dc_avg(ch_a + ch_b)

    print(f"MTTFd channel A = {ma:.1f} y")
    print(f"MTTFd channel B = {mb:.1f} y")
    print(f"MTTFd symmetrised = {msym:.1f} y ({mttfd_class(msym)})")
    print(f"DCavg = {dcavg:.1%} ({dc_class(dcavg)})")
    pl = TABLE[("3", dc_class(dcavg))][mttfd_class(msym)]
    print(f"Category 3 -> PL {pl}")

    m, t10d = mttfd_from_b10d(2_000_000, 365, 16, 600)
    print(f"Contactor: MTTFd = {m:.1f} y (capped to 100), T10d = {t10d:.1f} y")
```

**Output:**

```text
MTTFd channel A = 41.4 y
MTTFd channel B = 31.6 y
MTTFd symmetrised = 36.7 y (high)
DCavg = 94.3% (medium)
Category 3 -> PL d
Contactor: MTTFd = 570.8 y (capped to 100), T10d = 57.1 y
```

The result is PL d at best. Reaching PL e would require Category 4 with $DC_{avg} \ge 99\%$ and high MTTF$_D$, and the CCF score and systematic requirements still need to be demonstrated separately.

### Example: IEC 62061 Subsystem Calculator

This script evaluates the simplified PFH equations for architectures A to D, derives SFF, and applies the architectural constraint. The failure rates, $\beta$, and test intervals are illustrative inputs, not data for a real product.

```python
def pfh_arch(arch: str, lam: float, beta: float = 0.05, dc: float = 0.9,
             t1: float = 8760.0, t2: float = 1.0) -> float:
    """Simplified PFH for identical channels. lam = dangerous failure rate per channel (1/h)."""
    if arch == "A":
        return lam
    if arch == "B":
        return (1 - beta) ** 2 * lam * lam * t1 + beta * lam
    if arch == "C":
        return lam * (1 - dc)
    if arch == "D":
        ind = (1 - beta) ** 2 * (lam * lam * (2 * dc) * t2 / 2
                                 + lam * lam * (2 - 2 * dc) * t1 / 2)
        return ind + beta * lam
    raise ValueError(arch)


def sil_from_pfh(pfh: float) -> int:
    if pfh < 1e-7:
        return 3   # SIL 4 band is outside machinery scope, so cap at 3
    if pfh < 1e-6:
        return 2
    if pfh < 1e-5:
        return 1
    return 0


def max_sil_from_sff_hft(sff: float, hft: int) -> int:
    rows = [(0.60, (0, 1, 2)), (0.90, (1, 2, 3)), (0.99, (2, 3, 3)), (1.01, (3, 3, 3))]
    for limit, sils in rows:
        if sff < limit:
            return sils[min(hft, 2)]
    return 3


if __name__ == "__main__":
    lam, beta = 2e-6, 0.05
    for a in "ABCD":
        p = pfh_arch(a, lam, beta)
        print(f"Architecture {a}: PFH = {p:.3e} /h -> SIL {sil_from_pfh(p)} band")

    d_low = pfh_arch("D", lam, beta=0.01)
    print(f"Architecture D, beta=1%: PFH = {d_low:.3e} /h -> SIL {sil_from_pfh(d_low)} band")

    lam_s, dc = 4e-6, 0.9
    sff = (lam_s + dc * lam) / (lam_s + lam)
    cap = max_sil_from_sff_hft(sff, hft=1)
    print(f"SFF = {sff:.1%}, HFT = 1 -> architectural limit SIL {cap}")
    p_d = pfh_arch("D", lam, beta)
    print(f"Claimable SIL (D, beta=5%) = min({sil_from_pfh(p_d)}, {cap}) = "
          f"{min(sil_from_pfh(p_d), cap)}")
```

**Output:**

```text
Architecture A: PFH = 2.000e-06 /h -> SIL 1 band
Architecture B: PFH = 1.316e-07 /h -> SIL 2 band
Architecture C: PFH = 2.000e-07 /h -> SIL 2 band
Architecture D: PFH = 1.032e-07 /h -> SIL 2 band
Architecture D, beta=1%: PFH = 2.344e-08 /h -> SIL 3 band
SFF = 96.7%, HFT = 1 -> architectural limit SIL 3
Claimable SIL (D, beta=5%) = min(2, 3) = 2
```

Two lessons stand out. First, architecture D barely improves on B at $\beta = 5\%$ because the common cause term $\beta\lambda_D$ dominates, so reducing $\beta$ (separation, diversity, EMC robustness) is worth more than adding diagnostics. Second, the claimable SIL is the minimum of the PFH-based SIL and the architectural limit, and systematic capability can reduce it further.

### Example: Safety Function Specification Record

```yaml
safety_function:
  id: SF-003
  name: Protective stop on interlocked gate opening
  risk_assessment_ref: RA-RC12-H1          # ISO 12100 hazard entry
  required_integrity:
    method: iso13849_1
    plr: d
    pfhd_max_per_hour: 1.0e-6
    equivalent_sil: 2
  functional_behavior:
    trigger: gate_open_or_discrepancy
    action: robot_stop_category_1_then_STO
    safe_state: motion_stopped_torque_removed
    restart: manual_reset_after_gate_closed
  timing:
    max_response_time_ms: 120
    max_stopping_time_ms: 300
  architecture:
    category: 3
    channels: 2
    mttfd_class: high
    dcavg_class: medium
    ccf_score_min: 65
  subsystems:                              # illustrative datasheet values
    - {name: Gate interlock switch, pfhd: 2.0e-8, source: vendor_safety_manual}
    - {name: Safety PLC input/logic/output, pfhd: 5.0e-9, source: vendor_safety_manual}
    - {name: Drive STO function, pfhd: 3.0e-8, source: vendor_safety_manual}
  budget_check:
    sum_pfhd: 5.5e-8                       # must be < 1.0e-6 for PL d
  software:
    sresw: vendor_certified_firmware
    srasw: limited_variability_language, v_model, peer_review_required
  verification:
    - fault_injection_FIT-012
    - response_time_measurement_RTM-009
    - stopping_distance_test_SD-003
  validation_status: pending_commissioning
```

### Example: Safety Application Logic Using PLCopen Function Blocks

Safety PLC application software is normally assembled from vendor-certified function blocks, so the machine builder does not write the diagnostics. The following IEC 61131-3 Structured Text sketch uses the PLCopen Safety block names. Block names, parameter names, and reset behaviour vary by vendor library, so check the library manual.

```iecst
PROGRAM SafetyCell
VAR
    fbEStop   : SF_EmergencyStop;
    fbGate    : SF_GuardMonitoring;
    sEStop    : SAFEBOOL;   (* safe input: emergency stop pushbutton, 2-channel *)
    sGateA    : SAFEBOOL;   (* safe input: gate switch channel A *)
    sGateB    : SAFEBOOL;   (* safe input: gate switch channel B *)
    xReset    : BOOL;       (* non-safe reset pushbutton; evaluated by the blocks *)
    sDriveEnable : SAFEBOOL;(* safe output to drive STO inputs *)
END_VAR

fbEStop(
    Activate     := TRUE,
    S_EStopIn    := sEStop,
    S_StartReset := FALSE,
    S_AutoReset  := FALSE,    (* manual reset required *)
    Reset        := xReset);

fbGate(
    Activate        := TRUE,
    S_GuardSwitch1  := sGateA,
    S_GuardSwitch2  := sGateB,
    DiscrepancyTime := T#200MS,   (* from process safety time analysis *)
    S_StartReset    := FALSE,
    S_AutoReset     := FALSE,
    Reset           := xReset);

(* Drive enable only when both functions are in the safe-to-run state *)
sDriveEnable := fbEStop.S_EStopOut AND fbGate.S_GuardMonitoring;
END_PROGRAM
```

The standard-network reset signal is allowed to trigger a reset but must never be able to bypass a demand. The safety runtime evaluates the dangerous condition, so a standard-PLC fault cannot enable the drive.

### Verification and Validation Activities

| Activity | Purpose | Typical evidence |
| --- | --- | --- |
| Specification review | Confirm every safety function has a defined trigger, action, safe state, response time, and integrity target | Safety requirements specification, reviewed and signed |
| Architecture and calculation review | Verify category, MTTF$_D$, DC, CCF (PL route) or HFT, SFF, PFH, $\beta$, SC (SIL route) | Calculation file, tool report, component data sources |
| Software verification | Verify the application against its specification | Reviews, static analysis, test records, version-controlled project |
| Functional testing | Prove the function triggers and reaches the safe state | Test protocol per safety function |
| Fault injection | Prove diagnostics detect representative faults (wire break, short, stuck contact, discrepancy) | Fault lists per ISO 13849-2 style analysis, results |
| Timing tests | Measure response time and stopping distance in the installed system | Measured values with margin to the required safety distance |
| Environmental and EMC review | Confirm operating conditions match component ratings | Datasheets, test reports |
| Validation in the installed machine | Confirm the function achieves the risk reduction required by the risk assessment, including foreseeable misuse | Validation report linked to the risk assessment |
| Information for use | Provide proof-test, maintenance, and replacement instructions (for example $T_{10D}$ replacement intervals) | Manual sections, maintenance schedule |

### Common Pitfalls

- Treating PL or SIL as a product property instead of the property of a **safety function** implemented by a chain of components.
- Quoting a component's PL or SIL claim limit as if it were the PL or SIL of the whole function.
- Ignoring the 100-year per-channel MTTF$_D$ cap or the $T_{10D}$ mission-time check for wear-out components.
- Claiming high DC without the diagnostic measure actually being implemented (for example, contactor feedback contacts not wired or evaluated).
- Skipping CCF scoring or using the same cable, power supply, and environment for both "redundant" channels.
- Over-reliance on fault exclusions without documented justification.
- Using the simplified method outside its stated assumptions (for example, unusual structures that do not match a designated architecture).
- Letting standard (non-safety) software or networks influence safety outputs, and neglecting the safety communication $PFH$ contribution.
- Forgetting proof tests: PFH equations that depend on $T_1$ assume the test is performed and effective.
- Treating verification as complete without validation against the original risk assessment, including manual modes and fault recovery tasks.
- Changing parameters, firmware, or application logic without change control and re-verification.

**Key Points**

- ISO 13849-1 (PL a to e, categories) and IEC 62061 (SIL 1 to 3, subsystem architectures) are two routes to specify, design, and verify safety-related control functions for machinery. Both depend on the risk assessment.
- Integrity belongs to the safety function and results from architecture, component reliability, diagnostics, common cause control, and systematic measures together.
- ISO 13849-1 centres on category, MTTF$_D$, DC$_{avg}$, and a CCF score of at least 65, with a lookup table or $PFH_D$ values for PL.
- IEC 62061 centres on $\lambda_D$, DC, SFF, HFT, $\beta$, PFH equations, and systematic capability, with the SIL limited by the weakest of PFH, architectural constraints, and SC.
- Common cause failures often dominate the result of redundant designs, so reducing $\beta$ pays off more than extra diagnostics.
- Verification (design matches specification) and validation (design achieves the required risk reduction in the installed machine) are both required, supported by ISO 13849-2 style analysis and testing.
- Robot systems typically combine certified safety PLCs, safe drives (STO, SS1, SLS), and safety networks, and the safety function $PFH$ is the sum across all of them.

**Conclusion**

ISO 13849-1 and IEC 62061 turn the qualitative output of a machinery risk assessment into quantified, auditable requirements on control functions. Engineers working in robotics and automation need to move comfortably between PL and SIL, read vendor safety manuals critically, budget $PFH$ across sensors, logic, networks, and drives, and recognise where a claim is limited by architecture or systematic capability instead of probability alone. A well-run project keeps one traceable chain from hazard to safety function, to integrity target, to design calculation, to verification test, to validation record, so a change anywhere in that chain can be assessed quickly and safely.

**Related Topics**

- ISO 12100 risk assessment and its link to required PL and SIL
- IEC 61508 generic functional safety: SIL, HFT, SFF, and systematic capability
- ISO 10218-1 and ISO 10218-2: industrial robot and robot system safety requirements
- ISO/TS 15066 and collaborative robot safety: speed and separation monitoring, power and force limiting
- IEC 61800-5-2: safe drive functions (STO, SS1, SS2, SLS, SBC)
- IEC 60204-1: electrical equipment of machines, emergency stop and stop categories
- ISO 13850, ISO 14119, ISO 13855: emergency stop, interlocking devices, safety distances
- Safety communication: PROFIsafe, FSoE, CIP Safety, and the black channel principle (IEC 61784-3)
- Safety PLC programming: PLCopen Safety function blocks and limited variability languages
- FMEDA and fault injection testing for diagnostic coverage evidence
- Calculation tools and component libraries (SISTEMA and similar)
- Cybersecurity interaction with functional safety (IEC 62443, IEC TR 63074)