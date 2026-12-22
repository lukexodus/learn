## State of Charge and State of Health Estimation


### Introduction

**State of Charge (SOC)** is the fraction of a cell's or pack's capacity that remains available for discharge. **State of Health (SOH)** is a measure of how far the battery has degraded relative to a reference condition, usually its new state. Neither quantity can be measured directly. Both are inferred from terminal voltage, current, and temperature, often with a model of the cell's behavior. In robotics and automation, SOC drives return-to-dock decisions, mission planning, and power derating. SOH drives fleet maintenance, pack replacement, and the capacity value the SOC estimator depends on.

The estimators are usually implemented inside a **Battery Management System (BMS)**, the embedded electronics and firmware that measure, protect, and report on a battery pack.

> Note: Numerical values, thresholds, update rates, and accuracy figures are illustrative engineering values. Real behavior varies with cell chemistry, sensor hardware, firmware implementation, calibration quality, and operating conditions. Consult cell datasheets and validate on the target hardware.

### Definitions and Conventions

#### State of Charge

$$SOC = \frac{Q_{rem}}{Q_{ref}}$$

where $Q_{rem}$ is the charge that can still be extracted under specified conditions and $Q_{ref}$ is a reference capacity. The choice of $Q_{ref}$ must be explicit:

| Convention | Reference Capacity | Behavior as the Cell Ages |
| --- | --- | --- |
| Absolute SOC | Rated (nominal) capacity $C_{nom}$ | Maximum reachable SOC falls below 100 % |
| Relative SOC | Present maximum capacity $C_{now}$ | Range remains 0–100 % |

Other conventions to fix before building an estimator:

- **Sign convention:** This reference uses positive current for discharge, so $i>0$ lowers SOC.
- **Usable window:** Many systems map a restricted voltage or SOC window (for example 10–90 %) to the displayed 0–100 % to extend life.
- **Reference conditions:** Capacity depends on temperature and current rate, so the reference temperature and rate (for example 25 °C, C/3) should be stated.
- **Cell-level vs. pack-level:** Pack SOC is a derived quantity built from per-cell states (see Pack-Level Considerations).

#### State of Health

| Definition | Formula | Notes |
| --- | --- | --- |
| Capacity-based | $SOH_C = \dfrac{C_{now}}{C_{ref}}$ | Most common, and it governs runtime |
| Resistance-based | $SOH_R = \dfrac{R_{EOL}-R_{now}}{R_{EOL}-R_{new}}$ | Governs power capability |
| Energy-based | $SOH_E = \dfrac{E_{now}}{E_{ref}}$ | Captures capacity and voltage effects |
| Power-based | $SOH_P = \dfrac{P_{max,now}}{P_{max,ref}}$ | Couples to State of Power |

End of life (EOL) is frequently declared at 80 % capacity or a doubling of internal resistance. These criteria are application-specific, not universal. A robot with sharp peak loads may retire a pack on resistance growth well before capacity reaches 80 %.

#### Related Quantities

- **State of Energy (SOE):** remaining energy relative to a reference energy, $SOE = E_{rem}/E_{ref}$.
- **State of Power (SOP):** maximum power the pack can source or sink over a horizon without violating voltage, current, or temperature limits.
- **Remaining Useful Life (RUL):** the number of cycles or amount of time until SOH crosses the EOL threshold.

### Why Estimation Is Hard

- **No direct sensor:** Charge inventory is hidden inside electrode particles, and only terminal quantities are observable.
- **Nonlinear, history-dependent voltage:** Terminal voltage depends on SOC, temperature, current, relaxation history, and hysteresis.
- **Flat voltage curves:** On chemistries such as Lithium Iron Phosphate (LFP), the open-circuit voltage changes only a few millivolts across a wide SOC range, so voltage carries little SOC information.
- **Sensor imperfection:** Current offset, gain error, and voltage quantization corrupt integration and model inputs.
- **Aging:** Capacity, resistance, and even the shape of the voltage curve change over the battery's life.
- **Temperature:** Capacity and resistance shift strongly with temperature, especially below 10 °C.
- **Embedded constraints:** The estimator must run in real time on a microcontroller, often in fixed-point or single-precision arithmetic.

**Open-Circuit Voltage (OCV)** is the equilibrium terminal voltage of a cell after current has stopped and internal relaxation has finished. The OCV–SOC relationship is the main voltage-to-charge bridge used by many estimators.

### Method Taxonomy

```mermaid
flowchart TD
    A[SOC and SOH Estimation] --> B[Direct Measurement Methods]
    A --> C[Model-Based Methods]
    A --> D[Data-Driven Methods]
    A --> E[Hybrid and Fusion Methods]
    B --> B1[Coulomb counting]
    B --> B2[OCV lookup after rest]
    B --> B3[Impedance and internal resistance]
    B --> B4[Full-cycle capacity test]
    C --> C1[Equivalent circuit model]
    C --> C2[Electrochemical reduced-order model]
    C1 --> C3[Kalman family: EKF, UKF, AEKF]
    C1 --> C4[Observers: Luenberger, sliding mode]
    C1 --> C5[Recursive least squares for parameters]
    C2 --> C6[Single particle model with observer]
    D --> D1[Feedforward and recurrent neural networks]
    D --> D2[Support vector regression]
    D --> D3[Gaussian process regression]
    D --> D4[Feature-based SOH from partial charge curves]
    E --> E1[Coulomb counting with OCV correction]
    E --> E2[Dual estimators for SOC and SOH]
    E --> E3[Neural network with Kalman filter]
```

### Measurement Chain and Error Budget

Estimator accuracy is bounded by sensor quality.

