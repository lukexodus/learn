## Spindle Assembly and Kinetochores


### Overview

The **mitotic spindle** is a bipolar, microtubule-based machine that segregates replicated chromosomes in eukaryotic cells. **Kinetochores** are large protein assemblies built on centromeric chromatin. They are the only sites where chromosomes physically attach to spindle microtubules, and they also host the surveillance machinery that monitors those attachments. Together, the spindle and kinetochores convert chromatin-bound sister chromatids into two correctly partitioned sets.

Spindle assembly is a self-organizing process. No single blueprint specifies spindle shape. Bipolarity, length, and microtubule architecture emerge from the interplay of microtubule nucleation, dynamic instability, crosslinking, and opposing motor forces. Kinetochore function is equally multi-layered: it ties a force-bearing, microtubule-binding interface to a signaling hub that regulates microtubule attachment stability and anaphase onset.

**Key Points**

- The spindle contains three main microtubule classes: **kinetochore fibers (K-fibers)**, **interpolar (overlap) microtubules**, and **astral microtubules**.
- Spindle microtubules arise from several nucleation routes: **centrosomal** nucleation, **chromatin-mediated (RanGTP)** nucleation, **augmin-dependent branching** nucleation, and **kinetochore-driven** nucleation. Cells lacking centrosomes (oocytes, plants) rely on the non-centrosomal routes.
- Opposing motors set spindle architecture: plus-end-directed **kinesin-5 (Eg5)** pushes poles apart, while minus-end-directed **dynein–NuMA** and **kinesin-14 (HSET)** focus and cluster poles.
- The kinetochore has an **inner** layer (CCAN, bound to CENP-A chromatin), an **outer** layer (the KMN network: KNL1, Mis12 complex, Ndc80 complex), and, on unattached kinetochores, a transient **fibrous corona**.
- The **Ndc80 complex** is the principal microtubule-binding element, assisted by the **Ska complex** (metazoans) or the **Dam1/DASH complex** (budding yeast).
- **Aurora B** (the kinase of the chromosomal passenger complex) destabilizes attachments that lack tension. Phosphatases (PP1, PP2A-B56) stabilize correct ones.
- **Mps1** and the **spindle assembly checkpoint (SAC)** use unattached kinetochores to block anaphase until every chromosome is attached.
- Failures in spindle or kinetochore function cause aneuploidy, chromosomal instability, and several developmental disorders, and these systems are targets of multiple anticancer drugs.

### Microtubule Basics for the Spindle

**Microtubules** are hollow polymers of α/β-tubulin heterodimers, typically 13 protofilaments, with structural polarity: a slow-growing **minus end** and a fast-growing **plus end**. GTP-bound tubulin adds at the plus end, and hydrolysis to GDP-tubulin in the lattice makes the polymer unstable, so a protective **GTP cap** is needed for growth.

**Dynamic instability** is the stochastic switching of individual microtubules between growth and rapid shrinkage. It is described by four parameters:

| Parameter | Symbol | Meaning |
| --- | --- | --- |
| Growth speed | $v_g$ | Rate of plus-end elongation |
| Shrinkage speed | $v_s$ | Rate of plus-end depolymerization |
| Catastrophe frequency | $f_c$ | Rate of switching from growth to shrinkage |
| Rescue frequency | $f_r$ | Rate of switching from shrinkage to growth |

For a microtubule that nucleates and then undergoes dynamic instability in steady state, the length distribution is exponential. The mean length in the bounded-growth regime (Dogterom–Leibler) is:

$$\ell = \frac{v_g\, v_s}{v_s f_c - v_g f_r}$$

This holds when $v_s f_c > v_g f_r$. If $v_s f_c \le v_g f_r$, growth is unbounded. At mitotic entry, microtubules become much more dynamic (higher catastrophe frequency, shorter average length) than in interphase, which helps the cell explore space rapidly.

#### Regulators of microtubule dynamics in mitosis

| Protein or class | Function |
| --- | --- |
| **γ-Tubulin ring complex (γ-TuRC)** | Template for microtubule nucleation, bound to the minus end |
| **XMAP215/chTOG** | Polymerase; accelerates plus-end growth, also nucleation |
| **EB1 and +TIPs** | Plus-end tracking proteins; recruit other regulators |
| **CLASP** | Promotes rescue and lattice repair |
| **Kinesin-13 (MCAK/KIF2C, KIF2A)** | Depolymerases. MCAK acts at centromeres and kinetochores to correct errors. KIF2A depolymerizes minus ends at poles |
| **TPX2** | Activates Aurora A, stabilizes microtubules, and promotes branching nucleation |
| **HURP** | Stabilizes K-fibers near chromosomes |
| **PRC1** | Crosslinks antiparallel microtubules in overlap zones |
| **TACC3–clathrin–chTOG** | Crosslinks and stabilizes K-fibers |

### Spindle Components

#### Microtubule classes

| Class | Origin and target | Function |
| --- | --- | --- |
| **Kinetochore microtubules (K-fibers)** | Pole to kinetochore. A bundle of roughly 15 to 25 microtubules per human kinetochore [Inference: counts vary with cell type and method] | Chromosome attachment, force transmission, movement |
| **Interpolar (non-kinetochore) microtubules** | Antiparallel overlap between half-spindles | Spindle bipolarity and length. Bridging fibers link sister K-fibers |
| **Astral microtubules** | Pole to cell cortex | Spindle positioning and orientation (via dynein at the cortex) |

In human cells, 46 chromosomes give 92 kinetochores, so a spindle may hold on the order of $10^3$ kinetochore microtubules within a total of several thousand spindle microtubules [Inference: order-of-magnitude estimate].

#### Spindle poles and centrosomes

