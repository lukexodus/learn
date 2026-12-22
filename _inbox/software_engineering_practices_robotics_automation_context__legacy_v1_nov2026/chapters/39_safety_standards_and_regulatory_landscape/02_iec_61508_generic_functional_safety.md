## IEC 61508 Generic Functional Safety


### Overview

IEC 61508, titled *Functional safety of electrical/electronic/programmable electronic safety-related systems*, is the foundational international standard for functional safety. It is "generic" because it is not tied to one industry. It defines a lifecycle, quantitative integrity targets, and technique requirements that sector standards then specialise. Examples are IEC 61511 (process industry), IEC 62061 and ISO 13849-1 (machinery), ISO 26262 (automotive), and EN 50128 (railway).

**Functional safety** means the part of overall safety that depends on a system or equipment operating correctly in response to its inputs. A robot cell that stops its drives when a light curtain is broken is a functional safety measure. A guard rail is not, because it works without any active function.

The standard targets E/E/PE systems (electrical, electronic, programmable electronic). Its central goals are:

- Reduce risk to a tolerable level through safety functions implemented by safety-related systems.
- Control random hardware failures with quantified probabilistic targets.
- Avoid and control systematic failures (specification, design, software, and procedural errors) through lifecycle rigor.

### Structure of the Standard

| Part | Title | Role |
| --- | --- | --- |
| 61508-0 | Functional safety and IEC 61508 | Informative overview |
| 61508-1 | General requirements | Lifecycle, management, documentation, assessment |
| 61508-2 | Requirements for E/E/PE systems | Hardware realisation, architectural constraints, PFD/PFH |
| 61508-3 | Software requirements | Software lifecycle and techniques |
| 61508-4 | Definitions and abbreviations | Normative terminology |
| 61508-5 | Examples of methods for determining SIL | Risk graph, LOPA, ALARP, matrices |
| 61508-6 | Guidelines on application of Parts 2 and 3 | Probability calculations, CCF, diagnostic coverage |
| 61508-7 | Overview of techniques and measures | Catalog of FMEA, FTA, Markov, defensive programming, etc. |

Parts 1 to 4 are normative. Parts 5 to 7 are informative guidance, although Part 7 techniques are referenced by normative tables. The second edition was published in 2010. A third edition has been under development [Unverified: publication status should be checked against the IEC webstore]. Always work from the edition cited by your contract, certification body, or sector standard.

### Core Concepts and Terminology

- **EUC (Equipment Under Control):** the machine, robot, vehicle, or process that poses the hazard.
- **EUC control system:** the system that normally controls the EUC. It is not considered safety-related unless claimed as such.
- **Safety function:** a function that achieves or maintains a safe state of the EUC with respect to a specific hazardous event (for example, "remove drive torque within 100 ms when the protective field is violated").
- **Safety-related system:** the system that implements one or more safety functions.
- **Safety requirements specification (SRS):** the document defining each safety function (functional requirement) and its integrity target (SIL, mode of operation, response time, safe state).
- **Safety Integrity Level (SIL):** one of four discrete levels (SIL 1 to 4) that express the required reliability of a safety function. **SIL belongs to a safety function, not to a component.** Components are "SIL-capable" and can only support a claim up to a given SIL.
- **Tolerable risk:** risk accepted in a given context. It is often argued via ALARP (As Low As Reasonably Practicable).

### Overall Safety Lifecycle

The standard organises all activities into a 16-phase overall safety lifecycle, so that safety is managed from concept to decommissioning rather than bolted on at test time.

```mermaid
flowchart TD
    P1["1 Concept"] --> P2["2 Overall scope definition"]
    P2 --> P3["3 Hazard and risk analysis"]
    P3 --> P4["4 Overall safety requirements"]
    P4 --> P5["5 Safety requirements allocation"]
    P5 --> P6["6 Operation and maintenance planning"]
    P5 --> P7["7 Safety validation planning"]
    P5 --> P8["8 Installation and commissioning planning"]
    P5 --> P9["9 E/E/PE system realisation (Parts 2 and 3)"]
    P5 --> P10["10 Other technology realisation"]
    P5 --> P11["11 External risk reduction facilities"]
    P9 --> P12["12 Overall installation and commissioning"]
    P10 --> P12
    P11 --> P12
    P12 --> P13["13 Overall safety validation"]
    P13 --> P14["14 Operation, maintenance and repair"]
    P14 --> P15["15 Modification and retrofit"]
    P15 --> P14
    P14 --> P16["16 Decommissioning or disposal"]
    P15 -. "return to relevant phase" .-> P3
```

