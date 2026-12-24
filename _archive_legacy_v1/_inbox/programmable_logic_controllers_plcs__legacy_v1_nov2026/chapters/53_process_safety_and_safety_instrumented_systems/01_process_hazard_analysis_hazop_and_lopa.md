## Process Hazard Analysis (HAZOP and LOPA)


### Overview

A **Process Hazard Analysis (PHA)** is a structured, documented review of a process that identifies hazards, evaluates the scenarios that could lead to them, and judges whether existing safeguards are adequate. Two techniques dominate in the process industries:

- **HAZOP (Hazard and Operability Study)** is a qualitative, team-based method. It applies guide words to process parameters to discover deviations from design intent, then examines their causes, consequences, and safeguards.
- **LOPA (Layer of Protection Analysis)** is a semi-quantitative method. It takes a scenario from a PHA, such as a HAZOP, and compares its frequency with a tolerable risk target. Credit is taken for independent protection layers, and the result is the risk reduction still needed.

LOPA is the usual bridge to the **Safety Instrumented System (SIS)**. A **Safety Instrumented Function (SIF)** is a single safety function carried out by sensor, logic solver (often a safety PLC), and final element. The **Safety Integrity Level (SIL)** is a discrete level of required risk reduction for that SIF. The LOPA result is typically the SIL target that is then specified, designed, and verified under IEC 61511.

**Key Points**

- PHA answers "what can go wrong, how bad, and are the safeguards enough?"
- HAZOP finds scenarios. LOPA sizes the remaining risk reduction.
- A SIL target is an output of risk analysis, not a design choice.
- Both studies are living documents that must be revalidated and updated when the process changes.

### Where PHA Fits in the Safety Lifecycle

| Framework | Relevance |
| --- | --- |
| IEC 61511 (functional safety for the process sector) | The hazard and risk assessment and the allocation of safety functions to protection layers precede SIS design. The standard expects a documented basis for each SIL target. |
| IEC 61882 | Application guide for HAZOP studies |
| OSHA 29 CFR 1910.119 (Process Safety Management) | Requires an initial PHA and revalidation at least every five years for covered processes. Accepted methods include what-if, checklist, HAZOP, FMEA, and fault tree analysis. |
| EPA RMP (40 CFR Part 68) | Similar hazard assessment and PHA expectations for covered chemicals |
| EU Seveso III Directive 2012/18/EU | Major accident hazard control for establishments above threshold quantities |
| CCPS LOPA guidance | The widely used reference for semi-quantitative LOPA practice |

Requirements and thresholds vary by jurisdiction and edition. Confirm the version that applies to the facility.

```mermaid
flowchart TD
    A["Process design: P and IDs, PFDs, operating procedures"] --> B["HAZOP of each node"]
    B --> C["Scenarios with severity above tolerable level"]
    C --> D["LOPA: frequency, independent protection layers, target"]
    D --> E{"Risk reduction still needed?"}
    E -- "No" --> F["Document and close the scenario"]
    E -- "Yes" --> G["Add or improve safeguard: SIF with target SIL, or other measure"]
    G --> H["Safety Requirements Specification"]
    H --> I["SIS design, PFDavg verification, PLC logic"]
    I --> J["Commissioning, proof testing, operation"]
    J --> K["Management of change and PHA revalidation"]
    K --> B
```

### Hazard and Operability Study (HAZOP)

#### Principles

HAZOP assumes that hazards and operability problems arise from **deviations** from the design intent. The team splits the process into **nodes**, which are sections with a clear design intent such as "transfer feed from tank T-101 to reactor R-101 at 10 m³/h". For each node, the team applies **guide words** to **process parameters** to generate deviations, then reasons through cause, consequence, safeguards, and actions.

**Guide words**

| Guide word | Meaning | Example deviation |
| --- | --- | --- |
| No / Not | Complete negation of intent | No flow |
| More | Quantitative increase | More pressure |
| Less | Quantitative decrease | Less temperature |
| As well as | Additional activity or component | Contamination in feed |
| Part of | Only part of the intent is achieved | Composition off-ratio |
| Reverse | Opposite of intent | Reverse flow |
| Other than | Something completely different | Wrong material charged |
| Early / Late | Timing, for batch or sequential operation | Valve opens early |
| Before / After | Order in a sequence | Agitator started after heating |

**Typical parameters**: flow, pressure, temperature, level, composition, phase, reaction, viscosity, mixing, corrosion or erosion, time, and sequence. Pairing guide words with parameters gives the deviation list.

#### The Team

