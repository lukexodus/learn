## Electron Configuration and Valence


### Overview and Learning Path

**Electron configuration** describes how the electrons of an atom are distributed among energy levels and orbitals. **Valence** describes an atom's combining capacity: how many bonds it typically forms, which is set mainly by its outermost (valence) electrons. Together they explain why carbon, hydrogen, oxygen, nitrogen, phosphorus, and sulfur (the elements that dominate biological molecules) bond as they do, and therefore why water, proteins, nucleic acids, lipids, and carbohydrates have the structures they have.

**Learning progression:**

1. Prerequisites: atomic structure vocabulary.
2. Concrete start: why oxygen forms two bonds and carbon four.
3. Quantum numbers, shells, subshells, and orbitals.
4. Rules for filling orbitals and writing configurations.
5. Valence electrons, the periodic table, and the octet rule.
6. Valence, bonding, and ions.
7. Biological applications: CHONPS, redox, and metal ions.
8. Exceptions, common errors, and practice.

**A note on models:** Orbitals are mathematical descriptions of where electrons are likely to be found, not tracks along which electrons travel. The shell-and-orbital model below is a simplified account derived from quantum mechanics, and it works very well for the light elements of biology.

---

### Prerequisites

We need these first, because every later section assumes them.

| Term | Definition | Why it is needed |
| --- | --- | --- |
| **Atom** | The smallest unit of a chemical element, with a central nucleus surrounded by electrons. | Electron configuration describes one atom. |
| **Proton, neutron, electron** | Protons (charge $+1$) and neutrons (charge 0) sit in the nucleus; electrons (charge $-1$) occupy the region around it. Electron mass is about $1/1836$ that of a proton. | Electrons determine chemical behavior. |
| **Atomic number ($Z$)** | The number of protons. In a neutral atom it also equals the number of electrons. | Tells how many electrons must be placed. |
| **Mass number ($A$)** | Protons plus neutrons. | Distinguishes isotopes; it does not change the electron configuration. |
| **Ion** | An atom with unequal protons and electrons, so it carries a net charge. A cation is positive; an anion is negative. | Valence often involves gaining or losing electrons. |
| **Energy level** | A state of the atom with a specific, quantized energy. | Electrons occupy discrete levels, not arbitrary energies. |
| **Coulomb attraction** | Opposite charges attract; like charges repel. | Explains why electrons are held and why they repel each other. |
| **Chemical bond** | An attraction that holds atoms together. | Valence describes bond formation. |

---

### Starting Concretely: Why Different Atoms Form Different Numbers of Bonds

Consider the simplest hydrides (compounds with hydrogen) of four biological elements:

| Compound | Formula | Bonds to the central atom |
| --- | --- | --- |
| Methane | $CH_4$ | 4 |
| Ammonia | $NH_3$ | 3 |
| Water | $H_2O$ | 2 |
| Hydrogen fluoride | $HF$ | 1 |

**Observations to extract:**

- The number of bonds falls by one as atomic number rises from carbon (6) to nitrogen (7), oxygen (8), and fluorine (9).
- Hydrogen always forms one bond.
- Each hydrogen atom adds one electron to the central atom's share, and the central atom ends up surrounded by eight electrons in each compound (shared plus unshared).

**Principle:** The number of bonds an atom forms depends on how many electrons it has in its outermost shell and how many it needs to fill that shell. The rest of this reference builds the model that predicts this.

---

### Electron Structure of the Atom

#### Quantum Numbers

Each electron in an atom is described by four quantum numbers. These are not arbitrary labels; each arises from the mathematics of the electron's wave behavior.

| Quantum number | Symbol | Allowed values | Meaning |
| --- | --- | --- | --- |
| **Principal** | $n$ | $1, 2, 3, \dots$ | Shell (energy level and approximate size). Higher $n$ means higher energy and greater average distance from the nucleus. |
| **Angular momentum (azimuthal)** | $l$ | $0, 1, \dots, n-1$ | Subshell and orbital shape: $l = 0$ is $s$, $1$ is $p$, $2$ is $d$, $3$ is $f$. |
| **Magnetic** | $m_l$ | $-l, \dots, 0, \dots, +l$ | Orientation of the orbital; the number of orbitals in a subshell is $2l + 1$. |
| **Spin** | $m_s$ | $+\tfrac{1}{2}$ or $-\tfrac{1}{2}$ | Intrinsic spin orientation of the electron. |

#### Orbitals, Subshells, and Capacities

An **orbital** is a region of space described by a wave function in which an electron can be found; each orbital holds at most two electrons, which must have opposite spins.

| Subshell | $l$ | Number of orbitals | Maximum electrons | Shape (simplified) |
| --- | --- | --- | --- | --- |
| $s$ | 0 | 1 | 2 | Spherical |
| $p$ | 1 | 3 | 6 | Dumbbell, three perpendicular orientations ($p_x, p_y, p_z$) |
| $d$ | 2 | 5 | 10 | Cloverleaf and related shapes |
| $f$ | 3 | 7 | 14 | More complex |

**Capacity of a shell:** The maximum number of electrons in shell $n$ is $2n^2$.

| Shell $n$ | Subshells present | Maximum electrons ($2n^2$) |
| --- | --- | --- |
| 1 | $1s$ | 2 |
| 2 | $2s, 2p$ | 8 |
| 3 | $3s, 3p, 3d$ | 18 |
| 4 | $4s, 4p, 4d, 4f$ | 32 |

