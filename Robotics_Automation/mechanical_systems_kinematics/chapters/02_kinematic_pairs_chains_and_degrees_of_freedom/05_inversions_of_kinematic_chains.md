## Inversions of Kinematic Chains

### Overview

A **kinematic inversion** is the process of obtaining a different mechanism from a given kinematic chain by fixing a different link as the ground (frame) link, while keeping the chain's link lengths, joint types, and topology unchanged. Because the relative motion between all links in a kinematic chain is independent of which link is fixed, every inversion of a chain retains the same **relative** motion between any two links — but the **absolute** motion of each link (as observed from the fixed frame) changes completely, producing mechanisms with distinct practical behaviors and applications.

This is a foundational concept because it explains why a small number of basic kinematic chains (four-bar, slider-crank, double-slider) give rise to a very large number of practically distinct mechanisms used across mechanical engineering.

---

### The Governing Principle

**Key Points**

- [Confirmed] The number of possible inversions of a kinematic chain equals the number of links in the chain, since any one of the $n$ links can be selected as the fixed (ground) link.
- [Confirmed] Relative motion between any two links in the chain is identical across all inversions — inversion only changes which link is stationary relative to an external observer, not the internal kinematic relationships (loop-closure equations, coupler curves relative to adjacent links, etc.).
- Mobility ($M$, computed via the Grübler/Kutzbach criterion) is unchanged by inversion, since the criterion depends only on link count and joint types/count, not on which link is grounded.

---

### Inversions of the Four-Bar Chain

The four-bar chain has 4 links, so it admits exactly **4 inversions**. Its inversions are classified using **Grashof's criterion**, based on the link lengths: let $s$ = shortest link, $l$ = longest link, $p, q$ = the two intermediate links. The chain is **Grashof** (permits full rotation of at least one link) if:

$$s + l \leq p + q$$

**The Four Grashof Inversions**

| Fixed Link | Mechanism Name | Behavior |
| --- | --- | --- |
| Link adjacent to shortest, shortest is input | **Crank-rocker** | Shortest link rotates fully; opposite link oscillates (rocks) |
| Shortest link itself | **Double-crank (drag-link)** | Both links adjacent to the shortest rotate fully |
| Link adjacent to shortest, shortest is coupler | **Rocker-crank** | Same physical mechanism as crank-rocker, roles of input/output swapped |
| Link opposite the shortest | **Double-rocker** | Neither link adjacent to ground rotates fully; both oscillate, while the shortest link (now the coupler) makes full rotations |

**Example: Crank-Rocker Application**

The crank-rocker inversion is the operating principle of a **sewing machine needle-bar mechanism** and many **oscillating fan** mechanisms: continuous rotary input (motor-driven crank) is converted to oscillating (back-and-forth) output motion at the rocker.

**Key Points**

- [Confirmed] If the Grashof condition $s + l \leq p + q$ is *not* satisfied (a **non-Grashof** chain), all four inversions produce only **double-rocker** behavior — no link can achieve full rotation relative to any other, regardless of which link is grounded.
- [Confirmed] For a Grashof chain, exactly two of the four inversions produce a crank-rocker (differing only in which crank-adjacent link is chosen as input vs. coupler), one produces a double-crank, and one produces a double-rocker.

```mermaid
flowchart TD
    A[Four-Bar Kinematic Chain - 4 links] --> B[Fix Link 1]
    A --> C[Fix Link 2 - shortest]
    A --> D[Fix Link 3]
    A --> E[Fix Link 4]
    B --> B1[Crank-Rocker]
    C --> C1[Double-Crank / Drag-Link]
    D --> D1[Rocker-Crank]
    E --> E1[Double-Rocker]
```

---

### Inversions of the Slider-Crank Chain

The slider-crank chain also has 4 links (crank, connecting rod, slider, and the frame/ground), giving **4 inversions**, each with distinct and historically significant mechanical applications.

**Inversion 1 — Ground link fixed (standard slider-crank):** The frame is fixed; the crank rotates, driving the slider in reciprocating linear motion via the connecting rod.

- **Application:** Internal combustion engines, reciprocating compressors, and pumps.

**Inversion 2 — Crank fixed:** The link that was the crank in the standard inversion becomes the new fixed link; the former ground link now rotates about the (now-fixed) crank pin.

- **Application:** The **Whitworth quick-return mechanism**, used in shaping machines, where the forward (cutting) stroke and return stroke of the tool occur at different angular velocities of the driving crank, producing a fast return stroke to improve machining cycle time.

**Inversion 3 — Connecting rod fixed:** The connecting rod becomes the fixed link.

