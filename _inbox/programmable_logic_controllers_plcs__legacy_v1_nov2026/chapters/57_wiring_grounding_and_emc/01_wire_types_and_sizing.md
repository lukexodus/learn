## Wire Types and Sizing


### Overview

Wire selection in a PLC control panel and its field wiring is a multi-constraint engineering decision. A conductor must carry its load current without overheating, deliver enough voltage to the load, survive fault currents until the protective device clears, fit its terminals, tolerate the mechanical and environmental conditions, and (for signal circuits) preserve signal integrity in an electrically noisy environment.

This reference covers conductor materials and construction, gauge systems (AWG and metric), insulation and wire type designations, color codes, ampacity, derating, voltage drop, short-circuit withstand, protective conductor sizing, wire selection by circuit type, terminations, installation practices, and verification. A worked calculator is included.

*Standards, table values, and code article numbers differ between jurisdictions and editions (NEC/NFPA 70, NFPA 79, UL 508A, IEC 60204-1, IEC 60364). The values below are representative. Always verify against the edition adopted for the project and the manufacturer's datasheets.*

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Conductor | The metallic core (usually copper) that carries current. |
| Ampacity | The maximum current a conductor can carry continuously under stated conditions without exceeding its insulation temperature rating. |
| AWG | American Wire Gauge. A logarithmic sizing system in which a smaller number means a larger conductor. |
| Circular mil (CM) | Unit of cross-sectional area equal to the area of a circle 1 mil (0.001 in) in diameter. |
| Cross-section (mm²) | The metric (IEC) measure of conductor area. |
| Voltage drop | The voltage lost across the conductor resistance when current flows, reducing the voltage available at the load. |
| Derating | Reducing allowable ampacity to account for high ambient temperature or many bundled conductors. |
| Overcurrent protective device (OCPD) | A fuse or circuit breaker that interrupts excess current. The conductor must be protected by it. |
| Current-carrying conductor | A conductor that carries load current under normal operation and counts toward bundle derating. |
| Protective conductor (PE) / equipment grounding conductor (EGC) | A conductor that provides a low-impedance fault return path to clear protective devices and limit touch voltage. |

### Conductor Materials and Construction

#### Material

- **Copper** is standard for panel and control wiring because of its conductivity, ductility, and termination reliability. It may be bare or tin-plated. Tin plating resists oxidation and aids solderability in humid or corrosive environments.
- **Aluminum** appears mainly in large feeders. It is rarely used inside PLC panels, and terminals must be explicitly rated for it.

Resistivity of annealed copper at 20 °C:

$$\rho \approx 1.724 \times 10^{-8}\ \Omega\cdot\text{m}$$

#### Solid vs. Stranded

| Type | Characteristics | Typical Use |
| --- | --- | --- |
| Solid | Single strand, rigid, low cost, work-hardens when flexed. | Fixed building wiring, some Ethernet horizontal cable. |
| Stranded (standard) | Multiple strands, more flexible. | General panel wiring. |
| Fine-stranded / flexible (IEC class 5) | Many fine strands. | Panel wiring with ferrules, DIN rail terminals. |
| Extra-fine / continuous-flex (IEC class 6) | Very fine strands in special lay. | Drag chains, robots, moving machinery. |

IEC 60228 defines conductor classes: class 1 (solid), class 2 (stranded), class 5 (flexible), and class 6 (extra flexible). Stranded wire used in screw-clamp terminals typically requires ferrules or compatible terminal designs (see Terminations).

### Gauge Systems: AWG and Metric

#### AWG Relationships

AWG diameter follows a geometric progression:

$$d_n = 0.005 \times 92^{\frac{36-n}{39}}\ \text{in}$$

where $n$ is the AWG number. Area in circular mils is the diameter in mils squared:

$$A_{CM} = d_{mil}^2$$

Each 3-gauge step approximately doubles the cross-sectional area (and approximately halves the resistance). Each 6-gauge step approximately doubles the diameter.

Resistance of a conductor of length $L$ and area $A$:

$$R = \rho \frac{L}{A}$$

Resistance rises with temperature:

$$R_T = R_{20}\left[1 + \alpha (T - 20)\right]$$

where $\alpha \approx 0.00393\ /^\circ\text{C}$ for copper and $T$ is in °C.

#### AWG Reference Table (Copper, Approximate Values)

Resistance is for bare copper at 20 °C. Ampacity is the NEC Table 310.16-style copper value at the 75 °C column (3 or fewer current-carrying conductors, 30 °C ambient). Sizes 18 and 16 AWG are shown at their small-conductor overcurrent limits. The metric size shown is the nearest standard size at or above the AWG area, for cross-section equivalence only (ampacity tables differ between systems).

