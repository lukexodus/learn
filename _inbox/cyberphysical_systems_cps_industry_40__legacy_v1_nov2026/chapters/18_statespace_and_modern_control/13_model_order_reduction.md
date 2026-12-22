## Model Order Reduction


### Overview

**Model Order Reduction (MOR)** replaces a high-dimensional dynamical model with a much lower-dimensional one that preserves the input-output behavior (or the dominant dynamics) of the original. A full-order model might have thousands to millions of states, for example a finite-element discretization of a structure, a thermal network of a building, a power-grid model, or a circuit netlist. Such models are too expensive for real-time simulation, controller synthesis, or embedded deployment.

Reduced models matter in Cyber-Physical Systems (CPS) and Industry 4.0 for several reasons:

- **Real-time digital twins:** a twin must run faster than (or at) real time on edge hardware.
- **Controller design:** $H_\infty$, LQG, and MPC synthesis costs grow quickly with state dimension (Riccati and LMI solvers scale roughly as $O(n^3)$), so a low-order plant model makes design tractable.
- **Embedded implementation:** low-order controllers fit within limited memory and cycle budgets of PLCs and microcontrollers.
- **Simulation and optimization loops:** parametric studies, uncertainty quantification, and design optimization need many repeated simulations.

The central trade-off is accuracy versus complexity. A good reduction method provides a computable **error bound**, preserves **stability** (and ideally other structure such as passivity), and is **numerically reliable** for large systems.

### Prerequisite Refresher: State-Space Realizations

A linear time-invariant (LTI) system with state $x\in\mathbb{R}^n$, input $u\in\mathbb{R}^m$, and output $y\in\mathbb{R}^p$ is

$$\dot{x}=Ax+Bu,\qquad y=Cx+Du$$

with transfer matrix $G(s)=C(sI-A)^{-1}B+D$. The state-space realization is not unique: for any invertible $T$, the transformed system $(T^{-1}AT,\,T^{-1}B,\,CT,\,D)$ has the same transfer matrix. A realization is **minimal** if it is both controllable and observable, and its order equals the McMillan degree of $G(s)$.

**Controllability and observability Gramians.** For a stable (Hurwitz) $A$, the Gramians are

$$W_c=\int_0^\infty e^{At}BB^\top e^{A^\top t}\,dt,\qquad W_o=\int_0^\infty e^{A^\top t}C^\top Ce^{At}\,dt$$

and they solve the Lyapunov equations

$$AW_c+W_cA^\top+BB^\top=0,\qquad A^\top W_o+W_oA+C^\top C=0$$

$W_c$ measures how much input energy is needed to reach a state, and $W_o$ measures how much output energy a state produces. A state that is hard to reach (small $W_c$ direction) and hard to observe (small $W_o$ direction) contributes little to the input-output map, so it is a candidate for removal.

### Problem Formulation

Given $G(s)$ of order $n$, find $G_r(s)$ of order $r\ll n$ with realization $(A_r,B_r,C_r,D_r)$ such that the approximation error $\lVert G-G_r\rVert$ is small in a chosen norm:

| Norm | Definition | Meaning |
| --- | --- | --- |
| **$H_\infty$** | $\lVert G\rVert_\infty=\sup_\omega\bar{\sigma}\!\left(G(j\omega)\right)$ | Worst-case gain over frequency, bounds the worst-case output error for bounded-energy inputs |
| **$H_2$** | $\lVert G\rVert_2^2=\dfrac{1}{2\pi}\displaystyle\int_{-\infty}^{\infty}\mathrm{tr}\!\left[G(j\omega)^HG(j\omega)\right]d\omega$ | Output energy for impulse inputs, or RMS output for white-noise inputs |

Reduction by **projection** takes bases $V,W\in\mathbb{R}^{n\times r}$ with $W^\top V=I_r$ and forms

$$A_r=W^\top AV,\quad B_r=W^\top B,\quad C_r=CV,\quad D_r=D$$

The approximation is $x\approx Vx_r$ (state lives in the range of $V$) and the equations are projected onto the range of $W$ (Petrov-Galerkin). When $W=V$ the projection is **Galerkin** (orthogonal if $V^\top V=I$). The methods below differ in how $V$ and $W$ are chosen.

