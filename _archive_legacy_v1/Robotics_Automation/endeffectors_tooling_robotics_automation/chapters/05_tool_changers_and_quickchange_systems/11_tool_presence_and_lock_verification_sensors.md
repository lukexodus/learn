## Tool Presence and Lock Verification Sensors


### Overview

A robotic **tool changer** (quick-change system) couples a **master plate** on the robot flange to a **tool plate** on the end-effector. The coupling is held by a locking mechanism (ball-lock, cam, wedge, or piston-driven). The controller cannot see the mechanical state directly, so it depends on **sensors** to answer four questions before it enables motion, utilities, or an unlock command:

- **Is a tool present?** A tool plate is seated against the master plate, or a tool occupies a stand slot.
- **Is the coupling locked?** The locking element is fully engaged.
- **Is the coupling unlocked?** The locking element is fully retracted.
- **Is it the correct tool?** The identity matches the program.

These functions are related but distinct:

- **Tool presence (plate-seated) sensing** confirms the plates are in face-to-face contact, which is a precondition for locking.
- **Lock verification** confirms the state of the locking mechanism itself (locked, unlocked, or in between).
- **Tool identification** confirms which tool is mounted; it is covered here only as it relates to verification logic.

A tool can be present but not locked (plates touching, lock not yet commanded), or falsely appear locked if a sensor is misadjusted. Sensor placement, technology, and signal conventions differ by manufacturer and model, so the values and behaviors here are representative. Confirm details against the changer data sheet and the project risk assessment.

**Key Points**

- Presence and lock state are separate signals; both are required before motion or utilities are enabled.
- Using two independent sensors (locked and unlocked) makes single-sensor faults detectable.
- Sensors must be positioned so they reflect the true mechanical state, not a proxy such as commanded valve state.
- Safety-relevant verification belongs in a safety-rated architecture with discrepancy monitoring.

### What Must Be Sensed

| Condition | Where sensed | Purpose |
| --- | --- | --- |
| Tool plate seated on master plate | Master plate face or locating region | Permits lock command; confirms no gap or debris preventing seating |
| Locked | Locking piston, cam, or ball carrier | Permits motion, utilities, and process |
| Unlocked | Locking piston, cam, or ball carrier | Permits retraction of the master plate |
| Lock pressure adequate | Pneumatic lock line | Confirms preload for pneumatic designs |
| Tool in stand slot | Stand | Prevents dropping into an occupied slot or picking from an empty one |
| Tool seated in stand | Stand hard stop | Permits unlock |
| Tool identity | Tool plate to master plate | Confirms correct payload and process data |
| Utility module mated | Utility module or plate | Confirms connectors engaged before enabling utilities |

### Sensor Technologies

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Inductive proximity | Detects metal target by eddy-current damping of an oscillator | Robust, no wear, tolerant of dirt, oil, and coolant | Sensing range is short; affected by target material; can be influenced by weld field |
| Magnetic / reed / Hall effect | Detects a magnet on the piston or carrier | Small; can sense through non-ferrous walls; common on pneumatic cylinders | Sensitive to stray magnetic fields and nearby steel; reed switches have limited life at high switching current |
| Magnetoresistive (GMR/TMR) | Resistance changes with magnetic field | High sensitivity; can give analog position | Same stray-field considerations |
| Mechanical limit switch or plunger | Physical contact actuates a contact | Simple and visible | Wear, contamination, and contact bounce; can be defeated by debris |
| Optical / photoelectric | Light beam interruption or reflection | Long range, non-contact | Contamination of lens by spatter, oil, and dust; ambient light interference |
| Pneumatic back-pressure (air gap) | Pressure rises when a nozzle is blocked by the seated face | Immune to electrical noise; verifies actual face contact | Requires clean, dry air; slower response; needs pressure switch |
| Pressure switch / transducer | Measures lock-line pressure | Detects loss of preload | Verifies pressure, not mechanical position |
| Linear position (LVDT, magnetostrictive, analog Hall) | Continuous piston position | Detects intermediate positions and wear trends | Cost and complexity |
| RFID / resistor-coded / bus ID | Reads a tag or code | Confirms tool identity | Identity only, not lock state |
| Inductive or capacitive on utility module | Detects module engagement | Confirms connector mating | Placement-dependent |

