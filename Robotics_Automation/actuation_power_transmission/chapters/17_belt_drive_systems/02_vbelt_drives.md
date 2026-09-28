## V-Belt Drives

### Overview

V-belt drives use a belt with a trapezoidal (wedge-shaped) cross-section running in a matching V-shaped groove machined into the pulley (commonly called a sheave when used with V-belts). The wedging action created as the belt is pulled into the tapered groove under tension substantially increases the effective friction grip compared to a flat belt running on a flat pulley face, allowing V-belt drives to transmit higher torque per unit belt width and operate reliably at somewhat lower belt tensions than an equivalent flat belt drive, as introduced under flat belt drives.

### Wedging Action and Effective Friction

#### Principle

As a V-belt is pulled into its mating sheave groove under tension, the wedge-shaped cross-section is compressed against the angled groove walls, generating a normal force greater than would result from an equivalent flat-belt/flat-pulley contact at the same belt tension.

$$\frac{F_1}{F_2} \leq e^{\mu \theta / \sin(\beta/2)}$$

Where $\mu$ is the coefficient of friction between belt and sheave, $\theta$ is the angle of wrap, and $\beta$ is the groove (belt) angle. This is the V-belt equivalent of the flat belt capstan equation, modified by the $\sin(\beta/2)$ term reflecting the wedging effect.

**Key Points**

- Because $\sin(\beta/2)$ is less than 1 for any groove angle less than 180° (i.e., for any actual V-groove), the effective friction term $\mu/\sin(\beta/2)$ is always greater than the plain coefficient of friction $\mu$ alone, which is the mathematical expression of the wedging effect increasing the maximum transmissible tension ratio compared to a flat belt at the same actual coefficient of friction and wrap angle.
- A smaller groove angle increases the wedging effect (and thus torque capacity for a given tension), but standard groove angles are established by industry convention and belt cross-section standards rather than freely selected, since the groove angle must match the belt's designed cross-sectional wedge angle for proper seating and to avoid excessive belt-to-groove-wall contact pressure or the belt riding too high/low in the groove.
- This increased effective friction is the primary reason V-belts achieve substantially higher torque capacity per unit belt width than flat belts, at the cost of somewhat higher internal bending/flexing losses as the belt's thicker cross-section bends around the sheave.

### Diagram: V-Belt Cross-Section and Wedging Action in Sheave Groove (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<title>V-Belt Wedging Action in a Sheave Groove (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" />
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">V-Belt Wedging in Sheave Groove (svg_diagram)</text>

<path d="M200,80 L440,80 L400,260 L360,260 L340,160 L300,160 L280,260 L240,260 Z" fill="#e8e8e8" stroke="#000" stroke-width="2" />
<text x="440" y="100" font-size="11" font-family="Arial">Sheave (pulley) with groove</text>

<path d="M300,160 L340,160 L360,260 L280,260 Z" fill="#eef4ff" stroke="#1a56db" stroke-width="2.5" />
<text x="200" y="290" font-size="11" fill="#1a56db" font-family="Arial">V-Belt (trapezoidal cross-section)</text>

<line x1="290" y1="200" x2="320" y2="190" stroke="#d64545" stroke-width="2" marker-end="url(#arrow5)" />
<line x1="350" y1="200" x2="320" y2="190" stroke="#d64545" stroke-width="2" marker-end="url(#arrow5)" />
<text x="360" y="180" font-size="10" fill="#d64545" font-family="Arial">Normal forces from wedging</text>
<path d="M300,160 L320,120 L340,160" fill="none" stroke="#2f9e44" stroke-width="1.5" />
<text x="330" y="115" font-size="11" fill="#2f9e44" font-family="Arial">Groove angle β</text>
</svg>

### V-Belt Cross-Section Standards

#### Classical (Conventional) Cross-Sections

| Section | Relative Size | Typical Application |
| --- | --- | --- |
| A | Smallest of the classical sections | Light-duty drives, small motors |
| B | Larger than A | General industrial light-to-moderate duty |
| C | Larger than B | Moderate-to-heavy industrial duty |
| D | Larger than C | Heavy-duty industrial applications |
| E | Largest classical section | Very heavy-duty, high-power applications |

#### Narrow (Wedge) Cross-Sections

| Section | Characteristics |
| --- | --- |
| 3V, 5V, 8V (or equivalent metric SPZ/SPA/SPB/SPC designations, depending on standard) | Narrower, deeper profile than classical sections, providing higher power transmission capacity for a given belt cross-sectional area/width, allowing more compact drive designs |

**Key Points**

- Narrow (wedge) section belts generally transmit more power per unit of belt cross-sectional area than classical sections, allowing for a more compact drive (fewer or narrower belts, smaller sheaves) for a given power requirement, which is a common reason narrow-section belts are specified in space-constrained or newer drive designs.
- [Inference] The specific cross-section designation system in use (classical A-E, narrow 3V/5V/8V, or metric SPZ/SPA/SPB/SPC equivalents) varies by region, industry convention, and specific standard referenced (such as RMA/MPTA in North America or ISO/DIN in metric-standard regions), so the applicable designation and sizing tables should be confirmed against the specific standard used for a given project rather than assumed universal.

### Multi-Belt (Banded) Drive Configurations

