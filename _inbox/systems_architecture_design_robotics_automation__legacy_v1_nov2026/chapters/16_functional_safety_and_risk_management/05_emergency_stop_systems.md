## Emergency Stop Systems


### Overview

An **emergency stop (E-stop) system** is a protective measure that lets a person rapidly bring a hazardous machine, robot, or process to a safe condition when a dangerous situation arises or is imminent. In robotics and automation, the E-stop is the last line of human-initiated defense: it must work when normal control, software, or the operator's plan has failed.

Key normative concepts:

- **Emergency stop function:** a function intended to avert arising or reduce existing hazards to persons, damage to machinery, or work in progress, initiated by a single human action (ISO 13850, "Safety of machinery: Emergency stop function, principles for design").
- **Complementary protective measure:** the E-stop is **not** a primary safeguard. Guards, light curtains, and interlocks must prevent access to hazards in normal operation. The E-stop supplements them.
- **Functional safety context:** the E-stop is usually implemented as a **safety function** with a required performance level (PL per ISO 13849-1) or safety integrity level (SIL per IEC 62061 and IEC 61508).

**Key Points**

- Stop categories (IEC 60204-1) define *how* motion is stopped and whether power remains available.
- An E-stop must override all other functions and modes, and its reset must never cause a restart by itself.
- Implementation typically relies on redundant, monitored hardware (safety relays or safety PLCs), because a single-channel software-only E-stop cannot generally meet required integrity levels.
- Standards and exact requirements change between editions and jurisdictions, so verify against current editions and local regulation.

---

### 1. Normative Framework

| Standard | Scope |
| --- | --- |
| **ISO 13850** | E-stop function: design principles, requirements, reset behavior |
| **IEC 60204-1** | Electrical equipment of machines: stop categories, E-stop devices, colors |
| **ISO 13849-1 / -2** | Safety-related parts of control systems: PL, categories, validation |
| **IEC 62061** | Functional safety of machinery control systems (SIL-based) |
| **IEC 61508** | Generic functional safety of E/E/PE systems |
| **ISO 10218-1 / -2** | Industrial robots: robot and system safety, including E-stop requirements |
| **ISO/TS 15066** | Collaborative robot operation (supplements ISO 10218) |
| **IEC 60947-5-5** | Electrical E-stop devices with mechanical latching function |
| **ISO 13851** | Two-hand control (related, not an E-stop) |
| **ANSI/RIA R15.06, NFPA 79, ANSI B11** | North American equivalents and complements |
| **Machinery Directive 2006/42/EC** (EU) and the Machinery Regulation (EU) 2023/1230 | Legal framework; the Regulation replaces the Directive with a transition period. [Unverified: check current application dates] |

Requirement details (for example, mandated performance level for robot E-stops) depend on the standard edition and risk assessment outcome.

---

### 2. Stop Categories (IEC 60204-1)

| Category | Behavior | Typical use |
| --- | --- | --- |
| **Stop 0** | Immediate removal of power to the actuators (uncontrolled stop). Brakes engage. | Hazards where immediate energy removal is safest, or where power-off is the safe state |
| **Stop 1** | Controlled deceleration with power available to achieve the stop, then power removed when standstill is reached | Robots, heavy inertia loads, where uncontrolled coasting or dropping would be hazardous |
| **Stop 2** | Controlled stop with power **remaining** available to the actuators at standstill (holding position under control) | Not permitted as an E-stop where the hazard requires power removal; used for protective stops |

**Emergency stop must be Stop 0 or Stop 1.** Category 2 is not acceptable for an emergency stop by IEC 60204-1 requirements, because it leaves the drive energized at standstill.

**Choosing between 0 and 1** is a risk-assessment decision:

- Stop 0 has minimum reaction time but may cause load drop, tool crash, or mechanical damage on high-inertia axes.
- Stop 1 gives a shorter *travel* on many axes (a controlled ramp can stop faster than coasting with a weak brake) but depends on drive electronics working during the stop. A **time-limited** Stop 1 must guarantee power removal after a maximum delay even if the drive fails to decelerate, typically implemented by a safety relay with a delay-on-release output.