**Sourcing vs. sinking and output types**: industrial proximity sensors are commonly 24 V DC with PNP (sourcing) or NPN (sinking) outputs, normally-open (NO) or normally-closed (NC). Match sensor type to the input card, since a mismatch produces inverted or absent signals.

### Sensor Placement and Sensing Geometry

**Lock-state sensing**

- Sensors typically monitor the **locking piston or carrier** at its two end positions: locked and unlocked.
- A target (magnet or steel flag) on the piston moves past each sensor; the sensors are fixed to the changer body.
- Placement must sense the **mechanical end-of-stroke that corresponds to true engagement**, not merely a piston position that could occur with balls not fully seated. [Inference] Manufacturers generally position sensors so the "locked" signal corresponds to the fully engaged position; confirm this in the data sheet.

**Tool-present (plate-seated) sensing**

- Sensors near the mating face detect the tool plate or a target on it.
- Sensing gap tolerance matters: the sensor must switch reliably when the plate is fully seated and remain off when a gap exists.
- Air-gap sensing places a small air jet in the master plate face; a seated plate blocks it and raises back-pressure, which a pressure switch reads.

**Stand sensing**

- **Slot-occupied** and **tool-seated** sensors are mounted on the stand. Seated sensing uses a hard-stop-referenced switch so that a tool resting on the stop, rather than merely nearby, activates it.

**Sensing range and switching distance**

For inductive sensors, the rated sensing distance $S_n$ is specified for a standard steel target. Reliable operation uses an operating distance within a fraction of $S_n$ to allow for temperature drift, tolerance, and target material:

$$S_a \le 0.81\,S_n$$

where $S_a$ is the assured operating distance, a convention used in many inductive sensor standards (IEC 60947-5-2). Different target metals (aluminum, brass, stainless steel) reduce the effective range by a reduction factor, so verify the target material.

### Two-Sensor Lock Verification

Using separate locked and unlocked sensors makes the state unambiguous and makes faults detectable.

| `LOCKED` | `UNLOCKED` | Interpretation | Response |
| --- | --- | --- | --- |
| 1 | 0 | Locked | Normal; motion and utilities may be enabled |
| 0 | 1 | Unlocked | Normal; master may retract |
| 0 | 0 | In transit or fault | Wait within timeout, then fault |
| 1 | 1 | Sensor or mechanical fault | Immediate fault; inhibit unlock and motion |

Advantages over a single sensor:

- A single stuck-on or stuck-off sensor produces an invalid combination or a timeout rather than a false "locked."
- The controller can tell "moving" from "fault" by timing.
- Wear trends appear as changes in transit time.

**Discrepancy time**: the controller allows a short window after a lock or unlock command for the state to settle, then declares a fault. Set the window from the changer stroke time on the data sheet, with margin. Representative values are a fraction of a second to a couple of seconds, depending on model. [Inference]

### Tool Presence and Lock: Combined Logic

A robust permit to enable motion combines several signals:

$$M_{permit} = P_{seated} \wedge L_{locked} \wedge \neg L_{unlocked} \wedge P_{ok} \wedge I_{match} \wedge \neg F_{fault}$$

where $P_{seated}$ is plate-seated presence, $L_{locked}$ and $L_{unlocked}$ are the two lock sensors, $P_{ok}$ is adequate lock pressure (for pneumatic units), $I_{match}$ is the tool identity match, and $F_{fault}$ is any active fault.

A permit to lock requires seating first:

$$C_{lock} = P_{seated} \wedge R_{still} \wedge \neg F_{fault}$$

with $R_{still}$ indicating the robot is stationary. Commanding lock without seating can drive the mechanism onto an incompletely mated tool plate.

