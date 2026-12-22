## Properties of Water


### Overview

Water ($\mathrm{H_2O}$) is the most abundant molecule in living cells, making up roughly 60% of adult human body mass and about 70–80% of typical cytoplasm (values vary by tissue, age, and organism). Its physical and chemical behavior is unusual for a molecule of its size. These properties follow from two molecular features: a **bent geometry** and **polar covalent bonds**. Together they allow water molecules to form extensive **hydrogen-bond networks**.

The chain of causation runs from molecular structure through intermolecular forces to emergent properties and finally to biological function:

```mermaid
flowchart TD
    A["Bent geometry plus polar O-H bonds"] --> B["Permanent molecular dipole"]
    B --> C["Hydrogen-bond network"]
    B --> H["High dielectric constant and hydration of solutes"]
    C --> D["Cohesion and surface tension"]
    C --> E["High specific heat and heat of vaporization"]
    C --> F["Open lattice in ice, lower density than liquid"]
    C --> G["Adhesion to polar surfaces"]
    D --> I["Water transport in xylem, capillarity"]
    G --> I
    E --> J["Thermal buffering of cells and ecosystems, evaporative cooling"]
    F --> K["Ice floats, aquatic habitats persist under ice"]
    H --> L["Universal solvent: ions, sugars, amino acids, proteins"]
    H --> M["Hydrophobic effect: membranes, protein folding"]
    B --> N["Autoionization: pH, buffers, proton transfer"]
```

### Molecular Structure of Water

**Atomic composition and geometry**

- One oxygen atom is covalently bonded to two hydrogen atoms. Each O–H bond is about 0.096 nm (96 pm) long in an isolated molecule.
- The H–O–H bond angle is about 104.5° in the gas phase, slightly less than the ideal tetrahedral angle of 109.5°. Oxygen's two lone pairs repel the bonding pairs more strongly than the bonding pairs repel each other.
- Oxygen is sp³-hybridized in a simple valence-bond description, so the four electron domains (two bonds, two lone pairs) are arranged roughly tetrahedrally while the molecular shape is **bent**.

**Polarity**

*Electronegativity* is an atom's tendency to attract shared electrons in a bond. Oxygen has a Pauling electronegativity of about 3.44 and hydrogen about 2.20, so the shared electrons are pulled toward oxygen. This produces a partial negative charge ($\delta^-$) on oxygen and partial positive charges ($\delta^+$) on each hydrogen.

Because the molecule is bent, the two bond dipoles do not cancel. The result is a net **dipole moment of about 1.85 debye (D)** for an isolated molecule. A linear $\mathrm{CO_2}$ molecule, whose bond dipoles do cancel, is nonpolar by comparison.

### Hydrogen Bonding

A **hydrogen bond** is a strong dipole–dipole attraction between a hydrogen atom covalently bound to a highly electronegative atom (N, O, or F) and a lone pair on another electronegative atom. It is an intermolecular attraction, not a covalent bond.

**Key characteristics in water**

