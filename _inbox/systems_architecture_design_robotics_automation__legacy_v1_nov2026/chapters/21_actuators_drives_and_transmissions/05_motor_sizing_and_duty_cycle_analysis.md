## Motor Sizing and Duty Cycle Analysis


### Overview

Motor sizing is the process of choosing a motor (and usually a transmission, winding, and drive) that can deliver the torque, speed, and power an application demands without exceeding its electrical, magnetic, mechanical, or thermal limits. Duty cycle analysis is the companion step. It reduces a time-varying load profile (acceleration, constant-speed motion, deceleration, dwell, holding) to the few numbers that govern motor selection: peak torque, RMS (thermally equivalent) torque, peak and average speed, peak power, and regenerative energy.

In robotics and automation, undersizing causes overheating, saturation, or loss of tracking. Oversizing adds mass, cost, inertia, and energy consumption, and it hurts backdrivability and dynamic performance of the joint or axis.

This topic assumes a servo-class permanent magnet synchronous motor (PMSM) or brushless DC (BLDC) driven with Field Oriented Control (FOC). FOC is the vector-control method that regulates the torque-producing current $i_q$ in a rotor-aligned frame, so that torque is $T = K_t\, i_q$ for a surface-mounted machine. Other motor types are covered briefly at the end.

**Key Points**

- Sizing checks four independent limits: peak torque (current/saturation), RMS torque (heating), speed (back-EMF versus bus voltage and mechanical limits), and power-supply limits (bus voltage, current, regeneration).
- Heating is driven by $I^2R$ losses, and since $T \propto i_q$, copper loss is proportional to $T^2$. This is why RMS torque, not average torque, is the thermal metric.
- Gear ratio selection couples to every other result: it scales motor speed by $N$, divides load torque by $N$, and divides reflected load inertia by $N^2$.
- All numerical results depend on assumed efficiencies, thermal resistances, and parameters. Treat them as design estimates to be verified by measurement.

### Sizing Workflow

```mermaid
flowchart TD
    A["Capture requirements: motion, load, environment, supply"] --> B["Build motion profile: position, velocity, acceleration"]
    B --> C["Compute load torque and reflected inertia via transmission model"]
    C --> D["Select gear ratio: speed limit, torque need, inertia match"]
    D --> E["Build duty cycle table: torque, speed, time per segment"]
    E --> F["Compute peak torque, RMS torque, peak speed, peak power"]
    F --> G{"Candidate motor meets peak, RMS, speed, voltage limits?"}
    G -- "No" --> H["Change motor, winding, gear ratio, or profile"]
    H --> C
    G -- "Yes" --> I["Thermal check: winding temperature and derating"]
    I --> J{"Thermal limits satisfied?"}
    J -- "No" --> H
    J -- "Yes" --> K["Size drive, bus voltage, and regeneration handling"]
    K --> L["Apply margins and verify by measurement"]
```

### Requirements Capture

| Category | Quantities to define |
| --- | --- |
| Kinematics | Move distance or angle, move time, cycle time, dwell time, maximum velocity, positioning accuracy |
| Load | Payload mass and inertia (and its range), friction, gravity orientation, external or process forces, shock loads |
| Transmission | Type (direct, gear, belt, screw, rack), ratio, efficiency, backlash, inertia |
| Environment | Ambient temperature range, altitude, mounting heat-sinking, enclosure rating, cooling method |
| Electrical | Bus voltage range (including sag), drive current limits, regeneration capability |
| Life and safety | Required service life, holding requirement on power loss (brake), safety-rated functions |

For articulated robots, the inertia seen by each joint varies with configuration. Size for the worst-case configuration and also evaluate representative trajectories.

### Load Model and Reflected Quantities

#### Load Torque Components

The torque required at the transmission output (load side) is the sum of:

$$T_{out} = J_L\,\alpha_L + T_f\,\mathrm{sgn}(\omega_L) + T_g + T_{proc}$$

where $J_L$ is the load inertia, $\alpha_L$ the load angular acceleration, $T_f$ the friction torque (Coulomb plus viscous, $b\,\omega_L$, if significant), $T_g$ the gravity torque, and $T_{proc}$ any process or external torque. For a rotating link of mass $m$ with center of mass at distance $r$ from the axis at angle $\theta$ from vertical, $T_g = m\,g\,r\sin\theta$.

#### Motor Torque Through a Gear

With gear ratio $N$ ($\omega_m = N\omega_L$, $\alpha_m = N\alpha_L$), gear efficiency $\eta$, and motor rotor inertia $J_m$ (including any input-side gear inertia), the motor torque depends on the direction of power flow:

$$T_m = J_m\,\alpha_m + \frac{T_{out}}{N\,\eta} \quad \text{if } T_{out}\,\omega_L \ge 0 \ (\text{motoring})$$



