## Model Predictive Control Basics


### Overview

Model Predictive Control (MPC) is an advanced control strategy that computes control actions by explicitly solving a constrained optimization problem at each control interval, using a dynamic model to predict system behavior over a finite future horizon. Building directly on the state-space representation framework, MPC extends beyond both classical PID control and basic pole-placement/LQR state feedback by natively handling **constraints** (actuator limits, safety bounds on process variables) as an explicit part of its optimization formulation — a capability that fundamentally distinguishes it from the control strategies covered previously and explains its widespread adoption in process industries and increasingly in advanced motion control applications.

### The Core MPC Concept: Receding Horizon Control

MPC operates on a **receding horizon** (also called "moving horizon") principle: at each control interval, the controller uses its internal model to predict future system behavior over a finite **prediction horizon**, optimizes a sequence of future control actions over a (typically shorter or equal) **control horizon**, applies only the *first* control action from that optimized sequence, then repeats the entire prediction-and-optimization process at the next control interval using newly updated measurements — discarding the remainder of the previously computed optimal sequence.

```mermaid
flowchart TD
    A[Measure current state at time k] --> B[Predict future outputs over prediction horizon using model]
    B --> C[Optimize control sequence over control horizon, subject to constraints]
    C --> D[Apply only the first control action u_k]
    D --> E[Advance to time k+1, discard remainder of sequence]
    E --> A
```

This "compute the whole plan, execute only the first step, then re-plan" pattern is the defining architectural feature of MPC, and it is precisely what provides MPC's practical robustness: since the optimization is re-solved at every interval using the latest actual measurement, MPC naturally incorporates feedback correction for disturbances and model inaccuracy — much as closed-loop feedback control corrects for error — even though each individual optimization is itself based on an open-loop predicted trajectory over the horizon.

### Prediction Horizon and Control Horizon

- **Prediction horizon ($N_p$)** — the number of future time steps over which the controller predicts system output behavior
- **Control horizon ($N_c$)** — the number of future time steps over which the controller optimizes distinct control moves (typically $N_c \leq N_p$); beyond the control horizon, the control input is often held constant at its last optimized value for the remainder of the prediction horizon

```mermaid
flowchart LR
    subgraph Timeline["Time k onward"]
        K[k: current] --> K1[k+1] --> K2[k+2] --> KNc["k+Nc: control horizon end"] --> KNp["k+Np: prediction horizon end"]
    end
```

[Inference] Selecting appropriate horizon lengths involves a practical tradeoff: longer prediction horizons generally improve the controller's anticipation of future constraint violations and setpoint changes but increase computational burden, while very short horizons can produce myopic control decisions that fail to anticipate approaching constraints — appropriate horizon selection is generally process- and application-specific, guided by the dominant time constants of the underlying process dynamics, rather than governed by a single universal rule.

### The MPC Optimization Problem

At each control interval, MPC solves an optimization problem of the general form:

$$\min_{u_k, u_{k+1}, \ldots, u_{k+N_c-1}} \sum_{i=1}^{N_p} \left\| \hat{y}_{k+i} - r_{k+i} \right\|_Q^2 + \sum_{i=0}^{N_c-1} \left\| \Delta u_{k+i} \right\|_R^2$$

subject to:

$$x_{k+i+1} = Ax_{k+i} + Bu_{k+i} \quad \text{(model dynamics)}$$



$$u_{min} \leq u_{k+i} \leq u_{max} \quad \text{(input constraints)}$$



$$y_{min} \leq \hat{y}_{k+i} \leq y_{max} \quad \text{(output constraints)}$$

where $\hat{y}_{k+i}$ is the predicted output at future step $i$, $r_{k+i}$ is the reference trajectory, $Q$ and $R$ are weighting matrices analogous in role to LQR's weighting matrices (penalizing tracking error and control-move magnitude/rate respectively), and $\Delta u$ often represents the *change* in control input between consecutive steps (rather than absolute input value), which tends to produce smoother control action and inherently limits actuator rate-of-change.

