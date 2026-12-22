## Power Budgeting


### Overview

**Power budgeting** is the systematic quantification of electrical power and energy demand across every load in a robotic or automated system, for every operating mode, and the comparison of that demand against the capability of the sources, converters, conductors, and thermal paths that must support it. It converts a list of components into defensible numbers for battery capacity, converter ratings, fuse and conductor sizing, cooling capacity, and expected runtime.

In Systems Architecture & Design for robotics and automation, the power budget is a living document. It starts as a rough estimate during concept design, is refined as components are selected, and is finally reconciled against measured data from prototypes and field logs.

**Key Points**

- A power budget has two distinct outputs: **power** (watts, for sizing converters, fuses, conductors, and thermal design) and **energy** (watt-hours, for sizing batteries and predicting runtime).
- Peak, continuous, and average power answer different questions and must not be interchanged.
- Conversion losses are part of the budget; a load's rail power is not the same as its source-side power.
- Datasheet values are typically upper bounds or conditional values; measured data replaces assumptions as soon as it is available.
- Margins, diversity factors, and efficiency values are engineering judgments and should be documented with their justification.

---

### Power vs. Energy

| Quantity | Symbol | Unit | Answers |
| --- | --- | --- | --- |
| **Instantaneous power** | $P(t)$ | W | What must the converter, fuse, and conductor carry right now? |
| **Peak power** | $P_{peak}$ | W | Worst-case short-duration demand (motor start, acceleration, radio burst) |
| **Continuous (RMS-thermal) power** | $P_{cont}$ | W | What heats components over minutes to hours? |
| **Average power** | $P_{avg}$ | W | What drives battery runtime over a mission? |
| **Energy** | $E$ | Wh, J | How much stored energy is consumed? |

$$E = \int_{0}^{T} P(t)\,dt$$



$$P_{avg} = \frac{1}{T}\int_{0}^{T} P(t)\,dt = \frac{E}{T}$$



$$I = \frac{P}{V}$$

A system can have a modest average power and a very large peak power (for example, a manipulator that accelerates briefly). Battery discharge-rate limits and converter ratings are governed by peak; runtime is governed by average.

---

### Budgeting Workflow

```mermaid
flowchart TD
    A["Define mission profile<br/>and operating modes"] --> B["Enumerate loads<br/>per subsystem and rail"]
    B --> C["Assign power per mode<br/>(idle, typical, peak)"]
    C --> D["Apply duty cycles<br/>and coincidence factors"]
    D --> E["Propagate through<br/>converter efficiencies"]
    E --> F["Compute source-side power<br/>and energy per mission"]
    F --> G["Size battery, converters,<br/>fuses, conductors, thermal"]
    G --> H["Apply margins<br/>and derating"]
    H --> I["Prototype and measure"]
    I --> J{"Measured within<br/>tolerance of estimate?"}
    J -- No --> K["Update model<br/>and revise design"]
    K --> C
    J -- Yes --> L["Baseline the budget<br/>and monitor in field"]
```

1. **Define the mission profile:** duration, payload, terrain or workspace, duty cycle, ambient temperature range, and required runtime.
2. **Define operating modes:** for example off, sleep, standby, idle, navigation, manipulation, charging, fault recovery.
3. **Enumerate loads:** every consumer, including small ones (LEDs, fans, level shifters, quiescent current of regulators).
4. **Assign power values per load per mode** from datasheets, then replace with measurements.
5. **Group loads by rail** and map rails to the power tree.
6. **Apply efficiency** of each conversion stage to find source-side draw.
7. **Aggregate** into peak, continuous, and average figures, with a justified coincidence factor.
8. **Apply margin** and compare against source, converter, conductor, and thermal limits.
9. **Verify by measurement** and iterate.

---

### Load Characterization

#### Load Categories

