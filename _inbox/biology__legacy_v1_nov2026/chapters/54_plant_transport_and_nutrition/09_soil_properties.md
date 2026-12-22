## Soil Properties


**Soil properties** are the physical, chemical, and biological characteristics that determine how a soil stores and supplies water, air, and mineral nutrients to plant roots and supports the microbial communities that cycle those nutrients. Soil is a three-phase system of **solids** (mineral particles and organic matter), **liquid** (the soil solution), and **gas** (soil air), organized into a porous structure. Understanding these properties explains why the same plant species grows well in one soil and poorly in another, and it underlies decisions about irrigation, fertilization, liming, drainage, and tillage.

**Refresher: essential mineral nutrients.** Plants require six macronutrients (N, P, K, Ca, Mg, S) and several micronutrients (Fe, Mn, Zn, Cu, B, Mo, Cl, Ni), absorbed mainly as ions from the soil solution. Soil properties govern how much of each element is present in a plant-available form.

**Refresher: water potential.** Water potential ($\Psi_w$) is the potential energy of water per unit volume relative to pure water, in MPa. Water moves from higher to lower $\Psi_w$. In soil, it is dominated by the **matric potential** ($\Psi_m$, from adhesion and capillarity) and the **osmotic potential** ($\Psi_s$, from dissolved salts).

### Core Concept Summary

**Key Points**

- Soil is formed by **weathering** of parent material under the influence of climate, organisms, topography, and time (the CLORPT or "state factor" framework of Jenny).
- **Texture** (proportions of sand, silt, and clay) is a nearly permanent property that controls water retention, drainage, aeration, and nutrient-holding capacity.
- **Structure** (the arrangement of particles into aggregates) controls pore space, infiltration, root penetration, and erosion resistance, and it can be improved or degraded by management.
- **Soil organic matter (SOM)** improves aggregation, water retention, cation exchange, and nutrient supply, and it feeds the soil food web.
- **Cation exchange capacity (CEC)** and **pH** control nutrient retention and availability.
- **Soil water** is held with varying tension, and only the portion between **field capacity** and **permanent wilting point** is generally considered plant-available.
- **Biological properties**, including microbial biomass, mycorrhizae, nitrogen-fixing bacteria, and soil fauna, drive decomposition and nutrient cycling.
- Chemical constraints such as **salinity**, **sodicity**, and **aluminum toxicity** can limit growth even when nutrients are abundant.

### Soil Formation and Profile

#### Factors of Soil Formation

| Factor | Influence |
| --- | --- |
| **Parent material** | Sets the initial mineralogy, texture, and nutrient reserves (for example, granite gives sandy, acidic soils; limestone gives calcareous soils) |
| **Climate** | Temperature and rainfall control weathering rate, leaching, and organic matter turnover |
| **Organisms** | Vegetation, microbes, and fauna add organic matter, mix soil, and drive nutrient cycling |
| **Topography (relief)** | Slope and position affect drainage, erosion, and deposition |
| **Time** | Soils develop over decades to millennia, so older soils are generally more weathered and leached |

[Inference: human management is often added as a sixth factor in modern treatments.]

#### Weathering

- **Physical weathering**: Fragmentation by freeze–thaw cycles, thermal expansion, abrasion, and root growth.
- **Chemical weathering**: Hydrolysis, hydration, oxidation, dissolution, and carbonation convert primary minerals into secondary minerals (clays, Fe and Al oxides) and release ions.
- **Biological weathering**: Organic acids from roots, fungi, and bacteria accelerate mineral dissolution.

A representative reaction is the weathering of feldspar to kaolinite:

$$2KAlSi_3O_8+2H^++9H_2O\rightarrow Al_2Si_2O_5(OH)_4+4H_4SiO_4+2K^+$$

This reaction releases $K^+$ into the soil solution, illustrating how weathering supplies nutrients.

#### Soil Horizons

| Horizon | Description |
| --- | --- |
| **O** | Surface layer dominated by organic material (litter and humus) |
| **A** | Mineral topsoil with accumulated organic matter; dark; most root and biological activity |
| **E** | Zone of eluviation: loss of clay, iron, and organic matter by leaching (present in some soils) |
| **B** | Subsoil: zone of accumulation (illuviation) of clay, iron and aluminum oxides, or carbonates |
| **C** | Weathered parent material with little biological alteration |
| **R** | Unweathered bedrock |

```mermaid
flowchart TD
    A["Parent material"] --> B["Weathering: physical, chemical, biological"]
    C["Climate"] --> B
    D["Organisms and organic matter inputs"] --> B
    E["Topography"] --> B
    F["Time"] --> B
    B --> G["Soil development"]
    G --> H["Horizons: O, A, E, B, C, R"]
    G --> I["Physical, chemical, and biological properties"]
    I --> J["Plant water and nutrient supply"]
```

### Physical Properties

#### Soil Texture

Texture describes the relative proportions of mineral particle size classes (USDA system):

| Fraction | Diameter | Notable Features |
| --- | --- | --- |
| **Sand** | 0.05–2.0 mm | Large pores, rapid drainage, low water and nutrient retention, gritty feel |
| **Silt** | 0.002–0.05 mm | Intermediate; smooth, floury feel; moderate water retention |
| **Clay** | Below 0.002 mm | Very high surface area, charged surfaces, high water and nutrient retention, sticky when wet |
| **Gravel** | Above 2 mm | Not part of the "fine earth" fraction, reduces water-holding volume |

Textural classes (for example, sandy loam, silt loam, clay loam) are defined using the **soil texture triangle**. **Loam**, a balanced mixture, is often considered ideal for agriculture, though suitability depends on crop and climate.

**Example**

A soil sample contains 40% sand, 40% silt, and 20% clay by mass.

**Output**

These proportions fall in the **loam** class of the USDA texture triangle (roughly 7–27% clay, 28–50% silt, and below 52% sand). Loams generally combine adequate drainage and aeration with good water and nutrient retention.

#### Specific Surface Area

The surface area per unit mass rises sharply as particle size decreases. For idealized spheres of diameter $d$ and particle density $\rho_p$:

$$SSA=\frac{6}{\rho_p d}$$

**Example**

Compare sand grains of $d=0.5\ \text{mm}$ with clay particles of $d=0.001\ \text{mm}$ (treated as spheres, with $\rho_p=2650\ \text{kg m}^{-3}$).

$$SSA_{sand}=\frac{6}{2650\times5\times10^{-4}}=4.5\ \text{m}^2\text{kg}^{-1}$$



$$SSA_{clay}=\frac{6}{2650\times1\times10^{-6}}=2264\ \text{m}^2\text{kg}^{-1}\approx2.3\times10^{3}\ \text{m}^2\text{kg}^{-1}$$

