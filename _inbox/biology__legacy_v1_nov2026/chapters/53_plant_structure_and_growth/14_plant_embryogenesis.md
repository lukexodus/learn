## Plant Embryogenesis


### Overview

**Plant embryogenesis** is the developmental program by which a single totipotent cell, normally the zygote, becomes a multicellular **embryo**. The embryo has a defined body plan: a shoot–root axis, one or more seed leaves (**cotyledons**), two **apical meristems** (the stem-cell-bearing growth centers at the shoot tip and root tip), and the three basic tissue systems (dermal, ground, and vascular). In seed plants the embryo is the first stage of the diploid **sporophyte** generation. It develops inside a **seed**, which also contains nutritive tissue (endosperm or a gametophyte-derived tissue) and a protective seed coat.

Angiosperms undergo **double fertilization**. Two sperm cells from one pollen tube each fuse with a different cell of the female gametophyte (the **embryo sac**). One sperm fertilizes the egg cell to give the diploid zygote. The other fertilizes the central cell to give the triploid primary endosperm nucleus. Embryo, endosperm, and maternal seed coat therefore develop together as one coordinated organ.

The best-characterized model is the eudicot *Arabidopsis thaliana* (Brassicaceae). Its embryos show a highly regular division pattern and are accessible to genetics and live imaging. Cereals such as maize and rice are the main monocot models, and conifers such as *Pinus* represent gymnosperm embryogenesis.

**Key Points**

- Embryogenesis has two broad phases: **morphogenesis** (pattern formation and organ initiation) and **maturation** (storage reserve accumulation, acquisition of desiccation tolerance, and dormancy).
- The zygote divides asymmetrically. The small apical cell forms most of the embryo proper, and the large basal cell forms the **suspensor** plus the **hypophysis**, the precursor of the root stem-cell organizer.
- Body-plan axes are established stepwise: apical–basal polarity, radial patterning (protoderm, ground tissue, vascular tissue), then bilateral symmetry with two cotyledons.
- Auxin transport and signaling (PIN efflux carriers, MONOPTEROS/ARF5, BODENLOS/IAA12) are central to axis formation and root-pole specification.
- Stem-cell niches are installed early. The shoot niche uses WUSCHEL and SHOOTMERISTEMLESS. The root niche uses PLETHORA and WOX5 in the quiescent center.
- Maturation is driven by a B3-domain and NF-Y transcription factor network (LEC1, ABI3, FUS3, LEC2, together called LAFL) and by abscisic acid.
- Endosperm and seed coat actively regulate embryo growth through signaling, imprinting, and resource supply.
- Embryogenic potential is not restricted to the zygote. Somatic cells and microspores can be induced to form embryos in vitro, which underpins plant biotechnology.
- Numerical timings and cell counts are approximate and vary with species, ecotype, and growth conditions.

### Terminology and Concepts

| Term | Meaning |
| --- | --- |
| Ovule | Structure containing the female gametophyte, surrounded by the nucellus and integuments; develops into the seed after fertilization |
| Embryo sac (female gametophyte) | Haploid structure inside the ovule that contains the egg cell, synergids, central cell, and antipodals |
| Egg apparatus | The egg cell together with its two flanking synergid cells at the micropylar pole |
| Micropyle / chalaza | Opening in the integuments through which the pollen tube enters / the opposite (basal) end of the ovule |
| Double fertilization | Two fertilization events: sperm + egg gives the zygote, sperm + central cell gives the endosperm |
| Zygote | Diploid cell formed by egg–sperm fusion |
| Proembryo | Early multicellular stage before organ primordia are distinct |
| Embryo proper | The portion of the embryo that forms the seedling, derived from the apical cell |
| Suspensor | File of cells derived from the basal cell that anchors the embryo and conveys nutrients and hormones |
| Hypophysis | Uppermost suspensor cell, recruited into the embryo to form the quiescent center and columella stem cells |
| Protoderm | Outermost cell layer of the embryo, precursor of the epidermis |
| Procambium | Inner cell population that gives rise to vascular tissue |
| Cotyledon | Embryonic seed leaf, often a storage and photosynthetic organ |
| Hypocotyl / radicle | Embryonic stem between cotyledons and root / embryonic root |
| Shoot apical meristem (SAM) | Stem-cell region that produces all aerial organs |
| Root apical meristem (RAM) | Stem-cell region at the root tip, with a quiescent center (QC) organizer |
| Endosperm | Nutritive tissue formed from the fertilized central cell, typically triploid |
| Totipotency | Capacity of a cell to regenerate a whole organism |
| Orthodox seed | Seed that tolerates desiccation and remains viable in the dry state |

### Phases of Embryogenesis

Embryo development is commonly described in three overlapping phases.

| Phase | Main processes | Representative features |
| --- | --- | --- |
| Early (pattern formation) | Cell division, axis and tissue specification, organ initiation | Asymmetric zygote division, globular to heart stages, meristem initiation |
| Mid (growth and expansion) | Cell expansion and organ elongation, onset of storage deposition | Torpedo and bent-cotyledon stages, endosperm consumption |
| Late (maturation and desiccation) | Reserve accumulation, LEA protein synthesis, chlorophyll breakdown, water loss | ABA-dependent dormancy, desiccation tolerance, quiescent mature seed |

```mermaid
flowchart TD
    A["Pollination and pollen tube growth"] --> B["Pollen tube discharges two sperm cells"]
    B --> C["Double fertilization"]
    C --> D["Sperm 1 + egg cell gives zygote, 2n"]
    C --> E["Sperm 2 + central cell gives primary endosperm, 3n"]
    D --> F["Zygote elongation and asymmetric division"]
    F --> G["Apical cell gives embryo proper"]
    F --> H["Basal cell gives suspensor and hypophysis"]
    G --> I["Octant, dermatogen, globular stages: radial pattern and protoderm"]
    I --> J["Heart stage: cotyledons, SAM, bilateral symmetry"]
    J --> K["Torpedo and bent-cotyledon stages: organ elongation"]
    K --> L["Maturation: reserves, LEA proteins, ABA, desiccation tolerance"]
    L --> M["Dormant mature seed"]
    E --> N["Syncytial endosperm then cellularization"]
    N -.->|"nutrients and signals"| K
    N -.->|"endosperm largely consumed"| L
```

