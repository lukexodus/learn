## Numerical Methods and Computational Stability


### Overview

Numerical methods bridge the gap between exact mathematical formulations and their practical execution on finite-precision computers. Machine learning systems for predictive maintenance run on floating-point hardware, process large volumes of streaming sensor data, and train models via iterative numerical algorithms — all of which are subject to rounding error, ill-conditioning, and convergence failure if numerical stability is not explicitly considered.

### Floating-Point Representation and Rounding Error

**Key Points**

Computers represent real numbers using finite-precision floating-point formats (commonly IEEE 754 single-precision `float32` or double-precision `float64`), expressed as:

$$x = \pm(1.b_1b_2\ldots b_p)_2 \times 2^e$$

where $p$ is the number of mantissa bits and $e$ the exponent. This representation introduces **rounding error**: only a finite subset of real numbers can be represented exactly, and every arithmetic operation potentially introduces a small error bounded by machine epsilon $\epsilon_{\text{mach}}$ (approximately $1.19 \times 10^{-7}$ for float32, $2.22 \times 10^{-16}$ for float64).

**Machine Epsilon**

$$\epsilon_{\text{mach}} = \min\{\epsilon > 0 : \text{fl}(1+\epsilon) \neq 1\}$$

This defines the smallest relative difference the format can distinguish from zero, directly bounding the precision of any accumulated sensor-data computation, such as a running sum of vibration samples over a long monitoring period.

### Sources of Numerical Error

| Error Type | Description | Predictive Maintenance Example |
| --- | --- | --- |
| Rounding error | Loss of precision from finite representation | Accumulated drift in long-running sensor aggregation |
| Truncation error | Approximating an infinite process with a finite one | Finite-difference approximation of derivative for vibration velocity from displacement |
| Catastrophic cancellation | Subtracting nearly equal large numbers, amplifying relative error | Computing small residuals between near-identical large sensor baseline values |
| Overflow/underflow | Values exceeding representable range | Exponential terms in Weibull likelihoods for very large or very small time values |

**Catastrophic Cancellation — Example**

Computing the variance via the naive formula $\text{Var}(X) = E[X^2] - (E[X])^2$ can suffer catastrophic cancellation when $E[X^2]$ and $(E[X])^2$ are both large and close in value — common when sensor readings have a large mean and small variance (e.g., temperature readings clustered around 350°C with only 0.1°C fluctuation). The numerically stable alternative is Welford's online algorithm, which updates mean and variance incrementally without ever computing the large intermediate products directly:

$$\delta = x_n - \bar{x}_{n-1}, \qquad \bar{x}_n = \bar{x}_{n-1} + \frac{\delta}{n}, \qquad M_{2,n} = M_{2,n-1} + \delta(x_n - \bar{x}_n)$$

with $\text{Var} = M_{2,n}/(n-1)$. [Fact] Welford's algorithm is a standard method for numerically stable streaming variance computation and is used internally by libraries such as NumPy in certain reduction paths precisely to avoid the cancellation error of the naive two-pass formula.

### Conditioning and Sensitivity

The **condition number** of a problem measures how sensitive its output is to small perturbations in input. For a matrix $A$, the condition number with respect to the $L_2$ norm is:

$$\kappa(A) = |A|_2 |A^{-1}|_2 = \frac{\sigma_{\max}(A)}{\sigma_{\min}(A)}$$

where $\sigma_{\max}, \sigma_{\min}$ are the largest and smallest singular values. A matrix with $\kappa(A) \gg 1$ is **ill-conditioned**: small input perturbations (e.g., sensor noise) produce disproportionately large changes in the solution.

**Relevance to Predictive Maintenance**

Solving the normal equations $\hat{\mathbf{w}} = (X^TX)^{-1}X^T\mathbf{y}$ for a linear regression model becomes numerically unstable when $X$ has highly correlated sensor-feature columns (e.g., two vibration sensors mounted close together measuring nearly identical signals), since $X^TX$ becomes ill-conditioned or near-singular. [Inference] In such cases, techniques like ridge regularization (adding $\lambda I$ to $X^TX$) or solving via QR/SVD decomposition rather than explicit matrix inversion are generally preferred because they improve numerical stability, though the appropriate remedy depends on the specific degree and structure of the collinearity present.

### Stability vs. Accuracy of Algorithms

An algorithm is **numerically stable** if small input perturbations or rounding errors introduced during computation do not lead to disproportionately large errors in the output — a property of the algorithm, distinct from the conditioning of the underlying mathematical problem itself (which is fixed regardless of algorithm choice).

