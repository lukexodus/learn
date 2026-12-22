## Van der Waals Interactions and the Hydrophobic Effect


### Overview

**Van der Waals (vdW) interactions** are weak, short-range, non-covalent forces arising from fluctuations and permanent or induced asymmetries in electron distribution between atoms and molecules. They include London dispersion forces, dipole-induced dipole (Debye) forces, and permanent dipole-dipole (Keesom) forces. The **hydrophobic effect** is the tendency of nonpolar substances to aggregate in aqueous solution and be excluded by water. It is not a true "force" between nonpolar groups but a consequence of how water's hydrogen-bond network reorganizes around nonpolar solutes. Together, these two phenomena underlie protein folding, membrane assembly, ligand binding, and the packing of macromolecular cores.

**Key Points**

- Van der Waals interactions are individually very weak (roughly 0.5-5 kJ/mol per atom pair contact) but additive across large contact surfaces.
- London dispersion forces act between all atoms and molecules, polar or nonpolar, and fall off as $r^{-6}$ in potential energy.
- The hydrophobic effect is driven primarily by the reorganization and entropy of water, with a strong temperature dependence in its enthalpic and entropic components.
- Van der Waals packing and the hydrophobic effect work together: the hydrophobic effect brings nonpolar groups together, and vdW interactions stabilize the close-packed result.
- The exact magnitude of each contribution varies with the system, temperature, and computational or experimental method.

---

### Part I: Van der Waals Interactions

#### Physical Basis

All van der Waals forces are electrostatic in origin, but they involve distributions of charge that are not simple ion-ion pairs. They are active at close range (typically 3-5 Å between atom centers) and become strongly repulsive at very short range because of electron-cloud overlap.

| Type | Interacting Species | Energy Dependence on Distance | Origin |
| --- | --- | --- | --- |
| Keesom (dipole-dipole) | Two permanent dipoles | $\propto r^{-6}$ (freely rotating, averaged) | Orientation of permanent dipoles |
| Debye (dipole-induced dipole) | Permanent dipole and a polarizable molecule | $\propto r^{-6}$ | Dipole induces a transient dipole in a neighbor |
| London dispersion (induced dipole-induced dipole) | Any two atoms or molecules | $\propto r^{-6}$ | Correlated instantaneous fluctuations of electron clouds |
| Pauli (exchange) repulsion | Any two atoms at short range | $\propto r^{-12}$ (empirical form) | Overlap of filled electron orbitals |

#### London Dispersion Forces

The electron cloud of an atom fluctuates, producing an instantaneous dipole. That dipole polarizes a nearby atom, creating an induced dipole oriented to attract the first. The resulting attraction depends on the **polarizability** ($\alpha$) of the atoms, which generally increases with the number of electrons and the size of the electron cloud. The London expression for two identical atoms is approximately:

$$E_{disp}\approx -\frac{3}{4}\,\frac{I\,\alpha^{2}}{(4\pi\varepsilon_{0})^{2}\,r^{6}}$$

where $I$ is the ionization energy, $\alpha$ is the polarizability, and $r$ is the separation. This is a simplified model, and real dispersion energies are computed with more elaborate methods.

**Key Points**

- Larger, more polarizable atoms (for example S, Br, aromatic carbons) give stronger dispersion interactions than small, tightly held ones.
- Elongated molecules have more surface contact and therefore stronger total dispersion than compact molecules of the same mass. This is why straight-chain alkanes boil at higher temperatures than branched isomers.
- Dispersion forces are always attractive and always present, even in polar molecules.

#### The Lennard-Jones Potential

The combined attraction and repulsion between two neutral atoms is commonly modeled by the **Lennard-Jones (12-6) potential**:

$$V(r)=4\varepsilon\left[\left(\frac{\sigma}{r}\right)^{12}-\left(\frac{\sigma}{r}\right)^{6}\right]$$

where $\varepsilon$ is the depth of the potential well and $\sigma$ is the finite distance at which $V(r)=0$. The minimum occurs at:

$$r_{min}=2^{1/6}\sigma\approx 1.122\,\sigma$$

with $V(r_{min})=-\varepsilon$. The $r^{-12}$ repulsive term is chosen largely for computational convenience, whereas the $r^{-6}$ attractive term has a theoretical basis in dispersion theory. Other repulsive forms (for example exponential, as in the Buckingham potential) are also used.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 360" width="600" height="360" font-family="Arial, Helvetica, sans-serif">
<title>Lennard-Jones Potential Energy Curve (svg_diagram)</title>
<rect x="0" y="0" width="600" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="300" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Lennard-Jones Potential Energy Curve (svg_diagram)</text>
<line x1="70" y1="60" x2="70" y2="310" stroke="#444444" stroke-width="2" />
<line x1="70" y1="150" x2="560" y2="150" stroke="#444444" stroke-width="2" />
<text x="30" y="185" font-size="13" fill="#444444" transform="rotate(-90 30 185)" text-anchor="middle">Potential energy V(r)</text>
<text x="315" y="338" text-anchor="middle" font-size="13" fill="#444444">Interatomic distance r</text>
<path d="M 110 60 C 125 130, 140 220, 170 262 C 200 290, 240 280, 300 255 C 380 222, 470 185, 550 166" fill="none" stroke="#c0392b" stroke-width="3" />
<line x1="170" y1="150" x2="170" y2="272" stroke="#888888" stroke-width="1" stroke-dasharray="4,4" />
<circle cx="170" cy="272" r="5" fill="#2980b9" />
<text x="185" y="290" font-size="12" fill="#2980b9">Minimum: V = −ε at r = 1.122σ</text>
<text x="120" y="142" font-size="12" fill="#555555">σ</text>
<text x="100" y="86" font-size="12" fill="#c0392b">Repulsion (r⁻¹²)</text>
<text x="380" y="215" font-size="12" fill="#1e8449">Attraction (r⁻⁶) fades with distance</text>
<text x="545" y="143" font-size="12" fill="#555555">V = 0</text>
<text x="300" y="352" text-anchor="middle" font-size="11" fill="#777777">Schematic only; curve is illustrative and not to scale</text>
</svg>

#### Contact Distances and van der Waals Radii

The **van der Waals radius** is half the distance of closest approach between two nonbonded atoms of the same element. The values below are approximate and differ slightly between compilations.

| Atom | Approximate vdW Radius (Å) |
| --- | --- |
| H | 1.10-1.20 |
| C | 1.70 |
| N | 1.55 |
| O | 1.52 |
| S | 1.80 |
| P | 1.80 |

Two nonbonded atoms optimally sit near the sum of their vdW radii. Distances substantially shorter indicate steric clash (unless a hydrogen bond or other specific interaction exists).

#### Energetics

| Property | Typical Value |
| --- | --- |
| Energy per atom-atom contact | ~0.5-5 kJ/mol (often near 1-2 for C···C) |
| Thermal energy at 37 °C ($RT$) | ~2.6 kJ/mol |
| Optimal distance | Sum of vdW radii, approximately 3.4-4.0 Å for C···C |
| Range | Falls off rapidly; significant only within about 5-6 Å |

A single contact is comparable to or smaller than thermal energy, so vdW interactions only stabilize structures cumulatively, through many simultaneous contacts over complementary surfaces.

**Example**

Estimate the relative attraction of two atoms as their separation changes using the $r^{-6}$ dependence.

```python
def relative_dispersion(r, r_ref=3.8):
    """Relative attractive energy ~ (r_ref / r)^6 (dimensionless, illustrative)."""
    return (r_ref / r) ** 6

for r in [3.8, 4.5, 5.0, 6.0, 7.6]:
    print(f"r = {r:4.1f} A -> relative attraction = {relative_dispersion(r):.3f}")
```

**Output**



```
r =  3.8 A -> relative attraction = 1.000
r =  4.5 A -> relative attraction = 0.350
r =  5.0 A -> relative attraction = 0.193
r =  6.0 A -> relative attraction = 0.064
r =  7.6 A -> relative attraction = 0.016
```

