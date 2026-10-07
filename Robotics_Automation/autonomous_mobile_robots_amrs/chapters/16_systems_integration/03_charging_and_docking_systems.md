## Charging and Docking Systems


### Overview

Autonomous Mobile Robots (AMRs) operate for extended periods without human intervention, so energy replenishment must itself be automated. A **charging and docking system** is the combination of hardware (charger, contacts or coils, alignment aids), sensing (docking perception), control software (docking behaviors, state machines), and fleet-level logic (charge scheduling, station allocation) that lets an AMR restore its battery autonomously.

Design goals:

- **Availability:** maximize the fraction of time the robot is productive (duty cycle).
- **Reliability:** docking success rate typically targeted above 99% per attempt in production; actual values depend on environment and hardware.
- **Safety:** protect people, the robot, and the battery (no exposed live contacts, controlled current, thermal protection).
- **Battery longevity:** charge profiles that respect cell chemistry limits.
- **Interoperability:** communication between robot, charger, and fleet manager.

### Energy Storage Fundamentals

#### Battery Chemistries Common in AMRs

| Chemistry | Nominal Cell Voltage | Typical Cycle Life | Charge Rate Tolerance | Notes |
| --- | --- | --- | --- | --- |
| Lead-acid (VRLA/AGM) | 2.0 V | 300-500 | Low (0.1-0.3C) | Cheap, heavy, legacy AGVs |
| Li-ion NMC | 3.6-3.7 V | 500-1500 | Moderate (0.5-1C) | High energy density |
| LiFePO4 (LFP) | 3.2 V | 2000-5000 | Moderate to high (1-3C) | Safer, flatter voltage curve, common in industrial AMRs |
| LTO | 2.3-2.4 V | 10000+ | Very high (5-10C) | Enables opportunity charging, higher cost |

Values are representative; consult manufacturer datasheets for specific cells.

#### Key Definitions

- **State of Charge (SoC):** the fraction of remaining capacity, $SoC(t) = SoC(t_0) - \frac{1}{C_n}\int_{t_0}^{t} \eta \, I(\tau)\, d\tau$, where $C_n$ is nominal capacity, $I$ is current (positive on discharge), and $\eta$ is coulombic efficiency.
- **C-rate:** current normalized to capacity. A 1C rate on a 100 Ah pack is 100 A.
- **State of Health (SoH):** ratio of present usable capacity to rated capacity.
- **Battery Management System (BMS):** the electronics that monitor cell voltage, current, and temperature, balance cells, and disconnect the pack on fault.

#### Charge Profiles

**Constant Current / Constant Voltage (CC/CV)** is the standard Li-ion algorithm:

1. **Pre-charge:** low current if cell voltage is below a threshold (deeply discharged).
2. **CC phase:** fixed current until pack voltage reaches the target (e.g., 4.2 V/cell for NMC, 3.65 V/cell for LFP).
3. **CV phase:** voltage held constant while current tapers.
4. **Termination:** charging stops when current falls below a cutoff (commonly 0.05C-0.1C).

Charging time estimate for the CC phase:

$$t_{CC} \approx \frac{(SoC_{CV} - SoC_{start}) \cdot C_n}{I_{CC}}$$

### Charging Strategies

#### Fleet-Level Charging Policies

**Full-cycle charging (batch charging):** the robot works until SoC drops to a low threshold, docks, and charges to (near) full.

- Simple to schedule; fewer dock events.
- Longer downtime per event; deeper discharge cycles stress some chemistries.

**Opportunity charging:** the robot tops up during short idle windows (e.g., while waiting for a task, at handoff stations).

- Keeps SoC in a narrow band (e.g., 30-90%), improving effective throughput.
- Requires chemistries tolerant of high C-rates and frequent partial cycles (LFP, LTO).
- Increases the number of docking events, so docking reliability matters more.

**Scheduled charging:** charge windows aligned with low-demand shifts or off-peak electricity tariffs.

**Battery swapping:** the depleted pack is exchanged manually or by an automated swap station. Downtime is minutes, but it needs spare packs, handling equipment, and inventory management.

#### Threshold Parameters

| Parameter | Typical Role | Example Value |
| --- | --- | --- |
| `soc_critical` | Immediately abort tasks and dock | 10-15% |
| `soc_low` | Seek charge when the current task ends | 25-35% |
| `soc_resume` | Minimum SoC before returning to service | 60-80% |
| `soc_max_opportunity` | Stop opportunity charge to save time | 85-90% |

