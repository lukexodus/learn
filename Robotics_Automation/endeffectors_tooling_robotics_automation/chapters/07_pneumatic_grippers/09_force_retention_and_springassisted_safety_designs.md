## Force Retention and Spring-Assisted Safety Designs


### Overview

A **pneumatic gripper** is an end-effector that uses compressed air acting on a piston to move its jaws. In a standard double-acting gripper, grip force exists only while air pressure is applied to the closing chamber. If air pressure is lost (compressor trip, hose failure, valve fault, emergency stop that dumps the supply), the grip force decays and the part can be released or dropped.

**Force retention** is the ability of a gripper to keep holding a workpiece with adequate force after the normal pneumatic drive has failed or been removed. **Spring-assisted safety designs** achieve this by storing mechanical energy in a spring (or by using a self-locking mechanism) so the grip is maintained without continuous air supply.

Dropped or released parts create several risks:

- **Personnel injury:** falling heavy parts, ejected parts, or parts swinging on a moving robot.
- **Equipment damage:** parts falling into machinery, fixtures, or conveyors.
- **Scrap and rework:** dropped parts are damaged, contaminated, or misplaced.
- **Process interruption:** a release mid-transfer can jam a machine tool or cell.
- **Unwanted release in the opposite sense:** for some applications (for example, internal-diameter gripping or holding a part that must be released on failure), the safe state is *open*, not closed.

**Key Points**

- The **safe state on failure** (hold or release) must be chosen deliberately from a risk assessment; it is not a default.
- Force retention can come from a **spring**, a **self-locking mechanism** (wedge, toggle, cam, or screw geometry), a **check valve** trapping air, or **electrical/electromagnetic locking**. Each has different reliability and duration.
- Spring-assisted grippers trade **net grip force** and sometimes **stroke** for safety, because the spring works against or with the piston.
- Retention force is specified by the manufacturer and depends on the gripper model; values in this document are illustrative, and behavior varies by manufacturer and model.

```mermaid
flowchart TD
    A[Force retention strategies] --> B[Mechanical spring]
    A --> C[Self-locking geometry]
    A --> D[Trapped air]
    A --> E[Electrical or magnetic locking]
    B --> B1[Single-acting spring-close, air-open]
    B --> B2[Double-acting with spring assist]
    B --> B3[Single-acting spring-open, air-close]
    C --> C1[Wedge or toggle over-center]
    C --> C2[Cam or lead-screw self-locking]
    D --> D1[Pilot-operated check valve]
    D --> D2[Closed-center 5/3 valve]
    E --> E1[Solenoid or electromagnet lock pin]
    E --> E2[Spring-applied, power-released brake]
```

---

### Failure Scenarios and Safe-State Selection

#### Types of Failure

| Failure | Description | Effect on Standard Double-Acting Gripper |
| --- | --- | --- |
| Loss of compressed air | Supply line break, compressor trip, empty tank | Both chambers eventually vent; grip force drops to zero |
| Loss of electrical power | Solenoid valve de-energizes | Depends on valve type: spring-return valve moves to default; double-solenoid holds last position |
| Emergency stop with pressure dump | Dump valve exhausts downstream air | Chambers vent; grip force lost |
| Valve fault | Stuck spool, coil failure | Gripper may not change state, or may change unexpectedly |
| Hose or fitting leak | Gradual pressure loss | Grip force drops slowly; trapped-air methods lose force over time |
| Controller or software fault | Wrong command issued | Gripper may open while robot is moving |

#### Choosing the Safe State

The safe state depends on the task.

| Application | Preferred Safe State | Reason |
| --- | --- | --- |
| Transfer of heavy or hazardous part over people or equipment | **Hold (closed)** | Prevent drop |
| Robot carrying a part through a cell with a machine tool | **Hold** | Avoid part landing in the machine |
| Gripping from the inside diameter (expanding jaws) | Usually **hold** (expanded) | Same as above; check the design |
| Gripper that could trap a person's hand or a fixture | **Open** | Reduce crush hazard |
| Part that must be released if the robot faults (for example, a part clamped in a machine) | **Open** | Avoid tearing the part or gripper out of a fixture |

**Key Points**

