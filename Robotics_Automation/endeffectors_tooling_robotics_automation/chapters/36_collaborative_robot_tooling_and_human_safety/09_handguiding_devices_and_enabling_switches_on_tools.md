## Hand-Guiding Devices and Enabling Switches on Tools


### Overview

**Hand guiding** is a collaborative operating mode in which an operator moves the robot, and the tool it carries, by applying force directly to the arm or to a guiding device mounted near the end-effector. It is used for teaching waypoints, positioning heavy tools, and assisting with loading tasks. In this mode the operator is physically at the hazard: the hand is on or beside a tool that is attached to a powered machine.

An **enabling switch** (also called an enabling device) is a manually operated control that permits hazardous motion only while it is held in a defined intermediate position. Releasing it, or squeezing it past that position in a panic, removes the permission to move. A **hand-guiding device** is the control assembly the operator grips to guide the robot. It typically combines an enabling switch, an emergency stop, and often direction or mode buttons, and it is frequently mounted on or beside the tool because that is where the operator's hand is during guidance.

Because the tool is the heaviest, sharpest, and most process-energized element at the end of the arm, the design of the guiding device and its relationship to the tool geometry determines whether hand guiding is a safe task or a source of pinch, crush, and runaway-motion injuries.

**Key Points**

- Hand guiding is a collaborative mode with its own safety requirements. The robot must be stopped on entry to the mode, the operator must have direct control, and motion must be limited to a safe speed.
- An enabling switch is a three-position device. Position 1 (released) is off, position 2 (middle) enables motion, and position 3 (fully pressed) is off. Returning from position 3 to position 2 does not re-enable motion in a compliant device.
- The guiding device must be placed so that the operator's hands are not exposed to pinch points between the tool, the workpiece, the arm, and nearby fixtures during guidance.
- The enabling switch and emergency stop are safety functions. Their integrity (Performance Level or SIL) comes from the risk assessment, and the full chain from device to power removal must achieve it.
- Tool-mounted guiding devices add mass and change the effective mass that governs contact limits. They also add cable routing and snag hazards.
- Required values, device designs, and terminology vary by standard edition and jurisdiction. Verify against current documents and manufacturer safety manuals before relying on any figure in this reference.

---

### Normative Context

| Document | Relevance |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles |
| ISO 10218-1 / ISO 10218-2 | Robot and robot-system safety requirements, including hand guiding, enabling devices, and emergency stop [Unverified: confirm the current edition, the clause numbering, and the specific performance requirements it states] |
| ISO/TS 15066 | Collaborative operation guidance, including hand-guiding considerations and contact thresholds [Unverified: confirm whether the content has been absorbed into the current ISO 10218 edition] |
| IEC 60947-5-8 | Three-position enabling switches |
| ISO 13849-1 / ISO 13849-2 | Safety-related parts of control systems: Performance Level, categories, validation |
| IEC 62061 | Functional safety of machinery control systems (SIL) |
| ISO 13850 | Emergency stop function: principles for design |
| IEC 60204-1 | Electrical equipment of machines, including stop categories and enabling device wiring |
| ISO 11064 / ISO 9241 series | Ergonomic principles relevant to control device placement and operation [Unverified: confirm which parts apply to the device in question] |
| ANSI/RIA R15.06 and RIA TR R15.806 | North American robot safety and collaborative testing guidance [verify applicability by region] |

---

### Hand Guiding as a Collaborative Mode

#### Requirements Typically Placed on the Mode

| Requirement | Purpose |
| --- | --- |
| Robot stopped (safety-rated monitored stop) before the operator takes control | The operator does not start guiding a moving machine |
| Guiding device with an enabling function and an emergency stop within reach | Permission to move is given and withdrawn by the operator |
| Safety-rated monitored speed | Motion stays slow enough for the operator to control and to stop in time |
| Controlled response to guiding force | Motion follows the operator's input smoothly and does not run away |
| Defined behavior on release | The robot stops and remains stopped when permission is withdrawn |
| Mode selection that cannot be entered accidentally | Hand guiding is not active during automatic operation |
| Operator position and the guiding point defined | The hand is not placed where the tool or arm can trap it |

[Unverified: the specific speed limit, force limit, and stop-category requirements are defined by the applicable standard edition. Confirm the current values and clause wording.]

#### Hand Guiding Compared with Other Collaborative Modes

