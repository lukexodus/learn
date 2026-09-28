## Pin and bearing reaction forces

### Overview

Pin and bearing reaction forces are the joint-level force outputs produced by the full free-body-diagram/D'Alembert equilibrium solution of a mechanism (refer to free body diagrams of linkage members and D'Alembert's principle and inertia forces) — the specific magnitudes and directions of force transmitted through each revolute (pin) joint connecting adjacent links, or through the bearing supporting a rotating shaft at a ground connection. While the method of virtual work efficiently extracts only the input torque without solving for these reactions, pin and bearing reaction forces are themselves the essential design output whenever the actual pin, bushing, or rolling-element bearing at each joint must be sized — connecting the abstract force analysis of a mechanism directly to the bearing selection criteria and rolling contact bearing load ratings developed for the physical hardware at each joint.

### Obtaining Reaction Forces from the Equilibrium Solution

For each link isolated via free body diagram, the unknown pin reaction force components (two per pin joint in planar analysis, per the joint reaction classification established previously) emerge directly as the solution variables of the link's equilibrium equations:

$$\sum F_x = 0 \;\Rightarrow\; R_x \text{ (solved)} \qquad \sum F_y = 0 \;\Rightarrow\; R_y \text{ (solved)}$$

with the resultant reaction magnitude and direction at each pin given by:

$$R = \sqrt{R_x^2 + R_y^2} \qquad \theta_R = \arctan\left(\frac{R_y}{R_x}\right)$$

