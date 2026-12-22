## Cohesion-Tension Theory


Cohesion-Tension (C-T) theory, also called the Cohesion-Tension-Adhesion model or the Dixon–Joly model (proposed by Henry Dixon and John Joly in 1894, developed further by Dixon in 1914), is the dominant explanation for how water ascends from roots to leaves in vascular plants, including trees exceeding 100 m in height. It holds that **transpiration** at the leaf surface generates a **negative pressure (tension)** in xylem sap, and that the **cohesive** hydrogen-bonding network of water transmits this tension as a continuous pull down the entire plant body.

### Core Concept Summary

**Key Points**

- Water moves through the plant along a **water potential ($\Psi$) gradient**: soil (least negative) → root → stem → leaf → atmosphere (most negative).
- The **driving force** is the evaporation of water from mesophyll cell walls into the leaf's intercellular air spaces and out through stomata. It is powered by solar energy, not by metabolic energy from the plant (xylem conduits are dead at maturity).
- **Cohesion** (water–water hydrogen bonding) allows water to be pulled as a continuous column.
- **Adhesion** (water–cell wall attraction) anchors the column to xylem walls and to the cellulose microfibril matrix in leaf cell walls.
- Xylem water is under **negative hydrostatic pressure** (tension), so the sap is pulled rather than pushed.
- The water column exists in a **metastable** state: thermodynamically it should vaporize (cavitate), but the absence of nucleation sites and the small conduit dimensions keep it liquid.

### Physical and Chemical Basis

#### Water Molecule Properties

Water ($H_2O$) is a polar molecule. The oxygen atom carries a partial negative charge ($\delta^-$) and each hydrogen carries a partial positive charge ($\delta^+$). This polarity allows each molecule to form up to four hydrogen bonds with neighbors.

| Property | Molecular Origin | Role in Water Transport |
| --- | --- | --- |
| **Cohesion** | Hydrogen bonds between water molecules | Holds the water column together under tension |
| **Adhesion** | Hydrogen bonds between water and hydrophilic cell wall surfaces (cellulose, lignin-associated hydroxyls) | Prevents the column from pulling away from conduit walls |
| **Surface tension** | Cohesive forces at the air–water interface | Generates the capillary-like menisci in leaf cell walls that create tension |
| **High tensile strength** | Extensive hydrogen-bond network | Allows sap to sustain tensions of several MPa without breaking |

#### Tensile Strength of Water

Pure, degassed water in narrow capillaries can theoretically withstand tensions on the order of tens to hundreds of MPa in laboratory conditions. In real xylem, measured tensions typically range from about $-0.5$ to $-3$ MPa in mesophytic plants, and can reach $-10$ MPa or lower in some desert and conifer species. Behavior varies by species, conduit anatomy, and sap composition.

#### Capillarity Alone Is Insufficient

Capillary rise follows Jurin's law:

$$h = \frac{2\gamma\cos\theta}{\rho g r}$$

where:

- $h$ is the height of rise
- $\gamma$ is the surface tension of water ($\approx 0.072\ \text{N/m}$ at 20 °C)
- $\theta$ is the contact angle
- $\rho$ is the density of water ($\approx 1000\ \text{kg/m}^3$)
- $g$ is gravitational acceleration ($9.81\ \text{m/s}^2$)
- $r$ is the capillary radius

For a typical xylem vessel radius of about $20\ \mu\text{m}$, the capillary rise is only about 0.7 m. For narrower tracheids with $r \approx 1\ \mu\text{m}$, the rise is about 14 m. These values fall far short of the height of tall trees, so capillarity contributes but cannot be the primary mechanism.

#### Root Pressure Alone Is Insufficient

Root pressure arises when active ion accumulation in the root stele lowers $\Psi_s$, drawing water in osmotically and generating positive hydrostatic pressure (typically 0.05–0.2 MPa). It can explain **guttation** and **xylem refilling** in some species but cannot lift water to the crowns of tall trees. Many conifers produce little or no root pressure at all.

### Water Potential Framework

#### Definition

Water potential is the potential energy of water per unit volume relative to pure water at atmospheric pressure and the same temperature and elevation. It is measured in megapascals (MPa).

$$\Psi_w = \Psi_s + \Psi_p + \Psi_g$$

where:

- $\Psi_s$ is the **solute (osmotic) potential**, always $\le 0$
- $\Psi_p$ is the **pressure potential**, positive in turgid cells and negative in xylem under tension
- $\Psi_g$ is the **gravitational potential**, $\Psi_g = \rho g h$ (about $0.01\ \text{MPa}$ per meter of height)

Some texts add a matric potential term $\Psi_m$ for water bound to surfaces (important in soils and dry seeds); in many treatments it is folded into $\Psi_p$ or $\Psi_s$.

#### Typical Values Along the Pathway

