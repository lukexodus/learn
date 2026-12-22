## Two Wire, Three Wire, and Four Wire Sensors

### Overview

The **wire count** of a sensor describes how many conductors connect the device to the control system and, more importantly, how the sensor is powered and how it delivers its signal. For PLC work the wire count determines:

- How the sensor is wired relative to its load (the PLC input)
- Whether the sensor has its own supply connections or "borrows" power through the load
- The size of **residual (leakage) current** and **voltage drop**, which can cause false inputs
- Whether the sensor offers complementary or multiple outputs
- The wiring effort, connector type, and cost

| Wire Count | Power Method | Output Signal | Typical Devices |
| --- | --- | --- | --- |
| 2-wire | Powered through the load (sensor in series with the load) | Change in current through the loop | Reed switches, mechanical limit switches, 2-wire proximity/photoelectric sensors, NAMUR sensors |
| 3-wire | Dedicated +V and 0 V, separate output | Output switched to +V (PNP) or 0 V (NPN) | Most inductive, capacitive, photoelectric, and magnetic DC sensors |
| 4-wire | Dedicated +V and 0 V, plus two signal or function wires | Complementary outputs, two independent outputs, teach/sync input, or analog + switching | Photoelectric sensors with NO + NC, IO-Link sensors, sensors with teach lines |
| 5-wire | Four-wire functions plus one extra | Additional output, input, or shield/earth | Multi-function sensors, relay-output sensors |

The wire count is related to, but independent of, the NPN/PNP output polarity and the NO/NC output logic. A complete sensor description needs all three attributes, for example "3-wire PNP NO".

### Two-Wire Sensors

#### Principle of Operation

A two-wire DC or AC/DC sensor has only two terminals. It has no dedicated connection to the supply common, so it **must be wired in series with the load**. The sensor's internal electronics are powered by a small current that flows through the sensor even when the output is off. This is the **residual (leakage) current**. When the sensor switches on, it acts like a closed switch with a small **voltage drop**, and the load receives nearly the full supply.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>Two-Wire Sensor in Series with Load (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Two-Wire Sensor in Series with Load (svg_diagram)</text>
<line x1="80" y1="70" x2="560" y2="70" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="250" x2="560" y2="250" stroke="currentColor" stroke-width="2" />
<text x="74" y="74" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">+V</text>
<text x="74" y="254" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0 V</text>
<line x1="200" y1="70" x2="200" y2="110" stroke="currentColor" stroke-width="1.5" />
<rect x="165" y="110" width="70" height="60" rx="5" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="200" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">2-wire</text>
<text x="200" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">sensor</text>
<line x1="200" y1="170" x2="200" y2="190" stroke="currentColor" stroke-width="1.5" />
<line x1="200" y1="190" x2="400" y2="190" stroke="currentColor" stroke-width="1.5" />
<line x1="400" y1="190" x2="400" y2="200" stroke="currentColor" stroke-width="1.5" />
<rect x="380" y="200" width="40" height="30" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<text x="440" y="220" font-family="sans-serif" font-size="12" fill="currentColor">Load / PLC input</text>
<line x1="400" y1="230" x2="400" y2="250" stroke="currentColor" stroke-width="1.5" />
<circle cx="200" cy="70" r="3" fill="currentColor" />
<circle cx="400" cy="250" r="3" fill="currentColor" />
<text x="215" y="188" font-family="sans-serif" font-size="11" fill="currentColor" />
<text x="320" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Current always flows through the sensor: leakage when off, load current when on</text>
</svg>

#### Operating States

| State | Current in Loop | Voltage Across Sensor | Voltage Across Load |
| --- | --- | --- | --- |
| Off (non-conducting) | Residual current $I_r$ (typically 0.5 to 3 mA, up to a few mA on some AC types) [datasheet-dependent] | Nearly the full supply | $I_r \times R_{load}$ (small) |
| On (conducting) | Load current $I_L$ | Voltage drop $V_d$ (typically 3 to 8 V for DC types, higher for some AC types) [datasheet-dependent] | $V_{supply} - V_d$ |

The load must therefore satisfy two conditions simultaneously:

1. **Minimum load current**: the on-state current must exceed the sensor's minimum load current $I_{min}$ (typically a few mA) so the sensor stays properly latched on and its electronics remain powered.
2. **Maximum off-state voltage**: the residual current must not produce a voltage across the load that is interpreted as ON.

