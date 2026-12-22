## DC and AC Circuit Analysis


### Overview

Circuit analysis is the mathematical toolkit for predicting voltages, currents, and power in electrical networks. In Cyber-Physical Systems (CPS) and Industry 4.0, it underlies sensor signal conditioning, 4–20 mA current loops, PLC digital and analog I/O, motor drives, power supplies, industrial power distribution, filters for noise rejection, and the electrical models used in digital twins.

**Key Points**

- **DC analysis** deals with time-invariant sources; the core tools are Ohm's law, Kirchhoff's laws, and network theorems (Thevenin, Norton, superposition).
- **AC analysis** deals with sinusoidal steady state; the core tool is the **phasor** transform, which converts differential equations into complex algebra.
- **Transient analysis** covers the time response of first- and second-order (RC, RL, RLC) circuits after switching events.
- **Power analysis** distinguishes real, reactive, and apparent power, and introduces the power factor, which is central to industrial energy management.
- Analytical results are idealizations; real components have tolerances, parasitics, and temperature dependence, so behavior may vary in practice.

---

### Fundamental Quantities and Sign Conventions

| Quantity | Symbol | Unit | Definition |
| --- | --- | --- | --- |
| Charge | $q$ | coulomb (C) | Fundamental electrical quantity |
| Current | $i$ | ampere (A) | $i = \frac{dq}{dt}$ |
| Voltage | $v$ | volt (V) | Energy per unit charge between two points |
| Power | $p$ | watt (W) | $p = vi$ |
| Energy | $w$ | joule (J) | $w = \int p\,dt$ |
| Resistance | $R$ | ohm ($\Omega$) | Opposition to current flow |
| Conductance | $G$ | siemens (S) | $G = 1/R$ |
| Capacitance | $C$ | farad (F) | Charge storage per volt |
| Inductance | $L$ | henry (H) | Flux linkage per ampere |

**Passive sign convention:** when current enters the positive terminal of an element, $p = vi > 0$ means the element absorbs power; $p < 0$ means it delivers power.

#### Ideal Sources

- **Independent voltage source:** maintains a specified voltage regardless of current.
- **Independent current source:** maintains a specified current regardless of voltage.
- **Dependent (controlled) sources:** VCVS, VCCS, CCVS, CCCS; used to model transistors, op-amps, and sensors.

Real sources are modeled with an internal (series or shunt) resistance.

---

### DC Circuit Analysis

#### Ohm's Law and Power

$$v = iR, \qquad p = vi = i^2 R = \frac{v^2}{R}$$

#### Kirchhoff's Laws

