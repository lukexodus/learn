## Somatic Gene Therapy


### Overview and Rationale

Somatic gene therapy involves introducing, correcting, or modifying genetic material within an individual's non-reproductive (somatic) cells to treat or prevent disease. Because somatic modifications are confined to the treated individual and are not transmitted to offspring, somatic gene therapy is distinguished both technically and ethically from germline gene therapy, which would alter the genome of gametes or early embryos and be heritable across generations.

**Key Points**

- Somatic gene therapy is the only form of human gene therapy currently in clinical use and regulatory approval; germline editing of human embryos intended for reproduction is broadly prohibited or subject to moratoria in most jurisdictions
- Two overarching delivery strategies exist: **ex vivo** (cells removed from the patient, modified outside the body, then reinfused) and **in vivo** (genetic material delivered directly into the patient's body)
- Therapeutic mechanisms include gene addition (supplying a functional copy of a gene), gene correction/editing (repairing a mutated sequence in place), gene silencing (reducing expression of a harmful gene), and cell-based approaches combining gene modification with cell therapy (e.g., CAR-T)

### Ex Vivo Gene Therapy

#### General Workflow

```mermaid
flowchart TD
    A[Harvest target cells from patient - e.g. hematopoietic stem cells, T cells] --> B[Culture and activate cells ex vivo]
    B --> C[Genetically modify cells - viral vector, RNP electroporation, etc.]
    C --> D[Expand and quality-check modified cell population]
    D --> E[Conditioning regimen if needed - e.g. myeloablation for stem cell therapy]
    E --> F[Reinfuse modified cells into patient]
    F --> G[Engraftment and long-term monitoring]
```

**Key Points**

- Ex vivo modification allows thorough quality control, characterization, and safety testing (including off-target and vector integration site analysis) of the modified cell population before it is ever introduced into the patient
- Common cell types for ex vivo gene therapy include hematopoietic stem and progenitor cells (HSPCs) and T lymphocytes, both of which can be harvested, expanded, and reinfused with established clinical protocols
- Lentiviral vectors are frequently used for ex vivo applications requiring stable, long-term genetic modification (e.g., permanent correction of a hematopoietic stem cell population), since integration provides durable expression across the cell's progeny after engraftment

#### Representative Applications

- **Hemoglobinopathies (sickle cell disease, beta-thalassemia)**: Autologous HSPCs are modified — either via lentiviral gene addition of a functional beta-globin gene, or via CRISPR-based editing to reactivate fetal hemoglobin expression or directly correct the disease-causing mutation — then reinfused following myeloablative conditioning
- **CAR-T cell therapy**: Patient-derived T cells are engineered (typically via lentiviral or retroviral transduction) to express a chimeric antigen receptor (CAR) targeting a tumor-associated antigen, redirecting the T cells to recognize and kill cancer cells; while primarily a cell-engineering rather than gene-correction therapy, CAR-T exemplifies the broader ex vivo gene modification paradigm
- **Severe combined immunodeficiency (SCID)**: Among the earliest gene therapy successes, using retroviral or lentiviral gene addition to correct HSPCs lacking a functional immune-related gene

### In Vivo Gene Therapy

#### General Approach

Genetic material is delivered directly into the patient, most commonly via a viral vector (predominantly AAV) or, increasingly, lipid nanoparticle (LNP)-formulated mRNA, administered systemically or via a tissue-targeted route (e.g., subretinal, intrathecal, intramuscular).

**Key Points**

- In vivo approaches avoid the logistical complexity of cell harvesting and reinfusion but offer less opportunity for pre-administration quality control of the actual genetic modification outcome, since editing/expression occurs within the patient's own tissue
- Vector tropism (AAV serotype selection, LNP formulation) is a critical design element, since the therapeutic gene must reach and be taken up by the disease-relevant tissue in sufficient quantity
- Route of administration is tailored to the target tissue: subretinal injection for inherited retinal disease, intrathecal delivery for central nervous system disorders, intravenous delivery for liver- or muscle-directed therapies

#### Representative Applications

- **Inherited retinal disease**: AAV-delivered gene addition therapy restoring a functional copy of a gene required for photoreceptor function, administered via subretinal injection directly to the affected tissue
- **Spinal muscular atrophy**: AAV9-based systemic gene addition therapy, exploiting AAV9's capacity to cross the blood-brain barrier and reach motor neurons following intravenous administration
- **Hemophilia**: AAV-mediated liver-directed gene addition, providing sustained endogenous production of a clotting factor
- **In vivo CRISPR-based therapies**: LNP- or AAV-delivered CRISPR/base-editing components directed at disease-relevant genes (e.g., liver-directed base editing approaches targeting genes involved in lipid metabolism), representing precise in-place genome editing rather than gene addition

### Gene Addition vs. Gene Correction/Editing vs. Gene Silencing

**Key Points**

- **Gene addition (gene augmentation)**: Supplies an additional functional copy of a gene without removing or correcting the original mutated allele; well suited to recessive loss-of-function diseases where restoring some functional protein is sufficient, but does not address dominant-negative or gain-of-function disease mechanisms
- **Gene correction/editing**: Uses genome editing tools (CRISPR-Cas9/HDR, base editing, prime editing) to directly repair the disease-causing mutation in situ, applicable to both recessive and, in principle, dominant disease mechanisms where the mutant allele itself must be corrected or disabled
- **Gene silencing/knockdown**: Reduces expression of a harmful gene (e.g., a dominant-negative or toxic gain-of-function allele) using RNA interference, antisense oligonucleotides, or CRISPRi-based approaches, without altering the underlying DNA sequence

$$\text{Recessive loss-of-function disease} \rightarrow \text{Gene addition or correction}$$



$$\text{Dominant gain-of-function/toxic disease} \rightarrow \text{Gene silencing or precise correction/inactivation}$$

### Safety Considerations Specific to Somatic Gene Therapy

**Key Points**

- **Insertional mutagenesis**: A risk specifically associated with integrating vectors (retrovirus/lentivirus), where vector integration near an oncogene could contribute to malignant transformation; modern self-inactivating vector designs and integration site analysis substantially mitigate but do not eliminate this risk
- **Immune response**: Both the vector (particularly AAV capsid and adenoviral proteins) and, in some cases, the transgene product itself (if perceived as foreign) can provoke immune responses that reduce efficacy or cause adverse reactions; pre-existing anti-vector immunity from prior natural exposure is a relevant patient-screening consideration
- **Off-target editing**: For genome editing-based somatic therapies specifically, off-target genomic modification requires dedicated preclinical characterization (see off-target detection methodologies) before clinical translation
- **Durability of effect**: Non-integrating vectors (AAV) may show diminishing expression over time in dividing tissues as episomal vector genomes are diluted with cell division, a consideration for pediatric patients or tissues with ongoing cellular turnover

### Regulatory and Clinical Development Pathway

**Key Points**

- Somatic gene therapies are regulated as biological products (in the U.S., overseen by the FDA's Center for Biologics Evaluation and Research), requiring preclinical safety/efficacy data, followed by phased clinical trials (Phase I/II/III) similar to conventional drug development, with particular attention to long-term follow-up given the potentially permanent nature of the genetic modification
- Manufacturing consistency and vector quality control (titer, purity, potency, absence of replication-competent virus) are central components of regulatory submissions
- Long-term patient monitoring, often extending many years post-treatment, is typically required given the durable or permanent nature of many somatic gene therapy interventions

### Comparison: Ex Vivo vs. In Vivo Somatic Gene Therapy

| Feature | Ex Vivo | In Vivo |
| --- | --- | --- |
| Cell modification location | Outside the body | Directly within the patient |
| Quality control opportunity | High (before reinfusion) | Limited (occurs in situ) |
| Typical target cells | Hematopoietic stem cells, T cells | Liver, retina, muscle, CNS tissue |
| Common vectors | Lentivirus, RNP/electroporation | AAV, LNP-mRNA |
| Logistical complexity | High (cell harvest, culture, reinfusion) | Lower (direct administration) |
| Representative examples | Sickle cell disease HSPC therapy, CAR-T | Inherited retinal disease, SMA, hemophilia |

### Distinction from Germline Gene Therapy

**[Inference]** Because somatic modifications are confined to the treated individual's own cells and are not passed to offspring, somatic gene therapy is generally considered ethically distinct from, and subject to substantially less restrictive regulation than, germline editing — which would introduce heritable genetic changes affecting future generations and raises separate, more contested ethical and governance questions beyond the scope of somatic clinical practice.

### Related Topics

- Viral vectors for gene delivery (AAV, lentivirus, adenovirus)
- CRISPR-Cas9 engineering and base/prime editing
- Off-target effects and delivery methods
- CAR-T cell therapy and adoptive cell engineering
- Germline gene editing and heritable genome modification ethics
- Gene therapy regulatory and clinical trial design
- Hematopoietic stem cell biology and transplantation