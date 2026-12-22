## Scalar and Vector Control


### Purpose and Scope

A variable frequency drive (VFD) converts fixed-frequency AC supply power into variable-voltage, variable-frequency output using a rectifier, a DC bus, and a PWM inverter. The **control method** inside the drive determines how the output voltage and frequency are calculated from the speed reference and from measured quantities. The two fundamental families are:

- **Scalar control (V/Hz or V/f):** controls only the *magnitude* and *frequency* of the stator voltage (or current). It has no explicit regulation of the motor's internal flux and torque as separate quantities.
- **Vector control (field-oriented control, FOC):** controls both the *magnitude and phase* of the stator current space vector, resolving it into a flux-producing component and a torque-producing component that are regulated independently.

This reference covers the physical basis of induction motor behaviour, scalar control strategies (open-loop V/Hz, slip compensation, boost, IR compensation, current limit, constant-current variants), the mathematical foundation of vector control (Clarke and Park transformations, the dq reference frame, rotor flux orientation, direct and indirect orientation), sensorless and closed-loop implementations, direct torque control as a related alternative, tuning of current and speed loops, motor parameter identification, comparison and selection guidance, PLC and drive integration, a Structured Text function block for mode selection and supervision, commissioning, and troubleshooting.

**Key Points**

- Scalar control keeps $V/f$ roughly constant so that flux stays roughly constant. It is simple, robust, tolerant of motor data errors, and can drive several motors from one drive, but its torque response is slow and its low-speed performance is limited.
- Vector control regulates flux and torque independently through the $d$-axis and $q$-axis currents. It provides fast torque response, accurate speed regulation, and rated torque at very low speed (and at zero speed with feedback), but depends on accurate motor parameters.
- Sensorless vector control estimates speed and flux from measured currents and the commanded voltages. It performs well above a few hertz but loses accuracy near zero speed. Closed-loop vector control with an encoder or resolver provides full torque at zero speed.
- Both families run on the same hardware (rectifier, DC bus, inverter). The difference is the control software and which measurements are used.
- Parameter names, defaults, tuning procedures, and achievable performance figures differ between manufacturers and firmware versions. Always verify against the drive manual and the applicable electrical code edition.
- A control mode selection is not a safety function. Safe stop functions (STO, SS1) must come from certified drive safety features or external safety devices.

---

### Induction Motor Fundamentals for Control

#### Synchronous Speed, Slip, and Flux

The synchronous speed of the rotating stator field is:

$$n_s = \frac{120\,f}{P}$$

with $n_s$ in rpm, $f$ in Hz, and $P$ the number of poles. The rotor speed $n$ is lower by the slip:

$$s = \frac{n_s - n}{n_s}$$

The stator voltage is approximately proportional to frequency and air-gap flux:

$$V \approx 4.44\, f\, N\, \Phi$$

so air-gap flux satisfies $\Phi \propto V/f$ (ignoring the stator resistance drop). Holding $V/f$ constant holds flux constant, and therefore keeps the available torque roughly constant over the speed range below base speed.

#### Torque Production

The electromagnetic torque of an induction motor is proportional to the product of air-gap flux and the rotor current component in quadrature with it. In steady state, near rated slip, torque is approximately proportional to slip at constant flux:

$$T \approx K\,\Phi^2\,\frac{s\,\omega_s}{R_r}$$

where $\omega_s$ is the synchronous electrical frequency and $R_r$ is the rotor resistance (a simplified low-slip approximation). The key consequences for control are:

- Torque depends on **flux** and **slip frequency** (the difference between stator electrical frequency and rotor electrical speed).
- Flux must be held at an appropriate level to obtain torque without saturating the iron.
- At low frequency, the stator resistance voltage drop becomes a large fraction of the applied voltage, reducing real flux unless compensated.

#### Per-Phase Equivalent Circuit (Steady State)

The per-phase equivalent circuit contains stator resistance $R_s$, stator leakage reactance $X_{ls}$, magnetising reactance $X_m$, rotor leakage reactance $X_{lr}$, and rotor resistance $R_r/s$. Scalar control is derived from this steady-state model, while vector control is derived from the dynamic (transient) model in a rotating reference frame.

**Example**

A 37 kW, 400 V, 50 Hz, 4-pole motor has a nameplate speed of 1480 rpm.

- Synchronous speed: 1500 rpm. Rated slip: $(1500 - 1480)/1500 = 1.33\%$.
- Rated slip frequency: $s \times f = 0.0133 \times 50 \approx 0.67$ Hz.
- Volts per hertz: $400/50 = 8.0$ V/Hz.
- Rated torque: $9550 \times 37/1480 \approx 238.8$ N·m.

At rated torque the rotor electrical frequency (the slip frequency) is only about 0.67 Hz. This explains why precise torque control depends on resolving a very small difference between stator frequency and rotor speed.

---

### Scalar Control (V/Hz)

#### Principle

The drive generates an output voltage magnitude from the frequency reference using a programmed V/Hz profile. It uses neither a rotor position feedback nor an explicit torque loop. The voltage-frequency pair is the only commanded pair.

```mermaid
flowchart LR
    A["Speed reference"] --> B["Ramp generator"]
    B --> C["Frequency command f"]
    C --> D["V/Hz profile with boost"]
    C --> E["Slip compensation (optional)"]
    E --> D
    D --> F["Voltage magnitude V"]
    C --> G["Angle integrator"]
    F --> H["PWM modulator"]
    G --> H
    H --> I["Inverter"]
    I --> J["Motor"]
    J -. "Measured current" .-> E
    J -. "Measured current" .-> K["Current limit and stall prevention"]
    K --> B
```

#### V/Hz Profiles

| Profile | Voltage law | Typical use |
| --- | --- | --- |
| Linear | $V \propto f$ | Constant-torque loads (conveyors, positive displacement pumps) |
| Square-law (quadratic) | $V \propto f^2$ | Centrifugal fans and pumps, whose torque rises with speed squared |
| Custom multi-point | User-defined voltage at set frequencies | Special motors, resonance correction |
| Constant above base | Voltage fixed at maximum, frequency rises | Field-weakening region above base speed |

