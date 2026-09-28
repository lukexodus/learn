## Failure Mode and Effects Analysis


### Overview

Failure Mode and Effects Analysis (FMEA) is a structured, systematic methodology for identifying potential failure modes within a system or component, analyzing their causes and effects, and prioritizing mitigation actions based on risk. In actuation and power transmission engineering, FMEA provides the analytical framework that connects the failure modes surveyed throughout this curriculum (flexspline fatigue, bearing defects, backlash-induced limit cycling, thermal degradation) into a prioritized, documented risk-management process used during design, validation, and ongoing reliability engineering.

### FMEA Fundamentals

**Key Points**

- FMEA is fundamentally a **bottom-up** analysis: it starts from individual component or process failure modes and traces their effects upward through subsystems to the overall system level, distinguishing it from top-down techniques (such as Fault Tree Analysis) that start from an undesired system-level event and work backward to contributing causes.
- **Design FMEA (DFMEA)** analyzes potential failure modes arising from the design itself (material selection, geometry, tolerances) and is typically performed during development, before physical prototypes exist, informed by the failure mode understanding from mechanism-specific analysis (e.g., harmonic drive flexspline fatigue, cycloidal drive pin wear, roller screw contact fatigue) covered under precision transmission technologies.
- **Process FMEA (PFMEA)** analyzes potential failure modes arising from manufacturing and assembly processes rather than the design itself — relevant to installation quality issues covered under alignment and installation best practices, such as incorrect torque application or contamination during assembly.

### The FMEA Process

```mermaid
graph TD
    A["Define system/component scope and function"] --> B["Identify potential failure modes"]
    B --> C["Identify effects of each failure mode"]
    C --> D["Identify potential causes"]
    D --> E["Rate Severity (S)"]
    D --> F["Rate Occurrence (O)"]
    D --> G["Rate Detection (D)"]
    E & F & G --> H["Calculate Risk Priority Number (RPN = S x O x D)"]
    H --> I["Prioritize and define mitigation actions"]
    I --> J["Implement actions, re-evaluate RPN"]
```

### Core FMEA Elements

| Element | Definition |
| --- | --- |
| Failure mode | The specific manner in which a component or function fails (e.g., "flexspline fatigue crack," "bearing outer race spalling," "backlash exceeds specification") |
| Effect(s) of failure | The consequence of the failure mode at the local, subsystem, and overall system level (e.g., "loss of joint position accuracy" → "end-effector positioning error" → "manipulator task failure") |
| Cause(s) of failure | The underlying mechanism that produces the failure mode (e.g., "cyclic stress exceeding fatigue limit," "inadequate lubrication," "misalignment-induced side loading") |
| Severity (S) | A rating (commonly 1–10) of how serious the failure's effect is, typically anchored to consequence categories ranging from negligible to safety-critical/regulatory-noncompliant |
| Occurrence (O) | A rating (commonly 1–10) of how likely the failure cause is to occur, often informed by historical field data, test data, or engineering judgment where field data is unavailable |
| Detection (D) | A rating (commonly 1–10) of how likely existing controls (design verification, testing, condition monitoring per vibration analysis and condition monitoring) are to detect the failure cause or mode before it reaches the customer/end effect — note that in most standard FMEA conventions, a *higher* detection rating indicates *lower* likelihood of detection (harder to detect) |
| Risk Priority Number (RPN) | $RPN = S \times O \times D$, used to rank and prioritize which failure modes warrant mitigation action first |

### Applying FMEA to a Robotic Joint Transmission: Illustrative Example

| Failure Mode | Effect | Cause | S | O | D | RPN |
| --- | --- | --- | --- | --- | --- | --- |
| Flexspline fatigue crack (harmonic drive) | Sudden loss of joint torque transmission, potential uncontrolled joint motion | Cyclic stress exceeding fatigue limit due to sustained overload beyond rated torque | 9 | 3 | 6 | 162 |
| Output bearing preload loss | Increased backlash, degraded positioning accuracy | Bearing wear or thermal cycling relaxing preload over service life | 5 | 4 | 7 | 140 |
| Motor winding insulation breakdown | Motor failure, loss of joint function | Sustained thermal cycling exceeding insulation temperature rating | 8 | 2 | 5 | 80 |
| Backlash exceeding specification | Degraded closed-loop position control, potential limit cycling | Gear/transmission wear accumulation over service life | 4 | 5 | 4 | 80 |

