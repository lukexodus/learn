## Series and Parallel Circuits


### Overview

Series and parallel connections are the two fundamental ways of combining electrical components in a circuit. Every PLC control panel, from a simple start/stop circuit to a complex safety chain, is built from combinations of series and parallel paths. Understanding how voltage, current, and resistance behave in each arrangement allows a technician or engineer to predict circuit behavior, size components, interpret ladder logic in hardware terms, and diagnose wiring faults.

A refresher on the underlying quantities: **voltage** ($V$, volts) is the electrical potential difference that drives charge, **current** ($I$, amperes) is the rate of charge flow, **resistance** ($R$, ohms) is the opposition to current flow, and **Ohm's Law** ($V = I \times R$) relates them for resistive components. **Power** ($P$, watts) is the rate of energy conversion, $P = V \times I$.

**Key Points**

- In a **series** circuit, components share a single path, so the **same current** flows through all of them and the source voltage **divides** among them.
- In a **parallel** circuit, components share the same two nodes, so the **same voltage** appears across all of them and the source current **divides** among the branches.
- Series connections implement logical **AND** behavior for switching contacts; parallel connections implement logical **OR** behavior.
- Most real circuits are **series-parallel combinations** that are solved by reducing sections step by step.
- Kirchhoff's Current Law (KCL) and Kirchhoff's Voltage Law (KVL) underpin every result in this topic.

---

### Foundational Laws

#### Kirchhoff's Current Law (KCL)

KCL states that the algebraic sum of currents at any node (junction) is zero. Equivalently, the total current entering a node equals the total current leaving it. This expresses conservation of charge.

$$\sum I_{in} = \sum I_{out}$$

#### Kirchhoff's Voltage Law (KVL)

KVL states that the algebraic sum of all voltage rises and drops around any closed loop is zero. This expresses conservation of energy.

$$\sum V = 0 \quad \text{(around a closed loop)}$$

For a simple source-and-loads loop, this means the source voltage equals the sum of the voltage drops across the loads.

#### Terminology

| Term | Definition |
| --- | --- |
| Node | A point where two or more components connect |
| Branch | A single path between two nodes containing one or more components |
| Loop | Any closed path through a circuit |
| Equivalent resistance ($R_{eq}$ or $R_{total}$) | A single resistance that draws the same current as a network at the same voltage |

---

### Series Circuits

#### Definition

Components are in series when they are connected end to end so that exactly one path exists for current. There are no junctions between them where current can split.

#### Series Circuit Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 260" width="560" height="260" role="img" aria-label="Series circuit with a source and three resistors">
<title>Series Circuit (svg_diagram)</title>
<rect x="0" y="0" width="560" height="260" fill="#ffffff" />
<text x="280" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Series Circuit (svg_diagram)</text>
<line x1="50" y1="60" x2="50" y2="105" stroke="#222222" stroke-width="2.5" />
<line x1="28" y1="105" x2="72" y2="105" stroke="#222222" stroke-width="3" />
<line x1="38" y1="118" x2="62" y2="118" stroke="#222222" stroke-width="3" />
<line x1="50" y1="118" x2="50" y2="210" stroke="#222222" stroke-width="2.5" />
<text x="80" y="108" font-family="Arial, sans-serif" font-size="13" fill="#222222">+</text>
<text x="80" y="130" font-family="Arial, sans-serif" font-size="13" fill="#222222">−</text>
<text x="80" y="170" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">V_S</text>
<line x1="50" y1="60" x2="130" y2="60" stroke="#222222" stroke-width="2.5" />
<polyline points="130,60 140,48 155,72 170,48 185,72 200,48 210,60" fill="none" stroke="#222222" stroke-width="2.5" />
<line x1="210" y1="60" x2="250" y2="60" stroke="#222222" stroke-width="2.5" />
<polyline points="250,60 260,48 275,72 290,48 305,72 320,48 330,60" fill="none" stroke="#222222" stroke-width="2.5" />
<line x1="330" y1="60" x2="370" y2="60" stroke="#222222" stroke-width="2.5" />
<polyline points="370,60 380,48 395,72 410,48 425,72 440,48 450,60" fill="none" stroke="#222222" stroke-width="2.5" />
<line x1="450" y1="60" x2="510" y2="60" stroke="#222222" stroke-width="2.5" />
<line x1="510" y1="60" x2="510" y2="210" stroke="#222222" stroke-width="2.5" />
<line x1="50" y1="210" x2="510" y2="210" stroke="#222222" stroke-width="2.5" />
<text x="170" y="40" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">R1</text>
<text x="290" y="40" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">R2</text>
<text x="410" y="40" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">R3</text>
<line x1="240" y1="210" x2="330" y2="210" stroke="#c0392b" stroke-width="2.5" marker-end="url(#serArrow)" />
<text x="285" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">Same current I through every element</text>
</svg>

