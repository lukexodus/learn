## Splicing and the Spliceosome


### Overview

**Pre-mRNA splicing** is the nuclear process that removes non-coding **introns** from a precursor messenger RNA (pre-mRNA) and joins the retained **exons** into a continuous mature message. A pre-mRNA is the primary transcript made by RNA polymerase II, co-transcriptionally modified with a 5′ m7G cap and later a 3′ poly(A) tail. In metazoans, splicing is catalyzed by the **spliceosome**, a dynamic ribonucleoprotein (RNP) machine built from five small nuclear RNAs (snRNAs) and well over a hundred associated proteins.

**Key Points**

- Introns were discovered in 1977 by the groups of Phillip Sharp and Richard Roberts, who found that adenovirus mRNA hybridized to its DNA template with looped-out, non-hybridizing regions. They shared the 1993 Nobel Prize in Physiology or Medicine.
- Splicing is chemically two sequential **transesterification** reactions, not hydrolysis. The number of phosphodiester bonds is conserved, so the reaction is close to energetically neutral.
- ATP is consumed not by the chemistry but by the **remodeling** (helicase/ATPase) steps that assemble, activate, proofread and disassemble the spliceosome.
- Spliceosome catalysis is RNA-based (a ribozyme-like active site formed by U2 and U6 snRNAs), with proteins, especially Prp8, acting as the scaffold.
- Reported estimates suggest roughly 95% of human multi-exon genes undergo alternative splicing, making splicing a major source of proteome diversity and a frequent site of disease mutation.

### Genomic Context of Introns and Exons

| Feature | Typical observation (approximate; varies by species and annotation) |
| --- | --- |
| Human exons per gene | On the order of 8–10 on average |
| Human exon length | Median roughly 120–150 nt |
| Human intron length | Median on the order of 1–2 kb; range from under 100 nt to over 1 Mb |
| Budding yeast (*S. cerevisiae*) | About 5% of genes (~280) contain introns, mostly a single short intron |
| Human minor-class introns | Roughly 700–800 introns (~0.3–0.4% of all introns) |

Introns are therefore usually much longer than exons in vertebrates. This asymmetry shapes how splice sites are recognized (see exon definition below).

### Classes of Introns and Splicing Mechanisms

| Class | Catalyst | Initiating nucleophile | Product intron form | Occurrence |
| --- | --- | --- | --- | --- |
| Group I | Self-splicing ribozyme | Exogenous guanosine 3′-OH | Linear | Bacteria, phage, organelles, some nuclear rRNA genes (e.g., *Tetrahymena*) |
| Group II | Self-splicing ribozyme (often with maturase) | Internal branch-point 2′-OH | Lariat | Bacteria, mitochondria, chloroplasts |
| Spliceosomal, major (U2-type) | Spliceosome (U1, U2, U4, U5, U6) | Internal branch-point 2′-OH | Lariat | Nearly all eukaryotic introns |
| Spliceosomal, minor (U12-type) | Minor spliceosome (U11, U12, U4atac, U6atac, U5) | Internal branch-point 2′-OH | Lariat | Small fraction of introns in many metazoans and plants |
| tRNA introns | Protein enzymes (endonuclease + ligase) | Not transesterification | Linear | Eukaryotic and archaeal pre-tRNAs |

Group II introns and the spliceosome share the lariat pathway, the two-step chemistry, and structural parallels between the group II intron domain V and the U6 snRNA internal stem-loop. A widely supported hypothesis holds that spliceosomal introns and snRNAs evolved from group II-like mobile elements [Inference].

### Chemistry of the Two Transesterification Steps

1. **Step 1 (branching):** The 2′-hydroxyl of a conserved **branch-point adenosine** within the intron attacks the phosphorus at the **5′ splice site (5′SS)**. This cleaves the 5′ exon from the intron and forms a **2′–5′ phosphodiester** bond. The products are a free 5′ exon with a 3′-OH and a **lariat intermediate** (intron joined to the 3′ exon).
2. **Step 2 (exon ligation):** The 3′-OH of the free 5′ exon attacks the phosphorus at the **3′ splice site (3′SS)**. This ligates the exons and releases the intron as a lariat.

