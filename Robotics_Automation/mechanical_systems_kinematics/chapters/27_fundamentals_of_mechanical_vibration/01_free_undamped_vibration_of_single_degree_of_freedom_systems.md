## Free Undamped Vibration of Single Degree of Freedom Systems

### Overview

Free undamped vibration describes the motion of a mechanical system that, once displaced from its equilibrium position and released, oscillates indefinitely under the action of a restoring force alone, with no external excitation and no energy-dissipating (damping) mechanism. A single degree of freedom (SDOF) system is one whose configuration at any instant can be completely described by a single independent coordinate. This idealized model forms the foundation for understanding natural frequency, mode shape, and the general behavior of more complex multi-degree-of-freedom and continuous vibrating systems.

### Key Points

- A free undamped SDOF system oscillates at a single characteristic frequency called the **natural frequency**, determined solely by the system's mass and stiffness.
- The motion is **simple harmonic**, meaning displacement varies sinusoidally with time.
- Total mechanical energy (kinetic + potential) remains constant throughout the motion, since no damping is present to dissipate energy.
- The amplitude and phase of oscillation depend on the initial conditions (initial displacement and initial velocity), while the natural frequency does not.

### The Physical Model

The canonical free undamped SDOF system consists of a mass $m$ attached to a linear spring of stiffness $k$, constrained to move along a single axis, resting on a frictionless surface (or equivalently, suspended vertically with gravity balanced by static spring deflection).

### Diagram: Spring-Mass System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">
<text x="250" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Free Undamped Spring-Mass System (svg_diagram)</text>

<rect x="40" y="80" width="15" height="120" fill="#555" />
<line x1="40" y1="80" x2="40" y2="200" stroke="black" stroke-width="2" />
<g stroke="#333" stroke-width="1.5">
<line x1="40" y1="85" x2="30" y2="95" />
<line x1="40" y1="100" x2="30" y2="110" />
<line x1="40" y1="115" x2="30" y2="125" />
<line x1="40" y1="130" x2="30" y2="140" />
<line x1="40" y1="145" x2="30" y2="155" />
<line x1="40" y1="160" x2="30" y2="170" />
<line x1="40" y1="175" x2="30" y2="185" />
</g>

<polyline points="55,140 75,120 95,160 115,120 135,160 155,120 175,160 195,140" fill="none" stroke="black" stroke-width="2.5" />
<text x="120" y="105" font-size="13" text-anchor="middle">k</text>

<rect x="195" y="105" width="80" height="70" fill="#dbe9f7" stroke="black" stroke-width="2" />
<text x="235" y="145" font-size="15" text-anchor="middle" font-weight="bold">m</text>

<line x1="40" y1="200" x2="400" y2="200" stroke="black" stroke-width="2" />
<g stroke="#333" stroke-width="1.2">
<line x1="50" y1="200" x2="40" y2="212" />
<line x1="80" y1="200" x2="70" y2="212" />
<line x1="110" y1="200" x2="100" y2="212" />
<line x1="140" y1="200" x2="130" y2="212" />
<line x1="170" y1="200" x2="160" y2="212" />
</g>

<line x1="235" y1="220" x2="300" y2="220" stroke="red" stroke-width="2" marker-end="url(#arrow3)" />
<text x="265" y="238" font-size="12" fill="red" text-anchor="middle">x(t)</text>
</svg>

### Derivation of the Equation of Motion

Applying **Newton's second law** to the mass, with $x(t)$ measured as displacement from the static equilibrium position (positive in the direction of assumed motion), the only horizontal force acting is the spring restoring force $-kx$ (negative because it opposes displacement):

$$m\ddot{x} = -kx$$

Rearranging into standard form:

$$m\ddot{x} + kx = 0$$



$$\ddot{x} + \dfrac{k}{m}x = 0$$

This is a second-order, linear, homogeneous ordinary differential equation with constant coefficients.

### Natural Frequency

Defining the **natural circular (angular) frequency**:

$$\omega_n = \sqrt{\dfrac{k}{m}} \quad \text{(rad/s)}$$

the equation of motion simplifies to:

$$\ddot{x} + \omega_n^2 x = 0$$

The natural frequency in **Hertz (cycles per second)** is:

$$f_n = \dfrac{\omega_n}{2\pi} = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}} \quad \text{(Hz)}$$

and the corresponding **natural period** (time for one complete oscillation) is:

$$T_n = \dfrac{1}{f_n} = 2\pi\sqrt{\dfrac{m}{k}} \quad \text{(s)}$$

### General Solution

The general solution to the governing differential equation is:

$$x(t) = A\cos(\omega_n t) + B\sin(\omega_n t)$$

Equivalently, this can be expressed in **amplitude-phase form**:

$$x(t) = X\cos(\omega_n t - \phi)$$

where the amplitude $X$ and phase angle $\phi$ are related to $A$ and $B$ by:

$$X = \sqrt{A^2 + B^2}, \qquad \phi = \tan^{-1}\left(\dfrac{B}{A}\right)$$

### Application of Initial Conditions

Given initial displacement $x(0) = x_0$ and initial velocity $\dot{x}(0) = v_0$, the constants are determined as:

$$A = x_0$$



$$\dot{x}(t) = -A\omega_n\sin(\omega_n t) + B\omega_n\cos(\omega_n t)$$



$$\dot{x}(0) = B\omega_n = v_0 \quad \Rightarrow \quad B = \dfrac{v_0}{\omega_n}$$

Substituting back gives the complete time-domain solution:

$$x(t) = x_0\cos(\omega_n t) + \dfrac{v_0}{\omega_n}\sin(\omega_n t)$$

with resulting amplitude and phase:

$$X = \sqrt{x_0^2 + \left(\dfrac{v_0}{\omega_n}\right)^2}, \qquad \phi = \tan^{-1}\left(\dfrac{v_0}{x_0\omega_n}\right)$$

### Velocity and Acceleration

Differentiating the displacement expression successively:

$$\dot{x}(t) = -X\omega_n\sin(\omega_n t - \phi)$$



$$\ddot{x}(t) = -X\omega_n^2\cos(\omega_n t - \phi) = -\omega_n^2 x(t)$$

This last relationship — acceleration proportional to and directed opposite to displacement — is the defining characteristic of **simple harmonic motion**.

### Alternative Derivation: Energy Method

For conservative (non-dissipative) systems, the equation of motion can also be derived using conservation of total mechanical energy. The kinetic energy and potential (spring) energy are:

$$T = \dfrac{1}{2}m\dot{x}^2, \qquad V = \dfrac{1}{2}kx^2$$

Since total energy $T + V$ is constant for free undamped vibration:

$$\dfrac{d}{dt}(T + V) = 0$$



$$m\dot{x}\ddot{x} + kx\dot{x} = 0$$

Dividing through by $\dot{x}$ (assuming $\dot{x} \neq 0$):

$$m\ddot{x} + kx = 0$$

This confirms the same governing equation obtained from Newton's second law, and is particularly useful for systems where direct force summation is cumbersome (e.g., systems with rigid-body rotation or complex kinematic constraints), where **Lagrange's equation** or the **Rayleigh energy method** is often preferred.

### Equivalent Stiffness for Common Configurations

| Configuration | Equivalent Stiffness $k_{eq}$ |
| --- | --- |
| Springs in series ($k_1, k_2$) | $\dfrac{1}{k_{eq}} = \dfrac{1}{k_1} + \dfrac{1}{k_2}$ |
| Springs in parallel ($k_1, k_2$) | $k_{eq} = k_1 + k_2$ |
| Simple cantilever beam, end load | $k_{eq} = \dfrac{3EI}{L^3}$ |
| Simply supported beam, center load | $k_{eq} = \dfrac{48EI}{L^3}$ |
| Torsional shaft | $k_{eq} = \dfrac{GJ}{L}$ (torsional stiffness) |

where $E$ = modulus of elasticity, $I$ = area moment of inertia, $L$ = length, $G$ = shear modulus, $J$ = polar moment of inertia.

**Note:** [Unverified] The exact numerical coefficients for beam stiffness formulas (e.g., 3 and 48) are standard results from Euler-Bernoulli beam theory under idealized boundary conditions; deviations occur with different support conditions, distributed loading, or shear deformation effects in short/deep beams.

### Torsional Free Undamped Vibration

For rotational SDOF systems (e.g., a disk of mass moment of inertia $J_0$ mounted on a shaft of torsional stiffness $k_t$), the analogous equation of motion is:

$$J_0\ddot{\theta} + k_t\theta = 0$$

with natural frequency:

$$\omega_n = \sqrt{\dfrac{k_t}{J_0}}$$

