## ISO/TS 15066 Collaborative Robot Requirements

### Definition and Purpose

ISO/TS 15066 ("Robots and robotic devices — Collaborative robots") is a technical specification that supplements ISO 10218-1 and ISO 10218-2 by providing the detailed, quantitative technical requirements needed to implement safe human-robot collaboration — requirements that ISO 10218 identifies at a conceptual level (defining four collaborative operation methods) but does not itself fully specify numerically. Where ISO 12100 provides the general risk assessment methodology and ISO 10218 applies it to industrial robots broadly, ISO/TS 15066 addresses the specific, harder technical problem of collaborative applications: how close a human and a robot may safely operate, how fast the robot may move at a given separation distance, and how much force or pressure a robot may exert on human tissue without causing unacceptable injury risk.

Within a broader V&V program, ISO/TS 15066's quantitative thresholds are precisely the acceptance criteria against which Hardware-in-the-Loop (HIL) fault injection of speed-and-separation-monitoring functions, and Robot-in-the-Loop (RIL) validation using virtual or real human trajectories, must be measured — it converts an abstract collaborative-safety requirement into a testable numerical specification.

### Position in the Standards Hierarchy

$$\text{ISO 12100 (general risk assessment)} \rightarrow \text{ISO 10218-1/-2 (industrial robot safety, defines 4 collaborative methods)} \rightarrow \text{ISO/TS 15066 (quantifies 2 of those methods in detail)}$$

ISO/TS 15066 does not replace or duplicate ISO 10218; it is a companion document specifically elaborating the technical detail behind two of ISO 10218's four collaborative operation methods — **speed and separation monitoring (SSM)** and **power and force limiting (PFL)** — while also providing supplementary guidance on hand guiding and safety-rated monitored stop as applied to collaborative contexts.

### The Four Collaborative Operation Methods (Context from ISO 10218)

| Method | ISO/TS 15066 Level of Detail Provided |
| --- | --- |
| Safety-rated monitored stop | Brief supplementary guidance |
| Hand guiding | Brief supplementary guidance, emphasis on hand-guiding device design |
| Speed and separation monitoring (SSM) | Detailed protective separation distance calculation methodology |
| Power and force limiting (PFL) | Detailed biomechanical force/pressure limit tables by body region |

### Speed and Separation Monitoring (SSM)

SSM allows a robot to continue moving — rather than stopping entirely — as long as a calculated protective separation distance is maintained between the robot and any human in the collaborative workspace, with robot speed reduced as separation decreases.

#### Protective Separation Distance Formula

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

Where:

- $S_h$ = distance the human could travel toward the robot during the system's response time, based on a specified human approach speed
- $S_r$ = distance the robot could travel during its own reaction/stopping time before motion is halted or slowed
- $S_s$ = additional distance the robot travels during the stopping process itself (stopping distance component)
- $C$ = intrusion distance, accounting for the possibility that a body part could reach further into the sensing zone than initially detected before the sensing system reacts
- $Z_d$, $Z_r$ = position uncertainty terms for the human detection system and the robot position measurement system, respectively, accounting for measurement/sensing error

[Inference] The formula's structure — summing independent worst-case distance contributions rather than relying on a single combined estimate — reflects a conservative design philosophy in which each contributing uncertainty or delay is treated additively rather than assumed to partially cancel, a common and generally understood approach in safety-critical distance/timing margin calculations where underestimating combined risk is considered less acceptable than a more conservative (larger) resulting separation distance.

#### Dynamic Speed Scaling

As the measured separation distance decreases toward $S_p$, the robot's permitted speed is reduced accordingly, and if separation falls below the calculated protective distance, the robot must stop; once separation increases again, motion may resume — this is the mechanism by which SSM allows continuous, productive robot operation in a shared space rather than requiring a full stop whenever any human presence is detected.

#### Verification Requirements for SSM

- The human and robot detection/sensing systems (vision, LIDAR, safety-rated scanners) must achieve a documented, verified accuracy sufficient to support the $Z_d$ and $Z_r$ uncertainty terms used in the calculation.
- The robot's actual measured stopping distance and response time (as verified through the safety function testing discussed under ISO 10218) must be confirmed to match or be more conservative than the values used in the $S_r$ and $S_s$ terms.
- RIL testing with scripted virtual or supervised real human trajectories provides the practical means of confirming that the implemented SSM function correctly maintains the calculated protective separation distance under realistic dynamic conditions.

### Power and Force Limiting (PFL)

PFL allows intentional or incidental physical contact between a robot and a human, provided the robot's inherent design or active control limits the force and pressure transmitted to biomechanically acceptable thresholds, distinguishing between transient (quasi-static, sustained contact/clamping) and transient (dynamic, brief impact) contact scenarios, which carry different acceptable thresholds.

#### Biomechanical Limit Values

ISO/TS 15066 provides tables of maximum permissible force (N) and pressure (N/cm²) values, differentiated by specific body region (e.g., skull/forehead, face, neck, back/shoulders, chest, abdomen, pelvis, upper/lower arm, hand/finger), reflecting the significantly different injury tolerance of different body regions — a finger can tolerate substantially higher localized pressure before injury than the neck or face, for example.

| Body Region Category (Illustrative) | Relative Sensitivity |
| --- | --- |
| Skull/forehead, face | Highest sensitivity — lowest force/pressure limits |
| Neck | Very high sensitivity |
| Chest, abdomen, back | Moderate sensitivity |
| Upper arm, forearm | Lower sensitivity |
| Hand, fingers | Comparatively higher tolerance, though still limited |

[Unverified] Specific numerical force and pressure values for each body region are defined in the standard's tables and are periodically reviewed/revised as biomechanical research evolves; a program applying PFL must reference the current edition's specific tabulated values directly rather than relying on approximate figures, since precision here directly affects injury risk assessment validity.

