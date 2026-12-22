## Ionic and Covalent Bonds

### Overview

A **chemical bond** is an attractive interaction that holds atoms together in a more stable arrangement than the separated atoms. Bonds form because the combined system reaches a **lower potential energy** than the isolated atoms. In biology, bond type determines the structure, stability, solubility, and reactivity of every biomolecule, from water and salts to proteins, nucleic acids, and membranes.

The two principal categories of strong (intramolecular) bonds are:

- **Ionic bonds:** electrostatic attraction between oppositely charged ions, formed when one atom effectively transfers one or more electrons to another.
- **Covalent bonds:** sharing of one or more electron pairs between atoms.

These are not strictly separate categories. Bonding lies on a **continuum** from purely covalent (equal sharing) through polar covalent (unequal sharing) to predominantly ionic (near-complete transfer), and the position on that continuum is predicted largely by the difference in **electronegativity**.

| Term | Definition | Biological Example |
| --- | --- | --- |
| Valence electrons | Electrons in the outermost shell, which participate in bonding | Carbon has 4, oxygen has 6 |
| Octet rule | Main-group atoms tend to attain 8 valence electrons (2 for hydrogen) | Water: O shares electrons to reach 8 |
| Electronegativity ($\chi$) | An atom's tendency to attract shared electrons | O ($\approx 3.44$) is more electronegative than H ($\approx 2.20$) |
| Ion | An atom or group that has gained or lost electrons and carries a net charge | $Na^+$, $Cl^-$, $Ca^{2+}$, $HPO_4^{2-}$ |
| Cation / anion | Positively / negatively charged ion | $K^+$ (cation), $HCO_3^-$ (anion) |
| Bond energy | Energy required to break a bond (per mole) | C–C $\approx 346$ kJ/mol |
| Bond length | Average distance between bonded nuclei | C–H $\approx 109$ pm |
| Dipole moment | Measure of charge separation in a polar bond or molecule | Water $\approx 1.85$ D |

**Key Points**

- Ionic and covalent bonds are strong compared with the noncovalent interactions (hydrogen bonds, van der Waals forces, hydrophobic effects) that shape macromolecular folding and assembly.
- Covalent bonds form the molecular backbones of life (carbon skeletons, peptide bonds, phosphodiester bonds), whereas ionic interactions dominate in dissolved electrolytes and in many protein surface and binding-site interactions.
- Context changes strength. Ionic attractions are very strong in a crystal or vacuum but are greatly weakened in water, which has a high dielectric constant and solvates ions.

### Bond Formation and Energy

```mermaid
flowchart TD
    A["Isolated atoms"] --> B{"Electronegativity difference"}
    B -->|"Very small, below about 0.4"| C["Nonpolar covalent: equal sharing"]
    B -->|"Intermediate, about 0.4 to 1.7"| D["Polar covalent: unequal sharing, partial charges"]
    B -->|"Large, above about 1.7"| E["Ionic: electron transfer, electrostatic attraction"]
    C --> F["Example: C-H, C-C, O=O"]
    D --> G["Example: O-H, N-H, C=O"]
    E --> H["Example: Na+ Cl-"]
```

Thresholds on the electronegativity difference are **conventions**, not sharp boundaries. Common textbooks quote slightly different cutoffs (for example, 0.5 or 0.4 for the nonpolar boundary, and 1.7 or 2.0 for the ionic boundary), and many compounds with differences above 1.7 retain substantial covalent character.

### Part 1: Electronic Basis of Bonding

#### Valence Shells and Common Bonding Patterns

| Element | Symbol | Valence electrons | Typical covalent bonds formed | Typical biological role |
| --- | --- | --- | --- | --- |
| Hydrogen | H | 1 | 1 | Present in nearly all organic molecules, proton transfers |
| Carbon | C | 4 | 4 | Backbone of organic molecules |
| Nitrogen | N | 5 | 3 | Amino groups, nucleotide bases |
| Oxygen | O | 6 | 2 | Hydroxyl, carbonyl, carboxyl groups, water |
| Phosphorus | P | 5 | 5 (in phosphates) | Nucleic acids, ATP, phospholipids |
| Sulfur | S | 6 | 2 (or more in oxidized states) | Cysteine, methionine, disulfide bonds |

The number of covalent bonds a neutral atom typically forms equals the number of electrons it needs to complete its valence shell (the **valence** or bonding capacity). Phosphorus and sulfur can exceed an octet in some compounds because of their larger size and available orbitals, as in phosphate and sulfate.

#### Electron Configuration and Ion Formation

Atoms lose or gain electrons to reach a stable (often noble-gas) configuration:

$$Na \;\rightarrow\; Na^+ + e^- \qquad (1s^2 2s^2 2p^6 3s^1 \;\rightarrow\; 1s^2 2s^2 2p^6)$$



$$Cl + e^- \;\rightarrow\; Cl^- \qquad (3s^2 3p^5 \;\rightarrow\; 3s^2 3p^6)$$

**Ionization energy** is the energy needed to remove an electron from a gaseous atom. **Electron affinity** is the energy change when a gaseous atom gains an electron. Metals have low ionization energies and tend to form cations, while nonmetals have high electron affinities and tend to form anions.

#### Lewis Structures

A **Lewis structure** shows valence electrons as dots or shared pairs as lines.