In animal cells, spindle poles are generally organized by **centrosomes**: a pair of **centrioles** (cylindrical arrays of triplet microtubules) surrounded by **pericentriolar material (PCM)**. The PCM recruits γ-TuRC and expands greatly at mitotic entry (**centrosome maturation**), mainly under **PLK1** and **Aurora A** control, using scaffolds such as pericentrin, CDK5RAP2 and CEP192.

**Centrosome cycle**

1. **Duplication (G1/S to S):** PLK4 recruits STIL and SAS-6 to the mother centriole, which builds a procentriole with a nine-fold symmetric cartwheel. This happens once per cycle.
2. **Maturation (G2 to prophase):** PCM expands, increasing microtubule nucleation capacity.
3. **Separation (prophase to prometaphase):** The linker between centrosomes (C-Nap1, rootletin) is dissolved by NEK2, and **Eg5** pushes the centrosomes apart.
4. **Distribution:** Each daughter inherits one centrosome (two centrioles).

Cells with extra centrosomes can form multipolar spindles unless the extra centrosomes are **clustered** (by HSET and NuMA–dynein). Cancer cells with centrosome amplification often rely on clustering for bipolar division.

#### Acentrosomal spindles

- **Oocytes** of many animals lack centrioles. Spindles assemble from chromatin-nucleated microtubules and are focused by motors and NuMA.
- **Higher plants** lack centrosomes. Microtubules are nucleated on existing microtubules (augmin-dependent), and poles are focused by minus-end motors.
- **Budding and fission yeasts** use **spindle pole bodies**, which are nuclear envelope-embedded MTOCs, with closed mitosis.

### Spindle Assembly Pathways

```mermaid
flowchart TD
    A["Mitotic entry: CDK1, PLK1, Aurora A activation"] --> B["Centrosome maturation and separation: Eg5 pushes poles apart"]
    A --> C["Chromatin pathway: RCC1 on chromatin generates RanGTP"]
    C --> D["RanGTP releases TPX2, NuMA, HURP from importins"]
    D --> E["Microtubule nucleation and stabilization near chromosomes"]
    B --> F["Centrosomal nucleation: gamma-TuRC on expanded PCM"]
    E --> G["Augmin-dependent branching amplifies microtubule number"]
    F --> G
    G --> H["Search and capture, plus kinetochore-driven nucleation"]
    H --> I["Motor sorting and pole focusing: dynein-NuMA, HSET, Eg5, KIF4A-PRC1"]
    I --> J["Bipolar spindle: K-fibers, bridging fibers, astral microtubules"]
```

#### 1. Centrosome-based search and capture

The classical model proposes that dynamic microtubules grow from centrosomes in random directions. Those that encounter a kinetochore are captured and stabilized, while the others undergo catastrophe and restart. Computational analyses (Holy and Leibler) concluded that purely random search could be too slow for the number of chromosomes in many cells unless the process is biased. Candidate biases include a chromosome-proximal gradient of microtubule stabilization and microtubule nucleation near chromosomes [Inference: the quantitative importance of each bias remains debated and varies by cell type].

#### 2. Chromatin-mediated (RanGTP) pathway

- The guanine nucleotide exchange factor **RCC1** is bound to chromatin, so **RanGTP** is generated near chromosomes while RanGAP in the cytoplasm hydrolyzes it away. This forms a RanGTP gradient around chromosomes.
- Spindle assembly factors such as **TPX2, NuMA, HURP, NuSAP** are held inactive by importin-α/β. RanGTP binds importin-β and releases them locally, stimulating nucleation, stabilization and bundling near chromatin.
- This pathway can produce spindles in the absence of centrosomes (for example, in *Xenopus* egg extracts with chromatin beads).

#### 3. Augmin-dependent branching nucleation

The eight-subunit **augmin (HAUS) complex** binds the sides of existing microtubules and recruits γ-TuRC, creating new microtubules at a shallow angle (typically roughly 0 to 30 degrees) with the same polarity as the parent. TPX2 promotes this branching. Because daughter microtubules inherit polarity, branching amplifies the microtubule population while keeping minus ends oriented toward the poles. Branching contributes a large share of spindle microtubule mass in many systems, including human cells [Inference: its relative contribution varies by system].

#### 4. Kinetochore-driven microtubule nucleation

Kinetochores can nucleate or stabilize microtubules, and short microtubules attached to kinetochores can be integrated into the spindle by minus-end-directed transport and by incorporation into K-fibers. This route may accelerate capture and help build K-fibers (the **kinetochore-driven** model), and it works together with the other routes [Inference: relative contributions are system-dependent].

#### 5. Chromosomal passenger complex (CPC) contributions

The **CPC** (Aurora B, INCENP, Survivin, Borealin) is enriched at inner centromeres and can promote microtubule stabilization near chromosomes, partly by phosphorylating and inhibiting microtubule depolymerizers such as MCAK and the depolymerizing activity of stathmin/Op18 (which is why Aurora B phosphorylation of Op18 reduces its inhibition of microtubule growth).

### Motors and Force Balance

Spindle shape reflects a balance among plus-end-directed and minus-end-directed motors working on antiparallel and parallel microtubule arrays.

| Motor | Family and directionality | Main spindle role |
| --- | --- | --- |
| **Eg5 (KIF11)** | Kinesin-5, plus-end, bipolar tetramer | Slides antiparallel microtubules apart; pushes poles apart; bipolarity |
| **KIF15 (Hklp2)** | Kinesin-12, plus-end | Partially redundant with Eg5 for bipolarity |
| **HSET (KIFC1)** | Kinesin-14, minus-end | Opposes Eg5; clusters poles and centrosomes |
| **Dynein–dynactin with NuMA (and LGN at the cortex)** | Minus-end | Pole focusing, spindle positioning and orientation, kinetochore transport |
| **CENP-E (KIF10)** | Kinesin-7, plus-end | Congresses chromosomes lying near poles along K-fibers |
| **KID (KIF22) and KIF4A** | Kinesin-10 and kinesin-4 chromokinesins, plus-end | Polar ejection force pushing chromosome arms away from poles; KIF4A also regulates midzone overlap with PRC1 |
| **KIF18A** | Kinesin-8, plus-end | Dampens chromosome oscillations; aligns chromosomes at the metaphase plate |
| **MCAK, KIF2A** | Kinesin-13, depolymerases | Error correction (MCAK) and minus-end depolymerization and flux (KIF2A) |

