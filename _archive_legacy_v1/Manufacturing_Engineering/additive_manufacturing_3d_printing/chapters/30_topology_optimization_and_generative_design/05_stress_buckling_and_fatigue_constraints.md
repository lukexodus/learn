## Stress, Buckling and Fatigue Constraints


### Definition and Scope

**Stress, buckling, and fatigue constraints** are the strength-related and stability-related restrictions that turn a stiffness-driven topology optimization into a design that survives its service loads. Minimum compliance alone produces stiff structures, but it does not guarantee that local stress stays below yield, that slender members avoid buckling, or that cyclic loading does not initiate cracks. For additive manufacturing (AM), these concerns are amplified by as-built surface roughness, porosity, anisotropy, and residual stress.

Terms used throughout:

- **Compliance** $C=\mathbf{F}^T\mathbf{u}$: the work done by the external loads, an inverse measure of global stiffness. Here $\mathbf{F}$ is the load vector and $\mathbf{u}$ the displacement vector from the discretized equilibrium $\mathbf{K}\mathbf{u}=\mathbf{F}$, with stiffness matrix $\mathbf{K}$.
- **SIMP** (Solid Isotropic Material with Penalization): a density-based parametrization where each element carries a density $\rho_e\in[0,1]$ and stiffness is interpolated as $E_e=E_{min}+\rho_e^{\,p}(E_0-E_{min})$.
- **Adjoint sensitivity**: a derivative of a response with respect to many design variables obtained with at most one additional linear solve per response.
- **Von Mises stress**: an equivalent scalar stress used as a yield indicator for ductile metals.

| Failure mode | Governing physics | Why it matters in AM | Typical optimization treatment |
| --- | --- | --- | --- |
| Static yield or fracture | Local stress exceeds allowable | Stress concentrations at sharp corners, thin features, and as-built defects | Aggregated stress constraint, relaxation |
| Linear (elastic) buckling | Loss of stability of slender members under compression | Topology optimization creates slender bars | Buckling load factor constraint |
| Fatigue | Crack initiation and growth under cyclic loads | Surface roughness and porosity reduce life | Equivalent stress amplitude constraint, damage measures |
| Combined | Interaction of the above | Real parts face mixed load spectra | Multi-constraint formulation with several load cases |

The general constrained problem is:

$$\begin{aligned}
\min_{\mathbf{x}} \quad & f(\mathbf{x},\mathbf{u}) \\
\text{s.t.} \quad & \mathbf{K}(\mathbf{x})\mathbf{u}=\mathbf{F} \\
& g_{\sigma}(\mathbf{x},\mathbf{u})\le 0 \quad \text{(stress)} \\
& g_{b}(\mathbf{x},\mathbf{u})\le 0 \quad \text{(buckling)} \\
& g_{f}(\mathbf{x},\mathbf{u})\le 0 \quad \text{(fatigue)} \\
& V(\mathbf{x})\le f_vV_0, \quad 0\le x_e\le 1
\end{aligned}$$

The objective $f$ is commonly mass (stress-constrained mass minimization), but compliance minimization with additional strength constraints is also used.

### Why These Constraints Are Hard

| Difficulty | Description |
| --- | --- |
| Locality | Stress is a pointwise quantity, so a naive formulation has one constraint per element (thousands to millions) |
| Singularity | Low-density elements can carry arbitrarily small stress, so the true optimum is a degenerate "singular" solution that is unreachable by gradient methods |
| Stress concentrations | Re-entrant corners and load introduction points produce peak stress that depends on mesh resolution |
| Non-smoothness | Aggregation functions and eigenvalues can be non-differentiable at special points |
| Spurious buckling modes | Void or low-density regions produce artificial low-eigenvalue modes |
| Repeated eigenvalues | Multiple identical buckling modes make eigenvalue sensitivities non-unique |
| Cost | Stress and buckling problems need several adjoint or eigenvalue solves per iteration |
| Non-convexity | Local optima and sensitivity to initial design, continuation, and parameters |

### Illustration of the Three Failure Modes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="800" height="330" fill="#fafafa" stroke="#999999" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Stress, Buckling and Fatigue Failure Modes (svg_diagram)</text>

<text x="140" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#222222`">Stress concentration</text>

<rect x="50" y="85" width="180" height="120" fill="`#cfe3f3`" stroke="`#1f77b4`" stroke-width="2" />

<circle cx="140" cy="145" r="20" fill="`#fafafa`" stroke="`#555555`" stroke-width="2" />

<circle cx="120" cy="145" r="6" fill="`#d62728`" />

<circle cx="160" cy="145" r="6" fill="`#d62728`" />

<line x1="20" y1="145" x2="48" y2="145" stroke="`#d62728`" stroke-width="2" marker-end="url(#sb_arr)" />

<line x1="260" y1="145" x2="232" y2="145" stroke="`#d62728`" stroke-width="2" marker-end="url(#sb_arr)" />

<text x="140" y="232" text-anchor="middle" font-size="12" fill="`#222222`">Peak stress at the hole edge</text>

<text x="140" y="249" text-anchor="middle" font-size="12" fill="`#222222`">exceeds the allowable</text>

<text x="400" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#222222`">Buckling</text>

<rect x="340" y="75" width="120" height="8" fill="`#888888`" />

<rect x="340" y="235" width="120" height="8" fill="`#888888`" />

<path d="M400,83 C 425,115 375,150 400,159 C 425,168 375,205 400,235" fill="none" stroke="`#1f77b4`" stroke-width="5" />

<line x1="400" y1="52" x2="400" y2="72" stroke="`#d62728`" stroke-width="2" marker-end="url(#sb_arr)" />

<text x="400" y="272" text-anchor="middle" font-size="12" fill="`#222222`">Slender member loses stability</text>

<text x="400" y="289" text-anchor="middle" font-size="12" fill="`#222222`">before reaching yield</text>

