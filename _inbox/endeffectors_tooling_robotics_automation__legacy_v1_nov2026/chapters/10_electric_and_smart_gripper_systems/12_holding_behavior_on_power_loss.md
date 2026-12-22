## Holding Behavior on Power Loss


### Overview

When electrical power to an electric gripper is interrupted, whether by a supply failure, an emergency stop that removes drive power, a tripped breaker, a broken cable, a tool-changer decoupling event, or a controller fault, the mechanism's response determines whether the part stays gripped, is released, or slips. This response is called **holding behavior on power loss** (also *fail-safe state*, *power-off holding*, or *de-energized retention*).

Unlike a pneumatic gripper, which can retain a trapped air volume or a spring-assisted state, an electric gripper has no stored fluid energy. Retention after power loss depends on one or more of the following:

- **Mechanical self-locking** in the transmission (lead screw, worm gear, wedge hook, toggle linkage).
- **Spring force** that either clamps (spring-close) or opens (spring-open) the fingers.
- **Brakes** (permanent-magnet or spring-applied electromagnetic) acting on the motor shaft or output.
- **Residual friction** in gearing and guides.
- **Passive geometry**, such as form-fit fingers or an over-center linkage.

If none of these is present or sufficient, the gripper is **back-drivable** and the load can push the fingers open, dropping the part.

**Key Points**

- Power-loss behavior is a **product-specific design property**. It must be read from the datasheet and verified, never assumed from the gripper's type.
- Self-locking is a statement about **static** back-drive resistance. Vibration, shock, and wear can overcome it, so it is generally not a guarantee of retention.
- A retained grip force after power loss is usually **lower** than the active gripping force, because it comes from friction or springs and not from motor torque.
- Retention behavior on power loss is a **hazard to be assessed** in the application risk assessment (dropped parts, unexpected release, residual clamping or pinch). It is generally not a certified safety function unless the gripper is explicitly designed and certified as such.
- Power loss is only one of several loss modes. **Communication loss**, **controller fault**, **over-temperature trip**, and **thermal derating** can also change holding force while power remains present, and they need separate handling.
- Hold-state behavior also affects **thermal duty**, because a gripper that holds without current avoids the dominant $I^2R$ heating of holding.

---

### Terminology

| Term | Definition |
| --- | --- |
| Power loss | Removal or collapse of the gripper's supply (logic and/or drive power) |
| Fail-safe state | The defined state the system adopts on a fault; for grippers, typically "hold" or "release" |
| Self-locking | Property of a mechanism that resists back-driving by an output load, so the motor need not supply holding torque |
| Back-drivable | Mechanism in which an output load can turn the motor backward |
| Spring-close / spring-open | Spring force biases the fingers toward closed (normally closed) or open (normally open) when de-energized |
| Normally closed (NC) / normally open (NO) | Gripper state with no power applied |
| Holding brake | Brake that retains shaft position or force with power removed |
| Power-off brake (spring-applied) | Brake that engages when electrical power is removed and releases when energized |
| Power-on brake | Brake that engages only when energized (rare in this role) |
| Permanent-magnet brake | Brake that uses magnet attraction to hold with no power, released by a counter-flux coil |
| Residual holding force | Force retained at the fingers after power is removed |
| Retention margin | Ratio of residual holding force to the force required to retain the part under worst-case loads |
| Ride-through | Ability to keep operating through a brief supply interruption using stored energy |
| Safe torque off (STO) | Drive safety function that removes torque-producing energy to the motor (see IEC 61800-5-2); it does not itself imply holding |
| Brownout | Supply voltage drop below the operating threshold without complete loss |
| Watchdog | Timer-based function that detects loss of communication or controller activity |

---

### Mechanisms for Power-Off Holding

#### Mechanism comparison

