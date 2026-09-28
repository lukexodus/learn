## Balancing Machines and Equipment


### Overview

Balancing machines are specialized workshop equipment used to detect and quantify rotor unbalance under controlled conditions, distinct from field balancing performed in situ. A balancing machine spins the rotor on its own supports (or on machine-provided bearings), measures the resulting force or vibration at defined measuring planes, and reports the magnitude and angular position of the unbalance so that correction (mass addition or removal) can be performed. Balancing machines are broadly classified by their operating principle into **gravitational** (static) and **centrifugal** (dynamic) types, with the latter further divided into **soft-bearing** and **hard-bearing** machines.

### Classification of Balancing Machines

**Key Points**

- **Gravitational (static) balancing machines**: Rely on gravity alone to reveal static unbalance. The rotor is placed on horizontal knife-edges or rollers and allowed to settle; the heavy point rotates to the bottom under gravity, revealing the angular location of the unbalance without any rotation of the machine itself.
- **Centrifugal (dynamic) balancing machines**: Spin the rotor at a controlled speed and measure the resulting centrifugal force/vibration through instrumented bearing supports, capable of detecting both static and couple (dynamic) unbalance simultaneously.
- Centrifugal machines are further split by how the supporting bearings are designed:
  - **Soft-bearing machines**: The rotor's supports are mounted on relatively flexible springs, so that the *natural frequency* of the support system is well below the rotor's running speed. The rotor's unbalance causes the supports themselves to vibrate/orbit, and this support motion (not force) is measured directly, then converted to unbalance via calibration.
  - **Hard-bearing machines**: The supports are comparatively rigid (natural frequency well above running speed), so the supports barely move; instead, load cells or force transducers directly measure the centrifugal *force* transmitted to the bearings, which is then computed into unbalance mass-radius terms.

### Static (Gravitational) Balancing Setup

**Key Points**

- Two knife-edges (or a pair of parallel, low-friction rollers/rails) are leveled and spaced to support the rotor's shaft journals.
- The rotor is placed on the knife-edges and released; if unbalanced, it rotates until the heavy point settles at the bottom (lowest potential energy position).
- A trial mass is added at the top (diametrically opposite the heavy point) and adjusted in magnitude until the rotor exhibits no preferential resting position — i.e., it remains at rest at any angular orientation.
- This method only detects and corrects **static unbalance** — a single resultant force with no associated couple — and is only meaningful for relatively short, disc-like rotors where couple unbalance is negligible; it cannot separate or correct a pure couple unbalance, which produces no net gravitational settling tendency.

### Dynamic (Centrifugal) Balancing Machine Components

**Key Points**

- **Drive system**: A motor (often via belt or direct coupling) spins the rotor at a controlled test speed, typically well below the rotor's actual service speed for safety, but sufficient to generate measurable centrifugal effects.
- **Support pedestals/bearings**: Two adjustable pedestals hold the rotor's journals; in soft-bearing machines these ride on calibrated springs, while in hard-bearing machines they are mounted on rigid, force-sensing load cells.
- **Transducers**: Displacement/velocity pickups (soft-bearing) or piezoelectric force sensors (hard-bearing) convert the mechanical vibration or force into an electrical signal.
- **Phase reference (once-per-revolution) sensor**: An optical or magnetic pickup referencing a mark on the shaft, used to determine the angular position of the unbalance relative to a fixed datum.
- **Signal processing/readout unit**: Filters the transducer signal to isolate the running-speed (1×) component, computes amplitude and phase, and — using pre-established calibration factors — displays the equivalent unbalance (in units such as g·mm or oz·in) and its angular position directly, often separately for each of the two correction planes.

### Soft-Bearing vs. Hard-Bearing: Comparison

| Aspect | Soft-Bearing Machine | Hard-Bearing Machine |
| --- | --- | --- |
| Support stiffness | Low (flexible springs) | High (rigid, load-cell mounted) |
| Quantity measured | Support displacement/velocity | Force directly |
| Calibration | Must be recalibrated for each rotor configuration (mass, speed, support span) | Largely independent of rotor mass once calibrated for the machine geometry, allowing broader applicability without per-job recalibration |
| Typical use | Long production runs of a single rotor type where recalibration cost is amortized | Varied rotor types in general-purpose or job-shop balancing work |
| Relative response speed | Requires running near/at the support's resonance for sensitivity, can be slower to stabilize | Reads force directly without depending on a resonance condition, often faster per cycle |

### Two-Plane Measurement in Dynamic Machines

**Key Points**

