## Gripper Safe-State Design and Power Loss Behavior


### Purpose and Scope

A gripper's **safe state** is the condition it must reach, and the behavior it must show on the way there, when energy or control is lost or when a safety function is demanded. The question sounds simple ("should it hold or release?"), but the answer depends on the load, the motion, the people nearby, and the energy the gripper uses. A gripper that drops a 20 kg casting when the air fails creates a crushing hazard below it. A gripper that keeps clamping when the robot stops can trap a hand between its jaws.

This reference covers how to define the safe state, how different gripper technologies behave when power is lost, the circuit and mechanical patterns that implement the chosen behavior, how restart is controlled, and how the behavior is verified and documented.

**Key Points**

- There is **no universal safe state**. "Hold on loss" is common for heavy or hazardous loads, "release on loss" is chosen where entrapment dominates, and some applications need a **hybrid** (hold, but with limited force and a means of manual release).
- The safe state must be defined for **every loss event**: electrical power, compressed air or vacuum, control signal and communication, emergency stop, protective stop, power restoration, and brown-out.
- **Passive holding** (springs, self-locking mechanisms, brakes, check valves, permanent magnets) is more robust against power loss than active holding, because it needs no energy to stay in the safe state.
- Breakdown of the end-effector, its workpiece, or its power source is recognized by OSHA's technical manual as a mechanical failure hazard, with parts release and gripper mechanism failure listed among the sources of struck-by injuries. Pneumatic power, typically at 80 to 90 psi, is described as common for end-effectors.
- ISO/TR 20218-1:2018, a technical report that gives guidance (not mandatory requirements) on safe design and integration of end-effectors, contains a dedicated treatment of grippers covering grasp-type grippers (force closure and form closure), magnetic grippers, and vacuum grippers, and includes examples of gripper safety performance assessment.
- Where the safe state depends on sensors, valves, or logic, those elements form a **safety-related control function** and need a documented reliability level, for example a Performance Level under ISO 13849-1.

### Failure and Loss Events to Consider

| Event | Typical cause | What the gripper must do (to be defined per application) |
| --- | --- | --- |
| Loss of electrical supply | Power failure, tripped breaker, unplugged cable, blown fuse | Reach and keep the defined safe state without power |
| Loss of compressed air | Supply failure, hose rupture, leaking fitting, upstream valve closed | Same, without pressure |
| Loss of vacuum supply | Compressed air loss to ejector, pump trip, blocked filter | Retain part for a defined time or indefinitely |
| Loss of control signal or communication | Cable break, connector fault, network fault, controller stop | Reach safe state through a watchdog or defined fail-safe output behavior |
| Emergency stop | Operator action | Control hazards while avoiding creating new ones such as dropping a load |
| Protective stop | Safeguard triggered | Same, with defined resume conditions |
| Brown-out or voltage dip | Supply sag, inrush from other loads | No unintended motion or release; controlled reboot |
| Power restoration | Supply returns | No unexpected movement; defined reset and restart |
| Controller reboot or firmware fault | Software hang, reset | Outputs go to a defined state, not to an arbitrary or stale value |
| Stored energy release | Trapped air, spring preload, vacuum reservoir | Residual energy does not cause hazardous motion |

### Defining the Safe State

#### Decision Factors

| Factor | Bias toward **hold** | Bias toward **release** |
| --- | --- | --- |
| Workpiece mass and height | Heavy, brittle, hot, sharp, or hazardous (molten, chemical) | Light, soft, low hazard if dropped |
| People below or near the path | Falling load would be struck-by hazard | Hand or body part could be trapped by closing jaws |
| Jaw closing force and speed | Low, controlled | High enough to injure on closure |
| Ability to free a trapped person | Manual release mechanism available | Not available |
| Process hazards | Dropped part would release energy, spill, or ignite | Part retention itself is hazardous |
| Collaborative operation | Light and compliant gripper with force limiting | Clamping force can exceed contact limits |
| Next process step | Part must stay positioned for restart | Part must be freed for removal |

The decision is a **risk assessment output**. The integrator records it with the reasoning, because it will be reviewed during validation and again after any change to the load or the application.

#### Safe-State Patterns

