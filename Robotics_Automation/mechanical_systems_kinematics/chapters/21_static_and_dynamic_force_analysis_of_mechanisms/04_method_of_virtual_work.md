## Method of virtual work

### Overview and Underlying Principle

The method of virtual work provides an **energy-based alternative** to the direct force-equilibrium approach developed under free body diagrams of linkage members, allowing the required input force or torque on a mechanism to be determined **directly**, in a single scalar equation, without solving for every individual joint reaction force along the way. Where the free-body/D'Alembert approach (established previously) solves a full system of equilibrium equations link-by-link and yields both the joint reactions and the input torque as part of the solution, the virtual work method bypasses the internal joint reactions entirely and extracts only the input force/torque relationship — a substantial computational shortcut whenever internal joint reactions are not themselves of interest.

### The Principle of Virtual Work

**Statement:** for a mechanism in equilibrium (static or, via D'Alembert's principle, dynamic equilibrium including inertia terms), the total virtual work done by all externally applied forces and torques — including any D'Alembert inertia forces/torques when performing dynamic analysis — through any arbitrary, kinematically consistent **virtual displacement** of the mechanism is zero:

$$\delta W = \sum_i \mathbf{F}_i \cdot \delta\mathbf{r}_i + \sum_j T_j \, \delta\theta_j = 0$$

where $\delta\mathbf{r}_i$ is the virtual linear displacement of the point of application of force $\mathbf{F}_i$, and $\delta\theta_j$ is the virtual angular displacement associated with torque $T_j$, both consistent with the mechanism's kinematic constraints (i.e., the virtual displacements must be compatible with the mechanism's actual joints and degrees of freedom — this is why it is called *virtual* work rather than actual work: the displacement is an imagined, infinitesimal, constraint-consistent motion, not necessarily a displacement that actually occurs during real operation).

**Key advantage:** because internal joint reaction forces at pin and other ideal (frictionless) joints do **no net virtual work** — the virtual work done by the reaction force at one side of a frictionless pin joint is exactly canceled by the equal-and-opposite reaction on the connecting member, since both act at the same point with the same virtual displacement — internal joint reactions drop out of the virtual work equation entirely, leaving only the externally applied loads (process load, gravity, inertia terms) and the desired input force/torque as unknowns.

### Application to Mechanism Force Analysis

**General procedure:**

