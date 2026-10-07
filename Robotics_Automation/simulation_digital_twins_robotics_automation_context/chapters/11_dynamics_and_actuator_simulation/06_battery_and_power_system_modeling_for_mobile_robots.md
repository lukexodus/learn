## Battery and Power System Modeling for Mobile Robots


### Overview

Power system modeling addresses a dimension of mobile robot simulation entirely absent from fixed-base manipulator dynamics: the finite, depleting energy source that drives every actuator, sensor, and compute element onboard. Where a fixed-base arm can typically be simulated assuming an idealized, always-available power supply, a mobile robot's battery state directly affects available torque/voltage headroom, mission duration, and — in demanding scenarios — closed-loop control performance as the battery depletes and its internal characteristics change. Accurate power system modeling is essential for digital twins used in mission planning, runtime estimation, and validating behavior under realistic (non-ideal) power conditions.

---

### Battery Electrical Models

#### Ideal Voltage Source (Zero Fidelity Baseline)

The simplest possible model treats the battery as a constant, infinite-capacity voltage source — adequate only for pure kinematic or short-duration control-loop simulation where power constraints are explicitly out of scope, and inadequate for any mission-duration or realistic-load study.

#### Equivalent Circuit Models (ECM)

The standard approach for practical battery simulation represents the battery as an equivalent electrical circuit, with increasing fidelity levels:

**Rint (internal resistance) model** — simplest practical model:

$$V_{\text{terminal}} = V_{\text{OCV}}(SOC) - I \cdot R_{\text{int}}$$

where $V_{\text{OCV}}(SOC)$ is the open-circuit voltage as a function of state of charge (a nonlinear, typically S-shaped curve specific to the battery chemistry), $I$ is discharge current (positive for discharge), and $R_{\text{int}}$ is internal resistance, itself a function of SOC, temperature, and aging.

**Thevenin / RC (first-order dynamic) model** — adds transient voltage response:

$$V_{\text{terminal}} = V_{\text{OCV}}(SOC) - I R_{\text{int}} - V_{RC}$$



$$\dot{V}_{RC} = -\frac{V_{RC}}{R_p C_p} + \frac{I}{C_p}$$

where $R_p, C_p$ form a parallel RC network capturing the battery's polarization/relaxation dynamics — the characteristic voltage "sag under load, recovery at rest" behavior not captured by the pure resistive Rint model. Higher-order variants (2RC or higher) add additional RC pairs for improved transient accuracy at the cost of more parameters to identify. [Unverified: the specific order needed for acceptable fidelity is chemistry- and application-dependent and is typically determined via curve-fitting against measured discharge/pulse test data.]

```mermaid
flowchart TD
    A[Discharge current I from load] --> B[Look up OCV from state of charge]
    B --> C[Subtract IR drop across internal resistance]
    C --> D[Subtract RC network transient voltage]
    D --> E[Terminal voltage output to power bus]
    A --> F[Integrate current over time: coulomb counting]
    F --> G[Update state of charge]
    G --> B
    A --> H[Update RC network state]
    H --> D
```

#### State of Charge (SOC) Estimation

SOC is the fraction of remaining battery capacity, and is a state that must be tracked (not directly measured) both in a physical battery management system (BMS) and in simulation:

$$SOC(t) = SOC(0) - \frac{1}{Q_{\text{nominal}}}\int_0^t \eta_{\text{coulomb}} \, I(\tau)\, d\tau$$

where $Q_{\text{nominal}}$ is nominal battery capacity and $\eta_{\text{coulomb}}$ is coulombic efficiency (charge/discharge losses, typically very close to 1 for modern lithium chemistries under normal conditions but non-negligible under fast charging or extreme temperatures). This **coulomb counting** approach is the standard basis for SOC tracking in both simulation and real BMS firmware, though it is subject to drift over time from current-sensor bias and requires periodic recalibration (in a real system, typically via a full charge/discharge cycle or OCV-based correction at rest) — a detail worth reproducing in simulation if the digital twin's purpose includes validating BMS SOC estimation behavior specifically. [Unverified: drift magnitude and recalibration frequency needed are sensor- and application-specific.]

