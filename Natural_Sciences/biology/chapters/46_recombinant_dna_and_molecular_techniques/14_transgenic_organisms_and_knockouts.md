## Transgenic Organisms and Knockouts


### Overview and Rationale

Transgenic organisms carry foreign or modified genetic material deliberately introduced into their genome, while knockout organisms have a specific endogenous gene inactivated. Both strategies are foundational tools in functional genomics, allowing researchers to study gene function in vivo by observing the phenotypic consequences of gene gain, loss, or modification.

**Key Points**

- Transgenics typically involve gain-of-function or ectopic expression studies (adding a gene, reporter, or modified allele)
- Knockouts represent loss-of-function studies (disrupting or removing a gene)
- Model organisms commonly used include mice, zebrafish, *Drosophila*, *C. elegans*, and various plant species (e.g., *Arabidopsis*)
- Both approaches can be constitutive (present from the earliest developmental stage, throughout the organism) or conditional (restricted to specific tissues or time points)

### Generating Transgenic Organisms

#### Pronuclear Microinjection (Classical Mouse Transgenesis)

Foreign DNA (a transgene construct, typically including a promoter, coding sequence, and polyadenylation signal) is directly injected into the pronucleus of a fertilized oocyte. The injected DNA integrates randomly into the genome, and the embryo is implanted into a pseudopregnant surrogate female.

```mermaid
flowchart TD
    A[Construct transgene - promoter + gene + polyA signal] --> B[Microinject into pronucleus of fertilized oocyte]
    B --> C[Implant embryo into pseudopregnant surrogate]
    C --> D[Founder - F0 - offspring born]
    D --> E[Screen founders for transgene integration - PCR/Southern blot]
    E --> F[Breed founders to establish stable transgenic line]
    F --> G[Confirm germline transmission in F1 offspring]
```

**Key Points**

- Integration site and copy number are random and uncontrolled, which can cause position effects (variable expression due to surrounding chromatin context) or insertional mutagenesis (disruption of an endogenous gene at the integration site)
- Multiple founder lines are typically established and compared, since expression levels and phenotypes can vary substantially between independent integration events

#### Viral Vector-Mediated Transgenesis

Retroviral or lentiviral vectors can stably integrate a transgene into the host genome by exploiting the virus's natural integration machinery, often used for generating transgenic animals or engineering cultured cell lines with more controlled/efficient delivery than microinjection alone.

#### Embryonic Stem (ES) Cell-Mediated Transgenesis

Historically central to knockout mouse generation. A transgene or targeting construct is introduced into cultured mouse ES cells, which are then screened, selected for correct integration, and injected into a host blastocyst to generate chimeric offspring.

### Generating Knockout Organisms

#### Homologous Recombination in ES Cells (Classical Gene Targeting)

The original gold-standard method for mouse knockouts. A targeting vector is designed with sequences homologous to the regions flanking the target gene, sandwiching a selectable marker (commonly a neomycin resistance cassette) that replaces or disrupts the target gene's coding sequence upon homologous recombination.

```mermaid
flowchart TD
    A[Design targeting vector - homology arms + selection cassette] --> B[Electroporate into mouse ES cells]
    B --> C[Positive selection - neomycin resistance for integration]
    C --> D[Negative selection - e.g. thymidine kinase/ganciclovir against random integration]
    D --> E[Screen surviving clones for correct homologous recombination - Southern blot/PCR]
    E --> F[Inject correctly targeted ES cells into host blastocyst]
    F --> G[Implant blastocyst into pseudopregnant surrogate]
    G --> H[Chimeric offspring born - mixed ES-derived and host tissue]
    H --> I[Breed chimeras to achieve germline transmission]
    I --> J[Heterozygous knockout offspring - F1]
    J --> K[Intercross to obtain homozygous knockout - F2]
```

**Key Points**

- The positive-negative selection strategy improves the frequency of correctly targeted clones: positive selection (e.g., neomycin resistance) selects for any genomic integration, while negative selection (e.g., herpes simplex virus thymidine kinase, sensitizing cells to ganciclovir) counter-selects against cells where the vector integrated randomly rather than via homologous recombination
- Chimeric mice have a genome composed of both ES-cell-derived (potentially knockout) and host blastocyst-derived (wild-type) cells; germline transmission — passage of the modified allele through the chimera's gametes — must be confirmed by breeding

#### CRISPR-Cas9 Mediated Knockouts

CRISPR-Cas9 has largely replaced classical ES cell-based targeting for generating knockouts due to speed, efficiency, and applicability across many organisms without requiring established ES cell lines.

- A single guide RNA (sgRNA) directs Cas9 to a specific genomic sequence, where it introduces a double-strand break (DSB)
- Repair via **non-homologous end joining (NHEJ)** is error-prone and frequently introduces small insertions/deletions (indels) that shift the reading frame, disrupting gene function — this is the primary route for simple knockouts
- Repair via **homology-directed repair (HDR)**, using a supplied donor template, allows precise insertion of a transgene, reporter, or specific point mutation (knock-in) rather than simple disruption

