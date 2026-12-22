## Digital Input Types for AC and DC Signals


### Overview

A *digital input module* (also called a discrete input module) converts a two-state field signal, such as a pushbutton, limit switch, proximity sensor, or contactor auxiliary contact, into a logic-level bit that the PLC can read. The processor reads each bit as part of its *scan cycle*, the repeating sequence in which a PLC reads inputs, executes the user program, writes outputs, and performs housekeeping.

Each input channel performs five jobs:

1. **Sense** the field voltage and decide whether it represents ON or OFF, using defined voltage and current thresholds.
2. **Limit current** with a resistor or a capacitive dropper, so the field circuit is not overloaded.
3. **Condition** the signal with a filter that rejects noise, contact bounce, and brief transients.
4. **Isolate** the field wiring from the processor logic, usually with an optocoupler.
5. **Report** the state to the backplane and to a status LED.

The main design decision is the electrical type of the input: DC or AC, and, for DC, sinking or sourcing. The input type must match the field device. A mismatch causes inputs that never turn ON, inputs that never turn OFF, or damaged components.

> Voltage thresholds, currents, filter times, and isolation ratings vary by manufacturer, module, and revision. Treat the numbers in this reference as representative values for explanation, and confirm them against the module datasheet and wiring diagram before design or installation.

### Digital Input Signal Chain

```mermaid
flowchart LR
    A["Field device: contact, sensor, switch"] --> B["Field wiring and terminals"]
    B --> C["Input protection: surge, reverse polarity"]
    C --> D["Current limiting: resistor or capacitor"]
    D --> E["Threshold detection and filter"]
    E --> F["Optocoupler isolation barrier"]
    F --> G["Module logic and status LED"]
    G --> H["Backplane or network interface"]
    H --> I["Input image table read at start of scan"]
```

### Classification of Digital Inputs

| Category | Typical Nominal Voltage | Typical Application | Polarity Sensitive |
| --- | --- | --- | --- |
| DC, sinking | 24 VDC | Most modern sensors (PNP outputs) and switches wired to +24 V | Yes |
| DC, sourcing | 24 VDC | NPN sensors and switches wired to 0 V | Yes |
| DC, bidirectional (source/sink selectable) | 24 VDC | Mixed device types, retrofit work | No |
| DC, other voltages | 5 V (TTL), 12 V, 48 VDC, 125 VDC | Logic-level devices, telecom, utility and substation signals | Usually |
| AC | 24, 120, 240 VAC | Motor starter auxiliaries, legacy limit switches, relay contacts at mains voltage | No |
| AC/DC universal | 24 or 120 V AC/DC | Mixed or retrofit installations | No |
| NAMUR | About 8.2 VDC supply with series resistance | Intrinsically safe inductive sensors in hazardous areas | Yes |
| High-speed / counter | 5 V TTL, 24 V HTL, RS-422 differential | Encoders, pulse trains | Yes |

### DC Input Modules

#### Operating Principle

A DC input channel places a current-limiting resistor in series with the light-emitting diode (LED) of an optocoupler. When the applied voltage is high enough, the LED current rises above the detection threshold and the opto output transistor turns on. The signal then passes through a filter to the module logic.

The channel input current is:

$$I_{in} = \frac{V_{in} - V_{LED}}{R_{in}}$$

where $V_{in}$ is the voltage at the terminal, $V_{LED}$ is the forward voltage of the optocoupler LED (roughly 1.0 to 1.5 V), and $R_{in}$ is the series resistance.

**Example**

A 24 VDC input has $R_{in} = 4.7\,k\Omega$ and $V_{LED} = 1.2\,V$.

- Input current: $I_{in} = \frac{24 - 1.2}{4700} = 4.85\,mA$
- Power per channel: $P \approx 24 \times 0.00485 = 0.116\,W$
- A 16-channel module with every input ON draws $16 \times 4.85 = 77.6\,mA$ from the field supply and dissipates about 1.9 W of input power.

This per-channel current matters when sizing the field power supply and when judging heat inside the enclosure.

#### IEC 61131-2 Input Types for 24 VDC

The IEC 61131-2 standard defines three classes of 24 VDC digital input, characterized by threshold voltages and currents. The values below summarize commonly cited figures. Confirm them against the current edition of the standard and the module datasheet.

| Parameter | Type 1 | Type 2 | Type 3 |
| --- | --- | --- | --- |
| ON voltage (minimum) | 15 V | 15 V | 11 V |
| OFF voltage (maximum) | 5 V | 5 V | 5 V |
| ON current (minimum) | 2 mA | 6 mA | 2 mA |
| OFF current (maximum) | 0.5 mA | 2 mA | 1.5 mA |
| Maximum input current | 15 mA | 30 mA | 15 mA |
| Typical intent | Mechanical contacts, low power | Mechanical contacts needing higher wetting current, noisy environments | 2-wire proximity sensors with leakage current |

Between the OFF and ON thresholds is the *transition region*, where the input state is undefined. Field devices should be selected so that their output voltage never rests in this region.

Practical interpretation:

- **Type 1** is the lowest-power class. It suits clean contacts and low-leakage devices.
- **Type 2** draws more current, which helps break through oxide films on mechanical contacts (*wetting current*) and improves noise immunity. The higher OFF-current limit means a leaking device can sometimes cause a false ON.
- **Type 3** accepts the leakage current of 2-wire electronic sensors without false ON conditions, at the cost of a lower OFF-state noise margin.

#### Sinking and Sourcing Inputs

These terms describe the direction of conventional current at the input terminal.

- A **sinking input** lets current flow *into* the input terminal and return through the module common (COM), which connects to 0 V. The field device must therefore *source* current by connecting the terminal to +24 V. PNP sensors and switches wired to +24 V suit a sinking input.
- A **sourcing input** pushes current *out of* the input terminal toward the field device. The module common connects to +24 V. The field device must *sink* that current by connecting the terminal to 0 V. NPN sensors and switches wired to 0 V suit a sourcing input.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 390" width="800" height="390" font-family="Arial, Helvetica, sans-serif">
<title>Sinking and Sourcing DC Inputs (svg_diagram)</title>
<rect x="0" y="0" width="800" height="390" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Sinking and Sourcing DC Inputs (svg_diagram)</text>
<line x1="400" y1="34" x2="400" y2="375" stroke="#bdbdbd" stroke-dasharray="4 4" />
<text x="205" y="44" text-anchor="middle" font-size="13" font-weight="bold" fill="#0d47a1">Sinking input + PNP sensor</text>
<text x="605" y="44" text-anchor="middle" font-size="13" font-weight="bold" fill="#1b5e20">Sourcing input + NPN sensor</text>
<text x="50" y="54" font-size="11" fill="#c62828">+24 V</text>
<line x1="50" y1="60" x2="120" y2="60" stroke="#c62828" stroke-width="2" />
<line x1="120" y1="60" x2="120" y2="95" stroke="#c62828" stroke-width="2" />
<rect x="70" y="95" width="100" height="60" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="120" y="121" text-anchor="middle" font-size="12" fill="#1a1a1a">PNP sensor</text>
<text x="120" y="138" text-anchor="middle" font-size="11" fill="#1a1a1a">(sources current)</text>
<line x1="170" y1="125" x2="230" y2="125" stroke="#424242" stroke-width="2" />
<polygon points="198,120 208,125 198,130" fill="#e65100" />
<text x="190" y="115" font-size="11" fill="#e65100">I</text>
<rect x="230" y="90" width="140" height="200" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="300" y="106" text-anchor="middle" font-size="11" font-weight="bold" fill="#0d47a1">Sinking input module</text>
<text x="236" y="119" font-size="11" fill="#1a1a1a">IN</text>
<line x1="230" y1="125" x2="300" y2="125" stroke="#424242" stroke-width="2" />
<line x1="300" y1="125" x2="300" y2="135" stroke="#424242" stroke-width="2" />
<rect x="280" y="135" width="40" height="28" fill="#ffffff" stroke="#1565c0" />
<text x="300" y="154" text-anchor="middle" font-size="12" fill="#1a1a1a">R</text>
<line x1="300" y1="163" x2="300" y2="183" stroke="#424242" stroke-width="2" />
<rect x="280" y="183" width="40" height="28" fill="#ffffff" stroke="#1565c0" />
<text x="300" y="201" text-anchor="middle" font-size="11" fill="#1a1a1a">Opto</text>
<line x1="300" y1="211" x2="300" y2="290" stroke="#424242" stroke-width="2" />
<text x="306" y="282" font-size="11" fill="#1a1a1a">COM</text>
<line x1="300" y1="290" x2="300" y2="330" stroke="#1a1a1a" stroke-width="2" />
<line x1="50" y1="330" x2="300" y2="330" stroke="#1a1a1a" stroke-width="2" />
<line x1="120" y1="155" x2="120" y2="330" stroke="#1a1a1a" stroke-width="2" />
<text x="50" y="324" font-size="11" fill="#1a1a1a">0 V</text>
<text x="205" y="358" text-anchor="middle" font-size="11" fill="#1a1a1a">Current flows into IN and returns through COM to 0 V</text>
<text x="450" y="54" font-size="11" fill="#c62828">+24 V</text>
<line x1="450" y1="60" x2="700" y2="60" stroke="#c62828" stroke-width="2" />
<line x1="520" y1="60" x2="520" y2="225" stroke="#c62828" stroke-width="2" />
<rect x="470" y="225" width="100" height="60" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="520" y="252" text-anchor="middle" font-size="12" fill="#1a1a1a">NPN sensor</text>
<text x="520" y="269" text-anchor="middle" font-size="11" fill="#1a1a1a">(sinks current)</text>
<line x1="700" y1="60" x2="700" y2="90" stroke="#c62828" stroke-width="2" />
<rect x="630" y="90" width="140" height="200" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="706" y="104" font-size="11" fill="#1a1a1a">COM</text>
<line x1="700" y1="90" x2="700" y2="135" stroke="#424242" stroke-width="2" />
<rect x="680" y="135" width="40" height="28" fill="#ffffff" stroke="#2e7d32" />
<text x="700" y="154" text-anchor="middle" font-size="12" fill="#1a1a1a">R</text>
<line x1="700" y1="163" x2="700" y2="183" stroke="#424242" stroke-width="2" />
<rect x="680" y="183" width="40" height="28" fill="#ffffff" stroke="#2e7d32" />
<text x="700" y="201" text-anchor="middle" font-size="11" fill="#1a1a1a">Opto</text>
<line x1="700" y1="211" x2="700" y2="255" stroke="#424242" stroke-width="2" />
<line x1="700" y1="255" x2="630" y2="255" stroke="#424242" stroke-width="2" />
<text x="636" y="249" font-size="11" fill="#1a1a1a">IN</text>
<text x="700" y="278" text-anchor="middle" font-size="11" font-weight="bold" fill="#1b5e20">Sourcing input module</text>
<line x1="630" y1="255" x2="570" y2="255" stroke="#424242" stroke-width="2" />
<polygon points="602,250 592,255 602,260" fill="#e65100" />
<text x="596" y="245" font-size="11" fill="#e65100">I</text>
<line x1="520" y1="285" x2="520" y2="330" stroke="#1a1a1a" stroke-width="2" />
<line x1="450" y1="330" x2="520" y2="330" stroke="#1a1a1a" stroke-width="2" />
<text x="450" y="324" font-size="11" fill="#1a1a1a">0 V</text>
<text x="605" y="358" text-anchor="middle" font-size="11" fill="#1a1a1a">Current flows out of IN to the sensor, which sinks it to 0 V</text>
</svg>