| AWG | Area (mm²) | R (Ω/kft) | R (Ω/km) | Ampacity 75 °C (A) | Nearest Metric (mm²) |
| --- | --- | --- | --- | --- | --- |
| 18 | 0.823 | 6.385 | 20.95 | 7 | 1.0 |
| 16 | 1.31 | 4.016 | 13.18 | 10 | 1.5 |
| 14 | 2.08 | 2.525 | 8.28 | 20 | 2.5 |
| 12 | 3.31 | 1.588 | 5.21 | 25 | 4 |
| 10 | 5.26 | 0.9989 | 3.28 | 35 | 6 |
| 8 | 8.37 | 0.6282 | 2.06 | 50 | 10 |
| 6 | 13.3 | 0.3951 | 1.30 | 65 | 16 |
| 4 | 21.2 | 0.2485 | 0.815 | 85 | 25 |
| 3 | 26.7 | 0.1970 | 0.646 | 100 | 35 |
| 2 | 33.6 | 0.1563 | 0.513 | 115 | 35 |
| 1 | 42.4 | 0.1240 | 0.407 | 130 | 50 |
| 1/0 | 53.5 | 0.0983 | 0.322 | 150 | 70 |

Smaller signal sizes: 22 AWG ≈ 0.326 mm² (about 16.1 Ω/kft) and 20 AWG ≈ 0.519 mm² (about 10.1 Ω/kft).

#### Common Metric Sizes (IEC)

0.14, 0.25, 0.34, 0.5, 0.75, 1.0, 1.5, 2.5, 4, 6, 10, 16, 25, 35, 50, 70, 95 mm².

### Insulation and Wire Type Designations

#### North American Types

| Designation | Description | Typical Rating | Notes |
| --- | --- | --- | --- |
| MTW | Machine tool wire (UL 1063). | 600 V, 60 °C to 90 °C (marking dependent) | Common in industrial machinery panels and NFPA 79 applications. |
| THHN / THWN-2 | Thermoplastic, nylon-jacketed (UL 83). | 600 V, 90 °C (THWN-2 also 90 °C wet) | General-purpose power and control wire, often dual-marked with MTW. |
| XHHW-2 | Cross-linked polyethylene (XLPE) insulation. | 600 V, 90 °C wet or dry | Good abrasion, moisture, and heat resistance. |
| SIS | Switchboard wire (UL 44), XLPE. | 600 V, 90 °C | Panel and switchgear internal wiring. |
| UL 1007 / 1569 (AWM) | Appliance wiring material, thin PVC. | 300 V, 80 °C or 105 °C | Small-gauge internal wiring; check that the application permits AWM. |
| UL 1015 | PVC hookup wire. | 600 V, 105 °C | Common panel wiring. |
| TEW | Appliance wire (UL 1581/1430). | 600 V, 105 °C | Internal equipment wiring. |

Whether a given type is permitted for internal panel wiring depends on the governing standard (NFPA 79, UL 508A) and the listing of the panel. Verify before specifying.

#### IEC / European Types

| Designation | Description | Rating |
| --- | --- | --- |
| H05V-K | Flexible, PVC insulated, single core. | 300/500 V, 70 °C |
| H07V-K | Flexible, PVC insulated, single core. | 450/750 V, 70 °C |
| H07V-U / H07V-R | Solid (U) or stranded (R) PVC conductor. | 450/750 V, 70 °C |
| H05V2-K / H07V2-K | Heat-resistant PVC. | 90 °C |
| H07Z-K | Halogen-free, flexible. | 450/750 V, low smoke |

#### Insulation and Jacket Materials

| Material | Typical Temperature Range (Vendor-Dependent) | Strengths | Limitations |
| --- | --- | --- | --- |
| PVC | about −20 to 105 °C | Low cost, flame retardant. | Stiffens in cold, halogenated. |
| XLPE | up to about 90 to 125 °C | Heat, moisture, abrasion resistance. | Stiffer than PVC. |
| PUR (jacket) | about −40 to 90 °C | Abrasion, oil, and flex resistance. | Higher cost. |
| FEP / PTFE | up to about 200 to 260 °C | High-temperature, chemical resistance. | Cost, stiffer. |
| Silicone | up to about 150 to 200 °C | Very flexible, heat resistant. | Poor abrasion resistance. |
| LSZH | varies | Low smoke, no halogens. | Typically less oil resistant. |

### Wire Color Coding

Color codes vary by standard and by region. The conventions below follow common NFPA 79 / UL 508A and IEC 60204-1 practice. Confirm project requirements.

