## Magnetic gripper safety on power loss


### Introduction and Scope

A magnetic gripper holds a ferromagnetic load through magnetic flux. What happens to that flux when electrical power disappears is the central safety question for any robot cell using magnetic end-effectors. Power loss can be a supply failure, a tripped breaker, an emergency stop, a broken cable, a failed driver, a controller crash, or a deliberate lockout during maintenance.

Different magnetic gripper technologies respond very differently:

- **Electromagnets** hold only while current flows. Loss of power drops the load (apart from small residual magnetism).
- **Permanent magnets** hold continuously and cannot release by themselves. Loss of power has no effect on holding.
- **Electropermanent magnets (EPMs)** and **mechanically switchable permanent magnets (SPMs)** hold their last commanded state. Loss of power freezes the state, whether that state is ON or OFF.
- **Hybrid devices** (permanent magnet with a cancelling coil, or electromagnet with a permanent magnet boost) fail toward one state depending on construction.

The safety objective is therefore not a single rule such as "always hold" or "always release". It is to ensure that, for every foreseeable power-loss event and every point in the work cycle, the resulting state of the load is acceptable for the people, equipment, and product around the cell.

**Key Points**

- Power-loss behavior is a design property of the gripper technology. It must be matched to the hazard analysis of the application.
- Dropping a load (electromagnets) and failing to release a load (permanent and switchable magnets) are both hazards. Neither is inherently the safe state.
- Loads carried over people, or heavy loads in motion, generally require a mechanical or redundant retention measure in addition to magnetic holding.
- Magnetic holding force is easy to overestimate. Air gap, thickness, material, surface condition, and shear loading reduce real capacity well below catalog values.
- The commanded state is not the actual state. State verification by sensors is required for any safety-relevant decision.
- Stored-energy backup (battery, capacitor, UPS) can keep an electromagnet energized for a controlled stopping time, but it must be sized, monitored, and tested.
- Risk assessment (for example per ISO 12100 and ISO 13849-1) determines the required performance level of the safety functions involved. Product standards and local regulations may impose additional requirements.

### Power-Loss Behavior by Technology

| Technology | Holding state with power | Behavior on power loss | Principal hazard | Typical mitigation |
| --- | --- | --- | --- | --- |
| Electromagnet (coil only) | Held (current flowing) | Releases as flux collapses, apart from residual pull | Load drop | Backup power, mechanical catch, restricted travel over people |
| Permanent magnet | Always held | Remains held | Cannot release, trapped load, uncontrolled pickup of steel | Mechanical stripper, de-energized release mechanism, controlled handling procedure |
| Electropermanent magnet (EPM) | Held (ON) or free (OFF) | Retains last state | Cannot electrically release an ON part, or cannot grip in OFF | Backup release pulse, manual release, state sensing |
| Mechanically switchable PM (manual, pneumatic, motor) | Held (ON) or free (OFF) | Depends on the actuator. A spring-return pneumatic type may move to a defined state when air is lost. A motor or latch type remains in place | State may change unexpectedly on air loss, or be stuck | Choose an actuator whose loss-of-supply state is the intended one, lock the end positions, add position sensing |
| Permanent magnet with cancelling coil | Free (coil energized) or held (coil off) | Fails to held (ON) | Cannot release | Backup power for release, manual override |
| Electromagnet with permanent-magnet boost | Held with a reduced force (boost) when unpowered | Partial holding remains | Unpredictable partial hold | Characterize the unpowered force explicitly |

Behavior in a specific product varies by design. The manufacturer's documentation determines the actual power-loss state, so confirm it before designing the safety concept.

### Hazard Analysis

#### Power-loss scenarios

| Scenario | Examples |
| --- | --- |
| Supply loss | Plant outage, breaker trip, power supply failure |
| Wiring failure | Cable break, connector pull-out, tool-changer disconnect |
| Controller or software failure | Watchdog reset, firmware crash, loss of fieldbus communication |
| Driver failure | Failed H-bridge, shorted coil, blown fuse |
| Emergency stop or protective stop | Stop category 0, 1, or 2 per IEC 60204-1 |
| Pneumatic supply loss | Air compressor failure, hose rupture (for pneumatically actuated devices) |
| Maintenance lockout | Lockout/tagout with a load still held |
| Brownout | Reduced voltage producing partial holding force (electromagnets) |

