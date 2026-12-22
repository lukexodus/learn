## Actuator Dynamics, Saturation, and Backlash


An actuator is never the ideal, unity-gain block assumed in textbook control design. Between the controller output and the physical process there are three sources of deviation: **dynamics** (the actuator responds with lag, delay, and resonance), **saturation** (voltage, current, torque, speed, rate, and thermal limits cap what it can deliver), and **backlash** (mechanical clearance in the transmission creates a history-dependent dead zone). In a Cyber-Physical System (CPS), these effects decide the achievable bandwidth, cause windup, overshoot, and limit cycles, and produce measurable signals (limit flags, integrator states, lost-motion growth) that Industry 4.0 platforms can monitor, simulate in digital twins, and use for predictive maintenance.

### Actuator Signal Path and Where Each Effect Enters

```mermaid
flowchart LR
    REF["Reference"] --> PG["Profile generator: velocity, acceleration, jerk limits"]
    PG --> POS["Position controller"]
    POS --> VEL["Speed controller PI"]
    VEL --> SI["Current or torque limit (saturation)"]
    SI --> CUR["Current controller"]
    CUR --> SV["Voltage limit (saturation)"]
    SV --> PWR["Inverter and motor (actuator dynamics)"]
    PWR --> GB["Gear with backlash"]
    GB --> LOAD["Load"]
    SI -.->|"back-calculation"| VEL
    SV -.->|"back-calculation"| CUR
    PWR -.->|"motor encoder"| VEL
    LOAD -.->|"load encoder"| POS
    SI -.->|"limit flags"| EDGE["Edge gateway and digital twin"]
    GB -.->|"lost motion estimate"| EDGE
```

Typical nonlinearities in an electromechanical axis:

| Effect | Location | Type | Main consequence |
| --- | --- | --- | --- |
| Amplitude saturation | Voltage, current, torque, speed commands | Static | Windup, overshoot, reduced effective gain |
| Rate saturation | Current slew (limited by bus voltage), valve slew | Dynamic | Amplitude-dependent phase lag |
| Thermal derating | Winding, magnet, drive | Slow dynamic | Torque limit varies with time |
| Dead zone | Inverter dead time, valve overlap | Static | Distortion near zero, stick |
| Backlash | Gears, couplings, screws, keys | Hysteresis (memory) | Hunting, phase loss, impact, position error |
| Quantization | Encoders, DAC/PWM resolution | Static | Limit cycles at low amplitude |

### Actuator Dynamics

#### Brushed DC motor model

With armature resistance $R$, inductance $L$, torque constant $K_t$, back-EMF constant $K_e$ (numerically equal to $K_t$ in SI units), rotor and load inertia $J$, viscous friction $b$, and load torque $T_L$:

$$L\frac{di}{dt} = v - R\,i - K_e\,\omega \qquad\qquad J\frac{d\omega}{dt} = K_t\,i - b\,\omega - T_L$$

The voltage-to-speed transfer function (with $T_L=0$) is:

$$G_{\omega v}(s) = \frac{\omega(s)}{v(s)} = \frac{K_t}{(Js+b)(Ls+R)+K_tK_e}$$

Because the electrical time constant $\tau_e = L/R$ is usually much smaller than the mechanical one, a reduced first-order model is often adequate for speed control:

$$G_{\omega v}(s) \approx \frac{K_{dc}}{\tau_m s+1} \qquad K_{dc}=\frac{K_t}{bR+K_tK_e} \qquad \tau_m=\frac{RJ}{bR+K_tK_e}$$

The reduced model fails when the loop crossover approaches $1/\tau_e$.

#### Permanent magnet synchronous motor (PMSM) in the dq frame

Field-oriented control (FOC) transforms stator quantities into a frame rotating with the rotor flux. With $p$ pole pairs, electrical speed $\omega_e=p\,\omega_m$, and permanent-magnet flux linkage $\lambda_m$:

$$v_d = R\,i_d + L_d\frac{di_d}{dt} - \omega_e L_q\,i_q$$



$$v_q = R\,i_q + L_q\frac{di_q}{dt} + \omega_e\left(L_d\,i_d + \lambda_m\right)$$



$$T_e = \frac{3}{2}\,p\left[\lambda_m\,i_q + (L_d-L_q)\,i_d\,i_q\right]$$

(the factor $3/2$ assumes the amplitude-invariant transform). For a surface-mounted machine ($L_d\approx L_q$), torque is proportional to $i_q$, so the inner current loop makes the electrical actuator behave approximately like a first-order lag from torque command to torque:

$$G_{T}(s)\approx\frac{1}{\tau_i s+1}, \qquad \tau_i\approx\frac{1}{\omega_{bw,i}}$$

where $\omega_{bw,i}$ is the closed current-loop bandwidth. Achievable current-loop bandwidth is typically a fraction of the PWM/sampling frequency and depends on the drive hardware, so consult the drive's datasheet.

#### Cascade structure and time-scale separation

