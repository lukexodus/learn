## Intrinsically Safe Barriers and Isolators


### Overview

**Intrinsic safety (IS)** is a protection technique for electrical equipment used in hazardous (classified) areas where flammable gases, vapors, combustible dusts, or fibers may be present. Instead of containing an explosion (as with explosion-proof enclosures), intrinsic safety **limits the electrical and thermal energy** available in a circuit so that, even under fault conditions, the circuit cannot ignite a specified explosive atmosphere.

In a PLC system, analog input and output signals (4–20 mA loops, RTDs, thermocouples, HART devices, solenoid/valve drivers) frequently originate in or terminate at hazardous areas, while the PLC and its I/O modules sit in a safe area (control room or panel). **Intrinsically safe barriers and isolators** are the interface devices installed between the safe area and the hazardous area. They limit the voltage and current that can reach the field circuit, and in the case of isolators, also provide galvanic isolation and signal conditioning.

Two main device families are used:

- **Zener barriers (shunt-diode safety barriers):** passive devices using zener diodes, series resistors, and a fuse to limit voltage and current.
- **Galvanic isolators (isolated barriers):** active or loop-powered devices using transformers, optocouplers, or other isolation techniques to separate the safe-area and hazardous-area circuits.

**Key Points**

- Intrinsic safety works by **energy limitation**: voltage, current, power, capacitance, and inductance are all restricted to values below the ignition energy of the hazardous gas group.
- A barrier or isolator is part of a **certified intrinsically safe system**; the field device, the interface device, and the cable must be **compatible** (entity parameters or system certification).
- **Zener barriers** need a high-integrity **intrinsic safety earth** connection; **galvanic isolators** generally do not.
- Isolators can provide **signal conditioning, power supply, line fault detection, and HART pass-through**; barriers typically provide only protection.
- Installation must follow applicable standards (IEC 60079 series, NEC/CEC Articles 504/505/506, ATEX/IECEx directives and schemes) and the device certificate's **conditions of use**.
- Approval marking, certificate documentation, and a documented **system/loop verification** (entity calculation) are required for each IS loop.

### Hazardous Area Fundamentals

#### Why Ignition Occurs

For an explosion to occur, three elements must coincide: a **fuel** (gas, vapor, or dust), an **oxidizer** (normally air), and an **ignition source**. Electrical circuits can provide an ignition source in two ways:

- **Electrical sparking:** release of stored energy (inductive or capacitive) during make/break of contacts or a wiring fault.
- **Hot surfaces:** components or conductors that heat above the auto-ignition temperature of the gas.

Intrinsic safety targets both by limiting energy and power, and by ensuring surface temperatures remain within a temperature class.

#### Area Classification Systems

Two principal systems exist; marking and terminology differ by region.

| Aspect | Zone System (IEC / ATEX / NEC 505) | Division System (NEC 500 / CEC) |
| --- | --- | --- |
| Continuous presence of gas | Zone 0 | Division 1 |
| Likely during normal operation | Zone 1 | Division 1 |
| Not likely, short duration if present | Zone 2 | Division 2 |
| Dust: continuous / likely / unlikely | Zone 20 / 21 / 22 | Division 1 / 1 / 2 |

Zone 0 generally requires the most stringent protection. Intrinsic safety is one of the few protection concepts accepted for Zone 0 when using category **"ia"** equipment (see below).

#### Gas Groups and Ignition Energy

Gases are grouped by how easily they ignite. Lower minimum ignition energy means a stricter allowable energy limit.

| IEC/ATEX Group | NEC Gas Group | Representative Gas | Relative Ignition Sensitivity |
| --- | --- | --- | --- |
| IIC | A, B | Hydrogen, acetylene | Most sensitive |
| IIB | C | Ethylene | Intermediate |
| IIA | D | Propane, methane (industrial) | Least sensitive (of gas groups) |
| I | (Mining) | Methane (underground mines) | Mining-specific |

An IIC-rated device can be used with IIB and IIA gases; the reverse is not allowed. Allowable capacitance and inductance values are **larger** for less sensitive groups.

#### Temperature Classes

Equipment is also assigned a temperature class (T1–T6) based on its maximum surface temperature; the gas auto-ignition temperature must exceed it.

| Class | Max Surface Temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

### Intrinsic Safety Protection Levels

IEC 60079-11 defines levels of protection based on the number of faults the circuit must tolerate while remaining safe:

| Level | Faults Considered | Typical Zone | Safety Factor on Spark Ignition Tests |
| --- | --- | --- | --- |
| **ia** | Up to two faults (any combination) | Zone 0, 1, 2 | 1.5 |
| **ib** | One fault | Zone 1, 2 | 1.5 |
| **ic** | Normal operation only (no countable faults) | Zone 2 | 1.0 |

North American practice uses a related concept (e.g., NEC 504 IS "two-fault" and "one-fault" evaluations); specific requirements differ and should be checked against the current code edition and certificate.

### Intrinsic Safety System Architecture

An IS loop comprises:

1. **Field device** in the hazardous area ("intrinsically safe apparatus")
2. **Field cable** (hazardous area wiring), with defined capacitance and inductance
3. **Interface device** (barrier or isolator) installed in the safe area, or in Zone 2/Division 2 if certified for that location ("associated apparatus")
4. **Safe-area equipment** (PLC analog I/O module, power supply, controller)

