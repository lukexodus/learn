## DC, Brushless and Permanent Magnet Synchronous Motors


### Overview

Permanent-magnet (PM) electric motors are the dominant actuators in robots and automated machines because they combine high torque density, controllable torque, and good efficiency. Three closely related families cover most robotic joints, wheels, grippers, and linear-axis drives:

- **Brushed permanent-magnet DC motor**: mechanical commutation through brushes and a commutator. The torque-producing current is DC, and the electrical and mechanical models are the simplest.
- **Brushless DC (BLDC) motor**: a PM rotor, wound stator, and electronic commutation. It is usually driven with six-step (trapezoidal) currents synchronized to rotor position.
- **Permanent magnet synchronous motor (PMSM)**: the same physical architecture as a BLDC motor, but designed for sinusoidal back-EMF and driven with sinusoidal currents. It is controlled in the rotor reference frame with field-oriented control (FOC).

Both BLDC and PMSM machines have a PM rotor and a three-phase stator. They differ mainly in back-EMF shape, winding design, and drive method, and the terms are often blurred in industry. A "servo motor" or "frameless torque motor" is usually a PMSM.

| Attribute | Brushed PM DC | BLDC (six-step) | PMSM (FOC) |
| --- | --- | --- | --- |
| Commutation | Mechanical (brushes) | Electronic, 6 steps per electrical cycle | Electronic, continuous (sinusoidal) |
| Back-EMF shape | Averaged DC | Trapezoidal (about 120° flat top) | Sinusoidal |
| Phase current | DC | Rectangular, two phases at a time | Sinusoidal, three phases |
| Position feedback needed | None for torque | Hall sensors (60° resolution) or sensorless | Encoder, resolver, or observer (high resolution) |
| Torque ripple | Low (coreless) to moderate | Moderate to high (commutation ripple) | Low |
| Drive complexity | Low (H-bridge) | Low to moderate | Moderate to high |
| Maintenance | Brush wear limits life | Bearing-limited | Bearing-limited |
| Typical robotic use | Small grippers, low-cost joints, toys, legacy | Drones, fans, pumps, wheel hubs, low-cost joints | Industrial arms, cobots, legged robots, precision stages |

---

### Electromechanical Fundamentals

All three families rest on two coupled laws.

1. **Lorentz force**: a conductor of length $l$ carrying current $i$ in flux density $B$ experiences force $F = B\,i\,l$.
2. **Faraday induction**: the same conductor moving at velocity $v$ in the field generates a back-EMF $e = B\,l\,v$.

Integrated over the winding, these give two proportionality constants. In SI units they are numerically equal, which is a consequence of energy conservation:

$$T = K_t\,i, \qquad e = K_e\,\omega, \qquad K_t = K_e\ \ (\text{SI: N·m/A and V·s/rad})$$

Electrical power converted to mechanical power is $e\,i = T\,\omega$. Remaining input power becomes heat in the winding ($i^2R$), the magnetic core (iron loss), and bearings and windage (mechanical loss).

**Key Points**

- Datasheets often give $K_e$ in V/krpm. To convert, $K_e[\mathrm{V\cdot s/rad}] = K_e[\mathrm{V/krpm}]\times 0.009549$.
- Torque is proportional to **current**. Speed at a given torque is set by **voltage minus resistive drop**. This one fact drives all drive-design decisions.
- For three-phase machines, constants may be quoted per phase or line-to-line, as peak or RMS. Always confirm the convention before computing torque from current.
- Airgap-shear estimate of torque: $T = 2\pi r^{2}L\,\sigma_{s}$, where $r$ is airgap radius, $L$ is stack length, and $\sigma_s$ is the average airgap shear stress (tens of kPa for naturally cooled PM machines, higher with liquid cooling) [Unverified: the range varies by design]. Torque therefore scales strongly with rotor diameter, which is why frameless torque motors are large in diameter and short.

---

### Brushed Permanent Magnet DC Motor

#### Construction and Commutation

Permanent magnets on the stator produce a fixed field. The rotor (armature) carries wound coils connected to a segmented commutator. Carbon or precious-metal brushes switch the current between coils so that the armature current vector stays roughly perpendicular to the stator field, giving a torque proportional to current.

Variants:

- **Slotted iron-core armature**: high torque and thermal mass, but cogging and higher inertia.
- **Coreless (ironless) armature**: a self-supporting skew-wound or bell-shaped winding with no iron. It has very low inertia and inductance, no cogging, fast response, and low torque ripple, but low thermal mass, so overload is limited to short bursts.
- **Wound-field types (series, shunt, separately excited)**: rare in robotics. Armature-voltage control of a PM motor is the standard approach.

#### Governing Equations

Electrical and mechanical dynamics:

$$v = R\,i + L\,\frac{di}{dt} + K_e\,\omega$$



$$J\,\frac{d\omega}{dt} = K_t\,i - B\,\omega - T_c\,\mathrm{sgn}(\omega) - T_L$$

Here $R$ is armature resistance (including brush resistance), $L$ is inductance, $J$ is rotor inertia (plus reflected load), $B$ is viscous friction, $T_c$ is Coulomb friction, and $T_L$ is external load torque.

Neglecting $T_c$ and $T_L$, the voltage-to-speed transfer function is:

$$\frac{\Omega(s)}{V(s)} = \frac{K_t}{LJ\,s^{2} + (RJ + LB)\,s + (RB + K_tK_e)}$$

For small $L$ and $B$, the dynamics reduce to a first-order lag with the **electromechanical time constant**:

$$\tau_m = \frac{R\,J}{K_t\,K_e}, \qquad \tau_e = \frac{L}{R}$$

Because $\tau_e \ll \tau_m$ in most motors, the current dynamics are fast and the motor behaves like a torque source when current is regulated.

#### Steady-State Speed-Torque Characteristic

$$\omega = \frac{V}{K_e} - \frac{R}{K_e K_t}\,T$$

The characteristic is a straight line between two end points:

- No-load speed: $\omega_0 = V/K_e$
- Stall torque: $T_s = K_t V / R$ (stall current $I_s = V/R$)

Mechanical output power $P = T\omega$ peaks at $\omega_0/2$ with $P_{max} = \omega_0 T_s/4$. At that point the efficiency is at most 50% when only copper loss is counted, so motors are normally operated at much higher speed and lower torque than the maximum-power point.

**Dynamic braking.** Shorting the armature gives a braking torque $T = (K_tK_e/R)\,\omega$, a pure viscous damper with coefficient $b = K_tK_e/R$. This is widely used as a passive safe-stop mode for robot joints.

#### Practical Limits

- **Brush and commutator wear** limits life, generates debris and electromagnetic noise, and creates a limit on commutation current and speed. Life varies widely with brush material, current, and environment [Unverified].
- **Brush voltage drop** (on the order of 1 V) matters on low-voltage drives.
- **Thermal limit**: heat is generated in the rotor, which is poorly cooled because it is separated from the housing by an airgap. Continuous torque is therefore limited more severely than in brushless machines.
- **Advantages**: simplest drive (an H-bridge), no position sensor required for torque, and excellent low-speed smoothness in coreless designs.

**Example**

A motor has $K_t = K_e = 0.05$ N·m/A, $R = 0.5\ \Omega$, $L = 0.2$ mH, $J = 2\times10^{-5}$ kg·m², and a 24 V supply.

- $\omega_0 = 24/0.05 = 480$ rad/s (about 4,584 rpm).
- $T_s = 0.05\times24/0.5 = 2.4$ N·m, with stall current $48$ A.
- $\tau_m = (0.5)(2\times10^{-5})/(0.05)^2 = 4$ ms.
- Motor constant $K_m = K_t/\sqrt{R} = 0.05/\sqrt{0.5} \approx 0.0707$ N·m/√W.
- At $T = 0.5$ N·m the current is $10$ A and copper loss is $10^2\times0.5 = 50$ W. The same result follows from $(T/K_m)^2 = (0.5/0.0707)^2 \approx 50$ W.

---

### Brushless DC (BLDC) Motor

#### Construction

The permanent magnets are on the **rotor** and the windings are on the **stator**, so heat is generated in the winding adjacent to the housing and is easy to remove. Electronic commutation replaces the brushes, so the controller must know the rotor position.

- **Inner-rotor** (magnets inside the stator): lower inertia, better cooling, and the common choice for servo and joint motors.
- **Outer-rotor** (magnets on a rotating shell outside the stator): higher torque at a given volume and higher inertia. It is common in drone, gimbal, and wheel-hub motors.
- **Slotted vs. slotless stators**: slotless designs eliminate cogging and give very smooth torque, at the cost of a larger magnetic gap and lower torque density.
- **Sensors**: three Hall-effect sensors, typically spaced 120° electrical apart, give six rotor-position states per electrical revolution, or 60° resolution electrically.

#### Back-EMF and Electronic Commutation

A BLDC motor is wound and magnetized to produce a **trapezoidal back-EMF**, with a flat top spanning roughly 120° of each half-cycle. The ideal drive applies a rectangular current to **two phases at a time**, aligned with the flat portion of the back-EMF, while the third phase floats. A wye-connected machine behaves like a brushed DC motor viewed from its line-to-line terminals:

$$V_{eff} = R_{LL}\,I + L_{LL}\,\frac{dI}{dt} + K_{e,LL}\,\omega, \qquad T = K_{t}\,I, \qquad K_t = K_{e,LL}\ (\text{SI})$$

Here $R_{LL} = 2R_{ph}$ and $L_{LL} = 2(L - M)$ for a wye connection, where $M$ is mutual inductance. Because the same current flows through two phases, the power relation is $e_{LL}\,I = T\omega$.

The six conduction states, each held for 60° electrical, energize phase pairs in this sequence (first letter high side, second letter low side):

| Step | Current path | Floating phase |
| --- | --- | --- |
| 1 | A → B | C |
| 2 | A → C | B |
| 3 | B → C | A |
| 4 | B → A | C |
| 5 | C → A | B |
| 6 | C → B | A |

The mapping from Hall-sensor state to step depends on sensor placement and winding orientation. Determine it from the motor datasheet or by experiment, and reverse the sequence for the opposite direction.

The electrical frequency is related to mechanical speed by the number of pole pairs $p$:

$$f_e = \frac{p\,n}{60}, \qquad \theta_e = p\,\theta_m$$

#### Torque Ripple

- **Commutation ripple**: current in a winding cannot change instantaneously because of inductance, so torque dips at every 60° transition. This produces a ripple at six times the electrical frequency.
- **Back-EMF mismatch**: if the back-EMF is not truly trapezoidal, the flat-top assumption fails and extra ripple appears.
- **Cogging torque**: slot-magnet interaction produces torque that exists with zero current. It occurs at a frequency of $\mathrm{lcm}(N_s, 2p)$ cycles per mechanical revolution, where $N_s$ is the number of slots.