**Output**

The clay has about 500 times the surface area per unit mass of the sand. Real clay minerals are plate-shaped and have internal surfaces (smectites reach hundreds of $\text{m}^2\text{g}^{-1}$), so the sphere model underestimates their surface area. This large, charged surface is what gives clay its capacity to hold water and nutrients.

#### Soil Structure

**Structure** is the arrangement of primary particles into **aggregates (peds)** separated by pores.

| Structure Type | Description | Typical Location |
| --- | --- | --- |
| **Granular and crumb** | Small, rounded aggregates; porous | Topsoil, high biological activity |
| **Blocky (angular or subangular)** | Cube-like peds | Subsoil |
| **Prismatic and columnar** | Vertical columns | Subsoil, sometimes sodic soils |
| **Platy** | Horizontal plates | Compacted layers or recently deposited material |
| **Single-grained** | Loose individual particles | Sands |
| **Massive** | Cohesive, no visible peds | Poorly structured soils |

**Aggregate formation and stabilization**

- **Binding agents**: Polysaccharides produced by microbes and roots, fungal hyphae, glomalin-related soil proteins from arbuscular mycorrhizal fungi (the nature and measurement of glomalin is debated), and root exudates.
- **Inorganic agents**: Polyvalent cations ($Ca^{2+}$, $Al^{3+}$) that bridge clay particles and organic matter, and Fe and Al oxides.
- **Physical processes**: Wetting and drying, freezing and thawing, and the action of earthworms and roots.
- **Degradation**: Tillage, compaction, loss of organic matter, and **sodium** (which causes clay dispersion).

Aggregate stability is commonly measured by wet sieving.

#### Bulk Density, Particle Density, and Porosity

**Bulk density** ($\rho_b$) is the mass of dry soil per unit total volume (including pores). **Particle density** ($\rho_p$) is the mass per unit volume of solids only (about $2650\ \text{kg m}^{-3}$ for typical mineral soils).

$$\rho_b=\frac{M_{dry\ soil}}{V_{total}}$$



$$\text{Porosity}\ (\phi)=1-\frac{\rho_b}{\rho_p}$$

**Example**

A soil core of volume $100\ \text{cm}^3$ has oven-dry mass $130\ \text{g}$.

$$\rho_b=\frac{130}{100}=1.30\ \text{g cm}^{-3}$$



$$\phi=1-\frac{1.30}{2.65}=1-0.491=0.509$$

**Output**

Bulk density is $1.30\ \text{g cm}^{-3}$ and total porosity is about $51\%$. Typical ranges are about 1.0–1.6 $\text{g cm}^{-3}$ for most mineral soils, and root growth is often restricted when bulk density exceeds roughly 1.6–1.8 $\text{g cm}^{-3}$ in sandy soils and about 1.4–1.5 in clays (thresholds vary with texture and species).

#### Pore Size Classes

| Pore Class | Approx. Diameter | Function |
| --- | --- | --- |
| **Macropores** | Above about 75 µm (some use 30–50 µm) | Rapid drainage, aeration, root penetration; drain by gravity |
| **Mesopores** | About 0.2–75 µm | Store plant-available water |
| **Micropores** | Below about 0.2 µm | Hold water very tightly (largely unavailable to plants) |

Larger-sized pores empty first on drying, because capillary forces hold water more strongly in narrower pores.

#### Capillarity and Matric Potential

The height of capillary rise (and thus the matric potential) in a cylindrical pore of radius $r$ follows:

$$h=\frac{2\gamma\cos\theta}{\rho gr}$$

**Example**

Compute capillary rise in a pore of radius $r=15\ \mu\text{m}$ (with $\gamma=0.072\ \text{N m}^{-1}$, $\cos\theta\approx1$, $\rho=1000\ \text{kg m}^{-3}$).

$$h=\frac{2\times0.072}{1000\times9.81\times15\times10^{-6}}=\frac{0.144}{0.14715}=0.979\ \text{m}$$

**Output**

Water is held at a tension equivalent to about $1\ \text{m}$ of water, or roughly $-0.01\ \text{MPa}$. This pore drains at a matric potential of about $-0.01\ \text{MPa}$, which corresponds to the neighborhood of field capacity (about $-0.01$ to $-0.03\ \text{MPa}$). A pore of radius $0.1\ \mu\text{m}$ holds water at about $-1.5\ \text{MPa}$, which is near the **permanent wilting point**.

### Soil Water

#### Forms and Energy of Soil Water

| Category | Description | Plant Availability |
| --- | --- | --- |
| **Gravitational water** | Drains freely through macropores after rain | Briefly available, then lost to drainage |
| **Capillary water** | Held in mesopores by surface tension | Main source of plant-available water |
| **Hygroscopic (adsorbed) water** | Thin films bound tightly to particles | Unavailable |
| **Chemically bound water** | Part of mineral structure | Unavailable |

#### Water Retention Benchmarks

| Term | Approximate Matric Potential | Meaning |
| --- | --- | --- |
| **Saturation** | 0 MPa | All pores filled |
| **Field capacity (FC)** | About $-0.01$ to $-0.03$ MPa | Water remaining after free drainage (about 1–3 days after wetting) |
| **Permanent wilting point (PWP)** | About $-1.5$ MPa | Water held so tightly that most mesophytic crop plants cannot recover turgor |
| **Plant-available water (PAW)** | Between FC and PWP | The usable reservoir |

$$PAW=\theta_{FC}-\theta_{PWP}$$

where $\theta$ is volumetric water content ($\text{m}^3\text{m}^{-3}$).

**Example**

A silt loam has $\theta_{FC}=0.30$ and $\theta_{PWP}=0.12$. The root zone is $0.8\ \text{m}$ deep. Calculate PAW in the profile.

$$PAW=0.30-0.12=0.18\ \text{m}^3\text{m}^{-3}$$



$$\text{Depth of available water}=0.18\times800\ \text{mm}=144\ \text{mm}$$

**Output**

The root zone stores about $144\ \text{mm}$ of plant-available water. If a crop uses $4\ \text{mm day}^{-1}$ and irrigation is triggered at 50% depletion (the management allowable depletion, MAD), the irrigation interval is:

$$\frac{0.5\times144}{4}=18\ \text{days}$$

The estimate ignores rainfall and root distribution. It illustrates how water-holding capacity relates to irrigation scheduling.

#### Typical Water Retention by Texture

| Texture | FC (vol. %, approx.) | PWP (vol. %, approx.) | PAW (vol. %, approx.) |
| --- | --- | --- | --- |
| Sand | 10–15 | 3–6 | 6–10 |
| Sandy loam | 18–22 | 8–10 | 10–12 |
| Loam | 25–32 | 10–14 | 14–18 |
| Silt loam | 28–36 | 10–15 | 17–22 |
| Clay loam | 32–40 | 17–22 | 14–18 |
| Clay | 38–48 | 25–32 | 12–16 |

