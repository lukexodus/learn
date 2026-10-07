## Motion Planning Under Uncertainty


### Overview

Deterministic motion planning assumes perfect knowledge of the robot's state, the environment, and the outcome of executed actions. In real deployments, none of these hold exactly: sensors are noisy, dynamics models are imperfect, and other agents behave unpredictably. Motion planning under uncertainty explicitly models these sources of error and produces plans (or policies) that remain safe and effective despite them, typically by reasoning over probability distributions rather than single deterministic states.

### Sources of Uncertainty

- **State/localization uncertainty**: the robot's belief about its own pose is a probability distribution (e.g., from a Kalman filter or particle filter) rather than a point estimate.
- **Sensing/perception uncertainty**: obstacle detections carry false positives/negatives and noisy geometry estimates.
- **Motion/actuation uncertainty**: executed motion deviates from commanded motion due to wheel slip, wind, or modeling error.
- **Environment/dynamic-agent uncertainty**: other agents' future trajectories (pedestrians, vehicles) are unknown and must be predicted probabilistically.
- **Map uncertainty**: the environment representation itself may be incomplete or stale (partially observed maps).

### Core Method Categories

#### 1. Belief Space Planning

Rather than planning over the state $x$, belief-space planning plans over the belief $b(x)$ — a probability distribution over state, typically parameterized by mean and covariance for Gaussian beliefs, $b = (\hat{x}, \Sigma)$.

**POMDP (Partially Observable Markov Decision Process)** formalizes this: the planner must choose actions based on the belief state, since the true state is never directly observed. A POMDP is defined by $(S, A, O, T, Z, R, \gamma)$ — states, actions, observations, transition model, observation model, reward, discount — with the optimal policy $\pi^*(b)$ mapping belief to action. Exact POMDP solutions are intractable for continuous spaces; robotics applications rely on approximations:

- **Gaussian belief-space planning (e.g., BLQR, iLQG variants)**: assumes Gaussian beliefs propagated via an EKF/UKF, and optimizes a trajectory through belief space using LQR-like backward passes, explicitly trading off information gain (reducing $\Sigma$) against path cost.
- **Point-based POMDP solvers** (PBVI, SARSOP): approximate the value function at a finite set of sampled belief points rather than the full continuous belief simplex, making moderate-dimensional POMDPs tractable offline.

#### 2. Chance-Constrained Planning

Reformulates hard obstacle-avoidance constraints as probabilistic constraints bounding the allowable collision probability:

$$P(x(t) \in C_{obs}) \leq \delta$$

For Gaussian state uncertainty, this is commonly converted to a deterministic constraint by inflating the obstacle boundary by a factor proportional to the state covariance (e.g., using the Mahalanobis distance or a chi-squared confidence bound), allowing standard trajectory optimization (see trajectory optimization methods) to be reused with uncertainty-aware constraint tightening. This approach is computationally efficient since it avoids explicit belief propagation inside the optimizer, but the Gaussian assumption can be inaccurate for highly nonlinear dynamics or multimodal uncertainty.

#### 3. Sampling-Based Planning Under Uncertainty

**RRBT (Rapidly-exploring Random Belief Trees)**: extends RRT to belief space, growing a tree where each node carries both a state estimate and an associated covariance, propagated via linearized estimation (EKF-style) along each edge. RRBT explicitly reasons about how future sensing opportunities (e.g., passing near a localization landmark) will reduce uncertainty, allowing the planner to prefer routes that pass through information-rich regions even if geometrically longer.

**Monte Carlo motion planning**: samples multiple realizations of uncertain parameters (obstacle positions, dynamics noise) and evaluates candidate trajectories against the sampled set, selecting the trajectory with the best worst-case or expected performance — computationally expensive but model-agnostic (no Gaussian assumption required).

#### 4. Robust and Min-Max Planning

Instead of a probabilistic guarantee, robust planning guarantees feasibility against a bounded uncertainty set (e.g., a disturbance bounded in an ellipsoid or polytope), regardless of the actual probability distribution:

$$\min_{u} \max_{w \in \mathcal{W}} J(x, u, w) \quad \text{s.t. constraints hold} \ \forall w \in \mathcal{W}$$

**Tube-based MPC** is the standard robotics instantiation: a nominal trajectory is planned ignoring disturbance, and a "tube" (typically an invariant set) around it is computed such that a feedback controller can always keep the true state within the tube despite bounded disturbances, with the tube's cross-section inflating the obstacle-avoidance margin. This gives hard safety guarantees under the stated bounded-disturbance assumption, at the cost of potential conservatism if the actual disturbance is smaller than the bound.

#### 5. Predictive Models for Dynamic Agents

When uncertainty concerns other agents rather than the robot's own state, the standard approach separates **prediction** (estimating future trajectories or intent of pedestrians/vehicles, often multimodal — e.g., via GMM, trajectory-set sampling, or learned generative models) from **planning**, which then treats predicted trajectories as either:

- **Probabilistic obstacles**: chance-constrained avoidance against the predicted distribution.
- **Game-theoretic/interactive models**: accounting for the fact that other agents will react to the robot's own motion (e.g., in dense merging or intersection scenarios), addressed via approaches like iterative best-response or POMDP formulations with agent models as part of the state.

#### 6. Reinforcement Learning Under Uncertainty