#### Sensorless Operation

Back-EMF is observed on the floating phase. Its zero crossing occurs 30° electrical before the next commutation, so the controller detects the crossing and waits 30° (about half the interval between crossings) before commutating. The back-EMF amplitude is proportional to speed, so this method **fails near standstill and at very low speed**, which is why it is poorly suited to robot joints that must hold position and move slowly. Starting requires an open-loop alignment and ramp sequence.

**Example**

A drone-class BLDC motor has $K_{e,LL} = 0.02$ V·s/rad (so $K_t = 0.02$ N·m/A), $R_{LL} = 0.2\ \Omega$, and runs from a 24 V bus. Neglecting inverter drop, the no-load speed is $24/0.02 = 1200$ rad/s (about 11,460 rpm) and the stall torque is $0.02\times 24/0.2 = 2.4$ N·m. Real controllers limit current well below the stall value, so the stall figure is a bound rather than an operating point.

---

### Permanent Magnet Synchronous Motor (PMSM)

#### Types by Magnet Placement

- **Surface-mounted PM (SPM)**: magnets glued or banded onto the rotor surface. The effective airgap is uniform, so $L_d \approx L_q$ and all torque is magnet torque.
- **Interior PM (IPM)**: magnets buried in the rotor iron. The magnetic circuit is salient ($L_q > L_d$), which adds **reluctance torque** and allows a wide field-weakening range, at the cost of more complex control.

#### Frames and Transforms

The stator currents of a three-phase machine can be mapped into a frame that rotates with the rotor, where sinusoidal quantities become constants. Two transforms do this (amplitude-invariant forms shown):

**Clarke transform** (three-phase to stationary two-axis, with $i_a + i_b + i_c = 0$):

$$i_\alpha = i_a, \qquad i_\beta = \frac{i_a + 2\,i_b}{\sqrt{3}}$$

**Park transform** (stationary to rotating $d$-$q$ frame, with $\theta_e$ the electrical rotor angle):

$$i_d = i_\alpha\cos\theta_e + i_\beta\sin\theta_e, \qquad i_q = -\,i_\alpha\sin\theta_e + i_\beta\cos\theta_e$$

The **$d$-axis** is aligned with the rotor magnet flux, and the **$q$-axis** leads it by 90° electrical. The inverse transforms regenerate the three-phase commands.

#### Electrical Model in the $d$-$q$ Frame

$$v_d = R\,i_d + L_d\,\frac{di_d}{dt} - \omega_e L_q\,i_q$$



$$v_q = R\,i_q + L_q\,\frac{di_q}{dt} + \omega_e\left(L_d\,i_d + \lambda_{pm}\right)$$

with $\omega_e = p\,\omega_m$ and $\lambda_{pm}$ the magnet flux linkage (peak, per phase). The terms containing $\omega_e$ are **cross-coupling** and back-EMF terms, which a controller cancels with feedforward decoupling.

Electromagnetic torque (amplitude-invariant transform):

$$T_e = \frac{3}{2}\,p\left[\lambda_{pm}\,i_q + (L_d - L_q)\,i_d\,i_q\right]$$

Mechanical dynamics:

$$J\,\frac{d\omega_m}{dt} = T_e - B\,\omega_m - T_L$$

For an SPM motor ($L_d = L_q$), torque is directly proportional to $i_q$:

$$T_e = K_t\,i_q, \qquad K_t = \frac{3}{2}\,p\,\lambda_{pm}\ \ (\text{N·m per peak phase amp})$$

Relation to datasheet values: with $K_{e,LL}$ the **peak** line-to-line back-EMF constant in V·s/rad (mechanical), $K_t = \frac{\sqrt{3}}{2}K_{e,LL}$ per peak phase amp. RMS-based datasheet conventions differ.

#### Field-Oriented Control (FOC)

FOC regulates $i_d$ and $i_q$ independently so that torque and flux are controlled separately. Its core elements are:

1. **Torque command** produces $i_q^{*}$ (typically from an outer velocity or position loop).
2. **Flux command** sets $i_d^{*}$: zero for SPM, or a negative value from a MTPA or field-weakening strategy for IPM.
3. **Current PI controllers** in the $d$-$q$ frame generate $v_d$, $v_q$ with decoupling feedforward.
4. **Inverse Park** transform plus **space-vector or carrier PWM** produce inverter gate signals.
5. **Current measurement** feeds back through Clarke and Park transforms using the rotor angle.

