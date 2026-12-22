## Voltage, Current, Resistance, and Power


### Overview

Voltage, current, resistance, and power are the four quantities that describe every electrical circuit in an automation system. A Programmable Logic Controller (PLC) is an electronic device that reads field signals (switches, sensors, transmitters) and drives field loads (contactors, solenoids, lamps, motors, drives). Every one of these interactions is an electrical interaction governed by these four quantities.

Understanding them allows an automation technician or engineer to:

- Select correct power supplies, fuses, wire sizes, and circuit breakers.
- Interpret PLC input and output module specifications.
- Wire sensors and actuators correctly.
- Diagnose faults with a multimeter.
- Understand analog signals such as 4-20 mA current loops and 0-10 V voltage signals.
- Estimate heat generation and energy consumption in control panels.

**Key Points**

- **Voltage (V)** is the electrical potential difference that pushes charge through a circuit. Unit: volt (V).
- **Current (I)** is the rate of flow of electric charge. Unit: ampere (A).
- **Resistance (R)** is the opposition to current flow. Unit: ohm (Ω).
- **Power (P)** is the rate at which electrical energy is converted to another form (heat, light, motion). Unit: watt (W).
- **Ohm's Law** ($V = I \times R$) links voltage, current, and resistance for resistive circuits.
- **The power law** ($P = V \times I$) links power to voltage and current.

---

### Electrical Charge: The Foundation

All electrical behavior originates from electric charge, a property of matter carried by electrons (negative) and protons (positive). In conductors such as copper, outer-shell electrons are loosely bound and can move through the material. When a force (voltage) is applied, these free electrons drift in a net direction, which constitutes current.

The unit of charge is the coulomb (C). One coulomb is approximately $6.242 \times 10^{18}$ electron charges.

#### Conventional Current vs Electron Flow

| Concept | Direction | Typical Use |
| --- | --- | --- |
| Conventional current | From positive (+) terminal to negative (−) terminal | Schematics, PLC documentation, datasheets |
| Electron flow | From negative (−) terminal to positive (+) terminal | Physics of conduction |

PLC manuals, wiring diagrams, and the terms "sinking" and "sourcing" use conventional current. Use conventional current direction when reading datasheets.

---

### Voltage

#### Definition

Voltage (electric potential difference) is the energy per unit charge required to move charge between two points:

$$V = \frac{W}{Q}$$

Where $V$ is voltage in volts, $W$ is energy in joules, and $Q$ is charge in coulombs. One volt equals one joule per coulomb.

Voltage is always measured **between two points**. A statement such as "the wire is at 24 V" implicitly means "relative to a reference point," usually the 0 V (common) terminal of the supply.

#### Common Voltage Levels

| Application | Typical Voltage | Type |
| --- | --- | --- |
| PLC logic and field I/O | 24 VDC | DC |
| Low-voltage sensors | 12 VDC, 24 VDC | DC |
| Analog voltage signals | 0-10 V, ±10 V, 1-5 V | DC |
| Control relays and contactor coils | 24 VDC, 24 VAC, 120 VAC, 230 VAC | DC or AC |
| Single-phase mains | 120 VAC, 230 VAC (region dependent) | AC |
| Three-phase industrial power | 208 VAC, 400 VAC, 480 VAC, 600 VAC (region dependent) | AC |
| Internal PLC electronics | 3.3 V, 5 V | DC |

Wiring practices and voltage standards vary by country and by plant. Always consult local electrical codes and the equipment documentation.

#### DC vs AC Voltage

**Direct Current (DC)** voltage maintains a constant polarity. Batteries and DC power supplies produce DC.

**Alternating Current (AC)** voltage periodically reverses polarity, typically sinusoidally at 50 Hz or 60 Hz. For a sinusoidal waveform, the Root Mean Square (RMS) value is the DC-equivalent heating value:

$$V_{RMS} = \frac{V_{peak}}{\sqrt{2}} \approx 0.707 \times V_{peak}$$

A nominal 120 VAC supply therefore has a peak of approximately:

$$V_{peak} = 120 \times \sqrt{2} \approx 169.7\ \text{V}$$

#### Voltage Sources in Automation

