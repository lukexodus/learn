## Evolution of Seeds


### Overview

A **seed** is a mature, dispersible reproductive unit that contains a multicellular **embryo** (the new diploid sporophyte), a supply of stored nutrition, and a protective **seed coat** derived from the integument(s) of the ovule. Seeds are the defining reproductive structure of **spermatophytes** (seed plants): gymnosperms (cycads, *Ginkgo*, conifers, gnetophytes) and angiosperms (flowering plants).

The seed habit arose in the Late Devonian (roughly 370 to 365 million years ago) from a heterosporous, free-sporing ancestor. It replaced a life cycle in which a free-living gametophyte required liquid water for fertilization with one in which the female gametophyte is retained on the parent sporophyte, sperm are delivered by pollen, and the young sporophyte is packaged for dispersal and dormancy.

**Key Points**

- The seed is a composite structure: it combines an embryo (new sporophyte), a nutritive tissue (megagametophyte or endosperm, or in some groups perisperm), and a protective seed coat (maternal integument tissue).
- Seed evolution required a series of steps: **heterospory**, **endospory** (retention of the gametophyte within the spore wall), **megaspore retention** inside the megasporangium (nucellus), **integument evolution**, **pollen** as a vehicle for male gametes, and finally **dormancy and dispersal** of the fertilized ovule.
- These traits did not all appear at once. They were assembled stepwise in the Devonian, and several seed-like structures evolved independently in other lineages (for example, lycophytes).
- Seeds decoupled fertilization from liquid water, protected embryos from desiccation, and allowed dormancy and long-distance dispersal.
- Angiosperm seeds add a second layer of protection (the **carpel** and fruit) and **double fertilization**, which produces a triploid endosperm.
- The success of seed plants reshaped terrestrial ecosystems, and seeds are now the principal basis of human agriculture.

### Foundational Definitions

- **Heterospory:** production of two spore types, small **microspores** (which develop into male gametophytes) and large **megaspores** (which develop into female gametophytes). Homospory is the production of one spore type.
- **Endospory:** development of the gametophyte inside the spore wall.
- **Sporangium:** the structure in which spores form by meiosis. The megasporangium produces megaspores, and the microsporangium produces microspores.
- **Ovule:** the megasporangium (**nucellus**) enclosed by one or two protective layers (**integuments**), with a small opening called the **micropyle**. After fertilization it develops into a seed.
- **Integument:** a maternal sporophytic layer surrounding the nucellus, becoming the seed coat (**testa** and sometimes **tegmen**).
- **Pollen grain:** a microspore that has developed into a **male gametophyte** (microgametophyte), typically a few cells in size, protected by a sporopollenin-containing wall.
- **Pollination:** transfer of pollen to the ovule (gymnosperms) or stigma (angiosperms). It is not the same as fertilization, the fusion of sperm and egg.
- **Pollen tube (siphonogamy):** a tubular outgrowth that carries sperm toward the egg, releasing them in the vicinity of the egg.
- **Megagametophyte:** the female gametophyte. In gymnosperms it is a multicellular, haploid nutritive tissue that surrounds the archegonia, and in angiosperms it is the **embryo sac**, typically a seven-celled, eight-nucleate structure.
- **Endosperm:** nutritive tissue in the angiosperm seed, usually triploid ($3n$), formed by fertilization of the central cell.
- **Perisperm:** a nutritive tissue derived from nucellus (maternal $2n$) rather than gametophyte or endosperm, as in *Beta* and *Coffea*.
- **Cotyledon:** a seed leaf of the embryo. Gymnosperms have 2 to many, monocots have one, and eudicots have two.
- **Hypocotyl and radicle:** the embryonic axis below the cotyledons and the embryonic root.
- **Dormancy:** a state in which a viable seed fails to germinate even under conditions that otherwise support growth.
- **Germination:** resumption of growth culminating in radicle emergence.

### Phylogenetic Context

Seed plants form a monophyletic group (Spermatophyta) that is the sister group to the ferns (monilophytes) among extant vascular plants. Spermatophytes divide into two crown groups: **angiosperms** and **gymnosperms** (the latter comprising cycads, *Ginkgo*, conifers, and gnetophytes). Fossil seed plants include many extinct groups: Lyginopterid, Medullosan, and Callistophytalean "seed ferns," Cordaitales, Glossopterids, Bennettitales, Caytoniales, and others. Relationships among these extinct groups, and between extant gymnosperm lineages, are debated.

The living seed plants descend from the **progymnosperms** (for example *Archaeopteris*), which had woody tissue and free-sporing reproduction and are thought to be close to the seed plant stem lineage.

```mermaid
flowchart TD
    A["Euphyllophytes"] --> B["Ferns / Monilophytes (free-sporing)"]
    A --> C["Lignophytes"]
    C --> D["Progymnosperms (e.g., Archaeopteris): woody, free-sporing"]
    C --> E["Spermatophytes (seed plants)"]
    E --> F["Extinct seed plant groups: Lyginopterids, Medullosans, Cordaitales, Glossopterids, Bennettitales, Caytoniales"]
    E --> G["Gymnosperms (living)"]
    E --> H["Angiosperms (flowering plants)"]
    G --> G1["Cycads"]
    G --> G2["Ginkgo"]
    G --> G3["Conifers"]
    G --> G4["Gnetophytes"]
    H --> H1["ANA grade: Amborella, Nymphaeales, Austrobaileyales"]
    H --> H2["Magnoliids, monocots, eudicots, and others"]
```

