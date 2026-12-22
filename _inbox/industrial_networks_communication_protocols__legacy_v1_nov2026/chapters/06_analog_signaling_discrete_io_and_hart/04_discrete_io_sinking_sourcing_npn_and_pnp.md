## Discrete I/O: Sinking, Sourcing, NPN, and PNP

### Overview

Discrete (digital) I/O carries two-state signals such as a proximity switch, push button, limit switch, solenoid, contactor coil, or indicator lamp. In industrial 24 V DC systems, the electrical interface between a field device and a controller is defined by the direction in which current flows through the connection. That direction determines which devices can be wired together.

Five terms recur throughout this reference:

- **Conventional current**: current treated as flowing from the more positive potential to the more negative potential (from +24 V toward 0 V).
- **Sourcing**: a terminal that supplies current out to the circuit connected to it, taking that current from the positive supply.
- **Sinking**: a terminal that receives current from the circuit connected to it and passes it to the lower-potential (0 V) reference.
- **NPN / PNP**: the transistor polarity of a sensor's or output module's switching stage. An NPN output switches the 0 V side (sinks). A PNP output switches the +V side (sources).
- **Common (COM)**: the shared terminal of a group of channels, wired to either 0 V or +24 V depending on the input type.

**Key Points**

- A **PNP** output *sources* current and switches +V to the load. An **NPN** output *sinks* current and switches 0 V to the load.
- A **sinking input** needs a **sourcing (PNP)** field device, and a **sourcing input** needs a **sinking (NPN)** field device. The two sides must be complementary.
- Mismatching the types usually causes the input to read OFF permanently rather than causing damage, but a permanently OFF input is still a commissioning failure.
- The words sinking and sourcing are used inconsistently across vendors and regions, so wire to the manufacturer's wiring diagram and verify the polarity with a meter.
- Two-wire sensors and some outputs have leakage current that can hold an input falsely ON. A bleeder resistor or a different input type fixes this.
- High-side switching (PNP) is commonly preferred where the 0 V reference is grounded, because a wiring fault to ground cannot falsely energize a load or falsely trigger an input.

### Terminology and Conventions

| Term | Meaning | Mnemonic |
| --- | --- | --- |
| Sourcing output | Terminal drives current out to a load that returns to 0 V | "Sources +V" |
| Sinking output | Terminal accepts current from a load that is connected to +V | "Sinks to 0 V" |
| Sinking input | Current flows *into* the input terminal, and the module common is at 0 V | Input is the "drain" |
| Sourcing input | Current flows *out of* the input terminal, and the module common is at +24 V | Input is the "supply" |
| PNP sensor | Output transistor switches +V to the output wire | Positive switching |
| NPN sensor | Output transistor switches 0 V to the output wire | Negative switching |
| High-side switch | Switch sits between +V and the load | PNP / sourcing |
| Low-side switch | Switch sits between the load and 0 V | NPN / sinking |

**Vendor terminology varies.** The definitions above follow the direction of current at the module terminal, which matches IEC 61131-2 usage for "current sinking" digital inputs. Some manufacturers' manuals, notably in some Japanese PLC product lines, describe an input by the sensor type it accepts, which can reverse the wording. Siemens documentation often uses "P-reading" and "M-reading" instead. Treat the wiring diagram as authoritative, and confirm by measurement.

### NPN and PNP Output Stages

A three-wire transistor sensor contains a sensing element, switching logic, and an output transistor. Only the output transistor's polarity differs between the two types.

| Property | PNP (sourcing) | NPN (sinking) |
| --- | --- | --- |
| Transistor emitter connects to | +V | 0 V |
| When ON, the output wire is | Pulled to approximately +V | Pulled to approximately 0 V |
| When OFF, the output wire is | Floating (high impedance) | Floating (high impedance) |
| Load connects between | Output and 0 V | +V and output |
| Current at the output terminal | Flows out | Flows in |
| Complementary receiving input | Sinking input | Sourcing input |
| Common name | Positive switching, high-side | Negative switching, low-side |

**Typical three-wire sensor characteristics** (values vary by model, so check the datasheet):

| Parameter | Typical range |
| --- | --- |
| Supply voltage | 10 to 30 V DC |
| Output saturation (residual) voltage $V_{sat}$ | About 1 to 2.5 V at rated load |
| Off-state leakage current | Below about 10 µA |
| Maximum load current | 100 to 200 mA (some models up to several hundred mA) |
| Protections | Reverse polarity, short circuit, often inductive-load clamp |

For a PNP sensor, the voltage reaching the load is:

$$V_{load} = V_{supply} - V_{sat}$$

For an NPN sensor, the voltage across a load connected to +V is the same expression, because the transistor drops $V_{sat}$ in series with the load. At 24 V and $V_{sat} = 1.5$ V, the load sees 22.5 V.

#### Wire colors and connector pins

IEC 60947-5-2 defines a common color scheme for three- and four-wire sensors, and M12 connectors follow a typical pin assignment.

| Wire color | Function | M12 pin (typical) |
| --- | --- | --- |
| Brown (BN) | +V supply | 1 |
| White (WH) | Second output or complementary output (four-wire), where fitted | 2 |
| Blue (BU) | 0 V | 3 |
| Black (BK) | Primary output | 4 |
| Gray (GY) | Teach, sync, or auxiliary, where fitted | 5 |

Always verify against the sensor datasheet, because the white wire in particular is used differently across manufacturers.

#### Normally open, normally closed, and complementary outputs

A sensor's logic describes its output when the target is present or absent.

| Output logic | Output state with target present | Output state with target absent |
| --- | --- | --- |
| Normally open (NO), "light-on" for photoelectrics | Active (switched) | Inactive |
| Normally closed (NC), "dark-on" for photoelectrics | Inactive | Active |
| Complementary (four-wire, one NO and one NC) | One active, one inactive | The reverse |

An NC logic output is commonly chosen where a cut wire or sensor failure should read as "target absent" and be treated as a fault.

### Discrete Input Modules

#### Sinking and sourcing inputs

A discrete input module presents a resistive or current-limited path, usually through an optocoupler LED, between the input terminal and the common. The common's wiring decides the direction of current.

| Input type | Module common wired to | Current direction at the terminal | Compatible field device |
| --- | --- | --- | --- |
| Sinking | 0 V | Into the input terminal | PNP sensor, or a contact switching +24 V to the input |
| Sourcing | +24 V | Out of the input terminal | NPN sensor, or a contact switching the input to 0 V |
| Bidirectional / selectable | Either (set per group) | Depends on the common wiring | Either, but one group must use one scheme |

Many modules group channels (for example 8 or 16 per common), and each group is wired to a single polarity. Inputs that use two antiparallel optocoupler LEDs accept either polarity.