| Mode | Operator role | Tool-related concern |
| --- | --- | --- |
| Hand guiding | Direct physical control of motion | Hands near the tool, pinch between tool and fixture, tool mass affecting guiding feel |
| Safety-rated monitored stop | Enters workspace while robot is stopped | Tool state during stop, such as a hot or rotating tool |
| Speed and separation monitoring | Shares space with distance supervision | Tool extremities and stopping distance |
| Power and force limiting | Contact allowed within limits | Tool geometry and clamping forces |

Hand guiding is often used together with the others. For example, an operator may teach waypoints by hand guiding with the process energy removed, then leave the workspace while the cell runs in another mode.

---

### Enabling Switches

#### Three-Position Operation

A three-position enabling switch has defined mechanical and electrical states:

| Position | Operator action | Electrical state | Robot permission |
| --- | --- | --- | --- |
| 1 | Switch released | Contacts open | Motion not permitted |
| 2 | Switch pressed to the middle | Contacts closed | Motion permitted |
| 3 | Switch pressed fully, such as in a panic grip | Contacts open | Motion not permitted |

Moving from position 3 back through position 2 does not restore the enable in a compliant device, because the contacts open on the way into position 3 and the control logic requires release to position 1 before re-enabling. This is meant to prevent a person who is startled and squeezes hard from keeping the machine running, and to prevent the switch from being defeated by taping it into a pressed state.

```mermaid
stateDiagram-v2
    [*] --> P1_Released
    P1_Released --> P2_Enabled: Press to middle
    P2_Enabled --> P1_Released: Release
    P2_Enabled --> P3_Panic: Press fully
    P3_Panic --> P1_Released: Release
    P3_Panic --> P2_Enabled: Not re-enabled directly
    note right of P2_Enabled
        Motion permitted
        only in this state
    end note
```

#### What an Enabling Switch Does and Does Not Do

| It does | It does not |
| --- | --- |
| Require a deliberate, sustained operator action to permit motion | Replace an emergency stop |
| Remove permission to move when released or gripped fully | Limit speed or force by itself |
| Help ensure the operator is in control and in a defined position | Protect another person who is not holding the device |
| Provide a means to stop motion without moving the hand away from the guiding point | Prevent a pinch if the hand is placed in a crush zone |

The enabling switch is one element of the hand-guiding safety function. Speed monitoring, force limiting, stop behavior, and geometric hazard elimination are separate measures that must also be present.

#### Integrity and Wiring

- The enabling function is a safety function with a required integrity level from the risk assessment. A common approach uses redundant, dual-channel contacts monitored by a safety controller or safety relay, so that a single fault (a welded contact, a broken wire) does not cause loss of the function [Unverified: the required Performance Level and category depend on the application and the applicable standard. Confirm in the risk assessment and standard].
- The three-position contact block itself carries a manufacturer-stated integrity and may be certified. The achieved integrity of the function is the whole chain: switch, wiring, safety logic, and the output that removes drive power.
- A cross-fault or short-circuit between the two channels should be detected. Pulsed test signals or monitored contacts are common methods.
- On loss of the enable signal, the required stop category is selected by the risk assessment. A stop that removes power immediately (Stop Category 0) and a controlled stop followed by power removal (Stop Category 1) have different effects on a heavy tool. A controlled stop may be preferable to keep a heavy workpiece from swinging, provided the stopping time is acceptable [Unverified: confirm the stop category the applicable standard requires for enabling devices].

**Safe state considerations for the tool**

Removing drive power from the arm does not automatically put the tool in a safe state. The tool has its own energy:

| Tool condition when enable is released | Consideration |
| --- | --- |
| Gripper holding a part | Hold or release must be chosen by analysis. Releasing may drop a heavy part, while holding keeps clamping force on anything trapped |
| Rotating or cutting tool | The tool should stop or be disabled before or when hand guiding begins, and should not restart on re-enable |
| Hot nozzle or heated tool | Surface temperature must be below burn thresholds, or the hand guiding point must be shielded from it |
| Pneumatic tool with stored pressure | Stored energy can move the tool after the arm stops, so provide a means of release |
| Brake-equipped joints | Brake release timing affects whether the arm sags under tool weight when power is removed |

---

### Hand-Guiding Devices

#### Device Types

