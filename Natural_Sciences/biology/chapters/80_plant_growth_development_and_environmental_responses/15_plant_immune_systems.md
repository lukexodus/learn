## Plant Immune Systems


### Overview

Plants possess no circulating immune cells or antibody-based adaptive immunity; instead, every plant cell is presumed capable of mounting a defense response, relying on innate, cell-autonomous recognition combined with systemic signaling to coordinate whole-organism protection. The plant immune system is conceptually organized around two receptor classes operating at different subcellular locations and detecting different classes of molecular signals: cell-surface pattern recognition receptors (PRRs) and intracellular NLR (nucleotide-binding leucine-rich repeat) receptors. This architecture is formally described by the **zig-zag model** of plant immunity.

### Layer 1: PAMP-Triggered Immunity (PTI)

**Pattern Recognition Receptors**

PRRs are plasma membrane-localized receptor kinases (RLKs) or receptor-like proteins (RLPs) that detect **pathogen-associated molecular patterns (PAMPs)** — conserved microbial molecules essential to pathogen fitness and therefore evolutionarily difficult to eliminate — as well as **damage-associated molecular patterns (DAMPs)**, endogenous signals released from damaged host tissue (e.g., cell wall fragments, extracellular ATP).

| PRR | Ligand | Ligand Source |
| --- | --- | --- |
| FLS2 | flg22 (22-amino-acid flagellin epitope) | Bacterial flagellin |
| EFR | elf18 (EF-Tu-derived peptide) | Bacterial elongation factor Tu |
| CERK1 | Chitin oligomers | Fungal cell walls |
| PEPR1/PEPR2 | AtPep peptides | Endogenous DAMP (damaged plant tissue) |

**Signaling Cascade**

Ligand binding triggers PRR heterodimerization with co-receptor kinases (notably **BAK1/SERK3**), initiating a rapid signaling sequence:

$$\text{PAMP Binding} \rightarrow \text{PRR-BAK1 Complex Formation} \rightarrow \text{Ca}^{2+}\text{ Influx} \rightarrow \text{RBOH-Mediated ROS Burst} \rightarrow \text{MAPK Cascade} \rightarrow \text{Transcriptional Reprogramming}$$

**Key Points**

- The apoplastic ROS burst (via RBOHD, a plasma membrane NADPH oxidase) occurs within minutes and serves dual roles as a direct antimicrobial agent and a signaling molecule.
- Downstream outputs include callose deposition at the cell wall, stomatal closure (restricting bacterial entry), and transcriptional activation of defense genes — collectively producing broad-spectrum but relatively weak, transient protection.
- PTI is often sufficient alone to halt non-adapted pathogens, a phenomenon termed **non-host resistance**.

### Layer 2: Effector-Triggered Susceptibility and Immunity

**Effector Delivery**

Adapted pathogens deploy **effector proteins** to suppress PTI signaling, delivered via the Type III secretion system (Gram-negative bacteria), haustoria (biotrophic/hemibiotrophic fungi and oomycetes), or other specialized structures. Successful effector action results in **effector-triggered susceptibility (ETS)**.

**NLR Receptors and Effector Recognition**

Intracellular **NLR proteins** (formerly termed R proteins) detect effectors through two principal mechanisms:

1. **Direct recognition** — the NLR physically binds the effector (comparatively rare in characterized systems).
2. **Guard/decoy model** — the NLR monitors a host protein (or a non-functional decoy mimicking that host protein) that is the effector's actual virulence target; effector-induced modification of the guarded protein is what triggers NLR activation, rather than direct effector contact.

NLR structural domains typically include an N-terminal signaling domain — either a **coiled-coil (CC)** domain or a **Toll/interleukin-1 receptor (TIR)** domain, defining the CNL and TNL subclasses respectively — a central **NB-ARC** nucleotide-binding domain regulating activation state, and a C-terminal **leucine-rich repeat (LRR)** domain mediating ligand/partner recognition specificity.

**Key Points**

- TNL-type NLRs signal partly through generation of small-molecule nucleotide second messengers via their TIR domain's NADase activity, converging on the lipase-like signaling protein **EDS1** and its partner **PAD4**.
- CNL-type NLRs often function as "sensor-helper" pairs, where a sensor NLR detects the effector and a helper NLR (frequently of the **ZAR1** or **NRC** families) executes downstream signaling, in some characterized cases by oligomerizing into a membrane-perforating "resistosome" structure.
- [Unverified] The universality of resistosome pore formation as the terminal ETI-execution mechanism across all characterized NLR pairs is still an active area of structural biology research and should not be generalized to every NLR without pathosystem-specific confirmation.

### Effector-Triggered Immunity (ETI) Outputs

NLR activation triggers a signaling response that is qualitatively similar to PTI (ROS burst, Ca²⁺ influx, MAPK activation, transcriptional reprogramming) but substantially amplified in magnitude and duration, and frequently culminates in the **hypersensitive response (HR)**:

$$\text{NLR Activation} \rightarrow \text{Amplified PTI-like Signaling} \rightarrow \text{Localized Programmed Cell Death (HR)} \rightarrow \text{Pathogen Containment}$$

HR is a rapid, genetically controlled form of localized cell death at the infection site, sharing regulatory features with mammalian apoptosis (though mechanistically distinct) and is effective specifically against biotrophic and hemibiotrophic pathogens that require living host tissue, while being counterproductive against necrotrophs.

### Gene-for-Gene Resistance

