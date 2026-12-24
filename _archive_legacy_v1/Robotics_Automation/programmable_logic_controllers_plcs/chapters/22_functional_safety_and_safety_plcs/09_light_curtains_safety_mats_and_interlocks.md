## Light Curtains, Safety Mats, and Interlocks


### Overview

Light curtains, safety mats, and interlocks are **safeguarding devices** (also called protective devices or safety input devices) that detect a person's presence or a guard's position and cause a machine to reach a safe state. They serve as the sensing layer of a safety function. Their signals are evaluated by a **safety relay** (a fixed-function monitored logic device with redundant force-guided output contacts) or a **safety PLC** (a certified programmable controller for safety logic), which then removes power from hazardous actuators through safety-rated outputs.

**Key Points**

- Each device type protects in a different way: light curtains detect *approach or presence in an opening or area* (electro-sensitive protective equipment, ESPE), safety mats detect *standing presence on a floor area* (pressure-sensitive protective equipment), and interlocks detect *guard position* (and may lock the guard).
- Selection depends on the risk assessment (ISO 12100), the required Performance Level (ISO 13849-1) or SIL (IEC 62061 / IEC 61508), stopping time, access frequency, and environmental conditions.
- A standard (non-safety) PLC input must not be used to read these devices for the safety function; a certified evaluation device is required.
- Ratings, response times, terminal names, and behavior vary by manufacturer and model; always verify against the device manual and applicable regional standards.

### Relevant Standards

| Standard | Scope |
| --- | --- |
| ISO 12100 | General principles for risk assessment and risk reduction |
| ISO 13849-1 / -2 | Safety-related parts of control systems: Categories, PL, validation |
| IEC 62061 / IEC 61508 | SIL-based functional safety approach |
| IEC 61496-1/-2/-3 | Electro-sensitive protective equipment (light curtains Type 2/Type 4, laser scanners) |
| IEC/TS 62046 | Application of protective equipment to detect presence of persons |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts (safety distance) |
| ISO 13856-1 | Pressure-sensitive mats and floors |
| ISO 14119 | Interlocking devices associated with guards: design and selection principles |
| ISO 14120 | General requirements for guards |
| IEC 60947-5-3 | Proximity devices with defined behavior under fault conditions |
| IEC 60947-5-1 | Direct opening action (positive break) contacts |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines |
| ANSI B11.19, ANSI/RIA R15.06 | North American safeguarding and robot safety requirements |

### Light Curtains

#### Operating Principle

A light curtain consists of an **emitter** (transmitter) with a row of infrared LEDs and a **receiver** with matching photodiodes. Beams are scanned sequentially and synchronized optically or by a cable. When any beam is interrupted by an opaque object of at least the specified size, the **OSSD** outputs (Output Signal Switching Devices, a pair of redundant, self-testing solid-state safety outputs) switch off within the device's response time.

#### Key Parameters

| Parameter | Meaning |
| --- | --- |
| Type (2 or 4) | Type 4 has higher fault tolerance and is typically used for PL e / SIL 3; Type 2 is typically limited to lower risk (up to PL c, sometimes PL d, depending on architecture) |
| Resolution (object sensitivity) | Smallest object reliably detected: e.g., 14 mm (finger), 30 mm (hand), 40 mm (arm), 90 mm (body) |
| Protective height | Height of the protected field |
| Range | Maximum emitter-to-receiver distance |
| Response time ($T_r$) | Time from beam interruption to OSSD off |
| Beam count / spacing | Determines resolution |

#### Safety Distance (ISO 13855)

The minimum distance between the light curtain's detection zone and the hazard must exceed the distance a person can travel before the machine stops. For normal perpendicular approach:

$$S = K \times T + C$$

Where:

- $S$ = minimum distance from the hazard to the detection zone (mm)
- $K$ = approach speed, 2000 mm/s for approach speeds up to 2.0 m/s, 1600 mm/s for the commonly applied 1.6 m/s case where the standard permits
- $T$ = total stopping performance time in seconds, $T = t_1 + t_2$, where $t_1$ is the protective device response time and $t_2$ is the machine stopping time (including safety relay/PLC and contactor delays)
- $C$ = intrusion allowance (mm), for example $C = 8(d - 14)$ for devices with resolution $d \le 40$ mm, with a minimum $C$ of 0 in some cases