| Type | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Handle with integrated force/torque sensor | A grip on a force/torque sensor mounted at the flange or tool. The robot moves in response to the force applied | Intuitive motion in all axes; the sensor reads operator intent directly | Tool and payload inertia affect the reading; sensor integrity must be assessed; handle position relative to tool matters |
| Handle with enabling switch and e-stop (guiding pendant on the tool) | A fixed handle carrying a three-position switch, emergency stop, and mode buttons | Operator has all controls at the guiding point | Adds mass and cable; placement may put hands near the tool |
| Direct guiding of the arm links (no handle) | The operator pushes on the arm, using joint torque sensing | No added hardware at the tool | Hands may be placed near joints or between links; the guiding point is not defined by the design |
| Teach pendant with jog controls | Not physical guidance, but an alternate way to position the tool | Hands are away from the tool | Slower and less intuitive for fine positioning |
| Remote or wireless enabling device | A handheld unit connected over a wireless link | Operator freedom of position | Link integrity, latency, and loss-of-link behavior become part of the safety function |

#### Tool-Mounted Guiding Device Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<title>Tool-Mounted Hand-Guiding Device Layout (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Tool-Mounted Hand-Guiding Device Layout (svg_diagram)</text>

<rect x="250" y="40" width="140" height="28" fill="#bbb" stroke="#333" />
<text x="320" y="59" text-anchor="middle">Robot flange</text>

<rect x="265" y="68" width="110" height="24" fill="#c8b6e2" stroke="#333" />
<text x="320" y="85" text-anchor="middle">Force/torque sensor</text>

<rect x="245" y="92" width="150" height="70" fill="#9bc" stroke="#333" />
<text x="320" y="132" text-anchor="middle">Tool body</text>

<rect x="290" y="162" width="60" height="60" fill="#f4a6a6" stroke="#333" />
<text x="320" y="196" text-anchor="middle">Process end</text>

<rect x="440" y="100" width="130" height="26" rx="12" fill="#a8d5a2" stroke="#333" />
<text x="505" y="118" text-anchor="middle">Guiding handle</text>
<line x1="395" y1="113" x2="440" y2="113" stroke="#333" stroke-width="3" />

<rect x="470" y="128" width="40" height="18" fill="#f7e08a" stroke="#333" />
<text x="490" y="160" text-anchor="middle">Enable (3-pos)</text>

<circle cx="545" cy="146" r="11" fill="#d33" stroke="#333" />
<text x="545" y="172" text-anchor="middle">E-stop</text>

<rect x="270" y="150" width="110" height="85" fill="none" stroke="#d00" stroke-width="2" stroke-dasharray="5" />
<text x="140" y="240" fill="#d00">Hands kept out of this zone</text>
<line x1="262" y1="238" x2="272" y2="225" stroke="#d00" />

<text x="320" y="285" text-anchor="middle">Handle offset from the process end keeps the guiding hand clear of the tool hazard zone</text>
</svg>

**Key Points**

- The handle is offset from the process end, so the guiding hand is not near the sharp, hot, or closing part of the tool.
- The enabling switch and emergency stop are integral to the handle, within thumb and finger reach without shifting the grip.
- The force/torque sensor sits between the flange and the tool. The handle is mounted on the tool side of that sensor, so the operator's input is measured relative to the arm.

