## Water Potential


### Overview

**Water potential** ($\Psi_w$) is a measure of the potential energy of water per unit volume, relative to pure free water at standard conditions (atmospheric pressure, same temperature, at the same height). It predicts the direction of passive water movement: water moves spontaneously from regions of **higher** (less negative) water potential to regions of **lower** (more negative) water potential.

Water potential is the central quantity for understanding water uptake by roots, water movement through the xylem, cell turgor, stomatal behavior, and plant responses to drought and salinity.

**Key Points**

- Water potential is expressed in **pressure units**: megapascals (MPa), where 1 MPa = 10 bar = 10 atm (approximately 9.87 atm).
- Pure water at standard conditions and atmospheric pressure has $\Psi_w = 0$ MPa by definition. Most plant water potentials are **negative**.
- Water flows down a water potential gradient, from higher to lower $\Psi_w$.
- The main components are **solute (osmotic) potential** $\Psi_s$, **pressure potential** $\Psi_p$, and **gravitational potential** $\Psi_g$. In some contexts a **matric potential** $\Psi_m$ is also included.
- Typical values and sign conventions are standard, but measured values vary with species, tissue, time of day, and environment.

### Thermodynamic Basis

Water potential derives from the **chemical potential of water**, $\mu_w$:

$$\Psi_w = \frac{\mu_w - \mu_w^{0}}{\bar{V}_w}$$

where $\mu_w^{0}$ is the chemical potential of pure water at standard reference conditions and $\bar{V}_w$ is the partial molar volume of water (about $1.8 \times 10^{-5}\ \text{m}^3\,\text{mol}^{-1}$). Dividing energy per mole by volume per mole yields energy per volume, which is equivalent to pressure (J m⁻³ = Pa).

- Water potential is a **free-energy-based** quantity. It is a measure of the capacity of water to do work, not a rate of flow.
- A difference in $\Psi_w$ between two points gives the **driving force** for passive movement. The speed of movement also depends on the **resistance** or **conductance** of the pathway.

### Components of Water Potential

The total water potential is commonly written as a sum of components:

$$\Psi_w = \Psi_s + \Psi_p + \Psi_g \; (+\;\Psi_m)$$

| Component | Symbol | Cause | Typical sign |
| --- | --- | --- | --- |
| Solute (osmotic) potential | $\Psi_s$ | Dissolved solutes reduce the free energy of water | Always $\le 0$ |
| Pressure potential | $\Psi_p$ | Hydrostatic pressure (positive turgor or negative xylem tension) | Positive in turgid cells; negative in xylem under tension |
| Gravitational potential | $\Psi_g$ | Height above a reference level | Positive with height; relevant for tall trees |
| Matric potential | $\Psi_m$ | Adhesion and capillarity of water to surfaces (cell walls, soil particles) | $\le 0$ |

**Solute Potential ($\Psi_s$)**

Solutes lower water potential because they reduce the free energy of water molecules. For dilute ideal solutions, solute potential is described by the **van't Hoff equation**:

$$\Psi_s = -\,i\,C\,R\,T$$

where:

- $i$ = ionization constant (1 for sucrose; about 2 for NaCl in dilute solution)
- $C$ = molar concentration of solute (mol L⁻¹)
- $R$ = gas constant ($0.00831\ \text{L}\,\text{MPa}\,\text{mol}^{-1}\,\text{K}^{-1}$)
- $T$ = temperature (K)

At 25 °C (298 K), the product $RT \approx 2.48\ \text{L MPa mol}^{-1}$. A 1 M solution of a non-dissociating solute therefore has $\Psi_s \approx -2.48$ MPa. The van't Hoff equation is an approximation that becomes less accurate at high concentrations and for solutes that deviate from ideal behavior.

**Pressure Potential ($\Psi_p$)**

