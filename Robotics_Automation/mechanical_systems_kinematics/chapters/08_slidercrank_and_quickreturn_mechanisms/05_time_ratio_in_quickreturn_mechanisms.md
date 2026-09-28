## Time Ratio in Quick-Return Mechanisms


### Conceptual Foundation

The time ratio is the standard quantitative metric for characterizing the degree of asymmetry between the working (forward, cutting) stroke and the return stroke in any quick-return mechanism. Because all mechanisms discussed in this chapter — the offset slider-crank, the drag-link four-bar, the Whitworth mechanism, and the crank-shaper mechanism — achieve their unequal-stroke effect through different geometric means, the time ratio serves as a unifying, comparable design metric across the entire family, independent of which specific linkage topology is used to achieve it.

### Formal Definition

For a mechanism driven by a crank rotating at constant angular velocity $\omega$, the crank angle swept during the working stroke ($\theta_w$) and during the return stroke ($\theta_r$) satisfy:

$$\theta_w + \theta_r = 360°$$

Since crank angular velocity is constant, the *time* spent in each stroke is directly proportional to the *crank angle* swept during that stroke:

$$t_w \propto \theta_w, \qquad t_r \propto \theta_r$$

The **time ratio** $Q$ is defined as:

$$Q = \frac{t_w}{t_r} = \frac{\theta_w}{\theta_r} = \frac{\theta_w}{360° - \theta_w}$$

By convention, $Q$ is normally expressed as $Q \geq 1$ (working stroke slower/longer in crank-angle terms than the return stroke), since the entire purpose of a quick-return mechanism is to make the non-productive return stroke faster than the productive working stroke.

### Locating the Extreme (Stroke-Boundary) Positions

The crank angles $\theta_w$ and $\theta_r$ are bounded by the two configurations at which the output (ram or slider) reaches its extreme positions — the points where its velocity instantaneously reverses direction. The specific geometric condition defining these extreme configurations **differs by mechanism type**, which is why the time-ratio formula takes a different explicit form for each mechanism family:

| Mechanism | Extreme-Position Condition | Governing Relation |
| --- | --- | --- |
| In-line slider-crank | Crank collinear with stroke line ($\theta = 0°, 180°$) | Symmetric; $Q = 1$ always |
| Offset slider-crank | Connecting rod perpendicular to crank | No single closed-form angle; solved from position equation |
| Drag-link (double-crank) four-bar | Crank collinear with coupler (fully extended/folded configurations) | Derived from four-bar loop-closure geometry at those configurations |
| Whitworth mechanism | Slotted-link line tangent to driving-crank circle | $\sin(\beta/2) = d/r_2$ |
| Crank-shaper mechanism | Slotted-link line tangent to driving-crank circle (same condition, opposite regime) | $\sin(\alpha/2) = r_2/d$ |

**[Inference]** The recurring appearance of a tangent-line condition (Whitworth and crank-shaper) versus a collinearity condition (offset slider-crank, drag-link four-bar) reflects a deeper structural distinction: mechanisms built around a slotted link sliding on a driving pin locate their stroke-boundary configurations via a tangency condition between the pin's circular path and the slot's instantaneous line, whereas mechanisms built from rigid pin-jointed links locate their stroke boundaries via a collinearity condition between adjacent rigid links.

### Time Ratio for the In-Line Slider-Crank (Baseline Case)

For the ordinary in-line slider-crank ($e=0$, no offset), the extreme slider positions occur precisely at $\theta = 0°$ and $\theta = 180°$ — exactly $180°$ apart, regardless of the crank-to-rod length ratio $\lambda$. Therefore:

$$\theta_w = \theta_r = 180° \quad \Rightarrow \quad Q = 1$$

This confirms the in-line slider-crank has **no inherent quick-return effect** — it is the reference baseline against which all quick-return variants are measured, and the entire purpose of the offset, drag-link, Whitworth, and crank-shaper variants is to break this symmetry.

### Time Ratio for the Offset Slider-Crank