(svg_diagram) Cascaded FOC structure:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 320" width="820" height="320" font-family="sans-serif" font-size="12">
<rect width="820" height="320" fill="white" />
<text x="410" y="20" text-anchor="middle" font-size="15" font-weight="bold">Cascaded Field-Oriented Control of a PMSM (svg_diagram)</text>
<text x="5" y="112" font-size="11">ω*</text>
<line x1="5" y1="120" x2="28" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="40" cy="120" r="12" fill="white" stroke="#333" stroke-width="1.5" />
<text x="33" y="124" font-size="11">Σ</text>
<text x="46" y="142" font-size="11">−</text>
<line x1="52" y1="120" x2="70" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="70" y="90" width="100" height="60" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="120" y="124" text-anchor="middle">Speed PI</text>
<line x1="170" y1="120" x2="200" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="185" y="112" text-anchor="middle" font-size="11">iq*</text>
<rect x="200" y="90" width="130" height="60" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="265" y="116" text-anchor="middle">Current PI (d, q)</text>
<text x="265" y="133" text-anchor="middle">+ decoupling</text>
<text x="265" y="40" text-anchor="middle" font-size="11">id* (0 or MTPA)</text>
<line x1="265" y1="46" x2="265" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="330" y1="120" x2="360" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="345" y="112" text-anchor="middle" font-size="10">vd,vq</text>
<rect x="360" y="90" width="90" height="60" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="405" y="124" text-anchor="middle">Inverse Park</text>
<text x="405" y="40" text-anchor="middle" font-size="11">θe</text>
<line x1="405" y1="46" x2="405" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="450" y1="120" x2="480" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="465" y="112" text-anchor="middle" font-size="10">vα,vβ</text>
<rect x="480" y="90" width="80" height="60" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="520" y="124" text-anchor="middle">SVPWM</text>
<line x1="560" y1="120" x2="590" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="575" y="112" text-anchor="middle" font-size="10">duty</text>
<rect x="590" y="90" width="90" height="60" fill="#fff4e0" stroke="#b9770e" stroke-width="1.5" />
<text x="635" y="116" text-anchor="middle">3-phase</text>
<text x="635" y="133" text-anchor="middle">inverter</text>
<line x1="680" y1="120" x2="710" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="695" y="112" text-anchor="middle" font-size="10">vabc</text>
<rect x="710" y="90" width="90" height="60" fill="#e8f6ec" stroke="#1e8449" stroke-width="1.5" />
<text x="755" y="124" text-anchor="middle">PMSM</text>
<line x1="755" y1="150" x2="755" y2="225" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="690" y="225" width="120" height="40" fill="#e8f6ec" stroke="#1e8449" stroke-width="1.5" />
<text x="750" y="249" text-anchor="middle">Encoder / Resolver</text>
<polyline points="635,150 635,215 450,215" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="545" y="208" text-anchor="middle" font-size="11">ia, ib (sensed)</text>
<polyline points="690,245 450,245" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="570" y="238" text-anchor="middle" font-size="11">θe = p·θm</text>
<rect x="310" y="195" width="140" height="70" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="380" y="226" text-anchor="middle">Clarke + Park</text>
<text x="380" y="244" text-anchor="middle" font-size="11">(abc → dq)</text>
<polyline points="310,230 265,230 265,150" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="258" y="224" text-anchor="end" font-size="11">id, iq</text>
<polyline points="750,265 750,300 40,300 40,132" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="400" y="294" text-anchor="middle" font-size="11">ωm (differentiated or observed)</text>
</svg>

#### Maximum Torque Per Ampere (MTPA) for IPM Motors

For salient machines, the current angle that produces a given torque with minimum current magnitude satisfies:

$$i_d = \frac{\lambda_{pm}}{2\,(L_q - L_d)} - \sqrt{\frac{\lambda_{pm}^{2}}{4\,(L_q - L_d)^{2}} + i_q^{2}}$$

This gives a negative $i_d$ whenever $L_q > L_d$. Implementations use this closed form, a lookup table (often needed because of magnetic saturation), or online tracking.

#### Voltage and Current Limits; Field Weakening

The inverter DC bus voltage $V_{dc}$ limits the available stator voltage. With space-vector modulation, the maximum peak phase voltage in the linear range is:

$$V_{max} = \frac{V_{dc}}{\sqrt{3}}$$

(Plain sinusoidal PWM reaches only $V_{dc}/2$.) The thermal and magnetic current limit is $i_d^2 + i_q^2 \le I_{max}^2$. Neglecting resistance, the voltage limit in steady state is an ellipse in the $i_d$-$i_q$ plane:

$$\left(L_d\,i_d + \lambda_{pm}\right)^{2} + \left(L_q\,i_q\right)^{2} \le \left(\frac{V_{max}}{\omega_e}\right)^{2}$$

As speed rises the ellipse shrinks. Above the **base speed** the controller injects negative $i_d$ (**field weakening**) to oppose the magnet flux and keep the voltage inside the ellipse, trading torque for speed along an approximately constant-power curve. The base speed at full current for an SPM motor ($i_d = 0$, $i_q = I_{max}$) is approximately:

$$\omega_{e,b} \approx \frac{V_{max}}{\sqrt{\lambda_{pm}^{2} + (L_q I_{max})^{2}}}$$

The **characteristic current** $I_{ch} = \lambda_{pm}/L_d$ determines the field-weakening range:

- If $I_{ch} > I_{max}$, the maximum speed is finite: $\omega_{e,max} = V_{max}/(\lambda_{pm} - L_d I_{max})$.
- If $I_{ch} \le I_{max}$, the ideal speed range is unbounded, limited in practice by losses, mechanics, and uncontrolled-generator effects.

**Safety consideration.** If the drive stops controlling at high speed, the open-circuit back-EMF can exceed the bus voltage. The inverter diodes then rectify the motor output, charging the bus and producing a braking torque. Ensure that the open-circuit back-EMF at maximum mechanical speed stays within the ratings of the inverter and its DC link.

