## Sensorless Motor Control


### Overview and Role in CPS and Industry 4.0

**Sensorless motor control** is the family of techniques that regulate the torque, speed, or position of an electric machine **without a mechanical position or speed sensor** (encoder, resolver, tachometer) on the shaft. The rotor angle, speed, and sometimes flux are **estimated** in software from quantities the drive already measures or knows: phase currents, DC-link voltage, and the applied (commanded or reconstructed) stator voltages.

The motivations in Cyber-Physical Systems (CPS) and Industry 4.0 are practical:

- **Lower cost and fewer parts** (no encoder, cable, connector, or mounting).
- **Higher reliability and environmental robustness** (heat, vibration, oil, dust, and moisture are common failure causes for shaft sensors and their cabling).
- **Smaller and lighter machines**, which matters for compressors, pumps, fans, drones, power tools, and integrated motor-drives.
- **Simpler installation and commissioning** for large populations of drives.
- **Redundancy and diagnostics**: an estimator can act as a plausibility check on a physical sensor, or as a fall-back when the sensor fails (fault-tolerant control).

The trade-off is that sensorless methods depend on **motor parameters**, on a **signal that may vanish at low speed**, and on **estimator dynamics**. Sensorless drives are dominant in fans, pumps, compressors, HVAC, appliances, and general-purpose variable frequency drives. They are less common in high-precision positioning axes, where an encoder is still standard.

**Key Points**

- Every sensorless method exploits a physical effect that carries rotor-position information: **back-EMF** (proportional to speed), **magnetic saliency** (a geometric or saturation-induced inductance variation), or **rotor slot harmonics / flux dynamics** (induction machines).
- Back-EMF-based methods work at medium and high speed. Saliency-based methods (signal injection) work at zero and low speed. Practical drives **combine both** and blend them across the speed range.
- Position information at standstill for a non-salient (surface-mounted) PMSM is generally not observable from the fundamental excitation, so special techniques or a limited capability apply.
- Safety functions that require verified speed or position (for example, Safely Limited Speed) normally need certified sensing. An unqualified estimator generally does not qualify [Inference: depends on the certification of the specific product].

```mermaid
flowchart LR
    REF["Speed / torque reference"] --> SC["Speed controller"]
    SC --> CC["Current controllers (d-q)"]
    CC --> IPK["Inverse Park + SVPWM"]
    IPK --> INV["Inverter"]
    INV --> MOT["Motor (no shaft sensor)"]
    MOT --> ISENS["Phase current sensing"]
    INV -.-> VREC["Voltage: commanded or reconstructed"]
    ISENS --> EST["Position / speed estimator"]
    VREC --> EST
    VDC["DC-link voltage"] --> EST
    EST -->|"theta_hat, omega_hat"| PARK["Park / inverse Park"]
    EST -->|"omega_hat"| SC
    ISENS --> PARK
    PARK --> CC
```

### Observability: What Can and Cannot Be Estimated

An estimator can only recover a quantity if it is **observable** from the available measurements.

| Machine and condition | Observable signal | Consequence |
| --- | --- | --- |
| PMSM at medium/high speed | Back-EMF $e = \omega_e \psi_{PM}$ | Angle and speed observable from voltage and current |
| PMSM at very low speed or standstill | Back-EMF near zero | Fundamental-model methods lose observability |
| Interior PMSM / SynRM (salient, $L_d \ne L_q$) | Position-dependent inductance | Observable at zero speed through high-frequency injection or PWM-based excitation |
| Surface PMSM (nearly non-salient) | Only weak saturation saliency | Standstill sensing is difficult and relies on magnetic saturation effects, which are small and load-dependent |
| Induction motor at high/medium speed | Rotor flux dynamics | Speed observable from fundamental model |
| Induction motor at zero **stator frequency** under load | Fundamental model is unobservable in the regenerating region | Requires saliency (slot harmonics) or special injection. Some conditions are fundamentally unobservable |

For the induction motor, the well-known **unobservable region** occurs at very low stator frequency, especially in regenerating operation, where the speed estimate can become unstable. This is a property of the machine model, not of a particular observer. Careful design keeps the drive out of that region or applies signal injection.

### Machine Models Used for Estimation

#### PMSM in the Stationary Frame

For a PMSM in the $\alpha\beta$ frame, with a non-salient surface-mounted machine ($L_d = L_q = L$):

$$v_\alpha = R\,i_\alpha + L\frac{di_\alpha}{dt} + e_\alpha, \qquad v_\beta = R\,i_\beta + L\frac{di_\beta}{dt} + e_\beta$$



$$e_\alpha = -\omega_e\,\psi_{PM}\sin\theta_e, \qquad e_\beta = \omega_e\,\psi_{PM}\cos\theta_e$$

The back-EMF vector carries the angle: $\theta_e = \mathrm{atan2}(-e_\alpha,\ e_\beta)$, and its magnitude gives the speed: $|e| = \omega_e\psi_{PM}$.

#### Salient PMSM: The Extended EMF

For an interior PMSM ($L_d \ne L_q$), the stationary-frame equations contain a position-dependent inductance matrix. A widely used reformulation (the **extended EMF** model) collects all the position-dependent terms into one vector so that the same angle-extraction structure applies:

$$\begin{bmatrix} v_\alpha \\ v_\beta \end{bmatrix} = \begin{bmatrix} R + \tfrac{d}{dt}L_d & 0 \\ 0 & R + \tfrac{d}{dt}L_d \end{bmatrix}\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix} + \begin{bmatrix} e^{ex}_\alpha \\ e^{ex}_\beta \end{bmatrix}$$



$$\begin{bmatrix} e^{ex}_\alpha \\ e^{ex}_\beta \end{bmatrix} = \left[(L_d - L_q)\left(\omega_e i_d - \frac{di_q}{dt}\right) + \omega_e\psi_{PM}\right]\begin{bmatrix} -\sin\theta_e \\ \cos\theta_e \end{bmatrix}$$

The extended EMF has the same direction as the ordinary back-EMF (aligned with the $q$ axis), so $\theta_e$ is recovered by the same arctangent or PLL structure [Inference: the derivative term $di_q/dt$ is often neglected in steady state, but it matters during torque transients].

#### Induction Motor in the Stationary Frame

With stator current $\vec{i}_s$ and rotor flux $\vec{\psi}_r$ as states, and $\sigma = 1 - L_m^2/(L_sL_r)$, $\tau_r = L_r/R_r$:

$$\frac{d\vec{\psi}_r}{dt} = -\frac{1}{\tau_r}\vec{\psi}_r + \frac{L_m}{\tau_r}\vec{i}_s + j\,\omega_r\,\vec{\psi}_r$$



$$\sigma L_s\frac{d\vec{i}_s}{dt} = \vec{v}_s - \left(R_s + \frac{L_m^2}{L_r\tau_r}\right)\vec{i}_s + \frac{L_m}{L_r}\left(\frac{1}{\tau_r} - j\omega_r\right)\vec{\psi}_r$$

The rotor electrical speed $\omega_r$ appears as a parameter that multiplies the rotor flux, which is why it can be estimated from the mismatch between two models.

### Classification of Sensorless Techniques

