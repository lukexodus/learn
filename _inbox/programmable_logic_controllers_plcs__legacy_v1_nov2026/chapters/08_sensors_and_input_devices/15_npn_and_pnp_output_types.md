## NPN and PNP Output Types

### Overview

**NPN** and **PNP** describe the transistor type used in the output stage of a solid-state (3-wire DC) sensor. The names come from the semiconductor structure of the output transistor (N-type/P-type/N-type versus P-type/N-type/P-type), but what matters to a PLC engineer is the **direction of current flow** through the load:

- **PNP output (sourcing)**: when active, the sensor connects the signal wire to the positive supply (+V). Current flows **out of** the sensor into the load, and the load returns to 0 V.
- **NPN output (sinking)**: when active, the sensor connects the signal wire to 0 V (common). Current flows **into** the sensor from the load, and the load is connected to +V.

Matching the sensor output type to the PLC input type is one of the most common wiring decisions in DC control systems. A mismatch usually results in an input that never turns on (or always reads on), and it is generally corrected by choosing the correct sensor or input module rather than adding components.

| Term | Current Direction at Output | Switches | Common Alternative Names |
| --- | --- | --- | --- |
| PNP | Sourcing (current flows out of the sensor) | +V to signal | Sourcing output, positive switching, high-side switch, P-switching |
| NPN | Sinking (current flows into the sensor) | 0 V to signal | Sinking output, negative switching, low-side switch, N-switching |

### Terminology: Sourcing vs Sinking

The words "sourcing" and "sinking" are defined from the point of view of the **device being described**, and they are a frequent source of confusion because the sensor and the PLC input have **opposite** conventions.

- A device **sources** current if conventional current flows out of its terminal.
- A device **sinks** current if conventional current flows into its terminal.

| Device | Type | Behavior |
| --- | --- | --- |
| PNP sensor output | Sourcing output | Supplies current to the PLC input |
| NPN sensor output | Sinking output | Draws current from the PLC input |
| PLC "sinking" input | Current flows into the input terminal and out through the module to 0 V | Pairs with PNP (sourcing) sensors |
| PLC "sourcing" input | Current flows out of the input terminal from the module's +V | Pairs with NPN (sinking) sensors |

**Rule of thumb**: a sourcing output must drive a sinking input, and a sinking output must drive a sourcing input. In other words, one side supplies the current and the other side receives it.

The same terminology applies to PLC **outputs**. A PLC sourcing (PNP) output switches +V to the load, while a PLC sinking (NPN) output switches the load to 0 V.

[Note: Some vendors label input modules by the sensor type they are intended for (for example "PNP input"), while others label them by the module's own current direction (for example "sinking input"). Always confirm with the module's wiring diagram.]