<text x="660" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#222222`">Fatigue</text>

<line x1="560" y1="200" x2="760" y2="200" stroke="`#555555`" stroke-width="1" />

<line x1="560" y1="90" x2="560" y2="200" stroke="`#555555`" stroke-width="1" />

<path d="M570,110 C610,115 640,150 680,170 C720,185 745,190 758,192" fill="none" stroke="`#1f77b4`" stroke-width="3" />

<line x1="570" y1="168" x2="760" y2="168" stroke="`#d62728`" stroke-width="1.5" stroke-dasharray="5,4" />

<text x="765" y="172" font-size="10" fill="`#d62728`">limit</text>

<text x="660" y="218" text-anchor="middle" font-size="11" fill="`#222222`">log cycles N</text>

<text x="548" y="145" text-anchor="end" font-size="11" fill="`#222222`">S</text>

<text x="660" y="250" text-anchor="middle" font-size="12" fill="`#222222`">Stress amplitude vs cycles</text>

<text x="660" y="267" text-anchor="middle" font-size="12" fill="`#222222`">sets the allowable life</text>

</svg>

### Part I: Stress Constraints

#### Stress Computation in Density-Based Optimization

For element $e$ with displacement vector $\mathbf{u}_e$, strain-displacement matrix $\mathbf{B}$ evaluated at a chosen point (often the element centroid), and unit-modulus constitutive matrix $\mathbf{D}_0$, the **microscopic (material) stress** is

$$\boldsymbol{\sigma}_e = \mathbf{D}_0\,\mathbf{B}\,\mathbf{u}_e$$

The stress that actually exists in the solid material of a gray element is this value, not the penalized one. The SIMP-interpolated **macroscopic** stress would be $\rho_e^{p}\boldsymbol{\sigma}_e$. The standard stress-constrained formulation uses a **stress interpolation** with a smaller exponent $q<p$:

$$\boldsymbol{\sigma}_e^{*}=\rho_e^{\,q}\,\boldsymbol{\sigma}_e$$

The "$qp$-approach" ($q<p$, for example $p=3$, $q=2.5$) stems from the argument that voids should carry no stress while intermediate densities represent a porous microstructure whose local stress is higher than the macroscopic average. Values are problem-dependent [Inference: typical choices from the literature, tune for the problem].

The **von Mises equivalent stress** in plane stress with $\boldsymbol{\sigma}=[\sigma_x,\sigma_y,\tau_{xy}]^T$ is

$$\sigma_{vm}=\sqrt{\boldsymbol{\sigma}^T\mathbf{V}\boldsymbol{\sigma}}, \qquad \mathbf{V}=\begin{bmatrix}1&-\tfrac12&0\\-\tfrac12&1&0\\0&0&3\end{bmatrix}$$

and in 3D

$$\sigma_{vm}=\sqrt{\tfrac12\bigl[(\sigma_1-\sigma_2)^2+(\sigma_2-\sigma_3)^2+(\sigma_3-\sigma_1)^2\bigr]}$$

for principal stresses $\sigma_1,\sigma_2,\sigma_3$. Von Mises is appropriate for ductile metals. For brittle materials and many AM polymers or ceramics, Rankine (maximum principal stress), Drucker–Prager, or Mohr–Coulomb criteria are used instead. AM metals can show direction-dependent yield, so an orthotropic criterion such as Tsai–Hill may be needed.

#### The Singularity Problem and Relaxation

Consider a truss-like element whose area approaches zero. The force it carries can remain finite while its cross-section vanishes, so the stress diverges in a limit that cannot be reached. The feasible region contains a narrow "degenerate" branch, and gradient methods cannot reach the true optimum. Two remedies are common.

**$\varepsilon$-relaxation** (Cheng and Guo) modifies the constraint so that vanishing elements are not constrained:

$$\rho_e\,\bigl(\sigma_{vm,e}-\sigma_{allow}\bigr)\le 0 \;\;\longrightarrow\;\; \frac{\sigma_{vm,e}}{\sigma_{allow}}\;\le\;1+\frac{\varepsilon}{\rho_e}\cdot(\text{scaled form})$$

A frequently used practical form is the **qp-relaxation** (Bruggi):

$$\frac{\rho_e^{\,q}\,\sigma_{vm,e}}{\sigma_{allow}}\le 1\quad\text{(with }q<p\text{)}$$

and a second variant uses

$$\frac{\sigma_{vm,e}}{\sigma_{allow}}\le \frac{1}{\,\rho_e^{\,q}\,}\;\Longleftrightarrow\;\rho_e^{\,q}\,\frac{\sigma_{vm,e}}{\sigma_{allow}}\le 1.$$

Relaxation shifts the feasible set so that the singular region becomes reachable, and continuation (tightening the relaxation toward zero) recovers the original problem in the limit. Exact forms differ between publications, so check the definition in any given paper or code.

#### Aggregation of Local Stresses

Imposing one constraint per element is too costly. The standard remedy is to **aggregate** the local measures into a few smooth global ones.

**$p$-norm** (with exponent $P$, distinct from the SIMP exponent $p$):

$$\sigma_{PN}=\Bigl(\sum_{e=1}^{N_e}\bigl(\rho_e^{\,q}\sigma_{vm,e}\bigr)^{P}\Bigr)^{1/P}\;\ge\;\max_e\bigl(\rho_e^{\,q}\sigma_{vm,e}\bigr)$$

with the bound $\sigma_{PN}\le N_e^{1/P}\max_e(\cdot)$. Larger $P$ approximates the maximum more tightly but makes the function steeper and harder to optimize. A typical range is $P=6$ to $12$ [Inference: problem-dependent].

**Kreisselmeier–Steinhauser (KS) function** on normalized stresses $s_e=\rho_e^{\,q}\sigma_{vm,e}/\sigma_{allow}$:

$$\sigma_{KS}=\frac{1}{a}\ln\Bigl(\sum_{e=1}^{N_e}e^{\,a\,s_e}\Bigr)\;\ge\;\max_e s_e,\qquad \sigma_{KS}\le\max_e s_e+\frac{\ln N_e}{a}$$

**Aggregation scaling.** Because aggregation overestimates the maximum, a common correction is an adaptive **normalization factor** $c$, updated every iteration so that the aggregate matches the true maximum:

$$c^{(k)}=\alpha\,\frac{\max_e s_e^{(k-1)}}{\sigma_{PN}^{(k-1)}}+(1-\alpha)\,c^{(k-1)},\qquad g_\sigma=c^{(k)}\,\sigma_{PN}-1\le0$$

with $\alpha\in(0,1]$ and the factor frozen when computing sensitivities of the current iteration [Inference: widely used heuristic, convergence is not guaranteed].

**Domain partitioning (regional constraints).** Instead of one global aggregate, the domain is divided into $N_r$ regions with one aggregated constraint each. This gives a tighter approximation of the maximum at moderate cost.

| Method | Number of constraints | Accuracy of the maximum | Cost |
| --- | --- | --- | --- |
| Local (per element) | $N_e$ | Exact | Very high, usually impractical |
| Global $p$-norm or KS | 1 | Poor without scaling | Low |
| Regional aggregation | 10 to a few hundred | Good | Moderate |
| Active-set local constraints | Only violated or near-active elements | Good | Moderate, but sets change between iterations |

**Augmented Lagrangian** formulations treat the local stress constraints with multipliers and a quadratic penalty, so each element is controlled without a huge constraint count. They work well with first-order optimizers but need careful tuning of penalty parameters.

#### Stress Sensitivities via the Adjoint Method

Let $g(\mathbf{x},\mathbf{u}(\mathbf{x}))$ be the aggregated stress response. With a fixed load vector, the chain rule gives

$$\frac{dg}{dx_e}=\frac{\partial g}{\partial x_e}\Bigr|_{\mathbf{u}}+\boldsymbol{\lambda}^T\Bigl(-\frac{\partial\mathbf{K}}{\partial x_e}\mathbf{u}\Bigr)$$

where the **adjoint vector** $\boldsymbol{\lambda}$ solves

$$\mathbf{K}\boldsymbol{\lambda}=\Bigl(\frac{\partial g}{\partial\mathbf{u}}\Bigr)^T$$

Because the stress aggregate depends on $\mathbf{u}$ through all element stresses, a single aggregated constraint needs exactly one adjoint solve per iteration. The partial derivative with respect to $\mathbf{u}$ follows from

$$\frac{\partial\sigma_{vm,e}}{\partial\mathbf{u}_e}=\frac{1}{\sigma_{vm,e}}\,\mathbf{B}^T\mathbf{D}_0^T\mathbf{V}\,\boldsymbol{\sigma}_e$$

(taking $\sigma_{vm}=\sqrt{\boldsymbol{\sigma}^T\mathbf{V}\boldsymbol{\sigma}}$ and $\boldsymbol{\sigma}=\mathbf{D}_0\mathbf{B}\mathbf{u}_e$), assuming a symmetric $\mathbf{V}$. A division by $\sigma_{vm,e}$ requires protection against zero stress, for example by adding a small constant inside the square root.

The cost scales with the number of independent constraints, so regional aggregation with $N_r$ regions needs $N_r$ adjoint solves per iteration (using one factorization of $\mathbf{K}$ reused for all right-hand sides makes this affordable).

#### Stress Concentrations, Mesh, and Boundary Quality

| Issue | Description | Remedy |
| --- | --- | --- |
| Boundary stress accuracy | Diffuse density boundaries on a regular grid give poor stress at the interface (stair-stepping) | Level set with cut-element or body-fitted analysis, mesh refinement near boundaries, post-optimization shape optimization |
| Re-entrant corners | Theoretical singularity, stress grows with mesh refinement | Minimum radius control, filter, fillets in post-processing |
| Load introduction | Point loads cause unphysical stress | Distribute loads over a pad, add non-design solid padding |
| Mesh dependence | Aggregated stress depends on element size | Regularization by filter, mesh convergence study on the final geometry |

#### Example: Stress Aggregation and Sensitivity Check

The following self-contained example builds a small 1D bar network, computes element stress, applies the $p$-norm, and verifies the adjoint sensitivity against a finite difference. It uses axial bar elements in series, where the stiffness is $k_e=E_e A/L$ and the stress is $\sigma_e=E_0\,u_{e}'/L$ in the solid.