- A **hold-on-failure** gripper can create a **residual hazard** because it remains closed when maintenance staff need to remove the part or the tool. Provide a **manual release** method (see later section).
- Combine the gripper design with the valve default state and control logic, so the whole chain fails in the intended direction.

---

### Spring-Assisted Gripper Architectures

#### Single-Acting, Spring-Close (Air-Open)

Air pressure opens the jaws against a spring; when air is removed, the spring closes the jaws and holds the part.

- **Safe state:** closed (hold).
- **Grip force source:** the spring only (air does not add to grip force).
- **Air consumption:** low, because only the opening stroke uses air.

Grip force at the jaws equals the spring force transformed by the jaw mechanism:

$$F_{grip} = \eta \cdot MA \cdot F_{spring}$$

where $\eta$ is mechanical efficiency and $MA$ is the mechanical advantage of the linkage (both from the manufacturer).

**Considerations**

- Grip force is fixed by the spring and cannot be raised by increasing air pressure.
- The spring force varies with compression, so grip force depends on part size within the stroke.
- Opening requires the piston to overcome the spring:

$$P_{open} \cdot A > F_{spring,max} + F_{friction}$$

where $F_{spring,max}$ is the spring force at full compression (fully open). The supply pressure must exceed this with margin, or the gripper will not fully open at low supply pressure.

#### Single-Acting, Spring-Open (Air-Close)

Air closes the jaws against a spring; loss of air lets the spring open the jaws.

- **Safe state:** open (release).
- Net grip force is reduced by the spring:

$$F_{net} = P \cdot A - F_{spring} - F_{friction}$$

This is the simplest single-acting design, but it releases the part on air loss, so it is not a hold-on-failure design.

#### Double-Acting with Spring Assist (Spring-Backed Closing)

A double-acting gripper has air on both sides of the piston for normal operation and an additional spring (or springs) on the closing side. During normal operation air provides high grip force, and the spring adds to it. On air loss, the spring alone retains a reduced holding force.

Total grip force during normal operation:

$$F_{total} = \eta \cdot MA \cdot \left(P \cdot A + F_{spring}\right)$$

Retained force after air loss:

$$F_{retained} = \eta \cdot MA \cdot F_{spring}$$

**Example**

A gripper has a piston area $A = 4.9 \times 10^{-4}\ \text{m}^2$ (25 mm bore), regulated pressure $P = 0.5\ \text{MPa}$, spring force $F_{spring} = 60\ \text{N}$ at the working position, and $\eta \cdot MA = 0.8$:

$$F_p = 0.5 \times 10^{6} \cdot 4.9 \times 10^{-4} = 245\ \text{N}$$



$$F_{total} = 0.8 \cdot (245 + 60) = 244\ \text{N}$$



$$F_{retained} = 0.8 \cdot 60 = 48\ \text{N}$$

**Output**

Normal grip force about 244 N; after air loss the spring retains about 48 N (roughly 20 percent). The retained force must be compared against the required holding force including safety factor, not against the normal operating force.

#### Comparison of Spring Architectures

| Architecture | Safe State | Grip Force with Air | Grip Force without Air | Air Use | Typical Trade-Off |
| --- | --- | --- | --- | --- | --- |
| Single-acting spring-close | Hold | Spring only | Spring only | Low | Fixed, limited force |
| Single-acting spring-open | Release | Air minus spring | None (spring opens) | Low | Not a hold-on-failure design |
| Double-acting, spring-assisted | Hold (reduced force) | Air plus spring | Spring only | Normal | Larger body for the same force |
| Double-acting, no spring | None (drifts) | Air | None | Normal | Highest force per size, no retention |
| Double-acting with mechanical lock | Hold (locked) | Air | Lock force (geometry dependent) | Normal | More complex, needs unlock signal |

---

### Required Retention Force Calculation

The retained force must hold the part against gravity and any dynamic loading during the time needed to reach a safe state.

$$F_{req} = \frac{m \cdot (g + a) \cdot SF}{\mu \cdot n}$$

where $m$ is part mass, $g = 9.81\ \text{m/s}^2$, $a$ is the peak robot acceleration along the load direction, $SF$ is the safety factor, $\mu$ is the friction coefficient, and $n$ is the number of friction contacts. For form-fit (shaped fingers), the required clamping force can be lower, because part geometry carries load; follow manufacturer guidance.