**Force-balance model of bipolarity:** Eg5 produces outward force between antiparallel microtubules from opposite poles. This is opposed by inward forces from HSET and dynein, which pull poles together and focus minus ends. Experiments inhibiting Eg5 (for example, with monastrol or STLC) produce **monopolar spindles** ("monoasters"). Removing both Eg5 and HSET activity can partially restore bipolarity in some cells, which shows the importance of the balance and not the absolute amount of force [Inference: restoration depends on the cell line and on KIF15 activity].

#### Poleward flux and spindle length

Tubulin subunits add at kinetochore plus ends and are removed at minus ends near the poles, producing **poleward flux**. This is observed in metaphase spindles (typical rates around 0.5 to 2 µm/min, depending on the system). It is driven partly by Eg5-dependent sliding and by minus-end depolymerization by KIF2A. Steady-state spindle length is thought to reflect a balance of microtubule nucleation, dynamics, and motor-driven sliding. Spindle size scales with cell size in embryos, but the underlying mechanism is debated [Inference].

### Centromeres

The kinetochore is built on the **centromere**, a chromosomal region defined primarily epigenetically in most eukaryotes by the histone H3 variant **CENP-A** (CENH3).

| Feature | Detail |
| --- | --- |
| **Specification** | CENP-A nucleosomes mark the functional centromere. Newly made CENP-A is loaded once per cycle in early G1 by the **HJURP** chaperone with the **Mis18 complex**, under CDK control |
| **DNA** | Human centromeres are built on α-satellite DNA (171 bp monomers in higher-order repeats), spanning from hundreds of kilobases to several megabases, but sequence is neither necessary nor sufficient for centromere identity [Inference: neocentromeres can form on non-satellite DNA] |
| **Point centromeres** | Budding yeast: a ~125 bp sequence (CDEI, CDEII, CDEIII) wraps one CENP-A (Cse4) nucleosome, and one microtubule binds each kinetochore |
| **Regional centromeres** | Fission yeast and most metazoans: large domains, with multiple microtubules per kinetochore (fission yeast about 2 to 4, humans about 15 to 25) |
| **Holocentric chromosomes** | In some species (for example, *C. elegans*), kinetochores assemble along the entire chromosome length |
| **Inner centromere** | The region between sister kinetochores, enriched in cohesin, shugoshin–PP2A, and the CPC |

### Kinetochore Architecture

The kinetochore is a multiprotein assembly (well over 100 proteins when regulators are included) with a modular organization.

#### Inner kinetochore: the constitutive centromere-associated network (CCAN)

The CCAN is present at centromeres throughout the cell cycle and contacts CENP-A chromatin and nearby DNA.

| Component | Role |
| --- | --- |
| **CENP-C** | Binds CENP-A nucleosomes directly; recruits the Mis12 complex (outer kinetochore) |
| **CENP-N** | Reads the CENP-A nucleosome |
| **CENP-L/N, CENP-H/I/K/M, CENP-O/P/Q/U/R** | CCAN subcomplexes that form a clamp-like inner kinetochore platform |
| **CENP-T/W/S/X** | Histone-fold complex that contacts DNA; the long CENP-T N-terminal tail recruits Ndc80 directly |

There are two parallel routes from the centromere to the microtubule-binding Ndc80 complex: via **CENP-C → Mis12 complex → Ndc80** and via **CENP-T → Ndc80**.

#### Outer kinetochore: the KMN network

| Component | Role |
| --- | --- |
| **KNL1 (with Zwint)** | Scaffold with MELT motifs (phosphorylated by Mps1) that recruit BUB1–BUB3; also binds PP1 and microtubules weakly |
| **Mis12 complex (MIND)** | Four-subunit bridge linking the inner kinetochore (CENP-C) to KNL1 and Ndc80 |
| **Ndc80 complex** | Heterotetramer (Hec1/Ndc80, Nuf2, Spc24, Spc25), a ~60 nm rod. The Hec1 N-terminal tail and calponin-homology domain bind the microtubule lattice |

#### Microtubule coupling accessories

| Factor | Organisms | Function |
| --- | --- | --- |
| **Ska complex** (Ska1/2/3) | Metazoans | Tracks depolymerizing microtubule ends; strengthens Ndc80 coupling; promotes silencing of the SAC via PP1 recruitment |
| **Dam1/DASH complex** | Budding yeast and some fungi | Ring- or spiral-forming oligomer encircling the microtubule; couples to depolymerizing ends |
| **Astrin–SKAP** | Metazoans | Stabilizes end-on attachments and supports bi-orientation |
| **CENP-E** | Metazoans | Kinesin-7 at the kinetochore (also in the fibrous corona) |
| **Dynein–dynactin** | Metazoans | Initial lateral capture, poleward transport, and SAC protein stripping |

#### Fibrous corona

An unattached kinetochore expands a crescent-shaped, filamentous **fibrous corona**, built on the **RZZ complex (ROD–ZW10–Zwilch)**, **Spindly**, **dynein–dynactin**, **CENP-E**, **CENP-F**, and the checkpoint proteins **Mad1–Mad2**. The expanded corona increases the cross-sectional capture area for microtubules and amplifies SAC signaling. After end-on attachment, dynein strips corona components (including Mad1–Mad2) toward the poles, and the corona compacts.

