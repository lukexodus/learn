## Energy Aware Operation and Battery Lifecycle


### Overview

A battery-powered robot has two coupled energy problems:

1. **Energy-aware operation** (short timescale, seconds to hours): the robot must know how much energy it has, predict how much its next actions will cost, and adapt speed, payload, compute load, and task choices so that it completes missions and returns to charge without being stranded.
2. **Battery lifecycle management** (long timescale, months to years): every discharge, charge, hot afternoon, and week at full charge permanently consumes some of the battery's capacity and power capability. The robot's operating and charging policies therefore determine how long the pack lasts and what it costs per unit of useful work.

These problems share one information chain. A battery management system (BMS) measures voltage, current, and temperature. Estimators turn those into state of charge (SOC), state of health (SOH), and state of power (SOP). A power manager and mission planner convert those states into decisions. A lifecycle layer logs the stress history and decides when to derate, rebalance, recondition, repurpose, or retire a pack.

**Key Points**

- Usable energy is not nameplate energy. It depends on SOC window, SOH, temperature, discharge rate, and the voltage cutoff that the load can tolerate.
- Energy cost per distance or per task depends strongly on operating point. For a ground robot, there is a speed that minimizes energy per meter, and it differs from the speed that maximizes endurance.
- SOC cannot be measured directly. It is estimated, and estimation error must be budgeted as reserve.
- Peak power availability, not only energy, limits real robots: voltage sag under load can trip a low-voltage cutoff while charge remains.
- Battery aging is driven by temperature, time at high SOC, depth of discharge, and current rate. Policies that limit these stresses trade a little mission capability for a large gain in service life.
- A pack should be retired against a mission-derived criterion (the point where it can no longer deliver mission energy and power with margin), not only a generic fixed percentage.

---

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| SOC (state of charge) | Fraction of full capacity currently stored, $0$ to $1$ |
| DoD (depth of discharge) | Fraction of capacity removed in a cycle, roughly $1-SOC$ relative to the starting point |
| C-rate | Current normalized to capacity. 1C on a 20 Ah cell is 20 A; 0.5C is 10 A |
| OCV (open-circuit voltage) | Terminal voltage at rest with no current, a function of SOC (and weakly of temperature and history) |
| SOH (state of health) | Current capacity (or resistance) relative to the new value, for example $SOH_C = Q_{now}/Q_{nom}$ |
| SOP (state of power) | Maximum charge or discharge power the pack can sustain for a stated time without violating voltage, current, or temperature limits |
| EFC (equivalent full cycle) | Discharged ampere-hours divided by nominal capacity, $EFC = Ah_{discharged}/Q_{nom}$ |
| BMS (battery management system) | Electronics that measure cells, protect the pack, balance cells, estimate states, and communicate limits |
| Calendar aging | Capacity and power loss that occurs with time, even when idle |
| Cycle aging | Loss that accumulates with charge throughput and cycling conditions |

---

### Robot Power Budget and Energy Models

#### Consumer Breakdown

| Subsystem | Typical behavior | Energy-aware lever |
| --- | --- | --- |
| Propulsion or actuation | Dominant and load dependent; scales with speed, mass, terrain | Speed profile, path choice, payload, regeneration |
| Onboard compute | Roughly constant baseline plus workload-dependent part | Power modes, clock scaling, model scheduling, offloading |
| Sensors (lidar, cameras, radar) | Constant or duty-cycled | Gating, reduced frame rate, region-of-interest |
| Communications | Burst dependent, rises with poor link quality | Batching, link-quality-aware transmission |
| Thermal management | Heaters in cold, fans or chillers in heat | Preconditioning on charger, thermal-aware routing |
| Holding loads (brakes, arm holding torque) | Continuous when stationary | Mechanical brakes, posture choice |

#### Ground Robot Model

For a wheeled robot at speed $v$ on level ground, with rolling resistance coefficient $C_{rr}$, mass $m$, drag area $C_dA$, air density $\rho$, battery-to-wheel efficiency $\eta$, and baseline electrical load $P_{base}$:

$$P_{batt}(v)=P_{base}+\frac{\left(C_{rr}\,m\,g+\tfrac{1}{2}\rho C_dA\,v^2\right)v}{\eta}$$

Energy per unit distance is $E'(v)=P_{batt}(v)/v$:

$$E'(v)=\frac{P_{base}}{v}+\frac{C_{rr}\,m\,g}{\eta}+\frac{\rho C_dA\,v^2}{2\eta}$$

Setting $dE'/dv=0$ gives the speed that minimizes energy per meter:

$$v^{*}=\left(\frac{P_{base}\,\eta}{\rho C_dA}\right)^{1/3}$$

The baseline load pushes the optimum up (going slowly wastes energy running compute and sensors for longer), and aerodynamic drag pushes it down. On slopes, add $m\,g\sin\theta\cdot v/\eta$ for climbing, and recover part of it on descent only if the drivetrain and battery can accept regeneration.

**Example**

A 60 kg outdoor robot with $C_{rr}=0.03$, $\rho C_dA = 0.6125\ \text{kg/m}$, $\eta=0.70$, $P_{base}=45\ \text{W}$, and a 960 Wh pack operated between 10% and 90% SOC.