| Circuit | NFPA 79 (Typical) | IEC 60204-1 (Typical) |
| --- | --- | --- |
| Ungrounded AC/DC power (line and load) | Black | Black |
| Ungrounded AC control | Red | Red |
| Ungrounded DC control | Blue | Blue |
| Interlock/control from external source | Yellow | Orange |
| Grounded AC conductor (neutral) | White or gray | Light blue |
| Grounded DC conductor | White with blue stripe | Light blue |
| Equipment grounding / protective | Green or green/yellow | Green/yellow (mandatory) |

Green/yellow is reserved exclusively for protective conductors in IEC practice. Never use it for any other purpose.

### Sizing Methodology

A conductor must satisfy every one of the following constraints. The largest size demanded by any constraint governs.

```mermaid
flowchart TD
    A["Define load: type, voltage, current, length"] --> B["Establish design current"]
    B --> C["Apply continuous-load or motor factor"]
    C --> D["Select candidate size from ampacity table"]
    D --> E["Apply ambient temperature correction"]
    E --> F["Apply bundling / adjustment factor"]
    F --> G{"Derated ampacity at least required current?"}
    G -- "No" --> H["Increase conductor size"]
    H --> D
    G -- "Yes" --> I{"Within terminal temperature rating?"}
    I -- "No" --> H
    I -- "Yes" --> J{"Voltage drop within limit?"}
    J -- "No" --> H
    J -- "Yes" --> K{"Short-circuit withstand adequate?"}
    K -- "No" --> H
    K -- "Yes" --> L{"Fits terminal, bend radius, duct fill?"}
    L -- "No" --> M["Adjust size, type, or routing"]
    M --> D
    L -- "Yes" --> N["Confirm OCPD protects conductor"]
    N --> O["Document size, type, color, label"]
```

#### Step 1: Determine Design Current

- **Resistive or electronic loads:** use the rated current.
- **Motors:** use the full-load current (FLC) from the applicable code table (for example, NEC Table 430.250 for three-phase motors), not the nameplate current, when sizing branch conductors under NEC rules. Motor branch conductors are commonly sized at 125% of FLC.
- **Continuous loads** (operating 3 hours or more): conductor ampacity is commonly required to be at least 125% of the continuous load.
- **PLC I/O and 24 V DC distribution:** sum the maximum simultaneous current per branch, including inrush for solenoids and relay coils where relevant.

#### Step 2: Ampacity, Temperature Rating, and Derating

**Base ampacity (copper, NEC 310.16-style, 3 or fewer current-carrying conductors, 30 °C ambient):**

| AWG | 60 °C (A) | 75 °C (A) | 90 °C (A) |
| --- | --- | --- | --- |
| 14 | 15 | 20 | 25 |
| 12 | 20 | 25 | 30 |
| 10 | 30 | 35 | 40 |
| 8 | 40 | 50 | 55 |
| 6 | 55 | 65 | 75 |
| 4 | 70 | 85 | 95 |
| 3 | 85 | 100 | 115 |
| 2 | 95 | 115 | 130 |
| 1 | 110 | 130 | 145 |
| 1/0 | 125 | 150 | 170 |

**Termination temperature limit.** The ampacity used for the final selection may not exceed what the lowest-rated termination in the circuit supports. NEC 110.14(C) generally requires the 60 °C column for circuits of 100 A or less (or for 14 to 1 AWG conductors) unless the equipment is listed and identified for 75 °C. Many modern terminals and devices are rated for 75 °C. Check the device marking.

A 90 °C wire (THHN, XHHW-2) may start from its 90 °C ampacity for derating calculations, but the final derated value may not exceed the ampacity at the termination's temperature rating.

**Small-conductor limits.** Under NEC 240.4(D), 14 AWG is generally limited to 15 A, 12 AWG to 20 A, and 10 AWG to 30 A of overcurrent protection. For 18 AWG and 16 AWG, edition-specific rules apply for control and fixture applications (commonly 7 A and 10 A). Verify against the adopted edition.

**Ambient temperature correction (copper, representative factors for ambient above 30 °C):**

| Ambient (°C) | 75 °C-rated Factor | 90 °C-rated Factor |
| --- | --- | --- |
| 31 to 35 | 0.94 | 0.96 |
| 36 to 40 | 0.88 | 0.91 |
| 41 to 45 | 0.82 | 0.87 |
| 46 to 50 | 0.75 | 0.82 |
| 51 to 55 | 0.67 | 0.76 |
| 56 to 60 | 0.58 | 0.71 |
| 61 to 65 | 0.47 | 0.65 |
| 66 to 70 | 0.33 | 0.58 |

The relevant ambient is the temperature inside the enclosure or raceway, not the room temperature. Enclosure internal temperature is often significantly higher than room ambient, especially with drives and power supplies present.

**Bundling adjustment (more than 3 current-carrying conductors in a raceway, cable, or bundle):**