- Each water molecule can act as a donor through its two hydrogens and as an acceptor through its two lone pairs, so it can form up to **four** hydrogen bonds.
- In ice (the common hexagonal form, Ice Ih), each molecule forms four hydrogen bonds in a tetrahedral lattice. In liquid water at ambient conditions the average is lower, roughly 3 to 3.6 per molecule, depending on the geometric definition and the simulation or experimental method used.
- The typical O···O distance is about 0.28 nm.
- Hydrogen-bond strength in liquid water is on the order of 10–25 kJ/mol (the value depends on how the bond is defined and measured). That is roughly 20 times weaker than the covalent O–H bond, with an average bond enthalpy near 460 kJ/mol.
- Individual hydrogen bonds in the liquid break and re-form on picosecond timescales (approximately 1–10 ps; the value is method-dependent). The network is therefore continuously rearranging, while on average it remains strongly connected.
- Hydrogen bonding is **cooperative**. Forming one bond slightly polarizes the molecules involved and strengthens neighboring bonds.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" role="img">
<title>Hydrogen Bonding Between Water Molecules (svg_diagram)</title>
<rect width="640" height="350" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Hydrogen Bonding Between Water Molecules (svg_diagram)</text>
<line x1="150" y1="140" x2="100" y2="200" stroke="#333333" stroke-width="4" />
<line x1="150" y1="140" x2="205" y2="195" stroke="#333333" stroke-width="4" />
<line x1="330" y1="255" x2="385" y2="200" stroke="#333333" stroke-width="4" />
<line x1="330" y1="255" x2="390" y2="290" stroke="#333333" stroke-width="4" />
<line x1="520" y1="170" x2="565" y2="225" stroke="#333333" stroke-width="4" />
<line x1="520" y1="170" x2="575" y2="140" stroke="#333333" stroke-width="4" />
<line x1="205" y1="195" x2="330" y2="255" stroke="#1f77b4" stroke-width="3" stroke-dasharray="8,6" />
<line x1="385" y1="200" x2="520" y2="170" stroke="#1f77b4" stroke-width="3" stroke-dasharray="8,6" />
<circle cx="150" cy="140" r="24" fill="#e74c3c" stroke="#7b241c" stroke-width="2" />
<circle cx="100" cy="200" r="14" fill="#f4f6f7" stroke="#555555" stroke-width="2" />
<circle cx="205" cy="195" r="14" fill="#f4f6f7" stroke="#555555" stroke-width="2" />
<circle cx="330" cy="255" r="24" fill="#e74c3c" stroke="#7b241c" stroke-width="2" />
<circle cx="385" cy="200" r="14" fill="#f4f6f7" stroke="#555555" stroke-width="2" />
<circle cx="390" cy="290" r="14" fill="#f4f6f7" stroke="#555555" stroke-width="2" />
<circle cx="520" cy="170" r="24" fill="#e74c3c" stroke="#7b241c" stroke-width="2" />
<circle cx="565" cy="225" r="14" fill="#f4f6f7" stroke="#555555" stroke-width="2" />
<circle cx="575" cy="140" r="14" fill="#f4f6f7" stroke="#555555" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111" text-anchor="middle">
<text x="150" y="145">O</text>
<text x="100" y="205">H</text>
<text x="205" y="200">H</text>
<text x="330" y="260">O</text>
<text x="385" y="205">H</text>
<text x="390" y="295">H</text>
<text x="520" y="175">O</text>
<text x="565" y="230">H</text>
<text x="575" y="145">H</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#7b241c" text-anchor="middle">
<text x="150" y="108">δ− (lone pairs)</text>
<text x="330" y="223">δ−</text>
<text x="520" y="138">δ−</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#444444" text-anchor="middle">
<text x="75" y="225">δ+</text>
<text x="220" y="222">δ+</text>
</g>
<text x="248" y="212" font-family="Arial, sans-serif" font-size="12" fill="#1f77b4" text-anchor="middle" transform="rotate(25 248 212)">hydrogen bond</text>
<text x="455" y="170" font-family="Arial, sans-serif" font-size="12" fill="#1f77b4" text-anchor="middle" transform="rotate(-12 455 170)">hydrogen bond</text>
<line x1="40" y1="322" x2="80" y2="322" stroke="#333333" stroke-width="4" />
<text x="90" y="326" font-family="Arial, sans-serif" font-size="12" fill="#111111">Covalent O–H bond (~460 kJ/mol)</text>
<line x1="310" y1="322" x2="350" y2="322" stroke="#1f77b4" stroke-width="3" stroke-dasharray="8,6" />
<text x="360" y="326" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hydrogen bond (~10–25 kJ/mol)</text>
</svg>

**Evidence for hydrogen bonding: anomalous boiling points**

Compare the boiling points of the Group 16 hydrides at 1 atm:

| Compound | Approx. boiling point (°C) |
| --- | --- |
| $\mathrm{H_2Te}$ | −2 |
| $\mathrm{H_2Se}$ | −41 |
| $\mathrm{H_2S}$ | −60 |
| $\mathrm{H_2O}$ | +100 |

Without hydrogen bonding, water (the lightest of the group) would be expected to boil near −80 °C. The roughly 180 °C discrepancy reflects the extra energy needed to disrupt its hydrogen-bond network.