The interface device is called **associated apparatus** because it is not itself located in the hazardous area, but it has IS output circuits that enter it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 380" width="960" height="380" role="img">
<title>Intrinsically Safe Loop Architecture (svg_diagram)</title>
<rect width="960" height="380" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Intrinsically Safe Loop Architecture (svg_diagram)</text>
<rect x="20" y="50" width="400" height="300" rx="10" fill="#eaf5ea" stroke="#2f7d3b" stroke-width="2" />
<text x="220" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1d4d25">SAFE AREA</text>
<rect x="540" y="50" width="400" height="300" rx="10" fill="#fdecea" stroke="#b3261e" stroke-width="2" />
<text x="740" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#7a1a15">HAZARDOUS AREA (Zone 0/1/2)</text>
<line x1="420" y1="50" x2="420" y2="350" stroke="#444444" stroke-width="2" stroke-dasharray="8,5" />
<line x1="540" y1="50" x2="540" y2="350" stroke="#444444" stroke-width="2" stroke-dasharray="8,5" />
<text x="480" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Area</text>
<text x="480" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">boundary</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<rect x="40" y="130" width="110" height="80" rx="8" fill="#e6f5e9" stroke="#2f7d3b" stroke-width="1.5" />
<text x="95" y="162">PLC AI/AO</text><text x="95" y="180">module</text>
<rect x="200" y="110" width="190" height="120" rx="8" fill="#fdf3dc" stroke="#9a6b00" stroke-width="1.5" />
<text x="295" y="140" font-weight="bold">Barrier or isolator</text><text x="295" y="160">(associated apparatus)</text><text x="295" y="182">Limits V, I, P</text><text x="295" y="200">Uo, Io, Po, Co, Lo</text>
<rect x="580" y="130" width="130" height="80" rx="8" fill="#e8f1fb" stroke="#2b5c8a" stroke-width="1.5" />
<text x="645" y="162">Field cable</text><text x="645" y="180">Ccable, Lcable</text>
<rect x="760" y="130" width="160" height="80" rx="8" fill="#f3e8fb" stroke="#6b2b8a" stroke-width="1.5" />
<text x="840" y="162">Field device</text><text x="840" y="180">Ui, Ii, Pi, Ci, Li</text>
</g>
<g stroke="#333333" stroke-width="1.5" marker-end="url(#arrIS)">
<line x1="150" y1="170" x2="198" y2="170" />
<line x1="390" y1="170" x2="578" y2="170" />
<line x1="710" y1="170" x2="758" y2="170" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="295" y="270">Zener barrier: needs IS earth</text>
<text x="295" y="288">Galvanic isolator: no IS earth,</text>
<text x="295" y="306">isolates signal and supply</text>
<text x="740" y="270">Entity rule: Uo is at most Ui,</text>
<text x="740" y="288">Io is at most Ii, Po is at most Pi,</text>
<text x="740" y="306">Co at least Ci + Ccable, Lo at least Li + Lcable</text>
</g>
</svg>

### Entity Concept and Loop Verification

The **entity concept** is the standard method for verifying that a field device, a cable, and an interface device are compatible in an IS loop.

#### Parameters

| Side | Symbol | Meaning |
| --- | --- | --- |
| Barrier/isolator output (hazardous side) | $U_o$ (or $V_{oc}$, $V_t$) | Maximum open-circuit output voltage |
|  | $I_o$ (or $I_{sc}$, $I_t$) | Maximum short-circuit output current |
|  | $P_o$ | Maximum output power |
|  | $C_o$ (or $C_a$) | Maximum allowed external capacitance |
|  | $L_o$ (or $L_a$) | Maximum allowed external inductance |
|  | $L_o/R_o$ | Maximum allowed inductance-to-resistance ratio |
| Field device (input) | $U_i$ (or $V_{max}$) | Maximum input voltage the device can withstand safely |
|  | $I_i$ (or $I_{max}$) | Maximum input current the device can withstand safely |
|  | $P_i$ | Maximum input power |
|  | $C_i$ | Equivalent internal capacitance |
|  | $L_i$ | Equivalent internal inductance |
| Cable | $C_c$ | Cable capacitance (total length) |
|  | $L_c$ | Cable inductance (total length) |

Symbol names differ by standard and manufacturer (for example, $V_{oc}$ vs. $U_o$), but the logic is the same.

#### Entity Compatibility Rules

The interface device output must not exceed what the field device and cable can safely accept:

$$U_o \le U_i$$



$$I_o \le I_i$$



$$P_o \le P_i$$

The total capacitance and inductance that the interface device can safely drive must be at least the field device plus cable values:

$$C_o \ge C_i + C_c$$



$$L_o \ge L_i + L_c$$

If $L_o$ is not sufficient but the $L/R$ ratio is satisfied, the cable inductance-to-resistance ratio rule may be used instead:

$$\frac{L_c}{R_c} \le \frac{L_o}{R_o}$$

**Important:** If a field device is **simple apparatus** (see below), it does not need its own entity parameters.

#### Simple Apparatus

Certain passive devices are regarded as **simple apparatus** because they cannot store or generate significant energy: switches, thermocouples, RTDs, LEDs (with limits), resistors, and junction boxes (with passive terminals). IEC 60079-11 and national codes define limits (approximately 1.5 V, 100 mA, 25 mW). Simple apparatus still must meet temperature classification and may need to be installed per IS rules, but does not need its own certificate. Verification may be required that the barrier output is suitable for the energy that the simple apparatus could store or dissipate.

#### Worked Example: Entity Verification for a 4–20 mA Transmitter

