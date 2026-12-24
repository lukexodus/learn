## Viral Vectors for Gene Delivery


### Overview and Rationale

Viral vectors are engineered, typically replication-incompetent viruses repurposed to deliver therapeutic or experimental genetic material into target cells. By exploiting viruses' naturally evolved efficiency at entering cells and delivering their genome, viral vectors serve as the dominant delivery platform for gene therapy, vaccine development, and many forms of genome editing and functional genomics research.

**Key Points**

- Vector design generally removes viral genes required for replication and pathogenesis while retaining the elements needed for cell entry, genome delivery, and (where desired) genome integration
- Vector choice depends on target tissue tropism, required packaging capacity, need for transient vs. long-term expression, and immunogenicity considerations
- The three most widely used platforms are adeno-associated virus (AAV), lentivirus, and adenovirus, each with distinct advantages and limitations

### Adeno-Associated Virus (AAV)

#### Biology and Vector Design

AAV is a small, non-enveloped parvovirus with a single-stranded DNA genome. In its engineered vector form, essentially all native viral coding sequences are removed and replaced with the therapeutic transgene, flanked by the two inverted terminal repeats (ITRs) required in cis for genome packaging and, later, for concatemer/episome formation in the target cell nucleus.

**Key Points**

- AAV vectors are considered largely non-integrating, persisting predominantly as episomal (extrachromosomal) circular concatemers in the nucleus of transduced cells, which provides long-term but not permanently heritable expression in dividing cells
- Wild-type AAV requires co-infection with a helper virus (commonly adenovirus) for productive replication, and this dependency is exploited in vector manufacturing by supplying helper functions in trans from separate plasmids rather than an actual helper virus infection
- Packaging capacity is limited to approximately 4.7 kb (including the ITRs), a significant design constraint for larger transgenes such as full-length Cas9 or prime editors

#### Serotypes and Tropism

**Key Points**

- Different AAV serotypes (distinguished by capsid protein sequence, e.g., AAV1, AAV2, AAV5, AAV8, AAV9) exhibit different natural tissue tropism due to differing cell-surface receptor usage
- AAV9 and certain engineered variants are noted for their capacity to cross the blood-brain barrier, making them relevant for central nervous system-directed gene therapy
- AAV8 shows strong liver tropism, relevant for metabolic and liver-directed gene therapies
- Serotype selection is a key vector engineering decision matched to the intended target tissue

#### Manufacturing Overview

```mermaid
flowchart TD
    A[Transfect producer cells - HEK293] --> B[Plasmid 1: transgene flanked by ITRs]
    A --> C[Plasmid 2: AAV rep and cap genes]
    A --> D[Plasmid 3: adenovirus helper genes]
    B --> E[Cells produce AAV capsids and package transgene genome]
    C --> E
    D --> E
    E --> F[Harvest and purify AAV particles]
    F --> G[Quantify titer and assess purity/potency]
```

**Key Points**

- The triple-transfection method (transgene plasmid, rep/cap plasmid, and adenovirus helper plasmid) allows AAV vector production without requiring actual helper virus infection, simplifying manufacturing and improving safety
- Large-scale AAV manufacturing for clinical applications commonly uses suspension HEK293 cell culture or baculovirus-insect cell systems to achieve sufficient vector yield

#### Limitations and Engineering Solutions

- **Packaging capacity**: The ~4.7 kb limit is addressed for oversized cargo (e.g., full prime editors) via **dual-AAV split-vector strategies**, in which the transgene is divided across two separate AAV vectors and reconstituted in the target cell, commonly using overlapping homologous sequences, trans-splicing introns, or split-intein protein trans-splicing
- **Pre-existing immunity**: A substantial proportion of the human population carries pre-existing neutralizing antibodies against common natural AAV serotypes due to prior environmental exposure, which can block effective transduction; engineered capsid variants and serotype selection strategies aim to evade this pre-existing immunity
- **Limited redosing**: Because AAV administration typically elicits a neutralizing antibody response, repeat dosing with the same serotype is generally ineffective, an important consideration for chronic or progressive conditions requiring sustained therapeutic effect

### Lentivirus

#### Biology and Vector Design

Lentiviruses are a genus of retrovirus (including HIV-derived vectors, the most common lentiviral vector backbone) capable of infecting both dividing and non-dividing cells. The vector genome is reverse-transcribed into DNA and stably integrates into the host cell genome, providing long-term, heritable transgene expression across cell divisions.

**Key Points**

- Modern lentiviral vector systems are typically split across multiple plasmids (packaging, envelope, and transfer plasmids) with viral genes required for pathogenesis and replication removed, forming self-inactivating (SIN) vectors that cannot regenerate replication-competent virus
- Pseudotyping — most commonly with the vesicular stomatitis virus glycoprotein (VSV-G) envelope — broadens tropism, allowing efficient transduction of a wide range of cell types beyond the lentivirus's natural target range, and also increases physical particle stability, facilitating concentration by ultracentrifugation
- Packaging capacity (~8–10 kb) is substantially larger than AAV, accommodating bigger transgenes or multiple genetic elements