#### Series Rules

| Quantity | Rule |
| --- | --- |
| Current | $I_{total} = I_1 = I_2 = \dots = I_n$ |
| Voltage | $V_{source} = V_1 + V_2 + \dots + V_n$ |
| Resistance | $R_{total} = R_1 + R_2 + \dots + R_n$ |
| Power | $P_{total} = P_1 + P_2 + \dots + P_n$ |

Properties that follow:

- $R_{total}$ is always **greater** than the largest individual resistance.
- The largest resistor drops the largest share of voltage.
- Opening the circuit at any one point stops current everywhere in the series path.

#### Voltage Divider Rule

The voltage across any one resistor in a series string is its share of the source voltage in proportion to its resistance:

$$V_x = V_{source} \times \frac{R_x}{R_{total}}$$

For two resistors, the output taken across $R_2$ is:

$$V_{out} = V_{in} \times \frac{R_2}{R_1 + R_2}$$

The divider formula is accurate only when whatever is connected across $R_2$ draws negligible current compared with the divider current. A load in parallel with $R_2$ lowers the effective lower-leg resistance and reduces $V_{out}$. [Inference] A load resistance at least ten times larger than $R_2$ is a commonly cited rule of thumb for keeping the error small.

#### Series Circuits in PLC Systems

| Application | Behavior |
| --- | --- |
| Normally closed (NC) safety contacts in series (E-stop chain, guard door interlocks) | Any opened contact breaks the chain and de-energizes the circuit (logical AND of all "healthy" conditions) |
| Normally open (NO) contacts in series (start permissives) | All contacts must close for current to flow (logical AND) |
| Overload relay contact in series with a contactor coil | Opening of the overload contact drops out the coil |
| Current-limiting resistor in series with a pilot lamp or LED | Limits current to a safe value |
| 4-20 mA current loop | The same loop current passes through the supply, transmitter, wiring, and input module |
| Fuse in series with a load | Opens the circuit when current exceeds its rating |

#### Series Wiring and Logic Equivalence

| Hardware (series contacts) | Ladder logic equivalent | Boolean expression |
| --- | --- | --- |
| Contact A in series with Contact B feeding a coil | `--[ A ]--[ B ]--( Y )` | $Y = A \cdot B$ |

#### Series Failure Characteristics

- A single open element (broken wire, loose terminal, open contact) de-energizes the whole path.
- A single added high-resistance connection (corroded terminal) reduces current for the entire path and consumes a share of the voltage.
- Series safety chains are inherently "fail-safe" in the sense that an open circuit leads to a de-energized state, which is why NC contacts in series are the traditional safety arrangement. Actual safety circuit design must follow the applicable safety standards and risk assessment.

---

### Parallel Circuits

#### Definition

Components are in parallel when both of their terminals connect to the same two nodes. Each component provides an independent path (branch) for current.