### Kinetochore Assembly and Regulation Through the Cycle

| Phase | Event |
| --- | --- |
| **Early G1** | CENP-A deposition (HJURP, Mis18 complex) |
| **Interphase** | CCAN is assembled at centromeres. Outer kinetochore proteins are largely absent in vertebrates (they are partly present in yeast) |
| **G2 to prophase** | CDK1 phosphorylation of CENP-T and Mis12 complex stimulates recruitment of Ndc80 and the KMN network; kinases PLK1, Aurora B and Mps1 localize |
| **Prometaphase** | Mature kinetochore captures microtubules; corona expands on unattached kinetochores |
| **Metaphase** | Attachments stabilized; corona and SAC proteins removed from attached kinetochores |
| **Mitotic exit** | CDK1 inactivation and phosphatase action disassemble the outer kinetochore; the CCAN persists |

### Microtubule Attachment and Error Correction

#### Capture and maturation

1. **Lateral capture.** A kinetochore first binds the side of a microtubule (mediated by the fibrous corona, dynein and CENP-E). Dynein transports the chromosome toward the pole.
2. **Congression.** CENP-E, chromokinesins, and K-fiber dynamics move chromosomes toward the spindle equator. Chromosomes that are bi-oriented near the equator often congress by coordinated K-fiber depolymerization and polymerization.
3. **End-on conversion.** Lateral attachments convert to **end-on attachments**, in which kinetochore microtubule plus ends terminate at the Ndc80 interface and are coupled to polymer dynamics (Ndc80 with Ska or Dam1).
4. **Bi-orientation.** Sister kinetochores attach to microtubules from opposite poles (**amphitelic** attachment), generating tension across the sisters (they are pulled apart against cohesion).

| Attachment | Description | Fate |
| --- | --- | --- |
| **Unattached** | No microtubule binding | Activates the SAC |
| **Monotelic** | Only one sister kinetochore attached | Normal intermediate; SAC remains active |
| **Amphitelic** | Sisters attached to opposite poles | Correct; stabilized by tension |
| **Syntelic** | Both sisters attached to the same pole | Low tension; corrected by Aurora B |
| **Merotelic** | One kinetochore attached to both poles | Generates tension, so not efficiently corrected or sensed by the SAC; causes lagging chromosomes |

#### Aurora B and the tension-sensing logic

Aurora B phosphorylates outer kinetochore substrates, most importantly the **Hec1/Ndc80 N-terminal tail** (several serine/threonine residues), plus KNL1, Dsn1 (in the Mis12 complex), and Ska. Phosphorylation introduces negative charge that reduces the affinity of Ndc80 for the negatively charged microtubule lattice, so the attachment is released.

Aurora B is concentrated at the inner centromere by two histone-directed pathways:

- **Haspin** phosphorylates histone H3 at Thr3, which is read by Survivin of the CPC.
- **BUB1** phosphorylates histone H2A at Thr120, which recruits **shugoshin (SGO1)** and thereby the CPC.

The prevailing "spatial separation" model proposes that tension pulls the outer kinetochore away from Aurora B at the inner centromere, so outer kinetochore substrates are dephosphorylated by **PP1** (recruited to KNL1) and **PP2A-B56** (recruited to BubR1), stabilizing the attachment. Without tension, substrates remain near the kinase and are phosphorylated, which releases the attachment and gives another opportunity to attach correctly. Other models invoke conformational changes within the kinetochore, and the CPC's dynamic localization. The relative weight of each is an active research question [Inference].

A simple descriptive model of a phosphorylation gradient emanating from a localized kinase with diffusion coefficient $D$ and phosphatase-driven decay rate $k$ gives:

$$\phi(x) = \phi_0\, e^{-x/\lambda},\qquad \lambda = \sqrt{\frac{D}{k}}$$

where $x$ is the distance from the kinase source and $\lambda$ is the gradient decay length. This only illustrates why substrate phosphorylation can depend steeply on position. Real Aurora B activity depends on clustering, autoactivation and local phosphatase activity.

#### Tension and attachment lifetime

Isolated yeast kinetochore–microtubule attachments become more stable under increasing tension (a catch-bond-like behavior), and in vivo attachments lacking tension are less stable. A generic slip-bond description of detachment under force $F$ is the Bell model:

$$k_{\text{off}}(F) = k_0\, e^{F\delta/k_B T}$$

Because kinetochore attachments show the opposite trend within a range of forces (stabilization with load), they are not accurately described by a simple slip bond. Phosphoregulation by Aurora B adds a second, independent tension-dependent control layer [Inference: the quantitative balance between intrinsic mechanics and phosphoregulation varies among systems].

```mermaid
flowchart TD
    A["Kinetochore microtubule attachment forms"] --> B{"Tension across sister kinetochores?"}
    B -- "Yes: amphitelic" --> C["Outer kinetochore pulled away from inner centromere Aurora B"]
    C --> D["Substrates dephosphorylated by PP1 and PP2A-B56"]
    D --> E["Ndc80 affinity high: attachment stabilized"]
    E --> F["Dynein strips Mad1-Mad2 and corona; SAC signal silenced"]
    B -- "No: syntelic or unattached" --> G["Aurora B phosphorylates Ndc80 tail and other substrates"]
    G --> H["Microtubule affinity drops: attachment released"]
    H --> A
```

### Force Generation at the Kinetochore

