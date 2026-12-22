## Sinking and Sourcing Wiring Concepts


### Overview

*Sinking* and *sourcing* describe the direction of conventional current (positive charge flow, from the positive terminal toward the negative terminal) at a single terminal of a digital input, digital output, or field device. They are among the most common sources of wiring errors in PLC installations, because the terms are relative: a device that sources current can only work with a device that sinks it.

The core rule is simple:

- A **sourcing** terminal supplies conventional current *out of* itself toward the other device. It behaves like a connection to the positive supply (+V).
- A **sinking** terminal receives conventional current *into* itself and passes it to the return path. It behaves like a connection to the negative supply or common (0 V).

Every complete DC circuit between a PLC channel and a field device needs one sourcing side and one sinking side. If both sides are sourcing, or both are sinking, no current path exists and nothing turns on.

> Terminology, terminal markings, and internal circuitry vary by manufacturer, model, and revision. Voltage and current figures in this reference are representative values for explanation. Confirm polarity and ratings against the module wiring diagram and the field device datasheet before design or installation.

### Core Concepts

#### Conventional Current Versus Electron Flow

Sinking and sourcing definitions use *conventional current*, which flows from positive to negative. Electrons physically move in the opposite direction. Mixing the two conventions is a common cause of confusion. All statements in this reference use conventional current.

#### Water Analogy

| Electrical Concept | Water Analogy |
| --- | --- |
| Positive supply (+24 V) | Elevated water tank |
| Common (0 V) | Drain at ground level |
| Sourcing device | A tap that releases water from the tank into the pipe |
| Sinking device | A drain that lets water out of the pipe to the ground |
| Load | A water wheel in the pipe |

Water flows from the tank, through the wheel, to the drain. A tap (source) must connect to a drain (sink). Two taps connected together, or two drains connected together, move no water.

#### Sinking and Sourcing Summary

| Property | Sourcing | Sinking |
| --- | --- | --- |
| Current direction at the terminal | Out of the terminal | Into the terminal |
| Connected internally to | +V rail (through a switch or resistor) | 0 V rail (through a switch or resistor) |
| Active (ON) terminal voltage | Near +V | Near 0 V |
| Transistor type in an output | PNP (or P-channel MOSFET, high-side switch) | NPN (or N-channel MOSFET, low-side switch) |
| Other common names | Positive-switching, plus-switching, P-type, high-side | Negative-switching, minus-switching, N-type, low-side |
| Pairs with | A sinking device | A sourcing device |

### The Pairing Rule

```mermaid
flowchart TD
    A["Identify the PLC channel type"] --> B{"Channel type?"}
    B -- "Sinking input" --> C["Field device must SOURCE: switch to +24 V, or PNP sensor"]
    B -- "Sourcing input" --> D["Field device must SINK: switch to 0 V, or NPN sensor"]
    B -- "Sourcing output" --> E["Receiving input must SINK, or load connects from output to 0 V"]
    B -- "Sinking output" --> F["Receiving input must SOURCE, or load connects from +24 V to output"]
    C --> G["Verify COM polarity and supply"]
    D --> G
    E --> G
    F --> G
```

| PLC Channel | Compatible Field Device | Load or Switch Connects |
| --- | --- | --- |
| Sinking input | Sourcing device (PNP sensor, switch to +24 V) | Between +24 V and the input terminal |
| Sourcing input | Sinking device (NPN sensor, switch to 0 V) | Between the input terminal and 0 V |
| Sourcing output | Load, or sinking input | Between the output terminal and 0 V |
| Sinking output | Load, or sourcing input | Between +24 V and the output terminal |

### Digital Inputs

#### Sinking Input Wiring

A sinking input has its module common (COM) tied internally to the 0 V side. A positive voltage applied to the input terminal drives current through the input's current-limiting resistor and optocoupler LED, and the current returns through COM to 0 V.

- The field switch connects the input terminal to +24 V.
- The module COM terminal connects to 0 V of the field supply.
- A PNP three-wire sensor (output switches +24 V) is compatible.

#### Sourcing Input Wiring

