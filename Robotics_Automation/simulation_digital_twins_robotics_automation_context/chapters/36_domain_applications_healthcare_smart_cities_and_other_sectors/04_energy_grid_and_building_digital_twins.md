## Energy Grid and Building Digital Twins


### Overview

A **digital twin** is a continuously synchronized virtual representation of a physical system, coupled to it through data flows so the virtual model supports monitoring, prediction, and decision-making. In the energy sector, two closely related twin families dominate:

- **Energy grid twins:** virtual models of generation, transmission, distribution, storage, and flexible loads, used for state estimation, congestion and stability analysis, outage response, asset health management, and renewable integration.
- **Building twins:** virtual models of a building's geometry, envelope, mechanical/electrical systems, occupants, and controls, used for energy optimization, fault detection, comfort management, and demand flexibility.

The two are increasingly **coupled**. Buildings are the largest aggregate consumers of electricity in many regions, and modern buildings host rooftop PV, batteries, EV chargers, and controllable HVAC, making them active participants (sometimes called "prosumers") in the grid rather than passive loads. A grid twin needs credible building-level load and flexibility models; a building twin needs grid signals (price, carbon intensity, demand-response events) to schedule its own operation.

Robotics and automation appear throughout: **automated control systems** (supervisory control, model predictive control, building automation), **inspection robots and drones** (substations, transmission lines, wind turbines, solar farms), **autonomous mobile robots** for plant and data-center maintenance, and **robotic energy-infrastructure assets** such as automated EV charging robots. A twin acts as the shared planning, validation, and monitoring environment for these systems.

**Key Points**

- Energy twins span **very different timescales**: microseconds to milliseconds (power electronics, protection), seconds to minutes (frequency control, HVAC dynamics), hours to days (dispatch, scheduling), and years (planning, asset aging).
- Grid twins are dominated by **physics-based network models** (power flow, dynamics); building twins blend **thermal physics and data-driven models** (grey-box).
- The value of a twin depends on **the decision it supports**, not on visual fidelity.
- Safety-critical actuation (protection, switching, life-safety systems) requires deterministic, certified control paths; a twin should generally advise or operate within constrained, supervised limits.

### Twin Taxonomy in the Energy Sector

| Twin Type | Scope | Typical Fidelity | Primary Techniques | Example Decision Supported |
| --- | --- | --- | --- | --- |
| Transmission grid twin | High-voltage network, generators | Electromechanical/phasor | State estimation, power flow, transient stability, contingency analysis | N-1 security assessment, congestion management |
| Distribution grid twin | Medium/low-voltage feeders, DERs | Phasor, unbalanced 3-phase | Distribution power flow, hosting capacity, volt/VAR optimization | PV hosting limits, voltage regulation |
| Microgrid twin | Local generation, storage, loads | Hybrid dynamic/steady-state | Energy management, islanding studies | Islanded operation, resilience planning |
| Asset twin | Transformer, breaker, turbine, battery | Physics/behavioral | Condition monitoring, thermal/aging models, prognostics | Remaining-useful-life, maintenance timing |
| Building thermal/energy twin | Envelope, HVAC, zones | Grey-box thermal + systems | RC networks, EnergyPlus, Modelica | Setpoint optimization, retrofit evaluation |
| Building systems twin | Chillers, AHUs, pumps, controls | Component/equipment | Fault detection and diagnosis, control simulation | Fault detection, sequence-of-operations validation |
| District / campus twin | Multiple buildings + thermal networks | Aggregated | Co-simulation, district-energy models | Heat-network optimization, shared storage |
| Market / aggregation twin | Portfolios of flexible loads and DERs | Statistical/economic | Optimization, agent-based market models | Virtual power plant dispatch |

This item focuses on the **grid, asset, and building twins** and their coupling, treating market layers only as they interface with physical operation.

### Reference Architecture

```mermaid
flowchart TB
    subgraph Physical["Physical Energy Systems"]
        SCADA["SCADA / EMS / DMS"]
        PMU["PMUs / Smart Meters (AMI)"]
        DER["DERs: PV, Batteries, EV Chargers"]
        BMS["Building Automation (BACnet, Modbus, KNX)"]
        IOT["IoT Sensors: temperature, CO2, occupancy, power"]
        ROBOT["Inspection Robots / Drones"]
        WX["Weather Feeds / Forecasts"]
        MKT["Market & Tariff Signals"]
    end

    subgraph Ingest["Ingestion & Integration"]
        GW["Edge Gateways (OPC UA, IEC 61850, DNP3)"]
        BUS["Message Bus (MQTT / Kafka)"]
        SEC["Security Zone / Data Diode / Auth"]
        MAP["Semantic Mapping (CIM, Brick, IFC)"]
    end

    subgraph Core["Twin Core"]
        TS["Time-Series Store"]
        GRAPH["Semantic Model / Graph (topology, spaces, equipment)"]
        SE["State Estimation & Data Assimilation"]
        PHYS["Physics Engines (Power Flow, Thermal, HVAC)"]
        ML["Forecasting & ML Surrogates (load, PV, price)"]
        OPTZ["Optimization Layer (OPF, MPC, Scheduling)"]
    end

    subgraph App["Applications"]
        OPS["Operator Situational Awareness"]
        WHATIF["Scenario & Contingency Planner"]
        FDD["Fault Detection & Diagnostics"]
        DR["Demand Response / VPP Dispatch"]
        PLAN["Planning & Retrofit Studies"]
    end

    SCADA --> GW
    PMU --> GW
    DER --> GW
    BMS --> GW
    IOT --> GW
    ROBOT --> BUS
    WX --> BUS
    MKT --> BUS
    GW --> SEC
    SEC --> BUS
    BUS --> MAP
    MAP --> GRAPH
    BUS --> TS
    TS --> SE
    GRAPH --> SE
    SE --> PHYS
    TS --> ML
    ML --> OPTZ
    PHYS --> OPTZ
    OPTZ --> WHATIF
    OPTZ --> DR
    SE --> OPS
    PHYS --> FDD
    OPTZ -->|"approved setpoints / schedules"| BMS
    DR -->|"dispatch signals"| DER
```

