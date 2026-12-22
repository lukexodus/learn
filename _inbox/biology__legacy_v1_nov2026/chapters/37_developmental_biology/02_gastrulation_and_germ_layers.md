## Gastrulation and Germ Layers


### Overview

**Gastrulation** is the set of coordinated cell movements and fate decisions that converts a relatively simple, mostly single-layered or bilaminar embryo (blastula, blastoderm, or blastocyst) into a multilayered **gastrula**. This is the stage at which the three **primary germ layers** are established in triploblastic animals:

- **Ectoderm**: the outer layer.
- **Mesoderm**: the middle layer.
- **Endoderm**: the inner layer, which lines the primitive gut.

Gastrulation also consolidates the **body axes** (anterior-posterior, dorsal-ventral, and, in bilaterians, left-right) and positions cells so that later inductive interactions can build organs. Mechanistically, it is a convergence of three processes:

1. **Specification**: signaling pathways such as Nodal, Wnt, BMP, and FGF assign mesendodermal versus ectodermal identity.
2. **Morphogenesis**: epithelial folding, epithelial-to-mesenchymal transition (EMT), cell intercalation, and spreading internalize and rearrange tissues.
3. **Patterning**: organizing centers establish axes and regional identity.

**Key Points**

- Gastrulation internalizes presumptive endoderm and mesoderm so that ectoderm covers the outside.
- The three germ layers are developmental "starting compartments." They are not rigid, and some derivatives (for example, neural crest) blur layer boundaries.
- Different animals reach the same outcome by different morphogenetic routes: invagination, involution, ingression, delamination, and epiboly.
- An **organizer** (Spemann-Mangold organizer and its homologs) coordinates axis formation largely by secreting antagonists of BMP, Wnt, and Nodal signaling.
- Gastrulation is conserved in outcome but flexible in mechanism, which makes it a central topic in evolutionary developmental biology (evo-devo).
- Errors during gastrulation underlie syndromes such as holoprosencephaly, caudal regression, and heterotaxy.

*Note: stage numbers, timings, and gene expression details differ among species, strains, temperature, and experimental conditions; values given below are approximate.*

### Developmental Context

The following sequence places gastrulation within early embryogenesis.

```mermaid
flowchart TD
    Zygote["Zygote"] --> Cleavage["Cleavage divisions"]
    Cleavage --> Blastula["Blastula / blastoderm / blastocyst"]
    Blastula --> Gastrulation["Gastrulation: internalization and axis consolidation"]
    Gastrulation --> Ecto["Ectoderm (outer)"]
    Gastrulation --> Meso["Mesoderm (middle)"]
    Gastrulation --> Endo["Endoderm (inner)"]
    Ecto --> EctoD["Epidermis, nervous system, neural crest, placodes"]
    Meso --> MesoD["Notochord, somites, kidney, heart, blood, connective tissue"]
    Endo --> EndoD["Gut epithelium, liver, pancreas, lung epithelium"]
    EctoD --> Organo["Neurulation and organogenesis"]
    MesoD --> Organo
    EndoD --> Organo
```

### Historical Foundations

- **Pander (1817), von Baer, and Remak (19th century)**: described germ layers (originally in chick embryos) and established that organs arise from them.
- **Haeckel (1870s)**: coined the term *gastrula* and proposed the **gastraea theory**, which held that the two-layered, sac-like gastrula reflects a shared ancestral adult form of metazoans. The strict recapitulation idea is no longer accepted, but gastrulation as a conserved developmental process remains a core concept.
- **Vogt (1920s)**: produced vital-dye **fate maps** of amphibian embryos by marking surface regions and following them through gastrulation.
- **Spemann and Mangold (1924)**: transplanted the dorsal blastopore lip between newt embryos of differently pigmented species and showed that it induces a secondary body axis, defining the **organizer**. Spemann received the 1935 Nobel Prize in Physiology or Medicine.
- **Nieuwkoop (1969 onward)**: showed with animal-cap and vegetal explant recombinations that vegetal cells induce mesoderm in overlying animal cells.
- **Late 20th century to present**: molecular identification of the signals (Activin/Nodal, BMP, Wnt, FGF) and the organizer secreted factors (Noggin, Chordin, Follistatin, Cerberus, Dkk1).

### Germ Layers and Their Derivatives

#### Definitions and Principles

- A **germ layer** is an embryonic cell population, established during gastrulation, with a restricted set of potential derivatives.
- **Diploblastic** animals (for example, Cnidaria) have two cell layers (ectoderm and endoderm), separated by an acellular or sparsely cellular mesoglea. **Triploblastic** animals (Bilateria) have three layers.
- Whether cnidarian endoderm corresponds to bilaterian endoderm alone or to a combined endomesoderm is interpreted differently by different authors, because mesodermal marker genes such as *Brachyury* are expressed there [Inference].
- Germ layer boundaries are not absolute. Derivatives can arise from more than one layer (for example, the head mesenchyme), and lineage tracing frequently reveals contributions that textbook diagrams omit.

#### Derivatives by Layer