1. **Assign a virtual displacement** to the mechanism's single degree of freedom (for a single-DOF mechanism, this could be a virtual rotation $\delta\theta$ of the input crank).
2. **Determine the corresponding virtual displacement of every point where an external force or torque acts**, using the mechanism's kinematic (velocity) relationships — since virtual displacements for infinitesimal motion follow the same ratios as actual velocities (this is the crucial link between the kinematic analysis of a mechanism and its virtual-work force analysis: velocity ratios between mechanism points and the input crank are exactly the ratios needed to relate virtual displacements).
3. **Write the virtual work equation**, summing $\mathbf{F}_i \cdot \delta\mathbf{r}_i$ for every external force and $T_j \delta\theta_j$ for every external torque (including D'Alembert inertia force/torque terms if performing dynamic analysis), and set the total to zero.
4. **Solve the single resulting scalar equation** for the unknown input torque or force — because all virtual displacements can be expressed in terms of the single independent virtual displacement of the input DOF (via the kinematic velocity ratios), this yields one equation in one unknown directly, without needing to solve for any joint reactions along the way.

### Relationship Between Virtual Displacement Ratios and Velocity Ratios

For any mechanism with a single degree of freedom, if the input crank undergoes virtual rotation $\delta\theta_{\text{in}}$, every other point and link in the mechanism undergoes a virtual displacement that is related to $\delta\theta_{\text{in}}$ by exactly the **same kinematic (velocity) ratio** that would relate the actual angular/linear velocity of that point to the actual angular velocity of the input crank during real operation:

$$\frac{\delta x_P}{\delta\theta_{\text{in}}} = \frac{v_P}{\omega_{\text{in}}}$$

This equivalence means that a **prior kinematic velocity analysis** of the mechanism (instant center method, relative velocity method, or analytical velocity loop-closure differentiation) directly supplies all the ratios needed to construct the virtual work equation — the virtual work method does not require a separate, distinct kinematic analysis technique, but rather reuses standard mechanism velocity analysis results in a specific algebraic combination.

### Worked Example — Four-Bar Linkage Input Torque via Virtual Work

Consider a four-bar linkage where an external resisting force $F = 500\text{ N}$ acts on the coupler link's point $P$, opposing the direction of $P$'s velocity at the instant of interest, and the mechanism's prior kinematic velocity analysis has established that at this position:

$$\frac{v_P}{\omega_{\text{in}}} = 0.18\text{ m}$$

(i.e., point $P$ moves 0.18 m for every radian the input crank rotates, at this specific mechanism configuration — a ratio obtained from the mechanism's velocity analysis, analogous to a instantaneous "gear ratio" between the input crank and point $P$'s linear motion).

**Virtual work equation** (input torque $T_{\text{in}}$ doing positive work through $\delta\theta_{\text{in}}$, resisting force $F$ doing negative work through $\delta x_P$, since $F$ opposes $P$'s motion):

$$T_{\text{in}}\,\delta\theta_{\text{in}} - F\,\delta x_P = 0$$

Substituting $\delta x_P = 0.18\,\delta\theta_{\text{in}}$ (from the velocity ratio):

$$T_{\text{in}}\,\delta\theta_{\text{in}} - (500)(0.18)\,\delta\theta_{\text{in}} = 0$$

Dividing through by the common (nonzero) $\delta\theta_{\text{in}}$:

$$T_{\text{in}} = 500 \times 0.18 = 90\text{ N·m}$$

This single-line solution for the required input torque was obtained **without ever solving for the reaction forces at any of the four-bar linkage's pin joints** — a substantial simplification compared to the full free-body/D'Alembert link-by-link solution, which would have required setting up and solving the equilibrium equations for all three moving links simultaneously to obtain the same input torque result (while also yielding the joint reactions as a byproduct, which the virtual work method does not directly provide).

### Incorporating Dynamic (Inertial) Effects

For dynamic analysis, D'Alembert inertia forces and torques (refer to D'Alembert's principle and inertia forces) are included as additional terms in the virtual work summation, each multiplied by the virtual displacement of its own point of application (the center of mass of the relevant link, for inertia force; the link's own virtual rotation, for inertia torque):

$$T_{\text{in}}\,\delta\theta_{\text{in}} + \sum_k \left[\mathbf{F}_{i,k}\cdot\delta\mathbf{r}_{G,k} + M_{i,k}\,\delta\theta_k\right] - F_{\text{process}}\,\delta x_P = 0$$

where the sum extends over every moving link $k$ carrying a D'Alembert inertia force $\mathbf{F}_{i,k} = -m_k\mathbf{a}_{G,k}$ and inertia torque $M_{i,k} = -I_{G,k}\alpha_k$. Because every virtual displacement term ($\delta\mathbf{r}_{G,k}$, $\delta\theta_k$) is expressed via the mechanism's velocity ratios relative to $\delta\theta_{\text{in}}$, the equation again reduces to a single scalar relationship solvable directly for $T_{\text{in}}$, now including the full dynamic (inertial) contribution alongside the static process load contribution.

[Inference] This capability — folding inertial effects directly into the same single-equation virtual work solution used for the static case — makes the method particularly well suited to determining the required motor/actuator torque as a function of mechanism position across a full operating cycle (a common practical need in machine design, e.g., sizing a servo motor for a high-speed automation mechanism), since the calculation can be repeated position-by-position using the same streamlined single-equation structure at each position, rather than re-solving a full multi-link equilibrium system at every position in the cycle.

### Comparison — Virtual Work vs. Free Body/D'Alembert Method

| Aspect | Method of Virtual Work | Free Body Diagram + D'Alembert Method |
| --- | --- | --- |
| Quantities obtained | Input force/torque only | Input force/torque AND all joint reactions |
| Computational effort for input torque alone | Low (single scalar equation) | Higher (full multi-link equilibrium system) |
| Requires prior kinematic (velocity) analysis | Yes, essential | Yes, for dynamic analysis (acceleration needed); not required for static-only analysis |
| Suitable when joint reactions are also needed (e.g., bearing sizing) | Not directly — requires a separate method | Directly provides joint reactions as part of the solution |
| Handling of friction at joints | Not directly applicable (assumes ideal, frictionless joints do no virtual work) | Can be incorporated directly into individual joint FBDs |

[Unverified] The statement that internal joint reactions do no virtual work relies on the idealization of frictionless joints; if friction is significant at a joint (refer to the friction-coupling caution noted under the superposition method in force analysis), the friction force does perform virtual work as the joint undergoes relative virtual rotation/displacement, and a rigorous virtual work analysis would need to include this term explicitly — for well-lubricated joints operating in favorable lubrication regimes (refer to lubrication regimes and friction) this effect is often small enough to neglect, but this should be verified rather than assumed for any application where joint friction is a significant fraction of the total load.

### Practical Significance in Machine Design

The method of virtual work is particularly valuable in **motor/actuator sizing** workflows, where the primary quantity of interest across an entire mechanism operating cycle is the required input torque or force profile (to select an adequately rated motor and verify it can supply peak torque at every point in the cycle), rather than the individual joint bearing loads (which, if needed, are typically determined afterward via the free-body/D'Alembert method at the specific critical positions identified from the torque profile, rather than at every position across the full cycle) — a natural division of labor between the two methods that reflects their complementary strengths.

### Illustration — Virtual Displacement Compatibility in a Four-Bar Linkage

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Virtual Displacement via Velocity Ratio (svg_diagram)</text>
<circle cx="100" cy="200" r="4" fill="#333" />
<line x1="100" y1="200" x2="170" y2="140" stroke="#2b5d8a" stroke-width="4" />
<circle cx="170" cy="140" r="4" fill="#333" />
<line x1="170" y1="140" x2="290" y2="170" stroke="#a84300" stroke-width="4" />
<circle cx="290" cy="170" r="4" fill="#333" />
<line x1="290" y1="170" x2="330" y2="240" stroke="#1a7a3c" stroke-width="4" />
<circle cx="330" cy="240" r="4" fill="#333" />
<line x1="330" y1="240" x2="100" y2="200" stroke="#333" stroke-width="2" stroke-dasharray="4,3" />
<path d="M 130 190 A 35 35 0 0 0 150 155" fill="none" stroke="#c0392b" stroke-width="2" marker-end="url(#varr1)" />
<text x="90" y="175" font-size="11" fill="#c0392b">δθ_in</text>
<circle cx="230" cy="180" r="5" fill="#a84300" />
<text x="245" y="175" font-size="10">P</text>
<line x1="230" y1="180" x2="255" y2="160" stroke="#c0392b" stroke-width="2" marker-end="url(#varr2)" />
<text x="255" y="150" font-size="10" fill="#c0392b">δr_P</text>
<line x1="230" y1="180" x2="260" y2="205" stroke="#333" stroke-width="2" marker-end="url(#varr3)" />
<text x="265" y="220" font-size="10">F (process load)</text>

<text x="450" y="140" font-size="12">δr_P / δθ_in = v_P / ω_in</text>

<text x="450" y="165" font-size="12">(from prior velocity analysis)</text>

</svg>

### Virtual Work Solution Procedure Flow

```mermaid
flowchart TD
    A[Identify mechanism single degree of freedom and input virtual displacement] --> B[Perform kinematic velocity analysis at position of interest]
    B --> C[Determine velocity/displacement ratio of every external load application point relative to input]
    C --> D{Dynamic analysis required?}
    D -->|Yes| E[Compute D'Alembert inertia force/torque for each link via prior acceleration analysis]
    D -->|No| F[Use static loads only: process load, gravity]
    E --> G[Write virtual work equation: sum of all F.dr and T.dtheta terms = 0]
    F --> G
    G --> H[Substitute all virtual displacements in terms of single input virtual displacement]
    H --> I[Divide out common virtual displacement term, solve directly for input torque/force]
    I --> J{Joint reaction forces also needed?}
    J -->|Yes| K[Apply free body diagram + D'Alembert method separately at critical positions]
    J -->|No| L[Input torque/force result complete]
```

**Related Topics**

- Free body diagrams and D'Alembert's principle for full joint-reaction analysis
- Kinematic velocity analysis: instant centers and relative velocity methods
- Superposition method for separating static and dynamic load contributions
- Motor and actuator torque sizing across a full mechanism operating cycle
- Lagrangian (energy) methods as a generalization of virtual work for multi-DOF systems
- Friction's effect on the validity of ideal-joint virtual work assumptions