## Histone Modifications


### Overview

**Histone modifications** are covalent chemical changes added to histone proteins, mostly on the N-terminal tails that protrude from the nucleosome core but also within the globular domains. They are also called histone post-translational modifications (PTMs). They alter chromatin structure directly (by changing charge or inter-nucleosome contacts) and indirectly (by creating binding sites for reader proteins that recruit effectors).

Three functional classes of proteins act on these marks:

| Class | Role | Examples |
| --- | --- | --- |
| **Writers** | Add a modification | Histone acetyltransferases (HATs), histone methyltransferases (HMTs), kinases, E3 ubiquitin ligases |
| **Erasers** | Remove a modification | Histone deacetylases (HDACs), histone demethylases (KDMs), phosphatases, deubiquitinases |
| **Readers** | Recognize and bind a mark | Bromodomains, chromodomains, PHD fingers, Tudor domains, PWWP domains, 14-3-3 proteins |

**Key Points**

- Modifications occur on specific residues (lysine, arginine, serine, threonine, tyrosine) and are regulated dynamically by writers and erasers.
- Lysine can be acetylated, methylated (mono-, di-, or tri-), ubiquitinated, SUMOylated, crotonylated, and more. Arginine can be methylated or citrullinated.
- The effect of a mark depends on its position, its methylation state, and the combination of nearby marks (crosstalk), not simply on the chemical group.
- Marks connect metabolism to chromatin, because many writers and erasers use metabolites (acetyl-CoA, S-adenosylmethionine, NAD⁺, α-ketoglutarate, ATP) as cofactors or substrates.
- The "histone code" is a useful hypothesis for combinatorial readout. Many marks have clear context-dependent functions, but a strict, universal code is not established.

### Nomenclature

Histone modifications are written as: **histone, residue, residue number, modification, (state)**.

| Notation | Meaning |
| --- | --- |
| H3K4me3 | Histone H3, lysine 4, trimethylated |
| H3K9ac | Histone H3, lysine 9, acetylated |
| H3S10ph | Histone H3, serine 10, phosphorylated |
| H2BK120ub1 | Histone H2B, lysine 120, monoubiquitinated |
| H4R3me2s | Histone H4, arginine 3, symmetrically dimethylated |
| H2AK119ub1 | Histone H2A, lysine 119, monoubiquitinated |

Residue numbering conventionally starts counting after the initiator methionine is removed, so the first residue (usually alanine in H3) is position 1. Numbering can differ between organisms and between variants, so check species-specific conventions.

### Major Types of Modification

#### Acetylation

Acetylation adds an acetyl group (from acetyl-CoA) to the ε-amino group of lysine, neutralizing its positive charge.

- **Writers**: GNAT family (GCN5/KAT2A, PCAF/KAT2B), MYST family (TIP60/KAT5, MOZ/KAT6A, MOF/KAT8), and CBP/p300 (KAT3A/B).
- **Erasers**: Class I (HDAC1, 2, 3, 8), class IIa and IIb (HDAC4 to 7, 9, 10), class IV (HDAC11) are zinc-dependent. Class III sirtuins (SIRT1 to 7) are NAD⁺-dependent.
- **Readers**: Bromodomains (for example, BRD4, TAF1, BRG1), and YEATS domains (which also bind crotonyl-lysine).
- **Effects**: Reduced charge weakens histone–DNA and inter-nucleosome interactions, generally promoting accessibility and transcription. H4K16ac in particular reduces fiber compaction in vitro.

#### Methylation

Methylation uses S-adenosylmethionine (SAM) as the methyl donor and does not change charge.

- **Lysine methylation**: mono- (me1), di- (me2), and tri-methylation (me3). Writers are mostly SET domain proteins; DOT1L is a notable non-SET lysine methyltransferase (H3K79).
- **Arginine methylation**: Mono-methyl, asymmetric dimethyl (me2a, by type I PRMTs such as PRMT1 and CARM1/PRMT4), and symmetric dimethyl (me2s, by type II PRMTs such as PRMT5).
- **Lysine demethylases**: LSD1/KDM1A (FAD-dependent amine oxidase; removes mono- and dimethyl but not trimethyl) and the Jumonji C (JmjC) domain family (Fe²⁺ and α-ketoglutarate-dependent; can remove trimethyl).
- **Readers**: Chromodomains (HP1, Polycomb CBX), PHD fingers (for example, ING proteins binding H3K4me3), Tudor domains, PWWP domains (H3K36me3), MBT domains, WD40 (for example, WDR5).
- **Effects**: Depend on site and degree (see the table below).

