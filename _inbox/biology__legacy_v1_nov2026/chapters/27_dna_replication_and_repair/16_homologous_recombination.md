## Homologous Recombination


### Overview

**Homologous recombination (HR)** is a conserved process in which two DNA molecules with extensive sequence similarity exchange or copy genetic information. It serves two broad purposes:

- **DNA repair and genome maintenance.** HR repairs double-strand breaks (DSBs), single-strand gaps, interstrand crosslinks and collapsed or stalled replication forks, using an intact homologous sequence as a template.
- **Generation of genetic diversity.** In meiosis, HR produces crossovers that physically link homologous chromosomes and shuffle alleles. In bacteria, HR integrates DNA acquired by transformation, conjugation or transduction.

Refresher on DNA double-strand breaks: a DSB is a severance of both strands of the helix. It is among the most cytotoxic lesions, because failure to repair it causes chromosome loss or rearrangement. Cells repair DSBs by several pathways, including non-homologous end joining, which ligates ends with little sequence information, and HR, which restores the lost sequence by copying from a homologous template.

The unifying logic of HR across all life forms is the same:

1. **Presynapsis.** The break is processed to create a 3′ single-stranded DNA (ssDNA) tail, which is coated by a recombinase to form a nucleoprotein filament.
2. **Synapsis.** The filament searches for homology, invades a homologous duplex and pairs with its complementary strand, forming a displacement loop (D-loop).
3. **Postsynapsis.** DNA synthesis extends the invading end, and the intermediates are resolved into final products, either crossover or non-crossover.

**Key Points**

- The central enzymes are **RecA** in bacteria, **RAD51** (and **DMC1** in meiosis) in eukaryotes, and **RadA** in archaea. They are members of the RecA/RAD51 family of ATP-dependent strand-exchange proteins.
- In somatic cells HR is restricted mainly to **S and G2** phases, when a sister chromatid is available as a template and CDK activity promotes DNA end resection.
- HR is generally **high fidelity** when it uses the sister chromatid, but it can be mutagenic or cause rearrangements when it uses repeats, homologous chromosomes or ectopic sequences.
- Multiple sub-pathways exist: synthesis-dependent strand annealing (SDSA), double Holliday junction (dHJ) dissolution or resolution, break-induced replication (BIR), and single-strand annealing (SSA, a RAD52-dependent variant that does not use a recombinase-driven invasion).
- Defects cause cancer predisposition (*BRCA1*, *BRCA2*, *PALB2*), Bloom, Werner and Rothmund-Thomson syndromes, Fanconi anemia and infertility. HR deficiency is therapeutically exploited with PARP inhibitors.

### Models of Homologous Recombination

Historical models explain how the field arrived at the current view.

| Model | Year | Key idea | Status |
| --- | --- | --- | --- |
| **Holliday model** | 1964 | Single-strand breaks in two homologs, strand exchange and a Holliday junction that undergoes branch migration and resolution | Foundational; accounts for heteroduplex DNA and crossover and non-crossover products |
| **Meselson-Radding model** | 1975 | A single-strand nick on one duplex initiates asymmetric strand invasion and heteroduplex formation | Refined version of Holliday model |
| **Double-strand break repair (DSBR) model (Szostak, Orr-Weaver, Rothstein, Stahl)** | 1983 | A DSB is resected, both 3′ tails invade the homolog, gap repair by DNA synthesis occurs, and a double Holliday junction forms | Widely accepted for meiotic recombination and crossover formation |
| **SDSA model** | 1990s | The invading strand is extended, displaced from the D-loop and re-anneals to the other end of the break | Predominant route for mitotic DSB repair, giving non-crossovers |

### Bacterial Homologous Recombination

#### The RecBCD Pathway in *E. coli*

The main route for DSB repair in *E. coli* uses the **RecBCD** complex.

- **RecBCD** is a helicase-nuclease that binds a DNA end, unwinds the duplex with two motor subunits (RecB, 3′→5′; RecD, 5′→3′) and degrades both strands.
- It encounters a regulatory sequence called **Chi** (crossover hotspot instigator, 5′-GCTGGTGG-3′). Recognition of Chi (while approaching from its 3′ side) alters the enzyme: the 3′→5′ nuclease activity on the strand ending in Chi is attenuated, and the 5′ strand is cut more often, leaving a **3′ ssDNA tail ending at Chi**.
- RecBCD loads **RecA** onto this tail.

