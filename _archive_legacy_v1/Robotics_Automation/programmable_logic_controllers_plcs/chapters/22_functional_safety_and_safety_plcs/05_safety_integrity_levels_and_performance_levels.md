## Safety Integrity Levels and Performance Levels


### Overview

Functional safety needs a way to say *how reliable* a safety function must be and *how reliable* a given design actually is. Two classification schemes do this in industrial automation:

- **Safety Integrity Level (SIL)**: a discrete level (1 to 4) defined in IEC 61508 and used in IEC 61511 (process industry) and IEC 62061 (machinery). SIL 4 is the highest integrity.
- **Performance Level (PL)**: a discrete level (a to e) defined in ISO 13849-1 for safety-related parts of machinery control systems. PL e is the highest.

Both schemes are ways of expressing a target range for the probability of dangerous failure of a **safety function**, together with the architectural and process requirements that support that claim. A safety function is a function intended to achieve or maintain a safe state of the equipment under control with respect to a specific hazardous event (for example, stopping a robot when a guard door opens).

**Key Points**

- Integrity levels apply to *safety functions* (and the systems that implement them), not to a single device in isolation. A component is *capable* of a SIL or PL when used per its safety manual.
- The *required* level comes from risk assessment; the *achieved* level comes from design calculation. Achieved must be greater than or equal to required.
- Meeting a level involves more than one number: quantitative failure measures, architectural constraints, and systematic-fault avoidance all contribute.
- Table values and thresholds depend on the standard and edition. Confirm against the edition in force for the project.

---

### Modes of Operation

The metric used depends on how often the safety function is demanded.

| Mode | Definition | Metric |
| --- | --- | --- |
| Low demand | Demanded no more than once per year (and no more than twice the proof-test frequency) | Average probability of dangerous failure on demand, $PFD_{avg}$ |
| High demand | Demanded more than once per year | Probability of dangerous failure per hour, $PFH$ |
| Continuous | Operates continuously to keep the equipment under control safe | $PFH$ |

Most machinery safety functions (guard interlocks, light curtains, emergency stops on frequently used machines) are high-demand or continuous mode. Many process-industry protective functions (overpressure trips, emergency shutdown) are low-demand.

Refresher on the two measures:

- **$PFD_{avg}$** is the average probability that the safety function fails dangerously *when a demand occurs*. Its reciprocal is the risk reduction factor:

$$RRF = \frac{1}{PFD_{avg}}$$

- **$PFH$** is the average frequency (per hour) of dangerous failure of the safety function.

---

### Safety Integrity Levels (IEC 61508)

#### SIL Target Failure Measures

| SIL | Low demand: $PFD_{avg}$ | Low demand: RRF | High demand / continuous: $PFH$ (per hour) |
| --- | --- | --- | --- |
| 1 | $\ge 10^{-2}$ to $< 10^{-1}$ | 10 to 100 | $\ge 10^{-6}$ to $< 10^{-5}$ |
| 2 | $\ge 10^{-3}$ to $< 10^{-2}$ | 100 to 1,000 | $\ge 10^{-7}$ to $< 10^{-6}$ |
| 3 | $\ge 10^{-4}$ to $< 10^{-3}$ | 1,000 to 10,000 | $\ge 10^{-8}$ to $< 10^{-7}$ |
| 4 | $\ge 10^{-5}$ to $< 10^{-4}$ | 10,000 to 100,000 | $\ge 10^{-9}$ to $< 10^{-8}$ |

Machinery standards mostly stop at SIL 3, and the process-industry standard IEC 61511 in practice rarely applies SIL 4 for a single safety instrumented function.

#### The Three Families of SIL Requirements

A safety function achieves a claimed SIL only when **all three** families are satisfied:

| Family | Content | Evidence |
| --- | --- | --- |
| Quantitative | The random hardware failure measure ($PFD_{avg}$ or $PFH$) meets the target | Reliability calculation from failure-rate data (often from FMEDA) |
| Architectural constraints | Minimum hardware fault tolerance (HFT) given safe failure fraction (SFF) and subsystem type | HFT and SFF analysis using tables in IEC 61508-2 |
| Systematic integrity | Avoidance and control of systematic faults via development rigor | Systematic capability (SC 1 to 4), lifecycle compliance, or proven-in-use evidence |