- **Depolymerization-coupled pulling:** As a kinetochore microtubule plus end depolymerizes, the Ndc80 and Ska or Dam1 couplers hold on and convert polymer disassembly into poleward force. Individual depolymerizing microtubules can generate forces in the range of tens of piconewtons in vitro [Inference: values depend on the experimental setup].
- **Directional instability:** Kinetochores switch between poleward and anti-poleward movement as their K-fibers alternate between shortening and elongating. Kinetochores on sister chromatids are coupled, so one sister is in a poleward phase while the other is in an away-from-pole phase, producing oscillation about the plate.
- **Polar ejection forces** from chromokinesins and microtubule polymerization pushing against chromosome arms.
- **Inter-kinetochore distance** (also called the sister kinetochore stretch) increases with tension and is widely used as a readout. In many human cell lines it is smaller in the absence of tension and larger, roughly in the range of 1 µm, when bi-oriented [Inference: absolute values depend on the cell line and measurement method].

### The Spindle Assembly Checkpoint at the Kinetochore

The **spindle assembly checkpoint (SAC)** is the surveillance pathway that delays anaphase until all kinetochores are attached. It acts through a kinetochore-catalyzed signal.

1. **Mps1** phosphorylates MELT motifs in KNL1, recruiting **BUB3–BUB1** (and BUBR1).
2. BUB1 and Mps1 help recruit **Mad1–Mad2**. The Mad1–Mad2 complex converts open Mad2 to closed Mad2 (C-Mad2).
3. C-Mad2 binds **Cdc20** and assembles with **BubR1–Bub3** into the **mitotic checkpoint complex (MCC)**, which inhibits **APC/C–Cdc20**, the ubiquitin ligase that would otherwise degrade securin and cyclin B and trigger anaphase.
4. When attachments form, Mps1 is displaced from the kinetochore, PP1 and PP2A-B56 reverse the phosphorylation, dynein strips Mad1–Mad2, and **TRIP13 with p31comet** disassembles the existing MCC.

A single unattached kinetochore can in principle delay anaphase, though the checkpoint's strength is reduced when only some kinetochores are unattached, and merotelic attachments are poorly detected [Inference: sensitivity varies by cell type].

### Kinetochore Differences Across Organisms

| Organism | Centromere and kinetochore features |
| --- | --- |
| **Budding yeast** | Point centromere, one Cse4 nucleosome, one microtubule per kinetochore, Dam1/DASH ring, closed mitosis, kinetochores stay attached to microtubules for most of the cycle |
| **Fission yeast** | Regional centromeres with heterochromatin flanks, ~2 to 4 microtubules per kinetochore |
| ***Drosophila*** | Regional centromeres; centrosome-independent pathways are prominent; CENP-A is called CID |
| ***C. elegans*** | Holocentric chromosomes; kinetochores assemble along chromosome length; mitotic cells use KNL-1 and the NDC-80 complex |
| **Vertebrates** | Regional centromeres, multi-microtubule kinetochores, CCAN, Ska, fibrous corona |
| **Trypanosomatids** | Unconventional kinetochore (KKT proteins) lacking most canonical components [Inference: still being characterized] |
| **Meiosis** | In meiosis I, sister kinetochores co-orient to attach to the same pole (mediated by monopolin in budding yeast and by other factors in other species), and centromeric cohesion is protected by shugoshin until meiosis II |