---

### Nonlinear and State-Dependent Effects

Real battery behavior deviates substantially from a simple linear equivalent circuit under several important conditions relevant to mobile robotics:

#### Peukert Effect / Rate-Dependent Capacity

Effective usable capacity decreases at higher discharge rates — a battery discharged quickly delivers less total energy than the same battery discharged slowly, an effect historically characterized (for lead-acid chemistries in particular) by the Peukert equation:

$$t = \frac{C}{I^k}$$

where $k$ (Peukert's exponent, $>1$) captures rate-dependent capacity loss. Modern lithium-ion chemistries exhibit a less pronounced but still present rate-dependence, and are more commonly characterized directly via manufacturer discharge-curve datasheets at multiple C-rates rather than fit to the classical Peukert formula, which was originally developed for lead-acid batteries. [Unverified: the applicability and accuracy of the Peukert model specifically for lithium-ion chemistries is debated in the battery literature and datasheet-based characterization is generally preferred where available.]

#### Temperature Dependence

Both capacity and internal resistance are strongly temperature-dependent: cold temperatures significantly increase internal resistance (reducing available power and usable capacity) while elevated temperatures can increase degradation rate. High-fidelity power system models for robots expected to operate across a range of ambient conditions (particularly outdoor or field robots) typically include a temperature-dependent lookup or parametric correction on both $R_{\text{int}}$ and effective capacity, since neglecting this can produce optimistic runtime and available-power predictions relative to real cold-weather or hot-environment operation.

#### Aging and Capacity Fade

Battery capacity and internal resistance degrade over charge/discharge cycles and calendar time — a phenomenon generally outside the scope of short-duration mission simulation but relevant for **fleet-level digital twins** tracking battery health over a robot's operational lifetime, where cycle-counting or more detailed electrochemical aging models may be incorporated to predict maintenance/replacement schedules.

---

### Power Bus and Load Modeling

A mobile robot's battery supplies multiple loads simultaneously — drive motors, onboard compute, sensors, communication radios — often through one or more voltage regulation stages (DC-DC converters), each with its own efficiency characteristics:

$$P_{\text{battery}} = \frac{P_{\text{motors}}}{\eta_{\text{motor driver}}} + \frac{P_{\text{compute}}}{\eta_{\text{DC-DC, compute}}} + \frac{P_{\text{sensors}}}{\eta_{\text{DC-DC, sensors}}} + \ldots$$

For simulation purposes, loads are typically categorized by their power-draw characteristics:

| Load type | Power draw pattern | Modeling approach |
| --- | --- | --- |
| Drive motors | Highly variable, driven by commanded torque/speed | Derived directly from actuator model's electrical power ($P = VI$) |
| Onboard compute (SBC, GPU) | Relatively constant, workload-dependent | Often modeled as a fixed or piecewise-constant load |
| Sensors (LiDAR, cameras, IMU) | Nearly constant during operation | Fixed load per active sensor |
| Communication radios | Bursty (transmission spikes) | Average plus peak duty-cycle model, or explicit event-driven spikes |
| Auxiliary systems (fans, heaters, lights) | Often thermostatically switched | On/off or PWM-duty-cycle-based model |

A common simulation simplification aggregates compute, sensor, and auxiliary loads into a single "hotel load" (a term borrowed from marine/aerospace power budgeting) representing relatively constant background power draw, while modeling drive motor power explicitly and dynamically from the actuator model — since motor power is typically both the largest and most variable contributor to total power draw and is the term most directly coupled to the robot's motion and task execution.

---

### Regenerative Braking and Bidirectional Power Flow

For mobile robots capable of regenerative braking (recovering kinetic energy during deceleration back into the battery, common in wheeled AGVs with sufficiently capable motor drivers), the power model must handle bidirectional current flow:

$$I_{\text{battery}} =
\begin{cases}
+|I| & \text{discharging (net load exceeds regeneration)} \\
-|I| & \text{charging (regenerated power exceeds other loads)}
\end{cases}$$

Simulating regenerative braking accurately requires the same motor electrical model used for driving (back-EMF-based) but operated in its power-generating quadrant, plus a check on whether the battery (or an intermediate supercapacitor/energy-storage buffer, common in some designs specifically to handle regenerative spikes) can actually accept the regenerated current without exceeding its charge-current limits — exceeding these limits in a real system typically triggers a BMS protection response (dumping excess energy through a resistive brake or limiting regeneration), behavior worth reproducing in simulation if regenerative braking is a significant part of the robot's energy budget.

---

### Runtime and Mission Planning Estimation

A primary practical application of power system simulation is predicting mission duration or remaining runtime under a planned task profile:

$$t_{\text{remaining}} \approx \frac{SOC(t) \cdot Q_{\text{nominal}} \cdot V_{\text{nominal}}}{P_{\text{average, predicted}}}$$

Simple runtime estimates using a fixed average power draw are often optimistic or pessimistic depending on the actual task profile's power variability; higher-fidelity mission planning simulation instead runs the full task trajectory (including all expected drive maneuvers, sensor usage patterns, and compute load) through the coupled dynamics-plus-power-system model to produce a **time-varying power profile**, integrating it against the battery model (including rate-dependent capacity effects) for a more accurate total-runtime and worst-case-power estimate than a simple average-power calculation would provide.

---

### Comparison of Battery Model Fidelity Levels

| Model | Captures | Omits | Typical use |
| --- | --- | --- | --- |
| Ideal voltage source | Nothing (infinite, constant supply) | Everything below | Pure control/kinematic simulation, power out of scope |
| Rint (static internal resistance) | Voltage sag under load, SOC-dependent OCV | Transient/dynamic voltage response, temperature effects | Basic runtime estimation |
| Thevenin/RC (1st or 2nd order) | Transient voltage response (sag/recovery) | Temperature and aging effects unless separately added | Realistic power-bus voltage behavior, brownout risk analysis |
| Full electrochemical/aging-aware model | Temperature, rate, and aging effects | Highest complexity, most parameters to identify | Fleet-level lifecycle and long-duration mission planning |

---

### Simulation and Digital Twin Integration

- **Coupling with actuator models**: the electrical power drawn by motors, computed from the motor model's voltage and current (introduced in electric motor actuator modeling), feeds directly into the battery model's discharge current — meaning realistic power system simulation is inherently coupled to, not separate from, the actuator-level dynamics simulation, and cannot be meaningfully validated in isolation from the drivetrain it powers.
- **Low-voltage brownout effects**: as battery voltage sags under heavy load (particularly at low SOC or cold temperature, where internal resistance is elevated), available motor torque may become voltage-limited rather than current-limited — an interaction between the power system and actuator saturation models introduced earlier that a decoupled simulation (ideal voltage source plus separately-tracked SOC counter) would miss entirely.
- **Simulator/tool support**: general-purpose robotics simulators (Gazebo, Isaac Sim, Webots) vary in their native battery/power modeling support, with some offering built-in battery plugins of varying fidelity and others requiring the battery and power-bus model to be implemented as custom simulation logic coupled to the actuator subsystem. [Unverified: exact built-in capabilities are simulator- and version-specific and should be checked against current documentation before assuming a particular feature is available.]
- **Parameter identification**: battery equivalent-circuit parameters ($R_{\text{int}}$, $R_p$, $C_p$, OCV curve) are typically obtained via standardized characterization tests (pulse discharge tests, HPPC — hybrid pulse power characterization — tests) performed on physical cells, then fit to the chosen model structure; digital twins aiming for high fidelity in power prediction should use empirically fit parameters from the actual battery pack in use rather than generic chemistry-typical values, since cell-to-cell and pack-to-pack variation can be significant.

---

### Battery Discharge and Power Bus Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" font-family="Helvetica, Arial, sans-serif">
<title>Equivalent Circuit Battery Model Feeding a Mobile Robot Power Bus (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="20" y="28" font-size="15" font-weight="bold" fill="#1a1a1a">Battery Equivalent Circuit and Power Bus Loads (svg_diagram)</text>

<circle cx="100" cy="150" r="30" fill="#eaf2f8" stroke="#2980b9" stroke-width="2" />
<text x="75" y="145" font-size="10" fill="#1a1a1a">OCV</text>
<text x="70" y="160" font-size="9" fill="#1a1a1a">(f of SOC)</text>

<line x1="130" y1="150" x2="170" y2="150" stroke="#2c3e50" stroke-width="2" />
<rect x="170" y="135" width="50" height="30" fill="#fdf2e9" stroke="#e67e22" stroke-width="2" />
<text x="178" y="155" font-size="9" fill="#1a1a1a">R_int</text>

<line x1="220" y1="150" x2="250" y2="150" stroke="#2c3e50" stroke-width="2" />
<rect x="250" y="120" width="40" height="20" fill="#f4ecf7" stroke="#8e44ad" stroke-width="2" />
<text x="253" y="134" font-size="8" fill="#1a1a1a">R_p</text>
<line x1="250" y1="160" x2="290" y2="160" stroke="#8e44ad" stroke-width="2" />
<line x1="255" y1="155" x2="255" y2="165" stroke="#8e44ad" stroke-width="2" />
<line x1="270" y1="150" x2="270" y2="170" stroke="#8e44ad" stroke-width="2" />
<line x1="275" y1="150" x2="275" y2="170" stroke="#8e44ad" stroke-width="2" />
<text x="255" y="180" font-size="8" fill="#1a1a1a">C_p</text>
<line x1="290" y1="150" x2="330" y2="150" stroke="#2c3e50" stroke-width="2" />

<circle cx="330" cy="150" r="4" fill="#c0392b" />
<text x="335" y="140" font-size="10" fill="#c0392b">V_terminal</text>

<line x1="330" y1="150" x2="450" y2="150" stroke="#2c3e50" stroke-width="2" />
<line x1="450" y1="150" x2="450" y2="80" stroke="#2c3e50" stroke-width="2" />
<line x1="450" y1="150" x2="450" y2="150" stroke="#2c3e50" stroke-width="2" />
<line x1="450" y1="150" x2="450" y2="260" stroke="#2c3e50" stroke-width="2" />
<rect x="470" y="60" width="130" height="40" rx="6" fill="#d5f5e3" stroke="#27ae60" stroke-width="2" />
<text x="480" y="85" font-size="10" fill="#1a1a1a">Drive motors (variable)</text>
<rect x="470" y="130" width="130" height="40" rx="6" fill="#eaf2f8" stroke="#2980b9" stroke-width="2" />
<text x="480" y="155" font-size="10" fill="#1a1a1a">Compute + sensors</text>
<rect x="470" y="240" width="130" height="40" rx="6" fill="#fdf2e9" stroke="#e67e22" stroke-width="2" />
<text x="480" y="265" font-size="10" fill="#1a1a1a">Comms + auxiliary</text>
<line x1="450" y1="80" x2="470" y2="80" stroke="#2c3e50" stroke-width="2" />
<line x1="450" y1="150" x2="470" y2="150" stroke="#2c3e50" stroke-width="2" />
<line x1="450" y1="260" x2="470" y2="260" stroke="#2c3e50" stroke-width="2" />

<text x="30" y="320" font-size="10" fill="#777">Discharge current from all loads flows back through R_int and R_p/C_p,</text>

<text x="30" y="336" font-size="10" fill="#777">depressing terminal voltage and, at high load or low SOC, risking brownout.</text>

</svg>

---

**Related Topics**

- Battery Management System (BMS) modeling: cell balancing, protection, fault behavior
- Motor electrical power draw and its coupling to battery discharge current
- Mission planning and energy-aware trajectory/task optimization
- Thermal modeling of battery packs under high-load or extreme-temperature operation
- Regenerative braking control strategies and energy recovery efficiency
- Fleet-level digital twins for battery health and lifecycle management
- Brownout and low-voltage protection behavior in actuator saturation modeling