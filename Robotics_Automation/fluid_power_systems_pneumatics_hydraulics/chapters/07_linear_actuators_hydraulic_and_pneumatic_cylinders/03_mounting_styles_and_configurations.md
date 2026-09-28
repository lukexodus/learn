## Mounting Styles and Configurations


### Overview

Cylinder mounting style determines how a cylinder is physically attached to the machine structure and how the reaction forces from actuation are transmitted into that structure. Correct mounting selection is not merely a matter of physical fit — it directly determines whether the cylinder experiences pure axial loading (as designed) or damaging side-loading, and whether the mounting can accommodate any angular motion inherent in the application's load path. Mismatched mounting selection is a common root cause of premature rod, seal, and bearing wear.

### Fundamental Mounting Categories

```mermaid
flowchart TD
    A[Cylinder Mounting Styles] --> B[Fixed/Rigid Mounts]
    A --> C[Pivoting Mounts]
    B --> D[Foot Mount]
    B --> E[Flange Mount]
    B --> F[Side Lug/Tapped Mount]
    C --> G[Trunnion Mount]
    C --> H[Clevis Mount]
    C --> I[Spherical Bearing/Eye Mount]
```

### Fixed (Rigid) Mounting Styles

#### Foot Mount

The cylinder tube incorporates feet — flat mounting brackets, typically at each end or along the tube length — that bolt directly to a stationary supporting structure. This is among the simplest and most common mounting arrangements.

**Application characteristics**: Suited to applications where the cylinder's axis of travel remains fixed and aligned with the load path throughout the full stroke, with no angular movement required between the cylinder body and its mounting surface. Any misalignment between the cylinder's mounting and the load's actual line of travel introduces side-loading on the rod, which is not accommodated by this rigid mounting style.

#### Flange Mount

A flange (a flat plate, typically with a bolt pattern) is integrated at either the cap end (head flange) or rod end (rod-end flange) of the cylinder, allowing the cylinder to be bolted directly to a mating flat surface on the machine structure.

**Application characteristics**: Provides a very rigid, compact mounting connection, often preferred where the cylinder is mounted in-line with a fixed structural member and space constraints favor a flange's compact footprint over foot mount brackets extending along the tube length. Like foot mounts, flange mounts assume the load path remains axially aligned with the cylinder throughout the stroke.

#### Side Lug / Tapped Mount

Mounting lugs or tapped holes positioned along the side of the cylinder tube, allowing bolted attachment from the side rather than the end (flange) or bottom (foot).

**Application characteristics**: Offers an alternative rigid mounting geometry where space constraints or structural access favor side attachment over foot or flange configurations, while sharing the same fundamental requirement for axial load alignment as other rigid mounting styles.

**Key Points**

- Fixed/rigid mounting styles (foot, flange, side lug) are appropriate only where the load path remains consistently aligned with the cylinder's axis throughout the full stroke, since these mounts provide no accommodation for angular movement.
- Using a rigid mount in an application with inherent angular load movement (such as a pivoting lift arm) introduces side-loading on the piston rod and seals as the load angle changes through the stroke, accelerating wear and risking premature rod bending or seal failure.

### Pivoting Mounting Styles

#### Trunnion Mount

Trunnion pins — cylindrical projections — extend from opposite sides of the cylinder body (commonly positioned at the cap end, though center-trunnion and rod-end trunnion variants also exist), seating into corresponding bearing supports on the machine structure. This allows the entire cylinder body to pivot around the trunnion axis as the application's load angle changes through the stroke.

```mermaid
flowchart LR
    A[Trunnion Pins on Cylinder Body] --> B[Seat in Bearing Supports on Machine Structure]
    B --> C[Cylinder Body Pivots Freely on Trunnion Axis]
    C --> D[Cylinder Self-Aligns with Changing Load Angle Through Stroke]
```

**Application characteristics**: Well suited to applications where the load path angle changes throughout the stroke but the cylinder itself (rather than just the rod end) needs to physically swing to track that changing angle — common in lift, tilt, and dump mechanisms where the cylinder body must follow the arc of the mechanism it drives.

**Trunnion position considerations**: The trunnion's position along the cylinder length (cap-end trunnion vs. center trunnion) affects the bending moment and side-loading characteristics on the tube under off-axis loading; center trunnion mounting is sometimes specifically selected to minimize bending stress on the tube in applications with substantial side-loading tendencies, though this depends on the specific application's load geometry. [Inference — the specific choice between trunnion positions is an application-specific structural engineering decision, and general guidance here should not substitute for a proper mounting stress analysis in critical or high-load applications.]

#### Clevis Mount

A clevis — a U-shaped bracket with a pin — is provided at the rod end (rod clevis), and often at the cap end as well (cap clevis or cylinder clevis), allowing the entire cylinder to pivot freely at both connection points as the mechanism moves through its range of motion.

