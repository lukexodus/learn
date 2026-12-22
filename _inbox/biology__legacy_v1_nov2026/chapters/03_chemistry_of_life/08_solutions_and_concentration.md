## Solutions and Concentration


### Overview

A **solution** is a homogeneous mixture in which one or more substances (the **solutes**) are dispersed at the molecular or ionic level within another substance (the **solvent**). In biology, the solvent is almost always water, giving an **aqueous solution**. Cytoplasm, blood plasma, interstitial fluid, plant sap, and culture media are all aqueous solutions of ions, small organic molecules, and macromolecules.

Quantifying how much solute is present in a given amount of solvent or solution is called **concentration**. Concentration determines reaction rates, the direction of diffusion and osmosis, enzyme activity, pH, and the preparation of reagents and media in the laboratory.

Water's polarity and hydrogen-bonding capacity make it an effective solvent. A *hydration shell* is the layer of oriented water molecules that surrounds a dissolved ion or polar molecule and keeps it dispersed.

```mermaid
flowchart TD
    A["Mixture"] --> B["Heterogeneous: visible phases"]
    A --> C["Homogeneous"]
    C --> D["Pure substance"]
    C --> E["Solution: solute plus solvent"]
    B --> F["Suspension: particles settle, e.g. blood cells in plasma"]
    B --> G["Colloid: dispersed particles, e.g. cytoplasm, milk"]
    E --> H["Electrolyte: dissociates into ions, e.g. NaCl"]
    E --> I["Nonelectrolyte: stays as molecules, e.g. glucose"]
    E --> J["Saturation state"]
    J --> K["Unsaturated"]
    J --> L["Saturated"]
    J --> M["Supersaturated, unstable"]
```

### Components and Types of Solutions

**Solute and solvent**

- The **solvent** is the component present in the larger amount (and, for solid or gas solutes, the one that retains its physical state). Water is the biological solvent.
- The **solute** is the component dissolved in the solvent. Solutes can be solids (salts, sugars), liquids (ethanol), or gases ($\mathrm{O_2}$, $\mathrm{CO_2}$).

**Solutions, colloids, and suspensions**

| Feature | True solution | Colloid | Suspension |
| --- | --- | --- | --- |
| Particle size | < ~1 nm | ~1 nm to ~1 µm | > ~1 µm |
| Appearance | Clear, transparent | Often cloudy, scatters light (Tyndall effect) | Turbid, opaque |
| Settles on standing | No | No | Yes |
| Passes through filter paper | Yes | Yes | No |
| Biological example | Glucose in blood plasma | Cytoplasm, protein solutions | Red blood cells in plasma |

Size boundaries are conventional and vary between textbooks.

**Electrolytes and nonelectrolytes**

- *Electrolytes* dissociate into ions in water and make the solution conduct electricity. Examples include NaCl, KCl, and $\mathrm{CaCl_2}$. Strong electrolytes dissociate essentially completely, while weak electrolytes (acetic acid, ammonia) dissociate only partly.
- *Nonelectrolytes* dissolve as intact molecules and do not conduct electricity. Examples are glucose, sucrose, and urea.

**Solubility and saturation**

*Solubility* is the maximum amount of solute that dissolves in a given amount of solvent at a specified temperature and pressure.

- **Unsaturated**: more solute can still dissolve.
- **Saturated**: the dissolved solute is in equilibrium with undissolved solute.
- **Supersaturated**: more solute is dissolved than the equilibrium solubility allows. This state is metastable and can crystallize suddenly.

**Factors affecting solubility**