| Category | Behavior | Budgeting Approach |
| --- | --- | --- |
| **Constant loads** | Near-fixed draw (logic, sensors, fans) | Use typical value with datasheet maximum for peak |
| **Bursty loads** | Short high-current pulses (radios, LiDAR spin-up, GPUs) | Budget peak and duty cycle separately |
| **Motion loads** | Power varies with torque, speed, and trajectory | Derive from dynamics or measured drive logs |
| **Regenerative loads** | Can return energy to the bus | Budget negative power and bus acceptance |
| **Thermal loads** | Heaters and coolers | Budget by ambient extremes, often the dominant term in outdoor or cold-storage robots |
| **Parasitic loads** | Quiescent current, leakage, standby of powered-down modules | Sum across all rails; significant for long-standby systems |

#### Sources of Power Data

| Source | Reliability | Notes |
| --- | --- | --- |
| **Datasheet typical** | Low to moderate | Conditional on test setup; often not worst case |
| **Datasheet maximum** | Conservative | May overstate average draw considerably |
| **Vendor application notes** | Moderate | Use for specific modes (for example SoC power states) |
| **Bench measurement** | High for the tested condition | Measure across modes and temperature |
| **Field telemetry** | Highest | Reflects real duty cycles and aging |
| **Simulation / dynamic model** | Moderate to high | Requires validated model parameters |

#### Motor Power Estimation

For a rotating actuator, mechanical output power and electrical input power relate through torque, speed, and efficiency:

$$P_{mech} = \tau \cdot \omega$$



$$P_{elec,in} = \frac{\tau \cdot \omega}{\eta_{motor}\,\eta_{drive}} + P_{fixed}$$

For a wheeled mobile robot, traction power can be approximated from rolling resistance, grade, acceleration, and aerodynamic drag:

$$F_{traction} = m g C_{rr} + m g \sin\theta + m a + \tfrac{1}{2}\rho_{air} C_d A v^2$$



$$P_{wheel} = F_{traction} \cdot v$$

**Example: traction power for a 150 kg AMR**

```python
import math

m = 150.0          # kg, total mass
g = 9.81
c_rr = 0.02        # rolling resistance coefficient (assumed)
v = 1.5            # m/s cruise
a = 0.5            # m/s^2 during acceleration
grade_deg = 0.0
eta_drivetrain = 0.75   # motor + gearbox + drive (assumed)

def traction_power(accel):
    f = m * g * c_rr + m * g * math.sin(math.radians(grade_deg)) + m * accel
    return f * v

p_cruise_mech = traction_power(0.0)
p_accel_mech = traction_power(a)

print(f"Cruise: {p_cruise_mech/eta_drivetrain:.0f} W electrical")
print(f"Accel:  {p_accel_mech/eta_drivetrain:.0f} W electrical")
# Cruise ~ 59 W; Accel ~ 206 W (approx.)
```

Coefficients and efficiencies are assumptions; measure them on the real platform. Drivetrain efficiency varies substantially with load and speed.

**Regeneration:** when decelerating, mechanical power becomes negative. Electrical return is limited by drive efficiency and by how much the bus and battery can absorb.

$$P_{regen,elec} \approx -\eta_{regen}\,\lvert P_{mech} \rvert$$



---

### Operating Modes and Duty Cycles

A load's contribution to mission energy depends on how long it spends in each mode.

$$P_{avg,load} = \sum_{k} P_k \cdot d_k, \qquad \sum_k d_k = 1$$

where $d_k$ is the fraction of time in mode $k$.

**Example: mode table for a warehouse AMR**

| Mode | Duty Fraction | Drives (W) | Compute (W) | Sensors (W) | Misc (W) | Total Rail Power (W) |
| --- | --- | --- | --- | --- | --- | --- |
| Idle / waiting | 0.20 | 5 | 20 | 15 | 8 | 48 |
| Navigation | 0.55 | 80 | 40 | 22 | 10 | 152 |
| Manipulation / docking | 0.15 | 200 | 45 | 22 | 12 | 279 |
| Peak acceleration (transient) | 0.10 | 450 | 55 | 22 | 12 | 539 |