The spliceosome active site uses a **two-metal-ion mechanism**: two Mg²⁺ ions, coordinated by non-bridging phosphate oxygens of U6 snRNA, stabilize the leaving groups and the transition state. Both steps are reversible in principle, and the spliceosome biases the reaction forward by remodeling and by releasing the products.

Because bond type is conserved, the thermodynamic change of each step is small:

$$\Delta G_{\text{step}} \approx 0$$

so progress through the pathway depends on ATP-driven conformational changes, not on the transesterifications themselves.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Two-Step Transesterification Mechanism (svg_diagram)</text>
<text x="40" y="92" fill="currentColor" font-weight="bold">Pre-mRNA</text>
<rect x="40" y="100" width="140" height="36" fill="#9ecbff" stroke="#1f4e8c" stroke-width="2" />
<text x="110" y="123" text-anchor="middle" fill="#000">5′ Exon</text>
<line x1="180" y1="118" x2="520" y2="118" stroke="currentColor" stroke-width="3" />
<rect x="520" y="100" width="140" height="36" fill="#ffd28a" stroke="#8c5a1f" stroke-width="2" />
<text x="590" y="123" text-anchor="middle" fill="#000">3′ Exon</text>
<circle cx="420" cy="118" r="7" fill="#e55" />
<path d="M420,110 C400,60 220,60 184,108" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="300" y="56" text-anchor="middle" fill="currentColor">2′-OH of branch A attacks the 5′SS phosphate</text>
<text x="180" y="158" text-anchor="middle" fill="currentColor">5′SS (GU)</text>
<text x="420" y="158" text-anchor="middle" fill="currentColor">Branch A</text>
<text x="520" y="158" text-anchor="middle" fill="currentColor">3′SS (AG)</text>
<line x1="340" y1="170" x2="340" y2="215" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="355" y="197" fill="currentColor">Step 1: branching</text>
<text x="40" y="232" fill="currentColor" font-weight="bold">Lariat intermediate + free 5′ exon</text>
<rect x="40" y="245" width="140" height="36" fill="#9ecbff" stroke="#1f4e8c" stroke-width="2" />
<text x="110" y="268" text-anchor="middle" fill="#000">5′ Exon</text>
<text x="110" y="302" text-anchor="middle" fill="currentColor">free 3′-OH</text>
<ellipse cx="290" cy="263" rx="85" ry="28" fill="none" stroke="currentColor" stroke-width="3" />
<text x="290" y="267" text-anchor="middle" fill="currentColor">Intron loop</text>
<circle cx="375" cy="263" r="7" fill="#e55" />
<line x1="375" y1="263" x2="520" y2="263" stroke="currentColor" stroke-width="3" />
<text x="447" y="252" text-anchor="middle" fill="currentColor">Intron tail</text>
<text x="375" y="310" text-anchor="middle" fill="currentColor">2′–5′ bond</text>
<rect x="520" y="245" width="140" height="36" fill="#ffd28a" stroke="#8c5a1f" stroke-width="2" />
<text x="590" y="268" text-anchor="middle" fill="#000">3′ Exon</text>
<line x1="340" y1="325" x2="340" y2="370" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="355" y="352" fill="currentColor">Step 2: exon ligation (3′-OH attacks 3′SS)</text>
<text x="40" y="388" fill="currentColor" font-weight="bold">Products</text>
<rect x="40" y="398" width="140" height="36" fill="#9ecbff" stroke="#1f4e8c" stroke-width="2" />
<text x="110" y="421" text-anchor="middle" fill="#000">Exon 1</text>
<rect x="180" y="398" width="140" height="36" fill="#ffd28a" stroke="#8c5a1f" stroke-width="2" />
<text x="250" y="421" text-anchor="middle" fill="#000">Exon 2</text>
<text x="180" y="456" text-anchor="middle" fill="currentColor">Mature mRNA (ligated exons)</text>
<ellipse cx="500" cy="416" rx="70" ry="22" fill="none" stroke="currentColor" stroke-width="3" />
<circle cx="570" cy="416" r="7" fill="#e55" />
<line x1="570" y1="416" x2="680" y2="416" stroke="currentColor" stroke-width="3" />
<text x="560" y="456" text-anchor="middle" fill="currentColor">Excised intron lariat</text>
</svg>

