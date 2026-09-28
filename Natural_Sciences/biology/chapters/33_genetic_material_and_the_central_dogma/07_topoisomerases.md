## Topoisomerases

### Overview

Topoisomerases are enzymes that regulate the topological state of DNA — specifically its supercoiling, catenation (interlinking), and knotting — by introducing transient breaks in the phosphodiester backbone. Because the DNA double helix is a closed or effectively closed topological system (due to its length and packaging), processes like replication, transcription, and recombination generate mechanical strain that these enzymes must resolve.

**Key Points**

- Topoisomerases change the linking number ($Lk$) of DNA without altering its nucleotide sequence
- They act by transiently cleaving one or both strands, passing DNA through the break, and resealing it
- Classified into two major types based on the number of strands cleaved per catalytic cycle
- Essential for replication, transcription, chromosome segregation, and recombination
- Key antibiotic and chemotherapy drug targets

### The Problem of DNA Topology

DNA topology is described using three interrelated parameters:

$$Lk = Tw + Wr$$

Where:

- $Lk$ (Linking number) — the number of times one strand crosses the other in a closed system; an integer, topologically invariant unless a strand is broken
- $Tw$ (Twist) — the number of helical turns of the duplex
- $Wr$ (Writhe) — the coiling of the helix axis in three-dimensional space (supercoiling)

When DNA is unwound locally — as during replication fork progression or transcription bubble formation — $Tw$ decreases locally, which must be compensated by an increase in $Wr$ (positive supercoiling ahead of the fork) or resolved by changing $Lk$ itself, which requires strand breakage. This is formalized in the "twin supercoiled domain" model of transcription, where positive supercoils accumulate ahead of RNA polymerase and negative supercoils accumulate behind it.

Topoisomerases are the only enzymes capable of altering $Lk$, since this requires transient covalent bond breakage in the sugar-phosphate backbone.

### Classification

#### Type I Topoisomerases

Type I enzymes cleave **one strand** of the DNA duplex, allowing controlled rotation or strand passage through the break, then reseal it. They change $Lk$ in steps of **1** per catalytic cycle and do not require ATP (with some subfamily exceptions).

**Subtypes:**

| Subtype | Mechanism | Examples | ATP Requirement |
| --- | --- | --- | --- |
| Type IA | Cleaves one strand, passes the intact complementary strand through the break via an "enzyme-bridging" mechanism; forms a 5′-phosphotyrosine intermediate | Bacterial Topo I, Topo III; eukaryotic Topo IIIα/β | No |
| Type IB | Nicks one strand, allows free rotation of the duplex around the intact strand (swivel mechanism); forms a 3′-phosphotyrosine intermediate | Eukaryotic Topo I, viral Topo (vaccinia) | No |
| Type IC | Structurally distinct from IA/IB; found in some thermophilic archaea/bacteria | Topo V | No |

Type IA enzymes typically relax **negative** supercoils only (require a single-stranded region to bind) and are essential for resolving replication and recombination intermediates (decatenation, in cooperation with Type II enzymes). Type IB enzymes (eukaryotic Topo I) can relax **both positive and negative** supercoils via the free-rotation swivel mechanism and are critical for relieving torsional stress during transcription.

#### Type II Topoisomerases

Type II enzymes cleave **both strands** of one duplex (forming a double-strand break) and pass a second, intact duplex segment through this break, then reseal it. They change $Lk$ in steps of **2** and require **ATP hydrolysis** for the strand-passage and enzyme turnover cycle.

**Subtypes:**

| Subtype | Mechanism | Examples | Notes |
| --- | --- | --- | --- |
| Type IIA | Homodimeric/heterotetrameric; forms 5′-phosphotyrosine bonds on both strands; ATP-dependent gate mechanism | Bacterial DNA gyrase, Topo IV; eukaryotic Topo IIα/IIβ | Can introduce negative supercoils (gyrase) or only relax supercoils/decatenate (Topo IV, eukaryotic Topo II) |
| Type IIB | Structurally distinct clade, found in archaea and some eukaryotes | Topo VI | Involved in meiotic recombination in some organisms (Spo11 is a Topo VI-like relative) |

**DNA Gyrase** is unique among Type II enzymes in that it can introduce **negative supercoils** into DNA using energy from ATP hydrolysis, rather than merely relaxing existing supercoils. This is essential in bacteria for maintaining the negative superhelical density required for replication initiation and efficient transcription.

