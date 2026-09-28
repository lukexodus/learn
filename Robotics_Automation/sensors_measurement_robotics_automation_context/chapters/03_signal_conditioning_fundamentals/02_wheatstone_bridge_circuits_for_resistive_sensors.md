## Wheatstone Bridge Circuits for Resistive Sensors

### Definition and Conceptual Basis

A Wheatstone bridge is a four-resistor circuit topology arranged in two parallel voltage-divider branches, used to convert small resistance changes in a resistive sensor into a measurable differential voltage. The bridge is the standard signal-conditioning front end for resistive sensing elements — strain gauges, RTDs, piezoresistive pressure sensors — whose resistance change in response to the measurand is typically a very small fraction of their nominal resistance, making direct voltage-divider measurement impractical due to poor sensitivity and susceptibility to supply-voltage drift.

### Basic Bridge Topology

**Key Points**

- The bridge consists of four resistive arms ($R_1$, $R_2$, $R_3$, $R_4$) arranged in a diamond configuration, excited by a voltage $V_{EX}$ (or current source) across one diagonal, with the output measured across the other diagonal.
- The bridge is "balanced" (zero output) when the ratio of resistances in the two divider legs is equal: $\frac{R_1}{R_2} = \frac{R_4}{R_3}$.
- A sensing element replaces one or more arms; as its resistance changes with the measurand, the bridge becomes unbalanced, producing a differential output voltage proportional (to first order) to the fractional resistance change.

**Output Voltage Equation (General Bridge)**

For a bridge excited by $V_{EX}$ with arms $R_1, R_2, R_3, R_4$ (numbered around the diamond), the output voltage is:

$$V_{out} = V_{EX} \left( \frac{R_1}{R_1 + R_2} - \frac{R_4}{R_3 + R_4} \right)$$

At balance, this expression equals zero.

### Bridge Configurations for Strain Gauges

**Key Points**

- Bridge configurations are classified by how many active (strain-sensitive) arms are used: quarter-bridge (1 active arm), half-bridge (2 active arms), and full-bridge (4 active arms).
- Increasing the number of active arms increases sensitivity and, in specific arrangements, provides automatic temperature compensation and rejection of unwanted strain components (e.g., bending vs. axial).
- The choice of configuration is a direct engineering tradeoff between sensitivity, temperature stability, and the mechanical/electrical complexity of gauge placement.

**Quarter-Bridge**

One arm is an active strain gauge; the remaining three are fixed reference resistors. For a gauge with gauge factor $GF$ and strain $\varepsilon$:

$$V_{out} \approx V_{EX} \cdot \frac{GF \cdot \varepsilon}{4}$$

This configuration has the lowest sensitivity of the three and no inherent temperature compensation — resistance changes due to thermal expansion of the gauge material are indistinguishable from strain-induced changes unless external compensation (e.g., a dummy gauge) is added.

**Half-Bridge**

Two active gauges occupy adjacent arms, typically mounted so that one experiences tensile strain and the other compressive strain from the same applied load (e.g., one on top and one on bottom of a bending beam):

$$V_{out} \approx V_{EX} \cdot \frac{GF \cdot \varepsilon}{2}$$

This doubles sensitivity relative to the quarter-bridge and provides first-order temperature compensation, since both gauges experience the same thermal expansion (a common-mode effect that cancels in the bridge output) while responding oppositely to the mechanical strain (a differential effect that is amplified).

**Full-Bridge**

All four arms are active strain gauges, arranged so that opposite arms experience like-signed strain and adjacent arms experience opposite-signed strain:

$$V_{out} \approx V_{EX} \cdot GF \cdot \varepsilon$$

This provides maximum sensitivity (4× the quarter-bridge) and, with proper gauge placement, complete cancellation of temperature effects and of strain components not of interest (e.g., a full-bridge load cell can be configured to reject bending moments and respond only to axial load).

**Comparison Table**

| Configuration | Active Arms | Relative Sensitivity | Temperature Compensation |
| --- | --- | --- | --- |
| Quarter-bridge | 1 | 1× (baseline) | None (requires external dummy gauge) |
| Half-bridge | 2 | 2× | Partial (inherent, if gauges thermally matched) |
| Full-bridge | 4 | 4× | Full (with correct arm placement) |

### Example: Load Cell Full-Bridge Calculation

A load cell uses a full-bridge configuration with four 350 Ω strain gauges, gauge factor $GF = 2.0$, excited at $V_{EX} = 10\text{ V}$. At full-scale load, the applied strain is $\varepsilon = 1000\ \mu\varepsilon$ (microstrain, i.e., $1 \times 10^{-3}$):

$$V_{out} = V_{EX} \cdot GF \cdot \varepsilon = 10\,\text{V} \times 2.0 \times 1 \times 10^{-3} = 0.02\,\text{V} = 20\,\text{mV}$$

This matches the commonly quoted "2 mV/V" sensitivity rating found on commercial load cell datasheets ($20\text{ mV} / 10\text{ V} = 2\text{ mV/V}$), confirming the formula against standard industry specification convention.

