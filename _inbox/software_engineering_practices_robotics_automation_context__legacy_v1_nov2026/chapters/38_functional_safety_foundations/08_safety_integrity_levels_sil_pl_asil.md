## Safety Integrity Levels (SIL, PL, ASIL)


A safety integrity level is a discrete grade that expresses how much confidence is required, and must be demonstrated, that a safety function performs when needed. Three scheme families dominate robotics and automation:

- **SIL (Safety Integrity Level)**: defined in IEC 61508 (the generic functional safety standard for electrical, electronic, and programmable systems). It is applied in machinery by IEC 62061 and in process industries by IEC 61511.
- **PL (Performance Level)**: defined in ISO 13849-1 for safety-related parts of machinery control systems.
- **ASIL (Automotive Safety Integrity Level)**: defined in ISO 26262 for road vehicle electrical and electronic systems.

Robot cells, collaborative robots, autonomous mobile robots (AMRs), and robot safety components (safety PLCs, safety LiDARs, servo drives with safe torque off) use these grades in datasheets, certificates, and procurement requirements. Integrators need to read, derive, combine, and verify them.

### Prerequisites

Each prerequisite comes with a robotics example. The three schemes build on all of them, so work through any that feel unfamiliar first.

#### Hazard, harm, and risk

- **Harm**: physical injury or damage to health. Example: crushing of a hand.
- **Hazard**: a potential source of harm. Example: a robot arm moving at speed inside a shared workspace.
- **Risk**: a combination of the severity of the harm and the probability of its occurrence.

Integrity levels are derived from risk. The more risk a safety function must remove, the higher the integrity it needs.

#### Safety function

A **safety function** is a function whose failure can raise risk. It is built as a chain: **sensor, logic, actuator**.

**Example:** a safety LiDAR (sensor) detects a person, a safety controller (logic) evaluates the protective field, and a safe torque off (STO) circuit in the drive (actuator) removes motor torque.

An integrity level is assigned to a safety function, not to a whole robot.

#### Dangerous versus safe failures

A failure is **dangerous** if it can prevent the safety function from acting on demand, or put the system in a hazardous state. It is **safe** if it leads to the safe state or has no effect on the safety function.

**Example:** a contactor that welds closed so power cannot be removed is a dangerous failure. A contactor that drops out spuriously and stops the robot is a safe failure.

Diagnostics split dangerous failures further: **detected** (a diagnostic finds it and drives the system to a safe state) versus **undetected** (nothing reveals it).

#### Failure rate

A constant failure rate $\lambda$ (failures per hour) gives a mean time to failure:

$$MTTF = \frac{1}{\lambda}$$

The rates are partitioned as follows:

$$\lambda = \lambda_S + \lambda_{DD} + \lambda_{DU}$$

where $\lambda_S$ is the safe rate, $\lambda_{DD}$ is the dangerous detected rate, and $\lambda_{DU}$ is the dangerous undetected rate. The total dangerous rate is $\lambda_D=\lambda_{DD}+\lambda_{DU}$.

Two derived ratios appear throughout the standards:

$$DC = \frac{\lambda_{DD}}{\lambda_{D}} \qquad\qquad SFF = \frac{\lambda_S+\lambda_{DD}}{\lambda_S+\lambda_{DD}+\lambda_{DU}}$$

**Diagnostic coverage (DC)** is the fraction of dangerous failures that diagnostics detect. The **safe failure fraction (SFF)** is the fraction of all failures that are safe or detected.

#### Demand modes

- **Low demand mode**: the safety function is demanded rarely, at most about once per year. The relevant measure is the **average probability of dangerous failure on demand**, $PFD_{avg}$.
- **High demand or continuous mode**: demanded more than once per year, or operating continuously. The relevant measure is the **average frequency of dangerous failure per hour**, PFH.

Most robot and machinery safety functions (personnel detection, speed monitoring, guard interlocks) are demanded often and are therefore treated in high demand or continuous mode.

#### Random versus systematic failures

- **Random hardware failures** occur at random times from degradation mechanisms. They can be described statistically, so they are quantified with $\lambda$.
- **Systematic failures** are caused by mistakes in specification, design, implementation, or operation. Software defects are the usual example. They are not quantified by failure rates. Standards address them through **process rigor** and prescribed techniques that scale with the integrity level.

#### Hardware fault tolerance and common cause failure

**Hardware fault tolerance (HFT)** of $N$ means that $N+1$ faults are needed to lose the safety function. A single channel has HFT $0$, and a two-channel redundant structure has HFT $1$.

A **common cause failure (CCF)** is one cause (a shared power supply, a shared design flaw, a shared environmental stress) that defeats several redundant channels at once. A simple model is the **beta-factor** $\beta$, the fraction of a channel's dangerous undetected failures that affect all channels simultaneously.

**Checkpoint 1**

1. A safety LiDAR output sticks in the "no person detected" state. Is this a safe or a dangerous failure?
2. A safety function is demanded roughly 40 times per shift. Which measure applies, $PFD_{avg}$ or PFH?
3. A channel has $\lambda_S=1\times10^{-6}$, $\lambda_{DD}=3\times10^{-6}$, $\lambda_{DU}=1\times10^{-6}$ per hour. What is its SFF?

*Answers:* (1) Dangerous, because the function silently stops working. (2) PFH, because the demand rate is far above once per year. (3) $SFF=(1+3)/(1+3+1)=0.8$, so 80%.

We need these prerequisites first because every integrity level is a statement about dangerous failure rates, how well failures are detected, how much redundancy exists, and how carefully systematic faults were avoided.

### What an Integrity Level Is, and Is Not

An integrity level is a **target for a safety function**, and it is **demonstrated** by three kinds of evidence:

1. **Random hardware failures**: the computed $PFD_{avg}$, PFH, or PMHF (probabilistic metric for random hardware failures) must be below the limit for the level.
2. **Architectural constraints**: the structure must have enough fault tolerance and diagnostic quality. These appear as HFT and SFF limits in IEC 61508, as Category and DC requirements in ISO 13849-1, and as SPFM and LFM metrics in ISO 26262.
3. **Systematic integrity**: the development process, techniques, and tools must be rigorous enough for the level.

