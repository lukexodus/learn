## Multivariable and Decoupling Control


### Overview

A multivariable process has several controlled variables (CVs) and several manipulated variables (MVs), and each MV affects more than one CV. When single-input single-output (SISO) PID loops are applied to such a process, the loops **interact**: a move made by one controller disturbs the other loops, and those loops respond by moving their own outputs, which disturbs the first loop again. Interaction can degrade performance, cause sustained oscillation, or destabilize the whole system even though each loop is stable in isolation.

Multivariable control strategies address interaction. They range from simple pairing decisions and static decouplers to full model predictive control (MPC).

Basic terms used throughout:

- **Controlled variable ($y_i$)**: a measured process output that must be held at a setpoint (temperature, pressure, level, composition).
- **Manipulated variable ($u_j$)**: a controller output that adjusts the process (valve position, drive speed, heater power).
- **MIMO system**: a multiple-input multiple-output process, written $\mathbf{y}(s) = \mathbf{G}(s)\,\mathbf{u}(s)$.
- **Interaction**: the effect of one control loop's action on the process variables of other loops.
- **Loop pairing**: the assignment of each CV to one MV for decentralized (multi-loop SISO) control.
- **Decoupler**: a compensator placed between the controllers and the process that cancels or reduces interaction.
- **Steady-state gain matrix ($\mathbf{K}$)**: the matrix of gains $K_{ij} = \partial y_i/\partial u_j$ at steady state.
- **Integral windup**: accumulation of the integral term while an output is saturated.
- **Bumpless transfer**: switching modes without a sudden step in controller output.

**Key Points**

- Interaction is quantified with the steady-state gain matrix and the Relative Gain Array (RGA), which guide loop pairing.
- Decentralized PID control with good pairing and detuning is adequate for many mildly interacting processes.
- Decoupling (static or dynamic) reduces interaction, but it depends on model accuracy and can perform badly when the model is wrong or when actuators saturate.
- Model predictive control handles interaction, constraints, and optimization in one framework, at higher engineering and computational cost.
- In a PLC, the main design issues are scaling, execution order, anti-windup in the presence of decouplers, handling of saturated and failed loops, and the sampling period.

### Process Interaction

#### The Two-by-Two Case

A $2\times2$ process is described by four transfer functions:

$$\begin{bmatrix} Y_1(s) \\ Y_2(s) \end{bmatrix} =
\begin{bmatrix} G_{11}(s) & G_{12}(s) \\ G_{21}(s) & G_{22}(s) \end{bmatrix}
\begin{bmatrix} U_1(s) \\ U_2(s) \end{bmatrix}$$

Here $G_{11}$ and $G_{22}$ are the **direct** (main) paths for the pairing $u_1 \to y_1$ and $u_2 \to y_2$, and $G_{12}$ and $G_{21}$ are the **cross** (interaction) paths.

```mermaid
flowchart LR
    R1["Setpoint r1"] --> C1["Controller Gc1"]
    R2["Setpoint r2"] --> C2["Controller Gc2"]
    C1 -->|"u1"| G11["G11"]
    C1 -->|"u1"| G21["G21 (cross)"]
    C2 -->|"u2"| G22["G22"]
    C2 -->|"u2"| G12["G12 (cross)"]
    G11 --> S1(("+"))
    G12 --> S1
    G21 --> S2(("+"))
    G22 --> S2
    S1 -->|"y1"| C1
    S2 -->|"y2"| C2
```

#### Effect of Closing the Other Loop

When loop 2 is closed with a controller $G_{c2}$ (setpoint constant), the effective transfer function seen by loop 1 changes from $G_{11}$ to:

$$G_{11}^{eff}(s) = G_{11}(s) - \frac{G_{12}(s)\,G_{21}(s)\,G_{c2}(s)}{1 + G_{c2}(s)\,G_{22}(s)}$$

The second term is the interaction contribution. If loop 2 has very high gain ($G_{c2}\to\infty$), then:

$$G_{11}^{eff}(s) \to G_{11}(s) - \frac{G_{12}(s)\,G_{21}(s)}{G_{22}(s)}$$

Interaction can change the sign of the effective gain as seen by loop 1. A sign reversal is dangerous: if loop 2 is placed in manual or saturates while loop 1 remains in auto, loop 1 can see a gain of the opposite sign from the one it was tuned with. This is called **loss of integrity** (failure tolerance problem) and is a pairing-selection criterion.

### Relative Gain Array

The RGA (Bristol, 1966) measures steady-state interaction using only the gain matrix.

For a square gain matrix $\mathbf{K}$ (elements $K_{ij}$), the relative gain between $y_i$ and $u_j$ is:

$$\lambda_{ij} = \frac{\left(\partial y_i/\partial u_j\right)_{\text{other } u\text{ constant}}}{\left(\partial y_i/\partial u_j\right)_{\text{other } y\text{ constant}}}$$

The RGA matrix is computed with the element-wise (Hadamard) product:

$$\boldsymbol{\Lambda} = \mathbf{K} \circ \left(\mathbf{K}^{-1}\right)^{T}$$

For a $2\times2$ system:

$$\lambda_{11} = \frac{1}{1 - \dfrac{K_{12}K_{21}}{K_{11}K_{22}}}, \qquad \lambda_{12} = 1 - \lambda_{11}$$

with $\lambda_{22} = \lambda_{11}$ and $\lambda_{21} = \lambda_{12}$.

Properties:

- Every row and every column of $\boldsymbol{\Lambda}$ sums to 1.
- $\boldsymbol{\Lambda}$ is independent of the scaling and units of the inputs and outputs.
- If $\mathbf{K}$ is triangular (one-way interaction), then $\boldsymbol{\Lambda} = \mathbf{I}$.

#### Interpreting $\lambda_{ij}$