```python
import numpy as np

# Chain of n axial bar elements (fixed at node 0, tip load at node n)
n, A, L, E0, Emin, p, q, P = 6, 1.0, 1.0, 1.0, 1e-9, 3.0, 2.5, 8.0
F_tip = 1.0

def solve(rho):
    E = Emin + rho**p * (E0 - Emin)
    K = np.zeros((n + 1, n + 1))
    for e in range(n):
        k = E[e] * A / L
        K[e:e+2, e:e+2] += k * np.array([[1, -1], [-1, 1]])
    F = np.zeros(n + 1); F[n] = F_tip
    u = np.zeros(n + 1)
    u[1:] = np.linalg.solve(K[1:, 1:], F[1:])
    return K, u

def stress(rho, u):
    strain = (u[1:] - u[:-1]) / L
    return E0 * strain                       # material (microscopic) stress

def g_pnorm(rho):
    K, u = solve(rho)
    s = rho**q * np.abs(stress(rho, u))
    return (np.sum(s**P))**(1.0 / P)

def g_pnorm_adjoint(rho):
    K, u = solve(rho)
    sig = stress(rho, u)
    s = rho**q * np.abs(sig)
    G = (np.sum(s**P))**(1.0 / P)
    dG_ds = G**(1 - P) * s**(P - 1)          # dG/ds_e
    # ds_e/du: sigma_e = E0*(u_{e+1}-u_e)/L ; s_e = rho^q |sigma_e|
    dG_du = np.zeros(n + 1)
    sgn = np.sign(sig)
    for e in range(n):
        c = dG_ds[e] * rho[e]**q * sgn[e] * E0 / L
        dG_du[e + 1] += c
        dG_du[e] -= c
    K_ff = K[1:, 1:]
    lam = np.zeros(n + 1)
    lam[1:] = np.linalg.solve(K_ff, dG_du[1:])
    grad = np.zeros(n)
    for e in range(n):
        dE = p * rho[e]**(p - 1) * (E0 - Emin)
        du_e = u[e + 1] - u[e]
        dKu = dE * A / L * du_e                # (dK/drho_e u) projected on element dofs
        lam_e = lam[e + 1] - lam[e]
        explicit = dG_ds[e] * q * rho[e]**(q - 1) * np.abs(sig[e])
        grad[e] = explicit - lam_e * dKu
    return G, grad

rho = np.array([0.9, 0.8, 0.7, 0.9, 0.6, 0.8])
G, grad = g_pnorm_adjoint(rho)
h, i = 1e-6, 2
rp, rm = rho.copy(), rho.copy()
rp[i] += h; rm[i] -= h
fd = (g_pnorm(rp) - g_pnorm(rm)) / (2 * h)
print(f"p-norm stress aggregate: {G:.6f}")
print(f"adjoint dG/drho[{i}]    : {grad[i]:.8f}")
print(f"finite difference       : {fd:.8f}")
```

**Output** (the aggregate and gradients depend on the input values, and the two derivative values should agree to about six or more significant digits):

```text
p-norm stress aggregate: <value>
adjoint dG/drho[2]    : <value>
finite difference       : <value>
```

Because every element of a series chain carries the same axial force, the material stress $E_0\,\varepsilon_e$ equals $F/(A\rho_e^{\,p})$ in the interpolated model, so a thin (low-density) element carries a large material stress. The relaxed measure $\rho_e^{\,q}\sigma_e$ then falls with density as $\rho_e^{\,q-p}$ and penalizes thinning, which is the intended effect. The exact printed values are [Unverified] and depend on NumPy version and platform.

### Part II: Buckling Constraints

#### Linearized Buckling Eigenproblem

Under a reference load $\mathbf{F}$, the displacement $\mathbf{u}$ is obtained from the linear static solve. The **geometric (initial stress) stiffness matrix** $\mathbf{K}_G(\mathbf{u})$ captures the stiffening or softening effect of the pre-existing stress state. The **linear buckling** problem seeks load multipliers $\lambda_i$ and mode shapes $\boldsymbol{\phi}_i$:

$$\bigl(\mathbf{K}+\lambda_i\,\mathbf{K}_G\bigr)\,\boldsymbol{\phi}_i=\mathbf{0}$$

The smallest positive $\lambda_1$ is the **critical load factor**: buckling occurs at load $\lambda_1\mathbf{F}$ in the idealized linear model. Real structures have imperfections (geometric deviations, residual stress, material scatter) that lower the actual limit, and the linear analysis ignores post-buckling behavior. A design factor is therefore applied:

$$\lambda_1\ge\lambda_{req}\qquad(\lambda_{req}>1)$$

An equivalent eigenproblem written for compression-positive $\mathbf{K}_G$ uses $(\mathbf{K}-\lambda\mathbf{K}_G)\boldsymbol{\phi}=\mathbf{0}$, so check the sign convention of any source. In **nonlinear** buckling analyses (for imperfection-sensitive shells and snap-through), a path-following approach is needed, which is far more expensive.

For a cross-check on a simple case, the Euler critical load for a pin-ended column of length $L$, modulus $E$, and second moment of area $I$ is

$$P_{cr}=\frac{\pi^2EI}{L^2}$$

and the stress at buckling for slender members is $\sigma_{cr}=\pi^2E/(L/r)^2$ with radius of gyration $r$. Compare optimized trusses with this relation for sanity checks.

#### Interpolation of the Geometric Stiffness

$\mathbf{K}_G$ is assembled from element matrices scaled by the element stress state. In topology optimization, a consistent choice is

$$\mathbf{K}_G=\sum_e\rho_e^{\,p_G}\,\mathbf{k}_{G,e}\bigl(\boldsymbol{\sigma}_e\bigr)$$

with the exponent $p_G$ controlling how void elements contribute. Because stiffness scales as $\rho^p$ and $\mathbf{K}_G$ is stress-dependent, void and very low density elements produce an ill-conditioned pair $(\mathbf{K},\mathbf{K}_G)$, creating **spurious localized buckling modes** with very low eigenvalues. Remedies:

| Remedy | Description |
| --- | --- |
| Different interpolation for $\mathbf{K}_G$ | Use $\rho^{p_G}$ with $p_G$ close to or larger than $p$ so that $\mathbf{K}_G$ decays at least as fast as $\mathbf{K}$ |
| Element removal | Exclude elements below a density threshold from the eigenproblem |
| Modified stiffness for voids | Scale void stiffness so it does not generate artificial low-energy modes |
| Mode filtering | Discard modes that localize in low-density regions (for example by an energy-based criterion on each mode) |
| Filter and projection | Reduce gray regions that host spurious modes |

#### Eigenvalue Sensitivity

For a simple (non-repeated) eigenvalue with $\boldsymbol{\phi}_i$ normalized so that $\boldsymbol{\phi}_i^T\mathbf{K}_G\boldsymbol{\phi}_i=-1$ (a convention that makes the formula below hold), the derivative is

$$\frac{\partial\lambda_i}{\partial x_e}=\boldsymbol{\phi}_i^T\Bigl(\frac{\partial\mathbf{K}}{\partial x_e}+\lambda_i\frac{\partial\mathbf{K}_G}{\partial x_e}\Bigr)\boldsymbol{\phi}_i\;+\;\boldsymbol{\gamma}_i^T\Bigl(-\frac{\partial\mathbf{K}}{\partial x_e}\mathbf{u}\Bigr)$$

