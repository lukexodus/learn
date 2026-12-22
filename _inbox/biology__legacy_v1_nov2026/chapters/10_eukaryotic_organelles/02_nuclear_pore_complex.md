## Nuclear Pore Complex


### Overview

The **nuclear pore complex (NPC)** is the large, cylindrical protein assembly that perforates the **nuclear envelope (NE)** of every eukaryotic cell. The NE is a double membrane composed of an outer nuclear membrane (ONM, continuous with the endoplasmic reticulum) and an inner nuclear membrane (INM, lined by the nuclear lamina). The two membranes enclose a lumen called the perinuclear space. At each pore the ONM and INM fuse into a highly curved **pore membrane**, and an NPC is anchored there. The NPC is the sole route for bulk exchange between nucleoplasm and cytoplasm. It lets small molecules diffuse freely, and it admits or expels macromolecules only when they are carried by specialized transport receptors.

Each NPC is built from multiple copies of roughly 30 distinct proteins called **nucleoporins (Nups)**. It has eightfold rotational symmetry and a total mass of about 110-125 MDa in vertebrates (about 50-60 MDa in budding yeast). It combines a rigid scaffold with a mesh of intrinsically disordered **FG-Nups** (rich in phenylalanine-glycine repeats) that forms a selective permeability barrier. Beyond transport, NPCs organize chromatin, support mRNA quality control, participate in mitosis, and respond to mechanical force. NPC dysfunction is linked to cancers, kidney disease, neurodegeneration, and viral pathogenesis.

**Key Points**

- The NPC has **eightfold rotational symmetry**, a **nucleocytoplasmic (approximate twofold) pseudo-symmetry**, and three coaxial rings: the cytoplasmic ring (CR), the inner ring (IR), and the nuclear ring (NR). Cytoplasmic filaments and a nuclear basket extend from the outer rings.
- Nups fall into three functional classes: **scaffold Nups** (structural rings), **FG-Nups** (permeability barrier and receptor docking), and **transmembrane Nups** (membrane anchoring).
- Passive diffusion falls off steeply for proteins above roughly 30-60 kDa (an effective diameter near 5 nm). Larger cargo requires **nuclear transport receptors (NTRs, karyopherins)** that bind FG repeats transiently.
- Directionality comes from a **Ran GTPase gradient**, not from the pore itself. Translocation through the pore does not directly consume nucleotide.
- NPC number (typically 2,000-5,000 in a mammalian nucleus), composition, and conformation (constricted or dilated) vary with cell type, cell cycle stage, and mechanical state.
- NPCs assemble by two routes: **post-mitotic assembly** on decondensing chromatin and **interphase assembly** by inside-out insertion into an intact envelope.
- Mutations in Nups cause human disease, and many viruses hijack or damage NPCs.

### Historical Context

| Period | Milestone |
| --- | --- |
| 1950 | Callan and Tomlin use electron microscopy of amphibian oocyte nuclear envelopes to reveal pores |
| 1960s | Gall describes octagonal symmetry of pores; pore "annuli" are recognized in many cell types |
| 1986-1987 | First vertebrate nucleoporin (p62, now Nup62) identified; O-GlcNAc glycosylation of Nups discovered |
| 1990s | FG repeats recognized as a shared motif; yeast NPC fractionated (Rout and Blobel); importins and the Ran cycle defined |
| 2000-2002 | Proteomic inventories of the yeast and vertebrate NPCs |
| 2004-2007 | First cryo-electron tomography (cryo-ET) maps of intact NPCs (Beck and colleagues) |
| 2010s | Subtomogram averaging, integrative modeling of the yeast NPC (Kim et al.), and in situ structures of the human NPC scaffold |
| 2019-2021 | In-cell cryo-ET shows NPCs are constricted in cells and dilate when tension is released (isolated envelopes, energy depletion experiments, osmotic stress) |
| 2021-2022 | AlphaFold-assisted integrative structures of the human and Xenopus NPC reach near-complete scaffold coverage |

### Structural Context: Where the NPC Sits

**Refresher: the nuclear envelope.** The NE consists of the ONM (studded with ribosomes and continuous with the rough ER), the INM (carrying specific membrane proteins that bind chromatin and lamins), and the perinuclear space between them (about 30-50 nm wide, continuous with the ER lumen). The **nuclear lamina**, a meshwork of lamin intermediate filaments, underlies the INM and positions NPCs and peripheral chromatin. The NE fuses at pore membranes, where NPCs are anchored. Because NPCs span both membranes, their scaffold must bridge a strongly curved membrane edge.

Nucleoporin names usually reflect their apparent molecular mass in kilodaltons (for example, Nup153 is about 153 kDa, Nup358 about 358 kDa). Yeast names follow the same convention but use different numbers (for example, Nup159 is the yeast counterpart of Nup214).

### Architecture

#### Dimensions and Symmetry

