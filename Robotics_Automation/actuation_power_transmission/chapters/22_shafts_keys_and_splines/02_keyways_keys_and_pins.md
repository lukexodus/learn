## Keyways, Keys, and Pins


### Overview

Keyways, keys, and pins are the most common mechanical elements used to transmit torque between a shaft and a mounted hub (gear, pulley, sprocket, coupling, or similar component) while allowing straightforward assembly and disassembly, in contrast to a permanent shrink-fit or welded connection. These elements sit at the shaft-hub interface discussed as a torque-transfer mechanism under Rigid Couplings and elsewhere throughout this material, and their sizing follows directly from the shaft stress analysis principles introduced under Shaft Design and Stress Analysis.

### Key Types and Configurations

**Key Points**

- **Square key**: A key with equal width and height, seated in matching rectangular keyways machined into both the shaft and hub bore; the most common general-purpose key type for small-to-moderate diameter shafts, sized per standard proportion tables (key width typically a fraction of shaft diameter per applicable standard).
- **Rectangular (flat) key**: Similar to a square key but with width greater than height, used on larger shaft diameters where a full square key section would remove excessive shaft material relative to the required torque capacity, or where a lower profile is needed.
- **Gib-head key**: A square or rectangular key with a tapered head, enabling removal by driving a wedge/puller against the protruding head without needing access to the far end of the key; useful where the hub cannot be easily slid off axially for key removal.
- **Woodruff key**: A semicircular (half-moon) key seated in a matching semicircular keyway pocket in the shaft, self-aligning and self-seating during assembly; commonly used on tapered shaft ends and smaller-diameter shafts, though generally limited to lower torque capacity than an equivalent-length square/rectangular key due to reduced shear area.
- **Tangent (Kennedy) key**: A pair of tapered keys driven in from opposite sides at roughly right angles to each other, historically used for very heavy-duty, high-shock torque transmission applications, though largely superseded by other methods (splines, interference fits) in most modern designs.

### Diagram — Common Key Types

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 260" font-family="sans-serif">
<text x="310" y="24" font-size="16" text-anchor="middle" font-weight="bold">Key Type Cross-Sections (svg_diagram)</text>

<text x="100" y="55" font-size="12" text-anchor="middle" font-weight="bold">Square Key</text>

<circle cx="100" cy="140" r="60" fill="none" stroke="#333" stroke-width="2" />

<rect x="85" y="80" width="30" height="30" fill="`#e67e22`" fill-opacity="0.5" stroke="`#e67e22`" stroke-width="2" />

<text x="260" y="55" font-size="12" text-anchor="middle" font-weight="bold">Rectangular Key</text>

<circle cx="260" cy="140" r="60" fill="none" stroke="#333" stroke-width="2" />

<rect x="235" y="85" width="50" height="20" fill="`#e67e22`" fill-opacity="0.5" stroke="`#e67e22`" stroke-width="2" />

<text x="420" y="55" font-size="12" text-anchor="middle" font-weight="bold">Woodruff Key</text>

<circle cx="420" cy="140" r="60" fill="none" stroke="#333" stroke-width="2" />

<path d="M 395 100 A 25 25 0 0 1 445 100 L 445 108 A 25 25 0 0 1 395 108 Z" fill="`#e67e22`" fill-opacity="0.5" stroke="`#e67e22`" stroke-width="2" />

<text x="560" y="55" font-size="12" text-anchor="middle" font-weight="bold">Gib-Head Key</text>

<circle cx="560" cy="140" r="55" fill="none" stroke="#333" stroke-width="2" />

<rect x="545" y="90" width="30" height="25" fill="`#e67e22`" fill-opacity="0.5" stroke="`#e67e22`" stroke-width="2" />

<path d="M 540 90 L 545 90 L 545 115 L 540 118 Z" fill="`#e67e22`" fill-opacity="0.5" stroke="`#e67e22`" stroke-width="2" />

</svg>

### Key Sizing and Stress Analysis