where the second term accounts for the dependence of $\mathbf{K}_G$ on $\mathbf{u}$, with the adjoint vector $\boldsymbol{\gamma}_i$ satisfying

$$\mathbf{K}\boldsymbol{\gamma}_i=\lambda_i\,\Bigl(\frac{\partial(\boldsymbol{\phi}_i^T\mathbf{K}_G\boldsymbol{\phi}_i)}{\partial\mathbf{u}}\Bigr)^T$$

Normalization and sign conventions vary, so verify any implementation against finite differences. Eigenvalue derivatives are **not** valid for repeated eigenvalues, where the eigenvalue is only directionally differentiable. Symmetric structures often have repeated critical eigenvalues, so a common approach is to constrain a **cluster** of the lowest $m$ eigenvalues.

#### Constraint Formulation

A single constraint on $\lambda_1$ is non-smooth when modes cross. Smooth alternatives:

**Aggregated eigenvalue constraint** using the $p$-norm of the reciprocals (so that the smallest $\lambda$ dominates):

$$\Lambda_{agg}=\Bigl(\sum_{i=1}^{m}\lambda_i^{-P}\Bigr)^{1/P}\le\frac{1}{\lambda_{req}}$$

**Bound formulation**: introduce an auxiliary variable $\beta$ and require

$$\lambda_i\ge\beta,\quad i=1,\dots,m,\qquad \text{maximize }\beta$$

This "max-min" structure handles mode switching and is suitable for MMA or SQP optimizers.

| Approach | Pros | Cons |
| --- | --- | --- |
| Single $\lambda_1\ge\lambda_{req}$ | Simple | Fails at mode crossings, oscillation |
| Constrain $m$ lowest eigenvalues separately | Clear meaning | $m$ constraints and $m$ sensitivity sets |
| Aggregated reciprocal norm | One constraint, smooth | Over-conservative, depends on $P$ |
| Bound formulation | Robust to crossings | Extra variable and constraints |

**Local versus global buckling.** The elements of an optimized truss-like layout behave like struts, so per-member Euler checks on the interpreted geometry provide an independent verification. For finite-element eigenanalysis, a refined mesh is needed to capture local instability of thin walls, and shells and plates may require dedicated formulations.

#### Example: Euler Buckling Check of a Strut Member

A strut of the optimized layout is idealized as a pin-ended circular rod, with length $L=120\ \text{mm}$, diameter $d=6\ \text{mm}$, aluminum modulus $E=70\ \text{GPa}$, and an axial compressive load $F_c=1.5\ \text{kN}$.

$$I=\frac{\pi d^4}{64}=\frac{\pi(6)^4}{64}\approx63.62\ \text{mm}^4,\qquad P_{cr}=\frac{\pi^2EI}{L^2}=\frac{\pi^2\,(70{,}000)(63.62)}{120^2}\approx3052\ \text{N}$$

The buckling load factor for this member is

$$\lambda=\frac{P_{cr}}{F_c}=\frac{3052}{1500}\approx2.03$$

so the strut satisfies $\lambda\ge1.5$ but fails a requirement of $\lambda_{req}=3$ [assuming pin-ended conditions, which are conservative relative to clamped ends]. The slenderness ratio is $L/r=120/1.5=80$, since $r=d/4$. Real AM struts have rough surfaces, dimensional deviation from the nominal diameter, and possible residual curvature, all of which lower the capacity, so apply a knock-down factor based on test data.

### Part III: Fatigue Constraints

#### Fatigue Fundamentals

Cyclic loading can fracture parts at stress levels well below the static strength. Three regimes and approaches are used.

| Approach | Basis | Applicable regime | Typical input |
| --- | --- | --- | --- |
| Stress-life (S–N) | Stress amplitude versus cycles to failure | High-cycle fatigue ($N\gtrsim10^4$), mostly elastic | S–N curve, endurance limit, mean stress model |
| Strain-life ($\varepsilon$–N) | Local strain amplitude | Low-cycle fatigue with plasticity | Coffin–Manson and Basquin parameters |
| Fracture mechanics | Crack growth rate versus stress intensity range | Damage-tolerant design with known defects | Paris law constants, initial flaw size |

**Basquin's relation** for the S–N curve in the high-cycle regime:

$$\sigma_a=\sigma_f'\,(2N_f)^{b}$$

with fatigue strength coefficient $\sigma_f'$ and exponent $b<0$. **Paris' law** for crack growth:

$$\frac{da}{dN}=C\,(\Delta K)^{m},\qquad \Delta K=Y\,\Delta\sigma\sqrt{\pi a}$$

with geometry factor $Y$, stress range $\Delta\sigma$, crack length $a$, and material constants $C$ and $m$.

**Mean stress effects.** Tensile mean stress reduces life. The **Goodman** relation gives an equivalent fully reversed amplitude:

$$\sigma_{ar}=\frac{\sigma_a}{1-\sigma_m/\sigma_u}$$

where $\sigma_m$ is the mean stress and $\sigma_u$ the ultimate tensile strength. **Gerber** uses $1-(\sigma_m/\sigma_u)^2$ in the denominator and is less conservative. Goodman is a common conservative choice for metals [Inference: model selection should follow the material data available].

**Multiaxial and proportional loading.** An equivalent amplitude and mean can be formed from von Mises amplitudes of the alternating and mean stress tensors, or by a critical-plane criterion (Findley, Dang Van, Smith–Watson–Topper). For non-proportional loading, simple von Mises-based criteria can be unconservative.

#### Fatigue in AM: What Changes