### Internal Circuit and Operation

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img">
<title>PNP and NPN Sensor Output Circuits (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">PNP and NPN Sensor Output Circuits (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="currentColor">
<text x="170" y="52" text-anchor="middle" font-weight="bold">PNP (sourcing) output</text>
<text x="550" y="52" text-anchor="middle" font-weight="bold">NPN (sinking) output</text>
</g>
<line x1="360" y1="40" x2="360" y2="390" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" />

<line x1="60" y1="80" x2="300" y2="80" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="360" x2="300" y2="360" stroke="currentColor" stroke-width="2" />
<text x="56" y="84" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">+V</text>
<text x="56" y="364" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0 V</text>
<rect x="90" y="140" width="100" height="120" rx="6" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="140" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Sensor</text>
<line x1="140" y1="80" x2="140" y2="140" stroke="currentColor" stroke-width="1.5" />
<line x1="140" y1="260" x2="140" y2="360" stroke="currentColor" stroke-width="1.5" />
<circle cx="140" cy="80" r="3" fill="currentColor" />
<circle cx="140" cy="360" r="3" fill="currentColor" />
<rect x="120" y="175" width="40" height="30" fill="#cfd8e8" stroke="#333" stroke-width="1.2" />
<text x="140" y="195" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111">PNP Q</text>
<line x1="190" y1="190" x2="250" y2="190" stroke="currentColor" stroke-width="1.5" />
<circle cx="250" cy="190" r="3" fill="currentColor" />
<text x="258" y="186" font-family="sans-serif" font-size="11" fill="currentColor">Signal</text>
<line x1="140" y1="205" x2="140" y2="215" stroke="currentColor" stroke-width="1.5" />
<rect x="236" y="250" width="28" height="60" fill="#e8e8e8" stroke="#333" stroke-width="1.2" />
<text x="270" y="284" font-family="sans-serif" font-size="11" fill="currentColor">Load / PLC input</text>
<line x1="250" y1="190" x2="250" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="250" y1="310" x2="250" y2="360" stroke="currentColor" stroke-width="1.5" />
<text x="200" y="125" font-family="sans-serif" font-size="11" fill="currentColor">Active: signal = +V</text>
<path d="M146 100 L146 130" fill="none" stroke="#c0392b" stroke-width="1.5" />
<text x="170" y="378" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Current flows OUT of sensor</text>

<line x1="420" y1="80" x2="660" y2="80" stroke="currentColor" stroke-width="2" />
<line x1="420" y1="360" x2="660" y2="360" stroke="currentColor" stroke-width="2" />
<text x="416" y="84" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">+V</text>
<text x="416" y="364" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0 V</text>
<rect x="450" y="140" width="100" height="120" rx="6" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="500" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Sensor</text>
<line x1="500" y1="80" x2="500" y2="140" stroke="currentColor" stroke-width="1.5" />
<line x1="500" y1="260" x2="500" y2="360" stroke="currentColor" stroke-width="1.5" />
<circle cx="500" cy="80" r="3" fill="currentColor" />
<circle cx="500" cy="360" r="3" fill="currentColor" />
<rect x="480" y="215" width="40" height="30" fill="#cfd8e8" stroke="#333" stroke-width="1.2" />
<text x="500" y="235" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111">NPN Q</text>
<line x1="550" y1="230" x2="610" y2="230" stroke="currentColor" stroke-width="1.5" />
<circle cx="610" cy="230" r="3" fill="currentColor" />
<text x="618" y="226" font-family="sans-serif" font-size="11" fill="currentColor">Signal</text>
<line x1="610" y1="80" x2="610" y2="140" stroke="currentColor" stroke-width="1.5" />
<rect x="596" y="140" width="28" height="60" fill="#e8e8e8" stroke="#333" stroke-width="1.2" />
<text x="560" y="130" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">Load / PLC input</text>
<line x1="610" y1="200" x2="610" y2="230" stroke="currentColor" stroke-width="1.5" />
<line x1="500" y1="245" x2="500" y2="255" stroke="currentColor" stroke-width="1.5" />
<text x="560" y="294" font-family="sans-serif" font-size="11" fill="currentColor">Active: signal = 0 V</text>
<text x="530" y="378" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Current flows INTO sensor</text>
</svg>

#### PNP Sensor Behavior

The PNP transistor sits between the positive supply and the output wire (high-side switching).

- **Off state**: the transistor is non-conducting. The output wire is essentially open (floating) or pulled slightly toward 0 V through the load. Only a small **leakage current** flows.
- **On state**: the transistor conducts. The output wire rises to approximately $V_{supply} - V_{sat}$, where the saturation voltage drop $V_{sat}$ is typically on the order of 1 to 2 V [datasheet-dependent].
- The load is connected **between the output and 0 V**.

#### NPN Sensor Behavior

The NPN transistor sits between the output wire and 0 V (low-side switching).

- **Off state**: the transistor is non-conducting; the output wire is pulled toward +V through the load (or floats). Only leakage current flows.
- **On state**: the transistor conducts. The output wire falls to approximately $V_{sat}$ (typically a volt or two above 0 V [datasheet-dependent]).
- The load is connected **between +V and the output**.

#### Voltage Levels at the Output

| Condition | PNP Output Voltage (to 0 V) | NPN Output Voltage (to 0 V) |
| --- | --- | --- |
| Active (on) | Near +V (approximately $V_{supply} - V_{sat}$) | Near 0 V (approximately $V_{sat}$) |
| Inactive (off) | Near 0 V (pulled low by the load) | Near +V (pulled high by the load or input pull-up) |

This is why PNP is often called **"active high"** and NPN **"active low"**. The logic level at the PLC input terminal is inverted relative to the "sensor detecting" state for NPN when viewed as a voltage, even though the PLC logic ultimately interprets current flow.

### Normally Open and Normally Closed Outputs

The NPN/PNP choice is independent of the **NO/NC** output logic.

| Output Logic | Meaning | Sensor Output When Target Detected |
| --- | --- | --- |
| NO (normally open, "light-on" or "dark-on" varies by type) | Output is **off** until the target is detected | Turns **on** |
| NC (normally closed) | Output is **on** until the target is detected | Turns **off** |

Sensors are named for four common combinations: **PNP-NO**, **PNP-NC**, **NPN-NO**, **NPN-NC**. Many sensors provide both complementary outputs (a "PNP-NO + NC" antivalent pair) or a selectable mode.

[Note: For fail-safe detection, an NC output (output on during normal operation) causes a broken wire or lost supply to appear as a "target detected" or "fault" condition. This is commonly used for safety-related and critical presence checks.]

### Wiring Colors and Connectors

Three-wire DC sensors typically follow IEC 60947-5-2 color conventions:

| Wire Color | Function |
| --- | --- |
| Brown | +V supply (commonly 10 to 30 VDC; 24 VDC nominal) |
| Blue | 0 V (common) |
| Black | Output (signal) |
| White | Secondary output or function wire (when present, for example complementary output or teach input) |

**M12 4-pin connector (A-coded) pin assignment**:

| Pin | Wire Color | Function |
| --- | --- | --- |
| 1 | Brown | +V |
| 2 | White | Secondary output / function |
| 3 | Blue | 0 V |
| 4 | Black | Primary output |

[Note: Color and pin assignments are conventions, not guarantees. Always verify against the sensor datasheet, especially for older sensors, non-European manufacturers, and 4-wire or 5-wire variants.]

Two-wire DC sensors (no separate supply/ground) are placed in series with the load and are polarity-sensitive in some designs. They are not described as NPN or PNP in the same way, though they leak current when off.

### Wiring to PLC Inputs

#### PNP Sensor to a Sinking Input

The PLC input module has its **common (COM)** connected to **0 V**. The sensor output supplies +V to the input terminal when active, and current flows through the input's internal opto-isolator LED and resistor to 0 V.

- Sensor brown to +24 V
- Sensor blue to 0 V (which is the PLC input COM)
- Sensor black to the PLC input terminal

```mermaid
flowchart LR
    P24["+24 V"] --> S1["PNP sensor (supply)"]
    S1 -->|"Black: output (switches +V)"| IN1["PLC input terminal"]
    IN1 --> OPT1["Input circuit (opto LED + resistor)"]
    OPT1 --> COM1["Input COM = 0 V"]
    COM1 --> N0["0 V rail"]
```

#### NPN Sensor to a Sourcing Input

The PLC input module has its **common (COM)** connected to **+24 V**. The sensor output pulls the input terminal toward 0 V when active, and current flows from COM through the input circuit and the sensor transistor to 0 V.

- Sensor brown to +24 V
- Sensor blue to 0 V
- Sensor black to the PLC input terminal
- PLC input COM to +24 V

```mermaid
flowchart LR
    P24b["+24 V"] --> COM2["Input COM = +24 V"]
    COM2 --> OPT2["Input circuit (opto LED + resistor)"]
    OPT2 --> IN2["PLC input terminal"]
    IN2 -->|"Black: output (switches to 0 V)"| S2["NPN sensor"]
    S2 --> N0b["0 V rail"]
```

#### Summary Matching Table

| Sensor Output | Required PLC Input Type | PLC Input COM Connection | Current Path |
| --- | --- | --- | --- |
| PNP (sourcing) | Sinking input | COM to 0 V | +V → sensor → input terminal → input circuit → COM (0 V) |
| NPN (sinking) | Sourcing input | COM to +V | +V (COM) → input circuit → input terminal → sensor → 0 V |

**Bipolar (universal) inputs**: Some PLC input modules accept either polarity, using bidirectional opto-couplers (or a configurable common). These allow both NPN and PNP sensors on the same module, though NPN and PNP sensors usually cannot be mixed on the **same common group** unless the module explicitly supports it. Always check the module's group wiring rules.

### Regional and Industry Conventions

| Region / Context | Typical Convention |
| --- | --- |
| Europe | PNP sensors with sinking (PNP-compatible) PLC inputs are predominant |
| North America | Mixed; PNP is common in newer equipment, NPN still found, particularly with some PLC families |
| Japan and parts of Asia | NPN (sinking sensor) with sourcing PLC inputs has long been common, though PNP is increasingly used |
| IO-Link and newer designs | Usually PNP switching mode (the C/Q line is push-pull capable) |

[Inference: The regional split is a historical tendency, not a rule. Many manufacturers sell both versions, and a project should be specified by the actual PLC input hardware rather than region.]

### Electrical Parameters to Check

| Parameter | Typical Meaning | Design Check |
| --- | --- | --- |
| Supply voltage range | Operating voltage (for example 10 to 30 VDC) | Compare with the control supply, including ripple and tolerance |
| Output current (load current) | Maximum continuous current the output can switch (commonly 100 to 200 mA, higher on some models) | Must exceed the PLC input current or relay coil load |
| Voltage drop ($V_{sat}$) | Voltage lost across the output transistor when on | Reduces the voltage available at the load |
| Leakage (residual) current | Current that flows when the output is off | Must be below the PLC input's off-state threshold |
| No-load supply current | Current drawn by the sensor itself | Add up all sensors for power supply sizing |
| Short-circuit protection | Output shuts off or limits current on overload | Check whether it auto-resets |
| Reverse polarity protection | Protects against swapped supply wires | Commonly provided |
| Switching frequency | Maximum output toggle rate | Compare with the process speed |
| Response time | Delay from target detection to output change | Add to PLC input filter time |

#### Voltage Available at the PLC Input

For a PNP sensor driving a 24 V sinking input, the voltage at the input terminal when active is:

$$V_{in} = V_{supply} - V_{sat}$$

**Example**: With $V_{supply} = 24$ V and $V_{sat} = 1.5$ V, $V_{in} = 22.5$ V. A typical 24 VDC input recognizes ON above approximately 11 to 15 V (IEC 61131-2 Type 1 specifies ON voltage from 15 V to 30 V; Type 3 from 11 V to 30 V), so the signal is comfortably recognized.

#### Input Current

The current through an input is determined by the input's internal resistance:

$$I_{in} = \frac{V_{in} - V_{LED}}{R_{in}} \approx \frac{V_{in}}{R_{in}}$$

**Example**: An input with an equivalent resistance of about 5.6 kΩ at 22.5 V draws:

$$I_{in} \approx \frac{22.5}{5600} \approx 4.0\ \text{mA}$$

This is far below a typical 100 mA sensor output rating, so each sensor can drive its input with large margin. When the sensor drives a relay or solenoid directly, the load current must be checked instead.

#### Leakage Current and Off-State Threshold

In the off state the sensor still draws or leaks a small current, usually a few microamps to well under 1 mA for 3-wire sensors, and more for 2-wire types. The PLC input must interpret this as OFF. IEC 61131-2 limits the off-state current of Type 1 and Type 3 digital inputs (Type 1 maximum approximately 1.5 mA; Type 3 maximum approximately 1.5 mA at an OFF voltage threshold of up to 5 V) [verify values against the PLC module datasheet].

If leakage exceeds the input's off threshold, the input may stick ON. A common remedy is a **bleeder (shunt) resistor** across the input to absorb the leakage:

$$R_{bleed} \le \frac{V_{off,max}}{I_{leak} - I_{off,max}}$$

where $V_{off,max}$ is the highest voltage the input must read as OFF, $I_{leak}$ is the sensor leakage, and $I_{off,max}$ is the input's maximum off-state current. This is mainly a 2-wire sensor concern.

**Example (2-wire sensor)**: Leakage 2 mA, input off threshold 5 V, input off-state current 0.5 mA:

$$R_{bleed} \le \frac{5}{0.002 - 0.0005} \approx 3.3\ \text{k}\Omega$$

A bleeder of about 2.7 kΩ gives margin, but its power dissipation at 24 V is $P = V^2/R = 24^2/2700 \approx 0.21$ W, so a 0.5 W resistor is appropriate. Bleeders also reduce the ON-state margin and add load, so confirm with the datasheet and test.

### PLC Output Types: Sourcing and Sinking Outputs

The same terminology governs PLC transistor outputs:

| PLC Output | Switches | Load Connection | Notes |
| --- | --- | --- | --- |
| Sourcing (PNP) transistor | +V to the load | Load between output terminal and 0 V | Common in European and many modern designs |
| Sinking (NPN) transistor | Load to 0 V | Load between +V and output terminal | Common on some compact PLCs |
| Relay | Dry contact | Any polarity, AC or DC | Slower, mechanical wear |
| Triac | AC load switching | AC only | Not for DC |

A PNP PLC output can directly drive a PNP-style input on another device or a load referenced to 0 V. An NPN PLC output can drive loads referenced to +V, such as a sinking-type interface or a relay coil connected to +24 V.

**Interfacing PLC outputs to devices that expect the opposite type**: an interposing relay (with a coil suited to the PLC output type) provides isolation and polarity conversion for a driven device that expects a different signal polarity.

### Mixing NPN and PNP Devices

Problems appear when the sensors and the PLC input module do not agree, or when a project mixes types.

| Situation | Result | Remedy |
| --- | --- | --- |
| NPN sensor into a sinking input (COM to 0 V) | Input never turns on: the sensor can only pull to 0 V, which the input already sees | Use a PNP sensor, or a sourcing/bipolar input |
| PNP sensor into a sourcing input (COM to +V) | Input never turns on: the sensor can only supply +V, which the input already has | Use an NPN sensor, or a sinking/bipolar input |
| NPN sensor into a sinking input with a pull-down and external logic | May produce inverted or ambiguous logic | Do not rely on workarounds in new designs |
| NPN and PNP sensors on the same common group | Impossible to satisfy both with one common | Use separate groups, or a bipolar module |

**Compatibility tools**:

1. **Interposing relay**: the sensor output drives a relay coil (an NPN sensor sinks the coil current to 0 V; a PNP sensor sources it), and the relay's dry contact connects to the PLC input in any polarity. This adds isolation but adds delay, cost, and mechanical wear.
2. **Signal converter / level inverter**: electronic modules convert NPN to PNP (and vice versa) with fast response.
3. **Bipolar input cards** or modules with configurable common groups.
4. **Sensors with selectable output**: many modern photoelectric and proximity sensors, and IO-Link sensors, offer a configurable output type.

[Note: Do not "force" a mismatched device by wiring a resistor from the input to the opposite rail without verifying the full current path, voltage levels, and off-state margins. It can produce marginal or inverted operation and is generally avoided in professional designs.]

### Comparison: NPN vs PNP

| Aspect | PNP (Sourcing) | NPN (Sinking) |
| --- | --- | --- |
| Output switches | +V (high side) | 0 V (low side) |
| Active output voltage | Near +V | Near 0 V |
| Load connection | Output to 0 V | +V to output |
| Pairs with PLC input | Sinking (COM to 0 V) | Sourcing (COM to +V) |
| Short to 0 V on output wire | Output overload (protected types shut off) | Output reads as "active" (looks like a trigger) |
| Short to +V on output wire | Reads as "active" (looks like a trigger) | Output overload (protected types shut off) |
| Accidental contact between output wire and ground (chassis) | Output sees a short (no false trigger) | Can produce a false "on" |
| Typical usage | Europe, IO-Link, most newer designs | Legacy and some Asian designs |

#### Fault Behavior and Safety Considerations

The difference in fault behavior is a major reason many standards and designs prefer PNP.

- A **PNP output wire** that accidentally touches the grounded machine frame or 0 V simply shorts a low-impedance signal that was already low. The input remains OFF, so the fault does not produce a false trigger.
- An **NPN output wire** that touches grounded metal looks identical to an active output, so the PLC input turns ON. A chafed cable in a grounded system can therefore create a spurious "target detected" signal.
- In a 24 V system where one side of the supply is grounded (the 0 V rail is bonded to earth), PNP-type wiring is generally considered more robust against single ground faults of the signal wire.

[Note: This is a general engineering consideration. Safety functions must follow the applicable functional safety standards and use certified safety devices with proper diagnostics, rather than relying on NPN/PNP choice.]

### Testing and Diagnostics

| Check | Method | Expected Result |
| --- | --- | --- |
| Identify sensor type | Read the datasheet and connection diagram | PNP or NPN marked on the label |
| Supply | Measure between brown and blue with a multimeter | Within the supply range (for example 24 VDC) |
| PNP output (active) | Measure black to blue (0 V) | Approximately $V_{supply} - V_{sat}$ with a load connected |
| NPN output (active) | Measure black to blue (0 V) | Near 0 V (approximately $V_{sat}$) with a load or pull-up |
| PNP output (inactive) | Measure black to blue | Near 0 V with a load, or floating without a load |
| NPN output (inactive) | Measure black to blue | Near +V with a load/pull-up, or floating without one |
| Current | Meter in series on the signal wire (or clamp meter where applicable) | A few mA for an input; matches load for a direct load |
| Indicator | Check the sensor LED and the PLC input LED | Both change state together |

**Floating outputs**: a transistor output with no load connected can read an indeterminate voltage in the off state, because the output is open. Always test **with the actual PLC input (or an equivalent load) connected** to get a valid reading. A high-impedance multimeter on an unloaded NPN or PNP output can show misleading values.

**Quick identification without a datasheet**:

1. Power the sensor on its supply wires and wire a small load (for example a 2.2 kΩ resistor).
2. Connect the resistor from the output wire to **0 V** and trigger the sensor. If the load current flows (voltage appears across the resistor), the output is **PNP**.
3. Reconnect the resistor from the output wire to **+V** and trigger. If the load current flows, the output is **NPN**.
4. Confirm using the sensor's current rating; do not exceed it.

[Note: This test is for bench diagnostics with a resistor load well within the sensor's rated output current. A datasheet is the preferred source.]

### Structured Text: Input Debounce and Polarity Handling

PLC logic normally sees a Boolean ON when current flows through the input, independent of sensor type, so the program rarely needs to change for NPN versus PNP. However, when a sensor is **NC** (output on during normal operation), the program must interpret signals accordingly, and wire-break detection benefits from this.

The following function block interprets a sensor input given its output logic, filters contact noise, and detects a possible wire break for an NC-type (fail-safe) sensor.

```iecst
FUNCTION_BLOCK FB_DigitalSensor
VAR_INPUT
    RawInput     : BOOL;            // Value read from the PLC input
    NormallyClosed : BOOL;          // TRUE if the sensor output is ON in its normal (idle) state
    OnDelay      : TIME := T#5ms;   // Debounce before a detection is accepted
    OffDelay     : TIME := T#5ms;   // Debounce before a release is accepted
END_VAR
VAR_OUTPUT
    Detected     : BOOL;            // TRUE when the target is detected (logic-corrected)
    FaultActive  : BOOL;            // TRUE when the signal indicates a probable fault
END_VAR
VAR
    Logical      : BOOL;            // Input after NC inversion
    tonDetect    : TON;
    tofRelease   : TOF;
END_VAR

// Normalize: NO sensor -> Logical = Raw; NC sensor -> Logical = NOT Raw
IF NormallyClosed THEN
    Logical := NOT RawInput;
ELSE
    Logical := RawInput;
END_IF;

// Asymmetric debounce: delay turn-on, delay turn-off
tonDetect(IN := Logical, PT := OnDelay);
tofRelease(IN := tonDetect.Q, PT := OffDelay);
Detected := tofRelease.Q;

// For NC (fail-safe) sensors, a long-lasting "detected" state can also be
// caused by a broken wire or lost supply. Flag it for the operator or sequence.
FaultActive := NormallyClosed AND Detected;
END_FUNCTION_BLOCK
```

[Behavior note: `FaultActive` for an NC sensor is a simple illustration. In a real machine, a "detected" condition is normal during operation, so a fault decision should use context (for example, the part should have been present or absent at a known sequence step) rather than the raw state alone.]

#### Cylinder Position Example with Mixed Polarity Handling

```iecst
PROGRAM PRG_CylinderSensors
VAR
    sRetracted : FB_DigitalSensor;    // PNP-NO magnetic sensor on retract end
    sExtended  : FB_DigitalSensor;    // PNP-NC (fail-safe) sensor on extend end
    RetractedIn : BOOL;               // Mapped from %IX0.0
    ExtendedIn  : BOOL;               // Mapped from %IX0.1
    IsRetracted : BOOL;
    IsExtended  : BOOL;
    PositionFault : BOOL;
END_VAR

sRetracted(RawInput := RetractedIn, NormallyClosed := FALSE);
sExtended(RawInput := ExtendedIn,  NormallyClosed := TRUE);

IsRetracted := sRetracted.Detected;
IsExtended  := sExtended.Detected;

// Both end sensors active is physically impossible
PositionFault := IsRetracted AND IsExtended;
END_PROGRAM
```

**Output** (illustrative truth table for the two example sensors, shown as raw PLC input values):

| Cylinder State | RetractedIn (PNP-NO) | ExtendedIn (PNP-NC) | IsRetracted | IsExtended |
| --- | --- | --- | --- | --- |
| Fully retracted | 1 | 1 | TRUE | FALSE |
| Mid-stroke | 0 | 1 | FALSE | FALSE |
| Fully extended | 0 | 0 | FALSE | TRUE |
| Extended-sensor wire broken (any position) | any | 0 | depends | TRUE (false detection, caught by sequence check) |

The last row illustrates that an NC sensor does not eliminate the need for plausibility logic: a wire break on an NC sensor appears as a detection, which a sequence supervisor should treat as a fault when it is not expected.

### Installation Guidelines

- **Match the type to the input before ordering**: check the PLC input module datasheet and wiring diagram, not just the module family name.
- **Standardize on one type per project** wherever possible, which simplifies spares, documentation, and maintenance.
- **Label wires and drawings** with the output type. Note both the sensor type and the PLC input group common.
- **Keep sensor cables separate** from motor and VFD power cables and use shielded cable in noisy environments.
- **Check total current** from the 24 V supply: sum the sensor no-load currents plus any directly driven loads, and add margin.
- **Provide fusing or protection** on sensor supply groups according to the power supply and the cable ratings.
- **Observe the maximum cable length** and voltage drop for long runs, which can reduce the voltage at the sensor and at the input.
- **Do not parallel outputs** of sensors together unless the datasheet explicitly allows it. Two PNP outputs wired together can feed current back into each other's output stage, and the combined logic is not an OR/AND in a controlled way. Use PLC logic or approved wired-logic modules instead.
- **Inductive loads** (relay coils, solenoids) driven directly from a transistor output need a flyback (freewheeling) diode, unless the sensor or output already includes one.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Input never turns ON | Sensor type and PLC input type mismatched; no supply; wrong common connection | Verify NPN/PNP vs sinking/sourcing; measure supply; check COM |
| Input always ON | Output type mismatch combined with floating or leakage; short to supply; NC logic; excessive leakage | Disconnect the sensor and check the input; verify NO/NC; measure leakage |
| Input flickers or chatters | Marginal supply voltage, poor connection, EMI, target at the edge of range, input filter too short | Check supply under load, tighten terminals, check shielding, adjust sensor position and input filter |
| Signal appears inverted | NO/NC set incorrectly; logic inverted in program | Review the sensor output setting and the PLC logic |
| One sensor works, a similar one does not | Different output type on the same group; wrong wiring color | Compare datasheets and verify wire function with a meter |
| Sensor overheats or output shuts off | Load current above the rating; short on the output | Measure load current; check wiring and load for a short |
| False triggers on NPN circuits | Output wire touching a grounded surface; induced noise | Inspect cable insulation and routing; consider PNP replacement |
| Voltage at the input is too low when active | Excess $V_{sat}$ drop, supply sag, long cable | Measure at the input terminal; check supply and cable gauge |
| Intermittent behavior after replacing a sensor | Replacement is a different type (NPN vs PNP) or has a different NO/NC logic | Compare part numbers and output designations |

### Selection Checklist

1. **Identify the PLC input type**: sinking, sourcing, or bipolar, and the common-group arrangement.
2. **Choose the matching sensor output**: PNP for sinking inputs, NPN for sourcing inputs.
3. **Choose NO or NC** based on process and fail-safe needs (or a complementary output).
4. **Check electrical ratings**: supply range, output current, voltage drop, leakage, and switching frequency.
5. **Check protection features**: short-circuit, reverse polarity, overload, and inductive load handling.
6. **Check connector and wire colors**: M8 or M12 pin-outs and cable length.
7. **Document the decision**: record sensor type, input module group, and any converter or interposing devices.
8. **Plan spares**: stock the same output type to avoid wrong-type replacements.

**Key Points**

- **PNP** outputs **source** current (switch +V to the signal); **NPN** outputs **sink** current (switch the signal to 0 V).
- A sourcing output must connect to a sinking input and a sinking output must connect to a sourcing input.
- PNP sensors pair with PLC inputs whose common is **0 V**; NPN sensors pair with PLC inputs whose common is **+V**.
- NPN/PNP (current direction) is independent of NO/NC (logic state); both must be selected and documented.
- A PNP sensor with a wire short to 0 V or grounded chassis does not create a false "on" signal, which is one reason PNP is widely preferred in grounded 0 V systems.
- Check sensor **leakage current**, **voltage drop**, and **load current** against the PLC input specifications and the output rating.
- Mismatched devices can be accommodated with bipolar input modules, interposing relays, or signal converters, but standardizing on one type is the cleaner approach.
- The PLC program normally does not change between NPN and PNP; it handles NO/NC logic, debouncing, and plausibility checks.
- Always verify wire colors, pin assignments, and polarity against the manufacturer's datasheet. Behavior can vary by model and by PLC input module.

**Related Topics**

- Sinking and sourcing PLC digital inputs and common-group wiring
- PLC transistor, relay, and triac output types
- Two-wire and three-wire sensor connections
- Inductive, capacitive, and photoelectric sensor selection
- IO-Link output modes (push-pull, PNP, NPN) and sensor parameterization
- IEC 61131-2 input types (Type 1, 2, and 3) and thresholds
- Interposing relays, signal converters, and level shifting
- NAMUR and intrinsically safe sensor interfaces
- Grounding, shielding, and fault behavior in 24 VDC control systems
- Functional safety sensors and OSSD outputs