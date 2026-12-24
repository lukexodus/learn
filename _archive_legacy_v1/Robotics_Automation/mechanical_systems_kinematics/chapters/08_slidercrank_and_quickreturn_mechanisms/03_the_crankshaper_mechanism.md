## The Crank-Shaper Mechanism

### Conceptual Foundation

The crank-shaper mechanism is an inversion of the slider-crank chain in which the traditionally fixed slotted guide link is instead pivoted and allowed to oscillate (rather than fully rotate), while a driving crank pin slides within its slot. This produces a reciprocating output motion with unequal forward and return stroke durations from a constant-speed rotary input — the defining quick-return behavior shared with the closely related Whitworth mechanism, but achieved through an **oscillating** rather than **fully rotating** slotted link. It is the linkage most directly associated with mechanical shaper machines (hence the name), where a cutting tool must advance slowly under load and retract quickly on the non-cutting stroke.

### Distinction from the Whitworth Mechanism

Both the crank-shaper mechanism and the Whitworth mechanism are inversions of the same underlying slider-crank chain, and both use a driving crank pin sliding within a slotted link driven from a second, offset fixed pivot. The distinguishing geometric condition is the relationship between the driving crank radius $r_2$ and the fixed center distance $d$:

$$\text{Crank-shaper: } \quad r_2 < d \qquad \text{(slotted link oscillates, does not complete a full rotation)}$$



$$\text{Whitworth: } \quad r_2 > d \qquad \text{(slotted link rotates fully, non-uniformly)}$$

**[Inference]** This means the crank-shaper and Whitworth mechanisms are not two independently invented linkages but rather two distinct kinematic regimes of the *same* topological arrangement, distinguished purely by whether the driving crank radius is smaller or larger than the fixed center distance. Many references treat "crank-shaper mechanism" as the general name for this inverted-slider-crank quick-return family, with the Whitworth condition ($r_2 > d$) representing a specific, more pronounced special case within it — terminology conventions vary somewhat between sources on exactly where the naming boundary is drawn.

### Mechanism Topology

- $O_2$ — fixed pivot of the **driving crank** (rotates continuously at constant input angular velocity $\omega_2$)
- $A$ — driving crank pin, $O_2A = r_2$
- $O_4$ — fixed pivot of the **slotted (oscillating) link**, at fixed center distance $d = O_2O_4$ from $O_2$
- Slotted link (link 4) — pivoted at $O_4$; contains a slot along which a sliding block, engaging pin $A$, travels
- $B$ — end of the slotted link, connected via a coupler/connecting rod to the reciprocating ram (tool-carrying slider)

Because $r_2 < d$, pin $A$'s circular path (radius $r_2$, centered at $O_2$) never reaches far enough from $O_4$ to force the slotted link past a certain maximum swing angle in either direction — the slotted link is geometrically confined to **oscillate** back and forth rather than complete a full rotation.

### Extreme (Dead-Center) Positions of the Slotted Link