- **Switched-mode power supplies (SMPS):** Convert AC mains to regulated 24 VDC. These are the standard PLC power source.
- **Transformers:** Step AC voltage up or down and provide isolation (for example 480 VAC to 120 VAC control power).
- **Batteries and UPS units:** Provide backup power.
- **Sensors and transmitters:** Produce signal voltages (thermocouples produce millivolt-level signals, strain gauges produce microvolt-to-millivolt signals).

#### Voltage Drop

When current flows through a conductor or component with resistance, voltage is lost across it. This is called a voltage drop:

$$V_{drop} = I \times R$$

Voltage drop in long wire runs can cause a device to receive less than its minimum operating voltage, which is a common cause of intermittent faults.

---

### Current

#### Definition

Electric current is the rate of flow of charge past a point:

$$I = \frac{Q}{t}$$

Where $I$ is current in amperes, $Q$ is charge in coulombs, and $t$ is time in seconds. One ampere equals one coulomb per second.

#### Unit Prefixes

| Prefix | Symbol | Factor | Example in Automation |
| --- | --- | --- | --- |
| kilo | k | $10^{3}$ | 1 kΩ resistor, 1 kW heater |
| (base) | - | 1 | 2 A solenoid |
| milli | m | $10^{-3}$ | 4-20 mA loop, 4 mA input current |
| micro | µ | $10^{-6}$ | Leakage current of an output module |
| mega | M | $10^{6}$ | 1 MΩ insulation resistance |

#### Current in PLC Circuits

| Circuit | Typical Current |
| --- | --- |
| DC input channel at 24 V | 2-10 mA per point |
| Analog current loop | 4-20 mA |
| Proximity sensor load current | 100-250 mA |
| Relay coil (24 VDC) | 20-100 mA |
| Solenoid valve (24 VDC) | 100 mA-1 A |
| Contactor coil | 50 mA-500 mA (inrush much higher on AC coils) |
| Motor | Several amperes to hundreds of amperes |

#### Steady-State vs Inrush Current

Many loads draw much more current at the moment of energization than during steady operation:

- **AC solenoids and contactors** draw high inrush current until the armature seats and the coil impedance rises.
- **Incandescent lamps** draw a high current when the filament is cold.
- **Motors** draw typically several times rated current during start-up (the multiple depends on motor and starter type).
- **Capacitive loads and power supplies** can draw a short, large charging current at power-up.

Output module ratings often list separate continuous and surge (inrush) current limits. Behavior varies by manufacturer, so verify against the module datasheet.

#### Current Measurement

- **Clamp meter:** Measures current non-invasively using the magnetic field around a conductor.
- **Series ammeter or multimeter in current mode:** The meter must be placed **in series** with the circuit. Never connect a meter in current mode across a voltage source, because this creates a near short circuit and can blow the meter's fuse or cause injury.
- **Current shunt resistor:** A small known resistor in series with the load. Measuring the voltage across it gives the current via Ohm's Law.

---

### Resistance

#### Definition

Resistance is the opposition a material or component presents to the flow of current. It converts electrical energy to heat. The unit is the ohm (Ω).

Its reciprocal is conductance $G$, measured in siemens (S):

$$G = \frac{1}{R}$$

#### Resistance of a Conductor

The resistance of a uniform conductor depends on its material, length, and cross-sectional area:

$$R = \rho \times \frac{L}{A}$$

Where $\rho$ is the resistivity in Ω·m, $L$ is the length in m, and $A$ is the cross-sectional area in m².

| Material | Resistivity at about 20 °C (Ω·m) | Notes |
| --- | --- | --- |
| Silver | $1.59 \times 10^{-8}$ | Best conductor, expensive |
| Copper | $1.72 \times 10^{-8}$ | Standard wiring material |
| Aluminum | $2.82 \times 10^{-8}$ | Used in power distribution |
| Iron | $\approx 1.0 \times 10^{-7}$ | Poor conductor compared with copper |
| Nichrome | $\approx 1.1 \times 10^{-6}$ | Heating elements |

Consequences for wiring:

- Longer wires have higher resistance.
- Thicker wires (larger cross-section) have lower resistance.
- Resistance rises with temperature for metals.

#### Temperature Dependence

For metals over moderate temperature ranges, resistance varies approximately linearly with temperature:

$$R_T = R_0 \left[ 1 + \alpha (T - T_0) \right]$$