```mermaid
flowchart TD
    SL["Sensorless techniques"] --> FM["Fundamental-excitation (model-based)"]
    SL --> SI["Saliency-based (signal injection)"]
    SL --> ST["Startup and hand-over strategies"]
    FM --> BEMF["Back-EMF / flux estimation"]
    FM --> OBS["State observers"]
    FM --> ADP["Adaptive systems"]
    BEMF --> ZC["Zero-crossing detection (trapezoidal BLDC)"]
    BEMF --> ATAN["Arctangent / PLL on estimated EMF"]
    OBS --> LUE["Luenberger"]
    OBS --> SMO["Sliding-mode (SMO)"]
    OBS --> EKF["Extended Kalman filter"]
    OBS --> ACT["Active flux / extended EMF"]
    ADP --> MRAS["MRAS (induction motor)"]
    SI --> RHF["Rotating HF voltage injection"]
    SI --> PHF["Pulsating HF injection (d-axis)"]
    SI --> PWM["PWM-based / INFORM / test-vector methods"]
    ST --> ALIGN["DC alignment"]
    ST --> IF["I-f open-loop startup"]
    ST --> PD["Pulse-based initial position detection"]
```

| Class | Signal exploited | Speed range | Needs saliency | Parameter sensitivity | Typical machines |
| --- | --- | --- | --- | --- | --- |
| Back-EMF zero crossing | Phase EMF crossing of the neutral or virtual neutral | Medium to high | No | Low | Trapezoidal BLDC |
| Back-EMF observers (SMO, Luenberger, extended EMF, active flux) | Estimated EMF vector | Medium to high (usually above a few percent of rated speed) | No | Medium ($R$, $L$) | PMSM, SynRM |
| EKF | Stochastic state estimation | Medium to high | No | Medium | PMSM, IM |
| MRAS, adaptive observer | Model mismatch | Medium to high | No | High at low speed ($R_s$) | Induction motor |
| HF injection (rotating/pulsating) | Inductance saliency | Zero to low | **Yes** | Low | IPMSM, SynRM |
| PWM-based / test-vector | Transient current response to voltage pulses | Zero to low | Yes | Low | IPMSM |
| Open-loop I-f | None (forced rotation) | Startup only | No | Very low | All |

### Back-EMF Sensing for Trapezoidal BLDC Motors

For a three-phase trapezoidal brushless DC (BLDC) motor with six-step commutation, at each 60° electrical interval one phase is **floating** (not driven). Its terminal voltage reflects that phase's back-EMF, and the moment the back-EMF crosses zero indicates the rotor position relative to the stator.

- The **zero-crossing (ZC)** occurs 30° electrical before the next commutation instant. The controller measures the ZC time $t_{ZC}$, waits **30° electrical** (estimated from the time between the previous two ZCs), and commutates.
- The delay is $\Delta t \approx (T_{60}/2)$, where $T_{60}$ is the measured duration of the last 60° interval. This keeps the phase relationship as speed changes, provided acceleration is not extreme.

The floating-phase voltage referenced to the motor neutral is $e_x$. Because the neutral is normally not accessible, a **virtual neutral** ($V_{dc}/2$ when the phase is driven high or low in a way that keeps the reference valid, or a resistor network) is used. The comparison is made in one of two ways:

| Method | Principle | Advantages | Limitations |
| --- | --- | --- | --- |
| Sensing during PWM OFF time | Sample the floating phase when the low-side switch is on (PWM-off in the common scheme) | Reference is ground, no dividers needed at low voltage | Blanking after commutation, works only when the duty is high enough |
| Sensing during PWM ON time | Sample at the middle of the ON pulse | Signal is higher, lower speed capability | Requires a voltage divider referenced to $V_{dc}/2$, noise from switching |

**Key considerations.**

- After each commutation, there is a **demagnetization interval** where the floating phase current freewheels through a diode, and the phase voltage is clamped. The ZC detector must be **blanked** through this interval, which depends on current and inductance.
- The measured signal amplitude scales with speed, so a minimum speed (often around 5 to 10% of rated, machine-dependent) is needed for reliable detection [Inference].
- Because the algorithm relies on a mean value of a switched waveform, filtering or synchronized ADC sampling with the PWM is used, and any filter delay must be compensated as a **phase delay** that increases with speed.

### Back-EMF and Flux Estimation for Sinusoidal PMSM

#### Direct Arctangent Method

Reconstruct the back-EMF vector from the measured currents and the applied voltage, using known $R$ and $L$:

$$\hat{e}_\alpha = v_\alpha - R\,i_\alpha - L\frac{di_\alpha}{dt}, \qquad \hat{e}_\beta = v_\beta - R\,i_\beta - L\frac{di_\beta}{dt}$$



$$\hat\theta_e = \mathrm{atan2}\!\left(-\hat{e}_\alpha,\ \hat{e}_\beta\right)$$

The current derivative amplifies noise, so this direct method is rarely used without filtering. It also introduces a **phase lag** from the filter, which must be compensated.

#### Luenberger (Full-Order) Observer

A state observer for the current, using the back-EMF as an unknown disturbance:

$$\frac{d\hat{\vec{i}}}{dt} = \frac{1}{L}\left(\vec{v} - R\,\hat{\vec{i}} - \hat{\vec{e}}\right) + \mathbf{K}\left(\vec{i} - \hat{\vec{i}}\right)$$

with a second equation that drives $\hat{\vec{e}}$ from the current error (the back-EMF modeled as a slowly varying state, $\dot{\hat{\vec{e}}} = \mathbf{K}_e(\vec{i} - \hat{\vec{i}})$ in the simplest form, or a rotating oscillator model $\dot{\vec e} = \omega_e\,\mathbf{J}\,\vec e$ with $\mathbf{J}$ the 90° rotation matrix, for better tracking of a sinusoidal EMF). Observer gains are usually selected by pole placement, with poles a few times faster than the mechanical dynamics but slower than the current loop.

#### Sliding-Mode Observer (SMO)

The observer forces the current-estimation error to zero through a discontinuous correction term:

$$\frac{d\hat{i}_{\alpha\beta}}{dt} = \frac{1}{L}\left(v_{\alpha\beta} - R\,\hat{i}_{\alpha\beta} - z_{\alpha\beta}\right), \qquad z_{\alpha\beta} = k\cdot\mathrm{sgn}\!\left(\hat{i}_{\alpha\beta} - i_{\alpha\beta}\right)$$

When the sliding surface is reached, the equivalent (low-pass filtered) value of $z_{\alpha\beta}$ approximates the back-EMF:

$$\hat{e}_{\alpha\beta} \approx \mathrm{LPF}\left(z_{\alpha\beta}\right)$$

The gain $k$ must exceed the maximum back-EMF magnitude. The **chattering** of the discontinuous term is handled with a **saturation or sigmoid function** in place of the sign function, and the **low-pass filter** introduces a phase lag $\varphi = \arctan(\omega_e/\omega_c)$ that must be compensated (adaptive cut-off $\omega_c \propto \omega_e$ is common).

#### Phase-Locked-Loop (Tracking) Position Estimator

The PLL extracts $\hat\theta_e$ and $\hat\omega_e$ from the estimated EMF with smooth, filtered outputs, avoiding the arctangent noise amplification.

With the estimated angle $\hat\theta_e$ and EMF components $\hat{e}_\alpha, \hat{e}_\beta$, the phase detector is:

$$\varepsilon = -\hat{e}_\alpha\cos\hat\theta_e - \hat{e}_\beta\sin\hat\theta_e \;\approx\; |\hat e|\,\sin\!\left(\theta_e - \hat\theta_e\right)$$



$$\hat\omega_e = K_p\,\varepsilon + K_i\!\int\varepsilon\,dt, \qquad \hat\theta_e = \int\hat\omega_e\,dt$$

Normalizing $\varepsilon$ by $|\hat e|$ (or by the estimated speed times $\psi_{PM}$) makes the loop bandwidth independent of speed. Sign conventions differ between publications and must be validated by simulation for the chosen EMF definition.

