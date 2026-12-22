## Isomers and Chirality


### Overview

**Isomers** are distinct compounds that share the same molecular formula but differ in how their atoms are arranged. Because biological molecules interact through precise three-dimensional shape recognition (enzyme-substrate binding, receptor-ligand binding, nucleic acid base pairing), a small change in atomic arrangement can turn a nutrient into an inert compound, a drug into a poison, or a functional protein into a non-functional one.

**Chirality** (from the Greek *cheir*, "hand") is the property of a molecule that cannot be superimposed on its mirror image, like a left and right hand. It is the central stereochemical concept in biochemistry because nearly all biological macromolecules are built from chiral monomers of a single handedness.

**Key Points**

- Isomers have identical molecular formulas but different structures or spatial arrangements, and therefore different properties.
- Structural (constitutional) isomers differ in atom connectivity; stereoisomers share connectivity but differ in three-dimensional orientation.
- A carbon bonded to four different groups is a stereocenter (chiral center); it gives two non-superimposable mirror-image forms called enantiomers.
- Enantiomers have identical physical properties in achiral environments (melting point, solubility, mass spectrum) but rotate plane-polarized light in opposite directions and behave differently in chiral environments such as enzyme active sites.
- Living systems are overwhelmingly homochiral: L-amino acids in proteins and D-sugars in carbohydrates and nucleic acids.
- Enzymes are stereospecific, so enantiomers and other stereoisomers of a molecule usually have very different biological activity.

### Historical Context

| Year | Contribution |
| --- | --- |
| 1815 | Jean-Baptiste Biot observes that some organic substances rotate plane-polarized light |
| 1848 | Louis Pasteur manually separates mirror-image crystals of sodium ammonium tartrate, demonstrating molecular-level handedness |
| 1874 | Jacobus van 't Hoff and Joseph Le Bel independently propose the tetrahedral carbon atom |
| 1891 | Emil Fischer assigns relative configurations of sugars and develops the Fischer projection |
| 1893 | Lord Kelvin coins the term "chirality" |
| 1951 | Johannes Bijvoet uses anomalous X-ray dispersion to determine absolute configuration |
| 1956 | Cahn, Ingold, and Prelog publish the sequence-rule system for R/S nomenclature |

### Classification of Isomers

```mermaid
flowchart TD
    A["Isomers: same molecular formula"] --> B["Structural isomers: different connectivity"]
    A --> C["Stereoisomers: same connectivity, different 3D arrangement"]
    B --> B1["Chain isomers"]
    B --> B2["Positional isomers"]
    B --> B3["Functional group isomers"]
    B --> B4["Tautomers"]
    C --> D["Enantiomers: non-superimposable mirror images"]
    C --> E["Diastereomers: stereoisomers that are not mirror images"]
    E --> E1["Cis-trans geometric isomers"]
    E --> E2["Epimers: differ at one stereocenter"]
    E --> E3["Anomers: differ at the anomeric carbon"]
    E --> E4["Meso compounds and their chiral partners"]
```

### Structural (Constitutional) Isomers

Structural isomers have the same molecular formula but different bonding sequences. They are genuinely different compounds with different chemical and physical properties.

#### Chain (Skeletal) Isomers

The carbon skeleton is arranged differently, for example linear versus branched.

| Compound | Formula | Structure |
| --- | --- | --- |
| Butane | $C_4H_{10}$ | $CH_3CH_2CH_2CH_3$ |
| Isobutane (2-methylpropane) | $C_4H_{10}$ | $(CH_3)_2CHCH_3$ |

Biological example: the amino acids leucine and isoleucine are both $C_6H_{13}NO_2$ but have different side-chain branching, and the cell treats them as separate building blocks with distinct tRNAs and synthetases.

#### Positional Isomers

The carbon skeleton and functional group are the same, but the group sits at a different position.

- 1-propanol versus 2-propanol ($C_3H_8O$)
- Glucose 1-phosphate versus glucose 6-phosphate (same formula, different phosphorylation site; they have different metabolic roles)
- Citrate versus isocitrate (the hydroxyl group is relocated by the enzyme aconitase)

#### Functional Group Isomers

The same atoms are assembled into different functional groups.

