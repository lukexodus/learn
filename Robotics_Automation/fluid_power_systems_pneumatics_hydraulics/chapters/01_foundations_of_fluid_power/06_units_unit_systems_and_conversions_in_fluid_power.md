## Units, Unit Systems, and Conversions in Fluid Power


### Overview of Unit Systems in Fluid Power Engineering

Fluid power engineering practice spans two principal unit systems: the **International System of Units (SI)**, used predominantly in Europe, Asia, and increasingly worldwide as the engineering standard, and the **U.S. Customary System (USCS)**, still widely used in North American industrial and mobile hydraulics/pneumatics practice. Fluency in converting between these systems is essential, since component datasheets, standards documents, and field equipment frequently mix conventions depending on manufacturer origin.

### Fundamental Quantities in Fluid Power

The core physical quantities relevant to fluid power calculations are pressure, force, flow rate, power, torque, and volume. Each has established units in both SI and USCS systems.

**Pressure**

$$P = \frac{F}{A}$$

| System | Unit | Symbol | Notes |
| --- | --- | --- | --- |
| SI | pascal | Pa | $1 \text{ Pa} = 1 \text{ N/m}^2$ (base SI unit; often too small for practical use alone) |
| SI (practical) | bar | bar | $1 \text{ bar} = 100{,}000 \text{ Pa} = 10^5 \text{ Pa}$; the most common practical SI pressure unit in fluid power |
| SI (practical) | kilopascal | kPa | $1 \text{ kPa} = 1{,}000 \text{ Pa}$ |
| SI (practical) | megapascal | MPa | $1 \text{ MPa} = 10^6 \text{ Pa} = 10 \text{ bar}$ |
| USCS | pounds per square inch | psi (lbf/in²) | The standard U.S. fluid power pressure unit |
| Other | atmosphere | atm | $1 \text{ atm} \approx 101{,}325 \text{ Pa} \approx 14.696 \text{ psi}$; used mainly as a reference/calibration point |

**Force**

| System | Unit | Symbol |
| --- | --- | --- |
| SI | newton | N |
| SI (large) | kilonewton | kN |
| USCS | pound-force | lbf |

**Flow Rate**

| System | Unit | Symbol | Notes |
| --- | --- | --- | --- |
| SI | liters per minute | L/min | Standard practical SI flow unit in hydraulics |
| SI | cubic meters per second | m³/s | SI base derived unit, used in fundamental calculations |
| USCS | gallons per minute | GPM (gal/min) | Standard U.S. hydraulic flow unit |
| Pneumatics | standard cubic feet per minute | SCFM | Normalized to standard temperature/pressure conditions; standard U.S. pneumatic flow unit |
| Pneumatics (SI) | normal liters per minute | Nl/min or standard m³/min | SI-normalized equivalent of SCFM |

**Power**

| System | Unit | Symbol |
| --- | --- | --- |
| SI | watt | W |
| SI (practical) | kilowatt | kW |
| USCS | horsepower | HP |

**Torque**

| System | Unit | Symbol |
| --- | --- | --- |
| SI | newton-meter | N·m |
| USCS | pound-foot / pound-inch | lb·ft / lb·in |

**Volume**

| System | Unit | Symbol |
| --- | --- | --- |
| SI | liter | L |
| SI | cubic meter | m³ |
| USCS | gallon (US) | gal |
| USCS | cubic inch | in³ |

### Key Conversion Factors

**Pressure**

- $1 \text{ psi} = 6{,}894.76 \text{ Pa} = 6.895 \text{ kPa} = 0.06895 \text{ bar}$
- $1 \text{ bar} = 14.5038 \text{ psi}$
- $1 \text{ MPa} = 10 \text{ bar} = 145.038 \text{ psi}$
- $1 \text{ atm} = 14.696 \text{ psi} = 1.01325 \text{ bar}$

**Force**

- $1 \text{ lbf} = 4.44822 \text{ N}$
- $1 \text{ N} = 0.224809 \text{ lbf}$

**Flow Rate**

