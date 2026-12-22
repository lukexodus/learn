## Neural Network Based Control


### Introduction and Scope

Neural network (NN) based control uses parametric function approximators, such as multilayer perceptrons (MLPs), recurrent networks, and radial basis function (RBF) networks, to model a plant, represent a controller, or augment a classical controller. In Cyber-Physical Systems (CPS) and Industry 4.0 settings, the motivation is that many industrial plants (chemical reactors, robotic manipulators, HVAC systems, additive manufacturing processes, power converters) are nonlinear, time-varying, partially unknown, or too complex to model from first principles. Meanwhile, abundant sensor data from historians, edge gateways, and digital twins is available for training.

The theoretical basis is the **universal approximation theorem**: a feedforward network with one hidden layer and a non-polynomial activation can approximate any continuous function on a compact set to arbitrary accuracy. This is an existence result. It says nothing about trainability, data requirements, extrapolation outside the training region, or closed-loop stability, and these are the main engineering challenges in this topic.

**Key Points**

- A neural network can play four roles in a control loop: **plant model**, **controller**, **adaptive compensator**, or **certificate/safety function**.
- Classical control (PID, MPC, adaptive control) supplies the structure and guarantees. The network supplies flexible approximation.
- Learned components must be treated as untrusted until verified, monitored, or wrapped in a safety mechanism.
- Deployment must respect real-time determinism, bounded worst-case execution time, and functional safety constraints.

### Problem Formulation

A discrete-time nonlinear plant with process noise $w_k$ and measurement noise $v_k$ is written as:

$$x_{k+1} = f(x_k, u_k) + w_k, \qquad y_k = h(x_k) + v_k$$

where $x_k$ is the state, $u_k$ the control input, and $y_k$ the measured output. Given a reference $r_k$, a typical finite-horizon control objective is:

$$J = \sum_{k=0}^{N-1} \ell(x_k, u_k, r_k) + \ell_f(x_N), \qquad u_{\min} \le u_k \le u_{\max}$$

A common stage cost is quadratic:

$$\ell(x_k,u_k,r_k) = \lVert y_k - r_k \rVert_Q^2 + \lVert u_k \rVert_R^2 + \lVert u_k - u_{k-1} \rVert_S^2$$

The plant functions $f$ and $h$ are unknown or only partially known. A neural network supplies $f_\theta$ (a learned model), $\pi_\phi$ (a learned policy $u_k = \pi_\phi(x_k, r_k)$), or a learned correction to a known controller.

### Taxonomy of Neural Network Roles

```mermaid
flowchart TD
    A["Neural Network Based Control"] --> B["Learn the model"]
    A --> C["Learn the controller"]
    A --> D["Augment a classical controller"]
    A --> E["Learn certificates"]
    B --> B1["NARX, state-space, Neural ODE"]
    B1 --> B2["Neural MPC"]
    B1 --> B3["Internal Model Control"]
    C --> C1["Direct inverse or feedforward"]
    C --> C2["Reinforcement learning policy"]
    C --> C3["Imitation of MPC"]
    D --> D1["Adaptive NN compensation"]
    D --> D2["Residual RL on PID"]
    D --> D3["NN gain scheduling"]
    E --> E1["Neural Lyapunov function"]
    E --> E2["Neural control barrier function"]
```

| Role | Typical Scheme | Strength | Main Risk |
| --- | --- | --- | --- |
| Plant model | NARX/state-space model inside MPC or IMC | Interpretable use of model, handles constraints | Model mismatch, error accumulation over horizon |
| Direct controller | Inverse model, imitation of MPC, RL policy | Very fast inference | No inherent guarantees, distribution shift |
| Adaptive compensator | NN-MRAC | Online adaptation with Lyapunov-based bounds | Requires structure (matched uncertainty) |
| Residual/hybrid | PID + NN feedforward or residual | Keeps proven baseline, easy to fall back | Interaction between loops |
| Certificate | Neural Lyapunov or barrier function | Formal safety/stability arguments | Verification cost, scalability |

### Network Architectures for Control

| Architecture | Description | Best Used For |
| --- | --- | --- |
| MLP | Stacked dense layers with nonlinear activations | Static maps: inverse models, policies, approximate MPC |
| NARX (MLP with tapped delay line) | MLP fed with past inputs and outputs | Input-output system identification |
| RNN / LSTM / GRU | Recurrent state captures hidden dynamics | Partially observed plants, long memory, actuator delays |
| 1D-CNN / TCN | Convolution over time windows | Sensor-window feature extraction, fault-aware control |
| RBF network | Localized Gaussian basis functions with linear output weights | Adaptive control (linear-in-parameter, convenient for Lyapunov proofs) |
| Neural ODE | $\dot{x} = f_\theta(x,u)$ integrated by an ODE solver | Continuous-time identification, irregular sampling |
| Physics-informed / grey-box | First-principles model plus NN residual | Data-efficient identification with physical consistency |
| Ensembles / Bayesian NN | Multiple models for uncertainty | Uncertainty-aware MPC, safe exploration |

