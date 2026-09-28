## Multivariate Calculus and Gradient Methods


### Overview

Multivariate calculus extends single-variable calculus to functions of many variables — the natural setting for machine learning, where loss functions depend on thousands to millions of parameters simultaneously. Gradient methods use this multivariate structure to iteratively navigate high-dimensional loss surfaces toward minima, forming the computational core of training predictive maintenance models on multi-sensor time-series data.

### Partial Derivatives and the Gradient Vector

**Key Points**

For a scalar function of $n$ variables $f(\mathbf{x}) = f(x_1, x_2, \ldots, x_n)$, the partial derivative with respect to $x_i$ treats all other variables as constant:

$$\frac{\partial f}{\partial x_i} = \lim_{h \to 0} \frac{f(x_1, \ldots, x_i+h, \ldots, x_n) - f(x_1, \ldots, x_i, \ldots, x_n)}{h}$$

The gradient collects all partial derivatives into a vector:

$$\nabla f(\mathbf{x}) = \begin{bmatrix} \frac{\partial f}{\partial x_1} \\ \frac{\partial f}{\partial x_2} \\ \vdots \\ \frac{\partial f}{\partial x_n} \end{bmatrix}$$

The gradient always points in the direction of steepest increase of $f$, and its magnitude $|\nabla f|$ indicates how steep that increase is.

**Example**

For $f(x_1, x_2, x_3) = x_1^2x_2 + \sin(x_3) + 3x_2x_3$, representing a hypothetical combination of three normalized sensor readings feeding a scoring function:

$$\frac{\partial f}{\partial x_1} = 2x_1x_2, \quad \frac{\partial f}{\partial x_2} = x_1^2 + 3x_3, \quad \frac{\partial f}{\partial x_3} = \cos(x_3) + 3x_2$$

### The Jacobian Matrix

For a vector-valued function $\mathbf{f}: \mathbb{R}^n \to \mathbb{R}^m$, the Jacobian generalizes the gradient to multiple outputs:

$$J = \begin{bmatrix} \frac{\partial f_1}{\partial x_1} & \cdots & \frac{\partial f_1}{\partial x_n} \\ \vdots & \ddots & \vdots \\ \frac{\partial f_m}{\partial x_1} & \cdots & \frac{\partial f_m}{\partial x_n} \end{bmatrix} \in \mathbb{R}^{m \times n}$$

Each row is the gradient of one output component. In a neural network layer $\mathbf{z} = W\mathbf{x} + \mathbf{b}$, the Jacobian of $\mathbf{z}$ with respect to $\mathbf{x}$ is simply $W$ itself — a fact used repeatedly during backpropagation through multi-output layers, such as a network simultaneously predicting failure probability across several machine components.

### The Hessian Matrix and Second-Order Information

The Hessian is the matrix of second partial derivatives:

$$H_{ij} = \frac{\partial^2 f}{\partial x_i \partial x_j}$$