For centrifugal loads the square-law profile reduces flux, magnetising current, and losses at partial speed. This increases efficiency at light load, but it reduces the available torque margin, so do not use it for loads with high starting torque.

#### Voltage Boost and IR Compensation

At low frequency the stator resistance drop $I\,R_s$ consumes a large part of the applied voltage, which reduces air-gap flux and torque. **Voltage boost** adds a fixed voltage offset at low frequency. **Automatic boost** or **IR compensation** adds voltage in proportion to measured load current:

$$V_{out} = V_{V/Hz}(f) + K_{IR}\,I_{load}\,R_s$$

where $K_{IR}$ is a compensation gain between 0 and 1. A gain near 1 compensates the full drop but can cause instability and saturation at light load. Typical boost values are a few percent of rated voltage [typical range, motor-dependent].

**Example**

For the 400 V, 50 Hz motor (8 V/Hz):

- At 5 Hz the V/Hz voltage is 40 V.
- If rated current is 69 A and $R_s \approx 0.1\ \Omega$, the resistive drop is roughly $69 \times 0.1 \approx 6.9$ V (approximately, using a magnitude estimate that ignores phase). This is about 17% of 40 V, which noticeably reduces flux.
- A boost of about 3% to 8% of rated voltage at 0 Hz (12 to 32 V) restores flux [Inference: values depend on motor resistance and load. Confirm with measurement].

Excess boost causes high current, motor heating, and noise at low speed, and can trigger overcurrent trips.

#### Slip Compensation

A loaded motor runs below synchronous speed. Slip compensation raises the output frequency in proportion to load to reduce speed droop:

$$f_{comp} = f_{ref} + s_{rated}\,f_{rated}\,\frac{I_{torque}}{I_{rated,torque}}$$

where $I_{torque}$ is an estimate of the torque-producing current. This expression is a simplified illustration and not the exact algorithm of any particular drive. Excessive compensation causes oscillation at light load. In multi-motor operation, slip compensation is usually disabled because the drive cannot distinguish individual motor loads.

#### Scalar Control Variants

| Variant | Description | Notes |
| --- | --- | --- |
| Open-loop V/Hz | Voltage from profile, no current feedback in the voltage path | Simplest, most robust |
| V/Hz with IR compensation and slip compensation | Adds current-based corrections | Improves low-speed torque and speed accuracy |
| V/Hz with speed feedback (closed-loop scalar) | Tachometer or encoder trims the frequency | Improves speed accuracy, still no torque loop |
| Constant-current (current-fed) scalar | Regulates stator current magnitude and slip frequency | Less common in modern general-purpose drives |
| Energy-optimising V/Hz | Reduces voltage at light load to minimise losses | Slower response to sudden load steps |

#### Current Limit and Stall Prevention

Because scalar control has no torque loop, large accelerating or load disturbances can push current above limits. Most scalar drives add a **current limit controller** that reduces frequency or extends the ramp when current exceeds a threshold, and a **stall prevention** function that holds or reduces frequency during overload. This avoids overcurrent trips but makes ramp times load-dependent.

#### Scalar Control Characteristics

| Characteristic | Typical behaviour [vendor-specific] |
| --- | --- |
| Speed range | About 10:1 to 20:1 |
| Speed regulation (no compensation) | Slip-limited, about 1% to 3% of base speed |
| Speed regulation (with slip compensation) | Typically around 0.5% to 1% |
| Low-speed torque | Moderate, depends on boost. Often limited below about 3 to 5 Hz |
| Torque response | Slow, tens to hundreds of milliseconds, because there is no direct torque loop |
| Motor data dependence | Low (nameplate data is generally sufficient) |
| Multi-motor operation | Supported |
| Stability issues | Possible resonance (hunting) at light load and certain frequencies |

#### Hunting and Instability in Scalar Control

At light load and moderate frequency, the combination of the motor's electromagnetic dynamics and the drive's control can produce sustained current and speed oscillation, usually in the 5 to 30 Hz range depending on motor size [Inference: frequency range is motor-dependent]. Common remedies:

- Reduce or disable automatic boost and slip compensation.
- Enable a stability or damping function (name varies by manufacturer).
- Adjust the carrier frequency or dead-time compensation.
- Add a skip frequency if a mechanical resonance is involved.
- Verify motor data and V/Hz profile.

---

### Vector Control

#### Concept

Vector control treats the three-phase stator current as a rotating space vector and resolves it into two orthogonal components in a reference frame that rotates with the rotor flux:

- **$i_d$ (flux-producing component):** aligned with the rotor flux. It sets the magnitude of rotor flux.
- **$i_q$ (torque-producing component):** perpendicular to the rotor flux. It sets the torque.

In this frame, a separately excited DC motor analogy holds: $i_d$ plays the role of field current and $i_q$ plays the role of armature current. The controller can change torque quickly by changing $i_q$ without disturbing flux.

#### Reference Frames and Transformations

**Clarke transformation (three-phase to stationary two-axis):**

$$\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix} =
\frac{2}{3}
\begin{bmatrix}
1 & -\tfrac{1}{2} & -\tfrac{1}{2} \\
0 & \tfrac{\sqrt{3}}{2} & -\tfrac{\sqrt{3}}{2}
\end{bmatrix}
\begin{bmatrix} i_a \\ i_b \\ i_c \end{bmatrix}$$

This is the amplitude-invariant form. Power-invariant forms use a factor of $\sqrt{2/3}$ instead of $2/3$.

**Park transformation (stationary to rotating):**

$$\begin{bmatrix} i_d \\ i_q \end{bmatrix} =
\begin{bmatrix}
\cos\theta & \sin\theta \\
-\sin\theta & \cos\theta
\end{bmatrix}
\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix}$$

where $\theta$ is the angle of the rotating frame (the rotor flux angle in field-oriented control).

The inverse transformations convert the controller's $v_d$ and $v_q$ commands back to the three-phase voltage commands for the PWM modulator.

#### Torque and Flux Equations (Rotor-Flux-Oriented Frame)

With the $d$-axis aligned to the rotor flux $\psi_r$, the rotor flux dynamics and torque are:

$$\tau_r \frac{d\psi_r}{dt} + \psi_r = L_m\,i_d$$