#### Phosphorylation

Phosphorylation adds a negatively charged phosphate group to serine, threonine, or tyrosine, using ATP.

- **Writers**: Aurora B (H3S10, H3S28), Haspin (H3T3), MSK1/2 (H3S10, H3S28 in signaling), ATM/ATR/DNA-PK (H2A.X S139), and others.
- **Erasers**: Protein phosphatases such as PP1 and PP2A.
- **Readers**: 14-3-3 proteins (H3S10ph), survivin (H3T3ph).
- **Effects**: Strongly associated with mitotic chromosome condensation, immediate-early gene activation, and the DNA damage response.

#### Ubiquitination

Ubiquitination attaches the 76-amino-acid protein ubiquitin, usually as a single moiety, to lysine.

- **H2AK119ub1**: Written by PRC1 (RING1A/B); associated with Polycomb repression. Removed by BAP1 (as part of the PR-DUB complex).
- **H2BK120ub1** (H2BK123ub1 in yeast): Written by RNF20/RNF40 (Bre1 in yeast); associated with transcription elongation and with promoting H3K4 and H3K79 methylation. Removed by USP22 (in SAGA) and other DUBs.
- **H2AK13/K15ub**: Written by RNF8 and RNF168 after DNA breaks; recruits 53BP1 and BRCA1 complexes.

#### Other Modifications

| Modification | Example | Notes |
| --- | --- | --- |
| **SUMOylation** | H4K12, H2A/H2B sites | Generally repressive; competes with acetylation and ubiquitination |
| **ADP-ribosylation** | H3S10, H2BS6 (by PARP1/2 with HPF1) | DNA damage signaling and chromatin relaxation |
| **Crotonylation** (Kcr) | H3K18cr | Associated with active promoters and enhancers; read by YEATS domains |
| **Butyrylation, propionylation** | Lysine residues | Acyl-CoA-linked; metabolic connection |
| **β-hydroxybutyrylation** (Kbhb) | H3K9bhb | Linked to ketone body levels and fasting responses |
| **Lactylation** (Kla) | H3K18la | Reported to link glycolytic lactate to gene activation |
| **O-GlcNAcylation** | H2B S112 | Linked to nutrient sensing and H2B ubiquitination |
| **Citrullination** | H3R2, R8, R17, R26 | Converts arginine to citrulline (by PAD4), removes charge; linked to NET formation |
| **Proline isomerization** | H3P38 | Cis-trans switching; influences H3K36 methylation |
| **Histone clipping** | H3 N-terminal cleavage | Irreversible; reported in differentiation and senescence |

The functional roles of some newer acylations (for example, lactylation) are still being established and may vary by context.

### Key Marks and Their Functions