**Example**

- Light curtain resolution $d = 30$ mm, response time $t_1 = 0.015$ s, machine stopping time $t_2 = 0.185$ s, so $T = 0.200$ s.
- $C = 8(30 - 14) = 128$ mm.
- With $K = 2000$ mm/s: $S = 2000 \times 0.200 + 128 = 528$ mm.

Values of $K$ and $C$, and whether the 1600 mm/s value may apply (it depends on $S$ being above a threshold, commonly 500 mm), are defined in ISO 13855 and vary by approach direction and regional standard. [Inference] Always recalculate using the current edition of the applicable standard.

#### Operating Modes and Functions

- **Start/restart interlock (RES):** After the beam is interrupted, the OSSDs remain off until a deliberate, monitored reset is performed. Required where a person can pass through and stand behind the curtain undetected.
- **Automatic restart:** OSSDs re-enable when the field clears. Acceptable only where the risk assessment shows no person can remain in the hazard zone undetected.
- **External Device Monitoring (EDM):** Feedback from downstream contactor NC contacts to detect welded contacts.
- **Muting:** Temporary, controlled bypass of the protective function to allow material to pass. Uses two or more muting sensors with a defined sequence and time limit.
- **Blanking (fixed and floating):** Deliberately ignores a defined part of the field (for example a fixed conveyor or a tool). Reduces resolution locally and requires a safety distance recalculation.
- **Cascading:** Multiple curtains linked in series to a single OSSD pair.

#### Wiring Concept

```mermaid
flowchart LR
    E[Emitter] -- infrared beams --> R[Receiver]
    R -- OSSD1 and OSSD2 --> S[Safety relay or safety PLC input]
    S -- Safety outputs --> C[Contactors KM1 and KM2]
    C -- Removes power --> M[Motor or hazardous actuator]
    C -- NC aux contacts --> F[EDM feedback to receiver or safety relay]
    B[Reset button] --> S
    R -. optional status .-> P[Standard PLC for HMI diagnostics only]
```

- The OSSD pair connects to a two-channel safety input; some safety relays are specifically designed to accept OSSD (solid-state, pulse-tested) signals, and their datasheet states compatibility with test-pulse widths.
- If the safety relay uses relay-contact inputs only, verify that the OSSD test pulses do not cause nuisance trips.

### Safety Mats

#### Operating Principle

A safety mat (pressure-sensitive safety mat) is placed on the floor around a hazard. Stepping on it with a defined minimum load (typically a specified test-body weight over a specified contact size) changes an electrical state that a **safety controller** detects and uses to stop the machine.

#### Sensing Technologies

| Technology | Description |
| --- | --- |
| Four-wire (short-circuit) mat | Two conductive plates separated by insulating spacers; pressure shorts plates together; the controller monitors the loop for short circuit (detection), open circuit (fault) and cross-fault |
| Two-wire resistive | A terminating resistor closes the loop; a change in resistance indicates activation |
| Switching-contact mat | Dual-channel NC/NO contact outputs directly connected to a safety relay |
| Optical / pneumatic types | Specialty designs for harsh environments |

#### Design Considerations

- Use only with a **dedicated mat controller or a safety relay approved for the mat type**; a mat must not be connected to a standard PLC input.
- Cover the entire approach area to the hazard; gaps allow a person to step over.
- Mat edges and joints must be sealed and secured so that a person cannot step *between* mats or on edges with reduced sensitivity.
- Safety distance: ISO 13856 and ISO 13855 define minimum distances, using the same $S = K \times T + C$ concept, with a specific approach speed and a $C$ value for mats (a stepping-on allowance based on foot reach). [Inference] Confirm the exact constants in the current edition.
- The mat is typically used as a **presence-sensing device for area guarding** or as a restart-prevention layer inside a fenced cell.
- A mat does not prevent someone from standing still on top of hazardous parts above the mat area; a reset or restart interlock is required so the machine cannot restart while the mat is still occupied.
- Environmental issues: chemicals, oils, chips, and heavy vehicles can damage or desensitize mats; check the IP rating and the material's resistance.

#### Fault Behavior

| Fault | Typical detection |
| --- | --- |
| Plate short (activation) | Treated as actuation; outputs turn off |
| Wire break / open loop | Detected by loop resistance monitoring; outputs turn off (fail-safe) |
| Cross-short between mat channels | Detected by pulse or resistance monitoring |
| Mat controller failure | Internal redundancy and self-test |

