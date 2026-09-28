## Damped Free Vibration

### Overview

Damped free vibration describes the motion of a mechanical system that, after being disturbed from equilibrium and released, oscillates while continuously losing mechanical energy to a dissipative mechanism such as viscous friction. Unlike free undamped vibration, where amplitude remains constant indefinitely, damped free vibration exhibits amplitude that decays over time, eventually returning the system to rest at equilibrium. The character of this decay — oscillatory or non-oscillatory — depends critically on the relative magnitude of the damping present, characterized by the **damping ratio**.

### Key Points

- Damping is most commonly modeled as **viscous damping**, where the resisting force is proportional to velocity.
- The system's behavior is classified into three regimes: **underdamped**, **critically damped**, and **overdamped**, based on the damping ratio $\zeta$.
- Only the underdamped case produces oscillatory motion; the amplitude of this oscillation decays exponentially.
- The **logarithmic decrement** provides a practical experimental method for determining damping ratio from measured amplitude decay.

### The Physical Model and Equation of Motion

Consider a single degree of freedom (SDOF) system consisting of mass $m$, spring stiffness $k$, and a viscous damper with damping coefficient $c$, connected in parallel between the mass and a fixed support. The damping force is modeled as:

$$F_d = c\dot{x}$$

opposing the direction of velocity. Applying Newton's second law:

$$m\ddot{x} + c\dot{x} + kx = 0$$

This is the general governing differential equation for free vibration of a viscously damped SDOF system.

### Diagram: Damped Spring-Mass System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260">
<text x="260" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Damped Free Vibration System (svg_diagram)</text>

<rect x="40" y="60" width="15" height="150" fill="#555" />
<g stroke="#333" stroke-width="1.5">
<line x1="40" y1="65" x2="30" y2="75" />
<line x1="40" y1="80" x2="30" y2="90" />
<line x1="40" y1="95" x2="30" y2="105" />
<line x1="40" y1="110" x2="30" y2="120" />
<line x1="40" y1="125" x2="30" y2="135" />
<line x1="40" y1="140" x2="30" y2="150" />
<line x1="40" y1="155" x2="30" y2="165" />
<line x1="40" y1="170" x2="30" y2="180" />
<line x1="40" y1="185" x2="30" y2="195" />
</g>

<polyline points="55,100 75,85 95,115 115,85 135,115 155,85 175,115 195,100" fill="none" stroke="black" stroke-width="2.5" />
<text x="120" y="75" font-size="13" text-anchor="middle">k</text>

<line x1="55" y1="170" x2="90" y2="170" stroke="black" stroke-width="2.5" />
<rect x="90" y="155" width="45" height="30" fill="none" stroke="black" stroke-width="2.5" />
<line x1="112" y1="150" x2="112" y2="190" stroke="black" stroke-width="2.5" />
<line x1="135" y1="170" x2="195" y2="170" stroke="black" stroke-width="2.5" />
<text x="115" y="205" font-size="13" text-anchor="middle">c</text>

<rect x="195" y="90" width="90" height="115" fill="#dbe9f7" stroke="black" stroke-width="2" />
<text x="240" y="150" font-size="15" text-anchor="middle" font-weight="bold">m</text>

<line x1="40" y1="210" x2="380" y2="210" stroke="black" stroke-width="2" />

<line x1="240" y1="225" x2="310" y2="225" stroke="red" stroke-width="2" marker-end="url(#arrow4)" />
<text x="275" y="242" font-size="12" fill="red" text-anchor="middle">x(t)</text>
</svg>

### Standard Form and Key Parameters

Dividing the equation of motion by $m$:

$$\ddot{x} + \dfrac{c}{m}\dot{x} + \dfrac{k}{m}x = 0$$

Defining the **undamped natural frequency**:

$$\omega_n = \sqrt{\dfrac{k}{m}}$$

and the **damping ratio**:

$$\zeta = \dfrac{c}{c_c} = \dfrac{c}{2m\omega_n} = \dfrac{c}{2\sqrt{km}}$$

where $c_c = 2m\omega_n = 2\sqrt{km}$ is the **critical damping coefficient**, the equation of motion becomes:

$$\ddot{x} + 2\zeta\omega_n\dot{x} + \omega_n^2 x = 0$$

This dimensionless form is the standard starting point for classifying and solving damped vibration problems.

### Characteristic Equation and Roots

Assuming a solution of the form $x(t) = Ce^{st}$, substitution yields the characteristic equation:

$$s^2 + 2\zeta\omega_n s + \omega_n^2 = 0$$

Solving via the quadratic formula:

$$s_{1,2} = -\zeta\omega_n \pm \omega_n\sqrt{\zeta^2 - 1}$$

The nature of these roots — and therefore the character of the system's response — depends entirely on the value of $\zeta$ relative to 1.

### Case 1: Underdamped System ($\zeta < 1$)

When $\zeta < 1$, the term under the square root is negative, producing complex conjugate roots:

$$s_{1,2} = -\zeta\omega_n \pm i\omega_n\sqrt{1-\zeta^2} = -\zeta\omega_n \pm i\omega_d$$

where $\omega_d = \omega_n\sqrt{1-\zeta^2}$ is the **damped natural frequency**.

The general solution is:

$$x(t) = Xe^{-\zeta\omega_n t}\cos(\omega_d t - \phi)$$

or equivalently, given initial conditions $x(0) = x_0$ and $\dot{x}(0) = v_0$:

$$x(t) = e^{-\zeta\omega_n t}\left[x_0\cos(\omega_d t) + \dfrac{v_0 + \zeta\omega_n x_0}{\omega_d}\sin(\omega_d t)\right]$$

This represents an **oscillatory motion with exponentially decaying amplitude**, the envelope of which is defined by $\pm Xe^{-\zeta\omega_n t}$. This is by far the most commonly encountered case in real mechanical and structural systems, where damping ratios are typically small (often $\zeta < 0.2$).

### Case 2: Critically Damped System ($\zeta = 1$)

When $\zeta = 1$, the characteristic equation has a **repeated real root**:

$$s_{1,2} = -\omega_n$$

The general solution takes the form:

$$x(t) = (A + Bt)e^{-\omega_n t}$$

With initial conditions $x(0) = x_0$, $\dot{x}(0) = v_0$:

$$A = x_0, \qquad B = v_0 + \omega_n x_0$$

Critical damping represents the **boundary condition** between oscillatory and non-oscillatory behavior. Physically, a critically damped system returns to equilibrium in the **shortest possible time without overshooting** — a property exploited in the design of instruments, door closers, and certain suspension and recoil systems where rapid, non-oscillatory settling is desired.

### Case 3: Overdamped System ($\zeta > 1$)

When $\zeta > 1$, the characteristic equation yields two **distinct real, negative roots**:

$$s_{1,2} = -\zeta\omega_n \pm \omega_n\sqrt{\zeta^2 - 1}$$

Both roots are negative, so the general solution is a sum of two decaying exponentials:

$$x(t) = C_1 e^{s_1 t} + C_2 e^{s_2 t}$$

The motion is **non-oscillatory**, and the system returns to equilibrium more slowly than in the critically damped case, since one of the exponential terms decays more gradually than the critically damped rate.

### Comparison of the Three Damping Regimes

| Regime | Damping Ratio | Root Type | Motion Character |
| --- | --- | --- | --- |
| Underdamped | $\zeta < 1$ | Complex conjugate | Oscillatory, exponentially decaying amplitude |
| Critically damped | $\zeta = 1$ | Repeated real | Fastest non-oscillatory return to equilibrium |
| Overdamped | $\zeta > 1$ | Two distinct real (negative) | Non-oscillatory, slower return than critical |

### Diagram: Response Comparison Across Damping Regimes

```mermaid
flowchart TD
    A[Compute damping ratio: zeta = c / (2*sqrt(k*m))] --> B{Compare zeta to 1}
    B -- zeta < 1 --> C[Underdamped: complex conjugate roots]
    B -- zeta = 1 --> D[Critically damped: repeated real root]
    B -- zeta > 1 --> E[Overdamped: two distinct real roots]
    C --> F[Response: exponentially decaying oscillation at omega_d]
    D --> G[Response: fastest non-oscillatory decay, no overshoot]
    E --> H[Response: slower non-oscillatory decay, sum of two exponentials]
```

### Logarithmic Decrement

For an underdamped system, the **logarithmic decrement** $\delta$ quantifies the rate of amplitude decay by comparing successive peak amplitudes separated by one full period of oscillation $T_d = 2\pi/\omega_d$:

$$\delta = \ln\left(\dfrac{x_1}{x_2}\right)$$

where $x_1$ and $x_2$ are two successive peak amplitudes. Since the amplitude envelope decays as $e^{-\zeta\omega_n t}$, this simplifies to:

$$\delta = \zeta\omega_n T_d = \dfrac{2\pi\zeta}{\sqrt{1-\zeta^2}}$$

Solving for the damping ratio in terms of the measured logarithmic decrement:

$$\zeta = \dfrac{\delta}{\sqrt{4\pi^2 + \delta^2}}$$