Example values are illustrative starting points, and should be tuned to fleet workload and battery chemistry.

### Charging Interface Technologies

#### Contact Charging

**Metallic contact (pad/pin/brush):** spring-loaded contacts on the robot mate with fixed pads on the dock.

- **Pros:** high efficiency (>95% end-to-end), high current capability, low cost.
- **Cons:** contact wear, oxidation, arcing risk, debris sensitivity, exposed conductors on the dock (must be de-energized until engaged).

**Design considerations:**

- Contact material: gold-plated or silver alloy for low resistance; hardened materials for high-cycle wear.
- Compliance: spring travel absorbs docking misalignment (typically several mm to 1-2 cm lateral tolerance).
- Contact sequencing: ground/pilot engages first, power contacts last (make-first-break-last).
- Dock contacts stay unpowered until the robot's presence and polarity are verified (via a handshake or a pilot signal).

**Contact resistance loss:**

$$P_{loss} = I^2 R_{contact}$$

Even a few milliohms of degraded contact resistance produces notable heat at tens of amps, so contact temperature monitoring is common.

#### Wireless (Inductive) Charging

Power transfers across an air gap through magnetically coupled coils (transmitter in the floor or dock, receiver on the robot).

- **Pros:** no exposed contacts, tolerant of dust and moisture, no mechanical wear, safer in explosive or washdown environments.
- **Cons:** lower efficiency (typically 85-93%, depending on alignment and gap), higher cost, heat generation, sensitivity to misalignment and foreign metal objects.
- **Foreign Object Detection (FOD):** the transmitter monitors power-transfer anomalies to detect metal between coils and shut down.

Coupling behavior is governed by the coupling coefficient $k$:

$$k = \frac{M}{\sqrt{L_1 L_2}}$$

where $M$ is mutual inductance and $L_1, L_2$ are coil self-inductances. Misalignment reduces $k$ and therefore efficiency. Resonant compensation topologies (series-series, series-parallel, LCC) tune the circuit to the operating frequency (commonly in the 20-150 kHz range for higher-power industrial systems; exact bands depend on regional regulation and standards).

#### Conductive Floor or Rail Charging

Charging strips embedded in floors or along aisles allow continuous or very frequent charging. This is used in some high-throughput warehouse and shuttle systems. It requires facility-level infrastructure investment.

#### Comparison

| Attribute | Contact | Inductive | Battery Swap |
| --- | --- | --- | --- |
| Efficiency | Highest | Moderate | N/A |
| Alignment tolerance | Low to moderate | Moderate (coil dependent) | Depends on swap mechanism |
| Maintenance | Contact cleaning/replacement | Low | Mechanical wear |
| Cost | Low | Higher | Highest (infrastructure + spares) |
| Hazard environments | Poor | Good | Fair |
| Peak power | High | Medium to high | N/A |

### Docking Station Design

#### Physical Layout

- **Funnel or V-shaped guides:** passively correct lateral offset and heading during the final approach.
- **Back wall or end stop:** provides a mechanical reference so the robot knows it has seated.
- **Clear approach zone:** a cleared corridor in front of the dock (commonly 1.5-2x robot length) free of obstacles.
- **Markings and signatures:** reflectors, AprilTags, ArUco markers, or a distinctive geometric profile for perception.
- **Ergonomics:** mounted at robot contact height, protected against forklift or pedestrian impact.

#### Electrical Components

- AC/DC charger or DC power supply with programmable voltage and current.
- Contactor or solid-state relay isolating dock contacts until the handshake completes.
- Communication interface: CAN, digital I/O, Wi-Fi, or Modbus between charger and robot.
- Protection: overcurrent, overvoltage, ground-fault detection, and thermal cutoffs.
- Emergency stop integration for facility safety systems.

### Docking Perception and Localization

Docking requires precision beyond what the general navigation stack provides (typically centimeter-level global localization versus the millimeter-level tolerance needed at contacts).

#### Sensing Modalities

