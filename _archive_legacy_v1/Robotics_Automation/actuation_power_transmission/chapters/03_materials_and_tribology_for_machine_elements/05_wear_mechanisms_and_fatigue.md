## Wear Mechanisms and Fatigue


### Overview

Wear and fatigue are the two dominant time-dependent degradation mechanisms limiting the service life of machine elements in actuation and power transmission systems. While wear progressively removes material from contacting surfaces through mechanical or chemical action, fatigue produces internal or surface cracking under repeated cyclic stress, even at load levels well below a material's static strength limits. Both mechanisms are directly influenced by the lubrication regime, surface finish, and material selection established in prior tribology and materials topics, and both are central to predicting and extending component service life.

### Wear Mechanisms

**Wear** is the progressive loss or displacement of material from a surface due to mechanical interaction with a contacting body. Several distinct physical mechanisms produce wear, often occurring simultaneously in varying proportions depending on the specific contact conditions and lubrication regime.

```mermaid
flowchart TD
    A[Wear Mechanisms] --> B[Adhesive Wear]
    A --> C[Abrasive Wear]
    A --> D[Fatigue Wear<br/>Pitting/Spalling]
    A --> E[Corrosive Wear]
    A --> F[Fretting Wear]
    A --> G[Erosive Wear]
```

**Adhesive wear**: occurs when surface asperities in direct contact (typically under boundary lubrication conditions) momentarily weld together due to high local pressure and friction-generated heat, with subsequent relative motion tearing material from one surface and transferring it to the other. Adhesive wear is most severe under conditions of inadequate lubrication, high contact pressure, and similar (especially identical) material pairings, which is part of the engineering rationale for using dissimilar material pairings (e.g., steel-on-bronze) in sliding contact applications such as worm gears.

**Abrasive wear**: occurs when hard particles (either embedded in one of the contacting surfaces, or present as loose contaminant debris between surfaces) plow or cut material from a softer opposing surface. Abrasive wear is a primary reason for effective filtration in circulating lubrication systems and for maintaining seal integrity to exclude external contamination (dust, grit) from bearing and gear contact zones.

**Fatigue wear (surface fatigue, pitting, spalling)**: results from repeated cyclic contact stress at a surface, causing subsurface crack initiation (often at material inclusions or stress concentration points below the surface) that propagates and eventually breaks through to the surface, releasing material fragments and leaving characteristic pits or spalled craters. This mechanism is the dominant wear mode in rolling-element bearings and gear tooth flanks operating under adequate lubrication (where adhesive and abrasive wear are suppressed), making surface fatigue life the primary design-limiting consideration for these components.

**Corrosive wear**: results from the combined action of mechanical wear and chemical/electrochemical corrosion, where each mechanism accelerates the other — mechanical action continuously removes protective oxide films that would otherwise slow corrosion, while corrosion products may themselves act as abrasive particles accelerating mechanical wear.

**Fretting wear**: a specialized form of wear occurring at nominally stationary contacts subject to small-amplitude oscillatory relative motion (often from vibration), commonly affecting bolted joints, press-fit interfaces, and splined connections; fretting produces characteristic surface damage and can also initiate fatigue cracks at the affected location, sometimes termed fretting fatigue.

**Erosive wear**: material removal caused by impinging particles or fluid flow, primarily relevant to components exposed to particle-laden fluid streams (hydraulic valve components, pump internals) rather than typical dry or lubricated sliding/rolling contact interfaces.

### Fatigue: Mechanism and the S-N Curve

**Fatigue** is the progressive, localized structural damage that occurs when a material is subjected to cyclic loading, leading to crack initiation and propagation even at stress levels substantially below the material's static yield or ultimate strength. Fatigue failure typically progresses through three stages: crack initiation (often at a surface defect, stress concentration, or material inclusion), crack propagation (incremental growth with each load cycle, often producing characteristic "beach mark" fracture surface features), and final fracture (sudden failure once the remaining cross-section can no longer support the applied load).

The relationship between cyclic stress amplitude and the number of cycles to failure is characterized by the **S-N curve** (stress-life curve, or Wöhler curve):

```mermaid
flowchart LR
    A["S-N Curve: Stress Amplitude vs<br/>Cycles to Failure (log scale)<br/>(svg_diagram)"] --> B["High Stress:<br/>Low Cycle Fatigue<br/>(Few Cycles to Failure)"]
    A --> C["Decreasing Stress:<br/>Increasing Cycle Life"]
    C --> D["Endurance Limit<br/>(Steel: Flattens at ~10^6-10^7 cycles)"]
```

For many ferrous (steel) alloys, the S-N curve flattens at a stress level called the **endurance limit** (or fatigue limit), typically around $10^6$ to $10^7$ cycles, below which the material can theoretically withstand an effectively unlimited number of load cycles without fatigue failure. Many non-ferrous alloys (aluminum, most polymers) do not exhibit a true endurance limit, instead showing continuously decreasing fatigue strength with increasing cycle count, requiring fatigue life to be specified at a target design cycle count rather than assumed infinite below some threshold stress.

### Factors Affecting Fatigue Strength

Fatigue strength of an actual component differs from the idealized endurance limit of a polished laboratory test specimen due to several correction factors, commonly combined multiplicatively:

$$S_e = k_a \, k_b \, k_c \, k_d \, k_e \, S_e'$$

- **Surface finish factor ($k_a$)**: as established under surface finish and tolerancing, rougher surfaces reduce fatigue strength by providing stress concentration sites for crack initiation.
- **Size factor ($k_b$)**: larger components generally exhibit somewhat reduced fatigue strength compared to small test specimens, attributed to increased statistical probability of encountering a critical flaw within a larger stressed volume.
- **Load type factor ($k_c$)**: fatigue strength differs depending on loading mode (axial, bending, torsional), since these produce different stress distributions and surface-versus-interior stress concentration patterns.
- **Temperature factor ($k_d$)**: elevated temperature generally reduces fatigue strength, particularly significant for actuator components operating near a material's practical temperature limit.
- **Miscellaneous/reliability factor ($k_e$)**: accounts for the statistical scatter inherent in fatigue data, with the applied factor selected based on the desired reliability level (e.g., 99.9% survival probability versus 50% median life).

### Stress Concentration and Fatigue

**Stress concentrations** — geometric features such as fillets, keyways, holes, and sudden cross-sectional changes — locally amplify nominal stress well above the average cross-sectional value, and are frequently the actual initiation site for fatigue cracks even when overall component stress appears well within safe limits. The **stress concentration factor** ($K_t$) quantifies this amplification:

$$\sigma_{max} = K_t \times \sigma_{nominal}$$

For fatigue analysis specifically, a related **fatigue notch factor** ($K_f$), typically somewhat lower than the theoretical $K_t$ due to a material's inherent notch sensitivity, is often used to more accurately predict actual fatigue behavior at geometric discontinuities — a key consideration in shaft design, where fillets at diameter changes and keyway edges are classic fatigue failure initiation sites if not adequately radiused or otherwise stress-relieved.

### Contact Fatigue in Gears and Bearings

Gear teeth and rolling-element bearings experience a specialized fatigue mode called **contact fatigue** (or rolling contact fatigue), driven by the cyclic subsurface shear stress generated as a rolling or partially-sliding contact passes repeatedly over a given surface point. Unlike conventional bending fatigue, contact fatigue crack initiation typically occurs below the surface at the point of maximum subsurface shear stress (per Hertzian contact theory), eventually propagating to the surface and producing the pitting or spalling characteristic of this failure mode. This mechanism is central to the AGMA and ISO gear rating standards (which separately evaluate bending fatigue at the tooth root and contact/pitting fatigue at the tooth flank) and to bearing life (L10) rating methodology, which is fundamentally a contact fatigue statistical life prediction.

### System-Level Framing

**Key Points**

- Wear and fatigue are distinct degradation mechanisms — wear progressively removes material through surface interaction, while fatigue produces internal or surface cracking under cyclic stress — though both are strongly influenced by lubrication regime, surface finish, and material selection.
- Dissimilar material pairings (steel-on-bronze) reduce adhesive wear risk compared to identical material pairings, directly connecting material selection strategy to wear mechanism physics.
- Surface (fatigue) wear, driven by cyclic contact stress rather than direct sliding friction, is the dominant degradation mode for adequately lubricated rolling-element bearings and gear tooth flanks, making it the primary consideration in bearing L10 life and gear pitting resistance calculations.
- Stress concentrations at geometric discontinuities (fillets, keyways, holes) are frequently the actual fatigue crack initiation site, even when nominal average stress across a component's cross-section appears well within safe design limits — making geometric detail design as important as bulk material strength for fatigue-critical components.
- Contact fatigue in gears and bearings initiates subsurface (at the point of maximum Hertzian shear stress) rather than at the surface, distinguishing it mechanistically from conventional bending fatigue, which typically initiates at a surface stress concentration.

### Illustrative Example

A shaft with a fillet radius at a diameter step experiences a nominal bending stress of 80 MPa, with a stress concentration factor $K_t = 1.8$ at the fillet due to a relatively sharp radius, and a fatigue notch factor $K_f = 1.6$ (reflecting the material's notch sensitivity, somewhat lower than the theoretical $K_t$).

$$\sigma_{actual,fatigue} = K_f \times \sigma_{nominal} = 1.6 \times 80 = 128\ \text{MPa}$$

If the shaft material has a corrected endurance limit $S_e = 150$ MPa, comparing the actual fatigue stress (128 MPa) against this limit suggests the shaft has a fatigue safety margin at this location, though relatively modest. [Inference] Increasing the fillet radius (reducing $K_t$ and correspondingly $K_f$) would be a common design remedy to increase this margin without requiring a material or geometry change elsewhere; the specific improved fillet radius needed would require consulting stress concentration charts for the actual shaft diameter ratio and radius-to-diameter ratio involved, which is beyond the scope of this general illustrative calculation.

**Related Topics**

- S-N Curve Development and Endurance Limit Determination
- Stress Concentration Factors and Fillet Design
- Bearing L10 Life Rating and Contact Fatigue Statistics
- AGMA Gear Rating: Bending Fatigue vs. Pitting Resistance
- Adhesive and Abrasive Wear Prevention Strategies
- Fretting Fatigue in Bolted and Press-Fit Joints
- Hertzian Contact Stress Theory for Rolling Elements