### Female Gametophyte and Ovule Foundations

#### Formation of the embryo sac

The most common embryo sac type in angiosperms is the **Polygonum type** (monosporic, 8-nucleate, 7-celled). In *Arabidopsis* it forms as follows:

1. A **megaspore mother cell** in the nucellus undergoes meiosis to give four haploid megaspores.
2. Three megaspores degenerate, and the chalazal-most one becomes the functional megaspore.
3. The functional megaspore undergoes three rounds of mitosis without cytokinesis, producing an 8-nucleate syncytium.
4. Nuclei migrate to defined positions and cellularize, giving seven cells: three antipodals, two synergids, one egg cell, and one binucleate central cell.
5. The two polar nuclei of the central cell fuse into one diploid nucleus before fertilization in *Arabidopsis*, and the antipodal cells degenerate around that time.

The diagram shows the mature embryo sac and the two fertilization events.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 440" width="600" height="440" font-family="Arial, Helvetica, sans-serif">
<rect width="600" height="440" fill="#ffffff" />
<text x="300" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Polygonum-Type Embryo Sac and Double Fertilization (svg_diagram)</text>
<rect x="150" y="50" width="220" height="300" rx="100" ry="100" fill="#f1f8e9" stroke="#558b2f" stroke-width="2" />
<ellipse cx="232" cy="90" rx="12" ry="15" fill="#d7ccc8" stroke="#6d4c41" stroke-width="1.5" />
<ellipse cx="260" cy="86" rx="12" ry="15" fill="#d7ccc8" stroke="#6d4c41" stroke-width="1.5" />
<ellipse cx="288" cy="90" rx="12" ry="15" fill="#d7ccc8" stroke="#6d4c41" stroke-width="1.5" />
<circle cx="232" cy="90" r="4" fill="#6d4c41" />
<circle cx="260" cy="86" r="4" fill="#6d4c41" />
<circle cx="288" cy="90" r="4" fill="#6d4c41" />
<ellipse cx="260" cy="190" rx="85" ry="62" fill="#e1f5fe" stroke="#0288d1" stroke-width="2" />
<circle cx="240" cy="200" r="9" fill="#0277bd" />
<circle cx="280" cy="200" r="9" fill="#0277bd" />
<ellipse cx="260" cy="295" rx="22" ry="30" fill="#ffe082" stroke="#f9a825" stroke-width="2" />
<circle cx="260" cy="285" r="7" fill="#f57f17" />
<ellipse cx="220" cy="312" rx="17" ry="26" fill="#ffccbc" stroke="#e64a19" stroke-width="2" />
<ellipse cx="300" cy="312" rx="17" ry="26" fill="#ffccbc" stroke="#e64a19" stroke-width="2" />
<circle cx="220" cy="303" r="5" fill="#bf360c" />
<circle cx="300" cy="303" r="5" fill="#bf360c" />
<rect x="240" y="352" width="40" height="38" fill="#fff3e0" stroke="#8d6e63" stroke-width="1.5" />
<ellipse cx="251" cy="372" rx="8" ry="5" fill="#7e57c2" />
<ellipse cx="269" cy="372" rx="8" ry="5" fill="#7e57c2" />
<line x1="260" y1="356" x2="260" y2="336" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="302" y1="88" x2="380" y2="88" stroke="#777777" />
<text x="385" y="92" font-size="12" fill="#222222">Antipodal cells (3)</text>
<line x1="345" y1="190" x2="380" y2="190" stroke="#777777" />
<text x="385" y="194" font-size="12" fill="#222222">Central cell (2 polar nuclei)</text>
<line x1="317" y1="312" x2="380" y2="312" stroke="#777777" />
<text x="385" y="316" font-size="12" fill="#222222">Synergids (2)</text>
<line x1="244" y1="275" x2="130" y2="275" stroke="#777777" />
<text x="125" y="279" text-anchor="end" font-size="12" fill="#222222">Egg cell</text>
<text x="140" y="62" text-anchor="end" font-size="11" fill="#444444">Chalazal end</text>
<text x="140" y="345" text-anchor="end" font-size="11" fill="#444444">Micropylar end</text>
<text x="290" y="375" font-size="11" fill="#444444">Pollen tube with 2 sperm cells</text>
<text x="300" y="412" text-anchor="middle" font-size="12" fill="#222222">Sperm 1 + egg cell → zygote (2n)</text>
<text x="300" y="430" text-anchor="middle" font-size="12" fill="#222222">Sperm 2 + central cell → primary endosperm nucleus (3n)</text>
</svg>

### Double Fertilization and Zygote Activation

#### Pollen tube guidance and gamete delivery

- The pollen tube grows through the pistil and is guided to the micropyle by signals from the ovule. Cysteine-rich **LURE peptides** secreted by the synergids attract the tube.
- The tube enters one synergid and bursts, releasing two non-motile sperm cells. The receiving synergid degenerates.
- The sperm cells migrate to the gametes. Fusion of sperm with egg and with central cell involves gamete-surface proteins, including the fusogen **HAP2/GCS1** (a class II fusion protein) and other sperm and egg factors.
- Mechanisms limiting the number of sperm and pollen tubes reaching each ovule operate after fertilization. Examples reported in *Arabidopsis* include egg-secreted proteases that degrade attractant peptides.

#### Ploidy and parental dosage

If the egg carries $n_m$ genome copies and the sperm carries $n_p$ copies, then:

$$\text{embryo ploidy} = n_m + n_p, \qquad \text{endosperm ploidy} = 2n_m + n_p$$



$$\text{maternal : paternal genome ratio in endosperm} = 2n_m : n_p$$