Where $R_0$ is the resistance at reference temperature $T_0$ and $\alpha$ is the temperature coefficient of resistance (for copper, approximately $0.0039\ \text{per °C}$).

This principle is exploited by **Resistance Temperature Detectors (RTDs)**. A Pt100 RTD has a resistance of 100 Ω at 0 °C and approximately 138.5 Ω at 100 °C. A PLC analog input module measures this resistance to compute temperature.

#### Common Resistive Components

| Component | Function in Automation |
| --- | --- |
| Fixed resistor | Current limiting, voltage dividers, termination, burden resistors for 4-20 mA loops |
| Potentiometer | Variable voltage divider, manual setpoint adjustment |
| Thermistor (NTC/PTC) | Temperature sensing and protection |
| RTD (Pt100, Pt1000) | Precise temperature measurement |
| Heating element | Converts electricity to heat |
| Relay or solenoid coil | Has winding resistance that sets steady-state DC current |
| Strain gauge | Resistance changes with mechanical strain |

#### Resistor Power Rating

A resistor dissipates power as heat, and every resistor has a maximum power rating (for example 0.25 W, 0.5 W, 5 W). Exceeding the rating overheats and damages the component. A common practice is to select a resistor with a rating at least about twice the calculated dissipation for reliability margin.

#### Insulation Resistance

Insulation is the opposite of a conductor: it should have extremely high resistance. Insulation resistance tests (megohmmeter tests) verify that wiring and motor windings are not leaking current to ground. Acceptable values depend on the equipment and standards in use.

---

### Ohm's Law

#### Statement

For a resistive component at constant temperature, the current through it is directly proportional to the voltage across it and inversely proportional to its resistance:

$$V = I \times R \qquad I = \frac{V}{R} \qquad R = \frac{V}{I}$$

#### Water Analogy

| Electrical Quantity | Hydraulic Analogy |
| --- | --- |
| Voltage | Water pressure difference |
| Current | Water flow rate |
| Resistance | Pipe narrowness or friction |
| Power source | Pump |
| Switch | Valve |

#### Basic Circuit Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 290" width="480" height="290" role="img" aria-label="Basic DC circuit with a voltage source and a resistor">
<title>Basic DC Circuit (svg_diagram)</title>
<rect x="0" y="0" width="480" height="290" fill="#ffffff" />
<text x="240" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Basic DC Circuit (svg_diagram)</text>
<line x1="80" y1="70" x2="80" y2="120" stroke="#222222" stroke-width="2.5" />
<line x1="55" y1="120" x2="105" y2="120" stroke="#222222" stroke-width="3" />
<line x1="68" y1="134" x2="92" y2="134" stroke="#222222" stroke-width="3" />
<line x1="80" y1="134" x2="80" y2="230" stroke="#222222" stroke-width="2.5" />
<line x1="80" y1="70" x2="400" y2="70" stroke="#222222" stroke-width="2.5" />
<line x1="400" y1="70" x2="400" y2="105" stroke="#222222" stroke-width="2.5" />
<polyline points="400,105 414,117 386,133 414,149 386,165 414,181 400,193" fill="none" stroke="#222222" stroke-width="2.5" />
<line x1="400" y1="193" x2="400" y2="230" stroke="#222222" stroke-width="2.5" />
<line x1="80" y1="230" x2="400" y2="230" stroke="#222222" stroke-width="2.5" />
<line x1="180" y1="70" x2="280" y2="70" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrowhead)" />
<text x="230" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">I (conventional current)</text>
<text x="112" y="118" font-family="Arial, sans-serif" font-size="13" fill="#222222">+</text>
<text x="112" y="142" font-family="Arial, sans-serif" font-size="13" fill="#222222">−</text>
<text x="120" y="185" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">V (source)</text>
<text x="432" y="153" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">R</text>
<text x="240" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Ohm's Law: V = I × R</text>
</svg>

#### Relationship Map

```mermaid
flowchart LR
    V["Voltage V (volts)"] -->|"drives"| I["Current I (amperes)"]
    R["Resistance R (ohms)"] -->|"opposes"| I
    V -->|"Ohm's Law: V = I x R"| R
    V --> P["Power P (watts)"]
    I --> P
    P -->|"P = V x I"| H["Heat, light, motion"]
    P -->|"integrated over time"| E["Energy (Wh, kWh, J)"]
```

