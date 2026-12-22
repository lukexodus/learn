## Polycomb and Trithorax Groups


### Overview

The **Polycomb group (PcG)** and **Trithorax group (TrxG)** are two sets of evolutionarily conserved chromatin regulators that maintain, rather than initiate, transcriptional states of developmentally important genes. PcG proteins maintain gene **repression**, and TrxG proteins maintain gene **activation** (or counteract Polycomb-mediated silencing).

The groups were first defined by genetics in *Drosophila melanogaster*:

- **Polycomb (Pc)** mutants show homeotic transformations in which segments develop with posterior identity (for example, extra sex combs on the second and third legs of male flies). The cause is derepression of Hox genes outside their normal domains.
- **Trithorax (trx)** mutants show the opposite kind of transformation, with anterior-like identity, because Hox genes fail to stay active.

Hox gene expression boundaries are set early by transient gap and pair-rule transcription factors. PcG and TrxG proteins then **remember** these on or off states through many cell divisions, long after the initiating factors disappear. This is called **cellular memory** of transcriptional state.

**Key Points**

- PcG proteins form two major complexes, **PRC1** and **PRC2**, with distinct enzymatic activities: H2AK119 monoubiquitination (PRC1) and H3K27 methylation (PRC2).
- TrxG proteins include H3K4 methyltransferases (MLL/COMPASS family), the SWI/SNF (BAF) chromatin remodeler, and the H3K27 demethylases UTX and JMJD3. They counteract PcG repression.
- PcG and TrxG act through **Polycomb/Trithorax response elements (PRE/TREs)** in *Drosophila*. In mammals, **CpG islands** play a central role in PcG recruitment.
- Both groups are among the most frequently mutated chromatin regulators in cancer and developmental disorders.
- The model of PcG and TrxG as simple opposing "off" and "on" switches is a useful simplification. Many TrxG proteins are general activators or remodelers, and recruitment mechanisms differ across species.

### Polycomb Repressive Complex 2 (PRC2)

#### Core Composition

PRC2 is the **writer** of H3K27 methylation. Its four core subunits are:

| Subunit | Function |
| --- | --- |
| **EZH2** (or paralog **EZH1**) | Catalytic SET-domain methyltransferase; mono-, di-, and trimethylates H3K27 using SAM |
| **EED** | WD40 protein with an aromatic cage that binds H3K27me3; allosterically stimulates EZH2 |
| **SUZ12** | Scaffold; required for catalytic activity and nucleosome binding |
| **RBBP4/7** (RbAp48/46) | Histone-binding WD40 proteins |

EZH2 is inactive without EED and SUZ12, which is why the trimeric core is the minimal functional unit *in vitro*.

#### Accessory Subunits and Subtypes

| Subtype | Accessory proteins | Notes |
| --- | --- | --- |
| **PRC2.1** | PCL proteins (PHF1, MTF2, PHF19), EPOP, PALI1/2 | PCL proteins contain Tudor and PHD domains; MTF2 and others bind unmethylated CpG-rich DNA and aid recruitment |
| **PRC2.2** | JARID2, AEBP2 | JARID2 is methylated and ubiquitin-binding; AEBP2 and JARID2 link PRC2 to H2AK119ub1 deposited by PRC1 |

#### Read-Write Mechanism

EED binds H3K27me3 and allosterically activates EZH2, creating **positive feedback** that spreads the mark to neighboring nucleosomes. This feedback is considered a central mechanism for propagating H3K27me3 domains and helps explain how the mark is restored after DNA replication.

#### Regulation of PRC2 Activity

- **Antagonism by active marks**: H3K4me3 and H3K36me2/3 on the same H3 tail inhibit PRC2 activity.
- **RNA binding**: PRC2 binds RNA promiscuously, including nascent transcripts. RNA appears to inhibit PRC2 on chromatin, and models of how RNA affects recruitment are debated **[Unverified]**.
- **Phosphorylation**: AKT phosphorylation of EZH2 (S21) reduces its methyltransferase activity.
- **CpG island sensing**: PRC2.1 subunits bind unmethylated, GC-rich DNA, and this is a dominant targeting route in mammals.

### Polycomb Repressive Complex 1 (PRC1)

#### Core Composition

PRC1 is the **writer of H2AK119ub1** (monoubiquitination of histone H2A at lysine 119) via its RING1A/B E3 ligase subunit.

