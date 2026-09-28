## Peroxisomes

### Overview

Peroxisomes are single-membrane-bound organelles found in nearly all eukaryotic cells, ranging from roughly 0.1 to 1 µm in diameter. Unlike mitochondria and plastids, peroxisomes contain no DNA or ribosomes of their own and do not arise through endosymbiosis; instead, they proliferate by growth and fission of pre-existing peroxisomes and can also form de novo from the endoplasmic reticulum. They are defined functionally by their oxidative metabolism: they consume molecular oxygen to oxidize substrates, generating and then detoxifying hydrogen peroxide ($H_2O_2$) — the property that gave the organelle its name.

### Structure

**Key Points**

- Bounded by a single phospholipid bilayer membrane (unlike the double membrane of mitochondria and plastids)
- Granular, moderately electron-dense matrix containing the organelle's full complement of enzymes
- Many peroxisomes contain a **crystalline core (nucleoid)**, especially visible in liver and kidney cells, composed of densely packed urate oxidase protein in some mammals
- No internal membrane subcompartments (unlike mitochondrial cristae or chloroplast thylakoids)
- Size, number, and enzyme content vary substantially by cell type and are dynamically regulated in response to metabolic and environmental cues (a process termed **peroxisome proliferation**)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 360" font-family="Arial, sans-serif">
<text x="300" y="24" text-anchor="middle" font-size="16" font-weight="bold">Peroxisome Structure (svg_diagram)</text>

<circle cx="300" cy="200" r="140" fill="#fff3e0" stroke="#e65100" stroke-width="4" />
<text x="300" y="70" font-size="12" fill="#e65100" text-anchor="middle">Single limiting membrane</text>
<line x1="300" y1="75" x2="300" y2="62" stroke="#e65100" stroke-width="1" />

<rect x="255" y="160" width="90" height="80" fill="#ffb74d" stroke="#e65100" stroke-width="2" transform="rotate(20 300 200)" />
<text x="300" y="330" font-size="12" text-anchor="middle" fill="#bf360c">Crystalline core (urate oxidase)</text>
<line x1="300" y1="320" x2="300" y2="250" stroke="#bf360c" stroke-width="1" />

<circle cx="220" cy="150" r="5" fill="#fb8c00" />
<circle cx="380" cy="140" r="5" fill="#fb8c00" />
<circle cx="200" cy="260" r="5" fill="#fb8c00" />
<circle cx="390" cy="250" r="5" fill="#fb8c00" />
<circle cx="230" cy="290" r="5" fill="#fb8c00" />
<circle cx="370" cy="290" r="5" fill="#fb8c00" />
<text x="120" y="150" font-size="11" fill="#e65100">Catalase,</text>
<text x="120" y="164" font-size="11" fill="#e65100">oxidases</text>

<rect x="150" y="195" width="20" height="10" fill="#6a1b9a" />
<text x="95" y="205" font-size="10" fill="#6a1b9a">PEX5</text>
<text x="95" y="217" font-size="10" fill="#6a1b9a">receptor</text>
</svg>

### Core Enzymatic Functions

**Key Points**

- Peroxisomes contain over 50 known enzymes, unified by two general classes of reaction: oxidases that produce $H_2O_2$, and catalase that decomposes it
- **Oxidases**: use molecular $O_2$ as an electron acceptor, transferring hydrogen from a substrate to produce $H_2O_2$ directly

$$RH_2 + O_2 \xrightarrow{\text{oxidase}} R + H_2O_2$$

- **Catalase**: the hallmark peroxisomal enzyme; decomposes $H_2O_2$ either by:
  - **Catalatic reaction**: $2H_2O_2 \rightarrow 2H_2O + O_2$
  - **Peroxidatic reaction**: $H_2O_2 + R'H_2 \rightarrow R' + 2H_2O$, oxidizing toxic substrates such as phenols, formic acid, formaldehyde, and alcohols (physiologically relevant in liver and kidney cells for detoxifying ingested toxins, including a fraction of ethanol metabolism)
- This tight coupling of $H_2O_2$-generating and $H_2O_2$-degrading enzymes within a single compartment protects the rest of the cell from oxidative damage that free peroxide would otherwise cause

### Fatty Acid Beta-Oxidation