**Consider the worst case during failure.** If air is lost during a robot **emergency stop**, the robot may decelerate at a high rate; use the maximum stopping acceleration for $a$ rather than the normal motion value.

**Example**

A 6 kg part is held with $\mu = 0.25$ on $n = 2$ contacts. An emergency stop can decelerate the robot at $a = 15\ \text{m/s}^2$ in the direction of the load. Use $SF = 2$:

$$F_{req} = \frac{6 \cdot (9.81 + 15) \cdot 2}{0.25 \cdot 2} = \frac{297.7}{0.5} \approx 595\ \text{N}$$

**Output**

About 595 N of total fingertip clamping force is required. The double-acting example above retains only about 48 N on air loss, so it is far too weak for this load in the failure case; a mechanically locking design or a much stronger spring would be needed. This shows that "spring-assisted" does not automatically mean "adequate retention": always compare retained force with the requirement.

---

### Self-Locking and Mechanical Retention Designs

#### Principle

A self-locking mechanism holds the jaw position because friction prevents the mechanism from being back-driven by the load on the jaws. No air, spring, or electric power is needed to maintain the lock once it engages.

For a wedge or ramp with angle $\lambda$ and friction coefficient $\mu$ (friction angle $\rho = \arctan\mu$), a simple self-locking condition is:

$$\lambda < \rho = \arctan(\mu)$$

**Example**

With $\mu = 0.12$, $\rho \approx 6.8^\circ$. A wedge ramp of $4^\circ$ is self-locking under this model, while a $10^\circ$ ramp is not. Real mechanisms have multiple contact surfaces and geometry, so this is a first-order check; friction changes with lubrication, wear, and temperature, so verify by test.

#### Toggle and Over-Center Locking

A toggle (knee) linkage reaches its highest force multiplication near the straight (dead-center) position, where the link is aligned with the load. Pushing slightly past center makes the mechanism lock, because the load tries to move the linkage further over-center against a mechanical stop.

- Grip force is very high near the over-center point.
- Retention does not depend on air pressure once past center.
- Grip force depends on the linkage position, so it varies with part size, and the linkage must be adjusted or self-adjusting for the part.
- Unlocking requires a positive pneumatic or manual action.

#### Wedge, Cam, and Ball-Lock Mechanisms

Some grippers use a wedge hook, cam, or sliding wedge to convert piston force into jaw force with a high ratio and self-locking angle, so the part is retained on air loss with force determined by the geometry and friction.

**Advantages**

- Retention is independent of air and of power.
- Often high retained force for a given body size.

**Limitations**

- Wear and contamination change friction and reduce lock reliability.
- Release from a self-locked state under load may need extra force.
- Not all retention is guaranteed against very large shock loads.

#### Locking Pin or Detent Systems

A spring-loaded pin drops into a hole or groove when the jaws reach the closed position. Air (or an electrical signal) retracts the pin to release. This gives a **positive mechanical lock** independent of friction, but the pin must be sized to resist the shear load, and a bent or damaged pin can fail suddenly.

---

### Air-Retention Methods: Check Valves and Closed-Center Valves

#### Pilot-Operated Check Valve

A pilot-operated check valve is installed in the closing line. It allows air into the closing chamber and blocks reverse flow, trapping pressure when the supply fails. The pilot line, taken from the opening side, opens the valve to release the trapped air when an open command is issued.

```mermaid
flowchart LR
    V[5/2 valve] -->|Close line| C[Pilot-operated check valve]
    C --> G[Gripper close chamber]
    V -.->|Open line and pilot signal| C
    V -->|Open line| O[Gripper open chamber]
```

**Behavior**

- On supply loss, pressure in the closing chamber is trapped and the gripper keeps gripping.
- Retained force decays slowly because of seal and fitting leakage, and it is also affected by temperature changes (trapped air cools and loses pressure).
- If the open-side chamber is also trapped, or the valve is opened by the pilot signal, the gripper may release at the wrong time.

#### Closed-Center 5/3 Valve

