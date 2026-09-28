## Nuclear Pore Complex and Nuclear Transport


### Overview

The nuclear pore complex (NPC) is the sole gateway between the nucleus and the cytoplasm in interphase eukaryotic cells. Embedded in fusion sites of the inner and outer nuclear membranes, each NPC forms an aqueous channel that permits free diffusion of small molecules while imposing a selective barrier on macromolecules. Cargo that must cross the barrier is escorted by **nuclear transport receptors (NTRs)**, and the direction and energy of transport are supplied by the **Ran GTPase** gradient.

Nuclear transport governs the flow of transcription factors, signaling proteins, histones, ribosomal subunits, and every class of RNA. It couples signaling in the cytoplasm to gene expression in the nucleus, and defects in it contribute to cancer, neurodegeneration, viral pathogenesis, and inherited disease.

**Key Points**

- The vertebrate NPC has a mass of roughly 110 to 125 MDa and is built from about 30 distinct nucleoporins (Nups), each present in multiples of 8 copies (values differ by species and measurement method).
- Vertebrate NPCs have an outer diameter of about 120 nm; the central channel is roughly 40 nm wide in isolated structures and appears narrower in situ under membrane tension (reported dimensions depend on preparation).
- Passive diffusion declines gradually for cargo above about 30 to 60 kDa; facilitated transport can carry cargo up to about 39 nm in diameter and larger in specialized cases.
- Transport itself does not directly consume GTP during translocation; the RanGTP gradient supplies directionality and cargo release.

---

### Architecture of the NPC

The NPC has **eight-fold rotational symmetry** around the central transport axis and approximate **two-fold symmetry** across the plane of the nuclear envelope (with notable asymmetry in the peripheral structures).

```mermaid
flowchart TD
    NPC[Nuclear pore complex] --> CF[Cytoplasmic side]
    NPC --> CORE[Central scaffold in the pore membrane]
    NPC --> NB[Nuclear side]
    CF --> CR[Cytoplasmic ring: Y-complex copies]
    CF --> FIL[Cytoplasmic filaments: Nup358, Nup214, Nup88, Nup98, Gle1, DDX19]
    CORE --> IR[Inner ring: Nup93, Nup205, Nup188, Nup155]
    CORE --> CH[Channel FG-Nups: Nup62, Nup58, Nup54, Nup98]
    CORE --> TM[Transmembrane Nups: Pom121, NDC1, gp210]
    NB --> NR[Nuclear ring: Y-complex copies]
    NB --> BASK[Nuclear basket: TPR, Nup153, Nup50]
```

#### Structural Layers

| Layer | Composition | Role |
| --- | --- | --- |
| **Cytoplasmic ring (CR)** | Y-complexes (Nup107-160), Nup358, Nup214-Nup88-Nup62 (cytoplasmic filament base) | Scaffold; anchors cytoplasmic filaments |
| **Inner ring (IR)** | Nup93 (or Nup205, Nup188), Nup155, Nup62/58/54 | Central scaffold; anchors channel FG-Nups |
| **Nuclear ring (NR)** | Y-complexes, Nup153, Nup50, TPR | Scaffold; anchors nuclear basket |
| **Membrane ring** | Pom121, NDC1, gp210 (Nup210) | Membrane curvature stabilization and anchoring |
| **Cytoplasmic filaments** | Nup358 (RanBP2), Nup214, Nup88, Nup98, Gle1, DDX19 | Initial cargo docking; mRNA export remodeling |
| **Nuclear basket** | TPR, Nup153, Nup50 | Cargo docking; mRNP quality control; chromatin interactions |

Vertebrate NPCs are assembled from **32 copies of the Y-complex (Nup107-160)**, arranged as two reticulated rings (16 per side, two per spoke) in the cytoplasmic and nuclear rings, plus additional copies in the cytoplasmic ring in some in situ structures (reported copy numbers vary by species and study).

#### Nucleoporin Classes

| Class | Examples | Features |
| --- | --- | --- |
| **Structural scaffold Nups** | Nup107, Nup133, Nup160, Nup85, Nup96, Nup93, Nup155, Nup188, Nup205 | β-propeller, α-solenoid, or mixed domain folds; form the rigid architecture |
| **FG-Nups** | Nup98, Nup62, Nup58, Nup54, Nup153, Nup214, Nup358, Nup50 | Intrinsically disordered phenylalanine-glycine repeat domains; form the permeability barrier and NTR binding sites |
| **Transmembrane Nups** | Pom121, NDC1, gp210 | Anchor NPC to the pore membrane |
| **Mobile or peripheral Nups** | Nup98, Nup153, Nup50 | Dynamic exchange with NPC and nucleoplasm |

**Key Points**