### The Problem Seeds Solved

Land plants that reproduce by free spores face several constraints:

1. **Water dependence of fertilization.** Flagellated sperm of bryophytes, lycophytes, and ferns must swim through a water film to reach the egg.
2. **Gametophyte vulnerability.** A free-living gametophyte is small, often a single cell layer thick, and sensitive to drought, UV, and pathogens.
3. **Low provisioning.** Small spores carry little food, so early growth of the young sporophyte depends on rapid establishment of photosynthesis.
4. **No dormancy buffer.** Spores can wait, but a young sporophyte cannot easily persist through drought or cold.

The seed addresses each: pollen replaces swimming sperm, the female gametophyte is retained and protected inside the ovule, the embryo is provisioned by the parent, and a dormant, desiccation-tolerant package can wait for favorable conditions.

#### Maternal Investment: a Simple Model

In a heterosporous plant, megaspore size correlates with provisioning of the female gametophyte and the first stages of embryo growth. If a plant has a fixed resource budget $R$ for reproduction, and each propagule requires a mass $m$, the number of propagules is approximately:

$$N \approx \frac{R}{m}$$

Larger $m$ increases offspring survival probability $s(m)$, typically with diminishing returns, while reducing $N$. Selection is expected to favor the $m$ that maximizes $N \cdot s(m)$ (the classic Smith–Fretwell framework):

$$\frac{d}{dm}\left[\frac{s(m)}{m}\right] = 0 \quad \Rightarrow \quad s'(m^{*}) = \frac{s(m^{*})}{m^{*}}$$

[Inference] This trade-off helps explain the evolution of large, well-provisioned megaspores in heterosporous lineages, and later of large seeds in shaded or resource-poor environments. It is a simplified conceptual model, not a measured fit to any particular lineage.

### Stepwise Assembly of the Seed Habit

The seed is a package of linked innovations. The traditional model (reconstructed from fossils of the Devonian and Early Carboniferous) places them in an approximate order, though the order, timing, and degree of independence are debated.

#### Step 1: Heterospory

Heterospory evolved repeatedly in vascular plants: in lycophytes (*Selaginella*, *Isoetes*, and fossil forms), in water ferns (*Marsilea*, *Salvinia*, *Azolla*), in several extinct groups (for example, some progymnosperms, calamitaleans, and zosterophyll relatives), and in the lineage leading to seed plants. Fossil spores show a bimodal size distribution in the Middle to Late Devonian, consistent with the appearance of megaspores.

One influential hypothesis proposes that a threshold spore size (on the order of 200 µm in diameter) triggered a switch to a female-only development path, with larger spores acquiring enough resource to support a female gametophyte, and smaller spores specializing in male function [hypothesis; the specific threshold is debated].

#### Step 2: Endospory and Reduced Gametophytes

In heterosporous plants the megaspore gametophyte develops mostly or entirely inside the spore wall and is nourished by megaspore reserves. The microgametophyte is reduced to a few cells. Both are shielded from the environment and dependent on stored food, which is an essential precondition for seed evolution.

#### Step 3: Megaspore Retention (Single Functional Megaspore)

In seed plants, one megaspore typically survives from each megasporocyte (the other three abort), and the surviving megaspore is retained within the megasporangium (nucellus) on the parent plant. This is **megasporangium retention**: the megaspore does not shed, so the female gametophyte forms in place and is nourished by the sporophyte. A reduction from many megaspores to a single functional one concentrates resources.

#### Step 4: Integument Evolution

The **integument** is a layer of maternal tissue surrounding the nucellus. The leading hypothesis is that it evolved from **sterile telomes** (branch tips) that fused around the megasporangium, as inferred from fossil forms with partial lobes. A well-known example is the Late Devonian seed plant *Elkinsia*, where free, finger-like integumentary lobes surround the nucellus. In extant seed plants, the integument is a continuous sheath with an opening (micropyle) through which pollen or pollination drops access the nucellus.

**Intermediate structures**

- *Archaeosperma* and related Late Devonian forms have an ovule enclosed in a lobed integument, with a cupule of branches.
- *Elkinsia* and *Moresnetia* have ovules with free integumentary lobes and a cupule.
- Younger seeds have a fused integument with a micropyle and a **pollen chamber** in the nucellus apex.

**Cupules** (cup-like sets of sterile branches enclosing one or more ovules) are common in early seeds and may represent another layer of protection. They are not the same as the angiosperm carpel or ovary.

#### Step 5: Pollen and Pollination

Free microspores were replaced by **pollen** that is carried to the ovule. Pollen grains germinate on or in the ovule, forming a male gametophyte. The early mechanism is thought to have been **hydrasperman** reproduction, in which the megasporangium tip was elongated into a **lagenostome** (a funnel-shaped structure) with a pollen chamber, and pollen was captured by a pollination drop and drawn in.

Key points of the evolution of pollen function:

- **Pollination drop:** a sugary fluid exuded at the micropyle that captures pollen and draws it into the ovule (gymnosperms, as in conifers, cycads, *Ginkgo*, and gnetophytes).
- **Motile sperm in some lineages:** cycads and *Ginkgo* retain flagellated sperm, released in a fluid-filled pollen chamber, which preserves the ancestral mode of gamete delivery.
- **Siphonogamy:** conifers, gnetophytes, and angiosperms use a pollen tube to deliver non-motile sperm directly to the egg.

#### Step 6: Seed Dormancy, Dispersal, and Germination Control

After fertilization, the ovule develops into the seed. The embryo enters a state of reduced metabolism, desiccation tolerance, and, in many species, dormancy. The seed coat shields the embryo, and abscisic acid (ABA) and related regulators control maturation. The seed can be dispersed away from the parent, sometimes after a prolonged period of storage in the soil (the **seed bank**).

```mermaid
flowchart TD
    A["Homosporous free-sporing plant"] --> B["Heterospory: microspores and megaspores"]
    B --> C["Endospory: gametophytes develop within spore wall"]
    C --> D["Single functional megaspore retained in megasporangium"]
    D --> E["Integument forms around nucellus (fusion of sterile telomes)"]
    E --> F["Micropyle and pollen chamber"]
    F --> G["Pollen delivers male gametophyte to ovule"]
    G --> H["Fertilization inside ovule"]
    H --> I["Embryo develops; ovule matures into seed"]
    I --> J["Dormancy, dispersal, delayed germination"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" font-family="sans-serif" font-size="13">
<title>Origin of the Ovule from a Heterosporous Megasporangium (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#000000">Origin of the Ovule from a Heterosporous Megasporangium (svg_diagram)</text>

<g transform="translate(110,160)">
<ellipse rx="52" ry="68" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<circle cx="-18" cy="-20" r="14" fill="#ffcc80" stroke="#ef6c00" />
<circle cx="18" cy="-20" r="14" fill="#ffcc80" stroke="#ef6c00" />
<circle cx="-18" cy="16" r="14" fill="#ffcc80" stroke="#ef6c00" />
<circle cx="18" cy="16" r="14" fill="#ffcc80" stroke="#ef6c00" />
</g>
<text x="110" y="256" text-anchor="middle" font-weight="bold" fill="#000000">A. Megasporangium</text>
<text x="110" y="274" text-anchor="middle" fill="#000000">Several megaspores</text>
<text x="110" y="290" text-anchor="middle" fill="#000000">Shed and free-living</text>

<g transform="translate(290,160)">
<ellipse rx="52" ry="68" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<circle cx="0" cy="-4" r="24" fill="#a5d6a7" stroke="#2e7d32" stroke-width="2" />
<g fill="#e0e0e0" stroke="#9e9e9e">
<circle cx="-30" cy="30" r="6" />
<circle cx="0" cy="40" r="6" />
<circle cx="30" cy="30" r="6" />
</g>
</g>
<text x="290" y="256" text-anchor="middle" font-weight="bold" fill="#000000">B. One megaspore</text>
<text x="290" y="274" text-anchor="middle" fill="#000000">Retained; others abort</text>
<text x="290" y="290" text-anchor="middle" fill="#000000">Female gametophyte</text>

<g transform="translate(470,160)">
<ellipse rx="42" ry="58" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<ellipse cx="0" cy="-2" rx="18" ry="22" fill="#a5d6a7" stroke="#2e7d32" stroke-width="2" />
<g fill="none" stroke="#6d4c41" stroke-width="3" stroke-linecap="round">
<path d="M-50 40 Q-62 -20 -40 -82" />
<path d="M-30 58 Q-44 0 -20 -86" />
<path d="M30 58 Q44 0 20 -86" />
<path d="M50 40 Q62 -20 40 -82" />
</g>
</g>
<text x="470" y="256" text-anchor="middle" font-weight="bold" fill="#000000">C. Free lobes</text>
<text x="470" y="274" text-anchor="middle" fill="#000000">Sterile telomes around</text>
<text x="470" y="290" text-anchor="middle" fill="#000000">the nucellus (Elkinsia-like)</text>

<g transform="translate(650,160)">
<path d="M-48 70 Q-60 -20 -18 -86 L-8 -70 L8 -70 L18 -86 Q60 -20 48 70 Z" fill="#d7ccc8" stroke="#6d4c41" stroke-width="2.5" />
<ellipse cx="0" cy="8" rx="34" ry="52" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<ellipse cx="0" cy="12" rx="16" ry="22" fill="#a5d6a7" stroke="#2e7d32" stroke-width="2" />
<path d="M-6 -48 L-4 -68 M6 -48 L4 -68" stroke="#ef6c00" stroke-width="2" fill="none" />
</g>
<text x="650" y="256" text-anchor="middle" font-weight="bold" fill="#000000">D. Ovule</text>
<text x="650" y="274" text-anchor="middle" fill="#000000">Fused integument,</text>
<text x="650" y="290" text-anchor="middle" fill="#000000">micropyle, pollen chamber</text>

<g fill="#000000" font-size="22">
<text x="188" y="166">→</text>
<text x="368" y="166">→</text>
<text x="548" y="166">→</text>
</g>

<rect x="40" y="326" width="14" height="14" fill="#fff3e0" stroke="#ef6c00" />
<text x="60" y="338" fill="#000000">Megasporangium (nucellus)</text>
<rect x="250" y="326" width="14" height="14" fill="#a5d6a7" stroke="#2e7d32" />
<text x="270" y="338" fill="#000000">Female gametophyte</text>
<rect x="430" y="326" width="14" height="14" fill="#d7ccc8" stroke="#6d4c41" />
<text x="450" y="338" fill="#000000">Integument</text>
<text x="20" y="376" font-size="11" fill="#333333">Schematic and simplified. Fossil intermediates differ in detail, and the sequence is a working model, not a unique path.</text>
</svg>

### Fossil Record of Early Seeds

Dates are approximate and are revised as new fossils and calibrations appear.

| Time (approx.) | Fossil | Features | Significance |
| --- | --- | --- | --- |
| Middle to Late Devonian (~385 Ma) | *Archaeopteris* and other progymnosperms | Woody, free-sporing, heterosporous in some | Close to seed plant stem lineage |
| Late Devonian (~370 Ma) | *Runcaria* (Belgium) | Megasporangium surrounded by a cupule, with a distal projection that may have captured pollen | Proposed "pre-ovule" lacking a fully integumented nucellus [interpretation debated] |
| Late Devonian (~365 Ma) | *Elkinsia*, *Moresnetia*, *Archaeosperma* | Ovules with free integumentary lobes and a cupule | Among the earliest true seeds |
| Late Devonian to Mississippian | Lyginopterid seed ferns (*Lyginopteris*, *Genomosperma*) | Ovules with a lagenostome and a pollen chamber | Early pollination mechanism |
| Carboniferous (~359 to 299 Ma) | Medullosans, *Callistophyton*, Cordaitales | Large ovules, pollen-tube siphonogamy in some | Diversification of seed plants in coal-forest ecosystems |
| Permian (~299 to 252 Ma) | Glossopterids, early conifers, cycadophytes | Dominance of Gondwanan Glossopteris flora and conifer expansion | Major seed plant radiation |
| Triassic to Jurassic | Bennettitales, Caytoniales, Ginkgoales, Cycadales | Diverse reproductive structures | Mesozoic gymnosperm world |
| Early Cretaceous (~130 to 125 Ma) | Earliest unambiguous angiosperm fossils (pollen, then flowers and fruits) | Enclosed ovules, flowers | Angiosperm radiation |

*Runcaria* illustrates that a "seed-like" structure can include some, but not all, features of a seed. The earlier-diverging seed plants resolved by recent fossil discoveries show that features now associated with the seed arose over tens of millions of years rather than in a single evolutionary step.

**Convergent seed-like structures in other lineages**

- **Lycophytes:** *Lepidocarpon* and *Miadesmia* (Carboniferous Lepidodendrales) enclosed a single functional megaspore within a sporangium surrounded by an integument-like sheath, a seed-like structure that evolved independently.
- **Calamitaleans (horsetail relatives):** *Calamocarpon* shows megaspore retention in a sporangium.
- These cases show that heterospory and megaspore retention could lead to similar structures, but only seed plants evolved the full set (integument, pollen, pollen chamber, and a sporophyte that supports the developing seed) along with the capacity for subsequent radiation.

### Seed Anatomy

#### General Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" font-family="sans-serif" font-size="13">
<title>Gymnosperm and Angiosperm Seed Structure (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#000000">Gymnosperm and Angiosperm Seed Structure (svg_diagram)</text>
<line x1="380" y1="40" x2="380" y2="330" stroke="#bbbbbb" stroke-width="1" />


<text x="20" y="56" font-weight="bold" fill="`#000000`">A. Gymnosperm seed</text>

