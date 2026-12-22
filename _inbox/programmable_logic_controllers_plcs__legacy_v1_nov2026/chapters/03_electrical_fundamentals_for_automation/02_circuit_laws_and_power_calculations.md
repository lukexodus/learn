## Circuit Laws and Power Calculations


### Overview

Every PLC system is an electrical system. Input modules sense voltage and current, output modules switch loads, power supplies convert and distribute energy, and field wiring has resistance that affects signal quality. The circuit laws (Ohm's Law, Kirchhoff's Current Law, and Kirchhoff's Voltage Law) and the power relationships built on them are the quantitative tools for sizing power supplies, choosing fuses and wire, diagnosing faulty circuits, and verifying that a design operates within the limits of the hardware.

**Key Points**

- Ohm's Law relates voltage, current, and resistance: $V = I R$.
- Kirchhoff's Current Law (KCL) says currents entering a node sum to zero. Kirchhoff's Voltage Law (KVL) says voltages around a closed loop sum to zero.
- Electrical power is $P = V I$, which can also be written $P = I^2 R$ or $P = \dfrac{V^2}{R}$.
- AC circuits add reactive and apparent power, and the power factor links them.
- PLC panel design uses these laws for power budgets, voltage-drop checks, current-loop compliance, sensor leakage analysis, and heat estimates.

### Fundamental Quantities and Units

| Quantity | Symbol | Unit | Abbrev. | PLC context |
| --- | --- | --- | --- | --- |
| Voltage | $V$ or $U$ | volt | V | 24 VDC control power, 120/230/400 VAC mains |
| Current | $I$ | ampere | A | 4–20 mA loops, 0.5 A output channel ratings |
| Resistance | $R$ | ohm | Ω | Cable resistance, load resistance, shunt resistors |
| Power | $P$ | watt | W | Heat dissipation, supply sizing |
| Energy | $E$ | joule / kilowatt-hour | J / kWh | Consumption and cost tracking |
| Frequency | $f$ | hertz | Hz | 50/60 Hz mains, VFD output |
| Reactance | $X$ | ohm | Ω | Motor and transformer behavior |
| Impedance | $Z$ | ohm | Ω | AC load opposition |

Common metric prefixes are milli (m, $10^{-3}$), micro (µ, $10^{-6}$), kilo (k, $10^3$), and mega (M, $10^6$). For example, $4\ \text{mA} = 0.004\ \text{A}$ and $2.2\ \text{k}\Omega = 2200\ \Omega$. Unit conversion errors are a common source of wrong results, so convert to base units before calculating.

### Ohm's Law

For a resistive element at constant temperature, the current is proportional to the applied voltage:

$$V = I R \qquad I = \frac{V}{R} \qquad R = \frac{V}{I}$$

A **Key Points** list for practical use:

- Voltage is measured across a component, and current is measured through it.
- The law applies directly to resistive elements. Lamps, motors, and coils need extra care because their effective resistance changes with temperature, speed, or frequency.
- A PLC digital input behaves approximately as a fixed resistance (or constant-current sink) between its terminal and common. Check the datasheet.

**Example**

A 24 VDC digital input has an equivalent input resistance of 4.8 kΩ. How much current flows when 24 V is applied?

$$I = \frac{24\ \text{V}}{4800\ \Omega} = 0.005\ \text{A} = 5\ \text{mA}$$

**Output**



```
I = 5 mA
```

#### Resistance of a Conductor

The resistance of a wire depends on its material, length, and cross-sectional area:

$$R = \rho \frac{L}{A}$$

where $\rho$ is the resistivity (for copper, approximately $1.72 \times 10^{-8}\ \Omega\cdot\text{m}$ at 20 °C), $L$ is the conductor length in meters, and $A$ is the cross-sectional area in square meters.

Resistance also rises with temperature:

$$R_T = R_{20}\left[1 + \alpha (T - 20)\right]$$

For copper, $\alpha \approx 0.00393\ /^\circ\text{C}$.

**Example**

A 100 m run of 1.5 mm² copper cable feeds a 24 VDC load. What is the round-trip conductor resistance at 20 °C and at 60 °C?

One conductor:

$$R = \frac{1.72 \times 10^{-8} \times 100}{1.5 \times 10^{-6}} = 1.147\ \Omega$$

Round trip (supply and return conductors): $2 \times 1.147 = 2.293\ \Omega$.

At 60 °C:

$$R_{60} = 2.293\left[1 + 0.00393 \times 40\right] = 2.293 \times 1.1572 = 2.653\ \Omega$$

**Output**



```
R_round_trip (20 °C) ≈ 2.29 Ω
R_round_trip (60 °C) ≈ 2.65 Ω
```

### Series and Parallel Circuits

#### Series Circuits

Components connected end to end carry the same current. Resistances add:

$$R_{total} = R_1 + R_2 + \dots + R_n$$

The supply voltage divides across the components in proportion to their resistance.

#### Parallel Circuits

Components connected across the same two nodes have the same voltage. Conductances add:

$$\frac{1}{R_{total}} = \frac{1}{R_1} + \frac{1}{R_2} + \dots + \frac{1}{R_n}$$

For two resistors the shortcut is:

$$R_{total} = \frac{R_1 R_2}{R_1 + R_2}$$

**Example (series)**

A 24 V source drives $R_1 = 1\ \text{k}\Omega$, $R_2 = 2\ \text{k}\Omega$, and $R_3 = 3\ \text{k}\Omega$ in series.

$$R_{total} = 6\ \text{k}\Omega \quad I = \frac{24}{6000} = 4\ \text{mA}$$



$$V_1 = 4\ \text{V},\quad V_2 = 8\ \text{V},\quad V_3 = 12\ \text{V}$$

The sum is $4 + 8 + 12 = 24\ \text{V}$, which matches the source, as KVL requires.

**Example (parallel)**

The same three resistors are placed in parallel across 24 V.

$$\frac{1}{R_{total}} = \frac{1}{1000} + \frac{1}{2000} + \frac{1}{3000} = 1.8333\ \text{mS} \Rightarrow R_{total} = 545.5\ \Omega$$

Branch currents are 24 mA, 12 mA, and 8 mA. The total is 44 mA, which agrees with $24 / 545.5 = 44\ \text{mA}$.

### Kirchhoff's Laws

#### Kirchhoff's Current Law (KCL)

The algebraic sum of currents at any node is zero. Equivalently, the current entering a node equals the current leaving it:

$$\sum I_{in} = \sum I_{out}$$

KCL underlies the sizing of the main fuse and supply for a group of parallel loads, because the supply must deliver the sum of all branch currents.

#### Kirchhoff's Voltage Law (KVL)

The algebraic sum of voltages around any closed loop is zero:

$$\sum V = 0$$

KVL is used to calculate voltage drops along cables and across series components, and it explains why a load far from the supply sees less than the source voltage.

#### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img">
<title>24 VDC Parallel Load Circuit and KCL (svg_diagram)</title>
<rect width="640" height="320" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">24 VDC Parallel Load Circuit and KCL (svg_diagram)</text>
<line x1="60" y1="60" x2="560" y2="60" stroke="#222222" stroke-width="2" />
<line x1="60" y1="260" x2="560" y2="260" stroke="#222222" stroke-width="2" />
<line x1="60" y1="60" x2="60" y2="128" stroke="#222222" stroke-width="2" />
<line x1="60" y1="172" x2="60" y2="260" stroke="#222222" stroke-width="2" />
<circle cx="60" cy="150" r="22" fill="#ffffff" stroke="#222222" stroke-width="2" />
<text x="60" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">24 V</text>
<text x="60" y="161" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">DC</text>
<text x="32" y="118" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#c0392b">+</text>
<text x="32" y="190" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#2c3e50">-</text>
<rect x="110" y="51" width="44" height="18" fill="#fdf2d0" stroke="#222222" stroke-width="2" />
<text x="132" y="44" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Fuse</text>
<line x1="220" y1="60" x2="220" y2="110" stroke="#222222" stroke-width="2" />
<rect x="206" y="110" width="28" height="80" fill="#e8f1fb" stroke="#222222" stroke-width="2" />
<line x1="220" y1="190" x2="220" y2="260" stroke="#222222" stroke-width="2" />
<text x="246" y="146" font-family="sans-serif" font-size="12" fill="#111111">Relay coil</text>
<text x="246" y="162" font-family="sans-serif" font-size="12" fill="#111111">I1 = 25 mA</text>
<line x1="360" y1="60" x2="360" y2="110" stroke="#222222" stroke-width="2" />
<rect x="346" y="110" width="28" height="80" fill="#e8f1fb" stroke="#222222" stroke-width="2" />
<line x1="360" y1="190" x2="360" y2="260" stroke="#222222" stroke-width="2" />
<text x="386" y="146" font-family="sans-serif" font-size="12" fill="#111111">Indicator lamp</text>
<text x="386" y="162" font-family="sans-serif" font-size="12" fill="#111111">I2 = 100 mA</text>
<line x1="500" y1="60" x2="500" y2="110" stroke="#222222" stroke-width="2" />
<rect x="486" y="110" width="28" height="80" fill="#e8f1fb" stroke="#222222" stroke-width="2" />
<line x1="500" y1="190" x2="500" y2="260" stroke="#222222" stroke-width="2" />
<text x="522" y="146" font-family="sans-serif" font-size="12" fill="#111111">Solenoid</text>
<text x="522" y="162" font-family="sans-serif" font-size="12" fill="#111111">I3 = 200 mA</text>
<circle cx="220" cy="60" r="4" fill="#222222" />
<circle cx="360" cy="60" r="4" fill="#222222" />
<circle cx="500" cy="60" r="4" fill="#222222" />
<circle cx="220" cy="260" r="4" fill="#222222" />
<circle cx="360" cy="260" r="4" fill="#222222" />
<circle cx="500" cy="260" r="4" fill="#222222" />
<text x="180" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c0392b">I_total = 325 mA</text>
<text x="320" y="296" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">KCL: I_total = I1 + I2 + I3 = 25 + 100 + 200 = 325 mA</text>
</svg>

**Example (KCL and power on the parallel circuit above)**

The branch loads are a 960 Ω relay coil, a 2.4 W indicator lamp, and a 4.8 W solenoid, all on 24 V.

| Load | Calculation | Current | Power |
| --- | --- | --- | --- |
| Relay coil | $24 / 960$ | 25 mA | 0.6 W |
| Indicator lamp | $2.4 / 24$ | 100 mA | 2.4 W |
| Solenoid | $4.8 / 24$ | 200 mA | 4.8 W |
| **Total** | KCL sum | **325 mA** | **7.8 W** |

Cross-check: $24\ \text{V} \times 0.325\ \text{A} = 7.8\ \text{W}$.

**Example (KVL with cable drop)**

A 24 V supply feeds a 0.5 A load through the 100 m, 1.5 mm² cable from the earlier example (round-trip resistance 2.293 Ω).

$$V_{drop} = I R_{cable} = 0.5 \times 2.293 = 1.147\ \text{V}$$



$$V_{load} = 24 - 1.147 = 22.85\ \text{V}$$



$$\text{Drop percentage} = \frac{1.147}{24} \times 100 = 4.78\%$$

Many designers target a maximum drop of about 3–5% on control circuits, but the limit to apply is set by project specifications, applicable electrical codes, and device datasheets. At 22.85 V the load may fall below the minimum operating voltage of some 24 VDC devices, so verify against the datasheet.

### Voltage and Current Dividers

#### Voltage Divider

Two resistors in series divide the input voltage:

$$V_{out} = V_{in} \cdot \frac{R_2}{R_1 + R_2}$$

**Example**

To derive a 5 V reference from 24 V, use $R_1 = 3.8\ \text{k}\Omega$ and $R_2 = 1\ \text{k}\Omega$:

$$V_{out} = 24 \times \frac{1000}{4800} = 5\ \text{V}$$

**Key Points**

- The divider output assumes no load. A load connected across $R_2$ lowers the output because the parallel combination is smaller than $R_2$.
- Dividers waste power continuously ($P = V_{in}^2 / (R_1 + R_2)$) and are unsuitable for supplying power to loads.
- They are mainly used to scale signals, for example reducing a voltage so it falls within an input range.

#### Current Divider

For two parallel resistors with total current $I_T$:

$$I_1 = I_T \cdot \frac{R_2}{R_1 + R_2} \qquad I_2 = I_T \cdot \frac{R_1}{R_1 + R_2}$$

The smaller resistance carries the larger share of the current.

### Power Calculations (DC)

Power is the rate of energy transfer:

$$P = V I = I^2 R = \frac{V^2}{R}$$

Choose the form that matches the known quantities. Use $I^2 R$ for losses in cables and series resistors, where current is known. Use $V^2 / R$ for loads connected to a fixed voltage.

#### Resistor Power Rating

A resistor must dissipate its power as heat. A common practice is to select a rating of at least twice the calculated dissipation, though derating rules vary by manufacturer and ambient temperature.

**Example**

A series dropping resistor limits current for a 2 V indicator LED from a 24 V supply at 10 mA:

$$R = \frac{24 - 2}{0.010} = 2200\ \Omega$$



$$P = I^2 R = (0.010)^2 \times 2200 = 0.22\ \text{W}$$

A 0.5 W resistor (twice the dissipation, rounded up to a standard rating) is appropriate.

**Output**



```
R = 2.2 kΩ, P = 0.22 W → choose 2.2 kΩ, 0.5 W
```

#### Efficiency and Losses

$$\eta = \frac{P_{out}}{P_{in}} \qquad P_{loss} = P_{in} - P_{out}$$

**Example**

A 24 VDC supply delivers 10 A (240 W) at 90% efficiency:

$$P_{in} = \frac{240}{0.90} = 266.7\ \text{W} \qquad P_{loss} = 26.7\ \text{W}$$

The 26.7 W is released as heat inside the enclosure, and it must be included in the enclosure thermal calculation.

#### Energy

$$E = P \cdot t$$

Energy in kilowatt-hours is power in kilowatts multiplied by time in hours. For example, a 5.889 kW load running 8 hours consumes $5.889 \times 8 = 47.1\ \text{kWh}$.

### AC Circuit Fundamentals

#### RMS Values

For a sinusoidal waveform, the root-mean-square (RMS) value is the equivalent DC heating value:

$$V_{rms} = \frac{V_{peak}}{\sqrt{2}} \approx 0.707\, V_{peak}$$

Mains voltages (120 V, 230 V, 400 V) are quoted as RMS. A 230 V RMS supply has a peak of about 325 V, which matters when selecting insulation and surge protection.

#### Reactance and Impedance

Inductors (motor windings, contactor coils, transformers) and capacitors oppose AC current through reactance:

$$X_L = 2 \pi f L \qquad X_C = \frac{1}{2 \pi f C}$$

Resistance and net reactance combine as impedance:

$$Z = \sqrt{R^2 + X^2} \qquad I = \frac{V}{Z}$$

**Example**

An AC coil has $R = 10\ \Omega$ and $L = 0.1\ \text{H}$ at 50 Hz.

$$X_L = 2 \pi \times 50 \times 0.1 = 31.42\ \Omega$$



$$Z = \sqrt{10^2 + 31.42^2} = \sqrt{1086.96} = 32.97\ \Omega$$

At 230 V: $I = 230 / 32.97 = 6.98\ \text{A}$.

**Key Points**

- The same coil on DC would draw $V/R$, which is far higher, so AC coils must not be energized from DC unless rated for it.
- Inductive current lags voltage, and capacitive current leads voltage.

### AC Power: Real, Reactive, and Apparent

With a phase angle $\varphi$ between voltage and current:

| Quantity | Symbol | Formula (single-phase) | Unit |
| --- | --- | --- | --- |
| Real (active) power | $P$ | $V I \cos\varphi$ | W |
| Reactive power | $Q$ | $V I \sin\varphi$ | var |
| Apparent power | $S$ | $V I$ | VA |
| Power factor | $PF$ | $P / S = \cos\varphi$ | none |

$$S^2 = P^2 + Q^2$$

```mermaid
flowchart LR
    S["Apparent power S in VA"] --> P["Real power P in W"]
    S --> Q["Reactive power Q in var"]
    P --> PF["Power factor = P / S"]
    S --> PF
    PF --> LOSS["Low PF means higher current for the same real power"]
```

**Example (single-phase)**

A motor draws 5 A from a 230 V supply at a power factor of 0.8 (lagging):

$$S = 230 \times 5 = 1150\ \text{VA}$$



$$P = 1150 \times 0.8 = 920\ \text{W}$$



$$Q = 1150 \times 0.6 = 690\ \text{var}$$

Verification: $\sqrt{920^2 + 690^2} = \sqrt{1{,}322{,}500} = 1150\ \text{VA}$.

#### Three-Phase Power

For a balanced three-phase load with line-to-line voltage $V_{LL}$ and line current $I_L$:

$$S = \sqrt{3}\, V_{LL} I_L \qquad P = \sqrt{3}\, V_{LL} I_L \cos\varphi \qquad Q = \sqrt{3}\, V_{LL} I_L \sin\varphi$$

**Example**

A 400 V three-phase motor draws 10 A at a power factor of 0.85:

$$S = 1.732 \times 400 \times 10 = 6928\ \text{VA}$$



$$P = 6928 \times 0.85 = 5889\ \text{W}$$



$$Q = 6928 \times 0.5268 = 3650\ \text{var}$$

**Output**



```
S ≈ 6.93 kVA, P ≈ 5.89 kW, Q ≈ 3.65 kvar
```

#### Power Factor Correction

Capacitors supply reactive power locally, which reduces the current drawn from the supply. The required capacitor bank size to raise power factor from $\cos\varphi_1$ to $\cos\varphi_2$ is:

$$Q_C = P \left(\tan\varphi_1 - \tan\varphi_2\right)$$

**Example**

Raise the 5.889 kW motor load from 0.85 to 0.95:

$$\tan\varphi_1 = 0.6197 \qquad \tan\varphi_2 = 0.3287$$



$$Q_C = 5.889 \times (0.6197 - 0.3287) = 1.71\ \text{kvar}$$

[Inference] In practice, installations with VFDs or harmonic-rich loads may require detuned reactors with the capacitors, because plain capacitors can resonate with harmonics. Check the supplier's guidance.

### Inductive Loads and Switching

Inductors (relay coils, solenoids, contactors) store energy:

$$E = \frac{1}{2} L I^2 \qquad v_L = L \frac{di}{dt}$$

When a PLC output interrupts the current, $di/dt$ becomes very large and the coil produces a high-voltage transient that can damage output transistors or contacts.

**Key Points**

- For DC coils, a **flyback (freewheeling) diode** across the coil, with the cathode on the positive side, clamps the spike. Many PLC output modules include internal clamping, but this varies by manufacturer, so check the datasheet.
- For AC coils, use RC snubbers or varistors (MOVs) across the coil or contacts.
- A flyback diode slows coil release, which matters for fast-acting solenoids. A Zener-in-series arrangement is a common compromise.

### Applying Circuit Laws to PLC Systems

#### 24 VDC Power Budget

Add the worst-case current of every load on the supply, then add a margin.

| Load group | Quantity × current | Current |
| --- | --- | --- |
| Digital inputs (24 V, 4 mA each) | 32 × 4 mA | 128 mA |
| Relay coils | 16 × 25 mA | 400 mA |
| Solenoid valves | 4 × 200 mA | 800 mA |
| Analog transmitters | 2 × 20 mA | 40 mA |
| HMI panel | 1 × 500 mA | 500 mA |
| **Total** |  | **1868 mA** |

With a 25% margin: $1.868 \times 1.25 = 2.34\ \text{A}$. A 2.5 A supply would leave little headroom, so a 5 A supply is the more defensible selection. The PLC CPU and backplane consumption (often drawn from a separate rail or the same supply) must also be added from the vendor datasheet.

```mermaid
flowchart TD
    A["List every load on the 24 VDC rail"] --> B["Find worst-case current per load from datasheet"]
    B --> C["Sum currents using KCL"]
    C --> D["Add margin for growth and temperature derating"]
    D --> E["Select supply rating above the result"]
    E --> F["Compute supply loss and add to enclosure heat budget"]
    F --> G["Size fuses and cable for the branch current"]
```

#### 4–20 mA Current Loop

A 4–20 mA transmitter regulates current in a series loop, so cable resistance does not change the measured value as long as the transmitter has enough voltage to operate. The PLC analog input converts the current to a voltage across a precision resistor (commonly 250 Ω for some designs, but module designs vary):

$$V = I R_{shunt}$$



$$V_{4\,mA} = 0.004 \times 250 = 1\ \text{V} \qquad V_{20\,mA} = 0.020 \times 250 = 5\ \text{V}$$



$$I = 4 + \frac{\text{PV} - \text{PV}_{min}}{\text{PV}_{max} - \text{PV}_{min}} \times 16\ \text{mA}$$

**Loop compliance (KVL):** the supply must exceed the transmitter's minimum operating voltage plus the drops across every resistance in the loop at the maximum current:

$$V_{supply} \ge V_{tx,min} + I_{max}\left(R_{shunt} + R_{wire}\right)$$

**Example**

With a 24 V supply, a transmitter requiring at least 12 V, and a 20 mA maximum:

$$R_{max,total} = \frac{24 - 12}{0.020} = 600\ \Omega$$

With a 250 Ω shunt and 50 Ω of wire, the loop uses 300 Ω, which is within the 600 Ω limit.

Fault detection: a reading well below 4 mA (for example below 3.6 mA, depending on module and NAMUR NE43 configuration) generally indicates a broken wire, which is a benefit of a "live zero."

#### Sensor Leakage and Bleeder Resistors

Two-wire proximity sensors conduct a small leakage current when "off." Because the PLC input is a resistive path, this leakage can develop enough voltage to be read as ON.

**Example**

An input has about 6 kΩ input resistance and an off-state voltage threshold of 5 V. A sensor leaks 1.5 mA.

$$V_{in} = 0.0015 \times 6000 = 9\ \text{V} > 5\ \text{V} \quad \Rightarrow \text{false ON}$$

To hold the input at 3 V, the total parallel resistance must be:

$$R_{eq} = \frac{3}{0.0015} = 2\ \text{k}\Omega$$

The bleeder resistor $R_b$ in parallel with 6 kΩ:

$$\frac{1}{R_b} = \frac{1}{2000} - \frac{1}{6000} = \frac{1}{3000} \Rightarrow R_b = 3\ \text{k}\Omega$$

When the sensor is ON, the bleeder dissipates $24^2 / 3000 = 0.192\ \text{W}$, so use at least a 0.5 W resistor. The total on-state current also rises to $24 / 2000 = 12\ \text{mA}$, so check the sensor's current rating.

#### Output Channel and Cable Considerations

- Compare each load's steady-state and inrush current to the output channel rating. Lamps and motors draw several times their rated current at start-up, and inrush values should come from the load manufacturer.
- Sum the currents on each common (group) and compare to the module's per-common limit.
- Add the cable drop (from $V = I R$) to confirm that the load still receives its minimum operating voltage.

#### Fuse and Cable Basics

- The protective device must protect the cable, so its rating should not exceed the cable's allowable current.
- It must also be above the normal load current plus any inrush so it does not nuisance-trip.
- Ampacity depends on conductor size, insulation, ambient temperature, grouping, and the governing standard (for example IEC 60364 or NEC). Follow the applicable local code rather than rules of thumb.

#### Enclosure Heat Estimate

The heat released inside an enclosure is the sum of device losses:

$$P_{heat} = \sum P_{loss}$$

For the supply example above (26.7 W loss), adding PLC modules, drives, and relays yields the total heat to remove by natural convection, fans, or air conditioning. Detailed thermal design uses manufacturer enclosure data.

### Structured Text Example

The following IEC 61131-3 Structured Text calculates the loop current from an analog count and computes AC power quantities. Scaling constants (`RAW_MIN`, `RAW_MAX`) are examples and vary by module, so use the values from the module datasheet.

```iecst
VAR
    rawCount    : INT;
    loopCurrent : REAL;          // mA
    // Constants for a hypothetical 4-20 mA module
    RAW_MIN     : REAL := 0.0;
    RAW_MAX     : REAL := 27648.0;

    voltageRMS  : REAL;          // V
    currentRMS  : REAL;          // A
    realPower   : REAL;          // W (from meter)
    apparentVA  : REAL;
    reactiveVar : REAL;
    powerFactor : REAL;
END_VAR

// Linear scaling of raw count to loop current (4-20 mA)
loopCurrent := 4.0 + (INT_TO_REAL(rawCount) - RAW_MIN)
                     / (RAW_MAX - RAW_MIN) * 16.0;

// Wire-break detection with tolerance
IF loopCurrent < 3.6 THEN
    // set wire-break alarm here
END_IF;

// Single-phase power calculations
apparentVA := voltageRMS * currentRMS;

IF apparentVA > 0.0 THEN
    powerFactor := realPower / apparentVA;
    IF apparentVA * apparentVA >= realPower * realPower THEN
        reactiveVar := SQRT(apparentVA * apparentVA - realPower * realPower);
    ELSE
        reactiveVar := 0.0;   // guard against rounding errors
    END_IF;
ELSE
    powerFactor := 0.0;
    reactiveVar := 0.0;
END_IF;
```

### Troubleshooting with Circuit Laws

| Symptom | Likely cause | Check using |
| --- | --- | --- |
| Load works but is weak or dim | Excessive cable voltage drop | Measure voltage at the load under load, compare with the supply ($V = I R$) |
| Input reads ON with sensor off | Leakage current through input | Measure voltage across the input, apply the bleeder calculation |
| Output module fuse blows | Overcurrent or inductive spike | Sum branch currents (KCL), check for missing flyback diode |
| 24 V supply sags or shuts down | Overload or inrush | Measure supply current, compare to rating, check for current limiting |
| Analog value stuck at 0 or below range | Open loop or insufficient loop voltage | Measure loop current, apply the compliance equation |
| Overheated enclosure | Combined losses exceed cooling capacity | Sum device losses and compare with thermal capacity |

**Key Points**

- Measure before calculating: a voltmeter across the load and a clamp or series ammeter give the quantities that the laws relate.
- Observe lockout/tagout and applicable electrical safety rules before working on live circuits. Treat de-energized verification as mandatory.
- Real-world behavior (device tolerances, temperature effects, vendor-specific clamping or filtering) can differ from ideal calculations, so confirm against datasheets and measurements.

### Common Mistakes

1. Mixing units (mA with kΩ without conversion, or kW with W).
2. Using $V = I R$ on loads that are not purely resistive without considering inrush, reactance, or temperature.
3. Forgetting that the cable return path doubles the effective length.
4. Ignoring power factor and sizing from watts alone when the supply or wire must carry VA.
5. Omitting margin and heat dissipation of the power supply itself.
6. Using a nominal resistance (for example, a cold lamp) where hot-state or inrush values are needed.

**Conclusion**

Ohm's Law, KCL, and KVL give a reliable method for analyzing any PLC control circuit. Power relationships turn those results into practical decisions about supply size, wire gauge, protective devices, and cooling. AC power concepts (real, reactive, and apparent power, and power factor) extend the same approach to motor loads and mains distribution. A short calculation before commissioning, combined with datasheet checks and measurements, prevents most voltage-drop, overload, and false-signal problems.

**Related Topics**

- DC and AC power supplies for control systems (linear vs. switch-mode, redundancy, and sizing)
- Sinking and sourcing input/output wiring (NPN/PNP)
- Wire gauge selection, ampacity tables, and voltage-drop standards
- Circuit protection (fuses, circuit breakers, surge suppression)
- Thevenin and Norton equivalent circuits
- Capacitors and inductors in transient analysis (RC and RL time constants)
- Transformers and isolation in control panels
- Three-phase systems and motor starting characteristics
- Analog signal conditioning (RTD, thermocouple, strain gauge bridges)
- Grounding, shielding, and noise reduction in PLC installations
- Enclosure thermal design and heat dissipation