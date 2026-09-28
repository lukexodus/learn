## Power Screw Efficiency

### Overview

Power screw efficiency quantifies how much of the input work applied to rotate a power screw is converted into useful axial (linear) work output, with the remainder dissipated as friction at the thread interface (and, where present, at a thrust collar or bearing). This topic applies the thread geometry and terminology established under screw thread forms and terminology — particularly lead, pitch diameter, and helix angle — to derive the torque-force relationships governing power screw operation and to quantify the efficiency losses inherent in threaded power transmission.

### Torque-Force Relationship for Raising a Load

**Key Points**

- A power screw raising an axial load $F$ requires an applied torque $T_R$ (torque to raise) that overcomes both the useful work of lifting the load and the friction work at the thread interface, modeled as an inclined-plane problem wrapped around the screw's pitch-diameter circumference.
- For a square-thread power screw (thread flanks perpendicular to the axis, per screw thread forms and terminology), the torque to raise a load is:

$$T_R = \frac{F D_p}{2}\left(\frac{l + \pi\mu D_p}{\pi D_p - \mu l}\right)$$

equivalently expressed using helix angle $\lambda$ (where $\tan\lambda = l/(\pi D_p)$):

$$T_R = \frac{F D_p}{2}\left(\frac{\tan\lambda + \mu}{1 - \mu\tan\lambda}\right)$$

where $\mu$ is the coefficient of friction at the thread interface, $D_p$ is pitch diameter, and $l$ is lead.

- For an **Acme or other angled-flank thread**, the friction term is modified to account for the additional normal force from the angled flank (a wedging-type effect analogous in principle to the V-belt groove correction developed under v-belt and timing belt drives, though the mechanical context differs): $\mu$ is effectively replaced by $\mu / \cos\alpha_n$, where $\alpha_n$ is the flank half-angle (or an equivalent normal-thread-angle term, depending on the specific derivation convention used), reflecting that angled flanks increase effective friction force for a given coefficient of friction, similarly reducing efficiency relative to an equivalent square thread as noted under screw thread forms and terminology.

### Torque-Force Relationship for Lowering a Load

**Key Points**

- Lowering a load with a power screw (torque to lower, $T_L$) generally requires **less** torque than raising, since gravity now assists the motion in the direction friction must be overcome:

$$T_L = \frac{F D_p}{2}\left(\frac{\pi\mu D_p - l}{\pi D_p + \mu l}\right)$$

or equivalently: $T_L = \dfrac{FD_p}{2}\left(\dfrac{\mu - \tan\lambda}{1+\mu\tan\lambda}\right)$

- The sign and magnitude of $T_L$ relative to zero is the basis of the **self-locking condition**: if $\mu > \tan\lambda$, $T_L$ is positive, meaning torque must still be applied (in the lowering direction) to lower the load — the screw is self-locking and will not back-drive under load alone. If $\mu < \tan\lambda$, $T_L$ becomes negative, meaning the screw will spontaneously unwind and lower the load without any applied torque — the screw is **not** self-locking (self-locking condition and its detailed threshold derivation is addressed as a dedicated topic building on this efficiency framework).

### Overall Efficiency

**Key Points**

- Power screw efficiency $\eta$ is defined as the ratio of ideal (frictionless) torque required to raise the load to the actual torque required with friction present:

$$\eta = \frac{F \cdot l / (2\pi)}{T_R} = \frac{\tan\lambda(1-\mu\tan\lambda)}{\tan\lambda+\mu}$$

(for the square-thread case; the Acme/angled-thread case substitutes the modified friction term as noted above).

- Efficiency is a function of **both** helix angle $\lambda$ and friction coefficient $\mu$ — for a fixed $\mu$, efficiency generally rises with increasing helix angle up to an optimum point, then declines again at very high helix angles, since at very steep helix angles the geometry itself becomes increasingly inefficient even as friction's relative contribution changes.
- **Increasing lead** (for a fixed pitch diameter) increases helix angle and, up to the optimum point noted above, generally increases efficiency — this is one practical motivation for multi-start threads in power screw applications specifically requiring higher efficiency, since multi-start threads increase lead without requiring a coarser (weaker, larger) individual thread pitch (see screw thread forms and terminology).
- Typical square-thread power screw efficiencies, [Inference] as generally reported in mechanical design references for moderate friction coefficients and practical helix angles, commonly fall in a range on the order of $30\%$ to $60\%$, with Acme threads generally somewhat lower than an equivalent square thread due to the angled-flank friction penalty, though the specific efficiency for any real design should be calculated directly from the governing equations above using the actual lead, pitch diameter, and friction coefficient for that design rather than assumed from a general range.

### Effect of Collar Friction

**Key Points**

- Many power screw applications (e.g., a screw jack) include a **thrust collar** or bearing surface against which the load reacts axially while the screw rotates, introducing an **additional friction torque** beyond the thread-friction torque already accounted for in $T_R$ and $T_L$ above.
- Collar friction torque is commonly approximated as:

$$T_c = \frac{F\mu_c D_c}{2}$$

where $\mu_c$ is the collar friction coefficient (which may differ from the thread friction coefficient $\mu$, depending on materials and lubrication at each interface) and $D_c$ is the effective collar friction diameter (often taken as a mean diameter of the annular collar contact area).

- **Total torque to raise** including collar friction: $T_{R,total} = T_R + T_c$, and total efficiency is correspondingly reduced relative to the thread-only calculation, since the useful output work is unchanged while additional friction work is introduced.
- **Anti-friction thrust bearings** (ball or roller thrust bearings) are commonly substituted for a plain thrust collar specifically to reduce this additional friction contribution and improve overall system efficiency, at increased component cost and complexity — a common design trade-off in power screw system design. [Inference] The specific efficiency improvement from substituting an anti-friction bearing depends on the relative friction coefficients of the plain collar versus the bearing under the specific load and speed conditions, and should be evaluated for the specific application rather than assumed as a fixed universal improvement.