- In a turgid plant cell, the rigid cell wall pushes back against the expanding protoplast, producing **positive turgor pressure** (commonly about 0.3 to 1.0 MPa in many cells, though values vary).
- In the xylem of a transpiring plant, the water column is under **tension**, so $\Psi_p$ is **negative**.
- In a flaccid cell, $\Psi_p \approx 0$.
- Plasmolysed cells may show slightly negative or near-zero $\Psi_p$ depending on the conditions.

**Gravitational Potential ($\Psi_g$)**

$$\Psi_g = \rho_w\, g\, h$$

where $\rho_w$ is the density of water ($\approx 1000\ \text{kg m}^{-3}$), $g$ is gravitational acceleration ($9.8\ \text{m s}^{-2}$), and $h$ is the height above the reference level.

- Each metre of height adds about **0.0098 MPa** (roughly 0.01 MPa).
- For a 100 m tree, the gravitational contribution is about 0.98 MPa, which is significant for tall trees.
- For small cells and short plants, $\Psi_g$ is negligible and is usually omitted.

**Matric Potential ($\Psi_m$)**

- Matric potential results from the binding of water to hydrophilic surfaces, such as cell wall polymers, colloids, and soil particles.
- In **dry seeds**, **soil**, and **cell walls**, $\Psi_m$ can be very important.
- In well-hydrated plant cells, matric effects are often included within $\Psi_s$ and $\Psi_p$ and treated as small, so many textbooks omit $\Psi_m$ for living cells.

### Units and Conversions

| Unit | Equivalent to 1 MPa |
| --- | --- |
| Pascal (Pa) | $10^6$ Pa |
| Bar | 10 bar |
| Atmosphere (atm) | About 9.87 atm |
| kPa | 1000 kPa |
| mm Hg | About 7500 mm Hg |
| psi | About 145 psi |

Older textbooks may use bars and refer to "diffusion pressure deficit" or "suction pressure". Modern plant physiology uses $\Psi_w$ in MPa.

### Reference Values

| System | Approximate $\Psi_w$ (MPa) | Notes |
| --- | --- | --- |
| Pure water | 0 | Reference |
| Well-watered, turgid leaf cell | About $-0.2$ to $-1.0$ | Depends on species and conditions |
| Leaf of a transpiring plant (midday) | About $-1$ to $-3$ | Wide variation; many crops are stressed beyond about $-1.5$ |
| Xylem sap during active transpiration | About $-0.5$ to $-3$ or lower | Under tension |
| Moist soil (field capacity) | About $-0.01$ to $-0.03$ | Approximate |
| Permanent wilting point (conventional) | About $-1.5$ | Conventional value; actual wilting depends on species |
| Dry air (50% relative humidity, 25 °C) | About $-95$ | Strongly negative |
| Seawater | About $-2.5$ | Mostly solute potential |
| Desert xerophyte leaf | May reach below $-5$ or even lower | Species-specific [Inference: extreme values are uncommon and depend on measurement conditions] |

### Water Potential in Plant Cells

**The Turgid, Flaccid, and Plasmolysed States**

For a typical plant cell without gravitational contribution:

$$\Psi_{cell} = \Psi_s + \Psi_p$$

| State | $\Psi_p$ | Relationship | Notes |
| --- | --- | --- | --- |
| Fully turgid | $\Psi_p = |\Psi_s|$ | $\Psi_{cell} = 0$ | Maximal turgor; no net water uptake from pure water |
| Turgid (partial) | $\Psi_p > 0$ | $\Psi_{cell} < 0$ | Typical hydrated state |
| Incipient plasmolysis | $\Psi_p = 0$ | $\Psi_{cell} = \Psi_s$ | Protoplast just begins to pull away from wall |
| Flaccid | $\Psi_p \approx 0$ | $\Psi_{cell} \approx \Psi_s$ | Limp cell; wilting at tissue level |
| Plasmolysed | $\Psi_p \le 0$ | $\Psi_{cell}$ dominated by $\Psi_s$ | Protoplast shrunk away from wall in hypertonic solution |

**Worked Example: Cell Placed in a Solution**

A flaccid cell with $\Psi_s = -0.8$ MPa and $\Psi_p = 0$ is placed in pure water ($\Psi_w = 0$).