For a **second-order PLL** with damping ratio $\zeta$ and natural frequency $\omega_n$ (normalized error signal), the gains are:

$$K_p = 2\zeta\omega_n, \qquad K_i = \omega_n^2$$

A typical starting point is $\zeta = 0.707$ to $1$ and $\omega_n$ set several times above the speed-loop bandwidth [Inference: verify phase margin with the actual delay].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-label="PLL-Based Position and Speed Estimator (svg_diagram)">
<title>PLL-Based Position and Speed Estimator (svg_diagram)</title>
<rect width="760" height="300" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">PLL-Based Position and Speed Estimator (svg_diagram)</text>
<g stroke="#1f4e79" stroke-width="1.5" fill="#eaf2fb">
<rect x="20" y="100" width="130" height="60" rx="6" />
<rect x="190" y="100" width="130" height="60" rx="6" />
<rect x="360" y="100" width="110" height="60" rx="6" />
<rect x="510" y="100" width="100" height="60" rx="6" />
<rect x="650" y="100" width="90" height="60" rx="6" />
</g>
<g font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="85" y="126">EMF estimate</text>
<text x="85" y="142">e_alpha, e_beta</text>
<text x="255" y="126">Phase detector</text>
<text x="255" y="142">eps = -ea cos - eb sin</text>
<text x="415" y="126">PI controller</text>
<text x="415" y="142">Kp + Ki/s</text>
<text x="560" y="126">Integrator</text>
<text x="560" y="142">1/s</text>
<text x="695" y="126">Outputs</text>
<text x="695" y="142">theta, omega</text>
</g>
<g stroke="#1f4e79" stroke-width="2" fill="none">
<line x1="150" y1="130" x2="188" y2="130" marker-end="url(#pllA)" />
<line x1="320" y1="130" x2="358" y2="130" marker-end="url(#pllA)" />
<line x1="470" y1="130" x2="508" y2="130" marker-end="url(#pllA)" />
<line x1="610" y1="130" x2="648" y2="130" marker-end="url(#pllA)" />
</g>
<text x="490" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f4e79">omega_hat</text>
<path d="M560,160 L560,230 L255,230 L255,162" fill="none" stroke="#c0392b" stroke-width="2" marker-end="url(#pllR)" />
<text x="408" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c0392b">theta_hat feedback (sin and cos of the estimated angle)</text>
<text x="380" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">When theta_hat equals theta_e the error eps is zero, and the loop tracks the rotor angle and speed.</text>
</svg>

#### Active-Flux Method

For salient machines, the **active flux** $\vec{\psi}_{a} = \vec{\psi}_s - L_q\,\vec{i}_s$ is aligned with the rotor $d$ axis, regardless of saliency. The stator flux is obtained by integrating $\vec{v} - R\vec{i}$, and $\vec{\psi}_a$ then gives the angle directly:

$$\hat\theta_e = \mathrm{atan2}\!\left(\hat\psi_{a\beta},\ \hat\psi_{a\alpha}\right)$$

This treats surface and interior PMSMs and synchronous reluctance machines within one formalism. The integration problems (offset, drift, initial condition) are the same as for any voltage-model flux estimator and are handled with a drift-compensated integrator or a low-pass filter with compensation.

#### Extended Kalman Filter (EKF)

The EKF treats $(i_\alpha, i_\beta, \omega_e, \theta_e)$ as states with the mechanical dynamics modeled as $\dot\omega_e = 0$ (random-walk speed) or with a load-torque state. Discretized:

$$\hat{x}_{k|k-1} = f(\hat{x}_{k-1|k-1}, u_{k-1}), \qquad P_{k|k-1} = F_k P_{k-1|k-1} F_k^{T} + Q$$



$$K_k = P_{k|k-1}H^{T}\left(H P_{k|k-1} H^{T} + R_m\right)^{-1}, \qquad \hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k\left(y_k - H\hat{x}_{k|k-1}\right)$$

where $F_k$ is the Jacobian of $f$, $H$ selects the measured currents, and $Q$, $R_m$ are the process and measurement noise covariances (the main tuning parameters). Advantages are optimal noise handling and joint estimation of parameters. Disadvantages are computational cost and the **tuning of $Q$ and $R_m$**, which is mostly empirical. Precision and stability are sensitive to the covariance choice [Inference].

### Induction Motor Sensorless Speed Estimation

#### MRAS (Model Reference Adaptive System)

Two models estimate the same quantity. The **reference model** does not depend on speed, and the **adjustable model** does. The mismatch drives an adaptation law that adjusts the speed estimate in the adjustable model until the two agree.

**Rotor-flux MRAS.**

- Reference model (voltage model, no speed):

$$\frac{d\vec{\psi}_r^{\,ref}}{dt} = \frac{L_r}{L_m}\left(\vec{v}_s - R_s\vec{i}_s - \sigma L_s\frac{d\vec{i}_s}{dt}\right)$$

- Adjustable model (current model, depends on $\hat\omega_r$):

$$\frac{d\hat{\vec{\psi}}_r}{dt} = -\frac{1}{\tau_r}\hat{\vec{\psi}}_r + \frac{L_m}{\tau_r}\vec{i}_s + j\,\hat\omega_r\hat{\vec{\psi}}_r$$

- Adaptation (from Popov hyperstability design, with $\varepsilon_\omega$ built from the cross product of the two flux vectors):

$$\varepsilon_\omega = \mathrm{Im}\!\left(\vec{\psi}_r^{\,ref}\,\overline{\hat{\vec\psi}_r}\right) = \psi^{ref}_{r\beta}\hat\psi_{r\alpha} - \psi^{ref}_{r\alpha}\hat\psi_{r\beta}, \qquad \hat\omega_r = K_p\,\varepsilon_\omega + K_i\!\int\varepsilon_\omega\,dt$$

The sign of $\varepsilon_\omega$ must be consistent with the model equations, so verify it in simulation.

**Weakness.** The reference model depends on **pure integration** and on $R_s$, so at low speed, the estimate is corrupted by $R_s$ error, dead time, and drift. Variants use back-EMF or reactive-power quantities as the compared variables, which avoids the integrator.

#### Adaptive Full-Order Observer

The full-order observer estimates $(\vec{i}_s, \vec{\psi}_r)$ with a gain matrix $\mathbf{G}$, and the speed is adapted using the current-error cross term:

$$\hat\omega_r = K_p\,\varepsilon_\omega + K_i\!\int\varepsilon_\omega\,dt, \qquad \varepsilon_\omega = \left(\vec{i}_s - \hat{\vec{i}}_s\right)\times\hat{\vec\psi}_r$$

The choice of $\mathbf{G}$ determines the low-speed and regenerating-mode stability. Gains designed to keep the observer stable in the regenerating region at low speed are a well-known part of the design [Inference: implementation details are architecture-specific].

#### Rotor Slot Harmonics and Injection

Rotor slots create harmonic components in the stator current (or voltage), at frequencies that are functions of the **rotor speed** and the number of rotor slots. These can be tracked by a filter bank or FFT to obtain speed directly, and they do not vanish at low fundamental frequency. Their amplitude depends on the motor design and load, and the method requires the machine's slot count [Inference: applicability is motor-specific].

### Saliency-Based Estimation: High-Frequency Signal Injection