Servo drives use nested loops: current (fastest), speed, and position (slowest). A commonly used rule of thumb is to keep each inner loop several times faster than the loop around it (often 3 to 10 times), so the outer loop can treat the inner loop as a simple lag. The rule is application-dependent and is weaker when resonance or delay limits the inner loop.

#### Delays and phase loss

A pure delay $T_d$ has transfer function $e^{-sT_d}$ and reduces phase margin at crossover $\omega_c$ by:

$$\Delta\phi_{delay}=\omega_c T_d \ \text{(rad)}$$

A first-order lag with corner $\omega_a$ costs:

$$\Delta\phi_{lag}=\arctan\frac{\omega_c}{\omega_a}$$

In a digital drive with sampling period $T_s$, a one-sample computation delay plus zero-order-hold (ZOH) equivalent delay of $T_s/2$ gives an effective delay of roughly $1.5\,T_s$, and PWM update mode may add further delay. For example, at $T_s=100\ \mu s$ and $\omega_c=2\pi\cdot 500$ rad/s, the effective delay of $150\ \mu s$ costs $\omega_cT_d\approx0.47$ rad, about $27^\circ$.

#### Hydraulic and pneumatic actuators (brief)

- **Servo valve:** spool dynamics are often approximated by a second-order system $\dfrac{x_v(s)}{i(s)}=\dfrac{K_v\,\omega_v^2}{s^2+2\zeta_v\omega_v s+\omega_v^2}$, and spool stroke saturates mechanically.
- **Flow nonlinearity:** flow depends on load pressure, $Q=K_q\,x_v\sqrt{P_s-\mathrm{sgn}(x_v)P_L}$, so flow is limited by supply pressure and the effective gain varies with operating point.
- **Pneumatic:** compressibility and valve flow choking give strongly nonlinear, low-bandwidth behavior with significant stick-slip friction.

#### Identifying actuator dynamics

Step or chirp (swept-sine) excitation of the current or torque command, with logged measured current or torque, yields a frequency response. Fit a lag (and delay) to determine $\tau_i$ and $T_d$. Repeat at several amplitudes, since amplitude dependence exposes rate limits and saturation.

### Saturation and Other Static Limits

#### Definitions

Amplitude saturation with limits $u_{min}$ and $u_{max}$:

$$\mathrm{sat}(u)=\min\!\big(\max(u,u_{min}),\,u_{max}\big)$$

A rate limiter with maximum slew $\rho$ per unit time enforces $|\dot v|\le\rho$. A symmetric dead zone of half-width $\delta$:

$$\mathrm{dz}(u;\delta)=\begin{cases}u-\delta & u>\delta\\ 0 & |u|\le\delta\\ u+\delta & u<-\delta\end{cases}$$

#### Physical origin of limits

| Limit | Source | Property |
| --- | --- | --- |
| Voltage | DC-bus voltage, modulation limit | Speed-dependent (back-EMF reduces available voltage) |
| Current | Power-stage rating, magnet demagnetization limit | Hard, short-time peak |
| Torque | Current limit times torque constant, magnetic saturation | Torque constant falls at high current in some motors |
| Speed | Bearing, mechanical, inverter limit | Hard |
| Thermal | Winding and magnet temperature | Slow, state-dependent |
| Stroke | Valve spool, travel end-stop | Hard |

For a brushed DC motor, the available torque envelope with current limit $I_{max}$ and voltage limit $V_{max}$ is:

$$T_{avail}(\omega)=K_t\min\!\left(I_{max},\ \frac{V_{max}-K_e\,\omega}{R}\right)$$

For a PMSM under FOC, the current vector and voltage vector are both bounded:

$$i_d^2+i_q^2\le I_{max}^2 \qquad\qquad v_d^2+v_q^2\le V_{lim}^2$$

where $V_{lim}=V_{dc}/\sqrt{3}$ for space-vector modulation in the linear region (peak phase-voltage fundamental), and $V_{dc}/2$ for sinusoidal PWM. Neglecting $R$ in steady state, the voltage limit becomes an ellipse in the current plane:

$$\left(L_d\,i_d+\lambda_m\right)^2+\left(L_q\,i_q\right)^2\le\left(\frac{V_{lim}}{\omega_e}\right)^2$$

Above base speed (roughly $\omega_{e}\approx V_{lim}/\lambda_m$ at zero current), the ellipse shrinks and negative $i_d$ (field weakening) is needed to keep operating, which reduces the $i_q$ available for torque. Available torque therefore falls with speed in the field-weakening region.

A lumped thermal model links current to a time-varying torque limit:

$$C_{th}\frac{d\vartheta}{dt}=P_{loss}(i)-\frac{\vartheta-\vartheta_a}{R_{th}}$$

Drives implement this through $I^2t$ monitoring or a temperature estimate and derate the current limit when a threshold is exceeded.

#### Consequences of saturation