| Germ layer | Embryonic subdivisions | Representative derivatives |
| --- | --- | --- |
| **Ectoderm** | Surface (non-neural) ectoderm; neural ectoderm (neural plate → neural tube); neural crest; cranial placodes | Epidermis, hair, nails, skin glands, tooth enamel; brain, spinal cord, retina; lens, inner ear, olfactory epithelium (placodes); neural crest derivatives |
| **Mesoderm** | Axial (prechordal plate, notochord); paraxial (somites); intermediate; lateral plate (somatic and splanchnic); head mesoderm | Notochord (later nucleus pulposus), skeletal muscle, vertebrae, dermis of back (from somites); kidney, gonadal ducts (intermediate); heart, blood and vessels, smooth muscle of gut, body wall connective tissue, limb skeleton (lateral plate); some craniofacial muscles |
| **Endoderm** | Definitive endoderm → gut tube (foregut, midgut, hindgut) and pharyngeal pouches | Epithelial lining of the esophagus, stomach, intestine; liver, pancreas, and gallbladder parenchyma; epithelium of trachea and lungs; thyroid, parathyroid, and thymus epithelium; middle ear and Eustachian tube lining; parts of the bladder lining |

#### Neural Crest

The **neural crest** arises at the border between neural plate and surface ectoderm. It undergoes EMT and migrates widely. Derivatives include:

- Melanocytes.
- Dorsal root and autonomic ganglia neurons.
- Schwann cells and other peripheral glia.
- Adrenal medullary chromaffin cells.
- Craniofacial cartilage, bone, and dentin-forming cells (ectomesenchyme).
- Parts of the cardiac outflow tract septation.

Because of this unusually wide potential, the neural crest is sometimes called a "fourth germ layer," although it originates from ectoderm.

#### Extraembryonic Tissues

Gastrulation in amniotes also generates extraembryonic mesoderm, which contributes to the amnion, chorion, yolk sac, allantois, and umbilical structures. The visceral and parietal yolk sac endoderm are extraembryonic and are distinct from **definitive endoderm**, which forms the embryo's gut. Primordial germ cells are specified in the epiblast region and migrate to the gonads; they are not derived from definitive endoderm.

#### Body Cavity Organization and Coelom Formation

| Body plan | Description | Example |
| --- | --- | --- |
| Acoelomate | Mesoderm-derived tissue fills the space between gut and body wall | Flatworms |
| Pseudocoelomate | Cavity not fully lined by mesoderm | Nematodes |
| Coelomate | Cavity fully lined by mesodermal epithelium | Annelids, vertebrates |

Coelom formation occurs by **schizocoely** (a solid mesodermal mass splits to form a cavity, typical of many protostomes) or **enterocoely** (mesoderm pouches from the archenteron, typical of many deuterostomes, such as echinoderms). Vertebrate coelom formation involves splitting of the lateral plate mesoderm into somatic and splanchnic layers.

#### Protostomes and Deuterostomes

- In classical definitions, the **blastopore** (the opening from the archenteron to the exterior) becomes the mouth in **protostomes** and the anus in **deuterostomes**, where the mouth forms secondarily.
- Many animals deviate from this classical rule (for example, the blastopore may close, elongate, or give rise to both openings), so blastopore fate alone is not a reliable phylogenetic criterion.

### Cellular and Biomechanical Mechanisms

#### Basic Morphogenetic Movements

| Movement | Description | Examples |
| --- | --- | --- |
| **Invagination** | A sheet of cells bends inward | Sea urchin archenteron initiation; *Drosophila* ventral furrow |
| **Involution** | A sheet rolls inward over a lip and spreads along the inner surface of the outer layer | *Xenopus* marginal zone at the blastopore lip |
| **Ingression** | Individual cells leave an epithelium (often by EMT) and enter the interior | Sea urchin primary mesenchyme cells; amniote primitive streak; *C. elegans* Ea and Ep |
| **Delamination** | One layer splits into two parallel layers | Hypoblast formation in the avian and mammalian embryo (in part) |
| **Epiboly** | A cell sheet spreads and thins over other cells | *Xenopus* animal cap ectoderm; zebrafish blastoderm over the yolk |
| **Convergent extension (CE)** | Tissue narrows along one axis (convergence) while lengthening along the perpendicular axis (extension) | *Xenopus* and zebrafish dorsal mesoderm; *Drosophila* germ band extension; primitive streak in amniotes |

#### Cellular Machinery

- **Apical constriction**: Actomyosin contraction at the apical cortex, driven by RhoA, Rho kinase (ROCK), and non-muscle myosin II, converts columnar cells into "bottle" or wedge shapes. This drives bottle cells at the *Xenopus* blastopore and the *Drosophila* ventral furrow.
- **EMT**: Transcription factors such as **Snail** (and Twist) repress *E-cadherin* (CDH1) and promote mesenchymal behavior. In the mouse primitive streak, FGF8 signaling downregulates E-cadherin via Snail, and loss of function in this pathway causes cells to accumulate in the streak without migrating away.
- **Cadherin switching**: Epiblast cells with E-cadherin become N-cadherin-expressing mesenchymal cells during mesoderm formation.
- **Differential adhesion and cortical tension**: Cell sorting and tissue separation across the germ layers is influenced by cadherins, Eph-ephrin signaling, and the mechanical properties of cell cortices.
- **Extracellular matrix (ECM) and migration**: Involuted mesoderm migrates on a fibronectin matrix (integrin-dependent) along the blastocoel roof, guided by factors such as PDGF in *Xenopus*.
- **Planar cell polarity (PCP) pathway** (non-canonical Wnt, Frizzled, Dishevelled, Vangl2, Prickle, Celsr): Provides polarity information in the plane of the tissue, which orients cell intercalation during CE. Disruption (for example, *vangl2* mutants such as zebrafish *trilobite*) shortens and broadens the body axis.

#### Quantitative Descriptions

For percent epiboly in a spherical yolk of radius $R$ covered by a blastoderm cap of height $h$, the covered surface area is the spherical cap area:

$$A = 2\pi R h$$

Because the full sphere has area $4\pi R^2$, the fraction covered is approximately:

$$\frac{A}{4\pi R^2} = \frac{h}{2R}$$

Percent epiboly measured along the animal-vegetal axis is therefore approximately $\frac{h}{2R} \times 100$, assuming a spherical yolk.

For an approximately area-conserving in-plane deformation during convergent extension, the stretch ratios along the mediolateral ($\lambda_{ML}$) and anterior-posterior ($\lambda_{AP}$) axes satisfy:

$$\lambda_{ML}\,\lambda_{AP} \approx 1$$

Real tissues also change thickness and exchange cells with neighboring regions, so this relationship is an approximation [Inference].

### Molecular Control of Germ Layer Specification

#### Major Signaling Pathways

| Pathway | Ligands / mediators | Principal gastrulation roles |
| --- | --- | --- |
| **Nodal / Activin (TGF-β family)** | Nodal, Xnrs, Squint, Cyclops, Vg1/Gdf1, Activin; receptors ALK4/ALK7; effectors Smad2/3 with Smad4 | Mesendoderm induction; dose-dependent endoderm versus mesoderm |
| **BMP (TGF-β family)** | BMP2/4/7; effectors Smad1/5/8 | Ventral/epidermal fate; BMP gradient sets dorsal-ventral pattern |
| **Canonical Wnt** | Wnt3, Wnt8; $\beta$-catenin stabilization (GSK3 inhibition) | Axis induction; posterior mesoderm; primitive streak initiation |
| **FGF** | FGF4, FGF8; MAPK/ERK | Mesoderm maintenance; EMT; cell migration |
| **Non-canonical Wnt / PCP** | Wnt5a, Wnt11; Vangl2, Dishevelled | Convergent extension |
| **Retinoic acid (RA)** | RA, RAR/RXR | Posterior patterning (Hox genes) in late gastrulation and after |

#### Key Transcription Factors

| Category | Factors |
| --- | --- |
| Pluripotency / epiblast | OCT4 (POU5F1), NANOG, SOX2 |
| Mesendoderm | Brachyury (T/TBXT), Eomesodermin (EOMES), MIXL1, Mix-like genes, Goosecoid |
| Mesoderm | HAND1, MESP1, TBX6, Twist |
| Definitive endoderm | SOX17, FOXA2, GATA4/5/6, Sox32 (zebrafish *casanova*) |
| Neural ectoderm | SOX1, SOX2, PAX6, OTX2 |
| Organizer | Goosecoid, Lim1 (LHX1), FOXA2, Chordin, Noggin |
| EMT | Snail, Slug, Twist, ZEB factors |

#### Morphogen Gradients and Thresholds

A **morphogen** specifies different fates at different concentrations. In the simplest steady-state model, a ligand is produced at a source, diffuses with diffusion coefficient $D$, and is degraded with rate constant $k$. The governing equation is:

$$D\frac{\partial^2 C}{\partial x^2} - kC = 0$$

The solution is an exponential gradient:

$$C(x) = C_0\, e^{-x/\lambda}, \qquad \lambda = \sqrt{D/k}$$

where $C_0$ is the concentration at the source and $\lambda$ is the decay length. A cell's response is often modeled with a Hill function:

$$R(C) = \frac{C^n}{K^n + C^n}$$

where $K$ is the half-maximal concentration and $n$ the Hill coefficient (response steepness). Real gradients are shaped additionally by feedback inhibitors (for example, Lefty for Nodal), receptor dynamics, shuttling, and time-dependent signaling [Inference for relative contributions in any one species].

**Example: Dose-dependent mesoderm induction (animal cap assay)**

In *Xenopus*, ectoderm from the animal cap of a blastula normally becomes epidermis. When animal caps are treated with increasing concentrations of Activin (a Nodal-like TGF-β ligand), they form increasingly dorsal and axial tissues, roughly in this order:

- Low concentrations: ventral-type mesoderm (blood-like, mesenchyme).
- Intermediate concentrations: muscle.
- High concentrations: notochord and, at the highest levels, endoderm.

This experiment demonstrates a graded morphogen effect and is a foundational result for mesendoderm patterning.

**Example: Toy computational model of a threshold-based gradient**

```python
import numpy as np

lam = 100.0                      # decay length (um) = sqrt(D/k)
C0 = 1.0
thr_endo, thr_meso = 0.6, 0.2    # arbitrary relative thresholds

x = np.arange(0.0, 301.0, 50.0)  # distance from the signaling source (um)
C = C0 * np.exp(-x / lam)

def fate(c):
    if c >= thr_endo:
        return "endoderm / prechordal"
    elif c >= thr_meso:
        return "mesoderm"
    return "ectoderm"

for xi, ci in zip(x, C):
    print(f"x={xi:4.0f} um  C={ci:.3f}  fate={fate(ci)}")

print(f"endoderm/mesoderm boundary: {-lam*np.log(thr_endo):.1f} um")
print(f"mesoderm/ectoderm boundary: {-lam*np.log(thr_meso):.1f} um")
```

**Output**



```
x=   0 um  C=1.000  fate=endoderm / prechordal
x=  50 um  C=0.607  fate=endoderm / prechordal
x= 100 um  C=0.368  fate=mesoderm
x= 150 um  C=0.223  fate=mesoderm
x= 200 um  C=0.135  fate=ectoderm
x= 250 um  C=0.082  fate=ectoderm
x= 300 um  C=0.050  fate=ectoderm
endoderm/mesoderm boundary: 51.1 um
mesoderm/ectoderm boundary: 160.9 um
```

