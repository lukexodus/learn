## IEC 62061 and ISO 13849 for Machinery Safety


### Overview

Two standards dominate the design and validation of safety-related control systems on machinery:

- **ISO 13849-1** ("Safety of machinery: Safety-related parts of control systems, Part 1: General principles for design") expresses required and achieved integrity as a **Performance Level (PL)** from a to e.
- **IEC 62061** ("Safety of machinery: Functional safety of safety-related control systems") expresses integrity as a **Safety Integrity Level (SIL)** and uses the concept of **SIL Claim Limit (SIL CL)** for subsystems.

Both standards address the same problem: given a machine risk assessment that calls for a safety-related control function (for example, an interlocked guard door that stops a robot), how do we design the control system so that the function is *reliable enough*, and how do we demonstrate it? They are recognized under machinery regulations (for example, the EU Machinery Directive and its successor regulation, and equivalent national regimes). Either standard can typically be used to demonstrate compliance for electrical safety functions; ISO 13849-1 additionally covers hydraulic, pneumatic, and mechanical technologies, while IEC 62061 is restricted to electrical, electronic, and programmable electronic systems.

Refresher on prerequisite concepts:

- A **safety function** is a control function that achieves or maintains a safe state of the machine with respect to a specific hazard (for example, safe stop on guard opening).
- **Safety Integrity Level (SIL)** is a discrete level (1 to 3 in IEC 62061; up to 4 in the generic IEC 61508) that specifies the required reliability of a safety function.
- The **probability of dangerous failure per hour (PFH)** is the target measure for functions in high-demand or continuous mode, which covers the majority of machinery safety functions.

**Key Points**

- Machinery safety functions are typically in high-demand or continuous mode, so the metric is PFH (per hour), not PFD.
- ISO 13849-1 uses Category, MTTF$_d$, DC, and CCF to determine PL; IEC 62061 combines subsystem PFH values and applies architectural constraints (HFT, SFF) and SIL CL.
- Required integrity comes from the machine's risk assessment (risk graph for PL$_r$; risk estimation methods for required SIL).
- Clause numbers, table values, and applicability differ by edition (for example, IEC 62061:2021 restructured the standard and now covers SRECS design more generally, including non-electrical subsystems in conjunction with ISO 13849-1). Confirm details against the edition in force for the project.

---

### Where These Standards Fit

```mermaid
flowchart TD
    A[ISO 12100: Machinery risk assessment and risk reduction] --> B[Safety function identified with required integrity]
    B --> C{Choose design standard}
    C --> D[ISO 13849-1: required PLr and achieved PL]
    C --> E[IEC 62061: required SIL and achieved SIL via PFH, HFT, SIL CL]
    D --> F[Verification: calculate achieved PL >= PLr]
    E --> G[Verification: calculate PFH and check architectural constraints]
    F --> H[Validation: ISO 13849-2 tests, fault injection]
    G --> H
    H --> I[Documentation, technical file, declaration of conformity]
```

| Related Standard | Role |
| --- | --- |
| ISO 12100 | General principles of machinery risk assessment and risk reduction |
| ISO 13849-2 | Validation of safety-related parts of control systems (fault lists, test methods) |
| IEC 60204-1 | Electrical equipment of machines (stop categories, emergency stop, wiring) |
| IEC 61508 | Generic functional safety standard from which IEC 62061 is derived |
| IEC 61800-5-2 | Safety functions of drives (STO, SS1, SLS, SDI, and others) |
| ISO 13855 | Positioning of safeguards with respect to approach speeds (safety distances) |
| ISO 14119 | Interlocking devices associated with guards |
| ISO 13850 | Emergency stop function principles |
| IEC 61496 | Electro-sensitive protective equipment (light curtains, scanners) |
| ISO 10218 / ISO/TS 15066 | Industrial and collaborative robot safety |

---

### Safety-Related Function Chain