#### Other Bacterial Pathways

- **RecFOR pathway.** Repairs single-stranded gaps (for example behind stalled replication forks). RecF, RecO and RecR load RecA onto SSB-coated gaps.
- **RecA filament.** RecA forms a right-handed helical filament on ssDNA with about three nucleotides per RecA monomer and a stretched DNA structure (rise of about 5 Å per base, compared with about 3.4 Å in B-DNA). The filament tests homology in the "triplet" fashion, and it catalyzes strand invasion and strand exchange, with ATP binding and hydrolysis driving filament dynamics.
- **RuvAB and RuvC.** **RuvA** binds the Holliday junction, **RuvB** is a hexameric ATPase motor driving branch migration, and **RuvC** is the resolvase that cleaves the junction at the consensus sequence 5′-(A/T)TT↓(G/C)-3′.
- **RecG** is an alternative junction-processing helicase.
- **RecA and the SOS response.** RecA filaments on ssDNA stimulate autocleavage of the LexA repressor, which induces SOS genes, including those for DNA repair and mutagenic translesion synthesis.

```mermaid
flowchart TD
    A["Double-strand break in E. coli"] --> B["RecBCD binds the end, unwinds and degrades DNA"]
    B --> C["Chi recognized: RecBCD stops degrading the 3' strand"]
    C --> D["RecBCD loads RecA onto 3' ssDNA tail"]
    D --> E["RecA nucleoprotein filament searches for homology"]
    E --> F["Strand invasion: D-loop with homologous duplex"]
    F --> G["DNA synthesis and Holliday junction formation"]
    G --> H["RuvAB migrates the junction"]
    H --> I["RuvC cleaves the junction"]
    I --> J["Ligation: crossover or non-crossover products"]
```

### Eukaryotic Homologous Recombination: Mitotic Repair

#### Step 1: Break Detection and Pathway Commitment

At a DSB the **MRE11-RAD50-NBS1 (MRN)** complex (MRX in yeast) and **Ku70/Ku80** bind the ends. The MRN complex activates the kinase **ATM**, which phosphorylates histone H2AX (γH2AX) and many other substrates. The balance between **53BP1-RIF1-shieldin**, which blocks resection and favors non-homologous end joining, and **BRCA1-CtIP**, which promotes resection and HR, controls pathway choice. CDK activity in S and G2 phosphorylates CtIP (and other factors), tying HR to cell-cycle phase.

#### Step 2: DNA End Resection

- **Short-range resection.** MRN with **CtIP** (Sae2 in yeast) cleaves the 5′ strand near the end and degrades toward the end with the 3′→5′ exonuclease activity of MRE11. This also removes Ku and protein adducts.
- **Long-range resection.** **EXO1** (5′→3′ exonuclease) or **DNA2** (nuclease-helicase) with **BLM** (Sgs1 in yeast) helicase extends resection over hundreds to thousands of nucleotides.
- **RPA coating.** **RPA** binds the 3′ ssDNA tail, removing secondary structure and protecting it. RPA also activates **ATR** signaling through ATRIP and TOPBP1.

#### Step 3: RAD51 Filament Assembly

**RAD51** must replace RPA on the ssDNA, a process that requires **mediators**.

| Factor | Role |
| --- | --- |
| **BRCA2** | Binds RAD51 through eight BRC repeats and a C-terminal domain; delivers RAD51 to RPA-coated ssDNA and stabilizes the filament |
| **PALB2** | Bridges BRCA1 and BRCA2; promotes BRCA2 localization to breaks |
| **BRCA1-BARD1** | Promotes resection, recruits PALB2-BRCA2, and has E3 ubiquitin ligase activity; roles are context dependent |
| **RAD51 paralogs** (RAD51B, RAD51C, RAD51D, XRCC2, XRCC3; SWSAP1-SWS1) | Assist filament nucleation and stability (the BCDX2 and CX3 complexes) |
| **RAD52** | Major mediator in yeast; in humans a back-up and a key factor in single-strand annealing |
| **RAD54, RAD54B** | Motor proteins that promote strand invasion and later remove RAD51 from heteroduplex DNA |
| **FIGNL1, RAD51AP1, HELQ and others** | Regulate filament dynamics or promote synapsis |