| Value of $\lambda_{ij}$ | Meaning | Pairing recommendation |
| --- | --- | --- |
| $\lambda_{ij} = 1$ | No interaction on this pair | Ideal pairing |
| $0.5 < \lambda_{ij} < 1$ | Moderate interaction, same sign (closing the other loop raises the effective gain) | Acceptable; the closer to 1 the better |
| $\lambda_{ij} > 1$ | Closing other loops reduces the effective gain | Acceptable up to roughly 2 to 5; large values indicate strong interaction |
| $0 < \lambda_{ij} < 0.5$ | Strong interaction; the effective gain increases by more than a factor of two | Avoid if possible |
| $\lambda_{ij} = 0$ | $u_j$ has no effect on $y_i$ when other loops are closed | Do not pair |
| $\lambda_{ij} < 0$ | Effective gain changes sign when other loops close | Do not pair (integrity risk) |

**Pairing rule:** choose pairings with $\lambda_{ij}$ positive and as close to 1 as possible. Avoid negative relative gains.

#### Example: Blending and Temperature

**Example**

A mixing process has two outputs, outlet flow $y_1$ and outlet temperature $y_2$, and two inputs, hot stream valve $u_1$ and cold stream valve $u_2$. Assumed (illustrative) steady-state gains:

$$\mathbf{K} = \begin{bmatrix} 0.8 & 0.6 \\ 0.4 & -0.5 \end{bmatrix}$$

Both valves increase total flow. A higher hot valve opening raises the temperature, while a higher cold valve opening lowers it, as encoded in the second row.

$$\lambda_{11} = \frac{1}{1 - \dfrac{K_{12}K_{21}}{K_{11}K_{22}}} = \frac{1}{1 - \dfrac{0.6 \times 0.4}{0.8 \times (-0.5)}} = \frac{1}{1 - (-0.6)} = \frac{1}{1.6} = 0.625$$



$$\boldsymbol{\Lambda} = \begin{bmatrix} 0.625 & 0.375 \\ 0.375 & 0.625 \end{bmatrix}$$

**Output**

The diagonal elements 0.625 are positive and larger than the off-diagonal 0.375, so the pairing $u_1 \to y_1$ and $u_2 \to y_2$ is acceptable. Interaction is moderate: when the second loop is closed, the effective gain of the first loop becomes $K_{11}/\lambda_{11}$... more precisely, the effective gain is $K_{11}\cdot(1/\lambda_{11})$ with the other loop at constant output, which gives $0.8\times 1.6 = 1.28$, an increase of 60 %. The loops should therefore be tuned with the other loop closed, or the first loop should be tuned conservatively.

#### Limitations of the RGA

- It is a steady-state measure. Loops can have acceptable steady-state RGA but severe dynamic interaction at the crossover frequencies. A frequency-dependent RGA, $\boldsymbol{\Lambda}(j\omega)$, evaluated near the expected closed-loop bandwidth, gives a better picture.
- It does not capture the effect of input uncertainty. Systems with large RGA elements (for example above 10) are very sensitive to errors in the gain matrix and to actuator uncertainty. This is typical of ill-conditioned processes such as high-purity distillation.
- It applies to square systems. For non-square systems, a pseudo-inverse form is used, with caution.

[Inference: a common practice is to treat relative gains in the range 0.67 to 1.5 as low interaction. Thresholds vary by source and application.]

### Condition Number and Ill-Conditioning

The condition number of the gain matrix, $\gamma(\mathbf{K}) = \sigma_{max}/\sigma_{min}$, based on the singular values $\sigma$, indicates how much the process gain varies with the direction of the input vector.

- A large $\gamma$ (for example above 50) indicates that some input combinations have a very small effect on the outputs while others have a large effect.
- Ill-conditioned processes need large input moves to achieve small changes in particular output directions and are sensitive to model error in decoupling.
- The condition number depends on scaling, so input and output variables should be scaled consistently (for example by their operating range) before computing it.

### Decentralized Control

Decentralized control uses one SISO controller per loop on a chosen pairing. It is the most common industrial approach.

Strategies to deal with interaction in a decentralized structure:

| Strategy | Description | Advantage | Limitation |
| --- | --- | --- | --- |
| Good pairing | Pair by RGA (and dynamic analysis) | No added complexity | May not exist for strongly coupled processes |
| Detuning | Reduce gain of one or more loops | Simple, robust | Slower performance |
| Time-scale separation | Tune one loop several times faster than the other, so the slow loop sees the fast one as closed | Reduces dynamic interaction | Needs a natural speed difference |
| Sequential tuning | Tune the fast loop first, close it, then identify and tune the next loop with the first in auto | Accounts for interaction in each step | Time-consuming, order matters |
| Decoupling | Add compensators that cancel cross effects | Allows loops to be tuned independently | Needs a model; sensitive to model error |
| Multivariable controller (MPC) | Replace the loops with one coordinated controller | Handles interaction and constraints | Higher cost and complexity |

#### Sequential Tuning Procedure

1. Order the loops from fastest to slowest.
2. Tune the fastest loop with the other loops in manual.
3. Close the fastest loop. Identify the next loop's response with the first in auto, and tune it.
4. Repeat for the remaining loops.
5. Retest all loops together, with setpoint changes and disturbances applied in turn.

When a slower loop is closed after a fast loop is tuned, the fast loop sees the slow loop's effect as a slow disturbance. That generally leaves the fast loop's tuning valid.

#### BLT (Biggest Log-Modulus Tuning)

The BLT method detunes the individual loops using a single detuning factor $F$ so that the multiloop system has an acceptable peak in the biggest log-modulus. It starts from Ziegler-Nichols-type settings for each loop and divides the gains by $F$ and multiplies the integral times by $F$. It provides a systematic detuning approach for multiloop PI control [Inference: the exact procedure and recommended values of $F$ vary between references].

### Decoupling Control