| Pattern | Behavior on loss | Typical use | Main risk to evaluate |
| --- | --- | --- | --- |
| Hold (passive) | Gripper retains grip with force sufficient for the load, without energy | Heavy or hazardous parts, overhead transfer | Trapped person; difficulty clearing after stop; excessive static clamp force for collaborative use |
| Hold with limited force | Spring or mechanical element holds at a force below injury thresholds | Collaborative handling of moderate loads | Load may slip if actual dynamic load exceeds the limited force |
| Hold for a defined time | Retention decays over a known time, enough to stop and secure the load | Vacuum gripping with reservoir | Decay time depends on seal quality, surface porosity, temperature |
| Release (passive) | Jaws open or vacuum collapses | Light parts where entrapment is the dominant hazard | Dropped parts; part damage; downstream hazards |
| Freeze last position | Actuator stays where it is, with no energy | Some electric grippers with non-backdrivable drives | Position may not equal a safe state; part may be partially gripped |
| Controlled release | Stored energy (capacitor, accumulator) drives a defined release sequence | Applications that must put the part down before power ends | Reliability of the stored energy source and its monitoring |

### Power Loss Behavior by Gripper Technology

| Technology | What happens at power or air loss | Design measures that set the safe state |
| --- | --- | --- |
| Pneumatic, double-acting | Chambers lose pressure or trap residual pressure depending on valve; jaws may drift, open, or close | Pilot-operated check valves close to the actuator, mechanical self-lock, spring assist, defined valve position on power loss, residual-pressure exhaust |
| Pneumatic, single-acting (spring return) | Spring drives jaws to its rest position, either open or closed depending on the design | Select spring-close for hold-on-loss, spring-open for release-on-loss |
| Electric (motor driven) | Torque goes to zero; behavior depends on drive train | Non-backdrivable mechanisms (lead screw, worm gear), spring-applied holding brake, safe torque off combined with a brake |
| Vacuum (ejector based) | Compressed air loss stops vacuum generation; vacuum decays through leaks | Check valve in the vacuum line, vacuum reservoir, blow-off disabled in safe state, vacuum monitoring |
| Vacuum (pump or blower based) | Electrical loss stops the pump | Check valves, reservoir, monitoring |
| Magnetic, electromagnet | Holding force vanishes with current | Not suited to hold-on-loss for hazardous loads; consider permanent or electro-permanent magnets |
| Magnetic, permanent or electro-permanent | Holds without power | Release requires energy or mechanical action, so consider manual release means |
| Hydraulic | Pressure decays unless valves and accumulators hold it | Load-holding valves, accumulators, relief valves |
| Soft or adaptive pneumatic | Bladder deflates, grip lost | Typically release-on-loss unless combined with a mechanical lock |

(svg_diagram) Retention force versus time after power or air loss

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" font-family="sans-serif" font-size="13">
<title>(svg_diagram) Retention force after loss of energy</title>
<rect x="10" y="10" width="760" height="300" fill="#fafafa" stroke="#999" />
<text x="20" y="32" font-weight="bold">(svg_diagram) Retention force versus time after loss of energy</text>
<line x1="80" y1="50" x2="80" y2="270" stroke="#000" stroke-width="2" />
<line x1="80" y1="270" x2="740" y2="270" stroke="#000" stroke-width="2" />
<text x="28" y="60" font-size="12">Force</text>
<text x="690" y="292" font-size="12">Time after loss</text>
<line x1="80" y1="150" x2="740" y2="150" stroke="#be185d" stroke-width="2" stroke-dasharray="6,4" />
<text x="560" y="144" font-size="12" fill="#be185d">Required holding force</text>
<polyline points="80,95 720,95" fill="none" stroke="#15803d" stroke-width="3" />
<text x="480" y="87" font-size="12" fill="#15803d">Passive mechanical lock (no energy needed)</text>
<polyline points="80,95 180,110 280,128 380,148 480,170 580,192 680,208 720,214" fill="none" stroke="#1d4ed8" stroke-width="3" />
<text x="470" y="236" font-size="12" fill="#1d4ed8">Check valve with slow leakage decay</text>
<polyline points="80,95 90,150 100,200 120,244 160,262 720,266" fill="none" stroke="#a16207" stroke-width="3" />
<text x="170" y="256" font-size="12" fill="#a16207">No holding measure: rapid loss</text>
<line x1="388" y1="150" x2="388" y2="270" stroke="#1d4ed8" stroke-dasharray="3,3" />
<text x="396" y="262" font-size="11" fill="#1d4ed8">hold time limit</text>
</svg>

