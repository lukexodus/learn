## Inductive and Capacitive Proximity Sensors

### Introduction

A **proximity sensor** detects the presence of an object without physical contact and reports it as an electrical signal that a PLC reads on a discrete input (or, for analog variants, an analog input). Proximity sensors have no moving contacts, so they suffer no mechanical wear, switch quickly, and are sealed against dust, oil, and moisture. This makes them a common choice in industrial automation.

Two families dominate:

- **Inductive proximity sensors** detect **metallic** objects using a high-frequency electromagnetic field.
- **Capacitive proximity sensors** detect **metallic and non-metallic** objects (plastics, glass, wood, liquids, powders, granules) by sensing a change in capacitance.

**Key Points**

- Inductive sensors respond to conductive targets through eddy-current losses. Capacitive sensors respond to changes in dielectric properties near an electrode.
- Rated sensing distance depends on target material, size, and mounting. Always derate using correction factors and the assured operating distance.
- Output polarity (PNP/NPN) must match the PLC input type (sinking/sourcing).
- Values quoted in this document are typical. Behavior and specifications vary by manufacturer and model, so consult the datasheet.

---

### Operating Principles

#### Inductive Sensing

An inductive sensor contains an **LC oscillator** whose coil generates a high-frequency alternating magnetic field (typically in the range of tens of kHz to several hundred kHz) in front of the active face.

1. With no target present, the oscillator runs at its full amplitude.
2. When a conductive target enters the field, **eddy currents** are induced in the target surface.
3. Eddy currents dissipate energy, which loads (damps) the oscillator. The oscillation amplitude drops, or the frequency shifts, depending on the design.
4. An evaluation circuit (demodulator and Schmitt trigger) compares the amplitude with a threshold and switches the output.

The resonant frequency of the sensing circuit is:

$$f_0 = \frac{1}{2\pi\sqrt{LC}}$$

The depth to which the field penetrates the target is described by the **skin depth**:

$$\delta = \sqrt{\frac{1}{\pi f \mu \sigma}}$$

where $f$ is the oscillator frequency, $\mu$ the permeability of the target, and $\sigma$ its electrical conductivity.

Qualitatively, ferrous steel (high permeability, moderate conductivity) produces larger losses and therefore the longest sensing range. Copper and aluminum (low permeability, high conductivity) produce smaller damping at the same distance, which is why their sensing range is reduced. **Factor 1** sensors use different evaluation methods so that the range is nearly the same for all metals.

#### Capacitive Sensing

A capacitive sensor has an electrode (and often a compensation or guard electrode) that forms an open capacitor with its surroundings. The capacitance of an ideal parallel-plate arrangement is:

$$C = \frac{\varepsilon_0 \varepsilon_r A}{d}$$

where $\varepsilon_0$ is the vacuum permittivity, $\varepsilon_r$ the relative permittivity of the material between the electrodes, $A$ the effective area, and $d$ the separation.

When an object approaches the active face, the effective capacitance increases, because the object has a higher $\varepsilon_r$ than air (or is conductive and effectively shortens $d$). In a typical RC-oscillator design, this increase causes the oscillator amplitude to **rise** and cross a threshold. Note that this is the opposite of the inductive behavior, where amplitude falls.

Because the principle depends on permittivity, objects with a high dielectric constant (water, for example) are detected at longer distances than low-permittivity materials.

**Example: Relative permittivity of common materials (approximate)**

| Material | Approx. $\varepsilon_r$ |
| --- | --- |
| Air / vacuum | 1 |
| Foam, expanded plastics | 1.1 – 1.5 |
| PTFE, polyethylene | 2 |
| Paper, cardboard | 2 – 4 |
| Oil | 2 – 4 |
| PVC, nylon | 3 – 4 |
| Glass | 3.7 – 10 |
| Ethanol | ~25 |
| Water | ~80 |

Values vary with temperature, moisture content, and composition.

---

