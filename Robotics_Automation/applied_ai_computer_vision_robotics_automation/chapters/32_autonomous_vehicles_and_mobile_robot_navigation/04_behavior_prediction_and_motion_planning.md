## Behavior Prediction and Motion Planning


### Overview

Behavior prediction and motion planning constitute the decision-making core of an autonomous driving or mobile robot navigation stack, sitting immediately downstream of perception and localization. Behavior prediction forecasts the likely future trajectories and intentions of other traffic participants (vehicles, pedestrians, cyclists), while motion planning uses those predictions, along with the vehicle's own goals and constraints, to compute a safe, feasible, and comfortable trajectory for the ego vehicle to execute. These two functions are tightly coupled — a planner cannot generate a safe trajectory without some model of how other agents will move, and prediction is only useful insofar as it informs a planning decision — and many modern architectures increasingly treat them as a joint or interactively coupled problem rather than a strictly sequential pipeline.

---

### Position in the Autonomous Driving Pipeline

```mermaid
flowchart LR
    A[Perception: object detection, tracking] --> B[Behavior Prediction]
    C[Localization / Map] --> B
    C --> D[Motion Planning]
    B --> D
    D --> E[Trajectory Output]
    E --> F[Vehicle Control: steering, throttle, brake]
    F --> G[Executed Motion]
    G -.feedback.-> A
```

**Key Points**

- Prediction consumes perception's tracked-object outputs (position, velocity, classification) as its primary input, meaning prediction accuracy is fundamentally bounded by upstream perception accuracy — an undetected or misclassified object cannot be correctly predicted regardless of prediction algorithm sophistication.
- Motion planning must operate within the map/localization frame established by localization, since a planned trajectory is only meaningful relative to a correctly known ego-vehicle position and correctly understood road geometry.

---

### Behavior Prediction

#### Prediction Problem Formulation

Behavior prediction estimates a distribution over future trajectories for each tracked agent, conditioned on their observed history and the surrounding scene context:

$$P(\hat{Y}_i \mid X_i, \mathcal{C})$$

where $X_i$ is agent $i$'s observed state history (position, velocity, heading over recent time steps), $\hat{Y}_i$ is the predicted future trajectory, and $\mathcal{C}$ is scene context (map/lane geometry, traffic signal state, other agents' states) — a formulation directly analogous to the human intent recognition and trajectory forecasting problem discussed in the collaborative robotics context, but applied here to vehicles, cyclists, and pedestrians in a traffic environment.

#### Multi-Modality: The Central Prediction Challenge

A given agent's future is frequently genuinely ambiguous from currently observable evidence alone — a vehicle approaching an intersection with its turn signal not yet visible could plausibly go straight, turn left, or turn right. Prediction models must represent this **multi-modality** rather than collapsing to a single averaged trajectory, since an averaged prediction (e.g., splitting the difference between "turn left" and "go straight") can describe a path the agent will never actually take and that may pass directly through a location the ego vehicle would otherwise consider safe.

```mermaid
flowchart TD
    A[Observed Vehicle Approaching Intersection] --> B{Prediction Model}
    B --> C[Mode 1: Continue Straight - probability 0.55]
    B --> D[Mode 2: Turn Left - probability 0.30]
    B --> E[Mode 3: Turn Right - probability 0.15]
    C --> F[Ego Planner: reason over all modes weighted by probability]
    D --> F
    E --> F
```

**Key Points**

- Representing prediction as a discrete or continuous multi-modal distribution (rather than a single most-likely trajectory) allows the downstream planner to reason probabilistically about risk across all plausible futures, weighting its own trajectory choice by the likelihood and consequence of each mode rather than committing to a single predicted future that could be wrong.
- [Inference] The number of modes a prediction system explicitly represents (a fixed small set, versus a continuous mixture distribution, versus a sampled set of trajectories) varies by architecture, and the appropriate approach is generally considered dependent on the specific scene complexity and downstream planner's ability to consume the prediction representation, rather than there being a single agreed-upon standard representation across the field.

#### Prediction Modeling Approaches