| Property | Sinking Input | Sourcing Input |
| --- | --- | --- |
| Current direction at IN terminal | Into the terminal | Out of the terminal |
| Module COM connects to | 0 V (negative) | +24 V (positive) |
| Compatible 3-wire sensor | PNP (sourcing output) | NPN (sinking output) |
| Compatible switch wiring | Switch connects IN to +24 V | Switch connects IN to 0 V |
| Active signal level at IN | Positive voltage | Near 0 V |
| Regional preference | IEC and European practice | Common in some Asian and legacy North American systems |

**Naming caution:** Some manufacturers describe the module from the point of view of the field device, or use terms such as "positive common" and "negative common," "P-type" and "N-type," or "plus-switching" and "minus-switching." The same word can mean opposite things between vendors. Before wiring, confirm the polarity of the module COM terminal and the current direction in the module's wiring diagram. When in doubt, check COM polarity with a meter.

**Bidirectional inputs:** Some modules use a dual-LED optocoupler or a bridge rectifier at the input, so they work with either polarity. The COM wiring then selects the mode. These modules simplify retrofits and mixed-device installations, but they typically have slightly different thresholds from dedicated sinking or sourcing channels.

#### Field Device Compatibility

| Field Device | Sinking Input | Sourcing Input | Notes |
| --- | --- | --- | --- |
| Dry mechanical contact | Connect contact between +24 V and IN | Connect contact between IN and 0 V | Either works. Type 2 gives better contact wetting. |
| 3-wire PNP sensor | Compatible | Not compatible | Sensor output switches +24 V. |
| 3-wire NPN sensor | Not compatible | Compatible | Sensor output switches 0 V. |
| 2-wire DC proximity sensor | Compatible (preferably Type 3) | Compatible with correct wiring | Leakage current and voltage drop matter. |
| Relay or contactor auxiliary contact | Compatible | Compatible | Dry contact. |
| Output of another PLC (transistor) | Needs a matching sink/source type | Needs a matching sink/source type | Use a PNP output for a sinking input and an NPN output for a sourcing input. |
| Reed switch or magnetic sensor | Compatible | Compatible | Verify the contact current rating. |

#### Two-Wire Sensor Margin Check

A 2-wire electronic sensor is wired in series with the load and carries power through the input circuit. This causes two effects. In the OFF state, a small *leakage current* (typically a fraction of a milliampere to about 1.7 mA) flows through the input. In the ON state, the sensor has a *voltage drop* (commonly in the range of 3 to 7 V), so the input sees less than the supply voltage.

**Example**

A 24 VDC system has a continuous supply range of 19.2 to 28.8 V. The 2-wire sensor has a 4 V ON-state drop and 1.2 mA leakage. The candidate input module is IEC 61131-2 Type 1 (ON ≥ 15 V, OFF ≤ 5 V, OFF current ≤ 0.5 mA) versus Type 3 (ON ≥ 11 V, OFF current ≤ 1.5 mA).

| Check | Value | Type 1 Limit | Type 1 Result | Type 3 Limit | Type 3 Result |
| --- | --- | --- | --- | --- | --- |
| Worst-case ON voltage at input: $19.2 - 4$ | 15.2 V | ≥ 15 V | Passes with only 0.2 V of margin before wire drop | ≥ 11 V | Passes with 4.2 V margin |
| OFF-state leakage current | 1.2 mA | ≤ 0.5 mA | Fails: false ON likely | ≤ 1.5 mA | Passes |

A Type 1 module is unsuitable for this sensor. A Type 3 module satisfies both checks. If a Type 1 module is the only option, a parallel bleeder resistor can shunt the sensor leakage, but it also reduces the available ON voltage and increases power dissipation.

