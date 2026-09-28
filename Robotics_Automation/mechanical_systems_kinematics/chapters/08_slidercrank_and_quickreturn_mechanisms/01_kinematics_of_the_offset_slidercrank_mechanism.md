## Kinematics of the Offset Slider-Crank Mechanism

### Conceptual Foundation

An offset slider-crank mechanism is a variant of the standard in-line slider-crank chain in which the slider's line of travel does **not** pass through the fixed crank center $O$. The perpendicular distance between the crank center and the slider's line of motion is called the **offset** ($e$), and its presence fundamentally changes the position, velocity, and acceleration relationships compared to the in-line case, producing asymmetric motion characteristics — most notably, unequal forward and return stroke times, which is exploited deliberately in quick-return mechanism design.

### Mechanism Notation

- $O$ — fixed crank center
- $A$ — crank pin, $OA = r$ (crank length)
- $B$ — slider (piston) pin, $AB = l$ (connecting rod length)
- $e$ — offset distance: perpendicular distance from $O$ to the slider's line of travel
- $\theta$ — crank angle, measured from the position where the crank is perpendicular to the offset direction (convention varies by textbook; some measure from the position of maximum slider extension)
- $\phi$ — connecting rod angle relative to the line of stroke

**Special case check:** when $e = 0$, all equations below reduce exactly to the standard in-line slider-crank relationships.

### Position Analysis

Set up coordinates with $O$ at the origin and the slider's line of travel horizontal, offset by $e$ in the vertical direction. The crank pin position is:

$$A = (r\cos\theta, \; r\sin\theta)$$

The slider $B$ must satisfy two conditions: it lies on the line $y = e$ (the offset travel line), and it is at fixed distance $l$ from $A$ along the connecting rod:

$$(x_B - r\cos\theta)^2 + (e - r\sin\theta)^2 = l^2$$

Solving for $x_B$:

$$x_B = r\cos\theta + \sqrt{l^2 - (e - r\sin\theta)^2}$$

**[Inference]** This is the direct generalization of the in-line slider-crank position equation $x_B = r\cos\theta + \sqrt{l^2 - r^2\sin^2\theta}$, recovered exactly when $e=0$; the offset term appears by replacing $r\sin\theta$ with $(e - r\sin\theta)$ inside the square root, reflecting that the perpendicular "closing" distance between $A$ and the slider's travel line is now $(e - r\sin\theta)$ rather than simply $r\sin\theta$.

### Connecting Rod Angle

The connecting rod's angle $\phi$ relative to the horizontal line of stroke satisfies:

$$\sin\phi = \frac{e - r\sin\theta}{l}$$

Unlike the in-line case (where $\phi$ is symmetric about $\theta = 0°$ and $180°$), the offset introduces an asymmetry: $\phi$ does not return to zero at the same crank angles that would apply for $e=0$, which is the root geometric cause of the mechanism's unequal stroke timing.

### Velocity Analysis

Differentiating the position equation with respect to time (crank angular velocity $\omega = \dot\theta$, generally taken as constant for a motor-driven crank):

$$v_B = \dot{x}_B = -r\omega\sin\theta - \frac{r\omega\cos\theta \,(e - r\sin\theta)}{\sqrt{l^2 - (e-r\sin\theta)^2}}$$

**[Inference]** This expression again generalizes the in-line slider-crank velocity equation; setting $e=0$ recovers $v_B = -r\omega\sin\theta - \dfrac{r^2\omega\sin\theta\cos\theta}{\sqrt{l^2-r^2\sin^2\theta}}$, consistent with the standard result covered under analytical slider-crank differentiation.

**Angular velocity of the connecting rod**, obtained by differentiating the $\sin\phi$ relation:

$$\dot\phi\cos\phi = \frac{-r\omega\cos\theta}{l} \quad \Rightarrow \quad \dot\phi = \frac{-r\omega\cos\theta}{l\cos\phi}$$

### Acceleration Analysis