#### Parallel Circuit Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" width="560" height="300" role="img" aria-label="Parallel circuit with a source and three resistor branches">
<title>Parallel Circuit (svg_diagram)</title>
<rect x="0" y="0" width="560" height="300" fill="#ffffff" />
<text x="280" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Parallel Circuit (svg_diagram)</text>
<line x1="50" y1="60" x2="50" y2="130" stroke="#222222" stroke-width="2.5" />
<line x1="28" y1="130" x2="72" y2="130" stroke="#222222" stroke-width="3" />
<line x1="38" y1="143" x2="62" y2="143" stroke="#222222" stroke-width="3" />
<line x1="50" y1="143" x2="50" y2="250" stroke="#222222" stroke-width="2.5" />
<text x="80" y="133" font-family="Arial, sans-serif" font-size="13" fill="#222222">+</text>
<text x="80" y="155" font-family="Arial, sans-serif" font-size="13" fill="#222222">−</text>
<text x="80" y="200" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">V_S</text>
<line x1="50" y1="60" x2="480" y2="60" stroke="#222222" stroke-width="2.5" />
<line x1="50" y1="250" x2="480" y2="250" stroke="#222222" stroke-width="2.5" />
<line x1="200" y1="60" x2="200" y2="100" stroke="#222222" stroke-width="2.5" />
<polyline points="200,100 212,110 188,125 212,140 188,155 212,170 200,180" fill="none" stroke="#222222" stroke-width="2.5" />
<line x1="200" y1="180" x2="200" y2="250" stroke="#222222" stroke-width="2.5" />
<text x="228" y="147" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">R1</text>
<line x1="320" y1="60" x2="320" y2="100" stroke="#222222" stroke-width="2.5" />
<polyline points="320,100 332,110 308,125 332,140 308,155 332,170 320,180" fill="none" stroke="#222222" stroke-width="2.5" />
<line x1="320" y1="180" x2="320" y2="250" stroke="#222222" stroke-width="2.5" />
<text x="348" y="147" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">R2</text>
<line x1="440" y1="60" x2="440" y2="100" stroke="#222222" stroke-width="2.5" />
<polyline points="440,100 452,110 428,125 452,140 428,155 452,170 440,180" fill="none" stroke="#222222" stroke-width="2.5" />
<line x1="440" y1="180" x2="440" y2="250" stroke="#222222" stroke-width="2.5" />
<text x="468" y="147" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">R3</text>
<circle cx="200" cy="60" r="4" fill="#222222" />
<circle cx="320" cy="60" r="4" fill="#222222" />
<circle cx="200" cy="250" r="4" fill="#222222" />
<circle cx="320" cy="250" r="4" fill="#222222" />
<line x1="90" y1="60" x2="150" y2="60" stroke="#c0392b" stroke-width="2.5" marker-end="url(#parArrow)" />
<text x="120" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">I_total</text>
<text x="280" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Same voltage V_S across every branch</text>
</svg>

#### Parallel Rules

| Quantity | Rule |
| --- | --- |
| Voltage | $V_{source} = V_1 = V_2 = \dots = V_n$ |
| Current | $I_{total} = I_1 + I_2 + \dots + I_n$ |
| Resistance | $\dfrac{1}{R_{total}} = \dfrac{1}{R_1} + \dfrac{1}{R_2} + \dots + \dfrac{1}{R_n}$ |
| Conductance | $G_{total} = G_1 + G_2 + \dots + G_n$ where $G = 1/R$ |
| Power | $P_{total} = P_1 + P_2 + \dots + P_n$ |

Special cases:

For two resistors:

$$R_{total} = \frac{R_1 \times R_2}{R_1 + R_2}$$

For $n$ identical resistors of value $R$:

$$R_{total} = \frac{R}{n}$$

Properties that follow:

- $R_{total}$ is always **less** than the smallest individual branch resistance.
- Adding more parallel branches **decreases** total resistance and **increases** total current drawn from the source.
- Each branch operates independently: an open branch does not stop current in the others.

#### Current Divider Rule