**Stopping time and distance model.** For an axis with speed $v_0$ and constant deceleration $a$:

$$t_{stop} = \frac{v_0}{a}, \qquad s_{stop} = \frac{v_0^2}{2a}$$

The total time from actuation to standstill includes device and logic delays:

$$T_{total} = t_{device} + t_{logic} + t_{actuator\ response} + t_{stop}$$

Safety distances to hazards are computed from the *total* stopping performance, measured on the real machine (the ISO 13855 approach for approach speeds applies to presence-sensing devices, but the same measurement principle is used to validate E-stop stopping distances).

---

### 3. Device Requirements

#### 3.1 E-Stop Pushbutton (IEC 60947-5-5, ISO 13850)

- **Color:** red actuator on a yellow background.
- **Shape:** mushroom head, positively latching on actuation.
- **Direct opening action (positive break):** contacts open by direct mechanical linkage, even if springs fail or contacts weld.
- **Latching:** stays in the actuated position until manually reset (twist, pull, or key release). Reset alone must not restart the machine.
- **Accessibility:** within immediate reach at every operating position, visible and unobstructed.
- **Independence from normal modes:** functional in all operating modes (automatic, manual, teach, maintenance), and cannot be bypassed by a mode selector.

#### 3.2 Other Actuator Types

| Device | Use | Notes |
| --- | --- | --- |
| **Pull-cord (rope) switch** | Long conveyors and extended lines | Must trip from any point along the rope, with rope-break and slack detection |
| **Wireless E-stop** | Mobile robots, cranes, remote operation | Requires safety-rated communication (for example, black channel with cyclic heartbeat, watchdog) with defined loss-of-link reaction |
| **Foot switch** | Special applications | Must be designed to avoid unintended actuation, and enabling devices differ from E-stops |
| **Enabling (three-position) switch** | Teach mode and collaborative work | Not an E-stop: function is permissive, with a middle position allowing motion and release or panic squeeze stopping it |
| **Software or HMI button** | Auxiliary | **Cannot** replace a hardware E-stop; touchscreen soft buttons are not acceptable as the sole E-stop device |

#### 3.3 Prohibited or Discouraged Practices

- Using the E-stop as the normal way to stop the machine.
- Sharing the E-stop chain with non-safety signals.
- Wiring a single-contact device to a safety input claiming a high PL.
- Placing an E-stop where it can be blocked by the hazard or equipment movement.

---

### 4. System Architecture

#### 4.1 Functional Chain

```mermaid
flowchart LR
    A[E-stop devices: dual-channel contacts] --> B[Safety logic: relay, safety PLC, or safety drive]
    B --> C[Output stage: redundant contactors or STO]
    C --> D[Actuators: motors, valves, brakes]
    D --> E[Hazard removed or reduced]
    B --> F[Diagnostics and reset logic]
    F --> B
    G[Reset button: manual, monitored] --> F
```

The safety function is the entire chain: sensor (device), logic (evaluation), and final element (power interruption). The achieved PL is limited by the weakest subsystem.

#### 4.2 Typical Implementations

| Implementation | Description | Typical suitability |
| --- | --- | --- |
| **Hard-wired safety relay** | Dual-channel input, redundant force-guided relays, monitored feedback (EDM: external device monitoring) | Simple machines, single zones |
| **Configurable safety controller** | Programmable safety module for moderate I/O counts | Multiple zones with limited logic |
| **Safety PLC (for example, IEC 61508-certified)** | Safety-rated CPU pair, safe I/O, safety bus (PROFIsafe, CIP Safety, FSoE) | Complex cells, distributed lines |
| **Safety-rated drive functions** | **STO** (Safe Torque Off), **SS1** (Safe Stop 1), **SS2**, **SBC** (Safe Brake Control), **SLS**, **SOS** per IEC 61800-5-2 | Direct implementation of stop categories inside the drive |
| **Robot controller safety interface** | Dual-channel E-stop inputs and outputs on the robot controller, with an internal safety CPU | Industrial robots and cobots |

