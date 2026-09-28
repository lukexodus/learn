## Constant-Velocity Joints

<syllabot_broad_topic/>

### Overview

A constant-velocity (CV) joint is a mechanical coupling that transmits rotary motion between two shafts at an angular offset while maintaining a strictly constant angular velocity ratio ($\omega_{out}/\omega_{in} = 1$) at every instant, regardless of the shaft angle or rotational position. This distinguishes CV joints from the single universal (Hooke's) joint, which inherently produces a fluctuating velocity ratio whenever the shaft angle is nonzero (see Universal Joints and Velocity Fluctuation). CV joints achieve their constant-velocity property through geometric arrangements that keep the torque-transmitting elements confined to the plane that bisects the angle between the two shafts, rather than through the cross-and-yoke geometry of a Hooke's joint.

**Key Points**

- The defining geometric principle of essentially all true CV joint designs is the **homokinetic (bisecting) plane condition**: torque-transmitting contact points must lie in the plane that bisects the angle between the input and output shaft axes at every instant of rotation
- Unlike the double universal joint (which achieves constant velocity end-to-end only through the cancellation of two separately fluctuating joints under specific phasing conditions), a true CV joint is constant-velocity by its own internal geometry, joint by joint
- The two dominant CV joint families are fixed joints (accommodating angular misalignment only, at a fixed plunge/length) and plunging joints (accommodating both angular misalignment and axial length changes), each implemented through several distinct mechanical architectures

### The Homokinetic (Bisecting Plane) Principle

Consider two shafts meeting at an angle $\beta$ at a common point $O$. For velocity transmission to be exactly constant at every instant, the torque-carrying contact point(s) between the two shafts must lie in the plane that bisects the angle $\beta$ — the **homokinetic plane** — throughout the entire rotation cycle, not merely at isolated positions.

This requirement follows from a symmetry argument: if the transmission point lies exactly on the bisecting plane, the joint's kinematic relationship between input and output rotation becomes symmetric with respect to swapping the input and output shafts, which is a necessary geometric condition for the instantaneous velocity ratio to equal exactly 1 at that configuration. Different CV joint designs achieve continuous bisecting-plane contact through different mechanical means — ball-and-groove geometry, tripod rollers, or other constraint arrangements — but all true CV joints satisfy this same underlying principle.

### Rzeppa (Ball-Type) CV Joint

**Construction**: The Rzeppa joint (named after its inventor, Alfred H. Rzeppa) consists of:

- An **outer race** (cup), splined or bolted to one shaft, with curved grooves machined on its inner spherical surface
- An **inner race**, splined to the other shaft, with matching curved grooves on its outer spherical surface
- A set of **balls** (typically six) riding in the grooves formed between the outer and inner races, each ball transmitting torque between the two races
- A **cage**, a spherical shell with windows that hold each ball in position and, critically, constrain every ball's center to remain on the bisecting plane between the two shaft axes as the joint articulates and rotates

**Operating principle**: The curved grooves in the outer and inner races are shaped (typically as circular arcs whose centers are offset fore and aft of the joint center) so that, as the two races rotate relative to each other at an angle, the cage geometry mechanically forces every ball to sit in the bisecting plane at all times. Because torque transmission occurs entirely through these balls, all held in the bisecting plane, the homokinetic condition is continuously satisfied, and the joint transmits constant angular velocity at any fixed operating angle, typically up to roughly 45°–50° depending on the specific design, and considerably higher for specialized "wide-angle" Rzeppa variants used in some applications.

**Fixed vs. plunging Rzeppa variants**: A standard Rzeppa joint is a **fixed joint** — it accommodates angular misalignment but not significant axial length change. A **plunging Rzeppa** variant uses straight (rather than curved) grooves in one race, allowing the balls (and hence the joint's effective length) to slide axially while still maintaining the angular constant-velocity behavior, accommodating suspension travel that changes the effective shaft length in addition to its angle.

### Tripod CV Joint

**Construction**: The tripod (or tripode) joint consists of:

- A **tripod spider**, a three-armed member splined to one shaft, with each arm (trunnion) carrying a spherical or cylindrical roller
- A **tulip housing** (outer race), splined to the other shaft, with three straight grooves (channels) machined internally, each receiving one roller

**Operating principle**: As the joint rotates at an angle, each roller both rotates about its trunnion axis and slides along its groove in the tulip housing, with the combined motion arranged so the effective torque transmission point for each of the three roller-groove contacts tracks the bisecting-plane condition on average across a full rotation. Standard tripod joints achieve close-to-constant velocity for moderate angles but can exhibit small residual velocity fluctuation (and associated third-order vibration, given the three-roller geometry) at larger angles or under heavy axial plunge combined with angle, compared to the more purely homokinetic Rzeppa design.

**Plunging capability**: Because the rollers slide freely along the straight grooves, the tripod joint inherently accommodates significant axial length change (plunge) with low sliding friction, making it a common choice for the inboard (transmission-side) joint of a front-wheel-drive half-shaft, where suspension travel and engine/transmission movement require substantial length compensation, while the outboard (wheel-side) joint — typically a fixed Rzeppa design — handles the larger steering angles with minimal plunge requirement.

### Comparison of CV Joint Types

| Joint Type | Angle Capacity | Plunge Capacity | Typical Location | Fluctuation Characteristic |
| --- | --- | --- | --- | --- |
| Fixed Rzeppa (ball) | High (up to ~45-50°) | None/minimal | Outboard (wheel side) | Essentially zero at any angle |
| Plunging Rzeppa (ball) | Moderate-High | Moderate | Either, depending on design | Essentially zero at any angle |
| Tripod (plunging) | Moderate | High | Inboard (transmission side) | Small residual fluctuation at large angle + plunge combinations |
| Double Cardan (compensated Hooke's) | Moderate | Via separate slip joint | Driveshaft applications (trucks, 4WD) | Zero only if angles matched and correctly phased |

### CV Joints vs. Double Universal Joints

While a correctly phased and angle-matched double universal joint arrangement (see Universal Joints and Velocity Fluctuation) can achieve constant velocity transmission end-to-end, it does so through **cancellation** of two independently fluctuating joints — a solution that depends on maintaining exact angle equality and correct phasing throughout the system's service life, including after suspension travel or component wear. True CV joints (Rzeppa, tripod), by contrast, are constant-velocity by their own internal geometry at any single operating angle, independent of any paired second joint or phasing requirement.

[Inference] This structural difference is generally why ball-and-tripod CV joints, rather than double-Cardan arrangements, became the dominant choice for front-wheel-drive automotive half-shafts specifically — a half-shaft's operating angle changes continuously with suspension travel and steering input, and maintaining exact double-Cardan angle-matching under those continuously varying conditions would be considerably more difficult than in a double-Cardan driveshaft application (such as a truck or 4WD driveshaft) where the relevant angles change more slowly and are more easily kept matched by design.

### CV Joint Homokinetic Plane Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Homokinetic (Bisecting) Plane Condition (svg_diagram)</text>
<line x1="120" y1="220" x2="320" y2="150" stroke="black" stroke-width="3" />
<text x="110" y="235" font-family="sans-serif" font-size="12">Input shaft</text>
<line x1="320" y1="150" x2="540" y2="90" stroke="black" stroke-width="3" />
<text x="520" y="80" font-family="sans-serif" font-size="12">Output shaft</text>
<circle cx="320" cy="150" r="5" fill="black" />
<text x="320" y="175" text-anchor="middle" font-family="sans-serif" font-size="11">Joint center O</text>
<line x1="320" y1="150" x2="430" y2="205" stroke="black" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="440" y="215" font-family="sans-serif" font-size="12">Bisecting (homokinetic) plane</text>
<circle cx="380" cy="177" r="6" fill="none" stroke="black" stroke-width="2" />
<text x="380" y="200" text-anchor="middle" font-family="sans-serif" font-size="10">Ball / roller contact — always on bisecting plane</text>
<path d="M 250 195 A 60 60 0 0 1 280 130" fill="none" stroke="black" stroke-width="1" />
<text x="255" y="155" font-family="sans-serif" font-size="11">β/2</text>
<path d="M 360 158 A 60 60 0 0 1 390 105" fill="none" stroke="black" stroke-width="1" />
<text x="390" y="140" font-family="sans-serif" font-size="11">β/2</text>
</svg>

### CV Joint Type Selection Logic

```mermaid
flowchart TD
    A["Need constant angular velocity across misaligned shafts"] --> B{"Significant axial length change (plunge) required?"}
    B -->|"No, angle only"| C["Fixed Rzeppa (ball) joint"]
    B -->|"Yes, plunge and angle both"| D{"Angle magnitude and plunge combination?"}
    D -->|"Moderate angle, high plunge"| E["Tripod plunging joint"]
    D -->|"Higher angle, moderate plunge"| F["Plunging Rzeppa (ball) joint"]
    A --> G{"Application allows separate matched-angle joint pair?"}
    G -->|"Yes, e.g. truck/4WD driveshaft"| H["Double universal (Cardan) joint with slip joint for length"]
    C --> I["Typical FWD half-shaft: fixed Rzeppa outboard + plunging tripod or ball inboard"]
    E --> I
```

### Design and Service Considerations

- **Boot seals**: both Rzeppa and tripod CV joints require flexible rubber or thermoplastic boots to retain grease and exclude contamination at the joint; boot failure (cracking, tearing) is a common and well-documented service issue, since contamination ingress rapidly accelerates wear at the ball/groove or roller/track contact surfaces
- **Angle and plunge ratings**: each joint design has a manufacturer-specified maximum operating angle and, for plunging types, a maximum plunge travel; exceeding either can cause internal contact stress concentration, accelerated wear, or mechanical binding
- **Vibration signature as a diagnostic tool**: because a worn or damaged CV joint can lose its precise homokinetic geometry (through worn grooves, damaged balls, or a collapsed cage), a failing joint often reintroduces measurable velocity fluctuation and associated vibration/clicking noise, particularly noticeable during full-lock turning (for outboard fixed joints) — a widely used practical diagnostic sign in automotive service
- **Torque capacity vs. angle trade-off**: as operating angle increases toward a joint's rated maximum, the effective contact geometry and load distribution across the balls or rollers becomes less favorable, generally reducing the joint's safe continuous torque capacity at large angles compared to its capacity near zero angle, a relationship reflected in manufacturer angle-derated torque curves

### Related Topics

- Universal joints and velocity fluctuation (Hooke's/Cardan joint family)
- Spherical four-bar mechanisms
- Oldham coupling kinematics (parallel-offset alternative)
- Automotive driveline and half-shaft design
- Screw theory and the instantaneous screw axis
- Rolling-element bearing design (ball/groove contact mechanics)