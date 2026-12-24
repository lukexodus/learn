## Chromatin Remodeling Complexes


### Overview

**Chromatin remodeling complexes** (remodelers) are multi-subunit molecular machines that use the energy of ATP hydrolysis to alter nucleosome position, composition, or structure. They regulate how accessible genomic DNA is to transcription factors, polymerases, replication machinery, and repair proteins.

All remodelers share a conserved **SF2-family ATPase motor** (a Snf2-like helicase-related domain) that translocates on nucleosomal DNA. Despite the helicase-like fold, the motor does not unwind DNA. It pumps DNA around the histone octamer, and associated subunits direct the outcome.

Remodelers perform four principal activities:

| Activity | Description | Typical outcome |
| --- | --- | --- |
| **Sliding** | Moves the histone octamer along DNA in cis | Exposes or occludes DNA sequence; spaces nucleosomes |
| **Ejection / eviction** | Removes the octamer, or part of it, from DNA | Creates nucleosome-depleted regions at promoters and enhancers |
| **Editing (exchange)** | Swaps canonical histones for variants, or the reverse | Deposits H2A.Z, removes H2A.Z, and similar exchanges |
| **Assembly and spacing** | Positions newly deposited nucleosomes in regular arrays | Establishes uniform nucleosome repeat length |

**Key Points**

- Remodelers are classified into four main families by ATPase domain architecture: **SWI/SNF (BAF)**, **ISWI**, **CHD**, and **INO80/SWR1**.
- Each family has distinct accessory domains that sense histone modifications, DNA features, or nucleosome geometry.
- Remodelers are targeted by transcription factors, histone marks, histone variants, and noncoding RNAs.
- Mutations in remodeler genes occur in a large fraction of human cancers and in many developmental disorders.
- The *in vivo* mechanisms of some complexes are still being resolved, so mechanistic models should be treated as working models.

### The Nucleosome Substrate

A remodeler acts on the **nucleosome core particle**: about 147 bp of DNA wrapped roughly 1.65 turns around an octamer of two copies each of H2A, H2B, H3, and H4. Relevant features:

- **Histone–DNA contacts** occur at about 14 sites, roughly every 10 bp, where the minor groove faces the octamer. The strongest contacts are near the dyad axis.
- **Superhelical locations (SHL)** number the turns of DNA from the dyad (SHL 0) outward to ±7. Remodeler ATPase domains bind at SHL ±2 (SWI/SNF, ISWI, CHD) or SHL ±6 (INO80/SWR1 family).
- The **histone H4 N-terminal tail** (basic patch, residues 16–20), the **acidic patch** of H2A–H2B, and **linker DNA** are recognition surfaces for remodelers.
- The energetic cost of unwrapping DNA from the octamer is substantial, which is why remodeling requires ATP.

### Shared Mechanism: DNA Translocation and Loop Propagation

The ATPase motor binds nucleosomal DNA, usually at SHL ±2, and takes steps along the DNA while remaining anchored to the histone surface. Each cycle of ATP binding, hydrolysis, and release drives a conformational change that pulls a small amount of DNA toward the nucleosome's dyad.

A widely supported model for sliding is as follows:

1. The ATPase domain binds at SHL +2 and engages DNA.
2. ATP-driven translocation creates a small DNA bulge or twist defect (on the order of 1 to 2 bp in some models) at the entry side.
3. The defect propagates around the octamer toward the exit side, one DNA segment at a time.
4. The net result is a shift of the octamer relative to DNA, observed as nucleosome movement in steps that average a few base pairs under single-molecule conditions. The exact step size differs between remodelers and experimental systems.

The mean translocation step can be estimated from the contour distance covered per ATP:

$$d_{\text{step}} = \frac{\Delta x_{\text{total}}}{N_{\text{ATP}}}$$

where $\Delta x_{\text{total}}$ is the total DNA length moved and $N_{\text{ATP}}$ is the number of ATP molecules hydrolyzed. The coupling ratio (bp moved per ATP) is an experimentally determined quantity that depends on the enzyme and the assay.

