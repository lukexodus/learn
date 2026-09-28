## Bearing Mounting and Preload


### Overview

Bearing mounting and preload covers the shaft and housing fit selection, axial location strategy, and deliberate internal load (preload) sometimes applied to rolling element bearings to achieve the stiffness, precision, and running clearance required for a given application. These practices build directly on the bearing types discussed under Rolling Element Bearings: Ball and Roller Types and the life calculation framework in Bearing Load Ratings and Life Calculations, since correct mounting is a prerequisite for a bearing to actually achieve its rated life.

### Fit Selection Fundamentals

**Key Points**

- **Interference (press) fit**: The bearing bore/OD is slightly smaller/larger than the mating shaft/housing dimension, requiring force (press, heat, or hydraulic assistance) for assembly; provides positive, rigid engagement that prevents relative rotation (fretting) between the bearing ring and its mating surface under load.
- **Clearance (loose) fit**: The bearing bore/OD is slightly larger/smaller than the mating dimension, allowing easy assembly/disassembly and, for a non-locating bearing, permitting axial sliding to accommodate thermal growth, as discussed under Rolling Element Bearings: Ball and Roller Types.
- **Rotating vs. stationary load determines fit type**: The ring experiencing a rotating load relative to the load direction (typically the inner ring on a rotating shaft with a stationary radial load direction) generally requires an interference fit, while the ring experiencing a stationary load relative to load direction (typically the outer ring in the same scenario) can often use a looser fit — this principle, derived from avoiding fretting/creep between the ring and its mating surface, governs standard fit selection tables.
- Fit selection tables (published by bearing manufacturers and standards bodies) specify recommended shaft and housing tolerance classes based on bearing type, size, load magnitude, and load direction relative to rotation, rather than being derived independently for each application.

### Consequences of Incorrect Fit

**Key Points**

- **Fretting corrosion**: Occurs when a ring that should be tightly fitted instead experiences microscopic relative movement against its mating surface under load, generating fine wear debris and surface damage that can progress to more significant bearing damage over time.
- **Reduced internal clearance from excessive interference**: An interference fit that is too tight can reduce the bearing's internal clearance below the design minimum, effectively preloading the bearing unintentionally and potentially causing excessive friction, heat generation, and reduced life.
- **Ring creep**: A loose fit on a ring that should be tight can allow that ring to slowly rotate (creep) relative to its mating surface even without gross slippage, generating wear and eventually loosening further.

### Axial Location Strategy

**Key Points**

- As introduced under Rolling Element Bearings: Ball and Roller Types, a typical shaft support arrangement uses one **locating (fixed) bearing** to establish axial position and carry axial load, paired with one **non-locating (floating) bearing** that permits axial sliding to accommodate thermal expansion without inducing binding or unintended preload between the two bearing positions.
- **Locating bearing selection**: Bearing types with inherent axial load capacity (angular contact, tapered roller, or a deep-groove ball bearing axially clamped on both rings) are typically used at the locating position.
- **Non-locating bearing selection**: Cylindrical roller bearings (where one race can slide axially relative to the rollers within the bearing itself) or a ball bearing with a deliberately loose axial housing fit are common non-locating choices, allowing the outer ring to shift axially within the housing bore as the shaft grows thermally relative to the housing.
- Two locating bearings on a single shaft (both axially fixed relative to the housing) is generally avoided unless the arrangement is specifically designed with calculated preload and thermal growth accommodation in mind, since otherwise thermal expansion between the two fixed points would generate increasing, uncontrolled axial preload as temperature rises.