$$T_m = J_m\,\alpha_m + \frac{\eta\,T_{out}}{N} \quad \text{if } T_{out}\,\omega_L < 0 \ (\text{back-driven})$$

Using $1/(N\eta)$ for motoring and $\eta/N$ for back-driving reflects that gear losses always oppose power flow. Some references apply $\eta$ only to the external torque and treat the inertial terms as lossless. That is a simplification that slightly underestimates motor torque.

#### Transmission Equivalents

| Transmission | Speed relation | Reflected load inertia at motor | Motor torque from load force or torque (motoring) |
| --- | --- | --- | --- |
| Direct drive | $\omega_m = \omega_L$ | $J_L$ | $T_L$ |
| Gear ratio $N$ | $\omega_m = N\omega_L$ | $J_L/N^2$ | $T_L/(N\eta)$ |
| Belt or pulley, radius $r$ | $\omega_m = v/r$ | $m\,r^2$ | $F\,r/\eta$ |
| Ball screw, lead $P$ (m/rev) | $\omega_m = 2\pi v/P$ | $m\,(P/2\pi)^2 + J_{screw}$ | $F\,P/(2\pi\eta)$ |
| Rack and pinion, pinion radius $r$ | $\omega_m = v/r$ | $m\,r^2 + J_{pinion}$ | $F\,r/\eta$ |

**Example**

A vertical ball-screw axis carries $m = 15\ \text{kg}$ with lead $P = 10\ \text{mm}$, efficiency $\eta = 0.9$, and must accelerate upward at $5\ \text{m/s}^2$ to $v = 0.5\ \text{m/s}$ (friction neglected).

- Force: $F = m(g + a) = 15 \times (9.81 + 5) = 222.2\ \text{N}$
- Motor torque (load part): $T = F P/(2\pi\eta) = 222.2 \times 0.01/(2\pi \times 0.9) \approx 0.393\ \text{N·m}$
- Reflected inertia: $J = m (P/2\pi)^2 = 15 \times (0.0015915)^2 \approx 3.80\times10^{-5}\ \text{kg·m}^2$
- Motor speed: $\omega_m = 2\pi \times 0.5/0.01 = 314.2\ \text{rad/s} \approx 3000\ \text{rpm}$

Add the motor and screw inertia times $\alpha_m$ for the complete torque. Holding this load against gravity at standstill requires $m g P/(2\pi\eta)$ if the screw is back-drivable, or a brake if it is not.

#### Gravity and Holding Torque

For vertical or tilted axes the motor must hold $T_g/N$ (approximately) during dwell, which produces continuous $I^2R$ loss at zero speed. This holding loss counts fully toward RMS torque and also stresses a motor with no cooling airflow. A power-off brake lets the motor release current during long dwells.

### Motion Profiles

The motion profile fixes the peak velocity and acceleration, which fix peak torque. For a rest-to-rest move of distance $\theta$ in time $t$:

| Profile | Peak velocity | Peak acceleration | RMS acceleration (over move) | Notes |
| --- | --- | --- | --- | --- |
| Triangular | $2\theta/t$ | $4\theta/t^2$ | $4\theta/t^2$ | Lowest peak acceleration for fixed $\theta, t$, but high peak velocity |
| Trapezoidal ($t_a = t_c = t_d = t/3$) | $1.5\theta/t$ | $4.5\theta/t^2$ | $\approx 3.67\theta/t^2$ | Common default, discontinuous acceleration |
| Cubic polynomial | $1.5\theta/t$ | $6\theta/t^2$ | $\approx 3.46\theta/t^2$ | Minimizes $\int a^2\,dt$, nonzero acceleration at endpoints |
| Quintic (minimum jerk) | $1.875\theta/t$ | $\approx 5.77\theta/t^2$ | $\approx 4.14\theta/t^2$ | Zero acceleration at endpoints, smooth torque |

For a general symmetric trapezoid with acceleration time $t_a$:

$$\omega_{pk} = \frac{\theta}{t - t_a}, \qquad \alpha_{pk} = \frac{\omega_{pk}}{t_a}$$

**Key Points**

- For an inertia-dominated load, torque is proportional to acceleration, so the RMS acceleration column indicates relative heating during the move.
- S-curve or jerk-limited profiles reduce excitation of compliance and torque-step stress but raise peak acceleration for the same move time.
- Slowing a move slightly can reduce peak torque disproportionately. Peak acceleration scales as $1/t^2$ and copper loss as $1/t^4$ for a fixed distance.

### Torque, Speed, and Power Requirements

#### Duty Cycle Table

A duty cycle is a sequence of segments $i = 1\dots n$, each with a torque $T_i$, speed $\omega_i$, and duration $t_i$. Dwell and idle segments belong in the table with their actual torque, which may be zero or a holding torque.

#### Characteristic Values

$$T_{rms} = \sqrt{\frac{\sum_i T_i^2\, t_i}{\sum_i t_i}}, \qquad T_{pk} = \max_i |T_i|, \qquad \omega_{pk} = \max_i |\omega_i|$$