#### Concept

A decoupler is a compensation matrix $\mathbf{D}(s)$ placed between the controller outputs $\mathbf{v}$ and the process inputs $\mathbf{u}$:

$$\mathbf{u}(s) = \mathbf{D}(s)\,\mathbf{v}(s)$$

The decoupler is designed so that the combined plant $\mathbf{G}(s)\,\mathbf{D}(s)$ is diagonal or nearly diagonal. Each controller then sees an essentially independent SISO process.

```mermaid
flowchart LR
    R["Setpoints r"] --> E(("+/-"))
    E --> GC["Diagonal Controllers Gc1, Gc2"]
    GC -->|"v1, v2"| D["Decoupler D(s)"]
    D -->|"u1, u2"| P["Process G(s)"]
    P -->|"y1, y2"| Y["Outputs"]
    Y -.-> E
```

#### Ideal Decoupler

If the ideal decoupler is chosen as $\mathbf{D}(s) = \mathbf{G}(s)^{-1}\,\mathbf{G}_{diag}(s)$ (with $\mathbf{G}_{diag}$ containing only the desired diagonal terms), the combined plant becomes exactly $\mathbf{G}_{diag}(s)$. The ideal choice is rarely used directly because it requires inverting $\mathbf{G}(s)$, which includes dead times, right-half-plane zeros, and possibly non-proper elements.

#### Simplified Decoupling (Two-by-Two)

The simplified decoupler uses a unit diagonal and two off-diagonal elements:

$$\mathbf{D}(s) = \begin{bmatrix} 1 & D_{12}(s) \\ D_{21}(s) & 1 \end{bmatrix}, \qquad
D_{12}(s) = -\frac{G_{12}(s)}{G_{11}(s)}, \quad D_{21}(s) = -\frac{G_{21}(s)}{G_{22}(s)}$$

With this choice:

$$\mathbf{G}\mathbf{D} = \begin{bmatrix}
G_{11} - \dfrac{G_{12}G_{21}}{G_{22}} & 0 \\[2mm]
0 & G_{22} - \dfrac{G_{12}G_{21}}{G_{11}}
\end{bmatrix}$$

This is a diagonal matrix only when both off-diagonals of $\mathbf{G}\mathbf{D}$ vanish. Checking: the (1,2) element is $G_{11}D_{12} + G_{12} = -G_{12} + G_{12} = 0$ and the (2,1) element is $G_{21} + G_{22}D_{21} = G_{21} - G_{21} = 0$. The diagonal elements become $G_{11} + G_{12}D_{21}$ and $G_{21}D_{12} + G_{22}$:

$$\tilde{G}_{11} = G_{11} - \frac{G_{12}\,G_{21}}{G_{22}}, \qquad \tilde{G}_{22} = G_{22} - \frac{G_{12}\,G_{21}}{G_{11}}$$

These are the decoupled single-loop processes for tuning. Their steady-state gains equal $K_{11}/\lambda_{11}$ and $K_{22}/\lambda_{22}$ respectively.

```mermaid
flowchart LR
    V1["Controller 1 output v1"] --> S1(("+"))
    V2["Controller 2 output v2"] --> D21["D21 = -G21 / G22"]
    D21 --> S2(("+"))
    V2 --> S2
    V1 --> D12["D12 = -G12 / G11"]
    D12 --> S1
    S1 -->|"u1"| PROC["Process G(s)"]
    S2 -->|"u2"| PROC
    PROC -->|"y1, y2"| OUT["Measured outputs"]
```

Note that the diagram routes each controller output through a cross element into the other manipulated variable: $u_1 = v_1 + D_{12}\,v_2$ and $u_2 = D_{21}\,v_1 + v_2$.

#### Inverted Decoupling

Inverted (also called "inverse" or "feedback-form") decoupling implements the cross terms using the **decoupler outputs** rather than the controller outputs:

$$u_1 = v_1 - \frac{G_{12}}{G_{11}}\,u_2, \qquad u_2 = v_2 - \frac{G_{21}}{G_{22}}\,u_1$$

This form, with $u_1$ and $u_2$ feeding back into each other, results in the same decoupled plant as the ideal decoupler but with simpler elements. Its main advantages are:

- Decoupler elements are the same simple ratios as in the simplified case, with no need to invert the full matrix.
- The structure handles actuator saturation and manual mode more gracefully, because the cross terms use the **actual applied** $u_i$ values. If an output saturates, the decoupling signal automatically reflects the clamped value.

A drawback is that the implicit loop $u_1 \leftrightarrow u_2$ creates an algebraic loop in the PLC calculation unless it is resolved explicitly. For the $2\times2$ static case, the loop can be solved algebraically:

$$u_1 = \frac{v_1 - d_{12}\,v_2}{1 - d_{12}\,d_{21}}, \qquad u_2 = \frac{v_2 - d_{21}\,v_1}{1 - d_{12}\,d_{21}}$$

with the static ratios $d_{12} = K_{12}/K_{11}$ and $d_{21} = K_{21}/K_{22}$. Note that $d_{12}d_{21} = K_{12}K_{21}/(K_{11}K_{22}) = 1 - 1/\lambda_{11}$, so the denominator $1 - d_{12}d_{21}$ equals $1/\lambda_{11}$ and is nonzero for a nonsingular gain matrix. If a block-by-block implementation is used instead, a one-scan delay on one of the cross-signals breaks the loop. That delay is harmless when the scan time is much smaller than the process dynamics.

#### Static Versus Dynamic Decoupling

| Type | Decoupler elements | Pros | Cons |
| --- | --- | --- | --- |
| Static | Constants $-K_{12}/K_{11}$, $-K_{21}/K_{22}$ | Simple, robust, easy to commission | Interaction remains during transients |
| Static with lead-lag | Gain with a first-order lead-lag to match the main dynamic differences | Better transient decoupling, still simple | Needs time constants from tests |
| Full dynamic | $-G_{12}/G_{11}$ with delays and lags | Best theoretical decoupling | Sensitive to model error; may be non-realizable |

