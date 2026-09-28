## Differential Equations for Dynamic Systems


### Role of Differential Equations in Control

A **differential equation** relates a function to its own derivatives, and is the natural mathematical language for describing how physical quantities change over time under the influence of forces, torques, currents, or other driving inputs. This is the mathematical machinery underlying the dynamical systems concept introduced earlier: the evolution rule $\dot{x}(t) = f(x(t), u(t))$ is, in full generality, a differential equation (or a coupled system of them).

$$\dot{x}(t) = f(x(t), u(t), t)$$

### Ordinary Differential Equations (ODEs)

**Key Points**

Control theory deals almost exclusively with **ordinary differential equations (ODEs)** — equations involving derivatives with respect to a single independent variable, time $t$ — as opposed to partial differential equations (PDEs), which involve derivatives with respect to multiple independent variables (used for distributed-parameter systems like heat diffusion across a rod, generally outside the scope of standard lumped-parameter control theory).

**Order** of an ODE is the highest derivative present. **Linearity** of an ODE follows the same superposition criteria already established: a linear ODE has no products of the dependent variable with itself or its derivatives, and no nonlinear functions (sine, square, etc.) applied to them.

### General Form of a Linear ODE

An $n$-th order linear ODE with constant coefficients, describing a SISO system with output $y(t)$ and input $u(t)$:

$$a_n \frac{d^n y}{dt^n} + a_{n-1}\frac{d^{n-1}y}{dt^{n-1}} + \cdots + a_1 \frac{dy}{dt} + a_0 y = b_m \frac{d^m u}{dt^m} + \cdots + b_1 \frac{du}{dt} + b_0 u$$

This single equation is exactly the object converted into the coupled first-order state-space form covered under state variables and state-space thinking, via the substitution $x_1 = y, x_2 = \dot y, \ldots, x_n = y^{(n-1)}$.

### Solving Linear ODEs: Homogeneous and Particular Solutions

**Key Points**

The complete solution to a linear ODE decomposes, by superposition (established formally when covering superposition and linearity properties), into two additive parts:

$$y(t) = y_h(t) + y_p(t)$$

- **Homogeneous solution $y_h(t)$**: The solution to the equation with the input set to zero (the unforced, "natural" response), found by solving the **characteristic equation**.
- **Particular solution $y_p(t)$**: Any solution that satisfies the full equation with the actual input present (the "forced" response).

**The Characteristic Equation**

For the homogeneous case, assume a solution of the form $y_h(t) = Ce^{\lambda t}$. Substituting into the homogeneous ODE and dividing out $Ce^{\lambda t}$ yields the **characteristic equation**:

$$a_n \lambda^n + a_{n-1}\lambda^{n-1} + \cdots + a_1 \lambda + a_0 = 0$$

The roots $\lambda_1, \ldots, \lambda_n$ of this polynomial are the system's **eigenvalues** (equivalently, the poles of the corresponding transfer function), and they entirely determine the character of the natural response:

| Root type | Natural response term | Behavior |
| --- | --- | --- |
| Real, negative ($\lambda < 0$) | $Ce^{\lambda t}$ | Decaying exponential (stable) |
| Real, positive ($\lambda > 0$) | $Ce^{\lambda t}$ | Growing exponential (unstable) |
| Complex pair ($\lambda = \sigma \pm j\omega$) | $Ce^{\sigma t}\cos(\omega t + \phi)$ | Oscillatory, decaying if $\sigma<0$, growing if $\sigma>0$ |
| Repeated real root (multiplicity $k$) | $(C_1 + C_2 t + \cdots + C_k t^{k-1})e^{\lambda t}$ | Polynomial-modulated exponential |

This is the direct mathematical origin of the stability criterion (poles in the left-half s-plane) referenced when comparing continuous-time and discrete-time systems.

### Worked Example: Second-Order Mass-Spring-Damper

**Example**

The mass-spring-damper system introduced under state variables and state-space thinking is governed by:

$$m\ddot{y}(t) + b\dot{y}(t) + ky(t) = 0 \quad \text{(unforced case)}$$

The characteristic equation is $m\lambda^2 + b\lambda + k = 0$, with roots:

$$\lambda_{1,2} = \frac{-b \pm \sqrt{b^2 - 4mk}}{2m}$$

Three qualitatively distinct behaviors emerge depending on the discriminant, directly foreshadowing the **damping ratio** classification central to second-order system response analysis:

- $b^2 > 4mk$: two distinct real negative roots → **overdamped** response (slow, non-oscillatory decay)
- $b^2 = 4mk$: one repeated real root → **critically damped** response (fastest non-oscillatory decay)
- $b^2 < 4mk$: complex conjugate roots with negative real part → **underdamped** response (decaying oscillation)

```mermaid
flowchart TD
    A[Linear ODE: a_n y^n + ... + a_0 y = input terms] --> B[Form characteristic equation]
    B --> C[Find roots / eigenvalues λ]
    C --> D{Root type?}
    D -->|Real negative| E[Decaying exponential - stable]
    D -->|Real positive| F[Growing exponential - unstable]
    D -->|Complex, Re less than 0| G[Decaying oscillation]
    D -->|Complex, Re greater than 0| H[Growing oscillation - unstable]
```

### Finding the Particular Solution

**Key Points**

Common methods for finding $y_p(t)$ given a specific forcing input $u(t)$:

- **Method of undetermined coefficients**: Guess a particular solution of the same functional form as the input (e.g., a constant for a step input, a sinusoid of the same frequency for a sinusoidal input), then solve for the unknown coefficients by substitution.
- **Laplace transform method**: Transform the entire ODE (including initial conditions) into the algebraic $s$-domain, solve for $Y(s)$, then inverse-transform — this is overwhelmingly the preferred method in control engineering practice, since it simultaneously handles the homogeneous and particular solutions and directly produces the transfer function representation.
- **Variation of parameters**: A general technique applicable even when the input doesn't fit a simple guessable form, used to derive the state-space convolution integral $x(t) = e^{At}x(0) + \int_0^t e^{A(t-\tau)}Bu(\tau)\,d\tau$ already introduced under superposition.

### Nonlinear Differential Equations

**Key Points**

Nonlinear ODEs — such as the pendulum equation $\ddot\theta + \frac{g}{L}\sin\theta = 0$ referenced when covering linear vs. nonlinear systems — generally have no closed-form analytical solution. Standard practice is:

- **Linearization** around an equilibrium point (Jacobian/Taylor expansion), yielding a locally valid linear ODE that can be solved by the methods above.
- **Numerical integration**, using methods such as Euler's method, Runge-Kutta (commonly RK4), to simulate the trajectory $x(t)$ approximately when no closed-form solution exists.

**Numerical Integration — Basic Euler Method**

Given $\dot{x} = f(x, u)$ and a small time step $\Delta t$:

$$x[k+1] = x[k] + \Delta t \cdot f(x[k], u[k])$$

This simple update rule is the numerical backbone of most simulation environments (e.g., simulating a robot's nonlinear dynamics in software before hardware deployment), though higher-order methods like RK4 are typically preferred in practice for better accuracy at a given step size, since basic Euler integration accumulates truncation error that compounds over long simulations.

### From ODE to Transfer Function

**Key Points**

Applying the Laplace transform to the general linear ODE (assuming zero initial conditions) converts derivatives into powers of $s$: $\dfrac{d^k y}{dt^k} \to s^k Y(s)$. The ODE:

$$a_n \frac{d^n y}{dt^n} + \cdots + a_0 y = b_m \frac{d^m u}{dt^m} + \cdots + b_0 u$$

becomes the algebraic equation:

$$(a_n s^n + \cdots + a_0)Y(s) = (b_m s^m + \cdots + b_0)U(s)$$

yielding the transfer function:

$$G(s) = \frac{Y(s)}{U(s)} = \frac{b_m s^m + \cdots + b_0}{a_n s^n + \cdots + a_0}$$

This is the direct algebraic bridge between the time-domain differential equation and the frequency-domain transfer function representation used throughout classical block-diagram analysis.

### Relevance to PID and Beyond

Differential equations are the fundamental language in which every physical plant controlled by a PID loop is expressed — deriving a plant's transfer function or state-space model (both prerequisites for rigorous PID tuning, stability analysis, and performance prediction) begins with writing down the governing ODE from first-principles physics (Newton's laws, Kirchhoff's laws, etc.) and then transforming it via Laplace transform or state-variable substitution. The characteristic equation and its roots, introduced here, directly determine the natural response modes that a PID controller's gains are tuned to shape into acceptable rise time, overshoot, and settling behavior.

**Related Topics**

- Laplace transforms and the s-domain
- Characteristic equation, eigenvalues, and pole locations
- Second-order system response (damping ratio, natural frequency)
- Numerical integration methods (Euler, Runge-Kutta)
- Linearization of nonlinear ODEs
- Deriving transfer functions from physical first principles