```python
M, CRR, G = 60.0, 0.03, 9.81      # mass (kg), rolling resistance coeff., gravity (m/s^2)
RHO_CDA = 0.6125                 # air density (kg/m^3) * drag area (m^2)
ETA = 0.70                       # battery-to-wheel efficiency (assumed constant)
P_BASE = 45.0                    # compute + sensors + comms (W)
E_NOM_WH, SOC_HI, SOC_LO = 960.0, 0.90, 0.10

def power_w(v):
    force = CRR * M * G + 0.5 * RHO_CDA * v * v
    return P_BASE + force * v / ETA

def wh_per_km(v):
    return power_w(v) / v * 1000.0 / 3600.0

v_opt = (P_BASE * ETA / RHO_CDA) ** (1.0 / 3.0)
usable_wh = E_NOM_WH * (SOC_HI - SOC_LO)

for v in (0.5, 1.0, 2.0, 3.0, v_opt, 5.0):
    tag = "  <- energy-per-distance optimum" if v == v_opt else ""
    print(f"v={v:4.2f} m/s  {wh_per_km(v):6.2f} Wh/km{tag}")

for label, v in (("1.0 m/s", 1.0), ("optimum", v_opt)):
    hours = usable_wh / power_w(v)
    km = hours * v * 3.6
    print(f"Range at {label:8s}: {km:5.2f} km ({hours:4.2f} h)")
```

**Output**



```
v=0.50 m/s   32.04 Wh/km
v=1.00 m/s   19.63 Wh/km
v=2.00 m/s   13.74 Wh/km
v=3.00 m/s   12.27 Wh/km
v=3.72 m/s   12.05 Wh/km  <- energy-per-distance optimum
v=5.00 m/s   12.55 Wh/km
Range at 1.0 m/s : 39.13 km (10.87 h)
Range at optimum : 63.74 km (4.76 h)
```

Driving at the energy-optimal speed gives about 63% more range than creeping at 1 m/s, but endurance (time on station) falls from 10.87 h to 4.76 h. A patrol or monitoring task that values time on station has a different optimum than a delivery task that values distance. The model assumes constant $\eta$; real motor and driver efficiency varies with speed and torque, so calibrate against measured data.

#### Multirotor Hover Model

From momentum theory, the ideal induced power of a hovering rotorcraft with thrust $T=mg$ and total rotor disc area $A$ is

$$P_{ind}=\frac{T^{3/2}}{\sqrt{2\rho A}},\qquad P_{elec}\approx\frac{P_{ind}}{FM\cdot\eta_{drive}}$$

where $FM$ is the rotor figure of merit. For a 2 kg quadrotor with four 0.254 m (10 in) diameter rotors ($A\approx0.203\ \text{m}^2$), $P_{ind}\approx123\ \text{W}$. With assumed $FM=0.6$ and $\eta_{drive}=0.75$ (values vary by rotor and motor), electrical hover power is about 274 W.

Because $P\propto m^{3/2}$, a 10% increase in mass raises hover power by roughly $1.1^{1.5}-1\approx15\%$. Payload decisions for aerial robots therefore have a superlinear energy cost.

#### Compute Power

Dynamic power of digital logic follows

$$P_{dyn}\approx\alpha\,C_{eff}\,V^2 f$$

and total power adds a static (leakage) term. Dynamic voltage and frequency scaling (DVFS) lowers $V$ with $f$, so power falls faster than linearly with frequency, but task duration grows. When static power is large, finishing quickly and then entering a low-power state ("race to idle") can use less total energy than running slowly. Which regime applies depends on the processor, so measure energy per task at several operating points rather than assuming.

---

### Battery Behavior Under Load

#### Terminal Voltage and Power Limit

A battery under load behaves approximately as an ideal source $OCV(SOC)$ in series with an internal resistance $R$ (plus slower polarization effects):

$$V_t=OCV(SOC)-I\,R$$

The maximum discharge power before the terminal voltage reaches the system's minimum allowable voltage $V_{min}$ is

$$P_{max}=V_{min}\,\frac{OCV-V_{min}}{R}$$

**Example**

A 48 V nominal pack at low SOC has $OCV=48\ \text{V}$ and $R=0.12\ \Omega$. The motor drivers trip below $V_{min}=42\ \text{V}$. The available power is $42\times(48-42)/0.12=2100\ \text{W}$ (a 50 A limit). A 60 A surge pulls the terminal to $48-60\times0.12=40.8\ \text{V}$, below the cutoff, so the robot browns out even though a substantial fraction of charge remains.

Resistance rises as SOC falls, as temperature falls (it can increase by a factor of several at sub-zero temperatures, depending on cell design), and as the pack ages. Peak power therefore degrades on three axes at once, and a robot that performs well on a fresh pack at room temperature can fail on an old pack on a cold morning.

#### Rate and Temperature Effects on Capacity