### Bridge Circuit Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 500">
<text x="350" y="30" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Full-Bridge Strain Gauge Configuration (svg_diagram)</text>
<line x1="350" y1="70" x2="200" y2="220" stroke="#333" stroke-width="2" />
<line x1="350" y1="70" x2="500" y2="220" stroke="#333" stroke-width="2" />
<line x1="200" y1="220" x2="350" y2="370" stroke="#333" stroke-width="2" />
<line x1="500" y1="220" x2="350" y2="370" stroke="#333" stroke-width="2" />
<rect x="250" y="95" width="70" height="30" fill="#eaf3ff" stroke="#3a7bd5" transform="rotate(-33 350 70)" />
<text x="260" y="115" font-size="12" fill="#1a4d8f" transform="rotate(-33 350 70)">R1 (+ε)</text>
<rect x="380" y="95" width="70" height="30" fill="#fff3e0" stroke="#d58a3a" transform="rotate(33 350 70)" />
<text x="390" y="115" font-size="12" fill="#8f4d1a" transform="rotate(33 350 70)">R2 (−ε)</text>
<rect x="380" y="270" width="70" height="30" fill="#eaf3ff" stroke="#3a7bd5" transform="rotate(-33 350 370)" />
<text x="390" y="290" font-size="12" fill="#1a4d8f" transform="rotate(-33 350 370)">R3 (+ε)</text>
<rect x="250" y="270" width="70" height="30" fill="#fff3e0" stroke="#d58a3a" transform="rotate(33 350 370)" />
<text x="260" y="290" font-size="12" fill="#8f4d1a" transform="rotate(33 350 370)">R4 (−ε)</text>
<circle cx="350" cy="70" r="4" fill="#333" />
<circle cx="200" cy="220" r="4" fill="#333" />
<circle cx="500" cy="220" r="4" fill="#333" />
<circle cx="350" cy="370" r="4" fill="#333" />

<text x="350" y="55" font-size="13" text-anchor="middle" fill="`#c0392b`">+V_EX</text>

<text x="350" y="400" font-size="13" text-anchor="middle" fill="#333">GND</text>

<text x="170" y="225" font-size="13" text-anchor="end" fill="`#1a6b3a`">V_out−</text>

<text x="530" y="225" font-size="13" text-anchor="start" fill="`#1a6b3a`">V_out+</text>

<text x="350" y="440" font-size="12" text-anchor="middle" fill="#555">Opposite arms (R1,R3) and (R2,R4) share strain sign; adjacent arms oppose</text>

<text x="350" y="460" font-size="12" text-anchor="middle" fill="#555">→ maximizes differential output, cancels common thermal drift</text>

</svg>

### Excitation and Non-Ideal Effects

**Key Points**

- **Excitation source stability:** because bridge output is directly proportional to $V_{EX}$, excitation voltage/current noise or drift directly translates to measurement error; precision applications use a stable voltage reference or, alternatively, ratiometric ADC referencing where the ADC reference is derived from the same excitation supply so that excitation drift cancels in the digital ratio.
- **Lead wire resistance:** in quarter- and half-bridge configurations using remote sensors, resistance in the wiring to the gauge adds in series with the gauge arm, causing offset and temperature-dependent error; this is commonly compensated using 3-wire or 4-wire (Kelvin) bridge connections.
- **Self-heating:** excitation current flowing through the gauge resistance dissipates power ($P = V^2/R$), which can raise the gauge's temperature above ambient and introduce a thermal drift error; excitation voltage/current is typically selected as a tradeoff between higher $V_{out}$ (favoring high excitation) and minimizing self-heating (favoring low excitation).
- **Nonlinearity:** the exact bridge output equation is nonlinear in $\Delta R/R$; the linear approximations given above hold well for small $\Delta R/R$ (typical of strain gauges, where $\Delta R/R$ rarely exceeds ~1%), but larger resistance excursions (as seen in some thermistor-based bridges) require the full nonlinear equation or digital linearization.

### Signal Path After the Bridge

```mermaid
flowchart LR
    A[Excitation Source<br/>V_EX] --> B[Wheatstone Bridge<br/>Sensing Element]
    B -->|Differential mV signal| C[Instrumentation Amplifier]
    C --> D[Anti-Aliasing Filter]
    D --> E[ADC]
    A -.->|Ratiometric reference| E
```

### 3-Wire and Kelvin Connections for Remote Sensors

**Key Points**

- In a **3-wire configuration** (common for remote quarter-bridge RTDs and strain gauges), the lead resistance is split so that it appears equally in two adjacent bridge arms, causing its effect to cancel to first order in the bridge output equation, rather than appearing as an uncompensated series error in only one arm.
- A **4-wire (Kelvin) configuration** carries excitation current on one pair of wires and senses voltage on a separate high-impedance pair carrying negligible current, so that voltage drop across the lead wires does not appear in the sensed signal at all — this is the most accurate but most wiring-intensive option.
- Selection between 2-wire, 3-wire, and 4-wire connections is a standard tradeoff between installation cost/complexity (fewer wires) and measurement accuracy (more wires), well documented in industrial instrumentation practice.

**Related Topics**

- Strain gauge fundamentals: gauge factor, backing materials, adhesive bonding technique
- RTD and thermistor resistance-temperature characteristics and linearization
- Ratiometric measurement techniques for ADC referencing
- Load cell mechanical design (bending beam, shear beam, S-type, canister types)
- Instrumentation amplifier interfacing (bridge excitation and output amplification)
- Kelvin (4-wire) sensing in precision resistance measurement