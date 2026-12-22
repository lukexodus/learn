## Iterative Learning and Repetitive Control


### Introduction and Scope

Iterative Learning Control (ILC) and Repetitive Control (RC) are feedforward-learning strategies for systems that perform the **same task over and over**. Both exploit the fact that a repeating reference or repeating disturbance produces a repeating tracking error. This error can be measured, stored, and used to refine the control signal in the next repetition.

- **ILC** treats each repetition as a finite-duration *trial* of $N$ samples. The system is reset to the same initial condition before each trial, and the control signal is updated *between* trials using the stored error.
- **RC** treats the task as a continuous periodic signal with period $N$ samples. There is no reset, and the controller embeds a delay-line *internal model* of the periodic signal inside the feedback loop.

Both rest on the same principle: learn the part of the control signal that is repeatable, and leave the non-repeatable part (noise, random disturbances) to feedback.

In Cyber-Physical Systems (CPS) and Industry 4.0 settings, repetitive operation is the norm: pick-and-place cells, wafer scanners, CNC contouring, layer-wise additive manufacturing, batch reactors, rotating machinery, and grid-tied inverters. ILC and RC can reach tracking accuracy far beyond what feedback alone gives. They need little plant modeling because they learn from measured data.

**Key Points**

- ILC and RC improve performance only for **repeating** references and disturbances. Non-repeating disturbances still need feedback.
- ILC operates *trial-to-trial*, so it can run on an edge computer or in a non-real-time task between cycles. RC operates *sample-to-sample* and runs inside the real-time loop.
- Both are stabilized by the same type of condition: a learning filter $L$ and a robustness filter $Q$ must satisfy $\lVert Q(1-LG)\rVert_\infty<1$, where $G$ is the (closed-loop) plant.
- Learning is an additional loop. It must be bounded, monitored, and equipped with a fallback, because an unstable learning loop can drive actuators to their limits.

### Motivation in CPS and Industry 4.0

| Domain | Repetitive Element | Typical Technique |
| --- | --- | --- |
| Semiconductor wafer stages | Identical scan trajectories | ILC feedforward on top of a feedback loop |
| Robot cells (welding, pick-and-place, dispensing) | Fixed path per work cycle | ILC on joint or end-effector trajectories |
| CNC machining and printing | Repeated contours, layer-by-layer motion | ILC or basis-function ILC |
| Additive manufacturing | Each layer repeats a similar scan pattern | Layer-to-layer ILC |
| Batch chemical or thermal processes | Same temperature or feed profile every batch | Batch-to-batch (run-to-run) ILC |
| Injection molding and packaging machines | Cycle-to-cycle profile | ILC on pressure or position profiles |
| Hard disk and optical drives | Spindle eccentricity, periodic runout | RC at the rotation harmonics |
| Permanent-magnet synchronous motor drives | Torque ripple at multiples of electrical frequency | RC, often angle-synchronous |
| Grid-tied inverters and UPS systems | Periodic grid and load harmonics | RC (often odd-harmonic internal model) |

### Core Concepts and Terminology

- **Trial (iteration, pass)**: One execution of the task of finite duration, indexed by $j$.
- **Reset**: Return of the plant to the same initial state at the start of each ILC trial.
- **Learning filter $L$**: Maps the measured error to a correction of the control signal. It is often an approximate plant inverse with a phase lead.
- **Robustness filter $Q$**: A (usually zero-phase low-pass) filter that limits the learning bandwidth and adds robustness against model error and noise.
- **Memory**: Storage of one trial's (or one period's) worth of control signal. It has size $N$ samples per channel.
- **Internal Model Principle**: To track or reject a class of signals exactly, the loop must contain a model of the generator of those signals. For period-$N$ signals, that generator is the delay line $1/(1-z^{-N})$.
- **Relative degree $\nu$**: The number of samples between an input change and its first visible effect on the output. The learning law must account for it with a lead of at least $\nu$ samples.

### ILC, RC, and Neighboring Methods

| Aspect | Feedback (PID/MPC) | Model-Based Feedforward | ILC | RC |
| --- | --- | --- | --- | --- |
| Handles repeating error | Only partially | Only if the model is exact | Yes, learned | Yes, learned |
| Handles non-repeating disturbance | Yes | No | No (feedback needed) | No (feedback needed) |
| Needs accurate plant model | Moderate | High | Low to moderate | Low to moderate |
| Task structure | Any | Any | Finite trials with reset | Continuous periodic signal |
| Update rate | Every sample | Fixed | Every trial | Every sample (over each period) |
| Main risk | Limited bandwidth | Model mismatch | Learning transients, noise accumulation | Amplification between harmonics, period mismatch |
| Typical placement | Real-time loop | Real-time loop | Between trials, edge or PLC background task | Real-time loop |

Related: **run-to-run (R2R) control** adjusts a few scalar recipe parameters from batch to batch, whereas ILC adjusts an entire signal trajectory.

### Taxonomy

```mermaid
flowchart TD
    A["Learning-Based Control for Repetitive Tasks"] --> B["Iterative Learning Control"]
    A --> C["Repetitive Control"]
    B --> B1["Learning law"]
    B --> B2["Architecture"]
    B --> B3["Parameterization"]
    B1 --> B11["P-type, D-type, PD-type"]
    B1 --> B12["Model-inverse"]
    B1 --> B13["Adjoint or transpose"]
    B1 --> B14["Norm-optimal"]
    B1 --> B15["Robust and data-driven"]
    B2 --> B21["Serial"]
    B2 --> B22["Parallel"]
    B2 --> B23["Current-iteration feedback"]
    B3 --> B31["Full-trajectory"]
    B3 --> B32["Basis-function"]
    C --> C1["Plug-in RC"]
    C --> C2["Odd-harmonic RC"]
    C --> C3["Fractional-delay RC"]
    C --> C4["Angle-domain RC"]
    C --> C5["Resonant-bank alternative"]
```