A high-frequency (HF) voltage of several hundred Hz to a few kHz (well above the fundamental, typically 500 Hz to 2 kHz, and below the switching frequency) is superimposed on the fundamental. In the HF range, resistance and back-EMF are negligible compared with the inductive reactance, so the HF current depends on the **inductance**, which contains the position information through saliency. Saliency can be **geometric** (interior magnets, reluctance rotor) or **saturation-induced** (magnet flux saturates the $d$-axis iron slightly).

#### Rotating-Vector Injection

Inject a rotating HF voltage in the stationary frame:

$$\vec{v}_{c} = V_c\,e^{j\omega_c t}$$

The resulting HF current has a **positive-sequence** component (independent of position) and a **negative-sequence** component whose phase carries twice the rotor electrical angle:

$$\vec{i}_{c} = I_{p}\,e^{j(\omega_c t - \pi/2)} + I_{n}\,e^{j(-\omega_c t + 2\theta_e + \pi/2)}$$

with

$$I_p = \frac{V_c}{\omega_c}\,\frac{L_\Sigma}{L_\Sigma^2 - L_\Delta^2},\qquad I_n = \frac{V_c}{\omega_c}\,\frac{L_\Delta}{L_\Sigma^2 - L_\Delta^2},\qquad L_\Sigma = \frac{L_d + L_q}{2},\quad L_\Delta = \frac{L_d - L_q}{2}$$

The negative-sequence component is extracted (band-pass and synchronous-frame filtering) and demodulated by a PLL, giving $2\hat\theta_e$ and therefore $\hat\theta_e$, with a **180° ambiguity** (polarity) in $\theta_e$ that is resolved separately.

#### Pulsating (Alternating) Injection in the Estimated d-Axis

Inject a pulsating HF voltage along the **estimated** $d$ axis:

$$v_{d,c} = V_c\cos(\omega_c t)$$

The HF current appears on the estimated $q$ axis with an amplitude proportional to $\sin(2\tilde\theta)$, where $\tilde\theta = \theta_e - \hat\theta_e$ is the estimation error:

$$i_{q,c} \approx -\frac{V_c\,\Delta L}{\omega_c\,L_d L_q}\,\sin(2\tilde\theta)\,\sin(\omega_c t)$$

Demodulating by $\sin(\omega_c t)$ and low-pass filtering gives an error signal $\propto \sin(2\tilde\theta) \approx 2\tilde\theta$, which is fed to a PLL or tracking observer to drive $\tilde\theta \to 0$. Pulsating injection requires **less filtering** than the rotating method and creates less torque ripple, but it only works near the estimated axis, so the initial error must be small.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img" aria-label="Pulsating HF Injection Position Estimator (svg_diagram)">
<title>Pulsating HF Injection Position Estimator (svg_diagram)</title>
<rect width="800" height="330" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Pulsating HF Injection Position Estimator (svg_diagram)</text>
<g stroke="#1f4e79" stroke-width="1.5" fill="#eaf2fb">
<rect x="20" y="70" width="130" height="50" rx="6" />
<rect x="190" y="70" width="130" height="50" rx="6" />
<rect x="360" y="70" width="130" height="50" rx="6" />
<rect x="530" y="70" width="110" height="50" rx="6" />
<rect x="670" y="70" width="110" height="50" rx="6" />
<rect x="190" y="180" width="130" height="50" rx="6" />
<rect x="360" y="180" width="130" height="50" rx="6" />
<rect x="530" y="180" width="110" height="50" rx="6" />
<rect x="670" y="180" width="110" height="50" rx="6" />
</g>
<g font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="85" y="92">HF generator</text>
<text x="85" y="108">Vc cos(wc t)</text>
<text x="255" y="92">Add to vd*</text>
<text x="255" y="108">(estimated d-axis)</text>
<text x="425" y="92">Inverter + IPMSM</text>
<text x="425" y="108">(salient rotor)</text>
<text x="585" y="92">Current sensing</text>
<text x="585" y="108">Park (theta_hat)</text>
<text x="725" y="92">Band-pass</text>
<text x="725" y="108">on iq</text>
<text x="255" y="202">Demodulate</text>
<text x="255" y="218">x sin(wc t)</text>
<text x="425" y="202">Low-pass filter</text>
<text x="425" y="218">eps ~ sin(2 theta_err)</text>
<text x="585" y="202">PI + integrator</text>
<text x="585" y="218">(PLL)</text>
<text x="725" y="202">theta_hat,</text>
<text x="725" y="218">omega_hat</text>
</g>
<g stroke="#1f4e79" stroke-width="2" fill="none">
<line x1="150" y1="95" x2="188" y2="95" marker-end="url(#hfA)" />
<line x1="320" y1="95" x2="358" y2="95" marker-end="url(#hfA)" />
<line x1="490" y1="95" x2="528" y2="95" marker-end="url(#hfA)" />
<line x1="640" y1="95" x2="668" y2="95" marker-end="url(#hfA)" />
<line x1="725" y1="120" x2="725" y2="148" />
<line x1="725" y1="148" x2="255" y2="148" />
<line x1="255" y1="148" x2="255" y2="178" marker-end="url(#hfA)" />
<line x1="320" y1="205" x2="358" y2="205" marker-end="url(#hfA)" />
<line x1="490" y1="205" x2="528" y2="205" marker-end="url(#hfA)" />
<line x1="640" y1="205" x2="668" y2="205" marker-end="url(#hfA)" />
</g>
<path d="M725,230 L725,290 L585,290 L585,122" fill="none" stroke="#c0392b" stroke-width="2" marker-end="url(#hfR)" />
<text x="655" y="306" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c0392b">theta_hat feeds the Park transform and the fundamental FOC loop</text>
</svg>

#### Design Trade-Offs for Injection

| Parameter | Higher value | Lower value |
| --- | --- | --- |
| Injection frequency $\omega_c$ | Larger separation from fundamental, lower audible noise, smaller injected current for a given voltage, but limited by PWM frequency and control delay | Larger current and torque ripple, closer to the current-loop bandwidth |
| Injection amplitude $V_c$ | Better signal-to-noise ratio, more accuracy | Less loss, less noise, less torque ripple, lower SNR |
| Saliency ratio $L_q/L_d$ | Stronger position signal | Weak signal (surface PMSM needs saturation saliency, which is small and varies with load) |

**Practical issues.**

- **Cross-saturation** shifts the apparent saliency axis with load current, creating a position error that grows with torque. It is corrected by a load-dependent lookup table (compensation of the saliency-axis offset) [Inference: machine-specific and requires a commissioning procedure].
- **Inverter nonlinearity and dead time** distort the injected voltage. Compensation or injection amplitude margin is used.
- **Audible noise** in the kHz range and **additional losses** are the cost of injection, so the injection is normally **phased out** above a threshold speed, and the back-EMF-based estimator takes over.
- **Delay and filters** in demodulation limit the achievable bandwidth of position estimation to typically less than the speed-loop needs at high dynamic demands.

#### PWM-Based Saliency Methods

Instead of a continuous HF signal, these methods analyze the **current response to the switching voltage vectors already applied by PWM** (for example, the rate of change of current $di/dt$ after each switching transition), using the difference between responses of different active vectors to extract the saliency direction. They avoid separate injection frequencies and reduce audible noise, but need fast, precise current sampling near switching edges, and the signal is small and noise-sensitive [Inference: these methods often require hardware support such as high-speed ADC or di/dt sensors].

### Startup and Standstill Strategies

Because no estimator is reliable at zero speed with back-EMF alone, sensorless drives use dedicated startup logic.