**Key Points**

- Peroxisomes (alongside mitochondria in animal cells) perform **beta-oxidation** of fatty acids, shortening the acyl chain two carbons at a time
- In mammalian cells, peroxisomal beta-oxidation specializes in:
  - **Very-long-chain fatty acids (VLCFAs)**, generally >C22, which cannot be efficiently processed by mitochondria
  - **Branched-chain fatty acids** (e.g., phytanic acid, derived from dietary chlorophyll metabolism)
  - **Bile acid intermediates** (side-chain shortening of cholesterol-derived precursors)
  - **Dicarboxylic acids** produced by ω-oxidation
- In plant cells, essentially **all** fatty acid beta-oxidation occurs in peroxisomes (specifically glyoxysomes, see below), not mitochondria
- The first oxidation step in peroxisomal beta-oxidation is catalyzed by **acyl-CoA oxidase**, which transfers electrons directly to $O_2$ to produce $H_2O_2$ — mechanistically distinct from the mitochondrial pathway's first step (acyl-CoA dehydrogenase), which instead feeds electrons into the electron transport chain via FAD and ETF
- [Inference] This distinction is often cited as the reason peroxisomal beta-oxidation, unlike the mitochondrial pathway, does not directly conserve the energy from the first oxidation step as ATP; the electron energy is instead dissipated as $H_2O_2$-linked heat rather than being captured in the respiratory chain

```mermaid
flowchart TD
    A[Long-chain fatty acyl-CoA] --> B[Acyl-CoA oxidase<br/>produces H2O2]
    B --> C[Enoyl-CoA hydratase]
    C --> D[3-hydroxyacyl-CoA dehydrogenase]
    D --> E[3-ketoacyl-CoA thiolase]
    E --> F[Acetyl-CoA + shortened acyl-CoA]
    F -->|Repeats until chain short enough| G[Exported to mitochondria<br/>for full oxidation via TCA cycle]
```

### Glyoxysomes and the Glyoxylate Cycle

**Key Points**

- **Glyoxysomes** are a specialized peroxisome subtype found in the lipid-storing tissues of germinating oilseed plant seeds (e.g., castor bean, cucumber)
- House the **glyoxylate cycle**, a variant of the citric acid cycle that bypasses the two decarboxylation steps (via isocitrate lyase and malate synthase), allowing net conversion of acetyl-CoA (derived from stored triacylglycerols via beta-oxidation) into four-carbon compounds
- This enables germinating seedlings to convert stored fat reserves into sugars (via gluconeogenesis) before photosynthesis becomes active, fueling early seedling growth
- Functionally links three organelles: fatty acids are broken down to acetyl-CoA in the glyoxysome, glyoxylate cycle intermediates are exported to the mitochondrion for further processing, and the resulting oxaloacetate feeds cytosolic gluconeogenesis

### Photorespiration and Peroxisomes in Plants (Leaf Peroxisomes)

**Key Points**

- **Leaf peroxisomes** are a distinct developmental peroxisome subtype central to the **photorespiratory (C2) pathway**, which salvages carbon lost when Rubisco's oxygenase activity produces 2-phosphoglycolate in the chloroplast
- The pathway is distributed across three organelles:
  1. **Chloroplast**: Rubisco oxygenation produces phosphoglycolate → dephosphorylated to glycolate
  2. **Peroxisome**: glycolate oxidase converts glycolate to glyoxylate, producing $H_2O_2$ (degraded by catalase); glyoxylate is transaminated to glycine
  3. **Mitochondrion**: two glycine molecules are converted to one serine, releasing $CO_2$ and $NH_3$
  4. Serine returns to the peroxisome, is converted to glycerate, and re-enters the chloroplast to regenerate RuBP
- Photorespiration is metabolically costly (net loss of fixed carbon and ATP) but is unavoidable given Rubisco's imperfect substrate discrimination between $CO_2$ and $O_2$

```mermaid
flowchart LR
    subgraph Chloroplast
        A[RuBP + O2 via Rubisco] --> B[2-Phosphoglycolate]
        B --> C[Glycolate]
    end
    subgraph Peroxisome
        C --> D[Glyoxylate<br/>+H2O2, degraded by catalase]
        D --> E[Glycine]
        H[Serine] --> I[Glycerate]
    end
    subgraph Mitochondrion
        E --> F[2 Glycine -> 1 Serine<br/>+CO2 +NH3]
        F --> H
    end
    I --> Chloroplast
```