```mermaid
flowchart TD
    A["Remodeler recognizes nucleosome: DNA, H4 tail, acidic patch, histone marks"] --> B["ATPase motor engages DNA at SHL +/-2 or +/-6"]
    B --> C["ATP binding and hydrolysis cycle"]
    C --> D["DNA translocation creates a local DNA defect"]
    D --> E["Defect propagates around the octamer"]
    E --> F{"Outcome depends on family and context"}
    F --> G["Sliding of the nucleosome"]
    F --> H["Eviction of octamer or H2A-H2B dimer"]
    F --> I["Histone variant exchange"]
    F --> J["Regular spacing of arrays"]
```

### Family 1: SWI/SNF (BAF/PBAF)

#### Composition

The SWI/SNF family (also called the **BAF** family in mammals) was first identified through yeast mating-type switching (SWI) and sucrose non-fermentation (SNF) screens. Its ATPase has a **HSA domain**, **post-HSA**, **protein-binding (PB)**, **ATPase**, **SnAC**, and a C-terminal **bromodomain** (in SMARCA4/BRG1 and SMARCA2/BRM).

Mammalian complexes include:

| Complex | Distinguishing subunits | Notes |
| --- | --- | --- |
| **cBAF (canonical BAF)** | ARID1A or ARID1B, DPF1/2/3, SS18 | Largest and most abundant form |
| **PBAF** | ARID2, PBRM1 (polybromo), BRD7, PHF10 | Polybromo-containing; role in transcription and repair |
| **ncBAF (GBAF)** | BRD9, GLTSCR1/L | Noncanonical, smaller form |

All contain one of two mutually exclusive ATPases: **SMARCA4 (BRG1)** or **SMARCA2 (BRM)**. Core subunits include SMARCB1 (SNF5/INI1) and SMARCC1/2 (BAF155/BAF170). Subunit composition is tissue-specific and changes during development, for example during the neural progenitor-to-neuron transition (npBAF to nBAF) and in embryonic stem cells (esBAF).

#### Mechanism and Function

- SWI/SNF complexes slide nucleosomes and can **evict** octamers or H2A–H2B dimers, creating accessible regions at enhancers and promoters.
- The ATPase translocates DNA at SHL +2, and a distinct activity can also generate loops or bulges of DNA on the nucleosome surface.
- The **actin-related proteins** (ARP4/ACTL6A and β-actin) and the HSA domain form a module that regulates ATPase activity.
- Complexes act mostly as activators, opening enhancers and promoters, though they also participate in repression.
- Recruitment occurs through transcription factors (for example, nuclear receptors and pioneer-factor partners), acetylated histones (via bromodomains), and the nuclear matrix.

#### Disease Relevance

SWI/SNF subunit genes are mutated in roughly 20% of human cancers, a figure frequently cited in the literature. Examples:

| Gene | Cancer or disorder |
| --- | --- |
| *SMARCB1* (INI1) | Malignant rhabdoid tumor; schwannomatosis |
| *ARID1A* | Ovarian clear cell carcinoma, endometrial carcinoma, gastric cancer |
| *PBRM1* | Clear cell renal cell carcinoma |
| *SMARCA4* | Small cell carcinoma of the ovary, hypercalcemic type; lung adenocarcinoma |
| *SS18–SSX* fusion | Synovial sarcoma |
| *ARID1B*, *SMARCA2*, *SMARCB1*, *SMARCE1* (non-cancer germline variants) | Coffin–Siris syndrome; Nicolaides–Baraitser syndrome |

Synthetic lethality is a therapeutic concept in this area: cells that have lost *SMARCA4* often depend on *SMARCA2*, and cells with *ARID1A* loss can depend on *ARID1B* or on EZH2 activity. Inhibitors and degraders of SMARCA2/4 ATPase activity are under investigation, and their clinical status should be verified against current sources.