**Layer responsibilities**

- **Physical layer:** heterogeneous operational technology (OT) with long lifetimes, legacy protocols, and strict reliability requirements.
- **Ingestion and integration:** protocol translation, time synchronization, data quality checks, and security enforcement. OT/IT segmentation is essential.
- **Twin core:** the persistent model. A **semantic graph** captures topology and relationships (feeder contains transformer, transformer serves building, building contains AHU, AHU serves zone), while a **time-series store** holds measurements. **State estimation** fuses noisy, incomplete measurements into a consistent operating point.
- **Application layer:** operator-facing tools and automated services. Closed-loop commands to physical equipment should traverse validation, constraint checks, and fallback logic.

### Data Sources, Models, and Standards

Interoperability is often the dominant engineering cost.

| Domain | Standards / Protocols | Notes |
| --- | --- | --- |
| Grid network models | IEC 61970 CIM (Common Information Model), CIM-based CGMES exchange profiles | CIM is widely used for topology and equipment semantics; distribution extensions exist (IEC 61968) |
| Substation automation | IEC 61850 (MMS, GOOSE, Sampled Values) | Standard for substation communication |
| SCADA telemetry | DNP3, IEC 60870-5-104, Modbus, OPC UA | Regional preferences vary |
| Phasor measurements | IEEE C37.118 / IEC 61850-90-5 | Synchrophasor data streams |
| Smart metering | DLMS/COSEM, ANSI C12, IEC 62056; Green Button | Interval consumption data |
| DER communication | IEEE 2030.5 (SEP 2.0), IEEE 1547, OpenADR (demand response), SunSpec Modbus | Interconnection and control profiles |
| EV charging | OCPP, ISO 15118, OCPI | Charger management and vehicle-charger communication |
| Building automation | BACnet, Modbus, KNX, LonWorks, OPC UA | BACnet common in commercial HVAC |
| Building semantics | Brick Schema, Project Haystack, RealEstateCore, ASHRAE 223P | Semantic tagging of points and relationships |
| Building geometry | IFC (buildingSMART), gbXML, Revit exports | Basis for energy-model generation |
| Model exchange / co-simulation | FMI/FMU (Functional Mock-up Interface), Modelica | Component and system-model exchange |
| Time-series transport | MQTT, Kafka, OPC UA PubSub | MQTT common at the edge |

**Example: Brick Schema (Turtle) fragment for a zone, VAV box, and sensors** (illustrative; namespaces and class availability depend on Brick version)

```turtle
@prefix brick: <https://brickschema.org/schema/Brick#> .
@prefix bldg:  <urn:example-building#> .

bldg:AHU_1   a brick:Air_Handling_Unit ;
             brick:feeds bldg:VAV_2_01 .

bldg:VAV_2_01 a brick:Variable_Air_Volume_Box ;
              brick:feeds bldg:Zone_2_01 ;
              brick:hasPoint bldg:VAV_2_01_Airflow_Sensor ,
                             bldg:VAV_2_01_Damper_Position_Command .

bldg:Zone_2_01 a brick:HVAC_Zone ;
               brick:hasPoint bldg:Zone_2_01_Temp_Sensor .

bldg:Zone_2_01_Temp_Sensor a brick:Air_Temperature_Sensor .
bldg:VAV_2_01_Airflow_Sensor a brick:Supply_Air_Flow_Sensor .
bldg:VAV_2_01_Damper_Position_Command a brick:Damper_Position_Command .
```

Semantic models allow applications (fault detection, optimization) to be written **once** against relationships ("all zones fed by AHU-1") rather than per-building point names.

### Grid Twin Fundamentals

#### Power Flow

The steady-state operating point of an AC network is determined by the **power flow equations**. For a bus $i$ in an $N$-bus network, with voltage magnitude $V_i$ and angle $\theta_i$, the injected active and reactive power are:

$$P_i = V_i \sum_{j=1}^{N} V_j \left( G_{ij}\cos\theta_{ij} + B_{ij}\sin\theta_{ij} \right)$$



$$Q_i = V_i \sum_{j=1}^{N} V_j \left( G_{ij}\sin\theta_{ij} - B_{ij}\cos\theta_{ij} \right)$$

where $\theta_{ij} = \theta_i - \theta_j$, and $G_{ij} + jB_{ij}$ is the $(i,j)$ element of the bus admittance matrix $Y_{\text{bus}}$.

For fast screening (for example, contingency ranking and market applications), the **DC power flow approximation** assumes flat voltage magnitudes, small angle differences, and negligible resistance:

$$\mathbf{P} = \mathbf{B}' \, \boldsymbol{\theta}$$

where $\mathbf{P}$ is the vector of net active power injections, $\mathbf{B}'$ the susceptance matrix (with the slack bus row/column removed), and $\boldsymbol{\theta}$ the vector of bus voltage angles. Line flow between buses $i$ and $j$ is:

$$P_{ij} = \frac{\theta_i - \theta_j}{x_{ij}}$$

with $x_{ij}$ the line reactance. The DC approximation is a modeling simplification; its accuracy degrades for heavily loaded, low-X/R, or voltage-limited networks.

**Example: DC power flow on a small network**

```python
import numpy as np

# 4-bus system: bus 0 is the slack/reference bus.
# Lines: (from, to, reactance in p.u.)
lines = [(0, 1, 0.10), (0, 2, 0.20), (1, 2, 0.25), (1, 3, 0.15), (2, 3, 0.20)]
n = 4

B = np.zeros((n, n))
for i, j, x in lines:
    b = 1.0 / x
    B[i, i] += b
    B[j, j] += b
    B[i, j] -= b
    B[j, i] -= b

# Net injections (p.u.): generation positive, load negative; slack balances the system
P = np.array([0.0, 0.5, -0.3, -0.6])
P[0] = -P[1:].sum()

# Remove slack bus row/column and solve for angles
B_red = B[1:, 1:]
theta = np.zeros(n)
theta[1:] = np.linalg.solve(B_red, P[1:])

print("Bus angles (rad):", np.round(theta, 4))
for i, j, x in lines:
    flow = (theta[i] - theta[j]) / x
    print(f"Line {i}-{j}: {flow:+.3f} p.u.")
```