ETI is the molecular basis of Flor's classical **gene-for-gene hypothesis**: resistance requires a matching pair — a plant resistance (R) gene product (NLR) and the corresponding pathogen avirulence (Avr) effector gene product. Loss of either component (pathogen effector mutation/loss, or absence of the cognate NLR in the host) results in susceptibility, driving a continuous coevolutionary arms race between host recognition diversity and pathogen effector diversification.

### The Zig-Zag Model: Integrated View

```mermaid
flowchart TD
    A[Pathogen Contact] --> B[PAMP/DAMP Recognition by PRRs]
    B --> C[PTI: Broad, Weak Resistance]
    C --> D{Pathogen delivers effectors?}
    D -- No / Non-adapted pathogen --> E[Non-host Resistance via PTI alone]
    D -- Yes / Adapted pathogen --> F[Effectors suppress PTI signaling]
    F --> G[Effector-Triggered Susceptibility ETS]
    G --> H{Cognate NLR present in host?}
    H -- No --> I[Disease Develops]
    H -- Yes, direct or guard/decoy recognition --> J[NLR Activation]
    J --> K[ETI: Amplified, Effector-Specific Resistance]
    K --> L[Hypersensitive Response]
    L --> M[Pathogen Growth Halted at Infection Site]
    M --> N[Systemic Acquired Resistance Established]
```

### Systemic Immunity: From Local Response to Whole-Plant Protection

**Systemic Acquired Resistance (SAR)**

Following a localized HR event, uninfected distal tissues develop long-lasting, broad-spectrum resistance:

- **Salicylic acid (SA)**, synthesized via the isochorismate pathway (ICS1/EDS5-dependent), accumulates both at the infection site and systemically.
- Mobile signals — including **methyl salicylate**, **azelaic acid**, **glycerol-3-phosphate derivatives**, and **pipecolic acid**/N-hydroxypipecolic acid — are transported through the phloem to prime distal tissue.
- SA accumulation shifts cytosolic redox state, driving monomerization of the oligomeric transcriptional coactivator **NPR1**, enabling its nuclear translocation and activation of **pathogenesis-related (PR) genes** (e.g., PR1, a widely used SAR molecular marker).

**Induced Systemic Resistance (ISR)**

Triggered by colonization with beneficial rhizosphere microbes (PGPR, mycorrhizal fungi) rather than pathogenic infection; signals predominantly through **jasmonic acid/ethylene** rather than SA, and typically manifests as **priming** — a sensitized state enabling faster, stronger defense activation upon a subsequent genuine attack, rather than direct constitutive PR gene upregulation.

### Hormonal Crosstalk and Pathogen Lifestyle

| Pathogen Lifestyle | Primary Defense Hormone | HR Utility |
| --- | --- | --- |
| Biotrophic (requires living host tissue) | Salicylic acid | Highly effective |
| Necrotrophic (kills host tissue to feed) | Jasmonic acid / ethylene | Counterproductive (feeds pathogen) |
| Hemibiotrophic (biotrophic phase → necrotrophic phase) | Shifts from SA to JA/ET over infection course | Effective only during biotrophic phase |

SA and JA signaling pathways exhibit well-documented mutual antagonism. This creates an exploitable vulnerability: certain pathogens secrete effectors that artificially activate JA signaling to suppress the more effective SA-mediated response — the bacterial phytotoxin **coronatine** (produced by *Pseudomonas syringae*), a structural and functional mimic of JA-isoleucine, is a well-characterized example, acting through the same COI1 receptor as endogenous jasmonate.

### Autoimmunity and Regulatory Costs

**Key Points**

- NLR-mediated ETI is costly and potentially self-destructive if misactivated in the absence of genuine pathogen threat, producing autoimmune-like phenotypes (spontaneous cell death, stunted growth).
- NLR gene expression, protein stability, and activation thresholds are consequently under tight multi-layered regulation, including intramolecular autoinhibition (maintained by ADP-bound NB-ARC domains in the resting state) and transcriptional/post-translational control.
- Hybrid incompatibility in some interspecific plant crosses arises from mismatched NLR-guardee pairs inherited from different parental lineages, triggering unintended autoimmune-like HR — a phenomenon of both evolutionary and plant breeding significance.

### Comparison: PTI vs. ETI

| Feature | PTI | ETI |
| --- | --- | --- |
| Receptor location | Plasma membrane (PRRs) | Cytoplasm (NLRs) |
| Ligand type | Conserved PAMPs/DAMPs | Pathogen-specific effectors (direct or via guardee) |
| Response magnitude | Weak, broad-spectrum | Strong, effector-specific |
| Response speed | Rapid onset, often transient | Slower onset, more sustained |
| Typical outcome | Basal resistance; sufficient against non-adapted pathogens | Hypersensitive response; effective against adapted biotrophs/hemibiotrophs |
| Evolutionary dynamic | Targets conserved, hard-to-lose molecules | Coevolutionary arms race with rapidly evolving effectors |

### Related Topics

- Guard/decoy model of NLR effector recognition
- Resistosome structural biology (ZAR1, NRC helper NLR networks)
- Salicylic acid biosynthesis (isochorismate pathway) and NPR1 redox regulation
- Jasmonic acid-salicylic acid signaling antagonism
- Hypersensitive response execution and programmed cell death pathways
- Pathogenesis-related (PR) protein families
- Autoimmunity and NLR-guardee incompatibility in interspecific hybrids
- Non-host resistance versus race-specific resistance