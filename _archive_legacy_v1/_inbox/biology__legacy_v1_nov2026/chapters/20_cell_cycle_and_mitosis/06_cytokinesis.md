## Cytokinesis

### Overview

**Cytokinesis** is the physical division of a cell's cytoplasm and plasma membrane (and, in walled organisms, the construction of a new partition) that produces two separate daughter cells. **Mitosis** (karyokinesis) is nuclear division: it segregates duplicated sister chromatids into two chromosome sets. Cytokinesis then partitions the cell around those sets. Together, mitosis and cytokinesis make up the **M phase** of the cell cycle.

Cytokinesis must solve four problems:

1. **Where:** position the division plane between the two segregated chromosome sets.
2. **When:** begin only after chromosome segregation is underway, so that no chromosomes are trapped or cut.
3. **How:** generate the force (animal and fungal cells) or the membrane and wall material (plant cells) needed to partition the cell.
4. **Completion:** sever the final cytoplasmic connection and restore an intact plasma membrane on both daughters.

**Key Points**

- Cytokinesis begins in late anaphase and completes after telophase. Final severing (abscission) can occur well after the nuclei have reformed.
- Animal cells use an **actomyosin contractile ring** (a "purse-string" mechanism). Plant cells build a **cell plate** from the inside out. Fungi build a **septum**. Bacteria use a **FtsZ-based divisome**.
- Animal cell cytokinesis is controlled by a **RhoA GTPase signaling zone** positioned by the anaphase spindle.
- **CDK1 inactivation** at anaphase is the master temporal switch that permits cytokinesis.
- Failure of cytokinesis produces binucleate, tetraploid cells and is linked to genomic instability and cancer.

---

### Position within the Cell Cycle

**Refresher:** The cell cycle consists of interphase (G1, S, G2) followed by M phase. Within mitosis, **anaphase** is the stage in which sister chromatids are pulled to opposite poles (anaphase A) and the spindle poles move apart (anaphase B). **Telophase** is the stage in which nuclear envelopes re-form around the separated chromosome sets and chromosomes decondense. The **APC/C** (anaphase-promoting complex/cyclosome) is a ubiquitin ligase that, with its co-activator Cdc20, targets securin and cyclin B for proteasomal degradation. **CDK1** (cyclin-dependent kinase 1) in complex with cyclin B drives entry into and maintenance of mitosis.

| Stage | Approximate timing (animal cultured cells) | Key events |
| --- | --- | --- |
| Anaphase onset | t = 0 | APC/C-Cdc20 degrades securin and cyclin B; separase cleaves cohesin |
| Central spindle assembly | Minutes after onset | Antiparallel microtubules bundled by PRC1; centralspindlin and Aurora B accumulate at the midzone |
| RhoA zone formation | Minutes after onset | Ect2 activates RhoA at the equatorial cortex |
| Furrow ingression | Order of minutes to tens of minutes | Contractile ring constricts; membrane is added |
| Midbody formation | Late telophase | Furrow narrows to an intercellular bridge of roughly 1 µm diameter |
| Abscission | Tens of minutes to hours after furrowing | ESCRT-III-mediated membrane scission |

Timings are approximate and vary strongly with cell type, organism, temperature, and experimental conditions.

---