- Delivered capacity decreases at high C-rate and at low temperature. Lead-acid batteries follow Peukert's relation strongly; lithium-ion effects are smaller but present. Treat capacity as a function $Q(I,T,SOH)$, not a constant.
- Cells typically specify separate charge and discharge temperature windows, and charging is usually allowed over a narrower, warmer range than discharge. Charging a lithium-ion cell below its specified temperature risks lithium plating, which causes lasting capacity loss and can create internal short-circuit hazards. Always use the datasheet limits for the specific cell.

#### Current Limits from the BMS

A well-designed BMS publishes dynamic limits to the rest of the system: discharge current limit (DCL) and charge current limit (CCL), each a function of temperature, SOC, and SOH. The robot's motion controller should consume these as hard constraints, for example by scaling acceleration or torque commands to keep battery current within DCL, rather than discovering the limit through a protective shutdown.

---

### State Estimation

#### SOC Estimation

**Coulomb counting** integrates current:

$$SOC(t)=SOC(t_0)-\frac{1}{3600\,Q}\int_{t_0}^{t}\eta_c\,I\,d\tau$$

with $Q$ in Ah, $I$ in A (positive for discharge), and $\eta_c$ the coulombic efficiency. It is smooth and responsive but has no built-in error correction. A constant current sensor offset of 50 mA on a 20 Ah pack accumulates $0.05\times24/20=6\%$ SOC error per day. Wrong initial SOC, wrong $Q$ (aged pack), and temperature-dependent sensor error compound the drift.

**OCV lookup** maps a rested voltage to SOC through the cell's OCV-SOC curve. It is accurate after the cell has relaxed (minutes to hours, depending on chemistry and temperature), unusable during load, and poorly conditioned on chemistries with flat OCV plateaus (notably lithium iron phosphate, LFP), where a few millivolts span a large SOC range. Hysteresis between charge and discharge curves adds further uncertainty.

**Model-based filtering** combines both. A common model is the first-order Thevenin equivalent circuit with states $x=[SOC,\ V_1]^T$:

$$SOC_{k+1}=SOC_k-\frac{\eta_c\,I_k\,\Delta t}{3600\,Q}$$



$$V_{1,k+1}=e^{-\Delta t/\tau}\,V_{1,k}+R_1\left(1-e^{-\Delta t/\tau}\right)I_k,\qquad \tau=R_1C_1$$



$$V_{t,k}=OCV(SOC_k)-I_k R_0-V_{1,k}$$

An extended Kalman filter (EKF) linearizes the measurement equation with $H=\left[\frac{dOCV}{dSOC},\ -1\right]$ and corrects the prediction using the voltage residual. The correction strength is proportional to $dOCV/dSOC$, which is why observability is poor on flat-curve chemistries and why those packs rely more heavily on accurate current sensing and periodic full-charge resets. Model parameters ($R_0$, $R_1$, $C_1$, $Q$) change with temperature, SOC, and age, so production systems schedule them or estimate them online.

**Example**

A minimal estimator with coulomb-counting prediction and rest-period OCV correction. A 20 Ah pack starts at 90% SOC. The true current is 10.0 A for one hour, but the sensor reads 10.5 A.

```python
class SocEstimator:
    def __init__(self, capacity_ah, soc0):
        self.capacity_ah = capacity_ah
        self.soc = soc0

    def predict(self, current_a, dt_s):
        """Coulomb counting. current_a > 0 means discharge."""
        self.soc -= current_a * dt_s / (3600.0 * self.capacity_ah)
        return self.soc

    def correct_rest(self, soc_from_ocv, gain=0.6):
        """Blend toward the OCV-derived SOC after a rest period."""
        self.soc += gain * (soc_from_ocv - self.soc)
        return self.soc

est = SocEstimator(capacity_ah=20.0, soc0=0.90)
est.predict(current_a=10.5, dt_s=3600.0)
print(f"after discharge : {est.soc:.4f}  (true SOC 0.4000)")
for k in range(1, 4):
    est.correct_rest(soc_from_ocv=0.40)
    print(f"after rest fix {k}: {est.soc:.4f}")
```

**Output**



```
after discharge : 0.3750  (true SOC 0.4000)
after rest fix 1: 0.3900
after rest fix 2: 0.3960
after rest fix 3: 0.3984
```

The sensor error produced a 2.5 point SOC error that the rest corrections then pulled in geometrically. A real implementation must also gate the correction on genuine rest (low current for a minimum duration), account for temperature in the OCV table, and bound the correction step to avoid SOC jumps that confuse the planner.

#### SOH Estimation

- **Capacity-based:** $SOH_C=Q_{now}/Q_{nom}$, measured from a full charge-discharge cycle, from incremental capacity between two reliably known SOC points, or from accumulated charge between OCV-anchored SOC estimates.
- **Resistance-based:** $SOH_R$ tracks internal resistance growth, measured from voltage steps at current transitions ($R\approx\Delta V/\Delta I$) over a short time window. Resistance growth governs power capability and heat generation.
- **Model-based:** online parameter estimation (recursive least squares, dual EKF) of $Q$ and $R_0$.
- **Data-driven:** regression or neural models from voltage and temperature features, trained on cell aging data. Generalization across chemistries and duty cycles is a known challenge [Inference].