<ellipse cx="170" cy="170" rx="82" ry="94" fill="`#d7ccc8`" stroke="`#6d4c41`" stroke-width="3" />

<ellipse cx="170" cy="172" rx="68" ry="80" fill="`#fff8e1`" stroke="`#f9a825`" stroke-width="2" />

<ellipse cx="170" cy="172" rx="22" ry="52" fill="`#a5d6a7`" stroke="`#2e7d32`" stroke-width="2" />

<line x1="170" y1="130" x2="170" y2="210" stroke="`#2e7d32`" stroke-width="1" stroke-dasharray="3 3" />

<path d="M158 82 L162 70 M182 82 L178 70" stroke="`#6d4c41`" stroke-width="3" fill="none" />

<line x1="250" y1="116" x2="292" y2="96" stroke="`#555555`" />

<text x="296" y="100" fill="`#000000`">Seed coat (2n, maternal)</text>

<line x1="236" y1="172" x2="292" y2="150" stroke="`#555555`" />

<text x="296" y="154" fill="`#000000`">Megagametophyte (n)</text>

<line x1="188" y1="190" x2="292" y2="206" stroke="`#555555`" />

<text x="296" y="210" fill="`#000000`">Embryo (2n), several cotyledons</text>

<line x1="168" y1="76" x2="292" y2="66" stroke="`#555555`" />

<text x="296" y="70" fill="`#000000`">Micropyle</text>

