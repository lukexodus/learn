## Innate Immunity in Invertebrates and Plants


### Overview

Invertebrates and plants lack adaptive immune systems with somatically recombined receptors (no B/T cell receptor diversification, no immunological memory in the vertebrate sense), and instead rely entirely on **innate immune mechanisms**: germline-encoded pattern recognition receptors, rapid antimicrobial effector responses, and physical/behavioral defenses. Despite their evolutionary distance from vertebrates, these systems share deep mechanistic homology with vertebrate innate immunity, most notably in Toll/Toll-like receptor signaling, illustrating strong evolutionary conservation of core innate immune architecture across kingdoms.

### Invertebrate Innate Immunity: General Principles

Invertebrates rely on a combination of:

- **Physical barriers**: Cuticle (insects), exoskeleton, mucus layers, and epithelial surfaces.
- **Cellular immunity**: Hemocytes (insects, other arthropods) or coelomocytes (annelids, echinoderms) performing phagocytosis, encapsulation, and nodulation.
- **Humoral immunity**: Secreted antimicrobial peptides (AMPs), the prophenoloxidase (proPO) cascade, and complement-like opsonins.
- **Pattern recognition receptors**: Peptidoglycan recognition proteins (PGRPs), Gram-negative binding proteins (GNBPs), and Toll receptors that detect conserved microbial molecular patterns.

### Insect Immunity: The Drosophila Model

*Drosophila melanogaster* is the principal model organism for invertebrate innate immunity, and its study directly informed the discovery of the vertebrate Toll-like receptor family.

**The Toll Pathway**

Originally identified for its role in *Drosophila* embryonic dorsoventral patterning, the Toll receptor was subsequently found to be essential for antifungal and antimicrobial defense, a discovery that led directly to the identification of mammalian Toll-like receptors (TLRs) as homologous innate immune sensors.

Unlike mammalian TLRs, which often bind PAMPs directly, *Drosophila* Toll does **not** bind microbial molecules directly. Instead, activation proceeds through a proteolytic cascade:

1. Fungal or Gram-positive bacterial cell wall components (e.g., β-1,3-glucan, lysine-type peptidoglycan) are detected by soluble pattern recognition proteins (e.g., GNBP3, PGRP-SA).
2. This triggers a serine protease cascade culminating in cleavage of the cytokine-like protein **Spätzle**.
3. Cleaved Spätzle binds and activates the Toll receptor.
4. Toll signals intracellularly via **MyD88, Tube, and Pelle** (homologous to the mammalian MyD88-IRAK signaling axis).
5. This leads to degradation of **Cactus** (homologous to mammalian IκB), releasing the NF-κB-family transcription factors **Dif/Dorsal**.
6. Dif/Dorsal translocate to the nucleus and drive transcription of antimicrobial peptide genes, predominantly effective against fungi and Gram-positive bacteria (e.g., **Drosomycin**).

**The IMD Pathway**

A parallel pathway responding predominantly to Gram-negative bacteria (detected via diaminopimelic acid-type peptidoglycan):

1. PGRP-LC/LE recognizes Gram-negative peptidoglycan.
2. Signals through the adaptor **IMD** (homologous to mammalian RIP1), engaging a pathway analogous to mammalian TNF receptor signaling.
3. Activates the NF-κB-family transcription factor **Relish**.
4. Drives transcription of antimicrobial peptides predominantly effective against Gram-negative bacteria (e.g., **Diptericin**, **Attacin**).

```mermaid
flowchart TD
    A[Fungi / Gram-positive Bacteria] --> B[GNBP3, PGRP-SA Recognition]
    B --> C[Protease Cascade]
    C --> D[Spatzle Cleavage]
    D --> E[Toll Receptor Activation]
    E --> F[MyD88-Tube-Pelle Signaling]
    F --> G[Cactus Degradation]
    G --> H[Dif/Dorsal Nuclear Translocation]
    H --> I[Drosomycin and Antifungal AMPs]

    J[Gram-negative Bacteria] --> K[PGRP-LC/LE Recognition]
    K --> L[IMD Adaptor Signaling]
    L --> M[Relish Activation]
    M --> N[Diptericin and Antibacterial AMPs]
```

### The Prophenoloxidase (proPO) Cascade and Melanization

A humoral defense pathway largely unique to arthropods: recognition proteins bind microbial surfaces and activate a serine protease cascade converting inactive **prophenoloxidase** to active **phenoloxidase**, which oxidizes phenolic substrates to produce **melanin**. Melanin deposition around pathogens or wound sites:

- Physically sequesters the pathogen (encapsulation, when combined with hemocyte layers)
- Generates cytotoxic reactive intermediates (quinones, reactive oxygen species) during the reaction
- Contributes to wound sealing and clotting

### Cellular Immune Responses in Insects

- **Phagocytosis**: Plasmatocytes engulf small particles and microbes, analogous to vertebrate macrophage function.
- **Encapsulation**: Layers of hemocytes surround objects too large to phagocytose (e.g., parasitoid wasp eggs), often combined with melanization.
- **Nodulation**: Hemocytes aggregate around larger clusters of bacteria, trapping them within a melanized nodule.

### RNA Interference as Antiviral Innate Immunity

In invertebrates (and plants), **RNA interference (RNAi)** functions as a principal antiviral innate immune mechanism, distinct from the interferon-based systems of vertebrates:

1. Viral double-stranded RNA (dsRNA), produced during replication of many viruses, is recognized and cleaved by the endonuclease **Dicer-2** into small interfering RNAs (siRNAs).
2. siRNAs are loaded into the **RNA-induced silencing complex (RISC)**, incorporating an Argonaute-family protein.
3. RISC uses the siRNA as a guide to recognize and cleave complementary viral RNA, degrading the viral genome/transcripts and restricting replication.

This siRNA-based antiviral pathway is considered a major, evolutionarily ancient innate antiviral mechanism, notably distinct from (though partially convergent in downstream effect with) the interferon-based antiviral responses of vertebrates.

### Comparative Note: Absence of Adaptive Immunity

Invertebrates lack recombination-activating gene (RAG)-mediated somatic receptor diversification and lack classical immunological memory as defined in vertebrates. However, phenomena resembling enhanced, sometimes pathogen-specific, secondary responses have been documented in some invertebrate species, an area sometimes referred to as **"innate immune priming"**. [Inference: the mechanistic basis and degree of specificity of these priming phenomena vary across species and remain an active area of research, and their homology to vertebrate immunological memory is limited and mechanistically distinct.]

### Plant Innate Immunity: General Principles

Plants, like invertebrates, lack circulating immune cells and antibody-based adaptive immunity, relying instead on:

- **Cell-autonomous defense**: Every plant cell is capable of mounting its own defense response, since plants lack a specialized, mobile immune cell population equivalent to leukocytes.
- **Physical barriers**: Cell walls, cuticle, and induced structural reinforcements (e.g., callose deposition, lignification).
- **Systemic signaling**: Chemical and, in some cases, electrical/hydraulic signals propagate defense information across the whole plant despite the absence of a circulatory or nervous system.

### The Plant Immune System: Two-Tiered Recognition

**Layer 1 — PAMP-Triggered Immunity (PTI)**

Cell-surface **pattern recognition receptors (PRRs)** detect conserved microbial signatures.

- **FLS2** recognizes bacterial flagellin (specifically the conserved flg22 epitope).
- **EFR** recognizes bacterial elongation factor Tu (EF-Tu).
- **CERK1** recognizes fungal chitin.

PRR activation triggers PTI responses: reactive oxygen species (ROS) burst, callose deposition at the cell wall, stomatal closure (restricting bacterial entry), and induction of defense gene transcription. PTI provides broad, relatively weak, basal resistance effective against most non-adapted microbes.

**Layer 2 — Effector-Triggered Immunity (ETI)**

Successful pathogens deploy secreted **effector proteins** into host cells to suppress PTI. Plants counter with intracellular **resistance (R) proteins**, predominantly of the **NLR (nucleotide-binding leucine-rich repeat)** class — structurally and conceptually analogous to animal NLR inflammasome sensors, though evolved independently. NLR-mediated effector recognition (following the gene-for-gene model) triggers a markedly stronger, typically localized response including the **hypersensitive response (HR)**, a rapid, controlled cell death at the infection site that restricts pathogen spread, especially effective against biotrophic pathogens dependent on living host tissue.

```mermaid
flowchart TD
    A[Pathogen-Associated Molecular Patterns] --> B["Cell-surface PRRs: FLS2, EFR, CERK1"]
    B --> C[PAMP-Triggered Immunity]
    C --> D[ROS Burst, Callose Deposition, Stomatal Closure]

    E[Pathogen Effector Proteins] --> F[Suppress PTI]
    F --> G[Intracellular NLR R-Protein Recognition]
    G --> H[Effector-Triggered Immunity]
    H --> I[Hypersensitive Response - Localized Cell Death]
    I --> J[Systemic Acquired Resistance]
```