- **Application:** The **oscillating cylinder engine**, historically used in some steam engines and toy/model engines, where the cylinder itself oscillates about a fixed pivot as the piston reciprocates within it.

**Inversion 4 — Slider fixed:** The slider becomes the fixed link, and the frame (originally fixed) now moves.

- **Application:** The **hand pump mechanism** (jack/well pump), where the fixed "slider" is effectively the pump barrel/handle pivot arrangement, and rotating the crank produces the pumping stroke; also used in some **Gnome rotary aero-engine** historical designs, where the cylinders rotated around a fixed crankshaft.

| Inversion | Fixed Link | Mechanism | Primary Application |
| --- | --- | --- | --- |
| 1st | Frame | Standard slider-crank | IC engines, compressors, pumps |
| 2nd | Crank | Whitworth quick-return mechanism | Shaping/slotting machines |
| 3rd | Connecting rod | Oscillating cylinder engine | Steam engines, toy engines |
| 4th | Slider | Rotary/hand-pump mechanism | Hand pumps, historical rotary engines |

**Example: Time-Ratio in the Whitworth Quick-Return Mechanism**

The defining practical benefit of Inversion 2 is an asymmetric **time ratio** between the cutting (forward) stroke and the return stroke. If $\beta$ is the crank angle swept during the cutting stroke and $(360° - \beta)$ is swept during the return stroke, the time ratio is:

$$\text{Time Ratio} = \frac{\beta}{360° - \beta}$$

Since the crank rotates at constant angular velocity, arranging the mechanism geometry so $\beta > 180°$ (cutting stroke) means the return stroke sweeps a smaller angle in the same rotational speed — completing faster and reducing non-productive machining time.

```mermaid
flowchart TD
    A[Slider-Crank Chain - 4 links] --> B[Fix Frame]
    A --> C[Fix Crank]
    A --> D[Fix Connecting Rod]
    A --> E[Fix Slider]
    B --> B1[Standard Slider-Crank: IC Engine]
    C --> C1[Whitworth Quick-Return Mechanism]
    D --> D1[Oscillating Cylinder Engine]
    E --> E1[Rotary/Hand-Pump Mechanism]
```

---

### Inversions of the Double-Slider Chain

The double-slider chain (also 4 links: two sliders, a coupler, and the frame, connected via two prismatic pairs and two revolute pairs) yields distinct mechanisms depending on which link is fixed.

| Fixed Link | Mechanism | Application |
| --- | --- | --- |
| Frame (link with both slider guideways) | **Elliptical trammel (Scotch yoke variant)** | Traces an ellipse; used in ellipse-drawing tools and some scotch-yoke actuators |
| One of the sliders | **Scotch yoke mechanism** | Converts rotary motion to pure sinusoidal linear motion |
| The coupler link | **Oldham coupling** | Transmits rotation between two parallel, offset (non-collinear) shafts at constant angular velocity |

**Example: Oldham Coupling**

The Oldham coupling inversion is widely used in industrial power transmission specifically because it transmits rotary motion between two shafts whose axes are parallel but laterally offset, while maintaining a constant velocity ratio of exactly 1:1 between input and output shafts — a direct practical consequence of this chain's loop-closure geometry under this particular inversion.

---

### Why Inversions Matter in Mechanism Design

**Key Points**

- [Confirmed] Inversion allows engineers to select the specific mechanical behavior needed (continuous rotation, oscillation, quick-return asymmetry, or constant-velocity offset transmission) from a single, well-understood chain topology, rather than needing to design and analyze an entirely new chain for each behavior.
- [Confirmed] Because relative motion is invariant under inversion, the **coupler curve** (path traced by a point on the coupler link relative to its two adjacent links) is identical in shape across inversions — only its absolute orientation and position in the fixed frame differ. This property is exploited in coupler-curve-based mechanism synthesis (e.g., straight-line linkages such as the Watt or Chebyshev linkage), since a synthesized coupler curve remains valid regardless of which inversion is ultimately built.
- Selecting an inversion is typically driven by which link is most practical to ground given real-world constraints (available mounting structure, desired input type, desired output motion character) rather than by kinematic necessity, since all inversions are kinematically equivalent in relative-motion terms.

**Related Topics**

- Grashof's criterion and four-bar linkage classification
- Kinematic chains and closed versus open loops
- Coupler curve synthesis (Watt, Chebyshev, Roberts linkages)
- Quick-return mechanisms in machine tool design
- Grübler and Kutzbach mobility criteria
- Straight-line motion generation mechanisms