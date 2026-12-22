## Dermal Tissue System

The dermal tissue system is the outermost cell layer or layers of the plant body. It forms the interface between the plant and its environment and is continuous over all organs. In the primary plant body (organs produced by apical meristems) the dermal system is the **epidermis**. In woody stems and roots that undergo secondary growth, the epidermis is eventually replaced by a protective **periderm** (the outer bark). The dermal system provides mechanical protection, restricts uncontrolled water loss, regulates gas exchange, absorbs water and nutrients (in roots), secretes compounds, and mediates interactions with microbes, herbivores, and light. This reference describes the general angiosperm condition. Details vary among species, organs, and environments.

### Overview and Organization

```mermaid
flowchart TD
    D["Dermal tissue system"] --> P["Primary body: epidermis"]
    D --> S["Secondary body: periderm"]
    P --> P1["Pavement cells"]
    P --> P2["Guard cells and subsidiary cells (stomata)"]
    P --> P3["Trichomes"]
    P --> P4["Root hair cells"]
    P --> P5["Specialized: bulliform cells, silica cells, hydathodes"]
    P --> P6["Cuticle (non-cellular surface layer)"]
    S --> S1["Phellem (cork)"]
    S --> S2["Phellogen (cork cambium)"]
    S --> S3["Phelloderm"]
    S --> S4["Lenticels"]
```

| Property | Epidermis (primary) | Periderm (secondary) |
| --- | --- | --- |
| Origin | Protoderm of the apical meristem | Cork cambium (phellogen) |
| Arrangement | Usually one cell layer (multiple epidermis in some species) | Several to many layers |
| Cells alive at maturity? | Yes | Phellem cells are dead; phellogen and phelloderm are living |
| Surface coating | Cuticle (cutin and waxes) | Suberin in cork cell walls |
| Gas exchange | Stomata | Lenticels |
| Typical organs | Young stems, leaves, roots, flowers, fruits | Older woody stems and roots, some tubers |

### Origin and Development

The epidermis arises from the **protoderm**, the outermost primary meristem derived from the apical meristem. In the shoot apical meristem, the outermost cell layer (L1) divides mainly anticlinally (perpendicular to the surface), which maintains a single-layered epidermis as the surface expands. Epidermal identity depends on transcription factors from the HD-ZIP IV family (such as ATML1 and PDF2 in *Arabidopsis*) and on signaling between the epidermis and underlying layers, including a cuticle-related integrity pathway.

Epidermal cell differentiation involves:

- **Asymmetric divisions** producing meristemoids that become stomata (see the stomatal development section).
- **Lateral inhibition** to space trichomes and stomata.
- **Endoreduplication** (DNA replication without mitosis) in trichomes and large pavement cells, producing polyploid cells.
- **Cell shape control** through cortical microtubules and actin, which guide cellulose deposition and produce the interdigitating "jigsaw" shapes of many pavement cells.

### Epidermal Cell Types

| Cell type | Description | Main function |
| --- | --- | --- |
| Pavement (ground) cells | Flat, tightly joined, with no chloroplasts in most species, covered by cuticle | Protection, structural barrier, light transmission to mesophyll |
| Guard cells | Paired cells flanking a stoma; contain chloroplasts | Regulate stomatal aperture |
| Subsidiary cells | Epidermal cells adjacent to guard cells (prominent in grasses) | Assist ion and water exchange for stomatal movement |
| Trichomes | Epidermal outgrowths, unicellular or multicellular | Defense, reduced water loss, secretion, light reflection |
| Root hair cells (trichoblasts) | Tubular extensions of root epidermal cells | Absorption of water and minerals; microbial interactions |
| Bulliform cells | Large, thin-walled cells in grass leaves | Leaf rolling and unrolling in response to turgor |
| Silica and cork cells (grasses) | Short epidermal cells containing silica or suberin | Mechanical and defensive roles |
| Lithocysts | Enlarged cells containing calcium carbonate cystoliths (for example *Ficus*) | Possible calcium regulation and defense |
| Secretory cells | Cells of hydathodes, salt glands, nectaries | Secretion of water, salts, or sugars |

**Features of ordinary epidermal cells:**