Both standards model a safety function as a chain of *subsystems* (ISO 13849-1 calls them *safety-related parts of a control system, SRP/CS*; IEC 62061 calls them *subsystems* of a *safety-related electrical control system, SRECS*).

```mermaid
flowchart LR
    A[Input: sensor or command device] --> B[Logic: safety relay or safety PLC]
    B --> C[Output: contactors, valves, drive STO]
    C --> D[Actuator: motor, cylinder]
```

| Chain Element | Examples |
| --- | --- |
| Input | Interlock switches, emergency stop pushbuttons, light curtains, safety mats, two-hand controls, enabling switches |
| Logic | Safety relay, safety PLC, safety controller, safety-rated drive logic |
| Output | Safety contactors (with force-guided contacts), safety valves, drive safe torque off (STO) |
| Interconnection | Wiring, safety fieldbus (black channel protocols such as PROFIsafe, CIP Safety, FSoE) |

The integrity of the whole function is the combined effect of all elements, including wiring and communication. A strong logic device cannot compensate for a weak input or output.

---

### ISO 13849-1: Performance Level Method

#### Step 1: Determine the Required Performance Level (PL$_r$)

The standard's Annex A risk graph uses three parameters:

| Parameter | Options |
| --- | --- |
| S: Severity of injury | S1: slight (normally reversible); S2: serious (normally irreversible, including death) |
| F: Frequency and/or duration of exposure | F1: seldom to less often and/or short exposure; F2: frequent to continuous and/or long exposure |
| P: Possibility of avoiding the hazard or limiting harm | P1: possible under specific conditions; P2: scarcely possible |

Commonly published mapping of the risk graph:

| S | F | P | Required PL$_r$ |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

The graph is a guide; the risk assessment (ISO 12100) may justify a different value, with documented reasoning.

#### Step 2: Design the Architecture and Determine the Achieved PL

The achieved PL depends on five interacting factors:

| Factor | Meaning |
| --- | --- |
| Category (B, 1, 2, 3, 4) | Structure and fault behavior of the SRP/CS |
| MTTF$_d$ | Mean time to dangerous failure per channel |
| DC$_{avg}$ | Average diagnostic coverage |
| CCF | Common cause failure measures (scored) |
| Systematic failure avoidance and control | Design, software, and process measures |

#### Categories

| Category | Description | Key Characteristics |
| --- | --- | --- |
| B | Basic | Built with basic safety principles; a fault can lead to loss of the safety function |
| 1 | Well-tried components and principles | Higher MTTF$_d$ through well-tried components (for example, switches with positive opening); a fault can still cause loss of function; no diagnostics required |
| 2 | Test function | The safety function is checked at suitable intervals by a test system; a fault between tests can cause loss of function; the test detects the fault and initiates a safe state |
| 3 | Single-fault tolerant | A single fault does not cause loss of the safety function; some, but not all, faults are detected; accumulation of undetected faults can lead to loss of function |
| 4 | Single-fault tolerant with high detection | A single fault does not cause loss of function; faults are detected at or before the next demand where practicable; accumulation of undetected faults does not cause loss of the function |

```mermaid
flowchart LR
    subgraph Cat 1 or B - single channel
        I1[Input] --> L1[Logic] --> O1[Output]
    end
    subgraph Cat 2 - single channel with test
        I2[Input] --> L2[Logic] --> O2[Output]
        T2[Test equipment] -.monitors.-> L2
        T2 -.monitors.-> O2
    end
    subgraph Cat 3 and 4 - dual channel with cross-monitoring
        I3a[Input 1] --> L3a[Logic 1] --> O3a[Output 1]
        I3b[Input 2] --> L3b[Logic 2] --> O3b[Output 2]
        L3a <-.cross-monitor.-> L3b
        O3a -.feedback.-> L3a
        O3b -.feedback.-> L3b
    end
```

#### MTTF$_d$ Classes (per channel)

| Class | MTTF$_d$ Range |
| --- | --- |
| Low | 3 years $\le$ MTTF$_d$ < 10 years |
| Medium | 10 years $\le$ MTTF$_d$ < 30 years |
| High | 30 years $\le$ MTTF$_d$ $\le$ 100 years (values capped at 100 years) |