| Strategy | Description | Trade-offs |
| --- | --- | --- |
| **DC alignment** | Apply DC current along a known angle to force the rotor to that position, then start | Simple, but the rotor may move (possibly backward), unsuitable for loads that must not move, and torque is not controlled during alignment |
| **I-f startup (open-loop)** | Apply a current of controlled magnitude at a ramped frequency (open-loop rotation), then hand over to the estimator at a speed where the back-EMF is detectable | Robust for fans and pumps, but the startup torque is limited to the commanded current and the load angle is not controlled. Risk of loss of synchronism under a heavy load |
| **Pulse-based initial position detection** | Apply short voltage vectors at several angles and compare the current peaks (saliency) to find the axis, then a second pulse pair resolves polarity by magnet-induced saturation | Rotor does not move, works for IPMSM, but requires accurate current sensing and machine-specific tuning |
| **Pre-positioning plus open-loop V/f** | Preposition then run V/f until the observer converges | Simple and inexpensive |
| **Flying start (rotor already spinning)** | Sense the back-EMF and estimate speed and angle before enabling torque, then synchronize | Needed for fans with windmilling, essential for a safe restart |

**I-f control** typically imposes the current vector magnitude $I_s^*$ (not a $d$-$q$ regulated current, but a vector rotating at the commanded frequency $\omega_{if}$) with acceleration $d\omega_{if}/dt$ small enough to keep the rotor in step. When the estimated back-EMF is large enough, the drive **hands over** to the closed-loop estimator. A smooth transition needs the estimator's angle to be **already converged** and the current vector angle **gradually rotated** from the open-loop reference to the estimated axis, to avoid a torque step.

**Key Points**

- The hand-over speed must be high enough for the observer to be accurate (back-EMF SNR) and low enough to remain within the capabilities of the open-loop current.
- Startup under high load (compressors, conveyors with load) is much harder for sensorless drives, and a high-torque startup method (saliency-based or a sensor) may be needed.
- A **sensorless-to-sensored fault fall-back** and **loss-of-sync detection** are typical protection features.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> OffsetCal: Enable requested
    OffsetCal --> FlyingStartCheck: Current offsets stored
    FlyingStartCheck --> ClosedLoop: Rotor spinning, EMF valid, estimator locked
    FlyingStartCheck --> InitPosition: Rotor stationary
    InitPosition --> IfStartup: Position detected (or DC alignment done)
    IfStartup --> HandOver: Speed above threshold and EMF valid
    HandOver --> ClosedLoop: Estimator angle converged, current angle blended
    ClosedLoop --> Fault: Loss of sync / estimator divergence / overcurrent
    IfStartup --> Fault: Stall or overcurrent
    ClosedLoop --> Idle: Disable command
    Fault --> Idle: Reset
```

### Hybrid Estimation Across the Speed Range

Practical high-performance sensorless drives blend two estimators.

- **Below a transition speed** $\omega_{L}$: use the saliency (HF injection) estimate.
- **Above** $\omega_{H}$ (with $\omega_H > \omega_L$): use the back-EMF/flux estimate.
- **Between**: blend with a weight $w(\omega)$:

$$\hat\theta_e = w(\hat\omega_e)\,\hat\theta_{EMF} + \left(1 - w(\hat\omega_e)\right)\hat\theta_{HF}, \qquad w = \mathrm{clamp}\!\left(\frac{|\hat\omega_e| - \omega_L}{\omega_H - \omega_L},\ 0,\ 1\right)$$

Angle blending must respect the **wrap-around** of angles (blend the sine and cosine components or use the phase difference, not a direct weighted average of raw angles), and the two estimates should have comparable **bandwidth and delay** or the blended output will contain transient artifacts.

Alternative: a **fusion observer** with a common model and both signals as measurements (for example, an EKF with the HF-demodulated error and the EMF-derived error as inputs), which weighs them by covariances.

### Complete Implementation Examples

#### Sliding-Mode Observer with PLL for a Surface PMSM (C)

The code shows structure and numerical handling. It is not a production-ready or safety-certified implementation.

**Example**

```c
#include <math.h>
#include <stdint.h>

#define TWO_PI 6.2831853f

typedef struct {
    /* Parameters (estimates) */
    float R, L, psi_pm, Ts;
    /* Observer state */
    float ia_hat, ib_hat;         /* estimated currents [A]           */
    float ea_f, eb_f;             /* filtered EMF (LPF of z) [V]      */
    float k_smo;                  /* switching gain [V], > |e|max     */
    float boundary;               /* sigmoid boundary layer [A]       */
    /* PLL state */
    float th_hat;                 /* estimated electrical angle [rad] */
    float w_hat;                  /* estimated electrical speed [rad/s]*/
    float w_lpf;                  /* SMO LPF cut-off tracks speed     */
    float kp_pll, ki_pll, pll_int;
} smo_t;

static inline float sat_fn(float x, float b)      /* boundary-layer sign */
{
    if (x >  b) return  1.0f;
    if (x < -b) return -1.0f;
    return x / b;
}

/* Inputs : va, vb = applied stator voltage (alpha-beta) [V], previous-period
            command with dead-time compensation
            ia, ib = measured currents (alpha-beta) [A]
   Outputs: theta_hat (compensated), omega_hat                            */
void smo_step(smo_t *o, float va, float vb, float ia, float ib,
              float *theta_out, float *omega_out)
{
    /* 1. Current observer with sliding-mode correction term z */
    float za = o->k_smo * sat_fn(o->ia_hat - ia, o->boundary);
    float zb = o->k_smo * sat_fn(o->ib_hat - ib, o->boundary);

    o->ia_hat += (o->Ts / o->L) * (va - o->R * o->ia_hat - za);
    o->ib_hat += (o->Ts / o->L) * (vb - o->R * o->ib_hat - zb);

    /* 2. Low-pass filter to recover the equivalent EMF.
          Cut-off tracks the speed estimate (minimum value for start).    */
    float wc = fmaxf(fabsf(o->w_hat) * 1.5f, 2.0f * TWO_PI * 5.0f);
    float alpha = fminf(1.0f, wc * o->Ts);
    o->ea_f += alpha * (za - o->ea_f);
    o->eb_f += alpha * (zb - o->eb_f);

    /* 3. PLL on the estimated EMF: error normalized by EMF magnitude.
          Sign convention: e_alpha = -w*psi*sin(th), e_beta = w*psi*cos(th)*/
    float emag = sqrtf(o->ea_f * o->ea_f + o->eb_f * o->eb_f);
    float eps = 0.0f;
    if (emag > 1e-3f) {
        float s = sinf(o->th_hat), c = cosf(o->th_hat);
        eps = (-o->ea_f * c - o->eb_f * s) / emag;      /* ~ sin(th - th_hat) */
    }
    o->pll_int += o->ki_pll * o->Ts * eps;
    o->w_hat = o->kp_pll * eps + o->pll_int;
    o->th_hat += o->w_hat * o->Ts;
    if (o->th_hat >  TWO_PI) o->th_hat -= TWO_PI;
    if (o->th_hat < 0.0f)    o->th_hat += TWO_PI;

    /* 4. Phase compensation: LPF lag + computation delay.
          LPF lag = atan(w/wc); delay advance = w * 1.5 * Ts             */
    float lag = atanf(o->w_hat / wc);
    float th_comp = o->th_hat + lag + o->w_hat * 1.5f * o->Ts;

    *theta_out = fmodf(th_comp + TWO_PI, TWO_PI);
    *omega_out = o->w_hat;
}
```

Notes:

- The PLL error uses the sign convention of the EMF model stated in the comments. If the machine or the transform convention differs, the sign of `eps` changes and the loop will diverge. Verify in simulation.
- The lag compensation `atan(w/wc)` assumes a first-order LPF, and its sign depends on the direction of rotation. Test both directions.
- A speed-independent PLL bandwidth requires normalization by the EMF magnitude. At low speed (`emag` small), the estimator is invalid, and the drive must run in the open-loop or injection mode. The guard prevents division by a very small value.
- A production implementation adds plausibility checks (EMF magnitude versus speed and $\psi_{PM}$), an estimator-lock indicator, fixed-point arithmetic where an FPU is unavailable, and a fault reaction when the estimator diverges.

#### Sensorless Startup and Hand-Over Logic (C)

**Example**

```c
typedef enum { ST_IDLE, ST_ALIGN, ST_IF_RAMP, ST_HANDOVER, ST_CLOSED, ST_FAULT } st_t;

