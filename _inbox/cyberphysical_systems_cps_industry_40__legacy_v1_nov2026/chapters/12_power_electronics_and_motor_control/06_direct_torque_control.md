## Direct Torque Control


### Overview and Role in CPS and Industry 4.0

**Direct Torque Control (DTC)** is a high-performance control method for AC machines (induction motors, permanent magnet synchronous motors, and synchronous reluctance motors). Instead of regulating stator currents through a current controller and a PWM modulator, DTC regulates the **electromagnetic torque** and the **stator flux linkage magnitude** directly. It does this by selecting, at every control instant, the inverter switching state (voltage vector) that pushes torque and flux toward their references.

DTC was introduced in the mid-1980s in two forms: **Takahashi and Noguchi's Direct Self-Control (Direct Torque Control with a switching table)** and **Depenbrock's Direct Self Control (DSC)** for high-power, low-switching-frequency drives. Industrial drive families, especially heavy-duty and traction drives, have used DTC-based algorithms for decades.

In Cyber-Physical Systems (CPS) and Industry 4.0 plants, DTC-based drives serve as actuators for cranes, hoists, rolling mills, paper machines, traction, marine propulsion, and large fans and pumps, where fast torque response and robustness to motor parameters are valued. A DTC drive is a networked edge node that exposes torque, flux, speed, thermal state, and diagnostics to PLCs, motion controllers, and analytics platforms.

**Key Points**

- DTC uses **hysteresis comparators** (or predictive/modulated variants) on torque and flux errors and a **lookup table** indexed by the flux sector to choose the voltage vector.
- It needs no current PI controllers, no Park/Clarke rotation of currents into a rotor-aligned frame for control, and no PWM modulator in its basic form.
- Torque response is very fast (limited mainly by the DC-link voltage and the sampling period), but the basic scheme has variable switching frequency and higher torque ripple.
- It depends mainly on the stator resistance $R_s$ for flux estimation, which is a smaller parameter dependency than FOC, which depends on rotor and inductance parameters.

```mermaid
flowchart LR
    TREF["Torque reference T*"] --> CMPT["Torque hysteresis comparator"]
    PREF["Flux reference |psi_s|*"] --> CMPF["Flux hysteresis comparator"]
    CMPT --> LUT["Switching table (dT, dPsi, sector)"]
    CMPF --> LUT
    SEC["Sector detector"] --> LUT
    LUT --> INV["Three-phase inverter (Sa, Sb, Sc)"]
    INV --> MOT["AC motor"]
    MOT --> SENS["Phase current sensors + DC-link sensor"]
    SENS --> EST["Flux and torque estimator"]
    INV -.-> EST
    EST -->|"|psi_s| estimate"| CMPF
    EST -->|"T estimate"| CMPT
    EST -->|"psi_s angle"| SEC
```

### Physical Principles

#### Stator Flux and Voltage Vector

In the stationary $\alpha\beta$ frame, the stator voltage equation is:

$$\vec{v}_s = R_s\,\vec{i}_s + \frac{d\vec{\psi}_s}{dt}$$

Rearranging gives the stator flux:

$$\vec{\psi}_s(t) = \int \left(\vec{v}_s - R_s\,\vec{i}_s\right)dt$$

Neglecting the resistive drop over a short interval $\Delta t$ (valid at medium and high speed), applying a constant voltage vector $\vec{V}_k$ shifts the flux:

$$\Delta\vec{\psi}_s \approx \vec{V}_k\,\Delta t$$

The stator flux vector therefore **moves in the direction of the applied voltage vector**, with a rate proportional to its magnitude. This is the core mechanism: the voltage vector is a direct handle on the stator flux trajectory.

#### Torque Expression

For a machine with stator flux $\vec{\psi}_s$ and rotor flux $\vec{\psi}_r$ (induction motor), with load angle $\delta$ between them:

$$T_e = \frac{3}{2}\,p\,\frac{L_m}{\sigma L_s L_r}\,\left|\vec{\psi}_s\right|\left|\vec{\psi}_r\right|\sin\delta, \qquad \sigma = 1 - \frac{L_m^2}{L_s L_r}$$

For a PMSM, using the stator flux magnitude $\psi_s$ and load angle $\delta$ between the stator flux and the rotor (magnet) flux axis (surface-mounted, $L_d = L_q = L_s$):

$$T_e = \frac{3}{2}\,\frac{p\,\psi_{PM}}{L_s}\,\psi_s\sin\delta$$

The cross-product form, valid for any machine, is:

$$T_e = \frac{3}{2}\,p\,\left(\psi_{s\alpha}\,i_{s\beta} - \psi_{s\beta}\,i_{s\alpha}\right)$$

(amplitude-invariant convention; power-invariant conventions change the leading factor).

**Interpretation.** With the stator flux magnitude held nearly constant, torque depends on the load angle $\delta$. The rotor flux changes slowly (large time constant) compared with the stator flux. A voltage vector that **rotates the stator flux faster** increases $\delta$ and increases torque. A **zero vector** (which halts stator flux rotation while the rotor keeps moving) decreases $\delta$ and decreases torque.

**Key Points**

- Active vectors tangential to the flux circle increase or decrease torque quickly.
- Active vectors radial to the flux circle change the flux magnitude.
- Zero vectors reduce torque and hold the flux magnitude (apart from the resistive drop).

### Inverter Voltage Vectors

The three-phase two-level voltage source inverter has 8 switching states $(S_a S_b S_c)$, producing 6 active vectors of magnitude $\tfrac{2}{3}V_{dc}$, spaced 60° apart, and 2 zero vectors:

$$\vec{V}_k = \frac{2}{3}V_{dc}\,e^{j(k-1)\pi/3}, \quad k = 1,\dots,6 \qquad (\text{with } \vec{V}_0 = \vec{V}_7 = 0)$$