### Catalytic Mechanism (General)

1. **Binding**: The enzyme binds duplex DNA at a site of torsional strain
2. **Cleavage**: A tyrosine residue in the active site performs a nucleophilic attack on the phosphodiester backbone, forming a transient covalent enzyme-DNA phosphotyrosine intermediate (this "traps" the energy of the broken phosphodiester bond, so no external energy input is needed for religation)
3. **Strand passage**: The enzyme creates a gate through which either the complementary strand (Type I) or a separate duplex segment (Type II) is passed
4. **Religation**: The 5′-OH (or 3′-OH, depending on subtype) attacks the phosphotyrosine bond, resealing the backbone and releasing the enzyme
5. **Release**: The enzyme dissociates or proceeds to another catalytic cycle

For Type IIA enzymes, the ATPase domains (GyrB/ParE-like subunits) dimerize upon ATP binding, closing a clamp that drives strand passage; ATP hydrolysis and $P_i$ release reset the enzyme for another cycle.

### Mermaid Diagram: Type II Topoisomerase Catalytic Cycle

```mermaid
flowchart TD
    A[Enzyme binds G-segment DNA] --> B[T-segment duplex captured]
    B --> C[ATP binds - N-gate closes]
    C --> D[Tyrosine-mediated double-strand cleavage of G-segment]
    D --> E[T-segment passed through break - DNA gate]
    E --> F[G-segment religated]
    F --> G[ATP hydrolyzed, Pi released]
    G --> H[C-gate opens - T-segment released]
    H --> I[Enzyme resets for next cycle]
```

### Biological Roles

#### Replication

- Ahead of the replication fork, positive supercoiling accumulates as the helicase unwinds parental DNA
- **DNA gyrase** (bacteria) or **Topo I/Topo II** (eukaryotes) relieve this positive supercoiling to allow fork progression
- Behind converging forks or at the terminus, **precatenanes** (interlinked daughter duplexes) form and must be resolved by **Topo IV** (bacteria) or **Topo IIα** (eukaryotes) before chromosome segregation

#### Transcription

- Per the twin-domain model, positive supercoils ahead of RNA polymerase and negative supercoils behind it must both be relieved
- Eukaryotic **Topo I** is the primary enzyme relieving transcription-associated torsional stress
- Failure to resolve this stress contributes to **R-loop** formation (RNA-DNA hybrids), genomic instability, and transcription-replication conflicts

#### Chromosome Segregation

- **Topo II** (eukaryotic) is required to decatenate sister chromatids after replication; without it, chromosomes cannot separate during anaphase
- Concentrated at centromeres and functions as a structural component of the mitotic chromosome scaffold in addition to its catalytic role

### Clinical and Pharmacological Relevance

**Antibacterial agents** — Fluoroquinolones (ciprofloxacin, levofloxacin) target bacterial **DNA gyrase** and **Topo IV**, trapping the covalent cleavage complex and converting the enzyme into a DNA-damaging agent ("topoisomerase poison" mechanism), leading to bactericidal double-strand breaks.

**Anticancer agents**:

- **Topo I inhibitors**: Camptothecin derivatives (irinotecan, topotecan) stabilize the Topo I-DNA cleavage complex, preventing religation and causing replication-fork collision-induced double-strand breaks
- **Topo II inhibitors/poisons**: Etoposide and doxorubicin stabilize the Topo II cleavage complex; doxorubicin additionally intercalates DNA

[Inference] The selective toxicity of these drugs toward rapidly dividing cells (bacterial or cancerous) arises largely because high replication/transcription rates increase the frequency of enzyme-DNA cleavage complex formation, increasing the probability of drug-stabilized lethal breaks.

### Worked Example: Supercoiling Calculation

A relaxed circular DNA plasmid has $N = 4{,}200$ base pairs, with a helical repeat of 10.5 bp/turn.

**Relaxed linking number:**

$$Lk_0 = \frac{N}{10.5} = \frac{4200}{10.5} = 400$$

If gyrase introduces $\Delta Lk = -12$ (12 negative supercoils):

$$Lk = Lk_0 + \Delta Lk = 400 - 12 = 388$$

**Superhelical density:**

$$\sigma = \frac{\Delta Lk}{Lk_0} = \frac{-12}{400} = -0.03$$

This value ($\sigma \approx -0.03$ to $-0.07$) is typical of the physiological negative supercoiling density maintained in bacterial chromosomes, which facilitates strand separation for replication and transcription initiation.