1. Count the total valence electrons (adjusting for charge).
2. Place a central atom and connect atoms with single bonds.
3. Complete octets on outer atoms, then on the central atom, using multiple bonds if needed.
4. Compute **formal charge** for each atom:

$$FC = V - N - \frac{B}{2}$$

where $V$ is the number of valence electrons in the free atom, $N$ is the number of nonbonding electrons, and $B$ is the number of bonding electrons. The preferred Lewis structure minimizes formal charges and places negative formal charge on the more electronegative atom.

**Example: Carbon dioxide ($CO_2$)**

Total valence electrons $= 4 + 2(6) = 16$. The structure $O{=}C{=}O$ gives each atom a complete octet, and formal charges are zero on all atoms:

- Carbon: $FC = 4 - 0 - 8/2 = 0$
- Each oxygen: $FC = 6 - 4 - 4/2 = 0$

#### Resonance

When more than one valid Lewis structure exists, the real molecule is a **resonance hybrid**, a weighted average with electrons **delocalized** over several atoms. Resonance lowers the energy of the molecule and equalizes bond lengths.

**Examples of biological importance:**

- **Carboxylate group** ($-COO^-$): the negative charge is shared equally by two oxygens, and both C–O bonds have a length intermediate between single and double.
- **Peptide bond:** resonance gives the C–N bond partial double-bond character (about 40% by some estimates, and the value depends on the method), making the amide group planar and rigid. This planarity is a key constraint on protein backbone conformation.
- **Phosphate:** negative charge is delocalized over several oxygens, which stabilizes the ion and contributes to the high energy released on hydrolysis of phosphoanhydride bonds.
- **Aromatic rings** (the nucleotide bases, phenylalanine, tyrosine, tryptophan): delocalized $\pi$ electrons confer stability and absorb ultraviolet light (nucleic acids near 260 nm, proteins near 280 nm).

### Part 2: Ionic Bonds

#### Formation and Nature

An **ionic bond** is the electrostatic attraction between a cation and an anion. In sodium chloride, sodium (low ionization energy) loses an electron to chlorine (high electron affinity). The attraction between the resulting ions releases enough energy (the **lattice energy**) to make the ionic solid stable overall.

The energy of attraction between two point charges $q_1$ and $q_2$ separated by distance $r$ in a medium of **relative permittivity** (dielectric constant) $\varepsilon_r$ is given by Coulomb's law:

$$E = \frac{1}{4\pi\varepsilon_0\varepsilon_r}\,\frac{q_1 q_2}{r}$$

For opposite charges $E$ is negative (attractive). Two consequences follow:

- Ionic attraction **increases with ion charge** (a $Ca^{2+}$–$Cl^-$ interaction is stronger than $Na^+$–$Cl^-$ at the same distance) and **increases as ions get closer**.
- The attraction **decreases as $\varepsilon_r$ increases**. The dielectric constant of water is about 80 at room temperature, whereas that of a protein interior or a lipid bilayer core is roughly 2 to 4. So the same ion pair is about 20 to 40 times more strongly attracted in a nonpolar environment than in bulk water.

**Example:** Relative strength of an ion pair at the same separation in water versus a nonpolar interior, taking $\varepsilon_r \approx 80$ and $\varepsilon_r \approx 4$:

$$\frac{E_{\text{interior}}}{E_{\text{water}}} = \frac{80}{4} = 20$$

**Conclusion:** A salt bridge buried in a protein core can contribute much more electrostatic stabilization than one exposed to water, although burying a charge also incurs a large desolvation penalty, so the net stability of buried ion pairs depends on the specific environment.

#### Ionic Solids and Lattice Energy

Solid ionic compounds are **crystal lattices**, not discrete molecules. In NaCl each $Na^+$ is surrounded by six $Cl^-$ ions and vice versa (the rock-salt structure). The formula NaCl denotes the simplest ratio, called a **formula unit**.

The **Born–Landé** form of the lattice energy shows its dependence on charges and distance:

$$U \propto \frac{z_+ z_-}{r_0}$$

where $z_+$ and $z_-$ are the ion charges and $r_0$ is the interionic distance. Larger charges and smaller ions give larger lattice energies.

| Compound | Approximate lattice energy (kJ/mol) | Reason for trend |
| --- | --- | --- |
| NaCl | $\approx 787$ | Singly charged ions |
| KCl | $\approx 715$ | Larger $K^+$ increases $r_0$ |
| $MgO$ | $\approx 3800$ | Both ions doubly charged and small |
| $CaCO_3$ | Large (high lattice stability) | Doubly charged ions, forms shells, bone mineral component |

Values are approximate and differ among data sources.

#### Properties of Ionic Compounds

| Property | Explanation |
| --- | --- |
| High melting and boiling points | Strong electrostatic forces throughout the lattice must be overcome |
| Brittle solids | Shifting a layer aligns like charges, causing repulsion and cleavage |
| Conduct electricity when molten or dissolved | Ions become mobile charge carriers |
| Often soluble in water | Polar water molecules solvate ions, offsetting lattice energy |
| Electrolytes in solution | Dissociate into ions that carry current |

#### Dissolution and Hydration

When an ionic solid dissolves in water, water molecules orient their partial charges toward the ions:

- The **oxygen** end (partial negative) points toward cations.
- The **hydrogen** end (partial positive) points toward anions.

