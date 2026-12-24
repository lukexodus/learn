## Emergency Stop Circuits and Safety Relays


### Overview

An emergency stop (E-stop) circuit is a protective measure that lets a person quickly bring hazardous machine motion or energy to a safe state. A **safety relay** is a dedicated, monitored logic device that evaluates safety inputs (E-stop buttons, light curtains, door interlocks) and drives redundant, force-guided output contacts that remove power from actuators. Together they form a hardwired safety function that operates independently of the standard (non-safety) PLC program.

**Key Points**

- The E-stop is a *complementary protective measure*, not a substitute for guarding or primary risk reduction (ISO 12100, ISO 13850).
- Safety relays provide fault detection: a single component failure must not cause the loss of the safety function (for the applicable category/PL).
- Standard PLC outputs must not be relied upon for the E-stop function unless the PLC is a certified safety PLC.
- Behavior, ratings and required architecture depend on the risk assessment and the manufacturer's certified data; always verify against the device manual and applicable regional standards.

### Relevant Standards and Terminology

| Standard | Scope |
| --- | --- |
| ISO 13850 | Emergency stop function: design principles |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines; defines stop categories 0, 1, 2 |
| ISO 13849-1 | Safety-related parts of control systems: Categories (B, 1, 2, 3, 4), Performance Level (PL a–e) |
| IEC 62061 / IEC 61508 | Safety Integrity Level (SIL 1–3) approach |
| IEC 60947-5-5 | Electrical E-stop devices with direct opening action |
| IEC 60947-5-1 | Electromechanical control circuit devices; direct opening (positive-break) contacts |
| EN 50205 / IEC 60947-4-1 | Relays with forcibly guided (mechanically linked) contacts |

**Stop categories (IEC 60204-1)**

- **Category 0:** Immediate removal of power to actuators (uncontrolled stop).
- **Category 1:** Controlled stop with power available to actuators to achieve the stop, then power removed.
- **Category 2:** Controlled stop with power remaining available to the actuators (not permitted as an emergency stop category).

Only Category 0 and Category 1 are permitted for emergency stop functions.

### Emergency Stop Device Requirements

- Red mushroom-head pushbutton on a yellow background.
- **Direct opening action (positive break):** the contact opens by mechanical force from the actuator, even if the contacts are welded.
- **Latching:** the button stays depressed after actuation; release requires a deliberate action (twist, pull, or key).
- Reset of the E-stop button must **not** restart the machine; a separate, deliberate restart action is required.
- Must be always accessible and clearly identifiable at every operator control station and other locations identified by risk assessment.
- Typically wired with two normally closed (NC) channels for redundancy.

### Safety Relay Fundamentals

A safety relay internally contains redundant channels and monitoring circuitry.

**Core elements**

- **Input channels:** Two-channel (dual-channel) input from redundant NC contacts.
- **Internal redundant relays:** Two or more force-guided relays (K1, K2) that mutually monitor each other.
- **Force-guided (mechanically linked) contacts:** NO and NC contacts are mechanically coupled so that they cannot be simultaneously closed; a welded NO contact prevents the NC contact from closing, allowing feedback monitoring.
- **Safety outputs:** Normally open (NO) contacts that provide the safety-rated enable signal.
- **Auxiliary outputs:** Non-safety signaling contacts (often NC), used for status feedback to a standard PLC.
- **Feedback loop (EDM, External Device Monitoring):** Monitors the NC contacts of downstream contactors to detect welded contacts.
- **Reset circuit:** Manual (monitored) or automatic reset.

**Output types**

| Output Type | Characteristic |
| --- | --- |
| Relay (electromechanical) | Galvanic isolation, can switch AC/DC loads, finite contact life |
| Solid-state (OSSD) | Fast, no mechanical wear, typically low-current DC; tested with test pulses |
| Delayed (off-delay) | Used for Stop Category 1 |

### Circuit Architecture

#### Dual-Channel E-Stop with Monitored Manual Reset

The E-stop's two NC contacts connect to input channels S11-S12 and S21-S22 (terminal names vary by manufacturer). The safety relay energizes internal relays only if both channels are closed and the reset button is pressed and released (monitored reset).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="monospace" font-size="12">
<title>(svg_diagram) Dual-Channel E-Stop with Safety Relay and Contactors</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" stroke="#999999" />
<text x="380" y="20" text-anchor="middle" font-weight="bold">(svg_diagram) Dual-Channel E-Stop Circuit with Safety Relay</text>

<line x1="20" y1="45" x2="740" y2="45" stroke="#c00000" stroke-width="2" />
<text x="22" y="40" fill="#c00000">+24 V DC</text>

