## Antibody Structure and Classes


### Overview

**Antibodies (immunoglobulins, Ig)** are glycoproteins produced by B-lineage cells that bind antigens with high specificity. Each antibody has two functional parts. The **variable region** recognizes a particular antigen. The **constant region** determines how the antibody is distributed in the body and which effector mechanisms it engages, such as complement activation, phagocyte recruitment and mast-cell sensitization. The five human heavy-chain **classes (isotypes)** are IgM, IgD, IgG, IgA and IgE. They differ in structure, tissue distribution, half-life and function.

**Foundations refresher**

- **B cells** express a membrane form of Ig as the B cell receptor (BCR). After activation, they differentiate into **plasma cells** that secrete soluble antibody with the same antigen specificity.
- **V(D)J recombination** assembles the variable-region exons from gene segments, and **somatic hypermutation** and **class switch recombination** (both driven by activation-induced cytidine deaminase, AID) later refine affinity and change the constant region while preserving the variable region.
- An **epitope** is the part of an antigen bound by an antibody. The corresponding antibody surface is the **paratope**.

### The Basic Immunoglobulin Unit

#### Chains and Domains

The basic antibody unit is a **Y-shaped heterotetramer** of two identical **heavy (H) chains** and two identical **light (L) chains**, held together by non-covalent interactions and **interchain disulfide bonds**.

| Feature | Heavy chain | Light chain |
| --- | --- | --- |
| Approximate mass | 50–70 kDa (about 50 kDa for γ, about 65–70 kDa for μ and ε) | About 25 kDa |
| Approximate length | About 450 residues (γ) | About 214 residues |
| Variable domain | VH | VL |
| Constant domains | CH1, CH2, CH3 (plus CH4 in μ and ε) | CL (one domain) |
| Types | μ, δ, γ, α, ε | κ (kappa) or λ (lambda) |

- Every domain is an **immunoglobulin fold** of about 110 amino acids: two β-sheets packed face to face (a β-sandwich) and stabilized by a conserved **intrachain disulfide bond**.
- A typical IgG has a total mass of about 150 kDa:

$$M_{\text{IgG}} \approx 2M_H + 2M_L \approx 2(50) + 2(25) = 150\ \text{kDa}$$

- Each light chain pairs with one heavy chain through VL–VH and CL–CH1 contacts, and an interchain disulfide links CL to CH1. The two heavy chains pair through CH3–CH3 contacts, and hinge-region disulfides add covalent linkage.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 480" width="760" height="480" font-family="Arial, sans-serif" font-size="12">

<rect width="760" height="480" fill="`#ffffff`" />

<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold">IgG Antibody Structure (svg_diagram)</text>

<rect x="185" y="125" width="50" height="60" fill="`#a5d6a7`" stroke="`#2e7d32`" />

<text x="210" y="159" text-anchor="middle">VL</text>

<rect x="185" y="190" width="50" height="60" fill="`#43a047`" stroke="`#2e7d32`" />

<text x="210" y="224" text-anchor="middle" fill="`#ffffff`">CL</text>

<rect x="240" y="125" width="50" height="60" fill="`#90caf9`" stroke="`#1565c0`" />

<text x="265" y="159" text-anchor="middle">VH</text>

<rect x="240" y="190" width="50" height="60" fill="`#4a90d9`" stroke="`#1565c0`" />

<text x="265" y="224" text-anchor="middle" fill="`#ffffff`">CH1</text>

<rect x="470" y="125" width="50" height="60" fill="`#90caf9`" stroke="`#1565c0`" />

<text x="495" y="159" text-anchor="middle">VH</text>

<rect x="470" y="190" width="50" height="60" fill="`#4a90d9`" stroke="`#1565c0`" />

<text x="495" y="224" text-anchor="middle" fill="`#ffffff`">CH1</text>

<rect x="525" y="125" width="50" height="60" fill="`#a5d6a7`" stroke="`#2e7d32`" />

<text x="550" y="159" text-anchor="middle">VL</text>

<rect x="525" y="190" width="50" height="60" fill="`#43a047`" stroke="`#2e7d32`" />

<text x="550" y="224" text-anchor="middle" fill="`#ffffff`">CL</text>

<rect x="185" y="118" width="105" height="7" fill="`#fb8500`" />

<text x="237" y="110" text-anchor="middle" font-size="11">CDRs (paratope)</text>

<rect x="470" y="118" width="105" height="7" fill="`#fb8500`" />

<text x="522" y="110" text-anchor="middle" font-size="11">CDRs (paratope)</text>