As established in the offset slider-crank analysis, the extreme slider positions occur where the connecting rod is perpendicular to the crank, at crank angles that are **not** $180°$ apart once $e \neq 0$. No single simple closed-form expression for $\theta_w$ exists in general; the specific crank angles at the extremes must be solved from the governing position/perpendicularity condition for the given $r$, $l$, and $e$ values, and $Q$ then follows from those two solved angles substituted into the general definition above.

**[Inference]** Because there is no compact closed-form time-ratio formula for the offset slider-crank comparable to the tangent-based formulas available for the Whitworth and crank-shaper mechanisms, the offset slider-crank is generally considered the mildest, least analytically convenient, and typically most modest-ratio member of the quick-return family — offering some quick-return benefit with minimal added mechanism complexity, but without the strong, cleanly-formulaic ratios achievable by the dedicated Whitworth/crank-shaper topologies.

### Time Ratio for the Whitworth and Crank-Shaper Mechanisms (Recap)

As derived in their respective sections:

$$\text{Whitworth } (r_2 > d): \quad \sin\left(\frac{\beta}{2}\right) = \frac{d}{r_2}, \qquad Q = \frac{360°-\beta}{\beta}$$



$$\text{Crank-shaper } (r_2 < d): \quad \sin\left(\frac{\alpha}{2}\right) = \frac{r_2}{d}, \qquad Q = \frac{360°-\alpha}{\alpha}$$

**Design trend across both regimes:** as the ratio $r_2/d$ increases from near $0$ toward $1$ (crank-shaper regime) and then continues increasing beyond $1$ (transitioning into the Whitworth regime), the achievable time ratio increases monotonically from near $1$ (nearly symmetric) toward increasingly large values, with the Whitworth regime ($r_2/d$ well above $1$) capable of producing substantially larger $Q$ than is practically achievable within the crank-shaper regime alone.

### Worked Comparative Example

**Objective:** compare time ratios across three mechanism types sharing a similar general "footprint" scale, to illustrate the relative strength of quick-return effect achievable by each.

**Case 1 — Whitworth**, $r_2 = 100\ \text{mm}$, $d = 40\ \text{mm}$ (as computed in the Whitworth section):

$$Q \approx 6.63$$

**Case 2 — Crank-shaper**, $r_2 = 60\ \text{mm}$, $d = 100\ \text{mm}$ (as computed in the crank-shaper section):

$$Q \approx 3.88$$

**Case 3 — Offset slider-crank**, $r=40\ \text{mm}$, $l=150\ \text{mm}$, $e=25\ \text{mm}$: **[Unverified]** computing the precise time ratio for this case requires numerically solving for the two crank angles at which the connecting rod is perpendicular to the crank, which was not carried through to a specific $\theta_w$/$\theta_r$ pair in the earlier offset slider-crank worked example (only position and velocity at a single arbitrary configuration were computed there); a full time-ratio determination for that example would require an additional dedicated calculation beyond what was shown previously, and no numeric $Q$ value should be quoted here without performing it.

**Qualitative ranking (established pattern, not from the incomplete Case 3 calculation above):** Whitworth mechanisms, operated well within their regime ($r_2/d$ substantially greater than $1$), generally achieve the largest time ratios among the mechanisms surveyed in this chapter; crank-shaper and drag-link four-bar mechanisms typically achieve moderate ratios; offset slider-crank mechanisms typically achieve the most modest ratios, trading a smaller quick-return effect for reduced mechanism complexity.

### Diagram: Time Ratio Concept (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 360">
<text x="300" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Time Ratio: Unequal Crank-Angle Sweep (svg_diagram)</text>

<circle cx="300" cy="200" r="120" fill="none" stroke="#999" stroke-width="1.5" />
<circle cx="300" cy="200" r="3" fill="#000" />
<text x="290" y="220" font-size="11">crank center</text>

<line x1="300" y1="200" x2="380" y2="110" stroke="#1a6dd8" stroke-width="2.5" />
<circle cx="380" cy="110" r="4" fill="#1a6dd8" />
<text x="388" y="105" font-size="11" fill="#1a6dd8">extreme position 1</text>