### Functional Block Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 270" width="780" height="270" font-family="sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Proximity Sensor Functional Blocks (svg_diagram)</text>
<rect x="30" y="70" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="85" y="97" text-anchor="middle" fill="currentColor">Sensing</text>
<text x="85" y="115" text-anchor="middle" fill="currentColor">element</text>
<rect x="170" y="70" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="225" y="105" text-anchor="middle" fill="currentColor">Oscillator</text>
<rect x="310" y="70" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="365" y="97" text-anchor="middle" fill="currentColor">Demodulator</text>
<text x="365" y="115" text-anchor="middle" fill="currentColor">/ detector</text>
<rect x="450" y="70" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="505" y="97" text-anchor="middle" fill="currentColor">Schmitt</text>
<text x="505" y="115" text-anchor="middle" fill="currentColor">trigger</text>
<rect x="590" y="70" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="645" y="97" text-anchor="middle" fill="currentColor">Output stage</text>
<text x="645" y="115" text-anchor="middle" fill="currentColor">PNP / NPN</text>
<line x1="140" y1="100" x2="168" y2="100" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="280" y1="100" x2="308" y2="100" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="420" y1="100" x2="448" y2="100" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="560" y1="100" x2="588" y2="100" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="700" y1="100" x2="760" y2="100" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<text x="730" y="88" text-anchor="middle" fill="currentColor">to PLC</text>
<rect x="30" y="200" width="110" height="40" rx="4" fill="none" stroke="#888" stroke-width="2" stroke-dasharray="6,4" />
<text x="85" y="225" text-anchor="middle" fill="currentColor">Target</text>
<line x1="85" y1="198" x2="85" y2="134" stroke="#888" stroke-width="2" stroke-dasharray="4,4" marker-end="url(#arr)" />
<text x="95" y="170" fill="currentColor">field interaction</text>
<text x="170" y="225" fill="currentColor">Inductive: eddy-current damping lowers amplitude</text>
<text x="170" y="245" fill="currentColor">Capacitive: capacitance increase raises amplitude</text>
</svg>

---

### Construction and Housing Styles

| Feature | Options | Notes |
| --- | --- | --- |
| Housing shape | Cylindrical threaded (M8, M12, M18, M30), rectangular block, flat pancake, slot/fork, ring | Cylindrical metric thread is the most common |
| Housing material | Nickel-plated brass, stainless steel, PBT or other plastic | Stainless steel for washdown; plastic for capacitive level sensing and chemical exposure |
| Connection | Pre-wired cable (2 m typical), M8 or M12 connector, pigtail with connector | M12 connectors simplify replacement |
| Protection rating | IP65, IP67, IP68, IP69K | IP69K is used in high-pressure washdown environments |
| Indicator | LED (output state, sometimes stability) | Useful for commissioning |

#### Shielded (Flush) and Unshielded (Non-Flush) Types

- **Shielded (flush)** sensors have a metal band around the coil that confines the field forward. They can be mounted flush in metal, with a shorter sensing range and a narrower beam.
- **Unshielded (non-flush)** sensors have a wider field and a longer sensing range, but they require a **free zone** around the sensing head that contains no metal, so they cannot be embedded in metal.

Typical nominal sensing distances $S_n$ for cylindrical inductive sensors (varies by manufacturer):

| Thread | Shielded $S_n$ | Unshielded $S_n$ |
| --- | --- | --- |
| M8 | 1.5 – 2 mm | 2 – 4 mm |
| M12 | 2 – 4 mm | 4 – 8 mm |
| M18 | 5 – 8 mm | 8 – 12 mm |
| M30 | 10 – 15 mm | 15 – 22 mm |

---

### Sensing Range Terminology (IEC 60947-5-2)

| Symbol | Name | Meaning |
| --- | --- | --- |
| $S_n$ | Nominal sensing distance | Rated distance, ignoring tolerances and drift, measured with the **standard target** |
| $S_r$ | Real sensing distance | Measured at rated voltage and 23 °C ± 5 °C. Typically $0.9 S_n \le S_r \le 1.1 S_n$ |
| $S_u$ | Usable sensing distance | Measured across the permitted voltage and temperature range. Typically $0.9 S_r \le S_u \le 1.1 S_r$ |
| $S_a$ | Assured operating distance | Range in which switching is guaranteed under all conditions. $0 \le S_a \le 0.81 S_n$ |