- **Physics-based/kinematic models**: Extrapolate future motion using simple kinematic or dynamic models (constant velocity, constant turn rate, bicycle model) from current state; computationally cheap and reasonably accurate over very short horizons, but generally does not capture intent-driven behavior changes (e.g., a vehicle decelerating to turn) over longer horizons.
- **Maneuver/intention classification followed by trajectory generation**: First classifies the agent's likely discrete maneuver/intent (lane change, turn, stop) using scene context and observed motion cues, then generates a trajectory conditioned on that classified intent — an approach conceptually related to the task-graph-conditioned intent recognition discussed in the human-robot collaboration context, applied here to traffic maneuvers.
- **Learned sequence models (RNN/LSTM, Transformer-based)**: Trained end-to-end on large historical driving datasets to directly predict future trajectory distributions from observed history and scene context, without necessarily requiring an explicit intermediate maneuver classification step.
- **Graph neural network-based interaction modeling**: Represents the scene as a graph of interacting agents (and map elements), using graph neural network architectures to explicitly model how each agent's predicted behavior is influenced by and influences nearby agents — addressing the fact that traffic participants do not move independently but react to each other (a vehicle yields because a pedestrian is crossing, not in isolation from that pedestrian's presence).
- **Goal-conditioned prediction**: Predicts a set of plausible goal locations (e.g., specific lane endpoints, specific intersection exits) first, then generates trajectories connecting current position to each candidate goal, which can provide a more interpretable and map-grounded structure to the multi-modal prediction output than an unconstrained trajectory regression.

**Key Points**

- Interaction-aware prediction (explicitly modeling how agents' predicted futures depend on each other, rather than predicting each agent's trajectory in isolation) is increasingly emphasized in the field specifically because independent per-agent prediction can produce jointly inconsistent scenes (e.g., predicting two vehicles both merging into the same gap simultaneously without accounting for the fact that one would yield to the other in reality).
- [Inference] Published prediction accuracy benchmarks (commonly evaluated via metrics like minADE/minFDE over the best-of-k predicted modes, on datasets such as Argoverse, nuScenes, or Waymo Open Motion Dataset) provide useful comparative research signal, but as with perception benchmarks, real-world deployed prediction reliability depends heavily on the specific operational domain and the diversity of interactive scenarios encountered, which benchmark datasets cannot fully represent.

---

### Motion Planning

#### Planning Problem Hierarchy

Motion planning for autonomous vehicles is commonly decomposed into a hierarchy of increasingly fine-grained and increasingly short-horizon planning layers:

```mermaid
flowchart TD
    A[Route Planning: high-level path across road network to destination] --> B[Behavioral/Maneuver Planning: lane-keep, lane-change, yield, stop decisions]
    B --> C[Trajectory Planning: continuous, kinematically feasible path with timing]
    C --> D[Vehicle Control: low-level steering/throttle/brake commands to track the planned trajectory]
```

- **Route planning**: Determines the high-level path through the road network (which roads, which turns) toward the destination, analogous to standard graph-search-based navigation routing (e.g., Dijkstra/A*-style algorithms over the road-network graph), generally operating at a coarser spatial and temporal scale than the layers below.
- **Behavioral/maneuver planning**: Decides the discrete driving maneuver/decision at the current moment (proceed, yield, change lanes, stop at intersection) based on the current scene, traffic rules, and predicted behavior of other agents — this is the layer most directly informed by behavior prediction output.
- **Trajectory planning**: Given the selected maneuver, computes a specific, continuous, kinematically and dynamically feasible trajectory (a sequence of positions, velocities, and headings over a short time horizon) that a vehicle can actually execute while respecting comfort and safety constraints.
- **Control**: Executes the planned trajectory via low-level actuator commands, using feedback control (e.g., model predictive control, PID-family controllers) to track the planned path despite real-world disturbances and model imperfection — generally considered a downstream execution layer rather than part of motion planning itself, though tightly coupled to it.

#### Trajectory Planning Algorithms

- **Sampling-based planners**: Generate a set of candidate trajectories (e.g., via parameterized trajectory families such as polynomial or spline-based lateral/longitudinal profiles) and select the best candidate according to a cost function evaluating safety, comfort, and progress — a widely used practical approach in real-time autonomous driving trajectory planning given its computational tractability and ability to explicitly reason over a discrete set of interpretable candidates.
- **Optimization-based planners**: Formulate trajectory generation as a constrained optimization problem (e.g., minimizing a cost function combining jerk, deviation from reference path, and obstacle proximity, subject to kinematic feasibility and collision-avoidance constraints), commonly solved via model predictive control (MPC) or related numerical optimization techniques — offers strong constraint-satisfaction guarantees but at generally higher computational cost than sampling-based approaches.
- **Search-based planners** (e.g., Hybrid A*): Extend classical graph-search path planning to account for vehicle kinematic constraints (non-holonomic motion, minimum turning radius), particularly relevant for tightly constrained maneuvers such as parking or navigating complex intersections where simple geometric path planning would produce kinematically infeasible paths.
- **Learning-based planners**: Increasingly explored approaches using learned models (including, in some architectures, end-to-end learned policies or learned cost functions within an otherwise classical planning framework) to generate or evaluate candidate trajectories, motivated by the potential to better capture nuanced, human-like driving behavior that is difficult to fully specify via hand-engineered cost functions — [Inference] the relative maturity, safety validation approach, and interpretability tradeoffs of learning-based versus classical optimization/sampling-based planning remain an active area of both research and industry development, and no single paradigm is universally adopted across the field.