### AC Input Modules

#### Operating Principle

AC input modules accept mains-level signals such as 120 VAC or 240 VAC. A typical circuit uses a resistor (or a capacitor and resistor network) to drop the voltage and limit current. A bridge rectifier, or a back-to-back LED optocoupler, then converts the alternating current into a unidirectional signal for the optocoupler. Because the signal passes through zero twice per cycle, the circuit includes a filter that holds the detected state across the zero-crossings.

Representative characteristics (vendor-specific):

| Parameter | 24 VAC | 120 VAC | 240 VAC |
| --- | --- | --- | --- |
| Nominal frequency | 50/60 Hz | 50/60 Hz | 50/60 Hz |
| Operating range (typical) | 15–30 V | 79–132 V | 159–265 V |
| ON threshold (typical) | ≥ 14 to 15 V | ≥ 74 to 79 V | ≥ 159 V |
| OFF threshold (typical) | ≤ 5 V | ≤ 20 to 40 V | ≤ 40 to 60 V |
| Input current at rated voltage | 5 to 10 mA | 8 to 15 mA | 8 to 15 mA |
| Typical ON response | 10 to 25 ms | 10 to 25 ms | 10 to 25 ms |
| Typical OFF response | 10 to 50 ms | 10 to 50 ms | 10 to 50 ms |

AC inputs respond more slowly than DC inputs because the module must see a sustained signal over at least part of a cycle. At 60 Hz, one cycle lasts 16.7 ms, and at 50 Hz it lasts 20 ms. The OFF response is often slower than the ON response because the input's internal capacitors must discharge.

#### AC Input Leakage and Bleeder Resistors

The most common AC input problem is a false ON caused by *leakage current*. Sources include:

- Solid-state outputs (triacs) with snubber capacitors
- Neon-lit or LED-lit switches and pilot lamps wired in parallel with the input
- Long cables with capacitive coupling to adjacent energized conductors

A capacitance $C$ carries a current at frequency $f$ and voltage $V$ of:

$$I_{leak} = 2\pi f C V$$

If the leakage exceeds the module's OFF-state current limit, or if the voltage across the input stays above the OFF threshold, the module reads ON when the field device is OFF.

A *bleeder resistor* connected in parallel with the input diverts the leakage current away from the input. Modeling the leakage as a current source $I_{leak}$ in parallel with the input impedance $Z_{in}$ and the bleeder $R_b$, the voltage at the input is:

$$V_{input} = I_{leak} \times \left(R_b \parallel Z_{in}\right)$$

The input remains OFF when $V_{input}$ stays below the OFF threshold $V_{OFF,max}$. This leads to the condition:

$$\frac{1}{R_b} \ge \frac{I_{leak}}{V_{OFF,max}} - \frac{1}{Z_{in}}$$

This is a first-order model. Real triac leakage behaves like a capacitive source, so always confirm with a measurement at the actual input terminals.

**Example**

A triac output with a $0.047\,\mu F$ snubber feeds a 120 VAC, 60 Hz input. The input impedance is about $12\,k\Omega$ (10 mA at 120 V), and the OFF threshold is taken as 20 V.

```python
import math

V = 120.0            # RMS supply voltage (V)
f = 60.0             # Line frequency (Hz)
C = 0.047e-6         # Snubber capacitance (F)
V_off_max = 20.0     # Assumed OFF threshold of the input (V)
Z_in = 12_000.0      # Input impedance (ohm)

I_leak = 2 * math.pi * f * C * V
R_par_max = V_off_max / I_leak                     # Maximum allowed parallel resistance
R_b_max = 1.0 / (1.0 / R_par_max - 1.0 / Z_in)     # Maximum bleeder value

R_b = 22_000.0                                     # Chosen standard value
R_par = (R_b * Z_in) / (R_b + Z_in)
V_input = I_leak * R_par
P_b = V ** 2 / R_b

print(f"Leakage current:        {I_leak * 1000:.2f} mA")
print(f"Max bleeder resistance: {R_b_max / 1000:.1f} kOhm")
print(f"With {R_b / 1000:.0f} kOhm bleeder: {V_input:.1f} V across input")
print(f"Bleeder dissipation:    {P_b:.2f} W")
```

**Output**

```text
Leakage current:        2.13 mA
Max bleeder resistance: 43.5 kOhm
With 22 kOhm bleeder: 16.5 V across input
Bleeder dissipation:    0.65 W
```

Without a bleeder, the 2.13 mA leakage across the $12\,k\Omega$ input develops about 25.5 V, which is above the 20 V threshold. A 22 kΩ bleeder lowers that to about 16.5 V. The designer should choose a resistor with a power rating comfortably above 0.65 W (for example, 2 W), because it dissipates continuous power. A shunt that is too low in value loads the source and increases power loss, and a shunt that is too high leaves the input exposed to false ON conditions.

#### AC Input Cautions

