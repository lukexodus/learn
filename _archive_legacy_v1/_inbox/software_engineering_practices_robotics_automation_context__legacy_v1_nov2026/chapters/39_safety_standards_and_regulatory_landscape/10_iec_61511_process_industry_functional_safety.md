## IEC 61511 Process Industry Functional Safety

IEC 61511 is the sector standard for functional safety in the process industry (chemicals, oil and gas, refining, power, and similar sectors). It sets requirements for specifying, designing, installing, operating, maintaining and decommissioning a **Safety Instrumented System (SIS)**. An SIS is an engineered set of sensors, logic solvers and final elements that takes a process to a safe state when a hazardous condition is detected. The standard applies the functional safety principles of IEC 61508 in the vocabulary and practice of the process industry sector. IEC 61508 is the generic functional safety standard for electrical, electronic and programmable electronic safety-related systems, aimed largely at device and system manufacturers. IEC 61511 is aimed at the people who specify, integrate and operate an SIS in a plant. [Wikipedia](https://en.wikipedia.org/wiki/IEC_61511)

For software and automation engineers, IEC 61511 defines the lifecycle, the verification evidence and the application-programming discipline that apply whenever control or safety logic protects against a process hazard.

**Key Points**

- IEC 61511 is a lifecycle standard, not just a SIL calculation method. Management, competence, verification and change control carry as much weight as hardware metrics.
- A **Safety Integrity Level (SIL)** is assigned to a **Safety Instrumented Function (SIF)**, not to a single device.
- The standard addresses SIL 1 to SIL 3 and does not provide requirements for SIL 4 applications [Inference: designers usually add other risk-reduction measures instead].
- Independence between the SIS and the Basic Process Control System (BPCS), and among protection layers, is a central design principle.
- Application software for the logic solver is in scope and must follow a documented, verified development process.

### Standard Status and Document Family

| Document | Role |
| --- | --- |
| IEC TR 61511-0:2018 | Technical report giving an overview of the series |
| IEC 61511-1:2016 + AMD1:2017 | Normative framework, definitions, system, hardware and application programming requirements |
| IEC 61511-2:2016 | Guidelines for applying Part 1 |
| IEC 61511-3:2016 | Guidance for determining the required SIL |
| IEC TR 61511-4:2020 | Explanation and rationale for the changes between Edition 1 and Edition 2 of Part 1 |

- The Part 0 technical report is an overview of the other three parts of the series. [iec](https://webstore.iec.ch/publication/60766)
- Part 3 applies when functional safety is achieved using one or more SIFs to protect people, the public or the environment, and it may also be used for non-safety purposes such as asset protection. [iteh](https://standards.iteh.ai/catalog/standards/clc/a3204220-6b74-487d-a499-7ffa7392cbb8/en-61511-3-2004)
- The IEC catalogue sells the series as a combined pack (IEC 61511:2026 SER) containing Part 0, Part 1 with Amendment 1, Part 2, Part 3 and Part 4. The "2026" label in the catalogue identifies the bundle, so confirm the dated edition of each part you cite. [iec](https://webstore.iec.ch/en/publication/5527)
- The first edition appeared in 2003 and Edition 2 of the main parts in 2016. The parent standard IEC 61508 has a third edition of its software part still in development. [Speculation] Later alignment of IEC 61511 with a revised IEC 61508 is possible but unconfirmed. [genorma](https://genorma.com/en/standards/iec-61508-3-ed3/amp)
- Standard status can change. Verify the current edition list with the IEC or national standards body before basing a project on it.

### Scope and Applicability

**In scope**

- SIS used in process-industry facilities to reduce risk to people, the environment and (optionally) assets.
- All lifecycle phases, from hazard and risk assessment to decommissioning.
- SIS components: sensors, logic solvers (programmable or hardwired), final elements and their communication paths.

**Out of scope or handled elsewhere**

- Machinery safety functions on robots and production machines, which follow ISO 12100, ISO 13849-1, IEC 62061 and product standards such as ISO 10218.
- Device-level development of a safety transmitter or safety PLC, which is IEC 61508 territory.
- SIL 4 applications.

| Aspect | IEC 61511 | IEC 61508 | ISO 13849-1 / IEC 62061 |
| --- | --- | --- | --- |
| Domain | Process industry | Generic, all sectors | Machinery |
| Typical audience | End users, SIS integrators | Device and system suppliers | Machine builders |
| Reliability metric | SIL (PFDavg or PFH) | SIL (PFDavg or PFH) | PL a–e (13849-1), SIL (62061) |
| Typical hazard source | Loss of containment, runaway reactions, overpressure | Any | Crushing, cutting, entanglement |
| Risk method | HAZOP, LOPA, risk graph | Generic | ISO 12100 risk estimation |

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **SIS** | Safety Instrumented System: the instrumentation that implements one or more SIFs |
| **SIF** | Safety Instrumented Function: a safety function with a specified SIL that achieves or maintains a safe state against a specific hazard |
| **BPCS** | Basic Process Control System: normal control, not a SIS even though it may offer protective actions |
| **SIL** | Discrete level (1–3 in practice for this standard) of risk reduction a SIF must achieve |
| **Low demand mode** | The SIF is called on rarely (frequency of demands no greater than about once per year); measured by PFDavg |
| **High demand / continuous mode** | The SIF is called more often or operates continuously; measured by PFH |
| **PFDavg** | Average Probability of Failure on Demand over the proof-test interval |
| **PFH** | Average frequency of dangerous failure per hour |
| **RRF** | Risk Reduction Factor, $1/PFD_{avg}$ |
| **HFT** | Hardware Fault Tolerance: the number of faults a subsystem can tolerate while still performing its function |
| **SFF** | Safe Failure Fraction: the proportion of failures that are safe or detected dangerous |
| **λ<sub>DU</sub>** | Rate of dangerous undetected failures |
| **Proof test** | Periodic test that reveals dangerous undetected failures |
| **FSA** | Functional Safety Assessment: an independent review of the safety evidence |
| **SRS** | Safety Requirements Specification |
| **PST** | Process Safety Time: the time from a fault until a hazardous event occurs if no protective action is taken |

### SIL Target Bands

| SIL | Low demand: PFDavg | RRF | High demand/continuous: PFH (per hour) |
| --- | --- | --- | --- |
| 1 | $\geq 10^{-2}$ to $< 10^{-1}$ | 10–100 | $\geq 10^{-6}$ to $< 10^{-5}$ |
| 2 | $\geq 10^{-3}$ to $< 10^{-2}$ | 100–1,000 | $\geq 10^{-7}$ to $< 10^{-6}$ |
| 3 | $\geq 10^{-4}$ to $< 10^{-3}$ | 1,000–10,000 | $\geq 10^{-8}$ to $< 10^{-7}$ |
| 4 | $\geq 10^{-5}$ to $< 10^{-4}$ | 10,000–100,000 | $\geq 10^{-9}$ to $< 10^{-8}$ (not addressed by IEC 61511) |

Achieving a SIL requires more than meeting the numeric target. Architectural constraints (hardware fault tolerance), systematic capability (quality of the development and procedures) and lifecycle management must all be satisfied.

### Safety Lifecycle

```mermaid
flowchart TD
    A["1. Hazard and risk assessment<br/>HAZOP, LOPA, risk graph"] --> B["2. Allocation of safety functions<br/>to protection layers"]
    B --> C["3. Safety Requirements Specification"]
    C --> D["4. SIS design and engineering<br/>hardware, application software"]
    D --> E["5. Installation, commissioning,<br/>validation"]
    E --> F["6. Operation and maintenance<br/>proof testing, bypass control"]
    F --> G["7. Modification<br/>management of change"]
    G --> D
    F --> H["8. Decommissioning"]
    subgraph SUP["Supporting activities across all phases"]
        M["Management of functional safety<br/>and competence"]
        V["Verification"]
        FSA["Functional safety assessment<br/>and audit"]
        DOC["Documentation and<br/>configuration management"]
    end
```

| Phase | Typical outputs |
| --- | --- |
| Hazard and risk assessment | Hazard register, scenarios, initiating events, consequences, tolerable-risk criteria |
| Allocation to protection layers | List of SIFs with target SILs, other independent protection layers (IPLs) identified |
| SRS | Complete functional and integrity requirements per SIF |
| Design and engineering | Architecture, device selection, SIL verification calculations, application software design |
| Installation, commissioning, validation | FAT/SAT records, loop checks, response-time measurements, validation report |
| Operation and maintenance | Proof-test procedures, test records, demand and failure logs, bypass records |
| Modification | Impact analysis, updated risk assessment, retest plan, approval record |
| Decommissioning | Authorization, removal plan, update of safety documentation |

### Management of Functional Safety

- **Safety plan.** A documented plan defines activities, responsibilities, verification, assessment and the scope of competence for the project.
- **Competence.** People specifying, designing, programming, verifying, testing and maintaining the SIS need documented competence appropriate to their role.
- **Verification.** Each phase output is checked against the inputs of that phase (for example, design against the SRS).
- **Functional safety assessment.** Industry practice schedules assessments at stages such as after the SRS, after design, after installation and validation, and during operation. [Inference: the stage structure is common practice and is not rigid in the standard.] The assessment team should include a senior competent person not involved in the design.
- **Configuration management.** All safety documentation, hardware configurations and software are version-controlled and traceable.

### Hazard and Risk Assessment

#### Methods

| Method | Use |
| --- | --- |
| HAZOP (Hazard and Operability Study) | Systematic deviation analysis to find hazard scenarios |
| LOPA (Layer of Protection Analysis) | Semi-quantitative method to estimate scenario frequency and required risk reduction |
| Risk graph or calibrated matrix | Qualitative or semi-quantitative SIL selection |
| Fault tree analysis | Detailed quantification of complex scenarios |

#### Layers of Protection

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 545" width="640" height="545" role="img">
<title>Protection Layers Around a Hazardous Process (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Protection Layers Around a Hazardous Process (svg_diagram)</text>
<circle cx="320" cy="270" r="230" fill="#9b9b9b" fill-opacity="0.10" stroke="#888888" stroke-width="2" />
<circle cx="320" cy="270" r="200" fill="#bb6bd9" fill-opacity="0.12" stroke="#8e44ad" stroke-width="2" />
<circle cx="320" cy="270" r="170" fill="#56ccf2" fill-opacity="0.16" stroke="#2d9cdb" stroke-width="2" />
<circle cx="320" cy="270" r="140" fill="#eb5757" fill-opacity="0.20" stroke="#c0392b" stroke-width="2" />
<circle cx="320" cy="270" r="110" fill="#f2994a" fill-opacity="0.22" stroke="#d9772b" stroke-width="2" />
<circle cx="320" cy="270" r="80" fill="#6fcf97" fill-opacity="0.25" stroke="#27ae60" stroke-width="2" />
<circle cx="320" cy="270" r="50" fill="#4f6bed" fill-opacity="0.30" stroke="#2b3f9e" stroke-width="2" />
<text x="320" y="59" text-anchor="middle" font-size="11" fill="currentColor">Community response</text>
<text x="320" y="89" text-anchor="middle" font-size="11" fill="currentColor">Plant emergency response</text>
<text x="320" y="119" text-anchor="middle" font-size="11" fill="currentColor">Physical protection</text>
<text x="320" y="149" text-anchor="middle" font-size="11" font-weight="bold" fill="currentColor">SIS</text>
<text x="320" y="179" text-anchor="middle" font-size="11" fill="currentColor">Alarms, operator</text>
<text x="320" y="209" text-anchor="middle" font-size="11" fill="currentColor">BPCS</text>
<text x="320" y="274" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Process</text>
<text x="320" y="522" text-anchor="middle" font-size="12" fill="currentColor">Layers reduce event frequency or consequence in sequence</text>
<text x="320" y="538" text-anchor="middle" font-size="12" fill="currentColor">Independence between layers is required for risk-reduction credit</text>
</svg>

Layer descriptions: BPCS covers normal control. Alarms and operator intervention rely on a person responding in time. The SIS is the automatic safety layer. Physical protection includes relief valves, rupture discs and dikes. Plant and community emergency response mitigate consequences after a release.

#### LOPA Calculation

A scenario's mitigated frequency is:

$$f_{mitigated} = f_{IE} \times \prod_{i} PFD_{IPL,i} \times PFD_{SIF}$$

where $f_{IE}$ is the initiating event frequency per year and each $PFD_{IPL,i}$ is the failure probability of an independent protection layer. Rearranging for the required SIF integrity:

$$PFD_{SIF,required} \leq \frac{f_{tolerable}}{f_{IE} \times \prod_i PFD_{IPL,i}}$$

**Example**

A reactor overpressure scenario:

- Initiating event: cooling-water pump failure, $f_{IE} = 0.1$ per year.
- IPL 1: independent high-pressure alarm with operator response, $PFD = 0.1$.
- IPL 2: pressure relief valve, $PFD = 0.01$.
- Tolerable frequency: $f_{tolerable} = 10^{-6}$ per year.

The frequency with those two layers is $0.1 \times 0.1 \times 0.01 = 10^{-4}$ per year. The required SIF integrity is $10^{-6} / 10^{-4} = 10^{-2}$. The SIF must therefore achieve a $PFD_{avg}$ below $10^{-2}$, and the design target is in the SIL 2 band.

An IPL must be independent of the initiating event and of other IPLs, dependable, auditable, and specific to the scenario. If the BPCS caused the initiating event, the same BPCS cannot also claim credit as an independent layer for that scenario.

### Safety Requirements Specification

The SRS is the contract between risk assessment and design. It must be complete, unambiguous and testable. Typical content per SIF:

- Description of the hazardous event and the safe state to achieve.
- Initiating conditions and trip setpoints, with units and tolerances.
- Required SIL and mode of operation (low demand or high demand).
- Process safety time and required SIF response time.
- Demand rate assumptions, proof-test interval, spurious trip limits.
- Sensor voting and failure-handling requirements (such as behavior on a detected sensor fault).
- Reset and restart requirements, manual shutdown and bypass requirements.
- Environmental conditions, utilities and failure of energy sources.
- Interfaces to the BPCS, alarms and operators.

**Example**

```yaml
sif_id: SIF-101
title: "Reactor high-pressure trip"
hazard: "Overpressure leading to vessel rupture"
safe_state: "Feed valve XV-101 closed; heater H-101 de-energized"
mode: low_demand
target_sil: 2
target_pfd_avg: "< 1.0e-2"
demand_rate_per_year: 0.1
trip:
  measurement: PT-101A/B/C        # 2oo3 transmitters
  setpoint_bar: 30.0
  action_on_sensor_fault: "degrade to 1oo2; alarm; trip if fewer than 2 valid"
response_time:
  process_safety_time_s: 20
  max_sif_response_time_s: 10
final_elements:
  - tag: XV-101
    fail_position: closed          # spring-return, de-energize to trip
  - tag: H-101-contactor
    fail_position: open
proof_test:
  interval_months: 12
  method: "Full loop test including valve stroke test and trip-time measurement"
  assumed_coverage_percent: 90
bypass:
  allowed: true
  requires: "Authorization, compensating measures, time limit, alarm"
reset: "Manual reset after cause cleared; no auto restart"
```

### SIS Design and Engineering

#### Independence and Separation

- The SIS should be independent of the BPCS to prevent a common failure from disabling both control and protection.
- Sharing of devices between BPCS and SIS needs a documented analysis of the effect on safety. The more demanding the SIL, the harder sharing is to justify [Inference].
- Access to the SIS for engineering and changes needs separate authorization and protection against inadvertent or malicious modification.

```mermaid
flowchart LR
    subgraph PROC["Process"]
        S1["Transmitter A"]
        S2["Transmitter B"]
        S3["Transmitter C"]
        FE1["Shutdown valve"]
        FE2["Heater contactor"]
    end
    subgraph SISG["SIS - independent"]
        LS["Logic solver<br/>2oo3 voting, diagnostics"]
        EWS["Engineering workstation<br/>access-controlled"]
    end
    subgraph BP["BPCS"]
        BC["Controller"]
        HMI["Operator HMI"]
    end
    S1 --> LS
    S2 --> LS
    S3 --> LS
    LS --> FE1
    LS --> FE2
    EWS -. "controlled change" .-> LS
    LS -- "status only - read-only link" --> BC
    BC --> HMI
    S1 -. "shared sensor if justified" .-> BC
```

#### Architectures and PFD Calculation

Voting architectures trade safety against availability. Notation $MooN$ means $M$ out of $N$ channels must act to trip. Simplified average PFD formulas, ignoring detected-failure and repair contributions, for a proof-test interval $TI$, dangerous undetected failure rate $\lambda_{DU}$ and common-cause fraction $\beta$ are:

$$PFD_{1oo1} \approx \frac{\lambda_{DU} \cdot TI}{2}$$



$$PFD_{1oo2} \approx \frac{\left((1-\beta)\,\lambda_{DU}\, TI\right)^2}{3} + \frac{\beta\, \lambda_{DU}\, TI}{2}$$



$$PFD_{2oo3} \approx \left((1-\beta)\,\lambda_{DU}\, TI\right)^2 + \frac{\beta\, \lambda_{DU}\, TI}{2}$$



$$PFD_{2oo2} \approx \lambda_{DU} \cdot TI$$

With imperfect proof testing, where the proof-test coverage is $PTC$ and $LT$ is the lifetime (or overhaul interval after which the device is restored to as-new), a 1oo1 estimate becomes:

$$PFD_{avg} \approx \frac{PTC \cdot \lambda_{DU} \cdot TI}{2} + \frac{(1-PTC) \cdot \lambda_{DU} \cdot LT}{2}$$

The SIF PFD is the sum of the sensor, logic solver and final element subsystem contributions:

$$PFD_{SIF} \approx PFD_{sensors} + PFD_{logic} + PFD_{final}$$

These are simplified models for design estimates. Formal verification should use the full equations in IEC 61508-6 or a validated calculation tool, with failure data from certificates or credible field data.

**Example**

Reference implementation of the simplified calculation (illustrative, not a validated safety tool):

```python
from dataclasses import dataclass
from typing import Optional

HOURS_PER_YEAR = 8760.0


def pfd_avg(arch: str, lam_du: float, ti_h: float, beta: float = 0.0) -> float:
    """Simplified PFDavg; lam_du in 1/h, ti_h in hours."""
    x = lam_du * ti_h
    if arch == "1oo1":
        return x / 2.0
    if arch == "1oo2":
        return ((1.0 - beta) * x) ** 2 / 3.0 + beta * x / 2.0
    if arch == "2oo2":
        return x
    if arch == "2oo3":
        return ((1.0 - beta) * x) ** 2 + beta * x / 2.0
    raise ValueError(f"unsupported architecture: {arch}")


def sil_from_pfd(pfd: float) -> int:
    """Low-demand SIL band from PFDavg (0 = no SIL claimed)."""
    if pfd >= 1e-1:
        return 0
    if pfd >= 1e-2:
        return 1
    if pfd >= 1e-3:
        return 2
    if pfd >= 1e-4:
        return 3
    return 4  # IEC 61511 does not address SIL 4


@dataclass
class Subsystem:
    name: str
    arch: str = "1oo1"
    lam_du: float = 0.0
    ti_h: float = HOURS_PER_YEAR
    beta: float = 0.0
    pfd_override: Optional[float] = None  # e.g. value from a certificate

    def pfd(self) -> float:
        if self.pfd_override is not None:
            return self.pfd_override
        return pfd_avg(self.arch, self.lam_du, self.ti_h, self.beta)


def report(title: str, subsystems: list) -> None:
    print(title)
    total = 0.0
    for s in subsystems:
        p = s.pfd()
        total += p
        print(f"  {s.name:<14} PFDavg = {p:.3e}")
    print(f"  {'SIF total':<14} PFDavg = {total:.3e}  RRF = {1.0 / total:.0f}"
          f"  -> SIL {sil_from_pfd(total)} (PFD only)")


if __name__ == "__main__":
    sensors = Subsystem("sensor_1oo2", "1oo2", lam_du=2.0e-7, beta=0.05)
    logic = Subsystem("logic_solver", pfd_override=1.0e-5)

    report("Scenario A: final element 1oo1", [
        sensors, logic,
        Subsystem("final_1oo1", "1oo1", lam_du=5.0e-7),
    ])
    report("Scenario B: final element 1oo2 (beta = 0.10)", [
        sensors, logic,
        Subsystem("final_1oo2", "1oo2", lam_du=5.0e-7, beta=0.10),
    ])
```

**Output**

```text
Scenario A: final element 1oo1
  sensor_1oo2    PFDavg = 4.472e-05
  logic_solver   PFDavg = 1.000e-05
  final_1oo1     PFDavg = 2.190e-03
  SIF total      PFDavg = 2.245e-03  RRF = 445  -> SIL 2 (PFD only)
Scenario B: final element 1oo2 (beta = 0.10)
  sensor_1oo2    PFDavg = 4.472e-05
  logic_solver   PFDavg = 1.000e-05
  final_1oo2     PFDavg = 2.242e-04
  SIF total      PFDavg = 2.789e-04  RRF = 3585  -> SIL 3 (PFD only)
```

**Key Points**

- The final element (valve) dominates the PFD in Scenario A, which is typical because valves usually have higher dangerous undetected failure rates than transmitters.
- Adding a redundant valve improves PFD but adds cost, process complexity and a common-cause term. Partial stroke testing or better diagnostics can sometimes achieve a similar effect.
- Meeting a PFD band alone does not justify claiming the SIL. Architectural constraints, systematic capability and procedures must also be satisfied.
- Output values depend entirely on the assumed failure rates, test interval and β factor. Use certified or well-justified data.

#### Hardware Fault Tolerance and Device Selection

- Each subsystem must meet minimum hardware fault tolerance requirements for the target SIL. A common baseline quoted for sensors and final elements is HFT 0 for SIL 1, HFT 1 for SIL 2 and HFT 2 for SIL 3. The standard allows a reduction of one level when specific conditions are met, such as prior-use evidence, protection of adjustable parameters and a safe state on detected fault. [Unverified: confirm exact table values and conditions in the licensed text.]
- Devices can be justified by two main routes: **IEC 61508 certification or compliance** (the supplier's evidence and safety manual), or **prior use** evidence gathered by the user for the specific application and operating conditions.
- The safety manual of a device defines its installation limits, failure rates, diagnostics and proof-test requirements. These are binding inputs to the design.

#### Fail-Safe Design Principles

- **De-energize to trip** is preferred, so loss of power or signal drives the process to its safe state. Where energize-to-trip is necessary, the design needs supervised circuits and defined behavior on loss of energy.
- Final elements should fail to a defined safe position (spring-return valves are typical).
- Detected sensor faults (out-of-range signals, discrepancy between redundant channels) should drive defined, documented behavior rather than silent ignoring.
- Use diagnostics to convert dangerous undetected failures into detected ones that trigger an alarm or a safe state.

#### Response Time and Process Safety Time

The total SIF response time is the sum of sensor, logic and final element times:

$$T_{SIF} = T_{sensor} + T_{logic} + T_{final element}$$

It must be shorter than the process safety time with margin. A common industry rule of thumb is to keep $T_{SIF}$ below half of the PST. This is practice rather than a requirement of the standard.

#### Bypasses, Overrides and Spurious Trips

- Bypasses and overrides need an authorization procedure, compensating measures, alarm or indication, and time limits.
- Track the **spurious trip rate** alongside PFD. High spurious trip rates cause production loss and tempt operators to bypass the SIS, which erodes safety.

### Application Software

Application programs for the SIS logic solver have to follow a software lifecycle with defined verification:

1. **Software safety requirements** derived from the SRS.
2. **Design** with modular structure, clear interfaces and defined behavior on faults.
3. **Implementation** using the programming language subset and function libraries approved in the logic solver's safety manual. Fixed-program or limited-variability languages (such as ladder logic or function block diagrams under IEC 61131-3 in vendor-approved forms) are typical choices.
4. **Verification** by review, static analysis where available, and testing against the specification.
5. **Integration and factory acceptance testing (FAT)** with simulated inputs and outputs.
6. **Validation** after installation (site acceptance testing, SAT) against the SRS.
7. **Configuration management and change control**, including controlled online changes.

Practical rules:

- Keep safety logic small, simple and separate from non-safety logic.
- Use only function blocks certified for the platform or fully verified by the user.
- Define input validity checks (such as 4–20 mA live-zero ranges) and fault reactions explicitly.
- Avoid features that complicate verification, such as dynamic memory, recursion, unrestricted forcing or reflection, unless the platform's safety manual allows them.
- Treat each software version as a configuration item with traceability to requirements and tests.

**Example**

The reference model below illustrates 2oo3 voting with live-zero validation and degraded voting. It is for simulation and test-bench use. A production implementation must use the approved language and libraries of the certified logic solver, and the behavior of real platforms depends on scan time, input filtering and vendor-specific fault handling.

```python
def vote_2oo3(mA, setpoint_bar=30.0, lo=3.8, hi=20.5, span_bar=40.0):
    """2oo3 voting with live-zero validation and degraded voting.

    Returns (trip, mode, n_valid). 4-20 mA maps to 0..span_bar.
    Channels outside [lo, hi] mA are treated as invalid (fault).
    """
    bar = [(m - 4.0) / 16.0 * span_bar for m in mA]
    valid = [lo <= m <= hi for m in mA]
    n_valid = sum(valid)
    trips = sum(1 for p, v in zip(bar, valid) if v and p >= setpoint_bar)

    if n_valid == 3:
        return trips >= 2, "2oo3", n_valid       # normal voting
    if n_valid == 2:
        return trips >= 1, "1oo2", n_valid       # degraded: any valid trip
    return True, "FAILSAFE", n_valid             # too few valid channels


if __name__ == "__main__":
    cases = [
        [12.0, 12.2, 12.1],   # normal, below setpoint
        [18.0, 18.2, 12.0],   # two channels above setpoint
        [18.0, 12.0, 12.0],   # single channel above setpoint
        [3.2, 18.0, 12.0],    # one channel faulted (below live zero)
        [3.2, 21.5, 12.0],    # two channels faulted
    ]
    for r in cases:
        trip, mode, valid = vote_2oo3(r)
        print(f"{str(r):<20} -> trip={trip!s:<5} mode={mode:<8} valid={valid}")
```

**Output**

```text
[12.0, 12.2, 12.1]   -> trip=False mode=2oo3     valid=3
[18.0, 18.2, 12.0]   -> trip=True  mode=2oo3     valid=3
[18.0, 12.0, 12.0]   -> trip=False mode=2oo3     valid=3
[3.2, 18.0, 12.0]    -> trip=True  mode=1oo2     valid=2
[3.2, 21.5, 12.0]    -> trip=True  mode=FAILSAFE valid=1
```

Test design notes:

- Each row of the voting truth table, including degraded and fail-safe modes, should be a documented test case traced to a requirement.
- Test boundary values at the live-zero limits and at the setpoint, including hysteresis if the platform applies it.
- Add a time-limit on degraded operation in the real design so the plant does not run indefinitely with a faulty channel [Inference: common practice, set by the plant's risk assessment].

### Installation, Commissioning and Validation

- **Factory acceptance test (FAT)** exercises logic, communications and diagnostics before shipment.
- **Installation checks** confirm correct devices, wiring, tags, calibration, power and environment per the design.
- **Site acceptance test (SAT) and validation** confirm that each SIF performs per the SRS, including the safe state, response time, reset behavior and failure reactions.
- **Loop checks** verify the entire path from sensor to final element.
- Record the measured response time and compare it to the process safety time requirement.
- Resolve and document deviations before the process starts up with hazardous material.

### Operation and Maintenance

#### Proof Testing

Proof tests detect dangerous undetected failures, so their interval and coverage directly determine the PFD actually achieved.

- Write test procedures that cover the whole SIF, including sensors, logic, final elements, trip action and, where required, response time.
- Record the **proof-test coverage** the procedure achieves. Tests that do not exercise the valve fully, or cannot detect certain failure modes, leave residual undetected failures.
- **Partial stroke testing** of valves can improve diagnostic coverage between full tests but does not fully replace full-stroke tests.
- Compare as-found results to the assumed failure rates in the SIL verification. A pattern of failures can invalidate the design assumptions.

#### Operational Controls

- **Bypass management** with authorization, compensating measures and tracking.
- **Alarm and diagnostic response** procedures so detected SIS faults are repaired within the repair time assumed in the design.
- **Demand and failure records** to compare real demand rates and failure data with design assumptions.
- **Periodic audits and assessments** to confirm the lifecycle procedures are still followed.

#### Management of Change

Any modification to hardware, software, setpoints, process conditions or operating procedures requires:

1. An impact analysis on the hazard and risk assessment and on SIL verification.
2. Review and approval by competent people.
3. Updated documentation and, where needed, an updated SRS.
4. Re-verification and testing proportionate to the change.
5. Confirmation that the as-built system matches the documentation.

### Cybersecurity

The SIS and its engineering tools can be compromised through networks, removable media and remote access. Edition 2 of Part 1 requires a security risk assessment for the SIS [Unverified: confirm clause references in the licensed text]. Practical measures:

- Network segmentation between the SIS, BPCS and business networks, with controlled and monitored conduits.
- Restricted engineering workstation access, key switches or hardware write-protection on the logic solver.
- Patch and update processes that include safety impact review.
- Alignment with the IEC 62443 series for industrial automation security. IEC TR 63069 addresses the interaction of safety and security [Unverified: confirm the current scope and status of this document].

### Relationship to Robotics and Automation

IEC 61511 applies to process safety, so it matters wherever robots and automated systems operate inside or alongside process plants.

| Scenario | Which safety framework governs |
| --- | --- |
| Robot cell packing drums at the end of a chemical line | Machine safety (ISO 10218, ISO 13849-1 or IEC 62061) for the robot cell; IEC 61511 for any process-hazard interlocks on the upstream process |
| Mobile inspection robot in a hazardous-area plant | Machine and product safety for the robot; hazardous-area (explosive atmosphere) equipment protection; plant procedures. IEC 61511 applies if the robot is part of a SIF (for example, a gas-detection function) [Inference] |
| Robotic valve operator or remote actuation | If the action is a SIF, IEC 61511 requirements apply to the function including the robot's contribution |
| Plant emergency shutdown that must stop a robot | Interface requirement: the process-level safety function and the machine-level stop must be coordinated and tested together |

Mapping between metrics is approximate. ISO 13849-1 relates PL b and c broadly to SIL 1, PL d to SIL 2 and PL e to SIL 3. Treat this as a rough guide and not a substitute for each standard's own requirements.

For software engineers, the practical lessons transfer directly:

- Separate safety-related code from non-safety code and keep it small.
- Specify, trace and test every safety requirement.
- Use controlled, reviewed changes with impact analysis.
- Define explicit fault reactions and fail-safe behavior for invalid inputs.
- Design proof tests and diagnostics as part of the product, not after it.

### Documentation and Audit Evidence

An auditor or assessor typically looks for:

- Safety plan and competence records.
- Hazard and risk assessment, LOPA worksheets and assumptions.
- SRS for each SIF, with approval records.
- Design documents, SIL verification calculations and device safety manuals or prior-use justification.
- Software specifications, code reviews, test records, version history.
- FAT, SAT and validation reports.
- Proof-test procedures and results, bypass and demand logs.
- Management of change records and FSA reports.

### Common Pitfalls

- **Treating SIL as a device property.** A "SIL 3 transmitter" is SIL-capable only within a properly designed SIF.
- **Ignoring systematic failures.** Poor requirements, software defects and procedural errors are not captured by a PFD calculation.
- **Optimistic proof-test assumptions.** Claiming full coverage and long intervals without a test procedure that can achieve it.
- **Non-independent layers.** Taking credit for several IPLs that share a common sensor, power supply or operator action.
- **Weak SRS.** Vague trip conditions or missing response-time and reset requirements lead to untestable systems.
- **Unmanaged bypasses.** Bypassed functions that stay bypassed after the work ends.
- **Uncontrolled software changes.** Online edits without impact analysis and retest.
- **Ignoring security.** Remote-access paths to the logic solver left unprotected.
- **Calculating once and forgetting.** The PFD changes when failure data, test intervals or process conditions change.

### Compliance Checklist

1. A functional safety management plan exists, with competent people assigned.
2. Hazards are identified and risk is assessed with documented criteria.
3. Protection layers are allocated, and each IPL claim is justified for independence.
4. An SRS exists for each SIF.
5. Architecture, hardware fault tolerance, device selection and SIL verification are documented.
6. Application software follows a verified lifecycle in an approved language subset.
7. Installation, commissioning and validation records show each SIF performs per the SRS.
8. Proof-test procedures, intervals and coverage are defined and executed.
9. Bypass, alarm and demand management processes operate in practice.
10. Management of change applies to hardware, software and process changes.
11. Security risk assessment and controls are in place.
12. Functional safety assessments and audits are scheduled and completed.

**Conclusion**

IEC 61511 gives process-industry organizations a structured way to show that automated protection against hazardous events is specified, designed, built, operated and changed with adequate rigor. Its value lies in the whole lifecycle: a good SIL calculation cannot compensate for a vague requirement, an untested software change or an unmanaged bypass. Engineers who build or integrate automation and robotic systems into process plants should treat the SRS, verification evidence, proof testing and change control as first-class engineering deliverables. Confirm the current edition status and the requirements of the licensed standard before applying this material to a project.

**Related Topics**

- IEC 61508 functional safety of E/E/PE systems (device and system level)
- Layer of Protection Analysis (LOPA) and HAZOP techniques
- Proof testing strategies, partial stroke testing and diagnostic coverage
- Safety PLC and logic solver selection, safety manuals and certification
- IEC 61131-3 limited-variability programming for safety logic
- IEC 62443 industrial cybersecurity and safety-security co-engineering
- ISO 13849-1 and IEC 62061 machinery functional safety
- ISO 10218 industrial robot safety and robot cell integration
- Hazardous-area equipment protection (ATEX/IECEx) for robots in process plants
- SIL verification tools, failure-rate data sources and common-cause modeling