$$T_e = \frac{3}{2}\,\frac{P}{2}\,\frac{L_m}{L_r}\,\psi_r\,i_q$$

where $\tau_r = L_r/R_r$ is the rotor time constant, $L_m$ is the magnetising inductance, $L_r$ is the rotor inductance, and $P$ is the number of poles. In steady state, $\psi_r = L_m\,i_d$, so torque is proportional to $i_d\,i_q$. The slip (rotor electrical) frequency required to maintain orientation is:

$$\omega_{sl} = \frac{L_m}{\tau_r\,\psi_r}\,i_q = \frac{1}{\tau_r}\frac{i_q}{i_d}$$

This slip relationship is the core of **indirect** field orientation. The rotor time constant $\tau_r$ is therefore one of the most important parameters in the motor model, and it changes with rotor temperature.

**Example**

Take a motor with $\tau_r = 0.15$ s, a magnetising current $i_d = 30$ A, and a torque current $i_q = 60$ A.

- Slip frequency: $\omega_{sl} = (1/0.15)(60/30) = 13.3$ rad/s, or $13.3/(2\pi) \approx 2.1$ Hz.
- If $\tau_r$ is mis-set by 20% (for example the rotor has warmed and $R_r$ has risen, so the true $\tau_r$ is lower), the slip frequency computed by the controller is wrong by about the same percentage, so the flux angle drifts from true alignment. Orientation error reduces torque per ampere and can produce a flux and torque error.

[Inference: the numeric values are illustrative. Real parameters depend on the motor.]

#### Orientation Methods

| Method | How the flux angle is obtained | Characteristics |
| --- | --- | --- |
| **Direct field orientation (DFO)** | Flux is measured (Hall sensors) or estimated from voltage and current (voltage model) | Less dependent on rotor parameters but sensitive to stator resistance at low speed. Hall sensors are rarely used in standard drives. |
| **Indirect field orientation (IFO)** | Flux angle = integral of (rotor electrical speed + slip frequency). Slip is computed from $i_q/i_d$ and $\tau_r$. | Needs speed feedback (encoder) or a speed estimate. Works down to zero speed with encoder. Sensitive to $\tau_r$. Most widely used in closed-loop drives. |
| **Sensorless (observer-based)** | Speed and flux are estimated by an observer from currents and voltages (for example a model reference adaptive system or an extended Luenberger or Kalman observer) | No encoder. Accuracy declines near zero speed because the back-EMF is small. |

#### Control Structure

```mermaid
flowchart LR
    SR["Speed reference"] --> SUM1(("+/-"))
    SF["Speed feedback or estimate"] --> SUM1
    SUM1 --> SPI["Speed PI controller"]
    SPI --> TL["Torque limit"]
    TL --> IQR["i_q reference"]
    FR["Flux reference"] --> IDR["i_d reference"]
    IQR --> CPI["Current PI controllers (d and q)"]
    IDR --> CPI
    CPI --> IPARK["Inverse Park"]
    IPARK --> SVPWM["SVPWM modulator"]
    SVPWM --> INV["Inverter"]
    INV --> M["Motor"]
    M -. "Phase currents" .-> CLARKE["Clarke"]
    CLARKE --> PARK["Park"]
    PARK -. "i_d, i_q" .-> CPI
    OBS["Flux angle and speed observer or encoder"] --> PARK
    OBS --> IPARK
    M -. "Encoder or voltages and currents" .-> OBS
```

The structure is a cascade:

1. **Outer speed loop** (PI) produces the torque-current reference $i_q^*$.
2. **Flux reference** produces the magnetising-current reference $i_d^*$ (often constant below base speed and reduced above it).
3. **Inner current loops** (two PI controllers, one for each axis) generate $v_d$ and $v_q$ commands, usually with decoupling terms.
4. **Inverse Park and PWM** convert the voltage commands into inverter switching.
5. **Flux and speed estimation** (observer or encoder) supplies the rotation angle for the transformations.

Each inner loop is typically much faster than the outer loop (current loop bandwidth in the hundreds of hertz to a few kilohertz, speed loop in the tens of hertz) [typical orders of magnitude, drive-dependent].

#### Field Weakening in Vector Control

Above base speed, the available voltage limits flux. The controller reduces $i_d^*$ roughly in proportion to $1/\text{speed}$, so flux falls as $1/\omega$ while torque capability falls, and power remains approximately constant. The torque current $i_q^*$ is limited by both the current limit and the voltage limit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="sans-serif" font-size="11">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Torque and Power Capability versus Speed (svg_diagram)</text>
<g stroke="currentColor" stroke-opacity="0.2" stroke-width="1">
<line x1="70" y1="100" x2="620" y2="100" />
<line x1="70" y1="200" x2="620" y2="200" />
<line x1="253.3" y1="60" x2="253.3" y2="300" />
<line x1="620" y1="60" x2="620" y2="300" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="70" y1="300" x2="620" y2="300" />
<line x1="70" y1="300" x2="70" y2="60" />
</g>
<line x1="436.7" y1="60" x2="436.7" y2="300" stroke="currentColor" stroke-opacity="0.6" stroke-dasharray="6,4" />
<polyline fill="none" stroke="#1565c0" stroke-width="2.5" points="70,100 436.7,100 473.4,118.2 528.3,140 620,166.7" />
<polyline fill="none" stroke="#2e7d32" stroke-width="2.5" points="70,300 436.7,100 620,100" />
<g fill="currentColor" text-anchor="middle">
<text x="70" y="318">0</text>
<text x="253.3" y="318">50</text>
<text x="436.7" y="318">100 (base)</text>
<text x="620" y="318">150</text>
<text x="345" y="345">Motor speed (% of base speed)</text>
</g>
<g fill="currentColor" text-anchor="end">
<text x="62" y="304">0</text>
<text x="62" y="204">50%</text>
<text x="62" y="104">100%</text>
</g>
<text x="16" y="180" text-anchor="middle" fill="currentColor" transform="rotate(-90 16 180)">Torque or power (% of rated)</text>
<text x="100" y="85" fill="currentColor">Constant torque (full flux)</text>
<text x="445" y="85" fill="currentColor">Constant power (field weakening)</text>
<line x1="100" y1="240" x2="130" y2="240" stroke="#1565c0" stroke-width="2.5" />
<text x="136" y="244" fill="currentColor">Available torque</text>
<line x1="100" y1="262" x2="130" y2="262" stroke="#2e7d32" stroke-width="2.5" />
<text x="136" y="266" fill="currentColor">Available power</text>
</svg>

