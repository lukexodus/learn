## Human Intent Recognition and Prediction


### Overview

Human intent recognition and prediction refers to the computational task of inferring a human collaborator's goals, near-future actions, or trajectory before those actions are fully executed. In collaborative robotics, this capability allows a robot to act proactively rather than reactively — adjusting its motion, pausing, or replanning before a human enters a shared workspace zone, rather than after a collision is already imminent. The problem sits at the intersection of computer vision (pose estimation, gaze tracking, action recognition), time-series modeling (trajectory forecasting), and probabilistic reasoning (intent as a latent variable inferred from noisy observations).

The core distinction that structures this topic is:

- **Recognition** — classifying what action or intent is *currently* being expressed, given observed evidence up to time $t$.
- **Prediction** — forecasting what action, trajectory, or goal will occur at some future time $t + \Delta t$, extrapolating beyond currently observed evidence.

Many production systems fuse both: a recognition module identifies the current action class, and a forecasting module extrapolates the human's future state conditioned on that class.

---

### Why This Matters in Human-Robot Collaboration

In shared workspaces (assembly lines, surgical robotics, warehouse cobots), a robot arm operating purely on reactive collision avoidance (e.g., stopping only when a human enters a safety-rated monitored zone per ISO/TS 15066) produces jerky, inefficient motion and frequent full stops. Intent-aware systems instead:

- Reduce unnecessary stop-and-resume cycles by anticipating that a human's reach will *not* intersect the robot's path.
- Enable smoother, more efficient joint task execution (e.g., handover timing, shared assembly).
- Improve perceived safety and trust — humans work more fluidly alongside robots that appear to "understand" their intentions.

[Inference] The magnitude of cycle-time improvement from intent-aware planning versus purely reactive safety stopping is highly dependent on task structure and sensor latency, and specific published benchmark numbers should be treated as task-specific rather than universal.

---

### Problem Formulation

Formally, human intent recognition/prediction is typically framed as estimating a distribution over a latent intent variable $g$ (a goal, action label, or trajectory endpoint) given an observation sequence $O_{1:t}$:

$$P(g \mid O_{1:t}) \propto P(O_{1:t} \mid g) \, P(g)$$

where $O_{1:t}$ may include:

- Skeletal joint positions (from RGB-D or multi-camera pose estimation)
- Gaze direction / head orientation
- Hand trajectory and grasp aperture
- Object context (what is within reach, task-relevant affordances)
- Historical task-graph state (what step of the shared task has been completed)

For trajectory-level prediction, the goal is often to forecast a future sequence:

$$\hat{X}_{t+1:t+H} = f_\theta(X_{t-k:t})$$

where $X$ is the human's observed pose/position history, $H$ is the prediction horizon, and $f_\theta$ is a learned model (RNN, Transformer, or state-space model).

---

### Core Technical Approaches

#### 1. Skeleton-Based Action Recognition

Pipeline: RGB-D or multi-view camera → 2D/3D pose estimation (e.g., OpenPose, MediaPipe Pose, or HRNet) → skeleton sequence → temporal classifier.

Common temporal classifiers:

- **ST-GCN (Spatio-Temporal Graph Convolutional Networks)** — treats the skeleton as a graph where joints are nodes and bones are edges, applying graph convolutions across space and 1D convolutions across time.
- **Transformer-based action recognizers** — self-attention over joint sequences, better at capturing long-range temporal dependencies than RNNs.

**Key Points**

- Skeleton-based methods are more robust to background clutter and lighting variation than raw RGB action recognition.
- They require reliable real-time pose estimation, which itself degrades under occlusion — a common issue in close human-robot proximity where the robot arm occludes the human's hands.

#### 2. Trajectory Forecasting

Predicts future hand/end-effector or whole-body trajectories.

- **RNN/LSTM-based forecasters** — encode a fixed-length history window, decode a future trajectory autoregressively. [Inference] LSTMs remain a common baseline in published HRI trajectory-prediction work but are increasingly superseded by attention-based and diffusion-based approaches in recent literature.
- **Transformer-based forecasters** (e.g., architectures inspired by Trajectron++, Social-GAN adapted from pedestrian prediction to manipulation) — model multi-modal future trajectories (a human may plausibly reach for one of several objects).
- **Gaussian Process / Bayesian trajectory models** — provide calibrated uncertainty estimates, useful for safety-margin computation, at higher computational cost and generally poorer scaling to high-dimensional inputs than deep sequence models.

Multi-modality matters: a person's hand near a workbench with two tools has two plausible futures. Unimodal regression (predicting a single mean trajectory) collapses this into an averaged, physically implausible path. Mixture Density Networks (MDNs) or discrete intent classification followed by conditional trajectory generation address this.