- $1 \text{ GPM (US)} = 3.78541 \text{ L/min}$
- $1 \text{ L/min} = 0.264172 \text{ GPM (US)}$
- $1 \text{ m}^3/\text{s} = 60{,}000 \text{ L/min} = 15{,}850.3 \text{ GPM (US)}$
- $1 \text{ SCFM} \approx 28.3168 \text{ standard L/min}$ (exact conversion depends on the reference standard conditions used; ANSI/CAGI and ISO reference conditions differ slightly) [Inference: standard condition definitions (temperature, pressure, humidity reference) vary between standards bodies, so precise SCFM-to-Nl/min conversion requires confirming which reference standard applies to the specific datasheet]

**Power**

- $1 \text{ HP} = 745.7 \text{ W} = 0.7457 \text{ kW}$
- $1 \text{ kW} = 1.34102 \text{ HP}$

**Torque**

- $1 \text{ lb·ft} = 1.35582 \text{ N·m}$
- $1 \text{ N·m} = 0.737562 \text{ lb·ft}$

**Volume**

- $1 \text{ gal (US)} = 3.78541 \text{ L}$
- $1 \text{ in}^3 = 16.3871 \text{ cm}^3 = 0.0163871 \text{ L}$

### Derived Formulas and Their Unit Consistency

**Hydraulic Power**

$$\text{Power (kW)} = \frac{P \text{ (bar)} \times Q \text{ (L/min)}}{600}$$



$$\text{Power (HP)} = \frac{P \text{ (psi)} \times Q \text{ (GPM)}}{1{,}714}$$

These two formulas are the most commonly used field equations for hydraulic power calculation in SI and USCS units respectively; the constants (600 and 1,714) absorb the necessary unit conversions so that pressure and flow can be entered directly in their practical field units.

**Cylinder Force**

$$F = P \times A$$

Care must be taken that $P$ and $A$ use consistent units before applying this formula — e.g., $P$ in psi with $A$ in in² yields $F$ directly in lbf; $P$ in bar (i.e., in units of $10^5$ Pa) with $A$ in cm² requires a conversion factor, since $1 \text{ bar} = 10 \text{ N/cm}^2$, giving $F \text{ (N)} = P \text{ (bar)} \times A \text{ (cm}^2) \times 10$.

**Cylinder Speed from Flow Rate**

$$v = \frac{Q}{A}$$

With $Q$ in L/min and $A$ in cm², a practical form is:

$$v \text{ (m/min)} = \frac{Q \text{ (L/min)} \times 1{,}000}{A \text{ (cm}^2)}$$

since $1 \text{ L} = 1{,}000 \text{ cm}^3$ and $\text{cm}^3 / \text{cm}^2 = \text{cm}$, requiring a further division by 100 to express the result in meters.

### Worked Conversion Examples

**Example 1 — Pressure Conversion**

Convert a hydraulic system rated at 210 bar to psi:

$$210 \text{ bar} \times 14.5038 \frac{\text{psi}}{\text{bar}} = 3{,}045.8 \text{ psi}$$

**Example 2 — Flow Rate Conversion**

A pump is rated at 25 GPM; express this in L/min:

$$25 \text{ GPM} \times 3.78541 \frac{\text{L/min}}{\text{GPM}} = 94.64 \text{ L/min}$$

**Example 3 — Hydraulic Power Calculation (SI)**

A pump delivers 60 L/min at 180 bar:

$$\text{Power (kW)} = \frac{180 \times 60}{600} = 18 \text{ kW}$$

**Example 4 — Hydraulic Power Calculation (USCS), same system converted**

Using the equivalent USCS values (180 bar ≈ 2,610.7 psi; 60 L/min ≈ 15.85 GPM):

$$\text{Power (HP)} = \frac{2{,}610.7 \times 15.85}{1{,}714} \approx 24.14 \text{ HP}$$

Cross-checking: $18 \text{ kW} \times 1.34102 = 24.14 \text{ HP}$ — confirming consistency between the two calculation paths.

