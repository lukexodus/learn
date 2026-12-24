## Supervised, Unsupervised, and Reinforcement Learning Basics


### Overview

Machine learning approaches applied to Industry 4.0 problems fall into three foundational paradigms, distinguished by the nature of the training signal available: supervised learning uses labeled outcome data, unsupervised learning finds structure in unlabeled data, and reinforcement learning learns through interaction with an environment via reward feedback. Industrial applications draw on all three, often in combination within a single digital twin or analytics pipeline.

```mermaid
flowchart TD
    A[Machine Learning Paradigms] --> B[Supervised
Labeled input-output pairs]
    A --> C[Unsupervised
Unlabeled data, find structure]
    A --> D[Reinforcement
Reward-driven interaction]
```

### Supervised Learning

**Key Points**

- Learns a mapping from input features to known output labels using a training dataset of input-output pairs
- Two primary task types: **classification** (discrete output categories, e.g., fault/no-fault) and **regression** (continuous output, e.g., remaining useful life)
- Requires historically labeled data — a significant practical constraint in industrial settings where failure events are often rare and labeling requires domain expert review
- Common algorithms: linear/logistic regression, decision trees, random forests, gradient boosting (XGBoost, LightGBM), support vector machines, neural networks

**Example**

Predicting bearing failure (classification) from vibration features:

```python
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split

# features: engineered from raw vibration signal (RMS, kurtosis, peak frequency)
X = features_df[['vib_rms', 'kurtosis', 'peak_freq', 'temp_avg']]
y = labels_df['failure_within_7_days']  # binary label

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2)

model = RandomForestClassifier(n_estimators=200, max_depth=8)
model.fit(X_train, y_train)

predictions = model.predict(X_test)
probabilities = model.predict_proba(X_test)[:, 1]
```

$$\hat{y} = f(x_1, x_2, \ldots, x_n) \quad \text{where } f \text{ is learned to minimize a loss function over labeled pairs } (x_i, y_i)$$

| Industrial Application | Task Type |
| --- | --- |
| Predictive maintenance (failure/no-failure) | Classification |
| Remaining useful life estimation | Regression |
| Product quality pass/fail from process parameters | Classification |
| Energy consumption forecasting | Regression |
| Defect classification from vision inspection images | Classification |

### Unsupervised Learning

**Key Points**

- Discovers structure, patterns, or groupings in data without predefined labels
- Common task types: **clustering** (grouping similar data points), **dimensionality reduction** (compressing feature space while preserving structure), and **anomaly detection** (identifying data points that deviate from learned normal patterns)
- Particularly valuable in industrial settings where labeled failure data is scarce, since anomaly detection can be trained purely on data representing normal operation
- Common algorithms: k-means clustering, hierarchical clustering, DBSCAN, principal component analysis (PCA), autoencoders, isolation forest

**Example**

Anomaly detection on multivariate sensor data using an isolation forest:

```python
from sklearn.ensemble import IsolationForest

# trained on data assumed to represent normal operating conditions
X_normal = features_df[['vibration_rms', 'temperature', 'current_draw']]

model = IsolationForest(contamination=0.02, n_estimators=100)
model.fit(X_normal)

# anomaly_score: -1 indicates anomaly, 1 indicates normal
anomaly_labels = model.predict(X_test)
```

```mermaid
flowchart LR
    A[Historical Sensor Data
Assumed Normal Operation] --> B[Train Unsupervised Model]
    B --> C[Learned Normal Pattern/Boundary]
    D[New Live Data Point] --> E{Deviates from
Learned Pattern?}
    C --> E
    E -->|Yes| F[Flag as Anomaly]
    E -->|No| G[Normal]
```

| Industrial Application | Task Type |
| --- | --- |
| Detecting novel failure modes with no historical labels | Anomaly detection |
| Grouping similar machine behavior profiles across a fleet | Clustering |
| Reducing high-dimensional sensor arrays for visualization | Dimensionality reduction (PCA) |
| Identifying operating regime shifts | Clustering / change-point detection |

Unsupervised anomaly detection trades off a key advantage against a key limitation: it requires no failure labels, but it identifies statistical deviation from normal, not confirmed root cause, so a flagged anomaly generally still requires diagnostic follow-up (often falling back to diagnostic analytics or domain-expert review) before being treated as a confirmed fault. [Inference: the appropriate contamination/sensitivity threshold is typically tuned per asset and use case rather than fixed universally.]