- Large central vacuole, thin cytoplasmic layer, and typically few or no chloroplasts (except guard cells).
- Outer tangential wall thicker than inner walls in many leaves, and reinforced by cutin and wax.
- Anthocyanins or flavonoids in vacuoles of some epidermal cells (in petals or young leaves), providing color and UV screening.
- Plasmodesmata that connect epidermal cells to each other and to underlying cells.
- Convex outer walls in many petals (conical cells) that act as microlenses to enhance color and improve grip for pollinators, an example of epidermal shape serving a function.

### The Cuticle and Epicuticular Waxes

The **cuticle** is a non-cellular hydrophobic layer secreted by epidermal cells. It is the main barrier to uncontrolled water loss and protects against pathogens, UV radiation, and chemical injury.

| Component | Composition | Role |
| --- | --- | --- |
| Cutin | Polyester of hydroxylated and epoxy C16 and C18 fatty acids | Structural scaffold of the cuticle |
| Intracuticular wax | Embedded in cutin | Main barrier to water diffusion |
| Epicuticular wax | Deposited on the surface as crystals or films | Water repellency, reduced adhesion of dirt, light reflection |
| Cutan | Non-hydrolyzable polymer in some species | Stability |
| Pectin and polysaccharide layers | Underlying cuticular layer | Link between cuticle and cell wall |

Waxes consist of very-long-chain fatty acids (typically C20 to C40) and their derivatives: alkanes, primary alcohols, aldehydes, ketones, esters, and triterpenoids. Specific wax chemistry and crystal shapes vary by species.

**Functions of the cuticle:**

- Limits non-stomatal ("cuticular") water loss, which becomes important when stomata are closed.
- Produces a self-cleaning effect in some plants: microscopic wax crystals on lotus (*Nelumbo*) leaves produce superhydrophobicity, so water droplets roll off and carry away dirt (the lotus effect).
- Reflects some visible and UV radiation, which reduces heat load and UV damage.
- Forms a physical barrier against fungal spores and insect feeding, although some pathogens produce cutinases to digest it.
- Prevents organ fusion during development (cuticle defects can cause fused organs in mutants).

Water movement across the cuticle can be described as diffusion:

$$J = P \cdot \Delta C$$

where $J$ is the flux of water across the cuticle, $P$ is the cuticular permeance, and $\Delta C$ is the water concentration difference between the leaf interior and the air. Cuticular permeance varies strongly between species and with leaf age and temperature.

### Stomata

A **stoma** (plural stomata) is a pore in the epidermis bordered by two guard cells. Stomata let CO₂ enter for photosynthesis and let water vapor and O₂ leave. This creates the central trade-off in plant physiology: gaining carbon costs water.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" font-family="Arial, Helvetica, sans-serif">
<rect width="700" height="360" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#222222">Stomatal Opening and Closing (svg_diagram)</text>
<g>
<path d="M120 150 C70 150 70 250 120 250 C145 250 150 225 150 200 C150 175 145 150 120 150 Z" fill="#a5d6a7" stroke="#2e7d32" stroke-width="2" />
<path d="M200 150 C250 150 250 250 200 250 C175 250 170 225 170 200 C170 175 175 150 200 150 Z" fill="#a5d6a7" stroke="#2e7d32" stroke-width="2" />
<ellipse cx="160" cy="200" rx="10" ry="42" fill="#ffffff" stroke="#9e9e9e" stroke-width="1" />
<circle cx="105" cy="200" r="6" fill="#2e7d32" />
<circle cx="215" cy="200" r="6" fill="#2e7d32" />
</g>
<g>
<path d="M500 150 C450 150 450 250 500 250 C520 250 528 225 528 200 C528 175 520 150 500 150 Z" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<path d="M556 150 C606 150 606 250 556 250 C536 250 528 225 528 200 C528 175 536 150 556 150 Z" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<line x1="528" y1="150" x2="528" y2="250" stroke="#9e9e9e" stroke-width="1" stroke-dasharray="3,3" />
<circle cx="485" cy="200" r="6" fill="#2e7d32" />
<circle cx="571" cy="200" r="6" fill="#2e7d32" />
</g>
<g text-anchor="middle" fill="#222222">
<text x="160" y="95" font-size="15" font-weight="bold">Open stoma</text>
<text x="160" y="115" font-size="12">Guard cells turgid</text>
<text x="160" y="132" font-size="12">Pore wide</text>
<text x="528" y="95" font-size="15" font-weight="bold">Closed stoma</text>
<text x="528" y="115" font-size="12">Guard cells flaccid</text>
<text x="528" y="132" font-size="12">Pore sealed</text>
<text x="160" y="285" font-size="12">Light, low CO2, high humidity, K+ uptake</text>
<text x="528" y="285" font-size="12">Darkness, drought, ABA signal, K+ loss</text>
</g>
<text x="350" y="330" text-anchor="middle" font-size="12" fill="#444444">Schematic surface view of kidney-shaped guard cells (green) around the pore (white)</text>
<text x="350" y="348" text-anchor="middle" font-size="11" fill="#555555">Dark circles = nuclei</text>
</svg>

