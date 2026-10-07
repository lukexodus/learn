## Safety Integrity Levels and Performance Levels


### Overview

Safety Integrity Levels (SIL) and Performance Levels (PL) are discrete scales that express how much risk reduction a safety function must deliver and how well a given implementation delivers it. In Industrial Networks & Communication Protocols, they are the quantitative targets against which safety controllers, safety I/O, safe drives, and safety communication protocols are specified, certified, and combined into complete safety functions.

- **SIL** is defined by IEC 61508 (generic), IEC 62061 (machinery), and IEC 61511 (process industry). It is used in the electrical, electronic, and programmable electronic (E/E/PE) domain.
- **PL** is defined by ISO 13849-1 (machinery). It applies to all technologies, including hydraulic, pneumatic, and mechanical elements.

**Key Points**

- Both scales describe the tolerable probability of dangerous failure of a safety function, not of an individual component.
- A required level (SIL target or PLr) comes from risk assessment. An achieved level (SIL or PL) comes from architecture, reliability data, diagnostics, and development process rigor.
- Achieving a level requires satisfying several independent criteria simultaneously: a quantitative failure measure, architectural constraints, and systematic capability or software and process requirements. The weakest criterion governs.
- SIL and PL are roughly comparable by PFH band but are not interchangeable in a formal sense.
- Safety network protocols consume a share of the PFH budget through their residual error rate.
- Numerical bands are drawn from the standards as commonly published. Consult the current edition of each standard for normative tables.

---

### Underlying Concepts

#### Safety Function and Integrity

Safety integrity is the probability that a safety function performs as required under stated conditions within a stated period. It has two components:

| Component | Origin | Addressed By |
| --- | --- | --- |
| Random hardware integrity | Physical degradation, random failures | Failure rates, redundancy, diagnostics, proof tests |
| Systematic integrity | Specification, design, software, or process errors | Lifecycle rigor, verification and validation, competence, configuration control |

#### Failure Rate Decomposition

The total failure rate of an element is partitioned by effect and detectability:

$$\lambda = \lambda_{SD} + \lambda_{SU} + \lambda_{DD} + \lambda_{DU}$$

where $\lambda_{SD}$ and $\lambda_{SU}$ are safe detected and undetected failure rates, and $\lambda_{DD}$ and $\lambda_{DU}$ are dangerous detected and undetected failure rates. Dangerous undetected failures dominate the residual risk.

Diagnostic coverage:

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

Safe Failure Fraction:

$$SFF = \frac{\lambda_{S} + \lambda_{DD}}{\lambda_{S} + \lambda_{DD} + \lambda_{DU}}$$

#### Demand Modes

| Mode | Definition | Metric |
| --- | --- | --- |
| Low demand | Demanded no more than once per year | $PFD_{avg}$ |
| High demand | Demanded more than once per year | $PFH$ (per hour) |
| Continuous | Safety function always active | $PFH$ |

Machinery safety functions are generally treated as high-demand or continuous, so PFH is the primary metric for both SIL (in IEC 62061) and PL (in ISO 13849-1).

---

### Safety Integrity Levels (SIL)

#### Target Failure Measures

| SIL | $PFD_{avg}$ (low demand) | $PFH$ per hour (high demand / continuous) |
| --- | --- | --- |
| 1 | $\geq 10^{-2}$ to $< 10^{-1}$ | $\geq 10^{-6}$ to $< 10^{-5}$ |
| 2 | $\geq 10^{-3}$ to $< 10^{-2}$ | $\geq 10^{-7}$ to $< 10^{-6}$ |
| 3 | $\geq 10^{-4}$ to $< 10^{-3}$ | $\geq 10^{-8}$ to $< 10^{-7}$ |
| 4 | $\geq 10^{-5}$ to $< 10^{-4}$ | $\geq 10^{-9}$ to $< 10^{-8}$ |

Risk reduction factor for low-demand functions:

$$RRF = \frac{1}{PFD_{avg}}$$

SIL 4 is uncommon in machinery and is mostly encountered in rail, nuclear, and similar sectors.

#### The Three Criteria for Claiming a SIL

```mermaid
flowchart TD
    A[Claim SIL N for a subsystem] --> B[1. Quantitative:<br/>PFH or PFDavg within band]
    A --> C[2. Architectural constraints:<br/>HFT and SFF permit SIL N]
    A --> D[3. Systematic capability:<br/>SC >= N, lifecycle and software rigor]
    B --> E{All three met?}
    C --> E
    D --> E
    E -->|Yes| F[SIL N claimed]
    E -->|No| G[Claim limited to lowest satisfied level]
```

