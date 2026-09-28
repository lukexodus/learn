## Chloroplasts and Other Plastids

### Overview

Plastids are double-membrane-bound organelles found in plant cells, algae, and some protists, derived from a cyanobacterial endosymbiont that was engulfed by a eukaryotic host cell roughly 1.5 billion years ago (primary endosymbiosis). All plastids share a common developmental origin from a precursor organelle called the **proplastid**, which differentiates into specialized forms depending on tissue type, light exposure, and developmental signals. Chloroplasts are the most metabolically prominent plastid type, responsible for photosynthesis, but the plastid family also includes chromoplasts, leucoplasts, amyloplasts, elaioplasts, and etioplasts.

### Endosymbiotic Origin

**Key Points**

- Plastids arose from a single primary endosymbiotic event in which a heterotrophic eukaryote engulfed a photosynthetic cyanobacterium
- Evidence: plastids retain their own circular DNA genome, 70S ribosomes (prokaryotic-type, distinct from cytosolic 80S ribosomes), and divide by binary fission independent of the host cell cycle
- Secondary and tertiary endosymbiosis (engulfment of a eukaryotic alga by another eukaryote) explains plastids in groups like euglenids, dinoflagellates, and diatoms, which possess three or four bounding membranes instead of two
- Over evolutionary time, most of the ancestral cyanobacterial genome was either lost or transferred to the host nuclear genome (endosymbiotic gene transfer), leaving modern plastid genomes small (~120–160 kb in land plants) and encoding only a fraction of plastid proteins

```mermaid
flowchart LR
    A[Free-living cyanobacterium] -->|Engulfed by heterotrophic eukaryote| B[Primary endosymbiont]
    B -->|Gene transfer to host nucleus| C[Reduced plastid genome]
    C --> D[Chloroplast in Archaeplastida:<br/>Glaucophytes, Red algae, Green algae, Land plants]
    D -->|Secondary endosymbiosis:<br/>eukaryote engulfs a red or green alga| E[Complex plastid,<br/>3-4 membranes<br/>e.g. diatoms, dinoflagellates, euglenids]
```

### Chloroplast Structure

**Key Points**

- **Outer membrane**: permeable to small molecules and ions via porins; not selectively permeable
- **Inner membrane**: selectively permeable, contains transporter proteins (e.g., the triose phosphate/phosphate translocator); encloses the **stroma**
- **Intermembrane space**: narrow region between outer and inner membranes
- **Stroma**: aqueous matrix containing the Calvin-Benson cycle enzymes, plastid DNA (usually multiple copies, nucleoid-associated), 70S ribosomes, starch grains, and plastoglobuli (lipid droplets)
- **Thylakoids**: a third internal membrane system, flattened sac-like structures suspended in the stroma, forming the site of the light-dependent reactions
  - **Grana** (singular: granum): stacks of disc-shaped thylakoids resembling coin stacks
  - **Stroma lamellae**: unstacked thylakoid membranes connecting grana stacks, enabling lateral diffusion of mobile electron carriers (plastoquinone) and proteins between grana
  - **Thylakoid lumen**: the internal aqueous space of the thylakoid, which becomes acidified during photosynthesis, driving ATP synthase

$$\text{Membrane count (primary plastid)}: 2 \quad \text{Membrane count (secondary plastid)}: 3\text{–}4$$

Diagram of chloroplast ultrastructure:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" font-family="Arial, sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Chloroplast Ultrastructure (svg_diagram)</text>

<ellipse cx="320" cy="230" rx="290" ry="170" fill="#eaf7ea" stroke="#2e7d32" stroke-width="4" />

<ellipse cx="320" cy="230" rx="275" ry="157" fill="#f3fbf3" stroke="#66bb6a" stroke-width="2.5" />

<text x="330" y="70" font-size="12" fill="`#2e7d32`">Outer membrane</text>

<line x1="325" y1="72" x2="270" y2="90" stroke="`#2e7d32`" stroke-width="1" />

<text x="380" y="95" font-size="12" fill="`#66bb6a`">Inner membrane</text>

<line x1="378" y1="97" x2="330" y2="108" stroke="`#66bb6a`" stroke-width="1" />



