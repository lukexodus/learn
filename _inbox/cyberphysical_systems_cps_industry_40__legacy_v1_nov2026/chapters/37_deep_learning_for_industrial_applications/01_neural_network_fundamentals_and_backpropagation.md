## Neural Network Fundamentals and Backpropagation


### Overview and Motivation

An **artificial neural network (ANN)** is a parameterized, differentiable function composed of layers of simple computational units. Each unit computes a weighted sum of its inputs followed by a nonlinearity. **Backpropagation** is the algorithm that efficiently computes the gradient of a scalar loss with respect to every parameter, using the chain rule applied in reverse over the network's computation graph. Combined with a gradient-based optimizer, it is the engine behind essentially all modern deep learning.

In Cyber-Physical Systems (CPS) and Industry 4.0, neural networks are used for:

- **Predictive maintenance**: remaining useful life (RUL) regression from vibration, current, and temperature signals.
- **Quality inspection**: defect classification from images of welds, surfaces, or assembled parts.
- **Soft sensing**: estimating hard-to-measure quantities (e.g., viscosity, concentration) from cheap process variables.
- **Anomaly detection**: autoencoders over multivariate sensor streams.
- **Process modeling and control**: surrogate models of plant dynamics, learned controllers, and model-predictive-control components.

Industrial data adds specific constraints that shape how these fundamentals are applied: heavy class imbalance (faults are rare), noisy and drifting sensors, small labeled datasets, strict latency budgets on edge hardware, and a need for calibrated uncertainty and safe fallback behavior.

### The Artificial Neuron

A single neuron with input vector $\mathbf{x} \in \mathbb{R}^{n}$, weight vector $\mathbf{w} \in \mathbb{R}^{n}$, and bias $b \in \mathbb{R}$ computes:

$$z = \mathbf{w}^\top \mathbf{x} + b, \qquad a = \phi(z)$$

where $z$ is the **pre-activation**, $\phi$ the **activation function**, and $a$ the **activation** (output).

**Key Points**

- Without a nonlinearity $\phi$, any stack of layers collapses into a single linear map, because the composition of linear maps is linear.
- The bias shifts the decision boundary so it need not pass through the origin.
- A single neuron with a sigmoid is equivalent to logistic regression. With a step function it is the classical perceptron.

### Layers and Network Architecture

A **feedforward network** (multilayer perceptron, MLP) with $L$ layers computes, for layer $l = 1, \dots, L$:

$$\mathbf{z}^{(l)} = W^{(l)} \mathbf{a}^{(l-1)} + \mathbf{b}^{(l)}, \qquad \mathbf{a}^{(l)} = \phi^{(l)}\!\left(\mathbf{z}^{(l)}\right), \qquad \mathbf{a}^{(0)} = \mathbf{x}$$

where $W^{(l)} \in \mathbb{R}^{n_l \times n_{l-1}}$ and $\mathbf{b}^{(l)} \in \mathbb{R}^{n_l}$. The network output is $\hat{\mathbf{y}} = \mathbf{a}^{(L)}$.

The number of trainable parameters in layer $l$ is $n_l \, n_{l-1} + n_l$.

```mermaid
flowchart LR
    subgraph IN["Input Layer (4 sensor features)"]
        x1((x1: RMS))
        x2((x2: kurtosis))
        x3((x3: temp))
        x4((x4: current))
    end
    subgraph H1["Hidden Layer 1 (ReLU)"]
        h1((a1))
        h2((a2))
        h3((a3))
    end
    subgraph H2["Hidden Layer 2 (ReLU)"]
        g1((a1))
        g2((a2))
    end
    subgraph OUT["Output Layer (Softmax)"]
        o1((healthy))
        o2((faulty))
    end
    x1 --> h1 & h2 & h3
    x2 --> h1 & h2 & h3
    x3 --> h1 & h2 & h3
    x4 --> h1 & h2 & h3
    h1 --> g1 & g2
    h2 --> g1 & g2
    h3 --> g1 & g2
    g1 --> o1 & o2
    g2 --> o1 & o2
```

#### Universal Approximation

The **universal approximation theorem** states that a feedforward network with a single hidden layer of sufficient width and a suitable non-polynomial activation can approximate any continuous function on a compact domain to arbitrary accuracy. This is an existence result: it says nothing about how many units are needed, whether gradient descent will find the weights, or how well the model generalizes. In practice, **depth** often yields more parameter-efficient representations than extreme width, because deeper networks can compose features hierarchically.

### Activation Functions

| Activation | Formula $\phi(z)$ | Derivative $\phi'(z)$ | Typical Use | Caveats |
| --- | --- | --- | --- | --- |
| Sigmoid | $\dfrac{1}{1+e^{-z}}$ | $\phi(z)(1-\phi(z))$ | Binary output probability | Saturates, derivative at most 0.25, causing vanishing gradients in deep stacks |
| Tanh | $\tanh z$ | $1-\tanh^2 z$ | Recurrent cells, zero-centered hidden units | Saturates for large $\lvert z \rvert$ |
| ReLU | $\max(0,z)$ | $\mathbb{1}[z>0]$ | Default hidden activation | "Dying ReLU": units stuck at zero output |
| Leaky ReLU | $\max(\alpha z, z)$, $\alpha \approx 0.01$ | $1$ if $z>0$, else $\alpha$ | Mitigates dying ReLU | Extra hyperparameter |
| GELU | $z\,\Phi(z)$ | $\Phi(z)+z\,\varphi(z)$ | Transformers | Costlier than ReLU |
| SiLU / Swish | $z\,\sigma(z)$ | $\sigma(z)(1+z(1-\sigma(z)))$ | Modern CNNs | Costlier than ReLU |
| Softmax | $\dfrac{e^{z_i}}{\sum_j e^{z_j}}$ | Jacobian: $s_i(\delta_{ij}-s_j)$ | Multiclass output | Use with cross-entropy for numerical stability |
| Linear (identity) | $z$ | $1$ | Regression output | Unbounded |