### Diagram: Layered Kinetochore Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" font-family="Arial, Helvetica, sans-serif">
<title>Layered Architecture of a Kinetochore (svg_diagram)</title>
<rect x="0" y="0" width="900" height="520" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Layered Architecture of a Kinetochore (svg_diagram)</text>
<rect x="275" y="45" width="50" height="55" fill="#d9ecd9" stroke="#2a8a2a" stroke-width="1.5" />
<path d="M 275 100 C 268 112, 262 118, 258 124" fill="none" stroke="#2a8a2a" stroke-width="2" />
<path d="M 285 100 C 283 112, 281 118, 280 124" fill="none" stroke="#2a8a2a" stroke-width="2" />
<path d="M 315 100 C 317 112, 319 118, 320 124" fill="none" stroke="#2a8a2a" stroke-width="2" />
<path d="M 325 100 C 332 112, 338 118, 342 124" fill="none" stroke="#2a8a2a" stroke-width="2" />
<text x="20" y="76" font-size="11" fill="#333333">Microtubule (plus end)</text>
<line x1="150" y1="72" x2="273" y2="72" stroke="#888888" stroke-width="1" />
<line x1="245" y1="118" x2="245" y2="170" stroke="#3a6db5" stroke-width="4" />
<line x1="300" y1="125" x2="300" y2="170" stroke="#3a6db5" stroke-width="4" />
<line x1="355" y1="118" x2="355" y2="170" stroke="#3a6db5" stroke-width="4" />
<circle cx="245" cy="116" r="6" fill="#7aa6e0" stroke="#3a6db5" />
<circle cx="300" cy="123" r="6" fill="#7aa6e0" stroke="#3a6db5" />
<circle cx="355" cy="116" r="6" fill="#7aa6e0" stroke="#3a6db5" />
<ellipse cx="400" cy="132" rx="16" ry="9" fill="#d9c3ee" stroke="#8a3a8a" />
<text x="20" y="142" font-size="11" fill="#333333">Ndc80 complex rods</text>
<line x1="125" y1="138" x2="237" y2="138" stroke="#888888" stroke-width="1" />
<text x="400" y="152" text-anchor="middle" font-size="9" fill="#444444">Ska</text>
<rect x="180" y="172" width="240" height="34" rx="6" fill="#cfe3ff" stroke="#3a6db5" />
<text x="300" y="194" text-anchor="middle" font-size="11" fill="#222222">KMN: KNL1, Mis12c, Ndc80c base</text>
<rect x="180" y="214" width="240" height="40" rx="6" fill="#ffe9a8" stroke="#b58a00" />
<text x="300" y="231" text-anchor="middle" font-size="10.5" fill="#222222">CCAN: CENP-C, CENP-T/W/S/X,</text>
<text x="300" y="245" text-anchor="middle" font-size="10.5" fill="#222222">CENP-N/L, CENP-H/I/K/M</text>
<line x1="180" y1="285" x2="420" y2="285" stroke="#555555" stroke-width="2" />
<circle cx="196" cy="285" r="11" fill="#bbbbbb" stroke="#777777" />
<circle cx="226" cy="285" r="11" fill="#d9534f" stroke="#a02020" />
<circle cx="256" cy="285" r="11" fill="#d9534f" stroke="#a02020" />
<circle cx="286" cy="285" r="11" fill="#d9534f" stroke="#a02020" />
<circle cx="316" cy="285" r="11" fill="#bbbbbb" stroke="#777777" />
<circle cx="346" cy="285" r="11" fill="#d9534f" stroke="#a02020" />
<circle cx="376" cy="285" r="11" fill="#d9534f" stroke="#a02020" />
<circle cx="406" cy="285" r="11" fill="#bbbbbb" stroke="#777777" />
<text x="20" y="289" font-size="11" fill="#333333">CENP-A chromatin</text>
<line x1="125" y1="285" x2="183" y2="285" stroke="#888888" stroke-width="1" />
<rect x="170" y="320" width="125" height="110" rx="40" fill="#fde2e2" stroke="#b03030" stroke-width="1.5" />
<rect x="305" y="320" width="125" height="110" rx="40" fill="#fde2e2" stroke="#b03030" stroke-width="1.5" />
<ellipse cx="300" cy="347" rx="50" ry="17" fill="#f6b8b8" stroke="#b03030" />
<text x="300" y="351" text-anchor="middle" font-size="10" fill="#222222">Inner centromere</text>
<text x="20" y="378" font-size="11" fill="#333333">Sister chromatids</text>
<line x1="125" y1="374" x2="168" y2="374" stroke="#888888" stroke-width="1" />
<text x="300" y="452" text-anchor="middle" font-size="10.5" fill="#444444">Held together by cohesin; protected at the centromere by shugoshin-PP2A</text>
<rect x="470" y="55" width="410" height="60" rx="8" fill="#f7f0e6" stroke="#c77b2a" />
<text x="480" y="75" font-size="11" font-weight="bold" fill="#222222">Fibrous corona (unattached kinetochores)</text>
<text x="480" y="92" font-size="10.5" fill="#333333">RZZ, Spindly, dynein-dynactin, CENP-E, CENP-F, Mad1-Mad2;</text>
<text x="480" y="106" font-size="10.5" fill="#333333">expands to capture microtubules and amplify SAC signaling</text>
<line x1="470" y1="85" x2="424" y2="178" stroke="#c77b2a" stroke-width="1.4" stroke-dasharray="5,3" marker-end="url(#k1)" />
<rect x="470" y="125" width="410" height="60" rx="8" fill="#f9e6f9" stroke="#8a3a8a" />
<text x="480" y="145" font-size="11" font-weight="bold" fill="#222222">Aurora B (chromosomal passenger complex)</text>
<text x="480" y="162" font-size="10.5" fill="#333333">Phosphorylates the Ndc80 tail; releases attachments that</text>
<text x="480" y="176" font-size="10.5" fill="#333333">lack tension</text>
<line x1="470" y1="150" x2="364" y2="132" stroke="#8a3a8a" stroke-width="1.4" stroke-dasharray="5,3" marker-end="url(#k1)" />
<rect x="470" y="195" width="410" height="60" rx="8" fill="#eaf4ff" stroke="#3a6db5" />
<text x="480" y="215" font-size="11" font-weight="bold" fill="#222222">Mps1 and BUB1-BUB3</text>
<text x="480" y="232" font-size="10.5" fill="#333333">Mps1 phosphorylates KNL1 MELT motifs; BUB complexes recruit</text>
<text x="480" y="246" font-size="10.5" fill="#333333">Mad1-Mad2 and build the mitotic checkpoint complex</text>
<line x1="470" y1="225" x2="424" y2="190" stroke="#3a6db5" stroke-width="1.4" stroke-dasharray="5,3" marker-end="url(#k1)" />
<rect x="470" y="265" width="410" height="60" rx="8" fill="#eaf6ea" stroke="#6a9a6a" />
<text x="480" y="285" font-size="11" font-weight="bold" fill="#222222">PP1 and PP2A-B56 phosphatases</text>
<text x="480" y="302" font-size="10.5" fill="#333333">Recruited via KNL1 and BubR1; reverse kinase marks to</text>
<text x="480" y="316" font-size="10.5" fill="#333333">stabilize tension-bearing attachments and silence the SAC</text>
<line x1="470" y1="295" x2="424" y2="200" stroke="#6a9a6a" stroke-width="1.4" stroke-dasharray="5,3" marker-end="url(#k1)" />
<rect x="470" y="335" width="410" height="60" rx="8" fill="#fde2e2" stroke="#b03030" />
<text x="480" y="355" font-size="11" font-weight="bold" fill="#222222">Inner centromere targeting of Aurora B</text>
<text x="480" y="372" font-size="10.5" fill="#333333">Haspin (H3 Thr3 phosphorylation) and BUB1 (H2A Thr120</text>
<text x="480" y="386" font-size="10.5" fill="#333333">phosphorylation, then shugoshin) concentrate the CPC</text>
<line x1="470" y1="365" x2="352" y2="349" stroke="#b03030" stroke-width="1.4" stroke-dasharray="5,3" marker-end="url(#k1)" />

<text x="450" y="490" text-anchor="middle" font-size="10.5" fill="`#555555`">Schematic only: one sister kinetochore shown for clarity, proportions and copy numbers are not to scale.</text>

<text x="450" y="506" text-anchor="middle" font-size="10.5" fill="`#555555`">Red circles: CENP-A nucleosomes. Grey circles: canonical H3 nucleosomes. Dashed arrows: regulators acting on a layer.</text>

</svg>

### Spindle Assembly Checkpoints and Anaphase: Connection to Spindle Function