(svg_diagram) Torque-speed envelope (schematic):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="sans-serif" font-size="12">
<rect width="640" height="380" fill="white" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold">PM Motor Torque-Speed Envelope, schematic (svg_diagram)</text>
<line x1="70" y1="320" x2="610" y2="320" stroke="black" stroke-width="2" />
<line x1="70" y1="320" x2="70" y2="50" stroke="black" stroke-width="2" />
<polygon points="70,320 70,90 250,90 350,172 450,211 550,234 550,320" fill="#cfe3ff" opacity="0.7" />
<polygon points="70,320 70,180 220,180 320,236 420,260 520,273 520,320" fill="#8fb8f0" opacity="0.8" />
<polyline points="70,90 250,90 350,172 450,211 550,234" fill="none" stroke="#1f4e9c" stroke-width="3" />
<polyline points="70,180 220,180 320,236 420,260 520,273" fill="none" stroke="#154078" stroke-width="3" />
<line x1="250" y1="90" x2="250" y2="320" stroke="gray" stroke-dasharray="6,4" />
<text x="250" y="340" text-anchor="middle">ω_b (base speed)</text>
<text x="90" y="82" fill="#1f4e9c">Peak torque (current limit)</text>
<text x="90" y="172" fill="#154078">Continuous torque (thermal limit)</text>
<text x="150" y="300" fill="#222">Constant-torque region</text>
<text x="420" y="300" fill="#222">Field-weakening region</text>
<text x="340" y="365" text-anchor="middle">Speed ω</text>
<text transform="translate(28,185) rotate(-90)" text-anchor="middle">Torque T</text>
</svg>

#### Current-Loop Tuning

For a PI current regulator with plant $1/(Ls + R)$, **pole-zero cancellation** with target closed-loop bandwidth $\alpha_c$ (rad/s) gives:

$$K_p = \alpha_c\,L, \qquad K_i = \alpha_c\,R$$

The resulting closed loop is a first-order lag with time constant $1/\alpha_c$. Practical limits include PWM and computation delay (about 1.5 sampling periods), so $\alpha_c$ is commonly set to about one tenth of the PWM frequency or less [Inference: rule of thumb]. Outer loops are placed roughly an order of magnitude slower than the loop beneath them. For the velocity loop, a PI controller with $K_{p,\omega} = \omega_c J / K_t$ places the velocity bandwidth near $\omega_c$, assuming a much faster current loop.

**Example**

An SPM motor has $p = 4$, $\lambda_{pm} = 0.01$ Wb, $L_d = L_q = 1$ mH, $R = 0.5\ \Omega$, $I_{max} = 30$ A, and runs from $V_{dc} = 48$ V.

- $K_t = 1.5\times4\times0.01 = 0.06$ N·m/A.
- $V_{max} = 48/\sqrt{3} \approx 27.7$ V.
- Current loop at $\alpha_c = 2\pi\times1000$ rad/s: $K_p \approx 6.28$ V/A and $K_i \approx 3141$ V/(A·s).
- A load torque of 0.3 N·m requires $i_q = 0.3/0.06 = 5$ A (plus a small friction term).
- Base speed at full current (neglecting $R$): $\omega_{e,b} \approx 27.7/\sqrt{0.01^{2} + 0.03^{2}} \approx 876$ rad/s electrical, or $\omega_m \approx 219$ rad/s (about 2,090 rpm).
- Zero-torque speed limit with $i_d = 0$: $27.7/0.01 \approx 2771$ rad/s electrical, or about 6,620 rpm mechanical.
- Because $I_{ch} = 0.01/0.001 = 10$ A is below $I_{max}$, field weakening can extend the speed range far beyond this limit in principle. In practice the range is limited by iron loss, mechanical limits, and the uncontrolled-generator condition.

---

### Construction and Electromagnetic Design Considerations

#### Magnets

| Magnet | Characteristics | Typical robotic use |
| --- | --- | --- |
| Sintered NdFeB | Highest energy product, sensitive to temperature, needs corrosion coating | Servo and joint motors |
| SmCo | Better temperature stability and corrosion resistance, lower energy, higher cost | High-temperature, aerospace |
| Ferrite | Low cost, low energy, resistant to demagnetization at cold temperatures | Low-cost, high-volume motors |

Magnet remanence falls with temperature (roughly $-0.1\%/^{\circ}$C for NdFeB [Unverified: grade-dependent]), so $K_t$ drops as the motor heats up. Strong negative $d$-axis current and high temperature together can cause **irreversible demagnetization**, so current limits must account for the magnet grade and rotor temperature.

#### Windings and Pole-Slot Combinations

- **Distributed windings** (several slots per pole per phase) give nearly sinusoidal EMF and low harmonics, but have long end turns.
- **Concentrated fractional-slot windings** (for example 12 slots/10 poles, 12/14, 9/8) have short end turns, high torque density, and high winding factors (about 0.93 for 12/10 and 12/14, about 0.945 for 9/8). They also add space harmonics and can raise rotor losses.
- **Cogging**: the number of cogging periods per revolution is $\mathrm{lcm}(N_s, 2p)$. A larger value usually means lower cogging amplitude. Stator or rotor skewing and magnet shaping further reduce it.

#### Losses and Efficiency

$$P_{loss} = P_{cu} + P_{fe} + P_{mech} + P_{add}$$

- Copper: $P_{cu} = 3\,I_{rms}^{2}R_{ph}$
- Iron (hysteresis plus eddy currents), rising with frequency and flux
- Bearing friction and windage
- Additional losses: PWM ripple, magnet eddy currents

Copper resistance increases with temperature as $R(T) = R_{25}\left[1 + 0.00393\,(T - 25)\right]$, with $T$ in °C.

#### Robotic Form Factors

- **Frameless (kit) torque motors**: stator and rotor supplied separately, hollow bore for cabling, high torque at low speed, commonly paired with strain-wave or cycloidal reducers or used in quasi-direct-drive (low-ratio) joints.
- **High-pole-count, low-speed designs** give high torque per unit mass but need more electrical frequency per mechanical revolution, which raises iron loss and demands high encoder resolution.

