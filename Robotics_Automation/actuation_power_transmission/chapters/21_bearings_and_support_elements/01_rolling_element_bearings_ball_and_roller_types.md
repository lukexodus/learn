## Rolling Element Bearings: Ball and Roller Types


### Overview

Rolling element bearings support rotating or oscillating shafts by interposing a set of rolling elements (balls or rollers) between an inner and outer race, replacing sliding friction with rolling friction to reduce power loss, wear, and heat generation compared to plain (sliding) bearings. Bearing type selection depends on the relative magnitude of radial versus axial (thrust) load, required speed, stiffness, misalignment tolerance, and available envelope, with ball and roller geometries each offering distinct tradeoffs across these factors.

### Fundamental Construction

**Key Points**

- **Inner race**: Mounted on (and rotating with, in the most common configuration) the shaft, providing a hardened raceway surface for the rolling elements.
- **Outer race**: Mounted in the housing, typically stationary, providing the matching outer raceway surface.
- **Rolling elements**: Balls or rollers (cylindrical, tapered, spherical, or needle) that carry load between the races while rolling rather than sliding, dramatically reducing friction coefficient compared to a plain bearing.
- **Cage (retainer/separator)**: Maintains even spacing between rolling elements, preventing them from contacting each other and ensuring consistent load distribution around the bearing.
- Rolling contact fatigue, rather than adhesive/abrasive sliding wear, is the dominant long-term failure mode for a correctly lubricated, correctly loaded rolling element bearing, and is the basis for the statistical (L10) life rating methodology used across the bearing industry.

### Ball Bearing Types

**Key Points**

- **Deep-groove (Conrad) ball bearing**: The most common general-purpose ball bearing; races have deep, closely conforming grooves that allow the bearing to carry substantial radial load along with moderate axial (thrust) load in either direction, making it a versatile default choice for a wide range of moderate-speed, moderate-load applications.
- **Angular contact ball bearing**: Races are designed with a contact angle offset from the radial plane, giving the bearing higher axial load capacity in one direction than a deep-groove design, at some reduction in pure radial capacity; often used in matched pairs (back-to-back, face-to-face, or tandem arrangements) to carry axial load in both directions or to increase combined load capacity and stiffness.
- **Self-aligning ball bearing**: The outer race raceway is spherical, allowing the inner race and rolling elements to articulate slightly relative to the outer race and housing, accommodating shaft misalignment or housing deflection without inducing the significant additional stress a rigid bearing would experience under misalignment.
- **Thrust ball bearing**: Races are oriented to carry axial load almost exclusively, with little to no radial load capacity; used where pure axial load support is needed (e.g., under a rotating vertical shaft collar).

### Roller Bearing Types

**Key Points**

- **Cylindrical roller bearing**: Uses cylindrical rollers in line contact with the races (rather than the point contact of a ball bearing), giving substantially higher radial load capacity for a given bearing size than an equivalent ball bearing, but generally limited or no axial load capacity depending on the specific race configuration (some designs allow a flanged race to carry limited thrust).
- **Tapered roller bearing**: Rollers and races are conical (tapered), giving the bearing capacity to carry combined radial and axial (thrust) load simultaneously in one direction; commonly used in matched pairs (opposed, "back-to-back" or "face-to-face" mounting) to carry thrust in both directions, widely used in automotive wheel hubs and gearbox shaft support.
- **Spherical roller bearing**: Uses barrel-shaped (spherical-profile) rollers in a self-aligning outer race geometry, combining high radial and moderate bidirectional axial load capacity with substantial misalignment tolerance, making it a common choice for heavy-duty industrial applications (e.g., large gearboxes, paper mill rolls, vibrating screens) where both high load and misalignment tolerance matter.
- **Needle roller bearing**: Uses long, thin (small-diameter, high length-to-diameter ratio) cylindrical rollers, allowing high radial load capacity within a very compact radial envelope; commonly used where radial space is severely constrained (e.g., some automotive and gearbox applications), typically at the cost of lower speed capability and generally no significant axial load capacity.
- **Thrust roller bearing (cylindrical, spherical, or tapered)**: Roller-based equivalents of the thrust ball bearing, providing higher axial load capacity than a thrust ball bearing of comparable size, used where heavy pure or combined axial loads must be carried.