$$I_{min} \le I_L \le I_{max}$$



$$V_{load,off} = I_r \cdot R_{load} < V_{off,max}$$

where $V_{off,max}$ is the highest voltage the PLC input still treats as OFF.

#### Available Voltage at the Load

$$V_{load,on} = V_{supply} - V_d$$

**Example**: A DC 2-wire sensor with $V_d = 6$ V on a 24 V supply leaves $24 - 6 = 18$ V at the PLC input. A Type 1 input (ON threshold 15 V) is satisfied with 3 V of margin, but with a supply sag to 20 V the load sees 14 V and the input may not recognize ON. This reduced margin is why supply tolerance matters more for 2-wire sensors.

#### Residual Current and Bleeder Resistors

If the residual current is higher than the PLC input's maximum off-state current, or produces a voltage across the input resistance above its OFF threshold, the input may remain ON permanently. A **bleeder (shunt) resistor** wired in parallel with the input diverts part of the leakage.

For an input of resistance $R_{in}$, the voltage developed by residual current $I_r$ across the parallel combination of $R_{in}$ and $R_b$ is:

$$V_{off} = I_r \cdot \frac{R_{in} R_b}{R_{in} + R_b}$$

To keep $V_{off}$ below the OFF threshold $V_{off,max}$, solve for the parallel resistance:

$$R_{par} \le \frac{V_{off,max}}{I_r}, \qquad R_b = \frac{R_{par} R_{in}}{R_{in} - R_{par}}$$

**Example**: $I_r = 2$ mA, $V_{off,max} = 5$ V, $R_{in} = 5.6\ \text{k}\Omega$:

$$R_{par} \le \frac{5}{0.002} = 2.5\ \text{k}\Omega$$



$$R_b = \frac{2500 \times 5600}{5600 - 2500} \approx 4.5\ \text{k}\Omega$$

A standard 3.9 kΩ resistor (a value below the calculated limit) gives margin. Check the power dissipation at the supply voltage:

$$P = \frac{V^2}{R_b} = \frac{24^2}{3900} \approx 0.15\ \text{W}$$

A 0.5 W resistor is suitable. The bleeder also draws current when the sensor is ON, and it lowers the load resistance seen by the sensor, so verify that:

- The on-state load current (input current plus bleeder current) is within the sensor's maximum current rating.
- The voltage at the input in the ON state still exceeds the ON threshold.

[Note: Some PLC input modules are designed specifically for 2-wire sensors and have a lower OFF threshold current or an internal bleeder. Check the module datasheet before adding external resistors.]

#### Two-Wire Wiring Variants

| Variant | Supply | Load Connection | Notes |
| --- | --- | --- | --- |
| 2-wire DC | 10 to 30 VDC | In series; load to 0 V (or to +V, depending on module type) | Often polarity-insensitive (bridge rectifier) on modern types, but not guaranteed |
| 2-wire AC | 20 to 250 VAC | In series with the AC load | Higher leakage and minimum load current |
| 2-wire AC/DC | Both AC and DC | In series | Universal, most tolerant to supply type |
| NAMUR (EN 60947-5-6) | 8.2 VDC nominal | Via isolating amplifier | Current changes between about 1 mA and 3 mA (see below) |

**Polarity**: some 2-wire DC sensors are polarity-protected through an internal rectifier and work in either connection direction; others need correct polarity. Verify with the datasheet.

#### NAMUR Sensors

NAMUR sensors are a special 2-wire family used in hazardous areas. They have no output transistor. Their **current** changes with target state, and an external isolating switch amplifier (with intrinsically safe barriers) evaluates it.

| Condition | Typical Loop Current |
| --- | --- |
| Target absent (for many inductive types) | Approximately 2.2 to 3 mA... (standard high current state) |
| Target present | Approximately 1 mA or below |
| Open circuit (wire break) | Below approximately 0.1 mA |
| Short circuit | Above approximately 6 mA |

[Note: Exact current thresholds are defined in EN 60947-5-6 (IEC 60947-5-6): current at or below 1.2 mA is the low state and at or above 2.1 mA is the high state. For inductive NAMUR sensors, the current is high (above 2.1 mA) when the target is absent and low (below 1.2 mA) when the target is present. Verify polarity of the logic against the specific sensor and amplifier.]