ReLU's derivative is undefined at exactly $z=0$. Frameworks conventionally define it as 0 there. For edge deployment, ReLU and its variants are cheap and quantize well, while smooth activations may require lookup tables or approximations on microcontrollers.

### Forward Propagation

The **forward pass** evaluates the network layer by layer, caching intermediate values $\mathbf{z}^{(l)}$ and $\mathbf{a}^{(l)}$ because backpropagation needs them.

For a mini-batch $X \in \mathbb{R}^{B \times n_0}$ (one sample per row), the vectorized form is:

$$Z^{(l)} = A^{(l-1)} {W^{(l)}}^\top + \mathbf{1}\,{\mathbf{b}^{(l)}}^\top, \qquad A^{(l)} = \phi^{(l)}\!\left(Z^{(l)}\right)$$

**Example: worked forward pass**

A two-input, two-hidden-unit (ReLU), one-output (linear) network with:

$$W^{(1)} = \begin{bmatrix} 0.5 & -0.3 \\ 0.8 & 0.2 \end{bmatrix}, \quad \mathbf{b}^{(1)} = \begin{bmatrix} 0.1 \\ -0.2 \end{bmatrix}, \quad W^{(2)} = \begin{bmatrix} 1.0 & -0.5 \end{bmatrix}, \quad b^{(2)} = 0.05$$

and input $\mathbf{x} = [1.0,\; 2.0]^\top$, target $y = 1.0$.

Layer 1 pre-activation:

$$\mathbf{z}^{(1)} = \begin{bmatrix} 0.5(1.0) - 0.3(2.0) + 0.1 \\ 0.8(1.0) + 0.2(2.0) - 0.2 \end{bmatrix} = \begin{bmatrix} 0.0 \\ 1.0 \end{bmatrix}$$

Layer 1 activation: $\mathbf{a}^{(1)} = \text{ReLU}(\mathbf{z}^{(1)}) = [0.0,\; 1.0]^\top$

Output: $\hat{y} = 1.0(0.0) - 0.5(1.0) + 0.05 = -0.45$

Squared-error loss with the $\tfrac12$ convention: $\mathcal{L} = \tfrac12 (\hat{y} - y)^2 = \tfrac12(-1.45)^2 = 1.05125$

### Loss Functions

| Task | Loss | Formula (single sample) | Output Layer |
| --- | --- | --- | --- |
| Regression (RUL, soft sensor) | Mean squared error (MSE) | $\tfrac12(\hat{y}-y)^2$ | Linear |
| Robust regression | Huber | $\tfrac12 e^2$ if $\lvert e\rvert\le\delta$, else $\delta(\lvert e\rvert-\tfrac12\delta)$ | Linear |
| Binary classification | Binary cross-entropy | $-[y\ln\hat{y}+(1-y)\ln(1-\hat{y})]$ | Sigmoid |
| Multiclass classification | Categorical cross-entropy | $-\sum_k y_k \ln \hat{y}_k$ | Softmax |
| Imbalanced classification | Focal loss | $-(1-p_t)^\gamma \ln p_t$ | Sigmoid / Softmax |
| Anomaly detection (autoencoder) | Reconstruction MSE | $\lVert \mathbf{x}-\hat{\mathbf{x}}\rVert^2$ | Linear |

**Maximum-likelihood view**: MSE corresponds to maximizing likelihood under Gaussian noise with fixed variance. Cross-entropy corresponds to maximizing likelihood under a Bernoulli or categorical model. Huber loss is useful for sensor data with outliers.

The total objective over a dataset of $N$ samples, with optional regularization, is:

$$J(\theta) = \frac{1}{N}\sum_{i=1}^{N} \mathcal{L}\!\left(f_\theta(\mathbf{x}_i),\, \mathbf{y}_i\right) + \lambda\,\Omega(\theta)$$

where $\theta$ collects all weights and biases, and $\Omega$ is a regularizer such as $\lVert W \rVert_2^2$.

### Backpropagation

#### The Problem

We want $\dfrac{\partial J}{\partial W^{(l)}}$ and $\dfrac{\partial J}{\partial \mathbf{b}^{(l)}}$ for every layer. Naively differentiating each parameter separately would repeat enormous amounts of work. Backpropagation avoids this by reusing shared intermediate gradients, so a full gradient costs roughly the same order as one or two forward passes.

#### Chain Rule Foundation

For a composition $\mathcal{L} = f_L(f_{L-1}(\cdots f_1(\mathbf{x})))$, the chain rule gives a product of Jacobians. Backpropagation evaluates this product from the output toward the input, multiplying a row vector (the gradient of the scalar loss) by successive Jacobians. This is **reverse-mode automatic differentiation**, which is efficient when the output is a scalar and the inputs (parameters) are many.