$$P_{pk} = \max_t |T(t)\,\omega(t)|$$

The sum of $t_i$ must cover the whole repeating cycle including dwell, because dwell time reduces average heating. For a motor whose cooling depends on rotor speed (fan-cooled induction motors, some open-frame designs), dwell at standstill cools less effectively than the simple RMS suggests, and the vendor's low-speed derating must be applied.

#### Mechanical Life Metrics

Gearboxes and bearings are rated on load-weighted averages that use higher exponents than RMS:

$$T_{avg} = \left(\frac{\sum_i \omega_i\, t_i\, |T_i|^{p}}{\sum_i \omega_i\, t_i}\right)^{1/p}$$

The exponent $p$ is manufacturer- and component-specific (commonly 3 for ball bearings and many gear life models, and 10/3 for roller bearings). Check the catalog definition for the specific gearbox, since averaging conventions differ.

#### Torque-Speed Envelope

A motor and drive combination has three operating regions in the torque-speed plane:

- **Continuous (S1) region:** torque up to the continuous rating, limited by winding temperature. Thermal limits apply to RMS torque over the cycle.
- **Intermittent region:** torque up to the peak rating for short durations, limited by drive current, magnetic saturation, and demagnetization risk.
- **Voltage-limited boundary:** at higher speed, back-EMF plus resistive and inductive drops consume the available voltage.

For FOC with $i_d = 0$, the steady-state voltage requirement in the rotor frame (amplitude-invariant convention) is:

$$v_d = -\omega_e L_q\, i_q, \qquad v_q = R\, i_q + \omega_e\,\lambda_{pm}, \qquad \sqrt{v_d^2 + v_q^2} \le \frac{V_{dc}}{\sqrt{3}}$$

where $\omega_e = p\,\omega_m$ is the electrical speed ($p$ pole pairs), $\lambda_{pm}$ the magnet flux linkage, $L_q$ the q-axis inductance, and $R$ the phase resistance. Neglecting $R$, the speed limit at a given $i_q$ is approximately:

$$\omega_{m,max} \approx \frac{V_{dc}/\sqrt{3}}{p\sqrt{\lambda_{pm}^2 + (L_q\, i_q)^2}}$$

The usable bus voltage is lower in practice because of dead time, supply sag, and PWM headroom. Field weakening (negative $i_d$) can extend speed but costs current and heat.

### Motor Constant and Winding Selection

The motor constant compares frames independently of winding:

$$K_m = \frac{K_t}{\sqrt{1.5\,R}} \quad \left[\frac{\text{N·m}}{\sqrt{\text{W}}}\right] \quad (\text{FOC amplitude-invariant, phase } R)$$

so that copper loss at torque $T$ is $P_{cu} = (T/K_m)^2$, equivalent to $P_{cu} = 1.5\,R\,i_q^2$. Datasheets may define $K_m$ with line-to-line resistance and RMS current, which changes the numerical factor, so verify the convention before comparing motors.

For a given frame, changing the number of turns scales $K_t$ proportionally and $R$ with the square of the turns, so $K_m$ stays roughly constant. The winding choice therefore trades current for voltage:

- A high-$K_t$ winding needs less current for a given torque (smaller drive and cables, less drive heating) but has higher back-EMF, so it reaches the voltage limit at lower speed.
- A low-$K_t$ winding supports higher speed on the same bus but needs more current.

Select the winding so that the peak current stays within the drive's rating and the worst-case voltage demand stays within the available bus voltage with margin.

### Gear Ratio Selection

#### Inertia Matching

If the motor torque only had to accelerate inertia, the load acceleration would be:

$$\alpha_L = \frac{N\,T_m}{J_L + N^2 J_m}$$

Maximizing over $N$ gives the inertia-matched ratio:

$$N_{opt} = \sqrt{\frac{J_L}{J_m}}, \qquad \alpha_{L,max} = \frac{T_m}{2\sqrt{J_L J_m}}$$

At $N_{opt}$ the reflected load inertia $J_L/N^2$ equals the rotor inertia $J_m$. This is a performance optimum for pure inertial acceleration, not a requirement. Practical inertia ratios (reflected load to rotor) of 1:1 up to 10:1 or more are used depending on transmission stiffness and control bandwidth requirements, and vendor guidance varies. High ratios make the load harder to control because the motor-side loop sees less of the load.

#### Feasible Ratio Window

- **Upper bound from speed:** $N \le \omega_{m,max}/\omega_{L,max}$.
- **Lower bound from torque:** peak motor torque rises as $N$ falls because the load-referred term $(J_L\alpha_L + T_f)/(N\eta)$ grows.
- **Other effects of a high $N$:** more reflected friction, more backlash influence on the motor side, lower backdrivability and force transparency, and higher iron and windage losses at higher motor speed.

