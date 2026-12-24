## Nucleolus


### Overview

The **nucleolus** is the largest membraneless sub-compartment of the eukaryotic nucleus and the primary site of **ribosome biogenesis**. It forms around tandemly repeated ribosomal DNA (rDNA) genes, where RNA polymerase I (Pol I) transcribes a long precursor ribosomal RNA (pre-rRNA). The pre-rRNA is processed, modified, and assembled with ribosomal proteins into pre-ribosomal particles that mature and are exported to the cytoplasm as the small (40S) and large (60S) ribosomal subunits.

Because it has no surrounding membrane, the nucleolus is maintained by multivalent interactions among RNA, proteins, and DNA. Current models describe it as a **multilayered biomolecular condensate** whose layers form through liquid-liquid phase separation (LLPS) and related mechanisms; the relative contributions of different forces are still being refined. The nucleolus is also a stress-sensing hub (notably for the p53 pathway), a site of RNA modification and signal recognition particle assembly, and an organizer of heterochromatin and genome architecture.

**Key Points**

- The nucleolus assembles around **nucleolar organizer regions (NORs)**, clusters of rDNA repeats. In humans NORs lie on the short arms of the acrocentric chromosomes 13, 14, 15, 21, and 22.
- In amniotes (reptiles, birds, mammals) it has **three nested subcompartments**: the fibrillar center (FC), the dense fibrillar component (DFC), and the granular component (GC). Anamniotes and many other eukaryotes have two.
- **Pol I** transcribes the 47S pre-rRNA (45S in older nomenclature), which yields 18S, 5.8S, and 28S rRNA. **5S rRNA** is transcribed by Pol III in the nucleoplasm and imported into the nucleolus.
- Processing is guided by **small nucleolar RNAs (snoRNAs)** that direct 2'-O-methylation and pseudouridylation, together with endo- and exonucleases and over 200 assembly factors.
- Ribosome production is among the most energy-intensive processes in a growing cell, and is tightly coupled to growth signaling (mTOR, MYC) and nutrient availability.
- **Nucleolar stress** (impaired ribosome biogenesis) releases ribosomal proteins such as RPL5 and RPL11, which inhibit MDM2 and stabilize p53.
- Defects in ribosome biogenesis cause **ribosomopathies** (for example Diamond-Blackfan anemia, Treacher Collins syndrome), and altered nucleolar size and number are used as markers in cancer.

### Historical Context

| Period | Milestone |
| --- | --- |
| 1830s | Early microscopists, including Fontana and Wagner, describe a dense body within the nucleus (the "nucleolus") |
| 1930s | McClintock identifies the **nucleolar organizer** in maize chromosomes |
| 1960s | Perry and others show that the nucleolus is the site of rRNA synthesis; Brown and Gurdon show that *Xenopus* anucleolate mutants lack rRNA genes expression |
| 1960s | Miller spreads show "Christmas tree" arrays of rDNA transcription units under the electron microscope |
| 1969 | Amplified rDNA in *Xenopus* oocytes demonstrated (Brown and Dawid; Gall) |
| 1970s-1980s | pre-rRNA processing pathway outlined; U3 snoRNA and the first snoRNPs described |
| 1990s | Box C/D and box H/ACA snoRNA guide mechanisms established |
| 2002 | Proteomic analysis of the human nucleolus (Lamond and colleagues) |
| 2000s | Nucleolus linked to p53 regulation and nucleolar stress |
| 2010s | Cryo-EM structures of the yeast small-subunit processome (SSU processome) |
| 2016-2017 | Nucleolar subcompartments shown to behave as immiscible liquid-like phases (Feric et al., 2016); nucleolar factor NPM1 shown to undergo LLPS |
| 2020s | Structures of human pre-60S and pre-40S particles; role of nucleolar transcription in shaping rDNA-based genome organization |

### Structure and Organization

#### Nucleolar Organizer Regions and rDNA

Human cells carry roughly 300-400 copies of the rDNA repeat per haploid genome (counts vary widely among individuals), arrayed in head-to-tail tandem arrays at the NORs. Each repeat contains:

- A **transcribed region** of about 13 kb coding for the 47S pre-rRNA.
- An **intergenic spacer (IGS)** of about 30 kb containing the Pol I promoter, spacer promoters, enhancers, and terminator elements.