### Summary of Key Physical Constants

Values are approximate, apply to pure water at 1 atm, and vary with temperature, pressure, dissolved solutes, and measurement method.

| Property | Typical value | Condition |
| --- | --- | --- |
| Melting point | 0 °C | 1 atm |
| Boiling point | 100 °C | 1 atm |
| Specific heat capacity (liquid) | 4.184 J/(g·°C) | ~25 °C |
| Specific heat capacity (ice) | ~2.09 J/(g·°C) | near 0 °C |
| Heat of fusion | ~334 J/g (6.01 kJ/mol) | 0 °C |
| Heat of vaporization | ~2257 J/g (40.65 kJ/mol) | 100 °C |
| Heat of vaporization | ~2442 J/g (~44 kJ/mol) | 25 °C |
| Surface tension | ~72 mN/m | 25 °C |
| Density maximum | ~0.99997 g/mL | ~3.98 °C |
| Density of ice | ~0.917 g/cm³ | 0 °C |
| Dielectric constant | ~78.4 | 25 °C |
| Viscosity | ~0.89 mPa·s | 25 °C |
| Thermal conductivity | ~0.6 W/(m·K) | ~20 °C |
| Ion product $K_w$ | $1.0 \times 10^{-14}$ | 25 °C |

### Cohesion and Adhesion

*Cohesion* is the attraction between molecules of the same substance. *Adhesion* is the attraction between molecules of different substances.

**Cohesion and surface tension**

- Hydrogen bonding makes water molecules cohere strongly.
- *Surface tension* is the energy required to increase the area of a liquid surface. Molecules at the air–water interface lack neighbors above them and are pulled inward and sideways, so the surface behaves like a stretched elastic film.
- Water has one of the highest surface tensions of common liquids (about 72 mN/m at 25 °C), and the value falls as temperature rises.
- Biological consequences include water striders walking on ponds, and the small, nearly spherical shape of droplets on waxy leaves.

**Adhesion and capillary action**

Water adheres to polar or charged surfaces such as glass, cellulose, and the walls of xylem vessels. Where adhesion exceeds cohesion, the liquid climbs the wall and forms a concave **meniscus**. The height of capillary rise in a narrow tube is given by Jurin's law:

$$h = \frac{2\gamma\cos\theta}{\rho g r}$$

where $\gamma$ is surface tension, $\theta$ is the contact angle, $\rho$ is liquid density, $g$ is gravitational acceleration, and $r$ is the tube radius.

**Cohesion–tension theory of xylem transport**

Capillary action alone cannot explain how water reaches the tops of tall trees. For realistic conduit radii it supports a column of only a few meters. The widely accepted explanation is the **cohesion–tension mechanism**:

1. Water evaporates from mesophyll cell walls and exits through stomata (**transpiration**).
2. Menisci in the cell-wall micropores generate negative pressure (tension).
3. Cohesion transmits this tension through continuous, unbroken water columns in the xylem.
4. Adhesion to the xylem walls helps prevent the column from breaking.
5. Water is pulled upward from the roots, with the sun's energy driving evaporation.

The system works while water columns remain intact. Air bubbles (**cavitation** or embolism) can interrupt the columns, and plants have anatomical and repair mechanisms that limit the damage.

### Thermal Properties

**High specific heat capacity**

*Specific heat* is the energy needed to raise the temperature of 1 g of a substance by 1 °C. Water's value, 4.184 J/(g·°C), is unusually high because added heat first goes into breaking and rearranging hydrogen bonds before it increases molecular kinetic energy. The heat transferred is

$$q = mc\Delta T$$

Consequences for biology:

- Cells and organisms experience smaller temperature swings.
- Large bodies of water moderate coastal climates.
- Blood distributes metabolic heat through the body with limited temperature change.

**High heat of vaporization and evaporative cooling**

*Heat of vaporization* is the energy needed to convert 1 g of liquid into vapor. Water's value (about 2.26 kJ/g at 100 °C and about 2.44 kJ/g at 25 °C) is very high because hydrogen bonds must be broken. When the fastest-moving molecules leave a surface, the remaining liquid cools. This **evaporative cooling** underlies sweating in mammals and transpirational cooling in leaves, and panting in some animals relies on the same principle.