```python
modes = {
    "idle":  (0.20, 48),
    "nav":   (0.55, 152),
    "manip": (0.15, 279),
    "accel": (0.10, 539),
}
assert abs(sum(d for d, _ in modes.values()) - 1.0) < 1e-9

p_avg = sum(d * p for d, p in modes.values())
p_peak = max(p for _, p in modes.values())
print(f"Average rail power: {p_avg:.1f} W, peak rail power: {p_peak} W")
# Average ~ 48*0.2 + 152*0.55 + 279*0.15 + 539*0.10 = 9.6 + 83.6 + 41.85 + 53.9 = 188.95 W
```

Duty cycles should come from mission simulation or logged operation, not intuition. Average power is highly sensitive to duty assumptions.

---

### Power Tree and Efficiency Propagation

Loads are rarely powered directly from the source. Each conversion stage draws more power than it delivers.

$$\eta_{chain} = \prod_{i=1}^{n} \eta_i$$



$$P_{in} = \frac{P_{out}}{\eta_{chain}}$$



$$P_{loss} = P_{in} - P_{out} = P_{out}\left(\frac{1}{\eta_{chain}} - 1\right)$$

```mermaid
flowchart LR
    BAT["Battery 48 V<br/>source side"] --> D["Drive stage<br/>eta 0.95"]
    BAT --> C12["DC-DC 48 to 12 V<br/>eta 0.93"]
    BAT --> C24["Isolated 48 to 24 V<br/>eta 0.90"]
    C12 --> C5["DC-DC 12 to 5 V<br/>eta 0.92"]
    C12 --> CMP["Compute 12 V"]
    C5 --> SNS["Sensors 5 V"]
    C24 --> SAF["Safety + I/O 24 V"]
    D --> MOT["Motors"]
```

**Example: source-side power for the sensor rail**

A 5 V sensor load of 10 W passes through 48→12 V (93%) and 12→5 V (92%):

$$\eta_{chain} = 0.93 \times 0.92 = 0.8556$$



$$P_{source} = \frac{10}{0.8556} \approx 11.7\ \text{W}$$

**Efficiency caveats**

- Converter efficiency is **load-dependent**: it typically drops at light load (fixed switching and quiescent losses) and again at heavy load (conduction losses). Use the efficiency at the actual operating point, not the datasheet peak.
- Efficiency depends on input voltage; evaluate across the battery discharge range.
- Standby and light-load losses can dominate budgets for long-idle systems.

**Example: power tree spreadsheet model**

```python
from dataclasses import dataclass, field

@dataclass
class Node:
    name: str
    eta: float = 1.0                 # conversion efficiency (1.0 for pure loads)
    load_w: float = 0.0              # direct load at this node (output side)
    children: list = field(default_factory=list)

    def output_power(self) -> float:
        return self.load_w + sum(c.input_power() for c in self.children)

    def input_power(self) -> float:
        return self.output_power() / self.eta

battery = Node("battery_bus", eta=1.0, children=[
    Node("drives", eta=0.95, load_w=150.0),
    Node("dcdc_12v", eta=0.93, load_w=0.0, children=[
        Node("compute", eta=1.0, load_w=40.0),
        Node("dcdc_5v", eta=0.92, children=[
            Node("sensors", eta=1.0, load_w=22.0),
        ]),
    ]),
    Node("dcdc_24v_iso", eta=0.90, load_w=10.0),
])

print(f"Total source-side power: {battery.input_power():.1f} W")
```

Model structure is illustrative; production tools may add mode dependence, temperature, and voltage-dependent efficiency curves.

---

### Aggregation: Peak, Continuous, and Coincidence

Summing every load's maximum yields an upper bound that is often unrealistically high, because loads seldom peak simultaneously. A **coincidence (diversity) factor** reduces the sum, but only when justified.

$$P_{peak,system} = k_{c} \sum_i P_{i,peak}, \qquad 0 < k_c \leq 1$$