| Component | Function |
| --- | --- |
| **RING1A/RING1B (RNF2)** | Catalytic E3 ubiquitin ligase |
| **PCGF1–6** (six paralogs) | Partner of RING1; determines complex identity and activity |
| **CBX2, 4, 6, 7, 8** | Chromodomain readers of H3K27me3 (in canonical PRC1) |
| **PHC1–3** | Polyhomeotic homologs; SAM domains polymerize and promote compaction |
| **KDM2B, RYBP/YAF2, PCGF1, BCOR** | Variant PRC1 components |

#### Canonical vs Variant PRC1

| Feature | Canonical PRC1 (cPRC1) | Variant PRC1 (vPRC1) |
| --- | --- | --- |
| PCGF subunits | PCGF2 or PCGF4 | PCGF1, 3, 5, 6 |
| Reader/targeting subunit | CBX protein (binds H3K27me3) | RYBP or YAF2 (instead of CBX) |
| Recruitment | Follows PRC2 and H3K27me3 | Can be recruited independently, for example by KDM2B to unmethylated CpG islands |
| H2AK119ub1 activity | Relatively low | High |
| Chromatin compaction | Strong (via CBX and PHC) | Weaker |

#### Mechanisms of Repression

- **Ubiquitination**: H2AK119ub1 can recruit PRC2.2 (through JARID2 and AEBP2) and may inhibit transcription elongation and the recruitment of some activators.
- **Chromatin compaction**: cPRC1 compacts nucleosome arrays through CBX proteins and PHC SAM-domain polymerization.
- **3D organization**: PRC1 contributes to long-range interactions between Polycomb target loci, for example Hox cluster contacts, and to "Polycomb bodies" (foci).
- **Condensate behavior**: CBX2 and PHC proteins can undergo phase separation *in vitro* and in cells. The importance of condensate formation for repression *in vivo* is **[Unverified]** and under active investigation.

### Other Polycomb Components

| Complex | Components | Role |
| --- | --- | --- |
| **PR-DUB (Polycomb repressive deubiquitinase)** | BAP1, ASXL1/2/3 | Removes H2AK119ub1; tempers PRC1 activity. Its tumor suppressor mutations (for example, *BAP1* in mesothelioma and uveal melanoma, *ASXL1* in myeloid neoplasms) link Polycomb dynamics to cancer |
| **PhoRC (*Drosophila*)** | Pho/Phol, Sfmbt | Pho is a DNA-binding PcG protein that binds PREs |
| **Pcl/PHF proteins** | PHF1, MTF2, PHF19 | Targeting subunits of PRC2.1 |
| **Mammalian Pho homologs** | YY1 | Proposed role in recruitment, but its role in mammalian PcG targeting is less clear than Pho's in flies |

### Targeting in Flies and Mammals

| Feature | *Drosophila* | Mammals |
| --- | --- | --- |
| Recruitment elements | PREs, a few hundred bp with motifs for Pho, GAGA factor, Zeste, Spps, and others | CpG islands (unmethylated, GC-rich), often with low transcription |
| Key DNA-binding factors | Pho, Phol, GAF, Zeste, Cg | None dominant; recruitment involves CpG-binding subunits (MTF2, KDM2B), transcription factor interactions, and RNA |
| Sequence determinants | Defined motifs | Absence of activating transcription factor binding and of H3K4me3 and H3K36me favors PRC2 occupancy |
| Reporter behavior | PRE sequences can repress reporters at ectopic sites | Isolated CpG islands can recruit PRC1/PRC2 in some contexts |

A widely held mammalian model is that PRC2 samples CpG-rich promoters by default and accumulates at genes that are not strongly transcribed, so that **transcription itself antagonizes Polycomb occupancy** (through H3K4me3, H3K36me3, and elongation-coupled factors).

```mermaid
flowchart TD
    A["Unmethylated CpG island, low transcription"] --> B["PRC2.1 binding via MTF2 / PCL proteins"]
    A --> C["Variant PRC1 binding via KDM2B"]
    C --> D["H2AK119ub1 deposited by RING1A/B"]
    D --> E["JARID2 / AEBP2 recruit PRC2.2"]
    B --> F["EZH2 deposits H3K27me3"]
    E --> F
    F --> G["EED binds H3K27me3 and stimulates EZH2"]
    G --> H["Spreading of H3K27me3 domain"]
    F --> I["CBX in canonical PRC1 binds H3K27me3"]
    I --> J["Chromatin compaction, long-range contacts, repression"]
```

### Trithorax Group (TrxG)

TrxG is a functionally defined group rather than a single biochemical entity. Its members fall into several classes:

| Class | Examples | Activity |
| --- | --- | --- |
| **H3K4 methyltransferases (COMPASS family)** | *Drosophila* Trx, Trr, dSet1. Mammalian MLL1/KMT2A, MLL2/KMT2B, MLL3/KMT2C, MLL4/KMT2D, SETD1A/B | Deposit H3K4me1/2/3, antagonizing PRC2 |
| **ATP-dependent remodelers** | Brahma (BRM) complex in flies; mammalian SWI/SNF (BAF/PBAF) | Evict Polycomb complexes and open chromatin |
| **H3K27 demethylases** | UTX/KDM6A, JMJD3/KDM6B | Remove H3K27me3 |
| **H3K36 methyltransferases** | Ash1 (flies), NSD1/2, ASH1L | H3K36me2 antagonizes PRC2 |
| **Histone acetyltransferases** | CBP/p300 (Nejire in flies) | H3K27ac, which excludes H3K27me3 on the same residue |
| **Other** | Ash2, Wdr5, Rbbp5 (COMPASS core), Menin, Kismet/CHD7 | Support MLL/COMPASS activity or opening |

#### The MLL/COMPASS Complexes

MLL1 and MLL2 complexes share core subunits: **WDR5, RBBP5, ASH2L, and DPY30** (the WRAD module), along with **Menin** and other subunit-specific partners. The SET domain methylates H3K4, and WRAD stimulates catalytic activity. MLL3/MLL4 complexes (with UTX, PTIP, PA1, and NCOA6) are major writers of H3K4me1 at enhancers.

- **MLL1 (KMT2A)** is required for Hox gene maintenance and is a frequent target of chromosomal translocations in leukemia.
- **MLL fusion proteins** (for example, MLL–AF9, MLL–AF4, MLL–ENL) retain the N-terminal DNA-binding region, lose the SET domain, and recruit transcription elongation complexes (such as the super elongation complex and DOT1L). They drive aberrant H3K79 methylation and expression of *HOXA9* and *MEIS1*.

### Antagonism and Balance Between PcG and TrxG

Mechanisms by which the two groups oppose each other:

1. **Mutually exclusive marks on the same residue**: H3K27me3 (PcG) and H3K27ac (CBP/p300, TrxG) cannot coexist on the same lysine.
2. **Cross-inhibition on the same tail**: H3K4me3 and H3K36me3 inhibit PRC2 activity.
3. **Demethylation**: UTX and JMJD3 remove H3K27me3. KDM5 and LSD1 remove H3K4 methylation.
4. **Remodeling**: BAF complexes can evict PRC1 and PRC2 from chromatin, and loss of the SMARCB1 subunit shifts the balance toward Polycomb.
5. **Competition for DNA elements**: In flies, PRE/TRE elements bind both PcG and TrxG proteins, and the state depends on transcriptional history.

**Bivalent chromatin**: In embryonic stem cells, promoters of many developmental regulators carry both H3K4me3 and H3K27me3. These genes are generally low in expression and "poised" to resolve into an active (loss of H3K27me3) or silent (loss of H3K4me3) state at differentiation. Whether bivalency occurs on the same nucleosome, on the two copies of H3 within a nucleosome (asymmetric), or on different alleles or cells within a population has been debated. Sequential ChIP and mass spectrometry experiments support the presence of both marks on individual nucleosomes in some conditions, but this is not universal.

### Epigenetic Memory Across Cell Division

PcG and TrxG regulation is a classic example of epigenetic inheritance. Proposed mechanisms:

- **Read-write feedback**: PRC2 (EED) reads H3K27me3 and writes more, restoring marks on newly incorporated nucleosomes after replication.
- **Parental histone recycling**: Old histones carrying marks segregate to both daughter strands and seed re-methylation of neighbors.
- **DNA elements**: PRE-like sequences or CpG islands retain Polycomb binding capacity across replication.
- **Competition between activation and repression**: Each state tends to reinforce itself through feedback, so a locus tends to remain in the state it was in.
- **Dilution**: Newly deposited histones dilute the mark by half at each replication, and the restoration rate has to exceed this dilution for stable inheritance.

A simple kinetic description for the fraction $m$ of nucleosomes carrying H3K27me3 across divisions:

$$m_{n+1} = \frac{m_n}{2} + \left(1 - \frac{m_n}{2}\right) p$$

where $m_n$ is the fraction after division $n$, the term $m_n/2$ represents parental methylated histones retained (half of the nucleosomes on each daughter strand are old), and $p$ is the probability that a newly assembled, unmethylated nucleosome is re-methylated before the next division. At steady state $m^* = m_{n+1} = m_n$:

$$m^* = \frac{p}{\tfrac{1}{2} + \tfrac{p}{2}} = \frac{2p}{1+p}$$

**Example**

