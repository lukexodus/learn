## Polarity and Electronegativity

### Overview

**Electronegativity** ($\chi$) is a dimensionless measure of how strongly an atom attracts the shared electron density of a covalent bond. **Polarity** is the uneven distribution of electric charge that results when atoms of different electronegativity bond, or when a molecule's geometry fails to cancel its bond dipoles. These two concepts explain why water dissolves salts, why lipids form membranes, why proteins fold, why DNA strands pair, and why oxygen serves as the terminal electron acceptor in aerobic respiration.

**Key Points**

- Electronegativity is a property of an atom *within a bond*, not of an isolated atom. Different scales (Pauling, Mulliken, Allen) give slightly different numbers.
- A polar bond has partial charges ($\delta^+$ and $\delta^-$) and a bond dipole moment.
- A molecule is polar only if its bond dipoles do not cancel; this depends on both bond polarity and 3D geometry.
- Nearly every emergent property of life's chemistry, including solvation, hydrogen bonding, the hydrophobic effect, membrane assembly, and enzyme catalysis, traces back to electronegativity differences among H, C, N, O, P, and S.

---

### Electronegativity

#### Definition and Scales

| Scale | Basis | Formula / Idea |
| --- | --- | --- |
| Pauling | Excess bond energy of heteronuclear bonds | $\lvert\chi_A-\chi_B\rvert=\sqrt{E_d(AB)-\frac{E_d(AA)+E_d(BB)}{2}}$ (with $E_d$ in eV) |
| Mulliken | Average of ionization energy and electron affinity | $\chi=\frac{IE+EA}{2}$ (must be rescaled to compare with Pauling) |
| Allred–Rochow | Electrostatic force on a valence electron | $\chi=0.359\,\frac{Z_{eff}}{r^{2}}+0.744$ ($r$ in Å) |
| Allen | Average valence-shell electron energy | Spectroscopic; often called "configuration energy" |

The **Pauling scale** is the most widely used in biology and general chemistry. Fluorine is assigned 3.98, the highest value.

#### Periodic Trends

- **Across a period (left to right):** $\chi$ increases because effective nuclear charge ($Z_{eff}$) rises while atomic radius shrinks.
- **Down a group:** $\chi$ decreases because valence electrons sit farther from the nucleus and are better shielded.
- Noble gases are generally not assigned Pauling values, and transition metals show irregular trends.

#### Pauling Electronegativity of Biologically Relevant Elements

| Element | Symbol | $\chi$ (Pauling) | Biological Role (examples) |
| --- | --- | --- | --- |
| Fluorine | F | 3.98 | Trace; fluorapatite in enamel |
| Oxygen | O | 3.44 | Water, carbonyls, hydroxyls, terminal electron acceptor |
| Chlorine | Cl | 3.16 | Cl⁻ ion, gastric HCl |
| Nitrogen | N | 3.04 | Amines, amides, nucleobases |
| Sulfur | S | 2.58 | Cysteine, methionine, Fe–S clusters |
| Carbon | C | 2.55 | Backbone of all organic molecules |
| Selenium | Se | 2.55 | Selenocysteine |
| Hydrogen | H | 2.20 | Universal; polarized in O–H and N–H |
| Phosphorus | P | 2.19 | Phosphate, ATP, nucleic acid backbone |
| Zinc | Zn | 1.65 | Zinc fingers, enzymes |
| Iron | Fe | 1.83 | Heme, Fe–S proteins |
| Magnesium | Mg | 1.31 | ATP–Mg²⁺, chlorophyll |
| Calcium | Ca | 1.00 | Signaling, bone |
| Sodium | Na | 0.93 | Membrane potential |
| Potassium | K | 0.82 | Membrane potential |

**Key Points**

- Carbon (2.55) and hydrogen (2.20) differ only slightly, so C–H bonds are essentially nonpolar. This is why hydrocarbon chains are hydrophobic.
- Oxygen and nitrogen are much more electronegative than H and C, so O–H, N–H, C=O, and C–O bonds are strongly polar.
- Metals (Na, K, Mg, Ca) have very low $\chi$ and exist in cells as cations.

---

### Bond Polarity

#### Classification by $\Delta\chi$

The difference in electronegativity, $\Delta\chi=\lvert\chi_A-\chi_B\rvert$, gives a rough guide to bond character. The cutoffs below are conventional heuristics, and textbooks vary slightly in the values they use.