### Unit System Relationships (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" font-family="Arial, sans-serif">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">SI vs. USCS Fluid Power Units (svg_diagram)</text>
<rect x="40" y="55" width="330" height="220" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="1.5" />
<text x="205" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a3a5c">SI System</text>
<text x="60" y="105" font-size="12" fill="#1a1a1a">Pressure: bar, kPa, MPa</text>
<text x="60" y="128" font-size="12" fill="#1a1a1a">Force: N, kN</text>
<text x="60" y="151" font-size="12" fill="#1a1a1a">Flow: L/min, m³/s</text>
<text x="60" y="174" font-size="12" fill="#1a1a1a">Power: W, kW</text>
<text x="60" y="197" font-size="12" fill="#1a1a1a">Torque: N·m</text>
<text x="60" y="220" font-size="12" fill="#1a1a1a">Volume: L, m³</text>
<text x="60" y="248" font-size="11" font-style="italic" fill="#555">Used in: Europe, Asia, global standards</text>
<rect x="390" y="55" width="330" height="220" rx="8" fill="#fdf3e6" stroke="#cc9a3b" stroke-width="1.5" />
<text x="555" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#5c4a1a">USCS System</text>
<text x="410" y="105" font-size="12" fill="#1a1a1a">Pressure: psi</text>
<text x="410" y="128" font-size="12" fill="#1a1a1a">Force: lbf</text>
<text x="410" y="151" font-size="12" fill="#1a1a1a">Flow: GPM, SCFM</text>
<text x="410" y="174" font-size="12" fill="#1a1a1a">Power: HP</text>
<text x="410" y="197" font-size="12" fill="#1a1a1a">Torque: lb·ft, lb·in</text>
<text x="410" y="220" font-size="12" fill="#1a1a1a">Volume: gal, in³</text>
<text x="410" y="248" font-size="11" font-style="italic" fill="#555">Used in: North America (industrial/mobile)</text>
<line x1="370" y1="165" x2="390" y2="165" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="390" y1="180" x2="370" y2="180" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
</svg>

### Conversion Workflow

```mermaid
flowchart TD
    A[Identify source unit<br/>from datasheet/spec] --> B{Target unit system?}
    B -->|SI| C[Apply SI conversion factor]
    B -->|USCS| D[Apply USCS conversion factor]
    C --> E[Verify dimensional consistency<br/>before substituting into formula]
    D --> E
    E --> F[Cross-check result<br/>via alternate unit path if possible]
```

### Key Points

- Fluid power practice requires fluency in both SI (bar, L/min, kW, N·m) and USCS (psi, GPM, HP, lb·ft) unit systems, since equipment and documentation from different manufacturing regions mix conventions.
- The most frequently needed conversions are pressure (bar ↔ psi), flow rate (L/min ↔ GPM), and power (kW ↔ HP); memorizing the core factors (1 bar ≈ 14.5 psi; 1 GPM ≈ 3.785 L/min; 1 kW ≈ 1.341 HP) covers the majority of field calculations.
- Practical power formulas (kW = P·Q/600 for SI; HP = P·Q/1,714 for USCS) embed the necessary unit-conversion constants directly, allowing pressure and flow to be entered in common field units without separate conversion steps.
- Pneumatic flow rate (SCFM, normal L/min) requires additional care because it is normalized to a reference temperature and pressure condition, and different standards bodies (ANSI/CAGI vs. ISO) define slightly different reference conditions.
- Always verify unit consistency before substituting values into a formula (e.g., matching bar with cm² requires an explicit factor-of-10 conversion to yield force in newtons), and cross-check results via an alternate calculation path where practical.

**Next Steps**

- Pascal's Law derivation and force-multiplication worked problems
- ISO standard reference conditions for pneumatic flow rate normalization (SCFM vs. Nl/min)
- Hydraulic cylinder force and speed calculations across bore/rod configurations
- Pump and motor displacement units (cm³/rev, in³/rev) and volumetric efficiency calculations
- Dimensional analysis techniques for verifying fluid power formula derivations