```mermaid
flowchart TD
    A["Full-order model (A, B, C, D), order n"] --> B{"Which structure matters?"}
    B -- "Stable LTI, error bound needed" --> C["Balanced truncation / Hankel norm approximation"]
    B -- "Very large sparse, moment matching" --> D["Krylov subspace methods: Arnoldi, Lanczos, PRIMA"]
    B -- "H2-optimal" --> E["IRKA"]
    B -- "Nonlinear or parametric" --> F["POD, DEIM, trajectory piecewise linear, Galerkin projection"]
    B -- "Data only, no matrices" --> G["Loewner framework, DMD, OKID/ERA"]
    C --> H["Reduced model of order r"]
    D --> H
    E --> H
    F --> H
    G --> H
    H --> I["Validate: error norm, stability, time-domain tests"]
```

### Simple Reduction Techniques

#### Modal Truncation

Diagonalize $A=T\Lambda T^{-1}$ and keep only the modes that matter, usually the slowest (eigenvalues closest to the imaginary axis) or those most strongly excited by $B$ and seen by $C$. The transfer function is a sum of modal contributions

$$G(s)=\sum_{i=1}^{n}\frac{C\,t_i\,\tilde{t}_i^\top B}{s-\lambda_i}+D$$

where $t_i$ are right eigenvectors and $\tilde{t}_i^\top$ the rows of $T^{-1}$. Modes can be ranked by a **dominance** measure such as $\lVert R_i\rVert/\lvert\mathrm{Re}(\lambda_i)\rvert$, where $R_i$ is the residue. It is simple and interpretable and suits structural dynamics (keep the lowest vibration modes), but it ignores input-output relevance when ranked by eigenvalue alone, does not give a strict error bound in general, and eigenvector computation is ill-conditioned for non-normal matrices.

#### Static Condensation and Singular Perturbation

When states split into slow $x_1$ and fast $x_2$ parts, with $\dot{x}_2$ rapidly settling:

$$\dot{x}_1=A_{11}x_1+A_{12}x_2+B_1u,\qquad \dot{x}_2=A_{21}x_1+A_{22}x_2+B_2u$$

**Singular perturbation approximation** sets $\dot{x}_2=0$, so $x_2=-A_{22}^{-1}(A_{21}x_1+B_2u)$, and substitutes back:

$$A_r=A_{11}-A_{12}A_{22}^{-1}A_{21},\quad B_r=B_1-A_{12}A_{22}^{-1}B_2$$



$$C_r=C_1-C_2A_{22}^{-1}A_{21},\quad D_r=D-C_2A_{22}^{-1}B_2$$

This **preserves the DC gain exactly** ($G_r(0)=G(0)$) and is valuable when steady-state accuracy matters. Plain **truncation** (just dropping $x_2$) instead matches the high-frequency gain. Both rely on a good state partition.

### Balanced Truncation

#### Balanced Realization

For a stable, minimal system, there exists a coordinate transformation $T$ in which the two Gramians are equal and diagonal:

$$\tilde{W}_c=\tilde{W}_o=\Sigma=\mathrm{diag}(\sigma_1,\dots,\sigma_n),\qquad \sigma_1\ge\sigma_2\ge\dots\ge\sigma_n>0$$

The numbers $\sigma_i=\sqrt{\lambda_i(W_cW_o)}$ are the **Hankel singular values (HSVs)**. They are invariant under similarity transformation, and they measure the joint controllability-observability of each balanced state: a small $\sigma_i$ means that state is both hard to excite and hard to observe.

#### Algorithm (Square-Root Method)

1. Solve the two Lyapunov equations for $W_c$ and $W_o$.
2. Compute Cholesky factors $W_c=LL^\top$ and $W_o=RR^\top$ (or, for large systems, low-rank factors).
3. Compute the SVD of the product $R^\top L=U\Sigma Z^\top$.
4. Form projection matrices from the $r$ largest singular values:

$$V=LZ_r\Sigma_r^{-1/2},\qquad W=RU_r\Sigma_r^{-1/2}$$

5. Reduced system: $A_r=W^\top AV$, $B_r=W^\top B$, $C_r=CV$.

