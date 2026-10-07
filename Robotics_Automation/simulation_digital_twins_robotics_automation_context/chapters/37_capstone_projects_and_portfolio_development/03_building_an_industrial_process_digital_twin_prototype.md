## Building an Industrial Process Digital Twin Prototype


### Overview

An **industrial process digital twin** is a virtual representation of a production process (a chemical reactor, a packaging line, a heat exchanger network, a CNC cell, a water-treatment plant, a bottling line) that ingests data from the real process, keeps an internal model synchronized with it, and uses that model to monitor, predict, diagnose, and support decisions. A **prototype** is a deliberately narrow, working implementation that demonstrates the full chain of a twin (data in, synchronized model, prediction or decision out, validation against reality) on a single well-chosen process, without the scale, hardening, and integration effort of a production deployment.

Three terms are worth separating:

- **Digital model:** a simulation with no live data connection.
- **Digital shadow:** a model that receives data from the physical process (one-way), so its state tracks reality.
- **Digital twin:** a shadow plus a return path for value, such as forecasts, recommendations, or (with strong safeguards) setpoint changes that flow back to the process.

A capstone-scale prototype typically delivers a **shadow with predictive and advisory capability**, with closed-loop actuation deliberately excluded or confined to an emulated plant. This is a defensible, honest scope that still demonstrates every architectural element.

Industrial processes differ from many other twin domains in ways that shape the prototype:

- **Process dynamics dominate:** flows, temperatures, pressures, concentrations, and levels evolve according to conservation laws (mass, energy, momentum) with transport delays and large time constants.
- **Instrumentation is sparse and imperfect:** not every variable is measured, sensors drift, and some quantities (composition, product quality) are measured only by slow lab analysis.
- **Operational technology (OT) constraints:** PLC/DCS/SCADA systems, historians, and industrial protocols (OPC UA, Modbus) sit behind security boundaries.
- **Safety and quality regimes:** the process is subject to safety systems, regulatory oversight, and product-quality requirements. A twin must never compromise them.
- **Value is economic:** benefits are measured in yield, energy use, downtime, scrap, and safety margins.

**Key Points**

- Build the prototype around **one process, one decision, and one measurable benefit**.
- Use an **emulated plant** (a high-fidelity simulation acting as the "real" process) when real plant access is impossible; disclose this clearly.
- A credible twin has four pillars: **data pipeline, physics-based or hybrid model, state estimation, and validation**.
- Separate the **twin** from the **control system**; the prototype should advise, and any actuation should pass through independent safeguards.
- Deliver as a reproducible, documented repository with quantitative acceptance results, not merely a dashboard.

### Prototype Scope: Choosing the Process and the Decision

Select a process that is rich enough to be interesting and simple enough to model and validate within a few weeks.

| Candidate Process | Core Physics | Twin Value Proposition | Modeling Difficulty |
| --- | --- | --- | --- |
| Continuous stirred-tank reactor (CSTR) | Mass and energy balances, reaction kinetics | Soft-sensing of concentration, runaway-risk prediction | Medium |
| Heat exchanger or thermal loop | Energy balance, convective heat transfer | Fouling detection, efficiency monitoring | Low to medium |
| Tank-level and pump system | Mass balance, pump curves, valve characteristics | Leak detection, predictive maintenance | Low |
| Conveyor or packaging line | Discrete events, queueing | Throughput bottleneck and downtime prediction | Low to medium |
| CNC or machining cell | Tool wear, vibration, thermal drift | Tool-life prediction, quality monitoring | Medium to high |
| HVAC/chiller plant | Thermodynamic cycles, thermal storage | Energy optimization, fault detection | Medium |
| Distillation column | Multi-stage equilibrium, strong coupling | Inferential quality estimation | High |
| Water-treatment or dosing process | Mixing, chemical equilibrium | Dosing optimization, anomaly detection | Medium |

**Decision statement (template).**

> For a process operator or engineer, the twin will estimate [hidden state] and forecast [key variable] over [horizon] so that they can [decision], with accuracy within [threshold] and end-to-end latency under [limit].

**Example (used throughout this item).** *For a process operator, the twin will estimate the reactant concentration in a jacketed CSTR (which is not measured online) and forecast reactor temperature 10 minutes ahead, so that they can adjust coolant flow before a temperature-limit excursion, with temperature forecast RMSE under 1.5 K and false alarms under one per day.*

This example is used because it exercises every twin element: an unmeasured state (soft sensing), nonlinear dynamics, noisy measurements, a forecasting objective, and a safety-relevant decision.

### Reference Architecture

```mermaid
flowchart TB
    subgraph Plant["Physical Process (or Emulated Plant)"]
        SENS["Sensors: T, P, flow, level"]
        ACT["Actuators: valves, pumps, heaters"]
        PLC["PLC / DCS (regulatory control & safety)"]
    end

    subgraph OT["OT/IT Boundary"]
        OPC["OPC UA Server / Historian"]
        GW["Edge Gateway (read-only)"]
    end

    subgraph Pipe["Data Pipeline"]
        ING["Ingestion (OPC UA / MQTT / file replay)"]
        QC["Quality checks: range, flatline, spikes, timestamps"]
        ALIGN["Resampling & time alignment"]
        STORE["Time-series store"]
    end

    subgraph Core["Twin Core"]
        MODEL["Process model (first-principles / hybrid)"]
        EST["State & parameter estimation (EKF / UKF / MHE)"]
        FCST["Forecaster & what-if engine"]
        ANOM["Anomaly & fault detection"]
        UQ["Uncertainty quantification"]
    end

    subgraph App["Application Layer"]
        DASH["Dashboard: model vs measured"]
        ALERT["Alerts & advisories"]
        API["REST / message API"]
        REPORT["Validation report generator"]
    end

    SENS --> PLC
    PLC --> ACT
    PLC --> OPC
    OPC --> GW
    GW --> ING
    ING --> QC --> ALIGN --> STORE
    STORE --> EST
    ALIGN --> EST
    MODEL --> EST
    EST --> FCST
    EST --> ANOM
    FCST --> UQ
    UQ --> ALERT
    ANOM --> ALERT
    EST --> DASH
    FCST --> DASH
    ALERT --> API
    STORE --> REPORT
    EST --> REPORT
    API -.->|"advisory only (human approval)"| PLC
```

