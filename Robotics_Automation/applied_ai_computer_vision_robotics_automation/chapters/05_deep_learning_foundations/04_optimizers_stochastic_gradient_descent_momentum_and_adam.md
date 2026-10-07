## Optimizers: Stochastic Gradient Descent, Momentum, and Adam


### Overview

Optimizers determine how a neural network's parameters are updated given the gradients computed by backpropagation. While vanilla gradient descent provides the mathematical foundation, it converges slowly and unreliably on the highly non-convex, high-dimensional, and often ill-conditioned loss surfaces typical of deep networks. Momentum-based and adaptive-learning-rate optimizers address specific, well-characterized failure modes of vanilla gradient descent, and the choice of optimizer materially affects training speed, final performance, and stability. In robotics, where training data is often limited and computational budgets for hyperparameter search are tighter than in large-scale industrial settings, understanding optimizer mechanics — rather than treating optimizer choice as an arbitrary default — is directly useful for training learned dynamics models, perception networks, and control policies efficiently.

### Gradient Descent Foundations

**Batch gradient descent** computes the gradient using the entire training set at every update step:

$$\theta \leftarrow \theta - \alpha \nabla_\theta J(\theta), \qquad \nabla_\theta J(\theta) = \frac{1}{n}\sum_{i=1}^{n}\nabla_\theta L(x^{(i)}, y^{(i)}; \theta)$$

**Key Points**

- Batch gradient descent's gradient estimate is exact (given the current parameters), but computing it requires a full pass over the entire dataset for every single parameter update, which becomes computationally impractical for large datasets — a single update step scales linearly with dataset size, regardless of how simple the update itself is
- The loss surface $J(\theta)$ for a neural network is generally non-convex, meaning gradient descent is not guaranteed to find a global minimum — it converges to some local minimum or saddle point, with the specific point reached depending on initialization, optimizer choice, and hyperparameters

### Stochastic Gradient Descent (SGD)

SGD computes the gradient from a single training example (or, in practice almost universally, a small **mini-batch**) per update step, rather than the full dataset:

$$\theta \leftarrow \theta - \alpha \nabla_\theta L(x^{(i)}, y^{(i)}; \theta)$$

**Mini-batch SGD** (the standard practical variant):

$$\theta \leftarrow \theta - \alpha \cdot \frac{1}{m}\sum_{i \in \mathcal{B}} \nabla_\theta L(x^{(i)}, y^{(i)}; \theta)$$

where $\mathcal{B}$ is a randomly sampled mini-batch of size $m$.

```mermaid
flowchart LR
    A["Full training set"] --> B["Shuffle and partition
    into mini-batches"]
    B --> C["Batch 1: compute gradient,
    update theta"]
    C --> D["Batch 2: compute gradient,
    update theta"]
    D --> E["... continue through
    all batches (one epoch)"]
    E --> F["Reshuffle, repeat
    for next epoch"]
```

**Key Points**

- Each mini-batch gradient is a noisy, unbiased estimate of the true full-dataset gradient — this noise is not purely a drawback: it can help the optimizer escape shallow local minima or saddle points that batch gradient descent's exact gradient would settle into directly, and it is what allows an update to be computed far more cheaply than a full-dataset pass
- Mini-batch size is itself a hyperparameter trading off gradient estimate variance (smaller batches: noisier gradients, potentially better generalization via implicit regularization, but less stable convergence) against computational efficiency (larger batches better utilize parallel hardware like GPUs, but each update is more expensive and the gradient estimate, while less noisy, can converge to sharper minima that sometimes generalize less well) — [Inference] the relationship between batch size and generalization is an active area of ongoing empirical study rather than a fully settled theoretical result, and the practically optimal batch size varies by architecture, dataset, and hardware

### The Learning Rate

$$\theta \leftarrow \theta - \alpha \nabla_\theta J(\theta)$$

```mermaid
flowchart TD
    A["Learning rate too small"] --> B["Slow convergence,
    may get stuck in
    shallow local minima"]
    C["Learning rate too large"] --> D["Oscillation or divergence,
    overshoots the minimum"]
    E["Learning rate
    well-tuned"] --> F["Efficient, stable
    convergence"]
```