| Property | Approximate value (vertebrate unless noted) |
| --- | --- |
| Total mass | 110-125 MDa (yeast about 50-60 MDa) |
| Outer diameter of the scaffold | about 120 nm |
| Central channel diameter | about 40 nm in intact cells; about 55-60 nm in isolated envelopes (values depend on method and conditions) |
| Overall length along the transport axis (scaffold plus filaments and basket) | on the order of 100-200 nm |
| Symmetry | 8 spokes; most Nups occur in multiples of 8 copies |
| Number of distinct Nups | about 30 |
| Total protein subunits | roughly 500-1,000, depending on species and counting method |
| Copies per mammalian nucleus | about 2,000-5,000 |

**Example (sanity check on subunit count)**: If the NPC has about 120 MDa and roughly 1,000 subunits, the mean subunit mass is about 120 kDa, which is consistent with the sizes of most Nups (tens to a few hundred kDa).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 510" width="900" height="510" role="img" aria-label="Side view of a nuclear pore complex in the nuclear envelope">
<rect width="900" height="510" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Nuclear Pore Complex, Side View (svg_diagram)</text>
<text x="30" y="60" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#444444">CYTOPLASM</text>
<text x="30" y="300" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#444444">NUCLEOPLASM</text>
<path d="M30 170 L300 170 Q340 205 300 240 L30 240 Z" fill="#fff3c4" />
<path d="M480 170 L570 170 L570 240 L480 240 Q440 205 480 170 Z" fill="#fff3c4" />
<g fill="none" stroke="#2b5d9b" stroke-width="5" stroke-linecap="round">
<path d="M30 170 L300 170" />
<path d="M30 240 L300 240" />
<path d="M300 170 Q340 205 300 240" />
<path d="M480 170 L570 170" />
<path d="M480 240 L570 240" />
<path d="M480 170 Q440 205 480 240" />
</g>
<text x="30" y="163" font-family="Arial, sans-serif" font-size="12" fill="#111111">ONM</text>
<text x="30" y="209" font-family="Arial, sans-serif" font-size="12" fill="#111111">Perinuclear space</text>
<text x="30" y="258" font-family="Arial, sans-serif" font-size="12" fill="#111111">INM</text>
<rect x="270" y="180" width="18" height="50" fill="#b39ddb" />
<rect x="492" y="180" width="18" height="50" fill="#b39ddb" />
<rect x="292" y="140" width="60" height="26" fill="#7fb3d5" />
<rect x="428" y="140" width="60" height="26" fill="#7fb3d5" />
<rect x="292" y="244" width="60" height="26" fill="#7fb3d5" />
<rect x="428" y="244" width="60" height="26" fill="#7fb3d5" />
<rect x="322" y="175" width="40" height="60" fill="#f4a261" />
<rect x="418" y="175" width="40" height="60" fill="#f4a261" />
<g stroke="#d9534f" stroke-width="1.5" fill="none">
<path d="M366 188 q8 6 16 0 t16 0 t16 0" />
<path d="M366 202 q8 6 16 0 t16 0 t16 0" />
<path d="M366 216 q8 6 16 0 t16 0 t16 0" />
<path d="M366 230 q8 6 16 0 t16 0 t16 0" />
</g>
<g stroke="#2a9d8f" stroke-width="2" fill="none">
<line x1="300" y1="140" x2="288" y2="98" />
<line x1="325" y1="140" x2="325" y2="98" />
<line x1="455" y1="140" x2="455" y2="98" />
<line x1="480" y1="140" x2="494" y2="98" />
</g>
<g stroke="#2a9d8f" stroke-width="2" fill="none">
<line x1="300" y1="270" x2="360" y2="332" />
<line x1="340" y1="270" x2="372" y2="332" />
<line x1="480" y1="270" x2="420" y2="332" />
<line x1="440" y1="270" x2="408" y2="332" />
<line x1="360" y1="332" x2="420" y2="332" stroke-width="4" />
</g>
<line x1="390" y1="161" x2="390" y2="186" stroke="#555555" stroke-width="1" />
<g font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#ffffff">
<circle cx="272" cy="92" r="9" fill="#222222" /><text x="272" y="96">1</text>
<circle cx="276" cy="153" r="9" fill="#222222" /><text x="276" y="157">2</text>
<circle cx="342" cy="205" r="9" fill="#222222" /><text x="342" y="209">3</text>
<circle cx="276" cy="257" r="9" fill="#222222" /><text x="276" y="261">4</text>
<circle cx="390" cy="352" r="9" fill="#222222" /><text x="390" y="356">5</text>
<circle cx="390" cy="152" r="9" fill="#222222" /><text x="390" y="156">6</text>
<circle cx="252" cy="205" r="9" fill="#222222" /><text x="252" y="209">7</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<text x="30" y="400">1 Cytoplasmic filaments (Nup358, Nup214, Nup88, Gle1)</text>
<text x="30" y="420">2 Cytoplasmic ring: Y-complex scaffold</text>
<text x="30" y="440">3 Inner ring (Nup93, Nup155, Nup188, Nup205)</text>
<text x="30" y="460">4 Nuclear ring: Y-complex scaffold</text>
<text x="470" y="400">5 Nuclear basket (TPR, Nup153, Nup50)</text>
<text x="470" y="420">6 Central channel with FG-Nup meshwork (Nup62 complex)</text>
<text x="470" y="440">7 Lumenal ring (gp210) anchoring to the pore membrane</text>
<text x="30" y="492" fill="#555555" font-size="11">Schematic, not to scale. Membranes are continuous with the ER; ONM = outer nuclear membrane, INM = inner nuclear membrane.</text>
</g>
</svg>
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="Top view of a nuclear pore complex showing eightfold symmetry">
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Nuclear Pore Complex, Eightfold Symmetry from the Cytoplasmic Side (svg_diagram)</text>
<circle cx="210" cy="220" r="125" fill="#eaf3fb" stroke="#2b5d9b" stroke-width="3" />
<circle cx="210" cy="220" r="70" fill="none" stroke="#b39ddb" stroke-width="2" stroke-dasharray="6,4" />
<circle cx="210" cy="220" r="50" fill="#ffffff" stroke="#d9534f" stroke-width="2" />
<g stroke="#2b5d9b" stroke-width="2">
<line x1="260" y1="220" x2="335" y2="220" />
<line x1="245.4" y1="255.4" x2="298.4" y2="308.4" />
<line x1="210" y1="270" x2="210" y2="345" />
<line x1="174.6" y1="255.4" x2="121.6" y2="308.4" />
<line x1="160" y1="220" x2="85" y2="220" />
<line x1="174.6" y1="184.6" x2="121.6" y2="131.6" />
<line x1="210" y1="170" x2="210" y2="95" />
<line x1="245.4" y1="184.6" x2="298.4" y2="131.6" />
</g>
<g fill="#7fb3d5" stroke="#224477" stroke-width="1.5">
<circle cx="297.8" cy="256.4" r="10" />
<circle cx="246.4" cy="307.8" r="10" />
<circle cx="173.6" cy="307.8" r="10" />
<circle cx="122.2" cy="256.4" r="10" />
<circle cx="122.2" cy="183.6" r="10" />
<circle cx="173.6" cy="132.2" r="10" />
<circle cx="246.4" cy="132.2" r="10" />
<circle cx="297.8" cy="183.6" r="10" />
</g>
<text x="210" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Channel</text>
<text x="210" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(FG-Nups)</text>
<g stroke="#888888" stroke-width="1" fill="none">
<line x1="298.4" y1="131.6" x2="395" y2="106" />
<line x1="307.8" y1="183.6" x2="395" y2="166" />
<line x1="335" y1="220" x2="395" y2="221" />
<line x1="259.5" y1="269.5" x2="395" y2="262" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<text x="400" y="110">Scaffold outer boundary (about 120 nm)</text>
<text x="400" y="170">Y-complex pair in each spoke (outer ring)</text>
<text x="400" y="225">Boundary between adjacent spokes</text>
<text x="400" y="266">Inner ring (dashed): Nup93, Nup155, Nup188, Nup205</text>
<text x="30" y="395" fill="#555555" font-size="11">Schematic view along the transport axis; eight spokes related by 45-degree rotations. Details of ring composition vary among published models.</text>
</g>
</svg>