#### Cycle-phase analysis

The consequence of a power loss depends on the phase of the work cycle at which it occurs. A typical analysis walks through each phase:

| Phase | Electromagnet on power loss | EPM or SPM on power loss | Concern |
| --- | --- | --- | --- |
| Approach (no load) | No consequence | State frozen (ON or OFF) | An ON gripper may attract loose steel, an OFF gripper cannot pick |
| Pick and magnetize | Pick fails or is incomplete | May be partly magnetized if the pulse was interrupted | Uncertain state |
| Lift and transfer (loaded) | Load drops | Load retained | Drop hazard (electromagnet), or none |
| Place and release | Release occurs as intended | Cannot release (ON frozen) | Robot may retract and drag or tip the part |
| Retract (no load) | No consequence | Gripper may remain ON | Magnet near steel, pinch hazards |
| Idle or parked | No consequence | State frozen | Parked ON magnet near personnel and steel |
| Maintenance | No consequence | State frozen | Unexpected attraction or release during service |

#### Consequence severity

Rate each scenario by the consequence of the resulting state:

- **Falling load:** mass times height determines energy. Anything that could strike a person is a serious hazard.
- **Trapped load:** a held part that cannot be released may block a press, jam a conveyor, or tip over when the robot retracts.
- **Uncontrolled attraction:** an unpowered permanent or ON-state magnet attracts loose steel, tools, and parts, creating pinch and impact hazards.
- **Secondary damage:** dropped blanks entering a die area or a stack, or falling on sensitive equipment.

### Quantifying Holding Margin

Catalog holding force assumes ideal conditions: thick low-carbon steel, ground flat, zero air gap, and pure normal pull. Real capacity is lower. A first-pass derated capacity is

$$F_{avail} = F_{rated} \cdot k_{mat}\, k_{gap}\, k_{thk}\, k_{temp}$$

where each $k$ is a derating factor between 0 and 1 for material, air gap, thickness, and temperature. The required capacity for a load of mass $m$ under peak acceleration $a$ is

$$F_{req} = m (g + a) \quad \text{(normal loading, contact face horizontal)}$$



$$F_{req} = \frac{m (g + a)}{\mu} \quad \text{(contact face vertical, load carried by friction)}$$

where $\mu$ is the friction coefficient between the part and the gripper face. The safety factor is

$$SF = \frac{F_{avail}}{F_{req}}$$

Many lifting-magnet and below-the-hook standards and manufacturer guidelines call for a design factor in the range of 2 to 3 or higher for the derated force. The exact value is set by the applicable standard, the risk assessment, and the manufacturer, so use the governing document instead of a generic number [Inference].

**Example**

The following script computes the safety factor for several loading cases:

```python
G = 9.81

def f_available(f_rated, k_mat, k_gap, k_thk, k_temp):
    return f_rated * k_mat * k_gap * k_thk * k_temp

def f_required(mass, accel, orientation, mu):
    load = mass * (G + accel)
    if orientation == "horizontal":
        return load
    if orientation == "vertical":
        return load / mu
    raise ValueError("orientation must be horizontal or vertical")

def safety_factor(f_avail, f_req):
    return f_avail / f_req

f_rated = 1500.0   # N, catalog normal pull-off
k = dict(k_mat=0.85, k_gap=0.70, k_thk=0.90, k_temp=0.95)  # illustrative derating factors

f_av = f_available(f_rated, **k)
print(f"Derated available force: {f_av:.0f} N")

cases = [
    ("5 kg, horizontal face, a=3 m/s^2", 5.0, 3.0, "horizontal", 0.2),
    ("5 kg, vertical face, a=3 m/s^2",   5.0, 3.0, "vertical",   0.2),
    ("10 kg, horizontal face, a=5 m/s^2", 10.0, 5.0, "horizontal", 0.2),
    ("10 kg, vertical face, a=5 m/s^2",   10.0, 5.0, "vertical",   0.2),
]
for name, m, a, ori, mu in cases:
    fr = f_required(m, a, ori, mu)
    sf = safety_factor(f_av, fr)
    print(f"{name:38s} F_req = {fr:7.1f} N   SF = {sf:5.2f}")
```

**Output**