**Layer responsibilities**

- **Physical process and control:** the regulatory control layer (PID loops in a PLC or DCS) and independent safety instrumented systems remain authoritative. The twin observes.
- **OT/IT boundary:** data leave the control network through a read-only path (OPC UA server, historian, or edge gateway) to limit cybersecurity risk.
- **Data pipeline:** ingestion, quality checks, time alignment, and storage. Data quality work typically consumes more effort than modeling.
- **Twin core:** the process model, state estimator, forecaster, and anomaly detector.
- **Application layer:** presentation, alerting, and an API. Any path back to the process is advisory and gated by human approval and independent safeguards.

### Building the Emulated Plant

When real plant data are unavailable, a **high-fidelity simulation serves as the plant**, and the twin is a **separate, deliberately simpler model** that ingests the plant's noisy telemetry. Using the same model for both plant and twin proves nothing; the value of the exercise comes from **structural and parametric mismatch**, which mimics real-world conditions.

**Plant-versus-twin mismatch strategy**

| Aspect | Emulated Plant ("Reality") | Twin Model |
| --- | --- | --- |
| Kinetics | Arrhenius rate with an additional side reaction | Single-reaction Arrhenius, slightly wrong activation energy |
| Heat transfer | Temperature-dependent overall coefficient, fouling over time | Constant coefficient, re-estimated online |
| Sensors | Noise, bias drift, quantization, occasional dropouts, delay | Assumed Gaussian noise, no bias |
| Disturbances | Feed temperature and concentration variations, coolant temperature changes | Only partially known |
| Control | PID loops with actuator saturation and rate limits | Receives measured manipulated variables |

**Example: CSTR plant equations.** For a jacketed CSTR with a first-order irreversible reaction $A \rightarrow B$:

$$\frac{dC_A}{dt} = \frac{q}{V}\left(C_{A,f} - C_A\right) - k_0\,e^{-E/(RT)}\,C_A$$



$$\frac{dT}{dt} = \frac{q}{V}\left(T_f - T\right) + \frac{(-\Delta H)}{\rho c_p}\,k_0\,e^{-E/(RT)}\,C_A + \frac{UA}{\rho c_p V}\left(T_c - T\right)$$

where $C_A$ is the reactant concentration, $T$ the reactor temperature, $q$ the volumetric flow, $V$ the reactor volume, $C_{A,f}$ and $T_f$ the feed concentration and temperature, $k_0$ the pre-exponential factor, $E$ the activation energy, $R$ the gas constant, $\Delta H$ the heat of reaction (negative for exothermic), $\rho c_p$ the volumetric heat capacity, $UA$ the overall heat-transfer coefficient times area, and $T_c$ the coolant temperature. The strong exponential temperature dependence produces potential **thermal runaway**, which makes the process a meaningful safety-relevant demonstration.

```python
import numpy as np
from scipy.integrate import solve_ivp

R_GAS = 8.314  # J/(mol K)

class CSTRPlant:
    """Emulated plant ('reality'): CSTR with fouling drift, noisy/biased/quantized sensors, and PI temperature control."""
    def __init__(self, seed=0):
        self.rng = np.random.default_rng(seed)
        # Physical parameters (plant truth)
        self.q, self.V = 0.1, 1.0                 # m^3/s?? scaled units: 0.1 m^3/min, 1 m^3
        self.k0, self.E = 7.2e10, 7.2e4           # 1/min, J/mol
        self.dH = -5.0e4                          # J/mol (exothermic)
        self.rho_cp = 239.0 * 4.18e3 / 1e3        # scaled J/(L K) style constant; used consistently below
        self.UA0 = 5.0e4                          # J/(min K)
        self.Tf, self.Caf = 350.0, 1.0            # K, mol/L (scaled)
        # State: [C_A, T], control input: coolant temperature Tc
        self.x = np.array([0.5, 350.0])
        self.t = 0.0
        self.Tc = 300.0
        self.integral = 0.0

    def _fouling(self, t):
        return 1.0 - 0.15 * min(t / 600.0, 1.0)          # UA degrades up to 15% over 600 min

    def _rhs(self, t, x, Tc):
        Ca, T = x
        rate = self.k0 * np.exp(-self.E / (R_GAS * T)) * Ca
        dCa = self.q / self.V * (self.Caf - Ca) - rate
        dT = (self.q / self.V * (self.Tf - T)
              + (-self.dH) / self.rho_cp * rate
              + self._fouling(t) * self.UA0 / (self.rho_cp * self.V) * (Tc - T))
        return [dCa, dT]

    def step(self, dt, T_setpoint):
        # PI controller on reactor temperature manipulating coolant temperature (with saturation)
        err = T_setpoint - self.x[1]
        self.integral += err * dt
        Tc_cmd = 300.0 - 4.0 * err - 0.05 * self.integral
        self.Tc = float(np.clip(Tc_cmd, 280.0, 320.0))
        sol = solve_ivp(self._rhs, (self.t, self.t + dt), self.x, args=(self.Tc,),
                        method="LSODA", rtol=1e-8, atol=1e-10)
        self.x = sol.y[:, -1]
        self.t += dt
        return self.measurements()

    def measurements(self):
        # Only temperature and coolant temp are measured online; C_A is NOT measured (soft-sensing target)
        T_meas = self.x[1] + self.rng.normal(0, 0.3) + 0.002 * self.t      # noise + slow bias drift
        Tc_meas = round(self.Tc * 4) / 4                                   # quantization (0.25 K)
        return {"t": self.t, "T": T_meas, "Tc": Tc_meas, "q": self.q}
```

