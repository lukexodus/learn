## Limit Switches and Mechanical Sensors

### Overview

Limit switches and mechanical sensors are electromechanical devices that detect the physical presence, position, or absence of an object through direct mechanical contact. They remain among the most common field input devices in industrial automation due to their reliability, simplicity, and low cost, converting a mechanical action (actuation) into an electrical signal that a PLC can read.

### Basic Operating Principle

A limit switch consists of an actuator (lever, roller, plunger, or wobble stick), an internal switching mechanism, and a set of electrical contacts. When an external object — a moving part of a machine, a workpiece, or a door — physically displaces the actuator, the internal mechanism snaps the contacts from one state to another.

The core contact arrangement types are:

- **NO (Normally Open):** Contacts are open in the unactuated state; actuation closes the circuit.
- **NC (Normally Closed):** Contacts are closed in the unactuated state; actuation opens the circuit.
- **Changeover (SPDT — Single Pole, Double Throw):** Provides both an NO and an NC contact referenced to a common terminal, switching simultaneously.

### Construction and Mechanism Types

**Snap-action mechanism**

Most industrial limit switches use an internal over-center spring mechanism. As the actuator moves, mechanical energy builds in a spring until a threshold is crossed, at which point the contacts transition almost instantaneously regardless of how slowly the actuator is moved. This produces a fast, clean, bounce-limited transition and a well-defined **differential travel** — the distance between the operating point (contact switches) and the release point (contact returns).

**Actuator styles**

- **Lever/roller lever:** A hinged arm with a roller at the tip, actuated by a cam or moving part sweeping across it. Reduces wear compared to direct plunger contact.
- **Plunger (piston):** A straight push-rod actuator, actuated by direct linear force, often spring-returned.
- **Roller plunger:** Combines a roller on a plunger to convert rotary or angled motion into linear plunger travel with reduced friction.
- **Wobble stick / cat whisker:** A flexible rod that can be actuated from nearly any direction, useful where the direction of approach is unpredictable.
- **Fork/slot sensor (mechanical interrupt style):** Less common in mechanical switches, more typical of optical types, but exists in mechanical flag-interrupt form.

### Key Specifications

| Parameter | Description |
| --- | --- |
| Operating force | Force required to actuate the switch (grams or newtons) |
| Overtravel | Additional travel permitted after actuation without damage |
| Differential travel | Distance between operate point and release point |
| Contact rating | Max voltage/current the contacts can switch (e.g., 10 A @ 250 VAC) |
| Mechanical life | Expected actuation cycles before mechanical failure (often 1–10 million) |
| Electrical life | Expected cycles before contact degradation under rated load |
| Enclosure rating | IP or NEMA rating for dust/moisture ingress protection |
| Repeatability | Precision of the operate point across repeated actuations |

### Wiring to a PLC Digital Input

A limit switch is wired as a simple dry contact into a PLC's discrete input module. Two dominant conventions exist:

**Sinking (NPN-style) input wiring** — the switch pulls the input line to 0V (common) when actuated, and the PLC's internal pull-up sources current.

**Sourcing (PNP-style) input wiring** — the switch connects the input line to +V when actuated, and the PLC input sinks current to common.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<title>Limit Switch to PLC Digital Input Wiring (svg_diagram)</title>
<rect x="0" y="0" width="640" height="260" fill="#ffffff" />
<rect x="20" y="30" width="150" height="90" fill="none" stroke="#222" stroke-width="2" />
<text x="95" y="20" font-size="14" text-anchor="middle" font-family="monospace">24VDC Supply</text>
<line x1="95" y1="30" x2="95" y2="10" stroke="#222" stroke-width="2" />
<text x="45" y="70" font-size="12" font-family="monospace">+24V</text>
<text x="45" y="105" font-size="12" font-family="monospace">0V (COM)</text>
<line x1="170" y1="50" x2="280" y2="50" stroke="#222" stroke-width="2" />
<rect x="280" y="35" width="70" height="30" fill="none" stroke="#222" stroke-width="2" />
<text x="315" y="55" font-size="11" text-anchor="middle" font-family="monospace">LS1 NO</text>
<line x1="350" y1="50" x2="440" y2="50" stroke="#222" stroke-width="2" />
<rect x="440" y="20" width="160" height="120" fill="none" stroke="#222" stroke-width="2" />
<text x="520" y="10" font-size="14" text-anchor="middle" font-family="monospace">PLC Input Module</text>
<text x="460" y="55" font-size="12" font-family="monospace">IN0</text>
<circle cx="500" cy="50" r="4" fill="#222" />
<text x="460" y="115" font-size="12" font-family="monospace">COM</text>
<line x1="170" y1="105" x2="440" y2="105" stroke="#222" stroke-width="2" />
<line x1="500" y1="50" x2="500" y2="110" stroke="#222" stroke-width="1" stroke-dasharray="3,3" />
<line x1="500" y1="110" x2="460" y2="110" stroke="#222" stroke-width="1" stroke-dasharray="3,3" />
<text x="470" y="150" font-size="11" font-family="monospace">(internal pull-up shown dashed)</text>