- **FG-Nups** account for roughly one-third of NPC mass and contribute an estimated 200 or more FG domains per pore in a mixed disordered network (numbers are estimates).
- FG motifs occur in different sequence contexts (FxFG, GLFG, FG, PxFG); GLFG repeats (for example, Nup98) are more cohesive, while FxFG repeats are more extended.
- Long-lived scaffold Nups can persist for the lifespan of post-mitotic cells such as neurons, and slow Nup turnover is implicated in aging phenotypes [Inference].

---

### The Permeability Barrier

#### Passive and Facilitated Routes

| Route | Cargo | Mechanism |
| --- | --- | --- |
| **Passive diffusion** | Ions, metabolites, small proteins (up to about 30 to 40 kDa readily; slower up to about 60 kDa) | Diffusion through a channel with a graded size selectivity |
| **Facilitated translocation** | Larger proteins and RNPs bound to NTRs (karyopherins) | Transient hydrophobic interactions between NTR surfaces and FG repeats |

The passive permeability decreases roughly exponentially with cargo size rather than showing a sharp cutoff. A commonly used description gives the passive flux $J$ through a pore of effective diffusion coefficient $D$ and length $L$:

$$J = \frac{D A}{L}\,\Delta C$$

where $A$ is the effective cross-sectional area open to the cargo and $\Delta C$ is the concentration difference. Because the effective $A$ shrinks and the effective $D$ decreases as the cargo hydrodynamic radius grows, the measured permeability falls steeply with size.

#### Models of the Barrier

| Model | Concept | Notes |
| --- | --- | --- |
| **Virtual gate / Brownian affinity gate** | FG-Nups act as entropic bristles that exclude non-binding cargo; NTRs bind FG repeats and overcome the barrier | Emphasizes polymer-brush behavior |
| **Selective phase (hydrogel)** | Cohesive FG repeats crosslink via weak hydrophobic contacts into a sieve-like phase; NTRs partition into it and melt local contacts | Supported by in vitro FG hydrogels and phase-separation studies |
| **Reduction of dimensionality** | FG-Nups coat the channel wall so that NTR-cargo complexes diffuse in a 2D surface layer | Emphasizes the channel wall |
| **Forest (two-gate) model** | Cohesive "shrub" domains (collapsed) and extended "tree" domains (brush) create zones of different properties | Integrates aspects of the above |
| **Kap-centric control** | Abundant NTRs are integral to the barrier; they occupy the FG network and modify its properties | Emphasizes that NTRs are part of the barrier |

[Inference] No single model fully accounts for all data; most current interpretations combine aspects of several, and the molecular-level picture in intact NPCs remains under active study.

#### Multivalency and Fast Binding

NTRs display multiple FG-binding sites, each of low affinity (dissociation constants in the millimolar to micromolar range for individual FG motifs), yielding high avidity but rapid exchange. This combination of **weak, multivalent binding** provides selectivity without trapping cargo. A typical residence time of an NTR in the NPC is on the order of milliseconds, with full translocation events lasting roughly 5 to 10 ms in single-molecule tracking experiments (values depend on the receptor and methodology).

---

### Nuclear Transport Receptors (Karyopherins)

The **importin-β superfamily** comprises about 20 members in humans, characterized by tandem HEAT repeats forming a superhelical solenoid that binds cargo, RanGTP, and FG repeats.

| Receptor | Direction | Cargo / adaptor | Examples of cargo |
| --- | --- | --- | --- |
| **Importin-β1 (KPNB1)** + importin-α | Import | Classical NLS | Most nuclear proteins with cNLS; transcription factors (for example, NF-κB after IκB degradation, p53) |
| **Importin-β1** (direct) | Import | IBB-like or non-classical sequences | Ribosomal proteins, SREBP2, parathyroid hormone-related protein |
| **Transportin-1 (TNPO1, importin-β2)** | Import | PY-NLS | hnRNP A1, FUS, TAF15 |
| **Transportin-SR (TNPO3)** | Import | RS domains (phosphorylated) | SR splicing factors |
| **Importin-5, -7, -9, -11, -13** | Import | Diverse | Histones, ribosomal proteins, glucocorticoid receptor (importin-7), UBC9 (importin-13) |
| **CRM1 (XPO1)** | Export | Leucine-rich NES | HIV Rev, cyclin B1, IκB, many signaling proteins, ribosomal pre-60S subunits (with NMD3) |
| **CAS (CSE1L, XPO2)** | Export | Importin-α | Recycles importin-α to cytoplasm |
| **Exportin-t (XPO-t)** | Export | tRNA | Mature tRNAs |
| **Exportin-5 (XPO5)** | Export | Pre-miRNA, some tRNAs, ILF3 | miRNA biogenesis |
| **Exportin-4, -6, -7** | Export | eIF5A (XPO4), actin-profilin (XPO6), diverse (XPO7) | Various |
| **Importin-13** | Import and export | Bidirectional | UBC9, eIF1A, Mago-Y14 |
| **NXF1/NXT1 (TAP/p15)** | Export | mRNPs (not a karyopherin) | Bulk mRNA |