| Quantity | Typical Sensor | Dominant Error | Effect |
| --- | --- | --- | --- |
| Current | Shunt with amplifier, Hall, fluxgate | Offset, gain, drift | Integration drift in Coulomb counting |
| Cell voltage | AFE ADC | Accuracy, noise, reference drift | SOC error scaled by $1/(dOCV/dSOC)$ |
| Temperature | NTC thermistor | Placement, lag | Wrong capacity and resistance lookup |
| Time | MCU clock, RTC | Clock drift | Integration error, especially across sleep |

A constant current offset $i_{off}$ produces an SOC error that grows linearly with time:

$$\Delta SOC = \frac{i_{off}\, t}{3600\, C_n}$$

with $t$ in seconds and $C_n$ in ampere-hours.

**Example**

A 10 Ah pack has a 50 mA uncorrected current offset and runs for 10 hours:

- Accumulated charge error: $0.050 \times 10 = 0.5$ Ah
- SOC error: $0.5 / 10 = 5\ \%$

A pure Coulomb counter with this offset becomes useless within a working shift unless it is corrected by an anchoring event.

For voltage-based correction, SOC uncertainty from a voltage error $\delta V$ is approximately:

$$\delta SOC \approx \frac{\delta V}{dOCV/dSOC}$$

On an NMC curve with a slope near 0.8 V per unit SOC, a 5 mV error corresponds to roughly 0.6 % SOC. On an LFP plateau with a slope near 0.02 V per unit SOC, the same 5 mV error corresponds to about 25 % SOC. This is why LFP packs need special treatment.

### SOC Estimation Methods

#### Coulomb Counting

**Coulomb counting** (ampere-hour integration) tracks SOC by integrating measured current:

$$SOC(t) = SOC(t_0) - \frac{1}{C_n}\int_{t_0}^{t} \eta\, i(\tau)\, d\tau$$

The discrete form, with $C_n$ in Ah and $\Delta t$ in seconds:

$$SOC_k = SOC_{k-1} - \frac{\eta_k\, i_k\, \Delta t}{3600\, C_n}$$

where $\eta_k$ is the coulombic efficiency (1 during discharge, slightly below 1 during charge).

| Aspect | Characteristic |
| --- | --- |
| Strengths | Simple, cheap, responsive, works under any load |
| Weaknesses | Unbounded drift from offset and gain error, needs initial SOC, sensitive to wrong capacity |
| Fixes | Offset calibration at zero current, temperature-corrected capacity, periodic re-anchoring |

**Example**

```c
#include <stdint.h>

typedef struct {
    float    soc;        /* 0.0 .. 1.0                                  */
    float    cap_as;     /* capacity in ampere-seconds (Ah * 3600)      */
    float    eta_chg;    /* charge efficiency, e.g. 0.995               */
    float    offset_a;   /* calibrated current offset (A)               */
    uint32_t last_ms;
} CoulombCounter;

/* Current sign: positive = discharge. */
void cc_update(CoulombCounter *cc, float i_a, uint32_t now_ms)
{
    float dt  = (float)(now_ms - cc->last_ms) * 1.0e-3f;
    cc->last_ms = now_ms;

    float i   = i_a - cc->offset_a;
    float eta = (i < 0.0f) ? cc->eta_chg : 1.0f;

    cc->soc -= eta * i * dt / cc->cap_as;
    if (cc->soc > 1.0f) cc->soc = 1.0f;
    if (cc->soc < 0.0f) cc->soc = 0.0f;
}

/* Blend toward a trusted reference (rested OCV, end-of-charge, etc.). */
void cc_anchor(CoulombCounter *cc, float soc_ref, float weight)
{
    cc->soc += weight * (soc_ref - cc->soc);
}
```

The clamp hides integration error at the endpoints, so an estimator that clamps at 100 % or 0 % should treat those events as anchoring opportunities rather than silently continuing.

#### OCV Lookup

After the current has been near zero long enough for the cell to relax, terminal voltage approximates OCV, and SOC follows from an inverse lookup:

$$\widehat{SOC} = OCV^{-1}(V_{rest},\ T)$$

| Aspect | Characteristic |
| --- | --- |
| Strengths | Bounded error, no drift, good for initialization after rest |
| Weaknesses | Requires rest (minutes to hours depending on temperature, SOC, and chemistry), sensitive to hysteresis, ineffective on flat curves, curve shifts with aging |
| Use | Initialization at wake-up and periodic re-anchoring |

A common refinement is **relaxation extrapolation**: fit an exponential to the post-load voltage recovery and extrapolate to its asymptote, which shortens the required rest time.

#### Hysteresis

Some chemistries (LFP and silicon-graphite blends in particular) show different equilibrium voltages after charging versus discharging at the same SOC. A widely used one-state hysteresis model adds a state $h$ bounded in $[-1,1]$:

$$h_{k+1} = e^{-\left|\frac{\eta_k\, i_k\, \gamma\, \Delta t}{3600\, C_n}\right|} h_k + \left(1 - e^{-\left|\frac{\eta_k\, i_k\, \gamma\, \Delta t}{3600\, C_n}\right|}\right)\mathrm{sgn}(i_k)$$

with the modeled OCV becoming $OCV(SOC) + M\,h$, where $M$ is the maximum hysteresis voltage and $\gamma$ a decay-rate constant, both fitted from test data. Ignoring hysteresis introduces an SOC bias that depends on whether the cell was last charged or discharged.

#### Equivalent Circuit Model

An **Equivalent Circuit Model (ECM)** represents the cell as an OCV source in series with resistors and resistor-capacitor (RC) branches that mimic ohmic drop and diffusion dynamics.

| Model | Elements | Terminal Voltage |
| --- | --- | --- |
| Rint | $OCV$, $R_0$ | $V_t = OCV - i R_0$ |
| Thevenin (1RC) | $OCV$, $R_0$, $R_1 \parallel C_1$ | $V_t = OCV - iR_0 - V_1$ |
| 2RC | adds $R_2 \parallel C_2$ | $V_t = OCV - iR_0 - V_1 - V_2$ |