- **Phase and neutral:** Mixing phases or sources within a group can produce unexpected voltages across the input. Keep all inputs in one isolated group on the same phase unless the module is rated otherwise.
- **Cable capacitance:** Long runs routed alongside power conductors couple mains voltage into the input wiring, and this can falsely turn on a high-impedance input.
- **Inductive loads in parallel:** Do not wire an AC input directly across a relay coil or solenoid without verifying residual voltage when the coil is de-energized.
- **Hazardous voltage:** AC input terminals carry mains voltage. Apply lockout and tagout, verify with a meter, and keep guards in place.

### AC/DC Universal Inputs

Universal input modules accept either alternating or direct voltage at the same terminals. They typically use a bridge rectifier so polarity does not matter. Typical ratings include 24 V AC/DC and 120 V AC/DC.

| Aspect | Notes |
| --- | --- |
| Polarity | Not polarity sensitive in DC mode |
| Response time | Often slower than dedicated DC inputs because the filter is designed for AC |
| Thresholds | Specified separately for AC and DC operation, so check both |
| Typical use | Retrofits and mixed installations, or standardizing on one module type |

Because the thresholds and response differ between AC and DC operation, a universal input should be verified against both modes when the application includes both types of source.

### Other Specialized Digital Inputs

#### NAMUR Inputs

NAMUR (standardized as EN 60947-5-6) describes a two-wire proximity sensor interface for intrinsically safe installations. A NAMUR sensor behaves as a variable resistance, so its current changes with target presence. The interface works from a nominal 8.2 V source through a series resistor. The input circuit interprets the current as follows (approximate values, verify with the standard):

| Condition | Approximate Sensor Current | Interpretation |
| --- | --- | --- |
| Open circuit (wire break) | Below about 0.2 mA | Fault |
| Target present | Below about 1.2 mA | Switching state 1 |
| Target absent | Above about 2.1 mA | Switching state 2 |
| Short circuit | Above about 6 mA | Fault |

Because a NAMUR input distinguishes a fault from a valid state, it provides built-in line monitoring. Intrinsically safe installations also require certified barriers or isolators and an entity-parameter check between the field device, the barrier, and the input module.

#### High-Speed and Counter Inputs

Standard filtered inputs cannot see fast pulses. Dedicated high-speed inputs and *high-speed counter (HSC)* channels read encoders, flow meters, and pulse trains at frequencies from tens of kilohertz up to several megahertz, depending on the product.

| Signal Type | Typical Levels | Notes |
| --- | --- | --- |
| 24 V HTL (push-pull) | 24 V | Common with industrial encoders |
| 5 V TTL / line driver | 5 V | Short cables, requires a matching module |
| RS-422 differential | ±2 to ±5 V | Better noise immunity and cable length |
| Open collector (NPN/PNP) | 24 V | Needs correct pull-up or pull-down |

Differential inputs reject common-mode noise and allow longer runs than single-ended signals.

#### Interrupt, Pulse-Catch, and Time-Stamped Inputs

- **Interrupt inputs** trigger a dedicated event task immediately on an edge, which bypasses the normal scan.
- **Pulse-catch (latching) inputs** hold a short pulse in hardware until the scan reads it, so pulses shorter than the scan time are not lost.
- **Time-stamped inputs** record the time of each edge with millisecond or better resolution, which supports sequence-of-events (SOE) recording in power and process applications. Input voltages such as 125 VDC are common in substations.

#### Diagnostic and Safety-Related Inputs

- **Wire-break and short-circuit detection** uses an end-of-line resistor or a NAMUR-style current window to distinguish a fault from a valid OFF state.
- **Dual-channel safety inputs** read two redundant signals and compare them. Safety devices and safety outputs often use short *test pulses* to check their own circuits. A standard input with a long filter may not see them, and an input with a very short filter may respond to them. Safety functions require inputs and controllers certified for the required integrity level. A standard digital input should not be used for a safety function.

### Isolation, Grouping, and Common Connections

*Galvanic isolation* separates the field circuit from the module logic with no direct electrical connection, typically through an optocoupler. Isolation:

- Protects the processor from field-side surges and faults.
- Breaks ground loops between different grounding points.
- Allows different field supplies to connect to different groups.

Typical isolation ratings range from hundreds of volts to a few kilovolts between field and logic (vendor-specific, expressed as a test voltage).

Inputs are organized into groups that share a common terminal:

| Grouping | Description | Consideration |
| --- | --- | --- |
| Shared common (4, 8, or 16 channels) | One COM terminal for a group | Lowest cost, but all devices in the group must share the same supply and type |
| Isolated groups | Each group has its own COM | Allows different supplies or phases per group |
| Point-to-point isolated | Every channel has two terminals | Highest flexibility, higher cost and larger size |

Rules for grouping:

- Do not mix sinking and sourcing devices within one group unless the module explicitly supports it.
- In AC modules, keep all inputs in a group on the same phase and supply.
- Keep a spare common terminal connection tight and labeled, because a missing common leaves all inputs in the group inactive.

### Key Electrical Parameters to Check