**Key Points**

- **Importin-α** is an adapter with an N-terminal IBB domain (binds importin-β) and armadillo repeats that form NLS-binding pockets (major and minor sites).
- Multiple importin-α isoforms (seven in humans, grouped into three families) have distinct cargo preferences and tissue expression, and their switching contributes to differentiation and development.
- **NTF2** is not a karyopherin but a small dimeric carrier that imports RanGDP.

---

### The Ran GTPase System

#### Ran and Its Regulators

| Component | Location | Function |
| --- | --- | --- |
| **Ran** | Both compartments | Small GTPase, cycles between GTP- and GDP-bound forms |
| **RCC1 (RanGEF)** | Nucleus, chromatin-bound | Catalyzes GDP-to-GTP exchange, producing RanGTP |
| **RanGAP1** | Cytoplasmic face of NPC (SUMO1-modified, bound to Nup358/RanBP2) | Stimulates GTP hydrolysis |
| **RanBP1, RanBP2 (Nup358)** | Cytoplasm | Co-activate RanGAP; release Ran from NTRs |
| **NTF2** | Cytoplasm to nucleus | Imports RanGDP |
| **RanBP3, CAS** | Nucleus | Modulate export |

Because RCC1 is chromatin-bound in the nucleus and RanGAP is cytoplasmic, nuclear Ran is predominantly GTP-bound while cytoplasmic Ran is predominantly GDP-bound. The RanGTP concentration ratio across the NE is roughly $10^2$ to $10^3$ (approximate; varies by cell type and measurement approach).

The asymmetry follows from the coupling of the reactions:

$$\text{Ran-GDP} + \text{GTP} \xrightarrow{RCC1} \text{Ran-GTP} + \text{GDP} \quad (\text{nucleus})$$



$$\text{Ran-GTP} + H_2O \xrightarrow{RanGAP} \text{Ran-GDP} + P_i \quad (\text{cytoplasm})$$

GTP hydrolysis by Ran, kept far from equilibrium, effectively supplies the energy that drives net directional transport of cargo against a concentration gradient.

#### Energetics and Steady-State Enrichment

If a cargo has effective import rate constant $k_{in}$ and export rate constant $k_{out}$ (each defined per unit concentration in the source compartment), the steady-state nuclear-to-cytoplasmic concentration ratio is:

$$\frac{C_{nuc}}{C_{cyt}} = \frac{k_{in}}{k_{out}}$$

The maximum enrichment achievable is thermodynamically bounded by the free energy input. If the RanGTP gradient supplies free energy $\Delta G_{Ran}$ per cargo translocation cycle, then in principle:

$$\frac{C_{nuc}}{C_{cyt}} \le \exp\left(\frac{\Delta G_{Ran}}{RT}\right)$$

For a Ran cycle that consumes one GTP, with $\Delta G_{GTP} \approx -50$ to $-60\ \text{kJ/mol}$ under cellular conditions and $RT \approx 2.58\ \text{kJ/mol}$ at 37 °C, the theoretical upper bound is very large (about $10^8$ to $10^{10}$), far above observed enrichments (typically about $10^1$ to $10^3$), because of the inefficiencies and multi-step nature of the cycle [Inference].

---

### Classical Nuclear Import

```mermaid
sequenceDiagram
    participant C as Cargo (NLS)
    participant A as Importin-alpha
    participant B as Importin-beta
    participant NPC as NPC (FG-Nups)
    participant R as RanGTP (nucleus)
    C->>A: NLS binds armadillo pocket
    A->>B: IBB domain binds importin-beta
    B->>NPC: FG-repeat binding, translocation
    NPC->>R: Complex reaches nucleoplasm
    R->>B: RanGTP binds importin-beta, releases importin-alpha/cargo
    A->>C: IBB autoinhibition displaces NLS, cargo released
    B-->>NPC: Importin-beta plus RanGTP exits to cytoplasm
    A-->>NPC: Importin-alpha exits with CAS plus RanGTP
```

#### Steps