The **RAD51 filament** is a right-handed helical nucleoprotein structure, homologous to the RecA filament, with three nucleotides per monomer. It extends the DNA about 1.5-fold relative to B-DNA, which supports homology recognition in base triplets.

#### Step 4: Homology Search and Strand Invasion

The filament samples genomic DNA for sequence similarity. After it finds a matching sequence (usually the sister chromatid), the 3′ end invades the duplex and base pairs with the complementary strand, displacing the other strand to form a **D-loop**. The minimal length of homology needed for efficient recombination in mammalian cells is on the order of tens to hundreds of base pairs, and efficiency rises with length. The molecular mechanisms of the search in the crowded nucleus, including facilitated diffusion and the role of chromatin mobility, remain under active investigation.

#### Step 5: DNA Synthesis and Resolution

The invading 3′ end is extended by **DNA polymerase δ** (with PCNA and RFC), and other polymerases such as Pol η may contribute. From the extended D-loop, several outcomes are possible.

```mermaid
flowchart TD
    A["RAD51-ssDNA filament invades homologous duplex"] --> B["D-loop; Pol delta extends the 3' end"]
    B --> C{"Fate of the intermediate"}
    C -- "D-loop disassembled by helicases (RTEL1, FANCM, BLM)" --> D["SDSA: invading strand anneals to the other end; non-crossover"]
    C -- "Second end captured" --> E["Double Holliday junction (dHJ)"]
    E --> F["Dissolution: BLM-TOP3A-RMI1-RMI2; non-crossover"]
    E --> G["Resolution: GEN1 or SLX1-SLX4-MUS81-EME1; crossover or non-crossover"]
    C -- "One-ended break; no second end" --> H["Break-induced replication (BIR)"]
```

| Sub-pathway | Mechanism | Outcome | Typical context |
| --- | --- | --- | --- |
| **SDSA** | Extended strand is displaced and re-anneals with the other resected end | Non-crossover | Predominant in mitotic cells; limits loss of heterozygosity |
| **dHJ dissolution** | BLM helicase migrates the two junctions toward each other and TOP3A decatenates | Non-crossover | Mitotic cells; reduces crossovers and sister chromatid exchange |
| **dHJ resolution** | Structure-selective nucleases cut the junctions (GEN1, MUS81-EME1, SLX1-SLX4) | Crossover or non-crossover | Mitosis (minor), meiosis (partly) |
| **Break-induced replication (BIR)** | The invading end establishes a migrating D-loop that drives conservative replication to the chromosome end (requires POLD3/Pol32 and PIF1) | Long-tract synthesis; often mutagenic | One-ended breaks, collapsed forks, telomere maintenance in ALT cells |
| **Single-strand annealing (SSA)** | RAD52 anneals flanking repeats after extensive resection; ERCC1-XPF removes flaps | Deletion of one repeat and intervening sequence | Breaks flanked by direct repeats (RAD51-independent) |

### Meiotic Homologous Recombination

Meiotic recombination is essential for faithful segregation of homologous chromosomes in meiosis I and for generating allelic diversity.

1. **Programmed DSBs.** The topoisomerase-like protein **SPO11** (with partners such as TOPOVIBL, REC114, MEI4 and IHO1 in mammals) creates DSBs, leaving SPO11 covalently attached to 5′ ends. MRN-CtIP release SPO11 with a short oligonucleotide. In mammals, the site of DSBs is directed by **PRDM9**, a histone methyltransferase with a zinc-finger array, which defines recombination hotspots through H3K4me3 and H3K36me3. Dogs and some other species lack functional PRDM9 and use other features, such as promoters.
2. **Resection and filament formation.** Both RAD51 and the meiosis-specific recombinase **DMC1** form filaments, and DMC1 provides the primary interhomolog strand exchange activity, with RAD51 acting as a supporting factor.
3. **Interhomolog bias.** Meiosis favors the use of the homologous chromosome (not the sister) as template. This depends on chromosome axis proteins (HORMAD1/2, Red1/Hop1 in yeast) and on meiotic kinases and the regulation of RAD54 and other factors.
4. **Crossover designation and resolution.** Two crossover classes exist:
   - **Class I** crossovers (about 85-90% in mammals and yeast) are **interference-sensitive** and use the **ZMM** proteins (Zip1-4, Msh4-Msh5, Mer3 in yeast; **MSH4-MSH5, TEX11, RNF212, HEI10** and others in mammals), and **MutLγ (MLH1-MLH3)** with EXO1 to resolve dHJs, producing crossovers only.
   - **Class II** crossovers are **interference-insensitive** and depend on structure-selective nucleases such as MUS81-EME1.