Design guidance:

- Use smooth activations ($\tanh$, softplus, GELU) when gradients through the model are needed for MPC. ReLU networks give piecewise-affine models that suit mixed-integer verification.
- Bound the output layer with scaled $\tanh$ to satisfy actuator limits by construction.
- Keep networks small (for example 2 to 3 hidden layers of 16 to 128 units) when targeting PLCs or microcontrollers. The multiply-accumulate (MAC) count of an MLP is $\sum_{l} n_l \, n_{l+1}$ and determines inference time.

### Neural System Identification

#### NARX Model

A Nonlinear AutoRegressive with eXogenous input (NARX) model predicts the next output from lagged outputs and inputs:

$$\hat{y}_{k+1} = F_\theta\big(y_k, \dots, y_{k-n_y+1},\; u_k, \dots, u_{k-n_u+1}\big)$$

#### State-Space and Neural ODE Models

$$\hat{x}_{k+1} = f_\theta(\hat{x}_k, u_k), \qquad \hat{y}_k = h_\theta(\hat{x}_k)$$

For a continuous-time Neural ODE, the discrete model is obtained by numerical integration, for example with RK4:

$$\hat{x}_{k+1} = \hat{x}_k + \int_{t_k}^{t_{k+1}} f_\theta(\hat{x}(\tau), u_k)\, d\tau$$

#### Grey-Box (Physics Plus Residual)

$$\hat{x}_{k+1} = f_{\text{phys}}(x_k, u_k; p) + f_\theta(x_k, u_k)$$

The physical part carries known structure (conservation laws, rigid-body dynamics), and the network learns unmodeled effects such as friction, hysteresis, and fouling.

#### Loss Functions

One-step prediction loss:

$$\mathcal{L}_1(\theta) = \frac{1}{N}\sum_{k=1}^{N} \lVert y_{k+1} - \hat{y}_{k+1} \rVert^2$$

Multi-step (free-run/rollout) loss with horizon $H$, where the model is fed its own predictions:

$$\mathcal{L}_H(\theta) = \frac{1}{N}\sum_{k}\sum_{j=1}^{H} \lVert y_{k+j} - \hat{y}_{k+j|k} \rVert^2$$

Models trained only on $\mathcal{L}_1$ often look accurate yet drift badly when used for multi-step prediction in MPC. Including $\mathcal{L}_H$ (or validating on rollouts) is strongly recommended.

#### Data Collection Guidelines

- Use persistently exciting inputs: PRBS, multisine, chirp, or random-hold steps that cover the full operating envelope and the full amplitude and frequency range of expected inputs.
- Include closed-loop operating data, but beware of bias: feedback correlates input with noise.
- Normalize inputs and outputs (z-score or min-max) and store the scaler with the model.
- Split train/validation/test by **time blocks** (not random samples) to avoid leakage.
- Prefer well-conditioned features such as (state, increment) over (state, next state), because the latter are strongly correlated and obscure the small differences that matter.

### Direct Neural Control Schemes

#### Direct Inverse Control

Train an inverse model $\hat{u}_k = g_\phi(y_k, y_{k+1}, \dots)$ so that applying $u_k$ yields the desired next output. At run time, the desired next output replaces $y_{k+1}$:

$$u_k = g_\phi\big(y_k,\; y^{\text{des}}_{k+1}\big)$$

Limitations: the inverse may not exist or be unique (non-minimum-phase plants, saturation, many-to-one maps), is sensitive to noise, and has no inherent feedback, so it is normally combined with a feedback term.

#### Feedforward Plus Feedback (Hybrid)

A widely used industrial structure is:

$$u_k = \underbrace{g_\phi(\cdot)}_{\text{NN feedforward}} + \underbrace{K_P e_k + K_I \sum e_k \Delta t}_{\text{PI feedback trim}}$$

The network linearizes or compensates the known nonlinear behavior. The feedback term handles residual error, drift, and disturbances. If the network misbehaves, the PI term still stabilizes the loop in many cases, though this depends on plant and gains and is not guaranteed.

#### Feedback-Error Learning

The output of the feedback controller is used as the training signal for the network. Over time the network takes over the compensation and the feedback signal shrinks:

$$\Delta\phi \propto -\eta\, \left(\frac{\partial u_{\text{NN}}}{\partial \phi}\right)^{\!\top} u_{\text{fb}}$$