### ILC Fundamentals

#### Problem Formulation

Consider a discrete-time LTI plant executed repeatedly over $k=0,\dots,N-1$:

$$x_j(k+1)=A\,x_j(k)+B\,u_j(k),\qquad y_j(k)=C\,x_j(k)+d(k)$$

Here $j$ is the trial index, $d(k)$ is a repeating output disturbance (identical in every trial), and $x_j(0)=x_0$ for all $j$. Given a reference $r(k)$, the tracking error is $e_j(k)=r(k)-y_j(k)$. The ILC objective is to find an update law

$$u_{j+1}=\mathcal{F}\big(u_j,\,e_j\big)$$

such that $\lVert e_j\rVert\to 0$ (or to a small bound) as $j\to\infty$.

#### Lifted (Supervector) Representation

Stack the signals of one trial into vectors:

$$\mathbf{u}_j=\begin{bmatrix}u_j(0)\\ \vdots\\ u_j(N-1)\end{bmatrix},\qquad \mathbf{y}_j=\begin{bmatrix}y_j(1)\\ \vdots\\ y_j(N)\end{bmatrix},\qquad \mathbf{e}_j=\mathbf{r}-\mathbf{y}_j$$

For relative degree one, the input-output map is

$$\mathbf{y}_j=P\,\mathbf{u}_j+\mathbf{d}_0,\qquad P=\begin{bmatrix}CB&0&\cdots&0\\ CAB&CB&\ddots&\vdots\\ \vdots&\vdots&\ddots&0\\ CA^{N-1}B&CA^{N-2}B&\cdots&CB\end{bmatrix}$$

The vector $\mathbf{d}_0$ collects the repeating disturbance and the free response of the initial state. The matrix $P$ is lower-triangular Toeplitz and built from the Markov parameters $CA^{i}B$. For relative degree $\nu>1$, the leading Markov parameters vanish. The output and input windows must then be shifted by $\nu$ samples so that the diagonal of $P$ becomes $CA^{\nu-1}B$.

Because $\mathbf{d}_0$ is identical in every trial, it cancels in the error difference:

$$\mathbf{e}_{j+1}=\mathbf{e}_j-P\,(\mathbf{u}_{j+1}-\mathbf{u}_j)$$

#### Canonical Update Law and Error Propagation

The standard ILC law with a learning filter $L$ and a robustness filter $Q$ is

$$\mathbf{u}_{j+1}=Q\big(\mathbf{u}_j+L\,\mathbf{e}_j\big)$$

With $Q=I$ the error propagates as

$$\mathbf{e}_{j+1}=\big(I-PL\big)\,\mathbf{e}_j$$

Convergence notions:

- **Asymptotic convergence** requires the spectral radius $\rho(I-PL)<1$.
- **Monotone convergence** requires the induced norm $\bar\sigma(I-PL)<1$, which guarantees $\lVert\mathbf{e}_{j+1}\rVert_2<\lVert\mathbf{e}_j\rVert_2$ at every trial.

If $P$ and $L$ are both lower-triangular Toeplitz (causal laws), the eigenvalues of $I-PL$ equal $1-CB\,l_0$, where $l_0$ is the diagonal entry of $L$. Asymptotic stability then depends only on the first Markov parameter. However, $\lVert I-PL\rVert$ can still be much larger than one, so the error can **grow by orders of magnitude over many trials before it decays** (the "learning transient" problem). This is why asymptotic stability alone is not an adequate design criterion, and monotone convergence is preferred in practice.

**Example**

Take $x(k+1)=0.5\,x(k)+u(k)$, $y(k)=x(k)$, $N=3$, $L=0.8\,I$, and $\mathbf{e}_0=[1,1,1]^\top$. The Markov parameters are $CB=1$, $CAB=0.5$, $CA^2B=0.25$, so

$$P=\begin{bmatrix}1&0&0\\0.5&1&0\\0.25&0.5&1\end{bmatrix},\qquad I-PL=\begin{bmatrix}0.2&0&0\\-0.4&0.2&0\\-0.2&-0.4&0.2\end{bmatrix}$$

**Output**

$$\mathbf{e}_1=\begin{bmatrix}0.2\\-0.2\\-0.4\end{bmatrix},\qquad \mathbf{e}_2=\begin{bmatrix}0.04\\-0.12\\-0.04\end{bmatrix}$$

The 2-norm falls from about $1.73$ to $0.49$ to $0.13$. All eigenvalues of $I-PL$ equal $0.2$, so the error contracts geometrically.

#### Frequency-Domain Analysis

For long trials, the lifted matrices behave approximately like LTI operators, and the analysis simplifies. With $G(z)$ the plant (or closed-loop) transfer function and $e_j=r-Gu_j-d$:

$$E_{j+1}(z)=Q(z)\big(1-L(z)G(z)\big)E_j(z)+\big(1-Q(z)\big)\big(R(z)-D(z)\big)$$

A sufficient condition for convergence at all frequencies is

$$\big\lVert Q\,(1-LG)\big\rVert_\infty=\sup_{\omega}\big\lvert Q(e^{\mathrm{i}\omega T_s})\big(1-L(e^{\mathrm{i}\omega T_s})G(e^{\mathrm{i}\omega T_s})\big)\big\rvert<1$$

where $\mathrm{i}$ is the imaginary unit. When this holds, the error converges to the fixed point

$$E_\infty(z)=\frac{1-Q(z)}{1-Q(z)\big(1-L(z)G(z)\big)}\big(R(z)-D(z)\big)$$

Consequences:

- Where $Q=1$ (low frequency), $E_\infty=0$. The repeating error is removed completely.
- Where $Q<1$, a residual error remains. Reducing $Q$ buys robustness at the price of accuracy.
- A frequency component converges roughly like $\lvert Q(1-LG)\rvert^{\,j}$, so the number of trials to reduce it by a factor $\varepsilon$ is about $\ln\varepsilon/\ln\lvert Q(1-LG)\rvert$. Frequencies where $\lvert Q(1-LG)\rvert$ is close to one converge slowly.
- The frequency-domain condition is exact for infinite-length trials. For finite $N$, edge effects at the trial boundaries mean the lifted-matrix check is the more reliable test [commonly reported in the ILC literature].

### Learning Law Design

| Learning Law | Update Rule (illustrative) | Notes |
| --- | --- | --- |
| P-type | $u_{j+1}(k)=u_j(k)+\gamma\,e_j(k+1)$ | Needs $0<\gamma\,CB<2$ for relative degree one. Simple but limited bandwidth. |
| D-type (Arimoto) | $u_{j+1}(k)=u_j(k)+\Gamma\,[e_j(k+1)-e_j(k)]$ | Original Arimoto form, noise-sensitive due to differentiation. |
| PD-type | Combination of P and D terms | Compromise between speed and noise. |
| Phase-lead P-type | $u_{j+1}(k)=Q\big[u_j(k)+\gamma\,e_j(k+m)\big]$ | $m$ approximates the plant delay. Robust to modeling error, popular in practice. |
| Model-inverse | $L=\gamma\,z^{m}\hat G^{-1}$ | Fast convergence if the model is accurate. Sensitive to model error. |
| Adjoint (transpose) | $L=\gamma\,\hat P^{\top}$ | Monotone for $0<\gamma<2/\bar\sigma(\hat P)^2$. Slow at weakly excited (high-frequency) directions. |
| Norm-optimal (NOILC) | $\Delta\mathbf{u}=(P^\top WP+R)^{-1}P^\top W\mathbf{e}_j$ | Monotone convergence by construction. Tuned by the ratio of $W$ to $R$. |
| Robust and data-driven | $L$ from frequency response data or $H_\infty$ synthesis | Reduces dependence on parametric models. |

#### Model-Inverse Design and the Phase Condition

With $L=\gamma\,z^{m}\hat G^{-1}$ and $G/(z^{m}\hat G)\approx\rho\,e^{\mathrm{i}\phi}$ (the ratio of true to modeled response, after the lead), the error contraction at a given frequency satisfies

$$\big\lvert 1-\gamma\rho\,e^{\mathrm{i}\phi}\big\rvert<1\iff 0<\gamma\rho<2\cos\phi$$

This gives a practical design rule: **the phase error between the true plant and the model-based inverse must stay within $\pm 90^\circ$**, and the gain error must stay within a factor set by $\gamma$. Frequencies where this cannot be guaranteed must be attenuated by $Q$.

#### Robustness to Multiplicative Uncertainty

Let $G=\hat G(1+\Delta_m)$ with $\lvert\Delta_m\rvert\le\lvert W\rvert$, and $L=\gamma\hat G^{-1}$ with $0<\gamma\le1$. Then $1-LG=1-\gamma-\gamma\Delta_m$, and a sufficient robust-convergence condition is

$$\lvert Q\rvert\,\big(1-\gamma+\gamma\lvert W\rvert\big)<1\quad\text{for all }\omega$$

For $\gamma=1$ this reduces to $\lvert Q\rvert\,\lvert W\rvert<1$. **$Q$ must roll off before the model uncertainty reaches 100%.**

#### Norm-Optimal ILC

NOILC chooses the next input by minimizing

$$J_{j+1}=\mathbf{e}_{j+1}^\top W\,\mathbf{e}_{j+1}+(\mathbf{u}_{j+1}-\mathbf{u}_j)^\top R\,(\mathbf{u}_{j+1}-\mathbf{u}_j)$$

subject to $\mathbf{e}_{j+1}=\mathbf{e}_j-P\,\Delta\mathbf{u}$. Setting the gradient to zero gives

$$\Delta\mathbf{u}=\big(P^\top WP+R\big)^{-1}P^\top W\,\mathbf{e}_j,\qquad \mathbf{e}_{j+1}=\big(I+PR^{-1}P^\top W\big)^{-1}\mathbf{e}_j$$

Because the right-hand matrix has all eigenvalues inside the unit circle in the $W$-weighted norm, $\lVert\mathbf{e}_{j+1}\rVert_W\le\lVert\mathbf{e}_j\rVert_W$ for the nominal model. With input or state constraints, each trial update becomes a quadratic program, which suits an edge computer running between trials. Monotonicity is guaranteed for the nominal model only. Model mismatch needs a separate robustness check.

#### Zero-Phase and Stable Inversion

Because ILC filters run offline on a stored trial, **non-causal filtering is allowed**. Zero-phase filters (forward-backward filtering) apply the magnitude response twice and cancel phase distortion. For plants with non-minimum-phase zeros, the exact inverse is unstable. Common remedies are:

- Zero-phase-error tracking style inverses that cancel only the phase of unstable zeros.
- Stable (non-causal) inversion using preview.
- Adjoint-based $L=\gamma\hat P^\top$, which avoids inversion altogether. It can be implemented by time-reversing the error, filtering it through the plant model, and time-reversing the result.

#### Data-Driven Variants

- **Frequency-response ILC**: Compute $U_{j+1}(\omega_n)=Q(\omega_n)\big[U_j(\omega_n)+\gamma\,E_j(\omega_n)/\hat G(\omega_n)\big]$ per FFT bin using a measured frequency response. No parametric model is needed.
- **Experiment-based adjoint**: For LTI plants, the product $P^\top\mathbf{e}_j$ can be obtained by running an extra experiment with the time-reversed error as input. This removes the need for a model [standard idea in the data-driven ILC literature].
- **Basis-function ILC**: Parameterize the feedforward as a weighted sum of known basis signals so learning generalizes to *different* references (see Practical Issues).

