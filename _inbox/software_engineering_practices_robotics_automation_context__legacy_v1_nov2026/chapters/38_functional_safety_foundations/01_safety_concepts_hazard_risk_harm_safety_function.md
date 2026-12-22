## Safety Concepts (Hazard, Risk, Harm, Safety Function)


### Overview

Functional safety engineering rests on a small set of precisely defined concepts: **harm**, **hazard**, **hazardous event**, **risk**, **tolerable risk**, **safety function**, and **safe state**. Every later activity in a safety lifecycle (hazard analysis, safety goals, requirements, verification, validation) depends on using these terms consistently.

In robotics and automation, these concepts apply to industrial manipulators, collaborative robots, autonomous mobile robots (AMRs), automated guided vehicles (AGVs), drones, exoskeletons, and automated production cells. Software engineers contribute because software implements many safety functions (speed and separation monitoring, safe torque off supervision, emergency stop handling, watchdogs, fault reaction), and because software defects can themselves become the cause of hazardous events.

**Terminology note:** Definitions below follow the general spirit of IEC 61508, ISO 12100, ISO 13849-1, IEC 62061, ISO 10218, and ISO 26262. Exact wording differs between standards and editions, so consult the edition applicable to your product and certification path.

### Core Definitions

| Term | Definition (paraphrased) | Robotics Example |
| --- | --- | --- |
| Harm | Physical injury or damage to the health of people, or damage to property or the environment | Crushed hand, fractured bone, collision damage to equipment |
| Hazard | A potential source of harm | Moving robot arm with stored kinetic energy; sharp end effector; hot surface |
| Hazardous situation | Circumstance in which a person, property, or environment is exposed to one or more hazards | Operator reaches into a cell while the arm is energized |
| Hazardous event | Event that can cause harm when it occurs in a hazardous situation | Arm starts unexpectedly while the operator's hand is in the workspace |
| Harm severity | Estimated magnitude of the harm | Minor bruise versus amputation versus fatality |
| Probability of occurrence of harm | Combination of exposure, event occurrence, and the possibility of avoiding or limiting harm | Operator enters the cell 20 times per shift; arm start-up failure is rare; operator can react in time or not |
| Risk | Combination of the probability of occurrence of harm and the severity of that harm | Overall risk of crushing injury at a loading station |
| Tolerable risk | Risk accepted in a given context based on the current values of society | Residual risk below the target set by applicable standards and the organization's criteria |
| Residual risk | Risk remaining after protective measures have been implemented | Risk remaining after fencing, light curtains, and a safety PLC are installed |
| Safety | Freedom from unacceptable risk | A system with all identified risks reduced to tolerable levels |
| Safety function | A function whose failure can increase risk. It achieves or maintains a safe state for a specific hazardous event | Safe stop when a light curtain is interrupted |
| Safe state | State of the system in which the relevant hazard is not present or is controlled | Drive torque removed and brakes engaged |
| Failure | Termination of the ability of an item to perform a required function | Output stuck at 1 |
| Fault | Abnormal condition that may cause a failure | Broken wire; software defect; corrupted memory |
| Error | Deviation of a computed, observed, or measured value from the correct one | Wrong velocity computed due to a faulty sensor value |

**Key distinction:** a **hazard** is a potential source of harm, not the harm itself. "Fast-moving arm" is a hazard. "Operator's arm is fractured" is harm. "Arm moves while an operator is inside the cell" is a hazardous event.

### From Cause to Harm: The Causal Chain

Safety engineering models how a fault can propagate through a system to harm. Making each link explicit shows where controls can be inserted.

```mermaid
flowchart LR
    F["Fault (software defect, hardware failure, misuse)"] --> E["Error"]
    E --> FL["Failure of a function"]
    FL --> H["Hazard becomes active"]
    H --> HS["Hazardous situation (person exposed)"]
    HS --> HE["Hazardous event"]
    HE --> HM["Harm"]
    SF["Safety function / protective measure"] -. "detects and mitigates" .-> FL
    SF -. "reaches safe state" .-> H
    AV["Avoidance by person / limiting measures"] -. "reduces outcome" .-> HE
```

Controls can be placed at several points:

- **Prevent the fault** (better design, coding standards, quality processes).
- **Detect the fault or error** (diagnostics, plausibility checks, watchdogs).
- **Control the failure** (reach a safe state quickly enough).
- **Eliminate or reduce the hazard** (lower speed, lower force, lower mass).
- **Reduce exposure** (guards, interlocks, restricted access).
- **Reduce severity** (padding, compliant joints, power and force limiting).

### Risk

#### Risk as a Function of Severity and Probability

Qualitatively, risk is a function of how bad the harm is and how likely it is:

$$R = f(S, P)$$

For quantitative work, an expected-harm formulation is sometimes used:

$$R = P_{harm} \times S$$

This simple product hides important differences. A very rare catastrophic event and a frequent minor event can produce equal numeric risk while being treated very differently by society and by standards. Standards therefore typically use **risk matrices, graphs, or categorized parameters** rather than a single multiplied number.

#### Components of Probability