#### The Four Fundamental Equations

Define the **error signal** (or "delta") for layer $l$ as the gradient of the loss with respect to the pre-activation:

$$\boldsymbol{\delta}^{(l)} \equiv \frac{\partial \mathcal{L}}{\partial \mathbf{z}^{(l)}}$$

For a single sample, with $\odot$ denoting the elementwise (Hadamard) product:

**Equation 1: output-layer error**

$$\boldsymbol{\delta}^{(L)} = \nabla_{\mathbf{a}^{(L)}}\mathcal{L} \;\odot\; {\phi^{(L)}}'\!\left(\mathbf{z}^{(L)}\right)$$

**Equation 2: error propagated backward**

$$\boldsymbol{\delta}^{(l)} = \left({W^{(l+1)}}^\top \boldsymbol{\delta}^{(l+1)}\right) \odot {\phi^{(l)}}'\!\left(\mathbf{z}^{(l)}\right)$$

**Equation 3: gradient with respect to biases**

$$\frac{\partial \mathcal{L}}{\partial \mathbf{b}^{(l)}} = \boldsymbol{\delta}^{(l)}$$

**Equation 4: gradient with respect to weights**

$$\frac{\partial \mathcal{L}}{\partial W^{(l)}} = \boldsymbol{\delta}^{(l)}\,{\mathbf{a}^{(l-1)}}^\top$$

For a mini-batch of size $B$, average the per-sample gradients:

$$\frac{\partial J}{\partial W^{(l)}} = \frac{1}{B}\,{\Delta^{(l)}}^\top A^{(l-1)}$$

where $\Delta^{(l)} \in \mathbb{R}^{B \times n_l}$ stacks the per-sample deltas.

**Special case: softmax with cross-entropy.** The combined gradient simplifies to a very clean and numerically stable form:

$$\boldsymbol{\delta}^{(L)} = \hat{\mathbf{y}} - \mathbf{y}$$

where $\mathbf{y}$ is the one-hot target. The same holds for sigmoid with binary cross-entropy ($\delta = \hat{y} - y$) and for a linear output with MSE.

#### Derivation of Equation 2

By the chain rule, the pre-activation of layer $l$ influences the loss only through the pre-activation of layer $l+1$:

$$\delta_j^{(l)} = \frac{\partial \mathcal{L}}{\partial z_j^{(l)}} = \sum_k \frac{\partial \mathcal{L}}{\partial z_k^{(l+1)}} \frac{\partial z_k^{(l+1)}}{\partial z_j^{(l)}}$$

Since $z_k^{(l+1)} = \sum_j W_{kj}^{(l+1)} \phi\!\left(z_j^{(l)}\right) + b_k^{(l+1)}$, we have:

$$\frac{\partial z_k^{(l+1)}}{\partial z_j^{(l)}} = W_{kj}^{(l+1)}\,\phi'\!\left(z_j^{(l)}\right)$$

Substituting gives $\delta_j^{(l)} = \phi'\!\left(z_j^{(l)}\right)\sum_k W_{kj}^{(l+1)}\,\delta_k^{(l+1)}$, which is the vectorized form in Equation 2.

#### Algorithm

```mermaid
flowchart TD
    A[Sample mini-batch] --> B[Forward pass: compute and cache z and a for each layer]
    B --> C[Compute loss J]
    C --> D[Output error: delta_L from Equation 1]
    D --> E[For l = L down to 1]
    E --> F[Compute dW_l and db_l from Equations 3 and 4]
    F --> G{l > 1?}
    G -- Yes --> H[Propagate: delta_l-1 from Equation 2]
    H --> E
    G -- No --> I[Optimizer step: update all parameters]
    I --> J{More batches or epochs?}
    J -- Yes --> A
    J -- No --> K[Done]
```

#### Worked Backward Pass

Continuing the earlier example ($\mathbf{x}=[1,2]^\top$, $y=1$, $\hat{y}=-0.45$, linear output, MSE with $\tfrac12$ factor).

**Output layer.** With a linear output, $\phi' = 1$, so:

$$\delta^{(2)} = \hat{y} - y = -0.45 - 1.0 = -1.45$$

**Output-layer parameter gradients.**

$$\frac{\partial \mathcal{L}}{\partial W^{(2)}} = \delta^{(2)}\,{\mathbf{a}^{(1)}}^\top = -1.45\,[0.0,\; 1.0] = [0.0,\; -1.45], \qquad \frac{\partial \mathcal{L}}{\partial b^{(2)}} = -1.45$$

**Hidden-layer error.** First propagate through the weights, then gate by the ReLU derivative:

$${W^{(2)}}^\top \delta^{(2)} = \begin{bmatrix} 1.0 \\ -0.5 \end{bmatrix}(-1.45) = \begin{bmatrix} -1.45 \\ 0.725 \end{bmatrix}$$