The slotted link reaches its two extreme angular positions when the line $O_4A$ (from the slotted link's pivot to the driving pin) is **tangent** to the circle traced by pin $A$ — equivalently, when $O_4A$ is perpendicular to the driving crank $O_2A$ at that instant. These two tangent configurations define the boundary between the forward (working) and return strokes of the ram.

**Angle subtended at $O_2$ between the two tangent lines from $O_4$:** using basic right-triangle geometry (since $O_2A \perp O_4A$ at each tangent point):

$$\sin\left(\frac{\alpha}{2}\right) = \frac{r_2}{d}$$

where $\alpha$ is the angle (measured at $O_2$, the driving crank's pivot) swept by the driving crank while the slotted link moves in one direction of its oscillation (conventionally taken as corresponding to the **return** stroke, matching the faster angular sweep of the slotted link during that portion — see Time Ratio below for the precise assignment).

### Time Ratio (Quick-Return Ratio)

The crank sweeps angle $\alpha$ during one stroke (typically the faster return stroke, since the slotted link's angular velocity is higher when the driving pin is farther from $O_4$'s line of nearest approach) and the complementary angle $(360° - \alpha)$ during the other (working) stroke:

$$Q = \frac{\text{time of working stroke}}{\text{time of return stroke}} = \frac{360° - \alpha}{\alpha}$$

**[Inference]** As $r_2/d \to 0$ (crank radius much smaller than the center distance), $\alpha \to 0°$ as well, and the time ratio $Q$ approaches its minimum practical value close to $1$ (nearly symmetric strokes); as $r_2/d \to 1^-$ (approaching, but staying below, the Whitworth boundary condition $r_2 = d$), $\alpha \to 180°$ and the mechanism approaches the transitional geometry connecting to the Whitworth regime, with $Q \to 1$ from the *opposite* direction of extreme quick-return behavior described for the Whitworth case — the crank-shaper's achievable range of $Q$ for $r_2 < d$ is generally more modest than the strong quick-return ratios achievable well within the Whitworth ($r_2 > d$) regime.

### Worked Example

**Given:** Driving crank radius $r_2 = 60\ \text{mm}$, center distance $d = 100\ \text{mm}$.

**Step 1 — Verify crank-shaper condition:**

$$r_2 < d \quad \Rightarrow \quad 60 < 100 \quad \checkmark \quad (\text{oscillating slotted link, not the Whitworth full-rotation case})$$

**Step 2 — Compute the swept angle $\alpha$:**

$$\sin\left(\frac{\alpha}{2}\right) = \frac{60}{100} = 0.60$$



$$\frac{\alpha}{2} = \arcsin(0.60) \approx 36.87°$$



$$\alpha \approx 73.74°$$

**Step 3 — Compute the time ratio:**

$$Q = \frac{360° - 73.74°}{73.74°} = \frac{286.26°}{73.74°} \approx 3.88$$

The working stroke takes approximately $3.9$ times as long as the return stroke — a clear quick-return effect, though comparatively more modest than the Whitworth example computed for $r_2/d = 2.5$ in the related topic, consistent with the general trend that a larger $r_2/d$ ratio (up to the Whitworth transition) produces a stronger quick-return effect.

**[Unverified]** As with the Whitworth case, the precise numeric assignment of which computed angle corresponds to the working versus return stroke, and the exact convention for measuring $\alpha$, can vary slightly between textbook presentations; the qualitative trend (larger $r_2/d$ ratio yields a larger time ratio $Q$) is the robust underlying principle.

### Slotted Link Angular Displacement

Unlike the Whitworth case (full rotation), the crank-shaper's slotted link angular position $\theta_4$ can be expressed directly as a bounded function of the driving crank angle $\theta_2$:

$$\tan\theta_4 = \frac{r_2\sin\theta_2}{d - r_2\cos\theta_2}$$

**[Inference]** This closed-form relationship is the standard basis for both graphical and analytical velocity/acceleration analysis of the crank-shaper mechanism: differentiating once with respect to time yields the slotted link's angular velocity $\dot\theta_4$ as a function of $\theta_2$ and $\omega_2$, and differentiating again yields its angular acceleration — following the same differentiation-based analytical approach established generally for mechanism acceleration analysis, adapted to this specific closed-form position relationship.

### Diagram: Crank-Shaper Mechanism Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Crank-Shaper Mechanism — Oscillating Slotted Link (svg_diagram)</text>

<circle cx="220" cy="240" r="4" fill="#000" />
<text x="195" y="265" font-size="12">O4 (slotted link pivot)</text>

<circle cx="340" cy="240" r="4" fill="#000" />
<text x="348" y="265" font-size="12">O2 (driving crank pivot)</text>
<line x1="220" y1="240" x2="340" y2="240" stroke="#e08b00" stroke-width="1.5" stroke-dasharray="3,3" />
<text x="260" y="232" font-size="10" fill="#e08b00">d</text>

<circle cx="340" cy="240" r="55" fill="none" stroke="#999" stroke-width="1" stroke-dasharray="2,2" />

<line x1="220" y1="240" x2="320" y2="160" stroke="#d81a1a" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="220" y1="240" x2="320" y2="320" stroke="#d81a1a" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="140" y="150" font-size="10" fill="#d81a1a">tangent limits define oscillation range</text>

<line x1="340" y1="240" x2="380" y2="190" stroke="#1a6dd8" stroke-width="3" />
<circle cx="380" cy="190" r="4" fill="#1a6dd8" />
<text x="388" y="188" font-size="12" fill="#1a6dd8">A (driving pin)</text>

<line x1="220" y1="240" x2="380" y2="190" stroke="#1a8f3c" stroke-width="3" />
<text x="260" y="200" font-size="11" fill="#1a8f3c">slotted link (oscillates within tangent limits)</text>

<text x="320" y="390" text-anchor="middle" font-size="12" fill="#333">r2 (driving crank radius) less than d (center distance): slotted link oscillates, does not fully rotate</text>

</svg>

### Cycle Behavior

```mermaid
flowchart TD
    A[Driving crank O2A rotates continuously at constant omega2] --> B[Pin A slides within slot of oscillating link 4]
    B --> C{Is pin A within tangent-limited arc as seen from O4?}
    C --> D[Slotted link oscillates between two tangent-defined extreme angles]
    D --> E{Crank angular position phase}
    E -->|Faster slotted-link angular sweep segment, angle alpha| F[Ram moves through return stroke]
    E -->|Slower slotted-link angular sweep segment, angle 360 minus alpha| G[Ram moves through working stroke]
    F --> H[Time ratio Q = working stroke time / return stroke time]
    G --> H
```

### Comparison Summary: Crank-Shaper vs. Whitworth

| Aspect | Crank-Shaper ($r_2 < d$) | Whitworth ($r_2 > d$) |
| --- | --- | --- |
| Slotted link motion | Oscillates within tangent-defined limits | Rotates fully, non-uniformly |
| Governing relation | $\sin(\alpha/2) = r_2/d$ | $\sin(\beta/2) = d/r_2$ |
| Typical time ratio $Q$ | Moderate (approaches 1 as $r_2/d \to 0$) | Can be large (strong quick-return as $r_2/d$ grows) |
| Historical machine association | Mechanical shaper machines (namesake application) | Also shapers/slotters; sometimes used interchangeably in casual terminology |
| Underlying topology | Same inverted slider-crank family; differs only in $r_2$ vs. $d$ | Same inverted slider-crank family; differs only in $r_2$ vs. $d$ |

### Practical Application Context

**[Inference]** The crank-shaper mechanism's namesake application — the mechanical shaper machine tool — historically used this linkage specifically because it delivers the quick-return principle (slow, powerful cutting stroke; fast, unloaded return stroke) from a single constant-speed rotary input, without requiring a separate variable-speed drive mechanism. As with the Whitworth mechanism, **[Speculation]** modern CNC and servo-driven machine tools have largely superseded purely mechanical quick-return linkages of this type in new equipment, though the crank-shaper mechanism remains foundational in kinematics curricula both for its own sake and as the conceptual bridge connecting the offset slider-crank, drag-link four-bar, and Whitworth mechanisms into a single unified inverted-slider-crank family.

### Common Pitfalls

- **Confusing the crank-shaper's oscillating slotted link with the Whitworth's fully rotating slotted link:** the single governing distinction is the sign of $(r_2 - d)$; verifying this inequality is the essential first step before applying either mechanism's specific formulas.
- **Applying the Whitworth time-ratio formula ($\sin(\beta/2) = d/r_2$) to a crank-shaper geometry, or vice versa:** the two formulas are not interchangeable — using the wrong one (e.g., because $d/r_2$ exceeds $1$ when $r_2 < d$, making $\arcsin$ undefined) is a common and easily caught error, since the Whitworth formula becomes mathematically invalid outside its own regime.
- **Assuming the slotted link's angular displacement is a simple sinusoidal function of crank angle:** the relation $\tan\theta_4 = \dfrac{r_2\sin\theta_2}{d - r_2\cos\theta_2}$ is not a simple sinusoid; treating it as one when estimating velocity or acceleration behavior introduces significant error, particularly near the tangent (extreme) configurations.
- **Overlooking that "crank-shaper mechanism" terminology sometimes refers broadly to the entire inverted-slider-crank quick-return family (including the Whitworth case) in some references:** when consulting external sources, confirming which specific $r_2$-versus-$d$ regime a given reference's "crank-shaper" terminology assumes avoids formula-misapplication errors.

**Related Topics:**

- The Whitworth quick-return mechanism
- Kinematics of the offset slider-crank mechanism
- Inversions of the slider-crank mechanism
- Quick-return mechanism synthesis using drag-link four-bars
- Shaper and slotting machine mechanism design
- Analytical acceleration analysis by differentiation