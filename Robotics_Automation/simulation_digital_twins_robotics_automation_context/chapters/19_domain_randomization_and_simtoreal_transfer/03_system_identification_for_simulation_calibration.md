## System Identification for Simulation Calibration

### Problem Formulation

System identification (SysID) is the process of estimating a simulator's physical parameters $\phi$ (mass, friction, damping, actuator characteristics) such that the simulator's predicted behavior best matches observed real-world robot behavior. Unlike domain randomization, which trains a policy to be robust across a wide, often loosely-specified parameter distribution, SysID seeks to narrow that distribution toward empirically validated values, directly reducing the dynamics-mismatch component of the reality gap rather than only training around it.

$$\phi^* = \arg\min_\phi \, \mathcal{D}\left(\tau_{sim}(\phi), \ \tau_{real}\right)$$

where $\tau_{sim}(\phi)$ is a simulated trajectory generated under candidate parameters $\phi$, $\tau_{real}$ is an observed real-world trajectory (under matched initial conditions and actions), and $\mathcal{D}$ is a discrepancy metric between trajectories (e.g., state-space distance summed over the trajectory).

**Key Points**

- SysID and domain randomization are complementary, not competing, strategies: SysID narrows and centers randomization ranges around empirically justified values, while randomization still provides robustness to the residual uncertainty that SysID cannot fully eliminate (measurement noise, unmodeled effects, wear over time) — combining both is standard practice rather than choosing one exclusively.
- SysID is fundamentally a real-world data collection and optimization problem layered on top of the simulator, distinct from the policy training process itself; it produces improved simulation parameters that are then used as input to subsequent RL/IL training, rather than directly producing a policy.

---

### Categories of System Identification Approaches

| Approach | Mechanism | Trade-offs |
| --- | --- | --- |
| Analytic/first-principles estimation | Direct physical measurement (CAD models, scales, pendulum tests) | Precise for measurable quantities; infeasible for complex effects like contact friction or actuator nonlinearity |
| Offline trajectory-matching optimization | Optimize simulation parameters to match logged real trajectories | Requires representative real trajectory data; can be computationally expensive (many simulation rollouts per optimization step) |
| Online/adaptive system identification | Continuously update parameter estimates during deployment using an online estimator | More complex to implement; adapts to slowly changing real-world conditions (e.g., wear, temperature) |
| Differentiable simulation-based identification | Use gradients through a differentiable physics simulator to directly optimize parameters via gradient descent | Requires a differentiable simulator; can be substantially more sample-efficient than gradient-free optimization |
| Learned residual/hybrid modeling | Train a neural network to predict the *residual* discrepancy between simulation and reality, rather than only adjusting simulation parameters | Captures unmodeled effects analytic parameter tuning cannot represent; less interpretable than parameter-based SysID |

---

### Analytic and First-Principles Estimation

Where feasible, directly measuring physical parameters provides the most interpretable and reliable estimates:

- **Mass and inertia**: measured via CAD models, direct weighing of components, or pendulum/trifilar suspension tests for inertia tensor estimation.
- **Kinematic parameters**: link lengths and joint axis alignment, typically available with high precision from CAD/manufacturing specifications.
- **Actuator characteristics**: motor torque constants, gear ratios, and rated torque/velocity limits from manufacturer datasheets, though these often characterize idealized rather than installed, aged, or load-dependent behavior.

**Key Points**

- Analytic estimation is generally most reliable for parameters with a clear physical measurement procedure (mass, kinematic dimensions) and least reliable for parameters that are fundamentally interaction-dependent and difficult to measure in isolation (contact friction coefficients, effective joint damping under load, actuator behavior under realistic dynamic conditions) — this asymmetry is precisely why trajectory-matching and other data-driven SysID approaches remain necessary even when analytic measurement is available for some parameters.
- Manufacturer-specified actuator parameters often characterize new, unloaded, or laboratory-tested conditions that can diverge meaningfully from a specific installed unit's actual behavior after wear, temperature variation, or mechanical coupling with the rest of the robot — motivating data-driven refinement even when a "known" specification exists.

---

### Trajectory-Matching Optimization

The most common data-driven SysID approach collects real robot trajectories under known action sequences, then optimizes simulation parameters to minimize the discrepancy between simulated and real trajectories under those same actions.

**Standard pipeline:**