#### Composition by Subcomplex

The NPC is a hierarchy of stable subcomplexes, each present in multiple copies.

```mermaid
flowchart TD
    NPC["NPC: about 30 distinct Nups, mostly in multiples of 8 copies"] --> SC["Scaffold Nups: structural rings"]
    NPC --> FG["FG-Nups: disordered barrier and docking sites"]
    NPC --> TM["Transmembrane Nups: membrane anchoring"]
    SC --> Y["Y-complex: cytoplasmic and nuclear outer rings"]
    SC --> IR["Inner ring complex: Nup93, Nup155, Nup188, Nup205, Nup35"]
    FG --> CH["Channel FG-Nups: Nup62, Nup58, Nup54"]
    FG --> CF["Cytoplasmic-side FG-Nups: Nup214, Nup358, Nup98"]
    FG --> NB["Basket-side FG-Nups: Nup153, Nup50, Nup98"]
    TM --> T1["POM121, NDC1, gp210"]
```

| Region | Representative vertebrate Nups | Role |
| --- | --- | --- |
| **Cytoplasmic ring (CR) and nuclear ring (NR)** | Y-complex (Nup107-160 complex): Nup160, Nup133, Nup107, Nup96, Nup85, Nup43, Nup37, Seh1, Sec13; ELYS (AHCTF1) associated | Outer scaffold; in cryo-ET models of intact human NPCs, each outer ring contains 16 Y-complexes (two per spoke) |
| **Inner ring (IR)** | Nup93, Nup155, Nup188, Nup205, Nup35 (Nup53) | Core scaffold bridging the membrane to the channel; Nup35 and Nup155 contact the pore membrane |
| **Central channel** | Nup62, Nup58, Nup54 (the "channel Nup" complex), anchored by Nup93 | Concentrates FG repeats in the transport path |
| **Cytoplasmic filaments** | Nup358 (RanBP2), Nup214, Nup88, Nup98, Nup42, Gle1, DDX19 | Cargo docking, Ran system hub, mRNA export remodeling |
| **Nuclear basket** | TPR, Nup153, Nup50, Nup98 | Docking, mRNP quality control, chromatin and checkpoint interactions |
| **Pore membrane anchors** | POM121, NDC1, gp210 (NUP210; not expressed in every cell type) | Anchoring and membrane remodeling; gp210 forms a lumenal ring in vertebrates |
| **Associated** | ALADIN (AAAS), ELYS | Assembly and accessory roles |

