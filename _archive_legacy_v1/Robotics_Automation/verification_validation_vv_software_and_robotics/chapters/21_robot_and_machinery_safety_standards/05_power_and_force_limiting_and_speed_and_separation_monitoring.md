## Power and Force Limiting and Speed and Separation Monitoring


### Definition and Purpose

Power and Force Limiting (PFL) and Speed and Separation Monitoring (SSM) are the two technically detailed collaborative operation methods defined at a conceptual level in ISO 10218-1/-2 and specified with quantitative rigor in ISO/TS 15066, representing the two fundamentally different engineering strategies for permitting a robot and a human to occupy overlapping or shared workspace without full perimeter safeguarding. PFL achieves safety by ensuring that any contact which does occur — intentional or incidental — cannot exceed biomechanically acceptable force/pressure thresholds. SSM achieves safety by preventing contact altogether, dynamically maintaining a calculated minimum separation distance between robot and human through continuous monitoring and speed adjustment. Understanding these as distinct, complementary strategies — rather than variations of a single approach — is essential to designing, verifying, and validating collaborative robot applications correctly.

### Position in the Standards and V&V Framework

$$\text{ISO 12100} \rightarrow \text{ISO 10218-1/-2 (defines 4 collaborative methods)} \rightarrow \text{ISO/TS 15066 (quantifies PFL and SSM)} \rightarrow \text{HIL/RIL Verification}$$

Both methods are safety-related control functions in the sense of ISO 13849 — their correct operation depends on the reliability of sensing, computation, and actuation subsystems — making them natural, high-value targets for the Hardware-in-the-Loop (HIL) fault injection and Robot-in-the-Loop (RIL) validation methodologies covered elsewhere in this curriculum.

### Comparative Overview

```mermaid
flowchart TD
    START["Collaborative Task Requires<br/>Shared Human-Robot Workspace"] --> CHOICE{"Contact Acceptable<br/>or to be Avoided?"}
    CHOICE -->|"Avoid contact,<br/>maintain productivity via<br/>dynamic distance"| SSM["Speed and Separation<br/>Monitoring (SSM)"]
    CHOICE -->|"Contact is intended<br/>or tolerable if limited"| PFL["Power and Force<br/>Limiting (PFL)"]
    SSM --> SSMREQ["Requires: reliable human<br/>detection, real-time distance<br/>calculation, speed scaling"]
    PFL --> PFLREQ["Requires: inherent design<br/>or active control limiting<br/>contact force/pressure"]
```

| Aspect | Speed and Separation Monitoring | Power and Force Limiting |
| --- | --- | --- |
| Core strategy | Prevent contact via dynamic distance maintenance | Permit contact within biomechanical limits |
| Sensing dependency | High — relies on continuous, accurate human/robot position sensing | Lower for passive PFL designs; higher if active force control is used |
| Typical robot speed | Can be higher when separation is large | Generally lower throughout, since contact is always possible |
| Typical application fit | Tasks requiring higher-speed robot motion with intermittent human presence | Tasks requiring sustained close proximity or direct physical interaction |
| Primary verification focus | Sensing accuracy, distance calculation correctness, speed-scaling response time | Measured contact force/pressure against body-region-specific limits |

### Speed and Separation Monitoring (SSM) — Detailed Mechanics

#### Protective Separation Distance

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

- $S_h$: distance the human could cover moving toward the robot during system response time, based on a specified assumed approach speed.
- $S_r$: distance the robot travels during its own detection-to-reaction interval before beginning to slow or stop.
- $S_s$: additional robot travel distance during the active stopping/deceleration process.
- $C$: intrusion distance — margin accounting for a body part potentially reaching further into a sensing zone than the sensor's detection boundary implies before a response is triggered.
- $Z_d$, $Z_r$: position uncertainty allowances for the human-detection sensing system and the robot's own position-measurement system, respectively.

Robot speed is continuously scaled as a function of currently measured separation relative to $S_p$: at separations at or above $S_p$, the robot may operate at its nominal task speed; as separation decreases, speed is reduced; if separation falls below the minimum required protective distance, the robot must execute a protective stop.

#### SSM System Architecture