#### Internal Model Control (IMC)

In IMC, the plant model $\hat{G}$ runs in parallel with the plant. The model-plant mismatch $d = y - \hat{y}$ is fed back and subtracted from the reference, and the controller is the (filtered) model inverse:

$$u = \hat{G}^{-1} \, F \,\big(r - (y - \hat{y})\big)$$

where $F$ is a low-pass robustness filter. With a neural plant model and a neural inverse, this provides nonlinear IMC.

#### Closed-Loop Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, Helvetica, sans-serif">
<text x="380" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="#222">NN Feedforward plus PI Feedback Control Loop (svg_diagram)</text>
<rect x="190" y="34" width="170" height="38" rx="6" fill="#fff8e1" stroke="#b58900" stroke-dasharray="5,3" />
<text x="275" y="50" text-anchor="middle" font-size="11" fill="#222">Offline training</text>
<text x="275" y="64" text-anchor="middle" font-size="11" fill="#222">(twin / historian data)</text>
<line x1="275" y1="72" x2="275" y2="92" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arr)" />
<rect x="190" y="92" width="170" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="275" y="113" text-anchor="middle" font-size="12" fill="#222">Inverse NN Model</text>
<text x="275" y="129" text-anchor="middle" font-size="11" fill="#222">u_ff = g(y, delta)</text>
<rect x="20" y="150" width="110" height="50" rx="6" fill="#eeeeee" stroke="#555" />
<text x="75" y="171" text-anchor="middle" font-size="12" fill="#222">Reference</text>
<text x="75" y="187" text-anchor="middle" font-size="12" fill="#222">Generator</text>
<line x1="130" y1="175" x2="150" y2="175" stroke="#333" stroke-width="1.5" />
<circle cx="150" cy="175" r="3" fill="#333" />
<text x="136" y="168" font-size="11" fill="#222">r</text>
<polyline points="150,175 150,117 190,117" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="150" y1="175" x2="150" y2="243" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="150" cy="255" r="12" fill="#fff" stroke="#333" />
<text x="156" y="238" font-size="11" fill="#222">+</text>
<text x="156" y="285" font-size="11" fill="#222">-</text>
<line x1="162" y1="255" x2="190" y2="255" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="168" y="248" font-size="11" fill="#222">e</text>
<rect x="190" y="230" width="170" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="275" y="260" text-anchor="middle" font-size="12" fill="#222">PI Feedback Controller</text>
<polyline points="360,117 430,117 430,161" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<polyline points="360,255 430,255 430,189" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="430" cy="175" r="14" fill="#fff" stroke="#333" />
<text x="425" y="180" font-size="14" fill="#222">+</text>
<text x="440" y="159" font-size="11" fill="#222">+</text>
<text x="440" y="199" font-size="11" fill="#222">+</text>
<line x1="444" y1="175" x2="490" y2="175" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="458" y="168" font-size="11" fill="#222">u</text>
<rect x="490" y="150" width="120" height="50" rx="6" fill="#fce4ec" stroke="#ad1457" />
<text x="550" y="171" text-anchor="middle" font-size="12" fill="#222">Actuator + Plant</text>
<text x="550" y="187" text-anchor="middle" font-size="11" fill="#222">(saturation limits)</text>
<line x1="610" y1="175" x2="740" y2="175" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="670" cy="175" r="3" fill="#333" />
<text x="700" y="168" font-size="11" fill="#222">y</text>
<polyline points="670,175 670,310 150,310 150,267" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="400" y="326" text-anchor="middle" font-size="11" fill="#222">measured output feedback</text>
<polyline points="670,175 670,110 360,110" fill="none" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />
</svg>

### Neural Adaptive Control

Neural adaptive control adjusts network weights online using a Lyapunov-derived update law so that tracking errors remain bounded despite unknown nonlinearities.

Consider a plant with **matched uncertainty** (the unknown term enters through the same channel as the input):

$$\dot{x} = A x + B\big(u + \Delta(x)\big)$$

The uncertainty is approximated on a compact set by a single-hidden-layer or RBF network with fixed basis functions $\phi(x)$:

$$\Delta(x) = W^\top \phi(x) + \epsilon(x), \qquad \hat{\Delta}(x) = \hat{W}^\top \phi(x)$$

Let the reference model be $\dot{x}_m = A_m x_m + B_m r$, and let the control law be:

$$u = K_x^\top x + K_r r - \hat{W}^\top \phi(x), \qquad A + B K_x^\top = A_m$$

With tracking error $e = x - x_m$ and weight error $\tilde{W} = \hat{W} - W$, the error dynamics are:

$$\dot{e} = A_m e - B \tilde{W}^\top \phi(x) + B\epsilon(x)$$

Choose $P = P^\top \succ 0$ solving $A_m^\top P + P A_m = -Q$ with $Q \succ 0$, and the adaptation law with sigma-modification (a leakage term for robustness):

$$\dot{\hat{W}} = \Gamma\, \phi(x)\, e^\top P B - \sigma \Gamma \hat{W}$$

With $V = e^\top P e + \operatorname{tr}\!\big(\tilde{W}^\top \Gamma^{-1} \tilde{W}\big)$, the first term of the adaptation law cancels the cross term in $\dot{V}$. The remaining terms yield **uniform ultimate boundedness** of $e$ and $\tilde{W}$, with a bound that depends on the approximation error $\epsilon$ and the leakage $\sigma$.

**Key Points**

- Bounded tracking is achieved without persistent excitation. Parameter convergence to the true weights does require persistent excitation.
- Larger adaptation gain $\Gamma$ gives faster adaptation but can excite unmodeled dynamics and amplify noise.
- Projection operators or dead-zones are common practical alternatives to sigma-modification.
- Deep variants adapt only the last layer online while the inner layers are pre-trained offline. This preserves a linear-in-parameter structure for the update law. Applicability depends on plant class and is an active research area [Inference].

### Neural Network Model Predictive Control

Model Predictive Control (MPC) repeatedly solves a finite-horizon optimal control problem and applies the first control action. With a neural plant model it becomes:

$$\min_{u_{0:N-1}} \sum_{k=0}^{N-1} \Big( \lVert \hat{x}_k - r_k \rVert_Q^2 + \lVert u_k \rVert_R^2 + \lVert u_k - u_{k-1} \rVert_S^2 \Big) + \ell_f(\hat{x}_N)$$



$$\text{s.t.}\quad \hat{x}_{k+1} = f_\theta(\hat{x}_k, u_k),\quad u_{\min} \le u_k \le u_{\max},\quad g(\hat{x}_k) \le 0$$

#### Solution Strategies

| Strategy | Idea | Notes |
| --- | --- | --- |
| Gradient-based | Backpropagate through the unrolled model to get $\partial J/\partial u$ | Simple with autodiff, handles box constraints via projection |
| SQP/NLP with autodiff | Embed the NN in a nonlinear program (for example CasADi, including bridges that embed PyTorch models such as L4CasADi) | Check current library versions and supported layer types |
| Successive linearization | Linearize $f_\theta$ at the current trajectory, then solve a QP | Fast and deterministic, accuracy depends on nonlinearity |
| Sampling-based (MPPI, CEM) | Sample input sequences, roll out in parallel, weight by cost | Gradient-free, GPU-friendly, handles non-smooth costs |
| Ensemble MPC | Roll out several models, penalize disagreement | Reduces exploitation of model errors |

#### Approximate (Explicit) MPC by Imitation

Online optimization may be too slow for fast loops. A policy network $\pi_\phi(x, r)$ can be trained to imitate MPC:

1. Sample states $x_i$ and references $r_i$ across the operating envelope.
2. Solve the MPC problem offline to obtain optimal inputs $u_i^\star$.
3. Fit $\pi_\phi$ by minimizing $\sum_i \lVert \pi_\phi(x_i, r_i) - u_i^\star \rVert^2$.
4. Run the policy in closed loop, find states where it drifts, label them with MPC, and retrain (DAgger-style data aggregation) to reduce distribution shift.
5. Enforce input constraints through the output layer (scaled $\tanh$) and state constraints through a safety filter, since the network itself does not guarantee constraint satisfaction.

### Reinforcement Learning Control

Reinforcement learning (RL) frames control as a Markov Decision Process $(\mathcal{S}, \mathcal{A}, P, r, \gamma)$ and learns a policy that maximizes expected discounted return:

$$J(\pi) = \mathbb{E}_{\pi}\Big[\sum_{t=0}^{\infty} \gamma^t\, r(s_t, a_t)\Big]$$

The policy gradient for a stochastic policy is:

$$\nabla_\theta J = \mathbb{E}\big[\nabla_\theta \log \pi_\theta(a \mid s)\, A^{\pi}(s,a)\big]$$

and for a deterministic policy $\mu_\theta$ (as in DDPG/TD3):

$$\nabla_\theta J = \mathbb{E}\big[\nabla_a Q(s,a)\big|_{a=\mu_\theta(s)}\, \nabla_\theta \mu_\theta(s)\big]$$