A claim holds only at the **weakest** of the three. A component with a very low failure rate still cannot support a high level if its development process or diagnostics are inadequate.

What an integrity level is not:

- It is not a property of a product alone. Components carry a *capability* (for example, "suitable for use in SIL 2 safety functions"), and the integrator still must show the full safety function meets the target.
- It is not a guarantee that no accident occurs. It is a measure of required risk reduction and the confidence in it.
- Levels in different schemes are not formally interchangeable. Some correspondences are defined, and others are only approximate.

```mermaid
flowchart TD
    A["Hazard analysis and risk assessment"] --> B["Define safety function and required integrity<br/>SIL, PLr, or ASIL"]
    B --> C["Design architecture and select components"]
    C --> D["Random hardware failures<br/>PFD, PFH, PMHF, MTTFd"]
    C --> E["Architectural limits<br/>HFT and SFF, Category and DC, SPFM and LFM"]
    C --> F["Systematic integrity<br/>Process rigor, techniques, software and tools"]
    D --> G{"All three satisfied?"}
    E --> G
    F --> G
    G -->|"No"| C
    G -->|"Yes"| H["Validate and document in the safety case"]
    H -.->|"change or new data"| A
```

### Overview of the Three Schemes

| Aspect | SIL | PL | ASIL |
| --- | --- | --- | --- |
| Governing standards | IEC 61508 (generic), IEC 62061 (machinery), IEC 61511 (process) | ISO 13849-1 (with ISO 13849-2 for validation) | ISO 26262 |
| Typical domain | Any electrical, electronic, or programmable safety system | Safety-related control parts of machinery | Road vehicles |
| Levels | SIL 1 to 4 (IEC 62061 covers 1 to 3) | PL a to e | QM, then ASIL A to D |
| Assigned to | Safety function | Safety function | Safety goal, inherited by derived requirements |
| Risk inputs | Risk graph, LOPA, calibrated matrix, or the IEC 62061 table | Risk graph using S, F, P | Classification using S, E, C |
| Quantitative measure | $PFD_{avg}$ (low demand), PFH (high demand or continuous) | PFH, via Category, MTTFd, $DC_{avg}$, CCF | PMHF, with SPFM and LFM |
| Architectural limits | HFT and SFF tables, Type A and B | Designated architectures, Categories B, 1, 2, 3, 4 | SPFM, LFM, ASIL decomposition |
| Systematic measures | Systematic capability (SC 1 to 4), lifecycle techniques | Systematic measures and software requirements in ISO 13849-1 and -2 | ASIL-dependent method tables in Parts 4 to 6 and 8 |

The numeric bands for the high demand schemes, on one logarithmic axis, look like this:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 380" width="820" height="380" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">

<title>Integrity Level Bands by Dangerous Failure Rate (svg_diagram)</title>

<g fill="currentColor" stroke="none" text-anchor="middle">

<text x="410" y="26" font-size="15" font-weight="bold">Integrity Level Bands by Dangerous Failure Rate (svg_diagram)</text>

<text x="410" y="46" font-size="12">Failure rate per hour on a logarithmic axis. Lower values are safer (to the right).</text>

</g>

<g stroke-width="1" stroke-dasharray="3 4" opacity="0.4">

<line x1="150" y1="62" x2="150" y2="300" />

<line x1="270" y1="62" x2="270" y2="300" />

<line x1="390" y1="62" x2="390" y2="300" />

<line x1="510" y1="62" x2="510" y2="300" />

<line x1="630" y1="62" x2="630" y2="300" />

<line x1="750" y1="62" x2="750" y2="300" />

</g>

<rect x="270" y="70" width="120" height="44" />

<rect x="390" y="70" width="120" height="44" />

<rect x="510" y="70" width="120" height="44" />

<rect x="630" y="70" width="120" height="44" />

<rect x="150" y="140" width="120" height="44" />

<rect x="270" y="140" width="63" height="44" />

<rect x="333" y="140" width="57" height="44" />

<rect x="390" y="140" width="120" height="44" />

<rect x="510" y="140" width="120" height="44" />

<rect x="510" y="210" width="240" height="30" />

<rect x="630" y="246" width="120" height="30" />

<line x1="150" y1="300" x2="750" y2="300" />

<line x1="150" y1="300" x2="150" y2="308" />

<line x1="270" y1="300" x2="270" y2="308" />

<line x1="390" y1="300" x2="390" y2="308" />

<line x1="510" y1="300" x2="510" y2="308" />

<line x1="630" y1="300" x2="630" y2="308" />

<line x1="750" y1="300" x2="750" y2="308" />

<g fill="currentColor" stroke="none" text-anchor="middle">

<text x="330" y="97">SIL 1</text>

<text x="450" y="97">SIL 2</text>

<text x="570" y="97">SIL 3</text>

<text x="690" y="97">SIL 4</text>

<text x="210" y="167">PL a</text>

<text x="302" y="167">PL b</text>

<text x="361" y="167">PL c</text>

<text x="450" y="167">PL d</text>

<text x="570" y="167">PL e</text>

<text x="630" y="230" font-size="11">ASIL B and C: below 1e-7</text>

<text x="690" y="266" font-size="11">ASIL D: below 1e-8</text>

<text x="150" y="324">1e-4</text>

<text x="270" y="324">1e-5</text>

<text x="390" y="324">1e-6</text>

<text x="510" y="324">1e-7</text>

<text x="630" y="324">1e-8</text>

<text x="750" y="324">1e-9</text>

<text x="450" y="348">Dangerous failure rate per hour (PFH or PMHF)</text>

<text x="450" y="368" font-size="11">ASIL A has no numeric target. SIL bars are for high demand or continuous mode.</text>

</g>

<g fill="currentColor" stroke="none" text-anchor="start">