The square-root method avoids forming the (possibly ill-conditioned) full balancing transformation.

#### Properties and Error Bound

**Key Points**

- **Stability preservation:** the reduced model of a stable system is stable (for strictly positive HSVs and distinct $\sigma_r>\sigma_{r+1}$).
- **A priori $H_\infty$ error bound:** with HSVs $\sigma_{r+1}\ge\dots\ge\sigma_n$ (listing distinct values),

$$\sigma_{r+1}\le\lVert G-G_r\rVert_\infty\le2\sum_{i=r+1}^{n}\sigma_i$$

The lower bound holds for any reduced model of order $r$. The upper bound lets us choose $r$ before computing the reduced model by inspecting the HSV decay.

- **Reduction order selection:** pick $r$ where the HSVs drop sharply (a "knee"), or where the tail sum is below the tolerance.
- **Cost:** dense solvers take $O(n^3)$ operations and $O(n^2)$ memory, so they apply to systems up to a few thousand states. Larger systems use low-rank Lyapunov solvers (ADI, Krylov-based) that exploit sparsity and the fact that Gramians of many practical systems have rapidly decaying eigenvalues.

#### Worked Example

**Example**

Consider a stable fourth-order system with a clear separation between two dominant modes and two fast, weakly coupled modes. The code below builds a random stable system, computes HSVs, and reduces to order 2.

```python
import numpy as np
from scipy.linalg import solve_continuous_lyapunov, cholesky, svd

def balanced_truncation(A, B, C, r):
    # Gramians: A Wc + Wc A^T + B B^T = 0 ; A^T Wo + Wo A + C^T C = 0
    Wc = solve_continuous_lyapunov(A, -B @ B.T)
    Wo = solve_continuous_lyapunov(A.T, -C.T @ C)

    L = cholesky(Wc, lower=True)
    R = cholesky(Wo, lower=True)

    U, s, Zt = svd(R.T @ L)          # s = Hankel singular values
    Ur, Zr = U[:, :r], Zt.T[:, :r]
    S_inv_half = np.diag(s[:r] ** -0.5)

    V = L @ Zr @ S_inv_half
    W = R @ Ur @ S_inv_half
    Ar, Br, Cr = W.T @ A @ V, W.T @ B, C @ V
    return Ar, Br, Cr, s

rng = np.random.default_rng(3)
n = 4
# Construct a stable A with well-separated time scales
A = np.diag([-1.0, -2.0, -50.0, -80.0]) + 0.05 * rng.standard_normal((n, n))
B = rng.standard_normal((n, 1))
C = rng.standard_normal((1, n))

assert np.all(np.linalg.eigvals(A).real < 0), "A must be stable"
Ar, Br, Cr, hsv = balanced_truncation(A, B, C, r=2)

print("Hankel singular values:", np.round(hsv, 5))
print("H-inf error bound:", 2 * hsv[2:].sum())
print("Reduced poles:", np.linalg.eigvals(Ar))
```

**Output**

Exact numbers depend on the random draw, so none are fixed here. For this construction, the HSVs typically show a large gap after the second value (the fast modes at $-50$ and $-80$ contribute little), and the tail sum $2\sum_{i>2}\sigma_i$ gives a small certified $H_\infty$ error bound. The reduced poles should be in the open left half-plane and close to the slow poles near $-1$ and $-2$.

#### Hankel Norm Approximation

**Optimal Hankel norm approximation** finds the order-$r$ model minimizing the **Hankel norm** $\lVert G-G_r\rVert_H$ (the largest HSV of the error system). The optimal Hankel error equals $\sigma_{r+1}$, and the resulting $H_\infty$ error satisfies $\lVert G-G_r\rVert_\infty\le\sum_{i=r+1}^{n}\sigma_i$ (the constant is one rather than two, for the sum taken over distinct values and with a suitable constant $D_r$ term). It is more involved to compute than balanced truncation and is typically applied to small or medium systems.

#### Variants

