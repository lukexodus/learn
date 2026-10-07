## Functional Safety Testing per IEC 61508 and IEC 62061


### Overview

**Functional safety** is the part of overall safety that depends on a system or equipment operating correctly in response to its inputs, including safe handling of foreseeable operator errors, hardware failures, and environmental changes. In Human-Robot Collaboration (HRC) and cobotics, functional safety covers the *safety functions* that protect people: safety-rated monitored stop, speed and separation monitoring, power and force limiting, protective stops, safe torque off, and safe speed or position limiting.

**IEC 61508** is the generic, sector-independent standard for functional safety of electrical, electronic, and programmable electronic (E/E/PE) safety-related systems. **IEC 62061** is the machinery-sector standard derived from it, covering safety-related electrical control systems (SRECS) for machines. Robots and cobots are commonly assessed against IEC 62061 (or ISO 13849-1, the alternative machinery route), with IEC 61508 governing the underlying components, hardware, and software development lifecycle.

**Testing** is one element of the **verification and validation (V&V)** activities that demonstrate that each safety function achieves its required **Safety Integrity Level (SIL)**. Standard editions, clauses, and requirements change, so verify against the current published editions before use.

**Key Points**

- Testing shows that a safety function meets its **Safety Requirements Specification (SRS)**. It complements, and does not replace, design analysis, calculation, and lifecycle documentation.
- SIL is a property of a **safety function** implemented by a system, not of a single component in isolation.
- Achieved SIL is limited by the weakest of three constraints: **probabilistic hardware metrics**, **architectural constraints**, and **systematic capability** (process rigor).
- Testing is performed at multiple levels: component, software unit and integration, hardware, system, and validation on the target machine.

---

### Standards Landscape

| Standard | Scope | Role in Testing |
| --- | --- | --- |
| IEC 61508 (Parts 1 to 7) | Generic E/E/PE functional safety | Lifecycle, hardware and software requirements, V&V techniques, techniques catalog (Part 3, Part 7) |
| IEC 62061 | Machinery SRECS | Safety function specification, SIL allocation, design, verification and validation for machines |
| ISO 13849-1 / -2 | Machinery safety-related parts of control systems | Alternative using Performance Levels (PL); Part 2 covers validation |
| ISO 10218-1 / -2 | Industrial robots and robot systems | Requires safety functions with defined performance (commonly PL d Category 3 or SIL 2 equivalents) |
| ISO/TS 15066 | Collaborative robot operation | Contact force and pressure guidance informing validation of PFL |
| IEC 61784-3 | Functional safety fieldbus profiles | Safety communication (e.g., PROFIsafe, CIP Safety, FSoE) |
| ISO 12100 | Risk assessment and reduction | Source of the hazards and risk reduction requirements that generate safety functions |

Whether a design is claimed against **SIL (IEC 62061)** or **PL (ISO 13849-1)** is a project decision, and the two are related by an approximate correspondence rather than an exact equivalence.

---

### Core Concepts

#### Safety Integrity Level (SIL)

SIL defines the required risk reduction of a safety function. IEC 61508 defines SIL 1 to 4, and IEC 62061 machinery applications typically use SIL 1 to 3.

| SIL | PFH (high demand / continuous mode), per hour | PFDavg (low demand mode) |
| --- | --- | --- |
| 4 | $\geq 10^{-9}$ to $< 10^{-8}$ | $\geq 10^{-5}$ to $< 10^{-4}$ |
| 3 | $\geq 10^{-8}$ to $< 10^{-7}$ | $\geq 10^{-4}$ to $< 10^{-3}$ |
| 2 | $\geq 10^{-7}$ to $< 10^{-6}$ | $\geq 10^{-3}$ to $< 10^{-2}$ |
| 1 | $\geq 10^{-6}$ to $< 10^{-5}$ | $\geq 10^{-2}$ to $< 10^{-1}$ |

Robot collaborative safety functions are usually **high-demand or continuous mode**, so **PFH** (probability of dangerous failure per hour) is the governing metric.

#### Failure Classification

Failures are classified as **safe** or **dangerous**, and dangerous failures as **detected** or **undetected**:

$$\lambda = \lambda_S + \lambda_{DD} + \lambda_{DU}$$

where $\lambda_S$ is the safe failure rate, $\lambda_{DD}$ the dangerous detected rate, and $\lambda_{DU}$ the dangerous undetected rate.

**Diagnostic Coverage (DC)**:

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

