## Multivariable Control and Decoupling


### Overview

A **multivariable (MIMO) system** has several inputs and several outputs that interact: changing one input moves more than one output. Industrial plants are full of such coupling. Examples include distillation columns (reflux and reboil rates affect both top and bottom compositions), HVAC zones (neighboring rooms exchange heat), robot manipulators (each joint torque affects every joint's motion), multi-axis motion stages, chemical reactors, and multi-rotor aircraft.

Designing one independent single-loop controller per input-output pair (**decentralized control**) works only when interaction is weak. When interaction is strong, loops fight each other, and a tuning that is stable and fast for each loop in isolation can be oscillatory or unstable once all loops are closed. **Multivariable control** addresses this by designing the controller with the full coupling in view. **Decoupling** is the family of techniques that cancels or removes the interaction so that each output responds to only one (new) input, which lets single-loop design be reused on the decoupled channels.

In Cyber-Physical Systems (CPS) and Industry 4.0, multivariable methods matter because plants are increasingly integrated (energy, material, and information flows are coupled), and the controller runs on networked, shared hardware where one coordinated MIMO controller can replace many interacting loops.

### Prerequisite Refresher: MIMO State-Space and Transfer Matrices

A linear time-invariant (LTI) MIMO system with $m$ inputs and $p$ outputs in state-space form is

$$\dot{x}=Ax+Bu,\qquad y=Cx+Du$$

with $x\in\mathbb{R}^n$, $u\in\mathbb{R}^m$, $y\in\mathbb{R}^p$. Its **transfer matrix** is

$$G(s)=C(sI-A)^{-1}B+D$$

where entry $G_{ij}(s)$ maps input $j$ to output $i$. Off-diagonal entries are the interaction paths. In the frequency domain, $y(s)=G(s)u(s)$. The **Smith-McMillan form** generalizes poles and zeros to matrices. MIMO **poles** are the eigenvalues of $A$ (for a minimal realization), and MIMO **transmission zeros** are values of $s$ where $G(s)$ loses rank, which can be nonzero even when every individual entry has no such zero.

**Key Points**

- Direction matters in MIMO systems. The gain of $G(j\omega)$ depends on the input direction and is bounded by the singular values $\underline{\sigma}(G)\le\lVert Gu\rVert/\lVert u\rVert\le\bar{\sigma}(G)$.
- A system can be stable in each individual loop and still be unstable when the loops are closed together, and the reverse can also occur.
- The pole locations of $G(s)$ are not determined by the diagonal elements alone.

### Interaction Analysis

#### Relative Gain Array (RGA)

The **RGA** measures steady-state or frequency-dependent interaction and guides input-output pairing for square systems:

$$\Lambda(G)=G\circ\left(G^{-1}\right)^\top$$

where $\circ$ denotes the element-wise (Hadamard) product. Entry $\lambda_{ij}$ is the ratio of the gain from $u_j$ to $y_i$ when all other loops are open to that gain when all other outputs are held perfectly at zero (all other loops closed with perfect control).

Properties:

- Rows and columns each sum to $1$.
- It is independent of input and output scaling.
- $\lambda_{ij}=1$ means that closing the other loops does not change the gain of the $(i,j)$ pair. No interaction.
- $\lambda_{ij}$ between $0$ and $1$ indicates interaction that reduces the effective gain.
- $\lambda_{ij}<0$ means closing the other loops flips the sign of the gain, so pairing on that element is dangerous. It leads to instability if the other loops fail or saturate (loop-integrity problem).
- Large $\lambda_{ij}$ (for example above 5 to 10) indicates a strongly ill-conditioned plant.

**Pairing rule of thumb.** Prefer pairings with $\lambda_{ij}$ close to $1$ and avoid negative ones. The common guideline (Niederlinski-type conditions) is that, for stable decentralized control with integral action, the pairing should not produce a negative Niederlinski index $N=\det G(0)/\prod_i G_{ii}(0)$.

**Example**

A 2×2 plant with steady-state gain matrix

$$G(0)=\begin{bmatrix}2&1.5\\1&2\end{bmatrix}$$

has inverse

$$G(0)^{-1}=\frac{1}{2.5}\begin{bmatrix}2&-1.5\\-1&2\end{bmatrix}=\begin{bmatrix}0.8&-0.6\\-0.4&0.8\end{bmatrix}$$

The RGA is

$$\Lambda=G\circ G^{-\top}=\begin{bmatrix}2&1.5\\1&2\end{bmatrix}\circ\begin{bmatrix}0.8&-0.4\\-0.6&0.8\end{bmatrix}=\begin{bmatrix}1.6&-0.6\\-0.6&1.6\end{bmatrix}$$

Each row and column sums to $1$. The diagonal pairing has $\lambda_{11}=1.6>1$ with positive entries, so it is acceptable, but the notable interaction ($1.6\ne1$) tells us that the effective gain of each loop will change by a factor of $1/1.6$ once the other loop is closed.

```python
import numpy as np

def rga(G):
    return G * np.linalg.inv(G).T

G0 = np.array([[2.0, 1.5],
               [1.0, 2.0]])
print(rga(G0))
```

**Output**

```plaintext
[[ 1.6 -0.6]
 [-0.6  1.6]]
```

#### Condition Number and Singular Values

The **condition number** $\gamma(G)=\bar{\sigma}(G)/\underline{\sigma}(G)$ measures directionality. A large $\gamma$ means the plant is much more sensitive in some input directions than others, which makes it sensitive to input uncertainty if the controller attempts to invert the plant (including with a naive decoupler). RGA elements and the condition number together are used to flag ill-conditioned plants.

### Closed-Loop Structure and Stability

For a negative-feedback loop with plant $G(s)$ and controller $K(s)$:

$$S=(I+GK)^{-1},\qquad T=GK(I+GK)^{-1},\qquad S+T=I$$

The loop is internally stable when all four transfer matrices from the reference and disturbance injections to the loop signals are stable. In MIMO systems the **Generalized Nyquist criterion** applies to $\det(I+GK)$: the number of encirclements of the origin by the curve $\det(I+G(j\omega)K(j\omega))$ must equal the number of unstable open-loop poles (counterclockwise). Frequency-dependent **singular value plots** replace Bode magnitude plots, and the **small-gain theorem** gives robust stability conditions.

**Key Points**

- Loop shaping in MIMO is done on singular values $\sigma_i(L(j\omega))$ of $L=GK$. High gain at low frequency gives performance, and low gain at high frequency gives robustness and noise rejection.
- Multiplication order matters. $GK\ne KG$ in general, so the loop broken at the plant input and the loop broken at the plant output have different properties.
- MIMO right-half-plane (RHP) transmission zeros impose performance limits similar to RHP zeros in SISO systems, with additional dependence on the zero's input and output directions.

### Decoupling Control

#### Goal

Find a **precompensator** $W_1(s)$ (and optionally a postcompensator $W_2(s)$) so that the **shaped plant** $G_s=W_2GW_1$ is diagonal, or nearly diagonal, over the frequency range that matters. Then design diagonal controllers $K_d(s)$ for $G_s$ independently, and implement $K=W_1K_dW_2$.

```mermaid
flowchart LR
    R["Reference r (p x 1)"] --> KD["Diagonal controllers K_d(s)"]
    KD --> D["Decoupler W1(s)"]
    D --> G["Plant G(s), coupled"]
    G --> Y["Output y"]
    Y -->|"feedback"| KD
```

#### Static (Steady-State) Decoupling

Choose a constant matrix $W_1=G(0)^{-1}$ (for a square, nonsingular $G(0)$). Then $G(0)W_1=I$, so at steady state each input channel affects exactly one output. This is simple and works for processes with slow dynamics where steady-state interaction dominates. Transient interaction remains because dynamics differ between channels.

Related: **SVD-based decoupling** uses $G(0)=U\Sigma V^\top$ and sets $W_1=V$, $W_2=U^\top$, so that $G_s=\Sigma$ is diagonal at that frequency. The "virtual" inputs and outputs are linear combinations of the physical ones, which can obscure physical meaning, and it can be sensitive to uncertainty when $\Sigma$ is ill-conditioned.

#### Dynamic Decoupling by Inversion

The ideal dynamic decoupler is $W_1(s)=G(s)^{-1}D(s)$ with $D(s)$ a desired diagonal transfer matrix, which gives $GW_1=D(s)$. Practical obstacles:

- $G(s)^{-1}$ may be **improper** (more zeros than poles in some entries), so a roll-off is needed.
- $G(s)^{-1}$ has unstable poles if $G(s)$ has **RHP transmission zeros** (non-minimum phase). Exact inversion is then not allowed, and approximate or partial decoupling must be used.
- It cancels interaction exactly only for the nominal model. With model error the cancellation is imperfect, and the decoupler can amplify uncertainty if $G$ is ill-conditioned.

#### Two-by-Two Decoupling: Simplified and Inverted Decoupling

For a 2×2 plant under diagonal control $K_d=\mathrm{diag}(k_1,k_2)$, the classical options are:

| Scheme | Decoupler | Effect |
| --- | --- | --- |
| **Ideal** | $W_1=G^{-1}D$ | Exact diagonalization, nominal model only |
| **Simplified** | $W_1=\begin{bmatrix}1&-G_{12}/G_{11}\\-G_{21}/G_{22}&1\end{bmatrix}$ | Easy to build, but the resulting plant is only diagonal if the model is exact and may have more complex diagonal terms |
| **Inverted** | Feeds back the other controller's output through the cross terms, cancelling interaction in a feedback-like structure | Keeps the diagonal elements simple, but is sensitive to model error and can be unstable if the plant is non-minimum phase |

**Example**

A 2×2 plant with first-order channels:

$$G(s)=\begin{bmatrix}\dfrac{2}{s+1}&\dfrac{1.5}{2s+1}\\[2mm]\dfrac{1}{3s+1}&\dfrac{2}{s+1}\end{bmatrix}$$

The simplified decoupler uses $D_{12}=-G_{12}/G_{11}$ and $D_{21}=-G_{21}/G_{22}$:

$$D_{12}(s)=-\frac{1.5/(2s+1)}{2/(s+1)}=-\frac{0.75\,(s+1)}{2s+1},\qquad D_{21}(s)=-\frac{1/(3s+1)}{2/(s+1)}=-\frac{0.5\,(s+1)}{3s+1}$$

With $W_1=\begin{bmatrix}1&D_{12}\\D_{21}&1\end{bmatrix}$, the product $GW_1$ has off-diagonal elements

$$\left[GW_1\right]_{12}=G_{11}D_{12}+G_{12}=0,\qquad \left[GW_1\right]_{21}=G_{21}+G_{22}D_{21}=0$$

and diagonal elements

$$\left[GW_1\right]_{11}=G_{11}+G_{12}D_{21},\qquad \left[GW_1\right]_{22}=G_{21}D_{12}+G_{22}$$

so the plant becomes diagonal but each diagonal channel is now a combination of terms. Both decoupler elements here are proper ratios (equal relative degree in numerator and denominator), and their poles are in the left half-plane, so the decoupler is realizable and stable. The structure remains valid only while the model matches the plant.

```python
import numpy as np
import control as ct

s = ct.tf('s')
G = ct.tf([[ [2],  [1.5] ],
           [ [1],  [2]   ]],
          [[ [1, 1], [2, 1] ],
           [ [3, 1], [1, 1] ]])

G11, G12, G21, G22 = G[0, 0], G[0, 1], G[1, 0], G[1, 1]
D12 = -G12 / G11
D21 = -G21 / G22

W1 = ct.tf([[ [1], D12.num[0][0] ],
            [ D21.num[0][0], [1] ]],
           [[ [1], D12.den[0][0] ],
            [ D21.den[0][0], [1] ]])

Gs = ct.minreal(G * W1)
print(Gs)       # off-diagonal terms are zero (up to numerical cancellation)
```

The code uses the `python-control` library. Its exact transfer-matrix indexing and printing behavior vary across versions, so treat the snippet as a template and check the result against the analytic derivation above.

### State-Space Decoupling

#### Input-Output Decoupling by State Feedback (Falb-Wolovich)

For a square system $\dot{x}=Ax+Bu$, $y=Cx$ with $m=p$, let $\rho_i$ be the **relative degree** of output $y_i$: the smallest integer such that $c_iA^{\rho_i-1}B\ne0$, where $c_i$ is the $i$-th row of $C$. Define the **decoupling matrix**

$$B^*=\begin{bmatrix}c_1A^{\rho_1-1}B\\\vdots\\c_mA^{\rho_m-1}B\end{bmatrix}$$

**Theorem (Falb-Wolovich).** The system can be decoupled by static state feedback $u=-Fx+Hv$ with $H$ nonsingular if and only if $B^*$ is nonsingular. A choice that works is

$$H=\left(B^*\right)^{-1},\qquad F=\left(B^*\right)^{-1}\begin{bmatrix}c_1A^{\rho_1}\\\vdots\\c_mA^{\rho_m}\end{bmatrix}$$

which yields $y_i^{(\rho_i)}=v_i$, so that each output $y_i$ is an **integrator chain** of order $\rho_i$ driven only by the new input $v_i$. Additional feedback terms can then place the poles of each chain.

**Key Points**

- After decoupling, the transfer function is $\mathrm{diag}(1/s^{\rho_1},\dots,1/s^{\rho_m})$. The sum $\sum\rho_i$ may be less than $n$, in which case $n-\sum\rho_i$ states form **internal (zero) dynamics**, which are unobservable from $y$ after decoupling. These dynamics are governed by the system's transmission zeros, so decoupling is only safe if those zeros are in the left half-plane (minimum phase).
- If $B^*$ is singular, dynamic state feedback (adding compensator states) may still achieve decoupling, as shown by the structure algorithm of Silverman and Descusse.

**Example**

Consider a double integrator pair with coupling:

$$\dot{x}_1=x_2,\quad\dot{x}_2=u_1+u_2,\quad\dot{x}_3=x_4,\quad\dot{x}_4=u_2,\quad y_1=x_1,\quad y_2=x_3$$

Each output has relative degree $\rho_1=\rho_2=2$. The relevant rows are $c_1A\,B=[1,1]$ and $c_2A\,B=[0,1]$, so

$$B^*=\begin{bmatrix}1&1\\0&1\end{bmatrix},\qquad \left(B^*\right)^{-1}=\begin{bmatrix}1&-1\\0&1\end{bmatrix}$$

and $c_iA^{2}=0$ for both rows, so $F=0$. Setting $u=\left(B^*\right)^{-1}v$ gives $\ddot{y}_1=v_1$ and $\ddot{y}_2=v_2$. Two independent double integrators remain, and each can be controlled with its own PD loop.

```python
import numpy as np

A = np.array([[0,1,0,0],
              [0,0,0,0],
              [0,0,0,1],
              [0,0,0,0]], dtype=float)
B = np.array([[0,0],
              [1,1],
              [0,0],
              [0,1]], dtype=float)
C = np.array([[1,0,0,0],
              [0,0,1,0]], dtype=float)

rho = [2, 2]
Bstar = np.vstack([C[i] @ np.linalg.matrix_power(A, rho[i]-1) @ B for i in range(2)])
print("B* =\n", Bstar, "\ndet =", np.linalg.det(Bstar))

Binv = np.linalg.inv(Bstar)
CA = np.vstack([C[i] @ np.linalg.matrix_power(A, rho[i]) for i in range(2)])
F, H = Binv @ CA, Binv
print("F =\n", F)
print("H =\n", H)
```

**Output**

```plaintext
B* =
 [[1. 1.]
 [0. 1.]] 
det = 1.0
F =
 [[0. 0. 0. 0.]
 [0. 0. 0. 0.]]
H =
 [[ 1. -1.]
 [ 0.  1.]]
```

#### Nonlinear Extension: Feedback Linearization

For nonlinear systems $\dot{x}=f(x)+g(x)u$, $y=h(x)$, the same idea uses Lie derivatives. The **decoupling matrix** has entries $L_{g_j}L_f^{\rho_i-1}h_i(x)$. When it is nonsingular, the input transformation $u=\alpha(x)+\beta(x)v$ yields $y_i^{(\rho_i)}=v_i$. A classic CPS instance is **computed-torque control** of robot manipulators: with dynamics $M(q)\ddot{q}+C(q,\dot{q})\dot{q}+g(q)=\tau$, the feedback $\tau=M(q)v+C(q,\dot{q})\dot{q}+g(q)$ yields $\ddot{q}=v$, so each joint behaves as an independent double integrator. The cancellation relies on accurate models, and its sensitivity to parameter error is the main practical limitation.

### Eigenstructure Assignment and Modal Decoupling

**Modal control** transforms the state with the eigenvector matrix $T$ of $A$ (for diagonalizable $A$), $x=Tz$, giving $\dot{z}=\Lambda z+T^{-1}Bu$. Each mode evolves independently, and the input matrix $T^{-1}B$ shows which inputs excite which modes. **Eigenstructure assignment** places closed-loop eigenvalues and also shapes the closed-loop eigenvectors, so that selected modes respond to selected inputs and are invisible to other outputs, a form of **modal decoupling**. With $m$ inputs one can assign up to $m$ components of each eigenvector freely, so more inputs give more freedom.

### Optimal and Robust Multivariable Control

Decoupling is not required for good multivariable performance. Alternatives that handle coupling directly:

| Method | Idea | Characteristics |
| --- | --- | --- |
| **LQR / LQG** | Minimize $J=\int(x^\top Qx+u^\top Ru)\,dt$ using full-state (LQR) feedback $u=-Kx$, with a Kalman filter for state estimates (LQG) | Naturally multivariable, with guaranteed margins for LQR but not for LQG |
| **$H_\infty$ control** | Minimize the $H_\infty$ norm of a weighted closed-loop map such as $\begin{bmatrix}W_PS\\W_UKS\end{bmatrix}$ | Robust to uncertainty, uses singular-value frequency weights |
| **$\mu$-synthesis** | Uses structured singular value for structured uncertainty | Less conservative, higher computational cost |
| **Loop-transfer recovery (LTR)** | Recovers LQR robustness in LQG | Needs minimum-phase plant |
| **Model predictive control (MPC)** | Solves a constrained optimization on a prediction horizon | Handles constraints and strong coupling explicitly, standard in process industries |
| **Decentralized + decoupling** | Diagonal controllers plus a static or dynamic decoupler | Simple, uses existing PID infrastructure |

**Example (LQR for a coupled system)**

```python
import numpy as np
from scipy.linalg import solve_continuous_are

A = np.array([[0, 1, 0, 0],
              [0, 0, 0, 0],
              [0, 0, 0, 1],
              [0, 0, 0, 0]], dtype=float)
B = np.array([[0, 0],
              [1, 1],
              [0, 0],
              [0, 1]], dtype=float)
Q = np.diag([10.0, 1.0, 10.0, 1.0])
R = np.eye(2)

P = solve_continuous_are(A, B, Q, R)
K = np.linalg.solve(R, B.T @ P)        # K = R^-1 B^T P
print("K =\n", K)
print("closed-loop poles:", np.linalg.eigvals(A - B @ K))
```

The printed gain $K$ couples the inputs and states in a non-diagonal pattern. LQR handles interaction through the full state weighting rather than by cancellation, and the closed-loop poles will lie in the left half-plane for a stabilizable and detectable pair. Specific numeric values depend on the solver version and are not reproduced here.

### Performance Limitations and Robustness of Decoupling

- **RHP transmission zeros:** exact decoupling would cancel them, which is not possible with a stable controller. The unstable zero dynamics reappear as internal instability. Decoupling a non-minimum-phase plant needs partial decoupling, where interaction is removed only in selected frequency ranges or in selected outputs.
- **Ill-conditioned plants:** if $\gamma(G)$ and the RGA entries are large, an inversion-based decoupler has high gain in the weak directions. Small input uncertainty (for example $\pm10\%$ in actuator gains) can then produce large errors, and the decoupled response can be worse than the decentralized one. [Inference] Robustness checks with an uncertainty model (for example input multiplicative uncertainty) are advisable before deploying inversion-based decouplers on such plants.
- **Actuator constraints:** decoupling can demand control signals that saturate, and the nonlinearity destroys decoupling. Anti-windup schemes and constraint-aware methods such as MPC address this.
- **Partial decoupling:** many real designs only decouple at low frequencies (where performance matters) or only decouple one direction (for example a one-way decoupler for a master-slave loop), trading performance and robustness.
- **Model dependence:** decoupling cancels interactions using the model. The cancellation is exact only for the nominal model, and robustness must be verified against realistic parameter variation.

### Design Workflow

```mermaid
flowchart TD
    A["Identify MIMO plant G(s) and requirements"] --> B["Scale inputs and outputs"]
    B --> C["Analyze interaction: RGA, condition number, singular values, zeros"]
    C --> D{"Interaction weak and RGA near identity?"}
    D -- "Yes" --> E["Decentralized PID with chosen pairing"]
    D -- "No" --> F{"Non-minimum phase or ill-conditioned?"}
    F -- "No" --> G["Static or dynamic decoupler, then diagonal controllers"]
    F -- "Yes" --> H["Full multivariable design: H-infinity, mu, or MPC"]
    E --> I["Check stability and robustness (generalized Nyquist, singular values)"]
    G --> I
    H --> I
    I --> J["Simulate with uncertainty, saturation, and delays"]
    J --> K["Deploy and monitor"]
```

### Illustration: Decoupling Effect

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img">
<rect x="0" y="0" width="640" height="260" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Coupled vs Decoupled 2x2 Plant (svg_diagram)</text>

<text x="160" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Coupled plant G(s)</text>

<text x="40" y="95" font-family="sans-serif" font-size="12" fill="`#111111`">u1</text>

<text x="40" y="195" font-family="sans-serif" font-size="12" fill="`#111111`">u2</text>

<line x1="60" y1="92" x2="120" y2="92" stroke="`#333333`" stroke-width="2" marker-end="url(#a1)" />

<line x1="60" y1="192" x2="120" y2="192" stroke="`#333333`" stroke-width="2" marker-end="url(#a1)" />

<rect x="122" y="75" width="76" height="34" rx="5" fill="`#e8f1fb`" stroke="`#333333`" stroke-width="1.5" />

<text x="160" y="97" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">G11</text>

<rect x="122" y="175" width="76" height="34" rx="5" fill="`#e8f1fb`" stroke="`#333333`" stroke-width="1.5" />

<text x="160" y="197" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">G22</text>

<line x1="90" y1="92" x2="90" y2="150" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" />

<line x1="90" y1="150" x2="248" y2="150" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" />

<line x1="248" y1="150" x2="248" y2="192" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#a1)" />

<text x="170" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#c0392b`">cross-coupling</text>

<line x1="198" y1="92" x2="268" y2="92" stroke="`#333333`" stroke-width="2" marker-end="url(#a1)" />

<line x1="198" y1="192" x2="268" y2="192" stroke="`#333333`" stroke-width="2" marker-end="url(#a1)" />

<text x="274" y="95" font-family="sans-serif" font-size="12" fill="`#111111`">y1</text>

<text x="274" y="195" font-family="sans-serif" font-size="12" fill="`#111111`">y2</text>

<text x="480" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111111`">After decoupler W1(s)</text>

<text x="350" y="95" font-family="sans-serif" font-size="12" fill="`#111111`">v1</text>

<text x="350" y="195" font-family="sans-serif" font-size="12" fill="`#111111`">v2</text>

<line x1="372" y1="92" x2="440" y2="92" stroke="`#333333`" stroke-width="2" marker-end="url(#a1)" />

<line x1="372" y1="192" x2="440" y2="192" stroke="`#333333`" stroke-width="2" marker-end="url(#a1)" />

<rect x="442" y="75" width="76" height="34" rx="5" fill="`#eaf7ea`" stroke="`#333333`" stroke-width="1.5" />

<text x="480" y="97" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">d1(s)</text>

<rect x="442" y="175" width="76" height="34" rx="5" fill="`#eaf7ea`" stroke="`#333333`" stroke-width="1.5" />

<text x="480" y="197" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">d2(s)</text>

<line x1="518" y1="92" x2="588" y2="92" stroke="`#333333`" stroke-width="2" marker-end="url(#a1)" />

<line x1="518" y1="192" x2="588" y2="192" stroke="`#333333`" stroke-width="2" marker-end="url(#a1)" />

<text x="594" y="95" font-family="sans-serif" font-size="12" fill="`#111111`">y1</text>

<text x="594" y="195" font-family="sans-serif" font-size="12" fill="`#111111`">y2</text>

<text x="480" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">No cross paths: each output driven by one input</text>

</svg>

### Applications in CPS and Industry 4.0

| Domain | Coupled variables | Typical approach |
| --- | --- | --- |
| Distillation columns | Top and bottom compositions vs reflux and boilup | RGA-based pairing, static decoupler, MPC |
| HVAC and smart buildings | Zone temperatures, humidity, airflow | Decoupled PI loops, MPC with thermal coupling models |
| Robot manipulators and CNC machines | Joint positions and tool pose | Computed-torque (feedback linearization), decoupled joint controllers |
| Multirotor UAVs | Roll, pitch, yaw, thrust | Inner-loop attitude decoupling, LQR or nonlinear dynamic inversion |
| Electric drives | $d$-$q$ axis currents in field-oriented control | Cross-coupling feedforward ($\omega L i$ terms) to decouple current loops |
| Power converters and microgrids | Active and reactive power, voltage and frequency | Decoupling via $d$-$q$ transformation and virtual impedance |
| Multi-axis motion and wafer stages | Cross-axis disturbance forces | Modal decoupling, MIMO $H_\infty$ |
| Chemical reactors | Temperature, concentration, flow | MPC, state-feedback decoupling |
| Battery thermal management | Cell temperatures, coolant flow, current | Multivariable MPC |

The **$d$-$q$ current decoupling in field-oriented control** is a widely used decoupling instance. In rotating coordinates, the stator voltage equations contain cross terms such as $-\omega_eL_qi_q$ in the $d$-axis equation and $+\omega_e(L_di_d+\lambda_m)$ in the $q$-axis equation. The controller adds feedforward terms that cancel them, so each current loop sees a plain first-order $R$-$L$ plant and can be tuned with a standard PI controller. The cancellation depends on accurate parameter values and speed measurement, and mismatch degrades decoupling at high speed.

### Common Pitfalls

- **Pairing on the largest gain** instead of the RGA, which can pick an interaction-dominated pairing.
- **Using a decoupler on a non-minimum-phase plant** and cancelling an RHP zero, which creates a hidden unstable mode.
- **Ignoring plant ill-conditioning**, so a decoupler built from an inverse is extremely sensitive to model error.
- **Evaluating loops one at a time** and missing the instability that appears when all loops are closed.
- **Neglecting saturation**, where one saturated actuator breaks the decoupling of the remaining loops.
- **Skipping input and output scaling**, which makes RGA-independent conclusions look fine but ruins singular-value-based conclusions and controller weighting.
- **Assuming decoupling improves disturbance rejection.** It handles reference-to-output interaction, and disturbances entering at the plant output are not affected by a precompensator at the input.
- **Implementing a decoupler with unrealizable (improper) elements**, which requires adding roll-off filters and re-checking the resulting interaction.

**Conclusion**

Multivariable control treats a coupled plant as a single system rather than a collection of independent loops. Interaction analysis (RGA, singular values, condition number, transmission zeros) tells whether decentralized control is enough or whether coordination is needed. Decoupling, whether static, dynamic, state-feedback based, or nonlinear (feedback linearization), converts a coupled plant into independent channels so that classical single-loop design applies. It is powerful but depends on model accuracy, a well-conditioned plant, and minimum-phase behavior. When those conditions fail, optimal and robust methods (LQR/LQG, $H_\infty$, $\mu$-synthesis, MPC) manage coupling and constraints without exact cancellation. In CPS, the choice depends on the model's reliability, actuator limits, and the computing platform.

**Related Topics**

- Relative Gain Array extensions: dynamic RGA and the Niederlinski index
- Generalized Nyquist criterion and singular-value loop shaping
- Transmission zeros, relative degree, and zero dynamics
- Nonlinear dynamic inversion and feedback linearization
- $H_\infty$ loop shaping and $\mu$-synthesis for MIMO plants
- Model predictive control for coupled constrained systems
- Decentralized and distributed control with fixed modes
- Eigenstructure assignment and modal control
- Field-oriented control and $d$-$q$ decoupling in electric drives
- Anti-windup and constraint handling in decoupled loops
- Robustness analysis of decouplers under input uncertainty