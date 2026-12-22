## Sources of DNA Damage


### Overview

**DNA damage** is any chemical or structural change to DNA that alters its coding properties, base-pairing, helical structure, or replication and transcription. It is distinct from a **mutation**, which is a permanent change in the nucleotide sequence. Damage is a physical lesion that a cell can recognize and repair. A mutation arises when damage is misrepaired, bypassed by an error-prone polymerase, or replicated before repair.

Sources fall into two broad classes:

- **Endogenous sources**: processes arising within the cell (spontaneous chemistry, metabolism, replication errors).
- **Exogenous sources**: agents from the environment (radiation, chemicals, infectious agents, therapeutic drugs).

Refresher on the DNA backbone and bases: DNA is a polymer of deoxyribonucleotides joined by phosphodiester bonds between the 3′-OH of one sugar and the 5′-phosphate of the next. Each sugar carries one of four bases (A, T, G, C), which pair through hydrogen bonds (A=T, G≡C). Chemical reactivity of the exocyclic amino groups, ring nitrogens, the N-glycosidic bond and the sugar-phosphate backbone is the basis for most damage.

**Key Points**

- A typical mammalian cell is estimated to sustain on the order of tens of thousands of DNA lesions per day from endogenous processes alone. Published estimates vary by lesion type and method, so treat such figures as orders of magnitude [Unverified].
- Most lesions are repaired. Persistence of lesions, or error-prone repair, drives mutagenesis, cancer, aging and cell death.
- Different sources produce characteristic lesion types, and these map to distinct repair pathways (base excision repair, nucleotide excision repair, mismatch repair, homologous recombination, non-homologous end joining).
- Lesion types are not exclusive to one source. For example, reactive oxygen species arise both endogenously (mitochondria) and exogenously (ionizing radiation).

### Classification of Sources

```mermaid
flowchart TD
    A[Sources of DNA Damage] --> B[Endogenous]
    A --> C[Exogenous]
    B --> B1[Spontaneous hydrolysis: depurination, deamination]
    B --> B2[Reactive oxygen species]
    B --> B3[Reactive nitrogen species and lipid peroxidation products]
    B --> B4[Alkylation by endogenous methyl donors]
    B --> B5[Replication errors and stress]
    B --> B6[Topoisomerase and nuclease activity, programmed breaks]
    C --> C1[Ultraviolet radiation]
    C --> C2[Ionizing radiation]
    C --> C3[Chemical mutagens and carcinogens]
    C --> C4[Chemotherapeutic agents]
    C --> C5[Pathogens and viruses]
```

### Endogenous Sources

#### Spontaneous Hydrolysis

Water attacks chemical bonds in DNA at physiological temperature and pH.

**Depurination (apurinic site formation)**

Hydrolysis of the N-glycosidic bond releases a purine (A or G) and leaves an **apurinic/apyrimidinic (AP) site**, also called an abasic site. The sugar-phosphate backbone stays intact. A mammalian cell is commonly cited as losing on the order of 10,000 purines per day by this route. Depyrimidination is roughly 20–100 times slower. An unrepaired AP site is non-instructive, so replicative polymerases often insert A opposite it (the "A-rule"), which generates mutations.

**Deamination**

Loss of an exocyclic amino group changes the base's pairing identity.

| Original base | Deamination product | Pairing change | Resulting mutation if unrepaired |
| --- | --- | --- | --- |
| Cytosine | Uracil | Pairs with A | C→T transition (G:C→A:T) |
| 5-Methylcytosine | Thymine | Pairs with A | C→T transition at CpG sites |
| Adenine | Hypoxanthine | Pairs with C | A→G transition |
| Guanine | Xanthine | Pairs with C (weakly) | Generally blocks or is poorly mutagenic |

Deamination of 5-methylcytosine produces a normal DNA base (thymine), so the resulting T:G mismatch is harder to recognize than a uracil. This is why CpG dinucleotides are mutational hotspots in vertebrate genomes, including many cancer-associated mutations in *TP53*. Cytosine deamination is accelerated in single-stranded DNA, as during replication and transcription.

#### Reactive Oxygen Species (ROS)

ROS include superoxide ($O_2^{\bullet-}$), hydrogen peroxide ($H_2O_2$), and the hydroxyl radical ($\bullet OH$). Major endogenous generators are:

- Mitochondrial electron transport (leakage of electrons to $O_2$).
- NADPH oxidases and other oxidase enzymes.
- Peroxisomal oxidation reactions.
- Inflammatory respiratory burst in phagocytes.