```mermaid
flowchart TD
    A[Target SIL for the safety function] --> B[Quantitative: PFD avg or PFH within band]
    A --> C[Architectural constraints: HFT and SFF allow the SIL]
    A --> D[Systematic capability: SC at or above target SIL]
    B --> E{All three satisfied?}
    C --> E
    D --> E
    E -- Yes --> F[SIL claim supported]
    E -- No --> G[Redesign: architecture, diagnostics, components, process rigor]
    G --> A
```

The claimable SIL is the **minimum** that the three families each permit.

#### Key Failure Measures

Failure rates of a subsystem are split into categories:

| Symbol | Category |
| --- | --- |
| $\lambda_S$ | Safe failures |
| $\lambda_{DD}$ | Dangerous detected failures |
| $\lambda_{DU}$ | Dangerous undetected failures |

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$



$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

Rates are commonly expressed in FIT (failures per $10^9$ device-hours).

#### Architectural Constraints (Route 1H, Representative)

Subsystems are classified as **Type A** (simple, well-defined failure modes, proven behavior) or **Type B** (complex, such as those containing microprocessors). The maximum SIL claimable depends on SFF and HFT.

| SFF | Type A, HFT 0 | Type A, HFT 1 | Type A, HFT 2 | Type B, HFT 0 | Type B, HFT 1 | Type B, HFT 2 |
| --- | --- | --- | --- | --- | --- | --- |
| < 60% | SIL 1 | SIL 2 | SIL 3 | Not allowed | SIL 1 | SIL 2 |
| 60% to < 90% | SIL 2 | SIL 3 | SIL 4 | SIL 1 | SIL 2 | SIL 3 |
| 90% to < 99% | SIL 3 | SIL 4 | SIL 4 | SIL 2 | SIL 3 | SIL 4 |
| $\ge$ 99% | SIL 3 | SIL 4 | SIL 4 | SIL 3 | SIL 4 | SIL 4 |

The table is a summary of the commonly published second-edition Route 1H constraints. Verify it against the edition being applied.

**Hardware fault tolerance (HFT)**: HFT = N means that N+1 faults could cause loss of the safety function. HFT 0 is a single channel; HFT 1 tolerates one fault (for example, 1oo2).

#### Systematic Capability

**Systematic capability (SC 1 to 4)** expresses confidence that systematic faults (design, specification, software, and procedure errors) are avoided or controlled to the level associated with the corresponding SIL. A component with SC 3 can be used in a SIL 3 (or lower) function if the other requirements are also met. Redundancy does not reduce systematic faults on its own, since identical channels share the same flaw.

---

### Performance Levels (ISO 13849-1)

#### PL Definition

| PL | Average probability of dangerous failure per hour (PFH) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

PL is defined for high-demand and continuous operation, which matches the typical machinery use case.

#### Factors Determining Achieved PL

| Factor | Meaning |
| --- | --- |
| Category (B, 1, 2, 3, 4) | Structural architecture and fault behavior |
| MTTF$_d$ (per channel) | Mean time to dangerous failure: low (3 to < 10 years), medium (10 to < 30 years), high (30 to 100 years) |
| DC$_{avg}$ | Average diagnostic coverage: none (< 60%), low (60% to < 90%), medium (90% to < 99%), high ($\ge$ 99%) |
| CCF | Common cause failure measures, scored by procedure (minimum 65 points for Categories 2, 3, and 4) |
| Systematic failure measures | Design, software, and process measures against systematic faults |

Refresher: the MTTF$_d$ of a channel with several components in series follows:

$$\frac{1}{MTTF_d} = \sum_{i=1}^{N} \frac{1}{MTTF_{d,i}}$$

For electromechanical parts with $B_{10d}$ data (cycles until 10% of a sample fails dangerously):