### Pneumatic Grippers

#### Valve and Circuit Patterns

| Pattern | Behavior at air loss | Notes |
| --- | --- | --- |
| 5/3 valve, closed center | Both chambers trapped; jaws held by trapped air | Leakage through seals and valve spools lets pressure decay; hold time is finite; heat and temperature change pressure |
| 5/2 mono-stable valve | Valve spring returns spool, but with no air there is no force | Air loss needs a mechanical lock or spring assist to hold |
| Pilot-operated check valves on both ports, close to the cylinder | Trap pressure in the actuator side even if the line is vented | Reduces leakage paths; check valve must be positioned to avoid long hose volume; opening pilot must be controlled in safe state |
| Single-acting, spring-close | Spring closes and holds with spring force | Constant spring force is the holding force, which also applies to a hand if one is in the jaws |
| Self-locking mechanism (wedge, toggle, lever lock) | Mechanical hold independent of pressure | Needs defined release means; wear and lubrication influence holding |
| Pressure accumulator plus valve | Provides a defined hold time or a controlled release | Accumulator volume and leakage determine time |

Pneumatic safety circuits also follow the general rules for pneumatic systems in ISO 4414, including behavior on loss of pressure and prevention of unexpected movement when pressure returns.

#### Residual Energy and Restoration

- **Trapped air** can drive movement when a valve shifts or a fitting is loosened. Provide a means to exhaust it, with a visible pressure indicator on the gripper side.
- **Sudden re-pressurization** after air restoration can slam jaws. Use a soft-start valve or a slow pressure ramp so that restoration does not cause abrupt motion.
- **Valve position at power loss** must be defined and verified, because a bi-stable valve stays where it was while a mono-stable valve springs back.

#### Holding Force Requirement

For a friction grip with $n$ contact surfaces, a friction coefficient $\mu$, and a payload of mass $m$ accelerating at $a$, the required grip force with a safety factor $S$ is approximately:

$$F_{grip} \ge \frac{S\cdot m\,(g + a)}{\mu\cdot n}$$

This simplified expression ignores moment loads, off-center gripping, and shock. Form-closure grips (parts nested in a shape) rely less on friction but have their own release and capture limits. The holding force available in the **power-loss state** (spring force, trapped pressure after decay, mechanical lock) must satisfy this, not just the force available in normal operation.

#### Pressure Decay Hold Time

With a simple linear leakage model, trapped pressure decays exponentially:

$$p(t) = p_0\,e^{-t/\tau},\qquad \tau = \frac{V}{C}$$

where $V$ is the trapped volume and $C$ is an effective leakage conductance. The time until pressure falls to the minimum value $p_{min}$ that still provides the required force is:

$$t_{hold} = \tau\,\ln\frac{p_0}{p_{min}}$$

Real leakage is not purely linear and depends on temperature, seal wear, and valve condition, so measured hold times replace this estimate in validation [Inference: the model is a first-order approximation].

### Electric Grippers

| Drive train | Behavior with torque removed | Comment |
| --- | --- | --- |
| Lead screw with high friction or low lead angle | Typically self-locking, holds position | Self-locking depends on friction and can be overcome by vibration or shock |
| Worm gear | Often self-locking | Efficiency losses; holding degrades with wear |
| Ball screw or rack and pinion | Backdrivable, jaws can open under load | Needs a brake or mechanical lock |
| Spring-applied holding brake | Brake engages when power is removed | Holding torque rating, wear, and release behavior must be checked |
| Spring preload | Spring keeps closing force | Force is constant and may exceed human contact limits |

Drive-level safety functions defined in IEC 61800-5-2 include **safe torque off (STO)**, which removes torque-producing energy from the motor, and **safe brake control (SBC)**, which provides a safe signal to control an external brake. STO alone does not hold a backdrivable load. For hold-on-loss in an electric gripper, the holding function is therefore usually the brake or a non-backdrivable mechanism, with STO used to prevent unexpected motion while the brake holds.

#### Electric Gripper Design Points