| Approach | Description | Risk |
| --- | --- | --- |
| **Worst-case sum** | Sum all peak values with $k_c = 1$ | Overdesign, cost and mass penalty |
| **Coincidence factor** | Apply $k_c$ based on system analysis | Underdesign if unjustified |
| **Scenario-based** | Identify the worst credible simultaneous scenario (for example arm at full extension while driving uphill) | Requires mission and dynamics analysis |
| **Measured worst case** | Log peak demand from stress tests | Only as good as the test coverage |

**Guidance**

- Safety-relevant paths (brakes, safety controllers, protective stops) should be budgeted to the worst case, not a diversity-reduced value.
- Motor drives sharing a bus can coincide during synchronized motion; do not assume independence without trajectory analysis.
- Startup transients (inrush, motor breakaway, compute boot) often produce the highest instantaneous demand.

**Example: worst-case vs. scenario-based peak**

| Load | Individual Peak (W) |
| --- | --- |
| Traction drives | 450 |
| Arm | 400 |
| Compute | 60 |
| Sensors | 22 |
| Safety + IO | 15 |
| **Sum of peaks** | **947** |

If task planning prohibits full arm motion during peak traction acceleration (enforced by the controller), the credible peak may be arm at 100 W with traction at 450 W: $450 + 100 + 60 + 22 + 15 = 647$ W. This reduction is valid only if the software constraint is verified and safe-fail behavior is defined for violations.

---

### Margins and Derating

Margins protect against estimation error, component variation, aging, and future feature growth.

| Margin Type | Purpose | Typical Practice |
| --- | --- | --- |
| **Estimation margin** | Covers uncertainty in early-stage numbers | Larger early in design, reduced as measurements replace estimates |
| **Growth margin** | Accommodates added features and sensors | Often specified as a percentage held in reserve |
| **Component derating** | Extends life and reduces thermal stress | Run converters, connectors, and fuses below rated limits |
| **Environmental derating** | High ambient temperature reduces ratings | Apply manufacturer derating curves |
| **Aging margin** | Battery capacity and efficiency degrade | Size for end-of-life, not beginning-of-life |

A margin schedule that tightens as the design matures is common practice (for example larger margins at concept, smaller at production release), but the specific percentages are project decisions and should be recorded with rationale. **[Inference]** Typical concept-phase margins in the range of 20-30% are widely cited in engineering practice, but no universal standard mandates specific values.

$$P_{design} = P_{estimated} \times (1 + m_{estimation}) \times (1 + m_{growth})$$

Avoid stacking margins blindly; multiplicative margin stacking across many layers can produce significant overdesign.

---

### Energy Budget and Battery Sizing

#### Runtime Calculation

$$E_{mission} = \int_0^{T_{mission}} P_{source}(t)\,dt \approx P_{avg,source} \cdot T_{mission}$$



$$E_{nominal} = \frac{E_{mission}}{DoD \cdot \eta_{batt} \cdot k_{temp} \cdot k_{aging}}$$

| Factor | Meaning |
| --- | --- |
| $DoD$ | Usable depth of discharge (fraction of nominal capacity permitted for use) |
| $\eta_{batt}$ | Battery discharge efficiency (internal resistance losses) |
| $k_{temp}$ | Capacity retention at operating temperature (below 1 in cold conditions) |
| $k_{aging}$ | End-of-life capacity fraction (often taken relative to a defined end-of-life threshold) |

**Example: battery sizing for an 8-hour mission**