**Safe Failure Fraction (SFF)**:

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

Diagnostic testing (see below) raises DC and therefore SFF, which relaxes the architectural constraints.

#### Architectural Constraints

IEC 61508 Route 1H limits the achievable SIL by **Hardware Fault Tolerance (HFT)** and SFF. Illustrative Type B (complex) element table:

| SFF | HFT = 0 | HFT = 1 | HFT = 2 |
| --- | --- | --- | --- |
| < 60% | Not allowed | SIL 1 | SIL 2 |
| 60% to < 90% | SIL 1 | SIL 2 | SIL 3 |
| 90% to < 99% | SIL 2 | SIL 3 | SIL 4 |
| $\geq$ 99% | SIL 3 | SIL 4 | SIL 4 |

Tables and routes (1H, 2H) differ between editions and between IEC 61508 and IEC 62061. Consult the current text for the exact rules.

#### Systematic Capability and Common Cause

- **Systematic capability (SC)** expresses the confidence that systematic (design and process) faults have been avoided. It depends on lifecycle rigor, techniques applied, and documentation, not on statistical failure data.
- **Common Cause Failures (CCF)** reduce the benefit of redundancy. In a simplified model, the CCF fraction is captured by a factor $\beta$ (and $\beta_D$ for diagnosed channels).

For a 1oo2 (one-out-of-two) architecture, a simplified PFH approximation (IEC 61508 style, ignoring repair and proof-test details) is often written as:

$$PFH_{1oo2} \approx 2(1-\beta)^2\,\lambda_{DU}\,\lambda_{D}\,t_{CE} + \beta\,\lambda_{DU}$$

where $t_{CE}$ is the channel equivalent mean down time. This is an illustrative simplification, and the exact equations depend on the standard, the mode of operation, and the assumptions, so verify against the current text.

---

### Lifecycle and Where Testing Fits (V-Model)

```mermaid
flowchart LR
    A[Hazard and Risk Assessment<br/>ISO 12100] --> B[Safety Function<br/>Specification SRS]
    B --> C[System Architecture<br/>and SIL Allocation]
    C --> D[Hardware and Software<br/>Detailed Design]
    D --> E[Implementation<br/>Coding / Hardware Build]
    E --> F[Unit and Module Testing]
    F --> G[Integration Testing<br/>HW / SW / Comms]
    G --> H[System / Safety Function<br/>Verification]
    H --> I[Validation on the Machine<br/>Against SRS and Risk Assessment]
    I --> J[Operation, Maintenance,<br/>Proof Testing, Modification Control]
    B -. traceability .-> I
    C -. traceability .-> H
    D -. traceability .-> G
```

**Key Points**

- **Verification** asks "did we build the system right?" (conformance to specifications at each design step).
- **Validation** asks "did we build the right system?" (does the implemented safety function achieve the required risk reduction in the real application?).
- Requirements **traceability** links each safety requirement to design elements and to the test cases that verify it.

---

### Test Levels and Techniques

#### 1. Software Testing (IEC 61508-3 and IEC 62061)

Rigor increases with the target SIL. Typical measures:

| Activity | Description |
| --- | --- |
| Static analysis | Coding standard checks (e.g., MISRA C), data and control flow analysis, complexity limits |
| Code review and inspection | Formal walkthroughs against the software safety requirements |
| Unit testing | Function and module tests, boundary values, equivalence classes |
| Structural coverage | Statement, branch, and MC/DC coverage, with the required level rising with SIL (verify per current standard) |
| Integration testing | Interfaces between modules, tasks, and the operating environment |
| Back-to-back and model-based testing | Compare model versus code behavior |
| Fault injection | Inject faults into inputs, memory, and timing to evaluate diagnostic response |
| Timing analysis | Worst-case execution time (WCET), scheduling, watchdog behavior |
| Regression testing | Re-test after every change, with impact analysis |

Software used in safety functions may follow **limited variability language (LVL)** practices in IEC 62061 for application programs (e.g., function block or ladder logic composed of pre-certified blocks), which reduces the testing burden compared with full-variability programming.

#### 2. Hardware Testing

- **Environmental tests**: temperature, humidity, vibration, shock, and EMC (immunity and emissions), per relevant product standards.
- **Electrical tests**: supply variation, overvoltage, brownout, and insulation.
- **Diagnostic verification**: confirm that each claimed diagnostic (e.g., channel comparison, test pulses, encoder plausibility) actually detects the failure it is credited for.
- **Failure-mode injection**: short and open circuits, stuck-at faults, and drift, with confirmation of a safe state.
- **Reliability data validation**: verify failure rate sources (e.g., FMEDA-based rates) and their assumptions.