The probability of harm is commonly decomposed into three factors:

$$P_{harm} = P_{exposure} \times P_{event} \times P_{no\ avoidance}$$

- **Exposure ($P_{exposure}$):** how often and for how long a person is in the hazard zone.
- **Occurrence of the hazardous event ($P_{event}$):** how likely the triggering failure or condition is.
- **Possibility of avoidance ($P_{no\ avoidance}$):** the chance the person cannot avoid or limit the harm (reaction time, speed of movement, ability to see the hazard, available escape routes).

This decomposition shows why different mitigation measures work: access control reduces exposure, reliable design reduces event occurrence, and warnings or slow speeds improve avoidance.

#### Risk Assessment Process

The general process in ISO 12100 and similar standards is iterative:

```mermaid
flowchart TD
    A["Determine limits of the machine/system (use, space, time)"] --> B["Hazard identification"]
    B --> C["Risk estimation"]
    C --> D["Risk evaluation"]
    D --> E{"Risk adequately reduced?"}
    E -- "No" --> F["Risk reduction (three-step method)"]
    F --> B
    E -- "Yes" --> G["Document and track residual risk"]
```

**Risk analysis** consists of defining limits, identifying hazards, and estimating risk. **Risk evaluation** compares the estimated risk against the criteria and decides whether risk reduction is needed. **Risk assessment** is the combination of both. **Risk reduction** and re-assessment repeat until the residual risk is tolerable.

#### Three-Step Method of Risk Reduction

Risk reduction follows a priority order, from most to least effective:

| Step | Measure Type | Examples in Robotics |
| --- | --- | --- |
| 1 | Inherently safe design | Lower speed and payload, rounded geometry, limited joint torque, no pinch points, lower voltage |
| 2 | Safeguarding and complementary protective measures | Fixed guards, interlocked doors, light curtains, laser scanners, safety mats, emergency stop, safety-rated monitored stop |
| 3 | Information for use | Warning labels, manuals, training, floor markings, personal protective equipment |

Safety functions primarily belong to step 2. They are needed when step 1 cannot reduce the risk enough. Step 3 measures alone are generally not acceptable for high-severity hazards because they depend on human behavior.

#### Example Risk Graph

A qualitative scoring approach resembles those used in standards such as ISO 13849-1 (risk graph for required Performance Level) and IEC 61508-5 (informative examples). The parameters below are illustrative only. The actual allocation of levels must use the normative tables of the applicable standard.

| Parameter | Option | Meaning |
| --- | --- | --- |
| Severity (S) | S1 | Slight, normally reversible injury |
|  | S2 | Serious, normally irreversible injury, including death |
| Frequency/exposure (F) | F1 | Seldom to less often, or short exposure |
|  | F2 | Frequent to continuous, or long exposure |
| Possibility of avoidance (P) | P1 | Possible under specific conditions |
|  | P2 | Scarcely possible |

In ISO 13849-1, combinations of S, F, and P lead to a **required Performance Level (PLr)** from PL a (lowest) to PL e (highest). For example, a path of S2, F2, P2 leads to PL e, while S1, F1, P1 leads to PL a.

#### Qualitative Risk Matrix Example

A generic matrix used in project-level hazard logs (not a standard-mandated tool):

| Severity \ Likelihood | Rare | Unlikely | Possible | Likely |
| --- | --- | --- | --- | --- |
| Catastrophic | Medium | High | Unacceptable | Unacceptable |
| Critical | Medium | High | High | Unacceptable |
| Marginal | Low | Medium | Medium | High |
| Negligible | Low | Low | Low | Medium |

Organizations define their own cell ratings and the actions required for each rating. Entries marked "Unacceptable" require design change before release.

### Tolerable Risk and ALARP

**Tolerable risk** is not zero risk. Zero risk is unattainable for any system that performs useful physical work. Different frameworks express the acceptance concept differently:

- **ALARP (As Low As Reasonably Practicable):** Risk is divided into an unacceptable region, a tolerable region where risk must be reduced as far as reasonably practicable, and a broadly acceptable region. Used in IEC 61508-style safety and UK practice.
- **ALARA / SFAIRP:** Related formulations that appear in various regulations and industries.
- **GAMAB, MEM:** Other national approaches to risk acceptance criteria (Germany, France) based on comparison with existing systems or minimum endogenous mortality.
- **Quantitative targets:** Some standards state target failure measures per hour for safety functions, so the tolerable risk is translated into numeric requirements (see the SIL and PFH discussion below).

```mermaid
flowchart TB
    U["Unacceptable region: risk cannot be justified"]
    T["Tolerable region (ALARP): accept only if reduction is impracticable or cost is grossly disproportionate"]
    B["Broadly acceptable region: manage and monitor"]
    U --> T --> B
```

### Safety Function

#### Definition and Properties

A **safety function** is a function implemented by a safety-related system (which can combine sensors, logic, and actuators) that is intended to achieve or maintain a safe state for a specific hazardous event. The key points are:

- It is tied to a **specific hazardous event**, not to the system in general.
- It has a **defined safe state** and a **response time** within which that state must be reached.
- It is implemented by a **chain**: input (sensing), logic (evaluation), output (actuation).
- It has a **required integrity level**, which expresses how reliably it must perform.
- It is **verified and validated** separately from ordinary functionality.

A function that merely improves productivity or convenience is not a safety function, even if it uses the same hardware. A function that performs the same action as a safety function but has not been developed to the required integrity is not a trustworthy safety function.

#### Safety Function Chain

```mermaid
flowchart LR
    I["Input subsystem: sensor, switch, scanner"] --> L["Logic subsystem: safety PLC, safety controller, safety software"]
    L --> O["Output subsystem: contactor, safe torque off, brake"]
    O --> M["Machine reaches safe state"]
    D["Diagnostics: monitoring, test pulses, plausibility checks"] -. "monitors" .-> I
    D -. "monitors" .-> L
    D -. "monitors" .-> O
```

The integrity of the safety function is determined by the weakest portion of the chain and by the architecture (redundancy, diagnostics, common cause failure measures). One high-integrity controller does not make the entire safety function high-integrity if the sensor is a standard single-channel device.

#### Common Safety Functions in Robotics

| Safety Function | Purpose | Typical Implementation |
| --- | --- | --- |
| Emergency stop | Rapidly stop the machine on demand to avoid or reduce harm | Mushroom button, safety relay or safety PLC, power removal |
| Protective stop | Stop motion when a protective device detects a person | Light curtain or laser scanner triggers a safe stop |
| Safe torque off (STO) | Prevent the drive from generating torque | Dual-channel hardware path disabling the power stage |
| Safe stop 1 / Safe stop 2 (SS1, SS2) | Controlled deceleration followed by STO (SS1) or a monitored standstill (SS2) | Drive-integrated safety function |
| Safely limited speed (SLS) | Keep speed below a limit | Safe speed monitoring in the drive or controller |
| Safely limited position (SLP) / safe operating zone | Keep the tool or joints inside an allowed region | Safe position monitoring, virtual fences |
| Safe brake control | Ensure the holding brake engages when needed | Dual-channel brake activation with monitoring |
| Speed and separation monitoring (SSM) | Adapt speed to the distance between a human and the robot | Scanner or vision system plus safety controller |
| Power and force limiting (PFL) | Keep contact forces and pressures below biomechanical limits | Force/torque monitoring, compliant design (collaborative robots) |
| Hand guiding | Allow a person to guide the robot under controlled conditions | Enabling device, safe speed limit, safe force monitoring |
| Enabling device monitoring | Allow motion in teach mode only when the operator holds the device in the mid position | Three-position enabling switch |
| Safe obstacle detection (mobile robots) | Stop or slow when an object enters a protective field | Safety-rated 2D LiDAR with field switching |
| Safe mode and operating state selection | Prevent unintended mode changes | Key switch, authenticated mode selection |

#### Specifying a Safety Function

A well-formed specification describes each safety function in a template that can be reviewed and tested. The following structure is widely used in practice.

| Field | Description | Example (Protective Stop at a Loading Station) |
| --- | --- | --- |
| ID | Unique identifier | SF-001 |
| Hazard / hazardous event | The event being mitigated | Operator is struck by the arm during loading |
| Trigger | Condition that activates the function | Presence detected inside the protective field |
| Safe state | State to reach | Drives de-energized (STO), brake applied |
| Reaction | How the safe state is reached | Controlled stop (SS1), then STO |
| Response time | Maximum time from trigger to safe state | 200 ms (derived from approach speed and detection distance; example value) |
| Operating modes | Where the function is active | Automatic mode, all speeds |
| Integrity target | Required level | PL d, Category 3 (example) |
| Fault reaction | What happens upon detected failure | Safe state and lockout until reset |
| Reset behavior | How operation resumes | Manual reset from outside the hazard zone after confirming no person present |
| Validation method | How it is demonstrated | Functional test, stopping-distance measurement, fault injection |

The **response time** is not an implementation detail. It directly determines how far a person can travel (or the robot can move) before the safe state is reached.

### Safety Distance and Response Time

For a protective device that detects human approach, the minimum safety distance combines human movement during the total stopping time and the detection capability. The general form used in ISO 13855 is:

$$S = (K \times T) + C$$

- $S$ is the minimum distance between the protective device and the hazard zone.
- $K$ is the assumed approach speed of the body or body part (for example, 1600 mm/s for walking, 2000 mm/s for hand and arm movement, with the specific values defined by the standard for each situation).
- $T$ is the total system stopping time: detection and processing time of the protective device, the control system response time, and the machine's stopping time.
- $C$ is an additional distance depending on the detection capability and possibility of reaching over or through the device.

Therefore, the total response time is the sum of its portions:

$$T = t_{sensor} + t_{logic} + t_{output} + t_{stop}$$

**Example:** an approximate safety distance calculation for a light curtain protecting a robot cell. Values are illustrative; use values from the applicable standard and the datasheets of the actual devices.