$$MTTF_d = \frac{B_{10d}}{0.1 \cdot n_{op}}$$

where $n_{op}$ is the number of operations per year.

#### Categories (Summary)

| Category | Description |
| --- | --- |
| B | Basic; a fault can lead to loss of the safety function |
| 1 | Well-tried components and principles; higher MTTF$_d$; a fault can still cause loss of function |
| 2 | A test function checks the safety function at intervals; a fault between tests can cause loss of function |
| 3 | Single-fault tolerant; some, but not all, faults detected |
| 4 | Single-fault tolerant with detection at or before the next demand where practicable; accumulation of undetected faults does not cause loss of function |

#### Representative Relationship Between Category, MTTF$_d$, DC$_{avg}$, and PL

| Category | DC$_{avg}$ | MTTF$_d$ per channel | Typical Achievable PL |
| --- | --- | --- | --- |
| B | None | Low to medium | a to b |
| 1 | None | High | c |
| 2 | Low to medium | Low to high | a to d |
| 3 | Low | Medium to high | b to d |
| 3 | Medium | High | d |
| 4 | High | High | e |

This is a simplified summary of the standard's lookup (the definitive table is in ISO 13849-1). Actual assignments depend on the exact combination of factors.

---

### Determining the Required Level

#### Required PL (ISO 13849-1 Risk Graph)

| Parameter | Options |
| --- | --- |
| S: Severity of injury | S1: slight (normally reversible); S2: serious (normally irreversible, including death) |
| F: Frequency and/or duration of exposure | F1: seldom to less often and/or short; F2: frequent to continuous and/or long |
| P: Possibility of avoiding the hazard or limiting harm | P1: possible under specific conditions; P2: scarcely possible |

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

#### Required SIL

Common approaches to assigning a required SIL:

| Method | Typical Domain | Idea |
| --- | --- | --- |
| Risk graph (calibrated) | Process and machinery | Path through consequence, exposure, avoidance, and demand-rate parameters |
| Layer of Protection Analysis (LOPA) | Process industry | Compare mitigated scenario frequency against a tolerable frequency and derive the needed $PFD$ |
| Risk matrix (calibrated) | Process and general | Severity and likelihood categories mapped to required risk reduction |
| Scoring table (IEC 62061, older editions) | Machinery | Score severity, frequency, probability, and avoidance to obtain a class and SIL |
| Mapping from PL$_r$ | Machinery | Convert PL$_r$ to a target SIL or PFH band for comparison |

For LOPA, the required PFD of the safety instrumented function is:

$$PFD_{SIF,required} = \frac{f_{tolerable}}{f_{IE} \times \prod_{j} PFD_{IPL,j}}$$

where $f_{IE}$ is the initiating event frequency and $PFD_{IPL,j}$ is the PFD of each independent protection layer.

**Example: LOPA to SIL**

A scenario has initiating event frequency $f_{IE} = 0.1$ per year, one existing independent protection layer with $PFD = 0.1$, and a tolerable frequency $f_{tolerable} = 1\times10^{-5}$ per year.

$$PFD_{SIF,required} = \frac{1\times10^{-5}}{0.1 \times 0.1} = 1\times10^{-3}$$

**Output**: $PFD_{avg} \le 10^{-3}$ is required. This sits at the boundary of SIL 2 and SIL 3, so a design targeting SIL 3 (which gives $PFD_{avg}$ below $10^{-3}$) or SIL 2 with a margin justified by the organization's rules would be selected. Boundary cases are usually resolved by choosing the higher SIL or by a documented margin.

---

### Comparing SIL and PL

#### Approximate Correspondence

| PL | PFH Range (per hour) | Approximate SIL |
| --- | --- | --- |
| a | $10^{-5}$ to $< 10^{-4}$ | None (outside SIL range) |
| b | $3\times10^{-6}$ to $< 10^{-5}$ | SIL 1 |
| c | $10^{-6}$ to $< 3\times10^{-6}$ | SIL 1 |
| d | $10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $10^{-8}$ to $< 10^{-7}$ | SIL 3 |