Policies trained via RL (particularly in simulation with domain randomization over dynamics/sensor noise) can implicitly learn robust or uncertainty-aware behavior without explicit belief representations, by training across a distribution of perturbed conditions so the resulting policy generalizes across the expected uncertainty range. This trades explicit safety guarantees for empirical robustness and is common in legged locomotion and end-to-end navigation policies. [Inference — the achieved robustness margin depends heavily on the training distribution's coverage of real-world uncertainty]

### Comparative Table

| Method | Uncertainty Representation | Safety Guarantee Type | Computational Cost | Typical Use |
| --- | --- | --- | --- | --- |
| POMDP (point-based) | Full belief distribution | Expected-value optimal (approx.) | High (offline) | Small/discretized state spaces |
| Gaussian belief-space (BLQR) | Gaussian belief | Local optimum, soft | Moderate | Localization-aware trajectory planning |
| Chance-constrained | Gaussian/parametric | Probabilistic ($\leq \delta$) | Low-moderate | Real-time trajectory optimization |
| RRBT | Belief tree, Gaussian per-edge | Probabilistic, information-seeking | Moderate-high | Planning with variable sensing quality |
| Tube-based MPC | Bounded disturbance set | Hard (deterministic within tube) | Moderate | Safety-critical real-time control |
| Monte Carlo planning | Empirical sample set | Empirical / worst-case over samples | High | Model-agnostic robustness evaluation |
| RL with domain randomization | Implicit, via training distribution | None formal (empirical) | High to train, low at inference | Legged locomotion, learned navigation |

### Illustration: Uncertainty-Aware Planning Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300">
\<style\>
.box { fill: #f3eefb; stroke: #553c9a; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 13px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.arrow { stroke: #553c9a; stroke-width: 2; marker-end: url(#ah4); fill: none; }
\</style\>
<text x="230" y="20" class="title">Uncertainty-Aware Planning Architecture (svg_diagram)</text>
<rect x="20" y="60" width="160" height="55" class="box" />
<text x="30" y="83" class="txt">State Estimator</text>
<text x="30" y="100" class="txt">(EKF/UKF/particle filter)</text>
<rect x="220" y="60" width="160" height="55" class="box" />
<text x="230" y="83" class="txt">Belief b = (x̂, Σ)</text>
<rect x="420" y="60" width="180" height="55" class="box" />
<text x="430" y="83" class="txt">Agent Prediction</text>
<text x="430" y="100" class="txt">(multimodal trajectories)</text>
<rect x="220" y="180" width="180" height="55" class="box" />
<text x="230" y="203" class="txt">Chance-Constrained /</text>
<text x="230" y="220" class="txt">Belief-Space Planner</text>
<rect x="450" y="180" width="180" height="55" class="box" />
<text x="460" y="203" class="txt">Tube / Robust MPC</text>
<text x="460" y="220" class="txt">Feedback Execution</text>
<path d="M180 87 H220" class="arrow" />
<path d="M300 115 V150 H310 V180" class="arrow" />
<path d="M510 115 V150 H310 V180" class="arrow" />
<path d="M400 207 H450" class="arrow" />
</svg>

### Mermaid Diagram: Uncertainty-Aware Method Selection

```mermaid
flowchart TD
    A[Identify uncertainty source] --> B{Own state/localization uncertain?}
    B -->|Yes| C{Need explicit info-gathering in plan?}
    C -->|Yes| D[RRBT / Belief-space planning]
    C -->|No, just margin| E[Chance-constrained trajectory optimization]
    B -->|No, mainly disturbance/model error| F[Tube-based Robust MPC]
    A --> G{Other agents' future motion uncertain?}
    G -->|Yes| H{Interactive/game-theoretic effects significant?}
    H -->|Yes| I[Game-theoretic / interactive POMDP]
    H -->|No| J[Predict then chance-constrain against forecast]
    A --> K{Uncertainty model hard to specify analytically?}
    K -->|Yes| L[RL with domain randomization]
```

### Practical Example: Chance-Constrained Avoidance for a Ground Robot

**Scenario**: A robot with EKF-estimated pose covariance $\Sigma_k$ growing over the planning horizon must avoid a circular obstacle of radius $r_o$ at position $p_o$, with collision probability bound $\delta = 0.01$.

1. **Propagate covariance**: forward-simulate $\Sigma_k$ along the nominal trajectory using the linearized dynamics and process noise, so uncertainty growth over the horizon is captured.
2. **Compute inflation margin**: for a Gaussian belief, approximate the required clearance inflation using the chi-squared quantile for the desired confidence level, e.g., inflate the obstacle radius by $r_o + \kappa \sqrt{\lambda_{max}(\Sigma_k)}$ where $\kappa$ corresponds to the $1-\delta$ confidence bound.
3. **Insert as tightened constraint**: pass the inflated obstacle boundary into the standard trajectory optimizer (e.g., SCP or DDP) as a regular deterministic constraint.
4. **Re-solve online**: as new measurements arrive and $\Sigma$ shrinks (e.g., near a landmark), the required inflation shrinks correspondingly, allowing the planner to take tighter paths once localization improves — this is what gives chance-constrained planning its "uncertainty-aware but computationally cheap" character relative to full belief-space search.

### Common Pitfalls

- **Gaussian assumption breakdown**: chance-constrained and EKF-based belief methods assume unimodal, roughly Gaussian uncertainty; multimodal uncertainty (e.g., ambiguous data association, occluded pedestrian intent) can violate this and understate true risk. [Inference — magnitude of error is scenario-dependent]
- **Conservatism vs. safety trade-off**: overly conservative uncertainty bounds (tube-based MPC with loose disturbance sets, high-confidence chance constraints) can produce overly cautious or infeasible plans in cluttered spaces.
- **Ignoring interactive effects**: treating other agents as independent, non-reactive probabilistic obstacles can produce the "freezing robot problem," where a robot becomes overly conservative and stalls in dense dynamic environments because every direction appears to carry some collision probability — a known failure mode motivating interactive/game-theoretic prediction-planning coupling.
- **Belief-space computational blowup**: full POMDP or RRBT-style planning scales poorly with state and belief dimensionality, generally restricting exact/near-exact approaches to lower-dimensional or offline-computable problems relative to reactive local planning.

### Related Topics

- Trajectory optimization methods, extended with chance-constrained and robust formulations
- State estimation and Bayesian filtering (EKF, UKF, particle filters) as the belief source
- Local planning and reactive obstacle avoidance for real-time disturbance rejection
- Pedestrian/vehicle trajectory prediction and intent modeling
- Model Predictive Control with robust and stochastic formulations
- Simulation-based domain randomization for robust learned policies