ReLU derivative at $\mathbf{z}^{(1)} = [0.0, 1.0]$ is $[0, 1]$ (using the convention $\phi'(0)=0$), so:

$$\boldsymbol{\delta}^{(1)} = \begin{bmatrix} -1.45 \\ 0.725 \end{bmatrix} \odot \begin{bmatrix} 0 \\ 1 \end{bmatrix} = \begin{bmatrix} 0 \\ 0.725 \end{bmatrix}$$

**Hidden-layer parameter gradients.**

$$\frac{\partial \mathcal{L}}{\partial W^{(1)}} = \boldsymbol{\delta}^{(1)}\,\mathbf{x}^\top = \begin{bmatrix} 0 & 0 \\ 0.725 & 1.45 \end{bmatrix}, \qquad \frac{\partial \mathcal{L}}{\partial \mathbf{b}^{(1)}} = \begin{bmatrix} 0 \\ 0.725 \end{bmatrix}$$

The first hidden unit receives zero gradient because it is inactive ($z=0$). This is the mechanism behind "dying ReLU".

**Gradient descent step** with learning rate $\eta = 0.1$: $W^{(2)} \leftarrow [1.0,\; -0.5] - 0.1\,[0,\; -1.45] = [1.0,\; -0.355]$, and $b^{(2)} \leftarrow 0.05 + 0.145 = 0.195$.

### Implementation from Scratch (NumPy)

**Example**

```python
import numpy as np

class MLP:
    """Fully connected network with ReLU hidden layers and a linear output (regression)."""

    def __init__(self, sizes, seed=0):
        rng = np.random.default_rng(seed)
        self.W, self.b = [], []
        for n_in, n_out in zip(sizes[:-1], sizes[1:]):
            # He initialization suits ReLU
            self.W.append(rng.normal(0.0, np.sqrt(2.0 / n_in), size=(n_in, n_out)))
            self.b.append(np.zeros(n_out))

    @staticmethod
    def relu(z):
        return np.maximum(0.0, z)

    @staticmethod
    def relu_grad(z):
        return (z > 0).astype(z.dtype)

    def forward(self, X):
        """Row-major batch X of shape (B, n_in). Caches values for backward."""
        self.Z, self.A = [], [X]
        a = X
        for l, (W, b) in enumerate(zip(self.W, self.b)):
            z = a @ W + b
            self.Z.append(z)
            a = z if l == len(self.W) - 1 else self.relu(z)   # linear output layer
            self.A.append(a)
        return a

    def loss(self, y_hat, y):
        return 0.5 * np.mean(np.sum((y_hat - y) ** 2, axis=1))

    def backward(self, y):
        B = y.shape[0]
        dW, db = [None] * len(self.W), [None] * len(self.W)
        delta = (self.A[-1] - y) / B                       # Equation 1 (linear output, MSE), batch-averaged
        for l in reversed(range(len(self.W))):
            dW[l] = self.A[l].T @ delta                    # Equation 4
            db[l] = delta.sum(axis=0)                      # Equation 3
            if l > 0:
                delta = (delta @ self.W[l].T) * self.relu_grad(self.Z[l - 1])   # Equation 2
        return dW, db

    def step(self, dW, db, lr):
        for l in range(len(self.W)):
            self.W[l] -= lr * dW[l]
            self.b[l] -= lr * db[l]


def gradient_check(net, X, y, eps=1e-5, n_checks=5, seed=1):
    """Compare analytic gradients with centered finite differences."""
    rng = np.random.default_rng(seed)
    net.forward(X)
    dW, _ = net.backward(y)
    for _ in range(n_checks):
        l = rng.integers(len(net.W))
        i, j = rng.integers(net.W[l].shape[0]), rng.integers(net.W[l].shape[1])
        orig = net.W[l][i, j]
        net.W[l][i, j] = orig + eps; lp = net.loss(net.forward(X), y)
        net.W[l][i, j] = orig - eps; lm = net.loss(net.forward(X), y)
        net.W[l][i, j] = orig
        num = (lp - lm) / (2 * eps)
        rel = abs(num - dW[l][i, j]) / max(1e-12, abs(num) + abs(dW[l][i, j]))
        print(f"layer {l} ({i},{j}): analytic={dW[l][i, j]: .6e} numeric={num: .6e} rel_err={rel:.2e}")


# Soft-sensor style toy problem: y = sin(x1) + 0.5*x2^2 + noise
rng = np.random.default_rng(42)
X = rng.uniform(-2, 2, size=(512, 2))
y = (np.sin(X[:, 0]) + 0.5 * X[:, 1] ** 2 + 0.05 * rng.normal(size=512))[:, None]

net = MLP([2, 32, 32, 1])
gradient_check(net, X[:16], y[:16])        # run on a small batch, before training

for epoch in range(2000):
    y_hat = net.forward(X)
    dW, db = net.backward(y)
    net.step(dW, db, lr=0.05)
    if epoch % 400 == 0:
        print(f"epoch {epoch:4d}  loss={net.loss(y_hat, y):.5f}")
```

**Output** (illustrative; exact values depend on platform and library versions)

```text
layer 1 (7,12): analytic= 1.234567e-03 numeric= 1.234566e-03 rel_err=4.1e-07
layer 0 (1,5):  analytic=-8.912345e-04 numeric=-8.912350e-04 rel_err=2.8e-07
...
epoch    0  loss=1.84210
epoch  400  loss=0.02315
epoch  800  loss=0.00871
epoch 1200  loss=0.00523
epoch 1600  loss=0.00391
```

A relative error around $10^{-7}$ or below indicates a correct implementation. Errors around $10^{-3}$ or larger usually indicate a bug. [Inference] Exact numbers will differ by seed and floating-point behavior.

### Backpropagation with Automatic Differentiation (PyTorch)

Modern frameworks build a **computation graph** during the forward pass and apply reverse-mode autodiff, so manual derivations are rarely needed. The mathematics above still matters for debugging, custom layers, and understanding failure modes.

**Example**

```python
import torch
import torch.nn as nn

torch.manual_seed(0)
X = torch.rand(512, 2) * 4 - 2
y = (torch.sin(X[:, 0]) + 0.5 * X[:, 1] ** 2 + 0.05 * torch.randn(512)).unsqueeze(1)

model = nn.Sequential(
    nn.Linear(2, 32), nn.ReLU(),
    nn.Linear(32, 32), nn.ReLU(),
    nn.Linear(32, 1),
)
loss_fn = nn.MSELoss()
opt = torch.optim.Adam(model.parameters(), lr=1e-2)

for epoch in range(500):
    opt.zero_grad()                 # clear accumulated gradients
    loss = loss_fn(model(X), y)     # forward pass builds the graph
    loss.backward()                 # backpropagation: populates .grad on every parameter
    torch.nn.utils.clip_grad_norm_(model.parameters(), max_norm=5.0)
    opt.step()                      # parameter update
    if epoch % 100 == 0:
        print(f"epoch {epoch:3d} loss={loss.item():.5f}")
```

**Key Points**

- `loss.backward()` accumulates into `.grad`. Forgetting `zero_grad()` is a common bug.
- `model.eval()` and `torch.no_grad()` should be used for inference to disable dropout, use running batch-norm statistics, and avoid building graphs.
- Note that `nn.MSELoss()` averages without the $\tfrac12$ factor used above, so its gradients are twice as large as the hand-derived convention for the same $\hat{y}$.

### Optimization

Given gradients $\mathbf{g}_t = \nabla_\theta J(\theta_t)$ computed on a mini-batch, the optimizer updates parameters.

| Optimizer | Update Rule (simplified) | Notes |
| --- | --- | --- |
| SGD | $\theta \leftarrow \theta - \eta\,\mathbf{g}$ | Simple, noisy, strong generalization with tuning |
| SGD with momentum | $\mathbf{v}\leftarrow\mu\mathbf{v}+\mathbf{g};\ \theta\leftarrow\theta-\eta\mathbf{v}$ | Smooths oscillations, typical $\mu=0.9$ |
| RMSProp | $s\leftarrow\rho s+(1-\rho)\mathbf{g}^2;\ \theta\leftarrow\theta-\eta\,\mathbf{g}/(\sqrt{s}+\epsilon)$ | Per-parameter adaptive step |
| Adam | See below | Common default for quick convergence |
| AdamW | Adam with decoupled weight decay | Preferred over Adam with L2 for regularization |

**Adam** maintains first and second moment estimates with bias correction:

$$\mathbf{m}_t = \beta_1 \mathbf{m}_{t-1} + (1-\beta_1)\mathbf{g}_t, \qquad \mathbf{v}_t = \beta_2 \mathbf{v}_{t-1} + (1-\beta_2)\mathbf{g}_t^2$$



$$\hat{\mathbf{m}}_t = \frac{\mathbf{m}_t}{1-\beta_1^t}, \quad \hat{\mathbf{v}}_t = \frac{\mathbf{v}_t}{1-\beta_2^t}, \qquad \theta_{t} = \theta_{t-1} - \eta\,\frac{\hat{\mathbf{m}}_t}{\sqrt{\hat{\mathbf{v}}_t}+\epsilon}$$

Common defaults are $\beta_1=0.9$, $\beta_2=0.999$, $\epsilon=10^{-8}$.

**Batch size trade-offs**

| Mode | Gradient Estimate | Behavior |
| --- | --- | --- |
| Full batch | Exact | Stable but expensive, can stall in sharp minima |
| Mini-batch (typ. 16 to 512) | Noisy but unbiased | Best compute/noise trade-off, GPU-friendly |
| Stochastic (batch of 1) | Very noisy | Inefficient on modern hardware |

**Learning-rate schedules** such as step decay, cosine annealing, linear warmup followed by decay, and reduce-on-plateau commonly improve final accuracy. The learning rate is usually the single most important hyperparameter.

### Weight Initialization

Poor initialization causes activations and gradients to vanish or explode across layers. The goal is to keep signal variance roughly constant through the network.

| Scheme | Variance of Weights | Suited For |
| --- | --- | --- |
| Xavier / Glorot | $\dfrac{2}{n_{in}+n_{out}}$ | Tanh, sigmoid, linear |
| He / Kaiming | $\dfrac{2}{n_{in}}$ | ReLU and variants |
| Zeros | 0 | **Never for weights**: all units in a layer remain identical (symmetry is never broken) |

Biases are typically initialized to zero (or a small positive value for ReLU units).

### Vanishing and Exploding Gradients

Equation 2 shows that the delta at layer $l$ is a product of many factors of the form $W^\top \operatorname{diag}(\phi')$. Over $L$ layers, the gradient magnitude scales roughly like a product of per-layer gain factors. If those factors are consistently below 1, gradients **vanish**. If above 1, they **explode**.

| Problem | Symptom | Mitigations |
| --- | --- | --- |
| Vanishing gradients | Early layers barely learn, loss plateaus | ReLU-family activations, He/Xavier init, normalization layers, residual connections, gated recurrent units (LSTM/GRU) |
| Exploding gradients | Loss becomes NaN or Inf, sudden spikes | Gradient clipping, lower learning rate, normalization, careful init |
| Dying ReLU | Large fraction of units output exactly 0 | Lower learning rate, Leaky ReLU, better init, check input scaling |

Sigmoid has a maximum derivative of 0.25, so a stack of $L$ sigmoid layers can shrink gradients by up to $0.25^L$ before weight effects are considered. This is a major historical reason for the shift to ReLU.

**Gradient clipping by global norm** rescales gradients when they are too large:

$$\mathbf{g} \leftarrow \mathbf{g}\cdot\min\!\left(1,\ \frac{c}{\lVert \mathbf{g}\rVert_2}\right)$$

### Regularization and Generalization

Industrial datasets are often small relative to model capacity, so controlling overfitting is central.

| Technique | Mechanism | CPS Notes |
| --- | --- | --- |
| L2 weight decay | Penalizes $\lVert W\rVert_2^2$, shrinks weights | Default regularizer, use AdamW for correct decoupling |
| L1 | Promotes sparsity | Useful for feature selection among many sensors |
| Dropout | Randomly zeroes activations during training | Disabled at inference. Can also be used for approximate uncertainty (MC dropout) |
| Early stopping | Halt when validation loss stops improving | Cheap and effective |
| Data augmentation | Noise injection, time warping, jitter, scaling | Must preserve physical plausibility |
| Batch / Layer normalization | Normalizes activations | Batch norm behaves differently in train and eval modes and with small batches. Layer norm avoids batch dependence |
| Ensembling | Average multiple models | Improves accuracy and uncertainty, costs more compute |

**Bias-variance trade-off**: too little capacity underfits (high bias), too much overfits (high variance). Diagnose with training versus validation curves.

#### Data Splitting for Industrial Time-Series

Random splitting of sliding windows from the same run leaks information because adjacent windows are nearly identical. Safer practices:

- Split **by asset, run, or time period**, not by window.
- For deployment on new machines, hold out entire machines in validation.
- Fit scalers and feature selection **only on training data**, then apply to validation and test sets.
- Use **blocked or forward-chaining** cross-validation for temporal data.

### Data Preparation and Practical Training

#### Input Scaling

Standardize inputs to zero mean and unit variance (or min-max scale to a fixed range). Unscaled sensors with different units (e.g., temperature in hundreds, vibration in thousandths) produce ill-conditioned loss surfaces and slow or unstable training. Persist the scaler parameters with the model and apply the identical transformation at inference.

#### Class Imbalance

Faults may be 0.1% or less of samples. Options:

- **Class-weighted loss** or **focal loss** to emphasize rare classes.
- **Resampling** (oversample the minority, undersample the majority), applied to training data only.
- **Appropriate metrics**: precision, recall, F1, PR-AUC, and cost-weighted metrics. Accuracy alone is misleading, because predicting "healthy" for everything can score above 99%.
- **Threshold tuning** against the cost of missed faults versus false alarms.

#### Training Diagnostics

```mermaid
flowchart TD
    A[Observe training and validation curves] --> B{Training loss high?}
    B -- Yes --> C[Underfitting: increase capacity, train longer, tune LR, check features]
    B -- No --> D{Validation loss much higher than training?}
    D -- Yes --> E[Overfitting: more data, augmentation, dropout, weight decay, early stopping]
    D -- No --> F{Loss NaN or exploding?}
    F -- Yes --> G[Lower LR, clip gradients, check data for NaN and scale]
    F -- No --> H[Healthy: evaluate on held-out assets]
```

**Debugging checklist**

1. **Overfit a tiny batch** (e.g., 8 samples) to near-zero loss. If it cannot, there is a bug in the model, loss, or data pipeline.
2. **Gradient check** custom layers against finite differences.
3. **Inspect gradient norms and activation statistics** per layer.
4. **Verify the initial loss**: for $K$-class softmax with random init, expect roughly $\ln K$.
5. **Check label alignment** and that no future information leaks into features.
6. **Fix random seeds** and log versions for reproducibility. Note that GPU nondeterminism can still cause small run-to-run differences.

### Numerical Stability

- **Log-sum-exp trick**: compute softmax as $\dfrac{e^{z_i - \max_j z_j}}{\sum_k e^{z_k - \max_j z_j}}$ to avoid overflow.
- **Fused losses**: use `CrossEntropyLoss` (which takes raw logits) or `BCEWithLogitsLoss` instead of applying softmax or sigmoid and then a separate log. Fused versions avoid $\ln 0$.
- **Mixed precision**: float16 or bfloat16 training saves memory and time but may need **loss scaling** (float16) to prevent gradient underflow.
- **Epsilon guards**: add small constants in divisions and logarithms.

### Computational Cost and Memory

For a dense layer with $n_{in}$ inputs and $n_{out}$ outputs and batch size $B$:

| Phase | Approximate Cost |
| --- | --- |
| Forward | $2\,B\,n_{in}\,n_{out}$ FLOPs |
| Backward (input gradient + weight gradient) | roughly $2\times$ the forward cost |
| Total training step | roughly $3\times$ the forward pass |

Training memory is dominated by **cached activations** (proportional to batch size and depth), plus parameters, gradients, and optimizer state (Adam stores two extra copies of every parameter). **Gradient checkpointing** trades extra compute for lower activation memory by recomputing selected activations during the backward pass.

### Deployment Considerations for CPS and Industry 4.0

#### Edge Constraints

| Constraint | Consideration |
| --- | --- |
| Latency | Control loops and inline inspection impose hard deadlines. Measure worst-case latency, not just the average |
| Memory | Microcontrollers may offer kilobytes to a few megabytes. Model size and peak activation memory both matter |
| Compute | Prefer integer-friendly operations on low-power hardware |
| Power | Battery or energy-harvesting sensors constrain inference frequency |

#### Model Compression

- **Post-training quantization** (INT8) and **quantization-aware training** reduce size and latency, usually with modest accuracy loss that must be re-validated.
- **Pruning** removes low-importance weights or whole channels. Unstructured sparsity only helps if the runtime exploits it.
- **Knowledge distillation** trains a small student to mimic a larger teacher.
- Export to portable formats (e.g., ONNX) and runtimes suited to the target (TensorFlow Lite, ONNX Runtime, vendor NPU toolchains). Always verify numerical parity between the original and exported model.

#### Safety, Reliability, and Trust

- **Calibration**: softmax probabilities from neural networks are frequently overconfident. Apply temperature scaling or isotonic regression and evaluate with reliability diagrams and expected calibration error.
- **Out-of-distribution (OOD) and drift handling**: networks can produce confident but wrong outputs on inputs unlike the training data. Wrap them with input plausibility checks and fallbacks to deterministic rules.
- **Physical consistency**: where first-principles knowledge exists, **physics-informed** losses or constraints (e.g., conservation laws, monotonicity) can improve robustness with limited data.
- **Interpretability**: gradient-based saliency, integrated gradients, and SHAP can help engineers sanity-check which sensors drive predictions. [Inference] These attributions are approximate and can be unstable, so treat them as diagnostic aids rather than proofs of causality.
- **Verification and certification**: safety-critical uses typically keep a verified non-learned safety layer around the network.

### Case Study: Bearing Fault Classification from Vibration Features

**Setup**

- Inputs: 12 window-level features (RMS, kurtosis, crest factor, spectral band energies) from accelerometers on motors.
- Output: 3 classes (healthy, inner-race fault, outer-race fault).
- Architecture: MLP 12 → 64 → 32 → 3, ReLU hidden units, softmax output, cross-entropy loss, AdamW optimizer.
- Data: windows from 40 machines. Splits are made **by machine** (28 train, 6 validation, 6 test).

**Pipeline decisions and rationale**

| Decision | Rationale |
| --- | --- |
| Split by machine | Prevents leakage between near-duplicate windows from the same machine |
| Standardize with training-set statistics | Avoids test leakage and ensures identical scaling at inference |
| Class-weighted cross-entropy | Fault windows are a small minority |
| Early stopping on validation macro-F1 | Accuracy is misleading under imbalance |
| Temperature scaling on the validation set | Produces calibrated confidences for alarm thresholds |
| Export to ONNX, INT8 quantize, re-validate | Meets gateway latency and memory budget |

**Example: core training loop**

```python
import torch, torch.nn as nn
from sklearn.metrics import f1_score

model = nn.Sequential(
    nn.Linear(12, 64), nn.ReLU(), nn.Dropout(0.1),
    nn.Linear(64, 32), nn.ReLU(),
    nn.Linear(32, 3),                       # raw logits: CrossEntropyLoss applies log-softmax internally
)
class_weights = torch.tensor([1.0, 8.0, 8.0])   # example values from inverse class frequency
loss_fn = nn.CrossEntropyLoss(weight=class_weights)
opt = torch.optim.AdamW(model.parameters(), lr=1e-3, weight_decay=1e-2)
sched = torch.optim.lr_scheduler.ReduceLROnPlateau(opt, mode="max", factor=0.5, patience=5)

best_f1, patience, bad = 0.0, 15, 0
for epoch in range(200):
    model.train()
    for xb, yb in train_loader:             # standardized features, integer class labels
        opt.zero_grad()
        loss_fn(model(xb), yb).backward()
        opt.step()

    model.eval()
    with torch.no_grad():
        preds = torch.cat([model(xb).argmax(1) for xb, _ in val_loader])
        truth = torch.cat([yb for _, yb in val_loader])
    f1 = f1_score(truth.numpy(), preds.numpy(), average="macro")
    sched.step(f1)
    if f1 > best_f1:
        best_f1, bad = f1, 0
        torch.save(model.state_dict(), "best.pt")
    else:
        bad += 1
        if bad >= patience:
            break
```

`train_loader` and `val_loader` are assumed to be defined elsewhere.

### Network Structure and Gradient Flow (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" width="100%" role="img" aria-labelledby="bp-title">
<title id="bp-title">Forward and Backward Passes in a Two-Layer Network (svg_diagram)</title>
<rect x="0" y="0" width="860" height="340" fill="#fafafa" />
<text x="430" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Forward and Backward Passes in a Two-Layer Network (svg_diagram)</text>
<rect x="20" y="110" width="110" height="60" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="75" y="136" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Input x</text>
<text x="75" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">a(0)</text>
<rect x="190" y="110" width="130" height="60" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="255" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Linear 1</text>
<text x="255" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">z1 = W1 a0 + b1</text>
<rect x="380" y="110" width="110" height="60" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="435" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">ReLU</text>
<text x="435" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">a1 = max(0, z1)</text>
<rect x="550" y="110" width="130" height="60" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="615" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Linear 2</text>
<text x="615" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">z2 = W2 a1 + b2</text>
<rect x="740" y="110" width="100" height="60" rx="8" fill="#fce4ec" stroke="#c2185b" />
<text x="790" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Loss</text>
<text x="790" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">L(z2, y)</text>
<line x1="130" y1="130" x2="190" y2="130" stroke="#1565c0" stroke-width="2" marker-end="url(#fwd)" />
<line x1="320" y1="130" x2="380" y2="130" stroke="#1565c0" stroke-width="2" marker-end="url(#fwd)" />
<line x1="490" y1="130" x2="550" y2="130" stroke="#1565c0" stroke-width="2" marker-end="url(#fwd)" />
<line x1="680" y1="130" x2="740" y2="130" stroke="#1565c0" stroke-width="2" marker-end="url(#fwd)" />
<line x1="740" y1="152" x2="680" y2="152" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#bwd)" />
<line x1="550" y1="152" x2="490" y2="152" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#bwd)" />
<line x1="380" y1="152" x2="320" y2="152" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#bwd)" />
<line x1="190" y1="152" x2="130" y2="152" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#bwd)" />

<text x="430" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1565c0`">Forward: compute and cache z1, a1, z2, loss</text>

<text x="430" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#c62828`">Backward: delta2 = dL/dz2, dW2 = delta2 a1^T, delta1 = (W2^T delta2) * relu'(z1), dW1 = delta1 a0^T</text>

<rect x="150" y="262" width="560" height="50" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="430" y="284" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Optimizer: theta = theta - eta * grad</text>
<text x="430" y="302" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">uses dW1, db1, dW2, db2 from the backward pass</text>
</svg>

### Common Pitfalls

1. **Forgetting nonlinearities**: stacking linear layers without activations gives a linear model.
2. **Wrong output layer and loss pairing**: applying softmax and then `CrossEntropyLoss` (which already applies log-softmax) double-normalizes and degrades training.
3. **Unscaled inputs**: mixed-unit sensor data slows or destabilizes training.
4. **Data leakage**: random window splits, or scalers fitted on all data, inflate validation scores.
5. **Not clearing gradients**: gradients accumulate across iterations in PyTorch unless zeroed.
6. **Train/eval mode mistakes**: leaving dropout or batch norm in training mode during inference gives noisy, inconsistent predictions.
7. **Zero or constant initialization**: breaks symmetry-breaking and prevents learning.
8. **Relying on accuracy for imbalanced faults**: use recall, precision, F1, PR-AUC, and cost-aware thresholds.
9. **Ignoring calibration and OOD behavior**: confident wrong outputs on unseen conditions are a safety risk.
10. **Skipping the gradient check and tiny-batch overfit test** when implementing custom layers or losses.
11. **Assuming training-time performance transfers to new assets**: validate on held-out machines and operating regimes.
12. **Quantizing or exporting without re-validation**: numerical parity and accuracy must be re-verified on the target runtime.

### Key Points

- A neural network is a composition of affine maps and nonlinear activations. Nonlinearity is what gives it expressive power.
- Training minimizes a loss over data using **gradient-based optimization**, with gradients from **backpropagation**.
- Backpropagation applies the chain rule in reverse, reusing cached forward values. Its core is four equations: output delta, delta propagation, bias gradient, and weight gradient.
- For softmax with cross-entropy, sigmoid with binary cross-entropy, and linear with MSE, the output delta simplifies to $\hat{\mathbf{y}} - \mathbf{y}$.
- Initialization, activation choice, normalization, residual connections, and gradient clipping control vanishing and exploding gradients.
- Industrial data requires careful splitting (by asset or time), scaling, imbalance handling, and metrics aligned with the cost of misses and false alarms.
- Deployment to CPS demands compression, latency validation, calibration, OOD safeguards, and fallback logic.

### Conclusion

Neural network fundamentals reduce to a small set of ideas: parameterized layers, differentiable nonlinearities, a loss that encodes the task, and an efficient reverse-mode gradient computation. Understanding backpropagation at the level of the four fundamental equations makes it possible to debug training failures, implement custom components, and reason about why architectural choices such as ReLU, residual connections, and normalization work. In industrial CPS settings, these fundamentals must be paired with disciplined data handling, honest evaluation on unseen assets, and runtime safeguards, because the model's outputs ultimately drive physical processes.

### Related Topics

- Convolutional neural networks for visual inspection and 1D signal processing
- Recurrent networks, LSTM/GRU, and temporal convolutional networks for sequence data
- Transformers and attention for multivariate time-series
- Autoencoders and variational autoencoders for anomaly detection
- Regularization theory, double descent, and generalization in overparameterized models
- Second-order and quasi-Newton optimization methods
- Uncertainty quantification: Bayesian neural networks, deep ensembles, MC dropout, conformal prediction
- Physics-informed neural networks and hybrid physics-ML models
- Neural network quantization, pruning, and TinyML deployment
- Automatic differentiation internals: computation graphs, forward versus reverse mode
- Transfer learning and domain adaptation across machines and plants
- Explainable AI for industrial decision support