## Whole Body Control for Humanoids


### Overview

Whole-body control (WBC) coordinates a humanoid robot's many degrees of freedom (typically 20-40+, spanning legs, arms, torso, and sometimes neck/hands) to simultaneously achieve multiple, often competing task objectives — maintaining balance, tracking a center-of-mass or momentum trajectory, achieving a desired end-effector pose for manipulation, and respecting the floating-base underactuation and contact constraints discussed previously — all within a single, unified control framework rather than treating balance and task execution as separate, sequentially-solved problems.

### Why Whole-Body Control Is Necessary for Humanoids

**Key Points**

- Humanoid robots are simultaneously **highly redundant** (far more joints than strictly required for typical end-effector tasks) and **underactuated at the base** (as covered in floating-base dynamics — the torso/pelvis cannot be directly commanded, only influenced through ground contact forces)
- This combination means a naive per-joint or per-limb control approach (e.g., treating leg control for balance and arm control for manipulation as independent, decoupled problems) generally fails to properly account for how each subsystem's motion affects overall balance and momentum — an arm reaching motion shifts the center of mass and therefore affects balance-critical ground reaction forces, requiring coordinated whole-body compensation rather than isolated control loops
- WBC addresses this by formulating control as a single optimization problem spanning the entire robot, explicitly incorporating the coupling between all subsystems through the shared floating-base dynamics equations

### Task-Space Hierarchy and Prioritization

**Key Points**

- Humanoid tasks are typically formulated in **task space** (e.g., center-of-mass position, torso orientation, end-effector pose, gaze direction) rather than directly in joint space, since task objectives are naturally specified in these terms
- Because a humanoid has more degrees of freedom than most individual task objectives require, multiple tasks can often be pursued simultaneously; when tasks conflict (cannot be simultaneously perfectly satisfied), a **priority ordering** determines which task objectives take precedence — commonly implemented via strict hierarchical prioritization (higher-priority tasks are satisfied exactly, if feasible, with lower-priority tasks resolved within the remaining null space) or weighted soft prioritization (all tasks contribute to a single weighted cost, with priority reflected in relative weighting rather than strict ordering)
- **Typical priority ordering** (though task-specific and application-dependent): balance/non-falling constraints highest priority, followed by center-of-mass or momentum tracking, followed by specific task objectives (e.g., reaching, manipulation), with joint limit avoidance or posture regularization often lowest priority, filling remaining null-space freedom

### Whole-Body Control as Quadratic Programming

**Key Points**

- A standard modern WBC formulation poses the problem as a **quadratic program (QP)**, solved at each control cycle (analogous in structure to the MPC formulation, though typically single-step rather than over a full prediction horizon, or sometimes combined with a short-horizon MPC layer):

$$\min_{\ddot{q}, \tau, F_c} \sum_i w_i\|J_i\ddot{q} + \dot{J}_i\dot{q} - \ddot{x}_{i,desired}\|^2$$



$$\text{s.t.} \quad M\ddot{q} + C\dot{q} + G = \begin{bmatrix}0 \\ \tau\end{bmatrix} + J_c^TF_c, \quad F_c \in \text{friction cones}, \quad \tau \in \text{torque limits}$$

- The decision variables include joint accelerations $\ddot{q}$ (spanning both the unactuated base and actuated joints), joint torques $\tau$, and contact forces $F_c$ — solved jointly and consistently with the full floating-base dynamics, rather than solving for a desired motion first and separately computing required torques/forces afterward
- Each task $i$ contributes a quadratic tracking-error term weighted by $w_i$, with the weighted-sum formulation implementing soft task prioritization (strict hierarchical prioritization instead uses a sequence of QPs, each constrained to preserve the exact solution of the previous, higher-priority QP within its null space)

