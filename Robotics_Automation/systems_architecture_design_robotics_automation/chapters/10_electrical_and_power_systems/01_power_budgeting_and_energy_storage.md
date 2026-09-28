## Power Budgeting and Energy Storage


### Overview and Systems-Level Framing

Power budgeting is the discipline of accounting for every source and consumer of electrical energy in a robotic system to ensure the energy storage subsystem can supply peak and sustained demand across the full mission profile. It is fundamentally a systems engineering exercise rather than a purely electrical one: an undersized battery, an unaccounted-for inrush current, or a control loop that throttles under brownout conditions can each independently cause mission failure regardless of how well any single subsystem was designed in isolation. Power budgeting sits architecturally upstream of nearly every other design decision in this curriculum — the real-time software design constraints, the choice of onboard compute, and even middleware topology (a power-constrained edge node may run a lighter-weight transport than a tethered one) all depend on the power budget established early in the design process.

### Constructing a Power Budget

#### Load Enumeration and Duty Cycling

A power budget begins with an exhaustive enumeration of every electrical load in the system, each characterized by its voltage rail, nominal current draw, peak/inrush current, and **duty cycle** (the fraction of a mission during which the load is active at a given power level). Loads are rarely constant: a motor draws far more current during acceleration than at steady-state velocity, a lidar's laser emitter may pulse rather than draw continuously, and compute modules often support multiple power states (idle, active, boost).

| Load Category | Typical Behavior | Budgeting Consideration |
| --- | --- | --- |
| Actuators (motors, servos) | High peak (stall/acceleration), variable sustained | Peak current sizes wiring/fusing; sustained current sizes battery capacity |
| Compute (SBC, GPU module) | Relatively constant, workload-dependent | Thermal throttling under sustained high draw affects both power and performance |
| Sensors (lidar, camera, IMU) | Often constant or periodic | Startup inrush frequently exceeds steady-state draw |
| Communications (WiFi, cellular) | Bursty, transmit >> receive/idle | Peak transmit current can be a significant, easily underestimated spike |
| Housekeeping (fans, LEDs, regulators) | Constant, typically small individually | Aggregate housekeeping load is frequently underestimated as "negligible" |

#### The Power Budget Table and Margin

The core deliverable of power budgeting is a table aggregating every load's power draw across defined mission phases (e.g., startup, idle/standby, nominal operation, peak-demand maneuver, charging), from which total system current and power draw per phase are derived. Sound engineering practice reserves an explicit **design margin** — commonly 20–30% above the calculated worst-case sustained draw — to absorb load growth during development (added sensors, firmware feature creep), component-to-component manufacturing variance, and battery capacity fade over its service life. [Inference] The specific margin percentage appropriate for a given program depends on program maturity and risk tolerance; early-stage prototypes commonly carry larger margins than a design nearing production, where every added margin percentage has direct cost and mass implications.

```mermaid
graph TD
    A["Enumerate All Loads (svg_diagram)"] --> B["Characterize per Load: Voltage, Nominal I, Peak I, Duty Cycle (svg_diagram)"]
    B --> C["Define Mission Phases (svg_diagram)"]
    C --> D["Aggregate Power per Phase (svg_diagram)"]
    D --> E["Identify Worst-Case Phase (svg_diagram)"]
    E --> F["Apply Design Margin, ~20-30% (svg_diagram)"]
    F --> G["Size Energy Storage and Power Distribution (svg_diagram)"]
```

#### Peak vs. Sustained Power: Distinct Sizing Drivers