- Ethanol ($CH_3CH_2OH$) versus dimethyl ether ($CH_3OCH_3$), both $C_2H_6O$.
- Glucose (aldohexose) versus fructose (ketohexose), both $C_6H_{12}O_6$. Glucose carries an aldehyde at C1; fructose carries a ketone at C2.
- Glyceraldehyde 3-phosphate (aldose) versus dihydroxyacetone phosphate (ketose), interconverted by triose phosphate isomerase in glycolysis.

#### Tautomers

Tautomers are rapidly interconverting structural isomers, usually differing in the position of a proton and a double bond.

- **Keto-enol tautomerism:** Phosphoenolpyruvate is locked in its enol form by the phosphate group. After phosphate transfer, the unstable enolpyruvate tautomerizes to the far more stable ketone, pyruvate. This large free-energy change drives ATP synthesis in the final step of glycolysis.
- **Imino-amino and lactam-lactim tautomerism of nucleobases:** The canonical forms (keto/amino) dominate under physiological conditions. Rare tautomeric forms can mispair, for example enol-thymine with guanine, and have been proposed as a source of spontaneous point mutations. The Watson-Crick framework attributes some replication errors to this mechanism, although the actual frequency in cells varies by context.
- **Ring-chain tautomerism of sugars:** Glucose exists in equilibrium between its open-chain aldehyde form and cyclic hemiacetal (pyranose) forms.

### Stereoisomers

Stereoisomers have the same molecular formula **and** the same atom connectivity, but differ in the spatial orientation of atoms.

#### Geometric (Cis-Trans, E/Z) Isomers

Rotation about a double bond (or within a ring) is restricted, so substituents on the same side (cis, or Z) differ from substituents on opposite sides (trans, or E).

**Biological examples**

- **Fatty acids:** Oleic acid has a cis-9 double bond, producing a kink in the chain. It is liquid at room temperature (melting point roughly 13-16 °C). Elaidic acid, its trans isomer, is straighter and packs more tightly (melting point roughly 43-45 °C). Kinked cis chains increase membrane fluidity.
- **Retinal in vision:** In rhodopsin, 11-cis-retinal absorbs a photon and isomerizes to all-trans-retinal on a femtosecond timescale. The resulting protein conformational change initiates the phototransduction cascade. The retinoid cycle (involving the isomerase RPE65) then regenerates 11-cis-retinal.
- **Maleic versus fumaric acid:** Fumarate (trans) is a Krebs cycle intermediate produced by succinate dehydrogenase. Maleate (cis) is not a normal intermediate, and fumarase is stereospecific for the trans form.
- **Peptide bonds:** The peptide bond has partial double-bond character. Most are trans (above 99% for non-proline residues). Peptide bonds preceding proline have a much higher cis population (on the order of several percent), and peptidyl-prolyl cis-trans isomerases (such as cyclophilins and FKBPs) catalyze the interconversion.

#### Conformational Isomers (Conformers)

Conformers arise from rotation about single bonds (staggered versus eclipsed rotamers, chair versus boat cyclohexane rings). They interconvert rapidly at physiological temperature and are normally not separable as distinct compounds, but they are essential for biology: pyranose sugars prefer the chair conformation, and protein folding is largely conformational change.

#### Optical Isomers

Optical isomers are stereoisomers that arise from chirality. They fall into two groups: **enantiomers** (mirror-image pairs) and **diastereomers** (stereoisomers that are not mirror images of each other).

### Chirality

#### Definition and Symmetry

A molecule is **chiral** if it is not superimposable on its mirror image. Formally, a chiral molecule lacks any improper rotation axis ($S_n$), which includes the absence of a mirror plane and a center of inversion. A molecule that has such symmetry is **achiral**.

#### Stereocenters

The most common source of chirality in biomolecules is a **stereocenter** (asymmetric or chiral center): a tetrahedral atom bonded to four different groups.

- **Carbon** is the most common stereocenter in biology.
- **Phosphorus** can be a stereocenter, for example in phosphorothioate nucleotide analogs such as ATP$\alpha$S, which are used to probe the stereochemistry of phosphoryl transfer enzymes.
- **Sulfur** in sulfoxides is a stereocenter (for example in omeprazole).
- **Nitrogen** in simple amines is generally *not* a resolvable stereocenter because pyramidal inversion is rapid at room temperature.

#### Maximum Number of Stereoisomers

For a molecule with $n$ stereocenters, the maximum number of stereoisomers is:

$$N_{max} = 2^n$$

This maximum is reduced when internal symmetry produces meso compounds.

| Molecule | Stereocenters ($n$) | Maximum stereoisomers |
| --- | --- | --- |
| Glyceraldehyde | 1 | 2 |
| Threonine | 2 | 4 |
| Isoleucine | 2 | 4 |
| Tartaric acid | 2 | 3 (one is meso) |
| Open-chain glucose (aldohexose) | 4 | 16 |
| Cyclic glucose (pyranose) | 5 | 32 |
| Cholesterol | 8 | 256 |

#### Visualizing Enantiomers

L-Alanine and D-alanine, drawn as Fischer projections, are mirror images. In a Fischer projection, vertical bonds point away from the viewer and horizontal bonds point toward the viewer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" width="600" height="340" role="img">
<title>L- and D-Alanine Enantiomers as Fischer Projections (svg_diagram)</title>
<text x="300" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">L- and D-Alanine Enantiomers (svg_diagram)</text>
<line x1="300" y1="44" x2="300" y2="300" stroke="currentColor" stroke-width="1.5" stroke-dasharray="7,5" />
<text x="300" y="320" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">mirror plane</text>
<line x1="150" y1="100" x2="150" y2="240" stroke="currentColor" stroke-width="2.5" />
<line x1="90" y1="170" x2="210" y2="170" stroke="currentColor" stroke-width="2.5" />
<text x="150" y="90" text-anchor="middle" font-family="sans-serif" font-size="16" fill="currentColor">COOH</text>
<text x="150" y="262" text-anchor="middle" font-family="sans-serif" font-size="16" fill="currentColor">CH3</text>
<text x="80" y="176" text-anchor="end" font-family="sans-serif" font-size="16" fill="currentColor">H2N</text>
<text x="220" y="176" text-anchor="start" font-family="sans-serif" font-size="16" fill="currentColor">H</text>
<text x="150" y="288" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">L-Alanine (S)</text>
<line x1="450" y1="100" x2="450" y2="240" stroke="currentColor" stroke-width="2.5" />
<line x1="390" y1="170" x2="510" y2="170" stroke="currentColor" stroke-width="2.5" />
<text x="450" y="90" text-anchor="middle" font-family="sans-serif" font-size="16" fill="currentColor">COOH</text>
<text x="450" y="262" text-anchor="middle" font-family="sans-serif" font-size="16" fill="currentColor">CH3</text>
<text x="380" y="176" text-anchor="end" font-family="sans-serif" font-size="16" fill="currentColor">H</text>
<text x="520" y="176" text-anchor="start" font-family="sans-serif" font-size="16" fill="currentColor">NH2</text>
<text x="450" y="288" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">D-Alanine (R)</text>
</svg>

#### Other Types of Chirality

Chirality does not require a stereocenter:

- **Axial chirality:** restricted rotation about an axis, as in some biaryl compounds such as BINOL.
- **Planar chirality:** as in certain substituted cyclophanes.
- **Helical chirality:** a helix is inherently handed. Examples are the right-handed $\alpha$-helix of proteins, right-handed B-DNA, left-handed Z-DNA, and the right-handed superhelix of collagen (whose individual polypeptide strands are each left-handed).

#### Prochirality

A **prochiral** center is an achiral atom that becomes a stereocenter when one of two identical substituents is replaced. The two identical groups are called enantiotopic (or diastereotopic if another stereocenter is present) and are designated *pro-R* or *pro-S*. Planar trigonal centers such as carbonyl carbons have two faces, designated *Re* and *Si* by the CIP priority sequence.

Enzymes distinguish between the two identical groups or the two faces of a prochiral substrate:

- Alcohol dehydrogenase and lactate dehydrogenase transfer the *pro-R* hydrogen of NADH (A-side specific), while glyceraldehyde-3-phosphate dehydrogenase transfers the *pro-S* hydrogen (B-side specific).
- Citrate is prochiral: it has two identical $-CH_2COO^-$ arms, yet aconitase reliably acts on only one. This is the basis of the Ogston effect, which showed that an enzyme can distinguish identical groups through a three-point attachment to the substrate.

### Nomenclature Systems

Three independent systems describe stereochemistry. They answer different questions and must not be conflated.

