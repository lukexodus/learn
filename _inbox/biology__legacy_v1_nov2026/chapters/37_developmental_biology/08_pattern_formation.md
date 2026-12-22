## Pattern Formation


### Overview

Pattern formation is the set of developmental processes by which an initially uniform or weakly asymmetric group of cells becomes spatially organized into distinct, reproducibly arranged domains of cell fates, tissues, and structures. It explains how an embryo establishes axes (anterior-posterior, dorsal-ventral, left-right), segments, organ layouts, and fine-scale repeating motifs such as digits, feathers, or pigment stripes.

**Key Points**

- Pattern formation operates at multiple scales: whole-body axes, tissue regions, repeated units (segments, somites), and cellular arrangements (bristles, sensory cells).
- Two broad conceptual strategies are **positional information** (cells read their location from a global coordinate system) and **self-organization** (pattern emerges from local interactions, often via reaction-diffusion or lateral inhibition).
- Most real systems combine mechanisms: maternal asymmetry sets coarse prepatterns, morphogen gradients refine them, and cell-cell signaling sharpens boundaries.
- Regulatory logic is largely conserved (Wnt, BMP, Hedgehog, FGF, Notch, retinoic acid, Hox genes), but the specific implementation varies between species and tissues.
- Robustness (reproducibility despite noise, size variation, and perturbation) is itself a design feature of patterning systems.

### Core Terminology

| Term | Definition |
| --- | --- |
| Pattern | A spatially organized, non-random arrangement of cell types or structures |
| Positional information | Wolpert's concept that cells acquire a value specifying position in a field, then interpret it according to their genome and history |
| Morphogen | A signaling molecule that forms a concentration gradient and specifies multiple cell fates in a dose-dependent manner |
| Prepattern | A pre-existing spatial pattern of signals or gene expression that a later process reads out |
| Self-organization | Emergence of pattern from local interactions without a pre-existing global template |
| Lateral inhibition | A cell adopting a fate inhibits its neighbors from doing the same, producing spaced-out cell types |
| Gap, pair-rule, segment-polarity genes | Successive tiers of the *Drosophila* segmentation hierarchy |
| Homeotic (Hox) genes | Transcription factor genes specifying regional identity along the anterior-posterior axis |
| Compartment | A lineage-restricted cell population that does not mix with neighbors across a boundary |
| Competence | The ability of cells to respond to a given signal, which is temporally and spatially restricted |
| Canalization | Buffering of development so that outcomes are reproducible despite variation |
| Scaling | Adjustment of pattern proportions to overall tissue size |

### Conceptual Frameworks

**1. Positional information (Wolpert)**

- A field of cells receives a coordinate signal (often a morphogen gradient), and each cell interprets its value through thresholds.
- The classic illustration is the **French flag model**: two concentration thresholds divide a field into three domains.
- Strength: explains reproducible regional specification and regulative development.
- Limitation: a stable, precise gradient over long distances is hard to maintain, and many systems use gradient interpretation plus cross-regulation, temporal integration, and feedback to sharpen domains.

**2. Reaction-diffusion (Turing)**

- Turing (1952) showed that two interacting diffusible substances, a short-range **activator** and a long-range **inhibitor**, can spontaneously generate stable periodic patterns from a nearly homogeneous state.
- The instability requires the inhibitor to diffuse substantially faster than the activator.
- Candidate biological examples include digit patterning in the limb (with BMP/Sox9/Wnt interactions), palatal rugae, hair follicle and feather spacing, and zebrafish pigment stripes (the last involves cell-cell interactions among pigment cell types rather than only diffusible molecules). Which cases are true Turing systems remains debated and varies between systems [Inference: classification is evidence-dependent].

**3. Lateral inhibition and cell-contact patterning**

- Notch-Delta signaling amplifies small initial differences between neighboring cells into a binary fate choice (for example, neuroblast versus epidermal cell in *Drosophila*, hair cells versus supporting cells in the inner ear).
- The result is a fine-grained, "salt-and-pepper" or evenly spaced pattern.

**4. Clock-and-wavefront**

- Periodic structures such as somites arise when an oscillating gene network (segmentation clock) is read out against a moving maturation front (a posterior-to-anterior gradient of FGF/Wnt signaling that regresses as the tail elongates).

