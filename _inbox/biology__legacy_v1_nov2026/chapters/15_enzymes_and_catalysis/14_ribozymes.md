## Ribozymes

### Prerequisites

Each prerequisite below comes with a short refresher so the later material can build on it.

**Enzymes and catalysis.** An enzyme is a biological catalyst that lowers the activation energy $E_a$ of a reaction without being consumed. It binds a substrate at an active site, stabilizes the transition state, and releases product. Catalytic power is often summarized by the rate enhancement $k_{cat}/k_{uncat}$.

**Michaelis–Menten kinetics.** For a single-substrate enzyme, velocity $v$ depends on substrate concentration $[S]$:

$$v = \frac{V_{max}[S]}{K_m + [S]}, \qquad V_{max} = k_{cat}[E]_T$$

$K_m$ is the substrate concentration at half-maximal velocity, and $k_{cat}$ is the turnover number. The ratio $k_{cat}/K_m$ is the specificity constant.

**Nucleic acid structure.** RNA is a polymer of ribonucleotides joined by phosphodiester bonds between the 3′ hydroxyl of one sugar and the 5′ phosphate of the next. Unlike DNA, RNA has a **2′ hydroxyl group** on each ribose, which is chemically reactive and is central to the self-cleavage chemistry of many ribozymes. RNA is usually single-stranded but folds into helices (A-form, from Watson–Crick base pairs A–U and G–C, plus G–U wobble pairs) and loops, bulges, and junctions.

**Levels of RNA structure.** Primary structure is the nucleotide sequence. Secondary structure is the pattern of base pairing (stems, hairpins, internal loops). Tertiary structure is the 3D fold, stabilized by long-range contacts such as base triples, A-minor interactions, and metal ion coordination.

**Acid–base chemistry and pKa.** A group acts as a general base when it is deprotonated and accepts a proton, and as a general acid when it is protonated and donates one. The Henderson–Hasselbalch equation gives the protonation state:

$$\text{pH} = \text{p}K_a + \log_{10}\frac{[\text{A}^-]}{[\text{HA}]}$$

**Phosphoryl transfer.** A nucleophile attacks a phosphorus atom, passes through a pentacoordinate transition state, and a leaving group departs. In-line attack places the nucleophile, phosphorus, and leaving group on a straight line (about 180°).

**The central dogma.** DNA is transcribed into RNA, and RNA is translated into protein by the ribosome. Before ribozymes were discovered, it was assumed that all biological catalysts were proteins.

**Checkpoint (prerequisites).** You should be able to answer: (1) Which chemical group on RNA, absent from DNA, can act as a nucleophile? (2) What does $K_m$ represent? The answers are the 2′ hydroxyl group, and the substrate concentration at which $v = V_{max}/2$.

### Core Concept

A **ribozyme** (ribonucleic acid enzyme, also called a catalytic RNA) is an RNA molecule that catalyzes a chemical reaction. The discovery that RNA can be a catalyst overturned the view that only proteins can be enzymes. Thomas Cech (self-splicing group I intron of *Tetrahymena*) and Sidney Altman (the RNA subunit of bacterial RNase P) shared the 1989 Nobel Prize in Chemistry for this work.

**Concrete example first.** In the ciliate *Tetrahymena thermophila*, a precursor ribosomal RNA contains an intron that removes itself when the RNA is incubated with a guanosine cofactor and magnesium ions, with no protein present. The RNA cuts itself at two sites and rejoins the flanking sequences. Because the RNA performs a chemical reaction and its own sequence determines the outcome, it behaves as a catalyst. The sections below extract the general principles from this and other ribozymes.

**Key Points**

- Ribozymes are RNA molecules with catalytic activity.
- Their catalysis depends on specific 3D folding, divalent metal ions (usually Mg²⁺), and sometimes other cofactors.
- The most common natural reactions are transesterification and hydrolysis of phosphodiester bonds, plus peptide bond formation in the ribosome.
- Many natural ribozymes act only once (self-cleaving or self-splicing, "single-turnover"). Others act repeatedly on separate substrates and are true multiple-turnover catalysts.
- Ribozymes underpin the **RNA world hypothesis** for the origin of life.

### Classification of Ribozymes