Differentiating $v_B$ again with respect to time yields the slider acceleration $a_B$; the full expanded closed form is algebraically more involved than the in-line case due to the offset term appearing inside both the linear and the square-root portions of $v_B$. **[Unverified]** A fully expanded symbolic closed-form for $a_B$ in the offset case is lengthy and highly sensitive to sign-convention and differentiation-order bookkeeping; in practice this is normally evaluated **numerically** at each crank angle of interest (or via the vector-loop/complex-number differentiation method) rather than carried through as a single memorized formula, unlike the compact in-line approximation $a_B \approx -r\omega^2(\cos\theta + \lambda\cos2\theta)$.

**Vector-loop (complex-number) alternative formulation**, which handles the offset case more systematically: writing the loop closure with the offset explicitly as a fixed perpendicular vector component,

$$r e^{j\theta} + l e^{j\phi} = x_B + je$$

Differentiating once (velocity level) and again (acceleration level), following the same complex-differentiation procedure established for general vector-loop analysis, and separating real/imaginary parts, yields a linear system for $\dot\phi$, $\ddot\phi$, and the corresponding $v_B$, $a_B$ at each configuration — this is the recommended systematic approach for offset slider-crank acceleration analysis rather than direct differentiation of the explicit $x_B(\theta)$ expression.

### The Quick-Return Effect

The defining practical consequence of offsetting the slider-crank mechanism is that the crank angle swept during the **forward (working) stroke** differs from the crank angle swept during the **return stroke**, even though the crank itself rotates at constant angular velocity. This produces a **time ratio** between the two strokes:

$$Q = \frac{\text{time of forward stroke}}{\text{time of return stroke}} = \frac{\theta_{forward}}{\theta_{return}}$$

where $\theta_{forward} + \theta_{return} = 360°$, and the split between them is controlled by the offset distance $e$ relative to the crank and rod lengths.

**Geometric basis:** the two **extreme slider positions** (corresponding to the connecting rod momentarily perpendicular to the crank, not to the crank being aligned with the stroke line as in the in-line case) occur at crank angles that are **not** $180°$ apart when $e \neq 0$ — they are separated by some angle $\theta_{forward} \neq 180°$, with the complementary angle $\theta_{return} = 360° - \theta_{forward}$ completing the cycle.

**[Inference]** This is the same fundamental "quick-return" principle exploited more dramatically in drag-link (double-crank) four-bar quick-return mechanisms, but achieved here through a simpler, single-offset-parameter modification of an ordinary slider-crank chain rather than through a full four-bar drag-link topology — offset slider-cranks are generally a milder, more compact quick-return solution than dedicated drag-link shaper mechanisms.

### Worked Example

**Given:** $r = 40\ \text{mm}$, $l = 150\ \text{mm}$, offset $e = 25\ \text{mm}$, crank angular velocity $\omega = 60\ \text{rad/s}$ (constant), crank angle $\theta = 30°$.

**Step 1 — Slider position:**

$$e - r\sin\theta = 25 - 40\sin(30°) = 25 - 20 = 5\ \text{mm}$$



$$x_B = 40\cos(30°) + \sqrt{150^2 - 5^2} = 34.64 + \sqrt{22500 - 25} = 34.64 + 149.92 = 184.56\ \text{mm}$$

**Step 2 — Connecting rod angle:**

$$\sin\phi = \frac{5}{150} = 0.0333 \quad \Rightarrow \quad \phi \approx 1.91°$$

**Step 3 — Slider velocity:**

$$v_B = -40(60)\sin(30°) - \frac{40(60)\cos(30°)(5)}{149.92}$$



$$v_B = -1200 - \frac{2078.5 \times 5}{149.92} = -1200 - 69.3 = -1269.3\ \text{mm/s}$$

**[Unverified]** This numeric result depends on the specific sign/coordinate convention adopted (direction of positive $x_B$ and the assumed sense of $\theta$); the magnitude and general method are illustrative, and any specific application should fix and clearly state its own sign convention before quoting a numerical velocity or acceleration value.

### Diagram: Offset Slider-Crank Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 380">
<text x="310" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Offset Slider-Crank Mechanism (svg_diagram)</text>

<line x1="60" y1="140" x2="560" y2="140" stroke="#999" stroke-width="1" stroke-dasharray="4,3" />
<text x="500" y="130" font-size="11" fill="#999">slider travel line</text>

<circle cx="140" cy="240" r="4" fill="#000" />
<text x="120" y="265" font-size="12">O</text>