- **Cable and connector loss**: define behavior if the motor power or encoder cable is disconnected. Many grippers go limp without encoder feedback unless a brake holds.
- **Brown-out**: a voltage dip should not release the brake and should not reset the drive into an arbitrary position command.
- **Position loss on power cycle**: grippers with incremental encoders may need re-homing, so define a safe restart sequence that does not open the jaws on a held part.
- **Stored energy for controlled release**: some designs use a capacitor or battery to complete a defined release or to keep a brake open or closed for a controlled sequence. The energy source and its health monitoring are part of the safety design.

### Vacuum Grippers

Vacuum grippers lose holding force as soon as vacuum generation stops and leakage raises the pressure. The behavior depends on the seal between cup and workpiece, the surface texture, and the volume connected to the cup.

| Measure | Effect |
| --- | --- |
| Check valve between ejector and cups (or per cup or zone) | Traps vacuum when supply is lost |
| Vacuum reservoir | Increases connected volume and slows pressure rise |
| Per-cup valves | Limits the loss to cups that are not sealed |
| Vacuum switch or transducer | Detects vacuum level for permissive and monitoring |
| Blow-off disabled in the safe state | Prevents active release from a loss signal |
| Mechanical support or form closure | Adds retention for porous, rough, or heavy parts |
| Higher safety factor on lifting force | Accounts for leakage and acceleration |

Vacuum level decays toward ambient as leakage flows in. Using the magnitude of vacuum below ambient $v$, a first-order model gives:

$$v(t) = v_0\,e^{-t/\tau},\qquad \tau = \frac{V}{S_{leak}}$$

and the hold time until the vacuum falls to a minimum usable level $v_{min}$:

$$t_{hold} = \tau\,\ln\frac{v_0}{v_{min}}$$

where $V$ is the connected volume and $S_{leak}$ is an effective leakage flow capacity expressed as a volume flow at ambient conditions. As with pneumatic decay, the model is a first-order estimate and the actual hold time is measured on the real workpiece and cup combination.

**Example**

```python
from math import log

G = 9.81

def required_grip_force(mass, accel, mu, n_surfaces, safety_factor):
    """Friction-grip force estimate in newtons."""
    return safety_factor * mass * (G + accel) / (mu * n_surfaces)

def decay_hold_time(volume_l, leak_lps, level0, level_min):
    """First-order decay of vacuum (or pressure) level: returns (tau_s, hold_time_s)."""
    tau = volume_l / leak_lps
    return tau, tau * log(level0 / level_min)

# Illustrative inputs only
f_req = required_grip_force(mass=3.0, accel=10.0, mu=0.3, n_surfaces=2, safety_factor=2.0)
spring_force = 250.0  # N available from the spring in the power-loss state (illustrative)
print(f"Required grip force = {f_req:.1f} N")
print(f"Spring-only force margin = {spring_force / f_req:.2f}")

tau, t_hold = decay_hold_time(volume_l=1.0, leak_lps=0.05, level0=60.0, level_min=35.0)
print(f"Vacuum tau = {tau:.1f} s, hold time to 35 kPa = {t_hold:.1f} s")
```

**Output**



```
Required grip force = 198.1 N
Spring-only force margin = 1.26
Vacuum tau = 20.0 s, hold time to 35 kPa = 10.8 s
```

The inputs are illustrative. Real values come from measured friction on the actual workpiece surface, the real robot acceleration profile, and measured leakage. A hold time of about 11 seconds in this example is only acceptable if the safety analysis shows that the robot and cell can reach a secured condition within that time with margin.

### Magnetic Grippers

| Type | Power loss behavior | Notes |
| --- | --- | --- |
| Electromagnet | Holding force collapses as current decays; residual magnetism can hold lightly | Not suited to hazardous overhead loads without a mechanical backup |
| Permanent magnet with mechanical release | Holds without power | Release requires actuation energy or mechanical action |
| Electro-permanent magnet | Holds without power; switched by a current pulse | Verify behavior if power fails during a switching pulse |

Holding force depends strongly on the material, thickness, surface condition, and air gaps, so the effective force on a rough or coated workpiece can be far below catalog values.

### Interaction With Robot Stops