| Role | Contribution |
| --- | --- |
| Facilitator (leader) | Applies the method, keeps scope and pace, and does not own the design |
| Scribe | Records the worksheet |
| Process engineer or designer | Explains design intent and calculations |
| Operations representative | Real-life operation, upsets, and workarounds |
| Instrument and control engineer | Control philosophy, alarms, interlocks, and PLC logic |
| Safety and maintenance personnel | Hazard knowledge, equipment history, and testability |

**Preparation inputs**: P&IDs, process flow diagrams, cause and effect matrices, operating and start-up procedures, safety data sheets, relief valve datasheets, equipment datasheets, incident history, and earlier PHA reports.

#### Procedure

1. Define scope, objectives, and risk ranking criteria.
2. Divide the process into nodes and agree each design intent.
3. For each node and parameter, apply each guide word to form a deviation.
4. Identify credible **causes**, including equipment failure, human error, control failure, and external events.
5. Describe **consequences**, assuming that safeguards fail, to expose the worst credible outcome.
6. List existing **safeguards**.
7. Rank risk using the agreed matrix.
8. Raise **recommendations** where risk is not tolerable or where the team needs more information.
9. Assign owners and track closure.

**Example**

Node 1: Feed tank T-101 and pump P-101 to reactor R-101. Design intent: transfer 10 m³/h of a flammable solvent at ambient temperature. The risk and safeguard entries below are illustrative.

| Guide word + parameter | Cause | Consequence | Existing safeguards | Recommendation |
| --- | --- | --- | --- | --- |
| No flow | Pump trip, suction valve closed, strainer blocked | Reactor starved of feed, off-ratio reaction | Low-flow alarm FAL-101, pump status alarm | Review operator response time; assess runaway potential |
| More level | Level controller LIC-101 fails, inlet valve fails open | Tank overfills, flammable liquid overflows to dike, possible ignition and fire | High-level alarm LAH-101, dike | Carry out LOPA; evaluate independent high-high level SIF |
| Reverse flow | Pump stopped while reactor pressure exceeds tank pressure | Backflow of reactor contents to feed tank, contamination | Check valve on pump discharge | Confirm check valve in test program; consider second barrier |
| As well as (contamination) | Wrong material delivered to T-101 | Unplanned reaction in reactor | Delivery procedure, lab sample check | Add receipt verification interlock or key control |

**Output**

A HAZOP report typically contains:

- the scope, drawings, and revision list
- the node list and design intents
- the completed worksheets
- the risk matrix used
- a list of action items with owners and due dates
- the team attendance

#### Control System HAZOP

[Inference] Many sites extend HAZOP to the control and safety system. In such a study, the nodes are the control functions, I/O, networks, and logic, and the same guide words are applied to signals and program behavior: sensor failure high or low, communication loss, stuck output, wrong sequence step, and bypass or override misuse. This surfaces assumptions that the PLC program makes about the field.

#### Common Pitfalls

- Treating the study as a design review and not stating assumptions about independent safeguards
- Counting alarms or operator actions as safeguards without checking time available and independence from the cause
- Over-long sessions that reduce attention. Plan breaks and limit hours per day.
- Poor node selection that mixes different design intents
- Actions that are vague, unowned, or never closed

### Layer of Protection Analysis (LOPA)

#### Concept

LOPA considers a single **cause-consequence pair** (one initiating event leading to one consequence) and asks whether the combined independent safeguards bring the scenario frequency below the tolerable target.

**Protection layers**

(svg_diagram) is added to the title of the SVG below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 490" width="760" height="490" role="img">
<title>Protection Layers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="490" fill="#f7f7f7" stroke="#999999" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Protection Layers (svg_diagram)</text>
<circle cx="380" cy="255" r="200" fill="#e8e8e8" stroke="#555555" />
<circle cx="380" cy="255" r="175" fill="#d9e6f2" stroke="#555555" />
<circle cx="380" cy="255" r="150" fill="#c4d9ee" stroke="#555555" />
<circle cx="380" cy="255" r="125" fill="#aecbe8" stroke="#555555" />
<circle cx="380" cy="255" r="100" fill="#f4c7a1" stroke="#555555" />
<circle cx="380" cy="255" r="75" fill="#f9e3a8" stroke="#555555" />
<circle cx="380" cy="255" r="50" fill="#cfe8c8" stroke="#555555" />
<circle cx="380" cy="255" r="25" fill="#ffffff" stroke="#555555" />
<text x="380" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">Community emergency</text>
<text x="380" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">Plant emergency response</text>
<text x="380" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">Containment, dike</text>
<text x="380" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">Relief devices</text>
<text x="380" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">SIS (SIF)</text>
<text x="380" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">Alarms/operator</text>
<text x="380" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">BPCS</text>
<text x="380" y="259" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#222222">Process</text>
</svg>

