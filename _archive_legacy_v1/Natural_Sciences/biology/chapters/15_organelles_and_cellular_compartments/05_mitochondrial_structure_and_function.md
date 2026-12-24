## Mitochondrial Structure and Function


### Overview

Mitochondria are double-membrane-bound organelles that serve as the primary site of ATP production via oxidative phosphorylation in most eukaryotic cells. Beyond energy generation, they participate in calcium homeostasis, apoptotic signaling, biosynthetic pathways, and retain their own genome — a legacy of their endosymbiotic origin.

### Endosymbiotic Origin

**Key Points**

- Mitochondria are believed to have originated from an alphaproteobacterial endosymbiont engulfed by an ancestral host cell approximately 1.5–2 billion years ago. [Inference: exact timing and the identity of the host lineage remain subjects of ongoing phylogenetic research]
- Supporting evidence includes: a circular mitochondrial genome resembling bacterial chromosomes, double-membrane structure (inner membrane proposed to derive from the original bacterial plasma membrane, outer from host phagocytic membrane), 70S-type ribosomes distinct from cytoplasmic 80S ribosomes, and independent binary-fission-like division.

### Structural Compartments

**Outer Mitochondrial Membrane (OMM)**

- Smooth, relatively permeable membrane containing **porins** (VDAC — voltage-dependent anion channels) that allow free passage of ions and molecules up to ~5 kDa.
- Contains enzymes involved in lipid biosynthesis and fatty acid elongation.

**Intermembrane Space (IMS)**

- Narrow compartment between outer and inner membranes.
- Ion and small-molecule composition resembles cytosol due to OMM porosity.
- Contains cytochrome c (pre-apoptotic release), adenylate kinase, and creatine kinase.

**Inner Mitochondrial Membrane (IMM)**

- Highly impermeable to ions (including H⁺), critical for maintaining the proton gradient.
- Folded into **cristae** — invaginations that dramatically increase surface area for housing the electron transport chain (ETC) complexes and ATP synthase.
- Rich in **cardiolipin**, a unique phospholipid with four acyl chains that stabilizes membrane protein complexes, particularly ETC supercomplexes.
- Contains transport proteins (translocases) for metabolite exchange, e.g., the adenine nucleotide translocator (ANT) exchanging ADP/ATP.

**Matrix**

- Gel-like interior compartment containing:
  - Mitochondrial DNA (mtDNA) — typically circular, multiple copies per organelle
  - Mitochondrial ribosomes (70S-like) and tRNAs for in-organelle protein synthesis
  - Enzymes of the citric acid cycle (TCA/Krebs cycle)
  - Enzymes of fatty acid β-oxidation
  - Pyruvate dehydrogenase complex

### Diagram: Mitochondrial Structure Cross-Section (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" font-family="sans-serif">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle">Mitochondrial Structure Cross-Section (svg_diagram)</text>

<ellipse cx="350" cy="220" rx="300" ry="150" fill="#fff4e0" stroke="black" stroke-width="3" />
<text x="620" y="150" font-size="11">Outer membrane</text>

<ellipse cx="350" cy="220" rx="285" ry="138" fill="#ffffff" stroke="none" />

<ellipse cx="350" cy="220" rx="270" ry="128" fill="#ffe0cc" stroke="black" stroke-width="2.5" />
<text x="80" y="105" font-size="11">Inner membrane</text>

<path d="M 200 150 Q 250 130 300 150 Q 350 170 300 190 Q 250 210 200 190 Z" fill="#ffcfa0" stroke="black" stroke-width="1.5" />
<path d="M 380 130 Q 430 110 480 130 Q 530 150 480 170 Q 430 190 380 170 Z" fill="#ffcfa0" stroke="black" stroke-width="1.5" />
<path d="M 220 260 Q 270 240 320 260 Q 370 280 320 300 Q 270 320 220 300 Z" fill="#ffcfa0" stroke="black" stroke-width="1.5" />
<path d="M 400 270 Q 450 250 500 270 Q 550 290 500 310 Q 450 330 400 310 Z" fill="#ffcfa0" stroke="black" stroke-width="1.5" />
<text x="330" y="220" font-size="12" font-weight="bold" text-anchor="middle">Matrix</text>
<ellipse cx="300" cy="240" rx="18" ry="6" fill="none" stroke="#8b5a2b" stroke-width="1.5" />
<text x="300" y="255" font-size="8" text-anchor="middle" fill="#8b5a2b">mtDNA</text>


<text x="350" y="88" font-size="10" text-anchor="middle" font-style="italic">Intermembrane space</text>

<line x1="350" y1="92" x2="350" y2="98" stroke="black" stroke-width="1" />



<text x="480" y="105" font-size="10" text-anchor="middle" font-style="italic">Cristae (ETC + ATP synthase)</text>

<text x="350" y="380" font-size="10" text-anchor="middle" fill="gray">Cristae surface area maximizes electron transport chain and ATP synthase density</text>

</svg>

### Oxidative Phosphorylation Overview

**Electron Transport Chain (ETC) Complexes**