```text
Derated available force: 679 N
5 kg, horizontal face, a=3 m/s^2       F_req =    64.1 N   SF = 10.60
5 kg, vertical face, a=3 m/s^2         F_req =   320.5 N   SF =  2.12
10 kg, horizontal face, a=5 m/s^2      F_req =   148.1 N   SF =  4.59
10 kg, vertical face, a=5 m/s^2        F_req =   740.5 N   SF =  0.92
```

The final case has an SF below 1, so it would drop the load. The same gripper that is comfortable on a horizontal face is unacceptable on a vertical face because shear capacity is limited by friction. An unpowered or powered-loss analysis assumes the holding force was adequate to begin with, so margin verification comes first.

### Fail-Safe Strategy Selection

Define the **safe state** for each phase of the cycle. The decision usually follows the consequence of a power loss during the loaded transfer phase.

```mermaid
flowchart TD
    A["Load carried over people or critical equipment?"] -->|Yes| B["Retention required on power loss"]
    A -->|No| C["Release acceptable on power loss?"]
    B --> D["Use EPM, SPM or permanent magnet with state retention"]
    B --> E["Add mechanical backup (catch, safety jaws, tether)"]
    C -->|Yes| F["Electromagnet acceptable, add dropped-load containment"]
    C -->|No| D
    D --> G["Need electrical release at place?"]
    G -->|Yes| H["Provide backup release energy or manual release"]
    G -->|No| I["Mechanical stripper or controlled release"]
    F --> J["Consider backup power to ride through short outages"]
    E --> K["Verify state with independent sensors"]
    H --> K
    I --> K
    J --> K
```

#### Strategy options

| Strategy | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Retain on power loss (EPM, SPM, permanent magnet) | The device keeps its state | No continuous power, no drop on outage | Cannot release when needed without backup, residual pull at place |
| Release on power loss (electromagnet) | Flux collapses | Defined release state, no trapped load | Drops loads, unacceptable over people |
| Ride-through (electromagnet plus backup power) | Battery or capacitor maintains current | Controlled stop and set-down | Capacity is finite, adds maintenance |
| Redundant holding (magnetic plus mechanical) | Two independent retention measures | Highest retention integrity | Cost, weight, complexity |
| Containment | Guarding, catch nets, exclusion zones, drop shields | Limits the consequence of a drop | Does not prevent the drop |
| Tethering | Load secured by cable or chain | Prevents free fall | Swing hazard, snag risk |

A magnetic gripper that is the only retention measure on a load carried over personnel is generally not acceptable. Where lifting attachment standards apply (for example EN 13155 for non-fixed load lifting attachments, ASME B30.20 for below-the-hook lifting devices, and ASME B30.20 or similar for lifting magnets), they typically contain specific requirements for power-loss protection, battery backup, warning indication, and marking. Applicability depends on use and jurisdiction, so check the current edition of the relevant standard.

### Electromagnet Power-Loss Protection

#### Backup power

A backup supply keeps the coil energized for a minimum time after mains failure, so the robot can set the load down. The required hold-up energy is the coil power multiplied by the required time, with margin:

$$E_{backup} = \frac{P_{coil} \cdot t_{hold}}{\eta_{conv}} \cdot \frac{1}{(1 - d)}$$

where $P_{coil}$ is the coil power at holding current, $t_{hold}$ is the required hold-up time, $\eta_{conv}$ is the converter efficiency, and $d$ is the depth-of-discharge or end-of-life derating of the energy store.

The hold-up time must cover the whole stopping and set-down trajectory, not just the stop. For a robot stopping a payload, the stopping time depends on the stop category, payload, speed, and path. Measure it for the actual cell.

**Example**

```python
def backup_energy_wh(p_coil_w, t_hold_s, eta=0.90, derate=0.30):
    """Backup energy needed in watt-hours. derate = capacity lost to aging and depth-of-discharge limits."""
    joules = p_coil_w * t_hold_s / eta / (1.0 - derate)
    return joules, joules / 3600.0

for p, t in ((250.0, 10.0), (250.0, 30.0), (800.0, 30.0)):
    j, wh = backup_energy_wh(p, t)
    print(f"P = {p:5.0f} W, t = {t:4.0f} s -> {j/1000:6.2f} kJ  ({wh:5.2f} Wh)")
```