For the 1RC model, with $a = e^{-\Delta t/(R_1 C_1)}$:

$$V_{1,k} = a\, V_{1,k-1} + R_1 (1-a)\, i_{k-1}$$



$$V_{t,k} = OCV(SOC_k) - R_0\, i_k - V_{1,k}$$

All parameters are functions of SOC, temperature, current direction, and age. A temperature dependence is commonly captured by an Arrhenius form:

$$R(T) = R_{ref}\, \exp\!\left[\frac{E_a}{R_g}\left(\frac{1}{T} - \frac{1}{T_{ref}}\right)\right]$$

with $T$ in kelvin, $E_a$ an activation energy, and $R_g$ the gas constant. In practice, two-dimensional lookup tables over SOC and temperature are more common in firmware.

**Parameter identification** is typically done with a **Hybrid Pulse Power Characterization (HPPC)** test. This applies current pulses at a series of SOC levels separated by rests. $R_0$ comes from the instantaneous voltage step at pulse onset, and $R_1$, $C_1$ come from fitting the relaxation $V_1(t) = \Delta V_1 e^{-t/\tau}$ with $\tau = R_1 C_1$.

#### Extended Kalman Filter for SOC

An **Extended Kalman Filter (EKF)** is a recursive estimator for nonlinear systems. It linearizes the state and measurement equations around the current estimate and blends a model prediction with each new measurement according to their uncertainties.

State $x = [SOC,\ V_1]^T$, input $u=i$, measurement $z = V_t$.

Predict:

$$\hat{x}_{k|k-1} = f(\hat{x}_{k-1}, i_k), \qquad P_{k|k-1} = F P_{k-1} F^T + Q$$

with $F = \begin{bmatrix} 1 & 0 \\ 0 & a \end{bmatrix}$.

Update:

$$H = \left[\frac{\partial OCV}{\partial SOC},\ -1\right]$$



$$K_k = P_{k|k-1} H^T \left(H P_{k|k-1} H^T + R\right)^{-1}$$



$$\hat{x}_k = \hat{x}_{k|k-1} + K_k\left(z_k - h(\hat{x}_{k|k-1})\right), \qquad P_k = (I - K_k H) P_{k|k-1}$$

The filter's first entry $\partial OCV/\partial SOC$ is the observability measure: when it approaches zero (flat curve), voltage innovations barely move the SOC estimate.

The covariance also yields an uncertainty estimate, $\sigma_{SOC} = \sqrt{P_{k}[0,0]}$, which downstream planners can use.

**Example**

The following simulation compares an EKF started from a wrong initial SOC against a synthetic "true" cell with noisy, biased sensors.

```python
import numpy as np

SOC_TBL = np.linspace(0.0, 1.0, 11)
OCV_TBL = np.array([3.00, 3.45, 3.58, 3.65, 3.70, 3.76,
                    3.84, 3.92, 4.01, 4.10, 4.20])   # illustrative, not a specific cell

def ocv(soc):
    return float(np.interp(soc, SOC_TBL, OCV_TBL))

def docv(soc, eps=0.01):
    lo, hi = max(soc - eps, 0.0), min(soc + eps, 1.0)
    return (ocv(hi) - ocv(lo)) / (hi - lo)

class TrueCell:
    """1RC Thevenin cell used as ground truth. Current sign: + = discharge."""
    def __init__(self, cap_ah, r0, r1, c1, soc0):
        self.cap_as, self.r0, self.r1, self.c1 = cap_ah * 3600.0, r0, r1, c1
        self.soc, self.v1 = soc0, 0.0

    def step(self, i, dt):
        a = np.exp(-dt / (self.r1 * self.c1))
        self.soc = min(max(self.soc - i * dt / self.cap_as, 0.0), 1.0)
        self.v1 = a * self.v1 + self.r1 * (1.0 - a) * i
        return ocv(self.soc) - self.r0 * i - self.v1

class EkfSoc:
    def __init__(self, cap_ah, r0, r1, c1, dt, soc0):
        self.cap_as, self.r0, self.r1, self.dt = cap_ah * 3600.0, r0, r1, dt
        self.a = np.exp(-dt / (r1 * c1))
        self.x = np.array([soc0, 0.0])
        self.P = np.diag([0.2 ** 2, 0.01 ** 2])
        self.Q = np.diag([1e-10, 1e-6])
        self.R = np.array([[(3e-3) ** 2]])

    def step(self, i, v_meas):
        soc, v1 = self.x
        x_p = np.array([min(max(soc - i * self.dt / self.cap_as, 0.0), 1.0),
                        self.a * v1 + self.r1 * (1.0 - self.a) * i])
        F = np.array([[1.0, 0.0], [0.0, self.a]])
        P_p = F @ self.P @ F.T + self.Q

        H = np.array([[docv(x_p[0]), -1.0]])
        v_pred = ocv(x_p[0]) - self.r0 * i - x_p[1]
        S = H @ P_p @ H.T + self.R
        K = P_p @ H.T @ np.linalg.inv(S)
        self.x = x_p + (K * (v_meas - v_pred)).ravel()
        self.x[0] = min(max(self.x[0], 0.0), 1.0)
        self.P = (np.eye(2) - K @ H) @ P_p
        return float(self.x[0]), float(np.sqrt(self.P[0, 0]))

rng = np.random.default_rng(0)
dt, cap, r0, r1, c1 = 1.0, 10.0, 0.010, 0.008, 3000.0
cell = TrueCell(cap, r0, r1, c1, soc0=0.90)
ekf = EkfSoc(cap, r0, r1, c1, dt, soc0=0.50)      # deliberately wrong initial guess

errors = []
for k in range(3600):
    i_true = 10.0 if (k % 180) < 120 else 0.0      # 120 s load, 60 s rest
    v_true = cell.step(i_true, dt)
    i_meas = i_true + 0.05 + rng.normal(0.0, 0.02) # 50 mA bias, 20 mA noise
    v_meas = v_true + rng.normal(0.0, 0.003)
    soc_hat, sigma = ekf.step(i_meas, v_meas)
    errors.append(soc_hat - cell.soc)

print(f"true SOC {cell.soc:.3f}  est SOC {soc_hat:.3f}  sigma {sigma:.4f}")
print(f"RMSE (last half) {np.sqrt(np.mean(np.square(errors[1800:]))):.4f}")
```