Only a fraction of rDNA copies is transcribed at any time. Active copies are euchromatic and decorated with UBF (upstream binding factor), and silent copies are heterochromatic (DNA methylation, H3K9me3, H4K20me3), maintained by the nucleolar remodeling complex (NoRC, which contains TIP5) and related machinery. This **epigenetic regulation of rDNA dosage** allows cells to adjust ribosome production without altering gene copy number.

**Example**: If a cell carries 400 rDNA copies and about 50% are active, with each active gene bearing roughly 100 polymerases at a density of one per 120 nucleotides of the ~13,000-nt transcribed region, the number of engaged Pol I complexes is about

$$N_{\text{Pol I}} \approx 200 \times \frac{13000}{120} \approx 2.2\times10^{4}$$

(These numbers are order-of-magnitude illustrations; actual loading varies by cell state.)

#### The Three Subcompartments

| Subcompartment | Main components | Principal activity |
| --- | --- | --- |
| **Fibrillar center (FC)** | rDNA (a subset), Pol I, UBF, TOP1 | Houses the transcriptional machinery; transcription likely occurs at the FC-DFC boundary |
| **Dense fibrillar component (DFC)** | Fibrillarin (FBL), NOP56, NOP58, SNU13, nascent pre-rRNA, snoRNPs | Early pre-rRNA processing and modification |
| **Granular component (GC)** | Nucleophosmin (NPM1), nucleolin (partially), pre-ribosomal subunits | Late processing and assembly of pre-ribosomes |

In addition, **nucleolus-associated chromatin** (perinucleolar heterochromatin) forms a shell around the nucleolus and includes inactive rDNA copies, centromeric and pericentromeric repeats, and other silenced loci, forming **nucleolus-associated domains (NADs)**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" role="img" aria-label="Three-layered organization of the nucleolus">
<rect width="860" height="470" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Nucleolar Subcompartments (svg_diagram)</text>
<ellipse cx="250" cy="250" rx="215" ry="190" fill="#fdf6e3" stroke="#aa8844" stroke-width="2" />
<ellipse cx="250" cy="250" rx="165" ry="142" fill="#f4d9a8" stroke="#a66b1e" stroke-width="2" />
<g fill="#d98e73" stroke="#8a3d26" stroke-width="1.5">
<circle cx="190" cy="215" r="36" fill="#e8b09c" />
<circle cx="300" cy="235" r="30" fill="#e8b09c" />
<circle cx="235" cy="315" r="32" fill="#e8b09c" />
</g>
<g fill="#7a3b2a">
<circle cx="190" cy="215" r="14" />
<circle cx="300" cy="235" r="12" />
<circle cx="235" cy="315" r="13" />
</g>
<g fill="none" stroke="#b0482e" stroke-width="3" stroke-linecap="round">
<path d="M222 215 q20 -10 8 -30" />
<path d="M328 235 q16 -2 24 -28" />
<path d="M255 340 q14 10 30 0" />
</g>
<g stroke="#999999" stroke-width="1" fill="none">
<line x1="190" y1="215" x2="480" y2="110" />
<line x1="330" y1="242" x2="480" y2="190" />
<line x1="206" y1="150" x2="480" y2="270" />
<line x1="250" y1="108" x2="480" y2="350" />
<line x1="170" y1="395" x2="480" y2="420" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<text x="486" y="114" font-weight="bold">Fibrillar center (FC)</text>
<text x="486" y="130">rDNA, Pol I, UBF (dark core marks the transcription zone)</text>
<text x="486" y="194" font-weight="bold">Dense fibrillar component (DFC)</text>
<text x="486" y="210">Fibrillarin, NOP56/58, nascent pre-rRNA (red strands)</text>
<text x="486" y="274" font-weight="bold">Granular component (GC)</text>
<text x="486" y="290">NPM1, maturing pre-ribosomal particles</text>
<text x="486" y="354" font-weight="bold">Perinucleolar heterochromatin</text>
<text x="486" y="370">Silent rDNA and repeats; nucleolus-associated domains</text>
<text x="486" y="424" font-weight="bold">Nucleoplasm</text>
</g>
<text x="30" y="458" font-family="Arial, sans-serif" font-size="11" fill="#555555">Schematic, not to scale. Number and size of FC/DFC units vary by cell type and activity; amniote organization shown.</text>
</svg>

#### Size, Number, and Dynamics