The correspondence applies only to the PFH band. SIL additionally requires architectural constraints and systematic capability, and PL additionally requires category, DC, and CCF requirements, so the two are **not interchangeable**. The mapping is used to compare and to combine components rated under different schemes.

#### Side-by-Side Comparison

| Aspect | SIL (IEC 61508 / 61511 / 62061) | PL (ISO 13849-1) |
| --- | --- | --- |
| Levels | 1 to 4 (machinery commonly up to 3) | a to e |
| Primary metric | $PFD_{avg}$ (low demand), $PFH$ (high demand/continuous) | $PFH$ (high demand/continuous) |
| Architectural approach | HFT and SFF constraints; flexible architectures (1oo1, 1oo2, 1oo2D, 2oo3) | Predefined categories (B, 1, 2, 3, 4) |
| Component data | $\lambda_S$, $\lambda_{DD}$, $\lambda_{DU}$, PFH, $B_{10d}$ | MTTF$_d$, $B_{10d}$, DC |
| Systematic aspects | Systematic capability (SC 1 to 4) and lifecycle | Systematic measures, software measures by PL |
| Typical domain | Process industry, generic E/E/PE, machinery (IEC 62061) | Machinery (all technologies) |
| Technologies | E/E/PE (IEC 61508); IEC 62061 electrical | Electrical, hydraulic, pneumatic, mechanical |

---

### Probabilistic Calculation Basics

#### 1oo1 Low-Demand

$$PFD_{avg} \approx \frac{\lambda_{DU}\,T_i}{2}$$

where $T_i$ is the proof-test interval. This assumes a perfect proof test, constant failure rates, and negligible repair time.

**Example**

$\lambda_{DU} = 2\times10^{-7}$ per hour and $T_i = 8760$ h (one year):

$$PFD_{avg} \approx \frac{2\times10^{-7}\times 8760}{2} = 8.76\times10^{-4}$$

**Output**: $PFD_{avg} \approx 8.8\times10^{-4}$, within the SIL 3 low-demand band on the quantitative criterion. Architectural constraints and systematic capability must also support SIL 3.

#### 1oo2 Low-Demand (Simplified)

$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU}T_i)^2}{3} + \beta\,\lambda_{DU}\frac{T_i}{2}$$

where $\beta$ is the common cause factor (fraction of failures affecting both channels). The second term often dominates.

**Example**

$\lambda_{DU} = 2\times10^{-7}$ per hour, $T_i = 8760$ h, $\beta = 0.05$.

$$\frac{(2\times10^{-7}\times 8760)^2}{3} = \frac{(1.752\times10^{-3})^2}{3} \approx 1.02\times10^{-6}$$



$$0.05 \times \frac{2\times10^{-7}\times 8760}{2} = 0.05 \times 8.76\times10^{-4} = 4.38\times10^{-5}$$



$$PFD_{avg,1oo2} \approx 1.02\times10^{-6} + 4.38\times10^{-5} \approx 4.48\times10^{-5}$$

**Output**: about $4.5\times10^{-5}$, in the SIL 4 quantitative range ($10^{-5}$ to $10^{-4}$). The dominant term is the common cause contribution, so improving diversity or separation has more effect than improving the channel failure rate.

#### High-Demand Series Chain

For a safety function built from series subsystems:

$$PFH_{SF} = \sum_i PFH_i$$

**Example**

| Subsystem | PFH (per hour) |
| --- | --- |
| Safety switch pair (input) | $5.0\times10^{-9}$ |
| Safety PLC (logic) | $1.0\times10^{-9}$ |
| Dual contactors with feedback (output) | $4.0\times10^{-9}$ |

$$PFH_{SF} = 5.0\times10^{-9} + 1.0\times10^{-9} + 4.0\times10^{-9} = 1.0\times10^{-8}\ \text{per hour}$$

