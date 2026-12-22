## Nucleotide Structure


### Overview

**Nucleotides** are the monomeric building blocks of nucleic acids (DNA and RNA). They also serve as energy carriers (ATP, GTP), signaling molecules (cAMP, cGMP), enzyme cofactor components (NAD⁺, FAD, coenzyme A), and activated biosynthetic intermediates (UDP-glucose, S-adenosylmethionine).

A nucleotide has three components:

1. A **nitrogenous base** (a purine or a pyrimidine).
2. A **pentose sugar** (ribose in RNA, 2'-deoxyribose in DNA).
3. One to three **phosphate groups**, esterified to the sugar.

- **Nucleobase**: the nitrogen-containing heterocycle alone.
- **Nucleoside**: base + sugar, with no phosphate.
- **Nucleotide**: nucleoside + one or more phosphate groups (a phosphate ester of a nucleoside).
- **Polynucleotide (nucleic acid)**: nucleotides linked by phosphodiester bonds.

**Key Points**

- The base is attached to the sugar at C1' by an **N-glycosidic bond**: to N1 of pyrimidines and to N9 of purines.
- Phosphate is usually esterified at the **5'-hydroxyl** of the sugar. Primed numbers (1'–5') identify sugar atoms, and unprimed numbers identify base atoms.
- The only constitutional difference between ribose and deoxyribose is the **2'-hydroxyl group**, yet it has large consequences for chemical stability, helix geometry, and biological function.
- Base identity, tautomeric form, and hydrogen-bonding pattern underlie specific base pairing and the storage of genetic information.
- Nucleotide chemistry (pKa values, charge, resonance, ring pucker, and glycosidic torsion) determines the structure and function of nucleic acids.

### Hierarchy of Nucleotide Components

```mermaid
flowchart TD
    A["Nucleobase: purine or pyrimidine"] -->|"N-glycosidic bond at C1'"| B["Nucleoside"]
    C["Pentose sugar: ribose or 2'-deoxyribose"] --> B
    B -->|"Phosphate ester, usually at 5'-OH"| D["Nucleotide: 5'-monophosphate"]
    E["Phosphate group(s)"] --> D
    D -->|"Additional phosphoanhydride bonds"| F["Nucleoside di- and triphosphates"]
    D -->|"3'-5' phosphodiester bonds"| G["Polynucleotide chain: DNA or RNA"]
```

### Nitrogenous Bases

Bases are planar, aromatic, heterocyclic compounds. Their aromaticity gives them strong UV absorbance near 260 nm, relatively hydrophobic faces that stack, and edges that form hydrogen bonds.

#### Parent Ring Systems

| Class | Parent ring | Structure | Bases |
| --- | --- | --- | --- |
| Pyrimidine | Pyrimidine | Single six-membered ring with N at positions 1 and 3 | Cytosine (C), Thymine (T), Uracil (U) |
| Purine | Purine | Fused six-membered and five-membered rings (imidazole fused to pyrimidine), with N at positions 1, 3, 7, 9 | Adenine (A), Guanine (G) |

#### Major Bases

| Base | Class | Ring substituents | Found in | Nucleoside | Nucleotide (monophosphate) |
| --- | --- | --- | --- | --- | --- |
| Adenine | Purine | 6-amino | DNA and RNA | Adenosine / deoxyadenosine | AMP / dAMP |
| Guanine | Purine | 6-oxo, 2-amino | DNA and RNA | Guanosine / deoxyguanosine | GMP / dGMP |
| Cytosine | Pyrimidine | 4-amino, 2-oxo | DNA and RNA | Cytidine / deoxycytidine | CMP / dCMP |
| Thymine | Pyrimidine | 2,4-dioxo, 5-methyl | DNA (mostly) | Thymidine (deoxythymidine) | dTMP (TMP) |
| Uracil | Pyrimidine | 2,4-dioxo | RNA (mostly) | Uridine | UMP |

Thymine is 5-methyluracil. In DNA, uracil is rare because cytosine deamination generates uracil, and thymine allows repair systems to identify and excise such deaminated cytosines (uracil-DNA glycosylase). This is a widely accepted rationale for the use of thymine in DNA [Inference: this is an explanatory hypothesis supported by repair biochemistry rather than directly observed evolutionary history].

#### Numbering Conventions

- **Purines**: atoms are numbered N1, C2, N3, C4, C5, C6, N7, C8, N9. N9 forms the glycosidic bond.
- **Pyrimidines**: atoms are numbered N1, C2, N3, C4, C5, C6. N1 forms the glycosidic bond.
- Sugar atoms carry a prime (C1', C2', C3', C4', C5', O4') to distinguish them from base atoms.

#### Hydrogen-Bonding Edges

Each base has three edges used in interactions:

| Edge | Description |
| --- | --- |
| Watson-Crick edge | Used in canonical base pairing (A:T/U and G:C) |
| Hoogsteen edge | Faces the major groove; used in Hoogsteen pairs, triplexes, and quadruplexes (for purines, involving N7) |
| Sugar edge | Faces the minor groove; involves the 2'-OH in RNA and N3 of purines |

Hydrogen bonding in canonical pairs:

| Pair | Hydrogen bonds | Donor/acceptor pattern |
| --- | --- | --- |
| A:T (or A:U) | 2 | N6-H···O4 and N1···H-N3 |
| G:C | 3 | O6···H-N4, N1-H···N3, N2-H···O2 |

#### Tautomers and Ionization

- Bases exist predominantly as the **amino** and **lactam (keto)** tautomers at neutral pH. Rare **imino** and **lactim (enol)** tautomers have different hydrogen-bonding patterns and can cause mispairing, a proposed contribution to spontaneous point mutations (the Watson-Crick tautomer hypothesis) [Inference: the extent to which rare tautomers cause replication errors is debated, and wobble and ionized base pairs are also implicated].
- Approximate pKa values of the base ring groups in nucleosides (values vary with context):

| Base | Ionizing group | Approximate pKa |
| --- | --- | --- |
| Adenine | N1 (protonation) | About 3.5–4.2 |
| Cytosine | N3 (protonation) | About 4.2–4.5 |
| Guanine | N7 (protonation) | About 2.2–3.3 |
| Guanine | N1-H (deprotonation) | About 9.2–9.6 |
| Thymine or uracil | N3-H (deprotonation) | About 9.5–9.9 |

Under physiological conditions (pH about 7), the bases are essentially neutral. Their ionization state affects base pairing only at extreme pH, which is why alkaline or acidic conditions can denature DNA (disrupting base-pair hydrogen bonds). Protonation of cytosine (C⁺) at slightly acidic pH enables C⁺·G·C triplexes and i-motifs.

#### Aromaticity, Planarity, and UV Absorption

The π-electron system of the bases gives strong absorption around 260 nm, which is the basis for quantification of nucleic acids by UV spectrophotometry. Representative values (pH 7, approximate):

| Nucleotide | $\lambda_{max}$ (nm) | $\varepsilon_{max}$ ($\text{M}^{-1}\text{cm}^{-1}$) |
| --- | --- | --- |
| AMP | About 259 | About 15,400 |
| GMP | About 253 | About 13,700 |
| CMP | About 271 | About 9,100 |
| UMP | About 262 | About 10,000 |
| dTMP | About 267 | About 9,600 |

Using the Beer-Lambert law:

$$A = \varepsilon\, c\, l$$

A rule of thumb for solutions measured at 260 nm in a 1 cm cell is that A₂₆₀ = 1.0 corresponds to about 50 μg/mL of double-stranded DNA, about 40 μg/mL of RNA, and about 33 μg/mL of single-stranded DNA or oligonucleotides (approximate).

When a DNA duplex denatures, absorbance at 260 nm rises, a phenomenon called the **hyperchromic effect**, because stacked bases in the helix partly quench each other's absorption.

### The Pentose Sugar

#### Ribose and 2'-Deoxyribose

| Feature | Ribose (RNA) | 2'-Deoxyribose (DNA) |
| --- | --- | --- |
| Formula of free sugar | $\text{C}_5\text{H}_{10}\text{O}_5$ | $\text{C}_5\text{H}_{10}\text{O}_4$ |
| 2' substituent | OH | H |
| Ring form in nucleotides | β-D-ribofuranose | β-D-2'-deoxyribofuranose |
| Chemical stability of the backbone | Susceptible to alkaline hydrolysis and internal attack | Much more stable |
| Preferred sugar pucker | Mostly C3'-endo | Mostly C2'-endo (B-form) |
| Helical forms favored | A-form | B-form (with other forms possible) |

In nucleotides the sugar occurs as a five-membered **furanose** ring closed through O4'. The sugar is in the **D** configuration, and the glycosidic bond is in the **β** configuration (base above the plane of the ring, on the same face as C5').