### Diagram — Ball vs. Roller Contact Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 260" font-family="sans-serif">
<text x="280" y="24" font-size="16" text-anchor="middle" font-weight="bold">Point vs. Line Contact (svg_diagram)</text>

<text x="140" y="55" font-size="13" text-anchor="middle" font-weight="bold">Ball Bearing (point contact)</text>

<path d="M 60 160 Q 140 110 220 160" fill="none" stroke="#333" stroke-width="4" />

<path d="M 60 200 Q 140 150 220 200" fill="none" stroke="#333" stroke-width="4" />

<circle cx="140" cy="155" r="22" fill="`#e67e22`" fill-opacity="0.4" stroke="`#e67e22`" stroke-width="2" />

<circle cx="140" cy="155" r="2" fill="`#c0392b`" />

<text x="140" y="235" font-size="11" text-anchor="middle">Small contact point,</text>

<text x="140" y="250" font-size="11" text-anchor="middle">higher stress per unit load</text>

<text x="420" y="55" font-size="13" text-anchor="middle" font-weight="bold">Roller Bearing (line contact)</text>

<path d="M 340 160 Q 420 110 500 160" fill="none" stroke="#333" stroke-width="4" />

<path d="M 340 200 Q 420 150 500 200" fill="none" stroke="#333" stroke-width="4" />

<rect x="405" y="132" width="30" height="46" fill="`#2980b9`" fill-opacity="0.4" stroke="`#2980b9`" stroke-width="2" />

<line x1="405" y1="155" x2="435" y2="155" stroke="`#c0392b`" stroke-width="2" />

<text x="420" y="235" font-size="11" text-anchor="middle">Line contact,</text>

<text x="420" y="250" font-size="11" text-anchor="middle">higher radial capacity per size</text>

</svg>

### Load Capacity Comparison

| Bearing Type | Radial Capacity | Axial Capacity | Misalignment Tolerance | Speed Capability | Typical Envelope |
| --- | --- | --- | --- | --- | --- |
| Deep-groove ball | Good | Moderate (both directions) | Low | High | Compact |
| Angular contact ball | Good | Good (one direction, or paired) | Low | High | Compact-moderate |
| Self-aligning ball | Moderate | Low-moderate | High | Moderate-high | Moderate |
| Cylindrical roller | High | Low/none (typical) | Low | High | Moderate |
| Tapered roller | High | High (one direction, or paired) | Low | Moderate-high | Moderate |
| Spherical roller | Very high | Moderate (both directions) | High | Moderate | Larger |
| Needle roller | High (compact) | Low/none (typical) | Low | Low-moderate | Very compact (radial) |

[Inference] Rankings above reflect general, widely cited industry characterizations for comparing bearing families at a conceptual level; exact load and speed ratings vary significantly by specific size, internal design, and manufacturer, so catalog load rating tables should govern final selection.

### Bearing Life Rating (L10)

Rolling element bearing life is statistically rated using the L10 life — the number of revolutions (or hours at a given speed) that 90% of a population of identical bearings under identical conditions are expected to achieve before the first sign of rolling contact fatigue:

$$L_{10} = \left(\frac{C}{P}\right)^p \times 10^6\ \text{revolutions}$$

Where $C$ is the bearing's basic dynamic load rating (catalog value), $P$ is the equivalent dynamic bearing load (combining radial and axial load components per the manufacturer's formula for that bearing type), and $p$ is a life exponent (commonly $p = 3$ for ball bearings and $p = 10/3$ for roller bearings, reflecting the different fatigue behavior between point and line contact).

**Key Points**