| Number of Current-Carrying Conductors | Adjustment Factor |
| --- | --- |
| 4 to 6 | 0.80 |
| 7 to 9 | 0.70 |
| 10 to 20 | 0.50 |
| 21 to 30 | 0.45 |
| 31 to 40 | 0.40 |
| 41 and above | 0.35 |

Counting rules (for example, neutrals, control conductors, and signal circuits) have exceptions. Verify them in the applicable code edition.

Combined derated ampacity:

$$I_{allowed} = I_{table} \times F_{temp} \times F_{bundle}$$

IEC practice uses analogous correction factors defined in IEC 60364-5-52 and IEC 60204-1 for installation method (for example, conductors in conduit or trunking, on a tray, or in free air), ambient temperature, and grouping.

#### Step 3: Voltage Drop

For a two-wire DC or single-phase AC circuit (resistive approximation), with $L$ as the one-way length and $R$ as the resistance per unit length:

$$V_d = 2 \times I \times R \times L$$

For a balanced three-phase circuit (unity power factor approximation):

$$V_d = \sqrt{3} \times I \times R \times L$$

Percent drop:

$$V_d\% = \frac{V_d}{V_{nominal}} \times 100\%$$

The circular-mil form using the constant $K$ (about 12.9 for copper at 75 °C, about 10.4 at 20 °C, in $\Omega\cdot\text{CM/ft}$):

$$V_d = \frac{2 \times K \times I \times L}{A_{CM}}$$

**Common design targets** (recommendations, not universal mandates):

| Circuit | Typical Target |
| --- | --- |
| Branch circuit | 3% or less |
| Feeder plus branch combined | 5% or less |
| 24 V DC loads and sensors | Often 3 to 5% or less, constrained by device tolerance |
| Analog current loops | Governed by loop resistance budget (see Analog Loop example) |

For AC motor starting, the starting-current drop also matters, because high inrush at low power factor can cause contactor dropout or nuisance faults.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img" aria-label="Voltage Drop in a Two-Wire DC Circuit (svg_diagram)">
<title>Voltage Drop in a Two-Wire DC Circuit (svg_diagram)</title>
<rect x="0" y="0" width="760" height="320" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Voltage Drop in a Two-Wire DC Circuit (svg_diagram)</text>
<g stroke="#1f4e79" stroke-width="2" fill="none">
<line x1="160" y1="110" x2="260" y2="110" />
<line x1="400" y1="110" x2="600" y2="110" />
<line x1="160" y1="210" x2="260" y2="210" />
<line x1="400" y1="210" x2="600" y2="210" />
</g>
<rect x="40" y="80" width="120" height="160" rx="8" fill="#e8f1fa" stroke="#1f4e79" stroke-width="2" />
<text x="100" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">24 V DC</text>
<text x="100" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supply</text>
<rect x="260" y="95" width="140" height="30" fill="#fff4d6" stroke="#8a6d00" stroke-width="1.5" />
<text x="330" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">R_wire = R x L (+)</text>
<rect x="260" y="195" width="140" height="30" fill="#fff4d6" stroke="#8a6d00" stroke-width="1.5" />
<text x="330" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">R_wire = R x L (-)</text>
<rect x="600" y="80" width="120" height="160" rx="8" fill="#e8f1fa" stroke="#1f4e79" stroke-width="2" />
<text x="660" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Load</text>
<text x="660" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">V_load = V_supply - V_d</text>
<text x="330" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I flows out through the + conductor</text>
<text x="330" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I returns through the - conductor</text>
<text x="380" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">V_d = 2 x I x R x L (both conductors contribute)</text>
<text x="380" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Budget example: 3% of 24 V = 0.72 V</text>
</svg>

#### Step 4: Short-Circuit (Thermal) Withstand

A conductor must tolerate fault current for the time the protective device takes to clear it without damaging insulation. The adiabatic (IEC) relationship is:

$$S \geq \frac{\sqrt{I^2 t}}{k}$$

where $S$ is the conductor cross-section in mm², $I^2 t$ is the let-through energy of the protective device in A²s (or $I$ in A and $t$ in s), and $k$ is a material and insulation constant (commonly cited as about 115 for PVC-insulated copper and about 143 for XLPE or EPR-insulated copper; verify in IEC 60364-4-43).

**Example:** A current-limiting device has a manufacturer let-through value of $I^2 t = 50{,}000\ \text{A}^2\text{s}$ for the available fault current. For PVC copper with $k = 115$:

$$S \geq \frac{\sqrt{50000}}{115} = \frac{223.6}{115} \approx 1.94\ \text{mm}^2$$

A 2.5 mm² conductor satisfies this requirement (14 AWG at 2.08 mm² is borderline in this example). Use actual manufacturer let-through data, not assumptions.