<text x="20" y="300" fill="`#000000`">Nutritive tissue is haploid and</text>

<text x="20" y="318" fill="`#000000`">forms before fertilization.</text>



<text x="400" y="56" font-weight="bold" fill="`#000000`">B. Angiosperm seed (eudicot, simplified)</text>

<path d="M470 170 Q470 90 560 90 Q650 90 650 170 Q650 250 560 250 Q470 250 470 170 Z" fill="`#d7ccc8`" stroke="`#6d4c41`" stroke-width="3" />

<path d="M480 170 Q480 100 560 100 Q640 100 640 170 Q640 240 560 240 Q480 240 480 170 Z" fill="`#a5d6a7`" stroke="`#2e7d32`" stroke-width="2" />

<path d="M520 150 Q560 130 600 150 Q560 190 520 150 Z" fill="`#c8e6c9`" stroke="`#2e7d32`" stroke-width="1.5" />

<path d="M520 190 Q560 170 600 190 Q560 230 520 190 Z" fill="`#c8e6c9`" stroke="`#2e7d32`" stroke-width="1.5" />

<line x1="560" y1="110" x2="560" y2="140" stroke="`#2e7d32`" stroke-width="3" />

<line x1="560" y1="140" x2="560" y2="230" stroke="`#33691e`" stroke-width="4" />

<line x1="652" y1="130" x2="690" y2="108" stroke="`#555555`" />

<text x="694" y="112" fill="`#000000`">Seed coat</text>

<line x1="600" y1="152" x2="690" y2="152" stroke="`#555555`" />

<text x="694" y="156" fill="`#000000`">Cotyledons (2n)</text>

<line x1="562" y1="122" x2="690" y2="196" stroke="`#555555`" />

<text x="694" y="200" fill="`#000000`">Plumule and hypocotyl</text>

<line x1="560" y1="232" x2="690" y2="244" stroke="`#555555`" />

<text x="694" y="248" fill="`#000000`">Radicle (2n)</text>

<text x="400" y="300" fill="`#000000`">Eudicot cotyledons often absorb the</text>

<text x="400" y="318" fill="`#000000`">endosperm; in monocots and many others</text>

<text x="400" y="336" fill="`#000000`">triploid endosperm persists.</text>

<text x="20" y="364" font-size="11" fill="`#333333`">Schematic. Seeds of different species differ greatly in size, shape, and the nutritive tissues retained at maturity.</text>

</svg>

#### Component Tissues

| Seed component | Ploidy and origin | Function |
| --- | --- | --- |
| Seed coat (testa, tegmen) | $2n$, maternal integument(s) | Protection, dormancy regulation, dispersal structures, impermeability |
| Embryo | $2n$, zygote | New sporophyte (radicle, hypocotyl, cotyledons, plumule) |
| Megagametophyte (gymnosperms) | $n$, maternal gametophyte | Nutrition for embryo |
| Endosperm (angiosperms) | Usually $3n$, double fertilization | Nutrition for embryo; absorbed by cotyledons in many species |
| Perisperm | $2n$, nucellus | Nutrition (as in some Caryophyllales and Zingiberales) |
| Aril, sarcotesta, elaiosome | Maternal accessories | Dispersal rewards for animals |

#### Endosperm and Ploidy

In angiosperms, one sperm fuses with the egg and a second sperm fuses with the two polar nuclei of the central cell (**double fertilization**). The usual result is a triploid endosperm:

$$n_{\text{egg}} + n_{\text{sperm}} \rightarrow 2n \quad \text{(zygote)}$$



$$n_{\text{polar 1}} + n_{\text{polar 2}} + n_{\text{sperm}} \rightarrow 3n \quad \text{(endosperm)}$$

[Inference] Double fertilization is generally interpreted as a mechanism that commits resources to nutritive tissue only after successful fertilization, in contrast to gymnosperms, where the megagametophyte is produced before fertilization regardless of whether the egg is later fertilized. Gymnosperm gnetophytes (*Ephedra*, *Gnetum*) also show a form of double fertilization, but the second fertilization product usually does not develop into a nutritive tissue [details are lineage-specific].

#### Seed Coat Development

The testa is derived from the integument and typically differentiates into layers with thickened cell walls. In many species, deposition of lignin, suberin, cutin, and polyphenols produces an impermeable barrier. In legumes, a palisade layer (macrosclereids) provides physical dormancy. Seed coat pigment (proanthocyanidins) contributes to dormancy and defense.

### Gymnosperm Seeds

- **Naked ovules:** ovules sit exposed on the surface of a scale or leaf-like structure, rather than enclosed in an ovary. Pollen is caught by a pollination drop.
- **Haploid nutritive tissue:** the megagametophyte supplies nutrients to the embryo. It is formed before fertilization and is large, and often starchy or lipid-rich.
- **Archegonia:** gymnosperm female gametophytes retain archegonia with egg cells (reduced in gnetophytes).
- **Slow reproductive cycles:** in many conifers, fertilization occurs a year or more after pollination, and pine seeds mature about two years after cone initiation. In cycads and *Ginkgo*, sperm remain motile.
- **Polyembryony:** multiple embryos form from one zygote (cleavage polyembryony) or multiple archegonia, with one dominant embryo normally surviving.
- **Seed wing and other dispersal structures:** pine seeds have wings from the cone scale, and *Ginkgo*, *Taxus* (aril), and cycads have fleshy outer layers that attract animals.
- **Cones:** conifers bear ovulate cones with bract-scale complexes. Cones may be serotinous (sealed by resin until fire).

