## Quantitative Feedback Theory (QFT)

### Overview

Quantitative Feedback Theory (QFT), developed by Isaac Horowitz starting in the 1960s and matured through the 1970s-1990s, is a frequency-domain robust control design methodology built directly on classical Bode/Nichols-chart loop-shaping techniques, extended to explicitly and quantitatively handle plant uncertainty. Where $H_\infty$ Control Fundamentals and Mu-Synthesis and Structured Singular Value approach robustness through state-space Riccati/LMI machinery and abstract norm-bounded uncertainty sets, QFT works directly in the classical frequency domain: plant uncertainty is represented as a **template** (a region on the Nichols chart at each frequency), and the controller is shaped graphically/numerically to satisfy performance bounds while keeping the nominal open loop outside forbidden regions across the entire uncertainty template. This gives QFT a strong practical appeal to engineers already fluent in classical Bode/Nichols design, and it is often praised for directly visualizing exactly how much design margin exists at each frequency, rather than compressing all information into a single scalar ($\gamma$ or $\mu$).

### Core Philosophy: Quantify Before Shaping

QFT's defining principle is captured in its name: **quantify** the uncertainty and performance requirements numerically and graphically *before* attempting to shape the loop, so that the controller design directly targets the minimum feedback (minimum bandwidth, minimum gain) needed to meet specifications — no more. This contrasts with $H_\infty$/$\mu$ approaches, which pose the entire problem as a single optimization and let the solver find the answer; QFT instead makes the designer directly responsible for interpreting graphical bounds and shaping the loop by hand (or via numerical loop-shaping aids), which proponents argue yields more transparent, often lower-order, and less conservative controllers, at the cost of requiring more designer expertise and iteration than a "black-box" numerical synthesis.

### Step 1: Plant Templates

For a plant family $G(s, \theta)$ parameterized by uncertain physical parameters $\theta$ ranging over a known set (see Sources of Model Uncertainty), QFT computes, at each frequency $\omega_i$ of interest, the **template** $\mathcal{T}(j\omega_i)$: the region in the Nichols chart (gain in dB vs. phase in degrees) swept out by $G(j\omega_i, \theta)$ as $\theta$ ranges over its entire uncertainty set.

```mermaid
flowchart TD
    A[Parametric uncertainty set for theta: mass, friction, etc.] --> B[Evaluate G jw_i, theta at grid of theta values]
    B --> C[Plot resulting gain/phase points on Nichols chart at frequency w_i]
    C --> D[Template T jw_i = convex hull / boundary of swept region]
    D --> E[Repeat for each frequency of interest across the design bandwidth]
```

Templates are typically computed at a logarithmically spaced set of frequencies spanning the region relevant to the design (roughly, from below the desired closed-loop bandwidth to above the frequency where unmodeled dynamics dominate). Template size (spread on the Nichols chart) directly visualizes how much the plant uncertainty matters at each frequency — templates are often small at very low and very high frequency (where the parametric variation has little effect) and largest in the crossover region, which is precisely where robust design is hardest, mirroring the crossover-region conflict identified in Robust Stability vs Robust Performance Tradeoffs.

### Step 2: Performance Specifications as Bounds

QFT translates each performance and robustness requirement into a **bound** — a curve on the Nichols chart, at each frequency, that the nominal open-loop transfer function $L_0(j\omega) = G_0(j\omega)K(j\omega)$ (using an arbitrarily chosen but fixed **nominal plant** $G_0$ from within the uncertainty set) must lie on the correct side of. Common QFT specifications include:

- **Robust stability bound**: derived from a specified minimum stability margin (e.g., gain margin, phase margin, or equivalently a maximum peak closed-loop magnitude $M_p$), this bound ensures that for *every* plant in the template — not just the nominal one — the closed loop retains adequate stability margin. Because the template has finite size, this bound is generally *tighter* (more restrictive on $L_0$) than the corresponding single-plant stability margin requirement would be, by an amount that grows with template size at that frequency.
- **Tracking performance bounds**: upper and lower bounds on $|T(j\omega)|$ (or equivalently on the closed-loop tracking transfer function) at each frequency, ensuring the response for every plant in the uncertainty set stays within an acceptable tracking envelope (e.g., between specified fastest and slowest acceptable step-response behavior).
- **Disturbance rejection bounds**: bounds on $|S(j\omega)G(j\omega)|$ or similar, ensuring adequate attenuation of disturbances at the plant output/input for every plant in the set.
- **Sensor noise bounds**: an upper bound on high-frequency loop gain, limiting noise amplification — analogous to the high-frequency roll-off of $T(s)$ discussed in Sensitivity and Complementary Sensitivity Functions.
- **Control effort bounds**: limiting $|K(j\omega)|$ or $|K(j\omega)S(j\omega)|$ to keep actuator demands physically realizable.

At each frequency, these individual bounds are combined into a single **composite bound**: the most restrictive (intersection) of all applicable bounds at that frequency, which is what the loop-shaping step must actually satisfy.

### Step 3: Loop Shaping on the Nichols Chart

With templates and composite bounds computed, the designer shapes the **nominal open-loop transfer function** $L_0(j\omega) = G_0(j\omega) K(j\omega)$ directly on the Nichols chart, choosing $K(s)$ (typically built up from standard lead/lag, notch, and integrator/gain elements, as in classical compensator design) so that:

1. $L_0(j\omega)$ lies on the acceptable side of the composite bound at every design frequency.
2. $L_0(j\omega)$ avoids the critical point ($0$ dB, $-180°$) by a margin consistent with the robust stability bound, accounting for the template size at each frequency (not just at the nominal plant).
3. The resulting loop shape rolls off at high frequency fast enough to satisfy noise and unmodeled-dynamics bounds, and flattens/rises at low frequency to satisfy tracking and disturbance rejection bounds — the same qualitative low-frequency/high-frequency allocation logic as classical loop shaping, but now with the template's frequency-varying "cushion" explicitly built into where the bound sits.

```mermaid
flowchart LR
    A[Nominal loop shape L0 jw] -->|must clear| B[Robust stability bound each freq]
    A -->|must clear| C[Tracking/performance bound each freq]
    A -->|must clear| D[Noise/high-freq bound each freq]
    B --> E{All bounds satisfied across frequency?}
    C --> E
    D --> E
    E -->|No| F[Adjust K s: add lead/lag, notch, gain]
    F --> A
    E -->|Yes| G[Loop shaping complete]
```

This iterative graphical process is traditionally performed by hand on a physical or software Nichols chart, though modern QFT toolboxes (e.g., the MATLAB-based academic QFT Control Toolbox) provide interactive numerical loop-shaping aids that compute bound satisfaction automatically while the designer adjusts compensator terms.

### Step 4: Prefilter Design