### Comparison Table: Type I vs Type II Topoisomerases

| Feature | Type I | Type II |
| --- | --- | --- |
| Strands cleaved per cycle | 1 | 2 |
| Change in $Lk$ per cycle | ±1 | ±2 |
| ATP required | No (exceptions: reverse gyrase) | Yes |
| Mechanism | Strand rotation/passage (swivel or enzyme-bridging) | Strand-passage via duplex gate |
| Can introduce negative supercoils | No | Yes (gyrase only) |
| Representative human enzyme | Topo I, Topo IIIα/β | Topo IIα, Topo IIβ |
| Representative bacterial enzyme | Topo I, Topo III | Gyrase, Topo IV |
| Drug target example | Camptothecin | Fluoroquinolones, etoposide |

### SVG Illustration: Strand Passage Mechanisms (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Topoisomerase Strand Passage (svg_diagram)</text>


<text x="170" y="52" text-anchor="middle" font-size="14" font-weight="bold" fill="`#2b6cb0`">Type I: Single-Strand Passage</text>

<path d="M100,80 Q170,110 100,140 Q30,170 100,200" stroke="`#2b6cb0`" stroke-width="3" fill="none" />

<path d="M240,80 Q170,110 240,140 Q310,170 240,200" stroke="`#63b3ed`" stroke-width="3" fill="none" />

<circle cx="170" cy="140" r="10" fill="`#e53e3e`" />

<text x="170" y="144" text-anchor="middle" font-size="9" fill="white">cut</text>

<text x="170" y="230" text-anchor="middle" font-size="11" fill="#333">One strand cleaved;</text>

<text x="170" y="245" text-anchor="middle" font-size="11" fill="#333">complementary strand passes through</text>

<text x="170" y="260" text-anchor="middle" font-size="11" fill="#333">ΔLk = ±1, no ATP</text>



<text x="550" y="52" text-anchor="middle" font-size="14" font-weight="bold" fill="`#2f855a`">Type II: Duplex Passage</text>

<path d="M480,80 Q550,110 480,140 Q410,170 480,200" stroke="`#2f855a`" stroke-width="4" fill="none" />

<path d="M480,80 Q550,105 480,135 Q410,165 480,195" stroke="`#2f855a`" stroke-width="4" fill="none" opacity="0.6" />

<path d="M620,60 L620,220" stroke="`#805ad5`" stroke-width="4" fill="none" />

<path d="M615,60 L615,220" stroke="`#b794f4`" stroke-width="4" fill="none" opacity="0.6" />

<rect x="460" y="125" width="40" height="30" fill="`#e53e3e`" rx="4" />

<text x="480" y="144" text-anchor="middle" font-size="9" fill="white">gate</text>

<text x="550" y="230" text-anchor="middle" font-size="11" fill="#333">Both strands (G-segment) cleaved;</text>

<text x="550" y="245" text-anchor="middle" font-size="11" fill="#333">intact duplex (T-segment) passes through</text>

<text x="550" y="260" text-anchor="middle" font-size="11" fill="#333">ΔLk = ±2, ATP-dependent</text>

<line x1="360" y1="60" x2="360" y2="280" stroke="#cbd5e0" stroke-width="1" stroke-dasharray="4,4" />
</svg>

### Common Misconceptions

- **Misconception**: Topoisomerases "unwind" DNA like helicases. **Correction**: Helicases separate the two strands of a duplex by breaking hydrogen bonds; topoisomerases alter the topological linking number by breaking and resealing the covalent phosphodiester backbone. They do not permanently separate strands.
- **Misconception**: All topoisomerases relax supercoiling. **Correction**: Gyrase actively introduces negative supercoiling, consuming ATP to do so — the opposite of relaxation.
- **Misconception**: Topoisomerase-DNA cleavage complexes are inherently dangerous. **Correction**: They are normal, transient catalytic intermediates; they only become cytotoxic when abnormally stabilized (e.g., by topoisomerase-poison drugs) and converted into persistent double-strand breaks.

**Related Topics**

- DNA replication fork architecture and helicase function
- Twin supercoiled-domain model of transcription
- Chromosome condensation and mitotic scaffold proteins (condensin, cohesin)
- Mechanisms of fluoroquinolone and camptothecin resistance
- R-loops and transcription-replication conflict
- Meiotic recombination and Spo11-mediated double-strand breaks