## Mitotic Spindle Assembly

### Overview

The mitotic spindle is a bipolar, microtubule-based structure responsible for capturing, aligning, and segregating chromosomes during mitosis. Its assembly involves centrosome maturation and separation, dynamic microtubule nucleation and search-and-capture of kinetochores, and force-generating motor proteins that organize microtubules into a bipolar array. Proper spindle architecture is essential for accurate chromosome segregation and genomic stability.

**Key Points**

- The spindle is composed of three main microtubule populations: **kinetochore microtubules**, **interpolar (polar) microtubules**, and **astral microtubules**.
- Spindle bipolarity arises primarily from centrosome separation, augmented by motor-protein-driven microtubule sorting even in acentrosomal contexts.
- Microtubule dynamic instability (stochastic switching between growth and shrinkage) underlies the "search-and-capture" model of kinetochore attachment.

---

### Microtubule Populations of the Spindle

| Type | Origin/Termination | Function |
| --- | --- | --- |
| Kinetochore microtubules | Spindle pole to kinetochore | Directly attach to and move chromosomes |
| Interpolar (polar) microtubules | Overlap at spindle midzone, pole to pole | Provide structural framework; push poles apart via motor sliding |
| Astral microtubules | Spindle pole to cell cortex | Position and orient the spindle within the cell; anchor poles |

---

### Stages of Spindle Assembly

#### 1. Centrosome Duplication and Separation

- Centrosomes duplicate once per cycle during S phase (licensed similarly to DNA replication, ensuring exactly one duplication event).
- In prophase, the two centrosomes begin separating, driven largely by the plus-end-directed motor **kinesin-5 (Eg5)**, which crosslinks and slides apart antiparallel interpolar microtubules.
- Dynein at the cell cortex and nuclear envelope also contributes pulling forces that help drive centrosome separation.

#### 2. Nucleation of Microtubules

Microtubule nucleation for the spindle occurs through three cooperating pathways:

- **Centrosomal nucleation:** The γ-tubulin ring complex (γ-TuRC) at centrosomes serves as the primary nucleation template.
- **Chromatin-mediated nucleation:** A **RanGTP gradient**, high near chromatin (due to the chromatin-bound guanine nucleotide exchange factor RCC1) and low in the cytoplasm, locally releases spindle assembly factors (e.g., TPX2, NuMA) from inhibitory complexes with importins, promoting microtubule nucleation near chromosomes independent of centrosomes.
- **Augmin-mediated (branching) nucleation:** New microtubules nucleate from the sides of pre-existing microtubules, amplifying microtubule mass within the spindle, particularly important in acentrosomal or large spindles.

#### 3. Search-and-Capture and Kinetochore Attachment

- Microtubules extending from spindle poles undergo repeated cycles of growth and catastrophe (dynamic instability), stochastically "searching" the cytoplasm.
- Upon contact with a kinetochore, a microtubule can be captured and stabilized.
- **Correct (amphitelic) attachment:** Each pair of sister kinetochores attaches to microtubules from opposite poles.
- **Erroneous attachments** occur and are actively corrected:
  - *Syntelic:* both sister kinetochores attached to the same pole.
  - *Merotelic:* a single kinetochore attached to microtubules from both poles.
  - *Monotelic:* only one kinetochore of a pair attached.

#### 4. Error Correction

- **Aurora B kinase**, part of the Chromosomal Passenger Complex (CPC), senses attachments lacking proper tension between sister kinetochores.
- Aurora B phosphorylates kinetochore-microtubule attachment proteins (e.g., Ndc80 complex components), destabilizing incorrect attachments and allowing re-attempts at capture.
- Correct amphitelic attachments generate inter-kinetochore tension that reduces local Aurora B activity, stabilizing the attachment — a tension-sensing feedback mechanism.

#### 5. Bipolarity Maintenance

- **Kinesin-5 (Eg5):** Slides antiparallel interpolar microtubules apart, pushing poles outward.
- **Kinesin-14 (e.g., HSET/Ncd):** Minus-end-directed motor that generates inward, pole-focusing forces, counterbalancing kinesin-5.
- **Dynein:** Contributes to pole focusing and cortical pulling forces via astral microtubules.
- The balance between these opposing forces establishes and maintains a stable bipolar spindle length and shape.

**Example**

In cells treated with monastrol, a specific kinesin-5 (Eg5) inhibitor, centrosomes fail to separate, and cells arrest with monopolar spindles — chromosomes attach to microtubules but cannot achieve bipolar orientation. This demonstrates that centrosome separation via kinesin-5 activity is necessary (though augmented by other pathways) for spindle bipolarity, and such inhibitors have been explored experimentally as potential antimitotic agents [Unverified: current clinical development status should be confirmed against recent sources].

---

### The RanGTP Gradient Mechanism

| Component | Location/State | Effect |
| --- | --- | --- |
| RCC1 (RanGEF) | Chromatin-bound | Generates local RanGTP near chromosomes |
| RanGTP | High near chromatin | Releases spindle assembly factors from importin-α/β |
| RanGAP | Cytoplasmic | Converts RanGTP to RanGDP away from chromatin, maintaining the gradient |
| Spindle assembly factors (TPX2, NuMA) | Importin-bound when inactive | Freed by RanGTP to promote local microtubule nucleation/organization |

