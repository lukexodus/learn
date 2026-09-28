## Safety-Rated Sensors for Industrial Robotics

### Overview

Safety-rated sensors are sensing devices specifically designed, tested, and certified to perform a defined safety function with a quantified, certified level of reliability, as required by functional safety standards such as IEC 61508 and ISO 13849-1. They are distinguished from standard-grade sensors used for process control or general perception by their certified failure-rate data, defined architectural properties, and often by physical design features (redundant internal channels, specific output signaling) intended to satisfy a target Performance Level (PL) or Safety Integrity Level (SIL). This item addresses the sensor technologies, certification characteristics, and integration practices specific to safety-rated sensing in industrial robotics.

### Safety-Rated vs. Standard-Grade Sensors

| Characteristic | Standard-Grade Sensor | Safety-Rated Sensor |
| --- | --- | --- |
| Failure rate data | Typically not certified/published in safety-relevant form | Certified MTTF$_d$, PFH$_D$, or SIL claim provided by manufacturer |
| Internal architecture | Single internal sensing/output channel typical | Often dual-channel internal architecture with cross-monitoring |
| Output signaling | Standard analog/digital output | Often dedicated safety outputs (e.g., OSSD — Output Signal Switching Device pairs) |
| Certification | General product compliance (e.g., CE marking for EMC/general safety) | Explicit functional safety certification (e.g., TÜV-certified to a stated PL/SIL) |
| Intended use | General sensing, process feedback, perception | Safety function only — hazard prevention, not a substitute for process sensing |
| Cost | Generally lower | Generally higher, reflecting certification and architecture overhead |

**Critical distinction**: A safety-rated sensor is not simply a "more accurate" or "more robust" version of a standard sensor — it is certified for a specific, defined safety function under specific conditions, and using a safety-rated sensor outside its certified application or wiring configuration does not automatically confer the certified safety rating to the overall system.

### Common Safety-Rated Sensor Technologies in Industrial Robotics

#### Safety Light Curtains and Light Grids

Optoelectronic devices using an array of infrared emitter/receiver pairs to detect an object (such as a human limb or body) interrupting a defined detection plane, commonly used to guard access to a robotic work cell.

- **Resolution classes**: Defined by minimum detectable object size (e.g., finger-detection resolution vs. hand-detection vs. body-detection light curtains), directly determining the minimum safe distance calculation from the hazard.
- **Muting and blanking**: Certified functionality allowing temporary, controlled suppression of specific detection zones (muting) for permitted material pass-through, or permanent exclusion of a fixed obstruction (blanking) — both require certified configuration to avoid defeating the safety function.

#### Safety Laser Scanners

2D LiDAR-based devices certified to detect intrusion into one or more configurable protective zones around a hazard area, widely used for area guarding around mobile robots (AGVs/AMRs) and stationary robotic cells.

- **Configurable protective and warning zones**: Typically support multiple simultaneously monitored zone sets, often switched dynamically based on robot state (e.g., a larger protective zone at higher travel speed, a reduced zone when stationary or moving slowly) — a capability directly relevant to the confidence-based operating envelope adjustment.
- **Response time certification**: The scanner's certified response time (time from object detection to safety output state change) is a critical input to minimum safe distance calculations, since it directly determines how much stopping distance margin must be designed into the protective zone boundary.

#### Safety-Rated Pressure-Sensitive Mats and Edges

Mechanical or resistive sensing devices that detect physical contact/pressure, certified for use in presence-sensing or contact-detection safety functions, commonly used at robot cell floor perimeters (safety mats) or on mobile robot bumpers (safety edges).

#### Safety-Rated Encoders and Speed/Position Monitoring

Certified encoders or encoder-plus-logic combinations used to implement safety functions such as Safely Limited Speed (SLS) or Safe Direction (SDI) as defined in machine safety standards (e.g., IEC 61800-5-2 for drive-based safety functions), often implemented with dual-channel redundant encoder architecture to achieve Category 3/4 fault tolerance.

#### Safety-Rated Interlock Switches and Sensors

Devices verifying the closed/locked state of a guard or barrier, ranging from simple mechanical interlocks to non-contact RFID-coded safety switches resistant to simple defeat methods (e.g., resistant to substitution with a magnet or similar bypass object), certified for use in guard-monitoring safety functions.

### Safety Output Architectures: OSSDs

Many safety-rated sensors (particularly light curtains and safety laser scanners) use **Output Signal Switching Devices (OSSDs)** — typically a pair of redundant, cross-monitored digital outputs — rather than a standard single analog or digital signal.

```mermaid
flowchart LR
    A[Sensing element - dual channel] --> B[Internal cross-monitoring logic]
    B --> C[OSSD Output 1]
    B --> D[OSSD Output 2]
    C --> E[Safety logic relay / safety PLC]
    D --> E
    E --> F{Both OSSDs agree - safe state?}
    F -- Yes, clear --> G[Permit hazardous motion]
    F -- Discrepancy or object detected --> H[Force safe stop]
```

The dual-channel OSSD architecture, combined with internal cross-monitoring between the two channels, is a core structural mechanism by which such sensors achieve their certified Category (per ISO 13849-1) and corresponding PL — a discrepancy between the two OSSD channels is itself treated as a fault condition, forcing a safe-state output regardless of what either individual channel reports.

### Safety-Rated Sensor Certification Data

A safety-rated sensor's datasheet typically publishes specific certified reliability figures required for system-level PL/SIL calculation, distinct from the general accuracy/precision specifications found on a standard sensor datasheet:

| Certified Parameter | Meaning |
| --- | --- |
| PFH$_D$ | Probability of dangerous failure per hour |
| MTTF$_d$ | Mean time to dangerous failure |
| Category | ISO 13849-1 structural category achieved by the device's internal architecture |
| PL / PL$_r$ | Achieved Performance Level (and the required PL for the intended application, if stated by the integrator) |
| Response time | Certified maximum time from detection event to safety output state change |
| DC (Diagnostic Coverage) | Proportion of internal dangerous faults detected by the device's own self-monitoring |

These figures feed directly into the system-level PL determination methodology described under Functional Safety Standards, alongside the reliability data of the safety logic solver and final actuating element (e.g., a safety-rated contactor or drive) in the complete safety function chain.

### System-Level Integration: The Full Safety Function Chain

A certified sensor alone does not constitute a certified safety function — the sensor is one link in a chain that also includes the logic solver and the final actuating element, and the overall achieved PL/SIL is a function of all links combined, not just the sensor.

```mermaid
flowchart LR
    A[Safety-rated sensor<br/>e.g., laser scanner] --> B[Safety logic solver<br/>e.g., safety PLC or relay]
    B --> C[Final actuating element<br/>e.g., safety contactor, safe torque off]
    A -.PFH_D sensor.-> D[System PFH_D calculation]
    B -.PFH_D logic.-> D
    C -.PFH_D actuator.-> D
    D --> E[Achieved system PL / SIL]
```

**Example**: A safety laser scanner certified to PL e cannot deliver an overall PL e safety function if paired with a non-safety-rated standard PLC as the logic solver and a standard (non-safety) motor contactor as the final actuator — the overall achieved PL is constrained by the weakest certified link in the chain, following the combination methodology defined in the applicable standard (ISO 13849-1 Annex or the equivalent IEC 61508 system-level calculation).

### Common Integration Pitfalls

- **Defeating certification through improper wiring**: Bypassing or hard-wiring around OSSD outputs (e.g., to simplify commissioning or work around nuisance trips) invalidates the certified safety function, since the certification applies only to the device used within its specified wiring and configuration parameters.
- **Muting/blanking misconfiguration**: Incorrectly configured muting functions on a light curtain (e.g., muting windows left open longer than the material pass-through actually requires) can create an exploitable gap in the safety function that the certification does not cover once misconfigured.
- **Ignoring minimum safe distance calculations**: Using a safety-rated sensor's certified response time without correctly calculating the required minimum safe distance (accounting for approach speed, stopping time, and sensor resolution) can result in a certified sensor being physically positioned too close to the hazard to provide effective protection, even though the sensor itself functions exactly as certified.
- **Treating a safety-rated sensor as sufficient for general perception**: A safety-rated presence-sensing device is certified for its specific binary or zone-based safety function, not for the general-purpose perception, mapping, or object classification tasks that a standard-grade sensor (even of similar underlying technology, e.g., LiDAR) might be used for elsewhere in the same system — the two roles typically require separate sensors, or a single sensor formally certified and configured for both purposes.
- **Environmental rating gaps**: A safety-rated sensor's IP rating and environmental certification (see Environmental Robustness and IP Rating Considerations) must independently match the deployment environment — functional safety certification and ingress protection rating are separate certifications, and neither substitutes for the other.

### Worked Example: Safety Laser Scanner Area Guarding for a Mobile Robot

**Scenario**: An AMR operating in a shared human-robot warehouse environment requires a certified safety function to stop the robot before contact with a person in its path.

**Implementation**:

1. A safety-rated 2D laser scanner, certified to PL d/Category 3, is mounted at the robot's front, providing a configurable protective field.
2. The scanner's protective field size is dynamically switched based on the robot's current commanded speed — a larger field at higher speed, following the minimum safe distance calculation incorporating the scanner's certified response time and the robot's certified stopping distance at each speed.
3. The scanner's OSSD outputs feed directly into a safety-rated motion controller (not a standard motion controller), which is certified to bring the robot to a safe stop independent of the main navigation/autonomy software stack.
4. The safety stop function operates independently of (and takes priority over) the robot's primary perception and planning stack — a deliberate architectural separation ensuring the certified safety function does not depend on the correctness of the non-certified autonomy software for its core stopping behavior.

**Outcome**: [Inference] This separation between a certified safety-rated stopping function and the primary (non-safety-certified) autonomy stack is standard practice in industrial mobile robotics, since it allows the complex perception and planning software to evolve without requiring safety recertification for every software change, while the certified safety function's simpler, independently verified logic provides the baseline hazard protection guarantee.

### Key Points

- Safety-rated sensors carry certified reliability data (PFH$_D$, MTTF$_d$, Category, PL) required for formal functional safety calculations, distinguishing them from standard-grade sensors with general accuracy specifications only.
- Common safety-rated sensor types in industrial robotics include light curtains, safety laser scanners, pressure-sensitive safety mats/edges, safety-rated encoders, and safety interlock switches.
- OSSD (dual-channel, cross-monitored) output architecture is a core structural mechanism by which many safety-rated sensors achieve their certified Category and corresponding Performance Level.
- A certified sensor alone does not constitute a certified safety function; the achieved system-level PL/SIL depends on the combined reliability of the sensor, logic solver, and final actuating element together.
- Common integration failures — bypassed OSSD wiring, misconfigured muting, incorrect minimum safe distance calculation, and conflating safety-rated presence sensing with general perception — can invalidate a certified safety function even when the certified sensor itself performs exactly as specified.

**Related Topics**

- Minimum Safe Distance Calculation Methodology (ISO 13855)
- OSSD Wiring and Safety Relay/PLC Integration Practices
- Safely Limited Speed and Safe Direction Functions (IEC 61800-5-2)
- Safety Function Architecture Separation from Autonomy Software Stacks
- Muting and Blanking Configuration for Safety Light Curtains
- Safety Mat and Interlock Switch Selection for Guarded Work Cells