**5. Mechanical and cell-sorting contributions**

- Differential adhesion (cadherin expression levels), cortical tension, and tissue mechanics help sharpen boundaries and shape patterns after initial specification.

```mermaid
flowchart TD
    A["Maternal asymmetry or initial symmetry breaking"] --> B["Axis specification"]
    B --> C["Morphogen gradients and positional information"]
    C --> D["Regional gene expression domains"]
    D --> E["Cell-cell signaling refines boundaries"]
    E --> F["Lateral inhibition, cross-repression, sorting"]
    F --> G["Defined tissues and repeated units"]
    G --> H["Growth, scaling, and tissue mechanics"]
    H --> I["Mature pattern"]
```

### Morphogen Gradients: Mathematics

For a morphogen produced at a localized source at $x = 0$, with diffusion coefficient $D$ and first-order degradation rate $k$, the steady-state profile satisfies:

$$D\frac{\partial^2 C}{\partial x^2} - kC = 0$$

The solution in a semi-infinite field with fixed source concentration $C_0$ is:

$$C(x) = C_0 e^{-x/\lambda}, \qquad \lambda = \sqrt{\frac{D}{k}}$$

where $\lambda$ is the characteristic decay length. A threshold concentration $T$ is reached at position:

$$x_T = \lambda \ln\!\left(\frac{C_0}{T}\right)$$

**Sensitivity to source variation:** a change $\Delta C_0$ shifts a boundary by:

$$\Delta x_T = \lambda \ln\!\left(1 + \frac{\Delta C_0}{C_0}\right) \approx \lambda \frac{\Delta C_0}{C_0}$$

This shows why a 20% variation in source output moves a boundary by roughly $0.18\lambda$, and why feedback mechanisms are needed for robustness.

**Cooperative readout (Hill function):**

$$R(C) = \frac{C^n}{K^n + C^n}$$

where $K$ is the half-maximal concentration and $n$ sets threshold sharpness.

**Linear-stability condition for Turing patterns (two-component system)**

Consider:

$$\frac{\partial u}{\partial t} = f(u,v) + D_u \nabla^2 u, \qquad \frac{\partial v}{\partial t} = g(u,v) + D_v \nabla^2 v$$

with Jacobian entries $f_u, f_v, g_u, g_v$ evaluated at the homogeneous steady state. The conditions for diffusion-driven instability are:

$$f_u + g_v < 0, \qquad f_u g_v - f_v g_u > 0$$



$$D_v f_u + D_u g_v > 0, \qquad \left(D_v f_u + D_u g_v\right)^2 > 4 D_u D_v \left(f_u g_v - f_v g_u\right)$$

The first two inequalities guarantee stability without diffusion. The last two describe how unequal diffusion destabilizes the homogeneous state. A necessary consequence is that $D_u \ne D_v$ (typically the inhibitor diffuses faster).

### Axis Formation

**Anterior-posterior (A-P) axis in *Drosophila***

- Maternal-effect genes deposit mRNAs in the oocyte: *bicoid* (anterior), *nanos* (posterior), *hunchback* (maternal, broadly distributed), and *caudal*.
- Bicoid protein forms an anterior-to-posterior gradient in the syncytial blastoderm. Nanos protein forms a posterior-to-anterior gradient and represses translation of *hunchback* mRNA posteriorly.
- Torso signaling at the poles specifies terminal structures.

**Dorsal-ventral (D-V) axis in *Drosophila***

- Ventral signaling through Toll receptor (activated by the Spätzle ligand) causes nuclear accumulation of the transcription factor **Dorsal**, producing a ventral-to-dorsal nuclear gradient.
- High Dorsal specifies mesoderm (via *twist*, *snail*), intermediate levels specify neuroectoderm, and absence allows dorsal ectoderm formation, where Decapentaplegic (Dpp, a BMP homolog) signaling is active.

**Vertebrate axes (typical model: *Xenopus*, zebrafish, chick, mouse)**