- **Integrator windup:** while the actuator is saturated, the controller integrates error that the plant cannot act on. When the error finally reverses, the accumulated integrator state keeps the actuator saturated, producing large overshoot and long settling.
- **Loss of effective loop gain:** saturation reduces the effective gain as signal amplitude grows (see describing function below), which shifts the crossover frequency downward and can cause slow, large-signal behavior.
- **Stability limits:** an open-loop unstable plant with bounded input can be stabilized only from a bounded region of initial conditions, so saturation limits the recoverable disturbance size.
- **Directionality change:** in multi-input systems (for example dq voltages, or multi-axis robots), independent clipping changes the direction of the command vector and hence the response direction.
- **Interaction with other nonlinearities:** saturation combined with backlash, friction, or delay is a common source of limit cycles.

#### Describing function of saturation

For a unity-slope saturation with limit $S$ and sinusoidal input amplitude $A$:

$$N(A)=\begin{cases}1 & A\le S\\[1mm] \dfrac{2}{\pi}\left[\arcsin\dfrac{S}{A}+\dfrac{S}{A}\sqrt{1-\dfrac{S^2}{A^2}}\right] & A>S\end{cases}$$

$N(A)$ is real and monotonically decreasing toward $0$ as $A\to\infty$. Physically, a large signal sees less effective gain. For conditionally stable loops, the lower effective gain can move the system toward the stability boundary.

#### Anti-windup strategies

Consider a PI controller $u=K_p e+x_I$ followed by saturation $v=\mathrm{sat}(u)$.

| Method | Integrator update | Notes |
| --- | --- | --- |
| Unprotected | $\dot x_I=K_i\,e$ | Windup |
| Clamping (conditional integration) | $\dot x_I=0$ if $(u-v)\,e>0$, else $K_i\,e$ | Simple; integrator stops when error would push further into saturation |
| Back-calculation | $\dot x_I=K_i\,e+\dfrac{1}{T_t}(v-u)$ | Smooth; tracking time constant $T_t$ sets recovery speed |
| Integrator limiting | $x_I=\mathrm{sat}(x_I)$ | Crude; independent of proportional term |
| Observer/conditioning technique | Controller state driven toward the saturated output's consistent state | General for higher-order controllers |
| Reference governor / rate limiting | Shape $r$ so the actuator does not saturate | Prevents saturation rather than curing it |
| Constrained MPC | Limits are part of the optimization | Computational cost |

Discrete back-calculation with sampling period $T_s$:

$$x_I[k+1]=x_I[k]+T_sK_i\,e[k]+\frac{T_s}{T_t}\big(v[k]-u[k]\big)$$

Tuning $T_t$ is a compromise: small values discharge the integrator quickly but can make the controller too sensitive to measurement noise or short saturation events. A common starting guideline for PI control is a value smaller than the integral time $T_i=K_p/K_i$, and for PID a value between $T_d$ and $T_i$ (for example $\sqrt{T_iT_d}$). Verify through simulation.

Practical points for cascaded and multi-axis structures:

- **Cascade:** communicate the inner-loop limit to the outer loop. The speed controller's output limit is the current limit, and the speed integrator should use back-calculation from that limit.
- **dq current controllers:** apply a circular vector limit $\mathbf v\leftarrow\mathbf v\cdot V_{lim}/|\mathbf v|$ when $|\mathbf v|>V_{lim}$ (preserves direction), or prioritize one axis, and back-calculate both integrators from the clipped vector.
- **Feedforward:** include feedforward torque and back-EMF decoupling terms inside the limited path so anti-windup accounts for them.
- **Fixed-point implementations:** use saturating arithmetic. Integer wraparound on overflow turns a large positive value into a large negative one, which is far worse than clipping.

#### Reference shaping and feasible motion

The maximum acceleration the actuator can sustain is:

$$\alpha_{max}=\frac{T_{max}-T_{load}}{J_{tot}}, \qquad J_{tot}=J_M+J_G+\frac{J_L}{i^2}\ \text{(motor side)}$$

where $J_M$ is rotor inertia, $J_G$ is gearbox input inertia, $J_L$ is load inertia, and $i$ is gear ratio (load inertia reflected to the motor shaft scales with $1/i^2$). For a point-to-point move of distance $\Delta\theta$ with velocity limit $\omega_{max}$ and acceleration limit $\alpha_{max}$, if $\Delta\theta\ge\omega_{max}^2/\alpha_{max}$ the profile is trapezoidal:

$$t_{min}=\frac{\Delta\theta}{\omega_{max}}+\frac{\omega_{max}}{\alpha_{max}}$$

otherwise it is triangular with $t_{min}=2\sqrt{\Delta\theta/\alpha_{max}}$. Commanding motion that violates these bounds guarantees saturation. Jerk-limited profiles additionally reduce excitation of structural resonances.

**Example**

A DC motor speed loop ($R=1\ \Omega$, $L=2$ mH, $K_t=K_e=0.1$, $J=5\times10^{-3}$ kg·m², $b=10^{-4}$, $T_L=0.2$ N·m) uses a PI controller with a $\pm24$ V voltage limit and a 150 rad/s step. The simulation compares no anti-windup with back-calculation ($T_t=0.05$ s).