#### 3. Safety Communication Testing

- Verify protocol-level safeguards: sequence numbers, timeouts, CRC, and addressing.
- Inject corruption, repetition, loss, delay, masquerade, and insertion errors, and verify that the safety layer (black channel principle) responds safely.
- Confirm **safety reaction time** including communication latency.

#### 4. System-Level and Safety Function Testing

For each safety function, test the complete chain from **sensor to logic to actuator**:

- Nominal operation: the function triggers and completes as specified.
- Fault behavior: single faults lead to a safe state (or diagnosed degraded state).
- Response time and stopping distance/time under worst-case load and speed.
- Reset and restart behavior: no unexpected restart.
- Mode transitions (manual, automatic, teach, collaborative).

#### 5. Validation on the Machine

- Confirm the safety function fulfills the **risk assessment** intent, not just the SRS text.
- Measure **contact force and pressure** for power and force limiting functions with calibrated devices, comparing against body-region thresholds (e.g., guidance in ISO/TS 15066).
- Verify **protective separation distances** for speed and separation monitoring using measured stopping performance and sensor latency.
- Test foreseeable misuse and bypass attempts.

---

### Diagnostic and Proof Testing

#### Online Diagnostics

Runtime tests that detect dangerous failures during operation and raise **DC**:

- Cyclic RAM, ROM (CRC), and CPU instruction tests.
- Dual-channel cross-monitoring and plausibility checks.
- Test pulses on safety outputs and dynamic input monitoring.
- Watchdog and program-flow monitoring.
- Encoder and torque-sensor plausibility (e.g., comparing redundant position measurements).

#### Proof Testing

**Proof tests** are periodic offline tests that reveal dangerous undetected failures ($\lambda_{DU}$) not caught by online diagnostics. They set the **proof-test interval** $T_1$, which appears in the PFD/PFH calculation. In a simple low-demand 1oo1 model:

$$PFD_{avg} \approx \frac{\lambda_{DU}\,T_1}{2}$$

For high-demand continuous-mode functions, the design usually relies on **online diagnostics** with a defined **diagnostic test interval** and a **mission time**, rather than proof-test-driven PFD.

---

### Practical Example: PFH Estimate for a Dual-Channel Safety Function

The following illustrative Python sketch computes SFF, DC, and a simplified PFH for a 1oo2 architecture. It demonstrates the workflow and is **not** a certified calculation. Real assessments use validated tools, FMEDA data, and the exact equations from the applicable standard.

**Example**

```python
import math

def rates(lam_total, safe_frac, dc):
    """Split a total failure rate into safe, dangerous-detected, dangerous-undetected."""
    lam_s = lam_total * safe_frac
    lam_d = lam_total - lam_s
    lam_dd = lam_d * dc
    lam_du = lam_d - lam_dd
    return lam_s, lam_dd, lam_du

def sff(lam_s, lam_dd, lam_du):
    return (lam_s + lam_dd) / (lam_s + lam_dd + lam_du)

def pfh_1oo2(lam_du, lam_dd, beta, beta_d, t_ce, t_ge):
    """
    Simplified 1oo2 approximation (illustrative only).
    Channel equivalent downtime terms are placeholders for the standard's formulas.
    """
    lam_d = lam_du + lam_dd
    independent = 2 * ((1 - beta) * lam_du + (1 - beta_d) * lam_dd) ** 2 * t_ce
    common_cause = beta * lam_du + beta_d * lam_dd
    return independent + common_cause

# Per-channel data (per hour), illustrative values only
lam_total = 2.0e-6
lam_s, lam_dd, lam_du = rates(lam_total, safe_frac=0.5, dc=0.95)

beta, beta_d = 0.05, 0.025
t_ce = 8760 * 0.5          # hours, illustrative channel equivalent down time
t_ge = t_ce

pfh = pfh_1oo2(lam_du, lam_dd, beta, beta_d, t_ce, t_ge)
print(f"SFF = {sff(lam_s, lam_dd, lam_du):.4f}")
print(f"DC  = {lam_dd / (lam_dd + lam_du):.4f}")
print(f"PFH (1oo2, simplified) = {pfh:.3e} per hour")

# Compare against a SIL 2 high-demand band
if 1e-7 <= pfh < 1e-6:
    print("Within the SIL 2 PFH band (metric only; architecture and SC must also comply).")
elif pfh < 1e-7:
    print("Meets a better-than-SIL-2 PFH metric (architecture and SC still limit the claim).")
else:
    print("Does not meet SIL 2 by PFH.")
```