**Example**

An IS loop uses a loop-powered 4–20 mA pressure transmitter in a Zone 1 IIC area connected through a barrier. Parameters (illustrative values, not from a specific product):

| Item | Parameters |
| --- | --- |
| Barrier (associated apparatus) | $U_o = 28\ \text{V}$, $I_o = 93\ \text{mA}$, $P_o = 0.65\ \text{W}$, $C_o = 0.083\ \mu\text{F}$, $L_o = 3.0\ \text{mH}$ |
| Transmitter | $U_i = 30\ \text{V}$, $I_i = 100\ \text{mA}$, $P_i = 0.75\ \text{W}$, $C_i = 5\ \text{nF}$, $L_i = 10\ \mu\text{H}$ |
| Cable | 300 m at $C = 100\ \text{pF/m}$ and $L = 1\ \mu\text{H/m}$ |

Cable parameters:

$$C_c = 300 \times 100\ \text{pF} = 30{,}000\ \text{pF} = 30\ \text{nF}$$



$$L_c = 300 \times 1\ \mu\text{H} = 300\ \mu\text{H}$$

Checks:

| Rule | Calculation | Result |
| --- | --- | --- |
| $U_o \le U_i$ | 28 V ≤ 30 V | Pass |
| $I_o \le I_i$ | 93 mA ≤ 100 mA | Pass |
| $P_o \le P_i$ | 0.65 W ≤ 0.75 W | Pass |
| $C_o \ge C_i + C_c$ | 83 nF ≥ 5 nF + 30 nF = 35 nF | Pass |
| $L_o \ge L_i + L_c$ | 3000 μH ≥ 10 μH + 300 μH = 310 μH | Pass |

All rules are satisfied, so the combination is compatible. The loop must still be checked for **functional** requirements (operating voltage and resistance), discussed below.

### Zener Barriers

#### Construction

A passive zener barrier typically contains:

1. A **fuse** (in the safe-area side) that blows if the zener diodes conduct excessively.
2. Two or three **zener diodes** (redundancy) connected from the signal line to the **IS earth** bus, clamping the voltage.
3. A **series resistor** on the hazardous-side line, limiting the current.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 360" width="960" height="360" role="img">
<title>Zener Barrier Internal Structure (svg_diagram)</title>
<rect width="960" height="360" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Zener Barrier Internal Structure (svg_diagram)</text>
<g stroke="#333333" stroke-width="2" fill="none">
<line x1="60" y1="120" x2="180" y2="120" />
<rect x="180" y="105" width="90" height="30" fill="#fdf3dc" />
<line x1="270" y1="120" x2="420" y2="120" />
<line x1="420" y1="120" x2="600" y2="120" />
<rect x="600" y="105" width="110" height="30" fill="#e8f1fb" />
<line x1="710" y1="120" x2="900" y2="120" />
<line x1="60" y1="270" x2="900" y2="270" />
<line x1="350" y1="120" x2="350" y2="150" />
<line x1="350" y1="150" x2="350" y2="180" />
<line x1="350" y1="220" x2="350" y2="270" />
<line x1="470" y1="120" x2="470" y2="150" />
<line x1="470" y1="150" x2="470" y2="180" />
<line x1="470" y1="220" x2="470" y2="270" />
</g>
<g stroke="#333333" stroke-width="2" fill="#dddddd">
<polygon points="335,180 365,180 350,205" />
<line x1="333" y1="207" x2="367" y2="207" />
<polygon points="455,180 485,180 470,205" />
<line x1="453" y1="207" x2="487" y2="207" />
</g>
<g fill="#333333"><circle cx="350" cy="120" r="4" /><circle cx="470" cy="120" r="4" /><circle cx="60" cy="120" r="5" /><circle cx="900" cy="120" r="5" /><circle cx="60" cy="270" r="5" /></g>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<text x="225" y="98">Fuse</text>
<text x="655" y="98">Series resistor</text>
<text x="410" y="150" text-anchor="end">Zener diodes</text>
<text x="410" y="168" text-anchor="end">(redundant)</text>
<text x="60" y="90">Safe-area side</text>
<text x="900" y="90">Hazardous-area side</text>
<text x="480" y="300">IS earth bus (high-integrity connection to plant earth)</text>
<text x="480" y="335" fill="#555555">Illustrative single-channel diagram; real barriers vary by model and polarity</text>
</g>
</svg>

#### Operating Principle

1. During **normal operation**, the voltage on the line is below the zener breakdown threshold, so the diodes do not conduct and the signal passes with only the series resistance in the path.
2. If a **fault** raises the safe-area voltage above the zener threshold, the diodes conduct and divert the excess current to IS earth, clamping the hazardous-side voltage.
3. If the fault current continues, the **fuse blows**, permanently disconnecting the hazardous area. A blown fuse means the barrier must be **replaced**, not reset, and the fault in the safe area investigated.
4. The **series resistor** limits the short-circuit current available to the hazardous area to approximately $I_o \approx U_z / R_s$, where $U_z$ is the zener voltage and $R_s$ the series resistance (the certificate values govern in practice).

#### Typical Zener Barrier Types

| Barrier Type | Typical Use | Notes |
| --- | --- | --- |
| Positive polarity, 28 V | Two-wire transmitters, 4–20 mA | Common for loop-powered transmitters |
| Negative polarity | Systems with reversed polarity | Must match PLC supply polarity |
| AC / polarity-independent | Switches, proximity sensors | Zeners on both polarities |
| Switch/proximity input barriers | Digital input | Not analog but sold in the same ranges |
| Solenoid/valve driver barriers | Digital output | Different series resistance |
| Analog output barriers | I/P converters, positioners | Limited drive voltage |