**Example: Solving Linear Systems**

For $A\mathbf{x} = \mathbf{b}$:

- **Gaussian elimination without pivoting** can be numerically unstable if small pivot elements are encountered, amplifying rounding error.
- **Gaussian elimination with partial pivoting** (swapping rows to use the largest available pivot) is the standard numerically stable variant used in practice.
- **QR decomposition** and **SVD-based solving** are generally more numerically robust than direct inversion, particularly for ill-conditioned or overdetermined systems common in sensor-regression problems with many correlated features.

Below is an SVG diagram illustrating how a well-conditioned versus ill-conditioned problem responds to input perturbation:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 240">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Conditioning: Sensitivity to Input Perturbation (svg_diagram)</text>
<line x1="40" y1="200" x2="220" y2="200" stroke="#333" stroke-width="1" />
<line x1="40" y1="200" x2="40" y2="50" stroke="#333" stroke-width="1" />
<text x="70" y="220" font-family="sans-serif" font-size="10">Well-conditioned</text>
<circle cx="90" cy="150" r="4" fill="#1e4d8c" />
<circle cx="95" cy="145" r="4" fill="#1e4d8c" fill-opacity="0.5" />
<text x="60" y="130" font-family="sans-serif" font-size="9" fill="#1e4d8c">small input change</text>
<text x="60" y="115" font-family="sans-serif" font-size="9" fill="#1e4d8c">-&gt; small output change</text>
<line x1="250" y1="200" x2="430" y2="200" stroke="#333" stroke-width="1" />
<line x1="250" y1="200" x2="250" y2="50" stroke="#333" stroke-width="1" />
<text x="280" y="220" font-family="sans-serif" font-size="10">Ill-conditioned</text>
<circle cx="300" cy="150" r="4" fill="#c0392b" />
<circle cx="380" cy="65" r="4" fill="#c0392b" fill-opacity="0.5" />
<line x1="300" y1="150" x2="380" y2="65" stroke="#c0392b" stroke-dasharray="3,3" />
<text x="290" y="130" font-family="sans-serif" font-size="9" fill="#c0392b">small input change</text>
<text x="300" y="50" font-family="sans-serif" font-size="9" fill="#c0392b">-&gt; large output change</text>
</svg>

### Iterative Methods and Convergence

Many ML training and numerical solving procedures are iterative rather than direct, requiring convergence analysis:

**Convergence Rate Classification**

$$\text{Linear:} \quad |e_{k+1}| \le C|e_k|, \; 0<C<1$$



$$\text{Quadratic:} \quad |e_{k+1}| \le C|e_k|^2$$

where $e_k$ is the error at iteration $k$. Newton's method exhibits quadratic convergence near a solution, while plain gradient descent typically exhibits linear convergence — meaning Newton's method requires far fewer iterations near convergence, at the cost of higher per-iteration expense (Hessian computation).

**Stopping Criteria**