```python
def safety_distance_mm(k_mm_per_s, t_sensor_s, t_logic_s, t_output_s, t_stop_s, c_mm):
    """General ISO 13855-style safety distance: S = K * T + C."""
    total_time_s = t_sensor_s + t_logic_s + t_output_s + t_stop_s
    return k_mm_per_s * total_time_s + c_mm, total_time_s


s_mm, t_total = safety_distance_mm(
    k_mm_per_s=2000.0,   # illustrative approach speed
    t_sensor_s=0.020,    # light curtain response
    t_logic_s=0.010,     # safety controller cycle and processing
    t_output_s=0.015,    # contactor / drive disable
    t_stop_s=0.250,      # measured robot stopping time
    c_mm=100.0,          # illustrative intrusion allowance
)
print(f"Total stopping time: {t_total*1000:.0f} ms")
print(f"Minimum safety distance: {s_mm:.0f} mm")
```

**Output**

```text
Total stopping time: 295 ms
Minimum safety distance: 690 mm
```

Any increase in stopping time (worn brakes, heavier payload, software latency growth) increases the required distance. This is a direct link between software timing behavior and physical safety: an unnoticed latency regression in safety logic can invalidate a safety layout.

### Safe State

A **safe state** is a system state in which the identified hazardous event cannot occur or in which the hazard is controlled. Key properties:

- Safe states are **hazard-specific**. A state that is safe with respect to one hazard might be dangerous for another.
- A **de-energized state** is often safe for stationary machines but not always. A vertical axis can fall when power is removed unless a brake engages. A drone that loses power falls. A mobile robot on a slope may roll.
- Some systems have **no passive safe state** and require **fail-operational** behavior (continued, possibly degraded operation) to remain safe. Examples include aircraft flight control, a drone over people, or an autonomous vehicle at highway speed.

#### Safe-State Classification

| Class | Behavior | Typical Use |
| --- | --- | --- |
| Fail-safe | Failure leads to a safe state (usually stop/de-energize) | Industrial arms, conveyors, stationary cells |
| Fail-operational | System continues to provide its function after a fault, possibly degraded | Autonomous vehicles, flight systems |
| Fail-silent | System stops producing outputs upon failure and does not emit erroneous outputs | Redundant nodes with voting |
| Fail-degraded | System reduces capability while maintaining safety | Reduced speed mode after sensor loss |

#### Stop Categories

IEC 60204-1 defines stop categories commonly used for machine stops:

| Category | Behavior |
| --- | --- |
| Stop category 0 | Immediate removal of power to the actuators (uncontrolled stop) |
| Stop category 1 | Controlled stop with power available to the actuators to achieve the stop, then removal of power when standstill is reached |
| Stop category 2 | Controlled stop with power remaining available to the actuators (monitored standstill) |

Choice of stop category depends on risk analysis. A category 0 stop may cause an uncontrolled motion (for example, a large arm sagging or a load swinging), while a category 1 stop usually reduces the stopping distance variance but requires functioning drive electronics during the stop.

### Failure and Integrity Concepts

A safety function must perform correctly when called upon. Failures are classified by their effect on the safety function and by the ability of diagnostics to detect them.

| Failure Class | Meaning |
| --- | --- |
| Safe failure | Failure that does not prevent the safety function from acting, or that moves the system to a safe state (for example, a relay that opens unexpectedly leads to a safe stop) |
| Dangerous failure | Failure that prevents the safety function from acting when needed or that creates a hazardous condition |
| Detected dangerous failure | Dangerous failure detected by diagnostics, allowing a reaction |
| Undetected dangerous failure | Dangerous failure that remains hidden and can only show itself when the function is demanded |
| Systematic failure | Failure deterministically linked to a cause, such as a specification or software defect, that is eliminated only by design change |
| Random hardware failure | Failure occurring at a random time from degradation mechanisms; characterized statistically |
| Common cause failure | One cause leads to the failure of multiple channels (shared power supply, shared software defect, shared environmental stress) |

**Key distinction for software:** software does not wear out. Software faults are **systematic**. They are controlled using process rigor (requirements, design, coding rules, verification, testing) rather than statistical probability. Random hardware failures can be quantified with failure rates.

#### Demand Modes and Integrity Metrics

IEC 61508 distinguishes how often a safety function is demanded:

| Mode | Demand Frequency | Metric |
| --- | --- | --- |
| Low demand mode | Demanded rarely (generally no more than about once per year) | Average probability of dangerous failure on demand (PFDavg) |
| High demand or continuous mode | Demanded frequently or operating continuously | Average frequency of dangerous failure per hour (PFH) |

An approximate expression for PFDavg of a single-channel (1oo1) architecture with no diagnostics:

$$PFD_{avg} \approx \frac{\lambda_{DU}\, T_{proof}}{2}$$

where $\lambda_{DU}$ is the rate of dangerous undetected failures and $T_{proof}$ is the proof test interval. This is a simplified model. Real calculations include diagnostic coverage, repair time, architecture (such as 1oo2 and 2oo3), and common cause factors.

Robot safety functions, which are typically demanded frequently or operate continuously, most often use the PFH target.

#### Safety Integrity Levels