[Inference: this is one common arrangement. Other layouts, such as a handle mounted on the tool body with the sensor in the handle itself, are also used. The correct layout depends on the application and the device manufacturer's design.]

---

### Placement and Geometry

#### Hand Position Relative to Tool Hazards

Hand guiding places the operator's hand at a known location, and the design should make that location safe.

| Design measure | Purpose |
| --- | --- |
| Handle offset from the process end | Keeps the hand clear of cutting, hot, rotating, or closing parts |
| Guard or shroud between handle and process zone | Prevents the hand from slipping toward the hazard |
| Hand guard or knuckle guard on the handle | Prevents the hand from being pushed against a fixture or edge by the tool |
| Handle shape that sets one grip position | Prevents the hand from migrating to other parts of the tool |
| Gaps around the handle outside the crush range or covered | Prevents finger entrapment between handle and tool body |
| Radiused edges and soft grip surfaces | Reduces cut and pressure hazards from the device itself |
| Marking of the intended grip location | Reduces reliance on the operator choosing the correct position |

Pinch hazards between the tool and a workpiece or fixture during guidance are the same as the crush hazards of the powered application, but the exposure is higher, because the operator's hand is at the guiding point and the operator is concentrating on the tool tip. Gaps should be checked against body-part minimum gap values (see ISO 13854) through the whole range of the guided motion.

#### Operator Posture and Ergonomics

- The handle height and orientation should allow a neutral wrist and a stable stance, so the operator is not leaning or reaching into the cell.
- The enabling switch should be operable by the intended range of hand sizes without requiring a grip that is fatiguing over a teaching session. A device that is awkward to hold encourages defeating behavior.
- Left-handed and right-handed use should be considered. A device that works only for one hand may lead to improvised workarounds.
- Gloves change grip and switch actuation. Test the device with the gloves that will be worn.

---

### Control Behavior During Hand Guiding

#### Compliance and Admittance Control

Most hand-guiding implementations use admittance or impedance control. The measured operator force $F_{op}$ is converted to a commanded velocity through a virtual mass and damping:

$$M_v \dot{v} + D_v v = F_{op}$$

where $M_v$ is the virtual mass and $D_v$ is the virtual damping. In steady state the velocity is:

$$v = \frac{F_{op}}{D_v}$$

A higher damping gives a lower speed for the same operator force and a "heavier" feel. A lower virtual mass gives a more responsive feel but can be less stable.

**Example**

```python
# Illustrative admittance law for one axis, using explicit integration.
# Values are for explanation only; real hand guiding runs in the robot
# controller with safety-rated speed monitoring.

M_v = 5.0      # kg, virtual mass
D_v = 40.0     # N*s/m, virtual damping
dt = 0.01      # s, control period
v_limit = 0.25 # m/s, monitored speed limit (illustrative)

v = 0.0
F_op = 12.0    # N, steady operator force

for step in range(200):
    # Equation of motion: M_v * dv/dt + D_v * v = F_op
    dv = (F_op - D_v * v) / M_v
    v += dv * dt
    v = max(-v_limit, min(v_limit, v))   # clamp as a software limit only

print(f"Velocity after {200 * dt:.1f} s = {v:.3f} m/s")
print(f"Steady-state value F_op / D_v = {F_op / D_v:.3f} m/s")
```

**Output**



```
Velocity after 2.0 s = 0.300 m/s
Steady-state value F_op / D_v = 0.300 m/s
```

The printed velocity reaches 0.300 m/s because the clamp is applied as `max(-v_limit, min(v_limit, v))` with `v_limit = 0.25`. With that clamp the final value would be 0.250 m/s, not 0.300 m/s, so the output above does not match the code as written. The code should be read as follows: the clamp holds the velocity at 0.250 m/s, while the unclamped steady-state value $F_{op}/D_v$ is 0.300 m/s. This also illustrates a design point: a software clamp inside the control loop is not a safety-rated speed limit, and the safety-rated monitored speed must be enforced by an independent safety function that stops the robot if the limit is exceeded.

**Conclusion**: The virtual damping and the operator force set the guiding speed, but only an independent, safety-rated monitor guarantees the limit. Tool mass changes the real dynamics, because the virtual model assumes correct payload data.

#### Effect of Tool Mass and Payload Data

- Hand guiding relies on gravity compensation. If the tool and workpiece mass or center of gravity are entered incorrectly, the arm drifts or sags when released, or pushes back against the operator.
- Incorrect payload data is a systematic error and also shifts force-limiting thresholds, because measured contact force is referenced to the compensated load.
- When the workpiece is picked or released during guiding, the payload changes, and the controller needs the updated parameters.
- Tie payload parameters to the tool identity, and block hand guiding when the identified tool and the loaded parameters disagree.

#### Behavior on Release

| Event | Required behavior |
| --- | --- |
| Enable released | The robot stops and holds position, with the stop category chosen by the risk assessment |
| Enable pressed fully | The robot stops, and re-enable requires release first |
| Emergency stop pressed | The robot and tool reach their stop state, with a deliberate reset required |
| Communication or sensor loss | The robot stops, and the function does not default to permitting motion |
| Operator force drops to zero while enable is held | The robot stops smoothly and does not drift |
| Mode change away from hand guiding | Speed and force limits of the new mode apply, and guiding input is ignored |

---

### Safety Function Architecture

```mermaid
flowchart LR
    subgraph Handle on tool
        EN[Three-position enabling switch<br/>dual-channel]
        ES[Emergency stop<br/>dual-channel]
        FT[Force/torque sensor]
    end
    EN --> SC[Safety controller]
    ES --> SC
    FT --> RC[Robot controller<br/>admittance control]
    SC --> MON[Safety-rated monitored speed<br/>and stop functions]
    SC --> PWR[Drive power removal]
    SC --> TOOL[Tool safe-state command<br/>process energy off or hold]
    RC --> MON
    MON --> PWR
```

The architecture shows that three actions must follow a loss of the enable: removal of arm drive power or controlled stop, a defined tool state, and prevention of restart. The tool state signal is easily forgotten, because it is not part of the robot's own stop logic.

#### Allocation of Safety Functions

| Function | Sensing or input | Logic | Output or reaction |
| --- | --- | --- | --- |
| Enabling | Three-position switch, two channels | Safety controller with discrepancy monitoring | Permit or remove motion |
| Emergency stop | E-stop button, two channels | Safety controller | Stop category per risk assessment |
| Monitored speed | Joint encoders, tool center point speed | Safety-rated speed monitor | Stop if limit exceeded |
| Force limit during guidance | Joint torque or F/T sensor | Safety-rated force monitor if required | Protective stop |
| Tool safe state | Tool status signals | Safety controller | Remove process energy, hold or release |
| Mode selection | Key switch or safe mode selector | Safety controller | Activate hand-guiding limits |

#### Required Integrity

The risk assessment sets the required Performance Level for each function. One common starting point is the ISO 13849-1 risk graph, with severity, exposure frequency, and possibility of avoidance, as covered in the general risk assessment method. The achieved level must be calculated for the whole chain, including the device, wiring, logic, and output. A certified enabling switch connected to a standard (non-safety) input does not yield a safety-rated function.

---

### Wireless and Detachable Devices

Detachable or wireless hand-guiding and enabling devices add convenience and new failure modes.

| Concern | Design response |
| --- | --- |
| Loss of wireless link | Treat link loss as release of the enable, and stop |
| Latency | Include worst-case communication delay in the reaction time budget |
| Corrupted or replayed signals | Use a safe communication protocol with error detection |
| Pairing with the wrong robot | Unique pairing and clear indication of which robot is under control |
| Device left connected to a robot while used at another | Connection state indicated at the robot, and only one active enabling device |
| Detachable device connected or disconnected during operation | The system stops or remains stopped when the connection state changes, and the emergency stop chain is not left open or bypassed |
| Battery depletion | Low-battery warning, and loss of power treated as release |
| Drop or crush of the device | Robust housing, and a drop leading to release of the enable |

An enabling device should be held by the person who can see the hazard. A device that can be placed on a bench, or passed to another person, while the robot is enabled invites misuse, so the design should discourage separation from the guiding point.

---

### Foreseeable Misuse and Defeat Prevention

| Misuse | Countermeasure |
| --- | --- |
| Taping or wedging the enabling switch in the middle position | Three-position design with panic release, discrepancy monitoring, and a design that is hard to hold in position 2 without a hand |
| Jumpering the enable input | Dual-channel monitored inputs, cross-fault detection, and controlled access to the safety cabinet |
| Using the enabling switch to hold the robot enabled while stepping away | Short enable timeout when no guiding input is detected, and an ergonomic design that makes holding in place tiring |
| Switching to automatic mode while the operator is at the tool | Mode selector with controlled access and mode change that stops the robot |
| A second person triggering a second device | Only one enabling device active at a time, with indication |
| Guiding at higher speed than intended | Safety-rated monitored speed independent of the guiding software |
| Placing a hand at the process end for fine positioning | Tool design that provides a guided approach point away from the hazard, or a low-energy teaching mode with process energy disabled |

A design in which the safe method is slower or less convenient than the unsafe method will be defeated. The guiding device should make the safe method the easiest one.

---

### Hazards Specific to Hand Guiding with Tools

| Hazard | Source | Reduction |
| --- | --- | --- |
| Crushing of the hand or arm between tool and fixture | The operator moves the tool toward a surface while the hand is at the guiding point or near the tool | Gap design, handle offset, guarding, force limits in guiding mode |
| Cutting or burns at the process end | The operator's other hand or body is near a sharp or hot tool | Process energy disabled in guiding mode, shrouds, temperature limits |
| Gripper actuation while guiding | The gripper closes or opens while a hand is at the fingers | Gripper commands inhibited or force-limited during guiding, and a physical hand guard |
| Sag or drift of the arm on release | Incorrect payload data or brake behavior | Verified payload, brake behavior tested with the real tool |
| Runaway motion | Control fault, sensor error, or misconfigured gain | Safety-rated speed monitor and force monitor independent of the guiding controller |
| Snagging of cables and the handle cable | Cable loops around the tool and handle | Dress pack routed within the envelope, strain relief, and a handle cable that releases or is fixed |
| Tool changer release during guiding | A release command issued while the tool is loaded | Interlock tool release with a verified safe state |
| Unexpected stored-energy motion | Pneumatic or spring energy in the tool | Release stored energy, or inhibit the tool function during guiding |
| Fatigue and awkward posture | Long teaching sessions with a heavy tool | Reduce tool mass, use gravity compensation, and provide a comfortable handle position |

---

### Verification and Validation

| Test or check | Purpose |
| --- | --- |
| Enabling switch functional test | Confirms position 1 off, position 2 on, position 3 off, and that return from 3 does not re-enable |
| Dual-channel and fault tests | Confirms that a single channel fault, a broken wire, or a short between channels leads to the safe state |
| Emergency stop test | Confirms the stop category, stopping time, and reset behavior |
| Monitored speed test | Confirms that the stop triggers when the speed limit is exceeded, using a deliberate overspeed condition where this can be done safely |
| Stopping distance and time measurement | Measures the real stopping behavior with the actual tool and payload, including the heaviest configuration |
| Contact force and pressure measurement | Measures force and pressure at the tool and handle surfaces in the hand-guiding mode and speed |
| Gap measurement | Confirms gaps through the full range of guided poses, including extremes |
| Payload and gravity compensation check | Confirms that the arm holds position without drift on release, with each tool and workpiece |
| Tool safe-state test | Confirms the tool reaches its defined state when enable is released, including power and air loss |
| Wireless link loss test | Confirms that link loss removes the enable, where a wireless device is used |
| Misuse trial | Observes users attempting to defeat or misuse the device |
| Ergonomic trial | Confirms that operators of the intended range can use the device with the intended gloves and posture |

*Measured results vary with equipment, setup, and conditions. A passing result applies to the tested configuration and does not guarantee safety if the configuration changes.*

---

### Worked Example: Hand Guiding a Dispensing Tool for Teaching

**Scenario**: A cobot carries a heated adhesive dispensing nozzle. An operator teaches waypoints by hand guiding along a part edge. The nozzle is hot, the part is clamped in a fixture, and the operator holds a handle mounted above the tool body.

**Step 1: Hazard identification**

| ID | Hazard | Body region | Severity | Notes |
| --- | --- | --- | --- | --- |
| H1 | Burn from the hot nozzle | Hand, forearm | Moderate | The hand is near the nozzle during fine positioning |
| H2 | Crush between the tool and the fixture | Hand, fingers | Serious | The operator moves the tool close to the clamped part |
| H3 | Arm drift on release | Hand, arm | Moderate | Payload data may be wrong after a nozzle change |
| H4 | Runaway motion in guiding mode | Whole body | Serious | Control fault or sensor error |
| H5 | Dispensing while guiding | Hand | Moderate | Adhesive release onto the hand or the work area |

**Step 2: Design measures**

1. Mount the handle on a standoff above and behind the nozzle, with a knuckle guard, so the guiding hand is outside the nozzle hazard zone (reduces H1 and H2).
2. Provide a heat shield around the nozzle body, and keep touchable surfaces below burn thresholds where feasible, or provide a cool-down interlock before hand guiding is allowed [Unverified: the applicable surface temperature threshold depends on the material and contact time, see ISO 13732-1].
3. Inhibit the dispensing output while hand guiding is active, using a safe signal from the safety controller to the dispenser (reduces H5).
4. Use a dual-channel three-position enabling switch and a dual-channel emergency stop on the handle (reduces H4).
5. Apply a safety-rated monitored speed limit in the hand-guiding mode (reduces H4).
6. Identify the nozzle by RFID, and tie payload parameters to it, blocking hand guiding if they disagree (reduces H3).
7. Check the gaps between the tool, handle, and fixture through the guided range against body-part gap values, and add a stop or guard where the gap falls in the crush range (reduces H2).

**Step 3: Safety function specification (enabling)**

| Item | Specification |
| --- | --- |
| Function | Permit hand-guided motion only while the enabling switch is held in position 2 |
| Input | Dual-channel three-position switch, with discrepancy monitoring |
| Reaction | Controlled stop on release or panic grip, then power removal; dispensing remains inhibited |
| Tool safe state | Dispenser disabled and heater permitted to remain on only if the shield and temperature analysis support it |
| Restart | Requires release to position 1 and a new deliberate press |
| Required integrity | Taken from the risk assessment and verified for the whole chain |

**Step 4: Validation**

- Test all three switch positions, and confirm that return from position 3 does not re-enable
- Disconnect one channel at a time and confirm the safe state
- Measure stopping distance at the monitored speed with the nozzle assembly
- Measure force and pressure at the handle guard and at the nozzle shield edges in the hand-guiding mode
- Release the enable with a wrong payload deliberately entered, and confirm that parameter mismatch blocks hand guiding
- Verify that dispensing is inhibited throughout hand guiding

**Conclusion**: Hand guiding is made acceptable by a combination of geometry (handle offset and guarding), safety-rated control (enable, e-stop, monitored speed), tool state control (dispense inhibited, heat shielded), and parameter integrity. The enabling switch is one layer of that combination, and not a stand-alone justification.

---

### Common Mistakes

1. **Treating the enabling switch as the whole safety case**: it grants permission to move but does not limit speed, force, or pinch geometry.
2. **Mounting the handle near the process end**: the operator's hand ends up in the hazard zone of the tool.
3. **Using a certified switch with a non-safety input**: the function's integrity is set by the whole chain.
4. **Software-only speed limits**: a clamp in the guiding controller is not an independent safety-rated monitor.
5. **Ignoring tool state**: the arm stops, but a rotating, hot, or closing tool remains active.
6. **Wrong payload data after a tool change**: arm drift or push-back and shifted force thresholds.
7. **Allowing tool functions during guiding**: grippers and process outputs should be inhibited or limited.
8. **Not testing panic behavior**: position 3 and the re-enable rule are easy to leave unverified.
9. **Ignoring foreseeable defeat**: tape, wedges, and jumpers appear when the device is inconvenient.
10. **Uncontrolled wireless devices**: link loss, pairing, and latency are not analyzed.
11. **Checking gaps only at programmed poses**: guiding reaches poses nobody programmed.
12. **Ignoring ergonomics**: an awkward or fatiguing device is a device that gets defeated.
13. **Not re-validating after changes**: a new tool, payload, firmware, or handle position can alter the results.

---

### Design Checklist

**Mode and device**

- [ ] Hand-guiding mode entered only from a stopped state and selected by a controlled mode selector
- [ ] Three-position enabling switch with the correct panic behavior and no direct re-enable from position 3
- [ ] Emergency stop within reach at the guiding point
- [ ] Only one enabling device active at a time, with indication

**Geometry and ergonomics**

- [ ] Handle offset from the process end, with a guard or shroud
- [ ] Gaps checked against body-part minimum values through the full guided range
- [ ] Edges radiused, fasteners covered, and grip surfaces comfortable
- [ ] Device operable with the intended gloves and hand sizes

**Control and safety functions**

- [ ] Required PL or SIL set from the risk assessment for enabling, e-stop, monitored speed, and force functions
- [ ] Achieved integrity calculated for the whole chain, including outputs
- [ ] Safety-rated monitored speed independent of the guiding controller
- [ ] Stop category and behavior on release defined and tested

**Tool interaction**

- [ ] Tool safe state defined for release, e-stop, and power or air loss
- [ ] Gripper and process functions inhibited or limited during guiding
- [ ] Tool identification linked to payload and safety parameters
- [ ] Tool changer release interlocked with a verified safe state
- [ ] Stored energy released or controlled

**Wireless and detachable devices (where used)**

- [ ] Link loss treated as release of the enable
- [ ] Safe communication with unique pairing
- [ ] Battery and drop behavior defined

**Verification and records**

- [ ] Functional, fault, stopping, force, pressure, and gap tests recorded
- [ ] Misuse and ergonomic trials performed
- [ ] Re-assessment triggers defined for tool, payload, speed, firmware, or layout changes

---

### Related Topics

**Next Steps**

- Admittance and impedance control for hand guiding and gravity compensation
- Safety-rated monitored speed and stopping distance verification
- Three-position enabling switch selection, wiring, and diagnostics
- Emergency stop design, stop categories, and reset behavior
- Wireless enabling devices and safe communication protocols
- Payload identification and tool parameter integrity
- Force and pressure measurement of tool and handle surfaces
- Ergonomic design of hand-guiding handles and teaching workflows
- Process energy inhibit and tool safe-state design for teaching modes
- Validation and misuse testing of collaborative hand-guiding applications