The surrounding layer is a **hydration shell**. Dissolution is favorable when the **hydration energy** compensates for the lattice energy (together with entropy changes):

$$NaCl(s) \;\xrightarrow{H_2O}\; Na^+(aq) + Cl^-(aq)$$

The solubility of ionic compounds varies widely. Compounds with highly charged ions, such as many calcium phosphates and carbonates, can be sparingly soluble, which is why they serve as structural minerals in bone, teeth, and shells.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Hydration of sodium and chloride ions by water molecules">
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Hydration of Na+ and Cl- (svg_diagram)</text>
<circle cx="180" cy="150" r="30" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="180" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Na+</text>
<circle cx="460" cy="150" r="36" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="460" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Cl-</text>
<g font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">
<circle cx="180" cy="85" r="16" fill="#ffcdd2" stroke="#c62828" /><text x="180" y="89" text-anchor="middle">O</text>
<circle cx="150" cy="63" r="8" fill="#ffffff" stroke="#37474f" /><circle cx="210" cy="63" r="8" fill="#ffffff" stroke="#37474f" />
<circle cx="115" cy="150" r="16" fill="#ffcdd2" stroke="#c62828" /><text x="115" y="154" text-anchor="middle">O</text>
<circle cx="93" cy="123" r="8" fill="#ffffff" stroke="#37474f" /><circle cx="93" cy="177" r="8" fill="#ffffff" stroke="#37474f" />
<circle cx="245" cy="150" r="16" fill="#ffcdd2" stroke="#c62828" /><text x="245" y="154" text-anchor="middle">O</text>
<circle cx="267" cy="123" r="8" fill="#ffffff" stroke="#37474f" /><circle cx="267" cy="177" r="8" fill="#ffffff" stroke="#37474f" />
<circle cx="180" cy="215" r="16" fill="#ffcdd2" stroke="#c62828" /><text x="180" y="219" text-anchor="middle">O</text>
<circle cx="150" cy="237" r="8" fill="#ffffff" stroke="#37474f" /><circle cx="210" cy="237" r="8" fill="#ffffff" stroke="#37474f" />
<circle cx="395" cy="150" r="14" fill="#ffffff" stroke="#37474f" /><text x="395" y="154" text-anchor="middle">H</text>
<circle cx="460" cy="82" r="14" fill="#ffffff" stroke="#37474f" /><text x="460" y="86" text-anchor="middle">H</text>
<circle cx="525" cy="150" r="14" fill="#ffffff" stroke="#37474f" /><text x="525" y="154" text-anchor="middle">H</text>
<circle cx="460" cy="218" r="14" fill="#ffffff" stroke="#37474f" /><text x="460" y="222" text-anchor="middle">H</text>
</g>
<text x="180" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Water oxygen (partial negative) faces the cation</text>
<text x="460" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Water hydrogen (partial positive) faces the anion</text>
</svg>

#### Biologically Important Ions

| Ion | Typical role |
| --- | --- |
| $Na^+$ | Extracellular osmotic balance, nerve impulse (action potential) generation, co-transport |
| $K^+$ | Principal intracellular cation, resting membrane potential, enzyme activation |
| $Ca^{2+}$ | Second messenger, muscle contraction, exocytosis, bone mineral, blood clotting |
| $Mg^{2+}$ | Cofactor for ATP-dependent enzymes, stabilizes nucleic acids and ribosomes |
| $Cl^-$ | Major extracellular anion, acid secretion, inhibitory neurotransmission |
| $H^+$ | pH, proton-motive force |
| $HCO_3^-$ | Blood and tissue buffering |
| $H_2PO_4^-$ / $HPO_4^{2-}$ | Buffering, nucleotides, phosphorylation |
| $Fe^{2+}$ / $Fe^{3+}$ | Oxygen transport (heme), electron transfer |
| $Zn^{2+}$ | Structural and catalytic roles in enzymes and zinc-finger proteins |

#### Ionic Interactions in Biomolecules

- **Salt bridges** are ionic interactions between oppositely charged amino acid side chains, for example lysine ($-NH_3^+$) or arginine (guanidinium) with aspartate or glutamate (carboxylate). They contribute to protein stability and specificity.
- **Metal coordination** involves ions held by donor atoms (often $O$, $N$, $S$) of amino acid side chains. This coordination has partly covalent character, as in the zinc of carbonic anhydrase or the iron of heme.
- **Nucleic acid charge neutralization:** The negatively charged phosphate backbone of DNA is stabilized by $Mg^{2+}$, $Na^+$, and by positively charged histone proteins.
- **Ion channels and pumps** discriminate among ions by size, charge, and hydration energy. Many channels strip the hydration shell and replace it with coordinating carbonyl oxygens, as in the potassium channel selectivity filter.
- **Electrolyte gradients** across membranes (high extracellular $Na^+$, high intracellular $K^+$) store potential energy used for signaling and transport.

### Part 3: Covalent Bonds

#### Formation and Nature

A **covalent bond** forms when two atoms share one or more pairs of electrons, so that the shared electrons are attracted to both nuclei. At the equilibrium **bond length**, attractive forces (electron density between the nuclei and nuclei attracting electrons) balance repulsion (nucleus–nucleus and electron–electron). The result is a potential energy minimum, whose depth is the **bond energy**.

