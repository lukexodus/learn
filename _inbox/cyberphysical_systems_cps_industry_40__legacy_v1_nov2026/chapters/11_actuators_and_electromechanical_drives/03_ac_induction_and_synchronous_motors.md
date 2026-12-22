## AC Induction and Synchronous Motors


### Introduction and Role in CPS and Industry 4.0

AC machines are the dominant electromechanical actuators in industrial automation. They convert three-phase electrical power into rotational mechanical power through a rotating magnetic field produced by the stator windings. Two families cover most applications:

- **Induction motors (IM, asynchronous motors)** have a rotor that carries currents induced by the stator field. The rotor always turns slower than the field under motoring load.
- **Synchronous motors (SM)** have a rotor with its own magnetic field (permanent magnets, a field winding, or reluctance saliency). At steady state the rotor turns at exactly the speed of the stator field.

In Cyber-Physical Systems (CPS) and Industry 4.0 plants, these machines drive conveyors, pumps, fans, compressors, machine tool spindles, robot axes, and extruders. Modern installations rarely connect them directly to the grid for anything that needs control. A Variable Frequency Drive (VFD) or servo inverter sits between the supply and the motor, and it exposes speed, torque, current, temperature, and diagnostic data over industrial networks, which makes the motor and drive a data source for edge analytics, digital twins, and predictive maintenance.

**Key Points**

- Both machine types rely on a rotating magnetic field whose speed is set by supply frequency and pole count.
- Induction motors are rugged and inexpensive. Synchronous motors offer higher efficiency, higher power density, and exact speed lock.
- Modern control is almost always inverter-based, using scalar (V/f) or vector (field-oriented) methods.
- The drive, sensors, and network interface are as much a part of the actuator as the machine itself.

---

### Rotating Magnetic Field

#### Three-Phase Winding Principle

Three stator windings are spatially displaced by 120 electrical degrees. When they carry balanced three-phase currents:

$$i_a = I_m\cos(\omega_e t) \quad i_b = I_m\cos\left(\omega_e t - \tfrac{2\pi}{3}\right) \quad i_c = I_m\cos\left(\omega_e t + \tfrac{2\pi}{3}\right)$$

the three pulsating fields combine into a single field of constant magnitude (1.5 times the single-phase peak for ideal sinusoidal distribution) that rotates at the synchronous speed.

#### Synchronous Speed

$$n_s = \frac{120\,f}{P} \qquad \omega_s = \frac{2\pi f}{p}$$

where $n_s$ is synchronous speed in rpm, $f$ is the supply frequency in Hz, $P$ is the number of poles, $p = P/2$ is the number of pole pairs, and $\omega_s$ is synchronous speed in rad/s.

| Poles | 50 Hz (rpm) | 60 Hz (rpm) |
| --- | --- | --- |
| 2 | 3000 | 3600 |
| 4 | 1500 | 1800 |
| 6 | 1000 | 1200 |
| 8 | 750 | 900 |

**Key Points**

- Reversing the phase sequence (swapping any two supply leads) reverses the field rotation and therefore the motor direction.
- Higher pole counts give lower speed and, for a given power, higher torque.

```mermaid
flowchart TD
    A["Three-phase supply"] --> B["Stator windings 120 degrees apart"]
    B --> C["Rotating magnetic field at ns"]
    C --> D{"Rotor type"}
    D -->|"Induced rotor currents"| E["Induction motor: rotor speed below ns"]
    D -->|"Own rotor field"| F["Synchronous motor: rotor speed equals ns"]
    E --> G["Slip s = (ns - nr) / ns"]
    F --> H["Load angle delta"]
```

---

### Three-Phase Induction Motor

#### Construction

- **Stator:** laminated silicon-steel core with three-phase distributed windings in slots.
- **Squirrel-cage rotor:** aluminum or copper bars short-circuited by end rings, embedded in a laminated core. This is the most common type because it has no brushes, slip rings, or external rotor connections.
- **Wound rotor:** three-phase rotor windings brought out through slip rings, which allows external resistance for starting or speed control. It is less common today because inverters cover most of its use cases.
- **Frame, bearings, and cooling:** the standard enclosure ratings follow IEC 60034 (for example IP55 for industrial duty, with cooling methods such as TEFC, totally enclosed fan cooled). Frame sizes and mounting follow IEC 60072.

#### Operating Principle and Slip

The stator field sweeps across the rotor conductors at relative speed $n_s - n_r$. This induces voltages and currents in the rotor, and the interaction of rotor currents with the stator field produces torque. If the rotor reached synchronous speed, there would be no relative motion, no induced current, and no torque. Slip quantifies the difference:

$$s = \frac{n_s - n_r}{n_s} \qquad n_r = (1 - s)\,n_s$$