#### Stability: The Role of the 2'-OH

In RNA, the 2'-hydroxyl can act as an internal nucleophile and attack the adjacent phosphorus atom, forming a 2',3'-cyclic phosphate intermediate and cleaving the strand. This **intramolecular transesterification** is accelerated in alkali and is why RNA is much less stable than DNA under basic conditions. It also underlies the catalytic mechanism of several ribozymes and RNases.

```mermaid
flowchart LR
    A["RNA phosphodiester linkage"] --> B["2'-OH deprotonation or activation"]
    B --> C["Nucleophilic attack on adjacent phosphorus"]
    C --> D["Pentacoordinate transition state"]
    D --> E["2',3'-cyclic phosphate + 5'-OH on leaving strand"]
    E --> F["Hydrolysis to 2'- or 3'-phosphate"]
```

DNA lacks the 2'-OH and therefore resists this route, which is a chemical reason why DNA serves as the more stable repository of genetic information [Inference: this explanation is widely accepted but is one of several proposed rationales for DNA and RNA division of labor].

#### Sugar Pucker (Ring Conformation)

The furanose ring is not planar. It adopts puckered conformations that reduce steric strain, described by the displacement of C2' and C3' relative to the plane formed by C1', O4', and C4'.

| Pucker | Description | Typical context |
| --- | --- | --- |
| C3'-endo (North) | C3' displaced toward the same side as C5' | A-form RNA and A-DNA |
| C2'-endo (South) | C2' displaced toward the same side as C5' | B-form DNA |
| C2'-exo, C3'-exo, O4'-endo, and others | Intermediate conformations | Transitions and dynamics |

The pucker is quantified by the **pseudorotation phase angle** $P$:

$$\tan P = \frac{(\nu_4 + \nu_1) - (\nu_3 + \nu_0)}{2\nu_2(\sin 36^\circ + \sin 72^\circ)}$$

where $\nu_0$ through $\nu_4$ are the endocyclic torsion angles of the ring. North conformers have $P$ roughly in the range 0°–36° (C3'-endo is near 18°), and South conformers have $P$ roughly 144°–190° (C2'-endo is near 162°).

Pucker is coupled to the glycosidic torsion and to the position of the phosphate groups. In A-form helices, the distance between adjacent phosphorus atoms is shorter (about 5.9 Å) than in B-form helices (about 7.0 Å), a consequence of the different puckers (approximate).

The ribose 2'-OH favors the North (C3'-endo) pucker through stereoelectronic effects and steric interactions with the 3'-oxygen and base, so RNA duplexes adopt A-form geometry [Inference: the relative contribution of each effect is debated, but the preference for C3'-endo in ribonucleotides is well established].

### The N-Glycosidic Bond

The **N-glycosidic (β-N-glycosidic) bond** joins C1' of the sugar to N9 of purines or N1 of pyrimidines. Its rotation is described by the torsion angle $\chi$:

| Base type | Definition of $\chi$ |
| --- | --- |
| Purines | O4'–C1'–N9–C4 |
| Pyrimidines | O4'–C1'–N1–C2 |

| Conformation | $\chi$ range (approximate) | Description | Typical context |
| --- | --- | --- | --- |
| **anti** | About −180° to −90° (roughly −160° to −100° commonly observed) | Bulk of the base points away from the sugar | Standard in A- and B-form helices |
| **syn** | About 0° to 90° (roughly 45°–90° commonly) | Bulk of the base lies over the sugar ring | Z-DNA guanosines, some quadruplex positions, certain loops |

Pyrimidines strongly prefer anti due to steric clash of the C2 carbonyl with the sugar in syn. Purines can adopt syn more easily. In left-handed **Z-DNA**, alternating purine-pyrimidine sequences (such as d(CG)ₙ) have guanosines in syn with C3'-endo pucker and cytidines in anti with C2'-endo pucker.

The glycosidic bond is chemically stable at neutral pH but can be cleaved by acid, particularly in purine nucleosides, leading to **depurination** (loss of A or G, creating an apurinic or abasic site). Depurination happens spontaneously at a measurable rate in cells and is repaired by base excision repair; a commonly cited estimate is on the order of thousands of purine losses per human cell per day, though the number varies by source and conditions [Inference: reported figures differ and depend on temperature and measurement method].

### The Phosphate Group

#### Esterification and Nomenclature

| Compound | Phosphate groups | Example abbreviations |
| --- | --- | --- |
| Nucleoside 5'-monophosphate | One (α) | AMP, dGMP |
| Nucleoside 5'-diphosphate | Two (α, β) | ADP, UDP |
| Nucleoside 5'-triphosphate | Three (α, β, γ) | ATP, dCTP |

The phosphates are labelled **α** (attached to the 5'-oxygen), **β**, and **γ** from the sugar outward. The linkage between the sugar and the α-phosphate is a **phosphoester** bond. The links between phosphates are **phosphoanhydride** bonds.

Nucleotides are named by the number of phosphates and the position of esterification: for example, adenosine 5'-monophosphate (5'-AMP), adenosine 3'-monophosphate (3'-AMP), and adenosine 3',5'-cyclic monophosphate (cAMP).

#### Charge and Acid-Base Properties

Phosphate groups carry negative charges at physiological pH:

- The first ionization of a phosphate monoester has a pKa of about 1, so it is fully deprotonated at pH 7.
- The second ionization has a pKa of about 6.0–6.5 for nucleoside monophosphates, so the monoester carries a net charge near −2 at pH 7.4 (partly −1 and mostly −2).
- Nucleoside triphosphates carry an overall charge close to −4 at neutral pH, so ATP is mostly present as a complex with divalent cations (usually Mg²⁺), written MgATP²⁻.

The negative charge of the phosphate backbone gives nucleic acids their polyanionic character. This makes them water-soluble, repels nucleases and other anions, enables binding of cations (Mg²⁺, Na⁺, polyamines), and requires charge neutralization for folding and packaging (histones in chromatin, protamines, polyamines).

#### Phosphoanhydride Bond Energetics

Phosphoanhydride bonds in nucleoside di- and triphosphates are "high-energy" in the sense that their hydrolysis is strongly exergonic:

$$\text{ATP} + \text{H}_2\text{O} \rightarrow \text{ADP} + \text{P}_i$$

The standard free energy change at pH 7 is about −30.5 kJ/mol (about −7.3 kcal/mol), and cellular conditions (concentrations, Mg²⁺, pH) give an effective free energy change in the range of about −50 to −65 kJ/mol (approximate). The actual value is

$$\Delta G = \Delta G^{\circ\prime} + RT \ln\frac{[\text{ADP}][\text{P}_i]}{[\text{ATP}]}$$

Factors contributing to the large negative $\Delta G$ include relief of electrostatic repulsion between adjacent negative charges, resonance stabilization of the released inorganic phosphate, increased solvation of the products, and entropy gain. Hydrolysis of ATP to AMP and pyrophosphate (PPᵢ), followed by rapid hydrolysis of PPᵢ by pyrophosphatase, releases a larger overall amount of free energy and is used to drive otherwise unfavorable biosynthetic reactions such as nucleic acid polymerization.