### Interlocks

#### Purpose

An **interlock** (interlocking device) is linked to a movable guard (door, hatch, gate, cover) so that hazardous functions are prevented while the guard is open, and that the machine cannot start until the guard is closed. Selection and design follow **ISO 14119**.

#### Types of Interlocking Devices

| Type | Description | Typical Use |
| --- | --- | --- |
| Type 1 | Mechanical, actuator-operated with a cam or hinge (for example a hinge switch) | Simple guards |
| Type 2 | Mechanical, separate coded actuator (tongue) | Sliding or hinged doors |
| Type 3 | Non-contact magnetic, non-coded | Low-level tamper resistance; generally not recommended alone where defeat is likely |
| Type 4 | Non-contact, coded (RFID or coded magnet) | Higher tamper resistance, hygienic designs |

Devices may also be classified as **low, medium, or high coding level** according to how many unique actuator codes exist, which relates to how easily the device can be defeated with a simple substitute actuator.

#### Guard Locking (Interlock with Lock)

Some interlocks include a solenoid that **locks the guard closed** until the hazard has ceased (for example a spinning spindle coasting down).

- **Spring-lock (power-to-release):** The guard is locked by a spring; energizing the solenoid releases it. On power loss the guard stays locked. Suitable when the hazard has a run-down time.
- **Power-to-lock (solenoid-lock):** Energizing the solenoid locks the guard; loss of power unlocks it. Only appropriate when opening the guard at power loss causes no danger.
- Locking is required when the machine's stopping time is longer than the time needed for a person to reach the hazard through the opened guard.
- An **escape release** (internal release) is often required so a person trapped inside can exit.

#### Contact and Output Structure

- Typical contact configuration: **2 NC safety contacts with direct opening action** plus an optional NO or NC auxiliary contact for locking-solenoid status monitoring.
- Non-contact coded types provide OSSD or relay outputs and often self-diagnostics.
- Two channels are wired to a safety relay or safety PLC dual-channel input.

#### Wiring Example

```mermaid
flowchart TD
    D[Guard door closed with actuator inserted] --> S1[Interlock NC contact channel 1 closed]
    D --> S2[Interlock NC contact channel 2 closed]
    S1 --> SR{Safety relay dual-channel input}
    S2 --> SR
    SR -- Reset pressed --> O[Safety outputs enable contactors]
    O --> M[Machine can run]
    M --> OP[Door opened]
    OP --> X[Both channels open]
    X --> SR2[Safety relay drops out]
    SR2 --> STOP[Contactors open, hazard removed]
```

#### Defeat Prevention (ISO 14119)

- Do not use a device that can be defeated by an easily available object (for example a piece of metal placed against a simple proximity sensor).
- Use coded actuators, non-removable fixings, and shielded mounting.
- Avoid placing the interlock where a person can defeat it or bypass it conveniently.
- Where defeat is reasonably foreseeable, add measures such as hidden mounting, additional monitoring, or a second interlock in a diverse principle.
- Series connection of multiple interlocks (daisy chain) can reduce diagnostic coverage due to fault masking; ISO 14119 and ISO 13849-1 discuss limits, so validate the achieved PL. [Inference] Some manufacturers provide series-connectable devices with specified limits.

### Comparison of the Three Device Types

| Aspect | Light Curtain | Safety Mat | Interlock |
| --- | --- | --- | --- |
| Protects | Opening / plane access | Floor area | Guard position |
| Detection principle | Optical beam interruption | Pressure | Mechanical or magnetic actuator position |
| Physical barrier | No (allows free access) | No | Yes (guard remains as physical barrier) |
| Typical safety distance needed | Yes (ISO 13855) | Yes | Yes if the stop time exceeds access time (otherwise locking) |
| Typical outputs | OSSD pair | Contact or short-circuit loop | 2 NC contacts, OSSD, aux |
| Suitable for frequent access | Excellent | Good | Fair (door operation) |
| Main weakness | Reflections, ambient contamination, bypass by reaching around | Standing on the mat, mat wear, gaps | Defeat by substitute actuator |
| Typical achievable PL | Type 4: PL e | PL d (controller dependent) | PL e with proper redundant channels and locking |