#### Guard Cell Mechanics

- In most dicots and many monocots, guard cells are **kidney-shaped**. In grasses and sedges they are **dumbbell-shaped** and flanked by subsidiary cells, which makes stomatal movement faster.
- Guard cell walls are thicker on the pore side, and cellulose microfibrils are arranged radially around the cell. When turgor rises, the cell cannot widen much, so it lengthens and curves outward, opening the pore. When turgor falls, the cells straighten and the pore closes.

#### Mechanism of Opening

1. Blue light and red light activate the plasma membrane H⁺-ATPase, which pumps protons out and hyperpolarizes the membrane.
2. K⁺ enters through inward-rectifying channels, with Cl⁻ and NO₃⁻ uptake and synthesis of malate (and sucrose accumulation later in the day).
3. Solute accumulation lowers the solute potential ($\Psi_s$), so water enters by osmosis.
4. Turgor pressure ($\Psi_p$) rises and the pore opens.

$$\Psi = \Psi_s + \Psi_p$$

Water moves from higher water potential to lower water potential.

#### Mechanism of Closing

Abscisic acid (ABA), produced under water stress, binds receptors of the PYR/PYL/RCAR family. This inactivates phosphatases (PP2Cs) and activates the kinase OST1 (SnRK2.6), which activates anion channels (such as SLAC1). Anion and K⁺ efflux then drives water out of the guard cells, and they lose turgor. Cytosolic Ca²⁺ and reactive oxygen species also participate in signaling. Elevated CO₂ and darkness likewise cause closure.

#### Stomatal Distribution and Types

| Feature | Variation |
| --- | --- |
| Leaf surface | Amphistomatic (both surfaces, common in grasses and sun-exposed herbs), hypostomatic (lower surface only, typical of many trees), epistomatic (upper surface only, floating aquatic leaves such as water lily) |
| Position | Level with surface, raised, or sunken in pits (xerophytes), often with trichomes shielding the pit |
| Arrangement patterns | Anomocytic (no distinct subsidiary cells), anisocytic, paracytic, diacytic, and graminoid (grass type) |
| Other organs | Stems, petioles, sepals, fruits (some), but rare on petals and absent from most roots |

#### Quantifying Stomata

**Stomatal density** is the number of stomata per unit area:

$$SD = \frac{\text{number of stomata}}{\text{area of field}}$$

**Stomatal index** corrects for leaf expansion:

$$SI = \frac{S}{S + E} \times 100$$

where $S$ is the number of stomata and $E$ is the number of other epidermal cells in the same area.

**Stomatal conductance and transpiration:** The flux of water vapor out of a leaf can be approximated as:

$$E = g_s \cdot (w_i - w_a)$$

where $E$ is the transpiration rate, $g_s$ is stomatal conductance to water vapor, $w_i$ is the water vapor concentration inside the leaf (assumed saturated at leaf temperature), and $w_a$ is the water vapor concentration in the ambient air. The CO₂ assimilation rate is similarly related to stomatal conductance:

$$A = g_{c} \cdot (C_a - C_i)$$

where $g_c$ is conductance to CO₂, $C_a$ is the ambient CO₂ concentration, and $C_i$ is the intercellular CO₂ concentration. Since water vapor diffuses faster than CO₂, conductance to CO₂ is roughly 0.6 times conductance to water vapor.