The hydroxyl radical is generated from $H_2O_2$ by the Fenton reaction in the presence of transition metals:

$$Fe^{2+} + H_2O_2 \rightarrow Fe^{3+} + \bullet OH + OH^-$$

The hydroxyl radical reacts at diffusion-limited rates with nearly any DNA component. Important oxidative lesions include:

- **8-oxoguanine (8-oxoG)**: the most studied oxidative base lesion. It can pair with adenine (syn conformation) as well as cytosine, leading to G→T transversions if unrepaired. It is repaired mainly by base excision repair (OGG1, MUTYH).
- **Thymine glycol**: a ring-saturated lesion that blocks replicative polymerases.
- **Formamidopyrimidines (FapyG, FapyA)**: ring-opened purine products.
- **Single-strand breaks (SSBs)**: from sugar oxidation, often with blocked termini (e.g., 3′-phosphoglycolate).
- **Double-strand breaks (DSBs)**: when two oxidative events occur close together on opposite strands.

**Clustered damage** (multiple lesions within one or two helical turns) is particularly hard to repair and is more characteristic of ionizing radiation than of ROS from metabolism.

#### Reactive Nitrogen Species and Lipid Peroxidation

- Nitric oxide and peroxynitrite (formed from NO and superoxide) cause base nitration and oxidation (e.g., 8-nitroguanine) and deamination.
- Lipid peroxidation produces reactive aldehydes such as malondialdehyde (MDA) and 4-hydroxynonenal (4-HNE), which react with DNA bases to form **exocyclic adducts** such as the M₁dG adduct (pyrimido[1,2-α]purin-10(3H)-one) and etheno adducts.
- Chronic inflammation raises these species and is an established risk factor for cancers (e.g., colitis-associated colorectal cancer).

#### Endogenous Alkylation

**S-adenosylmethionine (SAM)**, the cell's primary methyl donor, can nonenzymatically methylate DNA at low levels, producing **7-methylguanine (7-meG)**, **3-methyladenine (3-meA)** and the miscoding lesion **O⁶-methylguanine (O⁶-meG)**. O⁶-meG pairs with thymine, causing G:C→A:T transitions. It is reversed directly by the suicide enzyme **MGMT** (O⁶-methylguanine-DNA methyltransferase). 3-meA blocks replication and is a substrate for base excision repair.

#### Replication-Associated Damage

DNA replication is itself a source of damage and mutation.

- **Misincorporation**: replicative polymerases insert the wrong nucleotide at a low rate (roughly $10^{-4}$ to $10^{-5}$ per base before proofreading). Proofreading by 3′→5′ exonuclease activity improves fidelity by about 100-fold, and mismatch repair gives a further roughly 100-fold improvement, giving final error rates on the order of $10^{-9}$ to $10^{-10}$ per base per replication. These values are approximate and vary by organism.
- **Ribonucleotide incorporation**: replicative polymerases insert ribonucleotides into genomic DNA at a frequency of roughly one per few thousand bases in yeast and mammals. They are removed by ribonucleotide excision repair initiated by RNase H2. Persistent ribonucleotides cause strand breaks and topoisomerase I-associated deletions.
- **Slippage at repeats**: polymerase and template strands slip on repetitive sequences, producing insertions or deletions (microsatellite instability when mismatch repair is deficient).
- **Replication stress**: stalled or collapsed forks (from lesions, tightly bound proteins, G-quadruplexes, R-loops, or depleted nucleotide pools) generate single-stranded gaps and DSBs.

#### Transcription-Replication Conflicts and R-loops

When RNA hybridizes with its DNA template, it forms an **R-loop**, leaving the displaced strand single-stranded and vulnerable to deamination and nuclease attack. Collisions between the transcription machinery and replisomes cause fork stalling and DSBs.

#### Topoisomerase and Nuclease Activity

- Topoisomerases transiently cut DNA to relieve torsional stress. If a topoisomerase is trapped on DNA in a covalent cleavage complex (a **TOP1cc** or **TOP2cc**), a protein-linked break results. Camptothecin (TOP1) and etoposide (TOP2) are drugs that exploit this.
- **Programmed DNA breaks** are physiological. Examples include V(D)J recombination (RAG1/RAG2), class-switch recombination and somatic hypermutation (activation-induced cytidine deaminase, AID, deaminates cytosine to uracil), and meiotic recombination (SPO11 creates DSBs). Misrepair of these breaks causes translocations in lymphomas.