1. **Cargo recognition (cytoplasm)**: A cargo bearing a classical NLS binds importin-α. Monopartite NLS example: SV40 large T antigen **PKKKRKV**. Bipartite NLS example: nucleoplasmin **KR[PAATKKAGQA]KKKK**, with two basic clusters separated by about 10 to 12 residues.
2. **Trimeric complex formation**: importin-α bridges the NLS to importin-β1 through its IBB domain.
3. **Docking and translocation**: importin-β1 binds FG-Nups (initially on the cytoplasmic filaments, Nup358 and Nup214) and moves through the channel by successive weak interactions.
4. **Release in the nucleus**: RanGTP binds importin-β1, causing a conformational change that releases the importin-α-cargo complex; the IBB of importin-α then folds back to occupy the NLS site, dissociating the cargo.
5. **Recycling**: importin-β1·RanGTP exits directly; importin-α is exported by CAS (with RanGTP). In the cytoplasm, RanGAP with RanBP1/RanBP2 triggers GTP hydrolysis, releasing importin-β1 and importin-α for another cycle.
6. **Ran recycling**: RanGDP is returned to the nucleus by NTF2, and RCC1 regenerates RanGTP.

**Example: NF-κB regulation**

In resting cells, NF-κB (p50/p65) is retained in the cytoplasm by IκB, which masks the p65 NLS. Signal-induced IκB degradation exposes the NLS, allowing importin-α/β-mediated import. Newly synthesized IκBα, itself containing an NES, enters the nucleus and, via CRM1, exports NF-κB back to the cytoplasm, terminating the response.

#### Non-Classical Import Pathways

- **Transportin-1**: recognizes the PY-NLS (basic N-terminal region plus C-terminal R/K/H-X(2-5)-PY) and hnRNP A1's M9 sequence.
- **Importin-β1 direct binding**: histones H2A/H2B and H3/H4 chaperone complexes, ribosomal proteins, and some transcription factors.
- **Transportin-SR**: phosphorylated RS domain cargo such as SR proteins.
- **Snurportin-1** adapts m3G-capped snRNPs to importin-β1.
- **Importin-7/importin-β heterodimer** imports histone H1 and some viral cargo.

---

### Nuclear Export

#### CRM1 (Exportin-1) Pathway

1. In the nucleus, RanGTP binds CRM1, cooperatively promoting binding of an NES-bearing cargo.
2. The trimeric CRM1·RanGTP·cargo complex translocates through the NPC by FG-Nup interactions.
3. At the cytoplasmic face, RanBP1 or RanBP2 and RanGAP stimulate GTP hydrolysis, disassembling the complex and releasing the cargo.

The classical leucine-rich NES conforms to the consensus:

$$\Phi_0-x_{2-3}-\Phi_1-x_{2-3}-\Phi_2-x_{2}-\Phi_3-x-\Phi_4$$

where $\Phi$ represents a bulky hydrophobic residue (L, I, V, F, M), and $x$ is any residue. Multiple structural classes (1a, 1b, 1c, 1d, 2, 3) of NES motifs have been described. The NES of the cAMP-dependent protein kinase inhibitor (PKI) is **LALKLAGLDI**, and that of HIV-1 Rev is **LQLPPLERLTL**.

CRM1 inhibitors:

- **Leptomycin B**: covalently modifies Cys528 (human) in the NES-binding groove; a widely used research tool, too toxic for clinical use.
- **Selective inhibitors of nuclear export (SINEs)**: selinexor and related compounds, which reversibly covalently modify the same cysteine; selinexor is approved for certain hematologic malignancies.

#### mRNA Export

Bulk mRNA export follows a non-karyopherin route:

1. **Co-transcriptional packaging**: the **TREX complex** (THO, UAP56/DDX39B, ALYREF) is recruited to spliced, capped mRNA, promoting loading of the **NXF1/NXT1** heterodimer on the mRNP.
2. **Docking at the nuclear basket**: NXF1 interacts with FG-Nups and basket components (TPR, Nup153, and TREX-2 complex components GANP/ENY2/PCID2), and mRNP quality control checks (for example, retention of unspliced transcripts) occur here.
3. **Translocation**: NXF1 transits through the channel by FG interactions; the mRNP remodels to pass through the pore.
4. **Cytoplasmic remodeling**: the DEAD-box helicase **DDX19 (Dbp5)**, activated by Gle1 and inositol hexakisphosphate (IP₆) at the cytoplasmic filaments, remodels the mRNP, stripping NXF1 and export factors and ensuring directionality (an ATP-dependent step).

This process is Ran-independent. mRNP dimensions (for example, Balbiani ring granules in *Chironomus* imaged passing through NPCs as roughly 50 nm particles) show the NPC can accommodate very large cargo through channel dilation and mRNP compaction.

#### Other RNA Exports

