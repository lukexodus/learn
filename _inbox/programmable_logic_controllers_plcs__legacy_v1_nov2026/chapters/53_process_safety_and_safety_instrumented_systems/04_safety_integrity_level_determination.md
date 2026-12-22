## Safety Integrity Level Determination


### Overview

**Safety Integrity Level (SIL) determination** is the process of deciding how much risk reduction a given **Safety Instrumented Function (SIF)** must deliver. A SIF is a single safety function carried out by a sensor, a logic solver (often a safety PLC), and a final element such as a shutdown valve. A SIL is one of four discrete levels of required or achieved risk reduction, and it is the output of this step, not an input to design.

Three related activities are easy to confuse:

| Activity | Question answered | Timing |
| --- | --- | --- |
| **SIL determination** (also called SIL assignment, selection, or target setting) | How much risk reduction does this SIF need? | Before design, as part of hazard and risk assessment and allocation of safety functions |
| **SIL verification** | Does the designed SIF achieve that risk reduction? | During and after design, using failure data, architecture, and test intervals |
| **SIL capability** of a device | What is the highest SIL this device can support in a SIF? | From the manufacturer's certification and safety manual |

Where the standards place this step:

- **IEC 61511-1** requires that safety functions be allocated to protection layers and that the required SIL for each SIF be determined and documented, using a method appropriate to the risk.
- **IEC 61511-3** is the informative guidance with methods and worked examples.
- **IEC 61508-5** gives informative methods from the generic standard, including the ALARP concept, the risk graph, and the layer of protection concept.

The standards do not mandate one method. They require that the method is suitable, that the tolerable risk criteria are defined, that the work is done by competent people, and that the basis of each result is recorded. Requirements and annex content vary by edition and by jurisdiction.

**Key Points**

- SIL determination starts from tolerable risk, not from the devices available.
- The result is a required risk reduction, expressed as a $PFD_{avg}$ band for low-demand SIFs or a $PFH$ band for high-demand and continuous-mode SIFs.
- Qualitative, semi-quantitative, and quantitative methods exist. Their results are only as good as their calibration and their inputs.
- Credit for any protection layer other than the SIF must be justified by independence, effectiveness, and testing.

### Safety Integrity Level Targets

The SIL bands are defined by the average probability of dangerous failure on demand for low-demand mode, and by the frequency of dangerous failure per hour for high-demand and continuous mode.

| SIL | $PFD_{avg}$ (low demand) | Risk reduction factor ($RRF=1/PFD_{avg}$) | $PFH$ in 1/h (high demand / continuous) |
| --- | --- | --- | --- |
| 1 | $10^{-2} \le PFD_{avg} < 10^{-1}$ | 10 to 100 | $10^{-6} \le PFH < 10^{-5}$ |
| 2 | $10^{-3} \le PFD_{avg} < 10^{-2}$ | 100 to 1000 | $10^{-7} \le PFH < 10^{-6}$ |
| 3 | $10^{-4} \le PFD_{avg} < 10^{-3}$ | 1000 to 10000 | $10^{-8} \le PFH < 10^{-7}$ |
| 4 | $10^{-5} \le PFD_{avg} < 10^{-4}$ | 10000 to 100000 | $10^{-9} \le PFH < 10^{-8}$ |

A SIF is in **low demand mode** if it is demanded no more than once a year (and no more than twice the proof test frequency). Otherwise it is treated as **high demand** or **continuous**. The mode changes the metric, so it must be decided and recorded during determination.

SIL 4 is rare in the process sector. A scenario that appears to need SIL 4 normally calls for a process or design change that lowers the demand rate or the consequence.

### Tolerable Risk

#### Concept

**Risk** combines the frequency of a hazardous event and the severity of its consequence. **Tolerable risk** is the level of risk that the organization, in line with regulators and society, accepts in a given context. SIL determination compares the unmitigated or partly mitigated risk with this level.

#### ALARP

**ALARP** (As Low As Reasonably Practicable) divides risk into three regions:

- an **unacceptable** region, where risk must be reduced regardless of cost
- a **tolerable (ALARP)** region, where risk is reduced as far as reasonably practicable, with the cost and effort grossly disproportionate to the benefit as the limit
- a **broadly acceptable** region, where only good practice and monitoring are needed

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>ALARP Risk Regions (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#f7f7f7" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">ALARP Risk Regions (svg_diagram)</text>
<polygon points="380,50 590,320 170,320" fill="#e8e8e8" stroke="#555555" />
<polygon points="380,50 436,122 324,122" fill="#e6a1a1" stroke="#555555" />
<polygon points="324,122 436,122 520,230 240,230" fill="#f9e3a8" stroke="#555555" />
<polygon points="240,230 520,230 590,320 170,320" fill="#cfe8c8" stroke="#555555" />
<text x="380" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Unacceptable</text>
<text x="380" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Tolerable only if risk reduction is</text>
<text x="380" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">impracticable or grossly disproportionate</text>
<text x="380" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">(ALARP region)</text>
<text x="380" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Broadly acceptable</text>
<text x="380" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">(maintain good practice)</text>
<text x="640" y="90" font-family="Arial, sans-serif" font-size="11" fill="#222222">Increasing risk</text>
<line x1="660" y1="320" x2="660" y2="104" stroke="#555555" stroke-width="2" />
<polygon points="660,98 654,110 666,110" fill="#555555" />
</svg>

#### Typical Criteria

Organizations usually express tolerable risk in one or more of these forms:

- **Individual risk** of fatality per year for a worker or a member of the public
- **Societal risk**, shown on an **F-N curve** that plots the frequency of events causing $N$ or more fatalities
- **Risk matrix** categories of severity and likelihood with accepted combinations
- **Scenario-based frequency targets** per consequence category, as used in LOPA

Individual risk from several scenarios is the sum over those scenarios:

$$IR = \sum_{k} f_k \cdot P_{occ,k} \cdot P_{fat,k}$$

where $f_k$ is the frequency of the hazardous event $k$, $P_{occ,k}$ is the probability that a person is present, and $P_{fat,k}$ is the probability of fatality given exposure.

Published frameworks are often cited for orders of magnitude. For example, the UK HSE framework commonly cited for process industries treats about $10^{-3}$ per year as the upper limit for a worker and about $10^{-4}$ per year for a member of the public, with about $10^{-6}$ per year as broadly acceptable. A company then allocates part of that budget to each scenario, which is why scenario targets such as $10^{-5}$ per year for a single fatality scenario are common. These values are policy choices, not constants of nature, and they differ between organizations and jurisdictions.

### Overview of Methods

| Method | Type | Strengths | Limitations |
| --- | --- | --- | --- |
| Risk matrix with SIL assignment | Qualitative | Fast, easy to use in a workshop | Coarse, depends heavily on calibration, can be inconsistent |
| Risk graph | Qualitative / semi-quantitative | Structured, repeatable, good for many scenarios | Needs calibration to tolerable risk, limited for complex scenarios and multiple IPLs |
| LOPA | Semi-quantitative | Transparent, credits each IPL explicitly, widely accepted | Needs good data and discipline, one scenario at a time |
| Quantitative risk assessment (QRA), fault trees, event trees | Quantitative | Handles complex interactions and societal risk | Resource-intensive, data and model uncertainty |
| Safety layer matrix | Qualitative | Simple, used for some SIL selection by existing layers | Not widely used for new work, coarse |

The choice depends on the severity of the hazard, the complexity of the scenario, and company policy. Many companies apply a graded approach: screening by a risk matrix, LOPA for scenarios with serious consequences, and QRA for the most complex or severe ones.

```mermaid
flowchart TD
    A["Scenario from HAZOP or PHA with a potential SIF"] --> B["Define consequence category and tolerable frequency target"]
    B --> C["Establish demand mode: low demand or high demand"]
    C --> D["Select method: risk graph, LOPA, or QRA"]
    D --> E["Estimate initiating event frequency"]
    E --> F["Identify and validate independent protection layers"]
    F --> G["Apply conditional modifiers: ignition, occupancy, fatality"]
    G --> H["Calculate mitigated frequency without the new SIF"]
    H --> I{"Mitigated frequency above target?"}
    I -- "No" --> J["No SIF needed; document basis"]
    I -- "Yes" --> K["Required risk reduction factor and required PFD or PFH"]
    K --> L{"Better than SIL 3 band?"}
    L -- "Yes" --> M["Consider process or design change to reduce demand or consequence"]
    L -- "No" --> N["Assign SIL to the SIF"]
    M --> D
    N --> O["Record in worksheet and Safety Requirements Specification"]
    O --> P["Review, approve, and revalidate on change"]
```

### Qualitative Method: Risk Matrix

A risk matrix has severity categories on one axis and likelihood categories on the other. Each cell is assigned a risk level, and the cells above tolerable carry a required risk reduction, which is converted into a SIL.

**Example**

Illustrative severity and likelihood categories (company-specific in practice):

| Severity | Description |
| --- | --- |
| S1 | First aid, contained release |
| S2 | Lost time injury, minor environmental release |
| S3 | Single fatality or serious off-site effect |
| S4 | Multiple fatalities or major off-site effect |

| Likelihood (before the SIF) | Frequency band (per year) |
| --- | --- |
| L1 | $< 10^{-4}$ |
| L2 | $10^{-4}$ to $10^{-3}$ |
| L3 | $10^{-3}$ to $10^{-2}$ |
| L4 | $10^{-2}$ to $10^{-1}$ |
| L5 | $> 10^{-1}$ |

| Severity \ Likelihood | L1 | L2 | L3 | L4 | L5 |
| --- | --- | --- | --- | --- | --- |
| S1 | none | none | none | none | SIL 1 |
| S2 | none | none | none | SIL 1 | SIL 1 |
| S3 | none | none | SIL 1 | SIL 2 | SIL 2 |
| S4 | none | SIL 1 | SIL 2 | SIL 3 | SIL 3 |

The cell values are illustrative. A real matrix must be calibrated so that the SIL in each cell brings the scenario to the tolerable level. A matrix that is not calibrated can produce SILs that are too high, wasting resources, or too low, leaving risk untreated.

### Qualitative Method: Risk Graph

A risk graph assesses four parameters about the scenario without the SIF, and reads the required SIL from the combination. The parameters are:

| Parameter | Meaning | Choices |
| --- | --- | --- |
| $C$ (consequence) | Severity of the hazardous event | $C_A$ minor injury; $C_B$ serious injury or single death; $C_C$ several deaths; $C_D$ many deaths |
| $F$ (exposure) | Frequency and time of exposure of people in the hazard zone | $F_A$ rare to more often; $F_B$ frequent to permanent |
| $P$ (possibility of avoidance) | Chance that persons can avoid the hazard if the protection fails | $P_A$ possible under certain conditions; $P_B$ almost impossible |
| $W$ (demand rate) | Frequency that the hazardous event would occur with no SIF, but with other protections | $W_1$ lowest; $W_2$ medium; $W_3$ highest |

**Illustrative calibrated graph**

The output codes are: "–" no safety requirement; "a" no special safety requirement; 1 to 4 the required SIL; "b" a single SIS is not sufficient and further measures are needed. The values below are illustrative only.

| $C$ | $F$ | $P$ | $W_1$ | $W_2$ | $W_3$ |
| --- | --- | --- | --- | --- | --- |
| $C_A$ | any | any | – | – | a |
| $C_B$ | $F_A$ | $P_A$ | – | a | 1 |
| $C_B$ | $F_A$ | $P_B$ | a | 1 | 2 |
| $C_B$ | $F_B$ | $P_A$ | a | 1 | 2 |
| $C_B$ | $F_B$ | $P_B$ | 1 | 2 | 3 |
| $C_C$ | $F_A$ | $P_A$ | 1 | 2 | 3 |
| $C_C$ | $F_A$ | $P_B$ | 2 | 3 | 3 |
| $C_C$ | $F_B$ | $P_A$ | 2 | 3 | 3 |
| $C_C$ | $F_B$ | $P_B$ | 3 | 3 | 4 |
| $C_D$ | $F_A$ | $P_A$ | 3 | 3 | 4 |
| $C_D$ | $F_A$ | $P_B$ | 3 | 4 | b |
| $C_D$ | $F_B$ | $P_A$ | 3 | 4 | b |
| $C_D$ | $F_B$ | $P_B$ | 4 | b | b |

**Calibration** means choosing definitions of $C$, $F$, $P$, and $W$ (for example, the fatality counts and demand-rate bands) so that the results meet the organization's tolerable risk. A risk graph that was calibrated for one site should not be applied elsewhere without review. The graph treats avoidance ($P$) and exposure ($F$) qualitatively, and operators' avoidance is often optimistic in practice, so many companies are cautious about taking $P_A$ credit.

### Semi-Quantitative Method: LOPA

**Layer of Protection Analysis (LOPA)** evaluates one cause-and-consequence pair at a time. It starts from the frequency of an **initiating event**, credits independent protection layers, applies conditional modifiers, and compares the result with the frequency target.

#### Independent Protection Layers

A safeguard is an **Independent Protection Layer (IPL)** only if it is:

- **Independent** of the initiating event and of all other IPLs credited for that scenario, with no shared sensor, logic solver, final element, utility, or common cause
- **Effective**: able to prevent the consequence if it works, with enough capacity and time
- **Dependable**: with a quantifiable probability of failure on demand ($PFD$)
- **Auditable**: tested or inspected so that the claimed performance can be verified

Examples that may qualify, with conditions: a properly designed and maintained pressure relief valve, a dike, an independent alarm with adequate operator response time, a BPCS interlock independent of the initiating cause, and a SIF. Training, procedures, and general inspection do not qualify as IPLs on their own.

#### Equations

The mitigated frequency of the consequence, before adding the new SIF, is:

$$f^C = f^I \times \prod_{j=1}^{J} PFD_j \times \prod_{m} P_m$$

where $f^I$ is the initiating event frequency (per year), $PFD_j$ is the probability of failure on demand of IPL $j$, and $P_m$ are conditional modifiers such as probability of ignition, probability of a person being present, and probability of fatality given exposure.

The required risk reduction and the required SIF integrity are:

$$RRF_{req} = \frac{f^C}{f_{target}}, \qquad PFD_{SIF,req} = \frac{1}{RRF_{req}}$$

If $RRF_{req} \le 1$, no further risk reduction is needed for that scenario. If the SIF is a high-demand function, the equivalent requirement is on the dangerous failure frequency:

$$PFH_{req} \approx \frac{f_{target}}{\prod_{m} P_m}$$

where the other layers are not credited and the demand on the SIF is continuous or frequent. [Inference] This simplified form assumes the SIF failure directly leads to the consequence, with only the conditional modifiers in between.

#### Typical Values

Generic values commonly used in published LOPA guidance are shown below. Sites should adopt their own approved values, based on data, application, and company policy.

| Item | Typical value |
| --- | --- |
| BPCS loop failure as an initiating event | $10^{-1}$ per year |
| Pump or cooling-water failure as an initiating event | $10^{-1}$ per year (site data preferred) |
| BPCS as an IPL | $PFD = 10^{-1}$ |
| Operator response to an independent alarm | $PFD = 10^{-1}$ (depends on time and training) |
| Relief valve in clean service | $PFD = 10^{-2}$ |
| Dike or bund | $PFD = 10^{-2}$ |
| SIF SIL 1 / 2 / 3 | $PFD = 10^{-1}$ / $10^{-2}$ / $10^{-3}$ (band upper bounds) |

IEC 61511 limits how much risk reduction a BPCS may claim. A function in the BPCS that claims more than a risk reduction factor of 10 is expected to meet the requirements applying to a SIS. [Inference] Many sites credit at most one BPCS layer per scenario and none if the BPCS is the cause.

#### Enabling Conditions and Conditional Modifiers

- An **enabling condition** is a condition that must be present for the initiating event to lead to the scenario, such as a particular operating mode. It is applied as a probability or time fraction on the initiating event frequency.
- A **conditional modifier** changes the consequence, such as ignition, occupancy, or fatality. These are not protection layers, and they must not be used to hide an unclear consequence definition.

#### Worked Example

Scenario: loss of cooling to an exothermic batch reactor leads to a runaway reaction and overpressure above the design pressure, with vessel rupture and a fatality. The target for a single-fatality scenario is $f_{target}=10^{-5}$ per year. Values are illustrative.

| Step | Item | Value |
| --- | --- | --- |
| Initiating event | Cooling water pump failure | $f^I = 0.1$ per year |
| IPL 1 | BPCS high-temperature trip of the feed, independent of the cooling loop | $PFD = 0.1$ |
| IPL 2 (not credited) | Pressure relief valve, not sized for two-phase runaway flow | no credit (not effective) |
| Modifier | Probability that personnel are in the affected area | 0.3 |
| Modifier | Probability of fatality given exposure | 0.5 |
| Mitigated frequency | $0.1 \times 0.1 \times 0.3 \times 0.5$ | $1.5\times10^{-3}$ per year |
| Required RRF | $1.5\times10^{-3} / 10^{-5}$ | 150 |
| Required SIF PFD | $1/150$ | $6.7\times10^{-3}$ |

**Output**

The required $PFD$ of $6.7\times10^{-3}$ lies in the SIL 2 band ($10^{-3}\le PFD < 10^{-2}$), so the SIF is assigned SIL 2. The design target is therefore a $PFD_{avg}$ of at most $6.7\times10^{-3}$, not just the band edge of $10^{-2}$. If the relief valve had been sized and could be credited with $PFD=0.01$, the required risk reduction would have fallen to $RRF=1.5$, and the SIF would not be needed. This shows why the independence and effectiveness checks on each credited IPL carry so much weight.

#### Scripted LOPA Calculation

A small script keeps the arithmetic consistent across many scenarios and records the inputs. This example is vendor-neutral Python.

```python
def required_sil(pfd_req: float) -> str:
    """Map a required low-demand PFD to a SIL band."""
    if pfd_req >= 1.0:
        return "No risk reduction required"
    if pfd_req >= 1e-1:
        return "Below SIL 1 (risk reduction factor less than 10)"
    if pfd_req >= 1e-2:
        return "SIL 1"
    if pfd_req >= 1e-3:
        return "SIL 2"
    if pfd_req >= 1e-4:
        return "SIL 3"
    if pfd_req >= 1e-5:
        return "SIL 4 (consider redesign)"
    return "Beyond SIL 4 (redesign required)"


def lopa(f_initiating, ipl_pfds, modifiers, f_target):
    """Return mitigated frequency, required RRF, required PFD, and SIL text."""
    f_mitigated = f_initiating
    for p in (*ipl_pfds, *modifiers):
        f_mitigated *= p
    if f_mitigated <= f_target:
        return f_mitigated, 1.0, 1.0, "No SIF required"
    rrf = f_mitigated / f_target
    pfd_req = 1.0 / rrf
    return f_mitigated, rrf, pfd_req, required_sil(pfd_req)


if __name__ == "__main__":
    f_mit, rrf, pfd_req, sil = lopa(
        f_initiating=0.1,
        ipl_pfds=[0.1],          # BPCS trip only; relief valve not credited
        modifiers=[0.3, 0.5],    # occupancy, fatality
        f_target=1e-5,
    )
    print(f"Mitigated frequency : {f_mit:.2e} per year")
    print(f"Required RRF        : {rrf:.0f}")
    print(f"Required PFD        : {pfd_req:.2e}")
    print(f"Result              : {sil}")
```

**Output**

```text
Mitigated frequency : 1.50e-03 per year
Required RRF        : 150
Required PFD        : 6.67e-03
Result              : SIL 2
```

#### Multiple Scenarios and Cumulative Risk

A single SIF may protect against several scenarios, and a single scenario may have several initiating events. Two rules apply:

- The SIF is assigned the **highest** SIL required by any scenario it protects against.
- The sum of the residual frequencies of all scenarios in a consequence category should not exceed the aggregate target for that category:

$$\sum_{k} f_k^{C} \le f_{target,total}$$

where $f_k^{C}$ is the residual frequency of scenario $k$ after all the credited protection, including the SIF at its designed integrity.

### Quantitative Methods

For scenarios with complex interactions, large consequences, or societal risk concerns, **Quantitative Risk Assessment (QRA)** is used. It typically includes:

- **Frequency analysis** with fault trees (to combine causes) and event trees (to model the branching of outcomes, such as ignition and escalation)
- **Consequence modeling** of release, dispersion, fire, explosion, and toxic effects
- **Vulnerability and population analysis** to find the probability of fatality for exposed people
- **Risk integration** into individual risk contours and F-N curves, which are compared with the criteria

The results can set the required SIF integrity directly, or provide the calibration of simpler methods such as a risk graph. Uncertainty in the data and the models is large, so sensitivity studies are normal practice.

### Process of a SIL Determination Study

#### Preparation

- Define the scope, the method, and the tolerable risk criteria in a written procedure.
- Collect the inputs: HAZOP or PHA results, P&IDs, cause-and-effect matrices, relief valve datasheets, equipment and reliability data, incident history, operating procedures, and prior SIL studies.
- Assemble a team with process, operations, instrumentation and control, safety, and maintenance knowledge, and a facilitator competent in the method.

#### Conduct

1. Take each scenario that needs a SIF or an upgrade of an existing SIF.
2. Confirm the consequence, with its credible worst case if no protection acts.
3. Set the tolerable frequency from the criteria.
4. Establish the initiating events and frequencies, and the demand mode.
5. Identify the protection layers and test each credit against independence, effectiveness, dependability, and auditability.
6. Calculate the required risk reduction and assign the SIL.
7. Record assumptions and the evidence, including the proof test interval that the IPLs assume.
8. Raise actions for any issues, such as a layer that cannot be credited or a process change that would reduce the hazard.

#### Output

A SIL determination record normally includes:

- the scope, method, and criteria used
- the scenario description and the initiating event with its source of data
- the IPLs credited, with PFD values and the justification for each
- the conditional modifiers
- the mitigated frequency, target, required RRF, and SIL
- the demand mode and the process safety time
- the assumptions that must be carried into the Safety Requirements Specification
- the participants, date, and revision

**Example**

A worksheet row for the reactor scenario:

| Field | Entry |
| --- | --- |
| SIF tag | SIF-205, high reactor temperature shutdown |
| Scenario | Loss of cooling leads to runaway reaction, overpressure, vessel rupture, fatality |
| Initiating event / frequency | Cooling water pump failure, 0.1 per year (site maintenance records) |
| IPLs credited | BPCS high-temperature trip of feed, $PFD=0.1$, independent transmitter and valve |
| IPLs not credited | Relief valve (not sized for two-phase runaway), operator action (insufficient time) |
| Modifiers | Occupancy 0.3, fatality 0.5 |
| Target | $10^{-5}$ per year |
| Mitigated frequency | $1.5\times10^{-3}$ per year |
| Required RRF / PFD | 150 / $6.7\times10^{-3}$ |
| Demand mode | Low demand |
| Assigned SIL | SIL 2 |
| Assumptions to carry forward | Proof test interval at most 1 year, BPCS trip remains independent of SIF-205, relief valve remains as is |

### Links to the SRS, Design, and Verification

The SIL determination output feeds the Safety Requirements Specification (SRS), which is the document that records the function, SIL, safe state, response time, and assumptions for each SIF. The following items must be transferred accurately:

| Determination output | Where it is used |
| --- | --- |
| SIL and required $PFD$ or $PFH$ | Design target and SIL verification calculation |
| Demand mode and expected demand rate | Choice of metric and checks of the demand record in operation |
| Process safety time | Limit on the response time of the SIF, with a margin |
| Credited IPLs and their conditions | Independence checks, proof test planning, management of change |
| Proof test interval assumed | Maintenance schedule and verification calculation |
| Safe state and fail-safe action | Logic design in the safety PLC and final element selection |

The SIL verification calculation then checks that the design reaches the required integrity. For a 1oo1 element with dangerous undetected failure rate $\lambda_{DU}$ and proof test interval $T_I$ in hours:

$$PFD_{avg} \approx \frac{\lambda_{DU}\,T_I}{2}$$

For a SIF made of series subsystems, the contributions add, and the total must be at or below the required $PFD_{SIF,req}$ from the determination. Architectural constraints and systematic capability must also be met, which are verification topics rather than determination topics.

### Review, Revalidation, and Management of Change

SIL determinations are not permanent. They should be reviewed:

- at the scheduled revalidation of the process hazard analysis (for example, every five years where a regulation such as OSHA PSM applies)
- whenever a change affects the hazard, the initiating event frequency, the protection layers, or the assumptions such as the proof test interval
- when operating data show a demand rate, failure rate, or bypass practice that differs from the assumptions
- after an incident or near miss involving the SIF or a credited IPL

Management of change should return the scenario to the determination step if the basis could be affected, and the SRS and the design must then be updated.

### Cybersecurity and Common Cause

A cyber attack could cause an initiating event, defeat the BPCS, or disable an IPL or the SIF itself, so the independence assumed in a LOPA can be weakened by shared networks, engineering workstations, or remote access. IEC 61511 calls for a security risk assessment of the SIS, and the IEC 62443 series is commonly used for the detailed practice. [Inference] The result may justify extra separation or additional layers, or the removal of credit for an IPL that shares a vulnerability with the initiating cause.

### Common Pitfalls

- Choosing the SIL to match an available device, or to a corporate habit such as "all trips are SIL 2", instead of deriving it
- Using an uncalibrated risk matrix or risk graph from another company or site
- Crediting an IPL that shares a sensor, controller, utility, or operator with the initiating event
- Crediting an operator response without enough time, a clear indication, and a manageable alarm load
- Crediting relief devices that are not sized or maintained for the scenario
- Double counting a safeguard as both a cause reduction and an IPL
- Applying conditional modifiers that were not justified, or using several modifiers to reach a convenient answer
- Treating the SIL band edge as the design target, without margin
- Ignoring the demand mode, or misjudging a frequent demand as low demand
- Failing to carry the assumptions (proof test interval, BPCS independence, relief sizing) into the SRS and the maintenance plan
- Not revisiting the determination after process or equipment changes

**Key Points**

- SIL determination converts a hazard and a tolerable risk into a required level of risk reduction for each SIF.
- The method must fit the scenario and be calibrated to the organization's tolerable risk criteria.
- In LOPA, the mitigated frequency is the initiating frequency multiplied by the IPL probabilities and conditional modifiers, and the required $PFD$ is the target divided by that frequency.
- Every credited layer must be independent, effective, dependable, and auditable, and the assumptions must be carried into the SRS, design, and operation.
- The determination must be reviewed whenever the hazard or the protection changes.

**Conclusion**

A well-founded SIL is the product of clear tolerable risk criteria, honest crediting of other protection layers, and a documented method. For the PLC engineer, the SIL, the demand mode, the process safety time, and the assumptions recorded here become the requirements against which the safety logic is designed, verified, tested, and maintained.

**Next Steps**

**Related Topics**

- Process hazard analysis with HAZOP and LOPA
- Calibrating a risk graph to tolerable risk criteria
- Independent protection layer credit and common cause analysis
- Safety Requirements Specification content and templates
- SIL verification: architectural constraints, common cause, and proof test coverage
- Fault tree and event tree analysis for QRA
- F-N curves and societal risk criteria
- Bypass management and its effect on assumed risk reduction
- Management of change and revalidation of SIL determinations
- Security risk assessment for safety instrumented systems