### Peroxisomal Protein Import

**Key Points**

- Peroxisomal matrix proteins are synthesized on free cytosolic ribosomes (like mitochondrial and plastid nuclear-encoded proteins) and imported post-translationally, but via a fundamentally different mechanism: **fully folded, even oligomeric, proteins can be imported** — unlike the unfolded-chain import required by mitochondria and chloroplasts
- Targeting relies on short C-terminal or N-terminal signal sequences:
  - **PTS1 (Peroxisomal Targeting Signal 1)**: a C-terminal tripeptide, canonically -SKL (Ser-Lys-Leu) or close variants; the most common targeting signal
  - **PTS2**: an N-terminal nonapeptide, less common
- **PEX5** is the cytosolic receptor that recognizes PTS1-tagged proteins, escorts them to the peroxisomal membrane, and — unusually — is thought to insert into the membrane and cycle back to the cytosol after cargo delivery (the "extended shuttle" mechanism), rather than being consumed or degraded with each import cycle
- **PEX7** serves the analogous receptor role for PTS2-tagged proteins
- The broader **PEX gene family** (peroxins) encodes the full membrane biogenesis and import machinery; mutations in specific PEX genes cause peroxisome biogenesis disorders in humans

### Peroxisome Biogenesis

**Key Points**

- Two established biogenesis routes, not mutually exclusive:
  - **Growth and division**: pre-existing peroxisomes import new membrane and matrix proteins, elongate, and divide via fission, mediated by dynamin-related proteins (DRP1/DLP1) and the membrane-shaping protein PEX11
  - **De novo formation**: peroxisomal membrane proteins can be synthesized and inserted into the ER, bud off as pre-peroxisomal vesicles, and mature by fusion and acquisition of matrix proteins — meaning peroxisomes are not always strictly semi-autonomous in origin the way mitochondria are
- [Unverified] The relative physiological contribution of de novo ER-derived biogenesis versus growth-and-division in normal (non-regenerating) mammalian cells is still an area of active investigation and may vary by cell type

### Peroxisomal Disorders in Humans

**Key Points**

- **Zellweger spectrum disorders**: caused by mutations in PEX genes (most commonly PEX1) that disrupt peroxisome biogenesis, resulting in cells with few or no functional peroxisomes; matrix proteins are mistargeted to the cytosol and degraded
- **X-linked adrenoleukodystrophy (X-ALD)**: caused by mutation in the ABCD1 gene, encoding a peroxisomal membrane transporter for very-long-chain fatty acids; VLCFAs accumulate because they cannot enter the peroxisome for beta-oxidation, causing progressive neurological and adrenal damage
- These disorders illustrate the organelle's non-redundant metabolic roles: functions like VLCFA and branched-chain fatty acid oxidation, bile acid synthesis, and plasmalogen (ether phospholipid) synthesis cannot be substituted by mitochondria

### Peroxisome–Organelle Contact Sites

**Key Points**

- Peroxisomes form membrane contact sites with the ER, mitochondria, and lipid droplets, enabling direct lipid exchange and metabolic channeling without vesicular transport
- Peroxisome–mitochondria contacts are particularly relevant to fatty acid metabolism, allowing coordinated handoff of beta-oxidation intermediates and shared regulation of reactive oxygen species homeostasis
- [Speculation] The full molecular tethering machinery at peroxisome–mitochondria contact sites in mammalian cells is not as completely characterized as ER–mitochondria contacts, and specific tether identities remain a subject of ongoing research

### Related Topics

- Mitochondrial beta-oxidation and the carnitine shuttle
- Reactive oxygen species (ROS) signaling and antioxidant systems
- Chloroplasts and the Calvin-Benson cycle (upstream of photorespiration)
- Endoplasmic reticulum: protein and lipid biogenesis
- Peroxisome biogenesis disorders and PEX gene function
- Plasmalogen and ether lipid biosynthesis
- Glyoxylate cycle and seedling gluconeogenesis
- Protein targeting signal sequences across organelles (comparative import mechanisms)