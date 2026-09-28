## Yeast Two Hybrid and Interaction Assays


### Overview and Rationale

Protein-protein interaction (PPI) assays detect and characterize physical associations between proteins, which underlie nearly all cellular processes — signal transduction, transcriptional regulation, complex assembly, and metabolic channeling. The yeast two-hybrid (Y2H) system is a genetic, in vivo method that reports on interactions via reconstitution of a functional transcription factor, and it remains one of the most widely used tools for both testing specific hypothesized interactions and for large-scale interactome screening.

**Key Points**

- Y2H is a genetic (indirect) assay: interaction is inferred from a downstream reporter readout, not direct physical detection
- Complementary biochemical/biophysical methods (co-immunoprecipitation, pull-downs, FRET, SPR) provide direct or orthogonal confirmation
- Choice of assay depends on whether interactions are transient vs. stable, intracellular vs. membrane-associated, and whether high-throughput screening or detailed biophysical characterization is the goal

### Yeast Two-Hybrid System

#### Principle

Y2H exploits the modular nature of many eukaryotic transcription factors, which have physically and functionally separable DNA-binding domains (DBD) and activation domains (AD). Physical interaction between two test proteins brings the DBD and AD into proximity, reconstituting a functional transcriptional activator that drives expression of a reporter gene.

- **Bait construct**: Gene of interest fused to a DBD (commonly from GAL4 or LexA)
- **Prey construct**: Candidate interacting partner (or a cDNA library) fused to an AD (commonly the GAL4 activation domain or VP16)
- If bait and prey interact, the reconstituted DBD-AD complex binds upstream activating sequences (UAS) and activates transcription of reporter genes

```mermaid
flowchart LR
    A[Bait: DBD fused to Protein X] -.no interaction.-> C[No reporter activation]
    B[Prey: AD fused to Protein Y] -.no interaction.-> C
    A ---|Protein X interacts with Protein Y| B
    A --> D[Functional transcription factor reconstituted]
    B --> D
    D --> E[Binds UAS upstream of reporter]
    E --> F[Reporter gene transcribed - HIS3, ADE2, lacZ]
```

#### Reporter Genes Used in Y2H

- **Nutritional/auxotrophic reporters**: *HIS3*, *ADE2*, *LEU2* — allow growth selection on media lacking the corresponding nutrient, enabling large-scale screening by simple plate selection
- **Colorimetric reporters**: *lacZ* (beta-galactosidase) — colony color change (e.g., blue on X-gal-containing media) provides a secondary, quantifiable confirmation
- Using multiple reporters driven by different promoters reduces false positives from spurious activation of a single locus

**Key Points**

- Strong bait autoactivation (bait alone activating reporters without prey) must be tested and excluded before library screening
- Growth-based (auxotrophic) selection allows screening of very large libraries because only yeast with a true interaction survive selective conditions

#### Workflow for Library Screening

```mermaid
flowchart TD
    A[Clone bait gene into DBD vector] --> B[Test bait for autoactivation and toxicity]
    B --> C[Transform bait into yeast strain 1 - mating type a]
    D[Transform cDNA/ORF prey library into yeast strain 2 - mating type alpha] --> E[Mate strain 1 and strain 2]
    C --> E
    E --> F[Select diploids on selective media]
    F --> G[Plate on reporter selection media - lacking His/Ade]
    G --> H[Pick surviving colonies]
    H --> I[Verify with secondary reporter - lacZ colony color]
    I --> J[Rescue prey plasmid and sequence to identify interactor]
    J --> K[Confirm interaction by retransformation and orthogonal assay]
```

#### Limitations of Y2H

- **False positives**: Autoactivation, sticky/promiscuous proteins, and selection artifacts can generate interactions with no biological relevance
- **False negatives**: Interactions requiring post-translational modifications absent in yeast, proteins that are toxic or misfolded when overexpressed, and interactions dependent on mammalian-specific chaperones may not be detected
- Interactions must occur in the nucleus (or be compatible with nuclear localization), so integral membrane proteins are generally poorly suited to classical Y2H
- Only pairwise (binary) interactions are typically detected; higher-order complexes and interactions requiring a third bridging protein may be missed

**[Inference]** Because of nuclear localization and folding constraints, Y2H is generally best suited for soluble, cytoplasmic, or nuclear proteins rather than transmembrane proteins, which are typically better studied with membrane-adapted variants of the technique.

### Variants Addressing Y2H Limitations

- **Split-ubiquitin system**: Designed for membrane protein interactions; ubiquitin is split into N- and C-terminal halves fused to bait and prey, with interaction reconstituting a functional ubiquitin recognized by cytoplasmic ubiquitin-specific proteases, releasing a reporter transcription factor
- **Reverse two-hybrid**: Selects for loss (rather than gain) of interaction, useful for screening for mutations or small molecules that disrupt a known interaction
- **One-hybrid and three-hybrid systems**: One-hybrid screens for protein-DNA interactions (DBD replaced by a DNA sequence of interest); three-hybrid systems add a bridging molecule (often RNA or a small molecule) to detect interactions dependent on that third component