#### Voltage and Resistance Budget for a Zener-Barrier Loop

A zener barrier adds series resistance (often around 200–340 Ω, depending on model) and consumes a share of the supply voltage. The remaining voltage must still power the transmitter at maximum loop current.

$$V_{supply} \ge V_{tx,min} + I_{max}\,\big(R_{barrier} + R_{cable} + R_{sense}\big)$$

where $R_{sense}$ is the PLC input shunt or sense resistor (commonly 250 Ω for 1–5 V conversion, or lower for modules with internal shunts).

**Example**

Assume a 24 V DC supply, a transmitter with minimum operating voltage of 12 V, a maximum loop current of 22 mA (high alarm), a barrier resistance of 300 Ω, cable resistance of 40 Ω, and a 250 Ω sense resistor:

$$V_{required} = 12 + 0.022 \times (300 + 40 + 250) = 12 + 0.022 \times 590 = 12 + 12.98 = 24.98\ \text{V}$$

Required 24.98 V exceeds the available 24 V, so this loop **fails** the voltage budget. Options include a higher supply voltage (within barrier limits, since the barrier's rated working voltage is typically around 26–28 V), a lower-resistance barrier or a different-type isolator, a smaller sense resistor, or a transmitter with a lower minimum operating voltage. This kind of **voltage-drop limitation** is one of the main practical reasons to select galvanic isolators for 4–20 mA loops.

#### Intrinsic Safety Earth Requirements

Zener barriers depend on an **IS earth** connection that diverts fault current. Typical requirements (verify against the specific certificate and local code):

- **Low-resistance** earth path; many certifications require less than 1 Ω from the barrier earth bus to the plant earthing point.
- **Two independent conductors** or a conductor of adequate cross-section (commonly at least 4 mm²; some installations use 2.5 mm² or larger per the certificate) so a single conductor failure does not remove the earth.
- The IS earth is **separate from instrument or signal earth** for noise purposes, but ultimately connected to the main plant earth at one point.
- The earth must not carry foreign currents (avoid sharing with power earths in a way that could elevate its potential).
- The **earth connection must be inspected and tested** periodically; loss of IS earth removes the protection.

#### Advantages and Limitations of Zener Barriers

| Advantages | Limitations |
| --- | --- |
| Simple, passive, no external power | Require reliable IS earth |
| Low cost | Voltage drop reduces available loop voltage |
| Wide industry familiarity | No galvanic isolation (ground-referenced loops) |
| Compact | Cannot pass signals with ground loops cleanly |
| Fast response | Blown fuse requires replacement |
| No power consumption beyond loop | Limited signal conditioning, limited diagnostics |

### Galvanic Isolators (Isolated Barriers)

#### Construction and Principle

A galvanic isolator separates the **hazardous-area circuit** from the **safe-area circuit** by an isolation barrier (transformer, optocoupler, or other means). The energy-limiting circuitry on the hazardous side uses active components (often including redundant current and voltage limiting) so that the hazardous-side energy stays within the certified limits, while the isolation barrier prevents fault voltages on the safe side from reaching the hazardous side except as limited.

Because the isolation barrier does not rely on a ground path to divert fault energy, **no IS earth is required** for the IS function. A functional/protective supply earth may still be needed for the isolator's own power supply, and shielding practices still apply.

#### Common Types

| Type | Function |
| --- | --- |
| **Transmitter power supply (loop-powered) isolator** | Powers a 2-wire transmitter from the safe area and outputs an isolated 4–20 mA to the PLC |
| **Repeater power supply isolator (HART)** | Powers the loop and repeats the 4–20 mA with HART pass-through |
| **Current/voltage output isolator for I/P and positioners** | Accepts a 4–20 mA from the PLC AO and drives the hazardous-area device, with optional HART |
| **Temperature converter / isolator for RTD and thermocouple** | Accepts sensor signals from the hazardous area, linearizes, and outputs 4–20 mA |
| **Switch amplifier / digital isolator** | Isolates proximity sensors, NAMUR sensors, switches; relay or transistor output |
| **Solenoid driver isolator** | Digital output energy-limited for valves |
| **Frequency/pulse isolator** | Isolates flow meter pulses and speed sensors |
| **Fieldbus/IS power conditioners** | Power for FOUNDATION Fieldbus and PROFIBUS PA segments |

#### Typical Features

- **Galvanic isolation** between input, output, and (when applicable) supply (3-port isolation).
- **Line fault detection (LFD)** for open circuit and short circuit of field wiring, signalled via an alarm output or contact.
- **Signal conditioning:** scaling, filtering, linearization, and in some models configurable ranges using DIP switches or software.
- **HART transparency:** bidirectional pass-through of HART signals.
- **DIN-rail mounting** with optional power rail or bus connections.
- **Hot-swap** in some systems and **redundant power** options.
- **Wide operating voltage** (e.g., 20–35 V DC, 24 V DC nominal) with low voltage drop when used as transmitter supplies.

#### Voltage Budget with Galvanic Isolators

Galvanic isolators that power a loop provide a defined **hazardous-side voltage at a given current** (for example about 16 V at 20 mA, a figure that depends on the model). The transmitter and cable must operate within that available voltage:

$$V_{available} \ge V_{tx,min} + I_{max}\,R_{cable}$$

**Example**

An isolator supplies about 16 V at 20 mA to the field circuit (illustrative figure, not a specific model). With the transmitter minimum of 12 V, a cable loop resistance of 40 Ω, and $I_{max} = 22\ \text{mA}$:

$$V_{required} = 12 + 0.022 \times 40 = 12.88\ \text{V}$$

The available 16 V exceeds the required 12.88 V, so the loop is feasible with a margin of roughly 3 V. The maximum cable resistance at which the budget still holds is:

$$R_{cable,max} = \frac{16 - 12}{0.022} \approx 182\ \Omega$$

Because the isolator performs the conversion and the sense resistor is on the safe side, fewer drops appear in the hazardous loop than in a zener-barrier loop. Actual output voltage behavior is model-dependent; consult the datasheet.

#### Advantages and Limitations of Galvanic Isolators

| Advantages | Limitations |
| --- | --- |
| No IS earth required | Higher cost per channel |
| Breaks ground loops and reduces noise | Require auxiliary power supply |
| Higher available field voltage and lower drop | Slightly more heat dissipation and larger footprint |
| Signal conditioning, line fault detection, diagnostics | Active electronics have their own failure modes |
| HART transparent options | Response time may be slightly longer than passive barriers |
| Can interface directly with many field device types | Certain models may require configuration |

### Zener Barrier vs. Galvanic Isolator Comparison

| Criterion | Zener Barrier | Galvanic Isolator |
| --- | --- | --- |
| Principle | Shunt diodes, fuse, series resistor | Transformer/optocoupler isolation with active limiting |
| IS earth required | Yes | No |
| Galvanic isolation | No | Yes |
| Power supply needed | No (loop-powered by system) | Yes (24 V DC typically) |
| Voltage drop in loop | Higher (barrier resistance) | Lower field-side impact, defined by isolator design |
| Cost | Lower | Higher |
| Signal conditioning | None | Optional (range, linearization, LFD) |
| HART compatibility | Possible, needs low-impedance considerations | Common, with HART-transparent models |
| Heat | Low | Moderate |
| Installation complexity | Earth system design and testing | Simpler wiring, no IS earth |
| Typical use | Simple, low-cost, existing installations | Modern installations, mixed signals, noisy or ground-loop-prone systems |
| Failure mode | Fuse blows, requires replacement | Electronic failure; diagnostic outputs may report |

```mermaid
flowchart TD
    A["Start: field device in hazardous area"] --> B{"Is the signal ground-referenced and does the plant have a verified IS earth?"}
    B -- "No or uncertain" --> G["Choose galvanic isolator"]
    B -- "Yes" --> C{"Is the voltage budget sufficient with barrier resistance?"}
    C -- "No" --> G
    C -- "Yes" --> D{"Need signal conditioning, line fault detection, or full HART?"}
    D -- "Yes" --> G
    D -- "No" --> E{"Cost-sensitive and simple signal?"}
    E -- "Yes" --> F["Zener barrier is viable"]
    E -- "No" --> G
    F --> H["Verify entity parameters, IS earth, certificate, and documentation"]
    G --> H
    H --> I["Document IS loop, install, and inspect"]
```

### Application to Analog Input and Output Modules

#### Analog Input: 4–20 mA Two-Wire Transmitter

Typical arrangement using a **transmitter power supply isolator**:

1. The isolator receives 24 V DC and provides a limited-energy loop supply to the field transmitter.
2. The transmitter modulates the loop current (4–20 mA) in response to the process variable.
3. The isolator reproduces this current on its safe-area output, either as a **sourcing** or **sinking** 4–20 mA signal, to the PLC AI module.
4. The PLC AI module can be configured for a **passive (sink) input** or **active (source)** input, depending on the isolator output type.

Wiring considerations:

- Check whether the PLC input channel **supplies loop power** or expects a **powered signal**; mismatched configurations lead to zero or erratic readings.
- Where **HART** communication is needed, use a HART-transparent isolator and keep the total loop impedance within the HART requirement (commonly in the range of 230–600 Ω, depending on the devices; verify with device documentation).
- If the AI module is a **4-wire (active) input**, the isolator must output a passive 4–20 mA signal.

#### Analog Input: Four-Wire (Externally Powered) Devices

The device powers itself and sources a 4–20 mA signal. A **repeater** or **signal isolator** conditions the hazardous-side output signal and may supply the energy limitation required by the standard, but the device must have appropriate IS certification for its signal and supply pins. The field device must declare entity parameters for its terminals.

#### Analog Input: RTD and Thermocouple

- **RTD**: usually simple apparatus, so a **temperature converter isolator** with certified sensor inputs drives the RTD measurement current (typically about 0.2–1 mA) and linearizes the result to 4–20 mA or a bus signal.
- **Thermocouple**: also simple apparatus; the isolator provides cold junction compensation, burnout detection, and linearization.
- Direct RTD/TC modules in the PLC cannot connect to hazardous-area sensors without an interface device in most cases, unless the module itself is certified associated apparatus (some specialized IS I/O systems are certified).

#### Analog Output: I/P Converters and Valve Positioners

An analog output signal from the PLC to an I/P converter or smart positioner in the hazardous area passes through an **output isolator** (often HART-transparent) that limits voltage and current to the field device:

1. PLC AO module outputs 4–20 mA.
2. The isolator drives the hazardous-area circuit with energy-limited current, within its compliance voltage.
3. The positioner or I/P converter receives the signal; HART messages pass through if supported.

**Compliance considerations:**

- The isolator or barrier **drive voltage** must overcome the field device's **voltage drop** at 20 mA (often 8–10 V for positioners; check datasheets).
- Cable resistance and the barrier/isolator internal resistance reduce available voltage.
- For HART-enabled positioners, verify HART communication still works with the chosen isolator (loop impedance and filtering).

#### Intrinsically Safe Remote I/O

An alternative to individual barriers is an **IS remote I/O system**, where an I/O assembly placed in Zone 1/2 (or safe area adjacent to the hazard) provides IS-certified analog channels directly, with certified bus connections to the PLC. This reduces cabinet space and wiring and enables per-channel HART access. Certification, power budgets, and bus connections are product-specific.

### Selection Criteria

Use the following list when selecting a barrier or isolator for an analog loop:

1. **Signal type and direction:** analog input (transmitter), analog output (positioner, I/P), temperature, frequency, discrete.
2. **Field device certification:** gas group, temperature class, protection level, entity parameters (or system certification).
3. **Entity match:** $U_o \le U_i$, $I_o \le I_i$, $P_o \le P_i$, and $C_o$/$L_o$ sufficient for device plus cable.
4. **Zone and protection level:** ia for Zone 0 loops, ib for Zone 1, ic for Zone 2 as applicable.
5. **Gas group:** IIC if hydrogen/acetylene are possible; otherwise IIB or IIA.
6. **Voltage budget:** available voltage at the field device across the entire current range, including high alarm current.
7. **HART or fieldbus requirement:** HART transparency, impedance limits.
8. **Safe-area power and I/O configuration:** PLC input type (sink/source), loop power, voltage levels.
9. **Environmental conditions:** temperature, humidity, vibration, enclosure type, mounting location (safe area vs. Zone 2/Division 2).
10. **Diagnostics:** line fault detection, status outputs, SIL ratings if used in safety functions.
11. **Installation practicalities:** DIN-rail density, power rail, hot swap, wiring termination, cabinet heat.
12. **Approvals:** ATEX, IECEx, UL/cUL/FM, CSA, or other regional approvals.
13. **Lifecycle and maintenance:** replacement strategy, spares, calibration interval.

### Installation Practices

#### Segregation and Marking

- **Separate IS wiring** from non-IS wiring. Maintain the separation distance specified by the standard (commonly 50 mm between IS and non-IS conductors, or use of a grounded metal partition or separate trays).
- **Color-code** IS wiring, typically **light blue** for IS cables and terminals (in many jurisdictions), and apply **"Intrinsically Safe"** labels.
- Use separate **marshalling terminal blocks** for IS circuits, with clear labeling.
- Do **not** mix IS and non-IS circuits in the same multicore cable unless the cable is specifically designed and certified for that use.
- Use **separate enclosures or partitions** in panels containing barriers and non-IS circuits, and provide **clearances at barrier terminals** so that field and safe-side connections cannot be inadvertently touched together.

#### Cable and Termination

- Use cable whose **capacitance and inductance per meter** are known; calculate total cable parameters for the full length.
- Maintain **shield grounding** according to design: commonly grounded at the safe area, with the hazardous-area end isolated (floating) to avoid ground loops, unless the system certificate states otherwise.
- Terminate unused conductors in multi-pair cables correctly to avoid unintended energy storage.
- **Do not modify** the barrier or isolator, or open sealed devices.
- Observe **conditions of use** (marked with "X" in some certificate numbers).

#### Location of Associated Apparatus

- Install the barrier or isolator in a **safe area** unless it is also certified for Zone 2/Division 2 (nonincendive or "nA/ec" approvals) installation, in which case it may be installed in that location per the certificate.
- Provide proper **enclosure ratings** (e.g., IP20 for control-room panels; higher if exposed).
- For zener barrier systems, install an **IS earth bus** bonded to the plant earth via a dedicated conductor.

#### Documentation

A compliant IS installation maintains:

- **IS loop drawings / control drawings** (manufacturer's control drawing in North America)
- **Entity parameter calculations**
- **Certificates and approvals** for every associated and field apparatus
- **Cable schedules** with capacitance/inductance data
- **Inspection records** (initial and periodic detailed inspection under IEC 60079-17 and similar codes)
- **Modification records** with re-verification when anything changes

### Testing, Commissioning, and Maintenance

#### Initial Checks

1. Verify **nameplates, tags, and certificates** against the design (gas group, protection level, temperature class).
2. Confirm **entity parameters** and the compatibility calculation for each loop.
3. Inspect **segregation, labeling, and wiring** of IS and non-IS circuits.
4. Verify the **IS earth system** for zener barriers (continuity and resistance per the certificate or code). Do not test with instruments that can inject energy into the IS circuit; use only approved instruments.
5. Check **loop voltage and current** at normal and fault conditions: normal 4–20 mA, high alarm current, low alarm current.
6. Verify **HART communication** if applicable.
7. Perform a standard **loop check and calibration** (verify scaling, alarms, and fault behavior) using only calibration equipment suitable for use with IS circuits, as discussed below.

#### Test Equipment Considerations

- Meters and calibrators used **in the hazardous area** or connected to IS circuits must themselves be **certified for the area** and **compatible** with the loop (their entity parameters must not violate the loop's limits).
- Test on the **safe side** of the barrier or isolator where possible, rather than in the hazardous area.
- **Insulation resistance testing** (megger) must **not** be applied across zener barriers or isolators or across the IS circuit without isolating the devices first, because test voltages can damage barrier components and, in a worst case, compromise protection. Follow the manufacturer's instructions.
- Zener barrier **earth resistance** is measured with an approved method (for example, a four-wire low-resistance meter) and documented.

#### Periodic Inspection

- Visual inspection for damage, corrosion, moisture, loose terminals, and unauthorized modifications.
- Verify that markings and labels remain legible.
- Re-check the **IS earth integrity**.
- For isolators, review **LED indicators**, diagnostic outputs, and line fault alarms.
- Replace **blown barrier fuses** only by replacing the whole barrier, and investigate the cause.
- Inspect and re-verify entity data after any field device replacement, cable change, or device reconfiguration, because a replacement device may have different parameters.

#### Common Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Loop reads 0 mA | Blown barrier fuse, open circuit, no power to isolator | Check supply, check fuse/barrier, measure loop at safe-side terminals |
| Loop stuck at high signal (about 20 to 22 mA) | Transmitter in alarm, saturated loop, shorted wiring | Check HART diagnostics, wiring, insulation |
| Signal clipped at the top of range | Insufficient loop voltage from barrier resistance and burden | Recalculate voltage budget; use isolator or lower burden |
| HART communication fails | High loop impedance, isolator not HART-transparent, noise | Check loop impedance, use HART-compatible isolator, verify wiring |
| Noisy signal with a zener barrier | Ground loop, poor IS earth, shield issue | Verify earth integrity, shield termination |
| Line fault alarm on isolator | Open or short in field wiring | Inspect cable, junction box, device terminals |
| Intermittent errors | Loose terminal, corrosion, moisture | Inspect and re-terminate; check enclosure seals |
| Isolator overheating | Insufficient ventilation, dense mounting | Review spacing and ambient temperature derating |
| Wrong reading after device replacement | Different ranges, trims, or entity parameters | Re-verify entity and scaling; recalibrate |

### Safety Integrity and Functional Safety Considerations

When barriers and isolators are used in **safety instrumented functions (SIFs)**, they are part of the safety loop and must be assessed for functional safety under standards such as IEC 61508 and IEC 61511.

- Many modern isolators have **SIL-rated** variants with published failure rates (λ values), safe failure fraction, and recommended proof test intervals.
- Passive zener barriers are often treated as having very low failure rates and being highly reliable, but their contribution is still included in the loop calculation using manufacturer data. [Inference: exact treatment depends on the manufacturer's safety manual and the organization's methodology.]
- Line fault detection and diagnostic outputs can contribute to diagnostic coverage when wired to the PLC and acted on.
- **Intrinsic safety certification and SIL rating are independent properties.** An IS device may or may not be suitable for a SIF, and a SIL-rated device may or may not be IS approved.

### Standards and Approvals Reference

| Standard / Scheme | Scope |
| --- | --- |
| IEC 60079-0 | General requirements for explosive atmosphere equipment |
| IEC 60079-11 | Equipment protection by intrinsic safety "i" |
| IEC 60079-14 | Electrical installations design, selection, and erection |
| IEC 60079-17 | Inspection and maintenance of electrical installations |
| IEC 60079-25 | Intrinsically safe electrical systems |
| IEC 60079-10-1 | Classification of areas: explosive gas atmospheres |
| ATEX 2014/34/EU | European directive for equipment in explosive atmospheres |
| IECEx | International certification scheme |
| NEC Article 504 | Intrinsically safe systems (North America) |
| NEC Articles 500, 505, 506 | Hazardous location classification and wiring |
| CEC Section 18 | Canadian hazardous location requirements |
| ANSI/ISA 60079 series, UL 913 | North American IS equipment standards |
| FM 3610 | Approval standard for intrinsically safe apparatus (North America) |
| ISA-RP12.06.01 | Recommended practice for installation of IS systems |

Editions and national differences apply. Confirm the currently adopted editions in the jurisdiction of the installation.

#### Reading a Certification Marking

An example (illustrative) marking:

`Ex ia IIC T4 Ga`

| Element | Meaning |
| --- | --- |
| Ex | Explosion-protected equipment |
| ia | Intrinsic safety, protection level "ia" |
| IIC | Gas group (hydrogen/acetylene group, most stringent) |
| T4 | Temperature class (max surface temperature 135 °C) |
| Ga | Equipment protection level suitable for Zone 0 |

Associated apparatus (such as a barrier) is marked with the symbol in square brackets, for example `[Ex ia Ga] IIC`, indicating that the circuit output is IS but the apparatus itself is installed in the safe area.

### Worked Example: Selecting and Verifying an IS Analog Loop

**Example**

Requirement: a 4–20 mA HART pressure transmitter in a Zone 1 IIC area, 250 m from the control room, feeding a PLC AI module. No reliable IS earth is available in the cabinet, and the plant requires HART access for asset management.

**Step 1: Choose interface type**

No IS earth is available and HART is required, so a **HART-transparent galvanic isolator (transmitter power supply)** is chosen.

**Step 2: Gather parameters (illustrative)**

| Item | Parameters |
| --- | --- |
| Isolator | $U_o = 25.2\ \text{V}$, $I_o = 93\ \text{mA}$, $P_o = 0.59\ \text{W}$, $C_o = 107\ \text{nF}$, $L_o = 3\ \text{mH}$; output about 16 V at 20 mA |
| Transmitter | $U_i = 30\ \text{V}$, $I_i = 120\ \text{mA}$, $P_i = 0.8\ \text{W}$, $C_i = 6\ \text{nF}$, $L_i = 5\ \mu\text{H}$, minimum operating voltage 10.5 V (12 V with HART communication assumed in this example) |
| Cable | 250 m, 2×0.75 mm² shielded pair; $C = 120\ \text{pF/m}$, $L = 0.8\ \mu\text{H/m}$, loop resistance about 52 Ω/km for the two conductors in series |

**Step 3: Entity check**

| Rule | Calculation | Result |
| --- | --- | --- |
| $U_o \le U_i$ | 25.2 V ≤ 30 V | Pass |
| $I_o \le I_i$ | 93 mA ≤ 120 mA | Pass |
| $P_o \le P_i$ | 0.59 W ≤ 0.8 W | Pass |
| $C_c$ | $250 \times 120\ \text{pF} = 30\ \text{nF}$ | n/a |
| $C_o \ge C_i + C_c$ | 107 nF ≥ 6 nF + 30 nF = 36 nF | Pass |
| $L_c$ | $250 \times 0.8\ \mu\text{H} = 200\ \mu\text{H}$ | n/a |
| $L_o \ge L_i + L_c$ | 3000 μH ≥ 5 μH + 200 μH = 205 μH | Pass |

**Step 4: Voltage budget**

Cable loop resistance: $R_c = 0.250\ \text{km} \times 52\ \Omega/\text{km} = 13\ \Omega$

$$V_{required} = 12 + 0.022 \times 13 = 12.29\ \text{V}$$

Available 16 V at 20 mA exceeds the required 12.29 V, leaving about 3.7 V of margin.

**Step 5: Check HART**

The loop resistance seen by the HART signal depends on the isolator's internal HART impedance model and is specified in its datasheet. A HART-transparent isolator is designed to meet this requirement; confirm against the datasheet and the device's HART requirements.

**Step 6: Check the PLC side**

Confirm the isolator's safe-area output type (for example, passive/sinking or active/sourcing) against the AI module's channel configuration, and configure the AI module for 4–20 mA with the correct sense or shunt arrangement.

**Conclusion**

The loop is compatible on entity parameters, voltage budget, and functional requirements. Documentation should include the loop drawing, entity calculation, the certificates for the isolator and transmitter, and cable data. Inspection, calibration, and loop check results complete the commissioning record.

### Best Practices and Common Pitfalls

**Best practices**

- Perform and document the **entity calculation** for every IS loop, with certificate references.
- Prefer **galvanic isolators** when IS earth quality is uncertain, loop voltage is tight, or HART and diagnostics are needed.
- Keep **IS and non-IS wiring physically separated** and clearly labeled.
- Verify the **IS earth** at commissioning and periodically for zener barriers.
- Use **calibration and test equipment certified** for IS circuits, and test from the safe side when possible.
- Include **high alarm current (about 21 to 22 mA)** in voltage-budget calculations rather than only 20 mA.
- Maintain a controlled **IS documentation package** and re-verify after any field device or cable change.
- Account for **derating** when mounting many isolators close together on a DIN rail.

**Common pitfalls**

- Replacing a field device with a similar model that has **different entity parameters** without re-verification
- Using a **lower-rated gas group** barrier for a more sensitive gas
- Ignoring **cable capacitance and inductance** on long runs
- Insufficient **loop voltage** at high current, causing clipping or HART failures
- Treating a **blown barrier fuse** as a nuisance and replacing it without investigating the safe-area fault
- Running an **insulation resistance test** through barriers
- Mixing IS and non-IS cores in the same cable without certification
- Assuming a **galvanic isolator** needs no documentation or verification
- Poor or shared **IS earth**, or using the wrong earth bar
- Neglecting **sink/source mismatch** between the isolator output and the PLC AI module
- Using **uncertified test equipment** in a hazardous area

**Conclusion**

Intrinsically safe barriers and isolators are the interface that allows PLC analog I/O to safely exchange signals with field devices in hazardous areas. Zener barriers provide a simple, low-cost, passive solution but depend on a reliable IS earth and impose significant voltage drop, whereas galvanic isolators offer isolation, conditioning, diagnostics, and HART transparency at higher cost and with an auxiliary supply. Whichever is chosen, the safety of the installation rests on the entity-parameter match between the interface device, cable, and field device, correct installation and segregation, a documented verification, and disciplined inspection and maintenance. Values and requirements in this reference are illustrative and vary by device, certificate, standard edition, and jurisdiction, so the manufacturer's certificate and local code must govern the actual installation.

**Related Topics**

- Hazardous area classification (zones, divisions, and gas groups)
- Entity parameters, system certification, and IS loop drawings
- HART communication through barriers and isolators
- 4–20 mA loop power, compliance voltage, and burden calculations
- Analog input module configuration (sink/source, ranges, diagnostics)
- Analog output modules and valve positioner interfacing
- RTD and thermocouple signal conditioning in hazardous areas
- IS earthing and bonding system design
- Fieldbus (FOUNDATION Fieldbus, PROFIBUS PA) IS segments and FISCO
- Remote I/O systems for hazardous areas (Zone 1/2 mounted)
- Other protection concepts (flameproof "d", increased safety "e", nonincendive, "nA/ec")
- SIL assessment and proof testing of IS interface devices
- Inspection and maintenance of hazardous area installations (IEC 60079-17)