| State | Vector | Angle |
| --- | --- | --- |
| 100 | $V_1$ | 0° |
| 110 | $V_2$ | 60° |
| 010 | $V_3$ | 120° |
| 011 | $V_4$ | 180° |
| 001 | $V_5$ | 240° |
| 101 | $V_6$ | 300° |
| 000, 111 | $V_0$, $V_7$ | zero |

The stator flux plane is divided into **six 60° sectors**. A common convention centers sector $N$ on the $V_N$ direction for the basic scheme, or aligns sector boundaries with vectors in variants, so the sector definition must be matched with the table in use.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 480" width="560" height="480" role="img" aria-label="DTC Voltage Vectors and Flux Sectors (svg_diagram)">
<title>DTC Voltage Vectors and Flux Sectors (svg_diagram)</title>
<rect width="560" height="480" fill="#ffffff" />
<text x="280" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">DTC Voltage Vectors and Flux Sectors (svg_diagram)</text>
<circle cx="280" cy="250" r="150" fill="#f4f8fc" stroke="#7f8c8d" stroke-width="1.5" stroke-dasharray="6,4" />
<g stroke="#9aa5b1" stroke-width="1">
<line x1="280" y1="250" x2="410" y2="175" />
<line x1="280" y1="250" x2="280" y2="100" />
<line x1="280" y1="250" x2="150" y2="175" />
<line x1="280" y1="250" x2="150" y2="325" />
<line x1="280" y1="250" x2="280" y2="400" />
<line x1="280" y1="250" x2="410" y2="325" />
</g>
<g stroke="#1f4e79" stroke-width="2.5" fill="none">
<line x1="280" y1="250" x2="440" y2="250" marker-end="url(#dtcBlue)" />
<line x1="280" y1="250" x2="360" y2="111" marker-end="url(#dtcBlue)" />
<line x1="280" y1="250" x2="200" y2="111" marker-end="url(#dtcBlue)" />
<line x1="280" y1="250" x2="120" y2="250" marker-end="url(#dtcBlue)" />
<line x1="280" y1="250" x2="200" y2="389" marker-end="url(#dtcBlue)" />
<line x1="280" y1="250" x2="360" y2="389" marker-end="url(#dtcBlue)" />
</g>
<circle cx="280" cy="250" r="4" fill="#111111" />
<g font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f4e79">
<text x="446" y="254">V1 (100)</text>
<text x="366" y="108">V2 (110)</text>
<text x="196" y="106" text-anchor="end">V3 (010)</text>
<text x="114" y="254" text-anchor="end">V4 (011)</text>
<text x="196" y="406" text-anchor="end">V5 (001)</text>
<text x="366" y="406">V6 (101)</text>
</g>
<g font-family="sans-serif" font-size="12" fill="#333333" text-anchor="middle">
<text x="380" y="214">S1</text>
<text x="280" y="146">S2</text>
<text x="180" y="214">S3</text>
<text x="180" y="296">S4</text>
<text x="280" y="360">S5</text>
<text x="380" y="296">S6</text>
</g>
<line x1="280" y1="250" x2="352" y2="152" stroke="#c0392b" stroke-width="2.5" marker-end="url(#dtcRed)" />
<text x="358" y="150" font-family="sans-serif" font-size="13" font-weight="bold" fill="#c0392b">psi_s</text>
<text x="280" y="452" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Sectors S1..S6 are centered on the vector directions in this drawing (convention varies by author).</text>
<text x="280" y="468" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Dashed circle: flux magnitude reference. Red arrow: stator flux vector.</text>
</svg>

### Classical Switching-Table DTC (ST-DTC)

#### Comparator Logic

Three quantities feed the table:

- **Flux error status** $d_\psi \in \{0, 1\}$: 1 means "increase flux", 0 means "decrease flux". Two-level hysteresis of half-band $h_\psi$ around $|\psi_s|^*$.
- **Torque error status** $d_T \in \{1, 0, -1\}$: three-level hysteresis with half-band $h_T$. +1 means "increase torque", 0 means "hold torque" (apply a zero vector), $-1$ means "decrease torque". Some implementations use two-level torque hysteresis, which removes the zero-vector option and changes ripple.
- **Flux sector** $N \in \{1,\dots,6\}$ from the angle of the estimated stator flux.

#### Selection Principle

With the flux vector in sector $N$ (centered on $V_N$ in this convention), the effects of the available vectors are:

| Vector | Effect on $|\psi_s|$ | Effect on torque (flux rotating counter-clockwise) |

|---|---|---|

| $V_{N}$ | Increase (radial, in phase) | Small effect |

| $V_{N+1}$ | Increase | Increase |

| $V_{N+2}$ | Decrease | Increase |

| $V_{N-2}$ | Decrease | Decrease |

| $V_{N-1}$ | Increase | Decrease |

| $V_{N+3}$ | Decrease (radial, opposite) | Small effect |

| $V_0$, $V_7$ | Approximately hold | Decrease (rotor catches up) |

The classical Takahashi table for counter-clockwise flux rotation, with sectors centered on $V_N$ in the convention where $V_{N+1}$ leads:

| $d_\psi$ | $d_T$ | S1 | S2 | S3 | S4 | S5 | S6 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 1 | $V_2$ | $V_3$ | $V_4$ | $V_5$ | $V_6$ | $V_1$ |
| 1 | 0 | $V_0$ | $V_7$ | $V_0$ | $V_7$ | $V_0$ | $V_7$ |
| 1 | −1 | $V_6$ | $V_1$ | $V_2$ | $V_3$ | $V_4$ | $V_5$ |
| 0 | 1 | $V_3$ | $V_4$ | $V_5$ | $V_6$ | $V_1$ | $V_2$ |
| 0 | 0 | $V_7$ | $V_0$ | $V_7$ | $V_0$ | $V_7$ | $V_0$ |
| 0 | −1 | $V_5$ | $V_6$ | $V_1$ | $V_2$ | $V_3$ | $V_4$ |