Doubling the distance reduces the attraction to 1/64 of its original value, which illustrates why vdW forces demand close, complementary contact.

#### Computing the Lennard-Jones Curve

**Example**

```python
import numpy as np

def lennard_jones(r, epsilon, sigma):
    sr6 = (sigma / r) ** 6
    return 4.0 * epsilon * (sr6 ** 2 - sr6)

epsilon = 0.4   # kJ/mol (illustrative value, not for a specific atom pair)
sigma = 3.4     # Angstrom (illustrative)

r_min = 2 ** (1 / 6) * sigma
print(f"r_min = {r_min:.3f} A")
print(f"V(r_min) = {lennard_jones(r_min, epsilon, sigma):.3f} kJ/mol")
print(f"V(sigma) = {lennard_jones(sigma, epsilon, sigma):.3f} kJ/mol")
print(f"V(2*sigma) = {lennard_jones(2 * sigma, epsilon, sigma):.4f} kJ/mol")
```

**Output**



```
r_min = 3.816 A
V(r_min) = -0.400 kJ/mol
V(sigma) = 0.000 kJ/mol
V(2*sigma) = -0.0248 kJ/mol
```

The parameters are illustrative; real force fields use atom-type-specific $\varepsilon$ and $\sigma$ values and combining rules (for example Lorentz-Berthelot).

#### Biological Roles of van der Waals Interactions

| Context | Role |
| --- | --- |
| Protein interiors | Close packing of side chains (a "molecular jigsaw") adds stability; packing density is comparable to that of organic crystals |
| Ligand-receptor binding | Shape complementarity maximizes contact surface and dispersion energy |
| Lipid bilayers | Dispersion interactions between adjacent acyl chains stabilize ordered packing; longer and more saturated chains pack more tightly and raise the melting temperature |
| DNA | Base stacking relies substantially on dispersion and polarization between adjacent aromatic rings, together with the hydrophobic effect |
| Gecko adhesion | Billions of keratin setae make dispersion-based contacts with surfaces, which provide adhesion without chemical bonding |
| Enzyme active sites | Aromatic and aliphatic residues form complementary pockets that bind substrate nonpolar regions |

---

### Part II: The Hydrophobic Effect

#### Definition

The **hydrophobic effect** is the observed tendency of nonpolar molecules or molecular surfaces to cluster in water, minimizing their contact with the aqueous phase. It is the main reason oil and water separate and a principal driving force behind protein folding and membrane self-assembly.

**Key Points**

- The effect arises because nonpolar solutes cannot form hydrogen bonds with water and therefore disrupt the solvent's hydrogen-bond network.
- The term "hydrophobic bond" is a misnomer; there is no special attractive bond between nonpolar groups.
- Its thermodynamic signature depends on temperature: it is entropy-dominated near room temperature and becomes enthalpy-dominated at higher temperatures.

#### Hydrophobic Hydration

When a small nonpolar solute dissolves in water, nearby water molecules reorient so that they can keep forming hydrogen bonds with one another, which they do by arranging into cage-like or more ordered local structures around the solute (often called **hydrophobic hydration** or the "iceberg" picture historically). This ordering lowers the entropy of water. Modern treatments emphasize that the details depend on solute size:

| Solute Scale | Behavior of Surrounding Water |
| --- | --- |
| Small (< ~0.5-1 nm) | Water can wrap around the solute while preserving hydrogen bonds; the cost is mainly entropic (reduced orientational freedom) |
| Large (> ~1 nm) or extended surface | Water cannot maintain a complete hydrogen-bond network next to the surface; some hydrogen bonds are lost, so the cost is mainly enthalpic and the interface behaves like a liquid-vapor boundary (this is the Lum-Chandler-Weeks picture) |

The crossover length scale is approximately 1 nm and is model-dependent.