A static decoupler is the usual choice in a PLC. A dynamic decoupler adds a lead-lag, and where realizable a dead-time element, to the cross terms. Realizability conditions mirror those for feedforward control: the dead time in the decoupler element $-G_{12}/G_{11}$ is $\theta_{12} - \theta_{11}$ and must be non-negative, otherwise the delay is set to zero and some residual interaction remains.

#### Effects of Decoupling on Performance

- **Setpoint changes:** After decoupling, a setpoint change in loop 1 does not disturb loop 2 (with a perfect model). Each loop can be tuned for its own $\tilde{G}_{ii}$.
- **Disturbances:** Decoupling does not remove the effect of an unmeasured disturbance on a CV. Disturbance rejection is similar to that of the decoupled single loop.
- **Model error:** If the gain matrix is wrong, the cross terms do not cancel, and the decoupled system can have a worse response than the original with simple detuning. The sensitivity grows with the RGA elements and the condition number.
- **Saturation:** Decoupling expects each output to move freely. With saturated outputs, the decoupler's compensation no longer applies, and one loop may be driven by the other's unmet demand. Anti-windup and priority logic are needed.
- **Loss of integrity:** The decoupler does not fix the sign-reversal problem when a loop is in manual. The integrity analysis still applies to the pairing.

#### Partial Decoupling

Sometimes one-way decoupling is enough. Only the dominant cross term, for example $D_{21}$, is implemented. This reduces complexity and sensitivity to errors from the smaller term. It is common when one loop is much more important than the other.

### Worked Example: Static Decoupler Design

**Example**

A two-zone heating process has two zone temperatures $y_1, y_2$ and two heater powers $u_1, u_2$ (both in percent). Assumed (illustrative) steady-state gains, in °C per %:

$$\mathbf{K} = \begin{bmatrix} 1.5 & 0.6 \\ 0.5 & 1.2 \end{bmatrix}$$

**Step 1: RGA.**

$$\lambda_{11} = \frac{1}{1 - \dfrac{0.6 \times 0.5}{1.5 \times 1.2}} = \frac{1}{1 - 0.1667} = 1.20$$



$$\boldsymbol{\Lambda} = \begin{bmatrix} 1.20 & -0.20 \\ -0.20 & 1.20 \end{bmatrix}$$

The diagonal pairing is acceptable. The relative gain of 1.2 indicates mild interaction.

**Step 2: Static decoupler ratios.**

$$d_{12} = \frac{K_{12}}{K_{11}} = \frac{0.6}{1.5} = 0.40, \qquad d_{21} = \frac{K_{21}}{K_{22}} = \frac{0.5}{1.2} = 0.4167$$

**Step 3: Decoupled equations (inverted form, solved algebraically).**

$$u_1 = \frac{v_1 - 0.40\,v_2}{1 - 0.40\times 0.4167} = \frac{v_1 - 0.40\,v_2}{0.8333}, \qquad
u_2 = \frac{v_2 - 0.4167\,v_1}{0.8333}$$

**Step 4: Check the effective plant.** Substituting into $\mathbf{y} = \mathbf{K}\mathbf{u}$:

$$y_1 = 1.5\,u_1 + 0.6\,u_2 = \frac{1.5\,(v_1 - 0.40\,v_2) + 0.6\,(v_2 - 0.4167\,v_1)}{0.8333} = \frac{1.25\,v_1 + 0\cdot v_2}{0.8333} = 1.50\,v_1$$

The coefficient of $v_2$ is $-0.60 + 0.60 = 0$ and the coefficient of $v_1$ is $1.5 - 0.25 = 1.25$, so $y_1 = 1.5\,v_1$. By symmetry, $y_2 = 1.2\,v_2$.

**Output**

After decoupling, the process seen by each controller has a steady-state gain equal to the original direct gain (1.5 and 1.2 °C per %). The cross effects are cancelled in steady state. The controllers are tuned for these decoupled gains, and the interaction no longer causes one zone to disturb the other when setpoints change, provided the gain matrix is accurate and the heater outputs do not saturate. Behavior in transients depends on how well the dynamics match [Inference: the actual transient interaction depends on the zone time constants].

### Dynamic Interaction Analysis

Steady-state RGA is insufficient when the cross dynamics differ markedly from the direct dynamics. Useful complements:

- **Frequency-dependent RGA:** Evaluate $\boldsymbol{\Lambda}(j\omega) = \mathbf{G}(j\omega)\circ\left(\mathbf{G}(j\omega)^{-1}\right)^T$ at frequencies near the desired closed-loop bandwidth. Elements near 1 at the crossover indicate low interaction there.
- **Niederlinski Index (NI):** a necessary condition for integral stability under decentralized control with integral action:

$$NI = \frac{\det \mathbf{K}}{\prod_i K_{ii}}$$

If $NI < 0$, the pairing cannot be made stable with integral action in all loops for any tuning. A value of $NI > 0$ does not guarantee stability for systems larger than $2\times2$, but for $2\times2$ the condition $NI > 0$ is both necessary and sufficient for integral stability of the multi-loop system with integral action in each loop [Inference: this sufficiency statement applies to the $2\times2$ case under the usual assumptions of stable open-loop dynamics].

For the heating example above: $\det \mathbf{K} = 1.5\times1.2 - 0.6\times0.5 = 1.5$ and $\prod K_{ii} = 1.8$, giving $NI = 0.833$, which is positive.

### Non-Square Systems and Constraints

Real plants rarely have equal numbers of MVs and CVs.