The pattern is: torque up with flux up uses $V_{N+1}$, torque up with flux down uses $V_{N+2}$, torque down with flux up uses $V_{N-1}$, torque down with flux down uses $V_{N-2}$, and the zero vector alternates between $V_0$ and $V_7$ from sector to sector so that only one inverter leg switches per transition. This table is valid for the sector convention stated above. If sectors are instead defined with boundaries on the vector directions (for example, sector 1 from −30° to +30° in one form versus 0° to 60° in another), the vector indices shift accordingly, so verify the table with a simulation before use.

**Key Points**

- The basic table needs only **6 sector lookups and 2 to 3 comparators**, so it runs on very modest hardware, with control periods on the order of 10 to 50 µs.
- Direction reversal (negative speed) requires a mirrored table or logic that inverts the roles of $V_{N+1}$ and $V_{N-1}$.
- The zero-vector selection rule minimizes the number of switchings per state change.

### Stator Flux and Torque Estimation

The estimator is the most critical part of a DTC drive because its accuracy directly limits control accuracy.

#### Voltage Model

Reconstruct the stator voltage from the DC-link voltage and switching states, and integrate:

$$\hat{\psi}_{s\alpha} = \int\left(v_{s\alpha} - R_s\,i_{s\alpha}\right)dt,\qquad \hat{\psi}_{s\beta} = \int\left(v_{s\beta} - R_s\,i_{s\beta}\right)dt$$

with

$$v_{s\alpha} = \tfrac{2}{3}V_{dc}\left(S_a - \tfrac{1}{2}(S_b + S_c)\right),\qquad v_{s\beta} = \tfrac{1}{\sqrt{3}}V_{dc}\,(S_b - S_c)$$

Then:

$$|\hat{\psi}_s| = \sqrt{\hat{\psi}_{s\alpha}^2 + \hat{\psi}_{s\beta}^2}, \qquad \hat{\theta}_\psi = \mathrm{atan2}\!\left(\hat{\psi}_{s\beta},\ \hat{\psi}_{s\alpha}\right)$$



$$\hat{T}_e = \tfrac{3}{2}\,p\left(\hat{\psi}_{s\alpha}\,i_{s\beta} - \hat{\psi}_{s\beta}\,i_{s\alpha}\right)$$

The voltage model requires only $R_s$, the measured $V_{dc}$, the switching states, and the phase currents. No speed sensor is needed, which is why DTC is naturally suited to sensorless operation.

#### Problems of Pure Integration

| Problem | Cause | Consequence |
| --- | --- | --- |
| DC drift and offset | Sensor offset, dead-time voltage error, ADC offset integrated without bound | Flux trajectory shifts off-center, distorted flux and torque estimates |
| Initial condition | Unknown initial flux | Permanent DC offset in the estimated flux |
| $R_s$ error | Temperature change (about +0.39%/°C for copper) | Flux magnitude error at low speed, torque error |
| Voltage error | Dead time, device drops, $V_{dc}$ measurement error | Low-speed estimation errors, dominant near zero speed |
| Discretization | Forward-Euler approximation | Phase and amplitude error at high frequency |

#### Improved Estimators

- **Low-pass filter (LPF) replacing the integrator**: $\hat\psi = (v - R_s i)/(s + \omega_c)$. It removes DC drift but adds magnitude and phase errors below and near $\omega_c$, which must be compensated (programmable cascaded LPFs, or a compensator that restores magnitude and phase).
- **Modified integrator with feedback (drift compensation)**: a high-pass-like feedback of the flux offset estimate or of the flux magnitude error removes the DC component while preserving the fundamental.
- **Current model or hybrid (voltage-current) model**: at low speed, blend a current-based flux model (using rotor speed or position, and inductances) with the voltage model at high speed through a crossover filter, as in a **Gopinath observer** or a **Luenberger/adaptive observer**. This needs rotor position or speed and more machine parameters.
- **Extended Kalman filter** or **sliding-mode observer**: online estimation of flux, speed, and possibly $R_s$, at higher computational cost.
- **Online $R_s$ estimation**: use a thermal model, a thermistor measurement, or an adaptation law driven by the flux-magnitude error.

**Example: Stator Flux Estimator with Drift-Rejecting LPF (C)**

```c
#include <math.h>

typedef struct {
    float Rs;            /* stator resistance estimate [ohm]        */
    float Ts;            /* control period [s]                      */
    float wc;            /* LPF cut-off [rad/s], e.g. 2*pi*1.0      */
    float psi_a, psi_b;  /* estimated stator flux [Wb]              */
    float p;             /* pole pairs                               */
} flux_est_t;

/* Inputs: measured currents [A], reconstructed voltages [V] (alpha-beta)
   Outputs: flux magnitude, flux angle, electromagnetic torque         */
void flux_est_step(flux_est_t *e, float va, float vb, float ia, float ib,
                   float *psi_mag, float *psi_ang, float *torque)
{
    /* dpsi/dt = v - Rs*i - wc*psi   (LPF form, backward-Euler friendly) */
    float da = va - e->Rs * ia - e->wc * e->psi_a;
    float db = vb - e->Rs * ib - e->wc * e->psi_b;
    e->psi_a += da * e->Ts;
    e->psi_b += db * e->Ts;

    *psi_mag = sqrtf(e->psi_a * e->psi_a + e->psi_b * e->psi_b);
    *psi_ang = atan2f(e->psi_b, e->psi_a);
    *torque  = 1.5f * e->p * (e->psi_a * ib - e->psi_b * ia);
}
```

Notes:

- The pure-LPF form underestimates the flux magnitude and lags in phase near $\omega_c$, so the cut-off is set well below the lowest operating frequency, and compensation or a hybrid model is used for operation near zero speed.
- The measured currents must be sampled synchronously with the switching state that generated the voltage. The reconstructed voltage should use the **state applied during the previous period** (one-sample delay), and dead-time compensation improves low-speed accuracy.