<text x="8" y="88">IEC 61508 SIL</text>

<text x="8" y="104" font-size="11">(PFH bands)</text>

<text x="8" y="158">ISO 13849-1 PL</text>

<text x="8" y="174" font-size="11">(PFH bands)</text>

<text x="8" y="232">ISO 26262</text>

<text x="8" y="248" font-size="11">(PMHF targets)</text>

</g>

</svg>

### IEC 61508 and SIL

#### Structure and derived standards

IEC 61508 has seven parts: general requirements (Part 1), hardware (Part 2), software (Part 3), definitions (Part 4), example methods to determine SIL (Part 5), application guidelines (Part 6), and overview of techniques (Part 7). Sector standards build on it:

| Standard | Sector | Notes |
| --- | --- | --- |
| IEC 62061 | Machinery | SIL 1 to 3 for machinery safety functions |
| IEC 61511 | Process industry | SIL 1 to 4, low demand focus |
| IEC 61800-5-2 | Power drive systems | Defines safety functions such as STO, SS1, SLS |
| EN 50126, 50128, 50129 | Railway | SIL 0 to 4, tolerable hazard rates |

#### Target failure measures

| SIL | $PFD_{avg}$ (low demand) | PFH per hour (high demand or continuous) |
| --- | --- | --- |
| 1 | $\ge10^{-2}$ to $<10^{-1}$ | $\ge10^{-6}$ to $<10^{-5}$ |
| 2 | $\ge10^{-3}$ to $<10^{-2}$ | $\ge10^{-7}$ to $<10^{-6}$ |
| 3 | $\ge10^{-4}$ to $<10^{-3}$ | $\ge10^{-8}$ to $<10^{-7}$ |
| 4 | $\ge10^{-5}$ to $<10^{-4}$ | $\ge10^{-9}$ to $<10^{-8}$ |

The risk reduction factor is $RRF = 1/PFD_{avg}$. For example, $PFD_{avg}=4.4\times10^{-3}$ is an RRF of about 230. Verify the table against the edition your project is bound to.

#### Determining the required SIL

IEC 61508-5 describes several approaches. All start from a risk assessment and ask how much risk reduction a safety function must provide:

- **Risk graph**: qualitative, using parameters such as consequence, exposure, avoidance, and demand rate.
- **Layer of protection analysis (LOPA)**: semi-quantitative, crediting independent protection layers until the residual frequency meets a tolerable target.
- **Calibrated risk matrix**: a matrix whose cells have been mapped to SIL by the organization.
- **IEC 62061 table**: for machinery, combines severity with a class built from frequency and duration of exposure, probability of a hazardous event, and possibility of avoidance.

#### Hardware requirements

A SIL claim for a subsystem needs both the quantitative PFD or PFH limit and the architectural constraint.

**Subsystem types.**

- **Type A**: failure modes of all components are well defined, behavior under fault conditions can be fully determined, and enough dependable field data exist. Examples: relays, simple discrete circuits.
- **Type B**: everything else. Examples: microcontrollers, ASICs, complex sensors.

**Maximum SIL by SFF and HFT (Route 1H).** Values are the highest SIL claimable.

| SFF | Type A, HFT 0 | Type A, HFT 1 | Type A, HFT 2 | Type B, HFT 0 | Type B, HFT 1 | Type B, HFT 2 |
| --- | --- | --- | --- | --- | --- | --- |
| below 60% | SIL 1 | SIL 2 | SIL 3 | not allowed | SIL 1 | SIL 2 |
| 60% to below 90% | SIL 2 | SIL 3 | SIL 4 | SIL 1 | SIL 2 | SIL 3 |
| 90% to below 99% | SIL 3 | SIL 4 | SIL 4 | SIL 2 | SIL 3 | SIL 4 |
| 99% or above | SIL 3 | SIL 4 | SIL 4 | SIL 3 | SIL 4 | SIL 4 |

IEC 61508-2 also offers an alternative (Route 2H) based on field-proven data and conservative failure rates. Its conditions are demanding, so consult the standard before relying on it.

**Combining subsystems.** For a series chain of sensor, logic, and actuator subsystems, the failure measures add:

$$PFH_{SF} \approx \sum_{i} PFH_i \qquad\qquad PFD_{avg,SF} \approx \sum_{i} PFD_{avg,i}$$

The SIL of the chain is limited by the architectural constraints of each subsystem as well as by the sum.

#### Common architecture formulas (low demand)

Simplified approximations, valid when $\lambda_{DU}T_I \ll 1$, where $T_I$ is the proof test interval:

$$PFD_{avg}^{1oo1} \approx \frac{\lambda_{DU}\,T_I}{2}$$



$$PFD_{avg}^{1oo2} \approx \frac{\bigl((1-\beta)\lambda_{DU}T_I\bigr)^2}{3} + \beta\,\frac{\lambda_{DU}T_I}{2}$$



$$PFD_{avg}^{2oo3} \approx \bigl((1-\beta)\lambda_{DU}T_I\bigr)^2 + \beta\,\frac{\lambda_{DU}T_I}{2}$$

Here "1oo2" means one out of two channels suffices to perform the safety function, and "2oo3" means two out of three. These expressions omit the contribution of detected failures and repair times, which IEC 61508-6 includes in fuller formulas. Treat the results as screening estimates, and use validated tools for a safety case.

#### Systematic capability and software

**Systematic capability (SC 1 to 4)** states the highest SIL for which an element is suitable regarding systematic failures. An element with SC 2 cannot be used alone in a SIL 3 safety function. The evidence is process rigor, and the standard offers routes based on compliance with the lifecycle, proven-in-use data, or compliant item assessment.

IEC 61508-3 lists software techniques as not recommended, recommended, or highly recommended, depending on the SIL. As the SIL rises, techniques such as modular design, defensive programming, static analysis, structural coverage measurement, and independent verification move toward highly recommended.

#### Worked example: low demand architecture