- Most production dynamic balancing machines measure unbalance simultaneously at **two correction planes** (left and right), directly implementing the multi-plane balancing equations for force and couple.
- Internal circuitry (or software) performs the **plane separation** calculation, which mathematically decouples the influence that unbalance in one plane has on the reading at the other bearing, so that the operator is presented with two independent unbalance readings — one for each correction plane — rather than raw, cross-coupled bearing vibration.
- The rotor typically undergoes a short calibration run (sometimes with a known calibration/trial mass, similar in principle to field balancing's influence coefficient calibration) so that the machine's internal computation correctly reflects that specific rotor's geometry (bearing span, correction plane locations, rotor mass distribution).

### Balancing Machine Setup (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320">
<text x="130" y="20" font-size="15" font-weight="bold">Dynamic Balancing Machine Layout (svg_diagram)</text>

<ellipse cx="300" cy="150" rx="150" ry="20" fill="none" stroke="black" stroke-width="2" />
<text x="270" y="145" font-size="12">Rotor</text>

<rect x="130" y="170" width="40" height="60" fill="#ddd" stroke="black" stroke-width="1.5" />
<text x="110" y="250" font-size="10">Left Pedestal</text>
<rect x="140" y="230" width="20" height="15" fill="#1f77b4" />
<text x="105" y="260" font-size="9" fill="#1f77b4">Sensor / Load cell</text>

<rect x="430" y="170" width="40" height="60" fill="#ddd" stroke="black" stroke-width="1.5" />
<text x="415" y="250" font-size="10">Right Pedestal</text>
<rect x="440" y="230" width="20" height="15" fill="#1f77b4" />
<text x="405" y="260" font-size="9" fill="#1f77b4">Sensor / Load cell</text>

<rect x="50" y="140" width="50" height="35" fill="#ff7f0e" stroke="black" stroke-width="1" />
<text x="45" y="185" font-size="9">Drive Motor</text>
<line x1="100" y1="157" x2="150" y2="157" stroke="black" stroke-width="2" />

<circle cx="300" cy="100" r="8" fill="#2ca02c" />
<line x1="300" y1="108" x2="300" y2="130" stroke="#2ca02c" stroke-width="1.5" />
<text x="310" y="95" font-size="9" fill="#2ca02c">Phase reference pickup</text>

<rect x="500" y="60" width="80" height="50" fill="#fff" stroke="black" stroke-width="1.5" />
<text x="510" y="80" font-size="9">Readout /</text>
<text x="510" y="92" font-size="9">Display Unit</text>
<line x1="460" y1="237" x2="500" y2="85" stroke="#999" stroke-width="1" stroke-dasharray="3,2" />
</svg>

### Balancing Machine Operation Flow

```mermaid
flowchart TD
    A[Mount rotor on machine pedestals] --> B{Static or dynamic machine?}
    B -->|Static| C[Allow rotor to settle under gravity on knife edges]
    C --> D[Heavy point rotates to bottom]
    D --> E[Add trial mass at top, adjust until rotor rests at any angle]
    B -->|Dynamic| F[Spin rotor at controlled test speed]
    F --> G{Soft-bearing or hard-bearing?}
    G -->|Soft-bearing| H[Measure support displacement/velocity near resonance]
    G -->|Hard-bearing| I[Measure force directly via load cells]
    H --> J[Signal processor isolates 1x rpm component, computes amplitude and phase]
    I --> J
    J --> K[Plane separation calculation for two-plane readout]
    K --> L[Display unbalance magnitude and angle for each correction plane]
    L --> M[Apply correction mass or remove material at indicated position]
    M --> N[Re-run to verify residual unbalance within tolerance]
```

### Practical Considerations

- **[Inference]** Hard-bearing machines have become the more common general-purpose choice in modern balancing shops because their force-based measurement avoids the need to recalibrate for every new rotor mass and geometry, whereas soft-bearing machines remain economically attractive for high-volume, single-part production lines where the calibration effort is a one-time cost.
- Balancing machines report unbalance relative to specified **correction planes** chosen by the operator (which may differ from the machine's fixed measuring-transducer planes), requiring a plane-transfer calculation similar in principle to the couple-balancing equations used in multi-plane analytical balancing.
- Correction is typically performed by one of: adding balancing weights (bolted, welded, or clipped), removing material (drilling, grinding), or repositioning existing balance-correction weights (e.g., adjustable balance rings), with the method chosen depending on rotor design and accessibility.
- **[Unverified]** Specific tolerance/acceptance criteria for a finished balanced rotor depend on the applicable balance quality grade (e.g., ISO 21940 G-number classifications) and the rotor's service speed, and should be confirmed against the governing standard rather than a fixed rule of thumb.
- Machine test speed does not need to match the rotor's actual service speed for balancing purposes, since unbalance (as a mass-radius product) is a physical/geometric property of the rotor independent of speed, though speed selection still matters for measurement sensitivity and machine safety limits.

### Next Steps

- Balancing of masses in different planes (theoretical basis for two-plane machine readout)
- Field balancing techniques (in-situ alternative when the rotor cannot be moved to a machine)
- Static vs. dynamic unbalance distinctions
- Balance quality grades and acceptance standards (ISO 21940)
- Correction techniques: mass addition vs. material removal methods