### Systemic Acquired Resistance (SAR)

Following a localized HR, plants can mount a whole-plant, long-lasting resistance response called **systemic acquired resistance**, substantially mediated by the hormone **salicylic acid**. SAR provides broad-spectrum, primed resistance against subsequent, often unrelated, pathogen challenges throughout the plant, not just at the original infection site. A related pathway, **induced systemic resistance (ISR)**, is triggered by beneficial rhizosphere microbes and is predominantly mediated by **jasmonic acid** and **ethylene** signaling rather than salicylic acid, and is generally more effective against necrotrophic pathogens and herbivorous insects.

### Plant Hormonal Signaling in Defense

| Hormone | Primary Role | Effective Against |
| --- | --- | --- |
| Salicylic acid (SA) | Mediates SAR; activates PR (pathogenesis-related) protein expression | Biotrophic pathogens |
| Jasmonic acid (JA) | Mediates wound/herbivory response and ISR | Necrotrophic pathogens, herbivorous insects |
| Ethylene | Often acts synergistically with JA | Necrotrophic pathogens |

The SA and JA/ethylene pathways frequently exhibit antagonistic crosstalk, allowing plants to prioritize the defense response most appropriate to the specific attacker encountered.

### RNAi-Based Antiviral Defense in Plants

As in invertebrates, plants rely heavily on **RNA silencing** as a principal antiviral defense mechanism:

1. Viral dsRNA replication intermediates are processed by plant **Dicer-like (DCL)** proteins into small interfering RNAs.
2. These are loaded into plant **Argonaute**-containing RISC complexes, guiding sequence-specific degradation of viral RNA.
3. Notably, many plant viruses encode **RNA silencing suppressor proteins** as a counter-defense, illustrating an ongoing evolutionary arms race analogous to bacterial effector suppression of PTI.

Plants additionally exploit the mobile nature of small RNA silencing signals, allowing systemic spread of antiviral silencing signals ahead of the infection front through plasmodesmata and the phloem.

### Comparative Summary: Invertebrate, Plant, and Vertebrate Innate Immunity

| Feature | Insects (e.g., *Drosophila*) | Plants | Vertebrates (Innate Component) |
| --- | --- | --- | --- |
| Key PRR family | Toll (via Spätzle), PGRPs | Cell-surface PRRs (FLS2, EFR), NLRs | TLRs, NLRs, RIG-I-like receptors |
| Central NF-κB-like TF | Dif/Dorsal, Relish | Not NF-κB-based; WRKY transcription factors | NF-κB family |
| Second-tier intracellular sensing | Limited direct analog | NLR-mediated ETI | NLR inflammasomes |
| Antiviral RNA mechanism | siRNA/RNAi (Dicer-2, RISC) | siRNA/RNAi (DCL, RISC) | Interferon system (primary); RNAi role more limited |
| Adaptive immunity | Absent | Absent | Present (complements innate layer) |
| Cell-autonomy of defense | Partially (hemocyte-mediated) | Fully cell-autonomous, no immune cells | Partially (many innate responses cell-autonomous, plus dedicated immune cells) |

### Worked Example: Interpreting Cross-Kingdom Homology

**Scenario**: A newly characterized plant NLR protein and a *Drosophila* Toll receptor are compared alongside a mammalian TLR4 and NLRP3.

**Key Points**

- The *Drosophila* Toll receptor and mammalian TLR4 share structural and signaling homology (leucine-rich repeat ectodomains, TIR domain signaling via MyD88), reflecting deep evolutionary conservation of this receptor family, despite Toll's discovery in a developmental rather than immune context.
- The plant NLR and mammalian NLRP3 both use nucleotide-binding leucine-rich repeat architecture for intracellular sensing, but these arose through convergent evolution rather than direct common descent as dedicated immune sensors, since plants and animals diverged before either lineage's immune-specific NLR expansion.
- All four proteins illustrate a broader evolutionary principle: pattern-recognition-based innate immunity, and specifically leucine-rich-repeat-based sensing architecture, has been repeatedly co-opted and elaborated across highly divergent eukaryotic lineages, even where adaptive immune systems are entirely absent (plants, insects) or present alongside it (vertebrates).

**Related Topics**

- Toll-Like Receptor Signaling in Vertebrates
- Pattern Recognition Receptors and PAMP/DAMP Sensing
- Plant Tissue Culture and Genetic Transformation
- Inflammasomes and NLR Biology
- RNA Interference Mechanisms and Applications
- Systemic Acquired Resistance and Plant Hormone Signaling
- Comparative Immunology Across Taxa