### Cis-Acting Sequence Elements

Splice sites are defined by short, degenerate consensus sequences. The spliceosome must find these among far more numerous decoy sequences, so additional flanking and regulatory elements contribute to specificity.

| Element | Human consensus (approximate) | Role |
| --- | --- | --- |
| 5′ splice site | `MAG│GURAGU` (M = A/C; R = A/G; │ = exon–intron boundary) | Base-pairs with U1 snRNA, then with U6 snRNA |
| Branch point | `YNYURAY` (the underlined-by-convention A is the 6th nucleotide) | Recognized by SF1, then U2 snRNA; the branch A is bulged out |
| Polypyrimidine tract | ~15–20 nt rich in U/C | Bound by U2AF2 (U2AF65) |
| 3′ splice site | `YAG│G` | AG recognized by U2AF1 (U2AF35) |

In *S. cerevisiae* the branch point is nearly invariant (`UACUAAC`), which makes yeast a convenient system for biochemical dissection. In humans, branch points are typically located some 18–40 nt upstream of the 3′SS, though exceptions exist.

**Minor-class (U12-type) introns** have different consensus elements. They have a 5′SS beginning `RUAUCCUU` and a branch point approximately `UCCUUAAC`, with a very short branch-to-3′SS spacing. Their terminal dinucleotides can be GU–AG or AU–AC, so intron class is defined by sequence context, not by terminal dinucleotides alone.

**Auxiliary regulatory elements:**

- **Exonic splicing enhancers (ESEs)** and **intronic splicing enhancers (ISEs)** recruit activators, notably SR proteins (SRSF1–SRSF12).
- **Exonic splicing silencers (ESSs)** and **intronic splicing silencers (ISSs)** recruit repressors, notably heterogeneous nuclear ribonucleoproteins (hnRNPs), such as hnRNP A1 and PTBP1.

Splice-site strength can be modeled as a position weight matrix log-odds score:

$$S = \sum_{i=1}^{L} \log_2 \frac{p_i(b_i)}{q(b_i)}$$

where $p_i(b_i)$ is the frequency of base $b_i$ at position $i$ among true splice sites, $q(b_i)$ is the background frequency, and $L$ is the motif length. Higher-order models, such as maximum entropy models (MaxEntScan), also capture dependencies between positions.

### The snRNPs and Their Biogenesis

Each **small nuclear ribonucleoprotein (snRNP)** consists of one snRNA plus a set of core and snRNP-specific proteins.

| snRNP | snRNA length (approx.) | Core ring | Principal function |
| --- | --- | --- | --- |
| U1 | ~164 nt | Sm | 5′ end base-pairs with the 5′SS during initial recognition |
| U2 | ~188 nt | Sm | Base-pairs with the branch point; forms catalytic helices with U6 |
| U4 | ~145 nt | Sm | Base-pairs with U6, holding it inactive until activation |
| U5 | ~116 nt | Sm | Aligns the exons near the catalytic core via a conserved loop |
| U6 | ~107 nt | LSm2–8 | Forms the catalytic core with U2; pairs with the 5′SS |

U4, U6 and U5 exist together as the **U4/U6.U5 tri-snRNP**, in which U4 and U6 are extensively base-paired. Key tri-snRNP proteins include **Prp8** (a ~280 kDa central scaffold that positions catalytic RNA elements), **Brr2/SNRNP200** (a helicase), **Snu114/EFTUD2** (a GTPase), Prp6, Prp3, Prp4 and Prp31.

**Biogenesis (U1, U2, U4, U5):**

1. Transcribed by RNA polymerase II and given an m7G cap.
2. Exported to the cytoplasm via PHAX and CRM1.
3. The **SMN complex** (SMN, Gemins 2–8) loads the heptameric **Sm ring** (SmB/B′, D1, D2, D3, E, F, G) onto the Sm site, a single-stranded, AU-rich motif (`RAU4–6GR`). Sm proteins carry symmetric dimethylarginine added by PRMT5.
4. TGS1 hypermethylates the cap to a 2,2,7-trimethylguanosine (TMG) cap.
5. Snurportin-1 and importin-β return the particle to the nucleus, where maturation continues in Cajal bodies.