The MTTF$_d$ of a channel with several components in series is calculated from their dangerous failure rates:

$$\frac{1}{MTTF_d} = \sum_{i=1}^{N} \frac{1}{MTTF_{d,i}}$$

For components with $B_{10d}$ data (the number of cycles until 10% of a sample fails dangerously), which is typical of electromechanical parts (contactors, switches, valves):

$$MTTF_{d} = \frac{B_{10d}}{0.1 \cdot n_{op}}$$

where $n_{op}$ is the number of operations per year:

$$n_{op} = \frac{d_{op} \cdot h_{op} \cdot 3600\ \text{s/h}}{t_{cycle}}$$

with $d_{op}$ = operating days per year, $h_{op}$ = operating hours per day, and $t_{cycle}$ = mean time between the start of two consecutive cycles (seconds).

**Example: MTTF$_d$ of a Contactor**

A contactor has $B_{10d} = 2{,}000{,}000$ cycles. The machine operates 220 days per year, 16 hours per day, with a cycle time of 30 s.

$$n_{op} = \frac{220 \times 16 \times 3600}{30} = 422{,}400\ \text{cycles/year}$$



$$MTTF_d = \frac{2{,}000{,}000}{0.1 \times 422{,}400} = \frac{2{,}000{,}000}{42{,}240} \approx 47.3\ \text{years}$$

**Output**: about 47.3 years, which falls in the *high* class (30 to 100 years).

The standard also requires a maximum operating-cycle-based lifetime ($T_{10d} = B_{10d}/n_{op}$ for the part, with an assumption that at most 10% of components have failed dangerously by that point), which sets a replacement interval. Here $T_{10d} = 2{,}000{,}000 / 422{,}400 \approx 4.7$ years; mission time is typically limited to 20 years or to the shortest component lifetime, whichever is smaller.

#### Diagnostic Coverage (DC)

| DC Class | Range |
| --- | --- |
| None | DC < 60% |
| Low | 60% $\le$ DC < 90% |
| Medium | 90% $\le$ DC < 99% |
| High | DC $\ge$ 99% |

Typical measures and indicative coverage values (Annex E of ISO 13849-1; values are indicative and depend on implementation):

| Measure | Indicative DC |
| --- | --- |
| Cross monitoring of inputs without dynamic test | 0% to 99%, depending on how often the signal changes |
| Cross monitoring of input signals with dynamic test | 90% |
| Monitoring of outputs by one channel without dynamic test | 0% to 99% |
| Direct monitoring of contactor feedback (positively guided contact) | 99% |
| Fault detection by the process | 0% to 99% (depends on application) |

For a channel with several parts, the standard defines an **average diagnostic coverage** weighted by each part's dangerous failure rate:

$$DC_{avg} = \frac{\dfrac{DC_1}{MTTF_{d,1}} + \dfrac{DC_2}{MTTF_{d,2}} + \cdots}{\dfrac{1}{MTTF_{d,1}} + \dfrac{1}{MTTF_{d,2}} + \cdots}$$

#### Common Cause Failure (CCF)

A scoring procedure (Annex F) awards points for measures such as separation of signal paths, diversity, protection against overvoltage, use of well-tried components, assessment and analysis of failure modes, competence of designers, and environmental controls. A minimum total of **65 points** (out of a possible 100) is required for Categories 2, 3, and 4 to claim the associated PL.

#### Determining the Achieved PL

The standard provides a lookup (Figure 5 and Annex K) relating Category, DC$_{avg}$, and MTTF$_d$ per channel to PL (and to the corresponding average PFH). A simplified summary of typical results:

| Category | DC$_{avg}$ | MTTF$_d$ per channel | Typical Maximum PL |
| --- | --- | --- | --- |
| B | None | Low to medium | a to b |
| 1 | None | High | c |
| 2 | Low to medium | Low to high | a to d |
| 3 | Low | Medium to high | b to d |
| 3 | Medium | Medium to high | c to d |
| 3 | Medium | High | d |
| 4 | High | High | e |