**This explicit constraint handling is the key architectural distinction from LQR**: while LQR (introduced in state-space representation) also minimizes a quadratic cost function, it does so without explicit constraints, producing an unconstrained analytical solution (the algebraic Riccati equation); MPC's constraints must instead be handled numerically at every control interval via **quadratic programming (QP)** (for the linear-model, quadratic-cost case) or more general nonlinear optimization (for nonlinear MPC), since the presence of constraints generally precludes a simple closed-form analytical solution of the kind LQR provides.

### Constraint Handling: The Central MPC Value Proposition

```mermaid
flowchart TB
    subgraph WithoutMPC["Without explicit constraint handling - e.g. PID"]
        A1[Controller computes desired action] --> A2{Action exceeds actuator/safety limit?}
        A2 -- Yes --> A3[Output clamped/saturated after the fact - reactive]
    end
    subgraph WithMPC["With MPC"]
        B1[Controller optimizes action] --> B2[Constraints built into optimization from the start]
        B2 --> B3[Optimal feasible action computed - proactive, anticipates constraints over horizon]
    end
```

[Fact] This distinction is genuinely significant in practice: a PID controller (or unconstrained LQR) computes its "ideal" control action and only discovers a constraint violation when the actuator physically saturates (requiring separate anti-windup compensation, as discussed in PID controller design and tuning, to manage the resulting side effects) — whereas MPC incorporates the constraint directly into its optimization, allowing it to anticipate an approaching constraint over the prediction horizon and adjust its control trajectory proactively (e.g., beginning to decelerate a process variable's approach toward a limit before actually reaching it), often achieving better overall performance in constrained operating regions than reactive constraint handling.

### MPC Architecture

```mermaid
flowchart TB
    Process[Actual Process/Plant] --> Sensors[Sensors: measure current state/output]
    Sensors --> Estimator[State Estimator - e.g. Kalman Filter, if full state not measured]
    Estimator --> Predictor[Prediction Model: predicts future behavior over horizon]
    Predictor --> Optimizer[Optimizer: solves constrained QP/NLP each interval]
    Optimizer --> FirstMove[Apply first control move only]
    FirstMove --> Process
    Reference[Reference Trajectory / Setpoint] --> Optimizer
```

**Role of state estimation**: as with the state-space feedback methods discussed previously, MPC typically requires knowledge of the current system state to initialize its prediction; when the full state is not directly measurable, a state observer (Luenberger observer or Kalman filter, as covered in state-space representation and sensor fusion techniques) provides the necessary state estimate feeding into the MPC prediction step — meaning MPC architecture directly builds upon, rather than replaces, these foundational state estimation concepts.

### Linear MPC vs. Nonlinear MPC

**Linear MPC** — uses a linear (or linearized) state-space model for prediction, resulting in a convex quadratic programming problem at each interval, which can generally be solved reliably and efficiently (a well-established, mature area of numerical optimization) — the dominant form of MPC deployed in established industrial process control applications (particularly petrochemical and refining, where MPC has a long deployment history) given linear models' adequacy for many processes operated within a defined operating region.

**Nonlinear MPC (NMPC)** — uses a nonlinear system model for prediction, resulting in a generally non-convex optimization problem that is computationally more demanding and less guaranteed to converge to a global optimum within the available computation time, but necessary for systems with significant nonlinearity that a linearized model would poorly represent (robotics with significant kinematic/dynamic nonlinearity, certain chemical reaction dynamics with strongly nonlinear behavior across the operating range).

[Inference] The computational feasibility of nonlinear MPC for real-time control applications has improved substantially with advances in optimization algorithms and embedded computing hardware, but whether NMPC is computationally tractable for a specific real-time application (particularly one with fast dynamics requiring very short control intervals) remains a case-specific engineering determination dependent on model complexity, horizon length, and available onboard computational resources, rather than a settled, universally-achievable capability.

### Comparative Positioning: MPC vs. PID vs. LQR

| Dimension | PID | LQR | MPC |
| --- | --- | --- | --- |
| Constraint handling | Reactive (saturation + anti-windup) | None (unconstrained optimal solution) | Explicit, proactive (built into optimization) |
| Multi-variable (MIMO) handling | Requires separate loops/decoupling | Natural (state-space formulation) | Natural (state-space formulation) |
| Computational cost per interval | Very low | Low (gains pre-computed offline) | Higher (online optimization solved every interval) |
| Predictive/anticipatory behavior | None (reactive to current error) | None (feedback on current state) | Explicit (predicts and optimizes over future horizon) |
| Typical application scope | Single-loop, widely deployed across virtually all industries | MIMO systems with clear quadratic performance objectives, no hard constraints | Constrained MIMO processes, especially where constraint proximity is operationally significant (e.g., near safety/quality limits) |

### Typical Industrial Application Domains

- **Process industries** (petrochemical, refining, chemical manufacturing) — MPC's longest-established and most mature industrial deployment history, particularly for multi-variable processes (e.g., distillation columns) with significant interaction between multiple controlled and manipulated variables, and where operating close to safety or quality constraints for economic optimization (maximizing throughput/yield while respecting safety limits) is a central operational objective
- **Automotive** — engine control, autonomous vehicle trajectory planning and control, where MPC's constraint-handling capability naturally accommodates physical limits (steering angle, acceleration) and safety boundaries (collision avoidance constraints)
- **Robotics** — trajectory tracking and manipulation tasks requiring simultaneous respect for joint limits, torque limits, and obstacle-avoidance constraints
- **Building energy management** — HVAC optimization balancing comfort constraints against energy cost, exploiting MPC's ability to anticipate future disturbances (e.g., weather forecasts, occupancy schedules) over a prediction horizon

### MPC Design and Deployment Workflow

```mermaid
flowchart TD
    A[Develop or identify system model: state-space, linear or nonlinear] --> B[Define constraints: actuator limits, safety/quality bounds]
    B --> C[Select prediction and control horizon lengths]
    C --> D[Define cost function weighting: Q for tracking, R for control effort/rate]
    D --> E{Model sufficiently linear across operating range?}
    E -- Yes --> F[Formulate as Linear MPC - QP solved each interval]
    E -- No, significant nonlinearity --> G[Formulate as Nonlinear MPC - verify real-time computational feasibility]
    F --> H[Validate via simulation: tracking performance, constraint satisfaction, computational timing]
    G --> H
    H --> I[Deploy with appropriate real-time optimization solver]
```

### Common Pitfalls in MPC Design and Deployment

- **Underestimating online computational burden**: since MPC requires solving an optimization problem at every control interval (unlike PID's simple algebraic calculation or LQR's pre-computed offline gain), deploying MPC on hardware or at a control interval where the optimization cannot reliably complete within the available time budget risks missed control updates or forced early termination of the optimization, degrading actual achieved performance below the theoretical design.
- **Poor model fidelity undermining prediction accuracy**: since MPC's entire predictive/proactive advantage depends on the accuracy of its internal prediction model, deploying MPC with a poorly identified or outdated process model can produce predictions that diverge meaningfully from actual future behavior, undermining the constraint-anticipation benefit that is MPC's primary value proposition over simpler reactive control approaches.
- **Selecting an inappropriately short prediction horizon**: a prediction horizon too short relative to the process's dominant time constants can produce myopic control decisions that fail to anticipate approaching constraints or disturbances with longer-timescale effects, undermining much of MPC's anticipatory advantage over reactive control.
- **Applying Linear MPC to a process operating across a wide range where linearization validity breaks down significantly**: using a single linearized model for a process that behaves very differently at different operating points, without considering gain-scheduling, multiple linear models, or nonlinear MPC, can produce degraded or unreliable performance outside the specific region where the linear model was identified.

**Related Topics**

- State-space representation and modern control (foundational model structure for MPC prediction)
- PID controller design and tuning (comparative baseline and reactive constraint handling)
- Sensor fusion techniques (state estimation feeding MPC's prediction initialization)
- Quadratic programming and real-time optimization solver architectures
- Discrete-event systems and hybrid systems modeling (extensions toward hybrid/switched MPC formulations)
- Digital twin technology (shared modeling foundation with MPC's predictive model)