| Modality | Operating Range | Typical Accuracy | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| 2D LiDAR reflector/geometry matching | 0.3-3 m | ~1-10 mm | Lighting independent | Needs distinctive geometry |
| Camera + fiducial (AprilTag/ArUco) | 0.2-3 m | mm-cm | Cheap, 6-DoF pose | Lighting/occlusion sensitive |
| Infrared (IR) beacon | 0.1-2 m | Coarse (cm) | Simple, robust, cheap | Limited pose information |
| Ultrasonic | 0.1-2 m | cm | Very cheap | Noisy, low resolution |
| Magnetic tape or line sensor | Contact range | mm | Very robust | Requires facility modification |
| Contact/bump and current sensing | Contact | N/A | Confirms seating | Confirmation only |

Accuracy values are representative and depend on the specific sensor, calibration, and environment.

#### Multi-Stage Approach

A common pattern combines coarse and fine sensing:

1. **Global navigation** brings the robot to a **pre-dock waypoint** using the map-based localization stack.
2. **Coarse alignment** uses a long-range feature (LiDAR profile or camera fiducial) to detect the dock.
3. **Fine alignment** uses a local controller with a close-range sensor to servo to the final pose.
4. **Mechanical engagement** drives forward a fixed distance or until contact.
5. **Verification** confirms electrical connection via voltage or current sensing.

#### Pose Estimation from a Fiducial

If a camera observes a marker of known size, the marker pose in the camera frame is estimated (e.g., by solving Perspective-n-Point). The dock pose in the robot base frame follows from the transform chain:

$$T_{base}^{dock} = T_{base}^{cam} \cdot T_{cam}^{marker} \cdot T_{marker}^{dock}$$

where $T_{base}^{cam}$ is the extrinsic calibration, $T_{cam}^{marker}$ is the detected pose, and $T_{marker}^{dock}$ is the fixed known offset. Calibration errors in $T_{base}^{cam}$ directly appear as docking offset errors, so extrinsic calibration is critical.

### Docking Control

#### Approach Geometry

Let the dock frame have its $x$-axis pointing outward from the dock face. The robot pose error in the dock frame is $(e_x, e_y, e_\theta)$, where $e_y$ is lateral offset and $e_\theta$ is heading error.

A simple **pure-pursuit or proportional heading controller** for a differential drive robot during final approach:

$$\omega = -k_y \, e_y \, \text{sgn}(v) - k_\theta \, e_\theta$$



$$v = \begin{cases} v_{approach} & |e_y| < \epsilon_y \text{ and } |e_\theta| < \epsilon_\theta \\ v_{slow} & \text{otherwise} \end{cases}$$

Here $k_y$ and $k_\theta$ are gains and $\epsilon_y, \epsilon_\theta$ are alignment tolerances. Speeds are kept low (e.g., 0.05-0.15 m/s) near contact.

#### Alternative Controllers

- **Lyapunov-based pose stabilizers** (e.g., polar-coordinate controllers for unicycle models) give convergence guarantees to a target pose.
- **Model Predictive Control (MPC)** handles constraints such as kinematic limits and keep-out zones.
- **Visual servoing:** the control law operates directly on image features (image-based) or estimated pose (position-based).

#### Reverse vs Forward Docking

| Strategy | Advantage | Disadvantage |
| --- | --- | --- |
| Forward docking | Sensors face the dock during approach | Charging contacts must be at the front |
| Reverse docking | Robot faces outward, ready to depart and see traffic | Rear sensors needed, reduced visibility |

#### Docking Finite State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> NavigateToPreDock: charge_requested
    NavigateToPreDock --> DetectDock: pre_dock_reached
    NavigateToPreDock --> Recovery: nav_failed
    DetectDock --> FineAlign: dock_detected
    DetectDock --> Recovery: detect_timeout
    FineAlign --> FinalApproach: aligned_within_tolerance
    FineAlign --> Recovery: alignment_timeout
    FinalApproach --> VerifyContact: contact_or_stop_reached
    FinalApproach --> Recovery: overcurrent_or_bump_fault
    VerifyContact --> Charging: voltage_or_handshake_ok
    VerifyContact --> Recovery: verification_failed
    Charging --> Undock: charge_complete_or_task_ready
    Charging --> Recovery: charger_fault
    Undock --> Idle: clear_of_dock
    Recovery --> NavigateToPreDock: retry_count_below_max
    Recovery --> Fault: retry_exhausted
    Fault --> [*]