**U6 biogenesis** differs: U6 is transcribed by RNA polymerase III, receives a γ-monomethyl phosphate 5′ cap (MePCE), a 3′ oligouridine tail bound by LSm2–8, and remains in the nucleus.

### The Spliceosome Assembly and Catalytic Cycle

The spliceosome is not a preformed enzyme. It assembles de novo on each intron, passes through a series of named complexes, and is disassembled after each round. Complex names below follow the yeast/human convention.

| Complex | Key events | Principal ATP-dependent factor (yeast / human) |
| --- | --- | --- |
| **E** (commitment) | U1 binds the 5′SS; SF1 binds the branch point; U2AF2 binds the polypyrimidine tract and U2AF1 the 3′SS AG | Largely ATP-independent (Sub2/DDX39B assists) |
| **A** (prespliceosome) | U2 snRNP (with SF3a/SF3b) displaces SF1 and base-pairs with the branch point, bulging out the branch A | Prp5 / DDX46 |
| **B** | U4/U6.U5 tri-snRNP joins | None |
| **Bact** (activated) | Brr2 unwinds U4/U6; U1 and U4 are lost; the Prp19-associated NineTeen Complex (NTC) joins; U6 pairs with the 5′SS and with U2, forming the active site | Brr2 / SNRNP200; Prp28 / DDX23 |
| **B*** | Catalytic core remodeled and positioned for step 1 | Prp2 / DHX16 |
| **C** | Step 1 completed: lariat intermediate and free 5′ exon | Prp16 / DHX38 acts at the next transition |
| **C*** | Active site rearranged; step-2 factors (Slu7, Prp18) position the 3′SS | Prp16 / DHX38 |
| **P** (post-catalytic) | Step 2 completed: exons ligated; mRNA still bound | Prp22 / DHX8 releases the mRNA |
| **ILS** (intron lariat spliceosome) | Excised lariat held by remaining snRNPs | Prp43 / DHX15 disassembles |

The eight DExD/H-box RNA-dependent ATPases that drive the cycle are Prp5, Sub2, Prp28, Brr2, Prp2, Prp16, Prp22 and Prp43. Snu114 is a GTPase that also regulates Brr2 activity.

```mermaid
flowchart TD
    E["E complex<br/>U1 on 5′SS; SF1 on branch point; U2AF2/U2AF1 on PPT and 3′SS"]
    A["A complex (prespliceosome)<br/>U2 snRNP replaces SF1; branch A bulged"]
    B["B complex<br/>U4/U6.U5 tri-snRNP joined"]
    Bact["Bact complex<br/>U4/U6 unwound; U1 and U4 released; NTC joined; active site formed"]
    Bstar["B* complex<br/>Catalytic core positioned for step 1"]
    C["C complex<br/>Lariat intermediate + free 5′ exon"]
    Cstar["C* complex<br/>Active site remodeled; 3′SS positioned"]
    P["P complex<br/>Exons ligated; mRNA bound"]
    ILS["ILS complex<br/>Intron lariat bound to U2, U5, U6, NTC"]
    R["Recycling<br/>snRNPs reassembled for next intron"]
    E -->|"Prp5 / ATP"| A
    A -->|"tri-snRNP recruitment"| B
    B -->|"Brr2 + Prp28 / ATP"| Bact
    Bact -->|"Prp2 / ATP"| Bstar
    Bstar -->|"Step 1 transesterification"| C
    C -->|"Prp16 / ATP"| Cstar
    Cstar -->|"Step 2 transesterification"| P
    P -->|"Prp22 / ATP"| ILS
    ILS -->|"Prp43 / ATP"| R
    R -->|"new intron"| E
```

#### Structural Insights

Cryo-electron microscopy structures of yeast and human spliceosomes (from the laboratories of Nagai, Shi, Lührmann, Yan and others, beginning in 2015) revealed the following.

- The catalytic core is an RNA structure: the **U6 internal stem-loop** and the **U2–U6 helix I** coordinate the two catalytic Mg²⁺ ions. An **AGC triad** in U6 pairs with U2 to build the core.
- **Prp8** wraps the active site and contains domains homologous to a reverse transcriptase, an RNase H, and an endonuclease. This parallels group II intron-encoded proteins.
- The **5′SS** is first held by U1, then handed to U6 (via the `ACAGAGA` box) after Prp28 displaces U1.
- The same active site is used for both steps. Between steps, the substrates are repositioned by Prp16-mediated remodeling instead of by building a new active site.