Nup98 and Nup96 are translated as a single polypeptide that is cleaved by autoproteolysis, and Nup358 contains Ran-binding domains, zinc fingers, and a SUMO E3 ligase activity (with RanGAP1-SUMO1 anchored to it on the cytoplasmic face).

#### Nucleoporin Classes and Structural Folds

| Class | Features |
| --- | --- |
| **Scaffold Nups** | Folded domains dominated by β-propellers, α-solenoids, and a shared "ancestral coatomer element 1" (ACE1) fold; form the rings |
| **FG-Nups** | Contain intrinsically disordered FG-repeat regions; account for roughly a third of Nups |
| **Transmembrane Nups** | Integral membrane proteins (POM121, NDC1, gp210); anchor the scaffold at the pore membrane |
| **Linker Nups** | Short, often disordered segments (for example in Nup93, Nup35, Nup98) that bind to scaffold or FG-Nups and hold subcomplexes together |

Many scaffold Nups (Nup85, Nup145C/Nup96, Sec13, Seh1, Nup133, and others) share folds with vesicle coat components (COPII, COPI, and clathrin adaptors), which supports the **protocoatomer hypothesis**: coated vesicle systems and the NPC may have evolved from a common membrane-curving ancestor.

**Yeast-human correspondence** (approximate; subcomplex composition and some individual Nups differ):

| Human | Budding yeast |
| --- | --- |
| Nup160, Nup133, Nup107, Nup96, Nup85, Seh1, Sec13 | Nup120, Nup133, Nup84, Nup145C, Nup85, Seh1, Sec13 |
| Nup93 | Nic96 |
| Nup155 | Nup170 / Nup157 |
| Nup188, Nup205 | Nup188, Nup192 |
| Nup62, Nup58, Nup54 | Nsp1, Nup49, Nup57 |
| Nup214, Nup88 | Nup159, Nup82 |
| Nup98 | Nup100 / Nup116 / Nup145N |
| TPR, Nup153, Nup50 | Mlp1/Mlp2, Nup1/Nup60, Nup2 |
| DDX19, Gle1 | Dbp5, Gle1 |
| gp210, POM121, NDC1 | Pom152 (functionally related), Pom34, Ndc1 |

Not every lineage has the same architecture. Trypanosomatid NPCs, for example, have been reported to be largely symmetric across the envelope with a distinct protein composition, and plant NPCs are less well characterized.

### FG-Nups and the Permeability Barrier

#### FG Repeat Grammar

FG-Nup disordered domains contain short hydrophobic motifs (FG, FxFG, GLFG) separated by hydrophilic, often charged or polar spacers. Properties vary along the transport route:

- **Cohesive** domains (for example GLFG repeats of Nup98, with low charge) tend to self-associate and form dense assemblies.
- **Extended, charge-rich** domains (for example FxFG-rich regions of Nup153 and Nup214) act more like flexible bristles.
- Many FG-Nups are modified with **O-GlcNAc**, which is why wheat germ agglutinin (WGA) binds and blocks the pore.
- The monoclonal antibody **mAb414** recognizes FG epitopes on several Nups (including Nup358, Nup214, Nup153, and Nup62) and is a standard NPC marker.

#### The Passive Diffusion Limit

Small molecules and proteins pass through the NPC by passive diffusion. Permeability declines gradually, not abruptly, as size rises. An effective cutoff of about 30-60 kDa (an effective diameter near 5 nm) is commonly cited, but larger inert proteins still leak slowly, and surface properties (charge, hydrophobicity) modulate permeability.

A useful rule of thumb relates protein mass $M$ (in Da) to the minimum radius of a compact globular protein:

$$R_{\min} \approx 0.066\,M^{1/3}\ \text{nm}$$

**Example**: For a 40 kDa protein, $R_{\min} \approx 0.066 \times 40000^{1/3} \approx 0.066 \times 34.2 \approx 2.3$ nm, a diameter of about 4.5 nm. Real hydrodynamic radii are somewhat larger, which is consistent with a functional cutoff diameter near 5 nm. [Inference: this is an order-of-magnitude comparison; the effective barrier is not a rigid sieve.]

#### Facilitated Translocation

Larger cargo crosses efficiently when bound to a karyopherin-β family **NTR**. NTRs interact with FG repeats through multiple weak, rapidly reversible binding sites on their surface, so they dissolve into or "melt" through the FG network rather than being sterically blocked. Estimates suggest individual transits take on the order of milliseconds to tens of milliseconds, and that a single NPC can handle hundreds to about a thousand translocation events per second (values depend on cargo and method). Cargo up to roughly 30-40 nm in diameter (ribosomal subunits, hepatitis B virus capsids) and even larger messenger ribonucleoprotein (mRNP) particles (up to about 50 nm in some systems) can pass when appropriately packaged.