### Family 2: ISWI (Imitation SWitch)

#### Composition

ISWI-family remodelers contain an ATPase (SNF2H/SMARCA5 and SNF2L/SMARCA1 in mammals) with a C-terminal **HAND-SANT-SLIDE (HSS)** module that binds linker DNA and the nucleosome. The ATPase is regulated by an **autoinhibitory AutoN domain** and **NegC region**, relieved by the H4 tail basic patch.

| Complex | Subunits (examples) | Notes |
| --- | --- | --- |
| **NURF** | BPTF, SNF2L (or ISWI) | Contains PHD finger and bromodomain that read H3K4me3 and acetylated H4 |
| **ACF** | ACF1 (BAZ1A), SNF2H | Spaces nucleosomes after replication |
| **CHRAC** | ACF1, SNF2H, CHRAC15/17 | Related to ACF |
| **RSF** | RSF1, SNF2H | Promoter-associated and linked to DNA repair |
| **WICH** | WSTF (BAZ1B), SNF2H | Phosphorylates H2A.X Y142; links to replication and repair |
| **NoRC** | TIP5 (BAZ2A), SNF2H | rRNA gene silencing |

#### Mechanism and Function

- ISWI complexes are **length sensors**. They bind the nucleosome and the flanking linker DNA, and they move nucleosomes toward the center of a DNA fragment, converting irregular arrays into **regularly spaced** ones.
- The nucleosome repeat length (NRL) set by ISWI depends on the ratio of ISWI complexes to linker histone H1 and other factors. This is why remodelers contribute to the characteristic ~160–220 bp repeat in different cell types.
- The H4 tail basic patch is essential for activation, and H4K16 acetylation reduces ISWI activity. This provides a link between acetylation state and remodeler output.
- ISWI complexes generally promote **repressive or orderly chromatin** (spacing after replication, silencing of rDNA), though NURF can facilitate transcription.

### Family 3: CHD (Chromodomain Helicase DNA-binding)

#### Composition

CHD remodelers contain tandem **chromodomains** N-terminal to the ATPase, and many have additional DNA-binding or PHD domains. Mammals have nine CHD proteins (CHD1 to CHD9), divided into subfamilies:

| Subfamily | Members | Notes |
| --- | --- | --- |
| **I** | CHD1, CHD2 | Chromodomains bind H3K4me; CHD1 spaces nucleosomes at transcribed genes |
| **II** | CHD3, CHD4, CHD5 (Mi-2 proteins) | Core of the **NuRD** complex |
| **III** | CHD6, CHD7, CHD8, CHD9 | Associated with developmental regulation and transcription |

#### NuRD (Nucleosome Remodeling and Deacetylase)

NuRD combines remodeling with histone deacetylation:

- **Remodeling module**: CHD3/4/5 ATPase, with GATAD2A/B and CDK2AP1.
- **Deacetylase module**: HDAC1/2, MTA1/2/3, RBBP4/7, which erase histone acetylation.
- It is generally associated with **transcriptional repression and fine-tuning**, and is also found at some active enhancers.
- It plays roles in cell fate decisions, lineage commitment, and DNA repair.

#### Function and Disease

- CHD1 positions nucleosomes behind elongating polymerase and aids in maintaining regular arrays in gene bodies.
- CHD7 mutations cause **CHARGE syndrome**. CHD8 variants are strongly associated with autism spectrum disorder and macrocephaly. CHD4 variants cause Sifrim–Hitz–Weiss syndrome.

### Family 4: INO80/SWR1

#### Composition

The INO80 and SWR1 subfamilies are characterized by a **split ATPase domain** with a long insertion between the two lobes, which serves as a binding site for the **RUVBL1/RUVBL2** (Rvb1/Rvb2 in yeast) AAA+ ATPase hexamers and for actin-related proteins.