```mermaid
flowchart TD
    A[Master plate approaches tool plate] --> B{Plate seated sensor active?}
    B -- No --> C[Continue approach within limit / fault on timeout]
    B -- Yes --> D[Command lock]
    D --> E{LOCKED=1 and UNLOCKED=0 within timeout?}
    E -- No --> F[Lock fault: hold, inhibit motion]
    E -- Yes --> G{Lock pressure OK?}
    G -- No --> F
    G -- Yes --> H{Tool ID matches program?}
    H -- No --> I[ID fault: block process]
    H -- Yes --> J[Enable motion and utilities]
    J --> K[Continuous monitoring during operation]
    K --> L{Any signal lost or discrepant?}
    L -- Yes --> M[Controlled stop, utilities off, unlock inhibited]
    L -- No --> K
```

### Continuous Monitoring During Operation

Verification is not a one-time check at coupling. While a tool is mounted:

- **Monitor `LOCKED`, `UNLOCKED`, and presence continuously.** Loss of `LOCKED` or appearance of `UNLOCKED` triggers a controlled stop.
- **Monitor lock pressure** (for pneumatic units) with a warning threshold above a stop threshold, using hysteresis to avoid nuisance trips:

$$p_{warn} > p_{stop} \ge p_{min}$$

where $p_{min}$ is the minimum rated operating pressure from the data sheet.

- **Debounce** signals briefly to reject vibration-induced chatter, but keep the filter time short enough that a genuine loss is detected promptly. Excessive filtering delays fault reaction, which matters when a heavy tool is moving.
- **Signal validity checks**: confirm each sensor changes state during normal sequences at least once (for example, `UNLOCKED` must go active after an unlock). A sensor that never changes is suspect. [Inference] This is a common diagnostic practice, not a universal requirement.

### Safety-Rated Verification

Where a dropped tool is a credible hazard, lock and presence verification supports a safety function and should follow the risk assessment.

- **Dual-channel inputs**: two independent sensors or two channels per sensor connected to a safety controller, with cross-monitoring.
- **Discrepancy monitoring**: the safety controller checks that both channels agree within a time window.
- **Test pulses and diagnostics**: safety input modules can detect short circuits and stuck contacts.
- **Safety-rated sensors**: some changers offer sensors with certified diagnostic coverage. Whether standard sensors are acceptable depends on the required performance level.
- **Fail-safe state**: loss of a signal (broken wire, lost power) should read as "not locked," so the system defaults to stopping, not to assuming safe.

For the wiring convention, using **normally-closed logic for safety-relevant signals**, where a healthy, active state closes the circuit, means a broken wire or lost supply appears as a fault. Confirm with the safety design.

Relevant frameworks include **ISO 13849-1** and **IEC 62061** (safety-related control functions), **ISO 10218-1/-2** (industrial robots and robot systems), and **ISO 12100** (risk assessment). Applicability depends on the machine and region.

### Tool Identification as Part of Verification

Presence and lock do not prove the correct tool is mounted. Identification closes that gap.

| Method | How it works | Notes |
| --- | --- | --- |
| Binary-coded pins | A few discrete inputs read a pin pattern through the utility module | Simple; limited number of tools; contact reliability matters |
| Resistor code | A coded resistor value is measured across two pins | Analog measurement; tolerance and drift limit code count |
| RFID | Tag on the tool plate read by antenna on the master | Many codes; needs reader placement clear of metal detuning |
| Bus-based ID (IO-Link, memory chip) | Digital identity and parameters read over a bus | Can carry calibration data and cycle counts |
| Mechanical keying | Physical features prevent wrong-tool mating | Prevents mismatch at the hardware level; no software identity |

Read the ID only after the coupling is locked, and require a match before enabling utilities or process. On mismatch, block the process and hold a fault.

### Interfacing with Controllers

**Input wiring and signal conditioning**