```python
def simulate(anti_windup, t_end=3.0, dt=1e-4):
    R, L, Ke, Kt, J, B = 1.0, 2e-3, 0.1, 0.1, 5e-3, 1e-4
    TL, Vmax = 0.2, 24.0
    Kp, Ki, Kb = 0.5, 5.0, 20.0     # Kb = 1/Tt, Tt = 0.05 s
    w_ref = 150.0
    i = w = xi = 0.0
    n = int(t_end / dt)
    w_hist, sat_steps = [], 0
    for _ in range(n):
        e = w_ref - w
        u = Kp * e + xi
        v = min(max(u, -Vmax), Vmax)
        if v != u:
            sat_steps += 1
        xi += dt * (Ki * e + (Kb * (v - u) if anti_windup else 0.0))
        i += dt * (v - R * i - Ke * w) / L
        w += dt * (Kt * i - B * w - TL) / J
        w_hist.append(w)
    peak = max(w_hist)
    overshoot = 100.0 * (peak - w_ref) / w_ref
    t_settle = 0.0
    for k, wk in enumerate(w_hist):
        if abs(wk - w_ref) > 0.02 * w_ref:
            t_settle = (k + 1) * dt
    return peak, overshoot, t_settle, sat_steps * dt

for aw in (False, True):
    p, o, ts, tsat = simulate(aw)
    print(f"anti-windup={str(aw):5s} peak={p:7.1f} rad/s overshoot={o:6.1f}% settle(2%)={ts:5.2f} s saturated={tsat:5.2f} s")
```

**Output**

```text
anti-windup=False peak=  203.4 rad/s overshoot=  35.6% settle(2%)= 1.85 s saturated= 1.34 s
anti-windup=True  peak=  154.0 rad/s overshoot=   2.7% settle(2%)= 0.79 s saturated= 0.52 s
```

Without anti-windup, the integrator accumulates while the voltage is clipped, and the speed overshoots by about 36%, keeping the actuator saturated for 1.34 s. Back-calculation discharges the integrator during saturation, reducing overshoot to about 3% and settling time by more than half. Results depend on the model and step size (explicit Euler at $10^{-4}$ s here) and are illustrative.

### Backlash

#### Origin and terminology

**Backlash** is the clearance between mating elements (gear flanks, keys, splines, couplings, screw-nut pairs, universal joints). It appears as a gap $\beta$ (often quoted in arcmin, where 1 arcmin $=1/60^\circ\approx2.909\times10^{-4}$ rad) across which no torque is transmitted.

Related terms:

- **Lost motion:** measured angular deflection under a small reference torque, which includes both clearance and elastic windup.
- **Torsional windup:** elastic twist under load, not a gap but often mixed with backlash in datasheets.
- **Hysteresis:** the memory property that the output position depends on the direction of the last motion.

Linear position error at radius $r$ from angular backlash $\beta$:

$$\Delta x=r\,\beta$$

For instance, 6 arcmin ($1.745\times10^{-3}$ rad) at $r=0.25$ m gives $\Delta x\approx0.44$ mm.

Backlash grows with wear and varies with temperature, preload, and position along a gear (eccentricity). It should be treated as a time-varying quantity.

#### Model 1: play operator (kinematic hysteresis)

If the load inertia is negligible or the two sides stay in contact except when reversing, the output $y$ follows the input $u$ only after the input has crossed the gap. With half-width $b=\beta/2$:

$$y[k]=\min\!\Big(\max\big(y[k-1],\,u[k]-b\big),\,u[k]+b\Big)$$

This is a rate-independent hysteresis with memory: the same input value can produce different outputs depending on history.

#### Model 2: dead-zone torque model (dynamic contact)

For a two-inertia system with motor-side angle $\theta_1$, load-side angle $\theta_2$ (both referred to the same shaft), twist $\Delta\theta=\theta_1-\theta_2$, contact stiffness $k$, and contact damping $c$:

$$T_s=\begin{cases}\max\!\big(0,\ k(\Delta\theta-b)+c\,\Delta\dot\theta\big) & \Delta\theta>b\\[1mm] \min\!\big(0,\ k(\Delta\theta+b)+c\,\Delta\dot\theta\big) & \Delta\theta<-b\\[1mm] 0 & |\Delta\theta|\le b\end{cases}$$



$$J_1\ddot\theta_1=T_M-T_s-b_1\dot\theta_1 \qquad J_2\ddot\theta_2=T_s-T_L-b_2\dot\theta_2$$

The clamping with $\max$ and $\min$ prevents the damper from producing a physically impossible pulling torque at separation, a known pitfall of the naive "spring plus damper outside the gap" formulation (see the survey by Nordin and Gutman, "Controlling mechanical systems with backlash", *Automatica*, 2002). Inside the gap the two inertias are decoupled and the load coasts subject only to its own friction and load torque.

#### Impact at gap closure

