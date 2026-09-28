## Seedless Vascular Plants


### Overview

Seedless vascular plants (informally, "pteridophytes") are tracheophytes that possess true lignified vascular tissue — xylem and phloem — but reproduce via spores rather than seeds. This group includes the lycophytes (club mosses, spike mosses, quillworts) and the monilophytes (ferns, horsetails, whisk ferns). Unlike bryophytes, the **sporophyte** is the dominant, independent, long-lived generation, while the **gametophyte** is small, short-lived, and typically free-living.

### Key Points

- Vascular tissue (xylem for water/mineral transport, phloem for sugar transport) allows seedless vascular plants to grow much taller and thicker than bryophytes, since lignified xylem walls provide structural support against gravity.
- The sporophyte is dominant and nutritionally independent at maturity, reversing the bryophyte pattern; the gametophyte is reduced to a small, often free-living structure called a **prothallus**.
- Fertilization still requires a film of external water for flagellated sperm to swim to the archegonium, so seedless vascular plants remain ecologically tied to moist or seasonally wet habitats.
- Two reproductive strategies occur within the group: **homospory** (one spore type producing a bisexual gametophyte, ancestral condition) and **heterospory** (two distinct spore types — microspores and megaspores — producing separate male and female gametophytes, seen in some lycophytes like *Selaginella* and *Isoetes*, foreshadowing the seed habit).
- Lycophytes and monilophytes (ferns + horsetails + whisk ferns) are not sister groups to each other; lycophytes diverged earlier and represent the sister lineage to all other vascular plants (euphyllophytes), while monilophytes are more closely related to seed plants.

### Major Lineages

**Lycophytes (Lycopodiophyta)**

- Characterized by **microphylls** — leaves with a single unbranched vein, thought to have evolved independently from stem outgrowths (enations), distinct from the megaphylls of ferns and seed plants.
- Reproductive structures are often clustered into cone-like **strobili**.
- Includes homosporous genera (*Lycopodium*, club mosses) and heterosporous genera (*Selaginella*, spike mosses; *Isoetes*, quillworts).
- Extinct tree-sized lycophytes (e.g., *Lepidodendron*) dominated Carboniferous coal-forming swamp forests.

**Monilophytes (Ferns, Horsetails, Whisk Ferns)**

- Characterized by **megaphylls** — leaves with branched vascular systems, generally interpreted as having evolved from webbing between branch systems, giving greater photosynthetic surface area.
- **Ferns (Polypodiopsida)**: the largest group, with fronds often displaying **circinate vernation** (coiled "fiddlehead" unfurling); spores produced in **sporangia** clustered into **sori** on frond undersides, frequently covered by a protective flap (**indusium**).
- **Horsetails (Equisetopsida)**: jointed, ribbed, hollow stems with whorled, reduced microphyll-like leaves; silica-impregnated cell walls historically used as an abrasive ("scouring rush"); spores borne in a terminal cone-like **strobilus**.
- **Whisk ferns (Psilotopsida)**: extremely simplified body plan lacking true roots and (in *Psilotum*) true leaves, with photosynthesis occurring largely through the green stem — historically debated as either highly reduced ferns or relicts of an early vascular plant lineage.

### Life Cycle (Homosporous Fern Pattern)

1. Sporophyte ($2n$) — the dominant fern plant — bears sporangia clustered in sori on frond undersides.
2. Meiosis within sporangia produces haploid spores ($n$).
3. A spore germinates on moist substrate into a small, free-living, heart-shaped gametophyte (**prothallus**, $n$), typically bearing both antheridia and archegonia.
4. Flagellated sperm released from an antheridium swim through a surface water film to an archegonium and fertilize the egg.
5. The resulting zygote ($2n$) develops in place, initially drawing nutrition from the prothallus, into a new independent sporophyte.
6. The sporophyte eventually outgrows and becomes fully independent of the gametophyte, which senesces.

```mermaid
flowchart TD
    A["Sporophyte (2n) - dominant, independent"] -->|Meiosis in sporangia| B["Spores (n)"]
    B -->|Germination| C["Prothallus / Gametophyte (n) - small, free-living"]
    C -->|Mitosis| D["Antheridia -> Sperm (n)"]
    C -->|Mitosis| E["Archegonia -> Egg (n)"]
    D -->|"Swim via water film"| F["Fertilization"]
    E --> F
    F --> G["Zygote (2n)"]
    G -->|Mitosis| A
```

### Diagram: Fern Sporophyte with Sorus Detail (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 400" font-family="Helvetica, Arial, sans-serif">
<text x="260" y="26" text-anchor="middle" font-size="18" font-weight="bold">Fern Frond and Sorus (svg_diagram)</text>