**Output**

The script prints the final true and estimated SOC, the filter's reported standard deviation, and the RMSE over the second half of the run. The estimate is expected to converge from the 0.50 initial guess toward the true trajectory, and the voltage correction partially suppresses the injected current bias. Exact values vary with tuning, the random seed, and the model parameters.

#### Other Observers and Filters

| Method | Idea | Trade-off |
| --- | --- | --- |
| Unscented / Sigma-Point Kalman Filter | Propagates sample points instead of linearizing | Better on strong nonlinearity, higher compute |
| Adaptive EKF | Adapts $Q$ or $R$ online from innovation statistics | More robust to mis-tuning, more code |
| Luenberger observer | Fixed-gain correction | Cheap, no uncertainty output |
| Sliding-mode observer | Discontinuous correction term | Robust to model error, may chatter |
| $H_\infty$ filter | Minimizes worst-case estimation error | No noise statistics needed, conservative |
| Particle filter | Monte Carlo representation of the state distribution | Handles non-Gaussian cases, heavy compute |

#### Data-Driven Estimation

Data-driven methods learn a mapping from measurements (voltage, current, temperature, and windows of their history) to SOC without an explicit physical model.

- **Model families:** Feedforward networks, Long Short-Term Memory (LSTM) and Gated Recurrent Unit (GRU) networks, temporal convolutional networks, transformers, support vector regression, and Gaussian process regression.
- **Inputs:** Sliding windows of $V$, $I$, $T$, optionally with derived features such as average current or voltage slope.
- **Strengths:** They can capture hysteresis and temperature effects implicitly and need less manual parameterization.
- **Weaknesses:** They generalize poorly outside the training distribution (new temperatures, aged cells, different load profiles), offer limited interpretability, and require training data labeled with reliable ground-truth SOC. Quantization and memory limits complicate deployment on small MCUs.
- **Reported accuracy:** Published results often report RMSE in the low single-digit percent range on held-out data from the same cell type. Results depend heavily on dataset and protocol and are not directly comparable across papers [Unverified].
- **Public datasets:** Commonly used sources include the NASA Ames Prognostics battery data, CALCE, the Oxford battery degradation dataset, and the McMaster Panasonic 18650PF drive-cycle dataset.

A common pragmatic design feeds a neural network's SOC output into an EKF as a pseudo-measurement, or uses the network only to estimate model parameters.

#### Hybrid Fusion Architecture

Most production estimators combine methods:

1. Initialize from a rested OCV lookup, or from stored non-volatile SOC if the rest was too short.
2. Propagate with Coulomb counting during operation.
3. Correct with an ECM-based filter whenever the voltage slope is informative.
4. Anchor at known events (end of charge, end of discharge, long rest).

#### Method Comparison

| Method | Accuracy Potential | Compute | Drift | Needs Model | Handles Flat OCV |
| --- | --- | --- | --- | --- | --- |
| Coulomb counting | Medium (short term) | Very low | Yes | No | Yes |
| OCV lookup | High (at rest) | Very low | No | OCV curve | Poor |
| ECM with EKF | High | Medium | Bounded | Yes | Poor to fair |
| Data-driven | High (in distribution) | Medium to high | Model-dependent | No | Fair |
| Hybrid | High | Medium | Bounded | Yes | Fair |

Well-tuned ECM-based systems are often quoted at a few percent SOC error, but any specific figure depends on the cell, the sensors, and the duty cycle [Unverified].

### Chemistry-Specific Considerations

| Chemistry | OCV Curve Shape | SOC Estimation Implication |
| --- | --- | --- |
| NMC / NCA | Monotonic, moderate slope | Voltage-based correction works well |
| LFP | Long flat plateau, steep at both ends | Voltage correction weak mid-range, rely on Coulomb counting with anchoring at steep regions |
| LTO | Relatively flat across much of the range | Similar to LFP, needs careful current sensing |
| Silicon-graphite blends | Sloped, with notable hysteresis | Hysteresis modeling important |

For LFP packs, typical practice includes:

- High-quality current sensing with online offset calibration
- Anchoring at the steep voltage regions near full and near empty
- A hysteresis model
- Periodic full-charge calibration
- Reporting a wider SOC uncertainty in the plateau region

### Pack-Level Considerations

A pack of $N$ series cells has a SOC for each cell. The weakest cell bounds the discharge capacity and the most charged cell bounds charge acceptance:

$$SOC_{dis} = \min_j SOC_j, \qquad \text{charge headroom} = 1 - \max_j SOC_j$$

| Approach | Description | Trade-off |
| --- | --- | --- |
| Single estimator on average or representative cell | One filter instance for the pack | Cheap, hides imbalance |
| Per-cell estimators | One estimator per cell | Accurate, compute and memory scale with cell count |
| Hybrid | Full filter on a few reference cells plus Coulomb counting with offsets for the rest | Compromise |

For parallel cell groups, current distribution is not directly measured per cell, so the group is typically treated as one lumped cell.

### Initialization, Anchoring, and Edge Cases

```mermaid
stateDiagram-v2
    [*] --> Wake
    Wake --> LoadStored: Read non-volatile SOC, capacity, resistance
    LoadStored --> RestCheck: Evaluate rest duration and current
    RestCheck --> OcvInit: Rested long enough
    RestCheck --> Propagate: Not rested, use stored SOC plus sleep-drain correction
    OcvInit --> Propagate: SOC set from OCV lookup
    Propagate --> Propagate: Coulomb counting and filter update
    Propagate --> Anchor: Anchor event detected
    Anchor --> Propagate: SOC blended toward reference
    Propagate --> Save: Shutdown or sleep request
    Save --> [*]: Persist SOC, capacity, resistance, counters
```