- $\Psi_{cell} = -0.8 + 0 = -0.8$ MPa.
- Water enters the cell because $0 > -0.8$.
- As water enters, the protoplast swells, $\Psi_p$ increases, and $\Psi_s$ becomes slightly less negative because of dilution.
- Net water entry stops when $\Psi_{cell} = 0$. If $\Psi_s$ at that point is about $-0.7$ MPa, then $\Psi_p \approx +0.7$ MPa.

**Water Movement Between Adjacent Cells**

| Cell | $\Psi_s$ (MPa) | $\Psi_p$ (MPa) | $\Psi_w$ (MPa) |
| --- | --- | --- | --- |
| A | $-0.9$ | $0.4$ | $-0.5$ |
| B | $-1.2$ | $0.3$ | $-0.9$ |

Water moves from A (higher $\Psi_w$, $-0.5$) to B (lower $\Psi_w$, $-0.9$), even though A has a higher (positive) turgor. The relevant quantity is the total $\Psi_w$, not any single component.

```mermaid
flowchart LR
    A["Cell A: Psi_w = -0.5 MPa"] -- "Water flows down gradient" --> B["Cell B: Psi_w = -0.9 MPa"]
    A -.-> C["Psi_s = -0.9, Psi_p = +0.4"]
    B -.-> D["Psi_s = -1.2, Psi_p = +0.3"]
```

### The Höfler Diagram

A **Höfler diagram** plots $\Psi_w$, $\Psi_s$, and $\Psi_p$ as functions of relative water content (RWC) or cell volume.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 460" width="700" height="460" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Höfler diagram of a plant cell (svg_diagram)</title>
<rect width="700" height="460" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-weight="bold" fill="#222222">Höfler diagram (svg_diagram)</text>
<line x1="90" y1="50" x2="90" y2="390" stroke="#222222" stroke-width="1.5" />
<line x1="90" y1="230" x2="620" y2="230" stroke="#222222" stroke-width="1.5" />
<text x="30" y="224" fill="#222222">0</text>
<text x="40" y="96" fill="#222222">+1.0</text>
<text x="40" y="360" fill="#222222">-1.0</text>
<text x="46" y="296" fill="#222222">-0.5</text>
<text x="46" y="164" fill="#222222">+0.5</text>
<line x1="86" y1="100" x2="94" y2="100" stroke="#222222" />
<line x1="86" y1="165" x2="94" y2="165" stroke="#222222" />
<line x1="86" y1="295" x2="94" y2="295" stroke="#222222" />
<line x1="86" y1="360" x2="94" y2="360" stroke="#222222" />
<text x="30" y="60" fill="#222222" font-size="12">MPa</text>
<polyline points="150,360 250,330 350,295 450,260 560,230" fill="none" stroke="#1565c0" stroke-width="3" />
<text x="574" y="248" fill="#1565c0">Psi_s (solute)</text>
<polyline points="150,230 290,230 350,200 450,155 560,100" fill="none" stroke="#2e7d32" stroke-width="3" />
<text x="566" y="96" fill="#2e7d32">Psi_p (pressure)</text>
<polyline points="150,360 290,330 350,295 450,255 560,230" fill="none" stroke="#c62828" stroke-width="3" stroke-dasharray="6,4" />
<text x="150" y="380" fill="#c62828" font-size="12">Psi_w (total)</text>
<line x1="150" y1="390" x2="150" y2="396" stroke="#222222" />
<line x1="560" y1="390" x2="560" y2="396" stroke="#222222" />
<text x="150" y="412" text-anchor="middle" fill="#222222">Low RWC</text>
<text x="560" y="412" text-anchor="middle" fill="#222222">Full turgor</text>
<text x="350" y="440" text-anchor="middle" fill="#222222">Relative water content (schematic only; curves are illustrative)</text>
</svg>