| Case | Situation | Typical handling |
| --- | --- | --- |
| More MVs than CVs | Extra degrees of freedom | Use spare MVs for optimization (for example minimizing energy), as ideal resting values, or as split range or valve position control |
| More CVs than MVs | Not all CVs can meet setpoints | Select a priority, control some CVs within ranges (zone control), or use override (selector) control |
| Constraints on MVs or CVs | Limits on rates, positions, or process safety | Override control, constraint handling in MPC |

**Valve position control (VPC)** is a common approach for two MVs and one CV. The fast MV controls the CV, and a slow outer controller adjusts the slow MV to keep the fast MV near a preferred position, which preserves control authority and may reduce energy use.

### Model Predictive Control Overview

MPC is the standard tool for strongly interacting multivariable processes with constraints.

At each execution, MPC:

1. Uses a dynamic model to predict future CV trajectories over a prediction horizon $N_p$ as a function of planned MV moves over a control horizon $N_c$.
2. Solves an optimization problem that minimizes deviations from setpoints and MV move sizes, subject to constraints.
3. Applies only the first MV move and repeats at the next execution (receding horizon).

A typical quadratic cost function is:

$$J = \sum_{k=1}^{N_p} \left\| \mathbf{y}(t+k) - \mathbf{r}(t+k) \right\|_{\mathbf{Q}}^2 + \sum_{k=0}^{N_c-1} \left\| \Delta\mathbf{u}(t+k) \right\|_{\mathbf{R}}^2$$

subject to constraints such as:

$$\mathbf{u}_{min} \le \mathbf{u} \le \mathbf{u}_{max}, \qquad \Delta\mathbf{u}_{min} \le \Delta\mathbf{u} \le \Delta\mathbf{u}_{max}, \qquad \mathbf{y}_{min} \le \mathbf{y} \le \mathbf{y}_{max}$$

where $\mathbf{Q}$ and $\mathbf{R}$ are weighting matrices.

```mermaid
flowchart LR
    REF["Setpoints and Constraints"] --> OPT["Optimizer (QP solver)"]
    MODEL["Process Model"] --> OPT
    OPT -->|"first MV move"| PROC["Process"]
    PROC -->|"measured CVs"| EST["State and Disturbance Estimator"]
    EST --> MODEL
    EST --> OPT
```

Comparison with decoupled PID:

| Attribute | Decentralized PID with decouplers | MPC |
| --- | --- | --- |
| Handles constraints | Indirectly (override logic, anti-windup) | Explicitly in the optimization |
| Handles dead time | Needs separate compensation | Built into the model |
| Handles interaction | Decoupler or detuning | Inherent |
| Engineering effort | Lower | Higher (model identification, tuning, maintenance) |
| Computation | Trivial | Optimization each cycle (usually on a supervisory computer or a PLC with MPC library) |
| Transparency to operators | High | Lower |
| Robustness to model error | Moderate | Moderate; needs model maintenance |

A common architecture uses MPC as a supervisory layer that sends setpoints to the regulatory PID loops in the PLC. The PIDs provide fast, robust base-level control, and MPC coordinates them and enforces constraints. Some PLC vendors offer MPC function blocks or libraries, and small MPC problems can be solved in a PLC. For larger problems, an external server communicating via OPC UA or a similar interface is typical. Verify platform capabilities against current vendor documentation.

### Typical Applications

| Application | CVs | MVs | Source of interaction |
| --- | --- | --- | --- |
| Distillation column | Top and bottom compositions | Reflux, reboiler duty | Changing reflux affects both ends (strongly coupled, often ill-conditioned) |
| Boiler | Steam pressure, drum level, oxygen | Fuel, feedwater, air | Fuel changes affect pressure, level (swell), and oxygen |
| Mixing of hot and cold streams | Total flow, temperature | Hot valve, cold valve | Both valves affect both variables |
| Multi-zone furnace or extruder | Zone temperatures | Zone heaters | Heat conduction between zones |
| HVAC multi-zone | Zone temperatures, duct pressure | Damper positions, fan speed | Dampers share a common duct |
| Paper machine | Basis weight, moisture | Stock flow, steam | Stock flow affects both |
| Chemical reactor | Temperature, concentration | Coolant flow, feed rate | Reaction rate depends on both |
| Level and pressure of a vessel | Level, pressure | Outflow valve, vent valve | Outflow changes pressure through volume change |

### PLC Implementation

#### Execution Order and Timing

- Use a cyclic task with a fixed period. The sample time of the PID blocks, the decoupler lead-lag filters, and any delay elements assume it.
- Execution order in each scan: read and condition the PVs, execute the PID controllers (producing $v_1, v_2$), compute the decoupler to obtain $u_1, u_2$, apply output limits and rate limits, then write the outputs.
- The PID anti-windup must act on the **applied** outputs $u_i$, not the decoupler inputs $v_i$. This is addressed below.
- Choose the sample time as a fraction (about one-tenth) of the fastest loop's closed-loop time constant.

#### Anti-Windup with a Decoupler

The decoupler mixes the controller outputs, so saturation of one actuator affects both loops. Two issues arise:

1. **Which controller to freeze.** When $u_1$ saturates, loop 1 cannot meet its demand. The integrators of loops that contribute to $u_1$ (both, through the decoupler) may wind up.
2. **Tracking target.** Each PID's integral term should be adjusted so that the controller output $v_i$ is consistent with the saturated $u_i$.

A practical scheme with the algebraic decoupler:

- Compute $u_1, u_2$ from $v_1, v_2$. Clamp them to produce $u_1^{sat}, u_2^{sat}$.
- Back-calculate the equivalent controller outputs that would have produced the clamped values: $v^{eq} = \mathbf{D}^{-1}\,\mathbf{u}^{sat}$. For the static $2\times2$ decoupler, $\mathbf{D}^{-1}$ is available in closed form:

$$v_1^{eq} = u_1^{sat} + d_{12}\,u_2^{sat}, \qquad v_2^{eq} = u_2^{sat} + d_{21}\,u_1^{sat}$$