Both scalar and vector control share this overall envelope. Vector control uses the available torque more fully and holds it more precisely. In scalar control, torque in the field-weakening region is governed by the motor's breakdown torque, which falls roughly as $1/f^2$, so the margin shrinks quickly [Inference: confirm with the motor manufacturer].

---

### Sensorless Vector Control

Sensorless vector control uses no shaft sensor. A model of the motor, driven by measured phase currents and the known inverter output voltages (from the DC bus voltage and the PWM pattern), estimates rotor flux angle and speed.

#### Estimation Approaches

| Approach | Principle | Strength | Weakness |
| --- | --- | --- | --- |
| Voltage-model flux estimator | Integrates back-EMF: $\psi_s = \int (v_s - R_s i_s)\,dt$ | Simple | Sensitive to $R_s$ error and integrator drift at low speed |
| Current-model flux estimator | Uses rotor dynamics with measured current and speed | Accurate at low speed | Needs speed information and $\tau_r$ |
| Model reference adaptive system (MRAS) | Two models (voltage and current) with an adaptation law for speed | Good performance mid to high speed | Needs parameter accuracy |
| Luenberger or Kalman observer | State observer for flux and speed | Robust to noise | Higher computation and tuning effort |
| High-frequency signal injection | Injects a small high-frequency voltage and detects saliency | Operates near zero speed on salient machines | Poorly suited to standard cage induction motors without saliency [Inference: depends on motor design] |

#### Practical Behaviour

- The back-EMF is proportional to speed, so at very low speed the signal-to-noise ratio falls and estimation errors increase.
- Many drives reach full rated torque down to roughly 1 to 3 Hz, and some can hold torque at zero speed for limited conditions [vendor-specific]. For sustained, precise zero-speed torque (for example a hoist), use closed-loop vector with an encoder.
- Parameter accuracy is critical. Stator resistance error is the dominant cause of low-speed estimation error, and rotor resistance error (through $\tau_r$) is the dominant cause of orientation drift.
- Some drives track stator resistance online to compensate for temperature. This is vendor-specific.
- Speed estimates carry noise, which limits speed-loop bandwidth compared with encoder feedback.

---

### Closed-Loop Vector Control (With Feedback)

Closed-loop vector control adds an encoder or resolver. The measured rotor speed and angle feed an indirect field-oriented controller.

| Feedback device | Characteristics |
| --- | --- |
| Incremental encoder (TTL, HTL) | Common, relatively low cost, resolution from hundreds to thousands of pulses per revolution, may need index and direction detection |
| Sin/cos encoder | High interpolated resolution, good for low-speed smoothness |
| Absolute encoder (serial) | Position retained at power-up |
| Resolver | Robust in harsh environments |
| Tachogenerator | Analog speed only, now rare |

**Benefits**

- Full rated torque at zero speed (limited by motor thermal capability at standstill).
- Fast speed response and precise regulation (typically under 0.1% [vendor-specific]).
- Direct speed measurement removes the speed-estimation error.

**Encoder-related parameters and checks**

| Parameter or check | Notes |
| --- | --- |
| Pulses per revolution | Must match the encoder exactly. A wrong value gives wrong speed scaling. |
| Direction of count | A reversed encoder can cause runaway or an immediate fault. |
| Encoder fault detection | Loss of signal, short circuit, or channel imbalance should trip the drive. |
| Cable | Shielded, twisted pair, separated from power cabling. Ground the shield per the manufacturer's recommendation. |
| Mounting and coupling | Backlash or coupling flex produces speed noise and limits loop gain. |
| Feedback loss action | Fall back to sensorless operation or trip. This is a vendor option. |

---

### Direct Torque Control (Related Approach)

Direct torque control (DTC) does not use a current-loop PWM modulator. A hysteresis (or predictive) controller compares estimated stator flux and torque with their references and selects an inverter switching state directly from a lookup table, based on the stator flux sector.

| Aspect | FOC (vector control) | DTC |
| --- | --- | --- |
| Inner loop | Current PI controllers with PWM modulator | Torque and flux hysteresis comparators with switching table |
| Switching frequency | Fixed (carrier frequency) | Variable (unless modified) |
| Torque response | Fast | Very fast |
| Torque and current ripple | Low and well-controlled | Can be higher, depending on implementation |
| Dependence on rotor parameters | High | Lower (depends mainly on stator resistance) |
| Acoustic noise | Concentrated at the carrier frequency | More spread-spectrum |

Commercial implementations differ, and many "DTC" drives include modulators to fix the switching frequency. [Inference: details are manufacturer-specific.]

---

### Tuning and Parameter Identification

#### Motor Parameters Used by Vector Control

| Parameter | Symbol | Effect if wrong |
| --- | --- | --- |
| Stator resistance | $R_s$ | Poor low-speed flux and torque in sensorless mode. Compensation error at low frequency. |
| Rotor resistance (or rotor time constant) | $R_r$ ($\tau_r$) | Orientation drift, torque error, flux error. |
| Leakage inductance | $L_{\sigma}$ | Current loop tuning mismatch, torque ripple. |
| Magnetising inductance | $L_m$ | Flux level error, saturation behaviour. |
| Saturation curve | $L_m(i_d)$ | Torque error near rated flux and in field weakening. |
| Rated slip, speed, current, voltage, frequency, poles | Nameplate | Basis for all of the above. |

#### Autotune (Identification)

| Test | Motor condition | What it measures |
| --- | --- | --- |
| Stationary autotune | Shaft can remain coupled | $R_s$, $L_\sigma$, approximate $L_m$ |
| Rotating autotune | Normally uncoupled from the load | $R_s$, $L_\sigma$, $L_m$, magnetising saturation curve, and sometimes $\tau_r$ |
| Encoder test | Motor rotates | Encoder direction, pulse count, signal integrity |

Autotune procedure (generic):