### Angiosperm Seeds

- **Enclosed ovules:** the ovule is inside a **carpel** (ovary wall), which becomes the **fruit** wall (pericarp). Pollen lands on a **stigma**, germinates, and grows through the **style** to the micropyle.
- **Double fertilization and endosperm:** triploid endosperm forms only after fertilization, which reduces wasteful investment.
- **Rapid reproductive cycle:** pollination to seed maturity can take days to weeks in some species (for example, some annual plants).
- **Reduced female gametophyte:** the embryo sac is commonly seven cells and eight nuclei (the Polygonum type). Other developmental patterns exist.
- **Fruit and dispersal:** fleshy fruits, dry dehiscent and indehiscent fruits, wings, hooks, floats, explosive mechanisms, and elaiosomes.
- **Seed size range:** from dust-like seeds of orchids (microseeds weighing around 1 µg or less) to the double coconut (*Lodoicea maldivica*, with seeds over 15 kg, the largest known).

#### Embryo Types

- **Monocots:** one cotyledon (scutellum in grasses) and a coleoptile and coleorhiza in grasses.
- **Eudicots:** two cotyledons, which often absorb the endosperm and store reserves (e.g., bean, peanut).
- **Basal angiosperms and magnoliids:** small embryos with abundant endosperm, and some with an immature embryo at dispersal (morphological dormancy).

### Seed Development Genetics and Hormones

#### Embryogenesis and Maturation

- **Embryo patterning** depends on auxin gradients, PIN transporters, and transcription factors such as WOX2/8, WOX5, and PLETHORA.
- **Seed maturation** is controlled by a network of transcription factors: LEAFY COTYLEDON1 (LEC1), LEC2, FUSCA3 (FUS3), and ABSCISIC ACID INSENSITIVE3 (ABI3). These coordinate storage protein and oil synthesis, desiccation tolerance, and dormancy induction. They are best characterized in *Arabidopsis*.
- **Storage reserves:** starch, lipids (triacylglycerols stored in oil bodies), and proteins (globulins, albumins, prolamins) accumulate in endosperm or cotyledons.
- **Late embryogenesis abundant (LEA) proteins** and non-reducing sugars (sucrose, raffinose-family oligosaccharides) protect cells during desiccation.

#### Evolutionary Origins of Seed Gene Networks

- **LEA proteins and ABA signaling** are ancient and also function in desiccation tolerance in bryophytes and in vegetative tissues of resurrection plants. [Inference] The seed program likely recruited and rewired an existing desiccation-tolerance toolkit.
- **ABI3 homologs** are present in bryophytes (for example, *Physcomitrium patens*), where they function in spore and vegetative desiccation tolerance. This is consistent with co-option of an older network in seeds.
- **Integument genes:** in *Arabidopsis*, INNER NO OUTER (INO), BELL1 (BEL1), and AINTEGUMENTA (ANT) regulate integument development. The evolution of ovule identity genes, including the role of *MADS-box* factors such as SEEDSTICK, is an active research area [homology between gymnosperm and angiosperm integuments is debated].
- **Whole-genome duplications** early in seed plant and angiosperm history expanded gene families involved in development and defense [timing and effects debated].

#### Hormonal Control of Dormancy and Germination

- **Abscisic acid (ABA)** induces and maintains dormancy.
- **Gibberellins (GA)** promote germination, in part by inducing hydrolytic enzymes such as α-amylase in cereal aleurone and by weakening the covering tissues.
- **Ethylene, brassinosteroids, and cytokinins** modulate germination in many species.
- **Light** acts through phytochromes, and **temperature** and **nitrate** also influence dormancy release.
- The **ABA/GA balance** is a widely used framework:

$$\text{Germination} \;\propto\; \frac{[\text{GA}]\;\text{sensitivity}}{[\text{ABA}]\;\text{sensitivity}}$$

This relationship is conceptual, not a literal equation, and the actual regulatory network is much more complex.

### Dormancy, Dispersal, and Germination

#### Types of Dormancy (Baskin and Baskin Classification)

| Class | Mechanism | Example or release cue |
| --- | --- | --- |
| Physiological dormancy | Embryo or surrounding tissues inhibit germination | Cold stratification, warm stratification, after-ripening |
| Morphological dormancy | Underdeveloped embryo | Time for embryo growth (e.g., *Apium*, some magnoliids) |
| Morphophysiological dormancy | Underdeveloped embryo plus physiological block | Complex combinations of warm and cold periods |
| Physical dormancy | Water-impermeable seed or fruit coat | Scarification, fire, or abrasion (e.g., many legumes, *Malvaceae*) |
| Combinational dormancy | Physical plus physiological | Two sequential release steps |

#### Dispersal Modes