In molecular orbital terms, atomic orbitals combine to give a lower-energy **bonding orbital** and a higher-energy **antibonding orbital**. Electrons occupying the bonding orbital stabilize the bond.

#### Bond Order, Length, and Strength

**Bond order** is the number of shared electron pairs between two atoms: 1 (single), 2 (double), or 3 (triple). Higher bond order gives shorter and stronger bonds.

| Bond | Order | Approximate length (pm) | Approximate bond energy (kJ/mol) |
| --- | --- | --- | --- |
| C–C | 1 | 154 | 346 |
| C=C | 2 | 134 | 614 |
| C≡C | 3 | 120 | 839 |
| C–H | 1 | 109 | 413 |
| C–O | 1 | 143 | 358 |
| C=O | 2 | 120 | 745 |
| C–N | 1 | 147 | 305 |
| O–H | 1 | 96 | 463 |
| N–H | 1 | 101 | 391 |
| S–S | 1 | 205 | 266 |
| O=O | 2 | 121 | 498 |

Values are averages and vary with molecular environment and data source.

#### Sigma and Pi Bonds

| Bond type | Orbital overlap | Rotation | Feature |
| --- | --- | --- | --- |
| $\sigma$ (sigma) | Head-on overlap along the internuclear axis | Free rotation (in single bonds) | Every single bond is a $\sigma$ bond |
| $\pi$ (pi) | Side-by-side overlap of $p$ orbitals above and below the axis | Restricted (rotation would break the overlap) | Present in double (1 $\sigma$ + 1 $\pi$) and triple (1 $\sigma$ + 2 $\pi$) bonds |

Restricted rotation about $C=C$ bonds creates **cis–trans (geometric) isomerism**, which is biologically significant. For example, cis double bonds in unsaturated fatty acids introduce kinks that increase membrane fluidity, and light-induced cis–trans isomerization of retinal initiates vision.

#### Hybridization and Molecular Geometry

**Hybridization** is a model in which atomic orbitals mix to form equivalent orbitals pointing toward the bonding partners. **VSEPR** (valence shell electron pair repulsion) theory predicts geometry by minimizing repulsion among electron groups (bonding pairs and lone pairs).

| Electron groups | Geometry (all bonding) | Hybridization | Bond angle | Biological example |
| --- | --- | --- | --- | --- |
| 2 | Linear | $sp$ | 180° | $CO_2$ |
| 3 | Trigonal planar | $sp^2$ | 120° | Carbonyl carbon, peptide bond atoms, aromatic carbons |
| 4 | Tetrahedral | $sp^3$ | 109.5° | Methane, the $\alpha$-carbon of amino acids |
| 4 (2 lone pairs) | Bent | $sp^3$ (O) | about 104.5° | Water |
| 4 (1 lone pair) | Trigonal pyramidal | $sp^3$ (N) | about 107° | Ammonia, amine nitrogen |

Lone pairs repel more strongly than bonding pairs, which compresses the bond angles below the ideal tetrahedral value in water and ammonia. The **bent geometry of water** is central to its polarity and, therefore, to its role as the biological solvent.

#### Nonpolar and Polar Covalent Bonds

- **Nonpolar covalent bond:** electrons are shared nearly equally (identical atoms, or atoms with very similar electronegativity). Examples are $H_2$, $O_2$, C–C, and C–H (the C–H difference is about 0.35).
- **Polar covalent bond:** electrons are drawn toward the more electronegative atom, giving a **dipole** with partial charges $\delta^-$ and $\delta^+$. Examples are O–H, N–H, and C=O.

Bond polarity is often expressed with the **dipole moment**:

$$\mu = q \times d$$

where $q$ is the magnitude of the separated partial charge and $d$ is the distance between charges. It is measured in debyes (D).

**Example:** Estimating the electronegativity difference for several bonds, using Pauling values $\chi_H = 2.20$, $\chi_C = 2.55$, $\chi_N = 3.04$, $\chi_O = 3.44$, $\chi_{Na} = 0.93$, $\chi_{Cl} = 3.16$:

```python
chi = {"H": 2.20, "C": 2.55, "N": 3.04, "O": 3.44, "Na": 0.93, "Cl": 3.16, "S": 2.58}

def classify(a, b):
    d = abs(chi[a] - chi[b])
    if d < 0.4:
        kind = "nonpolar covalent"
    elif d < 1.7:
        kind = "polar covalent"
    else:
        kind = "predominantly ionic"
    return d, kind

for a, b in [("C", "H"), ("C", "C"), ("N", "H"), ("O", "H"), ("C", "O"), ("S", "H"), ("Na", "Cl")]:
    d, kind = classify(a, b)
    print(f"{a:>2}-{b:<2}  delta chi = {d:4.2f}  ->  {kind}")
```

**Output**



```
 C-H   delta chi = 0.35  ->  nonpolar covalent
 C-C   delta chi = 0.00  ->  nonpolar covalent
 N-H   delta chi = 0.84  ->  polar covalent
 O-H   delta chi = 1.24  ->  polar covalent
 C-O   delta chi = 0.89  ->  polar covalent
 S-H   delta chi = 0.38  ->  nonpolar covalent
Na-Cl  delta chi = 2.23  ->  predominantly ionic
```

