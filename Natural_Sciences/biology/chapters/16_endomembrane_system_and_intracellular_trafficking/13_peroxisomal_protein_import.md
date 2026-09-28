## Peroxisomal Protein Import

### Overview

Peroxisomes are single-membrane-bound organelles that, unlike mitochondria and chloroplasts, contain no genome of their own — every peroxisomal protein (matrix and membrane) is nuclear-encoded, synthesized on free cytosolic ribosomes, and imported post-translationally. Peroxisomal import is mechanistically distinct from other organelle import systems in one striking respect: fully folded, and even oligomeric, proteins can be translocated across the peroxisomal membrane, a property not shared by the mitochondrial or ER import systems (with the partial exception of the Tat pathway in chloroplasts/bacteria).

### Peroxisomal Targeting Signals (PTS)

**Key Points**

Two principal targeting signals direct matrix proteins to peroxisomes, recognized by two distinct cytosolic receptors:

- **PTS1**: a C-terminal tripeptide, canonically **-Ser-Lys-Leu (SKL)** or close variants (conforming to the consensus $[SAC]$-$[KRH]$-$[LM]$-COOH), present on the extreme C-terminus of the majority of peroxisomal matrix proteins. Recognized by the receptor **Pex5**.
- **PTS2**: an N-terminal, cleavable nonapeptide with the consensus $(R/K)(L/V/I)-X_5-(H/Q)-(L/A)$, found on a smaller subset of matrix proteins (e.g., thiolase in some organisms). Recognized by the receptor **Pex7**.

Both signals function as targeting information rather than being processed the way ER signal peptides are (PTS1 is not cleaved; PTS2 is cleaved after import in many organisms).

### The Peroxin (PEX) Import Machinery

**Cycle of PTS1-mediated import**

1. **Cytosolic cargo recognition**: Pex5 binds the PTS1 signal of a fully folded (and potentially oligomeric) cargo protein in the cytosol.
2. **Docking at the peroxisomal membrane**: the Pex5-cargo complex docks at the peroxisomal membrane via the docking complex, comprising **Pex13** and **Pex14**.
3. **Translocation**: Pex5 itself inserts into the membrane and forms a transient, dynamic pore (rather than a static channel like TOM40 or Sec61) sufficient to accommodate the folded cargo — the precise structural nature of this transient pore remains an active area of study.
4. **Cargo release**: cargo is released into the peroxisomal matrix.
5. **Pex5 ubiquitination and recycling**: Pex5, now largely embedded in the membrane, is mono-ubiquitinated on a conserved cysteine residue by the RING-finger peroxin complex (**Pex2, Pex10, Pex12**), and this ubiquitin tag is the signal for extraction back to the cytosol.
6. **ATP-dependent extraction**: the AAA-ATPase complex **Pex1-Pex6** (anchored to the membrane by **Pex15** in yeast, or **PEX26** in mammals) uses ATP hydrolysis to extract ubiquitinated Pex5 from the membrane back into the cytosol, where a deubiquitinating enzyme removes the ubiquitin tag, regenerating Pex5 for another import cycle.

This receptor-recycling logic is conceptually analogous to the MPR cycle in lysosomal targeting, though the underlying mechanics (folded-protein transit, ubiquitin-tagged receptor extraction) are unique to peroxisomes.

**PTS2-mediated import**

Pex7 recognizes the PTS2 signal but, in many organisms, requires accessory proteins (e.g., Pex18/Pex21 in yeast, or a long isoform of Pex5 in mammals) to dock and translocate cargo, converging on the same Pex13/Pex14 docking complex and Pex2/10/12-Pex1/6 export machinery downstream.

### Peroxisomal Import Pathway Diagram