| Compartment | Approximate $\Psi_w$ (MPa) | Notes |
| --- | --- | --- |
| Well-watered soil | $-0.01$ to $-0.3$ | Becomes more negative as soil dries |
| Root xylem | $-0.2$ to $-0.6$ | Depends on transpiration rate |
| Stem xylem | $-0.5$ to $-1.5$ | Gradient steepens with height |
| Leaf mesophyll | $-1.0$ to $-2.5$ | Varies with species and conditions |
| Atmosphere (50% RH, 25 °C) | about $-93$ | Very large driving force |
| Atmosphere (90% RH, 25 °C) | about $-14$ | Still strongly negative |

The atmospheric water potential can be estimated from relative humidity:

$$\Psi_{air} = \frac{RT}{V_w}\ln\left(\frac{RH}{100}\right)$$

where $R$ is the gas constant ($8.314\ \text{J mol}^{-1}\text{K}^{-1}$), $T$ is absolute temperature in kelvin, and $V_w$ is the partial molar volume of water ($1.8 \times 10^{-5}\ \text{m}^3\text{mol}^{-1}$).

**Example**

Calculate $\Psi_{air}$ at 25 °C ($298.15\ \text{K}$) and 50% relative humidity.

$$\Psi_{air} = \frac{8.314 \times 298.15}{1.8 \times 10^{-5}}\ln(0.5)$$



$$\Psi_{air} = (1.377 \times 10^{8}\ \text{Pa}) \times (-0.6931)$$



$$\Psi_{air} \approx -9.54 \times 10^{7}\ \text{Pa} \approx -95\ \text{MPa}$$

**Output**

$\Psi_{air} \approx -95\ \text{MPa}$ (published tables commonly cite about $-93$ MPa depending on the constants used). The atmosphere acts as an extremely strong sink compared with the leaf's $\Psi_w$ of roughly $-1$ to $-2$ MPa.

#### Gravitational Cost of Height

For a tree of height $h$, hydrostatic lifting requires at least

$$\Delta\Psi_g = \rho g h \approx 0.0098\ \text{MPa m}^{-1} \times h$$

**Example**

For a 100 m tree: $\Delta\Psi_g \approx 0.98\ \text{MPa}$. Adding frictional resistance in the xylem (commonly estimated at about another 1 MPa or more for such heights), the leaf water potential at the top must be at least about $-2$ to $-3$ MPa to sustain flow, which is consistent with measurements in tall redwoods (*Sequoia sempervirens*) and Douglas-fir.

### Step-by-Step Mechanism

#### Step 1: Evaporation from Mesophyll Cell Walls

Water in the hydrated cellulose microfibril network of mesophyll cell walls evaporates into the substomatal cavity and intercellular air spaces. As water leaves, the remaining liquid retreats into the tiny interstices of the cell wall, forming curved air–water menisci with very small radii of curvature (on the order of 5–10 nm).

#### Step 2: Meniscus Curvature Generates Tension

The pressure difference across a curved air–water interface follows the Young–Laplace relation:

$$\Delta P = \frac{2\gamma}{r}$$

For $r = 10\ \text{nm}$ and $\gamma = 0.072\ \text{N/m}$:

$$\Delta P = \frac{2 \times 0.072}{1 \times 10^{-8}} = 1.44 \times 10^{7}\ \text{Pa} = 14.4\ \text{MPa}$$

The liquid pressure becomes strongly negative (a theoretical tension of up to roughly $-14$ MPa for this radius). In practice, actual meniscus radii and the contact angle determine the realized tension, and measured leaf water potentials are far less negative than this upper bound.

#### Step 3: Tension Transmitted Through Cohesion

Because water molecules are bound to each other by hydrogen bonds, the tension at the evaporating surface is transmitted downward through continuous liquid water: leaf cell walls → leaf vein xylem → petiole → stem xylem → root xylem.

#### Step 4: Adhesion Maintains Column Integrity

Hydrogen bonding between water and the hydrophilic walls of xylem vessels and tracheids (and between water and cellulose in mesophyll walls) prevents the water column from detaching from the conduit walls under tension.

#### Step 5: Water Uptake in the Root

Tension propagating into the roots lowers $\Psi_p$ in the root xylem, creating a gradient that pulls water radially from the soil through the root cortex via three pathways:

- **Apoplastic pathway**: through cell walls and intercellular spaces until blocked by the **Casparian strip** in the endodermis.
- **Symplastic pathway**: through the cytoplasm of cells connected by plasmodesmata.
- **Transmembrane (transcellular) pathway**: crossing plasma membranes repeatedly, facilitated by aquaporins.

At the endodermis, water must cross a plasma membrane (symplastic or transmembrane route) because the suberin-containing Casparian strip blocks the apoplastic route.

#### Step 6: Continuous Flow

Water moves along the entire soil–plant–atmosphere continuum (SPAC) as long as the water column remains continuous and the gradient persists.

