## Hidden Markov Models for State Estimation

### Overview

A Hidden Markov Model (HMM) is a statistical model for a system that evolves according to a Markov chain over an unobservable ("hidden") state, while producing observable outputs whose distribution depends on that hidden state. HMMs formalize the exact structural pattern underlying the Bayes filter: a latent state following the Markov property, paired with noisy observations. In robotics, HMMs are used for discrete-state estimation problems — gait phase detection, gesture/activity recognition, contact-state estimation in manipulation, and fault/mode detection — where the underlying state space is naturally discrete and categorical, as opposed to the continuous state spaces typically handled by Kalman or particle filters.

### Formal Definition

An HMM is specified by the tuple $(S, O, \pi, T, E)$:

| Component | Meaning |
| --- | --- |
| $S = \{s_1, \dots, s_N\}$ | Finite set of hidden states |
| $O = \{o_1, \dots, o_M\}$ | Finite set of possible observations (discrete HMM) |
| $\pi$ | Initial state distribution, $\pi_i = P(X_1 = s_i)$ |
| $T$ | Transition matrix, $T_{ij} = P(X_{t+1} = s_j \mid X_t = s_i)$ |
| $E$ | Emission (observation) matrix, $E_{i,k} = P(Z_t = o_k \mid X_t = s_i)$ |

The two governing conditional independence assumptions:

$$P(X_t \mid X_{1:t-1}, Z_{1:t-1}) = P(X_t \mid X_{t-1}) \quad \text{(Markov property)}$$



$$P(Z_t \mid X_{1:t}, Z_{1:t-1}) = P(Z_t \mid X_t) \quad \text{(observation independence)}$$

```mermaid
flowchart LR
    X1["Hidden X_1"] --> X2["Hidden X_2"]
    X2 --> X3["Hidden X_3"]
    X3 --> X4["Hidden X_4 ..."]
    X1 --> Z1["Observed Z_1"]
    X2 --> Z2["Observed Z_2"]
    X3 --> Z3["Observed Z_3"]
    X4 --> Z4["Observed Z_4 ..."]
```

**Key Points**

- The hidden state sequence $X_{1:T}$ is itself a Markov chain; the observations $Z_t$ are conditionally independent of everything else given the current hidden state $X_t$ — this is structurally identical to the motion model / measurement model pairing used in Kalman and particle filtering, differing mainly in that HMM states and observations are typically discrete rather than continuous
- Emission probabilities $E_{i,k}$ play the same role as the measurement likelihood $p(z_t \mid x_t)$ in continuous-state Bayesian filtering — both specify how likely a given observation is under each hypothesized state
- The discrete, categorical nature of HMM state and observation spaces makes exact inference computationally tractable via dynamic programming, in contrast to continuous nonlinear filtering where exact inference is generally intractable and requires approximation (EKF, UKF, particle filters)

### Three Canonical HMM Problems

| Problem | Question | Algorithm |
| --- | --- | --- |
| Evaluation | How likely is this observation sequence, given the model? | Forward algorithm |
| Decoding | What is the most likely hidden state sequence, given the observations? | Viterbi algorithm |
| Learning | What model parameters best explain the observed data? | Baum-Welch (EM) algorithm |

### The Forward Algorithm

Computes $\alpha_t(i) = P(Z_{1:t}, X_t = s_i)$ — the joint probability of the observed sequence up to time $t$ and being in state $s_i$ at time $t$ — via dynamic programming rather than brute-force summation over all possible state sequences (which grows as $N^T$, computationally infeasible even for modest $T$).

**Initialization:**

$$\alpha_1(i) = \pi_i \, E_{i, z_1}$$

**Recursion:**

$$\alpha_{t+1}(j) = \left[\sum_{i=1}^{N} \alpha_t(i) \, T_{ij}\right] E_{j, z_{t+1}}$$

**Termination:**

$$P(Z_{1:T}) = \sum_{i=1}^{N} \alpha_T(i)$$