### Stages of Animal Cell Cytokinesis

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="100%" role="img" aria-labelledby="cyto-title">
<title id="cyto-title">Stages of animal cell cytokinesis (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Stages of Animal Cell Cytokinesis (svg_diagram)</text>
<ellipse cx="120" cy="130" rx="80" ry="50" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="48" cy="130" r="4" fill="currentColor" />
<circle cx="192" cy="130" r="4" fill="currentColor" />
<line x1="48" y1="130" x2="72" y2="116" stroke="currentColor" stroke-opacity="0.5" />
<line x1="48" y1="130" x2="72" y2="130" stroke="currentColor" stroke-opacity="0.5" />
<line x1="48" y1="130" x2="72" y2="144" stroke="currentColor" stroke-opacity="0.5" />
<line x1="192" y1="130" x2="168" y2="116" stroke="currentColor" stroke-opacity="0.5" />
<line x1="192" y1="130" x2="168" y2="130" stroke="currentColor" stroke-opacity="0.5" />
<line x1="192" y1="130" x2="168" y2="144" stroke="currentColor" stroke-opacity="0.5" />
<line x1="88" y1="120" x2="152" y2="120" stroke="currentColor" stroke-opacity="0.5" />
<line x1="88" y1="130" x2="152" y2="130" stroke="currentColor" stroke-opacity="0.5" />
<line x1="88" y1="140" x2="152" y2="140" stroke="currentColor" stroke-opacity="0.5" />
<line x1="72" y1="112" x2="72" y2="148" stroke="#2e86c1" stroke-width="5" />
<line x1="168" y1="112" x2="168" y2="148" stroke="#2e86c1" stroke-width="5" />
<text x="120" y="215" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">1. Late anaphase</text>
<text x="120" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Central spindle forms</text>
<text x="230" y="135" text-anchor="middle" font-family="sans-serif" font-size="24" fill="currentColor">→</text>
<path d="M 260,130 C 260,70 310,78 340,88 C 370,78 420,70 420,130 C 420,190 370,182 340,172 C 310,182 260,190 260,130 Z" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="268" cy="130" r="4" fill="currentColor" />
<circle cx="412" cy="130" r="4" fill="currentColor" />
<line x1="320" y1="124" x2="360" y2="124" stroke="currentColor" stroke-opacity="0.5" />
<line x1="320" y1="130" x2="360" y2="130" stroke="currentColor" stroke-opacity="0.5" />
<line x1="320" y1="136" x2="360" y2="136" stroke="currentColor" stroke-opacity="0.5" />
<line x1="292" y1="112" x2="292" y2="148" stroke="#2e86c1" stroke-width="5" />
<line x1="388" y1="112" x2="388" y2="148" stroke="#2e86c1" stroke-width="5" />
<circle cx="340" cy="88" r="5" fill="#c0392b" />
<circle cx="340" cy="172" r="5" fill="#c0392b" />
<text x="340" y="215" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">2. Furrow initiation</text>
<text x="340" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">RhoA zone and ring assembly</text>
<text x="450" y="135" text-anchor="middle" font-family="sans-serif" font-size="24" fill="currentColor">→</text>
<path d="M 480,130 C 480,72 530,78 560,108 C 590,78 640,72 640,130 C 640,188 590,182 560,152 C 530,182 480,188 480,130 Z" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="512" cy="130" r="14" fill="none" stroke="#2e86c1" stroke-width="3" stroke-dasharray="4 3" />
<circle cx="608" cy="130" r="14" fill="none" stroke="#2e86c1" stroke-width="3" stroke-dasharray="4 3" />
<line x1="548" y1="126" x2="572" y2="126" stroke="currentColor" stroke-opacity="0.5" />
<line x1="548" y1="130" x2="572" y2="130" stroke="currentColor" stroke-opacity="0.5" />
<line x1="548" y1="134" x2="572" y2="134" stroke="currentColor" stroke-opacity="0.5" />
<circle cx="560" cy="108" r="5" fill="#c0392b" />
<circle cx="560" cy="152" r="5" fill="#c0392b" />
<text x="560" y="215" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">3. Ingression</text>
<text x="560" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Ring constricts; nuclei re-form</text>
<text x="670" y="135" text-anchor="middle" font-family="sans-serif" font-size="24" fill="currentColor">→</text>
<ellipse cx="734" cy="130" rx="42" ry="46" fill="none" stroke="currentColor" stroke-width="2" />
<ellipse cx="826" cy="130" rx="42" ry="46" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="776" y1="130" x2="784" y2="130" stroke="currentColor" stroke-width="5" />
<ellipse cx="780" cy="130" rx="3" ry="6" fill="#c0392b" />
<circle cx="734" cy="130" r="16" fill="none" stroke="#2e86c1" stroke-width="3" />
<circle cx="826" cy="130" r="16" fill="none" stroke="#2e86c1" stroke-width="3" />
<text x="780" y="80" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">midbody / ESCRT-III</text>
<text x="780" y="215" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">4. Abscission</text>
<text x="780" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Two daughter cells separate</text>
<line x1="250" y1="270" x2="270" y2="270" stroke="#2e86c1" stroke-width="5" />
<text x="278" y="274" font-family="sans-serif" font-size="11" fill="currentColor">Chromosomes / nuclei</text>
<circle cx="430" cy="270" r="5" fill="#c0392b" />
<text x="442" y="274" font-family="sans-serif" font-size="11" fill="currentColor">Contractile ring / midbody</text>
<line x1="620" y1="270" x2="640" y2="270" stroke="currentColor" stroke-opacity="0.5" />
<text x="648" y="274" font-family="sans-serif" font-size="11" fill="currentColor">Spindle microtubules</text>
</svg>

#### Stage 1: Specification of the Division Plane

After anaphase onset, the spindle midzone (the region where antiparallel microtubules from opposite poles overlap) becomes a signaling platform. Microtubule-associated proteins and motor proteins position the division plane relative to the segregating chromosomes.

#### Stage 2: Contractile Ring Assembly

Active **RhoA** (GTP-bound) accumulates in a narrow equatorial band of the cortex. It recruits and activates the structural and force-generating components of the ring.

#### Stage 3: Furrow Ingression

The ring constricts, pulling the membrane inward. The cell surface area must increase, so membrane is added at the furrow.

#### Stage 4: Midbody Formation and Abscission

The furrow narrows to a thin intercellular bridge containing a dense bundle of central spindle microtubules and a protein-rich structure called the **midbody**. Abscission cuts the bridge to complete separation.

---

### Molecular Components

| Component | Class | Role |
| --- | --- | --- |
| RhoA | Small GTPase | Master regulator of contractile ring assembly; active at the equatorial cortex |
| Ect2 | RhoGEF | Activates RhoA by exchanging GDP for GTP |
| Centralspindlin (MKLP1/KIF23 + MgcRacGAP/RACGAP1) | Kinesin-6 heterotetramer | Cross-links midzone microtubules, recruits Ect2, and its GAP subunit locally downregulates Rac |
| PRC1 | Microtubule-associated protein | Bundles antiparallel microtubules at the midzone |
| KIF4A | Kinesin-4 | Cooperates with PRC1 to regulate midzone microtubule overlap length |
| Aurora B (in the chromosomal passenger complex) | Serine/threonine kinase | Relocates to the midzone, promotes centralspindlin function, and controls abscission timing |
| PLK1 | Polo-like kinase | Phosphorylates MgcRacGAP, creating a binding site for Ect2 |
| ROCK | Kinase (RhoA effector) | Phosphorylates myosin regulatory light chain and inhibits myosin phosphatase |
| Citron kinase | Kinase/scaffold (RhoA effector) | Supports ring organization and midbody integrity |
| mDia formins | Actin nucleators (RhoA effectors) | Nucleate unbranched actin filaments for the ring |
| Nonmuscle myosin II | Motor | Generates contractile force on actin filaments |
| Anillin | Scaffold | Links RhoA, actin, myosin II, septins, and the membrane |
| Septins | Filament-forming GTPases | Organize and anchor the cortex; contribute to midbody stability |
| CEP55, ALIX, TSG101 | Midbody adaptors | Recruit the ESCRT machinery |
| ESCRT-III (e.g., CHMP4B, CHMP2A, CHMP1B, IST1) | Membrane-remodeling polymers | Form spirals at the abscission site and drive membrane scission |
| Spastin | AAA ATPase, microtubule severing | Removes microtubules from the bridge |
| VPS4 | AAA ATPase | Remodels and disassembles ESCRT-III polymers |
| Rab11, FIP3, Arf6, exocyst, SNAREs | Trafficking machinery | Deliver membrane-bound vesicles to the furrow and midbody |

---

### Signaling Cascade

```mermaid
flowchart TD
    A["Anaphase onset: APC/C-Cdc20 activation"] --> B["Cyclin B degradation and CDK1 inactivation"]
    A --> B2["Securin degradation: separase activates, sister chromatids separate"]
    B --> C["PRC1 dephosphorylation: central spindle assembly"]
    C --> D["Centralspindlin concentrates at the midzone"]
    E["Aurora B (CPC) relocates to the midzone"] --> D
    F["PLK1 phosphorylates MgcRacGAP"] --> G
    D --> G["Ect2 (RhoGEF) recruited and activated"]
    G --> H["RhoA-GTP zone at the equatorial cortex"]
    H --> I["ROCK: myosin light chain phosphorylation"]
    H --> J["mDia formins: linear F-actin"]
    H --> K["Anillin and septins: scaffold"]
    H --> L["Citron kinase"]
    I --> M["Contractile ring assembly"]
    J --> M
    K --> M
    L --> M
    M --> N["Furrow ingression"]
    N --> O["Midbody formation"]
    O --> P["ESCRT-III dependent abscission"]
```

**Key mechanistic points**

- **Ect2 autoinhibition and activation:** Ect2 is autoinhibited, and binding to phosphorylated centralspindlin relieves this and brings Ect2 to the midzone and equatorial cortex.
- **PLK1 priming:** PLK1 phosphorylation of the MgcRacGAP subunit creates a docking site for the BRCT domains of Ect2.
- **Rac inactivation:** The GAP domain of MgcRacGAP inactivates Rac locally, which helps limit competing actin structures at the equator.
- **Parallel RhoA effectors:** ROCK, citron kinase, and mDia act together to assemble a functional ring, and the relative contribution of each varies by cell type.

---

### Furrow Positioning Models

Classic micromanipulation experiments on echinoderm eggs (Rappaport and colleagues) showed that the mitotic apparatus determines where the furrow forms, and that cleavage can occur between asters even without a spindle between them. Three non-exclusive models describe how the spindle communicates with the cortex.

| Model | Core idea | Supporting observations |
| --- | --- | --- |
| **Astral stimulation** | Overlapping astral microtubules from the two poles deliver a stimulatory signal to the equatorial cortex | Furrows form between asters in manipulated or torus-shaped eggs |
| **Central spindle (midzone) stimulation** | Midzone-localized centralspindlin and Aurora B generate the RhoA activation signal | Many animal cells fail cytokinesis when central spindle components are depleted |
| **Astral relaxation (polar relaxation)** | Astral microtubules reduce contractility at the poles, so the equator becomes relatively more contractile | Cortical contractility changes when astral microtubules approach the polar cortex |

The prevailing view is that the relative contributions differ among cell types and that the mechanisms are partially redundant. This variation among systems is why the dependence of furrowing on the central spindle differs between large embryonic cells and small somatic cells.

---

### Contractile Ring Architecture and Mechanics

The contractile ring is a dynamic, cortical band of **F-actin**, **nonmuscle myosin II**, and scaffold proteins (anillin, septins, formins, α-actinin, cofilin). Its constriction is not a simple muscle-like sliding of fixed filaments, because the ring continuously disassembles and remodels as it shrinks.

**Mechanical principles**

- **Cortical tension and the Laplace relation.** For a spherical cell with uniform cortical tension $\gamma$ (force per unit length) and radius $R$, the pressure difference across the cortex is:

$$\Delta P = \frac{2\gamma}{R}$$

During cytokinesis, tension at the equator increases relative to the poles, driving deformation toward a dumbbell shape.

- **Ring force balance.** A circular ring of tension $T$ and radius $r$ exerts an inward force per unit length of ring of:

$$f = \frac{T}{r}$$

- **Ring disassembly during constriction.** Actin and myosin are removed from the ring as it shrinks, so ring components are lost rather than simply compacted. This is the proposed reason ring constriction can continue without overcrowding.

---

### Quantitative Considerations

#### Surface Area Increase

Consider a spherical mother cell of radius $R$ and volume $V = \frac{4}{3}\pi R^3$ dividing into two equal spherical daughters. Each daughter has volume $V/2$, so its radius is:

$$r = \frac{R}{2^{1/3}} \approx 0.794R$$

The ratio of total daughter surface area to mother surface area is:

$$\frac{A_{\text{daughters}}}{A_{\text{mother}}} = \frac{2\cdot 4\pi r^2}{4\pi R^2} = 2^{1/3} \approx 1.26$$

**Example**

For a mother cell with diameter 20 µm ($R = 10$ µm):

- Mother surface area: $4\pi(10)^2 \approx 1256.6$ µm²
- Daughter radius: $r \approx 7.94$ µm
- Total daughter surface area: $2 \times 4\pi(7.94)^2 \approx 1583.2$ µm²
- Required increase: about 326.6 µm², or roughly 26%

This idealized geometry suggests that cells need membrane sources beyond the existing surface. In practice, mitotic cells use surface reservoirs (e.g., microvilli and folds) and vesicle delivery, and real cells are not perfect spheres. The 26% value is a geometric minimum estimate for the spherical idealization.

#### Ring Perimeter and Constriction Kinetics

The initial ring perimeter at the equator of the 20 µm cell is $C_0 = 2\pi R \approx 62.8$ µm. It must shrink to the perimeter of a midbody bridge of roughly 1 µm diameter, about 3 µm.

A simplified conceptual model treats the ring as a series of contractile units. If the number of units is proportional to ring circumference and each unit shortens at a constant rate, then:

$$C(t) = C_0 e^{-kt}$$

The time to reach a fraction $f$ of the initial circumference is:

$$t_f = \frac{\ln(1/f)}{k}$$

This time is independent of $C_0$, a property that matches reports that cytokinesis duration is similar across cells of different sizes in some embryonic systems (e.g., *C. elegans* blastomeres). For the numbers above, $f \approx 3/62.8 \approx 0.05$, so $t_f \approx 3.0/k$. If constriction takes about 10 minutes, $k \approx 0.3$ min⁻¹. This model is illustrative, and real constriction kinetics are closer to linear in some cells because ring components are removed during constriction.

---

### Membrane Remodeling and Trafficking

- **Lipid composition:** The furrow is enriched in phosphatidylinositol 4,5-bisphosphate (PI(4,5)P₂), which supports anillin and septin recruitment. Lipid turnover at the midbody is regulated by phosphoinositide phosphatases.
- **Vesicle delivery:** Recycling endosome-derived vesicles (Rab11, FIP3, Arf6) are delivered along central spindle microtubules to the furrow and midbody.
- **Fusion machinery:** The exocyst tethering complex and SNARE proteins mediate fusion at the cleavage site.
- **Membrane reservoirs:** Cells also draw on existing plasma membrane folds, which contributes to the surface area increase.

---

### Abscission and the Abscission Checkpoint

#### Midbody and Abscission

The **midbody** is a dense structure at the center of the intercellular bridge. Abscission typically proceeds as follows:

1. **Recruitment:** CEP55 recruits ALIX and TSG101, which recruit ESCRT-III subunits (including CHMP4B) to the midbody and bridge.
2. **Polymer assembly:** ESCRT-III forms spiral filaments at a constriction site on one or both sides of the midbody center.
3. **Microtubule clearing:** Spastin severs microtubules in the bridge at the future abscission site.
4. **Scission:** ESCRT-III polymers, remodeled by VPS4, constrict the membrane until it divides.

After abscission, the **midbody remnant** is inherited by one daughter, released, or degraded, and has been reported to influence cell fate in some systems. The mechanism is debated.

#### Abscission Checkpoint

When chromatin bridges or lagging chromosomes remain in the midzone, the cell delays abscission. This checkpoint depends on Aurora B activity at the midbody and phosphorylation of ESCRT-III components such as CHMP4C. The delay protects chromosomes from being cut or trapped in the bridge.

```mermaid
flowchart TD
    A["Midbody formed"] --> B{"Chromatin bridge or lagging chromosome in the bridge?"}
    B -- "No" --> C["Aurora B activity declines at the midbody"]
    C --> D["ESCRT-III assembles at the abscission site"]
    D --> E["Spastin severs microtubules; VPS4 remodels ESCRT-III"]
    E --> F["Abscission: two daughter cells"]
    B -- "Yes" --> G["Aurora B remains active; CHMP4C phosphorylation"]
    G --> H["Abscission delayed"]
    H --> I{"Bridge resolved?"}
    I -- "Yes" --> C
    I -- "No" --> J["Possible regression of the furrow or tetraploid binucleate cell"]
```

---

### Temporal Control

Cytokinesis is gated by the drop in CDK1 activity.

- **CDK1 inactivation:** APC/C-Cdc20 degrades cyclin B at anaphase. CDK1 phosphorylation inhibits several cytokinetic proteins (for example, it prevents PRC1 from binding midzone microtubules), so these proteins become active only after CDK1 activity falls.
- **Phosphatases:** Mitotic exit phosphatases (such as PP1 and PP2A-B55) reverse CDK1 phosphorylations and permit central spindle assembly and ring function.
- **Fungal homologs:** In budding yeast, the **mitotic exit network (MEN)** (Tem1, Cdc15, Dbf2-Mob1, Cdc14) couples mitotic exit to cytokinesis. In fission yeast, the **septation initiation network (SIN)** plays an analogous role.

Experimental inhibition of CDK1 early in mitosis can trigger premature cytokinetic events, while non-degradable cyclin B blocks the final stages of cytokinesis. The details of the response vary with cell type.

---

### Plant Cell Cytokinesis

Plant cells have rigid cell walls and no centrosomes or contractile rings. They divide by building a new partition from the center outward.

**Key structures**

- **Preprophase band (PPB):** A cortical ring of microtubules and actin that forms before mitosis and marks the **cortical division zone**. It disassembles by prometaphase, but the zone retains positional memory.
- **Phragmoplast:** A cylindrical array of microtubules, actin filaments, and associated proteins that forms from remnants of the anaphase spindle. It guides vesicle delivery to the division plane.
- **Cell plate:** A membrane-bound compartment built from fusing Golgi- and TGN-derived vesicles.

**Cell plate maturation**

```mermaid
flowchart LR
    A["Vesicle accumulation at the phragmoplast midzone"] --> B["Vesicle fusion: tubulo-vesicular network"]
    B --> C["Tubular network"]
    C --> D["Planar fenestrated sheet"]
    D --> E["Mature cell plate fuses with the parental plasma membrane"]
    E --> F["Cell wall maturation: cellulose, pectin, callose replacement"]
```

**Molecular features**

- **Fusion machinery:** The SNARE KNOLLE (a syntaxin, SYP111) with SNAP33, NPSN11, and the Sec1/Munc18 protein KEULE mediates vesicle fusion.
- **Membrane shaping:** Dynamin-related proteins help constrict tubules.
- **Wall materials:** Callose (β-1,3-glucan) is deposited transiently and then replaced by cellulose, with pectins forming the middle lamella.
- **Expansion:** The phragmoplast expands centrifugally, depositing the plate until it reaches the parental wall at the cortical division zone.
- **Signaling:** MAP kinase cascades (e.g., the NACK-PQR pathway in tobacco; analogous ANP–MKK–MPK pathways in *Arabidopsis*) regulate phragmoplast expansion.
- **Plasmodesmata:** Strands of endoplasmic reticulum trapped in the plate become primary plasmodesmata that connect daughter cells.

---

### Cytokinesis in Fungi

| Feature | Budding yeast (*S. cerevisiae*) | Fission yeast (*S. pombe*) |
| --- | --- | --- |
| Division site | Bud neck, marked by septins | Cell middle, positioned by Mid1 (anillin-like) from the nucleus |
| Ring | Actomyosin ring (Myo1, Iqg1) at the neck | Contractile ring (Myo2, Cdc12 formin, Cdc15) |
| Septum | Chitin synthase II (Chs2) forms the primary septum | β-glucan synthases (e.g., Bgs1) build the septum |
| Mitotic exit signal | MEN | SIN |
| Separation | Chitinase-mediated cell separation | Enzymatic digestion of septum edges |

---

### Prokaryotic Division

Bacteria and archaea do not use actomyosin rings.

- **Bacteria:** **FtsZ**, a tubulin homolog, polymerizes into the **Z-ring** at midcell. FtsA (an actin homolog) anchors it, and treadmilling FtsZ filaments guide peptidoglycan synthesis by the FtsW–FtsI complex, producing the septum. Placement is controlled by the **Min system** (MinC, MinD, MinE) and **nucleoid occlusion** factors (Noc, SlmA).
- **Archaea:** Some archaea (e.g., *Sulfolobus*) use **CdvABC**, in which CdvB is an ESCRT-III homolog and CdvC is a Vps4 homolog. This resembles the eukaryotic ESCRT machinery used for abscission.

---

### Comparative Summary

| Feature | Animal | Plant | Fungal | Bacterial |
| --- | --- | --- | --- | --- |
| Division mechanism | Contractile ring, furrow | Phragmoplast, cell plate | Ring plus septum | Z-ring plus septum |
| Direction | Outside to inside | Inside to outside | Outside to inside | Outside to inside |
| Cytoskeletal basis | Actin, myosin II | Microtubules, actin | Actin, myosin | FtsZ, FtsA |
| Final separation | ESCRT-III abscission | Cell plate fusion | Enzymatic septum splitting | Septum cleavage |
| Positioning signal | Central spindle, asters | Preprophase band memory | Septins or Mid1 | Min system, nucleoid occlusion |

---

### Variations on the Theme

#### Asymmetric Cytokinesis

Unequal daughter sizes result from asymmetric spindle positioning or asymmetric cortical contractility.

- **Neuroblasts (*Drosophila*):** Produce a larger self-renewing neuroblast and a smaller ganglion mother cell.
- **C. elegans zygote:** Divides into a larger AB cell and a smaller P1 cell, directed by cortical polarity (PAR proteins).
- **Oocyte meiosis:** The spindle migrates to the cortex and the cell extrudes small **polar bodies**, preserving the large cytoplasmic volume of the egg.

#### Incomplete Cytokinesis

Some cells deliberately stop before abscission, leaving stable **intercellular bridges** (ring canals).

- **Drosophila oogenesis:** Four rounds of division with incomplete cytokinesis yield $2^4 = 16$ interconnected cells (15 bridges: 15 nurse cells plus 1 oocyte linked by ring canals).
- **Mammalian spermatogenesis:** Germ cells remain connected by bridges. In mice, the midbody protein TEX14 helps stabilize them, and *Tex14* mutant males are sterile.
- **Syncytial embryos:** Early *Drosophila* embryos undergo nuclear divisions without cytokinesis (13 nuclear cycles) before cellularization.

#### Meroblastic Cleavage

In yolk-rich eggs (e.g., fish, birds), cleavage furrows do not traverse the yolk, so division is incomplete (**meroblastic cleavage**) compared with **holoblastic** cleavage in yolk-poor eggs.

---

### Consequences of Cytokinesis Failure

- **Binucleation and tetraploidy:** A cell that completes mitosis but fails cytokinesis contains two nuclei and, typically, two sets of centrosomes (4N DNA content per cell).
- **Genomic instability:** Extra centrosomes can cause multipolar spindles or merotelic attachments, leading to chromosome missegregation.
- **p53 and Hippo pathway response:** In many cell types, tetraploid cells arrest through a pathway involving LATS2 (Hippo pathway), MDM2 inhibition, and p53 stabilization. Loss of p53 permits tetraploid cell proliferation.
- **Cancer:** Whole-genome doubling is observed in a significant fraction of tumors and is proposed as an intermediate in tumor evolution.
- **Programmed polyploidy:** Some normal cells become polyploid through cytokinesis failure or endomitosis, including hepatocytes, cardiomyocytes (in several species), and megakaryocytes.

#### Disease Associations

| Gene | Observed association |
| --- | --- |
| *CIT* (citron kinase) | Autosomal recessive primary microcephaly |
| *ANLN* (anillin) | Focal segmental glomerulosclerosis (kidney podocyte disease) |
| *CEP55* | Truncating variants reported in a severe lethal fetal syndrome with multinucleated neurons (MARCH syndrome) |
| *OCRL* | Lowe syndrome; OCRL localizes to the midbody and cytokinesis defects have been reported in patient-derived cells |
| *ECT2*, *AURKB*, *RHOA* | Frequently overexpressed or dysregulated in cancers |

Aurora B inhibitors (e.g., barasertib) cause cytokinesis failure and polyploidy in cultured cells and have been studied as anticancer agents. Clinical outcomes depend on the cancer type and the genetic context.

---

### Experimental Tools

| Tool | Target | Effect on cytokinesis | Notes |
| --- | --- | --- | --- |
| Latrunculin A/B | Sequesters G-actin | Blocks furrow formation | Titrate concentration per cell line |
| Cytochalasin B/D | Caps actin filament barbed ends | Blocks cytokinesis, produces binucleate cells | Cytochalasin B is used in the cytokinesis-block micronucleus assay |
| Blebbistatin | Nonmuscle myosin II ATPase | Blocks ring constriction | Light-sensitive; blue light causes phototoxicity |
| Y-27632 | ROCK inhibitor | Reduces ring assembly | Effects vary between cell types |
| Aurora B inhibitors (e.g., ZM447439, barasertib) | Aurora B | Cytokinesis failure, polyploidy | Also cause chromosome alignment defects |
| RO-3306 | CDK1 | Reversible G2/M arrest; synchronization tool | Release into mitosis gives synchronous populations |
| siRNA/CRISPR | *ECT2*, *KIF23*, *RACGAP1*, *PRC1*, *ANLN* | Cytokinesis failure | Depletion level affects penetrance |
| Live-cell imaging | GFP-tagged myosin, anillin, tubulin, ESCRT-III | Visualizes ring dynamics and abscission | Phototoxicity must be controlled |

Drug concentrations and incubation times are cell-line dependent and should be optimized empirically.

---

### Worked Example: Binucleation Assay

**Example**

**Goal:** Quantify cytokinesis failure after treating cultured cells with an Aurora B inhibitor.

**Protocol outline**

1. Seed adherent cells (e.g., HeLa) on coverslips at about 50% confluence.
2. Treat with vehicle (control) or the inhibitor for one to two cell cycles.
3. Fix cells (e.g., 4% paraformaldehyde).
4. Stain DNA (DAPI or Hoechst), F-actin (fluorescent phalloidin), and α-tubulin or a cell-boundary marker so that nuclei can be assigned to individual cells.
5. Image at least 300 cells per condition across several fields and replicates.
6. Score cells with two or more nuclei as binucleate or multinucleate.

**Binucleation index:**

$$\text{Binucleation index} = \frac{N_{\text{binucleate}}}{N_{\text{total}}}\times 100\%$$

**Supporting measurement (flow cytometry):** Propidium iodide DNA staining shows an increase in 4N and 8N peaks as cytokinesis fails. A 4N peak alone does not distinguish G2/M cells from tetraploid G1 cells, so microscopy or a mitotic marker is needed to resolve this.

**Illustrative (hypothetical) data**

| Condition | Total cells | Binucleate cells |
| --- | --- | --- |
| Vehicle control | 300 | 9 |
| Aurora B inhibitor | 300 | 114 |

```python
def binucleation_index(binucleate, total):
    return 100 * binucleate / total

def odds(binucleate, total):
    return binucleate / (total - binucleate)

control = {"total": 300, "binucleate": 9}
treated = {"total": 300, "binucleate": 114}

bi_c = binucleation_index(**control)
bi_t = binucleation_index(**treated)
fold = bi_t / bi_c
odds_ratio = odds(**treated) / odds(**control)

print(f"Control binucleation index: {bi_c:.1f}%")
print(f"Treated binucleation index: {bi_t:.1f}%")
print(f"Fold change: {fold:.1f}")
print(f"Odds ratio: {odds_ratio:.1f}")
```

**Output**

```text
Control binucleation index: 3.0%
Treated binucleation index: 38.0%
Fold change: 12.7
Odds ratio: 19.8
```

Interpretation: the inhibitor markedly increases binucleation in this hypothetical dataset. A real analysis would add replicate-level statistics (for example, a Fisher's exact or chi-square test or a mixed-effects model) and controls to distinguish cytokinesis failure from cell fusion or mitotic slippage.

---

### Common Misconceptions

- **"Cytokinesis is part of mitosis."** Mitosis is strictly nuclear division. Cytokinesis is a distinct process that normally follows it, and the two can be uncoupled (syncytial embryos, endomitosis, cytokinesis failure).
- **"Cytokinesis starts after telophase."** Furrow specification and ingression begin in late anaphase.
- **"All eukaryotic cells use a contractile ring."** Plant cells build a cell plate, and some fungi use septum-building mechanisms in addition to a ring.
- **"The nucleus positions the furrow."** In animal cells, the spindle (central spindle and asters) provides positional signals, not the nucleus itself.
- **"Abscission occurs when the furrow closes."** The furrow closes onto a bridge that persists, sometimes for hours, until ESCRT-III-mediated scission.

---

**Key Points**

- Cytokinesis is the final step of M phase and partitions cytoplasm, membrane, and organelles between daughters.
- Animal cells: RhoA activated by Ect2 at the central spindle-defined equator, followed by actomyosin ring constriction, then ESCRT-III abscission.
- Plant cells: phragmoplast-guided cell plate formation, outward expansion, and fusion with the parental wall.
- CDK1 inactivation is the temporal switch, and the abscission checkpoint protects chromosomes in the bridge.
- A spherical cell dividing into two equal daughters must increase its surface area by a factor of $2^{1/3} \approx 1.26$.
- Cytokinesis failure creates tetraploid cells and contributes to genomic instability.

**Conclusion**

Cytokinesis converts the products of nuclear division into two viable cells. It does this through spatial control (the spindle-defined RhoA zone or phragmoplast), temporal control (CDK1 inactivation and the abscission checkpoint), and force and membrane remodeling (actomyosin constriction, vesicle trafficking, ESCRT-III scission). Differences between animals, plants, fungi, and prokaryotes reflect different solutions to the same four problems: where, when, how, and completion. Defects in these processes underlie developmental disorders and contribute to cancer.

**Related Topics**

- Mitotic spindle assembly and the spindle assembly checkpoint
- Anaphase mechanics (anaphase A and B)
- Mitotic exit and CDK1 inactivation
- RhoGTPase signaling and the actin cytoskeleton
- ESCRT machinery and membrane scission
- Meiosis and polar body formation
- Polyploidy, endoreplication, and endomitosis
- Centrosome duplication and amplification
- Chromosomal instability and tumor evolution
- Plant cell wall biosynthesis and plasmodesmata
- Bacterial cell division and the FtsZ divisome