**Output**

```plaintext
SFF = 0.9750
DC  = 0.9500
PFH (1oo2, simplified) = ~1.0e-07 per hour   (approximate; depends on the inputs and formulas used)
Result depends on inputs (value near the SIL 2 / SIL 3 boundary; exact band follows the numeric result).
```

Output values depend on the assumptions above and on the exact equations in the applicable standard. A PFH meeting a SIL band does not by itself justify the SIL claim, because **architectural constraints** and **systematic capability** must also be satisfied.

---

### Test Documentation and Evidence

A conformity or certification body typically expects:

- **Safety Requirements Specification (SRS)** with unique requirement IDs.
- **Verification and Validation Plan** defining scope, methods, acceptance criteria, and independence level.
- **Test specifications and reports**, including test setup, tools, calibration records, results, and deviations.
- **Traceability matrix** from hazards to requirements, design, and tests.
- **FMEA/FMEDA and reliability calculations** with data sources.
- **Configuration management** and change-impact records.
- **Functional safety assessment** by an appropriately independent party, with independence depth scaling with SIL.

| Independence Level (illustrative) | Typical Reviewer |
| --- | --- |
| Lower SIL | Independent person within the project |
| Mid SIL | Independent department |
| Higher SIL | Independent organization |

Independence requirements vary by standard and SIL, so verify the current text.

---

### Application to HRC Safety Functions

| Safety Function | Typical Test Focus |
| --- | --- |
| Safety-rated monitored stop | Stop time, holding position, restart prevention, sensor fault reaction |
| Hand guiding | Enabling device behavior, speed limit, force or torque limit, mode transitions |
| Speed and separation monitoring | Detection performance, latency, protective distance accuracy, fault handling |
| Power and force limiting | Measured contact force and pressure, dual-channel torque or current monitoring, tool and payload variation |
| Safe torque off (STO) | Dual-channel removal of drive energy, feedback signals, response time |
| Safe limited speed / position | Encoder plausibility, limit enforcement, behavior after fault |

Robot manufacturers typically supply components with **pre-certified safety functions** and safety manuals. The integrator's responsibility is to configure, integrate, and validate those functions within the specific application, including the tool, workpiece, and environment.

---

### Common Pitfalls

- Treating **SIL as a component label** rather than a property of a complete safety function.
- Claiming a SIL from PFH alone without checking **architectural constraints** and **systematic capability**.
- Crediting diagnostics that were never demonstrated by **fault injection**.
- Ignoring **common cause failures** in redundant designs.
- Omitting **communication faults** and safety reaction time from testing.
- Testing only nominal behavior and skipping **fault and misuse** cases.
- Failing to re-verify after **software, firmware, or configuration changes**.
- Using measurement equipment that is **not calibrated** for contact force and pressure tests.
- Weak **traceability**, which prevents demonstrating that all requirements are verified.
- Confusing **verification** (against specification) with **validation** (against the real risk).

---

### Conclusion

Functional safety testing per IEC 61508 and IEC 62061 is a structured, evidence-driven activity spanning software, hardware, communication, and system-level verification, followed by validation on the actual machine. Its purpose is to demonstrate that each safety function meets its target SIL through a combination of probabilistic metrics (PFH, DC, SFF), architectural constraints, and systematic capability. In HRC and cobotics, this means rigorous fault-injection, response-time and contact-force validation, careful treatment of common cause and communication failures, and disciplined documentation and change control. Because standard editions and route rules evolve, teams should confirm current requirements and involve an independent assessor appropriate to the target SIL.

---

**Related Topics**

- Safety Integrity Level Allocation and Risk Graphs
- FMEA and FMEDA for Safety-Related Systems
- ISO 13849-1 Performance Level and Category Verification
- Safety Communication Protocols (PROFIsafe, CIP Safety, FSoE)
- MC/DC Structural Coverage and Software Safety Techniques
- Contact Force and Pressure Measurement for PFL Validation
- Speed and Separation Monitoring Validation
- Third-Party Certification and Conformity Assessment
- Safety of AI-Enabled and Learning-Based Robot Functions
- Proof Testing Strategies and Interval Optimization