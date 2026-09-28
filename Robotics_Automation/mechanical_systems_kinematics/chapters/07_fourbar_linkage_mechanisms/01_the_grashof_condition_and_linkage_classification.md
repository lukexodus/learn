## The Grashof Condition and Linkage Classification


### Conceptual Foundation

The Grashof condition is an inequality relating the four link lengths of a planar four-bar linkage that determines whether at least one link is capable of performing a **full 360° rotation** relative to the others. It is a purely geometric criterion — independent of applied forces, torques, or which specific link is chosen as the driver — and is one of the earliest, most widely applied screening tools in mechanism synthesis.

The condition is named for Franz Grashof, and its central result is stated as: a four-bar linkage has at least one link capable of continuous full rotation if and only if the sum of the shortest and longest link lengths is less than or equal to the sum of the two intermediate link lengths.

### Formal Statement

Let the four link lengths be denoted $s$ (shortest), $l$ (longest), $p$ and $q$ (the two intermediate lengths, order arbitrary). The **Grashof condition** is:

$$s + l \leq p + q$$

- If $s + l < p + q$ (strict inequality): the linkage is a **Grashof linkage**, and it possesses a full-rotation capability in at least one link.
- If $s + l = p + q$ (equality): the linkage is a **special-case Grashof linkage** (also called a **change-point mechanism**), where the linkage passes through a configuration in which all four links become collinear — behavior at that instant is indeterminate without additional constraints (e.g., flywheel inertia to carry it through the dead point).
- If $s + l > p + q$: the linkage is a **non-Grashof linkage**, and no link can complete a full rotation — all links are restricted to oscillate through a limited angular range.

### Derivation Basis (Conceptual, Not Formal Proof)

**[Inference]** The inequality arises from the triangle-inequality-like constraints imposed when the four links are treated as a closed vector loop: for one link to sweep through all possible orientations relative to the fixed link, the remaining three links must always be able to close the loop without geometric interference, which restricts how the shortest link's length compares to the combined effect of the others. A full formal derivation is normally presented via the extreme geometric configurations (fully extended and fully folded configurations of the loop) rather than as a simple algebraic proof, and is typically treated as a foundational theorem taken as given in kinematics coursework rather than re-derived from first principles in most applied treatments.

### Classification of Grashof Linkages by Link Selection

Once $s + l \leq p + q$ is satisfied, the **specific behavior** of the mechanism (which links rotate fully, which oscillate) depends on **which link is fixed** (chosen as the frame/ground link). This is governed by the **Grashof classification rules**:

| Fixed Link (relative to shortest link $s$) | Resulting Mechanism Type | Behavior |
| --- | --- | --- |
| Link adjacent to $s$ | **Crank-rocker** | Shortest link ($s$) rotates fully (crank); the link opposite it oscillates (rocker) |
| Link opposite to $s$ | **Double-rocker** (Rocker-rocker) | Neither link adjacent to the fixed link can fully rotate; both oscillate; the shortest link ($s$) itself rotates fully but only as the coupler, not relative to ground |
| Shortest link $s$ itself | **Double-crank** (Drag-link mechanism) | Both links adjacent to the fixed shortest link rotate fully relative to the frame |

**Key clarifying point:** in all three cases, the *shortest link always exhibits full rotation relative to at least one adjacent link* — the classification difference concerns which link is chosen as fixed, which determines whether that full rotation appears as ground-relative rotation (visible as a crank in the output motion) or as coupler motion (not directly observable as ground-relative rotation).

### Non-Grashof Case

If $s + l > p + q$, **no link can rotate fully relative to any other link**, regardless of which link is fixed. Every link is restricted to oscillate within some angular range. This configuration is called a **triple-rocker** mechanism (sometimes "double-rocker" terminology overlaps loosely across textbooks, so the specific non-Grashof case is often explicitly labeled triple-rocker to avoid ambiguity with the Grashof double-rocker case above).

### Special-Case (Change-Point) Linkages

When $s + l = p + q$ exactly, the mechanism is geometrically capable of reaching a **fully collinear (folded or extended) configuration** of all four links, known as a **change point**. At this instant:

- The mechanism's motion is not uniquely determined by the input alone — it can, in principle, switch between different mechanism "branches" (e.g., transition from crank-rocker-like to double-rocker-like behavior without disassembly).
- **Common physical examples:** parallelogram linkages ($s = l$, $p = q$, opposite links equal) and anti-parallelogram linkages both fall into this category.
- **[Inference]** In practical machine design, change-point mechanisms are typically avoided or specifically stabilized (e.g., with a flywheel providing momentum to carry the mechanism through the indeterminate configuration, as is done in some drag-link engine mechanisms) rather than relied upon without modification, since the branch behavior at the change point can be unpredictable under load reversal or friction perturbation.

### Worked Example 1: Crank-Rocker Verification

**Given:** Link lengths $40\ \text{mm}$, $120\ \text{mm}$, $80\ \text{mm}$, $100\ \text{mm}$.

**Step 1 — Identify $s$, $l$, $p$, $q$:**

$$s = 40\ \text{mm} \ (\text{shortest}), \quad l = 120\ \text{mm} \ (\text{longest}), \quad p = 80\ \text{mm}, \quad q = 100\ \text{mm}$$

**Step 2 — Apply the Grashof condition:**

$$s + l = 40 + 120 = 160$$



$$p + q = 80 + 100 = 180$$



$$160 \leq 180 \quad \Rightarrow \quad \text{Grashof linkage (strict inequality, non-change-point)}$$

**Step 3 — Determine mechanism type by choice of fixed link:**

- If the link adjacent to the $40\ \text{mm}$ link is fixed → **crank-rocker** (the $40\ \text{mm}$ link becomes a full-rotation crank).
- If the link opposite the $40\ \text{mm}$ link (the $120\ \text{mm}$ link, assuming standard adjacency) is fixed → **double-rocker**.
- If the $40\ \text{mm}$ link itself is fixed → **double-crank** (drag-link mechanism).

### Worked Example 2: Non-Grashof Check

**Given:** Link lengths $70\ \text{mm}$, $90\ \text{mm}$, $95\ \text{mm}$, $100\ \text{mm}$.

$$s = 70, \quad l = 100, \quad p = 90, \quad q = 95$$



$$s + l = 170, \qquad p + q = 185$$



$$170 \leq 185 \quad \Rightarrow \quad \text{Grashof linkage}$$

**[Unverified]** Whether a specific set of link lengths satisfies or violates the Grashof condition must always be checked numerically for the actual values in question; the example above is illustrative of the checking procedure, not a general rule about typical link proportions.

### Worked Example 3: Triple-Rocker (Non-Grashof)

**Given:** Link lengths $60\ \text{mm}$, $70\ \text{mm}$, $75\ \text{mm}$, $80\ \text{mm}$.

$$s = 60, \quad l = 80, \quad p = 70, \quad q = 75$$



$$s + l = 140, \qquad p + q = 145$$



$$140 \leq 145 \quad \Rightarrow \quad \text{still Grashof (margin is small but condition holds)}$$

To illustrate an actual **violation**, consider instead: $60\ \text{mm}$, $65\ \text{mm}$, $68\ \text{mm}$, $150\ \text{mm}$.

$$s = 60, \quad l = 150, \quad p = 65, \quad q = 68$$



$$s + l = 210, \qquad p + q = 133$$



$$210 > 133 \quad \Rightarrow \quad \text{Non-Grashof (triple-rocker), regardless of which link is fixed}$$

### Diagram: Grashof Classification Decision Logic

```mermaid
flowchart TD
    A[Identify four link lengths] --> B[Sort to find shortest s and longest l]
    B --> C[Identify remaining two intermediate lengths p and q]
    C --> D{Compare s + l vs p + q}
    D -->|s + l less than p + q| E[Grashof linkage]
    D -->|s + l equals p + q| F[Change-point mechanism]
    D -->|s + l greater than p + q| G[Non-Grashof: triple-rocker]
    E --> H{Which link is fixed?}
    H -->|Link adjacent to s| I[Crank-rocker]
    H -->|Link opposite s| J[Double-rocker]
    H -->|Shortest link s itself| K[Double-crank / drag-link]
```

