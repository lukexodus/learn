## Multivariable Calculus and Gradient-Based Reasoning


### Scalar Fields and Partial Derivatives

A scalar field $f: \mathbb{R}^n \to \mathbb{R}$ maps a vector input to a single scalar output — e.g., a cost function over robot joint angles, or a loss function over neural network weights. The **partial derivative** $\frac{\partial f}{\partial x_i}$ measures the rate of change of $f$ with respect to $x_i$ while holding all other variables fixed.

**Key Points**

- Partial derivatives are computed using standard single-variable differentiation rules, treating all other variables as constants.
- Higher-order partials (e.g., $\frac{\partial^2 f}{\partial x_i \partial x_j}$) measure curvature and cross-sensitivity between variables.
- **Clairaut's theorem**: for functions with continuous second partial derivatives, mixed partials commute: $\frac{\partial^2 f}{\partial x_i \partial x_j} = \frac{\partial^2 f}{\partial x_j \partial x_i}$.

**Example**

For $f(x,y) = x^2y + 3y^3$:

$\frac{\partial f}{\partial x} = 2xy$, $\frac{\partial f}{\partial y} = x^2 + 9y^2$

### The Gradient

The gradient collects all partial derivatives into a vector:

$$\nabla f(x) = \begin{bmatrix} \frac{\partial f}{\partial x_1} \\ \vdots \\ \frac{\partial f}{\partial x_n} \end{bmatrix}$$

**Key Points**

- $\nabla f$ points in the direction of **steepest ascent** of $f$ at a given point; $-\nabla f$ points in the direction of steepest descent — the foundation of gradient descent optimization used to train neural networks and tune robot controllers.
- The magnitude $\|\nabla f\|$ indicates how steep that ascent is; $\nabla f = 0$ marks a critical point (local min, max, or saddle).
- The **directional derivative** of $f$ in unit direction $\hat{u}$ is $D_{\hat{u}}f = \nabla f \cdot \hat{u}$, giving the rate of change along any arbitrary direction, not just the axes.
- Gradients are orthogonal to level curves/surfaces of $f$ — a geometric fact used in constrained optimization (e.g., Lagrange multipliers align the gradients of the objective and constraint).

**Example**

For $f(x,y) = x^2 + y^2$ (a paraboloid), $\nabla f = [2x, 2y]^T$. At $(1,1)$, $\nabla f = [2,2]^T$, pointing radially outward — the direction of fastest increase away from the minimum at the origin.

### The Jacobian Matrix

For a vector-valued function $F: \mathbb{R}^n \to \mathbb{R}^m$, the Jacobian $J$ is an $m \times n$ matrix of all first-order partial derivatives:

$$J_{ij} = \frac{\partial F_i}{\partial x_j}$$

**Key Points**

- The Jacobian is the multivariable generalization of the derivative — it gives the best local linear approximation of $F$ near a point.
- In robotics, the **manipulator Jacobian** maps joint velocities $\dot{q}$ to end-effector velocity: $\dot{x} = J(q)\dot{q}$. When $J$ loses rank (i.e., $\det(J) = 0$ for square Jacobians), the robot is at a kinematic singularity, losing a degree of freedom in Cartesian motion.
- Inverting (or pseudo-inverting, when non-square) the Jacobian solves inverse kinematics: $\dot{q} = J^{-1}\dot{x}$ or $\dot{q} = J^{+}\dot{x}$ using the Moore-Penrose pseudoinverse when $J$ is not square.
- In computer vision, the Jacobian of a camera projection function with respect to 3D point coordinates and camera parameters underlies bundle adjustment and visual servoing.

### The Hessian Matrix and Curvature

The Hessian is the matrix of second-order partial derivatives of a scalar field:

$$H_{ij} = \frac{\partial^2 f}{\partial x_i \partial x_j}$$

**Key Points**

- The Hessian is symmetric (given continuous second partials), and describes local curvature — how the gradient itself changes.
- **Second-order optimality conditions**: at a critical point ($\nabla f = 0$), if $H$ is positive definite, the point is a local minimum; if negative definite, a local maximum; if indefinite (mixed positive/negative eigenvalues), it is a saddle point.
- Newton's method for optimization uses the Hessian to take curvature-aware steps: $x_{k+1} = x_k - H^{-1}\nabla f(x_k)$, converging faster than plain gradient descent near a minimum but at higher per-step computational cost ($O(n^3)$ for inversion vs. $O(n)$ for gradient-only methods).
- In large-scale machine learning, the full Hessian is often intractable to compute; quasi-Newton methods (e.g., L-BFGS) approximate it using gradient history.

### The Chain Rule in Multiple Variables

For composed functions $z = f(g(x))$ where $g: \mathbb{R}^n \to \mathbb{R}^m$ and $f: \mathbb{R}^m \to \mathbb{R}$:

$$\nabla_x z = J_g^T \nabla_g f$$

**Key Points**

- This is the mathematical basis of **backpropagation** in neural networks: gradients of the loss with respect to early-layer weights are computed by chaining Jacobians backward through each layer.
- Each layer in a computational graph contributes a local Jacobian (or gradient, for scalar outputs); the chain rule composes these via matrix-vector products, propagating error signals from output to input.
- Computational efficiency of backpropagation relies on reverse-mode automatic differentiation: computing $J^Tv$ (vector-Jacobian products) is far cheaper than forming the full Jacobian explicitly, which is why deep learning frameworks (PyTorch, TensorFlow) never materialize full Jacobians for scalar losses.

### Gradient-Based Optimization Algorithms

**Key Points**

