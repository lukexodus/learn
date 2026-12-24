## Atoms, Isotopes, and Electron Configuration


### Overview

Atomic structure underlies all biochemistry: the arrangement of electrons around a nucleus determines how atoms bond, the identity of isotopes determines radioactive labeling and dating methods used in biological research, and the periodic patterns of electron configuration explain why specific elements (C, H, N, O, P, S) dominate biological macromolecules. This topic establishes the chemical foundation required for understanding molecular bonding, biochemistry, and enzymology in subsequent material.

### Atomic Structure Basics

**Key Points**

- An **atom** consists of a nucleus (protons and neutrons) surrounded by electrons in probabilistic spatial distributions called orbitals.
- **Atomic number ($Z$)**: number of protons; defines the element's identity.
- **Mass number ($A$)**: total number of protons + neutrons.
- **Atomic mass**: the weighted average mass of all naturally occurring isotopes of an element, expressed in atomic mass units (amu or daltons, Da).
- Atoms are electrically neutral when the number of electrons equals the number of protons; gain or loss of electrons produces **ions** (cations if positively charged from electron loss, anions if negatively charged from electron gain).

$$A = Z + N$$

where $N$ is the number of neutrons.

### Subatomic Particles

| Particle | Charge | Relative Mass (amu) | Location |
| --- | --- | --- | --- |
| Proton | +1 | ~1.007 | Nucleus |
| Neutron | 0 | ~1.009 | Nucleus |
| Electron | −1 | ~0.00055 | Orbitals surrounding nucleus |

Because electron mass is negligible relative to protons and neutrons (roughly 1/1836th the mass of a proton), atomic mass is overwhelmingly determined by the nucleus.

### Isotopes

**Key Points**

- **Isotopes** are atoms of the same element (identical $Z$, identical number of protons) that differ in neutron number, and therefore in mass number $A$.
- Isotopes of an element have essentially identical chemical properties (governed by electron configuration and $Z$) but differing physical/nuclear properties (mass, stability, radioactivity).
- **Stable isotopes**: do not undergo radioactive decay (e.g., $^{12}\text{C}$, $^{13}\text{C}$).
- **Radioisotopes (unstable isotopes)**: undergo radioactive decay, emitting particles/energy to reach a more stable configuration (e.g., $^{14}\text{C}$, $^{3}\text{H}$, $^{32}\text{P}$, $^{35}\text{S}$).

**Notation**: $^{A}_{Z}X$, where $X$ is the element symbol.

**Example**



```
Carbon isotopes:
  Carbon-12 (^12C): 6 protons, 6 neutrons -- stable, ~98.9% natural abundance
  Carbon-13 (^13C): 6 protons, 7 neutrons -- stable, ~1.1% natural abundance
  Carbon-14 (^14C): 6 protons, 8 neutrons -- radioactive, trace natural abundance,
                      half-life ≈ 5,730 years
```

#### Atomic Mass as a Weighted Average

$$\text{Atomic mass} = \sum_i (\text{fractional abundance}_i \times \text{mass}_i)$$

**Example**



```
Chlorine isotopes:
  Cl-35: mass = 34.97 amu, abundance = 75.77%
  Cl-37: mass = 36.97 amu, abundance = 24.23%

Atomic mass = (0.7577)(34.97) + (0.2423)(36.97)
            = 26.50 + 8.96
            = 35.45 amu   (matches the periodic table value for chlorine)
```

### Biological Applications of Isotopes