A closed-center valve blocks all ports in the center position, trapping air in both chambers. This holds position temporarily, but the trapped air leaks down and the position can drift. It is not an adequate stand-alone method for safety-critical loads.

#### Estimating Pressure Decay

For a small leak, the trapped chamber pressure decays roughly as:

$$P(t) \approx P_0\, e^{-t/\tau}$$

where $\tau$ depends on chamber volume and leak conductance. [Inference] Real leakage is rarely exponential across all pressures, and behavior varies with wear, so the decay time must be measured on the actual assembly.

**Example**

If a measured decay time constant is $\tau = 600\ \text{s}$ and the required minimum retention pressure is 60 percent of the initial pressure:

$$t = -\tau \ln(0.6) = 600 \cdot 0.511 \approx 307\ \text{s}$$

**Output**

The trapped-air design would retain force for about 5 minutes under these assumptions, which may suffice to bring a robot to a safe stop but not for extended power-off. Confirm by test with the real load and temperature range.

**Key Points**

- Trapped-air methods depend on **seal quality** and provide **time-limited** retention.
- Use them as a supplementary measure or where the time to a safe state is short and defined.
- Do not rely on trapped air for long-term holding of hazardous loads.

---

### Electrical and Electromagnetic Retention

- **Spring-applied, electrically released lock (brake principle):** a spring pushes a lock element; energizing a coil retracts it. Loss of electrical power engages the lock (fail-safe).
- **Solenoid lock pin:** similar principle for a positive pin lock.
- **Permanent magnet plus electromagnet:** holds without power and releases when the coil cancels the field; used mostly in magnetic grippers and some specialty designs.

**Considerations**

- Include lock-state sensing (locked/unlocked) so the controller knows the mechanical status.
- The lock adds cost, size, and complexity, and needs its own maintenance and testing.

---

### Valve Selection and Circuit Behavior

The valve default state must be consistent with the gripper design and the safe state.

| Valve | Behavior on Power Loss | Behavior on Air Loss | Notes |
| --- | --- | --- | --- |
| 5/2 single solenoid, spring return | Returns to default position (choose default = hold) | Not applicable (no air) | Default position must match the safe state |
| 5/2 double solenoid | Holds last position | Not applicable | Retains valve state through power loss, but the gripper still needs air |
| 3/2 normally closed | Vents the actuator | Not applicable | For single-acting spring-return grippers |
| 5/3 closed center | Center: trapped air | Not applicable | Temporary retention only |
| Pilot-operated check valve (with any of the above) | Traps pressure in the closing line | Traps pressure | Time-limited retention |

Two failure modes need separate consideration:

1. **Power loss with air present:** solved by valve default state or a double-solenoid valve.
2. **Air loss:** solved only by mechanical retention (spring, self-locking, or lock) or by time-limited trapped air.

**Key Points**

- A valve cannot supply force when there is no air; if air loss is a credible failure, the gripper itself must retain force.
- A dump valve used for emergency stop can make retention worse: the dump vents the closing chamber as well. Route the dump so it does not release a hold-on-failure gripper unless that is the intended safe state.

```mermaid
flowchart TD
    A[Failure event] --> B{Type of failure}
    B -- Electrical power loss --> C[Valve returns to default state]
    B -- Air pressure loss --> D[Gripper retention mechanism]
    B -- E-stop with dump valve --> E[Chambers vent]
    C --> F{Default = hold?}
    F -- Yes --> G[Gripper stays closed]
    F -- No --> H[Gripper releases: unsafe if hold required]
    D --> I{Spring, lock, or self-locking?}
    I -- Yes --> J[Retained force = mechanical design]
    I -- No --> K[Force decays: part may drop]
    E --> D
```

---

### Sensing, Monitoring, and Control Logic

Retention is only useful if the controller knows the state of the gripper and the supply.

- **Position sensors** (magnetic, Hall-effect, or inductive) confirm jaw position and part presence (jaws stopped in the expected window).
- **Lock-state sensors** confirm that a mechanical lock or pin is engaged.
- **Supply pressure switch** or **pressure sensor** monitors the pressure available; it should trigger a controlled stop when pressure falls below a threshold that still leaves margin before force is lost.
- **Interlocks:** prevent the open command while the robot is in motion carrying a part, and prevent the unlock command unless the part is supported (for example, in a fixture or on a table).