#### Models of the Selectivity Mechanism

The detailed physical mechanism is still debated, and the models are not mutually exclusive.

| Model | Core idea |
| --- | --- |
| Virtual gate (entropic barrier) | Disordered FG chains sweep out the channel volume and exclude inert molecules entropically; NTRs overcome this through binding |
| Selective phase (hydrogel-like) | Cohesive FG-FG interactions form a sieve-like meshwork that NTRs locally dissolve |
| Forest / two-gate | FG-Nups form spatially distinct zones with different cohesiveness (for example a collapsed central zone and extended peripheral zones) |
| Brownian affinity gating / polymer brush | Binding free-energy landscape and brush-like polymer behavior set selectivity |
| Reduction of dimensionality | NTRs slide along FG-coated walls, restricting diffusion to a thin shell and boosting effective concentration |

Theory predicts that transport speed is highest at intermediate NTR-FG affinity: binding that is too weak provides no selective advantage, and binding that is too strong causes trapping in the channel.

### Nucleocytoplasmic Transport Through the NPC

**Refresher: karyopherins and the Ran cycle.** Karyopherin-β proteins (importins and exportins) recognize **nuclear localization signals (NLS)** or **nuclear export signals (NES)** on cargo, either directly or through adaptors such as importin α. The small GTPase **Ran** marks the compartments: RCC1, a guanine nucleotide exchange factor bound to chromatin, loads Ran with GTP in the nucleus, and RanGAP, together with RanBP1 and RanBP2 (Nup358), stimulates GTP hydrolysis in the cytoplasm. High nuclear RanGTP causes import complexes to dissociate and export complexes to assemble. NTF2 returns RanGDP to the nucleus.

```mermaid
flowchart TB
    subgraph CYT["Cytoplasm: low RanGTP"]
        C1["Import complex: cargo with NLS bound to importin"]
        C2["RanGAP with RanBP1 or RanBP2 hydrolyzes GTP; export complex falls apart"]
        C3["RanGDP bound by NTF2"]
    end
    subgraph NUC["Nucleus: high RanGTP"]
        N1["RanGTP binds importin; cargo released"]
        N2["Export complex: exportin plus RanGTP plus NES cargo"]
        N3["RCC1 on chromatin converts RanGDP to RanGTP"]
    end
    C1 -->|"Pass through NPC via FG-Nup contacts"| N1
    N2 -->|"Pass through NPC"| C2
    N1 --> N2
    C2 --> C1
    C2 --> C3
    C3 -->|"Return to nucleus"| N3
    N3 --> N1
```

**Key logic:**

- **Import**: Importin-cargo complexes assemble in the cytoplasm (low RanGTP), cross the NPC through FG interactions, and are dismantled by RanGTP in the nucleus.
- **Export**: Exportin-RanGTP-cargo complexes assemble in the nucleus, cross the NPC, and are disassembled after RanGAP-stimulated GTP hydrolysis in the cytoplasm.
- Energy is invested in maintaining the Ran gradient. The pore crossing itself is driven by diffusion biased by binding and unbinding, so the direction of net transport is set by where complexes assemble and disassemble.

| Signal | Receptor | Example cargo |
| --- | --- | --- |
| Classical NLS (monopartite or bipartite basic motifs) | Importin α/β | SV40 large T antigen, nucleoplasmin |
| PY-NLS | Transportin-1 (importin β2) | hnRNP A1 |
| Leucine-rich NES | Exportin-1 (CRM1/XPO1) | Many shuttling proteins, ribosomal subunits (with adaptors) |
| tRNA | Exportin-t | tRNA |
| Pre-miRNA | Exportin-5 | Pre-miRNA |
| Bulk mRNA (Ran-independent) | NXF1/NXT1 | mRNPs |

#### Role of Specific Nups in Transport

| Nup region | Contribution |
| --- | --- |
| Cytoplasmic filaments (Nup358, Nup214) | Initial capture of import complexes; RanGAP1-SUMO1 and RanBP2 anchor the Ran cycle at the pore; docking of export complexes for disassembly |
| Channel FG-Nups (Nup62 complex) | Core permeability barrier |
| Nup98 (GLFG repeats) | Highly cohesive FG domain; important for barrier function and for some NTR transit routes |
| Basket (Nup153, TPR, Nup50) | Receives import complexes; Nup50 assists importin α release; TPR and Nup153 participate in mRNP surveillance |

#### mRNA Export at the Pore

Bulk mRNA export is Ran-independent. Processed mRNPs are loaded with the **TREX** complex (including ALYREF), which recruits the export receptor **NXF1 (TAP)** with its partner **NXT1**. At the basket, TREX-2 (including GANP) and the basket proteins TPR and Nup153 assist passage and quality control. At the cytoplasmic face, the DEAD-box helicase **DDX19** (Dbp5 in yeast), activated by Nup214 and by Gle1 together with inositol hexakisphosphate (IP6), uses ATP hydrolysis to remodel the mRNP and strip off NXF1, which makes export directional. Very large particles are remodeled as they pass (reported for Balbiani ring mRNPs in insect salivary glands).