For two parallel resistors, the branch current is:

$$I_1 = I_{total} \times \frac{R_2}{R_1 + R_2} \qquad I_2 = I_{total} \times \frac{R_1}{R_1 + R_2}$$

For any number of branches, using conductance:

$$I_x = I_{total} \times \frac{G_x}{G_{total}}$$

The smaller resistance carries the larger share of the current.

#### Parallel Circuits in PLC Systems

| Application | Behavior |
| --- | --- |
| Normally open (NO) contacts in parallel (start button plus seal-in contact) | Either contact closing completes the path (logical OR) |
| Multiple loads connected to one 24 VDC distribution rail | Each load sees the supply voltage and draws its own current |
| Multiple sensors powered from the same supply | Supply current is the sum of sensor currents |
| Flyback diode across a coil | Provides an alternate path for inductive current when the switch opens |
| Redundant power supplies (with decoupling diodes or redundancy modules) | Either supply can feed the load |
| Paralleled output contacts or channels | Only used where the manufacturer permits it; behavior varies by module |

#### Parallel Wiring and Logic Equivalence

| Hardware (parallel contacts) | Ladder logic equivalent | Boolean expression |
| --- | --- | --- |
| Contact A in parallel with Contact B feeding a coil | Rung with a branch: A on the main line, B on the branch below | $Y = A + B$ |

#### Parallel Failure Characteristics

- One open branch affects only that branch; the others continue to operate.
- A short circuit in any branch places a near-zero resistance across the source, which can draw a very high current and open the protective device. Fuses and breakers protect the common feed for this reason.
- Total current is the sum of all branches, so the common conductor and supply must be rated for the combined load.

---

### Series vs Parallel Comparison

| Property | Series | Parallel |
| --- | --- | --- |
| Current paths | One | Multiple |
| Current | Same in all elements | Divides among branches |
| Voltage | Divides among elements | Same across all branches |
| Total resistance | Sum; larger than any element | Reciprocal sum; smaller than any branch |
| Effect of adding a component | Resistance increases; current decreases | Resistance decreases; total current increases |
| Effect of one open component | Entire path opens | Only that branch opens |
| Logic analogy for contacts | AND | OR |
| Typical PLC use | Safety chains, permissives, current loops | Seal-in circuits, supply rails, load distribution |

#### Concept Map

```mermaid
flowchart TD
    A["Circuit Connection Types"] --> B["Series"]
    A --> C["Parallel"]
    A --> D["Series-Parallel Combination"]
    B --> B1["Same current through all elements"]
    B --> B2["Voltage divides: V = V1 + V2 + ..."]
    B --> B3["R_total = R1 + R2 + ..."]
    B --> B4["Contacts: logical AND"]
    C --> C1["Same voltage across all branches"]
    C --> C2["Current divides: I = I1 + I2 + ..."]
    C --> C3["1/R_total = 1/R1 + 1/R2 + ..."]
    C --> C4["Contacts: logical OR"]
    D --> D1["Reduce parallel groups to equivalents"]
    D --> D2["Combine series elements"]
    D --> D3["Work back to find branch values"]
```

---

### Series-Parallel Combination Circuits

#### Reduction Method

Most practical circuits mix both connection types. A reliable procedure is:

1. Identify groups of components that are clearly in parallel (sharing the same two nodes) or clearly in series (carrying the same current with no junction between them).
2. Replace each such group with its equivalent resistance.
3. Redraw the simplified circuit and repeat until a single equivalent resistance remains.
4. Compute total current from $I = V / R_{total}$.
5. Work backward through the reduction steps, applying the voltage divider and current divider rules, to find the voltage and current at each original component.

#### Reduction Flow

```mermaid
flowchart LR
    A["Original network"] --> B["Combine parallel groups into R_par"]
    B --> C["Combine series elements into R_total"]
    C --> D["Compute I_total = V / R_total"]
    D --> E["Back-calculate voltages with the divider rule"]
    E --> F["Back-calculate branch currents with Ohm's Law"]
    F --> G["Verify: KVL around loops, KCL at nodes, total power balance"]
```