These ranges are approximate and differ among sources and soils. Notably, **silt loams and loams** usually have the highest plant-available water, while clays hold large amounts of water that is mostly tightly bound.

#### Infiltration and Hydraulic Conductivity

**Darcy's law** for flow through saturated soil:

$$q=-K_s\frac{\Delta H}{L}$$

where $q$ is the water flux ($\text{m s}^{-1}$), $K_s$ is the saturated hydraulic conductivity, and $\Delta H/L$ is the hydraulic head gradient. In unsaturated soil, $K$ falls steeply as water content drops, because water-filled pathways become narrow and discontinuous.

**Example**

A soil has $K_s=2\times10^{-5}\ \text{m s}^{-1}$ (about $72\ \text{mm h}^{-1}$). Under a unit gradient ($\Delta H/L=1$, as in gravity drainage), what is the flux?

$$q=2\times10^{-5}\ \text{m s}^{-1}=72\ \text{mm h}^{-1}$$

**Output**

The soil can transmit about $72\ \text{mm h}^{-1}$ under saturated, free-draining conditions. Rain falling faster than the infiltration capacity will cause ponding or runoff.

| Texture | Typical $K_s$ ($\text{mm h}^{-1}$, order of magnitude) |
| --- | --- |
| Sand | 50–200 or more |
| Loam | 10–40 |
| Clay | 0.1–5 |

#### Soil Air and Aeration

- Soil pores not filled with water contain air whose composition differs from the atmosphere: higher $CO_2$ (often 0.1–5% vs. 0.04%) and lower $O_2$ because of respiration by roots and microbes.
- **Air-filled porosity** below roughly 10% of soil volume is often cited as a threshold for oxygen limitation, although the exact value depends on species and conditions.
- **Waterlogging** displaces air, and the diffusion of $O_2$ in water is about $10^4$ times slower than in air. Roots then shift to fermentation, and soil microbes shift to anaerobic respiration, causing **denitrification** (loss of N), reduced Fe and Mn (which can become toxic), and production of phytotoxic compounds.
- Wetland plants (for example, rice) form **aerenchyma** to supply oxygen to roots.

#### Soil Temperature