In robotics, low ratios (quasi-direct-drive) favor force control and impact tolerance, while high-ratio strain-wave or cycloidal gearing favors torque density and compactness.

### Thermal Analysis

#### Losses

The dominant loss at low and medium speed is copper loss:

$$P_{cu} = 1.5\,R(T_w)\,i_{q,rms}^2$$

where $i_{q,rms}$ is the RMS over the cycle of the q-axis current amplitude. Winding resistance rises with temperature:

$$R(T_w) \approx R_{25}\left[1 + 0.00393\,(T_w - 25)\right]$$

The copper temperature coefficient of about 0.0039 per °C is the standard value. Iron losses (hysteresis and eddy-current) and mechanical losses grow with speed and become significant in high-speed duty. Drive losses (conduction and switching) heat the drive rather than the motor, but share the cabinet or joint enclosure.

#### Lumped Thermal Model

A two-node model captures the main dynamics:

$$C_w\frac{dT_w}{dt} = P - \frac{T_w - T_h}{R_w}, \qquad C_h\frac{dT_h}{dt} = \frac{T_w - T_h}{R_w} - \frac{T_h - T_{amb}}{R_h}$$

with winding and housing heat capacities $C_w, C_h$ and thermal resistances $R_w$ (winding to housing) and $R_h$ (housing to ambient). At steady state:

$$T_w = T_{amb} + P\,(R_w + R_h)$$

Typically the winding time constant $R_w C_w$ is on the order of tens of seconds and the housing time constant on the order of many minutes [Inference]. Actual values depend on frame size, mounting, and cooling, and must come from vendor data or measurement.

Insulation class sets the winding temperature limit: Class B, 130 °C; Class F, 155 °C; Class H, 180 °C. Keep a margin below the class limit for hot spots and tolerance.

#### Short-Time Overload

For a pulse of duration $t_{on}$ that starts with the winding at housing temperature and with the housing held near its continuous-operation temperature, a single-lump winding model gives:

$$\left(\frac{T_{pulse}}{T_{cont}}\right)^2 \approx \frac{1}{1 - e^{-t_{on}/\tau_w}}$$

For $\tau_w = 20\ \text{s}$ and $t_{on} = 2\ \text{s}$: $1 - e^{-0.1} = 0.0952$, so the ratio is about $\sqrt{10.5} \approx 3.2$. For a motor with 3× peak-to-continuous torque, the peak rating (saturation, current limit, demagnetization) rather than winding temperature is then the binding constraint. This is a coarse upper-bound estimate that ignores housing warm-up, so repeated pulses must be assessed with the average power.

#### Ambient and Altitude Derating

Since $P \propto T^2$ and the permissible temperature rise is linear in ambient headroom, continuous torque derates approximately as:

$$T_{cont}(T_{amb}) \approx T_{cont,rated}\sqrt{\frac{T_{max} - T_{amb}}{T_{max} - T_{amb,rated}}}$$

For a Class F motor ($T_{max} = 155\ \text{°C}$) rated at 40 °C ambient and used at 60 °C: $\sqrt{95/115} \approx 0.91$, a 9% derating. This neglects the resistance change and cooling-path effects. Many motors also derate above roughly 1000 m altitude because of reduced air cooling.

Magnet temperature also matters. NdFeB magnet remanence falls with temperature (on the order of −0.1% per °C, grade-dependent), so $K_t$ drops when the motor is hot and more current is needed for the same torque.

### Duty Cycle Analysis

#### Standard Duty Types

IEC 60034-1 defines duty types for rated machine operation:

| Type | Description |
| --- | --- |
| S1 | Continuous operation at constant load until thermal equilibrium |
| S2 | Short-time duty at constant load, followed by rest long enough to return to ambient |
| S3 | Intermittent periodic duty with constant-load and rest periods, starting current not affecting temperature |
| S4 | Intermittent periodic duty including significant starting effects |
| S5 | Intermittent periodic duty including starting and electric braking |
| S6 | Continuous-operation periodic duty with load and no-load periods |
| S7 to S10 | Variants with starts and braking, variable load and speed, or discrete loads |

Servo and robotic axes rarely map exactly to these categories. In practice the RMS torque against the continuous rating, combined with a peak check, serves as the working criterion. The load factor for intermittent duty is $t_{on}/t_{cycle}$ (often expressed as a percentage).

#### Multiple Cycles and Robot Trajectories

- Evaluate every distinct cycle (nominal, fast, heavy payload, startup, homing) and size for the worst thermal case.
- For multi-joint robots, simulate inverse dynamics, $\tau = M(q)\ddot q + C(q,\dot q)\dot q + g(q) + \tau_f$, over representative trajectories to obtain each joint's torque history, then compute RMS and peak per joint. Rigid-body dynamics libraries such as Pinocchio can compute this.
- Include non-motion operating states such as holding payloads, collision stops, and emergency deceleration.