**Mapping of stop categories to safe drive functions:**

- Stop 0 corresponds to **STO** (removing torque-producing energy) with brakes applied.
- Stop 1 corresponds to **SS1** (controlled ramp, then STO), with a time-monitored ramp or speed-monitored ramp.
- Stop 2 corresponds to **SS2** (controlled stop then safe operating stop, SOS).

#### 4.3 Redundancy and Diagnostics

Dual-channel wiring with **cross-fault detection** detects short circuits between channels and wire faults. Typical techniques:

- **Test pulses (OSSD-style pulsed outputs):** the safety module emits distinct pulse patterns per channel; a cross-short changes the pattern and is detected.
- **Discrepancy time monitoring:** the two channels must change state within a defined window (for example, 100 ms to 500 ms); longer disagreement signals a fault (a stuck contact or a broken wire).
- **Feedback loop (EDM):** monitoring contacts of the output contactors are wired into the reset circuit so a welded contact prevents re-enabling.
- **Periodic proof test** of the E-stop button (actuate at defined intervals) to reveal dangerous undetected faults, needed particularly for Category 1 or 2 architectures where the E-stop is rarely actuated.

#### 4.4 Wiring Principles

- **Normally closed (NC) contacts** wired in series, so that a broken wire or lost power causes a stop ("fail-safe" design). Never use normally open contacts as the primary safety signal.
- **Two independent channels** from each device to the logic.
- **Separation and shielding:** avoid running E-stop wiring alongside high-power cables that could cause common-cause faults.
- **De-energize-to-trip:** the safe state is reached when energy is removed. Where hazards require energy to remain (for example, clamping loads), design an appropriate alternative (see Section 8).

---

### 5. Reset and Restart Behavior

Requirements from ISO 13850 and IEC 60204-1 (paraphrased):

1. **Releasing the E-stop actuator must not restart the machine.** It only *permits* a restart.
2. **A separate, deliberate reset action** is required, ideally from a location with a clear view of the danger zone.
3. **A start command after reset** is also required. Reset and start are distinct operations.
4. The reset must be **manual** (monitored manual reset) with edge-triggered detection (the reset signal is recognized on the falling edge of a press-and-release), which prevents a stuck reset button from defeating the function.
5. Robot programs should resume only after an explicit restart, with checks that the robot's position and process state are safe to continue.

**Reset logic as a state machine:**

```mermaid
stateDiagram-v2
    [*] --> Ready
    Ready --> EStopActive: estop_pressed
    EStopActive --> EStopActive: estop_still_pressed
    EStopActive --> WaitReset: estop_released AND channels_consistent
    WaitReset --> Ready: reset_pressed_and_released
    WaitReset --> EStopActive: estop_pressed
    EStopActive --> Fault: discrepancy_timeout OR feedback_fault
    Fault --> WaitReset: fault_cleared AND diagnostics_ok
```

Key design points:

- Reset is accepted only if both channels are consistent and feedback contacts confirm the output stage de-energized.
- The controller performs a safe restart: after reset, outputs remain off until the operator issues a normal start.
- Resetting must not initiate motion (particularly for robots that could resume a previously interrupted trajectory).

---

### 6. Performance Level (ISO 13849-1) Considerations

#### 6.1 Determining Required PL

The required performance level $PL_r$ is set through risk assessment using the ISO 13849-1 risk graph, based on:

- **S** (severity of injury): S1 slight, S2 serious
- **F** (frequency and exposure): F1 seldom, F2 frequent to continuous
- **P** (possibility of avoiding the hazard): P1 possible under specific conditions, P2 scarcely possible

$PL_r$ ranges from **a** to **e**. Many E-stop functions on industrial machinery are specified at **PL c** or **PL d**, and robots under ISO 10218-1 commonly require **PL d with Category 3**. [Inference: the required level for a specific machine must come from its own risk assessment; these are common conventions, not universal values.]