Typical full-load slip is about 1% to 5%, depending on motor size and design (small motors tend toward higher slip). The rotor current frequency is:

$$f_r = s\,f$$

**Key Points**

- Slip is 1 at standstill and approaches 0 at no load.
- Slip greater than 1 corresponds to plugging (braking by reversed rotation). Negative slip means the rotor runs above synchronous speed and the machine acts as a generator.

#### Per-Phase Equivalent Circuit

The standard steady-state model refers rotor quantities to the stator side:

- $R_1, X_1$: stator resistance and leakage reactance
- $X_m$: magnetizing reactance (parallel branch), with a core-loss resistance $R_c$ often included
- $R_2', X_2'$: referred rotor resistance and leakage reactance

The rotor branch resistance is split into a real loss part and a mechanical power part:

$$\frac{R_2'}{s} = R_2' + R_2'\,\frac{1-s}{s}$$

The second term represents the load: power dissipated in $R_2'(1-s)/s$ is the mechanical power developed.

#### Power Flow

$$P_{in} = \sqrt{3}\,V_L I_L \cos\varphi$$



$$P_{ag} = P_{in} - P_{cu1} - P_{core} \qquad P_{cu2} = s\,P_{ag} \qquad P_{mech} = (1-s)\,P_{ag}$$



$$T_e = \frac{P_{ag}}{\omega_s} = \frac{P_{mech}}{\omega_r}$$

where $P_{ag}$ is air-gap power, $P_{cu1}$ and $P_{cu2}$ are stator and rotor copper losses, and $P_{mech}$ is the developed mechanical power before friction and windage losses. Rotor copper loss equals slip times air-gap power, so efficiency falls as slip rises.

#### Torque-Speed Characteristic

Using the Thevenin equivalent seen from the rotor branch, with Thevenin voltage $V_{th}$ and impedance $R_{th} + jX_{th}$:

$$T_e = \frac{3}{\omega_s}\cdot\frac{V_{th}^2\,\dfrac{R_2'}{s}}{\left(R_{th} + \dfrac{R_2'}{s}\right)^2 + \left(X_{th} + X_2'\right)^2}$$

The maximum (breakdown or pull-out) torque occurs at slip:

$$s_{max} = \frac{R_2'}{\sqrt{R_{th}^2 + (X_{th}+X_2')^2}}$$

and its magnitude is independent of $R_2'$:

$$T_{max} = \frac{3}{2\omega_s}\cdot\frac{V_{th}^2}{R_{th} + \sqrt{R_{th}^2 + (X_{th}+X_2')^2}}$$

Two consequences matter in practice:

- Breakdown torque scales with the square of the applied voltage. A sag to 90% of rated voltage reduces available torque to roughly 81% of its rated-voltage value.
- Raising rotor resistance (wound rotor with external resistors, or a high-resistance cage design) shifts the torque peak toward higher slip, which raises starting torque without changing the peak value.

| Operating Point | Typical Characteristic |
| --- | --- |
| Locked rotor (starting) | High current (commonly 5 to 8 times rated), moderate torque |
| Pull-up torque | Minimum torque during acceleration |
| Breakdown torque | Maximum torque, often 2 to 3 times rated (design dependent) |
| Rated | Slip a few percent, current at rated value |
| No load | Slip near zero, current mostly magnetizing |

The values above are typical ranges and vary with design class and size.

#### NEMA and IEC Design Classes

Cage motors are built in standardized design classes that trade starting torque, starting current, and slip. NEMA Design A, B, C, and D (NEMA MG 1) describe characteristic curve shapes. Design B is the general-purpose default. Design C provides higher starting torque for hard-to-start loads, and Design D has high slip for high-inertia, cyclic loads. IEC 60034-12 defines the equivalent classes N and H for starting characteristics.

#### Efficiency Classes

IEC 60034-30-1 defines IE efficiency classes (IE1 standard, IE2 high, IE3 premium, IE4 super premium, IE5 ultra premium). Regulatory requirements for minimum classes vary by region and change over time, so current regional rules should be checked for any specific deployment.

**Example**

A 4-pole, 50 Hz, 11 kW induction motor is running at 1470 rpm with 400 V line-to-line supply.

- Synchronous speed: $n_s = 120 \times 50 / 4 = 1500$ rpm
- Slip: $s = (1500 - 1470)/1500 = 0.02$ (2%)
- Rotor current frequency: $f_r = 0.02 \times 50 = 1$ Hz
- Shaft torque (neglecting small friction and windage): $T = P / \omega_r = 11000 / (1470 \times 2\pi/60) = 11000/153.9 \approx 71.5$ N·m
- If the motor efficiency is 91% at this load, electrical input power is $11/0.91 \approx 12.09$ kW, and total losses are about 1.09 kW.
- Rotor copper loss is approximately $s \cdot P_{ag}$. Taking $P_{ag} \approx P_{mech}/(1-s) = 11/0.98 = 11.22$ kW gives $P_{cu2} \approx 0.22$ kW.

**Output**

The motor develops about 71.5 N·m at 1470 rpm, and roughly 0.22 kW of the total losses are dissipated in the rotor cage. Values are approximate because friction, windage, and stray losses are folded into the assumed efficiency.

---

### Starting and Speed Control of Induction Motors

#### Starting Methods (Direct-on-Line and Reduced-Voltage)

| Method | Description | Trade-off |
| --- | --- | --- |
| Direct-on-line (DOL) | Full voltage via contactor | Highest inrush current and mechanical shock |
| Star-delta | Start in wye (about one third of delta-connected torque and current), then switch to delta | Reduced inrush and torque; transient at switchover |
| Autotransformer | Reduced voltage taps | Bulky, but good torque per ampere |
| Soft starter | Thyristors ramp up the voltage | Smooth start; no speed control during run |
| VFD | Inverter ramps frequency and voltage | Full control; best starting performance and efficiency |

Reduced voltage reduces starting torque with the square of voltage, so the load must be able to accelerate on the reduced torque.

#### Scalar (V/f) Control

The stator flux is approximately proportional to the ratio of voltage to frequency:

$$\Phi_s \approx \frac{V_s}{2\pi f}$$

Holding $V/f$ roughly constant keeps the flux, and therefore the available torque, constant below the rated (base) frequency. At low frequency the stator resistance drop becomes significant, so a voltage boost is added to compensate. Above base frequency the voltage saturates at its maximum, flux weakens, and the machine enters the constant-power region where torque falls roughly as $1/f$.

V/f control is simple and needs no speed sensor, which makes it suitable for fans and pumps. Its dynamic torque response is limited, and precision at low speed is modest.

#### Field-Oriented (Vector) Control

Field-Oriented Control (FOC) decouples flux and torque control by transforming stator currents into a frame rotating with the rotor flux. The Clarke transform converts three phase currents to a stationary two-axis frame, and the Park transform rotates that frame to align with the rotor flux angle $\theta_e$:

$$i_d = i_\alpha\cos\theta_e + i_\beta\sin\theta_e \qquad i_q = -i_\alpha\sin\theta_e + i_\beta\cos\theta_e$$

In the rotor-flux-oriented frame, $i_{ds}$ sets the rotor flux and $i_{qs}$ sets the torque:

$$\lambda_r = L_m\,i_{ds} \quad (\text{steady state}) \qquad T_e = \frac{3}{2}\,p\,\frac{L_m}{L_r}\,\lambda_r\,i_{qs}$$

The rotor flux angle cannot be measured directly. The two common approaches are:

- **Indirect FOC (slip-frequency feedforward):** the flux angle is obtained by integrating the sum of measured rotor speed and computed slip frequency:

$$\omega_{sl} = \frac{L_m}{\tau_r\,\lambda_r}\,i_{qs} \qquad \theta_e = \int\left(p\,\omega_m + \omega_{sl}\right)dt \qquad \tau_r = \frac{L_r}{R_r}$$

This depends on the rotor time constant $\tau_r$, which drifts with rotor temperature.

- **Direct FOC / sensorless variants:** flux is estimated from a voltage/current model or observer, and speed can be estimated without an encoder. Low-speed and zero-speed performance of sensorless schemes is more limited and depends on the estimator design.

**Direct Torque Control (DTC)** is an alternative that selects inverter voltage vectors directly from torque and flux errors using hysteresis comparators, which gives very fast torque response at the cost of higher torque ripple and variable switching frequency.

```mermaid
flowchart LR
    A["Speed reference"] --> B["Speed PI"]
    B -->|"iq reference"| C["Current PI id and iq"]
    F["Flux reference"] -->|"id reference"| C
    C --> D["Inverse Park and SVPWM"]
    D --> E["Three-phase inverter"]
    E --> G["Induction motor"]
    G --> H["Encoder or sensorless estimator"]
    E --> I["Phase current sensing"]
    I --> J["Clarke and Park"]
    H --> K["Flux angle and speed estimation"]
    K --> J
    J -->|"id, iq feedback"| C
    K -->|"speed feedback"| B
```

**Other speed control methods (legacy or niche):** pole changing (Dahlander windings), wound-rotor resistance control, and slip energy recovery (Kramer and Scherbius drives). Doubly-fed induction machines are still widely used in wind generation.

#### Single-Phase Induction Motors

Single-phase supply produces a pulsating field rather than a rotating one, so these motors have no inherent starting torque and need an auxiliary mechanism: split-phase, capacitor-start, capacitor-run, or shaded-pole designs. They are used in small appliances and fans, and are less relevant to three-phase industrial automation.

---

### Synchronous Motors

#### Operating Principle

At steady state the rotor field locks to the rotating stator field. The two fields are separated by the **load angle** $\delta$ (or torque angle), which increases with load. The rotor speed is exactly $n_s$ regardless of load until the machine loses synchronism.

$$n_r = n_s = \frac{120\,f}{P}$$

#### Main Types

| Type | Rotor Excitation | Key Characteristics | Typical Use |
| --- | --- | --- | --- |
| Wound-field (electrically excited) | DC field winding via slip rings or brushless exciter | Adjustable power factor; large power | Large compressors, mills, generators |
| Surface-mounted PMSM (SPMSM) | Magnets on rotor surface | Smooth torque, low saliency | Servo drives, robotics |
| Interior PMSM (IPMSM) | Magnets buried in rotor | Magnet plus reluctance torque, wide field-weakening range | Traction, EVs, high-performance drives |
| Synchronous reluctance (SynRM) | None (saliency only) | No magnets or rotor copper; robust | Pumps, fans, industrial drives |
| Permanent-magnet-assisted SynRM | Small amount of magnet | Higher power factor than plain SynRM | Efficiency-focused drives |
| Line-start PM motor | Magnets plus starting cage | Self-starting on the grid at synchronous speed | Fixed-speed, high-efficiency applications |
| Hysteresis and small reluctance types | Special rotor materials | Precise constant speed at low power | Timers, instruments, turntables |

The Brushless DC (BLDC) machine is physically a permanent-magnet synchronous machine. Terminology differences are mainly about back-EMF shape and the drive method.

#### Phasor Model (Cylindrical-Rotor, Per Phase)

$$\bar{V} = \bar{E}_f + (R_a + jX_s)\,\bar{I}$$

where $E_f$ is the excitation (back-EMF) voltage, $X_s$ is the synchronous reactance, and $R_a$ is armature resistance. With $R_a$ neglected, the power per phase is:

$$P = \frac{V\,E_f}{X_s}\sin\delta \qquad P_{3\phi} = \frac{3\,V\,E_f}{X_s}\sin\delta$$

Here $V$ and $E_f$ are per-phase RMS magnitudes. Electromagnetic torque follows as $T = P_{3\phi}/\omega_s$.

For a salient-pole machine with direct and quadrature reactances $X_d$ and $X_q$, an additional reluctance term appears:

$$P_{3\phi} = 3\left[\frac{V E_f}{X_d}\sin\delta + \frac{V^2}{2}\left(\frac{1}{X_q} - \frac{1}{X_d}\right)\sin 2\delta\right]$$

For a salient machine with $X_q > X_d$ (typical for interior-magnet rotors), the reluctance term adds to the magnet torque and shifts the maximum-torque angle beyond 90 degrees in this convention. The sign convention for $X_d$ and $X_q$ differs between interior-magnet and wound-rotor literature, so equations should be checked against the source convention.

**Key Points**

- The maximum power in a cylindrical-rotor machine occurs at $\delta = 90°$ and is the pull-out limit. Practical operation uses load angles well below this for stability margin.
- A synchronous machine is not self-starting on a fixed-frequency supply without a starting mechanism. Stopped rotor poles cannot lock onto a field spinning at synchronous speed.

#### Power Factor Control and V-Curves (Wound-Field)

For a wound-field synchronous motor at constant load and supply voltage, varying the field current changes the armature current and power factor:

- **Under-excited:** lagging power factor (motor draws reactive power)
- **Normal excitation:** near unity power factor, minimum armature current
- **Over-excited:** leading power factor (motor supplies reactive power)

Plotting armature current against field current gives the characteristic V-curve, and a lightly loaded over-excited synchronous motor is sometimes run as a **synchronous condenser** for reactive power support.

#### Starting Synchronous Motors

- **Damper (amortisseur) windings:** a cage in the rotor pole faces gives induction-motor starting, then the machine pulls into synchronism when excitation is applied.
- **Variable-frequency starting:** an inverter ramps the stator frequency so the rotor follows from standstill. This is the dominant method with PMSM and SynRM, and it is what makes them practical.
- **Pony motor:** a small auxiliary motor brings large machines up to speed (historical for some installations).

#### Loss of Synchronism and Hunting

If load torque exceeds the pull-out torque, or a disturbance occurs, the rotor slips poles and loses synchronism, which produces large current and torque oscillations. Load-angle oscillations around the steady state are called hunting, and damper windings reduce them. With inverter-fed PMSMs, closed-loop current control largely avoids these problems.

#### Permanent Magnet Synchronous Motor Control

Vector control of PMSMs uses the rotor position directly (aligned with the magnet axis). For a surface-mounted machine with negligible saliency:

$$T_e = \frac{3}{2}\,p\,\lambda_m\,i_q$$

For an interior-magnet machine with saliency:

$$T_e = \frac{3}{2}\,p\left[\lambda_m\,i_q + (L_d - L_q)\,i_d\,i_q\right]$$

The controller commonly uses the **Maximum Torque Per Ampere (MTPA)** strategy, choosing $i_d$ and $i_q$ to produce a given torque with minimum current. Above base speed, the back-EMF approaches the available inverter voltage, and **field weakening** (negative $i_d$) extends the speed range at the expense of reduced torque. The usable range is bounded by the inverter voltage and current limits:

$$v_d^2 + v_q^2 \le V_{max}^2 \qquad i_d^2 + i_q^2 \le I_{max}^2$$

Position feedback comes from encoders, resolvers, or sensorless estimators (back-EMF observers at medium to high speed, high-frequency signal injection exploiting saliency at low speed). Sensorless performance at standstill depends on machine saliency and estimator design.

---

### Induction versus Synchronous Motors

| Criterion | Induction Motor | Synchronous Motor (PMSM and SynRM) |
| --- | --- | --- |
| Speed under load | Slightly below synchronous speed (slip) | Exactly synchronous |
| Rotor losses | Rotor copper loss present | Minimal (PMSM) or none (SynRM) |
| Efficiency | Good; IE3 and IE4 common | Generally higher at same output; varies with design |
| Power factor | Lagging, typically 0.8 to 0.9 at rated load | Higher, adjustable for wound-field |
| Power density | Moderate | Higher, especially with rare-earth magnets |
| Robustness and cost | Very robust and low cost | Higher cost for PM types (magnet materials) |
| Grid starting | Self-starting | Generally needs an inverter (or line-start design) |
| Dynamic response | Good with FOC | Excellent, typical servo choice |
| Low-speed control | Needs encoder or good estimator | Good with position sensing |
| Supply chain | No magnets | Depends on rare-earth supply for NdFeB and SmCo |

Efficiency and power-density comparisons depend strongly on size, design, duty cycle, and drive, and actual results may vary between products.

---

### Inverter Drive Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" font-family="sans-serif" font-size="12">
<text x="10" y="16" fill="currentColor" font-weight="bold">AC Motor Variable Frequency Drive Architecture (svg_diagram)</text>
<rect x="20" y="60" width="100" height="50" rx="4" fill="none" stroke="#888" />
<text x="70" y="80" text-anchor="middle" fill="currentColor">Three-phase</text>
<text x="70" y="96" text-anchor="middle" fill="currentColor">AC supply</text>
<rect x="160" y="60" width="100" height="50" rx="4" fill="none" stroke="#888" />
<text x="210" y="80" text-anchor="middle" fill="currentColor">Rectifier</text>
<text x="210" y="96" text-anchor="middle" fill="currentColor">AC to DC</text>
<rect x="300" y="60" width="100" height="50" rx="4" fill="none" stroke="#888" />
<text x="350" y="80" text-anchor="middle" fill="currentColor">DC bus</text>
<text x="350" y="96" text-anchor="middle" fill="currentColor">capacitors</text>
<rect x="440" y="60" width="100" height="50" rx="4" fill="none" stroke="#888" />
<text x="490" y="80" text-anchor="middle" fill="currentColor">Inverter</text>
<text x="490" y="96" text-anchor="middle" fill="currentColor">DC to AC</text>
<rect x="580" y="60" width="100" height="50" rx="4" fill="none" stroke="#888" />
<text x="630" y="80" text-anchor="middle" fill="currentColor">IM or SM</text>
<text x="630" y="96" text-anchor="middle" fill="currentColor">motor</text>
<rect x="440" y="170" width="100" height="50" rx="4" fill="none" stroke="#888" />
<text x="490" y="190" text-anchor="middle" fill="currentColor">Controller</text>
<text x="490" y="206" text-anchor="middle" fill="currentColor">V/f or FOC</text>
<rect x="300" y="170" width="100" height="50" rx="4" fill="none" stroke="#888" />
<text x="350" y="190" text-anchor="middle" fill="currentColor">Fieldbus</text>
<text x="350" y="206" text-anchor="middle" fill="currentColor">interface</text>
<rect x="580" y="170" width="100" height="50" rx="4" fill="none" stroke="#888" />
<text x="630" y="190" text-anchor="middle" fill="currentColor">Encoder or</text>
<text x="630" y="206" text-anchor="middle" fill="currentColor">estimator</text>
<line x1="120" y1="85" x2="160" y2="85" stroke="#888" marker-end="url(#arr2)" />
<line x1="260" y1="85" x2="300" y2="85" stroke="#888" marker-end="url(#arr2)" />
<line x1="400" y1="85" x2="440" y2="85" stroke="#888" marker-end="url(#arr2)" />
<line x1="540" y1="85" x2="580" y2="85" stroke="#888" marker-end="url(#arr2)" />
<line x1="490" y1="170" x2="490" y2="110" stroke="#888" marker-end="url(#arr2)" />
<line x1="630" y1="110" x2="630" y2="170" stroke="#888" marker-end="url(#arr2)" />
<line x1="580" y1="195" x2="540" y2="195" stroke="#888" marker-end="url(#arr2)" />
<line x1="400" y1="195" x2="440" y2="195" stroke="#888" marker-end="url(#arr2)" />
</svg>

**Drive power-stage considerations:**

- **Rectifier:** a diode bridge is the most common front end. Active front ends (IGBT rectifiers) enable regeneration to the grid and low harmonic distortion.
- **DC bus:** capacitors smooth the rectified voltage and absorb braking energy. A brake chopper with a resistor dissipates regenerated energy if the front end cannot return it.
- **Inverter:** IGBTs are typical at industrial voltages. SiC MOSFETs are increasingly used for higher switching frequency and efficiency.
- **Output effects:** fast voltage edges cause reflected-wave overvoltage on long cables, bearing currents, and electromagnetic interference. Mitigations include output reactors, dv/dt or sine filters, shaft grounding rings, and insulated bearings. Suitable motor insulation (inverter-duty) matters, as described in IEC 60034-18-41 and IEC 60034-25.
- **Input harmonics:** diode rectifiers draw non-sinusoidal current, which may require line reactors or filters to meet power-quality requirements.

---

### Motor Sizing, Duty, and Thermal Behavior

#### Sizing Workflow

1. Define the load torque-speed profile over the operating cycle, including peak and continuous demands, and load inertia.
2. Select speed range and any gearbox ratio. Reflected load inertia is $J_L/N^2$.
3. Calculate the root-mean-square (RMS) torque over the duty cycle:

$$T_{rms} = \sqrt{\frac{\sum T_i^2\,t_i}{\sum t_i}}$$

4. Compare $T_{rms}$ with the continuous torque rating at the lowest operating speed (self-cooled motors have reduced cooling at low speed), and peak torque with the breakdown or peak rating, with margin.
5. Check the inverter current and voltage ratings against the motor requirements.
6. Apply derating for altitude, ambient temperature, and supply voltage deviations as specified by the manufacturer.

**Example**

A drive cycle consists of 4 s at 40 N·m, 10 s at 20 N·m, and 6 s at 5 N·m, repeating continuously.

$$T_{rms} = \sqrt{\frac{40^2(4) + 20^2(10) + 5^2(6)}{20}} = \sqrt{\frac{6400 + 4000 + 150}{20}} = \sqrt{527.5} \approx 22.97\ \text{N·m}$$

A motor would need a continuous torque rating above about 23 N·m at the relevant speed, plus margin, and a peak capability above 40 N·m.

**Output**

The RMS torque is about 23 N·m. Selecting a motor with a rated torque near 23 N·m gives no margin, so a practical selection would choose a somewhat larger rating.

#### Thermal Classes and Duty Types

- Insulation classes (IEC 60085) such as B (130 °C), F (155 °C), and H (180 °C) define allowable winding temperatures. Motors are often rated with a temperature rise lower than the class limit to gain margin and life.
- A widely cited rule of thumb is that insulation life roughly halves for each 10 °C of sustained additional temperature. This is an approximate Arrhenius-type guideline rather than a guarantee.
- IEC 60034-1 defines duty types S1 (continuous), S2 (short-time), S3 to S8 (intermittent and varying loads). The selected duty type affects allowable load.
- Thermal protection uses PTC thermistors, PT100 sensors, or thermal switches embedded in the windings, with a drive input for trip or derating.

---

### Protection and Reliability

**Electrical and thermal protection**

- Overcurrent and short-circuit protection (fuses, circuit breakers, drive internal trips)
- Overload protection using thermal models or embedded temperature sensors
- Phase-loss and phase-imbalance detection, since voltage imbalance causes disproportionately large current imbalance and extra heating
- Ground-fault protection
- DC bus overvoltage and undervoltage protection in drives

**Common failure modes**

| Failure Mode | Typical Causes | Indicators |
| --- | --- | --- |
| Bearing failure | Lubrication loss, shaft currents from inverter, misalignment, overload | Vibration, noise, temperature rise |
| Stator insulation failure | Overheating, voltage stress from fast edges, contamination, moisture | Insulation resistance drop, partial discharge, ground fault |
| Broken rotor bars (cage) | Repeated hard starts, thermal stress, casting defects | Sidebands in current spectrum, speed fluctuation |
| Eccentricity | Bearing wear, mounting problems | Vibration, characteristic current components |
| Demagnetization (PM) | Excess temperature or current | Loss of torque constant, increased current for same torque |

**Functional safety.** Drives used in machinery safety typically provide Safe Torque Off (STO) and related functions (Safe Stop 1, Safely Limited Speed) specified in IEC 61800-5-2. Required safety integrity depends on the risk assessment for the application.

---

### Industry 4.0 Integration

**Communication and data**

- Drives expose process data (speed, torque, current, power, temperature, fault codes, operating hours) through fieldbuses and industrial Ethernet such as PROFINET, EtherNet/IP, EtherCAT, Modbus, and CANopen. Drive profiles such as PROFIdrive and CiA 402 standardize control words, status words, and operating modes.
- OPC UA companion specifications for drives (for example the OPC UA for Devices and related machinery models) provide vendor-neutral semantic access to drive data for upper-level systems. Availability varies by vendor and firmware version.

**Condition monitoring and predictive maintenance**

- **Motor Current Signature Analysis (MCSA):** the stator current spectrum contains sidebands related to broken rotor bars, eccentricity, and load oscillations. For broken bars, sidebands appear near $(1 \pm 2s)f$, where $f$ is the supply frequency.
- **Vibration analysis:** bearing defect frequencies, imbalance (1× running speed), and misalignment (often 2× running speed).
- **Thermal trending:** winding and bearing temperatures over time, correlated with load.
- **Insulation monitoring:** periodic insulation resistance and polarization index tests.
- **Edge analytics:** high-rate signals are processed locally to extract features, and summaries are forwarded to MES or cloud platforms. Alarm thresholds and model accuracy must be tuned per installation and may vary.

**Energy management.** Variable-speed operation of centrifugal loads exploits the affinity laws: flow scales with speed, pressure with speed squared, and power with speed cubed. A modest speed reduction therefore yields large energy savings for pumps and fans, although actual savings depend on the system curve and static head.

**Digital twin.** Parameters of the equivalent circuit (for induction motors) or the d-q model (for synchronous motors) can be identified from measurements and updated as the machine ages, enabling what-if analysis and model-based condition monitoring.

**Typical applications**

- Conveyors, palletizers, and material handling
- Pumps, fans, and compressors (induction and SynRM)
- Machine tool spindles and feed axes (induction and PMSM)
- Robot joints and servo axes (PMSM)
- Extruders, mixers, and mills
- Electric vehicle traction and AGV drives
- Wind turbine generators (doubly-fed induction and PM synchronous)

---

### Implementation Examples

#### Induction Motor Steady-State Torque-Speed Curve (Python)

This script evaluates the Thevenin-based torque equation across slip values and reports key operating points.

```python
import numpy as np

# Motor parameters (per-phase, referred to stator), example values
V_ll = 400.0          # line-to-line voltage (V)
f = 50.0              # supply frequency (Hz)
P = 4                 # number of poles
R1, X1 = 0.5, 1.0     # stator resistance / leakage reactance (ohm)
R2, X2 = 0.4, 1.0     # referred rotor resistance / leakage reactance (ohm)
Xm = 30.0             # magnetizing reactance (ohm)

V_ph = V_ll / np.sqrt(3)
ws = 2 * np.pi * f / (P / 2)            # synchronous speed (rad/s)

# Thevenin equivalent seen by rotor branch
Z1 = R1 + 1j * X1
Zm = 1j * Xm
Z_th = (Z1 * Zm) / (Z1 + Zm)
V_th = V_ph * (Zm / (Z1 + Zm))
R_th, X_th = Z_th.real, Z_th.imag

def torque(s):
    num = 3 * abs(V_th) ** 2 * (R2 / s)
    den = ws * ((R_th + R2 / s) ** 2 + (X_th + X2) ** 2)
    return num / den

slips = np.linspace(0.001, 1.0, 1000)
T = np.array([torque(s) for s in slips])

s_max_analytic = R2 / np.sqrt(R_th ** 2 + (X_th + X2) ** 2)
T_max = torque(s_max_analytic)
T_start = torque(1.0)

print(f"Synchronous speed: {ws * 60 / (2 * np.pi):.0f} rpm")
print(f"Breakdown slip:    {s_max_analytic:.3f}")
print(f"Breakdown torque:  {T_max:.1f} N*m at {(1 - s_max_analytic) * ws * 60 / (2 * np.pi):.0f} rpm")
print(f"Starting torque:   {T_start:.1f} N*m")
```

**Output**

The script prints the synchronous speed (1500 rpm), the breakdown slip, the breakdown torque with its speed, and the standstill torque. Exact values depend on the parameters entered. The simple model ignores core loss, saturation, skin effect in the rotor bars, and temperature effects, so predictions for real machines may vary.

#### V/f Profile Generator (Python)

```python
def vf_command(f_cmd, f_base=50.0, v_rated=400.0, v_boost=15.0, f_max=100.0):
    """Return the stator voltage command for a given frequency command.

    Below base frequency: linear V/f with low-frequency boost.
    Above base frequency: voltage held at rated (field weakening region).
    """
    f = max(0.0, min(abs(f_cmd), f_max))
    if f >= f_base:
        return v_rated
    slope = (v_rated - v_boost) / f_base
    return v_boost + slope * f

for f in (0, 5, 25, 50, 75):
    print(f"{f:>3} Hz -> {vf_command(f):6.1f} V")
```

The boost voltage needed in practice depends on the motor's stator resistance and load, and is normally tuned during commissioning or set by the drive's auto-tuning routine.

#### Clarke and Park Transforms (C)

```c
#include <math.h>

typedef struct { float alpha, beta; } ab_t;
typedef struct { float d, q; } dq_t;

/* Amplitude-invariant Clarke transform. Assumes ia + ib + ic = 0. */
ab_t clarke(float ia, float ib)
{
    ab_t out;
    out.alpha = ia;
    out.beta  = (ia + 2.0f * ib) * 0.57735027f;   /* 1/sqrt(3) */
    return out;
}

/* Park transform into the rotating frame at electrical angle theta_e. */
dq_t park(ab_t in, float theta_e)
{
    float c = cosf(theta_e), s = sinf(theta_e);
    dq_t out;
    out.d =  in.alpha * c + in.beta * s;
    out.q = -in.alpha * s + in.beta * c;
    return out;
}

/* Inverse Park transform. */
ab_t inv_park(dq_t in, float theta_e)
{
    float c = cosf(theta_e), s = sinf(theta_e);
    ab_t out;
    out.alpha = in.d * c - in.q * s;
    out.beta  = in.d * s + in.q * c;
    return out;
}
```

In a real implementation these functions are typically replaced by fixed-point or hardware-accelerated versions, and the electrical angle comes from an encoder, an observer, or (for induction motors) the integrated slip-compensated flux angle.

---

### Troubleshooting Guide

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Motor hums but does not start | Single-phasing, blocked rotor, or very low voltage | Measure all three phase voltages, check for mechanical jam |
| Motor runs in the wrong direction | Phase sequence reversed | Swap any two supply leads (or change drive direction setting) |
| High current at no load | Excess magnetizing current from overvoltage, worn air gap, or winding fault | Check supply voltage, compare with nameplate no-load current |
| Overheating at normal load | Voltage imbalance, blocked ventilation, high ambient, excessive starts | Measure current imbalance, inspect fan and cooling paths |
| Speed lower than expected (IM) | Overload, low voltage, broken rotor bars | Compare slip with nameplate, inspect current spectrum |
| VFD trips on overcurrent at start | Short ramp, boost too high, output short or ground fault | Check ramp time, V/f boost, insulation of cable and windings |
| VFD trips on overvoltage during deceleration | Regenerated energy raising the DC bus | Lengthen deceleration ramp, add brake chopper or regenerative front end |
| Bearing damage on inverter-fed motor | Common-mode voltage causing shaft currents | Add shaft grounding ring or insulated bearing, improve cabling and grounding |
| PMSM loses synchronism or oscillates | Wrong encoder offset, poor current loop tuning, overload | Re-run position alignment, verify d-q current regulation |
| Excess audible noise from drive | Low switching frequency, resonance | Increase switching frequency within thermal limits, adjust frequency skip bands |

---

### Conclusion

Induction and synchronous motors share the same stator structure and rotating-field principle, and differ in how the rotor produces its field. Induction motors rely on slip-induced rotor currents, which makes them simple, rugged, and economical. Synchronous motors lock to the field, which gives exact speed, high efficiency, and high power density, particularly in permanent-magnet and reluctance forms. Inverter drives with V/f or field-oriented control have made both types practical for precise, energy-efficient actuation. In CPS and Industry 4.0 systems, the motor-drive combination is an instrumented, networked actuator whose electrical signals support monitoring, diagnosis, and optimization.

**Related Topics**

- Space Vector PWM and inverter modulation strategies
- Sensorless control observers for induction and PMSM machines
- Direct Torque Control and model predictive control of AC drives
- Field weakening and MTPA strategies in interior PMSMs
- Synchronous reluctance and PM-assisted reluctance motor design
- Motor Current Signature Analysis and fault diagnosis techniques
- Bearing currents and EMC in inverter-fed drives
- Servo drive tuning and cascaded control loops
- Regenerative drives and active front ends
- Energy efficiency standards (IEC 60034-30-1) and system-level optimization
- Functional safety for drives (STO, SS1, SLS per IEC 61800-5-2)
- PROFIdrive, CiA 402, and OPC UA drive integration