When the motor crosses the gap and contacts the load with relative speed $\Delta\omega$, energy balance for an undamped linear contact of stiffness $k$ gives an estimate of peak contact torque:

$$T_{peak}\approx\Delta\omega\sqrt{k\,J_{red}}\qquad J_{red}=\frac{J_1J_2}{J_1+J_2}$$

For $\Delta\omega=5$ rad/s, $k=5000$ N·m/rad, and $J_{red}=10^{-3}$ kg·m²: $T_{peak}\approx5\sqrt{5}\approx11.2$ N·m. Real contacts are damped and non-ideal, so treat this as an upper-bound style estimate. Repeated impacts drive tooth fatigue and noise, motivating low approach velocity through the gap.

#### Describing function of backlash

With slope $1$ and half-width $b$ (total play $2b$), the describing function for input amplitude $A>b$ is complex, because backlash introduces phase lag:

$$N(A)=\frac{1}{\pi}\left[\frac{\pi}{2}+\arcsin(1-\tfrac{2b}{A})+2\left(1-\tfrac{2b}{A}\right)\sqrt{\tfrac{b}{A}\left(1-\tfrac{b}{A}\right)}\right]-j\,\frac{4b}{\pi A}\left(1-\frac{b}{A}\right)$$

For $A\le b$ the output does not move and $N=0$. As $A\to\infty$, $N\to1$. The magnitude and phase lag vary with amplitude, so a loop containing backlash can be stable for large signals and oscillate at small ones (or the reverse).

**Harmonic balance (limit cycle prediction).** For a loop with linear part $G(j\omega)$ and a nonlinearity described by $N(A)$, a self-sustained oscillation of amplitude $A$ and frequency $\omega$ is predicted where:

$$1+N(A)\,G(j\omega)=0\quad\Longleftrightarrow\quad G(j\omega)=-\frac{1}{N(A)}$$

Graphically, this is an intersection of the Nyquist locus of $G(j\omega)$ with the locus of $-1/N(A)$, which for backlash lies in the third quadrant and approaches $-1$ for large $A$. Stability of the predicted cycle can be judged by whether points on the $-1/N(A)$ locus, as $A$ increases past the intersection, are inside or outside the region encircled by $G(j\omega)$ (Loeb criterion, for open-loop stable $G$). The describing function method assumes the linear part low-pass filters higher harmonics, so predictions are approximate and should be confirmed by simulation.

**Example**

The following script verifies the analytical describing function against a numerical Fourier analysis of the play operator, with $b=0.5$.

```python
import math

def play(u, y_prev, b):
    return min(max(y_prev, u - b), u + b)

def df_numeric(A, b, n=20000):
    y, t_ys = 0.0, []
    for k in range(2 * n):                  # two periods: settle, then measure
        th = 2 * math.pi * k / n
        y = play(A * math.sin(th), y, b)
        if k >= n:
            t_ys.append((th, y))
    a1 = 2.0 / n * sum(y * math.cos(th) for th, y in t_ys)
    b1 = 2.0 / n * sum(y * math.sin(th) for th, y in t_ys)
    return complex(b1, a1) / A

def df_analytic(A, b):
    r = 1 - 2 * b / A
    re = (math.pi / 2 + math.asin(r) + 2 * r * math.sqrt((b / A) * (1 - b / A))) / math.pi
    im = -4 * b / (math.pi * A) * (1 - b / A)
    return complex(re, im)

b = 0.5
print("  A/b   |N| num  phase num   |N| ana  phase ana")
for ratio in (1.5, 2.0, 4.0, 10.0):
    A = ratio * b
    n1, n2 = df_numeric(A, b), df_analytic(A, b)
    print(f"{ratio:5.1f}  {abs(n1):8.4f} {math.degrees(math.atan2(n1.imag, n1.real)):9.2f} deg  {abs(n2):8.4f} {math.degrees(math.atan2(n2.imag, n2.real)):9.2f} deg")
```

**Output**

```text
  A/b   |N| num  phase num   |N| ana  phase ana
  1.5    0.4064    -44.12 deg    0.4064    -44.12 deg
  2.0    0.5927    -32.48 deg    0.5927    -32.48 deg
  4.0    0.8392    -16.53 deg    0.8392    -16.53 deg
  10.0    0.9549     -6.89 deg    0.9549     -6.89 deg
```

Small signals (near $A\approx b$) experience both severe gain reduction and up to roughly $44^\circ$ or more of phase lag, which is why backlash mainly hurts fine positioning near the setpoint.