```mermaid
flowchart LR
    A[Cap-End Clevis Pinned to Fixed Structure] --> B[Cylinder Free to Pivot at Cap End]
    C[Rod-End Clevis Pinned to Moving Load] --> D[Cylinder Free to Pivot at Rod End]
    B --> E[Cylinder Body Self-Aligns Along Changing Load Path Angle]
    D --> E
```

**Application characteristics**: Provides pivoting freedom at both ends of the cylinder, well suited to applications with significant angular motion throughout the stroke where both the cylinder's fixed-end attachment point and its load-end attachment point need to accommodate changing angles — common in lift arms, loader buckets, and similar linkage mechanisms where the geometry inherently requires the cylinder to swing as the linkage moves.

#### Spherical Bearing / Eye Mount

A spherical (self-aligning) bearing is incorporated into the mounting eye at one or both ends, providing not only pivoting rotation in the primary plane of motion (as a simple pin/clevis joint provides) but also a degree of accommodation for slight misalignment in other planes, reducing binding or excessive wear if the mounting geometry is not perfectly aligned.

**Key Points**

- Trunnion and clevis mounts are specifically designed to accommodate angular load path motion by allowing the cylinder body itself to pivot, avoiding the side-loading that would occur if a rigid mount were forced into an application with inherent angular movement.
- Clevis mounting (pivoting at both ends) accommodates more complex angular motion than trunnion mounting (pivoting at one axis), and is generally selected where both ends of the cylinder's attachment need to track changing angles through the stroke.
- Spherical bearing mounts add tolerance for minor misalignment beyond the primary pivot plane, useful in applications where perfect mounting alignment is difficult to guarantee or maintain over time.

### Consequences of Mounting/Application Mismatch

```mermaid
flowchart TD
    A[Rigid Mount Used with Angular Load Path] --> B[Load Angle Changes Through Stroke]
    B --> C[Cylinder Cannot Pivot to Track Angle Change]
    C --> D[Side-Loading Forced Onto Piston Rod]
    D --> E[Accelerated Rod Seal Wear]
    D --> F[Accelerated Piston Bearing Band Wear]
    D --> G[Risk of Rod Bending or Scoring]
```

**Example**

A dump trailer mechanism uses a cylinder to tilt the trailer bed, where the cylinder's angle relative to both the trailer frame (fixed end) and the bed (moving end) changes substantially as the bed rises through its arc of travel. Installing this cylinder with a rigid foot mount (assuming, incorrectly, that a simple axial push application does not require pivoting accommodation) would force the cylinder to resist the changing load angle through pure rod deflection and seal-level side-loading rather than allowing the whole cylinder body to swing with the mechanism, likely causing accelerated rod seal wear, uneven piston bearing band wear, and potentially rod bending over repeated cycles. The correct mounting choice — a clevis mount at both cap and rod ends, allowing the cylinder to freely pivot and track the changing angle throughout the stroke — avoids this forced side-loading entirely, since the cylinder body itself accommodates the angular change rather than the internal components absorbing it.

**Key Points**

- Mounting style selection should be driven by the application's actual load path geometry — specifically, whether the angle between the cylinder and its load/support points remains constant or changes through the stroke.
- A constant, axially-aligned load path favors rigid mounting (foot, flange, side lug); a load path with inherent angular change favors pivoting mounting (trunnion, clevis).
- Mismatched mounting selection is a common, often overlooked root cause of premature cylinder wear and failure that can be misdiagnosed as a seal quality or fluid contamination issue when the underlying cause is actually incorrect mounting geometry forcing side-loading onto components not designed to bear it.

### Selection Summary

| Mounting Style | Pivoting Capability | Typical Load Path | Common Applications |
| --- | --- | --- | --- |
| Foot mount | None | Fixed, axially aligned | General fixed installations, linear actuation with no angle change |
| Flange mount | None | Fixed, axially aligned | Compact in-line mounting to structural members |
| Side lug/tapped | None | Fixed, axially aligned | Space-constrained rigid mounting |
| Trunnion mount | Single-axis pivot at cylinder body | Changing angle, cylinder body must swing | Lift, tilt, dump mechanisms |
| Clevis mount (both ends) | Pivot at both cap and rod ends | Significantly changing angle at both connection points | Loader arms, buckets, linkage mechanisms |
| Spherical bearing/eye | Pivot plus minor multi-plane misalignment tolerance | Changing angle with potential minor misalignment | Applications where perfect alignment is difficult to guarantee |

**Key Points**

- The fundamental selection question is whether the load path angle relative to the cylinder changes through the stroke; a "yes" answer points toward pivoting mounting styles, while a "no" answer allows rigid mounting styles.
- Mounting style should be determined during initial machine/circuit design based on the mechanism's kinematics, not retrofitted after wear problems emerge, since correcting a mismatched mounting choice after installation typically requires significant machine redesign rather than a simple component swap.

### Related Topics

- Cylinder construction and components
- Single acting versus double acting cylinders
- Cylinder force, speed, and area calculations
- Seal types and materials for hydraulic and pneumatic cylinders
- Cylinder cushioning and end-of-stroke control
- Buckling and column strength in extended cylinder rods