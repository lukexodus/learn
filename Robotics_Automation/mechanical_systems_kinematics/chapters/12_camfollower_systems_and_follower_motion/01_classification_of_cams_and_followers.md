## Classification of Cams and Followers


### Overview

A cam-follower system is a higher-pair mechanism in which a cam (a specially shaped rigid body) drives a follower through direct surface contact, converting the cam's motion (typically continuous rotation) into a prescribed, often complex, output motion of the follower. Because the desired follower displacement, velocity, and acceleration profile can be encoded directly into the cam's contour, cam mechanisms are used wherever a motion sequence more intricate than a simple linkage can conveniently produce is required. Classification of cam-follower systems proceeds along several independent axes: cam type, follower type, follower motion constraint, and the type of contact/closure maintaining cam-follower engagement.

**Key Points**

- Cams and followers are classified independently along multiple dimensions — cam geometry, follower shape, follower motion type, and constraint/closure method — and a complete system description requires specifying a choice along each dimension
- The contact between cam and follower is a **higher pair** (point or line contact, as opposed to the surface-conforming contact of lower pairs like revolute or prismatic joints), which permits complex relative motion but concentrates contact stress and generally requires more attention to wear, lubrication, and contact mechanics than lower-pair joints
- Selection among cam and follower types depends on required follower motion (translating vs. oscillating), required speed, permissible contact stress and wear, and whether positive (form-closed) engagement is required to prevent follower separation from the cam surface

### Classification by Cam Type

**Plate (disk) cam**: The most common cam type — a flat plate with a contour cut into its edge (or as a groove), mounted on a rotating shaft. The follower rides against the cam's peripheral edge (open, force-closed contact) or within a machined groove (closed, form-closed contact). Plate cams produce follower motion in a plane perpendicular to the cam's rotation axis.

**Cylindrical (barrel/drum) cam**: A cylindrical body with a groove cut into its curved surface, following a path around the cylinder's circumference combined with axial displacement. The follower, typically a roller, rides in the groove, and because the follower is captured within the groove on both sides, cylindrical cams are inherently form-closed (positive-drive), eliminating the need for a separate spring or other closure force. Used in barrel-cam indexing mechanisms (see Indexing Mechanisms) and other applications requiring positive engagement at higher speeds.

**Face cam**: A flat disk with a groove cut into one flat face (rather than the edge), with the follower riding in the groove on a plane parallel to the cam's face; functionally similar to a grooved plate cam but with different manufacturing and packaging characteristics.

**Globoid (hourglass) cam**: A cam with a groove machined into a surface of revolution shaped like an hourglass or barrel, used to drive an output member (often a wheel with radially mounted rollers) that rotates about an axis perpendicular to the cam's axis; this geometry is the basis of many high-precision rotary indexing mechanisms, since the varying groove radius along the cam's length can be shaped to produce the desired index/dwell motion profile while maintaining favorable contact geometry throughout.

**Conjugate (dual) cam**: A pair of cams mounted on the same shaft, each engaging a separate roller on a common follower assembly, arranged so that one cam drives the follower in one direction while the other constrains it in the opposite direction — providing form closure (positive engagement in both directions) without relying on a groove, often used where high speed and precise positive control are both required.

**Three-dimensional (spatial) cam**: A cam whose surface varies in more than the two dimensions of a plate cam's edge profile, used to produce a follower motion that is a function of more than one independent input variable, or to generate complex spatial follower paths not achievable with a planar cam contour.

### Classification by Follower Motion Type

- **Translating (reciprocating) follower**: moves in a straight line, either radially (through the cam's center) or offset (with the follower's line of motion displaced from the cam center, introducing asymmetric pressure angle behavior between the rise and return strokes)
- **Oscillating (swinging/pivoted) follower**: rotates about a fixed pivot as the cam surface displaces it, producing an angular output motion rather than linear translation; commonly used where the output must directly drive a rotating shaft or lever without an intermediate linkage

### Classification by Follower Shape (Contact Geometry)

- **Knife-edge follower**: a sharp point or edge in contact with the cam; produces theoretically exact reproduction of the cam profile's motion but suffers from very high contact stress and rapid wear, limiting practical use to low-load, low-speed, or purely instructional applications
- **Roller follower**: a cylindrical roller, free to rotate about its own axis, in contact with the cam; rolling (rather than sliding) contact substantially reduces friction and wear compared to a knife-edge or flat-faced follower under most conditions, making it the most common follower type in industrial cam mechanisms
- **Flat-faced (mushroom) follower**: a flat surface in contact with the cam; simpler and often more compact than a roller follower, and because the contact point can shift laterally across the follower face as the cam rotates, flat-faced followers can tolerate certain cam profile features (such as some concave sections) that would cause a roller follower to have contact geometry difficulties; common in automotive valve trains
- **Spherical-faced follower**: a curved (convex) follower face, used to accommodate cam profiles where the follower's line of motion may not remain perfectly aligned with the cam surface normal, reducing edge-loading compared to a flat face in such cases

### Classification by Cam-Follower Closure Method

Maintaining continuous contact between cam and follower — preventing the follower from separating from the cam surface, particularly during high-speed operation or on the return stroke where the cam may not be actively pushing the follower — requires a closure method:

- **Force closure**: an external force (most commonly a compression spring, sometimes gravity in vertical low-speed applications) holds the follower against the cam surface at all times. Force-closed systems are simpler and less expensive than form-closed alternatives but are subject to **follower jump** (or "cam float") at high speed, where the follower's own inertia, combined with the required deceleration during the cam's return motion, exceeds the available spring force and the follower separates from the cam surface, causing impact and loss of motion control when contact is subsequently reestablished
- **Form closure**: the cam and follower are positively constrained by geometry (a groove capturing a roller from both sides, or a conjugate dual-cam arrangement) so that separation is mechanically impossible regardless of speed or inertia; form-closed systems eliminate follower jump but are generally more complex, more expensive to manufacture (particularly grooved cams, which require machining both groove walls to a precise contour), and can exhibit backlash if groove-to-roller clearance is not tightly controlled

[Inference] The choice between force closure and form closure in a given design is generally driven by the operating speed and required reliability: force closure is typically adequate and more economical at lower speeds where the spring can be sized to comfortably exceed the follower's inertial demands throughout the cycle, while form closure becomes increasingly favored as speed increases and follower jump risk grows, though the specific speed threshold at which this trade-off favors form closure depends on the follower's mass, the motion profile's peak deceleration, and the acceptable spring force/stress in a force-closed alternative.

### Cam and Follower Classification Overview

```mermaid
flowchart TD
    A[Cam-Follower Classification] --> B[By Cam Type]
    A --> C[By Follower Motion]
    A --> D[By Follower Shape]
    A --> E[By Closure Method]
    B --> B1[Plate/disk cam]
    B --> B2[Cylindrical/barrel cam]
    B --> B3[Face cam]
    B --> B4[Globoid/hourglass cam]
    B --> B5[Conjugate dual cam]
    B --> B6[Spatial/3D cam]
    C --> C1[Translating: radial or offset]
    C --> C2[Oscillating/swinging]
    D --> D1[Knife-edge]
    D --> D2[Roller]
    D --> D3[Flat-faced/mushroom]
    D --> D4[Spherical-faced]
    E --> E1[Force closure: spring or gravity]
    E --> E2[Form closure: groove or conjugate cams]
```

### Cam Type Cross-Section Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Plate Cam vs. Cylindrical Cam vs. Face Cam (svg_diagram)</text>
<g>
<path d="M 130 200 C 90 180, 90 120, 130 100 C 170 90, 180 140, 150 160 C 175 175, 170 210, 130 200 Z" fill="none" stroke="black" stroke-width="2" />
<circle cx="130" cy="150" r="3" fill="black" />
<line x1="130" y1="150" x2="130" y2="70" stroke="black" stroke-width="2" />
<circle cx="130" cy="65" r="8" fill="none" stroke="black" stroke-width="2" />
<text x="130" y="230" text-anchor="middle" font-family="sans-serif" font-size="12">Plate cam +</text>
<text x="130" y="246" text-anchor="middle" font-family="sans-serif" font-size="12">roller follower</text>
</g>
<g>
<rect x="270" y="100" width="100" height="90" rx="6" fill="none" stroke="black" stroke-width="2" />
<path d="M 280 110 Q 320 130 280 150 Q 320 170 280 180" fill="none" stroke="black" stroke-width="1.5" stroke-dasharray="4,2" />
<line x1="370" y1="145" x2="410" y2="145" stroke="black" stroke-width="2" />
<circle cx="415" cy="145" r="7" fill="none" stroke="black" stroke-width="2" />
<text x="320" y="220" text-anchor="middle" font-family="sans-serif" font-size="12">Cylindrical (barrel) cam</text>
<text x="320" y="236" text-anchor="middle" font-family="sans-serif" font-size="12">groove, form-closed</text>
</g>
<g>
<ellipse cx="520" cy="150" rx="70" ry="70" fill="none" stroke="black" stroke-width="2" />
<path d="M 470 150 Q 520 110 565 140 Q 540 160 480 165 Z" fill="none" stroke="black" stroke-width="1.5" stroke-dasharray="4,2" />
<line x1="520" y1="150" x2="520" y2="80" stroke="black" stroke-width="2" />
<circle cx="520" cy="74" r="8" fill="none" stroke="black" stroke-width="2" />
<text x="520" y="235" text-anchor="middle" font-family="sans-serif" font-size="12">Face cam</text>
<text x="520" y="251" text-anchor="middle" font-family="sans-serif" font-size="12">groove on flat face</text>
</g>
</svg>

### Selection Guidance by Application Requirement

| Requirement | Preferred Classification Choice |
| --- | --- |
| High speed, positive contact required | Cylindrical/groove cam or conjugate dual cam (form closure) |
| Low cost, moderate speed | Plate cam with roller follower, force closure |
| Compact axial packaging with linear output | Plate cam, translating roller or flat-faced follower |
| Rotary output driving a lever/arm | Plate or globoid cam with oscillating follower |
| Rotary indexing table drive | Globoid (barrel) cam with roller-equipped turret |
| Concave profile sections in the cam contour | Flat-faced follower (avoids roller undercutting issues) |
| Minimizing friction and wear at moderate-high load | Roller follower |

### Related Topics

- Follower motion (displacement) diagrams and motion laws
- Pressure angle and cam sizing
- Cam profile synthesis and analytical/graphical layout methods
- Follower jump and force-closed system dynamics
- Indexing mechanisms (barrel/globoid cam indexers)
- Higher-pair contact mechanics and Hertzian contact stress