- Feed $v_i^{eq}$ to each PID as its tracking value, so that its back-calculation anti-windup sees the difference between the demanded $v_i$ and the achievable $v_i^{eq}$.

This logic is the multivariable form of the standard anti-windup. It prevents the integral terms from accumulating while either actuator is clamped.

#### Priority and Loss of One Loop

When one actuator saturates, only one of the CVs can be controlled and the other must be given up. A decision is needed:

- **Prioritize the critical CV.** Give the critical loop authority, and set the other loop to hold or manual. This is a selector or override scheme.
- **Reduce the setpoint of the less critical loop** by a ramp until its actuator comes off the limit.
- **Fall back to decentralized control without the decoupler** if the model or a measurement becomes unreliable. Keep detuned PID settings ready for that case.

#### Structured Text: Static Decoupler Block

The following IEC 61131-3 blocks implement a $2\times2$ static decoupler in the algebraic inverted form, with output limits, an equivalent-output calculation for anti-windup tracking, a decoupler enable with bumpless blending, and a degenerate-matrix check. Adjust data types and instruction names to your platform.

```iecst
FUNCTION_BLOCK FB_Decoupler2x2
VAR_INPUT
    V1, V2         : REAL;             // Controller outputs (decoupler inputs), %
    K11, K12       : REAL := 1.0;      // Steady-state gains, PV units per %
    K21, K22       : REAL := 1.0;
    Enable         : BOOL := TRUE;     // FALSE: u = v (no decoupling)
    BlendTime      : REAL := 20.0;     // Time to fade the decoupler in or out [s]
    U1Min, U1Max   : REAL;             // Actuator limits, %
    U2Min, U2Max   : REAL;
    Ts             : REAL := 0.5;      // [s]
END_VAR
VAR_OUTPUT
    U1, U2         : REAL;             // Applied outputs, %
    V1Eq, V2Eq     : REAL;             // Equivalent controller outputs for PID tracking
    U1Sat, U2Sat   : BOOL;             // Actuator at its limit
    Valid          : BOOL;             // Gain matrix usable
END_VAR
VAR
    D12, D21, Den  : REAL;
    U1Dec, U2Dec   : REAL;
    Weight         : REAL := 0.0;      // 0 = no decoupling, 1 = full decoupling
    Target         : REAL;
    NI             : REAL;
END_VAR

IF Ts <= 0.0 THEN
    RETURN;
END_IF;

Valid := (ABS(K11) > 1.0E-6) AND (ABS(K22) > 1.0E-6);
IF Valid THEN
    D12 := K12 / K11;
    D21 := K21 / K22;
    Den := 1.0 - D12 * D21;
    Valid := ABS(Den) > 0.05;          // reject a nearly singular matrix
END_IF;

// Fade the decoupler in or out to avoid output steps
IF Enable AND Valid THEN
    Target := 1.0;
ELSE
    Target := 0.0;
END_IF;
IF BlendTime > Ts THEN
    IF Weight < Target THEN
        Weight := MIN(Weight + Ts / BlendTime, Target);
    ELSIF Weight > Target THEN
        Weight := MAX(Weight - Ts / BlendTime, Target);
    END_IF;
ELSE
    Weight := Target;
END_IF;

// Fully decoupled values (algebraic solution of the inverted structure)
IF Valid THEN
    U1Dec := (V1 - D12 * V2) / Den;
    U2Dec := (V2 - D21 * V1) / Den;
ELSE
    U1Dec := V1;
    U2Dec := V2;
END_IF;

// Blend between the raw and the decoupled outputs, then limit
U1 := LIMIT(U1Min, (1.0 - Weight) * V1 + Weight * U1Dec, U1Max);
U2 := LIMIT(U2Min, (1.0 - Weight) * V2 + Weight * U2Dec, U2Max);

U1Sat := (U1 <= U1Min) OR (U1 >= U1Max);
U2Sat := (U2 <= U2Min) OR (U2 >= U2Max);

// Equivalent controller outputs that would have produced the applied (limited) values
IF Valid THEN
    V1Eq := (1.0 - Weight) * U1 + Weight * (U1 + D12 * U2);
    V2Eq := (1.0 - Weight) * U2 + Weight * (U2 + D21 * U1);
ELSE
    V1Eq := U1;
    V2Eq := U2;
END_IF;
END_FUNCTION_BLOCK
```

Notes on the block:

- The blend is a linear interpolation between the undecoupled and decoupled outputs. At intermediate weights it is not an exact inverse pair, so `V1Eq` and `V2Eq` are approximations during the fade [Inference: the tracking error during the short fade period is small for modest $d_{12}$ and $d_{21}$].
- The check `ABS(Den) > 0.05` rejects nearly singular matrices. Since $Den = 1/\lambda_{11}$, this equals a limit of $|\lambda_{11}| < 20$. Choose the threshold to suit the application. Very large RGA elements indicate an ill-conditioned process where static decoupling is hazardous.
- When the decoupler is disabled, or the gain matrix is invalid, the block passes $v_i$ straight to $u_i$ with the fade, and the PIDs revert to decentralized operation.
- The gains `K11` to `K22` are in consistent engineering units, so $d_{12}$ and $d_{21}$ are dimensionless only if both MVs are in the same unit (here percent). Using MVs with different units requires conversion factors.

#### Structured Text: Two-Zone Program with Decoupling