**Output**

```text
P =   250 W, t =   10 s ->   3.97 kJ  ( 1.10 Wh)
P =   250 W, t =   30 s ->  11.90 kJ  (  3.31 Wh)
P =   800 W, t =   30 s ->  38.10 kJ  ( 10.58 Wh)
```

The energy numbers are small for short stops, which is why capacitor or small battery backup can be practical. Peak power capability, converter response time, and aging usually matter more than raw capacity. A switching converter must transfer to the backup source without a dropout, so a blanking interval produces a momentary loss of holding.

#### Backup design considerations

- **Changeover time:** the transfer from mains to backup should be seamless (diode-OR, double-conversion UPS topology) so there is no dropout.
- **Monitoring:** continuously monitor backup health (state of charge, internal resistance, temperature) and inhibit lifting if the backup is not ready.
- **Alarms:** provide an audible and visual warning when running on backup, with a remaining-time indication.
- **Lower-power hold:** some designs reduce the holding current after the initial pickup to extend backup time, but the reduced force must still meet the safety factor with the actual load.
- **Test:** periodic functional tests of the backup under load, and replacement at defined intervals.
- **Cable path:** a backup supply is no help if the cable to the gripper is cut or the tool changer disconnects, so connector retention, strain relief, and wiring supervision matter as much as the source.

#### Brownout and partial voltage

Holding force scales with the square of flux density, which scales roughly with coil current in the unsaturated region. A voltage sag therefore reduces force faster than it reduces voltage. Under-voltage detection must trip a controlled response before force falls below the load requirement.

Approximate relationship for an unsaturated core:

$$F \propto I^2 \propto V^2$$

**Example**

If the supply sags to 85% of nominal and the core is unsaturated, the force falls to roughly $0.85^2 \approx 0.72$ of nominal, or 72%. In the saturating region, the force falls more slowly with current, and the real curve varies by device. A measured force-versus-current curve for the actual gripper should drive the under-voltage threshold.

### EPM and Switchable Magnet Power-Loss Considerations

#### State retention and its two sides

An EPM retains its last state because the magnetization of its low-coercivity element is non-volatile. This protects a held load through an outage. It also means:

- If power is lost while the gripper is ON, a held part cannot be released electrically until power returns or a backup source supplies a release pulse.
- If power is lost partway through a switching pulse, the Alnico element may be partly magnetized, leaving the gripper in an intermediate state with unpredictable holding force.
- If power is lost while the gripper is OFF, the robot cannot pick until power is restored.

#### Interrupted pulses

A magnetizing or demagnetizing pulse is brief (milliseconds to tens of milliseconds). A power loss during that window can leave the device in an undefined state. Countermeasures:

- Store enough pulse energy in a local capacitor bank so that the pulse completes even if the supply drops after the pulse starts.
- Verify the state after any power-up or brownout recovery, and re-issue the intended pulse if the state is wrong.
- Treat the state as **UNKNOWN** at power-up until a sensor confirms it.

```mermaid
stateDiagram-v2
    [*] --> Unknown: power applied
    Unknown --> VerifyState: read flux sensor and part sensor
    VerifyState --> HeldLoaded: ON confirmed and part present
    VerifyState --> HeldEmpty: ON confirmed and no part
    VerifyState --> OffConfirmed: OFF confirmed
    VerifyState --> Ambiguous: flux between thresholds
    Ambiguous --> Fault: retry limit reached
    Ambiguous --> VerifyState: corrective pulse
    HeldLoaded --> Hold: maintain position, request operator or safe place
    HeldEmpty --> OffConfirmed: command OFF and verify
    OffConfirmed --> Ready
    Hold --> Ready: load placed and released
    Fault --> [*]: operator intervention
```

The key behavior is that a restart with a held part must not command an immediate OFF pulse unless the part is in a safe position to be released, since release at an arbitrary position drops the load.

#### Release backup

For EPM systems that must be able to release after a power failure, options include:

- **Local energy reserve:** a capacitor bank sized for several release pulses, held charged by a trickle charger and monitored by the controller. A capacitor reserve decays over time through leakage and bleed resistors, so it supports short outages and not long ones.
- **Battery-backed pulse driver:** a small battery that powers only the release function.
- **Manual or mechanical release:** a lever, key, or tool that mechanically changes the magnetic circuit or strips the part (an option on some SPM and permanent magnet designs).
- **External release station:** a dedicated powered unit that releases the gripper after a recovery.

