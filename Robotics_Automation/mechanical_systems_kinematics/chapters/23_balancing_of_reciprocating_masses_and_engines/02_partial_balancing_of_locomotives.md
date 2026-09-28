## Partial Balancing of Locomotives

### Overview

Partial balancing of locomotives addresses the specific problem of balancing the reciprocating masses (piston, crosshead, connecting rod equivalent mass) of a steam locomotive's cylinders using rotating counterweights fixed to the driving wheels. Because a locomotive's reciprocating masses move along a horizontal line (parallel to the rails) while the wheels rotate in a vertical plane, only a **fraction** of the reciprocating mass can be balanced by a rotating counterweight without introducing new, undesirable vertical force components — hence the balancing is necessarily **partial**, and this partiality gives rise to two characteristic locomotive-specific effects: **hammer blow** and the **swaying couple** (also called variation of tractive force in some treatments).

### The Locomotive Balancing Problem

**Key Points**

- A locomotive typically has two cylinders (one on each side), each driving a crank on the same axle, usually set at $90°$ to each other to ensure smooth starting from any crank position.
- The reciprocating mass per cylinder $m$ produces a primary inertia force acting along the cylinder's line of stroke (horizontal), of the form $F_P = m\omega^2 r\cos\theta$, exactly as derived in the general treatment of primary unbalanced forces.
- To balance this horizontal force using a mass rotating with the wheel, a counterweight $B$ is placed on the wheel at radius $b$, diametrically opposite the crank. However, a rotating mass produces a centrifugal force with components in **both** the horizontal (along stroke) and vertical (perpendicular to stroke, i.e., along the rail) directions, whereas the reciprocating force to be cancelled is purely horizontal.
- If the counterweight is sized to fully cancel the horizontal component, its vertical component becomes a new, unbalanced vertical force that did not exist before — this is undesirable because it directly affects wheel-rail contact load. This is why **only a fraction $c$ of the reciprocating mass** (where $c < 1$) is balanced by the rotating counterweight, leaving the rest as a partially compensated horizontal residual, a designed trade-off rather than an oversight.

### Fraction of Reciprocating Mass Balanced

**Key Points**

Let $c$ be the fraction of the reciprocating mass $m$ chosen to be balanced (typically $c$ is between $0.4$ and $0.6$ in practice, i.e., 40–60%). The equivalent balancing condition, resolving the counterweight's centrifugal force $B\omega^2 b$ into components along and perpendicular to the line of stroke, requires:

$$B b = c \, m r$$

so that the horizontal component of the counterweight's centrifugal force equals $c\,m\omega^2 r \cos\theta$, cancelling that fraction of the primary reciprocating force. The remaining, unbalanced portions are:

- **Unbalanced horizontal force** (residual reciprocating force along the line of stroke):



  $$F_{H} = (1-c)\, m\omega^2 r\cos\theta$$