```iecst
PROGRAM PRG_TwoZoneDecoupling             // Called from a 500 ms cyclic task
VAR
    TT1_PV, TT2_PV     : REAL;            // Zone temperatures [degC]
    TT1_OK, TT2_OK     : BOOL := TRUE;
    Temp1_SP, Temp2_SP : REAL := 150.0;
    CmdAuto            : BOOL;            // TRUE: Auto, FALSE: Manual
    CmdDecouple        : BOOL := TRUE;    // Operator enable for decoupling
    Heater1_Man        : REAL := 30.0;    // Manual outputs [%]
    Heater2_Man        : REAL := 30.0;
    Heater1_Cmd        : REAL;            // Applied outputs [%]
    Heater2_Cmd        : REAL;

    PID_Z1, PID_Z2     : FB_PID;
    Dec                : FB_Decoupler2x2;
    ModeAuto           : BOOL;
    HoldInt1, HoldInt2 : BOOL;
END_VAR

ModeAuto := CmdAuto AND TT1_OK AND TT2_OK;

// Any saturated actuator freezes both integrators (simple, conservative rule)
HoldInt1 := Dec.U1Sat OR Dec.U2Sat;
HoldInt2 := HoldInt1;

PID_Z1(
    PV             := TT1_PV,
    SP             := Temp1_SP,
    Kp             := 2.0,
    Ti             := 90.0,
    Td             := 0.0,
    Ts             := 0.5,
    OutMin         := -50.0,              // wide limits, since final limits act on u
    OutMax         := 150.0,
    ReverseActing  := TRUE,
    TrackEnable    := NOT ModeAuto,
    TrackValue     := Dec.V1Eq,
    HoldIntegrator := HoldInt1);

PID_Z2(
    PV             := TT2_PV,
    SP             := Temp2_SP,
    Kp             := 2.5,
    Ti             := 90.0,
    Td             := 0.0,
    Ts             := 0.5,
    OutMin         := -50.0,
    OutMax         := 150.0,
    ReverseActing  := TRUE,
    TrackEnable    := NOT ModeAuto,
    TrackValue     := Dec.V2Eq,
    HoldIntegrator := HoldInt2);

Dec(
    V1        := PID_Z1.Out,
    V2        := PID_Z2.Out,
    K11       := 1.5,
    K12       := 0.6,
    K21       := 0.5,
    K22       := 1.2,
    Enable    := CmdDecouple AND ModeAuto,
    BlendTime := 20.0,
    U1Min     := 0.0,
    U1Max     := 100.0,
    U2Min     := 0.0,
    U2Max     := 100.0,
    Ts        := 0.5);

IF ModeAuto THEN
    Heater1_Cmd := Dec.U1;
    Heater2_Cmd := Dec.U2;
ELSE
    Heater1_Cmd := LIMIT(0.0, Heater1_Man, 100.0);
    Heater2_Cmd := LIMIT(0.0, Heater2_Man, 100.0);
END_IF;
END_PROGRAM
```

Design notes on this program:

- `FB_PID` is any PID block that provides output limits, a tracking input for bumpless transfer, and anti-windup. Built-in blocks from Siemens, Rockwell, and CODESYS provide equivalents.
- The tracking values come from the decoupler's previous scan, which adds one scan of lag in manual tracking. That is negligible for a 500 ms task and process time constants of tens of seconds.
- In manual, the decoupler is disabled, so `Dec.V1Eq` equals the (limited) $v_1$ passed through. The PID tracks it, and the transfer to auto is bumpless. The fade-in then introduces decoupling gradually.
- The tuning of the PIDs corresponds to the decoupled plant gains (1.5 and 1.2 °C per %). If the decoupler is disabled, the interaction returns, so the PI settings must be acceptable for the interacting plant. Verify both modes on the plant, and detune if needed.
- If one transmitter fails, the whole program drops to manual. A less drastic fallback, such as holding only the affected zone's output and keeping the other zone in auto without decoupling, may be preferable. Define this in the control narrative.

#### Platform-Specific Notes

Instruction names and parameters differ between vendors and firmware versions. Verify the details against the manual for your exact controller and version.

- **Rockwell Automation (Studio 5000 Logix):** There is no dedicated decoupler instruction in the standard instruction set. The decoupler is built from `CPT` (compute) or `MUL`/`ADD` instructions ahead of the output scaling. The enhanced `PIDE` provides tracking and windup status parameters that can be wired to the equivalent-output calculation. Where model predictive control is needed, Rockwell offers separate MPC products. Confirm the current offering in the vendor documentation.
- **Siemens (S7-1200/1500, TIA Portal):** `PID_Compact` is a SISO block, so the decoupler is implemented in a function block in the same cyclic interrupt OB. The controllers can be placed in manual mode with computed manual values for tracking. Multivariable temperature control libraries exist for some applications. Check what the current libraries provide.
- **CODESYS-based controllers:** Use PID blocks from the utility library with the custom decoupler above in a cyclic task. Matrix operations for larger decouplers can be coded with arrays and loops.
- **Other platforms (Mitsubishi, Omron, Beckhoff, and others):** Floating-point arithmetic is sufficient for $2\times2$ and $3\times3$ static decouplers. Larger problems often move to a separate MPC or advanced control server communicating over OPC UA or a similar protocol.

#### Generalizing to $n\times n$

For an $n\times n$ static decoupler, the full inverse is $\mathbf{D} = \mathbf{K}^{-1}\,\mathbf{K}_{diag}$, so $\mathbf{u} = \mathbf{K}^{-1}\mathbf{K}_{diag}\,\mathbf{v}$. In a PLC, precompute and store the matrix offline, or compute it on parameter change. Cautions:

- Matrix inversion at scan time is expensive and should be performed only when the gains change.
- Check the condition number of $\mathbf{K}$. A large value means the decoupler amplifies small errors in the gains.
- Verify that the resulting $\mathbf{u}$ remains within actuator limits for the expected range of $\mathbf{v}$.
- Larger systems are more sensitive to errors, and a partial decoupler or MPC is often preferable.

### Commissioning Procedure