typedef struct {
    st_t  state;
    float th_if;             /* open-loop angle [rad]                 */
    float w_if;              /* open-loop electrical speed [rad/s]    */
    float w_if_target;       /* handover speed [rad/s]                */
    float acc;               /* acceleration [rad/s^2]                */
    float i_align, i_if;     /* current magnitudes [A]                */
    float blend;             /* 0..1 blend from open-loop to estimated*/
    float t_state;           /* time in current state [s]             */
} start_t;

/* Returns the angle to use for the FOC loop and the d-q current commands. */
void start_step(start_t *s, float th_est, float w_est, float emf_ok, float Ts,
                float *theta, float *id_ref, float *iq_ref)
{
    s->t_state += Ts;
    switch (s->state) {
    case ST_ALIGN:                            /* pull rotor to angle 0     */
        *theta = 0.0f;  *id_ref = s->i_align;  *iq_ref = 0.0f;
        if (s->t_state > 0.5f) { s->state = ST_IF_RAMP; s->t_state = 0.0f; }
        break;

    case ST_IF_RAMP:                          /* I-f: current vector rotates*/
        s->w_if += s->acc * Ts;
        s->th_if += s->w_if * Ts;
        *theta = s->th_if;  *id_ref = s->i_if * 0.0f;  *iq_ref = s->i_if;
        /* NOTE: I-f can be implemented with the current vector on the
           d-axis or with a load-angle offset. Choose per motor.          */
        if (s->w_if >= s->w_if_target && emf_ok > 0.5f) {
            s->state = ST_HANDOVER;  s->blend = 0.0f;  s->t_state = 0.0f;
        }
        break;

    case ST_HANDOVER: {                       /* blend angle smoothly       */
        s->blend += Ts / 0.2f;                /* 200 ms blend               */
        if (s->blend >= 1.0f) { s->blend = 1.0f; s->state = ST_CLOSED; }
        /* blend on the unit circle to respect wrap-around */
        float sx = (1.0f - s->blend) * sinf(s->th_if) + s->blend * sinf(th_est);
        float cx = (1.0f - s->blend) * cosf(s->th_if) + s->blend * cosf(th_est);
        *theta = atan2f(sx, cx);
        *id_ref = 0.0f;  *iq_ref = s->i_if;   /* speed loop takes over later */
        if (emf_ok < 0.5f) s->state = ST_FAULT;  /* EMF lost mid-handover    */
        break; }

    case ST_CLOSED:
        *theta = th_est;                      /* speed loop drives iq_ref   */
        /* iq_ref/id_ref supplied by the speed controller / MTPA logic      */
        if (emf_ok < 0.5f) s->state = ST_FAULT;
        break;

    default:                                  /* ST_IDLE, ST_FAULT          */
        *theta = 0.0f;  *id_ref = 0.0f;  *iq_ref = 0.0f;
        break;
    }
}
```

Notes:

- Handover and I-f amplitudes are application-specific. The I-f current must be high enough to hold synchronism against the load, but low enough to limit copper loss.
- A common cause of failed handover is an estimator that has not yet converged. The drive should switch only when the estimator is **locked** (angle error small) and the EMF magnitude is above a threshold.
- On handover, the speed controller integrator should be **initialized** to the present torque-producing current to avoid a torque step.

#### Python Simulation: PMSM with Back-EMF PLL Estimator

**Example**

```python
import numpy as np

# Surface PMSM
R, L, psi, p = 0.5, 2e-3, 0.02, 4
J, B = 1.2e-4, 1e-5
Ts, Tsim = 1 / 20_000, 1.0
N = int(Tsim / Ts)

# States
ia = ib = 0.0
wm, th = 0.0, 0.0
# Estimator (ideal EMF from a Luenberger-style observer replaced by a
# direct computation to isolate the PLL behavior)
th_hat, w_hat, integ = 0.0, 0.0, 0.0
zeta, wn = 1.0, 2 * np.pi * 30
kp, ki = 2 * zeta * wn, wn ** 2

log = []
for k in range(N):
    t = k * Ts
    we = p * wm
    # Open-loop-forced excitation for the illustration: an accelerating current
    w_cmd = min(2 * np.pi * 50, 2 * np.pi * 50 * t / 0.6)       # electrical [rad/s]
    th_cmd = 0.5 * (2 * np.pi * 50 / 0.6) * min(t, 0.6) ** 2 if t < 0.6 \
             else 0.5 * (2 * np.pi * 50 / 0.6) * 0.36 + 2 * np.pi * 50 * (t - 0.6)
    Ipk = 4.0
    id_, iq_ = 0.0, Ipk
    # dq -> alpha-beta with the commanded angle
    ia_ref = np.cos(th_cmd) * id_ - np.sin(th_cmd) * iq_
    ib_ref = np.sin(th_cmd) * id_ + np.cos(th_cmd) * iq_

    # Simplified plant: assume the current follows its reference closely
    ia, ib = ia_ref, ib_ref

    # True back-EMF (alpha-beta), only used to feed the estimator
    ea = -we * psi * np.sin(th)
    eb =  we * psi * np.cos(th)

    # Estimator input: the EMF estimate (here the true EMF plus noise)
    ea_m = ea + np.random.randn() * 0.02
    eb_m = eb + np.random.randn() * 0.02
    emag = np.hypot(ea_m, eb_m)
    eps = 0.0
    if emag > 0.05:
        eps = (-ea_m * np.cos(th_hat) - eb_m * np.sin(th_hat)) / emag
    integ += ki * Ts * eps
    w_hat = kp * eps + integ
    th_hat += w_hat * Ts

    # Mechanical plant: torque from iq (phase-locked to the rotor), for illustration
    Te = 1.5 * p * psi * 0.6                  # constant torque demo
    wm += (Te - 0.05 - B * wm) / J * Ts
    th += p * wm * Ts

    log.append((t, th % (2 * np.pi), th_hat % (2 * np.pi), we, w_hat))