- A typical mammalian cell has one to several nucleoli in interphase (commonly 1-5). Sizes range from below 1 µm to several µm in diameter, and correlate with rRNA synthesis rate and cell growth.
- Nucleoli are **dynamic**: components exchange with the nucleoplasm on timescales of seconds to minutes (measured by FRAP), and multiple small nucleoli can fuse (a behavior consistent with liquid-like properties).
- **Cell cycle**: The nucleolus disassembles at the onset of mitosis as CDK1-cyclin B phosphorylates processing factors and Pol I transcription is shut down. Pre-rRNA and processing factors are retained on the surface of mitotic chromosomes in the **perichromosomal layer**. At mitotic exit, transcription resumes at NORs and nucleoli reform from **prenucleolar bodies**.
- **Variations**: Oocytes have hundreds to thousands of extrachromosomal amplified nucleoli (*Xenopus*). Some cells, such as quiescent mouse oocytes and early embryos, have **nucleolus precursor bodies (NPBs)** that are dense, fibrillar spheres. Some plant cells have large vacuolated nucleoli.

#### Physical Organization: Phase Separation Concepts

The nucleolar subcompartments behave as **coexisting, immiscible liquid-like phases** with different surface tensions, giving the nested, concentric arrangement (GC outside, DFC inside, FC innermost). Key features of the current model:

- **NPM1** (a pentameric, multivalent protein with acidic and basic tracts that binds rRNA and arginine-rich proteins) drives phase separation of the GC.
- **Fibrillarin** (with its glycine-arginine-rich domain) mediates DFC formation.
- **Pol I transcription itself** is required to maintain the layered structure. Inhibiting rDNA transcription causes the compartments to segregate and form **nucleolar caps**, in which FC and DFC components move to the periphery.
- Multiphase structure forms because the phases have different interfacial tensions; an ordered wetting arrangement minimizes interfacial energy.

A simple scaling argument based on interfacial tension $\gamma$ and the Laplace pressure of a droplet of radius $r$ is:

$$\Delta P = \frac{2\gamma}{r}$$

[Inference: nucleolar condensates are not simple homogeneous liquids. They contain active transcription, chromatin, and an RNA flux, so simple equilibrium droplet models describe only part of their behavior.]

### Ribosome Biogenesis

#### Overview of the Pathway

Ribosome biogenesis requires the coordinated action of all three nuclear RNA polymerases.

| Polymerase | Product | Destination |
| --- | --- | --- |
| **Pol I** | 47S pre-rRNA (precursor of 18S, 5.8S, 28S rRNA) | Processed in the nucleolus |
| **Pol II** | mRNAs for ribosomal proteins and assembly factors; many snoRNAs (host genes or independent units) | Ribosomal proteins imported into the nucleus and nucleolus |
| **Pol III** | 5S rRNA, tRNAs | 5S rRNA assembles with RPL5 and RPL11 into the 5S RNP before joining the pre-60S particle |

```mermaid
flowchart TD
    A["rDNA repeats at NOR (FC)"] --> B["Pol I transcription with UBF, SL1, RRN3"]
    B --> C["47S pre-rRNA"]
    C --> D["Co-transcriptional assembly of the SSU processome (90S pre-ribosome): U3 snoRNP and about 70 factors"]
    D --> E["Cleavage separates pre-40S and pre-60S"]
    E --> F["Pre-40S: nucleolar and nucleoplasmic maturation; exported via CRM1"]
    E --> G["Pre-60S: assembly with 5S RNP, RPL proteins, many assembly factors; exported via CRM1 and NMD3"]
    F --> H["Cytoplasmic final maturation: cleavage of 18S-E pre-rRNA"]
    G --> I["Cytoplasmic final maturation: release of assembly factors, proofreading"]
    H --> J["Mature 40S subunit"]
    I --> K["Mature 60S subunit"]
    J --> L["80S ribosome with translation"]
    K --> L
```

#### Pol I Transcription

Pol I is a 14-subunit enzyme (in yeast, 14 subunits; the human enzyme is similar). Initiation requires a defined set of factors:

| Factor | Function |
| --- | --- |
| **UBF (UBTF)** | HMG-box protein that binds across the rDNA promoter and body; remodels chromatin to form an enhanceosome-like structure |
| **SL1 / TIF-IB** | Promoter-selectivity complex (TBP plus TAF-I subunits, TAF1A-D) |
| **RRN3 / TIF-IA** | Bridges Pol I and SL1; regulated by growth signaling (mTOR, ERK, AMPK phosphorylation) |
| **TTF-I** | Transcription termination factor-I; binds terminator elements (Sal boxes) |
| **TCOF1 (Treacle)** | Nucleolar phosphoprotein that supports rDNA transcription and processing; mutated in Treacher Collins syndrome |