| Parameter | What It Means | Why It Matters |
| --- | --- | --- |
| Rated input voltage | Nominal voltage and tolerance | Must match the field supply |
| ON threshold (voltage and current) | Level at which the input is guaranteed ON | Determines sensitivity and voltage-drop margin |
| OFF threshold (voltage and current) | Level below which the input is guaranteed OFF | Determines leakage tolerance |
| Input impedance | Voltage divided by current | Affects loading and bleeder sizing |
| Input current at rated voltage | Current drawn per channel | Sizes the supply and the heat load |
| Filter time (ON and OFF) | Response delay | Determines speed and noise rejection |
| Isolation voltage | Field-to-logic breakdown rating | Safety and noise protection |
| Group and common structure | Channels per COM | Wiring and supply flexibility |
| Diagnostics | Wire-break, short-circuit, overvoltage | Troubleshooting speed |
| Surge and reverse-polarity protection | Withstand ratings | Robustness |
| Temperature derating | Allowed simultaneous ON channels versus temperature | Thermal design |

### Input Filtering and Response Time

#### Filter Behavior

Every digital input has a filter. The filter rejects contact bounce, electrical noise, and brief transients. Many modules allow the user to configure the filter time, for example between 0.1 ms and 20 ms for DC inputs. Longer filters give better noise immunity but slower response.

The worst-case delay between a field signal change and the program seeing the change is approximately:

$$T_{detect,max} \approx T_{filter} + T_{scan}$$

where $T_{filter}$ is the module input filter time and $T_{scan}$ is the PLC scan time. The scan time term arises because the input image is typically captured once at the start of each scan.

A pulse must last longer than the filter time to be accepted at all, and it must remain long enough for the scan to capture it. A conservative design rule for a pulse to be detected reliably by the scan is:

$$t_{pulse} > T_{filter} + T_{scan}$$

For a periodic signal with a 50% duty cycle, each half-period must satisfy the same condition, so the maximum reliable frequency is approximately:

$$f_{max} < \frac{1}{2\,(T_{filter} + T_{scan})}$$

**Example**

A DC input has a 3 ms filter and the PLC scan time is 4 ms.

- $T_{detect,max} \approx 3 + 4 = 7\,ms$
- $f_{max} < \frac{1}{2 \times 0.007} = 71.4\,Hz$

A sensor pulsing at 100 Hz (5 ms per half-cycle) would be missed or under-counted by a standard input. The solution is an HSC input, an interrupt input, a shorter filter, or a pulse-catch input.

Choosing a filter time is a trade-off:

| Filter Setting | Benefit | Risk |
| --- | --- | --- |
| Very short (about 0.1 to 1 ms) | Fast response, high-speed signals | Passes noise and contact bounce, false triggers |
| Moderate (about 3 to 10 ms) | Good balance for most mechanical and sensor signals | Slower than needed for fast events |
| Long (about 10 to 20 ms or more) | Strong noise rejection | Misses short pulses |

### Software-Side Conditioning in Structured Text

Hardware filtering can be supplemented by software debounce and edge detection. The function block below applies on-delay and off-delay debounce timers, supports inversion for normally closed devices, and generates one-scan edge pulses.

```iecst
FUNCTION_BLOCK FB_DiConditioner
VAR_INPUT
    bRaw        : BOOL;               // Raw value from the input module
    bInvert     : BOOL := FALSE;      // TRUE inverts the signal
    tOnDelay    : TIME := T#10MS;     // Debounce time for OFF-to-ON
    tOffDelay   : TIME := T#10MS;     // Debounce time for ON-to-OFF
END_VAR
VAR_OUTPUT
    bValue      : BOOL;               // Conditioned value
    bRise       : BOOL;               // One-scan pulse on rising edge
    bFall       : BOOL;               // One-scan pulse on falling edge
END_VAR
VAR
    bSel        : BOOL;
    tonRise     : TON;
    tonFall     : TON;
    bPrev       : BOOL;
END_VAR

bSel := bRaw XOR bInvert;

tonRise(IN := bSel,     PT := tOnDelay);
tonFall(IN := NOT bSel, PT := tOffDelay);

IF tonRise.Q THEN
    bValue := TRUE;
ELSIF tonFall.Q THEN
    bValue := FALSE;
END_IF

bRise := bValue AND NOT bPrev;
bFall := NOT bValue AND bPrev;
bPrev := bValue;
END_FUNCTION_BLOCK
```

Notes on use:

- Software debounce adds delay on top of the hardware filter and the scan time, and the timers resolve in whole scan multiples. Use it for mechanical contacts, not for fast signals.
- Call the block exactly once per scan so the timers and edge detection behave correctly.
- The `bInvert` input simplifies handling normally closed devices, but the wiring choice below should be made first.

#### Normally Open and Normally Closed Wiring

For stop, safety, and protective devices, wire the field contact as *normally closed*, so the input reads TRUE when healthy. A broken wire, loose terminal, or failed contact then reads FALSE and the program treats it as a stop or fault condition. A normally open contact would fail silently: a wire break looks identical to the idle state. Note that this fail-safe wiring practice does not replace a certified safety circuit when a safety function is required.

### Selecting Between AC and DC Inputs