### ILC Architectures

#### Serial vs. Parallel

- **Serial**: The ILC output modifies the *reference* seen by the feedback loop. The plant to learn is the closed-loop transfer function $T=PC/(1+PC)$.
- **Parallel**: The ILC output is *added to the plant input* alongside the feedback controller output. The plant to learn is $G=SP=P/(1+PC)$, where $S=1/(1+PC)$ is the sensitivity function. This form is the more common and is used in the diagrams and examples here.

Applying ILC to the **closed-loop** system is strongly recommended. Feedback makes the plant stable and well behaved, so the learning loop only has to deal with the repeatable residual.

A **current-iteration** variant also feeds the present trial's error back with a gain, so the ILC term reduces repeating error without waiting for the next trial.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, Helvetica, sans-serif">
<text x="380" y="16" text-anchor="middle" font-size="14" font-weight="bold" fill="#222">Parallel ILC with Feedback Loop (svg_diagram)</text>
<rect x="55" y="38" width="60" height="36" rx="5" fill="#fff8e1" stroke="#b58900" />
<text x="85" y="54" text-anchor="middle" font-size="11" fill="#222">L</text>
<text x="85" y="67" text-anchor="middle" font-size="9" fill="#222">learning filter</text>
<circle cx="150" cy="56" r="10" fill="#fff" stroke="#333" />
<text x="150" y="60" text-anchor="middle" font-size="12" fill="#222">+</text>
<rect x="185" y="38" width="70" height="36" rx="5" fill="#fff8e1" stroke="#b58900" />
<text x="220" y="54" text-anchor="middle" font-size="11" fill="#222">Q</text>
<text x="220" y="67" text-anchor="middle" font-size="9" fill="#222">zero-phase</text>
<rect x="295" y="32" width="120" height="48" rx="5" fill="#fff8e1" stroke="#b58900" />
<text x="355" y="52" text-anchor="middle" font-size="11" fill="#222">Memory</text>
<text x="355" y="68" text-anchor="middle" font-size="9" fill="#222">u_j stored, N samples</text>
<line x1="115" y1="56" x2="138" y2="56" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<line x1="160" y1="56" x2="183" y2="56" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<line x1="255" y1="56" x2="293" y2="56" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<text x="272" y="50" text-anchor="middle" font-size="9" fill="#222">write</text>
<line x1="355" y1="80" x2="355" y2="126" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<text x="365" y="108" font-size="10" fill="#222">u_ff</text>
<circle cx="355" cy="100" r="3" fill="#333" />
<polyline points="355,100 150,100 150,68" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<text x="250" y="95" text-anchor="middle" font-size="9" fill="#222">u_j fed back to the update</text>

<text x="12" y="134" font-size="12" fill="#222">r</text>

<line x1="22" y1="140" x2="48" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />

<circle cx="60" cy="140" r="12" fill="#fff" stroke="#333" />

<text x="46" y="132" font-size="11" fill="#222">+</text>

<text x="68" y="170" font-size="11" fill="#222">-</text>

<line x1="72" y1="140" x2="100" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<circle cx="85" cy="140" r="3" fill="#333" />
<text x="90" y="134" font-size="10" fill="#222">e_j</text>
<line x1="85" y1="140" x2="85" y2="76" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<rect x="100" y="115" width="90" height="50" rx="5" fill="#e8f5e9" stroke="#2e7d32" />
<text x="145" y="137" text-anchor="middle" font-size="12" fill="#222">Feedback</text>
<text x="145" y="153" text-anchor="middle" font-size="12" fill="#222">controller C</text>
<line x1="190" y1="140" x2="341" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<circle cx="355" cy="140" r="12" fill="#fff" stroke="#333" />
<text x="333" y="132" font-size="11" fill="#222">+</text>
<text x="362" y="124" font-size="11" fill="#222">+</text>
<line x1="367" y1="140" x2="400" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<text x="378" y="134" font-size="10" fill="#222">u</text>
<rect x="400" y="115" width="100" height="50" rx="5" fill="#fce4ec" stroke="#ad1457" />
<text x="450" y="137" text-anchor="middle" font-size="12" fill="#222">Plant P</text>
<text x="450" y="153" text-anchor="middle" font-size="10" fill="#222">(repeated task)</text>
<line x1="450" y1="92" x2="450" y2="113" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<text x="450" y="86" text-anchor="middle" font-size="10" fill="#222">repeating + random disturbance</text>
<line x1="500" y1="140" x2="720" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<circle cx="570" cy="140" r="3" fill="#333" />
<text x="715" y="132" font-size="12" fill="#222">y</text>
<polyline points="570,140 570,230 60,230 60,152" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#ilcarr)" />
<text x="315" y="246" text-anchor="middle" font-size="10" fill="#222">measured output feedback</text>

<text x="380" y="280" text-anchor="middle" font-size="10" fill="#555">ILC: u_(j+1) = Q ( u_j + L e_j ), updated between trials; feedback acts every sample</text>

</svg>

### Practical Issues in ILC