#### Transient vs. Quasi-Static Contact

- **Quasi-static contact:** Sustained contact where a body part could be trapped or clamped between the robot and a fixed or moving object — subject to the more conservative (lower) force/pressure limits, since escape or relief is not possible.
- **Transient contact:** Brief, unconstrained contact (e.g., a momentary collision) where the body part can move away freely — subject to somewhat higher permissible force/pressure limits, reflecting the shorter duration and lower injury risk of a free, non-trapping impact.

#### Verification Requirements for PFL

- Actual measured contact force and pressure at the robot's end-effector or body, under worst-case speed and payload conditions, must be verified (typically through instrumented physical testing using calibrated force/pressure measurement devices, often standardized surrogate impact/clamping test rigs) against the applicable tabulated limits for each relevant body region and contact type.
- Where the robot relies on active force/torque sensing and control (rather than purely passive mechanical compliance) to achieve the required limits, the underlying safety-related control function must itself be verified to the appropriate performance level per ISO 13849, and its fault-detection behavior confirmed through HIL fault injection (e.g., simulating a force-sensor fault to verify the system responds safely rather than continuing to apply excessive force undetected).

### Task-Specific Risk Assessment Requirement

ISO/TS 15066 emphasizes that collaborative operation safety cannot be certified for a robot in isolation; the applicable limits and required verification depend on the specific task, end-effector, payload, and workspace configuration — directly extending the ISO 10218-2 requirement that the system integrator perform an application-specific risk assessment, now with the added technical precision that ISO/TS 15066's quantitative thresholds provide as concrete acceptance criteria for that assessment.

```mermaid
flowchart TD
    RA["Application-Specific Risk Assessment<br/>(per ISO 10218-2 / ISO 12100)"] --> METHOD["Select Collaborative Method(s)"]
    METHOD --> SSM["Speed & Separation Monitoring:<br/>Calculate Sp, verify sensing accuracy"]
    METHOD --> PFL["Power & Force Limiting:<br/>Identify contact scenarios,<br/>verify against body-region limits"]
    SSM --> VERIFY["Physical/RIL Verification"]
    PFL --> VERIFY
    VERIFY --> RESIDUAL["Document Residual Risk"]
```

### Example: PFL Verification Test Record (Conceptual)

| Field | Example Content |
| --- | --- |
| Contact scenario | End-effector transient contact with operator's forearm during reach |
| Contact type | Transient (unconstrained) |
| Body region | Forearm |
| Measured peak force | Within applicable tabulated limit |
| Measured peak pressure | Within applicable tabulated limit |
| Test conditions | Maximum rated payload, maximum operating speed for this task |
| Verdict | Pass — documented in application-specific risk assessment |

### Advantages

- Converts ISO 10218's conceptual collaborative operation methods into concrete, numerically verifiable acceptance criteria, enabling objective pass/fail testing rather than subjective safety judgment.
- Differentiated biomechanical limits by body region and contact type reflect a more physiologically realistic safety model than a single uniform force/pressure threshold would provide.
- The additive, conservative structure of the SSM protective separation distance formula provides a transparent, auditable calculation directly traceable to specific system parameters (sensing accuracy, stopping performance).
- Directly supports the RIL and HIL verification methods described elsewhere in this curriculum by providing the specific numerical targets those test campaigns are designed to confirm.

### Limitations

- Biomechanical limit values, while grounded in available injury research, carry inherent scientific uncertainty and are subject to periodic revision as understanding evolves; a design verified against one edition's tables should be reconfirmed if a subsequent revision changes applicable thresholds.
- The protective separation distance formula's conservative, additive structure can result in larger-than-strictly-necessary separation distances for some applications, potentially limiting the practical productivity benefit of collaborative operation in space-constrained cells — a recognized trade-off between conservatism and application feasibility. [Inference] This tension is generally understood as an inherent trade-off in safety margin design rather than a flaw specific to this standard, since any sufficiently conservative safety formula will tend to constrain achievable performance to some degree.
- PFL verification requires task-, payload-, and speed-specific physical testing; a robot verified as PFL-compliant for one task configuration is not automatically compliant for a different payload or speed configuration, requiring re-verification whenever these parameters change materially.
- As a Technical Specification (TS) rather than a full International Standard (IS) at time of original publication, [Unverified] its formal certification/regulatory status and any subsequent revision to full standard status should be confirmed against current publication records, since document status designations can change over time.

### Related Standards and Practices

- **ISO 10218-1 / ISO 10218-2:** Define the four collaborative operation methods that ISO/TS 15066 elaborates in quantitative technical detail for SSM and PFL specifically.
- **ISO 12100:** Provides the underlying general risk assessment methodology within which the ISO/TS 15066 application-specific assessment is conducted.
- **ISO 13849:** Provides the performance level methodology for verifying the safety-related control functions (force/torque sensing and control, separation distance monitoring) that implement SSM and PFL.
- **Fault Injection in HIL Environments and Robot-in-the-Loop Testing:** Provide the practical test methods for verifying SSM sensing/response behavior and PFL force/pressure compliance against ISO/TS 15066's quantitative thresholds.

**Next Steps**

- ISO 10218-1 and ISO 10218-2 Industrial Robot Safety
- ISO 12100 Risk Assessment for Machinery
- ISO 13849 Safety-Related Parts of Control Systems (Performance Level)
- Fault Injection in HIL Environments
- Vehicle-in-the-Loop and Robot-in-the-Loop Testing
- Ethical and Safety Protocols for Physical Testing
- Failure Mode, Effects, and Diagnostic Coverage Analysis (FMEDA)