- As the cell loses water, $\Psi_s$ becomes more negative (solutes concentrate) and $\Psi_p$ drops toward zero.
- At the **turgor loss point** (also called the incipient plasmolysis point), $\Psi_p = 0$ and $\Psi_w = \Psi_s$.
- Below the turgor loss point, $\Psi_w$ is determined almost entirely by $\Psi_s$.
- The slope of the $\Psi_p$ curve is related to the **bulk modulus of elasticity** ($\varepsilon$) of the cell wall:

$$\varepsilon = V\,\frac{d\Psi_p}{dV}$$

A larger $\varepsilon$ indicates a stiffer wall, meaning that turgor changes more for a given change in volume.

### Water Potential in the Soil–Plant–Atmosphere Continuum

Water moves along the **soil–plant–atmosphere continuum (SPAC)** as a continuous liquid pathway, driven by a gradient in $\Psi_w$:

| Location | Approximate $\Psi_w$ (MPa) |
| --- | --- |
| Soil (moist) | About $-0.1$ |
| Root surface / root xylem | About $-0.3$ to $-0.6$ |
| Stem xylem | About $-0.6$ to $-1.0$ |
| Leaf xylem | About $-1.0$ to $-1.5$ |
| Leaf mesophyll cells | About $-1.5$ to $-2.0$ |
| Air inside leaf (near saturation) | Close to mesophyll value |
| Atmosphere (50% RH) | About $-95$ |

These values are illustrative and vary widely with species, soil moisture, and weather.

```mermaid
flowchart TD
    A["Atmosphere: very negative Psi_w"] --> B["Leaf air spaces"]
    B --> C["Mesophyll cell walls (evaporation)"]
    C --> D["Leaf xylem (tension)"]
    D --> E["Stem xylem"]
    E --> F["Root xylem"]
    F --> G["Root cortex and epidermis"]
    G --> H["Soil water: Psi_w near 0 to -1.5 MPa"]
    H -. "Water flow direction is upward, from higher to lower Psi_w" .-> A
```

**Relative Humidity and Atmospheric Water Potential**

The water potential of air is related to relative humidity ($RH$) by:

$$\Psi_{air} = \frac{R\,T}{\bar{V}_w}\,\ln\!\left(\frac{RH}{100}\right)$$

For $T = 298$ K, $R = 8.314\ \text{J mol}^{-1}\text{K}^{-1}$, and $\bar{V}_w = 1.8\times10^{-5}\ \text{m}^3\text{mol}^{-1}$:

$$\frac{RT}{\bar{V}_w} \approx 137.7\ \text{MPa}$$

Therefore, at 50% RH, $\Psi_{air} \approx 137.7 \times \ln(0.5) \approx -95.4$ MPa. This huge gradient between leaf and air is the main driver of transpiration.

**Example: Water Potential of Air**

```python
import math

R = 8.314          # J mol^-1 K^-1
T = 298.15         # K
Vw = 1.8e-5        # m^3 mol^-1

for rh in [100, 99, 95, 90, 70, 50, 20]:
    psi_pa = (R * T / Vw) * math.log(rh / 100)
    psi_mpa = psi_pa / 1e6
    print(f"RH={rh:>3}% -> Psi_air = {psi_mpa:8.1f} MPa")
```

**Output**

```plaintext
RH=100% -> Psi_air =      0.0 MPa
RH= 99% -> Psi_air =     -1.4 MPa
RH= 95% -> Psi_air =     -7.1 MPa
RH= 90% -> Psi_air =    -14.5 MPa
RH= 70% -> Psi_air =    -49.1 MPa
RH= 50% -> Psi_air =    -95.4 MPa
RH= 20% -> Psi_air =   -221.6 MPa
```

Even a small drop below saturation produces a strongly negative water potential, so air is nearly always a very strong sink for water compared with plant tissue.

### Water Potential in the Xylem: The Cohesion-Tension Mechanism

- Evaporation from mesophyll cell walls creates menisci in tiny wall pores. Surface tension at these menisci produces a **negative pressure** that pulls on the water column.
- Cohesion between water molecules (hydrogen bonding) and adhesion to xylem walls transmit this tension down the continuous water column to the roots.
- The capillary rise or tension supported by a meniscus of radius $r$ follows the **Young–Laplace relation**:

$$\Delta P = \frac{2\,\gamma\,\cos\theta}{r}$$

where $\gamma$ is the surface tension of water (about $0.072\ \text{N m}^{-1}$ at 25 °C) and $\theta$ is the contact angle (near 0° for water on wettable cell walls).

- For $r = 0.1\ \mu\text{m}$, $\Delta P \approx 2(0.072)/(1\times10^{-7}) \approx 1.44\times10^{6}$ Pa, or about 1.4 MPa, which is of the order of tensions seen in transpiring plants.
- Water under tension is in a **metastable** state. Air entering a conduit can cause **cavitation** and **embolism**, which reduces hydraulic conductance.

### Water Potential of Soil

Soil water potential is usually dominated by **matric** and **osmotic** components:

$$\Psi_{soil} = \Psi_m + \Psi_s + \Psi_g$$

- **Matric potential** arises from adhesion of water to soil particles and capillarity in pores. It becomes very negative in dry soil as water is held in progressively smaller pores and thin films.
- **Osmotic potential** matters most in **saline soils**, where dissolved salts lower $\Psi_s$ and reduce water availability to roots.
- Capillary relations indicate that finer-textured soils (clays) hold water more tightly and can retain more water at a given suction than coarse soils (sands).

| Soil water status | Approximate $\Psi_{soil}$ (MPa) |
| --- | --- |
| Saturated | About 0 |
| Field capacity | About $-0.01$ to $-0.03$ |
| Permanent wilting point (conventional) | About $-1.5$ |
| Air-dry soil | Below $-50$ or even more negative |

The **permanent wilting point** is a convention. The actual soil water potential at which a plant wilts irreversibly differs among species, and some drought-adapted plants extract water well below $-1.5$ MPa.

### Water Flow Along a Gradient: Flux and Conductance

Bulk flow along the SPAC can be described by an Ohm's law analogy:

$$J = \frac{\Psi_{soil} - \Psi_{leaf}}{R_{total}} = L\,(\Psi_{soil} - \Psi_{leaf})$$

where $J$ is water flux, $R_{total}$ is the total hydraulic resistance, and $L = 1/R_{total}$ is the hydraulic conductance.

- Resistance is distributed along the pathway: soil, root cortex, endodermis, xylem, leaf, and stomata.
- Water flow across a membrane is described by:

$$J_v = L_p\,\left[(P_o - P_i) - \sigma\,(\pi_o - \pi_i)\right]$$

where $L_p$ is hydraulic conductivity, $\sigma$ is the reflection coefficient (0 for a fully permeable solute, 1 for a perfectly selective membrane), $P$ is hydrostatic pressure, and $\pi$ is osmotic pressure. This Starling-type equation lets the model handle membranes that are not perfectly selective.

- **Aquaporins** (membrane water channels such as plasma membrane intrinsic proteins, PIPs, and tonoplast intrinsic proteins, TIPs) increase membrane water permeability and can be regulated, which changes $L_p$ without changing the driving force.

### Measurement Techniques