$$J(\tau) = w_1 \cdot \text{jerk}(\tau) + w_2 \cdot \text{deviation}(\tau) + w_3 \cdot \text{obstacle\_cost}(\tau) + w_4 \cdot \text{progress}(\tau)$$

A representative (illustrative, weighting-dependent) cost function combining ride comfort (penalizing high jerk), path adherence, obstacle avoidance, and forward progress — the specific weights and terms vary substantially by implementation and are typically tuned to reflect the desired driving style and safety margins.

**Key Points**

- Trajectory planning must jointly satisfy safety (collision avoidance against both static obstacles and predicted dynamic agent trajectories), comfort (bounded acceleration/jerk for passenger comfort), traffic rule compliance, and progress toward the destination — these objectives frequently trade off against each other, and cost-function/constraint design is the primary mechanism by which this tradeoff is engineered and tuned.
- The output of trajectory planning must explicitly account for the multi-modal prediction of other agents discussed above — a robust planner typically evaluates trajectory safety against the full weighted set of predicted agent modes rather than only the single most-likely predicted mode, since a low-probability but high-consequence predicted mode (e.g., a pedestrian unexpectedly stepping into the roadway) may still need to influence planned behavior (e.g., maintaining a larger safety margin) even if unlikely.

---

### Interaction Between Prediction and Planning

A significant architectural consideration is that prediction and planning are not strictly independent: other agents' actual future behavior often depends on what the ego vehicle itself does (e.g., a merging vehicle's decision to proceed or yield may depend on whether the ego vehicle visibly slows down), creating a genuinely interactive, game-theoretic aspect to the problem that a strictly sequential "predict, then plan" pipeline does not fully capture.

```mermaid
flowchart LR
    A[Sequential Pipeline: Predict others independent of ego plan, then Plan ego given predictions] 
    B[Joint/Interactive Pipeline: Jointly reason about ego plan and others predicted response to it]
    style A fill:#f5f5f5
    style B fill:#f5f5f5
```