---

### Actuator Sizing for Robotic Joints

#### Reflecting Load Through a Transmission

For gear ratio $N$ (motor speed over load speed), transmission efficiency $\eta$, load inertia $J_L$, and motor rotor inertia $J_m$:

$$T_m = \left(J_m + \frac{J_L}{N^{2}}\right)\dot{\omega}_m + \frac{T_{L}}{N\,\eta}$$

where $T_L$ includes load friction and gravity on the output. For regenerative (back-driven) operation, the efficiency term inverts and gearbox efficiency works against the motor.

**Inertia matching.** To maximize load acceleration for a given motor torque (neglecting friction), choose:

$$N_{opt} = \sqrt{\frac{J_L}{J_m}}$$

This makes the reflected load inertia equal to the rotor inertia.

#### Thermal Sizing

Continuous operation is limited by winding temperature rise. The **RMS torque** over a repeating duty cycle must stay below the motor's continuous rating:

$$T_{rms} = \sqrt{\frac{\sum_i T_i^{2}\,t_i}{\sum_i t_i}}$$

Include all phases of the cycle (dwell and holding intervals, with their torque). Peak torque is limited by the current rating, magnetic saturation, and demagnetization, and may be sustained only for seconds.

The **motor constant** (also called motor size constant) captures torque-per-heat independent of winding choice:

$$K_m = \frac{K_t}{\sqrt{R}}, \qquad P_{cu} = \left(\frac{T}{K_m}\right)^{2}$$

(For three-phase motors, $K_m$ must be defined consistently with the chosen $K_t$ and $R$ convention.) Steady-state temperature rise follows $\Delta T = P_{loss}\,R_{th}$, where $R_{th}$ is the thermal resistance from winding to ambient. Insulation classes set the winding limit (for example 130 °C for class B, 155 °C for class F, and 180 °C for class H).

**Standstill and low-speed holding.** At zero speed a three-phase motor carries DC phase currents. Losses concentrate in particular phases for a fixed rotor position, so the **continuous stall torque** specified by the manufacturer is usually below the continuous torque at speed. Check the stall rating for any joint that holds a load, and use a holding brake where power-off holding is required, since a PM motor without current provides only cogging torque.

**Example**

A joint duty cycle repeats every 2.0 s: 1.5 N·m for 0.2 s (acceleration), 0.4 N·m for 0.6 s (cruise), $-1.0$ N·m for 0.2 s (deceleration), and 0 N·m for 1.0 s (dwell):

$$T_{rms} = \sqrt{\frac{(1.5)^2(0.2) + (0.4)^2(0.6) + (1.0)^2(0.2) + 0}{2.0}} = \sqrt{\frac{0.746}{2.0}} \approx 0.61\ \text{N·m}$$

The motor needs a continuous torque rating above about 0.61 N·m (with margin) and a peak rating above 1.5 N·m. With motor inertia $J_m = 2\times10^{-5}$ kg·m² and load inertia $J_L = 0.04$ kg·m², $N_{opt} = \sqrt{0.04/(2\times10^{-5})} \approx 44.7$. In practice the ratio is chosen from standard reducer options near this value, and other constraints (maximum motor speed, reducer rating, backlash, stiffness) can move the choice.

---

### Drive Electronics and Sensing

#### Power Stage

- **H-bridge (brushed DC)**: four switches. PWM duty sets the average armature voltage. Unipolar and bipolar switching schemes trade ripple against simplicity.
- **Three-phase voltage-source inverter (BLDC/PMSM)**: six switches in three half-bridges fed from a DC bus. Phase voltages are produced by PWM, typically at 10 to 40 kHz.
- **Dead time** (commonly hundreds of nanoseconds to a few microseconds) prevents shoot-through, but it distorts the output voltage and may need compensation at low speed or low voltage.
- **Regenerated energy** during deceleration raises the DC-bus voltage. Design for it with bus capacitance, a brake chopper and resistor, or an energy-returning front end.

**Space-vector PWM (min-max method).** Offsetting all three phase voltages by $-(\max + \min)/2$ extends the linear range to $V_{dc}/\sqrt{3}$, matching true space-vector modulation.

#### Current Sensing

- **Inline (phase) sensors** or **low-side shunts** measure phase current. Two measured phases suffice because $i_a + i_b + i_c = 0$, though three provide redundancy.
- Sample at the center of the PWM period (when switching noise is smallest and the sample represents the average current).
- With shunt sensing, minimum on-time constraints limit usable duty cycles, so modulation may need to be adjusted at high modulation index.

#### Position and Speed Sensing

| Sensor | Resolution | Notes |
| --- | --- | --- |
| Hall sensors | 60° electrical | Low cost, adequate for six-step BLDC |
| Incremental encoder | High (thousands of counts per rev) | Needs initial alignment or index |
| Absolute encoder (optical, magnetic) | High, absolute | Needs one-time electrical-angle offset calibration |
| Resolver | High, robust | Needs a resolver-to-digital converter |
| Sensorless (observer) | Estimated | Poor at standstill unless saliency injection is used |

An incremental encoder system must find the electrical zero: align the rotor by applying DC current on the $d$-axis, or use Hall states for a coarse start. Velocity from differentiated position is noisy, so use a tracking observer or filter. Position-sensor error appears directly as torque ripple.

#### Protection and Safety