| $\Delta\chi$ | Bond Type | Electron Sharing |
| --- | --- | --- |
| < 0.4 | Nonpolar covalent | Nearly equal |
| 0.4 – 1.7 | Polar covalent | Unequal; partial charges |
| > 1.7 | Predominantly ionic | Essentially transferred |

```mermaid
flowchart TD
    A[Two atoms form a bond] --> B{Compute delta chi}
    B -->|Less than 0.4| C[Nonpolar covalent<br/>e.g. C-H, S-H, C-S]
    B -->|0.4 to 1.7| D[Polar covalent<br/>e.g. O-H, N-H, C=O, P-O]
    B -->|Greater than 1.7| E[Ionic<br/>e.g. Na-Cl]
    C --> F[No significant partial charges]
    D --> G[Partial charges: delta+ and delta-]
    E --> H[Full ion pair in solid / hydrated ions in water]
```

#### Partial Charges and Dipole Moments

In a polar bond, the more electronegative atom carries a partial negative charge ($\delta^-$) and the less electronegative atom a partial positive charge ($\delta^+$). The **bond dipole moment** is a vector pointing, by the chemistry convention, from $\delta^+$ toward $\delta^-$:

$$\mu = q \cdot d$$

where $q$ is the magnitude of the partial charge (C) and $d$ is the bond length (m). The SI unit is the coulomb-meter (C·m), but the **debye (D)** is commonly used:

$$1\ \text{D} = 3.336\times10^{-30}\ \text{C·m}$$

An empirical (approximate) estimate of fractional ionic character, the Hannay–Smyth relation, is:

$$\%\ \text{ionic}\approx 16\,\Delta\chi+3.5\,(\Delta\chi)^2$$

**Example**

For an O–H bond ($\Delta\chi=3.44-2.20=1.24$):

$$\%\ \text{ionic}\approx 16(1.24)+3.5(1.24)^2\approx 19.8+5.4\approx 25\%$$

Treat this as a rough estimate; computed charge distributions depend on the method used.

#### Polarity of Bonds Common in Biomolecules

| Bond | $\Delta\chi$ | Classification | Where It Appears |
| --- | --- | --- | --- |
| C–H | 0.35 | Nonpolar | Lipid tails, hydrocarbon side chains |
| S–H | 0.38 | Essentially nonpolar | Cysteine thiol |
| C–S | 0.03 | Nonpolar | Methionine |
| C–N | 0.49 | Weakly polar | Amines, peptide bond |
| C–O | 0.89 | Polar | Alcohols, ethers, sugars |
| N–H | 0.84 | Polar | Amines, amides, nucleobases |
| O–H | 1.24 | Strongly polar | Water, alcohols, carboxylic acids |
| P–O | 1.25 | Strongly polar | Phosphate esters, ATP |
| C=O | ~0.89 (with double-bond character) | Strongly polar | Carbonyls, amides, carboxyl |

---

### Molecular Polarity

A molecule's net dipole moment is the **vector sum** of its bond dipoles (plus contributions from lone pairs). Two factors matter:

1. Whether the bonds are polar.
2. Whether the molecular geometry cancels the dipoles (symmetry).

#### Polar vs. Nonpolar Molecules

| Molecule | Geometry | Bond Polar? | Net Dipole (D, approx.) | Molecular Polarity |
| --- | --- | --- | --- | --- |
| H₂O | Bent (104.5°) | Yes | 1.85 | Polar |
| NH₃ | Trigonal pyramidal | Yes | 1.47 | Polar |
| H₂S | Bent | Weakly | 0.97 | Weakly polar |
| CO₂ | Linear | Yes | 0 | Nonpolar (dipoles cancel) |
| CH₄ | Tetrahedral | Barely | 0 | Nonpolar |
| O₂, N₂ | Linear, homonuclear | No | 0 | Nonpolar |
| Benzene | Planar hexagon | Barely | 0 | Nonpolar |
| Ethanol | Bent chain | Yes | ~1.7 | Polar |
| Acetone | Trigonal planar at C=O | Yes | ~2.9 | Polar |

#### Water Dipole as a Vector Sum

Each O–H bond has a bond dipole of about 1.51 D. With an H–O–H angle of 104.5°, the components perpendicular to the bisector cancel, and the components along the bisector add:

$$\mu_{net}=2\,\mu_{OH}\cos\!\left(\frac{104.5^\circ}{2}\right)\approx 2(1.51)(0.612)\approx 1.85\ \text{D}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 360" width="520" height="360" font-family="Arial, Helvetica, sans-serif">
<title>Water Molecule Polarity (svg_diagram)</title>
<rect x="0" y="0" width="520" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="260" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Water Molecule Polarity (svg_diagram)</text>
<line x1="260" y1="120" x2="170" y2="230" stroke="#444444" stroke-width="4" />
<line x1="260" y1="120" x2="350" y2="230" stroke="#444444" stroke-width="4" />
<circle cx="260" cy="120" r="34" fill="#e74c3c" stroke="#922b21" stroke-width="2" />
<text x="260" y="127" text-anchor="middle" font-size="20" font-weight="bold" fill="#ffffff">O</text>
<circle cx="170" cy="230" r="22" fill="#5dade2" stroke="#1b4f72" stroke-width="2" />
<text x="170" y="237" text-anchor="middle" font-size="18" font-weight="bold" fill="#ffffff">H</text>
<circle cx="350" cy="230" r="22" fill="#5dade2" stroke="#1b4f72" stroke-width="2" />
<text x="350" y="237" text-anchor="middle" font-size="18" font-weight="bold" fill="#ffffff">H</text>
<text x="260" y="72" text-anchor="middle" font-size="18" fill="#922b21">δ⁻ (χ = 3.44)</text>
<text x="120" y="272" text-anchor="middle" font-size="16" fill="#1b4f72">δ⁺ (χ = 2.20)</text>
<text x="400" y="272" text-anchor="middle" font-size="16" fill="#1b4f72">δ⁺ (χ = 2.20)</text>
<text x="260" y="168" text-anchor="middle" font-size="13" fill="#555555">104.5°</text>
<line x1="260" y1="318" x2="260" y2="248" stroke="#27ae60" stroke-width="3" />
<polygon points="260,242 252,258 268,258" fill="#27ae60" />
<text x="275" y="300" font-size="14" fill="#1e8449">Net dipole ≈ 1.85 D</text>
<text x="260" y="344" text-anchor="middle" font-size="12" fill="#555555">Arrow points from the δ⁺ side toward the δ⁻ oxygen</text>
</svg>

**Example**

Compute the net dipole of a bent molecule and a linear molecule from a given bond dipole.

```python
import math

def net_dipole(mu_bond, bond_angle_deg, n_bonds=2):
    """Vector sum of n identical bond dipoles arranged symmetrically
    about a bisector (valid for the AX2 case)."""
    half = math.radians(bond_angle_deg / 2)
    return n_bonds * mu_bond * math.cos(half)

water = net_dipole(1.51, 104.5)
co2 = net_dipole(2.30, 180.0)   # C=O bond dipole value is illustrative

print(f"H2O net dipole: {water:.2f} D")
print(f"CO2 net dipole: {abs(co2):.2f} D")
```

**Output**



```
H2O net dipole: 1.85 D
CO2 net dipole: 0.00 D
```

Calculated values depend on the input bond dipole, which is itself a model-dependent quantity. The symmetric-cancellation principle holds regardless.

---

### Computing and Classifying Bond Polarity

**Example**

```python
chi = {"H": 2.20, "C": 2.55, "N": 3.04, "O": 3.44, "P": 2.19, "S": 2.58}

def classify(a, b):
    d = abs(chi[a] - chi[b])
    if d < 0.4:
        kind = "nonpolar covalent"
    elif d < 1.7:
        kind = "polar covalent"
    else:
        kind = "ionic"
    return d, kind

pairs = [("C", "H"), ("N", "H"), ("O", "H"), ("C", "O"),
         ("C", "N"), ("P", "O"), ("S", "H")]

for a, b in pairs:
    d, kind = classify(a, b)
    print(f"{a}-{b}: delta chi = {d:.2f} -> {kind}")
```

**Output**



```
C-H: delta chi = 0.35 -> nonpolar covalent
N-H: delta chi = 0.84 -> polar covalent
O-H: delta chi = 1.24 -> polar covalent
C-O: delta chi = 0.89 -> polar covalent
C-N: delta chi = 0.49 -> polar covalent
P-O: delta chi = 1.25 -> polar covalent
S-H: delta chi = 0.38 -> nonpolar covalent
```

The 0.4 and 1.7 thresholds are conventions, so borderline cases such as S–H (0.38) and C–N (0.49) behave on a continuum rather than as sharp categories.

---

### Intermolecular Forces Driven by Polarity