#### Integration and Associated Risk

**Key Points**

- Genomic integration provides stable, long-term expression, which is advantageous for applications like ex vivo engineering of hematopoietic stem cells or CAR-T cell manufacturing where permanent genetic modification of a cell population is the goal
- Integration carries a theoretical **insertional mutagenesis risk**: if integration disrupts or dysregulates an endogenous gene (particularly a proto-oncogene), it could contribute to oncogenic transformation, a risk documented in earlier-generation gamma-retroviral gene therapy trials and substantially mitigated in modern self-inactivating lentiviral designs through modified long terminal repeats and other safety modifications
- For applications where only transient nuclease/editor expression is desired (e.g., standard genome editing rather than stable transgene expression), lentiviral integration is generally undesirable, favoring AAV, LNP, or RNP delivery instead

### Adenovirus

#### Biology and Vector Design

Adenoviruses are non-enveloped, double-stranded DNA viruses that do not integrate into the host genome, instead delivering their genome as an episome. Engineered adenoviral vectors have progressively removed more viral genes across generations (first-generation E1/E3-deleted vectors through "gutless" or helper-dependent vectors lacking nearly all viral coding sequence) to reduce immunogenicity and increase cargo capacity.

**Key Points**

- Packaging capacity is substantially larger than AAV (up to ~36 kb for helper-dependent "gutless" vectors), accommodating large or multiple transgenes
- Adenoviral vectors transduce both dividing and non-dividing cells with high efficiency and produce very high vector titers, but as a naturally common human pathogen, they tend to elicit a strong innate and adaptive immune response, including in some cases serious systemic inflammatory reactions
- The strong immunogenicity that limits adenovirus for repeat-dose gene therapy is, conversely, an advantage for vaccine applications, where robust immune activation against a delivered antigen is the intended outcome

### Comparison of Major Viral Vector Platforms

| Feature | AAV | Lentivirus | Adenovirus |
| --- | --- | --- | --- |
| Genome type | ssDNA | ssRNA (reverse-transcribed) | dsDNA |
| Genome fate | Predominantly episomal | Integrates into host genome | Episomal |
| Packaging capacity | ~4.7 kb | ~8–10 kb | Up to ~36 kb (helper-dependent) |
| Expression duration | Long-term (non-dividing cells); diluted in dividing cells | Stable/permanent (integrated) | Transient |
| Immunogenicity | Low-moderate | Low-moderate | High |
| Divides/non-dividing cells | Both | Both | Both |
| Typical application | In vivo gene therapy | Ex vivo cell engineering, stable gene delivery | Vaccines, transient high-level expression |

### Vector Design Elements Common Across Platforms

**Key Points**

- **Promoter choice**: Ubiquitous promoters (e.g., CMV, CAG) drive broad expression, while tissue-specific promoters restrict expression to a desired cell type, improving safety and reducing off-target tissue effects
- **Self-inactivating (SIN) modifications**: Deletions in viral regulatory sequences (notably in lentiviral long terminal repeats) prevent the vector from driving its own re-expression after integration, reducing insertional activation risk of nearby genes
- **Regulatory elements**: Woodchuck hepatitis virus post-transcriptional regulatory element (WPRE) and similar sequences are commonly included to enhance transgene expression levels

### Non-Viral Delivery as Context and Comparison

**Key Points**

- Lipid nanoparticles (LNPs) and physical methods (electroporation, microinjection) represent the principal non-viral alternatives, generally offering lower immunogenicity and simpler manufacturing but typically less efficient in vivo tissue-specific delivery (with the notable exception of liver-directed LNP delivery) compared to viral vectors
- **[Inference]** The choice between viral and non-viral delivery is often driven less by a single dominant factor than by a combination of required expression duration, target tissue accessibility, transgene size, and acceptable manufacturing complexity/cost for the specific therapeutic or research goal

### Applications

- **In vivo gene therapy**: AAV-based delivery for monogenic diseases (e.g., inherited retinal disease, spinal muscular atrophy, hemophilia)
- **Ex vivo cell therapy manufacturing**: Lentiviral transduction of patient-derived T cells (CAR-T cell therapy) or hematopoietic stem cells (e.g., for sickle cell disease gene addition therapy)
- **Vaccine platforms**: Adenoviral vectors used as delivery vehicles for antigen-encoding sequences to elicit protective immunity
- **Genome editing delivery**: AAV or lentiviral delivery of CRISPR-Cas9, base editor, or prime editor components for both research and therapeutic genome editing applications

### Related Topics

- CRISPR-Cas9 engineering and Cas9 variant design
- Off-target effects and delivery methods
- Base editing and prime editing technologies
- CAR-T cell therapy and adoptive cell engineering
- Lipid nanoparticle formulation for nucleic acid delivery
- Vaccine platform design and immunogenicity
- Gene therapy clinical trial design and regulatory pathways