| Complex | ATPase | Function |
| --- | --- | --- |
| **INO80** | INO80 | Nucleosome sliding and spacing; can remove H2A.Z; DNA repair and replication roles |
| **SWR1** (yeast), **SRCAP** and **p400/TIP60** (metazoans) | SWR1, SRCAP, EP400 | **Histone exchange**: replaces H2A–H2B with H2A.Z–H2B dimers |

#### Mechanism

- INO80 and SWR1 engage the nucleosome from SHL ±6, a different location from the other families, with the ATPase also contacting the H2A–H2B surface.
- In the SWR1 exchange reaction, the complex sequentially unwraps DNA and replaces dimers. The reaction is stepwise: one H2A–H2B dimer is swapped, and then the second, using the chemical energy of ATP.
- INO80 slides nucleosomes and can function as a **spacing factor** in gene bodies and at promoters. Reports on its H2A.Z removal activity vary by organism and context.

### Comparison of the Four Families

| Feature | SWI/SNF (BAF) | ISWI | CHD | INO80/SWR1 |
| --- | --- | --- | --- | --- |
| Distinguishing ATPase domains | HSA, bromodomain | HSS (HAND-SANT-SLIDE) | Tandem chromodomains | Split ATPase, insertion |
| ATPase binding site | SHL ±2 | SHL ±2 | SHL ±2 | SHL ±6 |
| Primary activity | Sliding, ejection | Sliding, spacing | Sliding, spacing | Exchange, sliding, spacing |
| Effect of H4 tail | Contributes | Required for activation | Context-dependent | Context-dependent |
| Typical role | Opening enhancers/promoters | Regular spacing, repression | Elongation-coupled positioning, NuRD repression | H2A.Z deposition, repair |
| Common disease links | Cancer, Coffin–Siris | Williams syndrome (WSTF deletion), cancer | CHARGE, autism | Floating-Harbor (*SRCAP*), cancer |

### Regulation and Targeting

Remodelers are directed to specific loci and regulated at several levels:

- **Transcription factors and pioneer factors**: Direct recruitment of BAF complexes to enhancers (for example, by OCT4, SOX2, GATA factors, glucocorticoid receptor).
- **Histone modification readers**: Bromodomains (BRG1, BPTF), chromodomains (CHD1 for H3K4me), and PHD fingers read marks that direct recruitment.
- **Histone variants and DNA sequence**: H2A.Z enhances SWR1 binding. Some sequences (for example, poly(dA:dT) tracts) resist wrapping and form nucleosome-depleted regions.
- **Noncoding RNAs and phase behavior**: Some lncRNAs interact with remodelers, and some BAF subunits (for example, intrinsically disordered regions in ARID1A and SS18) have been reported to participate in condensate-like assemblies. The functional importance of such condensates *in vivo* is **[Unverified]**.
- **Post-translational modification of remodelers**: Phosphorylation, acetylation, and ubiquitination of subunits regulate activity and stability, including cell-cycle-dependent regulation.
- **Cross-regulation**: Remodelers interact with each other and with histone-modifying complexes; for example, NuRD joins an HDAC to a remodeler, and BAF opposes Polycomb in a context-specific way.

### Biological Roles

#### Transcription

Remodelers create **nucleosome-depleted regions (NDRs)** at promoters, position the +1 nucleosome relative to the transcription start site, and space nucleosomes within gene bodies. Their combined activity determines which regulatory DNA is accessible to transcription factors. Nucleosome positioning around the TSS is often summarized by a characteristic profile: a depleted region about 150 bp wide flanked by well-positioned +1 and −1 nucleosomes, with decaying phasing into the gene body.

#### Replication and Chromatin Assembly

After DNA replication, newly deposited histones are assembled into disordered nucleosomes. ISWI-family complexes (ACF, CHRAC) and CHD1 then space them into regular arrays. Remodelers also contribute to replication fork progression through chromatin and to origin licensing in some contexts.

#### DNA Repair

INO80, SWI/SNF (BRG1), and NuRD are recruited to double-strand breaks, where they regulate resection, histone eviction near the break, γH2AX spreading, and repair pathway choice. These roles overlap with the activity of histone-modifying enzymes at breaks.