#### Static nonlinearity shapes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" role="img">
<title>Static Actuator Nonlinearities (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Static Actuator Nonlinearities (svg_diagram)</text>
<line x1="30" y1="135" x2="210" y2="135" stroke="currentColor" stroke-width="1" />
<line x1="120" y1="45" x2="120" y2="225" stroke="currentColor" stroke-width="1" />
<polyline points="45,175 80,175 160,95 195,95" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="198" y="90" font-family="sans-serif" font-size="12" fill="currentColor">+S</text>
<text x="48" y="192" font-family="sans-serif" font-size="12" fill="currentColor">-S</text>
<text x="205" y="150" font-family="sans-serif" font-size="12" fill="currentColor">u</text>
<text x="126" y="55" font-family="sans-serif" font-size="12" fill="currentColor">v</text>
<text x="120" y="248" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Saturation</text>
<line x1="270" y1="135" x2="450" y2="135" stroke="currentColor" stroke-width="1" />
<line x1="360" y1="45" x2="360" y2="225" stroke="currentColor" stroke-width="1" />
<polyline points="290,175 330,135 390,135 430,95" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="318" y="152" font-family="sans-serif" font-size="12" fill="currentColor">-d</text>
<text x="386" y="152" font-family="sans-serif" font-size="12" fill="currentColor">+d</text>
<text x="445" y="150" font-family="sans-serif" font-size="12" fill="currentColor">u</text>
<text x="366" y="55" font-family="sans-serif" font-size="12" fill="currentColor">v</text>
<text x="360" y="248" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Dead zone</text>
<line x1="510" y1="135" x2="690" y2="135" stroke="currentColor" stroke-width="1" />
<line x1="600" y1="45" x2="600" y2="225" stroke="currentColor" stroke-width="1" />
<path d="M540,175 L620,95 L660,95 L580,175 Z" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2.5" />
<line x1="597" y1="118" x2="637" y2="118" stroke="currentColor" stroke-width="1.5" />
<text x="617" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">2b</text>
<text x="685" y="150" font-family="sans-serif" font-size="12" fill="currentColor">u</text>
<text x="606" y="55" font-family="sans-serif" font-size="12" fill="currentColor">y</text>
<text x="600" y="248" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Backlash (play operator)</text>
</svg>

#### Effects of backlash on control performance

- **Hunting (limit cycles):** integral action on a load-side measurement keeps pushing the motor across the gap, so the load oscillates around the target.
- **Phase margin loss:** amplitude-dependent phase lag (see the describing function) reduces stability margin at small amplitudes.
- **Position error and repeatability:** load position differs by up to $r\beta$ depending on approach direction.
- **Impact and wear:** repeated gap closure at nonzero relative speed causes shock loads, noise, and tooth damage.
- **Estimation errors:** motor-side encoders do not observe the gap, so motor-referred position, torque, and load estimates are wrong while the gear is not in contact.

**Example**

A position loop cascades a PI controller (acting on load position) with an ideal speed loop modeled as a first-order lag ($\tau=10$ ms), driving a motor whose angle passes through a play operator (half-width $b=2$ mrad, total play $4$ mrad). The plant $\dfrac{1}{s(\tau s+1)}$ with PI control is linearly stable for $K_i<K_p/\tau=3000$, so any sustained oscillation observed below that value is caused by the backlash.

```python
def run(Kp, Ki, e_db=0.0, b=0.002, tau=0.01, ref=1.0, t_end=60.0, dt=1e-4):
    th_m = th_l = xi = wv = 0.0
    hist = []
    for _ in range(int(t_end / dt)):
        e = ref - th_l                        # load-side position error
        if abs(e) > e_db:                     # optional integrator gate
            xi += dt * Ki * e
        w_ref = Kp * e + xi                   # PI outer loop -> speed reference
        wv += dt * (w_ref - wv) / tau         # closed speed loop as first-order lag
        th_m += dt * wv                       # motor angle
        th_l = min(max(th_l, th_m - b), th_m + b)   # play operator (half-width b)
        hist.append(th_l)
    return hist, dt

def report(hist, dt, ref=1.0):
    seg = hist[len(hist) * 2 // 3:]           # last 20 s
    pp = (max(seg) - min(seg)) * 1e3
    err = (ref - seg[-1]) * 1e3
    mid = 0.5 * (max(seg) + min(seg))
    ups = [k for k in range(1, len(seg)) if seg[k - 1] < mid <= seg[k]]
    per = (ups[-1] - ups[0]) / (len(ups) - 1) * dt if len(ups) > 2 else float("nan")
    return pp, err, per

print(" Kp   Ki   gate[mrad]  p-p[mrad]  final err[mrad]  period[s]")
for Kp, Ki, gate in ((30, 600, 0.0), (30, 100, 0.0), (30, 600, 0.003)):
    h, dt = run(Kp, Ki, gate)
    pp, err, per = report(h, dt)
    print(f"{Kp:3d} {Ki:5d} {gate*1e3:9.1f} {pp:11.3f} {err:15.3f} {per:11.3f}")
```

**Output**

```text
 Kp   Ki   gate[mrad]  p-p[mrad]  final err[mrad]  period[s]
 30   600       0.0       2.903          -1.451       0.305
 30   100       0.0       0.000           0.000         nan
 30   600       3.0       0.000          -1.591         nan
```

Interpretation: with $K_i=600$ (linearly well inside the stable region) the load hunts with a sustained peak-to-peak amplitude of about 2.9 mrad and a period near 0.3 s. Reducing integral action to $K_i=100$ removes the cycle and the error converges to zero. Gating the integrator (freezing it when $|e|<3$ mrad) also stops hunting but leaves a residual error within the gap (about 1.6 mrad here). The result depends on the specific parameters and the kinematic model, but it illustrates the standard trade-off: integral action improves steady-state accuracy, yet with backlash it can sustain oscillation.

#### Backlash compensation strategies

| Category | Technique | Notes |
| --- | --- | --- |
| Mechanical | Preloaded split gears, spring-loaded or dual-pinion racks, preloaded ball-screw nuts, zero-backlash couplings | Removes the gap but adds friction and wear |
| Mechanical | Low-backlash reducer types (cycloidal, strain wave, precision planetary) or direct drive | Cost and stiffness trade-offs |
| Electrical | Dual-motor master-slave with bias torque | See below |
| Control | Load-side (dual-loop) feedback, reduced or gated integral action | Simple and widely used |
| Control | Backlash inverse (dead-zone pre-compensator) | Requires knowledge of $b$ and direction; sensitive to errors |
| Control | Adaptive inverse, observers, describing-function-based design | Higher complexity; needs identification |
| Motion planning | Unidirectional approach to targets, low velocity crossing the gap, jerk limiting | Reduces both hunting and impact |

**Electrical anti-backlash (bias torque).** Two motors drive the same load through separate gear paths. For torque demand $T_c$ and bias $T_b$ (larger than the friction and load torque needed to keep both flanks loaded), a common scheme commands:

$$T_1=\frac{T_c}{2}+T_b, \qquad T_2=\frac{T_c}{2}-T_b \qquad \text{for } |T_c|\text{ small}$$

so the two motors continuously oppose each other and both gear flanks stay in contact. At higher demand, the bias is reduced or removed and both motors push in the same direction, since the load torque then keeps one flank loaded. The trade-off is added heat and wear at low load.

**Dead-zone inverse (pre-compensator).** For a dead-zone model, the compensator adds a jump of $\pm b$ in the direction of the command so that the gap is crossed immediately when the command changes sign. It assumes an accurate value of $b$ and reliable command direction; an overestimated $b$ causes overshoot and chatter, so it is usually combined with adaptation or conservative gains. It is not directly valid for the play-operator (hysteresis) model, which needs knowledge of the current contact state.

#### Identifying and tracking backlash

With both a motor-side encoder (position $\theta_m$, gear ratio $i$) and a load-side encoder ($\theta_L$), the twist is:

$$\Delta\theta=\frac{\theta_m}{i}-\theta_L$$

Plotting $\Delta\theta$ against motor torque (from current, $T\approx K_t\,i_q\,i\,\eta$ at the output) during slow low-torque reversals shows a plateau of near-zero torque across the gap (width $\approx\beta$) and a steeper region whose slope gives the contact stiffness. Repeating the test periodically and at several shaft positions provides a health indicator. The test should use slow, low-amplitude motion so friction and dynamic effects stay small.

### Combined Design Workflow

```mermaid
flowchart TD
    A["Define task: stroke, speed, accuracy, load, duty cycle"] --> B["Establish limits: voltage, current, torque, thermal, speed, stroke"]
    B --> C["Shape reference so demanded acceleration and jerk stay within limits"]
    C --> D["Model actuator dynamics: current loop lag, delay, resonance"]
    D --> E["Design cascade loops with time-scale separation"]
    E --> F["Add anti-windup to every saturating stage"]
    F --> G{"Backlash significant for accuracy or stability?"}
    G -->|"yes"| H["Choose mechanical, electrical, or control compensation and gate integral action"]
    G -->|"no"| I["Verify by simulation with all nonlinearities"]
    H --> I
    I --> J["Commission and log limit flags, integrator states, lost motion"]
    J --> K["Update digital twin and tune from field data"]
```

### Implementation Considerations in Digital Drives

- **Sampling and delay:** account for the effective delay ($\approx1.5\,T_s$ for typical single-update PWM) when computing margins.
- **Limit ordering:** apply limits in the same order as the physical constraints (speed loop output $\to$ current limit $\to$ voltage limit), and back-calculate at each stage.
- **Inverter dead time:** compensating dead-time voltage errors reduces zero-crossing distortion of current, which otherwise adds a dead-zone-like nonlinearity at low speed.
- **Numerical range:** use saturating operations in fixed-point code, and scale integrators so they cannot overflow.
- **Rate limits:** if the command changes faster than the power stage can follow, add an explicit rate limiter and include it in the anti-windup path.

### Monitoring and Industry 4.0 Integration

Useful diagnostic signals derived from these effects:

- **Saturation duty:** fraction of time at current, torque, or voltage limit. Persistently high duty suggests undersized components or overly aggressive profiles.
- **Integrator state and anti-windup activity:** frequent back-calculation events indicate demand outside actuator capability.
- **Thermal derating events:** count and duration of current-limit reductions.
- **Following error statistics:** trend in RMS and peak error during standard test moves.
- **Estimated backlash/lost motion:** growth signals gear or coupling wear.
- **Hunting signature:** narrow-band oscillation in load-side error at a stable frequency and amplitude near standstill.

Drives expose status through standardized profiles. For example, the CiA 402 drive profile defines an "internal limit active" bit in the statusword (bit 11; confirm against the specific device manual), and PROFIdrive and IEC 61800-7 define generic drive interfaces. Data can be forwarded through an edge gateway using OPC UA (IEC 62541) or MQTT to historians and analytics.

A **digital twin** of the axis includes the cascade controller, actuator lag and delay, saturation and thermal limits, and a backlash-capable two-inertia model. Uses include:

- Virtual commissioning: test anti-windup, profile limits, and hunting behavior before machine start-up.
- Parameter estimation: update $b$, $k$, and friction from logged twist and torque data.
- What-if analysis: evaluate how increased backlash affects accuracy and stability margins.
- Maintenance triggers: flag when the estimated backlash or saturation duty crosses thresholds.

Estimates from noisy field data carry uncertainty, and thresholds should be based on validated baselines rather than fixed universal values.

### Safety and Standards

- A controller current or torque limit is a performance and protection feature, not a safety function, unless it is designed, verified, and validated as one. Safety-related drive functions (for example Safe Torque Off and safely limited torque) are specified in IEC 61800-5-2, and machinery safety design follows ISO 12100 and ISO 13849-1.
- Do not rely on backlash, friction, or gear self-locking to hold loads. Use rated holding brakes.
- Stored elastic energy (windup) can release suddenly when a brake or coupling disengages.
- Behavior of limits, thermal models, and anti-windup varies between drive products, so verify against the manufacturer's documentation.

### Common Pitfalls

- Tuning with small-signal linear models and never testing with full-amplitude commands that saturate.
- Applying anti-windup only to the outer loop, leaving inner loops (for example dq current integrators) to wind up.
- Ignoring voltage-limited torque at high speed, where back-EMF reduces available current.
- Using high integral gain on load-side position with a gearbox that has backlash.
- Assuming backlash is constant. It changes with wear, temperature, and position.
- Applying dead-zone inversion with an inaccurate $b$, which converts backlash into chatter.
- Forgetting that motor-side encoders do not see the gap, so motor-side position is not load position.
- Treating simulated overshoot and settling results as guarantees. Model mismatch, discretization, and unmodeled dynamics change real behavior.

**Key Points**

- Actuator dynamics (current-loop lag, sampling delay, resonance) determine how much bandwidth the outer loops can use. Phase loss from delay is $\omega_cT_d$ and from a lag is $\arctan(\omega_c/\omega_a)$.
- Saturation arises from voltage, current, torque, speed, rate, and thermal limits. The available torque envelope shrinks with speed because back-EMF consumes voltage.
- Integrator windup is prevented by clamping or back-calculation applied at every saturating stage, together with reference shaping that respects $\alpha_{max}$.
- Backlash is a hysteresis with memory, described by the play operator $y[k]=\min(\max(y[k-1],u[k]-b),u[k]+b)$. Its describing function has amplitude-dependent gain and phase lag, and it can sustain limit cycles even when the linearized loop is stable.
- Integral action on load-side feedback combined with backlash causes hunting. Reduced or gated integral action, mechanical preload, bias torque, and unidirectional approach are the standard remedies.
- Saturation flags, integrator states, following error, and lost-motion estimates are valuable Industry 4.0 health and performance signals.

**Conclusion**

Real actuators combine lag, delay, hard limits, and mechanical play, and each of these constrains what a controller can achieve. Effective design starts from the actual limit envelope, shapes commands to remain within it, protects every integrator with anti-windup, and treats backlash as a hysteretic element whose effects (hunting, phase loss, impact) are managed through mechanical choices, control structure, and motion planning. In CPS and Industry 4.0 deployments, these nonlinearities become observable, trendable quantities: limit flags, saturation duty, integrator activity, and lost-motion estimates feed digital twins and condition monitoring so that performance degradation is detected and corrected before it becomes a failure.

**Related Topics**

- Anti-windup design for cascaded and multivariable systems (conditioning technique, dynamic limits)
- Field-oriented control, current limiting, and field weakening in PMSM drives
- Describing function analysis and Loeb criterion for limit cycle prediction
- Friction modeling (Coulomb, Stribeck, LuGre) and stick-slip compensation
- Torsional resonance, notch filters, and active damping in two-mass systems
- Dual-loop position control and load-side encoder integration
- Model predictive control with input and rate constraints
- Motor thermal modeling, $I^2t$ protection, and derating strategies
- Hydraulic servo valve dynamics and pressure-flow nonlinearity
- Backlash identification, adaptive inverse compensation, and observer-based methods
- Condition monitoring for gear wear and lost-motion trending
- Virtual commissioning and digital twin validation of axis controllers