| RNA | Export factor(s) | Notes |
| --- | --- | --- |
| tRNA | XPO-t (exportin-t) | Preferentially exports properly processed tRNAs (quality control) |
| pre-miRNA | XPO5-RanGTP | Recognizes the short dsRNA stem with a 3' overhang |
| U snRNA | PHAX plus CRM1 (with cap-binding complex) | Exported for cytoplasmic maturation, then re-imported |
| rRNA / ribosomal subunits | CRM1 plus NMD3 (60S), other adapters (40S) | Very large cargo |
| Viral RNAs (for example, HIV-1 unspliced RNA) | Rev-CRM1 | Rev-responsive element (RRE) bound by Rev multimers |

---

### Regulation of Nuclear Transport

| Level | Mechanism | Example |
| --- | --- | --- |
| **Cargo modification** | Phosphorylation, ubiquitination, acetylation, SUMOylation altering NLS/NES accessibility or affinity | NFAT (calcineurin-mediated dephosphorylation unmasks NLS); STAT1 (phosphorylation, dimerization, and importin-α5 recognition); Cdc25C |
| **Masking by binding partners** | Sequestration of NLS or NES | IκB masks NF-κB NLS; glucocorticoid receptor retained by Hsp90 until ligand binding |
| **Receptor availability and isoform switching** | Differential importin-α expression | Stem cell differentiation shifts importin-α isoform ratios |
| **Ran gradient modulation** | Mitotic RanGTP gradient around chromosomes | Spindle assembly factors (TPX2, NuMA) are released from importins by RanGTP near chromatin |
| **NPC composition and modifications** | Nup phosphorylation and O-GlcNAcylation; Nup composition changes across tissues | Tissue-specific Nup expression (for example, Nup210 in differentiating cells) |
| **Signal transduction** | Regulated shuttling of kinases, transcription factors | MAPK/ERK, SMADs, β-catenin, YAP/TAZ |
| **Stress response** | Redistribution of transport factors under heat shock, oxidative or osmotic stress | Ran redistributes to the cytoplasm under oxidative stress; nuclear import of chaperones is modified |
| **Cargo size and mechanics** | Nuclear membrane tension modulates NPC diameter and permeability | Reported for stretch-induced YAP nuclear entry [mechanisms still under investigation] |

**Key Points**

- The **Ran gradient during mitosis** persists around chromosomes even after the NE breaks down, guiding spindle assembly and NE reassembly.
- Nuclear import capacity scales with cell and nuclear size, and the balance of import and export shapes nuclear volume.

---

### NPC Assembly, Turnover, and Dynamics

#### Post-Mitotic Assembly

In metazoans undergoing open mitosis, NPCs disassemble at nuclear envelope breakdown, mediated by mitotic phosphorylation of Nups (for example, Nup98, Nup53, Nup214, Nup153) by CDK1, PLK1, and NEK kinases, and then re-form during anaphase and telophase:

1. **ELYS/MEL-28** binds chromatin (via AT-hook and other elements) at anaphase and recruits the Y-complex (Nup107-160).
2. **Pom121 and NDC1** join through ER membrane association, and **Nup93 subcomplexes** are recruited.
3. Peripheral Nups (Nup358, Nup214, Nup88) and central FG-Nups (Nup62 complex, Nup98) assemble; the process completes within minutes as the NE seals.

#### Interphase Assembly

New NPCs are inserted into the intact NE during interphase, allowing cells to double NPC number before mitosis. Insertion involves:

- Inside-out extrusion beginning at the INM by nuclear-side Nups (Nup153, Nup107-160, Pom121).
- Membrane fusion of INM and ONM, aided by membrane-shaping proteins (reticulons, and ESCRT-III components in certain contexts).
- Structural maturation of the pore. Recent studies suggest a slow maturation of the assembly on the timescale of hours in some cell types (reported timing varies).

#### Turnover

- Some scaffold Nups (Nup93, Nup107, Nup133) are extremely long-lived in non-dividing cells such as neurons and cardiomyocytes, whereas peripheral and FG-Nups exchange faster.
- Age-related deterioration, oxidative damage, and impaired Nup replacement are proposed to contribute to leaky NPCs and loss of nuclear compartmentalization in aging [Inference].

#### NPC Number and Distribution

The number of NPCs per nucleus ranges from roughly a few hundred (yeast, about 100 to 200) to about 2000 to 5000 in typical mammalian cells, with density about 5 to 15 NPCs per μm² of NE (varies by cell type and cell cycle).

---

### Quantitative Analysis

#### Transport Rate Estimates

- A single NPC can pass around 500 to 1000 cargo-loaded NTR translocations per second in a physiologic setting (estimates depend on measurement approach and cell type).
- The mass flux is of the order of $10^3$ to $10^4$ histones per second per nucleus during S phase, requiring high import capacity.

For a nucleus with $N = 3000$ NPCs and per-NPC turnover of $r = 500\ \text{s}^{-1}$, the total translocation capacity is:

$$J_{tot} = N r = 3000 \times 500 = 1.5 \times 10^{6}\ \text{translocations per second}$$