#### 6.2 Achieving the PL

The achieved PL depends on:

| Factor | Description |
| --- | --- |
| **Category** (B, 1, 2, 3, 4) | Structure and fault behavior of the architecture |
| **MTTF$_d$** (mean time to dangerous failure per channel) | Low (3 to <10 years), medium (10 to <30), high (30 to 100 years) |
| **DC$_{avg}$** (average diagnostic coverage) | None (<60%), low (60 to <90%), medium (90 to <99%), high (≥99%) |
| **CCF** (common cause failure) | A score of at least 65 points from the Annex F measures is required for Categories 2 to 4 |

Category 3 (single-fault tolerance with fault detection where reasonably practicable) and Category 4 (single-fault tolerance with fault accumulation detection) are common for E-stop chains. The mapping from category, MTTF$_d$, and DC$_{avg}$ to PL is given in ISO 13849-1 tables, and calculation tools such as SISTEMA are widely used.

#### 6.3 Probability of Dangerous Failure

PL is tied to the average probability of a dangerous failure per hour (PFH$_d$):

| PL | PFH$_d$ (1/h) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

For a series chain of subsystems (input device, logic, output), the PFH$_d$ values add approximately:

$$PFH_{d,total} \approx PFH_{d,input} + PFH_{d,logic} + PFH_{d,output}$$

**Example.** Input device (dual-channel, certified) $PFH_d = 2\times10^{-8}$; safety relay $PFH_d = 1\times10^{-8}$; two contactors with feedback $PFH_d = 3\times10^{-8}$. Total:

$$PFH_{d,total} \approx (2 + 1 + 3)\times10^{-8} = 6\times10^{-8} \text{ 1/h}$$

which falls in the PL e band. The achieved PL additionally requires that the structural conditions of the claimed Category (and CCF measures) are satisfied, since the PFH$_d$ numbers alone do not suffice.

#### 6.4 SIL Alternative (IEC 62061)

SIL 1 to SIL 3 for machinery, with target PFH ranges. Rough correspondence: PL c to SIL 1, PL d to SIL 2, PL e to SIL 3. The correspondence is approximate, and the standards use different methods (architecture constraints via hardware fault tolerance and safe failure fraction versus categories and DC).

---

### 7. Application in Robotics

#### 7.1 Industrial Robot E-Stop Integration (ISO 10218-1)

- Robot controllers provide **dual-channel E-stop inputs** and typically **outputs** so the robot's own E-stop state can be propagated to the cell.
- The teach pendant carries a dedicated E-stop and an enabling device.
- The cell E-stop chain integrates the robot, external axes, tooling, conveyors, and peripheral equipment through a common safety controller.
- **Protective stops** (from light curtains, door interlocks, area scanners) use a separate circuit from E-stops. The robot may resume automatically after a protective stop depending on the risk assessment, while an E-stop requires manual reset.
- Robots commonly implement E-stop as **Stop 1** (controlled deceleration on the programmed path or with a category 1 ramp) or **Stop 0**, according to the manufacturer's defined categories. Some vendors use different labeling (for example, path-maintaining stop versus non-path-maintaining stop), so consult vendor documentation.

#### 7.2 Collaborative Robots

Cobots typically have a controller E-stop and a pendant E-stop, but collaboration relies primarily on power and force limiting, speed and separation monitoring, safety-rated monitored stop, and hand guiding (ISO 10218-1/-2 and ISO/TS 15066). The E-stop remains available, and the risk assessment determines its placement and whether a wearable or wireless E-stop is needed.

#### 7.3 Mobile Robots and AGVs (ISO 3691-4, ANSI/RIA R15.08)