### Worked Example

A horizontal rotary joint moves a load through a harmonic (strain-wave) gear.

**Inputs**

| Parameter | Value |
| --- | --- |
| Move | 90° = 1.5708 rad in 0.3 s, then dwell, cycle time 1.0 s |
| Profile | Trapezoid, $t_a = t_c = t_d = 0.1\ \text{s}$ |
| Load inertia $J_L$ | 0.05 kg·m² |
| Load friction $T_f$ | 0.5 N·m (Coulomb, at load) |
| Gear | $N = 50$, $\eta = 0.8$ (motoring), gear inertia neglected |
| Gravity | None (horizontal axis) |

**Candidate motor (hypothetical)**

| Parameter | Value |
| --- | --- |
| Pole pairs $p$ | 5 |
| $K_t$ | 0.050 N·m/A ($\lambda_{pm} = 6.67\ \text{mWb}$) |
| Phase $R$ (25 °C) | 0.8 Ω |
| $L_d = L_q$ | 0.4 mH |
| Rotor inertia $J_m$ | $2.0\times10^{-5}\ \text{kg·m}^2$ |
| Continuous torque (S1, 100 K winding rise) | 0.14 N·m |
| Peak torque | 0.42 N·m |
| Maximum speed | 6000 rpm |
| Thermal resistance, winding to ambient | 8 K/W |
| Drive | 48 V bus, 10 A peak (amplitude) |

#### Step 1: Kinematics

- Load peak velocity: $\omega_{pk} = \theta/(t - t_a) = 1.5708/0.2 = 7.854\ \text{rad/s}$ (75 rpm)
- Load acceleration: $\alpha_L = 7.854/0.1 = 78.54\ \text{rad/s}^2$
- Motor peak speed: $50 \times 7.854 = 392.7\ \text{rad/s} = 3750\ \text{rpm}$
- Motor acceleration: $\alpha_m = 50 \times 78.54 = 3927\ \text{rad/s}^2$

#### Step 2: Torque per Segment

- **Acceleration:** $T_{out} = 0.05 \times 78.54 + 0.5 = 4.427\ \text{N·m}$, motoring. $T_m = 2\times10^{-5} \times 3927 + 4.427/(50 \times 0.8) = 0.0785 + 0.1107 = 0.1892\ \text{N·m}$
- **Constant speed:** $T_{out} = 0.5\ \text{N·m}$. $T_m = 0.5/40 = 0.0125\ \text{N·m}$
- **Deceleration:** $T_{out} = -3.927 + 0.5 = -3.427\ \text{N·m}$, back-driven. $T_m = 2\times10^{-5}\times(-3927) + (-3.427)(0.8)/50 = -0.0785 - 0.0548 = -0.1334\ \text{N·m}$
- **Dwell (0.7 s):** $T_m = 0$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" font-family="sans-serif" font-size="12">
<title>Duty Cycle Velocity and Torque Profile (svg_diagram)</title>
<g fill="currentColor" text-anchor="middle">
<text x="460" y="18" font-size="14">Worked Example Duty Cycle: Motor Velocity and Torque (svg_diagram)</text>
<text x="145" y="40">Accel</text>
<text x="215" y="40">Const</text>
<text x="285" y="40">Decel</text>
<text x="565" y="40">Dwell (0.7 s)</text>
</g>
<g stroke="currentColor" fill="none" stroke-width="1.5">
<line x1="110" y1="130" x2="810" y2="130" />
<line x1="110" y1="45" x2="110" y2="130" />
<polyline points="110,130 180,50 250,50 320,130 810,130" stroke-width="2.5" />
<line x1="110" y1="270" x2="810" y2="270" />
<line x1="110" y1="175" x2="110" y2="340" />
<polyline points="110,270 110,190 180,190 180,265 250,265 250,327 320,327 320,270 810,270" stroke-width="2.5" />
<line x1="110" y1="239" x2="810" y2="239" stroke-dasharray="6,4" />
<line x1="110" y1="301" x2="810" y2="301" stroke-dasharray="6,4" />
<line x1="110" y1="340" x2="810" y2="340" />
<line x1="110" y1="340" x2="110" y2="345" />
<line x1="180" y1="340" x2="180" y2="345" />
<line x1="250" y1="340" x2="250" y2="345" />
<line x1="320" y1="340" x2="320" y2="345" />
<line x1="810" y1="340" x2="810" y2="345" />
<line x1="180" y1="50" x2="180" y2="340" stroke-dasharray="2,5" opacity="0.5" />
<line x1="250" y1="50" x2="250" y2="340" stroke-dasharray="2,5" opacity="0.5" />
<line x1="320" y1="50" x2="320" y2="340" stroke-dasharray="2,5" opacity="0.5" />
</g>
<g fill="currentColor" text-anchor="end">
<text x="104" y="54">3750 rpm</text>
<text x="104" y="134">0</text>
<text x="104" y="194">+0.189 N·m</text>
<text x="104" y="274">0</text>
<text x="104" y="331">-0.133 N·m</text>
</g>
<g fill="currentColor" text-anchor="middle">
<text x="110" y="360">0</text>
<text x="180" y="360">0.1</text>
<text x="250" y="360">0.2</text>
<text x="320" y="360">0.3</text>
<text x="810" y="360">1.0 s</text>
</g>
<g fill="currentColor" text-anchor="start">
<text x="470" y="232">+/- T_rms = 0.0733 N·m (cycle RMS, dashed)</text>
<text x="470" y="100">Motor velocity</text>
<text x="470" y="310">Motor torque</text>
</g>
<g fill="currentColor" text-anchor="middle">
<text x="460" y="388" font-size="13">Figure: Trapezoidal move with dwell, worked example (svg_diagram)</text>
</g>
</svg>