- Use **24 V DC** inputs with the correct sourcing/sinking convention.
- Route sensor cables away from power and servo cables, and use shielding where needed, especially near welding or high-current equipment.
- Pass signals through the changer's **signal module**, and confirm the contact plating and current rating are suitable for low-level signals. Gold-plated contacts are favored for low-level signals.
- Consider **sensor supply monitoring**: if the sensor supply fails, all sensors read off simultaneously, which the logic should treat as a fault, not as "unlocked."

**Fieldbus and IO-Link**

- **IO-Link** sensors and hubs can reduce the number of signal pins passed through the changer and add diagnostics such as signal strength, temperature, and switching counts.
- Bus-based signals introduce communication latency and a dependence on bus health. For safety functions, use bus profiles with safety certification (for example, a safety protocol over the fieldbus), or hardwired safety inputs.

**Software structure**

- Create a **single lock-state function** that derives an enumerated state (`LOCKED`, `UNLOCKED`, `TRANSIT`, `FAULT`) from the raw inputs, and use it everywhere, to prevent inconsistent interpretations.

Illustrative pseudocode (syntax differs by controller):

```plaintext
FUNCTION GetLockState() : LOCK_STATE
    IF LOCKED AND NOT UNLOCKED THEN RETURN STATE_LOCKED
    IF UNLOCKED AND NOT LOCKED THEN RETURN STATE_UNLOCKED
    IF LOCKED AND UNLOCKED THEN RETURN STATE_FAULT
    // neither active
    IF TIMER_RUNNING(T_TRANSIT) THEN RETURN STATE_TRANSIT
    RETURN STATE_FAULT
END_FUNCTION
```

### Failure Modes and Mitigations

| Failure | Cause | Effect | Mitigation |
| --- | --- | --- | --- |
| Sensor stuck on | Shorted output, welded contact, debris on plunger | Reports false state | Two-sensor scheme, discrepancy check, validity test |
| Sensor stuck off | Broken wire, lost supply, misalignment | Reports not locked or not present | Fail-safe wiring, supply monitoring |
| Sensor drift / misadjustment | Vibration, impact, thermal cycling | Switches at wrong piston position | Locking hardware, marking, periodic verification |
| Contamination | Spatter, coolant, chips on face or lens | False presence or missed detection | Covers, blow-off, sealed sensors, air-gap sensing |
| Electromagnetic interference | Welding fields, servo drives | Spurious signals | Shielding, filtering, weld-immune sensors |
| Stray magnetic fields | Nearby magnets or large steel | False Hall/reed triggering | Sensor selection, spacing, shielding |
| Wear of mechanism | Locking element or piston wear | "Locked" signal but reduced engagement | Position trending, cycle counting, inspection |
| Wire fatigue | Repeated flexing in dress pack | Intermittent signals | Strain relief, flex-rated cable |
| Wrong sensor type | PNP/NPN or NO/NC mismatch | Inverted or absent signal | Commissioning checks |
| Sensor-to-state mismatch | Signal reflects piston position, not true engagement | False confidence | Confirm sensing geometry with vendor |

Note that a "locked" sensor reports piston or carrier position; it does not directly measure clamping force. Adequate engagement also depends on pressure, wear, and seating, which is why pressure and presence are verified in addition to lock state.

### Commissioning and Verification Procedure

1. **Verify signal mapping** by manually cycling the changer and confirming each input toggles at the expected state.
2. **Check sensor adjustment** at both end positions, with margin so the sensor switches well inside its range, and lock the sensor position.
3. **Test the invalid states** by deliberately disconnecting a sensor or simulating both-active, and confirm the controller declares a fault.
4. **Test presence sensing** with the tool seated, with a deliberate gap (shim), and with a small piece of debris, and confirm correct response.
5. **Verify fail-safe wiring**: disconnect a sensor cable and the sensor supply, and confirm the system reaches the safe state.
6. **Run a lock-loss test** with a rated test load: vent the lock supply and confirm alarms, controlled stop, and unlock inhibit.
7. **Test ID reading** with each tool and with a wrong tool, and confirm mismatch handling.
8. **Measure transit times** for lock and unlock, and set timeouts with margin above the measured worst case.
9. **Power-cycle test**: cycle power and confirm the state is read correctly and unlock is never commanded.
10. **Document** the sensor list, settings, expected timings, and test results.