- Dorsal-ventral patterning is defined by a BMP gradient: BMP signaling is highest ventrally and is antagonized dorsally by organizer-derived factors (chordin, noggin, follistatin). Compare this to the inverted ventral-dorsal polarity in insects, where the Dpp (BMP) gradient is highest dorsally [Verified: conserved BMP/Dpp and Chordin/Sog antagonism with inverted axis relationship].
- Anterior-posterior patterning involves Wnt, FGF, and retinoic acid (RA) gradients along the neural axis and mesoderm, with Hox gene expression providing regional identity.
- Left-right asymmetry arises from a conserved cascade: leftward fluid flow generated by motile cilia in the node (mouse), Kupffer's vesicle (zebrafish), or the gastrocoel roof plate (*Xenopus*) leads to left-sided Nodal expression and *Pitx2*. Species differences in the earliest symmetry-breaking events exist (for example, in chick the mechanism is less well resolved).

### The *Drosophila* Segmentation Hierarchy

| Tier | Example genes | Function |
| --- | --- | --- |
| Maternal coordinate genes | *bicoid*, *nanos*, *hunchback* (maternal), *torso*, *caudal* | Set A-P polarity and gradients |
| Gap genes | *hunchback*, *Krüppel*, *knirps*, *giant* | Broad overlapping domains, regulated by maternal gradients and cross-repression |
| Pair-rule genes | *even-skipped*, *hairy*, *runt*, *fushi tarazu* | Seven stripes, each defining alternate parasegments, with stripe-specific enhancers reading gap gene combinations |
| Segment-polarity genes | *engrailed*, *wingless*, *hedgehog*, *patched* | Fourteen stripes; maintain parasegment boundaries via reciprocal Wingless/Hedgehog signaling |
| Homeotic (Hox) genes | *Antennapedia* complex, *bithorax* complex | Specify segment identity |

**Logic notes**

- The **even-skipped stripe 2** enhancer is the best-studied example of combinatorial transcription factor input: it is activated by Bicoid and Hunchback and repressed by Giant and Krüppel, so stripe 2 forms where activators are present and repressors are absent.
- Segment boundary maintenance uses a positive feedback loop between Wingless-expressing and Hedgehog-expressing cells on either side of the parasegment boundary.
- The syncytial blastoderm of *Drosophila* permits transcription factor diffusion between nuclei, which is not true of most other embryos. Many other insects and vertebrates segment cellularized tissue, so mechanisms differ.

### Hox Genes and Regional Identity

- Hox genes encode homeodomain transcription factors arranged in clusters (HOM-C in *Drosophila*; four clusters, HoxA-D, in mammals).
- **Colinearity:** gene order along the chromosome correlates with the A-P order of expression and often with the timing of activation (spatial and temporal colinearity, with variations by species and cluster).
- **Posterior prevalence (phenotypic suppression):** more posterior Hox genes often dominate over more anterior ones when co-expressed.
- Loss of function can cause homeotic transformations (for example, *Ubx* loss in *Drosophila* transforms the haltere toward a wing). Misexpression of *Antennapedia* in the head can transform antennae toward legs.
- Upstream regulators include RA, FGF, and Wnt gradients, and the chromatin state of the clusters contributes to ordered activation.

### Vertebrate Somitogenesis

**Mechanism summary (clock-and-wavefront)**

- Cells of the presomitic mesoderm (PSM) express oscillating genes (for example, *Hes7*, *her1/her7*, *Lfng*) with a species-specific period (about 30 min in zebrafish, about 90 min in chick, about 2 h in mouse, about 5 h in human, based on in vitro and embryo studies, with variation by method).
- A posterior-to-anterior gradient of **FGF8/Wnt** and an anterior-to-posterior gradient of **retinoic acid** define a determination front. When cells fall below an FGF threshold, they stop oscillating and Mesp2 (in mouse) specifies the next boundary.
- Each oscillation cycle yields one somite pair, and wave-like travelling expression patterns sweep through the PSM.

**Related clinical context**

- Mutations affecting segmentation-clock components (for example, *DLL3*, *LFNG*, *MESP2*, *HES7*) cause spondylocostal dysostosis (vertebral segmentation defects) in humans.

### Neural Tube Patterning: A Gradient Interpretation Example