5. **Crossover control.** **Crossover assurance** ensures at least one crossover per homolog pair (the "obligate crossover"). **Crossover interference** spaces crossovers farther apart than expected by chance. **Crossover homeostasis** keeps crossover numbers stable when DSB numbers vary.

Without crossovers, homologs frequently missegregate, producing aneuploid gametes, which is a major cause of miscarriage and trisomies such as Down syndrome in humans.

### Gene Conversion and Genetic Outcomes

HR produces **gene conversion**, a non-reciprocal transfer of sequence from the donor to the recipient, arising from heteroduplex DNA that is repaired by mismatch repair or by DNA synthesis from the donor. **Biased gene conversion** can favor G/C over A/T alleles (gBGC) and shapes base composition in genomes. When recombination uses a homologous chromosome instead of the sister, it can lead to **loss of heterozygosity (LOH)** (via gene conversion, crossover followed by specific segregation, or BIR). LOH can unmask recessive mutations, for example in tumor suppressors.

### Homologous Recombination in Replication and Genome Stability

- **Fork restart and protection.** HR proteins (RAD51, BRCA1, BRCA2, PALB2) protect nascent DNA at reversed forks from nucleolytic degradation by MRE11 and other nucleases. Loss of this protection in BRCA-deficient cells causes fork degradation and sensitivity to replication stress, a function separable from DSB repair.
- **Template switching and gap repair.** RAD51-mediated template switching can bypass lesions that block the replisome, producing sister chromatid junctions processed by BLM-TOP3A-RMI1-RMI2 and other enzymes.
- **Interstrand crosslink (ICL) repair.** HR acts together with the **Fanconi anemia (FA) pathway**, in which unhooking by nucleases such as XPF-ERCC1 or SLX4-associated enzymes creates a DSB that HR repairs.
- **Telomere maintenance.** In **alternative lengthening of telomeres (ALT)**, telomerase-negative cancer cells extend telomeres by recombination, with BIR-like mechanisms.
- **Ribosomal DNA and repeats.** Recombination at repeated loci can cause expansions, contractions and rearrangements, and cells restrain it by factors such as Sgs1/BLM and Srs2/FBH1 anti-recombinases, which disassemble RAD51 filaments.

### Regulation of Homologous Recombination

| Level | Mechanism |
| --- | --- |
| **Cell cycle** | CDK phosphorylation of CtIP, EXO1, BRCA2 and others in S and G2; low HR in G1 |
| **Chromatin state** | H4K20me0 on new histones is recognized by BARD1, and H4K20me2 marks recruit 53BP1 (inhibits resection); γH2AX and ubiquitin signaling by RNF8 and RNF168 organize recruitment |
| **Anti-recombinases** | Srs2 (yeast), **FBH1, RTEL1, FANCJ, RECQ5, PARI** and BLM disrupt RAD51 filaments or D-loops to prevent excessive recombination |
| **Post-translational modifications** | SUMOylation, ubiquitination and phosphorylation regulate recruitment and turnover of RAD51, RPA, BRCA1 and others |
| **Checkpoint signaling** | ATR-CHK1 signaling coordinates HR with cell-cycle arrest |
| **Mismatch repair and heteroduplex rejection** | Mismatches in heteroduplex DNA between diverged sequences trigger MutS homolog-dependent rejection (anti-recombination), limiting recombination between homeologous sequences |

### Quantitative Aspects

#### Recombination Frequency and Genetic Maps

In meiosis, the observed recombination frequency $r$ between two loci is the fraction of recombinant offspring. For short distances, $r$ approximates map distance in centimorgans (cM), where 1 cM corresponds to a 1% recombination frequency. For larger distances, multiple crossovers distort this relationship, and mapping functions correct it. **Haldane's mapping function**, assuming no interference, relates map distance $d$ (in Morgans) to $r$:

$$r = \frac{1}{2}\left(1 - e^{-2d}\right)$$

and the inverse:

$$d = -\frac{1}{2}\ln(1 - 2r)$$

The maximum observable recombination frequency between unlinked or distant loci is 0.5, since an odd number of crossovers is required for recombination between the markers and half of the products are recombinant in a four-strand setting. In humans, the average recombination rate is about 1 cM per megabase (roughly $10^{-8}$ per base pair per generation), with higher rates in females than in males and strong variation along chromosomes [approximate values].

**Example**

The script below converts recombination frequencies into map distances using Haldane's function and shows how the simple "1% = 1 cM" rule breaks down at larger distances.

```python
import math

def haldane_distance(r):
    """Map distance in cM from recombination fraction r (0 <= r < 0.5)."""
    return -50.0 * math.log(1 - 2 * r)

print(f"{'r':>6} | {'Haldane d (cM)':>15} | {'naive d = r*100 (cM)':>20}")
for r in (0.01, 0.05, 0.10, 0.20, 0.30, 0.40, 0.45):
    print(f"{r:6.2f} | {haldane_distance(r):15.1f} | {r * 100:20.1f}")
```

**Output**

```text
     r |  Haldane d (cM) | naive d = r*100 (cM)
  0.01 |             1.0 |                  1.0
  0.05 |             5.3 |                  5.0
  0.10 |            11.2 |                 10.0
  0.20 |            25.5 |                 20.0
  0.30 |            45.8 |                 30.0
  0.40 |            80.5 |                 40.0
  0.45 |           115.1 |                 45.0
```

Real organisms show interference, which makes Haldane's no-interference assumption inexact. Kosambi's function is often used for organisms with positive interference.

#### Probability of Recombination Success

Efficiency of strand invasion increases with the length $L$ of homology, and is often approximated as proportional to $L$ above a minimal threshold. This relationship is an empirical approximation that depends on organism, locus and assay [Unverified as a general law].

(svg_diagram) is included in the label of the following illustration of the double-strand break repair model and its alternative outcomes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" font-family="sans-serif" font-size="13">
<text x="380" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Homologous Recombination: Core Steps (svg_diagram)</text>

<text x="40" y="50" font-weight="bold" fill="currentColor">1. DSB in one chromatid; intact sister (blue) available</text>

<line x1="40" y1="75" x2="340" y2="75" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="90" x2="340" y2="90" stroke="currentColor" stroke-width="3" />

<line x1="380" y1="75" x2="700" y2="75" stroke="currentColor" stroke-width="3" />

<line x1="380" y1="90" x2="700" y2="90" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="120" x2="700" y2="120" stroke="`#3b82f6`" stroke-width="3" />

<line x1="40" y1="135" x2="700" y2="135" stroke="`#3b82f6`" stroke-width="3" />

<text x="380" y="160" text-anchor="middle" fill="currentColor">▼</text>

<text x="40" y="182" font-weight="bold" fill="currentColor">2. Resection produces 3' ssDNA tails coated with RAD51</text>

<line x1="40" y1="207" x2="340" y2="207" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="222" x2="260" y2="222" stroke="currentColor" stroke-width="3" />

<line x1="380" y1="207" x2="700" y2="207" stroke="currentColor" stroke-width="3" />

<line x1="460" y1="222" x2="700" y2="222" stroke="currentColor" stroke-width="3" />

<rect x="262" y="214" width="76" height="12" fill="`#f59e0b`" fill-opacity="0.4" stroke="`#f59e0b`" />

<rect x="382" y="214" width="76" height="12" fill="`#f59e0b`" fill-opacity="0.4" stroke="`#f59e0b`" />

<text x="380" y="248" text-anchor="middle" font-size="11" fill="currentColor">orange = RAD51 filament on ssDNA tails</text>

<line x1="40" y1="265" x2="700" y2="265" stroke="`#3b82f6`" stroke-width="3" />

<line x1="40" y1="280" x2="700" y2="280" stroke="`#3b82f6`" stroke-width="3" />

<text x="380" y="305" text-anchor="middle" fill="currentColor">▼</text>