| Variant | Preserves | Use when |
| --- | --- | --- |
| **Balanced truncation** | Stability, $H_\infty$ bound, high-frequency match | General stable LTI |
| **Balanced singular perturbation** | Stability, DC gain | Steady-state accuracy is needed |
| **Frequency-weighted BT** | Accuracy within weighted frequency bands | Controller reduction, band-limited operation |
| **Positive-real BT** | Passivity | Circuits, mechanical networks |
| **Bounded-real BT** | $H_\infty$ contractivity | Robust-control models |
| **Stochastic (BST) BT** | Small relative error | Wide dynamic range models |
| **Time-limited / frequency-limited BT** | Accuracy over a finite window or band | Finite-horizon or band-limited tasks |

### Krylov Subspace and Moment Matching

For very large sparse systems, solving full Lyapunov equations is too expensive. **Moment matching** instead makes the reduced transfer function agree with the original in its Taylor series (moments) about chosen **expansion points** $s_0$.

Expanding about $s_0$:

$$G(s)=\sum_{k=0}^{\infty}m_k(s_0)\,(s-s_0)^k,\qquad m_k(s_0)=-C\left[(A-s_0I)^{-1}\right]^{k+1}B\,(-1)^{?}$$

(the sign convention depends on the formulation, so it is usually written directly as $m_k=C(s_0I-A)^{-(k+1)}\!\cdot(-1)^k\cdots B$ in the literature, and what matters is that the moments are generated by repeated application of $(A-s_0I)^{-1}$). The practical statement is:

- Choose $V$ spanning the **input Krylov subspace** $\mathcal{K}_q\!\left((A-s_0I)^{-1},\,(A-s_0I)^{-1}B\right)$. The Galerkin-projected reduced model (with $W=V$) matches $q$ moments.
- Choose both $V$ (input Krylov) and $W$ (output Krylov subspace of $(A-s_0I)^{-\top}$ with $C^\top$). The Petrov-Galerkin reduced model matches $2q$ moments, which is the efficiency advantage of two-sided methods.

Common algorithms:

- **Arnoldi:** one-sided, builds an orthonormal basis for the Krylov subspace by Gram-Schmidt, numerically stable and cheap for sparse matrices.
- **Lanczos:** two-sided, builds biorthogonal bases using short recurrences, matches $2q$ moments but can suffer breakdown and loss of biorthogonality.
- **PRIMA (Passive Reduced-order Interconnect Macromodeling Algorithm):** block Arnoldi with a congruence transformation that preserves passivity in RLC circuit models.
- **Rational Krylov:** uses multiple expansion points to cover several frequency regions, with the reduced model accurate near each point.

**Key Points**

- Moment matching is very cheap for large sparse models (one sparse LU or iterative solve per expansion point), but does **not** guarantee stability or a global error bound for the general case.
- The choice of expansion points controls accuracy. A point near the frequencies of interest gives good local accuracy.
- $s_0=\infty$ matches Markov parameters (partial realization), and $s_0=0$ matches DC and low-frequency behavior.

**Example (one-sided Arnoldi, expansion at $s_0=0$)**

```python
import numpy as np

def arnoldi_rom(A, B, C, r):
    """Moment-matching about s0 = 0 using a Krylov subspace of A^{-1}."""
    n = A.shape[0]
    Ainv = np.linalg.inv(A)                  # for demo; use sparse LU for large n
    v = Ainv @ B[:, 0]
    V = np.zeros((n, r))
    V[:, 0] = v / np.linalg.norm(v)
    for j in range(1, r):
        w = Ainv @ V[:, j - 1]
        for i in range(j):                    # modified Gram-Schmidt
            w -= (V[:, i] @ w) * V[:, i]
        V[:, j] = w / np.linalg.norm(w)
    return V.T @ A @ V, V.T @ B, C @ V       # Galerkin: W = V, V^T V = I
```

For a stable $A$ the one-sided Galerkin projection does not always yield a stable $A_r$. If $A+A^\top\prec0$ (a dissipative system), the projected $A_r=V^\top AV$ is stable, which is the case for many circuit and mechanical models.

### Iterative Rational Krylov Algorithm (IRKA)

IRKA seeks an $H_2$-optimal reduced model of order $r$. The $H_2$ optimality conditions (Meier-Luenberger) require the reduced model to interpolate the original at the mirror images of its own poles: if the reduced poles are $\lambda_i^{(r)}$ (assumed simple), then