<line x1="225" y1="240" x2="255" y2="240" stroke="`#d00000`" stroke-width="3" />

<line x1="505" y1="240" x2="535" y2="240" stroke="`#d00000`" stroke-width="3" />

<rect x="175" y="110" width="125" height="150" fill="none" stroke="#555" stroke-dasharray="4,3" />

<text x="168" y="190" text-anchor="end" font-weight="bold">Fab</text>

<rect x="465" y="110" width="115" height="150" fill="none" stroke="#555" stroke-dasharray="4,3" />

<text x="590" y="190" font-weight="bold">Fab</text>

<polyline points="265,250 265,268 350,296 350,330" fill="none" stroke="`#1565c0`" stroke-width="2.5" />

<polyline points="495,250 495,268 410,296 410,330" fill="none" stroke="`#1565c0`" stroke-width="2.5" />

<line x1="352" y1="305" x2="408" y2="305" stroke="`#d00000`" stroke-width="3" />

<line x1="352" y1="311" x2="408" y2="311" stroke="`#d00000`" stroke-width="3" />

<text x="340" y="304" text-anchor="end" font-size="11">Hinge</text>

<line x1="295" y1="284" x2="465" y2="284" stroke="`#c1121f`" stroke-width="1.5" stroke-dasharray="5,3" />

<text x="380" y="277" text-anchor="middle" font-size="10" fill="`#c1121f`">papain cleavage</text>

<line x1="340" y1="324" x2="440" y2="324" stroke="`#7b2cbf`" stroke-width="1.5" stroke-dasharray="5,3" />

<text x="446" y="327" font-size="10" fill="`#7b2cbf`">pepsin cleavage</text>

<rect x="325" y="330" width="50" height="60" fill="`#4a90d9`" stroke="`#1565c0`" />

<text x="350" y="364" text-anchor="middle" fill="`#ffffff`">CH2</text>

<rect x="385" y="330" width="50" height="60" fill="`#4a90d9`" stroke="`#1565c0`" />

<text x="410" y="364" text-anchor="middle" fill="`#ffffff`">CH2</text>

<rect x="325" y="395" width="50" height="60" fill="`#4a90d9`" stroke="`#1565c0`" />

<text x="350" y="429" text-anchor="middle" fill="`#ffffff`">CH3</text>

<rect x="385" y="395" width="50" height="60" fill="`#4a90d9`" stroke="`#1565c0`" />

<text x="410" y="429" text-anchor="middle" fill="`#ffffff`">CH3</text>

<polygon points="380,352 388,360 380,368 372,360" fill="`#ffb703`" stroke="`#7f4f24`" />

<rect x="315" y="322" width="130" height="140" fill="none" stroke="#555" stroke-dasharray="4,3" />

<text x="455" y="400" font-weight="bold">Fc</text>

<rect x="20" y="343" width="14" height="14" fill="`#4a90d9`" />

<text x="42" y="355" font-size="11">Heavy chain domains</text>

<rect x="20" y="365" width="14" height="14" fill="`#43a047`" />

<text x="42" y="377" font-size="11">Light chain domains</text>

<rect x="20" y="387" width="14" height="14" fill="`#fb8500`" />

<text x="42" y="399" font-size="11">CDRs (paratope)</text>

<line x1="20" y1="416" x2="34" y2="416" stroke="`#d00000`" stroke-width="3" />

<text x="42" y="420" font-size="11">Interchain disulfide bonds</text>

<polygon points="27,431 34,438 27,445 20,438" fill="`#ffb703`" stroke="`#7f4f24`" />

<text x="42" y="442" font-size="11">N-glycan at Asn297 (CH2)</text>

<text x="380" y="474" text-anchor="middle" font-size="11" fill="#555">Each domain also has an intrachain disulfide (not drawn). Fab = VH, CH1, VL, CL. Fc = CH2, CH3.</text>

</svg>

#### Variable and Constant Regions

- **Variable (V) region:** the N-terminal domain of each chain. It contains **framework regions (FRs)**, which maintain the Ig fold, and **complementarity-determining regions (CDRs)**, three per variable domain (CDR1, CDR2, CDR3), which form the antigen-binding loops. A single IgG has six CDRs per antigen-binding site.
- **Constant (C) region:** encoded by a limited set of genes and shared among antibodies of the same isotype. It determines Fc receptor binding, complement activation, half-life and tissue transport.
- **Hypervariability:** sequence variability is concentrated in the CDRs (identified by Wu and Kabat). **CDR3 of the heavy chain (CDR-H3)** is the most diverse because it spans the V–D–J junction. Its length is typically around 10–15 residues in humans but varies widely (very long CDR-H3 loops occur in some broadly neutralizing antibodies and are exceptional in cattle).
- **Numbering schemes:** Kabat, Chothia and IMGT define CDR boundaries and residue numbering differently, so the scheme used must be stated when comparing sequences.