For **lightly damped systems** ($\zeta \ll 1$), this simplifies further to the useful approximation:

$$\zeta \approx \dfrac{\delta}{2\pi}$$

**For improved accuracy over multiple cycles**, when peaks are hard to distinguish individually or measurement noise is present, the decrement can be computed over $n$ cycles using the amplitude ratio between the first and $(n+1)$-th peaks:

$$\delta = \dfrac{1}{n}\ln\left(\dfrac{x_1}{x_{n+1}}\right)$$

This is a standard and widely used experimental technique for determining damping ratio directly from a recorded free-decay time trace, without needing to know $c$, $k$, or $m$ individually.

### Worked Example: Underdamped System

A system has $m = 10\ \text{kg}$, $k = 4000\ \text{N/m}$, and $c = 40\ \text{N·s/m}$.

**Natural frequency:**

$$\omega_n = \sqrt{\dfrac{4000}{10}} = \sqrt{400} = 20\ \text{rad/s}$$

**Critical damping coefficient:**

$$c_c = 2\sqrt{km} = 2\sqrt{4000 \times 10} = 2\sqrt{40000} = 400\ \text{N·s/m}$$

**Damping ratio:**

$$\zeta = \dfrac{c}{c_c} = \dfrac{40}{400} = 0.1$$

Since $\zeta = 0.1 < 1$, the system is **underdamped**.

**Damped natural frequency:**

$$\omega_d = \omega_n\sqrt{1-\zeta^2} = 20\sqrt{1 - 0.01} = 20\sqrt{0.99} = 19.90\ \text{rad/s}$$

**Logarithmic decrement:**

$$\delta = \dfrac{2\pi(0.1)}{\sqrt{1-0.01}} = \dfrac{0.6283}{0.995} = 0.6315$$

**Amplitude ratio between successive peaks:**

$$\dfrac{x_1}{x_2} = e^{\delta} = e^{0.6315} = 1.881$$

This means each successive oscillation peak is approximately 53% of the amplitude of the previous peak ($1/1.881 \approx 0.532$), illustrating the characteristic rapid geometric decay of amplitude in an underdamped system.

### Worked Example: Critical Damping Coefficient Check

For the same system ($m = 10\ \text{kg}$, $k = 4000\ \text{N/m}$), the value of $c$ required for critical damping is $c_c = 400\ \text{N·s/m}$, as computed above. Any damping coefficient below this value produces underdamped (oscillatory) behavior; any value above it produces overdamped (sluggish, non-oscillatory) behavior.

### Energy Dissipation Perspective

Unlike the undamped case, total mechanical energy in a damped free-vibrating system **decreases monotonically with time**, since the viscous damping force continuously does negative work on the mass:

$$\dfrac{d}{dt}(T + V) = -c\dot{x}^2 \leq 0$$

The rate of energy dissipation is proportional to the square of instantaneous velocity, meaning most energy loss occurs near the equilibrium position (where velocity is highest) rather than near the extremes of displacement.

### Practical Significance of Each Regime

- **Underdamped systems** are typical of most real mechanical structures (bridges, machine frames, vehicle bodies) where some inherent material and structural damping exists, but oscillation is still clearly observable after disturbance.
- **Critically damped systems** are deliberately engineered in applications such as analog measuring instrument movements, some vehicle suspension designs, and door-closing mechanisms, where rapid settling without overshoot is the design objective.
- **Overdamped systems** are used where overshoot must be avoided even at the cost of slower response, such as certain heavy door dampers or specific control system designs prioritizing stability margins over speed.

**[Inference]** The specific choice between critical and overdamped design in engineering practice often involves trade-offs with other system requirements (response time, cost, allowable overshoot) rather than damping ratio alone; the general suitability described above reflects common design intent rather than a universal rule.

### Conclusion

Damped free vibration extends the undamped SDOF model by introducing a velocity-proportional dissipative force, fundamentally altering the long-term behavior of the system from perpetual oscillation to eventual return to rest. The damping ratio $\zeta$ serves as the single controlling parameter that determines whether the system oscillates while decaying (underdamped), returns to rest in minimum time without oscillating (critically damped), or returns to rest more gradually without oscillating (overdamped). The logarithmic decrement provides a direct and practical bridge between analytical theory and experimental measurement, allowing damping ratio to be extracted from observed free-decay behavior in real systems.

**Next Steps**

- Forced vibration with damping and the frequency response (magnification) curve
- Coulomb (dry friction) damping versus viscous damping
- Structural (hysteretic) damping models
- Experimental determination of damping via half-power bandwidth method
- Multi-degree-of-freedom damped systems and modal damping ratios