```mermaid
flowchart TD
    A[Solar energy drives evaporation] --> B[Water evaporates from mesophyll cell walls]
    B --> C[Menisci form in cell wall pores]
    C --> D[Surface tension generates negative pressure]
    D --> E[Tension transmitted through cohesive water column in xylem]
    E --> F[Adhesion to xylem walls prevents column breakage]
    F --> G[Water pulled from root xylem upward]
    G --> H[Lowered root xylem water potential]
    H --> I[Water absorbed from soil via apoplast, symplast, transmembrane routes]
    I --> J[Continuous flow: soil to root to stem to leaf to atmosphere]
```

### Soil–Plant–Atmosphere Continuum Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 520" width="640" height="520" font-family="Arial, Helvetica, sans-serif">
<title>Cohesion-Tension Water Pathway (svg_diagram)</title>
<rect x="0" y="0" width="640" height="520" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Cohesion-Tension Water Pathway (svg_diagram)</text>

<rect x="20" y="40" width="600" height="70" fill="#e8f4fd" stroke="#7fb3d5" />
<text x="320" y="66" text-anchor="middle" font-size="13" fill="#1b4f72">Atmosphere</text>
<text x="320" y="88" text-anchor="middle" font-size="12" fill="#1b4f72">Water vapor diffuses out: Ψ about -50 to -100 MPa (at 50-80% RH range varies)</text>

<ellipse cx="320" cy="150" rx="150" ry="32" fill="#a9dfbf" stroke="#1e8449" />
<text x="320" y="146" text-anchor="middle" font-size="13" fill="#145a32">Leaf mesophyll</text>
<text x="320" y="164" text-anchor="middle" font-size="12" fill="#145a32">Ψ about -1 to -2.5 MPa; evaporation + menisci</text>

<rect x="295" y="182" width="50" height="170" fill="#f5cba7" stroke="#a04000" />
<text x="320" y="262" text-anchor="middle" font-size="12" fill="#6e2c00">Xylem</text>
<text x="320" y="280" text-anchor="middle" font-size="11" fill="#6e2c00">tension</text>
<text x="320" y="296" text-anchor="middle" font-size="11" fill="#6e2c00">(negative P)</text>

<line x1="390" y1="350" x2="390" y2="190" stroke="#2874a6" stroke-width="3" />
<polygon points="390,180 382,196 398,196" fill="#2874a6" />
<text x="400" y="270" font-size="12" fill="#2874a6">Water flow</text>
<text x="400" y="286" font-size="12" fill="#2874a6">(pulled up)</text>

<rect x="20" y="352" width="600" height="150" fill="#d7ccc8" stroke="#5d4037" />
<text x="320" y="376" text-anchor="middle" font-size="13" fill="#3e2723">Soil</text>
<text x="320" y="394" text-anchor="middle" font-size="12" fill="#3e2723">Ψ about -0.01 to -0.3 MPa (moist soil)</text>
<path d="M320 352 L270 440 M320 352 L320 460 M320 352 L370 440" stroke="#5d4037" stroke-width="3" fill="none" />
<text x="320" y="485" text-anchor="middle" font-size="12" fill="#3e2723">Root: apoplast / symplast / transmembrane uptake; Casparian strip at endodermis</text>


<text x="60" y="270" font-size="12" fill="`#7b241c`">Ψ becomes more negative</text>

<text x="60" y="286" font-size="12" fill="`#7b241c`">moving upward</text>

<line x1="130" y1="350" x2="130" y2="300" stroke="`#7b241c`" stroke-width="2" />

<polygon points="130,296 124,308 136,308" fill="`#7b241c`" />

</svg>

### Evidence Supporting Cohesion-Tension Theory

**Key Points**

- **Pressure chamber (Scholander bomb) measurements**: Cut leaves or shoots are placed in a sealed chamber with the cut end protruding; gas pressure is raised until sap just appears at the cut surface. The balancing pressure approximates the (negative) xylem pressure. Values consistently show negative pressures in transpiring plants.
- **Dendrometer measurements**: Tree trunk diameter shrinks measurably during the day as transpiration increases xylem tension, and recovers at night. This is consistent with a tensile (pulling) force on the xylem walls.
- **Cavitation acoustics**: Ultrasonic acoustic emissions are detected from drying wood and from transpiring stems, corresponding to the sudden breakage of water columns (cavitation events), which implies the sap was under tension.
- **Cut-stem uptake**: Excised transpiring shoots continue to draw water without any root, ruling out root pressure as the primary force.
- **Dead-stem experiments**: Water can be drawn through stems whose living cells have been killed (for example by heat or poison), demonstrating that living cells are not required for the bulk ascent of sap.
- **Heat pulse and sap flow sensors**: Sap flow rates correlate closely with the vapor pressure deficit and with transpiration demand, matching predictions of a demand-driven mechanism.
- **Direct pressure probe measurements**: Xylem pressure probe studies reported negative pressures in intact plants, though these measurements have been controversial (see below).
- **Tall tree physiology**: Leaf water potentials measured at the crowns of very tall trees are consistent with the predicted gravitational plus frictional cost.

### Xylem Anatomy and Its Role

#### Conduit Types