A single dangerous-undetected failure rate $\lambda_{DU}=1.0\times10^{-6}$ per hour, proof test interval $T_I=8760$ h (one year), and the rates from Checkpoint 1 ($\lambda_S=10^{-6}$, $\lambda_{DD}=3\times10^{-6}$) describe a Type B channel with $SFF=80\%$. Hand calculation of $PFD_{avg}$:

- 1oo1: $10^{-6}\times8760/2=4.38\times10^{-3}$, which lies in the SIL 2 band.
- 1oo2 with $\beta=0.05$: $\bigl((0.95)(8.76\times10^{-3})\bigr)^2/3 + 0.05\times4.38\times10^{-3} = 2.31\times10^{-5}+2.19\times10^{-4}=2.42\times10^{-4}$, which lies in the SIL 3 band. The common-cause term dominates. With $\beta=0$ the same structure would give $2.56\times10^{-5}$, a SIL 4 band value, so a plausible-looking redundancy claim shrinks by about a factor of 10 once common cause is considered.

Because the subsystem is Type B with $SFF=80\%$, the architectural table limits the claim to SIL 1 at HFT 0 and SIL 2 at HFT 1, regardless of the $PFD_{avg}$ values above.

```python
HOURS_PER_YEAR = 8760


def pfd_1oo1(lam_du, ti):
    return lam_du * ti / 2


def pfd_1oo2(lam_du, ti, beta):
    return ((1 - beta) * lam_du * ti) ** 2 / 3 + beta * lam_du * ti / 2


def pfd_2oo3(lam_du, ti, beta):
    return ((1 - beta) * lam_du * ti) ** 2 + beta * lam_du * ti / 2


def sil_from_pfd(pfd):
    bands = ((1e-5, 1e-4, 4), (1e-4, 1e-3, 3), (1e-3, 1e-2, 2), (1e-2, 1e-1, 1))
    for lo, hi, sil in bands:
        if lo <= pfd < hi:
            return sil
    return 0


def sff(l_s, l_dd, l_du):
    return (l_s + l_dd) / (l_s + l_dd + l_du)


def sff_band(x):
    return 0 if x < 0.60 else 1 if x < 0.90 else 2 if x < 0.99 else 3


TABLE_B = {0: (0, 1, 2), 1: (1, 2, 3), 2: (2, 3, 4), 3: (3, 4, 4)}  # Type B, HFT 0..2


def arch_limit_type_b(x, hft):
    return TABLE_B[sff_band(x)][hft]


l_s, l_dd, l_du = 1.0e-6, 3.0e-6, 1.0e-6
ti, beta, sc = HOURS_PER_YEAR, 0.05, 3      # sc: assumed systematic capability
s = sff(l_s, l_dd, l_du)
print(f"SFF = {s:.1%}")

cases = (
    ("1oo1", pfd_1oo1(l_du, ti), 0),
    ("1oo2", pfd_1oo2(l_du, ti, beta), 1),
)
for name, pfd, hft in cases:
    by_pfd = sil_from_pfd(pfd)
    lim = arch_limit_type_b(s, hft)
    print(f"{name}: PFDavg={pfd:.3e} -> SIL {by_pfd} by PFD; "
          f"limit {lim} by architecture; claim SIL {min(by_pfd, lim, sc)}")
```

**Output** (expected, derived by hand calculation):

```text
SFF = 80.0%
1oo1: PFDavg=4.380e-03 -> SIL 2 by PFD; limit 1 by architecture; claim SIL 1
1oo2: PFDavg=2.421e-04 -> SIL 3 by PFD; limit 2 by architecture; claim SIL 2
```

The claim is the minimum of the three evidence types. Improving diagnostics (raising SFF above 90%) would lift the architectural limit and is often cheaper than adding more redundancy.

**Checkpoint 2**

1. In the example, what single change would raise the architectural limit of the 1oo2 structure?
2. Why can a perfectly low $PFD_{avg}$ not justify SIL 3 for a Type B element with $SFF=70\%$ and HFT 0?

*Answers:* (1) Raising SFF to 90% or above (better diagnostic coverage), which moves the Type B HFT 1 limit from SIL 2 to SIL 3. (2) The Type B table caps HFT 0 and SFF 60% to below 90% at SIL 1, and the quantitative target and the architectural constraint must both be satisfied.

### ISO 13849-1 and PL

#### Required performance level (PLr)

ISO 13849-1 Annex A provides a risk graph with three parameters:

- **S, severity of injury**: S1 slight (normally reversible), S2 serious (normally irreversible, including death).
- **F, frequency and duration of exposure**: F1 seldom to less often and/or short exposure, F2 frequent to continuous and/or long exposure.
- **P, possibility of avoiding the hazard**: P1 possible under specific conditions, P2 scarcely possible.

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

The parameters must come from a documented risk assessment (ISO 12100 describes the machinery risk assessment process), not from convenience.

#### PFH bands and the SIL relationship

| PL | PFH per hour | Approximate SIL |
| --- | --- | --- |
| a | $\ge10^{-5}$ to $<10^{-4}$ | none |
| b | $\ge3\times10^{-6}$ to $<10^{-5}$ | 1 |
| c | $\ge10^{-6}$ to $<3\times10^{-6}$ | 1 |
| d | $\ge10^{-7}$ to $<10^{-6}$ | 2 |
| e | $\ge10^{-8}$ to $<10^{-7}$ | 3 |

PL a has no SIL counterpart. PL b and PL c both correspond to SIL 1.

#### Achieved PL: the four determinants

The PL of a safety-related part of a control system (SRP/CS) follows from four things:

1. **Category** (the structure and fault behavior).
2. **MTTFd**: mean time to dangerous failure of each channel.
3. **DC_avg**: average diagnostic coverage.
4. **CCF** protection: at least 65 of 100 points for Categories 2, 3, and 4 (score from the measures table in Annex F).

Additionally, systematic failure measures and software requirements apply, and the mission time is assumed to be 20 years.

**Categories.**