```python
p_avg_load_w = 189.0          # rail-side average from mode table
eta_chain = 0.90              # blended conversion efficiency (assumed)
p_avg_source = p_avg_load_w / eta_chain

t_mission_h = 8.0
e_mission_wh = p_avg_source * t_mission_h

dod = 0.85
eta_batt = 0.97
k_temp = 0.90                 # cold-environment retention (assumed)
k_aging = 0.80                # end-of-life capacity (assumed)
reserve = 1.15                # 15% mission reserve (assumed)

e_nominal_wh = e_mission_wh * reserve / (dod * eta_batt * k_temp * k_aging)
print(f"Mission energy: {e_mission_wh:.0f} Wh")
print(f"Required nominal capacity: {e_nominal_wh:.0f} Wh")
# Mission ~ 1680 Wh; nominal ~ 3255 Wh (approx.)
```

Every derating factor above is an assumption to be replaced with cell datasheet curves and measurements.

#### Power Capability Check

Energy sizing alone is insufficient. The pack must also deliver peak power without excessive voltage sag or overheating.

$$I_{peak,batt} = \frac{P_{peak,source}}{V_{batt,min}}$$



$$C\text{-rate} = \frac{I_{peak,batt}}{C_{Ah}}$$



$$V_{sag} = I_{peak,batt} \cdot R_{internal}$$

**Example: peak current check**

```python
p_peak_source_w = 647.0 / 0.90        # rail-side peak / efficiency
v_batt_min = 39.0                     # V at end of discharge
capacity_ah = 3255.0 / 48.0           # from nominal energy at 48 V nominal
r_internal = 0.060                    # ohm, pack incl. BMS path (assumed, aged)

i_peak = p_peak_source_w / v_batt_min
c_rate = i_peak / capacity_ah
v_sag = i_peak * r_internal
print(f"Peak current ~ {i_peak:.1f} A, C-rate ~ {c_rate:.2f} C, sag ~ {v_sag:.2f} V")
```

Because constant-power loads draw more current as voltage falls, evaluate current at the **minimum** voltage including sag. Peak current then feeds directly into fuse, contactor, and conductor sizing.

**Constant-power load effect:** switching converters behave as constant-power loads, so a lower bus voltage increases input current and can produce a destabilizing negative-resistance effect under sag; verify converter undervoltage lockout and hysteresis.

#### Charging and Duty Cycle

For fleets, the budget extends to charging infrastructure.

$$T_{charge} \approx \frac{E_{consumed}}{P_{charge} \cdot \eta_{charge}}$$



$$U_{fleet} = \frac{T_{operate}}{T_{operate} + T_{charge}}$$

Charge power limits from cell chemistry and temperature constrain achievable availability.

---

### Thermal Budget

Every watt lost becomes heat that must be removed.

$$P_{heat} = P_{in} - P_{out,useful}$$



$$T_{j} = T_{amb} + P_{diss} \cdot R_{\theta,JA}$$

| Heat Source | Typical Contribution |
| --- | --- |
| Converters | $P_{out}(1/\eta - 1)$ |
| Motor drives | Switching and conduction losses |
| Motors | $I^2 R$ winding losses, often dominant at high torque |
| Compute | Nearly all input power becomes heat |
| Cabling and connectors | $I^2 R$ |
| Battery | $I^2 R_{internal}$ during high-rate discharge and charge |

**Enclosure-level check**

$$\Delta T_{enclosure} = \frac{P_{heat,total}}{h\,A_{surface}}$$

Here $h$ is an effective heat transfer coefficient and $A_{surface}$ is the effective radiating and convecting area. Values of $h$ vary widely with airflow, orientation, and finish; treat estimates as first-order and confirm with thermal soak tests.

**Cross-link with power budget:** rising temperature increases resistance and reduces efficiency, so a thermally limited design can enter a positive feedback loop. Budget power at the **hot** operating point.

---

### Budgeting for Special Conditions

| Condition | Budgeting Consideration |
| --- | --- |
| **Cold environment** | Reduced battery capacity and power capability; heater loads may dominate |
| **Hot environment** | Fan and cooling loads increase; converter derating reduces available power |
| **Startup / boot** | Peak inrush and simultaneous initialization; sequence loads to limit peak |
| **Fault recovery** | Motors re-energize, brakes release, compute reboots; may be the highest transient |
| **Charging** | Separate budget for charge path, connector rating, and thermal limits |
| **Standby / storage** | Parasitic drain determines shelf life; quiescent current of always-on rails is critical |
| **Degraded mode** | Reduced-capability operation must fit within the remaining source capability |
| **Emergency stop / brake** | Brake release and holding power for safety-rated brakes must be budgeted at worst case |