**Worked check:** For $n = 3$, the subshells hold $2 + 6 + 10 = 18$ electrons, matching $2(3)^2 = 18$.

```mermaid
flowchart TD
    A["Atom"] --> B["Shell n (energy level)"]
    B --> C["Subshell l (s, p, d, f)"]
    C --> D["Orbital m_l (holds up to 2 electrons)"]
    D --> E["Electron with spin m_s (+1/2 or -1/2)"]
```

#### Why Shells Are Separated by Energy

Electrons closer to the nucleus (low $n$) are held more tightly because the Coulomb attraction is stronger at short distance. Within one shell, subshells differ in energy in multi-electron atoms because of **penetration** and **shielding**: $s$ electrons spend more time near the nucleus than $p$ electrons of the same shell, so they experience a stronger effective nuclear charge. As a result, in multi-electron atoms the order of energy is $ns < np < nd < nf$ within a shell. (In hydrogen, with only one electron, subshells of the same $n$ have essentially the same energy.)

---

### Rules for Filling Orbitals

Three rules determine the **ground-state** configuration, the lowest-energy arrangement.

| Rule | Statement | Reason |
| --- | --- | --- |
| **Aufbau principle** | Electrons fill the lowest-energy available orbitals first. | The ground state is the lowest-energy state. |
| **Pauli exclusion principle** | No two electrons in one atom can have the same four quantum numbers; an orbital holds at most two electrons, with opposite spins. | A fundamental property of electrons (fermions). |
| **Hund's rule** | In a set of orbitals of equal energy (such as three $p$ orbitals), electrons occupy separate orbitals with parallel spins before any orbital is doubly occupied. | Separate orbitals reduce electron–electron repulsion and give a lower-energy state. |

#### The Filling Order

For most atoms, orbitals are filled in this approximate order, which follows the $n + l$ rule (lower $n + l$ first; for ties, lower $n$ first):

$$1s < 2s < 2p < 3s < 3p < 4s < 3d < 4p < 5s < 4d < 5p < 6s < 4f < 5d < 6p < 7s < 5f < 6d < 7p$$

```mermaid
flowchart LR
    A["1s"] --> B["2s"] --> C["2p"] --> D["3s"] --> E["3p"] --> F["4s"] --> G["3d"] --> H["4p"] --> I["5s"] --> J["4d"] --> K["5p"]
```

For biology, only the first four rows of the periodic table (through calcium, $Z = 20$, plus the transition metals iron, zinc, copper, manganese, cobalt, molybdenum, and others) are routinely needed.

#### Notation

**Full notation:** subshell labels with superscripts for the number of electrons, for example $1s^2\,2s^2\,2p^4$.

**Noble-gas (condensed) notation:** the inner filled shells are replaced by the symbol of the preceding noble gas in brackets, for example $[\text{He}]\,2s^2\,2p^4$.

**Orbital box diagram:** each orbital is a box and each electron an arrow; this shows Hund's rule and spin pairing explicitly.

---

### Worked Examples: Writing Electron Configurations

Steps for any neutral atom:

1. Find the atomic number $Z$ (the number of electrons).
2. Fill orbitals in the order above, respecting capacities.
3. Stop when all $Z$ electrons are placed.
4. Check that the superscripts sum to $Z$.

#### Ground-State Configurations of Biologically Important Elements

| Element | Symbol | $Z$ | Electron configuration | Condensed | Valence electrons |
| --- | --- | --- | --- | --- | --- |
| Hydrogen | H | 1 | $1s^1$ | $1s^1$ | 1 |
| Carbon | C | 6 | $1s^2\,2s^2\,2p^2$ | $[\text{He}]\,2s^2\,2p^2$ | 4 |
| Nitrogen | N | 7 | $1s^2\,2s^2\,2p^3$ | $[\text{He}]\,2s^2\,2p^3$ | 5 |
| Oxygen | O | 8 | $1s^2\,2s^2\,2p^4$ | $[\text{He}]\,2s^2\,2p^4$ | 6 |
| Sodium | Na | 11 | $1s^2\,2s^2\,2p^6\,3s^1$ | $[\text{Ne}]\,3s^1$ | 1 |
| Magnesium | Mg | 12 | $1s^2\,2s^2\,2p^6\,3s^2$ | $[\text{Ne}]\,3s^2$ | 2 |
| Phosphorus | P | 15 | $1s^2\,2s^2\,2p^6\,3s^2\,3p^3$ | $[\text{Ne}]\,3s^2\,3p^3$ | 5 |
| Sulfur | S | 16 | $1s^2\,2s^2\,2p^6\,3s^2\,3p^4$ | $[\text{Ne}]\,3s^2\,3p^4$ | 6 |
| Chlorine | Cl | 17 | $1s^2\,2s^2\,2p^6\,3s^2\,3p^5$ | $[\text{Ne}]\,3s^2\,3p^5$ | 7 |
| Potassium | K | 19 | $1s^2\,2s^2\,2p^6\,3s^2\,3p^6\,4s^1$ | $[\text{Ar}]\,4s^1$ | 1 |
| Calcium | Ca | 20 | $1s^2\,2s^2\,2p^6\,3s^2\,3p^6\,4s^2$ | $[\text{Ar}]\,4s^2$ | 2 |