| Factor | Effect on fatigue | Optimization implication |
| --- | --- | --- |
| As-built surface roughness | Surface notches that initiate cracks, often dominant | Strong knock-down factor, machining allowance on critical surfaces |
| Internal defects (lack-of-fusion, gas pores) | Subsurface initiation sites, scatter in life | Damage-tolerant approach, HIP or inspection requirements |
| Residual stress | Acts as tensile mean stress, often reducing life | Stress-relief heat treatment, distortion-aware design |
| Anisotropy | Properties differ along and across layers | Orientation-dependent allowables |
| Microstructure | Process-dependent grain structure and phases | Coupon data for the specific material and process |
| Downskin and overhang regions | Rougher than upskin and vertical walls | Penalize or avoid load-critical downskin surfaces |

Published AM fatigue data show large scatter and strong dependence on machine, parameters, orientation, and post-processing, so allowables must come from coupon tests representative of the final part [Unverified: no universal values].

#### Equivalent Stress Constraint Approach (Practical Method)

A widely used and cost-effective route reduces fatigue to a **static constraint on an equivalent stress** using a Haigh-diagram or Goodman-type criterion. For each element $e$ with alternating stress $\sigma_{a,e}$ and mean stress $\sigma_{m,e}$ (from the loading cycle between load cases $\mathbf{F}_{max}$ and $\mathbf{F}_{min}$):

$$\sigma_{a,e}=\tfrac12\bigl(\sigma_{vm}[\boldsymbol{\sigma}_{max}-\boldsymbol{\sigma}_{min}]\bigr),\qquad \sigma_{m,e}=\tfrac12\,\sigma_{vm}[\boldsymbol{\sigma}_{max}+\boldsymbol{\sigma}_{min}]\cdot\operatorname{sign}\bigl(\operatorname{tr}(\boldsymbol{\sigma}_{max}+\boldsymbol{\sigma}_{min})\bigr)$$

The sign of the hydrostatic part gives mean stress its tensile or compressive sense. The Goodman-based safety measure is

$$\frac{\sigma_{a,e}}{\sigma_{e}^{*}}+\frac{\sigma_{m,e}}{\sigma_u}\le\frac{1}{n_f}$$

with $\sigma_e^{*}$ the endurance limit corrected by a **Marin-type knock-down product**

$$\sigma_e^{*}=k_{surf}\,k_{size}\,k_{load}\,k_{rel}\,k_{AM}\,\sigma_e'$$

where $\sigma_e'$ is the endurance limit of polished specimens, $k_{surf}$ the surface factor (low for as-built surfaces), $k_{size}$ the size factor, $k_{load}$ the loading factor, $k_{rel}$ a reliability factor, and $k_{AM}$ an AM-specific factor covering defects and anisotropy. The factors are calibrated from tests, and $n_f$ is the design safety factor. The relaxed and aggregated treatment follows the stress constraints in Part I, with a $p$-norm of the left-hand side.

This method is **infinite-life** or fixed-life by design, and it does not provide a numeric life estimate. It is suitable for early design but should be backed by detailed fatigue analysis of the final geometry.

#### Damage-Based and Life-Based Formulations

For finite life under a load spectrum, **Palmer–Miner linear damage accumulation** gives

$$D=\sum_{k=1}^{n_b}\frac{n_k}{N_k(\sigma_{a,k})}\le1$$

where $n_k$ cycles are applied at amplitude level $\sigma_{a,k}$ and $N_k$ is the S–N life at that level. In topology optimization the local damage $D_e$ per element is aggregated, for example

$$g_f=\Bigl(\sum_e D_e^{\,P}\Bigr)^{1/P}-D_{allow}\le0$$

Rainflow counting is needed for variable-amplitude histories, which does not have a closed-form derivative. Common workarounds are to precompute a small set of load cases that represent the spectrum, or to use the frequency-domain approach for random loading, where the damage depends on the stress power spectral density. Because S–N curves are steep, the damage is highly nonlinear in stress, so scale the aggregation parameters carefully. [Inference: these formulations are less mature than static stress constraints and often need problem-specific scaling.]

#### Fracture Mechanics and Defect-Tolerant Design

Given an assumed initial flaw $a_0$ (for example from non-destructive inspection limits), the life from Paris' law is obtained by integration:

$$N_f=\int_{a_0}^{a_c}\frac{da}{C\,(Y\Delta\sigma\sqrt{\pi a})^{m}}$$

with critical crack length $a_c$ from the fracture toughness $K_{IC}$:

$$a_c=\frac{1}{\pi}\Bigl(\frac{K_{IC}}{Y\sigma_{max}}\Bigr)^2$$

In optimization, the fracture-based requirement is often turned into a conservative stress limit at the critical locations, or it is verified after optimization on the interpreted geometry because crack-tip fields need very fine meshes.

#### Example: Goodman Check and Life Estimate

A tension-loaded bracket member sees a load cycle between $F_{min}=0.2\ \text{kN}$ and $F_{max}=2.0\ \text{kN}$ on a cross-section of area $A=20\ \text{mm}^2$. The material has $\sigma_u=480\ \text{MPa}$ and polished endurance limit $\sigma_e'=130\ \text{MPa}$ [illustrative values, not measured data]. As-built surface and defects are covered by a combined knock-down $k_{surf}k_{AM}=0.5$, and the other Marin factors are taken as 1.

$$\sigma_{max}=\frac{2000}{20}=100\ \text{MPa},\qquad\sigma_{min}=\frac{200}{20}=10\ \text{MPa}$$



$$\sigma_a=\frac{100-10}{2}=45\ \text{MPa},\qquad\sigma_m=\frac{100+10}{2}=55\ \text{MPa}$$

Corrected endurance limit: $\sigma_e^{*}=0.5\times130=65\ \text{MPa}$. The Goodman safety factor $n_f$ satisfies

