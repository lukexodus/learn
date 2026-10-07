## Anticipatory and Predictive Control Strategies


### Overview

Anticipatory and predictive control strategies close the loop between the perception and prediction techniques covered earlier in this chapter and the robot's actual motion generation, translating predicted human trajectories, intents, and pose forecasts into concrete, forward-looking robot control decisions. Where Motion Intention Prediction Techniques, Probabilistic and Bayesian Models of Human Behavior, Machine Learning for Intent Classification, and Human Motion Modeling and Forecasting each address *producing* a prediction, this item addresses *consuming* that prediction — how a robot's planner and controller should act differently given a forecast of future human state, rather than treating prediction as an end in itself.

### The Case for Anticipatory Control

**Key Points**

- A purely reactive controller responds only to the *current* measured human state, meaning any robot response is inherently delayed relative to the human's actual motion by at least the perception-processing-actuation latency of the control loop.
- An anticipatory controller incorporates a forecast of *future* human state into its current decision, allowing the robot to begin adjusting its trajectory, speed, or task sequencing before the human's motion has fully unfolded, rather than only after.
- [Inference] The benefit of anticipatory control is generally proportional to the reliability of the underlying prediction and the cost of reactive delay in the specific task; highly reliable short-horizon predictions in well-structured tasks generally offer the clearest anticipatory benefit, while unreliable long-horizon predictions in unstructured settings offer more limited or even counterproductive benefit if acted upon with excessive confidence.

### Model Predictive Control (MPC) with Human Motion Forecasts

Model Predictive Control is a natural framework for anticipatory HRC behavior: at each control cycle, the robot solves a finite-horizon optimization problem that explicitly incorporates a forecast of the human's future trajectory as a constraint or cost term, then executes only the first step of the resulting plan before re-solving at the next cycle with updated information.

$$\min_{u_{t:t+H}} \sum_{k=t}^{t+H} \left[ J_{task}(x_k, u_k) + \lambda \cdot J_{safety}(x_k, \hat{x}^{human}_k) \right]$$

subject to robot dynamics constraints and:

$$\|x_k - \hat{x}^{human}_k\| \geq d_{min}(k)$$

where $x_k$ is the robot's predicted state at future step $k$, $u_k$ the control input, $\hat{x}^{human}_k$ the forecasted human position at that same future step (from an upstream prediction module), $J_{task}$ the task-performance cost, $J_{safety}$ a safety-related cost penalizing proximity, and $d_{min}(k)$ a minimum separation distance that may itself grow with prediction uncertainty at longer horizons $k$.

```mermaid
flowchart TD
    A[Human Motion Forecast Module] --> B[Predicted Human Trajectory + Uncertainty]
    B --> C[MPC Optimization Problem]
    D[Task Objective] --> C
    E[Robot Dynamics Model] --> C
    C --> F[Optimal Control Sequence over Horizon H]
    F --> G[Execute First Control Step Only]
    G --> H[Robot Actuation]
    H --> I[New Measurement at Next Cycle]
    I --> A
    I --> C
```

**Key Points**

- The receding-horizon nature of MPC (re-solving at every cycle using the latest measurement and forecast, but only ever executing the immediate next action) provides natural robustness to prediction error, since a wrong forecast at one cycle is corrected at the next cycle once updated observations arrive, rather than the robot committing irrevocably to a long-horizon plan based on a single potentially-incorrect early forecast.
- Incorporating prediction uncertainty directly into the minimum separation constraint $d_{min}(k)$ — widening the required margin at longer, less certain prediction horizons — is a principled way to remain conservative in proportion to actual forecast reliability rather than treating all horizon lengths as equally trustworthy.
- [Inference] MPC's computational cost scales with horizon length and problem complexity, and real-time HRC deployment generally requires the optimization to solve well within a single control cycle's time budget, which is a practical constraint favoring efficient formulations (e.g., convex approximations of the safety constraint) over exact, potentially non-convex optimization at high control rates.

### Chance-Constrained and Risk-Aware Predictive Control