#### Fidelity and Proofreading

Several ATPases act as **kinetic proofreaders**. Prp5, Prp28, Prp16 and Prp22 can reject suboptimal substrates by promoting discard pathways, in which Prp43 disassembles stalled complexes. This lets the spliceosome tolerate degenerate consensus sequences while still discriminating against many incorrect sites. Fidelity is imperfect, and aberrant spliced products are further limited by quality-control pathways such as nonsense-mediated decay.

### Exon Definition versus Intron Definition

- **Intron definition:** In organisms with short introns (such as yeast and some lower eukaryotes, with introns under about 250 nt), the spliceosome assembles across the intron, pairing the 5′SS and 3′SS of the same intron.
- **Exon definition:** In vertebrates, where exons are short and introns long, early components assemble across the exon. U1 snRNP at the downstream 5′SS interacts with U2AF and U2 snRNP at the upstream 3′SS, and SR proteins bridge these interactions. The exon-spanning interactions are later converted into cross-intron interactions that allow catalysis.

Extremely long introns may be removed in stages by **recursive splicing**, in which internal sites in the intron are used to remove it in segments (well characterized in *Drosophila*, with evidence in vertebrates).

### Alternative Splicing

Alternative splicing allows one gene to produce multiple mRNAs and proteins.

| Pattern | Description |
| --- | --- |
| Cassette exon (exon skipping) | An exon is included or skipped; commonly the most frequent pattern in mammals |
| Alternative 5′SS | A different donor site within the same exon shifts the exon boundary |
| Alternative 3′SS | A different acceptor site shifts the exon boundary |
| Mutually exclusive exons | One of two or more exons is included, never both |
| Intron retention | An intron remains in the mature transcript; relatively more prominent in plants and fungi |
| Alternative first/last exon | Often coupled to alternative promoter or polyadenylation choice |

Splicing outcome depends on the combinatorial action of regulators.

- **SR proteins** (RS domain plus RNA recognition motifs) typically promote inclusion when bound to exonic enhancers.
- **hnRNPs** frequently promote skipping when bound to silencers.
- **Tissue-specific regulators** include RBFOX (neurons, muscle, heart), NOVA (neurons), MBNL and CELF (muscle, heart), and PTBP1/PTBP2.
- Regulator effects are **position-dependent**: the same factor can enhance or silence depending on whether it binds upstream, within, or downstream of the target exon.

**Coupling to transcription:** Spliceosome assembly begins co-transcriptionally. The RNA polymerase II C-terminal domain recruits splicing factors, and elongation rate can influence which splice sites are available (kinetic coupling). Histone marks such as H3K36me3 can also influence splicing outcome. The direction of the effect is context-dependent, though slower elongation commonly favors inclusion of weak exons [Inference].

**Example**

*Drosophila* **Dscam** contains four clusters of mutually exclusive exons with 12, 48, 33 and 2 alternatives. The number of possible isoforms is:

$$12 \times 48 \times 33 \times 2 = 38{,}016$$

This large isoform repertoire contributes to neuronal self-recognition. Other classic examples include sex determination in *Drosophila* (the splicing cascade of Sxl, tra and dsx), the *FAS* exon 6 switch between membrane-bound and soluble receptor, and *MAPT* (tau) exon 10, which controls the ratio of 3-repeat to 4-repeat tau isoforms.

### Splicing Consequences for mRNA Fate

- **Exon junction complex (EJC):** The spliceosome deposits the EJC (core: eIF4A3, MAGOH, RBM8A/Y14, with CASC3) approximately 20–24 nt upstream of each exon–exon junction. The EJC influences mRNA export, translation and surveillance.
- **Nonsense-mediated decay (NMD):** A premature termination codon located more than roughly 50–55 nt upstream of the final exon–exon junction typically triggers NMD in mammals. Alternative splicing that introduces such a codon can serve as a regulatory switch (sometimes called regulated unproductive splicing and translation).
- **Export and translation:** Spliced mRNAs generally recruit export factors (such as the TREX complex) more efficiently and are often translated more efficiently than comparable intronless transcripts, though the magnitude varies by transcript.