The plant above uses scaled illustrative constants; the goal is a **qualitatively realistic, self-consistent** system, not a fit to a specific chemical process. The `rho_cp` constant and the units are deliberately consistent between plant and twin so mismatch comes only from the intended structural and parametric differences.

### Data Pipeline

#### Ingestion and Protocols

| Protocol / Interface | Use in Industrial Settings | Prototype Approach |
| --- | --- | --- |
| OPC UA | Standard, secure, information-modeled industrial interface | Run a local OPC UA server (for example, `asyncua`) exposing plant variables |
| MQTT (with Sparkplug B optional) | Lightweight publish/subscribe for IIoT | Local broker (Mosquitto) publishing JSON telemetry |
| Modbus TCP/RTU | Ubiquitous legacy fieldbus | Simulated register map via a Python Modbus server |
| Historian queries (PI, Ignition, etc.) | Retrieval of archived data | Replay CSV files with original timestamps |
| File replay | Deterministic testing and demos | Parquet/CSV with explicit timestamp semantics |

**Semantic structure.** Tag naming and metadata (units, ranges, sensor type, asset hierarchy) should follow a convention such as ISA-95 hierarchy (site/area/unit/equipment) or a similar structured naming scheme, so downstream code operates on meaning, not ad hoc tag strings.

**Example: a tag registry with metadata used to drive quality checks**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Tag:
    name: str            # e.g. "Site1/ReactorArea/R101/TT101"
    description: str
    unit: str
    lo: float            # physically plausible range
    hi: float
    max_rate: float      # max plausible change per second (spike detection)
    flatline_s: float    # duration of constant value considered suspicious
    role: str            # "measured", "manipulated", "setpoint"

TAGS = {
    "T":  Tag("Site1/ReactorArea/R101/TT101", "Reactor temperature", "K", 250.0, 500.0, 2.0, 120.0, "measured"),
    "Tc": Tag("Site1/ReactorArea/R101/TT102", "Coolant temperature", "K", 270.0, 340.0, 3.0, 600.0, "manipulated"),
    "q":  Tag("Site1/ReactorArea/R101/FT101", "Feed flow", "m3/min", 0.0, 0.5, 0.05, 600.0, "measured"),
}
```

#### Data Quality Checks

Industrial data are dirty. A prototype should implement and **report** the following checks.

| Check | Description |
| --- | --- |
| Range check | Value within physically plausible bounds |
| Rate-of-change (spike) | Change per unit time exceeds a plausible maximum |
| Flatline (frozen sensor) | Value constant beyond a tag-specific duration |
| Missing data / dropouts | Gaps in the time series |
| Timestamp integrity | Monotonic time, duplicates, clock skew across sources |
| Cross-sensor consistency | Redundant or physically related sensors agree (for example, energy balance closure) |
| Units | Consistent units after conversions |

```python
import numpy as np
import pandas as pd

def quality_flags(df, tag, tagdef):
    """df: DataFrame with 't' (seconds) and tag column. Returns a boolean mask DataFrame."""
    x = df[tag].to_numpy(float)
    t = df["t"].to_numpy(float)
    flags = pd.DataFrame(index=df.index)
    flags["range_bad"] = (x < tagdef.lo) | (x > tagdef.hi) | np.isnan(x)

    dt = np.diff(t, prepend=t[0] - 1e-9)
    rate = np.abs(np.diff(x, prepend=x[0])) / np.maximum(dt, 1e-9)
    flags["spike"] = rate > tagdef.max_rate

    # Flatline: identical value over a rolling window of tagdef.flatline_s seconds
    win = max(2, int(tagdef.flatline_s / np.median(np.diff(t))))
    roll_std = pd.Series(x).rolling(win, min_periods=win).std().fillna(1.0).to_numpy()
    flags["flatline"] = roll_std == 0.0

    flags["time_backwards"] = np.diff(t, prepend=t[0] - 1) <= 0
    flags["good"] = ~flags.any(axis=1)
    return flags
```

A **soft failure policy** governs what the twin does with flagged data: hold the last good value for a limited time, inflate measurement noise for suspect samples, skip the estimator update, or raise a data-quality alert. Never silently feed bad data to the estimator.

#### Time Alignment and Resampling

Signals arrive at different rates and with different latencies. Establish a **canonical time base** and document the timestamp semantics (source time versus arrival time; UTC versus local). Resample using rules appropriate to the signal (zero-order hold for setpoints and states, linear interpolation for smooth measurements). Beware of **look-ahead leakage**: when replaying data for validation, only use samples that would have been available at the decision time.

### Process Modeling

#### Modeling Approaches

| Approach | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| First-principles (white-box) | Conservation laws and constitutive relations | Extrapolates, interpretable, few data needed | Requires process knowledge; structural error |
| Data-driven (black-box) | Regression, neural networks, statistical models | Captures complex behavior without theory | Needs data; poor extrapolation; less interpretable |
| Hybrid (grey-box) | Physics backbone plus learned components for unmodeled effects | Balances both | More design effort; identifiability concerns |
| Reduced-order / surrogate | Fast approximations of expensive models | Real-time use of high-fidelity models | Validity limited to training domain |
| Discrete-event | Events and resource states | Suits batch and material-flow systems | Not for continuous dynamics |

For a prototype, a **grey-box model** is often optimal: a first-principles CSTR structure with a small number of uncertain parameters (for example, activation energy and heat-transfer coefficient) estimated online, plus an optional learned residual.

**Example: twin model with deliberately simplified structure and uncertain parameters**

```python
import numpy as np