| System | Basis | Symbols | Applies to |
| --- | --- | --- | --- |
| D/L | Spatial relationship to glyceraldehyde (Fischer projection) | D, L | Sugars, amino acids |
| R/S (CIP) | Priority rules at each stereocenter | R, S | Any stereocenter |
| Optical rotation | Experimentally measured direction of rotation of plane-polarized light | (+)/(−), d/l | Any chiral compound |

#### The Cahn-Ingold-Prelog (R/S) Rules

```mermaid
flowchart TD
    A["Identify the stereocenter"] --> B["Rank the four substituents by atomic number of the directly attached atom"]
    B --> C{"Tie?"}
    C -->|Yes| D["Move outward along each branch until the first point of difference"]
    C -->|No| E["Orient the molecule so the lowest priority group points away from the viewer"]
    D --> E
    E --> F["Trace the path from priority 1 to 2 to 3"]
    F --> G{"Direction?"}
    G -->|Clockwise| H["R configuration"]
    G -->|Counterclockwise| I["S configuration"]
```

1. Rank substituents by the atomic number of the atom directly attached to the stereocenter (higher atomic number is higher priority).
2. If tied, compare the sets of atoms attached to each, proceeding outward until a difference is found.
3. Treat double and triple bonds as if each bonded atom were duplicated.
4. Point the lowest priority group away from the viewer. Clockwise 1 → 2 → 3 is **R** (*rectus*); counterclockwise is **S** (*sinister*).

**Example: L-alanine**

Substituents on the $\alpha$-carbon: $-NH_2$, $-COOH$, $-CH_3$, $-H$.

- Priority: $N$ (7) > $C$ of COOH (with O,O,O) > $C$ of $CH_3$ (with H,H,H) > $H$.
- So the order is $NH_2$ > $COOH$ > $CH_3$ > $H$.
- Natural L-alanine has the **S** configuration.

**Example: L-cysteine is R**

For cysteine, the side chain is $-CH_2SH$. At the first point of difference, the substituents on that carbon are $(S,H,H)$ and those on the carboxyl carbon are $(O,O,O)$. Comparing the highest-ranked atom first, sulfur outranks oxygen, so $-CH_2SH$ > $-COOH$. This reversal means L-cysteine is **R**, even though it has the same spatial arrangement as the other L-amino acids. This demonstrates that the D/L and R/S systems are independent.

#### The D/L Convention

- The reference molecule is glyceraldehyde. In a Fischer projection with the aldehyde (CHO) at the top, D-glyceraldehyde has the $-OH$ on the right and L-glyceraldehyde on the left. D-Glyceraldehyde is **R**.
- **Carbohydrates:** the D or L label is determined by the stereocenter farthest from the carbonyl group. If its $-OH$ is on the right in the Fischer projection, the sugar is D.
- **Amino acids:** with the carboxyl group at the top, an $-NH_3^+$ (or $-NH_2$) on the left is L.

#### Optical Rotation Is Independent of D/L

L/D indicates structural relationship, not the direction of optical rotation. For instance, L-alanine is dextrorotatory (+) in water, while L-leucine is levorotatory (−) in water. Observed rotation also depends on solvent, pH, temperature, and wavelength, so the sign can change with conditions.

### Optical Activity and Quantification

Enantiomers rotate plane-polarized light by equal magnitudes in opposite directions. **Dextrorotatory** (+) compounds rotate light clockwise; **levorotatory** (−) compounds rotate it counterclockwise.

#### Specific Rotation

$$[\alpha]_{\lambda}^{T} = \frac{\alpha_{obs}}{l \cdot c}$$

where $\alpha_{obs}$ is the observed rotation in degrees, $l$ is the path length in decimeters, $c$ is the concentration in g/mL, $T$ is the temperature, and $\lambda$ is the wavelength (commonly the sodium D line, 589 nm).

**Example: Specific Rotation Calculation**

A solution of glucose at mutarotation equilibrium gives an observed rotation of $+3.10°$ in a 1.0 dm tube at a concentration of 0.060 g/mL.

$$[\alpha]_D^{20} = \frac{+3.10°}{(1.0\ \text{dm})(0.060\ \text{g/mL})} \approx +51.7°$$

**Output**

The calculated value of about $+51.7°$ is close to the literature equilibrium value for D-glucose in water (about $+52.7°$).

#### Racemic Mixtures and Enantiomeric Excess