### Related Splicing Reactions

- **Trans-splicing:** A short spliced-leader (SL) RNA exon (roughly 22 nt in nematodes, roughly 39 nt in trypanosomes) is joined to the 5′ end of separate mRNAs. The mechanism uses the spliceosome but produces a Y-shaped branched intron instead of a lariat. In *C. elegans*, a substantial fraction of genes (on the order of 70%) is trans-spliced, often in operons.
- **Self-splicing group I introns:** An exogenous guanosine acts as the nucleophile (no lariat). The *Tetrahymena* rRNA intron provided the first demonstration of RNA catalysis (Cech and Altman, Nobel Prize in Chemistry 1989).
- **Group II introns:** Lariat-forming ribozymes; they are also mobile elements that can retrohome through target-primed reverse transcription.
- **tRNA splicing:** A tRNA splicing endonuclease complex (TSEN) cleaves the intron, and RTCB ligase (in animals) joins the exon halves. This pathway is protein-catalyzed.
- **Unconventional splicing in the unfolded protein response:** IRE1 endonuclease excises a 26-nt intron from *XBP1* mRNA in mammals, and RTCB ligates the cut ends. This is independent of the spliceosome.

### Splicing and Disease

Estimates of the fraction of disease-causing point mutations that affect splicing vary widely by study and method (commonly cited ranges extend from about 15% to well over 30%) [Unverified for any single figure]. Mechanisms include mutation of splice sites, creation of cryptic splice sites, disruption of enhancers or silencers, and mutation of splicing factors themselves.

| Disease | Splicing mechanism |
| --- | --- |
| Spinal muscular atrophy (SMA) | *SMN1* is lost; *SMN2* carries a C→T change in exon 7 (c.840C>T) that causes frequent exon 7 skipping and a truncated, unstable protein. The molecular basis (loss of an enhancer versus gain of a silencer) remains debated |
| β-thalassemia | Mutations such as HBB IVS1-110 (G>A) create a cryptic 3′SS, producing aberrant mRNA |
| Duchenne muscular dystrophy | Deletions disrupt the reading frame of *DMD*; skipping flanking exons can restore it |
| Retinitis pigmentosa | Dominant mutations in ubiquitous tri-snRNP genes (*PRPF8*, *PRPF31*, *PRPF3*) paradoxically cause retina-specific disease |
| Myotonic dystrophy | Expanded CUG repeats sequester MBNL1, causing a shift to fetal splicing patterns |
| Frontotemporal dementia (FTDP-17) | *MAPT* mutations alter exon 10 inclusion, shifting the 3R:4R tau ratio |
| Myelodysplastic syndromes and leukemias | Recurrent mutations in *SF3B1* (hotspot K700E), *U2AF1* (S34F), *SRSF2* (P95) and *ZRSR2*; *SF3B1* mutations commonly cause use of cryptic 3′SS roughly 10–30 nt upstream of the canonical site |

#### Splicing-Targeted Therapeutics

| Approach | Example | Mechanism |
| --- | --- | --- |
| Antisense oligonucleotide (ASO) | Nusinersen (SMA) | Blocks the intronic silencer ISS-N1 in *SMN2* intron 7, promoting exon 7 inclusion |
| Small-molecule splicing modifier | Risdiplam (SMA) | Stabilizes U1 snRNP interaction at the *SMN2* exon 7 5′SS |
| Exon-skipping ASO | Eteplirsen (exon 51), golodirsen and viltolarsen (exon 53), casimersen (exon 45) | Restore the *DMD* reading frame |
| SF3b inhibitors | Pladienolide B, spliceostatin A, E7107, H3B-8800 | Bind SF3B1 and perturb branch-point recognition; studied as anticancer agents (clinical development has been limited by toxicity in some compounds) |

### Experimental Approaches