Histone import demand can be estimated: a human diploid cell must synthesize about $6 \times 10^7$ nucleosomes' worth of histones per S phase (roughly 3 × 10⁹ bp / ~200 bp per nucleosome × ~1 octamer, i.e., $\sim1.5 \times 10^7$ nucleosomes, each with 8 histone molecules, so about $1.2 \times 10^8$ histone proteins). Over an S phase of about 8 hours ($2.9 \times 10^4\ \text{s}$), the needed rate is:

$$\frac{1.2 \times 10^{8}}{2.9 \times 10^{4}\ \text{s}} \approx 4.1 \times 10^{3}\ \text{histones/s}$$

This is far below the estimated total capacity, illustrating that NPC capacity is generally not limiting for histone import (the calculation is a rough order-of-magnitude estimate; ribosomal protein import and RNA export demands are substantially larger).

#### Passive Permeability as a Function of Size

An empirical model describes the passive permeability coefficient $P$ decaying with the cargo Stokes radius $r_s$:

$$P(r_s) = P_0 \exp\left(-\frac{r_s}{\lambda}\right)$$

where $\lambda$ is a decay length that depends on the pore properties. The following simulation compares passive entry of GFP (about 27 kDa, $r_s \approx 2.3$ nm), a GFP dimer (about 54 kDa, $r_s \approx 2.9$ nm), and GFP trimer (about 81 kDa, $r_s \approx 3.3$ nm):

```python
import numpy as np

# Illustrative parameters only (not measured values)
P0 = 1.0e-2       # relative permeability at r_s -> 0 (arbitrary units)
lam = 0.6         # nm, decay length (illustrative)

cargos = {
    "GFP (27 kDa)":       2.3,
    "GFP2 (54 kDa)":      2.9,
    "GFP3 (81 kDa)":      3.3,
    "GFP4 (108 kDa)":     3.7,
}

print(f"{'Cargo':<18}{'r_s (nm)':>10}{'P (rel.)':>14}{'t_half (s)':>14}")
for name, rs in cargos.items():
    P = P0 * np.exp(-rs / lam)
    # Simple first-order equilibration with rate k = P * S/V; use S/V = 1 for illustration
    k = P
    t_half = np.log(2) / k
    print(f"{name:<18}{rs:>10.1f}{P:>14.2e}{t_half:>14.1f}")
```

**Output** (approximate; illustrative, not experimental values)

```plaintext
Cargo               r_s (nm)      P (rel.)    t_half (s)
GFP (27 kDa)             2.3      2.17e-04        3200.0
GFP2 (54 kDa)            2.9      7.98e-05        8687.0
GFP3 (81 kDa)            3.3      4.09e-05       16950.0
GFP4 (108 kDa)           3.7      2.10e-05       32990.0
```

The output demonstrates only the qualitative point that equilibration slows steeply with size; absolute times depend on the true permeability coefficients and the nuclear surface-to-volume ratio, and measured half-times for GFP in mammalian cells are on the order of minutes rather than hours, so the illustrative constants above are not calibrated.

#### Directional Accumulation

The steady-state distribution of an NLS-bearing GFP reporter follows:

$$\frac{C_{nuc}}{C_{cyt}} = \frac{k_{in}}{k_{out}}$$

**Worked example**: If $k_{in} = 0.03\ \text{s}^{-1}$ and $k_{out} = 0.003\ \text{s}^{-1}$ (defined per unit concentration), the enrichment is 10-fold. The half-time to steady state, for a two-compartment system with nuclear volume fraction $f_n$, is approximately:

$$t_{1/2} \approx \frac{\ln 2}{k_{in} (1 - f_n) + k_{out} f_n} \quad (\text{approximate; depends on the rate-constant convention})$$



---

### Experimental Approaches

| Method | Application |
| --- | --- |
| **Digitonin-permeabilized cell import assay** | Reconstitute import with cytosol or purified factors, an energy-regenerating system, and fluorescent cargo |
| **FRAP, FLIP, photoactivation** | Measure transport kinetics in live cells |
| **Heterokaryon assay** | Test nucleocytoplasmic shuttling by fusing cells and monitoring cargo movement between nuclei |
| **Single-molecule tracking (high-speed fluorescence, MINFLUX)** | Follow individual cargo or NTR translocations through NPCs |
| **Cryo-electron tomography (cryo-ET) and subtomogram averaging** | Determine in situ NPC structure |
| **Integrative modeling combining cryo-EM, crosslinking mass spectrometry, and AlphaFold predictions** | Build near-complete atomic models of the NPC |
| **Atomic force microscopy (AFM)** | Probe FG-Nup mechanics on NPC surfaces |
| **NMR and single-molecule FRET** | Characterize FG-domain disorder and NTR binding |
| **Nanopore mimics (biomimetic NPC constructs), DNA-origami pores** | Test barrier models with engineered FG-Nup arrangements |
| **Proximity labeling (BioID, TurboID)** | Map Nup interactomes |
| **Auxin-inducible degron (AID) and CRISPR** | Acute depletion of Nups, NTRs, and Ran regulators |
| **Reporter assays (GFP-NLS, GFP-NES, RanGTP FRET sensor)** | Measure import, export, and Ran gradient |
| **Chemical inhibitors** | Leptomycin B, selinexor (CRM1); importazole (importin-β); ivermectin (importin-α/β, experimental); wheat germ agglutinin (binds O-GlcNAc-modified FG Nups, blocks transport); anti-Nup antibodies |