```python
def gripper_safety_monitor(pressure_bar, closed_sensor, part_present,
                           robot_moving, min_bar=4.5):
    """Return an action based on supply pressure and gripper state."""
    if robot_moving and part_present and pressure_bar < min_bar:
        return "CONTROLLED_STOP"      # decelerate gently, keep spring/lock engaged
    if robot_moving and part_present and not closed_sensor:
        return "STOP_AND_ALARM"       # part not confirmed held
    if not part_present and robot_moving and closed_sensor:
        return "FAULT_NO_PART"        # jaws fully closed: part lost
    return "OK"
```

**Key Points**

- Use a **controlled stop** (category-appropriate stop) when pressure falls, so the spring or lock is not tested by a hard emergency deceleration.
- Set the pressure alarm threshold above the minimum grip pressure but below normal supply, and include hysteresis to avoid chatter.
- Test the monitoring logic periodically by simulating air loss in a safe condition.

---

### Design Example: Selecting a Retention Design

**Scenario**

A robot carries a 5 kg casting between two machines over a walkway protected by a light curtain. Peak normal acceleration is $6\ \text{m/s}^2$ and worst-case emergency-stop deceleration is $12\ \text{m/s}^2$. Fingers have a friction coefficient of $\mu = 0.3$ with two contact surfaces. A drop over the walkway is unacceptable if air is lost.

**Step 1: Required retention force (failure case)**

Use $SF = 2$ and the emergency-stop acceleration:

$$F_{req} = \frac{5 \cdot (9.81 + 12) \cdot 2}{0.3 \cdot 2} = \frac{218.1}{0.6} \approx 364\ \text{N}$$

**Step 2: Evaluate options**

- *Spring-assisted double-acting gripper retaining 48 N:* insufficient.
- *Trapped air via check valve:* time-limited and leakage-dependent; not acceptable as the sole means for a walkway hazard.
- *Single-acting spring-close gripper with 400 N grip force from the spring:* meets the requirement, but grip force cannot be raised for other parts and the spring must be sized with margin.
- *Double-acting gripper with self-locking wedge or toggle, retained force verified at 500 N by the manufacturer:* meets the requirement and gives high air-powered force in normal operation.

**Step 3: Choose the circuit and control**

- Select the self-locking double-acting gripper with position and lock sensing.
- Use a 5/2 valve whose default (de-energized) position is the **closed** command.
- Route the emergency-stop dump so it does not force an open command.
- Add a supply-pressure switch that triggers a controlled robot stop.
- Interlock the open command with the robot being stationary and the part supported.
- Provide a manual release procedure for maintenance.

**Step 4: Verify**

Test by simulating air loss and power loss with the real part and with the tool at the maximum stopping deceleration; confirm the part does not slip, and that the release procedure works.

**Output**

A self-locking gripper with hold-on-failure valve default, pressure monitoring, and interlocks that satisfies the retention requirement with margin. All values are illustrative; use the manufacturer's certified retention force and confirm through risk assessment and testing.

---

### Manual Release and Maintenance Considerations

A gripper that holds on failure can trap a part or the tool in a fixture, or leave a hazardous load on the robot after a fault. Plan for safe release.

- **Manual release features:** a screw, lever, or air-port that lets a trained person open the gripper without power, after the part is supported.
- **Supported-load procedure:** always support or secure the part before releasing, to avoid a sudden drop when the lock lets go.
- **Lockout and depressurize:** remove stored pneumatic energy before service; note that **springs remain loaded** even when the system is depressurized.
- **Spring inspection and replacement:** springs fatigue, and replacement intervals depend on cycle count, load, and manufacturer specification.
- **Disassembly hazard:** compressed springs can release energy when a gripper is opened; follow the manufacturer's service instructions and use the specified tools.

---