#### Mission-Derived End of Life

The common convention retires a cell at 80% of initial capacity, but a robot's real requirement is usually stricter or looser. Derive the threshold from the mission:

$$SOH_{min}=\frac{E_{mission}\,(1+m_p)}{E_{nom}\,(SOC_{hi}-SOC_{lo})}$$

where $m_p$ is a planning margin. For $E_{mission}=600\ \text{Wh}$, $E_{nom}=960\ \text{Wh}$, and a 0.8 SOC window, $SOH_{min}=600/768=78.1\%$ with no margin. With a 10% margin it is $660/768=85.9\%$. A margin-respecting fleet therefore retires this pack earlier than the 80% convention suggests. Power-limited applications should add a resistance criterion using the $P_{max}$ relation, since a pack can satisfy the energy criterion and still fail peak-power requirements.

---

### Energy Aware Operation Architecture

#### Layered Structure

```mermaid
flowchart TD
    CELLS["Cells and Sensors: voltage, current, temperature"] --> BMS["BMS: protection, balancing, SOC/SOH/SOP estimation"]
    BMS --> LIM["Published limits: DCL, CCL, SOP, SOH"]
    LIM --> PM["Power Manager: power modes, load shedding, thermal policy"]
    LIM --> MP["Mission Planner: energy-aware routing and task admission"]
    PM --> LOADS["Loads: drives, compute, sensors, comms"]
    MP --> PM
    EM["Energy Model: predicted cost of actions"] --> MP
    MP --> FLEET["Fleet Manager: charging schedule, task allocation"]
    BMS --> LOG["Lifecycle Logger: stress history, EFC, cycle and temperature counters"]
    LOG --> FLEET
    LOG --> MAINT["Maintenance and Retirement Decisions"]
```

Each layer has a different time constant: the BMS protects in milliseconds, the power manager reacts in seconds, the mission planner in seconds to minutes, and the fleet and lifecycle layers in hours to months. The lower layers must remain safe even if the upper layers fail or lag.

#### Power Mode Management

A robot should treat its energy state as a mode with explicit, hysteretic transitions. The thresholds should be computed from the energy required to reach a charger plus reserve, not from a fixed SOC percentage, because the cost of getting home depends on where the robot is.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Eco: margin below eco threshold
    Eco --> Normal: margin above eco threshold plus hysteresis
    Normal --> ReturnToCharge: margin below return threshold
    Eco --> ReturnToCharge: margin below return threshold
    ReturnToCharge --> Charging: dock reached
    ReturnToCharge --> SafeStop: energy critical
    Normal --> SafeStop: BMS fault
    Eco --> SafeStop: BMS fault
    Charging --> Normal: SOC target reached
    SafeStop --> [*]
```

Here, margin means available energy minus the energy required to reach the nearest charger plus reserve. Typical mode behavior:

- **Normal:** full speed, full sensing, full compute.
- **Eco:** reduced top speed and acceleration, lower sensor rates, nonessential compute paused, payload actuators limited.
- **ReturnToCharge:** the planner abandons optional tasks and routes to the nearest (or cheapest) charger with the most conservative energy model.
- **SafeStop:** controlled stop and hold in a safe posture with minimal loads, when the BMS reports a fault or the energy is insufficient to reach a charger.

#### Task Admission with Uncertainty

A robot should accept a task only if the energy to perform it and then return stays within what is available, including uncertainty. Given task cost $(\mu_t,\sigma_t)$ and return cost $(\mu_r,\sigma_r)$, assume independent Gaussian errors [Inference: real cost errors are often skewed and correlated]:

$$E_{req}=\mu_t+\mu_r+z\sqrt{\sigma_t^2+\sigma_r^2},\qquad E_{avail}=(SOC-SOC_{floor})\,E_{nom}\,SOH$$

with $z=1.65$ for roughly 95% one-sided confidence under the Gaussian assumption.

**Example**

```python
import math

def admit(task_mu, task_sigma, ret_mu, ret_sigma,
          soc, soc_floor, e_nom_wh, soh, z=1.65):
    e_avail = (soc - soc_floor) * e_nom_wh * soh
    mu = task_mu + ret_mu
    sigma = math.hypot(task_sigma, ret_sigma)
    e_req = mu + z * sigma
    return e_req <= e_avail, e_avail, e_req

for name, tmu, tsig in (("task A", 210, 30), ("task B", 260, 40)):
    ok, avail, req = admit(tmu, tsig, 90, 15, 0.55, 0.10, 960, 0.92)
    print(f"{name}: available={avail:6.1f} Wh required={req:6.1f} Wh -> "
          f"{'ACCEPT' if ok else 'REJECT'}")