```mermaid
flowchart LR
    subgraph SENSE["Human Detection (svg_diagram)"]
        LIDAR["Safety-Rated LIDAR / Scanner"]
        VISION["3D Vision / Depth Camera"]
    end
    subgraph CALC["Real-Time Calculation (svg_diagram)"]
        DIST["Separation Distance Estimation"]
        SPCALC["Protective Distance (Sp) Comparison"]
    end
    subgraph RESP["Robot Response (svg_diagram)"]
        SCALE["Speed Scaling Function"]
        STOP["Protective Stop Function"]
    end
    LIDAR --> DIST
    VISION --> DIST
    DIST --> SPCALC
    SPCALC -->|"separation >= Sp"| SCALE
    SPCALC -->|"separation < Sp"| STOP
```

#### Key SSM Verification Targets

- **Sensing system accuracy and latency:** The detection system's actual measurement uncertainty must be confirmed to be no worse than the $Z_d$ value assumed in the protective distance calculation — an inaccurate or optimistic sensing accuracy assumption directly undermines the entire safety margin.
- **Robot stopping performance:** The actual measured stopping distance and reaction time at various speeds and payloads must be verified (often at HIL and physical bench level) to match or be more conservative than the $S_r$/$S_s$ values used in the design calculation.
- **Dynamic response under fault conditions:** HIL fault injection can verify that sensor dropout, degraded detection confidence, or communication delay in the sensing chain results in a conservative (fail-safe) response — such as an immediate protective stop — rather than continued operation on stale or invalid distance data.
- **RIL scenario testing:** Scripted virtual or supervised real human trajectories at varying approach speeds and angles verify that the implemented system's actual speed-scaling and stopping behavior correctly maintains the calculated protective distance under realistic dynamic conditions.

### Power and Force Limiting (PFL) — Detailed Mechanics

#### Contact Classification

- **Quasi-static (clamping) contact:** Contact where a body part could become trapped between the robot and a rigid surface, unable to withdraw — subject to the most conservative force/pressure limits given the absence of an escape mechanism.
- **Transient (free) contact:** Brief, unconstrained contact where the body part remains free to move away — subject to comparatively higher permissible limits, reflecting shorter contact duration and the possibility of natural recoil/withdrawal.

#### Biomechanical Limit Application

ISO/TS 15066 provides threshold force (N) and pressure (N/cm²) values differentiated by body region, reflecting the substantially different injury tolerance across regions (e.g., the skull and face tolerate far less force/pressure before injury than the forearm or hand). [Unverified] The specific tabulated numerical values for each body region and contact type are defined in the current edition of the standard and should be referenced directly, since these figures are periodically reviewed and revised as biomechanical understanding evolves.

#### Achieving PFL Through Design vs. Active Control

| Approach | Mechanism | Verification Emphasis |
| --- | --- | --- |
| Passive/inherent PFL | Mechanical design limits (low mass, compliant/rounded surfaces, inherently limited actuator force/torque) | Physical measurement under worst-case mechanical configuration; less dependent on control-system correctness |
| Active PFL | Force/torque sensing with real-time control limiting applied force | Requires verification of both mechanical behavior AND the safety-related control function's correctness, fault detection, and response time (per ISO 13849), since a sensing or control fault could otherwise permit excessive force undetected |

[Inference] Passive/inherent PFL designs are generally considered to offer a more robust safety argument than active PFL, consistent with the ISO 12100 three-step hierarchy's preference for inherently safe design over measures depending on a control system's continued correct function — though active PFL may be necessary where the task or payload requirements cannot be met through passive design alone.

#### PFL Verification Methodology

Physical verification typically employs standardized surrogate test devices — instrumented impact and clamping test rigs calibrated to measure force and pressure at contact — applied under worst-case operating conditions (maximum payload, maximum speed, worst-case end-effector geometry) for each relevant body region and contact scenario identified in the application-specific risk assessment.

$$F_{measured} \leq F_{limit}(\text{body region, contact type})$$



$$P_{measured} \leq P_{limit}(\text{body region, contact type})$$

Both force and pressure criteria must be satisfied simultaneously, since a given force applied over a smaller contact area can produce unacceptable pressure even where the force alone would be within limits — making end-effector geometry (contact area, edge sharpness) a direct safety-relevant design parameter, not merely a task-performance consideration.