```mermaid
flowchart TD
    A["Cytosolic ribosome: fully folded/oligomeric protein synthesized"] --> B["Pex5 binds PTS1 (C-terminal SKL) OR Pex7 binds PTS2 (N-terminal nonapeptide)"]
    B --> C["Docking complex: Pex13 + Pex14 at peroxisomal membrane"]
    C --> D["Receptor inserts into membrane; transient translocation pore forms"]
    D --> E["Folded cargo released into peroxisomal matrix"]
    E --> F["Pex2/Pex10/Pex12 (RING peroxins) mono-ubiquitinate Pex5"]
    F --> G["Pex1-Pex6 AAA-ATPase (with Pex15/PEX26) extracts Pex5 (ATP-dependent)"]
    G --> H["Deubiquitination regenerates free cytosolic Pex5"]
    H --> B
```

### Import of Folded and Oligomeric Proteins

**Example**

A frequently cited demonstration of this unusual capability involves experimentally attaching a PTS1 signal to gold nanoparticles or to pre-folded, chemically cross-linked reporter proteins (e.g., folded GFP fused with an SKL tag) and showing efficient import into peroxisomes — providing strong evidence that the peroxisomal translocon does not require substrate unfolding, in contrast to the extended, linear threading required by TOM/TIM and Sec61 translocons.

Additionally, some peroxisomal enzymes are imported as **pre-assembled hetero-oligomers**: a subunit lacking its own PTS can be "piggybacked" into the peroxisome in complex with a partner subunit that does carry a PTS1 or PTS2 signal — a process sometimes described as "piggyback import."

### Peroxisomal Membrane Protein (PMP) Targeting

Membrane proteins use a separate pathway distinct from matrix protein import:

- PMPs carry an **mPTS (membrane peroxisomal targeting signal)**, generally a positively charged, non-cleaved sequence often distinct from PTS1/PTS2.
- The cytosolic chaperone-receptor **Pex19** binds newly synthesized PMPs in the cytosol, functioning analogously to a farnesylated chaperone/escort protein.
- The Pex19-PMP complex docks at the peroxisomal membrane via **Pex3**, which mediates insertion of the PMP into the lipid bilayer.
- This Pex3/Pex19-dependent pathway is also implicated in de novo peroxisome biogenesis, discussed below.

### Peroxisome Biogenesis: Growth and Division vs. De Novo Formation

**Key Points**

Two non-mutually-exclusive models describe how peroxisomes arise in cells:

1. **Growth and division**: pre-existing peroxisomes import new matrix and membrane proteins, grow, and divide via fission — mediated by dynamin-related GTPases (e.g., **DRP1/DLP1**, recruited via membrane adaptors **Fis1** and **Pex11**), analogous mechanistically to mitochondrial fission machinery.
2. **De novo biogenesis from the ER**: a subpopulation of PMPs, including Pex3 and Pex16, are believed to first insert into the ER membrane, from which pre-peroxisomal vesicles bud off and subsequently mature into import-competent peroxisomes by acquiring additional PEX proteins and matrix protein import capacity.

[Inference] The relative quantitative contribution of ER-derived de novo biogenesis versus growth-and-division in maintaining steady-state peroxisome populations in normal (non-regenerating) mammalian cells is still debated in the literature, though both pathways are well documented to occur.

### Comparative Note: Peroxisomal vs. Other Organellar Import Systems

| Feature | Peroxisome | Mitochondria (matrix) | ER (co-translational) |
| --- | --- | --- | --- |
| Folding state of cargo at import | Folded/oligomeric | Unfolded, linear | Unfolded, linear (co-translational) |
| Targeting signal | PTS1 (C-term SKL) / PTS2 (N-term) | N-terminal presequence | N-terminal signal sequence |
| Receptor | Pex5 / Pex7 | Tom20/22/70 | SRP / SRP receptor |
| Energy source | ATP (Pex1-Pex6 extraction) | ATP + membrane potential | GTP (SRP cycle) + ATP (BiP) |
| Receptor fate | Ubiquitinated, recycled to cytosol | N/A (receptors are stationary) | SRP/receptor recycle; translocon stays |
| Genome present in organelle | No | Yes | N/A (continuous with nuclear envelope) |

### Disease Relevance

**Example**

**Zellweger spectrum disorders** (a group of peroxisome biogenesis disorders) result from mutations in various *PEX* genes (most commonly *PEX1*, encoding one of the AAA-ATPase subunits required for Pex5 recycling). Loss of functional peroxisomal import causes:

- Accumulation of very-long-chain fatty acids (VLCFAs) and branched-chain fatty acids normally degraded by peroxisomal β-oxidation.
- Deficient synthesis of plasmalogens (peroxisome-dependent ether phospholipids important in myelin).
- Severe neurological, hepatic, and craniofacial abnormalities, with the most severe forms (classic Zellweger syndrome) typically fatal in infancy.

This class of disease illustrates, in parallel with I-cell disease for lysosomes, how a defect in a receptor-recycling step of an organellar import pathway can produce a "whole-organelle" loss-of-function phenotype rather than a single-enzyme deficiency.

### Schematic: Pex5 Shuttling Cycle (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Pex5 Receptor Shuttling Cycle (svg_diagram)</text>
<rect x="40" y="60" width="620" height="16" fill="#fde68a" stroke="#92400e" />
<text x="350" y="72" font-size="10" text-anchor="middle" fill="#78350f">Peroxisomal Membrane</text>
<circle cx="120" cy="110" r="10" fill="#0ea5e9" />
<text x="120" y="135" font-size="10" text-anchor="middle" fill="#0369a1">Folded cargo</text>
<text x="120" y="148" font-size="10" text-anchor="middle" fill="#0369a1">+ Pex5 (cytosol)</text>
<path d="M150 110 L 260 90" stroke="#374151" stroke-width="2" marker-end="url(#arrow4)" />
<text x="205" y="85" font-size="9" text-anchor="middle">bind PTS1</text>
<rect x="260" y="75" width="90" height="16" fill="#fbbf24" stroke="#92400e" />
<text x="305" y="87" font-size="9" text-anchor="middle" fill="#78350f">Pex13/Pex14 dock</text>
<path d="M350 83 L 420 83" stroke="#374151" stroke-width="2" marker-end="url(#arrow4)" />
<circle cx="450" cy="83" r="12" fill="#f97316" />
<text x="450" y="105" font-size="9" text-anchor="middle" fill="#9a3412">Cargo released</text>
<text x="450" y="117" font-size="9" text-anchor="middle" fill="#9a3412">into matrix</text>
<rect x="500" y="130" width="150" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="575" y="150" font-size="9" text-anchor="middle" fill="#7f1d1d">Pex2/10/12 (RING):</text>
<text x="575" y="163" font-size="9" text-anchor="middle" fill="#7f1d1d">ubiquitinate Pex5</text>
<text x="575" y="176" font-size="9" text-anchor="middle" fill="#7f1d1d">on membrane</text>
<path d="M500 160 L 380 160" stroke="#374151" stroke-width="2" marker-end="url(#arrow4)" />
<rect x="260" y="130" width="120" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="320" y="150" font-size="9" text-anchor="middle" fill="#14532d">Pex1-Pex6</text>
<text x="320" y="163" font-size="9" text-anchor="middle" fill="#14532d">AAA-ATPase</text>
<text x="320" y="176" font-size="9" text-anchor="middle" fill="#14532d">extracts Pex5 (ATP)</text>
<path d="M260 155 L 150 130" stroke="#374151" stroke-width="2" marker-end="url(#arrow4)" />
<text x="200" y="200" font-size="9" text-anchor="middle">Deubiquitination → free Pex5 recycled to cytosol</text>
</svg>

### Related Topics

- Peroxisomal metabolic functions (β-oxidation of VLCFAs, plasmalogen synthesis, ROS detoxification)
- Peroxisome biogenesis disorders and the PEX gene family in detail
- Mitochondrial fission machinery (DRP1) as a comparative model
- ER-to-peroxisome vesicular trafficking
- Ubiquitin-mediated receptor recycling as a general trafficking motif (compare MPR, Pex5)
- Pexophagy (selective autophagic turnover of peroxisomes)
- Protein import into mitochondria and chloroplasts (comparative import logic)
- AAA-ATPase family structure and mechanism (Pex1-Pex6 as a case study)