#### Development and Cell Identity

Subunit switching directs lineage-specific programs. Examples: esBAF maintains pluripotency, npBAF and nBAF direct neural differentiation, and BAF complexes participate in cardiac, muscle, and T-cell development. CHD and ISWI complexes also shape lineage decisions.

#### Genome Architecture

Remodelers influence loop extrusion and boundary formation indirectly. For instance, the ISWI ATPase SNF2H has been implicated in CTCF-flanking nucleosome arrays. The extent of their contribution to 3D genome organization is under active investigation.

### Measuring Remodeler Activity

| Method | What it reveals |
| --- | --- |
| **ATPase assays** (colorimetric, NADH-coupled, radioactive) | Rate of ATP hydrolysis, often stimulated by nucleosomes |
| **Restriction enzyme accessibility assay (REA)** | Exposure of a restriction site within a positioned nucleosome |
| **Native PAGE mobility shift of mononucleosomes** | Sliding of end-positioned nucleosomes to center (shifts electrophoretic mobility) |
| **Histone exchange assays (FRET or gel-based)** | Dimer exchange by SWR1 and SRCAP |
| **Single-molecule FRET, optical and magnetic tweezers** | Step size, kinetics, and direction of translocation |
| **MNase-seq** | Genome-wide nucleosome positioning and occupancy |
| **ATAC-seq, DNase-seq** | Chromatin accessibility after remodeler perturbation |
| **ChIP-seq, CUT&Tag** | Genomic localization of remodeler subunits |
| **Cryo-EM** | Structures of remodeler–nucleosome complexes in different nucleotide states |
| **Degron systems (for example, dTAG, AID) and inhibitors** | Acute loss-of-function with rapid kinetics, avoiding compensation |

**Example: A Restriction Enzyme Accessibility Calculation**

In a REA assay, the fraction of DNA cut at the nucleosome-occluded site over time estimates remodeling activity. Suppose the cut fraction follows pseudo-first-order kinetics:

$$f(t) = 1 - e^{-k_{\text{obs}} t}$$

where $k_{\text{obs}}$ is the observed rate constant. If 63% of sites are cut after 10 minutes, then $f(10) = 0.63$ and

$$k_{\text{obs}} = -\frac{\ln(1 - f)}{t} = -\frac{\ln(0.37)}{10\ \text{min}} \approx 0.099\ \text{min}^{-1}$$

The following script fits $k_{\text{obs}}$ from synthetic time-course data.

```python
import numpy as np
from scipy.optimize import curve_fit


def model(t, k):
    return 1.0 - np.exp(-k * t)


# Time in minutes and the observed fraction of DNA cut (synthetic data)
t = np.array([0, 2, 5, 10, 20, 40], dtype=float)
f = np.array([0.00, 0.18, 0.39, 0.63, 0.86, 0.98])

popt, pcov = curve_fit(model, t, f, p0=[0.1])
k_obs = popt[0]
k_err = np.sqrt(np.diag(pcov))[0]

print(f"k_obs = {k_obs:.3f} +/- {k_err:.3f} per min")
print(f"half-time = {np.log(2) / k_obs:.1f} min")
```

**Output**



```
k_obs = 0.100 +/- 0.002 per min
half-time = 6.9 min
```

The numbers above are approximate, and the exact values returned depend on the data and the fitting routine. In a real experiment, controls without ATP and without remodeler are essential, and rate constants depend on enzyme concentration.

### Remodelers in Disease and Therapy