### Combined and Hybrid Applications

Many real collaborative applications combine both methods across different phases of a task: for example, a robot may operate at higher speed under SSM while no human is nearby, transition to a reduced-speed PFL-compliant mode as a human approaches for a hand-over or close-proximity operation, and revert to SSM once the interaction concludes. Verifying such hybrid behavior requires confirming not only each method's individual correctness but also the correctness of the transition logic between modes — an additional software/control verification target distinct from either method's standalone requirements.

```mermaid
flowchart LR
    A["Human Distant:<br/>SSM Mode, Higher Speed"] -->|"human approaches,<br/>separation decreases"| B["Transition Logic:<br/>Mode Switch Decision"]
    B --> C["Human Proximate:<br/>PFL Mode, Force-Limited"]
    C -->|"human departs"| B
    B --> A
```

### Example: Verification Test Matrix (Conceptual)

| Test ID | Method | Scenario | Pass Criterion |
| --- | --- | --- | --- |
| SSM-001 | SSM | Human approaches at nominal walking speed from front | Robot speed scales per calculated Sp; stops before violation |
| SSM-014 | SSM | Simulated LIDAR sensor dropout during approach | Immediate protective stop within required detection time |
| PFL-007 | PFL | Transient contact, forearm, max payload/speed | Measured force/pressure within tabulated limits |
| PFL-019 | PFL | Quasi-static clamping scenario, hand | Measured force/pressure within quasi-static limits |
| HYB-003 | Hybrid | SSM-to-PFL mode transition during hand-over task | Correct, timely mode switch; no unsafe intermediate state |

### Advantages

- Together, SSM and PFL provide complementary strategies covering the full range of collaborative task requirements — from higher-speed operation with intermittent human presence to sustained close-contact interaction — rather than forcing every application into a single safety paradigm.
- The quantitative, formula-based nature of both methods (protective distance calculation for SSM, tabulated biomechanical limits for PFL) provides objective, testable acceptance criteria directly usable by HIL and RIL verification campaigns.
- Passive/inherent PFL design approaches align with the ISO 12100 preference for risk reduction methods that do not depend on continued correct function of an active control system.
- Explicit differentiation between quasi-static and transient contact, and between body regions, reflects a more physiologically grounded safety model than a single uniform threshold.

### Limitations

- SSM's conservative, additive protective distance formula can result in larger separation distances than strictly necessary for some applications, potentially constraining achievable productivity in space-limited cells.
- Active PFL introduces additional verification burden (safety-related control function correctness, fault detection) beyond what passive/inherent PFL designs require, and a fault in the active sensing/control chain could otherwise permit excessive force undetected if not properly verified.
- Both methods require task-, payload-, and speed-specific verification; results are not automatically transferable to a different configuration, requiring re-verification whenever these parameters change materially.
- Hybrid applications combining both methods introduce transition-logic correctness as an additional verification dimension not present when either method is used in isolation. [Unverified] The specific complexity and failure-mode risk introduced by mode-transition logic varies by implementation and is not governed by a single universal figure.

### Related Standards and Practices

- **ISO/TS 15066:** The primary source of the detailed technical formulas, tables, and requirements for both SSM and PFL.
- **ISO 10218-1 / ISO 10218-2:** Define the broader collaborative operation concept within which SSM and PFL are two of four recognized methods.
- **ISO 13849:** Provides the performance level methodology for verifying the safety-related control functions implementing both SSM's distance monitoring and active PFL's force control.
- **Fault Injection in HIL Environments and Robot-in-the-Loop Testing:** Provide the practical V&V methods for confirming SSM and PFL implementation correctness against their respective quantitative acceptance criteria.

**Next Steps**

- ISO/TS 15066 Collaborative Robot Requirements
- ISO 10218-1 and ISO 10218-2 Industrial Robot Safety
- ISO 13849 Safety-Related Parts of Control Systems (Performance Level)
- Fault Injection in HIL Environments
- Vehicle-in-the-Loop and Robot-in-the-Loop Testing
- Sensor and Actuator Emulation
- Failure Mode, Effects, and Diagnostic Coverage Analysis (FMEDA)