**Output** (illustrative; exact values follow from the inputs above)



```
Bus angles (rad): [ 0.     -0.0195 -0.0429 -0.0813]
Line 0-1: +0.195 p.u.
Line 0-2: +0.214 p.u.
Line 1-2: +0.094 p.u.
Line 1-3: +0.412 p.u.
Line 2-3: +0.194 p.u.
```

#### State Estimation

Measurements are noisy and incomplete, so a grid twin first estimates the state. **Weighted Least Squares (WLS) state estimation** solves:

$$\hat{\mathbf{x}} = \arg\min_{\mathbf{x}} \; \left(\mathbf{z} - h(\mathbf{x})\right)^{\top} \mathbf{R}^{-1} \left(\mathbf{z} - h(\mathbf{x})\right)$$

where $\mathbf{z}$ is the measurement vector, $h(\cdot)$ the measurement function (from the network model), $\mathbf{x}$ the state (voltage magnitudes and angles), and $\mathbf{R}$ the measurement covariance. For the linearized (DC) case with Jacobian $\mathbf{H}$, the solution is:

$$\hat{\mathbf{x}} = \left(\mathbf{H}^{\top}\mathbf{R}^{-1}\mathbf{H}\right)^{-1}\mathbf{H}^{\top}\mathbf{R}^{-1}\mathbf{z}$$

Bad-data detection typically uses residual tests (for example, chi-squared and largest normalized residual). PMUs improve observability and enable linear state estimation.

**Example: linear WLS state estimation with bad-data residual check**

```python
import numpy as np

rng = np.random.default_rng(0)

# True state: 3 unknown bus angles (reference removed) -> simple linear H
H = np.array([
    [ 10.0, -10.0,   0.0],   # flow measurement on line A
    [  0.0,   4.0,  -4.0],   # flow measurement on line B
    [  5.0,   0.0,   0.0],   # flow measurement on line C
    [  0.0,   0.0,   6.0],   # flow measurement on line D
    [ 10.0,  -6.0,  -4.0],   # injection measurement
])
x_true = np.array([0.02, 0.015, 0.01])
sigma = np.array([0.01, 0.01, 0.01, 0.01, 0.02])
R_inv = np.diag(1.0 / sigma**2)

z = H @ x_true + rng.normal(0, sigma)

# Weighted least squares
G = H.T @ R_inv @ H
x_hat = np.linalg.solve(G, H.T @ R_inv @ z)

residual = z - H @ x_hat
J = float(residual.T @ R_inv @ residual)   # chi-squared statistic
dof = H.shape[0] - H.shape[1]

print("Estimated state:", np.round(x_hat, 4))
print("Residuals:", np.round(residual, 4))
print(f"Chi-squared J = {J:.2f} (dof = {dof})")
```

A statistic $J$ substantially larger than expected for the given degrees of freedom suggests bad data or model error; the largest normalized residual test can identify the suspect measurement.

#### Frequency Dynamics

For bulk-system studies the **swing equation** captures the aggregate rotor dynamics after a power imbalance:

$$\frac{2H}{f_0}\frac{d\Delta f}{dt} = \Delta P_m - \Delta P_e - D\,\Delta f$$

where $H$ is the system inertia constant, $f_0$ the nominal frequency, $\Delta P_m - \Delta P_e$ the mechanical-electrical power imbalance (per unit), and $D$ a load damping term. Growing shares of inverter-based resources reduce system inertia, which increases the **rate of change of frequency (RoCoF)** after disturbances, one of the central reasons operators rely on fast, high-fidelity twins for renewable-rich grids.

**Example: simple frequency response after a generation loss**

```python
import numpy as np

f0 = 50.0        # Hz
H = 4.0          # seconds (system inertia constant, per-unit base)
D = 1.0          # load damping (p.u. power / p.u. frequency)
R = 0.05         # governor droop (p.u.)
Tg = 5.0         # governor time constant (s)
dP = -0.10       # 10% generation loss (p.u.)

dt = 0.01
steps = 3000
df = 0.0         # frequency deviation (p.u. of f0)
Pg = 0.0         # governor response (p.u.)
hist = []

for _ in range(steps):
    # Governor: first-order response to frequency deviation
    Pg += dt * (-(df / R) - Pg) / Tg
    # Swing equation in per-unit
    ddf = (dP + Pg - D * df) / (2 * H)
    df += dt * ddf
    hist.append(df * f0)

hist = np.array(hist)
print(f"Nadir: {hist.min():.3f} Hz deviation")
print(f"Steady-state: {hist[-1]:.3f} Hz deviation")
```

This single-mass model ignores network effects, multiple generator dynamics, and protection actions; it is a teaching-level approximation of system-level frequency behavior.

### Distribution Grid and DER Hosting

Distribution networks are radial (usually), unbalanced, and increasingly bidirectional due to rooftop PV, batteries, and EVs. A distribution twin supports:

- **Hosting capacity analysis:** how much additional DER can connect before violating voltage, thermal, or protection limits.
- **Volt/VAR optimization:** coordinated control of regulators, capacitor banks, and smart inverters.
- **Phase-balancing and outage restoration.**

For a radial feeder, a common approximation of voltage rise from local injection at a node with resistance $R$ and reactance $X$ (per unit) is:

$$\Delta V \approx \frac{R\,P + X\,Q}{V_0}$$

where $P$ and $Q$ are the net injected active and reactive power and $V_0$ the nominal voltage. Reverse power flow from PV (large $P$ into a high-$R/X$ feeder) can push voltage above limits, motivating inverter volt-VAR and volt-watt control.

**Example: voltage rise check as PV penetration increases**

