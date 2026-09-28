## Retroviruses and Reverse Transcription


### Overview

**Key Points**

- Retroviruses are enveloped viruses with a diploid single-stranded positive-sense RNA genome that replicate through a DNA intermediate, which is synthesized by the virally encoded enzyme **reverse transcriptase** and permanently integrated into the host genome.
- This RNA-to-DNA flow of genetic information runs counter to the classical "central dogma" direction and is the defining feature of the retroviral life cycle.
- Retroviruses share deep mechanistic and evolutionary homology with LTR retrotransposons (Ty3/gypsy superfamily in particular), differing chiefly in the presence of an **env** gene enabling an extracellular, infectious phase.

### Virion Structure and Genome Organization

- **Genome**: two copies of positive-sense, capped and polyadenylated ssRNA (~7–12 kb each, pseudodiploid), non-covalently linked near their 5′ ends, packaged with a cellular **tRNA primer** annealed to the **primer binding site (PBS)**.
- **Core genes** (canonical retroviral genome, 5′ to 3′): **gag** (group-specific antigen: matrix, capsid, nucleocapsid structural proteins), **pol** (protease, reverse transcriptase/RNase H, integrase), **env** (surface and transmembrane envelope glycoproteins).
- **Complex retroviruses** (e.g., HIV, other lentiviruses) additionally encode regulatory/accessory genes (e.g., *tat*, *rev*, *nef*, *vif*, *vpr*, *vpu* in HIV-1) that modulate transcription, RNA export, and host restriction factor antagonism.
- **Terminal sequences**: R (repeated), U5, and U3 regions at the genome termini are rearranged during reverse transcription to build the proviral **Long Terminal Repeats (LTRs)**, which contain the promoter/enhancer and polyadenylation signals of the integrated provirus.

```mermaid
graph LR
    A["5' R-U5-PBS"] --- B[gag]
    B --- C[pol]
    C --- D[env]
    D --- E["PPT-U3-R 3'"]
```

### Reverse Transcription Mechanism

Reverse transcriptase (RT) is a multifunctional enzyme with **RNA-dependent DNA polymerase**, **DNA-dependent DNA polymerase**, and **RNase H** (degrades RNA in an RNA:DNA hybrid) activities, all required to convert the ssRNA genome into blunt-ended, double-stranded proviral DNA.

1. **Initiation of minus-strand synthesis**: the host tRNA primer annealed at the PBS is extended by RT toward the 5′ end of the genomic RNA, synthesizing a short minus-strand DNA fragment ("minus-strand strong-stop DNA," complementary to the R and U5 regions).
2. **First strand transfer**: RNase H degrades the RNA template of the RNA:DNA hybrid just synthesized; the resulting minus-strand strong-stop DNA (ending in an R sequence) then translocates and anneals to the complementary R sequence at the 3′ end of the (same or the second copackaged) genomic RNA.
3. **Minus-strand elongation**: RT extends the minus strand along the length of the RNA template, with concurrent RNase H degradation of the RNA template behind the growing DNA strand, except for a purine-rich, RNase H-resistant **polypurine tract (PPT)** which survives to prime plus-strand synthesis.
4. **Plus-strand initiation**: the PPT RNA primer initiates plus-strand DNA synthesis using the minus-strand DNA as template, generating "plus-strand strong-stop DNA" that includes a copy of the PBS sequence.
5. **Second strand transfer**: the PBS sequence on the nascent plus strand anneals to the complementary PBS sequence at the other end of the minus-strand DNA, circularizing the intermediate.
6. **Completion**: both strands are extended to completion by RT's DNA-dependent DNA polymerase activity, yielding a linear, blunt-ended double-stranded DNA copy with a complete **LTR** (U3-R-U5) at each end — the defining structural signature distinguishing proviral DNA from the original RNA genome.

$$\text{ssRNA genome} \xrightarrow{\text{RT: RNA-dep. DNA pol.}} \text{RNA:DNA hybrid} \xrightarrow{\text{RNase H}} \text{ssDNA} \xrightarrow{\text{RT: DNA-dep. DNA pol.}} \text{dsDNA (with LTRs)}$$

```mermaid
sequenceDiagram
    participant RNA as Genomic RNA (2 copies)
    participant tRNA as tRNA primer
    participant DNA as Minus-strand DNA
    tRNA->>RNA: Anneals at PBS
    RNA->>DNA: Minus-strand strong-stop synthesis
    Note over RNA,DNA: RNase H degrades template RNA
    DNA->>RNA: First strand transfer (R-R annealing)
    RNA->>DNA: Minus-strand elongation (RNase H trims template)
    Note over DNA: PPT resists RNase H, primes plus strand
    DNA->>DNA: Plus-strand strong-stop synthesis
    DNA->>DNA: Second strand transfer (PBS-PBS annealing)
    DNA->>DNA: Full-length dsDNA with LTRs at both ends
```

### Integration