#### The Hinge Region

- The **hinge** lies between CH1 and CH2 in IgG, IgA and IgD. IgM and IgE lack a classical hinge and instead have an extra constant domain (CH2 in place of the hinge region and an added CH4).
- It provides **flexibility**, letting the two Fab arms vary their angle and reach to bind epitopes at different spacings, and it contains the interchain disulfides between heavy chains.
- Hinge length and disulfide number differ between subclasses:

| Subclass | Approximate hinge length | Interchain disulfides in hinge |
| --- | --- | --- |
| IgG1 | 15 residues | 2 |
| IgG2 | 12 residues | 4 |
| IgG3 | About 62 residues | About 11 |
| IgG4 | 12 residues | 2 |

#### Fragments Generated by Proteolysis

Classic enzymatic digestion (Porter and Edelman, 1959–1960s) defined the functional segments of IgG.

```mermaid
flowchart LR
    A["Intact IgG, about 150 kDa"] -->|"Papain, cuts above the hinge disulfides"| B["2 Fab fragments, about 50 kDa each"]
    A -->|"Papain"| C["1 Fc fragment, about 50 kDa"]
    A -->|"Pepsin, cuts below the hinge disulfides"| D["1 F(ab')2 fragment, about 100 kDa"]
    A -->|"Pepsin"| E["Fc region degraded to small peptides"]
    D -->|"Mild reduction"| F["2 Fab' fragments"]
```