**Heat of fusion and freezing**

Freezing releases about 334 J/g, so large water bodies resist freezing and thawing abruptly, which stabilizes environments.

### Density Anomaly and Ice

Most liquids are densest as solids. Water is densest as a liquid at about 4 °C.

- Above ~4 °C, increasing thermal motion expands the liquid as usual.
- Between ~4 °C and 0 °C, molecules begin organizing into larger, more ordered, more open hydrogen-bonded structures, and density decreases.
- In Ice Ih, every molecule is held in a tetrahedral lattice with open hexagonal channels, giving a density of about 0.917 g/cm³. Freezing therefore increases volume by roughly 9%.

**Ecological significance**

- Ice floats and forms an insulating layer on lakes and ponds.
- Liquid water persists beneath the ice, which allows aquatic organisms to survive winter.
- In temperate lakes, the 4 °C density maximum contributes to seasonal turnover (mixing) that redistributes oxygen and nutrients.

**Cellular significance**

Freezing can damage cells because expanding ice crystals can puncture membranes and concentrate solutes. Many organisms use antifreeze proteins, sugars such as trehalose, or glycerol to limit damage, with effectiveness depending on the species and the cooling rate.

### Water as a Solvent

**Why water dissolves many substances**

The high polarity of water and its **dielectric constant** (about 78 at 25 °C) allow it to weaken electrostatic attraction between charged particles. The dielectric constant measures how strongly a medium reduces the force between charges. Coulomb's law shows the effect:

$$F = \frac{q_1 q_2}{4\pi\varepsilon_0\varepsilon_r r^2}$$

A larger relative permittivity $\varepsilon_r$ gives a weaker force between ions.

**Hydration shells**

- When an ionic compound such as NaCl dissolves, water's $\delta^-$ oxygen atoms orient toward $\mathrm{Na^+}$ and its $\delta^+$ hydrogen atoms orient toward $\mathrm{Cl^-}$. Each ion becomes surrounded by a **hydration shell** (sphere of hydration).
- Polar molecules (sugars, alcohols, amino acids) dissolve because they form hydrogen bonds with water.

**Classification of molecules by water affinity**

| Class | Behavior | Examples |
| --- | --- | --- |
| Hydrophilic | Dissolve or interact readily with water through charges or polar groups | Glucose, ions, polar amino acid side chains |
| Hydrophobic | Are nonpolar and exclude water | Hydrocarbons, fatty-acid tails, nonpolar side chains such as leucine and valine |
| Amphipathic | Contain both hydrophilic and hydrophobic regions | Phospholipids, detergents, fatty acids |

**The hydrophobic effect**

Nonpolar molecules do not form hydrogen bonds with water. Water molecules around a nonpolar solute become more ordered, which lowers the entropy of the system. The overall free energy change is

$$\Delta G = \Delta H - T\Delta S$$

Near room temperature, the unfavorable entropy term dominates. Nonpolar groups therefore cluster together and minimize contact with water, and this clustering increases the entropy of the surrounding water. This tendency drives:

- Formation of **phospholipid bilayers** (hydrophilic heads face water, hydrophobic tails face inward) and micelles.
- **Protein folding**, in which nonpolar residues tend to be buried in the interior and polar residues remain on the surface.
- Assembly of multi-subunit protein complexes.

### Ionization, pH, and Chemical Reactivity

**Autoionization**

A very small fraction of water molecules transfer a proton to a neighbor:

$$2\,\mathrm{H_2O} \rightleftharpoons \mathrm{H_3O^+} + \mathrm{OH^-}$$

This is often simplified to $\mathrm{H_2O} \rightleftharpoons \mathrm{H^+} + \mathrm{OH^-}$. The equilibrium is described by the ion product of water:

$$K_w = [\mathrm{H^+}][\mathrm{OH^-}] = 1.0 \times 10^{-14} \quad (25\,^\circ\mathrm{C})$$

