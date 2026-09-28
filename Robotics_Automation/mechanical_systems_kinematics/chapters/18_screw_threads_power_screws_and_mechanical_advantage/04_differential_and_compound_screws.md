## Differential and compound screws

### Conceptual Overview

Differential and compound screw mechanisms use **two coupled threaded elements** to achieve either very fine net motion or very high mechanical advantage from ordinary thread pitches, without resorting to an impractically fine single thread. Both configurations combine two threads on the same axis but differ in how the two motions interact:

- **Differential screw:** two threads of *slightly different lead* moving in the *same rotational direction*, producing a net axial advance equal to the *difference* of the two leads per revolution.
- **Compound screw:** two threads (often of different hand, i.e., one right-hand and one left-hand) arranged so their axial motions *add together*, producing a net advance equal to the *sum* of the two leads per revolution — used for rapid traverse rather than fine control.

The two mechanisms are frequently confused because both involve dual threads on a common shaft, but they are functionally opposite: differential screws achieve **fine resolution** (small net motion per turn), while compound screws achieve **fast throw** (large net motion per turn) or, in a different arrangement, mechanical advantage multiplication in clamping devices (e.g., turnbuckles).

### Differential Screw Mechanics

A differential screw consists of a single shaft with two threaded sections of different pitch (or lead), typically:

- A larger-lead thread section that engages a fixed frame or outer body.
- A smaller-lead thread section (same hand, i.e., both right-hand or both left-hand) that engages a translating nut or plunger.

When the shaft is rotated by one full turn, the shaft itself advances by $L_1$ (the lead of the thread engaging the fixed frame), while the nut on the second thread would independently need to travel $L_2$ relative to the shaft to stay at the same absolute position. The **net absolute displacement** of the nut is:

$$\Delta x = L_1 - L_2$$

If $L_1$ and $L_2$ are close in value (e.g., $L_1 = 1.5\text{ mm}$, $L_2 = 1.4\text{ mm}$), the net motion per revolution can be a small fraction of a millimeter — far finer than either thread's individual pitch would suggest, and finer than could be practically machined as a single thread.

**General formula** for the net linear advance per revolution:

$$\Delta x = |L_1 - L_2|$$

with the sign/direction of net motion depending on which lead is larger and the relative hand of the threads (same-hand threads subtract; opposite-hand threads would add, converting the mechanism into a compound arrangement instead).

### Compound Screw Mechanics

In a compound screw, the two threaded sections are cut with **opposite hand** (one right-hand, one left-hand) so that when the shaft rotates, both nuts move axially, and their motions add:

$$\Delta x = L_1 + L_2$$

This is the operating principle of the **turnbuckle**: a central body with a right-hand internal thread on one end and a left-hand internal thread on the other, engaging two threaded rods (eyebolts). Rotating the central body draws both rods inward (or pushes them apart) simultaneously — doubling the closing/opening rate compared to a single-ended screw adjustment, and ensuring the tensioning is symmetric about the turnbuckle body (useful for cable/rigging tensioning where a symmetric pull is needed).

[Inference] The term "compound screw" is applied somewhat inconsistently across references: some texts use it strictly for the opposite-hand summing case (turnbuckles), while others use it more loosely for any dual-threaded shaft mechanism, including differential arrangements. Where the context is ambiguous, the direction of net motion relative to individual lead values (sum vs. difference) is the reliable way to identify which principle is in effect.

### Mechanical Advantage Implications

Because differential screws produce small net displacement per revolution while requiring the same input torque as either individual thread section (not the sum), they yield a very high **mechanical advantage** for the applied axial force, following the standard power-screw torque relation for lowering/raising a load:

$$MA = \frac{F_{\text{out}}}{F_{\text{in}}} \approx \frac{2\pi}{\Delta x} \cdot \frac{1}{\text{(radius factor)}}$$

[Inference] Because $\Delta x$ is small relative to a conventional single-thread lead, the effective mechanical advantage of a differential screw for a given input torque is correspondingly larger than an equivalent single-thread screw of either individual lead — this is the basis for their use in precision clamps and fine-adjustment fixtures, though the exact torque-to-force relationship still depends on the friction angle and pressure angle of each engaged thread section, following the same torque equations used for single power screws.

### Worked Example — Differential Screw

A differential screw has:

- Section A (engages fixed housing): single-start, lead $L_1 = 2.0\text{ mm}$
- Section B (engages the plunger/nut): single-start, same hand, lead $L_2 = 1.75\text{ mm}$

**Net advance per revolution:**

$$\Delta x = L_1 - L_2 = 2.0 - 1.75 = 0.25\text{ mm/rev}$$

This is a factor-of-8 finer resolution than Section A's thread alone (2.0 mm/rev), achieved without machining a sub-0.25 mm pitch thread, which would be impractical or excessively weak for the given diameter.

**Number of turns for 5 mm of travel:**