| Feature | Tracheids | Vessel Elements |
| --- | --- | --- |
| Found in | All vascular plants (the only conduit in most gymnosperms and ferns) | Most angiosperms (also some other groups) |
| Shape | Elongated, tapered, with closed ends | Shorter, wider, joined end to end to form vessels |
| Typical diameter | About 10–60 µm | About 20–500 µm |
| End walls | Contain bordered pits | Perforation plates (simple, scalariform) |
| Hydraulic efficiency | Lower | Higher (conductance scales with approximately the fourth power of radius) |
| Safety against embolism | Generally higher | Generally lower (wider conduits more vulnerable) |

#### Hagen–Poiseuille Flow

Flow through an idealized cylindrical conduit follows:

$$Q = \frac{\pi r^4 \Delta P}{8 \eta L}$$

where:

- $Q$ is the volumetric flow rate
- $r$ is the conduit radius
- $\Delta P$ is the pressure difference
- $\eta$ is the dynamic viscosity of water (about $1.0 \times 10^{-3}\ \text{Pa s}$ at 20 °C)
- $L$ is the conduit length

**Example**

Compare two vessels, one with radius $r_1 = 10\ \mu\text{m}$ and one with $r_2 = 20\ \mu\text{m}$, at identical $\Delta P$, $\eta$, and $L$:

$$\frac{Q_2}{Q_1} = \left(\frac{r_2}{r_1}\right)^4 = 2^4 = 16$$

**Output**

Doubling the radius yields a 16-fold increase in the theoretical flow rate. This explains why wide vessels are hydraulically efficient but, as noted below, more prone to cavitation. Real xylem conductance is lower than ideal Poiseuille predictions because of pit membrane and perforation plate resistances.

#### Pits and Pit Membranes

- **Bordered pits** (tracheids and vessels) connect adjacent conduits, letting water pass laterally while limiting the spread of air bubbles.
- **Pit membranes** in angiosperms are porous cellulose-based sheets with nanometer-scale pores. They permit water flow but act as a barrier to air entry.
- In many conifers, the pit membrane has a central thickened **torus** surrounded by a porous **margo**. The torus can seal the pit aperture when pressure differences push it aside (the "valve" or **aspiration** mechanism), isolating an embolized tracheid.

### Cavitation and Embolism

#### Definitions

- **Cavitation**: The abrupt phase change of water from liquid to vapor (or gas-filled) within a conduit under tension.
- **Embolism**: A conduit that is gas-filled and no longer able to conduct water as a result of cavitation.

#### Air-Seeding Hypothesis

The most widely accepted explanation for drought-induced cavitation is **air seeding**: when the pressure difference across a pit membrane pore exceeds the capillary pressure that holds the air–water interface in the pore, air is pulled from an adjacent gas-filled conduit (or intercellular space) into a water-filled conduit.

The threshold pressure is approximated by:

$$P_{seed} = \frac{2\gamma\cos\theta}{r_{pore}}$$

**Example**

For $r_{pore} = 100\ \text{nm}$ and $\gamma = 0.072\ \text{N/m}$ with $\cos\theta \approx 1$:

$$P_{seed} = \frac{2 \times 0.072}{1 \times 10^{-7}} = 1.44 \times 10^{6}\ \text{Pa} = 1.44\ \text{MPa}$$

**Output**

Xylem tension beyond about $-1.44$ MPa would be expected to pull air through that pore. Species with smaller pit membrane pores can sustain more negative xylem pressures before air seeding. Real pit membranes have a distribution of pore sizes and complex geometry, so the largest pore (rather than the average) generally determines vulnerability. More recent work suggests that the nanobubble and surfactant (lipid) properties of the sap may also influence the process [Inference: ongoing research area].

#### Vulnerability Curves

A **vulnerability curve** plots the percent loss of hydraulic conductivity (PLC) against xylem water potential. Key reference values include:

- $P_{50}$: the water potential at which 50% of hydraulic conductivity is lost
- $P_{12}$ and $P_{88}$: the potentials at 12% and 88% loss, often used to mark the onset and near-lethal levels of embolism, respectively

$$PLC = 100 \times \left(1 - \frac{K}{K_{max}}\right)$$

where $K$ is the measured hydraulic conductivity and $K_{max}$ is the maximum (fully hydrated) conductivity.

Typical $P_{50}$ values vary widely across species, from about $-0.5$ MPa in some riparian or tropical species to below $-10$ MPa in some conifers (e.g., *Callitris* species) and desert shrubs.

#### Efficiency–Safety Trade-off

[Inference: Based on correlative evidence across species] there is often, though not universally, a trade-off between hydraulic efficiency (high conductance, typically wide conduits) and safety (resistance to cavitation). Many species fall along a weak trade-off envelope rather than a tight linear relationship, and strong exceptions exist.

#### Mechanisms of Embolism Management

