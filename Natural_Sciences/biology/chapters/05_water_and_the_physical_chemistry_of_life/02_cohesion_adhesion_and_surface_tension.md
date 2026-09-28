## Cohesion, Adhesion, and Surface Tension

### Overview

Cohesion, adhesion, and surface tension are emergent physical properties of water arising directly from its capacity for extensive hydrogen bonding. These properties are not merely abstract physical chemistry concepts — they underlie critical biological processes, from water transport in plants to the ability of small organisms to interact with water surfaces.

### Cohesion

**Cohesion** refers to the attractive force between molecules of the same substance. In water, cohesion results from hydrogen bonds forming between neighboring water molecules, which continuously form, break, and reform, creating a dynamic but persistent network of intermolecular attraction.

**Key Points**

- Cohesion gives water unusually high tensile strength for a liquid — the ability to resist being pulled apart under tension
- This tensile strength is essential for water's ability to be pulled upward through narrow conduits without the water column breaking
- Cohesion also contributes to water's tendency to form spherical droplets, since a sphere minimizes surface area relative to volume, reducing the number of "exposed" hydrogen bonding sites at the surface

### Adhesion

**Adhesion** refers to the attractive force between water molecules and other, different polar or charged surfaces. Water adheres to any surface capable of forming hydrogen bonds or ionic/dipole interactions with it, such as glass, cellulose in plant cell walls, or other polar molecules.

**Key Points**

- Adhesion allows water to "cling" to surfaces, which is essential when water must move against gravity through narrow tubes
- The relative strength of cohesive versus adhesive forces determines whether a liquid wets a surface (adhesion dominant, producing a concave meniscus) or beads up (cohesion dominant)

### Capillary Action

**Capillary action** is the net movement of water through narrow spaces (such as thin tubes, soil particles, or plant vascular tissue) resulting from the combined effects of cohesion and adhesion, without requiring external energy input.

$$h = \frac{2\gamma \cos\theta}{\rho g r}$$

where $h$ is the height of capillary rise, $\gamma$ is surface tension, $\theta$ is the contact angle, $\rho$ is fluid density, $g$ is gravitational acceleration, and $r$ is the radius of the tube.

**Key Points**

- Adhesion causes water to cling to the walls of a narrow tube, while cohesion pulls trailing water molecules along, allowing the liquid column to rise
- Capillary rise increases as tube radius decreases, since the surface area-to-volume ratio inside the tube is greater relative to the volume of water being pulled

### The Cohesion-Tension Mechanism in Plants

Capillary action alone cannot account for water transport to the tops of tall trees (which can exceed 100 meters), so plants rely on a broader process called the **cohesion-tension mechanism**, which combines cohesion, adhesion, and the physical process of transpiration.

**Key Points**

- Water evaporates from mesophyll cells in leaves during **transpiration**, creating negative pressure (tension) that pulls water upward through the xylem
- Cohesion between water molecules allows this tension to be transmitted as a continuous pull down the length of the water column, from leaves to roots
- Adhesion between water molecules and the walls of xylem vessels (composed largely of cellulose) helps counteract the force of gravity and prevents the water column from sliding back down
- This entire process requires no metabolic energy expenditure by the plant; the driving force originates from the evaporative pull at the leaf surface

```mermaid
flowchart TD
    A[Transpiration: water evaporates from leaf mesophyll] --> B[Creates negative pressure/tension at leaf surface]
    B --> C[Tension transmitted down water column via cohesion]
    C --> D[Adhesion of water to xylem walls resists gravitational pull-back]
    D --> E[Water pulled upward from roots through xylem]
    E --> F[Continuous water column maintained root to leaf]
```

### Surface Tension

**Surface tension** is the elastic-like force at the surface of a liquid caused by the cohesive attraction of surface molecules toward the bulk liquid beneath them, since surface molecules lack neighboring water molecules on one side to hydrogen-bond with.

**Key Points**

- Surface tension causes water to behave as though covered by a thin, resistant film, minimizing surface area
- Water has one of the highest surface tension values among common liquids, a direct consequence of extensive hydrogen bonding
- Surface tension can be disrupted by surfactants (surface-active agents) that reduce the cohesive forces at the water surface, such as soaps and detergents, or biologically, pulmonary surfactant in lung alveoli