| Method | Principle | Typical use |
| --- | --- | --- |
| **Pressure chamber (Scholander bomb)** | A cut leaf or shoot is sealed in a chamber with the cut end outside. Pressure is applied until xylem sap just appears at the cut surface. The balancing pressure approximates the negative of the xylem water potential. | Leaf or stem $\Psi_w$ in the field |
| **Psychrometry (thermocouple psychrometer)** | Measures the relative humidity in equilibrium with the sample, which is converted to $\Psi_w$ | Leaf, soil, and solution $\Psi_w$ |
| **Dewpoint potentiometer** | Detects dew point of vapor in equilibrium with a sample | Laboratory measurements of $\Psi_w$ and $\Psi_s$ |
| **Osmometer (vapor pressure or freezing point)** | Determines osmolality of expressed sap, which is used to estimate $\Psi_s$ | Osmotic potential |
| **Pressure probe** | A micro-capillary is inserted into a cell to measure turgor directly | Cell-level $\Psi_p$ |
| **Tensiometer** | Water-filled porous cup measures soil matric potential | Soil moisture in moist soils (limited to roughly 0 to $-0.08$ MPa) |
| **Gypsum blocks and psychrometers** | Electrical resistance or humidity sensors | Wider soil ranges |
| **Pressure–volume (P–V) curves** | Repeated measurement of $\Psi_w$ and water loss during dehydration | Determine $\Psi_s$ at full turgor, turgor loss point, and elastic modulus |
| **Gravimetric or plasmolytic method** | Immerse tissue in solutions of known $\Psi_s$ and identify the solution with no net volume change | Estimating tissue $\Psi_w$ |

**Pressure Chamber Interpretation**

The balancing pressure $P_b$ applied to a transpiring leaf equals the magnitude of xylem tension (the xylem sap is under negative pressure). If the chamber reads 1.2 MPa at balance, then $\Psi_{xylem} \approx -1.2$ MPa. Interpretation assumes that the xylem sap's own osmotic potential is small relative to the tension.

**Chardakov or Plasmolytic Test (Tissue Water Potential)**

1. Prepare a series of sucrose solutions of known molarity.
2. Place equal pieces of tissue (such as potato cylinders) into each solution.
3. After equilibration, measure mass or length change.
4. The concentration at which no change occurs is isotonic with the tissue. Calculate $\Psi_s$ of that solution using the van't Hoff equation. At that point, the tissue's $\Psi_w$ is approximately equal to the solution's $\Psi_s$.

**Example: Estimating Tissue Water Potential from a Potato Experiment**

```python
R = 0.00831   # L MPa mol^-1 K^-1
T = 293.15    # K (20 C)
i = 1         # sucrose does not ionize

conc = [0.0, 0.1, 0.2, 0.3, 0.4, 0.5]          # mol/L sucrose
mass_change_pct = [12.0, 7.0, 2.5, -1.0, -5.5, -9.0]  # % change in mass

# find the isotonic concentration by linear interpolation of the sign change
for k in range(len(conc) - 1):
    y1, y2 = mass_change_pct[k], mass_change_pct[k + 1]
    if y1 > 0 and y2 < 0:
        x1, x2 = conc[k], conc[k + 1]
        c_iso = x1 + (0 - y1) * (x2 - x1) / (y2 - y1)
        break

psi_s = -i * c_iso * R * T
print(f"Isotonic concentration = {c_iso:.3f} M")
print(f"Tissue Psi_w approx = {psi_s:.3f} MPa")
```

**Output**

```plaintext
Isotonic concentration = 0.271 M
Tissue Psi_w approx = -0.660 MPa
```

This estimate treats sucrose as an ideal solute and ignores the effect of sucrose on the tissue, so it is approximate. The method estimates $\Psi_w$ of the tissue because at isotonic equilibrium there is no net water movement and the solution has $\Psi_p = 0$.

### Pressure–Volume Curve Analysis

A **P–V curve** is obtained by progressively dehydrating a leaf while measuring $\Psi_w$ and the cumulative water loss.

1. Measure the fresh mass of a fully hydrated leaf and its initial $\Psi_w$.
2. Allow the leaf to lose water in steps, weighing and measuring $\Psi_w$ each time.
3. Plot $-1/\Psi_w$ against the cumulative water lost (or against RWC).
4. The plot has a curved portion (where turgor is positive) followed by a linear portion (where $\Psi_p = 0$).
5. Extrapolating the linear portion gives $\Psi_s$ at full turgor, and the point where the line departs from the curve gives the **turgor loss point**.

**Parameters Derived from P–V Curves**

| Parameter | Meaning |
| --- | --- |
| $\Psi_{s}^{100}$ | Osmotic potential at full turgor |
| $\Psi_{tlp}$ | Water potential at turgor loss point |
| RWC at turgor loss | Relative water content at turgor loss |
| $\varepsilon$ | Bulk modulus of elasticity |
| Apoplastic fraction | Fraction of tissue water that is in cell walls and not osmotically active |