#### Ohm's Law and Power Formula Table

| Known Quantities | Find Voltage $V$ | Find Current $I$ | Find Resistance $R$ | Find Power $P$ |
| --- | --- | --- | --- | --- |
| $V, I$ | - | - | $V/I$ | $V \times I$ |
| $V, R$ | - | $V/R$ | - | $V^2/R$ |
| $I, R$ | $I \times R$ | - | - | $I^2 \times R$ |
| $P, V$ | - | $P/V$ | $V^2/P$ | - |
| $P, I$ | $P/I$ | - | $P/I^2$ | - |
| $P, R$ | $\sqrt{P \times R}$ | $\sqrt{P/R}$ | - | - |

#### Limits of Ohm's Law

Ohm's Law describes **ohmic** (linear) components. It does not hold directly for:

- Diodes, LEDs, and transistors (non-linear voltage-current relationships).
- Components whose resistance changes strongly with temperature (incandescent lamps, thermistors).
- AC circuits with inductance or capacitance, where impedance $Z$ replaces resistance $R$.

---

### Power

#### Definition

Power is the rate at which energy is transferred or converted:

$$P = \frac{W}{t}$$

For electrical circuits, with $P$ in watts:

$$P = V \times I$$

One watt equals one joule per second, and also equals one volt times one ampere.

Substituting Ohm's Law gives equivalent forms:

$$P = I^2 R \qquad P = \frac{V^2}{R}$$

The $I^2 R$ form shows why high current in resistive wiring generates heat rapidly: doubling the current quadruples the heat.

#### Energy

Electrical energy is power accumulated over time:

$$E = P \times t$$

Utilities bill in kilowatt-hours (kWh). A 1000 W load running for 1 hour consumes 1 kWh, which equals 3.6 MJ.

#### Related Units

| Unit | Relationship |
| --- | --- |
| 1 kW | 1000 W |
| 1 hp (mechanical) | approximately 745.7 W |
| 1 Wh | 3600 J |
| 1 kWh | 3.6 MJ |

#### Efficiency

No device converts all input power to useful output. Efficiency compares the two:

$$\eta = \frac{P_{out}}{P_{in}} \times 100\%$$

A 24 VDC power supply that delivers 240 W at 90% efficiency draws about 266.7 W from the mains and dissipates about 26.7 W as heat inside the cabinet.

#### AC Power: Real, Reactive, and Apparent

In AC circuits with inductive loads (motors, transformers, solenoid coils), voltage and current may not be in phase. Three kinds of power result:

| Quantity | Symbol | Unit | Meaning |
| --- | --- | --- | --- |
| Real (active) power | $P$ | W | Power converted to useful work or heat |
| Reactive power | $Q$ | VAR | Power oscillating between source and reactive component |
| Apparent power | $S$ | VA | Product of RMS voltage and RMS current |

$$S = V_{RMS} \times I_{RMS} \qquad P = S \times \cos\phi \qquad S^2 = P^2 + Q^2$$

The power factor is $PF = P / S = \cos\phi$ (for sinusoidal waveforms).

For balanced three-phase systems:

$$P = \sqrt{3} \times V_{L} \times I_{L} \times PF$$

Where $V_L$ is the line-to-line voltage and $I_L$ is the line current.

---

### Series and Parallel Circuits

#### Kirchhoff's Laws

- **Kirchhoff's Current Law (KCL):** The sum of currents entering a node equals the sum leaving it.
- **Kirchhoff's Voltage Law (KVL):** The sum of voltage rises and drops around any closed loop equals zero.

#### Series Circuits

Components are connected end to end, so the same current flows through each.

$$R_{total} = R_1 + R_2 + \dots + R_n$$



$$V_{source} = V_1 + V_2 + \dots + V_n$$

Examples in PLC systems: normally closed safety contacts wired in series (any opened contact breaks the circuit), a resistor in series with an LED, and an input signal passing through several series devices.

#### Parallel Circuits

Components share the same two nodes, so the same voltage appears across each.

$$\frac{1}{R_{total}} = \frac{1}{R_1} + \frac{1}{R_2} + \dots + \frac{1}{R_n}$$

For two resistors:

$$R_{total} = \frac{R_1 R_2}{R_1 + R_2}$$



$$I_{total} = I_1 + I_2 + \dots + I_n$$

Examples: multiple loads sharing one 24 VDC supply rail, and normally open contacts wired in parallel (any closed contact completes the circuit).

#### Voltage Divider

Two series resistors divide a voltage in proportion to their values:

$$V_{out} = V_{in} \times \frac{R_2}{R_1 + R_2}$$

Voltage dividers are used for signal scaling and level shifting. The divider's output voltage is accurate only when the load connected to $V_{out}$ draws negligible current compared with the divider current. [Inference] A load resistance at least ten times greater than $R_2$ is a common rule of thumb for keeping the error small.

#### Comparison Summary

| Property | Series | Parallel |
| --- | --- | --- |
| Current | Same through all elements | Divides among branches |
| Voltage | Divides among elements | Same across all branches |
| Total resistance | Sum (increases) | Less than the smallest branch |
| Failure of one open element | Entire circuit opens | Other branches keep operating |

---

### Application to PLC Hardware

#### PLC Input Circuits

A DC digital input module presents an input resistance (or constant-current characteristic) to the field signal. When the field device applies the specified on-state voltage, the resulting input current activates the optocoupler inside the module, and the PLC reads a logic 1.

**Example (hypothetical datasheet values):** An input with an equivalent resistance of 5.6 kΩ at 24 VDC:

$$I = \frac{24}{5600} \approx 4.29\ \text{mA}$$



$$P = V \times I = 24 \times 0.00429 \approx 0.103\ \text{W}$$

Datasheets typically specify the on-state voltage range (for example, a threshold such as 15 V or higher counts as ON, and a threshold such as 5 V or lower counts as OFF). Actual thresholds vary by module.

#### Sinking and Sourcing

| Term | Meaning (conventional current) |
| --- | --- |
| Sourcing | The device supplies current to the load (current flows out of the device terminal) |
| Sinking | The device receives current from the load (current flows into the device terminal) |

A sourcing PLC input expects a sinking sensor, and a sinking PLC input expects a sourcing sensor. Matching these correctly is a current-direction problem, not a voltage-magnitude problem.

#### PLC Output Circuits

PLC outputs switch a load on and off. The three common output types have different electrical characteristics:

| Output Type | Switched Voltage | Typical Characteristics |
| --- | --- | --- |
| Relay | AC or DC | Galvanic isolation, higher per-point current, limited switching life, slower |
| Transistor (DC) | DC only | Fast switching, lower per-point current, polarity-sensitive |
| Triac (AC) | AC only | Solid-state AC switching, has off-state leakage current |

Key sizing checks for any output:

1. The load voltage must be within the module's rated range.
2. The steady-state load current must not exceed the per-point rating.
3. The sum of loads on a group (common) must not exceed the per-common rating.
4. Inrush current must fall within the surge rating.
5. Inductive loads (relay coils, solenoids) on DC outputs generally need flyback suppression, such as a diode across the coil, to protect the output from voltage spikes.

#### Analog Signals

Analog modules convert continuous electrical signals to numbers (and back).

| Signal Type | Range | Notes |
| --- | --- | --- |
| Current loop | 4-20 mA | Resistant to voltage drop and noise; live zero allows wire-break detection |
| Voltage | 0-10 V, 1-5 V, ±10 V | Simple but sensitive to wire resistance and noise |
| RTD | Resistance (for example Pt100) | Resistance converted to temperature |
| Thermocouple | Millivolts | Requires cold-junction compensation |

**Why current loops dominate industrial transmission:** In a series loop, the same current flows through every element, so wire resistance does not change the measured current (within the compliance limit of the loop supply). Voltage signals suffer from voltage drop across long cables.

**Burden resistor example:** A 250 Ω resistor converts 4-20 mA into 1-5 V:

$$V = 0.004 \times 250 = 1\ \text{V} \qquad V = 0.020 \times 250 = 5\ \text{V}$$

**Loop compliance example:** A 24 V supply, a transmitter needing at least 12 V at its terminals, and a maximum loop current of 20 mA allow:

$$R_{loop,max} = \frac{24 - 12}{0.020} = 600\ \Omega$$

The sum of the input resistance and the wiring resistance must stay below this value.

