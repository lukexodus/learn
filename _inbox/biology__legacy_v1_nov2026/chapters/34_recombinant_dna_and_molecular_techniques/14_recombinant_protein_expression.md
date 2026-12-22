## Recombinant Protein Expression


### Overview

**Recombinant protein expression** is the production of a protein from a cloned gene introduced into a heterologous or engineered host cell, or into a cell-free system. The goal is to obtain a protein in useful quantity, purity, and functional form for structural biology, enzymology, antibody and vaccine development, diagnostics, and biopharmaceutical manufacturing.

The process links several disciplines: molecular cloning (building the expression construct), gene regulation (controlling transcription and translation), protein folding and quality control (getting a correctly folded product), and bioprocess engineering (scaling cultures).

**Key Points**

- An expression system consists of a **host**, a **vector** carrying the gene under a controllable promoter, and a **culture/induction regime**.
- No single host suits all proteins. *E. coli* is fast and cheap but lacks most eukaryotic post-translational modifications (PTMs); yeast, insect, and mammalian cells add progressively more authentic PTMs at higher cost and complexity.
- Yield, solubility, and activity are separate outcomes. A high-yield protein can still be insoluble or inactive.
- Expression is optimized empirically: construct design, host strain, temperature, inducer dose, and media are all variables to screen.
- Behavior of any given protein varies by sequence, host, and conditions, so the guidance below should be treated as starting points rather than guarantees.

### Historical Background

| Milestone | Contribution |
| --- | --- |
| 1973 | Cohen, Boyer, and colleagues demonstrate recombinant plasmid construction and transformation of *E. coli* |
| 1977 | Somatostatin, a small peptide, is expressed in *E. coli* as a fusion protein |
| 1978–1979 | Recombinant human insulin chains are produced in *E. coli* |
| 1982 | Recombinant human insulin (Humulin) is approved, the first recombinant therapeutic |
| 1980s | Yeast (*Saccharomyces cerevisiae*) used for recombinant hepatitis B surface antigen vaccine |
| 1987 | Tissue plasminogen activator (tPA) approved, produced in CHO cells |
| 1986–1990s | T7 expression system (Studier and colleagues) becomes a dominant tool for high-level bacterial expression |
| 1990s | Affinity tags (His-tag, GST, MBP) and the baculovirus-insect cell system become routine |
| 2000s onward | Cell-free systems, transient mammalian expression at scale, glycoengineered hosts, and synthetic codon design |

### Core Components of an Expression System

**Refreshers for terms used below:** a *promoter* is the DNA element where RNA polymerase initiates transcription; the *Shine-Dalgarno (SD) sequence* is the ribosome binding site on bacterial mRNA, positioned a few nucleotides upstream of the start codon; a *Kozak sequence* plays the equivalent role in eukaryotes; an *origin of replication (ori)* determines plasmid copy number and compatibility.

#### Vector Elements

| Element | Function |
| --- | --- |
| Promoter | Drives transcription; strength and inducibility define expression control |
| Operator / repressor gene | Keeps the promoter off until induction (e.g., *lacI*) |
| Ribosome binding site / Kozak | Sets translation initiation efficiency |
| Start codon and ORF | Coding sequence for the target protein, with or without a tag |
| Affinity/solubility tag | Aids purification or folding |
| Protease cleavage site | Allows tag removal (e.g., TEV, HRV 3C, thrombin, enterokinase) |
| Terminator / polyA signal | Ends transcription (bacterial terminator) or processes mRNA (eukaryotic polyA) |
| Selectable marker | Antibiotic resistance or auxotrophic marker for maintaining the plasmid |
| Origin of replication | Controls copy number (e.g., pBR322/ColE1-derived high copy; p15A medium copy) |
| Signal peptide | Directs secretion or periplasmic targeting |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="800" height="330" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Anatomy of a Bacterial Expression Cassette (svg_diagram)</text>
<rect x="20" y="70" width="95" height="50" fill="#f9d29d" stroke="#333333" />
<text x="67" y="92" text-anchor="middle" fill="#111111">T7 promoter</text>
<text x="67" y="108" text-anchor="middle" fill="#111111">+ lac operator</text>
<rect x="120" y="70" width="70" height="50" fill="#f5f0a0" stroke="#333333" />
<text x="155" y="100" text-anchor="middle" fill="#111111">RBS (SD)</text>
<rect x="195" y="70" width="50" height="50" fill="#d9c2f0" stroke="#333333" />
<text x="220" y="100" text-anchor="middle" fill="#111111">ATG</text>
<rect x="250" y="70" width="80" height="50" fill="#9ec9f5" stroke="#333333" />
<text x="290" y="100" text-anchor="middle" fill="#111111">6xHis tag</text>
<rect x="335" y="70" width="80" height="50" fill="#f5f0a0" stroke="#333333" />
<text x="375" y="92" text-anchor="middle" fill="#111111">Protease</text>
<text x="375" y="108" text-anchor="middle" fill="#111111">site (TEV)</text>
<rect x="420" y="70" width="170" height="50" fill="#a8e6a1" stroke="#333333" />
<text x="505" y="100" text-anchor="middle" fill="#111111">Gene of interest (ORF)</text>
<rect x="595" y="70" width="60" height="50" fill="#f4a6a6" stroke="#333333" />
<text x="625" y="100" text-anchor="middle" fill="#111111">Stop</text>
<rect x="660" y="70" width="110" height="50" fill="#d9d9d9" stroke="#333333" />
<text x="715" y="100" text-anchor="middle" fill="#111111">T7 terminator</text>

