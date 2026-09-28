## Servo System Performance Metrics


### Overview

Servo system performance metrics are the quantitative measures used to specify, evaluate, and compare closed-loop motion control performance, spanning positioning accuracy, dynamic response, and mechanical/thermal capability. This document consolidates and formalizes the performance concepts referenced throughout Closed-Loop Position Control, Closed-Loop Velocity and Torque Control, and Servo Loop Tuning into a structured set of standard metrics used in servo system specification and evaluation.

### Positioning Accuracy Metrics

**Key Points**

- **Accuracy**: the maximum deviation between commanded (target) position and actual achieved position across the full range of motion, typically specified as an absolute value (e.g., ±0.01 mm) and dependent on the feedback device resolution (per Feedback Devices for Servo Control), mechanical compliance/backlash, and calibration quality of the complete system.
- **Repeatability**: the variation in actual achieved position when commanded to return to the same target position multiple times, typically tighter than accuracy since repeatability is less sensitive to systematic calibration error and more directly reflects the feedback device's resolution and the mechanical system's consistency (backlash, compliance, thermal state) from cycle to cycle.
- **Resolution**: the smallest positional increment the system can command or measure, set by the feedback device's native resolution (per Feedback Devices for Servo Control) and any additional interpolation performed by the control electronics.
- These three metrics are related but distinct: a system can have fine resolution without correspondingly good accuracy (if systematic error sources like uncalibrated backlash or thermal drift dominate), and good repeatability does not guarantee good accuracy if a consistent offset (bias) is present.

### Diagram: Accuracy vs. Repeatability Distinction

```mermaid
flowchart TD
    A[Positioning Performance] --> B[Accuracy:<br/>Deviation from true commanded target]
    A --> C[Repeatability:<br/>Variation across repeated attempts<br/>at the same target]
    B --> D["Affected by: calibration,<br/>backlash, compliance,<br/>thermal drift"]
    C --> E["Affected by: feedback resolution,<br/>mechanical consistency,<br/>noise"]
    F["Good repeatability + poor accuracy<br/>= consistent bias/offset error"] -.-> B
    F -.-> C
```

### Dynamic Response Metrics

**Key Points**

- **Settling time**: as introduced under Closed-Loop Position Control, the time required for actual position to enter and remain within a specified tolerance band following a commanded move, a key metric for cycle-time-sensitive applications (pick-and-place, indexing operations) where faster settling directly translates to higher throughput.
- **Overshoot**: the maximum excursion of actual position beyond the commanded target before settling, expressed as an absolute value or percentage of the commanded move distance, relevant both for positioning accuracy during the transient and for mechanical stress/collision risk in applications with tight physical clearances.
- **Rise time**: the time required for the system's response to travel from a specified low percentage (e.g., 10%) to a specified high percentage (e.g., 90%) of the commanded step change, characterizing the speed of the initial dynamic response independent of settling behavior.
- **Bandwidth**: the frequency at which the closed-loop system's response to a sinusoidal command input has fallen to a specified level (commonly −3 dB) relative to its low-frequency response, directly reflecting the loop tuning achieved through the sequential process described under Servo Loop Tuning and fundamentally bounding how quickly the system can track rapidly changing commands.
- **Following (tracking) error**: as introduced under Closed-Loop Position Control, the instantaneous position error during dynamic motion (as distinct from settling error after motion completes), particularly critical in contouring and multi-axis coordinated motion applications where following error translates directly into path deviation.

### Diagram: Step Response Characterization

```mermaid
flowchart LR
    A["Step Command Applied"] --> B["Rise Time<br/>(10% to 90% of target)"]
    B --> C["Overshoot<br/>(peak exceeds target)"]
    C --> D["Settling Time<br/>(within tolerance band)"]
    D --> E["Steady-State Error<br/>(residual offset after settling)"]
```

### Diagram: Step Response Curve with Metrics Labeled (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">
<title>Servo Step Response Performance Metrics (svg_diagram)</title>
<line x1="40" y1="220" x2="470" y2="220" stroke="#333" stroke-width="1.5" />
<text x="200" y="245" font-size="12" fill="#333">Time</text>
<line x1="40" y1="90" x2="470" y2="90" stroke="#888" stroke-width="1" stroke-dasharray="4,3" />
<text x="400" y="82" font-size="11" fill="#888">Target</text>
<line x1="40" y1="80" x2="470" y2="80" stroke="#aaa" stroke-width="1" stroke-dasharray="2,2" />
<line x1="40" y1="100" x2="470" y2="100" stroke="#aaa" stroke-width="1" stroke-dasharray="2,2" />
<text x="400" y="112" font-size="10" fill="#aaa">Tolerance Band</text>
<path d="M 40 220 C 100 140, 130 55, 160 55 C 190 55, 200 100, 220 100 C 240 100, 250 85, 270 85 C 290 85, 300 92, 320 92 C 340 92, 350 90, 470 90" stroke="#c0392b" stroke-width="3" fill="none" />
<circle cx="160" cy="55" r="4" fill="#333" />
<text x="165" y="50" font-size="11" fill="#333">Peak (Overshoot)</text>
<circle cx="320" cy="92" r="4" fill="#333" />
<text x="325" y="115" font-size="11" fill="#333">Settled</text>
</svg>

