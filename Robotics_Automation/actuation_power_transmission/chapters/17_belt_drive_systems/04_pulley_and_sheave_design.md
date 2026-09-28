## Pulley and Sheave Design

### Overview

Pulley and sheave design addresses the geometry, sizing, and mechanical construction of the rotating components that belts run on, as distinct from the belts themselves. While "pulley" is used generically across flat, V-belt, and synchronous belt systems, the term "sheave" is specifically associated with V-belt (and sometimes wire rope) applications. Correct pulley/sheave design is essential to belt life, power transmission capacity, and drive alignment, complementing the belt-specific considerations covered under flat belt drives, V-belt drives, and synchronous timing belt drives.

### Common Design Parameters Across Pulley Types

#### Pitch Diameter

For any belt type, the pitch diameter is the effective diameter at which belt speed calculations and speed ratio relationships are referenced — for flat belts, approximately the pulley's outside surface (adjusted slightly for belt thickness); for V-belts, the diameter at the belt's neutral bending axis within the groove; for synchronous belts, the diameter corresponding to the pitch line of the belt's tensile cord.

$$v_{belt} = \pi \times d_{pitch} \times n$$

Where $v_{belt}$ is belt linear speed, $d_{pitch}$ is pitch diameter, and $n$ is pulley rotational speed.

**Key Points**

- Using outside diameter rather than pitch diameter in speed and ratio calculations introduces a systematic error, since the effective rolling diameter (pitch diameter) differs from the physical outside diameter by an amount dependent on belt thickness and construction; for precise speed ratio work, the pitch diameter specified by the pulley/sheave manufacturer (or calculated per the applicable belt standard) should be used rather than a measured outside diameter.

#### Balance

Pulleys and sheaves operating at higher rotational speeds require dynamic (and in some cases static) balancing to avoid vibration, bearing loads, and noise from mass eccentricity.

**Key Points**

- [Inference] The specific rotational speed threshold above which dynamic balancing becomes necessary for a given pulley/sheave depends on its size, mass distribution, and the application's vibration tolerance, so this threshold should be determined per the applicable design standard (such as ISO 21940 for rotating shaft balance quality grades) or the pulley manufacturer's guidance rather than assumed as a fixed universal RPM value.
- Larger-diameter and heavier pulleys/sheaves are generally more sensitive to imbalance-induced vibration at a given speed than smaller, lighter ones, since the centrifugal force from a given mass eccentricity scales with both mass and the square of rotational speed.

### Flat Belt Pulley Design Features

#### Crowning

As introduced under flat belt drives, flat belt pulleys are typically crowned (given a slight convex curvature across the face) to provide self-centering, tracking-correction behavior.

**Key Points**

- The crown profile causes the belt's own tension to generate a lateral restoring force whenever the belt tracks away from the pulley's centerline, since the belt tends to seek the position of greatest effective rolling radius, which is at the crown's center.
- Excessive crown height relative to belt width and thickness can itself induce tracking instability or uneven belt loading across its width, meaning crown profile design is a calculated parameter (specified in the applicable flat belt pulley design standard) rather than an arbitrarily large curvature applied without limit.

### Diagram: Flat Belt Pulley Crown Profile (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<title>Flat Belt Pulley Crowning for Self-Centering Tracking (svg_diagram)</title>
<rect x="0" y="0" width="640" height="260" fill="#ffffff" />
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Crowned Flat Belt Pulley (svg_diagram)</text>
<path d="M150,120 Q320,90 490,120 L490,140 Q320,170 150,140 Z" fill="#eef4ff" stroke="#000" stroke-width="2" />
<text x="220" y="80" font-size="11" font-family="Arial">Slight convex curvature (crown)</text>
<line x1="320" y1="90" x2="320" y2="170" stroke="#999" stroke-dasharray="3,2" />
<text x="330" y="200" font-size="10" font-family="Arial">Centerline (largest effective radius)</text>
<line x1="150" y1="200" x2="150" y2="230" stroke="#d64545" stroke-width="1.5" />
<line x1="490" y1="200" x2="490" y2="230" stroke="#d64545" stroke-width="1.5" />
<text x="270" y="245" font-size="10" fill="#d64545" font-family="Arial">Belt migrates toward center if it tracks off-axis</text>
</svg>