For North American practice, the Onderdonk equation or manufacturer withstand tables serve the same purpose. UL 508A panels additionally require attention to the panel's short-circuit current rating (SCCR), which depends on the weakest component, including conductor protection.

#### Step 5: Mechanical, Environmental, and Termination Constraints

- **Minimum size:** Standards set minimum conductor sizes for power and control circuits and for flexing applications, with exceptions for small signal cables. Typical panel practice uses 0.5 to 1.5 mm² (about 20 to 16 AWG) for control and I/O wiring and larger sizes for power.
- **Terminal capacity:** Every terminal specifies a conductor range (for example, 22 to 14 AWG for many removable PLC I/O connectors). Do not exceed the range, and do not place two conductors under one terminal point unless it is rated for that.
- **Flexing:** Use class 5 or class 6 conductors for movement. Static fine-strand wire is not a substitute for continuous-flex cable.
- **Environment:** Select insulation and jacket for temperature, oil, chemicals, UV, moisture, abrasion, and flame requirements.
- **Voltage rating:** Insulation voltage rating must meet or exceed the circuit voltage (for example, 300 V rating for 24 V to 120 V control is acceptable in many contexts, while 600 V is used when mixing with power circuits).

#### Step 6: Protective and Equipment Grounding Conductor Sizing

**Equipment grounding conductor (NEC 250.122-style, copper, based on OCPD rating):**

| OCPD Rating (A) | Minimum Copper EGC |
| --- | --- |
| 15 | 14 AWG |
| 20 | 12 AWG |
| 30 to 60 | 10 AWG |
| 100 | 8 AWG |
| 200 | 6 AWG |
| 300 | 4 AWG |
| 400 | 3 AWG |
| 500 | 2 AWG |
| 600 | 1 AWG |
| 800 | 1/0 AWG |

**Protective conductor (IEC 60204-1 / IEC 60364-5-54 style), where it is made of the same material as the phase conductor:**

| Phase Conductor Cross-Section $S$ (mm²) | Minimum PE Cross-Section |
| --- | --- |
| $S \leq 16$ | $S$ |
| $16 < S \leq 35$ | 16 |
| $S > 35$ | $S/2$ |

Functional (EMC) bonding straps and short, wide, low-inductance connections are a separate concern from safety-grounding conductor size. High-frequency bonding performance depends on conductor geometry (flat braid, short length) rather than ampere rating alone.

### Worked Examples

**Example 1: Three-Phase Motor Feeder**

A 15 hp, 460 V, three-phase motor has a code-table FLC of 21 A. The run is 150 ft one way. Terminals are rated 75 °C. Use copper THHN, three current-carrying conductors, 30 °C ambient, 3% maximum drop.

1. Required ampacity: $21 \times 1.25 = 26.25\ \text{A}$.
2. Ampacity check at 75 °C: 12 AWG gives 25 A, which is insufficient. 10 AWG gives 35 A, which is acceptable.
3. Voltage drop with 10 AWG ($R = 0.9989\ \Omega$/kft):

$$V_d = \sqrt{3} \times 21 \times 0.9989 \times 0.150 \approx 5.45\ \text{V}$$



$$V_d\% = \frac{5.45}{460} \times 100\% \approx 1.18\%$$

4. Result: **10 AWG** satisfies ampacity and voltage drop. The motor OCPD and overload settings are sized separately by the motor circuit rules.

**Example 2: Derating Inside a Hot Enclosure**

A 12 AWG THHN (90 °C) conductor sits in a bundle with 7 current-carrying conductors in an enclosure whose internal ambient is 50 °C. Terminals are rated 75 °C.

- Starting ampacity (90 °C column): 30 A
- Temperature factor (46 to 50 °C, 90 °C-rated): 0.82
- Bundling factor (7 to 9 conductors): 0.70

$$I_{allowed} = 30 \times 0.82 \times 0.70 \approx 17.2\ \text{A}$$

The 75 °C-column ampacity (25 A) is not the limiting value here, because the derated value (17.2 A) is lower. The 20 A small-conductor OCPD limit is also above the derated ampacity. A 20 A breaker would therefore not protect this conductor under these conditions. For continuous loads, the maximum load is about $17.2 / 1.25 \approx 13.8\ \text{A}$. Options include reducing bundle size, improving enclosure cooling, or increasing the conductor size.

**Example 3: 24 V DC Solenoid Valve Manifold**

A manifold draws 2 A at 24 V DC, 100 ft one way. Maximum allowed drop is 3% (0.72 V).

| AWG | Round-Trip Resistance | $V_d$ | Percent | Result |
| --- | --- | --- | --- | --- |
| 18 | 1.277 Ω | 2.55 V | 10.6% | Fail |
| 16 | 0.803 Ω | 1.61 V | 6.7% | Fail |
| 14 | 0.505 Ω | 1.01 V | 4.2% | Fail |
| 12 | 0.318 Ω | 0.64 V | 2.65% | Pass |