| Interaction | Origin | Approximate Strength (kJ/mol) | Biological Example |
| --- | --- | --- | --- |
| Covalent bond (reference) | Shared electrons | 150–500 | O–H bond: ~460 |
| Ionic / salt bridge | Opposite full charges | 5–20 in water (much greater in vacuum) | Lys⁺···Asp⁻ in proteins |
| Ion–dipole | Ion and polar molecule | 5–50 | Na⁺ hydrated by water |
| Hydrogen bond | $\delta^+$ H bridging two electronegative atoms (N, O) | 5–30 | Base pairing, α-helix |
| Dipole–dipole | Permanent dipoles | 1–10 | Polar side chains |
| London dispersion (induced dipole) | Transient fluctuations in electron density | 0.5–5 per contact | Lipid tail packing |

Values are typical ranges and vary with environment, geometry, and the surrounding medium.

#### Hydrogen Bonds

A hydrogen bond forms when a hydrogen covalently bonded to a highly electronegative donor atom (N or O) interacts with a lone pair on an electronegative acceptor atom (N, O). Key features:

- Strongly **directional**, strongest when donor–H···acceptor is nearly linear.
- Typical H···O distance ~1.8–2.0 Å; O···O distance in liquid water ~2.8 Å.
- Individually weak but collectively decisive, because many hydrogen bonds act cooperatively.
- Sulfur is a much weaker hydrogen-bond participant than oxygen or nitrogen because of its lower electronegativity and larger size.

---

### Water: The Consequence of Polarity

Water's bent geometry and the large $\Delta\chi$ of its O–H bonds make it a strongly polar solvent that forms up to four hydrogen bonds per molecule (two as donor, two as acceptor).

| Property | Molecular Basis | Biological Significance |
| --- | --- | --- |
| High specific heat (~4.18 J/g·°C) | Heat is absorbed in breaking hydrogen bonds | Thermal buffering of organisms |
| High heat of vaporization (~2260 J/g) | Many hydrogen bonds must break | Evaporative cooling (sweating, transpiration) |
| Cohesion and surface tension | Hydrogen-bond network | Water transport in xylem |
| Adhesion | Hydrogen bonding to polar surfaces | Capillary action |
| Ice less dense than liquid water | Open tetrahedral lattice in ice | Aquatic life survives under ice |
| High dielectric constant (~78 at 25 °C) | Dipole alignment screens charge | Dissolves and dissociates salts |
| Amphoteric self-ionization ($K_w=10^{-14}$ at 25 °C) | Proton transfer between molecules | Basis of pH |

#### Why Water Dissolves Ionic and Polar Compounds

The dielectric constant ($\varepsilon_r$) reduces the electrostatic force between charges in a medium:

$$F=\frac{q_1 q_2}{4\pi\varepsilon_0\varepsilon_r r^{2}}$$

In water, $\varepsilon_r\approx 78$, so attraction between Na⁺ and Cl⁻ is about 78 times weaker than in vacuum. Water molecules orient their $\delta^-$ oxygens toward cations and $\delta^+$ hydrogens toward anions, forming **hydration shells** that stabilize the dissociated ions.

#### Computational Models of Water Polarity

Molecular-dynamics force fields represent water polarity with fixed partial charges. For example, the widely used TIP3P model assigns approximately −0.834 e to oxygen and +0.417 e to each hydrogen, which gives a net-neutral molecule and reproduces a dipole of roughly 2.3 D (higher than the gas-phase 1.85 D to mimic condensed-phase polarization). Different water models trade accuracy for different properties.

---

### Polarity and Solubility

The rule "**like dissolves like**" summarizes the principle that polar and ionic solutes dissolve well in polar solvents, and nonpolar solutes dissolve in nonpolar solvents.

| Term | Meaning | Examples |
| --- | --- | --- |
| Hydrophilic | Interacts favorably with water | Sugars, amino acids with polar side chains, ions |
| Hydrophobic | Avoids water | Hydrocarbons, fatty acid tails, Val/Leu/Ile side chains |
| Amphipathic (amphiphilic) | Contains both polar and nonpolar regions | Phospholipids, bile salts, detergents |

#### The Hydrophobic Effect

Nonpolar molecules do not form hydrogen bonds with water, so surrounding water molecules arrange into more ordered structures around them. This lowers the entropy of water. When nonpolar groups aggregate, ordered water is released and entropy rises. In thermodynamic terms:

$$\Delta G=\Delta H-T\Delta S$$