#### Detailed Example: Oxygen ($Z = 8$)

- Fill $1s$ (2 electrons), then $2s$ (2 electrons), leaving 4 for the $2p$ subshell.
- Configuration: $1s^2\,2s^2\,2p^4$. Check: $2 + 2 + 4 = 8$.
- Box diagram for the $2p$ subshell, applying Hund's rule: the first three electrons occupy $p_x$, $p_y$, $p_z$ singly with parallel spins, and the fourth pairs up in one of them.

| Orbital | $2p_x$ | $2p_y$ | $2p_z$ |
| --- | --- | --- | --- |
| Electrons | $\uparrow\downarrow$ | $\uparrow$ | $\uparrow$ |

Oxygen has **two unpaired electrons** (in $2p_y$ and $2p_z$) and two lone pairs overall in the valence shell (one in $2s$ and one in $2p_x$), which is why it forms two bonds.

#### Detailed Example: Carbon ($Z = 6$)

- Ground state: $1s^2\,2s^2\,2p^2$, with two unpaired electrons in separate $2p$ orbitals. Taken literally, this suggests carbon would form only two bonds.
- Carbon actually forms four equivalent bonds in methane. The standard explanation is **hybridization**: the $2s$ and three $2p$ orbitals mix into four equivalent $sp^3$ orbitals, each containing one electron, which can each form a bond. Promoting one $2s$ electron to the empty $2p$ orbital costs some energy, which is more than repaid by the energy released when four bonds form instead of two.

#### Detailed Example: Iron ($Z = 26$)

- Configuration: $[\text{Ar}]\,4s^2\,3d^6$.
- Although $4s$ fills before $3d$, when a transition metal **loses** electrons to become a cation, it loses the $4s$ electrons first. Thus $Fe^{2+}$ is $[\text{Ar}]\,3d^6$ and $Fe^{3+}$ is $[\text{Ar}]\,3d^5$.
- The ability of iron to interconvert between $Fe^{2+}$ and $Fe^{3+}$ makes it useful in electron-transfer proteins and in oxygen binding by hemoglobin and myoglobin.

**Key Points**