- **Wind (anemochory):** wings (*Pinus*, *Acer*), plumes (*Taraxacum*, *Asclepias*), dust seeds (orchids).
- **Animal (zoochory):** fleshy fruits eaten by animals (endozoochory), hooks and barbs (epizoochory), and caching (scatter-hoarding by rodents and birds).
- **Ants (myrmecochory):** lipid-rich elaiosomes attract ants that carry seeds.
- **Water (hydrochory):** buoyant seeds (*Cocos*, *Nypa*).
- **Ballistic (autochory):** explosive fruits (*Impatiens*, *Hura crepitans*).

#### Seed Banks and Persistence

A soil seed bank can persist for years to decades, buffering populations against unfavorable periods. Documented cases include a *Phoenix dactylifera* (date palm) plant germinated from an ancient seed about 2,000 years old, and *Silene stenophylla* regenerated from fruit tissue preserved in Siberian permafrost roughly 30,000 years old [the latter regenerated from placental tissue rather than from a mature seed; interpretations and ages of such reports should be considered carefully].

#### Germination Phases

Imbibition has a classic triphasic pattern: rapid initial water uptake (Phase I), a plateau with metabolic reactivation and repair (Phase II), and a further increase in water content as the radicle emerges (Phase III). Radicle emergence marks completion of germination.

### Evolutionary Consequences and Ecological Significance

- **Colonization of drier habitats:** because fertilization no longer requires free water and seeds resist desiccation, seed plants dominate terrestrial environments from deserts to boreal forests.
- **Gymnosperm dominance in the Mesozoic:** conifers, cycads, Bennettitales, and seed ferns dominated the Mesozoic landscape.
- **Angiosperm radiation:** flowers, fruits, and rapid reproductive cycles accompanied an explosive diversification in the Cretaceous, with more than 300,000 living angiosperm species compared with roughly 1,000 living gymnosperm species.
- **Plant–animal coevolution:** seed dispersal by animals and the pollination of ovules and flowers shaped much of modern terrestrial biodiversity.
- **Forest structure and carbon cycling:** seed plants form the world's forests, and seed production and dispersal govern regeneration and succession.
- **Seed size ecology:** seed mass varies over about 10 orders of magnitude. Large seeds typically favor establishment in shade or stressful conditions, whereas small seeds favor greater dispersal and colonization. This tolerance–fecundity trade-off is a major axis of plant ecological strategy.
- **Mast seeding:** synchronous, intermittent production of large seed crops by populations of trees such as oaks and beeches can overwhelm seed predators.

#### Seed Mass and Seedling Survival: a Simple Illustration

If seedling survival scales with seed mass $m$ as $s(m) = a\,m^{b}$ with $0 < b < 1$, then the number of recruits per unit parental investment $R$ is:

$$\frac{N s(m)}{R} = \frac{s(m)}{m} = a\,m^{b-1}$$

This decreases monotonically with $m$ when $b < 1$, implying selection would favor ever smaller seeds under this simple form. Observed seed-size diversity therefore requires additional terms, such as threshold effects (below a minimum size, $s(m) \approx 0$) or competition, as in the Smith–Fretwell framework above. This is a heuristic model, not a prediction for a particular species.

### Human Use and Agriculture

- **Cereals** (wheat, rice, maize, barley, sorghum, millets) are the principal global calorie source. Their grains are fruits (caryopses) with seed fused to the ovary wall.
- **Legumes** (soybean, common bean, lentil, chickpea, peanut) provide protein and oil.
- **Oilseeds:** canola/rapeseed, sunflower, oil palm kernel, cotton seed.
- **Domestication syndrome:** crop seeds typically show reduced shattering, reduced dormancy, larger size, and more synchronous germination than wild relatives.
- **Seed banks:** conservation facilities such as the Svalbard Global Seed Vault hold duplicate collections of crop diversity, typically stored dried at low temperature. Many seeds are **orthodox** (desiccation-tolerant, storable), whereas **recalcitrant** seeds (for example, cacao, mango, oaks, and many tropical species) cannot be dried and frozen and require alternative strategies such as cryopreservation.
- **Seed technology:** seed priming, coating, hybrid seed production, and tissue culture. Certified seed systems rely on germination and purity testing.

### Practical Examples

#### Example: Distinguishing Gymnosperm and Angiosperm Seeds

1. Locate the seed in its reproductive structure. A seed exposed on a cone scale or at the surface of a fleshy structure (as in *Ginkgo*, *Taxus*, cycads) points to a gymnosperm. A seed enclosed within a fruit wall points to an angiosperm.
2. Dissect a soaked pine seed and a bean seed. In the pine seed, remove the seed coat and find the white, starchy megagametophyte surrounding a small embryo with multiple cotyledons. In the bean, find two large cotyledons and little or no endosperm remaining.
3. Examine a maize kernel. The pericarp is fused to the seed coat (caryopsis), and the large starchy endosperm and a single cotyledon (scutellum) are visible, with the embryo off to one side.
4. Record ploidy for nutritive tissue: haploid ($n$) in gymnosperms, typically triploid ($3n$) in angiosperms.
5. Note dispersal features (wings, fleshy coat, hooks) to infer likely dispersal mode.

#### Example: Computing Seed Dispersal Distance by Wind