Once all kinetochores are bi-oriented and the SAC is silenced, **APC/C–Cdc20** ubiquitinates **securin** and **cyclin B**, activating **separase**, which cleaves the Scc1/RAD21 subunit of cohesin and releases sister chromatids. K-fibers then shorten (anaphase A), and the spindle elongates through interpolar sliding and cortical pulling on astral microtubules (anaphase B). The **central spindle** forms from antiparallel interpolar bundles crosslinked by PRC1 and KIF4A and organizes cytokinesis.

### Quantitative Example: Reach of Dynamic Microtubules

The spindle must produce microtubules that can span the distance from poles to chromosomes. The steady-state mean length $\ell$ from the Dogterom–Leibler model gives the probability that a microtubule reaches a given distance $d$ in steady state:

$$P(L \ge d) = e^{-d/\ell}$$

**Example: Mean length and reach probability for different dynamics (Python)**

```python
import math

def mean_length(vg, vs, fc, fr):
    """Dogterom-Leibler mean length (um) of a dynamic microtubule.
    vg, vs: growth / shrinkage speeds (um/min)
    fc, fr: catastrophe / rescue frequencies (1/min)
    Returns math.inf in the unbounded-growth regime."""
    denom = vs * fc - vg * fr
    if denom <= 0:
        return math.inf
    return vg * vs / denom

# Illustrative parameters (not fitted to a specific cell type)
scenarios = {
    "Scenario A (baseline mitotic-like)":          dict(vg=10.0, vs=20.0, fc=2.0, fr=1.0),
    "Scenario B (catastrophe halved near chromatin)": dict(vg=10.0, vs=20.0, fc=1.0, fr=1.0),
    "Scenario C (catastrophe 0.4 per min)":        dict(vg=10.0, vs=20.0, fc=0.4, fr=1.0),
}

for name, params in scenarios.items():
    ell = mean_length(**params)
    print(name)
    if math.isinf(ell):
        print("  net growth regime: no steady-state length")
        continue
    print(f"  mean length = {ell:.2f} um")
    for d in (5, 10, 15, 20):
        print(f"  P(L >= {d:>2} um) = {math.exp(-d / ell):.3f}")
```

**Output**



```
Scenario A (baseline mitotic-like)
  mean length = 6.67 um
  P(L >=  5 um) = 0.472
  P(L >= 10 um) = 0.223
  P(L >= 15 um) = 0.105
  P(L >= 20 um) = 0.050
Scenario B (catastrophe halved near chromatin)
  mean length = 20.00 um
  P(L >=  5 um) = 0.779
  P(L >= 10 um) = 0.607
  P(L >= 15 um) = 0.472
  P(L >= 20 um) = 0.368
Scenario C (catastrophe 0.4 per min)
  net growth regime: no steady-state length
```

Halving the catastrophe frequency triples the mean length and raises the probability of reaching a target 10 µm away from about 22% to about 61%. This illustrates why local microtubule stabilization near chromosomes (for example, by RanGTP-released factors and the CPC) can bias capture. Scenario C shows the transition to unbounded growth when $v_s f_c \le v_g f_r$. The model ignores nucleation timing, microtubule crowding, force, and the effect of capture, so it provides intuition and not quantitative prediction.

### Spindle and Kinetochore Dysfunction

| Defect | Consequence |
| --- | --- |
| **Loss of Eg5 activity** | Monopolar spindles; prometaphase arrest |
| **Extra centrosomes** | Multipolar spindles, or clustered spindles with higher merotelic attachment rates |
| **Merotelic attachments** | Lagging chromosomes at anaphase; micronuclei; aneuploidy |
| **Reduced Aurora B activity** | Persistent erroneous attachments; chromosome missegregation; cytokinesis failure |
| **Hyperstable kinetochore–microtubule attachments** (for example, reduced MCAK or Aurora B function) | Errors not corrected, increased chromosomal instability |
| **Weak SAC (BUBR1, MAD2 deficits)** | Premature anaphase and aneuploidy |
| **Kinetochore component loss** (for example, CENP-A, CENP-C, Ndc80 depletion) | Failure to attach; mitotic arrest or catastrophic missegregation |
| **Spindle assembly factor loss** (TPX2, augmin) | Reduced spindle microtubule density; defective spindle |

### Disease and Pharmacology

| Topic | Details |
| --- | --- |
| **Chromosomal instability (CIN) and aneuploidy** | Persistent missegregation is common in tumors. Merotelic attachments, hyperstable microtubules, SAC weakness and centrosome amplification all contribute |
| **Mosaic variegated aneuploidy (MVA)** | Biallelic mutations in *BUB1B* (BUBR1), *CEP57*, and *TRIP13* cause MVA syndrome (aneuploidy mosaicism and predisposition to childhood cancer) |
| **Primary microcephaly** | Mutations in centrosome and spindle genes (*ASPM*, *CDK5RAP2*, *CENPJ*, *STIL*, *WDR62*) impair neural progenitor divisions |
| **Overexpression in cancer** | NDC80 (HEC1), Aurora kinases, PLK1, PLK4 and Eg5 are overexpressed in various tumors, and high expression often correlates with poor prognosis [Inference: associations vary by tumor type] |
| **Microtubule poisons** | Taxanes (paclitaxel, docetaxel) stabilize microtubules. Vinca alkaloids (vincristine, vinblastine) and eribulin suppress dynamics or polymerization. Colchicine and nocodazole prevent polymerization. At low clinical doses, suppression of microtubule dynamics is thought to contribute to mitotic arrest and to multipolar divisions [Inference: the relative contribution of mitotic versus interphase effects is debated] |
| **Eg5 inhibitors** | Monastrol (research tool), STLC, ispinesib and filanesib. They generate monopolar spindles, but clinical efficacy has been limited [Inference: resistance via KIF15 is one proposed mechanism] |
| **Aurora kinase inhibitors** | Alisertib (Aurora A), barasertib (Aurora B), others; clinical status varies |
| **PLK1 and PLK4 inhibitors** | Volasertib and onvansertib (PLK1); centrinone (a research PLK4 inhibitor that blocks centriole duplication) and CFI-400945 (PLK4, clinical investigation) |
| **MPS1 and CENP-E inhibitors** | MPS1 inhibitors abrogate the SAC and cause premature mitotic exit. GSK923295 inhibits CENP-E. Their clinical development status varies |