log = np.array(log)
err = np.angle(np.exp(1j * (log[:, 1] - log[:, 2])))
print("Mean |angle error| in last 0.3 s [rad]:", np.abs(err[-int(0.3 / Ts):]).mean())
print("Final true / estimated speed [rad/s]:", log[-1, 3], log[-1, 4])
```

Notes:

- The example isolates the **PLL tracking behavior** given an EMF estimate. It is a structural illustration and not a complete drive simulation, since the current loop and inverter are idealized.
- The results depend on the noise level, PLL bandwidth, and the acceleration profile. Run the script for numerical values.
- At low speed the EMF magnitude approaches the noise floor, so the guard on `emag` freezes the PLL update. This mirrors real observability limits.

### Parameter Sensitivity and Robustness

| Parameter | Affects | Error effect | Handling |
| --- | --- | --- | --- |
| Stator resistance $R$ | EMF estimate at low speed (large voltage drop share) | Angle and speed error, instability near zero speed | Temperature compensation, online estimation (for example, injecting a small DC component, or RLS), thermal model |
| Inductance $L$ (or $L_d$, $L_q$) | EMF estimate at high speed ($\omega L i$ term is large) | Angle error growing with speed and load | Identification, saturation lookup tables, adaptive observers |
| Flux linkage $\psi_{PM}$ | Speed from EMF magnitude, torque constant | Speed error (scale), torque error | Estimate as a function of temperature, online correction |
| Dead time and inverter voltage drop | Reconstructed voltage | Error at low voltage | Dead-time compensation, measured phase voltage if a sensor is available |
| DC-link voltage | Voltage reconstruction | Amplitude error in $\hat e$ | Measure $V_{dc}$ each cycle |
| Current offset and gain | Flux/EMF estimate, injection demodulation | DC offset in flux, angle error ripple at 1× and 2× the fundamental | Startup offset calibration, online estimation |
| Sampling delay | Phase of the estimate | Angle lag proportional to speed | Delay compensation ($\omega\,\Delta t$) |
| Pole pairs $p$ | Mechanical speed scaling | Speed scale error | Check nameplate |

**Angle error and torque.** An angle error $\tilde\theta$ tilts the assumed $d$ and $q$ axes relative to the true axes, so a commanded $i_q^*$ yields an actual torque-producing current of approximately $i_q^*\cos\tilde\theta$ and an unintended $d$-axis component of $i_q^*\sin\tilde\theta$. For small errors torque is nearly unaffected, but large errors reduce torque per ampere, and for an estimator with positive feedback in some conditions, they can destabilize the loop.

**Stability under speed reversal and load transients.** Observers have limited bandwidth, and an abrupt torque step during acceleration can change the current derivative and the extended-EMF term rapidly. Use torque-rate limits, observer gains that are scheduled with the operating point, and the load-torque feed-forward where available.

### Performance Metrics and Verification

| Metric | Definition or method |
| --- | --- |
| Steady-state angle error | RMS of $\theta_e - \hat\theta_e$ against a reference encoder (used during development and validation) |
| Speed estimate error and ripple | Compare $\hat\omega$ with an encoder-derived speed, evaluate at several loads |
| Minimum stable speed | Lowest speed in closed loop at rated torque without loss of synchronism |
| Zero-speed torque capability | Torque available at standstill (usually limited for non-salient machines) |
| Dynamic response | Speed step, torque step, disturbance rejection versus the sensored baseline |
| Hand-over robustness | Success rate across load, temperature, and voltage conditions |
| Sensitivity to parameter errors | Deliberate $\pm$ parameter offsets in test (for example $R \pm 20\%$, $L \pm 20\%$) |
| Regenerating and reversal behavior | Behavior when the speed crosses zero under load, and in regenerating mode at low frequency (induction motor) |
| Acoustic noise and losses from injection | Measured with injection on and off |

A recommended verification strategy is a **sensored reference test bench**: an encoder is temporarily mounted so that the estimator's output can be compared, and the sensorless controller is then evaluated over the full torque–speed plane and across temperature and DC-link voltage variation. Software-in-the-loop (SIL) and hardware-in-the-loop (HIL) tests inject sensor noise, offsets, and parameter mismatch.

### Commissioning Workflow

1. **Verify wiring, phase order, and current-sensor polarity and scaling** with the power stage at low power.
2. **Calibrate current offsets** with zero current commanded.
3. **Identify or enter motor parameters** (R, L or $L_d/L_q$, $\psi_{PM}$, pole pairs, inertia). Use an offline identification routine when available.
4. **Verify the estimator open loop**: with the motor spun by a load machine or a sensored drive (or at least with a sensor connected for reference), compare $\hat\theta_e$ and $\hat\omega$ with the true values before closing the sensorless loop.
5. **Tune the startup strategy** (alignment current, I-f current and acceleration, hand-over speed and blend time) at reduced load.
6. **Tune observer/PLL bandwidth**, initially conservative, then increase for dynamics while monitoring noise and stability.
7. **Tune the speed loop** to the reduced bandwidth allowed by the estimator.
8. **Enable protections**: estimator-plausibility checks, loss-of-sync detection, overcurrent limits, and a controlled-stop fault reaction.
9. **Validate across conditions**: cold and hot motor, minimum and maximum $V_{dc}$, light and heavy load, speed reversal, and restart while spinning.
10. **Document and back up** the parameter set, firmware version, and observer configuration.

Warning: A sign error in the EMF or PLL convention, or a wrong hand-over strategy, can cause the rotor to lose synchronism or the current to rise. Commission with current limits and a protected DC bus, and keep the load mechanically safe.

### Fault Detection, Fault Tolerance, and Safety

- **Estimator plausibility monitors**: compare $|\hat e|$ with $\hat\omega_e\psi_{PM}$, check that the estimated angle rate matches $\hat\omega_e$, and check the consistency between the commanded current angle and the estimated flux angle.
- **Loss-of-synchronism detection**: falling EMF magnitude, oscillating $\hat\omega$, or a persistently large $d$-axis voltage demand triggers a fault or restart.
- **Sensor fault tolerance (fault-tolerant control)**: if an encoder or resolver fails, the drive can **switch to sensorless operation** as a limp-home mode, with reduced performance. Conversely, in a sensored drive, the estimator can serve as an **independent cross-check** (analytical redundancy).
- **Functional safety**: Safe Torque Off (STO) acts on the gate drivers independently of the estimator. Safety functions such as SLS, SS1 with speed monitoring, or SDI, that require certified speed information generally need a certified sensor or a sensorless architecture that is itself certified. Some drive families offer certified sensorless safe speed monitoring, and its applicability is product-specific [Inference: verify with the manufacturer's safety manual and IEC 61800-5-2 certification].
- **Cybersecurity**: authenticated firmware and parameter changes (IEC 62443 principles), since modified observer gains or hand-over parameters can destabilize the drive.

### Comparison of Sensorless Approaches

| Method | Zero-speed capability | Low-speed accuracy | Parameter sensitivity | Computation | Noise/loss penalty | Typical application |
| --- | --- | --- | --- | --- | --- | --- |
| BLDC back-EMF zero crossing | No | Poor | Low | Very low | None | Fans, pumps, power tools, drones |
| Sliding-mode observer + PLL | No | Moderate at higher speed | Medium | Low to medium | None | Compressors, general PMSM drives |
| Extended-EMF / active flux | No (limited) | Moderate | Medium | Medium | None | IPMSM, SynRM drives |
| EKF | No | Good in moderate speed range | Medium | High | None | High-performance drives |
| MRAS / adaptive observer (IM) | No (unobservable region) | Limited | High ($R_s$) | Medium | None | Induction motor VFDs |
| Rotating HF injection | Yes (salient) | Good | Low | Medium to high | Audible noise, losses | Traction, IPMSM at standstill |
| Pulsating HF injection | Yes (salient) | Good | Low | Medium | Lower noise than rotating | IPMSM, SynRM |
| PWM-based / INFORM-type | Yes (salient) | Moderate | Low | Medium to high (fast sampling) | Low audible | IPMSM |
| I-f startup and hand-over | Startup only | Not applicable | Very low | Very low | Torque not controlled | Fans, pumps, compressors |

The comparison shows general tendencies. Actual performance depends on the motor design, inverter, tuning, and load [Inference].

### Application Patterns

| Application | Typical approach | Reason |
| --- | --- | --- |
| Centrifugal pumps and fans | Back-EMF observer with I-f startup and flying start | Low starting torque, variable-torque load, cost-sensitive |
| HVAC and refrigeration compressors | SMO or extended-EMF observer with I-f or position-detection startup | High efficiency (PMSM), sealed environment where a sensor is impractical |
| Appliances and power tools | BLDC zero-crossing or sinusoidal observer | Lowest cost |
| Drones and small e-mobility | Observer-based sensorless FOC with a hand-over from open-loop | Weight and cost, fast dynamics |
| Automotive auxiliaries (water pumps, oil pumps) | Sensorless FOC with fault-tolerant design | Reliability, harsh environment |
| Elevators and hoists (position-critical) | Usually sensored. Sensorless as a backup | Load-holding at zero speed and safety requirements |
| Traction (IPMSM) | Hybrid: HF injection at low speed and EMF at high speed, often as a redundancy for the resolver | High torque from standstill |
| General industrial VFDs (induction motors) | MRAS or adaptive observer, sensorless vector control | Simple retrofit, speed regulation at moderate accuracy |
| Servo axes (high precision) | Sensored (encoder), sensorless as a diagnostic or backup | Positioning accuracy and stiffness at zero speed |

### Industry 4.0 Integration

- **Encoder-free smart drives** simplify installation, reduce spare-parts variety, and make large fleets of motors (for example, pump and fan systems, HVAC) easier to commission and maintain.
- **Estimator health as a diagnostic signal.** Estimated speed, EMF magnitude, observer residuals, and injection-signal amplitude can be exposed via EtherCAT, PROFINET, OPC UA, or MQTT. Drifts in the estimated parameters ($R$, $\psi_{PM}$) also serve as **condition indicators** (winding temperature, magnet demagnetization, insulation degradation) [Inference: requires validation for each machine type].
- **Digital twin and virtual commissioning.** A machine and inverter model with the same estimator code allows testing of startup, hand-over, and failure scenarios before deployment. Hardware-in-the-loop runs check robustness against parameter drift and sensor faults.
- **Over-the-air (OTA) and fleet tuning.** Estimator gains and startup parameters are managed as versioned configuration. Changes are validated in simulation and rolled out under change control with signed firmware.
- **Data-driven augmentation.** Machine-learning-based estimators (neural-network observers or learned parameter-adaptation) are studied as complements to model-based observers. They require broad training data and rigorous validation for edge cases [Speculation: industrial maturity and certification acceptance vary].

### Common Pitfalls and Troubleshooting

| Symptom | Likely causes | Checks and remedies |
| --- | --- | --- |
| Motor fails to start or stalls at hand-over | I-f current too low, acceleration too high, estimator not locked, hand-over speed too low | Increase the I-f current or reduce acceleration, delay the hand-over until EMF is valid, blend gradually |
| Rotor runs backward at startup | Wrong initial position or polarity, DC alignment at wrong angle, sign error | Verify alignment procedure, use polarity detection, check the sign convention |
| Estimated speed oscillates | PLL bandwidth too high for the noise, low EMF, wrong $L$ | Reduce bandwidth, normalize by EMF magnitude, verify inductance |
| Loss of sync under load steps | Observer bandwidth too low, torque step too large for the load angle | Raise observer bandwidth, add torque-rate limits and load feed-forward |
| Angle error grows with speed | Filter lag not compensated, wrong $L$, delay not compensated | Add phase compensation ($\arctan(\omega/\omega_c)$ and $1.5T_s\omega$), identify $L$ |
| Poor performance at low speed | $R$ error, dead-time error, EMF too small | Adapt $R$, compensate dead time, add an injection method or raise minimum speed |
| Torque ripple at low speed with injection | Injection amplitude too high, cross-saturation, demodulation errors | Reduce amplitude, apply cross-saturation compensation, improve filters |
| Audible whine with injection | Injection frequency in the audible band | Raise the injection frequency (within control limits) or reduce amplitude |
| Induction motor unstable in regenerating mode at low speed | Unobservable region, incorrect observer gains | Change the observer gain design, limit operation, or add a sensor or injection |
| Fault after restart on a spinning fan | No flying-start logic | Add speed search or back-EMF synchronization before enabling torque |
| Behavior changes when the motor warms up | $R$ and $\psi_{PM}$ drift | Add thermal compensation or online parameter estimation |
| Divergent estimator with noisy currents | Sensor noise, poor ADC sampling instant | Synchronize sampling to the PWM, add filtering, increase measurement covariance (EKF) |

### Emerging Trends

- **Position estimation for surface PMSMs at standstill** using improved saturation-saliency methods and machine-learning-assisted compensation [Speculation: robustness across production variation and temperature is still an active research area].
- **Integrated observer and PWM designs** that make the switching pattern itself carry the position signal, reducing audible noise from separate injection.
- **Sensorless control of synchronous reluctance and PM-assisted SynRM machines** for high-efficiency (IE4/IE5-class) pump and fan drives.
- **Wide-bandgap inverters (SiC, GaN)** that allow higher switching frequency and faster sampling, improving injection bandwidth and reducing dead-time errors, at the cost of EMI and layout challenges.
- **Safety-certified sensorless functions** in drive platforms, to allow safe speed monitoring without a shaft sensor.
- **Edge-AI observers and self-commissioning**, which adapt parameters online and identify motor properties automatically [Speculation: maturity varies by vendor].
- **Multiphase and fault-tolerant machines**, where sensorless control provides continued operation after a sensor or phase failure.

**Conclusion**

Sensorless motor control replaces a physical rotor sensor with an estimator that recovers rotor position, speed, and flux from the machine's electrical signals. Back-EMF and flux-based observers (zero-crossing detection, sliding-mode observers, extended-EMF and active-flux methods, EKFs, and MRAS for induction motors) work well from medium speed upward, while saliency-based methods (rotating or pulsating high-frequency injection, PWM-based test vectors) provide position information at zero and low speed on salient machines. Practical drives combine them, using a startup sequence (alignment, I-f ramp, or pulse-based detection) and a smooth hand-over to the closed-loop estimator, with angle blending across the transition. Robustness depends on accurate parameters (particularly $R$, $L$, and $\psi_{PM}$), dead-time and voltage compensation, synchronized current sampling, delay and filter-lag compensation, and monitoring for loss of synchronism. Observability limits, such as the low-speed regenerating region of the induction motor and the weak standstill signal of non-salient PMSMs, are fundamental and define where sensorless control is appropriate. In Industry 4.0 plants, sensorless drives lower cost and installation effort, and expose estimator health as diagnostic data, while safety functions that need certified speed or position information must rely on certified sensing. Actual gains, thresholds, and performance vary by motor, inverter, and application, so validate them through simulation and hardware testing.

**Related Topics**

- Field Oriented Control and Direct Torque Control fundamentals
- Space Vector PWM, dead-time compensation, and synchronized current sampling
- Luenberger, sliding-mode, and extended Kalman filter observers for AC drives
- Model Reference Adaptive Systems for induction motors
- High-frequency signal injection and cross-saturation compensation
- Initial rotor position detection and polarity identification
- Flying start, I-f startup, and hand-over strategies
- Online parameter estimation (stator resistance, inductance, magnet flux)
- BLDC six-step commutation and back-EMF zero-crossing detection
- Synchronous reluctance motor control and active-flux estimation
- Fault-tolerant control and analytical sensor redundancy
- Functional safety for drives (IEC 61800-5-2, safe speed monitoring)
- Hardware-in-the-loop testing and digital twins of motor drives
- Machine-learning-based observers and self-commissioning
- Condition monitoring using estimated motor parameters