```

### Charge Handshake and Communication

Before energizing the dock contacts, the robot and charger exchange information to prevent unsafe conditions.

**Typical handshake sequence:**

1. Robot reaches the dock and signals presence (pilot line, digital input, or message).
2. Charger checks polarity and insulation, then closes its contactor.
3. Robot BMS requests a voltage/current setpoint based on its temperature and SoC.
4. Charger delivers power and reports actual values.
5. BMS controls the profile and issues a termination command.
6. Charger opens its contactor; the robot confirms contacts are de-energized before undocking.

#### Communication Protocols

- **CAN / CANopen:** common for BMS-to-charger closed-loop control.
- **Digital I/O handshake:** simple and robust; a limited data bandwidth.
- **Wi-Fi / MQTT / REST:** dock-to-fleet-manager status (occupied, faulted, available).
- **Standards:** relevant standards include IEC 62368 / IEC 61508 for safety aspects and vendor-specific or industry protocols; applicability depends on the jurisdiction and product class. [Unverified] for any specific certification requirement in a given deployment; confirm with a compliance authority.

### Software Architecture

#### ROS 2 Example Structure

Autonomous docking is commonly implemented as an action server that is invoked by the navigation behavior layer.

```plaintext
robot/
├── dock_manager/             # Chooses dock, tracks occupancy
├── docking_server/           # Action server: DockRobot / UndockRobot
│   ├── dock_detector         # Fiducial or LiDAR-based detection
│   └── dock_controller       # Final approach controller
├── battery_monitor/          # SoC estimation, thresholds
└── charger_interface/        # CAN/GPIO bridge to charger
```

The Nav2 stack provides an `opennav_docking` package with a `DockRobot` action and plugin interfaces for dock types and charging detection. Exact interfaces and parameter names vary by ROS 2 distribution and release, so check the documentation for the installed version.

#### Example: Battery Threshold Monitor (Python, ROS 2)

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import BatteryState
from std_msgs.msg import String


class ChargeSupervisor(Node):
    def __init__(self):
        super().__init__("charge_supervisor")
        self.declare_parameter("soc_low", 0.30)
        self.declare_parameter("soc_critical", 0.12)
        self.declare_parameter("soc_resume", 0.80)
        self.state = "WORKING"
        self.create_subscription(BatteryState, "battery_state", self.on_battery, 10)
        self.cmd_pub = self.create_publisher(String, "charge_command", 10)

    def on_battery(self, msg: BatteryState):
        soc = msg.percentage  # 0.0 - 1.0
        low = self.get_parameter("soc_low").value
        crit = self.get_parameter("soc_critical").value
        resume = self.get_parameter("soc_resume").value

        if self.state == "WORKING":
            if soc <= crit:
                self.publish("DOCK_NOW")
                self.state = "CHARGING"
            elif soc <= low:
                self.publish("DOCK_AFTER_TASK")
                self.state = "CHARGE_PENDING"
        elif self.state in ("CHARGE_PENDING", "CHARGING"):
            if msg.power_supply_status == BatteryState.POWER_SUPPLY_STATUS_CHARGING:
                self.state = "CHARGING"
            if self.state == "CHARGING" and soc >= resume:
                self.publish("UNDOCK")
                self.state = "WORKING"

    def publish(self, text: str):
        self.cmd_pub.publish(String(data=text))
        self.get_logger().info(f"charge_command: {text}")


def main():
    rclpy.init()
    rclpy.spin(ChargeSupervisor())


if __name__ == "__main__":
    main()
```

**Note:** this is a minimal illustration. Production systems add hysteresis, timeouts, task-priority arbitration, and fault handling.

#### Contact Detection

Charging detection can rely on:

- Charger-reported current or voltage above a threshold.
- BMS charging flag.
- Voltage rise at robot terminals compared to the resting battery voltage.
- A dedicated contact switch or pilot line.

Redundant confirmation reduces false positives (e.g., the robot bumps the dock but no electrical contact is made).

### Fleet-Level Dock Management

#### Station Allocation

The fleet manager assigns robots to docks to minimize wait time and travel cost. A common formulation is a cost-based assignment:

$$\min \sum_{i,j} c_{ij} \, x_{ij} \quad \text{s.t.} \quad \sum_j x_{ij} \le 1, \; \sum_i x_{ij} \le 1, \; x_{ij} \in \{0,1\}$$

where $c_{ij}$ combines travel time from robot $i$ to dock $j$, expected queue wait, and urgency (lower SoC yields higher priority). This is solved with the Hungarian algorithm or greedy heuristics for large fleets.