<text x="230" y="90" font-size="11" font-family="monospace" fill="#555">Sinking config: switch pulls</text>

<text x="230" y="105" font-size="11" font-family="monospace" fill="#555">input to 0V when actuated</text>

</svg>

Ladder-logic representation of the same input, once mapped to a PLC address (e.g., `I:0/0` or `%I0.0`):

```mermaid
flowchart LR
    A[Limit Switch LS1] -->|actuation| B[Discrete Input Module Terminal]
    B --> C[PLC Input Image Table Bit: I0.0]
    C --> D[Ladder Logic Rung: XIC I0.0]
    D --> E[Output Coil / Internal Bit]
```

### NO vs. NC Selection for Safety and Fault Tolerance

A critical design decision is whether to wire a limit switch as NO or NC, particularly for safety-related or fail-safe functions:

- **NC wiring for fail-safe monitoring:** If the switch, its wiring, or its actuator fails (wire break, connector pulls loose, actuator snaps off), the circuit opens — which the PLC or safety relay interprets identically to "not in safe position" or "fault," causing the system to de-energize. This is the standard approach for safety guard interlocks, emergency stop chains, and end-of-travel overtravel protection.
- **NO wiring:** Used where a wire break should not falsely signal an actuated state — appropriate for many non-critical position-sensing tasks (e.g., "part present at station") where fail-safe behavior is not a design requirement.

[Inference] The specific choice between NO and NC for a given machine safety function should follow the applicable machine safety standard (e.g., ISO 13849-1 or IEC 62061) and a documented risk assessment rather than convention alone, since regulatory requirements vary by industry and jurisdiction.

### Common Industrial Applications

- **Travel limits:** Detecting the extreme ends of linear actuator, conveyor, or gantry travel to stop motion (overtravel protection).
- **Home/reference position sensing:** Establishing a known reference point for homing sequences in motion control.
- **Door/guard interlocks:** Verifying a safety guard or enclosure door is closed before permitting machine operation.
- **Part presence/absence detection:** Confirming a workpiece is correctly seated in a fixture before a process step proceeds.
- **Sequencing feedback:** Confirming that a cylinder, clamp, or gripper has physically reached its commanded position, rather than assuming it based on command time alone.

### PLC Programming Pattern: Debounce and Filtering

Because snap-action mechanisms and mechanical contacts can still produce brief electrical transients (contact bounce, especially in older or worn switches), many PLC input modules apply input filtering (a configurable digital filter time, typically 1–20 ms) before the signal reaches the input image table. For applications with especially fast machine cycles or high-vibration environments, additional logic-level debounce (e.g., requiring the input to be stable for N consecutive scans) may be implemented in the program.

**Example (structured text debounce pattern):**



```
IF LimitSwitch_Raw THEN
    DebounceTimer(IN := TRUE, PT := T#10ms);
    IF DebounceTimer.Q THEN
        LimitSwitch_Confirmed := TRUE;
    END_IF;
ELSE
    DebounceTimer(IN := FALSE);
    LimitSwitch_Confirmed := FALSE;
END_IF;
```

### Failure Modes and Maintenance Considerations

- **Contact welding:** Under high inrush loads (e.g., switching a motor directly), contacts can weld shut, causing a stuck-actuated fault. Interposing relays or PLC-driven switching of higher loads mitigates this.
- **Mechanical wear:** Roller pins, springs, and pivot points wear over repeated cycles, gradually shifting the operate point and differential travel.
- **Actuator misalignment:** Physical shifting of the cam or striker relative to the switch changes the effective trip point, a common source of intermittent faults.
- **Contamination ingress:** In washdown or dusty environments, inadequate IP/NEMA rating allows contaminants to interfere with the internal mechanism.
- [Unverified] Manufacturer-quoted mechanical life figures (e.g., 10 million cycles) are typically derived from controlled laboratory testing and may not directly predict field life under combined vibration, temperature extremes, and contamination.

### Comparison with Proximity Sensors

| Aspect | Limit Switch (Mechanical) | Inductive/Capacitive Proximity Sensor |
| --- | --- | --- |
| Contact method | Physical contact required | Non-contact |
| Wear | Mechanical wear over time | No mechanical wear (solid-state) |
| Cost | Generally lower | Generally higher |
| Environmental tolerance | Robust to EMI, less to physical impact | Sensitive to target material/EMI, robust to physical impact |
| Switching speed | Limited by mechanical travel | Typically faster |
| Output type | Dry contact (relay-style) | Sourcing/sinking transistor output |

**Related Topics:**

- Inductive and Capacitive Proximity Sensors
- Photoelectric Sensors and Beam Types
- Discrete Input Module Wiring Conventions (Sinking vs. Sourcing)
- Machine Safety Interlocks and Category-Rated Safety Circuits
- PLC Input Filtering and Debounce Techniques
- Homing and Reference Point Establishment in Motion Control