- On-vehicle E-stop buttons on multiple sides, plus wireless remote E-stop for fleet-level stops.
- **Safe stopping distance** must account for the vehicle's mass, speed, floor conditions, and load: $s_{stop} = \frac{v^2}{2\mu g}$ (friction-limited upper bound on deceleration, where $\mu$ is the effective friction coefficient).
- **Fleet-wide E-stop** through a wireless safety signal must define the behavior when the link is lost, typically an automatic stop.
- Brakes must hold on slopes and after power loss (spring-applied, electrically released brakes are typical).

#### 7.4 Gravity and Stored Energy Hazards

| Hazard | Design consideration |
| --- | --- |
| **Vertical axis dropping** | Spring-applied holding brake, monitored by SBC. Stop 0 with a brake is normal. |
| **Hydraulic and pneumatic energy** | Safe exhaust and pressure relief valves, load-holding valves (counterbalance), dual-channel valve control |
| **Stored electrical energy** | Discharge or dynamic braking to ensure safe voltage levels |
| **Rotating inertia** | Brake capability sized for the worst-case inertia, and periodic brake tests |
| **Clamped workpieces and grippers** | Do not release the load on E-stop unless release is the safe state. Use gripper designs that hold on power loss. |

E-stop on a vertical axis with an unbraked motor removal of torque leads to load fall, so mechanical holding is mandatory where such a hazard exists.

---

### 8. Design Guidelines

1. **Base the design on the risk assessment** (ISO 12100) to determine the required PL, stop category, and E-stop locations.
2. **Provide E-stops at all operator positions and access points**, including teach pendants, control stations, and cell entrances, so no operator needs more than a few steps to reach one.
3. **Wire dual-channel NC circuits** with cross-fault detection, and use certified, force-guided components.
4. **Use a safety-rated logic solver**, and avoid routing the E-stop through standard PLC logic.
5. **Realize the stop through two independent means of energy interruption** (redundant contactors or STO channels).
6. **Choose stop category by hazard analysis:** category 1 (SS1) for high-inertia or load-carrying axes, and category 0 where immediate torque removal is safer.
7. **Guarantee time limits:** the maximum time from activation to the safe state must be known, bounded, and validated.
8. **Separate E-stop from process interlocks:** the E-stop does not depend on process-specific conditions.
9. **Design safe reset** as described in Section 5, from a location with a view of the danger zone.
10. **Mark and document** the zones each E-stop affects (an E-stop zone map). In multi-zone systems, define which devices stop which equipment, and ensure that stopping one zone does not create a hazard in another (for example, stopping a robot while a conveyor keeps feeding parts into its workspace).
11. **Protect against bypass:** key-controlled or code-controlled maintenance bypasses are permitted only under controlled conditions, with alternative protective measures.
12. **Validate and test** at commissioning and periodically (see Section 9).

**Multi-zone example.** A cell with a robot zone (R), a conveyor zone (C), and a shared operator station (O). The E-stop at O stops R and C together. A local E-stop at R stops R and, by the risk assessment, also stops the infeed side of C, so parts do not continue to enter the robot's workspace, while C's discharge side may keep running to avoid jams that create their own hazards.

---

### 9. Verification, Validation, and Maintenance

#### 9.1 Verification and Validation (ISO 13849-2)

- **Design verification:** calculate PL (for example, with SISTEMA), check category structure, CCF measures, and software safety requirements.
- **Functional validation:** actuate every E-stop device and confirm the intended stop, category, and outputs.
- **Fault injection:** simulate wire breaks, short circuits between channels, welded contacts, and channel disagreements, and verify the system detects them and enters the safe state.
- **Stopping performance measurement:** measure stopping time and distance under worst-case conditions (maximum speed, maximum payload, worst-case brake wear), using repeated trials to capture variance.
- **Wireless and network testing:** communication loss, latency, and interference tests.
- **Documentation:** wiring diagrams, safety function specifications, PL calculations, and validation records.

#### 9.2 Periodic Proof Testing