- **Initial condition reset**: The standard convergence results assume the same initial state in every trial. Position errors at the start of a trial lead to residual error. Mitigations include initial-state learning, tracking a start-up segment, or designing trials that begin and end at rest.
- **Trial-varying references**: A learned feedforward is valid only for the reference it was learned on. *Basis-function ILC* writes $u_{ff}=\Psi\theta$ with known basis signals $\Psi$ (for example acceleration, velocity, and sign-of-velocity for a motion axis) and learns the weights $\theta$. A Gauss-Newton step is $\Delta\theta=\big(\Psi^\top P^\top P\,\Psi\big)^{-1}\Psi^\top P^\top\mathbf{e}_j$. This extrapolates to new references at the cost of a restricted function class.
- **Trial-varying disturbances and noise**: ILC cannot cancel non-repeating components. Because $u_{j+1}$ depends on the previous noisy measurement, noise can accumulate across trials. Lower $\gamma$, a lower $Q$ cutoff, or a decreasing trial-varying gain (stochastic-approximation style) reduces this at the cost of accuracy or speed.
- **Input saturation**: Clip $u_{j+1}$ after the update. With NOILC, include input bounds as QP constraints. Avoid learning from error that arises purely from saturation.
- **Non-minimum-phase plants**: Use stable inversion, a zero-phase approximation, adjoint ILC, or NOILC. Plain inverse learning laws can produce unbounded signals.
- **Variable trial duration or timing jitter**: Trials must be aligned to the sample. Align with a trigger or encoder index. Misalignment of even one sample changes the "repeating" error.
- **MIMO systems**: The lifted formulation extends directly. The learning filter becomes a matrix of filters. Coupling must be included in the convergence analysis.
- **Nonlinear plants**: For $x_j(k+1)=f(x_j(k),k)+B(x_j(k))u_j(k)$ with Lipschitz dynamics and identical initial conditions, a P-type law $u_{j+1}=u_j+\Gamma\,e_j(k+1)$ yields contraction if $\lVert I-\Gamma\,C\,B(x,k)\rVert\le\rho<1$. The classic proof uses a weighted $\lambda$-norm, $\lVert x\rVert_\lambda=\sup_k \lambda^{-k}\lVert x(k)\rVert$, to absorb the growth of the dynamics. Because these are sufficient conditions, practical designs should be validated in simulation and on hardware.

### Repetitive Control

#### The Internal Model Principle for Periodic Signals

A signal of period $N$ samples satisfies $s(k)=s(k-N)$. Its generator has transfer function

$$\frac{1}{1-z^{-N}}$$

whose poles are the $N$ points $z_n=e^{\mathrm{i}2\pi n/N}$, $n=0,\dots,N-1$, equally spaced on the unit circle. These correspond to the fundamental frequency $f_0=1/(NT_s)$ and its harmonics up to the Nyquist frequency. A feedback loop that contains this model has infinite loop gain at each harmonic, which gives exact tracking or rejection of periodic components, provided the closed loop is stable.

#### Plug-In Repetitive Controller

The most common structure *adds* an RC term to an existing, stable feedback loop (the "plug-in" form):

$$u(k)=\underbrace{u_{fb}(k)}_{C\,e}+u_{rc}(k),\qquad u_{rc}(k)=Q\big[\,u_{rc}(k-N)+L\,e(k-N)\,\big]$$

In the transform domain:

$$C_{rc}(z)=\frac{Q(z)\,z^{-N}}{1-Q(z)\,z^{-N}}\,L(z)$$

```mermaid
flowchart LR
    E["Error e"] --> LF["Learning filter L"]
    LF --> SUM(("+"))
    SUM --> QD["Q filter and delay z^-N"]
    QD --> OUT["u_rc to plant input"]
    QD --> SUM
```

Let $S=1/(1+PC)$ be the sensitivity function of the inner loop. The overall error is

$$E(z)=\frac{S(z)\,\big(1-Q(z)z^{-N}\big)}{1-Q(z)\,z^{-N}\,\big(1-L(z)\,S(z)P(z)\big)}\;\big(R(z)-D_o(z)\big)$$

where $D_o$ is an output disturbance (an input disturbance $D_i$ appears as $D_o=P\,D_i$).

At every harmonic $\omega_n=2\pi n/(NT_s)$ we have $z^{-N}=1$, so the numerator factor becomes $1-Q(e^{\mathrm{i}\omega_n T_s})$. This is **zero when $Q=1$**: perfect attenuation of the periodic components. With $Q<1$ the residual is small but nonzero.

#### Stability Conditions

The closed loop is stable if:

1. The inner loop with sensitivity $S$ is stable.
2. $Q(z)\big(1-L(z)\,S(z)P(z)\big)$ is stable, and
3. $\big\lVert Q\,(1-L\,SP)\big\rVert_\infty<1$.

Condition 3 is a small-gain condition. It is sufficient for any period $N$, so it is conservative for a specific $N$, where a Nyquist or root-locus check can be less restrictive [standard result]. **It is the same condition as the ILC convergence condition with $G=SP$.** The design problem for $L$ and $Q$ is therefore identical to the ILC case.

#### Choices for $Q$

| $Q$ Type | Example | Pros | Cons |
| --- | --- | --- | --- |
| Constant | $Q=\alpha$, e.g. $0.95$ to $0.99$ | Trivial, adds robustness uniformly | Leaves a residual at all harmonics |
| Zero-phase FIR | $Q(z)=\varepsilon z+(1-2\varepsilon)+\varepsilon z^{-1}$ | Low-pass with no phase distortion | Needs $N\ge2$ to be realizable in the delay loop. Slightly attenuates in-band harmonics. |
| Zero-phase IIR (offline) | Forward-backward Butterworth | Sharp cutoff | Only usable when a whole trial is processed offline (ILC) |
| Frequency-selective | Notches or band-limited gain | Targets specific harmonics | More tuning effort |

The non-causal term $z^{1}$ in a zero-phase FIR is acceptable because it is multiplied by the delay $z^{-N}$ inside the loop.

#### Odd-Harmonic and Selective Internal Models

Many power-electronic loads contain only odd harmonics. Replacing $z^{-N}$ with $-z^{-N/2}$ (with $N$ even) gives