1. **Execute a set of informative action sequences** on the real robot (chosen to excite the dynamics being identified — e.g., varied-frequency joint sweeps for actuator identification, varied contact conditions for friction identification), logging the resulting real trajectories.
2. **Replay the same action sequences in simulation** under a candidate parameter vector $\phi$, generating corresponding simulated trajectories.
3. **Compute a trajectory discrepancy metric** (e.g., sum of squared state differences over the trajectory, or a task-relevant discrepancy such as final position error).
4. **Optimize $\phi$** to minimize this discrepancy, using either gradient-free optimization (Bayesian optimization, CMA-ES, particle swarm) for non-differentiable simulators, or gradient-based optimization if a differentiable simulator is available.
5. **Validate on held-out trajectories** not used during optimization, to confirm the identified parameters generalize rather than merely overfitting to the specific optimization trajectories.

$$\phi^* = \arg\min_\phi \sum_{t} \left\| s_t^{real} - s_t^{sim}(\phi) \right\|^2$$

```mermaid
flowchart TD
    A[Design Informative<br/>Action Sequences] --> B[Execute on Real Robot]
    B --> C[Log Real Trajectories]
    A --> D[Replay Same Actions in Simulation<br/>under Candidate Parameters φ]
    D --> E[Generate Simulated Trajectories]
    C --> F[Compute Trajectory Discrepancy]
    E --> F
    F --> G{Optimization Method}
    G --> H[Gradient-Free:<br/>Bayesian Opt, CMA-ES]
    G --> I[Gradient-Based:<br/>Differentiable Simulator]
    H --> J[Updated Parameter Estimate φ]
    I --> J
    J --> D
    J --> K[Validate on Held-Out Trajectories]
```

**Key Points**

- The choice of action sequences used for identification data collection materially affects identifiability: action sequences that do not sufficiently excite the dynamics of interest (e.g., only slow, small-amplitude motions when identifying high-speed actuator behavior) produce data that underdetermines the parameters being estimated, a classical persistence-of-excitation concern from control theory system identification.
- Validation on held-out trajectories distinct from the optimization trajectories is essential to detect overfitting, where identified parameters closely match the specific trajectories used for optimization but fail to generalize to new action sequences or conditions — this mirrors standard train/validation separation in machine learning, applied here to physical parameter estimation.

---

### Differentiable Simulation for System Identification

Differentiable physics simulators (e.g., MuJoCo MJX, Brax, and other JAX/PyTorch-based differentiable engines) allow gradients of the trajectory discrepancy loss to be computed directly with respect to simulation parameters via backpropagation through the physics simulation itself, rather than relying on gradient-free optimization.

$$\nabla_\phi \mathcal{D}(\tau_{sim}(\phi), \tau_{real}) \text{ computed via backpropagation through the simulator}$$

**Key Points**

- Gradient-based identification via differentiable simulation can be substantially more sample-efficient (fewer simulation rollouts needed to converge) than gradient-free approaches, since gradients provide direct descent direction information rather than requiring the optimizer to explore the parameter space via sampling — though this efficiency gain depends on the loss landscape being reasonably well-behaved (e.g., avoiding the discontinuities that contact-rich dynamics can introduce into the loss surface even for a differentiable simulator). [Inference — general property of gradient-based vs. gradient-free optimization, applied to this specific SysID context; the magnitude of efficiency gain is problem-dependent.]
- Contact-rich dynamics pose a specific challenge for differentiable-simulation-based SysID, since contact discontinuities (a contact event switching on/off) can produce ill-behaved or discontinuous gradients even in an otherwise differentiable simulator, motivating smoothing techniques or careful handling of contact transitions in the identification pipeline.

---

### Online and Adaptive System Identification

Rather than performing SysID as a one-time offline calibration step, online/adaptive approaches continuously refine parameter estimates during actual deployment, accommodating parameters that drift over time (e.g., actuator wear, temperature-dependent friction changes, battery-voltage-dependent motor behavior).

**Common patterns:**