### Whole-Body Control Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.task { fill: #fdeecd; stroke: #b8860b; stroke-width: 1.5; }
.out { fill: #e6f4ea; stroke: #2e7d32; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.small { font-family: sans-serif; font-size: 10px; fill: #444; }
\</style\>
<rect class="task" x="20" y="20" width="150" height="40" />
<text class="label" x="95" y="45" text-anchor="middle">Balance / CoM task</text>
<rect class="task" x="20" y="70" width="150" height="40" />
<text class="label" x="95" y="95" text-anchor="middle">Reaching task</text>
<rect class="task" x="20" y="120" width="150" height="40" />
<text class="label" x="95" y="145" text-anchor="middle">Torso orientation</text>
<rect class="task" x="20" y="170" width="150" height="40" />
<text class="label" x="95" y="195" text-anchor="middle">Posture / joint limits</text>
<rect class="node" x="290" y="80" width="220" height="100" />
<text class="label" x="400" y="110" text-anchor="middle">Whole-Body QP Solver</text>
<text class="small" x="300" y="130">Floating-base dynamics constraint</text>
<text class="small" x="300" y="145">Friction cone constraints</text>
<text class="small" x="300" y="160">Torque/joint limits</text>
<line x1="170" y1="40" x2="290" y2="100" stroke="#555" stroke-width="1" marker-end="url(#wb)" />
<line x1="170" y1="90" x2="290" y2="115" stroke="#555" stroke-width="1" marker-end="url(#wb)" />
<line x1="170" y1="140" x2="290" y2="140" stroke="#555" stroke-width="1" marker-end="url(#wb)" />
<line x1="170" y1="190" x2="290" y2="160" stroke="#555" stroke-width="1" marker-end="url(#wb)" />
<rect class="out" x="590" y="60" width="160" height="45" />
<text class="label" x="670" y="87" text-anchor="middle">Joint torques τ</text>
<rect class="out" x="590" y="130" width="160" height="45" />
<text class="label" x="670" y="157" text-anchor="middle">Contact forces F_c</text>
<line x1="510" y1="115" x2="590" y2="85" stroke="#555" stroke-width="1.5" marker-end="url(#wb)" />
<line x1="510" y1="145" x2="590" y2="150" stroke="#555" stroke-width="1.5" marker-end="url(#wb)" />
</svg>

### Whole-Body Control Solve Cycle

```mermaid
flowchart TD
    A[Measure/estimate full state: base pose, joint angles, velocities] --> B[Define active task objectives with desired accelerations]
    B --> C[Determine current contact set: which feet/hands in contact]
    C --> D[Formulate QP: floating-base dynamics + friction cones + torque limits]
    D --> E[Assign task priorities: hierarchical or weighted soft]
    E --> F[Solve QP for joint accelerations, torques, contact forces]
    F --> G[Apply resulting joint torque commands]
    G --> H[Advance timestep, re-measure state]
    H --> A
```

### Task Examples in Humanoid WBC

**Key Points**

- **Center-of-mass / linear momentum task**: tracks a desired center-of-mass trajectory (often generated by a higher-level, reduced-order balance planner such as LIPM-based footstep/CoM planning), typically among the highest-priority tasks since failure directly risks falling
- **Angular momentum / torso orientation task**: regulates whole-body angular momentum or torso orientation, important for maintaining upright balance and for tasks sensitive to torso stability (e.g., precise manipulation while walking)
- **End-effector/reaching tasks**: tracks desired hand or foot trajectories for manipulation or stepping, typically lower priority than balance-critical tasks but higher priority than posture regularization
- **Posture/regularization task**: a low-priority task biasing the solution toward a comfortable or collision-avoiding default posture within whatever null-space freedom remains after higher-priority tasks are satisfied, preventing the optimizer from selecting an otherwise-valid but awkward or joint-limit-adjacent solution

### Practical Considerations

- **Computational real-time constraints**: WBC QPs must typically be solved within a few milliseconds to support control rates in the hundreds of Hz range required for stable humanoid balance; this drives significant engineering effort toward efficient QP solvers exploiting the specific sparsity structure of the floating-base dynamics and contact constraints, rather than using generic dense QP solvers
- **Integration with footstep/gait planning**: WBC typically operates as the lowest-level, highest-rate control layer within a broader control architecture, receiving desired center-of-mass/footstep trajectories from a higher-level (often lower-rate) gait/footstep planner using reduced-order models — WBC itself generally does not plan footsteps or gait timing, instead executing the motion consistent with those higher-level plans while handling the detailed whole-body dynamic consistency and balance regulation
- **Robustness to unexpected disturbances**: because WBC re-solves its optimization at every control cycle using current measured state (similar in spirit to MPC's receding-horizon feedback), it provides some inherent reactive robustness to disturbances (e.g., an unexpected push) within a single control cycle, though recovering from larger disturbances (requiring a change in footstep location, for instance) generally requires coordination with the higher-level footstep/gait planning layer rather than WBC alone
- **Contact transition handling**: as discussed in floating-base dynamics, contact state changes discretely through a gait cycle; WBC's contact constraint set must be updated consistently with detected or planned contact transitions, and impact events (foot touchdown) can introduce transient dynamics that stress the tracking performance of ongoing tasks around the transition instant

### Example

For a humanoid robot walking while simultaneously reaching to press a button with one hand:

1. The highest-priority task tracks a desired center-of-mass trajectory generated by a footstep/gait planner, ensuring the walking motion remains balanced
2. A torso-orientation task maintains an upright, stable torso posture, second in priority
3. The reaching task tracks a desired trajectory for the button-pressing hand, prioritized below balance/torso tasks — meaning if the reaching motion would otherwise destabilize balance, the WBC solution compromises the reaching task's tracking accuracy rather than risking a fall
4. A low-priority posture task fills remaining redundancy, keeping the non-reaching arm and other joints in a natural, collision-free configuration
5. The QP solves jointly for whole-body joint accelerations, resulting joint torques, and both feet's ground reaction forces (respecting friction cone and torque limit constraints) at each control cycle, executing all these coordinated objectives simultaneously rather than sequentially

### Conclusion

Whole-body control unifies the balance, momentum regulation, and task-execution objectives of a highly redundant, underactuated humanoid robot into a single, real-time-solved optimization problem, explicitly respecting the floating-base dynamics and contact constraints established earlier in this chapter. Task prioritization — whether strict hierarchical or weighted soft — resolves competing objectives in a principled way, making WBC the standard modern architecture for coordinating humanoid motion where isolated per-limb control would fail to properly account for the coupling between balance and task-directed motion.

### Related Topics

- Floating base dynamics for legged systems
- Model predictive control (related receding-horizon optimization structure)
- Contact and friction modeling (friction cone constraints within WBC)
- Impedance and force control (compliant task execution within WBC)
- Zero Moment Point and reduced-order balance planning
- Quadratic programming solvers for real-time robotics
- Footstep and gait planning for bipedal locomotion