<text x="500" y="140" font-size="13" fill="`#1b5e20`" font-weight="bold">Stroma</text>


<g id="granum1">
<ellipse cx="180" cy="180" rx="38" ry="10" fill="#2e7d32" />
<ellipse cx="180" cy="195" rx="38" ry="10" fill="#388e3c" />
<ellipse cx="180" cy="210" rx="38" ry="10" fill="#2e7d32" />
<ellipse cx="180" cy="225" rx="38" ry="10" fill="#388e3c" />
</g>
<g id="granum2">
<ellipse cx="300" cy="150" rx="38" ry="10" fill="#2e7d32" />
<ellipse cx="300" cy="165" rx="38" ry="10" fill="#388e3c" />
<ellipse cx="300" cy="180" rx="38" ry="10" fill="#2e7d32" />
</g>
<g id="granum3">
<ellipse cx="260" cy="280" rx="38" ry="10" fill="#2e7d32" />
<ellipse cx="260" cy="295" rx="38" ry="10" fill="#388e3c" />
<ellipse cx="260" cy="310" rx="38" ry="10" fill="#2e7d32" />
<ellipse cx="260" cy="325" rx="38" ry="10" fill="#388e3c" />
</g>
<g id="granum4">
<ellipse cx="400" cy="300" rx="38" ry="10" fill="#2e7d32" />
<ellipse cx="400" cy="315" rx="38" ry="10" fill="#388e3c" />
</g>

<path d="M 218 195 Q 260 170 300 165" stroke="#81c784" stroke-width="4" fill="none" />
<path d="M 300 175 Q 280 230 260 290" stroke="#81c784" stroke-width="4" fill="none" />
<path d="M 298 320 Q 350 320 400 308" stroke="#81c784" stroke-width="4" fill="none" />
<path d="M 218 210 Q 240 250 260 300" stroke="#81c784" stroke-width="4" fill="none" />

<ellipse cx="450" cy="200" rx="22" ry="14" fill="#fff59d" stroke="#f9a825" stroke-width="1.5" />
<text x="450" y="225" font-size="10" text-anchor="middle" fill="#f57f17">Starch grain</text>

<circle cx="150" cy="290" r="9" fill="#ffcc80" stroke="#ef6c00" stroke-width="1.5" />
<text x="150" y="312" font-size="10" text-anchor="middle" fill="#ef6c00">Plastoglobulus</text>

<circle cx="480" cy="290" r="6" fill="none" stroke="#6a1b9a" stroke-width="2" />
<circle cx="490" cy="282" r="6" fill="none" stroke="#6a1b9a" stroke-width="2" />
<text x="485" y="315" font-size="10" text-anchor="middle" fill="#6a1b9a">Plastid DNA</text>


<text x="120" y="165" font-size="12" fill="`#1b5e20`">Granum</text>

<text x="330" y="230" font-size="12" fill="`#4caf50`">Stroma lamella</text>

<text x="120" y="395" font-size="11" fill="#555">Grana = stacked thylakoids; stroma lamellae link grana laterally; thylakoid lumen (interior of each disc) acidifies during light reactions.</text>

</svg>

### The Plastid Genome (Plastome)

**Key Points**

- Land plant plastomes are typically circular, ~120–160 kb, and organized with two inverted repeat (IR) regions separating a large single-copy (LSC) and small single-copy (SSC) region
- Encode roughly 100–120 genes, including:
  - rRNAs (16S, 23S, 4.5S/5S) and a full set of tRNAs for plastid translation
  - Subunits of photosystem I and II, the cytochrome b6f complex, and ATP synthase
  - Some subunits of Rubisco (specifically the large subunit, *rbcL*; the small subunit, *rbcS*, is nuclear-encoded)
  - RNA polymerase subunits and ribosomal proteins
- Plastid gene expression uses a mix of a plastid-encoded RNA polymerase (PEP, bacterial-type) and a nuclear-encoded RNA polymerase (NEP, phage-type), reflecting the organelle's hybrid regulatory ancestry
- Most plastid proteins (estimated at >95% in flowering plants) are actually nuclear-encoded, synthesized on cytosolic ribosomes, and imported post-translationally — a direct consequence of endosymbiotic gene transfer