In pure water at 25 °C, $[\mathrm{H^+}] = [\mathrm{OH^-}] = 1.0 \times 10^{-7}$ M, so pH = 7. **Neutral pH depends on temperature.** At 37 °C, $K_w$ is larger (about $2.4 \times 10^{-14}$), and neutral pH is about 6.8.

$$\mathrm{pH} = -\log_{10}[\mathrm{H^+}]$$

**Proton mobility (Grotthuss mechanism)**

Protons move through water faster than their size would predict. Rather than a single $\mathrm{H^+}$ traveling the whole distance, protons effectively hop along hydrogen-bonded chains as bonds are broken and re-formed. The measured mobility of $\mathrm{H^+}$ in water is about seven times that of $\mathrm{Na^+}$. This mechanism is important for proton conduction in biological systems such as ATP synthase and proton channels.

**Buffers**

Weak acid/conjugate base pairs resist changes in pH. In blood, the carbon dioxide–bicarbonate system is the main buffer:

$$\mathrm{CO_2} + \mathrm{H_2O} \rightleftharpoons \mathrm{H_2CO_3} \rightleftharpoons \mathrm{H^+} + \mathrm{HCO_3^-}$$

**Water as a reactant and product**

| Process | Role of water |
| --- | --- |
| Hydrolysis (e.g., ATP → ADP + Pi, protein digestion) | Reactant; breaks bonds by adding $\mathrm{H}$ and $\mathrm{OH}$ |
| Condensation (dehydration synthesis, e.g., peptide-bond or glycosidic-bond formation) | Product; released when monomers are joined |
| Photosynthesis (light reactions) | Electron source; split to release $\mathrm{O_2}$, protons, and electrons |
| Aerobic respiration (oxidative phosphorylation) | Product; formed when oxygen is reduced |

### Other Physical Properties of Biological Relevance

**Transparency**

Liquid water is transparent to visible light, so sunlight can reach photosynthetic organisms in aquatic habitats and light can reach the retina through the watery media of the eye. Water absorbs strongly in the infrared and ultraviolet (UV) ranges. Red light is absorbed over a few meters, while blue light penetrates deepest in clear water.

**Viscosity and diffusion**

Water has a low viscosity (about 0.89 mPa·s at 25 °C), so solutes diffuse readily and cells can exchange materials. Cytoplasm is more viscous and crowded than pure water, so diffusion inside cells is slower than in bulk water (the magnitude varies by cell type and solute).

**Osmosis and water potential**

*Osmosis* is the net movement of water across a selectively permeable membrane toward the region of lower water potential (higher solute concentration). In plant physiology, water potential $\Psi$ has additive components:

$$\Psi = \Psi_s + \Psi_p$$

where $\Psi_s$ is solute (osmotic) potential and $\Psi_p$ is pressure potential. Solute potential is estimated by the van 't Hoff relation:

$$\Psi_s = -iCRT$$

where $i$ is the ionization constant, $C$ is molar concentration, $R$ is the pressure constant (0.008314 L·MPa/(mol·K)), and $T$ is absolute temperature.

### Practical Examples

**Example: heat absorbed by water compared with iron**

How much heat is required to warm 250 g of water from 20 °C to 37 °C, and how does that compare with the same mass of iron (specific heat about 0.449 J/(g·°C))?

```python
c_water = 4.184   # J/(g*C)
c_iron = 0.449    # J/(g*C)
mass = 250.0      # g
dT = 37.0 - 20.0  # C

q_water = mass * c_water * dT
q_iron = mass * c_iron * dT

print(f"Water: {q_water:.0f} J")
print(f"Iron:  {q_iron:.0f} J")
print(f"Ratio: {q_water / q_iron:.1f}")
```

**Output**

```plaintext
Water: 17782 J
Iron:  1908 J
Ratio: 9.3
```

Water stores about nine times more heat per gram at the same temperature change, which is why aqueous organisms and cells resist rapid temperature shifts.

**Example: evaporative cooling**