<line x1="300" y1="200" x2="185" y2="245" stroke="#d81a1a" stroke-width="2.5" />
<circle cx="185" cy="245" r="4" fill="#d81a1a" />
<text x="90" y="255" font-size="11" fill="#d81a1a">extreme position 2</text>

<path d="M 380 110 A 120 120 0 1 1 185 245" fill="none" stroke="#1a8f3c" stroke-width="4" />
<text x="230" y="80" font-size="12" fill="#1a8f3c" font-weight="bold">θw (working stroke, larger arc)</text>

<path d="M 185 245 A 120 120 0 0 1 380 110" fill="none" stroke="#e08b00" stroke-width="4" />
<text x="340" y="270" font-size="12" fill="#e08b00" font-weight="bold">θr (return stroke, smaller arc)</text>
</svg>

### Selection Logic Across the Mechanism Family

```mermaid
flowchart TD
    A[Quick-return effect required] --> B{Magnitude of time ratio needed?}
    B -->|Mild, Q close to 1| C[Offset slider-crank: simplest added complexity]
    B -->|Moderate| D{Prefer oscillating or fully rotating slotted link?}
    D -->|Oscillating slotted link, r2 less than d| E[Crank-shaper mechanism]
    D -->|Fully rotating slotted link, r2 greater than d| F[Whitworth mechanism: can reach large Q]
    B -->|Moderate, four-bar topology preferred| G[Drag-link double-crank four-bar]
    C --> H[Compute Q from mechanism-specific geometric relation]
    E --> H
    F --> H
    G --> H
```

### Design Selection Considerations

| Factor | Favors Offset Slider-Crank | Favors Whitworth / Crank-Shaper | Favors Drag-Link Four-Bar |
| --- | --- | --- | --- |
| Required $Q$ magnitude | Low to moderate | Moderate to high (Whitworth) | Moderate |
| Mechanism complexity tolerance | Lowest (minimal modification to standard slider-crank) | Moderate (requires slotted link and sliding block) | Moderate (four rigid pin joints, no sliding contact) |
| Sliding-contact wear tolerance | Standard slider-crank wear profile | Additional sliding-block wear at slot interface | No sliding contact; only rotating pin joints |
| Closed-form design formula availability | Limited (numeric solution generally needed) | Compact closed-form ($\sin(\beta/2)=d/r_2$ or $\sin(\alpha/2)=r_2/d$) | Requires four-bar loop-closure geometry at extremes |
| Historical/legacy association | General reciprocating machinery | Mechanical shapers, slotting machines | Shaper quick-return feed mechanisms |

### Common Pitfalls

- **Assuming a single universal time-ratio formula applies across all quick-return mechanism types:** each mechanism family locates its stroke-boundary (extreme) configurations via a different geometric condition (collinearity for rigid-link mechanisms, tangency for slotted-link mechanisms), so the specific formula for $\theta_w$ and $\theta_r$ must match the mechanism topology actually being analyzed.
- **Confusing the direction of the inequality in $Q$:** by the convention used here, $Q \geq 1$ always corresponds to the working stroke being *slower* (larger crank-angle sweep) than the return stroke; inverting this convention (defining $Q$ as return-over-working) is used in some references, so the specific convention should always be confirmed before comparing quoted $Q$ values across sources.
- **Treating time ratio as the sole design criterion for quick-return mechanism selection:** transmission angle, mechanical complexity, sliding-contact wear, and overall envelope/packaging constraints must be considered alongside the achievable time ratio — a mechanism offering the largest $Q$ is not automatically the best overall choice for a given application.
- **Extrapolating the offset slider-crank's time ratio behavior using formulas derived for the Whitworth or crank-shaper mechanisms:** because the offset slider-crank's extreme positions are defined by a perpendicularity condition on the connecting rod rather than a tangency condition on a slotted link, its time ratio cannot be computed using the Whitworth/crank-shaper tangent-angle formulas — a distinct, generally numeric, position-equation-based solution is required.

**Related Topics:**

- Kinematics of the offset slider-crank mechanism
- The Whitworth quick-return mechanism
- The crank-shaper mechanism
- The Scotch yoke mechanism
- Quick-return mechanism synthesis using drag-link four-bars
- Transmission angle optimization