- The double-stranded proviral DNA, together with RT, integrase, and associated host/viral proteins, forms a **pre-integration complex (PIC)** that is transported into the nucleus (for lentiviruses, including through an intact nuclear envelope, unlike most other retroviruses which require nuclear envelope breakdown during mitosis).
- **Integrase**, a DDE-family enzyme mechanistically homologous to DNA-transposon transposases and LTR-retrotransposon integrases, catalyzes:
  1. **3′ processing**: removal of a dinucleotide from each 3′ end of the viral DNA, exposing recessed 3′-OH ends.
  2. **Strand transfer**: concerted, staggered nucleophilic attack of the viral DNA 3′-OH ends on host chromosomal DNA, covalently joining viral DNA to the host genome.
  3. Host repair machinery fills the resulting gaps, generating a short **target site duplication (TSD)** flanking the integrated **provirus**, characteristic in length for a given retroviral genus.
- Once integrated, the provirus behaves as a permanent, heritable component of the host cell genome, transcribed by host RNA Pol II from the 5′ LTR promoter.

### Distinguishing Retroviruses from LTR Retrotransposons

| Feature | Retroviruses | LTR Retrotransposons |
| --- | --- | --- |
| env gene (infectious envelope) | Present (functional) | Absent or vestigial (as in most ERVs) |
| Extracellular infectious phase | Yes | No (intracellular "copy-and-paste" only) |
| Genome packaging | Enveloped virion, budding from cell | Virus-like particle (VLP), intracellular |
| Core enzymatic machinery | RT, RNase H, integrase, protease | Homologous RT, RNase H, integrase (Ty3/gypsy superfamily closely related) |

`[Inference]` The evolutionary relationship is generally understood as retroviruses having arisen from Ty3/gypsy-like LTR retrotransposons through acquisition of an env gene (or vice versa via loss), though the precise directionality and number of independent env-acquisition events across lineages remains an active area of comparative genomics research.

### Endogenous Retroviruses (ERVs)

- When a retrovirus infects and integrates into a **germline** cell (rather than only somatic cells), the provirus becomes heritable, giving rise to an **endogenous retrovirus (ERV)** fixed in the host species' genome.
- Human ERVs (**HERVs**) constitute roughly 8% of the human genome; the vast majority are transcriptionally silenced and mutationally degraded (deletions, stop codons, LTR-LTR recombination leaving solo LTRs), and none are known to produce infectious particles in humans, though **HERV-K** is among the evolutionarily youngest and retains the most intact coding potential.
- **Exaptation examples**: the **syncytin-1/-2** genes, derived from ERV *env* genes, mediate placental syncytiotrophoblast cell fusion and are essential for normal placental development — a clear case of a retroviral gene domesticated for host physiology.

### Biomedical and Biotechnological Relevance

**Example**

- **HIV-1** is the principal medically significant human retrovirus (lentivirus genus); reverse transcriptase is a major antiretroviral drug target, targeted by **nucleoside/nucleotide RT inhibitors (NRTIs)** (chain-terminating analogs) and **non-nucleoside RT inhibitors (NNRTIs)** (allosteric inhibitors), while integrase is targeted by **integrase strand-transfer inhibitors (INSTIs)**.
- **Retroviral/lentiviral vectors**: engineered, replication-incompetent retroviruses (gag/pol/env supplied in trans, genome-of-interest cis-packaged with only LTRs and packaging signal) are widely used for stable gene delivery in research and gene therapy, exploiting the natural integration mechanism to achieve durable transgene expression.
- **Reverse transcriptase as a laboratory reagent**: retroviral RTs (commonly Moloney murine leukemia virus, M-MLV, or avian myeloblastosis virus, AMV, RT, often engineered for reduced RNase H activity and improved thermostability) are the foundational enzymes for **cDNA synthesis** in RT-PCR and RNA-seq library preparation workflows.

### Host Restriction Factors

- **APOBEC3G/3F**: cytidine deaminases that hypermutate minus-strand viral cDNA (C-to-U, resulting in G-to-A mutations in the plus strand), counteracted in HIV-1 by the accessory protein **Vif**, which targets APOBEC3G for proteasomal degradation.
- **TRIM5α**: recognizes and disrupts incoming retroviral capsid cores in a species-specific manner, blocking early post-entry steps.
- **SAMHD1**: depletes cellular dNTP pools, restricting reverse transcription in non-dividing cells such as macrophages and resting T cells; counteracted by **Vpx** in certain lentiviruses (e.g., HIV-2, SIV).

### Related Topics

- LTR retrotransposons and Ty3/gypsy superfamily (mechanistic and evolutionary comparison)
- DDE transposase/integrase superfamily catalytic mechanism
- HIV-1 replication cycle and antiretroviral drug classes
- Endogenous retroviruses and syncytin-mediated placental evolution
- Lentiviral vector design for gene therapy applications
- Host restriction factors and viral countermeasures (APOBEC3, TRIM5α, SAMHD1)
- RT-PCR and reverse transcriptase enzymology in molecular biology workflows