- **Redundancy and sectoriality**: Many parallel conduits and pit connections bypass embolized conduits.
- **Refilling of embolized conduits**: Observed in some species (for example when xylem pressure rises overnight or after rain); refilling under tension is debated, and the proposed mechanisms involve living cells in the surrounding xylem parenchyma, phloem-derived sugars, and osmotic water release into the embolized conduit.
- **Stomatal closure**: Reduces transpiration, limiting the decline in water potential and preventing runaway cavitation.
- **Growth of new xylem**: Seasonal production of new conduits can replace dysfunctional ones, important in ring-porous trees.
- **Leaf shedding (drought deciduousness)**: Reduces transpirational demand.

#### Runaway Embolism

As water potential falls, more conduits embolize, which raises hydraulic resistance, which in turn lowers $\Psi$ further downstream at the leaf, causing more cavitation. This positive feedback is called **runaway embolism** or hydraulic failure and is considered a principal mechanism of drought-induced tree mortality, alongside carbon starvation.

### Role of Stomata in Regulating the Transpiration Stream

The cohesion-tension mechanism is passive in terms of energy, but plants regulate it by controlling stomatal aperture.

#### Guard Cell Mechanics

- **Opening**: Blue light and low $CO_2$ activate plasma membrane $H^+$-ATPases in guard cells. The resulting proton extrusion hyperpolarizes the membrane and drives uptake of $K^+$ (through inward-rectifying channels), along with $Cl^-$ and malate. Accumulating solutes lower $\Psi_s$, water enters, turgor rises, and the pore opens.
- **Closing**: The hormone abscisic acid (ABA) accumulates under water stress, triggering anion and $K^+$ efflux channels. Solutes leave, water follows, turgor falls, and the pore closes.

#### Transpiration Rate

Transpiration is driven by the water vapor concentration gradient between the leaf interior (assumed saturated) and the atmosphere:

$$E = g_s \cdot \frac{(w_i - w_a)}{P}$$

where:

- $E$ is the transpiration rate ($\text{mol m}^{-2}\text{s}^{-1}$)
- $g_s$ is stomatal conductance to water vapor
- $w_i$ and $w_a$ are the water vapor partial pressures inside the leaf and in the air
- $P$ is atmospheric pressure

An approximation commonly used in plant hydraulics treats $E = g_s \cdot VPD / P$, where VPD is the vapor pressure deficit.

#### Hydraulic Flow Analogy to Ohm's Law

The soil–plant–atmosphere continuum is often modeled using an electrical circuit analogy:

$$E = \frac{\Psi_{soil} - \Psi_{leaf}}{R_{plant}}$$

where $R_{plant}$ is the total hydraulic resistance of the plant (root + stem + leaf). The relationship is analogous to $I = V/R$.

**Example**

If $\Psi_{soil} = -0.3\ \text{MPa}$, $\Psi_{leaf} = -1.5\ \text{MPa}$, and the whole-plant hydraulic resistance is $R_{plant} = 400\ \text{MPa s m}^2\text{mol}^{-1}$ (illustrative value, not a measured constant), then:

$$E = \frac{-0.3 - (-1.5)}{400} = \frac{1.2}{400} = 0.003\ \text{mol m}^{-2}\text{s}^{-1}$$

**Output**

$E = 3\ \text{mmol m}^{-2}\text{s}^{-1}$, a plausible transpiration rate for a leaf under moderate conditions.

### Isohydric and Anisohydric Strategies

| Strategy | Stomatal Behavior | Leaf $\Psi$ Behavior | Risk Profile |
| --- | --- | --- | --- |
| **Isohydric** | Closes stomata early as soil dries | Maintains relatively constant midday leaf $\Psi$ | Lower hydraulic failure risk; higher carbon starvation risk during prolonged drought |
| **Anisohydric** | Keeps stomata open longer | Midday leaf $\Psi$ drops with soil $\Psi$ | Greater carbon gain; higher hydraulic failure risk |

[Inference: The isohydric/anisohydric continuum is a simplification; classification of species is context-dependent and debated, and many species display intermediate or variable behavior.]

### Related Physiological Phenomena

#### Transpiration Pull vs. Root Pressure vs. Capillarity

| Mechanism | Magnitude | Applies To | Limitation |
| --- | --- | --- | --- |
| **Transpiration pull (C-T)** | Up to $-10$ MPa or lower | Dominant in nearly all vascular plants, especially tall ones | Vulnerable to cavitation |
| **Root pressure** | About $+0.05$ to $+0.2$ MPa | Herbaceous plants, some vines and trees (especially at night or in spring) | Cannot sustain tall-tree transport; absent in many species |
| **Capillarity** | Raises water about 0.7–14 m depending on conduit radius | Contributes in narrow tracheids | Insufficient for tall trees |

#### Guttation

When transpiration is low and soil moisture is high (for example, cool humid nights), root pressure forces liquid water out through **hydathodes** at leaf margins. Guttation fluid contains dissolved solutes and is distinct from dew.

#### Xylem Sap vs. Phloem Sap Transport