**Water-use efficiency (WUE)** at the leaf level is the ratio of carbon gain to water lost:

$$WUE = \frac{A}{E}$$

C4 and CAM plants generally have higher WUE than C3 plants. CAM plants open stomata mainly at night.

**Example**

The script below computes stomatal density, stomatal index, and instantaneous WUE from hypothetical, illustrative counts and gas-exchange values.

```python
def stomatal_density(count, area_mm2):
    return count / area_mm2

def stomatal_index(stomata, epidermal_cells):
    return stomata / (stomata + epidermal_cells) * 100

def wue(assimilation, transpiration):
    return assimilation / transpiration

samples = {
    "Sun leaf (upper)":   {"S": 24, "E": 96,  "area": 0.20},
    "Sun leaf (lower)":   {"S": 38, "E": 112, "area": 0.20},
    "Shade leaf (lower)": {"S": 21, "E": 129, "area": 0.20},
}

print(f"{'sample':<20}{'SD (per mm2)':>14}{'SI (%)':>10}")
for name, d in samples.items():
    sd = stomatal_density(d["S"], d["area"])
    si = stomatal_index(d["S"], d["E"])
    print(f"{name:<20}{sd:>14.1f}{si:>10.1f}")

print()
for label, a, e in (("Well-watered", 15.0, 4.0), ("Mild stress", 10.0, 1.8)):
    print(f"{label:<14} WUE = {wue(a, e):.2f} umol CO2 per mmol H2O")
```

**Output**

```plaintext
sample                SD (per mm2)    SI (%)
Sun leaf (upper)             120.0      20.0
Sun leaf (lower)             190.0      25.3
Shade leaf (lower)           105.0      14.0

Well-watered   WUE = 3.75 umol CO2 per mmol H2O
Mild stress    WUE = 5.56 umol CO2 per mmol H2O
```

The second block illustrates a general pattern: partial stomatal closure often reduces water loss proportionally more than carbon gain, so WUE rises, although the carbon gain itself falls.

#### Stomatal Development

In *Arabidopsis*, stomata form through a lineage of asymmetric divisions regulated by bHLH transcription factors:

```mermaid
flowchart LR
    P["Protodermal cell"] --> M["Meristemoid mother cell (SPEECHLESS)"]
    M --> A["Asymmetric division: meristemoid + stomatal-lineage ground cell"]
    A --> G["Guard mother cell (MUTE)"]
    G --> C["Symmetric division: two guard cells (FAMA)"]
    A -. "spacing division" .-> A
    A -. "ground cell may become pavement cell" .-> V["Pavement cell"]
```

- **SPEECHLESS (SPCH)** initiates the stomatal lineage, **MUTE** commits meristemoids to guard mother cells, and **FAMA** drives guard cell differentiation (names and roles reflect *Arabidopsis* work).
- Secreted EPF/EPFL peptides signal through the receptor kinases ERECTA family and the co-receptor TMM, and a MAPK cascade phosphorylates and destabilizes SPCH. This enforces the **one-cell spacing rule**, so stomata are separated by at least one other epidermal cell.
- Stomatal density responds to environmental cues: it typically increases with higher light and decreases with elevated CO₂ in many species, though responses vary. Fossil stomatal density has been used as a proxy for past atmospheric CO₂ [Inference: calibrations are species-dependent and carry uncertainty].

### Trichomes

Trichomes are epidermal appendages. They vary widely in form and function.

| Category | Description | Examples |
| --- | --- | --- |
| Non-glandular, unicellular | Single-cell hair, often unbranched or branched | *Arabidopsis* leaf trichomes (typically three-branched), cotton seed fibers |
| Non-glandular, multicellular | Several cells in a row or stellate (star-shaped) | Mullein (*Verbascum*), many Brassicaceae |
| Glandular (secretory) | A head of secretory cells on a stalk, producing oils, resins, or sugars | Mint, tomato, cannabis, *Drosera* (sticky tentacles) |
| Scales (peltate trichomes) | Shield-like, flat | Bromeliads (absorb water), olive, *Elaeagnus* |
| Stinging | Hollow, silica-tipped cells with irritants | Stinging nettle (*Urtica*) |
| Salt bladders | Large cells that accumulate and sequester salt | *Atriplex* (saltbush) |
| Absorptive | Take up water from atmosphere or surface | Epiphytic bromeliad scales |