**Example: standby drain**

```python
quiescent_ua = {
    "bms_sleep": 80,
    "rtc_and_wake_logic": 15,
    "dcdc_always_on_iq": 120,
    "wireless_wake_radio": 200,
}
i_total_ma = sum(quiescent_ua.values()) / 1000.0     # mA
capacity_mah = 3255.0 / 48.0 * 1000.0                # from nominal Wh at 48 V
days = capacity_mah / i_total_ma / 24.0
print(f"Standby draw {i_total_ma:.3f} mA -> ~{days:.0f} days to depletion (ignoring self-discharge)")
```

Battery self-discharge and BMS-driven cutoffs also limit real shelf life; results here are idealized.

---

### Software and System-Level Power Management

Architecture-level budgets can be improved through software and control strategies.

| Strategy | Effect |
| --- | --- |
| **Dynamic voltage and frequency scaling (DVFS)** | Reduces compute power at low load |
| **Power gating and sleep states** | Removes power from unused subsystems |
| **Task scheduling and load shedding** | Prevents simultaneous peaks; sheds nonessential loads at low state of charge |
| **Motion planning with energy cost** | Smoother trajectories reduce peak and average traction power |
| **Peak shaving with supercapacitors** | Buffers short peaks so the battery sees a lower peak |
| **Adaptive sensing rates** | Lowers sensor and radio duty cycle |
| **Thermal throttling** | Limits power to remain within thermal envelope |

**Example: power-aware load shedding policy**

```yaml
power_policy:
  soc_thresholds:
    - soc_pct: 30
      action: reduce_max_speed
      value_mps: 1.0
    - soc_pct: 20
      action: disable_nonessential_sensors
      targets: [rear_camera, aux_lidar]
    - soc_pct: 10
      action: return_to_dock
  peak_limits:
    bus_power_w: 700
    action_on_exceed: throttle_arm_acceleration
```

Policy values are illustrative. Load shedding must never remove power from safety-rated functions.

---

### Measurement and Validation

| Method | Instrument | Notes |
| --- | --- | --- |
| **Bench characterization** | Programmable DC supply/load, power analyzer, shunt + scope | Measure each mode at several voltages |
| **In-system logging** | Power monitor ICs, drive telemetry, BMS current and voltage | Log at rates sufficient to capture peaks |
| **Transient capture** | Oscilloscope with current probe | Startup, brake release, stall |
| **Thermal soak** | Chamber, thermocouples, IR camera | Steady-state temperatures at max ambient |
| **Mission replay** | Repeat recorded mission on a dynamometer or in the field | Validates duty-cycle assumptions |
| **Fleet telemetry** | Cloud-collected power and energy data | Detects drift and aging |

**Sampling considerations:** average-power logging at 1 Hz can miss millisecond peaks that trip protection or cause brownouts; capture peaks with high-bandwidth instruments and use logged averages only for energy.

```python
# Compute energy and peak statistics from a logged power trace
import numpy as np

t = np.array([...])           # seconds, monotonically increasing
p = np.array([...])           # watts, same length as t

energy_wh = np.trapz(p, t) / 3600.0
p_avg = energy_wh * 3600.0 / (t[-1] - t[0])
p_peak = p.max()
p_99 = np.percentile(p, 99)
print(f"E={energy_wh:.2f} Wh, avg={p_avg:.1f} W, peak={p_peak:.1f} W, p99={p_99:.1f} W")
```

Replace placeholder arrays with logged data. In recent NumPy releases `np.trapz` is renamed `np.trapezoid`; verify against the installed version.

**Correlation of estimate to measurement**