- **In vitro splicing assay:** A radiolabeled or fluorescent pre-mRNA substrate is incubated in HeLa nuclear extract with ATP, creatine phosphate and Mg²⁺, then resolved on a denaturing polyacrylamide gel. Lariat species migrate anomalously (slower than a linear RNA of equal length), and treatment with the debranching enzyme DBR1 converts them to linear forms, confirming the 2′–5′ branch.
- **Minigene reporter assays:** A genomic fragment containing the exon and flanking introns is transfected into cells, and RNA is analyzed by RT-PCR to quantify inclusion versus skipping.
- **RNA-seq and junction analysis:** Reads spanning exon–exon junctions are counted by aligners (such as STAR) and splicing-analysis tools (such as rMATS, MAJIQ, LeafCutter).
- **CLIP-seq:** Cross-linking and immunoprecipitation maps in vivo binding sites of splicing regulators.
- **Computational prediction:** Deep-learning models such as SpliceAI predict variant effects on splicing by scoring gain or loss of splice sites.

**Expected pattern in an in vitro splicing time course** (denaturing gel; relative mobility varies with the substrate):

| Species | Appearance |
| --- | --- |
| Pre-mRNA | Present at time zero; declines over time |
| Free 5′ exon | Appears after step 1 |
| Lariat–3′ exon intermediate | Appears after step 1; transient |
| Mature mRNA (ligated exons) | Appears after step 2 |
| Excised lariat intron | Appears after step 2 |

A 5′SS mutation (GU→GG) or branch-point mutation (A→G) typically blocks or severely impairs step 1, causing accumulation of pre-mRNA; mutation of the 3′SS AG typically permits step 1 but blocks step 2.

#### Quantifying Alternative Splicing: Percent Spliced In (PSI)

For a cassette exon, the PSI value estimates the fraction of transcripts that include the exon. With length normalization:

$$\Psi = \frac{I/\ell_I}{I/\ell_I + S/\ell_S}$$

where $I$ is the count of reads supporting the inclusion isoform, $S$ is the count supporting the skipped isoform, and $\ell_I$ and $\ell_S$ are the numbers of distinct junction positions that can generate informative reads for each isoform (commonly 2 and 1 for a cassette exon). The change between conditions is:

$$\Delta\Psi = \Psi_{\text{condition B}} - \Psi_{\text{condition A}}$$

### Practical Examples

**Example**

The following Python script walks through a toy pre-mRNA. It validates the GU…AG boundaries, locates a branch-point motif, measures polypyrimidine-tract purity, computes lariat geometry, removes the intron, and shows why splicing preserves the correct reading frame. The sequence is hypothetical and simplified, and real splice-site recognition is probabilistic and context-dependent.

```python
import re

exon1  = "AUGGCCAAG"
intron = "GUAAGUAUCUACUAACCUUUUCUUUCCUUUAG"
exon2  = "GAUCCUUGA"
pre_mrna = exon1 + intron + exon2

start, end = len(exon1), len(exon1) + len(intron)   # half-open span [start, end)

# 1. Validate canonical GU...AG boundaries
assert intron[:2] == "GU" and intron[-2:] == "AG", "non-canonical boundaries"

# 2. Locate a human-style branch-point motif YNYURAY
bp_match = re.search(r"[CU][ACGU][CU]U[AG]A[CU]", intron)
bp_index = bp_match.start() + 5        # the A at motif offset 5

# 3. Polypyrimidine tract between branch point and 3'SS
ppt = intron[bp_match.end():-2]
ppt_purity = sum(nt in "CU" for nt in ppt) / len(ppt)

# 4. Lariat geometry: intron 5' end joins the branch A via a 2'-5' bond
loop, tail = intron[:bp_index + 1], intron[bp_index + 1:]

# 5. Remove the intron to obtain mature mRNA
mrna = pre_mrna[:start] + pre_mrna[end:]

def first_stop(seq):
    for i in range(0, len(seq) - 2, 3):
        if seq[i:i + 3] in ("UAA", "UAG", "UGA"):
            return i, seq[i:i + 3]
    return None

rows = [
    ("Pre-mRNA length", f"{len(pre_mrna)} nt"),
    ("Intron span (0-based)", f"[{start}, {end}) = {len(intron)} nt"),
    ("Boundary dinucleotides", f"{intron[:2]}...{intron[-2:]}"),
    ("Branch point motif", f"{bp_match.group()} (branch A at intron index {bp_index})"),
    ("Polypyrimidine purity", f"{ppt_purity:.2f} ({len(ppt)} nt)"),
    ("Lariat loop / tail", f"{len(loop)} nt / {len(tail)} nt"),
    ("Mature mRNA", f"{mrna} ({len(mrna)} nt)"),
    ("First stop (unspliced)", "nt {} ({})".format(*first_stop(pre_mrna))),
    ("First stop (spliced)", "nt {} ({})".format(*first_stop(mrna))),
]
for label, value in rows:
    print(f"{label:<30}: {value}")
```