In diploid × diploid crosses the endosperm is triploid with a 2:1 maternal-to-paternal ratio. Deviations from this ratio (for example in interploidy crosses) often disturb endosperm development, which is described by the **endosperm balance** concept. Outcomes depend on species and genotype.

#### Maternal-to-zygotic transition

After fertilization the zygote relies initially on stored maternal products. The timing of zygotic genome activation and the relative contribution of maternal and paternal transcripts have been investigated with different methods that reached different conclusions, so this topic remains debated [Unverified in detail].

### Early Embryogenesis in Arabidopsis

The embryo sac is oriented so that the micropylar end faces the pollen tube entry point. The zygote lies near the micropylar end, with its apical (future embryo) end pointing toward the chalaza. The suspensor therefore attaches the embryo to the micropylar maternal tissue.

The diagram shows a schematic series of stages. Structures are not to scale.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="340" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Eudicot Embryo Stages: Schematic Series (svg_diagram)</text>
<ellipse cx="60" cy="150" rx="16" ry="48" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<circle cx="60" cy="122" r="7" fill="#2e7d32" />
<ellipse cx="60" cy="168" rx="9" ry="20" fill="#ffffff" stroke="#81c784" />
<circle cx="170" cy="112" r="22" fill="#a5d6a7" stroke="#2e7d32" stroke-width="2" />
<ellipse cx="170" cy="180" rx="18" ry="42" fill="#cfd8dc" stroke="#546e7a" stroke-width="2" />
<text x="198" y="116" font-size="10" fill="#222222">apical cell</text>
<text x="198" y="184" font-size="10" fill="#222222">basal cell</text>
<path d="M260 100 A30 30 0 0 1 320 100 Z" fill="#a5d6a7" stroke="#2e7d32" stroke-width="2" />
<path d="M260 100 A30 30 0 0 0 320 100 Z" fill="#66bb6a" stroke="#2e7d32" stroke-width="2" />
<line x1="290" y1="70" x2="290" y2="130" stroke="#2e7d32" stroke-width="1.5" />
<rect x="278" y="132" width="24" height="16" fill="#ffb74d" stroke="#e65100" />
<rect x="278" y="148" width="24" height="16" fill="#cfd8dc" stroke="#546e7a" />
<rect x="278" y="164" width="24" height="16" fill="#cfd8dc" stroke="#546e7a" />
<rect x="278" y="180" width="24" height="16" fill="#cfd8dc" stroke="#546e7a" />
<rect x="278" y="196" width="24" height="16" fill="#cfd8dc" stroke="#546e7a" />
<text x="308" y="143" font-size="10" fill="#222222">hypophysis</text>
<text x="308" y="190" font-size="10" fill="#222222">suspensor</text>
<path d="M372 100 A38 38 0 0 1 448 100 Z" fill="#a5d6a7" />
<path d="M372 100 A38 38 0 0 0 448 100 Z" fill="#66bb6a" />
<circle cx="410" cy="100" r="38" fill="none" stroke="#1b5e20" stroke-width="3" />
<ellipse cx="410" cy="147" rx="16" ry="8" fill="#ffb74d" stroke="#e65100" />
<rect x="398" y="157" width="24" height="16" fill="#cfd8dc" stroke="#546e7a" />
<rect x="398" y="173" width="24" height="16" fill="#cfd8dc" stroke="#546e7a" />
<rect x="398" y="189" width="24" height="16" fill="#cfd8dc" stroke="#546e7a" />
<path d="M530 150 L498 112 C482 90 494 62 516 68 C524 70 528 76 530 80 C532 76 536 70 544 68 C566 62 578 90 562 112 Z" fill="url(#domains)" stroke="#2e7d32" stroke-width="2" />
<circle cx="530" cy="92" r="4" fill="#1b5e20" />
<ellipse cx="530" cy="158" rx="12" ry="7" fill="#ffb74d" stroke="#e65100" />
<rect x="520" y="165" width="20" height="14" fill="#cfd8dc" stroke="#546e7a" opacity="0.6" />
<rect x="520" y="179" width="20" height="14" fill="#cfd8dc" stroke="#546e7a" opacity="0.6" />
<path d="M628 70 Q628 50 640 50 Q650 50 650 62 Q650 50 660 50 Q672 50 672 70 L672 150 Q672 172 650 172 Q628 172 628 150 Z" fill="url(#domains)" stroke="#2e7d32" stroke-width="2" />
<line x1="650" y1="75" x2="650" y2="160" stroke="#1b5e20" stroke-width="1.5" stroke-dasharray="4,3" />
<ellipse cx="650" cy="168" rx="10" ry="5" fill="#ffb74d" stroke="#e65100" />
<path d="M770 70 V200" fill="none" stroke="#66bb6a" stroke-width="22" stroke-linecap="round" />
<path d="M770 70 Q770 30 805 30 Q840 30 840 70 V170" fill="none" stroke="#a5d6a7" stroke-width="22" stroke-linecap="round" />
<circle cx="770" cy="210" r="8" fill="#ffb74d" stroke="#e65100" />
<text x="60" y="250" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Zygote</text>
<text x="170" y="250" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Two-cell</text>
<text x="290" y="250" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Octant</text>
<text x="410" y="250" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Globular</text>
<text x="530" y="250" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Heart</text>
<text x="650" y="250" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Torpedo</text>
<text x="805" y="250" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Bent cotyledon</text>
<text x="60" y="266" text-anchor="middle" font-size="10" fill="#444444">~0–1 DAP</text>
<text x="170" y="266" text-anchor="middle" font-size="10" fill="#444444">~1 DAP</text>
<text x="290" y="266" text-anchor="middle" font-size="10" fill="#444444">~2 DAP</text>
<text x="410" y="266" text-anchor="middle" font-size="10" fill="#444444">~3 DAP</text>
<text x="530" y="266" text-anchor="middle" font-size="10" fill="#444444">~4–5 DAP</text>
<text x="650" y="266" text-anchor="middle" font-size="10" fill="#444444">~5–6 DAP</text>
<text x="805" y="266" text-anchor="middle" font-size="10" fill="#444444">~7–9 DAP</text>
<rect x="40" y="288" width="14" height="14" fill="#a5d6a7" stroke="#2e7d32" />
<text x="60" y="300" font-size="12" fill="#222222">Apical domain (cotyledons, shoot meristem)</text>
<rect x="340" y="288" width="14" height="14" fill="#66bb6a" stroke="#2e7d32" />
<text x="360" y="300" font-size="12" fill="#222222">Central domain (hypocotyl, root)</text>
<rect x="580" y="288" width="14" height="14" fill="#ffb74d" stroke="#e65100" />
<text x="600" y="300" font-size="12" fill="#222222">Hypophysis / root pole</text>
<rect x="750" y="288" width="14" height="14" fill="#cfd8dc" stroke="#546e7a" />
<text x="770" y="300" font-size="12" fill="#222222">Suspensor</text>
<text x="450" y="326" text-anchor="middle" font-size="11" fill="#444444">DAP = days after pollination (approximate; varies with ecotype and growth conditions). Schematic, not to scale.</text>
</svg>