### V-Belt Sheave Design Features

#### Groove Angle and Profile

Sheave grooves are machined to match the standardized wedge angle of the corresponding belt cross-section (as introduced under V-belt drives), with the groove angle typically slightly less than the belt's free (unloaded) wedge angle to promote proper seating under tension.

| Design Parameter | Consideration |
| --- | --- |
| Groove angle | Must match the belt cross-section standard (classical A-E or narrow 3V/5V/8V, per the applicable standard); incorrect groove angle causes the belt to ride abnormally high or low in the groove, reducing effective wedging action and accelerating wear |
| Groove depth | Must provide adequate clearance below the belt's inner surface (so the belt rides on its sidewalls, not its base) while still providing sufficient sidewall contact area for the wedging action to develop |
| Multi-groove spacing | Groove-to-groove spacing (pitch) must match standard belt spacing for multi-belt drives, ensuring even engagement across all belts in a matched set |

**Key Points**

- A worn sheave groove (widened or with a changed effective angle due to belt-induced wear over time) can cause the belt to ride deeper into the groove than intended, reducing wedging action and effective friction grip even if the belt itself is in otherwise good condition, which is why sheave groove wear inspection (using a groove gauge) is a standard maintenance check when diagnosing recurring belt slip issues.
- Sheave material (commonly cast iron or steel) and groove surface finish affect both belt wear rate and the achievable coefficient of friction; a rough or corroded groove surface accelerates belt wear, while an excessively smooth or glazed groove surface can reduce effective friction and promote slip.

### Diagram: V-Belt Sheave Groove Detail (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<title>V-Belt Sheave Groove Cross-Section Detail (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Sheave Groove Detail (svg_diagram)</text>
<path d="M150,80 L280,80 L250,220 L220,220 L200,150 L170,150 L160,220 L130,220 Z" fill="#e8e8e8" stroke="#000" stroke-width="2" />
<text x="290" y="100" font-size="10" font-family="Arial">Groove sidewalls (angled to match belt wedge)</text>
<path d="M170,150 L200,150 L220,220 L160,220 Z" fill="#eef4ff" stroke="#1a56db" stroke-width="2.5" />
<text x="130" y="250" font-size="10" fill="#1a56db" font-family="Arial">Belt rides on sidewalls, not groove base</text>
<line x1="200" y1="220" x2="200" y2="240" stroke="#d64545" stroke-width="1" />
<line x1="200" y1="240" x2="230" y2="240" stroke="#d64545" stroke-width="1" />
<text x="235" y="245" font-size="9" fill="#d64545" font-family="Arial">Clearance below belt base</text>
</svg>

### Synchronous Belt Pulley (Sprocket) Design Features

#### Tooth Profile Matching

As established under synchronous timing belt drives, synchronous belt pulleys (sprockets) must have teeth matching the belt's specific tooth profile system (trapezoidal or a specific curvilinear system) and pitch.

**Key Points**

- Unlike flat or V-belt pulleys, synchronous belt pulleys generally do not require crowning for tracking purposes, since the positive tooth engagement itself constrains lateral belt position to a significant degree; however, flanges (raised edges on one or both sides of the pulley) are commonly used on at least one pulley in a synchronous drive to positively prevent the belt from walking off axially, particularly in drives with longer center distances or where perfect parallel shaft alignment cannot be guaranteed.
- [Inference] Whether flanges are needed on one, both, or no pulleys in a specific synchronous belt drive depends on shaft alignment precision, center distance, and belt width relative to pulley width, so flange placement should be determined per the belt/pulley manufacturer's application guidelines for that specific drive layout rather than applied as a fixed universal rule.

#### Minimum Number of Teeth in Mesh