If $p = 0.8$, then $m^* = \frac{2 \times 0.8}{1.8} \approx 0.89$. If $p = 0.2$, then $m^* = \frac{0.4}{1.2} \approx 0.33$. A strong read-write feedback (large $p$) therefore maintains a high mark level, while weak feedback leads to substantial loss. This is a simplified, illustrative model that ignores cooperativity, spreading, and bistability, which real systems exhibit.

```python
def steady_state(p):
    return 2 * p / (1 + p)


def simulate(p, m0=1.0, divisions=10):
    m = m0
    history = [m]
    for _ in range(divisions):
        m = m / 2 + (1 - m / 2) * p
        history.append(m)
    return history


for p in (0.2, 0.5, 0.8):
    traj = simulate(p)
    print(f"p={p}: final m = {traj[-1]:.3f}, steady state = {steady_state(p):.3f}")
```

**Output**



```
p=0.2: final m = 0.333, steady state = 0.333
p=0.5: final m = 0.667, steady state = 0.667
p=0.8: final m = 0.889, steady state = 0.889
```

### Biological Functions

#### Hox Gene Regulation and Body Patterning

PcG and TrxG maintain the spatial expression boundaries of Hox genes along the anterior-posterior axis. In flies, the Bithorax and Antennapedia complexes carry extensive PRE/TRE elements. In mammals, Hox clusters are covered by H3K27me3 and H2AK119ub1 in cells where they are silent.

#### Stem Cell Pluripotency and Differentiation

PRC2 represses lineage-specifying genes in embryonic stem cells while allowing self-renewal. PRC2 and PRC1 knockouts are early embryonic lethal in mice (for example, *Ezh2*, *Eed*, *Suz12*, *Ring1b*). In differentiation, Polycomb targets are selectively activated or maintained silent according to lineage.

#### X-Chromosome Inactivation

*Xist* RNA recruits PRC1 (through hnRNPK and PCGF3/5) and then PRC2, leading to H2AK119ub1 and H3K27me3 enrichment across the inactive X. Polycomb marks are part of the layered silencing, alongside DNA methylation and macroH2A.

#### Genomic Imprinting

PRC2 maintains H3K27me3-dependent (non-canonical) imprinting at some loci, particularly in the placenta and extra-embryonic tissues.

#### Cell Cycle, Senescence, and Aging

PRC1 (through BMI1) represses the *INK4a/ARF* locus (*CDKN2A*), which encodes p16 and p14/p19 tumor suppressors. Loss of Polycomb repression at this locus promotes senescence.

#### Neurogenesis and Tissue Homeostasis

PcG and TrxG regulate neural progenitor competence, hematopoietic stem cell maintenance (BMI1, EZH2), and muscle and skin differentiation.

#### Plants

Plants use analogous Polycomb machinery, for example repression of *FLC* during vernalization by PRC2 (VRN2 and CLF/SWN) and PHD-PRC2 complexes, and seed development control by the FIS-PRC2 complex.

### Experimental Methods

| Method | Use |
| --- | --- |
| **ChIP-seq, CUT&RUN, CUT&Tag** | Genome-wide maps of H3K27me3, H2AK119ub1, H3K4me3, and PcG/TrxG proteins |
| **Sequential ChIP (re-ChIP), nucleosome-resolution mass spectrometry** | Test coexistence of marks (bivalency) |
| **Hi-C, Micro-C, Capture-C** | Long-range Polycomb-mediated contacts |
| **Genetic knockouts, degron systems (dTAG, AID)** | Acute depletion of PRC subunits to separate direct from indirect effects |
| **EZH2 inhibitors (tazemetostat, GSK126, EPZ-6438) and EED inhibitors (EED226)** | Chemical perturbation of PRC2 |
| **Catalytic-dead and separation-of-function mutants** | Distinguish enzymatic roles from scaffold roles (for example, RING1B catalytic mutants) |
| ***Drosophila* genetics** | Classical Pc, trx, Su(z)12, and PRE reporter assays |
| **Reconstituted nucleosomes and histone methyltransferase assays** | Biochemistry of PRC2 activity and its modulation by marks and RNA |
| **Cryo-EM** | Structures of PRC2 on nucleosomes and with cofactors |

**Example: Interpreting a CUT&Tag Experiment**

A promoter shows strong H3K27me3 and H2AK119ub1 signal, weak H3K4me3, and no RNA-seq reads: this is consistent with canonical Polycomb silencing. A promoter with all three of H3K4me3, H3K27me3, and low RNA-seq signal fits a bivalent state, but a mixed population of cells (one subset active and one silent) can create the same average signal, so single-cell or sequential approaches are needed to distinguish them.

