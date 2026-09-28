## Linear Algebra for Machine Learning


### Overview

Linear algebra provides the mathematical language for representing and manipulating the data structures used throughout machine learning and predictive maintenance systems. Sensor readings, feature vectors, weight matrices, and multivariate time-series data are all expressed as vectors, matrices, and tensors, and nearly every ML operation—from a single neuron's forward pass to a full covariance-based anomaly detector—reduces to linear-algebraic operations.

### Scalars, Vectors, Matrices, and Tensors

**Key Points**

- A scalar is a single number, $a \in \mathbb{R}$.
- A vector is an ordered array of numbers, $\mathbf{x} \in \mathbb{R}^n$, representing a point or direction in $n$-dimensional space. In predictive maintenance, a vector might represent a single sensor reading snapshot: $\mathbf{x} = [\text{temp}, \text{vibration}, \text{pressure}, \text{RPM}]^T$.
- A matrix is a 2D array, $A \in \mathbb{R}^{m \times n}$, with $m$ rows and $n$ columns. A dataset of $m$ machine samples with $n$ sensor features is naturally a matrix.
- A tensor generalizes this to arbitrary dimensions, e.g., $T \in \mathbb{R}^{b \times t \times n}$ for a batch of $b$ multivariate time-series windows of length $t$ with $n$ sensors—the standard input shape for LSTM/CNN-based predictive maintenance models.

### Vector Operations

**Vector Addition and Scalar Multiplication**

For $\mathbf{u}, \mathbf{v} \in \mathbb{R}^n$ and scalar $c$:

$$\mathbf{u} + \mathbf{v} = [u_1 + v_1, u_2 + v_2, \ldots, u_n + v_n]^T$$



$$c\mathbf{v} = [cv_1, cv_2, \ldots, cv_n]^T$$

**Dot Product**

$$\mathbf{u} \cdot \mathbf{v} = \sum_{i=1}^{n} u_i v_i = |\mathbf{u}||\mathbf{v}|\cos\theta$$

The dot product measures similarity/alignment between vectors and underlies cosine similarity, which is used to compare sensor-signature vectors across machines or time windows to detect drift.

**Norms**

The $L_2$ (Euclidean) norm:

$$|\mathbf{x}|_2 = \sqrt{\sum_{i=1}^n x_i^2}$$

The $L_1$ (Manhattan) norm:

$$|\mathbf{x}|_1 = \sum_{i=1}^n |x_i|$$

**Example**

Given two 3-sensor readings $\mathbf{u} = [2, 1, 3]$ and $\mathbf{v} = [1, 0, 2]$:

- Dot product: $2(1) + 1(0) + 3(2) = 8$
- $|\mathbf{u}|_2 = \sqrt{4+1+9} = \sqrt{14} \approx 3.742$

$L_1$ is used in Lasso regularization (sparse feature selection among sensors), while $L_2$ is used in Ridge regularization and in most distance-based anomaly scores.

### Matrix Operations

**Matrix Multiplication**

For $A \in \mathbb{R}^{m \times k}$ and $B \in \mathbb{R}^{k \times n}$, the product $C = AB \in \mathbb{R}^{m \times n}$ has entries:

$$C_{ij} = \sum_{p=1}^{k} A_{ip}B_{pj}$$

Matrix multiplication is not commutative in general ($AB \neq BA$), though it is associative and distributive over addition. Every fully connected neural network layer computes $\mathbf{y} = W\mathbf{x} + \mathbf{b}$, a matrix-vector product plus a bias vector.

**Transpose**

$(A^T)_{ij} = A_{ji}$. Properties: $(AB)^T = B^T A^T$, $(A^T)^T = A$.

**Identity and Inverse**

The identity matrix $I$ satisfies $AI = IA = A$. The inverse $A^{-1}$, when it exists, satisfies $AA^{-1} = I$. A matrix is invertible only if it is square and has nonzero determinant (full rank).

[Inference] In practice, explicit matrix inversion is rarely computed directly for solving linear systems in production ML pipelines because it is numerically less stable and more expensive than decomposition-based solvers; methods such as LU or QR decomposition are generally preferred instead.

