## Vaccine Types and Mechanisms


### Overview

Vaccination is the deliberate exposure of the immune system to an antigen or antigen-encoding material in a controlled, attenuated form, with the goal of generating immunological memory that provides protection against future exposure to the actual pathogen. Vaccine design must balance immunogenicity (the ability to elicit a robust, durable adaptive immune response) against safety, and different platforms achieve this balance through fundamentally different mechanisms of antigen delivery and presentation.

### Core Immunological Principles Underlying Vaccination

**Key Points**

- Vaccines aim to generate immunological memory via memory B cells (capable of rapid antibody production upon re-exposure) and memory T cells (both CD4+ and CD8+), rather than solely producing a transient antibody response.
- Effective vaccines typically require engagement of the innate immune system to provide the inflammatory signals ("danger signals") necessary to activate antigen-presenting cells (APCs) and drive robust adaptive responses — this is the rationale behind adjuvants.
- The route of antigen presentation determines whether CD4+ helper T cells (via MHC Class II, from exogenous antigen processing) or CD8+ cytotoxic T cells (via MHC Class I, generally requiring endogenous antigen synthesis) are preferentially activated. This distinction is central to why platform choice matters for pathogens requiring strong cellular immunity (e.g., intracellular pathogens, tumors) versus primarily humoral protection.
- A primary immunization followed by one or more booster doses exploits the properties of the secondary immune response: memory cell clonal expansion is faster, of greater magnitude, and produces higher-affinity antibodies due to prior somatic hypermutation and affinity maturation in germinal centers.

```mermaid
flowchart TD
    A[Vaccine Antigen Administered] --> B[Antigen-Presenting Cell Uptake]
    B --> C{Presentation Pathway}
    C -->|Exogenous processing, MHC II| D[CD4+ Helper T Cell Activation]
    C -->|Endogenous synthesis, MHC I| E[CD8+ Cytotoxic T Cell Activation]
    D --> F[B Cell Help via CD40L/Cytokines]
    F --> G[Germinal Center Reaction]
    G --> H[Affinity Maturation and Class Switching]
    H --> I[Memory B Cells + Plasma Cells]
    E --> J[Memory CD8+ T Cells]
    D --> K[Memory CD4+ T Cells]
    I --> L[Long-Term Protective Immunity]
    J --> L
    K --> L
```

### Live-Attenuated Vaccines

Contain a weakened form of the pathogen that retains the ability to replicate but has substantially reduced pathogenicity, typically achieved through serial passage in non-native cell culture conditions to select for mutations that reduce virulence.

- **Mechanism**: Because the organism replicates within the host, it closely mimics natural infection, engaging multiple innate sensing pathways and delivering antigen through both exogenous and endogenous processing routes. This generates robust humoral immunity, strong CD8+ cytotoxic T cell responses, and often durable, sometimes lifelong, immunity from few doses.
- **Examples**: Measles-mumps-rubella (MMR), varicella (chickenpox), oral polio vaccine (OPV), yellow fever, intranasal live-attenuated influenza vaccine, rotavirus.
- **Limitations**: Generally contraindicated in immunocompromised individuals and pregnant women due to the (rare) risk of the attenuated organism causing disease or reverting toward virulence. Requires cold-chain storage in most cases, complicating distribution in resource-limited settings.

### Inactivated (Killed) Vaccines

Contain whole pathogens that have been chemically (e.g., formaldehyde) or physically (e.g., heat) inactivated, eliminating replication capacity while preserving antigenic structure.

- **Mechanism**: Because the pathogen cannot replicate, antigen is presented almost exclusively via the exogenous/MHC Class II pathway, favoring humoral (antibody) responses and CD4+ T cell help, with comparatively weaker CD8+ cytotoxic responses. This generally necessitates multiple doses and periodic boosters to sustain protective titers.
- **Examples**: Inactivated poliovirus vaccine (IPV), hepatitis A vaccine, rabies vaccine, whole-cell pertussis (largely historical), injectable influenza vaccine (standard formulations).
- **Limitations**: Weaker and less durable immunity per dose compared to live-attenuated platforms; requires adjuvants and booster schedules.