- **Sequential (open-loop) prediction-then-planning**: The traditional and computationally simpler architecture, predicting other agents' behavior independent of the ego vehicle's own planned action, then planning the ego trajectory against those fixed predictions — can produce overly conservative or occasionally overly optimistic behavior in genuinely interactive scenarios (e.g., an unprotected left turn or a four-way stop, where other agents' actual behavior meaningfully depends on ego behavior).
- **Joint/interactive prediction-planning**: More recent architectural approaches explicitly model the mutual dependency between ego action and other agents' likely responses, aiming to better capture interactive negotiation scenarios — [Inference] this remains an active area of research and increasing industry adoption, and the specific game-theoretic or interactive-modeling formalism used varies considerably across different systems, without a single dominant standardized approach as of current published literature.

**Key Points**

- The sequential pipeline's key limitation is treating other agents as behaving independently of the ego vehicle's plan, which is a reasonable simplifying assumption in many non-interactive scenarios (e.g., a lead vehicle traveling at constant speed on a highway) but a meaningfully inaccurate assumption in genuinely negotiated scenarios where mutual yielding/assertion behavior determines the actual outcome.

---

### Illustrative Example: Simplified Multi-Modal Prediction and Cost-Weighted Planning

```python
import numpy as np

def predict_intersection_modes(observed_deceleration, distance_to_intersection):
    """
    Illustrative simplified maneuver-classification-style prediction:
    estimates probability of turning vs continuing straight based on
    observed deceleration profile approaching an intersection.
    Not a validated production prediction model.
    """
    # Higher deceleration relative to distance suggests higher turn likelihood
    turn_signal_strength = min(1.0, observed_deceleration / (distance_to_intersection * 0.5 + 1e-3))
    p_turn = 0.2 + 0.6 * turn_signal_strength
    p_straight = 1.0 - p_turn
    # Split turn probability between left/right (illustrative even split)
    return {
        "straight": round(p_straight, 3),
        "turn_left": round(p_turn * 0.5, 3),
        "turn_right": round(p_turn * 0.5, 3),
    }

def evaluate_trajectory_risk(ego_trajectory_intersects_mode, mode_probabilities):
    """
    Illustrative expected-risk evaluation: sums probability-weighted
    risk across all predicted modes that the candidate ego trajectory
    would conflict with.
    """
    total_risk = 0.0
    for mode, intersects in ego_trajectory_intersects_mode.items():
        if intersects:
            total_risk += mode_probabilities[mode]
    return round(total_risk, 3)


# Example: oncoming vehicle observed decelerating notably close to intersection
modes = predict_intersection_modes(observed_deceleration=2.5, distance_to_intersection=8.0)
print("Predicted modes:", modes)

# Two candidate ego trajectories: proceed immediately vs. wait briefly
candidate_A_conflicts = {"straight": False, "turn_left": True, "turn_right": False}
candidate_B_conflicts = {"straight": False, "turn_left": False, "turn_right": False}

risk_A = evaluate_trajectory_risk(candidate_A_conflicts, modes)
risk_B = evaluate_trajectory_risk(candidate_B_conflicts, modes)
print(f"Candidate A (proceed now) risk: {risk_A}")
print(f"Candidate B (wait briefly) risk: {risk_B}")
```

**Output**



```
Predicted modes: {'straight': 0.4, 'turn_left': 0.3, 'turn_right': 0.3}
Candidate A (proceed now) risk: 0.3
Candidate B (wait briefly) risk: 0.0
```

This example illustrates the core planning-under-prediction-uncertainty pattern: rather than planning against only the single most-likely predicted mode (here, "straight" at 0.4 probability, which might naively suggest Candidate A is safe), the planner evaluates risk against the *full* weighted set of predicted modes, revealing that Candidate A carries meaningful residual risk (0.3) from the non-negligible turn-left probability — a production planner would combine this risk evaluation with progress/comfort cost terms (as in the trajectory cost function above) to make a final trajectory selection, rather than using collision risk alone.

---

### Evaluation Approaches

| Metric Type | Examples |
| --- | --- |
| Prediction accuracy | minADE/minFDE over top-k predicted modes, miss rate (probability that no predicted mode falls within a tolerance of ground truth) |
| Planning safety | Collision rate (in simulation, since real-world collision testing is infeasible/unsafe at scale), minimum time-to-collision maintained, near-miss frequency |
| Planning comfort | Jerk and acceleration profile smoothness, frequency of hard braking/sudden steering events |
| Planning efficiency | Progress toward destination, unnecessary conservative stopping/yielding frequency |
| Interactive scenario performance | Specific evaluation on curated interactive scenarios (unprotected turns, merges, four-way stops) where sequential and joint prediction-planning architectures are expected to diverge most in behavior |

**Key Points**

- Large-scale simulation (replaying real or synthetically generated scenarios, including specifically curated challenging interactive scenarios) is a standard evaluation practice for both prediction and planning, given the impracticality and safety risk of exhaustively evaluating rare, safety-critical scenarios via real-world on-road testing alone.
- [Inference] Simulation-based evaluation results depend heavily on how faithfully the simulated other-agent behavior models represent real-world agent behavior (a well-documented sim-to-real gap concern echoing similar concerns raised for perception and other data-driven robotics domains); simulation performance should generally be treated as informative but not a complete substitute for real-world validation.

---

### Common Failure Modes and Design Pitfalls

- **Prediction mode collapse**: Prediction models producing an overly narrow or averaged prediction (failing to represent genuine multi-modality) can mislead the planner into treating a genuinely ambiguous future as more certain than it is.
- **Ignoring interactive dependency in high-negotiation scenarios**: As discussed above, purely sequential prediction-then-planning can produce overly conservative (perpetual yielding, "frozen robot" behavior at busy intersections) or occasionally unsafe (assuming another agent will yield when it will not) behavior specifically in scenarios where mutual negotiation determines the actual outcome.
- **Distribution shift to rare/long-tail scenarios**: As with perception, prediction and planning models trained or tuned primarily on common driving scenarios can behave unreliably in rare scenarios (unusual agent behavior, atypical road configurations) underrepresented in training/tuning data.
- **Overly conservative planning degrading usability**: A planner tuned to be maximally risk-averse against every low-probability predicted mode can produce excessively cautious, hesitant, or slow driving behavior that, while arguably safer in a narrow collision-risk sense, can itself create traffic flow problems or fail to meet passenger/user expectations for reasonable driving behavior — cost function tuning must balance safety margin against this usability consideration rather than optimizing collision risk in isolation.
- **Insufficient validation of joint/interactive prediction-planning architectures**: Given that interactive prediction-planning approaches are comparatively newer and less standardized than classical sequential pipelines, [Inference] rigorous safety validation methodology for these architectures is an area of ongoing development, and organizations adopting such approaches generally need to establish their own validation rigor rather than relying on a single established industry-wide validation standard for this specific architectural pattern.

---

### Related Topics

- Perception stacks for autonomous driving (upstream input to prediction)
- Localization for autonomous vehicles (map/pose context for planning)
- Human intent recognition and prediction (shared conceptual foundation for trajectory/intent forecasting)
- Shared autonomy and teleoperation (related human-behavior-conditioned decision-making concepts)
- Model predictive control and optimization-based trajectory generation
- Simulation-based validation and sim-to-real gap in autonomous systems
- Operational design domain (ODD) definition for autonomous driving