### Protein Import: The TOC-TIC System

**Key Points**

- Nuclear-encoded plastid proteins carry an N-terminal **transit peptide** that targets them to the plastid
- Import occurs through two translocon complexes:
  - **TOC** (Translocon at the Outer envelope membrane of Chloroplasts): receptor GTPases (Toc34, Toc159) recognize the transit peptide; Toc75 forms the outer membrane channel
  - **TIC** (Translocon at the Inner envelope membrane of Chloroplasts): forms the inner membrane channel, works with stromal chaperones (Hsp93/ClpC, Hsp70) to pull the polypeptide through
- The transit peptide is cleaved by a stromal processing peptidase (SPP) after import
- Proteins destined for the thylakoid have an additional targeting sequence and use one of four further pathways: the Sec pathway, the Tat (twin-arginine translocation) pathway, the SRP (signal recognition particle) pathway, or spontaneous insertion

```mermaid
flowchart TD
    A[Nuclear gene encoding<br/>plastid protein] --> B[mRNA exported to cytosol]
    B --> C[Translated on free cytosolic ribosome<br/>with N-terminal transit peptide]
    C --> D{TOC complex<br/>outer membrane}
    D --> E{TIC complex<br/>inner membrane}
    E --> F[Stromal processing peptidase<br/>cleaves transit peptide]
    F --> G[Mature protein folds<br/>in stroma]
    G -->|If thylakoid-destined| H[Sec / Tat / SRP pathway<br/>targets thylakoid membrane or lumen]
```

### Photosynthesis: Light-Dependent Reactions

**Key Points**