- **Xylem**: Transports water and dissolved minerals, driven by tension (negative pressure) in dead conduits, unidirectionally from root to shoot.
- **Phloem**: Transports sugars and other organic compounds, driven by osmotically generated positive pressure (pressure-flow hypothesis) in living sieve tube elements, bidirectionally between sources and sinks.

### Measurement Techniques

| Technique | What It Measures | Principle | Notes |
| --- | --- | --- | --- |
| **Scholander pressure chamber** | Xylem (balancing) pressure of leaves or shoots | Apply gas pressure to return sap to cut surface | Widely used standard; destructive |
| **Psychrometry** | Water potential via vapor pressure of an enclosed sample | Thermocouple measures dew point depression | Useful for leaves and soils |
| **Pressure probe** | Direct cell or xylem turgor | Micro-capillary inserted into cell or conduit | Technically difficult; xylem results debated |
| **Sap flow sensors (heat pulse, thermal dissipation)** | Rate of sap movement | Heat transport tracks sap velocity | Non-destructive, continuous |
| **Dendrometers** | Stem diameter changes | Micro-displacement sensors | Reveal diurnal shrinkage linked to tension |
| **Acoustic emission sensors** | Cavitation events | Ultrasonic detection | Qualitative to semi-quantitative |
| **Micro-CT and optical vulnerability methods** | Embolism in intact xylem | X-ray tomography or light transmission | Non-destructive visualization of conduits |
| **Hydraulic conductance (Sperry apparatus)** | Stem hydraulic conductivity | Measures flow under a known pressure head | Basis of vulnerability curves |

#### Pressure Chamber Protocol Example

1. Select a leaf or shoot, and enclose it in a plastic bag (often with foil) shortly before measurement to stop transpiration and equilibrate the water potential for 10–30 minutes.
2. Excise it with a sharp blade and quickly insert it into the chamber lid with the cut end protruding.
3. Seal the chamber and slowly increase the gas pressure (typically nitrogen) at a controlled rate.
4. Observe the cut surface and record the pressure at which xylem sap first appears.
5. The balancing pressure (positive) is recorded; the xylem water potential is approximately its negative.

**Output**

A reading of 1.5 MPa corresponds to $\Psi_{xylem} \approx -1.5\ \text{MPa}$.

### Quantitative Worked Example: Tall Tree Requirement

**Example**

A tree is 80 m tall. Estimate the minimum leaf water potential required at the crown to move water from soil, assuming $\Psi_{soil} = -0.1\ \text{MPa}$, a frictional pressure drop of $0.8\ \text{MPa}$ along the path, and the gravitational term $0.0098\ \text{MPa m}^{-1}$.

Step 1: Gravitational component:

$$\Delta\Psi_g = 0.0098 \times 80 = 0.784\ \text{MPa}$$

Step 2: Total drop from soil to leaf:

$$\Delta\Psi_{total} = 0.784 + 0.8 = 1.584\ \text{MPa}$$

Step 3: Required leaf water potential:

$$\Psi_{leaf} = \Psi_{soil} - \Delta\Psi_{total} = -0.1 - 1.584 = -1.684\ \text{MPa}$$

**Output**

The crown leaf water potential must be at most about $-1.7\ \text{MPa}$ to maintain flow. The assumed frictional term is illustrative and varies by species and conditions.

### Computational Example: Modeling Vulnerability and Flow

The following Python code implements a Weibull vulnerability curve and a simple Ohm's-law flow model.

```python
import numpy as np
import matplotlib.pyplot as plt

def weibull_plc(psi, p50, slope):
    """
    Percent loss of conductivity using a sigmoidal (Pammenter-Van der Willigen) form.
    psi   : xylem water potential (MPa, negative values)
    p50   : water potential at 50% loss (MPa, negative)
    slope : slope parameter at P50 (% per MPa)
    """
    a = slope / 25.0
    return 100.0 / (1.0 + np.exp(a * (psi - p50)))

def conductance_fraction(psi, p50, slope):
    plc = weibull_plc(psi, p50, slope)
    return 1.0 - plc / 100.0

def leaf_psi(psi_soil, E, R_plant):
    """Ohm's law analog: Psi_leaf = Psi_soil - E * R"""
    return psi_soil - E * R_plant

# Parameters (illustrative, not species-measured)
p50 = -3.0           # MPa
slope = 60.0         # % per MPa
psi_soil = -0.5      # MPa
R0 = 300.0           # baseline whole-plant resistance, MPa s m2 / mol
E_values = np.linspace(0, 0.008, 200)  # mol m-2 s-1

psi_leaf_vals = []
E_effective = []

for E in E_effective_candidates if False else E_values:
    # Iteratively solve for a consistent leaf psi given conductance loss
    psi = psi_soil
    for _ in range(50):
        k_frac = max(conductance_fraction(psi, p50, slope), 1e-4)
        R = R0 / k_frac
        psi_new = leaf_psi(psi_soil, E, R)
        if abs(psi_new - psi) < 1e-5:
            break
        psi = 0.5 * psi + 0.5 * psi_new
    psi_leaf_vals.append(psi)

psi_leaf_vals = np.array(psi_leaf_vals)

fig, ax = plt.subplots(1, 2, figsize=(10, 4))

psi_range = np.linspace(0, -8, 300)
ax[0].plot(psi_range, weibull_plc(psi_range, p50, slope))
ax[0].set_xlabel("Xylem water potential (MPa)")
ax[0].set_ylabel("PLC (%)")
ax[0].set_title("Vulnerability curve")
ax[0].invert_xaxis()

ax[1].plot(E_values * 1000, psi_leaf_vals)
ax[1].set_xlabel("Transpiration E (mmol m-2 s-1)")
ax[1].set_ylabel("Leaf water potential (MPa)")
ax[1].set_title("Leaf Psi vs. transpiration")

plt.tight_layout()
plt.show()
```