| Isotope | Type | Application |
| --- | --- | --- |
| $^{14}\text{C}$ | Radioactive, $t_{1/2} \approx 5{,}730$ yr | Radiocarbon dating of organic material; historically used in metabolic tracer studies |
| $^{3}\text{H}$ (tritium) | Radioactive, $t_{1/2} \approx 12.3$ yr | Historical use in autoradiography and molecular labeling |
| $^{32}\text{P}$ | Radioactive, $t_{1/2} \approx 14.3$ days | DNA/RNA labeling (e.g., historically in Southern/Northern blotting), Hershey-Chase experiment |
| $^{35}\text{S}$ | Radioactive, $t_{1/2} \approx 87$ days | Protein labeling (historically, Hershey-Chase experiment used $^{35}\text{S}$ for protein and $^{32}\text{P}$ for DNA) |
| $^{13}\text{C}$ | Stable | Metabolic flux analysis (isotope tracing in metabolomics), NMR spectroscopy |
| $^{15}\text{N}$ | Stable | Protein NMR structure determination, metabolic tracing, SILAC-related stable isotope labeling in proteomics |
| $^{18}\text{O}$ | Stable | Tracing water/oxygen metabolism, paleoclimate proxies |

**Example: Radioactive Decay and Half-Life**

$$N(t) = N_0 \left(\frac{1}{2}\right)^{t/t_{1/2}}$$



```
Radiocarbon dating: initial ^14C fraction (at death) = N0
Measured remaining ^14C fraction in a fossil = N0/8

N(t)/N0 = 1/8 = (1/2)^(t / 5730)
t / 5730 = log2(8) = 3
t = 3 * 5730 = 17,190 years old
```

### Electron Configuration

**Key Points**

- Electrons occupy discrete energy levels (**principal shells**, $n = 1, 2, 3, \dots$), which are subdivided into **subshells** (s, p, d, f), which contain **orbitals** (specific spatial probability distributions), each holding a maximum of 2 electrons (opposite spins).
- **Aufbau principle**: electrons fill lowest-energy orbitals first.
- **Pauli exclusion principle**: no two electrons in an atom can have identical sets of all four quantum numbers; consequently, each orbital holds at most 2 electrons, and they must have opposite spin.
- **Hund's rule**: electrons fill degenerate (equal-energy) orbitals singly before pairing, minimizing electron-electron repulsion.

| Subshell | Number of Orbitals | Max Electrons |
| --- | --- | --- |
| s | 1 | 2 |
| p | 3 | 6 |
| d | 5 | 10 |
| f | 7 | 14 |

### Orbital Filling Order (Aufbau Sequence)

$$1s < 2s < 2p < 3s < 3p < 4s < 3d < 4p < 5s < 4d < 5p < 6s < 4f < 5d < 6p < 7s$$

This ordering (rather than strictly by principal quantum number $n$) arises because orbital energy depends on both $n$ and the subshell type; it is commonly visualized with the diagonal ("Madelung") mnemonic.

### Electron Configuration Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 650 380">
<text x="325" y="25" text-anchor="middle" font-size="16" font-weight="bold">Aufbau Filling Order (svg_diagram)</text>

<text x="60" y="70" font-size="14">1s</text>

<text x="120" y="110" font-size="14">2s</text>

<text x="180" y="110" font-size="14">2p</text>

<text x="120" y="150" font-size="14">3s</text>

<text x="180" y="150" font-size="14">3p</text>

<text x="120" y="190" font-size="14">4s</text>

<text x="180" y="190" font-size="14">4p</text>

<text x="240" y="190" font-size="14">3d</text>

<text x="120" y="230" font-size="14">5s</text>

<text x="180" y="230" font-size="14">5p</text>

<text x="240" y="230" font-size="14">4d</text>

<path d="M 60 65 L 120 105" stroke="#dc2626" stroke-width="2" fill="none" marker-end="url(#arrow)" />
<path d="M 120 105 L 180 105" stroke="#dc2626" stroke-width="2" fill="none" />
<path d="M 180 105 L 120 145" stroke="#dc2626" stroke-width="2" fill="none" />
<path d="M 120 145 L 180 145" stroke="#dc2626" stroke-width="2" fill="none" />
<path d="M 180 145 L 120 185" stroke="#dc2626" stroke-width="2" fill="none" />
<path d="M 120 185 L 180 185" stroke="#dc2626" stroke-width="2" fill="none" />
<path d="M 180 185 L 240 185" stroke="#dc2626" stroke-width="2" fill="none" />