$$\frac{1}{n_f}=\frac{\sigma_a}{\sigma_e^{*}}+\frac{\sigma_m}{\sigma_u}=\frac{45}{65}+\frac{55}{480}=0.692+0.115=0.807\;\Rightarrow\;n_f\approx1.24$$

The member passes an infinite-life check with a safety factor of about 1.24. The comparison shows that the knock-down factor, not the nominal strength, dominates the result: with polished surfaces ($k=1$), $1/n_f=45/130+0.115=0.461$ and $n_f\approx2.17$. For a design requirement of $n_f\ge1.5$, the member is rejected in the as-built condition but accepted after surface finishing, which is precisely the trade-off the optimizer can explore through a machining allowance.

### Combined Formulation and Algorithms

A typical strength-aware topology optimization combines the elements above:

$$\begin{aligned}
\min_{\mathbf{x}}\quad & V(\tilde{\boldsymbol\rho}(\mathbf{x}))\ \ (\text{or compliance}) \\
\text{s.t.}\quad & \mathbf{K}\mathbf{u}_k=\mathbf{F}_k,\ \ k=1,\dots,N_{lc} \\
& c_\sigma\,\sigma_{PN,r}(\mathbf{x})\le1,\ \ r=1,\dots,N_r \\
& \lambda_{1}(\mathbf{x})\ge\lambda_{req} \ \ \text{or}\ \ \Lambda_{agg}\le1/\lambda_{req} \\
& \sigma_{PN}^{fat}(\mathbf{x})\le1/n_f \\
& \text{filter, projection, and AM constraints}
\end{aligned}$$

| Optimizer | Suitability | Notes |
| --- | --- | --- |
| MMA / GCMMA | Standard choice | Handles tens to a few hundred constraints, convex separable approximations |
| SQP, SLSQP | Small problems | Dense linear algebra limits size |
| Augmented Lagrangian with first-order updates | Many local stress constraints | Penalty tuning required |
| Interior point (IPOPT) | Moderate constraint counts | Needs good Jacobians |
| OC | Not suitable | Only one volume constraint |

Practical ingredients for convergence: a gradual tightening continuation of the stress relaxation, $p$ and $\beta$; conservative move limits (0.05 to 0.1); normalization of constraints to order one; and adaptive aggregation scaling.

### Interaction with Manufacturing Constraints

| Interaction | Effect | Mitigation |
| --- | --- | --- |
| Minimum feature size and filter radius | Filtering blurs corners, which lowers stress concentration in the density field but not in the true geometry | Verify stress on the interpreted geometry with a refined mesh |
| Overhang-aware design | 45° members create diamond holes with sharp corners | Add minimum-radius or fillet post-processing, re-check stress |
| Orientation | Layer direction changes allowable stress and fatigue life | Use direction-dependent allowables, check load path alignment |
| Residual stress | Acts as additional mean stress | Stress relief, process simulation, conservative mean-stress model |
| Surface finish | Downskin and as-built surfaces are weakest | Apply different knock-down factors by surface type, add machining stock on critical faces |
| Lattices and graded structures | Strut-level stress concentrations at nodes and buckling of slender struts | Node fillets, strut slenderness limit, homogenization-based stress amplification factors |

### Workflow

```mermaid
flowchart TD
    A["Define load cases, load spectrum, safety factors, AM process and material allowables"] --> B["Set design domain, non-design regions, load pads"]
    B --> C["Initialize densities, continuation and relaxation parameters"]
    C --> D["Density filter, projection, AM filters"]
    D --> E["FEA for each load case"]
    E --> F["Stress: qp-relaxed element stress, regional p-norm aggregation"]
    E --> G["Buckling: assemble KG, solve lowest m eigenpairs, filter spurious modes"]
    E --> H["Fatigue: alternating and mean stress, Goodman with knock-down factors"]
    F --> I["Adjoint sensitivities"]
    G --> I
    H --> I
    I --> J["Chain rule through filters"]
    J --> K["MMA update"]
    K --> L{"Converged, near-binary, constraints satisfied?"}
    L -- "No" --> M["Update scaling factors, tighten relaxation, increase p and beta"]
    M --> D
    L -- "Yes" --> N["Extract geometry, smooth, add fillets, rebuild CAD"]
    N --> O["Verify: refined FEA stress, buckling analysis, fatigue assessment, DfAM checks"]
    O --> P{"Requirements met?"}
    P -- "No" --> Q["Revise limits, knock-downs, or constraint weights"]
    Q --> B
    P -- "Yes" --> R["Build, post-process, test coupons and part"]
```

### Worked Example: Stress-Constrained L-Bracket

**Problem.** The classical L-shaped bracket benchmark has a design domain formed by an $L$ with a $100\ \text{mm}\times100\ \text{mm}$ outer square minus a $60\ \text{mm}\times60\ \text{mm}$ corner, with the top edge fixed and a vertical point load at the free end of the horizontal arm, spread over a short pad. Material is aluminum alloy with $E_0=70\ \text{GPa}$, $\nu=0.33$, allowable (yield-based) stress $\sigma_{allow}=200\ \text{MPa}$ [illustrative], thickness $5\ \text{mm}$.

| Item | Setting |
| --- | --- |
| Mesh | $200\times200$ square elements on the bounding square, $0.5\ \text{mm}$ each, with the removed corner as frozen void |
| Objective | Minimize volume |
| Constraints | $\sigma_{vm}\le\sigma_{allow}$ via regional $p$-norm (e.g., $N_r=20$ regions, $P=8$), with $qp$-relaxation ($p=3$, $q=2.5$) |
| Filter and projection | $r_{min}=1.5\ \text{mm}$, $\beta$ from 1 to 16 |
| Optimizer | MMA, move limit 0.05 to 0.1 |
| Aggregation scaling | Adaptive factor $c$ with $\alpha=0.5$ |
| Reference runs | (A) compliance-minimizing at 40% volume, (B) stress-constrained volume minimization, (C) (B) plus buckling constraint $\lambda_1\ge2$ |