**Equal and opposite pairs:** because each pin joint connects exactly two links, the reaction force solved from one link's equilibrium equations at that pin must appear as an **equal-and-opposite** force in the neighboring link's free body diagram (Newton's third law) — this consistency check (verifying that the reaction computed from one link matches, in equal-and-opposite form, the reaction independently computed or applied to the adjacent link) is a standard and valuable error-check when solving a multi-link mechanism's equilibrium system, particularly when using the sequential link-by-link solution order introduced under free body diagrams of linkage members.

### Rotating vs. Non-Rotating Reaction Direction — Significance for Bearing Life

A critical distinction for downstream bearing sizing (refer to rolling contact bearing load ratings) is whether the reaction force direction at a given pin/bearing **rotates** relative to the bearing's inner or outer ring as the mechanism cycles, or remains fixed in direction:

- **Rotating-direction reaction** (common at a crank pin or any joint where the connecting link continuously rotates relative to the reaction direction): the load zone on the bearing raceway sweeps around the full circumference over one mechanism cycle, distributing fatigue loading around the entire raceway — generally favorable for bearing life, since no single point on the raceway experiences the peak load repeatedly every cycle.
- **Fixed-direction (or narrow-range oscillating) reaction:** if the reaction force direction remains largely constant (or oscillates within a narrow angular range) relative to the bearing ring across the mechanism's cycle, the same raceway region experiences peak load on every single cycle, which can produce localized fatigue damage (and, in the specific case of small-amplitude oscillation without full rotation, fretting/false brinelling risk, as covered under bearing failure analysis) at a rate not directly reflected in the simple L10 life equation, which implicitly assumes continuous rotation distributing load around the full raceway.

[Inference] This distinction is why a full mechanism cycle's reaction force analysis — not just the peak reaction magnitude at a single "worst" position — is generally recommended before finalizing bearing selection at a given joint: the *direction* history of the reaction force across the cycle, not only its peak magnitude, materially affects the appropriate bearing life assessment and the applicability of standard L10-type fatigue life calculations, particularly for joints exhibiting largely fixed-direction or narrow-oscillation loading rather than full-rotation loading.

### Peak Reaction Force Across the Mechanism Cycle

Because both the external process load and the D'Alembert inertia contributions (refer to D'Alembert's principle and shaking force and shaking moment) vary continuously as the mechanism moves through its operating cycle, pin and bearing reaction forces are generally **not constant** — the reaction at any given joint typically reaches a distinct peak magnitude at some specific crank angle or mechanism position, which may not coincide with the position of peak external process load alone, since the inertial contribution (superposed per the superposition method in force analysis) can add to or subtract from the process-load contribution depending on the relative direction and timing of each.

**Practical implication:** correct bearing/pin sizing requires identifying the **peak reaction force magnitude across the full mechanism cycle** — not simply evaluating the reaction at the position of maximum external process load — since at high operating speed, the inertial contribution to the reaction can exceed the static process-load contribution at some other cycle position entirely (a direct consequence of the speed-squared scaling of inertia forces established under shaking force and shaking moment), making a full cycle sweep of the reaction force calculation (typically performed at a series of discrete crank angle increments, e.g., every 5° or 10° around a full revolution) standard practice for mechanisms operating at meaningfully high speed.

### Worked Example — Pin Reaction at a Crank Pin

A crank pin connects the crank (input link) to the connecting rod in a slider-crank mechanism. At a specific crank angle, the equilibrium solution for the crank (accounting for the two-force-member connecting rod force, per the simplification established under free body diagrams of linkage members, plus the crank's own D'Alembert inertia terms) yields:

$$R_x = 620\text{ N} \qquad R_y = -340\text{ N}$$

**Reaction magnitude and direction:**

$$R = \sqrt{620^2 + 340^2} = \sqrt{384{,}400 + 115{,}600} = \sqrt{500{,}000} \approx 707\text{ N}$$



$$\theta_R = \arctan\left(\frac{-340}{620}\right) = -28.7°$$

This 707 N reaction, at this specific crank angle, represents one data point in the full-cycle reaction force sweep; the bearing at this crank pin location must be sized against the **peak** value of this magnitude found across all crank angles in the cycle, not this single-position value alone, following the peak-reaction-across-cycle principle established above.

**Connection to bearing life calculation:** once the peak equivalent dynamic load $P$ (here, effectively the peak radial reaction magnitude $R_{\max}$ from the full-cycle sweep, assuming purely radial loading at this pin) is established, this value feeds directly into the standard L10 life equation from rolling contact bearing load ratings:

$$L_{10} = \left(\frac{C}{R_{\max}}\right)^p$$

connecting the mechanism force analysis output directly to the bearing selection and life-rating methodology developed in the bearings and tribology material.

### Reaction Force Diagram Across a Full Cycle

A standard engineering deliverable in mechanism force analysis is the **reaction force polar diagram** (or, equivalently, a plot of reaction force magnitude and direction against crank angle) — plotting the reaction force vector's tip position (in a frame fixed to the rotating link, if assessing rotating-vs-fixed-direction bearing loading, or in a ground-fixed frame, depending on which reference frame is relevant to the specific bearing being assessed) as the mechanism completes one full cycle. This diagram directly reveals:

- The peak reaction magnitude (for L10 life/static safety factor sizing).
- Whether the reaction direction sweeps through a full 360° (favorable, distributed raceway loading) or remains confined to a narrow angular sector (less favorable, concentrated raceway loading) relative to the bearing ring.
- The crank angle(s) at which peak loading occurs, useful for correlating with specific mechanism events (e.g., a punch press's peak reaction typically coincides with the position of maximum process/cutting load, but may be shifted somewhat by the superposed inertial contribution).

### Design Workflow Connecting Force Analysis to Bearing Selection

1. Perform kinematic (position/velocity/acceleration) analysis across the full mechanism cycle.
2. Perform link-by-link free body diagram equilibrium solution (or, if only input torque is needed at this stage, the method of virtual work) at each cycle position, incorporating D'Alembert inertia terms.
3. Extract pin/bearing reaction force components at each joint of interest, at each cycle position.
4. Construct the reaction force polar diagram or peak-value summary for each joint.
5. Classify each joint's loading as rotating-direction or fixed/narrow-oscillation-direction relative to the bearing ring.
6. Feed the peak equivalent reaction load into the bearing selection process (per bearing selection criteria and rolling contact bearing load ratings), applying appropriate care for joints with unfavorable fixed-direction loading characteristics.

### Comparison — Reaction Force Direction Character and Bearing Implications

| Loading Character | Example Joint | Raceway Load Distribution | Bearing Life Consideration |
| --- | --- | --- | --- |
| Full-rotation reaction direction | Crank pin in continuously rotating crank | Distributed around full raceway circumference | Standard L10 fatigue life applies directly |
| Narrow-oscillation reaction direction | Rocker arm pivot in a four-bar linkage with limited rocker swing | Concentrated in a narrow raceway sector | Elevated local fatigue risk; fretting/false brinelling risk if amplitude very small |
| Fixed reaction direction | Ground pivot in some slider mechanisms with unidirectional process load | Single fixed raceway contact zone | Highest local fatigue risk; may need special bearing type or reinforced raceway design |

### Illustration — Reaction Force Polar Diagram Concept

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Reaction Force Direction Across Mechanism Cycle (svg_diagram)</text>

<g>
<text x="160" y="55" text-anchor="middle" font-size="12" font-weight="bold">Full-Rotation Loading</text>
<circle cx="160" cy="180" r="80" fill="none" stroke="#cfd8dc" stroke-width="1" />
<path d="M 160,100 A 80 80 0 1 1 159,100" fill="none" stroke="#2b5d8a" stroke-width="3" stroke-dasharray="2,3" />
<text x="160" y="280" text-anchor="middle" font-size="10">Load sweeps full 360° of raceway</text>
</g>

<g>
<text x="480" y="55" text-anchor="middle" font-size="12" font-weight="bold">Narrow-Oscillation Loading</text>
<circle cx="480" cy="180" r="80" fill="none" stroke="#cfd8dc" stroke-width="1" />
<path d="M 500 105 A 80 80 0 0 1 545 155" fill="none" stroke="#a84300" stroke-width="4" />
<text x="480" y="280" text-anchor="middle" font-size="10">Load confined to narrow raceway sector</text>
</g>
</svg>

### Reaction Force Analysis Process Flow

```mermaid
flowchart TD
    A[Perform full-cycle kinematic analysis: position, velocity, acceleration] --> B[Solve link-by-link equilibrium with D'Alembert inertia terms at each cycle position]
    B --> C[Extract pin/bearing reaction Rx, Ry at each joint of interest per position]
    C --> D[Compute reaction magnitude R and direction theta_R at each position]
    D --> E[Compile reaction force polar diagram across full cycle]
    E --> F{Reaction direction sweeps full 360 relative to bearing ring?}
    F -->|Yes| G[Standard L10 fatigue life calculation applies directly]
    F -->|No, narrow oscillation or fixed| H[Flag elevated local fatigue/fretting risk]
    G --> I[Identify peak R_max across cycle]
    H --> I
    I --> J[Feed R_max as equivalent dynamic load into bearing selection]
```

**Related Topics**

- Free body diagrams and static/dynamic equilibrium equation solving per link
- D'Alembert's principle and inertia force/torque contributions to joint reactions
- Rolling contact bearing L10 life rating and equivalent dynamic load
- Bearing failure analysis: fretting and false brinelling from narrow-oscillation loading
- Shaking force and shaking moment as the ground-joint reaction summary
- Method of virtual work as a complementary technique when only input torque is needed