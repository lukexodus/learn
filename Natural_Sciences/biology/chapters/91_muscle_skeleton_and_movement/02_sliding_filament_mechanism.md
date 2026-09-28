## Sliding Filament Mechanism

### Overview

The sliding filament mechanism describes how skeletal (and cardiac) muscle generates force and shortens: thin (actin) filaments slide past thick (myosin) filaments within the sarcomere, without either filament changing its own length. Force is generated through cyclical, ATP-dependent cross-bridge interactions between myosin heads and actin, converting chemical energy into mechanical work. This model, first proposed independently by Andrew Huxley and Hugh Huxley in 1954, remains the central mechanistic framework for striated muscle contraction.

### Structural Prerequisites

The mechanism depends on the sarcomeric organization of thick and thin filaments (a distinct sarcomere-structure topic covers this in full); briefly, thick filaments (myosin) occupy the central A-band, and thin filaments (actin, tropomyosin, troponin) extend from the Z-discs into the region overlapping the thick filaments. Shortening occurs as the thin filaments are pulled further into the A-band, narrowing the I-band and H-zone while the A-band length itself remains fixed.

### The Cross-Bridge Cycle

The cross-bridge cycle is the repeating four-stage biochemical/mechanical cycle executed by each myosin head during active contraction.

**Stage 1: Cross-Bridge Formation**

- In the resting state, the myosin head holds ADP and inorganic phosphate (Pi) bound at its active site, in a high-energy, "cocked" conformation.
- When the actin-binding site is exposed (following Ca²⁺-mediated tropomyosin displacement), the myosin head binds to actin, forming a cross-bridge.

**Stage 2: Power Stroke**

- Pi release triggers a conformational change in the myosin head, causing it to pivot and pull the thin filament toward the sarcomere center (toward the M-line).
- ADP is subsequently released at the end of the power stroke, leaving myosin tightly bound to actin in a low-energy "rigor-like" configuration.

**Stage 3: Rigor State and ATP Binding**

- In the absence of new ATP, myosin remains tightly bound to actin — this is the physiological basis of **rigor mortis**, the sustained, generalized muscle stiffening observed after death when cellular ATP production ceases.
- Binding of a new ATP molecule to the myosin head causes a conformational change that reduces its affinity for actin, releasing the cross-bridge.

**Stage 4: ATP Hydrolysis and Re-Cocking**

- The myosin ATPase activity of the head hydrolyzes the bound ATP into ADP and Pi, re-energizing the head into the high-energy "cocked" conformation, ready to bind a new actin site and repeat the cycle.

$$\text{ATP} \xrightarrow{\text{myosin ATPase}} \text{ADP} + P_i + \text{energy (re-cocking)}$$

```mermaid
flowchart TD
    A[Resting: myosin head cocked, ADP+Pi bound] --> B[Ca2+ exposes actin binding site]
    B --> C[Cross-bridge formation: myosin binds actin]
    C --> D[Pi release triggers power stroke]
    D --> E[ADP release: rigor-like tight binding]
    E --> F{New ATP available?}
    F -- Yes --> G[ATP binds myosin, cross-bridge releases]
    G --> H[ATP hydrolysis: myosin re-cocks]
    H --> A
    F -- No --> I[Sustained rigor state - e.g. rigor mortis]
```

### Diagram: Cross-Bridge Cycle Stages (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 220">
<text x="260" y="20" font-size="14" font-weight="bold" text-anchor="middle">Cross-Bridge Cycle (svg_diagram)</text>
<line x1="40" y1="120" x2="480" y2="120" stroke="#3a6fd8" stroke-width="8" />
<text x="20" y="145" font-size="10">Actin (thin filament)</text>
<g transform="translate(120,60)">
<line x1="0" y1="0" x2="0" y2="55" stroke="black" stroke-width="4" />
<circle cx="0" cy="0" r="10" fill="#c9432c" />
<text x="-30" y="-15" font-size="9">1. Cross-bridge forms</text>
</g>
<g transform="translate(250,60) rotate(25)">
<line x1="0" y1="0" x2="0" y2="55" stroke="black" stroke-width="4" />
<circle cx="0" cy="0" r="10" fill="#c9432c" />
</g>
<text x="220" y="35" font-size="9">2. Power stroke (Pi release)</text>
<g transform="translate(370,60) rotate(45)">
<line x1="0" y1="0" x2="0" y2="55" stroke="black" stroke-width="4" />
<circle cx="0" cy="0" r="10" fill="#7a2c1e" />
</g>
<text x="340" y="20" font-size="9">3. Rigor (ADP release)</text>
<text x="30" y="200" font-size="9">4. ATP binds → release → re-cock → cycle repeats</text>
</svg>