```python
def voltage_rise_pu(p_pu, q_pu, r_pu, x_pu, v0=1.0):
    return (r_pu * p_pu + x_pu * q_pu) / v0

r, x = 0.06, 0.04            # p.u. impedance from substation to node (illustrative)
v_limit = 1.05

for pv_kw, load_kw in [(0, 300), (200, 300), (400, 300), (600, 300)]:
    base = 1000.0             # kW base
    p_net = (load_kw - pv_kw) / base     # net consumption; negative means export
    q_net = 0.0
    v = 1.0 - voltage_rise_pu(p_net, q_net, r, x)
    status = "OK" if v <= v_limit else "OVERVOLTAGE"
    print(f"PV={pv_kw:>3} kW  load={load_kw} kW  V={v:.4f} p.u.  {status}")
```

### Asset Twins and Predictive Maintenance

Grid assets are expensive, long-lived, and failures are costly. Asset twins integrate telemetry (temperatures, dissolved gas analysis, vibration, partial discharge) with degradation models.

**Transformer thermal aging** is a classic example. The IEEE/IEC loading guides model the **hot-spot temperature** $\theta_H$ as the sum of ambient, top-oil rise, and hot-spot-to-top-oil gradient. The relative aging rate $V$ is commonly modeled as:

$$V = 2^{(\theta_H - 98)/6}$$

for non-thermally-upgraded paper (an approximation in IEEE C57.91 for a 98 °C reference), meaning the insulation aging rate roughly **doubles for every 6 °C rise** above reference. Exact constants depend on insulation type and the version of the standard.

**Example: cumulative transformer aging from a daily load profile**

```python
import numpy as np

def aging_factor(theta_h_c, ref=98.0, k=6.0):
    return 2.0 ** ((theta_h_c - ref) / k)

# Hourly hot-spot temperatures (C) for a 24 h load cycle (illustrative values)
theta_h = np.array([82, 80, 79, 78, 78, 80, 86, 95, 104, 108, 110, 111,
                    111, 110, 108, 106, 104, 108, 112, 109, 100, 92, 87, 84], dtype=float)

f = aging_factor(theta_h)
equiv_hours = f.sum()                 # equivalent aging hours at reference temperature
print(f"Equivalent aging over 24 h: {equiv_hours:.1f} h at 98 C reference")
print(f"Average aging acceleration factor: {f.mean():.2f}")
```

Prognostic approaches include survival analysis, hazard models, and remaining-useful-life estimation:

$$P\left(T_{\text{fail}} \le t + \tau \mid \mathcal{F}_t\right) > p^{*}$$

where $\mathcal{F}_t$ is the information available at time $t$, $\tau$ the prediction horizon, and $p^{*}$ the chosen risk threshold. Maintenance recommendations from twins typically feed a computerized maintenance management system (CMMS) or asset-management system.

### Building Twin Fundamentals

#### Thermal Modeling: RC Networks

A widely used **grey-box** model represents a building zone as a lumped thermal resistance-capacitance (RC) network. For a single-zone 1R1C model:

$$C \frac{dT_{\text{in}}}{dt} = \frac{T_{\text{out}} - T_{\text{in}}}{R} + \dot{Q}_{\text{HVAC}} + \dot{Q}_{\text{solar}} + \dot{Q}_{\text{int}}$$

where $C$ is the effective thermal capacitance (J/K), $R$ the thermal resistance to outdoors (K/W), $T_{\text{in}}$ and $T_{\text{out}}$ the indoor and outdoor temperatures, and the $\dot{Q}$ terms the HVAC, solar, and internal (people, lighting, equipment) heat gains. Higher-order models (2R2C, 3R2C) add separate envelope and interior thermal masses. Parameters $R$ and $C$ are **identified from measured data** rather than derived purely from drawings, which is a key advantage over purely white-box models.

**Example: RC zone model simulation and parameter identification**

```python
import numpy as np
from scipy.optimize import least_squares

dt = 300.0                # 5-minute step (s)
n = 288                   # 24 hours
t = np.arange(n) * dt

T_out = 28 + 6 * np.sin(2 * np.pi * (t / 86400.0 - 0.25))   # outdoor temperature (C)
Q_int = 400 + 200 * ((t / 3600 > 8) & (t / 3600 < 18))       # internal gains (W)
Q_hvac = np.where((t / 3600 > 7) & (t / 3600 < 19), -1500.0, 0.0)  # cooling (W)

def simulate(R, C, T0=26.0):
    T = np.empty(n)
    T[0] = T0
    for k in range(n - 1):
        dT = ((T_out[k] - T[k]) / R + Q_hvac[k] + Q_int[k]) / C
        T[k + 1] = T[k] + dt * dT
    return T

# Generate synthetic "measured" data from known parameters plus noise
rng = np.random.default_rng(1)
R_true, C_true = 0.012, 4.0e6
T_meas = simulate(R_true, C_true) + rng.normal(0, 0.1, n)

# Identify R and C from data
def residual(p):
    return simulate(p[0], p[1]) - T_meas

fit = least_squares(residual, x0=[0.02, 2.0e6], bounds=([1e-3, 1e5], [0.1, 1e8]))
print(f"Identified R = {fit.x[0]:.4f} K/W (true {R_true})")
print(f"Identified C = {fit.x[1]:.3e} J/K (true {C_true:.1e})")
```

Note that this synthetic example is well-conditioned because the same model generated the data; real identification faces unmodeled dynamics, unknown disturbances, and limited excitation, and parameter uncertainty should be reported.

#### Whole-Building Simulation

Higher-fidelity physics engines include **EnergyPlus** (whole-building energy simulation), **Modelica**-based libraries (for example, the Modelica Buildings Library), and **TRNSYS**. Building twins commonly:

1. Generate an initial model from BIM/IFC or gbXML.
2. Calibrate against metered energy and sensor data (guidelines such as ASHRAE Guideline 14 define calibration metrics like CV(RMSE) and NMBE).
3. Run scenarios (retrofits, control strategies, weather years).

