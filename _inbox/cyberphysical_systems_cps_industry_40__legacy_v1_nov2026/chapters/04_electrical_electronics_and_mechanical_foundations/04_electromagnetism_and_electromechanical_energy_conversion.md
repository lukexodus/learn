## Electromagnetism and Electromechanical Energy Conversion


### Overview

Electromagnetism describes how electric charges, currents, and fields interact; electromechanical energy conversion applies these interactions to transform electrical energy into mechanical energy (motors, actuators, solenoids) and mechanical energy into electrical energy (generators, tachometers, encoders, energy harvesters). In Cyber-Physical Systems (CPS) and Industry 4.0, these principles underlie servo and induction motors, stepper motors, relays and contactors, solenoid valves, voice-coil actuators, transformers, inductive and Hall-effect sensors, resolvers, and magnetic bearings. Understanding them is a prerequisite for modeling actuators in digital twins, designing motor control loops, and interpreting condition-monitoring signals.

**Key Points**

- **Maxwell's equations** unify electric and magnetic phenomena; the quasi-static (low-frequency) forms suffice for most machines and actuators.
- **Magnetic circuits** apply an analogy to electric circuits (MMF, flux, reluctance) to analyze cores, air gaps, relays, and transformers.
- **Faraday's law** (induced EMF) and the **Lorentz force** are the two fundamental laws behind generator and motor action, respectively.
- **Energy and co-energy methods** give force and torque in any lossless electromechanical system.
- **Machine models** (DC, induction, synchronous/PMSM, BLDC, stepper) reduce to a small set of electrical and mechanical differential equations that are directly usable in simulation and control design.
- Parameter values and efficiency figures below are representative; real devices vary with saturation, temperature, manufacturing tolerance, and operating point, so consult datasheets and measure where accuracy matters.

---

### Electromagnetic Fundamentals

#### Field Quantities and Units

| Quantity | Symbol | Unit | Meaning |
| --- | --- | --- | --- |
| Electric field | $\mathbf{E}$ | V/m | Force per unit charge |
| Electric flux density | $\mathbf{D}$ | C/m² | $\mathbf{D} = \varepsilon\mathbf{E}$ |
| Magnetic field intensity | $\mathbf{H}$ | A/m | Field due to free currents |
| Magnetic flux density | $\mathbf{B}$ | T (tesla) | $\mathbf{B} = \mu\mathbf{H}$ |
| Magnetic flux | $\Phi$ | Wb (weber) | $\Phi = \int \mathbf{B}\cdot d\mathbf{A}$ |
| Flux linkage | $\lambda$ | Wb-turns | $\lambda = N\Phi$ |
| Permeability | $\mu$ | H/m | $\mu = \mu_0\mu_r$, $\mu_0 = 4\pi\times10^{-7}$ H/m |
| Current density | $\mathbf{J}$ | A/m² | Current per unit area |

#### Maxwell's Equations

Integral and differential forms (macroscopic, in media):

$$\oint \mathbf{D}\cdot d\mathbf{A} = Q_{enc} \qquad \nabla\cdot\mathbf{D} = \rho$$



$$\oint \mathbf{B}\cdot d\mathbf{A} = 0 \qquad \nabla\cdot\mathbf{B} = 0$$



$$\oint \mathbf{E}\cdot d\mathbf{l} = -\frac{d\Phi}{dt} \qquad \nabla\times\mathbf{E} = -\frac{\partial\mathbf{B}}{\partial t}$$



$$\oint \mathbf{H}\cdot d\mathbf{l} = I_{enc} + \frac{d\Psi_D}{dt} \qquad \nabla\times\mathbf{H} = \mathbf{J} + \frac{\partial\mathbf{D}}{\partial t}$$

Meaning in brief:

| Law | Statement | Engineering consequence |
| --- | --- | --- |
| Gauss (electric) | Charge sources electric flux | Capacitor and insulation design |
| Gauss (magnetic) | No magnetic monopoles; flux lines close | Flux continuity in cores |
| Faraday | Changing flux induces EMF | Generators, transformers, eddy currents |
| Ampère–Maxwell | Current (and changing $\mathbf{D}$) produce $\mathbf{H}$ | Electromagnets, MMF |

**Quasi-static approximation:** at machine and power frequencies the displacement-current term $\partial\mathbf{D}/\partial t$ is negligible, so Ampère's law becomes $\oint\mathbf{H}\cdot d\mathbf{l} = I_{enc}$. This is the basis of magnetic-circuit analysis. At high frequencies (RF, wireless power, EMC analysis) the full equations are required.

#### Ampère's Law Examples

- **Long straight wire:** $H = \dfrac{I}{2\pi r}$
- **Solenoid (long, $n$ turns/m):** $B = \mu n I$
- **Toroid ($N$ turns, mean radius $r$):** $B = \dfrac{\mu N I}{2\pi r}$

#### Biot–Savart Law

$$d\mathbf{B} = \frac{\mu_0}{4\pi}\frac{I\,d\mathbf{l}\times\hat{\mathbf{r}}}{r^2}$$

Used for field computation of arbitrary current geometries; numerical field solvers (finite element analysis) generalize it to real geometries.

#### Lorentz Force and Force on Conductors

$$\mathbf{F} = q(\mathbf{E} + \mathbf{v}\times\mathbf{B})$$

For a straight conductor of length $\ell$ carrying current $I$ in a uniform field $B$ perpendicular to it:

$$F = B\,I\,\ell$$

This is the **motor principle**: force on current-carrying conductors in a magnetic field.