Robot stop functions follow IEC 60204-1 stop categories: category 0 removes power immediately, category 1 performs a controlled stop and then removes power, and category 2 stops with power maintained. Emergency stop typically results in category 0 or 1, while protective stops commonly use category 1 or 2.

| Design question | Guidance |
| --- | --- |
| Does emergency stop remove power from the gripper? | If holding depends on power, emergency stop creates a drop hazard. Prefer **passive holding** so power removal is safe. If active holding is retained, document that this energy is deliberately kept and that it creates no other hazard. |
| Can the gripper release on a stop? | Release on stop must be a conscious design choice with the load and surroundings considered. |
| What happens during a protective stop? | The gripper normally keeps its state, and the robot resumes only after defined reset conditions. |
| Is a safe torque off or safe brake signal provided to the gripper drive? | Link it to the robot's stop functions so a stop does not create unintended motion or release. |
| What if the robot moves with a gripper that has lost grip? | Monitor grip state while moving and trigger a defined reaction (stop or reduced speed) when grip is lost. |

### Collaborative Operation Considerations

When a person and robot share a workspace under power and force limiting, the gripper's **static clamping force** and **closing behavior** matter. Guidance in ISO/TR 20218-1 includes reducing and monitoring grip force so it does not exceed acceptable levels when the maximum force of the gripper exceeds the risk assessment limits, specifying maximum and minimum grasping force limits, and using mechanical couplings that yield at a set force or compliant links that dissipate energy. This guidance is addressed to end-effectors in robot systems including collaborative applications.

Consequences for safe-state design:

- A hold-on-loss mechanism with a **high constant spring force** can exceed injury limits if a body part is in the jaws. Choose a lower clamp force, add a force-limiting element, or provide a means to open the jaws safely.
- Mass, shape, and contact geometry of the gripper enter the contact force and pressure analysis, so the power-loss state (for example, jaws closed with sharp edges exposed) should be assessed, not only the normal state.
- **Manual release** (bleed valve, release screw, mechanical lever) allows freeing a trapped person or removing a workpiece after a stop.

### Communication Loss and Fail-Safe Output Behavior

When a gripper is commanded over a fieldbus or IO-Link, the controller or network can fail while the gripper still has power. Define behavior for the following cases:

| Case | Design measure |
| --- | --- |
| Cable break or connector loss | Watchdog on the gripper or I/O device that drives outputs to a defined state after a time-out |
| Controller stop or program stop | Outputs set to configured **fault** or **idle** values (hold last state or go to a configured state, depending on the device and protocol) |
| Network fault | Fail-safe substitute values on output modules, with the substitute value consistent with the chosen safe state |
| Stale command | Command with a life counter or toggle bit so the gripper can detect that commands are no longer updating |
| Safety signals over the network | Use a safety protocol that follows the black-channel principle (the safety layer assumes the network is untrusted and adds CRC, sequence counters, and time-outs) |

"Hold last state" is not automatically safe, because the last commanded state could be "open" during a transfer. Verify the configured behavior on the actual device, since the options and names differ by protocol and vendor [verify against device documentation].

### Restart and Reset Behavior

Preventing unexpected start-up is a requirement of ISO 14118 for machinery. For grippers, the following apply on restoration of power, air, or communication:

1. The gripper does **not move or release** until a deliberate command is given after a defined reset.
2. A **gripper state check** (position, part presence, pressure or vacuum) runs before the robot is allowed to continue a cycle.
3. A **recovery path** exists: for example, a controlled sequence to put a held part into a safe location or to open the jaws with the robot stationary.
4. **Pressure restoration is gradual** so jaws do not slam.
5. **Reset authority** is defined: whether an operator, a supervisor, or an automatic routine can reset, and under what conditions.

### Gripper Safe-State Specification

A safe-state requirement is recorded as part of the safety requirements specification for the application. A compact template:

```yaml
gripper_safe_state:
  id: SF-GRIP-01
  gripper: parallel pneumatic gripper, spring-close, self-locking
  load_case:
    max_mass_kg: 3.0
    max_acceleration_m_s2: 10.0
    friction_coefficient_assumed: 0.3
  triggers:
    - loss_of_electrical_power
    - loss_of_compressed_air
    - emergency_stop
    - protective_stop
    - fieldbus_timeout
  safe_state: hold
  hold_requirement:
    force_min_N: 200
    hold_time: indefinite   # passive mechanical lock and spring
  release_requirement:
    manual_release: yes
    manual_release_force_N: documented
  restart:
    automatic_release_on_power_up: no
    reset_required: operator_reset_after_grip_state_check
  monitoring:
    grip_state_sensors: dual_channel_jaw_position
    part_present: yes
  required_performance_level: determined_by_risk_assessment
  validation: [power_off_test, air_off_test, comm_loss_test, restart_test, manual_release_test]
```