#### Stage-by-stage summary

| Stage | Embryo structure | Approx. DAP | Key events |
| --- | --- | --- | --- |
| Zygote | One polarized cell | 0–1 | Elongates roughly threefold along the apical–basal axis; nucleus toward the apical end, large vacuole toward the basal end |
| Two-cell | Apical cell + basal cell | ~1 | Asymmetric division; apical cell expresses *WOX2*, basal cell expresses *WOX8* and *WOX9* |
| Quadrant | Embryo proper of four cells | ~1–2 | Two longitudinal divisions of the apical cell; basal cell divides transversely into the suspensor file |
| Octant | Eight cells in two tiers | ~2 | A transverse division separates upper and lower tiers; the uppermost suspensor cell is the hypophysis |
| Dermatogen | 16 cells | ~2–3 | Periclinal divisions set apart the protoderm; *WUS* expression begins in inner apical cells |
| Early globular | ~32 cells | ~3 | Inner cells divide to form precursors of vascular and ground tissue; auxin response shifts toward the hypophysis |
| Late globular | Roughly spherical ball | ~3–4 | Hypophysis divides asymmetrically; *STM* expression marks the shoot meristem region |
| Transition and heart | Two cotyledon primordia | ~4–5 | Shift from radial to bilateral symmetry; cotyledon outgrowth at auxin maxima; SAM and RAM organization |
| Torpedo | Elongated axis, cotyledons | ~5–6 | Ground tissue gives cortex and endodermis; vascular strand differentiates; suspensor degenerates |
| Bent cotyledon | Cotyledons curve inside the seed | ~7–9 | Rapid cell expansion; reserve accumulation begins |
| Mature | Fully formed embryo | ~9–14 | Maturation program, desiccation, dormancy |

The timings are approximate and can differ among accessions and environments.

#### The first division and suspensor lineage

The zygote elongates and divides unequally. The small apical cell receives most of the cytoplasm and will form the embryo proper. The elongated basal cell divides transversely several times, giving a one-cell-wide suspensor of about 7–9 cells in *Arabidopsis*.

Regulatory logic of the zygote includes:

- **YODA (YDA)**, a MAP kinase kinase kinase, is required for zygote elongation and for suspensor development. Its loss produces a shortened suspensor, and a constitutively active form produces an excessively long one.
- **SHORT SUSPENSOR (SSP)**, a membrane-associated pseudokinase, has been reported to be delivered as a transcript by the sperm and to activate YDA signaling in the zygote. This is an example of a parent-of-origin effect.
- **MPK3/MPK6** act downstream of YDA, and the transcription factor **WRKY2** is a target that helps activate *WOX8* in the zygote.
- **HDG11/HDG12** (HD-ZIP IV factors) provide a maternal input that cooperates with WRKY2 on *WOX8*.
- **GROUNDED (GRD/RKD4)**, an RWP-RK transcription factor, is required for normal zygote elongation and division.
- **WOX2** marks the apical lineage, and **WOX8/WOX9** mark the basal lineage. Double mutants in *WOX8* and *WOX9* show defective early divisions and fail to establish the axis correctly.

```mermaid
flowchart TD
    A["SSP (sperm-delivered, reported)"] --> B["YDA (MAPKKK)"]
    B --> C["MPK3 and MPK6"]
    C --> D["WRKY2"]
    E["HDG11 and HDG12 (maternal input)"] --> F["WOX8 activation"]
    D --> F
    B --> G["Zygote elongation and asymmetric division"]
    H["GRD / RKD4"] --> G
    G --> I["Apical cell: WOX2 expressed"]
    G --> J["Basal cell: WOX8 and WOX9 expressed"]
    F --> J
    J --> K["Suspensor cell file"]
    J --> L["Hypophysis (uppermost suspensor cell)"]
    I --> M["Embryo proper"]
```

#### Fate map: from tiers to organs

| Embryonic domain | Origin (octant stage) | Major derivatives |
| --- | --- | --- |
| Apical domain | Upper tier | Cotyledons, shoot apical meristem |
| Central domain | Lower tier | Hypocotyl, root (including most of the root meristem tissues) |
| Basal domain | Hypophysis and suspensor | Quiescent center and columella stem cells (from the hypophysis); the suspensor is extra-embryonic and degenerates |

### Pattern Formation

#### Axis formation and classical pattern mutants

Genetic screens for seedlings lacking parts of the body plan identified genes controlling regional identity.