**Output**: $PFH_{SF} = 1.0\times10^{-8}$ per hour. On the numerical criterion this lies at the boundary of the SIL 3 and SIL 4 bands (and PL e range starts at $10^{-8}$ and below $10^{-7}$). In practice, a machinery function of this type would be claimed at SIL 3 or PL e, since architectural constraints, systematic capability, and (for machinery) category and DC requirements typically limit the claim.

#### Effect of Proof Test Interval

For low-demand functions in the simplified model, $PFD_{avg}$ scales approximately linearly with $T_i$. Halving the proof test interval roughly halves $PFD_{avg}$, provided the proof test is effective. Imperfect proof tests leave a fraction of dangerous undetected failures that accumulate over the mission time, so proof test coverage should be evaluated in the design.

---

### Combining Subsystems

#### SIL: Series Combination and Claim Limits

| Rule | Description |
| --- | --- |
| PFH/PFD addition | Series subsystems' failure measures add (a conservative common approach) |
| SIL claim limit | Overall SIL is limited by the **lowest** SIL claim limit (or systematic capability) among the subsystems |
| Numeric band | The summed value must fall within the target SIL band |

#### PL: Series Combination

A commonly cited simplified rule from ISO 13849-1 (Table 11 form): the overall PL is limited by the lowest PL in the chain, and a reduction applies when several subsystems share the lowest PL.

| Lowest PL in the chain | Number of subsystems at that PL | Resulting PL |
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

If PFH values are available for each subsystem, summing them gives a more accurate combined value that is then mapped to the PL bands.

```mermaid
flowchart LR
    A[Input subsystem: PL or SIL CL and PFH] --> D[Combine: sum PFH, apply lowest limit]
    B[Logic subsystem: PL or SIL CL and PFH] --> D
    C[Output subsystem: PL or SIL CL and PFH] --> D
    D --> E{Overall level at or above required?}
    E -- Yes --> F[Requirement met, proceed to validation]
    E -- No --> G[Improve weakest subsystem or architecture]
```

---

### Worked Examples

#### Example 1: Determining Required and Achieved PL

**Situation**: a packaging machine with a hazard that can cause serious, irreversible injury (S2). Operators are exposed several times per shift (F2), and they cannot readily avoid the hazard once the motion begins (P2).

**Required PL**: S2, F2, P2 gives PL$_r$ = e.

**Design**:

| Element | Implementation |
| --- | --- |
| Structure | Category 4 |
| Input | Type 4 light curtain (dual channel, internal monitoring) |
| Logic | Certified safety PLC (PL e capable) |
| Output | Two force-guided contactors in series with feedback monitoring |
| MTTF$_d$ | High for each channel |
| DC$_{avg}$ | High ($\ge$ 99%) with contactor feedback and cross-monitoring |
| CCF | Score above 65 points |

**Result**: Category 4, high MTTF$_d$, high DC$_{avg}$, and CCF above 65 yield PL e, meeting PL$_r$ = e (subject to software, systematic measures, and validation).

#### Example 2: Determining the SIL for a Process Function

**Situation**: a reactor may overpressure if cooling is lost. LOPA gives $PFD_{SIF,required} = 5\times10^{-3}$.

**Required SIL**: $5\times10^{-3}$ lies in the SIL 2 low-demand range ($10^{-3}$ to $10^{-2}$).

**Design**:

| Element | Implementation |
| --- | --- |
| Sensors | Two pressure transmitters in 1oo2 voting (HFT 1) |
| Logic solver | Certified SIL 2/3 capable safety PLC |
| Final element | Shutdown valve with partial-stroke testing |

**Verification steps**:

1. Calculate $PFD_{avg}$ of each subsystem from failure data and proof-test intervals; sum them.
2. Check the total is below $5\times10^{-3}$.
3. Check architectural constraints (HFT and SFF) allow SIL 2 for every subsystem.
4. Check systematic capability of each device is at least SC 2.
5. Document and verify proof-test procedures and intervals used in the calculation.

**Conclusion**: the function is claimed as SIL 2 only if the numeric target, architectural constraints, and systematic capability are all met.

#### Example 3: Mapping Between Schemes