Synchronous belt drives require a minimum number of belt teeth to be simultaneously engaged with the smaller pulley to distribute load adequately across multiple teeth and avoid excessive per-tooth loading.

**Key Points**

- [Inference] The specific minimum tooth-in-mesh count required for a given synchronous belt system depends on the belt's pitch, tooth profile, and the application's torque/speed requirements, and should be verified against the belt manufacturer's design guidelines for the specific belt and pulley combination selected, rather than assumed as a fixed universal number across all timing belt pitch/profile systems.

### Diagram: Synchronous Pulley Flange Detail (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<title>Synchronous Belt Pulley with Retaining Flanges (svg_diagram)</title>
<rect x="0" y="0" width="640" height="260" fill="#ffffff" />
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Flanged Synchronous Pulley (svg_diagram)</text>
<rect x="200" y="100" width="240" height="80" fill="#eef4ff" stroke="#000" stroke-width="2" />
<rect x="190" y="85" width="15" height="110" fill="#ccc" stroke="#000" stroke-width="2" />
<rect x="435" y="85" width="15" height="110" fill="#ccc" stroke="#000" stroke-width="2" />
<text x="190" y="215" font-size="10" font-family="Arial">Flanges</text>
<text x="440" y="215" font-size="10" font-family="Arial">Flanges</text>
<rect x="210" y="130" width="220" height="20" fill="#fff7ee" stroke="#1a56db" stroke-width="2" />
<text x="270" y="145" font-size="10" fill="#1a56db" font-family="Arial">Toothed pulley face</text>

<text x="150" y="240" font-size="10" font-family="Arial">Flanges constrain axial belt position where needed</text>

</svg>

### Bearing and Shaft Load Considerations

#### Radial and Overhung Load

Regardless of belt type, belt tension imposes a radial load on the pulley's supporting shaft and bearings, and this load is amplified if the pulley is mounted in an overhung configuration (outboard of the nearest bearing rather than between two bearings).

$$F_{shaft} \approx F_1 + F_2$$

Where $F_1$ and $F_2$ are the tight-side and slack-side belt tensions respectively (the vector sum, accounting for the angle between the two belt spans, is used in precise calculations; this simplified additive form is a common conservative approximation when the spans are roughly parallel).

**Key Points**

- V-belt and synchronous belt drives, which generally require lower installation tension than flat belts for a given torque capacity (per the wedging effect and positive engagement discussed under their respective topics), correspondingly impose somewhat lower resulting bearing/shaft radial loads for the same transmitted torque, which can be a relevant factor in bearing selection and shaft deflection calculations.
- Overhung pulley mounting increases both the bending moment on the shaft and the resulting bearing reaction loads compared to a pulley mounted between two bearings (straddle-mounted), so overhung configurations generally require more conservative shaft and bearing sizing for a given belt tension.

### Pulley/Sheave Selection and Design Workflow

```mermaid
flowchart TD
    A["Identify Belt Type
(Flat, V-Belt, or
Synchronous)"] --> B["Select Matching Pulley/
Sheave Profile per
Belt Standard"]
    B --> C["Determine Pitch Diameter
for Required Speed Ratio"]
    C --> D{"Flat Belt?"}
    D -->|Yes| E["Apply Appropriate
Crown Profile"]
    D -->|No| F{"V-Belt?"}
    F -->|Yes| G["Verify Groove Angle,
Depth, and Multi-Groove
Spacing per Belt Section"]
    F -->|No, Synchronous| H["Verify Tooth Profile Match
and Flange Placement
as Needed"]
    E --> I["Verify Balance Requirement
at Operating Speed"]
    G --> I
    H --> I
    I --> J["Calculate Resulting
Shaft/Bearing Loads
from Belt Tension"]
    J --> K["Finalize Pulley/Sheave
Specification"]
```

**Related Topics**

- Flat Belt Drives
- V-Belt Drives
- Synchronous Timing Belt Drives
- Belt Tensioning and Alignment Methods
- Bearing Selection and Load Calculations for Belt-Driven Shafts
- Rotating Component Balance Standards (ISO 21940)