| Mechanism | How It Holds | Typical Residual Force | Typical Failure Modes | Notes |
| --- | --- | --- | --- | --- |
| Self-locking lead screw (low efficiency) | Friction in thread prevents back-drive | Depends on lead angle and friction; often lower than active force | Creep or release under vibration; wear reduces friction | Efficiency is low in the driving direction, which costs energy and heat |
| Worm gear (self-locking) | Low lead angle prevents wheel from driving the worm | Moderate to high, design-dependent | Shock loads, wear, lubrication change | Common in compact grippers |
| Over-center toggle or wedge-hook mechanism | Geometry converts finger load into a locked state | Can be high, by geometry | Mechanical wear changes locking point; part size variation | Often provides high retention for a given motor size |
| Spring-applied electromagnetic brake | Spring presses friction discs when coil is de-energized | Defined by brake torque rating | Disc wear, contamination, residual magnetism | Adds length, weight, and cost; brake release needs power |
| Permanent-magnet brake | Magnets hold the armature; coil releases | Defined by brake torque rating | Demagnetization at high temperature; release current needed | Compact; behavior depends on supply during release |
| Spring-close (NC) | Spring pushes fingers closed | Spring force at the current stroke | Spring fatigue or setting; force varies with stroke | Useful for inward or outward gripping, depending on design |
| Spring-open (NO) | Spring opens the fingers | Releases the part | Part loss risk | Fail-open design |
| High-ratio gearbox (non-locking) | Friction and gearbox losses resist back-drive | Variable and uncertain | Back-drives under load or vibration | Should not be assumed to hold |
| Detent or latch | Mechanical catch at defined positions | Defined by latch design | Limited to discrete positions | Positions are not continuously adjustable |
| Fully back-drivable direct drive | None | Near zero | Part drops | Common in compliant or force-controlled designs |

#### Efficiency and self-locking

For a power screw with lead angle $\lambda$ and friction angle $\varphi = \arctan\mu$:

$$\eta_{drive} = \frac{\tan\lambda}{\tan(\lambda + \varphi)}$$



$$\eta_{back} = \frac{\tan(\lambda - \varphi)}{\tan\lambda}$$

The mechanism is self-locking when $\eta_{back} \le 0$, which holds when:

$$\lambda \le \varphi$$

Self-locking therefore requires **low drive efficiency**, which is why strongly self-locking gripper mechanisms tend to draw more current for the same force during motion.

**Example**

A lead screw has lead angle $\lambda = 3.0^\circ$ and thread friction coefficient $\mu = 0.12$, so $\varphi = \arctan(0.12) = 6.84^\circ$.

$$\eta_{drive} = \frac{\tan 3.0^\circ}{\tan(3.0^\circ + 6.84^\circ)} = \frac{0.0524}{0.1735} \approx 0.30$$

Since $\lambda < \varphi$, the screw is self-locking under static conditions.

**Output**

Drive efficiency is roughly 30%, and back-driving is not possible in the static condition. If friction falls to $\mu = 0.04$ (lubrication change, vibration-induced "micro-slip", wear), then $\varphi = 2.29^\circ < \lambda$, and the screw becomes back-drivable. Vibration is commonly understood to reduce effective thread friction and can cause creep in marginally self-locking screws [Inference: magnitude depends on frequency, amplitude, and design]. The values are illustrative.

#### Brake holding torque and the force at the fingers

For a holding brake of torque $T_b$ on the motor shaft, the retained grip force is:

$$F_{hold,brake} = k_m\,\frac{2\pi\,\eta_{back}'\,g\,T_b}{p}$$

where $g$ is the transmission ratio from the brake shaft to the screw, $p$ is the lead, $k_m$ is the finger kinematics factor, and $\eta_{back}'$ is the efficiency of the force transmission in the back-driving sense (note that for a locked brake, the relevant efficiency is that of the load path from the finger to the brake). A higher ratio between finger and brake shaft lowers the force that the brake torque must resist. Use the manufacturer's stated retention force where provided, as this expression involves uncertain loss terms.

#### Spring holding force

For a spring of rate $k_s$ and preload deflection $x_0$ at a stroke position $x$:

$$F_{spring}(x) = k_s\,(x_0 + x)\cdot k_m$$

The spring force varies with stroke, so retention force depends on the **part size**. A small part (more stroke closed) may be held with higher or lower force than a large part, depending on the spring geometry.

---

### Power-Loss Behavior Categories

```mermaid
flowchart TD
    A[Power lost to gripper] --> B{Holding mechanism present?}
    B -- No --> C[Back-drivable: fingers move under load]
    C --> D[Part may drop or shift]
    B -- Yes --> E{Type of mechanism}
    E -- Self-locking transmission --> F[Static hold by friction or geometry]
    E -- Spring-applied or permanent-magnet brake --> G[Hold by brake torque]
    E -- Spring-close or spring-open --> H{Spring direction}
    H -- Closing --> I[Fingers pushed to closed: retains part at spring force]
    H -- Opening --> J[Fingers pushed open: releases part]
    F --> K[Residual force below active force; sensitive to vibration and wear]
    G --> L[Residual force defined by brake rating; sensitive to brake wear and heat]
    I --> M[Residual force varies with stroke]
```

#### Behavior categories (typical product classes)

| Category | De-energized State | Typical Gripper Types | Best Fit |
| --- | --- | --- | --- |
| Fail-hold (retains) | Part remains gripped at reduced force | Self-locking screw, wedge, brake-equipped, spring-close | Transport of parts that must not drop; clamping during processing |
| Fail-open (releases) | Fingers open or move freely | Spring-open, non-locking back-drivable designs | Applications where trapping a person or part is the greater hazard |
| Fail-as-is, creep-prone | Position held initially, then drifts | Marginally self-locking or friction-held designs | Low-vibration, short-duration holds only |
| Fail-position-defined | Moves to a defined state, then holds | Gripper with stored energy (e.g., capacitor-backed ride-through) or with limited spring return | Controlled retreat to a safe state |

**Which is "safe" depends on the application.** A part that falls may cause damage or injury, whereas a part that cannot be released may trap a hand or a fixture. The risk assessment determines the preferred de-energized state.

---

### Energy Storage and Ride-Through

Some smart grippers or their drives tolerate brief interruptions using stored energy:

$$E_{cap} = \frac{1}{2}C\left(V_{start}^2 - V_{min}^2\right)$$

The ride-through time at a constant power $P_{load}$ is:

$$t_{ride} \approx \frac{E_{cap}}{P_{load}} = \frac{C\left(V_{start}^2 - V_{min}^2\right)}{2P_{load}}$$

**Example**

A supply bus has $C = 1000\ \mu\text{F}$ at 24 V, with a minimum operating voltage of 18 V and a load of 20 W:

$$E_{cap} = \tfrac{1}{2}(1000\times10^{-6})(24^2 - 18^2) = 0.5\times10^{-3}\times 252 = 0.126\ \text{J}$$



$$t_{ride} \approx \frac{0.126}{20} \approx 6.3\ \text{ms}$$

**Output**

The ride-through time is only about 6 ms, which covers micro-interruptions but not an actual supply failure. Ride-through capacitors are useful for brief dropouts and for controlled shutdown (saving parameters, setting a hold state, flagging an event), but should not be treated as a way to keep gripping force. The values are illustrative.

Larger energy buffers (supercapacitors, batteries) are sometimes used so the gripper can **complete a safe action** (such as engaging a brake or moving to a defined position) after power loss. The availability of such features is product-specific.

---

### Residual Holding Force and Retention Margin

Define the required force to retain a part against worst-case loads $F_{req}$ and the residual holding force after power loss $F_{res}$ (from the datasheet or measurement). The **retention margin** is:

$$S_{ret} = \frac{F_{res}}{F_{req}}$$

For a friction (force-closed) grip, the required clamping force across two fingers (two contact surfaces) with friction coefficient $\mu_f$ and a part of mass $m$ subjected to acceleration $a$ in the direction of the contact plane plus gravity is commonly estimated as:

$$F_{req} = \frac{m\,(g_0 + a)}{2\,\mu_f}\cdot S_f$$

where $g_0 = 9.81\ \text{m/s}^2$ and $S_f$ is a safety factor (often 1.5 to 3 or more, depending on risk [Inference: factor choice is application-specific]). In a form-fit grip, the finger geometry carries the load and the required clamping force may be much smaller.

**Example**

A 2.0 kg part is held with two fingers, $\mu_f = 0.3$, with acceleration of 5 m/s² along the load direction (robot motion), with a safety factor $S_f = 2$:

$$F_{req} = \frac{2.0\,(9.81 + 5)}{2 \times 0.3}\times 2 = \frac{29.62}{0.6}\times 2 \approx 98.7\ \text{N}$$

The gripper has a residual holding force of $F_{res} = 60\ \text{N}$ after power loss.

$$S_{ret} = \frac{60}{98.7} \approx 0.61$$

**Output**

Because $S_{ret} < 1$, the gripper cannot be relied upon to retain the part with a safety factor of 2 under robot-motion accelerations after a power loss. In a stationary condition with $a = 0$ and $S_f = 1.5$:

$$F_{req} = \frac{2.0 \times 9.81}{0.6}\times 1.5 \approx 49.1\ \text{N}$$

Then $S_{ret} = 60/49.1 \approx 1.22$. The part would be retained while stationary, but not during a dynamic stop. This shows that the **dynamic conditions at the moment of power loss** (often an emergency stop with robot deceleration) are the governing case. Values are illustrative.

---

### Dynamic Events Coinciding with Power Loss

Power loss rarely occurs in isolation. Common concurrent events include:

| Event | Effect on Retention |
| --- | --- |
| Emergency stop (category 0 or 1 stop) | Robot decelerates rapidly; inertial loads on the part rise sharply |
| Robot brake engagement | Possible jerk and impact loads at the gripper |
| Tool-changer decoupling | Power and signal lost while the tool may be loaded; verify that the changer cannot decouple under load |
| Collision | Shock loads on the fingers and mechanism |
| Supply brownout | Torque falls gradually; the gripper may lose force before status flags change |
| Cable break | Possible intermittent contact, causing repeated brownout and re-engagement |
| Controller crash | Gripper may continue holding in its last commanded state, or may fault depending on its watchdog configuration |

The decelerations during an emergency stop can be significantly larger than the programmed motion accelerations. The stopping behavior of the robot (category, ramp, brake delay) should be included when computing $F_{req}$.

---

### Behavior at Power Restoration

Behavior when power returns is as important as behavior at loss.

| Question | Why It Matters |
| --- | --- |
| Does the gripper retain its position and reference after restore? | Absolute encoders may retain position, while incremental encoders may require re-homing |
| Does it **automatically** resume the last command? | An unexpected motion (open or close) on restore can drop the part or crush an object, hand, or fixture |
| Does it hold force during start-up? | Some designs release briefly while the brake or drive initializes |
| Is the parameter set intact? | Loss during writes may corrupt the configuration |
| Does the controller re-establish the process data link before acting? | Avoids spurious commands from stale data |
| Is the part still present? | The system should confirm part state before continuing |

**Good practice**

- Require an **explicit command and acknowledgement** after restoration before any gripper motion.
- Read the **grip state and part-present flags** on restore, and let the controller decide on a recovery path.
- Design a **recovery routine**, in which a human or an automated sequence verifies the part and fixture state.
- Avoid auto-restart behavior that moves the gripper without operator awareness.

---

### Brake Behavior in Detail (Where Fitted)

| Aspect | Spring-Applied (Power-Off) Brake | Permanent-Magnet Brake |
| --- | --- | --- |
| De-energized state | Engaged by spring | Engaged by magnet holding the armature |
| Energized state | Released | Released by opposing coil flux |
| Holding torque | Defined by spring and friction disc | Defined by magnet and armature |
| Temperature sensitivity | Friction coefficient and spring rate vary | Magnet strength falls with temperature [Inference: grade dependent] |
| Release time | Typically in the low tens of milliseconds | Typically in the low tens of milliseconds |
| Engagement time | Short; contributes to a small slip during the engage period | Short |
| Wear | Friction discs wear with dynamic braking | Wear is low in static use |
| Typical use | Holding, not dynamic braking | Holding, not dynamic braking |

**Brake practices**

- Brakes are for **holding**, and are generally not rated for repeated dynamic stopping of a moving load. Check the datasheet for permitted emergency stop counts and energy.
- The brake must be **released** (powered) before the motor drives, and **engaged** before the motor torque is removed, in the right order, to avoid slip or drag. The drive sequence should respect the brake's engage and release times.
- Brake torque **degrades with wear, contamination, and temperature**. Periodic checks of holding torque may be required where specified.
- Brake release power adds to the gripper's idle consumption, and the brake may need its own supply capacity.

---

### Interaction with the Control System

#### Fail-state configuration

Smart grippers often expose configurable behavior on loss of communication or control:

| Configuration Item | Typical Options |
| --- | --- |
| Behavior on communication loss | Hold last command, open, close, stop and fault, freeze outputs |
| Watchdog timeout | Configurable time before the fault is declared |
| Behavior on fault clear | Require acknowledgement, auto-resume |
| Behavior on over-temperature | Warn, derate, trip and hold/release (per design) |
| Behavior at power-up | Wait for command, home, move to a preset position |

These options are **device-specific**. They can be set by parameters (for example via IO-Link ISDU or fieldbus configuration), and parameter storage and backup should be part of commissioning.

#### State machine for power-loss events

```mermaid
stateDiagram-v2
    [*] --> Powered
    Powered --> Holding: grasp established
    Holding --> PowerLoss: supply lost or brownout
    PowerLoss --> ResidualHold: mechanism retains part
    PowerLoss --> Released: no retention or fail-open
    ResidualHold --> PowerRestored: supply returns
    Released --> PowerRestored: supply returns
    PowerRestored --> StateCheck: read grip state and part-present
    StateCheck --> Recovery: operator or sequence acknowledges
    Recovery --> Powered: part and fixture verified
    StateCheck --> Fault: inconsistent state
    Fault --> Recovery: after inspection
```

#### Example PLC handling

**Example**

```iecst
FUNCTION_BLOCK FB_PowerLossGuard
VAR_INPUT
    GripperLinkOk   : BOOL;   // fieldbus / IO-Link link status
    SupplyOk        : BOOL;   // monitored 24 V supply relay or voltage monitor
    PartPresent     : BOOL;   // independent sensor preferred
    GripStateHold   : BOOL;   // gripper reports holding
    OperatorAck     : BOOL;
    ResetCmd        : BOOL;
END_VAR
VAR_OUTPUT
    InhibitMotion   : BOOL;   // block robot and gripper motion commands
    RecoveryRequired: BOOL;
    Alarm           : BOOL;
END_VAR
VAR
    tonLink : TON;
    State   : INT := 0;       // 0 normal, 1 loss detected, 2 await ack
END_VAR

tonLink(IN := NOT GripperLinkOk OR NOT SupplyOk, PT := T#100MS);

CASE State OF
    0:  // Normal
        InhibitMotion := FALSE;
        IF tonLink.Q THEN
            State := 1;
        END_IF

    1:  // Loss detected: inhibit motion, raise alarm
        InhibitMotion := TRUE;
        Alarm := TRUE;
        RecoveryRequired := PartPresent OR GripStateHold;
        IF GripperLinkOk AND SupplyOk THEN
            State := 2;
        END_IF

    2:  // Power restored: wait for explicit acknowledgement; no automatic motion
        IF OperatorAck AND ResetCmd THEN
            Alarm := FALSE;
            RecoveryRequired := FALSE;
            InhibitMotion := FALSE;
            State := 0;
        END_IF
END_CASE
END_FUNCTION_BLOCK
```

This logic is illustrative. It is a non-safety control function and must not replace a safety-rated design where personal protection depends on the response.

---

### Testing and Verification

Power-loss retention should be **measured on the installed gripper with the real part**, not inferred from the catalog alone.

**Test procedure**

1. Fit production fingers and the heaviest or most demanding part.
2. Establish a grip at the production force and confirm holding.
3. Remove power (cut the gripper supply, not only the command) while the gripper is static, and observe retention for a defined time (for example, several minutes or hours as the process requires).
4. Repeat with the robot executing its production motion, and cut power during the **worst-case acceleration** and during an emergency stop.
5. Repeat at the **temperature extremes** of the application, and with a **worn** or **contaminated** gripper if possible.
6. Repeat with vibration representative of the cell (conveyor, machining process, other robot axes).
7. Measure the **residual holding force** with a force gauge or load cell where practical.
8. Check the behavior at **power restoration** (no unexpected motion, correct state report).
9. Record the results, firmware version, finger set, and part reference.

**Acceptance criteria**

- Retention margin $S_{ret} \ge 1$ for the defined worst case, plus the safety factor chosen in the risk assessment.
- No creep beyond the allowable position change over the required holding time.
- No uncommanded motion on restore.
- Alarm and recovery logic work as designed.

Fault-injection tests (unplugging the supply, tripping the breaker, tool-changer decoupling under load where permitted) should be included during commissioning.

---

### Selection Guidance by Application

| Application | Preferred De-Energized Behavior | Typical Choice |
| --- | --- | --- |
| Transport of heavy or fragile parts above people or equipment | Fail-hold | Self-locking mechanism, brake, or spring-close with a verified retention margin |
| Machine tending with long dwell and clamping | Fail-hold | Self-locking or brake, with a secondary mechanical safeguard (for example, a lower support or a dedicated clamp) |
| Collaborative operation with a risk of trapping body parts | Often fail-open or limited force, subject to risk assessment | Lower force design, force-limited or spring-open; verify against the relevant collaborative requirements |
| Part inspection or testing needing precise position | Fail-hold with no creep | Brake or self-locking with low backlash |
| Cleanroom or vacuum | Fail-hold; avoid shedding | Enclosed mechanism, low-particle brake |
| Variable part sizes | Fail-hold with retention margin across the range | Brake or self-locking; avoid spring-close if the spring force varies strongly with stroke |
| High vibration or shock | Fail-hold with high margin | Wedge or brake designs, with secondary retention |

The choice between hold and release is a **hazard trade-off**, not a quality grade. It must be made from the application's risk assessment.

---

### Secondary Retention Measures

Where dropping a part is unacceptable, a single holding mechanism may not be adequate. Complementary measures include:

- **Form-fit fingers** shaped to the part, so that retention does not rely on friction alone.
- **Mechanical catch, hook, or support** under the part.
- **Redundant holding** (for example, a self-locking mechanism plus a brake).
- **Part-presence sensing** independent of the gripper's internal flags.
- **Guarding or exclusion zones** under the transport path where hazards from a dropped part exist.
- **Slower decelerations** on emergency stops (controlled stop categories where permitted by the risk assessment).
- **Reduced payload or speed** to restore retention margin.
- **Uninterruptible or buffered supply** to the gripper (and, if appropriate, the robot) to allow a controlled stop and safe state.

---

### Safety and Standards Context

| Topic | Relevance |
| --- | --- |
| ISO 10218-1 / -2 | Robot and robot system safety; tooling and gripper hazards are part of the application assessment |
| ISO/TS 15066 | Collaborative operation, including contact force and pressure limits [verify current status and any successor documents] |
| ISO 13849-1, IEC 62061 | Functional safety of control systems; needed where a safety function (for example, force limiting or safe retention) is claimed |
| IEC 61800-5-2 | Drive safety functions, including STO; STO removes torque but does not by itself ensure a held position |
| ISO 12100 | Risk assessment and risk reduction principles |
| ISO 11593, ISO 9409-1 | Tool changer and flange interfaces |
| IEC 60204-1 | Electrical equipment of machines, including stop categories |
| IEC 60529 | IP code (contextual for brake and mechanism environments) |

**Important boundaries**

- The statement "this gripper holds the part on power loss" in a catalog is a **performance description**, not a certification of a safety function.
- STO and similar drive functions **remove** motor torque. On a back-drivable gripper, that will release the part, which may be an unsafe outcome if not anticipated.
- A **safety-rated holding function** requires components, architecture, validation, and documentation consistent with the applicable standards. Verify the current editions for compliance-critical projects.
- Do not rely on diagnostic flags (part present, in position, holding) to protect people.

---

### Common Pitfalls

- Assuming that **any electric gripper** holds its part on power loss, regardless of mechanism.
- Treating **self-locking** as an absolute guarantee, ignoring vibration, shock, wear, and lubrication change.
- Using the **active gripping force** in calculations instead of the **residual** holding force.
- Ignoring **dynamic loads at the moment of power loss**, especially emergency-stop decelerations.
- Overlooking **spring force variation with stroke**, so that small parts or large parts are held with less force than assumed.
- Allowing **automatic motion on power restoration**.
- Forgetting that **STO** or drive disable can release a back-drivable gripper.
- Not testing at **temperature extremes** or with **worn** mechanisms.
- Confusing **communication loss** behavior with **power loss** behavior; the gripper may continue to hold its last command or may fault, depending on configuration.
- Relying on **thermal derating** or **over-temperature trip** to keep a part, since both can reduce holding force while power is present.
- Selecting a **fail-hold** design in an application where trapping a person's hand is the dominant hazard, or the reverse, without a risk assessment.
- Failing to check **tool-changer** behavior, so that the changer decouples power and signals while loaded.

---

### Best Practices

- Obtain the **de-energized behavior** (hold, release, residual force, conditions, and limits) from the datasheet and confirm it with the manufacturer if unclear.
- Compute the **retention margin** against the **worst-case dynamic condition**, including emergency stops, with an agreed safety factor.
- Choose the **fail state** from a documented risk assessment, and apply **secondary retention** where dropping a part is unacceptable.
- Configure **communication-loss** and **watchdog** behavior deliberately, and document it.
- Require **explicit acknowledgement** before motion after power restoration, and verify the part state.
- Verify with **physical tests**: static, dynamic, temperature, vibration, and restore behavior.
- Monitor and trend **brake or mechanism condition** where diagnostics support it (for example, holding torque tests, friction indicators, position creep).
- Include **power loss events** in the maintenance record (event counters, last-state logs).
- Keep **tool-changer** and **cable** reliability in view, since interruptions often come from connectors and cables.
- Provide **operator guidance** for part removal and safe recovery after a power loss, including how to release a held part when the gripper is de-energized (for example, manual release features, if available).

---

### Manual Release and Service Considerations

A gripper that holds on power loss may also **trap** a part, a fixture, or an object. Recovery planning should include:

- **Manual release features** (a release screw, lever, or brake release) where the product offers them, and the procedure to use them.
- **Safe access** to the gripper and part, considering stored energy from springs and loaded mechanisms.
- **Lockout and tagout** practices consistent with the site's procedures before manual intervention.
- **Instructions** for unclamping a part after a failure, particularly where the part could drop or the robot could move.
- **Parameter and reference recovery** (re-homing, re-teaching) after a power loss, and for absolute versus incremental encoders.

---

**Conclusion**

Holding behavior on power loss is determined by the gripper's mechanism: self-locking transmissions, spring-applied or permanent-magnet brakes, springs, and geometry can retain a part, whereas back-drivable designs release it. Residual holding force is typically lower than active gripping force, depends on friction, temperature, wear, and stroke, and must be compared with the worst-case dynamic loads that occur during an emergency stop or tool-changer event. The preferred de-energized state, hold or release, is a hazard decision made through the application risk assessment, not a general rule. A robust design verifies retention by measurement, configures communication-loss and restoration behavior deliberately, adds secondary retention where a drop is unacceptable, and treats diagnostics and thermal protection as non-safety functions. Specific behavior, limits, and release procedures vary by manufacturer and product, so the datasheet and the manufacturer's guidance remain the authority.

**Related Topics**

- Electric gripper sizing procedure (force, stroke, and speed requirements)
- Gripping force calculation, friction coefficients, and safety factors
- Self-locking mechanisms: lead screws, worm gears, and wedge-hook designs
- Brakes and holding mechanisms in electric actuators
- Duty cycle limits and thermal behavior of electric grippers
- Gripper diagnostics and condition data (part-present, position creep, event logs)
- Emergency stop categories, robot stopping distance, and gripper retention
- Safe torque off (STO) and drive safety functions
- Tool changer design and decoupling protection
- Collaborative gripper design and force-limiting
- Fieldbus and IO-Link fail-state and watchdog configuration