- **Ventral:** Sonic hedgehog (Shh) from the notochord and floor plate forms a ventral-to-dorsal gradient.
- **Dorsal:** BMP and Wnt from the roof plate and overlying ectoderm form a dorsal-to-ventral gradient.
- Transcription factors are grouped as Class I (repressed by Shh, for example *Pax7*, *Pax6*, *Irx3*) and Class II (activated by Shh, for example *Nkx2.2*, *Nkx6.1*, *Olig2*). Cross-repression between pairs of factors (for example, Nkx2.2 and Pax6; Olig2 and Irx3) turns graded input into sharp domain boundaries.
- Both signal **concentration** and **duration of exposure** influence the identity adopted by progenitors, and the response involves adaptation through Gli transcription factor processing and feedback via Ptch1 [Inference: the relative weight of dose versus time varies with context and is still studied].

### Limb Patterning

| Axis | Key signals/structures | Notes |
| --- | --- | --- |
| Proximal-distal | Apical ectodermal ridge (AER) secreting FGF8, FGF4 and others; RA and Meis genes in proximal tissue | Models include the progress zone model and the early-specification model; current evidence favors a combination with early specification of segments, with details debated |
| Anterior-posterior | Zone of polarizing activity (ZPA) expressing Shh in posterior mesenchyme | Shh dose and duration influence digit identity; Gli3 processing is important |
| Dorsal-ventral | Wnt7a in dorsal ectoderm, En1 in ventral ectoderm | Wnt7a induces *Lmx1b* dorsally |

- The AER and ZPA are linked by a **positive feedback loop** (Shh-Gremlin-FGF) that maintains outgrowth and polarity.
- Digit patterning is consistent with a Turing-type mechanism modulated by Hox gene dosage and Shh [Inference: a combined positional-information and Turing framework is commonly proposed].

### Planar Cell Polarity and Fine-Scale Orientation

- Tissue-wide orientation of cells in a plane (for example, wing hairs in *Drosophila*, stereocilia bundles in the inner ear, mammalian hair direction) depends on **planar cell polarity (PCP)** proteins.
- Core PCP components include Frizzled, Dishevelled, Van Gogh/Strabismus (Vangl), Prickle, Flamingo/Celsr, and Diego/Ankrd6. These proteins segregate asymmetrically within cells and are coupled between neighboring cells.
- Global alignment is coordinated by upstream cues (for example, Fat/Dachsous cadherin gradients in *Drosophila*, or Wnt gradients in vertebrates).
- Defects are linked to neural tube closure defects and convergent extension abnormalities.

### Pigment and Skin Appendage Patterns

- **Zebrafish stripes:** Interactions among melanophores (black), xanthophores (yellow/orange), and iridophores (silvery) generate stripes through short-range competition and long-range support. Mutants (for example, *leopard*, *nacre*, *pfeffer*) alter stripe form.
- **Feather and hair follicle spacing:** Epithelial-mesenchymal reciprocal signaling (Wnt/β-catenin as activators; BMP, Dkk as inhibitors) is consistent with a reaction-diffusion framework and cell-mechanical aggregation.
- **Mammalian digit and tooth spacing:** Models invoke activator-inhibitor dynamics with FGF, Shh, BMP, and Wnt components.

### Robustness, Scaling, and Evolution

- **Feedback:** Self-enhanced ligand degradation (for example, receptor-mediated uptake of Dpp or Hedgehog by Patched/Thickveins) can sharpen gradients and limit the effects of source variation.
- **Scaling of gradients:** Expansion-repression mechanisms (for example, the Pentagone/Dpp relationship in the *Drosophila* wing disc) can scale morphogen profile length to tissue size in some models [Inference: general applicability remains under study].
- **Temporal averaging and cell communication** reduce noise in boundary placement.
- **Evolutionary variation:** Changes in *cis*-regulatory elements (enhancers) of patterning genes modify pattern without altering protein function (for example, pelvic spine loss in stickleback via *Pitx1* enhancer changes). Shifts in Hox expression boundaries correlate with differences in vertebral counts across species.

### Experimental and Computational Approaches