### Factors That Reduce Retained Force

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Spring fatigue or creep | Force gradually decreases | Scheduled replacement, cycle counting |
| Temperature extremes | Changes spring rate, seal friction, and trapped-air pressure | Verify at operating temperature range |
| Contamination or oil on fingertips | Lowers friction coefficient $\mu$ | Clean fingertips, use textured or form-fit fingers |
| Worn fingertips | Reduced contact and friction | Inspect and replace |
| Part size variation | Changes spring compression and jaw mechanism advantage | Design for the smallest and largest part |
| Wear in lock or wedge surfaces | Alters self-locking angle margin | Inspection, lubrication per manufacturer |
| Seal leakage (trapped-air designs) | Faster pressure decay | Leak testing, seal replacement |
| Vibration | Can walk a marginal self-locking mechanism open [Inference: depends on geometry] | Use positive locks or margin in angle |
| Overload beyond rating | Permanent deformation or lock slip | Stay within rated retention force |

---

### Testing and Validation

1. **Static retention test:** apply the calculated load (with safety factor) to the gripper with air removed; measure that the part holds.
2. **Dynamic test:** with air removed, run the robot through its worst-case motion and emergency-stop deceleration, with the actual part.
3. **Endurance test:** cycle the gripper for a defined count and repeat retention measurement, to detect spring or lock degradation.
4. **Temperature test:** verify at the minimum and maximum expected temperature.
5. **Release test:** confirm the manual release procedure works under load.
6. **Documentation:** record test conditions, measured retention force, and inspection intervals.

Retention force can be measured with a load cell or force gauge acting on the jaws or by a calibrated pull test on a reference part, following the manufacturer's method.

---

### Standards and Safety Framework

- **ISO 4414** addresses general safety requirements for pneumatic fluid power systems, including expectations about behavior on loss of pressure.
- **ISO 13849-1** provides the framework for safety-related control system performance levels, relevant to how the gripper control, valves, and sensors contribute to a safety function.
- **ISO 10218** covers industrial robot and robot system safety, and **ISO/TS 15066** covers collaborative robot operation, including force and pressure limits relevant to gripper design.
- **ISO 14118 / ISO 14119** address prevention of unexpected start-up and interlocking devices, which may apply to release and lockout procedures.

Verify applicable standards, current editions, and regional regulations for your installation. A formal **risk assessment** should decide the safe state, the required retention force, and the required performance level.

---

### Conceptual Diagram

