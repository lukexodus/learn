## Grip Force, Stroke, and Repeatability Specification

### Overview

Grip force, stroke, and repeatability are the three primary quantitative specifications that define a mechanical impactive gripper's operating envelope, and they are the specifications most directly used to select or validate a gripper against a given application's part range and process requirements. Grip force determines whether a part can be securely held against expected static and dynamic loads; stroke determines the range of part sizes a given jaw set can physically accommodate; and repeatability determines how consistently the gripper returns a part to the same relative position across cycles, which propagates directly into downstream fixturing and placement tolerance.

### Grip Force

**Definition and Sources**

Grip force is the normal (perpendicular-to-jaw-face) contact force each jaw applies to the part at a specified actuator input (pressure for pneumatic units, current or torque for electric units). Manufacturers typically publish a grip-force-versus-stroke curve or a single rated value at a nominal actuator input, since force is generally not perfectly constant across the full stroke range for angular, cam, and toggle mechanisms.

**Key Points**

- Rated force is not automatically usable force: published grip force figures are typically measured at the jaw or fingertip tip under specific test conditions; the usable holding force for a given application must additionally account for the friction coefficient at the actual fingertip-part interface, which the base grip-force rating does not capture.
- Safety factor application: industry practice generally applies a safety factor (commonly in the range of 2:1 to 4:1 above the calculated minimum holding force) to account for dynamic loads during acceleration/deceleration, vibration, unexpected impacts, and friction coefficient variation over the part's service surface condition. [Inference: the specific safety factor appropriate for a given application depends on payload dynamics, process risk tolerance, and any governing safety standard, and should be derived analytically rather than assumed as a fixed universal number.]
- Dynamic load addition: for a part being accelerated or decelerated by the robot (not just held statically), the effective load the grip force must resist increases by the inertial force component, calculated from the part's mass and the peak acceleration of the robot's motion profile.
- Actuator input dependency: pneumatic grippers' grip force scales with supply pressure (commonly specified at a nominal pressure such as 6 bar / 87 psi, with a derating curve for lower pressures); electric grippers' grip force scales with motor torque/current, which for screw-actuated units may be continuously adjustable in software.
- Force consistency across mechanism types: as established in the discussion of linkage, rack-and-pinion, cam, toggle, and screw actuation mechanisms, rack-and-pinion designs tend toward a flatter force-stroke curve, while cam and toggle designs are engineered for deliberately non-linear force profiles — this must be read directly from the specific product's published curve rather than assumed from gripper category alone.

**Grip Force Calculation Reference**

The minimum required grip force per jaw, accounting for a vertical (gravity-opposing) hold with a safety factor, is commonly expressed as:

$$F_{grip} = \frac{S \cdot m \cdot (g + a) }{n \cdot \mu}$$

Where $S$ is the safety factor, $m$ is part mass, $g$ is gravitational acceleration, $a$ is the peak additional acceleration imposed by the robot's motion profile, $n$ is the number of contact points/jaws, and $\mu$ is the friction coefficient between the fingertip and part surface. [Inference: this is a standard, widely used simplified holding-force model; more rigorous analyses may add terms for grip angle, part center-of-mass offset, or multi-axis acceleration components depending on the specific application's complexity.]

### Stroke

**Definition and Key Points**

Stroke is the total travel distance of each jaw (or the combined change in jaw-to-jaw opening for a two-jaw gripper) from fully open to fully closed, and it directly bounds the range of part dimensions a given jaw/fingertip configuration can grasp.