- The steep exponent means bearing life is highly sensitive to load: doubling equivalent load reduces L10 life by a factor of $2^3 = 8$ for ball bearings or $2^{10/3} \approx 10.1$ for roller bearings, making accurate load estimation critical to realistic life prediction.
- L10 life represents a statistical population outcome (90% survival), not a guarantee for any individual bearing; some bearings in a population will fail earlier and some later than the calculated L10 value purely from normal statistical scatter in fatigue behavior.
- [Inference] Modern bearing life calculation methods (e.g., ISO 281 modified rating life) incorporate additional factors for lubrication condition, contamination, and reliability level beyond the basic L10 formula shown; for detailed engineering design, the specific bearing manufacturer's modified life calculation methodology and software tools are typically used rather than the basic formula alone.

### Mounting Configuration Considerations

**Key Points**

- **Locating (fixed) bearing**: Constrains the shaft axially at one point, typically the bearing best suited to carry axial load (e.g., an angular contact or tapered roller bearing), establishing the shaft's axial position relative to the housing.
- **Non-locating (floating) bearing**: Permits the shaft to move axially relative to its outer race (commonly a cylindrical roller bearing with a non-flanged race, or a ball bearing with a loose housing fit), accommodating thermal expansion of the shaft without inducing axial preload or binding between the two bearing locations.
- A typical two-bearing shaft support arrangement uses one locating and one non-locating (floating) bearing, rather than two locating bearings, to avoid the axial preload/binding that would result from thermal growth between two fixed points, unless the specific bearing types and mounting are deliberately designed with a controlled, calculated preload.

### Selection Workflow

```mermaid
flowchart TD
    A[Define radial load,<br/>axial load, and speed] --> B{Significant axial<br/>load present?}
    B -- No, radial only --> C{High radial capacity<br/>in compact envelope needed?}
    C -- Yes --> D[Cylindrical or<br/>needle roller bearing]
    C -- No --> E[Deep-groove ball bearing]
    B -- Yes --> F{Misalignment<br/>tolerance needed?}
    F -- Yes --> G[Self-aligning ball or<br/>spherical roller bearing]
    F -- No --> H{Combined heavy radial<br/>and axial load?}
    H -- Yes --> I[Tapered roller bearing<br/>often paired]
    H -- No --> J[Angular contact<br/>ball bearing]
    D --> K[Verify L10 life<br/>against equivalent load]
    E --> K
    G --> K
    I --> K
    J --> K
```

### Example — L10 Life Check

A deep-groove ball bearing with a catalog dynamic load rating $C = 25{,}000$ N is subjected to an equivalent dynamic load $P = 6{,}000$ N, operating at 1450 rpm.

1. Life in revolutions: $L_{10} = (25{,}000/6{,}000)^3 \times 10^6 \approx 72.3 \times 10^6$ revolutions.
2. Life in hours: $L_{10,h} = L_{10} / (60 \times N_{rpm}) = 72.3 \times 10^6 / (60 \times 1450) \approx 831$ hours.
3. This result is compared against the application's required design life (e.g., a target of 20,000+ hours for continuous industrial duty); the calculated 831 hours is far short, indicating this specific bearing/load combination is significantly undersized for continuous heavy-duty service and a larger bearing (higher $C$) or reduced load is required.
4. [Inference] This simplified L10 calculation omits ISO 281 modification factors for lubrication and contamination condition, which can significantly adjust the practical achievable life in either direction; a full engineering life calculation per the bearing manufacturer's methodology should be performed for final design verification.

### Conclusion

Rolling element bearings replace sliding friction with rolling contact through ball or roller elements between inner and outer races, with type selection governed primarily by the relative magnitude of radial versus axial load, required misalignment tolerance, speed, and available envelope. Ball bearings generally offer higher speed capability and compact size for moderate loads, while roller bearings offer higher load capacity through line contact at some cost to speed and, for some types, axial capacity; the statistically based L10 life rating provides the quantitative basis for verifying a selected bearing against application load and required service life.

**Related Topics**

- Bearing Life Rating and Load Calculation
- Plain (Sliding) Bearings and Bushings
- Shaft Alignment Methods (Dial Indicator and Laser)
- Bearing Lubrication Methods
- Bearing Mounting and Fit Tolerances
- Bearing Failure Analysis and Diagnosis