| Event | Action |
| --- | --- |
| Wake after long rest | Initialize from OCV lookup, with temperature compensation |
| Wake after short rest | Use stored SOC, adjusted for sleep-current drain using the real-time clock |
| Charge termination (CV taper current below threshold at maximum voltage) | Anchor SOC to full, and optionally update capacity |
| Cell reaches minimum voltage under light load | Anchor SOC to empty |
| Sensor plausibility failure | Freeze or degrade to Coulomb counting, flag reduced confidence |
| Temperature outside model range | Widen uncertainty, restrict anchoring |
| Storage or shutdown | Persist state to non-volatile memory before power loss |

For sleep-period drain, the correction is:

$$\Delta SOC_{sleep} = -\frac{I_{sleep}\, t_{sleep}}{3600\, C_n}$$

Anchoring should blend toward the reference with a bounded rate rather than jump, since abrupt SOC changes are visible to users and planners. A slew-rate limit on the published SOC (separate from the internal estimate) prevents the displayed value from jumping while the internal state corrects.

### SOH Estimation Methods

#### Degradation Mechanisms

| Mechanism | Description | Primary Effect |
| --- | --- | --- |
| Solid Electrolyte Interphase (SEI) growth | A passivation layer on the anode thickens, consuming lithium | Capacity loss, resistance rise |
| Lithium plating | Metallic lithium deposits on the anode, typically at low temperature or high charge rate | Capacity loss, safety risk |
| Loss of Lithium Inventory (LLI) | Cyclable lithium consumed by side reactions | Capacity loss |
| Loss of Active Material (LAM) | Electrode particles crack or become isolated | Capacity loss, shape change |
| Contact and current-collector degradation | Loss of electrical contact | Resistance rise |

Stress factors include high temperature, long storage at high SOC, high charge and discharge rates, deep cycles, and charging below freezing. Aging is usually split into **calendar aging** (time-driven) and **cycle aging** (throughput-driven).

A commonly used semi-empirical capacity-loss form combines an Arrhenius temperature term with a power law in charge throughput:

$$Q_{loss} = B\, \exp\!\left(\frac{-E_a + \alpha\, C_{rate}}{R_g T}\right) (Ah)^{z}$$

where $Ah$ is the cumulative charge throughput and $B$, $E_a$, $\alpha$, $z$ are fitted per cell type and protocol. Coefficients do not transfer between cells without refitting.

#### Direct Capacity Test

A full, slow discharge from 100 % to 0 % at a reference rate and temperature gives the most reliable capacity measurement. It is used as a laboratory reference, and is rarely practical onboard a working robot, except during scheduled maintenance.

#### Anchored Capacity Estimation

Between two reliable SOC anchors (for example rested OCV points), the integrated charge gives a capacity estimate:

$$\hat{C}_{now} = \frac{\int_{t_1}^{t_2} i\, dt}{3600\,(SOC_1 - SOC_2)}$$

**Example**

A cell is anchored at $SOC_1=90\ \%$ by rested OCV, discharged, and anchored at $SOC_2=20\ \%$. The integrated discharge is 6.65 Ah, and $C_{ref}=10$ Ah:

- $\hat{C}_{now} = 6.65 / 0.70 = 9.5$ Ah
- $SOH_C = 9.5 / 10 = 95\ \%$

Sensitivity: if each anchor is uncertain by ±1 % SOC, the SOC span is uncertain by up to ±2 %, giving a relative capacity error of about $2/70 \approx 2.9\ \%$. A wider SOC span shrinks this error, so capacity updates should require a minimum span.

#### Resistance Estimation

The ohmic resistance follows from a current step:

$$R_0 \approx \frac{\Delta V}{\Delta I}$$

measured over a short window (milliseconds to about a second) before diffusion dynamics dominate.

**Example**

A discharge step from 0 A to 20 A drops the terminal voltage instantly from 3.95 V to 3.91 V:

- $R_0 = 0.04 / 20 = 2.0$ mΩ
- With $R_{new}=2.0$ mΩ and $R_{EOL}=4.0$ mΩ, a later measurement of $R_{now}=2.6$ mΩ gives $SOH_R = (4.0-2.6)/(4.0-2.0) = 70\ \%$

Resistance depends on temperature and SOC, so comparisons must be normalized to a reference condition using the stored model.

#### Recursive Least Squares for Online Parameters

**Recursive Least Squares (RLS)** updates parameter estimates sample by sample, with a forgetting factor $\lambda<1$ so that recent data weighs more. For the 1RC ECM, define $y_k = V_{t,k} - OCV(SOC_k)$. The discrete model has the ARX form:

$$y_k = a\, y_{k-1} - R_0\, i_k + \left(a R_0 - R_1(1-a)\right) i_{k-1}$$

With regressor $\phi_k = [y_{k-1},\ i_k,\ i_{k-1}]^T$ and parameters $\theta = [a,\ -R_0,\ aR_0 - R_1(1-a)]^T$, the RLS update is:

$$K_k = \frac{P_{k-1}\phi_k}{\lambda + \phi_k^T P_{k-1}\phi_k}, \qquad \hat{\theta}_k = \hat{\theta}_{k-1} + K_k\left(y_k - \phi_k^T\hat{\theta}_{k-1}\right)$$



$$P_k = \frac{1}{\lambda}\left(P_{k-1} - K_k \phi_k^T P_{k-1}\right)$$

The circuit parameters are recovered as $R_0=-\theta_2$, $R_1=(aR_0-\theta_3)/(1-a)$, $\tau=-\Delta t/\ln a$, and $C_1=\tau/R_1$.