Species adapted to dry environments often have a **more negative** $\Psi_{tlp}$, so they maintain turgor at lower water potentials. This trait is commonly used as an indicator of drought tolerance [Inference: the strength of the correlation with field performance varies among studies].

### Osmotic Adjustment and Drought Responses

- **Osmotic adjustment** is the active accumulation of solutes (such as proline, glycine betaine, sugars, polyols, and inorganic ions) in response to water deficit. It lowers $\Psi_s$, which lets cells maintain turgor ($\Psi_p$) at a lower $\Psi_w$.
- **Abscisic acid (ABA)** accumulates under water deficit and signals stomatal closure, which reduces water loss.
- **Stomatal control:** stomatal closure reduces transpiration, which raises leaf $\Psi_w$ but also reduces CO₂ uptake.
- **Root–shoot adjustments:** growth is often redirected toward root growth under drought, and leaf expansion is reduced.
- **Cavitation avoidance and repair:** species differ in xylem vulnerability to embolism.
- **Isohydric and anisohydric behavior:** isohydric plants close stomata to keep leaf $\Psi_w$ relatively constant, whereas anisohydric plants allow leaf $\Psi_w$ to fall more and keep stomata open longer. The classification is a continuum, and some authors question its usefulness [Inference: the strict dichotomy is debated].

### Water Potential and Plant Growth

- Cell expansion requires turgor above a threshold, as in the **Lockhart equation**:

$$\frac{1}{V}\frac{dV}{dt} = \phi\,(\Psi_p - Y)$$

where $\phi$ is wall extensibility and $Y$ is the yield threshold. Growth is therefore among the first processes to decline under water stress.

- Even a small drop in $\Psi_p$ can slow leaf expansion, and growth often slows before photosynthesis declines noticeably.
- **Guttation** and **root pressure** occur when soil $\Psi_w$ is high and transpiration is low. The root generates positive pressure by accumulating solutes in the xylem, which draws water in by osmosis.

### Practical Calculations

**Example: Cell Water Potential and Direction of Flow**

```python
def cell_psi(psi_s, psi_p):
    return psi_s + psi_p

cells = {
    "Root cortex": (-0.60, 0.20),
    "Root xylem": (-0.55, -0.10),
    "Leaf mesophyll": (-1.20, 0.30),
}

for name, (ps, pp) in cells.items():
    print(f"{name}: Psi_w = {cell_psi(ps, pp):.2f} MPa")

order = sorted(cells, key=lambda k: cell_psi(*cells[k]), reverse=True)
print("Flow direction (high to low):", " -> ".join(order))
```

**Output**

```plaintext
Root cortex: Psi_w = -0.40 MPa
Root xylem: Psi_w = -0.65 MPa
Leaf mesophyll: Psi_w = -0.90 MPa
Flow direction (high to low): Root cortex -> Root xylem -> Leaf mesophyll
```

The ordering follows $\Psi_w$, not turgor or solute potential alone.

**Example: Total Water Potential for a Tall Tree**

A leaf at the top of a 50 m tree must overcome gravity in addition to friction:

$$\Psi_g = 0.0098\ \text{MPa m}^{-1} \times 50\ \text{m} \approx 0.49\ \text{MPa}$$

If the soil water potential is $-0.2$ MPa, then at minimum the leaf must reach about $-0.2 - 0.49 = -0.69$ MPa just to hold the column against gravity, before accounting for any flow-driven friction losses.

### Common Applications

- **Irrigation scheduling:** pressure chamber readings of stem or leaf water potential are used in orchards and vineyards to time irrigation.
- **Drought tolerance screening:** turgor loss point and osmotic adjustment are measured to compare genotypes.
- **Seed physiology:** priming and germination depend on matric and osmotic potentials of the seed environment. Osmotic agents like polyethylene glycol (PEG) are used to impose controlled water potentials in experiments.
- **Salinity management:** soil salinity lowers $\Psi_s$ and limits water availability even when the soil appears wet.
- **Food science and postharvest biology:** the water activity of produce relates directly to water potential through $a_w = e^{\Psi \bar{V}_w / RT}$.