- **Genetics and mutant screens:** The Nüsslein-Volhard and Wieschaus *Drosophila* screens revealed segmentation genes (Nobel Prize 1995).
- **Transplantation and ectopic expression:** Testing sufficiency (for example, grafting ZPA tissue or implanting Shh-soaked beads in the chick limb bud).
- **Live imaging and reporters:** Fluorescent protein fusions (Bicoid-GFP, ERK/Fgf activity reporters) measure gradient dynamics.
- **Optogenetics and synthetic biology:** Light-controlled signaling and synthetic gene circuits probe how dynamics encode information.
- **Modeling:** Ordinary and partial differential equations, stochastic simulation, agent-based and vertex models. Gene regulatory network modeling is used for gap gene and neural tube systems.
- **Single-cell and spatial transcriptomics:** Mapping continuous and discrete states across tissue, often combined with lineage reconstruction.
- **Organoids and gastruloids:** Self-organizing stem-cell systems that recapitulate aspects of axial patterning, somite-like structure formation, and neural tube patterning, with variability between protocols.

### Worked Example: Turing Pattern Simulation

```python
import numpy as np

# 1D Gierer-Meinhardt-style activator-inhibitor model on a ring
# Illustrative parameters; not fitted to any specific biological system
N, L = 200, 20.0
dx = L / N
Du, Dv = 0.02, 0.5          # inhibitor diffuses faster than activator
rho, mu, nu = 1.0, 1.0, 1.0
dt, steps = 0.002, 40000

rng = np.random.default_rng(0)
u = 1.0 + 0.01 * rng.standard_normal(N)   # activator near steady state
v = 1.0 + 0.01 * rng.standard_normal(N)   # inhibitor near steady state

def lap(a):
    return (np.roll(a, 1) + np.roll(a, -1) - 2 * a) / dx**2

for _ in range(steps):
    du = rho * u**2 / v - mu * u + Du * lap(u)
    dv = rho * u**2 - nu * v + Dv * lap(v)
    u += dt * du
    v += dt * dv

peaks = np.where((u > np.roll(u, 1)) & (u > np.roll(u, -1)) & (u > u.mean()))[0]
print("Number of activator peaks:", len(peaks))
print("Mean spacing (length units):", np.diff(peaks).mean() * dx if len(peaks) > 1 else "n/a")
```

**Output**

The exact output depends on parameters, random seed, and numerical stability. For the settings above, the system is expected to develop a periodic array of activator peaks from the near-uniform initial condition, but the specific peak count and spacing are not asserted here [Unverified: the printed numerical values were not run in this response].

**Notes**

- Reducing $D_v / D_u$ toward 1 abolishes patterning, demonstrating the requirement for differential diffusion.
- Increasing domain length $L$ at fixed parameters tends to add peaks (not stretch them), which is a known feature of Turing systems and one reason scaling is a challenge for them.
- Explicit Euler time stepping requires $dt$ small enough for stability: roughly $dt < dx^2 / (2 \max(D_u, D_v))$ for the diffusion terms.

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img" aria-labelledby="pf-title">
<title id="pf-title">Pattern Formation Mechanisms (svg_diagram)</title>
<rect x="0" y="0" width="700" height="360" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Two Strategies of Pattern Formation (svg_diagram)</text>

<text x="170" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#222222`">A. Positional information</text>

<rect x="30" y="72" width="280" height="22" fill="`#f4b183`" stroke="`#7f4a1f`" stroke-width="1.5" />

<text x="170" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#222222`">Source (morphogen high)</text>

<path d="M 40 160 C 100 160, 130 200, 300 215" fill="none" stroke="`#c00000`" stroke-width="2.5" />

<text x="55" y="150" font-family="sans-serif" font-size="11" fill="`#222222`">Concentration</text>

<line x1="30" y1="215" x2="310" y2="215" stroke="`#333333`" stroke-width="1.5" />

<line x1="30" y1="230" x2="30" y2="265" stroke="`#aaaaaa`" stroke-width="0" />

<line x1="30" y1="175" x2="310" y2="175" stroke="`#7f7f7f`" stroke-width="1" stroke-dasharray="5,4" />

<line x1="30" y1="197" x2="310" y2="197" stroke="`#7f7f7f`" stroke-width="1" stroke-dasharray="5,4" />