A power budget must separately track **peak power** (the instantaneous maximum, which sizes wiring gauge, connector ratings, fusing/circuit protection, and the battery's discharge current capability) and **sustained/average power** (which, integrated over mission duration, sizes total energy — and therefore battery capacity). A design that only accounts for average power risks undersizing conductors and protection devices for transient peaks (a manipulator arm's acceleration spike, a motor's stall current before it reaches operating speed); a design that only accounts for peak power risks an oversized, unnecessarily heavy battery relative to what the mission profile actually consumes over time. Both figures are necessary and serve different downstream design decisions.

### Energy Storage: Battery Chemistry Selection

#### Common Chemistries in Robotics

| Chemistry | Energy Density | Discharge Rate (C-rating) | Notes |
| --- | --- | --- | --- |
| Lithium Polymer (LiPo) | High | Very high (often 20–100C) | Standard for high-power mobile robotics, drones; less tolerant of physical damage/overcharge, requires careful charge/discharge protection |
| Lithium-Ion (Li-ion, e.g., 18650/21700 cells) | High | Moderate to high | Common in longer-duration mobile robots; better cycle life than LiPo in many cell designs |
| Lithium Iron Phosphate (LiFePO4) | Moderate | Moderate | Favored where thermal stability and cycle life outweigh raw energy density — stationary or safety-sensitive applications |
| Nickel-Metal Hydride (NiMH) | Moderate-low | Moderate | Largely legacy in modern robotics; more tolerant of abuse, lower energy density |
| Solid-state (emerging) | High (projected) | Varies by design | [Speculation] Not yet broadly deployed in production robotics at time of writing; evaluate current commercial availability before committing a design to this chemistry |

Chemistry selection is a multi-dimensional trade-off among energy density (mission duration/range per unit mass), power density (ability to source peak current, relevant for highly dynamic actuators), cycle life (total charge/discharge cycles before capacity degrades below usable threshold), thermal behavior and failure mode safety, and cost. A legged robot with high instantaneous power demands from its actuators during dynamic locomotion has different chemistry priorities than a slow-moving, long-duration inspection rover optimizing for energy density and cycle life over years of service.

#### Battery Capacity Sizing

Battery capacity (commonly expressed in Wh or Ah at a nominal voltage) is derived from the sustained power budget integrated over the required mission duration, divided by the battery's usable depth of discharge (batteries are rarely discharged to 0% in practice — a safety margin, often 10–20% reserved capacity, protects against premature cutoff and preserves cycle life), and further adjusted for capacity fade over the battery's expected service life (lithium chemistries commonly retain roughly 80% of rated capacity at end-of-life, meaning a battery sized only against day-one capacity will underperform its specification as it ages).

$$C_{required} = \frac{P_{sustained} \times t_{mission}}{V_{nominal} \times DoD_{usable} \times \eta_{system} \times f_{EOL}}$$

where $\eta_{system}$ is overall power-path conversion efficiency (regulators, wiring losses) and $f_{EOL}$ is the end-of-life capacity fade factor.

### Power Distribution Architecture

#### Voltage Rail Topology

Most robotic systems require multiple distinct voltage rails — a raw battery rail (often unregulated or lightly regulated, feeding high-current actuator drivers directly), and one or more regulated rails (5V/3.3V logic, 12V/24V for sensors or auxiliary systems) derived via DC-DC conversion. Architecturally, this rail structure is a direct analog to the Hardware Abstraction Layer pattern discussed under software design patterns for robotics: isolating a sensitive compute or sensor rail behind its own regulator protects it from the voltage sag and electrical noise that high-current actuator switching induces on the raw battery rail, the electrical equivalent of decoupling a fragile consumer from a noisy, high-variance producer.

```mermaid
graph TB
    Battery["Battery Pack"] --> RawRail["Raw/High-Current Rail (svg_diagram)"]
    RawRail --> Motors["Motor Drivers (svg_diagram)"]
    Battery --> Reg1["DC-DC Regulator (svg_diagram)"]
    Reg1 --> LogicRail["5V/3.3V Logic Rail (svg_diagram)"]
    LogicRail --> Compute["Compute Module (svg_diagram)"]
    LogicRail --> SensorsRail["Sensor Rail (svg_diagram)"]
    Battery --> Reg2["Isolated/Filtered Regulator (svg_diagram)"]
    Reg2 --> Comms["Communications Module (svg_diagram)"]
```

#### Power Path Protection and Monitoring

A power distribution architecture standardly includes fusing or electronic circuit protection sized against each rail's peak current, reverse-polarity protection, and — increasingly in modern designs — a Battery Management System (BMS) providing cell-level voltage monitoring, over-current/over-voltage/under-voltage cutoff, thermal monitoring, and (for multi-cell packs) cell balancing to prevent individual cell divergence that degrades pack capacity and safety over time. The BMS is frequently the architectural boundary at which analog power-domain concerns (cell voltage, current) are converted into digital telemetry consumable by the software stack — a battery state topic published onto the same middleware discussed under middleware and distributed computing, allowing high-level software (task planners, the finite state machines and behavior trees discussed earlier in this chapter) to make power-aware decisions such as the low-battery Fallback branch shown in that item's Nav2 example.

### Software-Level Power Awareness

#### Power State Reporting and the Software-Electrical Boundary

Robust robotic architectures expose battery/power state as first-class data available to the same decision-making layers governing task execution — the behavior tree Condition node checking "is battery above 20%?" from the state machines and behavior trees item depends directly on this power-budgeting infrastructure existing and reporting accurate, low-latency state. A power budget that is accurate on paper but not exposed as live, trustworthy telemetry to software provides limited operational value, since the software cannot make power-aware decisions (return-to-dock, reduced-power mode, task deferral) without that data path.

#### Dynamic Power Management and Graceful Degradation

Beyond simple threshold-based low-battery handling, more sophisticated architectures implement **graceful degradation**: as available energy drops, the system incrementally reduces non-essential load (dimming non-critical sensors, reducing compute clock rates, disabling redundant subsystems) to extend safe operating time before a hard cutoff, rather than operating at full power until an abrupt shutdown. This connects to the real-time software design concerns discussed earlier — dynamic frequency/voltage scaling on compute modules trades processing throughput for power savings, and any control loop relying on a fixed-rate compute budget must be re-validated for timing correctness at reduced clock states if graceful degradation is architected to touch compute power states.

### Charging and Energy Replenishment Architecture

#### Charging Topologies

- **Manual/removable battery swap**: simplest architecturally, requires no onboard charging circuitry beyond basic protection, but demands human intervention and duplicate battery inventory, making it unsuitable for fully autonomous, long-duration deployments.
- **Docking/contact charging**: the robot autonomously navigates to a charging station and makes physical electrical contact (pins, blades) — requires precise docking behavior (itself often implemented as a dedicated behavior tree subtree or FSM state, per the state machines and behavior trees item) and reliable contact mechanics, but avoids the efficiency losses of wireless charging.
- **Wireless/inductive charging**: eliminates mechanical contact wear and simplifies docking tolerance, at the cost of lower transfer efficiency and typically slower charge rates than direct contact.
- **Energy harvesting** (solar, kinetic): supplements rather than replaces primary energy storage in most robotic applications given current harvesting power densities relative to typical robotic load; [Inference] viable as a primary source mainly for very low-power, long-duration deployments (environmental monitoring nodes) rather than actively mobile, high-power robots.

#### Fleet-Level Charging Architecture

For multi-robot deployments, charging becomes a scheduling and resource-contention problem architecturally similar to the distributed computing concerns discussed earlier in this chapter: a fixed number of charging stations serving a larger robot fleet requires coordination logic (a fleet manager component) to schedule charging slots, route low-battery robots to available stations, and avoid contention — a problem that compounds the individual robot's own power-aware task deferral logic with a facility-level resource allocation layer.

**Key Points**

- Power budgeting requires separately tracking peak power (drives wiring, protection, and battery discharge-rate sizing) and sustained power (drives total energy/capacity sizing) — conflating the two under- or over-designs different parts of the system.
- Design margin (commonly 20–30%) over calculated worst-case sustained draw absorbs load growth, manufacturing variance, and battery capacity fade over the design's service life.
- Battery chemistry selection trades energy density, power density, cycle life, thermal safety, and cost against each other; no chemistry dominates on every axis.
- Capacity sizing must account for usable depth-of-discharge and end-of-life capacity fade, not just day-one rated capacity, or the design will underperform as the battery ages.
- Voltage rail topology (raw battery rail vs. regulated logic/sensor rails) is the electrical-domain analog of the Hardware Abstraction Layer pattern, isolating sensitive loads from noisy high-current switching.
- A BMS converts analog cell-level power state into digital telemetry, forming the architectural bridge that lets software layers (state machines, behavior trees) make power-aware decisions.
- Charging architecture — manual, docking, wireless, or harvesting — and, at fleet scale, charging-station scheduling, are integral parts of the power system's architecture, not an afterthought to battery selection alone.

**Next Steps**

- Battery Management System (BMS) design and cell-balancing algorithms in depth
- DC-DC converter topology selection (buck, boost, buck-boost) for multi-rail systems
- Dynamic voltage and frequency scaling (DVFS) interaction with real-time control loops
- Autonomous docking and charging behavior implementation (behavior tree/FSM design)
- Fleet-level charging scheduling and resource allocation architectures
- Battery safety: thermal runaway mechanisms and mitigation design