The aggregation of nonpolar groups is often driven largely by the favorable (positive) $\Delta S$ of released water rather than by strong attraction between the nonpolar groups themselves. The enthalpic and entropic contributions vary with temperature and solute size.

#### Partition Coefficient

Polarity is quantified experimentally by the octanol–water partition coefficient:

$$\log P=\log_{10}\!\left(\frac{[\text{solute}]_{octanol}}{[\text{solute}]_{water}}\right)$$

A high $\log P$ indicates a lipophilic (nonpolar) molecule that crosses membranes readily, which is central to drug design and pharmacokinetics.

---

### Functional Groups and Polarity

| Functional Group | Structure | Polarity | Behavior in Water |
| --- | --- | --- | --- |
| Hydroxyl | –OH | Polar | H-bond donor and acceptor; increases solubility |
| Carbonyl (aldehyde/ketone) | C=O | Polar | H-bond acceptor |
| Carboxyl | –COOH / –COO⁻ | Highly polar, ionizable | Charged at physiological pH |
| Amino | –NH₂ / –NH₃⁺ | Polar, ionizable | Charged at physiological pH |
| Phosphate | –OPO₃²⁻ | Highly polar, charged | Highly hydrophilic |
| Sulfhydryl (thiol) | –SH | Weakly polar | Poor H-bond donor; forms disulfides |
| Methyl | –CH₃ | Nonpolar | Hydrophobic |

Electronegativity also controls acidity through the **inductive effect**. Electronegative atoms near an acidic group withdraw electron density and stabilize the conjugate base, lowering the pKa. For example, carboxylic acids are far more acidic than alcohols because the carbonyl oxygen and the oxygen of the resulting carboxylate delocalize and stabilize the negative charge.

---

### Biological Macromolecules

#### Amino Acids and Proteins

Amino acid side chains are classified largely by polarity:

| Class | Examples | Features |
| --- | --- | --- |
| Nonpolar (aliphatic/aromatic) | Ala, Val, Leu, Ile, Met, Phe, Trp | Buried in protein cores |
| Polar uncharged | Ser, Thr, Asn, Gln, Cys, Tyr | H-bond donors/acceptors |
| Positively charged | Lys, Arg, His | Often on surfaces, bind DNA and anions |
| Negatively charged | Asp, Glu | Bind cations, form salt bridges |

- The **peptide bond** has partial double-bond character from resonance, which makes it planar and gives the amide group a significant dipole (the carbonyl O is $\delta^-$ and the amide N–H is $\delta^+$).
- In **α-helices** and **β-sheets**, backbone C=O and N–H groups form hydrogen bonds. In an α-helix, the aligned peptide dipoles produce a net helix macrodipole, with a partial positive end at the N-terminus and a partial negative end at the C-terminus.
- Protein folding is driven in large part by the hydrophobic effect (burying nonpolar residues), while polar and charged groups remain exposed to water or form specific interactions in the interior.

#### Nucleic Acids

- Base pairing relies on N–H···O and N–H···N hydrogen bonds: A–T (or A–U) forms two, and G–C forms three.
- The sugar–phosphate backbone is highly polar and negatively charged (phosphate groups), which makes DNA and RNA water-soluble and attracts counterions such as Mg²⁺.
- The stacked, relatively nonpolar aromatic bases are shielded from water in the helix interior, which adds hydrophobic and dispersion stabilization.

#### Lipids and Membranes

Phospholipids have a polar head (phosphate, choline, and so on) and nonpolar fatty acid tails. In water they spontaneously assemble into bilayers, with heads facing the aqueous phase and tails sequestered in the interior. The bilayer core is a low-dielectric environment ($\varepsilon_r\approx 2$), so it is a barrier to ions and polar molecules but permits diffusion of small nonpolar molecules (O₂, CO₂ in part, steroid hormones).

#### Carbohydrates

Abundant hydroxyl groups make sugars strongly hydrophilic. Their polarity allows extensive hydrogen bonding with water and with one another, which supports roles in structure (cellulose) and energy storage (glycogen, starch).

---

### Electronegativity in Bioenergetics and Catalysis

#### Redox and Energy Release

Electrons in C–H bonds (low polarity, $\chi_C\approx\chi_H$) are relatively high in energy. When they are transferred toward highly electronegative oxygen to form H₂O, the electrons move to a much lower energy state, releasing free energy:

$$\text{NADH}+\tfrac{1}{2}\text{O}_2+\text{H}^+\rightarrow \text{NAD}^++\text{H}_2\text{O}\qquad \Delta G^{\circ\prime}\approx -220\ \text{kJ/mol}$$