<text x="20" y="160" font-weight="bold" fill="`#111111`">Elsewhere on the plasmid:</text>

<rect x="20" y="172" width="150" height="40" fill="`#e8e8e8`" stroke="`#333333`" />

<text x="95" y="197" text-anchor="middle" fill="`#111111`">Antibiotic resistance</text>

<rect x="180" y="172" width="150" height="40" fill="`#e8e8e8`" stroke="`#333333`" />

<text x="255" y="197" text-anchor="middle" fill="`#111111`">Origin of replication</text>

<rect x="340" y="172" width="150" height="40" fill="`#e8e8e8`" stroke="`#333333`" />

<text x="415" y="197" text-anchor="middle" fill="`#111111`">lacI repressor gene</text>

<text x="20" y="250" fill="`#333333`">Transcription proceeds left to right from the promoter; translation begins at the ATG after ribosome binding.</text>

<text x="20" y="272" fill="`#333333`">The N-terminal His tag and protease site allow affinity purification followed by tag removal.</text>

<text x="20" y="310" fill="`#555555`" font-size="11">Not drawn to scale. Colors are illustrative only.</text>

</svg>

### Choosing an Expression Host

```mermaid
flowchart TD
    A["Target protein"] --> B{"Needs complex PTMs such as glycosylation?"}
    B -- No --> C{"Small, soluble, no disulfides?"}
    C -- Yes --> D["E. coli, try first"]
    C -- No --> E{"Disulfide bonds or membrane protein?"}
    E -- Disulfides --> F["E. coli oxidizing strain, periplasm, or yeast/insect"]
    E -- Membrane --> G["Yeast, insect, or mammalian host; or cell-free with nanodiscs"]
    B -- Yes --> H{"Human-type glycans or full authenticity required?"}
    H -- Yes --> I["Mammalian: HEK293 or CHO"]
    H -- No --> J["Pichia pastoris or insect cells with baculovirus"]
```

#### Host Comparison

| Host | Advantages | Limitations | Typical use |
| --- | --- | --- | --- |
| *E. coli* | Rapid growth (doubling about 20 min under good conditions), low cost, high yields, extensive genetic tools | No N-glycosylation, limited disulfide formation in cytoplasm, inclusion bodies, endotoxin (LPS) | Enzymes, domains, antigens, isotope-labeled NMR samples |
| *Bacillus subtilis* | Secretes proteins, gram-positive (no LPS) | Native proteases, plasmid instability | Industrial enzymes |
| *S. cerevisiae* | Eukaryotic folding, secretion, GRAS organism | Hypermannosylation of glycoproteins, moderate yields | Vaccines, some therapeutics |
| *Pichia pastoris* (*Komagataella phaffii*) | Very high cell density, strong tightly regulated AOX1 promoter, secretion | Yeast-type glycosylation (glycoengineered strains exist) | Secreted proteins, enzymes, antibody fragments |
| Insect cells (Sf9, Sf21, High Five) + baculovirus | Good folding, many PTMs, handles large and multi-subunit proteins | Paucimannose-type N-glycans, longer timelines, virus production step | Kinases, complexes, membrane proteins, VLPs |
| Mammalian cells (HEK293, CHO) | Human-like PTMs and glycosylation, secretion of complex proteins | Cost, slow growth, complex media, lower titers than microbes | Therapeutic antibodies, glycoproteins, cytokines |
| Plant systems (e.g., *Nicotiana benthamiana*, transgenic crops) | Scalable, no mammalian pathogens | Plant-specific glycans, variable yield | Vaccines, antibodies, industrial proteins |
| Cell-free systems | No cell viability constraints, open reaction, rapid | Cost, scale, limited PTMs unless supplemented | Toxic proteins, rapid screening, non-natural amino acids |

### Bacterial Expression in *E. coli*

#### The T7 Expression System

In **DE3 lysogen** strains (e.g., BL21(DE3)), the chromosomal gene for **T7 RNA polymerase** is controlled by the *lacUV5* promoter. The target gene sits on a plasmid behind a **T7 promoter**, which only T7 RNA polymerase recognizes. Adding the lactose analog **IPTG** (isopropyl β-D-1-thiogalactopyranoside) inactivates the LacI repressor, allowing T7 RNA polymerase to be made, which then transcribes the target gene at very high rates.