**PL and PFH correspondence (ISO 13849-1)**

| PL | Average probability of dangerous failure per hour (PFH) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

The lookup table is not reproduced in full here; for a definitive determination, use the tables in the standard or a validated calculation tool that implements them.

#### Combining Subsystems (Series Connection)

When a safety function is composed of several SRP/CS in series (for example, input, logic, and output as separate subsystems), the overall PL is limited by the *lowest* PL among them, and a further reduction may apply when several subsystems share the same lowest PL. A commonly cited simplified rule (Table 11 of ISO 13849-1):

| Lowest PL in the chain | Number of subsystems with that lowest PL | Resulting PL |
| --- | --- | --- |
| a | > 3 | Not covered (below a) |
| a | $\le$ 3 | a |
| b | > 2 | a |
| b | $\le$ 2 | b |
| c | > 2 | b |
| c | $\le$ 2 | c |
| d | > 3 | c |
| d | $\le$ 3 | d |
| e | > 3 | d |
| e | $\le$ 3 | e |

If PFH values for each subsystem are available, adding them gives a more accurate combined value (which is the practice in ISO 13849-1 as well):

$$PFH_{total} = \sum_i PFH_i$$

#### Software (SRESW) Requirements in ISO 13849-1

- For **safety-related application software (SRASW)** written in *limited variability languages* (ladder, function block diagram) using certified safety function blocks, the standard provides a set of measures (V-model lifecycle, documented specification, modular design, code review, functional testing, version control).
- Requirements are graded: a set of basic measures applies for PL a to c, and additional measures apply for PL d and e.
- **Embedded software (SRESW)** in components follows the requirements of the component's own certification (or the standard's procedures for PL d/e).

**Key Points**

- PL depends on all five factors together; a high MTTF$_d$ cannot compensate for missing diagnostics at Category 3 or 4.
- The Category alone does not equal PL. Category 3 with low MTTF$_d$ may only reach PL b or c.
- Achieved PL must be $\ge$ PL$_r$ for the safety function.

#### Worked Example: Guard Door Interlock at PL d

**Requirement**: PL$_r$ = d for a guard-door stop function (risk graph result S2, F2, P1).

**Design**:

| Element | Implementation |
| --- | --- |
| Input | Two independent door switches (one magnetic coded, one tongue switch with positive opening), each into a separate channel |
| Logic | Certified safety relay or safety PLC with cross-monitoring and discrepancy detection |
| Output | Two force-guided contactors in series, each with feedback contact monitored by the logic |
| Structure | Category 3 |
| MTTF$_d$ per channel | High (for example, 40 years computed from component B$_{10d}$ data and operating cycles) |
| DC$_{avg}$ | Medium (for example, 90% to 99% from cross-monitoring and contactor feedback) |
| CCF | 70 points from the scoring table (above 65) |

**Result**: Category 3, high MTTF$_d$, medium DC$_{avg}$, and CCF above 65 correspond to **PL d** in the standard's lookup.

**Conclusion**: achieved PL d $\ge$ PL$_r$ d, so the design satisfies the requirement, subject to verification of software, systematic measures, and validation testing.

---

### IEC 62061: SIL Method

#### Overview

IEC 62061 derives from IEC 61508 and adapts it for machinery. It specifies a process for designing an SRECS and quantifies its performance with the **PFH** measure. Machinery functions rarely need SIL 4, so IEC 62061 covers SIL 1 to 3.

| SIL | PFH (per hour) |
| --- | --- |
| 1 | $\ge 10^{-6}$ to $< 10^{-5}$ |
| 2 | $\ge 10^{-7}$ to $< 10^{-6}$ |
| 3 | $\ge 10^{-8}$ to $< 10^{-7}$ |

#### Determining the Required SIL

