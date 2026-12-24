## Chromosome Cohesion and Segregation

### Overview

Chromosome cohesion refers to the physical linkage holding sister chromatids together from their formation in S phase until their separation in anaphase. Segregation is the subsequent process by which sister chromatids are pulled apart and distributed to opposite spindle poles. Together, these processes are executed by the SMC (Structural Maintenance of Chromosomes) protein family — principally **cohesin** and **condensin** — and are regulated by a proteolytic switch that ensures segregation occurs only after proper bi-orientation of all chromosomes.

**Key Points**

- Cohesin is established during S phase concurrently with DNA replication and is progressively removed in two temporally and mechanistically distinct steps: the prophase pathway and the anaphase pathway.
- Segregation is triggered irreversibly by separase-mediated cleavage of cohesin's kleisin subunit.
- Condensin, a related SMC complex, drives chromosome condensation and is distinct in function from cohesin, though both share a ring-like architecture.

---

### Cohesin Complex Structure

Cohesin is a ring-shaped, multi-subunit complex that topologically entraps sister chromatids:

| Subunit | Type | Function |
| --- | --- | --- |
| SMC1 | SMC ATPase | Forms half of the ring; ATPase head domain |
| SMC3 | SMC ATPase | Forms other half of the ring; ATPase head domain |
| RAD21 (Scc1/Mcd1) | Kleisin | Bridges SMC1 and SMC3 heads, closing the ring; cleavage target of separase |
| SA1/SA2 (Scc3) | HEAT-repeat subunit | Associates with kleisin; regulates cohesin stability and interacts with regulatory factors |

The ring structure is proposed to physically encircle both sister chromatids (or, in alternative models, handcuff two separate rings), holding them in cohesion from replication until anaphase.

---

### Establishment of Cohesion

- Cohesin is loaded onto chromatin in $G_1$ by the **Scc2-Scc4 (NIPBL-MAU2)** loader complex, prior to replication.
- Cohesion between sister chromatids is established specifically during **S phase**, coupled to the passage of the replication fork.
- **Esco1/Esco2** acetyltransferases acetylate SMC3, a modification required to convert loaded cohesin into a cohesive, chromatid-linking state.
- Acetylated cohesin becomes resistant to a negative regulator, **WAPL**, which would otherwise promote cohesin release.

---

### Two-Step Cohesin Removal

Cohesin is removed from chromosome arms and centromeres via two mechanistically distinct pathways, ensuring centromeric cohesion persists until metaphase-to-anaphase transition while arm cohesion is resolved earlier.

#### Prophase Pathway (Arm Cohesin Removal)

- Occurs during prophase and prometaphase.
- **Polo-like kinase 1 (PLK1)** and **Aurora B** phosphorylate the SA2 subunit and other cohesin-associated factors.
- Phosphorylation promotes **WAPL**-mediated release of cohesin from chromosome arms, independent of proteolytic cleavage.
- Centromeric cohesin is protected from this pathway by **Shugoshin (SGO1)**, which recruits protein phosphatase 2A (PP2A) to locally counteract the destabilizing phosphorylation, preserving centromeric cohesion.

#### Anaphase Pathway (Centromeric Cohesin Removal)

- Occurs at the metaphase-to-anaphase transition, strictly gated by the spindle assembly checkpoint (SAC).
- Once all kinetochores achieve proper bi-orientation, the SAC is satisfied and APC/C^Cdc20 is activated.
- APC/C^Cdc20 ubiquitinates **securin**, targeting it for proteasomal degradation.
- Degradation of securin releases active **separase**, a cysteine protease.
- Separase cleaves the **RAD21 (kleisin)** subunit of centromeric cohesin, opening the cohesin ring and permanently severing the link between sister chromatids.
- This cleavage is irreversible, converting the metaphase-to-anaphase transition into a decisive, unidirectional commitment.

**Example**

If separase is experimentally inactivated (e.g., by a non-cleavable RAD21 mutant), cells can achieve full chromosome bi-orientation and satisfy the SAC, yet sister chromatids fail to separate at anaphase, remaining connected at centromeres despite spindle forces pulling toward opposite poles. This demonstrates that mechanical force alone is insufficient for segregation — cohesin cleavage is the obligate molecular trigger.

---

### Condensin and Chromosome Condensation

Distinct from cohesin, **condensin** (Condensin I and II in vertebrates) is an SMC complex responsible for compacting chromatin into the condensed rod-shaped chromosomes visible in mitosis.

| Feature | Condensin I | Condensin II |
| --- | --- | --- |
| Nuclear access | Cytoplasmic until NEBD | Nuclear throughout cycle |
| Timing of chromatin loading | Prometaphase (after nuclear envelope breakdown) | Prophase (nuclear-resident) |
| Contribution | Fine-scale loop compaction | Initial large-scale axial compaction |