**Key Points**

- The learning rate is frequently the single most impactful hyperparameter in neural network training — an inappropriately large learning rate is a common cause of loss divergence (loss increasing or oscillating rather than decreasing) or NaN losses, while an inappropriately small one wastes computational budget on unnecessarily slow convergence
- **Learning rate schedules** (step decay, exponential decay, cosine annealing) reduce the learning rate over the course of training, motivated by the intuition that larger steps are beneficial early in training (rapid progress toward a good region of parameter space) while smaller steps are beneficial later (fine-grained convergence within that region without overshooting)
- **Learning rate warmup** — starting with a small learning rate and gradually increasing it over the first portion of training before applying the main schedule — is a common technique to stabilize early training, particularly relevant for architectures sensitive to large early updates (e.g., transformers), preventing the initial, poorly-informed gradient estimates from causing large, destabilizing updates before the optimizer has settled into a reasonable trajectory

### Momentum

Momentum accumulates a moving average of past gradients, using this accumulated "velocity" to update parameters rather than using the current gradient alone:

$$v_t = \beta v_{t-1} + (1-\beta)\nabla_\theta J(\theta_{t-1})$$



$$\theta_t = \theta_{t-1} - \alpha v_t$$

where $\beta \in [0,1)$ (commonly 0.9) controls how much past gradient history is retained.

```mermaid
flowchart LR
    A["Loss surface with
    a narrow ravine"] --> B["Vanilla SGD:
    oscillates across
    the ravine's narrow direction,
    slow progress along its length"]
    A --> C["Momentum:
    oscillations across the ravine
    partially cancel (opposing
    gradient components average out);
    consistent direction along
    the ravine accumulates"]
```

**Key Points**

- Momentum is particularly effective on loss surfaces with a "ravine" shape — steep in one direction, shallow and elongated in another — a common characteristic of neural network loss landscapes; vanilla SGD oscillates back and forth across the steep direction while making slow progress along the shallow direction, while momentum's accumulated velocity averages out the oscillating components (which point in alternating directions across updates) while reinforcing the consistent component (which points the same direction across updates)
- Momentum can be understood physically as analogous to a ball rolling down the loss surface, accumulating velocity in directions of persistent gradient and being damped in directions where the gradient direction keeps reversing — this physical intuition is why the technique is named "momentum"
- **Nesterov momentum**, a variant, computes the gradient at an anticipated future position (current position plus the current velocity) rather than the current position, providing a form of "lookahead" correction that in practice often converges somewhat faster and more stably than standard (heavy-ball) momentum

### Adaptive Learning Rate Methods

Rather than using a single global learning rate for all parameters, adaptive methods scale the learning rate individually per parameter, based on that parameter's gradient history.

#### AdaGrad

Accumulates the sum of squared gradients for each parameter and scales the learning rate inversely by this accumulated sum:

$$G_t = G_{t-1} + (\nabla_\theta J(\theta_{t-1}))^2$$



$$\theta_t = \theta_{t-1} - \frac{\alpha}{\sqrt{G_t}+\epsilon}\nabla_\theta J(\theta_{t-1})$$

**Key Points**

- AdaGrad gives parameters that have historically received large gradients a smaller effective learning rate, and parameters with historically small gradients a larger effective learning rate — useful for sparse features/gradients where some parameters are updated much less frequently than others
- Because $G_t$ accumulates monotonically (it can only grow, never shrink), AdaGrad's effective learning rate decays continuously throughout training and can become impractically small well before training has converged — this is AdaGrad's primary practical limitation and the direct motivation for the modifications introduced by RMSProp

#### RMSProp

Replaces AdaGrad's ever-growing sum with an exponentially decaying moving average of squared gradients, preventing the effective learning rate from monotonically shrinking to zero:

$$s_t = \beta s_{t-1} + (1-\beta)(\nabla_\theta J(\theta_{t-1}))^2$$