| Algorithm | Type | Typical Use |
| --- | --- | --- |
| PPO | On-policy, stochastic | Stable general-purpose baseline, simulation-heavy training |
| SAC | Off-policy, maximum-entropy | Sample-efficient continuous control |
| TD3 / DDPG | Off-policy, deterministic | Continuous control, sensitive to tuning |
| Model-based RL (for example ensemble models plus MPC) | Model-based | Data-limited physical systems |

#### Reward Design for Control

A control-oriented reward mirrors the quadratic cost, plus penalties for constraint violation:

$$r_t = -\big(e_t^\top Q e_t + u_t^\top R u_t + \Delta u_t^\top S\, \Delta u_t\big) - \lambda\, \mathbb{1}[\text{constraint violated}]$$

#### Practical Considerations for Industrial CPS

- **Sim-to-real gap:** train in a digital twin with domain randomization (randomize masses, delays, friction, sensor noise) so the policy tolerates plant variation.
- **Residual RL:** learn a correction added to a tuned PID or MPC, which limits the authority of the learned part and keeps a safe baseline.
- **Safe RL:** constrained MDPs with Lagrangian methods, shielding, or a safety filter in front of the actuator.
- **Partial observability:** use frame stacking or recurrent policies to account for sensor delays.
- **Action smoothness:** penalize $\Delta u$ or filter the output to avoid actuator wear.

**Example**

```python
import gymnasium as gym
from stable_baselines3 import SAC

env = gym.make("Pendulum-v1")
model = SAC("MlpPolicy", env, verbose=0)
model.learn(total_timesteps=20_000)

obs, _ = env.reset(seed=0)
for _ in range(200):
    action, _ = model.predict(obs, deterministic=True)
    obs, reward, terminated, truncated, _ = env.step(action)
    if terminated or truncated:
        obs, _ = env.reset()
```

API details and defaults vary across library versions, so check the installed versions of Gymnasium and Stable-Baselines3. The sample budget needed for good performance varies by environment and seed.

### Stability, Safety, and Verification

A learned controller has no stability guarantee by default. Several complementary approaches exist.

#### Lyapunov-Based Certificates

A closed-loop system $x_{k+1} = f(x_k, \pi(x_k))$ with equilibrium at the origin is asymptotically stable if there is a function $V$ with $V(0) = 0$, $V(x) > 0$ for $x \neq 0$, and:

$$V\big(f(x,\pi(x))\big) - V(x) < 0 \quad \forall x \neq 0$$

A **neural Lyapunov function** $V_\psi$ can be trained jointly with the policy by minimizing a violation loss:

$$\mathcal{L}(\psi, \phi) = \mathbb{E}_{x}\Big[\max\big(0,\; V_\psi(f(x,\pi_\phi(x))) - V_\psi(x) + \alpha\, V_\psi(x)\big)\Big]$$

Sampling-based training does not prove the condition everywhere, so a formal verifier (SMT solver such as dReal, or branch-and-bound/bound-propagation tools) must check the inequality over the region of interest, with counterexamples fed back into training.

#### Control Barrier Function Safety Filters

For a safe set $\mathcal{C} = \{x : h(x) \ge 0\}$ and control-affine dynamics $\dot{x} = f(x) + g(x)u$, a safety filter minimally modifies the network output so that the barrier condition holds:

$$u_{\text{safe}} = \arg\min_{u} \lVert u - u_{\text{NN}} \rVert^2 \quad \text{s.t.}\quad L_f h(x) + L_g h(x)\, u + \alpha\big(h(x)\big) \ge 0$$

This is a quadratic program that can be solved in microseconds to milliseconds for small input dimensions. It is only as good as the model used to compute $L_f h$ and $L_g h$.

#### Lipschitz and Robustness Control

For a feedforward network with 1-Lipschitz activations, a (loose) global Lipschitz bound is the product of spectral norms:

$$\lVert \pi(x_1) - \pi(x_2) \rVert \le \Big(\prod_{l=1}^{L} \lVert W_l \rVert_2\Big) \lVert x_1 - x_2 \rVert$$

Spectral normalization or weight constraints keep this bound small, limiting sensitivity to noise and adversarial perturbations.

#### Formal Verification Tools

Tools such as Marabou (SMT-based), auto_LiRPA and alpha-beta-CROWN (bound propagation), and NNV (reachability) analyze small to medium networks. Scalability depends on network size and activation type, so verified guarantees typically apply to compact controllers.

#### Runtime Assurance (Simplex Architecture)

A runtime monitor watches the state and the NN action. If the system leaves a verified safe envelope, or if the input is out of the training distribution, control switches to a simple, verified baseline controller:

```mermaid
flowchart LR
    S["Sensors"] --> M["Runtime Monitor"]
    S --> N["NN Controller"]
    S --> B["Verified Baseline Controller"]
    N --> D["Decision Module"]
    B --> D
    M --> D
    D --> A["Actuators"]
```

### Cybersecurity and Robustness in CPS

- **Adversarial perturbation:** small bounded sensor changes $\lVert \delta \rVert_\infty \le \varepsilon$ can change network outputs. Mitigate with input validation, redundancy across sensors, adversarial training, and Lipschitz regularization.
- **Data poisoning:** corrupted historian or fleet data can bias training. Use data provenance, anomaly filtering, and signed datasets.
- **Model tampering/theft:** sign and hash model artifacts, and use secure boot and access control on edge devices.
- **Sensor spoofing and delay attacks:** combine NN control with residual-based attack detectors that compare measured and model-predicted outputs.

### Industry 4.0 Deployment Architecture

A typical lifecycle trains in the cloud or a digital twin and executes at the edge:

```mermaid
flowchart LR
    H["Plant data and historian"] --> T["Training in digital twin or cloud"]
    T --> V["Validation and verification"]
    V --> E["Export to ONNX"]
    E --> R["Edge runtime or PLC"]
    R --> P["Physical process"]
    P --> H
    R --> W["Monitoring and drift detection"]
    W --> T
```

**Layered placement**

| Layer | Typical Latency Budget | Role of the NN |
| --- | --- | --- |
| Field/drive level | Microseconds to a few ms | Usually classical loops, tiny quantized networks only |
| PLC/edge controller | 1 to 100 ms | Feedforward, approximate MPC policy, soft sensors |
| Edge gateway/IPC | 10 ms to seconds | NN-MPC, RL policies, supervisory setpoint optimization |
| Cloud/digital twin | Seconds and above | Training, fleet learning, model updates |

Latency figures are order-of-magnitude guidance and depend on hardware and network configuration.

**Practical patterns**

- **Supervisory use:** let the network output *setpoints or gains* for lower-level PID loops rather than raw actuator commands. The fast safety-critical loop remains deterministic.
- **Interfaces:** exchange data via OPC UA, MQTT, or fieldbus-to-edge gateways. Version and sign models.
- **Runtimes:** ONNX Runtime, TensorRT, TFLite/LiteRT Micro, or generated C code. Quantization (int8) and pruning reduce compute and memory, but re-validate closed-loop performance after quantization.
- **Determinism:** use fixed network sizes and fixed-bound loops so worst-case execution time (WCET) can be bounded. Avoid dynamic memory allocation in the control path.
- **Standards:** functional safety standards such as IEC 61508 were written before widespread ML use and do not directly prescribe how to certify NN components. Safety cases typically rely on bounding the NN with verified monitors or filters [Inference].
- **Lifecycle (MLOps):** monitor input distribution drift, control performance (IAE, constraint violations), and inference latency, and keep a rollback path to the previous controller.

**Example: Structured Text MLP Forward Pass**

A small 2-8-1 MLP can run on a PLC supporting IEC 61131-3. The bounded loop keeps execution time deterministic. Weights come from the trained model, and inputs must be normalized the same way as during training.



```
FUNCTION_BLOCK FB_MLP_2_8_1
VAR_INPUT
    x1 : REAL;   (* normalized input 1 *)
    x2 : REAL;   (* normalized input 2 *)
END_VAR
VAR_OUTPUT
    y : REAL;
END_VAR
VAR
    W1  : ARRAY[0..7, 0..1] OF REAL;  (* hidden weights from trained model *)
    b1  : ARRAY[0..7] OF REAL;
    W2  : ARRAY[0..7] OF REAL;
    b2  : REAL;
    i   : INT;
    z   : REAL;
    e2z : REAL;
    acc : REAL;
END_VAR

acc := b2;
FOR i := 0 TO 7 DO
    z := W1[i,0] * x1 + W1[i,1] * x2 + b1[i];
    z := LIMIT(-10.0, z, 10.0);              (* avoid EXP overflow *)
    e2z := EXP(2.0 * z);
    acc := acc + W2[i] * ((e2z - 1.0) / (e2z + 1.0));   (* tanh *)
END_FOR
y := LIMIT(0.0, acc, 3.0);                    (* actuator limits *)
END_FUNCTION_BLOCK
```

### Industrial Application Examples