**Example**

Water striders (family Gerridae) exploit surface tension to walk on the surface of ponds and streams. Their legs are coated with hydrophobic, water-repellent hairs that distribute their body weight across the water surface without breaking through the hydrogen-bonded surface layer, and their weight creates only a slight dimple rather than penetrating the surface.

### Diagram: Cohesion-Tension Mechanism in Xylem Transport

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 340">
<text x="250" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Cohesion-Tension in Xylem (svg_diagram)</text>
<rect x="220" y="280" width="60" height="40" fill="#8d6e63" />
<text x="250" y="305" font-size="11" text-anchor="middle" fill="white" font-family="sans-serif">Roots</text>
<rect x="230" y="60" width="40" height="220" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="205" y="170" font-size="11" text-anchor="middle" font-family="sans-serif" transform="rotate(-90 205,170)">Xylem vessel</text>
<circle cx="250" cy="90" r="6" fill="#1565c0" />
<circle cx="250" cy="130" r="6" fill="#1565c0" />
<circle cx="250" cy="170" r="6" fill="#1565c0" />
<circle cx="250" cy="210" r="6" fill="#1565c0" />
<circle cx="250" cy="250" r="6" fill="#1565c0" />
<line x1="250" y1="84" x2="250" y2="124" stroke="#1565c0" stroke-width="1.5" />
<line x1="250" y1="124" x2="250" y2="164" stroke="#1565c0" stroke-width="1.5" />
<line x1="250" y1="164" x2="250" y2="204" stroke="#1565c0" stroke-width="1.5" />
<line x1="250" y1="204" x2="250" y2="244" stroke="#1565c0" stroke-width="1.5" />
<text x="330" y="170" font-size="10" font-family="sans-serif" fill="#1565c0">Cohesion (H-bonds)</text>
<ellipse cx="150" cy="50" rx="60" ry="30" fill="#a5d6a7" stroke="#2e7d32" stroke-width="2" />
<text x="150" y="55" font-size="11" text-anchor="middle" font-family="sans-serif">Leaf (transpiration)</text>
<line x1="200" y1="50" x2="230" y2="70" stroke="#333" stroke-width="2" marker-end="url(#arrow3)" />
<line x1="250" y1="280" x2="250" y2="60" stroke="none" />

<text x="330" y="290" font-size="10" font-family="sans-serif">Tension pulls water upward</text>

<line x1="290" y1="270" x2="290" y2="90" stroke="`#c62828`" stroke-width="2" stroke-dasharray="5,5" marker-end="url(#arrow3)" />

</svg>

### Comparative Summary

| Property | Cause | Biological Example |
| --- | --- | --- |
| Cohesion | Water-water hydrogen bonding | Maintains continuous water column in xylem |
| Adhesion | Water-surface (polar) interactions | Water clinging to xylem cell walls |
| Surface tension | Cohesion at the air-water interface | Water striders walking on water |
| Capillary action | Combined cohesion + adhesion | Water rising in narrow soil pores and plant vessels |

### Common Misconceptions

- **Misconception**: Capillary action alone explains water transport to the tops of tall trees. **Reality**: Capillary action contributes only a modest height of rise in narrow xylem vessels; the dominant driving force for long-distance transport is transpirational pull (the cohesion-tension mechanism), not capillarity alone. [Inference — this is the standard mechanistic consensus, though the precise quantitative contribution of capillary rise versus tension varies by plant anatomy and vessel diameter]
- **Misconception**: Surface tension and cohesion are unrelated phenomena. **Reality**: Surface tension is a direct manifestation of cohesive forces specifically occurring at the liquid-air interface.
- **Misconception**: Water striders float due to buoyancy alone. **Reality**: Their support comes primarily from surface tension combined with hydrophobic leg structures, not simple buoyant displacement.

**Related Topics**

- Polarity and Hydrogen Bonding
- Xylem and Phloem Structure and Function
- Transpiration and Stomatal Regulation
- Water Potential in Plants
- Properties of Water: Specific Heat and Heat of Vaporization
- Plant Vascular Tissue Anatomy