- **Unbalanced vertical force** (introduced by the counterweight's own vertical component, perpendicular to the line of stroke):



  $$F_{V} = c\, m\omega^2 r\sin\theta$$

### Hammer Blow

**Key Points**

- **Hammer blow** is the name given to the maximum value of the unbalanced **vertical** force $F_V$ produced by the counterweight, since this force alternately adds to and subtracts from the static wheel load on the rail once per revolution, literally "hammering" the rail at each pass.
- Its maximum magnitude occurs when $\sin\theta = \pm1$ (i.e., $\theta = 90°$ or $270°$):



  $$\text{Hammer Blow} = B\omega^2 b = c\, m\omega^2 r$$
- If the hammer blow exceeds the static wheel load at any instant, the wheel can momentarily lift off the rail — a serious safety and track-damage concern, which is why railway administrations historically imposed limits on the permissible hammer blow (and hence on the balanced fraction $c$) for a given axle load and speed.
- **[Unverified]** Specific numerical hammer-blow limits (as fractions of static wheel load) vary by railway administration, era, and axle configuration, and should be confirmed against the governing historical or regulatory standard rather than assumed as a fixed universal value.

### Swaying Couple

**Key Points**

- When two cylinders (typically set at $90°$ crank phase) are both partially balanced this way, the residual unbalanced horizontal forces from each cylinder do not act in the same transverse plane — one cylinder's mechanism is set slightly ahead of or behind the other along the locomotive's length.
- This axial separation between the two residual horizontal force lines creates a **couple** (moment) that tends to sway or rock the locomotive about a vertical axis, known as the **swaying couple** (or **variation of tractive force**, depending on formulation and treatment).
- The swaying couple's maximum magnitude depends on the residual unbalanced horizontal forces of the two cylinders and the perpendicular distance (axial spacing) between the two cylinder centre-lines, and it varies with crank angle, reaching characteristic maxima at specific angular positions of the crank pair due to their $90°$ phase offset.
- Unlike hammer blow (a vertical, wheel-lifting concern), the swaying couple manifests as lateral oscillation/rocking of the locomotive body, affecting ride quality and potentially imposing lateral loads at the wheel-rail interface.

### Design Trade-off in Selecting the Balanced Fraction $c$

**Key Points**

- **Increasing $c$** (balancing a larger fraction of the reciprocating mass): reduces the residual unbalanced horizontal force (smoother tractive effort, less swaying couple) but **increases** hammer blow (greater risk of wheel lift and track damage).
- **Decreasing $c$**: reduces hammer blow (safer for track and wheel-rail contact) but **increases** residual horizontal unbalance and swaying couple (rougher ride, more horizontal shake).
- Locomotive designers therefore select $c$ as a compromise value, historically often around $c \approx 2/3$ of the reciprocating mass in many classical treatments, though the specific optimal fraction depends on the locomotive's speed range, axle load, and the relative importance placed on ride smoothness versus track safety for that specific service.
- This same fundamental force-vs-vertical-effect trade-off is a specific application of the more general **partial balancing of reciprocating masses** principle, applied here in the particular geometric context of a locomotive's horizontal cylinder / vertical wheel-rotation arrangement.

### Worked Example

**Example**

A locomotive has two cylinders with cranks at $90°$ to each other, reciprocating mass per cylinder $m = 300$ kg, crank radius $r = 0.3$ m, and runs such that $\omega = 25$ rad/s. The designer chooses to balance a fraction $c = 0.6$ of the reciprocating mass in each cylinder.

**Step 1 — Balancing mass-radius product per cylinder:**

$$Bb = c\,mr = 0.6 \times 300 \times 0.3 = 54 \text{ kg·m}$$

**Step 2 — Hammer blow (maximum vertical unbalanced force) per wheel:**

$$\text{Hammer Blow} = c\,m\omega^2 r = 0.6 \times 300 \times 25^2 \times 0.3 = 33{,}750 \text{ N}$$

**Step 3 — Maximum residual unbalanced horizontal force per cylinder:**

$$F_{H,\max} = (1-c)\,m\omega^2 r = 0.4 \times 300 \times 625 \times 0.3 = 22{,}500 \text{ N}$$

**Output**

With $c = 0.6$, each driving wheel experiences a hammer blow of approximately 33.75 kN at its peak (occurring once per revolution, at the crank position $90°$ from the line of stroke), while each cylinder retains a residual horizontal unbalanced force of up to 22.5 kN contributing to the swaying couple when combined with the second cylinder's phase-offset residual force.

### Force Components Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 320">
<text x="90" y="20" font-size="14" font-weight="bold">Partial Balancing: Force Components (svg_diagram)</text>

<circle cx="250" cy="170" r="100" fill="none" stroke="black" stroke-width="2" />
<circle cx="250" cy="170" r="4" fill="black" />

<line x1="70" y1="170" x2="430" y2="170" stroke="#999" stroke-width="1" stroke-dasharray="4,2" />
<text x="435" y="175" font-size="10">Line of stroke (horizontal)</text>

<line x1="250" y1="30" x2="250" y2="310" stroke="#999" stroke-width="1" stroke-dasharray="4,2" />
<text x="255" y="25" font-size="10">Vertical (rail-normal)</text>

<line x1="250" y1="170" x2="330" y2="100" stroke="#1f77b4" stroke-width="3" />
<text x="335" y="95" font-size="10" fill="#1f77b4">B*omega^2*b (counterweight force)</text>

<line x1="250" y1="170" x2="330" y2="170" stroke="#2ca02c" stroke-width="3" />
<text x="290" y="190" font-size="9" fill="#2ca02c">Horizontal comp = c*m*omega^2*r</text>

<line x1="330" y1="170" x2="330" y2="100" stroke="#d62728" stroke-width="3" />
<text x="335" y="140" font-size="9" fill="#d62728">Vertical comp = Hammer Blow</text>
</svg>

### Balancing Decision Flow

```mermaid
flowchart TD
    A[Reciprocating mass m per cylinder, radius r, speed omega] --> B[Choose fraction c of mass to balance via rotating counterweight]
    B --> C[Compute Bb = c times m times r for counterweight sizing]
    C --> D[Residual horizontal force = 1 minus c times m omega^2 r cos theta]
    C --> E[Vertical hammer blow = c times m omega^2 r, max at theta = 90 and 270 degrees]
    D --> F[Combine residual horizontal forces from both cylinders, offset by crank phase and axial spacing]
    F --> G[Swaying couple from axial offset of residual horizontal forces]
    E --> H{Hammer blow within safe wheel-rail load limit?}
    H -->|No| I[Reduce c, recompute]
    H -->|Yes| J[Check swaying couple acceptable for ride quality]
    J -->|No| K[Increase c, recompute, re-check hammer blow]
    J -->|Yes| L[Balancing fraction c finalized]
    I --> C
    K --> C
```

### Practical Considerations

- **[Inference]** The two-cylinder, $90°$-crank arrangement common to many steam locomotives was chosen partly because it guarantees the locomotive can always start from rest regardless of stopping position (avoiding both cranks being simultaneously at dead centre), but this same phase offset is precisely what causes the residual horizontal forces to combine into a swaying couple rather than cancelling.
- Hammer blow is directly proportional to $\omega^2$, so it becomes increasingly severe at higher locomotive speeds — this was a significant practical constraint on maximum permissible speed for locomotives with a given balancing fraction and axle load.
- Diesel and electric locomotives, lacking the horizontal reciprocating-piston-to-rotating-wheel mechanism of steam locomotives, do not experience hammer blow or swaying couple in the same form, which is part of why this specific balancing problem is historically associated with steam traction.
- The swaying couple and hammer blow together represent the two distinct manifestations of the same underlying partial-balancing compromise — one appearing as a vertical (wheel-load) effect, the other as a horizontal/rotational (rocking) effect — and cannot both be eliminated simultaneously by adjusting $c$ alone.

### Next Steps

- Primary and secondary unbalanced forces (general reciprocating force theory underlying this application)
- Partial balancing of reciprocating masses in general engines
- Variation of tractive effort in multi-cylinder locomotives
- Balancing of multi-cylinder in-line engines
- Historical balance quality standards for steam locomotive design