**Example**

Measured lock transit time across 30 cycles has a mean $\bar{t} = 0.32\ \text{s}$ and a sample standard deviation $s = 0.03\ \text{s}$ (hypothetical). A timeout can be set with statistical margin plus an allowance for degradation:

$$t_{timeout} = \bar{t} + 6s + t_{margin}$$

With $t_{margin} = 0.5\ \text{s}$:

$$t_{timeout} = 0.32 + 6(0.03) + 0.5 = 1.0\ \text{s}$$

This timeout is long enough to avoid nuisance faults from normal variation and short enough that a jam is detected promptly. The multiplier and margin are engineering judgments, and the final value must also stay below any hazardous delay identified in the risk assessment.

**Output**

| Quantity | Value |
| --- | --- |
| Mean lock time | 0.32 s |
| Standard deviation | 0.03 s |
| Timeout setting | 1.0 s |

### Maintenance and Diagnostics

- **Periodic sensor checks**: verify switching points, mounting tightness, and cable condition at scheduled intervals.
- **Clean sensing faces**: remove spatter, chips, and film from presence sensors and air-gap ports.
- **Trend transit times**: gradual increase indicates seal wear, contamination, or binding, and can predict failure before it occurs.
- **Trend pressure**: falling lock-line pressure or increasing recovery time indicates leakage.
- **Count cycles**: track lock and unlock cycles against the manufacturer's rated life.
- **Use sensor diagnostics** where available (IO-Link switching counts, signal margin) to detect drift and contamination early.
- **Re-verify after any repair**: after replacing a sensor, cable, or locking component, repeat the commissioning tests.

### Common Mistakes

- Using a single lock sensor, so a stuck sensor is indistinguishable from a true state.
- Inferring lock state from the commanded valve output rather than a sensor.
- Confusing plate presence with lock state and enabling motion when plates are merely touching.
- Omitting a timeout, so a jammed changer hangs the sequence silently.
- Wiring safety-relevant signals so a broken wire looks like a healthy state.
- Mounting sensors so they switch at the edge of their range, causing intermittent behavior.
- Ignoring stray magnetic fields or welding fields near magnetic sensors.
- Filtering signals so heavily that lock loss is detected too late.
- Assuming a "locked" signal proves adequate clamping force without checking pressure.
- Skipping tool ID verification, so the wrong payload and process data are applied.
- Not re-testing sensors after maintenance.
- Mismatching PNP/NPN or NO/NC configuration with the input card.

**Key Points**

- Verify presence, lock state, lock pressure, and tool identity as separate conditions, and combine them into explicit permits.
- Use two independent lock sensors with discrepancy timing so invalid or in-transit states are detected.
- Choose sensor technology for the environment: inductive and air-gap sensing for dirty conditions, magnetic for piston position, IO-Link for diagnostics.
- Monitor continuously, and design wiring and logic so lost signals default to a safe stop.
- Safety-rated verification requires dual-channel inputs, diagnostics, and a performance level derived from the risk assessment.
- Commission with fault-injection tests, and maintain with trending of transit times and pressure.
- Confirm all sensor placements, ratings, and behaviors against the manufacturer data sheet.

### Related Topics

- Fail-safe locking and loss-of-pressure behavior
- Changeover sequence programming and interlocks
- Tool stands, storage racks, and docking stations
- Tool identification methods (RFID, resistor codes, bus-based ID)
- Utility modules (pneumatic, electrical, signal, fluid, vacuum)
- IO-Link and industrial fieldbus integration for end-effectors
- Safety-rated control architectures (ISO 13849-1, IEC 62061)
- Predictive maintenance and diagnostics for tool changers