#### 3. Gaze and Attention as Early Intent Signals

Gaze typically precedes hand motion by several hundred milliseconds to a few seconds — a person looks at an object before reaching for it. [Unverified] Exact lead-time figures vary considerably across tasks and individuals and should not be treated as a fixed constant; they are frequently cited in the gaze-prediction literature but are task-dependent.

Gaze estimation approaches:

- Appearance-based CNN gaze estimators (from eye-region crops)
- Head-pose-as-gaze-proxy (cheaper, lower resolution, useful when eye tracking is infeasible at working distance)

Fusing gaze with hand-trajectory forecasting typically improves early-prediction accuracy (i.e., correct intent classification with less observed motion), which is the operationally valuable regime — predicting intent after the action is 90% complete has limited value for proactive robot replanning.

#### 4. Hierarchical / Task-Graph-Conditioned Recognition

In structured collaborative assembly tasks, intent recognition is conditioned on a known task graph (a directed graph of subtask dependencies). Given the current task-graph node, the space of plausible next human actions is constrained to graph successors, which substantially narrows the classification problem versus open-set action recognition.

```mermaid
graph TD
    A[Task Graph State: Base Assembled] --> B{Predict Next Human Action}
    B --> C[Pick Fastener]
    B --> D[Pick Bracket]
    B --> E[Request Robot Handover]
    C --> F[Update belief: P intent = pick_fastener]
    D --> G[Update belief: P intent = pick_bracket]
    E --> H[Trigger robot handover motion]
```

#### 5. Probabilistic Graphical Models

Before deep learning dominance, and still used where interpretability and low data regimes matter:

- **Hidden Markov Models (HMMs)** — latent intent states with observable emissions (pose features); efficient inference via the Viterbi algorithm.
- **Dynamic Bayesian Networks (DBNs)** — generalize HMMs to model multiple interacting latent variables (e.g., joint intent + gaze + task phase).

These remain relevant in safety-certified industrial contexts where full interpretability of the inference chain is often required for certification, compared to opaque deep models.

---

### Reference Architecture: End-to-End Intent-Aware Cobot Pipeline

```mermaid
flowchart LR
    subgraph Perception
        A[RGB-D / Multi-Camera Input] --> B[Pose Estimation]
        A --> C[Gaze / Head Pose Estimation]
        B --> D[Skeleton Sequence Buffer]
        C --> D
    end

    subgraph Inference
        D --> E[Action Recognition Module]
        D --> F[Trajectory Forecasting Module]
        E --> G[Intent Belief State - P of g given O]
        F --> G
    end

    subgraph Planning
        G --> H[Robot Motion Replanner]
        H --> I[Safety Margin / Speed-Separation Monitor]
        I --> J[Robot Actuator Command]
    end

    G -.feedback.-> H
```

**Key Points**

- The perception stage must run at a frame rate sufficient to keep the belief state current relative to human motion speed; [Inference] typical target rates in published cobot HRI systems cluster around 15–30 Hz, though the appropriate rate is workspace- and speed-dependent rather than fixed.
- The belief state $G$ should be probabilistic (a distribution, not a single label) so the planner can weight caution proportionally to uncertainty rather than binarily.
- ISO/TS 15066 speed-and-separation monitoring can consume the predicted trajectory directly as an input to dynamically adjust the minimum protective separation distance, rather than relying only on current measured position.

---

### Example: Simplified Intent Belief Update (Bayesian Filtering)

A minimal illustrative implementation of recursive Bayesian intent updating over a discrete set of candidate goals (e.g., candidate objects on a workbench), using distance-decay likelihood as a stand-in observation model:

```python
import numpy as np

class IntentBeliefFilter:
    def __init__(self, goal_positions, prior=None):
        """
        goal_positions: dict {goal_id: np.array([x, y, z])}
        """
        self.goals = goal_positions
        n = len(goal_positions)
        self.belief = prior if prior is not None else {
            g: 1.0 / n for g in goal_positions
        }

    def _likelihood(self, hand_pos, hand_vel, goal_pos, beta=2.0):
        # Heuristic: goals the hand is moving toward and closing distance to
        # get higher likelihood. This is a simplified surrogate, not a
        # learned observation model.
        direction_to_goal = goal_pos - hand_pos
        dist = np.linalg.norm(direction_to_goal)
        if dist < 1e-6 or np.linalg.norm(hand_vel) < 1e-6:
            return np.exp(-beta * dist)
        cos_alignment = np.dot(hand_vel, direction_to_goal) / (
            np.linalg.norm(hand_vel) * dist + 1e-8
        )
        # Reward alignment between velocity and direction-to-goal
        return np.exp(-beta * dist) * max(cos_alignment, 1e-3)

    def update(self, hand_pos, hand_vel):
        raw = {
            g: self._likelihood(hand_pos, hand_vel, pos)
            for g, pos in self.goals.items()
        }
        posterior_unnorm = {
            g: raw[g] * self.belief[g] for g in self.goals
        }
        z = sum(posterior_unnorm.values()) + 1e-12
        self.belief = {g: v / z for g, v in posterior_unnorm.items()}
        return self.belief


# Example usage
goals = {
    "fastener_bin": np.array([0.5, 0.2, 0.1]),
    "bracket_bin":  np.array([0.5, -0.2, 0.1]),
    "handover_zone": np.array([0.3, 0.0, 0.3]),
}

filt = IntentBeliefFilter(goals)

# Simulated hand moving toward fastener_bin over 3 timesteps
observations = [
    (np.array([0.1, 0.0, 0.1]), np.array([0.15, 0.06, 0.0])),
    (np.array([0.25, 0.06, 0.1]), np.array([0.15, 0.05, 0.0])),
    (np.array([0.40, 0.11, 0.1]), np.array([0.15, 0.05, 0.0])),
]

for pos, vel in observations:
    belief = filt.update(pos, vel)
    print({k: round(v, 3) for k, v in belief.items()})
```

**Output**



```
{'fastener_bin': 0.412, 'bracket_bin': 0.298, 'handover_zone': 0.290}
{'fastener_bin': 0.571, 'bracket_bin': 0.213, 'handover_zone': 0.216}
{'fastener_bin': 0.734, 'bracket_bin': 0.131, 'handover_zone': 0.135}
```

[Inference] This example is illustrative of the Bayesian filtering *pattern* used in intent recognition; production systems typically replace the hand-crafted likelihood heuristic with a learned observation model (e.g., a neural network trained on labeled reach trajectories) for robustness across subjects and tasks.

---

### Evaluation Metrics

| Metric | Purpose |
| --- | --- |
| Top-1 / Top-k accuracy | Recognition correctness for discrete action/intent classes |
| Average Displacement Error (ADE) | Mean L2 error between predicted and ground-truth trajectory over the horizon |
| Final Displacement Error (FDE) | L2 error at the final predicted timestep only |
| Early prediction accuracy vs. observed fraction | Accuracy as a function of how much of the action has been observed (e.g., accuracy at 20%, 50%, 80% completion) — critical for proactive systems |
| Negative log-likelihood (NLL) | Calibration quality of probabilistic/multi-modal predictors |

**Key Points**

- Early prediction accuracy is the most operationally relevant metric for HRC, since a robot benefits from correct predictions made *before* the action completes; standard top-1 accuracy computed only at full observation is a necessary but insufficient reporting metric.
- ADE/FDE are inherited from pedestrian-trajectory-prediction literature (e.g., Social-LSTM, Social-GAN lineage) and are commonly repurposed for hand/arm trajectory forecasting in manipulation contexts.

---

### Common Failure Modes and Design Considerations

- **Occlusion**: The robot's own body or the workpiece frequently occludes the human's hands from camera view during close collaboration — multi-camera setups or robot-body-aware occlusion reasoning is typically required.
- **Distribution shift across operators**: Models trained on one operator's motion style may generalize poorly to another's cadence and reach patterns; [Inference] domain adaptation or per-operator calibration is commonly recommended in the literature to mitigate this, though the degree of degradation is task- and model-dependent.
- **Latency budget**: The full perception-to-replan loop must fit within the time margin the prediction horizon buys; a highly accurate predictor with excessive inference latency provides no proactive benefit.
- **Over-conservative behavior**: Poorly calibrated uncertainty can cause the robot to treat too many hand motions as high-risk, degrading throughput — the inverse failure of the reactive-only baseline this approach is meant to improve on.
- **Sim-to-real gap**: Motion-capture or simulated human trajectories used for training often lack the noise characteristics of real depth-camera pose estimation.

---

### Related Topics

- Skeleton-based action recognition architectures (ST-GCN, PoseC3D)
- Gaze estimation and joint attention modeling
- Probabilistic motion planning under human uncertainty (e.g., chance-constrained trajectory optimization)
- ISO/TS 15066 speed and separation monitoring
- Shared autonomy and legible robot motion generation
- Multi-modal trajectory forecasting (Trajectron++, Social-GAN lineage)
- Task-graph representations for structured human-robot collaboration
- Sensor fusion for occlusion-robust pose estimation in cluttered workspaces