**Example: Digitonin import assay protocol**

1. Culture adherent cells on coverslips; permeabilize plasma membrane with 40 μg/mL digitonin (nuclei remain intact and transport-competent).
2. Wash out endogenous cytosol; incubate with fluorescently labeled NLS cargo, importin-α/β, RanGDP, NTF2, and an energy-regenerating system (ATP/GTP, creatine phosphate, creatine kinase).
3. Incubate at 30 to 37 °C for 15 to 30 min; fix and image.
4. Controls: omit the energy mix, use an NLS-mutant cargo (for example, K128T in the SV40 NLS), or add wheat germ agglutinin to block the NPC.

---

### Viral Exploitation and Host Defense

| Virus | Interaction | Outcome |
| --- | --- | --- |
| **HIV-1** | Capsid interacts with Nup358, Nup153, CPSF6, and transportin-3 during nuclear entry; Rev-CRM1 exports unspliced RNAs | Nuclear import of the pre-integration complex in non-dividing cells; late-stage RNA export |
| **Influenza A** | vRNPs contain NLS (NP) and use importin-α/β; NS1 and NEP mediate export of vRNPs by CRM1 | Nuclear replication cycle |
| **Herpesviruses (HSV-1)** | Capsids dock at NPC (Nup358, Nup214) and eject DNA through the pore | Genome delivery |
| **Poliovirus, rhinovirus** | 2A protease cleaves Nup98, Nup153, Nup62 | Blocks host protein import and mRNA export, favoring viral translation |
| **SARS-CoV-2** | ORF6 binds the Nup98-Rae1 complex, impairing nuclear import of STAT1/IRF3 | Suppresses interferon signaling |
| **VSV** | M protein inhibits Nup98-Rae1-mediated mRNA export | Host shutoff |
| **Adenovirus** | Capsid disassembles at Nup214 with kinesin-1 assistance, and histone H1/transportin-1 signals | Genome import |

Interferons induce Nup expression in some contexts, and Nup98 and Nup96 are implicated in innate immune responses [note: mechanistic details are evolving].

---

### Clinical and Biomedical Relevance

| Disease category | Examples | Notes |
| --- | --- | --- |
| **Cancer** | *NUP98* fusions (for example, NUP98-HOXA9, NUP98-NSD1) and *NUP214* fusions (NUP214-DEK, NUP214-ABL1) in leukemias; XPO1 E571K hotspot mutations in lymphomas; overexpression of XPO1, importin-α, KPNB1 in many tumors | XPO1 inhibition (selinexor) approved in specific hematologic indications; tumor suppressors (p53, FOXO, IκB, p21) are mislocalized by increased export |
| **Neurodegeneration** | ALS/FTD (C9orf72 repeat expansions produce poly-GR and poly-PR dipeptides that bind FG-Nups and importins), TDP-43 and FUS mislocalization, Huntington disease, Alzheimer disease | Nucleocytoplasmic transport defects and Nup pathology are consistent findings, though causality versus consequence remains debated |
| **Triple A syndrome (Allgrove)** | *AAAS* (ALADIN) mutations | Achalasia, alacrima, adrenal insufficiency, neurological disease; impaired nuclear import of DNA repair proteins |
| **Steroid-resistant nephrotic syndrome** | *NUP93, NUP205, NUP107, NUP133, NUP160, NUP85* mutations | Podocyte dysfunction |
| **Infantile bilateral striatal necrosis** | *NUP62* | Neurological disease |
| **Galloway-Mowat syndrome** | *NUP107* and others | Microcephaly with nephrotic syndrome |
| **Heterotaxy and cardiac disease** | *NUP188, NUP155* (atrial fibrillation) | Structural and arrhythmic phenotypes |
| **Autoimmunity** | Autoantibodies to Nup62, gp210 (primary biliary cholangitis), Nup358 (in acute necrotizing encephalopathy with *RANBP2* mutation, susceptibility to infection-triggered episodes) | Diagnostic markers in PBC |
| **Viral infections** | See table above | Nups and NTRs are antiviral drug targets under investigation |