| Complex | Name | Function |
| --- | --- | --- |
| Complex I | NADH dehydrogenase | Oxidizes NADH, pumps 4 H⁺ |
| Complex II | Succinate dehydrogenase | Oxidizes FADH2 (also TCA enzyme); no H⁺ pumping |
| Complex III | Cytochrome bc1 complex | Transfers electrons to cytochrome c, pumps 4 H⁺ |
| Complex IV | Cytochrome c oxidase | Reduces O2 to H2O, pumps 2 H⁺ |
| Complex V | ATP synthase | Uses proton-motive force to synthesize ATP |

The ETC generates an electrochemical proton gradient (proton-motive force) across the IMM. ATP synthase harnesses this gradient via **chemiosmotic coupling** (Mitchell's chemiosmotic theory) to catalyze:

$$ADP + P_i \rightarrow ATP$$

**Example**

Complete oxidation of one glucose molecule via glycolysis, pyruvate oxidation, the TCA cycle, and oxidative phosphorylation yields a commonly cited theoretical maximum of approximately 30–32 ATP, though actual yield varies with the shuttle system used to transport cytosolic NADH electrons into the mitochondrion and with proton leak. [Inference: the frequently cited "36–38 ATP" figure from older textbooks has been revised downward in most modern biochemistry references to reflect more accurate P/O ratios]

### Mermaid Diagram: Electron Transport Chain Flow

```mermaid
flowchart LR
    A["NADH (matrix)"] --> B["Complex I"]
    C["FADH2 / Succinate"] --> D["Complex II"]
    B -->|"electrons via ubiquinone"| E["Complex III"]
    D -->|"electrons via ubiquinone"| E
    E -->|"electrons via cytochrome c"| F["Complex IV"]
    F --> G["O2 reduced to H2O"]
    B -.->|"H+ pumped to IMS"| H["Proton gradient"]
    E -.->|"H+ pumped to IMS"| H
    F -.->|"H+ pumped to IMS"| H
    H --> I["ATP synthase (Complex V)"]
    I --> J["ADP + Pi to ATP"]
```

### Mitochondrial Genome

- Human mtDNA: circular, double-stranded, ~16,569 base pairs, encoding 37 genes — 13 protein subunits of the ETC/ATP synthase complexes, 22 tRNAs, and 2 rRNAs.
- Nuclear-encoded genes account for the vast majority (~1,000–1,500 proteins) of the mitochondrial proteome; these are synthesized on cytosolic ribosomes and imported via the **TOM/TIM complex** system (Translocase of Outer/Inner Membrane).
- **Maternal inheritance**: mtDNA is predominantly inherited from the mother in most animals, as sperm mitochondria are typically eliminated post-fertilization. [Inference: exceptions and paternal leakage have been documented in some species and rare human cases, so "predominantly" reflects the general pattern rather than an absolute rule]

### Additional Functions Beyond ATP Synthesis

**Calcium Homeostasis**

Mitochondria buffer cytosolic Ca²⁺ via the mitochondrial calcium uniporter (MCU), influencing signaling and enzymatic activity of Ca²⁺-sensitive matrix dehydrogenases.

**Apoptosis (Intrinsic Pathway)**

Mitochondrial outer membrane permeabilization (MOMP), regulated by Bcl-2 family proteins, releases cytochrome c into the cytosol, where it forms the apoptosome with Apaf-1 and procaspase-9, activating the caspase cascade.

**Thermogenesis**

In brown adipose tissue, uncoupling protein 1 (UCP1) dissipates the proton gradient as heat rather than ATP, a process termed non-shivering thermogenesis.

**Reactive Oxygen Species (ROS)**

Electron leakage, primarily from Complexes I and III, generates superoxide as a byproduct, implicated in oxidative stress and cellular signaling.

### Mitochondrial Dynamics

- **Fusion**: mediated by mitofusins (MFN1, MFN2) on the OMM and OPA1 on the IMM; promotes mixing of mitochondrial content and can dilute damaged components.
- **Fission**: mediated by DRP1 (dynamin-related protein 1) recruited to the OMM; enables mitochondrial division, distribution during cell division, and segregation of damaged portions for mitophagy.
- **Mitophagy**: selective autophagic clearance of damaged mitochondria, notably via the PINK1/Parkin pathway.

### Clinical and Disease Relevance

- **Mitochondrial diseases**: caused by mutations in mtDNA or nuclear genes encoding mitochondrial proteins; often affect high-energy-demand tissues (muscle, neurons) — e.g., MELAS syndrome, Leber hereditary optic neuropathy (LHON).
- **Heteroplasmy**: the coexistence of mutant and wild-type mtDNA within a cell; disease severity often correlates with the proportion of mutant mtDNA exceeding a threshold level.
- Parkinson's disease pathogenesis involves PINK1/Parkin mitophagy pathway dysfunction in a subset of familial cases.

**Related Topics**

- Citric acid cycle (TCA cycle) enzymology and regulation
- Chemiosmotic theory and proton-motive force
- Beta-oxidation of fatty acids
- Apoptosis signaling pathways (intrinsic vs. extrinsic)
- Mitochondrial protein import machinery (TOM/TIM complexes)
- Endosymbiotic theory and organelle evolution