- **Recursive parameter estimation**: classical estimators (e.g., recursive least squares, extended Kalman filtering over an augmented state-plus-parameter vector) update parameter estimates incrementally as new real-world data arrives during operation.
- **Context-conditioned policies**: rather than updating simulation parameters directly, a policy is trained (as in context-based meta-RL) to infer an implicit representation of current dynamics from recent observation history and adapt its behavior accordingly, without an explicit separate parameter-estimation step.
- **Periodic recalibration**: scheduled offline SysID re-runs at fixed intervals (e.g., after a certain number of operating hours) to detect and correct for gradual parameter drift, rather than continuous online adaptation.

**Key Points**

- Online/adaptive SysID trades implementation complexity for robustness to genuinely time-varying real-world parameters — a robot's dynamics are not static over its operational lifetime, and a purely offline, one-time-calibrated simulation model can become progressively less accurate as the physical system ages or its operating conditions change.
- Context-conditioned policies (relying on the policy's own implicit adaptation capability rather than explicit parameter re-estimation) shift the identification burden from an external estimation pipeline into the policy's learned architecture itself, which can be more robust to identification difficulties but sacrifices the interpretability of having an explicit, inspectable parameter estimate.

---

### Learned Residual and Hybrid Dynamics Modeling

When analytic parameter adjustment cannot capture the full extent of simulation inaccuracy (e.g., unmodeled effects like cable dynamics, complex contact phenomena, or higher-order nonlinearities absent from the simulator's physics model), a learned residual model can supplement the analytic simulator:

$$s_{t+1} = f_{sim}(s_t, a_t; \phi) + f_{residual}(s_t, a_t; \psi)$$

where $f_{sim}$ is the (SysID-calibrated) analytic physics simulator and $f_{residual}$ is a neural network trained to predict the remaining discrepancy between the analytic simulator's prediction and observed real transitions.

**Key Points**

- Hybrid analytic-plus-learned-residual modeling captures a middle ground between fully analytic simulation (interpretable but limited to modeled physical effects) and fully learned dynamics models (flexible but potentially data-hungry and less interpretable), and is particularly useful when a substantial portion of the dynamics is well-captured analytically but specific unmodeled effects (e.g., cable drag, unusual friction behavior) remain.
- This approach requires care to avoid the residual model absorbing genuine physical parameter errors that should instead be corrected via standard SysID (e.g., an incorrect mass estimate), since conflating "genuinely unmodeled physics" with "poorly identified but modelable physics" can produce a residual model that compensates for errors that direct parameter recalibration would address more robustly and interpretably.

---

### Integration with Domain Randomization

SysID output directly informs subsequent domain randomization design, following the diagnostic-to-mitigation relationship established in reality-gap analysis:

```mermaid
flowchart LR
    A[Real-World Trajectory Data] --> B[System Identification<br/>Trajectory-Matching Optimization]
    B --> C[Point Estimate + Uncertainty<br/>for Physical Parameters]
    C --> D[Center Domain Randomization<br/>Ranges Around Identified Values]
    D --> E[Narrow Randomization Range<br/>vs. Blind Wide Range]
    E --> F[RL/IL Policy Training]
    F --> G[Deploy and Validate on Real Hardware]
    G -->|Residual Gap Observed| A
```

**Key Points**

- A key practical benefit of SysID-informed randomization is efficiency: narrower, correctly-centered randomization ranges require less training sample budget to achieve robust coverage than blindly wide ranges attempting to bracket unknown true parameter values, directly addressing the increased-training-compute trade-off associated with overly wide domain randomization.
- SysID uncertainty (not just a point estimate) is valuable input to randomization range design: parameters identified with high confidence/low residual uncertainty can use narrow randomization ranges, while parameters that remain poorly identified (e.g., due to insufficient excitation in the collected data) may warrant wider randomization ranges reflecting genuine remaining uncertainty. [Inference — a natural extension of standard estimation-uncertainty reasoning to the randomization-range-design context.]

---

**Next Steps**

- Domain randomization strategies for physics and appearance, including range-centering informed by SysID output
- Reality gap taxonomy (dynamics, visual, sensor mismatch) as the diagnostic context motivating targeted SysID
- Differentiable physics simulators (MuJoCo MJX, Brax) and gradient-based identification implementation details
- Online/adaptive estimation techniques: recursive least squares and Kalman filtering for time-varying parameters
- Context-based meta-RL as an implicit alternative to explicit online system identification
- Teacher-student privileged learning combined with SysID-calibrated simulation for locomotion transfer
- Learned residual dynamics modeling and hybrid analytic-neural simulation architectures