class CSTRTwinModel:
    """Twin model: same structure family as the plant but with parameter error and no fouling model.
    The heat-transfer coefficient UA is treated as a slowly varying UNKNOWN parameter to be estimated."""
    def __init__(self):
        self.q, self.V = 0.1, 1.0
        self.k0, self.E = 7.2e10, 7.35e4          # activation energy deliberately ~2% off
        self.dH = -5.0e4
        self.rho_cp = 239.0 * 4.18e3 / 1e3
        self.Tf, self.Caf = 350.0, 1.0

    def f(self, x, u, theta):
        """x=[Ca, T]; u=[Tc, q]; theta=[UA]"""
        Ca, T = x
        Tc, q = u
        UA = theta[0]
        rate = self.k0 * np.exp(-self.E / (8.314 * T)) * Ca
        dCa = q / self.V * (self.Caf - Ca) - rate
        dT = (q / self.V * (self.Tf - T)
              + (-self.dH) / self.rho_cp * rate
              + UA / (self.rho_cp * self.V) * (Tc - T))
        return np.array([dCa, dT])

    def rk4(self, x, u, theta, dt):
        k1 = self.f(x, u, theta)
        k2 = self.f(x + 0.5 * dt * k1, u, theta)
        k3 = self.f(x + 0.5 * dt * k2, u, theta)
        k4 = self.f(x + dt * k3, u, theta)
        return x + dt / 6.0 * (k1 + 2 * k2 + 2 * k3 + k4)
```

#### Identifiability and Observability

Before building an estimator, check **observability** (can the unmeasured states be inferred from measurements?) and **parameter identifiability** (can the parameters be determined from data?). In the CSTR example, only $T$ is measured, yet $C_A$ is observable because it affects the temperature dynamics through the reaction heat. For a linearized system $\dot{\mathbf{x}} = \mathbf{A}\mathbf{x}$, $\mathbf{y}=\mathbf{C}\mathbf{x}$, observability requires the observability matrix to have full rank:

$$\mathcal{O} = \begin{bmatrix} \mathbf{C} \\ \mathbf{C}\mathbf{A} \\ \vdots \\ \mathbf{C}\mathbf{A}^{n-1} \end{bmatrix}, \qquad \operatorname{rank}(\mathcal{O}) = n$$

For nonlinear systems, local observability is assessed with the Jacobian-based observability matrix along a trajectory. A **poorly conditioned** observability matrix warns that estimates will be noisy and slow to converge.

```python
import numpy as np

def numerical_jacobian(fun, x, eps=1e-6):
    n = len(x)
    f0 = fun(x)
    J = np.zeros((len(f0), n))
    for i in range(n):
        xp = x.copy(); xp[i] += eps
        J[:, i] = (fun(xp) - f0) / eps
    return J

twin = CSTRTwinModel()
theta = np.array([5.0e4])
u = np.array([300.0, 0.1])
x_op = np.array([0.5, 350.0])

A = numerical_jacobian(lambda x: twin.f(x, u, theta), x_op)
C = np.array([[0.0, 1.0]])                 # only temperature measured
O = np.vstack([C, C @ A])
print("Observability matrix rank:", np.linalg.matrix_rank(O), "of", A.shape[0])
print("Condition number:", np.linalg.cond(O))
```

### State and Parameter Estimation

State estimation reconstructs unmeasured states and filters noise. The **Extended Kalman Filter (EKF)** is a standard, prototype-friendly choice for mildly nonlinear processes. Its steps for the discretized model $\mathbf{x}_{k+1}=f(\mathbf{x}_k,\mathbf{u}_k)+\mathbf{w}_k$, $\mathbf{y}_k=h(\mathbf{x}_k)+\mathbf{v}_k$ are:

**Predict**

$$\hat{\mathbf{x}}_{k|k-1} = f\!\left(\hat{\mathbf{x}}_{k-1|k-1}, \mathbf{u}_{k-1}\right), \qquad \mathbf{P}_{k|k-1} = \mathbf{F}_k\,\mathbf{P}_{k-1|k-1}\,\mathbf{F}_k^{\top} + \mathbf{Q}$$

**Update**

$$\mathbf{K}_k = \mathbf{P}_{k|k-1}\mathbf{H}_k^{\top}\left(\mathbf{H}_k\mathbf{P}_{k|k-1}\mathbf{H}_k^{\top} + \mathbf{R}\right)^{-1}$$



$$\hat{\mathbf{x}}_{k|k} = \hat{\mathbf{x}}_{k|k-1} + \mathbf{K}_k\left(\mathbf{y}_k - h(\hat{\mathbf{x}}_{k|k-1})\right), \qquad \mathbf{P}_{k|k} = \left(\mathbf{I}-\mathbf{K}_k\mathbf{H}_k\right)\mathbf{P}_{k|k-1}$$

where $\mathbf{F}_k=\partial f/\partial \mathbf{x}$ and $\mathbf{H}_k=\partial h/\partial \mathbf{x}$ are Jacobians evaluated at the current estimate, $\mathbf{Q}$ is the process-noise covariance, and $\mathbf{R}$ the measurement-noise covariance.

**Joint state-and-parameter estimation** treats slowly varying parameters (such as the fouling-affected $UA$) as additional states with a random-walk model, $\theta_{k+1}=\theta_k+\mathbf{w}_{\theta,k}$, giving an augmented state $\mathbf{z}=[\mathbf{x};\,\boldsymbol{\theta}]$. This lets the twin **track process drift** (fouling, catalyst deactivation, sensor bias) online.

**Alternatives and when to use them:** the **Unscented Kalman Filter (UKF)** avoids explicit Jacobians and handles stronger nonlinearity; **particle filters** suit multimodal or non-Gaussian problems at higher cost; **moving-horizon estimation (MHE)** handles constraints (for example, non-negative concentrations) explicitly at higher computational cost.

**Example: augmented EKF estimating $C_A$ (unmeasured) and $UA$ (drifting)**

```python
import numpy as np