Transcription proceeds at roughly 40-60 nt/s (estimates vary with species and conditions), so synthesizing the ~13 kb 47S pre-rRNA takes on the order of 4-5 minutes:

$$t_{\text{synthesis}} = \frac{L}{v} \approx \frac{13000\ \text{nt}}{50\ \text{nt/s}} = 260\ \text{s} \approx 4.3\ \text{min}$$

**Example (Miller spreads)**: In electron micrographs of "Christmas tree" structures, the length of the nascent RNA strands increases progressively from the promoter end to the terminator end of each gene, and the many closely packed polymerases demonstrate the high initiation frequency of rRNA genes. Pol I can load at a density of about one enzyme every 100-200 bp on highly active genes.

**Regulation** of Pol I activity includes:

- **Growth signals**: mTORC1, MYC, and ERK pathways increase RRN3 availability and rDNA transcription.
- **Stress and energy status**: AMPK and the energy-dependent nucleolar silencing complex (eNoSC) repress rDNA when energy is low.
- **Epigenetic state**: NoRC and DNA methylation silence a subset of rDNA repeats.
- **Cell cycle**: CDK1-cyclin B phosphorylates SL1 and transcription factors, and Pol I is repressed in mitosis.

#### Structure of the 47S Pre-rRNA and Processing

The 47S pre-rRNA contains the mature rRNA sequences flanked and separated by spacers:

```plaintext
5' ETS | 18S | ITS1 | 5.8S | ITS2 | 28S | 3' ETS
```

(ETS = external transcribed spacer; ITS = internal transcribed spacer.)

| Feature | Approximate size (human) |
| --- | --- |
| 47S pre-rRNA | ~13.3 kb |
| 18S rRNA | ~1.9 kb |
| 5.8S rRNA | ~0.16 kb |
| 28S rRNA | ~5.0 kb |
| 5S rRNA (Pol III) | ~0.12 kb |

Of the roughly 13.3 kb pre-rRNA, only about 7.1 kb is retained in the mature 18S, 5.8S, and 28S rRNAs; the rest (the ETS and ITS regions, over 40% of the transcript) is degraded.

**Example (retention fraction)**:

$$\text{retained} = \frac{1.9 + 0.16 + 5.0}{13.3} \approx 0.53$$

so roughly 47% of each transcript is discarded, which makes ribosome biogenesis energetically costly.

Processing proceeds through ordered endonucleolytic and exonucleolytic cleavages. In human cells there are two main alternative pathways (processing at the 5' end of 5' ETS first or at ITS1 first) that coexist at different ratios in different cells. A simplified view:

```mermaid
flowchart TD
    A["47S pre-rRNA"] --> B["Cleavage at 5' and 3' ends removes most ETS: 45S intermediate"]
    B --> C["Cleavage in ITS1: separates 30S pre-18S branch from 32S pre-5.8S/28S branch"]
    C --> D["30S: endonuclease and exonuclease steps give 21S then 18S-E"]
    C --> E["32S: cleavage in ITS2 gives 12S pre-5.8S and 28S"]
    D --> F["Cytoplasmic final cleavage of 18S-E by NOB1: mature 18S"]
    E --> G["Exosome-mediated trimming of ITS2 remnants: mature 5.8S"]
    E --> H["Mature 28S"]
```

#### snoRNAs and RNA Modification

Mature rRNA carries over 200 chemical modifications in humans, largely concentrated in functionally important regions (the peptidyl transferase center, decoding center, and intersubunit interface).

| snoRNA family | Core proteins | Modification | Guide mechanism |
| --- | --- | --- | --- |
| **Box C/D snoRNAs** | Fibrillarin (methyltransferase), NOP56, NOP58, SNU13 (15.5K) | 2'-O-methylation (Nm) | Antisense element base-pairs with target; methylation occurs at the nucleotide 5 positions upstream of box D (or D') |
| **Box H/ACA snoRNAs** | Dyskerin (DKC1, pseudouridine synthase), NOP10, NHP2, GAR1 | Pseudouridylation (Ψ) | Pseudouridine pocket flanks the target uridine |
| **U3 snoRNA (box C/D type)** | SSU processome | Not a modification guide for most targets; base-pairs with pre-rRNA to guide early cleavages | Structural scaffold for the SSU processome |
| **RNase MRP** | Ribonucleoprotein endonuclease | Cleaves ITS1 at site 2 (and other targets) | Catalytic RNP |