This toy model is illustrative only; thresholds, units, and parameters are arbitrary and do not represent measured values.

#### The Organizer and BMP/Wnt/Nodal Antagonism

An **organizer** is defined by three properties: it induces a secondary axis when grafted, it self-differentiates into axial tissues (prechordal plate, notochord), and it patterns neighboring tissue. Its secreted products mostly antagonize ventralizing and posteriorizing signals:

| Factor | Target |
| --- | --- |
| Chordin, Noggin, Follistatin | Bind BMPs and block receptor binding |
| Cerberus | Antagonizes Nodal, BMP, and Wnt |
| Dkk1 | Antagonizes Wnt (LRP5/6 co-receptors) |
| Frzb / sFRPs, Crescent | Bind Wnts |
| Lefty | Feedback inhibitor of Nodal |

Homologous organizing regions include the *Xenopus* dorsal blastopore lip (Spemann-Mangold organizer), the zebrafish **shield**, the avian **Hensen's node**, and the mouse **node** (and anterior primitive streak). The human node is presumed homologous based on conserved structure and marker expression, with limited direct functional testing [Inference].

```mermaid
flowchart LR
    Mat["Maternal determinants (dorsal beta-catenin, Vg1, VegT)"] --> NC["Vegetal dorsal signaling center (Nieuwkoop center)"]
    NC --> Nodal["Nodal / Activin-like signals"]
    Nodal --> ME["Mesendoderm induction (Brachyury, Mixl1, Sox17, Foxa2)"]
    ME --> Org["Organizer (goosecoid, chordin, noggin, cerberus, dkk1)"]
    Org -->|"inhibits"| BMP["BMP signaling"]
    Org -->|"inhibits"| Wnt["Wnt signaling"]
    BMP -->|"high levels"| Ventral["Ventral and epidermal fates"]
    BMP -->|"low levels"| Dorsal["Neural plate, notochord, dorsal mesoderm"]
```

#### Neural Induction

The **default model of neural induction** proposes that ectoderm becomes neural tissue when BMP signaling is blocked. Support includes the observation that dissociated animal cap cells (which lose BMP signaling by dilution of the ligand) adopt neural fates, and that BMP inhibitors (Noggin, Chordin) neuralize ectoderm. The model is now considered incomplete, because FGF signaling and Wnt inhibition also contribute to neural specification, and the relative importance varies among species.

#### Axial Elongation and Hox Patterning

As gastrulation ends, a **neuromesodermal progenitor** population in the caudal epiblast and tailbud supplies new spinal cord and paraxial mesoderm during axis elongation. Sequential activation of **Hox** genes (influenced by Wnt, FGF, and RA gradients and Cdx factors) assigns regional identity along the anterior-posterior axis, with Hox gene order on the chromosome correlating with the order and position of expression (colinearity).

### Gastrulation in Model Organisms

#### Sea Urchin

- Gastrulation follows formation of a hollow, ciliated blastula.
- **Primary mesenchyme cells (PMCs)**, descendants of vegetal **micromeres**, undergo EMT and ingress into the blastocoel. They form the larval skeleton (spicules).
- The **vegetal plate** then flattens and invaginates to form the **archenteron**, and **secondary mesenchyme cells** at its tip extend filopodia that contact the ectoderm and help pull the archenteron toward the animal pole.
- Wnt/β-catenin nuclearization in vegetal blastomeres, together with Delta-Notch signals from micromeres, specifies endomesoderm. A gene regulatory network (GRN) built through detailed perturbation experiments links these inputs to downstream endoderm and mesoderm markers.
- The sea urchin is a deuterostome, and the blastopore becomes the anus.

#### Amphibian (*Xenopus*)

**Pre-gastrula organization.** After fertilization, a **cortical rotation** of roughly 30° (microtubule-dependent) relocates dorsal determinants (including components that stabilize $\beta$-catenin) to the future dorsal side. This produces the **gray crescent** in some amphibians. Dorsal $\beta$-catenin activates organizer genes (such as *siamois* and *twin*) in the **Nieuwkoop center**, a dorsal-vegetal region that induces the overlying organizer. The blastula has three regions:

- **Animal cap** (future ectoderm).
- **Marginal zone** (future mesoderm).
- **Vegetal mass** (future endoderm).

**Gastrulation events** (approximate Nieuwkoop-Faber stages 10 to 12.5, depending on the species):

1. **Bottle cell** formation on the dorsal side marks the dorsal blastopore lip.
2. **Involution** of the marginal zone mesoderm over the lip and migration along the blastocoel roof, with the blastocoel progressively displaced.
3. **Epiboly** of the animal ectoderm and thinning to cover the embryo.
4. **Convergent extension** of the dorsal mesoderm elongates the axis.
5. The **archenteron** expands and the **yolk plug** (large vegetal cells still visible at the surface) is progressively enclosed as the blastopore closes (around stage 12 to 12.5).
6. The dorsal ectoderm thickens into the neural plate, marking the start of neurulation (around stage 13).

**Simplified Xenopus fate map (blastula)**

| Region | Primary fate |
| --- | --- |
| Animal cap | Epidermis; neural tissue (dorsal side, with organizer signals) |
| Dorsal marginal zone | Notochord, prechordal plate (organizer) |
| Lateral marginal zone | Somites, kidney |
| Ventral marginal zone | Blood, lateral plate mesoderm |
| Vegetal region | Endoderm (gut, liver, pancreas, lungs) |