<text x="40" y="327" font-weight="bold" fill="currentColor">3. Strand invasion forms a D-loop; Pol delta extends the 3' end</text>

<line x1="40" y1="352" x2="340" y2="352" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="367" x2="260" y2="367" stroke="currentColor" stroke-width="3" />

<line x1="380" y1="352" x2="700" y2="352" stroke="currentColor" stroke-width="3" />

<line x1="460" y1="367" x2="700" y2="367" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="400" x2="700" y2="400" stroke="`#3b82f6`" stroke-width="3" />

<path d="M260,367 C280,380 290,395 310,400" fill="none" stroke="`#22c55e`" stroke-width="3" />

<path d="M460,367 C440,380 430,395 410,400" fill="none" stroke="`#22c55e`" stroke-width="3" />

<line x1="40" y1="415" x2="700" y2="415" stroke="`#3b82f6`" stroke-width="3" stroke-dasharray="6,4" />

<text x="380" y="440" text-anchor="middle" font-size="11" fill="currentColor">green = new synthesis templated by the sister chromatid; dashed = displaced strand (D-loop)</text>

<text x="380" y="460" text-anchor="middle" fill="currentColor">▼</text>

<text x="40" y="482" font-weight="bold" fill="currentColor">4. Resolution: SDSA (non-crossover), dHJ dissolution (non-crossover) or resolution (crossover or non-crossover)</text>

</svg>

### Comparison of Homologous Recombination with Other DSB Repair Pathways

| Feature | Homologous recombination | Classical NHEJ | Alt-EJ / MMEJ | SSA |
| --- | --- | --- | --- | --- |
| Template | Homologous sequence (usually sister) | None | Microhomology at the break | Flanking direct repeats |
| Resection | Extensive | Minimal or none | Limited | Extensive |
| Key factors | MRN, CtIP, EXO1/DNA2, RPA, BRCA1/2, RAD51 | Ku, DNA-PKcs, XRCC4, LIG4, XLF | PARP1, Pol θ, LIG3 | RAD52, ERCC1-XPF |
| Cell cycle | S, G2 (mitotic); prophase I (meiosis) | All phases, dominant in G1 | S, G2 | S, G2 |
| Fidelity | High with sister; lower with other templates | Variable (often accurate if ends are clean) | Low (deletions) | Low (deletions) |
| Speed | Slow (hours) | Fast (tens of minutes) | Intermediate | Slow |

### Disorders and Clinical Relevance

| Condition | Gene(s) | Features |
| --- | --- | --- |
| **Hereditary breast and ovarian cancer** | *BRCA1*, *BRCA2*, *PALB2*, *RAD51C*, *RAD51D*, *BARD1* | HR deficiency; elevated breast, ovarian, prostate and pancreatic cancer risk (risk magnitudes vary by gene and population) |
| **Fanconi anemia** | *FANC* genes, including biallelic *BRCA2* (FANCD1), *PALB2* (FANCN), *RAD51C* (FANCO) | Bone marrow failure, congenital anomalies, cancer predisposition, crosslink hypersensitivity |
| **Bloom syndrome** | *BLM* | Short stature, sun-sensitive rash, elevated sister chromatid exchange, cancer predisposition |
| **Werner syndrome** | *WRN* | Premature aging, cancer predisposition |
| **Rothmund-Thomson syndrome** | *RECQL4* | Skin changes, skeletal defects, osteosarcoma risk |
| **Meiotic defects and infertility** | *SPO11*, *DMC1*, *MSH4/5*, *MLH1/3*, *HFM1*, *TEX11* and others | Azoospermia, premature ovarian insufficiency, aneuploidy |

**Therapeutic relevance**

- **PARP inhibitors** (olaparib, niraparib, rucaparib, talazoparib) exploit **synthetic lethality** in HR-deficient cells. Trapped PARP and unrepaired single-strand lesions produce replication-associated DSBs that cannot be repaired accurately without BRCA1 or BRCA2.
- **Platinum drugs** and other crosslinking agents kill HR-deficient cells efficiently.
- **Resistance mechanisms** include secondary (reversion) mutations that restore the *BRCA1/2* reading frame, loss of 53BP1-shieldin that restores resection, and replication fork protection.
- **RAD51 foci assays** and genomic scar signatures (for example **HRD scores** based on LOH, telomeric allelic imbalance and large-scale transitions, and COSMIC SBS3) are used to assess HR deficiency, with variable concordance [predictive value depends on the assay and tumor type].
- **Gene editing.** CRISPR-Cas9 combined with a donor template uses HR (homology-directed repair, HDR) for precise edits. HDR is inefficient in non-dividing cells and in G1, so strategies include timing delivery to S/G2, inhibiting NHEJ (for example by targeting DNA-PKcs or LIG4), and using long homology arms.

