## Position Control Cascades for UAVs

### Overview

A position control cascade is the layered controller architecture that resolves the underactuation of multirotor and many fixed-wing UAVs by decomposing the six-DOF control problem into nested loops of increasing bandwidth: an outer position loop, an intermediate velocity loop, and an inner attitude loop, with each outer loop generating the reference for the loop immediately inside it. This entry treats the cascade as an integrated architecture — how the loops are structured, interfaced, and time-scale-separated — building on the individual attitude-control techniques and the underactuated translation-via-attitude mechanism established elsewhere, rather than re-deriving either in detail.

### Key Points

- **Three-loop (or more) structure**: The canonical UAV position control cascade consists of position → velocity → attitude → (angular rate, on some platforms) loops, each running successively faster than the one outside it.
- **Interface variables carry the coupling**: Each loop's output becomes the next loop's reference (desired velocity, desired force/attitude, desired torque), and this handoff is the entire mechanism by which position control is achieved despite the vehicle having no direct horizontal-force actuator.
- **Time-scale separation is a structural requirement**: The cascade's stability analysis (and its practical stability in implementation) depends on each inner loop converging fast relative to the outer loop's dynamics — the same requirement underlying backstepping and other cascaded nonlinear control designs generally.

### The Standard Multirotor Cascade

**Loop 1 — Position control** (typically 20–50 Hz): Given a reference position $\mathbf{p}_d$ (from a trajectory planner or waypoint), compute a desired velocity:

$$\dot{\mathbf{p}}_d = K_{p,pos}(\mathbf{p}_d - \mathbf{p})$$

or, when a full reference trajectory with feedforward velocity/acceleration is available, this loop instead directly outputs a desired acceleration incorporating feedforward terms.

**Loop 2 — Velocity control** (typically 50–100 Hz): Given desired velocity $\dot{\mathbf{p}}_d$, compute a desired force vector:

$$\mathbf{F}_d = m\left[\ddot{\mathbf{p}}_{d,ff} + K_{p,vel}(\dot{\mathbf{p}}_d - \dot{\mathbf{p}}) + K_{i,vel}\int(\dot{\mathbf{p}}_d - \dot{\mathbf{p}})\,dt\right] + m\begin{bmatrix}0\\0\\g\end{bmatrix}$$

This is the loop that most directly performs the "virtual control input" role central to the vehicle's underactuated structure — the desired force here has no direct actuator and must be realized entirely by the attitude loop that follows.

**Loop 3 — Attitude control** (typically 200–500 Hz): The desired force vector $\mathbf{F}_d$ is decomposed into desired collective thrust $T_d = \|\mathbf{F}_d\|$ and a desired attitude $R_d$ (or Euler angles $\phi_d, \theta_d$) such that the body thrust axis aligns with $\mathbf{F}_d$; this reference is tracked using PID, backstepping, or geometric attitude control.

**Loop 4 — Angular rate control** (typically 1–8 kHz, on platforms with a dedicated innermost rate loop): Some architectures add a further innermost loop that tracks desired body angular rates $\boldsymbol\omega_d$ (derived from attitude error) directly, producing the final torque commands sent to the rotor mixing/allocation stage — this innermost separation is common in flight-controller firmware where a "rate PID" runs at the highest achievable loop rate for maximum disturbance rejection.

### Loop Rate Separation and Its Rationale

**Key characteristics:**

- Each successive inner loop runs at a rate several times faster than the loop immediately outside it — a common rule of thumb targets at least a 5–10× separation between adjacent loop bandwidths, ensuring the outer loop's assumption ("the inner loop tracks its reference essentially instantaneously") remains a good approximation.
- **[Inference]** The specific numeric rates given above are representative of typical flight-controller implementations rather than fixed requirements; exact values vary substantially by platform, sensor bandwidth, and computational budget, with the ordering (position slowest, rate control fastest) being the structurally important invariant rather than the specific numbers.
- Violating adequate rate separation (e.g., running position and attitude loops at comparable frequencies) risks the cascade's stability, since the outer loop's linearizing/decoupling assumption about the inner loop's dynamics breaks down.

### Interfacing the Cascade: What Crosses Each Boundary

| Boundary | Signal Passed | Physical Meaning |
| --- | --- | --- |
| Position → Velocity | Desired velocity $\dot{\mathbf{p}}_d$ (or desired acceleration if feedforward-augmented) | "How fast to close the position gap" |
| Velocity → Attitude | Desired force vector $\mathbf{F}_d$, decomposed to $(T_d, \phi_d, \theta_d)$ | "Which direction and how hard to push" |
| Attitude → Rate (if present) | Desired angular rate $\boldsymbol\omega_d$ | "How fast to rotate to close attitude error" |
| Rate → Allocation | Desired body torque $\boldsymbol\tau$ | Fed into the rotor mixing matrix |