<text x="60" y="310" font-size="12">Diagonal arrows trace the standard filling sequence:</text>

<text x="60" y="330" font-size="12">1s -&gt; 2s -&gt; 2p -&gt; 3s -&gt; 3p -&gt; 4s -&gt; 3d -&gt; 4p -&gt; 5s ...</text>

</svg>

### Writing Electron Configurations

**Example**



```
Carbon (Z=6): 1s^2 2s^2 2p^2
Nitrogen (Z=7): 1s^2 2s^2 2p^3
Oxygen (Z=8): 1s^2 2s^2 2p^4
Phosphorus (Z=15): 1s^2 2s^2 2p^6 3s^2 3p^3
Sulfur (Z=16): 1s^2 2s^2 2p^6 3s^2 3p^4

Shorthand (noble gas core) notation:
Phosphorus: [Ne] 3s^2 3p^3
Sulfur:     [Ne] 3s^2 3p^4
```

### Valence Electrons and Biological Bonding Behavior

**Key Points**

- **Valence electrons**: electrons in the outermost occupied principal shell; these determine an atom's bonding behavior and chemical reactivity.
- Atoms tend toward electron configurations resembling the nearest noble gas (a filled outer shell — the **octet rule** for main-group elements), achieved by gaining, losing, or sharing electrons.
- The number of valence electrons directly predicts the number of covalent bonds an atom typically forms in biological molecules.

| Element | Z | Valence Electrons | Typical Covalent Bonds Formed | Biological Role |
| --- | --- | --- | --- | --- |
| Hydrogen (H) | 1 | 1 | 1 | Universal in biomolecules; hydrogen bonding |
| Carbon (C) | 6 | 4 | 4 | Backbone of all organic molecules |
| Nitrogen (N) | 7 | 5 | 3 (plus 1 lone pair) | Amino acids, nucleotide bases, amines |
| Oxygen (O) | 8 | 6 | 2 (plus 2 lone pairs) | Carbonyls, hydroxyls, water |
| Phosphorus (P) | 15 | 5 | 5 (in phosphate esters, expanded octet) | ATP, nucleic acid backbone, phospholipids |
| Sulfur (S) | 16 | 6 | 2 (commonly; expanded octet in some contexts) | Disulfide bonds, cysteine/methionine side chains |

This valence pattern directly explains carbon's unique role as the backbone of organic chemistry: with 4 valence electrons, it can form 4 stable covalent bonds, enabling long chains, branching, and ring structures — the structural basis of all biological macromolecules.

### Ions and Biological Relevance

**Key Points**

- Loss of electrons yields a **cation** (net positive charge); gain of electrons yields an **anion** (net negative charge).
- Many biologically essential ions arise from elements achieving stable (noble-gas-like) electron configurations through electron transfer.

**Example**



```
Sodium (Na, Z=11): [Ne] 3s^1  ->  loses 1 electron  ->  Na+ : [Ne] (stable, like Neon)
Chlorine (Cl, Z=17): [Ne] 3s^2 3p^5  ->  gains 1 electron  ->  Cl- : [Ar] (stable, like Argon)
Calcium (Ca, Z=20): [Ar] 4s^2  ->  loses 2 electrons  ->  Ca2+ : [Ar] (stable, like Argon)
```

Biologically critical ions formed this way include $\text{Na}^+$, $\text{K}^+$, $\text{Ca}^{2+}$, $\text{Cl}^-$, and $\text{Mg}^{2+}$ — central to membrane potential (Na$^+$/K$^+$ gradients), muscle contraction and signal transduction (Ca$^{2+}$), and enzyme cofactor function (Mg$^{2+}$).

### Periodic Trends Relevant to Biochemistry