### Subunit, Recombinant Protein, and Polysaccharide Vaccines

These platforms use only a specific, purified component of the pathogen rather than the whole organism, improving safety by eliminating any replication risk.

- **Protein Subunit Vaccines**: Use purified or recombinantly expressed pathogen proteins. Example: hepatitis B vaccine (recombinant HBsAg produced in yeast), acellular pertussis, recombinant HPV vaccine (virus-like particles composed of the L1 capsid protein).
- **Polysaccharide Vaccines**: Use purified bacterial capsular polysaccharide antigens. A key limitation is that polysaccharides are T cell-independent antigens — they activate B cells directly without CD4+ T cell help, producing a weaker response with poor immunological memory and minimal efficacy in children under two years old, whose B cells respond poorly to T-independent antigens.
- **Conjugate Vaccines**: Chemically link a polysaccharide antigen to a carrier protein (e.g., a modified diphtheria or tetanus toxoid), converting the response into a T cell-dependent one. This enables CD4+ T cell help, driving germinal center formation, immunological memory, and efficacy in infants. Examples: *Haemophilus influenzae* type b (Hib), pneumococcal conjugate vaccine (PCV), meningococcal conjugate vaccine.

```mermaid
flowchart LR
    A[Bare Polysaccharide Antigen] -->|Direct B cell activation| B[T-Independent Response]
    B --> C[Weak memory, poor response in infants]
    A --> D[Conjugation to Carrier Protein]
    D --> E[Carrier Peptide Presented on MHC II]
    E --> F[CD4+ T Cell Help Recruited]
    F --> G[T-Dependent Response]
    G --> H[Germinal Center Formation, Robust Memory, Infant Efficacy]
```

### Toxoid Vaccines

Use chemically or heat-inactivated bacterial exotoxins that retain antigenicity but not toxicity, eliciting neutralizing antibodies against the toxin itself rather than the organism. Examples: tetanus toxoid, diphtheria toxoid. These are relevant when disease pathology is driven primarily by a secreted toxin rather than by the invading organism itself.

### Viral Vector Vaccines

Use a genetically engineered virus (typically rendered replication-incompetent or replication-limited) as a delivery vehicle to introduce genetic material encoding a target pathogen's antigen into host cells.

- **Mechanism**: The vector infects host cells, which then transcribe and translate the encoded antigen endogenously, allowing the antigen to enter the MHC Class I pathway and drive robust CD8+ cytotoxic T cell responses, in addition to antibody responses to the expressed antigen.
- **Examples**: Adenoviral vector vaccines (e.g., Ad26-based and ChAdOx1-based COVID-19 vaccines), Ebola vaccine (rVSV-ZEBOV, using a recombinant vesicular stomatitis virus vector).
- **Limitations**: Pre-existing immunity to the vector itself (particularly relevant for common human adenovirus serotypes) can blunt the immune response to subsequent doses, which has motivated the use of rare-serotype or non-human adenoviral vectors in some vaccine designs.

### Nucleic Acid Vaccines (mRNA and DNA)

**mRNA Vaccines**

Deliver messenger RNA encoding the target antigen, typically encapsulated in lipid nanoparticles (LNPs) that protect the RNA from degradation and facilitate cellular uptake and endosomal escape.

- **Mechanism**: Host ribosomes translate the delivered mRNA directly, producing antigen endogenously within the cytoplasm. This antigen enters the MHC Class I pathway for CD8+ T cell priming, and can also be secreted or displayed on the cell surface for uptake by other APCs and B cell recognition, generating both cellular and humoral immunity. The mRNA itself is designed to be transient, typically degraded within days, and does not integrate into the host genome.
- **Examples**: BNT162b2 (Pfizer-BioNTech) and mRNA-1273 (Moderna) COVID-19 vaccines.
- **Advantages**: Rapid design and manufacturing once a target antigen sequence is known, since production does not require growing the actual pathogen or protein expression systems; this made mRNA platforms notably faster to deploy during the COVID-19 pandemic response than traditional platforms.

**DNA Vaccines**