The required SIL comes from the risk assessment. Earlier editions used a severity, frequency and duration of exposure, probability of a hazardous event, and probability of avoidance scoring (Class $C_l$ from the sum of frequency, probability, and avoidance scores) table. The overall method is the same idea as the ISO 13849-1 risk graph: greater severity, more frequent exposure, and harder avoidance imply a higher required integrity. The edition in use specifies its exact scoring tables; the standard also allows the ISO 13849-1 risk graph result (PL$_r$) to be mapped to a target SIL/PFH for consistency.

#### Safety Requirements Specification (SRS)

IEC 62061 requires a documented SRS for each safety function, covering:

| Element | Content |
| --- | --- |
| Function description | What triggers the function and the resulting safe state |
| Required integrity | Target SIL and PFH limit |
| Response time | Maximum time from demand to safe state |
| Operating modes | Modes where the function is active, muted, or bypassed |
| Reset and restart behavior | Manual/automatic and monitored reset |
| Fault reaction | Behavior on detected faults |
| Environmental conditions | Temperature, EMC, vibration, and so on |
| Interfaces | Relationships to other functions and controls |

#### Subsystem Architecture and Architectural Constraints

Each subsystem is classified by its architecture (basic subsystem architectures A to D in earlier editions correspond to 1oo1, 1oo2, 1oo1D, and 1oo2D structures) and has:

- **Hardware fault tolerance (HFT)**: HFT 0 means a single fault can cause loss of the function; HFT 1 means the function tolerates one fault.
- **Safe failure fraction (SFF)**:

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

- **Architectural constraints** limiting the maximum **SIL claim limit (SIL CL)** of the subsystem based on HFT and SFF (following the same logic as IEC 61508 Route 1H).

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| < 60% | Not allowed | SIL 1 | SIL 2 |
| 60% to < 90% | SIL 1 | SIL 2 | SIL 3 |
| 90% to < 99% | SIL 2 | SIL 3 | SIL 3 |
| $\ge$ 99% | SIL 3 | SIL 3 | SIL 3 |

This table corresponds to the Type B (complex component) row form used in machinery contexts; for the exact form (including Type A relaxations) confirm against the edition of the standard.

#### PFH Calculation for Subsystems

For a **1oo1** subsystem (single channel), the PFH is simply the dangerous undetected failure rate:

$$PFH_{1oo1} = \lambda_{DU}$$

For a **1oo2** subsystem (two channels, either sufficient to perform the function), a commonly used simplified form for high-demand mode (with proof-test/diagnostic test interval $T_2$, imperfect independence captured by $\beta$) is:

$$PFH_{1oo2} \approx 2(1-\beta)^2\lambda_{DU}^2\, T_1 + \beta\,\lambda_{DU}$$

for undiagnosed channels, with $T_1$ the proof-test interval or mission time. With diagnostics, formulas incorporate $\lambda_{DD}$, the diagnostic test interval $T_2$, and a diagnostic-specific $\beta_D$ (Annex of IEC 62061; also IEC 61508-6). These simplified expressions are approximations; consult the standard's formulas or a validated tool for definitive results.

#### Combining Subsystems

The PFH of the complete safety function is the sum of the PFH values of its series subsystems:

$$PFH_{SF} = PFH_{input} + PFH_{logic} + PFH_{output} + PFH_{comm}$$

If a subsystem is a certified component with a manufacturer-specified PFH, that value is used directly. The overall SIL is then determined from $PFH_{SF}$, **capped** by the lowest SIL CL among the subsystems.

**Example: PFH Sum for a Light Curtain Function**

| Subsystem | Data Source | PFH (per hour) | SIL CL |
| --- | --- | --- | --- |
| Type 4 light curtain | Manufacturer data | $7.0\times10^{-9}$ | 3 |
| Safety PLC (standard input/output modules) | Manufacturer data | $2.0\times10^{-9}$ | 3 |
| Two contactors, dual channel with feedback | Calculated from $B_{10d}$, DC, $\beta$ | $6.0\times10^{-9}$ | 3 |

