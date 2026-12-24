## Skeletal Muscle Structure

### Overview

Skeletal muscle is a striated, multinucleated tissue specialized for voluntary, rapid, and forceful contraction. Its function derives from a highly ordered hierarchical architecture, spanning from whole-muscle organization down to the molecular arrangement of contractile proteins. Understanding this structural hierarchy is foundational to the mechanism of contraction described by the sliding filament theory.

### Hierarchical Organization

**Whole Muscle to Fiber Level**

- **Muscle**: Surrounded by the **epimysium**, a dense connective tissue sheath that continues into tendons anchoring muscle to bone.
- **Fascicle**: A bundle of muscle fibers surrounded by the **perimysium**, through which major blood vessels and nerves travel.
- **Muscle fiber (myocyte)**: A single, elongated, multinucleated cell surrounded by the **endomysium**, a thin connective tissue layer containing capillaries and satellite cells (muscle stem cells responsible for postnatal repair and regeneration).

**Fiber-Level Components**

- **Sarcolemma**: The muscle fiber's plasma membrane, electrically excitable and continuous with the tendon's collagen fibers at the myotendinous junction.
- **Sarcoplasm**: The muscle fiber's cytoplasm, rich in glycogen, myoglobin, and mitochondria.
- **Sarcoplasmic reticulum (SR)**: A specialized, extensive smooth endoplasmic reticulum network that surrounds each myofibril, functioning as the primary intracellular calcium store; **terminal cisternae** are enlarged SR regions that flank the T-tubules.
- **Transverse tubules (T-tubules)**: Deep invaginations of the sarcolemma that penetrate into the fiber's interior, allowing rapid, synchronous propagation of the action potential to the cell's core. In mammalian skeletal muscle, a T-tubule is flanked by two terminal cisternae, forming a structure called a **triad**.
- **Myofibrils**: Cylindrical, rod-like bundles of contractile proteins running the length of the fiber, composed of repeating sarcomeres arranged in series.

### The Sarcomere: Functional Contractile Unit

The **sarcomere** is the repeating unit between two adjacent **Z-discs (Z-lines)** and constitutes the smallest functional contractile unit of skeletal muscle.

**Sarcomere Bands and Zones**

- **A-band**: The full length of the thick (myosin) filament; remains constant in length during contraction.
- **I-band**: Contains only thin (actin) filament, not overlapped by thick filament; shortens during contraction.
- **H-zone**: The central region of the A-band containing only thick filament, not overlapped by thin filament; shortens during contraction.
- **M-line**: The central sarcomere line, anchoring thick filaments and containing structural proteins (e.g., myomesin) that maintain filament alignment.
- **Z-disc**: The lateral boundary of the sarcomere, anchoring thin filaments and connecting to adjacent sarcomeres in series.

$$\text{Sarcomere length} = \text{Z-disc to Z-disc distance}$$

**Key Points**

- During contraction, the A-band length remains constant while the I-band and H-zone shorten — this observation is the direct structural evidence underlying the sliding filament theory, since it demonstrates that filaments slide past one another rather than shortening individually.
- Sarcomere shortening pulls Z-discs closer together, translating into whole-fiber, whole-fascicle, and ultimately whole-muscle shortening.

```mermaid
flowchart LR
    A[Muscle - epimysium] --> B[Fascicle - perimysium]
    B --> C[Muscle fiber - endomysium]
    C --> D[Myofibril]
    D --> E[Sarcomere - Z-disc to Z-disc]
    E --> F[Thick filament - myosin, A-band]
    E --> G[Thin filament - actin, I-band]
```

### Diagram: Sarcomere Band Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 200">
<text x="250" y="20" font-size="14" font-weight="bold" text-anchor="middle">Sarcomere Structure (svg_diagram)</text>
<line x1="60" y1="60" x2="60" y2="140" stroke="black" stroke-width="4" />
<text x="45" y="155" font-size="10">Z-disc</text>
<line x1="440" y1="60" x2="440" y2="140" stroke="black" stroke-width="4" />
<text x="425" y="155" font-size="10">Z-disc</text>
<line x1="250" y1="60" x2="250" y2="140" stroke="gray" stroke-width="2" />
<text x="235" y="155" font-size="10">M-line</text>
<rect x="150" y="90" width="200" height="10" fill="#c9432c" />
<text x="220" y="85" font-size="10">A-band (thick filament)</text>
<rect x="60" y="95" width="120" height="5" fill="#3a6fd8" />
<rect x="320" y="95" width="120" height="5" fill="#3a6fd8" />
<text x="80" y="120" font-size="10">I-band</text>
<text x="360" y="120" font-size="10">I-band</text>
<rect x="220" y="90" width="60" height="10" fill="#e8d0c8" />
<text x="225" y="70" font-size="9">H-zone</text>
</svg>