$$G(-\lambda_i^{(r)})=G_r(-\lambda_i^{(r)}),\qquad G'(-\lambda_i^{(r)})=G_r'(-\lambda_i^{(r)})$$

(for the SISO case). The algorithm iterates:

1. Initialize the interpolation points $\sigma_i$ (for example, a logarithmic grid, or the mirrored poles of an initial reduced model).
2. Build $V$ and $W$ from rational Krylov subspaces at the current $\sigma_i$.
3. Form the reduced model and compute its poles $\lambda_i^{(r)}$.
4. Update $\sigma_i\leftarrow-\lambda_i^{(r)}$.
5. Repeat until the points stop changing.

IRKA converges to a local optimum satisfying the first-order $H_2$ conditions. The result depends on the initialization, and convergence is not guaranteed in all cases, although it works well in practice for many problems. It does not guarantee stability of the final model in theory, although the converged model is usually stable in practice. Behavior varies across problems.

### Proper Orthogonal Decomposition (POD)

**POD** (also called principal component analysis, Karhunen-Loeve decomposition) builds a basis from **data**. It applies to nonlinear systems, parametric systems, and PDE discretizations.

1. Run the full model and collect $m$ **snapshots** $x(t_j)$ into a matrix $X=[x(t_1),\dots,x(t_m)]\in\mathbb{R}^{n\times m}$.
2. Compute the (thin) SVD $X=U\Sigma Y^\top$.
3. Take the first $r$ left singular vectors $V=U_r$ as the basis.
4. Project: $x\approx Vx_r$, giving the reduced equations $\dot{x}_r=V^\top f(Vx_r,u)$.

The basis is optimal in the sense that it minimizes the average squared projection error over the snapshots for a given $r$. The **energy criterion** chooses $r$ as the smallest integer such that

$$\frac{\sum_{i=1}^{r}\sigma_i^2}{\sum_{i=1}^{m}\sigma_i^2}\ge1-\epsilon$$

for a tolerance such as $\epsilon=10^{-4}$ to $10^{-6}$. The right choice depends on the application.

**Key Points**

- POD quality depends entirely on **snapshot selection**: the training trajectories must represent the inputs, parameters, and initial conditions encountered in use. Outside that range, accuracy can degrade sharply. [Inference] This extrapolation weakness is the main practical risk of POD-based twins.
- POD preserves **no stability guarantee** in general for nonlinear systems, although some formulations (for example, with energy-conserving Galerkin projection) retain structure.
- Snapshots can be weighted or scaled so that variables with different units contribute fairly.

#### The Nonlinear Evaluation Bottleneck: DEIM

For nonlinear $f$, the reduced right-hand side $V^\top f(Vx_r)$ still requires evaluating $f$ on the full $n$-dimensional state, which removes the speedup. **Hyper-reduction** methods approximate the nonlinear term with only a few entries:

- **Discrete Empirical Interpolation Method (DEIM):** collect snapshots of $f(x)$, compute a POD basis $\Phi\in\mathbb{R}^{n\times k}$, pick $k$ interpolation indices greedily (selector matrix $P$), and approximate

$$f(Vx_r)\approx\Phi\left(P^\top\Phi\right)^{-1}P^\top f(Vx_r)$$

so only $k$ entries of $f$ are evaluated per step. The product $V^\top\Phi(P^\top\Phi)^{-1}$ is precomputed offline.

- **Energy-Conserving Sampling and Weighting (ECSW)** and **Gauss-Newton with Approximated Tensors (GNAT)** are alternatives popular in structural and fluid applications.

**Example (POD of a snapshot matrix)**

```python
import numpy as np

# X: (n_states, n_snapshots), collected from a full-order simulation
def pod_basis(X, energy=0.9999, center=True):
    mean = X.mean(axis=1, keepdims=True) if center else 0.0
    U, s, _ = np.linalg.svd(X - mean, full_matrices=False)
    cum = np.cumsum(s**2) / np.sum(s**2)
    r = int(np.searchsorted(cum, energy) + 1)
    return U[:, :r], s, mean

# Use: V, s, mean = pod_basis(X);  x_r = V.T @ (x - mean);  x_approx = mean + V @ x_r
```