1. Enter the nameplate data completely and correctly, matching the actual star or delta connection.
2. Select the control mode that will be used in operation.
3. Make sure the motor is at ambient temperature, since $R_s$ and $R_r$ depend on temperature.
4. For rotating tests, uncouple the load and confirm that rotation is safe.
5. Run the autotune, keeping any required enable signals active.
6. Check for an autotune fault and verify that identified values are plausible (for example $R_s$ is in the expected range for the motor size).
7. Store and record the values.

Autotune results are poor when motor data is wrong, the drive is much larger or smaller than the motor, an output contactor is open, a sine filter or very long cable is installed, or the motor is still rotating. [Inference: causes depend on the drive model.]

#### Current Loop Tuning

The current loop controls a first-order electrical plant, approximately $G(s) = 1/(L_\sigma s + R_s)$. A PI controller tuned by pole-zero cancellation sets:

$$K_{p,i} = \alpha_c\,L_\sigma, \qquad K_{i,i} = \alpha_c\,R_s$$

where $\alpha_c$ is the desired current-loop bandwidth in rad/s. With a PWM and computation delay, the practical bandwidth is limited to a fraction of the carrier frequency (commonly about one-tenth to one-twentieth of the switching frequency) [rule of thumb]. Drives normally set these gains automatically from the autotune results, and users rarely adjust them.

**Example**

A motor has $L_\sigma = 4$ mH and $R_s = 0.1\ \Omega$. For a current-loop bandwidth of 1000 rad/s (about 160 Hz):

- $K_p = 1000 \times 0.004 = 4$ V/A.
- $K_i = 1000 \times 0.1 = 100$ V/(A·s).

#### Speed Loop Tuning

The speed loop is a PI controller acting on the mechanical plant $G(s) = K_t/(J s)$, where $K_t$ is the torque constant (torque per unit $i_q$) and $J$ is the total inertia. For a speed-loop bandwidth $\omega_{bw}$:

$$K_p = \frac{\omega_{bw}\,J}{K_t}, \qquad T_i \approx \frac{4}{\omega_{bw}}$$

The integral time is chosen several times longer than the inverse of the bandwidth to maintain phase margin. [Inference: the factor of about 4 is a common starting rule, not a universal constant.]

| Symptom | Likely cause | Adjustment |
| --- | --- | --- |
| Slow response, large speed dip on load step | Gain too low | Increase proportional gain |
| Oscillation, audible noise | Gain too high, feedback noise, or backlash | Reduce proportional gain, filter feedback, check coupling |
| Overshoot after step | Integral action too strong | Increase integral time |
| Steady-state error persists | Integral action too weak or limited | Reduce integral time, check limits |

Higher load inertia lowers the achievable bandwidth for a given gain, so enter or auto-measure total inertia where the drive supports inertia compensation (acceleration feed-forward).

#### Limit and Flux Settings

| Parameter | Guidance |
| --- | --- |
| Torque limit (motoring and regenerating) | Set below the mechanical limits and within the drive current rating. |
| Flux reference | Keep at default unless advised. A reduction at light load saves energy but slows torque response. |
| Field-weakening start speed | Usually base speed, set from motor data. |
| Pre-magnetisation time | Builds flux before the ramp starts. Improves breakaway torque. |
| Speed filter time | Smooths noisy speed feedback or estimates. |

---

### Comparison of Control Methods

| Criterion | Scalar V/Hz | Sensorless vector | Closed-loop vector |
| --- | --- | --- | --- |
| Speed feedback | None | None (estimated) | Encoder or resolver |
| Typical speed range [vendor-specific] | About 10:1 to 20:1 | About 50:1 to 200:1 | 1000:1 or more |
| Speed regulation | 1% to 3% (less with slip compensation) | About 0.5% or better | Under 0.1% |
| Low-speed torque | Moderate | Good down to a few hertz | Full torque to zero speed |
| Torque response | Slow | Fast | Fastest |
| Torque control mode | Not available | Possible | Accurate |
| Dependence on motor data | Low | High | High |
| Multi-motor on one drive | Yes | Generally no | No |
| Setup effort | Low | Medium (autotune) | Highest (autotune, encoder) |
| Cost | Lowest | Medium | Highest |
| Robustness to motor mismatch | High | Medium | Medium |
| Typical applications | Fans, pumps, general conveyors | Mixers, extruders, general machinery, conveyors with torque demands | Hoists, winders, machine tools, precise speed or torque |

#### Selection Flow

```mermaid
flowchart TD
    A["Select control method"] --> B{"Need torque control or high torque near zero speed?"}
    B -- "Yes, sustained zero-speed torque" --> C["Closed-loop vector with encoder"]
    B -- "Yes, from a few Hz up" --> D["Sensorless vector with accurate autotune"]
    B -- "No" --> E{"Several motors on one drive, or motor data unknown?"}
    E -- "Yes" --> F["Scalar V/Hz"]
    E -- "No" --> G{"Tight speed regulation or fast dynamics needed?"}
    G -- "Yes" --> D
    G -- "No" --> H{"Centrifugal fan or pump?"}
    H -- "Yes" --> I["Scalar V/Hz square-law, or vector with energy optimisation"]
    H -- "No" --> J["Scalar V/Hz with slip compensation"]
```

#### Application Guidance

| Application | Suggested method | Notes |
| --- | --- | --- |
| Centrifugal fan | Scalar (square-law or linear) | Add flying start if the fan windmills. Use skip frequencies. |
| Centrifugal pump | Scalar or PID-driven scalar | Match the minimum speed to head requirements. |
| Light conveyor | Scalar with slip compensation | Use an S-curve ramp to avoid product shifting. |
| Loaded conveyor, inclined conveyor | Sensorless vector | Good breakaway and low-speed torque. |
| Mixer or agitator | Sensorless vector | Torque limit to protect the shaft. |
| Extruder | Sensorless or closed-loop vector | Precise speed and torque for process consistency. |
| Hoist or crane | Closed-loop vector | Brake sequencing and certified safety functions required. |
| Winder or tension control | Closed-loop vector in torque or speed mode | Needs accurate torque. |
| Machine tool spindle | Closed-loop vector | Wide constant-power range. |
| Multiple motors on one drive | Scalar | Provide individual overload protection for each motor. |