**Example**

```python
import numpy as np

class RLS:
    def __init__(self, n, lam=0.999, p0=1e3):
        self.theta = np.zeros(n)
        self.P = np.eye(n) * p0
        self.lam = lam

    def update(self, phi, y):
        phi = np.asarray(phi, dtype=float)
        Pphi = self.P @ phi
        k = Pphi / (self.lam + phi @ Pphi)
        self.theta = self.theta + k * (y - phi @ self.theta)
        self.P = (self.P - np.outer(k, Pphi)) / self.lam
        return self.theta

def ecm_params(theta, dt):
    a, m_r0, c3 = theta
    if not (0.0 < a < 1.0):
        return None
    r0 = -m_r0
    r1 = (a * r0 - c3) / (1.0 - a)
    if r1 <= 0.0:
        return None
    tau = -dt / np.log(a)
    return r0, r1, tau / r1

def run_rls(i_seq, v_seq, soc_seq, ocv_fn, dt, di_min=0.5):
    """Feed measured sequences; update only when excitation is sufficient."""
    est = RLS(3)
    y_prev = v_seq[0] - ocv_fn(soc_seq[0])
    for k in range(1, len(i_seq)):
        y = v_seq[k] - ocv_fn(soc_seq[k])
        if abs(i_seq[k] - i_seq[k - 1]) >= di_min:     # persistent-excitation gate
            est.update([y_prev, i_seq[k], i_seq[k - 1]], y)
        y_prev = y
    return ecm_params(est.theta, dt)
```

Parameter estimates are only meaningful under sufficient excitation (current changes), and errors in the OCV model bias the result. In practice, updates are gated and results are sanity-checked against plausible ranges before being accepted.

#### Incremental Capacity and Differential Voltage Analysis

**Incremental Capacity Analysis (ICA)** plots $dQ/dV$ versus $V$ during a slow constant-current charge or discharge. Peaks correspond to phase transitions in the electrodes. As the cell ages, peaks shift, shrink, or broaden, and peak height and position correlate with LLI and LAM. **Differential Voltage Analysis (DVA)** is the inverse, $dV/dQ$ versus $Q$.

**Example**

```python
import numpy as np
from scipy.signal import savgol_filter

def incremental_capacity(v, q, dv=0.005, window=21, poly=3):
    """v: voltage (V) during constant-current charge, q: cumulative charge (Ah).
    Returns voltage grid and dQ/dV (Ah/V)."""
    v = np.maximum.accumulate(np.asarray(v, dtype=float))   # enforce monotonic voltage
    q = np.asarray(q, dtype=float)
    v_u, idx = np.unique(v, return_index=True)
    q_u = q[idx]
    grid = np.arange(v_u[0], v_u[-1], dv)
    q_grid = np.interp(grid, v_u, q_u)
    if window >= len(grid):
        window = len(grid) - (1 - len(grid) % 2)            # largest valid odd window
    q_smooth = savgol_filter(q_grid, window, poly)
    return grid, np.gradient(q_smooth, dv)

def peak_features(grid, ic):
    k = int(np.argmax(ic))
    return float(grid[k]), float(ic[k])                     # peak position (V), height (Ah/V)
```

ICA requires low current, stable temperature, and heavy smoothing because differentiation amplifies noise. It is most practical for partial charges at a dock with controlled conditions, and less so for arbitrary robot duty.

#### Electrochemical Impedance Spectroscopy

**Electrochemical Impedance Spectroscopy (EIS)** measures impedance across a frequency sweep and is a powerful laboratory tool for separating ohmic, charge-transfer, and diffusion contributions. Onboard EIS needs injection hardware and is uncommon in production robots. Simplified single-frequency or pulse-based impedance checks are more common.

#### Joint and Dual Estimation

