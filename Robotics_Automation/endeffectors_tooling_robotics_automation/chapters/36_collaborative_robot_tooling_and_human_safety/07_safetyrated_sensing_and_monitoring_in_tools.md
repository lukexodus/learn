## Safety-Rated Sensing and Monitoring in Tools


### Overview

A **safety-rated sensing and monitoring function** in an end-effector is a sensing or supervision function whose failure behavior has been analyzed, quantified, and shown to meet a required integrity level (a Performance Level under ISO 13849-1 or a Safety Integrity Level under IEC 62061). It is different from an ordinary sensor used for process control. A gripper's position sensor that tells the program "the part is present" is a process signal. If a hazard analysis depends on that signal to prevent injury, the signal and everything between it and the actuator becomes part of a **safety function**, and the whole chain must meet the integrity the risk assessment requires.

For tools, safety-rated sensing typically covers grip force, jaw position and speed, tool-changer lock state, tool identification, proximity or contact detection on the tool surface, process energy status (spindle speed, temperature, pressure), and tool presence or workpiece presence where a hazard depends on it.

**Key Points**

- A sensor is "safety-rated" only as part of a complete safety function: sensing, logic, and actuation (or output to a safe state), each contributing to the achieved PL or SIL.
- Required integrity comes from the risk assessment, not from the sensor datasheet. Component certification supplies data to the calculation but does not replace it.
- Safe state definition is a design decision. For a tool, the safe state may be "open", "closed", "held", "unpowered", or "retracted", depending on which hazard dominates.
- Monitoring that detects a problem but cannot reach a safe state is not a safety function.
- Standards, certification schemes, and required values vary by edition and jurisdiction. Verify against current documents and manufacturer safety manuals before relying on any figure here.

---

### Normative Context

| Document | Relevance |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles |
| ISO 10218-1 / ISO 10218-2 | Robot and robot-system safety requirements, including required performance for safety functions [Unverified: confirm current edition and the specific PL and category requirements it states] |
| ISO/TS 15066 | Collaborative operation guidance, including contact thresholds [Unverified: confirm whether content has been absorbed into the current ISO 10218 edition] |
| ISO 13849-1 / ISO 13849-2 | Safety-related parts of control systems: Performance Level, categories, validation |
| IEC 62061 | Functional safety of machinery control systems (SIL) |
| IEC 61508 | General functional safety of electrical, electronic, and programmable systems |
| IEC 61800-5-2 | Functional safety of adjustable speed drives (safe torque off, safe limited speed, and related functions) |
| IEC 61496 | Electro-sensitive protective equipment (light curtains, scanners) |
| IEC 60204-1 | Electrical equipment of machines |
| ISO 13855 | Positioning of safeguards relative to approach speeds |
| ISO 14119 | Interlocking devices associated with guards |
| ISO 13732-1 | Surface temperature thresholds for burn hazards |

---

### From Hazard to Safety Function

```mermaid
flowchart TD
    A[Tool hazard identified<br/>e.g. finger clamping force too high] --> B[Risk reduction by design insufficient]
    B --> C[Define safety function<br/>e.g. limit and monitor grip force]
    C --> D[Define safe state and reaction<br/>e.g. open jaws, remove drive power]
    D --> E[Determine required integrity<br/>PLr or SIL]
    E --> F[Select architecture and components<br/>sensor, logic, output]
    F --> G[Calculate or verify achieved PL or SIL]
    G --> H{Achieved >= required?}
    H -- No --> F
    H -- Yes --> I[Validate on real tool<br/>including fault injection]
    I --> J[Document and define re-assessment triggers]
```

A safety function specification for a tool should state:

1. The hazard it addresses and the persons and body regions at risk
2. The sensed quantity and the limit or condition
3. The reaction time budget (detection to safe state)
4. The safe state and how it is reached
5. The operating modes in which the function is active
6. The required PL or SIL and the basis for it
7. Reset and restart conditions after the function triggers

---

### Integrity Concepts for Tool Safety Functions

#### Performance Level (ISO 13849-1)

The achieved PL of a safety function depends on:

| Factor | Meaning |
| --- | --- |
| Category (B, 1, 2, 3, 4) | Structural architecture: single channel, tested single channel, or redundant channels with diagnostics |
| MTTF_d | Mean time to dangerous failure of each channel's components |
| DC | Diagnostic coverage: the fraction of dangerous failures detected by tests or comparison |
| CCF | Common cause failure measures (separation, diversity, environmental protection) |

Typical structural relationships (conceptual, not a substitute for the standard's tables):

| Category | Structure | Fault behavior |
| --- | --- | --- |
| B / 1 | Single channel, no or minimal diagnostics | A fault can cause loss of the safety function |
| 2 | Single channel plus a periodic test channel | Fault detected between tests, loss possible between tests |
| 3 | Two channels with diagnostics | Single fault does not cause loss of the function; not all faults detected |
| 4 | Two channels with high diagnostics | Single fault does not cause loss, and accumulation of faults is considered |

The probability of dangerous failure per hour (PFH_d) maps to PL bands. The mapping below is the commonly published one [verify against the current edition of ISO 13849-1]:

| PL | PFH_d range (1/h) |
| --- | --- |
| a | 1e-5 to below 1e-4 |
| b | 3e-6 to below 1e-5 |
| c | 1e-6 to below 3e-6 |
| d | 1e-7 to below 1e-6 |
| e | 1e-8 to below 1e-7 |

#### Series Combination of Subsystems

A safety function typically chains input (sensor), logic, and output. For subsystems in series, the PFH_d values add approximately:

$$PFH_{d,total} \approx PFH_{d,sensor} + PFH_{d,logic} + PFH_{d,output}$$

**Example**

```python
# Illustrative PFH_d values (1/h). Use manufacturer safety data for real designs.
pfh_sensor = 2.0e-8
pfh_logic  = 3.0e-8
pfh_output = 4.0e-8

total = pfh_sensor + pfh_logic + pfh_output

def pl_from_pfh(p):
    if p < 1e-8:  return "better than PL e band"
    if p < 1e-7:  return "PL e"
    if p < 1e-6:  return "PL d"
    if p < 3e-6:  return "PL c"
    if p < 1e-5:  return "PL b"
    if p < 1e-4:  return "PL a"
    return "below PL a"

print(f"PFH_d total = {total:.2e} 1/h")
print(f"Band: {pl_from_pfh(total)}")
```

**Output**



```
PFH_d total = 9.00e-08 1/h
Band: PL e
```

A PFH_d band alone does not establish a PL. ISO 13849-1 also requires the architecture category, diagnostic coverage, common cause failure measures, and systematic-failure measures to be satisfied for the claimed PL. The sum above is an estimate for combining subsystem figures, and the standard's procedure governs.

**Conclusion**: When one subsystem, such as an unrated sensor or a non-safety output valve, has a poor value, it dominates the total. A rated sensor connected to an unrated output does not produce a rated function.

---

### Sensing Quantities in Tools

#### Overview Table

| Sensed quantity | Hazard addressed | Typical sensing method | Typical safety reaction |
| --- | --- | --- | --- |
| Grip force | Clamping of a body part, crushing a fragile part | Strain gauge, motor current estimate, pneumatic pressure transducer, load cell | Stop closing, reduce force, open jaws |
| Jaw position | Gap in crush range, over-stroke | Encoder, Hall sensor, potentiometer, limit switches | Limit stroke, stop jaws |
| Jaw speed | Impact on closing | Encoder derivative, position pairs | Limit speed, stop |
| Part presence | Dropped workpiece, release over a person | Position-based detection, optical or inductive sensor, vacuum level | Prevent motion or release, hold |
| Tool-changer lock state | Loaded tool released or detached | Redundant proximity sensors on lock mechanism | Block unlock and robot motion |
| Tool identity | Wrong tool parameters, wrong force limit | RFID, coded connector, resistive code | Reject unsafe parameter set |
| Vacuum or pressure level | Workpiece drop, uncontrolled actuation | Pressure transducer or switch | Hold, warn, stop motion |
| Tool temperature | Burn on contact | Thermocouple, thermistor, infrared | Stop heating, restrict access, block hand guiding |
| Spindle or tool speed | Entanglement, cutting | Encoder, tachometer | Safe limited speed, safe stop |
| Contact or proximity at tool surface | Impact, clamping of a person | Capacitive skin, tactile skin, pressure-sensitive pad, time-of-flight or radar sensor | Protective stop, retreat, force reduction |
| Collision or external force | Impact at the tool | Joint torque, wrist force/torque sensor | Protective stop |

#### Force and Torque Sensing

Wrist-mounted force/torque (F/T) sensors and gripper-integrated load sensing support PFL by measuring contact forces and triggering a stop when a limit is exceeded. Considerations:

- **Sensor integrity**: a safety-rated F/T measurement needs redundant or diverse measurement channels with comparison, or a certified sensor. A single non-diagnostic strain gauge channel generally supports only low integrity levels [Inference: depends on architecture and diagnostics; confirm with the manufacturer's safety data].
- **Gravity and payload compensation**: tool mass and workpiece mass must be compensated, and errors in payload parameters shift the measured contact force. Incorrect payload data is a systematic failure source and must be controlled (see parameter integrity below).
- **Reaction time**: the force limit must be reached by the actual contact before the stop completes. The sum of sensing delay, processing time, communication delay, and stopping behavior defines the force the person experiences.
- **Threshold choice**: set below the body-region limit with a margin that accounts for dynamic overshoot during the stopping time.

The stopping behavior can be estimated with a simple model. If a tool contacts a person and the system detects the event after a total delay $t_d$, the extra penetration or force build-up depends on the approach speed $v$ and the deceleration. The distance travelled during the detection delay alone is:

$$s_{delay} = v \cdot t_d$$

**Example**

A tool moves at $v = 0.25\ \text{m/s}$ and the combined sensing, processing, and communication delay is $t_d = 40\ \text{ms}$:

$$s_{delay} = 0.25\ \text{m/s} \times 0.040\ \text{s} = 0.010\ \text{m} = 10\ \text{mm}$$

The tool travels 10 mm after contact before the stop even begins. Against a body region with finite stiffness $k$, that compression adds to the force. This is why force-limit settings must be validated by measurement under real timing, not set from a static threshold alone.

#### Position and Speed Monitoring

Gripper position and speed supervision lets a controller enforce stroke limits and closing-speed limits.

- Use dual-channel or diverse position sensing (for example, an encoder plus an independent limit switch or a second encoder track) where a single failure could remove the limit.
- Distinguish a **monitored** position (the system checks it and reacts) from a **commanded** position (the system requests it). A commanded stroke limit in ordinary software is not a monitored limit.
- Verify the position reference after power-up, because incremental encoders lose absolute position. A referencing or homing step is itself a safety consideration.

#### Tool-Changer Lock Monitoring

A tool changer that drops a loaded tool or releases it while the robot moves creates impact and ejection hazards. A common safe design:

- Redundant sensors confirm that the locking mechanism is engaged (for example, two independent proximity sensors, read by a safety input).
- The unlock command is interlocked with a verified safe condition (robot stopped, tool supported or at the rack, air or power status as required).
- A mechanical fail-safe retains the lock on loss of air or power, as a spring-lock or an over-centre mechanism.
- The safety controller monitors lock sensor consistency, and a disagreement between the two sensors is treated as a fault.

#### Tool Identification and Parameter Integrity

Safety limits depend on the correct tool being mounted with the correct parameters. Errors here are systematic and affect every cycle.

- Identify the tool automatically (RFID, coded pins, or a smart tool interface), and compare against the loaded configuration.
- Tie safety parameters (payload, centre of gravity, tool centre point, force limits, speed limits) to the tool identity.
- Protect safety configuration with access control, a checksum or signature, and a confirmation step. Many safety controllers display a configuration checksum that must be recorded and verified after any change.
- Block the start of automatic operation if the identified tool and the loaded parameters disagree.

#### Proximity and Contact-Sensing Skins

Sensing surfaces on the tool can detect an approaching or touching person.

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Capacitive proximity | Detects change in electric field near the surface | Detects approach before contact; works through soft covers | Sensitive to humidity, conductive materials, grounding; may not detect all materials |
| Tactile or pressure-sensitive skin | Detects contact force or area on the surface | Direct contact detection; can localize | Detects only after contact; coverage and wear |
| Time-of-flight and radar | Measures distance to nearby objects | Detects distance and relative speed | Field of view gaps; reflections; surface properties |
| Optical or ultrasonic | Distance or presence sensing | Simple and low cost | Blind spots; ambient interference |

Whether a skin can serve as a safety-rated sensor depends on its certification and the claimed PL. Many products are marketed as collision avoidance or supplementary sensing, and their claims are limited to what the manufacturer's safety documentation states. A sensor used only as supplementary protection can be assigned a lower or no PL, with the primary protection provided elsewhere.

---

### Safe Reactions and Safe States

The reaction to a detected condition must reach a defined safe state. Several drive and tool functions are standardized for this purpose (IEC 61800-5-2 defines many of them for drives).

| Function | Description | Tool relevance |
| --- | --- | --- |
| Safe Torque Off (STO) | Removes torque-producing power from the motor | Stops a spindle or electric gripper drive; the load may coast or the jaws may be back-driven |
| Safe Stop 1 (SS1) | Controlled deceleration, then STO | Brings a rotating tool to rest in a controlled way |
| Safe Stop 2 (SS2) | Controlled deceleration, then safe operating stop | Holds position under monitored conditions |
| Safe Operating Stop (SOS) | Monitors that position does not change, power may remain | Holds a gripper position under power |
| Safely Limited Speed (SLS) | Monitors speed against a limit | Limits jaw or spindle speed |
| Safely Limited Position (SLP) | Monitors position against a limit | Limits gripper stroke |
| Safe Direction (SDI) | Allows motion in one direction only | Allows the jaws to open but not close |
| Safely Limited Torque or Force (SLT) | Monitors torque or force against a limit | Limits clamping force |

[Unverified: availability and naming of these functions in a given gripper or tool controller depends on the product. Confirm in the manufacturer's safety manual.]

**Designing the safe state**

The safe state must be chosen by analysis, because tool hazards conflict:

| Condition | Fail-closed or hold | Fail-open or release |
| --- | --- | --- |
| Hazard of a trapped finger | Persists | Removed |
| Hazard of a dropped workpiece | Removed | Introduced |
| Hazard of a heavy workpiece over a person | Removed | Introduced |

For heavy workpieces, a self-locking or spring-closed mechanism that holds the part, combined with a safe force limit and a manual release, is a frequent compromise. The decision belongs in the risk assessment with a stated rationale.

**STO versus SOS for a gripper**

- Applying STO to an electric gripper drive removes the holding force unless a mechanical brake or self-locking transmission holds the jaws, so the workpiece may fall.
- Using SOS keeps power applied while monitoring position, which keeps the part held but also keeps the clamping force applied to anything trapped.
- The right reaction depends on which hazard dominates, and the choice must be recorded.

---

### Architecture Patterns

#### Pattern A: Single Safety-Rated Tool Controller

The tool (a smart gripper) has an integrated safety controller with dual-channel sensing and a safe output or safe communication interface to the robot controller.

```mermaid
flowchart LR
    subgraph Tool
        S1[Sensor channel 1]
        S2[Sensor channel 2]
        L[Safety logic<br/>compare and diagnose]
        D[Drive with STO or safe limited force]
    end
    S1 --> L
    S2 --> L
    L --> D
    L -- Safe I/O or safe fieldbus --> R[Robot or cell safety controller]
    R -- Safe stop request --> L
```

Strengths: self-contained, with limits enforced at the tool. Limitations: the integrity claim is valid only within the manufacturer's stated conditions (supply, configuration, approved parameter range).

#### Pattern B: External Safety Controller Supervising a Standard Tool

A safety PLC or safety relay module monitors dual-channel sensors on the tool and removes air or power through safety-rated valves or contactors.

```mermaid
flowchart LR
    T[Tool with dual-channel sensors] --> P[Safety PLC or safety relay]
    P --> V[Safety-rated valve or contactor]
    V --> A[Tool actuator supply]
    P -- Safe state signal --> R[Robot controller]
```

Strengths: flexible and independent of the tool vendor. Limitations: the integrator owns the full PL verification, including the output valve or contactor, the wiring, and the diagnostics.

#### Pattern C: Safety Function Distributed Over Robot and Tool

The robot controller's safety-rated functions (such as limited speed or monitored stop) combine with the tool's own supervision, with a defined handshake.

Strengths: reuses certified functions on both sides. Limitations: the interface between the two must itself be safe (safe fieldbus protocol or dual-channel hardwired signals), and the timing across the boundary must be included in the reaction time budget.

---

### Diagnostics and Fault Handling

Diagnostic measures raise the diagnostic coverage (DC) and with it the achievable PL.

| Measure | Purpose |
| --- | --- |
| Dual-channel comparison | Detects a drifting or stuck channel by disagreement |
| Plausibility checks | Rejects values that cannot occur physically (for example, force without any current, position that jumps) |
| Cyclic test of sensors | Injects a test signal or moves a reference to confirm the sensor responds |
| Output monitoring | Reads back the state of the valve or contactor (feedback contacts, position feedback) |
| Watchdog timers | Detect a stalled processor or program |
| Safe communication protocol | Detects corruption, delay, repetition, and loss in transmitted safety data |
| Power supply monitoring | Detects over-voltage, under-voltage, and loss of supply |
| Test at start-up and at defined intervals | Detects accumulated latent faults |

**Fault reaction principles**

- A detected dangerous fault should lead to the safe state, not just a warning.
- Latched faults require a deliberate, authorized reset. Automatic restart after a safety trip should be avoided unless the risk assessment shows it is acceptable.
- Fault information should be available to maintenance staff (diagnostic codes, event logs) so repeated nuisance trips can be investigated rather than bypassed.

---

### Common Cause and Systematic Failures

A well-designed two-channel sensor arrangement can still fail when both channels share a cause.

| Cause | Example | Countermeasure |
| --- | --- | --- |
| Shared environment | Coolant or dust contaminates both sensors | Protective housings, separated sensor locations, different technologies |
| Shared supply | One power supply fault affects both channels | Independent or monitored supply, supply supervision |
| Shared mounting | One bracket deformation moves both sensors | Independent mounting or diverse reference points |
| Shared software | Identical code with the same defect | Diversity in logic, independent verification |
| Shared configuration | A wrong payload or force limit loaded into both | Configuration checksum, tool identification, verification procedure |
| Wiring | Short between channels | Separate cables, shielded or cross-fault monitored wiring |

Systematic failure measures include requirements review, version control of safety software and parameters, defined change management, and independent verification and validation.

---

### Timing and Reaction Budget

A safety function must reach the safe state before the hazard produces harm. The reaction time is the sum of every delay in the chain:

$$t_{reaction} = t_{sensor} + t_{logic} + t_{comm} + t_{output} + t_{mech}$$

with $t_{sensor}$ the sensor response, $t_{logic}$ the processing cycle (including worst-case scan time), $t_{comm}$ the communication delay (including the worst-case safe fieldbus update time), $t_{output}$ the valve or contactor switching time, and $t_{mech}$ the mechanical settling or stopping time of the tool.

**Example**

```python
# Illustrative delays in milliseconds. Use measured worst-case values in practice.
t_sensor = 5.0
t_logic  = 12.0
t_comm   = 10.0
t_output = 15.0
t_mech   = 20.0

t_reaction = t_sensor + t_logic + t_comm + t_output + t_mech
v_approach = 0.25  # m/s, tool approach speed

travel_mm = v_approach * (t_reaction / 1000.0) * 1000.0

print(f"Total reaction time: {t_reaction:.1f} ms")
print(f"Travel during reaction: {travel_mm:.1f} mm")
```

**Output**



```
Total reaction time: 62.0 ms
Travel during reaction: 15.5 mm
```

This travel adds to any distance-based requirement. For example, in speed and separation monitoring, the tool's reaction distance and stopping distance enter the protective separation distance. A pneumatic output typically contributes more delay than an electrical one, because valve switching, line volume, and cylinder dynamics take time, and that delay should be measured on the real circuit.

---

### Sensing for Speed and Separation Monitoring with Tools

When a cobot uses speed and separation monitoring (SSM), sensing is typically external (scanners, cameras, radar), but the tool changes the requirements:

- **Tool extremities**: the sensed or protected zone must cover the farthest point of the tool and workpiece, not only the robot flange.
- **Protective separation distance**: it includes the distance the tool travels during the reaction and stopping time, and the sensor's own detection capability and intrusion distance. The tool's mass and speed raise the stopping distance.
- **Occlusion**: a large tool or workpiece can shadow a sensor and hide a person behind it.
- **Dynamic zones**: tool geometry changes with the workpiece and with tool exchanges, so zones tied to the tool identity should update when the tool changes, and an invalid combination should block operation.

---

### Verification and Validation

#### Verification

| Activity | Purpose |
| --- | --- |
| Specification review | Confirm the safety function specification is complete and consistent with the risk assessment |
| Calculation | Verify achieved PL or SIL from component data, architecture, diagnostics, and CCF measures |
| Software and parameter review | Confirm safety logic, limits, and configuration against the specification |
| Inspection | Confirm wiring, mounting, labelling, and use of rated components |

#### Validation

| Test | What it shows |
| --- | --- |
| Functional test of each safety function | The function triggers at the specified threshold and reaches the safe state |
| Reaction time measurement | The measured worst-case time is within the budget |
| Force and pressure measurement at the tool | The safe state or limit keeps force and pressure within body-region limits |
| Fault injection (where safe) | Single faults (disconnected sensor, shorted channel, stuck output, lost air, lost power) lead to the safe state |
| Power and air loss test | The tool behaves as specified, with a dummy workpiece |
| Parameter integrity test | A wrong or missing tool configuration blocks operation |
| Reset and restart test | Restart requires the specified conditions |
| Environmental and wear consideration | Function persists across expected contamination, temperature, and wear intervals |

*Measured results vary with equipment, setup, and conditions. A passing result applies to the tested configuration and does not guarantee safety if the configuration changes.*

---

### Worked Example: Force-Monitored Electric Gripper for Loading

**Scenario**: A cobot cell has an electric two-finger gripper that picks housings from a tray, and an operator loads a part into the gripper during automatic operation. The risk assessment identifies finger clamping as a high-severity hazard with frequent exposure and limited avoidance.

**Step 1: Required integrity**

Using the ISO 13849-1 risk graph with severity S2 (serious and normally irreversible), frequent exposure F2, and scarcely possible avoidance P2, the required performance level is PL e. The assessor may find that design measures (soft pads, a mechanical force limiter, low closing speed) reduce severity or exposure enough to lower the requirement. The recorded rationale for each parameter is the evidence.

**Step 2: Safety function definition**

| Item | Specification |
| --- | --- |
| Function | Monitor grip force and limit it to the allowed value |
| Sensed quantity | Force at the jaws (dual measurement: motor current and a strain sensor in the finger base) |
| Limit | Below the body-region limit with margin, set from the force window analysis |
| Reaction | Stop closing and reverse to a small open stroke |
| Safe state | Jaws open to a limited stroke, drive torque limited |
| Reaction time budget | Defined from the permitted force overshoot at the approach speed |
| Active modes | Whenever an operator is in the loading position |

**Step 3: Architecture**

Pattern A is chosen. A gripper with an integrated safety controller, dual-channel force sensing, comparison diagnostics, and a safe I/O interface to the cell safety controller. The tool manufacturer's documentation states the achieved PL for the force-limiting function, the permitted parameter range, and the conditions of validity.

**Step 4: Parameter integrity**

The tool is identified by RFID. The cell controller compares the tool ID with the configured safety parameter set, and the safety configuration checksum is recorded at commissioning. A mismatch blocks automatic operation.

**Step 5: Validation**

- Measure force and pressure at the pad center and both corners at the highest closing speed, with a device configured for the finger and hand region stiffness
- Inject faults: disconnect one sensor channel, force a disagreement between channels, remove power, and confirm the safe state is reached
- Measure reaction time from force exceedance to reversal
- Test restart after a trip, confirming a deliberate reset is required

**Conclusion**: The force limit is enforced by a monitored, redundant function rather than a bare software setting. The design measures (soft pads, mechanical limiter) lower the demand on the electronic function, so the remaining risk relies less on the integrity of a single chain.

---

### Common Mistakes

1. **Treating a process sensor as a safety sensor**: a sensor with no diagnostic data, redundancy, or certification cannot carry a high-integrity function.
2. **Claiming component PL as system PL**: the achieved PL belongs to the complete chain, including the output device and wiring.
3. **Ignoring the output side**: a rated sensor and rated logic feeding a standard valve or relay yields a standard-integrity function.
4. **Undefined safe state**: selecting STO or open without checking whether a dropped workpiece or a trapped finger dominates.
5. **No reaction time analysis**: a correct threshold with an unmeasured delay can still allow excess force.
6. **Unprotected parameters**: a wrong payload, tool centre point, or force limit silently changes the protection.
7. **Automatic restart after a safety trip**: this can re-expose a person who has not left the hazard zone.
8. **Bypassed nuisance trips**: if a function trips too often, the cause should be analyzed. Jumpers and disabled functions are foreseeable misuse that the design should make difficult.
9. **Single-technology sensing exposed to a common cause**: contamination, supply faults, or shared mounting can defeat both channels.
10. **Assuming skins and proximity sensors are safety-rated**: check the manufacturer's stated function and integrity claim.
11. **Not re-verifying after change**: a new tool, firmware, payload, or speed can invalidate the earlier verification.

---

### Design Checklist

**Function definition**

- [ ] Each tool-related safety function specified with hazard, sensed quantity, limit, reaction, and safe state
- [ ] Required PL or SIL determined and documented with rationale
- [ ] Safe state selected by analysis of competing hazards
- [ ] Active operating modes and mode transitions defined

**Architecture and components**

- [ ] Sensing, logic, and output all contribute to the claimed integrity
- [ ] Category, diagnostic coverage, MTTF_d, and CCF measures documented
- [ ] Dual-channel or diverse sensing where the required PL needs it
- [ ] Manufacturer safety data and conditions of validity obtained and followed

**Timing and reaction**

- [ ] Reaction time budget calculated for each chain element
- [ ] Worst-case reaction time measured on the real tool
- [ ] Reaction distance included in separation or stopping distance calculations where relevant

**Parameters and configuration**

- [ ] Tool identification linked to safety parameter sets
- [ ] Safety configuration protected, with checksum recorded
- [ ] Mismatch between tool and parameters blocks operation

**Faults and restart**

- [ ] Detected dangerous faults lead to the safe state
- [ ] Restart conditions defined, and a deliberate reset is required where necessary
- [ ] Diagnostic information available to maintenance staff

**Verification and records**

- [ ] Achieved PL or SIL calculated and compared against the required value
- [ ] Functional, timing, force and pressure, fault injection, and power-loss tests recorded
- [ ] Re-assessment triggers defined for tool, software, payload, speed, or layout changes

---

### Related Topics

**Next Steps**

- Performance Level and SIL calculation methods for tool safety functions
- Safe communication protocols between robot controllers, safety PLCs, and tools
- Safety-rated force/torque sensors and redundant measurement architectures
- Capacitive and tactile sensing skins for end-effectors
- Protective separation distance calculation for speed and separation monitoring
- Safe tool-changer interlocks and lock-state monitoring
- Failure Mode and Effects Analysis for sensing chains
- Safety configuration management, checksums, and change control
- Fault injection testing methods for robot tooling
- Validation measurement of force, pressure, and stopping behavior