### Torque and Speed Capability Metrics

**Key Points**

- **Continuous torque/speed rating**: the maximum torque and speed combination sustainable indefinitely without exceeding thermal limits, typically bounded by winding temperature rise, and representing the standard operating envelope for sustained-duty applications.
- **Peak (intermittent) torque/speed rating**: the higher torque and speed capability achievable for short durations (limited by thermal time constant and current limits rather than steady-state thermal equilibrium), relevant to acceleration/deceleration transients and short-duration overload conditions.
- **Torque-speed envelope (capability curve)**: a graphical representation combining continuous and peak ratings across the full speed range, directly analogous in purpose to the induction motor torque-slip curve discussed under Slip and Torque-Speed Curves and the PMSM field-weakening operating regions discussed under Permanent Magnet Synchronous Motors, here characterizing the complete servo motor/drive combination's usable operating region.
- **Duty cycle**: the ratio of on-time to total cycle time for a given load profile, used together with the torque-speed envelope to verify that a specific application's actual load/motion profile remains within the motor and drive's sustainable thermal and current limits over a full operating cycle (a standard motor sizing verification step, sometimes formalized via an RMS torque calculation over the duty cycle).

### Torque Ripple and Smoothness Metrics

**Key Points**

- **Torque ripple**: as developed in detail under Cogging Torque and Torque Ripple, expressed typically as a percentage of rated torque (peak-to-peak), quantifying the combined cogging and current-dependent torque variation present during operation — directly relevant to velocity smoothness and, in position-critical applications, to fine positioning accuracy at very low commanded speeds.
- **Velocity ripple**: the resulting speed variation caused by torque ripple acting against system inertia, often a more directly measurable and application-relevant metric than torque ripple itself, particularly in applications sensitive to speed uniformity (optical scanning, precision machining surface finish).
- These smoothness-related metrics interact directly with the mitigation techniques discussed under Cogging Torque and Torque Ripple (machine design) and Trapezoidal and Sinusoidal Commutation / Field-Oriented Control Basics (drive control strategy), making them a useful quantitative benchmark for evaluating the effectiveness of a given mitigation approach.

### Stiffness and Disturbance Rejection Metrics

**Key Points**

- **Servo stiffness**: the ratio of applied external disturbance torque to the resulting steady-state position deviation, directly related to position loop proportional gain (per Servo Loop Tuning) and a key metric for applications where external forces (cutting forces in machining, contact forces in assembly) must not significantly displace the commanded position.
- **Disturbance rejection bandwidth**: the frequency range over which the closed-loop system effectively rejects external torque disturbances, distinct from but related to the general closed-loop bandwidth metric discussed above, and directly shaped by the velocity and position loop tuning developed under Servo Loop Tuning.

### Comparison Table: Metric Categories and Primary Drivers

| Metric Category | Primary Metrics | Primarily Determined By |
| --- | --- | --- |
| Positioning accuracy | Accuracy, repeatability, resolution | Feedback device resolution, mechanical compliance/backlash, calibration |
| Dynamic response | Rise time, overshoot, settling time, bandwidth, following error | Loop tuning (per Servo Loop Tuning), system inertia, mechanical resonance |
| Torque/speed capability | Continuous/peak torque and speed, torque-speed envelope, duty cycle | Motor thermal design, winding current rating, drive power stage rating |
| Smoothness | Torque ripple, velocity ripple | Motor magnetic design (per Cogging Torque and Torque Ripple), commutation strategy |
| Stiffness | Servo stiffness, disturbance rejection bandwidth | Position/velocity loop gain (per Servo Loop Tuning) |

### Application Guidance

**Key Points**

- Specify **accuracy and repeatability** requirements based on the application's actual functional need (e.g., final part tolerance in machining, placement tolerance in assembly), recognizing that repeatability is generally the tighter and more directly loop-tuning-relevant of the two metrics.
- Specify **settling time and bandwidth** requirements based on required cycle time or command-tracking speed, verifying achievable values against the sequential loop tuning limits discussed under Servo Loop Tuning rather than assuming arbitrary performance is achievable regardless of mechanical configuration.
- Verify motor and drive sizing against the full **torque-speed envelope and duty cycle** for the actual application motion profile, not merely against peak instantaneous torque or speed values in isolation, to avoid undersizing for sustained thermal conditions.
- Evaluate **torque ripple and velocity ripple** specifications specifically for applications sensitive to motion smoothness (optical, machining surface finish, sensitive payloads), cross-referencing the mitigation techniques discussed under Cogging Torque and Torque Ripple where specifications are not met by default motor/drive selection.
- Consider **servo stiffness** requirements explicitly for applications subject to significant external disturbance forces, since stiffness is a direct consequence of loop tuning choices rather than an independently specifiable motor characteristic.

**Related Topics**

- Closed-Loop Position Control
- Closed-Loop Velocity and Torque Control
- Servo Loop Tuning
- Feedback Devices for Servo Control
- Cogging Torque and Torque Ripple
- Slip and Torque-Speed Curves
- Servo Amplifiers and Drives