class AugmentedEKF:
    def __init__(self, model, dt):
        self.m, self.dt = model, dt
        # z = [Ca, T, UA]
        self.z = np.array([0.4, 349.0, 5.0e4])
        self.P = np.diag([0.05, 1.0, (0.2 * 5.0e4) ** 2])
        self.Q = np.diag([1e-6, 1e-4, (5.0e-3 * 5.0e4) ** 2 * self.dt])   # UA random-walk intensity
        self.R = np.array([[0.3 ** 2]])                                      # temperature sensor variance
        self.H = np.array([[0.0, 1.0, 0.0]])

    def _fz(self, z, u):
        x_next = self.m.rk4(z[:2], u, z[2:], self.dt)
        return np.concatenate([x_next, z[2:]])

    def predict(self, u):
        eps = np.array([1e-6, 1e-4, 1.0])
        F = np.zeros((3, 3))
        f0 = self._fz(self.z, u)
        for i in range(3):
            zp = self.z.copy(); zp[i] += eps[i]
            F[:, i] = (self._fz(zp, u) - f0) / eps[i]
        self.z = f0
        self.P = F @ self.P @ F.T + self.Q

    def update(self, y, R_scale=1.0):
        S = self.H @ self.P @ self.H.T + self.R * R_scale
        K = self.P @ self.H.T @ np.linalg.inv(S)
        innov = y - self.H @ self.z
        self.z = self.z + (K @ innov).ravel()
        self.z[0] = max(self.z[0], 0.0)                     # physical constraint: concentration >= 0
        I = np.eye(3)
        self.P = (I - K @ self.H) @ self.P @ (I - K @ self.H).T + K @ self.R @ K.T   # Joseph form
        return float(innov), float(S[0, 0])
```

The **Joseph form** covariance update used above is numerically more robust than $\left(\mathbf{I}-\mathbf{K}\mathbf{H}\right)\mathbf{P}$ because it preserves symmetry and positive semi-definiteness.

**Consistency monitoring.** A well-tuned filter has innovations that are zero-mean, white, and consistent with their predicted covariance. The **normalized innovation squared (NIS)** is:

$$\epsilon_k = \boldsymbol{\nu}_k^{\top}\mathbf{S}_k^{-1}\boldsymbol{\nu}_k$$

which should follow a chi-squared distribution with degrees of freedom equal to the measurement dimension. Persistently large NIS indicates model mismatch, underestimated noise, or a sensor fault, and doubles as an anomaly indicator.

### Closed-Loop Twin Run: Plant, Pipeline, and Estimator

The following script wires the emulated plant to the twin estimator, logs all data, and produces the raw material for validation.

```python
import numpy as np
import pandas as pd

def run_experiment(duration_min=600.0, dt=0.5, seed=1):
    plant = CSTRPlant(seed=seed)
    twin_model = CSTRTwinModel()
    ekf = AugmentedEKF(twin_model, dt)

    rows = []
    n_steps = int(duration_min / dt)
    for k in range(n_steps):
        # Operating scenario: setpoint steps to excite the process
        t = k * dt
        T_set = 350.0 + (3.0 if 120 <= t < 240 else 0.0) - (2.0 if 360 <= t < 480 else 0.0)

        y = plant.step(dt, T_set)                     # measurements (Ca is hidden)
        u = np.array([y["Tc"], y["q"]])

        ekf.predict(u)
        innov, S = ekf.update(np.array([[y["T"]]]))

        rows.append({
            "t": y["t"], "T_meas": y["T"], "Tc": y["Tc"],
            "Ca_true": plant.x[0], "T_true": plant.x[1],
            "Ca_est": ekf.z[0], "T_est": ekf.z[1], "UA_est": ekf.z[2],
            "UA_true": plant._fouling(plant.t) * plant.UA0,
            "innov": innov, "S": S,
            "P_Ca": ekf.P[0, 0],
        })
    return pd.DataFrame(rows)

log = run_experiment()
log.to_parquet("run_001.parquet")
print(log.tail(3)[["t", "Ca_true", "Ca_est", "UA_true", "UA_est"]])
```

**Note on the hidden state.** `Ca_true` is logged only for **validation**; the estimator never sees it. This mirrors real practice where lab samples provide occasional ground truth for otherwise unmeasured quantities.

### Forecasting and What-If Analysis

Once the state and parameters are estimated, the twin can **forecast** by simulating forward under an assumed future input trajectory and **quantify uncertainty** by propagating the estimator's covariance.

**Forecast approaches**

| Method | Description | Trade-off |
| --- | --- | --- |
| Deterministic forward simulation | Integrate the model from the current estimate | Fast; ignores uncertainty |
| Ensemble / Monte Carlo | Sample initial states and parameters from the estimated distribution, simulate each | Captures nonlinear uncertainty propagation; costlier |
| Linearized covariance propagation | Propagate $\mathbf{P}$ with model Jacobians | Cheap; accuracy limited by nonlinearity |
| Hybrid physics plus learned residual | Add ML correction learned from forecast errors | Improves accuracy when data available |

The ensemble approach yields prediction intervals directly and is well suited to threshold-exceedance probabilities:

$$P\!\left(T(t+h) > T_{\text{limit}}\right) \approx \frac{1}{N}\sum_{i=1}^{N}\mathbb{1}\!\left[T^{(i)}(t+h) > T_{\text{limit}}\right]$$

An alert can be raised when this probability exceeds a chosen threshold, trading off lead time against false alarms.

```python
import numpy as np

def ensemble_forecast(ekf, model, u_future, horizon_steps, dt, n_ens=200, seed=0):
    """Propagate uncertain state/parameter samples forward under an assumed future input sequence."""
    rng = np.random.default_rng(seed)
    z0, P0 = ekf.z.copy(), ekf.P.copy()
    L = np.linalg.cholesky(P0 + 1e-12 * np.eye(3))
    samples = z0 + (L @ rng.standard_normal((3, n_ens))).T
    samples[:, 0] = np.clip(samples[:, 0], 0.0, None)
    samples[:, 2] = np.clip(samples[:, 2], 1e3, None)

    traj = np.zeros((n_ens, horizon_steps, 2))
    for i in range(n_ens):
        x = samples[i, :2]
        theta = samples[i, 2:]
        for h in range(horizon_steps):
            x = model.rk4(x, u_future[h], theta, dt)
            traj[i, h] = x
    return traj                                      # shape: (ens, steps, [Ca, T])