$$PFH_{SF} = 7.0\times10^{-9} + 2.0\times10^{-9} + 6.0\times10^{-9} = 1.5\times10^{-8}\ \text{per hour}$$

**Output**: $PFH_{SF} = 1.5\times10^{-8}$ per hour, which falls in the SIL 3 range ($10^{-8}$ to $10^{-7}$). Every subsystem has SIL CL 3, so the function can be claimed at SIL 3, provided systematic requirements, software requirements, and validation are met.

#### Software Requirements in IEC 62061

The standard sets requirements on **application software** for the SRECS, especially for limited variability language programs, aligned with IEC 61508-3. Common themes:

- A software safety requirements specification traceable to the SRS.
- Modular structure, use of certified function blocks and libraries.
- Code review and functional testing, including negative tests.
- Configuration management and change control.
- Protection against unauthorized change (for example, program signature).

---

### Comparison of ISO 13849-1 and IEC 62061

| Aspect | ISO 13849-1 | IEC 62061 |
| --- | --- | --- |
| Integrity scale | Performance Level a to e | SIL 1 to 3 (via SIL CL for subsystems) |
| Technologies covered | Electrical, hydraulic, pneumatic, mechanical | Electrical, electronic, programmable electronic (recent edition also addresses combining with non-electrical subsystems via ISO 13849-1) |
| Key parameters | Category, MTTF$_d$, DC$_{avg}$, CCF | PFH, HFT, SFF, $\beta$, SIL CL |
| Design approach | Predefined architecture categories (B, 1 to 4) with lookup table | Free-form architectures via subsystems, calculated PFH |
| Component data | MTTF$_d$, B$_{10d}$, DC | Failure rates ($\lambda_S$, $\lambda_{DD}$, $\lambda_{DU}$), PFH, B$_{10d}$ |
| Ease of use | Simpler, predefined tables, widely used with calculation tools | More flexible, can be more calculation intensive |
| Derived from | Category-based approach (from EN 954-1) | IEC 61508 |
| Typical users | Machine builders across technologies | Machine builders with complex programmable electronic safety systems |

#### Mapping Between PL and SIL

An approximate correspondence based on PFH ranges:

| PL | PFH Range (per hour) | Approximate SIL |
| --- | --- | --- |
| a | $10^{-5}$ to $< 10^{-4}$ | None |
| b | $3\times10^{-6}$ to $< 10^{-5}$ | SIL 1 |
| c | $10^{-6}$ to $< 3\times10^{-6}$ | SIL 1 |
| d | $10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $10^{-8}$ to $< 10^{-7}$ | SIL 3 |

The correspondence is used for comparing results and for combining components rated under different schemes. It does not replace applying the chosen standard's own procedures, because architectural constraints, systematic requirements, and calculation methods differ.

---

### Choosing Between the Two Standards

```mermaid
flowchart TD
    A[Start: safety function defined] --> B{Non-electrical technology involved, e.g. hydraulic or pneumatic?}
    B -- Yes --> C[ISO 13849-1 is the natural choice]
    B -- No --> D{Complex programmable electronic design or customer specifies SIL?}
    D -- Yes --> E[IEC 62061 or ISO 13849-1 as agreed]
    D -- No --> F[ISO 13849-1 with category architecture and tools]
    C --> G[Document choice and justify in technical file]
    E --> G
    F --> G
```

| Situation | Practical Consideration |
| --- | --- |
| Component vendors publish both PL and SIL/PFH data | Either method can be used; ensure the same operating assumptions apply |
| Customer or industry specification names PL or SIL | Follow the specified scheme |
| Predefined safety function blocks with certified PL/SIL | Use vendor safety manual and libraries; the design task reduces to composition and verification |
| Mixed technologies (electrical plus pneumatic) | ISO 13849-1, or IEC 62061 in combination with ISO 13849-1 subsystems under the newer edition |

---

### Common Safety Functions on Machinery