#### Step 3: Characteristic Values

$$T_{rms} = \sqrt{\frac{0.1892^2(0.1) + 0.0125^2(0.1) + 0.1334^2(0.1) + 0\cdot(0.7)}{1.0}} = \sqrt{0.005375} \approx 0.0733\ \text{N·m}$$

- Peak motor power: at the end of acceleration, $0.1892 \times 392.7 \approx 74\ \text{W}$ (motoring).
- Peak regenerative power: at the start of deceleration, $0.1334 \times 392.7 \approx 52\ \text{W}$.
- Current: $i_q = 3.78\ \text{A}$ (accel), $0.25\ \text{A}$ (constant), $-2.67\ \text{A}$ (decel). $i_{q,rms} = 0.0733/0.05 = 1.47\ \text{A}$.
- Average copper loss (cold $R$): $P_{cu} = 1.5 \times 0.8 \times 1.47^2 \approx 2.58\ \text{W}$.

#### Step 4: Voltage Check at End of Acceleration

At $\omega_e = 5 \times 392.7 = 1963\ \text{rad/s}$, $i_q = 3.78\ \text{A}$:

- $v_q = 0.8 \times 3.78 + 1963 \times 0.00667 = 3.03 + 13.09 = 16.1\ \text{V}$
- $v_d = -1963 \times 0.0004 \times 3.78 = -2.97\ \text{V}$
- $|v| = \sqrt{16.1^2 + 2.97^2} \approx 16.4\ \text{V}$

Available linear voltage at 48 V is $48/\sqrt{3} = 27.7\ \text{V}$. A 24 V bus (13.9 V available) would not support this profile.

#### Step 5: Thermal Check

- Cold-resistance estimate: $\Delta T = 2.58 \times 8 = 20.6\ \text{K}$.
- With resistance rise, $\Delta T = 20.6/(1 - 0.00393 \times 20.6) \approx 22.5\ \text{K}$, giving a winding temperature of about 47.5 °C at 25 °C ambient.

**Output**

| Check | Required | Capability | Margin |
| --- | --- | --- | --- |
| Peak torque | 0.189 N·m | 0.42 N·m | 2.2× (45% used) |
| RMS torque | 0.0733 N·m | 0.14 N·m | 1.9× (52% used) |
| Peak speed | 3750 rpm | 6000 rpm | 1.6× |
| Voltage demand | 16.4 V | 27.7 V | 1.7× |
| Peak current | 3.78 A (amplitude) = 2.67 A rms | 10 A peak | 2.6× |
| Winding temperature | ≈ 47.5 °C | 155 °C (Class F) | Large |

The candidate meets every limit with generous margin, so a smaller frame could be evaluated. For a weaker but lighter motor, recompute inertia matching because $J_m$ changes the optimum.

#### Gear Ratio Comparison

Peak acceleration torque as a function of $N$ for this load: $T_{acc}(N) = J_m N\alpha_L + (J_L\alpha_L + T_f)/(N\eta) = 0.00157\,N + 5.534/N$.

| $N$ | Peak motor speed | Peak accel torque |
| --- | --- | --- |
| 50 | 3750 rpm | 0.189 N·m |
| 80 | 6000 rpm | 0.195 N·m |
| 100 | 7500 rpm | 0.212 N·m |

The minimum of $T_{acc}$ is near $N \approx 59$ (0.1865 N·m), but the curve is flat and $N = 50$ keeps more speed and voltage margin. Available ratios depend on the gearbox series.

#### Holding Variant

If the motor had to hold a constant 2.0 N·m gravity torque at the load during the dwell (ignoring its effect during motion), the holding torque at the motor is about $2.0/50 = 0.04\ \text{N·m}$ (conservative, ignoring friction assistance). RMS torque rises to $\sqrt{0.005375 + 0.04^2 \times 0.7} \approx 0.081\ \text{N·m}$, and a brake could remove that holding loss.

### Python Implementation