Drug approvals, indications and risks change over time, so verify current guidance for any specific agent.

### Experimental Approaches

| Question | Method | Readout |
| --- | --- | --- |
| Spindle morphology | Immunofluorescence for α-tubulin, γ-tubulin, NuMA, pericentrin; super-resolution microscopy (SIM, STED, expansion microscopy) | Pole number, spindle length, microtubule density |
| Live spindle dynamics | Time-lapse with SiR-tubulin, GFP-tubulin, histone H2B-fluorescent protein | Time from nuclear envelope breakdown to anaphase, spindle length |
| Microtubule dynamics | EB1/EB3 comet tracking; TIRF microscopy of purified microtubules | Growth speed, catastrophe and rescue frequencies |
| Poleward flux | Photoactivation or photobleaching marks on tubulin | Flux rate |
| K-fiber stability | Cold-stable microtubule assay; calcium or cold treatment | Fraction of kinetochore microtubules |
| Attachment state and tension | Inter-kinetochore distance (CENP-A or CENP-C paired with Hec1/CENP-T), phospho-Hec1 antibodies, BubR1/Mad2 staining | Attachment status |
| Kinetochore composition | Immunofluorescence; proximity labeling (BioID, APEX); cryo-EM; mass spectrometry | Composition and architecture |
| Mechanical properties | Laser ablation of K-fibers, optical tweezers, micromanipulation | Force, stiffness, attachment strength |
| Reconstitution | *Xenopus* egg extracts; purified yeast kinetochores bound to microtubules; reconstituted CCAN–CENP-A complexes | Minimal requirements for assembly and force coupling |
| Gene function | siRNA, CRISPR, auxin-inducible degrons, chemical-genetic kinase alleles | Phenotypes (monopolar spindles, lagging chromosomes) |
| Synchronization | Nocodazole or STLC arrest and release, RO-3306 (CDK1 inhibitor) | Enriched mitotic populations |
| SAC function | Nocodazole challenge with live imaging | Mitotic duration, slippage |

**Typical phenotypes**

- **Monastrol/STLC or Eg5 loss:** monoaster spindles with chromosomes in a rosette.
- **Ndc80 or Hec1 depletion:** failure of end-on attachment, mitotic arrest with misaligned chromosomes.
- **CENP-E inhibition:** polar chromosomes that fail to congress while most chromosomes align.
- **Aurora B inhibition:** attachment errors, with cells exiting mitosis without proper division.
- **Augmin depletion:** reduced spindle microtubule density and slower spindle assembly.

### Common Pitfalls and Misconceptions

- **Spindles do not simply grow from the poles outward.** Branching and chromatin-mediated nucleation make a substantial contribution, and these produce microtubules throughout the spindle.
- **Kinetochores are not mere "attachment points".** They also sense tension, generate force, couple to dynamics, and run the SAC.
- **Tension and attachment are not the same thing.** Merotelic attachments are attached and under tension but are wrong. Syntelic attachments are attached but lack tension.
- **Aurora B does not simply block all attachments.** It biases against low-tension attachments, and phosphatases ensure that tension-bearing attachments are stabilized.
- **The centromere is defined epigenetically in most species.** DNA sequence alone does not determine kinetochore assembly.
- **CCAN is constitutive but the outer kinetochore is not (in vertebrates).** Outer layer assembly is cell-cycle regulated.
- **Open and closed mitosis differ.** In yeasts with closed mitosis, spindles form inside an intact nucleus, and the kinetochore is attached to microtubules for most of the cell cycle.
- **Single-model explanations are rare.** Spindle assembly, error correction and SAC silencing each combine several parallel mechanisms, and their relative weight depends on species and cell type.

**Conclusion**

The mitotic spindle and kinetochores form an integrated system that builds a bipolar microtubule array, links each chromosome to it through the CENP-A-based inner kinetochore and the KMN outer kinetochore, corrects erroneous attachments by tension-sensitive phosphoregulation (Aurora B, PP1, PP2A-B56), and reports attachment status to the spindle assembly checkpoint. Spindle assembly draws on centrosomal, RanGTP-driven, augmin-dependent branching, and kinetochore-driven nucleation, organized by opposing motors. Faults in these pathways cause aneuploidy and developmental disease, and they underlie the action of several antimitotic drugs.

**Next Steps**

- Centromere identity: CENP-A deposition, HJURP, Mis18 complex, and neocentromeres
- Kinetochore–microtubule coupling mechanics: Ndc80, Ska, Dam1/DASH, and catch-bond behavior
- The spindle assembly checkpoint: MCC assembly, Mad1–Mad2 template, TRIP13/p31comet
- Aurora B, CPC localization, and tension-sensing models
- Microtubule nucleation: γ-TuRC structure, augmin, and branching
- Motor proteins in the spindle: kinesin families and dynein–NuMA
- Centrosome duplication, PLK4, and centrosome amplification in cancer
- Acentrosomal spindle assembly in oocytes and plants
- Meiotic kinetochore orientation: monopolin and shugoshin
- Chromosomal instability, merotelic attachments, and micronuclei
- Antimitotic drugs: taxanes, vinca alkaloids, Eg5, Aurora, PLK and MPS1 inhibitors
- Chromosome congression and anaphase mechanics