| Reaction | Approximate $\Delta G^{\circ\prime}$ |
| --- | --- |
| ATP → ADP + Pᵢ | −30.5 kJ/mol |
| ATP → AMP + PPᵢ | About −45.6 kJ/mol |
| PPᵢ → 2 Pᵢ | About −19 to −33 kJ/mol |
| AMP → adenosine + Pᵢ | About −14 kJ/mol (phosphate monoester) |

#### Phosphodiester Linkages in Polynucleotides

Within a nucleic acid strand, nucleotides are joined by **3'→5' phosphodiester bonds**, in which a phosphate bridges the 3'-oxygen of one sugar and the 5'-oxygen of the next. Formation of the bond during enzymatic polymerization uses a nucleoside 5'-triphosphate (NTP or dNTP) as the substrate, releases PPᵢ, and requires a free 3'-OH on the growing chain:

$$(\text{NMP})_n + \text{NTP} \rightarrow (\text{NMP})_{n+1} + \text{PP}_i$$

The strand therefore has directionality: a **5' end** (a terminal 5'-phosphate, or triphosphate in newly initiated RNA) and a **3' end** (a free 3'-OH). By convention, sequences are written 5' → 3'.

The backbone repeat unit has six torsion angles: $\alpha$ (O3'–P–O5'–C5'), $\beta$, $\gamma$, $\delta$, $\varepsilon$, and $\zeta$, plus the glycosidic torsion $\chi$. The sugar pucker is tied to $\delta$.

### Naming Conventions

| Base | Ribonucleoside | Ribonucleotide (5'-monophosphate) | Deoxyribonucleoside | Deoxyribonucleotide |
| --- | --- | --- | --- | --- |
| Adenine (A) | Adenosine | Adenylate (AMP) | Deoxyadenosine | Deoxyadenylate (dAMP) |
| Guanine (G) | Guanosine | Guanylate (GMP) | Deoxyguanosine | Deoxyguanylate (dGMP) |
| Cytosine (C) | Cytidine | Cytidylate (CMP) | Deoxycytidine | Deoxycytidylate (dCMP) |
| Uracil (U) | Uridine | Uridylate (UMP) | (rare) | (rare, dUMP is a biosynthetic intermediate) |
| Thymine (T) | 5-Methyluridine (ribothymidine) | Ribothymidylate | Thymidine | Thymidylate (dTMP) |

Other naming points:

- The "-ine" suffix denotes the free base (adenine), the "-osine" or "-idine" suffix denotes a nucleoside, and "-ylate" or "monophosphate" denotes a nucleotide.
- A prefix "d" indicates deoxy (dATP). A prefix "dd" indicates dideoxy (ddNTP, lacking both 2'- and 3'-OH), used in Sanger sequencing as chain terminators.
- Primes (') distinguish sugar atoms from base atoms.
- Sequence shorthand: single letters (A, C, G, T, U) with optional "p" for phosphate, as in pApCpG (5'-phosphate at the left end) or ACG (phosphates omitted).

### Modified and Noncanonical Nucleotides

#### Naturally Occurring Base Modifications

| Modification | Structure change | Location and role |
| --- | --- | --- |
| 5-Methylcytosine (5mC) | Methyl at C5 of cytosine | DNA methylation at CpG sites; epigenetic gene regulation |
| 5-Hydroxymethylcytosine (5hmC) | Hydroxymethyl at C5 | Intermediate in active DNA demethylation; enriched in neurons |
| 5-Formylcytosine (5fC), 5-carboxylcytosine (5caC) | Oxidized forms of 5mC | TET-mediated demethylation intermediates |
| N⁶-Methyladenine (6mA) | Methyl at N6 of adenine | Bacterial restriction-modification and mismatch repair; present in some eukaryotes at low levels [Inference: functional significance in mammals is debated] |
| N⁶-Methyladenosine (m⁶A) | Methyl at N6 in RNA | Most abundant internal mRNA modification in eukaryotes; affects splicing, stability, translation |
| 7-Methylguanosine (m⁷G) | Methyl at N7 of guanine | mRNA 5' cap (inverted 5'-5' triphosphate linkage) |
| Pseudouridine (Ψ) | C-glycosidic bond (C5 of uracil attached to C1') rather than N-glycosidic | Abundant in tRNA, rRNA, snRNA; additional hydrogen bond donor (N1-H) |
| Inosine (I) | Hypoxanthine base (deaminated adenine) | Wobble position of tRNA anticodons; A-to-I RNA editing |
| Dihydrouridine (D) | Saturated C5-C6 bond | D-loop of tRNA; increases flexibility |
| 5-Bromouracil | Br replaces CH₃ of thymine | Mutagenic base analog |
| 8-Oxoguanine (8-oxoG) | Oxidized guanine | Oxidative DNA damage; can pair with adenine and cause G→T transversions |

#### Structural Distinction of Pseudouridine

In pseudouridine, uracil is attached to the sugar through **C5** rather than N1, forming a **C-glycosidic** bond. This frees N1 to carry a hydrogen, which can donate an extra hydrogen bond (often through a bridging water molecule) and improves base stacking and local backbone rigidity. Ψ is the most abundant modified nucleotide in RNA. Synthetic N1-methylpseudouridine substitutes for uridine in some therapeutic mRNAs to reduce innate immune activation and improve translation.

#### Rare Bases and Base Analogs

- **Inosine** (hypoxanthine) pairs with A, C, and U, and the resulting wobble capability is used in tRNA anticodons.
- **Xanthine**, **hypoxanthine**, and **uric acid** are purine catabolites.
- Therapeutic base analogs (for example 5-fluorouracil, 6-mercaptopurine, azathioprine, and acyclovir) interfere with nucleotide metabolism or polymerases. Nucleoside analog reverse transcriptase inhibitors such as zidovudine (AZT, lacking a 3'-OH replaced by azide) terminate chain elongation.

#### Cap and Terminal Structures

| Structure | Description |
| --- | --- |
| 5' cap (eukaryotic mRNA) | 7-Methylguanosine linked by a 5'-5' triphosphate bridge to the first transcribed nucleotide; the cap is attached to the 5' end of the RNA |
| 5' triphosphate (primary transcripts, prokaryotic RNA) | Untreated initiating nucleotide retains the triphosphate |
| 3' poly(A) tail | Template-independent addition of adenylate residues in eukaryotic mRNA |
| 3'-OH | Free hydroxyl at the 3' terminus, which is the site of chain extension |
| 2',3'-cyclic phosphate | Product of RNase A-type cleavage and some ribozymes |

### Nucleotides Beyond the Genetic Role

| Nucleotide | Function | Key structural feature |
| --- | --- | --- |
| ATP | Principal cellular energy currency; substrate for kinases; RNA monomer | Three phosphates with two phosphoanhydride bonds |
| GTP | Signal transduction (G proteins), protein synthesis, microtubule assembly | Guanine base with three phosphates |
| cAMP | Second messenger | Cyclic 3',5'-phosphodiester (intramolecular ring) |
| cGMP | Second messenger (nitric oxide, vision) | Cyclic 3',5'-guanosine monophosphate |
| c-di-GMP, cGAMP | Bacterial and innate immunity second messengers | Cyclic dinucleotides |
| NAD⁺, NADP⁺ | Redox cofactors | Adenosine and nicotinamide mononucleotide joined by a pyrophosphate bridge |
| FAD | Redox cofactor | Adenosine linked to flavin mononucleotide |
| Coenzyme A | Acyl group carrier | Adenosine 3',5'-bisphosphate unit linked to pantetheine |
| UDP-glucose and other sugar nucleotides | Activated sugar donors for glycosylation | Nucleoside diphosphate bonded to a sugar |
| S-Adenosylmethionine (SAM) | Methyl donor | Adenosine bonded to methionine (sulfonium center) |
| ppGpp | Bacterial stringent response alarmone | Guanosine with 5' and 3' pyrophosphates |
| Deoxyribonucleoside triphosphates (dNTPs) | DNA synthesis substrates | 2'-Deoxyribose with 5'-triphosphate |

### Chemical Reactivity and Stability

| Reaction | Description | Consequence |
| --- | --- | --- |
| Depurination | Acid-catalyzed cleavage of the glycosidic bond of purine nucleotides | Apurinic sites; mutagenic if unrepaired |
| Hydrolytic deamination of cytosine | C → U (conversion of the 4-amino group to carbonyl) | U:G mismatch; C→T mutation if unrepaired |
| Deamination of 5-methylcytosine | 5mC → T | T:G mismatch; hotspots for C→T mutations at CpG sites |
| Deamination of adenine | A → hypoxanthine (inosine) | I pairs with C; A→G transition |
| Deamination of guanine | G → xanthine | Xanthine pairs with C (less mutagenic) |
| Oxidation (reactive oxygen species) | Guanine → 8-oxoguanine, thymine glycol, others | Mutations; repaired by base excision |
| UV photodimerization | Adjacent pyrimidines form cyclobutane pyrimidine dimers or (6-4) photoproducts | Replication and transcription blocks; repaired by nucleotide excision repair or photolyase |
| Alkylation | Methylation at O6 of guanine, N7 of guanine, N3 of adenine | Mispairing or strand breakage; repaired by methyltransferases or glycosylases |
| Phosphodiester hydrolysis | Alkaline and enzymatic cleavage | Rapid for RNA via 2'-OH; slow for DNA |
| Metal ion binding | Mg²⁺ and other cations bind phosphate and N7 of purines | Stabilizes folded structures and catalytic sites |

### Nucleotide Conformation Summary

| Structural parameter | Description | Typical values or states |
| --- | --- | --- |
| Glycosidic torsion $\chi$ | Base orientation | anti (A and B helices), syn (Z-DNA G, some loops) |
| Sugar pucker | Ring conformation | C3'-endo (A-form, RNA), C2'-endo (B-form, DNA) |
| Backbone torsions $\alpha$–$\zeta$ | Backbone path | Varies by helix type |
| Exocyclic C4'–C5' torsion $\gamma$ | Orientation of the 5'-oxygen | Mostly gauche⁺ (+sc) in helices |
| Base planarity and propeller twist | Out-of-plane deviations in base pairs | Propeller twist of several degrees up to about 20° in duplexes (approximate) |

Typical dimensions of the canonical bases and sugar-phosphate backbone in a B-DNA duplex, for orientation:

| Parameter | Approximate value |
| --- | --- |
| Rise per base pair | 3.4 Å |
| Base pairs per helical turn | About 10.5 |
| Helix diameter | About 20 Å |
| Glycosidic bond length (C1'–N) | About 1.47 Å |
| P–O bond (phosphodiester) | About 1.6 Å |
| Phosphorus-to-phosphorus distance along a strand | About 7.0 Å (B-form) or about 5.9 Å (A-form) |

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="nuc-title">
<title id="nuc-title">General Nucleotide Structure (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">General Nucleotide Structure (svg_diagram)</text>
<rect x="40" y="110" width="150" height="90" rx="10" fill="#fde68a" stroke="#92400e" stroke-width="2" />
<text x="115" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Phosphate</text>
<text x="115" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1 to 3 groups</text>
<text x="115" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">charge about -2 (mono)</text>
<line x1="190" y1="155" x2="255" y2="155" stroke="#374151" stroke-width="3" />
<text x="222" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">5' ester</text>
<polygon points="320,105 385,125 365,185 275,185 255,125" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<text x="320" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Pentose</text>
<text x="320" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">ribose or</text>
<text x="320" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">2'-deoxyribose</text>
<text x="320" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">C4' bears C5'-CH2-O-P</text>
<line x1="385" y1="150" x2="465" y2="150" stroke="#374151" stroke-width="3" />
<text x="425" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">N-glycosidic</text>
<text x="425" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">bond at C1'</text>
<rect x="465" y="95" width="160" height="110" rx="10" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="2" />
<text x="545" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Nitrogenous base</text>
<text x="545" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Purine: A, G (via N9)</text>
<text x="545" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pyrimidine: C, T, U (via N1)</text>
<line x1="320" y1="185" x2="320" y2="235" stroke="#374151" stroke-width="2" stroke-dasharray="5 4" />
<text x="320" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3'-OH: site of chain extension</text>
<text x="320" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2' position: OH (RNA) or H (DNA)</text>

<text x="115" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Nucleoside = sugar + base</text>

<line x1="255" y1="82" x2="625" y2="82" stroke="`#6b7280`" stroke-width="1.5" />

<text x="440" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Nucleoside (sugar + base)</text>

<line x1="40" y1="300" x2="625" y2="300" stroke="`#6b7280`" stroke-width="1.5" />

<text x="332" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Nucleotide (nucleoside + phosphate); schematic only, not to scale</text>

</svg>

```mermaid
flowchart LR
    subgraph Purines
        A["Adenine (A)"]
        G["Guanine (G)"]
    end
    subgraph Pyrimidines
        C["Cytosine (C)"]
        T["Thymine (T): DNA"]
        U["Uracil (U): RNA"]
    end
    A ---|"2 H-bonds"| T
    A ---|"2 H-bonds"| U
    G ---|"3 H-bonds"| C
```

### Practical Examples

#### Example: Computing Molecular Formula and Mass of Nucleotides

The script below uses elemental formulas of free nucleoside monophosphates (neutral, protonated acid forms) to compute monoisotopic and average masses.

```python
# Elemental compositions of neutral nucleoside 5'-monophosphates (free acid)
NMPS = {
    "AMP":  {"C": 10, "H": 14, "N": 5, "O": 7, "P": 1},
    "GMP":  {"C": 10, "H": 14, "N": 5, "O": 8, "P": 1},
    "CMP":  {"C": 9,  "H": 14, "N": 3, "O": 8, "P": 1},
    "UMP":  {"C": 9,  "H": 13, "N": 2, "O": 9, "P": 1},
    "dAMP": {"C": 10, "H": 14, "N": 5, "O": 6, "P": 1},
    "dTMP": {"C": 10, "H": 15, "N": 2, "O": 8, "P": 1},
}

MONO = {"C": 12.000000, "H": 1.00782503, "N": 14.0030740, "O": 15.9949146, "P": 30.9737620}
AVG  = {"C": 12.0107,  "H": 1.00794,    "N": 14.0067,    "O": 15.9994,    "P": 30.973762}

def mass(formula, table):
    return sum(table[el] * n for el, n in formula.items())

for name, f in NMPS.items():
    print(f"{name:5s} mono={mass(f, MONO):9.4f} Da   avg={mass(f, AVG):8.3f} g/mol")
```

**Output** (approximate; computed from the tables above)



```
AMP   mono= 347.0631 Da   avg= 347.221 g/mol
GMP   mono= 363.0580 Da   avg= 363.221 g/mol
CMP   mono= 323.0519 Da   avg= 323.197 g/mol
UMP   mono= 324.0359 Da   avg= 324.181 g/mol
dAMP  mono= 331.0682 Da   avg= 331.222 g/mol
dTMP  mono= 322.0566 Da   avg= 322.211 g/mol
```

Each internal nucleotide in a polynucleotide has a mass reduced by one water (loss of H₂O per phosphodiester bond formed), so mass values for chain residues differ from those of free monophosphates. Average masses of ionized salts differ from these free-acid values.

#### Example: Concentration from UV Absorbance

```python
# Approximate nucleic acid concentration from A260 (1 cm path length)
FACTORS_UG_PER_ML = {
    "dsDNA": 50.0,
    "ssDNA": 33.0,
    "RNA":   40.0,
}

def concentration(a260, kind, dilution=1.0):
    return a260 * FACTORS_UG_PER_ML[kind] * dilution

def purity_ratio(a260, a280):
    return a260 / a280

print("dsDNA:", concentration(0.45, "dsDNA", dilution=10), "ug/mL")
print("A260/A280 =", round(purity_ratio(0.45, 0.24), 2))
# Typical: about 1.8 for pure DNA, about 2.0 for pure RNA
```

The conversion factors are approximate, and the A260/A280 ratio is sensitive to pH and to protein or phenol contamination. For short oligonucleotides, a sequence-specific extinction coefficient (nearest-neighbor method) is more accurate.

#### Example: Nearest-Neighbor Extinction Coefficient (Concept)

The molar extinction coefficient of a single-stranded oligonucleotide at 260 nm can be estimated by

$$\varepsilon_{260} = 2\sum_{i=1}^{N-1}\varepsilon_{NN}(i,i+1) - \sum_{i=2}^{N-1}\varepsilon_{mono}(i)$$

where $\varepsilon_{NN}$ is the tabulated extinction coefficient of each dinucleotide step, $\varepsilon_{mono}$ is the value for each internal mononucleotide, and $N$ is the oligonucleotide length. Hypochromicity in duplexes means that the measured absorbance of the duplex is lower than the sum of its single strands.

### Experimental Characterization of Nucleotides

| Method | Information |
| --- | --- |
| UV-vis spectroscopy | Concentration, purity, melting (hyperchromicity) |
| Ion-exchange or reversed-phase HPLC | Separation and quantification of nucleotides (for example, ATP, ADP, AMP), often with ion-pairing agents |
| Thin-layer chromatography (TLC) on PEI-cellulose | Separation of nucleotides by charge, used with radiolabeled compounds |
| Mass spectrometry (ESI-MS, MALDI-TOF, LC-MS/MS) | Exact mass, modifications, nucleoside composition after enzymatic digestion |
| ³¹P NMR spectroscopy | Phosphate environment; distinguishes α, β, γ phosphates of NTPs; monitors ATP hydrolysis in vivo (for example, muscle) |
| ¹H and ¹³C NMR | Sugar pucker (from J-coupling constants), glycosidic conformation (from NOE), base tautomers |
| X-ray crystallography | Atomic coordinates, bond lengths, hydrogen bonding |
| Circular dichroism | Helix type and glycosidic conformations in oligonucleotides |
| Capillary electrophoresis | Charge-to-mass based separation of nucleotides and oligonucleotides |
| Enzymatic assays (luciferase for ATP, coupled assays) | Concentration and turnover of specific nucleotides |
| Raman and IR spectroscopy | Vibrational markers for sugar pucker and base interactions |

Sugar pucker can be inferred from NMR scalar couplings. The fraction of the South conformer is often estimated from the sum $J_{1'2'} + J_{3'4'}$ or from the ratio of the vicinal coupling $J_{1'2'}/(J_{1'2'} + J_{3'4'})$, since $J_{1'2'}$ is large (about 8–10 Hz) in C2'-endo and small (about 0–3 Hz) in C3'-endo (approximate, with dynamic averaging in solution).

### Biological Synthesis and Degradation (Structural Perspective)

- **De novo purine synthesis** builds the purine ring directly on a ribose 5-phosphate scaffold (PRPP), producing inosine monophosphate (IMP) first, which is then converted to AMP or GMP.
- **De novo pyrimidine synthesis** assembles the ring (orotate) first and then attaches it to PRPP to form orotidine monophosphate (OMP), which is decarboxylated to UMP.
- **Deoxyribonucleotides** are produced from ribonucleotide diphosphates (or triphosphates in some organisms) by **ribonucleotide reductase**, which replaces the 2'-OH with H through a radical mechanism.
- **Thymidylate (dTMP)** is formed by methylation of dUMP by thymidylate synthase using N⁵,N¹⁰-methylenetetrahydrofolate.
- **Salvage pathways** reuse free bases and nucleosides (for example, hypoxanthine-guanine phosphoribosyltransferase, HGPRT).
- **Catabolism** converts purines to uric acid (in humans) and pyrimidines to β-alanine or β-aminoisobutyrate, followed by further degradation.

These pathways are included here to show how structural features, such as the PRPP-derived N-glycosidic bond and the removal of the 2'-OH, are installed biochemically. Their full regulation is beyond the scope of this structural overview.

### Clinical and Biotechnological Relevance

| Area | Role of nucleotide structure |
| --- | --- |
| Antiviral drugs | Acyclovir (acyclic guanosine analog lacking a 3'-OH equivalent), zidovudine (3'-azido), tenofovir, and remdesivir act as chain terminators or inhibitors after intracellular phosphorylation |
| Anticancer drugs | 5-Fluorouracil inhibits thymidylate synthase; gemcitabine and cytarabine are deoxycytidine analogs that disrupt DNA synthesis; 6-mercaptopurine and 6-thioguanine are purine analogs |
| Immunosuppressants | Mycophenolic acid inhibits IMP dehydrogenase; azathioprine is a prodrug of 6-mercaptopurine |
| Gout | Uric acid, the end product of human purine degradation, crystallizes in joints at high concentration; allopurinol inhibits xanthine oxidase |
| Inherited metabolic disorders | Lesch-Nyhan syndrome (HGPRT deficiency); severe combined immunodeficiency from adenosine deaminase deficiency |
| DNA sequencing | Sanger sequencing uses 2',3'-dideoxynucleotides as terminators; next-generation methods use reversible terminators or modified nucleotides |
| mRNA therapeutics | Modified nucleosides (for example, N1-methylpseudouridine) and cap analogs improve translation and reduce immune detection |
| Synthetic biology | Unnatural base pairs and xeno nucleic acids (XNAs) such as PNA, LNA, TNA, and morpholinos use altered backbones or bases |
| PCR and labeling | dNTPs with fluorescent, biotin, or digoxigenin modifications; aminoallyl-dUTP for labeling |
| Epigenetics | Detection of 5mC and 5hmC through bisulfite and oxidative bisulfite sequencing or enzymatic methods |

### Common Pitfalls and Misconceptions

- **Nucleoside versus nucleotide**: a nucleoside lacks phosphate. A nucleotide has at least one phosphate group.
- **Numbering confusion**: primed numbers refer to the sugar, unprimed to the base. The glycosidic bond uses N9 for purines and N1 for pyrimidines.
- **"The high-energy bond"**: the energy of ATP hydrolysis is not stored in the bond itself. It results from the difference in stabilization between reactants and products under cellular conditions.
- **DNA never contains uracil**: uracil occurs transiently in DNA through dUTP incorporation or cytosine deamination, and is removed by repair enzymes.
- **RNA never contains thymine**: tRNA contains ribothymidine (m⁵U) at a conserved position (position 54, the T loop).
- **Deoxy means "without oxygen at C2'"**: the sugar retains oxygen at C3', C5', and in the ring (O4').
- **Equating all purines and pyrimidines by size**: purines (two rings) are larger than pyrimidines (one ring), and canonical base pairs always join one purine and one pyrimidine, giving uniform helix width.
- **Pucker and conformation are static**: sugar pucker and glycosidic torsion fluctuate dynamically, and crystal structures show averaged or constrained states.
- **Ignoring Mg²⁺**: ATP and other nucleotides function as Mg²⁺ complexes in cells, and free versus bound nucleotide concentrations differ significantly.
- **Tautomer simplification**: dominant tautomers explain canonical pairing, but rare tautomers, protonation, and wobble pairs contribute to mispairing and to RNA structural diversity.

### Review Questions

1. Distinguish a nucleobase, a nucleoside, and a nucleotide, and give the names for the adenine-containing member of each class in RNA.
2. At which atom does the glycosidic bond form in a purine and in a pyrimidine? What type of bond is it, and how does its configuration (α or β) matter?
3. Explain why RNA is more susceptible to alkaline hydrolysis than DNA, in terms of the 2'-hydroxyl group.
4. Describe the C2'-endo and C3'-endo sugar puckers, and relate each to a helix form.
5. What is the difference between syn and anti glycosidic conformations, and in which DNA structure are syn guanosines found?
6. Why do nucleoside triphosphates serve as substrates for polymerases, and what role does pyrophosphate hydrolysis play?
7. Compare the hydrogen bonding of A:T and G:C pairs and state which edge of the base is involved in Watson-Crick pairing.
8. How does the structure of pseudouridine differ from that of uridine, and what is the functional consequence?
9. Why is a thymine base advantageous in DNA, in terms of cytosine deamination and repair?
10. Estimate the concentration of a dsDNA solution that has an A₂₆₀ of 0.35 after a 1:20 dilution (1 cm path length). What does an A260/A280 ratio of 1.5 suggest?

**Conclusion**

A nucleotide combines a planar heterocyclic base, a five-carbon furanose sugar, and one or more phosphate groups. The connectivity (a β-N-glycosidic bond at C1' and a phosphate ester at C5'), the identity of the sugar (ribose versus 2'-deoxyribose), the conformational preferences (sugar pucker and anti or syn glycosidic torsion), and the ionization and hydrogen-bonding properties of the bases and phosphates together explain how nucleic acids store information, fold into helices, and resist or undergo chemical degradation. The same building blocks serve as energy currency, signaling molecules, and cofactors, and chemical modifications expand their functional repertoire. Understanding nucleotide structure is therefore the foundation for understanding DNA and RNA structure, replication, transcription, repair, and nucleotide-based therapeutics.

**Related Topics**

- Phosphodiester bonds and polynucleotide chain polarity
- DNA double helix: A-, B-, and Z-forms
- Base pairing, stacking, and nucleic acid thermodynamics
- RNA structure, secondary and tertiary motifs, and ribozymes
- Nucleotide biosynthesis, salvage, and catabolism
- Ribonucleotide reductase and deoxyribonucleotide synthesis
- DNA damage, mutagenesis, and base excision repair
- Epigenetic and epitranscriptomic modifications (5mC, m⁶A, Ψ)
- Nucleotide analog drugs and chain-terminating inhibitors
- ATP, GTP, and cellular energetics
- Cyclic nucleotide second messengers
- Chemical synthesis of oligonucleotides and nucleic acid analogs (PNA, LNA, XNA)