A drive manufacturer states its STO function is "SIL 3 / PL e" with a stated PFH of $1.0\times10^{-9}$ per hour. For a machine designed under ISO 13849-1 with a required PL$_r$ = e, the drive's STO subsystem can be used as an SRP/CS with PL e, using the manufacturer's data. The machine builder combines it with the input (light curtain) and any other subsystem in the chain and verifies the overall PL. The manufacturer's data are valid only under the conditions given in the safety manual (wiring, diagnostic test interval, mission time, use of both STO channels).

---

### Achieving and Maintaining Integrity Over Time

| Aspect | Practice |
| --- | --- |
| Mission time | Define and respect the mission time used in the calculation; replace wear-out parts (contactors, relays) before their $T_{10d}$ or expected lifetime |
| Proof testing | Perform the proof tests at the interval and coverage assumed in the calculation |
| Diagnostics | Monitor diagnostic messages and react to detected faults promptly |
| Bypass and override | Control with authorization, time limits, and compensating measures |
| Change management | Reassess integrity after any change to hardware, software, configuration, or operating conditions |
| Demand and failure records | Compare observed demand rates and failures with design assumptions |
| Competence | Ensure staff understand functions and limits |

---

### Common Misconceptions and Pitfalls

| Misconception or Pitfall | Correction |
| --- | --- |
| "A SIL 3 or PL e component makes the whole function SIL 3 or PL e." | The level belongs to the complete function chain (sensor, logic, final element, wiring, procedures) and is limited by the weakest part |
| "SIL 3 equals PL e." | The correspondence is approximate and PFH-based only; each scheme has additional requirements |
| "Meeting the PFH or PFD number is sufficient." | Architectural constraints and systematic capability (SIL) or category, DC, and CCF (PL) must also be met |
| "Redundancy always raises the level." | Common cause and systematic faults can limit the benefit; diagnostics and diversity matter |
| "Higher integrity is always better." | Over-specification raises cost and complexity; the target should follow the risk assessment |
| "Manufacturer data hold regardless of use." | Data are valid only for the stated conditions (mission time, temperature, diagnostic intervals, configuration) |
| "A SIL applies to a device." | A device has a *capability*; a function has an *achieved level* |
| "Low-demand and high-demand formulas are interchangeable." | The mode of operation determines the metric and the calculation |
| "Calculation replaces validation." | Functional and fault-injection testing are needed to confirm the implementation |

---

### Summary

- SIL (1 to 4) and PL (a to e) classify the required and achieved integrity of safety functions; both are tied to target ranges of dangerous failure probability, with $PFD_{avg}$ for low-demand mode and $PFH$ for high-demand and continuous mode.
- Achieving a SIL requires quantitative targets, architectural constraints (HFT and SFF), and systematic capability. Achieving a PL requires category, MTTF$_d$, DC$_{avg}$, CCF measures, and systematic measures.
- Required levels come from risk assessment (ISO 13849-1 risk graph, LOPA, calibrated risk graphs or matrices). Achieved levels come from calculation and must meet or exceed the requirement.
- Subsystem values are combined (PFH addition and lowest-limit rules for SIL; combination table or PFH sum for PL).
- The SIL and PL correspondence is approximate and PFH-based; it supports comparison but does not replace the requirements of each standard.
- Integrity in service depends on respecting mission time, proof testing, diagnostics, bypass control, and change management. Verify table values and requirements against the applicable edition of each standard and the safety manuals of the components used.

**Related Topics**

- Risk assessment and hazard analysis (risk graph, LOPA)
- IEC 61508 lifecycle and systematic capability
- ISO 13849-1 categories, MTTF$_d$, DC, and CCF scoring
- IEC 62061 subsystem PFH calculation and SIL claim limits
- FMEDA and failure-rate data for components
- Voting architectures (1oo2, 2oo3, 1oo2D) and their PFD/PFH formulas
- Proof test design, coverage, and interval selection
- Safety PLC architectures and certification
- Safety manuals and conditions of use for certified components
- Validation and verification of safety functions