| Mark | Typical location | Writer | Eraser | Associated function |
| --- | --- | --- | --- | --- |
| **H3K4me3** | Active promoters (at the TSS) | MLL/SET1 (COMPASS) family | KDM5 family | Transcription initiation; poised promoters (with H3K27me3 in bivalent states) |
| **H3K4me1** | Enhancers | MLL3/MLL4 (KMT2C/D) | LSD1 | Primed and active enhancers |
| **H3K27ac** | Active enhancers and promoters | CBP/p300 | HDACs | Marks active regulatory elements |
| **H3K36me3** | Gene bodies of transcribed genes | SETD2 | KDM4A/B/C | Suppresses cryptic transcription; recruits DNMT3B and splicing and repair factors |
| **H3K36me2** | Intergenic regions, broad domains | NSD1/2, ASH1L | KDM2A | Recruits DNMT3A; counteracts H3K27me3 spread |
| **H3K79me2/3** | Gene bodies | DOT1L | None identified (no clear eraser) | Transcription elongation; leukemia (MLL fusions) |
| **H3K9me2/3** | Heterochromatin, repeats, silenced genes | SUV39H1/2, SETDB1, G9a/GLP | KDM3, KDM4 | Binding site for HP1; silencing |
| **H3K27me3** | Facultative heterochromatin, Polycomb targets | EZH2/EZH1 (PRC2) | KDM6A/B (UTX, JMJD3) | Developmental gene silencing, X inactivation |
| **H4K20me1** | Gene bodies, mitotic chromosomes | SETD8/PR-Set7 | PHF8 | Mitotic condensation, replication origin licensing, DNA damage |
| **H4K20me3** | Pericentromeric heterochromatin | SUV4-20H1/2 | Not clearly defined | Heterochromatin compaction |
| **H4K16ac** | Open chromatin, promoters | MOF (KAT8) | SIRT1, HDAC3 | Reduces compaction; dosage compensation in *Drosophila* |
| **H3S10ph** | Mitotic chromosomes; immediate-early gene promoters | Aurora B; MSK1/2 | PP1 | Mitotic condensation (phospho-methyl switch with H3K9me3); transcription activation |
| **H3T3ph** | Centromeres in mitosis | Haspin | PP1/PP2A | Chromosomal passenger complex recruitment |
| **H2A.X S139ph (γH2AX)** | Double-strand break flanks | ATM/ATR/DNA-PK | PP2A, WIP1 | DNA damage signaling |
| **H2AK119ub1** | Polycomb targets | PRC1 (RING1A/B) | BAP1 | Silencing; recruits PRC2 in variant PRC1 pathways |
| **H2BK120ub1** | Transcribed gene bodies | RNF20/RNF40 | USP22 | Elongation; trans-histone crosstalk with H3K4me3 and H3K79me |
| **H3.3 S31ph** | Enhancers, mitotic chromosomes | Reported kinases include CHK1 | Not defined | Stimulus-responsive transcription in some contexts |

Because experimentally defined functions vary with cell type and genomic context, the table lists typical, not exclusive, associations.

### Mechanisms of Action

#### Direct (Cis) Effects on Chromatin Structure

- **Charge change**: Acetylation and phosphorylation alter the electrostatic interactions that stabilize nucleosomes and fibers.
- **Inter-nucleosome contacts**: H4K16ac disrupts contact between the H4 tail and the acidic patch of the neighboring nucleosome.
- **Nucleosome stability**: Some globular-domain marks (for example, H3K56ac, H3K122ac, and H3K64 methylation) change DNA-histone contacts near the entry-exit point or dyad, affecting unwrapping and eviction.

#### Indirect Effects via Reader Proteins

Readers recognize the mark and its surrounding sequence with specificity that depends on both the modification state and the neighboring residues. For example, HP1 chromodomains form an aromatic cage that binds H3K9me2/3 but not unmodified H3K9. Readers then recruit effector complexes (remodelers, additional writers, transcription machinery).

#### Crosstalk Between Modifications

Marks interact in several ways:

- **Cis crosstalk (same tail)**: The H3S10 phosphorylation next to H3K9me3 reduces HP1 binding (the phospho-methyl switch).
- **Trans crosstalk (different histones)**: H2BK120ub1 stimulates H3K4 and H3K79 methylation.
- **Competitive crosstalk**: The same lysine can be acetylated, methylated, or ubiquitinated, and only one can occupy it at a time. For example, H3K27ac and H3K27me3 are mutually exclusive on the same residue, and H3K9ac and H3K9me3 as well.
- **Read-write feedback**: PRC2's EED subunit binds H3K27me3 and allosterically activates EZH2.
- **Cross-regulation**: H3K4me3 inhibits PRC2 activity on the same tail in vitro, and H3K36me3 inhibits PRC2 activity as well.

```mermaid
flowchart TD
    A["Metabolic state: acetyl-CoA, SAM, NAD+, alpha-KG"] --> B["Writers: HAT, HMT, kinase, E3 ligase"]
    B --> C["Mark placed on histone residue"]
    C --> D["Reader protein binds mark"]
    D --> E["Effector recruitment: remodeler, additional writers, polymerase"]
    E --> F["Chromatin state changes: accessibility, compaction, transcription"]
    F --> G["Eraser: HDAC, KDM, phosphatase, DUB"]
    G --> H["Mark removed"]
    H --> B
    C --> I["Mark crosstalk with neighboring marks"]
    I --> D
```

### Writers, Readers, and Erasers: Domain Map