### Control Logic Sketch: Safe-State Arbitration

The following IEC 61131-3 Structured Text sketch shows **non-safety** control logic that arbitrates gripper commands and blocks unexpected release on restart. Safety functions that depend on this behavior must be implemented in safety-rated logic or hardware, not in standard PLC code. Names and bit meanings are illustrative.

```pascal
TYPE GripState : (SAFE_HOLD, NORMAL, FAULT, RESTART_WAIT);
END_TYPE

VAR
    state          : GripState := RESTART_WAIT;
    commOk         : BOOL;    // communication healthy (watchdog and life counter checked)
    airOk          : BOOL;    // pressure switch OK
    partPresent    : BOOL;
    gripClosed     : BOOL;
    resetPB        : BOOL;    // deliberate operator reset
    cmdClose       : BOOL;
    cmdOpen        : BOOL;
    outHoldValve   : BOOL;    // energized = hold command (valve spring defaults to hold if de-energized)
    outOpenValve   : BOOL;
END_VAR

CASE state OF
    RESTART_WAIT:                       // after power-up: no motion, no release
        outHoldValve := FALSE;          // de-energized state = hold by design (spring/mechanical)
        outOpenValve := FALSE;
        IF commOk AND airOk AND resetPB AND (gripClosed = partPresent) THEN
            state := NORMAL;
        END_IF;

    NORMAL:
        IF NOT commOk OR NOT airOk THEN
            state := SAFE_HOLD;
        ELSIF cmdOpen AND NOT cmdClose THEN
            outOpenValve := TRUE;  outHoldValve := FALSE;
        ELSE
            outOpenValve := FALSE; outHoldValve := cmdClose;
        END_IF;

    SAFE_HOLD:                          // loss detected: remove open command, keep hold
        outOpenValve := FALSE;
        outHoldValve := FALSE;          // passive hold
        IF commOk AND airOk THEN
            state := RESTART_WAIT;      // never auto-release on recovery
        END_IF;

    FAULT:
        outOpenValve := FALSE;
        outHoldValve := FALSE;
        IF resetPB AND commOk AND airOk THEN
            state := RESTART_WAIT;
        END_IF;
END_CASE;
```

**Output**: after any loss of communication or air, the open command is removed and the gripper stays in its passive hold state, and recovery returns first to a reset-wait state rather than directly to normal operation, so the gripper never opens by itself on recovery.

### Selecting a Safe-State Approach

```mermaid
flowchart TD
    A["Identify load, motion, people, and process hazards"] --> B{"Dropped load a significant hazard?"}
    B -- "Yes" --> C{"Closing or clamping force a hazard to people?"}
    B -- "No" --> D["Release on loss, or hold for short defined time"]
    C -- "No" --> E["Hold on loss with passive mechanism"]
    C -- "Yes" --> F["Hold with limited force plus manual release and force monitoring"]
    D --> G["Check downstream hazards of release"]
    E --> H["Define release means and recovery procedure"]
    F --> H
    G --> I["Specify behavior for every loss event and restart"]
    H --> I
    I --> J["Select technology and circuit: valves, locks, brakes, reservoirs, monitoring"]
    J --> K["Assign required reliability to functions that depend on sensors, valves, logic"]
    K --> L["Validate by test: power, air, comms, e-stop, restart, manual release, endurance"]
    L --> M["Document residual risk and maintenance intervals"]
```

### Verification and Validation