#### Endogenous Crosslinking Agents

Aldehydes from metabolism (e.g., formaldehyde and acetaldehyde, the latter also from alcohol metabolism) form DNA adducts and **DNA-protein and interstrand crosslinks (ICLs)**. Fanconi anemia pathway defects cause hypersensitivity to these crosslinks.

### Exogenous Sources

#### Ultraviolet (UV) Radiation

Solar UV is divided by wavelength:

| Band | Wavelength | Reaches the surface? | Principal DNA effect |
| --- | --- | --- | --- |
| UVC | 100–280 nm | No (absorbed by ozone and atmosphere) | Direct absorption; strongly damaging (germicidal lamps) |
| UVB | 280–315 nm | Partly | Direct absorption by DNA bases; main cause of dipyrimidine photoproducts |
| UVA | 315–400 nm | Yes | Mostly indirect, via photosensitizers and ROS; some CPDs |

DNA absorbs maximally near 260 nm. Adjacent pyrimidines on the same strand undergo photochemical reactions:

- **Cyclobutane pyrimidine dimers (CPDs)**: a four-membered ring links C5 and C6 of adjacent pyrimidines. They are the most abundant UV lesion and cause a pronounced bend in the helix.
- **Pyrimidine (6-4) pyrimidone photoproducts (6-4PPs)**: a covalent bond between C6 of one pyrimidine and C4 of the next. Less frequent than CPDs but more helix-distorting and more rapidly repaired.
- **Dewar isomers**: formed from 6-4PPs by UVA.

Characteristic signature: **C→T and CC→TT tandem transitions** at dipyrimidine sites, called the UV signature. It is seen in skin cancers such as melanoma and squamous cell carcinoma, and in *TP53*. Bulky photoproducts are repaired mainly by nucleotide excision repair (NER). Many organisms also have **photolyase**, which uses visible light to reverse CPDs directly. Placental mammals, including humans, lack a functional photolyase for DNA repair [well established].

Xeroderma pigmentosum, caused by defects in NER genes (or in the translesion polymerase η), is a human disorder marked by extreme UV sensitivity and skin cancer predisposition.

#### Ionizing Radiation (IR)

Ionizing radiation (X-rays, γ-rays, α-particles, heavy ions, cosmic rays) deposits enough energy to eject electrons from atoms. Sources include natural background (radon, cosmic rays, terrestrial and internal radionuclides), medical imaging and radiotherapy, and occupational or accident exposure.

Mechanisms:

- **Direct effect**: energy deposition on DNA itself.
- **Indirect effect**: radiolysis of water produces hydroxyl radicals, hydrated electrons and hydrogen atoms. The indirect effect accounts for a large share of damage from low linear energy transfer (LET) radiation such as X-rays and γ-rays.

Lesions include base damage, SSBs, DSBs, and **clustered lesions**. A 1 Gy dose is typically cited as producing on the order of 1,000 SSBs and about 20–40 DSBs per mammalian cell, and these figures vary with cell type and measurement approach [Unverified]. High-LET radiation (α-particles, heavy ions) yields denser ionization tracks and more complex, less repairable clustered damage, giving a higher relative biological effectiveness.

DSBs are the most cytotoxic lesion. They are repaired by non-homologous end joining (NHEJ) or homologous recombination (HR), with mis-repair causing deletions and translocations.

#### Chemical Mutagens and Carcinogens

**Alkylating agents**

- Environmental and dietary: nitrosamines (tobacco-specific, processed foods), alkylating pollutants.
- Laboratory: **methyl methanesulfonate (MMS)**, **ethyl methanesulfonate (EMS)**, N-methyl-N-nitrosourea (MNU).
- They produce N7-alkylguanine, N3-alkyladenine and O⁶-alkylguanine. Methylating agents that act through an SN1 mechanism favor O-alkylation (more mutagenic), while SN2 agents favor N-alkylation (more cytotoxic).

**Bulky adduct-forming agents**

- **Polycyclic aromatic hydrocarbons (PAHs)** such as benzo[a]pyrene (from tobacco smoke, grilled foods, combustion). The compound is metabolized by cytochrome P450 enzymes (CYP1A1, CYP1B1) and epoxide hydrolase to benzo[a]pyrene diol epoxide (BPDE), which forms a covalent adduct at N² of guanine, causing G→T transversions. This mutation pattern is found in lung cancers of smokers.
- **Aromatic amines** (e.g., 2-acetylaminofluorene, 4-aminobiphenyl) form C8-guanine adducts after metabolic activation.
- **Aflatoxin B₁**: produced by *Aspergillus flavus*, it is activated to an exo-8,9-epoxide that forms an N7-guanine adduct. It causes G→T transversions at codon 249 of *TP53* and is linked to hepatocellular carcinoma in regions with high exposure.