Condensin introduces DNA loops via an ATP-dependent loop-extrusion mechanism, organizing chromatin into the compact, rod-like chromosome architecture required for efficient segregation.

---

### Comparison: Cohesin vs. Condensin

| Feature | Cohesin | Condensin |
| --- | --- | --- |
| Primary function | Holds sister chromatids together | Compacts individual chromosomes |
| Active phase | S phase through metaphase | Prophase through anaphase |
| Removal trigger | Separase cleavage (centromeric); WAPL (arms) | Not cleaved; complex dissociates in telophase |
| Shared architecture | SMC1/SMC3 heterodimer + kleisin | SMC2/SMC4 heterodimer + kleisin (different subunits) |

---

### Diagram: Cohesin Ring and Removal Pathways (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 360">
<text x="310" y="22" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Cohesin Removal: Two Pathways (svg_diagram)</text>
<ellipse cx="150" cy="130" rx="50" ry="70" fill="none" stroke="#4a90d9" stroke-width="4" />
<line x1="115" y1="90" x2="115" y2="170" stroke="#c94f4f" stroke-width="6" />
<line x1="185" y1="90" x2="185" y2="170" stroke="#c94f4f" stroke-width="6" />
<text x="150" y="220" font-size="12" text-anchor="middle" fill="#333">Centromeric cohesin</text>
<text x="150" y="236" font-size="11" text-anchor="middle" fill="#333">(protected by Shugoshin-PP2A)</text>
<rect x="330" y="60" width="120" height="45" rx="6" fill="#e8a33d" />
<text x="390" y="87" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">Arm cohesin</text>
<line x1="330" y1="82" x2="270" y2="82" stroke="#333" stroke-width="2" marker-end="url(#arr1)" />
<text x="460" y="87" font-size="11" fill="#333">PLK1/Aurora B</text>
<text x="460" y="100" font-size="10" fill="#333">to WAPL release</text>
<rect x="330" y="180" width="150" height="55" rx="6" fill="#c94f4f" />
<text x="405" y="203" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">Separase cleaves</text>
<text x="405" y="220" font-size="11" text-anchor="middle" fill="#fff">RAD21 kleisin</text>
<line x1="330" y1="207" x2="200" y2="130" stroke="#333" stroke-width="2" marker-end="url(#arr1)" />
<rect x="330" y="270" width="230" height="50" rx="6" fill="#7ac36a" />
<text x="445" y="293" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">APC/C-Cdc20 to securin degraded</text>
<text x="445" y="309" font-size="10" text-anchor="middle" fill="#fff">to separase active</text>
<line x1="445" y1="270" x2="405" y2="235" stroke="#333" stroke-width="2" marker-end="url(#arr1)" />
</svg>

---

### Diagram: Cohesion Establishment to Segregation Pathway

```mermaid
flowchart TD
    Load[G1: Scc2-Scc4 loads cohesin onto chromatin] --> Sphase[S Phase: Replication fork passage]
    Sphase --> Acetyl[Esco1/Esco2 acetylate SMC3]
    Acetyl --> Cohesion[Stable sister chromatid cohesion established]

    Cohesion --> Prophase[Prophase: PLK1/Aurora B phosphorylate SA2]
    Prophase --> ArmRemoval[WAPL releases arm cohesin]
    Cohesion --> Sgo1[Shugoshin-PP2A protects centromeric cohesin]

    ArmRemoval --> Metaphase[Metaphase: chromosomes aligned]
    Sgo1 --> Metaphase

    Metaphase --> SAC{SAC satisfied?}
    SAC -->|Yes| APC[APC/C-Cdc20 active]
    SAC -->|No| Wait[Anaphase blocked]
    Wait --> SAC

    APC --> Securin[Securin degraded]
    Securin --> Separase[Separase activated]
    Separase --> Cleave[RAD21 cleaved at centromere]
    Cleave --> Segregation[Sister chromatid segregation - Anaphase]
```

---

### Clinical / Applied Relevance

- Mutations in cohesin subunits or regulatory factors (e.g., NIPBL, SMC1A, SMC3) are associated with **Cornelia de Lange syndrome**, a developmental disorder, reflecting cohesin's additional roles in gene expression regulation beyond chromosome segregation [Unverified: confirm current genetic and clinical associations against recent literature].
- Premature loss of centromeric cohesion protection (e.g., Shugoshin dysfunction) is implicated in aneuploidy generation, relevant to both cancer biology and age-related meiotic errors in oocytes [Inference: mechanistic contribution varies by context and is an active research area].

---

**Next Steps**

- Condensin-Mediated Loop Extrusion and Chromosome Architecture
- Shugoshin and Centromeric Protection Mechanisms
- Separase Regulation and Securin Function
- Meiotic Cohesion: Differences from Mitotic Cohesion
- Aneuploidy Origins: Cohesion Fatigue and Age-Related Errors