This is mathematically identical in form to the translational case, with mass $m \rightarrow J_0$, stiffness $k \rightarrow k_t$, and displacement $x \rightarrow \theta$ (angular displacement).

### Effect of Gravity on Vertical Spring-Mass Systems

For a mass suspended vertically from a spring, gravity introduces a **static deflection** $\delta_{st} = mg/k$ at equilibrium. When motion is measured from this new static equilibrium position (rather than the spring's unstretched length), the gravitational term cancels with the static spring force, and the equation of motion retains the same form:

$$m\ddot{x} + kx = 0$$

This confirms that natural frequency is unaffected by orientation (horizontal or vertical) as long as displacement is measured from the true static equilibrium position — a critical and frequently tested conceptual point.

### Phase Plane Representation

The state of a free undamped SDOF system can be visualized on a **phase plane** (displacement vs. velocity/$\omega_n$), where the trajectory forms a closed ellipse (or circle, with appropriate scaling), reflecting the periodic, non-decaying nature of the motion:

$$\left(\dfrac{x}{X}\right)^2 + \left(\dfrac{\dot{x}}{X\omega_n}\right)^2 = 1$$

This closed-loop trajectory is a direct geometric consequence of constant total energy in the undamped case.

### Diagram: System Behavior Flow

```mermaid
flowchart TD
    A[Identify SDOF system: mass m and stiffness k] --> B[Apply Newton's Second Law or Energy Method]
    B --> C[Derive equation of motion: m*x_ddot + k*x = 0]
    C --> D[Compute natural frequency: omega_n = sqrt(k/m)]
    D --> E[Apply initial conditions x0 and v0]
    E --> F[Obtain time response: x(t) = X*cos(omega_n*t - phi)]
    F --> G[System oscillates indefinitely at constant amplitude X]
    G --> H[Total energy T + V remains constant at all times]
```

### Worked Example

A mass of $m = 5\ \text{kg}$ is attached to a spring of stiffness $k = 2000\ \text{N/m}$. It is displaced $x_0 = 0.05\ \text{m}$ from equilibrium and released from rest ($v_0 = 0$).

**Natural frequency:**

$$\omega_n = \sqrt{\dfrac{2000}{5}} = \sqrt{400} = 20\ \text{rad/s}$$



$$f_n = \dfrac{20}{2\pi} = 3.183\ \text{Hz}$$



$$T_n = \dfrac{1}{3.183} = 0.314\ \text{s}$$

**Since $v_0 = 0$:** $B = 0$, so the response simplifies to:

$$x(t) = 0.05\cos(20t) \ \text{m}$$

**Maximum velocity** (at $x = 0$):

$$\dot{x}_{max} = X\omega_n = 0.05 \times 20 = 1.0\ \text{m/s}$$

**Maximum acceleration** (at maximum displacement):

$$\ddot{x}_{max} = X\omega_n^2 = 0.05 \times 400 = 20\ \text{m/s}^2$$

### Common Pitfalls and Clarifications

- **Natural frequency is independent of amplitude and initial conditions** — a frequently misunderstood point; $x_0$ and $v_0$ affect only $X$ and $\phi$, never $\omega_n$.
- **"Undamped" does not mean "unforced" alone** — free vibration specifically means no external forcing function is applied after the initial disturbance; damping refers separately to the absence of energy dissipation (friction, drag, material hysteresis).
- **Units consistency**: $k$ in N/m and $m$ in kg yield $\omega_n$ in rad/s directly; care must be taken when stiffness is given in alternate units (e.g., N/mm) requiring conversion before use.

### Conclusion

Free undamped vibration of a single degree of freedom system is characterized entirely by its natural frequency $\omega_n = \sqrt{k/m}$, with the resulting motion being perfectly sinusoidal and persisting indefinitely at constant amplitude, since no mechanism exists to dissipate the system's initial mechanical energy. This idealized case, while not physically realizable in the strictest sense (all real systems possess some damping), provides the essential conceptual and mathematical foundation — natural frequency, simple harmonic response, and energy conservation — upon which damped vibration, forced vibration, and multi-degree-of-freedom vibration analysis are subsequently built.

**Next Steps**

- Free damped vibration of single degree of freedom systems (viscous damping, damping ratio, logarithmic decrement)
- Forced vibration and resonance in SDOF systems
- Multi-degree-of-freedom systems and normal modes
- Rayleigh's energy method for estimating natural frequency
- Torsional vibration of shafts and rotating machinery