Ampacity alone would suggest 18 AWG, but voltage drop governs and requires **12 AWG** (or a closer power supply, or a higher distribution voltage). Resistance values used are at 20 °C. Conductors run warmer in service, and at 60 °C resistance is about 15.7% higher (using $\alpha = 0.00393$ per °C).

**Example 4: 4 to 20 mA Analog Loop Wiring Budget**

A 4 to 20 mA loop has a 24 V supply, a transmitter requiring at least 12 V at its terminals (device-specific, so check the datasheet), and a 250 Ω PLC input resistor.

- Voltage across the input resistor at 20 mA: $0.020 \times 250 = 5\ \text{V}$
- Voltage available for wire resistance: $24 - 12 - 5 = 7\ \text{V}$
- Maximum loop wire resistance: $7 / 0.020 = 350\ \Omega$
- Using 18 AWG (6.385 Ω/kft per conductor, 12.77 Ω/kft for the pair loop):

$$L_{max} = \frac{350}{12.77} \approx 27.4\ \text{kft}$$

Resistance rarely limits current-loop wire length in practice. Noise pickup, installation practices, and shield handling usually dominate. The real design factors are shielding, twisting, segregation from power, and grounding.

### Wire Sizing Calculator

The script below selects the smallest listed AWG size that satisfies both ampacity and voltage drop. It uses simplified tabulated values and is for illustration, not a substitute for the governing standard's full rules (derating, termination temperature, short-circuit, and protection requirements must be checked separately).

```python
import math

# (name, ohms per 1000 ft at 20 C, ampacity at 75 C in A)
# 18 and 16 AWG use small-conductor limits; verify against the adopted code edition.
WIRE = [
    ("18", 6.385, 7.0),
    ("16", 4.016, 10.0),
    ("14", 2.525, 20.0),
    ("12", 1.588, 25.0),
    ("10", 0.9989, 35.0),
    ("8", 0.6282, 50.0),
    ("6", 0.3951, 65.0),
    ("4", 0.2485, 85.0),
]

ALPHA = 0.00393  # copper temperature coefficient per degC


def size_wire(i_load, length_ft, v_nom, three_phase=False,
              max_drop_pct=3.0, continuous_factor=1.25, temp_c=20.0):
    i_req = i_load * continuous_factor
    k = math.sqrt(3) if three_phase else 2.0
    t_adj = 1 + ALPHA * (temp_c - 20.0)

    for name, r20, amp in WIRE:
        if amp < i_req:
            print(f"{name} AWG rejected: ampacity {amp:.1f} A < {i_req:.2f} A required")
            continue
        drop = k * i_load * r20 * t_adj * length_ft / 1000.0
        pct = 100.0 * drop / v_nom
        if pct > max_drop_pct:
            print(f"{name} AWG rejected: voltage drop {pct:.2f}% > {max_drop_pct:.2f}%")
            continue
        print(f"{name} AWG selected: ampacity {amp:.1f} A >= {i_req:.2f} A, "
              f"drop {drop:.3f} V ({pct:.2f}%)")
        return name

    print("No listed size satisfies the criteria")
    return None


print("--- 24 V DC manifold, 2 A, 100 ft ---")
size_wire(i_load=2.0, length_ft=100, v_nom=24.0)

print("--- 460 V three-phase motor, 21 A FLC, 150 ft ---")
size_wire(i_load=21.0, length_ft=150, v_nom=460.0, three_phase=True)
```

**Output**

```text
--- 24 V DC manifold, 2 A, 100 ft ---
18 AWG rejected: voltage drop 10.64% > 3.00%
16 AWG rejected: voltage drop 6.69% > 3.00%
14 AWG rejected: voltage drop 4.21% > 3.00%
12 AWG selected: ampacity 25.0 A >= 2.50 A, drop 0.635 V (2.65%)
--- 460 V three-phase motor, 21 A FLC, 150 ft ---
18 AWG rejected: ampacity 7.0 A < 26.25 A required
16 AWG rejected: ampacity 10.0 A < 26.25 A required
14 AWG rejected: ampacity 20.0 A < 26.25 A required
12 AWG rejected: ampacity 25.0 A < 26.25 A required
10 AWG selected: ampacity 35.0 A >= 26.25 A, drop 5.450 V (1.18%)
```

### Typical Wire Selection by Circuit Type

The sizes below are common industry practice, not code requirements. The governing standard, project specification, and device datasheets prevail.