### Diagram — Locating and Non-Locating Bearing Arrangement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 240" font-family="sans-serif">
<text x="280" y="24" font-size="16" text-anchor="middle" font-weight="bold">Locating / Non-Locating Arrangement (svg_diagram)</text>
<line x1="80" y1="130" x2="480" y2="130" stroke="#333" stroke-width="10" />
<rect x="120" y="95" width="50" height="70" fill="#e67e22" fill-opacity="0.4" stroke="#e67e22" stroke-width="3" />
<rect x="390" y="100" width="50" height="60" fill="#2980b9" fill-opacity="0.4" stroke="#2980b9" stroke-width="3" />
<path d="M 100 95 L 100 165 M 190 95 L 190 165" stroke="#e67e22" stroke-width="2" />
<text x="145" y="190" font-size="12" fill="#e67e22" text-anchor="middle">Locating bearing</text>
<text x="145" y="205" font-size="10" text-anchor="middle">(axially fixed, carries thrust)</text>
<text x="415" y="190" font-size="12" fill="#2980b9" text-anchor="middle">Non-locating bearing</text>
<text x="415" y="205" font-size="10" text-anchor="middle">(outer ring free to slide axially)</text>
<line x1="390" y1="130" x2="360" y2="130" stroke="#2980b9" stroke-width="2" stroke-dasharray="3,3" />
<line x1="440" y1="130" x2="470" y2="130" stroke="#2980b9" stroke-width="2" stroke-dasharray="3,3" />
</svg>

### Bearing Preload

**Key Points**