| Mutant (gene) | Molecular function | Phenotype |
| --- | --- | --- |
| *gurke* (*ACC1*) | Acetyl-CoA carboxylase | Deletion of apical region (cotyledons and SAM) |
| *fackel* (*FK*) | Sterol C-14 reductase | Central region reduced; cotyledons attach near the root |
| *monopteros* (*MP/ARF5*) | Auxin response factor | Lacks hypocotyl and root; vascular defects |
| *bodenlos* (*bdl-1*, stabilized *IAA12*) | Aux/IAA repressor resistant to degradation | Rootless seedlings; hypophysis not specified |
| *gnom* (*GN*) | ARF-GEF for vesicle trafficking | Severely disrupted apical–basal axis; affects PIN polarity |
| *hobbit* (*CDC27B*) | APC/C subunit | Defective hypophysis and root meristem formation |
| *cuc1 cuc2* | NAC transcription factors | Fused (cup-shaped) cotyledons and failed SAM formation |
| *stm* | KNOX homeodomain | No functional SAM |
| *lec1*, *lec2*, *fus3*, *abi3* | Maturation regulators | Defective maturation, desiccation intolerance, leaf-like cotyledon traits |
| *atml1 pdf2* | HD-ZIP IV factors | Defective protoderm/epidermal identity |

Several hundred **EMB (embryo-defective)** genes have been catalogued. Many encode essential housekeeping functions rather than patterning factors, so not every embryo-lethal mutant reveals a patterning mechanism.

#### Auxin and root-pole specification

Auxin acts as a positional signal through directional transport and local response.

- **PIN7** is localized toward the apical side of suspensor cells in early embryos, directing auxin flow toward the proembryo. Around the 32-cell stage PIN polarity changes (PIN7 shifts to the basal side and **PIN1** is polarized in inner cells), moving the auxin response maximum to the hypophysis.
- Auxin triggers degradation of **BDL/IAA12** through the TIR1/AFB-SCF pathway, releasing **MP/ARF5**. MP activates **TMO5** and **TMO7**. TMO7 is a mobile bHLH transcription factor that moves from the proembryo into the hypophysis and is needed for root-pole specification.
- The hypophysis divides asymmetrically. The small lens-shaped daughter forms the quiescent center (QC), and the larger basal daughter forms the columella (central root cap) stem cells.
- **PLETHORA (PLT1, PLT2)** transcription factors, with **WOX5** in the QC, establish and maintain the root stem-cell niche.

```mermaid
flowchart LR
    A["PIN7 transports auxin toward proembryo"] --> B["Auxin maximum in proembryo"]
    B --> C["Auxin-triggered degradation of BDL / IAA12"]
    C --> D["MP / ARF5 active"]
    D --> E["TMO5 and TMO7 transcription"]
    E --> F["TMO7 moves to hypophysis"]
    B --> G["PIN polarity switch near 32-cell stage"]
    G --> H["Auxin response peak in hypophysis"]
    F --> I["Hypophysis divides asymmetrically"]
    H --> I
    I --> J["Lens-shaped cell gives quiescent center (WOX5)"]
    I --> K["Basal daughter gives columella stem cells"]
    L["bdl-1: stabilized IAA12 blocks MP"] -.->|"rootless phenotype"| D
```

A simplified conceptual model of auxin concentration $A$ combines diffusion, polar transport, synthesis, and loss:

$$\frac{\partial A}{\partial t} = \nabla\cdot\left(D\nabla A\right) - \nabla\cdot\mathbf{J}_{\mathrm{PIN}} + s - dA$$

Here $D$ is the diffusion coefficient, $\mathbf{J}_{\mathrm{PIN}}$ is the polar transport flux set by PIN carrier distribution, $s$ is synthesis, and $d$ is a degradation or conjugation rate. Quantitative embryo models are more detailed than this and their parameter values depend on the study.

#### Radial patterning

| Tissue | Origin | Important regulators |
| --- | --- | --- |
| Protoderm (epidermis precursor) | Periclinal divisions at the 8-to-16-cell transition | ATML1, PDF2 (HD-ZIP IV) |
| Ground tissue (cortex and endodermis precursors) | Outer inner cells of the lower tier | SHORT-ROOT (SHR) and SCARECROW (SCR); the endodermis/cortex division occurs around the heart-to-torpedo transition |
| Vascular tissue (procambium) | Innermost cells | TMO5–LHW heterodimer, cytokinin signaling (receptor CRE1/AHK4/WOL), auxin and MP |

#### Shoot meristem and cotyledons

- **WUSCHEL (WUS)** expression begins around the 16-cell stage in the inner cells of the apical domain and specifies the organizing center. **CLAVATA3 (CLV3)** appears later and feeds back to restrict stem-cell number. **STM** keeps meristem cells undifferentiated.
- **CUC1/CUC2** are expressed at the boundary between cotyledon primordia and the future SAM. They are required both for separating cotyledons and for SAM formation.
- The two cotyledons arise at sites of PIN1-driven auxin convergence on the flanks of the transition-stage embryo, which converts radial to bilateral symmetry.
- **Class III HD-ZIP** transcription factors (PHB, PHV, REV) and the microRNAs miR165/166 help establish adaxial–abaxial polarity and meristem function.

#### The suspensor

The suspensor is more than a passive stalk.

- It positions the embryo within the embryo sac, and it conveys nutrients and hormones from maternal tissue.
- Embryo-proper signals, including auxin-related signals, repress embryonic fate in suspensor cells. Mutants such as *twin* and *sus* show suspensor cells adopting embryonic fate, so the suspensor retains embryonic potential.
- Suspensor cells undergo programmed cell death after the heart stage. The hypophysis, recruited into the embryo, is exempt.

### Division Rules and Geometry

Cell division planes in embryos often follow geometric rules. **Errera's rule** (the shortest-wall rule) says a new wall tends to form along the plane of minimal area through the cell center. **Hofmeister's rule** states that the new wall forms perpendicular to the long axis of the cell. For a cylindrical cell of length $L$ and radius $r$, the transverse plane has area $\pi r^2$ and the longitudinal plane through the axis has area $2rL$. The transverse plane is the shorter wall when:

$$\pi r^2 < 2rL \quad\Rightarrow\quad L > \frac{\pi}{2}\,r$$

The first zygote division is a notable exception to centroid-passing symmetric division, because its asymmetric placement depends on polarized cell contents. Active positional signals also override purely geometric prediction in some divisions.

For idealized synchronous divisions, the number of cells after $k$ rounds from $N_0$ starting cells is:

$$N = N_0\cdot 2^{k}, \qquad k = \log_2\frac{N}{N_0}$$

The mean cell-cycle duration over an interval $\Delta T$ is then $\Delta T/k$. Real embryo lineages divide with different timing and orientation, so these are only first-order estimates.

### Endosperm, Seed Coat, and Inter-Compartment Signaling

#### Endosperm development

The fertilized central cell undergoes repeated nuclear divisions without cytokinesis (a **syncytium**), after which the endosperm **cellularizes**, beginning at the micropylar end. In *Arabidopsis* cellularization occurs around the globular-to-heart transition, and the embryo then consumes most of the endosperm, leaving a single peripheral cell layer in the mature seed. In cereals the endosperm persists as the main storage tissue.

| Endosperm developmental type | Description | Examples |
| --- | --- | --- |
| Nuclear (free-nuclear) | Syncytial phase followed by cellularization | *Arabidopsis*, cereals (many species) |
| Cellular | Cell walls form with the first divisions | Many Asteridae |
| Helobial | Intermediate between nuclear and cellular | Some monocots |

#### Genomic imprinting and Polycomb control

**Genomic imprinting** is parent-of-origin-specific gene expression, and in plants it is best known in the endosperm.

- The **FIS-PRC2** Polycomb complex (MEA, FIS2, FIE, MSI1 in *Arabidopsis*) represses endosperm proliferation until fertilization. Mutants such as *mea*, *fis2*, and *fie* show endosperm development without fertilization and seed abortion after fertilization.
- **DEMETER (DME)**, a DNA glycosylase active in the central cell, demethylates maternal alleles and enables expression of imprinted genes such as *MEA* and *FIS2*.
- *PHERES1* is an example of a paternally expressed gene targeted by MEA.

#### Embryo–endosperm and embryo–seed coat communication

- A peptide pathway links endosperm and embryo for **cuticle formation**. The endosperm-expressed protease ALE1 processes the peptide TWS1, and the embryo receptor kinases GSO1 and GSO2 respond. Disruption of this pathway causes cuticle defects, permeable surfaces, and organ fusions.
- Fertilization releases signals, including auxin from the endosperm, that trigger seed coat development from the maternal integuments.
- Seed size is coordinated among embryo, endosperm, and seed coat, with the maternal seed coat setting an upper limit in many species.

#### Seed types by storage tissue

| Seed type | Main storage tissue in the mature seed | Examples |
| --- | --- | --- |
| Endospermic | Endosperm | Cereals, castor bean, coconut |
| Non-endospermic | Cotyledons (endosperm consumed) | Pea, bean, *Arabidopsis* (single residual endosperm layer) |
| Perispermic | Perisperm (nucellus-derived) | Beet, some Caryophyllales |

### Maturation Phase

During maturation the embryo stops dividing, accumulates reserves, and prepares for dormancy and desiccation.

| Process | Details |
| --- | --- |
| Storage lipids | Triacylglycerols form a large fraction of *Arabidopsis* seed dry mass (roughly one third, approximate); WRINKLED1 (WRI1) is a key regulator of fatty acid synthesis genes |
| Storage proteins | 12S globulins (cruciferins) and 2S albumins in *Arabidopsis*; deposited in protein storage vacuoles |
| Desiccation tolerance | Late embryogenesis abundant (LEA) proteins, small heat shock proteins, protective sugars (sucrose, raffinose-family oligosaccharides), and cytoplasmic vitrification (a glassy state) |
| Hormones | ABA rises during maturation, promotes reserve accumulation and dormancy, and suppresses precocious germination; gibberellin is kept low |
| Pigment and organelle changes | Chlorophyll is degraded and plastids differentiate into storage organelles in the late stage |
| Water content | Orthodox seeds dry to a small fraction of their fresh water content; recalcitrant seeds cannot tolerate this drying |

**Regulatory core.** The **LAFL** network consists of **LEC1** (an NF-YB transcription factor), and the B3-domain factors **ABI3**, **FUS3**, and **LEC2**. The B3 factors bind the RY DNA motif (CATGCA) in promoters of seed-specific genes. LAFL genes are repressed after germination by chromatin-based mechanisms, including Polycomb (PRC2) and histone deacetylases, so that seed programs are switched off in vegetative tissue.

DNA methylation also changes during seed development. In several species, non-CG methylation (CHH) increases in late embryogenesis and is reduced during germination [Inference regarding its exact function across species].

### Variation Across Lineages

#### Eudicots, monocots, and gymnosperms

| Feature | Eudicot (*Arabidopsis*) | Monocot (maize, rice) | Gymnosperm (*Pinus*) |
| --- | --- | --- | --- |
| Fertilization | Double fertilization | Double fertilization | Single fertilization in most lineages; double fertilization reported in *Ephedra* |
| Nutritive tissue | Triploid endosperm (mostly consumed) | Triploid endosperm (persistent starchy endosperm with aleurone) | Haploid female gametophyte |
| Early divisions | Highly stereotyped | Less stereotyped, with variable lineages | Free-nuclear divisions, then cellularization into tiers |
| Cotyledons | Two | One (scutellum), plus coleoptile and coleorhiza | Several (often 4–15 or more) |
| Shoot apex position | Terminal, between the cotyledons | Generally described as lateral to the cotyledon | Terminal |
| Leaf primordia at maturity | Few or none in *Arabidopsis* | Several in maize (about 5–6) | Variable |
| Polyembryony | Rare | Occasional | Common (cleavage polyembryony in many conifers) |

Cell fates in *Arabidopsis* embryos follow a nearly invariant division pattern, but fate is determined largely by position and signaling rather than by lineage alone. In monocot embryos division patterns vary more between individual embryos, while the overall body plan is robust.

### Experimental Approaches