Suppose 100 g of sweat evaporates from the skin of a 70 kg person. At skin temperature, the heat of vaporization is about 2.43 kJ/g, so about 243 kJ is removed. Using an approximate whole-body specific heat of 3.47 kJ/(kg·°C), the body's heat capacity is about 243 kJ/°C. If all the heat were drawn from the body, the temperature would fall by roughly 1 °C. The figures are approximate and vary with the individual and conditions.

**Example: capillary rise and why it cannot lift water to a treetop**

```python
import math

def jurin(r_m, gamma=0.072, theta_deg=0.0, rho=997.0, g=9.81):
    return 2 * gamma * math.cos(math.radians(theta_deg)) / (rho * g * r_m)

for r in (500e-6, 10e-6, 1e-6):
    print(f"r = {r*1e6:g} um -> h = {jurin(r):.3f} m")
```

**Output**

```plaintext
r = 500 um -> h = 0.029 m
r = 10 um -> h = 1.472 m
r = 1 um -> h = 14.723 m
```

Even for very narrow tubes, capillarity (assuming perfect wetting, $\theta = 0$) lifts water only a few meters or less at realistic xylem sizes. This is why the cohesion–tension mechanism, rather than capillarity, accounts for water transport in tall trees.

**Example: pH values and hydrogen ion concentration**

- Pure water at 25 °C: $[\mathrm{H^+}] = 10^{-7}$ M, so pH = 7.
- Gastric fluid at pH 2: $[\mathrm{H^+}] = 10^{-2}$ M = 0.01 M.
- Arterial blood at pH 7.4: $[\mathrm{H^+}] = 10^{-7.4} \approx 4.0 \times 10^{-8}$ M (about 40 nM).
- The ratio of $[\mathrm{H^+}]$ in gastric fluid to blood is $10^{-2} / (4.0 \times 10^{-8}) \approx 2.5 \times 10^{5}$.

Because the pH scale is logarithmic, a difference of 5.4 pH units corresponds to a roughly 250,000-fold difference in $[\mathrm{H^+}]$.

**Example: bicarbonate buffer in blood**

The Henderson–Hasselbalch form for the bicarbonate system is

$$\mathrm{pH} = 6.1 + \log_{10}\frac{[\mathrm{HCO_3^-}]}{0.03 \times P_{\mathrm{CO_2}}}$$

with $[\mathrm{HCO_3^-}]$ in mM and $P_{\mathrm{CO_2}}$ in mmHg. For $[\mathrm{HCO_3^-}] = 24$ mM and $P_{\mathrm{CO_2}} = 40$ mmHg, the denominator is $0.03 \times 40 = 1.2$ mM, the ratio is 20, and $\log_{10} 20 \approx 1.30$, so pH $\approx 7.40$.

**Example: osmotic (solute) potential**

For a 0.1 M sucrose solution at 25 °C (298 K), with $i = 1$:

$$\Psi_s = -(1)(0.1)(0.008314)(298) \approx -0.25\ \text{MPa}$$

For 0.1 M NaCl, assuming complete dissociation ($i \approx 2$), the ideal estimate is about $-0.50$ MPa. Real values are somewhat less negative because of ion pairing and non-ideal behavior.

**Example: classroom demonstrations**

- *Surface tension:* Carefully float a small paper clip on water, then add a drop of detergent. The detergent, an amphipathic molecule, lowers surface tension and the clip sinks.
- *Cohesion:* Count how many drops of water fit on a penny before overflow. The dome shape results from cohesion and surface tension. Repeat with soapy water for comparison.
- *Capillary action:* Place the tip of a celery stalk or white carnation in colored water. Dye moves upward through the xylem, and the rate depends on humidity and transpiration.
- *Ice density:* Float an ice cube in water and mark the water line, then observe the level as the cube melts (it stays essentially unchanged, since floating ice displaces its own mass of water).

### Biological Significance Summary