**Functions:**

- Reduce water loss by increasing the boundary layer and reflecting light.
- Deter herbivores physically (hooks, stings) and chemically (alkaloids, terpenoids, acyl sugars).
- Trap or immobilize insects (glandular sticky trichomes, carnivorous plants).
- Insulate against heat, cold, and frost.
- Aid seed dispersal (cotton, willow seed hairs).
- Provide commercial products: cotton fibers (single-celled seed trichomes, almost pure cellulose) and essential oils from glandular trichomes.

**Development in *Arabidopsis*:** Trichome initiation depends on a regulatory complex including the R2R3-MYB protein GLABRA1 (GL1), the bHLH protein GLABRA3 (GL3) or ENHANCER OF GLABRA3 (EGL3), and the WD40 protein TRANSPARENT TESTA GLABRA1 (TTG1). The complex activates GLABRA2 (GL2). Inhibitor proteins such as TRIPTYCHON (TRY) and CAPRICE (CPC) move into neighboring cells and block trichome formation there (lateral inhibition), producing a spaced pattern. Trichome cells undergo several rounds of endoreduplication, reaching a DNA content of roughly 32C in many cases [approximate].

### Root Epidermis and Root Hairs

The root epidermis differs from the shoot epidermis. It usually lacks a thick cuticle and stomata, and instead specializes in absorption.

- **Root hair cells (trichoblasts)** are epidermal cells that extend tubular outgrowths by **tip growth**. Root hairs greatly increase surface area and contact with soil particles, which increases uptake of water and nutrients such as phosphate. They live for days to weeks.
- **Atrichoblasts** are epidermal cells that do not form hairs.
- **Patterning in *Arabidopsis*:** Cells in contact with two underlying cortical cells (the H position) tend to become trichoblasts, and cells in contact with one cortical cell (the N position) become atrichoblasts. This positional signaling involves the receptor SCRAMBLED (SCM) and a transcription factor network including WEREWOLF (WER), GLABRA3/ENHANCER OF GLABRA3, CAPRICE, and GLABRA2. In many other species, hair cells arise through asymmetric divisions without a positional rule.
- **Tip growth** depends on a tip-focused Ca²⁺ gradient, reactive oxygen species produced by NADPH oxidase (RHD2/RBOHC), actin dynamics, and localized secretion of wall material.
- **Velamen:** In aerial roots of many epiphytic orchids, a multiple epidermis called velamen, made of dead cells with thick walls, absorbs water and reduces water loss.
- **Exodermis:** Some roots develop a suberized hypodermal layer (exodermis) beneath the epidermis that helps control the root's permeability.

Root hair surface area increases uptake in proportion to the surface available. For a hair modeled as a cylinder with radius $r$ and length $\ell$, the added lateral surface area per hair is approximately:

$$A_{hair} = 2\pi r \ell$$

so many hairs per unit root length can multiply the absorbing surface several times over compared with the bare root.

### Specialized Epidermal Features

| Structure | Occurrence | Function |
| --- | --- | --- |
| Bulliform cells | Upper epidermis of grass leaves | When turgor falls, they shrink and the leaf rolls inward, which reduces transpiration |
| Hydathodes | Leaf margins and tips | Release liquid water (guttation) driven by root pressure; involve specialized epithem tissue |
| Salt glands | Mangroves, saltbush, tamarisk, halophytic grasses | Excrete excess salt onto the leaf surface |
| Nectaries (epidermal) | Flowers | Secrete nectar to attract pollinators |
| Papillate and conical petal cells | Petals | Optical effects, color intensity, pollinator grip |
| Multiple epidermis | *Ficus*, *Peperomia*, some xerophytes | Water storage and increased protection |
| Lithocysts and cystoliths | *Ficus*, Urticaceae, Acanthaceae | Calcium carbonate deposition |
| Silica deposits | Grasses and horsetails (*Equisetum*) | Abrasive defense and mechanical support |

