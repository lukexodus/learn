## Transfer Functions from Differential Equations


### Definition

A **transfer function** $G(s)$ is the ratio of the Laplace transform of a system's output to the Laplace transform of its input, assuming **zero initial conditions**:

$$G(s) = \frac{Y(s)}{U(s)}\bigg|_{\text{zero initial conditions}}$$

This object was introduced conceptually under signals, systems, and block diagrams and derived once already, in brief, under both differential equations for dynamic systems and Laplace transforms and properties. This topic consolidates that derivation into a complete, systematic procedure and works through the full physical-modeling pipeline from first principles to $G(s)$.

### The Zero-Initial-Conditions Convention

**Key Points**

The transfer function characterizes only the system's **forced response** to an input, deliberately excluding the natural response arising from nonzero initial conditions (the $y_h(t)$ term from the homogeneous/particular decomposition established under differential equations for dynamic systems). This is a design choice, not a limitation of the underlying physics: initial-condition effects can always be reintroduced separately using the full Laplace differentiation property $\mathcal{L}\{\dot y\} = sY(s) - y(0)$, but setting $y(0)=0, \dot y(0)=0,$ etc., yields a transfer function that depends only on the system's inherent structure (masses, springs, resistances, inertias) — a property, not a trajectory.

### The Systematic Derivation Procedure

```mermaid
flowchart TD
    A[Physical system] --> B[Apply first-principles laws: Newton, Kirchhoff, etc.]
    B --> C[Obtain linear ODE relating output y_t_ to input u_t_]
    C --> D[Apply Laplace Transform, assume zero initial conditions]
    D --> E[Algebraic equation in s]
    E --> F[Solve for Y_s_ / U_s_]
    F --> G[Transfer function G_s_]
```

### Step 1: Obtain the Governing ODE

**Key Points**

The starting point is always a physical modeling step using domain-specific first-principles laws:

- **Mechanical systems**: Newton's second law, $\sum F = m\ddot{x}$, or its rotational form $\sum \tau = J\ddot\theta$
- **Electrical systems**: Kirchhoff's voltage/current laws combined with component equations ($V=IR$, $V=L\dot I$, $I=C\dot V$)
- **Electromechanical systems**: Combined electrical and mechanical equations coupled through a motor constant (as in the DC motor example introduced under dynamical systems)
- **Thermal/fluid systems**: Heat balance equations, conservation of mass/energy

This produces a linear ODE of the general form already established under differential equations for dynamic systems:

$$a_n\frac{d^ny}{dt^n} + \cdots + a_1\dot{y} + a_0y = b_m\frac{d^mu}{dt^m} + \cdots + b_1\dot{u} + b_0u$$

### Step 2: Apply the Laplace Transform

**Key Points**

Using the differentiation property established under Laplace transforms and properties, with all initial conditions set to zero:

$$\frac{d^ky}{dt^k} \longrightarrow s^kY(s), \qquad \frac{d^ku}{dt^k} \longrightarrow s^kU(s)$$

Substituting term-by-term converts the ODE into a purely algebraic equation in $s$.

### Step 3: Solve for the Ratio Y(s)/U(s)

**Key Points**

Collecting all $Y(s)$ terms on one side and all $U(s)$ terms on the other yields the general transfer function form:

$$G(s) = \frac{Y(s)}{U(s)} = \frac{b_ms^m + b_{m-1}s^{m-1} + \cdots + b_0}{a_ns^n + a_{n-1}s^{n-1} + \cdots + a_0}$$

**Key Points on structure**:

- The denominator polynomial is exactly the **characteristic polynomial** established under differential equations for dynamic systems; its roots are the system **poles**, identical to the eigenvalues of the equivalent state matrix $A$ (per linear algebra for control).
- The numerator's roots are the system **zeros**.
- For a physically realizable system, $n \geq m$ (a **proper** transfer function); if $n > m$ strictly, it is **strictly proper**.

### Worked Example 1: Mechanical — Mass-Spring-Damper

**Example**

Starting from Newton's second law applied to the mass-spring-damper system (already used as a running example under state variables and differential equations topics):

$$m\ddot{y}(t) + b\dot{y}(t) + ky(t) = u(t)$$

Apply the Laplace transform with zero initial conditions:

$$ms^2Y(s) + bsY(s) + kY(s) = U(s)$$



$$(ms^2+bs+k)Y(s) = U(s)$$



$$G(s) = \frac{Y(s)}{U(s)} = \frac{1}{ms^2+bs+k}$$

This is a strictly proper, second-order transfer function whose denominator is identical to the characteristic equation $m\lambda^2+b\lambda+k=0$ solved directly under differential equations for dynamic systems, confirming the pole/eigenvalue/characteristic-root equivalence once more in the transfer-function context.

### Worked Example 2: Electrical — RLC Circuit

**Example**

Consider a series RLC circuit with input voltage $v(t)$ and output the capacitor voltage $v_C(t)$. Kirchhoff's voltage law gives:

$$L\frac{di(t)}{dt} + Ri(t) + v_C(t) = v(t), \qquad i(t) = C\frac{dv_C(t)}{dt}$$

Substituting $i(t) = C\dot v_C(t)$:

$$LC\ddot{v}_C(t) + RC\dot{v}_C(t) + v_C(t) = v(t)$$

Laplace transform with zero initial conditions:

$$LCs^2V_C(s) + RCsV_C(s) + V_C(s) = V(s)$$