**Determinant**

For a 2×2 matrix $A = \begin{bmatrix} a & b \\ c & d \end{bmatrix}$:

$$\det(A) = ad - bc$$

The determinant indicates whether $A$ is invertible ($\det(A) \neq 0$) and represents the volume scaling factor of the linear transformation.

### Linear Transformations

A matrix $A$ acting on a vector $\mathbf{x}$ via $A\mathbf{x}$ represents a linear transformation—rotation, scaling, shearing, or projection. Feature engineering pipelines (e.g., PCA projections) and neural network layers are compositions of linear transformations interleaved with nonlinear activation functions.

Below is an SVG diagram illustrating a linear transformation mapping a unit square to a parallelogram:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 260">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Linear Transformation (svg_diagram)</text>
<line x1="60" y1="220" x2="60" y2="40" stroke="#999" stroke-width="1" />
<line x1="60" y1="220" x2="380" y2="220" stroke="#999" stroke-width="1" />
<polygon points="60,220 140,220 140,140 60,140" fill="none" stroke="#4a90d9" stroke-width="2" />
<text x="65" y="135" font-family="sans-serif" font-size="12" fill="#4a90d9">Unit square</text>
<polygon points="60,220 220,190 260,110 100,140" fill="#e08a2f" fill-opacity="0.3" stroke="#e08a2f" stroke-width="2" />
<text x="200" y="105" font-family="sans-serif" font-size="12" fill="#c0691a">A·x (parallelogram)</text>
<line x1="140" y1="180" x2="200" y2="165" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="150" y="160" font-family="sans-serif" font-size="11">A</text>
</svg>

### Eigenvalues and Eigenvectors

An eigenvector $\mathbf{v}$ of matrix $A$ satisfies:

$$A\mathbf{v} = \lambda\mathbf{v}$$

where $\lambda$ is the corresponding eigenvalue. Eigenvectors indicate directions unchanged (only scaled) by the transformation.

**Applications in Predictive Maintenance**

- **Principal Component Analysis (PCA)**: eigenvectors of the sensor covariance matrix identify the directions of maximum variance, enabling dimensionality reduction across correlated sensor streams (e.g., collapsing 50 vibration-spectrum features into 5 principal components).
- **Vibration analysis**: modal analysis of mechanical systems uses eigenvalues to identify natural frequencies and eigenvectors to identify mode shapes, directly informing fault-frequency detection in bearings and gears.

**Computing Eigenvalues**

Eigenvalues are found by solving the characteristic equation:

$$\det(A - \lambda I) = 0$$

**Example**

For $A = \begin{bmatrix} 2 & 0 \\ 0 & 3 \end{bmatrix}$:

$$\det\begin{bmatrix} 2-\lambda & 0 \\ 0 & 3-\lambda \end{bmatrix} = (2-\lambda)(3-\lambda) = 0$$

Eigenvalues: $\lambda_1 = 2$, $\lambda_2 = 3$, with eigenvectors $[1,0]^T$ and $[0,1]^T$ respectively (diagonal matrices have eigenvectors along coordinate axes).

### Matrix Decompositions

**Eigendecomposition**

For a diagonalizable matrix: $A = Q\Lambda Q^{-1}$, where $Q$ contains eigenvectors as columns and $\Lambda$ is diagonal with eigenvalues.

**Singular Value Decomposition (SVD)**

For any matrix $A \in \mathbb{R}^{m \times n}$:

$$A = U\Sigma V^T$$

where $U \in \mathbb{R}^{m \times m}$ and $V \in \mathbb{R}^{n \times n}$ are orthogonal, and $\Sigma$ is diagonal containing singular values. SVD generalizes eigendecomposition to non-square matrices and underlies PCA (when applied to a mean-centered data matrix), noise filtering of sensor time-series (truncating small singular values), and recommender-style collaborative filtering.

**Cholesky Decomposition**

For a symmetric positive-definite matrix: $A = LL^T$, where $L$ is lower triangular. Used for efficient solving of linear systems arising in Gaussian process regression, a technique sometimes applied to remaining-useful-life (RUL) estimation with uncertainty quantification.