$$\frac{1}{1+Q\,z^{-N/2}}$$

whose poles sit at odd multiples of the fundamental. This halves the memory and removes unnecessary amplification at even harmonics. A **bank of resonant controllers** at selected harmonics is an alternative that provides finer selectivity and simpler tuning for a small number of harmonics, but it needs one resonator per harmonic.

#### Non-Integer Periods and Variable Speed

If $T/T_s$ is not an integer, the delay $z^{-N}$ must be approximated by an integer delay plus a fractional-delay filter (Lagrange interpolation or a Thiran all-pass). Accuracy degrades at high harmonics. For rotating machinery with varying speed, **angle-domain RC** samples relative to shaft angle (for example with an encoder), so the period is constant in samples regardless of speed. Examples are eccentricity compensation and torque-ripple suppression.

#### Waterbed Effect

By the Bode sensitivity integral, forcing the sensitivity to be small at the harmonics increases it somewhere else. In RC this appears as **amplification of non-periodic disturbances between harmonics**. The effect is stronger when $Q$ is close to one. Verify the sensitivity function over the full frequency range, not just at harmonics.

#### Relationship Between ILC and RC

RC is ILC with the trial equal to one period and **no reset**: $u_{rc}(k)=Q[u_{rc}(k-N)+Le(k-N)]$ is the ILC update evaluated continuously. Because the final state of one period becomes the initial state of the next, convergence requires the inner feedback loop to be stable. ILC resets state at every trial, so it does not need this requirement for the plant's stability (it still benefits from it). Systems with this two-dimensional structure (time within a period and period index) are sometimes analyzed with 2-D system theory, but the small-gain condition above is the usual design tool.

### Design Workflow for $L$ and $Q$

1. Close an inner feedback loop so the plant is stable and well damped.
2. Obtain the frequency response $G(\omega)$ of the system seen by the learning loop (the closed-loop transfer from the injection point to the output). A sine sweep or multisine experiment is typical.
3. Choose $L=\gamma\,z^{m}\hat G^{-1}$, or a phase-lead P-type with $m$ equal to the dominant delay.
4. Plot $\lvert 1-LG\rvert$ and the phase error. Check the condition $0<\gamma\rho<2\cos\phi$ across frequency.
5. Choose $Q$ so that $\lvert Q(1-LG)\rvert<1$ with margin wherever $\lvert 1-LG\rvert$ approaches or exceeds one. Include model uncertainty via $\lvert W\rvert$.
6. Check the lifted-matrix condition $\bar\sigma(Q(I-LP))<1$ for the actual trial length $N$.
7. Choose $\gamma$ for the desired speed of convergence versus noise sensitivity.
8. Validate in simulation or the digital twin, then run on hardware with a learning-enable flag, input limits, and monitoring.

### Worked Example 1: Phase-Lead ILC on a Lightly Damped Servo

A second-order servo (natural frequency 20 Hz, damping 0.3) is sampled at 1 kHz. A smooth point-to-point reference is followed repeatedly. A repeating disturbance and small measurement noise act on the system. The ILC uses a phase-lead P-type law with a zero-phase Butterworth $Q$-filter. The script also builds the lifted matrices to check the convergence condition.

**Example**

```python
import numpy as np
from scipy import signal
from scipy.linalg import toeplitz

Ts = 1e-3
N = 400
t = np.arange(N) * Ts
rng = np.random.default_rng(1)

# Plant: lightly damped 2nd-order servo (inner loop already closed), ZOH-discretized
wn, zeta = 2 * np.pi * 20.0, 0.3
b, a, _ = signal.cont2discrete(([wn**2], [1.0, 2 * zeta * wn, wn**2]), Ts, method="zoh")
b, a = np.squeeze(b), np.squeeze(a)

# Reference: smooth quintic point-to-point move, then hold
def quintic(s):
    return 10 * s**3 - 15 * s**4 + 6 * s**5

r = quintic(np.clip(t / 0.25, 0.0, 1.0))

# Repeating output disturbance (identical in every trial)
d = 0.05 * np.sin(2 * np.pi * 6.0 * t)

def run_trial(u):
    # Zero initial state at the start of every trial (reset)
    return signal.lfilter(b, a, u) + d

# Learning filter L: gain gamma with m-sample lead (non-causal across the trial)
gamma, m = 0.8, 5
def lead(x, m):
    return np.concatenate([x[m:], np.zeros(m)])        # x[k+m]

# Robustness filter Q: zero-phase low-pass (forward-backward Butterworth)
bq, aq = signal.butter(2, 12.0, fs=1.0 / Ts)
def Qf(x):
    return signal.filtfilt(bq, aq, x)

# Lifted-domain convergence check for the nominal plant: M = Q (I - L P)
h = signal.lfilter(b, a, np.eye(1, N, 0).ravel())      # impulse response
P = toeplitz(h, np.r_[h[0], np.zeros(N - 1)])
Lm = gamma * np.eye(N, k=m)
Qm = np.column_stack([signal.filtfilt(bq, aq, col) for col in np.eye(N)])
M = Qm @ (np.eye(N) - Lm @ P)
print(f"sigma_max(Q(I-LP)) = {np.linalg.norm(M, 2):.3f}")
print(f"spectral radius    = {np.max(np.abs(np.linalg.eigvals(M))):.3f}")

# ILC iterations
u = r.copy()                                           # initial guess (unit DC gain)
for j in range(31):
    y = run_trial(u)
    e_true = r - y
    e_meas = e_true + 5e-4 * rng.standard_normal(N)    # sensor noise
    if j % 5 == 0:
        print(f"trial {j:2d}: RMS error = {np.sqrt(np.mean(e_true**2)):.5f}")
    u = Qf(u + gamma * lead(e_meas, m))                # u_{j+1} = Q(u_j + L e_j)
```