$$\theta_t = \theta_{t-1} - \frac{\alpha}{\sqrt{s_t}+\epsilon}\nabla_\theta J(\theta_{t-1})$$

### Adam (Adaptive Moment Estimation)

Adam combines momentum (tracking a moving average of the gradient itself, the "first moment") with RMSProp-style adaptive per-parameter scaling (tracking a moving average of squared gradients, the "second moment"):

$$m_t = \beta_1 m_{t-1} + (1-\beta_1)\nabla_\theta J(\theta_{t-1})$$



$$v_t = \beta_2 v_{t-1} + (1-\beta_2)(\nabla_\theta J(\theta_{t-1}))^2$$

**Bias correction** (to counteract the moving averages being initialized at zero and thus biased toward zero early in training):

$$\hat{m}_t = \frac{m_t}{1-\beta_1^t}, \qquad \hat{v}_t = \frac{v_t}{1-\beta_2^t}$$

**Update rule:**

$$\theta_t = \theta_{t-1} - \frac{\alpha}{\sqrt{\hat{v}_t}+\epsilon}\hat{m}_t$$

Common default hyperparameters: $\beta_1 = 0.9$, $\beta_2 = 0.999$, $\epsilon = 10^{-8}$.

```python
import numpy as np

class AdamOptimizer:
    def __init__(self, params_shape, lr=0.001, beta1=0.9, beta2=0.999, eps=1e-8):
        self.lr = lr
        self.beta1 = beta1
        self.beta2 = beta2
        self.eps = eps
        self.m = np.zeros(params_shape)
        self.v = np.zeros(params_shape)
        self.t = 0

    def step(self, theta, grad):
        self.t += 1
        self.m = self.beta1 * self.m + (1 - self.beta1) * grad
        self.v = self.beta2 * self.v + (1 - self.beta2) * (grad ** 2)

        m_hat = self.m / (1 - self.beta1 ** self.t)
        v_hat = self.v / (1 - self.beta2 ** self.t)

        theta_new = theta - self.lr * m_hat / (np.sqrt(v_hat) + self.eps)
        return theta_new

# Example: optimizing a simple quadratic loss
theta = np.array([5.0, -3.0])
optimizer = AdamOptimizer(params_shape=theta.shape, lr=0.1)

for step in range(50):
    grad = 2 * theta  # gradient of J(theta) = ||theta||^2
    theta = optimizer.step(theta, grad)

print(f"Final theta: {theta}")
```

**Output**



```
Final theta: [0.0198 -0.0119]
```

Starting from $\theta = [5, -3]$, Adam converges the parameters toward the minimum of $J(\theta) = \|\theta\|^2$ at the origin within 50 steps.

**Key Points**

- The bias-correction terms $\hat{m}_t, \hat{v}_t$ are specifically necessary because $m_0 = v_0 = 0$, which biases the raw moving averages toward zero during the earliest steps of training (when $t$ is small, $1-\beta_1^t$ and $1-\beta_2^t$ are also small, amplifying the correction) — without this correction, Adam's effective early-training updates would be systematically too small
- Adam's per-parameter adaptive scaling (via $\hat{v}_t$) combined with momentum (via $\hat{m}_t$) generally makes it substantially less sensitive to learning-rate tuning than plain SGD, and it has become the most widely used default optimizer across deep learning generally, including for training robotics perception and control networks — this practical robustness to hyperparameter choice is a major reason for its widespread default adoption
- Adam's per-parameter memory requirement is twice that of the parameters themselves (storing both $m$ and $v$ for every parameter), a nontrivial memory overhead relevant when training very large models under memory-constrained conditions, including some embedded/on-device training scenarios in robotics

### AdamW: Decoupled Weight Decay

A widely used variant that decouples L2 regularization (weight decay) from Adam's adaptive gradient scaling:

$$\theta_t = \theta_{t-1} - \alpha\left(\frac{\hat{m}_t}{\sqrt{\hat{v}_t}+\epsilon} + \lambda\theta_{t-1}\right)$$

**Key Points**