#### Mechanically switchable magnets and air loss

For pneumatically actuated SPMs, the position after air loss depends on the cylinder type:

| Actuator type | Behavior on air or power loss | Notes |
| --- | --- | --- |
| Single-acting, spring return to OFF | Returns to OFF (releases the load) | Load drop hazard, similar to an electromagnet |
| Single-acting, spring return to ON | Returns to ON (holds) | Cannot release without air |
| Double-acting with a valve that holds position (closed-center or pilot-check) | Stays in the last position | Position can still drift if the valve leaks [Inference] |
| Motor with self-locking gear or detent | Stays in position | Torque ripple and back-drive risk depend on design |
| Manual lever with a detent | Stays in position | Lever can be moved unintentionally if unprotected |

Select the actuator so that the unpowered state is the one the hazard analysis demands, and use positive end-position locking so vibration or magnetic torque cannot back-drive the mechanism.

### Permanent Magnet Grippers

A permanent magnet gripper holds all the time. Power loss changes nothing, which is why the hazard shifts to release and handling:

- **Release methods:** mechanical strippers, ejector plates, lever-operated shunts, or controlled pull-off against a reaction surface.
- **Unintended pickup:** the gripper attracts any ferrous object that comes near. Keep it away from loose steel, tools, and swarf.
- **Handling and storage:** use keepers (shorting plates), non-magnetic storage, and warning labels. Do not store or leave the gripper on steel surfaces without a defined process.
- **Personnel:** strong permanent magnets create pinch and crush zones. Provide training and procedures for installation, service, and tool changing.

### Robot Controller Integration

#### Link to the stop categories

IEC 60204-1 defines stop categories, and ISO 10218 and ISO 13850 govern robot and emergency stop behavior:

| Stop category | Action | Gripper implication |
| --- | --- | --- |
| Category 0 | Immediate removal of power to the actuators | The robot stops uncontrolled. An electromagnet would drop its load if its supply is also removed by the same circuit |
| Category 1 | Controlled stop, then removal of power | Time exists for a set-down or for a backup supply to engage |
| Category 2 | Controlled stop, power remains | Gripper power is normally maintained |

The gripper supply should be wired so that an emergency stop of the robot does not necessarily remove the gripper hold on a load unless the risk assessment calls for that. Typical practice is to keep the gripper holding circuit on a separate, supervised supply (with backup) that is not cut by a robot stop category 0 or 1 event, while still allowing a safe de-energize action for maintenance. The robot stop and the gripper supply interact, so the safety concept must define both.

#### Signals and interlocks

| Signal | Direction (from PLC or robot) | Meaning |
| --- | --- | --- |
| GRIP_CMD | Output | Request ON (grip) |
| RELEASE_CMD | Output | Request OFF (release) |
| STATE_HELD | Input | Flux sensor confirms holding state |
| STATE_FREE | Input | Flux sensor confirms free state |
| PART_PRESENT | Input | Independent presence sensor |
| BACKUP_READY | Input | Backup energy is charged and healthy |
| ON_BACKUP | Input | Running on backup supply |
| UV_WARN | Input | Under-voltage warning |
| FAULT | Input | Driver, sensor, or consistency fault |
| SAFE_TO_RELEASE | Output (safety logic) | Position and speed are within the release envelope |

Interlock rules commonly applied:

- Do not allow a lifting motion unless STATE_HELD and PART_PRESENT agree, and BACKUP_READY is true where backup is part of the concept.
- Do not allow RELEASE_CMD unless the part is in a defined safe release position and the robot is at or near zero speed.
- On loss of the gripper's own supply, command the robot to a controlled stop (stop category 1 or 2 as the risk assessment demands), not a category 0 stop, where the load is carried.
- On loss of communication or controller watchdog, drive outputs to the defined safe state in hardware, not in software that has crashed.

**Example**

An illustrative supervision routine in Python. Thresholds and names are placeholders and must be tuned and validated for a real cell:

```python
import time

class GripperSupervisor:
    def __init__(self, io, robot, hold_timeout_s=30.0):
        self.io, self.robot = io, robot
        self.hold_timeout_s = hold_timeout_s

    def consistent_held(self):
        return self.io.read("STATE_HELD") and self.io.read("PART_PRESENT")

    def ready_to_lift(self):
        return self.consistent_held() and self.io.read("BACKUP_READY") and not self.io.read("FAULT")

    def monitor_transfer(self, place_pose, tolerance_m=0.002):
        """Run during a loaded transfer. Reacts to supply or state problems."""
        t_backup = None
        while not self.robot.at_pose(place_pose, tolerance_m):
            if self.io.read("FAULT") or not self.consistent_held():
                return self.emergency_response("state inconsistency")
            if self.io.read("ON_BACKUP"):
                if t_backup is None:
                    t_backup = time.monotonic()
                    self.robot.reduce_speed(0.25)           # slow down
                    self.robot.request_nearest_safe_place()  # shortest safe set-down
                elif time.monotonic() - t_backup > self.hold_timeout_s:
                    return self.emergency_response("backup time exceeded")
            if self.io.read("UV_WARN"):
                self.robot.request_nearest_safe_place()
            time.sleep(0.005)
        return "ARRIVED"

    def emergency_response(self, reason):
        self.robot.controlled_stop()          # stop category 1 or 2, never an uncontrolled stop
        self.io.write("ALARM_BEACON", True)
        return f"HOLD_AND_ALARM: {reason}"
```

Notes:

- The loop is a supervisory aid. Safety-rated functions (stopping, supply monitoring) must be implemented in safety-rated hardware or a safety PLC, not in general-purpose code alone.
- Speed reduction and "nearest safe place" behavior need a validated set-down plan, such as pre-taught safe positions along the path.

### Verification of the Held State

Never rely on the commanded state alone. A held load requires independent evidence that the load is actually held:

| Sensor | What it confirms | Limitation |
| --- | --- | --- |
| Hall sensor at the pole face | The device is in the ON flux state | Does not prove the part is attached or gripped adequately |
| Part-presence sensor (proximity, contact switch) | The part is at the gripper | Does not prove adequate holding force |
| Load cell or payload estimate | The expected mass is on the gripper | Dynamic readings; sensitive to stray fields near the magnet |
| Motor current or robot payload estimation | The expected load is moving with the robot | Indirect, approximate |
| Vision or laser profile | Position and skew of the part | Cannot measure force |
| Peel or tilt detection | The part is slipping or shifting | Must be tuned to avoid false alarms |

Combining a flux sensor with an independent presence or mass check gives better coverage than any single sensor. For safety-relevant detection, the required performance level and architecture (redundancy, diagnostics) come from the risk assessment, for example per ISO 13849-1. Sensors placed near a gripper experience strong magnetic fields. Verify that a Hall sensor, force/torque sensor, or inductive sensor still behaves correctly in those conditions.

### Mechanical Redundancy and Containment

When a drop would be hazardous, add measures that do not depend on the magnetic hold:

- **Mechanical catch or safety jaws:** passive hooks, fingers, or edge clamps that engage the part if magnetic force fails.
- **Positive-lock mechanisms:** a spring-applied, power-released brake or lock on the retention element (fails to the safe, locked state).
- **Tethers:** a cable or chain from the load to the gripper or robot frame, with a rated capacity and shock-load allowance.
- **Drop trays and catch nets:** below the path to contain a falling part.
- **Exclusion zones:** guarding or light curtains preventing personnel from standing under the path of a magnetically held load.
- **Reduced-speed and low-height paths:** limit the energy if a drop does occur. The impact energy is $E = m g h$, so halving the carry height halves the energy.
- **Orientation:** carry the load with the contact face horizontal wherever possible, since shear capacity is much lower than normal capacity.
- **Load limiting:** reject loads whose mass, thickness, or geometry fall outside the validated envelope (checked by sensing before the lift).

### Residual Magnetism and Unintended Holding on Power Loss

Even a de-energized electromagnet can hold a part through core remanence. A part that was meant to drop may remain, or hang up, then fall later when disturbed. The reverse is also true: a part released by a degaussing cycle may be less predictable after a power failure interrupted that cycle. Practical consequences:

- Do not assume that a de-energized electromagnet is safe to approach, because it may still hold steel with a force that depends on its remanence and the closed or open magnetic circuit.
- A power loss in the middle of a release cycle can leave the core with a residual pull and the part in an uncertain state.
- Release verification (flux sensor and presence sensor) should confirm that the part is actually free before a retract motion.
- Handling procedures for the gripper at standstill (de-energized and locked out) should include a check of residual pull.

### Lockout/Tagout and Maintenance

| Gripper type | De-energized condition | Hazard during service | Procedure points |
| --- | --- | --- | --- |
| Electromagnet | Zero field (apart from remanence) | Released load, residual pull | Remove the load first, verify zero state |
| Permanent magnet | Magnetized | Attraction, pinch | Use a keeper or shunt, non-magnetic tools, training |
| EPM | State frozen (may be ON) | Attraction, unexpected state | Switch to OFF before power isolation, verify with a gaussmeter, treat as magnetized until proven otherwise |
| Switchable PM | Last position held | Attraction, released lock | Move to OFF and lock the mechanism, verify |
| Backup energy store | Can retain stored energy | Electric shock, unexpected pulse | Discharge or isolate the backup, verify voltage |

A permanent-magnet or ON-state EPM device is a stored-energy hazard even after the electrical supply is locked out. Procedures must treat magnetic energy as an energy source in addition to electrical, pneumatic, and gravitational energy. Magnet warning signs, exclusion of implant wearers (a commonly cited exposure level is 0.5 mT, or 5 G, for pacemakers and similar implants), and controlled storage are part of a complete lockout procedure.

### Standards and Regulatory Context

| Standard or document | Relevance |
| --- | --- |
| ISO 12100 | General risk assessment and risk reduction for machinery |
| ISO 10218-1 and -2 | Industrial robots and robot systems safety |
| ISO/TS 15066 | Collaborative robot operation (additional considerations when people share the workspace) |
| ISO 13849-1 | Safety-related parts of control systems, performance level determination |
| IEC 62061 | Functional safety of safety-related control systems (alternative to ISO 13849-1) |
| IEC 60204-1 | Electrical equipment of machines, including stop categories and power-loss behavior |
| ISO 13850 | Emergency stop function |
| ISO 14118 | Prevention of unexpected start-up |
| EN 13155 | Non-fixed load lifting attachments, including magnet requirements in the European context |
| ASME B30.20 | Below-the-hook lifting devices, including lifting magnets (US) |
| ASME B30.9 | Slings, if tethers or slings are part of the retention design |

Which documents apply depends on how the gripper is used (robot end-effector, lifting attachment, workholding), the jurisdiction, and the edition in force. The gripper manufacturer's declaration and manual remain primary references.

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Checks and remedies |
| --- | --- | --- |
| Load drops at power outage | Electromagnet without backup, backup failed or exhausted, cable disconnected | Add or test backup, check connector retention, add mechanical retention |
| Load drops before power loss | Insufficient safety factor, air gap, shear loading, thin or low-permeability material | Re-derate holding force, orient the face horizontally, add mechanical backup |
| Backup source fails when needed | Aged battery, capacitor leakage, missing monitoring | Add health monitoring, test under load, replace on schedule |
| Part cannot be released after outage | EPM or SPM frozen ON, no release energy | Restore power and release at a safe place, add reserve energy or a manual release |
| Gripper in unknown state after restart | Pulse interrupted by brownout, no state verification at start-up | Verify state with sensors, never assume the last commanded state |
| Part released at the wrong location on restart | Automatic OFF command at power-up | Block releases until the position is verified, run a defined recovery routine |
| Unexpected state change on air loss | Pneumatically actuated SPM with a spring return | Match actuator failure state to the hazard analysis, add mechanical locking |
| Robot e-stop drops a held load | Gripper supply cut by the same circuit as the robot stop | Separate the gripper holding supply, use a controlled stop category where the load is carried |
| Held-state sensor reads OK but the part slips | Sensor confirms flux, not force | Add a presence, mass, or slip check, and correlate sensors |
| Brownout loosens the load | Force falls as roughly the square of voltage in the unsaturated region | Set an under-voltage threshold from a measured force curve, add a hold-up reserve |
| Residual pull traps the part after release | Core remanence or imperfect OFF flux short-circuit | Use a decaying-field release cycle, peel slowly, strip mechanically |