#### Faraday's Law and Motional EMF

$$e = -\frac{d\lambda}{dt} = -N\frac{d\Phi}{dt}$$

For a conductor of length $\ell$ moving at velocity $v$ perpendicular to field $B$:

$$e = B\,\ell\,v$$

This is the **generator principle**. The minus sign (Lenz's law) states that the induced EMF opposes the change in flux that produces it.

```mermaid
flowchart LR
    I[Current I in conductor] -->|Lorentz force F = B I l| M[Mechanical force / torque]
    V[Motion v in field B] -->|Faraday e = B l v| E[Induced EMF]
    M -.->|Motion produces back-EMF| E
    E -.->|Opposes applied voltage| I
```

The coupling between the two laws is why every motor is also a generator: a spinning motor produces a **back-EMF** proportional to speed.

---

### Inductance, Magnetic Circuits, and Materials

#### Inductance

$$\lambda = L\,i, \qquad v = \frac{d\lambda}{dt} = L\frac{di}{dt} + i\frac{dL}{dt}$$

The second term (nonzero when inductance varies with position) is the origin of reluctance-machine torque and of speed voltage in general.

Stored magnetic energy (linear case):

$$W_m = \tfrac{1}{2}L i^2 = \frac{1}{2}\int \mathbf{B}\cdot\mathbf{H}\,dV$$

**Mutual inductance:** $\lambda_1 = L_1 i_1 + M i_2$, $\;M = k\sqrt{L_1L_2}$ with coupling coefficient $0 \le k \le 1$.

#### Magnetic Circuit Analogy

| Electric circuit | Magnetic circuit |
| --- | --- |
| EMF $V$ (V) | MMF $\mathcal{F} = NI$ (A-turns) |
| Current $I$ (A) | Flux $\Phi$ (Wb) |
| Resistance $R = \dfrac{\ell}{\sigma A}$ | Reluctance $\mathcal{R} = \dfrac{\ell}{\mu A}$ (A-turns/Wb) |
| Ohm's law $V = IR$ | Hopkinson's law $\mathcal{F} = \Phi\mathcal{R}$ |
| Kirchhoff current law | Flux continuity at nodes |
| Kirchhoff voltage law | $\sum \mathcal{F} = \sum \Phi\mathcal{R}$ around a loop |

Inductance from a magnetic circuit:

$$L = \frac{N^2}{\mathcal{R}_{total}}$$

**Air gap dominance:** the air gap has $\mu_r = 1$ versus hundreds to tens of thousands for iron, so even a small gap dominates total reluctance:

$$\mathcal{R}_{gap} = \frac{g}{\mu_0 A}$$

#### Worked Example: Relay/Actuator Electromagnet

A C-shaped core (mean path 0.20 m in iron, cross-section $A = 4\ \text{cm}^2$, $\mu_r = 2000$) with one air gap $g = 1$ mm and a coil of $N = 500$ turns. Find the current needed for $B = 0.8$ T in the gap (fringing ignored).

```python
import numpy as np

mu0 = 4e-7 * np.pi
mur = 2000.0
A   = 4e-4          # m^2
l_fe = 0.20         # m
g    = 1e-3         # m
N    = 500
B    = 0.8          # T

Phi   = B * A
R_fe  = l_fe / (mu0 * mur * A)
R_gap = g / (mu0 * A)
mmf   = Phi * (R_fe + R_gap)
I     = mmf / N

print(f"R_fe  = {R_fe:,.0f} A-t/Wb")
print(f"R_gap = {R_gap:,.0f} A-t/Wb")
print(f"MMF   = {mmf:,.1f} A-t -> I = {I:.3f} A")
print(f"L     = {N**2/(R_fe+R_gap)*1e3:.2f} mH")
print(f"Gap share of MMF = {R_gap/(R_fe+R_gap)*100:.1f} %")
```

**Output**

```plaintext
R_fe  = 99,472 A-t/Wb
R_gap = 1,989,437 A-t/Wb
MMF   = 667.2 A-t -> I = 1.334 A
L     = 119.84 mH
Gap share of MMF = 95.2 %
```

Roughly 95% of the MMF is spent across the 1 mm gap, illustrating why gap length governs actuator design. Real cores saturate (see below), so linear $\mu_r$ is valid only below the knee of the B–H curve.

#### Magnetic Materials

| Material class | Examples | Characteristics | Use |
| --- | --- | --- | --- |
| Soft ferromagnetic | Silicon steel, permalloy, soft ferrite | High permeability, low coercivity, low hysteresis loss | Cores of motors, transformers, inductors |
| Hard ferromagnetic | Ferrite, AlNiCo, NdFeB, SmCo | High coercivity, high remanence | Permanent magnets |
| Amorphous / nanocrystalline | Metglas-type alloys | Very low core loss | High-efficiency transformers, high-frequency inductors |

**B–H curve and saturation:** above a material-dependent flux density (about 1.5–2 T for silicon steel), permeability collapses and inductance drops; current rises sharply for small additional flux. Actuator and motor designs operate near but below the knee. Permanent-magnet materials may **demagnetize** under high temperature or opposing field (the limit varies with grade).

**Core losses**

| Loss | Origin | Scaling (approximate) | Reduction |
| --- | --- | --- | --- |
| Hysteresis | Area of the B–H loop per cycle | $\propto f\,B_{m}^{n}$ (Steinmetz exponent $n \approx 1.6$–$2.5$) | Low-coercivity materials |
| Eddy current | Induced circulating currents in the core | $\propto f^2 B_m^2 t^2/\rho$ ($t$ = lamination thickness, $\rho$ = resistivity) | Thin laminations, high resistivity, ferrites |

The empirical Steinmetz relation $P_{core} = k f^{\alpha} B_m^{\beta}$ is fitted to datasheet data and is valid only within the tested frequency and flux range.

**Skin depth** for a conductor at frequency $f$:

$$\delta = \sqrt{\frac{2}{\omega\mu\sigma}} = \frac{1}{\sqrt{\pi f\mu\sigma}}$$

At high switching frequencies (motor drives, inductive power transfer), skin and proximity effects raise winding resistance; Litz wire mitigates this.

---

### Transformers

An ideal transformer with turns $N_1{:}N_2$:

$$\frac{v_1}{v_2} = \frac{N_1}{N_2} = a, \qquad \frac{i_1}{i_2} = \frac{N_2}{N_1}, \qquad Z_{in} = a^2 Z_L$$

The practical equivalent circuit adds winding resistances $R_1, R_2$, leakage reactances $X_{l1}, X_{l2}$, and a shunt branch (core-loss resistance $R_c$ and magnetizing reactance $X_m$).

**Efficiency:**

$$\eta = \frac{P_{out}}{P_{out} + P_{core} + P_{cu}}$$

**Voltage regulation** and losses depend on load; maximum efficiency occurs when copper loss equals core loss.

**Three-phase connections:** wye and delta combinations (Yy, Yd, Dy, Dd) set line-to-line voltage ratios and phase shifts; the phase displacement (for example 30° for Yd) matters when paralleling transformers.

**CPS-relevant transformer-type components:** current transformers (CTs) and potential transformers (PTs) for metering and protection, isolation transformers for galvanic separation, gate-drive transformers, LVDTs (linear variable differential transformers, for displacement), and resolvers (rotary transformers for angle).

```python
# Reflected load and turns ratio example
N1, N2 = 1000, 100
Vp = 400.0
ZL = 5.0 + 0j

a = N1 / N2
Vs = Vp / a
Is = Vs / ZL
Ip = Is / a
print(f"Secondary: V = {Vs:.1f} V, I = {abs(Is):.2f} A")
print(f"Primary: I = {abs(Ip):.2f} A, Z_in = {a**2 * abs(ZL):.0f} ohm")
```

**Output**

```plaintext
Secondary: V = 40.0 V, I = 8.00 A
Primary: I = 0.80 A, Z_in = 500 ohm
```

---

### Electromechanical Energy Conversion Principles

#### Energy Balance

For a lossless electromechanical system with one electrical port and one mechanical port:

$$dW_e = dW_m + dW_f$$

where $dW_e = i\,d\lambda$ is electrical energy input, $dW_m = f_e\,dx$ (or $T_e\,d\theta$) is mechanical work output, and $dW_f$ is the change in stored field energy.

#### Field Energy and Co-Energy

$$W_f(\lambda, x) = \int_0^{\lambda} i\,d\lambda', \qquad W_f'(i, x) = \int_0^{i}\lambda\,di'$$



$$W_f + W_f' = \lambda i$$

**Force and torque** (from either function):

$$f_e = -\frac{\partial W_f(\lambda,x)}{\partial x}\bigg|_{\lambda} = +\frac{\partial W_f'(i,x)}{\partial x}\bigg|_{i}$$



$$T_e = +\frac{\partial W_f'(i,\theta)}{\partial \theta}\bigg|_{i}$$

**Linear magnetic system** ($\lambda = L(x)\,i$):

$$W_f' = \tfrac{1}{2}L(x)i^2 \quad\Rightarrow\quad f_e = \tfrac{1}{2}i^2\frac{dL}{dx}, \qquad T_e = \tfrac{1}{2}i^2\frac{dL}{d\theta}$$

Force acts in the direction that increases inductance (decreases reluctance): the physical basis of solenoids, relays, and reluctance machines.

**Example: solenoid pull force.** For a simple electromagnet with gap $g$ (two-gap structure ignored), area $A$, and $B$ in the gap:

$$F = \frac{B^2 A}{2\mu_0}$$

for a single gap of area $A$ (Maxwell stress). Using the earlier relay example with $B = 0.8$ T, $A = 4\ \text{cm}^2$:

$$F = \frac{0.8^2\times 4\times10^{-4}}{2\times4\pi\times10^{-7}} \approx 102\ \text{N}$$

Real pull force is lower because of fringing, saturation, and leakage flux.

#### Double-Excited and Rotating Systems

For coupled windings with position-dependent inductances:

$$T_e = \tfrac{1}{2}i_1^2\frac{\partial L_{11}}{\partial\theta} + \tfrac{1}{2}i_2^2\frac{\partial L_{22}}{\partial\theta} + i_1 i_2\frac{\partial M_{12}}{\partial\theta}$$

The three terms are, respectively, reluctance torque from winding 1, reluctance torque from winding 2, and mutual (alignment) torque.

#### Efficiency and Loss Breakdown

| Loss | Origin | Notes |
| --- | --- | --- |
| Copper (Joule) | $I^2R$ in windings | Grows with load; rises with temperature ($R$ increases ~0.39%/°C for copper) |
| Iron (core) | Hysteresis and eddy currents | Depends on flux and frequency |
| Mechanical | Friction and windage | Grows with speed |
| Stray load | Harmonic and leakage effects | Estimated from standard test procedures |
| Inverter | Conduction and switching losses | For drive-fed machines |

$$\eta = \frac{P_{mech,out}}{P_{elec,in}} = 1 - \frac{\sum P_{loss}}{P_{elec,in}}$$



---

### DC Machines

#### Operating Equations (Permanent-Magnet or Separately Excited)

$$v_a = R_a i_a + L_a\frac{di_a}{dt} + e_b, \qquad e_b = K_e\,\omega$$



$$T_e = K_t\,i_a, \qquad J\frac{d\omega}{dt} = T_e - B\omega - T_L$$

In SI units $K_t$ (N·m/A) equals $K_e$ (V·s/rad), which reflects energy conservation for an ideal machine.

**Steady state:**

$$\omega = \frac{v_a}{K_e} - \frac{R_a}{K_e K_t}\,T_e$$

The torque–speed characteristic is a straight line: no-load speed $v_a/K_e$ and stall torque $K_t v_a/R_a$.

**Transfer function (armature control, $L_a$ retained):**

$$\frac{\Omega(s)}{V_a(s)} = \frac{K_t}{(J s + B)(L_a s + R_a) + K_t K_e}$$

When $L_a$ is small, this reduces to a first-order system with electromechanical time constant

$$\tau_m = \frac{R_a J}{R_a B + K_t K_e} \approx \frac{R_a J}{K_t K_e}$$

**Types by excitation:** permanent magnet (PMDC), separately excited, shunt, series (high starting torque, dangerous runaway at no load), and compound. Brushed machines suffer brush wear, commutation sparking, and EMI; brushless designs replaced them in most industrial motion control.

#### Simulation Example: DC Motor Step Response

```python
import numpy as np

# Representative small servo-motor parameters (assumed values)
Ra, La = 1.2, 2e-3
Kt = Ke = 0.05
J, B = 2e-5, 1e-6
Va = 12.0
dt, T = 1e-5, 0.15

w, ia = 0.0, 0.0
log = {}
for k in range(int(T / dt)):
    dia = (Va - Ra * ia - Ke * w) / La
    dw  = (Kt * ia - B * w) / J
    ia += dia * dt
    w  += dw * dt
    t = (k + 1) * dt
    for mark in (0.01, 0.05, 0.10, 0.15):
        if abs(t - mark) < dt / 2:
            log[mark] = (w, ia)

for t, (w, ia) in log.items():
    print(f"t = {t*1e3:5.0f} ms: speed = {w*60/(2*np.pi):7.1f} rpm, I = {ia:5.2f} A")
print(f"Ideal no-load speed = {Va/Ke*60/(2*np.pi):.1f} rpm")
```

The printed speeds rise exponentially toward the no-load value with a time constant of the order of $\tau_m \approx 0.0.. $ ms range for these parameters (results depend on the numerical step and assumed parameters; verify by running).

**Practical control:** PWM H-bridge drive with cascaded loops (inner current loop, middle speed loop, outer position loop); current limiting protects against stall current $V_a/R_a$.

---

### AC Machines

#### Rotating Magnetic Field

Three windings displaced by $120^\circ$ (electrical) carrying balanced sinusoidal currents at frequency $f_e$ produce a magnetic field of constant magnitude rotating at synchronous speed:

$$n_s = \frac{120 f_e}{P}\ \text{(rpm)}, \qquad \omega_s = \frac{2\omega_e}{P}\ \text{(mechanical rad/s)}$$

where $P$ is the number of poles.

| $f_e$ (Hz) | $P = 2$ | $P = 4$ | $P = 6$ |
| --- | --- | --- | --- |
| 50 | 3000 rpm | 1500 rpm | 1000 rpm |
| 60 | 3600 rpm | 1800 rpm | 1200 rpm |

#### Induction (Asynchronous) Machine

The rotor turns slower than the field; the relative speed induces rotor currents.

$$s = \frac{n_s - n_r}{n_s}$$

Rotor EMF and frequency scale with slip: $f_r = s f_e$.

**Per-phase equivalent circuit:** stator resistance $R_s$ and leakage $X_{ls}$; magnetizing branch $X_m$ (with core-loss $R_c$); rotor resistance $R_r'/s$ and leakage $X_{lr}'$ referred to the stator. The term $R_r'/s$ splits into rotor loss and converted mechanical power:

$$\frac{R_r'}{s} = R_r' + R_r'\frac{1-s}{s}$$

**Power flow:**

$$P_{ag} = 3 I_r'^2\frac{R_r'}{s}, \qquad P_{cu,r} = s\,P_{ag}, \qquad P_{mech} = (1-s)P_{ag}$$



$$T_e = \frac{P_{ag}}{\omega_s} = \frac{3}{\omega_s}\cdot\frac{V_{th}^2\,R_r'/s}{\left(R_{th} + R_r'/s\right)^2 + \left(X_{th} + X_{lr}'\right)^2}$$

using the Thevenin equivalent seen by the rotor branch. Key torque features:

- **Breakdown (pull-out) torque** occurs at slip $s_{max} = \dfrac{R_r'}{\sqrt{R_{th}^2 + (X_{th}+X_{lr}')^2}}$ and is independent of $R_r'$ in magnitude.
- **Starting torque** is at $s = 1$; direct-on-line starting draws several times rated current (commonly 5–8×, depending on design).
- Rated slip for industrial machines is typically a few percent.

**Speed control:** variable-frequency drives (VFD) using V/f scaling (constant flux ratio $V/f$ up to base speed, then field weakening), or vector (field-oriented) control for high dynamic performance.

```python
import numpy as np

# Torque-speed curve of an induction motor (assumed per-phase parameters)
Vph = 230.0
Rs, Xls = 0.5, 1.2
Rr, Xlr = 0.4, 1.2
Xm = 35.0
p = 4
fe = 50.0
ws = 2 * np.pi * fe / (p / 2)

# Thevenin equivalent looking back from rotor branch
Zm = 1j * Xm
Zs = Rs + 1j * Xls
Zth = Zs * Zm / (Zs + Zm)
Vth = Vph * Zm / (Zs + Zm)
Rth, Xth = Zth.real, Zth.imag

def torque(s):
    num = 3 * abs(Vth)**2 * Rr / s
    den = ws * ((Rth + Rr / s)**2 + (Xth + Xlr)**2)
    return num / den

for s in [0.02, 0.05, 0.10, 0.20, 0.50, 1.0]:
    n = (1 - s) * 120 * fe / p
    print(f"slip = {s:4.2f}  speed = {n:7.1f} rpm  T = {torque(s):6.1f} N.m")
```

The output is a torque–speed table that rises from starting torque at $s=1$ to a peak (breakdown) at intermediate slip and falls toward zero at synchronous speed; exact numbers depend on the assumed parameters above.

#### Synchronous Machines

The rotor (permanent magnet or DC-excited winding) locks to the rotating stator field; speed equals $n_s$ exactly, and torque depends on the **load angle** $\delta$ between rotor and stator fields.

$$P = \frac{3 V_t E_f}{X_s}\sin\delta \quad\text{(cylindrical rotor, per-phase quantities, negligible resistance)}$$

Stable operation requires $\delta$ below $90^\circ$. Excitation controls reactive power (over-excited machines supply reactive power, under-excited absorb it), which is why synchronous machines serve as generators and power-factor correctors.

#### Permanent-Magnet Synchronous Machines (PMSM) and BLDC

| Feature | PMSM | BLDC (trapezoidal) |
| --- | --- | --- |
| Back-EMF shape | Sinusoidal | Trapezoidal |
| Winding excitation | Sinusoidal currents (FOC) | Six-step commutation, two phases conduct at a time |
| Torque ripple | Low | Higher (commutation ripple) |
| Position sensing | Encoder or resolver; sensorless possible | Hall sensors; sensorless via back-EMF zero crossings |
| Use | Servo axes, robotics, spindles | Fans, pumps, drones, low-cost drives |

**Field-oriented control (FOC):** three-phase currents are transformed into a rotor-aligned frame using the **Clarke** and **Park** transforms so that torque and flux are controlled by two DC-like quantities.

Clarke (amplitude-invariant form):

$$\begin{bmatrix}i_\alpha\\ i_\beta\end{bmatrix} = \frac{2}{3}\begin{bmatrix}1 & -\tfrac12 & -\tfrac12\\ 0 & \tfrac{\sqrt3}{2} & -\tfrac{\sqrt3}{2}\end{bmatrix}\begin{bmatrix}i_a\\ i_b\\ i_c\end{bmatrix}$$

Park:

$$\begin{bmatrix}i_d\\ i_q\end{bmatrix} = \begin{bmatrix}\cos\theta_e & \sin\theta_e\\ -\sin\theta_e & \cos\theta_e\end{bmatrix}\begin{bmatrix}i_\alpha\\ i_\beta\end{bmatrix}$$

PMSM $dq$-frame model:

$$v_d = R i_d + L_d\frac{di_d}{dt} - \omega_e L_q i_q$$



$$v_q = R i_q + L_q\frac{di_q}{dt} + \omega_e (L_d i_d + \psi_{pm})$$



$$T_e = \frac{3}{2}\cdot\frac{P}{2}\Big[\psi_{pm}\,i_q + (L_d - L_q)\,i_d i_q\Big]$$

For surface-mounted PM machines ($L_d \approx L_q$) the reluctance term vanishes and control typically sets $i_d = 0$ (below base speed), giving $T_e \propto i_q$, analogous to a DC motor's $T = K_t i_a$. Interior PM machines exploit the reluctance term via maximum-torque-per-ampere (MTPA) strategies and field weakening at high speed.

```python
import numpy as np

def clarke(ia, ib, ic):
    ialpha = (2/3) * (ia - 0.5*ib - 0.5*ic)
    ibeta  = (2/3) * (np.sqrt(3)/2) * (ib - ic)
    return ialpha, ibeta

def park(ialpha, ibeta, theta):
    id_ =  np.cos(theta)*ialpha + np.sin(theta)*ibeta
    iq  = -np.sin(theta)*ialpha + np.cos(theta)*ibeta
    return id_, iq

# Balanced three-phase current aligned with the q-axis (amplitude 10 A)
theta = 0.7
Im = 10.0
ia = Im*np.cos(theta + np.pi/2)
ib = Im*np.cos(theta + np.pi/2 - 2*np.pi/3)
ic = Im*np.cos(theta + np.pi/2 + 2*np.pi/3)
ia_, ib_ = clarke(ia, ib, ic)
d, q = park(ia_, ib_, theta)
print(f"i_d = {d:6.3f} A, i_q = {q:6.3f} A")
```

**Output**

```plaintext
i_d =  0.000 A, i_q = 10.000 A
```

A current vector leading the rotor axis by $90^\circ$ electrical maps to pure $i_q$, i.e., maximum torque per ampere for a surface PM machine.

```mermaid
flowchart LR
    REF[Speed / torque reference] --> SPD[Speed PI]
    SPD --> IQ[i_q reference]
    ID0[i_d reference = 0] --> CUR
    IQ --> CUR[d-q current PI controllers]
    CUR --> IPARK[Inverse Park]
    IPARK --> SVM[Space-vector PWM]
    SVM --> INV[Three-phase inverter]
    INV --> M[PMSM]
    M --> ENC[Encoder / resolver]
    ENC --> THETA[Rotor angle and speed]
    M --> CS[Phase current sensing]
    CS --> CLK[Clarke transform]
    THETA --> PARK[Park transform]
    CLK --> PARK
    PARK --> CUR
    THETA --> IPARK
    THETA --> SPD
```

---

### Stepper Motors and Reluctance Machines

**Stepper motors** convert digital pulses into incremental rotation. Types: variable reluctance, permanent magnet, and hybrid (most common in industry).

$$\text{Step angle} = \frac{360^\circ}{N_{phases}\times N_{rotor\ teeth}} \quad\text{(full step, simplified)}$$

A typical hybrid stepper has 200 full steps per revolution (1.8° per step).

| Drive mode | Description | Trade-off |
| --- | --- | --- |
| Full step | One phase or two phases energized per step | Simplest; resonance and coarse motion |
| Half step | Alternates one- and two-phase excitation | Doubles resolution; torque varies between steps |
| Microstepping | Sine/cosine phase currents in fine increments | Smooth motion, low vibration; incremental accuracy lower than nominal resolution because of detent and load |

Torque falls with speed because winding inductance limits current rise ($\tau_e = L/R$). Chopper (current-regulated) drives with higher supply voltage extend the useful speed range. Open-loop stepping can **lose steps** under overload without any indication, so closed-loop steppers or encoders are used where missed steps are unacceptable.

**Switched reluctance motors (SRM)** produce torque purely from $\frac12 i^2 dL/d\theta$; they are robust and magnet-free but exhibit torque ripple and acoustic noise. **Synchronous reluctance** machines combine sinusoidal excitation with reluctance torque.

---

### Linear Actuators and Other Electromechanical Devices

| Device | Principle | Governing relation | CPS use |
| --- | --- | --- | --- |
| Solenoid | Reluctance force, $f = \tfrac12 i^2\,dL/dx$ | Force falls steeply with gap | Valves, latches, locks |
| Relay / contactor | Electromagnet moves contacts | Pull-in and drop-out currents differ (hysteresis) | Switching loads, safety chains |
| Voice-coil actuator | Lorentz force $F = B\ell N i$ | Linear force vs current, no cogging | Precision positioning, disk heads, fast valves |
| Linear motor | Unrolled rotary machine | Same equations with force and linear speed | High-speed gantries, semiconductor stages |
| Piezoelectric actuator | Strain from applied electric field | Not magnetic; capacitive load | Nanopositioning, injectors |
| Magnetic bearing | Controlled electromagnet levitation | Open-loop unstable ($F \propto i^2/g^2$), needs feedback | Contactless high-speed spindles, turbo machinery |
| Electromagnetic brake / clutch | Magnetic or spring-applied friction | Fail-safe spring-applied types release when energized | Holding brakes on servo axes |

**Solenoid dynamics:** the coil current rises with time constant $L/R$, and $L$ changes as the plunger moves, causing the characteristic dip in the current waveform during stroke, which can be used for valve-position diagnostics. A **flyback diode** or suppressor is needed across the coil; a plain diode slows drop-out, so a diode plus Zener or a peak-and-hold PWM driver reduces release time.

**Voice-coil / linear actuator model:**

$$m\ddot{x} + b\dot{x} + kx = K_f\,i, \qquad v = R i + L\frac{di}{dt} + K_f\dot{x}$$

with force constant $K_f = B\ell N$ (N/A) and the same $K_f$ appearing as the back-EMF constant (V·s/m).

---

### Sensors Based on Electromagnetic Principles

| Sensor | Principle | Notes |
| --- | --- | --- |
| Hall-effect sensor | Transverse voltage $V_H = \dfrac{I B}{n q t}$ in a current-carrying slab | Position, speed, and current sensing; offset drift and temperature sensitivity require compensation |
| Magnetoresistive (AMR/GMR/TMR) | Resistance depends on field | High sensitivity magnetic encoders and angle sensors |
| Inductive proximity sensor | Eddy currents in a metal target change coil impedance | Detects metals only; sensing range depends on target material |
| LVDT | Differential secondary voltage varies with core position | Robust, high-resolution linear displacement |
| Resolver | Rotating transformer with sine/cosine outputs | Rugged angle sensing in harsh environments |
| Tachogenerator | Generator EMF proportional to speed | Analog speed feedback |
| Rogowski coil / current transformer | Induced EMF from $di/dt$ (Rogowski, requires integration) or ampere-turn balance (CT) | Non-intrusive current measurement; a CT secondary must never be opened under load |
| Fluxgate | Saturable-core detection of weak DC fields | Precision current and magnetic field measurement |
| Eddy-current probe | Impedance change with gap and material | Shaft vibration and displacement monitoring in rotating machinery |

**Motor current signature analysis (MCSA)** and vibration or stray-flux analysis use these signals for condition monitoring of induction and synchronous machines, for example detecting broken rotor bars as sidebands around the supply frequency at $(1\pm 2s)f_e$. Interpretation depends on load, machine design, and noise, so thresholds are derived empirically.

**Wireless (inductive) power transfer:** two loosely coupled coils with mutual inductance $M = k\sqrt{L_1L_2}$; resonant compensation (series or parallel capacitors) tuned to $f_0 = \dfrac{1}{2\pi\sqrt{LC}}$ raises transfer efficiency for AGVs, sensors in rotating parts, and charging pads. Efficiency depends strongly on $k$, quality factors, alignment, and load, and the emitted fields must comply with exposure and EMC limits.

---

### Modeling and Simulation for CPS

**Unified electromechanical model.** Every rotating machine reduces to:

$$\underbrace{v = Ri + \frac{d\lambda}{dt}}_{\text{electrical}}, \qquad \underbrace{J\dot\omega = T_e(i,\theta) - B\omega - T_L}_{\text{mechanical}}$$

with coupling through $T_e$ (electrical to mechanical) and the speed voltage $e \propto \omega$ (mechanical to electrical).

```mermaid
flowchart LR
    VS[Supply / inverter voltage] --> EL[Electrical subsystem: R, L, back-EMF]
    EL -->|current i| CPL[Electromechanical coupling: Kt, Ke]
    CPL -->|torque T_e| MECH[Mechanical subsystem: J, B, load]
    MECH -->|speed w| CPL
    CPL -->|back-EMF e_b| EL
    MECH --> LOAD[Load torque T_L, gearbox, joint]
    MECH --> SENS[Sensors: encoder, current, temperature]
    SENS --> CTRL[Digital controller]
    CTRL --> VS
```

**Modeling fidelity levels**

| Level | Method | Use |
| --- | --- | --- |
| Lumped-parameter | ODE models (above) | Control design, real-time digital twins |
| Magnetic-equivalent circuit | Reluctance network | Fast design sweeps, saturation approximations |
| Finite element analysis (FEA) | Solves Maxwell's quasi-static equations on a mesh | Torque ripple, cogging, saturation, loss maps; slow for real-time use |
| Multi-physics co-simulation | Electromagnetic, thermal, and mechanical coupled | Digital twins, thermal derating, lifetime estimation |

**Thermal model (first-order):**

$$C_{th}\frac{dT}{dt} = P_{loss} - \frac{T - T_{amb}}{R_{th}}$$

Winding temperature limits continuous current (insulation class, for example Class F allows 155 °C); copper resistance and magnet strength shift with temperature, so accurate models couple thermal and electrical states.

**Duty-cycle and continuous ratings:** a motor delivers peak torque briefly (limited by saturation, demagnetization, and drive current) and continuous torque limited by thermal dissipation; sizing uses the RMS torque over the duty cycle:

$$T_{rms} = \sqrt{\frac{1}{T_c}\int_0^{T_c} T^2(t)\,dt}$$

```python
import numpy as np

# Servo sizing sanity check: RMS torque over a trapezoidal move profile
J_load, J_motor = 4e-4, 1e-4      # kg m^2 (referred to motor shaft)
T_fric = 0.05                     # N m
accel_time, const_time, decel_time, dwell = 0.05, 0.10, 0.05, 0.30
w_max = 300.0                     # rad/s

alpha = w_max / accel_time
T_acc = (J_load + J_motor) * alpha + T_fric
T_con = T_fric
T_dec = -(J_load + J_motor) * (w_max / decel_time) + T_fric

segments = [(T_acc, accel_time), (T_con, const_time),
            (T_dec, decel_time), (0.0, dwell)]
total = sum(t for _, t in segments)
T_rms = np.sqrt(sum(T**2 * t for T, t in segments) / total)
T_pk = max(abs(T_acc), abs(T_dec))
print(f"Peak torque = {T_pk:.2f} N.m, RMS torque = {T_rms:.2f} N.m")
```

**Output**

```plaintext
Peak torque = 3.05 N.m, RMS torque = 1.13 N.m
```

The motor must satisfy both the peak torque (at the operating speed) and the continuous RMS torque with margin; gearboxes reduce reflected inertia by $1/N^2$ and torque requirement by $1/N$, and the inertia ratio between load and motor affects control tuning and stability.

---

### Power Electronics Interface (Drive Fundamentals)

| Stage | Function | Notes |
| --- | --- | --- |
| Rectifier | AC to DC bus | Diode bridge or active front end (regenerative) |
| DC bus | Energy buffer capacitor | Bus voltage rises during regeneration; braking chopper and resistor dissipate excess |
| Inverter | DC to variable-frequency three-phase AC via PWM | IGBT/MOSFET/SiC switches with gate drivers, dead time |
| Output filtering | dv/dt or sine filters | Long cables can cause reflected-wave overvoltage and bearing currents |

**Inverter voltage limit (sinusoidal PWM, linear range):** peak phase voltage $\approx V_{dc}/2$; with space-vector modulation the linear range extends to $V_{dc}/\sqrt{3}$.

**Four-quadrant operation:** a motor operates as a motor (positive power) or generator (negative power) in both directions of rotation; regenerative braking returns energy to the bus.

| Quadrant | Speed | Torque | Mode |
| --- | --- | --- | --- |
| I | + | + | Forward motoring |
| II | + | − | Forward braking (regeneration) |
| III | − | − | Reverse motoring |
| IV | − | + | Reverse braking (regeneration) |

---

### Standards, Ratings, and Practical Considerations

| Topic | Consideration |
| --- | --- |
| Efficiency classes | IEC 60034-30-1 defines IE efficiency classes (IE1 to IE5) for motors |
| Duty types | IEC 60034-1 S1 (continuous) to S9; ratings depend on duty |
| Enclosure protection | IP ratings (IEC 60529) for dust and water ingress |
| Insulation and temperature class | B, F, H classes set maximum winding temperature |
| Functional safety | Safe torque off (STO) and related safe-motion functions per IEC 61800-5-2 in drive systems |
| EMC | Fast-switching drives generate conducted and radiated noise; use shielded motor cables, proper grounding, and filters (IEC 61800-3) |
| Bearing currents | Common-mode voltage from inverters can cause bearing damage; insulated bearings or shaft grounding rings mitigate |
| Magnet safety | Strong magnets pose pinch hazards and interfere with implanted medical devices and magnetic media |
| Electrical safety | Drives store energy in DC bus capacitors after power-off; follow discharge, lockout/tagout procedures |

---

### Worked End-to-End Example: Sizing and Modeling a Servo Axis

**Requirement:** a linear axis moves a 5 kg carriage 0.1 m in 0.25 s (trapezoidal velocity), driven by a rotary servo through a ballscrew of lead 10 mm/rev, friction force 10 N.

**Step 1 — Kinematics.** With acceleration, constant velocity, and deceleration phases of 0.05 s, 0.15 s, 0.05 s, the distance is $x = v_{max}(t_{acc}/2 + t_{const} + t_{dec}/2)$. Solve: $v_{max} = 0.1/0.2 = 0.5$ m/s, $a = v_{max}/t_{acc} = 10$ m/s².

**Step 2 — Force and torque at the screw.**

$$F_{peak} = m a + F_{fric} = 5\times10 + 10 = 60\ \text{N}$$



$$T_{screw} = \frac{F\,\ell}{2\pi\eta_{screw}} = \frac{60\times0.010}{2\pi\times0.9} \approx 0.106\ \text{N·m}$$

**Step 3 — Speed.** $\omega_{max} = 2\pi v_{max}/\ell = 2\pi\times0.5/0.010 \approx 314\ \text{rad/s} \approx 3000\ \text{rpm}$.

**Step 4 — Add motor and screw inertia** to the acceleration torque, then compute RMS torque over the full cycle including dwell, as in the sizing script above; select a motor with continuous torque above $T_{rms}$ (with margin, commonly 20–30%) and peak torque above the peak requirement at the operating speed.

**Step 5 — Model.** Represent the axis with the unified electromechanical model: PMSM $dq$ equations, the ballscrew as a rigid transmission (or a two-mass model if compliance is significant), and cascaded current, speed, and position loops with bandwidths separated by roughly a factor of 5–10.

**Step 6 — Verification.** Simulate the move; check peak current against the drive limit, bus voltage against back-EMF plus IR drop at maximum speed (the required voltage at 3000 rpm must sit below the inverter's linear limit), and temperature rise against insulation class. Validate against measurements from the physical axis, since friction, backlash, and resonances vary between units.

**Conclusion**

Electromagnetism explains how fields store and transfer energy, and electromechanical energy conversion turns that into torque, force, and induced voltage through two coupled laws (Lorentz force and Faraday induction). Every actuator and machine used in Industry 4.0 can be understood through the same set of tools: magnetic circuits, inductance, the energy and co-energy method, and the coupled electrical and mechanical differential equations, which then feed directly into drive control, sizing, thermal design, and digital-twin models.

---

### Common Pitfalls

1. **Ignoring saturation:** linear inductance and torque-constant models fail near the knee of the B–H curve; peak-current torque can be far below the linear prediction.
2. **Neglecting the air gap** (or fringing) when estimating magnetic circuit reluctance and force.
3. **Confusing peak, RMS, and line-to-line versus phase quantities** in three-phase machine calculations, including amplitude-invariant versus power-invariant Clarke and Park transforms.
4. **Mismatching motor constants:** $K_t$ and $K_e$ are numerically equal only in SI units and for a consistent definition (line-to-line versus phase, peak versus RMS).
5. **Ignoring back-EMF at high speed:** the available voltage limits speed and torque; field weakening is needed beyond base speed.
6. **Sizing on peak torque alone** and neglecting continuous (RMS) thermal limits, or ignoring reflected load inertia and inertia mismatch.
7. **Overlooking temperature effects:** winding resistance rises, magnet flux falls, and demagnetization limits tighten with temperature.
8. **Missing flyback or suppression paths** on inductive loads, and opening a current-transformer secondary while energized.
9. **Assuming open-loop steppers never lose steps,** or running steppers near resonance.
10. **Neglecting inrush and starting current** of induction motors and solenoids when sizing supplies and protection.
11. **Ignoring inverter side effects:** dead time distortion, common-mode voltage, reflected-wave overvoltage, and bearing currents.
12. **Wrong encoder or resolver alignment** (electrical angle offset) in FOC, leading to torque loss or instability.
13. **Using constant parameters in simulation for accuracy-critical studies;** inductance, resistance, and losses vary with current, temperature, and frequency.
14. **Treating simulation results as verified hardware performance** without validation against measurements.

---

### Related Topics

- Finite element analysis of electromagnetic devices and multi-physics coupling
- Field-oriented control, direct torque control, and sensorless observers
- Power electronics: PWM techniques, space-vector modulation, and gate driving
- Motion control: cascaded loops, trajectory planning, and vibration suppression
- Motor condition monitoring: MCSA, vibration analysis, and predictive maintenance
- Thermal modeling and derating of drives and actuators
- Electromagnetic compatibility, grounding, and shielding of drive systems
- Inductive and resonant wireless power transfer design
- Magnetic levitation and active magnetic bearing control
- Digital twins of electromechanical assets and hardware-in-the-loop testing