#### Bridge and Complex Networks

Some networks, such as a Wheatstone bridge, cannot be reduced by series and parallel combinations alone. These require node-voltage analysis, mesh-current analysis, or delta-wye transformations. Bridge circuits appear in strain gauge and RTD signal conditioning on PLC analog input modules.

---

### Worked Examples

#### Example 1: Series Resistor String

**Example**

Three resistors of 100 Ω, 220 Ω, and 330 Ω are connected in series across a 24 V DC supply. Find the total resistance, current, each voltage drop, and total power.

Total resistance:

$$R_{total} = 100 + 220 + 330 = 650\ \Omega$$

Current:

$$I = \frac{24}{650} \approx 0.03692\ \text{A} = 36.92\ \text{mA}$$

Voltage drops:

$$V_1 = 0.03692 \times 100 \approx 3.69\ \text{V}$$



$$V_2 = 0.03692 \times 220 \approx 8.12\ \text{V}$$



$$V_3 = 0.03692 \times 330 \approx 12.18\ \text{V}$$

Check using KVL: $3.69 + 8.12 + 12.18 = 23.99 \approx 24\ \text{V}$ (the small difference is rounding).

Total power:

$$P_{total} = V \times I = 24 \times 0.03692 \approx 0.886\ \text{W}$$

**Output**

| Resistor | Resistance (Ω) | Current (mA) | Voltage Drop (V) | Power (mW) |
| --- | --- | --- | --- | --- |
| R1 | 100 | 36.92 | 3.69 | 136.3 |
| R2 | 220 | 36.92 | 8.12 | 299.9 |
| R3 | 330 | 36.92 | 12.18 | 449.8 |
| Total | 650 | 36.92 | 24.00 | 886.0 |

#### Example 2: Parallel Resistor Bank

**Example**

The same three resistors (100 Ω, 220 Ω, 330 Ω) are connected in parallel across 24 V DC.

Equivalent resistance:

$$\frac{1}{R_{total}} = \frac{1}{100} + \frac{1}{220} + \frac{1}{330} = 0.01 + 0.004545 + 0.003030 = 0.017576\ \text{S}$$



$$R_{total} \approx 56.9\ \Omega$$

Branch currents (each branch sees 24 V):

$$I_1 = \frac{24}{100} = 0.240\ \text{A} \quad I_2 = \frac{24}{220} \approx 0.109\ \text{A} \quad I_3 = \frac{24}{330} \approx 0.0727\ \text{A}$$

Total current:

$$I_{total} = 0.240 + 0.109 + 0.0727 \approx 0.422\ \text{A}$$

Cross-check: $24 / 56.9 \approx 0.422\ \text{A}$.

**Output**

| Branch | Resistance (Ω) | Voltage (V) | Current (A) | Power (W) |
| --- | --- | --- | --- | --- |
| R1 | 100 | 24 | 0.240 | 5.76 |
| R2 | 220 | 24 | 0.109 | 2.62 |
| R3 | 330 | 24 | 0.0727 | 1.75 |
| Total | 56.9 | 24 | 0.422 | 10.13 |

Note the contrast: the same three resistors draw roughly 11 times more current (and about 11 times more power) in parallel than in series.

#### Example 3: Series-Parallel Combination

**Example**

A 24 V supply feeds $R_1 = 100\ \Omega$ in series with a parallel pair $R_2 = 300\ \Omega$ and $R_3 = 600\ \Omega$. Find the voltage across and current through each resistor.

Parallel pair:

$$R_{23} = \frac{300 \times 600}{300 + 600} = 200\ \Omega$$

Total resistance:

$$R_{total} = R_1 + R_{23} = 100 + 200 = 300\ \Omega$$

Total current:

$$I_{total} = \frac{24}{300} = 0.080\ \text{A}$$

Voltage across $R_1$:

$$V_1 = 0.080 \times 100 = 8\ \text{V}$$

Voltage across the parallel pair:

$$V_{23} = 24 - 8 = 16\ \text{V}$$

Branch currents:

$$I_2 = \frac{16}{300} \approx 0.0533\ \text{A} \qquad I_3 = \frac{16}{600} \approx 0.0267\ \text{A}$$

Check using KCL: $0.0533 + 0.0267 = 0.0800\ \text{A}$.

**Output**

| Element | Voltage (V) | Current (mA) |
| --- | --- | --- |
| R1 | 8.0 | 80.0 |
| R2 | 16.0 | 53.3 |
| R3 | 16.0 | 26.7 |

#### Example 4: Loads on a 24 VDC Distribution Rail

**Example**

A 24 VDC supply feeds three devices connected in parallel: a PLC (0.6 A), a bank of proximity sensors (1.0 A), and solenoid valves (1.5 A). Find the total current, equivalent resistance, power, and a suitable supply size with a 25% margin.

Total current:

$$I_{total} = 0.6 + 1.0 + 1.5 = 3.1\ \text{A}$$

Equivalent resistance (treating the loads as resistive for this estimate):

$$R_{eq} = \frac{24}{3.1} \approx 7.74\ \Omega$$

Power:

$$P = 24 \times 3.1 = 74.4\ \text{W}$$

Required supply current with margin:

$$I_{required} = 3.1 \times 1.25 \approx 3.88\ \text{A}$$

**Output**

A 5 A, 24 VDC supply meets the requirement. Real PLC and sensor loads are not purely resistive, and supply derating at elevated cabinet temperature varies by product, so confirm against the supply datasheet.

#### Example 5: Seal-In Circuit as Series-Parallel Contacts

**Example**

A motor starter coil is controlled by a Stop button (NC), a Start button (NO), a seal-in auxiliary contact (NO) in parallel with Start, and an overload contact (NC). The Start button and seal-in contact are in parallel, and this pair is in series with Stop, the overload, and the coil.

Boolean expression:

$$Coil = \overline{Stop} \cdot \overline{OL} \cdot (Start + Coil)$$

In hardware terms:

- Start and the seal-in contact form a parallel group (OR).
- Stop, the overload contact, and that group form a series chain (AND).

Ladder logic equivalent:



```
|        Stop       OL      Start                    Motor  |
|---+----|/|-------|/|------| |------+------------( )-----|
|   |                               |                        |
|   |                     Motor     |                        |
|   +----------------------| |------+                        |
```

Corresponding Structured Text:

```iecst
// Hardware-style seal-in logic
// Stop_PB and Overload are wired NC: TRUE means healthy (not pressed / not tripped)
Motor := Stop_PB AND Overload_OK AND (Start_PB OR Motor);
```

**Output**

| Start_PB | Motor (previous scan) | Stop_PB healthy | Overload_OK | Motor (result) |
| --- | --- | --- | --- | --- |
| FALSE | FALSE | TRUE | TRUE | FALSE |
| TRUE | FALSE | TRUE | TRUE | TRUE |
| FALSE | TRUE | TRUE | TRUE | TRUE (sealed in) |
| FALSE | TRUE | FALSE | TRUE | FALSE (Stop pressed) |
| FALSE | TRUE | TRUE | FALSE | FALSE (overload tripped) |

#### Example 6: Current-Limiting Resistor for an Indicator LED

**Example**

An LED requiring 10 mA with a forward drop of about 2 V is powered from 24 V through a series resistor.

$$R = \frac{24 - 2}{0.010} = 2200\ \Omega$$



$$P_R = I^2 R = (0.010)^2 \times 2200 = 0.22\ \text{W}$$

**Output**

Use a 2.2 kΩ resistor rated at 0.5 W or more. The LED and resistor are in series, so they carry the same 10 mA.