---

### Thermal and Efficiency Considerations

- **Low-speed cooling:** a shaft-mounted fan loses airflow at low speed. Both scalar and vector control can run a motor at rated torque at low speed, but the motor may overheat. Use an inverter-duty motor, a separate constant-speed blower, or direct temperature sensing (PTC or Pt100). The drive's thermal model sees only current and cannot detect blocked ventilation or high ambient temperature.
- **Efficiency:** vector control with flux optimisation can reduce magnetising current at light load. Scalar control with square-law or energy-saving modes does the same for fans and pumps. The trade-off is slower torque response when the load steps up. [Inference: savings depend on motor and load.]
- **Current harmonics and noise:** a higher carrier frequency reduces current ripple and audible noise, but increases drive losses and derating.

---

### PLC and Drive Integration

The PLC normally supplies the run command and speed (or torque) reference, selects a parameter set or mode if supported, and reads status and diagnostics. The drive executes the ramps, current loops, and speed loop.

#### Signals Commonly Used

| Direction | Signal | Notes |
| --- | --- | --- |
| PLC to drive | Run, direction, reset, speed or torque reference | Through terminals or fieldbus control word |
| PLC to drive | Control mode or parameter set select | Only if the drive supports changing mode on the fly. Many drives require stop. |
| PLC to drive | Torque limit | Useful for protection or load sharing |
| Drive to PLC | Ready, running, fault, warning, at speed | Status word |
| Drive to PLC | Actual speed, output frequency, current, torque, flux, DC bus voltage | Process data |
| Drive to PLC | Fault code, estimator status (for example "speed estimate lost") | Diagnostics |

**Mode-switching cautions**

- Changing between scalar and vector control while the drive is running is generally not supported, and many drives require the drive to be stopped and the parameter to be unlocked.
- Motor data sets and drive data sets allow switching between predefined configurations (for example two motors, or a scalar set for jog and a vector set for run). Switching is usually permitted only at standstill.
- Do not write control-mode or motor parameters cyclically. Repeated writes can wear non-volatile memory in some products. [Verify with the manufacturer.]

#### Structured Text Function Block: Control Mode Supervision

The following IEC 61131-3 function block selects one of three control-mode requests (scalar, sensorless vector, closed-loop vector), enforces that a mode change is only issued at standstill with the drive stopped for a minimum time, checks that the drive status word confirms the requested mode, supervises encoder health for closed-loop mode, and falls back to a configured mode if the feedback is lost. It is a supervisory layer. The mechanism for writing the mode to the drive (acyclic parameter write or a parameter-set select bit) is vendor-specific and is not shown.

```iecst
FUNCTION_BLOCK FB_VfdModeSupervisor
VAR_INPUT
    i_iModeReq         : INT;             // Requested mode: 1 = Scalar, 2 = Sensorless vector, 3 = Closed-loop vector
    i_iModeActual      : INT;             // Mode reported by the drive (same coding), 0 = unknown
    i_xDriveRunning    : BOOL;            // Drive running status
    i_rActualHz        : REAL;            // Actual output frequency (Hz)
    i_xEncoderOK       : BOOL;            // Encoder health, TRUE = signal healthy
    i_xDriveFaultOK    : BOOL;            // TRUE = no drive fault
    i_xWriteDone       : BOOL;            // Handshake: the mode write completed
    i_xWriteError      : BOOL;            // Handshake: the mode write failed
    i_iFallbackMode    : INT := 2;        // Mode used if closed-loop feedback is lost (1 or 2)
    i_rStandstillHz    : REAL := 0.5;     // Frequency below which the drive is treated as stopped (Hz)
    i_tStandstillTime  : TIME := T#3S;    // Time at standstill before a change is allowed
    i_tConfirmTimeout  : TIME := T#5S;    // Time allowed for the drive to confirm the new mode
    i_tEncoderDebounce : TIME := T#200MS; // Encoder fault debounce time
END_VAR

VAR_OUTPUT
    o_iModeCmd         : INT;             // Mode to write to the drive
    o_xWriteTrigger    : BOOL;            // Pulse to start the mode write (vendor-specific routine)
    o_xChangeAllowed   : BOOL;            // TRUE when a mode change is permitted
    o_xModeConfirmed   : BOOL;            // Drive reports the commanded mode
    o_xFaultConfirm    : BOOL;            // Mode not confirmed in time (latched)
    o_xFaultWrite      : BOOL;            // Mode write failed (latched)
    o_xFaultInvalid    : BOOL;            // Invalid mode request (latched)
    o_xFeedbackLost    : BOOL;            // Closed-loop requested but the encoder is unhealthy
    o_xBusy            : BOOL;
END_VAR

VAR
    iEffReq            : INT;             // Effective request after validation and fallback
    iLastCmd           : INT := 0;        // Last mode that was commanded
    xPending           : BOOL;
    xTrig              : BOOL;
    fbWriteDone        : R_TRIG;
    tonStandstill      : TON;
    tonConfirm         : TON;
    tonEncoder         : TON;
END_VAR

// 1. Standstill detection
tonStandstill(IN := (NOT i_xDriveRunning) AND (i_rActualHz <= i_rStandstillHz),
              PT := i_tStandstillTime);
o_xChangeAllowed := tonStandstill.Q AND i_xDriveFaultOK;

// 2. Encoder supervision (only relevant when closed-loop is requested)
tonEncoder(IN := (i_iModeReq = 3) AND (NOT i_xEncoderOK), PT := i_tEncoderDebounce);
o_xFeedbackLost := tonEncoder.Q;

// 3. Request validation and fallback
IF (i_iModeReq < 1) OR (i_iModeReq > 3) THEN
    o_xFaultInvalid := TRUE;
    iEffReq := iLastCmd;                       // Hold the previous valid mode
ELSIF (i_iModeReq = 3) AND o_xFeedbackLost THEN
    iEffReq := i_iFallbackMode;                // Encoder lost, use the fallback mode
ELSE
    iEffReq := i_iModeReq;
END_IF;

// 4. Issue a mode change only at standstill and when no change is pending
xTrig := FALSE;
IF (iEffReq >= 1) AND (iEffReq <= 3) AND (iEffReq <> iLastCmd)
   AND o_xChangeAllowed AND (NOT xPending) AND (NOT o_xFaultWrite) AND (NOT o_xFaultConfirm) THEN
    o_iModeCmd := iEffReq;
    iLastCmd   := iEffReq;
    xPending   := TRUE;
    xTrig      := TRUE;
END_IF;
o_xWriteTrigger := xTrig;

// 5. Write handshake
fbWriteDone(CLK := i_xWriteDone);
IF i_xWriteError AND xPending THEN
    o_xFaultWrite := TRUE;
    xPending      := FALSE;
END_IF;

// 6. Confirmation supervision (the drive status must report the commanded mode)
o_xModeConfirmed := (i_iModeActual = o_iModeCmd) AND (o_iModeCmd <> 0);
tonConfirm(IN := xPending AND (NOT o_xModeConfirmed), PT := i_tConfirmTimeout);
IF xPending AND o_xModeConfirmed THEN
    xPending := FALSE;
END_IF;
IF tonConfirm.Q THEN
    o_xFaultConfirm := TRUE;
    xPending        := FALSE;
END_IF;

// 7. Fault reset: all faults are cleared when the request returns to a valid value
//    that equals the last command, or a valid new request arrives at standstill.
IF (o_xFaultInvalid OR o_xFaultWrite OR o_xFaultConfirm)
   AND (i_iModeReq >= 1) AND (i_iModeReq <= 3) AND o_xChangeAllowed AND fbWriteDone.Q = FALSE
   AND (NOT xPending) AND (NOT i_xWriteError) THEN
    IF i_iModeReq <> iLastCmd THEN
        o_xFaultWrite   := FALSE;
        o_xFaultConfirm := FALSE;
        o_xFaultInvalid := FALSE;
    END_IF;
END_IF;
IF o_xFaultInvalid AND (i_iModeReq >= 1) AND (i_iModeReq <= 3) THEN
    o_xFaultInvalid := FALSE;
END_IF;

o_xBusy := xPending;
END_FUNCTION_BLOCK
```