| Fragment | Composition | Valency | Properties |
| --- | --- | --- | --- |
| **Fab** | VH + CH1 + VL + CL | 1 | Monovalent antigen binding, no Fc effector functions |
| **F(ab')2** | Two Fab arms joined by the hinge disulfides | 2 | Can cross-link and precipitate antigen, lacks Fc |
| **Fc** | CH2 + CH3 (from both heavy chains) | 0 | Binds Fc receptors, C1q and FcRn |
| **scFv** (engineered) | VH and VL joined by a peptide linker | 1 | Small recombinant fragment of about 25–30 kDa |

#### Light Chain Types

- Humans have **κ** and **λ** light chains. The ratio in human serum is about 60:40 κ:λ. In mice κ predominates (roughly 95%).
- Each B cell expresses **only one** light chain type (**isotypic exclusion**) and one allele of each chain (**allelic exclusion**).
- The two types are not known to differ in antigen-binding capacity, although usage patterns vary between individuals and disease states.

### The Antigen-Binding Site

- Antigen binding involves non-covalent forces: hydrogen bonds, van der Waals contacts, electrostatic interactions and hydrophobic effects.
- Typical antibody–protein-antigen interfaces bury roughly 600–900 Å2 on each side and involve about 15–22 residues per side (approximate). Residues enriched in paratopes include tyrosine, tryptophan, serine, asparagine and aspartate.
- Binding-site shapes vary with the antigen: **cavity** (haptens and small molecules), **groove** (peptides) and **planar** (large protein surfaces). Some antibodies use protruding loops to reach recessed epitopes.
- **Affinity** is the strength of a single paratope–epitope interaction, described by the dissociation constant:

$$K_d = \frac{k_{\text{off}}}{k_{\text{on}}}, \qquad \theta = \frac{[\text{Ag}]}{[\text{Ag}] + K_d}$$

where $\theta$ is the fraction of binding sites occupied at free antigen concentration $[\text{Ag}]$. Naive antibodies typically have $K_d$ values from micromolar to tens of nanomolar, while affinity-matured antibodies often reach low-nanomolar or better (approximate, antigen dependent).

- **Avidity** is the overall strength of a multivalent interaction. A bivalent IgG or a 10-valent IgM binding a repetitive antigen can show an apparent affinity orders of magnitude higher than its monovalent Fab, depending on epitope spacing and geometry.

### Genetic Basis of Antibody Structure

- **Gene loci (human):** heavy chain (*IGH*) on chromosome 14, κ (*IGK*) on chromosome 2 and λ (*IGL*) on chromosome 22.
- **Assembly:** the heavy chain V region is built from V, D and J segments, while light chain V regions use V and J segments. **RAG1/RAG2** cut at recombination signal sequences (the 12/23 rule), and **TdT** adds non-templated nucleotides, producing **junctional diversity**.
- **Combinatorial diversity:** the number of heavy–light combinations from germline segments alone is

$$N_{\text{comb}} = (N_{V_H}N_{D}N_{J_H}) \times (N_{V_\kappa}N_{J_\kappa} + N_{V_\lambda}N_{J_\lambda})$$

- Junctional diversity and somatic hypermutation expand this by many orders of magnitude, and estimates of the potential repertoire vary widely (commonly quoted figures exceed $10^{11}$ and are approximate). The actual number of distinct antibodies in an individual at one time is far smaller than the theoretical potential.
- **Constant region genes (human heavy chain locus, 5′ to 3′):** Cμ – Cδ – Cγ3 – Cγ1 – Cα1 – Cγ2 – Cγ4 – Cε – Cα2.

### Antigenic Determinants of Immunoglobulins

| Term | Definition | Location |
| --- | --- | --- |
| **Isotype** | Differences between classes and subclasses (and between κ and λ), present in all members of a species | Constant region |
| **Allotype** | Allelic variants between individuals of the same species (for example Gm, Km and Am markers) | Constant region |
| **Idiotype** | Unique antigenic determinants of a particular antibody's V region, including the paratope | Variable region |

### Membrane and Secreted Forms

- Membrane (mIg) and secreted (sIg) forms come from the same heavy-chain gene by **alternative RNA processing**. The secreted form (for example μs) ends in a hydrophilic tailpiece. The membrane form (μm) includes a transmembrane segment and a short cytoplasmic tail and associates with **Igα/Igβ (CD79A/B)**.
- Naive B cells coexpress **mIgM and mIgD** from a single long primary transcript spliced differently.
- Plasma cell differentiation shifts processing toward the secreted form.

### Immunoglobulin Classes and Subclasses

#### Summary Table

Values for serum concentration and half-life are approximate adult human ranges and vary between sources and individuals.

| Class | Heavy chain | Form | Approximate mass | Serum concentration (approx.) | Half-life (approx.) | Principal roles |
| --- | --- | --- | --- | --- | --- | --- |
| **IgM** | μ | Pentamer (with J chain); also hexamers | About 900–970 kDa | 0.4–2.3 mg/mL | About 5–10 days | First antibody in primary responses, strong complement activation, efficient agglutination |
| **IgD** | δ | Monomer | About 180 kDa | Trace (about 0.03–0.4 mg/mL) | About 2–3 days | Surface receptor on naive B cells, minor secreted roles |
| **IgG** | γ | Monomer | About 150 kDa | 7–16 mg/mL | About 21 days (IgG3 about 7 days) | Opsonization, neutralization, complement activation, ADCC, placental transfer |
| **IgA** | α | Monomer in serum, dimer (secretory) at mucosa | About 160 kDa (monomer), about 385–400 kDa (secretory) | 0.7–4 mg/mL | About 5–6 days | Mucosal defense, neutralization, immune exclusion |
| **IgE** | ε | Monomer | About 190 kDa | About 0.0001–0.0004 mg/mL (rises in atopy and parasitic infection) | About 2 days free; much longer when bound to mast cell FcεRI | Mast cell and basophil sensitization, allergy, helminth defense |

#### IgM

- Secreted IgM is usually a **pentamer** of five H₂L₂ units (ten antigen-binding sites) joined by disulfides and a **J chain** (about 15 kDa). Hexameric IgM without J chain also forms.
- The μ chain has four constant domains (Cμ1–Cμ4) and a **tailpiece** with a cysteine that supports polymerization.
- Individual binding sites often have low affinity (especially before somatic hypermutation), but **multivalency gives high avidity**.
- IgM is a potent activator of the classical complement pathway through C1q binding to Cμ3.
- It is transported across mucosal epithelium by the polymeric Ig receptor (pIgR) when J chain is present.
- **Natural IgM**, often polyreactive and produced without prior antigen exposure, provides early defense and helps clear apoptotic cells.

#### IgD

- Mainly a **membrane receptor** coexpressed with IgM on mature naive B cells.
- Secreted IgD is scarce. Its roles may include mucosal and respiratory immunity and interaction with basophils and other cells [function incompletely characterized].
- It has a long, protease-sensitive hinge.

#### IgG

- IgG is the **most abundant serum antibody** and the dominant class in secondary responses.
- It is a monomer with three constant heavy domains (CH1–CH3) and a hinge.
- Functions: neutralization, **opsonization** through Fcγ receptors, **complement activation**, **antibody-dependent cellular cytotoxicity (ADCC)** and **antibody-dependent cellular phagocytosis (ADCP)**.
- It is the only human class transported efficiently across the **placenta** (via FcRn), which provides passive immunity to the fetus.

| Property | IgG1 | IgG2 | IgG3 | IgG4 |
| --- | --- | --- | --- | --- |
| Approximate share of serum IgG | 60–70% | 20–30% | 5–8% | 1–4% |
| Typical antigens | Proteins | Polysaccharides | Proteins | Chronic or repeated protein exposure (for example allergens) |
| FcγR binding | Strong | Weak (variant dependent) | Strong | Moderate to weak |
| Complement activation | Strong | Weak | Strongest | Little or none |
| Half-life | About 21 days | About 21 days | About 7 days | About 21 days |
| Placental transfer | Efficient | Less efficient | Efficient | Efficient |
| Special features | Most commonly used therapeutic format | Poor effector function | Long hinge, highly flexible | **Fab-arm exchange**: half-molecules can swap, producing functionally monovalent, bispecific molecules |

#### IgA

- IgA is the **dominant antibody at mucosal surfaces** and by mass is produced in greater quantity than any other class, on the order of several grams per day in humans (approximate), mostly as secretory IgA.
- **Serum IgA** is mostly monomeric. **Mucosal IgA** is **dimeric** (two monomers joined by a J chain).
- Two subclasses exist in humans: **IgA1** (long, heavily O-glycosylated hinge, predominant in serum, susceptible to bacterial IgA1 proteases) and **IgA2** (shorter hinge, more protease resistant, relatively more abundant in some secretions such as the colon).
- **Secretory IgA:** dimeric IgA binds **pIgR** on the basolateral surface of epithelial cells and is transported across the cell (transcytosis). Cleavage of pIgR on the lumenal side leaves the **secretory component (SC)** attached to the IgA, which protects it from proteolysis.
- Functions: neutralization of toxins and microbes, **immune exclusion** (blocking attachment to epithelium), and shaping the microbiota. IgA is a poor activator of complement and does not usually promote strong inflammation.
- Breast milk (especially colostrum) delivers secretory IgA to the infant gut.

#### IgE

- IgE has four constant domains (Cε1–Cε4) and is present at the **lowest serum concentration** of any class.
- It binds with very high affinity to **FcεRI** on mast cells and basophils. Cross-linking of receptor-bound IgE by multivalent allergen triggers degranulation and release of histamine and other mediators.
- It also binds the low-affinity receptor **FcεRII (CD23)** on B cells and other cells.
- Roles: defense against **helminths** and some other parasites, and the central mediator of **type I hypersensitivity** (allergy and anaphylaxis).
- Anti-IgE therapy (omalizumab) reduces free IgE and FcεRI levels.

```mermaid
flowchart TD
    A["Immunoglobulin classes (isotypes)"] --> M["IgM: pentamer, first responder, complement activation"]
    A --> D["IgD: surface receptor on naive B cells"]
    A --> G["IgG: monomer, most abundant in serum, opsonization, placental transfer"]
    A --> AA["IgA: serum monomer, secretory dimer at mucosal surfaces"]
    A --> E["IgE: mast cell sensitization, allergy, helminth defense"]
```

### Fc Receptors and Related Receptors

| Receptor | Binds | Main cells | Function |
| --- | --- | --- | --- |
| **FcγRI (CD64)** | IgG (high affinity, monomeric IgG) | Monocytes, macrophages, activated neutrophils | Activating, phagocytosis |
| **FcγRIIa (CD32a)** | IgG (low affinity, immune complexes) | Myeloid cells, platelets | Activating |
| **FcγRIIb (CD32b)** | IgG (low affinity) | B cells, myeloid cells | **Inhibitory** (ITIM) |
| **FcγRIIIa (CD16a)** | IgG | NK cells, macrophages | **ADCC**, activating |
| **FcγRIIIb (CD16b)** | IgG | Neutrophils | Immune complex handling (GPI anchored) |
| **FcεRI** | IgE (very high affinity) | Mast cells, basophils | Degranulation |
| **FcεRII (CD23)** | IgE (low affinity) | B cells, other cells | Regulation of IgE responses |
| **FcαRI (CD89)** | IgA | Myeloid cells | Phagocytosis, activation |
| **pIgR** | J chain-containing dimeric IgA and pentameric IgM | Epithelial cells | Transcytosis to mucosal surfaces |
| **FcRn** | IgG (pH-dependent), albumin | Endothelium, epithelium, placenta, phagocytes | Recycling, extended half-life, placental and neonatal transfer |
| **TRIM21** | IgG, IgM, IgA (intracellular) | Most cells (cytosolic) | Antibody-dependent intracellular neutralization of incoming pathogens |

### Effector Functions

| Function | Mechanism | Main isotypes |
| --- | --- | --- |
| **Neutralization** | Binding blocks toxin activity or pathogen attachment and entry | IgG, IgA, IgM |
| **Opsonization** | Antibody-coated particles are recognized by FcγR (and complement receptors) on phagocytes | IgG1, IgG3 |
| **Complement activation** | C1q binds Fc regions in clustered antibodies (CH2 of IgG, Cμ3 of IgM), initiating the classical pathway, which leads to opsonization, inflammation and membrane attack complex formation | IgM, IgG3, IgG1 (IgG2 weakly) |
| **ADCC** | FcγRIIIa on NK cells recognizes antibody-coated target cells, triggering cytotoxic granule release | IgG1, IgG3 |
| **Mast cell and basophil degranulation** | Allergen cross-links FcεRI-bound IgE | IgE |
| **Mucosal protection** | Secretory IgA blocks adhesion and neutralizes in the lumen | IgA |
| **Passive immunity** | Placental IgG transfer (mostly in the third trimester) and milk IgA | IgG, IgA |
| **Agglutination and precipitation** | Multivalent antibodies cross-link particles or soluble antigens | IgM > IgG |

C1q binds efficiently only when multiple IgG Fc regions are close together. On cell surfaces, IgG can form **hexameric Fc–Fc assemblies** that bind C1q.

### Glycosylation and Half-Life

- **Asn297 N-glycan:** each IgG heavy chain has a conserved N-linked biantennary glycan in the CH2 domain. It maintains CH2 conformation and is needed for FcγR and C1q binding. Variations (core fucose, galactose, sialic acid and bisecting GlcNAc) modulate effector function. **Afucosylated** IgG1 binds FcγRIIIa more tightly and enhances ADCC (the basis for glycoengineered antibodies such as obinutuzumab).
- **FcRn recycling:** IgG taken up by pinocytosis is bound by FcRn in the acidic endosome (about pH 6) and returned to the cell surface, where neutral pH releases it. This rescues IgG from lysosomal degradation, giving IgG1, IgG2 and IgG4 a half-life of about three weeks. Engineered Fc variants (for example YTE or LS mutations) enhance FcRn binding at acidic pH and extend half-life.
- **Decay of antibody level** after a single dose or after loss of maternal transfer follows first-order kinetics:

$$C(t) = C_0 e^{-kt}, \qquad k = \frac{\ln 2}{t_{1/2}}, \qquad \frac{C(t)}{C_0} = 2^{-t/t_{1/2}}$$

For IgG1 ($t_{1/2} \approx 21$ days), the fraction remaining after 63 days is $2^{-3} = 0.125$. This explains why maternal IgG declines in infants over several months.

### Practical Examples

#### Example 1: Combinatorial Diversity Estimate

This script uses approximate numbers of functional gene segments to estimate germline combinatorial diversity. Actual counts depend on the reference and on individual haplotypes.

```python
# Approximate counts of functional human segments (illustrative)
vh, d, jh = 40, 23, 6
vk, jk = 35, 5
vl, jl = 30, 4

heavy = vh * d * jh
kappa = vk * jk
lam = vl * jl
light = kappa + lam
total = heavy * light

print(f"Heavy chain combinations: {heavy:,}")
print(f"Kappa combinations:       {kappa:,}")
print(f"Lambda combinations:      {lam:,}")
print(f"Light chain combinations: {light:,}")
print(f"Total combinatorial:      {total:,}")
```

**Output**



```
Heavy chain combinations: 5,520
Kappa combinations:       175
Lambda combinations:      120
Light chain combinations: 295
Total combinatorial:      1,628,400
```

Junctional diversity at the V–D–J and V–J joints and somatic hypermutation expand this figure by many orders of magnitude.

#### Example 2: Half-Life and Fraction Remaining

```python
import math

def fraction_remaining(t_days, half_life_days):
    k = math.log(2) / half_life_days
    return math.exp(-k * t_days)

for name, hl in [("IgG1", 21), ("IgG3", 7), ("IgA", 6), ("IgE (free)", 2)]:
    print(f"{name:<11} t1/2={hl:>2} d  remaining after 21 d: {fraction_remaining(21, hl):.3f}")
```

**Output**



```
IgG1        t1/2=21 d  remaining after 21 d: 0.500
IgG3        t1/2= 7 d  remaining after 21 d: 0.125
IgA         t1/2= 6 d  remaining after 21 d: 0.088
IgE (free)  t1/2= 2 d  remaining after 21 d: 0.001
```

#### Example 3: Interpreting SDS-PAGE Band Patterns

| Sample and condition | Expected approximate bands |
| --- | --- |
| IgG, non-reducing | One band near 150 kDa |
| IgG, reducing | Heavy chain near 50 kDa and light chain near 25 kDa |
| IgG after papain, non-reducing | Fab fragments (about 50 kDa) and Fc fragment (about 50 kDa) |
| IgG after pepsin, non-reducing | F(ab')2 near 100 kDa and small Fc-derived fragments |
| IgM, reducing | μ chain near 65–70 kDa and light chain near 25 kDa |

Exact apparent masses depend on glycosylation and gel conditions.

### Non-Conventional Antibodies and Species Differences

| Species or format | Feature |
| --- | --- |
| **Mouse** | IgG subclasses IgG1, IgG2a (IgG2c in some strains), IgG2b and IgG3. Isotype nomenclature is not equivalent to human subclass names. |
| **Rabbit** | A single IgG class, widely used for polyclonal and recombinant antibody production. |
| **Chicken (birds, reptiles, amphibians)** | **IgY**, functionally analogous to mammalian IgG and IgE, transferred to the egg yolk. |
| **Camelids (camels, llamas)** | **Heavy-chain-only antibodies (HCAbs)** lacking light chains and CH1. The single variable domain (**VHH**, "nanobody") is about 15 kDa and can bind cavities. Caplacizumab (a bivalent nanobody) is approved for acquired thrombotic thrombocytopenic purpura. |
| **Cartilaginous fish (sharks)** | **IgNAR** heavy-chain homodimers with single variable domains (**VNAR**). |
| **Jawless vertebrates (lamprey, hagfish)** | Use **variable lymphocyte receptors (VLRs)**, structurally unrelated to immunoglobulins. |

### Antibody Engineering and Therapeutic Formats

| Format or strategy | Description |
| --- | --- |
| **Monoclonal antibodies (mAbs)** | Derived from a single B cell clone. Humanization and fully human technologies (phage display, transgenic mice) reduce immunogenicity. |
| **Naming (legacy suffixes)** | -omab (murine), -ximab (chimeric), -zumab (humanized), -umab (human). The WHO naming scheme was revised in 2021 to use new stems such as -tug for unmodified immunoglobulins, but legacy names remain in use. |
| **Isotype choice** | IgG1 for strong effector function (for example rituximab, trastuzumab). IgG4 (often with a hinge-stabilizing S228P mutation) for reduced effector function (for example pembrolizumab, nivolumab). IgG2 for limited effector activity (for example panitumumab). |
| **Fc engineering** | Mutations such as LALA (L234A/L235A) or N297 variants reduce FcγR binding. YTE (M252Y/S254T/T256E) or LS (M428L/N434S) extend half-life. Afucosylation enhances ADCC. |
| **Fc-fusion proteins** | A receptor or peptide fused to an Fc (for example etanercept). |
| **Antibody fragments** | Fab, scFv and nanobodies for tissue penetration or special formats. |
| **Bispecific antibodies** | Bind two targets. Examples include the T-cell engager blinatumomab (CD19 × CD3) and emicizumab, which mimics factor VIII function. |
| **Antibody–drug conjugates (ADCs)** | Cytotoxic payload attached to an antibody through a linker. |

### Laboratory Analysis

| Method | Purpose |
| --- | --- |
| **Serum protein electrophoresis (SPEP) and immunofixation** | Detect monoclonal immunoglobulin ("M protein") and identify its heavy and light chain type. |
| **Serum free light chain assay** | Measures free κ and λ chains. A commonly used reference range for the κ:λ ratio is roughly 0.26–1.65, though ranges depend on the assay. |
| **Quantitative immunoglobulins (nephelometry or turbidimetry)** | Measure IgG, IgA and IgM levels. |
| **ELISA and isotyping assays** | Antigen-specific titers and isotype or subclass determination. |
| **Surface plasmon resonance and bio-layer interferometry** | Measure $k_{\text{on}}$, $k_{\text{off}}$ and $K_d$. |
| **X-ray crystallography and cryo-EM** | Atomic-level structure of antibody–antigen complexes. |
| **HDX-MS and mutational scanning** | Epitope mapping. |
| **Mass spectrometry (intact and peptide-level)** | Glycoform profiling, sequence confirmation and quality attributes of therapeutic mAbs. |

### Clinical Correlates

| Condition | Antibody-related feature |
| --- | --- |
| **X-linked agammaglobulinemia** | *BTK* mutation, near-absence of B cells and all immunoglobulin classes |
| **Selective IgA deficiency** | Most common primary immunodeficiency in people of European ancestry (roughly 1 in 300–700, approximate). Often asymptomatic. Anti-IgA antibodies can cause reactions to IgA-containing blood products. |
| **Hyper-IgM syndromes** | Defective class switching (for example *CD40LG*, *AICDA*) with normal or high IgM and low switched isotypes |
| **Multiple myeloma** | Clonal plasma cell expansion with monoclonal IgG (most common), IgA or light chain only (Bence Jones protein) |
| **Waldenström macroglobulinemia** | Monoclonal IgM, with possible hyperviscosity |
| **AL amyloidosis** | Misfolded clonal light chains deposit in tissues |
| **IgG4-related disease** | Fibroinflammatory disease with IgG4-positive plasma cell infiltration and often elevated serum IgG4 (elevated IgG4 alone is not diagnostic) |
| **Hemolytic disease of the fetus and newborn** | Maternal IgG against fetal red cell antigens (for example RhD) crosses the placenta |
| **Allergy and anaphylaxis** | Allergen-specific IgE bound to mast cells and basophils |
| **Autoimmune disease** | Autoantibodies of various isotypes. IgG autoantibodies cross the placenta and can cause neonatal disease. |

### Common Misconceptions

- **"All antibodies are Y-shaped monomers."** Only IgG, IgD and IgE (and serum IgA) are typically monomeric. Secreted IgM is usually pentameric and secretory IgA is dimeric.
- **"The Fab region is the only part that matters for function."** The Fc region determines effector functions, half-life and tissue distribution.
- **"Class switching changes what the antibody recognizes."** It changes only the constant region. Antigen specificity remains the same.
- **"IgG4 is just a weaker IgG."** IgG4 has distinctive behavior, including Fab-arm exchange and anti-inflammatory properties, and is associated with chronic antigen exposure.
- **"IgE is only important in allergy."** IgE is also part of the defense against helminths and some other parasites.
- **"IgA is only found in secretions."** Serum IgA is substantial, though secretory IgA is the major form at mucosal surfaces.
- **"A higher number of binding sites always means higher affinity."** Valency increases **avidity**, not the intrinsic affinity of each binding site.

### Key Points

- An antibody is a heterotetramer of two heavy and two light chains built from Ig-fold domains. Fab regions bind antigen through six CDRs, and the Fc region mediates effector functions.
- The V region provides diversity (through V(D)J recombination, junctional diversity and somatic hypermutation), while the C region defines the **isotype**: IgM, IgD, IgG, IgA or IgE.
- **IgM** is a pentameric first responder, **IgG** is the most abundant and long-lived serum class and crosses the placenta, **IgA** protects mucosal surfaces as secretory dimers, **IgE** sensitizes mast cells for allergy and anti-parasite immunity, and **IgD** is mainly a naive B cell receptor.
- Subclasses (IgG1–4, IgA1–2) differ in hinge structure, Fc receptor and complement interactions, and half-life.
- Fc receptors, complement, FcRn and pIgR link antibody structure to functions such as phagocytosis, ADCC, transcytosis and half-life extension.
- Glycosylation at Asn297 and hinge design influence therapeutic antibody properties, and engineering of these features underlies many modern biologics.

### Conclusion

Antibody structure explains both the specificity and the versatility of humoral immunity. The modular domain architecture lets variable regions evolve to recognize nearly any antigen while constant regions provide a limited set of effector programs tuned for different tissues and threats. Knowledge of this structure underlies clinical diagnostics (electrophoresis and quantitative Ig testing), the interpretation of immunodeficiencies and monoclonal gammopathies, and the design of antibody-based therapeutics.

### Related Topics

- B cell development, V(D)J recombination and allelic exclusion
- B cell activation, somatic hypermutation and class switch recombination
- Fc receptors and cellular effector mechanisms (ADCC, phagocytosis)
- The complement system and classical pathway activation
- Mucosal immunity and the IgA system
- Neonatal immunity, FcRn biology and maternal antibody transfer
- Hypersensitivity reactions and IgE-mediated disease
- Therapeutic monoclonal antibodies, bispecifics and antibody–drug conjugates
- Antibody repertoire sequencing and structural immunology
- Primary immunodeficiencies affecting antibody production