#### 4-20 mA Scaling

The linear conversion from loop current to engineering units is:

$$PV = EU_{low} + \frac{I - 4}{16} \times (EU_{high} - EU_{low})$$

For a 0-10 bar pressure transmitter reading 12 mA:

$$PV = 0 + \frac{12 - 4}{16} \times (10 - 0) = 5\ \text{bar}$$

**Example: Structured Text Scaling Function Block**

```iecst
FUNCTION_BLOCK FB_Scale420
VAR_INPUT
    Current_mA : REAL;   // measured loop current in mA
    EU_Low     : REAL;   // engineering value at 4 mA
    EU_High    : REAL;   // engineering value at 20 mA
END_VAR
VAR_OUTPUT
    Value      : REAL;   // scaled engineering value
    Fault      : BOOL;   // TRUE if signal outside valid range
END_VAR

// Out-of-range detection (thresholds follow the common NAMUR NE43 convention)
IF (Current_mA < 3.8) OR (Current_mA > 20.5) THEN
    Fault := TRUE;
ELSE
    Fault := FALSE;
END_IF;

// Linear scaling
Value := EU_Low + ((Current_mA - 4.0) / 16.0) * (EU_High - EU_Low);
END_FUNCTION_BLOCK
```

Fault thresholds and signal-quality handling vary by manufacturer and project specification.

#### Power Supply Sizing

A PLC panel's 24 VDC supply must deliver the sum of all connected loads with margin.

**Example (hypothetical load list):**

| Load | Quantity | Current Each (A) | Total (A) |
| --- | --- | --- | --- |
| PLC CPU and rack | 1 | 0.600 | 0.600 |
| Digital input field current | 32 | 0.004 | 0.128 |
| Proximity sensors | 10 | 0.100 | 1.000 |
| 24 VDC solenoid valves | 6 | 0.250 | 1.500 |
| **Total** |  |  | **3.228** |

With a 25% design margin:

$$I_{required} = 3.228 \times 1.25 \approx 4.04\ \text{A}$$

A 5 A supply is the next common size, though many designers choose 10 A to allow for future expansion. The total power drawn from the supply is:

$$P = 24 \times 3.228 \approx 77.5\ \text{W}$$

Always check the supply's output at the highest expected cabinet temperature, because many supplies derate above a threshold temperature.

---

### Worked Examples

#### Example 1: Solenoid Valve Coil

**Example**

A 24 VDC solenoid valve coil has a measured resistance of 96 Ω. Find the current and power.

$$I = \frac{V}{R} = \frac{24}{96} = 0.25\ \text{A}$$



$$P = V \times I = 24 \times 0.25 = 6\ \text{W}$$

**Output**

| Quantity | Value |
| --- | --- |
| Current | 0.25 A (250 mA) |
| Power | 6 W |

A PLC transistor output rated for 0.5 A per point can drive this load with a safety margin of 2:1 on current.

#### Example 2: Voltage Drop on a Long Cable

**Example**

A 24 VDC device draws 2 A through a 100 m one-way cable run of 1.5 mm² copper. Assume copper resistivity of $1.72 \times 10^{-8}\ \Omega\cdot\text{m}$ at 20 °C.

Resistance of one conductor:

$$R = \rho \frac{L}{A} = 1.72 \times 10^{-8} \times \frac{100}{1.5 \times 10^{-6}} \approx 1.147\ \Omega$$

The current flows out on one conductor and returns on another, so the loop resistance is:

$$R_{loop} = 2 \times 1.147 \approx 2.293\ \Omega$$

Voltage drop:

$$V_{drop} = I \times R_{loop} = 2 \times 2.293 \approx 4.59\ \text{V}$$

Power wasted as heat in the cable:

$$P_{loss} = I^2 R_{loop} = 2^2 \times 2.293 \approx 9.17\ \text{W}$$

**Output**

| Quantity | Value |
| --- | --- |
| Loop resistance | about 2.29 Ω |
| Voltage drop | about 4.59 V (about 19% of 24 V) |
| Delivered voltage at load | about 19.4 V |
| Cable heat loss | about 9.17 W |

A device that requires a minimum of 20.4 V (24 V minus 15%) would not operate reliably. Remedies include a larger conductor cross-section, a shorter run, a local power supply near the load, or a higher distribution voltage.