### Testing and Validation

- **Power-cut test, loaded:** remove power at several points in the cycle with a representative load and record the gripper state, load position, and time to stable condition. Use a restraint or catch for safety during the test itself.
- **Backup endurance test:** run on backup with a worst-case load until the specified hold-up time is reached, then confirm the load stays held for the required duration plus margin.
- **Brownout test:** ramp the supply down at representative rates and record the voltage at which holding force drops below the requirement.
- **Interrupted-pulse test (EPM):** cut power at several times during a switching pulse, then read the resulting state and force. Define the recovery routine from the findings.
- **Pneumatic loss test (SPM):** remove air at multiple cycle positions and confirm the final actuator position.
- **Holding force verification:** pull-off and shear tests on representative parts (material, thickness, finish, oil, temperature), repeated across the cycle count to detect drift.
- **Connector and cable test:** pull and vibration tests on the tool changer and cable assembly to confirm that the power path cannot open under normal handling.
- **Recovery test:** start up with a held part, an empty gripper, and a half-switched state, and confirm that the recovery behavior matches the design.
- **Diagnostic coverage:** inject faults (sensor open, stuck, noisy) and confirm that the supervisory logic enters a safe state.
- **Documentation:** record the safety function, the performance level achieved, the verified hold-up time, and the validation results as part of the technical file.

### Applications

- **Sheet metal and press-line handling:** robots moving steel blanks over press and conveyor areas, where drop containment and personnel exclusion zones are required.
- **Heavy plate and structural handling:** electromagnetic lifting and EPM-based gripping of plate and profile, typically subject to lifting-attachment standards.
- **Machine tending with magnetic workholding:** EPM and SPM chucks that retain parts through power loss, with release procedures for maintenance.
- **Mobile and climbing robots on steel structures:** switchable magnets for adhesion, where power loss or air loss must not detach the robot, and mechanical safety tethers are common.
- **Tool changers and modular tooling:** magnetic couplers with state retention, where a failed release should not leave a tool attached unsafely.
- **Warehouse and logistics with ferrous parts:** pick-and-place of steel components where dropped parts create stability or hazard issues.

### Limitations Summary

- No magnetic gripper has a universally safe power-loss behavior. Retention and release each carry their own hazards.
- Catalog holding force overstates real capacity. Air gap, thickness, material, surface finish, temperature, and shear loading all reduce it.
- A commanded state is not proof of an actual state. Sensors confirm flux or presence, not necessarily adequate holding force.
- Backup energy is finite, ages over time, and can be defeated by a cut cable or disconnected tool changer.
- EPM and SPM devices can end up in intermediate or unknown states after an interrupted pulse or actuator loss.
- Residual magnetism blurs the boundary between held and released for electromagnets and EPM OFF states.
- Standards, required safety factors, and permitted practices depend on the application, region, and edition, and must be confirmed for each installation.

**Conclusion**

Safe behavior on power loss comes from choosing the gripper technology and architecture to fit the hazard analysis, then proving the behavior by test. Electromagnets release on power loss and therefore need backup power, mechanical retention, and containment wherever a drop is hazardous. Permanent magnets, EPMs, and switchable magnets retain their state, which protects a carried load but creates release, maintenance, and unknown-state problems that need reserve energy, manual release provisions, and state verification at restart. In every case, the design should derate the holding force realistically, verify the held state with independent sensors, separate the gripper holding supply from emergency-stop paths where appropriate, treat magnetic energy as a lockout hazard, and validate the full set of power-loss scenarios on representative loads. Specific safety factors, performance levels, and hold-up times are determined by the risk assessment and the governing standards, and behavior varies by product and installation.

**Related Topics**

- Electropermanent and switchable magnets (state switching and Alnico pulse design)
- Residual magnetism and demagnetization
- Electromagnetic gripper design and coil thermal limits
- Functional safety for end-effectors (ISO 13849-1, ISO 10218, IEC 62061)
- Hall-sensor-based gripper state sensing and diagnostics
- Uninterruptible power and capacitor hold-up design for tooling
- Emergency stop and protective stop integration with end-effectors
- Dropped-load containment and guarding design
- Magnetic tool changers and couplers
- Lockout/tagout procedures for stored magnetic and pneumatic energy