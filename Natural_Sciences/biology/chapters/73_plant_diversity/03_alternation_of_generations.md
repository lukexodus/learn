## Alternation of Generations

### Overview

Alternation of generations is the life-cycle pattern found in all land plants (Embryophyta) and many algae, in which a multicellular haploid stage (the **gametophyte**) and a multicellular diploid stage (the **sporophyte**) alternate, each arising from the other through a distinct developmental transition. This distinguishes plants from animals, in which the only haploid stage is a single-celled gamete.

### Key Points

- The gametophyte ($n$) produces gametes by **mitosis**, not meiosis, because it is already haploid.
- The sporophyte ($2n$) produces haploid spores by **meiosis**; these spores germinate directly into gametophytes without fusing with another cell.
- Fertilization (syngamy) of two gametes restores diploidy and initiates the sporophyte generation; meiosis in sporangia restores haploidy and initiates the gametophyte generation.
- The two generations can be morphologically similar (**isomorphic**, e.g., some green algae like *Ulva*) or dissimilar (**heteromorphic**, the condition in all land plants).
- Across land plant evolution, there is a clear trend of the gametophyte becoming reduced and the sporophyte becoming dominant, from bryophytes (gametophyte-dominant) to tracheophytes (sporophyte-dominant).

### The Two Generations Defined

**Gametophyte (haploid, $n$)**

- Arises from germination of a haploid spore.
- Grows by mitotic divisions into a multicellular haploid organism.
- Produces gametes (sperm and/or eggs) via mitosis in specialized organs called **gametangia** — the **antheridium** (produces sperm) and the **archegonium** (produces a single egg).
- In bryophytes this is the dominant, photosynthetic, free-living phase.

**Sporophyte (diploid, $2n$)**

- Arises from the zygote formed by fusion of gametes.
- Grows by mitotic divisions into a multicellular diploid organism.
- Produces haploid spores via meiosis within a **sporangium**.
- In vascular plants (ferns, gymnosperms, angiosperms) this is the dominant, long-lived, structurally complex phase.

### The Life-Cycle Sequence

1. Sporophyte ($2n$) undergoes **meiosis** in sporangia → haploid spores ($n$).
2. Spore germinates → grows mitotically into gametophyte ($n$).
3. Gametophyte produces gametes ($n$) via **mitosis** in gametangia.
4. Gametes fuse (**syngamy/fertilization**) → diploid zygote ($2n$).
5. Zygote grows mitotically into a new sporophyte ($2n$).
6. Cycle repeats from step 1.

```mermaid
flowchart LR
    A["Sporophyte (2n)"] -->|Meiosis| B["Spores (n)"]
    B -->|Mitosis / germination| C["Gametophyte (n)"]
    C -->|Mitosis| D["Gametes (n)"]
    D -->|Fertilization / Syngamy| E["Zygote (2n)"]
    E -->|Mitosis| A
```

### Diagram: Generalized Cycle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 480" font-family="Helvetica, Arial, sans-serif">
<text x="320" y="30" text-anchor="middle" font-size="18" font-weight="bold">Alternation of Generations (svg_diagram)</text>

<rect x="230" y="60" width="180" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="320" y="85" text-anchor="middle" font-size="14" font-weight="bold">Sporophyte</text>
<text x="320" y="105" text-anchor="middle" font-size="13">2n</text>

<line x1="320" y1="120" x2="320" y2="170" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="335" y="150" font-size="12" fill="#b91c1c">Meiosis</text>

<rect x="230" y="170" width="180" height="50" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="320" y="192" text-anchor="middle" font-size="14" font-weight="bold">Spores</text>
<text x="320" y="210" text-anchor="middle" font-size="13">n</text>

<line x1="320" y1="220" x2="320" y2="270" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="325" y="250" font-size="12" fill="#065f46">Mitosis (germination)</text>

<rect x="230" y="270" width="180" height="60" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="320" y="295" text-anchor="middle" font-size="14" font-weight="bold">Gametophyte</text>
<text x="320" y="315" text-anchor="middle" font-size="13">n</text>

<line x1="320" y1="330" x2="320" y2="380" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="330" y="360" font-size="12" fill="#065f46">Mitosis</text>