| Property | Molecular basis | Biological role |
| --- | --- | --- |
| Cohesion | Hydrogen bonding among water molecules | Water column continuity in xylem, surface tension habitat |
| Adhesion | Hydrogen bonding with polar surfaces | Capillarity, wetting of cell walls, lubrication |
| High specific heat | Energy absorbed by hydrogen-bond rearrangement | Temperature stability of cells, organisms, and habitats |
| High heat of vaporization | Energy needed to break hydrogen bonds | Sweating, transpirational cooling |
| Ice less dense than liquid | Open tetrahedral lattice in ice | Aquatic life survives under ice |
| Solvent power | Polarity and high dielectric constant | Transport medium for ions and metabolites, site of biochemical reactions |
| Hydrophobic effect | Entropy gain when nonpolar groups cluster | Membranes, protein folding, macromolecular assembly |
| Autoionization | Proton transfer between molecules | pH, acid–base chemistry, proton gradients |
| Reactant/product | Chemical reactivity | Hydrolysis, condensation, photosynthesis, respiration |

### Common Misconceptions

- **"Hydrogen bonds are covalent bonds."** They are intermolecular attractions, much weaker than covalent bonds and constantly breaking and re-forming in liquid water.
- **"Water is a linear molecule."** It is bent (about 104.5°), and this bend is why it is polar.
- **"Pure water conducts electricity well."** Pure water is a poor conductor. Conductivity in natural water arises from dissolved ions.
- **"Neutral pH always equals 7."** Neutral pH, where $[\mathrm{H^+}] = [\mathrm{OH^-}]$, equals 7 only near 25 °C.
- **"Water dissolves everything."** Water dissolves ionic and polar substances well but excludes nonpolar substances such as oils.
- **"Surface tension is a physical skin."** It is a result of unbalanced intermolecular forces at the surface.
- **"Capillary action lifts water to the top of redwoods."** Capillarity contributes only at small heights. The cohesion–tension mechanism, driven by transpiration, is the principal explanation.

### Accuracy Notes and Limitations

- All numerical values are approximate and depend on temperature, pressure, dissolved solutes, isotopic composition, and measurement technique. Behavior in real biological fluids (high solute concentration, macromolecular crowding, confinement) may differ from that of pure bulk water.
- Descriptions of the average number, strength, and lifetime of hydrogen bonds in liquid water depend on the geometric or energetic criteria used and on the simulation model.
- Whether liquid water in the deeply supercooled state separates into two distinct liquid phases (the "liquid–liquid critical point" hypothesis) is still debated. [Unverified]
- Mechanistic details of cohesion–tension in plants are widely accepted, though aspects such as embolism repair remain under active research.

**Key Points**

- Water's bent shape and polar O–H bonds produce a net dipole and enable up to four hydrogen bonds per molecule.
- Hydrogen bonding explains water's cohesion, surface tension, high boiling point, high specific heat, and high heat of vaporization.
- Adhesion plus cohesion supports capillary action and, together with transpiration-driven tension, water transport in plants.
- Ice is less dense than liquid water because of an open hydrogen-bonded lattice, so aquatic habitats can remain liquid under ice.
- Water's polarity and high dielectric constant make it an excellent solvent for ions and polar molecules, while the hydrophobic effect shapes membranes and protein structure.
- Autoionization defines the pH scale, and water participates directly in hydrolysis, condensation, photosynthesis, and respiration.
- Quantitative relationships ($q = mc\Delta T$, Jurin's law, $K_w$, $\Psi = \Psi_s + \Psi_p$) let you predict water's behavior in biological systems.

**Conclusion**

Nearly every property of water that matters in biology traces back to polarity and hydrogen bonding. These two features explain why water is an effective solvent, a thermal buffer, a transport medium, a structural organizer of macromolecules, and an active chemical participant in metabolism. Understanding them provides the foundation for studying acids and bases, macromolecule structure, membrane biology, plant water relations, and the environmental conditions that make life possible.

**Related Topics**

- Polarity, electronegativity, and covalent bonding
- Hydrogen bonds and other non-covalent interactions (ionic, van der Waals, hydrophobic)
- Acids, bases, pH, and buffer systems
- Structure and function of carbohydrates, lipids, proteins, and nucleic acids
- Phospholipid bilayers and membrane transport
- Osmosis, tonicity, and water potential
- Transpiration and the cohesion–tension theory
- Thermoregulation and evaporative cooling
- Antifreeze proteins and cold tolerance
- Water in photosynthesis and cellular respiration