### Experimental Methods

| Method | What it measures |
| --- | --- |
| **DR-GFP reporter assay** | HR efficiency after I-SceI-induced DSBs (gene conversion restores GFP) |
| **RAD51 and BRCA1 immunofluorescence foci** | Recruitment and HR proficiency |
| **Sister chromatid exchange (SCE) assay** | Crossover-type exchange between sister chromatids |
| **DNA fiber assay** | Fork protection, resection and restart |
| **Southern blot of recombination intermediates; 2D gel electrophoresis** | Joint molecules, Holliday junctions, replication intermediates |
| **END-seq, DSB resection sequencing** | Genome-wide resection profiles |
| **Tetrad analysis in yeast; MLH1 foci and SYCP3 staining in mammalian spermatocytes** | Meiotic crossover and gene conversion events |
| **Single-molecule imaging (DNA curtains, magnetic and optical tweezers, FRET)** | RAD51 filament assembly, homology search and strand exchange dynamics |
| **Cryo-EM and X-ray crystallography** | Structures of RecA/RAD51 filaments, BRCA2-RAD51 complexes and Holliday junction resolvases |
| **Whole-genome sequencing of gametes or tetrads** | High-resolution maps of crossovers and non-crossovers |

### Common Misconceptions

- **"HR is always error-free."** HR is accurate with the sister chromatid, but use of repeats, homologous chromosomes or ectopic sequences, and BIR can cause LOH, deletions, translocations and mutations.
- **"HR and meiotic recombination are separate systems."** Meiotic recombination is a specialized use of the same core machinery, with additional meiosis-specific factors (SPO11, DMC1, ZMM proteins).
- **"All HR produces crossovers."** In mitotic cells most events are non-crossovers by SDSA or dissolution, and meiosis tightly regulates the number of crossovers.
- **"HR can operate in G1."** HR with a sister chromatid is mostly restricted to S and G2, though some HR-like activity, such as use of a homologous chromosome or RNA templates, has been reported in G1 [debated].
- **"RAD51 and RecA are the same protein."** They share a conserved core and mechanism but are distinct proteins with different regulators.
- **"BRCA1 and BRCA2 do the same job."** BRCA1 acts upstream (resection, signaling, PALB2 recruitment) and BRCA2 loads RAD51 directly, though both also have fork-protection roles.

**Conclusion**

Homologous recombination uses sequence homology to repair DSBs and other lesions accurately and to shuffle genetic information in meiosis. The conserved core pathway generates 3′ single-stranded DNA by resection, assembles a RecA/RAD51 recombinase filament with the help of mediators such as BRCA2, finds homologous sequence and forms a D-loop, extends the invading strand by DNA synthesis, and resolves intermediates through SDSA, dHJ dissolution, nuclease-mediated resolution or BIR. The pathway is tightly regulated by cell cycle, chromatin and anti-recombinases to prevent harmful rearrangements. Its failure causes cancer predisposition, developmental syndromes and infertility, while HR deficiency can be exploited therapeutically with PARP inhibitors and platinum agents.

**Related Topics**

- RecA/RAD51 filament structure and mechanism of homology search
- DNA end resection and the 53BP1-BRCA1 antagonism
- BRCA1, BRCA2 and PALB2 functions in cancer biology
- Holliday junction processing and resolvases
- Meiotic recombination, synaptonemal complex and crossover control
- PRDM9 and recombination hotspots
- Break-induced replication and alternative lengthening of telomeres
- Replication fork protection, reversal and restart
- Fanconi anemia pathway and interstrand crosslink repair
- PARP inhibitors, synthetic lethality and resistance mechanisms
- Homology-directed repair in CRISPR genome editing
- Gene conversion, biased gene conversion and genome evolution