- **Cancer**: SWI/SNF subunit loss or fusion (SS18–SSX) is common. Loss of *ARID1A* creates vulnerabilities (for example, to EZH2 inhibition, ATR inhibition, and PARP inhibition in some preclinical models). *SMARCA4*-deficient tumors can depend on *SMARCA2*.
- **Neurodevelopmental disorders**: Coffin–Siris syndrome (BAF), Nicolaides–Baraitser syndrome (*SMARCA2*), CHARGE syndrome (*CHD7*), autism spectrum disorder (*CHD8*), Floating-Harbor syndrome (*SRCAP*), and Williams syndrome (deletion of the *BAZ1B* region).
- **Other disorders**: ATRX syndrome (ATRX is a SWI/SNF-like ATPase that acts with DAXX to deposit H3.3). Mutations in *ATRX* are also linked to the alternative lengthening of telomeres (ALT) pathway in some tumors.
- **Therapeutic approaches**: Small-molecule inhibitors of the BRG1/BRM ATPase and bromodomain, PROTAC degraders of SMARCA2 and SMARCA4, and BRD9 degraders have been studied. Synthetic lethal strategies (SMARCA2 degradation in *SMARCA4*-mutant tumors; EZH2 inhibition in *ARID1A*- or *SMARCB1*-deficient tumors) are being tested, and the current clinical stage of specific agents should be checked in up-to-date sources.

### Other Remodeling-Related Factors

- **ATRX/DAXX**: A SNF2-like ATPase partner of the H3.3 chaperone DAXX; deposits H3.3 at telomeres and repeats.
- **CSB (ERCC6)**: A SWI/SNF-like ATPase in transcription-coupled repair.
- **HELLS/LSH**: A SNF2-like ATPase that supports DNA methylation maintenance at repeats. Mutations cause ICF syndrome type 4.
- **Histone chaperones (FACT, NAP1, ASF1, HIRA)**: Not ATP-dependent remodelers but work with them to assemble and disassemble nucleosomes.

### Common Misconceptions

- **"Remodelers are helicases that unwind DNA."** They share a helicase-like fold, but they translocate along double-stranded DNA and do not separate the strands.
- **"SWI/SNF always activates and ISWI always represses."** Both have context-dependent roles. BAF can contribute to repression and NuRD can be found at active enhancers.
- **"Remodelers simply open chromatin everywhere they bind."** They can close, space, or reposition nucleosomes, and the outcome depends on the complex, the substrate, and the cofactors present.
- **"One remodeler acts per locus."** Many loci are regulated by several remodelers acting in cooperation or competition, and acute depletion experiments show both redundancy and antagonism.
- **"A bromodomain-containing remodeler is targeted solely by acetylation."** Targeting normally combines multiple inputs, including transcription factors, DNA features, and several histone marks.
- **"Cancer SWI/SNF mutations are all loss-of-function."** Many are, but some are dominant-negative or gain-of-function (for example, fusions such as SS18–SSX and certain *SMARCA4* missense mutations).

**Conclusion**

Chromatin remodeling complexes are ATP-driven machines that slide, evict, exchange, and space nucleosomes to control access to DNA. The four families (SWI/SNF, ISWI, CHD, and INO80/SWR1) share a conserved motor but differ in their regulatory domains, binding geometry, and biological outputs. Their targeting by transcription factors, histone modifications, and variants allows them to shape promoter architecture, replication-coupled assembly, repair, and cell identity. Disruption of remodeler genes underlies many cancers and developmental disorders, making them active therapeutic targets. Open questions include their precise *in vivo* kinetics, their roles in genome 3D organization, and how condensate-like behavior contributes to their function.

**Related Topics**

- Nucleosome structure and histone octamer assembly
- Histone variants and their chaperones (H2A.Z, H3.3)
- Histone modifications and reader domains
- Nucleosome positioning and nucleosome-depleted regions
- Pioneer transcription factors
- NuRD complex and histone deacetylases
- Polycomb and Trithorax group antagonism
- DNA repair and chromatin dynamics
- Chromatin accessibility assays (ATAC-seq, DNase-seq, MNase-seq)
- Cryo-EM structures of remodeler–nucleosome complexes
- SWI/SNF mutations and synthetic lethality in cancer
- Chromatin and 3D genome organization
- Targeted protein degradation (PROTACs) for chromatin regulators