Many chemical carcinogens are **procarcinogens** that require metabolic activation, which is why the **Ames test** (using *Salmonella* strains with and without rat liver S9 extract) is used as a screen.

**Base analogs and intercalators**

- **5-Bromouracil** (a thymine analog) and **2-aminopurine** (an adenine analog) are incorporated into DNA and cause mispairing owing to tautomeric shifts.
- **Intercalating agents** such as ethidium bromide, acridine orange and proflavine insert between base pairs, causing frameshift mutations (single base insertions or deletions) during replication.

**Deaminating agents**

Nitrous acid (and nitrite-derived compounds) deaminate cytosine, adenine and guanine.

**Heavy metals**

Arsenic, cadmium, chromium(VI) and nickel contribute through ROS generation, inhibition of DNA repair enzymes and direct adduct or crosslink formation [mechanisms are compound-specific].

#### Chemotherapeutic and Therapeutic Agents

Many anticancer drugs work by causing DNA damage, which also explains their toxic side effects and therapy-related secondary cancers.

| Class | Examples | Lesion |
| --- | --- | --- |
| Alkylating agents | Temozolomide, cyclophosphamide, busulfan | Alkylated bases, interstrand crosslinks |
| Platinum agents | Cisplatin, carboplatin, oxaliplatin | Intrastrand (mostly 1,2-d(GpG)) and interstrand crosslinks |
| Topoisomerase poisons | Etoposide, doxorubicin (TOP2); irinotecan, topotecan (TOP1) | Trapped cleavage complexes, DSBs |
| Antimetabolites | 5-Fluorouracil, gemcitabine, hydroxyurea | Nucleotide pool imbalance, replication stress, misincorporation |
| Radiomimetics | Bleomycin | Direct SSBs and DSBs |
| Crosslinkers | Mitomycin C | Interstrand crosslinks |

#### Biological Agents and Infection

- Oncogenic viruses promote damage through replication stress, integration and inflammation. Examples include human papillomavirus (HPV; E6 and E7 inactivate p53 and Rb), hepatitis B virus (insertional mutagenesis, inflammation), and Epstein-Barr virus.
- Bacterial genotoxins include **colibactin** (produced by some *E. coli* strains, forms DNA interstrand crosslinks and adducts) and **cytolethal distending toxin** (a DNase that causes DSBs).
- Chronic infection (e.g., *Helicobacter pylori*) raises local ROS and RNS.

### Common Lesion Types and Their Consequences

| Lesion | Typical source | Principal consequence | Main repair pathway |
| --- | --- | --- | --- |
| Abasic (AP) site | Depurination, glycosylase action | Replication block, A-rule mutation | Base excision repair (APE1) |
| Uracil in DNA | Cytosine deamination, dUTP incorporation | C→T transition | Base excision repair (UNG) |
| 8-oxoguanine | ROS | G→T transversion | Base excision repair (OGG1, MUTYH) |
| O⁶-methylguanine | Alkylation | G→A transition | Direct reversal (MGMT) |
| Cyclobutane pyrimidine dimer | UV | Helix distortion, C→T | Nucleotide excision repair |
| Bulky adduct (BPDE-dG) | PAHs | G→T transversion | Nucleotide excision repair |
| Interstrand crosslink | Cisplatin, aldehydes, mitomycin C | Blocks strand separation | Fanconi pathway, NER, HR |
| Single-strand break | ROS, IR, topoisomerase | Fork collapse to DSB | SSB repair (PARP1, XRCC1) |
| Double-strand break | IR, replication collapse | Translocations, cell death | NHEJ or HR |
| Mismatch / indel loop | Replication errors | Point mutations, microsatellite instability | Mismatch repair |

### Estimating Lesion Burden

A simple steady-state model relates the lesion level to the rates of formation and repair. If lesions form at rate $k_f$ and are removed with first-order rate constant $k_r$, the steady-state number of lesions per genome is:

$$N_{ss} = \frac{k_f}{k_r}$$

Reduced repair capacity (smaller $k_r$) or increased damage (larger $k_f$) raises the steady-state burden. The model ignores lesion heterogeneity, chromatin context and cell cycle effects.