| Test | Method | Pass criterion (examples to be specified per application) |
| --- | --- | --- |
| Electrical power loss | Remove gripper and controller power with the heaviest, slipperiest workpiece at the worst pose and speed | Load retained or released exactly as specified |
| Compressed air loss | Close or vent the supply and measure retention over time | Force or vacuum stays above the minimum for the required time |
| Partial pressure drop | Reduce pressure in steps | Behavior at and below the minimum operating pressure is as specified |
| Leakage decay | Record pressure or vacuum versus time with the real workpiece | Measured hold time meets the requirement with margin |
| Communication loss | Disconnect cable, stop controller, inject network fault | Outputs reach the configured safe state within the time requirement |
| Brown-out | Dip supply voltage | No release, no unintended movement, controlled reboot |
| Emergency stop and protective stop | Trigger at maximum speed and payload | Safe state reached; no release unless specified |
| Restart | Restore power, air, and communication in different orders | No movement or release until reset; state check works |
| Manual release | Operate the release means under load | Release possible within defined effort and time |
| Endurance and environment | Cycle at rated duty, at temperature extremes, with contamination | Spring, seal, valve, and lock behavior within specification |
| Workpiece variation | Test mass, surface, and geometry extremes | Retention margin maintained |

Record the test method, conditions, results, and any deviations, and repeat the relevant tests after changes to the gripper, workpiece, speed, or supplier.

### Maintenance and Information for Use

ISO/TR 20218-1 treats the information necessary for use as part of safe end-effector design and integration, and the 2025 revision of ISO 10218 (the series of robot safety standards, with Part 2 covering robot applications) is reported to have merged end-effector guidance from the ISO/TR 20218 series into the standard itself. Typical information the integrator and gripper supplier provide:

- The defined safe state for each loss event and any limits (maximum payload, minimum pressure, minimum hold time).
- The manual release procedure and any tools needed.
- Required inspection and replacement intervals for springs, seals, check valves, brake linings, vacuum cups, and mechanical locks, including replacement of wear-limited safety components at their calculated lifetime.
- Leak-test procedure and acceptance limits.
- Warnings about residual risks, such as constant clamping force or trapped-air energy.
- Reset and restart procedures after a loss event.
- Change-control requirements, since a new workpiece, speed, or gripper pad alters the retention margin.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Assuming a gripper "holds" because its jaws are closed, without checking the power-loss force | Dropped load when air or power fails |
| Using normal-operation grip force in the load calculation instead of the power-loss force | Hold fails when the spring or trapped pressure is weaker |
| Relying on trapped air in a closed-center valve as a long-term hold | Pressure decays through leakage, so the hold is time-limited |
| Leaving blow-off or open commands active in the safe state | Active release on fault |
| "Hold last state" on communication loss without checking the last state | Gripper holds an "open" command during a transfer |
| High constant spring force in a collaborative cell | Clamping force exceeds human contact limits |
| No manual release | Trapped person or jammed part cannot be freed |
| Automatic release or movement on power restoration | Unexpected motion during recovery |
| Using STO alone to hold a backdrivable electric gripper | Jaws open under load |
| Treating grip-state sensors and valves as non-safety when the safe state depends on them | Safety function lacks a documented reliability |
| Testing only with light, clean parts | Real parts that are heavy, oily, or porous exceed the margin |
| Not re-validating after a payload, speed, or workpiece change | Prior test results no longer hold |

### Conclusion

Gripper safe-state design starts from a risk-assessed decision on what the gripper should do when something is lost, then implements that decision with as much **passive** behavior as possible, because energy-independent holding is the most dependable response to power, air, and control failures. The design has to cover every loss event, the interaction with robot stops, collaborative force limits, fail-safe communication behavior, restart without unexpected motion, and a recovery path including manual release. Calculations such as friction grip force and decay hold time guide the design, but validated measurements on the real workpieces, together with documented maintenance intervals and information for use, are what demonstrate that the safe state actually holds in service.

### Related Topics

- ISO/TR 20218-1 end-effector safety guidance and ISO 14539 grasp-type gripper characteristics
- ISO 13849-1 and IEC 62061 reliability of grip-state sensing and valve functions
- ISO 4414 pneumatic system safety requirements
- ISO 14118 prevention of unexpected start-up
- IEC 61800-5-2 safe torque off and safe brake control for electric grippers
- Vacuum gripper design: cup selection, leakage, and reservoir sizing
- Power and force limiting contact force measurement for tooling
- Tool changer lock behavior on power and air loss
- Fail-safe output configuration in industrial fieldbus devices
- Manual release mechanisms and rescue procedures for robot cells