**Procedure.**

1. Run (A) and evaluate the maximum von Mises stress on the thresholded geometry, usually concentrated at the inner corner.
2. Run (B), record volume, maximum stress, and compare the geometry near the re-entrant corner.
3. Run (C) and compare member slenderness and the critical load factor.
4. Re-analyze all three with a refined body-fitted mesh and fillets.

**Expected qualitative trends.** The compliance-optimal design (A) typically shows a sharp or nearly sharp inner corner and stress peaks well above the target at the corner. The stress-constrained design (B) rounds the corner and distributes material to lower the peak, at the price of higher compliance and often higher volume than the compliance-optimal design at the same stiffness [Unverified: magnitudes depend on mesh and parameters]. Adding buckling (C) typically thickens compressed members and shortens unbraced lengths. Peak stress on the interpreted geometry may still exceed the aggregated value, so the post-optimization check governs.

**Verification of the interpreted part.**

1. Threshold at $\tilde\rho=0.5$, smooth, and build a watertight mesh.
2. Mesh-converge the peak von Mises stress away from singular points and compare against $\sigma_{allow}$ with the required safety factor.
3. Run a linear buckling analysis on the refined mesh and compare $\lambda_1$ with $\lambda_{req}$.
4. Compute alternating and mean stress for the service cycle and assess with the knock-down Goodman criterion or a validated fatigue tool.
5. Confirm that overhang, thickness, and powder-removal constraints remain satisfied after smoothing.

### Verification, Validation, and Pitfalls

**Verification checklist:**

1. Check stress aggregate sensitivities against central finite differences on several design variables.
2. Check buckling eigenvalue sensitivities against finite differences, avoiding states with repeated eigenvalues.
3. Inspect the lowest buckling modes for spurious localization in low-density regions.
4. Run mesh convergence on the final geometry, evaluating stress away from singularities.
5. Compare aggregated stress to the true maximum, and update scaling if they diverge.
6. Validate allowables with coupons built with the same machine, parameters, orientation, and post-processing.

**Common pitfalls:**

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using penalized (macroscopic) stress | Stress in gray regions understated, design fails after thresholding | Use the material stress with $qp$-relaxation |
| Global aggregate without scaling | Over-conservative or unsafe design | Adaptive scaling, regional aggregation |
| $P$ too large | Noisy gradients, optimizer stalls | Moderate $P$ with continuation |
| Ignoring singular optima | Designs stuck in poor local minima | Relaxation with progressive tightening |
| Stress at coarse-mesh boundaries trusted | Peak stress underpredicted | Refined verification, level set or body-fitted analysis |
| Spurious buckling modes | Optimizer thickens void regions or oscillates | Modify $\mathbf{K}_G$ interpolation, filter modes |
| Repeated eigenvalue handled as simple | Wrong gradient, divergence | Constrain a cluster, bound formulation |
| Linear buckling used for imperfection-sensitive parts | Unconservative capacity | Apply knock-down, run nonlinear buckling with imperfections |
| Fatigue handled with polished-specimen data | Early failure at as-built surfaces | Marin-type knock-down factors from AM test data |
| Mean stress from residual stress omitted | Overestimated life | Include residual stress or use conservative mean-stress model |
| Single load case | Design fails under unmodeled loads | Include all critical load cases and combinations |
| Treating the infinite-life check as a life prediction | Misleading life claims | Use damage-based or fracture-mechanics analysis for finite life |

### Software and Tools

Commercial tools with stress, buckling, or fatigue capabilities in optimization include Altair OptiStruct and Inspire, Ansys Mechanical (with nCode DesignLife for fatigue post-processing), Abaqus with Tosca and fe-safe, Siemens Simcenter, and nTop. Process simulation for residual stress and distortion is offered by several vendors. Open-source and research resources include FEniCS or Firedrake with adjoint tooling, PETSc and SLEPc (for large eigenproblems), and compact topology optimization codes extended with stress aggregation. Feature sets and product names change frequently, so consult current documentation.

**Key Points**

- Strength constraints complement stiffness objectives: stress guards against yield, buckling guards against instability of slender members, and fatigue guards against crack initiation under cyclic loading.
- Local stress constraints suffer from the singularity phenomenon. Relaxation ($qp$ or $\varepsilon$) and aggregation ($p$-norm, KS, regional) make the problem tractable, and adaptive scaling corrects the aggregate toward the true maximum.
- Stress sensitivities use one adjoint solve per aggregated constraint, and the cost grows with the number of regions.
- Buckling constraints use the linear eigenproblem $(\mathbf{K}+\lambda\mathbf{K}_G)\boldsymbol{\phi}=\mathbf{0}$, with special care for spurious low-density modes, repeated eigenvalues, and imperfection sensitivity.
- Practical fatigue constraints reduce the cyclic problem to an equivalent stress limit through a Goodman-type criterion with AM knock-down factors, while damage-based and fracture-based formulations are more accurate but less mature in optimization.
- AM-specific factors (as-built roughness, internal defects, residual stress, anisotropy, downskin quality) usually dominate fatigue performance and must be calibrated with coupon data.
- Boundary accuracy limits stress prediction on density grids, so verify with a refined analysis on the interpreted geometry, add fillets, and validate with tests.

**Related Topics**

- Stress-constrained topology optimization with level set and cut-element analysis
- Aggregation methods: $p$-norm, KS, regional, and augmented Lagrangian
- Eigenvalue optimization and handling of repeated eigenvalues
- Nonlinear and imperfection-sensitive buckling in optimization
- Fatigue-constrained topology optimization with critical-plane criteria
- Damage-tolerant design and defect-aware optimization for AM
- Residual stress and inherent strain in strength-aware design
- Robust and reliability-based topology optimization
- Lattice structure strength, node stress concentration, and strut buckling
- Post-processing and verification: fillets, shape optimization, and test planning