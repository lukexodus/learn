## Model Predictive Control


### Overview

Model Predictive Control (MPC) is an optimization-based control strategy that, at each control cycle, uses a dynamic model to predict future system behavior over a finite time horizon and solves an optimization problem to determine the control action minimizing a cost function while explicitly satisfying constraints. Unlike LQR (which computes a single fixed feedback gain offline), MPC re-solves its optimization problem online at every timestep using the current state, naturally incorporating constraints (actuator limits, joint limits, obstacle avoidance) that are difficult to handle directly within LQR's unconstrained quadratic framework.

### Core MPC Concept: Receding Horizon Optimization

**Key Points**

- At each timestep, given current state $x_k$, MPC solves a finite-horizon optimal control problem over a prediction horizon $N$:

$$\min_{u_0,...,u_{N-1}} \sum_{i=0}^{N-1}\left(x_i^TQx_i + u_i^TRu_i\right) + x_N^TQ_fx_N$$



$$\text{s.t.} \quad x_{i+1} = f(x_i, u_i), \quad x_i \in \mathcal{X}, \quad u_i \in \mathcal{U}$$

where $f(x,u)$ is the (possibly nonlinear) system dynamics model, $\mathcal{X}$ and $\mathcal{U}$ are state and input constraint sets, and $Q_f$ is a terminal cost weighting the final predicted state

- Only the **first** computed control input $u_0$ is actually applied to the system; at the next timestep, the full optimization is re-solved with the newly measured state — this "receding horizon" re-solving is what distinguishes MPC from open-loop trajectory optimization and provides feedback robustness to model errors and disturbances
- This structure directly separates MPC from LQR: LQR computes one fixed gain $K$ valid indefinitely (for a time-invariant linear system), while MPC re-optimizes at every step, at correspondingly higher computational cost, but with the ability to explicitly enforce constraints throughout the predicted horizon

### Why Constraints Matter for Robotics

**Key Points**