- **Batch gradient descent**: $x_{k+1} = x_k - \alpha \nabla f(x_k)$, using the full dataset's gradient each step. Guaranteed to converge for convex $f$ with appropriately small learning rate $\alpha$, but expensive per iteration on large datasets.
- **Stochastic Gradient Descent (SGD)**: approximates $\nabla f$ using a single sample or mini-batch, trading gradient accuracy for iteration speed — standard in training large neural networks.
- **Momentum**: accumulates a moving average of past gradients, $v_{k+1} = \beta v_k + (1-\beta)\nabla f(x_k)$, $x_{k+1} = x_k - \alpha v_{k+1}$, damping oscillation in narrow curved valleys of the loss landscape.
- **Adam optimizer**: combines momentum with per-parameter adaptive learning rates using running estimates of first and second gradient moments — widely used as a default optimizer in deep learning due to fast, robust convergence across diverse architectures. [Unverified] Relative performance versus plain SGD with momentum is architecture- and task-dependent, with some published results favoring SGD for final generalization on certain vision tasks.
- **Learning rate selection**: too large causes divergence or oscillation; too small causes slow convergence or getting stuck in shallow local structure. Learning rate schedules (decay, warmup, cyclical) address this practically.

### Constrained Optimization: Lagrange Multipliers

For minimizing $f(x)$ subject to $g(x) = 0$, the method of Lagrange multipliers introduces $\lambda$ and solves:

$$\nabla f(x) = \lambda \nabla g(x)$$

**Key Points**

- Geometrically, at the constrained optimum, the gradient of the objective is parallel to the gradient of the constraint — the level curves of $f$ are tangent to the constraint surface.
- Extends to multiple constraints via the Lagrangian $\mathcal{L}(x,\lambda) = f(x) - \sum_i \lambda_i g_i(x)$, and to inequality constraints via the Karush-Kuhn-Tucker (KKT) conditions, foundational to support vector machines and constrained robot trajectory optimization (e.g., respecting joint limits or obstacle avoidance).

### Vector Calculus Operators (Divergence, Curl)

While less central to standard ML pipelines, these appear in physics-based robotics (fluid/soft-body simulation, potential field path planning):

- **Divergence**: $\nabla \cdot F = \sum_i \frac{\partial F_i}{\partial x_i}$, measuring net outward flux — used in potential field methods to identify sources/sinks in artificial navigation fields.
- **Curl** (3D): $\nabla \times F$, measuring local rotation of a vector field.

### Diagram: Gradient Descent on a Loss Surface (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 320">
<text x="250" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Gradient Descent on a Loss Surface (svg_diagram)</text>
<ellipse cx="250" cy="180" rx="220" ry="110" fill="none" stroke="#ccc" stroke-width="1.5" />
<ellipse cx="250" cy="180" rx="170" ry="85" fill="none" stroke="#ccc" stroke-width="1.5" />
<ellipse cx="250" cy="180" rx="120" ry="60" fill="none" stroke="#ccc" stroke-width="1.5" />
<ellipse cx="250" cy="180" rx="70" ry="35" fill="none" stroke="#ccc" stroke-width="1.5" />
<circle cx="250" cy="180" r="4" fill="#2166ac" />
<text x="258" y="178" font-size="12" fill="#2166ac">minimum (nabla f = 0)</text>
<circle cx="440" cy="120" r="5" fill="#b2182b" />
<text x="400" y="105" font-size="11" fill="#b2182b">x0</text>
<line x1="440" y1="120" x2="380" y2="145" stroke="#b2182b" stroke-width="2" marker-end="url(#arrowd)" />
<circle cx="380" cy="145" r="4" fill="#b2182b" />
<line x1="380" y1="145" x2="320" y2="160" stroke="#b2182b" stroke-width="2" marker-end="url(#arrowd)" />
<circle cx="320" cy="160" r="4" fill="#b2182b" />
<line x1="320" y1="160" x2="275" y2="172" stroke="#b2182b" stroke-width="2" marker-end="url(#arrowd)" />
<circle cx="275" cy="172" r="4" fill="#b2182b" />
<text x="330" y="280" font-size="12" fill="#333">Each step: x_(k+1) = x_k - alpha * grad f(x_k)</text>
</svg>

### Diagram: Backpropagation Chain Rule Flow

```mermaid
flowchart LR
    X["Input x"] --> L1["Layer 1: z1 = W1 x + b1"]
    L1 --> A1["Activation a1 = sigma(z1)"]
    A1 --> L2["Layer 2: z2 = W2 a1 + b2"]
    L2 --> Loss["Loss L(z2, y)"]
    Loss -.dL/dz2.-> L2
    L2 -.dL/da1 = W2^T * dL/dz2.-> A1
    A1 -.dL/dz1 = dL/da1 elementwise sigma'.-> L1
    L1 -.dL/dW1 = dL/dz1 * x^T.-> X
```

### Computational Considerations

- Analytical gradients should be verified against numerical gradients (finite differences: $\frac{f(x+h)-f(x-h)}{2h}$) when implementing custom differentiable functions, since sign errors or missed chain-rule terms are common and silent failure modes.
- Automatic differentiation (autograd) libraries compute exact derivatives (to floating-point precision) via computational graphs, avoiding the approximation error of finite differences and the manual derivation burden of symbolic differentiation.
- Vanishing and exploding gradients arise from repeated multiplication of Jacobians across many layers/timesteps; this motivates architectural choices such as residual connections and gated recurrent units, and normalization techniques such as gradient clipping.

**Related Topics**

- Automatic differentiation: forward-mode vs. reverse-mode
- Convex optimization and convexity certificates
- Newton's method and quasi-Newton (BFGS/L-BFGS) methods
- Robot manipulator Jacobians and inverse kinematics
- Backpropagation through time (RNNs) and vanishing gradients
- KKT conditions and constrained trajectory optimization
- Taylor series expansion for local function approximation
- Loss landscape geometry in deep learning