| Circuit | Typical Conductor | Notes |
| --- | --- | --- |
| Incoming power / main feeder | THHN/XHHW-2, sized by ampacity and fault duty | Large conductors; use correct lugs and torque. |
| Motor and VFD output | THHN/XLPE, or shielded VFD cable | VFD output cable should be rated for the drive's high dv/dt; shielded cable reduces EMI. |
| 120 / 230 V AC control | 16 to 14 AWG (1.0 to 2.5 mm²), 600 V rated if mixed with power | Fuse the branch per conductor rating. |
| 24 V DC power distribution | 14 to 10 AWG, sized by load and drop | Voltage drop commonly governs. |
| 24 V DC discrete I/O (sensors, pilots) | 20 to 16 AWG (0.5 to 1.5 mm²) | Check I/O terminal range. |
| Safety circuits (E-stop, interlocks) | 18 to 16 AWG or larger, distinct color if required | Follow safety-system manual routing and separation guidance. |
| Analog signals (4 to 20 mA, 0 to 10 V) | 22 to 18 AWG shielded twisted pair | Separate from power, ground shield per practice. |
| RTD | 3-wire or 4-wire, 22 to 18 AWG shielded | Equal-gauge leads for lead-resistance compensation. |
| Thermocouple | Extension wire matched to the thermocouple type | Mixing copper wire into the thermocouple loop introduces errors. |
| Serial (RS-485, RS-232) | Shielded twisted pair, 22 to 24 AWG, characteristic impedance as specified (commonly about 120 Ω for RS-485) | Observe termination and maximum length per baud rate. |
| Industrial Ethernet | Cat5e/Cat6 shielded, PUR or PVC jacket, solid (fixed) or stranded (patch / flex) | Maximum permanent link length is 90 m plus patch cords (100 m channel), per TIA/ISO structured cabling practice. |
| Fieldbus (PROFIBUS, DeviceNet, CAN) | Specified bus cable, matching manufacturer and standard | Use only cable meeting the protocol specification. |
| Grounding and bonding | Green/yellow, sized per EGC/PE tables | Short runs, clean bare-metal contact. |

#### Thermocouple Extension Wire Color Codes (ANSI Convention)

| Type | Positive (+) | Negative (−) | Jacket |
| --- | --- | --- | --- |
| J | White | Red | Black |
| K | Yellow | Red | Yellow |
| T | Blue | Red | Blue |
| E | Purple | Red | Purple |
| N | Orange | Red | Orange |

IEC color codes differ from ANSI. Confirm the code used by the instruments and cable supplier.

### Shielded and Specialty Cable Basics

- **Twisted pair** reduces magnetic-field pickup and differential-mode noise.
- **Foil shield with drain wire** gives full coverage at lower flexibility. **Braided shield** has high flexibility and lower low-frequency transfer impedance but less than 100% coverage (commonly 65 to 95%).
- **Shield termination** practice depends on frequency and system design. A common approach for low-frequency analog signals is single-ended grounding at the controller end, while high-frequency and drive cables generally use 360° bonding at both ends. Follow the instrument and PLC vendor guidance [Inference: the optimal choice is installation-dependent].
- **Multi-pair cables** should have an overall shield and individually shielded pairs where crosstalk or different signal classes require it.
- **Cable ratings:** Industrial tray-rated, flame-rated, or oil-resistant cable types (for example, TC-ER, PLTC, or equivalents) are required in many installations outside the panel. Verify the allowed cable types for the installation location and standard.

### Terminations

#### Ferrules

Wire-end ferrules (crimped sleeves) protect fine strands, increase contact reliability, and are widely used on class 5 conductors in spring-clamp or screw terminals.

| Cross-Section (mm²) | Common Ferrule Color (DIN 46228 Style) |
| --- | --- |
| 0.5 | White |
| 0.75 | Grey |
| 1.0 | Red |
| 1.5 | Black |
| 2.5 | Blue |
| 4.0 | Grey |
| 6.0 | Yellow |
| 10 | Red |
| 16 | Blue |

Ferrule color coding varies between manufacturers and regions. The color is a convenience, not a substitute for reading the part marking. Use the correct crimp tool and profile for the ferrule type.

#### Termination Practice

- Strip to the length specified by the terminal. Excess exposed copper is a shock and short-circuit risk.
- Do not solder-tin stranded conductor ends that go into screw terminals. Solder cold-flows, and joints can loosen.
- Tighten to the manufacturer's torque value with a calibrated torque driver. Many manufacturers specify retorque or periodic inspection.
- Match the conductor to the terminal's rated range. Do not remove strands to fit.
- Apply a gentle pull test after termination.
- Label each conductor at both ends with its wire number or tag, consistent with the schematic.

### Installation Practices Affecting Wire Performance