- Fill orbitals in order of increasing energy, at most two electrons per orbital with opposite spins, and spread electrons across equal-energy orbitals first (Hund's rule).
- Valence electrons are the electrons in the outermost shell (for main-group elements).
- A configuration's superscripts must sum to the atomic number for a neutral atom.

**Checkpoint 1:** Write the configuration of phosphorus ($Z = 15$) and state its valence electrons.

*Answer:* $1s^2\,2s^2\,2p^6\,3s^2\,3p^3$; five valence electrons ($3s^2\,3p^3$).

**Checkpoint 2:** Why does oxygen have two unpaired electrons, not four?

*Answer:* Its four $2p$ electrons occupy three orbitals. By Hund's rule, three occupy separate orbitals, and the fourth must pair with one of them, leaving two orbitals singly occupied.

---

### Valence Electrons and the Periodic Table

**Valence electrons** are the outermost-shell electrons that participate in bonding. For main-group elements (groups 1, 2, and 13 to 18), the number of valence electrons equals the last digit of the group number (helium is an exception: 2 valence electrons in group 18). Elements in the same group have the same number of valence electrons and therefore similar chemistry.

| Group | Valence electrons | Common biological elements |
| --- | --- | --- |
| 1 | 1 | H, Na, K |
| 2 | 2 | Mg, Ca |
| 14 | 4 | C |
| 15 | 5 | N, P |
| 16 | 6 | O, S, Se |
| 17 | 7 | Cl, I |
| 18 | 8 (He: 2) | Noble gases (rarely bond) |

**Core versus valence electrons:** Inner (core) electrons are held tightly and do not usually take part in bonding. In the chlorine example, $1s^2\,2s^2\,2p^6$ are core and $3s^2\,3p^5$ are valence.

#### Periodic Trends That Follow from Electron Configuration

| Trend | Across a period (left to right) | Down a group | Reason |
| --- | --- | --- | --- |
| **Atomic radius** | Decreases | Increases | Across: more protons pull the same shell closer. Down: a new shell is added. |
| **Ionization energy** (energy to remove an electron) | Generally increases | Decreases | Tighter binding across a period; greater distance and shielding down a group. |
| **Electron affinity** (attraction for an added electron) | Generally becomes more negative (more favorable) | Generally less favorable | Similar reasons; there are exceptions. |
| **Electronegativity** (tendency to attract shared electrons in a bond) | Increases | Decreases | Follows effective nuclear charge and distance. |

**Electronegativity values (Pauling scale, approximate):**

| H | C | N | O | P | S | Na | K |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 2.20 | 2.55 | 3.04 | 3.44 | 2.19 | 2.58 | 0.93 | 0.82 |

Electronegativity differences guide bond polarity (see below). Values differ slightly between sources and scales.

---

### The Octet Rule, Duet Rule, and Valence

#### The Octet Rule

Atoms of main-group elements tend to gain, lose, or share electrons to reach a valence shell with **eight electrons** (the configuration $ns^2\,np^6$ of a noble gas). Hydrogen, with only a $1s$ shell, follows the **duet rule** and tends toward two electrons.

#### Valence (Combining Capacity)

For the light nonmetals, the typical valence (number of covalent bonds) is:

$$\text{valence} = 8 - (\text{number of valence electrons}) \qquad (\text{for groups 14 to 17})$$

| Element | Valence electrons | Typical bonds ($8 - e^-$) |
| --- | --- | --- |
| C | 4 | 4 |
| N | 5 | 3 |
| O | 6 | 2 |
| Cl | 7 | 1 |
| H | 1 | 1 (duet rule: $2 - 1$) |

This reproduces the observation in the opening table ($CH_4$, $NH_3$, $H_2O$, $HF$).

#### Worked Example: Water

Oxygen has 6 valence electrons and needs 2 more. Each hydrogen has 1 and needs 1 more. Oxygen shares one electron pair with each hydrogen, giving oxygen $4 + 2 \times 2$... counting precisely: oxygen has two bonding pairs and two lone pairs, a total of 8 valence electrons, and each hydrogen has 2 electrons in its shell.

#### Exceptions to the Octet Rule

| Exception type | Description | Example |
| --- | --- | --- |
| **Expanded octet** | Elements from period 3 or below may have more than eight valence electrons around the atom. The traditional explanation involving $d$ orbitals is now considered less important than other factors (such as bonding with highly electronegative atoms and ionic contributions); the descriptions remain a matter of ongoing discussion in the chemistry literature. | Phosphorus in phosphate ($PO_4^{3-}$), sulfur in sulfate ($SO_4^{2-}$) |
| **Incomplete octet** | Fewer than eight electrons around the atom. | Boron in $BF_3$ (six); hydrogen (two) |
| **Odd-electron species (free radicals)** | An unpaired electron, so the octet cannot be completed for all atoms. | Nitric oxide ($NO$), superoxide ($O_2^{\bullet-}$), hydroxyl radical ($\bullet OH$) |

The octet rule is a useful guide, not a law. It works best for C, N, O, and F.

---

### Valence and Bond Types

#### Covalent Bonds

A **covalent bond** is a pair of electrons shared between two atoms. Each shared pair counts toward the octet of both atoms.

| Bond order | Description | Biological example |
| --- | --- | --- |
| **Single** | One shared pair | C–C in the carbon backbone of fatty acids |
| **Double** | Two shared pairs | C=O in carbonyl groups; C=C in unsaturated fatty acids |
| **Triple** | Three shared pairs | N≡N in atmospheric nitrogen; rare in biological molecules |

#### Polar and Nonpolar Covalent Bonds

When two bonded atoms differ in electronegativity, the shared electrons spend more time near the more electronegative atom, giving a **polar covalent bond** with partial charges ($\delta^+$ and $\delta^-$). A rough convention (not a sharp boundary) classifies bonds by the electronegativity difference $\Delta EN$:

| $\Delta EN$ | Bond character (approximate) | Example |
| --- | --- | --- |
| 0 to about 0.4 | Nonpolar covalent | C–H ($\Delta EN = 0.35$), $O_2$ |
| About 0.4 to 1.7 | Polar covalent | O–H ($\Delta EN = 1.24$), N–H ($0.84$), C=O ($0.89$) |
| Above about 1.7 | Predominantly ionic | Na–Cl ($\Delta EN = 2.23$) |

**Biological consequence:** The polarity of O–H bonds in water makes water a polar solvent and enables hydrogen bonding. The low polarity of C–H bonds makes hydrocarbon chains hydrophobic.

#### Ionic Bonds and Ions

When the electronegativity difference is large, an atom may transfer electrons entirely, creating ions that attract through electrostatic force.

**Example: sodium chloride**

- Na: $[\text{Ne}]\,3s^1 \to Na^+$: $[\text{Ne}]$ (loses its one valence electron).
- Cl: $[\text{Ne}]\,3s^2\,3p^5 \to Cl^-$: $[\text{Ar}]$ (gains one electron).
- Both ions have noble-gas configurations, so the product is stable.

**Predicting common ion charges for main-group elements:**

| Group | Typical ion | Biological examples |
| --- | --- | --- |
| 1 | $+1$ | $Na^+$, $K^+$ |
| 2 | $+2$ | $Mg^{2+}$, $Ca^{2+}$ |
| 16 | $-2$ | $S^{2-}$ (and $O^{2-}$ in solids) |
| 17 | $-1$ | $Cl^-$, $I^-$ |

Isoelectronic ions (the same electron count) have different sizes: $Na^+$ and $Mg^{2+}$ have the same configuration as neon, but the higher nuclear charge of $Mg^{2+}$ makes it smaller.

#### Hydrogen Bonds and Weak Interactions

A **hydrogen bond** is an attraction between a hydrogen atom covalently bound to a highly electronegative atom (N, O) and a lone pair on another electronegative atom. It is much weaker than a covalent bond (on the order of a few to roughly 20 kJ/mol, depending on geometry and environment, versus several hundred kJ/mol for typical covalent bonds), but huge numbers of them shape water, DNA base pairing, and protein secondary structure. Other weak interactions include van der Waals forces and the hydrophobic effect.

**Approximate bond strength comparison (typical, vary with context):**

| Interaction | Approximate strength (kJ/mol) |
| --- | --- |
| Covalent bond (C–C, C–H, O–H) | roughly 350 to 460 |
| Ionic interaction in water | about 5 to 20 (screened by water) |
| Hydrogen bond | about 4 to 25 |
| van der Waals contact | about 0.4 to 4 |

---

### Lewis Structures and Formal Charge

A **Lewis structure** shows valence electrons as dots (lone pairs) and lines (bonding pairs).

#### Steps for Drawing a Lewis Structure

1. Count the total valence electrons (add one for each negative charge; subtract one for each positive charge).
2. Place the least electronegative atom (not hydrogen) in the center and attach the others.
3. Complete the octets of the outer atoms with lone pairs.
4. Place remaining electrons on the central atom.
5. If the central atom lacks an octet, form double or triple bonds by sharing outer-atom lone pairs.
6. Compute formal charges and prefer structures that minimize them, with negative charge on the more electronegative atom.

#### Formal Charge

$$\text{FC} = (\text{valence electrons in the free atom}) - (\text{nonbonding electrons}) - \tfrac{1}{2}(\text{bonding electrons})$$

The sum of formal charges equals the overall charge of the species.

**Worked Example: Ammonium ($NH_4^+$)**

- Valence electrons: $5 + 4(1) - 1 = 8$.
- Four N–H single bonds use all 8 electrons.
- Formal charge on N: $5 - 0 - \tfrac{1}{2}(8) = +1$; each H: $1 - 0 - \tfrac{1}{2}(2) = 0$. The sum is $+1$.

**Worked Example: Carbon dioxide ($CO_2$)**

- Valence electrons: $4 + 2(6) = 16$.
- Structure: $O=C=O$ with two lone pairs on each oxygen.
- Formal charge on C: $4 - 0 - \tfrac{1}{2}(8) = 0$; each O: $6 - 4 - \tfrac{1}{2}(4) = 0$.

**Worked Example: Phosphate ($PO_4^{3-}$ , one common representation)**

- Valence electrons: $5 + 4(6) + 3 = 32$.
- A structure with four P–O single bonds and an octet on every atom places formal charge $+1$ on P and $-1$ on each of the four O atoms (sum $= -3$).
- Alternative structures with one P=O double bond and three P–O$^-$ reduce formal charges (P: 0, one O: 0, three O: $-1$) but give phosphorus ten valence electrons. Both representations appear in textbooks; the choice reflects different bonding models, and the real structure has equivalent P–O bonds with partial double-bond character.

#### Resonance

When more than one valid Lewis structure exists with the same arrangement of atoms, the real molecule is a **resonance hybrid**, an average of the contributing structures; electrons are delocalized, not oscillating between structures.

**Example: the peptide bond.** The amide group (C(=O)–N) has resonance forms in which the C–N bond has partial double-bond character. This makes the peptide bond planar and restricts rotation, which is central to protein structure.

**Example: carboxylate ($RCOO^-$).** The negative charge is shared equally between the two oxygens, which is why both C–O bonds are equivalent in length.

```mermaid
flowchart TD
    A["Count total valence electrons"] --> B["Arrange atoms (least electronegative at center, not H)"]
    B --> C["Draw single bonds between atoms"]
    C --> D["Complete octets on outer atoms with lone pairs"]
    D --> E{"Central atom has an octet?"}
    E -- "No" --> F["Convert lone pairs to double or triple bonds"]
    E -- "Yes" --> G["Calculate formal charges"]
    F --> G
    G --> H{"Equivalent alternative structures?"}
    H -- "Yes" --> I["Describe as a resonance hybrid"]
    H -- "No" --> J["Select the structure with the lowest formal charges"]
```

---

### Molecular Geometry from Valence Electrons (VSEPR)

**Valence shell electron pair repulsion (VSEPR) theory** predicts molecular shape: electron groups (bonding pairs, lone pairs, or multiple bonds counted as one group) around a central atom arrange themselves to be as far apart as possible.

| Electron groups | Lone pairs | Molecular shape | Bond angle (ideal) | Example |
| --- | --- | --- | --- | --- |
| 2 | 0 | Linear | $180^\circ$ | $CO_2$ |
| 3 | 0 | Trigonal planar | $120^\circ$ | Carbonyl carbon in formaldehyde |
| 4 | 0 | Tetrahedral | $109.5^\circ$ | $CH_4$ |
| 4 | 1 | Trigonal pyramidal | about $107^\circ$ | $NH_3$ |
| 4 | 2 | Bent | about $104.5^\circ$ | $H_2O$ |

Lone pairs repel more strongly than bonding pairs, so they compress bond angles below $109.5^\circ$ in ammonia and water.

**Hybridization summary (a bonding model consistent with VSEPR geometry):**

| Hybridization | Electron groups | Geometry | Biological example |
| --- | --- | --- | --- |
| $sp^3$ | 4 | Tetrahedral | Carbon in saturated chains; N in amines; O in alcohols |
| $sp^2$ | 3 | Trigonal planar | Carbonyl carbon; aromatic ring atoms; peptide-bond N and C |
| $sp$ | 2 | Linear | Carbon in $CO_2$; nitriles |

---

### Biological Applications

#### The CHONPS Elements

| Element | Valence | Typical role in biomolecules |
| --- | --- | --- |
| **H** | 1 | Terminal atom; participates in hydrogen bonds when attached to N or O |
| **C** | 4 | Forms chains, rings, and branching skeletons; bonds to C, H, O, N, S |
| **N** | 3 | Amino groups, nitrogenous bases, peptide bonds; lone pair accepts hydrogen bonds and protons |
| **O** | 2 | Hydroxyl, carbonyl, carboxyl, and ether groups; hydrogen-bond acceptor |
| **P** | 5 (in phosphate: forms four P–O bonds) | Phosphate groups in nucleic acids, ATP, and phospholipids |
| **S** | 2 (also higher in oxidized forms) | Thiol groups in cysteine; disulfide bridges ($–S–S–$) that stabilize protein structure |

**Why carbon is the backbone of life:** Four valence electrons and moderate electronegativity let carbon form four stable covalent bonds with itself and with H, O, and N. This allows a vast diversity of chains, branched structures, rings, and double bonds. [Inference] Carbon's special suitability, relative to alternatives such as silicon, is commonly explained by the greater strength and stability of C–C and C–H bonds and the stability of $CO_2$ as a gaseous product; such comparisons are interpretive explanations rather than direct experiments about life elsewhere.

#### Functional Groups and Valence

Each functional group is a particular valence-satisfying arrangement of atoms:

| Group | Structure | Valence accounting | Properties |
| --- | --- | --- | --- |
| Hydroxyl | –OH | O forms 2 bonds: one to C, one to H | Polar; hydrogen bonds |
| Carbonyl | C=O | O forms one double bond | Polar |
| Carboxyl | –COOH | C forms 4 bonds (one double to O, one to –OH, one to the chain) | Acidic; donates $H^+$ |
| Amino | –NH$_2$ | N forms 3 bonds with one lone pair | Basic; accepts $H^+$ |
| Sulfhydryl (thiol) | –SH | S forms 2 bonds | Forms disulfide bonds |
| Phosphate | –OPO$_3^{2-}$ | P with four P–O bonds | Negatively charged; energy transfer and information storage |
| Methyl | –CH$_3$ | C forms 4 bonds | Nonpolar; hydrophobic |

#### Ions in Biology

| Ion | Configuration of ion | Representative role |
| --- | --- | --- |
| $Na^+$ | $[\text{Ne}]$ | Nerve signaling, osmotic balance |
| $K^+$ | $[\text{Ar}]$ | Membrane potential, intracellular balance |
| $Ca^{2+}$ | $[\text{Ar}]$ | Signaling, muscle contraction, bone |
| $Mg^{2+}$ | $[\text{Ne}]$ | Stabilizing ATP and nucleic acids; enzyme cofactor |
| $Cl^-$ | $[\text{Ar}]$ | Osmotic balance, stomach acid |
| $Fe^{2+}$/$Fe^{3+}$ | $[\text{Ar}]\,3d^6$ / $[\text{Ar}]\,3d^5$ | Oxygen transport, electron transfer |
| $Zn^{2+}$ | $[\text{Ar}]\,3d^{10}$ | Structural role in zinc-finger proteins; enzyme cofactor |
| $Cu^{+}$/$Cu^{2+}$ | $[\text{Ar}]\,3d^{10}$ / $[\text{Ar}]\,3d^{9}$ | Electron transfer (for example, in cytochrome c oxidase) |

**Why $Zn^{2+}$ is redox-inactive in biology:** Its filled $3d^{10}$ subshell is stable and not readily oxidized or reduced under physiological conditions, which suits it to structural and Lewis-acid roles.

#### Redox Chemistry

**Oxidation** is loss of electrons (or a shift of electron density away from an atom); **reduction** is gain (or a shift toward it). The biological handling of electrons, especially in respiration and photosynthesis, follows from valence electron availability.

Example for iron in an electron-transfer protein:

$$Fe^{3+} + e^- \rightleftharpoons Fe^{2+}$$

In carbon compounds, oxidation state tracks how many bonds carbon has to more electronegative atoms (O, N): in methane carbon is highly reduced; in $CO_2$ it is fully oxidized. Metabolism releases energy by moving carbon from reduced forms (sugars, fats) toward oxidized forms ($CO_2$).

**Worked comparison of carbon oxidation states:**

| Compound | Formula | Oxidation state of C (formal bookkeeping) |
| --- | --- | --- |
| Methane | $CH_4$ | $-4$ |
| Methanol | $CH_3OH$ | $-2$ |
| Formaldehyde | $CH_2O$ | $0$ |
| Formic acid | $HCOOH$ | $+2$ |
| Carbon dioxide | $CO_2$ | $+4$ |

#### Radicals and Reactive Oxygen Species

Molecular oxygen ($O_2$) has two unpaired electrons in its ground state (a property that simple Lewis structures do not capture but molecular orbital theory explains). Partial reduction of oxygen produces reactive species with unpaired electrons or high reactivity, such as superoxide ($O_2^{\bullet-}$), hydrogen peroxide ($H_2O_2$), and the hydroxyl radical ($\bullet OH$). Cells control these with enzymes (superoxide dismutase, catalase) and antioxidants.

#### Coordination Chemistry of Metals

Transition-metal ions in proteins (for example, heme iron, zinc in zinc fingers) bind ligands through **coordinate (dative) covalent bonds**, in which both electrons of the shared pair come from the ligand (for example, a lone pair on N, O, or S). The number of ligands is the **coordination number** (commonly 4 or 6 for biological metals).

---

### Excited States, Spectra, and Light

An electron can absorb energy and move to a higher-energy orbital (an **excited state**), then return to a lower state, releasing energy (heat or light). The energy of a photon absorbed or emitted equals the gap between levels:

$$\Delta E = h\nu = \frac{hc}{\lambda}$$

where $h$ is Planck's constant ($6.626 \times 10^{-34}$ J·s), $c$ is the speed of light, $\nu$ is frequency, and $\lambda$ is wavelength.

**Worked Example:** For light of wavelength $\lambda = 500$ nm:

$$E = \frac{(6.626 \times 10^{-34})(3.00 \times 10^{8})}{500 \times 10^{-9}} \approx 3.98 \times 10^{-19}\ \text{J per photon}$$

**Biological relevance:**

- **Chlorophyll** absorbs light because the energy of visible photons matches electronic transitions in its conjugated (alternating single and double bond) system; the absorbed energy drives photosynthesis.
- **Fluorescent proteins** (such as green fluorescent protein) absorb and re-emit light through electronic transitions in a chromophore, which is the basis of many imaging methods.
- **Ultraviolet damage to DNA** involves absorption by the nucleotide bases.

---

### Isotopes and Electron Configuration

Isotopes of an element differ in neutron number but have the same number of protons and electrons, so they have the **same electron configuration** and nearly identical chemistry. For example, $^{12}C$, $^{13}C$, and $^{14}C$ all have $1s^2\,2s^2\,2p^2$. Small mass differences produce slightly different reaction rates (isotope effects), which is exploited in tracing metabolism and dating, but the bonding behavior is the same.

---

### Exceptions and Subtleties in Configurations

| Case | Observed configuration | Notes |
| --- | --- | --- |
| **Chromium** ($Z = 24$) | $[\text{Ar}]\,4s^1\,3d^5$ (not $4s^2\,3d^4$) | A half-filled $d$ subshell and a half-filled $s$ give extra stability from exchange energy and reduced repulsion. |
| **Copper** ($Z = 29$) | $[\text{Ar}]\,4s^1\,3d^{10}$ (not $4s^2\,3d^9$) | A completely filled $d$ subshell is favorable. |
| **Transition-metal cations** | Lose $4s$ electrons before $3d$ electrons | The filling order and the removal order differ because once $3d$ is occupied, orbital energies rearrange. |

Further subtleties:

- The simple $n+l$ filling order is a **rule of thumb** that has a small number of exceptions across the periodic table, especially for transition metals, lanthanides, and actinides. Experimental spectroscopic data decide the true ground state.
- The orbital picture treats electrons as occupying individual orbitals, but electrons in multi-electron atoms interact, so orbitals are an approximation (the independent-electron approximation).
- Hund's rule and the Aufbau principle describe ground states. Excited or ionized states follow different arrangements.

---

### Common Errors and Misconceptions

| Misconception | Correction |
| --- | --- |
| **Electrons orbit the nucleus like planets.** | Electrons are described by orbitals, which are probability distributions, not paths. The planetary (Bohr) picture is a historical stepping stone. |
| **Valence electrons are all electrons in the atom.** | Only the outermost-shell electrons (for main-group atoms) take part in typical bonding; core electrons do not. |
| **The octet rule always applies.** | It fails for expanded octets (P, S), incomplete octets (B), and odd-electron molecules. It works best for period 2 elements. |
| **Valence is the same as charge or oxidation state.** | Valence counts bonds formed; ionic charge and oxidation state count electron transfer or bookkeeping. Carbon has valence 4 in both $CH_4$ and $CO_2$, but different oxidation states. |
| **4s fills before 3d, so 4s is always the higher-energy orbital when filled.** | The $4s$ subshell fills first but is lost first on ionization, because $3d$ lowers in energy once occupied. |
| **Ground-state carbon has two unpaired electrons, so it forms two bonds.** | Carbon forms four bonds through promotion and hybridization. |
| **Double bonds are twice as strong as single bonds.** | Double bonds are stronger than single bonds but not twice as strong, and the $\pi$ component is weaker than the $\sigma$ component. |
| **Hydrogen bonds are real covalent bonds.** | They are electrostatic-dominated intermolecular attractions, far weaker than covalent bonds (though they have some partial covalent character in some analyses). |
| **Resonance structures flip back and forth.** | The true structure is a single, delocalized hybrid; individual resonance structures are not real. |
| **Isotopes have different electron configurations.** | Isotopes have identical electron configurations and nearly identical chemistry. |
| **Atoms "want" to fill their shells.** | This is shorthand. Filled shells are lower in energy and so are favored; atoms have no desires. |

---

### Reference Formulas and Rules

| Concept | Formula or rule |
| --- | --- |
| Electrons in a neutral atom | $Z$ |
| Orbitals in a subshell | $2l + 1$ |
| Maximum electrons in subshell | $2(2l + 1)$ |
| Maximum electrons in shell | $2n^2$ |
| Allowed $l$ for given $n$ | $0$ to $n - 1$ |
| Typical covalent valence (groups 14 to 17) | $8 - (\text{valence electrons})$ |
| Formal charge | $V - N - B/2$ |
| Photon energy | $E = hc/\lambda$ |
| Filling order | $1s, 2s, 2p, 3s, 3p, 4s, 3d, 4p, 5s, 4d, 5p, 6s, \dots$ |
| Ion charges from configuration | Main-group metals lose valence electrons; nonmetals gain until the octet is reached |

---

### Practice Exercises

1. Write the full electron configuration of sulfur ($Z = 16$), state the number of valence electrons, and predict its typical number of covalent bonds.

   *Answer:* $1s^2\,2s^2\,2p^6\,3s^2\,3p^4$; six valence electrons; typically two bonds ($8 - 6$), as in $H_2S$ and the thiol group (higher valences are seen in oxidized sulfur compounds).
2. Write the configuration of $Ca^{2+}$ and name the noble gas it resembles.

   *Answer:* Neutral Ca is $[\text{Ar}]\,4s^2$; losing the two $4s$ electrons gives $[\text{Ar}]$, the same electron count as argon (18 electrons).
3. How many unpaired electrons does nitrogen ($Z = 7$) have in its ground state, and what does this predict?

   *Answer:* Three (one in each $2p$ orbital, by Hund's rule), predicting three covalent bonds, as in $NH_3$.
4. Draw the Lewis structure of $H_2O$ and state the molecular shape and approximate H–O–H bond angle.

   *Answer:* Oxygen is bonded to two hydrogens with two lone pairs. Four electron groups give tetrahedral electron geometry, and two lone pairs make the molecular shape bent, with a bond angle of about $104.5^\circ$.
5. Use electronegativity values to classify the bonds C–H, O–H, and Na–Cl.

   *Answer:* C–H ($\Delta EN \approx 0.35$) is nonpolar covalent; O–H ($\approx 1.24$) is polar covalent; Na–Cl ($\approx 2.23$) is predominantly ionic.
6. Write the configurations of $Fe^{2+}$ and $Fe^{3+}$ and explain why $Fe^{3+}$ is relatively stable.

   *Answer:* $Fe^{2+}$ is $[\text{Ar}]\,3d^6$ and $Fe^{3+}$ is $[\text{Ar}]\,3d^5$. The half-filled $3d$ subshell of $Fe^{3+}$ contributes to its stability, which is one reason $Fe^{3+}$ is common, although stability in a real environment also depends on ligands and conditions.
7. Calculate the number of valence electrons in the sulfate ion ($SO_4^{2-}$).

   *Answer:* $6 + 4(6) + 2 = 32$.
8. Calculate the energy of a photon of wavelength 700 nm.

   *Answer:* $E = hc/\lambda = (6.626 \times 10^{-34})(3.00 \times 10^{8})/(700 \times 10^{-9}) \approx 2.84 \times 10^{-19}$ J.

---

### Summary Table

| Topic | Core idea |
| --- | --- |
| Quantum numbers | $n$, $l$, $m_l$, $m_s$ specify an electron's shell, subshell, orbital, and spin. |
| Filling rules | Aufbau (lowest energy first), Pauli (max two per orbital, opposite spins), Hund (spread out before pairing). |
| Valence electrons | Outermost-shell electrons; set by the group number for main-group elements. |
| Octet and duet rules | Atoms tend to reach 8 (H: 2) valence electrons; there are important exceptions. |
| Valence (bonds) | C 4, N 3, O 2, H 1 follow from $8 - $ valence electrons. |
| Bond types | Covalent (shared), polar covalent (unequal sharing), ionic (transfer), plus weak interactions. |
| Lewis structures and VSEPR | Count electrons, place pairs, compute formal charge, predict shape from electron-group repulsion. |
| Biological relevance | CHONPS valences define biomolecule structure; ions and transition metals support signaling, structure, and redox. |
| Subtleties | Transition-metal exceptions, $4s$/$3d$ ordering, hybridization, resonance. |

**Key Points**

- An electron configuration lists the occupied orbitals and follows the Aufbau, Pauli, and Hund rules.
- Valence electrons determine how many bonds an atom forms and whether it tends to lose, gain, or share electrons.
- Bonding trends in C, N, O, and H (valences 4, 3, 2, and 1) arise directly from their valence-shell structure.
- Electronegativity differences predict bond polarity, which in turn shapes the properties of water, proteins, and membranes.
- Ions and transition metals in biology derive their roles from their configurations (stable noble-gas-like cations, accessible oxidation states for iron and copper, and the redox-inert $d^{10}$ zinc ion).
- The orbital and octet models are useful approximations with known exceptions.

**Conclusion**

Electron configuration gives a systematic account of where an atom's electrons reside, and the outermost of those electrons determine valence. From this one idea follow the bonding patterns of carbon, hydrogen, oxygen, nitrogen, phosphorus, and sulfur, the polarity of water, the geometry of biological molecules, the behavior of biologically essential ions, and the electron-transfer reactions that power metabolism. Mastery of the filling rules, valence electron counting, and the main exceptions provides the foundation for understanding molecular structure and chemical reactivity throughout biology.

**Next Steps**

- Practice writing configurations and box diagrams for the first 36 elements until the filling order is automatic.
- Draw Lewis structures and predict VSEPR shapes for common biological small molecules (water, ammonia, carbon dioxide, methane, phosphate).
- Study covalent, ionic, and hydrogen bonding in more depth, then apply them to macromolecule structure.
- Explore molecular orbital theory for a better account of oxygen, delocalized systems, and light absorption.

**Related Topics**

- Atomic Structure and the Periodic Table
- Chemical Bonds and Molecular Structure
- Polarity, Hydrogen Bonding, and the Properties of Water
- Functional Groups and Organic Molecules
- Acids, Bases, and pH
- Oxidation–Reduction Reactions in Metabolism
- Metal Ions and Cofactors in Enzymes
- Molecular Orbital Theory and Hybridization
- Spectroscopy and Light Absorption in Biomolecules
- Isotopes and Radioactive Tracers