# Example: 10-minute forecast under "hold last coolant temperature" assumption
dt = 0.5
h_steps = int(10.0 / dt)
u_hold = [np.array([300.0, 0.1])] * h_steps
traj = ensemble_forecast(ekf=None, model=None, u_future=u_hold, horizon_steps=h_steps, dt=dt) if False else None
```

In use, `ensemble_forecast(ekf, twin_model, u_hold, h_steps, dt)` returns the ensemble; the median and 5th to 95th percentiles of `traj[:, :, 1]` give the temperature forecast and its band, and the fraction of members above $T_{\text{limit}}$ at any horizon step gives the exceedance probability.

**What-if scenarios** reuse the same machinery with modified future inputs: for example, "what if coolant temperature is lowered by 5 K now?" or "what if feed flow increases 10%?" The twin reports predicted temperature trajectories and constraint margins for each candidate, supporting an operator's choice. Recommendations should include their **uncertainty** and the **model's validated operating envelope**, and should be advisory.

### Anomaly and Fault Detection

Twins add value by flagging deviations between expected and observed behavior.

- **Residual-based detection:** compare measurements with model predictions; the innovation sequence is a natural residual. Statistical tests (chi-squared on NIS, CUSUM on the residual mean) detect sensor faults and process changes.
- **Parameter-drift monitoring:** a steadily declining estimated $UA$ indicates fouling; a step change might indicate a fault.
- **Fault isolation:** use signatures across multiple residuals (for example, a temperature-sensor bias affects the temperature innovation but not the estimated $UA$ trend in the same way as fouling).
- **Data-driven detectors:** Isolation Forest, autoencoders, or PCA-based monitoring (Hotelling's $T^2$ and squared prediction error, common in process industries) complement physics-based residuals.

**CUSUM change detection** on a standardized residual $r_k$ accumulates evidence for a mean shift:

$$g_k^{+} = \max\!\left(0,\, g_{k-1}^{+} + r_k - \kappa\right), \qquad g_k^{-} = \max\!\left(0,\, g_{k-1}^{-} - r_k - \kappa\right)$$

with an alarm when $g_k^{\pm}$ exceeds a threshold $h$, where $\kappa$ is a slack (allowance) parameter, typically set to half the shift magnitude to be detected (in standardized units).

```python
import numpy as np

def cusum(residuals, kappa=0.5, h=8.0):
    gp = gn = 0.0
    alarms = []
    for k, r in enumerate(residuals):
        gp = max(0.0, gp + r - kappa)
        gn = max(0.0, gn - r - kappa)
        if gp > h or gn > h:
            alarms.append(k)
            gp = gn = 0.0            # reset after alarm
    return alarms

# Standardized innovations from the experiment log (innov / sqrt(S))
z = (log["innov"] / np.sqrt(log["S"])).to_numpy()
# Inject a sensor-bias fault into a copy for testing detector sensitivity
z_fault = z.copy(); z_fault[800:] += 1.2
print("Alarms (no fault):", len(cusum(z)), " | first alarm with fault:", (cusum(z_fault) or [None])[0])
```

Detector thresholds involve a **trade-off between detection delay and false-alarm rate**, which should be characterized on fault-free data and injected-fault data, then reported.

### Validation and Verification

This is where the prototype earns credibility. Plan validation before implementation.

#### Verification (Is the twin built right?)

| Test | Method |
| --- | --- |
| Mass and energy balance closure | Integrate model fluxes; check conservation to numerical tolerance |
| Steady-state check | Compare analytical or high-accuracy steady states with simulated values |
| Time-step convergence | Halve the step size; outputs should converge |
| Estimator unit tests | Known-linear system: EKF must match the analytic Kalman filter |
| Numerical robustness | Non-negativity, positive-definite covariance, finite outputs under stress |
| Regression tests | Golden logs with tolerance-based comparison in CI |

#### Validation (Is it the right model for the decision?)

| Metric | Definition | Use |
| --- | --- | --- |
| State-estimate RMSE | $\sqrt{\frac{1}{N}\sum (x_k-\hat{x}_k)^2}$ | Soft-sensor accuracy (for example, $C_A$) |
| Forecast RMSE by horizon | RMSE of $h$-step-ahead predictions | Forecast quality vs. lead time |
| Skill vs. baseline | $1-\text{MSE}_{\text{model}}/\text{MSE}_{\text{baseline}}$ | Must beat persistence and simple regression baselines |
| Interval coverage | Fraction of truth inside the nominal 90% band | Uncertainty calibration |
| Alert precision/recall, false alarms/day, lead time | Confusion matrix on labeled events | Decision quality |
| Parameter-tracking error | $\lvert UA-\widehat{UA}\rvert/UA$ | Drift tracking |
| Latency | End-to-end from measurement to output | Real-time feasibility |
| Robustness | Performance under sensor faults, dropouts, model mismatch | Practical reliability |

**Skill against a persistence baseline** is essential: a "forecast" that simply repeats the last measured temperature is a strong baseline over short horizons, and a twin that cannot beat it has not demonstrated value.

```python
import numpy as np
import pandas as pd

def validation_report(log, horizon_steps=20, dt=0.5, T_limit=353.0):
    T_true = log["T_true"].to_numpy()
    Ca_true, Ca_est = log["Ca_true"].to_numpy(), log["Ca_est"].to_numpy()
    settle = int(60 / dt)                                    # discard filter transient (first 60 min)

    rmse_ca = np.sqrt(np.mean((Ca_true[settle:] - Ca_est[settle:]) ** 2))
    ua_err = np.mean(np.abs(log["UA_true"] - log["UA_est"])[settle:] / log["UA_true"][settle:])

    # Persistence baseline vs. twin one-step model forecast (here: T_est-based naive vs. measured persistence)
    T_meas = log["T_meas"].to_numpy()
    persist_err = T_true[settle + horizon_steps:] - T_meas[settle:-horizon_steps]
    return {
        "rmse_Ca_softsensor": float(rmse_ca),
        "mean_rel_err_UA": float(ua_err),
        "persistence_rmse_T_10min": float(np.sqrt(np.mean(persist_err ** 2))),
    }

