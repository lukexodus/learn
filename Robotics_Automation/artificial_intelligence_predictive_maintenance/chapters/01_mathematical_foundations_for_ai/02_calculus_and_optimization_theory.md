## Calculus and Optimization Theory


### Overview

Calculus and optimization theory provide the machinery by which machine learning models learn from data — translating a loss function's shape into concrete update rules for model parameters. In predictive maintenance systems, this underlies everything from training a regression model to predict remaining useful life (RUL) to tuning neural network weights that classify failure modes from vibration spectra.

### Derivatives and Gradients

**Key Points**

The derivative of a single-variable function $f(x)$ measures its instantaneous rate of change:

$$f'(x) = \lim_{h \to 0} \frac{f(x+h) - f(x)}{h}$$

For multivariate functions $f(\mathbf{x})$ where $\mathbf{x} \in \mathbb{R}^n$, the **gradient** is a vector of partial derivatives:

$$\nabla f(\mathbf{x}) = \left[\frac{\partial f}{\partial x_1}, \frac{\partial f}{\partial x_2}, \ldots, \frac{\partial f}{\partial x_n}\right]^T$$

The gradient points in the direction of steepest ascent; its negative points toward steepest descent, which is the basis of gradient-based optimization.

**Partial Derivatives — Example**

For $f(x, y) = x^2y + 3y^3$:

$$\frac{\partial f}{\partial x} = 2xy, \qquad \frac{\partial f}{\partial y} = x^2 + 9y^2$$

At the point $(2, 1)$: $\nabla f = [4, 13]^T$.

### The Chain Rule and Backpropagation

The chain rule is the foundation of training neural networks via backpropagation. For a composite function $f(g(x))$:

$$\frac{df}{dx} = \frac{df}{dg} \cdot \frac{dg}{dx}$$

For a neural network with layers $\mathbf{z}^{(1)} = W^{(1)}\mathbf{x} + \mathbf{b}^{(1)}$, $\mathbf{a}^{(1)} = \sigma(\mathbf{z}^{(1)})$, and so on, the gradient of the loss $L$ with respect to an early-layer weight $W^{(1)}$ is computed by chaining derivatives backward through every subsequent layer:

$$\frac{\partial L}{\partial W^{(1)}} = \frac{\partial L}{\partial \mathbf{a}^{(L)}} \cdot \frac{\partial \mathbf{a}^{(L)}}{\partial \mathbf{z}^{(L)}} \cdots \frac{\partial \mathbf{z}^{(1)}}{\partial W^{(1)}}$$

This is exactly how a predictive-maintenance LSTM propagates error from a failure-prediction output layer back through recurrent time steps to update early feature-extraction weights.

Below is a Mermaid diagram (fenced per specification) illustrating forward and backward passes:

```mermaid
flowchart LR
    X[Input: sensor window x] --> Z1[z1 = W1 x + b1]
    Z1 --> A1[a1 = sigma(z1)]
    A1 --> Z2[z2 = W2 a1 + b2]
    Z2 --> Y[y_hat = sigma(z2)]
    Y --> L[Loss L = loss(y_hat, y)]
    L -.dL/dy_hat.-> Y
    Y -.chain rule.-> Z2
    Z2 -.dL/dW2.-> A1
    A1 -.chain rule.-> Z1
    Z1 -.dL/dW1.-> X
```

### Gradient-Based Optimization Algorithms

**Gradient Descent**

The core update rule for minimizing a loss function $L(\theta)$ with parameters $\theta$:

$$\theta_{t+1} = \theta_t - \eta \nabla L(\theta_t)$$

where $\eta$ is the learning rate.

**Variants**