**Example**

Instantiation in a 100 ms periodic task, where the mode write routine is implemented elsewhere (for example an acyclic parameter write function block):

```iecst
VAR
    fbMode        : FB_VfdModeSupervisor;
    iHmiMode      : INT := 2;       // from HMI selector
    iDrvMode      : INT;            // mode read back from the drive
    xDrvRun       : BOOL;
    rDrvHz        : REAL;
    xEncOK        : BOOL;
    xDrvFaultOK   : BOOL;
    xParamWrDone  : BOOL;           // from the acyclic write function block
    xParamWrErr   : BOOL;
    xDoWrite      : BOOL;           // triggers the acyclic write function block
    iModeToWrite  : INT;
END_VAR

fbMode(
    i_iModeReq      := iHmiMode,
    i_iModeActual   := iDrvMode,
    i_xDriveRunning := xDrvRun,
    i_rActualHz     := rDrvHz,
    i_xEncoderOK    := xEncOK,
    i_xDriveFaultOK := xDrvFaultOK,
    i_xWriteDone    := xParamWrDone,
    i_xWriteError   := xParamWrErr,
    i_iFallbackMode := 2
);

xDoWrite     := fbMode.o_xWriteTrigger;
iModeToWrite := fbMode.o_iModeCmd;
```

**Design notes**

- The block does not write the parameter itself. The trigger pulse starts the platform-specific write routine, and that routine returns the done or error handshake.
- Mode coding (1, 2, 3) is an arbitrary convention for this block. Map it to the drive's actual parameter values in the write routine and in the read-back conversion.
- Many drives do not allow a mode change while the drive is enabled. The standstill and drive-stopped condition is a PLC-side guard only. The drive may still reject the write, and the failure appears as a write error or a confirmation timeout.
- If a fallback from closed-loop to sensorless vector occurs while running, the block defers the switch until standstill. The drive's own feedback-loss protection must handle the running condition, typically by tripping or by an automatic fallback. Configure that action in the drive.
- The fault-reset logic is deliberately conservative. Adapt it to the plant's alarm philosophy, and add an explicit operator reset input if the application requires it.
- The block is a supervisory aid and does not replace the drive's protections or hardwired safety functions.

#### Data to Expose on HMI/SCADA

- Active control mode and requested mode, mode-change fault status.
- Speed reference, estimated or measured speed, speed error.
- Torque (percent of rated), flux, motor current, output frequency, DC bus voltage.
- Encoder status and feedback-lost indication (closed-loop mode).
- Autotune status and date, and the stored motor parameter record.

---

### Commissioning Workflow

1. **Inspect the installation:** supply, earthing, motor cable shield terminations, terminal torque, and safety circuit (STO wiring, emergency stop).
2. **Load a baseline:** reset to defaults or load the appropriate application macro. Record the firmware version.
3. **Enter motor nameplate data** and match the actual connection (star or delta).
4. **Select the control mode** that fits the application (see the selection flow).
5. **Wire and verify the encoder** (closed-loop only): pulse count, direction, signal quality, and fault detection.
6. **Run autotune** (stationary or rotating), then check and store the results.
7. **Check rotation direction** with a short, low-speed jog. Swap two motor leads or change the phase sequence parameter if reversed.
8. **Set limits and ramps:** minimum and maximum frequency, current limit, torque limit, and carrier frequency.
9. **Tune:** for scalar, adjust boost and slip compensation. For vector, verify the speed loop response with a small speed step and adjust the gains.
10. **Test under load:** measure current, torque, speed accuracy, DC bus voltage during deceleration, and temperatures.
11. **Test the low-speed and zero-speed behaviour** and the transition through any estimator limit (sensorless mode).
12. **Test failure modes:** encoder fault, loss of reference, loss of communications, emergency stop, STO, and restart after power loss.
13. **Record and back up** the parameter set and issue the parameter record. Re-verify after firmware updates or drive replacement.

Perform live testing only under the site's electrical safety procedures. After removing power, wait for the DC bus capacitors to discharge (time on the drive label) and confirm that voltage is absent before working inside the drive or on motor cables.

---

### Troubleshooting