| Safety Function | Typical Elements | Common Target |
| --- | --- | --- |
| Emergency stop (ISO 13850) | E-stop devices with positive opening contacts, safety relay or PLC, contactors or STO | PL c to e depending on risk (commonly PL d) |
| Interlocked guard (ISO 14119) | Coded or guard-locking switches, safety logic | PL c to e |
| Light curtain or scanner stop (IEC 61496) | Type 2 or Type 4 ESPE, safety logic, output devices | PL c to e; Type 4 commonly used for PL e |
| Two-hand control (ISO 13851) | Two-hand control device with synchronous actuation monitoring | PL c to e (type IIIA/B/C classes) |
| Enabling device | Three-position enabling switch | Typically PL d |
| Safe torque off (IEC 61800-5-2) | Drive STO inputs, dual-channel wiring | PL d to e, SIL 2 to 3 (per drive certification) |
| Safely limited speed / position | Safety-rated drive with encoder(s), safe monitoring | PL d to e |
| Muting | Muting sensors, safety logic, muting lamp | Per application; requires careful design to avoid defeat |

---

### Verification, Validation, and Documentation

#### Verification (Design Analysis)

- Calculate achieved PL or SIL from the architecture and component data.
- Confirm that all required categories, MTTF$_d$ classes, DC$_{avg}$, and CCF scoring are documented and consistent.
- Check that fault lists (per ISO 13849-2 tables) are evaluated: faults in each component type are considered, and fault exclusions are justified.
- Use a validated calculation tool where possible and record the version and parameters.

#### Validation (Functional and Fault Testing)

ISO 13849-2 provides validation guidance and fault lists (for example, contacts fail to open, short circuit between conductors, stuck output, loss of supply). Typical validation tests:

| Test | Expected Result |
| --- | --- |
| Trigger the safety function (open guard, break light beam, press E-stop) | Machine reaches safe state within the response time |
| Inject single faults (open one channel, short conductors, block a contactor) | Fault detected per the design claim; function retained (Category 3 and 4) or safe state entered |
| Check reset and restart behavior | No automatic restart where not intended |
| Test behavior on power loss and recovery | Safe state maintained; no unexpected start |
| Verify stopping time and safety distance | Meets calculations (for example per ISO 13855) |
| Check software signature and configuration | Matches validated version |

#### Documentation (Technical File)

| Item | Content |
| --- | --- |
| Risk assessment record | Hazards, risk estimation, required PL$_r$ or SIL |
| Safety function specification | Trigger, action, response time, integrity, reset |
| Architecture and circuit diagrams | Categories, channels, diagnostics |
| Component data | B$_{10d}$, MTTF$_d$, PFH, certificates, safety manuals |
| Calculations | MTTF$_d$, DC$_{avg}$, CCF score, PL or PFH results |
| Software documentation | Specification, program listing, review and test records, version |
| Validation report | Test plan, results, deviations, sign-off |
| User information | Maintenance intervals, proof-test and replacement schedules |

---

### PLC-Related Design Practices

| Practice | Rationale |
| --- | --- |
| Use a certified safety PLC or safety module for safety functions, with certified instruction blocks | Retains the systematic capability and PL/SIL claims |
| Keep the standard control program separate from the safety program | Prevents unverified logic from affecting safety outputs |
| Route safety I/O through dual-channel inputs and outputs with test pulses where required | Supports Category 3 and 4 diagnostics |
| Monitor contactor and valve feedback (force-guided contacts) | Detects welded contacts, allowing high DC |
| Use safe fieldbus protocols certified for the required PL/SIL | Treats the network as a black channel with safety layer protection |
| Apply drive-integrated safety (STO, SS1, SLS) where available | Reduces external components and improves stopping performance |
| Minimize bypass and muting; define strict conditions | Prevents defeating safeguards |
| Record and protect the validated safety program (signatures, access control) | Supports change control |

**Example: Computing PFH from Component Data (Structured Text Concept for a Spreadsheet-Style Calculation)**