| Metric | Use |
| --- | --- |
| **Percent error per subsystem** | Identify the worst-estimated components |
| **Budget burn-down** | Track remaining margin as design matures |
| **Model-to-measurement drift** | Triggers model recalibration |

---

### Budget Documentation Template

| Field | Content |
| --- | --- |
| **Load ID / name** | Unique identifier and description |
| **Subsystem / owner** | Responsible team |
| **Rail and voltage** | Supply rail and nominal voltage range |
| **Mode powers** | Off, standby, idle, typical, peak (W) |
| **Duty cycle per mode** | Fraction of time |
| **Data source and confidence** | Datasheet, estimate, or measurement; confidence level |
| **Efficiency chain** | Converters between source and load |
| **Source-side power** | Computed |
| **Margin applied** | Type and percentage |
| **Notes and assumptions** | Coincidence assumptions, temperature, firmware dependencies |
| **Revision and date** | Change control |

**Example: budget table extract**

| Load | Rail | Idle (W) | Typical (W) | Peak (W) | Source | Confidence |
| --- | --- | --- | --- | --- | --- | --- |
| Traction drive L | 48 V | 2.5 | 40 | 225 | Model | Medium |
| Traction drive R | 48 V | 2.5 | 40 | 225 | Model | Medium |
| Compute module | 12 V | 10 | 35 | 60 | Measured | High |
| 3D LiDAR | 12 V | 6 | 10 | 14 | Datasheet | Medium |
| Stereo camera | 5 V | 1.5 | 2.5 | 3 | Datasheet | Medium |
| Safety scanner | 24 V | 4 | 4 | 6 | Datasheet | Medium |

---

### Tooling

| Tool Type | Examples | Role |
| --- | --- | --- |
| **Spreadsheets** | Excel, Google Sheets | Early-stage budgets with scenario tabs |
| **Scripted models** | Python (pandas, NumPy), MATLAB | Mode-based and mission-driven computation, parameter sweeps |
| **Circuit and system simulation** | SPICE-family tools, Simulink, Modelica | Converter dynamics, battery models, transients |
| **Vendor power estimators** | SoC and FPGA power calculators | Compute power per configuration |
| **Battery modeling tools** | Equivalent-circuit models, cell vendor data | Runtime and sag prediction |
| **Power monitoring hardware** | INA-family monitors, PMBus devices, BMS telemetry | In-system measurement |
| **Version control** | Git for budget models | Traceability and review |

Tools listed are representative examples; select based on team workflow and required fidelity.

---

### Common Pitfalls

- **Adding datasheet maximums and calling it typical:** overstates average draw and runtime demand.
- **Using average power for sizing protection or converters:** peak and transient values govern.
- **Ignoring conversion losses:** understates source draw and heat.
- **Assuming peak efficiency at all loads:** light-load and heavy-load efficiency are lower.
- **Neglecting quiescent and standby loads:** dominates shelf life and idle-heavy missions.
- **Forgetting battery aging and temperature:** beginning-of-life room-temperature capacity is optimistic.
- **Overlooking regenerative limits:** assuming energy always returns to the battery.
- **Unjustified diversity factors:** underdesign when loads coincide.
- **Static budgets:** no updates after measurement, so estimates and reality diverge.
- **Neglecting the cold-start and fault-recovery transients:** often the actual worst case.
- **Ignoring constant-power behavior at low voltage:** current rises exactly when the battery is weakest.
- **Budgeting only electrical power:** thermal and mechanical (mass, volume) consequences of batteries and cooling are left unaddressed.

---

### Worked Example: Power Budget for a Mobile Manipulator

**Inputs**

| Load | Rail | Idle (W) | Nav (W) | Manip (W) | Peak (W) |
| --- | --- | --- | --- | --- | --- |
| Traction drives | 48 V | 5 | 80 | 20 | 450 |
| Arm (6-axis) | 48 V | 15 | 10 | 150 | 400 |
| Compute | 12 V | 20 | 40 | 45 | 60 |
| Sensors | 12 V / 5 V | 15 | 22 | 22 | 22 |
| Safety + IO | 24 V | 10 | 10 | 12 | 15 |