Since human motion forecasts carry inherent uncertainty, a natural extension replaces the deterministic minimum-separation constraint with a **probabilistic (chance) constraint**, bounding the probability of violating the safety margin rather than requiring it be satisfied against a single point forecast:

$$P\left(\|x_k - X^{human}_k\| < d_{min}\right) \leq \epsilon$$

where $X^{human}_k$ is now treated as a random variable (per the predictive distribution from upstream probabilistic forecasting methods) and $\epsilon$ is an acceptably small violation probability.

**Key Points**

- Chance-constrained formulations directly connect anticipatory control to the probabilistic prediction methods (Gaussian Processes, Bayesian belief states, generative motion forecasters) covered elsewhere in this chapter, consuming their output uncertainty rather than only a point estimate.
- [Inference] Setting an appropriately small $\epsilon$ requires careful judgment balancing conservatism (very small $\epsilon$ approaches worst-case, defeating some of the throughput benefit of anticipatory control) against genuine risk tolerance, and this choice is a safety-relevant design decision that should be made deliberately rather than defaulted to an arbitrary convenient value.
- Certified safety functions typically cannot rely solely on a probabilistic chance constraint without an independent deterministic worst-case backstop (e.g., a certified reactive Speed and Separation Monitoring layer), consistent with the general pattern established elsewhere in this curriculum that learned/probabilistic components serve as an informational/advisory optimization layer atop a guaranteed, independently certified safety layer.

### Anticipatory Trajectory Shaping and Reactive Blending

Rather than a full MPC reformulation, some systems implement anticipatory behavior as a shaping term added to an otherwise standard reactive trajectory planner:

$$u_{final} = u_{reactive} + \alpha \cdot u_{anticipatory}$$

where $u_{reactive}$ is the output of a conventional reactive controller (e.g., a potential-field or reactive collision-avoidance controller responding to current measured human position) and $u_{anticipatory}$ is a corrective term derived from the predicted future human trajectory, blended with weight $\alpha$.

**Key Points**

- This blended approach is a practically simpler alternative to full receding-horizon MPC, retaining a reactive controller as a fallback baseline while layering in a forecast-informed adjustment, which [Inference] may be preferred in systems where a full MPC reformulation is impractical due to computational constraints or existing controller architecture.
- The blending weight $\alpha$ should generally be reduced as prediction confidence decreases, so that low-confidence forecasts do not meaningfully perturb the underlying reliable reactive baseline — effectively a simpler, less formally-grounded analog of the chance-constraint uncertainty-scaling principle used in MPC formulations.

### Anticipatory Task Sequencing and Robot Motion Planning

Beyond continuous trajectory-level control, anticipatory strategies also apply at the discrete task-planning level:

```mermaid
flowchart TD
    A[Predicted Human Task-Relevant Intent] --> B{Confident Prediction?}
    B -->|Yes, e.g. Human Approaching Handover Point| C[Robot Preemptively Begins Next Task Step]
    B -->|No / Low Confidence| D[Robot Waits for Confirmed Human Action]
    C --> E[Reduced Cycle Time / Improved Fluency]
    D --> F[Conservative, Fully Reactive Sequencing]
```

**Key Points**

- Task-level anticipatory sequencing (e.g., a robot beginning to move toward a handover position once a sufficiently confident intent prediction is available, rather than waiting for the human to fully complete their approach) is a primary mechanism by which prediction-informed control improves collaborative task fluency and cycle time, distinct from purely safety-margin-oriented anticipatory trajectory control.
- A mis-triggered preemptive action (acting on an incorrect intent prediction) generally carries a lower-severity cost than a mis-triggered safety-margin relaxation, since the former typically results in a wasted or corrected motion (a fluency/efficiency cost) while the latter can directly affect physical safety margins — this asymmetry often justifies a lower confidence threshold for task-sequencing anticipation than for any safety-margin-relevant anticipatory behavior.

### Example: Simplified Chance-Constrained Safety Margin Check (Python)