For functions with continuous second derivatives, $H$ is symmetric (Clairaut's theorem: $\frac{\partial^2 f}{\partial x_i \partial x_j} = \frac{\partial^2 f}{\partial x_j \partial x_i}$). The Hessian's eigenvalues characterize the local curvature of the loss surface:

- All positive eigenvalues → locally convex bowl (local minimum)
- All negative eigenvalues → local maximum
- Mixed signs → saddle point

[Inference] Because computing and inverting the full Hessian scales as $O(n^2)$ to $O(n^3)$ in the number of parameters, it is generally considered impractical for large neural networks with millions of parameters, which is why most deep learning optimizers rely on first-order gradient information or diagonal/low-rank curvature approximations instead of the exact Hessian.

### Directional Derivatives and Steepest Descent

The directional derivative of $f$ at $\mathbf{x}$ in the direction of unit vector $\mathbf{u}$ is:

$$D_{\mathbf{u}}f(\mathbf{x}) = \nabla f(\mathbf{x}) \cdot \mathbf{u}$$

This is maximized when $\mathbf{u}$ points in the same direction as $\nabla f(\mathbf{x})$, and minimized (most negative) when $\mathbf{u} = -\nabla f(\mathbf{x})/|\nabla f(\mathbf{x})|$ — the formal justification for why gradient descent moves opposite to the gradient direction.

Below is an SVG diagram showing gradient descent trajectory on a contour plot of a two-parameter loss surface:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 440 260">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Gradient Descent on Contour Plot (svg_diagram)</text>
<ellipse cx="220" cy="150" rx="180" ry="90" fill="none" stroke="#c7d9ec" stroke-width="1.5" />
<ellipse cx="220" cy="150" rx="140" ry="70" fill="none" stroke="#a9c6e8" stroke-width="1.5" />
<ellipse cx="220" cy="150" rx="100" ry="50" fill="none" stroke="#7fa8d9" stroke-width="1.5" />
<ellipse cx="220" cy="150" rx="60" ry="30" fill="none" stroke="#4a7fc0" stroke-width="1.5" />
<ellipse cx="220" cy="150" rx="20" ry="10" fill="none" stroke="#1e4d8c" stroke-width="1.5" />
<circle cx="220" cy="150" r="3" fill="#1e4d8c" />
<text x="225" y="145" font-family="sans-serif" font-size="11" fill="#1e4d8c">minimum</text>
<path d="M 380 60 L 320 85 L 275 105 L 245 125 L 228 140" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="4,3" marker-end="url(#arrow2)" />
<circle cx="380" cy="60" r="4" fill="#c0392b" />
<text x="330" y="50" font-family="sans-serif" font-size="11" fill="#c0392b">start (theta_0)</text>
</svg>

### Taylor Series Expansion for Optimization

The second-order Taylor expansion of $f$ around point $\mathbf{x}_0$:

$$f(\mathbf{x}) \approx f(\mathbf{x}_0) + \nabla f(\mathbf{x}_0)^T(\mathbf{x}-\mathbf{x}_0) + \frac{1}{2}(\mathbf{x}-\mathbf{x}_0)^T H(\mathbf{x}_0)(\mathbf{x}-\mathbf{x}_0)$$

This approximation underlies **Newton's Method**, which uses curvature information for faster convergence:

$$\mathbf{x}_{t+1} = \mathbf{x}_t - H^{-1}(\mathbf{x}_t)\nabla f(\mathbf{x}_t)$$

Unlike plain gradient descent, which uses only first-order (linear) information, Newton's method accounts for curvature, often converging in fewer iterations near the minimum, at the cost of requiring the (expensive) Hessian inverse.

### Quasi-Newton Methods

To avoid the $O(n^3)$ cost of Hessian inversion, quasi-Newton methods approximate $H^{-1}$ iteratively using only gradient evaluations:

- **BFGS**: builds a dense approximation of $H^{-1}$ updated at each step using rank-two updates from consecutive gradient differences.
- **L-BFGS** (Limited-memory BFGS): stores only a small number of recent gradient/position vector pairs rather than the full approximation matrix, making it feasible for models with thousands of parameters — commonly used in classical ML libraries for training moderately sized models such as logistic regression classifiers for binary fault detection.

### Multivariate Chain Rule

For $f(\mathbf{g}(\mathbf{x}))$ where $\mathbf{g}: \mathbb{R}^n \to \mathbb{R}^m$ and $f: \mathbb{R}^m \to \mathbb{R}$:

$$\nabla_{\mathbf{x}} f = J_{\mathbf{g}}^T \nabla_{\mathbf{g}} f$$

where $J_{\mathbf{g}}$ is the Jacobian of $\mathbf{g}$. This matrix form of the chain rule is precisely what automatic differentiation frameworks (PyTorch autograd, TensorFlow GradientTape) implement internally when backpropagating gradients through a deep network's layered composition of functions.

Below is a Mermaid diagram (fenced per specification) illustrating multivariable computation graph and reverse-mode differentiation:

```mermaid
flowchart TD
    X1[x1: temperature] --> G1[g1 = x1 * x2]
    X2[x2: vibration] --> G1
    X2 --> G2[g2 = sin(x3)]
    X3[x3: pressure] --> G2
    G1 --> F[f = g1 + g2]
    G2 --> F
    F -.reverse mode: df/dg1, df/dg2.-> G1
    F -.reverse mode.-> G2
    G1 -.chain rule: df/dx1, df/dx2.-> X1
    G1 -.chain rule.-> X2
    G2 -.chain rule: df/dx3.-> X3
```

### Constrained Multivariate Optimization

For minimizing $f(\mathbf{x})$ subject to $g_i(\mathbf{x}) \le 0$ and $h_j(\mathbf{x}) = 0$, the Karush-Kuhn-Tucker (KKT) conditions generalize Lagrange multipliers:

$$\nabla f(\mathbf{x}^*) + \sum_i \mu_i \nabla g_i(\mathbf{x}^*) + \sum_j \lambda_j \nabla h_j(\mathbf{x}^*) = 0$$

with complementary slackness $\mu_i g_i(\mathbf{x}^*) = 0$ and $\mu_i \ge 0$. These conditions formalize optimality for constrained problems such as maximum-margin classifiers used in fault-type classification, where predictions must respect physically meaningful bounds on sensor-derived features.

### Worked Example: Gradient of a Multivariate Loss

Consider a two-parameter linear model predicting equipment temperature rise from load $x_1$ and ambient temperature $x_2$: $\hat{y} = w_1x_1 + w_2x_2 + b$, with squared error loss for a single sample:

$$L(w_1, w_2, b) = (w_1x_1 + w_2x_2 + b - y)^2$$

Gradient with respect to all three parameters:

$$\nabla L = \begin{bmatrix} \frac{\partial L}{\partial w_1} \\ \frac{\partial L}{\partial w_2} \\ \frac{\partial L}{\partial b} \end{bmatrix} = 2(w_1x_1+w_2x_2+b-y)\begin{bmatrix} x_1 \\ x_2 \\ 1 \end{bmatrix}$$

**Example**

Given $x_1 = 3$, $x_2 = 2$, $y = 10$, and current parameters $w_1=1, w_2=1, b=0$:

- Prediction: $\hat{y} = 3+2+0 = 5$; error $= 5-10 = -5$
- $\nabla L = 2(-5)[3, 2, 1]^T = [-30, -20, -10]^T$

With learning rate $\eta = 0.01$: $w_1 \leftarrow 1 - 0.01(-30) = 1.3$, $w_2 \leftarrow 1.2$, $b \leftarrow 0.1$ — a single gradient step moving all three parameters simultaneously based on their partial derivatives.

### Common Pitfalls

- **Confusing gradient and Jacobian**: the gradient applies only to scalar-valued functions; multi-output functions require the Jacobian, and conflating the two leads to dimension mismatches in manual derivations.
- **Ignoring non-differentiability**: functions with kinks (e.g., ReLU activation at zero, L1 penalty at zero) require subgradients rather than classical derivatives at those points.
- **Saddle point stagnation**: in high-dimensional non-convex loss surfaces, plain gradient descent can slow dramatically near saddle points where the gradient magnitude is small despite not being at a true minimum; momentum-based and adaptive methods help escape these regions.
- **Numerical instability in second-order methods**: explicit Hessian computation and inversion can be ill-conditioned for loss surfaces with highly anisotropic curvature, common when sensor features have vastly different scales.

**Related Topics**

- Linear Algebra for Machine Learning
- Calculus and Optimization Theory
- Backpropagation and Automatic Differentiation
- Convex Optimization and Duality Theory
- Numerical Methods for Large-Scale Optimization
- Second-Order and Quasi-Newton Optimization Methods