1. **Verify instrumentation and actuators.** Check sensor ranges, valve and heater characteristics, and actuator limits. Valve nonlinearity or stiction undermines decoupling.
2. **Run open-loop tests.** With all loops in manual, step each MV in turn and record all CVs. Fit FOPDT models for all four (or $n^2$) paths. Repeat at more than one operating point.
3. **Compute the gain matrix, RGA, Niederlinski index, and condition number.** Confirm the pairing. Reject pairings with negative relative gains.
4. **Tune the decentralized loops without decoupling.** Use a sequential or detuned approach so that the base system is stable and acceptable as a fallback.
5. **Add the decoupler at reduced strength.** Start with a gain-weighting of about 50 to 70 % of the computed cross terms, test the response, then increase. [Inference: the starting fraction depends on confidence in the model.]
6. **Retune the loops** for the decoupled plant if the performance targets require it.
7. **Test** setpoint changes in each loop in turn, simultaneous setpoint changes, disturbances, and saturation conditions. Check what happens when one actuator reaches its limit.
8. **Test the fallbacks.** Disable the decoupler during operation and confirm that the transition is bumpless and the base loops stay stable.
9. **Document** the gain matrix, pairing, tuning, and fallback procedure in the control narrative.

### Alarms, Interlocks, and Failure Handling

- **Decoupler status indication:** Show on the HMI whether the decoupler is enabled, fading, or disabled because of a bad signal or an invalid matrix.
- **Actuator saturation alarms:** An actuator at its limit for a long time means that the loop cannot meet its setpoint, and the decoupling may be compromised.
- **Cross-loop disturbance monitoring:** Track the correlation between setpoint moves in one loop and PV deviations in the other. Growing cross-disturbance suggests the gain matrix has drifted.
- **Gain-matrix validity checks:** Compare predicted and observed responses, and alarm when the difference persists.
- **Signal quality checks:** Range and rate checks on all PVs. A bad PV in a decoupled system affects both loops, so define a clear fallback (hold, manual, or decoupler off).
- **Independent protection:** Hazardous temperatures, pressures, or levels need independent protection layers, such as a safety instrumented system designed to IEC 61511 and mechanical relief devices where required. A decoupled loop is basic process control and must not be relied upon for hazard protection.
- **Operator interface:** Provide a clear indication of which loops are coordinated, and allow the operator to disable the decoupler and operate the loops independently.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Both loops oscillate together | Strong interaction with aggressive tuning | Detune, apply time-scale separation, or enable decoupling |
| Decoupling makes control worse | Gain matrix wrong, signs wrong, or dynamics mismatch | Re-identify gains; check signs; reduce decoupler weighting; add lead-lag |
| One loop is fine, the other drifts when the first moves | One-way interaction not compensated | Add a partial decoupler for the affected direction |
| Sudden change in output when enabling the decoupler | No fade-in or tracking | Use the blend weight and tracking of equivalent outputs |
| Integrator windup after actuator saturation | Anti-windup acts on decoupler inputs instead of applied outputs | Use equivalent-output tracking |
| Control degrades at a different operating point | Gains vary with operating point | Schedule the gain matrix, or tune conservatively |
| Loop behaves wrongly when the other is in manual | Pairing with an integrity problem (negative relative gain) | Change pairing; add logic to detune or disable loops together |
| Large actuator moves for small setpoint changes | Ill-conditioned gain matrix | Reduce decoupler strength; consider MPC with input weighting |
| Effective gain differs from design | Wrong dependence on whether the other loop is closed | Tune with the other loops closed (sequential tuning) |
| Control quality changes with scan time | Sample time mismatch in the PID or filters | Verify the fixed task period against the configured $T_s$ |

### Common Pitfalls

1. Choosing the pairing by intuition without computing the RGA and checking the Niederlinski index.
2. Pairing on a negative relative gain.
3. Relying on steady-state RGA alone when the dynamics strongly differ.
4. Implementing a decoupler on an ill-conditioned process with an uncertain gain matrix.
5. Applying decoupling without tracking and anti-windup based on the applied outputs.
6. Applying the cross terms to the controller outputs while the actuators saturate, with no priority logic.
7. Mixing units between the manipulated variables without conversion factors.
8. Ignoring the sign of the gains, so the decoupler adds interaction rather than removing it.
9. Retuning loops for the decoupled plant but leaving no acceptable fallback when the decoupler is disabled.
10. Using a decoupler on a process whose gains change strongly with the operating point, without scheduling.
11. Running the loops in a task whose period differs from the configured sample time.
12. Treating the decoupled control system as a safety function instead of providing independent protection.

**Conclusion**

Multivariable processes require attention to interaction, which is quantified by the steady-state gain matrix, the Relative Gain Array, the Niederlinski index, and the condition number. Many applications are handled well by decentralized PID control with sound pairing, sequential tuning, and detuning. Where interaction remains problematic, static or dynamic decouplers allow each loop to be tuned as an independent SISO loop, at the price of dependence on model accuracy and the need for careful anti-windup, tracking, priority, and fallback logic. When constraints, ill-conditioning, or optimization dominate, model predictive control provides a coordinated alternative. Reliable PLC implementations depend on consistent scaling, a fixed task period, equivalent-output tracking for anti-windup, bumpless enabling of the decoupler, and a defined fallback to decentralized control. Behavior varies with the process, instrumentation, and controller platform, so verify the design in simulation or in a controlled commissioning environment before applying it to a live process.

**Related Topics**

- Relative Gain Array analysis and dynamic interaction measures
- Process identification for MIMO systems
- Model predictive control design and tuning
- Valve position control and override (selector) control
- Cascade control and feedforward control
- Split range control
- Dead time compensation and Smith predictor
- Anti-windup methods and bumpless transfer
- Gain scheduling for nonlinear and multimode processes
- Distillation column and boiler control strategies
- Industrial communication for supervisory control (OPC UA)
- Process safety and safety instrumented functions (IEC 61511)