```

**Output**



```
task A: available= 397.4 Wh required= 355.3 Wh -> ACCEPT
task B: available= 397.4 Wh required= 420.5 Wh -> REJECT
```

Task B is rejected because its mean cost plus the return leg plus the uncertainty margin exceeds what the aged (92% SOH) pack holds above the 10% floor. The robot can instead charge first, decompose the task, or allocate it to a fleet member with more energy.

#### Operational Tactics

- **Speed and acceleration shaping:** select speeds near the energy-optimal point for distance-driven missions, smooth acceleration profiles to reduce $I^2R$ losses and avoid DCL violations.
- **Energy-aware path planning:** add energy cost to the edge weights of the planning graph (slope, surface type, expected speed, stop-and-go frequency) instead of minimizing only distance or time.
- **Regeneration management:** regenerative braking current is limited by CCL and is refused when the battery is near full or cold. Avoid starting a descent or a high-regeneration mission at 100% SOC, and provide a dissipation path (brake resistor) or mechanical braking as fallback.
- **Load gating:** disable or duty-cycle sensors and compute that the current task does not need. Shutting down a 45 W baseline load for part of a mission can be worth more than optimizing the drivetrain.
- **Thermal-aware operation:** precondition the pack while it is connected to a charger (heating costs grid energy rather than mission energy), derate power at high temperature, and avoid heavy discharge when the pack is cold.
- **Payload and configuration management:** for aerial robots in particular, the $m^{3/2}$ power scaling makes carrying unnecessary mass expensive.
- **Charge opportunism:** top up at natural pauses (handoffs, loading) when it reduces the required battery size or avoids deep discharge.
- **Fleet scheduling:** allocate tasks with energy and wear cost, balance wear across packs, and schedule charging to limit charger queueing and demand peaks.

#### ROS 2 Integration Sketch

ROS 2 provides the `sensor_msgs/BatteryState` message (fields include `voltage`, `current`, `charge`, `capacity`, `design_capacity`, `percentage` in the range 0 to 1, `temperature`, and status enums). A monitor node can turn it into a power-mode decision. This sketch assumes the energy-to-charger estimate comes from the planner and is supplied as a parameter for simplicity; message field population varies by driver.

```python
import math
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import BatteryState
from std_msgs.msg import String

class EnergyMonitor(Node):
    def __init__(self):
        super().__init__("energy_monitor")
        self.declare_parameter("soc_floor", 0.10)
        self.declare_parameter("energy_to_charger_wh", 60.0)   # from planner
        self.declare_parameter("reserve_wh", 40.0)
        self.declare_parameter("eco_margin_wh", 150.0)
        self.declare_parameter("hysteresis_wh", 20.0)
        self.mode = "NORMAL"
        self.create_subscription(BatteryState, "battery_state", self.on_battery, 10)
        self.pub = self.create_publisher(String, "power_mode", 10)

    def on_battery(self, msg: BatteryState):
        if math.isnan(msg.percentage) or math.isnan(msg.capacity):
            return  # unknown state: a real system would escalate to a safe mode
        p = lambda n: self.get_parameter(n).value
        # Approximation: Ah * nominal-ish terminal voltage (varies with SOC and load)
        usable_wh = max(msg.percentage - p("soc_floor"), 0.0) * msg.capacity * msg.voltage
        margin = usable_wh - p("energy_to_charger_wh") - p("reserve_wh")

        if margin < 0.0:
            new = "RETURN_TO_CHARGE"
        elif margin < p("eco_margin_wh"):
            new = "ECO"
        elif self.mode == "ECO" and margin < p("eco_margin_wh") + p("hysteresis_wh"):
            new = "ECO"                       # hysteresis band
        else:
            new = "NORMAL"
        if new != self.mode:
            self.mode = new
            self.pub.publish(String(data=new))

def main():
    rclpy.init()
    rclpy.spin(EnergyMonitor())