| Approach | What it provides |
| --- | --- |
| Whole-mount clearing with DIC microscopy | Staging and phenotyping of embryos inside ovules |
| Confocal imaging with cell-wall stains and fluorescent reporters (for example *WOX2*, *DR5*, PIN1–GFP) | Cell-level 3D reconstruction and live imaging of gene expression and protein polarity |
| Ovule culture and live imaging | Observation of zygote polarization and early divisions in real time |
| Laser capture microdissection with RNA-seq | Stage- and tissue-specific transcriptomes |
| Single-cell and single-nucleus RNA-seq | Cell-type resolution and developmental trajectories |
| Genetics (EMB mutants, CRISPR, inducible alleles) | Gene function in axis formation and maturation |
| In vitro fertilization with isolated gametes (maize, rice) | Study of zygote activation outside the ovule |
| Computational modeling and 3D segmentation | Tests of division rules, auxin dynamics, and growth |

### Totipotency and In Vitro Embryogenesis

Plant somatic cells can regain embryogenic competence. This is the basis of micropropagation, transformation, and genome editing pipelines.

| Feature | Zygotic embryo | Somatic embryo |
| --- | --- | --- |
| Origin | Fertilized egg | Somatic cell (often from callus) or microspore |
| Suspensor | Present | Often absent or poorly organized |
| Endosperm and seed coat | Present | Absent in culture |
| Synchrony | Highly synchronous | Often asynchronous |
| Genetic constitution | Recombined (sexual) | Clonal copy of the donor (somatic) or haploid/doubled haploid (microspore) |

```mermaid
flowchart TD
    A["Explant: immature zygotic embryo or cotyledon"] --> B["Auxin treatment, for example 2,4-D"]
    B --> C["Embryogenic callus: competence acquired"]
    C --> D["Transfer to auxin-free medium"]
    D --> E["Somatic embryos: globular to cotyledonary"]
    E --> F["Maturation: ABA, osmotic stress, partial desiccation"]
    F --> G["Germination and plant regeneration"]
    C --> H["Failure: non-embryogenic callus or recalcitrance"]
```

- **Embryogenesis regulators.** Overexpression of *LEC1*, *LEC2*, *BABY BOOM (BBM)*, or *WUS* can induce somatic embryos in *Arabidopsis*. *SERK1* and *AGL15* enhance embryogenic competence.
- **Microspore embryogenesis.** Stress such as cold, heat, or starvation can redirect a microspore from the pollen pathway to embryo formation, giving haploid plants and, after genome doubling, doubled haploids (widely used in *Brassica* breeding).
- **Parthenogenesis and apomixis.** Ectopic expression of *BBM1* in rice egg cells triggers parthenogenesis, and combining this with altered meiosis can give clonal seeds. This is an active area of research for fixing hybrid vigor. In maize, a mutation in the *MATRILINEAL* gene (also called *ZmPLA1* or *NLD*) is used to induce maternal haploids.
- **Embryo rescue.** Immature hybrid embryos from wide crosses that would abort because of endosperm failure can be dissected and cultured to recover hybrid plants.

### Worked Computations

The following code illustrates dosage arithmetic, division counting, wall-selection geometry, and stage-marker lookup. Output values depend only on the inputs shown, and the marker lists are simplified summaries that may differ among references.

**Example**

Ploidy of embryo and endosperm for crosses between plants of different ploidy.

```python
def cross_dosage(maternal_ploidy, paternal_ploidy):
    """Ploidy = genome copies in the sporophyte (2 = diploid); gametes carry half."""
    egg = maternal_ploidy // 2
    sperm = paternal_ploidy // 2
    embryo = egg + sperm
    endosperm = 2 * egg + sperm
    ratio = (2 * egg) / sperm
    return embryo, endosperm, ratio

for m, p in [(2, 2), (4, 2), (2, 4), (4, 4)]:
    e, en, r = cross_dosage(m, p)
    print(f"maternal {m}x, paternal {p}x -> embryo {e}x, endosperm {en}x, m:p = {r:.1f}:1")
```

**Output**

```text
maternal 2x, paternal 2x -> embryo 2x, endosperm 3x, m:p = 2.0:1
maternal 4x, paternal 2x -> embryo 3x, endosperm 5x, m:p = 4.0:1
maternal 2x, paternal 4x -> embryo 3x, endosperm 4x, m:p = 1.0:1
maternal 4x, paternal 4x -> embryo 4x, endosperm 6x, m:p = 2.0:1
```

**Example**

Idealized cell counts and average cell-cycle time from synchronous doubling. The inputs for the second calculation are hypothetical.

```python
import math

def idealized_cell_count(start_cells, rounds):
    return start_cells * 2 ** rounds

def rounds_needed(end_cells, start_cells=1):
    return math.log2(end_cells / start_cells)

def mean_cell_cycle_hours(start_cells, end_cells, elapsed_hours):
    return elapsed_hours / rounds_needed(end_cells, start_cells)

for k in range(0, 6):
    print(f"{k} division rounds -> {idealized_cell_count(1, k)} cell(s)")

print(f"Rounds from 8 to 128 cells: {rounds_needed(128, 8):.2f}")
print(f"Mean cell cycle over 36 h:  {mean_cell_cycle_hours(8, 128, 36):.1f} h")
```

**Output**

```text
0 division rounds -> 1 cell(s)
1 division rounds -> 2 cell(s)
2 division rounds -> 4 cell(s)
3 division rounds -> 8 cell(s)
4 division rounds -> 16 cell(s)
5 division rounds -> 32 cell(s)
Rounds from 8 to 128 cells: 4.00
Mean cell cycle over 36 h:  9.0 h
```

**Example**

Wall selection by the shortest-wall rule for a cylindrical cell (dimensions in micrometers are hypothetical).

```python
import math

def division_plane(length_um, radius_um):
    transverse = math.pi * radius_um ** 2
    longitudinal = 2 * radius_um * length_um
    choice = "transverse" if transverse < longitudinal else "longitudinal"
    return transverse, longitudinal, choice

for label, L, r in [("elongated zygote-like cell", 40.0, 5.0),
                    ("short, wide cell", 6.0, 5.0)]:
    t, l, c = division_plane(L, r)
    print(f"{label}: transverse={t:.1f}, longitudinal={l:.1f} -> {c}")
```