$$n = \frac{5\text{ mm}}{0.25\text{ mm/rev}} = 20 \text{ turns}$$

### Worked Example — Compound Screw (Turnbuckle)

A turnbuckle body has:

- Right-hand internal thread engaging eyebolt 1: lead $L_1 = 1.5\text{ mm}$
- Left-hand internal thread engaging eyebolt 2: lead $L_2 = 1.5\text{ mm}$

**Net closing rate per revolution of the body:**

$$\Delta x = L_1 + L_2 = 1.5 + 1.5 = 3.0\text{ mm/rev}$$

Both eyebolts are drawn inward by 1.5 mm each, for a combined 3.0 mm reduction in overall assembly length per full turn of the turnbuckle body — twice the rate of a single-ended screw adjustment of the same pitch.

### Comparison Table

| Feature | Differential Screw | Compound Screw (Turnbuckle-type) |
| --- | --- | --- |
| Thread hand | Same hand, both sections | Opposite hand |
| Net motion formula | $\Delta x = \lvert L_1 - L_2 \rvert$ | $\Delta x = L_1 + L_2$ |
| Purpose | Fine resolution, high mechanical advantage | Fast/symmetric travel, rigging tensioning |
| Typical application | Micrometer heads, fine-feed clamps, precision leveling fixtures | Turnbuckles, rigging tensioners, some vise/clamp designs |
| Resolution vs. single thread | Much finer than either individual lead | Same as sum — coarser, not finer |

### Illustration — Differential vs. Compound Screw Motion

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" font-family="sans-serif">
<text x="320" y="26" text-anchor="middle" font-size="17" font-weight="bold">Differential vs. Compound Screw (svg_diagram)</text>

<g>
<text x="150" y="55" text-anchor="middle" font-size="14" font-weight="bold">Differential Screw</text>
<rect x="60" y="90" width="180" height="20" fill="#cfd8dc" stroke="#333" />
<text x="150" y="80" text-anchor="middle" font-size="11">Fixed housing (thread A, L₁)</text>
<rect x="90" y="110" width="120" height="14" fill="#90a4ae" stroke="#333" />
<text x="150" y="140" text-anchor="middle" font-size="11">Shaft (dual-threaded)</text>
<rect x="110" y="124" width="80" height="18" fill="#ffcc80" stroke="#a84300" />
<text x="150" y="160" text-anchor="middle" font-size="11">Plunger (thread B, L₂, same hand)</text>
<line x1="150" y1="142" x2="150" y2="200" stroke="#333" stroke-dasharray="3,2" />
<line x1="120" y1="200" x2="180" y2="200" stroke="#c0392b" stroke-width="2" marker-end="url(#darr1)" />
<text x="150" y="220" text-anchor="middle" font-size="12" fill="#c0392b">Δx = L₁ − L₂ (small)</text>
</g>

<g>
<text x="480" y="55" text-anchor="middle" font-size="14" font-weight="bold">Compound Screw (Turnbuckle)</text>
<line x1="370" y1="140" x2="420" y2="140" stroke="#333" stroke-width="3" />
<rect x="420" y="120" width="120" height="40" fill="#cfd8dc" stroke="#333" />
<text x="480" y="115" text-anchor="middle" font-size="10">Body: RH thread | LH thread</text>
<line x1="540" y1="140" x2="590" y2="140" stroke="#333" stroke-width="3" />
<circle cx="365" cy="140" r="6" fill="#333" />
<circle cx="595" cy="140" r="6" fill="#333" />
<line x1="400" y1="180" x2="450" y2="180" stroke="#1a7a3c" stroke-width="2" marker-end="url(#darr2)" />
<line x1="560" y1="180" x2="510" y2="180" stroke="#1a7a3c" stroke-width="2" marker-end="url(#darr3)" />
<text x="480" y="200" text-anchor="middle" font-size="12" fill="#1a7a3c">Δx = L₁ + L₂ (both ends draw in)</text>
</g>
</svg>

### Design Process Flow

```mermaid
flowchart TD
    A[Select required net axial resolution or travel rate] --> B{Fine resolution needed?}
    B -->|Yes| C[Design differential screw: same-hand threads, L1 close to L2]
    B -->|No, need fast/symmetric travel| D[Design compound screw: opposite-hand threads]
    C --> E[Net motion = L1 - L2 per revolution]
    D --> F[Net motion = L1 + L2 per revolution]
    E --> G[Verify thread strength at reduced effective pitch difference]
    F --> H[Verify both thread sections independently meet load/strength requirements]
```

**Related Topics**

- Single-thread power screw torque and efficiency equations
- Turnbuckle design standards and rigging safety factors
- Micrometer screw gauge mechanisms (vernier + differential principles)
- Multi-start threads and lead vs. pitch distinction
- Self-locking and overhauling screw behavior in each differential thread section
- Backlash and preload considerations in dual-threaded assemblies