```

---

### Charging Strategy for Longevity

#### Constant-Current / Constant-Voltage (CC-CV)

The standard lithium-ion profile applies a constant current (CC) until the cell reaches its upper voltage limit, then holds that voltage (CV) while the current tapers, terminating when the current falls to a small fraction of capacity (often a few percent of 1C; the exact value is cell specific). Charge rate limits should be reduced at high SOC, at low temperature, and as the pack ages.

#### Policies That Reduce Stress

- **Limit the upper SOC for routine use.** Charging to 80–90% instead of 100% reduces time at high cell voltage, which is a major calendar-aging accelerator. Reserve full charges for missions that need them. Reducing the upper voltage by roughly 100 mV per cell is commonly reported to extend cycle life substantially, at the cost of some capacity [Inference: magnitude depends on chemistry].
- **Avoid sitting at high SOC.** Time a full charge to complete shortly before departure (scheduled or "just in time" charging).
- **Avoid deep discharge as routine.** Keep the floor above the BMS protective cutoff so estimation error and sag never reach the protection threshold.
- **Use moderate charge rates when time allows.** Fast charging increases heat and plating risk, especially when cold. Reserve it for when the schedule demands it.
- **Enforce temperature windows.** Heat the pack before charging in cold conditions and cool it in hot conditions.
- **Balance cells.** In a series string, pack capacity is limited by the weakest cell, and the highest-voltage cell limits charging. Passive balancing bleeds excess charge through resistors (simple, wasteful), active balancing shuttles charge between cells (efficient, more complex). Balancing is most effective near top of charge for chemistries with a voltage knee and needs an appropriate schedule for flat-curve chemistries.

#### Chemistry Considerations

| Attribute | NMC / NCA (nickel-rich) | LFP |
| --- | --- | --- |
| OCV-SOC curve | Sloped, good for voltage-based SOC correction | Very flat mid-range, hysteresis, harder to estimate |
| High-SOC tolerance | Sensitive; staying low extends life noticeably | Generally more tolerant of full charge |
| Cycle life (typical) | Moderate to high | Often higher [Inference: cell and duty dependent] |
| Energy density | Higher | Lower |
| Thermal stability | Lower thermal runaway threshold | Higher |
| Implication for robots | Use tighter SOC windows, careful thermal design | Rely on coulomb counting plus periodic anchor points |

---

### Degradation Mechanisms and Stress Factors

| Mechanism | Main cause | Consequence |
| --- | --- | --- |
| SEI (solid electrolyte interphase) growth | Time, high temperature, high SOC, cycling | Consumes lithium, raises resistance, capacity loss |
| Lithium plating | Charging at low temperature, high C-rate, or high SOC | Irreversible capacity loss, dendrite and safety risk |
| Cathode particle cracking and structural change | Deep cycling, high voltage | Capacity and power loss |
| Electrolyte decomposition | High voltage and temperature | Gas generation, swelling, resistance growth |
| Current collector corrosion | Over-discharge to very low cell voltage | Permanent damage, possible internal short later |
| Mechanical stress and contact loss | Vibration, pack compression changes | Resistance rise, local hot spots, imbalance |

The operating stress factors that matter most for robots are temperature (both ambient and self-heating), time at high SOC, depth of discharge, charge and discharge rate, and charging at low temperature.

#### Temperature: Arrhenius Acceleration

Many aging processes follow an Arrhenius relationship, $k(T)=A\,e^{-E_a/(RT)}$. The acceleration factor between temperatures $T_1$ and $T_2$ (in kelvin) is

$$AF=\exp\left[\frac{E_a}{R}\left(\frac{1}{T_1}-\frac{1}{T_2}\right)\right]$$

For an assumed $E_a=50\ \text{kJ/mol}$ (illustrative; real values depend on mechanism and cell), operating at 35 °C instead of 25 °C gives $AF\approx1.92$, close to the widely quoted rule of thumb that aging rate roughly doubles per 10 °C [Inference: a heuristic, not a law]. Robots working in direct sun, enclosed in sealed housings, or charging immediately after heavy discharge should treat thermal design as a lifetime feature.

#### Empirical Fade Models

A common structure separates calendar and cycle contributions:

$$Q_{loss}\approx\underbrace{k_{cal}(T,SOC)\,\sqrt{t}}_{calendar}+\underbrace{k_{cyc}(T,DoD,C)\,\cdot EFC^{\,z}}_{cycle}$$

with fitted coefficients and exponents. The $\sqrt{t}$ dependence for SEI-driven calendar loss is widely used but is only an approximation, and late-life "knee" behavior (accelerating fade) can invalidate smooth extrapolation [Inference]. Fit models to data from the actual cell type and duty cycle.

#### Depth of Discharge and Throughput

Cycle life generally increases as DoD decreases, often faster than the reduction in energy per cycle, so total lifetime energy throughput can rise with shallower cycling. The example below uses an illustrative power-law model, $N(DoD)=N_{ref}\,(1/DoD)^{k}$, with assumed $N_{ref}=1000$ cycles at 100% DoD and $k=1.5$ (assumed values, not taken from a datasheet), and includes a calendar limit of one cycle per day for 10 years.

**Example**

```python
N_REF, K, PRICE = 1000, 1.5, 300.0   # cycles @100% DoD, exponent, USD per installed kWh
CAL_CYCLES = 3650                    # 1 cycle/day for 10 years (calendar limit)

for dod in (1.0, 0.8, 0.6, 0.4):
    n_cycle = N_REF * (1.0 / dod) ** K
    n = min(n_cycle, CAL_CYCLES)
    efc = n * dod
    limit = "calendar" if n_cycle > CAL_CYCLES else "cycle"
    print(f"DoD={dod:.1f}  cycles={n:6.0f}  throughput={efc:6.0f} kWh/kWh  "
          f"cost={PRICE / efc:.3f} USD/kWh  limit={limit}")