Clinical descriptions are simplified for conceptual understanding and do not replace medical references.

#### Pharmacology

- **Selinexor (XPO1 inhibitor)**: approved for relapsed/refractory multiple myeloma and certain lymphomas; common adverse effects include nausea, anorexia, fatigue, and thrombocytopenia.
- **Importazole, ivermectin, and peptide inhibitors** are experimental tools; clinical translation of importin inhibitors remains investigational.
- Nuclear transport is also exploited for drug delivery: NLS-tagged nanoparticles, gene-therapy vectors, and cell-penetrating peptides use importin pathways to reach the nucleus.

---

### Common Pitfalls and Misconceptions

- **Thinking the NPC is a rigid, gated hole.** The permeability barrier is a dynamic, disordered FG-Nup meshwork with no mechanical gate.
- **Assuming a sharp 40 kDa cutoff.** Passive permeability declines gradually; size, shape, and surface properties all matter.
- **Believing each translocation requires GTP hydrolysis at the pore.** Translocation is driven by diffusion and weak FG interactions; the Ran gradient sets directionality and supplies energy at the cargo release step.
- **Confusing importin-α and importin-β.** Importin-α is an adapter for the classical pathway; many cargoes bind importin-β-family receptors directly.
- **Assuming all RNA export uses Ran.** Bulk mRNA export through NXF1/NXT1 is Ran-independent and uses DDX19-mediated ATP-dependent remodeling.
- **Treating the NES as a single sequence.** NES motifs form several structural classes, and prediction from sequence alone is unreliable.
- **Overlooking NTR abundance as part of the barrier.** Importins occupy a substantial fraction of the NPC's FG environment and influence its selectivity.
- **Assuming all NPCs are identical.** Composition varies with cell type, differentiation state, and species, and NPC dimensions differ between isolated and in situ structures.
- **Confusing the nuclear basket with the cytoplasmic filaments.** Distinct Nups populate each side, reflecting the vectorial nature of mRNA export and import initiation.

---

### Summary Table of Key Concepts

| Concept | Key features |
| --- | --- |
| NPC | ~110 to 125 MDa; ~30 Nups; 8-fold symmetry; FG-Nup channel |
| Barrier | Graded passive permeability; FG repeats; NTR-facilitated translocation |
| Nuclear transport receptors | Importin-β superfamily (about 20 in humans); HEAT repeats; bind FG-Nups and RanGTP |
| Classical import | NLS + importin-α/β; RanGTP releases cargo in the nucleus |
| CRM1 export | NES + CRM1 + RanGTP; RanGAP-driven disassembly in the cytoplasm |
| mRNA export | TREX, NXF1/NXT1, DDX19/Gle1/IP₆; Ran-independent |
| Ran cycle | RCC1 (nuclear GEF); RanGAP (cytoplasmic GAP); NTF2 recycles RanGDP |
| Regulation | Cargo modification, masking, importin isoforms, Ran gradient, stress |
| Assembly | Post-mitotic (ELYS-initiated) and interphase (inside-out) |
| Disease | Nup translocations in leukemia, ALS/FTD transport defects, nephrotic syndrome, viral hijack |

---

### Conclusion

The nuclear pore complex combines a large, symmetric scaffold of structural nucleoporins with a dense network of intrinsically disordered FG-Nups that together form a selective, high-throughput barrier. Nuclear transport receptors overcome this barrier through rapid, multivalent, low-affinity interactions with FG repeats, while the RanGTP gradient, maintained by chromatin-bound RCC1 and cytoplasmic RanGAP, determines directionality and drives cargo release. This system integrates import of transcription factors, histones, and ribosomal proteins, export of RNAs and signaling proteins, and extensive regulatory control of gene expression, cell cycle, and stress responses. The NPC's central role makes it a frequent target of viruses and a contributor to cancer, neurodegeneration, and developmental disorders, and it is increasingly exploited as a target for therapy.

### Related Topics

- Nuclear envelope structure, lamina, and LINC complexes
- mRNA processing, TREX complex, and mRNA export quality control
- Ribosome biogenesis and export of pre-ribosomal subunits
- Phase separation, intrinsically disordered proteins, and FG-Nup biophysics
- Mitotic nuclear envelope breakdown and reformation
- Cryo-electron tomography and integrative structural modeling of large complexes
- Signal transduction pathways with regulated nuclear shuttling (NF-κB, NFAT, STAT, SMAD, YAP/TAZ)
- Neurodegenerative disease mechanisms involving nucleocytoplasmic transport
- Viral entry, replication, and host-shutoff strategies
- Nuclear mechanics and mechanotransduction