```python
import numpy as np
from dataclasses import dataclass

@dataclass
class Axis:
    J_load: float    # kg*m^2, load inertia
    T_fric: float    # N*m, Coulomb friction at load
    T_grav: float    # N*m, constant gravity torque at load
    N: float         # gear ratio
    eta: float       # gear efficiency (motoring)
    J_motor: float   # kg*m^2, rotor (and gear input) inertia

def trapezoid(theta, t_move, t_cycle, dt=1e-4):
    ta = t_move / 3.0
    w_pk = theta / (t_move - ta)
    a = w_pk / ta
    t = np.arange(0.0, t_cycle, dt)
    w = np.zeros_like(t)
    al = np.zeros_like(t)
    m1 = t < ta
    m2 = (t >= ta) & (t < t_move - ta)
    m3 = (t >= t_move - ta) & (t < t_move)
    al[m1], w[m1] = a, a * t[m1]
    w[m2] = w_pk
    al[m3], w[m3] = -a, a * (t_move - t[m3])
    return t, w, al

def motor_torque(ax, w_L, a_L):
    sgn = np.sign(w_L)
    T_out = ax.J_load * a_L + ax.T_fric * sgn + ax.T_grav
    p_out = T_out * w_L                      # >0 motoring, <0 back-driven
    T_in = np.where(p_out >= 0,
                    T_out / (ax.N * ax.eta),
                    T_out * ax.eta / ax.N)
    return T_in + ax.J_motor * ax.N * a_L

def thermal_sim(P, dt, Rw=1.0, Cw=20.0, Rh=7.0, Ch=250.0, Tamb=25.0):
    Tw = Th = Tamb
    out = np.empty(len(P))
    for k, p in enumerate(P):
        q_wh = (Tw - Th) / Rw
        q_ha = (Th - Tamb) / Rh
        Tw += dt * (p - q_wh) / Cw
        Th += dt * (q_wh - q_ha) / Ch
        out[k] = Tw
    return out

if __name__ == "__main__":
    ax = Axis(J_load=0.05, T_fric=0.5, T_grav=0.0, N=50, eta=0.8, J_motor=2e-5)
    Kt, R = 0.05, 0.8
    dt = 1e-4
    t, w_L, a_L = trapezoid(np.pi / 2, 0.3, 1.0, dt)
    T = motor_torque(ax, w_L, a_L)
    w_m = ax.N * w_L

    iq = T / Kt
    P_cu = 1.5 * R * iq**2                   # cold-resistance copper loss

    print(f"Peak motor speed : {np.max(w_m) * 60 / (2 * np.pi):.0f} rpm")
    print(f"Peak motor torque: {np.max(np.abs(T)):.3f} N*m")
    print(f"RMS motor torque : {np.sqrt(np.mean(T**2)):.4f} N*m")
    print(f"RMS i_q          : {np.sqrt(np.mean(iq**2)):.2f} A")
    print(f"Peak power       : {np.max(np.abs(T * w_m)):.0f} W")
    print(f"Avg copper loss  : {np.mean(P_cu):.2f} W")
```

Approximate expected output (small numerical differences from discretization are normal):

```plaintext
Peak motor speed : 3750 rpm
Peak motor torque: 0.189 N*m
RMS motor torque : 0.0733 N*m
RMS i_q          : 1.47 A
Peak power       : 74 W
Avg copper loss  : 2.58 W
```

Feeding a constant 2.58 W into `thermal_sim` with $R_w + R_h = 8\ \text{K/W}$ approaches a winding temperature of about 45.6 °C asymptotically (cold resistance; the resistance correction raises it to roughly 47.5 °C).

### Drive and Power Supply Sizing

#### Current Ratings

Drives specify current as either peak amplitude or RMS phase current. Convert before comparing:

$$I_{pk} = \sqrt{2}\,I_{rms}$$

In the worked example, the FOC amplitude of 3.78 A corresponds to about 2.67 A RMS phase current, and the cycle-RMS $i_q$ of 1.47 A corresponds to about 1.04 A RMS. The drive's continuous rating must exceed the RMS requirement, and its peak (time-limited) rating must exceed the peak requirement for the specified duration. Drive current ratings also derate with switching frequency and ambient temperature.

#### Bus Voltage

The bus must supply $V_{dc} \ge \sqrt{3}\,|v|_{max}$ plus allowances for dead time, supply tolerance, and sag under load. A common practice is to hold the peak voltage demand to about 85 to 90% of $V_{dc}/\sqrt{3}$ at the lowest expected supply voltage.

#### Regeneration

During deceleration or lowering of a load, energy flows back to the bus. An upper bound on the recoverable energy is the kinetic energy:

$$E_{kin} = \tfrac{1}{2}\left(J_L + N^2 J_m\right)\omega_L^2$$

In the example, $E_{kin} = \tfrac{1}{2}(0.05 + 0.05)(7.854)^2 \approx 3.08\ \text{J}$. If a bus capacitor absorbed all of it:

$$V_f = \sqrt{V_i^2 + \frac{2E}{C}}$$

With $C = 1000\ \mu\text{F}$ and $V_i = 48\ \text{V}$, $V_f \approx 92\ \text{V}$. Friction and gear losses absorb part of the energy, but this shows why designs need enough bus capacitance, a brake chopper and resistor, a regeneration-capable supply, or other axes that can absorb the energy. Check the drive's overvoltage trip level and the components' voltage ratings.

### Other Motor Types

| Type | Sizing considerations |
| --- | --- |
| Stepper (open loop) | Use the manufacturer's speed-torque (pull-out) curve, not a single torque number. Leave torque margin (a common rule of thumb is 1.5× to 2× or more) against missed steps, and watch mid-band resonance. Current is typically held at standstill, so heating at rest is significant. |
| Brushed DC | Continuous stall current, commutator and brush speed limits, and brush life constrain duty. Torque is proportional to armature current. |
| Induction (vector-controlled) | Rated flux and slip determine torque; low-speed cooling is reduced for shaft-fan machines; thermal derating at low speed is needed. |
| Hydraulic or pneumatic | Sized by force/flow/pressure rather than torque/current; duty analysis uses flow and pressure cycles and fluid heating. |

### Margins and Derating

Representative starting points (rule of thumb, adjust to the application, certification needs, and uncertainty in the load model):

| Item | Typical practice |
| --- | --- |
| Peak torque | Keep a margin of about 20 to 50% below the peak rating or saturation onset |
| RMS torque | Keep below roughly 70 to 80% of the continuous rating at the worst-case ambient |
| Speed | Stay below about 80 to 90% of rated maximum speed |
| Bus voltage demand | Stay below about 85 to 90% of the usable voltage at minimum supply |
| Drive peak current | Stay below about 80 to 90% of the drive's peak current rating |
| Load uncertainty | Include friction growth with wear and cold temperature, payload tolerance, and inertia variation |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Using average instead of RMS torque | Underestimates heating, causing overheating |
| Omitting dwell and holding torque from the cycle | RMS wrong in either direction, especially for vertical axes |
| Ignoring efficiency direction (motoring vs back-driving) | Misestimated deceleration torque and regeneration |
| Neglecting rotor and gear inertia | Underestimates acceleration torque, especially at high ratios |
| Mixing current conventions (peak vs RMS, phase vs line) | Torque, current, or loss errors of $\sqrt{2}$, $\sqrt{3}$, or 1.5 |
| Checking torque but not voltage at speed | Motor cannot reach the required speed under load |
| Using nominal ambient and cold motor values | Optimistic $K_t$ and $R$; real motors run hot |
| Sizing only for one configuration of a robot | Worst-case joint load missed |
| Ignoring regenerative energy | Bus overvoltage trips during deceleration |
| Treating the continuous rating as valid at all speeds | Iron and windage losses reduce capability at high speed |

### Verification

- **Instrument the winding:** use the motor's embedded thermistor or thermocouple, and log temperature while running the real duty cycle to steady state.
- **Log drive data:** record phase current RMS and peak, bus voltage, and speed, then compare against the computed values.
- **Identify the thermal model:** fit $R_w, C_w, R_h, C_h$ to a measured step-heating curve, then use the model to predict other cycles.
- **Validate torque:** compare commanded torque (from $K_t i_q$) against a load cell or torque sensor, across current and temperature.
- **Stress the worst case:** test at high ambient, heavy payload, and fastest cycle with the margin you intend to claim.

Results vary with motor tolerances, thermal interfaces, and drive implementation, so verification on representative hardware is the final authority.

**Conclusion**

Motor sizing converts a motion and load specification into torque, speed, power, and thermal requirements by reflecting the load through the transmission, building a duty cycle table, and evaluating peak and RMS values against the motor's torque-speed-temperature envelope. The gear ratio, motion profile, winding, and bus voltage interact, so sizing is iterative. A rigorous approach checks peak torque, RMS torque, voltage at speed, drive current, winding temperature, and regeneration together, applies margins and derating, and finishes with measurement on real hardware.

**Related Topics**

- Gear ratio selection and inertia matching for strain-wave, cycloidal, and planetary reducers
- Motion profile generation: S-curve, jerk-limited, and time-optimal trajectories
- Inverse dynamics and joint torque estimation for multi-axis robots
- Thermal modeling and parameter identification of electric motors
- Field weakening, MTPA, and extended-speed operation
- Winding design: turns, slot fill, and the $K_t$–$R$ trade-off
- Brake selection and holding torque for vertical axes
- Regenerative energy management: brake choppers and shared DC buses
- Reducer life calculation and bearing life under variable load
- Stepper motor torque-speed analysis and closed-loop stepper systems
- Quasi-direct-drive and series elastic actuator design
- Energy consumption optimization for robotic cells