| Domain | Neural Role | Typical Scheme |
| --- | --- | --- |
| Chemical reactor (CSTR) temperature/concentration | Nonlinear process model | NN-MPC with ensemble models |
| Robot manipulator / CNC axis | Inverse dynamics, friction compensation | NN feedforward plus PD/PID |
| HVAC and building energy | Thermal model, learned policy | NN-MPC or residual RL on rule-based control |
| Wind turbine pitch/yaw | Disturbance and wind estimation | NN adaptive control, learned feedforward |
| Additive manufacturing | Melt-pool or layer thermal model | Model-based control with learned process model |
| Automated guided vehicles | Perception-to-control policies | RL or imitation policies with safety filter |
| Power electronics | Fast surrogate for optimal switching | Imitation of MPC on embedded hardware |

### Worked Example: Inverse NN Feedforward with PI Trim on a Nonlinear Tank

A tank level $h$ obeys $A\dot{h} = -a\sqrt{h} + b\,u$. The square-root outflow makes the plant gain level-dependent, which a fixed-gain PI controller handles poorly. A network learns the discrete-time inverse map from (current level, desired level increment) to the inflow command. A PI term trims the remaining error. For this plant the exact inverse is $u = \tfrac{A}{b\Delta t}\Delta h + \tfrac{a}{b}\sqrt{h}$, so the network's output can be checked analytically.

**Example**

```python
import numpy as np
import torch
import torch.nn as nn

torch.manual_seed(0)
rng = np.random.default_rng(0)

# ---------- Plant: nonlinear tank (Euler-discretized) ----------
A, a, b, dt = 2.0, 0.6, 1.0, 0.5
U_MIN, U_MAX = 0.0, 3.0

def plant_step(h, u):
    u = float(np.clip(u, U_MIN, U_MAX))
    h_next = h + dt * (-a * np.sqrt(max(h, 0.0)) + b * u) / A
    return max(h_next, 0.0)

# ---------- 1. Collect identification data ----------
h, u = 4.0, 1.0
X, Y = [], []
for k in range(20000):
    if k % 20 == 0:
        u = rng.uniform(U_MIN, U_MAX)      # random-hold excitation
    h_next = plant_step(h, u)
    X.append([h, h_next - h])              # features: level, level increment
    Y.append([u])
    h = h_next
X = np.asarray(X, dtype=np.float32)
Y = np.asarray(Y, dtype=np.float32)

mu, sd = X.mean(0), X.std(0) + 1e-6
mu_t, sd_t = torch.from_numpy(mu), torch.from_numpy(sd)
Xn = torch.from_numpy((X - mu) / sd)
Yt = torch.from_numpy(Y)

split = int(0.8 * len(Xn))                 # time-block split
Xtr, Ytr, Xva, Yva = Xn[:split], Yt[:split], Xn[split:], Yt[split:]

# ---------- 2. Train inverse model ----------
net = nn.Sequential(nn.Linear(2, 32), nn.Tanh(),
                    nn.Linear(32, 32), nn.Tanh(),
                    nn.Linear(32, 1))
opt = torch.optim.Adam(net.parameters(), lr=3e-3)
for epoch in range(3000):
    opt.zero_grad()
    loss = nn.functional.mse_loss(net(Xtr), Ytr)
    loss.backward()
    opt.step()
with torch.no_grad():
    val_rmse = nn.functional.mse_loss(net(Xva), Yva).sqrt().item()
print(f"Validation RMSE of inverse model: {val_rmse:.4f}")

def nn_feedforward(h, delta):
    x = torch.tensor([[h, delta]], dtype=torch.float32)
    with torch.no_grad():
        return net((x - mu_t) / sd_t).item()

# ---------- 3. Closed-loop comparison ----------
def simulate(use_nn, steps=300, Kp=0.8, Ki=0.15):
    h, h_ref, integ, iae = 4.0, 4.0, 0.0, 0.0
    hist = []
    for k in range(steps):
        r = 4.0 if k < 50 else (9.0 if k < 150 else 16.0)
        # rate-limited first-order reference trajectory
        h_ref += float(np.clip(0.2 * (r - h_ref), -0.15, 0.15))
        e = h_ref - h
        delta = float(np.clip(e, -0.15, 0.15))     # desired next-step change
        u_ff = nn_feedforward(h, delta) if use_nn else 0.0

        integ_candidate = integ + e * dt            # conditional integration
        u_unsat = u_ff + Kp * e + Ki * integ_candidate
        u = float(np.clip(u_unsat, U_MIN, U_MAX))
        if u == u_unsat:
            integ = integ_candidate

        iae += abs(e) * dt
        hist.append((k, r, h_ref, h, u))
        h = plant_step(h, u)
    return iae, hist

iae_pi, _ = simulate(use_nn=False)
iae_nn, _ = simulate(use_nn=True)
print(f"IAE  PI only      : {iae_pi:.3f}")
print(f"IAE  NN-FF + PI   : {iae_nn:.3f}")

# ---------- 4. Export for edge deployment ----------
dummy = torch.zeros(1, 2)
torch.onnx.export(net, dummy, "tank_inverse.onnx",
                  input_names=["h_and_delta_normalized"],
                  output_names=["u_ff"])
```

