## Base Editing and Prime Editing


### Overview

Base editing and prime editing are precision genome-editing technologies that rewrite DNA sequence without relying on a double-strand break (DSB) and a donor template. Both build on a catalytically impaired CRISPR-Cas9 protein (a nickase) fused to an enzyme that performs the chemistry of the edit.

- **Base editors (BEs)** chemically convert one DNA base into another (for example C•G to T•A) with a deaminase enzyme tethered to a Cas9 nickase.
- **Prime editors (PEs)** use a Cas9 nickase fused to a reverse transcriptase (RT). A prime editing guide RNA (pegRNA) carries both the targeting sequence and the template for the new DNA, which is copied directly into the genome.

**Key Points**

- Neither system requires a DSB, so they largely avoid the indels, large deletions, and chromosomal rearrangements associated with nuclease-induced DSBs.
- Base editors are efficient and compact but limited to a subset of substitutions and to a narrow editing window that can produce bystander edits.
- Prime editors can install all 12 possible base-to-base substitutions, small insertions, and small deletions, at the cost of lower and more variable efficiency, greater pegRNA design complexity, and a larger protein payload.
- Editing outcomes depend strongly on locus, cell type, delivery method, and editor version. Reported efficiencies are indicative only.

### Foundational Concepts

#### Cas9, PAM, and R-loops

SpCas9 (from *Streptococcus pyogenes*) is an RNA-guided DNA endonuclease. A single guide RNA (sgRNA) contains a 20-nucleotide spacer that base-pairs with the DNA **target strand**. Binding requires a protospacer adjacent motif (PAM), 5'-NGG-3' for SpCas9, on the opposite **non-target strand**. On binding, the spacer invades the duplex and forms an **R-loop**, in which the non-target strand is displaced as single-stranded DNA (ssDNA). Deaminases act on this exposed ssDNA.

By convention, protospacer positions are numbered 1 to 20 from the PAM-distal end, and the PAM occupies positions 21 to 23.

#### Cas9 Nickase Variants

| Variant | Inactivated domain | Remaining activity | Strand nicked |
| --- | --- | --- | --- |
| D10A (nCas9) | RuvC | HNH | Target strand (complementary to the spacer) |
| H840A (nCas9) | HNH | RuvC | Non-target strand (PAM-containing) |
| dCas9 (D10A + H840A) | Both | None (binding only) | None |

Base editors typically use D10A. Prime editors use H840A.

#### DNA Repair Pathways Relevant to Editing

- **Non-homologous end joining (NHEJ):** error-prone ligation of DSB ends that creates indels.
- **Homology-directed repair (HDR):** template-based DSB repair, inefficient in non-dividing cells.
- **Base excision repair (BER):** removes damaged bases. **Uracil-DNA glycosylase (UNG)** excises uracil from DNA, creating an abasic site.
- **Mismatch repair (MMR):** recognizes mismatched heteroduplexes and removes one strand. MMR can reverse a freshly made edit.

#### Deaminases

- **Cytidine deaminases** (APOBEC/AID family) convert cytosine (C) to uracil (U) on ssDNA. U base-pairs like thymine (T).
- **Adenosine deaminases** (here engineered from *E. coli* TadA) convert adenine (A) to inosine (I). I base-pairs like guanine (G).

#### Transitions and Transversions

A **transition** swaps a purine for a purine or a pyrimidine for a pyrimidine (C↔T, A↔G). A **transversion** swaps a purine for a pyrimidine or the reverse (for example A↔T, C↔G, A↔C). Classical base editors perform transitions. Prime editors can perform both.

#### Limitations of Nuclease-Based Editing

Cas9 nuclease followed by NHEJ generates a spectrum of indels. HDR needs a donor template and is inefficient in post-mitotic cells. DSBs can trigger p53-mediated responses, large deletions, translocations, and chromothripsis (reported in some experimental contexts). These issues motivated editors that change a base or a short sequence without cutting both strands.

### Base Editing

#### Architecture and Principle

A base editor is a fusion protein with three functional parts:

1. A **Cas9 nickase or dCas9** that targets a DNA site through the sgRNA.
2. A **deaminase domain** that chemically modifies a base within the R-loop's displaced ssDNA.
3. Optionally, **accessory domains** (such as UGI) that steer cellular repair toward the desired outcome.

