## Markov Chains and Hidden Markov Models


### Overview

A **Markov chain** is a stochastic process over a discrete set of states in which the next state depends only on the current state, not on the full history. A **Hidden Markov Model (HMM)** extends this by assuming the chain's state is not directly observable: only noisy, state-dependent observations are available, and the state must be inferred. In robotics and automation, Markov chains model discrete regime changes (operating modes, task phases, link availability, fault states), and HMMs supply the machinery for inferring those hidden discrete states from sensor data. Applications include topological localization, gesture and activity recognition, fault diagnosis, speech and intent recognition, behavior prediction for other agents, and mode estimation in hybrid systems.

**Key Points**

- The **Markov property** makes long histories unnecessary: $P(s_{t+1} \mid s_t, s_{t-1}, \dots, s_1) = P(s_{t+1} \mid s_t)$.
- An HMM is fully specified by three components: initial distribution $\pi$, transition matrix $A$, and emission (observation) model $B$.
- Three canonical problems: **evaluation** (Forward algorithm), **decoding** (Viterbi / smoothing), and **learning** (Baum–Welch, an instance of Expectation–Maximization).
- The discrete-state Bayes filter is exactly the HMM forward algorithm, and the Kalman filter is its linear-Gaussian continuous-state counterpart.
- Standard HMMs assume geometric state durations and first-order dependence. Both assumptions are frequently violated in real systems.

### Markov Chains

#### Definition

A discrete-time Markov chain over a finite state set $\mathcal{S} = \{1, \dots, N\}$ is defined by an initial distribution $\pi_i = P(s_1 = i)$ and a row-stochastic **transition matrix**:

$$A_{ij} = P(s_{t+1} = j \mid s_t = i), \qquad A_{ij} \ge 0, \quad \sum_{j} A_{ij} = 1$$

The state distribution (as a row vector $p_t$) evolves as:

$$p_{t+1} = p_t\,A, \qquad p_{t+k} = p_t\,A^{k}$$

The **Chapman–Kolmogorov equation** states that $k$-step transition probabilities are entries of $A^k$:

$$P(s_{t+m+n} = j \mid s_t = i) = \sum_{l} P(s_{t+m} = l \mid s_t = i)\,P(s_{t+m+n} = j \mid s_{t+m} = l)$$

**Example: Machine Health Chain**

A machine has states Healthy (H), Degraded (D), Failed (F):

$$A = \begin{bmatrix} 0.95 & 0.04 & 0.01 \\ 0.00 & 0.90 & 0.10 \\ 0.00 & 0.00 & 1.00 \end{bmatrix}$$

Failed is an **absorbing state** (once entered, never left). Starting from H, the probability of being in F after two steps is $0.95 \cdot 0.01 + 0.04 \cdot 0.10 + 0.01 \cdot 1.00 = 0.0235$.

#### State Classification

| Property | Definition |
| --- | --- |
| Accessible | State $j$ is reachable from $i$ with positive probability in some number of steps |
| Communicating class | Set of mutually accessible states |
| Irreducible | The whole chain is a single communicating class |
| Absorbing | $A_{ii} = 1$ |
| Recurrent | Return to the state is certain (probability 1) |
| Transient | Positive probability of never returning |
| Periodic | Returns only at multiples of some period $d > 1$ |
| Aperiodic | Period is 1 |
| Ergodic chain | Irreducible, aperiodic, and positive recurrent |

#### Stationary Distribution

A distribution $\pi^*$ is **stationary** if it satisfies:

$$\pi^{*} = \pi^{*} A, \qquad \sum_i \pi^{*}_i = 1$$

That is, $\pi^*$ is a left eigenvector of $A$ with eigenvalue 1. For a finite irreducible, aperiodic chain, the stationary distribution exists, is unique, and $p_t \to \pi^*$ regardless of the initial distribution. The convergence rate is governed by the second-largest eigenvalue modulus (the spectral gap).

**Detailed balance** (reversibility): $\pi^*_i A_{ij} = \pi^*_j A_{ji}$. It is a sufficient condition for stationarity and underlies Metropolis–Hastings MCMC.