The **standard target** for inductive sensors is a square of mild steel (Fe 360), 1 mm thick, with a side length equal to the diameter of the sensor's active face or $3 S_n$, whichever is greater.

For reliable design, size the gap against $S_a$, not $S_n$:

$$S_a = 0.81 \cdot k \cdot S_n$$

where $k$ is the material correction (reduction) factor.

#### Hysteresis, Repeatability, and Drift

- **Hysteresis (differential travel)**: the difference between the switch-on distance (approaching) and switch-off distance (receding). It prevents output chatter at the threshold. It is typically a few percent up to about 20% of $S_r$.
- **Repeatability**: variation in the switching point under constant conditions, typically 5% or less of $S_r$ for industrial sensors.
- **Temperature drift**: the switching point shifts with temperature. The standard limits it, and datasheets typically quote about ±10% over the rated temperature range.

---

### Inductive Sensor Details

#### Material Correction Factors (Approximate)

Multiply the rated $S_n$ by the factor to estimate the real range. These are **typical** values that vary between manufacturers and with target thickness.

| Target material | Typical factor $k$ |
| --- | --- |
| Mild steel (Fe 360) | 1.0 |
| Stainless steel (304) | 0.7 – 0.9 |
| Brass | 0.35 – 0.5 |
| Aluminum | 0.35 – 0.5 |
| Copper | 0.25 – 0.4 |

Target geometry also matters:

- Targets smaller than the sensor face reduce the range.
- Targets thinner than the skin depth reduce the range. Foils and thin plating behave differently from solid metal.
- Plated, painted, or rusted surfaces can alter the response slightly.

#### Sensor Variants

| Variant | Description | Typical use |
| --- | --- | --- |
| Standard ferrous | Highest range on steel, reduced on non-ferrous | General machine detection |
| Factor 1 | Same range for all metals | Mixed-metal lines, no recalibration needed |
| Ferrous-only | Ignores non-ferrous metals | Detect steel parts through aluminum chips or swarf |
| Weld-field immune | Resistant to strong AC and DC magnetic fields | Welding cells |
| Analog inductive | 0–10 V or 4–20 mA proportional to distance | Position, thickness, runout, eccentricity |
| Pressure-resistant | Sealed face for hydraulic pressure | Hydraulic cylinder end-position sensing |
| Ring and slot | Detect objects passing through an aperture | Small parts counting, screws, rivets |
| High-temperature | Extended temperature range | Furnace and foundry areas |

---

### Capacitive Sensor Details

#### Detection Characteristics

- Detects **any** material with sufficient permittivity difference from air, including metals, plastics, glass, wood, paper, water, oil, powders, and granules.
- **Sensitivity is adjustable** through a built-in potentiometer or teach-in button, which sets the switching threshold.
- Useful for **level detection through non-metallic container walls**, such as glass or plastic tanks, because the sensor responds to the contents behind the wall.
- Sensing range is typically a few mm up to about 30 mm, varying strongly with the target.

#### Level Detection Through a Container Wall

Mount the sensor against the outside of a non-metallic wall. The sensor sees the wall plus the medium behind it. Once the medium (high $\varepsilon_r$) reaches the sensor height, capacitance rises past the threshold.

Practical considerations:

- Adjust sensitivity until the sensor ignores the empty container, then confirm it switches reliably with the medium present.
- Metal tank walls block the field, so use a sensor with a probe or a different technology.
- Product build-up, condensation, or foam on the wall can cause false detection. Unshielded capacitive sensors are more affected by deposits, and shielded types with a compensation electrode are more tolerant.
- Humidity and temperature changes may shift the threshold, so re-tune if the environment changes.

#### Shielded and Unshielded Capacitive Types