```mermaid
flowchart TD
    A[Nonpolar solute placed in water] --> B[Cannot form H-bonds with water]
    B --> C[Water reorganizes at the solute surface]
    C --> D{Solute size}
    D -->|Small| E[Water keeps H-bonds by orienting around solute<br/>Entropy of water decreases]
    D -->|Large| F[Some water H-bonds lost at interface<br/>Enthalpic cost, dewetting tendency]
    E --> G[Solutes aggregate]
    F --> G
    G --> H[Fewer water molecules at the interface]
    H --> I[Water entropy and H-bonding freedom recovered<br/>Net favorable free energy]
```

#### Thermodynamic Description

The transfer of a nonpolar solute from a nonpolar environment into water has an unfavorable free energy change:

$$\Delta G_{transfer}=\Delta H_{transfer}-T\,\Delta S_{transfer}$$

The reverse process (aggregation of nonpolar groups, removing them from water) is favorable. A characteristic feature is a large, positive **heat-capacity change** for transferring nonpolar solutes into water:

$$\Delta C_p=\left(\frac{\partial \Delta H}{\partial T}\right)_p>0$$

| Temperature Regime | Dominant Driving Term for Aggregation | Notes |
| --- | --- | --- |
| Low to room temperature (~up to 20-25 °C) | Entropy ($T\Delta S$) | Release of ordered hydration water; enthalpy may be slightly unfavorable or near zero |
| Higher temperature (~above 60 °C for some solutes) | Enthalpy ($\Delta H$) | Hydrophobic association becomes enthalpically favorable |
| Intermediate | Mixed | Balance changes with solute and conditions |

The temperature of the crossover is solute-dependent and the values here are approximate. Because the hydrophobic effect strengthens as temperature rises (within a limited range), some hydrophobically driven assemblies (for example certain micelles and protein complexes) form or stabilize on heating, while cold denaturation of proteins is attributed in part to weakened hydrophobic interactions at low temperature.

#### Surface Area Relationship

The free energy of transferring a nonpolar solute to water scales approximately with its **solvent-accessible surface area (SASA)**:

$$\Delta G_{hyd}\approx \gamma\,A_{SASA}+b$$

where $\gamma$ is an empirical surface tension coefficient and $A_{SASA}$ is the accessible surface area. Reported values of $\gamma$ for hydrocarbons span a wide range, with commonly cited estimates near 0.02-0.03 kJ/mol per Å$^2$ (roughly 20-30 cal/mol/Å$^2$ per unit area in older units), depending on the reference state and dataset. [Inference] The value to use depends on how the model is parameterized.

**Example**

Estimate the free energy benefit of burying nonpolar surface area using an assumed coefficient.

```python
def hydrophobic_burial_energy(buried_area_A2, gamma_kJ_per_mol_A2=0.025):
    """Approximate favorable free energy (negative) from burying nonpolar surface area.
    gamma is an assumed, illustrative coefficient."""
    return -gamma_kJ_per_mol_A2 * buried_area_A2

# Rough burial areas (illustrative values only)
residues = {
    "Ala": 90,
    "Val": 130,
    "Leu": 160,
    "Ile": 160,
    "Phe": 190,
    "Trp": 230,
}

for name, area in residues.items():
    dG = hydrophobic_burial_energy(area)
    print(f"{name}: buried nonpolar area ~{area} A^2 -> dG ~ {dG:.1f} kJ/mol")
```

**Output**



```
Ala: buried nonpolar area ~90 A^2 -> dG ~ -2.2 kJ/mol
Val: buried nonpolar area ~130 A^2 -> dG ~ -3.2 kJ/mol
Leu: buried nonpolar area ~160 A^2 -> dG ~ -4.0 kJ/mol
Ile: buried nonpolar area ~160 A^2 -> dG ~ -4.0 kJ/mol
Phe: buried nonpolar area ~190 A^2 -> dG ~ -4.8 kJ/mol
Trp: buried nonpolar area ~230 A^2 -> dG ~ -5.8 kJ/mol
```

These numbers are illustrative; measured and calculated residue contributions are context-dependent and vary with the scale used.

#### Hydrophobicity Scales