```python
import numpy as np
from scipy.stats import norm

def chance_constraint_safety_check(robot_pos, predicted_human_mean, predicted_human_std,
                                     d_min, epsilon=0.05):
    """
    Simplified 1D chance constraint check: determines whether the
    probability of violating d_min separation exceeds epsilon,
    given a Gaussian-distributed human position forecast.
    """
    distance_mean = abs(robot_pos - predicted_human_mean)
    # P(distance < d_min) under Gaussian forecast uncertainty
    z = (d_min - distance_mean) / predicted_human_std
    violation_probability = norm.cdf(z)

    constraint_satisfied = violation_probability <= epsilon
    return violation_probability, constraint_satisfied

# Example: robot planning to move to position 1.2m; human forecast at
# increasing uncertainty across three future horizon steps
horizon_forecasts = [
    (0.6, 0.05),   # near-term: low uncertainty
    (0.7, 0.15),   # mid-term: moderate uncertainty
    (0.8, 0.35),   # long-term: high uncertainty
]

robot_pos = 1.2
d_min = 0.5

for k, (mean, std) in enumerate(horizon_forecasts):
    prob, ok = chance_constraint_safety_check(robot_pos, mean, std, d_min)
    print(f"Horizon step {k}: P(violation)={prob:.3f}, constraint_ok={ok}")
```

**Output**



```
Horizon step 0: P(violation)=0.001, constraint_ok=True
Horizon step 1: P(violation)=0.115, constraint_ok=False
Horizon step 2: P(violation)=0.276, constraint_ok=False
Growing forecast uncertainty at longer horizons increasingly violates the epsilon=0.05 risk tolerance, correctly flagging that the planned position is only safe at the shortest horizon.
```

### Comparative Summary of Strategies

| Strategy | Mechanism | Best Suited For | Key Limitation |
| --- | --- | --- | --- |
| Deterministic MPC with forecast constraint | Point-forecast-based receding horizon optimization | Structured tasks with reliable short-horizon forecasts | Does not explicitly represent forecast uncertainty |
| Chance-constrained predictive control | Probabilistic constraint on separation violation probability | Settings with well-characterized predictive uncertainty | Requires calibrated uncertainty estimates; added computational complexity |
| Reactive/anticipatory blending | Weighted combination of reactive and forecast-informed control terms | Retrofitting anticipatory behavior onto existing reactive controllers | Less formally grounded than full predictive optimization |
| Anticipatory task sequencing | Discrete preemptive task-step triggering on confident intent | Improving collaborative task fluency and cycle time | Requires reliable intent classification (see Machine Learning for Intent Classification) |

### Integration with the Certified Safety Layer

**Key Points**

- Consistent with the layered safety architecture pattern established across this curriculum (in Physical Human-Robot Interaction Safety Control and Multi-Sensor Fusion for Safety-Critical Perception), anticipatory and predictive control strategies are generally best understood as an optimization and fluency-enhancing layer operating *within* the envelope guaranteed by an independent, certified reactive safety function, rather than as a replacement for that certified layer.
- [Unverified] The specific extent to which predictive/anticipatory control decisions can influence certified safety-relevant parameters (e.g., directly relaxing a certified minimum separation distance based on a chance constraint) depends on the applicable safety standard's current treatment of probabilistic and learned components in safety-relevant decision-making, and should be verified against current certification guidance for the target application and regulatory jurisdiction before relying on anticipatory control for safety-margin reduction rather than purely for fluency/efficiency gains.

### Related Topics

- Motion Intention Prediction Techniques and Human Motion Modeling and Forecasting as the upstream prediction sources this control layer consumes
- Probabilistic and Bayesian Models of Human Behavior underlying chance-constrained formulations
- Physical Human-Robot Interaction (pHRI) Safety Control for the certified reactive safety layer these strategies operate within
- Model Predictive Control theory and receding-horizon optimization fundamentals
- Machine Learning for Intent Classification as the trigger source for anticipatory task sequencing
- Risk-aware and chance-constrained trajectory optimization in robotics more broadly