IEC 61508 defines four **Safety Integrity Levels (SIL 1 to SIL 4)**. The target failure measure ranges for a safety function in each mode are:

| SIL | Low demand: PFDavg | High demand/continuous: PFH (per hour) |
| --- | --- | --- |
| SIL 1 | $\geq 10^{-2}$ to $< 10^{-1}$ | $\geq 10^{-6}$ to $< 10^{-5}$ |
| SIL 2 | $\geq 10^{-3}$ to $< 10^{-2}$ | $\geq 10^{-7}$ to $< 10^{-6}$ |
| SIL 3 | $\geq 10^{-4}$ to $< 10^{-3}$ | $\geq 10^{-8}$ to $< 10^{-7}$ |
| SIL 4 | $\geq 10^{-5}$ to $< 10^{-4}$ | $\geq 10^{-9}$ to $< 10^{-8}$ |

Related, domain-specific level schemes:

| Standard / Domain | Level Scheme | Relationship |
| --- | --- | --- |
| IEC 61508 (generic) | SIL 1 to SIL 4 | Basis for many sector standards |
| IEC 62061 (machinery) | SIL 1 to SIL 3 (SIL CL) | Machinery sector application of IEC 61508 concepts |
| ISO 13849-1 (machinery) | PL a to PL e (with Categories B, 1, 2, 3, 4) | Alternative route; PL d and PL c are approximately comparable to SIL 2 and SIL 1 by PFH range |
| ISO 26262 (road vehicles) | ASIL A to D (plus QM) | Automotive-specific, based on severity, exposure, controllability |
| ISO 25119 (agricultural) | AgPL a to e | Agricultural and forestry machinery |

**Approximate PL to PFH correspondence** (ISO 13849-1):

| PL | PFH range (per hour) | Approximate SIL equivalent |
| --- | --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ | none |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ | 1 |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ | 1 |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ | 2 |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ | 3 |

Level assignment is derived from the risk assessment and must be verified against the normative text. Higher levels demand stricter architecture, diagnostics, development process, and verification.

### Hazard Identification Techniques

Hazard identification is the activity that populates the inputs of risk estimation. Common techniques:

| Technique | Description | Typical Use in Robotics |
| --- | --- | --- |
| Checklists | Lists of hazard types from standards (mechanical, electrical, thermal, noise, radiation, materials, ergonomic, environment) | Initial machine-level screening |
| Preliminary Hazard Analysis (PHA) | Early, high-level identification of hazards and hazardous events | Concept phase |
| HAZOP (Hazard and Operability study) | Guide-word-based review of deviations in intended operation | Process and workflow review |
| FMEA (Failure Mode and Effects Analysis) | Bottom-up analysis of component failure modes and effects | Hardware and subsystem analysis |
| FTA (Fault Tree Analysis) | Top-down analysis from a hazardous event to its causes | Combining causes of a hazardous event |
| STPA (System-Theoretic Process Analysis) | Control-structure-based analysis of unsafe control actions | Software-intensive and autonomous systems |
| Event Tree Analysis (ETA) | Forward analysis of consequences following an initiating event | Evaluating mitigations and outcomes |
| What-if analysis | Structured brainstorming | Early design reviews |
| Task-based analysis | Analysis of each human task across the lifecycle | Installation, setup, teaching, maintenance, cleaning, troubleshooting |

**Consider all lifecycle phases and modes:** transport, assembly, commissioning, normal operation, setup, teaching, recovery from faults, maintenance, cleaning, and decommissioning. Many injuries in industrial settings occur during non-routine tasks, when guards are bypassed and operators approach the machine.

**Consider reasonably foreseeable misuse:** operators bypassing interlocks for productivity, using the robot for unintended tasks, or taping down an enabling switch. Design must anticipate this behavior.

#### Typical Hazard Categories for Robots

| Category | Example Hazards | Example Harm |
| --- | --- | --- |
| Mechanical | Crushing, shearing, impact, entanglement, ejected parts or tools | Fractures, amputation, lacerations |
| Electrical | Contact with live parts, arc, stored energy in capacitors | Shock, burns, cardiac effects |
| Thermal | Hot surfaces, motors, batteries | Burns |
| Energy storage | Pressurized systems, suspended loads, springs, flywheels | Impact, crushing |
| Battery | Thermal runaway, short circuit | Fire, chemical burns |
| Radiation | Class 3B/4 lasers, UV | Eye injury |
| Noise and vibration | Hearing loss, vibration syndrome | Chronic injury |
| Ergonomic | Awkward postures, repetitive loading | Musculoskeletal injury |
| Environmental | Dust, fumes, explosive atmospheres | Respiratory harm, explosion |
| Software and control | Unexpected start, loss of control, wrong mode, wrong speed, loss of position knowledge | Any of the above |
| Cybersecurity | Unauthorized command or configuration change | Any of the above, via a compromised safety function |
| Human factors | Confusing interface, ambiguous status indication, fatigue | Wrong operator action leading to any of the above |

### Worked Example: Collaborative Pick-and-Place Cell