**Conclusion:** The threshold classification places C–H and S–H at the boundary of nonpolar behavior, consistent with the hydrophobic character of hydrocarbons. O–H and N–H bonds are clearly polar, which allows these groups to act as hydrogen bond donors. The cutoff values are conventions, so borderline cases (such as S–H at 0.38) should be interpreted with caution.

**Percent ionic character** can be estimated with an empirical relation such as the Pauling formula:

$$\%\text{ionic} = \left(1 - e^{-(\Delta\chi)^2/4}\right) \times 100$$

For NaCl ($\Delta\chi = 2.23$): $1 - e^{-1.243} \approx 0.71$, or about 71% ionic. For O–H ($\Delta\chi = 1.24$): $1 - e^{-0.384} \approx 0.32$, or about 32%. These are rough empirical estimates, and even "ionic" compounds retain some covalent character.

#### Molecular Polarity

A molecule's overall polarity is the **vector sum** of its bond dipoles, so geometry matters.

| Molecule | Polar bonds? | Geometry | Net dipole? |
| --- | --- | --- | --- |
| $CO_2$ | Yes (C=O) | Linear, symmetric | No (dipoles cancel) |
| $H_2O$ | Yes (O–H) | Bent | Yes (about 1.85 D) |
| $CH_4$ | Nearly nonpolar | Tetrahedral | No |
| $NH_3$ | Yes (N–H) | Trigonal pyramidal | Yes (about 1.47 D) |
| $CCl_4$ | Yes (C–Cl) | Tetrahedral, symmetric | No |

Polar molecules dissolve readily in water ("like dissolves like"), whereas nonpolar molecules (hydrocarbons, lipid tails) do not, driving the hydrophobic effect.

#### Coordinate (Dative) Covalent Bonds

In a **coordinate covalent bond**, both shared electrons originate from one atom. Once formed, it is indistinguishable from other covalent bonds of the same type. Examples:

- Formation of the ammonium ion: $NH_3 + H^+ \rightarrow NH_4^+$.
- Formation of the hydronium ion: $H_2O + H^+ \rightarrow H_3O^+$.
- Coordination of metal ions by ligands (for example, oxygen binding to the iron of heme), which is typically treated as dative or coordinate bonding with some electrostatic contribution.

### Part 4: Comparison of Ionic and Covalent Bonds

| Feature | Ionic bond | Covalent bond |
| --- | --- | --- |
| Electron behavior | Transferred (net) | Shared |
| Typical participants | Metal and nonmetal | Nonmetal and nonmetal |
| Electronegativity difference | Large | Small to intermediate |
| Directionality | Nondirectional, field extends in all directions | Directional, fixed angles |
| Result | Extended crystal lattice, dissociates in water | Discrete molecules |
| Strength in water | Greatly weakened by solvation (dielectric screening) | Largely unaffected |
| Melting and boiling points | High (for lattices) | Variable, often low for small molecules, very high for network solids (diamond) |
| Electrical conduction | Molten or dissolved, not solid | Generally poor (except special cases such as graphite) |
| Biological examples | Salt bridges, ion gradients, bone mineral | Peptide, glycosidic, ester, phosphodiester bonds |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img" aria-label="Bonding continuum from nonpolar covalent to ionic">
<rect width="640" height="260" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Bonding Continuum (svg_diagram)</text>
<rect x="50" y="80" width="540" height="50" rx="6" fill="url(#bondGrad)" stroke="#37474f" stroke-width="1.5" />
<text x="110" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Nonpolar covalent</text>
<text x="320" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Polar covalent</text>
<text x="530" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Ionic</text>
<text x="110" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#37474f">C-C, C-H, O=O</text>
<text x="320" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#37474f">O-H, N-H, C=O</text>
<text x="530" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#37474f">Na+ Cl-, K+ Cl-</text>
<line x1="50" y1="195" x2="590" y2="195" stroke="#37474f" stroke-width="2" />
<polygon points="590,188 604,195 590,202" fill="#37474f" />
<text x="320" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Increasing electronegativity difference and ionic character</text>
</svg>

### Part 5: Covalent Bonds in Biological Macromolecules

#### Bond Types in Biomolecules

| Bond | Formed between | Formation reaction | Found in |
| --- | --- | --- | --- |
| Peptide (amide) bond | Carboxyl group of one amino acid and amino group of the next | Condensation (releases $H_2O$) | Proteins |
| Glycosidic bond | Anomeric carbon of a sugar and a hydroxyl or other group | Condensation | Disaccharides, polysaccharides, nucleosides |
| Ester bond | Carboxylic acid and alcohol | Condensation | Triglycerides, phospholipids |
| Phosphodiester bond | Two hydroxyls linked by one phosphate | Condensation | DNA and RNA backbones, phospholipid head groups |
| Phosphoanhydride bond | Two phosphate groups | Condensation | ATP, ADP |
| Disulfide bond | Two cysteine sulfhydryls ($-SH$) | Oxidation | Stabilizes extracellular proteins (insulin, antibodies) |
| Thioester bond | Carboxylic acid and thiol | Condensation | Acetyl-CoA |
| N-glycosidic bond | Sugar and nucleobase nitrogen | Condensation | Nucleotides |

#### Condensation and Hydrolysis

Polymers form by **dehydration (condensation) synthesis**, in which a molecule of water is removed for each covalent bond formed, and are broken down by **hydrolysis**, in which water is added across the bond:

$$\text{R–COOH} + \text{H}_2\text{N–R}' \;\rightleftharpoons\; \text{R–CO–NH–R}' + H_2O$$

For a linear polymer of $n$ monomers joined by condensation, the number of bonds formed, and water molecules released, is $n-1$.

**Example:** A tripeptide made from three amino acids contains two peptide bonds and releases two water molecules during synthesis.

#### Peptide Bond Properties

- The $C$–$N$ bond length (about 133 pm) is shorter than a typical $C$–$N$ single bond (about 147 pm) and longer than a $C=N$ double bond, evidence of partial double-bond character.
- The six atoms of the amide group lie in one plane, and rotation about $C$–$N$ is restricted. The usual configuration is **trans**, except for some peptide bonds preceding proline, where cis forms are more common.
- Rotation does occur about the bonds to the $\alpha$-carbon, described by the dihedral angles $\phi$ and $\psi$, which determine secondary structure (and are visualized in a Ramachandran plot).

#### Energetics of Covalent Bonds in Metabolism

Many covalent bonds are kinetically stable at body temperature despite thermodynamic instability toward hydrolysis, because their cleavage has a high **activation energy**. **Enzymes** lower this barrier. The hydrolysis of ATP to ADP and inorganic phosphate has a standard free energy change of about $-30.5$ kJ/mol:

$$ATP + H_2O \rightarrow ADP + P_i \qquad \Delta G^{\circ\prime} \approx -30.5\ \text{kJ/mol}$$

The "high-energy" label refers to the large free energy released by hydrolysis, which arises from charge repulsion in the reactant, resonance stabilization of products, and solvation, not from the strength of the bond itself. The effective value in cells is more negative, as it depends on concentrations of reactants and products.

**Example: Free energy from bond-energy bookkeeping.** The enthalpy change of a reaction can be roughly estimated as bonds broken minus bonds formed:

$$\Delta H \approx \sum E_{\text{bonds broken}} - \sum E_{\text{bonds formed}}$$

For methane combustion, $CH_4 + 2O_2 \rightarrow CO_2 + 2H_2O$:

- Bonds broken: 4 C–H $(4 \times 413 = 1652)$ and 2 O=O $(2 \times 498 = 996)$, total $2648$ kJ.
- Bonds formed: 2 C=O $(2 \times 799 = 1598)$ in $CO_2$ and 4 O–H $(4 \times 463 = 1852)$, total $3450$ kJ.

$$\Delta H \approx 2648 - 3450 = -802\ \text{kJ/mol}$$

**Conclusion:** The negative value indicates an exothermic reaction, close to the experimental value of about $-802$ kJ/mol for gaseous water products. Average bond energies produce only rough estimates, and the C=O value in $CO_2$ (about 799 kJ/mol) differs from the average C=O value in organic molecules (about 745 kJ/mol). The same principle explains why oxidation of carbon–hydrogen-rich fuels such as fats releases large amounts of energy in cellular respiration.

### Part 6: Ionization, Acids, Bases, and Charged Groups

Many biological functional groups are **ionizable**. Whether a group is charged depends on the pH relative to its $pK_a$, giving the ionic interactions discussed above.

The **Henderson–Hasselbalch equation** relates pH to the ratio of deprotonated to protonated forms:

$$pH = pK_a + \log_{10}\frac{[A^-]}{[HA]}$$

**Example:** For a carboxylic acid group with $pK_a = 4.0$ in a solution at pH 7.0:

$$7.0 = 4.0 + \log_{10}\frac{[A^-]}{[HA]} \;\Rightarrow\; \frac{[A^-]}{[HA]} = 10^{3} = 1000$$

so more than 99.9% of the groups are ionized ($-COO^-$) at physiological pH, which is why carboxyl groups in proteins are typically negatively charged in cells.

| Group | Typical $pK_a$ (varies with environment) | Charge at pH 7.4 |
| --- | --- | --- |
| $\alpha$-Carboxyl | about 2 | Negative |
| Aspartate and glutamate side chain | about 3.9 to 4.3 | Negative |
| Histidine side chain | about 6.0 | Mostly neutral, partly positive (near physiological $pK_a$) |
| $\alpha$-Amino | about 9 to 10 | Positive |
| Cysteine thiol | about 8.3 | Mostly neutral |
| Tyrosine hydroxyl | about 10.1 | Neutral |
| Lysine side chain | about 10.5 | Positive |
| Arginine side chain | about 12.5 | Positive |
| Phosphate (second ionization of phosphoric acid) | about 7.2 | Mixture of monoanion and dianion |

Local environment can shift $pK_a$ values by several units, as occurs in enzyme active sites, where a buried ionic or polar group can have a perturbed $pK_a$ that is critical for catalysis.

An **amphoteric** molecule such as an amino acid exists as a **zwitterion** (both $-NH_3^+$ and $-COO^-$) at near-neutral pH, with net charge zero at the **isoelectric point** $pI$. For an amino acid with two ionizable groups, $pI = \dfrac{pK_{a1} + pK_{a2}}{2}$ using the two $pK_a$ values flanking the neutral form.

### Part 7: Comparison with Noncovalent Interactions

Strong bonds build molecules, and weak noncovalent interactions shape how molecules fold and associate.