### Worked Example

Given: A square-thread power screw has pitch diameter $D_p = 25\ \text{mm}$, lead $l = 5\ \text{mm}$ (single-start, $5\ \text{mm}$ pitch), thread friction coefficient $\mu = 0.12$, collar friction coefficient $\mu_c = 0.10$, collar mean diameter $D_c = 40\ \text{mm}$, raising a load $F = 5000\ \text{N}$.

**Helix angle:**

$$\tan\lambda = \frac{l}{\pi D_p} = \frac{5}{\pi\times25} = \frac{5}{78.54} \approx 0.0637 \implies \lambda \approx 3.64°$$

**Torque to raise (thread only):**

$$T_R = \frac{FD_p}{2}\left(\frac{\tan\lambda+\mu}{1-\mu\tan\lambda}\right) = \frac{5000\times0.025}{2}\left(\frac{0.0637+0.12}{1-0.12\times0.0637}\right)$$



$$= 62.5 \times \left(\frac{0.1837}{0.9924}\right) \approx 62.5 \times 0.1851 \approx 11.57\ \text{N·m}$$

**Collar friction torque:**

$$T_c = \frac{F\mu_c D_c}{2} = \frac{5000\times0.10\times0.040}{2} = \frac{20}{2} = 10.0\ \text{N·m}$$

**Total torque to raise:**

$$T_{R,total} = 11.57 + 10.0 = 21.57\ \text{N·m}$$

**Ideal (frictionless) torque:**

$$T_{ideal} = \frac{Fl}{2\pi} = \frac{5000\times0.005}{2\pi} = \frac{25}{6.283} \approx 3.98\ \text{N·m}$$

**Overall efficiency (including collar):**

$$\eta = \frac{T_{ideal}}{T_{R,total}} = \frac{3.98}{21.57} \approx 0.1845 \approx 18.5\%$$

**Output:** This particular design achieves only about $18.5\%$ overall efficiency — notably lower than the general $30$–$60\%$ range cited above for thread friction alone — because **collar friction ($10.0\ \text{N·m}$) actually exceeds the thread friction contribution** in this specific case, illustrating that collar friction can be the dominant efficiency loss in a power screw system and should never be neglected in a complete efficiency analysis, particularly for designs using a plain (non-anti-friction) thrust collar as modeled here.

### Diagram: Torque Components in Raising a Load

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340">
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Power Screw Torque Components (svg_diagram)</text>

<rect x="290" y="60" width="50" height="200" fill="none" stroke="#333" stroke-width="2" />
<text x="315" y="50" font-size="10" text-anchor="middle" font-family="sans-serif">Applied torque T</text>

<path d="M 290,90 L 340,110 L 290,130 L 340,150" fill="none" stroke="#2266cc" stroke-width="1.5" />
<text x="420" y="120" font-size="10" font-family="sans-serif" fill="#2266cc">Thread friction torque component</text>
<text x="420" y="136" font-size="9" font-family="sans-serif" fill="#2266cc">(depends on mu, helix angle lambda)</text>

<line x1="315" y1="60" x2="315" y2="20" stroke="#cc4422" stroke-width="3" />
<text x="315" y="10" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#cc4422">F (raised load)</text>

<rect x="260" y="260" width="110" height="20" fill="none" stroke="#118844" stroke-width="2.5" />
<text x="420" y="275" font-size="10" font-family="sans-serif" fill="#118844">Thrust collar friction torque Tc</text>
<text x="420" y="291" font-size="9" font-family="sans-serif" fill="#118844">(independent of thread geometry)</text>

<text x="315" y="320" font-size="9" text-anchor="middle" font-family="sans-serif">Total torque = ideal (lifting) + thread friction + collar friction</text>

</svg>

### Efficiency Analysis Flow

```mermaid
flowchart TD
    A[Define load F, pitch diameter Dp, lead l, thread friction mu] --> B[Compute helix angle: tan(lambda) = l / (pi Dp)]
    B --> C[Compute torque to raise Tr using thread-form-specific equation]
    C --> D{Thrust collar or bearing present?}
    D -->|Yes, plain collar| E[Compute collar friction torque Tc = F mu_c Dc / 2]
    D -->|No, or anti-friction thrust bearing with negligible friction| F[Collar contribution negligible or omitted]
    E --> G[Total torque = Tr + Tc]
    F --> G
    G --> H[Compute ideal frictionless torque: T_ideal = F l / (2 pi)]
    H --> I[Overall efficiency = T_ideal / Total torque]
    I --> J{Efficiency acceptable for application?}
    J -->|No| K[Consider multi-start thread for higher lead, lower mu via lubrication/material, or anti-friction thrust bearing]
    J -->|Yes| L[Design proceeds]
```

**Conclusion**

Power screw efficiency is governed jointly by thread helix angle and friction coefficient at the thread interface, with the torque-to-raise and torque-to-lower equations directly encoding this relationship and providing the basis for the self-locking condition; critically, thrust collar friction — often neglected in simplified analysis — can dominate overall system efficiency in practical designs, as demonstrated in the worked example, making collar friction (and the option of substituting an anti-friction thrust bearing) as important to a complete power screw efficiency analysis as the thread geometry itself.

**Related Topics**

- Self-locking condition and its direct derivation from the torque-to-lower equation's sign behavior
- Mechanical advantage in screw mechanisms and its relationship to overall efficiency
- Thread stress analysis under combined axial and torsional loading in power screws
- Anti-friction thrust bearing selection for power screw and jack applications
- Multi-start thread design trade-offs between efficiency gain and thread engagement/strength considerations