Dyskerin mutations cause X-linked dyskeratosis congenita, which is also associated with telomerase defects (because dyskerin also stabilizes telomerase RNA).

#### Assembly Factors and Pre-Ribosomal Particles

- The **SSU processome** (90S pre-ribosome), a ~2-MDa particle in yeast, assembles co-transcriptionally on the 5' ETS-18S region and contains U3 snoRNA with many assembly factors (UTP-A, UTP-B, UTP-C, and others). Cryo-EM structures reveal a progressive compaction and remodeling.
- **Pre-60S particles** pass through nucleolar, nucleoplasmic, and cytoplasmic maturation stages, with ATP-dependent remodeling by AAA-ATPases (Rea1/MDN1), RNA helicases (DEAD- and DEAH-box proteins), GTPases (Nog1, Nog2/GNL2, Lsg1), and kinases. Key checkpoints include assembly of the 5S RNP and rotation of the central protuberance.
- **Quality control**: The RNA exosome, TRAMP complex, and other surveillance factors degrade misprocessed pre-rRNA.
- **Proofreading in the cytoplasm**: Final maturation includes release of factors (such as NMD3 and TIF6 from the 60S via SBDS and EFL1) so the subunit can engage in translation.

Roughly 200 non-ribosomal assembly factors act in eukaryotic ribosome biogenesis, which is a substantial fraction of the proteome engaged in making a ~80-protein machine.

#### Export

Nuclear export of both subunits uses the **CRM1 (exportin 1)** pathway with adaptor proteins (NMD3 for the 60S; for the 40S, adaptors such as LTV1 and RIO2 are involved), as well as additional factors (for example Arx1/PA2G4 and Mex67-Mtr2/NXF1-NXT1 in the 60S pathway in yeast). Export passes through nuclear pore complexes. Ribosomal subunits are among the largest cargoes that cross the pore.

**Example (budget)**: A rapidly growing mammalian cell has been estimated to make on the order of $7{,}500$ ribosomes per minute, equivalent to about 125 ribosomes per second. Each ribosome contains about 80 ribosomal proteins plus four rRNAs, so the cell must import roughly $1\times10^{4}$ ribosomal protein molecules per second and export about 250 subunits per second. [Inference: published estimates vary by cell type and growth rate.]

#### Ribosomal Protein Supply

Ribosomal proteins are translated in the cytoplasm and are imported into the nucleus by importins (for example importin β, transportin, importin 5, importin 7), often with dedicated chaperones (for example the heat-shock-like chaperone-adaptors for RPL4 and RPL5-RPL11). Excess ribosomal proteins that fail to assemble are rapidly degraded. This balance is a part of the **proteostasis of ribosome production**.

### Functions Beyond Ribosome Biogenesis

| Function | Details |
| --- | --- |
| **Stress sensing and p53 regulation** | When ribosome biogenesis is impaired (by actinomycin D at low doses, 5-fluorouracil, CX-5461, nutrient starvation, or mutation), free RPL5, RPL11, and 5S rRNA (the 5S RNP) bind MDM2 and block p53 degradation. The result is cell-cycle arrest or apoptosis |
| **RNA modification and RNP assembly** | Assembly and modification of snRNPs, telomerase RNA, and the signal recognition particle (SRP, whose Alu domain is assembled with SRP proteins in the nucleolus) |
| **Sequestration and regulation of nuclear proteins** | The nucleolus can hold or release proteins such as p14ARF, MDM2, Cdc14 (in yeast), and others, controlling their activity |
| **Chromatin organization** | The nucleolus organizes perinucleolar heterochromatin and can sequester silenced domains; rDNA contact sites influence genome architecture (NADs) |
| **Genome stability** | rDNA is a fragile locus with high rates of recombination and replication-transcription conflicts; the nucleolus has specific DNA damage response mechanisms (for example, damaged rDNA relocates to the nucleolar periphery in the nucleolar DNA damage response) |
| **Cell cycle** | Nucleolar disassembly and reassembly are linked to mitosis; release of factors such as Cdc14 in yeast promotes mitotic exit |
| **Aging** | In yeast, rDNA instability and extrachromosomal rDNA circles (ERCs) contribute to replicative aging; in metazoans, reduced rDNA transcription and smaller nucleoli are associated with longevity in several models [claims vary among species] |
| **Viral interactions** | Many viral proteins localize to the nucleolus, and viruses can exploit nucleolar proteins such as nucleolin and NPM1 |

