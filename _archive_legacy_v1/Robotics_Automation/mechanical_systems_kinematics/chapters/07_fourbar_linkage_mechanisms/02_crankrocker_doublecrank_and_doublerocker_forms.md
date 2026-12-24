## Crank-Rocker, Double-Crank, and Double-Rocker Forms


### Conceptual Foundation

These three forms are the possible operating configurations of a **Grashof four-bar linkage** — a mechanism satisfying $s + l \leq p + q$, where $s$ is the shortest link and $l$ the longest. The Grashof condition itself (see: The Grashof condition and linkage classification) only establishes that *some* link is capable of full 360° rotation; it does not by itself specify which links rotate fully and which oscillate. That determination depends entirely on **which link is selected as the fixed (ground) link** relative to the shortest link $s$. This choice produces exactly three distinct kinematic behaviors, formally named crank-rocker, double-crank, and double-rocker.

### Link Nomenclature Convention

For a four-bar chain with links labeled in loop order 1 (fixed), 2, 3, 4:

- Link 1 — fixed/ground link
- Link 2 — typically the input link
- Link 3 — coupler (floating link connecting input and output)
- Link 4 — output link

The shortest link $s$ can occupy any of these four positions in the loop; its position relative to the fixed link (adjacent, opposite, or itself fixed) determines the resulting form.

### Form 1: Crank-Rocker

**Condition:** The link **adjacent** to the shortest link $s$ is fixed (i.e., $s$ itself becomes either link 2 or link 4 — one of the two links connected directly to the ground link).

**Behavior:**