| Type | Behavior | Typical use |
| --- | --- | --- |
| Shielded (flush) | Narrow field, can be embedded in metal holders | Detecting a specific object or the material at the face |
| Unshielded (non-flush) | Wider field and longer range, but needs free space | Level detection through walls, detection with a larger air gap |

---

### Inductive Versus Capacitive Comparison

| Criterion | Inductive | Capacitive |
| --- | --- | --- |
| Detected materials | Metals only | Metals, plastics, glass, wood, liquids, granules |
| Typical sensing range | 0.8 – 40 mm (varies by size) | 2 – 30 mm (adjustable) |
| Adjustment | Usually none (fixed range) | Sensitivity potentiometer or teach-in |
| Switching frequency | Higher (hundreds of Hz to several kHz) | Lower (tens to hundreds of Hz) |
| Influence of dust, moisture, deposits | Low | Higher, especially on unshielded types |
| Detection through walls | Through non-metal walls only | Through non-metal walls (the main use case) |
| Cost | Generally lower | Generally higher |
| Typical applications | End-position, part presence, gear tooth speed, counting metal parts | Level detection, bottle/fill presence, material presence, packaging |

The switching-frequency figures above are typical ranges, so check the datasheet for exact values.

---

### Electrical Interface to a PLC

#### Supply and Output Types

| Type | Wires | Description |
| --- | --- | --- |
| DC 3-wire | +V, 0 V, output | Most common. Typical supply 10–30 V DC, with 24 V DC standard |
| DC 4-wire | +V, 0 V, NO output, NC output | Complementary outputs, useful for diagnostics |
| DC 2-wire | Series with the load | Draws residual (leakage) current when off, and has a voltage drop when on |
| AC 2-wire | Series with the load | Used for AC loads, with higher leakage current |
| NAMUR (EN 60947-5-6) | 2-wire, current-signal | Used in hazardous areas with an isolating amplifier: current of 1.2 mA or less when the target is present (damped), 2.1 mA or more when absent |
| IO-Link | 3 or 4 wire, with data channel | Switching signal plus parameterization and diagnostics through a master |

#### Output Logic

- **Normally open (NO)**: the output is active when the target is present.
- **Normally closed (NC)**: the output is active when the target is absent.
- Choose NC logic where wire-break detection is desirable, because a broken cable produces the same signal as a "target absent" state and is therefore detectable.

#### PNP and NPN Compatibility

- A **PNP (sourcing)** sensor switches the positive supply to the output wire when active. It pairs with a **sinking** PLC input (current flows into the input terminal).
- An **NPN (sinking)** sensor switches 0 V to the output wire when active. It pairs with a **sourcing** PLC input (current flows out of the input terminal).
- Regional and manufacturer preferences vary, so verify the input module's wiring diagram.

Common cable color code for DC sensors (IEC 60947-5-2 conventions):

| Wire color | Function |
| --- | --- |
| Brown | +V (24 V DC) |
| Blue | 0 V |
| Black | Output (NO) |
| White | Second output (NC) in 4-wire types |

**Example: PNP wiring to a sinking input**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 290" width="560" height="290" font-family="sans-serif" font-size="13">
<text x="280" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">PNP Sensor to Sinking PLC Input (svg_diagram)</text>
<line x1="40" y1="60" x2="520" y2="60" stroke="#888" stroke-width="3" />
<text x="40" y="52" fill="currentColor">+24 V DC</text>
<line x1="40" y1="250" x2="520" y2="250" stroke="#888" stroke-width="3" />
<text x="40" y="270" fill="currentColor">0 V</text>
<rect x="80" y="100" width="150" height="110" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="155" y="150" text-anchor="middle" fill="currentColor">PNP Sensor</text>
<text x="155" y="170" text-anchor="middle" fill="currentColor">(NO)</text>
<line x1="110" y1="60" x2="110" y2="100" stroke="#888" stroke-width="2" />
<text x="118" y="85" fill="currentColor">Brown (+)</text>
<line x1="110" y1="210" x2="110" y2="250" stroke="#888" stroke-width="2" />
<text x="118" y="236" fill="currentColor">Blue (0 V)</text>
<line x1="230" y1="150" x2="350" y2="150" stroke="#888" stroke-width="2" />
<text x="240" y="140" fill="currentColor">Black (OUT)</text>
<rect x="350" y="110" width="150" height="80" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="425" y="145" text-anchor="middle" fill="currentColor">PLC digital input</text>
<text x="425" y="165" text-anchor="middle" fill="currentColor">(sinking)</text>
<line x1="425" y1="190" x2="425" y2="250" stroke="#888" stroke-width="2" />
<text x="433" y="225" fill="currentColor">Input common</text>
</svg>