**Output**

The script prints two lifted-matrix measures and then the RMS tracking error every five trials. Exact numbers depend on SciPy version, noise seed, and tuning. The expected qualitative behavior is:

- The spectral radius is below one, indicating asymptotic convergence for the nominal plant.
- The induced 2-norm is a sufficient condition for monotone convergence. It can come close to one because the last $m$ input samples are not observable within the trial. If it slightly exceeds one, rely on the spectral radius and the simulated error history, or reduce $\gamma$ or the $Q$ cutoff.
- The RMS error drops by an order of magnitude or more within the first few trials, then flattens at a floor set by the $Q$-filter residual and the measurement noise.
- Making $\gamma$ larger converges faster in the passband but amplifies noise. Raising the $Q$ cutoff toward the 20 Hz resonance reduces the residual but rapidly erodes the stability margin.

### Worked Example 2: Plug-In Repetitive Controller

A first-order thermal-like plant is stabilized by a proportional feedback loop (which leaves a steady-state error). A 50 Hz periodic reference with a third harmonic and a periodic input disturbance act on the loop. A plug-in RC with a zero-phase FIR $Q$ and a model-inverse $L$ removes the periodic error. The learning filter uses a slightly mismatched model of the closed loop to show robustness.

**Example**

```python
import numpy as np

# Plant: first-order lag, y(k+1) = a*y(k) + b*u(k), ZOH at Ts = 1 ms
Ts, tau = 1e-3, 20e-3
a = np.exp(-Ts / tau)
b = 1.0 - a                       # unit DC gain
Kp = 3.0                          # proportional feedback (leaves steady-state error)
a_cl = a - b * Kp                 # closed-loop pole seen by the RC injection point

# Periodic task: f0 = 50 Hz -> N samples per period
f0 = 50.0
N = int(round(1.0 / (f0 * Ts)))   # 20 samples
periods = 40
K = periods * N
k = np.arange(K)
w0 = 2 * np.pi * f0 * Ts
r = np.sin(w0 * k) + 0.3 * np.sin(3 * w0 * k)
d = 0.2 * np.sin(w0 * k + 0.5)    # periodic input disturbance

# RC design: u_rc(k) = Q{ u_rc(k-N) + L e(k-N) }
gamma, eps = 0.8, 0.05
b_hat, a_cl_hat = 1.1 * b, a_cl - 0.02       # deliberately mismatched model of G_c(z)

def run(use_rc):
    y = np.zeros(K + 1)
    e = np.zeros(K)
    u_rc = np.zeros(K)

    def v(i):
        # v(i) = u_rc(i-N) + L e(i-N), with L = gamma * (z - a_cl_hat) / b_hat
        n = i - N
        if n < 0:
            return 0.0
        return u_rc[n] + gamma * (e[n + 1] - a_cl_hat * e[n]) / b_hat

    for kk in range(K):
        e[kk] = r[kk] - y[kk]
        if use_rc:
            # Zero-phase Q: eps*z + (1-2*eps) + eps*z^-1 applied to v
            u_rc[kk] = eps * v(kk + 1) + (1 - 2 * eps) * v(kk) + eps * v(kk - 1)
        u = Kp * e[kk] + u_rc[kk]
        y[kk + 1] = a * y[kk] + b * (u + d[kk])
    return e

def period_rms(e, p):
    seg = e[p * N:(p + 1) * N]
    return np.sqrt(np.mean(seg**2))

e_fb = run(False)
e_rc = run(True)
for p in [0, 1, 2, 5, 10, 20, periods - 1]:
    print(f"period {p:2d}: feedback only = {period_rms(e_fb, p):.4f}   with RC = {period_rms(e_rc, p):.4f}")
```

**Output**

The table prints the RMS error per period for both cases. Exact values depend on parameters. The expected qualitative behavior is:

- With feedback only, the error stays large in every period because proportional control cannot track a 50 Hz reference or reject a 50 Hz disturbance.
- With RC, the first period behaves like feedback only. The error then falls geometrically as the memory fills, and after roughly ten to twenty periods it settles at a small residual.
- The residual comes from the non-unity $Q$ (which attenuates the third harmonic slightly more than the fundamental) and from model mismatch.
- The learning filter $L=\gamma\,(z-\hat a_{cl})/\hat b$ cancels the one-sample delay of the closed-loop plant, so nominally $L\,G_c=\gamma$. This is why a first-order example needs no extra lead term.

### Industry 4.0 Deployment

```mermaid
flowchart LR
    P["Machine and process"] --> D["Trial data capture, synchronized"]
    D --> H["Edge computer or PLC background task"]
    H --> U["Learned feedforward profile"]
    U --> G["Guard: limits, rate, signature"]
    G --> R["Real-time controller"]
    R --> P
    H --> M["Convergence monitor"]
    M --> H
    U --> A["Recipe store in MES or historian"]
```

**Practical considerations**