### Data-Driven Model Reduction

When the full matrices are unavailable (black-box simulators, measured data):

- **Loewner framework:** builds a reduced realization directly from frequency-response samples by forming the Loewner and shifted Loewner matrices, and reveals the order from the singular value decay. It handles MIMO and can interpolate exactly.
- **Eigensystem Realization Algorithm (ERA)** and **OKID:** construct a low-order state-space model from Markov parameters (impulse response data), with the order chosen from the SVD of a Hankel matrix.
- **Dynamic Mode Decomposition (DMD)** and its extensions: fit a linear operator to snapshot pairs, with a reduced model obtained from the dominant modes.
- **Operator inference:** learns reduced polynomial (for example, quadratic) operators by least-squares regression in a POD subspace using projected snapshot data, without access to the full-order model's internals.
- **Neural-network and autoencoder reductions:** nonlinear manifolds replace the linear subspace $\mathrm{range}(V)$ and can give lower dimension for problems with slow Kolmogorov $n$-width decay. They need large training sets and offer no certified error bound in general.

These data-driven approaches overlap with system identification, and the boundary is thin: identification fits a low-order model to measured plant data, while data-driven MOR approximates a known (but expensive) model from simulated data.

### Parametric and Structure-Preserving Reduction

- **Parametric MOR (pMOR):** the model depends on parameters $\mu$ (geometry, material, operating condition), $\dot{x}=A(\mu)x+B(\mu)u$. Approaches include a **global basis** built by concatenating bases from sampled parameters, **local bases with interpolation** (interpolating reduced matrices on a manifold or in a consistent state basis), and **reduced basis methods** with greedy parameter selection and a posteriori error estimators. A key requirement is an **offline-online decomposition**: the expensive steps happen offline, and the online stage's cost is independent of $n$. This depends on the parameter dependence being affine, $A(\mu)=\sum_q\theta_q(\mu)A_q$, or being approximated as such.
- **Second-order systems:** mechanical models $M\ddot{q}+D\dot{q}+Kq=Bu$ should be reduced with a projection $q\approx Vq_r$ applied directly (so the reduced model remains second-order), because converting to first-order form doubles the dimension and may destroy the physical structure. Methods include Guyan reduction, Craig-Bampton component mode synthesis, second-order balanced truncation, and second-order Krylov methods.
- **Port-Hamiltonian and passive systems:** a Galerkin projection with $W=V$ preserves the port-Hamiltonian structure and hence passivity.
- **Descriptor systems** $E\dot{x}=Ax+Bu$: the reduction must treat the improper part (algebraic constraints) separately by splitting into slow and fast subsystems, for example with spectral projectors, to preserve the index and the polynomial part of the transfer function.
- **Unstable systems:** split $G=G_{\text{stable}}+G_{\text{unstable}}$, reduce only the stable part, and add the unstable part back.

### Controller Reduction

When a high-order controller $K(s)$ (for example, from $H_\infty$ synthesis) must be implemented on constrained hardware, one reduces the controller but must evaluate the effect on the **closed loop**, not just on $K$ itself. Open-loop-accurate reductions can destabilize the loop. Remedies are **frequency-weighted** reduction, with weights derived from the plant and the closed-loop sensitivity functions, and **closed-loop balanced truncation**. After reduction, always re-check closed-loop stability and performance, for example with the reduced controller inserted into the original plant model.

### Error Evaluation and Validation

| Check | Purpose |
| --- | --- |
| **$H_\infty$ error** $\lVert G-G_r\rVert_\infty$ (computed via the error system and a norm solver) | Worst-case frequency-domain deviation |
| **$H_2$ error** (via Gramian of the error system) | Average energy-type deviation |
| **Frequency-response overlay and relative error plot** | Locate where the approximation fails, for example near resonances |
| **Time-domain tests** (step, impulse, realistic input profiles) | Verify behavior for the signals that matter in operation |
| **Pole-zero and stability inspection** | Ensure no spurious unstable poles |
| **Out-of-sample validation** (POD) | Test on inputs, parameters, and initial states not used in training |
| **Closed-loop test** | Confirm that the reduced plant or controller preserves loop stability and margins |