[Inference] Actual PL depends on the complete safety function, not on the device alone.

### Combining Devices in a Safety Function

A **safety function** is the complete chain: **sensor → logic → actuator**. Its PL/SIL is calculated for the entire chain.

**PL calculation inputs** for each subsystem:

- MTTFd (mean time to dangerous failure)
- DC (diagnostic coverage)
- CCF (common cause failure) score; a minimum of 65 points is required for Categories 2, 3, and 4
- Category (B, 1, 2, 3, 4)
- For electromechanical parts, B10d (cycles to dangerous failure for 10% of units) and switching frequency, which give MTTFd:

$$MTTF_d = \frac{B_{10d}}{0.1 \times n_{op}}$$

where $n_{op}$ is the number of operations per year.

**Example**

- An interlock with B10d = 2,000,000 cycles operated 20 times per hour, 16 hours per day, 250 days per year: $n_{op} = 20 \times 16 \times 250 = 80{,}000$ per year.
- $MTTF_d = \dfrac{2{,}000{,}000}{0.1 \times 80{,}000} = 250$ years per channel.

Tools such as SISTEMA (freeware) assist in combining subsystem values to verify the final PL.

### Interfacing with Safety Relays and Safety PLCs

| Signal | Preferred Evaluation |
| --- | --- |
| Light curtain OSSD | Safety relay with OSSD-compatible inputs, or safety PLC safety input module |
| Safety mat | Dedicated mat evaluation unit or safety relay/PLC input approved for mat loops |
| Dual NC interlock | Safety relay dual-channel input or safety PLC input with discrepancy monitoring |
| Coded non-contact interlock (OSSD) | Safety relay or safety PLC with OSSD support |

**Functions to configure on the logic solver**

- **Discrepancy time:** Maximum permitted difference between the two channels changing state; longer than the time indicates a fault (for example 500 ms to several seconds, depending on the application and the device).
- **Reset type:** Manual monitored reset for light curtains and mats where a person could stay in the hazard zone; automatic reset only when justified by the risk assessment.
- **Test pulse handling:** Ensure input filter times are compatible with the OSSD test pulses.
- **Feedback loop (EDM):** Monitors the NC auxiliary contacts of the contactors.

**Example (IEC 61131-3 Structured Text, diagnostic only, standard PLC)**

```pascal
(* Diagnostic reading of safety relay status. NOT part of the safety function. *)
IF NOT i_SafetyChainOK THEN
    q_HMI_GuardFault := TRUE;
    IF i_LightCurtainBroken THEN
        sDiagText := 'LIGHT CURTAIN INTERRUPTED';
    ELSIF i_MatOccupied THEN
        sDiagText := 'SAFETY MAT OCCUPIED';
    ELSIF NOT i_DoorClosed THEN
        sDiagText := 'GUARD DOOR OPEN';
    END_IF;
ELSE
    q_HMI_GuardFault := FALSE;
    sDiagText := '';
END_IF;
```

On a **safety PLC**, the corresponding logic would use certified function blocks (for example dual-channel evaluation, muting, and reset function blocks) within the safety program, which is separate from the standard program.

### Muting and Bypass

**Muting** temporarily suppresses a light curtain when material, not a person, is detected passing through, for example on a pallet conveyor.

- Sensors: typically two or four muting sensors arranged in a defined geometry (T-arrangement or crossed-beam), with strict sequence and timing requirements.
- Conditions: safe state on error, maximum muting time, muting lamp indicating the muting state.
- Muting must be designed so that a person cannot easily trigger it and pass through (for example by using sensors that discriminate material from persons).
- Bypass keys or override switches must be controlled (hold-to-run, key-controlled, time-limited) and included in the risk assessment.

### Installation and Commissioning

**Light curtains**

1. Calculate and verify the safety distance and mount the curtain at the specified distance.
2. Prevent reaching around, above, or below with mechanical guards or additional beams.
3. Avoid reflective surfaces near the beam path; check for reflection-induced bypass.
4. Align emitter and receiver, and verify status indicators.
5. Test with the manufacturer's test rod of the specified diameter at the top, middle, and bottom of the field and at the emitter/receiver ends; the OSSDs must switch off each time.
6. Measure the total stopping time with an appropriate instrument and confirm it matches the value used in the distance calculation.

**Safety mats**