$$\text{sgRNA} + \text{Cas9} \rightarrow \text{DSB at target locus} \xrightarrow{\text{NHEJ (error-prone)}} \text{Frameshift/knockout}$$



$$\text{sgRNA} + \text{Cas9} + \text{Donor DNA} \rightarrow \text{DSB} \xrightarrow{\text{HDR}} \text{Precise knock-in}$$

**Key Points**

- CRISPR components can be injected directly into zygotes, bypassing the need for ES cell culture and blastocyst injection, substantially shortening the timeline from construct to founder animal
- Off-target effects (unintended cleavage at genomically similar sequences) are a key consideration; sgRNA design tools and off-target prediction algorithms are used to minimize this risk
- Mosaicism (different genotypes across cells of the same founder animal, due to editing occurring after the first cell division) is common in CRISPR founders and requires careful breeding and genotyping to establish a stable line

### Conditional and Inducible Systems

Constitutive knockouts of essential genes can be embryonic lethal, preventing study of gene function in adult tissues. Conditional systems restrict gene disruption (or activation) to specific tissues, cell types, or developmental time points.

#### Cre-loxP System

*loxP* sites (34 bp recognition sequences) are inserted flanking (flanking = "floxed") the target exon(s) via homologous recombination or CRISPR-mediated knock-in. Cre recombinase, expressed under a tissue-specific or inducible promoter, excises the floxed sequence only in cells where Cre is active.

```mermaid
flowchart LR
    A[Floxed allele - loxP sites flank target exon] -->|Cre recombinase expressed| B[Excision of floxed exon]
    B --> C[Conditional knockout - only in Cre-expressing cells/tissues]
    A -->|No Cre expression| D[Gene remains intact - functional in other tissues]
```

**Key Points**

- Tissue-specific Cre driver lines (e.g., a Cre transgene under a liver-specific or neuron-specific promoter) restrict knockout to the tissue of interest
- **Inducible Cre systems** (e.g., CreER, a Cre fused to a modified estrogen receptor ligand-binding domain) allow temporal control: Cre remains cytoplasmic and inactive until the ligand tamoxifen is administered, triggering nuclear translocation and recombination

#### Tet-On/Tet-Off Systems

Based on the bacterial tetracycline resistance operon, these systems allow reversible, dose-dependent control of transgene expression using doxycycline (a tetracycline derivative) as an inducer or repressor, useful for turning transgene expression on or off at a chosen time in development or adulthood.

### Verification and Phenotypic Characterization

**Key Points**

- Genotyping (PCR, Southern blot, or sequencing) confirms the presence and zygosity (heterozygous vs. homozygous) of the modification
- Expression-level confirmation (RT-PCR, Western blot, immunohistochemistry) verifies that the intended gene disruption or transgene expression has the expected molecular consequence
- Phenotypic analysis (morphology, behavior, physiology, biochemical assays) tests the functional hypothesis motivating the knockout or transgenic line
- **Genetic background effects** must be controlled: knockout and control (wild-type) animals should be on a comparable genetic background, as background strain differences can influence phenotype independent of the mutation itself

### Comparison of Knockout Generation Approaches

| Method | Organism Applicability | Efficiency | Precision | Typical Timeline |
| --- | --- | --- | --- | --- |
| ES cell homologous recombination | Primarily mouse | Low-moderate | High | Long (many months) |
| CRISPR-Cas9 (direct zygote injection) | Broad (mouse, zebrafish, others) | High | Moderate-high (with HDR) | Short (weeks-months) |
| Cre-loxP (conditional) | Mouse (combined with above) | N/A (breeding-based) | High (spatial/temporal control) | Long (requires floxed line + Cre line) |

### Applications

- Studying gene function in development, physiology, and disease modeling
- Generating humanized mouse models (replacing mouse genes with human orthologs) for drug testing and immunology research
- Creating reporter knock-in lines for lineage tracing or real-time gene expression monitoring
- Agricultural and industrial applications: transgenic crops with pest resistance, herbicide tolerance, or improved nutritional content

**[Inference]** The shift from ES cell-based targeting toward CRISPR-based approaches has substantially lowered the technical and financial barrier to generating knockout models, though the two approaches are often complementary — CRISPR is frequently used to introduce loxP sites for a conditional line, combining both technologies within a single project.

### Related Topics

- CRISPR-Cas9 mechanism and genome editing applications
- Site-directed mutagenesis
- Reporter genes and protein tagging
- Embryonic stem cell biology and blastocyst injection techniques
- Gene expression regulation and tissue-specific promoters
- Model organism genetics (mouse, zebrafish, *Drosophila*, *C. elegans*)
- Ethical and regulatory considerations in genetically modified organisms