The a priori bounds (balanced truncation) are conservative, and the actual error is usually much smaller. A posteriori error estimators exist for reduced basis methods, but they require problem-specific derivations.

### Method Comparison

| Method | Needs full matrices | Error bound | Preserves stability | Scale ($n$) | Nonlinear | Typical use |
| --- | --- | --- | --- | --- | --- | --- |
| Modal truncation | Yes | No (in general) | Yes (stable modes kept) | Large (few modes) | No | Structural vibration |
| Singular perturbation | Yes | Limited | Often | Medium | Limited | Time-scale separation, DC accuracy |
| Balanced truncation | Yes | Yes ($H_\infty$) | Yes | Up to thousands dense, more with low-rank solvers | No | Control-oriented models |
| Hankel norm approximation | Yes | Yes | Yes | Small to medium | No | Optimal Hankel error |
| Krylov / moment matching | Yes (or matrix-vector products) | No | Not guaranteed | Very large sparse | No (linear) | Circuits, PDE discretizations |
| IRKA | Yes | Local $H_2$ optimality | Not guaranteed | Large sparse | No | $H_2$-optimal reduction |
| POD / Galerkin | Snapshots | A posteriori only | Not guaranteed | Large | Yes | Fluid, thermal, nonlinear PDEs |
| POD + DEIM | Snapshots | A posteriori only | Not guaranteed | Large | Yes | Fast nonlinear reduced models |
| Loewner / ERA / DMD | Data only | Limited | Not guaranteed | Moderate | Mostly linear | Black-box or measured data |

### Illustration: Hankel Singular Value Decay

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" width="560" height="300" role="img">
<rect x="0" y="0" width="560" height="300" fill="#ffffff" />
<text x="280" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Hankel Singular Value Decay and Truncation (svg_diagram)</text>
<line x1="70" y1="250" x2="520" y2="250" stroke="#333333" stroke-width="2" />
<line x1="70" y1="250" x2="70" y2="50" stroke="#333333" stroke-width="2" />
<text x="295" y="284" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">State index i (balanced coordinates)</text>
<text x="22" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 22 150)">Hankel singular value (log scale)</text>
<rect x="95" y="62" width="34" height="188" fill="#4a7fc1" />
<rect x="145" y="105" width="34" height="145" fill="#4a7fc1" />
<rect x="195" y="170" width="34" height="80" fill="#4a7fc1" />
<rect x="245" y="212" width="34" height="38" fill="#bbbbbb" />
<rect x="295" y="232" width="34" height="18" fill="#bbbbbb" />
<rect x="345" y="242" width="34" height="8" fill="#bbbbbb" />
<rect x="395" y="246" width="34" height="4" fill="#bbbbbb" />
<rect x="445" y="248" width="34" height="2" fill="#bbbbbb" />
<line x1="236" y1="52" x2="236" y2="250" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<text x="150" y="46" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">kept (r = 3)</text>
<text x="380" y="46" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">truncated (error bound: 2 * tail sum)</text>
</svg>

### Practical Engineering Concerns

- **Scaling:** scale inputs and outputs to comparable physical magnitudes before computing Gramians, since HSVs and norms depend on scaling.
- **Minimality and unstable modes:** remove uncontrollable and unobservable states first, and treat unstable or marginally stable modes separately (balanced truncation needs a stable system).
- **Numerical conditioning:** avoid forming explicit inverses and balancing transformations for ill-conditioned problems. Use square-root and low-rank (ADI, rational-Krylov) solvers, and sparse factorizations for large models.
- **Choosing $r$:** decide from the HSV decay or POD energy, then confirm with time-domain and frequency-domain tests relevant to the application, rather than relying only on a numerical tolerance.
- **Preserve what matters:** pick the method for the property you must keep: stability and error bound (balanced truncation), DC gain (singular perturbation), passivity (PRIMA, positive-real BT), mechanical structure (second-order methods), or physical interpretability (modal truncation).
- **Discretization:** reduce in continuous time and then discretize, or reduce the discrete model directly with discrete-time Gramians (Stein equations $A W A^\top-W+BB^\top=0$). Check that sampling does not alter the dynamics you intend to keep.
- **Digital twin deployment:** store the reduced matrices and projection bases, monitor the residual between twin and plant online, and trigger a rebuild or an update of the basis (adaptive POD, online basis enrichment) when the operating regime drifts outside the training range.
- **Real-time budget:** the online cost of a dense reduced model is $O(r^2)$ per step for linear systems, which usually fits a PLC or embedded target. For nonlinear models, hyper-reduction is necessary to avoid full-order evaluation, and its overhead should be profiled on the target hardware.
- **Reproducibility:** record the snapshot sets, solver tolerances, scaling choices, and library versions, because reduced models can be sensitive to them.