This large release, captured stepwise in the electron transport chain, is why oxygen is so effective as a terminal electron acceptor. The value is approximate and depends on conditions.

#### Phosphoryl Transfer

In ATP, the electronegative oxygens pull electron density away from the phosphorus atoms, leaving them electrophilic ($\delta^+$) and susceptible to nucleophilic attack. Electrostatic repulsion among the negatively charged phosphates adds to the energy released on hydrolysis.

#### Enzyme Active Sites

- **Oxyanion holes** use backbone N–H groups ($\delta^+$ H) to stabilize negative charge developing on a carbonyl oxygen in the transition state (as in serine proteases).
- **Polar and charged residues** orient substrates and stabilize charge separation, while **nonpolar pockets** bind hydrophobic substrate regions.
- Metal ions (Zn²⁺, Mg²⁺) polarize bound water or substrate groups, which increases their reactivity.

---

### Measuring and Visualizing Polarity

| Method | What It Reveals |
| --- | --- |
| Dielectric constant measurement | Bulk molecular dipole moment of a substance |
| Microwave and infrared spectroscopy | Dipole moments and vibrational modes (IR absorption requires a changing dipole) |
| Octanol–water partitioning ($\log P$) | Effective hydrophobicity |
| Thin-layer and column chromatography | Separation by polarity (normal-phase: polar stationary phase; reverse-phase: nonpolar stationary phase) |
| Computed electrostatic potential (ESP) maps | Spatial charge distribution, typically with red for $\delta^-$ and blue for $\delta^+$ regions |
| Molecular dynamics with partial charges | Simulation of solvation and folding |

---

### Common Misconceptions

- **"Polar bonds always make polar molecules."** CO₂ has two polar C=O bonds but is nonpolar because the linear geometry cancels the dipoles.
- **"Electronegativity is a measured physical constant."** It is a derived, scale-dependent quantity, so values differ among scales.
- **"Hydrogen bonds are covalent bonds."** They are electrostatic (with partial covalent character in some cases) interactions that are an order of magnitude weaker than covalent bonds.
- **"The hydrophobic effect is an attraction between nonpolar molecules."** It is mainly a consequence of water's tendency to maximize its own hydrogen-bonding freedom and entropy.
- **"Ionic and covalent are separate categories."** Real bonds lie on a continuum of ionic character.

---

### Practice Problems

**Example**

1. **Classify the P–O bond in a phosphate group.**

   $\Delta\chi=3.44-2.19=1.25$, which is polar covalent, with a significant $\delta^+$ on phosphorus.
2. **Why is methane insoluble in water but methanol soluble?**

   Methane has nonpolar C–H bonds ($\Delta\chi=0.35$) and a symmetric geometry, so it has no dipole and cannot hydrogen bond. Methanol has a polar O–H group that donates and accepts hydrogen bonds with water.
3. **Predict whether CCl₄ is polar.**

   Each C–Cl bond is polar ($\Delta\chi=3.16-2.55=0.61$), but the tetrahedral geometry cancels the dipoles, so the molecule is nonpolar.
4. **Which has the higher boiling point, H₂O or H₂S, and why?**

   H₂O. Oxygen is more electronegative than sulfur, which allows extensive hydrogen bonding in water, while H₂S has only weaker dipole–dipole and dispersion forces.

---

**Conclusion**

Electronegativity differences among the handful of elements that dominate biology (H, C, N, O, P, S) set the polarity of nearly every bond in a cell. Combined with molecular geometry, these bond dipoles determine whether a molecule is polar, nonpolar, or amphipathic. This in turn governs hydrogen bonding, solubility, the hydrophobic effect, membrane formation, macromolecular folding, base pairing, and the energetics of redox and phosphoryl-transfer reactions. Behavior in real systems varies with temperature, pH, ionic strength, and local environment.

**Related Topics**

- Covalent, Ionic, and Hydrogen Bonds
- Water Structure and Properties
- Intermolecular Forces and van der Waals Interactions
- Acids, Bases, and Buffers
- Functional Groups of Biological Molecules
- Amino Acid Side-Chain Properties and Protein Folding
- Lipid Bilayers and Membrane Self-Assembly
- Redox Reactions and the Electron Transport Chain
- Thermodynamics of the Hydrophobic Effect
- Electrostatic Potential Surfaces and Molecular Modeling