A **racemic mixture** contains equal amounts of both enantiomers and shows no net optical rotation because the contributions cancel. Its designation is (±) or *rac*.

**Enantiomeric excess** quantifies the purity of a non-racemic sample:

$$ee = \frac{|[R] - [S]|}{[R] + [S]} \times 100\%$$

**Example**

A sample contains 80% R and 20% S enantiomers.

$$ee = \frac{|80 - 20|}{80 + 20} \times 100\% = 60\%$$

If the pure R enantiomer has $[\alpha] = +100°$, the expected specific rotation of the mixture is $0.60 \times 100° = +60°$. In practice, deviations from this linear relationship (the Horeau effect) can occur at high concentrations.

### Diastereomers, Epimers, Anomers, and Meso Compounds

#### Diastereomers

Diastereomers are stereoisomers that are **not** mirror images. Unlike enantiomers, they have different physical properties (melting point, solubility, chromatographic retention), which allows separation by ordinary methods. A molecule with $n$ stereocenters has at most $2^{n-1}$ diastereomeric pairs of enantiomers.

#### Epimers

Epimers are diastereomers that differ in configuration at exactly one stereocenter.

| Sugar | Relationship to D-glucose | Differing carbon |
| --- | --- | --- |
| D-Mannose | Epimer | C2 |
| D-Galactose | Epimer | C4 |
| D-Allose | Epimer | C3 |

Epimerases interconvert them, for example UDP-glucose 4-epimerase (UDP-glucose ⇌ UDP-galactose) and ribulose-5-phosphate 3-epimerase in the pentose phosphate pathway.

Glucose and fructose are **not** epimers; they are structural (functional group) isomers.

#### Anomers

When a monosaccharide cyclizes, the carbonyl carbon becomes a new stereocenter, the **anomeric carbon**. The two resulting forms are anomers:

- **$\alpha$-anomer:** for D-sugars in the Haworth projection, the anomeric $-OH$ is on the opposite face from the terminal $-CH_2OH$ group (drawn "down").
- **$\beta$-anomer:** the anomeric $-OH$ is on the same face as the $-CH_2OH$ group (drawn "up").

**Mutarotation:** Dissolved pure anomers interconvert through the open-chain form until equilibrium is reached.

| Form | Specific rotation (water) |
| --- | --- |
| $\alpha$-D-glucopyranose | about $+112°$ |
| $\beta$-D-glucopyranose | about $+18.7°$ |
| Equilibrium mixture | about $+52.7°$ (roughly 36% $\alpha$, 64% $\beta$) |

The anomeric configuration has major biological consequences. Starch and glycogen are built from $\alpha(1\to4)$ linkages and form helical, digestible structures. Cellulose is built from $\beta(1\to4)$ linkages and forms straight chains that pack into rigid fibers. Humans lack the enzyme that cleaves $\beta(1\to4)$ glucosidic bonds.

#### Meso Compounds

A **meso** compound contains stereocenters but is achiral overall because of an internal mirror plane. Tartaric acid is the classic example:

- (2R,3R)-tartaric acid: chiral (natural L-(+) form found in grapes)
- (2S,3S)-tartaric acid: chiral enantiomer of the above
- (2R,3S)-tartaric acid: meso, optically inactive

### Chirality in Biological Molecules

#### Amino Acids and Proteins

- Of the 20 standard proteinogenic amino acids, glycine is the only achiral one (its $\alpha$-carbon bears two hydrogens).
- Isoleucine and threonine each contain a second stereocenter in the side chain. L-Isoleucine is (2S,3S); L-threonine is (2S,3R). Their diastereomers are allo-isoleucine and allo-threonine.
- Ribosomal protein synthesis incorporates L-amino acids almost exclusively, because aminoacyl-tRNA synthetases and the ribosome discriminate against D-forms. D-aminoacyl-tRNA deacylase provides an additional proofreading step in many organisms.
- Chiral L-residues drive the handedness of secondary structure: the $\alpha$-helix formed by L-amino acids is right-handed because the left-handed alternative has steric clashes between side chains and the backbone.

**D-Amino acids do occur in nature**, usually via post-translational or non-ribosomal routes:

- D-Alanine and D-glutamate in bacterial peptidoglycan (the cross-bridge is resistant to most proteases and is the target of vancomycin and D-cycloserine).
- D-Phenylalanine in the antibiotic gramicidin S.
- D-Serine in the mammalian brain, acting as a co-agonist at NMDA-type glutamate receptors.
- D-Amino acids in certain venom peptides and neuropeptides.

#### Carbohydrates

- Nearly all naturally abundant monosaccharides are D-sugars (D-glucose, D-fructose, D-ribose).
- Some L-sugars occur in nature, for example L-fucose and L-rhamnose in glycans, L-arabinose in plant polysaccharides, and L-galactose in agarose.
- Glucose, galactose, and mannose are interconverted only by enzymatic epimerization, never by simple thermal processes under physiological conditions.

#### Nucleic Acids

- The sugars are D-ribose (RNA) and 2-deoxy-D-ribose (DNA), attached to bases through $\beta$-N-glycosidic bonds.
- The double helix has helical chirality: B-DNA is right-handed, whereas Z-DNA is left-handed.
- Mirror-image nucleic acids made from L-ribose or L-deoxyribose (L-DNA/L-RNA, sometimes called spiegelmers) are resistant to natural nucleases, which makes them of interest as aptamer therapeutics.

#### Lipids

- **Glycerol** is prochiral. Esterification at C1 and C3 with different groups makes C2 a stereocenter. The stereospecific numbering system (*sn*-) is used to label positions of glycerolipids.
- Bacteria and eukaryotes build membrane phospholipids on *sn*-glycerol-3-phosphate. Archaea use the enantiomeric backbone, *sn*-glycerol-1-phosphate. This difference is sometimes called the "lipid divide".
- **Cholesterol** has 8 stereocenters, giving a theoretical 256 stereoisomers, yet only one is synthesized biologically.

#### Summary Table

| Biomolecule class | Predominant stereochemistry | Notable exceptions |
| --- | --- | --- |
| Proteinogenic amino acids | L | D-Ala, D-Glu in cell walls; D-Ser in brain |
| Monosaccharides | D | L-Fucose, L-rhamnose, L-arabinose |
| Nucleotide sugars | D-ribose, 2-deoxy-D-ribose | None in natural nucleic acids |
| Glycerophospholipids | *sn*-glycerol-3-phosphate (bacteria, eukaryotes) | *sn*-glycerol-1-phosphate (archaea) |
| Protein helices | Right-handed $\alpha$-helix | Rare left-handed segments |
| DNA double helix | Right-handed B-form | Left-handed Z-DNA in some sequence contexts |

### Enzymes and Stereospecificity

#### The Three-Point Attachment Model

An enzyme active site is itself chiral because it is built from L-amino acids. To distinguish two enantiomers (or two identical groups on a prochiral center), the active site needs at least three points of interaction with the substrate. With only two points, both enantiomers could bind equivalently, while with three non-collinear points only one arrangement fits.

```mermaid
flowchart LR
    S1["Enantiomer 1 of substrate"] -->|"All three contacts match"| E["Chiral active site"]
    S2["Enantiomer 2 of substrate"] -->|"One contact mismatched"| X["Poor or no binding"]
    E --> P["Stereospecific product"]
```

#### Enzyme Classes Acting on Isomers

The Enzyme Commission class EC 5 (isomerases) catalyzes isomerization:

| EC number | Subclass | Example |
| --- | --- | --- |
| 5.1 | Racemases and epimerases | Alanine racemase (PLP-dependent, makes D-Ala for cell walls); UDP-glucose 4-epimerase |
| 5.2 | cis-trans Isomerases | Peptidyl-prolyl isomerase; retinal isomerases |
| 5.3 | Intramolecular oxidoreductases | Triose phosphate isomerase; phosphoglucose isomerase |
| 5.4 | Intramolecular transferases (mutases) | Phosphoglycerate mutase |
| 5.5 | Intramolecular lyases | Chorismate-related lyases |

**Example: Triose Phosphate Isomerase (TIM)**

TIM interconverts dihydroxyacetone phosphate (DHAP) and D-glyceraldehyde 3-phosphate (G3P) through an enediol(ate) intermediate. Catalytic residues commonly cited in studied TIM structures include a glutamate acting as the general base and a histidine acting as the general acid (residue numbering varies by species). The enzyme is often described as catalytically near-perfect because its rate approaches the diffusion limit.

### Pharmacological and Sensory Significance