The **Basic Process Control System (BPCS)** is the regular control layer. The SIS is a separate layer and must be independent of it as far as practicable.

#### Independent Protection Layer (IPL) Criteria

A safeguard counts as an **IPL** only if it is:

- **Independent**: unaffected by the initiating event or by any other IPL credited in the same scenario (no common sensor, controller, power supply, or utility that could fail together)
- **Effective (specific)**: capable of preventing the consequence if it works, with sufficient response time and capacity
- **Dependable**: with a quantifiable probability of failure on demand
- **Auditable**: tested and maintained, with a record that supports the claim

Items that normally do not qualify as IPLs include training, procedures on their own, and routine inspection. Enabling conditions and conditional modifiers are handled separately (see below).

#### Typical Values

The figures below are commonly published generic values. Sites should use their own approved values, and the choice depends on application, test interval, and company policy.

| Item | Typical value |
| --- | --- |
| Basic process control loop failure (initiating event) | $10^{-1}$ per year |
| BPCS as a protection layer | PFD $10^{-1}$ (credit often limited per scenario) |
| Operator response to an independent alarm | PFD $10^{-1}$ (requires adequate time and training) |
| Relief valve (clean service) | PFD $10^{-2}$ |
| Dike or bund | PFD $10^{-2}$ |
| SIF SIL 1 / 2 / 3 | PFD $10^{-1}$ / $10^{-2}$ / $10^{-3}$ (design target within each band) |

IEC 61511 places limits on how much risk reduction the BPCS may claim. [Inference] A common conservative practice is to credit at most one BPCS layer per scenario and none if it is the initiating cause. Check the exact clause text.

#### Equations

The frequency of the consequence $C$ for initiating event $i$ is:

$$f_i^C = f_i^I \times \prod_{j=1}^{J} PFD_{ij}$$

where $f_i^I$ is the initiating event frequency (per year) and $PFD_{ij}$ is the probability of failure on demand of IPL $j$.

With **conditional modifiers**, such as the probability of ignition, of a person being present, and of fatality given exposure:

$$f_i^C = f_i^I \times \prod_j PFD_{ij} \times P_{ign} \times P_{occ} \times P_{fat}$$

The required risk reduction with respect to a tolerable frequency $f_{target}$ is:

$$RRF = \frac{f_i^C}{f_{target}}, \qquad PFD_{SIF,req} = \frac{1}{RRF}$$

The required PFD is then mapped to a SIL for a low-demand SIF.

| SIL | $PFD_{avg}$ (low demand) | Risk reduction factor |
| --- | --- | --- |
| 1 | $10^{-2} \le PFD_{avg} < 10^{-1}$ | 10 to 100 |
| 2 | $10^{-3} \le PFD_{avg} < 10^{-2}$ | 100 to 1000 |
| 3 | $10^{-4} \le PFD_{avg} < 10^{-3}$ | 1000 to 10000 |
| 4 | $10^{-5} \le PFD_{avg} < 10^{-4}$ | 10000 to 100000 |

SIL 4 is rare in the process sector, and scenarios that need it usually call for a redesign.

#### Worked Example

Scenario: Overfill of feed tank T-101 (flammable solvent), overflow to dike, ignition, and pool fire with personnel exposure. Target: $f_{target} = 10^{-5}$ per year for a fatality scenario. All values are illustrative.

| Step | Item | Value |
| --- | --- | --- |
| Initiating event | BPCS level loop failure | $f^I = 0.1$ per year |
| IPL 1 | Operator response to high-level alarm LAH-101 (separate transmitter, adequate time) | PFD = 0.1 |
| Modifier | Probability of ignition | 0.1 |
| Modifier | Probability that personnel are present | 0.5 |
| Modifier | Probability of fatality given exposure | 1.0 |
| Mitigated frequency | $0.1 \times 0.1 \times 0.1 \times 0.5 \times 1.0$ | $5 \times 10^{-4}$ per year |
| Required RRF | $5\times10^{-4} / 10^{-5}$ | 50 |
| Required SIF PFD | $1/50$ | 0.02 |

The required PFD lies within the SIL 1 band. The SIF must therefore be designed and verified to achieve a $PFD_{avg}$ of 0.02 or lower, not just any SIL 1 value. If the target had been $10^{-6}$ per year, the required PFD would be 0.002, which needs SIL 2.

#### Verification of the SIF

For a low-demand SIF with 1oo1 (single channel) components, a simplified average PFD is:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_I}{2}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate (per hour) and $T_I$ is the proof test interval (hours). For a 1oo2 voting arrangement the simplified form is:

$$PFD_{avg} \approx \frac{(\lambda_{DU} \cdot T_I)^2}{3}$$