A sourcing input has its COM tied internally to the +V side. Current flows out of the input terminal, through the field device, to 0 V.

- The field switch connects the input terminal to 0 V.
- The module COM terminal connects to +24 V of the field supply.
- An NPN three-wire sensor (output switches 0 V) is compatible.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="Arial, Helvetica, sans-serif">
<title>Switch Wiring for Sinking and Sourcing Inputs (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Switch Wiring for Sinking and Sourcing Inputs (svg_diagram)</text>
<line x1="400" y1="34" x2="400" y2="330" stroke="#bdbdbd" stroke-dasharray="4 4" />
<text x="200" y="50" text-anchor="middle" font-size="13" font-weight="bold" fill="#0d47a1">Sinking input: switch to +24 V</text>
<text x="600" y="50" text-anchor="middle" font-size="13" font-weight="bold" fill="#1b5e20">Sourcing input: switch to 0 V</text>
<text x="40" y="76" font-size="11" fill="#c62828">+24 V</text>
<line x1="40" y1="82" x2="120" y2="82" stroke="#c62828" stroke-width="2" />
<line x1="80" y1="82" x2="80" y2="110" stroke="#c62828" stroke-width="2" />
<circle cx="80" cy="115" r="4" fill="#ffffff" stroke="#1a1a1a" stroke-width="2" />
<line x1="80" y1="119" x2="102" y2="148" stroke="#1a1a1a" stroke-width="2" />
<circle cx="80" cy="165" r="4" fill="#ffffff" stroke="#1a1a1a" stroke-width="2" />
<text x="92" y="146" font-size="11" fill="#1a1a1a">Switch</text>
<line x1="80" y1="169" x2="80" y2="215" stroke="#424242" stroke-width="2" />
<line x1="80" y1="215" x2="190" y2="215" stroke="#424242" stroke-width="2" />
<polygon points="150,210 160,215 150,220" fill="#e65100" />
<text x="148" y="205" font-size="11" fill="#e65100">I</text>
<rect x="190" y="95" width="180" height="195" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="280" y="113" text-anchor="middle" font-size="11" font-weight="bold" fill="#0d47a1">Sinking input module</text>
<text x="196" y="209" font-size="11" fill="#1a1a1a">IN</text>
<line x1="190" y1="215" x2="280" y2="215" stroke="#424242" stroke-width="2" />
<rect x="260" y="225" width="40" height="26" fill="#ffffff" stroke="#1565c0" />
<text x="280" y="243" text-anchor="middle" font-size="11" fill="#1a1a1a">R+opto</text>
<line x1="280" y1="215" x2="280" y2="225" stroke="#424242" stroke-width="2" />
<line x1="280" y1="251" x2="280" y2="300" stroke="#1a1a1a" stroke-width="2" />
<text x="286" y="276" font-size="11" fill="#1a1a1a">COM</text>
<line x1="40" y1="300" x2="280" y2="300" stroke="#1a1a1a" stroke-width="2" />
<text x="40" y="294" font-size="11" fill="#1a1a1a">0 V</text>
<text x="450" y="76" font-size="11" fill="#c62828">+24 V</text>
<line x1="450" y1="82" x2="740" y2="82" stroke="#c62828" stroke-width="2" />
<line x1="740" y1="82" x2="740" y2="95" stroke="#c62828" stroke-width="2" />
<rect x="560" y="95" width="180" height="195" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="650" y="113" text-anchor="middle" font-size="11" font-weight="bold" fill="#1b5e20">Sourcing input module</text>
<text x="700" y="140" font-size="11" fill="#1a1a1a">COM</text>
<line x1="650" y1="95" x2="650" y2="195" stroke="#424242" stroke-width="2" />
<line x1="650" y1="95" x2="650" y2="82" stroke="#c62828" stroke-width="2" />
<rect x="630" y="150" width="40" height="26" fill="#ffffff" stroke="#2e7d32" />
<text x="650" y="168" text-anchor="middle" font-size="11" fill="#1a1a1a">R+opto</text>
<line x1="650" y1="195" x2="650" y2="215" stroke="#424242" stroke-width="2" />
<line x1="560" y1="215" x2="650" y2="215" stroke="#424242" stroke-width="2" />
<text x="566" y="209" font-size="11" fill="#1a1a1a">IN</text>
<line x1="560" y1="215" x2="470" y2="215" stroke="#424242" stroke-width="2" />
<polygon points="520,210 510,215 520,220" fill="#e65100" />
<text x="514" y="205" font-size="11" fill="#e65100">I</text>
<line x1="470" y1="215" x2="470" y2="165" stroke="#424242" stroke-width="2" />
<circle cx="470" cy="160" r="4" fill="#ffffff" stroke="#1a1a1a" stroke-width="2" />
<line x1="470" y1="156" x2="492" y2="127" stroke="#1a1a1a" stroke-width="2" />
<circle cx="470" cy="110" r="4" fill="#ffffff" stroke="#1a1a1a" stroke-width="2" />
<text x="482" y="145" font-size="11" fill="#1a1a1a">Switch</text>
<line x1="470" y1="106" x2="470" y2="300" stroke="#1a1a1a" stroke-width="2" />
<line x1="450" y1="300" x2="470" y2="300" stroke="#1a1a1a" stroke-width="2" />
<text x="450" y="294" font-size="11" fill="#1a1a1a">0 V</text>
<text x="200" y="326" text-anchor="middle" font-size="11" fill="#1a1a1a">Current: +24 V, switch, IN, COM, 0 V</text>
<text x="600" y="326" text-anchor="middle" font-size="11" fill="#1a1a1a">Current: +24 V, COM, IN, switch, 0 V</text>
</svg>

#### Three-Wire Sensor Wiring

Three-wire sensors have a supply (brown, +V), a common (blue, 0 V), and a signal (black) wire, following common IEC color conventions. The output transistor determines the type:

| Sensor Type | Output Transistor | Signal Wire When Active | Compatible Input |
| --- | --- | --- | --- |
| PNP | Switches signal wire to +V | Near +24 V | Sinking input |
| NPN | Switches signal wire to 0 V | Near 0 V | Sourcing input |

The sensor itself needs both supply wires connected to the *same* 24 V supply as the PLC input COM, so that all devices share one 0 V reference. A sensor with its own supply and a PLC with a different supply need a common 0 V connection between them, or the signal will have no valid reference.

**Example**

A PNP inductive sensor connects to a sinking input on a 24 VDC system:

| Terminal | Connection |
| --- | --- |
| Sensor brown | +24 V |
| Sensor blue | 0 V |
| Sensor black | PLC input terminal I0.0 |
| PLC module COM | 0 V |

When a target approaches, the sensor internally connects black to +24 V. About 5 mA flows from the black wire into I0.0, through the input circuit, out of COM, and back to 0 V.

#### Input Current Check

For a channel with series resistance $R_{in}$ and optocoupler forward voltage $V_{LED}$:

$$I_{in} = \frac{V_{in} - V_{LED}}{R_{in}}$$

With $V_{in} = 24\,V$, $V_{LED} = 1.2\,V$, and $R_{in} = 4.7\,k\Omega$:

$$I_{in} = \frac{24 - 1.2}{4700} = 4.85\,mA$$

### Digital Outputs

#### Sourcing Output Wiring

A sourcing (PNP, high-side) output places its switch between the supply terminal and the output terminal. When ON, the output terminal is pulled to +24 V.

- The load connects between the output terminal and 0 V.
- The module supply terminal (V+) connects to +24 V.
- The module return (COM) connects to 0 V.
- A sourcing output connects directly to a sinking input.

#### Sinking Output Wiring

A sinking (NPN, low-side) output places its switch between the output terminal and 0 V. When ON, the output terminal is pulled to 0 V.

- The load connects between +24 V and the output terminal.
- The module COM connects to 0 V.
- A sinking output connects directly to a sourcing input.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Load Wiring for Sourcing and Sinking Outputs (svg_diagram)</title>
<rect x="0" y="0" width="800" height="330" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Load Wiring for Sourcing and Sinking Outputs (svg_diagram)</text>
<line x1="400" y1="34" x2="400" y2="320" stroke="#bdbdbd" stroke-dasharray="4 4" />
<text x="200" y="50" text-anchor="middle" font-size="13" font-weight="bold" fill="#0d47a1">Sourcing output: load to 0 V</text>
<text x="600" y="50" text-anchor="middle" font-size="13" font-weight="bold" fill="#1b5e20">Sinking output: load to +24 V</text>
<text x="30" y="76" font-size="11" fill="#c62828">+24 V</text>
<line x1="30" y1="82" x2="130" y2="82" stroke="#c62828" stroke-width="2" />
<line x1="110" y1="82" x2="110" y2="100" stroke="#c62828" stroke-width="2" />
<rect x="60" y="100" width="190" height="170" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="155" y="118" text-anchor="middle" font-size="11" font-weight="bold" fill="#0d47a1">Sourcing output module</text>
<text x="116" y="140" font-size="11" fill="#1a1a1a">V+</text>
<rect x="95" y="148" width="60" height="30" rx="4" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="125" y="168" text-anchor="middle" font-size="11" fill="#1a1a1a">Switch</text>
<line x1="110" y1="100" x2="110" y2="148" stroke="#c62828" stroke-width="2" />
<line x1="125" y1="178" x2="125" y2="205" stroke="#424242" stroke-width="2" />
<line x1="125" y1="205" x2="250" y2="205" stroke="#424242" stroke-width="2" />
<text x="200" y="199" font-size="11" fill="#1a1a1a">OUT</text>
<polygon points="215,200 225,205 215,210" fill="#e65100" />
<line x1="250" y1="205" x2="320" y2="205" stroke="#424242" stroke-width="2" />
<rect x="320" y="185" width="50" height="40" rx="4" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="345" y="210" text-anchor="middle" font-size="12" fill="#1a1a1a">Load</text>
<line x1="345" y1="225" x2="345" y2="300" stroke="#1a1a1a" stroke-width="2" />
<line x1="180" y1="270" x2="180" y2="300" stroke="#1a1a1a" stroke-width="2" />
<text x="186" y="288" font-size="11" fill="#1a1a1a">COM</text>
<line x1="30" y1="300" x2="345" y2="300" stroke="#1a1a1a" stroke-width="2" />
<text x="30" y="294" font-size="11" fill="#1a1a1a">0 V</text>
<text x="450" y="76" font-size="11" fill="#c62828">+24 V</text>
<line x1="450" y1="82" x2="520" y2="82" stroke="#c62828" stroke-width="2" />
<line x1="490" y1="82" x2="490" y2="110" stroke="#c62828" stroke-width="2" />
<rect x="470" y="110" width="50" height="40" rx="4" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="495" y="135" text-anchor="middle" font-size="12" fill="#1a1a1a">Load</text>
<line x1="495" y1="150" x2="495" y2="205" stroke="#424242" stroke-width="2" />
<rect x="560" y="100" width="190" height="170" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="655" y="118" text-anchor="middle" font-size="11" font-weight="bold" fill="#1b5e20">Sinking output module</text>
<line x1="495" y1="205" x2="640" y2="205" stroke="#424242" stroke-width="2" />
<text x="566" y="199" font-size="11" fill="#1a1a1a">OUT</text>
<polygon points="590,200 600,205 590,210" fill="#e65100" />
<line x1="640" y1="205" x2="640" y2="215" stroke="#424242" stroke-width="2" />
<rect x="615" y="215" width="50" height="28" rx="4" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="640" y="234" text-anchor="middle" font-size="11" fill="#1a1a1a">Switch</text>
<line x1="640" y1="243" x2="640" y2="300" stroke="#1a1a1a" stroke-width="2" />
<text x="646" y="276" font-size="11" fill="#1a1a1a">COM</text>
<line x1="430" y1="300" x2="640" y2="300" stroke="#1a1a1a" stroke-width="2" />
<text x="430" y="294" font-size="11" fill="#1a1a1a">0 V</text>
<text x="200" y="322" text-anchor="middle" font-size="11" fill="#1a1a1a">Current: V+, switch, OUT, load, 0 V</text>
<text x="600" y="322" text-anchor="middle" font-size="11" fill="#1a1a1a">Current: +24 V, load, OUT, switch, COM</text>
</svg>

#### Output-to-Input Connections

When one controller's output drives another device's input, the pairing rule applies to the two terminals.

| Driving Output | Receiving Input | Result |
| --- | --- | --- |
| Sourcing (PNP) | Sinking | Works |
| Sinking (NPN) | Sourcing | Works |
| Sourcing (PNP) | Sourcing | No current path, input never turns ON |
| Sinking (NPN) | Sinking | No current path, input never turns ON |
| Relay (dry contact) | Either | Works, with the contact wired between the proper supply and the input |

A relay or interposing relay contact is polarity-neutral, which makes it a common fix for an incompatible pairing.

### Sink/Source Selection Within Modules

#### Fixed-Type Modules

Many modules are built as sinking or sourcing only. The type is stated on the datasheet and often on the module label.

#### Selectable or Bidirectional Modules

Some modules support both modes. The mode is set by how the group COM terminal is wired, or in some products by a jumper or software parameter:

| Mode | COM Wired To | Input Behavior |
| --- | --- | --- |
| Sinking (current into IN) | 0 V | Switch connects IN to +24 V |
| Sourcing (current out of IN) | +24 V | Switch connects IN to 0 V |

Bidirectional inputs usually use a dual-direction optocoupler or a bridge rectifier. Their thresholds can differ slightly from fixed-type inputs, so verify them on the datasheet. Within one group, all channels share the same COM and therefore the same mode.

#### Terminology Differences Between Vendors

The same term can mean opposite things depending on whose perspective is used.

| Term | Possible Meaning A | Possible Meaning B |
| --- | --- | --- |
| "Sinking input" | Current flows into the input terminal (the convention in this reference) | Input COM is connected to +V (common is "sinking" the current from the field) |
| "Positive common" | COM at +24 V, so the input is sourcing | Sometimes used for a +24 V supply common on outputs |
| "NPN input" | Input suits NPN sensors (so the input is sourcing) | Input contains an NPN transistor (so the input is sinking) |
| "PNP output" | Output switches to +V (sourcing) | Rarely, output suits PNP loads |

Because of this ambiguity:

1. Identify the module's *COM polarity* from the wiring diagram.
2. Identify the *current direction* at the terminal.
3. Verify with a meter when documentation is unclear.

### Voltage Measurement to Identify Type

A quick bench check on an unpowered-field module with its logic powered:

1. Measure from the input terminal to the module COM terminal with a multimeter, with nothing wired to the input.
2. Determine whether the COM terminal is at the positive or negative side of the field supply once supplied.
3. A COM tied to 0 V indicates a sinking input. A COM tied to +24 V indicates a sourcing input.

For a sensor, the output behavior can be confirmed with a load resistor and meter (consult the sensor datasheet). A PNP output measures near +V against 0 V when active, and an NPN output measures near 0 V against 0 V when active.

Apply lockout and tagout, observe electrical safety practices, and follow the manufacturer's test instructions. Do not probe live mains circuits unless qualified.

### Two-Wire and Special Devices

#### Two-Wire DC Sensors

A two-wire sensor is wired in series with the input and passes its own supply current through the input. It can connect to either a sinking or a sourcing input, because it has no separate transistor output polarity, as long as it is wired so that current flows in the proper direction through the sensor if it is polarity-sensitive. Account for the sensor's OFF-state leakage current and ON-state voltage drop against the input thresholds.

#### Mechanical Contacts

A dry contact (switch, relay contact, limit switch) is polarity-neutral and works with either input type. The wiring selects the connection:

- Sinking input: wire the contact between +24 V and the input.
- Sourcing input: wire the contact between the input and 0 V.

#### Encoders and High-Speed Signals

Push-pull (HTL) outputs both source and sink actively, so they suit either input type in principle but need a module designed for the signal. Open-collector NPN outputs need a pull-up resistor and suit sourcing-type receivers. Open-collector PNP outputs need a pull-down resistor. Differential (RS-422) signals use a separate line-receiver and do not use the sink or source classification in the same way.

#### Analog and Other Signals

Sink and source terminology applies to digital channels. For current loops, the analog topics are distinguished as 2-wire (loop-powered), 3-wire, and 4-wire, with the module either supplying loop power or receiving a self-powered signal. That is a related but separate wiring decision.

### Sink/Source Comparison

| Aspect | Sinking Inputs with PNP Devices | Sourcing Inputs with NPN Devices |
| --- | --- | --- |
| Regional preference | Common in IEC and European practice | Common in Asian and legacy North American practice |
| Behavior of a short from signal wire to ground | A shorted signal wire to 0 V looks like OFF, which is a "safe" failure for stop circuits only if wired normally closed | A shorted signal wire to 0 V looks like ON |
| Behavior of a short from signal wire to +24 V | Looks like ON | Looks like OFF |
| Field wire exposed at +24 V when idle | No: the signal wire is at 0 V or floating when idle | Yes: the input wire is at +24 V (from the module) when idle |
| Accidental short to the machine frame | A wire short to a grounded frame (0 V) leaves a PNP/sinking circuit OFF | A wire short to a grounded frame turns a sourcing circuit ON |

The last row illustrates a practical reason why many standards favor sinking inputs with PNP devices on grounded systems: a ground fault on the signal wire does not create a false ON condition. In a sourcing/NPN arrangement, a ground fault on the signal wire can energize the input and cause an unexpected start. Whether the design is acceptable depends on the system grounding, the risk assessment, and the safety standard applied. [Inference]

### Grounding and Common Considerations

#### Shared 0 V Reference

All devices on one signal path should share a common 0 V reference:

- Sensor and input module commons must be tied to the same supply 0 V, or to supplies whose 0 V is tied together.
- When a separate supply feeds the field devices, connect its 0 V to the module COM if the module requires a shared reference.
- A floating mismatch between two supplies produces unpredictable thresholds, intermittent behavior, or no operation.

#### Grounded Versus Floating Supplies

| Supply Arrangement | Practice |
| --- | --- |
| Grounded 0 V (PELV, with a grounding point at the supply) | Common in IEC practice, with 0 V earthed at one point |
| Grounded +24 V | Used in some legacy and telecom systems, which reverses the safe-fault behavior discussed above |
| Floating (IT) supply | Requires insulation monitoring to detect first earth faults |

The grounding choice interacts with sink/source selection: it determines what a single earth fault on a signal wire does.

#### Group Rules

- Do not mix sinking and sourcing devices within one group that shares a common, unless the module supports it.
- Do not mix supplies of different voltage or polarity on one common.
- Missing or loose COM wiring leaves the entire group inactive.

### Software-Side Handling

Wiring polarity does not change how the program reads the bit: an input reads TRUE when the channel is ON, whichever polarity produced it. For a sensor whose active level is inverted relative to what the logic needs (for example, a normally closed contact that should read TRUE when healthy), handle the inversion explicitly and document it.

```iecst
FUNCTION_BLOCK FB_InputSignal
VAR_INPUT
    bRaw        : BOOL;               // Raw channel state from the module
    bNormallyClosedWiring : BOOL;     // TRUE if the field contact is wired normally closed
END_VAR
VAR_OUTPUT
    bActive     : BOOL;               // TRUE when the physical event is present
    bHealthy    : BOOL;               // TRUE when the circuit is intact (for NC wiring)
END_VAR

IF bNormallyClosedWiring THEN
    // Channel is TRUE when the circuit is intact and the device is not actuated
    bActive  := NOT bRaw;
    bHealthy := bRaw;
ELSE
    // Channel is TRUE when the device is actuated
    bActive  := bRaw;
    bHealthy := TRUE;               // No wire-break detection with NO wiring
END_IF
END_FUNCTION_BLOCK
```

Notes on use:

- With normally closed wiring on a stop button, `bRaw = FALSE` means either the button is pressed or the wire is broken. Both cases are treated as a stop, which is the intended fail-safe behavior for non-safety stop logic.
- This block does not make the circuit safety-rated. Safety functions require certified safety devices and modules.
- Call the block once per scan.

### Worked Examples

#### Example 1: Choosing Input Type for a Mixed Sensor Set

**Application:** A machine uses 10 PNP three-wire sensors, 4 NPN three-wire sensors, and 6 dry-contact pushbuttons, all at 24 VDC.

| Device Group | Count | Compatible Input |
| --- | --- | --- |
| PNP sensors | 10 | Sinking |
| NPN sensors | 4 | Sourcing |
| Pushbuttons | 6 | Either (wired to match the module) |

**Options:**

1. **One module of each type:** Place the 10 PNP sensors and the 6 pushbuttons (wired to +24 V) on a sinking module, and the 4 NPN sensors on a sourcing module. This uses two modules, with grouping that matches device type.
2. **Bidirectional module, separate groups:** Use a module with isolated groups. Wire one group's COM to 0 V (for PNP and pushbuttons) and another group's COM to +24 V (for NPN).
3. **Replace the NPN sensors:** Swap the 4 NPN sensors for PNP versions to standardize on one input type. This reduces the module count and simplifies spares and drawings.

The best choice depends on cost, available module space, and the plant standard. Option 3 is often favored for new builds that standardize on one polarity.

#### Example 2: Output Driving a Drive Input

**Application:** A PLC transistor output must start a variable frequency drive through the drive's digital input. The drive manual states its digital inputs are "sourcing-compatible with the internal +24 V," meaning each terminal is pulled to its internal +24 V and activated by connecting it to the drive's 0 V.

Interpretation: The drive inputs are *sourcing* (current flows out of the drive terminal and must be sunk to 0 V by the controller).

- A **sinking** PLC output (NPN, switches to 0 V) is the direct match.
- A **sourcing** PLC output would not work directly, since both sides would supply positive voltage.
- A relay output or an interposing relay would work either way, with the contact wired between the drive's input terminal and the drive's 0 V terminal.

If the PLC has only sourcing outputs, add an interposing relay. The relay coil is driven by the PLC output, and the relay contact is wired to the drive's input and 0 V.

```mermaid
flowchart LR
    A["PLC sinking transistor output"] --> B["Drive digital input: pulled to +24 V internally"]
    B --> C["Current flows out of the drive terminal"]
    C --> A
    A --> D["PLC output switches to COM, 0 V"]
    E["Common 0 V reference between PLC and drive"] --- D
```

When the PLC output is ON, it connects the drive terminal to 0 V, and the drive reads the input as active. A shared 0 V connection between PLC and drive is required, unless an isolating relay is used.

#### Example 3: Diagnosing an Input That Never Turns ON

**Symptom:** A new PNP proximity sensor is wired to input I0.3 on a module marked "24 VDC source." The sensor LED lights but I0.3 stays OFF.

**Analysis:**

1. A PNP sensor sources current, so it needs a sinking input.
2. The module is described as "source," which in the vendor's convention may mean the input is sourcing, with COM tied to +24 V.
3. Two sourcing sides do not form a current path, which matches the symptom.

**Checks:**

- Measure the COM terminal voltage relative to the field 0 V. A reading near +24 V confirms a sourcing input.
- Review the module datasheet and wiring diagram to confirm the type.

**Fixes (choose one):**

- Replace the PNP sensor with an NPN type that suits the sourcing input.
- Use a sinking input module for PNP sensors.
- Insert an interposing relay or a PNP-to-NPN converter module.

### Installation Practices

- Confirm sink or source type from the module datasheet before purchasing field devices, and record the type on the electrical drawings.
- Standardize on one sensor polarity per project where possible, because it reduces errors, spares, and commissioning time.
- Label every group COM terminal with its polarity (0 V or +24 V).
- Use color coding or labels for +24 V, 0 V, and signal wires consistently.
- Keep the supply fused and sized for the combined sensor, input, and load currents.
- When mixing polarities, group by type and keep each group's wiring physically separate and documented.
- Test each channel during commissioning by actuating the actual device, not only by forcing a bit.
- Keep a spare supply connection and shared 0 V for any separately powered device.
- Apply lockout and tagout before working on circuits and verify de-energization with a meter.

### Troubleshooting

| Symptom | Probable Cause | Check or Fix |
| --- | --- | --- |
| Input never turns ON, sensor LED lights | Sink/source mismatch (two sourcing or two sinking sides) | Check COM polarity and sensor type, then fix the pairing |
| Input never turns ON, sensor LED dark | Missing sensor supply or open wiring | Measure +24 V and 0 V at the sensor |
| Input always ON | Signal wire shorted to the supply or ground, wrong pairing leaking current | Disconnect the device and re-measure |
| Whole group of inputs inactive | Missing or loose group COM | Check COM wiring and the group supply |
| Output LED lights, load does not operate | Wrong sink/source load wiring, missing supply, wrong polarity | Check the load connection direction and the supply on the output group |
| Output drives a load with the wrong polarity | Load connected to the wrong rail for the output type | Move the load to 0 V (sourcing output) or +24 V (sinking output) |
| Intermittent behavior | Floating 0 V reference between separate supplies | Tie the 0 V rails together at one point |
| Input turns ON when a wire touches the machine frame | Sourcing/NPN arrangement on a grounded 0 V system | Review grounding and the sink/source choice |
| Works with one sensor brand but not another | Different output transistor type (PNP versus NPN) | Check the datasheet of each sensor |

### Common Pitfalls

- Treating "sinking" and "sourcing" as properties of a load or wire instead of the direction of current at a terminal.
- Assuming one vendor's naming convention matches another's.
- Connecting a PNP sensor to a sourcing input or an NPN sensor to a sinking input.
- Pairing a sourcing output with a sourcing input, or a sinking output with a sinking input.
- Placing sinking and sourcing devices in one group.
- Forgetting the shared 0 V reference between separately powered devices.
- Leaving the group COM unconnected.
- Mixing grounded and floating supply assumptions without checking fault behavior.
- Using the PLC LED alone to verify wiring, because the LED shows the logic-side state and not the field-side voltage.
- Not documenting the polarity on the drawings, which makes later maintenance error-prone.

**Key Points**

- Sinking and sourcing describe the direction of conventional current at a terminal: sourcing sends current out, and sinking receives it.
- A working circuit needs one sourcing side and one sinking side. Two of the same kind give no current path.
- A sinking input pairs with PNP sensors and switches to +24 V. A sourcing input pairs with NPN sensors and switches to 0 V.
- A sourcing output (PNP, high-side) connects the load to 0 V. A sinking output (NPN, low-side) connects the load to +24 V.
- A sourcing output drives a sinking input, and a sinking output drives a sourcing input.
- Vendor terminology is inconsistent, so confirm the COM polarity and current direction from the wiring diagram, and verify with a meter.
- Relay contacts and mechanical switches are polarity-neutral and are a common remedy for mismatches.
- Share a 0 V reference among all devices on a signal path.
- Grounding strategy and fault behavior influence whether sinking or sourcing arrangements are preferable.
- All specifications vary by product, so verify them against the datasheet.

**Conclusion**

Sinking and sourcing wiring concepts reduce to one principle: current must flow from a positive source, through the load or switch, into a negative sink. Applying the pairing rule consistently, verifying COM polarity and sensor type, keeping a shared 0 V reference, and documenting polarity on the drawings prevent the most common digital I/O wiring faults. Where a mismatch cannot be avoided, polarity-neutral devices such as relays and interposing modules provide a straightforward resolution.

**Related Topics**

- Digital input types for AC and DC signals
- Digital output types: relay, transistor, and triac
- PNP and NPN sensor technology and output stages
- IEC 61131-2 digital input and output characteristics
- Interposing relays and signal converters
- PELV and SELV supply arrangements, grounding, and earth-fault behavior
- Wiring diagrams, terminal labeling, and drawing standards
- Two-wire, three-wire, and four-wire analog signal wiring
- Encoder and high-speed signal interfacing
- Input filtering, leakage current, and threshold margins
- Commissioning and I/O checkout procedures
- Fail-safe wiring principles and normally closed circuits