- Per-jaw versus total stroke: manufacturers may specify stroke as a per-jaw travel distance or as the total change in opening (for a symmetric two-jaw parallel gripper, total opening change is typically twice the per-jaw stroke); this distinction must be checked carefully against the specific datasheet to avoid a factor-of-two sizing error.
- Working range versus mechanical limit: the usable working range for a given part size is the stroke, as constrained by the fingertip geometry, not the gripper body's raw actuator travel — a V-block or contoured fingertip added to the base jaw consumes part of the nominal jaw stroke.
- Trade-off with force and speed: for a fixed actuator size, greater stroke generally comes at the cost of some combination of reduced maximum grip force, increased cycle time, or a larger/heavier gripper body, since more mechanical travel from the same actuator input typically requires greater mechanical advantage trade-offs in the transmission mechanism. [Inference: the specific magnitude of this trade-off is design- and manufacturer-dependent rather than a fixed engineering constant.]
- Stroke and part variability: as previously discussed under internal (expanding) versus external gripping modes, internal gripping is comparatively more sensitive to the stroke range needed to reliably span the smallest-to-largest expected bore diameter, since the retracted finger profile must clear the smallest bore while the expanded profile must still reach the largest.

### Repeatability

**Definition and Key Points**

Repeatability, in a gripper context, is the maximum variation in the final position of a part (or of the jaws themselves) across many repeated grasp cycles under otherwise identical conditions, typically expressed in millimeters (or micrometers for precision applications) at a stated confidence level (commonly the range within which the actual position falls for the great majority of cycles, though the exact statistical basis varies by manufacturer).

- Two distinct repeatability concepts: jaw repeatability (how consistently the jaws themselves return to the same physical position) is distinct from part repeatability (how consistently a part ends up in the same position once grasped), and the latter is generally the more operationally relevant figure but is also influenced by part dimensional tolerance, not the gripper alone.
- Kinematic class influence: as established under parallel-jaw versus angular and pivoting-jaw mechanisms, parallel-jaw (rack-and-pinion) designs are inherently self-centering and tend to exhibit better part-position repeatability across a range of part diameters than angular-jaw designs, whose contact point and effective grasp position shift with part diameter.
- Mechanical wear degradation: repeatability is not a fixed, permanently guaranteed figure — backlash accumulation in linkage pin joints, gear mesh wear in rack-and-pinion units, and cam/follower surface wear all tend to degrade repeatability over the gripper's service life, motivating periodic verification rather than a one-time acceptance test. [Inference: the rate of this degradation depends heavily on duty cycle, load levels, and maintenance practice, and cannot be generalized to a specific number of cycles without manufacturer or empirical data.]
- Fingertip contribution: as discussed under fingertip and jaw insert design, repeatability after an interchangeable fingertip swap depends on the mounting interface's own locating precision (dowel-pinned bolted interfaces generally outperform quick-change plate systems in this respect), meaning the gripper body's rated repeatability figure may not fully capture system-level repeatability once tooling changeover is included.

### Specification Interaction Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Grip Force vs. Stroke — Typical Curve Shapes by Mechanism (svg_diagram)</text>

<line x1="80" y1="260" x2="580" y2="260" stroke="#333" stroke-width="2" />
<line x1="80" y1="260" x2="80" y2="50" stroke="#333" stroke-width="2" />
<text x="330" y="290" text-anchor="middle" font-size="11">Stroke position (open to closed) →</text>
<text x="40" y="155" text-anchor="middle" font-size="11" transform="rotate(-90 40,155)">Grip force →</text>

<line x1="90" y1="150" x2="570" y2="150" stroke="#0066cc" stroke-width="3" />
<text x="500" y="140" font-size="10" fill="#0066cc">Rack-and-pinion (flat)</text>

<path d="M90,240 C 350,235 480,220 570,60" fill="none" stroke="#c00" stroke-width="3" />
<text x="420" y="215" font-size="10" fill="#c00">Toggle (sharp rise near closure)</text>

<path d="M90,220 C 250,190 400,150 570,110" fill="none" stroke="#0a0" stroke-width="3" />
<text x="330" y="175" font-size="10" fill="#0a0">Cam (engineered curve)</text>

<text x="90" y="270" font-size="9">Open</text>

<text x="560" y="270" font-size="9">Closed</text>

</svg>

### Specification Comparison Table