<line x1="20" y1="395" x2="740" y2="395" stroke="#0033cc" stroke-width="2" />
<text x="22" y="410" fill="#0033cc">0 V</text>

<rect x="40" y="90" width="120" height="120" fill="#fff5f5" stroke="#000000" />
<text x="100" y="108" text-anchor="middle">E-STOP</text>
<text x="100" y="124" text-anchor="middle">(2 x NC, direct</text>
<text x="100" y="138" text-anchor="middle">opening)</text>
<line x1="60" y1="45" x2="60" y2="160" stroke="#000000" />
<line x1="140" y1="45" x2="140" y2="160" stroke="#000000" />
<text x="66" y="165">NC ch.1</text>
<text x="90" y="200">NC ch.2</text>

<line x1="60" y1="210" x2="60" y2="230" stroke="#000000" />
<line x1="60" y1="230" x2="250" y2="230" stroke="#000000" />
<line x1="140" y1="210" x2="140" y2="255" stroke="#000000" />
<line x1="140" y1="255" x2="250" y2="255" stroke="#000000" />

<rect x="250" y="80" width="200" height="250" fill="#f0f7ff" stroke="#000000" stroke-width="2" />
<text x="350" y="100" text-anchor="middle" font-weight="bold">SAFETY RELAY</text>
<text x="262" y="118">A1 (+24V)</text>
<text x="262" y="234">S11/S12 (ch.1)</text>
<text x="262" y="259">S21/S22 (ch.2)</text>
<text x="262" y="284">X1/X2 reset + EDM</text>
<text x="262" y="318">A2 (0V)</text>
<text x="345" y="150">K1 / K2</text>
<text x="345" y="166">(force-guided)</text>
<text x="345" y="182">cross-monitoring</text>
<line x1="250" y1="112" x2="230" y2="112" stroke="#000000" />
<line x1="230" y1="45" x2="230" y2="112" stroke="#c00000" />
<line x1="250" y1="314" x2="230" y2="314" stroke="#000000" />
<line x1="230" y1="314" x2="230" y2="395" stroke="#0033cc" />


<text x="470" y="150">13-14 (safety NO)</text>

<text x="470" y="200">23-24 (safety NO)</text>

<text x="470" y="250">Y14 aux NC (status)</text>

<line x1="450" y1="145" x2="520" y2="145" stroke="`#000000`" />

<line x1="450" y1="195" x2="520" y2="195" stroke="`#000000`" />


<rect x="540" y="115" width="80" height="60" fill="#fffbe6" stroke="#000000" />
<text x="580" y="140" text-anchor="middle">KM1</text>
<text x="580" y="156" text-anchor="middle">contactor</text>
<rect x="640" y="115" width="80" height="60" fill="#fffbe6" stroke="#000000" />
<text x="680" y="140" text-anchor="middle">KM2</text>
<text x="680" y="156" text-anchor="middle">contactor</text>
<line x1="520" y1="145" x2="540" y2="145" stroke="#000000" />
<line x1="520" y1="195" x2="640" y2="195" stroke="#000000" />
<line x1="640" y1="195" x2="640" y2="175" stroke="#000000" />
<line x1="580" y1="175" x2="580" y2="395" stroke="#0033cc" />
<line x1="680" y1="175" x2="680" y2="395" stroke="#0033cc" />
<text x="470" y="330">EDM: KM1/KM2 NC aux in series</text>
<text x="470" y="346">to reset loop (welded contact detection)</text>
</svg>

#### Signal Flow Logic

```mermaid
flowchart TD
    A[E-Stop released, both NC channels closed] --> B{Channel discrepancy check}
    B -- Both closed within allowed time --> C{EDM feedback closed?}
    B -- Discrepancy or short circuit --> X[Remain de-energized, fault lockout]
    C -- Yes --> D{Reset button pressed and released?}
    C -- No, welded contactor --> X
    D -- Yes --> E[K1 and K2 energize]
    D -- No --> F[Outputs stay open]
    E --> G[Safety NO contacts close, contactors KM1 and KM2 energize]
    G --> H[Machine can run]
    H --> I[E-Stop pressed]
    I --> J[Channels open, K1 and K2 drop out]
    J --> K[Safety contacts open, KM1 and KM2 de-energize]
    K --> L[Power removed from actuators, safe state]
```

### Reset Modes

**Manual (monitored) reset**

- Reset button is wired in the feedback loop; the relay requires the input to see a transition (closed then open, or open then closed, depending on the model).
- Prevents a stuck or bridged reset button from silently re-enabling the output.
- This is the standard choice for emergency stop functions.

**Automatic reset**