```python
import numpy as np

def forward_algorithm(obs_seq, pi, T, E):
    N = len(pi)
    Tn = len(obs_seq)
    alpha = np.zeros((Tn, N))

    alpha[0] = pi * E[:, obs_seq[0]]
    for t in range(1, Tn):
        for j in range(N):
            alpha[t, j] = np.sum(alpha[t-1] * T[:, j]) * E[j, obs_seq[t]]

    return alpha, np.sum(alpha[-1])
```

The recursion's cost is $O(N^2 T)$ — quadratic in the number of states per timestep, linear in sequence length — versus $O(N^T)$ for brute-force enumeration, making the forward algorithm the practical foundation for any HMM-based evaluation.

### The Viterbi Algorithm

Finds the single most probable hidden state sequence $X_{1:T}^*$ given the observations — analogous to computing a MAP (maximum a posteriori) trajectory estimate rather than a full posterior over trajectories.

$$X_{1:T}^* = \arg\max_{X_{1:T}} P(X_{1:T} \mid Z_{1:T})$$

Defines $\delta_t(i) = \max_{X_{1:t-1}} P(X_{1:t-1}, X_t = s_i, Z_{1:t})$ — the probability of the best path ending in state $s_i$ at time $t$.

**Initialization:**

$$\delta_1(i) = \pi_i \, E_{i, z_1}, \qquad \psi_1(i) = 0$$

**Recursion:**

$$\delta_t(j) = \max_i \left[\delta_{t-1}(i)\, T_{ij}\right] E_{j, z_t}, \qquad \psi_t(j) = \arg\max_i \left[\delta_{t-1}(i)\, T_{ij}\right]$$

**Termination and backtracking:**

$$X_T^* = \arg\max_i \delta_T(i), \qquad X_t^* = \psi_{t+1}(X_{t+1}^*)$$

```python
def viterbi(obs_seq, pi, T, E):
    N = len(pi)
    Tn = len(obs_seq)
    delta = np.zeros((Tn, N))
    psi = np.zeros((Tn, N), dtype=int)

    delta[0] = pi * E[:, obs_seq[0]]
    for t in range(1, Tn):
        for j in range(N):
            trans_probs = delta[t-1] * T[:, j]
            psi[t, j] = np.argmax(trans_probs)
            delta[t, j] = np.max(trans_probs) * E[j, obs_seq[t]]

    path = np.zeros(Tn, dtype=int)
    path[-1] = np.argmax(delta[-1])
    for t in range(Tn - 2, -1, -1):
        path[t] = psi[t + 1, path[t + 1]]

    return path, np.max(delta[-1])
```

**Key Points**

- The critical distinction between the forward algorithm and Viterbi is **sum vs. max**: the forward algorithm sums over all paths reaching a state (needed for total sequence probability), while Viterbi takes the max over paths (needed for the single best path) — swapping sum for max is the only structural change between the two recursions
- Viterbi's backpointer array $\psi$ is what enables reconstructing the actual best-path sequence, not just its probability — without storing backpointers during the forward pass, only $\max_i \delta_T(i)$ (the best final-state probability) would be recoverable, not the full path

### Example: Gait Phase Estimation

A legged robot's gait cycle is a natural HMM application: hidden states {Stance, Swing} generate noisy observations (e.g., discretized foot-force-sensor readings) that only probabilistically indicate the true gait phase.

$$T = \begin{bmatrix} 0.9 & 0.1 \\ 0.15 & 0.85 \end{bmatrix} \quad \text{(rows: Stance, Swing)}$$



$$E = \begin{bmatrix} 0.8 & 0.2 \\ 0.1 & 0.9 \end{bmatrix} \quad \text{(columns: force-detected, no-force)}$$

Given a force-sensor observation sequence over several timesteps, Viterbi decoding recovers the most likely underlying stance/swing phase sequence even when individual force readings are occasionally misleading (e.g., a spurious "no-force" reading during a true stance phase due to sensor noise) — the HMM's transition structure (stance-to-stance and swing-to-swing being far more likely than switching every step) constrains the decoded sequence to be temporally coherent rather than following each noisy observation independently.

**Example**