### Applications in CPS and Industry 4.0

| Domain | Full model | Reduction use |
| --- | --- | --- |
| Structural health monitoring and flexible structures | Finite-element models with $10^5$ to $10^7$ DOFs | Component mode synthesis, modal truncation, and Krylov reduction for real-time twins |
| Building and HVAC energy management | Thermal RC network or CFD of airflow | Balanced truncation or POD for MPC prediction models |
| Power grids and microgrids | Large networks of generators and converters | Coherency-based aggregation and balanced truncation for stability studies |
| Electronic packaging and interconnects | RLC extraction with millions of elements | PRIMA and passivity-preserving Krylov methods |
| Battery packs | Electrochemical-thermal PDE models | POD and Padé-type reductions for onboard state estimation |
| Fluid and thermal processes | Discretized Navier-Stokes or heat equations | POD with DEIM for control-oriented models |
| Robot and machine-tool dynamics | Flexible multibody models | Second-order reduction for vibration control and chatter prediction |
| Controller deployment on PLCs | High-order $H_\infty$ or LQG controllers | Frequency-weighted controller reduction to meet memory and cycle limits |
| Digital twins of production lines | Detailed simulation models | Parametric and data-driven reduced models for fast what-if analysis |

### Common Pitfalls

- **Truncating without checking stability and minimality.** Balanced truncation of a non-minimal or unstable realization is ill-defined.
- **Ranking states by eigenvalue alone** and discarding a fast mode that strongly couples input to output.
- **Relying on the open-loop error** when reducing a controller, which can destabilize the closed loop.
- **Expecting Krylov or one-sided Galerkin projections to be stable** without verifying it.
- **Using POD outside its training range.** Snapshots that miss the operating regime give poor and sometimes unstable reduced models.
- **Skipping hyper-reduction for nonlinear systems**, so the online cost remains dominated by full-order function evaluations.
- **Mixing units without scaling**, which distorts Gramians and snapshot energies.
- **Treating the a priori bound as a tight estimate.** It is a worst-case guarantee and is usually conservative.
- **Reducing a second-order or descriptor system as if it were a generic first-order model**, which loses structure and may violate constraints.
- **Not re-validating after discretization or parameter changes.**

**Conclusion**

Model order reduction makes high-dimensional models usable for simulation, control, and real-time deployment by projecting them onto low-dimensional subspaces that retain the dominant input-output behavior. Balanced truncation gives certified error bounds and stability preservation for stable LTI systems, Krylov and rational-interpolation methods (including IRKA) scale to very large sparse models, and POD with hyper-reduction handles nonlinear and parametric problems from data. Data-driven approaches (Loewner, ERA, DMD, operator inference) extend reduction to settings where only measurements or simulator outputs are available. Choosing a method means deciding which properties must be preserved (stability, DC gain, passivity, structure), what error measure matters, and how the model will be used online. In CPS and Industry 4.0, reduced models are what let digital twins, MPC, and embedded controllers run within real-time and hardware limits.

**Related Topics**

- Balanced truncation variants: frequency-weighted, positive-real, bounded-real
- Low-rank Lyapunov solvers: ADI and rational Krylov methods
- Rational interpolation and the Loewner framework
- Parametric model order reduction and reduced basis methods
- Hyper-reduction: DEIM, ECSW, GNAT
- Structure-preserving reduction of second-order and port-Hamiltonian systems
- Reduction of descriptor (differential-algebraic) systems
- Controller reduction and closed-loop-aware reduction
- Operator inference and nonintrusive reduced models
- Nonlinear manifold reduction with autoencoders
- A posteriori error estimation for reduced models
- Adaptive and online basis updating for digital twins