- **Compute placement**: ILC updates run between trials and can use heavy computation (lifted matrices, QP-based NOILC, FFT-based update) on an edge computer, an industrial PC, or a non-real-time PLC task. Only the playback of the stored feedforward needs deterministic real-time execution. RC is cheap per sample (a few multiply-accumulates plus a circular buffer of $N$ values), but it runs in the real-time loop.
- **Memory**: ILC stores $u_j$ and $e_j$ ($N$ values each per channel). RC stores one period. For example, $N=10^4$ samples in 32-bit floats is 40 kB per signal.
- **Synchronous data capture**: Use deterministic fieldbuses (EtherCAT, PROFINET IRT, TSN) and hardware triggers or encoder index pulses so every trial is aligned to the sample. Timing jitter breaks the "repeating" assumption.
- **Recipe management**: Store learned profiles per product or recipe, with the machine, tool, and configuration identifiers. Changeovers invalidate learning, so initialize a new recipe from a model-based feedforward or from a similar recipe, or use basis-function ILC.
- **Digital twin**: Run ILC offline in a twin to produce an initial feedforward, then let the physical machine learn the residual. Twin mismatch is exactly what online learning is supposed to correct.
- **Fleet learning**: Sharing learned profiles across identical machines can speed up commissioning, but small machine-to-machine differences mean transferred profiles should be treated as initializations, not final answers [Inference].
- **Safety and monitoring**: Clip the learned signal to verified limits, limit the per-trial change $\lVert\mathbf{u}_{j+1}-\mathbf{u}_j\rVert$, and monitor the ratio $\lVert\mathbf{e}_{j+1}\rVert/\lVert\mathbf{e}_j\rVert$. If the error grows or sensors fail, freeze learning and revert to the baseline feedforward. Safety functions must not depend on the learned signal.
- **Cybersecurity**: A learned feedforward profile is effectively a controller parameter set. Tampering with it can damage equipment. Sign and version profiles, restrict write access, and detect anomalies by comparing observed error with the expected learning trend.
- **Behavior may vary**: Convergence speed, noise floor, and sensitivity to timing depend strongly on the specific machine, so confirm with measured data on the target hardware.

### Evaluation Metrics

| Metric | Meaning |
| --- | --- |
| $\lVert e_j\rVert_2$, $\lVert e_j\rVert_\infty$ | Per-trial RMS and peak tracking error |
| Convergence ratio $\lVert e_{j+1}\rVert/\lVert e_j\rVert$ | Speed of learning, should stay below one |
| Peak transient $\max_j\lVert e_j\rVert/\lVert e_0\rVert$ | Detects bad learning transients |
| Asymptotic error floor | Residual set by $Q$, noise, and model error |
| Learning margin $1-\lVert Q(1-LG)\rVert_\infty$ | Robustness of the learning loop |
| Control effort $\lVert u_j\rVert$, $\lVert\Delta u_j\rVert$ | Actuator wear and saturation risk |
| Sensitivity between harmonics (RC) | Amplification of non-periodic disturbances (waterbed effect) |
| Trials or periods to reach target accuracy | Commissioning time and throughput impact |

### Common Pitfalls

- **Learning without an inner stabilizing loop**: Apply ILC and RC to a stable closed-loop system.
- **Judging convergence only by $\rho(I-PL)$**: Asymptotic stability can hide huge transient growth. Check the induced norm and simulate.
- **Setting $Q=1$ for "perfect" tracking**: Any model error at high frequency then makes the learning loop unstable or noise-accumulating. Always roll off $Q$.
- **Ignoring the relative degree or delay**: Without a sufficient lead $m$, the learning loop pushes in the wrong direction.
- **Trial misalignment and timing jitter**: Even a one-sample shift destroys repeatability.
- **Unreset initial conditions** in ILC: The error never converges to zero.
- **Learning from saturated actuator data**: The error is not caused by the lack of feedforward, so the update is misleading.
- **RC with a period mismatch**: A non-integer or drifting period leaves the harmonics unaddressed. Use fractional-delay or angle-domain sampling.
- **Amplification between harmonics** in RC: Inspect the full sensitivity function.
- **No monitor or fallback**: Always keep a baseline controller and a learning-disable path.

### Recommended Design Workflow

1. Confirm that the task is truly repetitive and quantify how much of the error is repeatable (compare error across trials or periods).
2. Close and tune an inner feedback loop.
3. Measure the frequency response seen at the learning injection point.
4. Select the learning law (phase-lead P-type, model-inverse, adjoint, NOILC, or RC plug-in) based on model quality and timing constraints.
5. Design $L$ and $Q$ using the frequency-domain conditions and uncertainty bound, then verify with the lifted-matrix test.
6. Simulate in the digital twin, including noise, saturation, and timing jitter.
7. Commission with a low gain, learning initially in shadow mode, and monitor convergence.
8. Increase the gain to the target value, store learned profiles per recipe, and add monitoring, limits, and rollback.

**Conclusion**

Iterative Learning Control and Repetitive Control exploit repeatability to remove errors that feedback alone cannot. ILC does so trial by trial over a finite task with state reset, and RC does so continuously through a delay-line internal model of the periodic signal. Both reduce to the same design problem: choose a learning filter $L$ that approximately inverts the closed-loop plant and a robustness filter $Q$ that limits learning bandwidth, so that $\lVert Q(1-LG)\rVert_\infty<1$ holds with margin. In industrial CPS, learning runs on top of a stable feedback loop, with deterministic playback, bounded signals, monitoring, and a verified fallback.

**Related Topics**

- Feedback controller design (PID, loop shaping) as the inner loop for learning
- Internal Model Principle and servo problem theory
- Model Predictive Control and its combination with ILC
- Resonant and multi-resonant controllers for harmonic compensation
- System identification and frequency-response measurement for learning filter design
- Adaptive feedforward and run-to-run control
- Disturbance observers and robust control
- Neural network and reinforcement learning based control for non-repeating tasks
- Digital twins and sim-to-real transfer for feedforward initialization
- Motion control for precision mechatronics and semiconductor stages

**Next Steps**

- Reproduce Worked Example 1 with a non-minimum-phase plant and compare phase-lead P-type, adjoint, and NOILC learning laws.
- Implement basis-function ILC for a motion axis and test generalization to a new reference.
- Extend Worked Example 2 with an odd-harmonic internal model and a fractional-delay period.
- Measure the closed-loop frequency response of a real or simulated axis and design $L$ and $Q$ from data using the robustness bound.
- Prototype a deployment pipeline in which trial data is captured on an edge computer, the update is computed between cycles, and the profile is signed and versioned before download.