| Trend | Definition | Biological Relevance |
| --- | --- | --- |
| Electronegativity | Tendency of an atom to attract shared electrons in a bond | Determines bond polarity (e.g., O and N are highly electronegative, creating polar C=O, O-H, N-H bonds essential to hydrogen bonding, water's properties, and protein secondary structure) |
| Atomic radius | Size of the electron cloud | Affects steric interactions and packing in macromolecular structures |
| Ionization energy | Energy required to remove an electron | Relates to how readily an atom forms a cation |
| Electron affinity | Energy change upon gaining an electron | Relates to how readily an atom forms an anion |

Electronegativity generally increases across a period (left to right) and decreases down a group; on the Pauling scale, oxygen (3.44) and nitrogen (3.04) are substantially more electronegative than carbon (2.55) and hydrogen (2.20), which is the direct chemical basis for the polarity of water, the hydrogen-bonding network stabilizing DNA base pairing and protein secondary structure, and the dipole character of the peptide bond.

### Isotope Effects in Biological/Analytical Techniques

**Key Points**

- **Mass spectrometry**: distinguishes isotopes by mass-to-charge ratio; used extensively in proteomics (peptide mass fingerprinting) and metabolomics.
- **NMR spectroscopy**: relies on nuclear spin properties specific to certain isotopes ($^1\text{H}$, $^{13}\text{C}$, $^{15}\text{N}$, $^{31}\text{P}$ are NMR-active; $^{12}\text{C}$ and $^{16}\text{O}$ are not, due to having zero nuclear spin), foundational to structural biology (protein/nucleic acid structure determination).
- **Stable isotope labeling by amino acids in cell culture (SILAC)**: a quantitative proteomics technique using $^{13}\text{C}$/$^{15}\text{N}$-labeled amino acids to compare protein abundance between cell populations via mass spectrometry.
- **Isotope dilution / tracer studies**: administering a labeled compound (e.g., $^{13}\text{C}$-glucose) and tracking its incorporation into metabolic products to map metabolic flux.

### Common Pitfalls and Misconceptions

1. **Confusing atomic number and mass number**: $Z$ (protons) defines element identity and never changes without nuclear transmutation; $A$ (protons + neutrons) varies between isotopes of the same element.
2. **Assuming isotopes have different chemical behavior**: isotopes of an element have essentially identical chemical bonding behavior (governed by identical electron configuration); differences are physical/nuclear (mass, radioactivity, NMR activity), not chemical reactivity in typical contexts. [Inference] Very small "kinetic isotope effects" on reaction rates do exist due to mass differences affecting bond vibration frequencies, but these are generally negligible for macroscopic biological function outside specialized tracer/mechanistic studies.
3. **Miscounting valence electrons for transition metals**: main-group octet-rule logic (used above for C, N, O, P, S) does not straightforwardly apply to transition metals (e.g., Fe, Zn, Cu in metalloenzymes), which commonly exhibit variable oxidation states and more complex d-orbital bonding behavior.
4. **Ignoring the diagonal filling rule**: assuming electrons fill in strict order of principal quantum number $n$ (e.g., assuming 3d fills before 4s) leads to incorrect configurations for elements like potassium and calcium, where 4s fills before 3d despite having a higher principal quantum number.

**Conclusion**

Atomic structure — the arrangement of protons, neutrons, and electrons — establishes the chemical logic underlying all of biology. Isotopic variation (same protons, different neutrons) provides essential tools for dating, tracing, and analytical techniques (radiocarbon dating, metabolic tracer studies, NMR, mass spectrometry) without altering chemical reactivity. Electron configuration, governed by the Aufbau principle, Pauli exclusion, and Hund's rule, determines valence electron count, which in turn dictates bonding capacity and explains carbon's central role as the biological backbone element, along with the reactivity patterns of nitrogen, oxygen, phosphorus, and sulfur that define the chemistry of proteins, nucleic acids, lipids, and carbohydrates.

**Related Topics**

- Chemical Bonding: Covalent, Ionic, and Hydrogen Bonds
- Water's Properties and Biological Significance (polarity, hydrogen bonding)
- pH, Acids, Bases, and Buffers
- Organic Functional Groups in Biomolecules
- Mass Spectrometry and NMR in Structural Biology
- Radiometric Dating Methods
- Periodic Table Trends and Biochemical Reactivity