- The relay re-energizes as soon as inputs return to the enabled state.
- Generally unsuitable for E-stops, because releasing the button would restart hazardous motion (this conflicts with the requirement that E-stop release must not initiate restart).

### Stop Category 0 vs. Category 1 Implementation

**Category 0**

- Instantaneous safety relay with immediate-drop outputs feeding contactors, or Safe Torque Off (STO) on a drive.

**Category 1**

- Use a safety relay with **off-delay (time-delayed) outputs**: an instantaneous output signals the drive to decelerate (for example, a ramp-down input), and the delayed output opens after the adjusted time to remove power.
- The delay must be set to at least the worst-case stopping time, verified by measurement; if the drive fails to stop within the delay, power is removed anyway.

**Example**

- Conveyor drive: instantaneous contact 13-14 sends a "quick stop" command to the VFD; delayed contact 37-38 (adjustable 0-30 s) opens the line contactor after deceleration to standstill. Contact numbering is model-specific.

### Categories, Performance Level and Architecture

| ISO 13849-1 Category | Structure | Fault behavior |
| --- | --- | --- |
| B | Single channel | Fault can cause loss of safety function |
| 1 | Single channel, well-tried components | Loss possible between demands, reliability from components |
| 2 | Single channel with periodic test | Loss possible between tests |
| 3 | Dual channel with monitoring | Single fault does not cause loss; most faults detected |
| 4 | Dual channel with high diagnostics | Accumulation of faults does not cause loss |

**PL calculation inputs**

- MTTFd (mean time to dangerous failure) of each channel
- DC (diagnostic coverage)
- CCF (common cause failure) score (minimum 65 points required for Categories 2, 3, 4)
- Category

A typical dual-channel E-stop with a monitored-reset safety relay and monitored contactors can reach **Category 3 / PL d**, and in many certified implementations **Category 4 / PL e**, depending on the specific components' certified values, wiring practice and fault exclusions. [Inference] The exact PL must be computed for the actual design (for example with SISTEMA software) using manufacturer data.

The probability of dangerous failure per hour relates to PL as follows:

$$PL\ e: 10^{-8} \le PFH_D < 10^{-7}\ \text{h}^{-1}$$



$$PL\ d: 10^{-7} \le PFH_D < 10^{-6}\ \text{h}^{-1}$$

### Wiring Practices and Fault Considerations

- Use separate conductors per channel; avoid a shared multi-core cable where a single fault could short both channels, or use cables with fault-exclusion justification.
- Pulse-tested (test-pulse) inputs let the relay detect cross-shorts between channels and shorts to 24 V without extra wiring measures.
- Provide short-circuit protection (fuse or breaker) sized per the relay datasheet for its output contacts (commonly stated as a maximum fuse rating to prevent contact welding by overload).
- Add suppression (RC snubber or varistor across AC contactor coils, diode across DC coils) to protect contacts, but a diode across a DC coil can lengthen drop-out time; verify the stopping-time impact.
- Keep the E-stop chain free of standard PLC logic; a PLC may read the relay's auxiliary or status contact for diagnostics only.

**Common faults the design must address**

| Fault | Detection Mechanism |
| --- | --- |
| Welded output contact | EDM feedback loop via force-guided NC contacts |
| Cross-short between channels | Test pulses or discrepancy monitoring |
| Short to 24 V or 0 V | Pulse testing or internal monitoring |
| Open wire | Channel de-energizes the relay (fail-safe) |
| Stuck reset button | Monitored reset requires a valid transition |
| One channel stuck closed | Discrepancy time monitoring, lockout until both channels open |

### Interface with a Standard PLC

- Read the safety relay's non-safety auxiliary output (for example an NC contact) to display E-stop state on an HMI and to log events.
- The PLC may issue a request to reset only through an external hardwired path if the reset function is validated as part of the safety function; a PLC-driven reset in the standard program is generally not acceptable without proper safety validation.
- The PLC program should move outputs to a safe/idle state when it detects the E-stop status, but this is a functional convenience, not the safety function.

**Example (IEC 61131-3 Structured Text, diagnostic only)**

```pascal
(* Diagnostic handling of E-stop status. NOT part of the safety function. *)
IF NOT i_EStopHealthy THEN
    q_Alarm_EStopActive := TRUE;
    o_MachineState      := 'ESTOP';
    fbSequence.Abort    := TRUE;   (* return sequencer to idle *)
ELSE
    q_Alarm_EStopActive := FALSE;
END_IF;

(* Request restart only after operator acknowledges and safety reset is done in hardware *)
IF i_EStopHealthy AND i_OperatorAck THEN
    fbSequence.Abort := FALSE;
END_IF;
```