| Specification | Primary Driver | Degrades With | Most Sensitive Gripper Type |
| --- | --- | --- | --- |
| Grip force | Actuator input (pressure/torque), mechanism type, fingertip friction | Fingertip wear, seal/motor wear, incorrect pressure/current setting | Toggle/cam (steep force curves) |
| Stroke | Actuator travel, transmission mechanism, fingertip consumption | N/A (largely fixed mechanically, aside from wear-induced play) | Internal/expanding grippers (tight ID range sensitivity) |
| Repeatability | Kinematic class, joint/gear tolerances, fingertip mounting precision | Pin/gear/cam wear, fingertip interface wear, loose fasteners | Angular-jaw (diameter-dependent contact shift) |

### Verification and Specification Workflow

**Decision Flow (Mermaid)**

```mermaid
flowchart TD
    A[Define part mass, size range, and process dynamics] --> B[Calculate minimum required grip force with safety factor]
    B --> C{Does candidate gripper's rated force at operating pressure/current exceed requirement?}
    C -->|No| D[Reject or increase actuator input / select larger gripper]
    C -->|Yes| E[Check stroke covers full part size range, minus fingertip consumption]
    E --> F{Stroke sufficient across min-to-max part dimension?}
    F -->|No| D
    F -->|Yes| G[Check repeatability spec against downstream fixture/placement tolerance]
    G --> H{Repeatability within tolerance budget?}
    H -->|No| I[Consider parallel-jaw / rack-and-pinion for better self-centering, or add compliant fingertip]
    H -->|Yes| J[Gripper specification accepted for application]
```

### Worked Example

**Example**

A cell must pick a 0.4 kg plastic housing, accelerating it at up to 8 m/s² during pick-and-place motion, using two-point external contact with a friction coefficient of 0.3 at the fingertip-part interface, and must place it into a fixture with a positional tolerance budget of ±0.15 mm.

Applying the grip-force relationship with a safety factor of 3, gravitational acceleration of 9.81 m/s², two contact points, and $\mu = 0.3$:

$$F_{grip} = \frac{3 \times 0.4 \times (9.81 + 8)}{2 \times 0.3} \approx 35.6\ \text{N per jaw}$$

A candidate parallel-jaw rack-and-pinion gripper rated at 45 N per jaw at nominal pneumatic supply pressure exceeds this minimum, satisfying the grip-force requirement with margin. Its published stroke of 20 mm per jaw (40 mm total opening change) comfortably spans the housing's dimensional range once the selected flat-pad fingertips are installed, satisfying the stroke requirement. Its published part repeatability figure of ±0.05 mm, inherent to the self-centering rack-and-pinion mechanism, falls well within the ±0.15 mm fixture tolerance budget, satisfying the repeatability requirement. [Inference: the final accepted design should still be validated with representative test cycles on the actual part and fingertip combination, since published specifications are measured under the manufacturer's test conditions, which may not exactly replicate the target application's fingertip, part surface, or duty cycle.]

**Conclusion**

Grip force, stroke, and repeatability together define whether a mechanical impactive gripper is fit for a given application: grip force (adjusted by an appropriate safety factor for dynamic loading and friction) determines secure holding; stroke determines whether the physical part range can be accommodated once fingertip geometry is accounted for; and repeatability determines whether the resulting part position meets downstream process tolerance. All three specifications interact with the gripper's underlying kinematic class and actuation mechanism, and all three are subject to degradation over the gripper's service life through mechanical wear, making periodic re-verification a standard practice rather than a one-time acceptance step.

**Related Topics**

- Safety factor determination methodologies for dynamic robotic payload handling
- Friction coefficient testing and fingertip material selection for grip force calculations
- Gripper sizing software and manufacturer selection tools
- Preventive maintenance and repeatability drift monitoring for production grippers
- Force-torque sensing integration for closed-loop grip force verification
- Statistical process control (SPC) methods for part-placement tolerance monitoring