Ribozymes are classified by the reaction they catalyze and by their size.

| Category | Reaction | Examples |
| --- | --- | --- |
| Small self-cleaving ribozymes | 2′-hydroxyl attack on adjacent phosphate (transesterification), giving 2′,3′-cyclic phosphate and 5′-hydroxyl | Hammerhead, hairpin, hepatitis delta virus (HDV), Varkud satellite (VS), glmS, twister, twister-sister, pistol, hatchet |
| Large self-splicing introns | Two-step transesterification that excises an intron and ligates exons | Group I introns, group II introns |
| RNA-protein enzyme with catalytic RNA | Cleavage of tRNA precursors (5′ leader removal) | RNase P |
| Peptidyl transferase center | Peptide bond formation | Ribosomal RNA (large subunit) |
| Spliceosomal RNAs | Pre-mRNA splicing | U2/U6 snRNA (the catalytic core of the spliceosome, with protein support) |
| Engineered (in vitro evolved) ribozymes | Many reactions, including RNA ligation and polymerization | RNA ligase ribozymes, RNA polymerase ribozymes |

### Catalytic Chemistry

#### Transesterification

Most natural ribozymes catalyze a reaction in which one phosphodiester bond is exchanged for another, with no net change in the number of phosphodiester bonds (transesterification), or one phosphodiester bond is broken (cleavage). The key nucleophile can be the 2′-OH of the adjacent nucleotide (small self-cleaving ribozymes), the 3′-OH of an exogenous guanosine (group I intron first step), or an internal 2′-OH of a specific adenosine, the branch point (group II introns and the spliceosome).

#### Small Self-Cleaving Ribozyme Mechanism

The reaction proceeds by an **SN2-like in-line attack**:

1. The 2′ hydroxyl of nucleotide N attacks the adjacent 3′ phosphorus (of nucleotide N+1's linking phosphate), in line with the 5′-oxygen leaving group.
2. A pentacoordinate phosphorane transition state forms.
3. The P–O5′ bond breaks. The products are a **2′,3′-cyclic phosphate** on the upstream fragment and a **5′-hydroxyl** on the downstream fragment.

$$\text{RNA}_{5'}\text{–N–O–P(O}_2^-\text{)–O–N'–RNA}_{3'} \longrightarrow \text{RNA}_{5'}\text{–N>p} + \text{HO–N'–RNA}_{3'}$$

Here N>p denotes a 2′,3′-cyclic phosphate. Four catalytic strategies are commonly invoked, and different ribozymes use them to different degrees:

| Strategy | What it does | Typical agents |
| --- | --- | --- |
| In-line geometry (orientation) | Aligns nucleophile, phosphorus, and leaving group at about 180° | RNA fold constrains the scissile linkage |
| Deprotonation of the 2′-OH (general base) | Makes the nucleophile stronger | Nucleobase (for example guanine), hydrated metal ion hydroxide |
| Neutralization or stabilization of the non-bridging oxygens (electrostatic) | Reduces repulsion and stabilizes the transition state | Mg²⁺, other metal ions, protonated nucleobase |
| Protonation of the 5′-oxygen leaving group (general acid) | Improves the leaving group | Nucleobase (for example adenine, cytosine), 2′-OH, hydrated metal ion |

Specific assignments differ by ribozyme. In the HDV ribozyme, a cytosine (C75) is a candidate general acid in a mechanism that also involves a hydrated Mg²⁺ ion. In the hairpin ribozyme, two nucleobases (a guanine and an adenine) are commonly proposed as the general base and general acid. In the glmS ribozyme, the cofactor glucosamine-6-phosphate, bound as a coenzyme, participates in catalysis. The exact roles of metal ions versus nucleobases in individual ribozymes have been debated, so mechanistic assignments should be treated as model-dependent.

#### Group I Intron Splicing

The group I intron splices in two transesterification steps and requires an external guanosine nucleotide (or GMP, GDP, GTP):

1. The 3′-OH of the free guanosine attacks the phosphate at the 5′ splice site. The guanosine becomes covalently attached to the 5′ end of the intron, and the 3′-OH of the upstream exon is freed.
2. The freed 3′-OH of the upstream exon attacks the phosphate at the 3′ splice site. The exons are ligated, and the intron is released as a linear molecule.

The intron can then circularize through further reactions. The overall reaction is a net transesterification with no external energy source such as ATP.

#### Group II Intron Splicing

Group II introns use a similar two-step logic but with an internal nucleophile:

1. The 2′-OH of a conserved adenosine inside the intron (the branch point) attacks the 5′ splice site. This produces a **lariat** intermediate (a loop with a 2′–5′ phosphodiester linkage) and a free 3′-OH on the upstream exon.
2. The upstream exon 3′-OH attacks the 3′ splice site, ligating the exons and releasing the intron as a lariat.

Group II introns are of particular evolutionary interest because the nuclear spliceosome uses the same chemical pathway (lariat formation), and the active-site architecture of group II introns and the spliceosomal U2/U6 snRNA core shows notable similarities. This has led to the proposal that the spliceosome evolved from group II introns, which is supported by structural and mechanistic evidence but remains an inference about evolutionary history.

#### Group I versus Group II Introns

| Feature | Group I | Group II |
| --- | --- | --- |
| Nucleophile, first step | 3′-OH of exogenous guanosine | 2′-OH of internal branch-point adenosine |
| Intron product | Linear | Lariat |
| Requires external cofactor | Guanosine (G, GMP, GDP, or GTP) | None (just metal ions) |
| Typical locations | Nuclear rRNA genes of some protists, organelle genes, bacteria, phages | Organelle genes, bacteria |
| Evolutionary relation | Distinct | Related to the spliceosome |

### Key Ribozymes in Detail

#### Hammerhead Ribozyme

The hammerhead is one of the smallest natural self-cleaving ribozymes, found in plant viroids, satellite RNAs, and also in the genomes of some animals and other organisms. Its secondary structure has three helices that meet at a central core of conserved nucleotides, with a shape resembling a hammerhead. Cleavage occurs at a specific site next to a conserved triplet (commonly written NUX, where cleavage occurs 3′ of the X nucleotide). Crystal structures show that tertiary contacts between loops enhance activity at physiological Mg²⁺ concentrations (full-length hammerheads are much more active at low Mg²⁺ than minimal ones).

In viroids, self-cleavage processes long multimeric RNA produced by rolling-circle replication into unit-length genomes.

#### Hepatitis Delta Virus Ribozyme

The HDV ribozyme occurs in the genome and antigenome of hepatitis delta virus, a satellite virus of hepatitis B. It folds into a compact double-pseudoknot structure and is one of the fastest natural self-cleaving ribozymes. It is also notably active in conditions including high concentrations of denaturants. Related sequences occur in other organisms, including retrotransposons and the human genome (CPEB3 intron ribozyme).

#### Hairpin and VS Ribozymes

The hairpin ribozyme, from the negative strand of satellite RNA of tobacco ringspot virus, uses a two-domain structure in which two internal loops dock together. Its catalysis is notable for not requiring metal ions in the chemical step under certain conditions, indicating that nucleobases can serve in the catalytic roles. The Varkud satellite (VS) ribozyme is found in the mitochondria of *Neurospora* and is the largest of the small self-cleaving ribozymes.

#### glmS Ribozyme: A Riboswitch Ribozyme

The glmS ribozyme is located in the 5′ untranslated region of the mRNA encoding glucosamine-6-phosphate synthase in many Gram-positive bacteria. It binds glucosamine-6-phosphate (GlcN6P), the product of the enzyme the mRNA encodes. Binding of GlcN6P serves as a coenzyme in the cleavage, and the cleaved mRNA is then degraded by cellular ribonucleases. This provides **negative feedback regulation of gene expression** and is the only known natural example of a riboswitch that is also a ribozyme.

#### RNase P

Ribonuclease P removes the 5′ leader from precursor tRNAs. In bacteria it consists of one RNA subunit (about 350–400 nucleotides) and a small protein subunit. Under high-salt conditions *in vitro*, the bacterial RNA subunit alone cleaves tRNA precursors, which showed that the RNA is the catalytic component. In physiological conditions the protein subunit is needed for efficient function. RNase P is a true multiple-turnover catalyst. In eukaryotes and archaea the RNA component is accompanied by more protein subunits, and in some organisms (certain organelles and plants) protein-only RNase P enzymes occur.

#### The Ribosome as a Ribozyme

The ribosome catalyzes peptide bond formation at the **peptidyl transferase center (PTC)** in the large subunit. High-resolution crystal structures of the large ribosomal subunit (reported in 2000) showed that no protein side chain lies close enough to the site of peptide bond formation to be directly involved in catalysis. The PTC is made of rRNA, so the ribosome is regarded as a ribozyme. The mechanism is thought to rely substantially on correct positioning of the substrates (an entropic effect), and on the 2′-OH of the terminal adenosine (A76) of the P-site tRNA, which contributes through a hydrogen-bonding network (a "proton shuttle" model). The precise contribution of each factor remains an area of active research and is partly model-dependent.

**Reaction catalyzed:**

$$\text{peptidyl–tRNA}_{P} + \text{aminoacyl–tRNA}_{A} \longrightarrow \text{tRNA}_{P} + \text{peptidyl(n+1)–tRNA}_{A}$$

The α-amino group of the A-site aminoacyl-tRNA attacks the carbonyl carbon of the ester bond linking the peptide to the P-site tRNA.

#### Spliceosomal Catalysis

The spliceosome removes introns from nuclear pre-mRNA. Its catalytic core is formed by the U2 and U6 small nuclear RNAs paired with each other and with the intron. Structural work (cryo-electron microscopy) indicates that two catalytic metal ions are coordinated by U6 snRNA, in an arrangement resembling the active site of group II introns. The spliceosome contains many protein factors that assemble and rearrange the complex. Whether RNA alone is the catalyst has been supported by the finding that the U2/U6 RNA core can carry out reactions related to splicing in the absence of proteins under certain conditions, though the full intact reaction needs proteins.

### Structural and Metal-Ion Requirements

**Folding.** An RNA must fold into a specific tertiary structure to be active. The negative charges of the phosphate backbone strongly repel each other, so folding requires counterions. Divalent cations, particularly Mg²⁺, are the most effective at neutralizing charge and stabilizing compact tertiary folds.

**Roles of metal ions.** Metal ions can contribute in two ways:

1. **Structural role.** Diffusely bound or site-bound ions stabilize the fold.
2. **Catalytic role.** Metal-bound water or hydroxide can act as a general acid or base, and metal ions can directly stabilize the transition state. The **two-metal-ion mechanism**, first proposed for protein polymerases and nucleases, has been proposed for the group I and II introns and the spliceosome.

A rough guide to the effect of Mg²⁺ on the folding equilibrium is the observation that ribozyme activity typically increases with Mg²⁺ concentration up to a plateau, with an apparent midpoint in the low millimolar range for many ribozymes. Specific values vary by ribozyme and assay conditions.

**pH dependence.** Because catalytic nucleobases have pKa values near neutral (adenine N1 about 3.5 and cytosine N3 about 4.2 when free, and guanine N1 about 9.2 when free), ribozyme rates often show bell-shaped or log-linear pH–rate profiles. Pronounced shifts of nucleobase pKa values inside folded RNA, commonly toward neutrality, are a hallmark of RNA catalysis, and they allow nucleobases to function as general acids or bases near physiological pH. As with proteins, local environment determines the effective pKa, so a pH–rate profile alone does not uniquely identify the catalytic group.

### Kinetics of Ribozymes

#### Single-Turnover Kinetics

A self-cleaving ribozyme that cleaves its own strand reacts once. Progress over time often follows first-order kinetics:

$$[\text{S}]_t = [\text{S}]_0 e^{-k_{obs}t}, \qquad \text{fraction cleaved} = 1 - e^{-k_{obs}t}$$

The observed rate constant $k_{obs}$ (units of min⁻¹ or s⁻¹) is the principal measure of activity. Biphasic curves, in which a fast phase is followed by a slow phase, usually mean that part of the population is misfolded.

**Worked example.** A hammerhead ribozyme cleaves with $k_{obs} = 0.5\ \text{min}^{-1}$ under standard conditions. What fraction is cleaved after 5 minutes?

$$1 - e^{-0.5\times 5} = 1 - e^{-2.5} = 1 - 0.082 \approx 0.92$$

**Output**

| Time (min) | Fraction cleaved |
| --- | --- |
| 1 | 0.39 |
| 2 | 0.63 |
| 5 | 0.92 |
| 10 | 0.99 |

The half-time is $t_{1/2} = \ln 2/k_{obs} = 0.693/0.5 \approx 1.4$ min.

#### Multiple-Turnover Kinetics

A ribozyme that acts on separate substrate molecules (a *trans*-acting ribozyme) can be analyzed with Michaelis–Menten equations, treating the ribozyme as the enzyme E and the substrate RNA as S:

$$v = \frac{k_{cat}[\text{E}]_T[\text{S}]}{K_m + [\text{S}]}$$

For a *trans*-cleaving hammerhead, the reaction is a series of steps: substrate binding by base pairing, chemical cleavage, and product release. Product release is frequently rate-limiting, because the two products remain base-paired to the ribozyme, and the strength of the helices that must dissociate slows turnover. Designing shorter binding arms speeds release but weakens substrate binding, so there is a trade-off.

#### Comparing Rate Enhancements

**Rate enhancement** is defined as:

$$\text{enhancement} = \frac{k_{cat}}{k_{uncat}}$$

Uncatalyzed RNA phosphodiester cleavage at neutral pH is extremely slow, with a half-life on the order of years for an unstructured linkage (the half-life of an RNA phosphodiester at pH 7 and 25 °C has been estimated in the range of thousands of years for some linkages, although it depends on sequence and conditions). Fast self-cleaving ribozymes can reach rate constants on the order of seconds⁻¹ to minutes⁻¹ in the presence of Mg²⁺, giving rate enhancements that are often reported in the range of $10^{5}$ to $10^{6}$ fold or more for small ribozymes relative to the uncatalyzed reaction. These figures depend on how the uncatalyzed reference rate is defined and measured, so they should be treated as order-of-magnitude comparisons.

Protein enzymes commonly achieve larger rate enhancements and higher turnover. For comparison, RNase A (a protein) cleaves RNA with a much larger rate enhancement than typical ribozymes. [Inference] Part of the difference in catalytic proficiency between ribozymes and protein enzymes is commonly attributed to the limited chemical diversity of the four RNA nucleobases compared with the twenty amino acids, but this explanation is a general interpretation and is not established for every case.

#### Comparison of Ribozymes and Protein Enzymes

| Property | Ribozymes | Protein enzymes |
| --- | --- | --- |
| Building blocks | 4 nucleotides | 20 amino acids |
| Chemical diversity of side chains | Limited (nucleobases, 2′-OH, backbone phosphate) | High (acidic, basic, polar, nonpolar, thiol, aromatic) |
| Typical catalytic rate enhancement | Moderate (small ribozymes) | Often higher |
| Dependence on metal ions | Strong (Mg²⁺ especially) | Variable; often present but not universal |
| Reaction types in nature | Mostly phosphoryl transfer and peptide bond formation | Very broad |
| Typical turnover | Often single-turnover (self-cleaving) | Multiple-turnover |
| Can store genetic information | Yes | No |

### Ribozymes and the RNA World Hypothesis

The **RNA world hypothesis** proposes that early life used RNA both to store genetic information and to catalyze reactions, before DNA and proteins took over those roles. Ribozymes provide the key supporting argument, because RNA is the only known molecule that can both carry heritable sequence information and catalyze reactions.

Evidence cited in support:

- **Catalysis by RNA.** Natural ribozymes exist and function in core processes (translation, splicing, tRNA processing).
- **The ribosome as a ribozyme.** The ribosome's active site is RNA, which is consistent with an RNA-based ancestor of translation.
- **Nucleotide cofactors.** Many coenzymes (ATP, NAD⁺, FAD, coenzyme A) contain a ribonucleotide moiety, which is consistent with, but does not prove, an earlier role for RNA catalysis.
- **Ribonucleotide precursors of deoxyribonucleotides.** DNA building blocks are made from RNA building blocks by ribonucleotide reductase, which is consistent with RNA preceding DNA.
- **In vitro evolution.** Laboratory selection has produced ribozymes that catalyze a wide range of reactions.

Challenges include the difficulty of the prebiotic synthesis and survival of long RNA molecules, the instability of RNA, and the need for a ribozyme that can copy itself efficiently. The hypothesis is a framework, and aspects of it remain unresolved. Its details are an open research topic, not settled fact.

#### RNA Polymerase Ribozymes

A central test of the RNA world idea is whether RNA can catalyze its own replication. *In vitro* evolved ribozymes can extend an RNA primer on an RNA template using nucleoside triphosphates. Early versions added only a limited number of nucleotides. Subsequent versions, derived from class I ligase ribozymes, have been reported to copy longer templates, including templates containing sequences related to their own parts, although complete self-replication of a ribozyme polymerase from nucleotide building blocks has not been shown. The details of the most recent systems are best checked in the current literature.

### In Vitro Evolution (SELEX for Catalytic RNA)

Ribozymes with new activities can be isolated by **in vitro selection**:

```mermaid
flowchart TD
    A["Synthesize large random-sequence DNA library"] --> B["Transcribe DNA into RNA pool"]
    B --> C["Apply selection pressure: catalysis tags active RNAs"]
    C --> D["Isolate tagged RNAs"]
    D --> E["Reverse transcribe RNA into DNA"]
    E --> F["Amplify by PCR, optionally with mutagenesis"]
    F --> G["Repeat for multiple rounds"]
    G --> B
    G --> H["Clone and sequence enriched variants"]
    H --> I["Characterize kinetics of individual ribozymes"]
```

The cycle links genotype to phenotype because the same RNA molecule both carries the sequence and performs the reaction. Selection pressure can be increased across rounds (shorter reaction time, lower substrate concentration) to enrich for faster catalysts. This approach has produced ribozymes that catalyze, among other reactions, RNA ligation, RNA cleavage, aminoacylation, carbon–carbon bond formation (Diels–Alder), and nucleotide synthesis-related reactions.

**Related approach: deoxyribozymes.** The same method has produced catalytic DNA molecules (DNAzymes or deoxyribozymes), for example the 10-23 and 8-17 RNA-cleaving DNAzymes. No natural DNAzymes are known.

### Secondary Structure Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="Schematic of a hammerhead ribozyme with three helices meeting at a conserved core">
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Hammerhead Ribozyme Secondary Structure, Schematic (svg_diagram)</text>
<circle cx="320" cy="190" r="32" fill="#fdecea" stroke="#b3261e" stroke-width="2" />
<text x="320" y="186" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Conserved</text>
<text x="320" y="202" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">core</text>
<line x1="298" y1="168" x2="190" y2="90" stroke="#1a56b0" stroke-width="6" />
<line x1="304" y1="162" x2="196" y2="84" stroke="#1a56b0" stroke-width="6" />
<ellipse cx="170" cy="72" rx="34" ry="20" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="170" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Loop</text>
<text x="228" y="150" font-family="sans-serif" font-size="13" fill="#111111">Helix I</text>
<line x1="342" y1="168" x2="450" y2="90" stroke="#1a56b0" stroke-width="6" />
<line x1="336" y1="162" x2="444" y2="84" stroke="#1a56b0" stroke-width="6" />
<ellipse cx="470" cy="72" rx="34" ry="20" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="470" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Loop</text>
<text x="392" y="150" font-family="sans-serif" font-size="13" fill="#111111">Helix II</text>
<line x1="314" y1="222" x2="314" y2="300" stroke="#1a56b0" stroke-width="6" />
<line x1="326" y1="222" x2="326" y2="300" stroke="#1a56b0" stroke-width="6" />
<ellipse cx="320" cy="318" rx="34" ry="20" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="320" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Stem loop</text>
<text x="345" y="268" font-family="sans-serif" font-size="13" fill="#111111">Helix III</text>
<text x="80" y="200" font-family="sans-serif" font-size="12" fill="#111111">Cleavage site next to</text>
<text x="80" y="216" font-family="sans-serif" font-size="12" fill="#111111">conserved NUX triplet</text>
<line x1="215" y1="206" x2="288" y2="196" stroke="#555555" stroke-width="1.5" stroke-dasharray="4,4" />
</svg>

**Note on the diagram.** The drawing is schematic. It shows the three-helix topology, not exact nucleotide positions or lengths.

### Applications

**Research tools.**

- ***Trans*-cleaving ribozymes** can be designed to cleave a chosen target RNA by making the substrate-binding arms complementary to the target sequence. This was explored as a way to knock down gene expression.
- **Riboswitch-ribozyme devices.** Ligand-sensing aptamer domains can be coupled to self-cleaving ribozymes (such as the hammerhead) to make synthetic gene-regulatory elements that respond to small molecules.
- **Directed evolution platforms.** Ribozymes serve as model systems for studying the evolution of catalysts and the relationship between sequence and function.

**Therapeutic exploration.** Ribozymes were investigated as candidates for treating viral infections and cancer. The challenges include delivery into cells, stability against nucleases, and achieving sufficient activity *in vivo*. Chemical modification of the RNA (for example 2′-modified sugars) increases stability but can reduce activity. [Unverified] As of my knowledge, no ribozyme-based drug has become a widely used clinical therapy, and the status of any individual candidate should be checked against current sources.

**Diagnostics and biosensors.** Ribozymes and DNAzymes can be engineered to produce a signal, for example by cleaving a fluorophore–quencher-labeled substrate, in response to a target analyte.

**Biotechnology.** Self-cleaving ribozymes are used to generate defined 5′ or 3′ ends on transcripts made by *in vitro* transcription.

### Experimental Methods

- **Cleavage assay with radiolabeled or fluorescent RNA.** The substrate is labeled at one end, incubated with ribozyme and Mg²⁺, and products are resolved by denaturing polyacrylamide gel electrophoresis. The fraction cleaved is quantified over time to obtain $k_{obs}$.
- **Mg²⁺ and pH titrations.** Measuring $k_{obs}$ across Mg²⁺ concentrations or pH values reveals metal-ion and ionization contributions.
- **Site-directed mutagenesis and nucleotide analog interference.** Replacing a nucleotide, or substituting a group such as the 2′-OH with 2′-H or 2′-OMe, tests whether that group participates in catalysis.
- **Phosphorothioate substitution and metal rescue.** Replacing a non-bridging oxygen with sulfur, then testing whether adding a thiophilic metal ion (for example Mn²⁺ or Cd²⁺) restores activity, indicates direct metal coordination at that position.
- **Chemical and enzymatic probing.** SHAPE (selective 2′-hydroxyl acylation analyzed by primer extension), in-line probing, and nuclease protection map RNA secondary and tertiary structure.
- **Structure determination.** X-ray crystallography and cryo-electron microscopy provide atomic-level views of ribozyme folds and active sites.
- **Single-molecule fluorescence (smFRET).** Tracks folding and conformational dynamics of individual ribozyme molecules.

### Common Misconceptions

- **"Ribozymes are just a curiosity."** They catalyze reactions at the center of translation (the ribosome), tRNA processing (RNase P), and splicing, so they are central to cell biology.
- **"Ribozymes are not real enzymes because many act only once."** Self-cleaving ribozymes are single-turnover as found in nature, but they can be redesigned into *trans*-acting multiple-turnover forms, and RNase P and the ribosome are true multiple-turnover catalysts.
- **"All catalytic RNAs work without any protein."** The ribosome, RNase P, and the spliceosome function in cells as ribonucleoprotein complexes. The RNA is catalytic, and the proteins help fold and assemble the complex.
- **"Metal ions are merely spectators."** They may play essential structural and catalytic roles.
- **"The RNA world hypothesis is proven."** It is a hypothesis supported by several lines of evidence and facing open problems.

### Checkpoints

**Checkpoint 1.** Why does the 2′-OH group allow RNA to self-cleave while DNA is far more resistant?

*Answer:* The 2′-OH can act as an internal nucleophile and attack the adjacent phosphorus to form a 2′,3′-cyclic phosphate. DNA lacks the 2′-OH, so it has no equivalent internal nucleophile.

**Checkpoint 2.** A self-cleaving ribozyme has $k_{obs} = 0.2\ \text{min}^{-1}$. What is its half-time, and what fraction is cleaved after 10 minutes?

*Answer:* $t_{1/2} = 0.693/0.2 \approx 3.5$ min. Fraction cleaved $= 1 - e^{-0.2\times 10} = 1 - e^{-2} \approx 0.86$.

**Checkpoint 3.** What are the two main differences between the first step of group I and group II intron splicing?

*Answer:* Group I uses the 3′-OH of an external guanosine as the nucleophile and yields a linear intron. Group II uses the 2′-OH of an internal adenosine and yields a lariat intron.

**Checkpoint 4.** What evidence indicates that the ribosome is a ribozyme?

*Answer:* High-resolution structures of the large subunit show that the peptidyl transferase center consists of rRNA, with no protein side chains close enough to the reaction site to take part directly in peptide bond formation.

**Checkpoint 5.** Why is product release often rate-limiting for *trans*-cleaving hammerhead ribozymes, and what trade-off does this create?

*Answer:* After cleavage, the two products remain base-paired to the ribozyme arms, and their dissociation is slow. Shortening the arms speeds release but weakens substrate binding, so arm length is a compromise between binding and turnover.

**Checkpoint 6.** Why do ribozyme reaction rates generally depend on Mg²⁺ concentration?

*Answer:* Mg²⁺ neutralizes the repulsion between phosphate groups so the RNA can fold, and it can also participate directly in catalysis, for example through a coordinated water molecule or by stabilizing the transition state.

### Summary Table

| Ribozyme | Reaction | Product signature | Turnover (typical) | Notable feature |
| --- | --- | --- | --- | --- |
| Hammerhead | Self-cleavage (2′-OH attack) | 2′,3′-cyclic phosphate and 5′-OH | Single (natural), multiple (trans-engineered) | Smallest, three-helix junction |
| HDV | Self-cleavage | 2′,3′-cyclic phosphate and 5′-OH | Single | Double pseudoknot, very fast |
| Hairpin | Self-cleavage and ligation | 2′,3′-cyclic phosphate and 5′-OH | Single or multiple | Two docked internal loops |
| glmS | Self-cleavage | 2′,3′-cyclic phosphate and 5′-OH | Single | Riboswitch with coenzyme GlcN6P |
| Group I intron | Two-step transesterification | Linear intron, ligated exons | Single (natural) | External guanosine nucleophile |
| Group II intron | Two-step transesterification | Lariat intron, ligated exons | Single or multiple | Related to spliceosome |
| RNase P | tRNA 5′ leader cleavage | 5′-phosphate and 3′-OH | Multiple | Ribonucleoprotein |
| Ribosome (PTC) | Peptide bond formation | Peptidyl-tRNA extended by one residue | Multiple | rRNA active site |
| Spliceosome (U2/U6) | Pre-mRNA splicing | Lariat intron, ligated exons | Multiple (assembled each round) | Two-metal-ion catalytic core |

### Key Points

- Ribozymes are catalytic RNAs. Their discovery showed that proteins are not the only biological catalysts.
- Natural ribozymes mainly catalyze phosphoryl transfer (transesterification and hydrolysis) and peptide bond formation.
- The 2′-OH, nucleobases, and divalent metal ions (particularly Mg²⁺) supply the chemical groups used in catalysis.
- Small self-cleaving ribozymes use in-line attack, general acid–base catalysis, and electrostatic stabilization.
- Large ribozymes (group I and II introns, RNase P, spliceosome, ribosome) are central to splicing, RNA processing, and translation.
- Kinetics are analyzed as single-turnover ($k_{obs}$) or multiple-turnover (Michaelis–Menten) systems.
- Ribozymes support the RNA world hypothesis, which remains a framework with unresolved questions.
- In vitro evolution, structural biology, and mechanistic enzymology continue to expand knowledge of RNA catalysis.

### Related Topics

- RNA structure and folding (tertiary motifs, riboswitches)
- RNA splicing (spliceosome assembly and alternative splicing)
- Ribosome structure and translation mechanism
- tRNA processing and RNase P
- RNA world hypothesis and origin of life
- In vitro selection and directed evolution (SELEX)
- Deoxyribozymes and aptamers
- Catalytic strategies of enzymes: acid–base catalysis and metal-ion catalysis
- Riboswitches and gene regulation