| Symptom | Probable causes | Checks |
| --- | --- | --- |
| Motor hunts or oscillates at light load (scalar) | Boost too high, slip compensation too high, resonance | Reduce boost and slip compensation, enable damping, add skip frequency |
| Poor low-speed torque (scalar) | Boost too low, wrong V/Hz profile, current limit too low | Increase boost in small steps, use a linear profile, raise current limit, or move to vector control |
| Overcurrent at low speed (scalar) | Excess boost, saturation | Reduce boost, verify the V/Hz ratio and motor data |
| Speed droops under load (scalar) | No slip compensation | Enable and tune slip compensation, or use vector control |
| Poor torque or unstable operation (vector) | Wrong motor data, autotune not done, wrong star or delta voltage | Re-enter data, repeat autotune, verify connection |
| Torque error that grows as the motor warms (vector) | Rotor or stator resistance drift | Enable online resistance adaptation if available, repeat autotune when warm, update parameters |
| Unstable operation near zero speed (sensorless) | Estimator limit, wrong $R_s$ | Raise minimum speed, repeat the stator resistance identification, or use closed-loop vector |
| Motor runs away or faults immediately on start (closed-loop) | Encoder direction reversed, wrong pulse count, encoder fault | Check encoder wiring, direction, and pulses per revolution |
| Speed noise or oscillation (closed-loop) | Gain too high, coupling backlash, noisy encoder cable | Reduce speed-loop gain, filter feedback, check the coupling, improve shielding |
| Overshoot after speed step | Integral too strong, inertia entered incorrectly | Lengthen the integral time, correct the inertia setting |
| Overcurrent during acceleration | Ramp too short, torque limit too high for the mechanics, wrong motor data, jam | Lengthen the ramp, verify motor data, uncouple and test |
| Drive trips on feedback loss | Encoder fault, cable damage, interference | Check the cable and shielding, test with a scope or diagnostic, configure the fallback action |
| Mode change rejected | Drive running, parameter locked, insufficient access level | Stop the drive, unlock the parameter, check the access level |
| Mode confirmation timeout in the PLC | Drive did not accept the write, wrong coding, mode needs reboot | Check the write routine, mode mapping, and the drive manual |
| Speed reading differs from the reference | Scaling, slip not compensated (scalar), estimator error (sensorless) | Check scaling, enable compensation, verify motor data |

---

### Best Practices and Common Mistakes

**Key Points**

- Choose the simplest control method that meets the requirement. Scalar control is often the most robust and economical choice for fans, pumps, and general conveyors, and for multi-motor operation.
- Enter nameplate data accurately (including the actual star or delta connection) and run autotune before tuning any vector mode.
- Repeat or refine autotune if the motor data changes (rewind, replacement) or if torque accuracy drifts as the motor warms.
- Use closed-loop vector control when sustained zero-speed torque, precise torque, or high dynamic response is required. Sensorless vector does not provide reliable sustained torque at zero speed.
- For scalar control, add boost gradually, and use slip compensation with care at light load to avoid hunting.
- Remember that slow motor cooling at low speed is independent of control method. Use temperature sensing for critical motors.
- Verify encoder wiring, direction, and pulse count before the first closed-loop run, and select a deliberate action for feedback loss.
- Do not switch control modes while the drive is running unless the manufacturer explicitly supports it.
- Do not write control-mode or motor parameters cyclically to non-volatile memory.
- Keep PLC supervision timers longer than the drive's ramps and any automatic ramp extension.
- Keep emergency stop and safety functions hardwired through certified safety devices, and use STO or SS1 where required.
- Document and back up the complete parameter set, and verify it after firmware updates or drive replacement.

---

### Standards and Reference Documents

- IEC 61800-2: adjustable speed electrical power drive systems, general requirements and rating specifications for low-voltage AC drives.
- IEC 61800-3: EMC requirements and specific test methods.
- IEC 61800-5-1: safety requirements, electrical, thermal, and energy.
- IEC 61800-5-2: functional safety requirements (STO, SS1, SS2, SLS, and related functions).
- IEC 61800-7: generic interface and use of profiles for power drive systems.
- IEC 60034-25: guidance on AC motors specifically designed for converter supply.
- NEMA MG 1 Parts 30 and 31: motors on adjustable-frequency controls, and definite-purpose inverter-fed motors.
- NFPA 70 (NEC) Article 430, including the part on adjustable-speed drive systems.
- NFPA 79 and IEC 60204-1: electrical equipment of industrial machinery.
- ISO 13849-1 and IEC 62061: safety-related control system design.
- IEC 61131-3: PLC programming languages, referenced for the function block above.

Editions, local amendments, and the authority having jurisdiction determine binding requirements for a given installation.

---

**Conclusion**

Scalar and vector control represent two ends of the trade-off between simplicity and performance in AC drives. Scalar V/Hz control keeps flux roughly constant by matching voltage to frequency. It is simple, robust, tolerant of imperfect motor data, and suited to fans, pumps, conveyors, and multi-motor operation, but it offers slow torque response, limited low-speed performance, and speed droop that must be corrected with compensation. Vector control resolves the stator current into flux-producing and torque-producing components and regulates them independently, which delivers fast torque response, tight speed regulation, and rated torque at low speed. Sensorless vector control achieves much of this without a sensor, down to a few hertz, while closed-loop vector control with an encoder extends it to zero speed. The price of vector control is a dependence on accurate motor parameters, an autotune procedure, and (for closed-loop) feedback hardware. Selection should follow the speed range, torque demand, accuracy, and motor configuration of the application, and a PLC supervises mode selection, references, and diagnostics while the drive's internal protections and the hardwired safety functions remain primary.

**Related Topics**

- Variable Frequency Drive Principles
- VFD Parameters, Ramps, and Control Modes
- Field-Oriented Control Mathematics and Space Vector PWM
- Motor Parameter Identification and Autotuning
- Encoder and Resolver Feedback Systems
- Direct Torque Control and Model Predictive Control
- Braking Resistors, Regenerative Drives, and Common DC Bus Systems
- Servo Drives and Motion Control
- Fieldbus Drive Profiles (PROFIdrive, CiA 402, EtherNet/IP Drive Profile)
- Safe Torque Off and Safety Functions for Drives
- VFD Energy Efficiency and Fan/Pump System Optimisation