| Reader domain | Binds | Example proteins |
| --- | --- | --- |
| Bromodomain | Acetyl-lysine | BRD2, BRD3, BRD4, BRDT, TAF1, CBP |
| YEATS | Acetyl- and crotonyl-lysine | AF9, ENL, YEATS2 |
| Chromodomain | Methyl-lysine (H3K9me, H3K27me) | HP1 (CBX1/3/5), Polycomb CBX2/4/6/7/8, CHD1 |
| Tudor and double Tudor | Methyl-lysine, methyl-arginine | 53BP1, UHRF1, SMN |
| PHD finger | H3K4me3, unmodified H3K4, others | TAF3, ING2, BPTF, UHRF1 |
| PWWP | H3K36me3, H3K36me2 | DNMT3A/B, LEDGF, NSD proteins |
| MBT | Mono- and dimethyl-lysine | L3MBTL1 |
| WD40 (WDR5) | H3R2 and H3K4 regions | WDR5 in COMPASS |
| 14-3-3 | Phospho-serine | 14-3-3 proteins |
| BRCT, FHA | Phosphorylated residues | MDC1 (γH2AX through BRCT) |

### Metabolic Links

Many chromatin enzymes depend on central metabolites, which links cell state to gene regulation:

| Metabolite | Used by | Link |
| --- | --- | --- |
| Acetyl-CoA | HATs | Nuclear and cytoplasmic acetyl-CoA levels (from ATP-citrate lyase or ACSS2) influence histone acetylation |
| SAM (S-adenosylmethionine) | Methyltransferases | Methionine and one-carbon metabolism affect methylation; SAH (S-adenosylhomocysteine) inhibits |
| NAD⁺ | Sirtuins, PARPs | Energy and redox state influence deacetylation |
| α-ketoglutarate, Fe²⁺, O₂ | JmjC demethylases, TET enzymes | Tricarboxylic acid cycle status affects demethylation |
| 2-hydroxyglutarate (from mutant IDH1/2) | Inhibits α-KG-dependent enzymes | Causes hypermethylation phenotypes in some gliomas and leukemias |
| Succinate, fumarate | Inhibit α-KG-dependent enzymes | Accumulate in some tumors |
| UDP-GlcNAc | OGT | Links hexosamine pathway to O-GlcNAcylation |
| Lactate | Lactylation writers (for example, p300) | Reported link between glycolysis and histone lactylation |

### Dynamics and Turnover

Turnover rates vary by modification:

- **Acetylation**: Fast, with half-lives of minutes at many sites (due to rapid HAT and HDAC cycling).
- **Phosphorylation**: Very fast, often seconds to minutes during signaling, and cell-cycle regulated.
- **Methylation**: Slower; some marks (for example, H3K9me3 at heterochromatin) are stable over cell divisions, and others (H3K4me3 at promoters) turn over more rapidly in response to transcription.
- **Inheritance through replication**: Parental histones are segregated to the daughter strands, and read-write feedback can restore marks on newly incorporated histones. Newly synthesized H4 is acetylated at K5 and K12 before deposition and then deacetylated.

### Experimental Methods

| Method | Use |
| --- | --- |
| **Western blot with modification-specific antibodies** | Bulk level of a mark |
| **ChIP-seq, CUT&RUN, CUT&Tag** | Genome-wide distribution of a mark |
| **Histone mass spectrometry (bottom-up, middle-down, top-down)** | Unbiased identification and quantification of PTMs, including combinations on the same tail |
| **Peptide arrays and nucleosome arrays** | Test antibody specificity and reader binding |
| **In vitro enzymatic assays** | Measure writer or eraser activity on peptides and reconstituted nucleosomes |
| **Chemical inhibitors and degraders** | Test function (for example, HDAC inhibitors, EZH2 inhibitors, BET inhibitors, DOT1L inhibitors) |
| **Histone mutagenesis (K to R, K to Q, K to M)** | Test residue function; K to R prevents acetylation and methylation, K to Q is a crude acetyl-mimic |
| **Quantitative spike-in ChIP-seq** | Compare global changes between conditions |
| **ChromHMM, Segway** | Segment the genome into chromatin states from combinations of marks |
| **Single-cell CUT&Tag, scChIP-seq** | Distribution of marks in individual cells |