#### Example 7: Current Loop as a Series Circuit

**Example**

A 24 VDC supply powers a 4-20 mA transmitter that needs at least 12 V at its terminals. The PLC analog input has a 250 Ω input resistance, and the cable has 20 Ω of total loop resistance. Check whether the loop works at 20 mA.

Voltage consumed by the input and wiring at 20 mA:

$$V_{series} = 0.020 \times (250 + 20) = 5.4\ \text{V}$$

Voltage remaining at the transmitter:

$$V_{TX} = 24 - 5.4 = 18.6\ \text{V}$$

Maximum allowable series resistance:

$$R_{max} = \frac{24 - 12}{0.020} = 600\ \Omega$$

**Output**

The transmitter receives 18.6 V, which exceeds its 12 V minimum, and the series resistance of 270 Ω is below the 600 Ω limit. The loop is valid. Because all elements are in series, the same current passes through each, so the measured current is not affected by wire resistance as long as the supply has enough compliance voltage.

---

### Effects of Faults on Series and Parallel Circuits

#### Open Circuit

| Circuit Type | Effect |
| --- | --- |
| Series | Current drops to zero everywhere; the full source voltage appears across the open point |
| Parallel | Only the open branch loses current; other branches are unaffected; total current decreases |

A useful diagnostic fact: in a series circuit with an open point, a voltmeter across the open point reads approximately the full supply voltage, because essentially no current flows to create drops elsewhere.

#### Short Circuit

| Circuit Type | Effect |
| --- | --- |
| Series | The shorted element drops zero volts; total resistance falls; current rises in the remaining elements |
| Parallel | A shorted branch places near-zero resistance across the supply; very large current flows until a fuse or breaker opens |

#### High-Resistance Connection

A loose or corroded terminal in a series path adds unwanted resistance:

$$P_{contact} = I^2 \times R_{contact}$$

This heat can discolor insulation or terminals even when the load current is within ratings. Thermal imaging and voltage-drop measurement across suspect connections are common detection methods.

#### Troubleshooting Flow for a Series Path

```mermaid
flowchart TD
    A["Series path not conducting"] --> B["Confirm supply voltage at the source terminals"]
    B --> C{"Supply voltage present?"}
    C -- "No" --> D["Repair supply, fuse, or upstream protection"]
    C -- "Yes" --> E["Measure voltage across each element in turn, power ON"]
    E --> F{"Element showing nearly full supply voltage?"}
    F -- "Yes" --> G["That element or its connection is open; isolate and verify with power OFF"]
    F -- "No" --> H["Check for high-resistance joints via voltage drop across each connection"]
```

---

### Measurement Techniques

| Goal | Method |
| --- | --- |
| Total current in a series string | Insert an ammeter in series at any point (current is identical everywhere) |
| Branch current in a parallel circuit | Break the specific branch and insert the ammeter in series with it, or use a clamp meter around one conductor |
| Voltage across a component | Connect the voltmeter in parallel with that component |
| Equivalent resistance | Remove power, isolate the network from the rest of the circuit, and measure across its terminals with an ohmmeter |
| Confirm a parallel network's value | The reading should be lower than the smallest branch resistance |

Measuring resistance of a component while it remains connected to other parallel paths yields the combined value rather than the component's own resistance. Disconnect one lead of the component, or remove it, for an accurate reading. Always perform resistance measurements with power removed, and follow site lockout/tagout procedures.

---

### Design Considerations