**Example**

The following script compares steady-state lesion counts for different repair rates, assuming a formation rate of 10,000 lesions per day.

```python
k_f = 10000  # lesions formed per day

for half_life_hours in (0.5, 2, 12):
    k_r = 0.693 / (half_life_hours / 24)  # per day, first-order
    N_ss = k_f / k_r
    print(f"repair half-life {half_life_hours:>4} h -> steady-state lesions = {N_ss:,.0f}")
```

**Output**

```text
repair half-life  0.5 h -> steady-state lesions = 301
repair half-life    2 h -> steady-state lesions = 1,203
repair half-life   12 h -> steady-state lesions = 7,215
```

These values are illustrative only. Real repair kinetics differ among lesion types and are rarely single-exponential.

### Mutational Signatures

Characteristic patterns of base substitutions in sequence context reveal the underlying source of damage.

- **SBS7 (UV signature)**: C>T at dipyrimidines, seen in skin cancers.
- **SBS4 (tobacco smoking)**: C>A transversions, associated with lung cancer.
- **SBS1 and SBS5**: clock-like signatures linked to spontaneous 5-methylcytosine deamination and age.
- **SBS2 and SBS13**: APOBEC cytidine deaminase activity.
- **SBS6 and others**: defective mismatch repair.

Signature numbering follows the COSMIC catalog, which is periodically revised, so numbering and assignments may differ across versions.

### Experimental Detection of DNA Damage

| Method | What it detects |
| --- | --- |
| Comet assay (single-cell gel electrophoresis) | SSBs and DSBs (alkaline or neutral versions) |
| γH2AX immunofluorescence | DSB-associated histone phosphorylation foci |
| 8-oxo-dG ELISA or LC-MS/MS | Oxidative base damage |
| Anti-CPD / anti-6-4PP antibodies | UV photoproducts |
| TUNEL assay | DNA fragmentation (also in apoptosis) |
| Ames test | Mutagenic potential of chemicals |
| Whole-genome sequencing | Mutational signatures, structural variants |

### Cellular Consequences of Unrepaired Damage

1. **Replication and transcription blockage** leading to fork collapse or reduced gene expression.
2. **Checkpoint activation** (ATM/ATR signaling, p53) causing cell cycle arrest.
3. **Apoptosis or senescence** when damage is overwhelming.
4. **Mutagenesis** through translesion synthesis (e.g., Pol η, Pol ι, Pol κ, Rev1, Pol ζ) or misrepair, which can drive **cancer**.
5. **Aging and degenerative disease**, through accumulated damage and stem cell exhaustion.

### Common Misconceptions

- **"Damage and mutation are the same thing."** Damage is a chemical alteration of DNA; a mutation is a heritable change in sequence that can arise from it.
- **"Only environmental exposures cause DNA damage."** Endogenous processes (hydrolysis, ROS, replication stress) generate a large and continuous damage load.
- **"UV causes only skin damage."** UV acts directly at the skin surface, but its effects are confined to exposed tissues. Ionizing radiation and chemicals reach internal organs.
- **"All lesions are equally mutagenic."** Lesions differ widely. Some are strongly toxic but weakly mutagenic (blocking polymerases), others are poorly blocking but highly miscoding (like O⁶-meG).

**Conclusion**

DNA is chemically reactive and continuously exposed to damage from both internal metabolism and the external environment. Endogenous sources include hydrolysis, deamination, reactive oxygen and nitrogen species, alkylation, replication errors and programmed breaks. Exogenous sources include UV and ionizing radiation, chemical mutagens, therapeutic drugs and pathogens. Each source generates characteristic lesions with defined consequences and repair pathways, and the balance between damage and repair determines the mutation rate and the risk of cancer, aging and cell death.

**Related Topics**

- Base excision repair (glycosylases, APE1, Pol β, XRCC1)
- Nucleotide excision repair (global genome and transcription-coupled)
- Mismatch repair (MutS/MutL homologs, Lynch syndrome)
- Double-strand break repair (NHEJ, homologous recombination, microhomology-mediated end joining)
- Direct reversal of damage (photolyase, MGMT, AlkB homologs)
- Translesion synthesis and DNA damage tolerance
- Interstrand crosslink repair and the Fanconi anemia pathway
- DNA damage response and checkpoint signaling (ATM, ATR, p53)
- Mutational signatures and cancer genomics
- Oxidative stress, mitochondrial DNA damage and aging