**System:** A collaborative robot arm loads parts into a machine. An operator replaces material bins and occasionally clears jams inside the shared area.

#### Step 1: Hazard Identification

| ID | Hazard | Hazardous Situation | Hazardous Event | Potential Harm |
| --- | --- | --- | --- | --- |
| H1 | Moving arm | Operator reaches into the workspace to clear a jam | Arm moves while the hand is within the workspace | Crush or impact injury to the hand or arm |
| H2 | Gripper force | Operator's fingers are between the gripper fingers and a part | Gripper closes unexpectedly | Finger crush |
| H3 | Falling load | Operator below a suspended arm with a payload | Brake does not hold when power is removed | Impact injury |
| H4 | Software mode error | Operator in a collaborative zone | Robot runs at full automatic speed in collaboration mode | Impact injury at high speed |

#### Step 2: Risk Estimation (Qualitative, Illustrative)

| ID | Severity | Exposure | Avoidance | Initial Risk | Risk Reduction Needed |
| --- | --- | --- | --- | --- | --- |
| H1 | Serious (S2 if high speed) | Frequent (F2) | Scarcely possible (P2) | High | Yes |
| H2 | Serious (S2) | Frequent (F2) | Possible (P1) | Medium to High | Yes |
| H3 | Serious (S2) | Seldom (F1) | Scarcely possible (P2) | Medium to High | Yes |
| H4 | Serious (S2) | Frequent (F2) | Scarcely possible (P2) | High | Yes |

#### Step 3: Risk Reduction

| ID | Inherent Design (Step 1) | Safety Function (Step 2) | Information (Step 3) |
| --- | --- | --- | --- |
| H1 | Reduced maximum speed, rounded geometry, low-mass tool | Speed and separation monitoring or protective stop via safety laser scanner; or power and force limiting | Floor markings, training |
| H2 | Gripper with limited force, finger guards | Safe force monitoring or enabling device for manual gripper release | Warning label |
| H3 | Counterbalance or lower payload | Safe brake control with brake test; STO | Instruction on safe positioning during maintenance |
| H4 | Mode selection with limited-speed profile in collaborative mode | Safely limited speed (SLS) in collaborative mode with secure mode selection | Mode indicator light |

#### Step 4: Safety Function Specification (for H1)

| Field | Value |
| --- | --- |
| ID | SF-01 |
| Hazardous event | Arm moves at hazardous speed while a person is inside the monitored zone |
| Function | Speed and separation monitoring: reduce speed as distance decreases, protective stop below minimum distance |
| Input | Dual-channel safety-rated laser scanner (illustrative) |
| Logic | Safety controller evaluating zones every cycle |
| Output | Safe stop 1 followed by STO via safety-rated drive |
| Safe state | Drives de-energized, brakes engaged, no motion possible |
| Response time | At most 200 ms from zone violation to the start of deceleration; total stopping time verified by measurement |
| Integrity target | PL d, Category 3 (illustrative, derived from the risk graph) |
| Fault reaction | Any detected sensor or logic fault commands the safe state |
| Reset | Manual reset outside of the protected area |
| Validation | Intrusion tests at multiple approach angles and speeds, stopping-distance measurements, fault injection on scanner channels |

### Software Perspective

#### Software Role

Software can contribute to safety in two opposite ways:

- **As part of a safety function**, implementing monitoring, limits, voting, diagnostics, and state machines.
- **As a source of hazard**, because defects in non-safety code may cause unsafe commands, or interfere with safety code that shares a processor, memory, or bus.

#### Principles for Safety-Related Software

| Principle | Explanation |
| --- | --- |
| Keep the safety function small and simple | Smaller code is easier to analyze, test, and verify |
| Separate safety from non-safety | Use separate processors, safety-rated controllers, or provable partitioning (memory protection, time partitioning) |
| Fail to a defined safe state | Every failure path must be identified and mapped to a reaction |
| Do not trust inputs | Validate range, plausibility, freshness, and sequence of every safety-relevant input |
| Detect faults | Watchdogs, program flow monitoring, memory checks, redundant calculations, cross-channel comparison |
| Bound timing | Define and test worst-case execution time and end-to-end latency for safety paths |
| Deterministic behavior | Avoid unbounded loops, dynamic memory allocation after initialization, and non-deterministic scheduling in safety code |
| Traceability | Link hazards to safety goals, safety requirements, design, code, and tests |
| Use a controlled language subset and coding standard | For example MISRA C or MISRA C++ and static analysis |
| Independent verification | Reviews and tests performed by people not involved in the implementation, at independence levels appropriate to the integrity target |

#### Example: A Minimal Safety Monitor with a Safe-State Latch

The following sketch illustrates the structure of a safety monitor: validate inputs, evaluate the safety condition, latch the safe state on any violation or fault, and require an explicit, validated reset. It is a teaching illustration, not a certified implementation.