This gradient ensures microtubule nucleation and spindle assembly are spatially biased toward chromosomes, contributing to acentrosomal spindle assembly pathways observed in some cell types (notably prominent in oocyte meiosis, which lack canonical centrosomes) [Inference: relative contribution of RanGTP vs. centrosomal pathways varies by cell type and species].

---

### Diagram: Bipolar Spindle Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 360">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Mitotic Spindle Structure (svg_diagram)</text>
<circle cx="80" cy="180" r="14" fill="#333" />
<text x="80" y="215" font-size="11" text-anchor="middle" fill="#333">Spindle Pole 1</text>
<circle cx="520" cy="180" r="14" fill="#333" />
<text x="520" y="215" font-size="11" text-anchor="middle" fill="#333">Spindle Pole 2</text>
<ellipse cx="300" cy="180" rx="40" ry="55" fill="none" stroke="#c94f4f" stroke-width="2" />
<circle cx="285" cy="180" r="8" fill="#c94f4f" />
<circle cx="315" cy="180" r="8" fill="#c94f4f" />
<text x="300" y="255" font-size="11" text-anchor="middle" fill="#c94f4f">Sister Kinetochores</text>
<line x1="94" y1="180" x2="285" y2="180" stroke="#4a90d9" stroke-width="2" />
<line x1="315" y1="180" x2="506" y2="180" stroke="#4a90d9" stroke-width="2" />
<text x="190" y="170" font-size="10" fill="#4a90d9">K-fiber</text>
<text x="410" y="170" font-size="10" fill="#4a90d9">K-fiber</text>
<line x1="94" y1="140" x2="506" y2="140" stroke="#7ac36a" stroke-width="1.5" stroke-dasharray="5,3" />
<line x1="94" y1="220" x2="506" y2="220" stroke="#7ac36a" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="300" y="130" font-size="10" text-anchor="middle" fill="#7ac36a">Interpolar microtubules</text>
<line x1="80" y1="166" x2="30" y2="100" stroke="#e8a33d" stroke-width="1.5" />
<line x1="80" y1="194" x2="30" y2="260" stroke="#e8a33d" stroke-width="1.5" />
<line x1="520" y1="166" x2="570" y2="100" stroke="#e8a33d" stroke-width="1.5" />
<line x1="520" y1="194" x2="570" y2="260" stroke="#e8a33d" stroke-width="1.5" />
<text x="80" y="90" font-size="10" fill="#e8a33d">Astral MTs</text>
<rect x="230" y="290" width="140" height="50" rx="6" fill="#8b5fbf" />
<text x="300" y="312" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Aurora B / CPC</text>
<text x="300" y="328" font-size="10" text-anchor="middle" fill="#fff">tension sensing</text>
</svg>

---

### Diagram: Spindle Assembly Pathway Logic

```mermaid
flowchart TD
    S[S Phase: Centrosome Duplication] --> Proph[Prophase: Centrosome Separation]
    Proph --> Eg5[Kinesin-5 slides poles apart]
    Eg5 --> Nucleate[Microtubule Nucleation]

    Nucleate --> Path1[Centrosomal: gamma-TuRC]
    Nucleate --> Path2[Chromatin: RanGTP gradient]
    Nucleate --> Path3[Augmin: branching nucleation]

    Path1 --> Search[Search-and-Capture]
    Path2 --> Search
    Path3 --> Search

    Search --> Attach{Kinetochore Attachment Type}
    Attach -->|Amphitelic correct| Tension[High inter-kinetochore tension]
    Attach -->|Syntelic/Merotelic/Monotelic error| AuroraB[Aurora B destabilizes attachment]

    AuroraB --> Search
    Tension --> Stable[Stable bipolar attachment]
    Stable --> SAC[Spindle Assembly Checkpoint satisfied]
    SAC --> Anaphase[Anaphase Onset]
```

---

### Clinical / Applied Relevance

- Taxanes (e.g., paclitaxel) stabilize microtubules and prevent normal spindle dynamics, arresting cells in mitosis and triggering apoptosis; they are widely used chemotherapeutic agents [Unverified: specific dosing and current indications should be confirmed against current pharmacology references].
- Vinca alkaloids (e.g., vincristine) instead destabilize microtubules, similarly disrupting spindle function.
- Merotelic attachments that escape correction are a proposed contributor to chromosomal instability (CIN) observed in many cancers [Inference: causal weight relative to other CIN mechanisms remains an active research question].

---

**Next Steps**

- The Chromosomal Passenger Complex and Aurora Kinase Regulation
- Kinetochore Structure: Ndc80 Complex and Microtubule Binding
- Meiotic Spindle Assembly and Acentrosomal Mechanisms
- Motor Proteins in Mitosis: Kinesins and Dynein
- Spindle Checkpoint Silencing and Anaphase Onset