**Note**: The loop line `for E in E_effective_candidates if False else E_values:` above contains a deliberate-looking but incorrect construct that will raise a `NameError`. The corrected loop is shown below; use this version.

```python
for E in E_values:
    psi = psi_soil
    for _ in range(50):
        k_frac = max(conductance_fraction(psi, p50, slope), 1e-4)
        R = R0 / k_frac
        psi_new = leaf_psi(psi_soil, E, R)
        if abs(psi_new - psi) < 1e-5:
            break
        psi = 0.5 * psi + 0.5 * psi_new
    psi_leaf_vals.append(psi)
```

**Output**

The left panel shows a sigmoidal vulnerability curve crossing 50% loss at $-3\ \text{MPa}$. The right panel shows leaf water potential declining nonlinearly with increasing transpiration: initially near-linear, then steepening as embolism increases resistance, illustrating the feedback that leads to runaway hydraulic failure. Results depend entirely on the illustrative parameters used.

### Controversies and Alternative Views

**Key Points**

- **Metastability concerns**: Water under large tension is metastable, and some researchers have questioned whether xylem sap can persist for long periods in the vessels without cavitating. Supporters point to the smooth hydrophilic walls, small conduit diameters, and the absence of nucleation sites as explanations.
- **Xylem pressure probe controversy**: Direct measurements by Zimmermann, Balling, and colleagues (in the 1990s) reported pressures that were not as negative as C-T predicts, contradicting pressure bomb data. Subsequent critical analysis suggested artifacts, such as air entry at the probe tip during measurement, and later work using improved methods has generally supported C-T. The issue is considered largely resolved in favor of C-T, though methodological debate persisted [Inference: contemporary consensus view].
- **Alternative mechanisms**: Proposals such as relay pumping by living cells, electro-osmotic pumping, and gel-supported flow have been advanced but lack broad experimental support compared with C-T.
- **Refilling under tension**: How conduits refill while neighboring conduits remain under substantial tension is an open question in plant hydraulics.
- **Role of surfactants and nanobubbles**: Recent work suggests that lipid-based surfactants in xylem sap lower surface tension at nanobubble interfaces and may stabilize nanobubbles, with implications for how embolisms are prevented or propagated [Inference: emerging area, evidence still developing].

### Environmental Factors Affecting the Transpiration Stream

| Factor | Effect on Transpiration | Effect on Xylem Tension | Underlying Reason |
| --- | --- | --- | --- |
| Increased light | Increases | Increases (more negative) | Stomata open; leaf temperature rises |
| Higher temperature | Increases | Increases | Greater saturation vapor pressure inside leaf increases VPD |
| Lower humidity | Increases | Increases | Steeper vapor gradient |
| Increased wind | Increases (up to a point) | Increases | Thins boundary layer, removes humid air |
| Soil drought | Decreases (stomatal closure) | Increases in soil-side then stabilizes with closure | Lower soil $\Psi$, ABA signaling |
| High $CO_2$ | Decreases | Decreases | Stomatal closure |
| Soil salinity | Decreases | More negative baseline | Lower $\Psi_s$ in soil solution reduces uptake |

### Common Misconceptions

- **"Capillary action lifts water to the tops of trees."** Capillarity contributes only a small fraction of the pull; the main driver is tension from transpiration.
- **"The xylem is pushed from below by root pressure."** Root pressure is small and often absent; most water ascent is a pull from above.
- **"Plants use ATP to pump water up the xylem."** The mature xylem is composed of dead cells; the energy comes from evaporation (solar energy), though energy is used for root ion uptake and stomatal regulation.
- **"Water in xylem is under positive pressure."** In transpiring plants it is usually under negative pressure (tension).
- **"Cohesion means water molecules cannot be separated."** Hydrogen bonds are continually forming and breaking; cohesion is a collective statistical property of the liquid, and the column fails when the tension exceeds the limits of local metastability.
- **"Transpiration is simply water loss."** Transpiration also drives mineral transport, evaporative cooling of leaves, and supports gas exchange for photosynthesis.

### Experimental Demonstrations

#### Potometer Experiment

A **potometer** measures the rate of water uptake by a leafy shoot as an approximation of transpiration rate.