#### Nucleolar Stress Pathway

```mermaid
flowchart TD
    A["Stress: DNA damage, nutrient loss, Pol I inhibition, ribosomal protein defects"] --> B["Impaired rRNA synthesis or processing; nucleolar disruption"]
    B --> C["Free RPL5, RPL11 and 5S RNP accumulate in the nucleoplasm"]
    C --> D["RPL5 and RPL11 bind MDM2 and inhibit its ubiquitin ligase activity"]
    D --> E["p53 is stabilized and accumulates"]
    E --> F["Cell cycle arrest, senescence, or apoptosis"]
```

### Nucleolus in Mitosis and Development

- **Disassembly**: At mitotic entry, Pol I is inhibited, processing factors are phosphorylated, and nucleolar proteins dissociate or move to the chromosome periphery.
- **Reassembly**: At telophase, Pol I transcription restarts as CDK1 activity falls, and processing factors are brought together in prenucleolar bodies that then fuse at the NORs.
- **Embryonic development**: Early embryos of many species are transcriptionally quiet. Nucleolus precursor bodies (NPBs) in oocytes and zygotes mature into functional nucleoli at zygotic genome activation, and their integrity is important for developmental competence in mammals.
- **Differentiation**: Nucleolar size and activity typically decrease during differentiation. Stem and cancer cells often have prominent nucleoli.

### Nucleolus Across Eukaryotes

| Group | Features |
| --- | --- |
| **Mammals and other amniotes** | Tripartite structure (FC, DFC, GC) |
| **Amphibians, fish, *Drosophila*, yeast** | Bipartite structure (fibrillar and granular), with fewer subcompartments; yeast has a crescent-shaped nucleolus adjacent to the nuclear envelope |
| **Plants** | Nucleolus often large, with a prominent vacuole-like cavity; rDNA organized at multiple NORs |
| ***C. elegans*** | Single large nucleolus per nucleus in many cells; nucleolar size is linked to lifespan and growth |
| **Archaea and bacteria** | No nucleolus; rRNA is processed in the cytoplasm |

The nucleolar structure is correlated with the length of the intergenic spacer region of rDNA and with the evolution of a third subcompartment (the DFC) in amniotes, consistent with greater complexity of pre-rRNA processing.

### Disease and Clinical Relevance

#### Ribosomopathies

Mutations in ribosomal protein genes or assembly factors cause tissue-specific disorders despite the ubiquitous need for ribosomes. A leading explanation is that impaired ribosome biogenesis activates p53 and that tissues with high proliferative demand (such as erythroid progenitors or neural crest cells) are particularly sensitive; other mechanisms, including altered translation of specific mRNAs, are also proposed.

| Disorder | Gene(s) | Features |
| --- | --- | --- |
| **Diamond-Blackfan anemia** | RPS19, RPL5, RPL11, RPS26 and other RP genes (haploinsufficiency) | Red cell aplasia, congenital anomalies, cancer predisposition |
| **Treacher Collins syndrome** | TCOF1, POLR1C, POLR1D | Craniofacial malformations; defective Pol I and nucleolar function in neural crest cells |
| **Shwachman-Diamond syndrome** | SBDS | Pancreatic insufficiency, neutropenia; defective 60S maturation |
| **Dyskeratosis congenita (X-linked)** | DKC1 | Bone marrow failure, skin abnormalities; impaired pseudouridylation and telomerase function |
| **Cartilage-hair hypoplasia** | RMRP | Skeletal dysplasia, immunodeficiency; RNase MRP defect |
| **5q- syndrome** | RPS14 deletion (haploinsufficiency) | Macrocytic anemia, myelodysplasia |
| **Bowen-Conradi syndrome** | EMG1 | Severe growth failure; 40S maturation |

#### Cancer