1. Cover the entire approach area, with mats sealed and secured.
2. Test every mat with the standard test piece at the least sensitive locations (edges, corners, joints).
3. Verify the controller detects a broken wire and a short.
4. Verify the machine cannot restart while the mat is occupied.

**Interlocks**

1. Mount rigidly, using non-reversible fasteners where defeat is a concern.
2. Align actuator to the tolerance in the datasheet.
3. Verify that opening the guard stops the hazard and that closing does not itself restart the machine.
4. For locking devices, verify the guard cannot be opened while the hazard is present and test the escape release.
5. Simulate faults: disconnect one channel, bridge the contacts, remove the actuator, and confirm the relay or PLC refuses to enable.

### Maintenance and Periodic Testing

- Test each protective device at intervals set by the risk assessment and the manufacturer, commonly at shift start or on a schedule.
- Check the light curtain lens cleanliness, alignment, and cable integrity.
- Inspect mats for cuts, delamination, moisture ingress, and gaps.
- Check interlock actuator wear, loose mountings, and door alignment.
- Track switching cycles against B10d-based limits and replace components before the calculated lifetime (mission time, commonly 20 years for PL calculations unless shorter).
- Record all tests, defeats, and repairs.

### Common Mistakes

- Reading a safety device with a standard PLC input as the safety function.
- Ignoring the machine stopping time when computing the safety distance, or not remeasuring after mechanical wear or drive changes.
- Allowing access around the light curtain (over, under, or around) without additional guarding.
- Using automatic restart where a person can stand behind the detection zone.
- Leaving gaps between safety mats or at mat edges.
- Using a simple, non-coded proximity sensor as an interlock where defeat is foreseeable.
- Daisy-chaining many interlocks or curtains without evaluating the loss of diagnostic coverage.
- Bridging or muting a device permanently to reduce nuisance trips instead of fixing the cause.
- Forgetting EDM feedback to detect welded contactors.
- Failing to consider both channels' wiring separation, exposing them to a common short.

### Example Specification

**Example**

*Requirement:* A robotic palletizing cell needs operator access for pallet exchange at one side and occasional maintenance access through a door. Risk assessment requires PL d for both functions.

*Design:*

- Pallet exchange opening: Type 4 light curtain (resolution 90 mm, body detection) with cascade option, mounted at a calculated safety distance, with muting for pallets using four muting sensors and a muting lamp; restart interlock enabled with a reset button located outside the cell with full view of the hazard area.
- Service door: coded, non-contact interlock with guard locking (spring-lock, power-to-release) because the robot has a run-down time; two-channel outputs feed the safety relay or safety PLC.
- Floor inside the cell around the robot base: safety mat evaluated by a mat controller to detect a person who has entered and closed the door behind them; its trip prevents restart.
- Logic: safety PLC (or safety relays) evaluates all three devices, with monitored manual reset and EDM on the robot power contactors.
- Standard PLC reads status outputs for HMI diagnostics only.

**Output**

- Person enters through the light-curtain opening: robot stops within the stopping time used in the distance calculation; restart needs the deliberate reset.
- Door opening request: the lock releases only after the robot standstill signal is confirmed.
- Person left inside after the door closes: the mat detects presence and blocks restart.

**Conclusion**

Light curtains, safety mats, and interlocks each address a different access scenario: optical presence sensing at openings, floor-area presence sensing, and guard position monitoring with optional locking. Their effectiveness depends on correct safety distance calculation, defeat prevention, proper interface to a safety relay or safety PLC, monitored reset and feedback, and validation of the total safety function's PL or SIL. Exact requirements vary by machine type, jurisdiction, and device manufacturer, so design and validation must follow the device documentation and the applicable standards.

**Related Topics**

- Laser scanners and area-monitoring safety sensors (IEC 61496-3)
- Safety relay configuration and cascading
- Muting sequences and sensor arrangements in detail
- Guard locking and trapped-key interlock systems
- Enabling devices and three-position switches
- Two-hand control devices
- Safe Torque Off (STO), Safe Stop 1 (SS1), and safe drive functions
- Safety PLC programming with certified function blocks
- Safety networks (PROFIsafe, CIP Safety, FSoE)
- PL/SIL verification using SISTEMA
- Risk assessment and safeguarding selection (ISO 12100, ANSI B11.19)