```iecst
// Conceptual helper illustrating the calculation flow (not a certified safety function).
// Real safety calculations are performed with validated tools or documented spreadsheets.
FUNCTION CalcMTTFd : REAL
VAR_INPUT
    rB10d       : REAL;   // Cycles until 10 percent fail dangerously
    rDaysYear   : REAL;   // Operating days per year
    rHoursDay   : REAL;   // Operating hours per day
    rCycleTime_s: REAL;   // Seconds between cycle starts
END_VAR
VAR
    rNop : REAL;          // Operations per year
END_VAR

IF rCycleTime_s > 0.0 THEN
    rNop := (rDaysYear * rHoursDay * 3600.0) / rCycleTime_s;
    IF rNop > 0.0 THEN
        CalcMTTFd := rB10d / (0.1 * rNop);   // Years
    ELSE
        CalcMTTFd := 0.0;
    END_IF
ELSE
    CalcMTTFd := 0.0;
END_IF
END_FUNCTION
```

The function only demonstrates the arithmetic; the standard also caps MTTF$_d$ per channel at 100 years and requires evaluating $T_{10d}$ against the mission time.

---

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Assuming a "PL e" component makes the whole function PL e | The chain is limited by the weakest subsystem and by combination rules |
| Using default component data without checking operating conditions | Incorrect MTTF$_d$ or PFH; component lifetime (T$_{10d}$) may be shorter than the machine life |
| Claiming high DC without an actual monitoring mechanism | Overstated PL; diagnostics must exist and be effective |
| Ignoring fault exclusions' conditions | Fault exclusions (for example, for wiring in protected ducts) are only valid under stated conditions |
| Neglecting CCF scoring | Category 3 or 4 claims can fail the 65-point requirement |
| Treating validation as optional | Calculation alone does not demonstrate correct implementation |
| Mixing PL and SIL data without care | Different calculation assumptions can hide inconsistencies |
| Using standard PLC logic for safety functions | The safety claim is not supported without certified hardware and software measures |
| No mission time or replacement plan | Component wear-out (especially contactors, relays) invalidates calculated values over time |
| Not reassessing after changes | Modifications may change architecture, diagnostics, or exposure assumptions |

---

### Summary

- ISO 13849-1 and IEC 62061 are the two principal standards for designing and verifying safety-related control functions on machinery. ISO 13849-1 uses Performance Levels (a to e) derived from Category, MTTF$_d$, DC, and CCF; IEC 62061 uses SIL (1 to 3) derived from PFH calculations, architectural constraints (HFT, SFF), and SIL claim limits.
- Both start from the machine risk assessment (ISO 12100), which provides the required PL$_r$ or SIL for each safety function.
- A safety function is analyzed as a chain of subsystems (input, logic, output, communication), and the overall integrity depends on all of them.
- ISO 13849-1 offers a structured route with predefined categories and lookup tables; IEC 62061 offers flexible architectures with calculation of PFH.
- Verification (calculation and analysis), validation (functional and fault testing per ISO 13849-2), software discipline, and thorough documentation are all required to support conformity.
- Table values, edition changes, and applicable regulations vary. Confirm against the current editions of the standards, harmonization status in the jurisdiction, and the safety manuals of the components used.

**Related Topics**

- Machinery risk assessment with ISO 12100
- B$_{10d}$, MTTF$_d$, and DC$_{avg}$ calculation and tool usage (for example, vendor safety calculators)
- Safety distance calculation (ISO 13855) and safeguard positioning
- Emergency stop, interlocking (ISO 14119), and two-hand control implementation
- Safe drive functions: STO, SS1, SLS, SDI, and SLP (IEC 61800-5-2)
- Certified safety PLC programming and safety function block libraries
- Safety networks: PROFIsafe, CIP Safety, FSoE, and black channel principle
- Validation planning and fault-injection testing (ISO 13849-2)
- Muting, bypass, and override design for safeguards
- Robot and collaborative application safety (ISO 10218, ISO/TS 15066)