The raw SVG below contrasts a spring-close single-acting gripper with a double-acting gripper using spring assist, showing retained force sources.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="Arial, sans-serif" font-size="12">
<title>Spring-Assisted Force Retention (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">Spring-Assisted Force Retention (svg_diagram)</text>

<g transform="translate(20,45)">
<text x="170" y="0" text-anchor="middle" font-weight="bold">Single-Acting, Spring-Close</text>
<rect x="20" y="20" width="300" height="90" fill="#cfd8dc" stroke="#37474f" stroke-width="2" />
<rect x="180" y="22" width="20" height="86" fill="#90caf9" stroke="#37474f" />
<path d="M 40 65 l 12 -14 l 12 28 l 12 -28 l 12 28 l 12 -28 l 12 28 l 12 -28 l 12 14 l 20 0" fill="none" stroke="#ef6c00" stroke-width="3" />
<text x="100" y="42" text-anchor="middle" fill="#ef6c00">Spring</text>
<line x1="260" y1="20" x2="260" y2="-5" stroke="#1565c0" stroke-width="3" />
<text x="260" y="-10" text-anchor="middle" fill="#1565c0">Air opens</text>
<text x="170" y="140" text-anchor="middle">Air ON: jaws open against spring</text>
<text x="170" y="160" text-anchor="middle">Air OFF: spring closes and holds</text>
<text x="170" y="180" text-anchor="middle">Safe state: HOLD (grip force = spring only)</text>
</g>

<g transform="translate(410,45)">
<text x="170" y="0" text-anchor="middle" font-weight="bold">Double-Acting, Spring-Assisted</text>
<rect x="20" y="20" width="300" height="90" fill="#cfd8dc" stroke="#37474f" stroke-width="2" />
<rect x="180" y="22" width="20" height="86" fill="#90caf9" stroke="#37474f" />
<path d="M 40 65 l 12 -14 l 12 28 l 12 -28 l 12 28 l 12 -28 l 12 28 l 12 -28 l 12 14 l 20 0" fill="none" stroke="#ef6c00" stroke-width="3" />
<text x="100" y="42" text-anchor="middle" fill="#ef6c00">Assist spring</text>
<line x1="60" y1="20" x2="60" y2="-5" stroke="#c62828" stroke-width="3" />
<text x="60" y="-10" text-anchor="middle" fill="#c62828">Air closes</text>
<line x1="280" y1="20" x2="280" y2="-5" stroke="#1565c0" stroke-width="3" />
<text x="280" y="-10" text-anchor="middle" fill="#1565c0">Air opens</text>
<text x="170" y="140" text-anchor="middle">Air ON: force = air + spring</text>
<text x="170" y="160" text-anchor="middle">Air OFF: retained force = spring only</text>
<text x="170" y="180" text-anchor="middle">Verify retained force against load</text>
</g>

<text x="400" y="315" text-anchor="middle">Retained force after air loss must exceed required holding force with safety factor</text>

</svg>

---

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Part slips after air loss | Retained force below requirement, worn fingertips, oil on part | Verify retention calculation, replace pads, use form-fit fingers, choose a stronger design |
| Gripper does not fully open at low pressure | Spring force plus friction exceeds available air force | Raise supply pressure within limits, check regulator droop, verify spring specification |
| Grip force lower than expected in normal operation | Spring opposes air (spring-open design), or wrong gripper type | Check the configuration; use a spring-assisted or larger bore gripper |
| Gripper releases on emergency stop | Dump valve vents closing chamber, valve default = open | Re-route dump, set default to closed, use mechanical retention |
| Trapped-air hold decays quickly | Leaky check valve, seals, or fittings | Leak test, replace seals and valves, do not rely on trapped air alone |
| Gripper will not release after fault | Self-locking mechanism engaged, no air | Follow manual release procedure with the part supported |
| Intermittent retention loss | Spring fatigue, worn lock surfaces, contamination | Inspect and replace springs, clean and service lock, verify friction surfaces |
| False "part present" signal after air loss | Jaws stopped by part but slipping | Add force or pressure monitoring; combine sensor logic with pressure state |

---

### Practical Design Checklist

- Perform a risk assessment to define the safe state on loss of air, loss of power, and emergency stop.
- Calculate the required retention force using worst-case failure acceleration, friction, and a safety factor.
- Select a gripper whose **manufacturer-certified retained force** exceeds the requirement; do not assume spring assist is sufficient.
- Match the valve default position and dump-valve routing to the safe state.
- Avoid relying on trapped air alone for hazardous loads; treat it as time-limited.
- Add position, lock-state, and supply-pressure sensing with controller interlocks.
- Use a controlled stop when pressure drops, so the retention mechanism is not shock-loaded.
- Provide a documented manual release procedure and support the part before release.
- Inspect springs, locks, seals, and fingertips on a defined schedule.
- Validate by testing under air loss, power loss, emergency stop, and temperature extremes with the real part.

**Conclusion**

Force retention protects people, equipment, and product when the pneumatic supply or control fails. Spring-assisted designs, self-locking mechanisms, mechanical pins, and trapped-air circuits each provide a different level and duration of retention, and none is universally sufficient. The essential engineering step is to compare the *retained* force after failure, not the normal operating force, against the load in the worst failure case, including emergency-stop deceleration and a safety factor. The valve default state, dump-valve routing, sensing, and controller logic must all fail in the same direction as the gripper. All numerical examples here are illustrative; retained-force ratings, spring behavior, and lock characteristics vary by manufacturer and model and must be confirmed from current datasheets, evaluated through a formal risk assessment, and validated by testing.

**Related Topics**

- Grip force calculation, friction coefficients, and safety factors
- Pneumatic circuit design: valves, regulators, flow controls, and exhaust
- Air preparation: filtration, regulation, lubrication, and drying
- Speed control and cushioning in pneumatic grippers
- Self-locking mechanisms: wedge, toggle, cam, and ball-lock designs
- Safety-related control systems and performance levels (ISO 13849)
- Collaborative gripper design and force limits (ISO/TS 15066)
- Lockout/tagout and stored energy control for pneumatic tooling
- Electric and servo grippers with power-off brakes
- Gripper diagnostics, cycle counting, and predictive maintenance