### Diagram: Four-Bar Linkage Link Adjacency (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340">
<text x="280" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Four-Bar Linkage — Link Roles Relative to Shortest Link s (svg_diagram)</text>

<line x1="100" y1="260" x2="380" y2="260" stroke="#555" stroke-width="4" />
<text x="200" y="285" font-size="13" fill="#555">Fixed link (frame)</text>

<circle cx="100" cy="260" r="5" fill="#000" />
<text x="80" y="250" font-size="12">O2</text>
<circle cx="380" cy="260" r="5" fill="#000" />
<text x="388" y="250" font-size="12">O4</text>

<line x1="100" y1="260" x2="150" y2="120" stroke="#d81a1a" stroke-width="3" />
<text x="60" y="180" font-size="13" fill="#d81a1a">s (shortest)</text>
<circle cx="150" cy="120" r="5" fill="#d81a1a" />

<line x1="150" y1="120" x2="330" y2="100" stroke="#1a8f3c" stroke-width="3" />
<text x="220" y="90" font-size="13" fill="#1a8f3c">coupler (intermediate)</text>
<circle cx="330" cy="100" r="5" fill="#1a8f3c" />

<line x1="330" y1="100" x2="380" y2="260" stroke="#1a6dd8" stroke-width="3" />
<text x="400" y="180" font-size="13" fill="#1a6dd8">link opposite s (intermediate)</text>


<text x="90" y="300" font-size="12" fill="#333">If O2 (adjacent to s) is fixed: crank-rocker</text>

<text x="90" y="316" font-size="12" fill="#333">If O4 (opposite s) is fixed: double-rocker</text>

</svg>

### Design and Synthesis Implications

- **Crank-rocker selection** is the most common choice in machine design when a continuously rotating input (e.g., from a motor) must be converted into an oscillating output (e.g., a rocking arm, a windshield-wiper mechanism).
- **Double-crank (drag-link) mechanisms** are used when two continuously rotating shafts must be kinematically coupled with a non-constant angular velocity ratio (unlike a simple gear pair, which gives constant ratio) — used in some quick-return and indexing applications.
- **Triple-rocker mechanisms**, despite lacking any full-rotation link, are still useful wherever only oscillatory input and output motions are needed (e.g., certain toggle and clamping mechanisms), and are not inherently "inferior" — the Grashof classification is a design-selection tool, not a quality metric.
- **[Inference]** In practice, the Grashof condition is typically the first screening check applied during four-bar synthesis (before detailed transmission-angle or force analysis), because it eliminates entire classes of infeasible designs immediately from link-length ratios alone.

### Common Pitfalls

- **Misidentifying which link is "opposite" versus "adjacent":** adjacency and opposition are defined by the closed-loop topology of the four-bar (the order in which links connect), not by numerical ordering of lengths — a frequent source of classification error.
- **Treating the Grashof condition as sufficient for a *good* mechanism:** satisfying $s+l \leq p+q$ only guarantees a full-rotation *capability*; it says nothing about transmission angle quality, mechanical advantage, or whether the resulting motion is otherwise suitable for the application.
- **Ignoring the change-point case:** designs landing exactly on $s+l = p+q$ (even approximately, due to manufacturing tolerance) can produce unpredictable branching behavior near the collinear configuration and are generally avoided in robust design unless specifically intended (e.g., certain folding mechanisms).
- **Assuming the shortest link is always the input/driver:** the Grashof condition determines *capability* for full rotation, not which link is actually driven; a crank-rocker's rocker output could, in some applications, instead be treated as an input if desired, though this is atypical.

**Related Topics:**

- Four-bar linkage nomenclature and degrees of freedom (Grübler's equation)
- Transmission angle analysis and mechanical advantage
- Crank-rocker mechanism design and synthesis
- Drag-link (double-crank) quick-return mechanisms
- Change-point and toggle mechanisms
- Coupler curve analysis and cognate linkages