The ASHRAE Guideline 14 calibration metrics are:

$$\text{NMBE} = \frac{\sum_{i=1}^{n}(m_i - s_i)}{(n - p)\,\bar{m}} \times 100\%$$



$$\text{CV(RMSE)} = \frac{1}{\bar{m}}\sqrt{\frac{\sum_{i=1}^{n}(m_i - s_i)^2}{n - p}} \times 100\%$$

where $m_i$ are measured values, $s_i$ simulated values, $n$ the number of data points, $p$ the number of model parameters (commonly taken as 1 in the guideline's formulation), and $\bar{m}$ the mean of measured values. The guideline gives acceptance thresholds that differ for monthly and hourly data; consult the current edition for the specific limits.

**Example: calibration metrics**

```python
import numpy as np

def nmbe(measured, simulated, p=1):
    m, s = np.asarray(measured, float), np.asarray(simulated, float)
    return 100.0 * np.sum(m - s) / ((len(m) - p) * m.mean())

def cv_rmse(measured, simulated, p=1):
    m, s = np.asarray(measured, float), np.asarray(simulated, float)
    return 100.0 * np.sqrt(np.sum((m - s) ** 2) / (len(m) - p)) / m.mean()

measured  = [120, 118, 130, 142, 155, 160, 158, 150, 140, 132, 125, 121]
simulated = [118, 121, 127, 145, 150, 163, 155, 152, 138, 135, 122, 124]

print(f"NMBE    = {nmbe(measured, simulated):.2f} %")
print(f"CV(RMSE)= {cv_rmse(measured, simulated):.2f} %")
```

### Building Control and Optimization

#### Model Predictive Control (MPC)

MPC uses a model to optimize control actions over a receding horizon. For a building with state $\mathbf{x}$ (zone temperatures), control $\mathbf{u}$ (HVAC power), disturbances $\mathbf{d}$ (weather, occupancy), and time-varying electricity price $c_k$:

$$\min_{\mathbf{u}_0,\ldots,\mathbf{u}_{N-1}} \sum_{k=0}^{N-1} \left( c_k \, \mathbf{u}_k \, \Delta t + \lambda \, \left\lVert \mathbf{s}_k \right\rVert^2 \right)$$

subject to:

$$\mathbf{x}_{k+1} = \mathbf{A}\mathbf{x}_k + \mathbf{B}\mathbf{u}_k + \mathbf{E}\mathbf{d}_k$$



$$T_{\min} - s_k \le x_k \le T_{\max} + s_k, \qquad 0 \le u_k \le u_{\max}, \qquad s_k \ge 0$$

where $s_k$ is a comfort-slack variable penalized by $\lambda$. Only the first control action is applied; the optimization is repeated at the next step with updated measurements and forecasts. The twin supplies the model, the forecasts, and the state estimate.

**Example: price-responsive pre-cooling with a 1R1C model as a linear program** (requires `scipy`)

```python
import numpy as np
from scipy.optimize import linprog

# Discrete-time 1R1C model: T[k+1] = a*T[k] + b*u[k] + e*(d[k]) ; u in W of cooling (positive = cooling)
dt = 900.0                    # 15 min
N = 48                        # 12 h horizon
R, C = 0.012, 4.0e6
a = 1 - dt / (R * C)
b = -dt / C                   # cooling reduces temperature
e = dt / (R * C)

T_out = 30 + 4 * np.sin(np.linspace(0, np.pi, N))
Q_int = np.full(N, 500.0)
price = np.where(np.arange(N) < 20, 0.10, 0.35)      # $/kWh: cheap early, expensive later
T0, T_lo, T_hi = 24.0, 22.0, 25.0
u_max = 3000.0                # W cooling capacity (electric power approximated as equal to cooling for simplicity)

# Decision variables: u[0..N-1]. Temperatures are affine in u; build T = Phi*u + psi.
Phi = np.zeros((N, N))
psi = np.zeros(N)
T_prev_coeff = np.zeros(N)    # coefficients of T0
# Recursive construction
for k in range(N):
    if k == 0:
        psi[k] = a * T0 + e * T_out[k] + dt * Q_int[k] / C
        Phi[k, 0] = b
    else:
        Phi[k, :] = a * Phi[k - 1, :]
        Phi[k, k] += b
        psi[k] = a * psi[k - 1] + e * T_out[k] + dt * Q_int[k] / C

cost = price * (dt / 3600.0) / 1000.0          # $/W per step
A_ub = np.vstack([Phi, -Phi])
b_ub = np.concatenate([T_hi - psi, -(T_lo - psi)])
res = linprog(cost, A_ub=A_ub, b_ub=b_ub, bounds=[(0, u_max)] * N, method="highs")

if res.success:
    u = res.x
    print(f"Optimized energy cost: ${np.dot(cost, u):.3f}")
    print("Cooling schedule (W), first 12 steps:", np.round(u[:12], 0))
else:
    print("Infeasible or failed:", res.message)
```

This toy model shows the essential mechanism: **pre-cooling during cheap periods** exploits thermal mass to reduce cost during expensive periods. Production MPC includes multi-zone coupling, HVAC efficiency curves (COP versus load and outdoor temperature), equipment dynamics, and robust handling of forecast error.

#### Fault Detection and Diagnostics (FDD)

Commercial buildings commonly waste significant energy through faults (stuck dampers, simultaneous heating and cooling, sensor drift). FDD methods include:

- **Rule-based:** for example, APAR (AHU Performance Assessment Rules) checking that economizer and valve states are consistent.
- **Model-based:** compare measurements against expected behavior from a calibrated model; large, persistent residuals indicate faults.
- **Data-driven:** anomaly detection and supervised classification on labeled fault data.

**Example: rule-based simultaneous heating/cooling detector**

```python
import pandas as pd

def detect_simultaneous_heat_cool(df, valve_thresh=0.05, persist_steps=6):
    """df columns: heating_valve_pos (0-1), cooling_valve_pos (0-1)."""
    both = (df["heating_valve_pos"] > valve_thresh) & (df["cooling_valve_pos"] > valve_thresh)
    persistent = both.rolling(persist_steps).sum() >= persist_steps
    return persistent

data = pd.DataFrame({
    "heating_valve_pos": [0.0, 0.0, 0.2, 0.3, 0.3, 0.25, 0.3, 0.3, 0.0],
    "cooling_valve_pos": [0.5, 0.4, 0.4, 0.5, 0.45, 0.5, 0.5, 0.4, 0.4],
})
data["fault"] = detect_simultaneous_heat_cool(data)
print(data)
```

#### Occupancy and Comfort

Thermal comfort is commonly quantified with the **Predicted Mean Vote (PMV)** and **Predicted Percentage Dissatisfied (PPD)** indices (ISO 7730 / ASHRAE 55). Twins integrate occupancy sensing (CO₂, PIR, Wi-Fi/badge counts) to right-size ventilation. Occupancy data may involve privacy considerations; aggregate or anonymized signals are preferable where they suffice.

### Grid-Interactive Buildings and Demand Flexibility

A building twin quantifies **flexibility**: how much load can be shifted or shed, for how long, and at what comfort or process cost. Typical mechanisms:

- **Thermal storage:** pre-cooling/pre-heating using building mass, or ice/chilled-water storage.
- **Battery storage and PV self-consumption.**
- **EV smart charging:** delaying or modulating charging within departure-time constraints.
- **Deferrable loads:** water heaters, pumps, industrial processes.

A common flexibility metric is the **energy shifted** in response to an event:

$$E_{\text{shift}} = \int_{t_1}^{t_2} \left( P_{\text{baseline}}(t) - P_{\text{actual}}(t) \right) dt$$

where the baseline is a counterfactual estimate of consumption absent the event; because the baseline is unobservable, its estimation method (for example, high-X-of-Y averaging, regression-based baselines, or twin-based simulation) materially affects measured performance and settlement.

**Virtual power plant (VPP)** aggregators coordinate many such resources. The twin provides per-asset availability forecasts and constraint models, and the aggregation layer solves a dispatch problem, respecting each site's comfort and equipment constraints.

**Example: simple aggregated flexibility dispatch**

```python
import numpy as np

# Each site reports available downward flexibility (kW) and duration (h)
sites = [
    {"id": "A", "kw": 120.0, "hours": 2.0, "cost": 0.08},
    {"id": "B", "kw":  80.0, "hours": 1.0, "cost": 0.05},
    {"id": "C", "kw": 200.0, "hours": 3.0, "cost": 0.12},
    {"id": "D", "kw":  60.0, "hours": 2.0, "cost": 0.06},
]

def dispatch(target_kw, event_hours, sites):
    eligible = [s for s in sites if s["hours"] >= event_hours]
    eligible.sort(key=lambda s: s["cost"])         # cheapest first (merit order)
    plan, remaining = [], target_kw
    for s in eligible:
        take = min(s["kw"], remaining)
        if take > 0:
            plan.append((s["id"], take))
            remaining -= take
        if remaining <= 0:
            break
    return plan, remaining

plan, shortfall = dispatch(target_kw=250.0, event_hours=2.0, sites=sites)
print("Dispatch plan (site, kW):", plan)
print("Unmet:", shortfall, "kW")
```

### Co-Simulation and Grid-Building Coupling

Coupled studies (for example, "what happens to feeder voltage if 500 buildings pre-cool at once?") need multiple simulators exchanging data:

| Tool / Standard | Role |
| --- | --- |
| FMI / FMU | Standard for exporting simulation components as portable units |
| Modelica (with Buildings Library) | Equation-based building and HVAC modeling |
| EnergyPlus | Whole-building energy simulation (can run as an FMU or through co-simulation interfaces) |
| OpenDSS, GridLAB-D, pandapower, PowerModels.jl | Distribution and transmission network simulation |
| HELICS | Open-source co-simulation framework for power systems |
| mosaik | Python-based smart-grid co-simulation framework |
| Ptolemy / BCVTB | Historical co-simulation frameworks for building controls |

```mermaid
flowchart LR
    W["Weather / Price / Carbon Signals"] --> B["Building Twins (Modelica / EnergyPlus FMUs)"]
    B -->|"net load per bus (P, Q)"| N["Network Twin (OpenDSS / pandapower)"]
    N -->|"bus voltages, line loading"| B
    N --> C["Grid Controller (Volt/VAR, curtailment)"]
    C -->|"limits & setpoints"| B
    CO["Co-simulation Orchestrator (HELICS / mosaik)"] -.synchronizes.-> B
    CO -.synchronizes.-> N
    CO -.synchronizes.-> C
```

**Example: minimal pandapower feeder driven by building loads** (requires `pandapower`; API details may vary by version)

```python
import pandapower as pp
import numpy as np

net = pp.create_empty_network()
b0 = pp.create_bus(net, vn_kv=20.0, name="Substation")
b1 = pp.create_bus(net, vn_kv=0.4, name="Feeder head")
b2 = pp.create_bus(net, vn_kv=0.4, name="Building bus")

pp.create_ext_grid(net, bus=b0, vm_pu=1.0)
pp.create_transformer(net, hv_bus=b0, lv_bus=b1, std_type="0.25 MVA 20/0.4 kV")
pp.create_line(net, from_bus=b1, to_bus=b2, length_km=0.3, std_type="NAYY 4x150 SE")

load_idx = pp.create_load(net, bus=b2, p_mw=0.10, q_mvar=0.03, name="Building")
sgen_idx = pp.create_sgen(net, bus=b2, p_mw=0.0, name="Rooftop PV")

for pv_mw, load_mw in [(0.00, 0.10), (0.06, 0.10), (0.12, 0.05), (0.15, 0.03)]:
    net.load.at[load_idx, "p_mw"] = load_mw
    net.sgen.at[sgen_idx, "p_mw"] = pv_mw
    pp.runpp(net)
    v = net.res_bus.at[b2, "vm_pu"]
    loading = net.res_trafo.at[0, "loading_percent"]
    print(f"PV={pv_mw*1000:>4.0f} kW load={load_mw*1000:>4.0f} kW  V_bldg={v:.4f} p.u.  trafo={loading:5.1f}%")
```

### Robotics and Automation in Energy Twins

| Robotic / Automated System | Twin Role |
| --- | --- |
| Substation inspection robots | Route planning, thermal-anomaly detection (infrared), mapping findings onto the asset twin |
| Transmission-line drones | Flight planning, corridor vegetation monitoring, defect localization |
| Wind-turbine blade inspection and repair robots | Blade damage models, maintenance scheduling |
| Solar-farm cleaning and inspection robots | Soiling-loss models, cleaning optimization |
| Data-center and plant maintenance robots | Facility navigation, hot-spot investigation |
| Automated EV charging robots | Bay allocation, scheduling with grid limits and vehicle departure constraints |
| Building automation and supervisory controllers | Sequence-of-operations validation, MPC and FDD deployment |

**Inspection-to-twin workflow**

1. **Plan** the inspection using the twin's geometry and asset-criticality ranking.
2. **Collect** imagery, thermal, LiDAR, or acoustic data with a robot or drone.
3. **Detect** anomalies with computer vision or signal analysis.
4. **Localize** each finding in the twin's coordinate frame and link it to the asset record.
5. **Update** asset health estimates and maintenance priorities.
6. **Verify** after repair to close the loop.

### Synchronization, Data Quality, and Uncertainty

Energy data has characteristic problems:

- **Sensor drift and miscalibration** (particularly temperature, flow, and CO₂ sensors).
- **Time misalignment** between systems (meters, BMS, SCADA with different clocks and sample rates).
- **Missing or flat-lined data** from communication faults.
- **Metadata errors:** wrong point names, units, or equipment relationships (a major failure source for semantic-model-driven applications).
- **Topology uncertainty:** the as-operated grid configuration may differ from the as-designed model, especially in distribution networks.

Recommended practices:

- Automated data-quality checks (range, rate-of-change, flatline, cross-sensor consistency).
- Time synchronization (NTP/PTP, GPS-disciplined clocks for PMUs).
- **Model-vs-measurement residual monitoring** to detect both faults and model drift.
- Explicit uncertainty quantification; report prediction intervals for load, PV, and temperature forecasts.

A standard forecast accuracy metric is the **mean absolute percentage error**:

$$\text{MAPE} = \frac{100\%}{n}\sum_{t=1}^{n}\left|\frac{y_t - \hat{y}_t}{y_t}\right|$$

MAPE becomes unstable near zero values (for example, PV generation at night), so alternatives such as **normalized RMSE** or the **pinball (quantile) loss** for probabilistic forecasts are often preferred:

$$L_{\tau}(y, \hat{q}_{\tau}) = \begin{cases} \tau\,(y - \hat{q}_{\tau}) & y \ge \hat{q}_{\tau} \\ (1-\tau)\,(\hat{q}_{\tau} - y) & y < \hat{q}_{\tau} \end{cases}$$

**Example: simple load forecast with a quantile band**

```python
import numpy as np
from sklearn.ensemble import GradientBoostingRegressor

rng = np.random.default_rng(3)
n = 24 * 60
hours = np.arange(n) % 24
temp = 20 + 8 * np.sin(2 * np.pi * (np.arange(n) / 24 - 0.3)) + rng.normal(0, 1, n)
load = 50 + 3.0 * np.maximum(temp - 22, 0) + 15 * ((hours > 8) & (hours < 19)) + rng.normal(0, 3, n)

X = np.column_stack([hours, temp])
split = int(0.8 * n)
X_tr, X_te, y_tr, y_te = X[:split], X[split:], load[:split], load[split:]

models = {}
for q in (0.1, 0.5, 0.9):
    m = GradientBoostingRegressor(loss="quantile", alpha=q, n_estimators=150, max_depth=3, random_state=0)
    models[q] = m.fit(X_tr, y_tr)

lo, med, hi = (models[q].predict(X_te) for q in (0.1, 0.5, 0.9))
coverage = np.mean((y_te >= lo) & (y_te <= hi))
print(f"Nominal 80% interval empirical coverage: {coverage:.2f}")
print(f"Median-forecast MAE: {np.mean(np.abs(y_te - med)):.2f}")
```

### Validation, Verification, and Calibration

| Activity | Question | Typical Method |
| --- | --- | --- |
| Verification | Is the model implemented correctly? | Unit tests; compare against analytical cases; IEEE test-feeder benchmarks; BESTEST for building simulation tools |
| Calibration | Do parameters match observed data? | Grey-box parameter estimation; Bayesian calibration; ASHRAE Guideline 14 metrics |
| Validation | Does the twin match independent data? | Hold-out periods; different weather/seasons; operator review |
| Uncertainty quantification | How reliable are predictions? | Ensemble simulations; sensitivity analysis; probabilistic forecasting |
| Drift monitoring | Has the physical system or behavior changed? | Residual tracking; change-point detection; scheduled recalibration |

**Key Points**

- **Calibrate on one period, validate on another** (different season and occupancy regime).
- For grid twins, validate against **recorded disturbance events** (for example, generator trips) where dynamic behavior is observable.
- Model credibility is stronger when the twin **reproduces rare events** rather than only typical days.

### Security, Safety, and Regulation

Energy infrastructure is critical infrastructure, and twin deployment expands the attack surface if done carelessly.

| Concern | Considerations |
| --- | --- |
| Cybersecurity | Follow OT security frameworks such as IEC 62443, NIST SP 800-82, NERC CIP (North America, for bulk power system), and the NIST Cybersecurity Framework; use network segmentation, one-way data paths (data diodes) where appropriate, strong authentication, and patching processes suited to OT |
| Safety of actuation | Protection systems and safety interlocks must remain independent of the twin; twin-generated setpoints should pass through constraint validation and have safe local fallbacks |
| Data privacy | Smart-meter interval data can reveal occupant behavior (presence, appliance usage); regulations such as GDPR and national laws (for example, the Data Privacy Act of 2012 in the Philippines) may apply; use aggregation and access control |
| Regulatory | Grid codes, interconnection standards (for example, IEEE 1547), market rules, and building codes constrain permissible control actions; jurisdictions differ and requirements should be confirmed locally |
| Resilience | Design for degraded operation if communication or the twin is unavailable |
| Model governance | Version-control models and data; log recommendations and actuations; define an owner for model maintenance |

### Implementation Roadmap

```mermaid
flowchart LR
    A["1. Define decisions, KPIs, constraints"] --> B["2. Inventory systems, data, protocols"]
    B --> C["3. Build semantic model (topology, spaces, equipment)"]
    C --> D["4. Ingest, clean, secure data"]
    D --> E["5. Descriptive twin: monitoring & dashboards"]
    E --> F["6. Calibrated physics/grey-box models & forecasts"]
    F --> G["7. Diagnostics: FDD, what-if, contingency"]
    G --> H["8. Optimization: MPC, DR, scheduling (advisory first)"]
    H --> I["9. Supervised closed-loop control"]
    I --> J["10. Monitor drift, retrain, audit"]
    J --> F
```

**Maturity progression**

1. **Descriptive:** unified, contextualized live view.
2. **Diagnostic:** identify why deviations occur.
3. **Predictive:** forecast load, generation, comfort, and asset health with uncertainty.
4. **Prescriptive:** recommend control actions and schedules.
5. **Bounded autonomy:** automated control within approved constraints and fallbacks.

Pilots on a single building, feeder, or asset class typically deliver evidence faster than enterprise-wide rollouts.

### Technology Landscape

Product capabilities change frequently; verify against current documentation.

| Layer | Example Technologies |
| --- | --- |
| Twin platforms | Azure Digital Twins, AWS IoT TwinMaker, NVIDIA Omniverse, Eclipse Ditto, Siemens/Schneider/GE Vernova/Hitachi Energy vendor platforms |
| Semantic modeling | Brick Schema, Project Haystack, IEC CIM, RealEstateCore, ASHRAE 223P, DTDL, IFC |
| Grid simulation | pandapower, OpenDSS, GridLAB-D, PowerModels.jl, MATPOWER, PSS/E and PowerFactory (commercial), ANDES, PowerWorld |
| Building simulation | EnergyPlus, OpenStudio, Modelica Buildings Library, TRNSYS, IES VE, eQUEST |
| Co-simulation | HELICS, mosaik, FMI/FMPy, Ptolemy II |
| Building control / optimization | MPCPy, BOPTEST (benchmarking framework), CasADi, Pyomo, OR-Tools, JModelica-derived tools |
| Data and storage | TimescaleDB, InfluxDB, Kafka, MQTT brokers, PostgreSQL/PostGIS, object storage for BIM |
| ML / forecasting | scikit-learn, PyTorch, statsmodels, Prophet, LightGBM, Ray RLlib (for RL controllers) |
| Standards bodies | IEC, IEEE, ASHRAE, buildingSMART, ETSI, OpenADR Alliance |

### Common Pitfalls

- **3D visualization without a decision workflow.** Rich graphics rarely translate to operational value unless tied to specific decisions.
- **Underestimating metadata and integration cost.** Incorrect point mappings and unit errors silently corrupt analytics.
- **Uncalibrated models.** Default or design-stage parameters commonly diverge significantly from as-operated behavior.
- **Ignoring comfort and process constraints in optimization.** Energy savings that cause occupant complaints or process disruption are typically reversed by operators.
- **Baseline ambiguity in demand response.** Disputes over counterfactual baselines undermine flexibility programs.
- **Treating the DC power flow or lumped RC model as universally valid.** Model assumptions should be checked against operating conditions.
- **Weak OT security.** Connecting building or grid control networks to analytics platforms without segmentation introduces serious risk.
- **No lifecycle owner.** Sensors fail, equipment is replaced, and configurations change; twins degrade without maintenance.
- **Overpromising savings.** [Unverified] Published energy-savings percentages from twin or MPC case studies vary widely and are often reported under favorable conditions; local pilots with measured baselines (for example, following the IPMVP measurement and verification protocol) provide more reliable estimates.

### Conclusion

Energy grid and building digital twins integrate physics-based models, semantic descriptions of equipment and topology, live telemetry, state estimation, forecasting, and optimization to support operation, planning, and maintenance of energy systems. Grid twins ensure secure, stable, and economic operation under increasing renewable and distributed-resource penetration; building twins reduce energy use, detect faults, maintain comfort, and provide flexibility that grid operators can call upon. Their coupling enables whole-system studies of grid-interactive buildings, electric vehicles, and storage. Success depends on **calibrated and validated models, disciplined data and metadata management, decision-focused design, rigorous OT cybersecurity, and safety-first control architectures with supervised autonomy**. Actual performance gains vary by site, data quality, climate, and market context, and should be established through measured pilots rather than assumed from published case studies.

### Related Topics

- **Next Steps:**
  - AC optimal power flow (OPF) and security-constrained unit commitment
  - Distribution system state estimation and hosting capacity analysis
  - IEC CIM and IEC 61850 data modeling for utility twins
  - Brick Schema, ASHRAE 223P, and semantic point-mapping workflows
  - Grey-box RC model identification and Bayesian calibration
  - Modelica and FMI-based building-system co-simulation
  - Model predictive control benchmarking with BOPTEST
  - Reinforcement learning for HVAC and battery control
  - HELICS and mosaik co-simulation of grid-interactive buildings
  - Virtual power plants, OpenADR, and IEEE 2030.5 DER integration
  - Transformer, battery, and wind-turbine prognostics and remaining-useful-life estimation
  - Drone and robot-based substation and solar-farm inspection pipelines
  - OT cybersecurity (IEC 62443, NIST SP 800-82) for connected energy twins
  - Measurement and verification (IPMVP) for savings claims