### Systems of Linear Equations

A system $A\mathbf{x} = \mathbf{b}$ can be:

- Solved directly if $A$ is invertible: $\mathbf{x} = A^{-1}\mathbf{b}$
- Solved via least squares if overdetermined (more equations than unknowns), as in linear regression:

$$\hat{\mathbf{w}} = (X^TX)^{-1}X^T\mathbf{y}$$

This normal-equation form is the closed-form solution for ordinary least squares regression, e.g., fitting a linear degradation-trend model to sensor readings over time for RUL estimation.

[Unverified] Whether the closed-form solution or an iterative solver (gradient descent) is preferable depends on the dimensionality and conditioning of $X^TX$ in a specific deployment; this is a design decision rather than a fixed rule.

### Vector Spaces, Basis, and Rank

- A **basis** is a minimal set of linearly independent vectors that spans a vector space.
- The **rank** of a matrix is the number of linearly independent rows/columns, indicating the dimensionality of the transformation's output space.
- **Rank deficiency** in a sensor feature matrix indicates redundant/correlated sensors—common in predictive maintenance datasets where multiple vibration sensors on the same shaft carry overlapping information, motivating dimensionality reduction.

### Tensors in Deep Learning

Modern predictive maintenance models (LSTMs, 1D-CNNs, Transformers applied to sensor time series) operate on tensors. A batch of training data has shape (batch_size, sequence_length, num_features), and every layer operation—convolution, attention, matrix multiplication in dense layers—is a generalized tensor contraction, most commonly implemented via `einsum`-style operations in frameworks like PyTorch/TensorFlow.

Below is a Mermaid diagram (fenced per specification) showing the data flow from raw sensor matrix to model output through linear-algebraic transformations:

```mermaid
flowchart LR
    A[Sensor Data Matrix X, shape m x n] --> B[Standardization: Z = (X - mu) / sigma]
    B --> C[Covariance Matrix: C = Z^T Z / m-1]
    C --> D[Eigendecomposition of C]
    D --> E[Top-k Eigenvectors: Projection Matrix W]
    B --> F[PCA Projection: X_reduced = Z W]
    F --> G[Neural Network Layer: y = Wx + b]
    G --> H[Predicted Failure Probability / RUL]
```

### Worked Example: Covariance Matrix for Sensor Correlation

Given a mean-centered data matrix $Z \in \mathbb{R}^{m \times n}$ ($m$ time samples, $n$ sensors), the covariance matrix is:

$$C = \frac{1}{m-1}Z^TZ \in \mathbb{R}^{n \times n}$$

Each entry $C_{ij}$ quantifies how sensor $i$ and sensor $j$ co-vary. In predictive maintenance, a large off-diagonal $C_{ij}$ between, say, temperature and vibration amplitude can indicate that both are jointly driven by an underlying degradation mode, motivating combined features or a shared PCA component rather than independent thresholds on each sensor.

### Common Pitfalls

- **Ignoring feature scale**: unscaled sensor units (e.g., RPM in thousands vs. temperature in tens) distort dot products, distances, and PCA components; standardization is required before most linear-algebra-based ML techniques.
- **Assuming invertibility**: near-singular matrices (highly correlated sensors) cause numerical instability in $(X^TX)^{-1}$; regularization (Ridge, i.e., adding $\lambda I$) or pseudoinverse (via SVD) mitigates this.
- **Confusing eigendecomposition with SVD applicability**: eigendecomposition requires a diagonalizable (often square) matrix; SVD applies to any matrix and is generally more numerically stable, which is why libraries like scikit-learn's `PCA` implement it via SVD internally rather than direct eigendecomposition of the covariance matrix.

**Related Topics**

- Probability and Statistics for Machine Learning
- Calculus and Gradient-Based Optimization
- Principal Component Analysis for Sensor Dimensionality Reduction
- Multivariate Time-Series Feature Engineering
- Gaussian Processes for Remaining Useful Life Estimation
- Numerical Stability and Conditioning in ML Pipelines