**Example: Antibody Validation**

Many commercial antibodies cross-react with related modifications (for example, H3K9me2 versus H3K9me3, or H3K27me3 versus H3K9me3). Good practice includes testing on peptide arrays, performing peptide competition, using cells with the relevant writer knocked out, and checking that peaks fall in expected regions. Lot-to-lot variation is common.

### Worked Example: Enrichment of a Mark at Active Versus Silent Promoters

Suppose ChIP-qPCR measures H3K4me3 at two promoters, normalized as percent of input.

$$\%\text{Input} = 100 \times 2^{\,(C_t^{\text{adj. input}} - C_t^{\text{IP}})}$$

Here the input is diluted (for example, 1% of input), so the input Ct is adjusted by subtracting $\log_2$ of the dilution factor:

$$C_t^{\text{adj. input}} = C_t^{\text{input}} - \log_2(\text{dilution factor})$$

**Example**

For a 1% input (dilution factor 100), with $C_t^{\text{input}} = 24.0$ and $C_t^{\text{IP}} = 26.0$ at an active promoter:

$$C_t^{\text{adj. input}} = 24.0 - \log_2(100) \approx 24.0 - 6.64 = 17.36$$



$$\%\text{Input} = 100 \times 2^{(17.36 - 26.0)} = 100 \times 2^{-8.64} \approx 0.25\%$$

At a silent promoter with $C_t^{\text{IP}} = 31.0$:

$$\%\text{Input} = 100 \times 2^{(17.36 - 31.0)} = 100 \times 2^{-13.64} \approx 0.0079\%$$

The ratio is about $2^{5} = 32$-fold higher H3K4me3 at the active promoter. These values are illustrative. Real experiments require replicates, a negative control region, and an IgG control.

```python
import math


def percent_input(ct_input, ct_ip, dilution_factor=100):
    adj_input = ct_input - math.log2(dilution_factor)
    return 100 * 2 ** (adj_input - ct_ip)


active = percent_input(24.0, 26.0)
silent = percent_input(24.0, 31.0)

print(f"Active promoter:  {active:.4f} % input")
print(f"Silent promoter:  {silent:.4f} % input")
print(f"Fold difference:  {active / silent:.1f}")
```

**Output**



```
Active promoter:  0.2500 % input
Silent promoter:  0.0078 % input
Fold difference:  32.0
```

### Chromatin States Defined by Mark Combinations

| State | Typical marks | Typical annotation |
| --- | --- | --- |
| Active promoter | H3K4me3, H3K27ac, H3K9ac | Transcription start sites of expressed genes |
| Strong enhancer | H3K4me1, H3K27ac | Active distal regulatory elements |
| Poised enhancer | H3K4me1, H3K27me3 | Developmental enhancers |
| Transcribed gene body | H3K36me3, H3K79me2 | Elongating polymerase |
| Bivalent promoter | H3K4me3 and H3K27me3 | Developmental genes in stem cells |
| Polycomb-repressed | H3K27me3, H2AK119ub1 | Facultative heterochromatin |
| Constitutive heterochromatin | H3K9me3, H4K20me3 | Repeats, pericentromeres |
| Quiescent | Few detectable marks | Gene-poor, low-signal regions |

### Roles in Biological Processes

- **Transcription**: Promoter H3K4me3 and acetylation, gene body H3K36me3, and enhancer H3K4me1 and H3K27ac organize initiation and elongation.
- **DNA repair**: γH2AX, H2AK13/K15ub, H4K20 methylation, and H4K16 deacetylation coordinate repair pathway choice between homologous recombination and non-homologous end joining.
- **Mitosis**: H3S10ph, H3S28ph, H3T3ph, and H3T11ph help regulate condensation and chromosome passenger complex localization.
- **Development and differentiation**: Dynamic rewriting of H3K27me3, H3K4me3, and enhancer marks guides cell fate decisions.
- **Dosage compensation**: H4K16ac (*Drosophila* male X) and H3K27me3 (mammalian inactive X) mark compensated chromosomes.
- **Genomic imprinting**: H3K9me3 and H3K27me3 are associated with imprinted alleles, working with DNA methylation.
- **Metabolic and environmental response**: Histone marks respond to nutrient state, hypoxia, and stress.

### Histone Modifications in Disease and Therapy