### Quantitative Treatments

#### NPC Number and Surface Coverage

The number of pores on a roughly spherical nucleus of radius $r$ with NPC density $\rho$ is

$$N_{\text{NPC}} = \rho \cdot 4\pi r^{2}$$

**Example**: For $r = 5\ \mu\text{m}$ and $\rho = 10\ \text{NPC}/\mu\text{m}^{2}$, $N_{\text{NPC}} \approx 10 \times 314 \approx 3{,}100$. NPC density varies by cell type (somatic mammalian cells commonly have about 5-20 per µm², whereas Xenopus oocytes have much higher densities).

The scaffold footprint of one NPC (outer diameter 120 nm) is $\pi(60\ \text{nm})^2 \approx 1.1\times10^{4}\ \text{nm}^2$. At 10 NPCs per µm² (that is, per $10^{6}\ \text{nm}^2$), NPCs cover about 11% of the envelope surface. The open channel cross-section (diameter about 40 nm, area about $1.3\times10^{3}\ \text{nm}^2$) amounts to only about 1.3% of the envelope area.

#### Transport Capacity

For receptor-mediated import, a simple saturable model gives a whole-nucleus flux of

$$v = N_{\text{NPC}}\,k_{\text{cat}}\,\frac{[C]}{K_m + [C]}$$

where $[C]$ is the concentration of cargo-receptor complex, $k_{\text{cat}}$ is the maximum translocation rate per NPC, and $K_m$ is an apparent half-saturation constant. This is a phenomenological abstraction, and measured values depend on cargo, receptor, and cell type.

**Example (ribosome biogenesis budget)**: A rapidly proliferating mammalian cell has been estimated to produce on the order of 7,500 ribosomes per minute. Each ribosome requires export of two subunits and import of about 80 ribosomal proteins. With about 3,100 NPCs, the average load per NPC is far below the capacity of hundreds of events per second, so receptor specificity, not raw pore throughput, is usually limiting.

#### Practical Example: NPC Throughput Budget

The values below are illustrative and should be replaced with measured parameters for a given system.

```python
import numpy as np

# 1. NPC number from nuclear geometry
radius_um = 5.0
npc_density = 10.0                          # NPCs per um^2 (illustrative)
area_um2 = 4.0 * np.pi * radius_um**2
n_npc = npc_density * area_um2

# 2. Ribosome biogenesis traffic (literature-scale estimate, illustrative)
ribosomes_per_min = 7500
subunits_per_s = 2 * ribosomes_per_min / 60.0           # exported subunits
rp_import_per_s = 80 * ribosomes_per_min / 60.0         # imported ribosomal proteins

print(f"NPC count: {n_npc:.0f}")
print(f"Subunit export: {subunits_per_s:.0f} /s total, {subunits_per_s / n_npc:.3f} per NPC per s")
print(f"Ribosomal protein import: {rp_import_per_s:.0f} /s total, {rp_import_per_s / n_npc:.2f} per NPC per s")

# 3. Saturable import capacity (illustrative parameters)
kcat = 100.0   # translocations per NPC per s at saturation
Km = 1.0       # uM apparent half-saturation constant

for conc in [0.1, 1.0, 10.0]:
    rate = n_npc * kcat * conc / (Km + conc)
    print(f"cargo-receptor complex {conc:5.1f} uM -> {rate:9.0f} translocations/s per nucleus")
```

**Output** (computed from the stated illustrative parameters):

```plaintext
NPC count: 3142
Subunit export: 250 /s total, 0.080 per NPC per s
Ribosomal protein import: 10000 /s total, 3.18 per NPC per s
cargo-receptor complex   0.1 uM ->     28560 translocations/s per nucleus
cargo-receptor complex   1.0 uM ->    157080 translocations/s per nucleus
cargo-receptor complex  10.0 uM ->    285599 translocations/s per nucleus
```

### Assembly, Turnover, and Quality Control

#### Two Assembly Pathways

| Feature | Post-mitotic assembly | Interphase assembly |
| --- | --- | --- |
| Context | At mitotic exit in cells with open mitosis (the nuclear envelope has been dismantled and reforms around separated chromosomes) | Throughout interphase, to expand the NPC population as the cell and nucleus grow |
| Starting point | Chromatin surface, with envelope membranes still forming | An intact double-membrane envelope |
| Direction | Seeded by chromatin-bound factors; membranes wrap around prepores | **Inside-out**: assembly begins on the nucleoplasmic face and the INM evaginates toward the ONM, followed by INM-ONM fusion |
| Key factors | ELYS, Y-complex, POM121, NDC1, Nup153 | POM121, Nup153, Nup133 and other membrane-binding motifs (amphipathic helices), Nup35/Nup53, INM proteins such as SUN1 (reported) |

```mermaid
flowchart TD
    A["Anaphase and telophase: CDK1 activity falls; phosphatases reverse mitotic phosphorylation"] --> B["ELYS binds decondensing chromatin"]
    B --> C["Y-complex recruited; early pre-pore seeds form"]
    C --> D["POM121 and NDC1 join as ER membranes wrap chromatin"]
    D --> E["Inner ring complex joins: Nup155, Nup93, Nup188, Nup205, Nup35"]
    E --> F["Channel Nups join: Nup62 complex"]
    F --> G["Late additions: Nup214, Nup358, cytoplasmic filaments, basket"]
    G --> H["Functional NPC; nuclear import expands the nucleus"]
```