- Preload is a deliberately applied internal axial (and resulting radial) load between paired or opposed bearings, eliminating internal clearance and typically inducing a small negative (interference) clearance, applied specifically to increase system stiffness, improve running accuracy, and reduce vibration/noise compared to a bearing operated with standard positive internal clearance.
- **Light preload**: Sufficient to eliminate clearance and provide modest stiffness improvement with minimal added friction/heat; common in general precision machinery.
- **Heavy preload**: Provides maximum stiffness and running accuracy at the cost of increased friction, heat generation, and reduced achievable speed; used in applications demanding very high positional accuracy and rigidity (e.g., precision machine tool spindles) where the tradeoff is justified.
- Preload is typically achieved either through **positional preload** (fixed axial spacing between paired bearings set by ground spacers, providing a preload that increases somewhat with thermal growth) or **constant-force (spring) preload** (a spring maintains relatively consistent preload force despite thermal growth or wear, common in high-speed spindle applications where positional preload's thermal sensitivity would be problematic).

### Preload Pair Arrangements

**Key Points**

- **Back-to-back (DB) arrangement**: The two bearings' effective load lines diverge outward from the bearing pair centerline, providing good resistance to moment (overturning) loads and relatively wide effective bearing spacing for a given physical bearing width, commonly used where shaft rigidity against tilting is important.
- **Face-to-face (DF) arrangement**: The two bearings' effective load lines converge inward, providing good self-alignment tolerance (some accommodation of angular misalignment between the shaft and housing bores) but generally less moment-load rigidity than a back-to-back arrangement of the same bearings.
- **Tandem (DT) arrangement**: Both bearings' load lines point the same direction, effectively doubling axial load capacity in one direction only (not providing bidirectional axial capacity or particular moment rigidity), used specifically where very high unidirectional thrust load capacity is needed.

### Diagram — Preload Pair Arrangements

```mermaid
flowchart LR
    subgraph BackToBack["Back-to-Back (DB)"]
        A1["◺"] --- A2["◹"]
    end
    subgraph FaceToFace["Face-to-Face (DF)"]
        B1["◹"] --- B2["◺"]
    end
    subgraph Tandem["Tandem (DT)"]
        C1["◺"] --- C2["◺"]
    end
```

### Effects of Incorrect Preload

**Key Points**

- **Insufficient preload (or excessive positive clearance)**: Reduced stiffness, increased vibration and positional inaccuracy under load, and in some designs, risk of skidding (rolling elements sliding rather than pure rolling) at light load or high acceleration, which can cause surface damage distinct from normal fatigue wear.
- **Excessive preload**: Elevated friction and heat generation, which in positional preload arrangements can compound further as thermal expansion increases preload beyond the original design intent, potentially leading to a runaway heat/preload cycle in severe cases; also reduces achievable maximum speed and can shorten fatigue life due to elevated internal stress even without any external applied load.
- [Inference] Preload-related heat generation is a commonly cited practical limit on high-speed spindle bearing preload selection; constant-force (spring) preload designs are often favored specifically to mitigate the thermal runaway risk inherent to positional preload at sustained high speed, though the appropriate preload strategy remains application- and speed-specific.

### Mounting Methods

**Key Points**

- **Direct (mechanical) press-fit mounting**: Bearing is pressed onto the shaft or into the housing using mechanical force (arbor press, hydraulic press), suitable for smaller bearings and lighter interference fits; force must be applied evenly and through the correct ring (never transmitted through the rolling elements) to avoid internal damage.
- **Heat mounting (induction or oven heating)**: The bearing (or, less commonly, the housing) is heated to expand it thermally, allowing installation over the shaft with minimal force before it cools and shrinks into the interference fit; commonly used for larger bearings or heavier interference fits where mechanical pressing force would be impractical or risk bearing damage.
- **Hydraulic (oil injection) mounting**: Pressurized oil injected between a tapered bearing bore (or adapter sleeve) and the shaft creates a thin oil film that allows the bearing to be moved into position with minimal force despite a substantial interference fit, commonly used for large bearings on tapered shaft seats or adapter sleeves in heavy industrial equipment.
- Mounting force or heating method must always act on the ring being fitted (never transmitted through the rolling elements to the opposite ring), since forcing assembly load through the rolling elements can cause brinelling (permanent indentation) damage to the raceways even before the bearing enters service.

### Selection and Verification Workflow

```mermaid
flowchart TD
    A[Determine rotating vs<br/>stationary load direction<br/>for each ring] --> B[Select fit class<br/>from manufacturer tables]
    B --> C[Determine locating vs<br/>non-locating bearing<br/>positions on shaft]
    C --> D{Precision/stiffness<br/>requirement high?}
    D -- Yes --> E[Select preload arrangement<br/>and magnitude]
    D -- No --> F[Standard internal<br/>clearance, no preload]
    E --> G[Select positional or<br/>constant-force preload method]
    F --> H[Select appropriate<br/>mounting method]
    G --> H
    H --> I[Verify mounting force<br/>applied through correct ring]
```

### Example — Fit and Arrangement Selection

A centrifugal pump shaft rotates continuously with a constant-direction radial load (from fluid pressure and impeller forces) and moderate axial thrust; the pump uses two deep-groove ball bearings.

1. Since the shaft rotates while the radial load direction remains fixed in space (typical of a pump), the inner ring experiences a rotating load relative to load direction and requires an interference (press) fit on the shaft; the outer ring, experiencing a stationary load relative to load direction, can use a looser fit in the housing per standard fit-selection tables.
2. One bearing (typically nearest the impeller/thrust-generating end) is designated the locating bearing, axially clamped on both rings to carry the moderate axial thrust; the other is mounted as a non-locating bearing with axial clearance in the housing bore to accommodate shaft thermal growth.
3. Given this is general industrial pump duty rather than precision machine tool service, standard internal clearance (no deliberate preload) is selected, avoiding the added friction/heat of a preloaded arrangement that this application does not require.
4. Bearings are mounted via mechanical press (smaller pump size) with pressing force applied to the inner ring during shaft installation and to the outer ring during housing installation, per standard practice to avoid rolling-element brinelling.

### Conclusion

Bearing mounting and preload determine whether a selected bearing actually achieves its rated performance and calculated life in service: correct fit selection prevents fretting and ring creep, correct locating/non-locating arrangement accommodates thermal growth without inducing unintended axial loading, and deliberate preload, where warranted, trades increased friction and heat for improved stiffness and running accuracy. Mounting method (press, heat, or hydraulic) must always apply force through the correct ring to avoid rolling-element damage, making mounting practice as critical to bearing longevity as the initial bearing type and size selection covered under Rolling Element Bearings: Ball and Roller Types and Bearing Load Ratings and Life Calculations.

**Related Topics**

- Rolling Element Bearings: Ball and Roller Types
- Bearing Load Ratings and Life Calculations
- Bearing Lubrication Methods
- Bearing Failure Analysis and Diagnosis
- Shaft Alignment Methods (Dial Indicator and Laser)
- Plain and Sleeve Bearings