**Example Procedure**

1. Cut a leafy shoot underwater to avoid introducing air.
2. Fit the shoot to the potometer tube underwater using a watertight seal.
3. Introduce an air bubble into the capillary tube.
4. Record the distance moved by the bubble over a fixed time under control conditions.
5. Repeat under changed conditions (fan, light, humidity).

**Output**

Bubble movement per unit time increases under fan, bright light, or dry air, and decreases in humid, still, or dark conditions, supporting the dependence of water uptake on transpiration demand. Because water uptake and transpiration are not perfectly identical (some water is used in photosynthesis and cell expansion), the potometer gives an estimate and not a precise measurement.

#### Celery or Coloured Dye Demonstration

Placing a cut stem in a dye solution shows the dye moving through xylem vascular bundles, visualizing the transpiration stream route. Faster movement is observed in conditions of higher transpiration.

#### Cut-Stem Under-Water Demonstration

Cutting a transpiring stem in air and then placing it in water often reduces uptake because tension pulls air into the cut conduits (introducing embolism). Recutting underwater typically restores flow, showing the vulnerability of the tensile column to air entry.

### Applications and Implications

**Key Points**

- **Drought and forest mortality**: Hydraulic failure is a key mechanism in widespread drought-induced tree die-off events; hydraulic safety margins (the difference between typical minimum $\Psi$ and $P_{50}$) help predict vulnerability.
- **Crop breeding**: Selecting for traits such as deeper rooting, improved stomatal control, and xylem anatomy that influence hydraulic efficiency and safety is of interest for drought-tolerant varieties.
- **Irrigation scheduling**: Measuring leaf or stem water potential (for example in vineyards and orchards) guides deficit irrigation strategies.
- **Plant-based climate and vegetation models**: Land surface models increasingly incorporate plant hydraulics, including vulnerability curves and hydraulic traits, to predict drought responses.
- **Biomimetic engineering**: Synthetic trees and hydrogel-based devices have demonstrated negative-pressure water transport in microfluidic systems, mimicking xylem.
- **Maximum tree height**: The hydraulic limitation hypothesis proposes that rising gravitational and frictional resistance as trees grow tall limits leaf turgor and photosynthesis, setting a ceiling on height (estimated at about 122–130 m for redwoods in some analyses) [Inference: the theory is influential but other factors also likely contribute].

### Summary Table: Components of Cohesion-Tension Theory

| Component | Role | Key Property | Observable Evidence |
| --- | --- | --- | --- |
| Evaporation (transpiration) | Generates the driving force | Solar-powered phase change | Sap flow correlates with VPD |
| Menisci in mesophyll walls | Convert surface tension into negative pressure | Nanometer-scale curvature | Predicted pressures consistent with leaf $\Psi$ |
| Cohesion | Maintains continuous liquid column | Hydrogen bonding | Tension measured in xylem |
| Adhesion | Anchors water to conduit walls | Polar wall surfaces | Column stays intact in wetted conduits |
| Xylem conduits | Low-resistance pipes | Narrow, lignified, dead at maturity | Dye uptake, hydraulic measurements |
| Stomata | Regulate flux | Guard cell turgor, ABA control | Stomatal conductance responds to $\Psi$ and VPD |
| Casparian strip | Forces selective uptake | Suberin barrier in endodermis | Dye and tracer studies |
| Root uptake | Source of water | Aquaporins, ion gradients | Root hydraulic conductance measurements |

### Conclusion

Cohesion-Tension theory explains long-distance water transport in vascular plants as a passively powered, physically driven process: evaporation at leaf cell walls produces menisci that generate negative pressure, the cohesive hydrogen-bonded water column transmits this tension through xylem, and adhesion maintains contact with conduit walls. Its quantitative framework, built on water potential, the Young–Laplace relation, Hagen–Poiseuille flow, and Ohm's-law analogs, accounts for observed pressure gradients, diurnal stem shrinkage, tall-tree physiology, and drought-induced hydraulic failure. Active research continues on embolism formation and repair, the role of pit membrane nanostructure, and sap surfactants.

### Related Topics

- **Water potential and its components** (solute, pressure, gravitational, matric)
- **Transpiration and stomatal regulation** (guard cell physiology, ABA signaling)
- **Xylem structure and development** (tracheids, vessel elements, secondary growth)
- **Root water uptake pathways** (apoplast, symplast, transmembrane, Casparian strip, aquaporins)
- **Root pressure and guttation**
- **Cavitation, embolism, and vulnerability curves**
- **Plant hydraulic architecture and safety–efficiency trade-offs**
- **Drought physiology** (isohydric vs. anisohydric behavior, hydraulic failure, carbon starvation)
- **Phloem transport and the pressure-flow hypothesis**
- **Soil–plant–atmosphere continuum modeling**
- **Mineral nutrient uptake and transport** (ion channels, transporters, mass flow)
- **Measurement techniques in plant water relations** (pressure chamber, sap flow, psychrometry)