Keys are checked against two primary failure modes: shear failure along the key's length at the shaft-hub interface plane, and compressive (bearing/crushing) failure at the key-keyway contact faces.

Shear stress on the key:

$$\tau = \frac{F}{w \times L} = \frac{2T}{d \times w \times L}$$

Compressive (bearing) stress on the key:

$$\sigma_c = \frac{F}{(h/2) \times L} = \frac{4T}{d \times h \times L}$$

Where $T$ is transmitted torque, $d$ is shaft diameter, $w$ is key width, $h$ is key height, and $L$ is key length (the force $F = 2T/d$ is the tangential force at the shaft surface transmitted through the key).

**Key Points**

- Key length is typically the variable solved for once standard key width/height (from proportion tables based on shaft diameter) and material allowable stresses are established, since width and height are usually standardized while length can be adjusted for the specific torque requirement.
- Compressive (bearing) stress at the key faces is frequently the governing (more restrictive) failure mode rather than shear, particularly for keys made from the same material as the shaft/hub, since typical key proportions and material allowable stress values often make the bearing check the limiting constraint — though this should be verified for the specific materials and proportions in use rather than assumed universally.
- A design safety factor is applied to both shear and compressive stress checks, with the required key length taken as the larger (more conservative) result from the two independent calculations.

### Pin Types and Applications

**Key Points**

- **Straight (dowel) pin**: A precision-ground cylindrical pin pressed into a reamed hole spanning the shaft and hub; used primarily for precise positional location between mating parts rather than as a primary torque-transmission element, though it can carry light-to-moderate torque via shear.
- **Taper pin**: A slightly conical pin driven into a matching tapered reamed hole, providing a very tight, self-locking fit resistant to loosening from vibration; commonly used for light-duty torque transmission or positional locating where a straight pin's fit might loosen over time.
- **Roll (spring) pin**: A hollow, split cylindrical pin that compresses slightly for insertion into a slightly undersized hole, then springs outward to grip the hole walls; tolerant of some hole-size variation and easy to install/remove, commonly used for lighter-duty retention and light torque applications.
- **Shear pin**: A pin specifically sized and often made from a deliberately weaker material to fail (shear) at a predetermined torque or load, serving as a sacrificial overload-protection element — this application is discussed further under Overload Protection Devices (Shear Pins, Slip Clutches), where shear pin sizing for that specific protective function is addressed in detail.

### Pin Shear Stress Calculation