<text x="318" y="178" font-family="sans-serif" font-size="10" fill="`#555555`">T1</text>

<text x="318" y="200" font-family="sans-serif" font-size="10" fill="`#555555`">T2</text>

<rect x="30" y="228" width="80" height="30" fill="`#c5e0b4`" stroke="`#385723`" stroke-width="1.5" />

<rect x="110" y="228" width="90" height="30" fill="`#ffe699`" stroke="`#7f6000`" stroke-width="1.5" />

<rect x="200" y="228" width="110" height="30" fill="`#bdd7ee`" stroke="`#1f4e79`" stroke-width="1.5" />

<text x="70" y="247" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#222222`">Fate A</text>

<text x="155" y="247" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#222222`">Fate B</text>

<text x="255" y="247" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#222222`">Fate C</text>

<text x="170" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#444444`">Thresholds read a global gradient</text>

<line x1="350" y1="55" x2="350" y2="300" stroke="#bbbbbb" stroke-width="1" stroke-dasharray="4,4" />

<text x="525" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#222222`">B. Self-organization (Turing)</text>

<rect x="380" y="72" width="290" height="22" fill="`#e7e6e6`" stroke="`#7f7f7f`" stroke-width="1.5" />

<text x="525" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#222222`">Near-uniform initial field plus noise</text>

<path d="M 385 200 C 405 150, 425 150, 445 200 C 465 250, 485 250, 505 200 C 525 150, 545 150, 565 200 C 585 250, 605 250, 625 200 C 640 165, 650 160, 665 175" fill="none" stroke="`#c00000`" stroke-width="2.5" />

<text x="525" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#222222`">Activator profile (periodic peaks)</text>

<line x1="380" y1="200" x2="670" y2="200" stroke="`#333333`" stroke-width="1" stroke-dasharray="3,3" />

<circle cx="425" cy="240" r="9" fill="`#9dc3e6`" stroke="`#1f4e79`" stroke-width="1.5" />

<circle cx="505" cy="240" r="9" fill="`#9dc3e6`" stroke="`#1f4e79`" stroke-width="1.5" />

<circle cx="585" cy="240" r="9" fill="`#9dc3e6`" stroke="`#1f4e79`" stroke-width="1.5" />

<circle cx="665" cy="240" r="9" fill="`#9dc3e6`" stroke="`#1f4e79`" stroke-width="1.5" />

<text x="525" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#444444`">Short-range activator, long-range inhibitor</text>

<text x="350" y="335" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Real embryos usually combine both strategies with lateral inhibition and mechanics</text>

</svg>

### Common Misconceptions and Cautions

- A morphogen gradient is not always a simple exponential produced by free diffusion. Mechanisms include transcytosis, cytonemes (signaling filopodia), extracellular matrix binding, and restricted diffusion, and the relative contributions are debated per system.
- Positional information and Turing mechanisms are not mutually exclusive. Many tissues are described by hybrid models.
- Gene expression domains do not always equal fate boundaries. Boundary sharpening requires additional processes after the initial readout.
- Mechanisms discovered in *Drosophila* (syncytial diffusion, long-range gap gene cross-regulation) should not be assumed to apply unchanged to vertebrates.
- Model parameters in simulations (including the examples above) are illustrative, and measured values vary by system and method.

**Conclusion**

Pattern formation integrates maternal asymmetries, long- and short-range signaling, transcriptional networks, cell-cell contact, and mechanical forces to convert uniform fields into structured, reproducible body plans. Positional information explains how thresholds yield domains, self-organization explains how periodic structures emerge, and feedback with growth control provides robustness. Most systems that are well understood combine several of these components, and their precise molecular details vary across tissues and species.

**Related Topics**

- Morphogen transport: diffusion, cytonemes, and transcytosis
- Gene regulatory network modeling of segmentation
- Hox gene regulation and chromatin organization
- Left-right asymmetry and node cilia
- Planar cell polarity pathways
- Neural crest patterning and migration
- Somitogenesis and segmentation clock models
- Tissue mechanics and morphogenesis
- Organoids and gastruloids as patterning models
- Evolution of developmental regulatory circuits (evo-devo)