```

**Output**



```
DoD=1.0  cycles=  1000  throughput=  1000 kWh/kWh  cost=0.300 USD/kWh  limit=cycle
DoD=0.8  cycles=  1398  throughput=  1118 kWh/kWh  cost=0.268 USD/kWh  limit=cycle
DoD=0.6  cycles=  2152  throughput=  1291 kWh/kWh  cost=0.232 USD/kWh  limit=cycle
DoD=0.4  cycles=  3650  throughput=  1460 kWh/kWh  cost=0.205 USD/kWh  limit=calendar
```

Cost per delivered kWh (battery wear only) falls as DoD shrinks, until calendar aging takes over at 0.4 DoD. Shallower cycling requires a larger pack to deliver the same energy per day, so the capital cost of extra capacity must be weighed against the wear savings. A useful quantity for task allocation is the wear cost per discharged kWh:

$$c_{wear}=\frac{C_{pack}}{N_{EFC}\,E_{nom}}$$

which can be added to the energy cost when a fleet manager chooses which robot or pack performs a task.

#### Operating Window

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 265" width="780" height="265" font-family="sans-serif" font-size="12">
<title>Battery SOC Operating Window (svg_diagram)</title>
<rect width="780" height="265" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold">Battery SOC Operating Window (svg_diagram)</text>
<rect x="40" y="60" width="70" height="56" fill="#f4b6b6" stroke="#333" />
<rect x="110" y="60" width="70" height="56" fill="#f9d29a" stroke="#333" />
<rect x="180" y="60" width="490" height="56" fill="#b9e0b4" stroke="#333" />
<rect x="670" y="60" width="70" height="56" fill="#f7eaa0" stroke="#333" />
<text x="425" y="92" text-anchor="middle" font-size="13" font-weight="bold">Mission window</text>
<text x="40" y="136" text-anchor="middle">0%</text>
<text x="110" y="136" text-anchor="middle">10%</text>
<text x="180" y="136" text-anchor="middle">20%</text>
<text x="670" y="136" text-anchor="middle">90%</text>
<text x="740" y="136" text-anchor="middle">100%</text>
<rect x="40" y="158" width="12" height="12" fill="#f4b6b6" stroke="#333" />
<text x="62" y="169">0-10%: Protected floor. Planned operation never enters; BMS cutoff and estimation error live here.</text>
<rect x="40" y="181" width="12" height="12" fill="#f9d29a" stroke="#333" />
<text x="62" y="192">10-20%: Emergency reserve. Return to charger or controlled safe stop only.</text>
<rect x="40" y="204" width="12" height="12" fill="#b9e0b4" stroke="#333" />
<text x="62" y="215">20-90%: Planned mission energy, with routine charging targeting the upper edge.</text>
<rect x="40" y="227" width="12" height="12" fill="#f7eaa0" stroke="#333" />
<text x="62" y="238">90-100%: Top buffer. Charge into it only for missions that need it; limits regeneration headroom.</text>
<text x="390" y="258" text-anchor="middle" font-size="11">Boundaries are illustrative; set them from cell datasheets, estimator accuracy, and mission energy needs.</text>
</svg>

---

### Battery Lifecycle Management

#### Lifecycle Stages

| Stage | Activities | Key data captured |
| --- | --- | --- |
| Specification and sizing | Mission energy and power analysis, chemistry and form factor choice, end-of-life margin | Duty cycle, environment, required SOH floor |
| Procurement and incoming inspection | Verify lot, voltage, resistance, mechanical condition, documentation | Serial numbers, cell lot data, baseline measurements |
| Commissioning | Initial capacity and resistance test, balancing, BMS parameter loading, calibration | Baseline capacity $Q_0$, baseline resistance $R_0$ |
| In-service operation | Energy-aware operation, charging policy, logging, periodic checks | EFC, Ah throughput, temperature exposure, time at high SOC, events |
| Storage and transport | Store at moderate SOC in a cool place, periodic check-ups, compliant shipping | Storage duration, temperature, self-discharge |
| Maintenance and reconditioning | Rebalancing, capacity verification, connector and busbar inspection | SOH trend, imbalance trend |
| Retirement | Remove from primary service when the criteria are met | Final SOH, reason for retirement |
| Second life or end of life | Repurpose to less demanding duty, or recycle via approved channels | Test results, chain-of-custody records |

#### Storage Guidance

For lithium-ion packs stored for weeks or longer, typical manufacturer guidance is a partial state of charge (often roughly 30–60%), a cool and dry environment, and periodic checks so that self-discharge does not drive cells below their minimum voltage. Exact figures are cell and vendor specific, and long-term storage of a pack with an always-on BMS also consumes the pack's charge through the BMS quiescent draw, so a storage or shipping mode that cuts this draw is worth having.

#### Lifecycle Logging

Maintain a per-pack record, stored on the pack (BMS nonvolatile memory) and mirrored to a fleet database so history survives BMS replacement and supports fleet analytics:

| Field group | Examples |
| --- | --- |
| Identity | Serial number, cell lot, chemistry, nominal capacity, commissioning date |
| Usage counters | EFC, Ah throughput, operating hours, charge count |
| Stress histograms | Time in temperature bins, time in SOC bins, peak charge and discharge current counts |
| Health trend | Periodic capacity estimate, resistance estimate, cell imbalance (maximum minus minimum cell voltage) |
| Events | Protection trips, overtemperature, deep discharge, hard shutdowns, charging under temperature limits |
| Maintenance | Balancing operations, firmware and parameter versions, inspections |

#### Retirement Criteria

Combine several indicators rather than relying on one:

- Capacity below the mission-derived $SOH_{min}$.
- Resistance growth large enough that $P_{max}$ falls below the required peak power with margin.
- Cell imbalance that persists after balancing, indicating a weak cell.
- Abnormal self-discharge or temperature rise at modest current.
- Physical indicators: swelling, leakage, corrosion, damaged insulation.
- Accelerating fade rate (the "knee"), indicating a pack approaching rapid degradation.

A pack with any safety indicator (swelling, electrolyte leakage, repeated protection events that cannot be explained) must be removed from service immediately and handled as damaged.

#### Second Life and End of Life

Packs that no longer meet demanding mobile duty may still suit lower-power stationary uses (for example backup or buffering), subject to retesting, re-certification, and suitable BMS integration. At final retirement, use licensed collection and recycling channels. Transport of lithium batteries (including damaged or defective packs) is regulated as dangerous goods, with UN 38.3 testing required for new cells and packs [verify current requirements]. Regions are also introducing battery-specific rules covering traceability, recycled content, and digital "battery passports" (for example, the EU Battery Regulation), with phased application dates that should be checked for your market and battery category.

---

### Safety and Standards

Energy-aware software does not replace hardware protection. A robust pack includes:

- Independent overvoltage, undervoltage, overcurrent, short-circuit, and overtemperature protection that functions without the robot's main computer.
- Fusing and a contactor or protection FET arrangement that can isolate the pack, with pre-charge to limit inrush into capacitive loads.
- Cell-level voltage and strategically placed temperature sensing.
- Fault reporting to the power manager with defined safe-state behavior.
- Mechanical design for vibration, ingress protection, venting paths, and spacing or barriers to limit propagation if a cell fails.

Relevant standards families (verify current editions and applicability to your product and jurisdiction): IEC 62619 (safety of secondary lithium cells and batteries for industrial applications), IEC 62133-2 (portable sealed lithium cells and batteries), UL 1973 (batteries for stationary and motive auxiliary power), UL 2271 (batteries for light electric vehicles), UN 38.3 (transport testing), and IEC 61508 or ISO 13849 for functional safety of protection functions, depending on the robot's safety case.

---

### Validation and Testing

- **Characterization:** capacity at several C-rates and temperatures, OCV-SOC curve at multiple temperatures (charge and discharge), pulse tests for resistance versus SOC and temperature, thermal tests with the cell in its real enclosure.
- **Estimator validation:** compare SOC against a high-accuracy reference under representative duty cycles, including start from wrong initial SOC, long rests, cold starts, and current sensor offset injection. Track worst-case, not only average, error.
- **Energy model validation:** compare predicted and measured energy per task across terrain, payload, speed, and temperature conditions. Tune $\sigma$ values from the observed error distribution, which also sets the admission margin $z\sigma$.
- **Power-limit testing:** verify the robot behaves safely when the BMS reduces DCL and CCL, including at low SOC, cold, and end-of-life resistance.
- **Accelerated aging:** elevated-temperature or high-throughput cycling to validate fade models and find the knee, recognizing that acceleration can alter failure mechanisms [Inference].
- **Fault injection:** sensor dropout, stuck current reading, communication loss with the BMS, charger faults, and abrupt tripped-contactor events.
- **Field monitoring:** compare fleet-wide SOH trends against predictions and use outliers to find bad lots, thermal hot spots in the robot design, or operator behavior patterns.

---

### Design Checklist

1. Derive mission energy and peak power, including worst-case temperature and end-of-life SOH, and size the pack against them with margin.
2. Choose chemistry against energy density, cycle life, thermal safety, and estimation difficulty (flat OCV curves demand better current sensing).
3. Define the SOC window (floor, reserve, routine upper limit) from estimator accuracy and life goals.
4. Build an energy model for the robot's major actions and calibrate it with measurements, including uncertainty.
5. Expose BMS limits (DCL, CCL, SOP) to motion control and planning so they act as constraints rather than trips.
6. Implement hysteretic power modes whose thresholds depend on the energy required to reach a charger.
7. Establish a charging policy: upper SOC target, rate limits, temperature conditioning, scheduling before departure.
8. Log stress history per pack and define mission-based retirement criteria, including a resistance criterion.
9. Provide independent hardware protection and a defined safe state for every battery fault.
10. Plan storage, transport, second-life, and recycling processes before deployment.

**Conclusion**

Energy-aware operation and lifecycle management are one discipline viewed at two timescales. Accurate state estimation lets the robot plan with confidence and keep reserve small, which raises productivity. Operating and charging policies that limit heat, time at high SOC, deep cycling, and unnecessary current determine how many missions the pack can deliver over its life. The best designs treat the battery as a consumable asset with a measurable wear cost, feed that cost into planning and fleet decisions, and retire packs against the mission's real requirements with protection hardware that never depends on software being correct.

**Related Topics**

- Equivalent circuit parameter identification and EKF tuning for SOC estimation
- Battery digital twins and data-driven remaining useful life prediction
- Active balancing topologies and pack-level thermal design
- Energy-aware multi-robot task allocation and charging scheduling
- Inductive and opportunity charging infrastructure for automated fleets
- Battery swapping systems and swap-versus-charge economics
- Thermal runaway propagation, venting, and pack safety design
- Battery passport data models and regulatory compliance for robotic fleets