*(Illustrative example only — actual severity, occurrence, and detection ratings for a specific system must be established through the organization's own FMEA process, historical data, and engineering judgment for that specific application; [Unverified] the numeric values shown are illustrative placeholders demonstrating the RPN calculation method, not validated ratings for any actual product.)*

### Prioritization and Mitigation

**Key Points**

- Failure modes are typically addressed in descending RPN order, though many FMEA practices also apply a **severity threshold override** — a failure mode with very high severity (e.g., a safety-critical hazard) may warrant mitigation regardless of its calculated RPN if occurrence and detection ratings alone would otherwise rank it lower than its severity justifies, particularly relevant to the safety-critical aerospace and robotics contexts discussed under precision transmission in robotics and aerospace.
- Mitigation actions generally take one of several forms: **design changes** (e.g., selecting cycloidal over harmonic drive for shock-loaded applications, as discussed under precision transmission technologies, to reduce occurrence), **improved detection** (e.g., adding vibration or thermal condition monitoring, as discussed under vibration analysis and condition monitoring, to reduce the detection rating), or **process changes** (e.g., tightened installation torque verification, per alignment and installation best practices, to reduce occurrence of installation-induced failure causes).
- After implementing a mitigation action, the FMEA is re-evaluated (updated S, O, and/or D ratings and recalculated RPN) to confirm the action achieved its intended risk reduction — FMEA is intended as a living document updated iteratively through design maturation and field experience, not a one-time exercise performed once and archived.

### FMEA and Redundancy in Safety-Critical Systems

**Key Points**

- In aerospace and other safety-critical actuation applications, FMEA is often a required, auditable part of the certification process (e.g., informing the safety assessment processes referenced under precision transmission in robotics and aerospace), and its findings directly inform redundancy architecture decisions — a failure mode with unacceptably high severity and no adequate detection or design mitigation available may specifically drive the decision to add redundant actuators, sensors, or load paths rather than relying on a single-string design.
- FMEA is frequently complemented by **Fault Tree Analysis (FTA)**, a top-down technique starting from a specific undesired top-level event (e.g., "loss of flight control surface actuation") and working backward through Boolean logic to identify the combinations of underlying failures that could cause it — the two techniques are often used together, with FMEA identifying and cataloging individual failure modes and FTA analyzing how combinations of modes propagate to critical system-level events. [Unverified] The specific complementary use and integration of FMEA and FTA varies by industry standard and organizational practice and is typically governed by the applicable safety/reliability standard for the specific application domain.

### Common FMEA Pitfalls

**Key Points**

- Treating FMEA as a one-time, check-the-box compliance exercise rather than a living document updated as field failure data, design changes, and new condition-monitoring capability (per vibration analysis and condition monitoring and preventive/predictive maintenance strategies) become available undermines its value as an ongoing reliability-engineering tool.
- Inconsistent or overly subjective severity/occurrence/detection rating criteria across different engineers or teams can undermine the comparability of RPN values across an FMEA, or across multiple FMEAs within an organization — establishing and consistently applying a documented rating scale/anchor-point definition (rather than ad hoc numeric judgment) is generally considered best practice.
- Focusing exclusively on the RPN ranking while ignoring the severity-override principle (or ignoring failure modes with low occurrence/detection difficulty but catastrophic severity) can result in inadequate attention to genuinely high-consequence, safety-critical risks that a purely multiplicative ranking might under-prioritize if occurrence happens to be rated low based on limited historical data (which is common for genuinely novel or highly redundant designs that have not yet accumulated significant field failure history).

**Related Topics**

- Precision transmission failure modes (flexspline fatigue, bearing spalling, roller screw contact fatigue) as FMEA failure-mode inputs
- Preventive and predictive maintenance strategy selection informed by FMEA-identified occurrence and detection ratings
- Vibration analysis and condition monitoring as a detection-rating improvement mechanism
- Redundancy architecture decisions for safety-critical aerospace and robotic actuators
- Fault Tree Analysis (FTA) as a complementary top-down reliability analysis technique