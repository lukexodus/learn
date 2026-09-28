## Two-Jaw, Three-Jaw, and Multi-Jaw Configurations

### Overview

Mechanical (impactive) grippers are further classified by their **jaw count and arrangement**, which determines the grasp's centering behavior, achievable contact geometry, and suitability for different part shapes. This section examines the three dominant jaw-count configurations — two-jaw, three-jaw, and multi-jaw (four or more) — building on the impactive prehension physics and force-closure principles established earlier.

```mermaid
flowchart TD
    A[Jaw-Count Configuration (svg_diagram)] --> B[Two-Jaw]
    A --> C[Three-Jaw]
    A --> D[Multi-Jaw - 4+]
    B --> B1[Parallel or angular motion]
    C --> C1[Centric, radially symmetric]
    D --> D1[High-DOF or high-stability specialty grasps]
```

### Two-Jaw Configurations

**Definition:** the most common industrial gripper configuration, using two opposing jaw members driven by a single actuator through a synchronizing mechanism (rack-and-pinion, wedge/cam, or toggle linkage), such that both jaws move symmetrically toward or away from a common centerline.

**Motion sub-types:**

- **Parallel-jaw:** both jaws translate linearly along parallel paths, maintaining constant jaw-face orientation throughout the stroke — the dominant type for handling parts with flat or parallel-sided features, since jaw-face orientation does not change as the gripper opens/closes
- **Angular (pivoting) jaw:** jaws rotate about a fixed pivot axis rather than translating linearly, producing an arc-shaped closing motion — often lower-cost and mechanically simpler than parallel-jaw designs, but jaw-face angle changes through the stroke, which can affect contact geometry and is generally less suited to parts requiring consistent parallel-face contact across a range of part sizes

**Force-closure characteristics:** as established in the impactive prehension physics material, a two-jaw gripper holding purely by friction (no geometric enclosure) requires:

$$F_c \geq \frac{mg}{2\mu}$$

with the load shared symmetrically between exactly two contact points. This is the simplest possible force-closure geometry, and its stability analysis is correspondingly the most straightforward of the three configurations — but it also provides the least inherent resistance to torque about the gripper's own approach axis (a two-point contact geometry can allow the part to rotate about the line connecting the two contact points unless jaw surface friction or geometric features specifically resist this).

**Best-suited part geometries:** rectangular, cylindrical (when jaw faces are V-shaped or contoured to the cylinder), or otherwise bilaterally symmetric parts where two opposing flat or matched-contour surfaces are available.

### Three-Jaw (Centric) Configurations

**Definition:** three jaws arranged at 120° intervals around a central axis, synchronized by a single actuator (commonly via a scroll/spiral cam mechanism) so that all three jaws move radially inward or outward simultaneously and symmetrically.

**Centering behavior:** the defining advantage of the three-jaw configuration is **automatic self-centering** — because all three jaws move symmetrically toward the central axis at equal radial rates, a round or otherwise rotationally-appropriate part is automatically centered on the gripper's axis regardless of its exact diameter within the jaw's stroke range, without requiring the part to be pre-positioned to a specific offset. This is a significant practical advantage over two-jaw designs when grasping cylindrical stock (rods, tubes, round billets) where precise centering matters for downstream process accuracy (e.g., feeding a part into a machine tool chuck, or positioning a round part for a subsequent coaxial operation).

**Force-closure characteristics:** three contact points spaced 120° apart provide inherently more resistance to rotational disturbance about the grasp axis than a two-point configuration, and the load is distributed across three contact zones rather than two, generally reducing peak contact stress per jaw for a given total clamping force — though the specific stress distribution depends on jaw geometry and part contact area, not purely on jaw count.

**Best-suited part geometries:** cylindrical or otherwise rotationally symmetric parts (round stock, bottles, cans, some fasteners) where self-centering is valuable; less naturally suited to rectangular or irregular parts, since the 120°-symmetric jaw arrangement does not match a non-rotationally-symmetric part's geometry as naturally as a two-jaw parallel configuration matched to flat opposing faces.

### Multi-Jaw (Four or More) Configurations

**Definition:** gripper designs incorporating four or more independently or synchronously actuated jaw members, used either for enhanced grasp stability on specific geometries or for dexterous, reconfigurable grasping when jaws are independently controllable rather than rigidly synchronized.

**Sub-categories:**