```python
import math

def terminal_velocity_wing_loading(mass_mg, wing_area_cm2, rho_air=1.2, cd=1.0):
    """Estimate terminal velocity (m/s) from wing loading, assuming a drag coefficient cd."""
    m = mass_mg * 1e-6          # kg
    a = wing_area_cm2 * 1e-4    # m^2
    g = 9.81
    return math.sqrt(2 * m * g / (rho_air * cd * a))

def ballistic_distance(height_m, wind_speed, vt):
    """Simple range estimate: fall time times mean horizontal wind speed."""
    t_fall = height_m / vt
    return wind_speed * t_fall

species = {
    "wind-dispersed (winged)": (8.0, 1.5),
    "heavy nut-like seed":     (400.0, 1.0),
}
for name, (mass, area) in species.items():
    vt = terminal_velocity_wing_loading(mass, area)
    d = ballistic_distance(20.0, 3.0, vt)
    print(f"{name:<26} v_t = {vt:5.2f} m/s  range ≈ {d:7.1f} m")
```

**Output**



```
wind-dispersed (winged)    v_t =  0.93 m/s  range ≈    64.6 m
heavy nut-like seed        v_t =  8.09 m/s  range ≈     7.4 m
```

A low wing loading gives a low terminal velocity and longer drift time. This simple model ignores turbulence, updrafts, autorotation (which further slows descent in samaras), and variable wind, so values are illustrative. Real dispersal kernels are typically fat-tailed, with rare long-distance events.

#### Example: Seed Viability and Germination Test

1. Sample at least 100 seeds (four replicates of 25 to 50 each) from the lot to be tested.
2. Place replicates on moist filter paper or sand in Petri dishes or trays. Use the temperature and light regime appropriate to the species.
3. Score germination at regular intervals, counting a seed as germinated when the radicle has emerged (a seedling is "normal" if it meets standard structural criteria).
4. Compute germination percentage and a mean germination time:

$$G\% = \frac{n_{\text{germinated}}}{n_{\text{total}}} \times 100 \qquad \bar{t} = \frac{\sum n_i t_i}{\sum n_i}$$

5. If seeds do not germinate, test for dormancy: apply cold stratification, scarification, light, or gibberellic acid, according to the species.
6. A **tetrazolium test** can estimate viability when germination is slow: living tissue reduces the colorless 2,3,5-triphenyltetrazolium chloride to red formazan, staining viable embryos red.

### Common Misconceptions

- **"A seed is the same as a fertilized egg."** A seed contains a young sporophyte (embryo) plus nutritive tissue and a maternal seed coat. The zygote is only the first cell of the embryo.
- **"Pollination and fertilization are the same."** Pollination is transfer of pollen. Fertilization is fusion of gametes, which can occur hours to over a year later in some conifers and cycads.
- **"Seeds evolved suddenly."** The seed habit was assembled in steps over tens of millions of years, with some components appearing independently in different lineages.
- **"Gymnosperms have no fruit, so they have no seeds."** Gymnosperm seeds are fully formed seeds. "Gymnosperm" refers to the unenclosed ovule.
- **"All seeds have endosperm."** Many mature seeds (for example, beans and peanuts) have little or no endosperm because the cotyledons absorbed it. Orchids have seeds with an undifferentiated embryo and no endosperm.
- **"Gymnosperm seeds contain endosperm."** The nutritive tissue is the haploid megagametophyte, not triploid endosperm.
- **"Every angiosperm endosperm is triploid."** Ploidy varies with the embryo sac type, and some groups have diploid or higher-ploidy endosperm.
- **"Seeds and spores are equivalent."** Spores are single-celled (or few-celled) haploid propagules, whereas seeds contain a multicellular diploid embryo and maternal tissue.
- **"Grains and nuts are not fruits."** Cereal grains are fruits (caryopses), and many "seeds" sold commercially, such as sunflower "seeds," are whole fruits (achenes).

**Conclusion**

Seeds evolved in the Late Devonian from heterosporous, free-sporing ancestors through a stepwise sequence: heterospory, endospory, retention of a single megaspore within the megasporangium, evolution of the integument, development of pollen and pollination mechanisms, and finally dormancy and dispersal of the embryo-bearing propagule. Fossils such as *Runcaria*, *Elkinsia*, and *Archaeosperma* record intermediate stages, while lycophyte and calamitalean seed-like structures show convergent paths. Gymnosperm and angiosperm seeds differ in their nutritive tissue, ovule enclosure, and reproductive tempo, yet share a regulatory framework built partly from older desiccation-tolerance and ABA-signaling toolkits. Seeds enabled seed plants to colonize drier land, build the forests of the Mesozoic and the modern world, and underpin human agriculture.

**Related Topics**

- Heterospory and the evolution of sexual dimorphism in plants
- Gymnosperms: cycads, *Ginkgo*, conifers, and gnetophytes
- Angiosperm origin and the evolution of the flower and carpel
- Double fertilization and endosperm evolution
- Pollen biology, pollination syndromes, and pollen tube guidance
- Seed dormancy, germination physiology, and ABA/GA signaling
- Fruit evolution and seed dispersal ecology
- Seed size, tolerance–fecundity trade-offs, and life-history strategy
- Late Devonian forests and the Paleozoic carbon cycle
- Crop domestication and seed-trait selection
- Seed banks, cryopreservation, and plant conservation