| Category | Principle | Typical maximum PL |
| --- | --- | --- |
| B | Basic safety principles. A single fault can cause loss of the safety function. | b |
| 1 | Well-tried components and well-tried principles. Single channel, no diagnostics. | c |
| 2 | A test function checks the safety function at suitable intervals. Commonly stated: test rate at least 100 times the demand rate. | d |
| 3 | Redundant structure. A single fault does not lose the safety function, and it is detected where reasonably practicable. | e |
| 4 | Redundant structure. A single fault does not lose the safety function, it is detected at or before the next demand, and an accumulation of undetected faults is considered. | e |

**MTTFd classes** (each channel, with a cap of 100 years in the 2015 edition, so confirm the cap for the edition in force):

| Class | MTTFd |
| --- | --- |
| Low | 3 to below 10 years |
| Medium | 10 to below 30 years |
| High | 30 to 100 years |

**DC classes:**

| Class | DC |
| --- | --- |
| None | below 60% |
| Low | 60% to below 90% |
| Medium | 90% to below 99% |
| High | 99% or above |

#### Simplified lookup for achieved PL

| MTTFd class | B, DC none | 1, DC none | 2, DC low | 2, DC medium | 3, DC low | 3, DC medium | 4, DC high |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Low | a | not covered | a | b | b | c | not covered |
| Medium | b | not covered | b | c | c | d | not covered |
| High | not covered | c | c | d | d | e | e |

This table is a class-based summary of the standard's simplified method. Verify it against the edition in force. Near class boundaries, confirm with the PFH-based calculation (the PFH tables of the standard or a validated tool).

**Why single channels saturate.** For a single channel without diagnostics, $PFH\approx\lambda_D = 1/MTTF_d$. At the top of the MTTFd range:

$$PFH \approx \frac{1}{100\ \text{years}\times8760\ \text{h/year}} \approx 1.14\times10^{-6}\ \text{per hour}$$

That lies in the PL c band, so a single-channel structure cannot reach PL d. At the lower edge of "high" (30 years) the same estimate gives $3.8\times10^{-6}$, in the PL b band. This is why the class table should be checked against the PFH calculation near class edges.

#### Formulas

For electromechanical components, MTTFd comes from the **B10d** value (number of cycles at which 10% of components fail dangerously):