Deliver plasmid DNA encoding the antigen, requiring the DNA to enter the nucleus for transcription before translation can occur, generally requiring specialized delivery methods (electroporation) to achieve adequate cellular uptake and immunogenicity in humans. [Inference: DNA vaccine platforms have seen more limited clinical-stage success in humans compared to mRNA platforms, though this is an active area of ongoing development and the relative maturity of the two platforms may continue to shift.]

```mermaid
flowchart TD
    A[Lipid Nanoparticle-Encapsulated mRNA] --> B[Cellular Uptake, Endosomal Escape]
    B --> C[Cytoplasmic Ribosomal Translation]
    C --> D[Endogenous Antigen Production]
    D --> E[Proteasomal Processing]
    E --> F[MHC Class I Presentation]
    F --> G[CD8+ Cytotoxic T Cell Priming]
    D --> H[Antigen Secretion or Surface Display]
    H --> I[Uptake by Professional APCs]
    I --> J[MHC Class II Presentation]
    J --> K[CD4+ T Cell Help]
    K --> L[B Cell Activation and Antibody Production]
```

### Adjuvants

Adjuvants are substances co-administered with an antigen to enhance the magnitude, breadth, or durability of the resulting immune response, particularly important for inactivated, subunit, and toxoid vaccines that lack the intrinsic immunostimulatory signals of live or replicating platforms.

- **Aluminum salts (alum)**: The most widely used adjuvant historically; promotes a depot effect (slow antigen release) and activates the NLRP3 inflammasome, favoring a Th2-skewed antibody response.
- **Oil-in-water emulsions** (e.g., MF59, AS03): Enhance local innate immune cell recruitment and antigen uptake.
- **TLR agonists** (e.g., monophosphoryl lipid A, CpG oligodeoxynucleotides): Directly engage pattern recognition receptors to mimic pathogen-associated molecular pattern (PAMP) signaling, promoting stronger and more balanced Th1/Th2 responses.

### Comparative Summary

| Platform | Antigen Delivery | Primary Immune Bias | Replication-Competent | Representative Example |
| --- | --- | --- | --- | --- |
| Live-attenuated | Weakened whole organism | Strong humoral + CD8+ | Yes (attenuated) | MMR, varicella |
| Inactivated | Killed whole organism | Humoral, weaker CD8+ | No | IPV, hepatitis A |
| Protein subunit | Purified/recombinant protein | Humoral | No | Hepatitis B, HPV |
| Polysaccharide | Bacterial capsule polysaccharide | Weak, T-independent | No | Older pneumococcal formulations |
| Conjugate | Polysaccharide + carrier protein | Humoral, T-dependent | No | Hib, PCV |
| Toxoid | Inactivated exotoxin | Anti-toxin humoral | No | Tetanus, diphtheria |
| Viral vector | Vector-delivered antigen gene | Humoral + strong CD8+ | Usually replication-incompetent | ChAdOx1, Ad26 |
| mRNA | Lipid nanoparticle-encapsulated mRNA | Humoral + strong CD8+ | No (non-replicating) | BNT162b2, mRNA-1273 |

### Clinical Example

**Example**

An infant receiving the routine immunization schedule is given a pneumococcal conjugate vaccine (PCV) rather than the older unconjugated pneumococcal polysaccharide vaccine. Because the infant's immune system responds poorly to T cell-independent antigens at this age, using the conjugate formulation (polysaccharide linked to a carrier protein) recruits CD4+ T cell help, enabling germinal center formation and durable immunological memory that the unconjugated formulation could not reliably achieve in this age group.

### Related Topics

- Primary vs. Secondary Adaptive Immune Responses and Immunological Memory
- Germinal Center Reactions and Affinity Maturation
- Pattern Recognition Receptors and Innate Immune Sensing
- Herd Immunity and Vaccine-Preventable Disease Epidemiology
- Vaccine Safety Monitoring and Adverse Event Surveillance Systems
- mRNA Vaccine Manufacturing and Lipid Nanoparticle Design
- T Cell-Dependent vs. T Cell-Independent B Cell Activation