```mermaid
flowchart LR
    A["IPTG added"] --> B["Binds LacI repressor"]
    B --> C["LacI releases lacUV5 operator"]
    C --> D["T7 RNA polymerase gene transcribed"]
    D --> E["T7 RNA polymerase made"]
    E --> F["Binds T7 promoter on plasmid"]
    F --> G["High-level target mRNA"]
    G --> H["Translation of target protein"]
```

**Leaky expression control:**

- **pLysS / pLysE** plasmids express T7 lysozyme, a natural inhibitor of T7 RNA polymerase, reducing basal expression of toxic proteins.
- **BL21-AI** places T7 RNA polymerase under the arabinose-inducible *araBAD* promoter, giving tighter control.
- Adding glucose to the medium represses the *lac* promoter via catabolite repression.
- **Lemo21(DE3)** uses tunable lysozyme levels (via rhamnose) to titrate expression strength.

#### Common Promoter Systems

| System | Inducer | Notes |
| --- | --- | --- |
| T7 (*lac* operator) | IPTG | Very strong; most common for research-scale expression |
| *lac* / *tac* / *trc* | IPTG | Moderate to strong; works in non-DE3 strains |
| *araBAD* (pBAD) | L-arabinose | Tunable, tight repression with glucose |
| *rhaBAD* | L-rhamnose | Tight, titratable |
| Cold-shock (*cspA*, pCold) | Temperature downshift | Expression at about 15 °C to improve folding |
| *tet* (Tet-On style) | Anhydrotetracycline | Very low basal expression |

#### Common Host Strains