### Disease Relevance

| Context | Features |
| --- | --- |
| **Gain-of-function *EZH2* (for example, Y641 mutations, A677G)** | Common in follicular lymphoma and diffuse large B-cell lymphoma (germinal center subtype); increases H3K27me3 |
| **Loss-of-function *EZH2*, *EED*, *SUZ12*** | In myeloid malignancies (MDS, myeloproliferative neoplasms) and malignant peripheral nerve sheath tumors |
| **H3.3 K27M oncohistone** | In diffuse midline glioma; inhibits PRC2 and lowers H3K27me3 globally while retaining it at some CpG islands |
| **EZHIP** | Expressed in some posterior fossa ependymomas; mimics the K27M mechanism |
| **BMI1 overexpression** | In several cancers, linked to stemness and *CDKN2A* repression |
| **MLL rearrangements** | Aggressive leukemias, especially in infants; Menin–MLL inhibitors are in clinical development |
| **Mutations in *KMT2D* and *KDM6A*** | Kabuki syndrome; also found in lymphomas and bladder cancer |
| **Weaver syndrome (*EZH2*), Cohen–Gibbs syndrome (*EED*)** | Overgrowth disorders with intellectual disability |
| **SWI/SNF mutations (for example, *SMARCB1* loss in rhabdoid tumors)** | Tumors often depend on EZH2 activity, which is the rationale for EZH2 inhibitors |
| **Bohring–Opitz syndrome (*ASXL1*)** | Linked to PR-DUB and Polycomb dysfunction |

**Therapeutics**: The EZH2 inhibitor **tazemetostat** is approved for certain epithelioid sarcomas and follicular lymphomas. Menin–MLL inhibitors, EED inhibitors, and PRC1 and BAF degraders are being studied. Approval status and indications change over time, so current sources should be consulted.

### Common Misconceptions

- **"Polycomb equals silencing and Trithorax equals activation."** The groups maintain states and oppose each other at developmental genes, but TrxG proteins include general remodelers and enhancer regulators, and Polycomb marks also appear at some active or transiently poised genes.
- **"H3K27me3 alone silences genes."** Loss of H3K27me3 does not always derepress genes, and PRC1-mediated H2AK119ub1 and compaction contribute substantially. PRC1 catalytic activity is dispensable for some repression in some systems, which shows that non-catalytic mechanisms matter.
- **"Mammals have PREs like flies."** Mammalian PREs are not well defined, and CpG islands are the major recruitment feature.
- **"PRC1 always acts after PRC2."** The canonical hierarchical model (PRC2 then cPRC1) has been supplemented by evidence that variant PRC1 and H2AK119ub1 can act first and promote PRC2.2 recruitment.
- **"Bivalent chromatin is a stable state."** It is dynamic, heterogeneous between cells, and resolved by differentiation signals.
- **"EZH2 inhibition is simply the opposite of EZH2 gain-of-function."** Dependencies differ by tumor type: some cancers (for example, those with SWI/SNF loss) are sensitive, whereas others with PRC2 loss-of-function are not.

**Conclusion**

Polycomb and Trithorax group proteins are two broad sets of chromatin regulators that maintain transcriptional states of developmentally critical genes through cell division. PRC1 and PRC2 write H2AK119ub1 and H3K27me3 and compact chromatin, while TrxG complexes deposit H3K4 methylation, remove H3K27me3, remodel nucleosomes, and acetylate H3K27 to oppose repression. Targeting in mammals relies heavily on unmethylated CpG islands and the transcriptional state of the locus, and memory is propagated by read-write feedback and parental histone recycling. Their disruption causes cancers and developmental syndromes, and several inhibitors are already clinical. Key open questions include the causal contributions of each mark, the nature of bivalency, and the role of condensates and RNA.

**Related Topics**

- PRC2 structure, EZH2 catalysis, and allosteric regulation
- Canonical and variant PRC1 complexes
- H2AK119 ubiquitination and the PR-DUB complex
- MLL/COMPASS complexes and H3K4 methylation
- SWI/SNF (BAF) complexes and Polycomb antagonism
- Bivalent chromatin and pluripotency
- Hox gene regulation and body patterning
- X-chromosome inactivation and *Xist*
- Oncohistones (H3.3 K27M) and EZHIP
- EZH2 inhibitors and Menin–MLL inhibitors in cancer therapy
- Genomic imprinting and non-canonical imprinting
- Epigenetic inheritance through DNA replication
- Plant Polycomb silencing (vernalization, FLC)
- Chromatin phase separation and Polycomb condensates
- CUT&Tag and Hi-C analysis of Polycomb domains