### Torque Ripple, Switching Frequency, and Hysteresis Design

In basic DTC the switching is determined by hysteresis crossings, not by a fixed clock. The consequences are:

- **Variable switching frequency**, dependent on the bandwidth of the comparators, the motor inductance, the speed, the DC-link voltage, and the operating point.
- **Torque ripple** bounded approximately by the torque hysteresis band, but larger when the sampling period is long relative to the torque slope, because the vector is held for the whole period even after the band is crossed.
- **Current and flux ripple** related to the flux band and the sampling time.

For a digital implementation with control period $T_s$, the torque change during one period under vector $V_k$ is approximately $\Delta T \approx \dot{T}_k\,T_s$. The torque slope is of the order:

$$\dot{T}_k \sim \frac{3}{2}\,p\,\frac{\left|\psi_r\right|}{\sigma L_s L_r}\,L_m\,\left|V_k\right|\,\cos(\cdot) \;-\; (\text{back-EMF and resistive terms})$$

The exact expression depends on machine parameters and the angle between the vector and the rotor flux, so it must be computed numerically from the machine model.

**Guidelines:**

| Design parameter | Effect of a smaller value | Effect of a larger value |
| --- | --- | --- |
| Torque band $h_T$ | Lower torque ripple, higher switching frequency | Higher ripple, lower switching frequency |
| Flux band $h_\psi$ | Lower flux ripple and current distortion, more switching | More current distortion, lower switching frequency |
| Control period $T_s$ | Bands are met closely and ripple is reduced | Overshoot beyond band, higher ripple |

Sampling periods of 10 to 50 µs (20 to 100 kHz) are typical in fast-digital DTC to keep ripple acceptable [Inference: depends on hardware and motor inductance]. The average switching frequency is often only a fraction of the sampling frequency.

**Key Points**

- The 3-level torque comparator, with zero vectors selected inside the band, lowers the average switching frequency and the torque ripple relative to a 2-level comparator.
- Because each leg switches at most once per vector change, but the instants are not synchronized, the harmonic spectrum is broadband, with no fixed carrier tones.

### DTC Variants

#### Overview

```mermaid
flowchart TD
    DTC["Direct Torque Control family"] --> ST["Classical switching-table DTC (Takahashi)"]
    DTC --> DSC["Direct Self Control (Depenbrock)"]
    DTC --> DTCSVM["DTC with space vector modulation (DTC-SVM)"]
    DTC --> PDTC["Predictive DTC / model predictive torque control"]
    DTC --> ANN["Fuzzy / neural / sliding-mode DTC"]
    DTC --> MDTC["Multilevel and multiphase DTC"]
    DTC --> CONST["Constant switching frequency DTC (duty ratio, dither)"]
    DTCSVM --> PIVEC["PI torque/flux controllers to voltage vector"]
    DTCSVM --> DB["Deadbeat torque and flux"]
    DTCSVM --> SMC["Sliding-mode SVM-DTC"]
    PDTC --> FCS["Finite-control-set MPC (cost function J)"]
    PDTC --> DUTY["Duty-cycle-optimized predictive DTC"]
```

#### Comparison

| Variant | Modulator | Switching frequency | Torque ripple | Complexity | Typical use |
| --- | --- | --- | --- | --- | --- |
| Classical ST-DTC | None (hysteresis) | Variable | Higher | Very low | Fast torque, cost-sensitive, heavy duty |
| DSC (Depenbrock) | None, hexagonal flux path | Very low (few hundred Hz) | Higher, low-order harmonics | Low | Traction, high-power, low-$f_{sw}$ |
| DTC with duty-ratio control | Zero/active vector duty inside a period | Fixed, per period | Lower | Medium | General industrial |
| DTC-SVM | SVPWM | Fixed | Low | Medium | Servo, precision drives |
| Predictive DTC (FCS) | Optional | Variable or fixed | Adjustable via cost function | High | Constraint handling, research and advanced drives |
| Fuzzy/neural/sliding-mode DTC | Various | Various | Reduced | High | Research, robustness to parameter change |

#### DTC with Space Vector Modulation (DTC-SVM)

DTC-SVM replaces the hysteresis comparators and table by controllers that compute a **reference voltage vector**, which is synthesized by SVPWM at a fixed switching frequency.

A common structure regulates the **torque error** through a PI controller that outputs the required **load-angle increment** $\Delta\delta$, then advances the stator flux vector reference:

$$\Delta\delta = K_{pT}\,e_T + K_{iT}\!\int e_T\,dt, \qquad e_T = T^* - \hat{T}_e$$



$$\vec{\psi}_s^{*}(k+1) = |\psi_s|^*\,e^{\,j(\hat{\theta}_\psi + \Delta\delta)}$$

The reference voltage vector that steers the flux from the estimated to the reference value in one period is:

$$\vec{v}_s^{*}(k) = \frac{\vec{\psi}_s^{*}(k+1) - \hat{\vec{\psi}}_s(k)}{T_s} + R_s\,\hat{\vec{i}}_s(k)$$

(**deadbeat flux control**). This vector is limited to the linear region $|\vec{v}_s^*| \le V_{dc}/\sqrt{3}$ and applied by SVPWM. The result is a fixed switching frequency, low ripple, and preserved fast torque response, at the price of a modulator and a torque PI whose tuning depends on the operating point [Inference: the load-angle path is nonlinear, and gain scheduling is sometimes used].

**Example: DTC-SVM Voltage Reference Computation (C)**