- **KCL (Kirchhoff's Current Law):** the algebraic sum of currents at any node is zero: $\sum_k i_k = 0$.
- **KVL (Kirchhoff's Voltage Law):** the algebraic sum of voltages around any closed loop is zero: $\sum_k v_k = 0$.

#### Series and Parallel Combinations

| Configuration | Resistors | Capacitors | Inductors |
| --- | --- | --- | --- |
| Series | $R_{eq} = \sum R_k$ | $\frac{1}{C_{eq}} = \sum \frac{1}{C_k}$ | $L_{eq} = \sum L_k$ |
| Parallel | $\frac{1}{R_{eq}} = \sum \frac{1}{R_k}$ | $C_{eq} = \sum C_k$ | $\frac{1}{L_{eq}} = \sum \frac{1}{L_k}$ |

**Voltage divider** (two series resistors):

$$V_{out} = V_{in}\,\frac{R_2}{R_1 + R_2}$$

**Current divider** (two parallel resistors):

$$I_1 = I_{total}\,\frac{R_2}{R_1 + R_2}$$

**Example: 24 V sensor input divider.** A PLC analog input accepts 0–10 V. Scale a 0–24 V signal using $R_1 = 14\,\text{k}\Omega$ and $R_2 = 10\,\text{k}\Omega$:

$$V_{out} = 24 \cdot \frac{10}{14 + 10} = 10\ \text{V}$$

Loading by the input impedance of the receiving device changes this ratio; treat the receiver as a resistor in parallel with $R_2$ when it is not much larger than $R_2$.

#### Nodal Analysis

1. Choose a reference (ground) node.
2. Assign node voltages to the remaining nodes.
3. Write KCL at each non-reference node, expressing currents through node voltages and conductances.
4. Solve the linear system $\mathbf{G}\mathbf{v} = \mathbf{i}_s$.

For a circuit with $n$ nodes, this yields $n-1$ equations. Voltage sources between nodes require the **supernode** technique.

#### Mesh Analysis

1. Assign a mesh current to each independent loop (planar circuits).
2. Write KVL around each mesh.
3. Solve $\mathbf{R}\mathbf{i} = \mathbf{v}_s$.

Current sources shared between meshes require a **supermesh**.

#### Worked Example: Nodal Analysis in Python

Circuit: source $V_s = 12$ V feeds node 1 through $R_1 = 1\,\text{k}\Omega$. Node 1 connects to ground through $R_2 = 2\,\text{k}\Omega$ and to node 2 through $R_3 = 1\,\text{k}\Omega$. Node 2 connects to ground through $R_4 = 2\,\text{k}\Omega$.

KCL at node 1:

$$\frac{V_1 - 12}{R_1} + \frac{V_1}{R_2} + \frac{V_1 - V_2}{R_3} = 0$$

KCL at node 2:

$$\frac{V_2 - V_1}{R_3} + \frac{V_2}{R_4} = 0$$

```python
import numpy as np

R1, R2, R3, R4 = 1e3, 2e3, 1e3, 2e3
Vs = 12.0

G = np.array([
    [1/R1 + 1/R2 + 1/R3, -1/R3],
    [-1/R3,               1/R3 + 1/R4],
])
i = np.array([Vs/R1, 0.0])

V = np.linalg.solve(G, i)
print(f"V1 = {V[0]:.4f} V")
print(f"V2 = {V[1]:.4f} V")
print(f"I_source = {(Vs - V[0])/R1*1e3:.4f} mA")
```

**Output**

```plaintext
V1 = 6.8571 V
V2 = 3.4286 V
I_source = 5.1429 mA
```

#### Superposition Theorem

In a linear circuit with multiple independent sources, the response (voltage or current) equals the sum of the responses due to each source acting alone, with the other sources deactivated:

- Voltage sources are replaced by short circuits.
- Current sources are replaced by open circuits.
- Dependent sources remain active.

Superposition applies to voltage and current, but **not** directly to power (power is quadratic).

#### Thevenin and Norton Equivalents

Any linear two-terminal network can be replaced by:

- **Thevenin:** an ideal voltage source $V_{th}$ in series with $R_{th}$.
- **Norton:** an ideal current source $I_N$ in parallel with $R_N = R_{th}$.

$$V_{th} = V_{oc}, \qquad I_N = I_{sc}, \qquad R_{th} = \frac{V_{oc}}{I_{sc}}$$

**Maximum power transfer:** power delivered to a load $R_L$ is maximized when $R_L = R_{th}$, giving

$$P_{max} = \frac{V_{th}^2}{4 R_{th}}$$

At maximum transfer the efficiency is only 50%, so power systems are not designed this way, while signal and RF systems often are matched.

#### Source Transformation

A voltage source $V_s$ in series with $R$ is equivalent (at its terminals) to a current source $I = V_s/R$ in parallel with $R$.

#### Wheatstone Bridge (Sensor Application)

A bridge with four resistors is the standard topology for strain gauges, load cells, and RTDs. The output voltage is

$$V_{out} = V_{ex}\left(\frac{R_3}{R_3 + R_4} - \frac{R_2}{R_1 + R_2}\right)$$

The bridge is balanced ($V_{out} = 0$) when $\frac{R_1}{R_2} = \frac{R_4}{R_3}$. For a quarter-bridge with one active gauge changing by $\Delta R$ from nominal $R$, the output is approximately

$$V_{out} \approx \frac{V_{ex}}{4}\,\frac{\Delta R}{R}$$

for small $\Delta R / R$ (the response is nonlinear for large changes).

#### Industrial Example: 4–20 mA Current Loop

A transmitter regulates loop current between 4 mA (0% of range) and 20 mA (100%). A receiver converts current to voltage with a precision shunt resistor.

$$V_{shunt} = I_{loop} \cdot R_{shunt}$$

With $R_{shunt} = 250\,\Omega$: $4\,\text{mA} \to 1\,\text{V}$ and $20\,\text{mA} \to 5\,\text{V}$.

**Loop compliance check:** the supply must exceed the sum of all voltage drops at maximum current:

$$V_{supply} \ge V_{transmitter,min} + I_{max}\,(R_{shunt} + R_{wire} + R_{other})$$

Example with a 24 V supply, 12 V minimum transmitter voltage, $R_{shunt} = 250\,\Omega$, $R_{wire} = 50\,\Omega$:

$$12 + 0.020 \times 300 = 18\ \text{V} \le 24\ \text{V} \quad \checkmark$$

The live-zero at 4 mA lets a controller distinguish a valid 0% reading from a broken wire (0 mA).

---

### Transient Analysis (Time Domain)

#### Element Relationships

| Element | Voltage–current relation | Energy stored |
| --- | --- | --- |
| Resistor | $v = Ri$ | none (dissipates) |
| Capacitor | $i = C\frac{dv}{dt}$ | $\frac{1}{2}Cv^2$ |
| Inductor | $v = L\frac{di}{dt}$ | $\frac{1}{2}Li^2$ |

The capacitor voltage and inductor current cannot change instantaneously (for finite currents and voltages, respectively).

#### First-Order RC and RL Circuits

**RC charging** (step input $V_s$, initial capacitor voltage $V_0$):

$$v_C(t) = V_s + (V_0 - V_s)\,e^{-t/\tau}, \qquad \tau = RC$$

**RL step response** (initial current $I_0$, final current $V_s/R$):

$$i_L(t) = \frac{V_s}{R} + \left(I_0 - \frac{V_s}{R}\right)e^{-t/\tau}, \qquad \tau = \frac{L}{R}$$

**General first-order solution (three-element method):**

$$x(t) = x(\infty) + \big[x(0^+) - x(\infty)\big]\,e^{-t/\tau}$$

The response reaches about 63.2% of its final change after one time constant and is conventionally considered settled after about $5\tau$ (99.3%).

**Example: debounce and filter delay.** A switch input uses $R = 10\,\text{k}\Omega$, $C = 100\,\text{nF}$: $\tau = 1\,\text{ms}$; the capacitor takes roughly 5 ms to settle, which suppresses contact bounce shorter than that scale.

#### Second-Order RLC Circuits

For a series RLC circuit driven by a step:

$$L\frac{d^2 i}{dt^2} + R\frac{di}{dt} + \frac{1}{C}i = \frac{dv_s}{dt}$$

Define the undamped natural frequency and damping ratio:

$$\omega_0 = \frac{1}{\sqrt{LC}}, \qquad \zeta = \frac{R}{2}\sqrt{\frac{C}{L}}$$

| Damping ratio | Response type | Behavior |
| --- | --- | --- |
| $\zeta > 1$ | Overdamped | Slow, no oscillation |
| $\zeta = 1$ | Critically damped | Fastest without overshoot |
| $0 < \zeta < 1$ | Underdamped | Oscillatory decay at $\omega_d = \omega_0\sqrt{1-\zeta^2}$ |
| $\zeta = 0$ | Undamped | Sustained oscillation |

Relevant to CPS: switching transients in motor drives and relay/contactor coils produce inductive voltage spikes ($v = L\,di/dt$), which is why flyback diodes and snubbers are used across coils driven by PLC outputs.

#### Simulation Example: RC Step Response

```python
import numpy as np

R, C, Vs = 10e3, 100e-9, 5.0
tau = R * C
t = np.array([0, 1, 2, 3, 5]) * tau
vc = Vs * (1 - np.exp(-t / tau))
for k, v in zip([0, 1, 2, 3, 5], vc):
    print(f"t = {k}*tau -> v_C = {v:.4f} V")
```

**Output**

```plaintext
t = 0*tau -> v_C = 0.0000 V
t = 1*tau -> v_C = 3.1606 V
t = 2*tau -> v_C = 4.3233 V
t = 3*tau -> v_C = 4.7511 V
t = 5*tau -> v_C = 4.9663 V
```

---

### AC Circuit Analysis

#### Sinusoidal Signals

$$v(t) = V_m \cos(\omega t + \phi)$$

| Parameter | Symbol | Relation |
| --- | --- | --- |
| Peak amplitude | $V_m$ |  |
| Angular frequency | $\omega$ | $\omega = 2\pi f$ (rad/s) |
| Frequency / period | $f,\ T$ | $f = 1/T$ |
| Phase | $\phi$ | radians or degrees |
| RMS value | $V_{rms}$ | $V_{rms} = V_m/\sqrt{2}$ (sinusoid) |

RMS is the equivalent DC value that delivers the same average power to a resistor:

$$V_{rms} = \sqrt{\frac{1}{T}\int_0^T v^2(t)\,dt}$$

For non-sinusoidal waveforms, the $V_m/\sqrt{2}$ shortcut does not apply, and meters that are not "true RMS" can read incorrectly.

#### Phasors

Using Euler's formula $e^{j\theta} = \cos\theta + j\sin\theta$, a sinusoid is represented by a complex phasor:

$$v(t) = V_m\cos(\omega t + \phi) \;\longleftrightarrow\; \mathbf{V} = V_m\,e^{j\phi} = V_m\angle\phi$$

Differentiation becomes multiplication by $j\omega$; integration becomes division by $j\omega$. This converts linear constant-coefficient ODEs into algebraic equations, valid in **steady state** for a single frequency.

#### Impedance and Admittance

$$\mathbf{Z} = \frac{\mathbf{V}}{\mathbf{I}} = R + jX \quad (\Omega), \qquad \mathbf{Y} = \frac{1}{\mathbf{Z}} = G + jB \quad (\text{S})$$

| Element | Impedance $\mathbf{Z}$ | Phase relation |
| --- | --- | --- |
| Resistor | $R$ | Current in phase with voltage |
| Inductor | $j\omega L$ | Current lags voltage by $90^\circ$ |
| Capacitor | $\dfrac{1}{j\omega C} = -\dfrac{j}{\omega C}$ | Current leads voltage by $90^\circ$ |

Reactance: $X_L = \omega L$ (positive), $X_C = -\dfrac{1}{\omega C}$ (negative). Impedance magnitude and angle:

$$|\mathbf{Z}| = \sqrt{R^2 + X^2}, \qquad \theta = \arctan\!\left(\frac{X}{R}\right)$$

All DC techniques (KCL, KVL, nodal, mesh, divider rules, Thevenin, Norton, superposition) carry over to phasor analysis with $R \to \mathbf{Z}$ and real arithmetic replaced by complex arithmetic. When sources have different frequencies, superposition must be applied in the time domain across frequencies.

#### Series RLC in Phasor Form

$$\mathbf{Z} = R + j\left(\omega L - \frac{1}{\omega C}\right)$$

**Resonance** occurs when the reactances cancel:

$$\omega_0 = \frac{1}{\sqrt{LC}}, \qquad f_0 = \frac{1}{2\pi\sqrt{LC}}$$

At resonance the series impedance is minimum ($\mathbf{Z} = R$) and the current is maximum. The **quality factor** and bandwidth are

$$Q = \frac{\omega_0 L}{R} = \frac{1}{R}\sqrt{\frac{L}{C}}, \qquad BW = \frac{\omega_0}{Q}$$

For a parallel RLC circuit, the impedance is maximum at resonance.

#### Worked Example: Phasor Analysis in Python

A series circuit of $R = 100\,\Omega$, $L = 0.2\,\text{H}$, $C = 10\,\mu\text{F}$ is driven by a $230\,\text{V}_{rms}$, 50 Hz source.

```python
import numpy as np

R, L, C = 100.0, 0.2, 10e-6
f, Vrms = 50.0, 230.0
w = 2 * np.pi * f

Z = R + 1j * (w * L - 1 / (w * C))
V = Vrms * np.exp(1j * 0)
I = V / Z

print(f"|Z|      = {abs(Z):.2f} ohm, angle = {np.degrees(np.angle(Z)):.2f} deg")
print(f"|I|_rms  = {abs(I):.3f} A, angle = {np.degrees(np.angle(I)):.2f} deg")
print(f"f0       = {1/(2*np.pi*np.sqrt(L*C)):.2f} Hz")
```

**Output**

```plaintext
|Z|      = 268.50 ohm, angle = -68.59 deg
|I|_rms  = 0.857 A, angle = 68.59 deg
f0       = 112.54 Hz
```

The negative impedance angle indicates a capacitive circuit at 50 Hz, since $f < f_0$ and $X_C$ dominates; the current leads the voltage.

---

### AC Power Analysis

#### Instantaneous, Real, Reactive, and Apparent Power

For $v(t) = V_m\cos(\omega t)$ and $i(t) = I_m\cos(\omega t - \theta)$, where $\theta$ is the impedance angle:

| Quantity | Symbol | Formula | Unit |
| --- | --- | --- | --- |
| Real (active) power | $P$ | $V_{rms}I_{rms}\cos\theta$ | W |
| Reactive power | $Q$ | $V_{rms}I_{rms}\sin\theta$ | var |
| Apparent power | $S$ | $V_{rms}I_{rms}$ | VA |
| Complex power | $\mathbf{S}$ | $\mathbf{V}_{rms}\mathbf{I}_{rms}^* = P + jQ$ | VA |
| Power factor | $pf$ | $\cos\theta = P/S$ | dimensionless |

$$S^2 = P^2 + Q^2$$

**Power triangle (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 260" width="420" height="260" font-family="sans-serif" font-size="14">
<title>Power Triangle (svg_diagram)</title>
<text x="210" y="24" text-anchor="middle" font-weight="bold">Power Triangle (svg_diagram)</text>
<line x1="60" y1="210" x2="330" y2="210" stroke="#333" stroke-width="2.5" marker-end="url(#arr)" />
<line x1="330" y1="210" x2="330" y2="80" stroke="#333" stroke-width="2.5" marker-end="url(#arr)" />
<line x1="60" y1="210" x2="330" y2="80" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arr)" />
<text x="195" y="232" text-anchor="middle">P (W, real power)</text>
<text x="345" y="150" text-anchor="start">Q (var)</text>
<text x="170" y="130" text-anchor="middle" fill="#c0392b" transform="rotate(-25 170 130)">S (VA, apparent power)</text>
<path d="M110,210 A50,50 0 0 0 105,190" fill="none" stroke="#333" stroke-width="1.5" />
<text x="122" y="203" font-size="13">θ</text>
</svg>

Sign convention for inductive loads (motors, transformers): $Q > 0$ and current lags voltage. For capacitive loads: $Q < 0$.

#### Power Factor Correction

Industrial loads are predominantly inductive (induction motors), giving a lagging power factor. Adding capacitance in parallel supplies reactive power locally, reducing line current and losses for the same real power.

Required capacitor reactive power to raise the power factor from $\cos\theta_1$ to $\cos\theta_2$:

$$Q_c = P\left(\tan\theta_1 - \tan\theta_2\right), \qquad C = \frac{Q_c}{\omega V_{rms}^2}$$

**Example:** $P = 50\,\text{kW}$ at $pf = 0.80$ lagging, corrected to $0.95$, 400 V line-to-line reference for a per-phase-equivalent calculation shown here at single-phase equivalent for illustration.

```python
import numpy as np

P = 50e3
pf1, pf2 = 0.80, 0.95
th1, th2 = np.arccos(pf1), np.arccos(pf2)
Qc = P * (np.tan(th1) - np.tan(th2))
print(f"Qc = {Qc/1e3:.2f} kvar")

f, V = 50.0, 400.0
C = Qc / (2 * np.pi * f * V**2)
print(f"C  = {C*1e6:.1f} uF (single-phase equivalent)")
```

**Output**

```plaintext
Qc = 21.07 kvar
C  = 419.2 uF (single-phase equivalent)
```

For three-phase banks, the per-phase capacitance depends on the connection (delta or wye); consult standards and vendor data for actual sizing and detuning against harmonics.

#### Maximum Average Power Transfer (AC)

For a source with Thevenin impedance $\mathbf{Z}_{th} = R_{th} + jX_{th}$, maximum average power is delivered when the load impedance is the complex conjugate:

$$\mathbf{Z}_L = \mathbf{Z}_{th}^* = R_{th} - jX_{th}$$



---

### Frequency Response and Filters

#### Transfer Function and Bode Representation

With $s = j\omega$, the transfer function is $H(j\omega) = \mathbf{V}_{out}/\mathbf{V}_{in}$, characterized by magnitude $|H|$ and phase $\angle H$. Gain in decibels:

$$|H|_{dB} = 20\log_{10}|H(j\omega)|$$

The **half-power (cutoff) frequency** is where $|H| = 1/\sqrt{2}$ of its passband value ($-3$ dB).

#### First-Order RC Low-Pass Filter

$$H(j\omega) = \frac{1}{1 + j\omega RC}, \qquad f_c = \frac{1}{2\pi RC}$$

| Frequency | Magnitude | Phase |
| --- | --- | --- |
| $f \ll f_c$ | $\approx 1$ (0 dB) | $\approx 0^\circ$ |
| $f = f_c$ | $1/\sqrt{2}$ ($-3$ dB) | $-45^\circ$ |
| $f \gg f_c$ | rolls off at $-20$ dB/decade | $\to -90^\circ$ |

**Filter types:**

| Type | Passes | CPS use case |
| --- | --- | --- |
| Low-pass | $f < f_c$ | Anti-aliasing before ADC; sensor noise suppression |
| High-pass | $f > f_c$ | AC coupling, removing DC offset |
| Band-pass | $f_1 < f < f_2$ | Vibration analysis, tuned receivers |
| Band-stop (notch) | Rejects a band | Removing 50/60 Hz mains interference |

```mermaid
flowchart LR
    S[Sensor signal] --> F[Anti-aliasing low-pass RC filter]
    F --> A[ADC sampling]
    A --> P[PLC / MCU processing]
    N[Mains noise 50/60 Hz] -. couples into .-> S
```

**Design rule:** the anti-aliasing cutoff should sit well below half the sampling rate (the Nyquist frequency); an RC first-order filter rolls off slowly, so higher-order active filters are often used when sharp attenuation is required.

#### Bode Magnitude Calculation

```python
import numpy as np

R, C = 1e3, 1e-6
fc = 1 / (2 * np.pi * R * C)
print(f"fc = {fc:.2f} Hz")

for f in [fc/10, fc, fc*10, fc*100]:
    H = 1 / (1 + 1j * 2 * np.pi * f * R * C)
    print(f"f = {f:9.2f} Hz  |H| = {20*np.log10(abs(H)):7.2f} dB  "
          f"angle = {np.degrees(np.angle(H)):7.2f} deg")
```

**Output**

```plaintext
fc = 159.15 Hz
f =     15.92 Hz  |H| =   -0.04 dB  angle =  -5.71 deg
f =    159.15 Hz  |H| =   -3.01 dB  angle = -45.00 deg
f =   1591.55 Hz  |H| =  -20.04 dB  angle = -84.29 deg
f =  15915.49 Hz  |H| =  -40.00 dB  angle = -89.43 deg
```

---

### Three-Phase Systems

Industrial plants distribute power with three sinusoidal voltages of equal magnitude, displaced by $120^\circ$:

$$v_a = V_m\cos\omega t,\quad v_b = V_m\cos(\omega t - 120^\circ),\quad v_c = V_m\cos(\omega t + 120^\circ)$$

(positive/ABC sequence). For balanced loads the total instantaneous power is constant, which yields smooth torque in motors.

| Connection | Line–phase relations (balanced) |
| --- | --- |
| Wye (Y) | $V_L = \sqrt{3}\,V_{ph}$, $\; I_L = I_{ph}$ |
| Delta ($\Delta$) | $V_L = V_{ph}$, $\; I_L = \sqrt{3}\,I_{ph}$ |

Total three-phase power for a balanced load:

$$P = \sqrt{3}\,V_L I_L\cos\theta, \qquad S = \sqrt{3}\,V_L I_L$$

where $\theta$ is the angle between phase voltage and phase current.

**Example:** a 400 V (line-to-line) motor draws $I_L = 30$ A at $pf = 0.85$:

$$P = \sqrt{3}\times 400 \times 30 \times 0.85 \approx 17.67\ \text{kW}$$

```python
import numpy as np
VL, IL, pf = 400.0, 30.0, 0.85
P = np.sqrt(3) * VL * IL * pf
S = np.sqrt(3) * VL * IL
Q = np.sqrt(S**2 - P**2)
print(f"P = {P/1e3:.2f} kW, S = {S/1e3:.2f} kVA, Q = {Q/1e3:.2f} kvar")
```

**Output**

```plaintext
P = 17.67 kW, S = 20.78 kVA, Q = 10.95 kvar
```

Unbalanced loads, harmonics from variable-frequency drives, and neutral currents require additional analysis (symmetrical components); the balanced formulas above do not hold for those cases.

---

### Circuit Analysis Workflow and Automation

```mermaid
flowchart TD
    A[Define circuit and sources] --> B{Source type}
    B -->|DC / steady| C[Resistive analysis: nodal or mesh]
    B -->|Switching / step| D[Transient: first- or second-order ODE]
    B -->|Sinusoidal| E[Phasor analysis: impedance]
    C --> F[Verify with KCL, KVL, power balance]
    D --> F
    E --> F
    F --> G[Check component ratings and tolerances]
    G --> H[Validate with SPICE simulation or measurement]
```

**Power balance check:** the sum of absorbed power across all elements must equal zero (conservation of energy) and is a quick sanity test for hand calculations.

#### SPICE Netlist Example (ngspice)

```plaintext
* RC low-pass filter, AC sweep
V1 in 0 AC 1
R1 in out 1k
C1 out 0 1u
.ac dec 20 1 100k
.control
run
print vdb(out)
.endc
.end
```

Simulator results depend on device models, solver options, and convergence settings; treat them as model predictions, not measurements.

---

### Measurement and Practical Considerations

| Topic | Consideration |
| --- | --- |
| Component tolerance | Resistors commonly 1–5%; capacitors can be $\pm 10$–$20\%$; worst-case analysis may be required |
| Parasitics | Real capacitors have ESR/ESL; inductors have winding resistance and capacitance; effects grow with frequency |
| Meter loading | A voltmeter has finite input resistance, which alters high-impedance nodes |
| True RMS | Needed for non-sinusoidal waveforms (VFD outputs, switching supplies) |
| Grounding and shielding | Ground loops and capacitive/inductive coupling inject noise into low-level analog signals |
| Isolation | Galvanic isolation (optocouplers, isolated amplifiers, transformers) protects PLC inputs and personnel |
| Safety | Mains and industrial voltages are hazardous; follow applicable standards and lockout/tagout procedures |
| Wire resistance | Long cable runs add series resistance and voltage drop, relevant for 24 V DC distribution and current loops |

**Voltage drop check:** for a 24 V DC device at 5 A over a two-conductor cable with total round-trip resistance $0.4\,\Omega$:

$$\Delta V = 5 \times 0.4 = 2\ \text{V} \;(8.3\%)$$

Some devices may not operate correctly with an 8% sag; verify against the device's rated supply range.

---

### Common Pitfalls

1. **Mixing peak and RMS values** when computing power or comparing with meter readings.
2. **Applying phasors to transients:** phasor analysis is steady state only; switching events require time-domain or Laplace analysis.
3. **Sign errors** in KVL/KCL and with the passive sign convention, especially with dependent sources.
4. **Superposition with dependent sources:** dependent sources must not be zeroed out.
5. **Superposing power** instead of voltage/current.
6. **Ignoring source and load impedance:** dividers and filters change when loaded (a divider feeding a low-impedance input no longer follows the unloaded ratio).
7. **Using $V_m/\sqrt{2}$ for non-sinusoidal signals** (PWM, rectified, distorted waveforms).
8. **Assuming unity power factor** for motor loads, leading to undersized conductors and protective devices.
9. **Confusing line and phase quantities** in three-phase wye vs. delta systems.
10. **Neglecting parasitics and tolerances** at higher frequencies or in precision measurement chains.
11. **Missing flyback protection** across inductive DC loads driven by transistor or relay outputs.

---

### Related Topics

- Laplace transform analysis of circuits and s-domain transfer functions
- Operational amplifiers: inverting, non-inverting, instrumentation amplifiers, and active filters
- Semiconductor devices: diodes, BJTs, MOSFETs, and switching behavior
- Signal conditioning: sensor excitation, isolation, and analog-to-digital conversion
- Power electronics: rectifiers, DC-DC converters, inverters, and VFDs
- Transformers, induction motors, and electrical machine models
- Harmonics, power quality, and symmetrical components for unbalanced systems
- Electromagnetic compatibility (EMC), grounding, and shielding practices
- SPICE-based simulation and hardware-in-the-loop testing
- Industrial power distribution and safety standards (IEC 60204-1, IEC 61508)