For observation sequence [force-detected, force-detected, no-force, no-force, force-detected], Viterbi decoding on the model above would typically recover [Stance, Stance, Swing, Swing, Stance] rather than a sequence that flips phase at every single observation, because the transition probabilities strongly penalize rapid state-switching.

### The Baum-Welch (EM) Algorithm

When $T$ and $E$ are not known in advance and must be estimated from observed data, the Baum-Welch algorithm — a specific instance of the Expectation-Maximization (EM) framework — iteratively refines model parameters.

```mermaid
flowchart TD
    A[Initialize T, E, pi
    (random or informed guess)] --> B["E-step:
    run forward-backward algorithm
    to compute state occupancy
    and transition expectations"]
    B --> C["M-step:
    re-estimate T, E, pi
    from expected counts"]
    C --> D{Log-likelihood
    converged?}
    D -->|No| B
    D -->|Yes| E[Final model parameters]
```

- **E-step:** Uses both the forward algorithm and a corresponding backward algorithm ($\beta_t(i) = P(Z_{t+1:T} \mid X_t = s_i)$) to compute the expected number of transitions between each state pair and expected emission counts, given the current parameter estimates
- **M-step:** Re-estimates $T$, $E$, and $\pi$ as normalized expected counts, analogous to maximum-likelihood parameter estimation if the hidden states were fully observed

[Inference] Baum-Welch, like EM generally, converges only to a local optimum of the data likelihood and is sensitive to parameter initialization; in practice, running the algorithm from multiple random initializations and selecting the highest-likelihood result is a common mitigation, though this does not guarantee finding the global optimum.

### HMMs vs. Continuous-State Bayesian Filters

| Aspect | HMM | Kalman Filter | Particle Filter |
| --- | --- | --- | --- |
| State space | Discrete | Continuous, Gaussian | Continuous, arbitrary |
| Exact inference | Yes (forward/Viterbi) | Yes, if linear-Gaussian | No (approximate via sampling) |
| Belief representation | Full discrete distribution over states | Mean + covariance | Weighted particle set |
| Typical robotics use | Mode/phase/gesture classification | Continuous pose/velocity tracking | Multi-modal localization, SLAM |

**Key Points**

- HMMs and Kalman filters both admit *exact* Bayesian inference, but for structurally different reasons: HMMs because the state space is small and discrete (making exhaustive dynamic programming feasible), Kalman filters because Gaussian distributions are closed under the linear operations involved
- A discretized version of a continuous filtering problem can in principle be cast as an HMM (binning continuous state into discrete cells), but this approach scales poorly as state dimensionality grows, since the number of discrete cells grows exponentially with dimension — this is why HMMs are typically reserved for problems with a naturally small, discrete state space rather than used as a general substitute for continuous filtering

### Common Pitfalls

- **Numerical underflow in the forward/Viterbi recursions:** repeated multiplication of probabilities less than 1 over long sequences causes floating-point underflow; log-space implementations (summing log-probabilities, using log-sum-exp for the forward algorithm's summation step) are standard practice for sequences of nontrivial length
- **Conflating the forward algorithm's output with Viterbi's:** the forward algorithm's $\sum_i \alpha_T(i)$ gives the total probability of the observation sequence marginalized over all state paths, while Viterbi's $\max_i \delta_T(i)$ gives the probability of only the single best path — these are different quantities and not interchangeable
- **Assuming Baum-Welch finds the true underlying model:** since EM only guarantees convergence to a local likelihood optimum, an HMM trained via Baum-Welch may settle on a plausible-looking but structurally incorrect model, particularly with poor initialization or insufficient training data
- **Using an HMM where continuous filtering is more appropriate:** discretizing an inherently continuous state (e.g., precise robot pose) into an HMM's discrete state space sacrifices resolution and can introduce quantization artifacts that a continuous filter would not exhibit

**Related Topics**

- Forward-backward algorithm and smoothing (as distinct from pure filtering)
- Continuous-state Bayesian filtering: Kalman filters, particle filters
- Expectation-Maximization for parameter learning in probabilistic models
- Semi-Markov and hierarchical HMM extensions for activity/gesture recognition
- Contact-state and mode estimation in robotic manipulation