```c
#include <math.h>

typedef struct { float kp, ki, integ; } pi_t;

static float pi_run(pi_t *c, float err, float Ts)
{
    c->integ += c->ki * Ts * err;
    return c->kp * err + c->integ;
}

/* Inputs : estimated flux (psi_a, psi_b), currents (ia, ib),
            estimated torque Te_hat, references T_ref, psi_ref, period Ts
   Outputs: voltage reference v_alpha, v_beta [V] limited to vmax       */
void dtc_svm_step(pi_t *pi_T, float Te_hat, float T_ref, float psi_ref,
                  float psi_a, float psi_b, float ia, float ib,
                  float Rs, float Ts, float vmax,
                  float *v_alpha, float *v_beta)
{
    float d_delta = pi_run(pi_T, T_ref - Te_hat, Ts);   /* load angle step [rad] */
    /* clamp the load-angle step to keep operation in the stable region  */
    if (d_delta >  0.5f) d_delta =  0.5f;
    if (d_delta < -0.5f) d_delta = -0.5f;

    float theta = atan2f(psi_b, psi_a);
    float psi_ref_a = psi_ref * cosf(theta + d_delta);
    float psi_ref_b = psi_ref * sinf(theta + d_delta);

    /* deadbeat flux: v = (psi_ref - psi)/Ts + Rs*i */
    float va = (psi_ref_a - psi_a) / Ts + Rs * ia;
    float vb = (psi_ref_b - psi_b) / Ts + Rs * ib;

    /* circular voltage limiter */
    float m = sqrtf(va * va + vb * vb);
    if (m > vmax) { float k = vmax / m; va *= k; vb *= k; }
    *v_alpha = va;  *v_beta = vb;
}
```

Notes:

- Anti-windup is required on the torque PI when the load-angle clamp or the voltage limiter is active. It is omitted here for brevity.
- Because the voltage is applied in the following period, a one-step delay compensation of the flux estimate improves accuracy (predict $\hat\psi(k+1)$ using the previous applied voltage).

#### Predictive DTC (Finite-Control-Set Model Predictive Torque Control)

The controller predicts torque and flux for each admissible voltage vector one (or two) steps ahead and applies the one that minimizes a cost function:

$$J_k = \left(\frac{T^* - \hat{T}_e(k+1)}{T_{n}}\right)^2 + \lambda_\psi\left(\frac{|\psi_s|^* - |\hat{\psi}_s(k+1)|}{\psi_{n}}\right)^2 + \lambda_{sw}\,n_{sw}(k) + \text{constraints}$$

with $T_n$, $\psi_n$ normalization factors, $\lambda_\psi$ and $\lambda_{sw}$ weighting factors, and $n_{sw}$ the number of commutations. Prediction uses the discrete stator flux equation:

$$\hat{\vec{\psi}}_s(k+1) = \hat{\vec{\psi}}_s(k) + T_s\left(\vec{v}_s(k) - R_s\,\vec{i}_s(k)\right)$$

and a current or torque prediction from the machine model. One-step delay compensation is normally required: the vector chosen at step $k$ acts during $[k+1, k+2]$, so the prediction is made for $k+2$ from a state prediction at $k+1$.

- Handles constraints (current limit, switching count, neutral-point balance, common-mode voltage) directly in $J$.
- Produces variable switching frequency unless modulated (for example, applying the optimal vector for a computed duty fraction of the period).
- Weighting-factor tuning is largely empirical, and computation time can be significant [Inference: hardware- and horizon-dependent].

#### Direct Self Control (DSC)

In DSC, the stator flux vector is forced to follow a **hexagonal (or circular) path** by selecting the voltage vector purely on the flux position, with a zero vector applied for torque reduction. The switching frequency can be very low (for example, a few hundred Hz), suited to high-power drives with GTO/IGCT-class devices and to the top of the speed range where the inverter operates near six-step. The trade-off is low-order current harmonics and a flux path that is not circular, which affects torque ripple.

### Operation Across the Speed Range

| Speed region | Main behavior | Notes |
| --- | --- | --- |
| Very low speed and standstill | Voltage model is inaccurate ($R_s$, dead time, offsets), flux estimation is difficult | Needs a hybrid observer or current model, and often a speed or position sensor. Starting torque can be poor without care |
| Low to medium speed | Torque ripple is significant with basic DTC. Correct $R_s$ needed | $R_s$ adaptation and dead-time compensation are important |
| Base to high speed | Voltage vectors are large relative to the back-EMF, so torque control is fast. Ripple lower | Switching frequency decreases (approaching DSC-like behavior) |
| Field weakening | Flux reference reduced as $\psi^* \propto 1/\omega$ | Voltage limit is reached, torque capability limited accordingly |

**Flux reference generation.**

- Constant rated flux below base speed.
- Reduced flux above base speed: $|\psi_s|^* = |\psi_s|_{rated}\,\omega_{base}/\omega$.
- **Flux optimization** at partial load reduces losses, using the loss-minimizing flux for the torque level (for the induction motor, lower flux at light load reduces iron loss).

**PMSM specifics.**

- Initial rotor position is required to align the stator flux and rotor magnet flux at start-up. Otherwise the flux may be driven to the wrong direction and produce a wrong-signed torque. Pulse-based position detection or a short alignment vector is used.
- For interior PMSM, the **MTPA relation** between torque and stator flux magnitude is implemented as a lookup or an analytic relation that generates $|\psi_s|^*$ from $T^*$, so the drive operates at maximum torque per ampere below base speed.
- The torque equation must use the saliency term. In terms of stator flux and load angle, for an interior machine:

$$T_e = \frac{3}{2}\,p\,\frac{\psi_s}{L_d L_q}\left[\psi_{PM}\,L_q\sin\delta - \tfrac{1}{2}\,\psi_s\,(L_q - L_d)\sin 2\delta\right]$$

### Comparison of DTC and FOC