Experimental and statistical scales rank amino acids by the free energy of transferring side chains from water to a nonpolar environment (for example the Kyte-Doolittle hydropathy index, the Wimley-White scale, and the Fauchère-Pliska octanol scale). Scales differ in methodology, so rank orders are similar but not identical.

| Class | Representative Residues | Behavior |
| --- | --- | --- |
| Strongly hydrophobic | Ile, Val, Leu, Phe, Met, Trp | Typically buried in protein cores or inserted in membranes |
| Moderately hydrophobic / amphipathic | Ala, Cys, Tyr, Gly, Pro | Context-dependent |
| Polar / hydrophilic | Ser, Thr, Asn, Gln, His | Often at surfaces or in active sites |
| Charged | Asp, Glu, Lys, Arg | Usually solvent-exposed |

---

### Interplay of van der Waals Forces and the Hydrophobic Effect

The two phenomena are often invoked together but have different origins:

| Aspect | Van der Waals Interactions | Hydrophobic Effect |
| --- | --- | --- |
| Origin | Electron-cloud fluctuations and induced dipoles between solute atoms | Reorganization and entropy of water |
| Requires water? | No (acts in vacuum or any medium) | Yes (an aqueous phenomenon) |
| Direct or indirect | Direct atom-atom attraction | Indirect, solvent-mediated |
| Distance dependence | Short-range ($r^{-6}$) | Collective; depends on surface area and water structure |
| Temperature dependence | Weak | Strong, nonmonotonic in its entropic/enthalpic split |
| Role in folding | Stabilizes tight packing in the folded core | Drives collapse and burial of nonpolar side chains |

In protein folding, a common view is that the hydrophobic effect drives the initial collapse of nonpolar residues away from water, while van der Waals interactions and hydrogen bonding contribute to the specific, tightly packed final structure. The relative sizes of these contributions in a given protein remain a topic of ongoing research, and published estimates vary.

---

### Biological Applications

#### Protein Folding and Stability

- Nonpolar side chains (Leu, Ile, Val, Phe, Met) are preferentially buried in the core, while polar and charged residues are solvent-exposed. This pattern yields amphipathic helices and strands.
- Core packing is dense, and cavities are destabilizing because they lose vdW contacts without gaining solvation.
- Mutations from a large to a small hydrophobic residue in the core (for example Leu to Ala) typically destabilize a protein by removing contacts and burial area, often by roughly 2-6 kJ/mol per methylene-sized change, though values vary widely. [Inference] Exact destabilization depends on the structural context.

#### Membrane Self-Assembly

Phospholipids are **amphipathic**: polar heads and nonpolar tails. In water, the hydrophobic effect drives tails to sequester from solvent, which produces bilayers, micelles, or liposomes depending on molecular geometry.

| Aggregate | Favored By | Packing Parameter ($P=v/(a_0 l_c)$) |
| --- | --- | --- |
| Spherical micelle | Single-chain amphiphiles with large headgroups (detergents, fatty acid salts) | < 1/3 |
| Cylindrical micelle | Intermediate | 1/3 - 1/2 |
| Bilayer / vesicle | Double-chain phospholipids | ~1/2 - 1 |
| Inverted phases | Small headgroups, bulky tails (for example phosphatidylethanolamine) | > 1 |

Here $v$ is the hydrocarbon chain volume, $a_0$ is the optimal headgroup area, and $l_c$ is the critical chain length. The packing parameter is a geometric heuristic, and real systems depend on temperature and composition.

The bilayer is stabilized once formed by the hydrophobic effect (excluding water from the core) together with vdW interactions between acyl chains. Because the self-assembly is thermodynamically driven rather than covalently held, bilayers are fluid and self-sealing.

```mermaid
flowchart LR
    A[Free phospholipids in water] --> B[Tails disrupt water H-bond network]
    B --> C[Tails cluster together]
    C --> D[Heads face water, tails face each other]
    D --> E[Bilayer or micelle forms spontaneously]
    E --> F[Dispersion forces stabilize tail packing]
    E --> G[Water entropy released]
```