### Reinforcement Learning

**Key Points**

- An agent learns a policy for taking actions within an environment by receiving reward signals, aiming to maximize cumulative reward over time rather than minimizing prediction error against a fixed labeled dataset
- Core components: **state** (environment observation), **action** (agent's decision), **reward** (feedback signal), **policy** (the learned action-selection strategy)
- Distinct from supervised learning in that there is no fixed "correct answer" per input — the agent must explore the consequences of its actions, often through trial and error
- Common algorithms: Q-learning, Deep Q-Networks (DQN), policy gradient methods, Proximal Policy Optimization (PPO)

```mermaid
flowchart LR
    A[Agent] -->|Action| B[Environment
Process/Digital Twin]
    B -->|New State| A
    B -->|Reward Signal| A
```

**Example**

The RL objective is typically expressed as maximizing expected cumulative discounted reward:

$$J(\pi) = \mathbb{E}\left[\sum_{t=0}^{T} \gamma^t r_t\right]$$

where $\pi$ is the policy, $r_t$ is the reward at timestep $t$, and $\gamma \in [0,1]$ is the discount factor weighting future rewards.

| Industrial Application | Role of RL |
| --- | --- |
| Process parameter optimization (e.g., chemical reactor setpoints) | Agent learns setpoints maximizing yield/minimizing energy |
| Robotic arm trajectory optimization | Agent learns motion policy minimizing cycle time/collisions |
| Dynamic production scheduling | Agent learns sequencing policy minimizing makespan/downtime |
| HVAC/energy management in smart facilities | Agent learns control policy minimizing energy cost |

A defining practical constraint in industrial RL is that direct trial-and-error exploration on physical equipment is often unsafe or costly (an exploratory action could damage equipment or produce defective product), which is why digital twin simulations are frequently used as the training environment: the agent learns and explores within the simulated twin before a validated policy is deployed to the physical asset. [Inference: the degree to which a simulation-trained policy transfers safely to physical deployment — the "sim-to-real gap" — depends heavily on the twin's fidelity and is generally evaluated case by case rather than assumed.]

### Comparative Summary

| Dimension | Supervised | Unsupervised | Reinforcement |
| --- | --- | --- | --- |
| Training signal | Labeled input-output pairs | No labels, raw data structure | Reward from environment interaction |
| Goal | Predict a known target | Discover structure/patterns | Learn an action policy |
| Data requirement | Historical labeled examples | Historical unlabeled data | Interactive environment (real or simulated) |
| Typical industrial use | Predictive maintenance, quality classification | Anomaly detection, regime clustering | Process/control optimization |
| Key constraint | Label scarcity for rare failure events | Deviation ≠ confirmed root cause | Exploration risk/cost on physical systems |

### Relationship to the Digital Twin

Within a digital twin architecture, the three paradigms typically occupy distinct roles: supervised models are commonly embedded as predictive components consuming the twin's live state (e.g., predicting failure probability from current twin state), unsupervised models monitor the twin's state stream for deviation from learned normal behavior, and reinforcement learning uses the twin itself as a safe simulation environment for training control or scheduling policies before physical deployment. This layered use is a central reason digital twins are positioned as foundational infrastructure for industrial AI rather than a visualization layer alone.

### Common Pitfalls

- Applying supervised learning to problems with insufficient labeled failure examples, producing models that appear accurate on majority-class predictions but fail to generalize to rare events
- Treating unsupervised anomaly flags as confirmed diagnoses without subsequent root-cause validation
- Deploying an RL policy trained purely in simulation directly to physical equipment without validating the sim-to-real gap
- Selecting a paradigm based on tooling familiarity rather than the actual structure of the available data and problem (e.g., using classification for a problem that is fundamentally a control/sequential-decision problem better suited to RL)

**Related Topics**

- Feature engineering for industrial time-series ML models
- Isolation forest and autoencoder-based anomaly detection
- Sim-to-real transfer in reinforcement learning
- Digital twin simulation environments for RL training
- Class imbalance handling for rare-failure-event datasets
- Deep learning architectures for sequential sensor data (LSTM, TCN)