(svg_diagram) The diagram below summarizes the chemistry of the two classical base editor families.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Base editing chemistry (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Base Editing Chemistry (svg_diagram)</text>
<text x="30" y="66" font-size="13" font-weight="bold" fill="#1f4e79">Cytosine base editor (CBE): C•G to T•A</text>
<rect x="30" y="80" width="110" height="54" rx="6" fill="#e8f0fa" stroke="#1f4e79" />
<text x="85" y="104" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">C•G</text>
<text x="85" y="122" text-anchor="middle" font-size="10" fill="#333333">starting pair</text>
<rect x="230" y="80" width="110" height="54" rx="6" fill="#fdf1dc" stroke="#9c6500" />
<text x="285" y="104" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">U•G</text>
<text x="285" y="122" text-anchor="middle" font-size="10" fill="#333333">mismatch</text>
<rect x="430" y="80" width="110" height="54" rx="6" fill="#fdf1dc" stroke="#9c6500" />
<text x="485" y="104" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">U•A</text>
<text x="485" y="122" text-anchor="middle" font-size="10" fill="#333333">pair</text>
<rect x="630" y="80" width="110" height="54" rx="6" fill="#e3f4e1" stroke="#2e7d32" />
<text x="685" y="104" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">T•A</text>
<text x="685" y="122" text-anchor="middle" font-size="10" fill="#333333">edited pair</text>
<line x1="142" y1="107" x2="228" y2="107" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="185" y="121" text-anchor="middle" font-size="10" fill="#222222">Cytidine</text>
<text x="185" y="132" text-anchor="middle" font-size="10" fill="#222222">deaminase</text>
<line x1="342" y1="107" x2="428" y2="107" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="385" y="121" text-anchor="middle" font-size="10" fill="#222222">Nick on G strand</text>
<text x="385" y="132" text-anchor="middle" font-size="10" fill="#222222">+ UGI blocks UNG</text>
<line x1="542" y1="107" x2="628" y2="107" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="585" y="121" text-anchor="middle" font-size="10" fill="#222222">Replication</text>
<text x="585" y="132" text-anchor="middle" font-size="10" fill="#222222">/ repair</text>
<text x="30" y="196" font-size="13" font-weight="bold" fill="#1f4e79">Adenine base editor (ABE): A•T to G•C</text>
<rect x="30" y="210" width="110" height="54" rx="6" fill="#e8f0fa" stroke="#1f4e79" />
<text x="85" y="234" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">A•T</text>
<text x="85" y="252" text-anchor="middle" font-size="10" fill="#333333">starting pair</text>
<rect x="230" y="210" width="110" height="54" rx="6" fill="#fdf1dc" stroke="#9c6500" />
<text x="285" y="234" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">I•T</text>
<text x="285" y="252" text-anchor="middle" font-size="10" fill="#333333">mismatch</text>
<rect x="430" y="210" width="110" height="54" rx="6" fill="#fdf1dc" stroke="#9c6500" />
<text x="485" y="234" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">I•C</text>
<text x="485" y="252" text-anchor="middle" font-size="10" fill="#333333">pair</text>
<rect x="630" y="210" width="110" height="54" rx="6" fill="#e3f4e1" stroke="#2e7d32" />
<text x="685" y="234" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">G•C</text>
<text x="685" y="252" text-anchor="middle" font-size="10" fill="#333333">edited pair</text>
<line x1="142" y1="237" x2="228" y2="237" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="185" y="251" text-anchor="middle" font-size="10" fill="#222222">TadA*</text>
<text x="185" y="262" text-anchor="middle" font-size="10" fill="#222222">deaminase</text>
<line x1="342" y1="237" x2="428" y2="237" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="385" y="251" text-anchor="middle" font-size="10" fill="#222222">Nick on T strand</text>
<text x="385" y="262" text-anchor="middle" font-size="10" fill="#222222">+ repair</text>
<line x1="542" y1="237" x2="628" y2="237" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="585" y="251" text-anchor="middle" font-size="10" fill="#222222">Replication</text>
<text x="585" y="262" text-anchor="middle" font-size="10" fill="#222222">/ repair</text>
<text x="380" y="300" text-anchor="middle" font-size="11" fill="#333333">The deaminase acts on the displaced strand of the R-loop. The Cas9 nickase cuts the opposite strand</text>
<text x="380" y="316" text-anchor="middle" font-size="11" fill="#333333">so that repair is biased toward using the edited strand as the template.</text>
</svg>

#### Cytosine Base Editors (CBEs)

**Mechanism**

1. The nCas9(D10A)-deaminase fusion binds the target and forms an R-loop.
2. The cytidine deaminase (originally rat APOBEC1, rAPOBEC1) converts a C on the displaced non-target strand to U within a narrow activity window. This creates a U•G mismatch.
3. nCas9(D10A) nicks the **target strand**, which is the strand containing the G opposite the U. The nick biases cellular repair to treat the non-nicked, U-containing strand as the template.
4. **Uracil glycosylase inhibitor (UGI)**, fused to the editor, blocks UNG. Without UGI, UNG would excise the U, producing an abasic site that leads to reversion to C, other substitutions, or indels.
5. Repair or replication resolves U•G into U•A, and then into T•A. The net result is a C•G to T•A conversion.

**Editing window and context:** The classic BE3 editor edits mainly protospacer positions about 4 to 8 for a 20-nt SpCas9 spacer. rAPOBEC1 prefers C in a 5'-TC or 5'-CC context and disfavors 5'-GC. Other deaminases have different preferences.

**Common byproducts:** Residual UNG activity or uracil processing can yield C→G and C→A outcomes, and occasionally indels. Using two UGI copies (as in BE4 and later) reduces these.

#### Adenine Base Editors (ABEs)

No natural enzyme deaminates adenine in DNA, so Liu and colleagues evolved the *E. coli* tRNA adenosine deaminase TadA to act on DNA, using directed evolution (reported in 2017).

**Mechanism**

1. nCas9(D10A) fused to an evolved TadA (TadA*) binds the target and exposes ssDNA.
2. TadA* converts A to inosine (I) on the non-target strand. Polymerases read I as G.
3. nCas9 nicks the opposite (T-containing) strand, biasing repair toward the edited strand.
4. Repair and replication convert A•T into G•C through an I•C intermediate.

ABEs generally produce very clean outcomes, typically with very low indel rates and few unwanted substitutions. No inhibitor domain is needed because inosine is a poor substrate for cellular glycosylase excision. ABE7.10 edits positions about 4 to 7 of the protospacer. Later versions (for example ABE8e) have faster kinetics and somewhat broader windows.

#### Editor Lineages and Engineering Improvements

| Generation or variant | Key features |
| --- | --- |
| BE1 | dCas9 fused to rAPOBEC1 (first-generation CBE) |
| BE2 | BE1 plus UGI; more efficient by blocking UNG |
| BE3 | nCas9(D10A) in place of dCas9, with UGI; nicking the non-edited strand increases editing |
| BE4, BE4max | Optimized linkers, two UGIs, codon optimization, improved nuclear localization signals (NLSs); lower indel and byproduct levels |
| AncBE4max | Uses an ancestrally reconstructed APOBEC1 for higher expression and efficiency |
| BE4-Gam | Adds Mu phage Gam protein, which binds DSB ends, to lower indels further |
| Target-AID | PmCDA1 deaminase fused to nCas9 and UGI; a narrow window near the PAM-distal end |
| evoAPOBEC1, evoFERNY, evoCDA1 | Deaminases evolved by phage-assisted continuous evolution (PACE), with altered sequence-context preferences and activity |
| YE1, YE2, EE, R33A variants | Engineered narrow-window APOBEC1 variants that reduce bystander edits and some off-target deamination |
| ABE7.10 | TadA–TadA*–nCas9 heterodimeric fusion |
| ABEmax | Codon-optimized and NLS-optimized version of ABE7.10 |
| ABE8e | Monomeric evolved TadA-8e; much faster deamination kinetics |
| ABE8.x and ABE9 | Further tuning of activity and window width (for example, narrower-window ABE9 variants) |
| ABE8e-V106W and related | Substitutions that reduce transcriptome-wide RNA editing |

#### Bystander Edits and Window Control

A **bystander edit** is an unintended deamination of another target base (C for CBEs, A for ABEs) within the same activity window. Bystanders can create undesired missense or splice changes. Strategies to reduce them:

- Choose a guide that places the target base at the window peak and other target bases outside it.
- Use narrow-window deaminase variants (for example ABE9 or YE1 type editors).
- Shift the window using PAM variants, because a different PAM changes which protospacer position aligns with the target base.
- Predict outcome distributions with machine-learning tools such as **BE-Hive**, **BE-DICT**, and **DeepBaseEditor** type models before picking a guide.

#### PAM Compatibility and Alternative Nucleases

SpCas9 requires NGG, which limits which bases can be positioned in the window. Expanded-PAM and alternative platforms include:

- **SpCas9-NG, SpG, SpRY:** relaxed PAMs, with SpRY approaching PAM-less targeting (typically at some cost in activity and specificity).
- **SaCas9 and variants (SaKKH):** smaller Cas9 orthologs suited to adeno-associated virus (AAV) packaging.
- **Cas12a-based BEs:** use a T-rich PAM and have a different window geometry.
- **Circularly permuted Cas9 (CP-Cas9) BEs:** relocate the nick and shift the deamination window.

**Illustrative accessibility calculation (simplified model):** Assume random sequence and a 5-nt window. A target base can fall in the window of a protospacer in either orientation, giving $n = 10$ possible (position, strand) combinations. For SpCas9 the probability that a given position carries an NGG PAM is $1/16$. For an NG-type PAM it is about $1/4$.

$$P_{\text{accessible}} = 1 - \left(1 - p\right)^{n}$$

With $p = 1/16$ and $n = 10$, $P_{\text{accessible}} \approx 0.48$. With $p = 1/4$, $P_{\text{accessible}} \approx 0.94$. With a PAM requirement of about $1/2$ (R-type, as in SpRY-like PAMs), $P_{\text{accessible}} \approx 0.999$. Real genomes depart from random sequence, so treat these as approximations.

#### Expanded Base Editing Chemistries

- **C-to-G base editors (CGBEs, GBEs):** Pair a CBE with a base excision component (for example UNG or XRCC1) and omit UGI, so that excision and repair steer C•G toward G•C or C•G toward A•T. Product purity varies by locus.
- **Dual-function editors:** Fuse both a cytidine deaminase and an adenosine deaminase to one nickase to edit C and A in the same window (for example A&C-BEmax and related designs).
- **A-to-Y editors (emerging):** ABE combined with glycosylase activity to produce A→C or A→T. These are less mature, with lower efficiency and purity [Inference: general maturity assessment].
- **TadA-derived CBEs:** Evolution of TadA variants to deaminate cytosine, giving compact editors with different context preferences.
- **Mitochondrial base editors:** Because guide RNAs are not efficiently imported into mitochondria, **DdCBE** uses TALE DNA-binding arrays fused to split halves of the bacterial toxin DddA (a double-stranded DNA cytidine deaminase that prefers 5'-TC) plus UGI to make C•G to T•A edits in mtDNA. **TALED** adds an adenine deaminase for A•T to G•C edits in mtDNA.
- **RNA base editors (different category):** ADAR-based systems edit RNA, not DNA, and produce transient, non-heritable changes.

#### Specificity and Safety

| Source of unintended activity | Description | Mitigation |
| --- | --- | --- |
| Cas9-dependent DNA off-targets | The nickase binds and deaminates sites resembling the target | High-fidelity Cas9 variants, careful guide choice, truncated guides |
| Cas9-independent DNA off-targets | The deaminase acts on transiently ssDNA regions (for example during transcription or replication) independent of the sgRNA | Engineered deaminases; avoid overexpression; transient delivery (mRNA or RNP) |
| Transcriptome-wide RNA off-targets | rAPOBEC1 and TadA derivatives can deaminate cellular RNA | Variants such as SECURE-type substitutions (for example rAPOBEC1 R33A/K34A, TadA V106W); transient expression |
| Bystander edits | Multiple target bases in the window | Narrow-window editors, guide selection |
| Byproducts and indels | UNG processing (CBEs), residual nicks | UGI copies, Gam fusion, optimized architecture |

Methods that detect off-targets include whole-genome sequencing of clonal lines, **GOTI** (comparing two-cell mouse embryo halves), the **orthogonal R-loop assay** (uses a separate dCas9 to expose ssDNA elsewhere in the genome), **Digenome-seq** and **CIRCLE-seq** adapted for deaminase-based activity, **Detect-seq**, **EndoV-seq**, and transcriptome sequencing for RNA effects. Because BEs do not make DSBs, DSB-capture methods such as GUIDE-seq are poorly suited to them.

#### Design Walkthrough

**Example**

A teaching-only protospacer (a constructed sequence, not a real locus) with a 5'-AGG-3' PAM:

```plaintext
Position:   1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 | PAM
Sequence:   G A T C A A G T C C  A  T  G  G  T  C  A  C  T  G  | A G G
Window (4-8):     C A A G T
```

- **Goal A (ABE):** Convert A5 to G. The window (positions 4 to 8) also contains A6, a likely bystander with ABE7.10-like editors. If the A6 change would alter the encoded amino acid undesirably, choose a narrow-window ABE variant, or look for a guide in the other orientation that places A5 near the edge of the window and A6 outside it.
- **Goal B (CBE):** Convert C4 to T. C4 sits in a favorable 5'-TC context (T3 followed by C4), and no other C lies within positions 4 to 8, so bystander risk is low. C9 and C10 fall just outside the BE3-type window but may be edited at low levels by wider-window editors.

**Output**

An illustrative amplicon-sequencing allele table for Goal A (invented numbers, shown only to demonstrate analysis):

```plaintext
Allele (pos 4-8)   Description            Frequency (%)
CAAGT              unedited               38.2
CGAGT              A5>G only (desired)    31.5
CAGGT              A6>G only (bystander)   5.1
CGGGT              A5>G + A6>G            24.0
Other              indels / other          1.2
-------------------------------------------------
Total                                     100.0
```

From this table:

- Overall editing at A5 = 31.5 + 24.0 = 55.5%.
- Reads with any substitution in the window = 31.5 + 5.1 + 24.0 = 60.6%.
- Product purity (A5-only among edited reads) = 31.5 / 60.6 ≈ 52.0%.

In this example, bystander editing is the main problem. A narrower-window editor would be the next experiment.

#### Applications and Proof-of-Concept Studies

- **Sickle cell disease:** ABE8e has been used to convert the sickle allele (β-globin Glu6Val) to the benign Makassar variant (Ala6) in human hematopoietic stem cells and in mouse models.
- **Fetal hemoglobin induction:** Base editing of γ-globin (HBG1/HBG2) promoters or the BCL11A enhancer to raise fetal hemoglobin.
- **Hutchinson-Gilford progeria:** ABE correction of the *LMNA* c.1824C>T mutation in mouse models improved survival and pathology.
- **Cardiovascular risk:** ABE-mediated disruption of *PCSK9* in liver to lower LDL cholesterol.
- **Personalized therapy:** A bespoke ABE delivered by lipid nanoparticles (LNPs) to correct a *CPS1* variant in an infant with CPS1 deficiency was reported in 2025.
- **Agriculture:** Herbicide-resistance edits (for example in acetolactate synthase, *ALS*) and trait improvement in rice, wheat, and other crops.

### Prime Editing

#### Architecture and Principle

Prime editing (introduced in 2019) uses two components:

1. **Prime editor protein:** nCas9(H840A) fused at its C-terminus to an engineered Moloney murine leukemia virus (M-MLV) reverse transcriptase. H840A nicks the **non-target (PAM-containing) strand**.
2. **pegRNA:** a guide RNA whose 3' end is extended with two functional segments:
   - the **primer binding site (PBS)**, complementary to the 3' end of the nicked DNA strand, and
   - the **reverse transcriptase template (RTT)**, which encodes the desired edit plus flanking homology.

The pegRNA therefore reads, 5' to 3': spacer, scaffold, RTT, PBS.

#### Step-by-Step Mechanism

```mermaid
flowchart TD
    A["PE protein and pegRNA bind target; R-loop forms"] --> B["nCas9 H840A nicks the PAM-containing strand"]
    B --> C["Nicked 3 prime end anneals to the pegRNA PBS"]
    C --> D["RT copies the RTT, extending a new 3 prime flap that carries the edit"]
    D --> E["Flap equilibration: edited 3 prime flap vs original 5 prime flap"]
    E --> F["Cellular flap endonucleases (for example FEN1) remove the 5 prime flap"]
    F --> G["Edited flap is ligated: heteroduplex of edited and unedited strands"]
    G --> H{"Heteroduplex resolution"}
    H -->|"Edited strand retained, aided by second nick or MMR inhibition"| I["Edit copied into both strands: permanent"]
    H -->|"MMR favors original strand"| J["Edit lost: reversion to wild type"]
```

The central issues in this scheme are the competition at the flap equilibration step (a 3' flap with the edit against a 5' flap with the original sequence) and the heteroduplex that MMR can resolve in either direction.

#### pegRNA Design Rules

| Element | Typical guidance |
| --- | --- |
| Spacer | 20 nt matching the target; add a 5' G if using a U6 promoter |
| Nick position | SpCas9 nicks 3 bp upstream of the PAM, between protospacer positions 17 and 18 |
| PBS | About 8 to 15 nt (often about 13); too short anneals poorly, too long can hinder RT; optimize empirically (melting temperature matters) |
| RTT | About 10 to 20 nt; must extend beyond the edit by enough nucleotides to provide homology for flap resolution |
| Edit position | Counted from the nick, where +1 is the first nucleotide 3' of the nick on the PAM strand; edits at +1 to roughly +30 are feasible, and efficiency generally falls with distance |
| First RTT nucleotide | Avoid C at the RTT position adjacent to the scaffold; it can pair with a scaffold guanine and disrupt the scaffold fold |
| PAM disruption | A silent change that disrupts the PAM (or seed) within the RTT often boosts efficiency by preventing re-binding and re-nicking |
| Poly-T tracts | Avoid four or more consecutive T in the pegRNA when using a U6 (Pol III) promoter, since this acts as a terminator |
| 3' protection | Add a structured RNA motif (for example tevopreQ1 or mpknot) to the 3' end to form an **engineered pegRNA (epegRNA)** |
| Scaffold insertion | Avoid RTT sequences that facilitate unintended copying of the scaffold into the genome |

**Nicking sgRNA (PE3 and PE3b):** A second sgRNA nicks the opposite (non-edited) strand, typically 40 to 90 nt from the pegRNA nick, to encourage repair to use the edited strand. In **PE3b**, the second sgRNA's spacer matches only the edited sequence, so it nicks only after the edit is installed, which lowers indel byproducts.

**Example**

A worked, teaching-only pegRNA design using the same constructed protospacer as the base-editing walkthrough:

```plaintext
Top (PAM-containing) strand, 5'->3':
  protospacer 1-17:  GATCAAGTCCATGGTCA
  nick -------------------------------^
  +1 +2 +3 | PAM      downstream
   C  T  G | A G G    T T C A A G G T A ...

Desired edit: T -> A at +2 (protospacer position 19)

Edited 3' flap to be synthesized (15 nt, 5'->3'):
  C A G A G G T T C A A G G T A

PBS (13 nt): reverse complement of top-strand positions 5-17
  top 5-17:  AAGTCCATGGTCA
  PBS (RNA, 5'->3'):  UGACCAUGGACUU

RTT (15 nt): reverse complement of the flap
  RTT (RNA, 5'->3'):  UACCUUGAACCUCUG

3' extension (RTT + PBS, 5'->3'):
  UACCUUGAACCUCUGUGACCAUGGACUU

pegRNA (5'->3'):
  GAUCAAGUCCAUGGUCACUG  +  [SpCas9 scaffold]  +  UACCUUGAACCUCUGUGACCAUGGACUU
  (plus a 3' structured motif, via a short linker, for an epegRNA)
```

Design notes for this example:

- The RTT was deliberately extended by two nucleotides (+14 and +15) so that its first nucleotide is U, not C. A 13-nt flap would have produced an RTT starting with C, breaking the rule above.
- To also disrupt the PAM and improve efficiency, one could add a silent G→C change in the PAM's first G (+5) if the surrounding codon context allows it.
- For PE3, a second sgRNA would target the bottom strand roughly 40 to 90 nt away.

#### Editor Generations

| Version | Composition | Purpose |
| --- | --- | --- |
| PE1 | nCas9(H840A) plus wild-type M-MLV RT | Original proof of concept; modest efficiency |
| PE2 | Engineered RT pentamutant (D200N, T306K, W313F, T330P, L603W) | Higher RT activity and thermostability |
| PE3 | PE2 plus a nicking sgRNA | Strong gain in efficiency, with more indels |
| PE3b | PE3 with an edit-specific nicking sgRNA | Retains the efficiency gain with fewer indels |
| PE4 | PE2 plus a dominant-negative MMR protein (MLH1dn) | Suppresses MMR, so edits are retained |
| PE5 | PE3 plus MLH1dn | Combines a second nick with MMR suppression |
| PEmax | Codon-optimized, additional NLS, and Cas9 and linker optimization | Higher expression and efficiency |
| PE6 series (PE6a to PE6g) | Compact, evolved RT variants and engineered Cas9 variants | Smaller size for packaging, improved performance in some contexts |
| PE7 | PE fused to the RNA-binding protein La | Stabilizes the pegRNA 3' end, improving editing in many settings |
| vPE and related | Reduced-activity nickase variants combined with MMR suppression | Substantially lower indel byproducts (reported improvements of well over an order of magnitude in the edit-to-indel ratio) [Unverified: exact fold values vary by site and report] |

**MMR and efficiency:** MLH1dn in PE4 and PE5 transiently inhibits MMR. This improves editing, particularly for substitutions and small edits that MMR would otherwise recognize as mismatches. The trade-off is the theoretical risk of transient impairment of mismatch repair, which is mitigated by transient delivery.

#### Twin Prime Editing and Large Edits

- **Twin prime editing (twinPE):** Two pegRNAs target opposite strands, each encoding a complementary 3' flap. The two new flaps anneal to each other, replacing the sequence between the two nicks. twinPE has been used for deletions of hundreds of base pairs and for insertions of tens to hundreds of base pairs, as well as for inversions in some contexts.
- **Recombinase-assisted integration:** twinPE (or PE) can install a short **recombinase landing site** (for example a Bxb1 *attB* site). A serine integrase (Bxb1) then integrates a larger cargo (up to kilobases). Methods such as **PASTE** and **PASSIGE** follow this logic. Efficiency and specificity vary by implementation.
- **Other long-edit designs:** GRAND and related strategies use paired pegRNAs with overlapping homology to insert longer sequences.

#### What Prime Editing Can Do

Prime editing can install all 12 possible base-to-base conversions, insertions of up to a few tens of nucleotides, and deletions of up to several tens of nucleotides in its basic form (the original report described insertions up to 44 bp and deletions up to 80 bp). With twinPE and recombinase pairing, larger edits are possible.

#### Specificity and Byproducts

- **Off-target editing is generally low.** Three DNA-binding and pairing events must coincide: spacer-target pairing, PBS-flap annealing, and RT extension. This multi-step requirement is a plausible basis for the observed specificity, though locus-dependent exceptions occur [Inference].
- **Indels:** More common with PE3 and PE5 because two nicks on opposite strands can behave like a DSB. PE3b, PE2, PE4, and vPE-style systems reduce this.
- **Scaffold-derived insertions:** Reverse transcription can continue through the pegRNA scaffold, adding unintended sequence to the flap.
- **pegRNA degradation:** An unprotected 3' extension is vulnerable to exonucleases, which epegRNAs and La-fusion editors mitigate.

#### Determinants of Efficiency

- pegRNA stability (3' motifs, chemical end protection for synthetic pegRNAs).
- PBS and RTT length, GC content, and secondary structure.
- MMR status of the cell type (cells with low MMR activity often edit better).
- PE expression level and nuclear localization.
- Edit type (substitutions, insertions, and deletions have distinct preferences) and its distance from the nick.
- Chromatin accessibility at the target.

Machine-learning predictors (**PRIDICT**, **DeepPrime**, **Easy-Prime**) and design tools (**PrimeDesign**, **pegFinder**, **PnB Designer**) help rank candidate pegRNAs before testing. Prediction accuracy is moderate, so testing several pegRNAs per edit remains standard practice.

### Delivery

| Modality | Typical use | Notes |
| --- | --- | --- |
| Plasmid transfection | Cell culture | Simple; prolonged expression raises off-target risk |
| mRNA plus guide RNA (via LNP or electroporation) | Cells, in vivo liver | Transient expression; synthetic guides use chemical modifications |
| Ribonucleoprotein (RNP) | Primary cells, embryos | Short exposure, good specificity |
| AAV | In vivo, many tissues | About 4.7 kb capacity; BE and especially PE cargo often exceeds this, requiring **split-intein dual AAV** designs |
| LNP | In vivo liver (hepatic delivery) | Clinically used for liver-directed base editing |
| Engineered virus-like particles (eVLPs) | Cells, some in vivo targets | Package editor RNPs; transient delivery |
| Lentiviral vectors | Screens and stable lines | Not for therapeutic use because of integration and prolonged expression |

**Payload sizes (approximate):** SpCas9 coding sequence is about 4.1 kb. Base editors are about 5 kb or somewhat more. Prime editors are about 6 to 6.5 kb (PE2 and PEmax) or more. These sizes drive the use of compact Cas variants and split designs.

### Comparative Analysis

| Feature | Cas9 nuclease with HDR | CBE | ABE | Prime editor |
| --- | --- | --- | --- | --- |
| Primary lesion | DSB | Nick plus C deamination | Nick plus A deamination | Nick plus RT-templated flap |
| Donor template | Required for precise edits | None | None | Encoded in the pegRNA |
| Edit types | Any (with a donor) | C→T (and G→A on the opposite strand) | A→G (and T→C) | All 12 substitutions, small insertions, small deletions |
| Typical window | Cut site | About positions 4 to 8 | About positions 4 to 8, depending on version | Around the nick, roughly +1 to +30 |
| Indels | High (NHEJ) | Low | Very low | Low to moderate (higher with dual nicking) |
| Bystander edits | Not applicable | Common | Common | Not applicable |
| Cargo size | Smallest | Medium | Medium | Largest |
| Design complexity | Low to moderate | Low | Low | High (pegRNA optimization) |
| Typical efficiency | Variable | Often high | Often high | Variable; locus- and cell-dependent |
| Maturity | High | High (clinical stage) | High (clinical stage) | Growing (first clinical data reported) |

#### Substitution Coverage

| Substitution (and complement) | Base editing | Prime editing |
| --- | --- | --- |
| C→T (G→A) | CBE | Yes |
| A→G (T→C) | ABE | Yes |
| C→G (G→C) | CGBE and related glycosylase editors | Yes |
| C→A (G→T) | Glycosylase-based editors (lower purity) | Yes |
| A→C (T→G) | Emerging (A-to-Y type editors) | Yes |
| A→T (T→A) | Emerging, with limited efficiency | Yes |

#### Choosing an Editor

```mermaid
flowchart TD
    S["Define the intended edit"] --> Q1{"Single transition: C to T or A to G?"}
    Q1 -->|"Yes"| Q2{"Target base within a usable window, and bystanders tolerable?"}
    Q2 -->|"Yes"| BE["Use a base editor: CBE or ABE"]
    Q2 -->|"No"| PE["Use a prime editor"]
    Q1 -->|"No"| Q3{"Transversion, or small insertion or deletion?"}
    Q3 -->|"Yes"| PE
    Q3 -->|"No"| Q4{"Large insertion or deletion?"}
    Q4 -->|"Yes"| LG["Consider twinPE with integrase, or nuclease plus donor template"]
    Q4 -->|"No"| RV["Re-examine the goal; consider gene knockout or other strategies"]
```

### Quantifying Editing Outcomes

Three metrics are standard. Each is computed from amplicon next-generation sequencing (NGS) reads aligned to the reference.

$$\text{Editing efficiency (\%)} = \frac{N_{\text{reads with intended edit}}}{N_{\text{total aligned reads}}} \times 100$$



$$\text{Product purity (\%)} = \frac{N_{\text{reads with intended edit only}}}{N_{\text{reads with any substitution in the window}}} \times 100$$



$$\text{Edit:indel ratio} = \frac{N_{\text{intended edit reads}}}{N_{\text{indel reads}}}$$

**Practical points**

- Amplicons of roughly 150 to 300 bp cover the window; sequencing depth in the thousands of reads per sample is typical for confident detection of low-frequency alleles. Sequencing and PCR error set a noise floor (roughly 0.1% in many workflows).
- **CRISPResso2** supports base-editing and prime-editing quantification. **EditR** and similar tools estimate base-editing efficiency from Sanger traces, with lower sensitivity than NGS.
- Always include a mock-transfected or non-targeting control to define baseline error.
- For prime editing, also analyze for scaffold insertions, partial edits (editing without the full intended change), and indels.

### Experimental Workflow

1. **Define the edit** and confirm that the change achieves the intended biological effect (for example, check codon, splice, and regulatory consequences).
2. **Select the editor:** use the decision flow above.
3. **Design guides:** use tools such as BE-Designer or BE-Hive for base editors, and PrimeDesign, PRIDICT, or DeepPrime for pegRNAs. Test multiple candidates.
4. **Build constructs or order reagents:** cloned plasmids, in vitro-transcribed mRNA, or chemically synthesized guides.
5. **Deliver** to cells (transfection, electroporation, or viral delivery depending on cell type).
6. **Harvest genomic DNA** after a period typically in the range of 3 to 5 days for dividing cell lines.
7. **PCR-amplify** the target and sequence by NGS.
8. **Quantify** efficiency, purity, and indels as above.
9. **Assess off-targets:** predicted sites by targeted sequencing, and unbiased methods for therapeutic candidates.
10. **Validate function:** protein, RNA, or phenotype readouts and, where relevant, clonal isolation.

### Therapeutic and Applied Landscape

**Clinical-stage status changes quickly.** The following reflects information through mid-2026 and should be checked against current sources.

- **Ex vivo hematologic therapies:** Base editing of hematopoietic stem cells to raise fetal hemoglobin (for example, adenine base editing of γ-globin promoters) has entered clinical trials for sickle cell disease and β-thalassemia.
- **In vivo liver editing:** LNP-delivered adenine base editors targeting *PCSK9* (to lower LDL cholesterol) and other hepatic genes (for example, a program for alpha-1 antitrypsin deficiency) have reported early clinical data. Company ownership and program priorities have shifted (for example, reports of Eli Lilly acquiring Verve Therapeutics in 2025) [Unverified: current transaction and program status].
- **Personalized therapy:** The 2025 report of a bespoke base editing treatment for an infant with CPS1 deficiency demonstrated a rapid, patient-specific development pathway. It has prompted regulatory discussion about frameworks for individualized genetic medicines.
- **Prime editing:** An ex vivo prime-edited product for chronic granulomatous disease reached first-in-human testing and reported initial data in 2025. The sponsor subsequently reprioritized its pipeline toward other indications [Unverified: current clinical status]. Preclinical in vivo prime editing has been shown in mouse liver, brain, retina, and heart, often using dual-AAV or LNP delivery.
- **Agriculture and microbiology:** Base and prime editors are applied for trait engineering in crops and for strain engineering in microbes.
- **Functional genomics:** Base-editor and prime-editor screens test the effect of many single-nucleotide variants at scale, helping classify variants of uncertain significance.

### Limitations, Ethics, and Regulation

- **Reach limits:** Base editors cannot make most transversions or insertions and deletions. Prime editors are less efficient at some loci and need laborious pegRNA optimization.
- **Delivery:** Large editor size remains the main barrier to in vivo applications beyond the liver.
- **Unintended outcomes:** Bystander editing, RNA off-targets, Cas9-independent DNA off-targets, and (for PE) scaffold insertions all require measurement.
- **Heritable editing:** Editing of embryos or germline cells raises ethical and legal concerns. Many jurisdictions prohibit or heavily restrict it. Mosaicism and incomplete characterization of off-target effects are technical concerns.
- **Access and cost:** Individualized therapies raise questions of cost, equity, and regulatory pathways.
- **Intellectual property:** Licensing of base-editing and prime-editing technology is complex and varies by jurisdiction.

### Troubleshooting

| Symptom | Likely causes | Suggested actions |
| --- | --- | --- |
| Low base-editing efficiency | Target base outside the window; unfavorable sequence context; low expression | Re-pick the guide; try a deaminase with a different context preference; use a higher-activity editor (for example ABE8e); optimize delivery |
| High bystander editing | Multiple target bases in the window | Use a narrow-window variant; shift the window with a different PAM |
| Indels with CBE | Residual UNG activity | Use BE4max (two UGIs) or add Gam |
| No prime editing | PBS or RTT poorly designed; unstable pegRNA | Test PBS lengths of about 8 to 15 nt; use epegRNAs; try PE3 or PE5 |
| Edit appears and then decreases (reversion) | MMR resolves the heteroduplex toward the original sequence | Use PE4 or PE5 (MLH1dn) or add a second nick (PE3) |
| High indels with PE3 | Dual nicks acting like a DSB | Use PE3b or PE2 or PE4; move the second nick farther away |
| Scaffold insertions | RT reads through the scaffold | Redesign the RTT; check for scaffold-complementary sequence |
| Poor in vivo editing | Payload too large; low delivery efficiency | Use split-intein dual AAV, compact editors, or LNPs |

**Conclusion**

Base editing and prime editing extend genome engineering from cutting DNA to rewriting it. Base editors offer efficient, template-free conversion of specific bases and have reached clinical testing. Prime editors offer a far broader repertoire of edits, including all substitutions and small insertions and deletions, with strong specificity but greater design and delivery demands. Choosing between them depends on the edit type, window constraints, bystander tolerance, and delivery route. Continued progress in enzyme engineering, pegRNA stability, mismatch repair control, and delivery is steadily narrowing the remaining gaps.

**Related Topics**

- CRISPR-Cas9 mechanism, PAM specificity, and Cas9 variants (high-fidelity, PAM-relaxed)
- DNA repair pathways: NHEJ, HDR, BER, and MMR
- Directed evolution and phage-assisted continuous evolution (PACE)
- Delivery systems: AAV, LNP, eVLPs, and electroporation
- Off-target detection methods (Digenome-seq, CIRCLE-seq, GOTI, whole-genome sequencing)
- Programmable recombinases, integrases, and bridge recombinases for large insertions
- RNA editing with ADAR-based systems
- Mitochondrial genome editing (DdCBE and TALED)
- Gene therapy regulation, clinical trial design, and bioethics of heritable editing
- High-throughput variant functional screening with base and prime editors