### Contractile Protein Composition

**Thick Filament (Myosin)**

- Composed of bundled **myosin II** molecules, each with two heavy chains forming a coiled-coil tail and two globular heads, and four light chains (two per head: essential and regulatory).
- The myosin head contains the ATPase catalytic site and the actin-binding site, enabling it to function as the cross-bridge-forming motor domain.

**Thin Filament (Actin and Regulatory Proteins)**

- **F-actin**: A double-helical polymer of globular G-actin monomers, each bearing a myosin-binding site.
- **Tropomyosin**: An elongated protein lying along the actin helix groove, blocking the myosin-binding site on actin in the resting (relaxed) state.
- **Troponin complex**: A heterotrimer bound periodically along tropomyosin:
  - **Troponin C (TnC)**: binds Ca²⁺
  - **Troponin I (TnI)**: inhibits actin-myosin interaction
  - **Troponin T (TnT)**: anchors the complex to tropomyosin

**Structural (Cytoskeletal) Proteins**

- **Titin**: The largest known protein, spanning from Z-disc to M-line; provides passive elastic recoil and maintains myosin filament centering within the sarcomere during stretch.
- **Nebulin**: Runs along the length of the thin filament, acting as a molecular ruler that regulates thin filament length.
- **Dystrophin**: Links the cytoskeleton (specifically actin) to the sarcolemma and extracellular matrix via the dystrophin-glycoprotein complex, stabilizing the membrane during repeated contraction cycles.
- **Desmin**: An intermediate filament protein linking adjacent myofibrils and Z-discs laterally, maintaining myofibril registration across the fiber cross-section (responsible for the characteristic cross-striated appearance under microscopy).

### Fiber Type Classification

| Fiber Type | Alternate Name | Myosin ATPase Speed | Primary Metabolism | Mitochondrial Density | Fatigue Resistance |
| --- | --- | --- | --- | --- | --- |
| Type I | Slow-oxidative (SO) | Slow | Oxidative | High | High |
| Type IIa | Fast-oxidative-glycolytic (FOG) | Fast | Oxidative + glycolytic | Moderate-high | Intermediate |
| Type IIx (IIb in rodents) | Fast-glycolytic (FG) | Fastest | Glycolytic | Low | Low |

**Example**: Postural muscles such as the soleus are enriched in Type I fibers, supporting sustained low-force contraction for standing posture, while muscles specialized for rapid, powerful movement such as the extraocular or sprinting-associated muscles show higher proportions of Type IIx fibers.

- [Inference] Fiber-type proportions within a given muscle are influenced by both genetic factors and training adaptation, though the degree to which Type IIx fibers can convert to Type IIa (or vice versa) with training versus remaining fixed is still an area of ongoing physiological research.

### Neuromuscular Junction Interface

- Each skeletal muscle fiber (with rare exceptions) is innervated by a single motor neuron terminal at the **neuromuscular junction (NMJ)**, a specialized cholinergic synapse.
- The postsynaptic membrane (motor end plate) is thrown into deep junctional folds that increase surface area for nicotinic acetylcholine receptor (nAChR) clustering, ensuring reliable, high-fidelity synaptic transmission that reliably triggers an action potential in the muscle fiber sarcolemma.

### Clinical Correlations

- **Duchenne muscular dystrophy**: Caused by mutations in the dystrophin gene, leading to progressive sarcolemmal instability, fiber necrosis, and replacement by fibrotic/fatty tissue.
- **Nemaline myopathy**: Associated with mutations in nebulin or other thin-filament-associated genes, producing characteristic rod-like ("nemaline") protein aggregates and muscle weakness.
- **Malignant hyperthermia**: Linked to mutations in the ryanodine receptor (RyR1) of the sarcoplasmic reticulum, causing uncontrolled Ca²⁺ release and sustained contraction/hypermetabolism upon exposure to certain anesthetic agents. Behavioral/clinical severity may vary depending on the specific mutation and triggering agent.

**Next Steps**

- Sliding filament theory and the cross-bridge cycle
- Excitation-contraction coupling and calcium signaling
- Motor unit recruitment and the size principle
- Skeletal muscle metabolism: ATP-PCr, glycolytic, and oxidative pathways
- Muscle fiber type plasticity with exercise training