### Periderm: The Secondary Dermal Tissue

As stems and roots thicken, the epidermis stretches, splits, and is shed. A new protective layer, the **periderm**, replaces it.

| Component | Origin | Features | Function |
| --- | --- | --- | --- |
| Cork cambium (phellogen) | Forms from epidermis, cortex, or secondary phloem cells that regain division ability | Meristematic lateral meristem | Produces phellem outward and phelloderm inward |
| Phellem (cork) | Outward derivative | Dead at maturity; walls coated with **suberin** and sometimes waxes; compact, no intercellular spaces | Waterproof, insulating, resistant to microbes |
| Phelloderm | Inward derivative | Living parenchyma | Storage and sometimes photosynthesis |
| Lenticels | Loosely packed cells (complementary tissue) in the periderm | Gaps in cork | Gas exchange for living internal tissues |

**Suberin** is a complex polyester of fatty acids, alcohols, and aromatic compounds that forms lamellae in cell walls, making them nearly impermeable to water and gases.

**Bark** in the botanical sense includes all tissues outside the vascular cambium: secondary phloem, cortex remnants, and periderm. The outer, dead part is called **rhytidome** (outer bark) when several periderms form successively, as in many trees. Bark patterns arise from how new periderms develop:

- **Ring bark** (complete cylinders of periderm, often peeling in sheets, as in birch).
- **Scale bark** (overlapping discontinuous periderms, shedding in scales or plates, as in pine and plane trees).

Cork (*Quercus suber*) is harvested commercially without killing the tree because the cork cambium regenerates. The first harvest is typically after about 25 years, and subsequent harvests occur on a cycle of around nine years or longer [approximate].

**Wound periderm** forms at injury sites, including in potato tubers during wound healing (skin set).