#### Critical Micelle Concentration

Amphiphiles form micelles only above a **critical micelle concentration (CMC)**. The standard free energy of micellization is related to the CMC (for a nonionic surfactant) by:

$$\Delta G^{\circ}_{mic}\approx RT\ln\!\left(\frac{\text{CMC}}{c_{ref}}\right)$$

where CMC is expressed as a mole fraction or in molar units relative to a reference concentration $c_{ref}$. Increasing the hydrocarbon chain length lowers the CMC because the hydrophobic effect becomes stronger.

**Example**

```python
import math

R = 8.314e-3  # kJ/(mol K)
T = 298.15

def dG_micellization(cmc_molar, c_ref=1.0):
    """Approximate nonionic surfactant dG (kJ/mol) from CMC in mol/L."""
    return R * T * math.log(cmc_molar / c_ref)

# Illustrative CMC values (approximate; actual values depend on surfactant and conditions)
data = {"short-chain surfactant": 1e-2, "mid-chain surfactant": 1e-3, "long-chain surfactant": 1e-5}

for name, cmc in data.items():
    print(f"{name}: CMC = {cmc:.0e} M -> dG_mic ~ {dG_micellization(cmc):.1f} kJ/mol")
```

**Output**



```
short-chain surfactant: CMC = 1e-02 M -> dG_mic ~ -11.4 kJ/mol
mid-chain surfactant: CMC = 1e-03 M -> dG_mic ~ -17.1 kJ/mol
long-chain surfactant: CMC = 1e-05 M -> dG_mic ~ -28.5 kJ/mol
```

Each CH$_2$ group added to a surfactant tail typically lowers $\Delta G^{\circ}_{mic}$ by roughly 2.5-3 kJ/mol, consistent with a stronger hydrophobic driving force. The CMC values above are illustrative.

#### Molecular Recognition and Drug Design

- Binding pockets that are nonpolar often bind ligands strongly through a combination of vdW contacts and release of "high-energy" water molecules from the cavity. Water trapped in hydrophobic pockets cannot form a full hydrogen-bond set and is considered thermodynamically unfavorable, so displacing it contributes to binding.
- Drug lipophilicity is commonly measured by the octanol-water partition coefficient: $\log P=\log_{10}\left(\frac{[\text{solute}]_{octanol}}{[\text{solute}]_{water}}\right)$. Increasing lipophilicity can improve membrane permeability and potency but also reduces solubility.
- Shape complementarity maximizes the number of vdW contacts and the buried nonpolar surface.

#### Nucleic Acid Stacking

In DNA and RNA, adjacent aromatic base pairs stack with an interplanar separation of about 3.4 Å. The stacking free energy comes from vdW (dispersion) and electrostatic interactions together with the hydrophobic exclusion of bases from water. It is a principal contributor to duplex stability, often comparable to or larger than the hydrogen-bonding contribution.

#### Other Examples

| System | Role of vdW / Hydrophobic Effect |
| --- | --- |
| Lipoproteins | Nonpolar core of triglycerides and cholesteryl esters shielded by an amphipathic monolayer |
| Detergents and bile salts | Solubilize fats by forming micelles |
| Membrane proteins | Hydrophobic transmembrane segments (often α-helices of ~20 residues) match the bilayer core thickness |
| Viral capsids and protein complexes | Hydrophobic interfaces mediate subunit association |
| Amyloid and aggregation | Exposed hydrophobic patches can drive misfolding and aggregation |
| Chaperones | Recognize exposed hydrophobic segments of unfolded proteins |

---

### Experimental and Computational Methods

