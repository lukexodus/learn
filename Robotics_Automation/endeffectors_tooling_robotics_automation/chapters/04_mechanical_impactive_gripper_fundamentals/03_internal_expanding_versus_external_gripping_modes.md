## Internal (Expanding) versus External Gripping Modes

### Overview

Internal and external gripping describe the direction in which a gripper's jaws move relative to the workpiece to establish contact force, independent of the underlying jaw kinematics (parallel, angular, or pivoting). External gripping closes jaws inward onto the outside surface of a part, while internal (expanding) gripping opens jaws outward against an internal bore, hole, or recess. Many commercial impactive grippers are bidirectional, meaning the same actuator and jaw set can be configured or reversed to perform either mode, but the mode selected has direct consequences for finger design, force direction, part stability, and failure behavior.

### External Gripping Mode

**Kinematics and Force Direction**

In external mode, jaws (or fingers mounted to jaws) move toward the gripper's centerline and contact the outer surface of the part. The resulting normal force vectors point inward, toward the part's center of mass, generating a compressive clamp.

**Key Points**

- Force self-reinforcement against gravity: for a part hanging or resting below the gripper, the inward clamping force combined with friction at the jaw-part interface must resist the part's weight; the geometry does not inherently assist in resisting a downward slip the way internal gripping's outward-wedging can in a bore.
- Straightforward fixturing: external gripping is the default choice for parts with accessible outer surfaces — blocks, cylinders, plates, flanges — and requires no access to an internal feature.
- Contact area and finger profiling: custom fingers (V-blocks, flat pads, or contoured inserts matching the part profile) are frequently added to the jaw faces to increase contact area and reduce peak contact stress, especially on delicate or finished surfaces.
- Risk of surface marking or deformation on soft or thin-walled parts, since all clamping reaction force is carried through the outer surface.

### Internal (Expanding) Gripping Mode

**Kinematics and Force Direction**

In internal mode, jaws or expanding fingers move away from the gripper's centerline, outward, and press against the inner wall of a bore, tube, or recessed feature in the part. The resulting normal force vectors point outward, away from the centerline, wedging the fingers against the internal surface.

**Key Points**

- Requires an accessible internal feature: a bore, hole, tube ID, or machined recess of sufficient depth and diameter to accept the retracted (closed) finger profile before expansion.
- Favorable for parts with limited external access: internal gripping is often selected when the part's outer surface is fragile, already finished/coated, oddly shaped, or otherwise unsuitable for external clamping — for example, thin-walled tubes, rings, or bushings where squeezing from the outside would deform the part.
- Load direction consideration: because the expansion force acts radially outward against an internal wall, the part is effectively supported from the inside; vertical retention still depends on friction between finger and bore wall (or a mechanical feature such as a step or shoulder that the finger can hook under), not from the expansion force alone. [Inference: whether friction alone is sufficient depends on bore surface finish, finger material, and part mass, and should be validated per application rather than assumed.]
- Bore diameter tolerance sensitivity: because the closed (retracted) finger diameter must be smaller than the smallest expected bore, and the expanded diameter must reach the largest expected bore reliably, internal gripping is more sensitive to part-to-part bore diameter variation than external gripping is to outer-diameter variation, particularly at small stroke ranges.
- Common in applications handling rings, bearings, pulleys, sleeves, tubular stock, and thin-walled cylindrical parts.

### Comparative Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">External vs. Internal (Expanding) Gripping (svg_diagram)</text>


<text x="150" y="55" text-anchor="middle" font-size="13" font-weight="bold">External Mode</text>

<circle cx="150" cy="150" r="55" fill="#eee" stroke="#333" stroke-width="2" />


<rect x="60" y="135" width="35" height="30" fill="#555" />
<rect x="205" y="135" width="35" height="30" fill="#555" />

<line x1="95" y1="150" x2="115" y2="150" stroke="#c00" stroke-width="3" marker-end="url(#arrowExt)" />
<line x1="205" y1="150" x2="185" y2="150" stroke="#c00" stroke-width="3" marker-end="url(#arrowExt)" />
<text x="150" y="230" text-anchor="middle" font-size="11" fill="#c00">Jaws close inward on outer surface</text>


<text x="480" y="55" text-anchor="middle" font-size="13" font-weight="bold">Internal (Expanding) Mode</text>