#### Two-Wire Sensor Leakage and Bleeder Resistors

A 2-wire DC sensor is wired in series with the input, so it passes a small **off-state leakage current** $I_{leak}$ (typically on the order of 0.5 to 2 mA) even when not switched. Some PLC inputs interpret this as a logic "1".

A **bleeder resistor** $R_b$ connected in parallel with the input diverts the leakage current. A simplified sizing estimate, ignoring the input's own impedance, is:

$$R_b < \frac{V_{off,max}}{I_{leak}}$$

where $V_{off,max}$ is the maximum voltage at which the input still reads OFF.

**Example**

- $I_{leak} = 1.7\ \text{mA}$, $V_{off,max} = 5\ \text{V}$.
- $R_b < 5 / 0.0017 \approx 2.94\ \text{k}\Omega$, so choose a standard value of $2.2\ \text{k}\Omega$.
- Power at 24 V: $P = V^2/R_b = 24^2 / 2200 \approx 0.26\ \text{W}$, so use a resistor rated 0.5 W or more.
- Check that the bleeder does not drop the sensor's operating voltage or cause the on-state input current to exceed the module's rating.

This is a simplified calculation, so confirm against the PLC input module datasheet and the sensor's minimum load current.

---

### Selection and Sizing

#### Selection Flow

```mermaid
flowchart TD
    A["Define target and application"] --> B{"Target is metal?"}
    B -- "Yes" --> C{"Mixed metals or non-ferrous?"}
    B -- "No" --> G{"Detect solid, liquid, or granular material?"}
    C -- "Steel only" --> D["Standard inductive sensor"]
    C -- "Mixed or non-ferrous" --> E["Factor 1 inductive sensor"]
    G --> H["Capacitive sensor"]
    D --> I{"Can sensor be flush-mounted in metal?"}
    E --> I
    H --> J{"Detect through container wall?"}
    I -- "Yes" --> K["Shielded type"]
    I -- "No" --> L["Unshielded type, longer range"]
    J -- "Yes" --> M["Unshielded capacitive, non-metal wall, tune sensitivity"]
    J -- "No" --> N["Shielded capacitive for direct detection"]
    K --> O["Choose output: PNP or NPN, NO or NC, connector"]
    L --> O
    M --> O
    N --> O
    O --> P["Verify range, frequency, and environment"]
```

#### Example: Sizing Against the Assured Operating Distance

**Requirement:** detect an aluminum bracket at a gap of 4 mm.

1. Correction factor for aluminum: $k \approx 0.4$ (datasheet-dependent).
2. Required nominal range:

$$S_n \ge \frac{\text{gap}}{0.81 \cdot k} = \frac{4}{0.81 \times 0.4} \approx 12.3\ \text{mm}$$

3. Select an M30 unshielded sensor with $S_n = 15\ \text{mm}$.
4. Verify: $0.81 \times 0.4 \times 15 \approx 4.86\ \text{mm} \ge 4\ \text{mm}$.

**Output:** an M30 unshielded inductive sensor with $S_n = 15\ \text{mm}$ meets the requirement. A factor 1 sensor of the same size would offer more margin on aluminum.

#### Example: Checking Switching Frequency

Parts of length $L$ are separated by a gap $g$ and travel at speed $v$. The required switching frequency is:

$$f_{req} = \frac{v}{L + g}$$

**Example:** $v = 0.5\ \text{m/s} = 500\ \text{mm/s}$, $L = 20\ \text{mm}$, $g = 30\ \text{mm}$:

$$f_{req} = \frac{500}{20 + 30} = 10\ \text{Hz}$$

A sensor rated at several hundred Hz meets this comfortably. Next, check that the PLC can **see** the pulse. The pulse width is:

$$t_{pulse} = \frac{L}{v} = \frac{20}{500} = 40\ \text{ms}$$

A common rule of thumb is for the PLC scan time and input filter to be well below the pulse width (at most about half). If they are not, use a high-speed counter input, an interrupt input, or a faster input filter setting.

---

### Installation Guidelines

| Topic | Guidance |
| --- | --- |
| Free zone | Keep non-flush sensors clear of metal around the head, per datasheet. The free zone is typically a multiple of $S_n$ |
| Sensor spacing | Maintain datasheet spacing between adjacent sensors to prevent mutual interference, typically a few sensor diameters side by side |
| Face alignment | Approach the target axially where possible, since lateral approach changes the effective switching distance and hysteresis |
| Mounting | Use the supplied nuts and torque limits, and avoid overtightening threaded plastic housings |
| Cable routing | Separate sensor cables from motor and VFD power cables. Use shielded cable for long runs in noisy environments |
| Cable length | DC sensors typically support up to 100 m of cable, though voltage drop and noise limit the usable length |
| Mechanical protection | Use protective brackets in areas with impact risk, and verify the housing's chemical compatibility |
| Metal swarf and coolant | Prefer ferrous-only or washdown-rated sensors where chips or coolant are present |
| Capacitive grounding | Some capacitive types respond better with a defined ground reference. Follow the datasheet |

---

### PLC Programming Examples

#### Example 1: Part Counting with Debounce (Structured Text)

An inductive sensor detects metal parts on a conveyor. The program filters contact noise, detects the rising edge, and counts parts.

```iecst
PROGRAM PartCounter
VAR
    xSensorRaw      AT %IX0.0 : BOOL;   // PNP inductive sensor, NO, 24 V DC
    xResetPB        AT %IX0.1 : BOOL;   // Count reset pushbutton
    xBatchDone      AT %QX0.0 : BOOL;   // Batch complete indicator

    tonFilter       : TON;              // Input filter / debounce timer
    rtPart          : R_TRIG;           // Rising-edge detector
    ctParts         : CTU;              // Up counter
    xSensorFiltered : BOOL;
    xPartDetected   : BOOL;
    iPartCount      : INT;
END_VAR

// Filter spurious pulses shorter than 5 ms
tonFilter(IN := xSensorRaw, PT := T#5ms);
xSensorFiltered := tonFilter.Q;

// One pulse per part
rtPart(CLK := xSensorFiltered);
xPartDetected := rtPart.Q;

// Count 100 parts per batch
ctParts(CU := xPartDetected, R := xResetPB, PV := 100);
iPartCount := ctParts.CV;
xBatchDone := ctParts.Q;
END_PROGRAM
```

**Output:** the counter increments once per detected part. `xBatchDone` goes TRUE at 100 counts and remains TRUE until `xResetPB` is pressed.

#### Example 2: Capacitive Level Detection with Foam/Ripple Filtering

A capacitive sensor on a plastic tank signals "level high." Liquid surface ripple can briefly toggle the sensor, so timers confirm stable states before the pump logic acts.

```iecst
PROGRAM TankLevelControl
VAR
    xLevelHighRaw   AT %IX0.2 : BOOL;   // PNP capacitive sensor, NO
    xFillValve      AT %QX0.1 : BOOL;

    tonCovered      : TON;              // Must stay covered before "full"
    tofUncovered    : TOF;              // Holds "full" through brief gaps
    xTankFull       : BOOL;
END_VAR

// Confirm the liquid has stayed at the sensor for 2 s
tonCovered(IN := xLevelHighRaw, PT := T#2s);

// Hold the "full" state for 3 s after the sensor drops out (ripple)
tofUncovered(IN := tonCovered.Q, PT := T#3s);
xTankFull := tofUncovered.Q;

// Open the fill valve when the tank is not full
xFillValve := NOT xTankFull;
END_PROGRAM
```