### Calcium Regulation of the Cycle

- The cross-bridge cycle is gated by Ca²⁺ availability at the level of the thin filament regulatory proteins, not at the myosin head itself.
- Sarcoplasmic reticulum Ca²⁺ release (triggered by excitation-contraction coupling, covered in its own topic) elevates cytosolic Ca²⁺, which binds **Troponin C**.
- Ca²⁺-bound TnC induces a conformational shift in the troponin-tropomyosin complex, causing tropomyosin to roll deeper into the actin helix groove and expose the myosin-binding sites — this is the **steric blocking model** of thin-filament regulation.
- When cytosolic Ca²⁺ falls (via SERCA pump reuptake into the SR), Ca²⁺ dissociates from TnC, tropomyosin returns to its blocking position, and cross-bridge cycling ceases, allowing relaxation.

**Key Points**

- Myosin ATPase activity is dramatically accelerated (several hundred-fold) by actin binding; free myosin in solution hydrolyzes ATP very slowly, illustrating that actin acts as an essential catalytic partner, not merely a mechanical substrate.
- The number of cross-bridges cycling simultaneously, not the force per individual cross-bridge, is the primary determinant of whole-muscle force output at a given instant — this underlies the length-tension relationship.

### Length-Tension Relationship

- Force generation is maximal at an optimal sarcomere length where actin-myosin filament overlap is maximized without steric interference.
- At sarcomere lengths shorter than optimal, thin filaments from opposite ends of the sarcomere overlap each other, and thick filaments may abut the Z-discs, both reducing effective cross-bridge formation.
- At sarcomere lengths longer than optimal, filament overlap decreases progressively, reducing the number of available cross-bridge sites, until, at sufficient stretch, no overlap remains and no active force can be generated (though passive tension from titin increases with stretch).

$$F_{active} \propto n_{cross-bridges}(L_{sarcomere})$$

- [Inference] Precise optimal sarcomere length values are typically derived from isolated fiber/single-sarcomere experimental preparations and may not translate identically to intact, whole-muscle in vivo conditions due to series/parallel elastic element interactions.

### Clinical and Physiological Correlations

- **Rigor mortis**: Directly explained by Stage 3 of the cross-bridge cycle — without ATP to dissociate the myosin-actin bond, cross-bridges remain fixed, producing generalized muscle rigidity that later resolves as proteolytic degradation disrupts the contractile apparatus.
- **Malignant hyperthermia and excitation-contraction uncoupling**: While primarily a calcium-handling disorder (RyR1 mutation), its downstream effect is uncontrolled, sustained cross-bridge cycling and heat production, directly stressing the ATP-dependence of cycle termination.
- **Muscle fatigue**: [Inference] Reduced cross-bridge cycling efficiency during fatigue has been attributed to multiple contributing factors including Pi accumulation (which may impair power stroke efficiency) and reduced Ca²⁺ sensitivity of troponin, though the relative contribution of each mechanism is understood to vary with fatigue protocol and fiber type.

**Related Topics**

- Excitation-contraction coupling and the role of the T-tubule/SR triad
- Length-tension and force-velocity relationships in muscle physiology
- Smooth muscle cross-bridge cycling and the latch state
- Myosin ATPase isoforms and contraction speed determinants
- Molecular motors: comparative mechanics of myosin, kinesin, and dynein