**Key characteristics:**

- The yaw reference $\psi_d$ typically enters the cascade independently at the attitude stage (rather than being derived from the position/velocity loops), since — as established in quadrotor dynamics — yaw is dynamically decoupled from horizontal translation and can be commanded on its own schedule (e.g., "point toward target" or "maintain heading").
- **[Inference]** Some architectures fold position and velocity control into a single combined outer loop (PID with both position and velocity error terms feeding one force computation) rather than maintaining two textbook-separate loops; this is a common practical simplification whose stability behavior is generally similar provided the combined loop still runs meaningfully slower than the attitude loop.

### Feedforward Terms and Trajectory-Based Cascades

For aggressive or precise trajectory tracking, each loop is typically augmented with feedforward terms derived directly from a pre-planned, differentiable reference trajectory (see differential flatness), rather than relying purely on feedback error correction:

$$\mathbf{F}_d = m\ddot{\mathbf{p}}_{d}(t) + m\begin{bmatrix}0\\0\\g\end{bmatrix} + K_p(\mathbf{p}_d(t) - \mathbf{p}) + K_d(\dot{\mathbf{p}}_d(t) - \dot{\mathbf{p}})$$

**Key characteristics:**

- Feedforward acceleration $\ddot{\mathbf{p}}_d(t)$ (computed directly from the planned trajectory's second time-derivative) allows the controller to anticipate required force changes rather than reacting only after tracking error accumulates — a significant performance improvement for aggressive maneuvers where pure feedback lag would otherwise be substantial.
- **[Inference]** The practical benefit of feedforward terms scales with trajectory aggressiveness: for slow, near-hover setpoint regulation, feedback-only cascades often perform adequately, while high-speed or high-acceleration trajectory tracking benefits substantially from well-computed feedforward terms, which is why differential flatness (enabling clean closed-form feedforward computation) is emphasized in aggressive UAV trajectory generation.

### Comparative Summary: Cascade Depth Trade-offs

| Cascade Depth | Loops | Advantage | Disadvantage |
| --- | --- | --- | --- |
| 2-loop (position+velocity combined, attitude) | Simpler | Easier to tune, lower computational/implementation overhead | Less explicit separation of "how fast" vs "which direction" objectives |
| 3-loop (position, velocity, attitude) | Standard | Clear separation of concerns; standard in most flight-controller firmware | Requires tuning three sets of gains with correct rate/bandwidth separation |
| 4-loop (adding innermost rate loop) | Most granular | Maximum achievable disturbance rejection at the fastest timescale; standard in racing/acrobatic firmware | Most gains to tune; requires highest control-loop execution rate |

### Worked Example: Cascade Signal Flow for a Step Position Command

Given a quadrotor at rest at the origin commanded to move to $\mathbf{p}_d = [1, 0, 0]^T\,\text{m}$ (no feedforward, position loop gain $K_{p,pos}=1$, hover thrust known):

1. **Position loop**: $\dot{\mathbf{p}}_d = K_{p,pos}(\mathbf{p}_d - \mathbf{p}) = 1 \cdot [1,0,0]^T = [1,0,0]^T\,\text{m/s}$ — commands 1 m/s forward velocity.
2. **Velocity loop**: With actual velocity initially zero, the velocity error is $[1,0,0]^T\,\text{m/s}$; the velocity PID computes a desired forward force component in addition to the hover-thrust vertical component, yielding $\mathbf{F}_d$ tilted slightly forward.
3. **Attitude loop**: Decomposing $\mathbf{F}_d$ yields a small desired pitch angle $\theta_d > 0$ (nose-down tilt to generate forward thrust component) and thrust magnitude slightly above hover thrust (to compensate for the reduced vertical thrust component from tilting).
4. **Rate/torque loop**: The attitude error (current level attitude vs. desired pitched attitude) is converted to a desired pitch-down angular rate, then to the corresponding torque command, then allocated to individual rotor speed adjustments (front rotors reduce, rear rotors increase, for a forward pitch on a standard layout).

As the vehicle accelerates and its actual velocity approaches $\dot{\mathbf{p}}_d$, the velocity loop's force output reduces, the commanded pitch angle relaxes back toward level, and — as position error shrinks — the position loop's commanded velocity likewise decreases, bringing the vehicle smoothly to rest at the target.

### Diagram: Full Position Control Cascade

```mermaid
flowchart TD
    A["Reference trajectory: p_d(t), v_d(t), a_d(t)"] --> B[Position loop, ~20-50 Hz]
    B --> C[Desired velocity v_d]
    C --> D[Velocity loop, ~50-100 Hz]
    D --> E["Desired force vector F_d"]
    E --> F[Decompose: thrust T_d]
    E --> G[Decompose: desired attitude phi_d, theta_d]
    H[Yaw reference psi_d, independent] --> I
    F --> J[Attitude loop, ~200-500 Hz]
    G --> I[Attitude loop, ~200-500 Hz]
    I --> K[Desired angular rate omega_d]
    K --> L[Rate loop, ~1-8 kHz, if present]
    L --> M[Desired torque tau]
    F --> N[Rotor mixing / control allocation]
    M --> N
    N --> O[Individual rotor speed commands]
    O --> P[UAV rigid-body dynamics]
    P -.position feedback.-> B
    P -.velocity feedback.-> D
    P -.attitude feedback.-> I
    P -.rate feedback.-> L
```

### Diagram: Cascade Bandwidth Separation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 340">
<text x="310" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Cascade Loop Bandwidth Separation (svg_diagram)</text>
<line x1="60" y1="280" x2="580" y2="280" stroke="#333" stroke-width="1.5" />
<text x="300" y="310" font-size="12" text-anchor="middle" fill="#333">Increasing loop rate (Hz, log scale) -&gt;</text>
<rect x="70" y="240" width="100" height="30" fill="#e8f0fe" stroke="#3b5fc0" stroke-width="1.5" />
<text x="120" y="260" font-size="10" text-anchor="middle" fill="#1a1a1a">Position ~20-50 Hz</text>
<rect x="220" y="200" width="100" height="30" fill="#fef3e0" stroke="#c08a3b" stroke-width="1.5" />
<text x="270" y="220" font-size="10" text-anchor="middle" fill="#1a1a1a">Velocity ~50-100 Hz</text>
<rect x="370" y="150" width="100" height="30" fill="#fce8e6" stroke="#c0453b" stroke-width="1.5" />
<text x="420" y="170" font-size="10" text-anchor="middle" fill="#1a1a1a">Attitude ~200-500 Hz</text>
<rect x="490" y="100" width="100" height="30" fill="#e6f4ea" stroke="#3b8a4a" stroke-width="1.5" />
<text x="540" y="120" font-size="10" text-anchor="middle" fill="#1a1a1a">Rate ~1-8 kHz</text>

<text x="70" y="60" font-size="12" fill="`#1a1a1a`">Each inner loop must converge fast relative to the</text>

<text x="70" y="78" font-size="12" fill="`#1a1a1a`">loop outside it -- the structural requirement that</text>

<text x="70" y="96" font-size="12" fill="`#1a1a1a`">makes the cascade's stability approximation valid.</text>

</svg>

### Common Pitfalls

- **Inadequate bandwidth separation between adjacent loops**: Tuning an outer loop aggressively relative to the inner loop's actual achievable bandwidth breaks the cascade's core assumption and can produce oscillation or instability that appears, misleadingly, as if it originates in the outer loop alone.
- **Omitting feedforward terms for aggressive trajectories**: Pure feedback cascades lag behind fast-changing references; for high-speed or high-acceleration flight, this lag can be substantial enough to cause large tracking errors that feedforward (from a differentiable planned trajectory) would largely eliminate.
- **Coupling yaw reference generation into the position loop unnecessarily**: Since yaw is dynamically decoupled from translation, deriving yaw commands from position-tracking logic (rather than treating it as an independent reference) adds unneeded complexity and potential coupling bugs without functional benefit.
- **Neglecting integrator windup in the velocity loop during large position steps**: A large initial position error can saturate the velocity loop's integral term for an extended period, causing overshoot once the vehicle begins catching up — standard anti-windup techniques (clamping, back-calculation) are necessary safeguards, particularly for step-like position commands.

**Next Steps**

- Differential flatness and trajectory generation for feedforward cascade augmentation
- Attitude control techniques in depth (PID, backstepping, geometric control)
- Rotor mixing and control allocation under actuator saturation
- State estimation architectures feeding each cascade loop (position, velocity, attitude, rate)
- Anti-windup techniques for cascaded PID architectures
- Model Predictive Control as an alternative to the classical cascade structure