Soil temperature affects root growth, microbial activity, nutrient diffusion, and seed germination. It is influenced by color, moisture (wet soils warm more slowly, because of water's high specific heat), residue cover, and slope aspect. Cold soils limit uptake of P and other nutrients.

#### Soil Color

Dark colors usually reflect organic matter, red and yellow colors indicate Fe oxides (hematite, goethite) in well-aerated soils, and gray or mottled colors indicate waterlogging and reduction of Fe.

#### Soil Consistence, Compaction, and Crusting

- **Compaction** from traffic or tillage on wet soil increases bulk density, reduces macroporosity, and restricts root growth and water movement. A compacted layer below the tillage depth is called a **plow pan** or hardpan.
- **Crusting** of the surface after raindrop impact seals the surface and reduces seedling emergence and infiltration.
- Mitigation includes controlled traffic, cover crops, reduced tillage, organic amendments, and deep-rooted species.

### Chemical Properties

#### Soil Colloids and Charge

Clays and humus carry **surface charges** that attract ions.

| Colloid | Origin of Charge | Approx. CEC ($\text{cmol}_c\text{ kg}^{-1}$) |
| --- | --- | --- |
| **Kaolinite** | Mostly pH-dependent charge at edges | 3–15 |
| **Illite** | Mix of permanent and pH-dependent charge | 10–40 |
| **Smectite (montmorillonite)** | Permanent charge from isomorphous substitution; expands on wetting | 80–120 |
| **Vermiculite** | Permanent charge | 100–150 |
| **Fe and Al oxides** | pH-dependent; can be positive at low pH (anion exchange) | Low CEC, can retain phosphate |
| **Humus (SOM)** | Carboxyl and phenolic groups, pH-dependent | 150–300 or more |

- **Permanent charge** arises from isomorphous substitution within the crystal lattice (for example, $Al^{3+}$ replacing $Si^{4+}$) and does not vary with pH.
- **Variable (pH-dependent) charge** arises from the protonation and deprotonation of surface hydroxyl and carboxyl groups, so CEC rises with pH in soils dominated by kaolinite, oxides, and humus.

#### Cation Exchange Capacity (CEC)

CEC is the total quantity of exchangeable cations a soil can retain, expressed in $\text{cmol}_c\text{ kg}^{-1}$ (numerically equal to meq per 100 g).

**Example**

A soil has exchangeable cations (in $\text{cmol}_c\text{ kg}^{-1}$): $Ca^{2+}=9.0$, $Mg^{2+}=2.5$, $K^+=0.7$, $Na^+=0.3$, and $H^++Al^{3+}=3.5$. Calculate CEC, base saturation, and percentages of $Ca$ and $K$ on the exchange complex.

$$CEC=9.0+2.5+0.7+0.3+3.5=16.0\ \text{cmol}_c\text{ kg}^{-1}$$



$$\text{Base saturation}=\frac{9.0+2.5+0.7+0.3}{16.0}\times100=\frac{12.5}{16.0}\times100=78.1\%$$



$$\�=\frac{9.0}{16.0}\times100=56.3\%,\qquad\%K=\frac{0.7}{16.0}\times100=4.4\%$$

**Output**

CEC is $16.0\ \text{cmol}_c\text{ kg}^{-1}$, base saturation about 78%, with Ca occupying about 56% and K about 4% of exchange sites. Soils with CEC below about 10 are generally considered low-fertility in nutrient retention terms, and those above about 25–30 are considered high. These are rough rules of thumb.

**Cation exchange is reversible and governed by mass action and charge.** The **lyotropic (selectivity) series** for common cations, from strongest to weakest retention, is approximately:

$$Al^{3+}>Ca^{2+}>Mg^{2+}>K^+\approx NH_4^+>Na^+$$

Higher charge and smaller hydrated radius favor stronger adsorption. Consequently, adding a monovalent cation (such as $Na^+$) in large quantities can displace divalent cations only when present at high concentration, and soils high in exchangeable $Na^+$ disperse.

#### Cation Exchange in Nutrient Supply

Cations such as $K^+$, $Ca^{2+}$, $Mg^{2+}$, and $NH_4^+$ on exchange sites form a reserve that replenishes the soil solution as roots take up ions. Plants may also release $H^+$ from root surfaces, displacing cations from exchange sites in a process sometimes described as **contact exchange**. [Inference: the relative importance of contact exchange versus exchange via the soil solution is debated.]

#### Anion Exchange Capacity

Positive charges on Fe and Al oxides and on edges of kaolinite (at low pH) retain anions such as $H_2PO_4^-$, $SO_4^{2-}$, and to a smaller extent $NO_3^-$ and $Cl^-$. Nitrate is weakly retained and leaches readily. Phosphate undergoes **specific adsorption** (ligand exchange) that is not easily reversed.

#### Soil pH

**Refresher: pH.** pH is the negative base-10 logarithm of hydrogen-ion activity:

$$pH=-\log_{10}[H^+]$$

A one-unit change represents a tenfold change in $H^+$ activity.

| Classification | pH Range (approx.) |
| --- | --- |
| Strongly acidic | Below 5.0 |
| Moderately acidic | 5.0–6.0 |
| Slightly acidic to neutral | 6.0–7.3 |
| Alkaline | Above 7.3 |
| Strongly alkaline (often sodic or calcareous) | Above 8.5 |

**Causes of acidity**: Leaching of base cations by high rainfall, nitrification of $NH_4^+$, organic acids, removal of basic cations in crops, root respiration ($CO_2$), and oxidation of sulfides.

$$NH_4^++2O_2\rightarrow NO_3^-+2H^++H_2O$$

**Causes of alkalinity**: Presence of carbonates (calcite, dolomite), low rainfall that limits leaching, and sodium carbonates in sodic soils.

**Effects of pH on nutrient availability**

| pH Condition | Effects |
| --- | --- |
| **Below about 5.5** | Al³⁺ and Mn²⁺ may reach toxic levels; P fixed by Fe and Al; Ca, Mg, K, and Mo less available; reduced microbial and rhizobial activity |
| **About 6.0–7.0** | Generally best overall availability |
| **Above about 7.5** | Fe, Mn, Zn, Cu, and B availability falls; P precipitates as calcium phosphates; Mo availability rises |

```mermaid
flowchart LR
    A["Soil pH"] --> B["Low pH: below 5.5"]
    A --> C["Near neutral: 6.0 to 7.0"]
    A --> D["High pH: above 7.5"]
    B --> E["Al and Mn toxicity; P, Ca, Mg, Mo limited"]
    C --> F["Broadest nutrient availability"]
    D --> G["Fe, Mn, Zn, Cu, B, P limited; Mo increased"]
```

#### Buffering and Lime Requirement

Soils resist pH change through **buffering** by the exchange complex, organic matter, carbonates, and Al hydroxides. Clay-rich and organic soils are more strongly buffered than sands.

- **Active acidity**: $H^+$ in the soil solution.
- **Exchangeable acidity**: $H^+$ and $Al^{3+}$ on exchange sites.
- **Residual acidity**: $H^+$ bound to organic matter and hydroxy-Al compounds.

**Liming reaction**:

$$CaCO_3+2H^+\rightarrow Ca^{2+}+H_2O+CO_2$$

**Example**

Estimate the calcium carbonate needed to neutralize $3.0\ \text{cmol}_c\text{ kg}^{-1}$ of exchangeable acidity in the top $15\ \text{cm}$ of a soil with $\rho_b=1.3\ \text{g cm}^{-3}$ (one hectare).

Step 1: Soil mass per hectare: $10{,}000\ \text{m}^2\times0.15\ \text{m}\times1300\ \text{kg m}^{-3}=1.95\times10^{6}\ \text{kg}$.

Step 2: Charge to neutralize: $3.0\ \text{cmol}_c\text{ kg}^{-1}=0.03\ \text{mol}_c\text{ kg}^{-1}$, so $0.03\times1.95\times10^{6}=58{,}500\ \text{mol}_c$.

Step 3: Each mole of $CaCO_3$ (100.09 g) neutralizes 2 mol of charge, so moles of $CaCO_3$ = $29{,}250\ \text{mol}$.

Step 4: Mass: $29{,}250\times100.09\ \text{g}=2.93\times10^{6}\ \text{g}=2.93\ \text{t}$.

**Output**

About $2.9\ \text{t ha}^{-1}$ of pure $CaCO_3$ would be needed in theory. Commercial lime has a **calcium carbonate equivalent (CCE)** below 100% and variable fineness, and soils are buffered by pools beyond exchangeable acidity, so actual recommendations come from lime requirement tests (for example, buffer pH methods) and are generally higher than this stoichiometric estimate.

#### Salinity and Sodicity

| Condition | Definition (common thresholds) | Effects |
| --- | --- | --- |
| **Saline soil** | Electrical conductivity of the saturation extract (EC$_e$) above about $4\ \text{dS m}^{-1}$ | Osmotic stress lowers soil water potential; ion-specific toxicity (Na⁺, Cl⁻, B) |
| **Sodic soil** | Exchangeable sodium percentage (ESP) above about 15% (or SAR above about 13) | Clay dispersion, poor structure, low infiltration, high pH |
| **Saline-sodic** | Both criteria | Combined effects |

$$ESP=\frac{\text{Exchangeable }Na^+}{CEC}\times100$$



$$SAR=\frac{[Na^+]}{\sqrt{\dfrac{[Ca^{2+}]+[Mg^{2+}]}{2}}}$$

where concentrations in SAR are in $\text{mmol}_c\text{ L}^{-1}$ (milliequivalents per litre).

**Example**

Irrigation water contains $Na^+=12\ \text{mmol}_c\text{ L}^{-1}$, $Ca^{2+}=3\ \text{mmol}_c\text{ L}^{-1}$, and $Mg^{2+}=2\ \text{mmol}_c\text{ L}^{-1}$. Calculate SAR.

Because the formula uses concentrations in $\text{mmol L}^{-1}$ for the standard form $SAR=\dfrac{Na}{\sqrt{(Ca+Mg)/2}}$, and Ca and Mg are divalent, convert to $\text{mmol L}^{-1}$: $Ca=1.5$, $Mg=1.0$ (since $3/2$ and $2/2$), while $Na=12$ (monovalent).

$$SAR=\frac{12}{\sqrt{(1.5+1.0)/2}}=\frac{12}{\sqrt{1.25}}=\frac{12}{1.118}=10.7\ (\text{mmol L}^{-1})^{1/2}$$

**Output**

SAR is about $10.7\ (\text{mmol L}^{-1})^{1/2}$. Water with this SAR can degrade structure in many soils, particularly at low salinity. The reported threshold values depend on the combination of SAR and EC. Reclamation of sodic soil typically uses **gypsum** ($CaSO_4\cdot2H_2O$) to replace exchangeable Na with Ca, followed by leaching.

$$2Na\text{-clay}+CaSO_4\rightarrow Ca\text{-clay}+Na_2SO_4$$

**Osmotic effect of salinity**: The osmotic potential of the soil solution can be estimated from EC (a common approximation is $\Psi_s\approx-0.036\times EC\ \text{(MPa, with EC in dS m}^{-1})$).

**Example**

For $EC_e=8\ \text{dS m}^{-1}$:

$$\Psi_s\approx-0.036\times8=-0.288\ \text{MPa}$$

**Output**

The salt-induced osmotic potential is about $-0.29\ \text{MPa}$, which adds to matric potential and forces plants to lower their own water potential further to extract water. This is why salinity mimics drought. The conversion factor is an approximation.

#### Soil Organic Matter (SOM)

SOM consists of living organisms, decomposing residues, and **humus** (stable, amorphous, dark colloidal material). In typical mineral topsoils it makes up about 1–6% by mass.

| Function | Mechanism |
| --- | --- |
| **Nutrient supply** | Mineralization releases N, P, and S from organic forms (about 95% of soil N and a large share of S and P are organic) |
| **CEC** | Humus carries a large negative charge per unit mass |
| **Aggregation** | Binding agents stabilize aggregates |
| **Water retention** | Increases water-holding capacity and infiltration, though effects depend on texture |
| **Buffering** | Resists pH change |
| **Chelation** | Forms soluble complexes with Fe, Zn, Cu, and Mn |
| **Energy source** | Supports microbial and faunal activity |
| **Carbon storage** | Soils are a major terrestrial carbon pool |

**C:N ratio and mineralization**

$$C{:}N=\frac{\text{mass of organic C}}{\text{mass of organic N}}$$

- Residues with **C:N below about 20–25** generally release (mineralize) mineral N as they decompose.
- Residues with **C:N above about 25–30** (for example, straw, sawdust) cause microbes to take up soil mineral N, a temporary **immobilization** that can induce N deficiency in crops.
- Stable humus has a C:N near 10–12.

**Example**

A soil has $2.5\%$ organic matter in the top $20\ \text{cm}$ ($\rho_b=1.25\ \text{g cm}^{-3}$). Assuming SOM is about 58% C (the van Bemmelen factor, so $OM\approx1.724\times C$) and a C:N of 11, estimate organic N per hectare.

Step 1: Soil mass: $10{,}000\times0.20\times1250=2.5\times10^{6}\ \text{kg}$.

Step 2: SOM mass: $0.025\times2.5\times10^{6}=62{,}500\ \text{kg}$.

Step 3: Organic C: $62{,}500\times0.58=36{,}250\ \text{kg C}$.

Step 4: Organic N: $36{,}250/11=3295\ \text{kg N}$.

**Output**

About $3300\ \text{kg N ha}^{-1}$ is held in organic form in the top 20 cm. If about 2% mineralizes each year, the annual release is roughly $66\ \text{kg N ha}^{-1}$. The mineralization rate varies widely with temperature, moisture, tillage, and residue quality, so this is an illustrative estimate.

#### Nutrient Pools and Availability

| Pool | Description | Availability Timescale |
| --- | --- | --- |
| **Soil solution** | Dissolved ions in contact with roots | Immediate |
| **Exchangeable and adsorbed** | Held on colloid surfaces | Fast (minutes to days) |
| **Organic and microbial** | In residues, SOM, and microbial biomass | Moderate (weeks to years) |
| **Mineral (primary and secondary minerals, precipitates)** | In crystal structures and precipitates | Slow (years to millennia) |

Typical soil solution concentrations: nitrate often 1–10 mM, K⁺ about 0.1–1 mM, and phosphate only about 1–10 µM, which explains why P is the most diffusion-limited major nutrient.

#### Redox Potential

In waterlogged soil, oxygen depletion lowers the redox potential (Eh), and microbes use alternative electron acceptors in a characteristic sequence:

| Order | Electron Acceptor | Product | Approximate Eh Range |
| --- | --- | --- | --- |
| 1 | $O_2$ | $H_2O$ | Above about +300 mV |
| 2 | $NO_3^-$ | $N_2$, $N_2O$ (denitrification) | About +250 to +100 mV |
| 3 | $Mn^{4+}$ | $Mn^{2+}$ | About +200 to +100 mV |
| 4 | $Fe^{3+}$ | $Fe^{2+}$ | About +100 to $-100$ mV |
| 5 | $SO_4^{2-}$ | $H_2S$ | About $-150$ to $-200$ mV |
| 6 | $CO_2$ | $CH_4$ (methanogenesis) | Below about $-200$ mV |

Eh ranges are approximate and overlap. Flooded rice soils can increase the availability of P and Fe (via reduction) while causing Zn deficiency and N loss.

### Biological Properties

#### Soil Organisms

| Group | Examples | Functions |
| --- | --- | --- |
| **Bacteria** | *Bacillus*, *Pseudomonas*, nitrifiers, rhizobia | Decomposition, N cycling, nitrogen fixation, nutrient solubilization |
| **Archaea** | Ammonia-oxidizing archaea | Nitrification, methanogenesis |
| **Fungi** | Saprotrophs, mycorrhizal fungi | Decomposition of lignin and cellulose, hyphal networks, P acquisition, aggregation |
| **Actinomycetes** | *Streptomyces*, *Frankia* | Decomposition of resistant compounds, antibiotics, actinorhizal N₂ fixation |
| **Protozoa** | Amoebae, flagellates, ciliates | Predation of bacteria, releasing N (the **microbial loop**) |
| **Nematodes** | Bacterial feeders, fungal feeders, predators, plant parasites | Nutrient cycling, population control, some are pests |
| **Microarthropods** | Mites, springtails | Shredding litter, grazing on fungi |
| **Earthworms** | *Lumbricus terrestris* | Burrow creation, mixing, casts rich in nutrients, aggregation |
| **Roots** | All plants | Exudation of carbon, rhizosphere engineering |

Microbial biomass is commonly in the range of 1–5% of soil organic carbon, and populations are concentrated in the **rhizosphere**, the thin zone of soil influenced by root exudates.

#### Nitrogen Transformations

| Process | Description |
| --- | --- |
| **Mineralization (ammonification)** | Organic N → $NH_4^+$ by heterotrophic microbes |
| **Immobilization** | Mineral N taken up into microbial biomass |
| **Nitrification** | $NH_4^+\rightarrow NO_2^-\rightarrow NO_3^-$ by ammonia and nitrite oxidizers (aerobic) |
| **Denitrification** | $NO_3^-\rightarrow NO_2^-\rightarrow NO\rightarrow N_2O\rightarrow N_2$ in anaerobic conditions |
| **Biological N₂ fixation** | $N_2\rightarrow NH_3$ by nitrogenase in rhizobia, *Frankia*, cyanobacteria, and free-living diazotrophs |
| **Leaching** | Loss of mobile $NO_3^-$ with drainage |
| **Volatilization** | Loss of $NH_3$ gas, especially from urea on high-pH soil |

#### Mycorrhizae and the Rhizosphere

- **Arbuscular mycorrhizae (AM)** colonize most herbaceous plants and extend root reach for P, Zn, and Cu.
- **Ectomycorrhizae (ECM)** associate with many temperate and boreal trees and mobilize N and P from organic sources.
- **Rhizosphere processes**: Root exudates (sugars, amino acids, organic acids, flavonoids), proton release, and enzyme secretion stimulate microbial activity and alter local pH and nutrient availability. Rhizosphere pH can differ from bulk soil by one pH unit or more depending on form of N taken up.

#### Biological Indicators of Soil Health

- **Microbial biomass carbon**, basal respiration, and enzyme activities (for example, dehydrogenase, phosphatase, urease).
- **Potentially mineralizable N**.
- **Earthworm abundance** and nematode community indices.
- **Mycorrhizal colonization** percentage.

### Integrated Soil Property Relationships

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 540" width="780" height="540" font-family="Arial, Helvetica, sans-serif">
<title>Soil Properties and Plant Supply (svg_diagram)</title>
<rect x="0" y="0" width="780" height="540" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Soil Properties and Plant Supply (svg_diagram)</text>

<rect x="30" y="55" width="220" height="250" rx="8" fill="#f4ece6" stroke="#5d4037" stroke-width="2" />
<text x="140" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="#3e2723">Three-phase system</text>
<rect x="50" y="95" width="180" height="60" fill="#a1887f" stroke="#3e2723" />
<text x="140" y="120" text-anchor="middle" font-size="12" fill="#ffffff">Solids (about 50%)</text>
<text x="140" y="138" text-anchor="middle" font-size="11" fill="#ffffff">minerals + organic matter</text>
<rect x="50" y="155" width="180" height="60" fill="#85c1e9" stroke="#1b4f72" />
<text x="140" y="180" text-anchor="middle" font-size="12" fill="#1b4f72">Water (about 25%)</text>
<text x="140" y="198" text-anchor="middle" font-size="11" fill="#1b4f72">soil solution</text>
<rect x="50" y="215" width="180" height="60" fill="#d6eaf8" stroke="#2874a6" />
<text x="140" y="240" text-anchor="middle" font-size="12" fill="#1b4f72">Air (about 25%)</text>
<text x="140" y="258" text-anchor="middle" font-size="11" fill="#1b4f72">varies with moisture</text>
<text x="140" y="296" text-anchor="middle" font-size="10" fill="#555555">Proportions of water and air vary</text>

<rect x="290" y="55" width="220" height="80" rx="8" fill="#fef5e7" stroke="#b9770e" stroke-width="2" />
<text x="400" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#7e5109">Physical</text>
<text x="400" y="100" text-anchor="middle" font-size="11" fill="#7e5109">Texture, structure, porosity,</text>
<text x="400" y="116" text-anchor="middle" font-size="11" fill="#7e5109">bulk density, water retention</text>
<rect x="290" y="150" width="220" height="80" rx="8" fill="#e8f6f3" stroke="#117864" stroke-width="2" />
<text x="400" y="175" text-anchor="middle" font-size="13" font-weight="bold" fill="#0e6251">Chemical</text>
<text x="400" y="195" text-anchor="middle" font-size="11" fill="#0e6251">pH, CEC, salinity, sodicity,</text>
<text x="400" y="211" text-anchor="middle" font-size="11" fill="#0e6251">nutrient pools, redox</text>
<rect x="290" y="245" width="220" height="80" rx="8" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="400" y="270" text-anchor="middle" font-size="13" font-weight="bold" fill="#1b4f72">Biological</text>
<text x="400" y="290" text-anchor="middle" font-size="11" fill="#1b4f72">Microbes, fauna, mycorrhizae,</text>
<text x="400" y="306" text-anchor="middle" font-size="11" fill="#1b4f72">organic matter turnover</text>

<line x1="250" y1="180" x2="285" y2="180" stroke="#555555" stroke-width="2" />
<polygon points="289,180 279,175 279,185" fill="#555555" />
<line x1="510" y1="95" x2="570" y2="170" stroke="#555555" stroke-width="2" />
<line x1="510" y1="190" x2="570" y2="190" stroke="#555555" stroke-width="2" />
<line x1="510" y1="285" x2="570" y2="210" stroke="#555555" stroke-width="2" />
<polygon points="574,190 564,185 564,195" fill="#555555" />

<rect x="575" y="120" width="180" height="150" rx="8" fill="#e9f7ef" stroke="#1e8449" stroke-width="2" />
<text x="665" y="145" text-anchor="middle" font-size="13" font-weight="bold" fill="#145a32">Plant outcomes</text>
<text x="665" y="170" text-anchor="middle" font-size="11" fill="#145a32">Root growth and depth</text>
<text x="665" y="190" text-anchor="middle" font-size="11" fill="#145a32">Water availability</text>
<text x="665" y="210" text-anchor="middle" font-size="11" fill="#145a32">Nutrient supply</text>
<text x="665" y="230" text-anchor="middle" font-size="11" fill="#145a32">Stress tolerance</text>
<text x="665" y="250" text-anchor="middle" font-size="11" fill="#145a32">Yield and quality</text>

<rect x="30" y="350" width="720" height="150" rx="8" fill="#f8f9f9" stroke="#7f8c8d" stroke-width="1.5" />
<text x="390" y="375" text-anchor="middle" font-size="13" font-weight="bold" fill="#333333">Typical management levers</text>
<text x="390" y="403" text-anchor="middle" font-size="12" fill="#333333">Texture: not changed in practice; adjust irrigation and fertilizer timing and amounts</text>
<text x="390" y="426" text-anchor="middle" font-size="12" fill="#333333">Structure: reduced tillage, cover crops, organic inputs, controlled traffic, avoid working wet soil</text>
<text x="390" y="449" text-anchor="middle" font-size="12" fill="#333333">Chemistry: liming (acidity), gypsum (sodicity), leaching (salinity), balanced fertilization</text>
<text x="390" y="472" text-anchor="middle" font-size="12" fill="#333333">Biology: residue return, rotations with legumes, mycorrhizal conservation</text>
</svg>

### Soil Classification and Major Soil Types

| USDA Soil Order | Key Features | Typical Setting |
| --- | --- | --- |
| **Mollisols** | Thick, dark, base-rich topsoil rich in organic matter | Temperate grasslands (prairies, steppes) |
| **Alfisols** | Clay accumulation in subsoil, moderately leached, fertile | Temperate deciduous forests |
| **Ultisols** | Highly weathered, acidic, low base saturation, clay-rich subsoil | Warm, humid regions |
| **Oxisols** | Very old and deeply weathered; Fe and Al oxides; low CEC | Tropical regions |
| **Vertisols** | High smectite clay; shrink–swell, deep cracks | Regions with distinct wet and dry seasons |
| **Aridisols** | Dry; may accumulate salts or carbonates | Deserts |
| **Entisols** | Little profile development | Recent deposits, steep slopes |
| **Inceptisols** | Weak horizon development | Young soils |
| **Spodosols** | Acidic, sandy; organic and Fe/Al accumulation in subsoil | Cool, humid coniferous forests |
| **Histosols** | Organic soils (peat) | Wetlands |
| **Andisols** | Volcanic ash origin; high water retention and P fixation | Volcanic regions |
| **Gelisols** | Permafrost | Polar and alpine regions |

[Inference: other systems such as the World Reference Base (WRB) use different names, with partial correspondence to USDA orders.]

### Soil Sampling and Analysis

| Property | Common Method | Notes |
| --- | --- | --- |
| **Texture** | Hydrometer (Bouyoucos), pipette method, laser diffraction, feel method | Based on Stokes' law for sedimentation |
| **Bulk density** | Core method, clod method | Oven-dry at 105 °C |
| **Water content** | Gravimetric (oven-drying), neutron probe, TDR or capacitance sensors | Convert to volumetric using bulk density |
| **Water retention curve** | Pressure plate and pressure membrane apparatus, tensiometers | Relates $\theta$ to matric potential |
| **Aggregate stability** | Wet sieving | Indicator of structure |
| **pH** | Glass electrode in 1:1 or 1:2 soil:water or 0.01 M $CaCl_2$ | $CaCl_2$ values are typically about 0.5 unit lower |
| **EC** | Conductivity meter, saturated paste or 1:5 extract | Indicates salinity |
| **CEC** | Ammonium acetate (pH 7), summation, or $BaCl_2$ methods | Method-dependent |
| **Organic matter** | Loss on ignition, Walkley–Black, dry combustion (CHN analyzers) | Dry combustion is considered the reference for total C |
| **Available P** | Olsen (bicarbonate), Bray, Mehlich-3 | Choose by soil pH and region |
| **Exchangeable cations (K, Ca, Mg, Na)** | Ammonium acetate extraction, ICP or atomic absorption | Standard |
| **Micronutrients** | DTPA extraction (Zn, Fe, Mn, Cu); hot water for B | Common for diagnostic testing |
| **Biological activity** | Microbial biomass (fumigation–extraction), respiration, enzyme assays, DNA sequencing | Research and soil health programs |

#### Stokes' Law for Particle Sedimentation

Sedimentation methods rely on Stokes' law for the terminal settling velocity of a sphere:

$$v=\frac{2(\rho_p-\rho_w)g\,r^2}{9\eta}$$

**Example**

Compute the settling velocity of a clay particle with diameter $2\ \mu\text{m}$ ($r=1\ \mu\text{m}$) in water at 20 °C ($\eta=1.0\times10^{-3}\ \text{Pa s}$, $\rho_p=2650$, $\rho_w=998\ \text{kg m}^{-3}$).

$$v=\frac{2\times(2650-998)\times9.81\times(1\times10^{-6})^2}{9\times1.0\times10^{-3}}=\frac{2\times1652\times9.81\times10^{-12}}{9\times10^{-3}}$$



$$v=\frac{3.241\times10^{-8}}{9\times10^{-3}}=3.60\times10^{-6}\ \text{m s}^{-1}\approx0.013\ \text{m h}^{-1}$$

**Output**

The particle settles about $1.3\ \text{cm}$ per hour (roughly $13\ \text{mm h}^{-1}$), which is why the clay fraction is read in a hydrometer test after hours of settling, while sand settles in seconds.

#### Sampling Considerations

1. Divide the field into uniform management units based on soil type, slope, crop history, and past management.
2. Collect 15–20 cores per composite sample at a consistent depth (commonly 0–15 or 0–20 cm for tilled soils), avoiding odd spots such as fence lines and manure piles.
3. Mix thoroughly, air-dry, and submit to a laboratory with a documented method.
4. Resample at regular intervals (for example, every 2–4 years) using the same depth and season for comparability.

### Computational Example: Soil Water Balance and Properties

The script below computes bulk density, porosity, plant-available water, and a simple daily bucket water balance with irrigation triggering. All values are illustrative.

```python
import numpy as np
import matplotlib.pyplot as plt

# ---------------- Basic soil properties ----------------
particle_density = 2.65   # g cm-3
core_volume = 100.0       # cm3
dry_mass = 130.0          # g

bulk_density = dry_mass / core_volume
porosity = 1.0 - bulk_density / particle_density
print(f"Bulk density = {bulk_density:.2f} g/cm3, porosity = {porosity:.3f}")

# ---------------- Water-holding parameters ----------------
theta_fc = 0.30     # m3 m-3
theta_pwp = 0.12    # m3 m-3
root_depth_mm = 800.0
mad = 0.5           # management allowable depletion

taw = (theta_fc - theta_pwp) * root_depth_mm    # total available water, mm
raw = mad * taw                                 # readily available water, mm
print(f"TAW = {taw:.0f} mm, RAW = {raw:.0f} mm")

# ---------------- Simple daily bucket model ----------------
rng = np.random.default_rng(42)
days = 90
et = 4.0 + 1.0 * np.sin(np.linspace(0, np.pi, days))     # crop ET (mm/day)
rain = np.where(rng.random(days) < 0.12, rng.uniform(5, 25, days), 0.0)

depletion = 0.0        # mm below field capacity
irrigation_depth = 40.0
depl_series, irrigation_events = [], []

for d in range(days):
    # Water stress coefficient: ET reduces once depletion exceeds RAW
    if depletion <= raw:
        ks = 1.0
    else:
        ks = max((taw - depletion) / (taw - raw), 0.0)
    etc_adj = et[d] * ks

    depletion = depletion + etc_adj - rain[d]
    depletion = min(max(depletion, 0.0), taw)   # cannot be negative (excess drains) or exceed TAW

    # Irrigate when depletion reaches RAW
    if depletion >= raw:
        depletion = max(depletion - irrigation_depth, 0.0)
        irrigation_events.append(d)

    depl_series.append(depletion)

print(f"Irrigation events on days: {irrigation_events}")

fig, ax = plt.subplots(1, 2, figsize=(11, 4))

# Panel 1: simple water retention curve (van Genuchten form)
psi = np.logspace(-1, 4, 200)   # matric suction in kPa (0.1 to 10000)
theta_r, theta_s, alpha, n = 0.05, 0.45, 0.02, 1.4   # alpha in 1/kPa
m = 1.0 - 1.0 / n
theta = theta_r + (theta_s - theta_r) / (1.0 + (alpha * psi) ** n) ** m
ax[0].semilogx(psi, theta)
ax[0].axvline(10, linestyle="--")      # about field capacity
ax[0].axvline(1500, linestyle="--")    # permanent wilting point
ax[0].set_xlabel("Matric suction (kPa)")
ax[0].set_ylabel("Volumetric water content (m3/m3)")
ax[0].set_title("Water retention curve (van Genuchten)")

# Panel 2: depletion time series
ax[1].plot(depl_series, label="Depletion (mm)")
ax[1].axhline(raw, linestyle="--", label="RAW")
for ev in irrigation_events:
    ax[1].axvline(ev, alpha=0.3)
ax[1].set_xlabel("Day")
ax[1].set_ylabel("Depletion below field capacity (mm)")
ax[1].set_title("Daily water balance")
ax[1].legend()

plt.tight_layout()
plt.show()
```

**Output**

The first printed lines are:



```
Bulk density = 1.30 g/cm3, porosity = 0.509
TAW = 144 mm, RAW = 72 mm
```

The irrigation days printed depend on the random rainfall sequence. The left plot shows water content declining as matric suction increases, falling steeply between roughly 10 and 1500 kPa, the range that spans field capacity to permanent wilting point. The right plot shows depletion rising during dry spells, dropping after rain or irrigation, and triggering irrigation at the RAW threshold. The van Genuchten parameters and the water-balance structure are simplified and illustrative, so real scheduling must use calibrated crop coefficients, measured soil data, and local weather.

### Soil Degradation and Conservation

| Issue | Cause | Consequence | Common Practices |
| --- | --- | --- | --- |
| **Erosion (water, wind)** | Bare soil, slope, intense rain, tillage | Loss of topsoil, nutrients, and SOM | Cover crops, contour farming, terraces, windbreaks, residue retention |
| **Compaction** | Heavy machinery, wet-soil traffic, livestock | Reduced porosity and rooting depth | Controlled traffic, avoid working wet soil, deep rooting crops |
| **Organic matter loss** | Intensive tillage, residue removal, drainage of organic soils | Poor structure, lower fertility, carbon emission | Reduced or no-till, cover crops, compost, manure, crop rotation |
| **Acidification** | Nitrogen fertilizer, leaching, crop removal | Al toxicity, nutrient imbalances | Liming, balanced fertilization |
| **Salinization and sodification** | Irrigation with poor-quality water, poor drainage, high evaporation | Osmotic stress, dispersion | Drainage, leaching, gypsum, salt-tolerant crops |
| **Nutrient depletion and imbalance** | Removal without replacement | Declining yields | Soil testing, balanced fertilization, recycling residues |
| **Contamination** | Heavy metals, pesticides, industrial waste | Toxicity, food-chain transfer | Source control, remediation, phytoremediation |
| **Biodiversity loss** | Monoculture, pesticide use, disturbance | Reduced functioning and resilience | Rotations, reduced disturbance, organic inputs |

#### Soil Loss Estimate (USLE)

The Universal Soil Loss Equation estimates mean annual soil loss:

$$A=R\cdot K\cdot LS\cdot C\cdot P$$

where $R$ is rainfall erosivity, $K$ is soil erodibility, $LS$ is slope length and steepness, $C$ is the cover-management factor, and $P$ is the support-practice factor.

**Example**

For $R=1500$, $K=0.03$, $LS=1.2$, $C=0.25$, and $P=0.8$ (units of the US customary system yield $\text{t ac}^{-1}\text{yr}^{-1}$ in the form used by the equation):

$$A=1500\times0.03\times1.2\times0.25\times0.8=10.8$$

**Output**

The predicted loss is about 10.8 units (in the unit system of the factors used). Reducing $C$ from 0.25 to 0.10 with cover crops lowers $A$ to about 4.3, a 60% reduction. USLE is an empirical average and does not capture gullies or single-event losses; revised versions (RUSLE) refine the factors.

### Common Misconceptions

- **"Clay soils drain well because they hold lots of water."** Clays hold large amounts of water, but much of it is tightly bound, and drainage through very small pores is slow.
- **"Sandy soils are the best for roots because they are loose."** Sands have excellent aeration, but low water and nutrient retention, so they often require frequent irrigation and split fertilization.
- **"Higher organic matter always means more plant-available water."** Organic matter improves structure and retention, but the magnitude of the effect depends on texture and is often smaller than commonly assumed.
- **"Soil pH 7 is optimal for all plants."** Optimal pH varies by species (for example, blueberries and azaleas prefer acidic soils at about pH 4.5–5.5, whereas alfalfa prefers near neutral).
- **"A high soil test value means a nutrient is plant-available."** Availability depends on pH, root access, moisture, and interactions, and tests must be interpreted with local calibrations.
- **"Compaction can be fixed with one pass of deep tillage."** Compaction often returns if the causes (traffic, wet-soil operations) are not removed.
- **"Soil is an inert medium."** Soil is a living system: biological activity drives nutrient cycling, aggregation, and disease suppression.
- **"Wilting point is the same for all plants."** The $-1.5\ \text{MPa}$ value is a convention, and many xerophytes can extract water at much more negative potentials.

### Conclusion

Soil properties form an interlinked system. Texture and structure determine pore space, water movement, and aeration. Organic matter, clay mineralogy, and pH govern cation exchange capacity, buffering, and nutrient availability. The balance of water between field capacity and wilting point defines the usable reservoir, while salinity, sodicity, acidity, and compaction can constrain roots even where nutrients are plentiful. A diverse community of soil organisms drives decomposition, nitrogen cycling, aggregation, and symbioses that supply nutrients to plants. Effective soil management combines laboratory and field diagnostics with practices that protect structure, build organic matter, correct chemical constraints, and match water and nutrient inputs to crop demand.

### Related Topics

- **Essential mineral nutrients and nutrient deficiencies**
- **Soil water potential and plant water uptake**
- **Cohesion–Tension theory and xylem transport**
- **Root structure, root hairs, and rhizosphere processes**
- **Mycorrhizal symbiosis and nitrogen fixation**
- **Nitrogen cycle and nutrient cycling**
- **Cation exchange, soil pH, and liming**
- **Soil salinity, sodicity, and reclamation**
- **Soil organic matter dynamics and carbon sequestration**
- **Soil classification and mapping**
- **Soil erosion and conservation agriculture**
- **Soil microbiology and the soil food web**