```mermaid
flowchart TD
    A["Start: identify field device and its signal"] --> B{"Is the signal mains voltage, 24 to 240 VAC?"}
    B -- Yes --> C{"Can the device be replaced or interposed by a relay for 24 VDC?"}
    C -- Yes --> D["Prefer 24 VDC input via interposing relay or new device"]
    C -- No --> E["Use AC input module; check leakage, add bleeder if needed"]
    B -- No --> F{"Signal fast, above about 100 Hz, or encoder?"}
    F -- Yes --> G["Use high-speed counter or interrupt input; match TTL, HTL, or RS-422"]
    F -- No --> H{"Hazardous area intrinsically safe sensor?"}
    H -- Yes --> I["Use NAMUR input or isolator with barrier"]
    H -- No --> J{"Device output type?"}
    J -- "PNP or switch to +24 V" --> K["Sinking 24 VDC input"]
    J -- "NPN or switch to 0 V" --> L["Sourcing 24 VDC input"]
    J -- "Mixed or unknown" --> M["Bidirectional input or separate groups"]
    K --> N{"2-wire sensor with leakage?"}
    L --> N
    M --> N
    N -- Yes --> O["Choose Type 3 input or check leakage margin"]
    N -- No --> P["Type 1 or Type 2 per contact and noise needs"]
```

| Criterion | DC Inputs (24 VDC) | AC Inputs (120/240 VAC) |
| --- | --- | --- |
| Personnel safety | Lower shock hazard (extra-low voltage) | Hazardous mains voltage at the field wiring |
| Sensor availability | Wide range of electronic sensors | Mostly contacts and legacy devices |
| Response speed | Fast (sub-millisecond to a few milliseconds) | Slower (about 10 to 50 ms) |
| Noise immunity | Moderate; improves with shielding, filtering | High, because of higher thresholds and slower response |
| Cable length | Limited by voltage drop and noise at low signal levels | Longer runs possible, but capacitive leakage can cause false ON |
| Leakage sensitivity | Mainly 2-wire sensors | Triac outputs, indicator lamps, long cables |
| Power dissipation | Low | Higher due to the larger input impedance and voltage |
| Wiring and standardization | Common with modern panels and PLC I/O | Common in older installations and motor control centers |
| Diagnostics | Often available (wire-break, short-circuit) | Rare |

Industry practice generally favors 24 VDC for new designs, and AC inputs remain in use for existing mains-voltage control circuits. [Inference: the preference varies by region and industry.]

### Worked Example: Sizing Digital Input Modules

**Application:** A machine has these field devices:

- 24 PNP 3-wire proximity sensors (24 VDC)
- 6 two-wire magnetic cylinder sensors (24 VDC, about 1 mA leakage, 3 V ON drop)
- 10 pushbuttons and selector switches (dry contacts)
- 8 limit-switch contacts from an existing 120 VAC motor control cabinet

**Step 1: Count and classify.**

| Group | Count | Electrical Type |
| --- | --- | --- |
| PNP proximity sensors | 24 | 24 VDC sinking |
| 2-wire magnetic sensors | 6 | 24 VDC sinking, needs Type 3 behavior |
| Pushbuttons and switches | 10 | 24 VDC sinking, dry contact |
| Legacy limit switches | 8 | 120 VAC |

**Step 2: Apply spare capacity (20%) and select module size.**

$$N_{req} = \lceil N_{base} \times 1.2 \rceil$$

- DC: $40 \times 1.2 = 48$, which is three 16-channel 24 VDC sinking modules (48 points)
- AC: $8 \times 1.2 = 9.6$, rounded up to 10, which is one 16-channel 120 VAC module

**Step 3: Choose input class and check margins.**

- The DC modules are specified as Type 3 so the 2-wire sensor leakage (1 mA) stays below the OFF-current limit (1.5 mA).
- ON-state check with the lowest supply: $19.2 - 3 = 16.2\,V$, which is above the 11 V Type 3 threshold.
- The AC module is checked for leakage from any lamps or solid-state devices in the cabinet. Add bleeders where measured OFF-state voltage approaches the OFF threshold.

**Step 4: Check the field supply current.**

- Sensor quiescent current: $24 \times 10\,mA = 240\,mA$ (assumed 10 mA per 3-wire sensor)
- Module input current if all 40 DC inputs are ON: $40 \times 4.85\,mA \approx 194\,mA$
- Total: $240 + 194 = 434\,mA$
- With a 25% margin: $434 \times 1.25 \approx 543\,mA$

A 1 A or larger 24 VDC supply satisfies the requirement, and the next standard size also leaves room for the output side of the machine.

**Step 5: Specify the grouping.**

- Keep sensors in groups that share a common supply and sink/source type.
- Keep the AC module's channels on a single phase, with the legacy cabinet's control transformer secondary as the source.

**Result:** Three 16-channel 24 VDC sinking Type 3 modules and one 16-channel 120 VAC module, with bleeders added to any AC input where measurement shows excess leakage.

### Wiring and Installation Practices