1. **Quantitative (probabilistic) requirement:** The computed PFH or $PFD_{avg}$ must fall within the SIL band.
2. **Architectural constraints:** Hardware Fault Tolerance (HFT) and Safe Failure Fraction (SFF) limit the maximum SIL a subsystem can claim, regardless of how small the computed PFH is.
3. **Systematic capability (SC):** The subsystem must be developed with processes that avoid and control systematic faults to the claimed level. A component with systematic capability SC 2 cannot be used to claim SIL 3 in a single-channel configuration. In a properly designed redundant architecture, systematic capability may be reduced by one level only under conditions defined in the standard, such as sufficient independence and diversity.

#### Hardware Fault Tolerance and Subsystem Types

HFT of $N$ means $N+1$ faults are needed to lose the safety function.

- **Type A subsystems:** Components with well-defined failure modes, proven field behavior, and complete failure data (relays, discrete components).
- **Type B subsystems:** Complex components such as microcontrollers and ASICs, where failure behavior is not fully defined.

Illustrative Route 1H architectural constraint table (IEC 61508-2, summarized; verify against the edition in use):

| SFF | Type A, HFT 0 | Type A, HFT 1 | Type B, HFT 0 | Type B, HFT 1 |
| --- | --- | --- | --- | --- |
| < 60% | SIL 1 | SIL 2 | Not allowed | SIL 1 |
| 60% to < 90% | SIL 2 | SIL 3 | SIL 1 | SIL 2 |
| 90% to < 99% | SIL 3 | SIL 4 | SIL 2 | SIL 3 |
| $\geq$ 99% | SIL 3 | SIL 4 | SIL 3 | SIL 4 |

Route 2H is an alternative that allows reliability data from field experience with required statistical confidence, rather than SFF-based tables.

#### Simplified Probability Formulas

For a 1oo1 channel with proof-test interval $T_1$ (low demand, perfect proof test):

$$PFD_{avg} \approx \frac{\lambda_{DU} T_1}{2}$$

For a 1oo2 architecture with common cause factor $\beta$:

$$PFD_{avg} \approx \frac{(\lambda_{DU} T_1)^2}{3} + \frac{\beta \lambda_{DU} T_1}{2}$$

For a 1oo1 channel in high-demand or continuous mode, the dangerous failure rate approximates the PFH:

$$PFH \approx \lambda_{DU}$$

[Inference: these are first-order approximations. IEC 61508-6 and IEC 62061 provide fuller expressions including diagnostic coverage, diagnostic test interval, repair time, imperfect proof testing, and mission time. Results from simplified and full models differ.]

#### Determining the Required SIL

The required SIL is derived from risk assessment, not chosen arbitrarily.

| Method | Typical Domain | Idea |
| --- | --- | --- |
| Risk graph | Machinery, process | Qualitative parameters (consequence, exposure, avoidance, demand rate) map to SIL |
| Risk matrix | Machinery (IEC 62061 style) | Severity combined with probability class yields SIL |
| LOPA (Layer of Protection Analysis) | Process (IEC 61511) | Quantifies initiating event frequency, independent protection layers, and tolerable frequency |
| Quantitative risk analysis | Any | Compares computed risk to a tolerable risk target |

In IEC 62061, risk parameters include severity (Se), frequency and duration of exposure (Fr), probability of occurrence of a hazardous event (Pr), and probability of avoiding or limiting harm (Av). The outcome is SIL 1, 2, 3, or "other measures" when the risk is low enough that a safety integrity requirement is not demanded.

For LOPA, the required risk reduction is:

$$RRF_{required} = \frac{f_{initiating} \times \prod PFD_{IPL}}{f_{tolerable}}\ \text{inverted as}\ \ PFD_{SIF} \leq \frac{f_{tolerable}}{f_{initiating} \times \prod PFD_{IPL}}$$

where $f_{initiating}$ is the initiating event frequency, $PFD_{IPL}$ the probabilities of failure of independent protection layers, and $f_{tolerable}$ the tolerable event frequency.

---

### Performance Levels (PL)

#### Levels and PFH Bands

| PL | $PFH$ per hour |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

#### Required Performance Level (PLr)

ISO 13849-1 Annex A provides a risk graph with three parameters:

| Parameter | Options |
| --- | --- |
| S: severity of injury | S1 slight (normally reversible), S2 serious (normally irreversible, including death) |
| F: frequency and/or duration of exposure | F1 seldom to quite often and/or short; F2 frequent to continuous and/or long |
| P: possibility of avoiding the hazard or limiting harm | P1 possible under specific conditions; P2 scarcely possible |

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

#### Parameters Determining Achieved PL

The achieved PL of an SRP/CS is determined by the combination of:

| Parameter | Meaning | Ranges |
| --- | --- | --- |
| Category | Structure and fault behavior (B, 1, 2, 3, 4) | See below |
| $MTTF_D$ | Mean time to dangerous failure per channel | Low: 3 to < 10 years; Medium: 10 to < 30 years; High: 30 to 100 years (capped at 100 years) |
| $DC_{avg}$ | Average diagnostic coverage | None: < 60%; Low: 60% to < 90%; Medium: 90% to < 99%; High: $\geq$ 99% |
| CCF | Common cause failure score | At least 65 of 100 points for categories 2, 3, 4 |
| Systematic measures and software | Fault avoidance and control, V-model software | Scaled to PLr |

$$MTTF_D = \frac{1}{\lambda_D}$$

For components in series within one channel:

$$\frac{1}{MTTF_D} = \sum_{i=1}^{n}\frac{1}{MTTF_{D,i}}$$

For a symmetrical redundant (two-channel) system, the combined value is:

$$MTTF_D = \frac{2}{3}\left(MTTF_{D,C1} + MTTF_{D,C2} - \frac{1}{\frac{1}{MTTF_{D,C1}} + \frac{1}{MTTF_{D,C2}}}\right)$$

Average diagnostic coverage across blocks in a channel:

$$DC_{avg} = \frac{\sum_i \frac{DC_i}{MTTF_{D,i}}}{\sum_i \frac{1}{MTTF_{D,i}}}$$

#### Designated Architectures

| Category | Structure | Principle | Maximum PL |
| --- | --- | --- | --- |
| B | Single channel | Basic safety principles, withstand expected influences | b |
| 1 | Single channel | Well-tried components and principles | c |
| 2 | Single channel plus test equipment | Periodic function test by test channel | d |
| 3 | Dual channel | Single fault does not cause loss of function; some faults detected | d |
| 4 | Dual channel | Single fault does not cause loss; accumulation of faults considered; high DC | e |

```mermaid
flowchart LR
    subgraph C2[Category 2]
        I2[Input] --> L2[Logic] --> O2[Output]
        TE[Test Equipment] -.tests.-> I2
        TE -.tests.-> L2
        OTE[Output of Test Equipment] -.monitors.-> O2
    end
    subgraph C3[Category 3 / 4]
        I3A[Input A] --> L3A[Logic A] --> O3A[Output A]
        I3B[Input B] --> L3B[Logic B] --> O3B[Output B]
        L3A <-.cross monitoring.-> L3B
        O3A -.feedback.-> L3A
        O3B -.feedback.-> L3B
    end
```

The standard provides a lookup (Annex K) that maps category, $MTTF_D$ band, and $DC_{avg}$ to PL and an approximate PFH. The assumed mission time is 20 years.

---

### Comparing SIL and PL

#### Approximate PFH-Band Correspondence

| PL | Approximate SIL by PFH band |
| --- | --- |
| a | None |
| b | SIL 1 |
| c | SIL 1 |
| d | SIL 2 |
| e | SIL 3 |