| Context | Example | Notes |
| --- | --- | --- |
| Cancer: writers | *EZH2* gain-of-function (Y641 mutants) in lymphoma; *MLL* rearrangements in leukemia; *NSD2* mutations or overexpression | Altered H3K27me3, H3K79me, or H3K36me2 |
| Cancer: erasers | *KDM6A* (UTX) loss in bladder cancer; *KDM5* overexpression in some tumors | Altered methylation landscapes |
| Cancer: histone mutations | H3.3 K27M, G34R/V, K36M | Oncohistones that disrupt writer enzymes |
| Cancer: metabolism | Mutant *IDH1/2* producing 2-hydroxyglutarate | Inhibits demethylases, causes hypermethylation |
| Neurodevelopmental disorders | Kabuki syndrome (*KMT2D*, *KDM6A*), Rubinstein–Taybi syndrome (*CREBBP*, *EP300*), Kleefstra syndrome (*EHMT1*), Sotos syndrome (*NSD1*) | Mutations in writers and erasers |
| Infection | HIV latency involves HDAC-mediated silencing | HDAC inhibitors tested for latency reversal |
| Autoimmunity and inflammation | PAD4-mediated citrullination in neutrophil extracellular traps | Linked to some autoimmune diseases |

**Epigenetic drugs (examples)**

- HDAC inhibitors: vorinostat, romidepsin, belinostat, panobinostat (approved for certain lymphomas and myeloma).
- EZH2 inhibitor: tazemetostat (approved for epithelioid sarcoma and follicular lymphoma).
- BET bromodomain inhibitors: several in clinical trials; none broadly approved to date, to my knowledge as of my training data, so verify the current status.
- DOT1L inhibitor: pinometostat (investigated in MLL-rearranged leukemia).
- IDH inhibitors: ivosidenib and enasidenib (approved for IDH-mutant leukemia).

Regulatory status changes over time, so current approvals should be checked against up-to-date sources.

### Common Misconceptions

- **"Acetylation always activates and methylation always represses."** Methylation effects depend on site and degree: H3K4me3, H3K36me3, and H3K79me are associated with activity, whereas H3K9me3 and H3K27me3 are associated with repression. Acetylation is generally permissive, but exceptions exist.
- **"Marks are the cause of gene expression changes."** In many cases, marks are both cause and consequence, and some are deposited after transcription begins. Establishing causality requires targeted perturbation, such as dCas9-fused writers or erasers.
- **"The histone code is a simple lookup table."** Marks act combinatorially, and readers often recognize several features at once.
- **"Marks are stable epigenetic memory."** Most marks turn over rapidly. Memory requires read-write feedback, DNA methylation, and other reinforcement.
- **"K to Q mutations perfectly mimic acetylation."** They only partially mimic the neutralized charge and miss other features, so results should be interpreted carefully.
- **"Histone mark ChIP-seq peaks indicate function."** Peaks indicate the presence of a mark, not necessarily that it is functionally required.

**Conclusion**

Histone modifications form a dynamic regulatory layer in which writers, erasers, and readers interpret and modify the nucleosome surface. Acetylation, methylation, phosphorylation, ubiquitination, and a growing list of acylations act through direct structural effects and through reader-mediated recruitment, and they cross-regulate one another. They connect metabolism to gene expression, coordinate transcription, repair, and mitosis, and are frequently disrupted in cancer and developmental disease, which makes them targets for therapy. Open questions include how causal individual marks are, how marks are inherited across divisions, and what roles newer acylations play.

**Related Topics**

- Nucleosome structure and histone octamer assembly
- Histone variants and their chaperones
- The histone code hypothesis and reader domains
- Histone acetyltransferases and deacetylases
- Histone methyltransferases and demethylases
- Polycomb and Trithorax group complexes
- Bivalent chromatin and pluripotency
- Chromatin accessibility assays (ATAC-seq, DNase-seq)
- ChIP-seq, CUT&Tag, and quantitative analysis of marks
- Epigenome editing with dCas9 fusions
- Oncohistones and metabolic epigenetics
- DNA methylation and its crosstalk with histone marks
- Epigenetic drugs (HDAC, EZH2, BET, DOT1L, IDH inhibitors)
- Mass spectrometry-based histone proteomics