The lifecycle has an inner loop for E/E/PE realisation (Part 2) and software (Part 3), each following a V-model with verification at every level.

### Hazard and Risk Analysis and SIL Determination

Phase 3 identifies hazards, hazardous events, and their consequences and likelihoods. Phases 4 and 5 derive safety functions and allocate integrity targets. Part 5 describes several methods:

- **Risk graph (qualitative or semi-quantitative):** consequence (C), exposure frequency (F), possibility of avoidance (P), and demand rate (W) select a SIL.
- **Risk matrix:** consequence severity against likelihood.
- **LOPA (Layer of Protection Analysis):** semi-quantitative, with each independent protection layer (IPL) reducing frequency.
- **Quantitative risk assessment:** direct computation against tolerable-risk criteria.

**LOPA relationship:**

$$f_{mitigated} = f_{IE} \times \prod_i PFD_{IPL,i} \times PFD_{SIF}$$

Solving for the safety instrumented function target:

$$PFD_{SIF} \le \frac{f_{tol}}{f_{IE} \times \prod_i PFD_{IPL,i}}$$

**Example:** A robot-tending cell has an initiating event frequency $f_{IE} = 0.5$ per year. An operator procedure acts as an IPL with $PFD = 0.1$. The tolerable frequency for the hazardous event is $f_{tol} = 10^{-5}$ per year.

$$PFD_{SIF} \le \frac{10^{-5}}{0.5 \times 0.1} = 2 \times 10^{-4}$$

A value of $2 \times 10^{-4}$ falls in the SIL 3 low-demand band, so the safety function is assigned SIL 3. In practice the IPL independence and the quality of the frequency data must be justified. [Inference: IPL credit for operator procedures is often challenged in robotics contexts where operators are exposed to the hazard.]

### Modes of Operation

| Mode | Demand rate | Integrity metric |
| --- | --- | --- |
| Low demand | Not more than 1 per year (and not more than twice the proof-test frequency) | $PFD_{avg}$ (average probability of dangerous failure on demand) |
| High demand | More than 1 per year | $PFH$ (average frequency of dangerous failure per hour) |
| Continuous | Safety function continuously maintains safe state | $PFH$ |

Most robotics safety functions, such as safe torque off, safety-rated monitored stop, and speed and separation monitoring, operate in **high demand or continuous mode**, so PFH is the governing metric.

### SIL Target Tables

**Low demand mode ($PFD_{avg}$):**

| SIL | $PFD_{avg}$ | Risk Reduction Factor ($1/PFD_{avg}$) |
| --- | --- | --- |
| 4 | $\ge 10^{-5}$ to $< 10^{-4}$ | 10,000 to 100,000 |
| 3 | $\ge 10^{-4}$ to $< 10^{-3}$ | 1,000 to 10,000 |
| 2 | $\ge 10^{-3}$ to $< 10^{-2}$ | 100 to 1,000 |
| 1 | $\ge 10^{-2}$ to $< 10^{-1}$ | 10 to 100 |

**High demand or continuous mode (PFH, per hour):**

| SIL | PFH |
| --- | --- |
| 4 | $\ge 10^{-9}$ to $< 10^{-8}$ |
| 3 | $\ge 10^{-8}$ to $< 10^{-7}$ |
| 2 | $\ge 10^{-7}$ to $< 10^{-6}$ |
| 1 | $\ge 10^{-6}$ to $< 10^{-5}$ |

### Hardware Safety Integrity (Part 2)

A SIL claim for hardware needs three independent conditions satisfied:

1. **Quantitative:** the PFD or PFH of the safety function meets the target (random hardware failures).
2. **Architectural constraints:** the structure (hardware fault tolerance and safe failure fraction) permits the SIL claim.
3. **Systematic capability:** the element and its development process support the SIL (see below).

The weakest of the three limits the achievable SIL.

#### Failure Classification

Failure rates are partitioned into:

- $\lambda_S$: safe failures
- $\lambda_{DD}$: dangerous detected failures (caught by diagnostics)
- $\lambda_{DU}$: dangerous undetected failures (the main driver of PFD and PFH)

**Diagnostic coverage and safe failure fraction:**

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$



$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

Conventional DC categories are low (60%), medium (90%), and high (99%).

#### Architectural Constraints (Route 1H)

**Hardware fault tolerance (HFT)** of $N$ means $N+1$ faults can cause loss of the safety function. A 1oo2 structure has HFT = 1. Subsystems are classified as:

- **Type A:** simple components with well-defined failure modes and a fully known behaviour (relays, resistors, simple sensors).
- **Type B:** complex components (microcontrollers, ASICs) whose failure behaviour is not completely determined.

**Maximum SIL by SFF and HFT:**

| SFF | Type A HFT 0 | Type A HFT 1 | Type A HFT 2 | Type B HFT 0 | Type B HFT 1 | Type B HFT 2 |
| --- | --- | --- | --- | --- | --- | --- |
| < 60% | SIL 1 | SIL 2 | SIL 3 | Not allowed | SIL 1 | SIL 2 |
| 60% to < 90% | SIL 2 | SIL 3 | SIL 4 | SIL 1 | SIL 2 | SIL 3 |
| 90% to < 99% | SIL 3 | SIL 4 | SIL 4 | SIL 2 | SIL 3 | SIL 4 |
| ≥ 99% | SIL 3 | SIL 4 | SIL 4 | SIL 3 | SIL 4 | SIL 4 |

**Route 2H** is an alternative that relies on extensive field-failure data (confidence level of at least 90%) and relaxes the HFT requirements. Verify the exact conditions in the normative text.

#### Common Cause Failures

Redundant channels are not fully independent. The **beta factor** $\beta$ models the fraction of dangerous undetected failures that affect all channels simultaneously (shared power, EMC, software, environment). Part 6 provides a scoring table to estimate $\beta$. Typical values are in the range of a few percent to ten percent [Inference: project-specific scoring should override generic values].

#### Simplified PFD Formulas

For low demand mode, neglecting detected-failure repair contributions, with proof-test interval $T_I$:

| Architecture | Approximation of $PFD_{avg}$ |
| --- | --- |
| 1oo1 | $\lambda_{DU} \cdot \dfrac{T_I}{2}$ |
| 1oo2 | $\dfrac{\left((1-\beta)\lambda_{DU}\right)^2 T_I^2}{3} + \beta \lambda_{DU} \dfrac{T_I}{2}$ |
| 2oo3 | $\left((1-\beta)\lambda_{DU}\right)^2 T_I^2 + \beta \lambda_{DU} \dfrac{T_I}{2}$ |

With an imperfect proof test of coverage $PTC$ and a lifetime (or overhaul interval) $LT$:

$$PFD_{avg,1oo1} \approx \lambda_{DU}\left[PTC \cdot \frac{T_I}{2} + (1-PTC)\cdot\frac{LT}{2}\right]$$

These are simplifications. The exact equations in IEC 61508-6 include $\lambda_{DD}$, repair times, and diagnostic test intervals. Use them (or a validated tool) for any certification claim.

For high demand or continuous mode, a single channel is approximated as $PFH \approx \lambda_{DU}$. Redundant architectures are dominated by the common-cause term $\beta\lambda_{DU}$ unless diagnostics are fast relative to the process safety time.

### Safety Function Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img">

<title>Safety function loop (svg_diagram)</title>

<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Safety Function Loop: Light Curtain to Safe Torque Off (svg_diagram)</text>

<rect x="20" y="70" width="170" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="105" y="102" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Sensor subsystem</text>

<text x="105" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Light curtain (Type 4)</text>

<text x="105" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">HFT = 1, 1oo2 OSSDs</text>

<rect x="295" y="70" width="170" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="380" y="102" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Logic subsystem</text>

<text x="380" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Safety PLC</text>

<text x="380" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Dual channel, DC high</text>

<rect x="570" y="70" width="170" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="655" y="102" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Final element subsystem</text>

<text x="655" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Drive STO + contactor</text>

<text x="655" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Dual channel</text>

<line x1="190" y1="110" x2="293" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />

<line x1="465" y1="110" x2="568" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />

<text x="380" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">PFH(total) = PFH(sensor) + PFH(logic) + PFH(final element)</text>

<text x="380" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">SIL claim limited by weakest subsystem architecture and systematic capability</text>

</svg>

The total safety function target is split across subsystems. When subsystems are in series, their dangerous failure contributions add:

$$PFH_{SF} \approx \sum_{j} PFH_{j}$$

### Systematic Integrity

Random failures are quantifiable. Systematic failures (design faults, requirement errors, software bugs) are not, so the standard controls them through **process rigor** and **techniques and measures**.

**Systematic capability (SC 1 to 4)** expresses confidence that an element's systematic failures are low enough for use in a safety function of the corresponding SIL. There are three routes:

- **Route 1S:** compliance with the Part 2 and Part 3 requirements for the development process and techniques.
- **Route 2S:** *proven in use*, backed by documented operating history and statistics.
- **Route 3S:** for pre-existing software elements only, with specific conditions.

**Techniques tables:** Part 2 and Part 3 annexes rate each technique per SIL as HR (highly recommended), R (recommended), "-" (no recommendation), or NR (not recommended). Where an HR technique is not used, the deviation must be justified.

Typical measures include:

- Independent verification, and design reviews.
- Fault injection and failure-mode analysis (FMEA, FMEDA, FTA).
- Environmental, EMC, and burn-in testing.
- Documented change control and configuration management.

### Software Safety Integrity (Part 3)

Software has no random wear-out failures, so all software failures are systematic. The standard imposes a lifecycle (specification, architecture, module design, coding, module test, integration test, validation) with verification between each stage. Representative measures:

| Area | Examples of measures |
| --- | --- |
| Architecture | Modular decomposition, limited complexity, partitioning and independence, diverse redundancy |
| Design | Semi-formal methods, defensive programming, plausibility checks, sequence monitoring |
| Coding | Restricted language subsets, coding standards (for example, MISRA C), no unbounded dynamic allocation |
| Analysis | Static analysis, data-flow and control-flow analysis, worst-case execution time analysis |
| Testing | Boundary-value tests, requirements-based tests, structural coverage |
| Tools | Classification T1 to T3 per tool confidence |

Structural coverage expectations generally escalate with SIL, from statement coverage through branch coverage to MC/DC at the highest levels. Consult the Part 3 normative tables for the exact HR and R assignments, because the ratings differ per technique and SIL.

**Tool classification:**

- **T1:** tool generates no output that can directly or indirectly affect the executable.
- **T2:** tool supports test or verification and could fail to detect an error.
- **T3:** tool output becomes part of the executable (compiler, code generator).

T3 tools need evidence of suitability, such as certification, validation suite results, or proven in use.

### Functional Safety Management

Part 1 requires a documented management system, including:

- A **safety plan** covering the lifecycle activities, roles, and responsibilities.
- **Competence** evidence for people performing safety activities.
- **Verification** at each phase and **validation** of the overall system against the SRS.
- **Functional safety assessment** performed by persons whose independence increases with the SIL and the severity of consequences (independent person, independent department, or independent organization).
- **Configuration management and change control**, including impact analysis for any modification.
- **Safety manual** for any element supplied for reuse, documenting its safe use, failure rates, diagnostic coverage, and constraints.

### Relationship to Robotics and Automation Standards

IEC 61508 is rarely applied directly by robot integrators. Sector standards derive from it:

| Standard | Scope | Integrity metric |
| --- | --- | --- |
| IEC 62061 | Machinery safety-related control systems | SIL, SIL CL |
| ISO 13849-1 | Machinery safety-related parts of control systems | Performance Level (PL a to e) with categories |
| ISO 10218-1/-2 | Industrial robots and robot systems | Requires safety-related control performance (traditionally PL d, Category 3) [Unverified: confirm against the current edition] |
| ISO 13482 | Personal care robots | PL-based |
| IEC 61511 | Process industry (SIS) | SIL |

**PL to SIL correspondence (approximate, based on PFH):**

| PL | PFH (per hour) | Approximate SIL |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ | none |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ | SIL 1 |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ | SIL 1 |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ | SIL 3 |

The correspondence is approximate, because PL also depends on category, MTTF$_D$, DC, and CCF measures, not only PFH.