- The shortest link $s$ rotates a full 360° relative to the fixed link — this is the **crank**.
- The link directly opposite $s$ (not touching the ground pivot on the crank's side) oscillates back and forth through a limited angular range — this is the **rocker**.
- The coupler link executes complex planar motion (translation and rotation combined), tracing characteristic coupler curves.

**Typical use case:** Converting continuous rotary input (e.g., an electric motor shaft) into oscillatory output motion. This is by far the most common four-bar configuration in practical machinery — windshield wiper mechanisms, walking-beam mechanisms, and many quick-return devices rely on this form.

**Key relationship:** The output rocker's angular displacement is a nonlinear function of the crank's angular position, meaning the rocker does not oscillate with simple harmonic motion even if the crank rotates at constant angular velocity — this nonlinearity is often deliberately exploited in motion-generation synthesis to produce specific dwell or quick-return characteristics.

### Form 2: Double-Crank (Drag-Link Mechanism)

**Condition:** The shortest link $s$ **itself is fixed** as the ground link.

**Behavior:**

- Both links adjacent to the fixed shortest link (i.e., both link 2 and link 4 in this configuration) are capable of full 360° rotation relative to the frame.
- Because both input and output links fully rotate, this form is also called a **drag-link mechanism**.
- Critically, even though both links rotate continuously, they generally do **not** rotate at the same constant angular velocity — the angular velocity ratio between input and output varies cyclically throughout the rotation, unlike a simple gear pair which maintains a constant ratio.

**Typical use case:** Coupling two continuously rotating shafts where a **non-uniform (time-varying) angular velocity ratio** is specifically desired — for example, quick-return mechanisms, some indexing mechanisms, and certain engine valve or timing linkages where a periodically varying output speed is functionally useful.

**[Inference]** Because both links fully rotate yet at a varying relative rate, the double-crank form is sometimes specifically chosen over a simple gear train precisely because it introduces this cyclic speed variation as a design feature, rather than being treated as an unwanted nonlinearity to be minimized.

### Form 3: Double-Rocker (Rocker-Rocker)

**Condition:** The link **opposite** the shortest link $s$ is fixed as the ground link.

**Behavior:**

- Neither link adjacent to the fixed link can complete a full rotation relative to the frame — both input and output links oscillate through limited angular ranges.
- The shortest link $s$ itself, now positioned as the **coupler**, does execute a full 360° rotation — but this rotation is relative to the adjacent moving links (specifically, relative to the coupler's neighboring link), not relative to the fixed ground link. This is the subtle distinguishing point: full rotation exists somewhere in the mechanism, but it is not observable as a ground-relative rotation of any link connected directly to the frame.

**Typical use case:** Mechanisms requiring two independently timed oscillating motions linked through a common floating coupler — used in some linkage-based function generators and certain toggle/clamp mechanisms where both the "input" and "output" members must swing through restricted arcs.

### Summary Table

| Form | Fixed Link (relative to $s$) | Link(s) with Full Rotation (ground-relative) | Link(s) Oscillating |
| --- | --- | --- | --- |
| Crank-rocker | Adjacent to $s$ | $s$ (crank) | Link opposite $s$ (rocker) |
| Double-crank (drag-link) | $s$ itself | Both links adjacent to $s$ | None |
| Double-rocker | Opposite $s$ | None (relative to ground); $s$ rotates fully only relative to its neighboring moving link | Both links adjacent to the fixed link |

### Worked Example: Identifying All Three Forms from One Link Set

**Given link lengths:** $s = 2\ \text{cm}$ (shortest), $l = 7\ \text{cm}$ (longest), $p = 4\ \text{cm}$, $q = 5\ \text{cm}$.

**Step 1 — Confirm Grashof condition:**

$$s + l = 2 + 7 = 9, \qquad p + q = 4 + 5 = 9$$



$$9 \leq 9 \quad \Rightarrow \quad \text{Grashof (change-point, since equality holds)}$$

**[Unverified]** This particular numeric set lands exactly on the change-point boundary and is used here only to illustrate the classification logic; for a strict (non-change-point) Grashof example, link lengths would need to satisfy $s+l < p+q$ with a clear margin, e.g., $s=2$, $l=6$, $p=4$, $q=5$ ($8 < 9$).

**Step 2 — Reclassify using the strict-inequality set** ($s=2$, $l=6$, $p=4$, $q=5$; loop order $s$–$p$–$l$–$q$ around the chain):

- **Fix the link adjacent to $s$** (say, the $q=5\ \text{cm}$ link) → **crank-rocker**: the $2\ \text{cm}$ link becomes the crank; the $4\ \text{cm}$ link (opposite $s$) becomes the rocker.
- **Fix $s$ itself** (the $2\ \text{cm}$ link becomes ground) → **double-crank**: both the $5\ \text{cm}$ and $6\ \text{cm}$ links (adjacent to the now-fixed $2\ \text{cm}$ link) rotate fully.
- **Fix the link opposite $s$** (the $4\ \text{cm}$ link) → **double-rocker**: both the $5\ \text{cm}$ and $6\ \text{cm}$ links (adjacent to the fixed $4\ \text{cm}$ link) oscillate.

This demonstrates the central principle: **the same set of four link lengths can produce any of the three forms**, purely by changing which link is held fixed — no link lengths need to change.

### Diagram: Same Link Set, Three Fixed-Link Choices (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 460">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Same Four Links, Three Ground Choices (svg_diagram)</text>


<text x="110" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1a6dd8`">Crank-Rocker</text>

<line x1="60" y1="180" x2="160" y2="180" stroke="#555" stroke-width="3" />

<text x="110" y="200" font-size="10">fixed (q)</text>

<line x1="60" y1="180" x2="40" y2="110" stroke="`#d81a1a`" stroke-width="3" />

<text x="10" y="120" font-size="10" fill="`#d81a1a`">s = crank</text>

<line x1="40" y1="110" x2="130" y2="90" stroke="`#1a8f3c`" stroke-width="3" />

<line x1="130" y1="90" x2="160" y2="180" stroke="`#1a6dd8`" stroke-width="3" />

<text x="165" y="150" font-size="10" fill="`#1a6dd8`">rocker</text>



<text x="350" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#7a1ad8`">Double-Crank</text>

<line x1="300" y1="180" x2="320" y2="150" stroke="#555" stroke-width="3" />

<text x="290" y="200" font-size="10">fixed (s)</text>

<line x1="320" y1="150" x2="410" y2="110" stroke="`#7a1ad8`" stroke-width="3" />

<text x="360" y="100" font-size="10" fill="`#7a1ad8`">full rotation</text>

<line x1="410" y1="110" x2="440" y2="200" stroke="`#1a8f3c`" stroke-width="3" />

<line x1="300" y1="180" x2="440" y2="200" stroke="`#7a1ad8`" stroke-width="3" />

<text x="330" y="230" font-size="10" fill="`#7a1ad8`">full rotation</text>



<text x="590" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#e08b00`">Double-Rocker</text>

<line x1="540" y1="180" x2="640" y2="180" stroke="#555" stroke-width="3" />

<text x="580" y="200" font-size="10">fixed (opp. s)</text>

<line x1="540" y1="180" x2="520" y2="100" stroke="`#e08b00`" stroke-width="3" />

<text x="480" y="110" font-size="10" fill="`#e08b00`">oscillates</text>

<line x1="520" y1="100" x2="600" y2="90" stroke="`#d81a1a`" stroke-width="3" />

<text x="540" y="75" font-size="10" fill="`#d81a1a`">s (full rotation, coupler-relative)</text>

<line x1="600" y1="90" x2="640" y2="180" stroke="`#e08b00`" stroke-width="3" />

<text x="645" y="140" font-size="10" fill="`#e08b00`">oscillates</text>



<text x="350" y="400" text-anchor="middle" font-size="12" fill="#333">Identical link lengths (s, p, l, q) — only the choice of fixed link differs across the three panels.</text>

</svg>

### Decision Logic

```mermaid
flowchart TD
    A[Confirm s + l less than or equal to p + q: Grashof linkage] --> B{Which link is fixed relative to shortest link s?}
    B -->|Link adjacent to s| C[Crank-rocker: s rotates fully, opposite link oscillates]
    B -->|s itself is fixed| D[Double-crank / drag-link: both adjacent links rotate fully]
    B -->|Link opposite s is fixed| E[Double-rocker: both adjacent links oscillate, s rotates only relative to coupler neighbor]
```

### Design Selection Guidance

- **Choose crank-rocker** when a constant-speed rotary source (motor) must drive an oscillating output — the overwhelmingly common industrial case.
- **Choose double-crank (drag-link)** when two rotating shafts must be coupled with an intentionally time-varying velocity ratio, rather than the constant ratio a gear train would provide.
- **Choose double-rocker** when two independently oscillating members must be kinematically linked through a common coupler, without requiring either to complete a full rotation — common in certain toggle, clamp, and function-generating linkages.
- **[Inference]** Because all three forms share the same Grashof link-length set, a single mechanism design can, in principle, be "repurposed" into a different behavioral form simply by relocating which pivot is bolted to the fixed frame — a property occasionally exploited in reconfigurable or multi-mode mechanism designs, though this is a less common design strategy than fixing the form at the outset.

### Common Pitfalls

- **Assuming the mechanism form is an intrinsic property of the link-length set alone:** the same four lengths yield different forms depending solely on which link is grounded; classification requires knowing both the lengths *and* which link is fixed.
- **Confusing "double-rocker" (Grashof case, opposite-link-fixed) with "triple-rocker" (non-Grashof case):** these are different mechanisms — the Grashof double-rocker still contains a link with full rotation capability (relative to its coupler neighbor), while a non-Grashof triple-rocker has no such link anywhere in the chain.
- **Expecting constant angular velocity ratio in a double-crank:** unlike gears, a drag-link mechanism's input-output angular velocity ratio varies cyclically over one rotation — treating it as equivalent to a gear pair is a common design misconception.
- **Overlooking that the crank-rocker's rocker output is nonlinear in the crank input:** even with perfectly constant crank angular velocity, the rocker's angular velocity and acceleration vary throughout the cycle — this must be accounted for in any downstream dynamic or vibration analysis.

**Related Topics:**

- The Grashof condition and linkage classification
- Transmission angle analysis and mechanical advantage
- Coupler curve analysis and cognate linkages
- Quick-return mechanism synthesis
- Change-point and toggle mechanisms
- Four-bar linkage motion, path, and function generation synthesis