(svg_diagram) Input wiring: sinking versus sourcing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img" font-family="sans-serif" font-size="12">
<title>Sinking and Sourcing Input Wiring (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="currentColor">Sinking and Sourcing Input Wiring (svg_diagram)</text>

<text x="20" y="48" font-weight="bold" fill="currentColor">A: PNP sensor to sinking input</text>

<line x1="20" y1="70" x2="400" y2="70" stroke="currentColor" stroke-width="2" />

<text x="20" y="64" fill="currentColor">+24 V</text>

<line x1="20" y1="280" x2="400" y2="280" stroke="currentColor" stroke-width="2" />

<text x="20" y="298" fill="currentColor">0 V</text>

<rect x="50" y="110" width="110" height="100" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="105" y="155" text-anchor="middle" fill="currentColor">PNP sensor</text>

<text x="105" y="173" text-anchor="middle" fill="currentColor">(sources out)</text>

<line x1="105" y1="70" x2="105" y2="110" stroke="currentColor" stroke-width="2" />

<text x="112" y="95" font-size="11" fill="currentColor">BN +V</text>

<line x1="105" y1="210" x2="105" y2="280" stroke="currentColor" stroke-width="2" />

<text x="112" y="250" font-size="11" fill="currentColor">BU 0 V</text>

<line x1="160" y1="160" x2="260" y2="160" stroke="currentColor" stroke-width="2" />

<text x="172" y="152" font-size="11" fill="currentColor">BK OUT</text>

<polygon points="215,154 227,160 215,166" fill="currentColor" />

<rect x="260" y="110" width="130" height="120" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="325" y="135" text-anchor="middle" fill="currentColor">Sinking input</text>

<text x="325" y="185" text-anchor="middle" font-size="11" fill="currentColor">R_in + opto LED</text>

<line x1="325" y1="230" x2="325" y2="280" stroke="currentColor" stroke-width="2" />

<text x="332" y="258" font-size="11" fill="currentColor">COM</text>

<text x="20" y="318" fill="currentColor">Current flows INTO the input terminal.</text>

<text x="450" y="48" font-weight="bold" fill="currentColor">B: NPN sensor to sourcing input</text>

<line x1="450" y1="70" x2="830" y2="70" stroke="currentColor" stroke-width="2" />

<text x="450" y="64" fill="currentColor">+24 V</text>

<line x1="450" y1="280" x2="830" y2="280" stroke="currentColor" stroke-width="2" />

<text x="450" y="298" fill="currentColor">0 V</text>

<rect x="470" y="110" width="130" height="120" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="535" y="135" text-anchor="middle" fill="currentColor">Sourcing input</text>

<text x="535" y="185" text-anchor="middle" font-size="11" fill="currentColor">R_in + opto LED</text>

<line x1="535" y1="70" x2="535" y2="110" stroke="currentColor" stroke-width="2" />

<text x="542" y="95" font-size="11" fill="currentColor">COM</text>

<line x1="600" y1="160" x2="700" y2="160" stroke="currentColor" stroke-width="2" />

<text x="618" y="152" font-size="11" fill="currentColor">OUT</text>

<polygon points="660,154 648,160 660,166" fill="currentColor" />

<rect x="700" y="110" width="110" height="100" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="755" y="155" text-anchor="middle" fill="currentColor">NPN sensor</text>

<text x="755" y="173" text-anchor="middle" fill="currentColor">(sinks out)</text>

<line x1="755" y1="70" x2="755" y2="110" stroke="currentColor" stroke-width="2" />

<text x="762" y="95" font-size="11" fill="currentColor">BN +V</text>

<line x1="755" y1="210" x2="755" y2="280" stroke="currentColor" stroke-width="2" />

<text x="762" y="250" font-size="11" fill="currentColor">BU 0 V</text>

<text x="450" y="318" fill="currentColor">Current flows OUT of the input terminal.</text>

</svg>

#### Input electrical characteristics

IEC 61131-2 classifies 24 V DC digital inputs into three types by their threshold behavior. The values below are commonly cited summaries, so confirm them against the standard edition and the module datasheet.

| Type | Typical use | ON-state voltage | ON-state current | OFF-state voltage | OFF-state current |
| --- | --- | --- | --- | --- | --- |
| Type 1 | Three-wire proximity sensors, general use | 15 to 30 V | 2 to 15 mA | −3 to 5 V | 0.5 mA or less |
| Type 2 | Mechanical contacts needing wetting current | 15 to 30 V | 6 to 30 mA | −3 to 5 V | 1.5 mA or less |
| Type 3 | Two-wire sensors with leakage and residual voltage | 11 to 30 V | 2 to 9 mA | −3 to 11 V | 1.5 mA or less |

For a resistive input model, the current drawn when ON is approximately:

$$I_{in} \approx \frac{V_{supply} - V_{sat}}{R_{in}}$$

Some modules use a constant-current input stage instead of a plain resistor, so the actual current is then nearly independent of voltage.

**Example**

A module with $R_{in} = 3.3\ \text{k}\Omega$ is driven by a PNP sensor with $V_{sat} = 1.5$ V from a 24 V supply:

$$I_{in} = \frac{24 - 1.5}{3300} \approx 6.8\ \text{mA}$$

This exceeds the 2 mA minimum ON current of a Type 1 input and the applied voltage of 22.5 V is above the 15 V ON threshold, so the input switches reliably. The power drawn per ON channel from the field supply is approximately $P = V \cdot I = 22.5 \times 0.0068 \approx 0.15$ W.

### Discrete Output Modules

#### Sourcing and sinking outputs

| Output type | Also called | Switches | Load connected between | Current at the terminal |
| --- | --- | --- | --- | --- |
| Sourcing | PNP, high-side | +V to the load | Output terminal and 0 V | Out of the terminal |
| Sinking | NPN, low-side | Load to 0 V | +V and the output terminal | Into the terminal |
| Relay (dry contact) | Electromechanical | An isolated contact | Any suitable circuit | Either direction, AC or DC |
| Triac / solid-state AC | AC output | AC line to the load | Line and neutral | AC only |

(svg_diagram) Output wiring: sourcing versus sinking

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img" font-family="sans-serif" font-size="12">
<title>Sourcing and Sinking Output Wiring (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="currentColor">Sourcing and Sinking Output Wiring (svg_diagram)</text>

<text x="20" y="48" font-weight="bold" fill="currentColor">A: Sourcing (PNP) output</text>

<line x1="20" y1="70" x2="400" y2="70" stroke="currentColor" stroke-width="2" />

<text x="20" y="64" fill="currentColor">+24 V</text>

<line x1="20" y1="280" x2="400" y2="280" stroke="currentColor" stroke-width="2" />

<text x="20" y="298" fill="currentColor">0 V</text>

<rect x="50" y="100" width="140" height="130" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="120" y="125" text-anchor="middle" fill="currentColor">Sourcing output</text>

<text x="120" y="143" text-anchor="middle" font-size="11" fill="currentColor">(PNP, high-side)</text>

<line x1="120" y1="70" x2="120" y2="100" stroke="currentColor" stroke-width="2" />

<text x="127" y="90" font-size="11" fill="currentColor">+V</text>

<line x1="120" y1="230" x2="120" y2="280" stroke="currentColor" stroke-width="2" />

<text x="127" y="258" font-size="11" fill="currentColor">0 V</text>

<line x1="190" y1="170" x2="300" y2="170" stroke="currentColor" stroke-width="2" />

<text x="205" y="162" font-size="11" fill="currentColor">OUT</text>

<polygon points="245,164 257,170 245,176" fill="currentColor" />

<rect x="300" y="150" width="80" height="40" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="340" y="175" text-anchor="middle" fill="currentColor">Load</text>

<line x1="340" y1="190" x2="340" y2="280" stroke="currentColor" stroke-width="2" />

<text x="20" y="318" fill="currentColor">Current flows OUT of the output terminal. Load returns to 0 V.</text>

<text x="450" y="48" font-weight="bold" fill="currentColor">B: Sinking (NPN) output</text>

<line x1="450" y1="70" x2="830" y2="70" stroke="currentColor" stroke-width="2" />

<text x="450" y="64" fill="currentColor">+24 V</text>

<line x1="450" y1="280" x2="830" y2="280" stroke="currentColor" stroke-width="2" />

<text x="450" y="298" fill="currentColor">0 V</text>

<line x1="520" y1="70" x2="520" y2="110" stroke="currentColor" stroke-width="2" />

<rect x="480" y="110" width="80" height="40" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="520" y="135" text-anchor="middle" fill="currentColor">Load</text>

<line x1="520" y1="150" x2="520" y2="170" stroke="currentColor" stroke-width="2" />

<line x1="520" y1="170" x2="650" y2="170" stroke="currentColor" stroke-width="2" />

<polygon points="590,164 602,170 590,176" fill="currentColor" />

<text x="560" y="162" font-size="11" fill="currentColor">OUT</text>

<rect x="650" y="100" width="140" height="130" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="720" y="125" text-anchor="middle" fill="currentColor">Sinking output</text>

<text x="720" y="143" text-anchor="middle" font-size="11" fill="currentColor">(NPN, low-side)</text>

<line x1="720" y1="70" x2="720" y2="100" stroke="currentColor" stroke-width="2" />

<text x="727" y="90" font-size="11" fill="currentColor">+V</text>

<line x1="720" y1="230" x2="720" y2="280" stroke="currentColor" stroke-width="2" />

<text x="727" y="258" font-size="11" fill="currentColor">0 V</text>

<text x="450" y="318" fill="currentColor">Current flows INTO the output terminal. Load connects to +24 V.</text>

</svg>

#### Output module ratings to check

| Parameter | Why it matters |
| --- | --- |
| Rated current per channel | Typical values range from about 0.5 A to 2 A. Exceeding it trips protection or damages the stage |
| Rated current per group or per module | The sum of simultaneously ON channels is often limited below the sum of channel ratings (derating) |
| ON-state voltage drop | Reduces the voltage available at the load, typically a fraction of a volt to about 1 V |
| OFF-state leakage current | Can hold high-impedance loads (LEDs, neon lamps, small relays, PLC inputs) falsely ON |
| Inrush capability | Incandescent lamps and capacitive loads draw several times the steady-state current at switch-on |
| Short-circuit protection | Electronic limiting or tripping, with an automatic or manual reset |
| Inductive clamp energy | Limits how much coil energy the module can absorb without an external diode |
| Switching frequency | Matters for PWM, pulse, and high-speed outputs |

#### Inductive loads

Relay coils, solenoids, and contactor coils store energy $E = \frac{1}{2}LI^{2}$. When the switch opens, the collapsing field produces a voltage spike that can damage a transistor output. A flyback (freewheel) diode connected across the coil, with its cathode toward the more positive terminal, gives the current a path to decay.

| Method | Effect |
| --- | --- |
| Flyback diode | Cheap and effective, but it lengthens the release (drop-out) time of relays and solenoids |
| Diode plus Zener in series | Faster release, with a clamp voltage set by the Zener |
| Varistor or RC snubber | Used across coils or contacts, more common for AC loads |
| Module-internal clamp | Often built into outputs for small inductive loads, so check the stated clamp energy |

Whether an external diode is required depends on the module and the load, so follow the output module datasheet.

#### High-side versus low-side switching in practice

| Aspect | Sourcing (PNP, high-side) | Sinking (NPN, low-side) |
| --- | --- | --- |
| Load reference | Load sits at 0 V when OFF | Load sits at +24 V even when OFF |
| Wire shorted to ground | Output shorts to 0 V and the protection acts, but the load is not energized | The load is energized, causing unintended actuation |
| Wire shorted to +24 V | Load may be energized by the short | The output is held at +24 V and the load is OFF |
| Common ground reference | Loads share the 0 V return | Loads share the +24 V rail |

### Compatibility Matrix

| Field device | Input module | Result |
| --- | --- | --- |
| PNP sensor | Sinking input | Works |
| NPN sensor | Sourcing input | Works |
| PNP sensor | Sourcing input | Input stays OFF, because the sensor can only push current toward +V and the input needs a path to 0 V. Typically no damage |
| NPN sensor | Sinking input | Input stays OFF, because the sensor can only pull to 0 V and the input is already referenced to 0 V. Typically no damage |
| Dry contact | Sinking input | Wire the contact between +24 V and the input |
| Dry contact | Sourcing input | Wire the contact between the input and 0 V |
| Either sensor type | Bidirectional or selectable-common input | Works if the common is wired to match, and one group must use one polarity |

For the output direction, a sourcing output drives loads (including another device's sinking input) that return to 0 V, and a sinking output drives loads that connect to +24 V.

### Two-Wire Sensors and NAMUR Sensors

**Two-wire DC sensors** are connected in series with the load, so they carry their own operating current through the circuit.

| Parameter | Typical consideration |
| --- | --- |
| Residual (voltage) drop | Often 3 to 6 V when ON, which reduces the voltage seen by the input |
| Minimum load current | Needs a few mA to operate reliably |
| OFF-state leakage current | Often 0.5 to 2 mA and can falsely activate a high-sensitivity input |
| Preferred input type | IEC 61131-2 Type 3, which tolerates higher leakage and a lower ON current |

**NAMUR sensors** (IEC 60947-5-6) are two-wire proximity sensors that change their *current* between defined levels, powered from an 8.2 V source through a resistor. They are used mainly in hazardous areas and need a NAMUR switch amplifier or a NAMUR-capable input. The current thresholds also allow the amplifier to detect a wire break (very low current) and a short circuit (high current). Connecting a NAMUR sensor directly to a standard 24 V input will not work.

### Leakage Current and Bleeder Resistors

When a device with leakage current $I_{leak}$ (a two-wire sensor or a transistor output in the OFF state) drives an input of resistance $R_{in}$, the voltage developed at the input while the device is OFF is:

$$V_{leak} = I_{leak}\,R_{in}$$

If $V_{leak}$ exceeds the OFF-state voltage limit $V_{off,max}$ of the input, the input can read ON when it should read OFF. A bleeder resistor $R_b$ in parallel with the input diverts the leakage. With a margin factor $k<1$, the target parallel resistance is:

$$R_{par} = \frac{k\,V_{off,max}}{I_{leak}}$$

and the required bleeder is:

$$R_b \le \left(\frac{1}{R_{par}} - \frac{1}{R_{in}}\right)^{-1}$$

Choose the next standard value at or below this result. The bleeder dissipates $P = V^{2}/R_b$ when the circuit is energized, so size its power rating accordingly. This model assumes a resistive input, and it does not apply directly to constant-current input stages.

**Example**

A leaky sensor has $I_{leak} = 2$ mA and drives a Type 1 input with $R_{in} = 3.3\ \text{k}\Omega$ and $V_{off,max} = 5$ V.

- Without a bleeder: $V_{leak} = 0.002 \times 3300 = 6.6$ V, which is above 5 V, so the input can false-trigger.
- With $k = 0.8$: $R_{par} = 4.0 / 0.002 = 2000\ \Omega$ and $R_b \le 5077\ \Omega$.
- Choosing 4.7 kΩ gives $R_{par} \approx 1939\ \Omega$ and $V_{leak} \approx 3.88$ V, with a power of $24^{2}/4700 \approx 0.12$ W, so a 0.25 W or larger resistor is used.

### Regional Conventions and Fault Behavior

PNP sensors with sinking inputs are widely used in Europe, and NPN sensors with sourcing inputs have historically been common in Japan and parts of Asia. North American practice includes both, and many newer designs lean toward PNP with sinking inputs. [Inference] This is a broad generalization that varies by manufacturer, product line, and era.

A commonly cited rationale concerns what a wiring fault does when the 0 V rail is connected to earth ground.

| Fault | PNP sensor with sinking input | NPN sensor with sourcing input |
| --- | --- | --- |
| Signal wire shorts to ground (0 V) | Input reads OFF, with no false activation | Input reads ON, causing a false activation |
| Signal wire shorts to +24 V | Input reads ON | Input reads OFF |
| Signal wire breaks | Input reads OFF | Input reads OFF |

For safety-related functions, neither scheme is sufficient by itself. Safety devices use dual-channel wiring, test pulses, and cross-fault detection, which are outside the scope of standard discrete I/O.

### Power Supply Sizing and Voltage Drop

The field supply must carry the sum of input currents, sensor quiescent currents, and output load currents:

$$I_{total} = \sum I_{in} + \sum I_{sensor,q} + \sum I_{load}$$

**Example**

A cabinet has 32 inputs (each about 7.3 mA at 24 V through 3.3 kΩ), 32 sensors with 10 mA quiescent current, and 16 outputs each driving 100 mA coils, all assumed ON simultaneously:

$$I_{total} = 32(0.0073) + 32(0.010) + 16(0.100) \approx 0.23 + 0.32 + 1.60 = 2.15\ \text{A}$$

With a 25 % margin this becomes about 2.7 A, so a supply of 3 A or larger is chosen.

Cable voltage drop reduces the voltage at remote loads. For a conductor of resistivity $\rho \approx 0.0172\ \Omega\,\text{mm}^2/\text{m}$ (copper at 20 °C), length $L$, and cross-section $A$:

$$R = \frac{\rho L}{A}, \qquad \Delta V = I\,(2R)$$

For 100 m of 0.75 mm² cable, $R \approx 2.29\ \Omega$ per conductor, and carrying 0.2 A the round-trip drop is approximately $0.2 \times 4.59 \approx 0.92$ V. Resistance rises with temperature, so field conditions will be worse than the 20 °C figure. IEC 61131-2 systems are commonly specified for a 24 V nominal supply with a continuous range of roughly 19.2 to 28.8 V, so budget the drop against the lower end.

### Mixed NPN and PNP Systems

When devices of opposite polarity must be combined, the usual approaches are:

| Approach | Description |
| --- | --- |
| Interposing relay | A relay coil driven by the sensor, with its dry contact wired to the input in either polarity |
| Optocoupler or signal converter module | Converts NPN to PNP (or the reverse) with galvanic isolation |
| Selectable-common input | Wire the input group's common to match the sensor type |
| Replace the sensor | Many sensor families offer both PNP and NPN versions of the same model, or a selectable output |
| Bidirectional input module | Accepts either polarity on each channel |

IO-Link devices operate in SIO mode as standard digital inputs or outputs, behaving as PNP or NPN according to configuration, so their polarity should be checked in the same way.

### Input Filtering, Response Time, and Cable Effects

- Input modules apply a **filter time** to reject contact bounce and noise. It is typically configurable from sub-millisecond to tens of milliseconds, with the range depending on the vendor. A longer filter increases the minimum detectable pulse width.
- High-speed counting and encoder inputs bypass or shorten filtering, and they may require NPN/PNP-specific wiring and shielded cable.
- Cable capacitance and induced voltage on long, unshielded runs beside power cables can cause nuisance activations, so use shielded cable where the environment demands it and keep signal wiring away from motor and drive cables.
- When a sensor has a pulsed or test-signal output, the filter time must accommodate it.

### Code Example: Compatibility and Leakage Check

The following Python sketch checks polarity compatibility, the ON and OFF states, and the bleeder resistor selection for a simple resistive input model. Requires Python 3.8 or later.

```python
from dataclasses import dataclass


@dataclass
class InputModule:
    name: str
    kind: str          # "sinking" or "sourcing"
    r_in_ohm: float
    v_on_min: float
    v_off_max: float
    i_on_min_ma: float


@dataclass
class Sensor:
    name: str
    kind: str          # "PNP" or "NPN"
    v_sat: float
    i_leak_ma: float


E12 = [1.0, 1.2, 1.5, 1.8, 2.2, 2.7, 3.3, 3.9, 4.7, 5.6, 6.8, 8.2]


def e12_below(value):
    best = None
    for decade in (1, 10, 100, 1000, 10000, 100000):
        for m in E12:
            r = round(m * decade, 1)
            if r <= value and (best is None or r > best):
                best = r
    return best


def compatible(module, sensor):
    return ((module.kind == "sinking" and sensor.kind == "PNP") or
            (module.kind == "sourcing" and sensor.kind == "NPN"))


def bleeder(module, sensor, v_supply=24.0, margin=0.8):
    target_v = margin * module.v_off_max
    r_par = target_v / (sensor.i_leak_ma / 1000.0)
    r_b = 1.0 / (1.0 / r_par - 1.0 / module.r_in_ohm)
    r_std = e12_below(r_b)
    r_eff = 1.0 / (1.0 / r_std + 1.0 / module.r_in_ohm)
    v_off = sensor.i_leak_ma / 1000.0 * r_eff
    power = v_supply ** 2 / r_std
    return r_b, r_std, v_off, power


def evaluate(module, sensor, v_supply=24.0):
    print(f"{sensor.name} -> {module.name}")
    if not compatible(module, sensor):
        print("  Compatibility : NO (sensor polarity does not match the input type)")
        return
    v_applied = v_supply - sensor.v_sat
    i_on = v_applied / module.r_in_ohm * 1000.0
    v_leak = sensor.i_leak_ma / 1000.0 * module.r_in_ohm
    on_ok = v_applied >= module.v_on_min and i_on >= module.i_on_min_ma
    off_ok = v_leak <= module.v_off_max
    print("  Compatibility : yes")
    print(f"  ON state      : {v_applied:.2f} V, {i_on:.2f} mA -> {'OK' if on_ok else 'FAIL'}")
    print(f"  OFF state     : {v_leak:.2f} V leakage -> {'OK' if off_ok else 'FAIL'}")
    if not off_ok:
        r_b, r_std, v_off, p = bleeder(module, sensor, v_supply)
        print(f"  Bleeder       : need R <= {r_b:.0f} ohm, choose {r_std:.0f} ohm (E12), "
              f"OFF voltage {v_off:.2f} V, power {p:.3f} W")


if __name__ == "__main__":
    module = InputModule("Sinking DI (Type 1)", "sinking", 3300.0, 15.0, 5.0, 2.0)
    evaluate(module, Sensor("PNP proximity", "PNP", 1.5, 0.01))
    evaluate(module, Sensor("NPN proximity", "NPN", 1.5, 0.01))
    evaluate(module, Sensor("Leaky PNP-type sensor", "PNP", 4.0, 2.0))
```

**Output**



```
PNP proximity -> Sinking DI (Type 1)
  Compatibility : yes
  ON state      : 22.50 V, 6.82 mA -> OK
  OFF state     : 0.03 V leakage -> OK
NPN proximity -> Sinking DI (Type 1)
  Compatibility : NO (sensor polarity does not match the input type)
Leaky PNP-type sensor -> Sinking DI (Type 1)
  Compatibility : yes
  ON state      : 20.00 V, 6.06 mA -> OK
  OFF state     : 6.60 V leakage -> FAIL
  Bleeder       : need R <= 5077 ohm, choose 4700 ohm (E12), OFF voltage 3.88 V, power 0.123 W
```

The model is a simplification. Real modules have LED forward voltage, constant-current stages, and temperature dependence, so confirm against the module datasheet.

### Selection Workflow

```mermaid
flowchart TD
    A["Identify the module input type: sinking or sourcing"] --> B{"Which type is the module input?"}
    B -->|"Sinking input (common at 0 V)"| C["Use PNP sensors or sourcing outputs"]
    B -->|"Sourcing input (common at +24 V)"| D["Use NPN sensors or sinking outputs"]
    B -->|"Selectable common"| E["Wire the common to match the sensor and keep the group consistent"]
    C --> F{"Sensor leakage and residual voltage within input limits?"}
    D --> F
    E --> F
    F -->|"No"| G["Add bleeder resistor or choose a different input type or sensor"]
    F -->|"Yes"| H["Check supply sizing, cable voltage drop, and filter time"]
    G --> H
    H --> I["Commission: measure ON and OFF voltages and verify the status bits"]
```

### Commissioning and Verification

1. Confirm the **input and output type** (sinking, sourcing, or selectable) from the module wiring diagram, and note which group common is wired to which rail.
2. Confirm each field device's **polarity** (PNP, NPN, dry contact, relay) and its NO or NC logic.
3. Measure the **supply voltage** at the module and at the farthest field device, and confirm both are inside the specified range.
4. For each input, measure the **voltage at the terminal** with the sensor in the ON and OFF states, and compare the results with the module's thresholds.
5. Confirm that the **status bit** in the controller matches the physical state, and test both states of every device.
6. For outputs, verify that the load operates, measure the **OFF-state voltage** across the load to detect leakage, and check the per-group current.
7. Check **fault behavior**: disconnect a signal wire and confirm that the controller sees the expected state or raises a diagnostic where the module supports wire-break detection.
8. Record polarity, group commons, and test results on the loop or I/O wiring documentation.

Before using forcing or output override functions, confirm the effect on the machine and on any interlocks.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Input never turns ON | Sensor polarity mismatch (PNP on a sourcing input or NPN on a sinking input), common wired to the wrong rail, no sensor supply | Verify polarity, check group common wiring, measure sensor supply and output |
| Input always ON | Leaky two-wire sensor, short to +24 V (sinking input) or short to 0 V (sourcing input), wrong NC/NO logic | Measure the OFF-state voltage, add a bleeder, check wiring |
| Input flickers or intermittent | Marginal supply voltage, loose terminal, noise coupling, filter time too short | Measure under load, re-torque terminals, review cable routing and filtering |
| Output does not energize the load | Wrong output type for the load, group current exceeded, protection tripped, blown fuse | Verify high-side or low-side wiring, check the diagnostic status and fuses |
| Load glows or stays weakly energized when OFF | Output leakage current into a high-impedance load | Add a bypass resistor or a load with lower impedance |
| Load unexpectedly ON (low-side outputs) | Wire fault to ground energizing the load | Insulation test and inspect the load wiring |
| Relay or solenoid releases slowly | Flyback diode across the coil | Use a diode plus Zener or another clamp if release time matters |
| Nuisance trips of output protection | Lamp or capacitor inrush, short circuit | Check inrush ratings and the wiring |

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Assuming sinking or sourcing means the same thing for every vendor | Wrong wiring | Use the module's wiring diagram and verify polarity with a meter |
| Mixing PNP and NPN on one input group | Some channels never activate | Keep one polarity per group, or use a selectable or bidirectional module |
| Ignoring two-wire sensor leakage | Input stuck ON | Select a Type 3 input, or add a bleeder resistor |
| Exceeding per-group output current | Overload trips or overheating | Apply the derating tables and spread loads across groups |
| Omitting suppression on DC inductive loads | Voltage spikes damage outputs and cause noise | Fit a flyback diode or an equivalent clamp where required |
| Using a NAMUR sensor on a standard 24 V input | No valid signal | Use a NAMUR amplifier or compatible input |
| Treating wiring polarity as the only issue | Missed voltage drop and supply problems | Verify supply sizing and terminal voltage at the field device |
| Using standard discrete I/O for safety functions | Undetected dangerous failures | Use certified safety inputs and outputs with dual-channel wiring |

### Design Checklist

1. List every field device with its **polarity**, current rating, leakage, and NO or NC logic.
2. Select the **input module type** (sinking, sourcing, or selectable) that suits the dominant sensor type, and keep the polarity consistent per group.
3. Check each input against the module's **ON and OFF thresholds**, including residual voltage and leakage.
4. Check each output against channel and group current limits, **inrush**, **leakage**, and inductive suppression.
5. Size the **24 V supply** with margin, and verify **cable voltage drop** at the farthest device.
6. Decide the **fault-safe state** for each signal and choose NO or NC logic accordingly.
7. Plan the **grounding** of the 0 V rail, shielding, and routing away from noise sources.
8. Document polarity, group commons, and terminal assignments on the I/O wiring diagrams.

Thresholds, current ratings, and terminology differ between manufacturers and models, so confirm them in the datasheets and manuals of the installed equipment.

**Conclusion**

Sinking and sourcing describe the direction of current at a terminal, and NPN and PNP describe the transistor polarity that produces it. A PNP device sources current and pairs with a sinking input, and an NPN device sinks current and pairs with a sourcing input. Most field problems come from mismatched polarity, vendor naming confusion, uncontrolled leakage current, and supply or cabling limits rather than from the sensors themselves. Verifying the polarity by measurement, checking ON and OFF thresholds against sensor leakage, sizing the supply with margin, and understanding how wiring faults behave in each scheme prevent the majority of commissioning and maintenance issues.

**Related Topics**

- Current loop signaling: 4 to 20 mA
- Voltage signals: 0 to 10 V and variants
- Two-wire, three-wire, and four-wire transmitters
- IEC 61131-2 digital input types and electrical characteristics
- IO-Link SIO mode and smart sensor communication
- Inductive load suppression: flyback diodes, snubbers, and varistors
- NAMUR sensors and switch amplifiers for hazardous areas
- Safety I/O: dual-channel wiring, OSSD outputs, and cross-fault detection
- Relay and solid-state output modules: selection and derating
- High-speed inputs, encoders, and pulse counting
- Grounding, shielding, and EMC for discrete signal cabling