Because receptors and transporters are chiral, enantiomers can differ in potency, metabolism, and toxicity.

| Compound | Enantiomer-specific behavior |
| --- | --- |
| Carvone | (R)-(−) smells of spearmint; (S)-(+) smells of caraway |
| Limonene | (R)-(+) smells of oranges; (S)-(−) has a turpentine or lemon-like note |
| Asparagine | L-form is described as bitter, D-form as sweet |
| Ethambutol | (S,S) is the antitubercular agent; the (R,R) form is associated with optic neuropathy |
| Penicillamine | D-form is therapeutic (chelation in Wilson disease); L-form is toxic |
| Ibuprofen | (S)-enantiomer is the active cyclooxygenase inhibitor; the (R)-form undergoes partial metabolic inversion in vivo |
| L-DOPA | L-form is the Parkinson disease therapeutic; the D-form is not used therapeutically |
| Esomeprazole | Single (S)-enantiomer of omeprazole, marketed as a chiral switch |

**Thalidomide** is a frequently cited case. One enantiomer is associated with sedative activity and the other has been linked to teratogenicity. However, the enantiomers interconvert (racemize) under physiological conditions, so administering a single pure enantiomer does not avoid the risk. Interpretations of the exact mechanism are still debated [Unverified in simplified summaries].

### Origin and Maintenance of Homochirality

Life's single-handedness is a long-standing open question. Under ordinary abiotic synthesis, equal amounts of both enantiomers would be expected (a racemic mixture).

- **Observations:** Some meteorites (such as the Murchison meteorite) contain amino acids, notably certain $\alpha$-methyl amino acids like isovaline, with small L-enantiomeric excesses.
- **Proposed mechanisms** [Speculation]:
  - Parity-violating weak-force energy differences between enantiomers (extremely small).
  - Asymmetric photolysis by circularly polarized ultraviolet light in space.
  - Chiral mineral surfaces adsorbing one enantiomer preferentially.
  - Autocatalytic amplification of a small initial imbalance, as demonstrated by the Soai reaction and by Viedma ripening of chiral crystals.
- **Consensus:** No single mechanism has been established as the actual historical origin.

**Racemization in living tissue:** L-amino acids slowly racemize over long timescales. Aspartic acid racemizes comparatively quickly, and the D/L ratio in long-lived proteins (tooth dentin, eye lens) has been used for age estimation in forensic and archaeological contexts. Rates depend strongly on temperature, pH, and the protein environment.

### Experimental Methods

| Technique | Principle | Application |
| --- | --- | --- |
| Polarimetry | Measures rotation of plane-polarized light | Specific rotation, optical purity |
| Chiral HPLC / GC | Chiral stationary phase retains enantiomers differently | Separation, ee determination |
| Capillary electrophoresis with chiral selectors | Cyclodextrins form transient diastereomeric complexes | Enantiomer separation |
| NMR with chiral shift reagents or Mosher esters | Converts enantiomers into diastereomeric species with distinguishable spectra | ee and absolute configuration |
| Circular dichroism (CD) spectroscopy | Differential absorption of left and right circularly polarized light | Protein secondary structure, chiral conformation |
| X-ray crystallography with anomalous dispersion | Bijvoet pairs reveal absolute configuration | Absolute stereochemistry of crystals |
| Enzymatic assays | Stereospecific enzymes (such as D-amino acid oxidase) act on one enantiomer | Quantifying D-amino acids |

**CD of proteins:** $\alpha$-helices typically show negative bands near 208 nm and 222 nm and a positive band near 192 nm. $\beta$-sheets show a negative band around 215-218 nm. Exact band positions vary with protein and conditions.

### Computational Example

The open-source cheminformatics toolkit RDKit can identify stereocenters, assign CIP labels, and enumerate stereoisomers.

**Example**