- Overcurrent and short-circuit detection (hardware comparators in addition to firmware)
- DC-bus undervoltage and overvoltage
- Winding and inverter over-temperature, using a thermistor in the motor or a thermal model
- Loss-of-feedback and loss-of-synchronization (desync) detection
- A safe torque off (STO) path that removes drive power independently of firmware
- Bearing currents and EMI from fast switching edges: use shielding, proper grounding, and filtering where needed

---

### Implementation: Transforms, SVPWM, and a Cascaded PMSM Simulation

```python
import math
from dataclasses import dataclass

SQRT3 = math.sqrt(3.0)

# ---------- Transforms (amplitude-invariant) ----------
def clarke(ia, ib):
    return ia, (ia + 2.0 * ib) / SQRT3                    # i_alpha, i_beta

def park(i_al, i_be, th):
    c, s = math.cos(th), math.sin(th)
    return i_al * c + i_be * s, -i_al * s + i_be * c      # d, q

def inv_park(vd, vq, th):
    c, s = math.cos(th), math.sin(th)
    return vd * c - vq * s, vd * s + vq * c               # alpha, beta

def inv_clarke(v_al, v_be):
    return (v_al,
            -0.5 * v_al + 0.5 * SQRT3 * v_be,
            -0.5 * v_al - 0.5 * SQRT3 * v_be)

# ---------- Min-max SVPWM: phase voltages -> duty cycles in [0, 1] ----------
def svpwm_duty(va, vb, vc, vdc):
    off = -0.5 * (max(va, vb, vc) + min(va, vb, vc))
    return [0.5 + (v + off) / vdc for v in (va, vb, vc)]

# ---------- Six-step sequence for BLDC: (high-side phase, low-side phase) ----------
# The Hall-state -> step-index mapping depends on sensor placement; verify per motor.
SIX_STEP = [("A", "B"), ("A", "C"), ("B", "C"), ("B", "A"), ("C", "A"), ("C", "B")]

# ---------- PI controller with integrator clamping ----------
class PI:
    def __init__(self, kp, ki, limit):
        self.kp, self.ki, self.lim = kp, ki, limit
        self.integ = 0.0

    def update(self, err, dt):
        self.integ += self.ki * err * dt
        self.integ = max(-self.lim, min(self.lim, self.integ))
        u = self.kp * err + self.integ
        return max(-self.lim, min(self.lim, u))

# ---------- PMSM plant in the d-q frame (explicit Euler) ----------
@dataclass
class PMSM:
    R: float = 0.5
    Ld: float = 1.0e-3
    Lq: float = 1.0e-3
    lam: float = 0.01       # magnet flux linkage (Wb, peak)
    p: int = 4              # pole pairs
    J: float = 1.0e-4       # total inertia (kg m^2)
    B: float = 1.0e-5       # viscous friction (N m s/rad)
    i_d: float = 0.0
    i_q: float = 0.0
    wm: float = 0.0         # mechanical speed (rad/s)

    def step(self, vd, vq, T_load, dt):
        we = self.p * self.wm
        did = (vd - self.R * self.i_d + we * self.Lq * self.i_q) / self.Ld
        diq = (vq - self.R * self.i_q - we * (self.Ld * self.i_d + self.lam)) / self.Lq
        Te = 1.5 * self.p * (self.lam * self.i_q
                             + (self.Ld - self.Lq) * self.i_d * self.i_q)
        dw = (Te - self.B * self.wm - T_load) / self.J
        self.i_d += did * dt
        self.i_q += diq * dt
        self.wm += dw * dt
        return Te

def simulate(t_end=0.4, dt=5e-5, w_ref=200.0):
    m = PMSM()
    vdc, imax = 48.0, 30.0
    vmax = vdc / SQRT3
    Kt = 1.5 * m.p * m.lam

    ac = 2 * math.pi * 1000.0          # current-loop bandwidth (rad/s)
    wc = 2 * math.pi * 50.0            # speed-loop bandwidth (rad/s)
    pi_d = PI(ac * m.Ld, ac * m.R, vmax)
    pi_q = PI(ac * m.Lq, ac * m.R, vmax)
    kp_w = wc * m.J / Kt
    pi_w = PI(kp_w, kp_w * wc / 4.0, imax)

    iq_ref, log = 0.0, []
    for k in range(int(t_end / dt)):
        t = k * dt
        T_load = 0.3 if t >= 0.2 else 0.0          # load step at 0.2 s
        if k % 10 == 0:                            # speed loop 10x slower
            iq_ref = pi_w.update(w_ref - m.wm, 10 * dt)
        we = m.p * m.wm
        vd = pi_d.update(0.0 - m.i_d, dt) - we * m.Lq * m.i_q
        vq = pi_q.update(iq_ref - m.i_q, dt) + we * (m.Ld * m.i_d + m.lam)
        mag = math.hypot(vd, vq)                   # circular voltage limit
        if mag > vmax:
            vd, vq = vd * vmax / mag, vq * vmax / mag
        m.step(vd, vq, T_load, dt)
        log.append((t, m.wm, m.i_d, m.i_q))
    return log

if __name__ == "__main__":
    # Transform self-check: balanced currents of amplitude 10 A
    th, I = 0.7, 10.0
    ia = -I * math.sin(th)
    ib = -I * math.sin(th - 2 * math.pi / 3)
    d, q = park(*clarke(ia, ib), th)
    print("id, iq:", round(d, 6), round(q, 6))     # expect about 0 and 10

    log = simulate()
    for t_probe in (0.19, 0.39):
        row = min(log, key=lambda r: abs(r[0] - t_probe))
        print(f"t={row[0]:.3f}s  w={row[1]:.1f} rad/s  id={row[2]:.3f} A  iq={row[3]:.3f} A")
```