For higher power transmission than a single V-belt can reliably provide, multiple V-belts are run in parallel on matching multi-groove sheaves.

**Key Points**

- When multiple V-belts are used in a set, matched-length belt sets (belts manufactured and selected to have closely matched effective length) are standard practice, since mismatched belt lengths in a multi-belt set cause uneven load sharing, with the shorter (tighter) belts carrying a disproportionate share of the load and wearing prematurely while looser belts contribute little to power transmission.
- Banded (joined) V-belts, where multiple individual V-belt strands are permanently joined along a common backing, are used in some applications specifically to reduce belt whip/vibration and eliminate the need for matched-length individual belt sets, at the cost of reduced ability to replace a single failed strand independently.
- Standard maintenance practice for multi-belt drives includes replacing the entire matched set together rather than replacing only a single worn or damaged belt, since introducing one new belt alongside older, stretched belts in the same set reintroduces the length-mismatch load-sharing problem.

### V-Belt Types by Construction

| Type | Description |
| --- | --- |
| Wrapped (raw-edge covered) belt | Traditional construction with a fabric cover wrapping the rubber/cord body, providing a defined friction surface and protecting internal cords |
| Raw-edge (uncovered) belt | Fabric cover omitted from the sidewalls, exposing the rubber compound directly against the sheave groove; generally provides a higher effective coefficient of friction against the groove than a wrapped belt |
| Cogged (notched) V-belt | Notches cut into the belt's inner surface perpendicular to its length, increasing flexibility and reducing bending-related heat generation, allowing the belt to run on smaller-diameter sheaves and generally improving efficiency compared to an equivalent non-cogged belt |

**Key Points**

- Cogged V-belts are frequently used as a drop-in performance upgrade over standard (non-cogged) V-belts in existing drives, since their improved flexibility reduces internal heat generation and can allow slightly higher efficiency and marginally reduced slip under comparable load, without requiring a change in sheave groove profile.
- [Inference] The specific efficiency and heat-generation improvement of cogged versus standard V-belts varies by belt manufacturer, construction, and operating conditions, so a specific quantitative improvement figure should be obtained from the belt manufacturer's comparative data rather than assumed as a fixed universal percentage.

### V-Belt Drive Design Considerations

#### Sheave Diameter and Speed Ratio

$$i = \frac{D_{driven}}{D_{driver}} = \frac{n_{driver}}{n_{driven}}$$

Where $D$ is sheave pitch diameter and $n$ is rotational speed, analogous in form to the gear ratio relationship established under gear ratio and speed reduction calculations, though V-belt drives inherently permit some slip under load (unlike a rigid gear mesh), meaning the actual achieved speed ratio under load may deviate slightly from this theoretical value.

#### Minimum Sheave Diameter

Each belt cross-section has a manufacturer-specified minimum recommended sheave diameter, below which excessive belt bending stress and heat generation from flexing reduce belt life significantly.

**Key Points**

- Operating a V-belt on a sheave smaller than its rated minimum diameter accelerates fatigue failure (particularly cord breakage and cover cracking) due to the increased bending stress and heat generated at each pass around the undersized sheave, so minimum diameter recommendations from the belt manufacturer's data should be treated as a hard design constraint rather than a soft guideline.

### Advantages and Limitations Relative to Flat Belts

| Aspect | V-Belt Characteristic (vs. Flat Belt) |
| --- | --- |
| Torque capacity per unit width | Higher, due to wedging action |
| Required belt tension for a given torque | Generally lower, due to the wedging effect increasing effective friction |
| Efficiency | Generally somewhat lower than flat belts, due to greater internal flexing losses from the thicker cross-section and groove-wall friction |
| Shaft layout flexibility | Lower — V-belts are generally limited to parallel-shaft, open-belt configurations, unlike flat belts' capability for crossed or quarter-turn arrangements |
| Multi-belt scalability | Well established via standard multi-groove sheaves and matched belt sets, providing a straightforward path to higher power capacity |
| Alignment sensitivity | Requires accurate sheave alignment (angular and parallel) and belt tensioning; misalignment accelerates uneven wear on the belt's sidewalls |

### V-Belt Drive Sizing Workflow

```mermaid
flowchart TD
    A["Define Required Power,
Speed Ratio, and
Center Distance"] --> B["Select Belt Cross-Section
(Classical or Narrow)
Based on Power/Speed"]
    B --> C["Select Sheave Diameters
Above Manufacturer's
Minimum Diameter Rating"]
    C --> D["Determine Number of
Belts Required for
Total Power (Single or
Multi-Belt/Banded Set)"]
    D --> E["Verify Wrap Angle on
Smaller Sheave Adequate
for Torque Transmission"]
    E --> F{"Adequate Capacity
Without Excessive
Belt Tension?"}
    F -->|No| G["Increase Belt Count,
Upsize Cross-Section,
or Adjust Center Distance"]
    F -->|Yes| H["Set Installation Tension
per Manufacturer
Specification"]
    G --> E
    H --> I["Finalize V-Belt
Drive Specification"]
```

**Related Topics**

- Flat Belt Drives
- Synchronous (Timing) Belt Drives
- Belt Tensioning and Alignment Methods
- Sheave and Pulley Design Standards
- Gear Ratio and Speed Reduction Calculations
- Chain Drives and Sprocket Systems