```mermaid
flowchart TD
    E["Epidermis (primary)"] --> ST["Stem thickens: epidermis stretches and splits"]
    ST --> CC["Cork cambium forms in outer cortex or phloem"]
    CC --> PH["Phellem (cork) outward"]
    CC --> PD["Phelloderm inward"]
    PH --> LE["Lenticels permit gas exchange"]
    PH --> BK["Outer bark: protective dead tissue"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="Arial, Helvetica, sans-serif">
<rect width="700" height="340" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#222222">Leaf Epidermis and Cuticle in Cross-Section (svg_diagram)</text>
<rect x="60" y="70" width="580" height="8" fill="#ffe082" stroke="#f9a825" stroke-width="1" />
<g fill="#c8e6c9" stroke="#2e7d32" stroke-width="1.5">
<rect x="60" y="78" width="100" height="40" />
<rect x="160" y="78" width="100" height="40" />
<rect x="260" y="78" width="100" height="40" />
<rect x="360" y="78" width="100" height="40" />
<rect x="460" y="78" width="90" height="40" />
<rect x="550" y="78" width="90" height="40" />
</g>
<g fill="#66bb6a" stroke="#2e7d32" stroke-width="1.5">
<rect x="70" y="130" width="40" height="95" rx="12" />
<rect x="115" y="130" width="40" height="95" rx="12" />
<rect x="160" y="130" width="40" height="95" rx="12" />
<rect x="205" y="130" width="40" height="95" rx="12" />
<rect x="250" y="130" width="40" height="95" rx="12" />
<rect x="295" y="130" width="40" height="95" rx="12" />
<rect x="340" y="130" width="40" height="95" rx="12" />
<rect x="385" y="130" width="40" height="95" rx="12" />
<rect x="430" y="130" width="40" height="95" rx="12" />
<rect x="475" y="130" width="40" height="95" rx="12" />
<rect x="520" y="130" width="40" height="95" rx="12" />
<rect x="565" y="130" width="40" height="95" rx="12" />
</g>
<g fill="#a5d6a7" stroke="#2e7d32" stroke-width="1.5">
<ellipse cx="120" cy="260" rx="40" ry="22" />
<ellipse cx="220" cy="258" rx="42" ry="24" />
<ellipse cx="520" cy="258" rx="42" ry="24" />
<ellipse cx="610" cy="260" rx="26" ry="20" />
</g>
<rect x="60" y="282" width="270" height="30" fill="#c8e6c9" stroke="#2e7d32" stroke-width="1.5" />
<rect x="330" y="282" width="38" height="30" fill="#a5d6a7" stroke="#2e7d32" stroke-width="1.5" />
<rect x="400" y="282" width="38" height="30" fill="#a5d6a7" stroke="#2e7d32" stroke-width="1.5" />
<rect x="368" y="282" width="32" height="30" fill="#ffffff" stroke="#9e9e9e" stroke-width="1" />
<rect x="438" y="282" width="202" height="30" fill="#c8e6c9" stroke="#2e7d32" stroke-width="1.5" />
<g stroke="#555555" stroke-width="1">
<line x1="650" y1="74" x2="665" y2="60" />
<line x1="645" y1="98" x2="665" y2="98" />
<line x1="610" y1="170" x2="665" y2="170" />
<line x1="640" y1="260" x2="665" y2="245" />
<line x1="385" y1="297" x2="385" y2="325" />
</g>
<g font-size="11" fill="#222222">
<text x="668" y="62">Cuticle</text>
<text x="668" y="102">Upper epidermis</text>
<text x="668" y="174">Palisade mesophyll</text>
<text x="668" y="248">Spongy mesophyll</text>
<text x="385" y="336" text-anchor="middle">Stoma: guard cells (darker) flank the pore (white)</text>
<text x="190" y="302" text-anchor="middle">Lower epidermis</text>
</g>
</svg>

### Interaction With Light and Heat

- **Light:** Epidermal cells are generally transparent and often convex, acting as lenses that focus light onto chloroplast-rich mesophyll. Epidermal flavonoids absorb UV-B (280 to 315 nm), shielding underlying tissue.
- **Reflectance:** Waxes, hairs, and salt crystals raise reflectance in desert plants, which reduces leaf temperature.
- **Boundary layer:** Trichomes and surface structure increase the still-air layer next to the leaf, which slows diffusion of water vapor and heat. Leaf size, shape, and wind speed also determine boundary-layer thickness.

### Defense Roles

- **Physical:** Cuticle, thick outer walls, silica deposits, and sclerified trichomes resist chewing and penetration.
- **Chemical:** Glandular trichomes secrete deterrent compounds such as terpenoids and phenolics. Epidermal cells release defense compounds upon wounding.
- **Pathogen perception:** Epidermal cells carry pattern-recognition receptors that detect microbial molecules, and stomata act as entry points that can be closed in response to pathogens (stomatal immunity), although some pathogens secrete toxins (such as coronatine from *Pseudomonas syringae*) to reopen them.
- **Wound response:** Cuticle and cell wall damage trigger signaling by jasmonates and other hormones.

### Adaptations to Environment

| Habitat | Dermal adaptation |
| --- | --- |
| Arid (xerophytes) | Thick cuticle, dense trichomes, sunken stomata in pits, multiple epidermis, CAM with nighttime stomatal opening |
| Aquatic (submerged) | Very thin or absent cuticle, chloroplast-containing epidermal cells, no stomata on fully submerged leaves |
| Floating leaves | Stomata only on upper surface (epistomatic) |
| Saline soils | Salt glands or bladders, succulence |
| High UV and alpine | Dense reflective hairs, high flavonoid content |
| Epiphytes | Absorptive scales (bromeliads), velamen in roots |
| Carnivorous plants | Digestive glands and sticky glandular trichomes on modified leaves |
| Shade | Thin cuticle, larger and fewer stomata in some species; epidermal cells with lens-like shape |

### Dermal Tissue and Plant Water Balance

Total water loss from a leaf is the sum of stomatal and cuticular pathways. The two act in parallel:

$$g_{total} = g_s + g_{cut}$$

where $g_{total}$ is the total leaf conductance to water vapor, $g_s$ is stomatal conductance, and $g_{cut}$ is cuticular conductance. When stomata close, $g_s$ approaches zero and $g_{cut}$ sets the minimum rate of water loss, which is important for drought survival. Species differ greatly in $g_{cut}$, with xerophytes typically having much lower values than mesophytes.

### Observation and Laboratory Methods

| Goal | Method |
| --- | --- |
| View stomata and epidermal cell shapes | Nail polish impression: coat a leaf surface with clear polish, let it dry, peel with tape, and observe on a slide |
| Peel epidermis | Tear a leaf (for example *Tradescantia*, *Rhoeo*, or *Zebrina*) to peel a thin strip of lower epidermis |
| Test stomatal responses | Incubate epidermal peels in solutions of different osmotic strength or with ABA, then measure apertures with a calibrated eyepiece micrometer |
| Cuticle visualization | Stain sections with Sudan III or IV (red-orange), or Fluorol Yellow 088 (fluorescence under blue light) |
| Cuticle removal and analysis | Isolate with enzymes (pectinase and cellulase) or chemical extraction; analyze waxes by gas chromatography–mass spectrometry |
| Suberin | Sudan stains, Fluorol Yellow, or berberine–aniline blue |
| Trichomes | Stereomicroscope or scanning electron microscopy; count per area |
| Root hairs | Grow seedlings on agar plates and image with a stereomicroscope |
| Gas exchange | Infrared gas analyzer (IRGA) to measure stomatal conductance, CO₂ assimilation, and transpiration; leaf porometer for stomatal conductance |
| Stomatal density history | Count stomata on herbarium specimens or fossil cuticles |

### Common Misconceptions

- **Stomata are only on the lower leaf surface:** Many species, especially grasses and plants in open habitats, have stomata on both surfaces.
- **Guard cells are the only epidermal cells with chloroplasts:** Most ordinary epidermal cells lack chloroplasts or have few, but some species (shade ferns, aquatic plants) have chloroplast-rich epidermis.
- **The cuticle is a cell layer:** The cuticle is an extracellular layer secreted by epidermal cells, not a cell layer itself.
- **Bark is just the outer dead layer:** Botanically, bark includes all tissues outside the vascular cambium, including living secondary phloem.
- **Roots have stomata and a thick cuticle:** Most roots lack stomata and have a very thin cuticle or none at all, which favors absorption.
- **Cotton fibers are sclerenchyma:** They are single-celled epidermal seed hairs (trichomes).
- **Stomata close completely in the dark in all plants:** CAM plants open stomata at night, and some species keep stomata partly open in the dark. Responses differ.

**Key Points**

- The dermal tissue system is the plant's outer covering: epidermis in the primary body and periderm in older woody organs.
- The epidermis is made of pavement cells, guard cells, trichomes, and root hair cells, plus specialized cell types in some lineages.
- The cuticle (cutin and wax) limits water loss and protects against UV light and pathogens, and cuticular conductance sets the minimum water loss when stomata are closed.
- Stomata balance CO₂ uptake against water loss. Guard cells respond to light, CO₂, humidity, and ABA through ion fluxes and turgor changes.
- Stomatal development follows an asymmetric division lineage controlled by SPCH, MUTE, and FAMA, with peptide signaling enforcing cell spacing.
- Trichomes and root hairs are epidermal outgrowths with roles in defense, water balance, secretion, and absorption.
- Periderm (phellem, phellogen, phelloderm, and lenticels) replaces the epidermis during secondary growth, with suberized cork cells providing a waterproof barrier.

**Conclusion**

The dermal tissue system is the plant's boundary with its environment, and it balances conflicting demands: it must block water loss and invasion while still allowing gas exchange, light transmission, absorption, and sensing. This balance is achieved through the cuticle, stomata, trichomes, root hairs, and periderm, each with distinct structures and regulatory programs. Understanding the dermal system explains how plants control transpiration, resist stress and attack, and adapt to environments from deserts to water, and it underlies practical topics such as drought tolerance, crop gas exchange, cork and fiber production, and foliar uptake of agrochemicals.

**Related Topics**

- Stomatal physiology and guard cell signaling
- Transpiration and the cohesion-tension mechanism
- Cuticle biosynthesis and wax chemistry
- Root structure, root hairs, and nutrient uptake
- Secondary growth, cork cambium, and bark formation
- Plant cell types and cell wall composition
- Trichome development and secondary metabolite production
- Plant responses to drought, salinity, and UV stress