#### Example 3: Resistors in Series and Parallel

**Example**

Three resistors of 100 Ω, 220 Ω, and 330 Ω are connected in series across 24 V:

$$R_{total} = 100 + 220 + 330 = 650\ \Omega$$



$$I = \frac{24}{650} \approx 36.9\ \text{mA}$$

Voltage across the 220 Ω resistor:

$$V_{220} = 0.0369 \times 220 \approx 8.12\ \text{V}$$

The same three resistors in parallel across 24 V:

$$\frac{1}{R_{total}} = \frac{1}{100} + \frac{1}{220} + \frac{1}{330} \approx 0.01758\ \text{S}$$



$$R_{total} \approx 56.9\ \Omega \qquad I_{total} = \frac{24}{56.9} \approx 0.422\ \text{A}$$

**Output**

| Configuration | Total R | Total I |
| --- | --- | --- |
| Series | 650 Ω | about 36.9 mA |
| Parallel | about 56.9 Ω | about 0.422 A |

#### Example 4: LED Indicator Current-Limiting Resistor

**Example**

A panel LED needs 10 mA at a forward voltage of about 2 V, powered from a 24 VDC output. Find the series resistor and its power.

$$R = \frac{V_{supply} - V_{LED}}{I} = \frac{24 - 2}{0.010} = 2200\ \Omega$$



$$P_R = I^2 R = (0.010)^2 \times 2200 = 0.22\ \text{W}$$

**Output**

Use a 2.2 kΩ resistor. A 0.5 W rating gives more than a 2:1 margin over the 0.22 W dissipation.

#### Example 5: Voltage Divider

**Example**

A 24 V signal must be reduced for a 0-10 V-class input using R1 = 10 kΩ and R2 = 3.3 kΩ:

$$V_{out} = 24 \times \frac{3.3}{10 + 3.3} \approx 5.95\ \text{V}$$

**Output**

The divider produces about 5.95 V when unloaded. Connecting an input with finite input resistance in parallel with R2 lowers this value, so the loaded output must be recalculated using the parallel combination.

#### Example 6: Heater Energy

**Example**

A 500 W heater runs 8 hours per day:

$$E = P \times t = 0.5\ \text{kW} \times 8\ \text{h} = 4\ \text{kWh per day}$$

The current from a 230 VAC supply (resistive load, power factor 1):

$$I = \frac{P}{V} = \frac{500}{230} \approx 2.17\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| Daily energy | 4 kWh |
| Supply current | about 2.17 A |

---

### Measurement with a Multimeter

| Measurement | Meter Connection | Notes |
| --- | --- | --- |
| Voltage | In **parallel** across the component | Select correct range and AC or DC mode |
| Current | In **series** with the circuit | The circuit must be broken to insert the meter; use the correct input jack and fuse-protected range |
| Resistance | Across the de-energized component | Power must be removed; isolate the component from parallel paths for accurate readings |
| Continuity | Across a de-energized path | An audible tone indicates a low-resistance path |

#### Measurement Best Practices

- Select the highest range first if the magnitude is unknown.
- Verify the meter on a known source before and after safety-critical measurements.
- Use a meter with a category rating (CAT III or CAT IV) appropriate to the installation.
- Never measure resistance on a live circuit.
- Return the meter leads to the voltage jack after any current measurement. Leaving them in the current jack and then measuring voltage creates a short circuit.

#### Safety Notes

Electrical work must be performed only by qualified personnel following local regulations and the site's lockout/tagout (LOTO) procedures. Current through the human body, rather than voltage alone, determines the severity of shock, but higher voltages drive more current through body resistance. Even 24 VDC systems can cause burns and ignite arcs when short-circuited.

---

### Troubleshooting with Electrical Fundamentals

#### Typical Fault Symptoms and Causes

| Symptom | Likely Electrical Cause |
| --- | --- |
| Output LED on but load does not operate | Open wire (infinite resistance), blown fuse, lost common |
| Load operates weakly or intermittently | Excessive voltage drop, loose terminal (high contact resistance) |
| Input never turns on | Open circuit, no supply voltage, wrong sink/source polarity |
| Input always on | Short circuit, leakage current from a triac or two-wire sensor, wiring fault |
| Fuse repeatedly blows | Overload or short circuit (current exceeds rating) |
| Terminal block or wire hot | High resistance connection or overloaded conductor ($P = I^2 R$) |
| Analog reading stuck at 0 mA | Broken loop wire, no loop power, transmitter fault |
| Analog reading noisy or erratic | Poor shielding or grounding, ground loop, damaged cable |