Choose the timer values for the process, because a long confirmation time delays response and a short one allows false triggering.

#### Example 3: Complementary Output Diagnostics

A 4-wire sensor provides an NO output and an NC output. In healthy operation, the two outputs are always opposite. Equal values for a sustained period indicate a wire break, a short circuit, or a failed sensor.

```iecst
PROGRAM SensorDiagnostics
VAR
    xSensorNO     AT %IX0.3 : BOOL;     // Active when target present
    xSensorNC     AT %IX0.4 : BOOL;     // Active when target absent
    tonMismatch   : TON;
    xSensorFault  : BOOL;
    xTargetPresent: BOOL;
END_VAR

// Outputs should differ. Equal states for 50 ms indicate a fault
tonMismatch(IN := (xSensorNO = xSensorNC), PT := T#50ms);
xSensorFault := tonMismatch.Q;

// Use the signal only when the sensor is healthy
xTargetPresent := xSensorNO AND NOT xSensorFault;
END_PROGRAM
```

Allow for a short transition period at switching, which is why the 50 ms confirmation timer is used. Choose a value that is longer than the sensor's switching skew.

---

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| No detection, LED off | Target out of range, wrong material, wrong supply voltage | Check gap, correction factor, and voltage at the sensor |
| Output always on | Metal or deposit near the face, capacitive threshold set too high, wiring short | Clean the face, check free zone, reduce sensitivity, inspect wiring |
| Output always on (2-wire sensor) | Leakage current exceeds the PLC input OFF threshold | Add a bleeder resistor or select a different input module |
| Intermittent switching | Target near the switching point, vibration, noise | Move the sensor closer, secure the mounting, improve cable routing and shielding |
| Detection range shorter than expected | Non-ferrous target, small target, shielded type, thin target | Apply the correction factor, select a factor 1 or longer-range sensor |
| Capacitive sensor false triggers | Humidity, product build-up, nearby hands or objects | Reduce sensitivity, use a shielded type, clean the face |
| PLC misses short pulses | Scan time or input filter too slow | Reduce input filter time, use a high-speed or interrupt input |
| Wrong logic state at the PLC | PNP/NPN mismatch with the input type | Match sensor polarity to the input module (sinking/sourcing) |
| Two sensors interfere | Spacing too small | Increase spacing or use different frequency variants |

---

### Safety Considerations

- Standard proximity sensors are **not** safety-rated devices. Do not use them as the sole means of detection for personnel protection or as an emergency stop.
- For safety functions, such as guard-door position monitoring, use sensors certified to the appropriate standard (for example, devices designed for IEC 60947-5-3 or rated for a specified Performance Level or SIL), wired to a safety relay or safety PLC with dual-channel evaluation.
- In explosive atmospheres, use NAMUR sensors with certified isolating barriers or sensors with the proper hazardous-area certification, and follow the applicable codes.
- Lock out and tag out equipment before replacing or adjusting sensors on machinery.

**Conclusion**

Inductive proximity sensors provide fast, rugged, and low-cost detection of metal targets, with ranges that depend on the target material and housing style. Capacitive proximity sensors extend detection to non-metals and to liquids and bulk solids, at the price of adjustment effort and greater sensitivity to environmental conditions. Reliable PLC integration depends on correct sizing against the assured operating distance, matching sensor and input polarity, accounting for leakage current on 2-wire devices, and filtering and diagnosing the signal in the PLC program.

---

### Related Topics

**Related Topics**

- Photoelectric sensors (through-beam, retro-reflective, diffuse)
- Ultrasonic and radar distance sensors
- Magnetic and reed switches, Hall-effect sensors
- Limit switches and mechanical position switches
- Sinking and sourcing discrete input modules
- IO-Link sensor integration and parameterization
- High-speed counter inputs and interrupt-driven input handling
- Analog inductive position sensors and analog input scaling
- Safety-rated sensors and safety relays
- Sensor wiring practices, shielding, and EMC