<circle cx="480" cy="150" r="70" fill="#eee" stroke="#333" stroke-width="2" />

<circle cx="480" cy="150" r="35" fill="#fff" stroke="#333" stroke-width="2" />


<rect x="450" y="135" width="18" height="30" fill="#555" />
<rect x="492" y="135" width="18" height="30" fill="#555" />

<line x1="465" y1="150" x2="450" y2="150" stroke="#0066cc" stroke-width="3" marker-end="url(#arrowInt)" />
<line x1="495" y1="150" x2="510" y2="150" stroke="#0066cc" stroke-width="3" marker-end="url(#arrowInt)" />
<text x="480" y="245" text-anchor="middle" font-size="11" fill="#0066cc">Fingers expand outward against bore wall</text>
</svg>

### Force and Geometry Comparison

| Attribute | External Gripping | Internal (Expanding) Gripping |
| --- | --- | --- |
| Jaw motion | Inward toward centerline | Outward from centerline |
| Contact surface | Part outer diameter/surface | Part inner bore/recess wall |
| Force vector direction | Compressive, inward | Expansive, outward |
| Access requirement | Outer surface accessible | Internal feature (bore/hole) accessible |
| Sensitivity to part size variation | Moderate (jaw stroke range) | Higher (bore ID tolerance stacking) |
| Typical part types | Blocks, flanges, solid cylinders, plates | Rings, bushings, tubes, thin-walled sleeves |
| Risk of part deformation | Surface marking/crushing on soft OD | Bore wall scoring; less risk to finished OD |
| Retention mechanism | Friction + normal force at OD | Friction at bore wall, optionally aided by a mechanical step/shoulder |

### Selection Workflow

**Decision Flow (Mermaid)**

```mermaid
flowchart TD
    A[Evaluate part geometry] --> B{Does the part have an accessible internal bore or recess?}
    B -->|No| C[External gripping]
    B -->|Yes| D{Is the outer surface fragile, finished, or irregular?}
    D -->|Yes| E[Internal expanding gripping]
    D -->|No| F{Bore ID tolerance tightly controlled across parts?}
    F -->|Yes| E
    F -->|No, high variation| G[Prefer external gripping or re-evaluate finger stroke range]
```

### Worked Example

**Example**

A robotic cell handles two part types on the same line: (1) solid aluminum blocks with a machined, unfinished OD, and (2) thin-walled anodized aluminum bushings with a precision-bored ID and a cosmetically finished OD that must not be marked.

For the blocks, external gripping is straightforward: standard flat or V-profile fingers close onto the OD, and since the surface finish is not cosmetically critical, moderate clamping force and light surface marking are acceptable.

For the bushings, external clamping risks visibly denting or scuffing the anodized finish and could also elastically deform the thin wall enough to distort the precision bore during the weld or press-fit operation immediately following pick-up. An internal expanding gripper is used instead: collapsible fingers are inserted through the bore in a retracted state, then expanded to contact the ID with a controlled, calibrated force set below the wall's elastic deformation threshold. Because the anodized OD is never touched, the finished surface is fully protected. The finger set is qualified against the bushing's ID tolerance band to confirm reliable contact at both tolerance extremes. [Inference: the specific expansion force ceiling that avoids ID distortion is application-dependent and must be derived from the part's wall thickness, material yield behavior, and applicable process specification, rather than assumed from general gripper ratings.]

**Conclusion**

External gripping is the default mode for parts with accessible, non-fragile outer surfaces and is generally more tolerant of part-to-part size variation. Internal (expanding) gripping is selected when an accessible internal feature exists and the outer surface must be protected from clamping forces, at the cost of tighter sensitivity to bore diameter tolerance and a requirement for internal access. Many gripper product lines support both modes on a shared jaw/actuator platform, so the mode decision is often driven by finger and tooling design rather than by gripper body selection alone.

**Related Topics**

- Finger and tooling design for internal versus external contact geometries
- Grip force calculation accounting for load direction, friction coefficient, and safety factor
- Compliant and self-aligning finger inserts for tolerance absorption
- Combination grippers supporting simultaneous internal/external multi-part handling
- Thin-wall and fragile-part handling strategies in gripper selection
- ISO/ASME datum and tolerance stack-up analysis for bore-gripping applications