**Output**



```
Pre-mRNA length               : 50 nt
Intron span (0-based)         : [9, 41) = 32 nt
Boundary dinucleotides        : GU...AG
Branch point motif            : UACUAAC (branch A at intron index 14)
Polypyrimidine purity         : 1.00 (14 nt)
Lariat loop / tail            : 15 nt / 17 nt
Mature mRNA                   : AUGGCCAAGGAUCCUUGA (18 nt)
First stop (unspliced)        : nt 21 (UAA)
First stop (spliced)          : nt 15 (UGA)
```

The spliced message reads AUG GCC AAG GAU CCU UGA (Met–Ala–Lys–Asp–Pro–stop). The unspliced sequence reads through the intron and terminates prematurely after seven sense codons, which illustrates why intron removal must be precise to the nucleotide.

**Example**

The following script computes length-normalized PSI for hypothetical RNA-seq junction counts in two conditions.

```python
def psi(inc_reads, skip_reads, inc_len=2, skip_len=1):
    inc_norm = inc_reads / inc_len
    skip_norm = skip_reads / skip_len
    return inc_norm / (inc_norm + skip_norm)

# Hypothetical (inclusion reads, skipping reads) per sample
samples = {"control": (120, 30), "mutant": (60, 90)}
psi_values = {name: psi(i, s) for name, (i, s) in samples.items()}

for name, value in psi_values.items():
    print(f"{name}: PSI = {value:.3f}")
print(f"dPSI = {psi_values['mutant'] - psi_values['control']:.3f}")
```

**Output**



```
control: PSI = 0.667
mutant: PSI = 0.250
dPSI = -0.417
```

In this hypothetical dataset, the mutant condition shows markedly increased exon skipping. Real analyses additionally require replicates, count-based statistical models, and filtering for low-coverage junctions. Tool behavior and default parameters vary by software version.

### Common Misconceptions and Caveats

**Key Points**

- The spliceosome is not a stable enzyme complex. Its components assemble on each intron and are recycled afterward.
- "GU–AG" is not a sufficient rule. Many GU…AG pairs in a pre-mRNA are never used, and context (branch point, polypyrimidine tract, enhancers, silencers, RNA structure, chromatin and elongation rate) determines which are selected.
- Splicing efficiency and site choice vary by cell type, transcript and conditions, so quantitative claims should be treated as approximate.
- Numbers such as exon counts, intron lengths, minor-intron counts and proportions of alternatively spliced genes depend on annotation version and detection method.

### Conclusion

Splicing converts pre-mRNA into mature mRNA through two transesterification reactions executed by the spliceosome, an RNA-centered machine that assembles stepwise on each intron under the control of eight ATP-dependent remodeling factors. Sequence elements at the splice sites, branch point and polypyrimidine tract, together with enhancer- and silencer-binding regulators, determine splice-site choice, and alternative splicing multiplies the coding capacity of the genome. Defects in splice sites, regulators or core spliceosome components underlie many inherited and acquired diseases, and splicing is now a validated therapeutic target.

**Related Topics**

- 5′ capping and 3′ cleavage/polyadenylation, and their coupling to splicing
- Exon junction complex and nonsense-mediated mRNA decay
- SR proteins, hnRNPs and the splicing code
- Alternative splicing regulation in development and tissue identity
- Minor (U12-type) spliceosome
- Group I and group II self-splicing introns and ribozyme catalysis
- tRNA splicing and unconventional XBP1 splicing
- Spliceosome cryo-EM structural biology
- Splice-altering variants and clinical interpretation (SpliceAI, MaxEntScan)
- Antisense oligonucleotide and small-molecule splicing therapeutics
- mRNA export (TREX) and nuclear speckles
- Circular RNAs and back-splicing