Because capacity changes over hundreds of cycles while SOC changes within minutes, SOC and SOH are estimated at different time scales.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" width="900" height="480" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Dual Time-Scale SOC and SOH Estimator (svg_diagram)</title>
<rect x="0" y="0" width="900" height="480" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Dual Time-Scale SOC and SOH Estimator (svg_diagram)</text>
<rect x="30" y="170" width="170" height="120" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="115" y="200" text-anchor="middle" font-weight="bold" fill="#111111">Measurements</text>
<text x="115" y="225" text-anchor="middle" font-size="11" fill="#333333">Cell voltage V</text>
<text x="115" y="245" text-anchor="middle" font-size="11" fill="#333333">Pack current I</text>
<text x="115" y="265" text-anchor="middle" font-size="11" fill="#333333">Temperature T</text>
<rect x="270" y="70" width="280" height="140" rx="6" fill="#e9f6ee" stroke="#2f6b45" stroke-width="1.5" />
<text x="410" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Fast Loop (10 ms to 1 s)</text>
<text x="410" y="128" text-anchor="middle" fill="#111111">SOC Estimator</text>
<text x="410" y="152" text-anchor="middle" font-size="11" fill="#333333">Coulomb counting + ECM + EKF</text>
<text x="410" y="172" text-anchor="middle" font-size="11" fill="#333333">OCV anchoring, hysteresis</text>
<text x="410" y="192" text-anchor="middle" font-size="11" fill="#333333">Output: SOC and sigma</text>
<rect x="270" y="270" width="280" height="140" rx="6" fill="#fff6e5" stroke="#9a6a00" stroke-width="1.5" />
<text x="410" y="298" text-anchor="middle" font-weight="bold" fill="#111111">Slow Loop (minutes to cycles)</text>
<text x="410" y="328" text-anchor="middle" fill="#111111">SOH Estimator</text>
<text x="410" y="352" text-anchor="middle" font-size="11" fill="#333333">Capacity between anchors, RLS, ICA</text>
<text x="410" y="372" text-anchor="middle" font-size="11" fill="#333333">Quality gating and smoothing</text>
<text x="410" y="392" text-anchor="middle" font-size="11" fill="#333333">Output: C_now, R_now, SOH</text>
<rect x="640" y="70" width="230" height="340" rx="6" fill="#fdecec" stroke="#8a1c1c" stroke-width="1.5" />
<text x="755" y="98" text-anchor="middle" font-weight="bold" fill="#111111">BMS and Robot Outputs</text>
<text x="755" y="140" text-anchor="middle" font-size="11" fill="#333333">SOC with uncertainty</text>
<text x="755" y="170" text-anchor="middle" font-size="11" fill="#333333">SOE and remaining runtime</text>
<text x="755" y="200" text-anchor="middle" font-size="11" fill="#333333">SOP charge/discharge limits</text>
<text x="755" y="230" text-anchor="middle" font-size="11" fill="#333333">SOH and RUL</text>
<text x="755" y="260" text-anchor="middle" font-size="11" fill="#333333">Confidence and fault flags</text>
<text x="755" y="290" text-anchor="middle" font-size="11" fill="#333333">CAN frames / ROS 2 BatteryState</text>
<rect x="270" y="430" width="280" height="36" rx="6" fill="#f3eefb" stroke="#5b3a8a" stroke-width="1.5" />
<text x="410" y="453" text-anchor="middle" font-size="11" fill="#111111">Non-volatile memory: SOC, C_n, R0, counters</text>
<line x1="200" y1="210" x2="270" y2="150" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="200" y1="250" x2="270" y2="330" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="360" y1="210" x2="360" y2="270" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="352" y="245" text-anchor="end" font-size="10" fill="#444444">SOC anchors, Ah throughput</text>
<line x1="460" y1="270" x2="460" y2="210" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="468" y="245" text-anchor="start" font-size="10" fill="#444444">C_n, R0(T)</text>
<line x1="550" y1="140" x2="640" y2="140" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="550" y1="340" x2="640" y2="340" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="410" y1="410" x2="410" y2="430" stroke="#33507a" stroke-width="1.5" marker-start="url(#arr2)" marker-end="url(#arr2)" />
</svg>

The slow loop feeds the updated capacity $C_n$ and resistance model back to the fast loop, and the fast loop provides SOC anchors and charge throughput to the slow loop.

**Capacity update gating**

Bad data corrupts SOH estimates permanently if accepted. Typical gates:

| Gate | Rationale |
| --- | --- |
| SOC span between anchors above a minimum (for example 30 %) | Reduces relative error from anchor uncertainty |
| Temperature within a reference band | Capacity is temperature-dependent |
| Current stable and below a rate limit | Reduces rate-dependent capacity effects |
| Estimator uncertainty below a threshold at both anchors | Anchors must be trustworthy |
| No fault or plausibility flag active | Avoid learning from corrupted data |
| Update rate limited and filtered (for example low-pass or median) | SOH should change slowly and monotonically in trend |

#### Data-Driven SOH

Feature-based models use quantities extracted from partial charge curves (time spent in a voltage window, ICA peak height, voltage at fixed charge, ohmic resistance) as inputs to regression models such as Gaussian process regression, support vector regression, or neural networks. They suit fleet back-ends where logged data from many robots can train and monitor models, and the cloud can run heavier models than the pack's MCU. Models trained on one cell type, protocol, or temperature range should not be assumed valid elsewhere [Unverified].

#### Remaining Useful Life

RUL extrapolates the SOH trend to the EOL threshold:

$$RUL = N_{EOL} - N_{now}$$

where $N$ counts equivalent full cycles or calendar time. Methods include empirical fade-model fitting, particle filters that track model parameters and their uncertainty, and data-driven sequence models. Because degradation often accelerates late in life, simple linear extrapolation tends to be optimistic [Inference].

### Robotics Integration

#### Remaining Energy and Runtime

Mission planners need energy and time, not only SOC. A first-order estimate of remaining energy ignoring losses:

$$E_{rem} \approx C_n \int_0^{SOC} OCV(s)\, ds$$

A cruder form uses the nominal pack voltage: $E_{rem} \approx SOC \cdot C_n \cdot V_{nom}$. Remaining runtime at an average power $P_{avg}$ is $t_{rem} = E_{rem}/P_{avg}$.

**Example**

A 7-series Li-ion pack (nominal about 25.2 V) has $C_n = 10$ Ah, current SOC 60 %, a reserve of 20 % SOC, and a mission average draw of 300 W:

- Usable energy above reserve: $(0.60-0.20) \times 10 \times 25.2 \approx 100.8$ Wh
- Runtime: $100.8 / 300 \approx 0.336$ h, about 20 minutes

Real runtime differs because of voltage sag under load, temperature, and non-constant power draw.

#### Return-to-Dock Thresholds with Uncertainty

A planner should account for estimator uncertainty, not just the point estimate. A conservative lower bound:

$$SOC_{lb} = \widehat{SOC} - k\, \sigma_{SOC}$$

with $k$ typically 2 to 3 for a conservative policy. A return trigger can then be written as:

$$\widehat{SOC} \geq SOC_{reserve} + \frac{E_{return}}{C_n V_{nom}} + k\, \sigma_{SOC}$$

where $E_{return}$ is the energy needed to reach the charger from the current position. Below this level the robot must head to the dock.

#### Interface Design

- Publish SOC, its uncertainty, SOH, and a confidence or validity flag, not SOC alone.
- Publish charge and discharge power limits (SOP) so the motion controller can limit acceleration, payload actuation, and regenerative braking.
- Use the `sensor_msgs/msg/BatteryState` message for ROS 2 monitoring, where `percentage` is expressed from 0 to 1. Treat it as a monitoring path and keep protection logic independent of the robot's general-purpose computer.
- In fleets, use SOH to assign demanding missions to healthier packs and to schedule maintenance before packs fail in service.

#### Robot-Specific Challenges