#### Expected Absorption Time

For an absorbing chain, partition $A$ into transient block $Q$ and absorbing block $R$. The **fundamental matrix** is:

$$N = (I - Q)^{-1}$$

Entry $N_{ij}$ is the expected number of visits to transient state $j$ starting from $i$. The expected time to absorption from each transient state is $N\mathbf{1}$. This is used for mean-time-to-failure and task-completion-time analysis.

#### Continuous-Time Markov Chains (CTMC)

A CTMC replaces $A$ by a **generator (rate) matrix** $Q$ with non-negative off-diagonal rates and zero row sums:

$$P(t) = e^{Qt}, \qquad \frac{d}{dt}p(t) = p(t)\,Q$$

Holding times in each state are exponentially distributed. CTMCs model reliability (failure and repair rates), queueing in networked systems, and asynchronous event-driven behavior. To sample at period $\Delta t$, the equivalent discrete chain is $A = e^{Q\Delta t}$.

#### Markov Decision Processes (Relationship)

An MDP adds actions and rewards to a Markov chain: $P(s' \mid s, a)$. A **POMDP** adds hidden state with observations, making it the decision-theoretic extension of the HMM. Both are treated as separate topics, but the HMM is the inference component inside any POMDP.

#### Higher-Order Chains

A second-order chain conditions on the last two states. Any order-$k$ chain over $N$ states can be converted into a first-order chain over $N^k$ composite states, at the cost of exponential state-space growth.

### Hidden Markov Models

#### Model Definition

An HMM has hidden states $s_t \in \{1, \dots, N\}$ and observations $z_t$ (discrete symbols or continuous vectors), parameterized by $\lambda = (\pi, A, B)$:

| Component | Definition |
| --- | --- |
| Initial distribution $\pi$ | $\pi_i = P(s_1 = i)$ |
| Transition matrix $A$ | $A_{ij} = P(s_{t+1} = j \mid s_t = i)$ |
| Emission model $B$ | $b_j(z) = P(z_t = z \mid s_t = j)$ (pmf or density) |

The joint distribution factorizes under two conditional independence assumptions (Markov state, and observation depends only on current state):

$$P(s_{1:T}, z_{1:T}) = \pi_{s_1}\,b_{s_1}(z_1)\prod_{t=2}^{T} A_{s_{t-1}s_t}\,b_{s_t}(z_t)$$

```mermaid
flowchart LR
    S1["s_1"] --> S2["s_2"]
    S2 --> S3["s_3"]
    S3 --> S4["..."]
    S1 --> Z1["z_1"]
    S2 --> Z2["z_2"]
    S3 --> Z3["z_3"]
```

Common emission models:

| Emission type | Parameterization | Use case |
| --- | --- | --- |
| Categorical | Row of matrix $B$ | Discrete sensor symbols, door/wall detections |
| Gaussian | $\mathcal{N}(\mu_j, \Sigma_j)$ | Continuous features per state |
| Gaussian mixture (GMM-HMM) | Mixture per state | Multimodal features, speech, gesture |
| Poisson | Rate $\lambda_j$ | Event counts |
| Neural / discriminative | Network outputs scaled by state prior | Hybrid deep-learning HMMs |

#### The Three Fundamental Problems

1. **Evaluation**: compute $P(z_{1:T} \mid \lambda)$.
2. **Decoding**: find the most likely state sequence or the marginal state posteriors.
3. **Learning**: estimate $\lambda$ from observation sequences.

### Evaluation: The Forward Algorithm

Define the **forward variable**:

$$\alpha_t(j) = P(z_{1:t}, s_t = j \mid \lambda)$$

Recursion:

$$\alpha_1(j) = \pi_j\,b_j(z_1), \qquad \alpha_{t+1}(j) = b_j(z_{t+1})\sum_{i=1}^{N}\alpha_t(i)\,A_{ij}$$



$$P(z_{1:T} \mid \lambda) = \sum_{j=1}^{N}\alpha_T(j)$$

Complexity is $O(N^2 T)$, versus $O(N^T)$ for brute-force enumeration.

The **filtered posterior** is the normalized forward variable:

$$P(s_t = j \mid z_{1:t}) = \frac{\alpha_t(j)}{\sum_i \alpha_t(i)}$$

This is precisely the discrete **Bayes filter**: the sum over $i$ is the prediction step and multiplication by $b_j(z_{t+1})$ is the correction step.

**Numerical scaling**: raw $\alpha_t$ underflows for long sequences. Normalize at each step with scale factor $c_t = \sum_j \tilde\alpha_t(j)$, and compute $\log P(z_{1:T}) = \sum_t \log c_t$. Alternatively, work in log-space with the log-sum-exp trick.

**Example: Topological Localization**

A robot travels a corridor with 4 places (states). Each place has a categorical emission over $\{\text{door}, \text{wall}\}$. Starting from a uniform prior, each sensor reading multiplies the belief by the emission likelihood; each motion step propagates the belief with $A$ (which encodes the probability of advancing, staying, or slipping). After several observations of the pattern "door, wall, wall, door", the belief concentrates on the place consistent with that pattern.

### Decoding

#### Viterbi Algorithm (Most Likely Path)

Define:

$$\delta_t(j) = \max_{s_{1:t-1}} P(s_{1:t-1}, s_t = j, z_{1:t} \mid \lambda)$$



$$\delta_1(j) = \pi_j\,b_j(z_1), \qquad \delta_{t+1}(j) = b_j(z_{t+1})\max_i\left[\delta_t(i)\,A_{ij}\right]$$

Store back-pointers $\psi_{t+1}(j) = \arg\max_i \delta_t(i)A_{ij}$, then backtrack from $\hat{s}_T = \arg\max_j \delta_T(j)$. Complexity is $O(N^2 T)$. Implementations use log probabilities, replacing products with sums.

The Viterbi path is the **jointly** most likely sequence, which generally differs from the sequence of individually most likely states.

#### Forward–Backward (Smoothing)

Define the **backward variable**:

$$\beta_t(i) = P(z_{t+1:T} \mid s_t = i, \lambda), \qquad \beta_T(i) = 1$$



$$\beta_t(i) = \sum_{j=1}^{N} A_{ij}\,b_j(z_{t+1})\,\beta_{t+1}(j)$$

The **smoothed posterior** uses all data (past and future):

$$\gamma_t(i) = P(s_t = i \mid z_{1:T}) = \frac{\alpha_t(i)\,\beta_t(i)}{\sum_j \alpha_t(j)\,\beta_t(j)}$$

The **pairwise posterior** needed for learning:

$$\xi_t(i,j) = P(s_t = i, s_{t+1} = j \mid z_{1:T}) = \frac{\alpha_t(i)\,A_{ij}\,b_j(z_{t+1})\,\beta_{t+1}(j)}{P(z_{1:T} \mid \lambda)}$$

#### Inference Modes Summary

| Task | Conditioning | Algorithm | Real-time? |
| --- | --- | --- | --- |
| Filtering | $P(s_t \mid z_{1:t})$ | Forward | Yes |
| Prediction | $P(s_{t+k} \mid z_{1:t})$ | Forward + repeated multiplication by $A$ | Yes |
| Fixed-lag smoothing | $P(s_{t-L} \mid z_{1:t})$ | Forward–backward over a window | Delayed by $L$ |
| Smoothing | $P(s_t \mid z_{1:T})$ | Forward–backward | Offline |
| Decoding | $\arg\max_{s_{1:T}} P(s_{1:T} \mid z_{1:T})$ | Viterbi | Offline (or windowed) |

### Learning: Baum–Welch (EM)

When parameters are unknown, Baum–Welch performs Expectation–Maximization, iteratively maximizing the likelihood of the data.

**E-step**: run forward–backward to compute $\gamma_t(i)$ and $\xi_t(i,j)$.

**M-step** (re-estimation):

$$\hat{\pi}_i = \gamma_1(i)$$



$$\hat{A}_{ij} = \frac{\sum_{t=1}^{T-1}\xi_t(i,j)}{\sum_{t=1}^{T-1}\gamma_t(i)}$$

For categorical emissions:

$$\hat{b}_j(k) = \frac{\sum_{t:\,z_t = k}\gamma_t(j)}{\sum_{t=1}^{T}\gamma_t(j)}$$

For Gaussian emissions:

$$\hat{\mu}_j = \frac{\sum_t \gamma_t(j)\,z_t}{\sum_t \gamma_t(j)}, \qquad \hat{\Sigma}_j = \frac{\sum_t \gamma_t(j)(z_t - \hat\mu_j)(z_t - \hat\mu_j)^\top}{\sum_t \gamma_t(j)}$$

Each iteration is guaranteed not to decrease the data likelihood, but EM converges only to a **local** optimum. Results depend on initialization, so multiple random restarts, k-means initialization of emissions, or informed priors are standard. For multiple sequences, sufficient statistics are summed across sequences before the M-step.

```mermaid
flowchart TD
    A["Initialize lambda = (pi, A, B)"] --> B["E-step: forward-backward<br/>compute gamma, xi"]
    B --> C["M-step: re-estimate pi, A, B"]
    C --> D["Compute log-likelihood"]
    D --> E{"Improvement < tolerance<br/>or max iterations?"}
    E -->|"No"| B
    E -->|"Yes"| F["Trained HMM"]
```

**Model selection**: the number of hidden states $N$ is a hyperparameter. Common criteria are BIC and AIC, cross-validated held-out log-likelihood, or domain knowledge (e.g., known task phases). Penalized criteria are heuristics; behavior depends on data size.

### Implementation Examples

#### Forward Filter and Viterbi (NumPy)

```python
import numpy as np

def forward_filter(pi, A, B, obs):
    """Scaled forward algorithm. B[j, k] = P(z=k | s=j).
    Returns filtered beliefs (T x N) and log-likelihood."""
    T, N = len(obs), len(pi)
    alpha = np.zeros((T, N))
    loglik = 0.0

    a = pi * B[:, obs[0]]
    c = a.sum()
    alpha[0], loglik = a / c, np.log(c)

    for t in range(1, T):
        a = (alpha[t - 1] @ A) * B[:, obs[t]]   # predict, then correct
        c = a.sum()
        alpha[t] = a / c
        loglik += np.log(c)
    return alpha, loglik

def viterbi(pi, A, B, obs):
    T, N = len(obs), len(pi)
    logA, logB = np.log(A + 1e-300), np.log(B + 1e-300)
    delta = np.zeros((T, N))
    psi = np.zeros((T, N), dtype=int)

    delta[0] = np.log(pi + 1e-300) + logB[:, obs[0]]
    for t in range(1, T):
        scores = delta[t - 1][:, None] + logA          # (from i, to j)
        psi[t] = scores.argmax(axis=0)
        delta[t] = scores.max(axis=0) + logB[:, obs[t]]

    path = np.zeros(T, dtype=int)
    path[-1] = delta[-1].argmax()
    for t in range(T - 2, -1, -1):
        path[t] = psi[t + 1, path[t + 1]]
    return path

# Example: 3 hidden states, 2 observation symbols
pi = np.array([0.6, 0.3, 0.1])
A = np.array([[0.8, 0.15, 0.05],
              [0.1, 0.80, 0.10],
              [0.05, 0.15, 0.80]])
B = np.array([[0.9, 0.1],
              [0.5, 0.5],
              [0.1, 0.9]])
obs = [0, 0, 1, 1, 1, 0, 1]

beliefs, ll = forward_filter(pi, A, B, obs)
print("Filtered beliefs:\n", np.round(beliefs, 3))
print("Log-likelihood:", ll)
print("Viterbi path:", viterbi(pi, A, B, obs))
```

#### Baum–Welch Learning with `hmmlearn`

```python
import numpy as np
from hmmlearn import hmm

# X: concatenated feature sequences; lengths: length of each sequence
rng = np.random.default_rng(0)
X = np.vstack([rng.normal(0, 1, (100, 2)), rng.normal(4, 1, (100, 2))])
lengths = [200]

model = hmm.GaussianHMM(n_components=2, covariance_type="full",
                        n_iter=100, tol=1e-4, random_state=0)
model.fit(X, lengths)

print("Transition matrix:\n", model.transmat_)
print("Means:\n", model.means_)
print("Decoded states:", model.predict(X)[:20])       # Viterbi
print("Log-likelihood:", model.score(X))
```

The `hmmlearn` API and defaults can change between versions; verify against the installed version's documentation.

#### Mode Estimation for Fault Detection

```python
import numpy as np

# States: 0 = nominal, 1 = degraded, 2 = faulty
# Observations: discretized residual magnitude (0 = low, 1 = medium, 2 = high)
A = np.array([[0.995, 0.004, 0.001],
              [0.010, 0.980, 0.010],
              [0.000, 0.020, 0.980]])
B = np.array([[0.90, 0.09, 0.01],
              [0.30, 0.50, 0.20],
              [0.02, 0.18, 0.80]])

belief = np.array([1.0, 0.0, 0.0])

def step(belief, z):
    pred = belief @ A
    post = pred * B[:, z]
    return post / post.sum()

for z in [0, 0, 1, 1, 2, 2, 2]:
    belief = step(belief, z)
    if belief[2] > 0.5:
        print("Fault alarm: P(faulty) =", round(belief[2], 3))
        break
```

Alarm thresholds on the posterior should be chosen with the fault base rate in mind, since rare faults with imperfect sensors can cause many false alarms.

### Relationship to Other Estimators

| Model | Hidden state | Dynamics | Emission | Exact inference |
| --- | --- | --- | --- | --- |
| HMM | Discrete | Transition matrix | Arbitrary $b_j(z)$ | Forward–backward, Viterbi |
| Linear dynamical system (Kalman) | Continuous | Linear-Gaussian | Linear-Gaussian | Kalman filter, RTS smoother |
| Switching linear dynamical system | Discrete mode + continuous state | Mode-dependent linear | Linear-Gaussian | Intractable in general; approximated by IMM, GPB |
| Particle filter | Continuous or discrete | Arbitrary | Arbitrary | Approximate (sampling) |
| POMDP | Discrete (typically) | Action-conditioned transitions | Observation model | Belief-space planning |
| Hidden semi-Markov model (HSMM) | Discrete | Explicit duration distribution | Arbitrary | Modified forward–backward |

**Interacting Multiple Model (IMM)** estimation combines a Markov chain over motion modes (e.g., constant velocity, turning) with a bank of Kalman filters, mixing and re-weighting them using the HMM-style mode probabilities. It is a standard approach for maneuvering-target tracking.

### Architecture and Design Guidance

```mermaid
flowchart TD
    RAW["Sensor streams"] --> FE["Feature extraction / quantization"]
    FE --> LIK["Emission likelihood b_j(z)<br/>(categorical, GMM, or neural)"]
    LIK --> FWD["Online forward filter<br/>belief over discrete states"]
    TM["Transition model A<br/>(learned or engineered)"] --> FWD
    FWD --> DEC["Decision layer<br/>(mode switch, alarm, planner input)"]
    FWD --> HIST["Buffered history"]
    HIST --> SM["Fixed-lag smoother / Viterbi<br/>(delayed, higher accuracy)"]
    HIST --> TR["Offline Baum-Welch retraining"]
    TR --> TM
    TR --> LIK
```

- Separate the **emission model** (perception-dependent) from the **transition model** (structure-dependent) so each can be retrained or replaced independently.
- Encode known task structure in $A$ through sparsity, for example left-to-right (Bakis) topologies for sequential task phases, where transitions only move forward or self-loop.
- Publish the full belief vector, not just the arg-max state, so downstream logic can reason under ambiguity.
- Use hysteresis or minimum-dwell logic on top of the posterior to avoid mode chattering when two states have similar probability.
- Use fixed-lag smoothing when a small decision delay is acceptable and accuracy matters.

### Practical Considerations

**Model assumptions and their failures**

- **Geometric duration**: the self-transition probability $A_{ii}$ implies dwell times with a geometric distribution, whose mode is at one step. Real activities usually have peaked duration distributions. Hidden semi-Markov models or state-splitting address this.
- **Observation independence**: consecutive observations are assumed independent given the state. Sensor streams sampled at high rates are often strongly autocorrelated, which makes the filter overconfident; remedies include subsampling, augmenting observations with temporal features, or using autoregressive HMMs.
- **Stationarity**: fixed $A$ and $B$ do not adapt to changing environments. Input-output or time-varying HMMs condition transitions on control inputs or context.

**Learning issues**

- Baum–Welch is sensitive to initialization and can produce degenerate states (empty states, near-singular Gaussian covariances). Regularize covariances (add a diagonal floor), use several restarts, and inspect learned states for interpretability.
- Zero-valued transition or emission entries are absorbing under EM: once a probability reaches exactly 0, it remains 0. Smoothing with small pseudo-counts (a Dirichlet prior, giving MAP-style re-estimation) avoids this.
- Unsupervised HMM states have no guaranteed semantic meaning; label alignment with ground truth requires supervision or post-hoc mapping. Also, the labeling of states is arbitrary up to permutation (label switching).

**Scalability**

- Cost is $O(N^2 T)$ for dense $A$; sparse transition structures reduce this to roughly $O(ET)$ with $E$ nonzero transitions. Large $N$ (e.g., fine-grained topological maps) benefits from sparsity, beam pruning, and log-domain arithmetic. Actual runtime depends on implementation.

**Numerical care**

- Always use scaling or log-space. Guard against all-zero belief vectors (observation impossible under the model), which signals model mismatch or an outlier; handle by robustifying emissions (e.g., adding a small uniform floor or an explicit outlier component).

**Estimating transition probabilities without labels**

- When only labeled state logs are available (supervised case), $\hat{A}_{ij}$ is the normalized transition count, optionally with Laplace smoothing. This is a maximum-likelihood or MAP estimate and requires enough observations of rare transitions.

### Common Pitfalls

- **Confusing the Viterbi path with per-step marginals**: the jointly optimal sequence can contain transitions that have low individual-marginal support.
- **Applying the Markov assumption blindly**: if the true dynamics depend on longer history or on unmodeled continuous variables (velocity, battery level), the discrete state is not truly Markov and the model will misbehave.
- **Ignoring underflow** in long sequences.
- **Over-trusting learned states**: local optima and label switching can yield unstable or uninterpretable models.
- **Choosing $N$ too large**: extra states overfit and fit noise; too few states merge distinct behaviors.
- **Treating row and column conventions inconsistently**: some texts define $A$ as column-stochastic. Confirm the convention when combining code from multiple sources.
- **Forgetting the prior in rare-event detection**: with rare faults, posterior alarm probabilities depend heavily on $A$'s small entries, which are hard to estimate.
- **Assuming exact stationary behavior in finite time**: convergence to $\pi^*$ can be slow when the spectral gap is small (nearly decomposable chains).

### Conclusion

Markov chains give a compact model of discrete, memoryless dynamics, with well-developed tools for long-run behavior (stationary distributions), absorption and reliability analysis, and continuous-time generalization. Hidden Markov Models add partial observability, and the Forward, Viterbi, forward–backward, and Baum–Welch algorithms provide efficient, principled solutions to evaluation, decoding, smoothing, and learning in $O(N^2T)$ time. In systems architecture, an HMM naturally serves as a discrete mode or context estimator that feeds planners, controllers, and health monitors, and it links directly to the Bayes filter, the Kalman filter, IMM estimation, and POMDP planning. Practical success depends on validating the Markov and conditional-independence assumptions, careful numerical implementation, sound initialization for learning, and monitoring for model mismatch. Behavior of specific libraries and results varies with data and versions.

**Related Topics**

- Bayes Filter and Discrete Recursive Estimation
- Interacting Multiple Model (IMM) Filtering
- Partially Observable Markov Decision Processes (POMDPs)
- Markov Decision Processes and Dynamic Programming
- Hidden Semi-Markov Models and Duration Modeling
- Expectation–Maximization and Latent-Variable Models
- Conditional Random Fields and Structured Prediction
- Dynamic Bayesian Networks and Factor Graphs
- Markov Chain Monte Carlo Sampling
- Reliability Analysis and Mean Time to Failure