#### Queueing Considerations

Charging stations behave like a multi-server queue. Sizing the number of chargers $c$ relative to fleet size $N$, arrival rate $\lambda$ (dock requests per unit time), and mean service time $1/\mu$ (charge duration) requires utilization below one:

$$\rho = \frac{\lambda}{c \, \mu} < 1$$

Keeping $\rho$ well below one (a common heuristic is 0.6-0.8 [Inference]) limits queue waits and prevents fleet-wide throughput collapse.

#### Additional Fleet Concerns

- **Queue management:** a staging area near docks with ordered waiting slots.
- **Dock reservation:** locking a dock to a robot to prevent double assignment.
- **Deadlock avoidance:** ensuring robots waiting for docks do not block the approach path of robots that are leaving.
- **Failed dock handling:** a dock reporting repeated failures is marked out of service and flagged for maintenance.
- **Priority preemption:** critical-SoC robots may displace lower-urgency robots from docks.
- **Energy-aware task assignment:** task allocators estimate SoC after the task and avoid assigning jobs that would strand the robot.

### Safety and Reliability

#### Electrical Safety

- De-energized contacts until the handshake is verified.
- Insulation and creepage/clearance spacing suitable for the operating voltage.
- Ground-fault and overcurrent protection.
- Thermal monitoring of contacts and battery.
- Adherence to applicable standards for industrial batteries and charging equipment (for example, standards addressing Li-ion battery safety such as UL 1642, UL 2054, UL 2271, and IEC 62619; verify applicability for the target market).

#### Functional Safety

- Charger contactor and BMS disconnect provide independent shutoff paths.
- Watchdog timers on charge sessions detect stuck or runaway conditions.
- Personnel protection: dock areas are marked, and the robot's safety-rated sensors remain active during approach.

#### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Missed dock (misalignment) | Localization drift, calibration error | Multi-stage alignment, fiducial servoing, retry with backoff |
| No charge after apparent contact | Dirty or worn contacts | Contact current verification, retry via slight reposition, scheduled cleaning |
| Dock occupied | Fleet allocation error | Dock reservation, state synchronization |
| Overheating | High contact resistance or high current | Temperature sensing, current derating |
| Docking sensor occlusion | Debris or pallet blocking the approach | Keep-out zones, approach path monitoring, alert operator |
| Charger communication loss | Cable, EMI | Timeouts leading to safe shutdown |
| Deep discharge stranding | Poor SoC estimate or task overload | Conservative reserve thresholds, remote recovery procedures |

#### Retry Strategy

A bounded retry policy is standard: attempt, back off to the pre-dock waypoint, re-detect, retry. After $N_{max}$ failures (commonly 2-3), the robot switches to an alternate dock or requests human assistance.

### Performance Metrics

- **Docking success rate:** successful docks divided by attempts.
- **Mean docking time:** from pre-dock waypoint to confirmed charge.
- **Charger utilization:** fraction of time each dock is occupied.
- **Mean queue wait time.**
- **Robot availability:** $A = \frac{T_{operational}}{T_{operational} + T_{charging} + T_{fault}}$
- **Energy efficiency:** energy delivered to battery divided by energy drawn from the grid.
- **Battery aging trend:** capacity fade per equivalent full cycle.

### Practical Design Checklist

**Key Points**

- Match the chemistry and charge interface to the duty cycle: opportunity charging favors LFP or LTO with high-current contacts or inductive coils.
- Use passive mechanical guidance (funnel, end stop) to relax the perception and control precision required.
- Combine at least two independent confirmations of successful charging (mechanical seating plus electrical signal).
- Calibrate the dock sensor extrinsics carefully, since small offsets translate directly into docking error.
- Leave contacts de-energized until a valid handshake occurs.
- Keep dock utilization well under saturation to avoid queue growth.
- Log every dock attempt (pose error, duration, outcome) for predictive maintenance.
- Behavior varies by hardware, environment, and software version, so validate with on-site trials across lighting, floor, and load conditions.

### Worked Example: Sizing Chargers for a Fleet

**Given:**

- Fleet size $N = 20$ AMRs
- Battery capacity $C_n = 50$ Ah at 48 V nominal (about 2.4 kWh)
- Average task power draw: 400 W
- Charging power: 1.2 kW (about 0.5C effective in the CC phase)
- Operating band: 20% to 80% SoC per charge event