| Factor | Effect |
| --- | --- |
| Temperature | Solubility of most solids in water increases with temperature. Solubility of gases decreases with temperature. |
| Pressure | Affects gas solubility only (Henry's law). Higher partial pressure increases dissolved gas. |
| Polarity ("like dissolves like") | Polar and ionic solutes dissolve in polar solvents. Nonpolar solutes dissolve in nonpolar solvents. |
| Presence of other solutes | Can raise or lower solubility (salting-out, common-ion effect). |

**Henry's law for dissolved gases**

$$C_g = k_H \, P_g$$

where $C_g$ is the dissolved gas concentration, $k_H$ is the Henry's law constant (dependent on gas, solvent, and temperature), and $P_g$ is the partial pressure of the gas. This explains why warm water holds less dissolved oxygen, which affects aquatic organisms, and why decompression changes the dissolved nitrogen in a diver's tissues.

### Ways of Expressing Concentration

Different disciplines use different units. The choice depends on whether the experiment depends on moles (reactions), mass (reagent preparation), or volume (dilutions).

**Summary of concentration units**

| Unit | Symbol | Definition | Formula |
| --- | --- | --- | --- |
| Molarity | $M$ | Moles of solute per liter of solution | $M = \dfrac{n}{V}$ |
| Molality | $m$ | Moles of solute per kilogram of solvent | $m = \dfrac{n}{m_{\text{solvent}}}$ |
| Mass percent | % (w/w) | Grams of solute per 100 g of solution | $\dfrac{m_{\text{solute}}}{m_{\text{solution}}} \times 100$ |
| Mass/volume percent | % (w/v) | Grams of solute per 100 mL of solution | $\dfrac{m_{\text{solute}}}{V_{\text{solution}}} \times 100$ |
| Volume percent | % (v/v) | Milliliters of solute per 100 mL of solution | $\dfrac{V_{\text{solute}}}{V_{\text{solution}}} \times 100$ |
| Mass concentration | g/L, mg/mL | Mass of solute per volume of solution | $\rho_i = \dfrac{m_i}{V}$ |
| Mole fraction | $\chi$ | Moles of component divided by total moles | $\chi_i = \dfrac{n_i}{\sum n}$ |
| Normality | $N$ | Equivalents of solute per liter | $N = \dfrac{\text{eq}}{V}$ |
| Osmolarity | Osm/L | Osmoles of particles per liter of solution | $\text{osmolarity} = i \cdot M$ |
| Osmolality | Osm/kg | Osmoles of particles per kilogram of solvent | $\text{osmolality} = i \cdot m$ |
| Parts per million / billion | ppm, ppb | Mass (or moles) of solute per $10^6$ or $10^9$ parts of solution | $\dfrac{m_{\text{solute}}}{m_{\text{solution}}} \times 10^6$ |

Note that the symbol $m$ is used both for molality and for mass. The distinction is made from context.

**Molarity**

Molarity is the most common concentration unit in biochemistry. A 1 M solution contains 1 mole of solute dissolved in enough solvent to make 1 L of total solution. Common biological subunits:

| Prefix | Symbol | Factor | Typical biological use |
| --- | --- | --- | --- |
| millimolar | mM | $10^{-3}$ M | Ion concentrations, buffers |
| micromolar | µM | $10^{-6}$ M | Second messengers, drug doses |
| nanomolar | nM | $10^{-9}$ M | Hormones, high-affinity ligands |
| picomolar | pM | $10^{-12}$ M | Very potent signaling molecules |

Because volume changes with temperature, molarity is slightly temperature-dependent. Molality, based on mass, is not.

**Mole and molar mass**

One **mole** contains $6.022 \times 10^{23}$ entities (Avogadro's number). The **molar mass** ($M_r$ or MW, in g/mol) is the mass of one mole of a substance. The number of moles is

$$n = \frac{m}{\text{MW}}$$

Biomolecule size is also expressed in **daltons (Da)**: 1 Da is 1/12 the mass of a carbon-12 atom, and a molecule with a mass of 50,000 Da has a molar mass of 50,000 g/mol (50 kDa).

### Converting Between Units

**Molarity from mass concentration**

$$M = \frac{\rho_i \ (\text{g/L})}{\text{MW} \ (\text{g/mol})}$$

**Molarity from percent (w/v)**

A 0.9% (w/v) solution contains 0.9 g per 100 mL, i.e., 9 g/L. For NaCl (MW 58.44 g/mol):

$$M = \frac{9\ \text{g/L}}{58.44\ \text{g/mol}} \approx 0.154\ \text{M}$$

This is **physiological saline** (about 154 mM NaCl).

**Molarity from mass percent and density**

$$M = \frac{\%\,(\text{w/w}) \times \rho \ (\text{g/mL}) \times 10}{\text{MW}}$$

where the factor of 10 converts g per 100 g of solution into g/L when density is expressed in g/mL.

*Example:* Concentrated HCl is about 37% (w/w) with a density of about 1.18 g/mL (typical values; check the reagent label). Its molarity is

$$M = \frac{37 \times 1.18 \times 10}{36.46} \approx 12.0\ \text{M}$$

### Preparing Solutions

**Preparing a solution of a given molarity from a solid**

1. Calculate the required mass: $m = M \times V \times \text{MW}$.
2. Weigh the solute on a balance.
3. Dissolve it in a volume of solvent that is *less* than the final volume, typically in a beaker.
4. Transfer quantitatively to a **volumetric flask** and rinse the beaker into it.
5. Add solvent until the bottom of the meniscus rests on the calibration mark.
6. Stopper and invert repeatedly to mix.

The final volume is set in a volumetric flask rather than by adding a fixed volume of solvent, because solute and solvent volumes are not strictly additive.

**Hydrated compounds**

When a reagent is a hydrate (for example $\mathrm{CuSO_4 \cdot 5H_2O}$), use the molar mass that includes the water of hydration, since the water contributes to the weighed mass.

**Safety note:** When diluting concentrated acids, add acid to water slowly rather than water to acid, to control heat release.

### Dilutions

**The dilution equation**

Diluting a solution adds solvent without changing the number of moles of solute:

$$C_1 V_1 = C_2 V_2$$

where $C_1, V_1$ are the concentration and volume of the stock solution and $C_2, V_2$ are those of the diluted solution. Both concentrations must use the same unit.

**Dilution factor**

$$\text{DF} = \frac{V_{\text{final}}}{V_{\text{aliquot}}} = \frac{C_{\text{stock}}}{C_{\text{final}}}$$

A "1:10 dilution" typically means 1 part sample plus 9 parts diluent (DF = 10). Some sources write "1:10" for 1 part plus 10 parts, so state the convention explicitly when reporting.

**Serial dilutions**

In a serial dilution, the same dilution factor is applied repeatedly, each step using the previous tube as the source. The overall dilution after $n$ steps is

$$\text{DF}_{\text{total}} = (\text{DF}_{\text{step}})^n$$

Serial dilutions are used in microbiology (counting colonies), immunology (antibody titers), and pharmacology (dose–response curves).

```mermaid
flowchart LR
    S["Stock sample"] -->|"1 mL into 9 mL, DF 10"| T1["Tube 1: 10^-1"]
    T1 -->|"1 mL into 9 mL"| T2["Tube 2: 10^-2"]
    T2 -->|"1 mL into 9 mL"| T3["Tube 3: 10^-3"]
    T3 -->|"1 mL into 9 mL"| T4["Tube 4: 10^-4"]
    T4 -->|"1 mL into 9 mL"| T5["Tube 5: 10^-5"]
```

**Stock-solution convention**

Laboratories commonly store concentrated stocks and dilute to a **working concentration** when needed. Stocks are labeled with an "X" factor, e.g., a "10X buffer" is diluted 1:10 to give a 1X working solution.

### Worked Examples

**Example 1: preparing 500 mL of 0.15 M glucose**

Glucose ($\mathrm{C_6H_{12}O_6}$) has MW = 180.16 g/mol.

$$m = 0.15\ \text{mol/L} \times 0.500\ \text{L} \times 180.16\ \text{g/mol} = 13.5\ \text{g}$$

Dissolve 13.5 g in water and bring the final volume to 500 mL in a volumetric flask.

**Example 2: dilution of a stock**

How can 250 mL of 20 mM Tris be made from a 1 M stock?

$$V_1 = \frac{C_2 V_2}{C_1} = \frac{(0.020\ \text{M})(250\ \text{mL})}{1\ \text{M}} = 5.0\ \text{mL}$$

Pipette 5.0 mL of stock into a flask and add water to a final volume of 250 mL.

**Example 3: calculation with code**

```python
def mass_needed(molarity, volume_L, mw):
    """Mass of solid solute (g) for a target molarity and volume."""
    return molarity * volume_L * mw

def dilution_volume(c_stock, c_final, v_final):
    """Volume of stock (same units as v_final) needed for a dilution."""
    return c_final * v_final / c_stock

def serial_dilution(c0, factor, steps):
    """Return a list of concentrations after each serial step."""
    return [c0 / (factor ** n) for n in range(1, steps + 1)]

print(f"Glucose mass: {mass_needed(0.15, 0.500, 180.16):.2f} g")
print(f"Tris stock volume: {dilution_volume(1.0, 0.020, 250):.2f} mL")
for i, c in enumerate(serial_dilution(1.0e9, 10, 5), start=1):
    print(f"Tube {i}: {c:.1e} cells/mL")
```

**Output**

```plaintext
Glucose mass: 13.51 g
Tris stock volume: 5.00 mL
Tube 1: 1.0e+08 cells/mL
Tube 2: 1.0e+07 cells/mL
Tube 3: 1.0e+06 cells/mL
Tube 4: 1.0e+05 cells/mL
Tube 5: 1.0e+04 cells/mL
```

**Example 4: counting bacteria by plating**

A culture is serially diluted 10-fold five times. Plating 0.1 mL from the $10^{-5}$ dilution gives 87 colonies. Colony-forming units (CFU) per mL of original culture:

$$\text{CFU/mL} = \frac{\text{colonies}}{V_{\text{plated}} \times \text{DF}^{-1}} = \frac{87}{0.1\ \text{mL} \times 10^{-5}} = 8.7 \times 10^{7}$$

Plates yielding about 30 to 300 colonies are conventionally considered countable.

**Example 5: converting mass concentration to molarity**

Human blood glucose of 90 mg/dL is

$$\frac{90\ \text{mg}}{100\ \text{mL}} = 0.90\ \text{mg/mL} = 0.90\ \text{g/L}$$



$$M = \frac{0.90\ \text{g/L}}{180.16\ \text{g/mol}} \approx 5.0 \times 10^{-3}\ \text{M} = 5.0\ \text{mM}$$

### Concentration and Osmotic Behavior

**Colligative properties**

*Colligative properties* depend on the **number** of dissolved particles and not on their identity. They include vapor-pressure lowering, boiling-point elevation, freezing-point depression, and **osmotic pressure**.

**Osmolarity and van 't Hoff factor**

*Osmolarity* counts all osmotically active particles. The van 't Hoff factor $i$ is the number of particles produced per formula unit when the solute dissolves.

| Solute | Ideal $i$ | 0.1 M solution: ideal osmolarity |
| --- | --- | --- |
| Glucose | 1 | 0.1 Osm/L |
| NaCl | 2 | 0.2 Osm/L |
| $\mathrm{CaCl_2}$ | 3 | 0.3 Osm/L |

Real $i$ values are lower than ideal at higher concentrations because of ion pairing and non-ideal behavior.

**Osmotic pressure (van 't Hoff equation)**

$$\Pi = iMRT$$

where $\Pi$ is osmotic pressure, $R$ is the gas constant (0.08206 L·atm/(mol·K)), and $T$ is absolute temperature. At 37 °C (310 K), a solution of 0.3 Osm/L gives approximately

$$\Pi \approx (0.3)(0.08206)(310) \approx 7.6\ \text{atm}$$

**Tonicity**

*Tonicity* describes the effect of a solution on cell volume and depends on solutes that cannot freely cross the membrane. It differs from osmolarity, which counts all particles.

| Solution relative to cell | Net water movement | Animal cell | Plant cell |
| --- | --- | --- | --- |
| Hypotonic | Into cell | Swells, may lyse | Becomes turgid (normal, supported by cell wall) |
| Isotonic | None (net) | No change | Flaccid |
| Hypertonic | Out of cell | Shrinks (crenation) | Plasmolysis |

Typical isotonic solutions for mammalian cells are about 0.9% (w/v) NaCl (about 154 mM, about 308 mOsm/L) and 5% (w/v) glucose for many clinical purposes. Human plasma osmolality is about 275 to 295 mOsm/kg. Urea is an example of a solute that raises osmolarity but may not raise tonicity, because it crosses many membranes readily.

**Example: red blood cells in different media**

- 0.9% NaCl: cells retain normal biconcave shape.
- 0.2% NaCl: water enters, cells swell and can burst (hemolysis).
- 3% NaCl: water leaves, cells shrink and become crenated.

### Concentration Gradients, Diffusion, and Equilibrium

A **concentration gradient** is a change in solute concentration across space. Solutes diffuse down their gradient (from high to low concentration) until concentrations equalize. Fick's first law describes the diffusion flux:

$$J = -D \frac{dC}{dx}$$

where $J$ is flux, $D$ is the diffusion coefficient, and $dC/dx$ is the concentration gradient. The negative sign indicates movement from high to low concentration.

Cells maintain nonequilibrium gradients using active transport. Typical mammalian values (approximate, vary by cell type):

| Ion | Extracellular (mM) | Intracellular (mM) |
| --- | --- | --- |
| $\mathrm{Na^+}$ | ~145 | ~12 |
| $\mathrm{K^+}$ | ~4 | ~140 |
| $\mathrm{Ca^{2+}}$ | ~1.8 (total ~2.5) | ~0.0001 (free) |
| $\mathrm{Cl^-}$ | ~110 | ~10 |

The steep $\mathrm{Ca^{2+}}$ gradient allows small changes in cytoplasmic calcium to function as a signal.

### Acids, Bases, and pH as a Concentration Scale

pH expresses hydrogen ion concentration on a logarithmic scale:

$$\mathrm{pH} = -\log_{10}[\mathrm{H^+}]$$

A change of one pH unit corresponds to a tenfold change in $[\mathrm{H^+}]$. In pure water at 25 °C, $K_w = [\mathrm{H^+}][\mathrm{OH^-}] = 1.0 \times 10^{-14}$.

For a weak acid $\mathrm{HA}$ with dissociation constant $K_a$, the Henderson–Hasselbalch equation relates pH to the ratio of conjugate base to acid:

$$\mathrm{pH} = \mathrm{p}K_a + \log_{10}\frac{[\mathrm{A^-}]}{[\mathrm{HA}]}$$

A **buffer** is a solution of a weak acid and its conjugate base that resists pH changes. Buffer capacity is greatest when $\mathrm{pH} \approx \mathrm{p}K_a$ and is usually effective within about $\pm 1$ pH unit of the $\mathrm{p}K_a$.

**Example: preparing a phosphate buffer at pH 7.4**

For the dihydrogen/monohydrogen phosphate pair, $\mathrm{p}K_a \approx 7.2$ at 25 °C:

$$7.4 = 7.2 + \log_{10}\frac{[\mathrm{HPO_4^{2-}}]}{[\mathrm{H_2PO_4^-}]}$$



$$\frac{[\mathrm{HPO_4^{2-}}]}{[\mathrm{H_2PO_4^-}]} = 10^{0.2} \approx 1.58$$

Mix the two phosphate species in a ratio of about 1.58 : 1 and adjust with a pH meter, since the actual $\mathrm{p}K_a$ varies with temperature and ionic strength.

Common biological buffers include phosphate, bicarbonate (blood), Tris, HEPES, and MES, chosen according to their $\mathrm{p}K_a$, temperature sensitivity, and potential interference with the reaction under study.

### Concentration in Enzyme and Binding Kinetics

Concentration determines how fast reactions proceed and how much binding occurs.

**Michaelis–Menten equation**

$$v = \frac{V_{\max}[S]}{K_m + [S]}$$

where $[S]$ is substrate concentration, $V_{\max}$ is the maximum rate, and $K_m$ is the substrate concentration at which $v = V_{\max}/2$.

**Dissociation constant**

For a reversible binding reaction $\mathrm{P} + \mathrm{L} \rightleftharpoons \mathrm{PL}$:

$$K_d = \frac{[\mathrm{P}][\mathrm{L}]}{[\mathrm{PL}]}$$

A smaller $K_d$ indicates tighter binding, and $K_d$ equals the ligand concentration at which half the binding sites are occupied.

**Example: fractional saturation**

At a ligand concentration equal to $K_d$, fractional occupancy is $\theta = [\mathrm{L}]/(K_d + [\mathrm{L}]) = 0.5$. At $[\mathrm{L}] = 9K_d$, $\theta = 0.9$.

### Measuring Concentration

**Spectrophotometry and the Beer–Lambert law**

$$A = \varepsilon \, l \, c$$

where $A$ is absorbance (unitless), $\varepsilon$ is the molar absorptivity (L·mol⁻¹·cm⁻¹), $l$ is the path length (cm, commonly 1 cm), and $c$ is concentration (mol/L). The relationship is linear over a limited range (often absorbance below about 1 to 1.5), and deviations occur at high concentrations.

**Example: DNA and protein concentration**

- For double-stranded DNA, an absorbance of 1.0 at 260 nm corresponds to approximately 50 µg/mL (a commonly used approximation).
- For a protein with a known extinction coefficient, $c = A_{280}/(\varepsilon l)$.

```python
def beer_lambert_conc(absorbance, epsilon, path_cm=1.0):
    """Concentration (mol/L) from absorbance."""
    return absorbance / (epsilon * path_cm)

# Example: A280 = 0.65, epsilon = 43,824 L/(mol*cm) (a protein-specific value)
c = beer_lambert_conc(0.65, 43824)
print(f"Concentration: {c*1e6:.1f} uM")
```

**Output**

```plaintext
Concentration: 14.8 uM
```

**Standard curves**

A standard curve plots signal (for example, absorbance in a colorimetric protein assay) against known concentrations. A fitted line, usually linear over a defined range, is then used to calculate the concentration of unknowns. Samples falling outside the calibrated range should be diluted and remeasured.

**Other methods**

| Method | Principle | Typical use |
| --- | --- | --- |
| Refractometry | Refractive index increases with solute concentration | Sugar content, serum protein |
| Osmometry | Freezing-point depression or vapor pressure | Osmolality of fluids |
| Titration | Reaction with a reagent of known concentration | Acid or base concentration |
| Chromatography/mass spectrometry | Separation then detection | Metabolites, drugs |
| Fluorometry | Fluorescence intensity | Low-abundance nucleic acids, proteins |

### Biological Applications

- **Intravenous fluids:** Normal saline (0.9% NaCl), lactated Ringer's, and 5% dextrose are formulated to match plasma osmolality or provide specific solutes.
- **Culture media:** Concentrations of salts, carbon sources, and nitrogen sources are specified in g/L or mM to support growth.
- **Molecular biology buffers:** Tris-EDTA, PBS (phosphate-buffered saline, often about 137 mM NaCl, 2.7 mM KCl, ~10 mM phosphate, pH about 7.4; formulations vary), and gel running buffers all rely on defined molar concentrations.
- **Plant physiology:** Soil-water solute concentrations determine water potential and root uptake.
- **Aquatic biology:** Salinity (g salt per kg seawater, about 35 for typical seawater), dissolved oxygen, and nutrient concentrations define habitats. Osmoregulation differs between freshwater and marine organisms.
- **Pharmacology:** Dose–response relationships and therapeutic windows are expressed as concentrations, such as $EC_{50}$ and $IC_{50}$.

### Common Pitfalls and Misconceptions

- **Confusing molarity with molality.** Molarity uses volume of *solution*, molality uses mass of *solvent*. The two differ more at high concentrations.
- **Adding solute to a fixed volume of solvent.** This gives a final volume greater than intended. Bring the solution to final volume in a volumetric flask.
- **Mixing units in $C_1V_1 = C_2V_2$.** Keep concentration units consistent on both sides, and volume units consistent on both sides.
- **Ignoring dissociation.** 1 M NaCl yields roughly 2 Osm/L (ideally), not 1.
- **Equating osmolarity with tonicity.** Tonicity depends on solutes that cannot cross the membrane.
- **Forgetting water of hydration** when computing molar mass.
- **Treating "1:10" ambiguously.** Always state whether it means a dilution factor of 10 or a ratio of parts.
- **Using Beer–Lambert outside its linear range,** which underestimates concentration.
- **Assuming pH changes linearly.** It is logarithmic, so a change of 3 pH units is a thousandfold change in $[\mathrm{H^+}]$.
- **Assuming the densities of dilute solutions equal 1 g/mL for concentrated ones.** For concentrated stocks, use the actual density.

### Accuracy Notes and Limitations

- Numerical values (physiological concentrations, osmolality ranges, extinction coefficients, $\mathrm{p}K_a$ values, reagent densities) are typical approximations. Actual values vary with temperature, ionic strength, species, tissue, and supplier. Verify against the reagent label or primary source for quantitative work.
- The ideal van 't Hoff equation and ideal $i$ values assume dilute, non-interacting solutes. Behavior in concentrated or crowded biological fluids may differ.
- The dsDNA conversion of 50 µg/mL per A260 unit is a standard approximation and depends on purity and the nucleic-acid type.
- Intracellular free concentrations (especially for ions such as $\mathrm{Ca^{2+}}$) depend on measurement method and cell state.

**Key Points**

- A solution consists of solute dispersed in solvent. Water is the principal biological solvent because of its polarity and hydrogen-bonding ability.
- Concentration can be expressed as molarity, molality, percent (w/w, w/v, v/v), mass concentration, mole fraction, normality, osmolarity, or ppm/ppb. The appropriate unit depends on the application.
- Molarity is $M = n/V$, and moles are calculated from mass using $n = m/\text{MW}$.
- Dilutions follow $C_1V_1 = C_2V_2$, and serial dilutions multiply the dilution factor at every step.
- Colligative properties, osmolarity, and tonicity determine how cells gain or lose water.
- pH is a logarithmic measure of $[\mathrm{H^+}]$, and buffers maintain pH near their $\mathrm{p}K_a$.
- Concentration controls diffusion, enzyme rates ($v = V_{\max}[S]/(K_m + [S])$), and binding ($K_d$).
- Spectrophotometry (Beer–Lambert law) and standard curves are core methods for determining concentration.

**Conclusion**

Solutions and concentration provide the quantitative language of biochemistry and cell physiology. Being able to convert between concentration units, prepare accurate solutions, perform dilutions, and reason about osmotic and pH effects allows reliable laboratory work and a mechanistic understanding of how cells regulate their internal chemistry.

**Related Topics**

- Properties of water and hydrogen bonding
- Acids, bases, pH, and buffer systems
- Osmosis, tonicity, and water potential
- Diffusion and membrane transport (passive and active)
- Enzyme kinetics and the Michaelis–Menten model
- Ligand binding and dissociation constants
- Spectrophotometry and the Beer–Lambert law
- Serial dilution and quantitative microbiology
- Preparation of culture media and laboratory buffers
- Colligative properties and osmometry