This correspondence is based on PFH ranges only. SIL and PL differ in how they treat architecture, diagnostics, and systematic requirements, so a PL e claim is not automatically a SIL 3 claim and vice versa [Inference: manufacturers often publish both values for the same product, but each is established by its own standard's method].

| Aspect | SIL (IEC 61508 / 62061) | PL (ISO 13849-1) |
| --- | --- | --- |
| Number of levels | 1 to 4 (3 used in machinery) | a to e |
| Technology scope | E/E/PE (62061 later editions broader, edition-dependent) | All technologies |
| Architectural basis | HFT and SFF | Categories, $MTTF_D$, $DC_{avg}$, CCF |
| Systematic requirement | Systematic capability, full lifecycle | Systematic measures, software requirements scaled by PLr |
| Mission time assumption | Defined per application | 20 years |
| Residual risk metric | PFH or $PFD_{avg}$ | PFH |

---

### Combining Subsystems and Networks

A safety function usually spans several subsystems: sensor, logic solver, final element, and often a safety network. For series subsystems, PFH values add:

$$PFH_{SF} = \sum_{i=1}^{n} PFH_i$$

**Example: Networked safety function targeting SIL 3 / PL e**

| Subsystem | Implementation | PFH (per hour) |
| --- | --- | --- |
| Sensor | Dual-channel interlock (Category 4) | $1.5 \times 10^{-8}$ |
| Safety network | Black channel protocol, residual error contribution | $1.0 \times 10^{-9}$ |
| Logic | Safety PLC | $2.0 \times 10^{-9}$ |
| Final element | Drive with STO, dual channel | $4.0 \times 10^{-9}$ |

$$PFH_{SF} = 1.5\times10^{-8} + 1.0\times10^{-9} + 2.0\times10^{-9} + 4.0\times10^{-9} = 2.2\times10^{-8}\ \text{per hour}$$

This falls within both the SIL 3 band ($10^{-8}$ to $< 10^{-7}$) and the PL e band, but the claim holds only if each subsystem also meets its architectural constraints (HFT and SFF, or category, $MTTF_D$, DC, CCF) and systematic capability. All values above are illustrative.

#### Budget Allocation

A common practice is to apportion the target PFH across subsystems. For a SIL 3 target of $10^{-7}$ per hour, a typical allocation could reserve a fraction for the safety communication layer, so that standard network infrastructure does not erode the budget. Safety protocol certifications under IEC 61784-3 state a residual error rate, and profile guidance commonly limits a protocol's contribution to a small percentage of the budget per profile [Inference: confirm the exact figure for the specific protocol from its certificate and installation guidelines].

#### ISO 13849-1 Combination Rule

When subsystems are combined using PL values rather than PFH values, the achieved PL is determined by the lowest PL among the subsystems and the number of subsystems at that lowest level. The standard provides a table. For example, a larger number of subsystems at the same PL can reduce the overall result by one level.

---

### Safety Levels over Industrial Networks

Safety communication protocols (PROFIsafe, CIP Safety, FSoE, openSAFETY, and others) are certified to IEC 61784-3 using the **black channel** principle: the transport network is assumed to have no safety properties, and the safety layer at each endpoint detects corruption, repetition, loss, insertion, incorrect sequence, delay, and masquerade.

Safety layer measures contributing to the integrity claim:

| Communication Error | Typical Measure |
| --- | --- |
| Corruption | Extended CRC over safety data |
| Repetition, incorrect sequence, loss | Sequence counters |
| Unacceptable delay | Watchdog timeout |
| Insertion, masquerade | Unique connection or safety address |

The residual error rate depends on the CRC polynomial, message length, and bit error assumptions. For a CRC of $n$ bits, the probability of an undetected random corruption is on the order of:

$$P_{undetected} \approx 2^{-n}$$

[Inference: actual residual error rates are computed by the protocol vendor and certification body using bit error probability models, and they differ from this simple bound.]

Design points:

- **Both ends must support the target level.** The F-host, F-device, and the protocol stack must be certified to at least the SIL or PL required.
- **Watchdog times affect availability and response time,** not the integrity level directly, but they are part of the response time that must remain below the maximum permitted time for the hazard.
- **Standard (non-safe) network components** may be used between endpoints without affecting the SIL claim as long as the installation guidelines of the protocol are respected (for example, limits on network load, topology, or devices).
- **Cybersecurity** is a prerequisite for sustaining integrity. Unauthorized modification of safety configuration or logic invalidates the safety case.

---

### Systematic Capability, Software, and Lifecycle

| Level Concept | SIL | PL |
| --- | --- | --- |
| Fault avoidance during development | Safety lifecycle per IEC 61508 | Systematic failure measures per ISO 13849-1 |
| Software requirements | IEC 61508-3 techniques graded by SIL | SRESW and SRASW requirements graded by PLr |
| Verification and validation | Required, with independence scaled by SIL | ISO 13849-2 validation |
| Assessment independence | Increases with SIL (person, department, organization) | Typically by competent persons, per project and legal context |

Software development guidance common to both standards: V-model lifecycle, modular and traceable design, coding standards, restricted language subsets, static analysis, structural test coverage, configuration management, and tool qualification.

---

### Worked Example: Deriving and Verifying PL for an E-Stop Function

**Scenario:** An emergency stop on a packaging machine removes power from a servo drive.

1. **Risk graph:** Severity S2 (serious injury), frequency F1 (infrequent exposure), avoidance P2 (hard to avoid) gives PLr = d.
2. **Architecture choice:** Category 3 with a dual-channel E-stop device, a safety relay or safety PLC input, and two redundant contactors with feedback (force-guided contacts monitored).
3. **Data collection:**

| Block | $MTTF_D$ (years) | $DC$ |
| --- | --- | --- |
| E-stop device (per channel, with fault exclusion for mechanical failure justified) | 100 | 0% to 60% |
| Safety relay logic (per channel) | 150 (capped at 100) | 99% |
| Contactor (per channel) | 40 | 99% via feedback |

4. **Channel $MTTF_D$:** Combine blocks in series.

$$\frac{1}{MTTF_D} = \frac{1}{100} + \frac{1}{100} + \frac{1}{40} = 0.01 + 0.01 + 0.025 = 0.045 \Rightarrow MTTF_D \approx 22.2\ \text{years (medium)}$$

5. **$DC_{avg}$** is weighted by the block failure rates. If the result is 90% to < 99%, the class is medium.
6. **CCF score:** Evaluate the measures (separation, diversity, overvoltage protection, environmental testing) and confirm at least 65 points.
7. **Lookup:** Category 3, medium $MTTF_D$, medium $DC_{avg}$ is expected to give PL d, which equals PLr. [Inference: confirm using the exact table or the standard's Markov-based calculation in the current edition, since band boundaries and combined values matter.]
8. **Verify software and systematic measures** (for the safety relay, the manufacturer's certification covers them; for application logic in a safety PLC, apply SRASW requirements).
9. **Validate** per ISO 13849-2 with fault injection tests: wire break, short circuit, contactor welding, and loss of supply.

---

### Common Pitfalls

- Treating a component's "SIL 3" or "PL e" label as a certificate for the whole safety function. Only the verified combination of sensor, logic, final element, and network achieves the level.
- Satisfying the PFH value but ignoring architectural constraints or systematic capability, which silently cap the claimable level.
- Using $MTTF_D$, $\lambda_{DU}$, or proof-test assumptions outside the manufacturer's stated operating conditions (temperature, duty cycle, switching frequency).
- Capping or failing to cap $MTTF_D$ at 100 years per channel in ISO 13849-1 calculations.
- Counting diagnostic coverage that is not actually exercised at the assumed test rate (diagnostic test interval must be much shorter than the demand interval, especially for Category 2).
- Overestimating CCF scores without documented evidence.
- Treating SIL and PL as equivalent in legal or certification claims.
- Omitting the safety network's residual error contribution and response time from the budget.
- Applying a low-demand $PFD_{avg}$ formula to a continuous-mode machinery safety function.
- Neglecting proof test intervals, imperfect proof tests, and mission time limits.
- Failing to preserve the validated safety state through modification management.

---

### Best-Practice Checklist

- Derive the required level (SIL target or PLr) from a documented risk assessment.
- Select one verification route (IEC 62061 or ISO 13849-1) per safety function and apply it consistently, justifying any mixing.
- Collect manufacturer safety data sheets with PFH, $MTTF_D$, DC, SFF, HFT, systematic capability, and operating limits.
- Verify quantitative, architectural, and systematic criteria independently.
- Include the safety protocol residual error and the full response time in the safety function budget.
- Keep a margin in the PFH budget rather than designing at the band boundary.
- Define proof test intervals and diagnostics, and train maintenance staff to execute them.
- Protect safety configuration and software with access control and verifiable signatures.
- Validate with fault injection and retain the evidence.
- Re-evaluate the level after any change in hardware, software, environment, or intended use.

**Conclusion**

SIL and PL translate risk assessment outcomes into measurable design targets. Each level is bounded by a PFH range, but credible claims also depend on architecture, diagnostics, common cause control, and systematic capability, with the weakest of these governing the result. In networked safety systems, the black channel principle and certified protocols let standard infrastructure carry safety data while the endpoints retain the integrity claim. Careful budgeting of PFH, response time, and security across all subsystems is what makes the stated level defensible.

**Related Topics**

- Risk assessment and risk graphs per ISO 12100, IEC 62061, and ISO 13849-1 Annex A
- Layer of Protection Analysis (LOPA) and IEC 61511 for process safety
- Markov models and PFH calculation tools
- Common cause failure scoring and beta-factor estimation
- Proof testing strategies and imperfect proof test modeling
- IEC 61784-3 safety communication profile certification
- Safety response time calculation and ISO 13855 safety distances
- Safe motion functions (STO, SS1, SLS, SDI) per IEC 61800-5-2
- Safety software development and tool qualification
- Functional safety and cybersecurity co-engineering (IEC 62443, IEC TR 63069)