$$MTTF_d = \frac{B_{10d}}{0.1\, n_{op}} \qquad\qquad n_{op}=\frac{d_{op}\,h_{op}\,3600}{t_{cycle}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the cycle time in seconds.

Components of one channel add as failure rates:

$$\frac{1}{MTTF_d} = \sum_i \frac{1}{MTTF_{d,i}}$$

For two channels with different values, the symmetrized value is:

$$MTTF_d = \frac{2}{3}\left(MTTF_{d,C1}+MTTF_{d,C2}-\frac{1}{\frac{1}{MTTF_{d,C1}}+\frac{1}{MTTF_{d,C2}}}\right)$$

For identical channels this equals the MTTFd of a single channel. The average diagnostic coverage over the components of a channel is weighted by failure rate:

$$DC_{avg} = \frac{\sum_i DC_i/MTTF_{d,i}}{\sum_i 1/MTTF_{d,i}}$$

#### CCF scoring

Annex F lists measures with points. The commonly tabulated allocation is:

| Measure | Points |
| --- | --- |
| Separation or segregation | 15 |
| Diversity | 20 |
| Protection against overvoltage, overpressure, and similar | 15 |
| Well-tried components | 5 |
| Assessment and analysis (for example, failure analysis) | 5 |
| Competence and training | 5 |
| Environmental: EMC | 25 |
| Environmental: other influences | 10 |

A total of at least 65 is required. Verify the points against the edition in force.

#### Combining subsystems

When subsystems are combined in series to form one safety function, the PFH values add. In the simplified procedure, the PL is also bounded by the lowest-PL subsystem and the number of subsystems at that level ($N_{low}$):

| Lowest PL in series | $N_{low}$ | Resulting PL |
| --- | --- | --- |
| a | up to 3 | a |
| a | more than 3 | not allowed |
| b | up to 2 | b |
| b | more than 2 | a |
| c | up to 2 | c |
| c | more than 2 | b |
| d | up to 3 | d |
| d | more than 3 | c |
| e | up to 3 | e |
| e | more than 3 | d |

Verify this table against the edition in force.

#### Validation and fault exclusion

ISO 13849-2 provides validation requirements and lists well-tried components and faults that can be excluded under stated conditions (for example, certain mechanical failures). A fault exclusion must be justified. Using one without justification is a common source of overstated claims.

#### Worked example: output stage of a protective stop

An output stage has two contactors, one per channel, in a Category 3 structure. Assume the following illustrative values: $B_{10d}=200{,}000$ cycles, operation on 220 days per year for 16 hours per day, one cycle every 600 s, $DC_{avg}=90\%$ via monitoring of the contactors, and PLr determined from $S2$, $F2$, $P1$.

```python
RISK_GRAPH = {
    ("S1", "F1", "P1"): "a", ("S1", "F1", "P2"): "b",
    ("S1", "F2", "P1"): "b", ("S1", "F2", "P2"): "c",
    ("S2", "F1", "P1"): "c", ("S2", "F1", "P2"): "d",
    ("S2", "F2", "P1"): "d", ("S2", "F2", "P2"): "e",
}

PL_SIMPLIFIED = {  # (category, DC class, MTTFd class) -> PL
    ("B", "none", "low"): "a", ("B", "none", "medium"): "b",
    ("1", "none", "high"): "c",
    ("2", "low", "low"): "a", ("2", "low", "medium"): "b", ("2", "low", "high"): "c",
    ("2", "medium", "low"): "b", ("2", "medium", "medium"): "c", ("2", "medium", "high"): "d",
    ("3", "low", "low"): "b", ("3", "low", "medium"): "c", ("3", "low", "high"): "d",
    ("3", "medium", "low"): "c", ("3", "medium", "medium"): "d", ("3", "medium", "high"): "e",
    ("4", "high", "high"): "e",
}


def operations_per_year(d_op, h_op, t_cycle_s):
    return d_op * h_op * 3600 / t_cycle_s


def mttfd_from_b10d(b10d, n_op):
    return b10d / (0.1 * n_op)


def mttfd_class(years):
    years = min(years, 100.0)       # cap used in the 2015 edition
    if years < 3:
        return None
    if years < 10:
        return "low"
    if years < 30:
        return "medium"
    return "high"


def dc_class(dc):
    if dc < 0.60:
        return "none"
    if dc < 0.90:
        return "low"
    if dc < 0.99:
        return "medium"
    return "high"


def meets(achieved, required):
    return "abcde".index(achieved) >= "abcde".index(required)


n_op = operations_per_year(220, 16, 600)
mttfd = mttfd_from_b10d(200_000, n_op)
cls = mttfd_class(mttfd)
dcl = dc_class(0.90)
achieved = PL_SIMPLIFIED[("3", dcl, cls)]
plr_a = RISK_GRAPH[("S2", "F2", "P1")]
plr_b = RISK_GRAPH[("S2", "F2", "P2")]

print(f"Required PL (S2,F2,P1): {plr_a}")
print(f"Required PL (S2,F2,P2): {plr_b}")
print(f"Operations per year: {n_op:.0f}")
print(f"MTTFd per channel: {mttfd:.2f} years ({cls})")
print(f"DCavg class: {dcl}")
print(f"Achieved PL (Category 3, simplified table): {achieved}")
print(f"Meets required PL {plr_a}: {meets(achieved, plr_a)}")
```

**Output** (expected, derived by hand calculation):

```text
Required PL (S2,F2,P1): d
Required PL (S2,F2,P2): e
Operations per year: 21120
MTTFd per channel: 94.70 years (high)
DCavg class: medium
Achieved PL (Category 3, simplified table): e
Meets required PL d: True
```

This covers one subsystem of the safety function only. A complete verification also needs the input and logic subsystems, the CCF score of at least 65, the combined PFH, the systematic measures, and the software requirements. The simplified table result is a screening value, and a PL e claim should be confirmed with the PFH-based calculation.

**Checkpoint 3**

1. A hazard has severe irreversible injury potential, operators are exposed several times per shift, and they can avoid it only under specific conditions. What is the PLr?
2. Why can a single-channel Category 1 structure not reach PL d?

*Answers:* (1) S2, F2, P1, so PLr d. (2) Even at the cap of 100 years MTTFd, a single channel's PFH is about $1.14\times10^{-6}$ per hour, which falls in the PL c band.

### ISO 26262 and ASIL

#### Scope

ISO 26262 covers safety-related electrical and electronic systems in road vehicles. It is **not** written for industrial robots or warehouse AMRs. Robotics teams meet it indirectly: automotive-derived components (processors, sensors, motor controllers) may be supplied with ASIL evidence, and some vehicle-like platforms are developed under it. Its concepts are worth knowing because they influence supplier datasheets and cross-domain reuse arguments.

#### Hazard analysis and risk assessment (HARA)

A hazard analysis and risk assessment classifies each hazardous event with three parameters:

| Parameter | Classes |
| --- | --- |
| Severity (S) | S0 no injuries, S1 light and moderate, S2 severe and life-threatening (survival probable), S3 life-threatening (survival uncertain) or fatal |
| Exposure (E) | E0 incredible, E1 very low probability, E2 low, E3 medium, E4 high probability |
| Controllability (C) | C0 controllable in general, C1 simply controllable, C2 normally controllable, C3 difficult to control or uncontrollable |

If S, E, or C is 0, the result is QM (quality management, no ASIL required). Otherwise the ASIL follows from the classification table. For S1 to S3, E1 to E4, and C1 to C3, the table is reproduced exactly by summing the class indices:

| $S+E+C$ | ASIL |
| --- | --- |
| 10 | D |
| 9 | C |
| 8 | B |
| 7 | A |
| 6 or less | QM |

The ASIL is assigned to the **safety goal** (the top-level safety requirement derived from the hazardous event) and is inherited by the technical safety requirements that implement it.

#### Hardware metrics

ISO 26262 Part 5 sets metrics for random hardware failures:

| ASIL | SPFM | LFM | PMHF target (per hour) |
| --- | --- | --- | --- |
| A | no target | no target | no target |
| B | 90% or above | 60% or above | below $10^{-7}$ |
| C | 97% or above | 80% or above | below $10^{-7}$ |
| D | 99% or above | 90% or above | below $10^{-8}$ |

- The **single-point fault metric (SPFM)** measures robustness against single-point and residual faults:

$$SPFM = 1 - \frac{\sum(\lambda_{SPF}+\lambda_{RF})}{\sum\lambda}$$

- The **latent fault metric (LFM)** measures robustness against latent faults, which are faults that remain undetected and can combine later with another fault:

$$LFM = 1 - \frac{\sum\lambda_{MPF,latent}}{\sum(\lambda-\lambda_{SPF}-\lambda_{RF})}$$

- The **probabilistic metric for random hardware failures (PMHF)** is the residual violation rate of a safety goal. It is compared against the target in the table above, or an alternative evaluation is used. Verify the exact metric definitions and values against the edition in force.

#### ASIL decomposition

A requirement can be split into redundant requirements implemented by sufficiently **independent** elements, each carrying a lower ASIL. The notation $X(Y)$ means the element carries ASIL $X$ and the original requirement was ASIL $Y$.

| Original ASIL | Allowed decompositions |
| --- | --- |
| D | C(D) + A(D), B(D) + B(D), D(D) + QM(D) |
| C | B(C) + A(C), C(C) + QM(C) |
| B | A(B) + A(B), B(B) + QM(B) |
| A | A(A) + QM(A) |

Decomposition is valid only when independence is demonstrated (freedom from interference and dependent failure analysis, covering shared causes), and the decomposed elements still carry the process rigor of their own level. It does not lower the integrity of the safety goal.

#### Software and process

Parts 4, 6, and 8 contain tables of methods rated "recommended" or "highly recommended" per ASIL. As the ASIL rises, stricter practices become highly recommended, for example more rigorous structural coverage (up to MC/DC at ASIL D) and greater independence in verification.

#### Safety element out of context (SEooC)

A **safety element out of context (SEooC)** is a component developed without knowing its final vehicle integration. The supplier states assumptions (assumed ASIL, assumed safety requirements, interface assumptions), and the integrator must confirm the assumptions hold. The idea applies equally when a robotics integrator buys a safety component developed against assumed conditions.

#### Worked example: ASIL determination and decomposition checks

```python
def asil(s, e, c):
    if 0 in (s, e, c):
        return "QM"
    return {10: "D", 9: "C", 8: "B", 7: "A"}.get(s + e + c, "QM")


DECOMPOSITIONS = {
    "D": {("C", "A"), ("B", "B"), ("D", "QM")},
    "C": {("B", "A"), ("C", "QM")},
    "B": {("A", "A"), ("B", "QM")},
    "A": {("A", "QM")},
}


def valid_decomposition(parent, x, y):
    pairs = DECOMPOSITIONS[parent]
    return (x, y) in pairs or (y, x) in pairs


for s, e, c in [(3, 4, 3), (3, 3, 2), (2, 4, 2), (1, 4, 2), (1, 2, 3)]:
    a = asil(s, e, c)
    print(f"S{s} E{e} C{c} -> {a if a == 'QM' else 'ASIL ' + a}")

print()
for parent, x, y in [("D", "C", "A"), ("D", "B", "A"), ("B", "A", "A"), ("C", "A", "A")]:
    print(f"{parent} = {x}({parent}) + {y}({parent}): {valid_decomposition(parent, x, y)}")
```

**Output** (expected, derived by hand calculation):

```text
S3 E4 C3 -> ASIL D
S3 E3 C2 -> ASIL B
S2 E4 C2 -> ASIL B
S1 E4 C2 -> ASIL A
S1 E2 C3 -> QM

D = C(D) + A(D): True
D = B(D) + A(D): False
B = A(B) + A(B): True
C = A(C) + A(C): False
```

**Checkpoint 4**

1. A hazardous event is classified S2, E3, C3. What is the ASIL?
2. Can an ASIL C requirement be decomposed into two ASIL A elements?

*Answers:* (1) The sum is 8, so ASIL B. (2) No. The allowed decompositions for C are B(C)+A(C) and C(C)+QM(C).

### Comparing and Mapping Across Schemes

| Question | SIL | PL | ASIL |
| --- | --- | --- | --- |
| What is rated? | Safety function | Safety function | Safety goal and its requirements |
| How is the level chosen? | Risk graph, LOPA, matrix, or IEC 62061 table | S, F, P risk graph | S, E, C classification |
| What shows the hardware is good enough? | PFD or PFH, plus HFT and SFF | PFH from Category, MTTFd, DC, CCF | PMHF, SPFM, LFM |
| How is software addressed? | Techniques per SIL in IEC 61508-3 | Software requirements in ISO 13849-1 | Method tables per ASIL in Part 6 |

- **PL and SIL** have a defined numeric correspondence through PFH (the PL table above), so a PL d claim and a SIL 2 claim for the same high demand function can be compared. Their architectural and systematic requirements are still different documents, so equal PFH does not make the two evidence packages interchangeable.
- **ASIL and SIL** have no formal equivalence. [Inference] Literature mappings differ depending on whether they compare numeric failure targets (the ASIL D target below $10^{-8}$ per hour lies in the SIL 4 PFH band) or process rigor (ASIL D is commonly aligned with SIL 3), so any mapping should be treated as indicative only.
- Other schemes exist and should not be conflated with these: DO-178C Design Assurance Levels (aviation software assurance, process based), IEC 62304 software safety classes (medical device software), and rail tolerable hazard rates under EN 50129.

### Integrity Levels in Robotics and Automation

#### Typical safety functions

| Safety function | Typical hardware | Common standards |
| --- | --- | --- |
| Emergency stop | Pushbutton, safety relay or PLC, contactors or drive STO | ISO 13850, ISO 13849-1 |
| Protective stop on personnel detection | Safety LiDAR or light curtain, safety controller, STO | ISO 13849-1, IEC 62061, ISO 3691-4 (driverless trucks) |
| Safe torque off (STO) | Dual-channel drive circuitry | IEC 61800-5-2 |
| Safely limited speed or position | Safe encoder, safety controller, drive | IEC 61800-5-2, ISO 10218 |
| Guard door interlock | Interlock switch, safety relay | ISO 14119, ISO 13849-1 |

#### Illustrative required PL from the risk graph

These parameter choices are teaching assumptions. A real assessment must justify each one for the actual machine and task.

| Scenario | Assumed S, F, P | PLr |
| --- | --- | --- |
| Guard on a small desktop device with light pinch hazard, rarely accessed | S1, F1, P1 | a |
| Interlocked door on a robot cell that is entered seldom | S2, F1, P1 | c |
| Protective stop for an AMR in a shared aisle | S2, F2, P1 | d |
| Uncontrolled axis drop over a work position with no escape | S2, F2, P2 | e |

#### Regulatory and standard context

- ISO 10218-1 (2011 edition) calls for safety-related control functions of industrial robots to meet PL d with Category 3 (or the equivalent SIL 2 with HFT 1 under IEC 62061), unless a risk assessment justifies otherwise. [Unverified] The 2025 revisions of ISO 10218-1 and -2 may change details, so check the current text.
- [Unverified] ISO 3691-4, for driverless industrial trucks, specifies required performance levels for safety-related functions, commonly PL d for personnel detection. Confirm the exact clauses in the standard.

#### Using certified components

Component datasheets typically state the PL, Category, SIL capability (SC), PFH, B10d values, the assumed mission time, and conditions of use (proof test interval, environmental limits). The integrator's job is to combine them correctly: sum PFH across the chain, respect the lowest architectural limit, and confirm the component's assumptions match the installation. A component rated for PL e does not make the whole function PL e.

#### Proof testing and operation

For low demand functions, undetected dangerous failures are discovered only at the proof test, so the interval $T_I$ directly sets $PFD_{avg}$. For high demand functions, the diagnostics' test rate and the assumed mission time play the same role. Document these as operating requirements so the claim does not silently expire.

#### Software and learned components

Safety software is built to the techniques and process of the target level. [Inference] Perception based on machine learning does not currently fit the failure-rate and technique-based evidence these standards expect, so a common architecture keeps it outside the integrity claim: a non-learned safety layer (for example, a safety-rated LiDAR with certified PL d, Category 3 or SIL 2 capability and a dual-channel safety controller) enforces the protective stop, and the learned component improves availability only. [Unverified] Documents addressing AI in safety-related systems exist, for example ISO/PAS 8800 for road vehicles and IEC TR 5469, but their status and applicability should be confirmed before use.

#### Design practices that follow from the standards

1. **Keep the safety function small.** A smaller, simpler function is cheaper to verify at a high integrity level.
2. **Separate safety from non-safety.** Show freedom from interference (shared memory, shared CPU time, shared supplies) between a high-integrity function and lower-integrity software.
3. **Address common cause explicitly.** Redundancy claims need CCF evidence, such as diversity, separation, and environmental protection.
4. **Prefer diagnostics over blind redundancy.** Raising DC or SFF often lifts the limit more cheaply than adding a channel.
5. **Trace the chain.** Link each safety function to its risk assessment, its target level, the architecture, the component data, and the verification evidence.
6. **Re-evaluate on change.** A new payload, speed, tool, or software release can change the risk parameters or invalidate a component's assumptions.

### Common Pitfalls

1. **Assigning a level to a product instead of a function.** The target belongs to the safety function.
2. **Reading a component's SIL or PL as the system's.** Component capability is an input, not the result.
3. **Ignoring architectural constraints.** A low PFH does not override HFT, SFF, Category, or DC requirements.
4. **Treating redundancy as independent.** Shared supplies, software, and environments invalidate the independence assumption without CCF evidence.
5. **Using the wrong mode.** Applying low demand $PFD_{avg}$ formulas to a function that is demanded continuously.
6. **Mixing units and bases.** Combining per-demand and per-hour figures without conversion.
7. **Unjustified fault exclusions.** Excluding faults to reach a higher category without meeting the conditions.
8. **Quantifying systematic faults with failure rates.** Software defects are handled by process rigor, not by a $\lambda$.
9. **Assuming levels are interchangeable.** SIL, PL, and ASIL differ in scope, determination, and evidence.
10. **Forgetting the lifecycle.** Proof tests, mission time, and change management are part of the claim.
11. **Parameter shopping in the risk graph.** Choosing S, F, and P to land on a convenient level undermines the whole chain.

### Review Checklist

- Risk assessment documented, with parameters (S, F, P or S, E, C or the SIL method) justified.
- Safety function defined with its sensor, logic, and actuator chain and its demand mode.
- Required level (SIL, PLr, or ASIL) recorded and traced to the hazard.
- Architecture documented, with category or HFT and diagnostic assumptions.
- Failure data sourced and stated (λ, B10d, MTTFd, DC), with mission time and proof test interval.
- Quantitative result computed, subsystem results combined, and the weakest limit applied.
- Common cause failures addressed, with evidence for independence.
- Systematic measures and software requirements for the target level satisfied.
- Component assumptions (SEooC or datasheet conditions) confirmed against the installation.
- Validation completed, results recorded, and the analysis under change control.

**Key Points**

- An integrity level is a target for a **safety function**, and it is met only when random hardware failures, architectural limits, and systematic integrity are all satisfied.
- SIL (IEC 61508, IEC 62061) grades 1 to 4 using $PFD_{avg}$ or PFH, HFT and SFF limits, and systematic capability.
- PL (ISO 13849-1) grades a to e using the S, F, P risk graph for the requirement and Category, MTTFd, $DC_{avg}$, and CCF for the achieved level.
- ASIL (ISO 26262) grades QM and A to D using S, E, C, with SPFM, LFM, and PMHF hardware metrics and the decomposition rules.
- PL and SIL correspond numerically through PFH. ASIL has no formal equivalence to either.
- Redundancy is only as strong as its independence argument, so common cause evidence is mandatory.
- Combine subsystems by summing PFH and applying the weakest architectural constraint.
- Learned perception components are normally kept outside the integrity claim, with a non-learned safety layer providing the protective function.

**Conclusion**

Integrity levels turn a risk assessment into engineering targets with matching evidence requirements. Whether the grade is called SIL, PL, or ASIL, the logic is the same: assess the risk, set the required level for a specific safety function, design an architecture, and demonstrate the target with hardware numbers, architectural strength, and process rigor. In robotics, the practical skill is combining certified components into a function whose claim survives scrutiny. That means summing PFH, applying the weakest architectural limit, justifying independence, and keeping the claim valid through proof tests, mission time, and design changes.

**Related Topics**

- Hazard Analysis and Risk Assessment (HARA) and ISO 12100 machinery risk assessment
- Fault Tree Analysis and Failure Modes, Effects, and Diagnostic Analysis (FMEDA)
- Common cause failure modeling (beta-factor, alpha-factor)
- Diagnostic coverage, safe failure fraction, and proof test strategy
- Safety functions in drives: STO, SS1, SLS (IEC 61800-5-2)
- ISO 10218, ISO/TS 15066, and ISO 3691-4 for robots, collaborative operation, and driverless trucks
- Safety software development (IEC 61508-3, ISO 26262-6) and coding standards
- Safety element out of context (SEooC) and component qualification
- Safety of the Intended Functionality (SOTIF) and AI in safety-related systems
- Safety case construction and assurance arguments