print(validation_report(log))
```

**Data splitting.** Use **time-ordered splits** (calibrate on early data, validate on later data), never random shuffles, because process data are autocorrelated and shuffling leaks information. Hold out scenarios that differ from calibration conditions (different setpoints, feed disturbances, an injected fault) to test **generalization**.

**Validated-envelope statement.** Conclude with a precise statement of the conditions over which the twin was validated (temperature range, flow range, disturbance types, sensor-fault types) and the accuracy achieved there. Extrapolation beyond that envelope is unvalidated.

### Interfacing with Industrial Systems (Prototype Level)

**OPC UA publishing of twin outputs.** Exposing twin estimates as OPC UA nodes lets standard SCADA/HMI tools display them alongside real tags.

```python
import asyncio
from asyncua import Server

async def run_twin_opcua_server(get_estimates):
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/twin/")
    idx = await server.register_namespace("http://example.org/digitaltwin")
    obj = await server.nodes.objects.add_object(idx, "R101_Twin")

    ca_est = await obj.add_variable(idx, "Ca_est", 0.0)
    t_fc = await obj.add_variable(idx, "T_forecast_10min", 0.0)
    p_exc = await obj.add_variable(idx, "P_exceed_limit", 0.0)
    ua_est = await obj.add_variable(idx, "UA_est", 0.0)

    async with server:
        while True:
            est = get_estimates()                     # latest twin outputs (dict)
            await ca_est.write_value(float(est["Ca"]))
            await t_fc.write_value(float(est["T_fc"]))
            await p_exc.write_value(float(est["p_exc"]))
            await ua_est.write_value(float(est["UA"]))
            await asyncio.sleep(1.0)
```

**Read path first.** Ingest via a **read-only** connection. If the prototype ever writes to a control system (in a lab or simulated setting), route recommendations through an approval step and enforce independent limits, rate limits, and interlocks outside the twin.

**Integration standards worth knowing:** ISA-95 (enterprise-control integration and hierarchy), ISA-88 (batch control), IEC 61131-3 (PLC programming), IEC 62264 (manufacturing operations), Asset Administration Shell (AAS) from Industrie 4.0 for standardized asset descriptions, and OPC UA companion specifications for domain-specific information models. [Unverified] Adoption levels and tooling maturity for AAS and companion specifications vary by industry and vendor.

### Dashboard and Human Interface

An effective twin interface emphasizes **decision support and transparency**.

| Element | Purpose |
| --- | --- |
| Model-vs-measured overlay with residuals | Shows tracking quality at a glance |
| Estimated hidden states with uncertainty bands | Communicates soft-sensor output and confidence |
| Forecast fan chart with limit lines | Visualizes predicted excursions |
| Alert panel with cause hints and confidence | Actionable, prioritized notifications |
| Data-quality indicators | Prevents blind trust when sensors are suspect |
| Parameter-drift trend (for example, $UA$) | Supports maintenance planning |
| What-if panel | Compare candidate actions |
| Model status | Version, calibration date, validated envelope |

Common implementation choices include Grafana over a time-series database, Streamlit or Plotly Dash for Python-native prototypes, or a notebook-based demo. For the capstone, a clear dashboard plus a quantitative validation report is preferable to a visually elaborate but unvalidated interface.

### Technology Stack for a Prototype

| Layer | Example Options |
| --- | --- |
| Plant emulation | Python (SciPy `solve_ivp`), Modelica/OpenModelica, FMI/FMU via FMPy, DWSIM or COCO for chemical process flowsheets, Simulink |
| Messaging | MQTT (Mosquitto), OPC UA (`asyncua`), Kafka for larger scale |
| Storage | TimescaleDB, InfluxDB, Parquet files for small projects |
| Modeling and estimation | NumPy/SciPy, CasADi, do-mpc, FilterPy, `pykalman`, PyTorch/JAX for hybrid models |
| Process simulation and optimization | Pyomo, CasADi, Gekko |
| Anomaly detection | scikit-learn (Isolation Forest, PCA), statsmodels |
| Twin frameworks | Eclipse Ditto, Azure Digital Twins, AWS IoT TwinMaker (optional for cloud-hosted asset graph) |
| Visualization | Grafana, Streamlit, Plotly Dash |
| Packaging and CI | Docker/Docker Compose, GitHub Actions, pytest, DVC or Git LFS |

[Unverified] Library maintenance status and APIs change frequently; verify against current documentation and pin versions.

**Example: a Docker Compose skeleton for the prototype stack** (illustrative)

```yaml
services:
  mqtt:
    image: eclipse-mosquitto:2
    ports: ["1883:1883"]
  timescaledb:
    image: timescale/timescaledb:latest-pg16
    environment:
      POSTGRES_PASSWORD: example
    ports: ["5432:5432"]
  plant:
    build: ./plant            # emulated CSTR publishing telemetry to MQTT
    depends_on: [mqtt]
  twin:
    build: ./twin             # ingestion, QC, EKF, forecasting, anomaly detection
    depends_on: [mqtt, timescaledb]
  grafana:
    image: grafana/grafana:latest
    ports: ["3000:3000"]
    depends_on: [timescaledb]