$$G(s) = \frac{V_C(s)}{V(s)} = \frac{1}{LCs^2+RCs+1}$$

This transfer function has the identical mathematical structure to the mechanical mass-spring-damper example above — a direct illustration of the **electromechanical analogy**, where mass $\leftrightarrow$ inductance, damping $\leftrightarrow$ resistance, and spring stiffness $\leftrightarrow$ inverse capacitance, [Inference — the analogy is a well-established modeling convenience rather than a physical identity, useful because it lets identical mathematical tools and intuitions transfer between mechanical and electrical domain problems].

### Worked Example 3: Electromechanical — DC Motor

**Example**

Recall the coupled DC motor equations introduced under dynamical systems:

$$J\dot{\omega}(t) + b\,\omega(t) = K\,i(t)$$



$$L\dot{i}(t) + R\,i(t) = v(t) - K\,\omega(t)$$

Applying the Laplace transform to both (zero initial conditions):

$$(Js+b)\Omega(s) = K\,I(s) \quad \Rightarrow \quad I(s) = \frac{(Js+b)\Omega(s)}{K}$$



$$(Ls+R)I(s) = V(s) - K\Omega(s)$$

Substituting the first equation into the second to eliminate $I(s)$:

$$(Ls+R)\frac{(Js+b)\Omega(s)}{K} = V(s) - K\Omega(s)$$



$$(Ls+R)(Js+b)\Omega(s) + K^2\Omega(s) = KV(s)$$



$$G(s) = \frac{\Omega(s)}{V(s)} = \frac{K}{(Ls+R)(Js+b)+K^2}$$

This demonstrates the **elimination technique** for multi-equation systems: when a physical model naturally produces two or more coupled ODEs (here, electrical and mechanical), each is Laplace-transformed separately, and algebraic substitution eliminates the intermediate variable ($I(s)$, the armature current) to yield a single input-output transfer function from voltage $V(s)$ to angular velocity $\Omega(s)$.

### Visualizing the Multi-Equation Elimination Process

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220" font-family="sans-serif">
<text x="350" y="20" font-size="14" font-weight="bold" text-anchor="middle">Eliminating Intermediate Variables (svg_diagram)</text>
<rect x="40" y="50" width="180" height="50" fill="none" stroke="black" />
<text x="130" y="80" font-size="11" text-anchor="middle">Electrical ODE</text>
<text x="130" y="45" font-size="10" text-anchor="middle">involves I(s), Ω(s)</text>
<rect x="40" y="130" width="180" height="50" fill="none" stroke="black" />
<text x="130" y="160" font-size="11" text-anchor="middle">Mechanical ODE</text>
<text x="130" y="125" font-size="10" text-anchor="middle">involves I(s), Ω(s)</text>
<line x1="220" y1="75" x2="320" y2="100" stroke="black" marker-end="url(#el)" />
<line x1="220" y1="155" x2="320" y2="110" stroke="black" marker-end="url(#el)" />
<rect x="320" y="80" width="180" height="50" fill="none" stroke="black" />
<text x="410" y="110" font-size="11" text-anchor="middle">Eliminate I(s)</text>
<line x1="500" y1="105" x2="580" y2="105" stroke="black" marker-end="url(#el)" />
<rect x="580" y="80" width="90" height="50" fill="none" stroke="black" />
<text x="625" y="110" font-size="11" text-anchor="middle">G(s)</text>

</svg>

### Deriving Transfer Functions from State-Space Form

**Key Points**

If a state-space model $\dot{x}=Ax+Bu$, $y=Cx+Du$ is already available (from state variables and state-space thinking), the equivalent transfer function is obtained directly via:

$$G(s) = C(sI-A)^{-1}B + D$$

This provides a second, purely matrix-algebraic route to the transfer function, entirely bypassing the ODE derivation shown above — useful for MIMO systems or when the state-space form was the natural starting point (e.g., from a linearized nonlinear model).

### Common Pitfalls

**Key Points**

- **Forgetting zero initial conditions**: Applying the Laplace transform without setting initial conditions to zero produces extra terms that do not belong in the transfer function proper (they represent the separate zero-input response, per the decomposition established under linear algebra for control).
- **Sign errors in Kirchhoff/Newton bookkeeping**: A single sign error in force/voltage balance propagates through the entire derivation, typically producing an unstable-looking transfer function (a positive-real-part pole) for a system that is physically stable.
- **Non-minimal realizations**: Direct substitution in coupled-equation systems (as in the DC motor example) can occasionally introduce common factors between numerator and denominator that cancel; the resulting canceled-form $G(s)$ is the standard input-output transfer function, but if intermediate variables need to be recovered, the original uncancelled equations must be kept.

### Relevance to PID and Beyond

Deriving a plant's transfer function $G(s)$ from its governing physical differential equations is the essential first practical step in any classical PID design workflow: the resulting $G(s)$ is what gets placed in the forward path of the feedback block diagram (established under signals, systems, and block diagrams), combined algebraically with the PID controller $C(s)$ to form the closed-loop transfer function, and analyzed via root locus, Bode, or direct pole placement to select $K_p$, $K_i$, $K_d$. Every subsequent controller-design technique in classical control assumes this derivation has already been performed correctly for the physical plant under study.

**Related Topics**

- State-space to transfer function conversion
- Block diagram reduction and closed-loop transfer functions
- Poles, zeros, and characteristic polynomial
- Electromechanical and electrical-mechanical analogies
- PID controller transfer function combination
- Root locus and Bode-based controller design