**Steps:**

1. Energy per charge event: $E = 0.6 \times 2.4\ \text{kWh} = 1.44\ \text{kWh}$.
2. Charge time (approximate, ignoring taper and efficiency): $t_c = \frac{1.44}{1.2} = 1.2\ \text{h}$.
3. Discharge time for that band: $t_d = \frac{1.44}{0.4} = 3.6\ \text{h}$.
4. Fraction of time each robot needs charging: $\frac{t_c}{t_c + t_d} = \frac{1.2}{4.8} = 0.25$.
5. Average robots charging at any time: $20 \times 0.25 = 5$.
6. Add margin for variability, taper, and peaks. A design target of $\rho \approx 0.7$ gives $c \approx \frac{5}{0.7} \approx 7.1$, so **8 chargers**.

**Output:** roughly 8 dock stations for 20 robots under these assumptions. Real deployments should simulate the fleet, since shift patterns, task bursts, and taper time change the outcome.

### Diagram: Docking Approach Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<title>Docking approach geometry (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="22" text-anchor="middle" font-weight="bold">Docking Approach Stages (svg_diagram)</text>

<rect x="540" y="120" width="60" height="80" fill="#dddddd" stroke="#333333" />
<text x="570" y="165" text-anchor="middle">Dock</text>

<polygon points="540,120 470,80 470,120" fill="none" stroke="#666666" />
<polygon points="540,200 470,240 470,200" fill="none" stroke="#666666" />
<text x="490" y="70" text-anchor="middle" fill="#666666">Funnel guides</text>

<path d="M 60 240 C 200 240, 260 160, 400 160 L 535 160" fill="none" stroke="#1f77b4" stroke-width="2" stroke-dasharray="6,4" />

<circle cx="60" cy="240" r="6" fill="#1f77b4" />
<text x="60" y="262" text-anchor="middle">Nav goal</text>
<circle cx="260" cy="180" r="6" fill="#ff7f0e" />
<text x="260" y="205" text-anchor="middle">Coarse detect</text>
<circle cx="400" cy="160" r="6" fill="#2ca02c" />
<text x="400" y="145" text-anchor="middle">Pre-dock / fine align</text>
<circle cx="535" cy="160" r="6" fill="#d62728" />
<text x="520" y="185" text-anchor="middle">Contact</text>

<rect x="400" y="145" width="50" height="30" rx="4" fill="#9ecae1" stroke="#1f77b4" />
<text x="425" y="164" text-anchor="middle">AMR</text>

<line x1="300" y1="290" x2="360" y2="290" stroke="#333333" marker-end="url(#arr)" />
<text x="330" y="308" text-anchor="middle">dock x-axis (outward: left)</text>
</svg>

### Testing and Validation

**Simulation:** test docking logic in Gazebo, Isaac Sim, or Webots with modeled sensor noise, friction, and localization drift. Run Monte Carlo trials over initial pose errors to estimate success probability.

**Hardware-in-the-loop and field tests:**

- Vary approach start pose across the expected error envelope.
- Test with dust, reflective floors, ambient light changes, and partial occlusions.
- Run endurance cycling (thousands of dock/undock cycles) to characterize contact wear.
- Verify thermal behavior at maximum charging current.
- Inject faults: communication loss, contactor failure, blocked approach.

**Acceptance criteria example:** at least 99% docking success across a stated pose-error envelope over a defined number of trials, with zero unsafe events. Thresholds should be defined per project.

### Conclusion

Charging and docking systems close the autonomy loop for AMRs. A robust design pairs an appropriate charge interface with layered docking perception, a well-guarded state machine with bounded retries, safe electrical handshaking, and a fleet manager that treats chargers as a shared, capacity-constrained resource. Success is measured by robot availability, docking reliability, and battery longevity, all of which depend on the specific hardware and site and must be validated empirically.

### Related Topics

- Battery Management Systems (SoC/SoH estimation, cell balancing)
- Fleet management and task allocation with energy constraints
- Fiducial-based localization and AprilTag calibration
- Nav2 `opennav_docking` plugin development
- Wireless power transfer coil design and FOD
- Predictive maintenance for contacts and batteries
- Battery swap station design
- Functional safety (ISO 3691-4, ISO 13849) for AMRs
- Simulation of charging infrastructure with discrete-event models
- Energy-aware path planning and scheduling