Efficiency: drives 0.95, 12 V path 0.93 (48→12 V), 5 V sub-path 0.92 (of 12 V), 24 V path 0.90. Duty fractions: idle 0.20, nav 0.55, manip 0.25.

**Computation**

```python
loads = {
    #            idle  nav  manip  peak    eta
    "drives":   (5,    80,  20,    450,    0.95),
    "arm":      (15,   10,  150,   400,    0.95),
    "compute":  (20,   40,  45,    60,     0.93),
    "sensors":  (15,   22,  22,    22,     0.93 * 0.92),   # via 12 V then 5 V
    "safety":   (10,   10,  12,    15,     0.90),
}
duty = {"idle": 0.20, "nav": 0.55, "manip": 0.25}

def src(p, eta):
    return p / eta

avg_source = 0.0
for name, (pi, pn, pm, pk, eta) in loads.items():
    p_avg_rail = pi*duty["idle"] + pn*duty["nav"] + pm*duty["manip"]
    avg_source += src(p_avg_rail, eta)

# Scenario-based peak: traction peak + reduced arm (100 W) + others at peak
peak_rails = {"drives": 450, "arm": 100, "compute": 60, "sensors": 22, "safety": 15}
peak_source = sum(src(peak_rails[n], loads[n][4]) for n in peak_rails)

print(f"Average source power ~ {avg_source:.0f} W")
print(f"Scenario peak source power ~ {peak_source:.0f} W")
```

**Interpretation steps**

1. Average source power sizes battery energy for the required runtime (see energy budget section).
2. Scenario peak source power, divided by minimum battery voltage, gives peak current for fuse, contactor, and conductor sizing.
3. Sum of conversion and drive losses gives the thermal load for enclosure design.
4. Apply margin and aging factors, then reconcile with prototype measurements.

---

### Verification Checklist

| Item | Verified By |
| --- | --- |
| Every load and mode enumerated, including parasitics | Design review, bill of materials cross-check |
| Peak, continuous, and average clearly distinguished | Budget structure review |
| Efficiency evaluated at operating point and voltage range | Datasheet curves, bench measurement |
| Coincidence assumptions documented and enforced | Scenario analysis, control software verification |
| Battery energy sized with aging, temperature, and reserve | Calculation with cell data |
| Battery power capability and sag at minimum voltage | Calculation and pack test |
| Peak current propagated to fuses, contactors, conductors | Cross-check with protection schedule |
| Thermal budget consistent with power losses | Thermal soak test |
| Margins recorded with rationale | Documentation review |
| Estimates reconciled with measurements | Test reports, telemetry |

---

### Conclusion

Power budgeting translates a robot's mission, operating modes, and component choices into quantified power and energy requirements that drive battery capacity, converter ratings, protection, conductor sizing, and thermal design. Effective budgets separate peak, continuous, and average power; propagate load-dependent conversion efficiency through the power tree; apply justified coincidence factors and derating; and account for aging, temperature, standby drain, and regeneration. Because early-stage inputs are uncertain, the budget is refined iteratively with bench measurements, mission replay, and fleet telemetry until estimates and measured behavior agree within documented tolerances.

**Related Topics**

- Power Distribution, Regulation and Fusing
- Battery Chemistry, Sizing and Management Systems
- Motor Sizing and Drive Selection
- Regenerative Energy Management and Brake Chopper Design
- Thermal Management of Power Electronics
- DC-DC Converter Efficiency and Light-Load Behavior
- Mission Profile Modeling and Simulation
- Supercapacitor Peak Shaving
- Charging Infrastructure and Fleet Energy Planning
- Power Monitoring Instrumentation and Telemetry
- Energy-Aware Motion Planning and Compute Power Management