- Actuate each E-stop device at intervals defined in the risk assessment and manufacturer instructions (often at least every few months, or more frequently for Category 1 and 2 style architectures with low demand rates). [Inference: interval is application-specific.]
- Test brakes and holding functions.
- Inspect for damage, blocked access, and unauthorized modifications.
- Record results, and re-validate after any change to hardware, wiring, or safety logic.

#### 9.3 Software Considerations

Safety logic in a safety PLC follows **IEC 61131-6** and the software requirements of ISO 13849-1 clause 4.6 or IEC 61508-3: restricted language subsets (limited variability languages such as ladder, function block), safety function blocks (for example, PLCopen Safety function blocks such as `SF_EmergencyStop`), version control, review, and full re-validation after change.

**Example (PLCopen-style structured text, illustrative):**

```iecst
(* Illustrative use of a certified emergency stop function block.
   Actual block names, parameters, and behavior depend on the vendor's
   certified safety library. *)
VAR
    estop_ch1, estop_ch2 : BOOL;   (* NC dual-channel inputs *)
    reset_btn           : BOOL;
    estop_fb            : SF_EmergencyStop;
    safe_out            : BOOL;
END_VAR

estop_fb(
    Activate           := TRUE,
    S_EStopIn          := estop_ch1 AND estop_ch2,  (* vendor blocks usually take channels separately *)
    S_StartReset       := FALSE,
    S_AutoReset        := FALSE,   (* manual reset required *)
    Reset              := reset_btn);

safe_out := estop_fb.S_EStopOut;   (* drives safe output, e.g. STO *)
```

The example shows structure only: certified libraries handle channel discrepancy, reset edge detection, and diagnostics internally, and the application should not reimplement them in standard code.

---

### 10. Numerical Example: Stopping Distance Check

A robot arm axis with tool tip speed $v_0 = 1.5$ m/s at the maximum programmed speed. Measured worst-case deceleration under Stop 1 is $a = 6$ m/s². Device and logic delay: $t_{device} + t_{logic} = 20$ ms. Contactor and drive response: 40 ms.

Distance traveled during reaction (constant speed):

$$s_{react} = v_0 \cdot (0.02 + 0.04) = 1.5 \times 0.06 = 0.09 \text{ m}$$

Braking distance:

$$s_{brake} = \frac{v_0^2}{2a} = \frac{1.5^2}{2 \times 6} = 0.1875 \text{ m}$$

Total stopping distance:

$$s_{total} = 0.09 + 0.1875 \approx 0.28 \text{ m}$$

Stopping time:

$$T_{total} = 0.06 + \frac{1.5}{6} = 0.31 \text{ s}$$

The cell's fence, fixtures, and operator positions must keep the minimum clearance to any hazard beyond this measured stopping distance, with additional margin for measurement uncertainty, brake wear, and payload variation. **Stop 0 comparison:** if brakes provide $a = 10$ m/s² but the tool could break or the arm could drop a load, the shorter distance may still be unacceptable for hazard reasons other than distance. The category is chosen on the full hazard picture.

**Python check of stopping distance across payload cases:**

```python
def stopping(v0, a, t_react):
    s_react = v0 * t_react
    s_brake = v0**2 / (2 * a)
    return s_react + s_brake, t_react + v0 / a

cases = {
    "no payload":   dict(v0=1.5, a=8.0, t=0.06),
    "nominal":      dict(v0=1.5, a=6.0, t=0.06),
    "max payload":  dict(v0=1.5, a=4.0, t=0.06),
    "worn brake":   dict(v0=1.5, a=3.0, t=0.06),
}
for name, c in cases.items():
    s, t = stopping(c["v0"], c["a"], c["t"])
    print(f"{name:12s} s = {s:.3f} m   t = {t:.3f} s")
```

**Output:**



```
no payload   s = 0.231 m   t = 0.248 s
nominal      s = 0.278 m   t = 0.310 s
max payload  s = 0.371 m   t = 0.435 s
worn brake   s = 0.465 m   t = 0.560 s
```

The design distance should be based on the worst credible case (here 0.465 m plus margin), not the nominal case.