### Example: Probability Calculator

This script evaluates SFF, simplified PFD for common architectures, and the resulting SIL band. It is an educational calculator and does not replace the full Part 6 equations or a validated tool.

```python
from dataclasses import dataclass

HOURS_PER_YEAR = 8760.0

@dataclass
class FailureRates:
    lam_s: float   # safe failures per hour
    lam_dd: float  # dangerous detected failures per hour
    lam_du: float  # dangerous undetected failures per hour

    @property
    def sff(self) -> float:
        total = self.lam_s + self.lam_dd + self.lam_du
        return (self.lam_s + self.lam_dd) / total

    @property
    def dc(self) -> float:
        return self.lam_dd / (self.lam_dd + self.lam_du)

def pfd_1oo1(lam_du: float, ti_h: float) -> float:
    return lam_du * ti_h / 2.0

def pfd_1oo2(lam_du: float, ti_h: float, beta: float) -> float:
    ind = ((1 - beta) * lam_du * ti_h) ** 2 / 3.0
    ccf = beta * lam_du * ti_h / 2.0
    return ind + ccf

def pfd_2oo3(lam_du: float, ti_h: float, beta: float) -> float:
    ind = ((1 - beta) * lam_du * ti_h) ** 2
    ccf = beta * lam_du * ti_h / 2.0
    return ind + ccf

def sil_from_pfd(pfd: float) -> str:
    if pfd < 1e-5:  return "better than SIL 4 band"
    if pfd < 1e-4:  return "SIL 4"
    if pfd < 1e-3:  return "SIL 3"
    if pfd < 1e-2:  return "SIL 2"
    if pfd < 1e-1:  return "SIL 1"
    return "no SIL"

def sil_from_pfh(pfh: float) -> str:
    if pfh < 1e-9:  return "better than SIL 4 band"
    if pfh < 1e-8:  return "SIL 4"
    if pfh < 1e-7:  return "SIL 3"
    if pfh < 1e-6:  return "SIL 2"
    if pfh < 1e-5:  return "SIL 1"
    return "no SIL"

if __name__ == "__main__":
    fr = FailureRates(lam_s=4e-7, lam_dd=8e-7, lam_du=2e-7)
    ti = HOURS_PER_YEAR  # one-year proof test
    beta = 0.05
    print(f"SFF = {fr.sff:.3f}, DC = {fr.dc:.3f}")
    for name, pfd in [
        ("1oo1", pfd_1oo1(fr.lam_du, ti)),
        ("1oo2", pfd_1oo2(fr.lam_du, ti, beta)),
        ("2oo3", pfd_2oo3(fr.lam_du, ti, beta)),
    ]:
        print(f"{name}: PFDavg = {pfd:.3e} -> {sil_from_pfd(pfd)}")
    print(f"Single channel continuous mode: PFH = {fr.lam_du:.1e} -> {sil_from_pfh(fr.lam_du)}")
```

**Output (approximate):**

```text
SFF = 0.857, DC = 0.800
1oo1: PFDavg = 8.760e-04 -> SIL 3
1oo2: PFDavg = 4.472e-05 -> SIL 4
2oo3: PFDavg = 4.657e-05 -> SIL 4
Single channel continuous mode: PFH = 2.0e-07 -> SIL 2
```

The result shows why all three conditions matter. The 1oo2 PFD falls in the SIL 4 band, but with SFF = 85.7% a Type B subsystem at HFT 1 is limited to SIL 3 by the architectural constraints table, so the supportable claim is the lower of the two. The common cause term ($\beta\lambda_{DU}T_I/2 = 4.38\times10^{-5}$) dominates the redundant result, which is why beta-factor reduction (diversity, separation, EMC robustness) is often more valuable than adding more channels.

### Example: Safety Requirements Specification Entry

A structured SRS record keeps requirements testable and traceable to the hazard analysis:

```yaml
safety_function:
  id: SF-001
  name: Protective stop on light curtain violation
  hazard_ref: HAZ-014  # crushing at robot pick station
  mode_of_operation: high_demand
  target_integrity:
    sil: 2
    pfh_max_per_hour: 1.0e-7
  functional_behavior:
    trigger: protective_field_violation
    action: remove_drive_torque_STO
    safe_state: robot_stopped_torque_removed
  timing:
    max_response_time_ms: 100
    max_stopping_distance_mm: 250
  fault_response:
    on_detected_dangerous_fault: trigger_safe_state_within_ms: 100
  restart:
    mode: manual_reset_required
  proof_test:
    interval_months: 12
    coverage_percent: 95
  verification:
    - fault_injection_test_FIT-021
    - response_time_measurement_RTM-004
  allocation:
    sensor: LC-4-Type4
    logic: SafetyPLC-A
    final_element: Drive-STO-A, Contactor-K1
```

### Example: Defensive Dual-Channel Comparison

A common software-level diagnostic is cross-comparing two independently acquired inputs with a time-bounded discrepancy tolerance, then driving the output to the safe state on persistent disagreement.

```c
#include <stdint.h>
#include <stdbool.h>

#define DISCREPANCY_TIMEOUT_MS  20u   /* project-specific: from process safety time */

typedef enum { SAFE_STATE, RUN_STATE } out_state_t;

typedef struct {
    bool     ch_a;          /* channel A: true = guard closed */
    bool     ch_b;          /* channel B: independent acquisition path */
    uint32_t discrepancy_ms;
} guard_input_t;

out_state_t evaluate_guard(guard_input_t *in, uint32_t dt_ms)
{
    if (in->ch_a != in->ch_b) {
        in->discrepancy_ms += dt_ms;
        if (in->discrepancy_ms >= DISCREPANCY_TIMEOUT_MS) {
            return SAFE_STATE;           /* latched dangerous-detected fault */
        }
        return SAFE_STATE;               /* conservative while channels disagree */
    }
    in->discrepancy_ms = 0u;
    return (in->ch_a) ? RUN_STATE : SAFE_STATE;
}
```

This snippet is illustrative. A production safety function also needs: fault latching with controlled reset, program-flow monitoring, memory and CPU self-tests, independent output paths, and verification against the project coding standard. Behavior and diagnostic credit depend on the target hardware and the certification body's interpretation.

### Common Pitfalls

- Assigning a SIL to a component or product instead of a safety function.
- Computing PFD or PFH but ignoring architectural constraints or systematic capability.
- Using generic beta values without scoring the actual installation.
- Claiming diagnostic coverage without a FMEDA or testing evidence.
- Treating the safety controller as safe while a non-safety network or non-certified software can bypass or corrupt the safety function.
- Neglecting proof-test procedures, so the real $T_I$ and $PTC$ differ from the calculation assumptions.
- Making modifications without impact analysis and re-validation.
- Treating Parts 5 to 7 as normative where the project contract does not require them.

**Key Points**

- IEC 61508 is the generic basis for sector functional safety standards.
- SIL is a property of a safety function and is justified by three conditions: quantitative targets, architectural constraints, and systematic capability.
- The overall safety lifecycle, from hazard analysis to decommissioning, is mandatory scaffolding for safety claims.
- Random hardware failures are quantified (PFD, PFH, SFF, DC). Systematic failures are controlled by process and technique rigor.
- Robotics safety functions typically run in high-demand or continuous mode and are governed by PFH.

**Conclusion**

IEC 61508 provides a risk-based, lifecycle-driven framework that links hazard analysis to quantified integrity targets and rigorous development practices. For robotics and automation engineers, its concepts (safety functions, SIL, HFT, diagnostic coverage, systematic capability, proof testing) underpin the sector standards actually used in certification, so understanding them lets you read vendor safety manuals critically, justify architecture decisions, and avoid unsupported SIL claims.

**Related Topics**

- Hazard and risk assessment methods: risk graphs, LOPA, and ALARP demonstration
- IEC 62061 and ISO 13849-1: SIL and Performance Level in machinery safety
- ISO 10218 and ISO/TS 15066: industrial and collaborative robot safety requirements
- FMEDA, FTA, and Markov modeling for PFD and PFH
- Common cause failure analysis and beta factor estimation
- Safety PLCs, safety fieldbuses (for example, black channel communication), and safe drives (STO, SS1, SLS)
- Software safety practices: MISRA C, static analysis, MC/DC coverage, and tool qualification
- Safety cases and third-party assessment and certification
- Cybersecurity interaction with functional safety (IEC 62443, IEC TR 63069)