Because the feedback loop shaping in Step 3 is driven primarily by disturbance rejection and robustness bounds (which act on $S(s)$ and the loop's response to disturbances/noise), the resulting $T(s) = L_0/(1+L_0)$ frequently does not by itself achieve the desired *reference tracking* shape (e.g., a specific desired rise time or overshoot). QFT therefore adds a separate **prefilter** $F(s)$ in the reference path (i.e., $r \to F(s) \to$ summing junction), shaping the overall reference-to-output transfer function $F(s)T(s)$ to match the tracking specification, without needing to alter the feedback loop $L_0(s)$ itself (which was shaped purely for robustness/disturbance rejection). This two-degree-of-freedom structure (feedback compensator $K(s)$ plus prefilter $F(s)$) is a defining architectural feature of the standard QFT design.

```mermaid
flowchart LR
    R((r)) --> F[Prefilter F s]
    F --> Sum((+/-))
    Sum -->|e| K[Feedback compensator K s]
    K --> G[Plant G s]
    G -->|y| Sum
    G -->|y| Y((y))
```

### QFT vs. $H_\infty$/$\mu$-Synthesis: Philosophy and Trade-offs

| Aspect | QFT | $H_\infty$ / $\mu$-Synthesis |
| --- | --- | --- |
| Uncertainty representation | Templates (plant family swept over parameter grid) | Norm-bounded $\Delta$ blocks (structured or unstructured) |
| Design process | Graphical/interactive loop shaping on Nichols chart | Numerical optimization (Riccati/LMI, DK-iteration) |
| Designer involvement | High — direct interpretation and manual shaping | Lower — specify weights, solver returns controller |
| Controller order | Often lower (built from classical lead/lag/notch elements) | Often high (matches generalized plant order, needs reduction) |
| Conservatism | Can be tuned per-frequency, often less conservative in practice for known parametric uncertainty | Can be conservative without $\mu$-structure; $\mu$-synthesis mitigates this |
| Handles nonlinear/nonminimum-phase plants | Extensions exist (nonlinear QFT) but classical QFT is primarily LTI/SISO, with MIMO extensions more involved | State-space formulation is naturally MIMO |
| Transparency of margin | High — directly visualized per-frequency on Nichols chart | Lower — summarized in scalar $\gamma$ or $\mu$ peak |
| Industrial maturity | Long history in aerospace/defense (missile autopilots, etc.) | Long history in aerospace and process control; broader academic tooling |

[Inference] Neither approach is universally superior; QFT is often favored when the uncertainty is well-characterized as parametric variation over a physically meaningful range and the designer values direct visual insight into margin allocation, while $H_\infty$/$\mu$-synthesis is often favored for MIMO problems, for uncertainty poorly characterized by a small parameter set, or where a fully automated numerical solve is preferred — the choice is a matter of engineering judgment and problem structure rather than a strict technical dominance of one method.

### Worked Example: Template and Bound Concept (Conceptual)

For a plant $G(s,\theta) = \frac{k}{s(s+a)}$ with $k \in [8, 12]$ and $a \in [1, 3]$ (parametric uncertainty in gain and pole location), the template at a given frequency $\omega_i$ is computed by evaluating $G(j\omega_i, \theta)$ over a grid of $(k,a)$ pairs spanning the rectangle $[8,12]\times[1,3]$, then plotting the resulting gain (dB) and phase (degrees) points on the Nichols chart. The template at $\omega_i$ is the region (often approximated by its convex hull) these points occupy. At low frequency, since $|G(j\omega,\theta)| \approx k/(a\omega)$ for small $\omega$ dominated by the integrator, the template will show gain spread roughly proportional to the $k/a$ ratio spread; at frequencies well above $a$, the phase approaches $-180°$ for all $\theta$ and the template's phase spread shrinks (since the $s+a$ pole's phase contribution saturates), while gain spread from $k$ persists. [Inference] The exact template shape and its evolution with frequency depend on the specific parameter ranges and would be computed numerically (e.g., via the QFT toolbox's `sisobnds`/template-generation functions) rather than sketched from the general trend described here.

### Diagram: Nichols Chart Loop-Shaping Concept (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" font-family="sans-serif">
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle">QFT Nichols Chart Loop Shaping, Conceptual (svg_diagram)</text>
<line x1="70" y1="330" x2="670" y2="330" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="330" x2="70" y2="50" stroke="#333" stroke-width="1.5" />
<text x="370" y="360" font-size="12" text-anchor="middle">Open-Loop Phase (degrees) →</text>
<text x="30" y="190" font-size="12" text-anchor="middle" transform="rotate(-90 30 190)">Open-Loop Gain (dB) →</text>
<circle cx="450" cy="210" r="5" fill="#c92a2a" />
<text x="460" y="208" font-size="11" fill="#c92a2a" font-weight="bold">Critical point (0dB, -180deg)</text>
<ellipse cx="200" cy="120" rx="45" ry="25" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" opacity="0.8" />
<text x="200" y="124" font-size="10" text-anchor="middle" fill="#3b5bdb">Template T(jw1)</text>
<ellipse cx="320" cy="180" rx="55" ry="35" fill="#fef3e6" stroke="#e8730c" stroke-width="1.5" opacity="0.8" />
<text x="320" y="184" font-size="10" text-anchor="middle" fill="#e8730c">Template T(jw2), crossover</text>
<ellipse cx="470" cy="270" rx="40" ry="20" fill="#eafaf0" stroke="#2f9e44" stroke-width="1.5" opacity="0.8" />
<text x="470" y="274" font-size="10" text-anchor="middle" fill="#2f9e44">Template T(jw3), high freq</text>
<path d="M 200 145 L 320 215 L 470 290" fill="none" stroke="#555" stroke-width="2" stroke-dasharray="5,3" />
<text x="240" y="300" font-size="10" fill="#555">Nominal loop shape L0(jw), avoiding critical point with margin</text>
<path d="M 380 150 Q 420 190 400 250" fill="none" stroke="#9c36b5" stroke-width="2" />
<text x="420" y="150" font-size="10" fill="#9c36b5">Robust stability bound</text>
</svg>

### Application to Robotics and Automation

- **Missile and aerospace autopilot design**: QFT's origin domain, and still a standard technique for autopilot loops where parametric uncertainty (mass, aerodynamic coefficients, center-of-gravity shift) is well-characterized and the designer values direct margin visualization for safety-critical certification.
- **Robot joint servo design with known parameter ranges**: for a single-axis joint controller where payload mass and friction vary over a known, bounded range, QFT gives a direct graphical means to verify and shape the controller against the exact physical parameter box, without needing to convert to an abstract norm-bounded uncertainty representation.
- **Retrofitting classical PID-based industrial controllers**: because QFT compensators are built from familiar lead/lag/notch elements (rather than high-order state-space controllers), QFT is often more directly compatible with legacy industrial control architectures (PLC-based, fixed compensator structures) than an $H_\infty$/$\mu$-synthesized full-order controller would be.
- **SISO-dominant robotic subsystems**: QFT's classical SISO/loop-at-a-time heritage makes it a natural fit for robotic axes or subsystems that are reasonably decoupled (e.g., an independently-actuated gripper or a single-DOF stage), where full multivariable $H_\infty$/$\mu$ machinery may be more design effort than the coupling in the plant actually warrants.

### Key Points

- QFT is a classical-frequency-domain robust design method: uncertainty is represented as Nichols-chart templates, and performance/robustness requirements become frequency-dependent bounds the shaped loop must satisfy.
- The design process is graphical/interactive loop shaping (classically by hand, now often computer-aided), building the compensator from familiar lead/lag/notch/gain elements — contrasting with the numerical optimization approach of $H_\infty$/$\mu$-synthesis.
- A two-degree-of-freedom architecture (feedback compensator $K(s)$ plus a separate prefilter $F(s)$) decouples robustness/disturbance-rejection shaping (via $K$) from reference-tracking shaping (via $F$).
- QFT's chief practical advantages are transparency (direct per-frequency margin visualization) and often lower controller order; its chief costs are higher designer involvement and less natural extension to large, poorly-structured MIMO problems compared to $H_\infty$/$\mu$-synthesis.
- The choice between QFT and $H_\infty$/$\mu$-synthesis is a matter of problem structure and design philosophy rather than one method being strictly superior.

**Related Topics**

- Sensitivity and Complementary Sensitivity Functions
- $H_\infty$ Control Fundamentals
- Mu-Synthesis and Structured Singular Value
- Robust Stability vs Robust Performance Tradeoffs
- Classical Lead-Lag and Notch Compensator Design
- Nichols Chart and Classical Frequency-Domain Design
- Two-Degree-of-Freedom Control Architectures