```python
from rdkit import Chem
from rdkit.Chem import rdMolDescriptors
from rdkit.Chem.EnumerateStereoisomers import EnumerateStereoisomers

# L- and D-alanine (isomeric SMILES encode chirality with @ and @@)
l_ala = Chem.MolFromSmiles("C[C@H](N)C(=O)O")
d_ala = Chem.MolFromSmiles("C[C@@H](N)C(=O)O")

print(rdMolDescriptors.CalcMolFormula(l_ala))
print(Chem.FindMolChiralCenters(l_ala, useLegacyImplementation=False))
print(Chem.FindMolChiralCenters(d_ala, useLegacyImplementation=False))

# Enumerate all stereoisomers of isoleucine (two stereocenters)
ile = Chem.MolFromSmiles("CCC(C)C(N)C(=O)O")
isomers = list(EnumerateStereoisomers(ile))
print(len(isomers))
for iso in isomers:
    print(Chem.MolToSmiles(iso),
          Chem.FindMolChiralCenters(iso, useLegacyImplementation=False))
```

**Output**

```plaintext
C3H7NO2
[(1, 'S')]
[(1, 'R')]
4
(four SMILES strings, each paired with two chiral center labels:
 (2S,3S), (2R,3R), (2S,3R), (2R,3S) in some order)
```

Atom indices, ordering of enumerated isomers, and exact output format may vary across RDKit versions.

### Worked Problems

#### Problem 1: Counting Stereoisomers

*How many stereoisomers does an open-chain aldohexose have?*

An aldohexose has four stereocenters (C2-C5), so:

$$N = 2^4 = 16$$

These form 8 enantiomeric pairs: 8 D-sugars and their 8 L-mirror images. D-Glucose, D-mannose, and D-galactose are three of the 8 D-aldohexoses.

#### Problem 2: Identifying Stereocenters

*Identify the stereocenters in isoleucine, $CH_3CH_2CH(CH_3)CH(NH_2)COOH$.*

- C2 ($\alpha$-carbon): bonded to $NH_2$, $COOH$, $H$, and the side chain, so it is a stereocenter.
- C3 ($\beta$-carbon): bonded to $H$, $CH_3$, $CH_2CH_3$, and the $\alpha$-carbon, so it is a stereocenter.
- Total: 2 stereocenters, giving up to 4 stereoisomers (L-isoleucine, D-isoleucine, L-allo-isoleucine, D-allo-isoleucine).

#### Problem 3: Is It Chiral?

*Is 2-propanol chiral?*

The central carbon is bonded to $OH$, $H$, and two identical $CH_3$ groups. Because two substituents are identical, there is no stereocenter and the molecule is achiral. In contrast, 2-butanol has $OH$, $H$, $CH_3$, and $CH_2CH_3$ on C2, so it is chiral.

#### Problem 4: Relating Epimers

*D-Glucose is converted to D-galactose. What is the relationship?*

They differ only in the configuration at C4, so they are C4 epimers (and therefore diastereomers, not enantiomers).

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| L means levorotatory | L/D describes structural relationship to glyceraldehyde; optical rotation sign must be measured |
| R always corresponds to D | R/S depends on CIP priorities; L-cysteine is R while most other L-amino acids are S |
| Any molecule with a stereocenter is chiral | Meso compounds have stereocenters but are achiral |
| Enantiomers have different melting points | In an achiral environment they have identical physical properties apart from optical rotation |
| Racemic means inactive | Racemic mixtures can be biologically active, since each enantiomer may act separately |
| Only carbon can be a stereocenter | Phosphorus, sulfur, and other atoms can be stereogenic |

### Conclusion

Isomerism and chirality explain how a single molecular formula can correspond to many biologically distinct molecules. Structural isomers differ in connectivity, geometric isomers differ in the arrangement around double bonds and rings, and optical isomers differ in handedness. Life uses a consistent chiral toolkit of L-amino acids and D-sugars, and the chirality of enzymes, receptors, and helical biopolymers makes biological recognition stereospecific. Understanding the nomenclature (D/L, R/S, +/−), the quantitative tools (specific rotation, enantiomeric excess), and the analytical methods (polarimetry, chiral chromatography, CD, crystallography) is essential for studying biomolecular structure, enzyme mechanism, and drug action.

**Related Topics**

- Functional groups and their stereochemical properties
- Carbohydrate structure: Fischer and Haworth projections, ring conformations
- Amino acid structure and the peptide bond
- Protein secondary structure and Ramachandran analysis
- Nucleic acid helical forms (A, B, Z-DNA)
- Enzyme kinetics and stereospecific catalysis
- Chirality in drug design and chiral switches
- Phospholipid stereochemistry and membrane architecture
- Origins of life and prebiotic chemistry
- Spectroscopic methods for biomolecules (CD, NMR, X-ray crystallography)