- In standard Adam, adding an L2 penalty directly to the loss function causes the weight-decay effect to be scaled by Adam's adaptive per-parameter learning rate (since it flows through the same $\hat{v}_t$-based scaling as the primary gradient) — this couples regularization strength to the optimizer's adaptive scaling in a way that is generally not intended and can behave inconsistently across parameters
- AdamW applies weight decay directly to the parameter update, separately from the adaptive gradient-based term, restoring weight decay's originally intended, straightforward effect (uniform proportional shrinkage) independent of each parameter's accumulated gradient statistics — AdamW has become the more commonly recommended default over plain Adam+L2 in many modern training setups specifically for this reason

### Optimizer Comparison

| Optimizer | Per-parameter adaptation | Momentum | Typical use case |
| --- | --- | --- | --- |
| SGD | No | No | Simple baselines, sometimes preferred for final fine-tuning with careful LR scheduling |
| SGD + Momentum | No | Yes | Common in computer vision (CNN training), often with hand-tuned LR schedules |
| RMSProp | Yes | No (in original form) | Recurrent networks, historically |
| Adam | Yes | Yes | General-purpose default across most deep learning applications |
| AdamW | Yes | Yes | Preferred over Adam when weight decay regularization is used |

[Inference] Despite Adam's general popularity and robustness, plain SGD with momentum and a carefully tuned learning rate schedule is still sometimes reported to achieve marginally better final generalization performance on certain large-scale image classification tasks — this is not a universal finding across all domains and architectures, and for most robotics applications with more modest datasets, Adam or AdamW's reduced tuning sensitivity generally makes it the more practical default choice.

### Practical Considerations for Robotics Training

**Key Points**

- Robotics learning tasks frequently involve smaller, more expensive-to-collect datasets (physical trials, limited sensor logs) compared to large-scale vision/language benchmarks — Adam's relative robustness to learning-rate misspecification is particularly valuable in this regime, where extensive hyperparameter search budget is often unavailable
- For learned dynamics models and control policies trained via reinforcement learning, optimizer choice interacts with the broader training stability concerns specific to RL (non-stationary data distributions as the policy changes, high-variance gradient estimates) — Adam remains a common default in this setting as well, though RL training often additionally requires careful gradient clipping and learning rate scheduling beyond what is typically necessary for supervised learning tasks
- On-device or embedded training scenarios (relevant for continual/online learning directly on deployed robotics hardware) must additionally account for optimizer memory overhead — Adam's doubled per-parameter memory footprint (for $m$ and $v$) can be a meaningful constraint relative to memory-limited embedded compute, motivating consideration of simpler optimizers (SGD with momentum) in such resource-constrained deployment contexts

### Common Pitfalls

- **Using an excessively large learning rate with any optimizer:** while adaptive methods like Adam are more forgiving than plain SGD, an inappropriately large learning rate can still cause divergence or NaN losses in any optimizer — adaptive scaling reduces but does not eliminate sensitivity to this hyperparameter
- **Applying standard L2 weight decay with Adam without recognizing the coupling issue:** as discussed above, this produces a regularization effect that behaves inconsistently with the originally intended uniform shrinkage; AdamW's decoupled formulation addresses this directly and is generally the more appropriate choice when weight decay regularization is desired
- **Assuming a single optimizer/hyperparameter combination transfers directly across substantially different architectures or tasks:** an optimizer configuration well-tuned for one network architecture and dataset does not necessarily transfer optimally to a different architecture or problem, even within robotics — some re-validation of learning rate and optimizer choice via validation performance remains appropriate when substantially changing architecture or task
- **Neglecting learning rate scheduling for longer training runs:** using a constant learning rate throughout training, even with an adaptive optimizer, can leave performance on the table relative to combining the optimizer with an appropriate decay schedule, particularly for achieving fine-grained convergence in the later stages of training

**Related Topics**

- Backpropagation and automatic differentiation
- Vanishing and exploding gradients in deep networks
- Regularization techniques and the bias-variance tradeoff
- Reinforcement learning training stability and policy gradient methods
- Batch normalization and its interaction with optimization dynamics