The order shown is the commonly reported approximate sequence. Recruitment timing of individual Nups varies among experimental systems.

**Mitotic disassembly** (in open mitosis): CDK1-cyclin B, PLK1, and NEK kinases (NEK6/7/9) phosphorylate Nups (notably Nup98 and Nup53) and weaken interactions among subcomplexes, so the NPC falls apart into stable subcomplexes that are reused during reassembly.

#### Turnover and Surveillance

- **Longevity**: Some scaffold Nups are extremely long-lived in post-mitotic cells such as neurons, and age-related loss of NPC integrity has been reported in model organisms.
- **Quality control**: Misassembled or defective NPC intermediates can be recognized and cleared by mechanisms involving the ESCRT-III membrane-remodeling machinery (including the CHMP7 homolog Chm7 in yeast), though the details differ among organisms and remain under study.
- **Posttranslational regulation**: Phosphorylation, O-GlcNAcylation, and SUMOylation of Nups modulate NPC composition, permeability, and assembly.

### Functions Beyond Transport

| Function | Details |
| --- | --- |
| **mRNA surveillance and export gating** | The nuclear basket (TPR, Nup153) can retain unspliced or aberrant mRNPs and helps select export-competent particles |
| **Gene regulation** | Some Nups (Nup98, Nup153, Nup93) bind chromatin at the NPC and in the nucleoplasm and regulate transcriptional programs; gene recruitment to NPCs ("gene gating") has been reported in yeast and metazoan systems |
| **Chromatin organization** | NPCs and basket proteins can keep adjacent chromatin regions open and exclude heterochromatin; the balance between lamina-associated heterochromatin and NPC-adjacent euchromatin shapes genome architecture |
| **Mitosis** | Nup107-160 complex is recruited to kinetochores; TPR is reported to support spindle assembly checkpoint signaling by anchoring checkpoint proteins (Mad1/Mad2) at interphase NPCs |
| **DNA repair** | In yeast, persistent double-strand breaks and stalled replication forks can relocate to NPCs |
| **Mechanosensing** | NPC conformation and permeability respond to nuclear envelope tension; stretched NPCs have been reported to promote nuclear entry of mechanosensitive factors such as YAP |
| **Differentiation** | Some Nups (for example gp210) have cell-type-specific expression and roles in differentiation |

**Conformational plasticity.** In-cell cryo-ET indicates that NPCs are constricted in intact cells (channel diameter about 40 nm) and dilate (to about 55-60 nm) when membrane tension is relieved, as in isolated envelopes. Hyperosmotic stress and energy depletion cause constriction. Dilated and constricted states may therefore represent different mechanical conditions rather than distinct functional "open" and "closed" states.

### Disease and Clinical Relevance

| Condition | Nup(s) | Features |
| --- | --- | --- |
| Triple A (Allgrove) syndrome | AAAS (ALADIN) | Adrenal insufficiency, achalasia, alacrima, neurological features |
| Acute leukemias | NUP98 fusions (for example NUP98-NSD1), NUP214 fusions (DEK-NUP214, SET-NUP214, NUP214-ABL1) | Chimeric proteins misregulate transcription or signaling |
| Steroid-resistant nephrotic syndrome | NUP93, NUP205, NUP107, NUP85, NUP160, NUP133 | Podocyte dysfunction and glomerular disease |
| Galloway-Mowat syndrome | NUP107, NUP133, NUP85 (reported) | Nephrotic syndrome with microcephaly |
| Atrial fibrillation (familial) | NUP155 (reported variant) | Cardiac rhythm abnormality |
| Infantile bilateral striatal necrosis | NUP62 | Progressive neurological disease |
| Acute necrotizing encephalopathy (susceptibility) | RANBP2 (Nup358) | Infection-triggered encephalopathy |
| Lethal congenital contracture syndrome 1; ALS risk | GLE1 | mRNA export remodeling defects |
| Heterotaxy / laterality defects | NUP188, NUP205 (reported) | Disrupted left-right patterning |
| ALS/FTD and other neurodegeneration | Nup62, other FG-Nups; C9orf72 dipeptide repeats; TDP-43, tau pathology | NPC injury and nucleocytoplasmic transport defects are reported in disease models; causal roles remain under investigation |

**Therapeutic relevance.** The export receptor CRM1/XPO1 is the target of selinexor, which is approved for some hematologic cancers. Leptomycin B, a CRM1 inhibitor, is a research tool. These agents act on transport receptors rather than the NPC scaffold itself.

**Viruses and the NPC**