Practical iterative algorithms (gradient descent, Newton's method, EM algorithm for parameter estimation) require numerically sound stopping criteria, typically combining:

- Absolute tolerance: $|f(\mathbf{x}_{k+1}) - f(\mathbf{x}_k)| < \epsilon_{\text{abs}}$
- Relative tolerance: $|f(\mathbf{x}_{k+1}) - f(\mathbf{x}_k)| / |f(\mathbf{x}_k)| < \epsilon_{\text{rel}}$
- Gradient norm threshold: $|\nabla f(\mathbf{x}_k)| < \epsilon_{\text{grad}}$
- Maximum iteration cap, to guarantee termination even without full convergence

### Numerical Stability in Neural Network Training

**Vanishing and Exploding Gradients**

In deep or recurrent networks, the chain rule multiplies many partial derivatives together. If these terms are consistently $<1$ in magnitude, gradients shrink exponentially with depth (vanishing); if consistently $>1$, they grow exponentially (exploding):

$$\frac{\partial L}{\partial W^{(1)}} = \prod_{l=2}^{L} \frac{\partial \mathbf{a}^{(l)}}{\partial \mathbf{a}^{(l-1)}} \cdot \frac{\partial L}{\partial \mathbf{a}^{(L)}}$$

**Mitigation Techniques**

| Technique | Mechanism |
| --- | --- |
| Gradient clipping | Rescales gradient vector if its norm exceeds a threshold, preventing exploding updates |
| Careful weight initialization (Xavier/He) | Sets initial weight variance to keep activation variance stable across layers |
| Batch/layer normalization | Normalizes intermediate activations, stabilizing the scale of values flowing through the network |
| LSTM/GRU gating | Architecturally designed to preserve gradient flow over long sequences, relevant for long sensor time-series windows |
| Residual connections | Provide a direct gradient path that bypasses potentially unstable intermediate layers |

**Numerical Stability of the Softmax Function**

The naive softmax $\text{softmax}(z_i) = e^{z_i} / \sum_j e^{z_j}$ can overflow for large $z_i$. The standard numerically stable form subtracts the maximum value first:

$$\text{softmax}(z_i) = \frac{e^{z_i - \max_j z_j}}{\sum_j e^{z_j - \max_j z_j}}$$

This produces mathematically identical results while keeping exponent arguments non-positive, avoiding overflow — directly relevant to multi-class fault-type classifiers outputting probability distributions over several failure modes.

Below is a Mermaid diagram (fenced per specification) illustrating a numerically robust training/inference pipeline for a predictive maintenance model:

```mermaid
flowchart TD
    A[Raw Sensor Stream] --> B[Standardize Features: divide by std, avoid div-by-zero via epsilon]
    B --> C[Welford Online Variance for Streaming Stats]
    C --> D[Model Forward Pass]
    D --> E[Numerically Stable Softmax for Fault Class Probabilities]
    E --> F[Loss Computation with Log-Sum-Exp Trick]
    F --> G[Backward Pass: Gradient Clipping Applied]
    G --> H[Optimizer Step: Adam with Epsilon in Denominator]
    H --> I{Convergence Criteria Met?}
    I -->|No| D
    I -->|Yes| J[Trained Model Ready for Deployment]
```

### The Log-Sum-Exp Trick

Computing $\log\sum_i e^{x_i}$ directly can overflow for large $x_i$ or underflow for very negative $x_i$. The stable form:

$$\log\sum_i e^{x_i} = m + \log\sum_i e^{x_i - m}, \quad m = \max_i x_i$$

This is used pervasively in computing log-likelihoods for probabilistic models (e.g., Gaussian Mixture Models used for multi-mode sensor baseline modeling) and in cross-entropy loss computation, where directly computing $\log(\text{softmax}(z))$ separately would be both computationally wasteful and numerically fragile; frameworks like PyTorch fuse this into a single stable `log_softmax`/cross-entropy operation.

### Worked Example: Ill-Conditioning in Sensor Regression

Suppose two vibration sensors mounted 2cm apart on the same bearing housing produce nearly identical readings, giving a design matrix:

$$X = \begin{bmatrix} 1.00 & 1.01 \\ 2.00 & 2.02 \\ 3.00 & 3.03 \\ 4.00 & 4.04 \end{bmatrix}$$

Since column 2 $\approx 1.01 \times$ column 1, $X^TX$ is nearly singular, giving a very large condition number. Small measurement noise in either sensor can cause the fitted regression coefficients $\hat{\mathbf{w}}$ to swing wildly and even reverse sign, despite the model's overall predictions remaining reasonable. [Inference] This is generally addressed by dropping one of the redundant sensors, applying PCA to combine them into a single decorrelated feature, or applying ridge regularization — the appropriate choice depends on whether the redundant sensor still carries useful information for robustness (e.g., sensor failure backup) elsewhere in the system design.

### Common Pitfalls

- **Comparing floats for exact equality**: due to rounding error, code checking `a == b` for computed floating-point sensor thresholds should instead check `abs(a - b) < epsilon`.
- **Ignoring accumulated error in long-running aggregations**: naive running sums/means over very long sensor-monitoring periods can accumulate rounding error; Welford-style or compensated (Kahan) summation is more robust for long-duration deployments.
- **Using single precision when double precision is needed**: some ill-conditioned problems (e.g., near-singular sensor covariance matrices) require float64 to maintain enough precision, whereas float32 may be perfectly adequate and faster for most neural network training.
- **Not clipping gradients in RNNs/LSTMs processing long sensor sequences**: omitting gradient clipping in recurrent architectures is a common cause of training divergence on long time-series windows.

**Related Topics**

- Linear Algebra for Machine Learning
- Multivariate Calculus and Gradient Methods
- Calculus and Optimization Theory
- Probability Theory Fundamentals
- Signal Processing and Fourier Analysis for Condition Monitoring
- Neural Network Architecture Design and Training Stability