### Bimolecular Fluorescence Complementation (BiFC)

A complementary cell-based approach in which a fluorescent protein is split into two non-fluorescent fragments, each fused to a candidate interacting partner. Physical interaction brings the fragments together, allowing them to fold and reconstitute a fluorescent chromophore, giving a direct visual (and localization-informative) readout in living cells.

**Key Points**

- Provides spatial information about where in the cell the interaction occurs, unlike Y2H
- Fragment reassembly can be essentially irreversible once folded, meaning BiFC can "trap" transient or weak interactions but may not accurately reflect interaction kinetics or reversibility
- Requires expression in the cell type of biological interest (often mammalian cells), avoiding yeast-specific folding/modification issues

### Biochemical and Biophysical Interaction Methods

#### Co-Immunoprecipitation (Co-IP)

An antibody against a "bait" protein (or an epitope tag) is used to pull down the protein along with any binding partners from a cell lysate; co-precipitating proteins are identified by Western blot or mass spectrometry.

**Key Points**

- Detects interactions occurring under near-physiological conditions in the native cellular context
- Cannot easily distinguish direct interactions from those mediated by a bridging protein in a larger complex
- Requires that lysis conditions preserve the interaction (detergent choice, salt concentration, and crosslinking strategies all affect results)

#### GST Pull-Down Assays

A GST-tagged bait protein immobilized on glutathione resin is incubated with a candidate partner (recombinant or from lysate); after washing, bound proteins are eluted and detected. This is an in vitro method, allowing direct assessment of binary interactions with purified components.

#### Förster Resonance Energy Transfer (FRET)

Donor and acceptor fluorophores are fused to two candidate interacting proteins. When the proteins are within approximately 1–10 nm of each other, non-radiative energy transfer occurs from the excited donor to the acceptor, producing a measurable shift in emission.

$$E = \frac{1}{1 + (r/R_0)^6}$$

where $E$ is FRET efficiency, $r$ is the distance between fluorophores, and $R_0$ is the Förster distance (the distance at which transfer efficiency is 50%).

**Key Points**

- FRET provides quantitative, real-time, live-cell data on interaction dynamics and can report on conformational changes within a single protein (intramolecular FRET biosensors)
- Requires careful controls for spectral bleed-through and photobleaching artifacts

#### Surface Plasmon Resonance (SPR) and Biolayer Interferometry (BLI)

Label-free biophysical methods that immobilize one binding partner on a sensor surface and flow the other in solution, measuring real-time binding and dissociation to calculate kinetic constants.

$$K_D = \frac{k_{off}}{k_{on}}$$

where $K_D$ is the equilibrium dissociation constant, $k_{on}$ is the association rate constant, and $k_{off}$ is the dissociation rate constant.

**Key Points**

- Provides quantitative binding affinities and kinetics rather than a simple binary yes/no interaction call
- Requires purified proteins and is generally lower-throughput than cell-based screening methods

#### Affinity Purification–Mass Spectrometry (AP-MS)

A tagged bait protein is expressed in cells, affinity purified along with its associated complex, and the co-purifying proteins are identified by mass spectrometry. This approach is well suited for mapping entire protein complexes rather than binary pairs.

### Comparison of Common Interaction Assay Approaches

| Method | Direct/Indirect | Context | Quantitative | Throughput |
| --- | --- | --- | --- | --- |
| Yeast two-hybrid | Indirect (reporter) | In vivo (yeast) | Semi-quantitative | High |
| Co-IP | Can include indirect partners | In vivo (native cells) | Semi-quantitative | Low-Medium |
| GST pull-down | Direct (with purified proteins) | In vitro | Semi-quantitative | Low-Medium |
| BiFC | Direct, with spatial info | In vivo (mammalian/other cells) | Semi-quantitative | Medium |
| FRET | Direct, distance-dependent | In vivo/in vitro | Quantitative | Medium |
| SPR/BLI | Direct | In vitro | Highly quantitative | Low-Medium |
| AP-MS | Complex-level | In vivo | Semi-quantitative | High |

### Validation Strategy

**Key Points**

- No single assay is definitive; robust interaction claims typically require confirmation by at least two orthogonal methods (e.g., Y2H plus co-IP)
- Reciprocal tagging (swapping which partner carries the bait vs. prey tag, or which fluorophore) controls for tag-induced artifacts
- Testing interaction-deficient point mutants (if the interface is known or predicted) provides functional confirmation beyond simple co-occurrence

### Related Topics

- Reporter genes and protein tagging systems
- Mass spectrometry-based proteomics
- Structural biology methods for interface mapping (X-ray crystallography, cryo-EM)
- Signal transduction pathway mapping
- Protein complex purification strategies
- CRISPR-based endogenous tagging for near-native interaction studies
- Fluorescence microscopy and live-cell imaging techniques