### Laboratory Methods

**Potato Core Osmosis Experiment**

1. Cut uniform potato cylinders and record initial mass.
2. Place cylinders in sucrose or NaCl solutions of different concentrations (including distilled water).
3. Leave for 30 to 60 minutes at constant temperature.
4. Blot gently, reweigh, and calculate percent mass change.
5. Plot percent mass change versus concentration and find the isotonic concentration where the change is zero.

**Plasmolysis Observation**

1. Peel the lower epidermis of a *Rhoeo discolor* (or onion) leaf and mount it in water.
2. Replace the water with a hypertonic solution (such as 0.5 M sucrose).
3. Observe protoplast shrinkage and separation from the wall under a microscope.
4. Replace the solution with water to observe **deplasmolysis**, where the protoplast re-expands.

**Safety note:** follow laboratory rules when handling sharp blades and chemicals, and use appropriate protective equipment with pressure chambers, which operate with compressed gas.

### Common Misconceptions

- **Water potential is not the same as water content.** Two tissues can contain the same amount of water but have very different potentials depending on solutes, pressure, and binding.
- **Water does not always move toward the more concentrated solution in a simple sense.** It moves toward lower total $\Psi_w$, which includes pressure effects.
- **Negative values are not "less than zero energy".** The sign reflects a reference to pure water. A more negative value means water is less free to move or do work.
- **Turgor pressure is not the same as water potential.** It is only one component ($\Psi_p$).
- **Osmotic potential is not a pressure that is "exerted" in an open solution.** It becomes a measurable pressure only when a semipermeable membrane and a restraining wall or pressure are present.
- **Xylem water is not "pushed up" by root pressure in tall trees during transpiration.** Root pressure is small and usually only relevant at low transpiration. The main mechanism is cohesion-tension.
- **The permanent wilting point of $-1.5$ MPa is a convention, not a law.** Species differ widely.
- **Matric potential is not unimportant in living cells; it is usually folded into other components.** Textbooks often omit it from the cell equation for simplicity.

### Summary of Key Points

**Key Points**

- Water potential is the free energy of water per unit volume relative to pure water, measured in MPa, and water moves from high to low $\Psi_w$.
- The main components are solute, pressure, gravitational, and matric potentials, summed as $\Psi_w = \Psi_s + \Psi_p + \Psi_g\,(+\,\Psi_m)$.
- Solute potential follows the van't Hoff equation, $\Psi_s = -iCRT$, and turgid cells have positive $\Psi_p$ while transpiring xylem has negative $\Psi_p$.
- A very strong gradient from soil (near 0 to $-1.5$ MPa) through the plant to the air (about $-95$ MPa at 50% RH) drives water movement along the soil-plant-atmosphere continuum via cohesion-tension.
- Measurement tools include the pressure chamber, psychrometers, osmometers, pressure probes, and P-V curves.
- Plants cope with low water potential through osmotic adjustment, stomatal regulation, aquaporin control, and structural adaptations.

**Conclusion**

Water potential unifies the physics of water movement in plants, soils, and the atmosphere into one framework. By treating water movement as a flow down a potential gradient, it explains root uptake, xylem transport, turgor, stomatal responses, and drought tolerance, and it provides the quantitative basis for measuring and managing plant water status.

**Related Topics**

- Osmosis and diffusion in plant cells
- Aquaporins and membrane water transport
- Cohesion-tension theory and xylem transport
- Transpiration and stomatal regulation
- Root water uptake and the apoplastic and symplastic pathways
- Soil water and plant-available water
- Drought stress physiology and osmotic adjustment
- Pressure-volume curves and plant hydraulic traits
- Phloem transport and the pressure-flow hypothesis