| Virus or factor | Interaction |
| --- | --- |
| HIV-1 | Capsid engages Nup153, Nup358, and CPSF6 during nuclear entry; cryo-ET reports intact or near-intact capsids at and in NPCs |
| Influenza A | Viral ribonucleoproteins use importin α for nuclear entry |
| Herpesviruses | Capsids dock at NPCs to deliver genomes; progeny capsids exit by budding through the nuclear envelope |
| Hepatitis B virus | Capsids bind importins and Nup153 at the basket |
| Adenovirus | Capsid disassembly at the NPC |
| Poliovirus, rhinovirus | Protease 2A cleaves several Nups (including Nup98, Nup153, and Nup62), disrupting transport |
| VSV matrix protein; SARS-CoV-2 ORF6 | Interfere with the Nup98-Rae1 complex and mRNA export (reported) |

### Experimental Methods

| Method | Use |
| --- | --- |
| Cryo-electron tomography with subtomogram averaging; focused ion beam milling for in-cell work | In situ NPC architecture and conformational states |
| Single-particle cryo-EM of subcomplexes; AlphaFold structure prediction; integrative modeling | Atomic-level models of rings and subcomplexes |
| Super-resolution microscopy (STED, STORM, expansion microscopy) | NPC counting, distribution, and organization in cells |
| Immunofluorescence (mAb414, Nup-specific antibodies) | NPC localization and density |
| FRAP/FLIP with GFP-NLS or GFP-NES reporters | Import and export kinetics |
| Digitonin-permeabilized cell assays | Reconstitution of transport with defined receptors, Ran, and energy |
| Fluorescent dextran exclusion | NPC permeability and envelope integrity |
| High-speed AFM, single-molecule tracking | FG-Nup dynamics; NTR transit |
| Degron-based Nup depletion (for example auxin-inducible degron), RNAi, CRISPR | Functional dissection of individual Nups |
| Synthetic nanopores (for example DNA origami scaffolds carrying FG-Nups) | Test barrier models in vitro |
| Molecular dynamics (coarse-grained) | Behavior of FG-Nup networks |
| Chemical probes: WGA (blocks glycosylated Nups), leptomycin B (CRM1), importazole (importin β), 1,6-hexanediol (weakens hydrophobic FG interactions) | Perturb transport; interpret with caution because of off-target effects |

### Troubleshooting and Pitfalls

| Problem | Likely cause | Remedy |
| --- | --- | --- |
| Nuclear reporter leaks or appears diffuse | Reporter small enough to diffuse through NPCs; weak NLS | Use a larger fusion (for example tandem fluorescent proteins) and verify with a strong NLS control |
| Cytoplasmic accumulation after CRM1 inhibition is absent | Cargo exported by a different receptor | Test other exportins and mutate the NES |
| Dextran enters nuclei in a permeabilization assay | Envelope damaged by excess digitonin or mechanical stress | Titrate digitonin and confirm exclusion of a large dextran |
| Nup depletion phenotype is unclear | Redundancy or incomplete degradation | Quantify depletion, use acute degron systems, and check for compensation by paralogs |
| Weak mAb414 signal | Fixation masks epitopes, or low NPC density | Compare fixation protocols and confirm with a second Nup marker |
| Altered NPC structure in isolated envelopes | Loss of membrane tension causes dilation | Prefer in-cell tomography for native conformations |
| 1,6-hexanediol effects interpreted as NPC-specific | Disrupts many condensates and membranes | Use appropriate controls and avoid long exposures |

### Limitations and Open Questions

- The exact molecular mechanism of FG-based selectivity is unsettled, and different models explain different subsets of data.
- Composition and structure of the basket and cytoplasmic filaments are less well resolved than the scaffold, because they are flexible and heterogeneous.
- Reported NPC dimensions and copy numbers depend on species, sample preparation, and model.
- Transport rates reported for NPCs vary widely with cargo and methodology, so quantitative budgets are approximate.
- Links between NPC dysfunction and neurodegeneration are often based on cell and animal models, and causality in human disease is still being tested.

### Conclusion

The nuclear pore complex is a modular, eightfold-symmetric assembly of about 30 nucleoporins that spans the double nuclear membrane. Its scaffold provides a stable framework and membrane anchoring, while its FG-Nup meshwork forms a selective permeability barrier that passes small molecules freely and admits larger cargo only in complex with karyopherins. Directional transport is powered by the Ran gradient, and mRNA export uses a dedicated Ran-independent route remodeled at the cytoplasmic face. NPCs are assembled in two ways, adapt their shape to mechanical conditions, regulate genome organization and gene expression, and are targets of viruses and of disease-causing mutations.

**Related Topics**

- Karyopherins, the Ran GTPase cycle, and nuclear localization and export signals
- Nuclear envelope structure, lamins, and the LINC complex
- mRNA processing, TREX, and export receptor mechanisms
- Intrinsically disordered proteins and biomolecular condensates
- Cryo-electron tomography and integrative structural biology
- Nuclear envelope breakdown, reassembly, and ESCRT-III sealing
- Nuclear organization: chromatin, lamina-associated domains, and gene positioning
- Virus-host interactions at the nuclear periphery
- Mechanotransduction and YAP/TAZ signaling
- Ribosome biogenesis and nucleolar export pathways
- Nucleocytoplasmic transport defects in neurodegeneration
- Nup-related cancers and exportin inhibitors