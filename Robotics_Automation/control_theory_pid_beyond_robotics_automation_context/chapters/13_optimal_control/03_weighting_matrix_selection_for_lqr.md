## Weighting Matrix Selection for LQR


### Definition and Core Concept

Weighting matrix selection for LQR is the practical design process of choosing the state-penalty matrix $Q$ and control-penalty matrix $R$ in the quadratic cost functional so that the resulting optimal state-feedback gain $K$, computed via the algebraic Riccati equation, produces closed-loop behavior meeting an engineer's actual time-domain and control-effort requirements. Because LQR (a related topic) does not accept desired closed-loop pole locations directly as a design input — poles emerge as a consequence of $Q$ and $R$ — the entire practical burden of achieving specific, desired system behavior is placed on choosing these two matrices appropriately, making weighting matrix selection a critical, often iterative, and partly heuristic engineering exercise rather than a purely mathematical determination.

### Key Points

- The **relative** magnitude of $Q$ compared to $R$, not their absolute values, determines the character of the resulting optimal controller: uniformly scaling both $Q$ and $R$ by the same positive constant leaves the optimal gain $K$ unchanged, since the minimizer of a cost functional is invariant to positive scaling of the entire functional — this means a common simplification fixes $R$ (e.g., $R=I$, the identity) and expresses the entire design freedom through the choice of $Q$ alone, often further scaled by a single scalar multiplier $\rho$ as $Q=\rho \tilde{Q}$, converting the multi-parameter weighting search into a single-parameter sweep over $\rho$.
- Increasing the overall magnitude of $Q$ relative to $R$ (equivalently, increasing $\rho$ in the single-parameter formulation above) pushes the closed-loop poles further into the left-half-plane (faster response, more aggressive regulation), while increasing $R$ relative to $Q$ produces slower, more conservative closed-loop behavior with reduced control effort — this qualitative trend holds generally, though the precise quantitative relationship between weight magnitude and resulting pole location is nonlinear and specific to the given plant.
- The diagonal entries of $Q$ and $R$ (when a diagonal weighting structure is used, the most common practical choice) allow independent tuning of the penalty on each individual state variable and each individual control input, respectively — a state variable considered more critical to regulate tightly receives a larger corresponding diagonal entry in $Q$, and an actuator with more limited authority or higher energy cost receives a larger corresponding diagonal entry in $R$.
- Off-diagonal entries in $Q$ penalize specific **linear combinations** of states jointly (e.g., penalizing the difference between two states, or a specific physically meaningful combination such as a tracking error direction), and off-diagonal entries in $R$ penalize specific combinations of control inputs jointly (e.g., discouraging two actuators from working against each other) — using off-diagonal weighting requires the resulting matrix to remain symmetric and, for $Q$, positive semi-definite (for $R$, strictly positive definite), which constrains how off-diagonal entries can be chosen relative to the diagonal ones.

### Bryson's Rule

A widely used starting-point heuristic for initializing diagonal $Q$ and $R$ entries, based on the maximum acceptable deviation of each state and input variable:

$$Q_{ii} = \dfrac{1}{(\text{maximum acceptable value of } x_i)^2}, \qquad R_{jj} = \dfrac{1}{(\text{maximum acceptable value of } u_j)^2}$$

The rationale: normalizing each penalty term by the square of the variable's acceptable range makes the cost contributions from different physical quantities (which may have very different units and magnitudes — e.g., radians versus volts) comparable on a similar numerical scale, since each term $Q_{ii}x_i^2$ reaches approximately unity when $x_i$ reaches its stated maximum acceptable value. This provides a principled, dimensionally-consistent starting point for the subsequent iterative tuning process, rather than requiring the designer to guess at raw weighting magnitudes with no physical grounding. [Inference: Bryson's rule is a widely cited and taught heuristic starting point; it does not guarantee the resulting LQR design meets any specific dynamic performance target (settling time, overshoot) — it only establishes a physically motivated relative scaling among the penalty terms, from which further iteration is expected.]

### Weighting Selection Trade-off Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Q/R Weighting Trade-off Spectrum (svg_diagram)</text>
<line x1="100" y1="200" x2="800" y2="200" stroke="black" stroke-width="2" />
<polygon points="800,200 790,194 790,206" fill="black" />

<text x="150" y="180" text-anchor="middle" font-weight="bold">Large R / Small Q</text>

<text x="150" y="230" text-anchor="middle">Slow response</text>

<text x="150" y="248" text-anchor="middle">Low control effort</text>

<text x="150" y="266" text-anchor="middle">Conservative</text>

<text x="750" y="180" text-anchor="middle" font-weight="bold">Small R / Large Q</text>

<text x="750" y="230" text-anchor="middle">Fast response</text>

<text x="750" y="248" text-anchor="middle">High control effort</text>

<text x="750" y="266" text-anchor="middle">Aggressive</text>

<circle cx="450" cy="200" r="6" fill="#cc3300" />
<text x="450" y="185" text-anchor="middle" font-size="12">Bryson's rule starting point</text>
<line x1="300" y1="290" x2="300" y2="310" stroke="#999" stroke-dasharray="3,3" />
<text x="300" y="330" text-anchor="middle" font-size="12">iterate: adjust rho, re-simulate</text>
<line x1="600" y1="290" x2="600" y2="310" stroke="#999" stroke-dasharray="3,3" />
<text x="600" y="330" text-anchor="middle" font-size="12">watch for actuator saturation</text>
</svg>

### Worked Example: Iterative Weighting Adjustment

Continuing the motor position servo example from performance indices and cost functionals, with initial Bryson's-rule weights:

$$Q_0 = \begin{bmatrix}400&0\\0&0.25\end{bmatrix}, \quad R_0 = 0.01$$

**Iteration 1**: solving the ARE with $Q_0,R_0$ and simulating the closed-loop step response reveals (hypothetically) that the resulting settling time is acceptable, but the peak control voltage command exceeds the actuator's physical saturation limit during the initial transient. [Inference: this outcome is illustrative of a common practical finding during LQR tuning rather than a numerically derived result for this specific example, since the underlying plant's numeric $(A,B)$ matrices were not specified in the cost-functional example this scenario continues from.]

**Adjustment**: increase $R$ (reduce the aggressiveness of control effort usage) — e.g., $R_1 = 4R_0 = 0.04$ — while holding $Q$ fixed, and re-solve the ARE. This is equivalent to reducing the effective $\rho$ in the single-parameter sweep formulation, since increasing $R$ relative to fixed $Q$ has the same qualitative effect as decreasing $Q$ relative to fixed $R$.

**Iteration 2**: re-simulate with the new gain; if the peak control command now stays within actuator limits but the settling time has become unacceptably slow, a further adjustment — perhaps increasing $Q$'s diagonal entry for position error specifically, while leaving $R$ at its adjusted value, to recover faster position-error correction without re-introducing the earlier control-effort violation — would be the next iterative step. This back-and-forth constitutes the standard **iterative loop** central to practical LQR weighting selection: solve ARE, simulate, inspect against both time-domain and actuator-constraint criteria, adjust weights, repeat until a satisfactory balance is found.

### Systematic Weighting Search Strategies

- **Single-parameter sweep (root-locus-like $\rho$ sweep)**: fixing the *shape* (relative ratios) of $Q$ and varying only an overall scalar multiplier $\rho$ (i.e., $Q=\rho\tilde{Q}$, $R$ fixed) produces a one-dimensional family of designs whose closed-loop poles trace a locus in the s-plane as $\rho$ varies from $0$ to $\infty$ — conceptually analogous to a classical root locus parameterized by gain, but here parameterized by the cost-weighting ratio instead of a compensator gain; this significantly simplifies the search compared to tuning every individual entry of $Q$ and $R$ independently.
- **Frequency-domain LQR loop-shaping interpretation**: because LQR-optimal designs possess specific, known frequency-domain loop-shape properties (related to the guaranteed robustness margins discussed in the LQR content), some practitioners select weighting matrices with an implicit loop-shaping objective in mind — e.g., choosing $Q$ to emphasize penalizing low-frequency state error (improving disturbance rejection) — though this is a more advanced, less commonly taught approach than direct time-domain iteration. [Inference: the specific frequency-domain-motivated weighting-selection techniques referenced here are used in more advanced or specialized LQR applications and are not as standardized or universally taught as the basic Bryson's-rule-plus-iteration approach described above.]
- **Constraint-aware iteration**: because raw LQR (in its basic quadratic-cost form) does not natively enforce hard actuator saturation or state constraints, weighting selection in practice often serves as an indirect, soft mechanism for respecting such constraints — increasing $R$ until simulated control effort stays within known actuator limits is a common practical substitute for the more rigorous (but more complex) constrained optimal control formulations, such as model predictive control, which handle hard constraints explicitly.

### Common Pitfalls in Weighting Selection

- **Choosing $Q$ non-positive-semi-definite or $R$ non-positive-definite**: violates the fundamental assumptions required for the algebraic Riccati equation to have a well-defined, unique stabilizing solution — most control-design software will either reject such an input or produce a numerically invalid or non-stabilizing result.
- **Neglecting units and scaling**: choosing raw numeric weights without accounting for the differing physical units and typical magnitudes of different state variables (e.g., applying the same numeric weight to a position measured in meters and a velocity measured in meters per second, when these variables' physically meaningful ranges differ by orders of magnitude) can produce a design that inadvertently over- or under-penalizes a particular state simply due to unit mismatch rather than genuine engineering intent — Bryson's rule directly addresses this pitfall by construction.
- **Over-reliance on a single weighting choice without simulation verification**: because the mapping from $(Q,R)$ to resulting closed-loop pole locations and time-domain behavior is nonlinear and plant-specific, skipping the simulate-and-inspect step of the iterative loop (assuming a Bryson's-rule-derived weight will automatically produce acceptable behavior without verification) is a common and easily avoidable design error.

### Weighting Selection Method Comparison

| Method | Description | Typical Use Case |
| --- | --- | --- |
| Bryson's rule | Diagonal weights set to inverse-square of acceptable variable ranges | Initial starting point for any new LQR design |
| Single-parameter $\rho$ sweep | Fix relative $Q$ shape, vary overall magnitude $\rho$ | Simplified search once relative state priorities are established |
| Full independent tuning | Adjust each diagonal (and possibly off-diagonal) entry independently | Fine-tuning after initial Bryson's-rule/$\rho$-sweep pass |
| Constraint-aware iteration | Adjust weights specifically to respect actuator/state limits observed in simulation | Systems with known, binding physical actuator or state constraints |

### Related Topics

- Performance indices and cost functionals (the quadratic cost structure being weighted)
- Linear Quadratic Regulator (LQR) and the algebraic Riccati equation
- Pole placement via state feedback (the alternative direct-specification design paradigm)
- Model predictive control (explicit constraint handling as an alternative to constraint-aware weighting)
- Loop transfer recovery (LTR) and LQG robustness considerations
- Integral action in state-space controllers, combined with LQR weighting selection for the augmented system