| Interaction | Approximate strength (kJ/mol) | Distance dependence | Role in biology |
| --- | --- | --- | --- |
| Covalent bond | 150 to 1000 | Short range, directional | Backbones, linkages |
| Ionic bond (in vacuum or crystal) | several hundred | $1/r$ | Salts, bone mineral |
| Ionic interaction in water (salt bridge) | about 4 to 20 (strongly environment dependent) | $1/(\varepsilon_r r)$ | Protein stability and recognition |
| Hydrogen bond | about 4 to 30 | Directional, short range | Water structure, base pairing, secondary structure |
| Van der Waals (London dispersion) | about 0.4 to 4 | $1/r^6$ | Packing in protein cores, membrane lipids |
| Hydrophobic effect | Entropy-driven, not a true bond | Depends on solvent | Protein folding, membrane assembly |

Typical thermal energy at $37\,^\circ C$ is $k_BT \approx 2.6$ kJ/mol, so covalent bonds are essentially permanent at body temperature, whereas noncovalent interactions are individually comparable to thermal energy and form and break reversibly. The collective effect of many weak interactions gives macromolecular structures that are stable yet dynamic.

$$k_B T = (1.38\times10^{-23}\ \text{J/K})(310\ \text{K}) \approx 4.28\times10^{-21}\ \text{J} \;\Rightarrow\; \approx 2.6\ \text{kJ/mol}$$

### Part 8: Worked Problems

#### Problem 1: Classify the Bonds in a Molecule

Classify each bond in glycine's functional groups: C–H, C–C, C=O, C–O, O–H, C–N, N–H.

```python
chi = {"H": 2.20, "C": 2.55, "N": 3.04, "O": 3.44}
bonds = ["C-H", "C-C", "C=O", "C-O", "O-H", "C-N", "N-H"]

for b in bonds:
    a1, a2 = b.replace("=", "-").split("-")
    d = abs(chi[a1] - chi[a2])
    label = "nonpolar" if d < 0.4 else "polar covalent"
    print(f"{b:4s} delta chi = {d:4.2f}  {label}")
```

**Output**



```
C-H  delta chi = 0.35  nonpolar
C-C  delta chi = 0.00  nonpolar
C=O  delta chi = 0.89  polar covalent
C-O  delta chi = 0.89  polar covalent
O-H  delta chi = 1.24  polar covalent
C-N  delta chi = 0.49  polar covalent
N-H  delta chi = 0.84  polar covalent
```

**Conclusion:** The $C=O$, $O-H$, and $N-H$ groups are the polar centers of the molecule. They determine hydrogen bonding and water solubility, whereas the C–H bonds contribute the nonpolar surface that favors hydrophobic interactions. The C–N value (0.49) lies just above the 0.4 cutoff, again showing that thresholds are conventions.

#### Problem 2: Ionic Compound Formula from Charges

Determine the formula of calcium phosphate, given $Ca^{2+}$ and $PO_4^{3-}$.

Charge balance requires total positive charge to equal total negative charge. The least common multiple of 2 and 3 is 6, so three $Ca^{2+}$ (total $+6$) pair with two $PO_4^{3-}$ (total $-6$):

$$Ca_3(PO_4)_2$$

**Conclusion:** The formula reflects the 3:2 ion ratio in the lattice. Calcium phosphate minerals (such as hydroxyapatite, $Ca_{10}(PO_4)_6(OH)_2$) are the principal inorganic component of bone and teeth.

#### Problem 3: Count Bonds in a Polymer

A polypeptide has 120 amino acid residues in a single chain. How many peptide bonds does it contain, and how many water molecules were released in its synthesis?

$$\text{bonds} = n - 1 = 119$$

**Conclusion:** 119 peptide bonds were formed and 119 water molecules were released. A cyclic peptide made from the same 120 residues would have 120 peptide bonds, because there is no free end.

#### Problem 4: Relative Strength of Electrostatic Attraction

By how much does the attraction change if the distance between two oppositely charged groups doubles in the same medium?

$$\frac{E(2r)}{E(r)} = \frac{1/(2r)}{1/r} = \frac{1}{2}$$

**Conclusion:** Doubling the separation halves the Coulombic energy. Because the dependence on $r$ is only $1/r$, electrostatic interactions are long-range compared with van der Waals interactions, which fall off as $1/r^6$. In water, ionic strength also adds **Debye screening**, which shortens the effective range of electrostatic effects in cells.

#### Problem 5: Fraction Ionized from pH and $pK_a$

At pH 7.4, what fraction of lysine side chains ($pK_a \approx 10.5$) are protonated?

$$7.4 = 10.5 + \log_{10}\frac{[A]}{[HA]} \;\Rightarrow\; \frac{[A]}{[HA]} = 10^{-3.1} \approx 7.9\times10^{-4}$$



$$\text{fraction protonated} = \frac{1}{1 + 7.9\times10^{-4}} \approx 0.9992$$

**Conclusion:** About 99.9% of lysine side chains carry a positive charge at physiological pH, consistent with their frequent role in salt bridges and in binding the negatively charged phosphate backbone of DNA.

### Part 9: Common Experimental and Analytical Connections