- **Duct fill:** Wire duct manufacturers typically recommend filling to no more than about 40 to 50%, which leaves room for heat dissipation and future additions. Code raceway fill limits differ and apply to conduit and wireways.
- **Segregation:** Route power, control, and low-level signal wiring in separate ducts or bundles, and cross different groups at 90°. Typical segregation guidance is on the order of 100 to 300 mm between power and sensitive signal wiring, depending on voltage, current, and shielding. Confirm with the PLC vendor's installation guidance.
- **Bend radius:** Static installation commonly requires a radius of 4 to 6 times the cable outer diameter. Continuous-flex cables commonly require 7.5 to 15 times, depending on the manufacturer.
- **Strain relief:** Use cable glands or clamps at enclosure entries, and keep moving cable support away from terminals.
- **Heat:** Keep conductors away from heat sources such as power resistors, drive heatsinks, and transformers, and recompute derating if they cannot be separated.
- **Spares:** Add spare conductors in multi-core cables (typically 10 to 20% [Inference: project-specific]) to ease future changes.

### Verification and Testing

| Test | Purpose | Typical Practice |
| --- | --- | --- |
| Visual inspection | Confirm wire type, color, size, labels, and ferrule quality. | Compare against drawings and BOM. |
| Continuity | Confirm every conductor is connected end to end. | Point-to-point check against the wire list. |
| Protective conductor continuity | Confirm low-resistance fault path. | Test per IEC 60204-1 or equivalent. |
| Insulation resistance | Detect damaged insulation or contamination. | IEC 60204-1 commonly specifies a minimum of 1 MΩ at 500 V DC between power circuits and the protective circuit. Disconnect electronics such as PLC modules and drives first. |
| Voltage drop under load | Verify the design under real current. | Measure source voltage and load-terminal voltage at the load's operating current. |
| Thermal inspection | Find hot terminations and overloaded conductors. | Infrared scan under load. |

Do not apply insulation-resistance test voltages to PLC I/O, drives, or electronic equipment unless the manufacturer states that it is safe.

### Common Pitfalls

- Sizing only by ampacity and ignoring voltage drop on long 24 V DC runs
- Using the room ambient instead of the enclosure's internal ambient for derating
- Ignoring terminal temperature ratings when relying on a 90 °C wire ampacity
- Not counting bundled conductors in derating calculations
- Mixing wire color conventions, or using green/yellow for anything but protective conductors
- Running 24 V DC signal wires in the same duct bundle as motor or VFD output conductors
- Using solid or standard stranded wire in flexing applications
- Placing two conductors under a terminal not rated for it, or overloading the conductor range
- Using non-matching conductor material in thermocouple loops
- Using non-compliant cable for fieldbus or industrial Ethernet
- Skipping short-circuit withstand checks where the OCPD clears slowly
- Selecting AWM-type wire where the governing standard does not permit it
- Treating an AWG-to-mm² conversion as an ampacity equivalence

**Key Points**

- A conductor must satisfy ampacity, termination temperature, voltage drop, short-circuit withstand, mechanical, and environmental requirements. The most restrictive one governs.
- AWG is logarithmic (smaller number means a larger wire), and IEC systems use mm². Equivalent area does not imply equivalent ampacity.
- Derate for enclosure ambient temperature and bundling, and respect terminal temperature ratings.
- Voltage drop frequently governs low-voltage DC and long runs, so compute it with round-trip length.
- Protective conductor size depends on the OCPD rating (NEC) or phase conductor size (IEC).
- Match the wire type (stranded class, insulation, jacket, shield) to the circuit and environment, and follow color-code conventions.
- Terminate with ferrules where appropriate, use correct torque, and verify by testing.
- Code values, tables, and rules vary by edition and jurisdiction, and device datasheets can impose stricter limits.

**Conclusion**

Wire sizing in a PLC system combines electrical calculation with installation judgment. The reliable method is a repeatable procedure: define the load, apply the correct code factors, derate for real thermal conditions, check voltage drop and fault withstand, and confirm the result fits the terminals and the environment. Sensible wire types, consistent color coding, careful terminations, and verification testing then turn the calculated size into a dependable installation. Documenting every selection allows the design to be audited and maintained.

**Related Topics**

- Wire and cable routing, segregation, and wire duct layout
- Shielding, shield termination, and cable grounding for EMC
- Grounding and bonding systems (safety grounding, functional earth, equipotential bonding)
- Variable frequency drive cabling and motor lead practices
- Industrial Ethernet and fieldbus cabling (PROFINET, EtherNet/IP, PROFIBUS, Modbus)
- Overcurrent protection and conductor coordination (fuses, breakers, SCCR)
- Terminal blocks, connectors, and ferrule crimping
- Wire labeling, numbering, and identification standards
- 24 V DC power supply sizing and distribution
- Thermal management and enclosure ambient temperature calculation
- Analog signal wiring (thermocouples, RTDs, 4 to 20 mA loops)
- Insulation resistance and continuity testing procedures