**Output**

```text
elongated zygote-like cell: transverse=78.5, longitudinal=400.0 -> transverse
short, wide cell: transverse=78.5, longitudinal=60.0 -> longitudinal
```

**Example**

Lookup of stage hallmarks and representative marker genes (simplified).

```python
EMBRYO_STAGES = {
    "zygote": {"hallmark": "elongated, polarized single cell",
               "markers": ["WOX2", "WOX8", "WRKY2"]},
    "two-cell": {"hallmark": "small apical cell and large basal cell",
                 "markers": ["WOX2 (apical)", "WOX8 and WOX9 (basal)"]},
    "dermatogen": {"hallmark": "periclinal divisions set apart the protoderm",
                   "markers": ["ATML1", "WUS (inner apical cells)"]},
    "globular": {"hallmark": "radially symmetric ball; hypophysis divides",
                 "markers": ["MP", "TMO5", "TMO7", "PLT1"]},
    "heart": {"hallmark": "two cotyledon primordia; bilateral symmetry",
              "markers": ["CUC1", "CUC2", "STM", "CLV3"]},
    "bent-cotyledon": {"hallmark": "organ elongation and reserve accumulation",
                       "markers": ["LEC1", "LEC2", "FUS3", "ABI3"]},
}

def lookup(stage):
    info = EMBRYO_STAGES[stage]
    return f"{stage}: {info['hallmark']} | markers: {', '.join(info['markers'])}"

for s in ("two-cell", "globular", "heart"):
    print(lookup(s))
```

**Output**

```text
two-cell: small apical cell and large basal cell | markers: WOX2 (apical), WOX8 and WOX9 (basal)
globular: radially symmetric ball; hypophysis divides | markers: MP, TMO5, TMO7, PLT1
heart: two cotyledon primordia; bilateral symmetry | markers: CUC1, CUC2, STM, CLV3
```

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| The embryo is a miniature adult plant. | It contains cotyledons, a hypocotyl, a radicle, and meristems. Most true leaves form after germination in *Arabidopsis*, though some species (such as maize) form several leaf primordia in the embryo. |
| Double fertilization produces two embryos. | It produces one embryo (from the egg) and one endosperm (from the central cell). |
| The endosperm is purely maternal tissue. | It is typically triploid, with two maternal genome copies and one paternal copy, and shows parent-of-origin gene expression. |
| The suspensor is a useless stalk. | It positions the embryo, supplies nutrients and hormones, and retains embryonic potential. |
| Cell lineage alone fixes cell fate. | Position and signaling are major determinants, even where division patterns are highly regular. |
| All seed reserves are in the endosperm. | In non-endospermic seeds such as *Arabidopsis* and legumes the cotyledons store most reserves. |
| Embryogenesis ends at germination. | It ends when maturation is complete and the seed becomes dormant or quiescent. Germination is the start of post-embryonic growth. |

### Practice Problems

1. A tetraploid mother (4x) is crossed with a diploid father (2x). What are the embryo ploidy, endosperm ploidy, and maternal-to-paternal ratio in the endosperm?

   *Answer:* Embryo 3x, endosperm 5x, maternal:paternal = 4:1.
2. What are the fates of the two daughters of the zygote?

   *Answer:* The apical cell forms most of the embryo proper. The basal cell forms the suspensor and contributes the hypophysis, which gives the quiescent center and columella stem cells.
3. A seedling lacks a root, and a mutation that stabilizes IAA12 (*bdl-1*) is found. Explain the phenotype.

   *Answer:* Stabilized IAA12 prevents release of MP/ARF5, so TMO7-dependent signaling to the hypophysis fails and root-pole specification does not occur.
4. A mutant lacks cotyledons and shoot meristem but has a root. Which embryonic domain is affected, and which classical mutant is an example?

   *Answer:* The apical domain; *gurke* (ACC1) is an example.
5. How many division rounds from the apical cell produce the octant stage of eight cells?

   *Answer:* Three rounds (two longitudinal divisions to reach four cells, then a transverse division to reach eight). Counting the zygote's own asymmetric division, there are four divisions from the zygote.
6. Which three LAFL regulators are B3-domain proteins, and which is an NF-Y subunit?

   *Answer:* ABI3, FUS3, and LEC2 are B3-domain proteins. LEC1 is an NF-YB subunit.
7. Why are somatic embryos often less organized than zygotic embryos?

   *Answer:* They lack the surrounding maternal environment, endosperm signals, and a defined suspensor, and they often develop asynchronously.
8. For a cell 20 µm long and 4 µm in radius, which plane is shorter by the shortest-wall rule?

   *Answer:* Transverse area $\pi r^2 \approx 50.3\ \mu\mathrm{m}^2$ versus longitudinal area $2rL = 160\ \mu\mathrm{m}^2$, so the transverse plane is shorter.

**Conclusion**

Plant embryogenesis turns a single fertilized cell into a patterned, dormant-ready embryo through a conserved sequence: asymmetric zygote division, establishment of apical–basal and radial axes, installation of two stem-cell niches, cotyledon outgrowth, and a maturation program that prepares the seed for desiccation. Auxin transport and signaling, parent-of-origin effects, transcription factor networks, and signals shared with the endosperm and seed coat all coordinate these events. The same cellular capacity underlies in vitro embryogenesis and emerging seed biotechnologies.

**Related Topics**

- Seed structure, dormancy, and germination
- Female gametophyte development and pollen tube guidance
- Double fertilization and gamete fusion mechanisms
- Genomic imprinting and Polycomb regulation in seeds
- Shoot and root apical meristem organization
- Auxin biology: synthesis, transport, and signaling
- Seed storage compound biosynthesis and oil engineering
- Late embryogenesis abundant proteins and desiccation tolerance
- Somatic embryogenesis and plant tissue culture
- Doubled haploid technology and apomixis
- Cereal endosperm and grain development
- Evolution of the seed and the embryo in land plants