- Confirm sink or source polarity before connecting any field device. Check the module wiring diagram and the sensor datasheet.
- Segregate AC and DC wiring, and keep low-level input cables away from motor leads, variable frequency drive outputs, and contactor coils.
- Use shielded twisted cable for long runs or noisy environments, and ground the shield at one end (the panel end) unless the standard for the installation specifies otherwise.
- Provide a dedicated, fused 24 VDC supply for field devices, and keep its common referenced as the module wiring requires.
- Add surge suppression across inductive loads that share a circuit or cabinet with inputs (RC networks for AC coils, diodes for DC coils).
- Label every terminal and group common, and document the sink or source type on the drawing.
- Leave spare channels and spare terminals for future devices.
- Do not rely on the module LED as the only test, because the LED shows the logic-side state after the optocoupler. Measure the voltage at the terminal as well.

### Troubleshooting

| Symptom | Probable Cause | Check or Fix |
| --- | --- | --- |
| Input never turns ON | Wrong sink/source type, missing common, no field supply, wiring open | Verify COM polarity and supply voltage at the terminal; check device output type |
| Input always ON | Leakage current (2-wire sensor, triac output, lamp), cable capacitance, shorted wiring | Measure OFF-state voltage at the terminal; add a bleeder resistor or switch to a Type 3 input |
| Input turns ON but status LED is dim or intermittent | Voltage below the ON threshold, long cable voltage drop, sensor ON-state drop | Measure ON-state voltage under the lowest supply condition |
| Random flicker or false counts | Electrical noise, contact bounce, filter too short | Lengthen the filter, add shielding, separate cables, check grounding |
| Pulses are missed | Filter and scan time exceed the pulse width | Use a shorter filter, a pulse-catch, interrupt, or HSC input |
| Whole group of inputs inactive | Missing group common or lost group supply | Check the COM terminal wiring and the supply for that group |
| Inputs trigger when a motor or contactor operates | Inductive kick, EMI coupling, shared return conductors | Add suppression, shielding, and separate wiring |
| One AC input stays marginal | Capacitive coupling on a long cable | Shorten or reroute the cable and add a bleeder |
| Sensor works on bench but not in the machine | Supply sag or voltage drop in the cable | Measure the voltage at the input under load |

Always apply the site's lockout and tagout procedure before opening AC circuits, and verify with a meter that the circuit is de-energized.

### Common Pitfalls

- Mixing PNP sensors with sourcing inputs, or NPN sensors with sinking inputs.
- Assuming the vendor's sink/source terminology matches another vendor's convention.
- Ignoring the OFF-state leakage current of 2-wire sensors and solid-state outputs.
- Not accounting for the ON-state voltage drop of 2-wire sensors at low supply voltage.
- Using a long filter on a fast signal, or a short filter on a noisy mechanical contact.
- Running AC input wiring in long parallel runs with power cables without checking for capacitive coupling.
- Wiring stop and protective devices as normally open, so wire breaks go undetected.
- Placing devices from different supplies or phases in the same group.
- Treating a standard digital input as suitable for a safety function.
- Not reserving spare channels and not documenting the polarity and group assignment.

### Key Points

- A digital input module converts a field voltage into a logic bit using a threshold, a filter, and an isolation barrier.
- DC inputs are the default for modern installations. They are polarity sensitive and are specified as sinking or sourcing based on the direction of current at the input terminal.
- A sinking input pairs with PNP sensors or contacts to +24 V. A sourcing input pairs with NPN sensors or contacts to 0 V. Vendor naming conventions vary, so verify the wiring diagram.
- IEC 61131-2 defines Type 1, Type 2, and Type 3 24 VDC inputs. Type 3 tolerates the leakage of 2-wire sensors, and Type 2 supplies more wetting current for mechanical contacts.
- AC inputs are slower and have higher thresholds. Their main hazard is false ON from leakage, which a bleeder resistor can correct.
- Threshold margins must be verified at worst-case supply voltage, including sensor voltage drop and cable drop.
- Filter time and scan time set the shortest pulse that can be detected. Fast signals need HSC, interrupt, or pulse-catch inputs.
- Wire stop and protective devices normally closed so that wire breaks are detected.
- Specifications vary by product, so confirm all thresholds, currents, and timing against the datasheet.

### Conclusion

Selecting the right digital input type comes down to matching the field device to the module: signal voltage, AC or DC, sink or source polarity, threshold and leakage behavior, and response speed. A disciplined check of ON and OFF margins at worst-case supply conditions, together with correct grouping, filtering, and wiring practice, prevents most installation and commissioning faults. When the application includes fast pulses, hazardous areas, or safety functions, specialized input types with the appropriate certifications are required.

### Related Topics

- Digital output module types: relay, transistor sinking and sourcing, and triac
- Sinking and sourcing wiring practices and field device interfacing
- IEC 61131-2 electrical and environmental requirements for programmable controllers
- High-speed counter configuration and encoder interfacing
- Input filtering, debounce strategies, and the scan cycle's effect on response
- Interposing relays and signal isolators
- Intrinsically safe signals, NAMUR sensors, and barrier selection
- Safety input modules, dual-channel monitoring, and test pulses
- Noise mitigation: shielding, grounding, and surge suppression
- Input diagnostics: wire-break and short-circuit detection
- Remote and distributed I/O with digital input blocks
- IO-Link sensors and master modules for digital signals