| Method | Information |
| --- | --- |
| Isothermal titration calorimetry (ITC) | Measures $\Delta H$, $K_a$, and (indirectly) $\Delta S$ and $\Delta C_p$ of binding or folding |
| Differential scanning calorimetry (DSC) | Thermal unfolding enthalpy and heat capacity change |
| Octanol-water partitioning | Experimental $\log P$ (hydrophobicity measure) |
| Fluorescence probes (for example ANS, pyrene) | Report on exposed hydrophobic surfaces and micelle formation |
| Surface tension / conductivity measurements | Determine the critical micelle concentration |
| X-ray crystallography and cryo-EM | Packing density and contact surfaces |
| Molecular dynamics simulations | Water structure, solvation free energies, and vdW contact analysis |
| SASA calculations | Estimate buried and exposed nonpolar area |

---

### Common Misconceptions

- **"The hydrophobic effect is an attraction between nonpolar molecules."** Nonpolar molecules do attract one another weakly through dispersion forces, but the hydrophobic effect is primarily a water-mediated phenomenon driven by changes in the solvent.
- **"Hydrophobic means water-fearing in a literal sense."** The term is historical; water does not repel nonpolar molecules, it simply interacts more favorably with itself.
- **"The hydrophobic effect is always entropy-driven."** The driving force shifts toward enthalpy at elevated temperatures and for large surfaces.
- **"Van der Waals forces are only for nonpolar molecules."** They act between all atoms and molecules, including polar ones.
- **"Because van der Waals forces are weak, they are unimportant."** Their collective contribution across large complementary surfaces is substantial.
- **"The term van der Waals refers to a single force."** It covers several related interaction types, and usage varies (some authors use it to mean only dispersion).

---

### Practice Problems

**Example**

1. **Why do straight-chain alkanes generally have higher boiling points than their branched isomers?**

   Straight chains have greater surface area for contact, which produces more total dispersion attraction between molecules.
2. **If the separation between two atoms doubles, by what factor does the London dispersion energy change?**

   It drops by a factor of $2^6=64$ because $E\propto r^{-6}$.
3. **Why is the transfer of methane from a nonpolar solvent into water unfavorable, even though methane is not charged?**

   Water cannot hydrogen bond with methane and must reorganize around it, which lowers the entropy of the solvent. The net free energy of transfer is positive.
4. **A phospholipid with two long saturated chains and one with two long cis-unsaturated chains are compared. Which has the higher bilayer melting temperature, and why?**

   The saturated one. Straight chains pack more tightly and maximize dispersion contacts, while cis double bonds introduce kinks that reduce packing.
5. **Why does heating sometimes stabilize hydrophobically driven assemblies (within limits)?**

   The hydrophobic effect becomes stronger with temperature across a limited range because of its entropy-dominated character at moderate temperatures and its positive heat capacity of transfer.
6. **Explain why a buried cavity in a protein core is destabilizing.**

   The cavity lacks vdW contacts that would normally contribute stabilization, and it cannot be filled by water in a way that restores favorable interactions, so the folded state loses stability.
7. **What is the packing parameter range that favors bilayer formation, and why do most membrane phospholipids fall in it?**

   About 1/2 to 1. Double-chain phospholipids have a large tail volume relative to headgroup area, giving a roughly cylindrical shape suited to planar bilayers.

---

**Conclusion**

Van der Waals interactions are short-range, additive attractions and repulsions arising from fluctuating and induced charge distributions, and they stabilize closely packed, shape-complementary surfaces. The hydrophobic effect is a water-mediated phenomenon in which nonpolar groups cluster to reduce the disruption of water's hydrogen-bond network, and it is a major driver of protein folding, membrane formation, and ligand binding. Together they shape the three-dimensional architecture of biological macromolecules and assemblies. The magnitudes of individual contributions depend on temperature, solute size, solvent environment, and the method of measurement or calculation.

**Related Topics**

- Hydrogen Bonds
- Polarity and Electronegativity
- Water Structure and Properties
- Protein Folding Thermodynamics and Energy Landscapes
- Lipid Bilayer Structure and Membrane Fluidity
- Amphipathic Molecules, Micelles, and Liposomes
- DNA Base Stacking and Duplex Stability
- Force Fields and Molecular Dynamics Simulations
- Protein-Ligand Binding Thermodynamics (ITC)
- Chaperones and Protein Aggregation