---

### 11. Common Pitfalls

- **Using a single-channel or normally open E-stop circuit,** so a wire break or fault goes undetected.
- **Reset that restarts the machine automatically,** or a reset that can be held closed and bypass the monitoring.
- **E-stop routed through standard (non-safety) PLC logic** or through a network without a certified safety protocol.
- **Soft or HMI-only E-stop,** or E-stop wired to a software input flag.
- **Confusing protective stops, enabling devices, and E-stops.** Each has different reset and function requirements.
- **Ignoring stored energy and gravity** (dropped loads, gripper release, pressure release causing motion).
- **Zone mapping errors,** in which stopping one machine creates a hazard in an adjacent one (for example, a downstream machine keeps feeding).
- **No proof testing,** so a failed contact or stuck device stays undetected for years.
- **Stop category chosen without hazard analysis,** leading to unexpected crashes or overtravel.
- **Bypassing E-stops for commissioning** and never restoring them.
- **Unvalidated wireless E-stop,** with undefined loss-of-link behavior or interference susceptibility.
- **Stopping distance validated only at nominal conditions,** not with worst-case load, speed, and brake wear.
- **Blocking or obscuring devices** with fixtures, cables, or added equipment after installation.
- **Post-installation changes without re-validation** of the safety function and PL calculation.

---

### 12. Comparison with Related Safety Functions

| Function | Trigger | Purpose | Reset |
| --- | --- | --- | --- |
| **Emergency stop** | Deliberate human action (button, cord) | Avert or reduce arising hazards | Manual, latched, separate restart |
| **Protective stop** | Sensor (door interlock, light curtain, scanner) | Stop on presence detection | May be automatic depending on risk assessment |
| **Safe torque off (STO)** | Safety function input | Remove motor torque | Depends on the initiating function |
| **Enabling device** | Held in middle position | Permit hazardous motion in teach or maintenance | Release or panic squeeze stops |
| **Emergency switching off** | Deliberate action | Remove electric shock, fire, or burn hazards by disconnecting power (IEC 60204-1) | Manual, latched |
| **Speed and separation monitoring** | Distance sensing | Collaborative operation | Automatic within defined limits |

**Emergency switching off versus emergency stop.** The two are distinct in IEC 60204-1: emergency switching off addresses **electrical** hazards (shock, arcing, fire) by disconnecting the supply, whereas the E-stop addresses **mechanical and process** hazards from movement. The device appearance is the same (red mushroom on yellow), so the function and labeling must be clearly defined in the design.

---

**Conclusion**

Emergency stop systems must guarantee that a single human action drives a machine to its safe state, in every mode, even when parts of the control system have failed. That requires dual-channel, monitored, fail-safe hardware, a stop category (0 or 1) selected from the hazards, safe stored-energy handling, a deliberate reset separate from restart, and a performance level or SIL justified by risk assessment and demonstrated by calculation, fault-injection testing, and stopping-distance measurement. Ongoing proof tests, change control, and zone-aware design keep the function effective over the machine's life. Requirements vary by machine type, standard edition, and jurisdiction, so final designs must be verified against current standards and reviewed by qualified safety engineers.

**Related Topics**

- ISO 12100 risk assessment and risk reduction methodology
- ISO 13849-1 performance level calculation and SISTEMA workflow
- IEC 62061 and IEC 61508 SIL determination and architecture constraints
- Safe drive functions (STO, SS1, SS2, SBC, SLS, SOS) per IEC 61800-5-2
- Safety PLCs, safety buses (PROFIsafe, CIP Safety, FSoE), and black-channel principle
- Robot safety standards ISO 10218 and ISO/TS 15066
- Protective devices: light curtains, safety laser scanners, interlock switches
- Enabling devices and hold-to-run controls
- Wireless and mobile E-stop systems for AGVs and AMRs
- Lockout/tagout and energy isolation
- Proof test intervals and dangerous undetected failure analysis
- Safe stopping distance and machine stopping-time measurement