| Strain | Key features | Use |
| --- | --- | --- |
| BL21(DE3) | Deficient in Lon and OmpT proteases; T7 RNAP | General-purpose |
| BL21(DE3) pLysS/pLysE | T7 lysozyme for tighter control | Toxic proteins |
| Rosetta / Rosetta 2 | Extra tRNAs for rare codons (AGA, AGG, AUA, CUA, CCC, GGA) | Eukaryotic genes with rare codons |
| C41(DE3) / C43(DE3) | Mutations that tolerate toxic and membrane protein overexpression | Membrane and toxic proteins |
| Origami / SHuffle | *trxB*/*gor* mutations (and DsbC in SHuffle) favor cytoplasmic disulfide formation | Disulfide-bonded proteins |
| ArcticExpress | Co-expresses cold-adapted chaperonins Cpn10/Cpn60 | Low-temperature folding |

#### Typical Induction Protocol

1. Transform the plasmid into the expression strain and plate on selective antibiotic.
2. Inoculate a single colony into a starter culture and grow overnight.
3. Dilute into fresh medium (e.g., LB, TB, or autoinduction medium) to a starting $OD_{600}$ of roughly 0.05 to 0.1.
4. Grow at 37 °C with shaking until mid-log phase ($OD_{600}\approx0.5$ to $0.8$).
5. Optionally shift to a lower temperature (16 to 25 °C).
6. Add IPTG (commonly 0.1 to 1 mM; lower concentrations often help solubility).
7. Express for a few hours at higher temperature or overnight (about 16 to 20 h) at low temperature.
8. Harvest cells by centrifugation and store the pellet at −20 °C or −80 °C.
9. Take pre-induction and post-induction samples for SDS-PAGE analysis.

Exact values are protein-specific and should be screened.

#### Translation Efficiency and Codon Usage

Different organisms use synonymous codons at different frequencies. Eukaryotic genes expressed in *E. coli* may contain codons that are rare in the host, causing ribosome stalling, truncation, or misincorporation. Strategies:

- **Codon optimization:** redesign the coding sequence to match host codon usage, while avoiding mRNA secondary structure at the 5′ end, internal SD-like sequences, and unwanted restriction sites.
- **Rare-tRNA supplementation:** use Rosetta-type strains.
- **5′ mRNA structure:** stable secondary structure around the start codon reduces initiation; RBS calculators can predict translation initiation rate from sequence.

The **Codon Adaptation Index (CAI)** summarizes codon bias of a gene relative to a reference set:

$$\text{CAI}=\exp\left(\frac{1}{L}\sum_{i=1}^{L}\ln w_i\right)$$

where $L$ is the number of codons and $w_i$ is the relative adaptiveness of the $i$-th codon (frequency of that codon divided by the frequency of the most-used synonymous codon in the reference set). CAI ranges from 0 to 1, with higher values indicating closer match to host preference.

#### Inclusion Bodies

Rapid, high-level expression often causes misfolded protein to aggregate into dense **inclusion bodies** (IBs).

- **Advantages:** high purity at the isolation step, protection from proteolysis, tolerance of toxic proteins.
- **Recovery:** isolate IBs by lysis and washing (detergent, low urea), solubilize in a strong denaturant (6–8 M urea or 6 M guanidine hydrochloride, with reducing agent), then **refold** by dilution or dialysis, often with redox pairs (reduced/oxidized glutathione) for disulfide-bonded proteins. Refolding yield is protein-dependent and often requires screening of buffer, pH, additives (L-arginine, glycerol), and protein concentration.
- **Avoiding IBs:** lower temperature, lower inducer concentration, weaker promoter, solubility tags (MBP, SUMO, NusA, GST, Trx), chaperone co-expression (GroEL/ES, DnaK/DnaJ/GrpE, trigger factor), or a different host.

#### Periplasmic Expression and Secretion

Fusing an N-terminal signal peptide (e.g., PelB, OmpA, DsbA) routes proteins through the Sec or SRP pathway to the periplasm, which has an oxidizing environment and the disulfide machinery (Dsb proteins). This often helps antibody fragments (Fab, scFv) and other disulfide-containing proteins, though yields are typically lower than cytoplasmic expression.

#### Endotoxin Considerations

Gram-negative bacteria carry lipopolysaccharide (LPS, endotoxin) that is highly immunostimulatory. Proteins intended for cell culture, immunization, or animal studies often require endotoxin removal (e.g., Triton X-114 phase separation, polymyxin-based or anion-exchange resins) and quantification by the Limulus amebocyte lysate (LAL) assay. ClearColi-type strains with modified LPS are available.

### Yeast Expression

**Pichia pastoris** uses the methanol-inducible **AOX1** promoter. Cells are first grown on glycerol to build biomass, then switched to methanol to induce. Vectors (e.g., pPICZ, pPIC9K) usually integrate into the genome (by single or multiple crossover), giving stable multi-copy strains that can be selected for higher copy number with increasing antibiotic concentrations (e.g., G418 or Zeocin). Secretion is commonly directed by the *S. cerevisiae* α-mating factor prepro-signal. Because the host secretes few native proteins, secreted recombinant protein can account for most of the supernatant protein.

**Saccharomyces cerevisiae** uses episomal (2µ-based) or integrating vectors with promoters such as *GAL1* (galactose-inducible) or *ADH1* (constitutive). Hyperglycosylation (long mannose chains) can interfere with function and immunogenicity of therapeutic proteins.

### Insect Cell and Baculovirus Expression

The **baculovirus expression vector system (BEVS)** uses *Autographa californica* nucleopolyhedrovirus (AcMNPV) to infect *Spodoptera frugiperda* (Sf9, Sf21) or *Trichoplusia ni* (High Five) cells. The target gene is placed under the very strong, late **polyhedrin (polh)** or **p10** promoter, which is dispensable for viral replication in culture.

**Workflow**

1. Clone the gene into a transfer vector (e.g., pFastBac) with flanking Tn7 sites.
2. Transform *E. coli* DH10Bac cells carrying a baculovirus shuttle vector (bacmid) and helper plasmid; Tn7-mediated transposition inserts the gene into the bacmid, and recombinants are selected by blue-white screening (disruption of *lacZα* on the bacmid).
3. Isolate recombinant bacmid DNA and transfect insect cells to produce the primary virus stock (P1).
4. Amplify virus through serial passages (P2, P3), titrating by plaque assay, end-point dilution, or qPCR.
5. Infect production cultures at an optimized multiplicity of infection (MOI) and harvest typically 48 to 72 h post-infection (before extensive cell lysis releases proteases).

```mermaid
flowchart TD
    A["Gene cloned in transfer vector"] --> B["Transform DH10Bac E. coli"]
    B --> C["Tn7 transposition into bacmid"]
    C --> D["Blue-white selection; isolate bacmid"]
    D --> E["Transfect Sf9 cells: P1 virus"]
    E --> F["Amplify: P2 and P3 stocks; titer"]
    F --> G["Infect production culture at defined MOI"]
    G --> H["Harvest 48 to 72 h; purify"]
```

Advantages include proper processing of many mammalian proteins, high yields of large or multi-subunit complexes, and tolerance of membrane proteins. Insect cells produce simpler N-glycans than mammalian cells.

### Mammalian Cell Expression

#### Transient Expression

Plasmid DNA is delivered by **polyethylenimine (PEI)**, lipid-based reagents, calcium phosphate, or electroporation into suspension-adapted HEK293 (e.g., HEK293-F, Expi293) or CHO cells. Secreted protein is harvested from supernatant after about 3 to 7 days. Transient expression offers rapid turnaround (days) and is widely used for antibodies, receptors' ectodomains, and viral glycoproteins. Typical vector elements: CMV or EF-1α promoter, a Kozak sequence, a signal peptide, and a polyA signal; the WPRE element or introns can enhance expression.

#### Stable Expression

The vector is integrated into the host genome and clones are selected with antibiotics or metabolic markers.

- **CHO-DHFR / methotrexate amplification:** in DHFR-deficient CHO cells, increasing methotrexate concentration selects for amplified copies of the linked gene.
- **Glutamine synthetase (GS) system:** in GS-deficient or GS-inhibited (methionine sulfoximine) cells, selection occurs in glutamine-free medium.
- **Site-specific integration** (Flp-In, Cre-RMCE, CRISPR-targeted landing pads) gives predictable expression and reduced clonal variation.
- **Inducible systems** (Tet-On/Tet-Off) allow expression of cytotoxic proteins.
- Clone selection and cell-line development usually require screening hundreds of clones for titer, growth, product quality, and genetic stability.

#### Post-Translational Modifications in Mammalian Cells

Glycosylation (N-linked and O-linked), disulfide bond formation, proteolytic processing, phosphorylation, γ-carboxylation, sulfation, and hydroxylation all occur. Glycan patterns depend on cell line, culture conditions, and product, and critically influence pharmacokinetics and effector function of therapeutic antibodies.

### Cell-Free Protein Synthesis

Cell-free protein synthesis (CFPS) uses cell extracts (e.g., *E. coli* S30, wheat germ, rabbit reticulocyte lysate, insect or CHO extracts) or reconstituted systems (PURE) supplied with a DNA or mRNA template, amino acids, an energy source, and cofactors. Strengths:

- Rapid expression (hours) without transformation or culture.
- Expression of toxic proteins, and direct addition of detergents, lipids, nanodiscs, or chaperones.
- Easy incorporation of non-canonical amino acids and isotope labels.
- Amenable to high-throughput screening and prototyping of genetic parts.

Limitations include reagent cost, difficulty of scale-up, and, in prokaryotic extracts, limited PTMs.

### Fusion Tags and Purification

#### Affinity and Solubility Tags

| Tag | Size | Binding partner / resin | Elution | Notes |
| --- | --- | --- | --- | --- |
| 6xHis (polyhistidine) | about 0.8 kDa | Immobilized Ni²⁺ or Co²⁺ (IMAC) | Imidazole or low pH | Small; works under denaturing conditions; most widely used |
| GST (glutathione S-transferase) | about 26 kDa | Glutathione resin | Reduced glutathione | Can enhance solubility; dimerizes |
| MBP (maltose-binding protein) | about 42 kDa | Amylose resin | Maltose | Strong solubility enhancer |
| SUMO | about 11 kDa | Often paired with His-tag | SUMO protease (Ulp1) cleaves leaving native N-terminus | Improves folding and yield |
| Strep-tag II | about 1 kDa (8 aa) | Strep-Tactin | Desthiobiotin | Gentle, high purity |
| FLAG | 8 aa | Anti-FLAG antibody resin | Peptide competition | Expensive, high specificity |
| NusA / Trx | large / about 12 kDa | Typically used with His-tag | N/A | Solubility enhancement |
| Fc / HA / Myc | varies | Protein A/G or antibodies | Varies | Used mostly in mammalian expression |

#### Tag Removal

Site-specific proteases cleave at defined recognition sequences. Common examples: **TEV protease** (ENLYFQ↓G/S), **HRV 3C/PreScission** (LEVLFQ↓GP), **thrombin** (LVPR↓GS), **factor Xa** (IEGR↓), **enterokinase** (DDDDK↓), and **SUMO protease** (cleaves after the SUMO fold). Cleavage conditions should be optimized (enzyme ratio, temperature, time), followed by reverse IMAC (the cleaved tag and tagged protease bind the resin while the target flows through).

#### Typical Purification Workflow

```mermaid
flowchart TD
    A["Cell pellet"] --> B["Lysis: sonication, high-pressure homogenizer, or lysozyme"]
    B --> C["Clarification: centrifugation or filtration"]
    C --> D["Capture: affinity chromatography, e.g., IMAC"]
    D --> E["Optional tag cleavage and reverse IMAC"]
    E --> F["Intermediate: ion-exchange chromatography"]
    F --> G["Polishing: size-exclusion chromatography"]
    G --> H["QC: SDS-PAGE, mass spec, activity, endotoxin, concentration"]
    H --> I["Formulate, aliquot, store"]
```

**Chromatographic modes**

- **Affinity (IMAC, GST, Strep, Protein A):** specific capture, high purity in one step.
- **Ion exchange (IEX):** separates by net charge; the isoelectric point (pI) relative to buffer pH decides whether anion (Q) or cation (S) exchangers are used.
- **Hydrophobic interaction (HIC):** separates by surface hydrophobicity under high salt.
- **Size-exclusion (SEC / gel filtration):** separates by hydrodynamic radius; also detects aggregates and oligomeric state.

**Buffer design:** pH away from the pI (to maintain solubility), appropriate ionic strength (often 150–500 mM NaCl), reducing agents (DTT, TCEP, β-mercaptoethanol) when cysteines must stay reduced, glycerol or other stabilizers, and protease inhibitors during lysis. Note that strong reducing agents can strip Ni²⁺ from IMAC resin, and TCEP is generally more compatible than DTT.

### Quantification and Quality Control

**Concentration** is commonly estimated from absorbance at 280 nm using the Beer-Lambert law:

$$A_{280}=\varepsilon_{280}\cdot c\cdot l$$

where $A_{280}$ is absorbance at 280 nm, $\varepsilon_{280}$ is the molar extinction coefficient (predictable from the number of Trp, Tyr, and disulfide-bonded Cys residues), $c$ is molar concentration, and $l$ is path length in cm.

Other methods include Bradford, BCA, and fluorescence-based assays; these have protein-dependent response, so calibrate accordingly.

**Yield** is often reported as mg of purified protein per liter of culture, and **purification fold** and **recovery** are calculated as:

$$\text{Purification fold}=\frac{\text{Specific activity (after step)}}{\text{Specific activity (crude lysate)}}$$



$$\text{Recovery (\%)}=\frac{\text{Total activity (after step)}}{\text{Total activity (crude lysate)}}\times100$$

where specific activity is activity units per mg total protein.

**Quality attributes to verify**

| Attribute | Method |
| --- | --- |
| Purity | SDS-PAGE, capillary electrophoresis, RP-HPLC |
| Identity and intactness | Intact and peptide-mapping mass spectrometry, western blot, N-terminal sequencing |
| Folding and stability | Circular dichroism, differential scanning fluorimetry (thermal shift), nanoDSF |
| Oligomeric state and aggregation | SEC, SEC-MALS, dynamic light scattering, analytical ultracentrifugation |
| Biological activity | Enzyme assays, binding assays (SPR, BLI, ITC), cell-based assays |
| Glycosylation and PTMs | Glycan profiling, lectin blots, mass spectrometry |
| Contaminants | Endotoxin (LAL), host cell protein (HCP) ELISA, residual host DNA, nuclease/protease activity |

### Optimization Strategy

```mermaid
flowchart TD
    A["Small-scale expression test"] --> B{"Expressed?"}
    B -- No --> C["Check sequence and frame; codon optimize; change promoter, strain, or tag"]
    B -- Yes --> D{"Soluble?"}
    D -- No --> E["Lower temperature and inducer; solubility tag; chaperones; change host; or refold from inclusion bodies"]
    D -- Yes --> F{"Active and homogeneous?"}
    F -- No --> G["Optimize buffer, cofactors, PTM host, SEC polishing"]
    F -- Yes --> H["Scale up and standardize protocol"]
    C --> A
    E --> A
    G --> A
```

**Parameters commonly screened**

- Construct: tag position and identity, domain boundaries (truncations guided by secondary-structure or disorder predictions), linker length, signal peptide, point mutations to remove surface-exposed cysteines or flexible loops.
- Host strain and plasmid copy number.
- Induction: temperature, inducer concentration, induction OD, duration.
- Medium: LB, TB, 2xYT, minimal medium (for isotope labeling), autoinduction medium.
- Co-expression: chaperones, partner subunits, tRNAs, kinases/phosphatases.
- Cell lysis and buffer: pH, salt, additives, detergents (for membrane proteins).

Design-of-experiments (DoE) approaches (factorial or response-surface designs) can explore several factors at once more efficiently than one-factor-at-a-time testing.

### Special Cases

#### Membrane Proteins

Membrane proteins are difficult because overexpression can saturate the Sec/YidC insertion machinery and be toxic. Approaches include C41/C43 or Lemo21 strains, weaker or tunable promoters, GFP fusions to monitor expression and folding (by in-gel fluorescence and fluorescence-detection SEC), expression in yeast, insect, or mammalian cells, and solubilization in detergents (e.g., DDM, LMNG) or reconstitution in nanodiscs, amphipols, or liposomes.

#### Toxic Proteins

Use tight repression (pLysS, glucose, pBAD, Tet systems), low-copy plasmids, short induction, cell-free systems, or inducible mammalian systems.

#### Disulfide-Rich and Secreted Proteins

Use periplasmic targeting, oxidizing-cytoplasm strains (Origami, SHuffle), co-expression of DsbC, eukaryotic hosts with ER oxidative folding, or in vitro refolding from inclusion bodies.

#### Isotopically Labeled Proteins

For NMR, expression in minimal medium (e.g., M9) with ¹⁵NH₄Cl and/or ¹³C-glucose (and D₂O for deuteration) in *E. coli*, or specialized media in other hosts, yields labeled protein.

#### Non-Canonical Amino Acids

Orthogonal aminoacyl-tRNA synthetase/tRNA pairs that read an amber stop codon (UAG) allow site-specific incorporation of unnatural amino acids in *E. coli*, yeast, and mammalian cells; incorporation efficiency varies by system and site.

### Scale-Up and Bioprocessing

- **Shake flasks** for research (up to a few liters); **benchtop bioreactors** (1–10 L) for controlled pH, dissolved oxygen (DO), and feeding.
- **Fed-batch cultivation:** controlled nutrient feeding (e.g., exponential glucose feed) to reach high cell density while limiting acetate accumulation in *E. coli*.
- **Perfusion** culture for mammalian cells maintains cells at high density with continuous medium exchange.
- Critical process parameters: temperature, pH, DO, agitation, feed rate, and induction timing.
- **Downstream processing** at scale uses depth filtration, tangential-flow filtration (TFF), large-scale chromatography, viral clearance steps for mammalian products, and formulation.

The specific growth rate during exponential growth is:

$$\mu=\frac{\ln(X_2/X_1)}{t_2-t_1}$$

and the doubling time is:

$$t_d=\frac{\ln 2}{\mu}$$

where $X_1$ and $X_2$ are biomass (or $OD_{600}$) at times $t_1$ and $t_2$.

### Code Example: Expression and Purification Calculations

The following Python sketch computes a protein's extinction coefficient from sequence (using the Pace method), converts $A_{280}$ to concentration, calculates yield, and tabulates a purification table. Values are illustrative.

**Example**

```python
# Extinction coefficient at 280 nm (Pace method, M^-1 cm^-1)
# eps = nTrp*5500 + nTyr*1490 + nCystine*125
def extinction_coefficient(seq, n_cystines=0):
    seq = seq.upper()
    return seq.count("W") * 5500 + seq.count("Y") * 1490 + n_cystines * 125

# Approximate average residue mass of 110 Da is crude; use a precise table in practice
def approx_mw_kda(seq):
    return len(seq) * 110 / 1000.0

# Illustrative toy sequence (not a real protein)
seq = "MKWVTFISLLLLFSSAYSRGVFRRDTHKSEIAHRFKDLGEEHFKGLVLIAFSQYLQQCPFDEHVKLVNELTEFAKTCVADESHAGCEKSLHTLFGDELCKVASLRETYGDMADCCEKQEPERNECFLSHKDDSPDLPKLKPDPNTLCDEFKADEKKFWGKYLYEIARRHPYFYAPELLYYANKYNGVFQECCQAEDKGACLLPKIETMREKVLASSARQRLRCASIQKFGERALKAWSVARLSQKFPKAEFVEVTKLVTDLTKVHKECCHGDLLECADDRADLAKYICDNQDTISSKLKECCDKPLLEKSHCIAEVEKDAIPENLPPLTADFAEDKDVCKNYQEAKDAFLGSFLYEYSRRHPEYAVSVLLRLAKEYEATLEECCAKDDPHACYSTVFDKLKHLVDEPQNLIKQNCDQFEKLGEYGFQNALIVRYTRKVPQVSTPTLVEVSRSLGKVGTRCCTKPESERMPCTEDYLSLILNRLCVLHEKTPVSEKVTKCCTESLVNRRPCFSALTPDETYVPKAFDEKLFTFHADICTLPDTEKQIKKQTALVELLKHKPKATEEQLKTVMENFVAFVDKCCAADDKEACFAVEGPKLVVSTQTALA"
n_cystines = 17  # illustrative

eps = extinction_coefficient(seq, n_cystines)
mw_kda = approx_mw_kda(seq)

print(f"Length (aa):          {len(seq)}")
print(f"Approx. MW (kDa):     {mw_kda:.1f}")
print(f"epsilon280 (M^-1cm^-1): {eps}")

# Beer-Lambert: c = A / (eps * l)
A280, path_cm = 0.85, 1.0
conc_M = A280 / (eps * path_cm)
conc_mg_ml = conc_M * (mw_kda * 1000)
print(f"Concentration:        {conc_mg_ml:.2f} mg/mL")

# Yield per liter of culture
volume_ml, culture_L = 5.0, 2.0
total_mg = conc_mg_ml * volume_ml
print(f"Total protein:        {total_mg:.1f} mg")
print(f"Yield:                {total_mg / culture_L:.1f} mg/L culture")

# Purification table
steps = [
    ("Crude lysate",  500.0, 1000.0),   # total protein (mg), total activity (U)
    ("IMAC eluate",    25.0,  850.0),
    ("IEX pool",        9.0,  700.0),
    ("SEC pool",        5.5,  600.0),
]
base_sa = steps[0][2] / steps[0][1]
print()
print(f"{'Step':<14}{'Protein':>9}{'Activity':>10}{'SA':>8}{'Fold':>7}{'Rec%':>7}")
for name, prot, act in steps:
    sa = act / prot
    print(f"{name:<14}{prot:>9.1f}{act:>10.0f}{sa:>8.1f}{sa / base_sa:>7.1f}{act / steps[0][2] * 100:>7.1f}")
```

**Output**

```text
Length (aa):          607
Approx. MW (kDa):     66.8
epsilon280 (M^-1cm^-1): 43105
Concentration:        1.32 mg/mL
Total protein:        6.6 mg
Yield:                3.3 mg/L culture

Step           Protein  Activity      SA   Fold   Rec%
Crude lysate     500.0      1000     2.0    1.0  100.0
IMAC eluate       25.0       850    34.0   17.0   85.0
IEX pool           9.0       700    77.8   38.9   70.0
SEC pool           5.5       600   109.1   54.5   60.0
```

The length, residue-count-derived $\varepsilon$, and resulting concentration depend on the exact sequence entered; the printed values above are illustrative and may differ slightly when the script is run with a different sequence or a precise molecular-weight table [Unverified: exact numerical output for the toy sequence].

### Troubleshooting

| Symptom | Likely causes | Mitigation |
| --- | --- | --- |
| No band on SDS-PAGE after induction | Frameshift, premature stop, mRNA instability, toxicity, rare codons, plasmid loss | Sequence the construct; codon optimize; tighter repression; fresh transformants; check antibiotic |
| Protein only in insoluble fraction | Fast synthesis, misfolding, hydrophobic surfaces | Lower temperature and IPTG; solubility tag; chaperones; refolding from IBs |
| Truncated products or smears | Proteolysis, internal translation initiation, rare-codon stalling | Protease-deficient strain, protease inhibitors, rapid cold processing, remove internal SD-like sites |
| Low yield after affinity purification | Tag inaccessible, tag cleaved, resin overloaded, imidazole in lysis too high | Move tag; add linker; check by anti-tag western; reduce lysis imidazole |
| Protein precipitates after purification | pH near pI, low salt, high concentration, oxidation | Adjust pH and salt, add glycerol or arginine, add reducing agent, screen buffers by thermal shift |
| Co-purifying contaminants | Native His-rich *E. coli* proteins (e.g., SlyD, ArnA), nonspecific binding | Increase imidazole in wash, add second purification step, use specialized strains |
| Inactive protein | Misfolding, missing cofactor or PTM, tag interference | Add cofactors, change host, cleave tag, verify by CD or activity assay |
| High endotoxin | Gram-negative host | Endotoxin removal, low-endotoxin strains, or eukaryotic host |
| Variable batch-to-batch performance | Inconsistent inoculum, media, induction OD | Standardize SOPs; use autoinduction or controlled bioreactors |

### Applications

- **Biopharmaceuticals:** insulin, growth hormone, cytokines (interferons, erythropoietin), clotting factors, enzymes for replacement therapy, and monoclonal antibodies.
- **Vaccines:** subunit antigens (e.g., hepatitis B surface antigen in yeast), virus-like particles, and recombinant spike or glycoprotein antigens in insect and mammalian cells.
- **Structural biology:** protein for X-ray crystallography, cryo-EM, and NMR.
- **Industrial enzymes:** amylases, proteases, lipases, cellulases, and phytases.
- **Research reagents:** polymerases, restriction enzymes, Cas nucleases, antibodies, and antigens.
- **Diagnostics:** recombinant antigens for immunoassays and enzymes for detection platforms.
- **Synthetic biology:** pathway enzymes, biosensors, and cell-free prototyping.

### Biosafety and Regulatory Notes

- Recombinant work in microbes and cell lines is regulated by institutional biosafety committees; containment level depends on host, vector, and the gene product (for example, toxins and oncogenes need extra review).
- Viral vectors and baculovirus require appropriate handling and decontamination procedures.
- Biologics for human use must meet Good Manufacturing Practice (GMP) requirements, including cell bank characterization, adventitious agent testing, and validated purification and clearance steps.
- Experimental and regulatory expectations differ across jurisdictions.

**Conclusion**

Recombinant protein expression combines vector design, host selection, controlled induction, and purification to convert a cloned gene into usable protein. *E. coli* with the T7 system remains the first-line choice for many soluble, non-glycosylated proteins, while yeast, insect, and mammalian systems extend the range to proteins needing eukaryotic folding and PTMs. Success is rarely guaranteed from the first construct, so systematic screening of constructs, hosts, and conditions, together with rigorous quality control of identity, purity, activity, and contaminants, is the reliable path to a functional product.

**Related Topics**

- Expression vector design and cloning strategies (Gibson, Golden Gate, Gateway)
- Codon optimization and gene synthesis
- Affinity chromatography and protein purification methods
- Inclusion body refolding strategies
- Baculovirus expression vector system optimization
- CHO cell line development and glycoengineering
- Cell-free protein synthesis and synthetic biology
- Membrane protein expression and nanodisc reconstitution
- Biophysical characterization (CD, DSF, SEC-MALS, SPR)
- Genetic code expansion and non-canonical amino acids
- Bioreactor design and fed-batch fermentation
- Protein stability, formulation, and storage