```

### Implementation Roadmap

```mermaid
flowchart LR
    A["1. Define decision, KPIs, acceptance criteria"] --> B["2. Build emulated plant with realistic imperfections"]
    B --> C["3. Data pipeline: ingestion, QC, alignment, storage"]
    C --> D["4. Walking skeleton: end-to-end with trivial model"]
    D --> E["5. Twin model (grey-box) + verification tests"]
    E --> F["6. Observability/identifiability analysis"]
    F --> G["7. State & parameter estimator (EKF/UKF), tuning"]
    G --> H["8. Forecasting with uncertainty + what-if"]
    H --> I["9. Anomaly & fault detection"]
    I --> J["10. Validation on held-out & fault scenarios"]
    J --> K["11. Dashboard, API, documentation"]
    K --> L["12. Portfolio package: repo, report, demo, reproducibility"]
    J -->|"gap too large"| G
```

**Suggested milestone evidence**

| Milestone | Demonstrable Evidence |
| --- | --- |
| M1: Scope and criteria | Scope statement with quantitative acceptance criteria written before coding |
| M2: Walking skeleton | Plant data flows through the pipeline to a dashboard with a placeholder model; CI passes |
| M3: Model verified | Conservation, convergence, and regression tests passing |
| M4: Estimator working | Hidden-state estimate tracks truth on the training scenario; NIS consistency check reported |
| M5: Forecast validated | Skill score versus persistence and interval coverage on held-out scenarios |
| M6: Fault handling | Detection delay and false-alarm statistics for injected faults |
| M7: Portfolio-ready | README, architecture diagram, validation report, demo video, one-command reproduction |

### Cybersecurity, Safety, and Governance

- **OT/IT segmentation:** connect to plant data through read-only, one-directional or tightly mediated paths (for example, a historian replica or data diode); follow frameworks such as IEC 62443 and NIST SP 800-82. The twin should not create a new inbound path to control networks.
- **Safety independence:** safety instrumented systems, interlocks, and relief devices must operate independently of the twin. A twin's failure or erroneous advice must not degrade safety.
- **Advisory-first design:** require human approval for any action derived from twin output; log recommendations and outcomes for audit.
- **Model risk management:** version-control models, record calibration data and dates, and define retraining and revalidation triggers; declare the validated envelope in the interface.
- **Data governance:** classify process data (often proprietary or export-controlled), and confirm confidentiality and licensing constraints before publishing a portfolio.
- **Regulatory context:** processes in regulated sectors (pharmaceutical GxP, food safety, process safety management, environmental permits) impose validation and documentation requirements; a prototype should not claim compliance.
- **Failure-mode awareness:** define behavior for communication loss, stale data, estimator divergence, and model-out-of-envelope conditions (for example, degrade gracefully and alert rather than output confident predictions).
- **Honest claims:** state clearly when the "plant" is emulated and that results demonstrate the twin architecture and methods, not proven performance on a real plant.

### Common Pitfalls

- **Identical plant and twin models.** Testing a twin against a plant built from the same equations hides structural and parameter mismatch; introduce deliberate differences.
- **Skipping data-quality handling.** Real and realistic data contain spikes, drift, dropouts, and timestamp issues that break naive estimators.
- **Ignoring observability and identifiability.** Estimating parameters or states that the data cannot support yields confident but meaningless numbers.
- **Untuned or unmonitored filters.** Arbitrary $\mathbf{Q}$ and $\mathbf{R}$ lead to divergence or sluggishness; check NIS and innovation whiteness.
- **Random data splits.** Shuffling autocorrelated time series leaks information and inflates accuracy.
- **No baseline.** Forecast accuracy without a persistence or simple-model comparison is uninterpretable.
- **Validating only nominal operation.** Faults, disturbances, and setpoint changes reveal true robustness.
- **Overfitting the estimator to one scenario.** Confirm on unseen operating conditions.
- **Presenting point forecasts without uncertainty.** Operators need confidence levels, and threshold alerts should be probabilistic.
- **Letting the twin write to the process** without independent safeguards.
- **Dashboard-first development.** Visual polish without quantitative validation contributes little to credibility.
- **Unversioned models and data,** making results impossible to reproduce.
- **Overclaiming.** [Unverified] Published twin benefit figures (yield, downtime, energy) vary widely and rarely transfer directly; a prototype should report measured results on its own scenarios with explicit limitations.

### Conclusion

An industrial process digital twin prototype demonstrates, in miniature, the complete chain that makes a twin valuable: a **structured, quality-checked data pipeline**, a **physics-based or hybrid process model** with explicit uncertainty, a **state and parameter estimator** that reconstructs unmeasured quantities and tracks process drift, a **forecasting and what-if capability** with calibrated uncertainty, **anomaly and fault detection**, and a **rigorous validation** against independent scenarios and simple baselines. Building against an **emulated plant with deliberate structural and parametric mismatch** allows a full demonstration without plant access while keeping the evaluation honest. The strongest prototypes are narrowly scoped around one decision, adopt an advisory-first and safety-independent architecture, quantify their performance and validated envelope, and are packaged reproducibly with clear documentation. Results from an emulated plant demonstrate methodology and architecture rather than real-world performance, and any transition to a real process requires additional validation, security review, and safety engineering.

### Related Topics

- **Next Steps:**
  - First-principles modeling of chemical and thermal processes (mass, energy, and momentum balances)
  - Nonlinear state estimation: EKF, UKF, particle filters, and moving-horizon estimation
  - Observability, identifiability, and experimental design for process parameter estimation
  - Soft sensors and inferential quality estimation in process industries
  - Hybrid modeling: physics-informed neural networks and residual learning
  - OPC UA information modeling, ISA-95 hierarchies, and Asset Administration Shell
  - Process fault detection and diagnosis: PCA (Hotelling's $T^2$, SPE), CUSUM, and residual-based methods
  - Model predictive control and real-time optimization with digital twins
  - Data quality engineering for industrial time series
  - FMI/FMU co-simulation and Modelica-based plant models
  - Industrial cybersecurity for twins: IEC 62443, NIST SP 800-82, and OT/IT segmentation
  - Validation and credibility assessment of process models
  - Predictive maintenance and remaining-useful-life estimation for rotating and thermal equipment
  - Portfolio presentation: validation reports, reproducible pipelines, and demo storytelling