1. **Voltage drop in series wiring:** Long cable runs act as series resistance with the load. The load receives $V_{source} - I \times R_{wire}$, which must stay above the device's minimum operating voltage.
2. **Fusing in parallel feeds:** Protect each branch with a fuse or breaker rated for that branch and protect the common feed for the sum of branch currents.
3. **Series chains and reliability:** Every added series contact or connection adds a possible point of failure that opens the whole path. Long interlock chains benefit from clean terminations and periodic inspection.
4. **Power rating of series resistors:** Each resistor must handle $I^2 R$ at the actual circuit current, with margin.
5. **Dividers feeding PLC inputs:** Choose resistor values so the loaded output remains within the input's voltage range and the divider current is not wasteful. Loading by the input resistance must be included in calculations.
6. **Matching loads in parallel:** Different loads in parallel share the same voltage, so each must be rated for that voltage.
7. **Inrush on parallel groups:** If several loads energize simultaneously, their inrush currents add, and the supply and protective devices must tolerate the combined surge. Behavior varies with load type and supply design.
8. **Series connection of loads is generally avoided for unlike devices:** In a series string, voltage divides according to each device's resistance, so one device may receive less than its required voltage. Series wiring of coils or lamps to split a higher voltage is sometimes done with matched devices, but actual practice should follow manufacturer guidance.

---

### Common Mistakes

1. **Assuming current divides equally in parallel** when branch resistances differ. Current divides inversely with resistance.
2. **Adding resistances directly in parallel** instead of using the reciprocal formula.
3. **Forgetting that $R_{total}$ in parallel is smaller than any branch.** A result larger than the smallest branch signals an error.
4. **Measuring resistance of a component in-circuit,** where parallel paths distort the reading.
5. **Placing an ammeter in parallel,** which creates a short circuit through the meter.
6. **Ignoring loading effects** of a measuring instrument or PLC input on a voltage divider output.
7. **Confusing the ladder logic rule:** series contacts are AND, parallel contacts are OR.
8. **Overlooking the common feed rating** when many parallel branches draw current from one conductor or terminal.
9. **Treating non-resistive loads as pure resistances** in AC or inductive circuits, where impedance and power factor matter.
10. **Wiring NO contacts in series for an emergency stop,** which fails to open on a wire break. Safety stop functions normally use NC contacts in series, subject to applicable safety standards.

---

### Quick Reference Summary

| Item | Series | Parallel |
| --- | --- | --- |
| Total resistance | $R_1 + R_2 + \dots$ | $1/(1/R_1 + 1/R_2 + \dots)$ |
| Two resistors | $R_1 + R_2$ | $R_1 R_2/(R_1 + R_2)$ |
| $n$ equal resistors | $nR$ | $R/n$ |
| Current | Same everywhere | $I_{total} = \sum I_x$ |
| Voltage | $V_{source} = \sum V_x$ | Same across all |
| Divider formula | $V_x = V_{source} R_x / R_{total}$ | $I_1 = I_{total} R_2/(R_1 + R_2)$ |
| Power | $\sum P_x$ | $\sum P_x$ |
| Contact logic | AND | OR |

**Conclusion**

Series and parallel connections are the building blocks of all control circuit analysis. Series arrangements share one current and divide voltage, which makes them suitable for interlock chains, permissives, current loops, and current-limiting resistors. Parallel arrangements share one voltage and divide current, which makes them suitable for power distribution, seal-in circuits, and redundant paths. Real PLC panels combine both, and the reduction method together with Kirchhoff's laws and Ohm's Law gives a dependable way to predict voltages, currents, and power in any resistive network. Behavior of real devices, such as inrush, non-linear components, and AC loads, varies by product, so always verify against manufacturer datasheets.

**Related Topics**

- Kirchhoff's Laws and Network Analysis
- Voltage Divider Design for Signal Conditioning
- Wheatstone Bridge and Strain Gauge Signal Conditioning
- Wire Sizing and Voltage Drop Calculations
- Circuit Protection: Fuses, Breakers, and Coordination
- Redundant Power Supply Architectures
- Safety Circuits and Series Interlock Chains
- Ladder Logic AND/OR Branch Structures
- Sinking and Sourcing I/O Wiring
- Analog 4-20 mA Loop Design and Troubleshooting
- Impedance in AC Series and Parallel Circuits
- Multimeter Measurement Techniques