<line x1="140" y1="240" x2="140" y2="140" stroke="#e08b00" stroke-width="1.5" stroke-dasharray="3,3" />
<text x="148" y="195" font-size="11" fill="#e08b00">offset e</text>

<line x1="140" y1="240" x2="220" y2="180" stroke="#1a6dd8" stroke-width="3" />
<circle cx="220" cy="180" r="4" fill="#1a6dd8" />
<text x="228" y="178" font-size="12" fill="#1a6dd8">A</text>

<line x1="220" y1="180" x2="420" y2="140" stroke="#1a8f3c" stroke-width="3" />
<circle cx="420" cy="140" r="4" fill="#1a8f3c" />
<text x="428" y="138" font-size="12" fill="#1a8f3c">B (slider)</text>


<text x="150" y="220" font-size="11" fill="#333">θ</text>



<text x="380" y="155" font-size="11" fill="#333">φ</text>

</svg>

### Forward vs. Return Stroke Asymmetry

```mermaid
flowchart TD
    A[Crank rotates at constant omega through full 360 degrees] --> B[Extreme slider positions occur where connecting rod is perpendicular to crank]
    B --> C{Offset e nonzero?}
    C -->|e = 0, in-line| D[Extremes at theta = 0 and 180 degrees: equal forward/return angles]
    C -->|e not equal 0, offset| E[Extremes at unequal crank angles: theta_forward not equal theta_return]
    E --> F[Time ratio Q = theta_forward / theta_return, not equal to 1]
    D --> G[Symmetric motion, no quick-return effect]
    F --> H[Quick-return effect: one stroke faster than the other]
```

### Comparison: In-Line vs. Offset Slider-Crank

| Aspect | In-Line ($e=0$) | Offset ($e \neq 0$) |
| --- | --- | --- |
| Position equation | $x_B = r\cos\theta + \sqrt{l^2 - r^2\sin^2\theta}$ | $x_B = r\cos\theta + \sqrt{l^2-(e-r\sin\theta)^2}$ |
| Stroke symmetry | Forward and return strokes equal in crank-angle span | Forward and return strokes span unequal crank angles |
| Time ratio $Q$ | Exactly $1$ | $Q \neq 1$ (quick-return effect present) |
| Extreme slider positions occur at | $\theta = 0°, 180°$ (crank aligned with stroke line) | $\theta$ values where rod is perpendicular to crank (shifted from $0°/180°$) |
| Acceleration closed-form | Compact standard/approximate expressions available | More algebraically involved; typically solved numerically or via vector-loop method |
| Typical application motivation | General reciprocating machinery, standard engines | Applications wanting a built-in quick-return effect without a full drag-link four-bar |

### Common Pitfalls

- **Assuming the extreme (dead-center) slider positions occur at $\theta = 0°$ and $180°$ as in the in-line case:** for an offset mechanism, the extremes occur where the connecting rod is perpendicular to the crank, which is generally at different crank angles than the simple $0°/180°$ collinear positions — using the in-line assumption produces incorrect stroke-length and quick-return-ratio calculations.
- **Applying the in-line approximate acceleration formula $a_B \approx -r\omega^2(\cos\theta+\lambda\cos2\theta)$ to an offset mechanism:** this approximation is derived specifically for $e=0$ and does not correctly capture offset-mechanism acceleration behavior; a separate offset-specific differentiation or numerical evaluation is required.
- **Confusing offset slider-crank quick-return with drag-link four-bar quick-return:** both produce unequal forward/return stroke timing, but through different mechanism topologies and generally different achievable time-ratio ranges — an offset slider-crank is not simply a drag-link mechanism relabeled.
- **Neglecting sign convention consistency between position, velocity, and acceleration equations:** the offset term $(e - r\sin\theta)$ must be carried through consistently across all three levels of differentiation; a sign error introduced when defining offset direction propagates through velocity and acceleration results.

**Related Topics:**

- Analytical acceleration analysis by differentiation
- Quick-return mechanism synthesis using drag-link four-bars
- Complex-number (vector-loop) method for velocity and acceleration analysis
- Crank-rocker, double-crank, and double-rocker forms
- Shaper and slotting machine mechanism design
- Reciprocating engine primary and secondary inertia force analysis