#### Zebrafish

- The embryo is **telolecithal** (large yolk). A **blastoderm** sits on top of the **yolk cell**, with an outer **enveloping layer (EVL)** and a **yolk syncytial layer (YSL)** at its margin.
- **Epiboly** begins at about the dome stage (roughly 4 hpf at 28.5 °C), spreading the blastoderm over the yolk. It is driven by YSL actomyosin and microtubule activity as well as tissue-level cell rearrangement.
- At roughly 50% epiboly (about 5 hpf), mesendodermal precursors at the margin internalize, forming a two-layered **germ ring** with a thickened dorsal **shield** (organizer, about 6 hpf). Internalized cells form the **hypoblast** (mesoderm and endoderm) beneath the **epiblast** (ectoderm).
- Cells internalize by a combination of involution and ingression, then migrate toward the animal pole. Dorsal cells converge and extend to form the body axis.
- **Nodal** ligands (Squint and Cyclops) from the margin and YSL induce mesendoderm. Maternal-zygotic mutants of *one-eyed pinhead* (*oep*, a Nodal co-receptor) lack most endoderm and mesoderm.
- Gastrulation ends at the **tailbud** stage (about 10 hpf), with the tail bud serving as a source of new axial tissue.

#### Avian (Chick)

- Before gastrulation, the embryo is a flat disc of **epiblast** over a **hypoblast**. Gastrulation begins at the posterior with the **primitive streak** (approximately HH stages 2 to 4, in the first day of incubation).
- **Vg1/Gdf1** and **Wnt** signaling in the posterior marginal zone (Koller's sickle) initiate streak formation, and large-scale counter-rotating epiblast cell flows ("Polonaise movements") precede and accompany streak elongation.
- At the streak, epiblast cells undergo EMT (basement membrane breakdown, apical constriction), ingress through the **primitive groove**, and spread between the layers. The first ingressing cells displace the hypoblast and form **definitive endoderm**, followed by mesoderm; the cells remaining on the surface form ectoderm.
- **Hensen's node** at the streak's anterior tip is the organizer. Cells passing through it contribute to prechordal plate and notochord. As the node regresses posteriorly, it lays down the notochord.
- Fate along the streak is regionalized: anterior streak cells form endoderm, axial, and paraxial mesoderm, whereas posterior streak cells form lateral plate and extraembryonic mesoderm.

#### Mammal (Mouse and Human)

- After implantation, the embryo is arranged as an **epiblast** and **hypoblast** (primitive endoderm). Mouse epiblast forms a cup-shaped **egg cylinder**, whereas the human epiblast forms a flat **bilaminar disc**.
- **Mouse timeline (approximate)**: primitive streak appears at E6.5, node forms by about E7.5, and gastrulation is largely complete around E8 to E8.5.
- **Human timeline (approximate)**: the primitive streak appears around day 15 to 16 (week 3). Epiblast cells ingress, first displacing the hypoblast to form definitive endoderm and then forming intraembryonic mesoderm, giving a **trilaminar disc**. The **notochordal process** forms around days 16 to 18, and neurulation begins by about day 18 to 20.
- Signals: **Nodal**, **Wnt3**, and **BMP4** (from extraembryonic ectoderm) initiate and pattern the streak. The **anterior visceral endoderm (AVE)** secretes antagonists of Nodal and Wnt (Cerberus-like, Lefty1, Dkk1), restricting streak formation to the posterior and defining anterior identity.
- Representative mouse mutant phenotypes:
  - *Nodal*-null and *Wnt3*-null embryos fail to form a primitive streak or mesoderm.
  - Loss of $\beta$-catenin function disrupts mesoderm formation.
  - *Eomes* mutants fail to complete gastrulation and mesoderm formation.
  - *Brachyury (T)* mutants lack posterior mesoderm and notochord.
  - *Foxa2* mutants lack a functional node and notochord.
  - *Snail* mutants retain E-cadherin in nascent mesoderm and have EMT defects.
- At the **buccopharyngeal (oropharyngeal) membrane** and **cloacal membrane**, ectoderm and endoderm remain in direct contact, with no intervening mesoderm.
- The **primitive streak regresses** caudally. Persistent streak remnants can give rise to **sacrococcygeal teratoma**, a tumor containing tissues derived from all three germ layers.
- Ethical and legal frameworks in many jurisdictions have traditionally limited human embryo culture to 14 days, or the appearance of the primitive streak; the limit remains debated.

#### *Drosophila melanogaster*

- Gastrulation follows the syncytial blastoderm stage and **cellularization** (nuclear cycle 14), when the embryo is an epithelial monolayer around the yolk.
- **Dorsal-ventral patterning**: Toll signaling establishes a ventral-to-dorsal nuclear gradient of the NF-κB homolog **Dorsal**. High levels induce *twist* and *snail* (presumptive mesoderm); intermediate levels specify neuroectoderm; and low levels together with Dpp (BMP homolog) specify dorsal ectoderm and amnioserosa.
- **Ventral furrow**: Twist and Snail drive expression of signals (such as Folded gastrulation, Fog, and the receptor Mist) that activate RhoGEF2 and Rho1, causing apical myosin accumulation and coordinated apical constriction. The ventral furrow invaginates within tens of minutes, forms a tube, and then the mesoderm spreads under the ectoderm (FGF signaling via Heartless).
- **Posterior midgut invagination** internalizes the endoderm primordium.
- **Germ band extension**: Planar-polarized myosin and junction remodeling (T1 transitions, cell intercalation) narrow the tissue dorsoventrally and extend it along the anterior-posterior axis.
- *Drosophila* is an ecdysozoan protostome, but it lacks a notochord and a conserved vertebrate-type organizer.

#### *Caenorhabditis elegans*

- Gastrulation begins at about the 26-cell stage, when two endodermal precursor cells (**Ea** and **Ep**) undergo apical constriction and internalize.
- Specification of endoderm depends on maternal SKN-1 acting in the EMS blastomere and Wnt/Src signaling from the neighboring P2 cell, with downstream *end-1/end-3* and *elt-2* genes.
- Mesoderm precursors (such as MS descendants) internalize subsequently, and the ventral cleft closes by migration of ventral hypodermal cells.

#### Comparison Across Organisms

| Organism | Pre-gastrula structure | Main internalization mode | Organizer equivalent | Key signals |
| --- | --- | --- | --- | --- |
| Sea urchin | Hollow blastula | Ingression (PMCs); invagination (archenteron) | Micromeres (organizer-like signaling) | Wnt/β-catenin, Delta-Notch |
| *Xenopus* | Blastula with blastocoel | Involution at blastopore lip; epiboly | Dorsal blastopore lip (Spemann-Mangold) | β-catenin, Nodal/Vg1, BMP antagonists |
| Zebrafish | Blastoderm on yolk | Involution and ingression at germ ring; epiboly | Shield | Nodal (Squint, Cyclops), BMP, Wnt, FGF |
| Chick | Epiblast over hypoblast | Ingression through primitive streak | Hensen's node | Vg1/Gdf1, Wnt, Nodal, FGF |
| Mouse / human | Egg cylinder / bilaminar disc | Ingression through primitive streak | Node | Nodal, Wnt3, BMP4, FGF8; AVE antagonists |
| *Drosophila* | Cellular blastoderm | Invagination (ventral furrow, posterior midgut) | None (Dorsal gradient patterning) | Dorsal/Toll, Twist, Snail, Dpp |
| *C. elegans* | 26-cell embryo | Apical constriction and ingression (Ea, Ep) | None | SKN-1, Wnt/Src |

### Schematic Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="960" height="400" role="img" aria-label="Schematic of amphibian gastrulation and neurula germ layers">
<rect width="960" height="400" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#222222">Gastrulation and Germ Layer Formation (svg_diagram)</text>

<text x="190" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">A. Amphibian gastrula (schematic)</text>

<circle cx="190" cy="215" r="115" fill="`#fbe7a1`" stroke="`#444444`" stroke-width="2" />

<path d="M 75 215 A 115 115 0 0 1 305 215" fill="none" stroke="`#4a90d9`" stroke-width="12" />

<ellipse cx="140" cy="160" rx="55" ry="26" fill="`#dce9f7`" stroke="`#4a90d9`" stroke-width="1.5" />

<path d="M 294 258 Q 276 208 222 166" fill="none" stroke="`#d9534f`" stroke-width="10" stroke-linecap="round" />

<path d="M 292 272 Q 268 232 214 186" fill="none" stroke="`#ffffff`" stroke-width="9" stroke-linecap="round" />

<circle cx="294" cy="264" r="5" fill="`#000000`" />

<text x="140" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1f5fa8`">Blastocoel</text>

<text x="190" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#7a5c00`">Yolky vegetal endoderm</text>

<text x="190" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1f5fa8`">Ectoderm (epiboly)</text>

<path d="M 120 100 Q 85 118 74 170" fill="none" stroke="`#333333`" stroke-width="1.5" marker-end="url(#arrowhead)" />

<text x="320" y="192" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Archenteron</text>

<line x1="318" y1="190" x2="262" y2="228" stroke="`#333333`" stroke-width="1" />

<path d="M 335 222 Q 335 248 302 260" fill="none" stroke="`#333333`" stroke-width="1.5" marker-end="url(#arrowhead)" />

<text x="340" y="222" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Involution</text>

<text x="320" y="292" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Dorsal blastopore lip</text>

<line x1="318" y1="289" x2="299" y2="268" stroke="`#333333`" stroke-width="1" />

<text x="404" y="306" font-family="Arial, sans-serif" font-size="11" fill="`#333333`"> </text>

<text x="660" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">B. Neurula cross-section (schematic)</text>

<ellipse cx="660" cy="225" rx="125" ry="95" fill="`#ffffff`" stroke="`#4a90d9`" stroke-width="8" />

<circle cx="660" cy="160" r="22" fill="`#9ec5ee`" stroke="`#1f5fa8`" stroke-width="2" />

<circle cx="660" cy="160" r="7" fill="`#ffffff`" />

<circle cx="630" cy="148" r="5" fill="`#7a52b3`" />

<circle cx="690" cy="148" r="5" fill="`#7a52b3`" />

<circle cx="660" cy="205" r="12" fill="`#b52b27`" />

<circle cx="615" cy="200" r="17" fill="`#e57f7a`" stroke="`#b52b27`" stroke-width="1.5" />

<circle cx="705" cy="200" r="17" fill="`#e57f7a`" stroke="`#b52b27`" stroke-width="1.5" />

<circle cx="590" cy="228" r="8" fill="`#f0a39f`" stroke="`#b52b27`" stroke-width="1" />

<circle cx="730" cy="228" r="8" fill="`#f0a39f`" stroke="`#b52b27`" stroke-width="1" />

<ellipse cx="585" cy="265" rx="28" ry="12" fill="`#f6bdb9`" stroke="`#b52b27`" stroke-width="1" />

<ellipse cx="735" cy="265" rx="28" ry="12" fill="`#f6bdb9`" stroke="`#b52b27`" stroke-width="1" />

<ellipse cx="660" cy="272" rx="45" ry="26" fill="`#fbe7a1`" stroke="`#c9a227`" stroke-width="2" />

<ellipse cx="660" cy="272" rx="16" ry="8" fill="`#ffffff`" />

<text x="660" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#b52b27`">Notochord</text>

<text x="525" y="150" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Surface ectoderm</text>

<line x1="530" y1="148" x2="566" y2="166" stroke="`#333333`" stroke-width="1" />

<text x="525" y="228" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Intermediate mesoderm</text>

<line x1="530" y1="226" x2="581" y2="228" stroke="`#333333`" stroke-width="1" />

<text x="525" y="280" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Lateral plate mesoderm</text>

<line x1="530" y1="278" x2="560" y2="268" stroke="`#333333`" stroke-width="1" />

<text x="805" y="132" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Neural crest</text>

<line x1="802" y1="130" x2="696" y2="147" stroke="`#333333`" stroke-width="1" />

<text x="805" y="165" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Neural tube</text>

<line x1="802" y1="163" x2="683" y2="161" stroke="`#333333`" stroke-width="1" />

<text x="805" y="198" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Somite (paraxial mesoderm)</text>

<line x1="802" y1="196" x2="721" y2="199" stroke="`#333333`" stroke-width="1" />

<text x="805" y="278" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Gut tube (endoderm)</text>

<line x1="802" y1="276" x2="706" y2="273" stroke="`#333333`" stroke-width="1" />

<rect x="120" y="360" width="14" height="14" fill="#4a90d9" />
<text x="140" y="372" font-family="Arial, sans-serif" font-size="12" fill="#333333">Ectoderm</text>
<rect x="250" y="360" width="14" height="14" fill="#d9534f" />
<text x="270" y="372" font-family="Arial, sans-serif" font-size="12" fill="#333333">Mesoderm</text>
<rect x="385" y="360" width="14" height="14" fill="#fbe7a1" stroke="#c9a227" />
<text x="405" y="372" font-family="Arial, sans-serif" font-size="12" fill="#333333">Endoderm</text>
<rect x="520" y="360" width="14" height="14" fill="#7a52b3" />
<text x="540" y="372" font-family="Arial, sans-serif" font-size="12" fill="#333333">Neural crest (ectoderm-derived)</text>
<rect x="770" y="360" width="14" height="14" fill="#dce9f7" stroke="#4a90d9" />
<text x="790" y="372" font-family="Arial, sans-serif" font-size="12" fill="#333333">Cavity</text>
</svg>

The diagram is schematic: panel A shows the dorsal lip, involuting mesoderm, archenteron, and displaced blastocoel at mid-gastrula, and panel B shows the major germ layer derivatives after neurulation.

### Left-Right Asymmetry and Axis Consolidation

- In mouse, the ventral node bears motile monocilia that rotate to create a leftward fluid flow (**nodal flow**). This asymmetric signal results in **Nodal** expression in the left lateral plate mesoderm and activation of the transcription factor **Pitx2**, which directs asymmetric organ morphogenesis.
- Primary ciliary dyskinesia (including Kartagener syndrome) is associated with randomized left-right asymmetry, including situs inversus in a substantial fraction of patients.
- Other vertebrates use equivalent ciliated organs (for example, the zebrafish Kupffer's vesicle and the *Xenopus* gastrocoel roof plate); mechanisms in chick differ and involve asymmetric gene expression around the node [Inference on the relative contributions].

### Experimental Approaches

| Approach | Purpose | Notes |
| --- | --- | --- |
| Vital dye and DiI labeling | Fate mapping and tracing cell movements | Classical Vogt-style methods; dyes dilute with division |
| Genetic lineage tracing (Cre-lox, photoconvertible proteins) | Permanent or timed labeling of progenitor populations | Allows fate mapping in mouse and zebrafish |
| Explants (animal cap, marginal zone, Keller sandwiches) | Isolate tissues to test induction and CE | Retains intrinsic behaviors in culture |
| Grafts and transplants | Test organizer activity and fate | Classic Spemann-Mangold design |
| Loss-of-function (mutants, CRISPR/Cas9, morpholinos) | Assess gene necessity | Morpholino off-target effects require controls such as rescue and mutant comparison |
| Gain-of-function (mRNA injection, drugs) | Test sufficiency | Dose and timing matter |
| Live imaging (light-sheet, confocal) | Quantify movements and tissue mechanics | Can track thousands of cells in zebrafish and *Drosophila* |
| Single-cell RNA-seq | Map lineage trajectories and cell states | Reveals transcriptional heterogeneity across the streak |
| Stem cell models (gastruloids, micropatterned colonies) | Reproduce aspects of gastrulation in vitro | Used where human embryos cannot be studied directly |

**Example: Spemann-Mangold organizer transplant**

Design: A piece of dorsal blastopore lip from an unpigmented newt (*Triturus cristatus*) early gastrula was grafted into the ventral side of a pigmented host (*Triturus taeniatus*) gastrula. The difference in pigmentation allowed donor-derived and host-derived tissue to be distinguished.

**Output**

- The host developed a second, partial body axis (including a neural tube and somites) on the ventral side, forming a conjoined-twin-like embryo.
- The donor tissue contributed mainly to the notochord and some axial mesoderm, while most of the secondary neural tube and somite tissue came from host cells, showing that the graft **induced** neighboring host tissue to adopt dorsal fates.

**Example: Directed differentiation of human pluripotent stem cells into germ layers**

In vitro models mimic aspects of gastrulation signaling:

| Target lineage | Typical signaling manipulation | Representative markers |
| --- | --- | --- |
| Neural ectoderm | Dual SMAD inhibition (block BMP and Activin/Nodal) | PAX6, SOX1 |
| Mesoderm | Wnt activation (for example, a GSK3 inhibitor) with BMP/FGF | TBXT (Brachyury), MIXL1, MESP1 |
| Definitive endoderm | High Activin A (Nodal-like) with Wnt activation, then Wnt withdrawal | SOX17, FOXA2, CXCR4 |

Micropatterned human embryonic stem cell colonies treated with BMP4 can self-organize into concentric rings reminiscent of germ layers, with ectoderm-like cells in the center, followed by mesoderm-like, endoderm-like, and extraembryonic-like cells toward the edge. Mouse embryonic stem cell **gastruloids** can break symmetry and elongate with a polarized Brachyury domain. Protocol details vary between cell lines and laboratories.

### Clinical and Pathological Relevance

- **Holoprosencephaly**: Defective midline signaling, including *SHH*, *NODAL*-pathway, *ZIC2*, *SIX3*, and *TGIF1* variants, impairs prechordal plate function and forebrain division. Teratogens such as ethanol can disrupt the pathway during gastrulation in animal models.
- **Heterotaxy and situs inversus**: Variants in *ZIC3*, *NODAL*, *LEFTY*, *CFC1*, and *ACVR2B*, and ciliary motility defects, disturb left-right asymmetry.
- **Caudal regression syndrome and sirenomelia**: Defects in caudal axis formation are associated with maternal diabetes and other factors; the mechanisms are incompletely understood.
- **Sacrococcygeal teratoma**: Persistent primitive streak remnants may give rise to tumors containing tissues of multiple germ layers.
- **Twinning and conjoined twins**: Splitting of the embryonic disc around the time of streak formation can produce conjoined twins; the timing of the split affects the degree of fusion.
- **Teratogen sensitivity**: Early gastrulation (week 3 in humans) is a window in which some exposures cause characteristic midline craniofacial and neural defects.
- **Cancer and EMT**: Reactivation of embryonic EMT programs (Snail, Twist, ZEB) contributes to invasion and metastasis. Brachyury expression is a diagnostic marker for chordoma, a tumor of notochord remnants.
- **Regenerative medicine**: Directed differentiation protocols for cell therapy mimic gastrulation signals to generate cardiomyocytes, hepatocytes, pancreatic beta cells, and neurons.

### Evolutionary Perspective

- **Origins**: Gastrulation-like internalization is found across Metazoa, and the molecular toolkit (Wnt/$\beta$-catenin at the blastopore, Brachyury, and other endomesoderm genes) is conserved from cnidarians to vertebrates. In the sea anemone *Nematostella vectensis*, Wnt/$\beta$-catenin signaling at the oral pole is important for gastrulation and patterning.
- **Sponges** lack typical germ layers, and the status of germ layer homology in ctenophores and placozoans is debated.
- **Dorsal-ventral axis inversion hypothesis**: The BMP/Chordin system (vertebrates) is homologous to Dpp/Sog (*Drosophila*), but the axis polarity is inverted. The vertebrate dorsal side may correspond to the arthropod ventral side, an idea first raised by Geoffroy Saint-Hilaire and supported by molecular data [Inference on the evolutionary interpretation].
- **Mechanistic diversity**: Embryo size, yolk content, and egg architecture drive the variation in how internalization happens (invagination in small yolk-poor eggs, ingression or involution in large yolky eggs, streak formation in amniotes).

### Common Misconceptions

- **"The germ layers are rigid, pure compartments."** Many tissues have mixed origin, and lineage contributions can be complex.
- **"Gastrulation is the same process in all animals."** Outcome is conserved, but morphogenetic routes differ.
- **"Neural induction is simply the absence of BMP."** BMP inhibition is central, but FGF, Wnt, and other signals also matter.
- **"The organizer is a single structure present in all animals."** Organizer-like activity is clear in vertebrates and some other animals, but equivalent functional organizers have not been demonstrated in every species.
- **"The blastopore always becomes the mouth in protostomes."** Variation is common.

### Conclusion

Gastrulation is the developmental stage at which the embryo's basic body plan emerges. Cell movements (invagination, involution, ingression, epiboly, convergent extension) internalize future mesoderm and endoderm and arrange the three germ layers. Nodal, Wnt, BMP, and FGF signaling, organizers, and morphogen gradients assign cell fates and axes. Experimental embryology (from the Spemann-Mangold graft to single-cell genomics and stem cell gastruloids) shows how conserved molecular logic produces diverse morphogenetic strategies, and defects in these processes underlie several human congenital disorders.

**Related Topics**

- Neurulation and neural tube formation
- Somitogenesis and the segmentation clock
- Organogenesis (heart, gut, kidney, limb)
- Morphogens and gradient interpretation
- Epithelial-to-mesenchymal transition in development and cancer
- Hox genes and anterior-posterior patterning
- Neural crest migration and differentiation
- Left-right asymmetry and ciliary biology
- Pluripotent stem cells, embryoid bodies, and gastruloids
- Evolution of germ layers and body plans (evo-devo)
- Teratology and critical periods of development