<line x1="260" y1="360" x2="260" y2="80" stroke="#166534" stroke-width="5" />

<g stroke="#22c55e" stroke-width="3" fill="none">
<path d="M260,320 Q220,300 190,310" />
<path d="M260,320 Q300,300 330,310" />
<path d="M260,280 Q220,260 190,270" />
<path d="M260,280 Q300,260 330,270" />
<path d="M260,240 Q220,220 190,230" />
<path d="M260,240 Q300,220 330,230" />
<path d="M260,200 Q225,185 200,192" />
<path d="M260,200 Q295,185 320,192" />
<path d="M260,160 Q235,148 218,153" />
<path d="M260,160 Q285,148 302,153" />
</g>

<circle cx="190" cy="270" r="4" fill="#78350f" />
<line x1="190" y1="270" x2="100" y2="270" stroke="#555" stroke-width="1" stroke-dasharray="3,2" />
<circle cx="70" cy="270" r="35" fill="#fff7ed" stroke="#555" stroke-width="1" />
<text x="70" y="240" text-anchor="middle" font-size="11" font-weight="bold">Sorus (detail)</text>
<circle cx="55" cy="265" r="5" fill="#92400e" />
<circle cx="70" cy="278" r="5" fill="#92400e" />
<circle cx="83" cy="262" r="5" fill="#92400e" />
<circle cx="65" cy="285" r="5" fill="#92400e" />
<path d="M45,255 Q70,240 95,255 Q80,275 70,290 Q55,275 45,255 Z" fill="none" stroke="#a16207" stroke-width="1.5" stroke-dasharray="2,2" />
<text x="70" y="330" text-anchor="middle" font-size="10" fill="#555">Indusium (dashed) over</text>
<text x="70" y="342" text-anchor="middle" font-size="10" fill="#555">sporangia cluster</text>

<path d="M400,150 C 430,130 435,100 415,85 C 400,75 385,85 390,100 C 393,110 405,112 408,102" fill="none" stroke="#166534" stroke-width="4" />
<text x="400" y="60" text-anchor="middle" font-size="11" fill="#555">Circinate vernation</text>
<text x="400" y="74" text-anchor="middle" font-size="11" fill="#555">("fiddlehead")</text>

<line x1="40" y1="360" x2="480" y2="360" stroke="#8B5A2B" stroke-width="3" />
<text x="260" y="380" text-anchor="middle" font-size="12" fill="#166534" font-weight="bold">Sporophyte (2n, dominant)</text>
</svg>

### Homospory vs. Heterospory

| Feature | Homospory | Heterospory |
| --- | --- | --- |
| Spore types | One (produces bisexual gametophyte) | Two: microspores (male) and megaspores (female) |
| Gametophyte | Single type, bears both antheridia and archegonia | Separate microgametophyte and megagametophyte |
| Example taxa | *Lycopodium*, most ferns, *Equisetum* | *Selaginella*, *Isoetes* |
| Evolutionary significance | Ancestral vascular plant condition | Evolutionary precursor to the seed habit |

### Ecological and Evolutionary Notes

- Seedless vascular plants dominated Earth's land flora through the Devonian and Carboniferous periods; the extensive coal deposits of the Carboniferous largely derive from fossilized tree-sized lycophytes, horsetails (e.g., *Calamites*), and early ferns in vast swamp forests.
- Retention of a water-dependent fertilization step is generally considered the key ecological constraint limiting seedless vascular plants relative to seed plants, which evolved pollen to transport sperm without requiring free water. [Inference] — the relative importance of this constraint versus other factors (competition, climate change at the end of the Carboniferous) in the historical decline of dominant lycophyte/horsetail forests is a matter of ongoing paleobotanical interpretation.
- Modern ferns represent a substantial diversification that occurred largely after the rise of angiosperms, with many extant fern lineages adapted to shaded understory niches beneath angiosperm canopies.

### Common Misconceptions

- "Seedless vascular plant" does not mean "non-flowering plant" broadly — gymnosperms are also non-flowering but do produce seeds, placing them outside this group.
- Ferns are not evolutionarily ancestral to horsetails or vice versa; both are monilophyte lineages with their own distinct evolutionary histories.
- Heterospory in *Selaginella* is not the seed habit itself — seeds require additional derived features (integument, retention of the megagametophyte on the parent sporophyte, and an embryo-bearing dispersal unit) not present in any seedless vascular plant.

### Related Topics

- Alternation of generations (shared life-cycle framework)
- Evolution of heterospory as a precursor to the seed habit
- Xylem and phloem structure and function
- Microphylls vs. megaphylls and leaf evolution in vascular plants
- Carboniferous coal-forest paleoecology
- Transition to seed plants: gymnosperm reproductive innovations