**Example**

With $T_I = 8760$ h (1 year), and illustrative values:

| Subsystem | $\lambda_{DU}$ (1/h) | $PFD_{avg}$ |
| --- | --- | --- |
| Level transmitter (1oo1) | $4\times10^{-7}$ | $1.75\times10^{-3}$ |
| Safety PLC logic solver | from certificate | $1\times10^{-4}$ |
| Shutdown valve (1oo1) | $2\times10^{-6}$ | $8.76\times10^{-3}$ |
| **Total (sum of series elements)** |  | **$1.06\times10^{-2}$** |

The total of about 0.0106 is below the required 0.02, so the design meets the LOPA target in this simplified calculation. A full verification also needs to account for common cause failures, partial and imperfect proof testing, diagnostic coverage, repair time, and the architectural constraints (hardware fault tolerance) in IEC 61511. Real failure data should come from manufacturer safety manuals and site experience.

### Tolerable Risk and Risk Ranking

HAZOP worksheets rank risk with a severity-likelihood matrix defined before the study. A simple illustration:

| Severity category | Example criterion |
| --- | --- |
| 1: Minor | First aid injury, contained release |
| 2: Serious | Lost-time injury, reportable release |
| 3: Major | Single fatality or off-site impact |
| 4: Catastrophic | Multiple fatalities or major off-site harm |

The organisation sets likelihood bands and the tolerable risk, either as a matrix or as numerical frequencies per consequence category for LOPA. These criteria are a corporate decision and are not set by the standards. They should be documented and applied consistently.

### Linking PHA to PLC-Based Safety Systems

The outputs of HAZOP and LOPA feed the specification of PLC logic:

| PHA output | PLC and SIS use |
| --- | --- |
| HAZOP scenario with a required interlock | Item in the cause and effect matrix |
| LOPA SIL target | Target for the SIF design and verification |
| Process safe state and response time (process safety time) | Basis for scan time, voting, and valve closure time |
| Credited alarm | Alarm rationalisation and independence from the control loop |
| Assumptions on bypass and manual override | Bypass management and permit procedures |
| Proof test interval assumed in the LOPA | Maintenance schedule and test procedure |

The **Safety Requirements Specification (SRS)** is the document that records each SIF, with its trigger, safe state, response time, SIL, reset behavior, and operating modes. Any change to the assumptions in the PHA or LOPA must flow back through management of change into the SRS and the PLC logic.

### Documentation and Revalidation

**Output**

A complete PHA and LOPA record normally includes:

- the study scope, methods, and risk criteria
- the drawings and revisions reviewed
- the HAZOP worksheets
- the LOPA worksheets, with the source of each initiating frequency and PFD
- the SIF list with target SILs
- the action tracker with closure evidence
- the team list and dates

PHAs are revalidated on a schedule (for example, at least every five years under OSHA PSM) and whenever there is a significant change to the process. The revalidation should confirm that the original assumptions still hold, including the actual proof test results and demand rates observed.

### Common Pitfalls in LOPA

- Taking credit for a safeguard that shares a sensor, controller, or power supply with the initiating event
- Crediting an operator response without enough time, a clear indication, and an alarm count that the operator can manage
- Using initiating event frequencies or PFD values without a documented source
- Double counting a safeguard as both a cause barrier and an IPL
- Treating a required PFD near a SIL band edge as satisfied by the band alone
- Failing to test and maintain a credited IPL at the interval assumed

### Key Points

- HAZOP identifies deviations and scenarios, and LOPA gives a semi-quantitative view of whether protection is sufficient.
- An IPL must be independent, effective, dependable, and auditable.
- The required SIF PFD is the ratio of target to mitigated frequency, and it determines the SIL.
- Verification against the target uses PFD calculations that include test interval, architecture, and common cause.
- The assumptions in the PHA should be traceable to the PLC logic, the proof tests, and the operating practice.

### Conclusion

HAZOP and LOPA convert design intent into evidence-based safeguard decisions. The result is a defensible SIL target for each SIF and a documented link from the hazard to the safety PLC logic. Keeping that link current through change control and revalidation is what keeps the SIS aligned with the real risk.

### Next Steps

**Related Topics**

- IEC 61511 safety lifecycle and the Safety Requirements Specification
- SIL verification: architectural constraints, common cause, and proof test coverage
- Bypass and override management for SIFs
- Alarm management and rationalisation (ISA-18.2)
- Fault tree analysis and bow-tie diagrams
- Quantitative risk assessment (QRA) and consequence modeling
- Cause and effect matrices and safety PLC programming
- Management of change and Pre-Startup Safety Review
- Batch and sequential process HAZOP
- Human factors and operator response credit in LOPA