| Technique | What it reveals about bonding |
| --- | --- |
| X-ray crystallography | Atomic positions, bond lengths, and ion coordination geometry |
| NMR spectroscopy | Chemical environment of nuclei, bond connectivity, dynamics |
| Infrared (IR) spectroscopy | Vibrational frequencies of bonds (for example, C=O stretch near 1700 cm$^{-1}$, O–H stretch near 3300 cm$^{-1}$) |
| UV–visible spectroscopy | Electronic transitions in conjugated and aromatic systems |
| Mass spectrometry | Molecular mass and covalent fragmentation patterns |
| Conductivity measurement | Presence and concentration of ions in solution |
| Isothermal titration calorimetry | Enthalpy and binding energetics of ionic and noncovalent interactions |
| Computational chemistry | Electron density, partial charges, and bond energies from quantum calculations |

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Ionic and covalent bonds are two completely separate types." | They are ends of a continuum, and most bonds have mixed character. |
| "Table salt consists of NaCl molecules." | Solid NaCl is a lattice of ions, and NaCl denotes a formula unit with a 1:1 ratio. |
| "Covalent bonds are always weaker than ionic bonds." | Covalent bonds in molecules are often very strong (for example, C≡C near 839 kJ/mol). Ionic lattices are strong, but ionic interactions in water are weak. |
| "Electrons in a covalent bond are always shared equally." | Equal sharing occurs only between identical atoms or atoms of similar electronegativity. Otherwise the bond is polar. |
| "A molecule with polar bonds must be polar." | Symmetric geometry can cancel bond dipoles, as in $CO_2$ and $CCl_4$. |
| "The 'high-energy' phosphate bond in ATP is unusually strong." | Hydrolysis releases substantial free energy because of repulsion and stabilization of products, not because the bond is strong. |
| "Hydrogen bonds are covalent bonds." | Hydrogen bonds are weaker, largely electrostatic interactions between a hydrogen on an electronegative atom and a lone pair on another. They have some partial covalent character in certain analyses. |
| "Ions are only important as dissolved salts." | Ions also form structural salt bridges, coordinate in enzyme active sites, and form mineral deposits. |
| "The octet rule applies to every atom." | Hydrogen needs 2 electrons, and elements such as phosphorus and sulfur can have expanded valence shells, and some stable molecules are radicals. |
| "Breaking a bond releases energy." | Breaking bonds requires energy, and forming bonds releases energy. |

### Review Questions

1. What determines whether a bond between two atoms is nonpolar covalent, polar covalent, or ionic? *Answer:* Mainly the difference in electronegativity between the atoms. Small differences give nonpolar covalent bonds, intermediate differences give polar covalent bonds, and large differences give predominantly ionic bonds, with the cutoffs being conventions on a continuum.
2. Why is water bent rather than linear, and why does this matter for biology? *Answer:* Oxygen has two bonding pairs and two lone pairs, giving a roughly tetrahedral electron arrangement and a bent molecular shape. The bond dipoles do not cancel, so water is polar and can dissolve ions and polar molecules and form hydrogen bonds.
3. Why does an ionic compound dissolve in water even though its lattice is strongly bound? *Answer:* Water molecules solvate the ions, and the hydration energy, together with an entropy increase, can offset the lattice energy.
4. How many peptide bonds are in a linear tetrapeptide, and how many water molecules are released in its formation? *Answer:* $n - 1 = 3$ peptide bonds, and 3 water molecules.
5. Why does the peptide bond not rotate freely? *Answer:* Resonance gives the C–N bond partial double-bond character, which restricts rotation and holds the amide group planar.
6. Predict the formula of magnesium chloride from $Mg^{2+}$ and $Cl^-$. *Answer:* $MgCl_2$, because two $Cl^-$ balance one $Mg^{2+}$.
7. A salt bridge between lysine and glutamate is stronger in a protein's hydrophobic interior than at its aqueous surface, all else equal. Why? *Answer:* Coulombic attraction is inversely proportional to the dielectric constant, which is much lower in the nonpolar interior than in water. Burial also carries a desolvation penalty, so overall stability depends on the specific context.
8. At pH 7.0, what fraction of a group with $pK_a = 7.0$ is deprotonated? *Answer:* $pH = pK_a$ gives $[A^-]/[HA] = 1$, so 50% is deprotonated.
9. What is the difference between a $\sigma$ bond and a $\pi$ bond, and which occurs in a $C=C$ double bond? *Answer:* A $\sigma$ bond results from head-on orbital overlap and allows rotation, while a $\pi$ bond results from side-by-side overlap and restricts rotation. A $C=C$ double bond contains one $\sigma$ and one $\pi$ bond.
10. Why are covalent bonds considered stable at body temperature, whereas noncovalent interactions are reversible? *Answer:* Covalent bond energies (hundreds of kJ/mol) greatly exceed thermal energy ($k_BT \approx 2.6$ kJ/mol at $37\,^\circ C$), whereas individual noncovalent interactions are comparable to thermal energy and break and reform readily.

**Related Topics**

- Electronegativity, polarity, and molecular geometry (VSEPR)
- Hydrogen bonding and the properties of water
- Noncovalent interactions: van der Waals forces and the hydrophobic effect
- Functional groups and organic chemistry of biomolecules
- Acids, bases, buffers, and pH in biological systems
- Carbohydrate, lipid, protein, and nucleic acid structure
- Membrane potential, ion channels, and electrochemical gradients
- Bioenergetics: ATP, free energy, and coupled reactions
- Metal ions and cofactors in enzymes
- Spectroscopic and crystallographic methods for structure determination