**Output**

The script prints the validation RMSE of the inverse model and the integral of absolute error (IAE) of the two controllers on the same reference trajectory. Exact numbers depend on the random seed, training convergence, and PI gains. The expected qualitative behavior is:

- The inverse model's validation RMSE is small relative to the 0 to 3 input range.
- The NN feedforward plus PI controller tracks the rate-limited reference more closely than PI alone, especially during ramps at higher levels, where the square-root nonlinearity changes the effective plant gain. This depends on tuning and should be confirmed by simulation on the actual plant.
- Conditional integration prevents integrator windup when the inflow saturates at its upper limit.

**Design notes**

- Features (level, increment) are better conditioned than (level, next level). Desired increments at run time are clipped to the range seen in training to avoid extrapolation.
- The desired increment is also limited to what the actuator can physically deliver at high levels, so the network is never asked for infeasible motion.
- Before commissioning, validate the exported ONNX model against the PyTorch model on recorded data, test under perturbed plant parameters, and keep a bumpless fallback to PI-only.

### Evaluation Metrics

| Metric | Formula / Meaning |
| --- | --- |
| IAE | $\int \lvert e(t)\rvert\, dt$, overall tracking error |
| ISE | $\int e(t)^2\, dt$, penalizes large errors |
| ITAE | $\int t\,\lvert e(t)\rvert\, dt$, penalizes persistent error |
| Overshoot / settling time | Transient quality |
| Control effort and variation | $\sum u_k^2$, $\sum (\Delta u_k)^2$, actuator wear |
| Constraint violation rate | Fraction of time safety limits are exceeded |
| Robustness | Performance under perturbed parameters, noise, delay |
| Inference latency and jitter | Mean, 99th percentile, worst case on target hardware |

### Common Pitfalls

- **Training on open-loop-only or narrow data:** the network fails when closed-loop operation visits unseen states.
- **Evaluating only one-step accuracy:** MPC needs good multi-step rollouts.
- **Extrapolation:** MLPs with $\tanh$ or ReLU activations behave unpredictably outside the training region, so clip or monitor inputs.
- **Ignoring delays and sampling jitter:** train with the same sampling and delay characteristics as deployment.
- **Over-trusting simulation:** validate sim-to-real transfer with randomization and staged rollout (shadow mode, then supervised, then autonomous).
- **No fallback:** always keep a verified baseline and a switching logic.
- **Quantization surprises:** re-test closed-loop behavior after int8 conversion.

### Recommended Design Workflow

1. Define the objective, constraints, and safety envelope, and establish a classical baseline (PID/MPC).
2. Collect or generate data with sufficient excitation and operating-range coverage.
3. Identify a model (grey-box first if physics is known) and validate with multi-step rollouts.
4. Choose a control role (feedforward, NN-MPC, imitation policy, RL, or adaptive compensator) based on timing and risk.
5. Add safety layers: output bounds, safety filter, monitor, and baseline fallback.
6. Test in the digital twin under disturbances, noise, delays, and parameter variation.
7. Deploy in shadow mode on the edge, compare against the baseline, then enable gradually.
8. Monitor drift and performance, and retrain under controlled change management.

**Conclusion**

Neural network based control extends classical control into regimes where first-principles models are inadequate. It does so through learned models, learned policies, and adaptive compensation. The strongest industrial results typically come from hybrid designs in which a network augments, rather than replaces, a structured and verifiable controller, with explicit safety layers and a deployment path built for deterministic real-time execution.

**Related Topics**

- Model Predictive Control fundamentals and real-time iteration schemes
- Reinforcement learning algorithms (PPO, SAC, TD3) and safe RL
- Physics-informed neural networks and neural ODEs for system identification
- Gaussian process and Bayesian models for uncertainty-aware control
- Control Lyapunov and control barrier functions
- Neural network verification and reachability analysis
- Digital twins and sim-to-real transfer
- Edge AI deployment: ONNX, TensorRT, TinyML, and PLC integration
- Adaptive control (MRAC, L1 adaptive control)
- Fault-tolerant and anomaly-aware control in CPS

**Next Steps**

- Reproduce the worked example with a different plant (for example a two-tank system) and a recurrent plant model.
- Implement a sampling-based neural MPC (MPPI) on a simulated process and compare it with a PI baseline.
- Add a control barrier function safety filter in front of a trained policy and measure constraint violations.
- Export a trained controller to ONNX and benchmark latency and jitter on target edge hardware.