**Synchronized four-jaw (or more) centric grippers:** analogous in principle to the three-jaw centric design but with additional jaw members for increased contact points and correspondingly finer force distribution — used where even lower peak contact stress or a more evenly distributed grip is required, or where the part geometry (e.g., square or hexagonal stock) benefits from a matching jaw count.

**Independently actuated multi-finger grippers:** each jaw/finger has its own actuator (or, in underactuated designs, shares actuation but retains independent passive compliance per finger, as discussed in the rigid/compliant/soft classification), enabling the gripper to achieve grasp configurations beyond what a rigidly synchronized jaw set can produce — this is the mechanical basis of the dexterous, multi-DOF effector category discussed in the degrees-of-freedom allocation material, allowing in-hand reconfiguration and adaptation to varied part geometry within a single tool.

**Trade-offs of increasing jaw count:**

| Jaw Count | Centering Behavior | Contact Stress Distribution | Part-Geometry Flexibility | Control/Mechanical Complexity |
| --- | --- | --- | --- | --- |
| Two-jaw | None inherent (unless geometric feature added) | Concentrated at 2 points | High for bilaterally symmetric parts | Lowest |
| Three-jaw | Automatic self-centering for round parts | Distributed at 3 points, 120° apart | Best for rotationally symmetric parts | Low to moderate |
| Four+ synchronized | Self-centering, finer distribution | Distributed across 4+ points | Good for matching rotationally symmetric or regular polygonal parts | Moderate |
| Four+ independently actuated | Configurable per-finger, not fixed by mechanism | Fully adjustable per finger | Highest — adapts to irregular geometry | Highest |

### Selection Considerations

**[Inference]** the choice of jaw count is driven primarily by the target part's symmetry and the value of self-centering to the downstream process, rather than jaw count alone being inherently "better" — a two-jaw parallel gripper remains the correct choice for rectangular or flat-sided parts even though three- and four-jaw configurations offer self-centering, since that self-centering advantage is irrelevant (or even geometrically inapplicable) to a non-rotationally-symmetric part.

- **Choose two-jaw** when the part has flat, parallel, or bilaterally symmetric features and self-centering is not required (e.g., positioning is already established by a fixture or vision system)
- **Choose three-jaw** when handling round or rotationally symmetric stock where automatic centering on the gripper's own axis simplifies downstream positioning
- **Choose synchronized multi-jaw (4+)** when part geometry specifically matches a higher-order symmetry (square, hexagonal stock) or when distributing load across more contact points reduces per-jaw contact stress below an acceptable threshold for a fragile part
- **Choose independently actuated multi-finger** when the part population is geometrically varied and in-hand reconfiguration or compliant adaptation (per the adaptive-tooling and dexterous-DOF material) is needed within a single tool rather than swapping jaw inserts or tools

### Illustrative Example

A machine-tending cell loading round bar stock into a lathe chuck uses a three-jaw centric gripper specifically because the self-centering behavior ensures each bar is picked up coaxial with the gripper's own axis regardless of minor diameter variation between bar stock lots — critical because the subsequent chucking operation requires the part to already be closely aligned to the machine's spindle axis. A separate station in the same cell handling rectangular fixture plates instead uses a two-jaw parallel gripper, since the plates' flat parallel sides are naturally suited to parallel-jaw contact and the plates arrive already correctly oriented from an upstream fixture, making self-centering unnecessary.

**Key Points**

- Two-jaw grippers (parallel or angular motion) are the simplest and most common configuration, best suited to bilaterally symmetric parts with flat or matched-contour faces
- Three-jaw centric grippers provide automatic self-centering for round or rotationally symmetric parts through synchronized 120°-spaced radial motion, valuable when downstream processes require coaxial alignment
- Multi-jaw (4+) configurations either extend the synchronized centering principle for finer contact-stress distribution or, when independently actuated, provide dexterous per-finger reconfiguration for varied part geometry
- Jaw-count selection should be driven by part symmetry and whether self-centering or per-finger adaptability provides genuine process value, not by an assumption that more jaws are unconditionally superior

**Related Topics**

- Scroll/spiral cam synchronization mechanisms for centric gripper actuation
- Contact stress distribution analysis across multi-point grasps
- Underactuated independently-compliant multi-finger gripper design
- Machine-tending part alignment requirements for chucking operations
- Jaw insert and finger-pad material selection for contact stress management
- Force-closure stability analysis across varying jaw-count configurations