#### Diagnostic Flow for an Unresponsive Output Load

```mermaid
flowchart TD
    A["Load does not operate"] --> B{"PLC output status ON in the program?"}
    B -- "No" --> C["Troubleshoot program logic and interlocks"]
    B -- "Yes" --> D{"Output indicator LED lit?"}
    D -- "No" --> E["Check module power, module fault status, and output group supply"]
    D -- "Yes" --> F{"Voltage present across the load terminals?"}
    F -- "No" --> G["Check fuse, output common, wiring continuity, and terminal connections"]
    F -- "Yes, but low" --> H["Check voltage drop, supply sag, and connection resistance"]
    F -- "Yes, correct" --> I{"Load resistance and current as expected?"}
    I -- "No" --> J["Replace or repair load: open or shorted coil or winding"]
    I -- "Yes" --> K["Check the mechanical side of the actuator"]
```

#### Interpreting Resistance Readings on a De-energized Coil

| Reading | Interpretation |
| --- | --- |
| Near the nominal coil resistance (datasheet) | Coil winding is likely intact |
| Open (OL or infinite) | Broken winding or wire |
| Near zero | Shorted turns or shorted wiring |
| Significantly lower than nominal | Partial shorted turns |

---

### Common Mistakes

1. **Measuring current in parallel.** This creates a short circuit through the meter.
2. **Ignoring wire resistance** on long 24 VDC runs, leading to under-voltage at the load.
3. **Forgetting inrush current** when sizing PLC outputs and fuses.
4. **Using Ohm's Law directly for AC inductive loads** without accounting for impedance and power factor.
5. **Confusing apparent power (VA) with real power (W)** when sizing transformers and UPS units.
6. **Overloading an output common** by checking only per-point current ratings.
7. **Measuring resistance on a powered circuit,** which gives meaningless values and can damage the meter.
8. **Assuming a sensor is "off" when voltage reads low,** when the real cause may be a leakage path from a two-wire sensor or triac output.
9. **Skipping flyback protection** on inductive DC loads.
10. **Mixing up conventional current and electron flow** when interpreting sink and source terminology.

---

### Quick Reference Summary

| Quantity | Symbol | Unit | Measured With | Formula |
| --- | --- | --- | --- | --- |
| Voltage | $V$ | volt (V) | Voltmeter, in parallel | $V = IR = P/I$ |
| Current | $I$ | ampere (A) | Ammeter, in series | $I = V/R = P/V$ |
| Resistance | $R$ | ohm (Ω) | Ohmmeter, de-energized | $R = V/I = V^2/P$ |
| Power | $P$ | watt (W) | Wattmeter or computed | $P = VI = I^2R = V^2/R$ |
| Energy | $E$ | joule (J), kWh | Energy meter | $E = Pt$ |

**Conclusion**

Voltage, current, resistance, and power form the quantitative basis of every PLC installation. Ohm's Law connects the first three, and the power law translates them into heat, work, and energy cost. Applying them to real wiring and hardware decisions means checking that voltage reaches each device after voltage drop, that currents stay within module, wire, and fuse ratings, and that power dissipation is manageable in the enclosure. Specific module limits, thresholds, and behaviors differ between manufacturers and models, so always confirm values against the relevant datasheets and installation manuals.

**Related Topics**

- DC and AC Power Systems and Waveforms
- Impedance, Inductance, and Capacitance
- Kirchhoff's Laws and Circuit Analysis
- Power Factor and Three-Phase Power
- Wire Sizing, Ampacity, and Voltage Drop Calculations
- Circuit Protection: Fuses, Breakers, and Surge Suppression
- Grounding, Bonding, and Noise Mitigation
- Sinking and Sourcing I/O Wiring
- Analog Signal Conditioning and Scaling
- Relays, Contactors, and Solenoid Loads
- Multimeter and Insulation Tester Use
- Lockout/Tagout and Electrical Safety Practices