For a pin in single shear transmitting torque through a shaft-hub connection at radius $r$ (typically the shaft's outer radius):

$$\tau = \frac{F}{A_{pin}} = \frac{T/r}{\pi d_{pin}^2/4}$$

Where $d_{pin}$ is the pin diameter and $A_{pin}$ is the pin's cross-sectional area.

**Key Points**

- A pin passing fully through the shaft diameter (engaging the hub on both sides) is typically analyzed as being in double shear (two shear planes, one on each side of the shaft), roughly doubling the effective shear-resisting area compared to a single-shear analysis, and correspondingly reducing calculated shear stress for the same transmitted torque.
- Pin hole location (drilled through the shaft) introduces a stress concentration and removes cross-sectional material at that location, meaning the shaft itself must also be checked for adequacy at the pin hole location, not just the pin.

### Comparison — Key vs. Pin vs. Spline Selection Factors

| Attribute | Keyed Connection | Pinned Connection | Spline (for reference) |
| --- | --- | --- | --- |
| Torque capacity | Moderate-high | Low-moderate | High |
| Ease of assembly/disassembly | Good | Good (straight/roll pin); moderate (taper) | Moderate (precision fit) |
| Positional accuracy | Moderate | High (dowel/taper pin) | High (self-centering) |
| Backlash | Some (clearance fit typical) | Low (tight fit types) | Low (properly fitted) |
| Manufacturing cost | Low | Low | Higher |
| Stress concentration on shaft | Moderate (keyway) | Higher (hole, especially through-hole) | Lower (distributed spline teeth) |

[Inference] These are general comparative characterizations widely used in mechanical design education and practice; specific application requirements and detailed stress analysis for the actual geometry involved should govern final selection rather than the table alone.

### Stress Concentration at Keyways

**Key Points**

- A keyway is a discontinuity in the shaft's circular cross-section and, consistent with the fatigue principles discussed under Shaft Design and Stress Analysis, introduces a stress concentration factor that must be applied when checking the shaft's fatigue adequacy at that location — sled-runner (end-milled) keyways generally produce a somewhat different (and often more favorable) stress concentration profile than profile (full end-milled with sharp internal corners) keyways, depending on the specific geometry.
- Generous fillet radii at the keyway's internal corners, where practical within standard keyway proportions, help reduce local stress concentration and improve fatigue resistance compared to a keyway machined with sharp internal corners.
- Keyway stress concentration is a primary reason splines (distributing torque transfer around the shaft's full circumference rather than concentrating it at one keyway feature) are preferred for very high-torque or high-fatigue-cycle applications, a topic addressed further in dedicated spline design coverage.

### Selection Workflow

```mermaid
flowchart TD
    A[Define torque, shaft diameter,<br/>and duty requirements] --> B{Primary function}
    B -- Torque transmission --> C{High torque or<br/>high fatigue cycling?}
    C -- Yes --> D[Consider spline instead<br/>of single keyway]
    C -- No --> E[Square/rectangular key<br/>sized per standard proportions]
    B -- Precise positional<br/>location --> F[Dowel or taper pin]
    B -- Deliberate overload<br/>protection --> G[Shear pin,<br/>see Overload Protection Devices]
    E --> H[Calculate required<br/>key length: shear and<br/>bearing stress checks]
    H --> I[Verify shaft fatigue<br/>adequacy at keyway<br/>with stress concentration]
    D --> I
    F --> J[Verify pin shear<br/>and shaft hole adequacy]
    G --> J
```

### Example — Key Length Calculation

A shaft with $d = 40\ \text{mm}$ transmits $T = 300\ \text{N·m}$ through a square key with standard proportions $w = h = 12\ \text{mm}$ (per typical shaft-diameter-based key sizing tables), key and shaft material allowable shear stress $\tau_{allow} = 40\ \text{MPa}$, allowable bearing stress $\sigma_{c,allow} = 80\ \text{MPa}$, design safety factor $n = 2$.

1. Tangential force: $F = 2T/d = 2 \times 300 / 0.040 = 15{,}000\ \text{N}$.
2. Required length from shear: $L_{shear} = \dfrac{n \times F}{w \times \tau_{allow}} = \dfrac{2 \times 15{,}000}{0.012 \times 40 \times 10^6} \approx 0.0625\ \text{m} = 62.5\ \text{mm}$.
3. Required length from bearing: $L_{bearing} = \dfrac{n \times F}{(h/2) \times \sigma_{c,allow}} = \dfrac{2 \times 15{,}000}{0.006 \times 80 \times 10^6} \approx 0.0625\ \text{m} = 62.5\ \text{mm}$.
4. In this case both checks converge closely; the governing (larger) required length is used, rounded up to a practical standard key length (e.g., 65 mm), and checked for fit within the hub's axial engagement length.

### Conclusion

Keys and pins provide economical, easily serviceable torque transmission and/or positional location between a shaft and mounted hub, with key sizing governed by independent shear and bearing (compressive) stress checks at the key-keyway interface, and pin sizing governed by shear stress across the pin's cross-section, often analyzed in double shear for through-shaft pin configurations. Because keyways and pin holes both introduce stress concentration into the shaft itself, their fatigue impact on the shaft — following the principles established under Shaft Design and Stress Analysis — must be verified alongside the key or pin's own strength check, particularly for high-torque or high-cycle applications where splines may become the more appropriate alternative.

**Related Topics**

- Shaft Design and Stress Analysis
- Keyway and Spline Design for Torque Transmission
- Overload Protection Devices (Shear Pins, Slip Clutches)
- Rigid Couplings
- Rolling Element Bearings: Ball and Roller Types
- Bearing Mounting and Preload