| Aspect | FOC | Classical DTC | DTC-SVM |
| --- | --- | --- | --- |
| Controlled quantities | $i_d$, $i_q$ (then torque and flux indirectly) | Torque and stator flux magnitude directly | Torque and stator flux via voltage vector |
| Current controllers | Yes (PI, in $dq$) | No | Optional (not needed for the core loop) |
| Modulator | SVPWM or carrier PWM | None | SVPWM |
| Coordinate transform | Clarke, Park with rotor or flux angle | Clarke only, stator flux angle | Clarke and stator-frame vectors |
| Parameters needed | $R_s$, $L$, $\psi_{PM}$ or $\tau_r$, $L_m$ | Mainly $R_s$ | $R_s$, plus load-angle gains |
| Dynamic torque response | Fast, limited by current-loop bandwidth | Very fast (limited by DC-link voltage and sampling) | Fast |
| Steady-state torque ripple | Low | Higher | Low |
| Switching frequency | Fixed | Variable | Fixed |
| Current harmonics and acoustic noise | Tonal at carrier | Broadband | Tonal at carrier |
| Sensitivity to parameter variation | Medium to high | Lower (but estimator sensitive at low speed) | Medium |
| Handling of current limit | Explicit (limit $i_q^*$ and $i_d^*$) | Indirect, requires added logic | Requires added logic |
| Sensorless suitability | Requires estimator | Natural fit | Natural fit |
| Computation | Medium | Low (table) to medium (estimator) | Medium |

Performance ordering depends strongly on tuning and implementation, so treat the table as a general tendency [Inference].

**Key Points**

- DTC has no explicit **current limiting** inside the loop, so overcurrent protection uses hardware trips and a torque-reference limiter based on the estimated flux and torque relationship.
- Both FOC and DTC can deliver comparable performance when well implemented. The choice is driven by ripple and noise requirements, switching-frequency limits, existing hardware, and the required robustness.

### Industrial Implementation Considerations

#### Real-Time Budget

A representative control cycle:

1. Sample phase currents and $V_{dc}$ synchronized to the switching instant.
2. Compute $\alpha\beta$ currents and voltages from switching states.
3. Update the flux and torque estimates.
4. Detect the sector, evaluate the hysteresis (or cost function).
5. Output the new switching state to the PWM hardware (or a GPIO/FPGA output stage).

Steps 2 to 5 are simple enough that a **fully FPGA-based** implementation can run with sub-microsecond loops [Inference: depends on the device], which is one reason DTC is popular in FPGA-based and high-performance implementations. On MCUs, a fixed-rate interrupt (for example, 20 to 50 kHz) is standard. Hysteresis comparison is done at that rate, so the effective band is the band plus the overshoot within one period.

#### Hardware Considerations

- **Minimum on and off times.** Because the switching state can change every period, enforce a minimum dwell (or a minimum time between changes on each leg) to protect devices and satisfy dead time.
- **Dead-time.** A voltage error of $\approx t_d V_{dc}/T_s$ per switching event distorts the reconstructed voltage, so a compensation based on the current polarity is used in the estimator.
- **DC-link measurement** is essential because the estimator depends on $V_{dc}$ directly. Use a fast, well-filtered channel.
- **Current sensing.** Simultaneous sampling of two or three phases, calibrated offsets, and anti-alias filtering are required. Errors in current offsets appear as flux drift and torque ripple.
- **Thermal derating.** Higher and irregular switching can raise device losses, so thermal models and derating are required.

#### Protection and Safety

- Hardware overcurrent and desaturation trips act independently of the control algorithm.
- Torque and flux references are rate-limited and bounded.
- **Estimator-health monitoring**: plausibility checks on flux magnitude, estimated speed, and the relation between $|\vec{v}_s|$, $|\vec{i}_s|$, and expected back-EMF. A diverging estimate triggers a controlled stop.
- **Safe Torque Off (STO)** is implemented in hardware independent of the DTC firmware, per IEC 61800-5-2. Any safety function that relies on speed or position information requires certified sensing or a certified estimator.

#### Acoustic Noise and EMC

Basic DTC spreads harmonic energy over a broad band, which avoids strong single tones but can produce a "hiss" and complicates output-filter design (sine or dv/dt filters need to handle a wide spectrum). Common-mode voltage steps occur at every leg transition, as in any two-level VSI. Mitigation follows standard drive practice (shielded cables, common-mode chokes, output filters), and DTC-SVM makes the spectrum more predictable.

### Simulation Example

**Example: Classical DTC of a PMSM (Python)**

The script implements the switching table above with a surface PMSM model in the stationary frame and forward-Euler integration. It is intended to illustrate structure. Torque, ripple, and switching counts depend on parameters, band values, and sample time, so run it to obtain numbers.