| Method | Update Characteristic | Typical Use |
| --- | --- | --- |
| Batch Gradient Descent | Uses entire dataset per step | Small datasets; stable but slow |
| Stochastic Gradient Descent (SGD) | Uses one sample per step | Large datasets; noisy but fast |
| Mini-batch SGD | Uses a small batch per step | Standard practice in deep learning |
| Momentum | Adds a velocity term accumulating past gradients | Accelerates convergence, dampens oscillation |
| Adam | Adapts per-parameter learning rates using first and second moment estimates | Default optimizer for most deep predictive-maintenance models |

**Momentum Update**

$$v_{t+1} = \beta v_t + (1-\beta)\nabla L(\theta_t)$$



$$\theta_{t+1} = \theta_t - \eta v_{t+1}$$

**Adam Update** (simplified)

$$m_t = \beta_1 m_{t-1} + (1-\beta_1)g_t, \qquad v_t = \beta_2 v_{t-1} + (1-\beta_2)g_t^2$$



$$\theta_t = \theta_{t-1} - \eta \frac{\hat{m}_t}{\sqrt{\hat{v}_t}+\epsilon}$$

where $g_t = \nabla L(\theta_{t-1})$ and $\hat{m}_t, \hat{v}_t$ are bias-corrected estimates.

[Inference] Adam is generally favored as a default starting optimizer for training deep predictive-maintenance models on noisy, high-dimensional sensor data because its per-parameter adaptive learning rates tend to handle sparse or noisy gradients well, though the best optimizer for a specific dataset is typically determined empirically rather than assumed.

### Convexity and Critical Points

A function is **convex** if the line segment between any two points on its graph lies above the graph itself, formally:

$$f(\lambda x_1 + (1-\lambda)x_2) \leq \lambda f(x_1) + (1-\lambda)f(x_2), \quad \forall \lambda \in [0,1]$$

Convex functions have a single global minimum, making optimization guaranteed to converge (e.g., ordinary least squares, logistic regression loss). Neural network loss landscapes are generally **non-convex**, containing local minima, saddle points, and plateaus.

**Critical Points** occur where $\nabla f(\mathbf{x}) = 0$. The **Hessian matrix** (second-order partial derivatives) determines the nature of a critical point:

$$H_{ij} = \frac{\partial^2 f}{\partial x_i \partial x_j}$$

- Positive definite $H$ → local minimum
- Negative definite $H$ → local maximum
- Indefinite $H$ (mixed eigenvalue signs) → saddle point

[Unverified] The relative prevalence of saddle points versus true local minima in high-dimensional neural network loss surfaces is an area of active empirical study, and specific claims about their ratio depend on the architecture and dataset in question.

Below is an SVG diagram illustrating a loss landscape with a local minimum, saddle point, and global minimum:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 240">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Loss Landscape Cross-Section (svg_diagram)</text>
<line x1="30" y1="200" x2="430" y2="200" stroke="#999" stroke-width="1" />
<path d="M 30 150 Q 80 60 130 150 Q 180 190 230 100 Q 280 40 330 130 Q 370 170 410 90" fill="none" stroke="#4a90d9" stroke-width="2.5" />
<circle cx="130" cy="150" r="4" fill="#e08a2f" />
<text x="105" y="170" font-family="sans-serif" font-size="11" fill="#c0691a">local min</text>
<circle cx="230" cy="100" r="4" fill="#c0392b" />
<text x="205" y="90" font-family="sans-serif" font-size="11" fill="#c0392b">saddle point</text>
<circle cx="330" cy="130" r="4" fill="#27ae60" />
<text x="300" y="150" font-family="sans-serif" font-size="11" fill="#1e8449">local min</text>
<circle cx="410" cy="90" r="5" fill="#8e44ad" />
<text x="360" y="75" font-family="sans-serif" font-size="11" fill="#8e44ad">global min region</text>
</svg>

### Constrained Optimization

**Lagrange Multipliers**

For minimizing $f(\mathbf{x})$ subject to equality constraint $g(\mathbf{x}) = 0$, the Lagrangian is:

$$\mathcal{L}(\mathbf{x}, \lambda) = f(\mathbf{x}) - \lambda g(\mathbf{x})$$

Setting $\nabla_{\mathbf{x}}\mathcal{L} = 0$ and $\nabla_\lambda \mathcal{L} = 0$ yields the solution. This underlies Support Vector Machines (maximizing margin subject to classification constraints), which can be applied to binary fault/no-fault classification tasks.

**KKT Conditions** extend Lagrange multipliers to inequality constraints, used in optimization problems where sensor-derived features must satisfy physical bounds (e.g., temperature cannot be negative in Kelvin-based sensor models).

### Regularization as Optimization

Regularization modifies the objective function to penalize model complexity:

$$L_{\text{reg}}(\theta) = L(\theta) + \lambda R(\theta)$$

- **L2 (Ridge)**: $R(\theta) = |\theta|_2^2$ — shrinks weights smoothly, useful when many correlated sensor features exist.
- **L1 (Lasso)**: $R(\theta) = |\theta|_1$ — induces sparsity, effectively performing sensor/feature selection.

The regularized gradient becomes:

$$\nabla L_{\text{reg}}(\theta) = \nabla L(\theta) + \lambda \nabla R(\theta)$$

For L2: $\nabla R(\theta) = 2\theta$. For L1, the subgradient is $\text{sign}(\theta)$ at nonzero points (L1 is non-differentiable at $\theta=0$).

### Worked Example: Gradient Descent on a Simple RUL Model

Consider a linear degradation model predicting remaining useful life from a single sensor feature $x$ (e.g., cumulative vibration energy): $\hat{y} = wx + b$, with mean squared error loss over $m$ samples:

$$L(w,b) = \frac{1}{m}\sum_{i=1}^m (wx_i + b - y_i)^2$$

Gradients:

$$\frac{\partial L}{\partial w} = \frac{2}{m}\sum_{i=1}^m x_i(wx_i+b-y_i), \qquad \frac{\partial L}{\partial b} = \frac{2}{m}\sum_{i=1}^m (wx_i+b-y_i)$$

**Example**

Given $x = [1, 2, 3]$, $y = [2, 4, 5]$ (true RUL in arbitrary units), and initial $w=0, b=0$, $\eta = 0.1$:

- Predictions: $\hat{y} = [0,0,0]$; errors: $[-2,-4,-5]$
- $\partial L/\partial w = \frac{2}{3}(1(-2)+2(-4)+3(-5)) = \frac{2}{3}(-25) \approx -16.67$
- $\partial L/\partial b = \frac{2}{3}(-2-4-5) = \frac{2}{3}(-11) \approx -7.33$
- Update: $w \leftarrow 0 - 0.1(-16.67) = 1.667$, $b \leftarrow 0 - 0.1(-7.33) = 0.733$

Repeating this update iteratively converges $w, b$ toward values minimizing squared error, illustrating the mechanics underlying more complex neural network training.

### Common Pitfalls

- **Learning rate too high**: causes divergence or oscillation around the minimum instead of convergence.
- **Learning rate too low**: causes impractically slow convergence, wasting compute on training predictive-maintenance models over large sensor datasets.
- **Vanishing/exploding gradients**: in deep or recurrent networks, repeated multiplication through the chain rule can shrink gradients toward zero or blow them up, motivating architectures like LSTM gating mechanisms and techniques like gradient clipping.
- **Assuming convexity**: applying closed-form or convex-optimization intuition to non-convex deep learning loss surfaces can lead to incorrect assumptions about guaranteed global convergence.

**Related Topics**

- Linear Algebra for Machine Learning
- Probability and Statistics for Machine Learning
- Backpropagation and Automatic Differentiation
- Loss Function Design for Predictive Maintenance
- Hyperparameter Tuning and Learning Rate Scheduling
- Numerical Optimization Methods (Newton's Method, Quasi-Newton/L-BFGS)