Wire-break and short-circuit detection is a major advantage of NAMUR: the amplifier can distinguish a fault from a valid state because the open and short conditions fall outside the 1.2 to 2.1 mA switching band.

#### Advantages and Limitations of 2-Wire Sensors

| Advantages | Limitations |
| --- | --- |
| Fewest conductors and simplest wiring | Residual current can hold inputs ON |
| Direct replacement for mechanical contacts | Voltage drop reduces the voltage at the load |
| Compatible with AC and DC (some models) | Minimum load current required |
| NAMUR types provide line monitoring | Lower switching frequency and slower response on many types |
| Lower connector cost (M8 3-pin or M12 4-pin with unused contacts) | Poorly suited to high-impedance or very low-current inputs |
| Easy to retrofit into existing 2-wire circuits | Generally cannot supply additional functions (teach, diagnostics) |

### Three-Wire Sensors

#### Principle of Operation

A 3-wire DC sensor has dedicated connections for **supply (+V)**, **common (0 V)**, and **output (signal)**. The internal circuit is powered directly from the supply wires, and the output transistor switches the signal wire independently of the sensor's own supply current. The load is **not in the sensor's power path**, so the sensor remains fully powered whether the output is ON or OFF.

The output stage is either **PNP** (switches +V to the signal wire) or **NPN** (switches 0 V to the signal wire). See the NPN/PNP polarity description for the PLC input pairing rules (PNP pairs with a sinking input; NPN pairs with a sourcing input).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img">
<title>Three-Wire PNP Sensor Wiring (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Three-Wire PNP Sensor Wiring (svg_diagram)</text>
<line x1="80" y1="70" x2="560" y2="70" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="280" x2="560" y2="280" stroke="currentColor" stroke-width="2" />
<text x="74" y="74" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">+24 V</text>
<text x="74" y="284" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0 V</text>
<rect x="150" y="120" width="120" height="100" rx="6" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="210" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">3-wire PNP</text>
<text x="210" y="161" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">sensor</text>
<line x1="190" y1="70" x2="190" y2="120" stroke="currentColor" stroke-width="1.5" />
<text x="196" y="100" font-family="sans-serif" font-size="11" fill="currentColor">Brown (+V)</text>
<line x1="190" y1="220" x2="190" y2="280" stroke="currentColor" stroke-width="1.5" />
<text x="196" y="252" font-family="sans-serif" font-size="11" fill="currentColor">Blue (0 V)</text>
<line x1="270" y1="170" x2="400" y2="170" stroke="currentColor" stroke-width="1.5" />
<text x="305" y="164" font-family="sans-serif" font-size="11" fill="currentColor">Black (out)</text>
<rect x="400" y="150" width="90" height="40" rx="4" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<text x="445" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">PLC input</text>
<line x1="445" y1="190" x2="445" y2="280" stroke="currentColor" stroke-width="1.5" />
<circle cx="190" cy="70" r="3" fill="currentColor" />
<circle cx="190" cy="280" r="3" fill="currentColor" />
<circle cx="445" cy="280" r="3" fill="currentColor" />
</svg>

#### Characteristics

| Parameter | Typical Value [datasheet-dependent] | Notes |
| --- | --- | --- |
| Supply voltage | 10 to 30 VDC (24 VDC nominal) | Observe ripple limits |
| Output current | 100 to 200 mA (higher for some types) | Sufficient for PLC inputs, small relays, indicator lamps |
| Output voltage drop $V_{sat}$ | Less than 2 V | Much smaller than in 2-wire sensors |
| Residual (leakage) current | Less than 10 to 100 µA | Rarely a problem at PLC inputs |
| No-load supply current | 5 to 20 mA | Counts toward the 24 V supply budget |
| Switching frequency | From tens of Hz up to several kHz | Dependent on technology |
| Protections | Reverse polarity, short circuit, overload (often with auto-reset) | Very common |

#### Why 3-Wire Is the Industrial Default

- The sensor is powered independently of the load, so switching performance does not depend on load current.
- A voltage drop of around 1 V or less leaves the input voltage near the full supply, preserving noise margin.
- Leakage is negligible, avoiding the "stuck ON" problem.
- High switching frequency and short response times are possible.
- Output short-circuit and overload protection can be built in.

The cost is one extra conductor and sensors that cannot directly replace a 2-wire sensor in an existing series loop without rewiring.

#### Three-Wire Colors and Connectors

| Wire Color | Function |
| --- | --- |
| Brown | +V |
| Blue | 0 V |
| Black | Output |

M8 3-pin connector: pin 1 brown (+V), pin 3 blue (0 V), pin 4 black (output). M12 4-pin connector: pin 1 brown (+V), pin 3 blue (0 V), pin 4 black (output), pin 2 unused (white if present). [Verify against the datasheet. Colors and pinouts are conventions per IEC 60947-5-2 and EN 50044/50130, not guarantees.]

### Four-Wire Sensors

#### Principle of Operation

A 4-wire sensor extends the 3-wire arrangement with a **fourth conductor** (typically white) that provides an additional function. There is no single standard meaning: the function depends on the sensor family.

| Fourth-Wire Function | Description | Typical Use |
| --- | --- | --- |
| **Complementary (antivalent) output** | A second output that is always the opposite state of the main output (NO + NC pair) | Position feedback with line monitoring, redundant logic, a fail-safe NC path |
| **Second independent output** | A separate switching point | Two-threshold sensors (for example near/far or min/max level) |
| **Teach / external input** | Input from the PLC to teach a target, switch a mode, or disable the sensor | Photoelectric sensors with remote teach, laser disable, external trigger |
| **Synchronization input** | Prevents mutual interference among adjacent sensors | Ultrasonic and some inductive arrays |
| **Analog output** | 0-10 V or 4-20 mA proportional output alongside a switching output | Sensors with both distance value and limit switch |
| **IO-Link communication (C/Q)** | Digital communication on pin 4, with a switching or data mode | Parameterizable and diagnostic sensors |

The most commonly cited 4-wire layout is the **PNP complementary pair**: black = NO output, white = NC output, brown = +V, blue = 0 V.

#### Four-Wire Complementary Output Wiring

Both outputs share the same type (PNP or NPN) and are switched in opposition. When the target is detected, the NO output is ON and the NC output is OFF; with no target, the reverse is true.

```mermaid
flowchart LR
    V["+24 V"] -->|"Brown"| S["4-wire PNP sensor"]
    S -->|"Black: NO output"| I1["PLC input A"]
    S -->|"White: NC output"| I2["PLC input B"]
    S -->|"Blue"| Z["0 V"]
    I1 --> Z
    I2 --> Z
```

**Logic table**:

| Target State | Black (NO) | White (NC) |
| --- | --- | --- |
| Not detected | OFF | ON |
| Detected | ON | OFF |

Wiring both outputs into two PLC inputs allows the program to verify that they are always **opposite**. If both are ON or both are OFF, a wire break, short, sensor failure, or timing fault has occurred. This is a simple diagnostic that does not require a safety-rated sensor but improves reliability.

[Note: A complementary pair improves detection of common single faults but does not by itself make the arrangement a certified safety function. Safety applications require sensors and architectures certified to the relevant standard (for example IEC 61508 and ISO 13849-1).]

#### Four-Wire Sensor with Teach Input

The white wire is a PLC output to the sensor. Pulsing it (or holding it at +V or 0 V for a defined time, depending on the model) starts a teach procedure so the PLC can re-teach switching thresholds remotely for each product recipe.

| Use of the Teach Line | Example Behavior [vendor-specific] |
| --- | --- |
| Teach in on rising edge | Hold the line high for a time to learn the current target position |
| Lock operation | Hold the line high continuously to disable the local buttons |
| External trigger | Pulse the line to trigger a measurement |

Always read the manual for the specific pulse duration and logic level definitions.

#### Four-Wire Analog Plus Switching Output

A sensor may provide a switching output (PNP/NPN) and an analog output (0 to 10 V or 4 to 20 mA) together. In this case, the analog output must be wired to an analog input, and the analog return may share the 0 V wire or have its own ground reference. Check whether the 0 V is common to the switching output, to avoid ground loops.

#### Four-Wire and IO-Link

In **IO-Link** operation, the black wire (pin 4) becomes the **C/Q** line carrying digital communication (COM1, COM2, COM3 speeds) in addition to a standard I/O (SIO) switching mode. Pin 2 (white) may be a second digital input/output or an analog output on some devices. In SIO mode, an IO-Link sensor behaves like a standard 3-wire PNP sensor. IO-Link is covered in its own topic and is shown here only to explain the fourth conductor's role.

### Five-Wire Sensors and Relay Outputs

Some sensors use five conductors, for example a 4-wire sensor plus a shield or earth wire, or sensors with **relay output** contacts. In relay output devices:

- Supply wires power the electronics (AC, DC, or universal).
- The output is a **dry changeover contact** (COM, NO, NC), isolated from the supply, so it can switch AC or DC loads of either polarity.
- Contact ratings, electrical life, and a minimum switching current apply, and a relay is slower than a transistor.

Relay-output sensors are used where voltage levels differ, where AC loads are switched directly, or where galvanic isolation is required.

### Comparison

| Aspect | 2-Wire | 3-Wire | 4-Wire |
| --- | --- | --- | --- |
| Conductors | 2 | 3 | 4 |
| Power supply path | Through the load | Separate supply wires | Separate supply wires |
| Load position | In series with the sensor | Between output and common (or supply) | Between each output and common |
| Voltage drop when ON | 3 to 8 V typical (DC) | Typically 1 to 2 V or less | Typically 1 to 2 V or less |
| Leakage when OFF | 0.5 to several mA | Typically under 0.1 mA | Typically under 0.1 mA |
| Minimum load current | Yes (a few mA) | Not required | Not required |
| AC operation | Available (AC and AC/DC types) | DC only for most; relay/AC versions exist | DC (most), AC on special types |
| Extra functions | None (except NAMUR) | Single output | Complementary output, teach, analog, IO-Link |
| Fault diagnostics | Limited (NAMUR is best) | Limited | Better with complementary outputs or IO-Link |
| Typical frequency | Low to medium | Medium to high | Medium to high |
| NPN/PNP selection | Not applicable in the usual sense | Required | Required (both outputs usually same type) |

### Selection Guidance

```mermaid
flowchart TD
    A["Select sensor wiring type"] --> B{"AC supply or direct series replacement of a contact?"}
    B -->|"Yes"| C["2-wire AC or AC/DC sensor"]
    B -->|"No"| D{"Hazardous area (intrinsically safe loop)?"}
    D -->|"Yes"| E["NAMUR 2-wire with isolating amplifier"]
    D -->|"No"| F{"Need extra outputs, teach, analog, or IO-Link?"}
    F -->|"Yes"| G["4-wire (or 5-wire) sensor"]
    F -->|"No"| H["3-wire DC sensor (PNP or NPN)"]
    C --> I["Check residual current and minimum load current"]
    G --> J["Check function of each wire in the datasheet"]
    H --> K["Match PNP or NPN to PLC input"]
```

**Selection criteria**:

1. **Supply and load type**: AC systems and direct replacement of mechanical switches favor 2-wire; modern 24 VDC PLC systems favor 3-wire.
2. **PLC input characteristics**: confirm the input threshold voltages and off-state current against the sensor's residual current and voltage drop.
3. **Required performance**: frequency, response time, and accuracy are better with 3-wire and 4-wire sensors.
4. **Diagnostics and flexibility**: choose a 4-wire complementary-output or IO-Link sensor when line monitoring, recipe changes, or parameter backup are needed.
5. **Environment**: hazardous locations may require NAMUR or certified intrinsically safe devices.
6. **Cost and standardization**: use one wire configuration and output type wherever possible to limit spare part variety.

### Wiring Multiple Two-Wire Sensors

#### Series Connection (AND Logic)

Two 2-wire sensors can be wired in series with one load to form an AND function, but the voltage drops add:

$$V_{load} = V_{supply} - (V_{d1} + V_{d2})$$

With $V_d = 6$ V each at 24 V, the load receives only 12 V, which is typically too low for a 24 V PLC input. The residual currents do not add (the same current flows through both), but the minimum load current must still be met. Series connection of 2-wire sensors is therefore limited to loads that operate at low voltage, and it is generally avoided.

#### Parallel Connection (OR Logic)

Two 2-wire sensors in parallel with one load form an OR function, but the residual currents add:

$$I_{r,total} = I_{r1} + I_{r2}$$

This can push the off-state voltage across the load above the OFF threshold. A bleeder resistor may be needed, and a sensor that is OFF can be back-fed by the other sensor's on-state voltage in some arrangements. Many manufacturers advise that parallel connection can cause the OFF sensor's electronics to malfunction.

#### Three-Wire Sensors in Parallel or Series

Combining 3-wire outputs directly is generally **not recommended** without datasheet approval. Wiring two PNP outputs together lets one sensor's on-state output feed current back into the other's output stage, and wiring NPN outputs together can do the same. Use PLC logic (separate inputs) or approved wired-logic modules. Some manufacturers specify that their 3-wire sensors are series-connectable with a defined number of units and a defined supply voltage derating, since each sensor drops $V_{sat}$ and consumes supply current.

#### Supply Current Budget

For $n$ sensors on a supply:

$$I_{total} = \sum_{k=1}^{n} (I_{noload,k} + I_{load,k})$$

**Example**: 40 three-wire sensors drawing 15 mA each with no load, plus 10 of them each driving a 4 mA PLC input: $I_{total} = 40 \times 15 + 10 \times 4 = 640$ mA. Provide margin of at least 25 to 50% for future expansion, cold start, and inrush: a 1 A or larger supply branch with a suitable fuse or electronic protection is appropriate.

### Interfacing with PLC Inputs

| Sensor Type | PLC Input Consideration |
| --- | --- |
| 2-wire DC | Check the OFF-state threshold against $I_r \times R_{in}$; check the ON-state voltage after $V_d$; add a bleeder only if necessary |
| 2-wire AC/DC | Requires an AC-compatible or high-voltage input for AC supplies; leakage is higher |
| 3-wire PNP | Wire to a sinking input (common to 0 V) |
| 3-wire NPN | Wire to a sourcing input (common to +V) |
| 4-wire complementary | Use two inputs (one NO, one NC) and compare them in the program |
| 4-wire with teach/sync | Use a PLC digital output for the teach/sync line, matched to the sensor's logic levels |
| 4-wire analog + switching | Use an analog input (0-10 V or 4-20 mA) plus a digital input |
| NAMUR | Do not wire directly to a standard digital input; use an isolating switch amplifier |

### PLC Programming Examples

The examples use IEC 61131-3 Structured Text.

#### Complementary Output Plausibility Check (4-Wire Sensor)

The function block reads both outputs of a PNP complementary sensor, filters transitions, and flags a fault if the outputs stay in the same state longer than the allowed transition time.

```iecst
FUNCTION_BLOCK FB_ComplementarySensor
VAR_INPUT
    NoInput       : BOOL;             // Black wire (NO output)
    NcInput       : BOOL;             // White wire (NC output)
    TransitionTime : TIME := T#30ms;  // Maximum time both outputs may disagree
    Reset         : BOOL;
END_VAR
VAR_OUTPUT
    Detected      : BOOL;             // Valid detection state
    Fault         : BOOL;             // Latched discrepancy fault
    Valid         : BOOL;             // Outputs are currently opposite
END_VAR
VAR
    tonDiscrepancy : TON;
    Disagree       : BOOL;
END_VAR

// Outputs are valid when they are opposite
Valid := NoInput XOR NcInput;
Disagree := NOT Valid;

// Allow a short transition window before declaring a fault
tonDiscrepancy(IN := Disagree, PT := TransitionTime);

IF tonDiscrepancy.Q THEN
    Fault := TRUE;
END_IF;

IF Reset AND Valid THEN
    Fault := FALSE;
END_IF;

// Only trust the detection while outputs agree with each other
IF Valid AND NOT Fault THEN
    Detected := NoInput;
END_IF;
END_FUNCTION_BLOCK
```

[Behavior note: when the outputs disagree, `Detected` holds its last valid value while the discrepancy timer runs. Once the fault latches, the program should treat the sensor as unavailable and move the machine to a defined safe state, rather than relying on the held value. Both inputs reading OFF can indicate a lost supply or broken common, and both reading ON can indicate a short or a failed output stage.]

#### Two-Wire Sensor Wire-Break Detection with a Parallel Resistor

A 2-wire sensor cannot detect its own wire break. A common technique uses a **parallel resistor** across the sensor contact (for a mechanical switch) or relies on NAMUR. For a mechanical contact monitored with an analog input, the three states produce distinct values:

| Condition | Loop Resistance | Analog Reading |
| --- | --- | --- |
| Contact closed | Low | High current/voltage |
| Contact open (healthy) | Resistor only | Medium current/voltage |
| Wire break | Infinite | Near zero |
| Short circuit | Near zero | Maximum |

The following block classifies an analog measurement into these states using threshold values.

```iecst
FUNCTION_BLOCK FB_LineMonitor
VAR_INPUT
    AnalogValue   : REAL;    // Normalized loop measurement (for example 0.0 to 100.0 %)
    BreakLimit    : REAL;    // Below this value: wire break
    OpenLimit     : REAL;    // Between BreakLimit and OpenLimit: contact open
    ClosedLimit   : REAL;    // Above this value but below ShortLimit: contact closed
    ShortLimit    : REAL;    // Above this value: short circuit
END_VAR
VAR_OUTPUT
    ContactClosed : BOOL;
    WireBreak     : BOOL;
    ShortCircuit  : BOOL;
    Healthy       : BOOL;
END_VAR

WireBreak    := AnalogValue < BreakLimit;
ShortCircuit := AnalogValue > ShortLimit;
Healthy      := NOT WireBreak AND NOT ShortCircuit;

IF Healthy THEN
    ContactClosed := AnalogValue >= ClosedLimit;
ELSE
    ContactClosed := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

Choose the thresholds from the measured values of the real circuit with the actual resistor, cable length, and supply tolerance. This is the same principle that NAMUR amplifiers apply.

#### Sensor Wiring Type Selector (Design Aid)

The function below computes the available load voltage and off-state voltage for a 2-wire sensor and reports whether the PLC input will read correctly.

```iecst
FUNCTION_BLOCK FB_TwoWireCheck
VAR_INPUT
    SupplyVolt    : REAL;   // Minimum supply voltage (V)
    SensorDrop    : REAL;   // Voltage drop when ON (V)
    ResidualMa    : REAL;   // Residual current when OFF (mA)
    InputOhms     : REAL;   // Equivalent input resistance (ohm)
    OnThreshold   : REAL;   // PLC input ON threshold (V)
    OffThreshold  : REAL;   // PLC input OFF threshold (V)
    MinLoadMa     : REAL;   // Sensor minimum load current (mA)
END_VAR
VAR_OUTPUT
    OnVoltage     : REAL;
    OffVoltage    : REAL;
    OnCurrentMa   : REAL;
    OnOk          : BOOL;
    OffOk         : BOOL;
    LoadCurrentOk : BOOL;
    Compatible    : BOOL;
END_VAR

OnVoltage   := SupplyVolt - SensorDrop;
OnCurrentMa := OnVoltage / InputOhms * 1000.0;
OffVoltage  := (ResidualMa / 1000.0) * InputOhms;

OnOk          := OnVoltage >= OnThreshold;
OffOk         := OffVoltage < OffThreshold;
LoadCurrentOk := OnCurrentMa >= MinLoadMa;
Compatible    := OnOk AND OffOk AND LoadCurrentOk;
END_FUNCTION_BLOCK
```

**Example**: Supply 20.4 V (24 V minus 15%), $V_d = 6$ V, residual 2 mA, input 5.6 kΩ, ON threshold 15 V, OFF threshold 5 V, minimum load 3 mA.

**Output**:

| Quantity | Value |
| --- | --- |
| OnVoltage | 14.4 V |
| OnCurrentMa | 2.57 mA |
| OffVoltage | 11.2 V |
| OnOk | FALSE (14.4 V below 15 V) |
| OffOk | FALSE (11.2 V above 5 V) |
| LoadCurrentOk | FALSE (2.57 mA below 3 mA) |
| Compatible | FALSE |

This particular combination fails all three checks at minimum supply. A lower-resistance input or a bleeder resistor and a higher supply voltage, or a 3-wire sensor, resolves the problem. Always confirm these calculations with the real datasheets, because sensors and input modules often use nonlinear input circuits (constant-current inputs) rather than simple resistances.

### Wiring Practices

- **Use the datasheet color code and pinout**, not assumed colors. Replace sensors with the same wire configuration or update the drawings.
- **Keep sensor cables away** from motor, VFD, and high-current cables, and use shielded cable in electrically noisy areas. Ground the shield at one end unless the manufacturer specifies otherwise.
- **Do not splice sensors into long unshielded runs** without considering signal quality. For distances beyond the datasheet limit, use a remote amplifier, a fieldbus I/O block near the sensor, or IO-Link.
- **Use M8 or M12 connectors** with the correct coding (A-coded for sensors) to simplify replacement.
- **Fuse supply branches** and use sensor/actuator distribution boxes (passive or IO-Link hubs) to organize and protect multi-sensor wiring.
- **Terminate unused wires** (for example the white wire of a 4-wire sensor used only as a 3-wire) with heat shrink or an unused connector pin, and do not leave them touching the shield or other conductors.
- **Label** each sensor wire with its function in the drawing: supply, signal, complementary, teach, analog.

### Troubleshooting

| Symptom | Likely Cause | Checks |
| --- | --- | --- |
| 2-wire sensor input stuck ON | Residual current exceeds the PLC OFF threshold | Measure the voltage across the input with the sensor OFF; add a bleeder or choose a different input or sensor |
| 2-wire sensor input never turns ON | Voltage drop too large; supply too low; load current below minimum | Measure the voltage across the load with the sensor ON; check the supply |
| 2-wire sensor works with the PLC but not a relay or lamp | Load current below the sensor's minimum; high-impedance load | Add a parallel load or use a 3-wire sensor |
| 3-wire sensor LED lit but no PLC input | Sensor type mismatch (PNP vs NPN); wrong common; broken output wire | Check the sinking/sourcing configuration; measure the output voltage |
| 3-wire sensor works but has false triggers | EMI; supply ripple; shield not connected; target near range limit | Check shielding, ripple at the sensor, and mounting distance |
| 4-wire complementary outputs both ON or both OFF | Output failure; broken wire; shorted wires; supply fault | Test each output; check for shorts or breaks and the supply voltage |
| 4-wire sensor does not respond to teach | Wrong pulse length or logic level; teach lockout active | Verify the manual's timing; check output voltage level and duration |
| Sensor behavior differs after replacement | Different wire configuration, NO/NC logic, or wire color assignment | Compare datasheets; confirm the output logic and wiring |
| NAMUR amplifier shows wire break | Open loop; incorrect amplifier type; damaged cable | Measure loop current; check the barrier or amplifier configuration |
| Multiple 2-wire sensors in parallel give erratic input | Combined residual current exceeds the off threshold | Use separate inputs or 3-wire sensors |

### Safety and Regulatory Notes

- Wire count and output type do not make a sensor safety-rated. Safety functions require devices certified to IEC 61508, ISO 13849-1, or IEC 62061, with the correct architecture and diagnostics.
- In hazardous areas, use sensors and isolators certified for the zone, observe cable parameters (capacitance and inductance) for intrinsically safe loops, and follow ATEX/IECEx rules.
- Supply, grounding, and polarity of 2-wire AC sensors involve mains voltage, so use properly rated terminals, fuses, and lockout procedures when working on those circuits.
- Behavior and ratings vary by manufacturer and model, so verify against the product documentation.

**Key Points**

- A **2-wire** sensor is wired in series with the load, is powered through the load, and has a **residual current** when OFF and a **voltage drop** when ON. Both can cause PLC input problems.
- A **3-wire** sensor has separate supply and output wires, low voltage drop, negligible leakage, and is the standard for 24 VDC PLC systems. Its output polarity is PNP or NPN.
- A **4-wire** sensor adds a fourth function wire: a complementary output, a second output, a teach or sync input, an analog output, or IO-Link communication.
- Complementary outputs let the PLC verify that the two signals are always opposite and detect single wiring or sensor faults.
- NAMUR 2-wire sensors change loop current instead of switching a voltage and require an isolating amplifier, but they provide wire-break and short-circuit detection.
- Do not wire multiple 2-wire sensors in series or parallel, and do not combine 3-wire outputs, without datasheet approval.
- Verify voltage margins and off-state conditions with $V_{load,on} = V_{supply} - V_d$ and $V_{load,off} = I_r \cdot R_{load}$.
- Always confirm wire colors, pinouts, and electrical limits against the manufacturer's datasheet.

**Related Topics**

- NPN and PNP output polarity and sinking/sourcing PLC inputs
- NAMUR sensors, isolating amplifiers, and intrinsically safe barriers
- IO-Link sensor communication and parameter management
- IEC 61131-2 digital input types and thresholds
- Sensor power distribution, fusing, and 24 VDC supply design
- M8 and M12 connector coding and sensor/actuator distribution boxes
- Photoelectric, inductive, and capacitive sensor selection
- Wire-break and short-circuit diagnostics on digital and analog inputs
- Shielding, grounding, and EMC practices for sensor cabling
- Safety sensors with OSSD outputs and dual-channel architectures