```python
import numpy as np

# ---- Motor and inverter (surface PMSM) ----
Rs, Ls, psi_pm, p = 0.5, 2e-3, 0.02, 4
J, B = 1.2e-4, 1e-5
Vdc = 300.0
Ts = 1 / 50_000                       # DTC sampling period [s]
h_T, h_psi = 0.05, 0.002              # torque band [N.m], flux band [Wb]
T_ref, psi_ref = 1.0, 0.03            # references
TL = 0.3                              # load torque [N.m]

# ---- Voltage vectors (alpha, beta), index 0..7 = states 000..111 ----
def vec(sa, sb, sc):
    va = (2 / 3) * Vdc * (sa - 0.5 * (sb + sc))
    vb = (1 / np.sqrt(3)) * Vdc * (sb - sc)
    return va, vb

# Active vectors V1..V6 with states 100,110,010,011,001,101; V0=000, V7=111
V = {1: vec(1,0,0), 2: vec(1,1,0), 3: vec(0,1,0),
     4: vec(0,1,1), 5: vec(0,0,1), 6: vec(1,0,1),
     0: vec(0,0,0), 7: vec(1,1,1)}

# Switching table [d_psi][d_T index][sector-1], d_T in {+1, 0, -1} -> {0,1,2}
def N(k): return ((k - 1) % 6) + 1
TABLE = {}
for s in range(1, 7):
    zero = 0 if s % 2 == 1 else 7
    TABLE[(1, +1, s)] = N(s + 1)
    TABLE[(1,  0, s)] = zero
    TABLE[(1, -1, s)] = N(s - 1)
    TABLE[(0, +1, s)] = N(s + 2)
    TABLE[(0,  0, s)] = 7 if zero == 0 else 0
    TABLE[(0, -1, s)] = N(s - 2)

def sector(theta):
    # sectors centered on V_N (V1 at 0 deg): S1 covers [-30, +30) deg
    return int(np.floor(((theta + np.pi / 6) % (2 * np.pi)) / (np.pi / 3))) + 1

# ---- State ----
psi_a, psi_b = psi_pm, 0.0            # initial stator flux (rotor at theta_e=0)
theta_e, wm = 0.0, 0.0
d_psi, d_T = 1, 0
n_sw, last_state = 0, None

log = []
for k in range(int(0.1 / Ts)):
    # Currents from flux (surface PMSM): i = (psi_s - psi_pm*e^{j theta}) / Ls
    ia = (psi_a - psi_pm * np.cos(theta_e)) / Ls
    ib = (psi_b - psi_pm * np.sin(theta_e)) / Ls

    # Estimates (ideal here; a real drive integrates v - Rs*i)
    psi_mag = np.hypot(psi_a, psi_b)
    Te = 1.5 * p * (psi_a * ib - psi_b * ia)
    sec = sector(np.arctan2(psi_b, psi_a))

    # Hysteresis comparators
    if psi_mag < psi_ref - h_psi: d_psi = 1
    elif psi_mag > psi_ref + h_psi: d_psi = 0
    e = T_ref - Te
    if   e >  h_T: d_T = +1
    elif e < -h_T: d_T = -1
    elif abs(e) < 0.5 * h_T: d_T = 0     # inside the inner band: zero vector

    state = TABLE[(d_psi, d_T, sec)]
    if state != last_state:
        n_sw += 1; last_state = state
    va, vb = V[state]

    # Plant update
    psi_a += (va - Rs * ia) * Ts
    psi_b += (vb - Rs * ib) * Ts
    Te_true = 1.5 * p * (psi_a * ib - psi_b * ia)
    wm += (Te_true - TL - B * wm) / J * Ts
    theta_e += p * wm * Ts

    log.append((k * Ts, Te, psi_mag, wm))

log = np.array(log)
tail = log[len(log) // 2:]
print(f"Mean torque (2nd half): {tail[:,1].mean():.3f} N.m")
print(f"Torque ripple pk-pk   : {tail[:,1].max() - tail[:,1].min():.3f} N.m")
print(f"Flux magnitude range  : {tail[:,2].min():.4f} .. {tail[:,2].max():.4f} Wb")
print(f"State changes / second: {n_sw / 0.1:.0f}")
```

Notes:

- The estimator is idealized. In a real drive the flux is obtained from $\int(v - R_s i)\,dt$ with the issues discussed above.
- The sector definition here places sector 1 around the $V_1$ direction (the "centered" convention used in the table). If the sector boundaries or the vector labeling are changed, the table entries must be changed too.
- Because the rotor angle and currents are derived from the state, sign conventions between the flux angle and the rotor angle must be kept consistent. A wrong rotation direction assumption yields the opposite torque effect for $V_{N+1}$ and $V_{N-1}$.
- The initial rotor position, the load, and the references determine whether the machine accelerates. Adjust $T_{ref}$ and $T_L$ for the scenario under study.

### Parameter Sensitivity and Commissioning

| Parameter | Role in DTC | Sensitivity | Handling |
| --- | --- | --- | --- |
| $R_s$ | Flux estimation (voltage model) | High at low speed | Thermistor/thermal model, online adaptation, identification at standstill |
| $V_{dc}$ | Voltage reconstruction | High at all speeds | Accurate, fast measurement, dead-time compensation |
| $L_s$, $L_d$, $L_q$, $\psi_{PM}$ | Current model, MTPA, load-angle relations, predictive variants | Low for classical ST-DTC, high for predictive and SVM variants | Identification, lookup tables for saturation |
| $p$ | Torque calculation | Direct scaling of estimated torque | Nameplate check |
| Comparator bands | Ripple and switching frequency | Design choice | Tune under load and speed variation |
| Sample time | Ripple, dynamic | Design choice | As short as the hardware permits |

**Commissioning steps.**

1. Verify sensor wiring, phase order, and DC-link scaling. Calibrate current offsets.
2. Measure or identify $R_s$ (DC test) and, for the current model or MPC variants, $L$ and $\psi_{PM}$.
3. Verify the estimator open loop (torque estimate vs. measured torque, flux magnitude constant at no load).
4. Establish rotation direction and the sign convention of the switching table using a low-torque test.
5. Enable torque control at low reference and increase gradually. Check that torque ripple, switching count, and temperature are within limits.
6. Tune bands and sample time for the required ripple versus switching-loss trade-off.
7. Tune the speed loop that generates the torque reference (a PI in the outer loop, with the torque loop treated as a fast inner loop).
8. Verify the field-weakening transition, low-speed limits, and fault reactions.

Warning: Incorrect sign conventions or sector definitions can drive the flux and torque in the wrong direction and cause runaway. Test with limited current, a mechanically safe setup, and a protected DC-link.

### Integration with the Speed Loop and Industry 4.0 Systems

DTC forms a fast torque loop that is wrapped by a speed PI (and a position loop where required):

$$T^* = K_{p\omega}(\omega^* - \omega) + K_{i\omega}\!\int(\omega^* - \omega)\,dt$$

with the torque command limited by the inverter current capability and the estimated relation between torque and current.

Industry 4.0 aspects:

- **Networked torque control.** Drives receive torque, speed, or position setpoints over EtherCAT (CiA 402 modes), PROFINET (PROFIdrive), or Ethernet/IP. The DTC loop runs locally at the 10 to 50 µs scale, unaffected by network jitter.
- **Diagnostics.** Estimated torque, flux, speed, DC-link voltage, average switching frequency, and estimator health are available for condition monitoring, energy tracking, and predictive maintenance (for example, torque signature analysis for bearings and load anomalies).
- **Digital twin and HIL.** A motor and inverter model synchronized with drive data supports virtual commissioning. Hardware-in-the-loop testing verifies estimator robustness for offset, parameter drift, and sensor faults.
- **Cybersecurity.** Access control and signed firmware for the controller and parameter sets follow IEC 62443 principles, because a modified band or table can silently degrade or destabilize the drive.
- **Application fit.** Heavy-duty positioning, hoists, cranes, and traction benefit from the rapid torque response and robustness. Applications with strict acoustic or EMI requirements often prefer DTC-SVM or FOC for their fixed switching frequency.

### Common Pitfalls and Troubleshooting

| Symptom | Likely causes | Checks and remedies |
| --- | --- | --- |
| High torque ripple | Bands too wide, sample time too long, two-level torque comparator, estimator noise | Reduce bands, shorten $T_s$, add the zero-vector (3-level) comparator, filter estimates, consider DTC-SVM or duty-ratio control |
| Excessive switching frequency and losses | Bands too narrow | Widen bands, use 3-level torque comparator, add minimum dwell time |
| Flux magnitude drifts or is off-center | Integration offset, current-sensor offset, dead-time error | Use a drift-compensated integrator or hybrid observer, calibrate offsets, compensate dead time |
| Poor low-speed torque | Wrong $R_s$, voltage errors dominate | Adapt $R_s$, compensate dead time, use a hybrid model, or add a speed sensor |
| Torque in the wrong direction or runaway | Wrong sector convention, wrong table for speed direction, sign error in torque estimate | Recheck the sector definition and table with simulation, verify signs at low torque |
| Difficulty starting from standstill | Flux initialization, unknown rotor position (PMSM) | Pre-fluxing (induction motor), initial position detection or alignment (PMSM) |
| Audible broadband noise | Variable switching frequency | Use DTC-SVM, dithering, or a constant-frequency variant |
| Overcurrent trips | No explicit current limit in the loop | Limit torque reference, lower flux, add current-limit logic, keep hardware trips |
| Instability at high speed | Sampling delay, saturation of voltage, incorrect field weakening | Delay compensation, correct flux reference, verify $V_{dc}$ |
| Estimated torque differs from measured | Wrong $p$, current gain error, $R_s$ error, sign convention | Verify against a torque transducer, recalibrate sensors |
| Behavior changes as the motor heats | $R_s$ and $\psi_{PM}$ drift | Thermal compensation and online estimation |

### Advanced Topics

- **Multilevel inverter DTC.** Three-level (NPC) and cascaded topologies offer more vectors, smaller flux steps, lower ripple, and additional objectives, such as neutral-point balancing, handled through redundant states.
- **Multiphase DTC.** Five- and six-phase machines require the control of extra subspaces (for example, $xy$) to limit circulating harmonic currents, so the vector selection is extended with a cost or table for those components.
- **Matrix converter DTC.** Direct AC-AC conversion uses its larger vector set to control torque, flux, and input power factor.
- **Sensorless DTC.** Speed estimation using MRAS, EKF, or sliding-mode observers built on the flux estimator, with attention to stability in the low-speed regenerating region.
- **Intelligent DTC.** Fuzzy logic, neural networks, and sliding-mode techniques replace hysteresis or the table to reduce ripple or parameter sensitivity, but they raise tuning and verification effort [Speculation: benefits over well-tuned DTC-SVM depend on the application].
- **Model predictive torque control with delay compensation** and multi-step horizons, including implementation on FPGAs for parallel cost evaluation.
- **Loss-minimizing and efficiency-optimizing flux control** for induction motors, and MTPA/MTPV strategies for interior PMSMs in stator-flux coordinates.

**Conclusion**

Direct Torque Control regulates torque and stator flux directly by choosing an inverter voltage vector from the flux position and the hysteresis status of the torque and flux errors, without current PI loops or, in its classical form, a PWM modulator. Its strengths are very fast torque dynamics, structural simplicity, low dependence on rotor parameters, and natural suitability for sensorless operation. Its weaknesses are a variable switching frequency, higher torque and current ripple, broadband acoustic noise, difficulty at very low speed (dominated by stator resistance and voltage-reconstruction errors), and the absence of an intrinsic current limit. Variants address these weaknesses: DTC-SVM and duty-ratio approaches obtain a fixed switching frequency with low ripple, predictive DTC handles constraints through a cost function, and Direct Self Control serves high-power, low-switching-frequency drives. Practical success depends on the flux estimator (drift handling, $R_s$ and dead-time compensation, hybrid observers), correct sector and table conventions, sufficiently fast sampling, and hardware protection. In Industry 4.0 plants, DTC-based drives act as fast, networked torque actuators that expose rich diagnostics to motion controllers and analytics platforms. Specific gains, band settings, and performance figures vary by motor, inverter, and application, so validate them by simulation and hardware tests.

**Related Topics**

- Field Oriented Control and its comparison with DTC
- Space Vector PWM and dead-time compensation
- Stator flux observers: voltage model, current model, Gopinath, Luenberger, EKF
- Sliding-mode and MRAS sensorless observers for AC drives
- Model predictive torque and flux control (FCS-MPC)
- DTC-SVM and deadbeat torque control
- Direct Self Control for high-power traction and medium-voltage drives
- Multilevel and multiphase machine DTC
- Field weakening, MTPA, and MTPV in stator-flux coordinates
- Induction motor and PMSM dynamic models
- Torque ripple reduction and constant-switching-frequency DTC
- Motor parameter identification and online resistance estimation
- Functional safety for drives (IEC 61800-5-2, STO)
- FPGA-based drive control and hardware-in-the-loop testing
- Condition monitoring and predictive maintenance using drive signals