- Real robotic systems are subject to hard physical constraints: joint position/velocity/torque limits, actuator saturation, self-collision avoidance, obstacle avoidance, and (for legged/mobile systems) friction cone and contact constraints
- LQR and pole placement handle such constraints only indirectly or not at all (e.g., by heavily penalizing approach to a limit via cost weighting, without a hard guarantee the limit won't be violated); MPC formulates constraints explicitly as inequality constraints within the optimization, generally with a much stronger and more reliable respect for hard limits — a significant practical advantage for constrained robotic applications like whole-body legged control or manipulation near obstacles

### MPC Receding Horizon Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300">
\<style\>
.axis { stroke: #333; stroke-width: 1.5; }
.past { stroke: #999; stroke-width: 2; }
.pred1 { stroke: #4a6fa5; stroke-width: 2; stroke-dasharray: 5,3; }
.pred2 { stroke: #2e7d32; stroke-width: 2; stroke-dasharray: 5,3; }
.applied { stroke: #c62828; stroke-width: 3; }
.label { font-family: sans-serif; font-size: 11px; fill: #222; }
.constraint { stroke: #b8860b; stroke-width: 1.5; stroke-dasharray: 2,2; }
\</style\>
<line class="axis" x1="40" y1="260" x2="740" y2="260" />
<text class="label" x="745" y="265">time</text>
<line class="constraint" x1="40" y1="60" x2="740" y2="60" />
<text class="label" x="600" y="55">constraint limit</text>
<path class="past" d="M 40,200 L 250,150" />
<path class="pred1" d="M 250,150 C 320,100 400,80 500,90" />
<text class="label" x="330" y="70" fill="#4a6fa5">predicted horizon (step k)</text>
<path class="applied" d="M 250,150 L 300,130" />
<text class="label" x="255" y="185" fill="#c62828">applied u_0</text>
<path class="pred2" d="M 300,130 C 370,95 450,75 550,85" />
<text class="label" x="450" y="65" fill="#2e7d32">re-predicted horizon (step k+1)</text>
<circle cx="250" cy="150" r="4" fill="#333" />
<text class="label" x="200" y="240">measured x_k</text>
<circle cx="300" cy="130" r="4" fill="#333" />
<text class="label" x="300" y="245">measured x_k+1</text>
</svg>

### MPC Formulation Variants

#### Linear MPC

- **Key Points**: uses a linear(ized) prediction model, resulting in a convex quadratic program (QP) when combined with a quadratic cost and linear constraints — solvable reliably and efficiently using mature QP solvers, making linear MPC the most computationally tractable variant for real-time robotic implementation
- Widely used for applications where local linearization is reasonably valid over the prediction horizon (e.g., legged robot balance control using a linearized centroidal dynamics model, or manipulator trajectory tracking near a nominal path)

#### Nonlinear MPC (NMPC)

- **Key Points**: uses the full nonlinear dynamics model directly in the prediction, producing a generally non-convex optimization problem requiring iterative nonlinear programming solvers (e.g., sequential quadratic programming, interior-point methods)
- [Inference] NMPC provides higher-fidelity predictions for genuinely nonlinear robot dynamics (e.g., full-body legged locomotion, or manipulation with significant orientation-dependent dynamics) but at substantially higher computational cost, and convergence to a good local solution within the required control-cycle time budget is a significant practical implementation challenge rather than a guaranteed property
- Modern real-time NMPC implementations for robotics commonly employ specialized solvers exploiting problem structure (e.g., differential dynamic programming/iLQR-based approaches) to achieve real-time feasibility, rather than generic off-the-shelf nonlinear solvers

### MPC Solve-and-Apply Cycle

```mermaid
flowchart TD
    A[Measure current state x_k] --> B[Formulate finite-horizon optimization over N steps]
    B --> C[Include dynamics model, cost function Q/R, constraints]
    C --> D{Linear or nonlinear model?}
    D -->|Linear| E[Solve as convex QP]
    D -->|Nonlinear| F[Solve via iterative NLP: SQP, iLQR, interior-point]
    E --> G[Extract optimal control sequence u_0...u_N-1]
    F --> G
    G --> H[Apply only first control input u_0 to system]
    H --> I[Advance one timestep, measure new state]
    I --> A
```

### Stability Guarantees

**Key Points**

- Unlike LQR (which has well-established stability guarantees for the unconstrained linear case), MPC stability is a more subtle theoretical topic: naive finite-horizon MPC without additional safeguards does not automatically guarantee closed-loop stability, since optimizing only over a finite horizon can produce control actions that perform well within the horizon but lead to poor behavior beyond it
- Standard theoretical remedies include adding a suitable **terminal cost** ($Q_f$, often derived from the infinite-horizon LQR solution for the linearized system) and/or a **terminal constraint set** (requiring the predicted state at the end of the horizon to lie within a region known to be stabilizable), which together provide formal stability guarantees under appropriate technical conditions
- In practice, sufficiently long prediction horizons combined with reasonable terminal cost weighting often produce stable, well-performing behavior even without full formal verification of the stability conditions, though this remains an active area of both theoretical research and practical engineering judgment

### Practical Considerations

- **Computational budget vs. horizon length/model fidelity**: the central practical tradeoff in MPC deployment is between prediction horizon length and model fidelity (longer horizons and more accurate nonlinear models improve prediction quality) against the computational budget available within the required control cycle time — real-time robotic MPC implementations often make deliberate simplifications (shorter horizons, linearized models, reduced-order dynamics) specifically to meet timing constraints
- **Warm-starting**: since the optimization problem at consecutive timesteps is very similar (only the current state and horizon shift by one step), warm-starting the solver with the previous solution (shifted appropriately) is standard practice to substantially reduce solve time compared to solving from scratch each cycle
- **Model mismatch and robustness**: MPC's explicit constraint handling and receding-horizon feedback provide some inherent robustness to model inaccuracy (since the model is re-evaluated against fresh measurements every cycle), but persistent model bias or unmodeled dynamics can still degrade performance; robust and stochastic MPC variants explicitly account for bounded model/disturbance uncertainty within the optimization itself, at additional computational and formulation complexity

### Example

For a quadruped robot's whole-body balance controller using linear MPC over centroidal dynamics:

1. At each control cycle (e.g., every 10-20 ms), the current center-of-mass state and stance-foot positions are measured
2. A linearized centroidal dynamics model predicts center-of-mass and angular momentum trajectories over a horizon of roughly 0.5-1 second, given a planned footstep sequence
3. The optimization solves for ground reaction forces at each stance foot over the horizon, subject to friction cone constraints (forces must remain within each foot's friction cone) and force bounds, minimizing deviation from a desired center-of-mass trajectory
4. Only the ground reaction forces for the immediate next control step are converted into joint torque commands (via the floating-base dynamics/whole-body control mapping); the full optimization is re-solved at the next cycle with updated state measurements

### Conclusion

Model Predictive Control extends optimization-based control beyond LQR's fixed-gain formulation by explicitly incorporating constraints and re-solving a finite-horizon optimization at every control cycle, providing strong practical advantages for constrained robotic systems (joint/torque limits, friction cones, obstacle avoidance) at the cost of substantially higher online computational demand. The choice between linear and nonlinear MPC formulations, prediction horizon length, and terminal cost/constraint design collectively determine the practical balance between computational feasibility, model fidelity, and formal stability guarantees in a given robotic application.

### Related Topics

- Optimal control: LQR and LQG
- Floating base dynamics for legged systems (centroidal dynamics MPC applications)
- Quadratic programming and nonlinear programming solvers
- Whole-body control and contact-constrained optimization
- Iterative LQR and differential dynamic programming
- Trajectory optimization for robotic motion planning
- Robust and stochastic MPC formulations