- Cancer cells often show enlarged and more numerous nucleoli, historically used by pathologists as a marker of malignancy and correlated with prognosis in several tumors (the AgNOR staining method counts silver-stained nucleolar organizer proteins).
- Oncogenes such as **MYC**, **RAS**, and loss of **RB** and **p53** upregulate Pol I transcription and ribosome production.
- **Therapeutic targeting**: Pol I inhibitors (CX-5461 / pidnarulex and BMH-21) are being tested in cancer; low-dose actinomycin D and other agents induce nucleolar stress; some effects are linked to DNA-damage responses and G-quadruplex stabilization in addition to Pol I inhibition [mechanisms for CX-5461 continue to be studied].

#### Neurodegeneration and Other Conditions

Nucleolar dysfunction and altered rRNA synthesis have been reported in models of Huntington's disease, Alzheimer's disease, and ALS/FTD (including nucleolar stress caused by arginine-rich dipeptide repeats from C9orf72 expansions). Causal roles in human disease remain under investigation.

#### Viruses

Viral proteins from HIV-1 (Tat, Rev), influenza, coronaviruses, adenovirus, and herpesviruses localize to the nucleolus. Some use nucleolar factors for RNA export or genome replication.

### Experimental Methods

| Method | Use |
| --- | --- |
| **Phase-contrast / DIC microscopy** | Nucleoli appear as dense, refractile bodies in live cells |
| **Immunofluorescence** (fibrillarin, NPM1/B23, UBF, nucleolin/C23) | Visualize subcompartments (FBL for DFC, UBF for FC, NPM1 for GC) |
| **Silver staining (AgNOR)** | Detects argyrophilic NOR-associated proteins in fixed samples |
| **5-FUrd or 5-EU labeling** | Short pulse labels nascent RNA, mostly rRNA in the nucleolus; shows sites of active transcription |
| **FISH for rDNA and pre-rRNA (5' ETS probes)** | Visualize rDNA and early transcripts |
| **Northern blotting and RNA-seq** (including pre-rRNA-specific probes and long-read approaches) | Map processing intermediates and kinetic defects |
| **Metabolic labeling (pulse-chase)** | Measures processing kinetics |
| **Electron microscopy and cryo-ET** | Ultrastructure; Miller chromatin spreads |
| **Cryo-EM of pre-ribosomes** | High-resolution structures of SSU processome and pre-60S intermediates |
| **FRAP, FLIP, optogenetic condensate tools** | Dynamics and phase-behavior measurements |
| **Nucleolar proteomics (mass spectrometry), proximity labeling (BioID, APEX)** | Composition and interaction networks |
| **Hi-C, DamID with nucleolar targeting, NAD-seq** | Nucleolus-associated chromatin |
| **Inhibitors**: actinomycin D (low dose inhibits Pol I), CX-5461, BMH-21, flavopiridol (nucleolar stress via CDK9 inhibition), 5-fluorouracil, rapamycin (reduces rDNA transcription via mTORC1) | Perturb ribosome biogenesis |

**Example workflow: nucleolar stress assay**

1. Plate cells on coverslips and treat with a low dose of actinomycin D (for example about 5-10 nM; effective dose is cell-line dependent) for several hours.
2. Fix and stain with anti-NPM1 and anti-fibrillarin antibodies, and DAPI.
3. Image: nucleolar proteins relocate (NPM1 moves to the nucleoplasm, and fibrillarin forms nucleolar caps).
4. Measure p53 and p21 levels by immunoblot to confirm pathway activation.

**Practical Example: Quantifying Nucleolar Number and Size**

The script below segments nucleoli from a fluorescence image in a nuclear mask and reports the count and area per nucleus. Thresholds and parameters should be tuned for each image set; `scikit-image` behavior may vary by version.

```python
import numpy as np
from skimage import io, filters, measure, morphology, segmentation

# Load images: DAPI (nuclei) and NPM1 or fibrillarin (nucleoli), single-plane 2D
dapi = io.imread("dapi.tif").astype(float)
npm1 = io.imread("npm1.tif").astype(float)

# 1. Segment nuclei
dapi_s = filters.gaussian(dapi, sigma=2)
nuc_mask = dapi_s > filters.threshold_otsu(dapi_s)
nuc_mask = morphology.remove_small_objects(nuc_mask, min_size=500)
nuc_lab = measure.label(nuc_mask)

# 2. Segment nucleoli within each nucleus using a local Otsu threshold
results = []
for nuc in measure.regionprops(nuc_lab, intensity_image=npm1):
    minr, minc, maxr, maxc = nuc.bbox
    crop = npm1[minr:maxr, minc:maxc]
    mask = nuc.image                      # nucleus mask inside bbox
    vals = crop[mask]
    if vals.size < 100:
        continue
    thr = filters.threshold_otsu(vals)
    nucleoli = (crop > thr) & mask
    nucleoli = morphology.remove_small_objects(nucleoli, min_size=15)
    lab = measure.label(nucleoli)
    areas = [r.area for r in measure.regionprops(lab)]
    results.append({
        "nucleus_id": nuc.label,
        "nucleus_area_px": nuc.area,
        "n_nucleoli": len(areas),
        "nucleolar_area_px": float(np.sum(areas)),
        "nucleolar_fraction": float(np.sum(areas)) / nuc.area,
    })

# 3. Summary
n = len(results)
mean_count = np.mean([r["n_nucleoli"] for r in results])
mean_frac = np.mean([r["nucleolar_fraction"] for r in results])
print(f"Nuclei analyzed: {n}")
print(f"Mean nucleoli per nucleus: {mean_count:.2f}")
print(f"Mean nucleolar area fraction: {mean_frac:.3f}")
```

**Output** (illustrative, simulated values):

```plaintext
Nuclei analyzed: 214
Mean nucleoli per nucleus: 2.84
Mean nucleolar area fraction: 0.087
```

### Troubleshooting and Pitfalls

| Issue | Likely cause | Remedy |
| --- | --- | --- |
| Nucleolar markers look diffuse | Cells stressed, mitotic, or fixed poorly | Check cell health; compare mitotic status with DAPI or phospho-H3 |
| Variable nucleolar number across cells | Cell cycle stage, cell type, growth state | Gate on cell cycle phase and report per-condition distributions |
| Segmentation merges adjacent nucleoli | Resolution and threshold limits | Use higher-resolution imaging or watershed splitting |
| Overexpressed tagged nucleolar proteins alter structure | Overexpression of phase-separating proteins such as NPM1 | Use endogenous tagging (CRISPR knock-in) and verify function |
| 5-EU signal outside nucleoli | Pol II and Pol III transcripts also labeled | Use pre-rRNA FISH or Pol I inhibitors to confirm nucleolar origin |
| 1,6-hexanediol dissolves nucleoli | Disrupts many weak hydrophobic interactions | Treat with caution; use as one line of evidence and include controls |
| Inhibitor effects ascribed to Pol I only | Off-target effects (for example CX-5461 and topoisomerase II poisoning) | Use more than one inhibitor and genetic validation |

### Limitations and Open Questions

- The relative roles of phase separation, RNA flux, chromatin, and active transcription in setting nucleolar architecture are still under investigation.
- Spatial organization of transcription and early processing within the FC/DFC boundary is only partially resolved, and models differ.
- Reported rDNA copy numbers, active fractions, and nucleolar numbers vary widely by cell type, technique, and individual.
- Mechanisms linking ribosomopathy mutations to tissue-specific disease are not fully settled.
- Non-canonical functions (for example in genome organization, aging, and neurodegeneration) are supported mostly by cell and model-organism data.

### Conclusion

The nucleolus is a dynamic, multilayered, membraneless organelle that assembles at active rDNA repeats and coordinates the production of ribosomal subunits through Pol I transcription, snoRNA-guided modification, ordered pre-rRNA processing, and assembly with ribosomal proteins. Its organization depends on phase separation and ongoing transcription, and it serves as a sensor of cellular stress through the RPL5/RPL11-MDM2-p53 axis. Beyond ribosome biogenesis, it organizes chromatin, assembles other RNPs, and regulates nuclear proteins. Disruptions of nucleolar function underlie ribosomopathies and contribute to cancer, and the nucleolus is an emerging target in therapy.

**Related Topics**

- Ribosome structure and translation
- RNA polymerase I, II, and III transcription machinery
- snoRNAs, RNA modification, and RNA epitranscriptomics
- Biomolecular condensates and liquid-liquid phase separation
- p53, MDM2, and the DNA damage response
- mTOR signaling and growth control
- Chromatin organization, rDNA epigenetics, and genome architecture
- Nuclear pore complex and nuclear export pathways
- Ribosomopathies and bone marrow failure syndromes
- Cancer therapeutics targeting ribosome biogenesis
- Cell cycle and mitotic disassembly of nuclear structures
- Aging, rDNA instability, and longevity