| Challenge | Effect on Estimation |
| --- | --- |
| Pulsed high loads (manipulators, acceleration) | Fast voltage dynamics, need adequate model and sample rate |
| Regenerative braking | Charge pulses at potentially low temperature or high SOC, hysteresis matters |
| Long idle periods at dock | Sleep-current drift, frequent rested OCV opportunities |
| Partial cycling (opportunity charging) | Few full cycles, capacity updates need partial-range methods |
| Cold-storage or outdoor operation | Strong temperature dependence, wider uncertainty |
| Swappable packs | Each pack needs identity and its own stored state |

### Implementation Considerations

- **Execution rates:** Current integration at 1–10 ms, filter update at 100 ms to 1 s, and SOH updates at minutes to hours are typical starting points.
- **Numerical format:** Single-precision floating point is usually sufficient on modern MCUs, but covariance updates can lose positive-definiteness. Use symmetric updates, the Joseph form, or clamp the diagonal.
- **Persistence:** Write SOC, capacity, and resistance estimates to non-volatile memory periodically and on shutdown, with wear leveling and a CRC to detect corruption.
- **Table storage:** OCV and parameter tables consume memory. Two-dimensional interpolation over SOC and temperature is typical.
- **Calibration data:** Keep per-cell-type OCV curves and HPPC-derived parameters under version control, tied to the firmware build.
- **Safety separation:** SOC and SOH are informational for planning. Overvoltage, undervoltage, overcurrent, and overtemperature protection must not depend on the estimator's correctness.
- **Display filtering:** Apply a slew-rate limit and monotonic-trend logic to the published SOC so it does not jump backward during discharge.

### Validation and Metrics

| Metric | Formula | Purpose |
| --- | --- | --- |
| RMSE | $\sqrt{\frac{1}{N}\sum_{k}(\hat{x}_k - x_k)^2}$ | Overall error |
| MAE | $\frac{1}{N}\sum_{k}\left|\hat{x}_k - x_k\right|$ | Average absolute error |
| Maximum error | $\max_k \left|\hat{x}_k - x_k\right|$ | Worst case |
| Convergence time | Time to settle within a tolerance after a wrong initial SOC | Initialization robustness |

Test coverage should include:

- **Reference profiles:** Constant-current discharge, pulse tests, and dynamic profiles such as the Dynamic Stress Test (DST), Federal Urban Driving Schedule (FUDS), and Urban Dynamometer Driving Schedule (UDDS), plus recorded duty cycles from the actual robot.
- **Temperature sweep:** From the lowest to the highest operating temperature.
- **Initial-error test:** Start the estimator at a deliberately wrong SOC and verify convergence.
- **Sensor fault injection:** Current offset, gain error, voltage noise, stuck sensors, and lost samples.
- **Aged cells:** Test with cells at several SOH levels, since models parameterized on new cells degrade in accuracy.
- **Ground truth:** Use laboratory cyclers with calibrated current measurement. Ground-truth SOC typically comes from full-cycle Coulomb counting at low rate, anchored by full charge and empty states.
- **Long-duration drift:** Run extended tests without anchoring events to characterize drift.

### Common Pitfalls

- Using only Coulomb counting without offset calibration or anchoring, so SOC drifts.
- Using rested OCV lookup on a flat-curve chemistry as if it were precise.
- Ignoring hysteresis, which biases SOC depending on charge or discharge history.
- Treating ECM parameters as constants across SOC, temperature, and age.
- Accepting capacity updates from short SOC spans or unstable conditions, which corrupts SOH.
- Forgetting sleep-current drain across long standby periods.
- Publishing SOC without uncertainty, leading planners to over-trust it.
- Letting the estimator's clamp at 0 % or 100 % hide accumulated error instead of anchoring.
- Training data-driven models on one temperature range or cell batch and deploying broadly.
- Letting protection logic depend on the estimator rather than on independent measurements.

**Key Points**

- SOC and SOH are inferred quantities, so the estimator's quality is bounded by sensor accuracy, model fidelity, and operating conditions.
- Coulomb counting is responsive but drifts, OCV lookup is bounded but needs rest, and model-based filters such as the EKF fuse both.
- The slope $dOCV/dSOC$ determines how much information voltage carries, which is why LFP and LTO packs need stronger current sensing and anchoring.
- SOH is commonly expressed through capacity or resistance, and it is estimated on a slower time scale than SOC.
- Capacity estimates between SOC anchors improve as the SOC span widens, and all SOH updates should pass quality gates.
- Dual time-scale architectures pass capacity and resistance from the SOH estimator to the SOC estimator, and SOC anchors in the other direction.
- Robots need SOC with uncertainty, remaining energy, SOP limits, and SOH, not a single percentage.
- Validation must cover temperature, aging, initial error, sensor faults, and real robot duty cycles.

**Conclusion**

Reliable SOC and SOH estimation comes from layering complementary methods: Coulomb counting for responsiveness, OCV anchoring and model-based filtering for bounded error, and a slower health estimator that keeps capacity and resistance current as the pack ages. Designing the estimator around the chemistry's voltage behavior, gating updates on data quality, and publishing uncertainty with every estimate lets a robot's planner make conservative, energy-aware decisions.

**Related Topics**

- Equivalent circuit model parameter identification and HPPC test design
- Electrochemical reduced-order models (single particle model) for state estimation
- Kalman filter variants (UKF, adaptive, dual) and tuning of process and measurement noise
- Neural network architectures for battery state estimation and embedded deployment
- Incremental capacity and differential voltage analysis for degradation diagnosis
- Battery aging models and remaining useful life prognostics
- State of Power and current-limit computation for motion control
- Energy-aware mission planning and return-to-dock policy design
- Fleet-level battery analytics, cloud-based health monitoring, and predictive maintenance
- Charging algorithms (CC-CV and fast-charge protocols) and their effect on aging