- Occur across the thylakoid membrane, involving four major protein complexes: Photosystem II (PSII), the cytochrome b6f complex, Photosystem I (PSI), and ATP synthase
- **Photosystem II** (in grana): uses light energy to strip electrons from water via the oxygen-evolving complex (a Mn4CaO5 cluster), releasing $O_2$ and protons into the thylakoid lumen
- Electrons pass through **plastoquinone (PQ)**, the **cytochrome b6f complex**, and **plastocyanin (PC)** to **Photosystem I**, which re-energizes them with a second photon absorption event
- Electrons ultimately reduce **NADP⁺ to NADPH** via ferredoxin-NADP⁺ reductase (FNR)
- The proton gradient generated across the thylakoid membrane (from water oxidation, plastoquinone's Q-cycle, and NADPH formation) drives **ATP synthase (CF0-CF1)** to produce ATP via chemiosmosis
- **Cyclic electron flow** around PSI can supplement ATP production without net NADPH generation, balancing the ATP:NADPH ratio needed downstream

$$\text{Net light reaction: } 2\text{H}_2\text{O} + 2\text{NADP}^+ + 3\text{ADP} + 3\text{P}_i \xrightarrow{\text{light}} \text{O}_2 + 2\text{NADPH} + 2\text{H}^+ + 3\text{ATP}$$

### Photosynthesis: The Calvin-Benson Cycle (Light-Independent Reactions)

**Key Points**

- Occurs in the stroma; consumes the ATP and NADPH generated by the light reactions to fix atmospheric $CO_2$ into organic carbon
- Three phases:
  1. **Carbon fixation**: Rubisco (ribulose-1,5-bisphosphate carboxylase/oxygenase) catalyzes addition of $CO_2$ to ribulose-1,5-bisphosphate (RuBP), forming two molecules of 3-phosphoglycerate (3-PGA)
  2. **Reduction**: 3-PGA is phosphorylated (using ATP) and reduced (using NADPH) to glyceraldehyde-3-phosphate (G3P)
  3. **Regeneration**: most G3P is recycled (using ATP) to regenerate RuBP; a fraction exits the cycle to build sucrose (cytosol) or starch (stroma)
- Rubisco is notoriously inefficient: it also catalyzes a competing oxygenation reaction with $O_2$ instead of $CO_2$, producing 2-phosphoglycolate, which must be salvaged through **photorespiration** — a costly pathway spanning the chloroplast, peroxisome, and mitochondrion
- Net stoichiometry to produce one G3P requires 3 turns of the cycle, fixing 3 $CO_2$, consuming 9 ATP and 6 NADPH

$$3\text{CO}_2 + 9\text{ATP} + 6\text{NADPH} \rightarrow \text{G3P} + 9\text{ADP} + 8\text{P}_i + 6\text{NADP}^+$$

**Example**

C4 and CAM plants evolved biochemical and/or spatial workarounds to Rubisco's oxygenase activity:

- **C4 photosynthesis** (e.g., maize, sugarcane): $CO_2$ is first fixed by PEP carboxylase (no oxygenase activity) into a 4-carbon acid in mesophyll cells, which shuttles to bundle-sheath cells to release concentrated $CO_2$ for Rubisco, suppressing photorespiration
- **CAM (Crassulacean Acid Metabolism)** (e.g., cacti, succulents): temporally separates $CO_2$ fixation (at night, stomata open) from the Calvin cycle (during the day, stomata closed), conserving water in arid environments

### Chloroplast Division

**Key Points**

- Chloroplasts multiply by binary fission, independent of but coordinated with the host cell cycle
- A **plastid-dividing (PD) ring** — comprising a stromal FtsZ ring (bacterial cell-division homolog), a plastid-dividing ring in the intermembrane space, and a cytosolic dynamin-related protein (DRP5B/ARC5) ring — constricts at the division site
- FtsZ proteins (FtsZ1, FtsZ2) are nuclear-encoded but structurally homologous to bacterial FtsZ, underscoring the organelle's bacterial ancestry
- Division site placement is regulated by Min system homologs (MinD, MinE) that prevent division at the plastid poles, analogous to bacterial cell division site selection

### Plastid Differentiation and Types

**Key Points**

- All plastid types derive from **proplastids** found in meristematic (undifferentiated) cells; differentiation is developmentally regulated and often interconvertible

| Plastid type | Primary function | Pigment/storage content | Typical tissue |
| --- | --- | --- | --- |
| **Chloroplast** | Photosynthesis | Chlorophyll a/b, carotenoids | Leaf mesophyll, green stems |
| **Chromoplast** | Pigmentation (pollinator/seed dispersal attraction) | Carotenoids (no chlorophyll) | Ripe fruit, flower petals, roots (e.g., carrot) |
| **Leucoplast** | Non-pigmented storage (umbrella term) | Varies | Roots, tubers, seeds |
| **Amyloplast** | Starch storage; also gravity sensing (statolith) | Starch grains | Potato tubers, root cap cells |
| **Elaioplast** | Lipid storage | Oil/lipid droplets | Some seeds, tapetum cells |
| **Proteinoplast (aleuroplast)** | Protein storage | Protein bodies | Seeds (e.g., legumes) |
| **Etioplast** | Chlorophyll precursor storage in darkness | Prolamellar body, protochlorophyllide | Dark-grown (etiolated) seedlings |
| **Gerontoplast** | Chlorophyll breakdown during senescence | Degrading thylakoids | Senescing leaves |

**Example**

Chromoplast development in ripening tomato fruit: chloroplasts convert to chromoplasts as chlorophyll is degraded and thylakoid membranes are dismantled, while carotenoid biosynthesis (particularly lycopene) is upregulated, and the plastid ultrastructure reorganizes into carotenoid-sequestering crystalline or globular structures — this is the biochemical basis of the green-to-red color transition.

Etioplast-to-chloroplast transition on light exposure: the **prolamellar body** (a paracrystalline lattice storing protochlorophyllide) reorganizes into thylakoid membranes within hours, as protochlorophyllide oxidoreductase (POR) converts protochlorophyllide to chlorophyllide upon light activation, followed by chlorophyll synthase action to form mature chlorophyll a.

```mermaid
flowchart TD
    P[Proplastid<br/>meristematic cells] -->|Light + photosynthetic tissue| C[Chloroplast]
    P -->|Darkness| ET[Etioplast<br/>prolamellar body]
    ET -->|Light exposure| C
    C -->|Fruit ripening / flower development| CH[Chromoplast]
    P -->|Starch-storing tissue| AM[Amyloplast]
    P -->|Lipid-storing tissue| EL[Elaioplast]
    P -->|Protein-storing tissue| PR[Proteinoplast]
    C -->|Leaf senescence| G[Gerontoplast]
```

### Amyloplasts and Gravitropism

**Key Points**

- Amyloplasts in root cap columella cells function as **statoliths**: dense, starch-filled plastids that sediment under gravity within specialized statocyte cells
- Sedimentation is believed to trigger asymmetric auxin transport (via PIN protein relocalization), producing the differential growth response underlying root gravitropism (the "starch-statolith hypothesis")
- [Inference] The precise mechanotransduction pathway linking statolith sedimentation to PIN protein repositioning remains an active area of research and is not fully resolved

### Other Plastid Functions Beyond Photosynthesis

**Key Points**

- Chloroplasts and other plastids are biosynthetic hubs, not solely photosynthetic organelles:
  - **Fatty acid synthesis**: essentially all de novo fatty acid synthesis in plants occurs in the plastid stroma (via a dissociated Type II FAS system), not the cytosol
  - **Amino acid synthesis**: synthesis of aromatic amino acids (via the shikimate pathway) and several others occurs in plastids
  - **Isoprenoid/terpenoid synthesis**: the plastid-localized MEP (methylerythritol phosphate) pathway produces precursors for carotenoids, chlorophyll phytol tails, gibberellins, and abscisic acid
  - **Nitrogen and sulfur assimilation**: nitrite reductase and sulfate reduction enzymes are plastid-localized
  - **Starch synthesis and storage**: transient starch accumulates in chloroplast stroma during the day and is degraded at night to sustain metabolism
- Plastids also serve as **retrograde signaling hubs**, sending stress and developmental signals (e.g., via tetrapyrrole intermediates, reactive oxygen species, or the metabolite MEcPP) back to the nucleus to modulate nuclear gene expression

### Photosynthetic Pigments

**Key Points**

- **Chlorophyll a**: primary photosynthetic pigment, directly participates in charge separation at reaction centers; absorbs strongly in blue (~430 nm) and red (~662 nm), reflecting green
- **Chlorophyll b**: accessory pigment in the light-harvesting complexes, broadens the absorption spectrum, transfers energy to chlorophyll a
- **Carotenoids** (carotenes and xanthophylls): accessory light-harvesting pigments and critical for photoprotection, quenching excess excitation energy and reactive oxygen species (e.g., via the xanthophyll cycle: violaxanthin ↔ zeaxanthin interconversion under high light)
- Both chlorophylls share a porphyrin ring with a central $Mg^{2+}$ ion and a hydrophobic phytol tail anchoring them in the thylakoid membrane

### Common Techniques for Studying Chloroplasts

**Key Points**

- **Chlorophyll fluorescence (PAM fluorometry)**: measures photosystem II quantum efficiency and photosynthetic performance non-invasively
- **Density gradient centrifugation (Percoll)**: isolates intact chloroplasts from homogenized plant tissue for biochemical assays
- **Transient transformation / stable transformation with fluorescent transit peptides (e.g., GFP fused to a transit peptide)**: visualizes plastid protein import and plastid morphology in vivo
- **Chloroplast transformation (biolistic delivery)**: enables direct engineering of the plastid genome, exploited biotechnologically because plastid genomes are typically maternally inherited (limiting transgene spread via pollen) and support high transgene copy number due to polyploidy of the plastome
- [Unverified] Specific transformation efficiencies and protocols vary substantially by species and are best confirmed against current primary literature for the organism in question

### Related Topics

- Mitochondria and the electron transport chain (comparative endosymbiotic organelle)
- The endomembrane system and vesicular trafficking
- Peroxisomes and photorespiration
- Plant cell wall structure and biogenesis
- C3 vs. C4 vs. CAM photosynthetic anatomy (Kranz anatomy)
- Retrograde signaling and nuclear-organellar gene co-regulation
- Cyanobacterial photosynthesis and the evolution of oxygenic photosynthesis
- Photosystem structural biology (PSII oxygen-evolving complex, PSI-LHCI supercomplex)