### Safety Relay vs. Safety PLC

| Aspect | Safety Relay | Safety PLC |
| --- | --- | --- |
| Configuration | Fixed function, DIP switches or terminal wiring | Programmable (certified function blocks) |
| Best suited for | Few safety functions, simple E-stop or gate | Many inputs, complex interlocking, muting, zone logic |
| Expandability | Limited | Modular I/O, safety networks (for example PROFIsafe, CIP Safety, FSoE) |
| Diagnostics | Limited (LEDs, aux contact) | Detailed, networked diagnostics |
| Cost per function | Low for small counts | Lower at scale |

### Multiple E-Stops and Cascading

- Multiple E-stop buttons are wired in **series** on each channel (all NC), so that any one opening triggers the stop.
- Larger systems may use one safety relay per zone, with the zones cascaded through a master safety relay, or a safety expansion module.
- Wire-run length and total loop resistance are limited by the relay datasheet; exceeding them can prevent the relay from energizing or mask faults.
- Use of series-connected E-stops with a single pair of channels can reduce diagnostic coverage for certain fault types (for example masking); verify the impact on the achieved PL for the specific arrangement. [Inference]

### Commissioning and Validation

**Checklist**

1. Verify wiring against the schematic with the safety relay unpowered.
2. Confirm E-stop contacts are NC and have direct opening action (marking on the device).
3. Power up; verify the relay stays off until reset is pressed.
4. Press each E-stop individually; confirm all actuators de-energize and that the relay locks out.
5. Release the E-stop; confirm no restart occurs until reset and a deliberate start command.
6. Simulate faults: disconnect one channel, bridge the channels, open the EDM loop; confirm the relay refuses to reset.
7. Measure the stopping time (Category 0 or 1) and confirm it is within the risk assessment limit; set off-delay accordingly.
8. Document the results, set the validation sign-off and label the device.

### Periodic Testing and Maintenance

- Test every E-stop function at intervals defined by the risk assessment (commonly at shift start or on a scheduled basis).
- Inspect for physical damage, loose terminals, damaged mushroom heads and legible labeling.
- Replace safety relays and contactors at or before the mission time or the contact life limit stated by the manufacturer (B10d-based).
- Keep records for compliance audits.

### Common Mistakes

- Using a standard (non-safety) PLC output or standard relay as the E-stop function.
- Wiring a single-channel E-stop into a dual-channel relay input (bridging both channels), which forfeits redundancy.
- Setting automatic reset on an E-stop function.
- Omitting EDM feedback so welded contactors go undetected.
- Ignoring the stopping distance/time when selecting the stop category and off-delay.
- Using E-stop buttons whose contacts lack direct opening action.
- Overloading safety contacts beyond rated current or omitting overcurrent protection.
- Treating the E-stop as a replacement for guarding.

### Example Specification

**Example**

*Requirement:* An assembly cell with two operator stations and a servo-driven axis requires an emergency stop, PL d, Stop Category 1.

*Design:*

- Two E-stop buttons (2 x NC each, direct opening) wired in series per channel.
- One safety relay with two-channel input, monitored manual reset and adjustable off-delay outputs.
- Instantaneous output requests the servo drive to perform a controlled deceleration; delayed outputs open the line contactors KM1/KM2 (force-guided) with NC auxiliary contacts fed back to the EDM/reset loop.
- Auxiliary NC contact reports status to the standard PLC for HMI display only.
- Achieved PL verified with SISTEMA using manufacturer-provided MTTFd, DC and B10d values.

**Output**

- Pressing either E-stop: the servo decelerates, and after the set delay the line contactors open; the safe state is achieved.
- Releasing E-stop: nothing restarts; the operator must press the reset button and then issue a normal start command.

**Conclusion**

An emergency stop circuit combines a properly rated, latching, direct-opening E-stop device with a monitored safety relay (or safety PLC) that provides redundancy, fault detection, and forced-guided output contacts. Correct stop category selection, monitored reset, EDM feedback, and validated PL determine whether the function is genuinely reliable. Details vary by manufacturer and jurisdiction, so design and validation must follow the device documentation and the applicable standards.

**Related Topics**

- Safety Integrity Level (SIL) and Performance Level (PL) calculation with SISTEMA
- Safe Torque Off (STO) and other drive-integrated safety functions
- Light curtains, safety mats, and muting
- Safety door interlock switches and guard locking
- Two-hand control devices
- Safety PLC architectures and safety networks (PROFIsafe, CIP Safety, FSoE)
- Risk assessment methodology (ISO 12100, hazard identification, risk graphs)
- Lockout/Tagout (LOTO) and energy isolation
- Safety function validation and documentation