**Output**

The transform self-check should print approximately `id, iq: 0.0 10.0`. The simulation should show the speed reaching the 200 rad/s reference quickly with $i_d$ held near zero. At $t \approx 0.19$ s, $i_q$ should be close to the small friction-balancing value ($B\omega/K_t \approx 0.03$ A). After the 0.3 N·m load step, the speed dips briefly and the integrator then restores it, so by $t \approx 0.39$ s $i_q$ should settle near $(0.3 + B\omega)/K_t \approx 5.0$ A. Exact transient values depend on the Euler step size and the controller tuning, and the simulation neglects PWM, delay, saturation of the magnetic circuit, and sensor effects.

---

### Selection Workflow

```mermaid
flowchart TD
    A["Define requirements: peak torque, continuous torque, speed range, bandwidth, smoothness, size, cost"] --> B{"Torque smoothness and precision critical?"}
    B -->|"Yes"| C{"Low inertia and ironless acceptable?"}
    B -->|"No"| D{"Long life or high duty cycle?"}
    C -->|"Yes, small and low power"| E["Coreless brushed DC or slotless BLDC"]
    C -->|"No"| F["PMSM with FOC and high-resolution encoder"]
    D -->|"Yes"| G{"Need accurate low-speed control or holding?"}
    D -->|"No, low cost"| H["Brushed PM DC with H-bridge"]
    G -->|"Yes"| F
    G -->|"No"| I["BLDC with Hall sensors and six-step drive"]
    F --> J{"Wide speed range at fixed bus voltage?"}
    J -->|"Yes"| K["IPM or field-weakening-capable design, check demagnetization"]
    J -->|"No"| L["SPM, id = 0 control"]
    E --> M["Size via RMS torque, peak torque, thermal limit, inertia match"]
    H --> M
    I --> M
    K --> M
    L --> M
    M --> N["Verify bus voltage, regeneration, protection, and sensor alignment"]
```

---

### Common Failure Modes and Pitfalls

- **Mixed conventions**: confusing peak and RMS, per-phase and line-to-line, or electrical and mechanical quantities leads to torque errors of 1.4× or 1.7×.
- **Wrong electrical angle**: an offset error in the encoder-to-rotor alignment reduces torque per amp and can cause instability or positive feedback in the speed loop.
- **Cross-coupling ignored**: omitting decoupling feedforward degrades current-loop performance at high speed.
- **Voltage saturation**: at the voltage limit, integrators wind up and the loop loses linearity, so use anti-windup and prioritize the $d$-axis during field weakening.
- **Magnet temperature**: torque falls as the motor heats, and large negative $i_d$ at high temperature risks demagnetization.
- **Holding torque at stall**: concentrated losses in one winding overheat the motor when it holds position under load.
- **Regeneration**: bus overvoltage trips or damages the inverter during rapid deceleration or back-driven operation.
- **Open-circuit back-EMF**: a drive fault at high speed can raise the bus above ratings.
- **Sensorless low-speed failure**: back-EMF methods cannot hold position or move slowly.
- **Brushed-motor wear**: brush life and EMI limit duty cycle and increase maintenance.

**Key Points**

- Torque is proportional to current ($T = K_t\,i$ for SPM and brushed motors), and speed is limited by voltage minus resistive and inductive drop.
- BLDC six-step drives are simple and inexpensive but have commutation torque ripple and coarse position feedback. PMSM FOC provides smooth torque and high bandwidth with more computation and sensing.
- The $d$-$q$ model, with the torque expression $T_e = \tfrac{3}{2}p[\lambda_{pm}i_q + (L_d - L_q)i_di_q]$, underlies modern servo control, MTPA, and field weakening.
- Sizing combines peak torque, RMS torque, thermal limits, bus voltage, and inertia matching. Verify them against the real duty cycle rather than average values.
- Datasheet conventions and temperature dependence of $K_t$ and $R$ must be handled explicitly.

**Conclusion**

Brushed DC, BLDC, and PMSM machines share the same underlying electromechanics, and their differences lie in commutation method, back-EMF design, and the controller built around them. Brushed motors minimize drive complexity, BLDC six-step drives minimize cost for non-demanding tasks, and PMSM with field-oriented control delivers the smooth, high-bandwidth torque that robotic joints require. A sound design starts from the duty cycle, converts it into peak and RMS torque, selects a motor and ratio against thermal and voltage limits, and then tunes nested current, speed, and position loops with the inverter, sensors, and protection in mind. Behavior varies with manufacturer, magnetic saturation, and temperature, so published constants should be verified on the actual hardware.

**Related Topics**

- Space-vector modulation and inverter nonlinearity compensation
- Sensorless PMSM control: back-EMF observers, sliding-mode and high-frequency injection methods
- Cogging and torque-ripple compensation (harmonic injection, iterative learning)
- Motor thermal modeling and online temperature estimation
- Strain-wave, cycloidal, and planetary reducers paired with PM motors
- Quasi-direct-drive and proprioceptive actuators for legged robots
- Current-sensor calibration, offset, and gain error effects
- Stepper motors, voice-coil actuators, and linear PM motors
- Servo drive networking (EtherCAT, CAN) and cascaded loop synchronization
- Functional safety for motor drives (STO, SS1, SIL/PL concepts)