```python
from enum import Enum, auto
import time


class State(Enum):
    RUN = auto()
    SAFE_STOP = auto()   # latched safe state


class SafetyMonitor:
    """Teaching illustration of a safety function with a latched safe state.

    Safety function: protective stop when a person is closer than min_distance_m
    or when the distance measurement is invalid, stale, or out of plausible range.
    """

    def __init__(self, min_distance_m, max_age_s, plausible_range_m=(0.0, 10.0)):
        self.min_distance_m = min_distance_m
        self.max_age_s = max_age_s
        self.lo, self.hi = plausible_range_m
        self.state = State.RUN
        self.stop_reason = None

    def _latch_stop(self, reason):
        self.state = State.SAFE_STOP
        self.stop_reason = reason

    def evaluate(self, distance_m, timestamp_s, now_s=None):
        """Return True if motion is permitted."""
        now_s = time.monotonic() if now_s is None else now_s

        if self.state is State.SAFE_STOP:
            return False  # latched: only reset() can release

        # Input validation: never assume the sensor value is trustworthy
        if distance_m is None or distance_m != distance_m:     # None or NaN
            self._latch_stop("invalid measurement")
        elif not (self.lo <= distance_m <= self.hi):
            self._latch_stop("measurement out of plausible range")
        elif now_s - timestamp_s > self.max_age_s:
            self._latch_stop("stale measurement")
        elif distance_m < self.min_distance_m:
            self._latch_stop("person inside protective distance")

        return self.state is State.RUN

    def reset(self, area_confirmed_clear, operator_authenticated):
        """Explicit, conditional reset. Never auto-restart."""
        if self.state is State.SAFE_STOP and area_confirmed_clear and operator_authenticated:
            self.state = State.RUN
            self.stop_reason = None
            return True
        return False


mon = SafetyMonitor(min_distance_m=1.0, max_age_s=0.05)
t0 = 100.0
print(mon.evaluate(2.5, t0, now_s=t0 + 0.01))    # clear, fresh
print(mon.evaluate(0.8, t0, now_s=t0 + 0.02))    # too close
print(mon.evaluate(2.5, t0, now_s=t0 + 0.03))    # still latched
print(mon.reset(area_confirmed_clear=True, operator_authenticated=True))
print(mon.evaluate(2.5, t0 + 0.1, now_s=t0 + 0.11))
```

**Output**

```text
True
False
False
True
True
```

Observations on this structure:

- Every uncertain condition (invalid, stale, out of range) leads to the safe state. The default is to stop, not to continue.
- The safe state is **latched**. A transient reading cannot silently restore motion.
- Reset requires explicit confirmation from outside the hazard zone.
- In a real product, this logic would run on a safety-rated controller in a deterministic language subset, with redundant channels, program-flow monitoring, and formally defined timing. A general-purpose Python process on a non-real-time OS is not appropriate for implementing a safety function.

### Safety Requirements Traceability

A traceable chain connects every hazard to a verified implementation. Gaps in this chain are a common cause of audit findings and a root cause of field incidents.

```mermaid
flowchart TD
    H["Hazard and hazardous event"] --> R["Risk assessment result"]
    R --> SG["Safety goal / safety function requirement"]
    SG --> SR["Technical safety requirements"]
    SR --> A["Architecture and allocation (hardware / software)"]
    A --> IM["Implementation (design, code, configuration)"]
    IM --> V["Verification (review, analysis, test)"]
    V --> VA["Validation (does it reduce the real risk?)"]
    VA --> SC["Safety case / evidence"]
```

**Verification** answers "did we build it right?" against the specification. **Validation** answers "did we build the right thing?" meaning the safety function actually reduces the real hazard in the real environment.

### Safety Case

A **safety case** is a structured argument, supported by evidence, that a system is acceptably safe for a given use in a given environment. A common structure is Goal Structuring Notation (GSN):

```mermaid
flowchart TD
    G0["Goal: The cell is acceptably safe to operate in the defined context"]
    S0["Strategy: Argue over each identified hazard"]
    G1["Goal: H1 risk is reduced to tolerable level"]
    G2["Goal: H2 risk is reduced to tolerable level"]
    G3["Goal: H3 risk is reduced to tolerable level"]
    E1["Evidence: SSM validation report, stopping-distance tests, fault-injection results"]
    E2["Evidence: force measurements against biomechanical limits"]
    E3["Evidence: brake test results, safety analysis"]
    G0 --> S0
    S0 --> G1
    S0 --> G2
    S0 --> G3
    G1 --> E1
    G2 --> E2
    G3 --> E3
```

A safety case includes assumptions about the operating environment, claims, arguments linking claims to evidence, and evidence such as analyses, test records, and review records. It must be maintained as the system changes.

### Autonomous and Learning-Enabled Systems

Concepts in this topic extend to autonomous robots but several complications appear:

- **Hazards from intended functionality:** The system may behave unsafely even when no component has failed, because perception is insufficient or the algorithm misjudges a situation. ISO 21448 (SOTIF, Safety of the Intended Functionality) addresses this class for road vehicles, and the same reasoning applies to other autonomous robots.
- **Unknown operating environments:** The set of hazardous situations cannot be fully enumerated in advance, which makes completeness of hazard identification harder.
- **Machine learning components:** Statistical behavior, limited explainability, and sensitivity to distribution shift make verification harder. A common pattern is a high-integrity **safety monitor** (a simple, verifiable supervisor) constraining a complex, non-safety-rated planner, so the integrity requirement lands on the monitor.
- **Standards under development or recent:** ISO/IEC TR 5469 (functional safety and AI systems), UL 4600 (safety case for autonomous products), and ISO 3691-4 (driverless industrial trucks) address parts of this space. Verify current editions and scope before relying on them.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "A hazard is the same as harm." | A hazard is a potential source of harm. Harm is the actual injury or damage |
| "Safe means no risk." | Safe means no unacceptable risk. Residual risk always exists |
| "Redundancy always means safety." | Redundancy with common cause failures or without diagnostics may add little. Architecture and diagnostics matter |
| "Software is reliable because it doesn't wear out." | Software has systematic faults, which are controlled through process and verification rather than statistics |
| "Emergency stop is the whole safety system." | E-stop is a complementary measure. Safeguarding and protective measures are required for foreseeable hazards |
| "Passing functional tests proves safety." | Safety requires fault analysis, robustness, timing, diagnostics, and validation under foreseeable misuse |
| "Warnings and training are enough." | Information for use is the least effective step and cannot replace design and safeguarding for severe hazards |
| "A certified component makes the system certified." | Component certification contributes evidence. System-level integration, architecture, and validation remain required |
| "SIL and PL are the same." | They are related but defined in different standards with different methods, parameters, and requirements |
| "Safety and security are separate." | Security failures (for example, unauthorized configuration changes) can disable safety functions. They must be analyzed together |

### Practical Checklist

1. Define the intended use, reasonably foreseeable misuse, users, environment, and lifecycle phases.
2. Identify hazards, hazardous situations, and hazardous events using several techniques, covering all tasks and modes.
3. Estimate risk using severity, exposure, event likelihood, and avoidance, following the applicable standard.
4. Apply the three-step risk reduction order: inherent design, safeguarding, information.
5. Define each safety function with its trigger, safe state, response time, integrity target, fault reaction, and reset behavior.
6. Calculate safety distances and timing budgets from measured response and stopping times.
7. Allocate integrity (SIL, PL, ASIL, or equivalent) and select architecture with diagnostics and common-cause mitigation.
8. Keep safety-related software small, isolated, deterministic, and verified to the required rigor.
9. Maintain full traceability from hazard to safety goal to requirement to code to test.
10. Validate in the real environment, including fault injection and foreseeable misuse.
11. Compile the safety case, record residual risk, and re-assess whenever the design, software, or environment changes.

**Key Points**

- **Harm** is the damage. A **hazard** is the potential source. A **hazardous event** is the occurrence that can cause harm in a hazardous situation. **Risk** combines severity and probability of harm.
- Probability of harm is shaped by exposure, event occurrence, and possibility of avoidance, and each factor suggests different mitigations.
- Safety means freedom from **unacceptable** risk. Tolerable and residual risk are explicit, documented, and justified concepts rather than zero risk.
- Risk reduction follows a priority order: inherently safe design, then safeguarding and safety functions, then information for use.
- A **safety function** is tied to a specific hazardous event, has a defined safe state and response time, spans sensing, logic, and actuation, and carries an integrity target (SIL, PL, ASIL).
- Response time and stopping time convert directly into required safety distance, so software latency affects physical safety.
- The safe state is hazard-specific and not always de-energization. Some systems require fail-operational or degraded behavior.
- Software faults are systematic and are controlled by rigorous process, simple deterministic design, isolation from non-safety code, and independent verification.
- Traceability from hazard to verified implementation, together with a maintained safety case, is the evidence that risk has been reduced to a tolerable level.
- Standards, level definitions, and numeric tables vary by edition and domain. Treat values here as illustrative and confirm against the applicable normative documents.

**Conclusion**

Hazard, harm, risk, and safety function form the vocabulary and logic of functional safety. Hazards are identified, risk is estimated and evaluated against tolerable criteria, and safety functions are specified to bring residual risk to an acceptable level, each with a defined safe state, timing, and integrity target. In robotics and automation, software and hardware together implement these functions, and their correctness depends on disciplined requirements, architecture, verification, and validation traced back to the original hazards.

**Related Topics**

- Hazard Analysis and Risk Assessment (HARA) methods
- Safety Integrity Levels, Performance Levels, and ASIL allocation
- Safety architectures: redundancy, diagnostics, and common cause failure analysis
- Fault Tree Analysis, FMEA, and STPA in practice
- Safe state design, fault reaction, and degraded modes
- Safety-rated sensors, safety PLCs, and safe drives (STO, SS1, SLS)
- Collaborative robot safety: ISO 10218, ISO/TS 15066, and power and force limiting
- Mobile robot safety: ISO 3691-4 and ANSI/RIA R15.08
- Safety-related software development: coding standards, static analysis, and WCET analysis
- Safety of the Intended Functionality (SOTIF) and safety of machine learning components
- Safety cases and Goal Structuring Notation
- Cybersecurity and functional safety co-engineering (IEC 62443 and ISO/SAE 21434)