<rect x="230" y="380" width="180" height="50" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="320" y="402" text-anchor="middle" font-size="14" font-weight="bold">Gametes</text>
<text x="320" y="420" text-anchor="middle" font-size="13">n (sperm + egg)</text>

<path d="M 410 405 C 550 405, 550 90, 410 90" fill="none" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="480" y="250" font-size="12" fill="#7c2d12" text-anchor="middle">Fertilization</text>
<text x="480" y="266" font-size="12" fill="#7c2d12" text-anchor="middle">(Syngamy) → Zygote</text>
</svg>

### Heteromorphy and the Evolutionary Trend

Land plant lineages differ dramatically in the relative size and independence of the two generations:

| Lineage | Dominant generation | Relationship |
| --- | --- | --- |
| Bryophytes (mosses, liverworts, hornworts) | Gametophyte | Sporophyte is small, often non-photosynthetic, permanently attached to and nutritionally dependent on the gametophyte |
| Ferns and other seedless vascular plants | Sporophyte | Gametophyte (prothallus) is small, free-living, short-lived; sporophyte is the large, familiar plant |
| Gymnosperms | Sporophyte | Gametophyte extremely reduced, retained within sporophyte tissue (pollen grain = male gametophyte; megagametophyte inside the ovule) |
| Angiosperms | Sporophyte | Gametophyte maximally reduced — male gametophyte is a 2–3 celled pollen grain; female gametophyte is typically a 7-celled, 8-nucleate embryo sac |

[Inference] This progressive reduction of the gametophyte is generally interpreted as an adaptation correlated with the move from aquatic/moist habitats (where a free-living, water-dependent gametophyte with flagellated sperm is viable) toward terrestrial habitats with desiccation risk, though the causal weighting of specific selective pressures remains an active area of paleobotanical discussion.

### Example: Fern Life Cycle Walkthrough

1. The visible fern plant is the **sporophyte** ($2n$), bearing clusters of sporangia called **sori** on the undersides of fronds.
2. Meiosis within each sporangium produces haploid **spores**.
3. A released spore germinates on moist soil into a small, heart-shaped, free-living **gametophyte** (prothallus), only a few cells thick.
4. The prothallus bears both antheridia and archegonia on its underside.
5. In the presence of a water film, flagellated sperm released from an antheridium swim to an archegonium and fertilize the egg.
6. The resulting zygote develops, while still attached to the prothallus, into a new sporophyte, which eventually outgrows and becomes independent of the gametophyte.

### Example: Angiosperm Life Cycle (Highly Reduced Gametophyte)

- **Male gametophyte**: A microspore undergoes mitosis to form a pollen grain consisting of a generative cell and a tube cell; after germination on a stigma, the generative cell divides once more to yield two sperm cells — the entire male gametophyte is only 2–3 cells.
- **Female gametophyte**: A megaspore undergoes three rounds of mitosis (in the common *Polygonum*-type pattern) to form an 8-nucleate, 7-celled **embryo sac** containing the egg cell, two synergids, three antipodal cells, and a central cell with two polar nuclei.
- **Double fertilization**: One sperm fuses with the egg to form the diploid zygote (next sporophyte generation); the second sperm fuses with the two polar nuclei to form triploid ($3n$) endosperm, a nutritive tissue unique to angiosperms.

### Common Misconceptions

- **Spores are not gametes.** Spores germinate directly into a new multicellular organism (the gametophyte) without fusing with another cell; gametes must fuse to produce a zygote.
- **Meiosis in plants does not directly produce gametes.** It produces spores; gametes are produced later by mitosis within the gametophyte.
- **"Dominant" refers to size/duration/independence, not to genetic dominance** in the Mendelian sense — an unrelated use of the word "dominant."

### Related Topics

- Heteromorphic vs. isomorphic life cycles in algae (e.g., *Ulva* vs. *Laminaria*)
- Sporangium and gametangium structure and development
- Evolution of the seed habit and ovule structure in gymnosperms
- Double fertilization and endosperm development in angiosperms
- Bryophyte life cycle detail: mosses vs. liverworts vs. hornworts
- Heterospory vs. homospory and its role in the evolution of seed plants
- Pollen grain structure and pollination mechanisms