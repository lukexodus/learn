## Charging Topologies: Docking, Contact, Wireless and Swapping


### Introduction

A mobile robot's runtime is limited by its battery, so how energy is restored to the robot determines fleet availability, infrastructure cost, safety exposure, and how autonomous the system really is. A **charging topology** is the combination of:

1. **Alignment method:** how the robot reaches a defined position relative to the energy source (docking).
2. **Energy transfer mechanism:** how energy crosses the robot boundary (metal contact, magnetic field, or physical replacement of the energy store).
3. **Control and communication path:** how the charger, the robot, and the Battery Management System (BMS) agree on voltage, current, and permission to charge.

The **BMS** is the embedded electronics and firmware that measures, protects, and reports on a battery pack. The following terms recur throughout this reference.

- **State of Charge (SOC)** is the fraction of capacity remaining in a pack.
- **CC-CV** is constant-current, constant-voltage charging, the standard lithium-ion profile.
- **Opportunity charging** means charging briefly and often during operational pauses instead of charging deeply and rarely.

> Note: Numerical values, tolerances, efficiencies, and timings in this reference are illustrative engineering values. Real behavior varies with hardware, vendor, chemistry, firmware, environment, and applicable standards. Verify against datasheets, standards, and test data for the target system.

### Terminology

| Term | Meaning |
| --- | --- |
| Dock / charging station | Fixed infrastructure that the robot approaches to receive energy |
| Staging pose | Pre-dock waypoint from which the final approach starts |
| Off-board charger | Charger electronics located in the dock, delivering regulated DC to the robot |
| On-board charger | Charger electronics located in the robot, fed from the dock (AC or unregulated DC) |
| Contact charging | Conductive energy transfer through mating metal electrodes |
| Wireless Power Transfer (WPT) | Energy transfer across an air gap through a time-varying magnetic (or electric) field |
| Coupling coefficient $k$ | Dimensionless measure (0 to 1) of how much magnetic flux from one coil links the other |
| Quality factor $Q$ | Ratio of a coil's reactance to its resistance, $Q=\omega L/R$ |
| Battery swapping | Replacing a depleted pack with a charged one instead of charging it in the robot |
| Handshake | Exchange confirming compatibility, limits, and permission before power flows |
| Kelvin (4-wire) sensing | Separate voltage-sense conductors that carry negligible current, so contact drops do not corrupt the reading |
| Foreign Object Detection (FOD) | Detection of metal objects in a wireless field that could overheat |

### Topology Taxonomy

Docking is an alignment problem. Contact, wireless, and swapping are energy-delivery mechanisms. The two choices are largely independent: a robot can dock to a contact charger, dock to a wireless pad, or dock to a swap station.

```mermaid
flowchart TD
    A[Robot Energy Replenishment] --> B[Stationary Charging]
    A --> C[Energy Store Replacement]
    A --> D[Charging While Moving]
    B --> B1[Conductive contact]
    B --> B2[Wireless inductive or capacitive]
    B --> B3[Manual plug with operator]
    B1 --> B1a[Spring-loaded pins or plates]
    B1 --> B1b[Pantograph or underbody contacts]
    B1 --> B1c[Automatic plug inserted by arm]
    B2 --> B2a[Resonant inductive, kHz band]
    B2 --> B2b[Capacitive coupling]
    C --> C1[Automated swap station]
    C --> C2[Manual hot-swap]
    C --> C3[Robot-arm pack exchange]
    D --> D1[Conductive rails or busbars]
    D --> D2[In-floor inductive track]
    B --> E[Alignment: docking]
    C --> E
```

### Selecting a Topology: Energy Balance First

Before choosing hardware, determine how much of the time a robot must spend charging. Let the robot consume $P_{op}$ while working, consume $P_{idle}$ while docked, and receive $\eta P_c$ into the battery from a dock of power $P_c$ with end-to-end efficiency $\eta$. In steady state, with $f$ the fraction of time spent docked:

$$(1-f)\,P_{op} + f\,P_{idle} = f\,\eta\,P_c \quad\Rightarrow\quad f = \frac{P_{op}}{\eta P_c + P_{op} - P_{idle}}$$

This ignores transit time to and from the dock, which adds to the non-working fraction.

**Example**

A robot draws 300 W while working and 30 W while docked. The dock delivers 1200 W at 92 % efficiency:

- $\eta P_c = 0.92 \times 1200 = 1104$ W
- $f = 300 / (1104 + 300 - 30) = 300/1374 \approx 0.218$

The robot spends about 22 % of its time docked. Doubling dock power to 2400 W gives $f = 300/(2208+270) \approx 0.121$. Higher dock power buys availability, but it raises contact current or coil size, thermal load, and cost.

The following questions drive the choice of topology:

| Driver | Questions |
| --- | --- |
| Duty cycle | Are there natural idle periods (handoffs, queues) for opportunity charging, or is the robot busy around the clock? |
| Power level | Hundreds of watts (small AMR), kilowatts (forklift-class AGV), or tens of kilowatts (heavy vehicles)? |
| Environment | Dust, water, washdown, explosive atmosphere, outdoor weather, cold storage? |
| Positional accuracy | What docking tolerance can navigation reliably achieve? |
| Maintenance model | Can contacts be inspected and cleaned, or must the interface be sealed? |
| Fleet size and cost | Infrastructure cost per robot versus robot downtime cost |
| Safety regime | Touch-safe voltages, EMF exposure limits, fire protection |
| Battery chemistry | Tolerance to partial cycling and high charge rates |

### Charging Fundamentals That Shape the Topology

**CC-CV profile.** Lithium-ion charging holds a constant current until the cell voltage reaches its limit, then holds voltage while current tapers. Charge time in the constant-current region is approximately:

$$t_{CC} = \frac{\Delta SOC \cdot C_n}{I_{chg}}$$

with $C_n$ the capacity in ampere-hours and $I_{chg}$ in amperes. The taper region adds time, and is proportionally larger when charging to high SOC.

**Example**

A 10 Ah pack charges from 30 % to 80 % SOC at 10 A (1C):

- $t_{CC} = 0.50 \times 10 / 10 = 0.5$ h, about 30 minutes
- Pack-side power at a 29.4 V charge limit is about $29.4 \times 10 = 294$ W

Stopping at about 80 % avoids most of the slow taper, which is why opportunity charging strategies commonly cycle within a partial SOC window.

**Charger location.**

| Architecture | Description | Consequence for the topology |
| --- | --- | --- |
| Off-board charger | Regulated charger in the dock, current and voltage commanded by the BMS | Light robot, simple contacts carrying DC, but charger must be trusted and communicate with the BMS |
| On-board charger | Charger in the robot, dock supplies AC or a fixed DC bus | Robot heavier and costlier, more tolerant of dock variation, common for wireless secondary stages |
| Hybrid | Dock supplies coarse DC, robot DC-DC stage regulates current | Flexible, adds robot-side power electronics |

The BMS always retains authority over the battery's charge path, typically through a charge switch or contactor, regardless of where the charger sits.

### Docking

**Docking** is the sequence of perception, navigation, and control that brings the robot from its working area to a repeatable, verified pose at the energy interface.

#### Alignment Sensing Options

| Method | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Fiducial markers (AprilTag, ArUco) | Camera estimates dock pose from a printed tag | Low cost, 6-DoF pose, easy to deploy | Lighting sensitivity, occlusion, camera calibration |
| LiDAR reflectors or V-shaped geometry | 2D LiDAR matches a known reflective or geometric feature | Robust to lighting, uses existing sensor | Needs line of sight, feature must be distinguishable from clutter |
| Infrared beacon pairs | Receiver detects left/right/center IR signals | Simple, very low compute | Short range, reflections cause errors |
| Magnetic guidance | Magnetic tape or magnets in the floor, or passive magnetic funnel | Precise final alignment, works in dust | Floor modification |
| Mechanical funnel and rails | Passive geometry corrects residual misalignment | Tolerates sensing error, no compute | Increases dock size, wear |
| Ultrasonic or ToF ranging | Distance to dock face | Cheap for last few centimeters | Coarse lateral accuracy |
| Contact verification | Charge-detect voltage, current flow, or limit switch | Confirms success directly | Only informative after contact |

Practical systems combine a coarse method (navigation map and staging pose), a medium-range sensor (LiDAR or camera), and a final passive or contact-based verification.

#### Illustrative Alignment Tolerances

| Topology | Typical lateral tolerance the interface can absorb | Main limiter |
| --- | --- | --- |
| Fixed contact pins or plates | Several millimeters to about 1–2 cm, more with passive funnels | Contact geometry, spring travel |
| Sliding or rail contacts | Larger along the rail axis | Rail length, wear |
| Wireless pads (small AMR) | Roughly 1–5 cm before efficiency falls sharply | Coil size relative to gap |
| Wireless pads (large coils) | Several centimeters to tens of centimeters | Coil size, compensation design |
| Swap station | Millimeters to centimeters, corrected by guide pins | Connector blind-mate capture range |

These ranges vary widely by design and are not specifications.

#### Docking State Machine

```mermaid
stateDiagram-v2
    [*] --> Working
    Working --> NavigateToStaging: Charge requested
    NavigateToStaging --> FineApproach: Staging pose reached
    NavigateToStaging --> Recovery: Navigation failure
    FineApproach --> Engage: Dock pose detected and within tolerance
    FineApproach --> Recovery: Detection lost or timeout
    Engage --> VerifyContact: Contact or coupling established
    Engage --> Recovery: Stall, overshoot, or timeout
    VerifyContact --> Charging: Charge-detect and handshake OK
    VerifyContact --> Recovery: No current flow or handshake fail
    Charging --> Undock: SOC target reached or mission request
    Charging --> Recovery: Charge fault
    Undock --> Working: Clear of dock
    Recovery --> NavigateToStaging: Retry count not exceeded
    Recovery --> FaultLatched: Retries exhausted
    FaultLatched --> [*]: Operator or fleet manager intervention
```

Design rules:

- **Timeouts on every state.** A docking attempt that never ends blocks a dock and strands a robot.
- **Retry with a back-off maneuver.** Reverse to the staging pose and retry a bounded number of times.
- **Dock occupancy signaling.** The fleet manager should know whether a dock is occupied, faulted, or free.
- **Undock verification.** Confirm the robot has cleared the dock before releasing it, and confirm charge output has stopped before mechanical separation.

#### ROS 2 Nav2 Docking Configuration

The Nav2 navigation stack includes a docking server that exposes actions to dock at and undock from a named dock, using a plugin that can use detected dock pose and battery status to decide when docking has succeeded. Package, class, and parameter names vary between Nav2 releases, so the following is a representative configuration to verify against the installed distribution's documentation.

**Example**

```yaml
docking_server:
  ros__parameters:
    controller_frequency: 50.0
    initial_perception_timeout: 5.0
    wait_charge_timeout: 5.0
    dock_approach_timeout: 30.0
    undock_linear_tolerance: 0.05
    undock_angular_tolerance: 0.05
    max_retries: 3
    base_frame: base_link
    fixed_frame: odom
    dock_prestaging_tolerance: 0.5

    dock_plugins: ['simple_charging_dock']
    simple_charging_dock:
      plugin: 'opennav_docking::SimpleChargingDock'
      docking_threshold: 0.05
      staging_x_offset: -0.7
      use_external_detection_pose: true
      use_battery_status: true
      external_detection_timeout: 1.0
      filter_coef: 0.1

    docks: ['home_dock']
    home_dock:
      type: 'simple_charging_dock'
      frame: map
      pose: [0.0, 0.0, 0.0]
```

The `use_battery_status` option lets the plugin treat a rise in battery current (from the robot's `sensor_msgs/msg/BatteryState`) as confirmation that charging started, which is an example of contact verification by measurement rather than by position alone.

### Contact Charging

**Contact charging** transfers energy through mating conductive electrodes. It is the most efficient and lowest-cost topology at low to moderate power, and its main costs are wear, contamination sensitivity, and electrical safety around exposed conductors.

#### Interface Variants

| Variant | Description | Typical use |
| --- | --- | --- |
| Spring-loaded pins (pogo pins) | Sprung pins on the robot press onto pads on the dock, or the reverse | Small AMRs, service robots, lawn robots |
| Flat plates or bars with wiper contacts | Large contact area, tolerant of lateral offset | AMRs with front or bottom contact bars |
| Sliding rail contacts | Robot shoes slide along energized rails | Linear docking, charging while queued |
| Pantograph (overhead or underbody) | Arm or shoe raises or lowers to contact the dock | Larger vehicles, automated guided vehicles, buses |
| Automatic plug insertion | A robot arm or dock-mounted actuator inserts a connector into a receptacle | High power, standardized connectors |

#### Contact Electrical Design

Each mated contact has a finite resistance. Current through it dissipates power and drops voltage:

$$P_c = I^2 R_c, \qquad \Delta V = I R_c$$

**Example**

A 30 A charge passes through a dock-to-robot path with total contact resistance of 10 mΩ:

- $P_c = 30^2 \times 0.010 = 9$ W
- $\Delta V = 30 \times 0.010 = 0.30$ V

If oxidation or wear raises resistance to 50 mΩ, dissipation becomes 45 W at the contact and the drop becomes 1.5 V. That is enough to localize heating, degrade charge accuracy (when voltage is sensed at the charger), and cause nuisance faults.

Design considerations:

- **Contact material and plating.** Gold plating over a hard underlayer is common for low currents, because it resists oxidation. Harder alloys, silver-based, or copper-tungsten surfaces are used at higher currents or where arcing is possible. Pick for corrosion resistance, hardness, and arc erosion.
- **Normal force.** Adequate spring force lowers and stabilizes contact resistance, but increases wear and insertion force. Force must be retained over the life of the spring.
- **Wipe.** A sliding engagement scrapes films from the surface, which improves repeatability.
- **Current per contact.** Small pogo pins commonly carry only a few amperes each. Parallel pins share current unevenly because resistances differ, so budget for unequal sharing or use a single larger contact [Unverified, vendor-dependent].
- **Lifetime.** Mating-cycle ratings depend on plating, force, and contamination, and should be taken from the vendor and validated under site conditions. A robot docking 10 times per day accumulates about 3650 cycles per year.
- **Contamination.** Dust, oil, moisture, and corrosion raise resistance. Design choices include sealed dock compartments, contact covers that open on engagement, and periodic cleaning routines.
- **Polarity.** Use keyed geometry and electrical reverse-polarity protection, since a reversed connection can damage the charger or battery.

#### Connection Sequencing

Making or breaking a connection while current flows causes arcing, which erodes contacts and is a fire and shock hazard. Standard mitigations:

1. **Dock contacts de-energized until handshake.** The charger output stays off until the robot is detected and a valid request arrives.
2. **Staggered mating.** Sense or pilot contacts make last (or break first), so the system knows the power contacts are fully engaged (or about to separate).
3. **Soft-start.** The charger ramps its output current after contact, instead of stepping it.
4. **Orderly shutdown before undock.** The charger reduces current to zero and the BMS opens its charge path before the robot retracts.
5. **Precharge or inrush limiting** if the robot has large input capacitance on the charge port.

#### Kelvin Sensing and Charge Accuracy

CC-CV charging needs an accurate battery voltage. If the charger regulates voltage at its own terminals, the contact drop $I R_c$ adds to the battery's apparent voltage and can terminate charging early. Solutions include:

- Separate low-current sense conductors (Kelvin connections) that reach the battery side, so the charger regulates the true pack voltage
- BMS-commanded voltage and current set-points over a digital link, with the BMS measuring the pack itself
- Conservative voltage limits and compensation tables, which are less precise

#### Touch Safety

Exposed dock contacts must not present a shock hazard when unmated. Common practices:

- Keep dock contacts de-energized until a valid robot is detected and engaged.
- Use extra-low voltage (commonly taken as below 60 V DC in safety standards, but confirm the applicable limit and conditions) where people may touch the contacts.
- Shroud contacts or recess them so fingers and tools cannot bridge them.
- Detect short circuits and ground faults at the dock and trip quickly.
- Use an emergency stop or disconnect for the charging circuit.

Conductive charging of road vehicles is covered by standards such as IEC 61851 and, for pantograph systems, related vehicle charging standards. Industrial mobile robots fall under machinery, robot, and driverless-vehicle standards that vary by region.

### Charger-BMS Handshake

The handshake prevents charging an incompatible, faulty, or already full battery, and ensures that both ends agree on limits before power flows.

```mermaid
sequenceDiagram
    participant R as Robot Controller
    participant B as BMS
    participant C as Dock Charger
    R->>C: Fine approach to dock pose
    Note over C: Output disabled, contacts de-energized
    B->>B: Detect dock presence via pilot pin or sense voltage
    B->>C: Charge request with max voltage and max current
    C->>C: Validate request against charger limits
    C->>B: Ready, offered voltage and current
    B->>B: Check cell voltages, temperature, faults
    B->>B: Close charge path
    C->>C: Ramp output current
    loop While charging
        B->>C: Updated current and voltage limits
        C->>B: Output status and measured V and I
    end
    B->>C: Charge complete or terminate request
    C->>C: Ramp output to zero
    B->>B: Open charge path
    R->>R: Undock
```

An illustrative message set (application-defined, not a standard):

| Message | Direction | Period | Content |
| --- | --- | --- | --- |
| Charge request | BMS to charger | 100 ms | Requested voltage, requested current, charge enable, SOC |
| Charger status | Charger to BMS | 100 ms | Output voltage, output current, charger state, charger fault flags |
| BMS limits | BMS to charger | 100–500 ms | Max charge voltage, max charge current (temperature and SOC derated) |
| Termination | BMS to charger | On event | Reason code: complete, fault, over-temperature, user stop |

Safety-relevant behaviors:

- **Watchdog timeout.** If the charger stops receiving valid requests for a defined time, it shuts its output off. If the BMS stops receiving charger status, it opens the charge path.
- **Independent limits.** The charger enforces its own maximum voltage and current regardless of what the BMS requests.
- **Low-cost alternatives.** Very simple systems use a pilot signal (resistor value or PWM duty cycle) to convey the allowed current instead of a digital bus. This is similar in concept to pilot signaling used in road-vehicle charging.

### Wireless Charging

**Wireless Power Transfer (WPT)** in robotics is nearly always **resonant inductive** coupling: an alternating current in a transmitter coil creates a magnetic field that induces voltage in a receiver coil across an air gap, and tuning capacitors resonate each side to improve power transfer.

#### Physics

Two coils with self-inductances $L_1$, $L_2$ and mutual inductance $M$ are characterized by the coupling coefficient:

$$k = \frac{M}{\sqrt{L_1 L_2}}$$

The receiver's presence appears to the transmitter as a **reflected impedance**:

$$Z_r = \frac{\omega^2 M^2}{Z_2}$$

where $Z_2$ is the total impedance of the secondary loop. At secondary resonance $Z_2$ is purely resistive, equal to the secondary coil resistance plus the load resistance referred to the AC side.

The theoretical maximum link efficiency, for an optimally loaded resonant pair with coil quality factors $Q_1$ and $Q_2$ (coil losses only, no converter losses), is:

$$\eta_{max} = \frac{k^2 Q_1 Q_2}{\left(1 + \sqrt{1 + k^2 Q_1 Q_2}\right)^2}$$

The product $k^2 Q_1 Q_2$ is the **figure of merit** of the link. Efficiency rises steeply with it and saturates at high values.

| $k$ | $k^2 Q_1 Q_2$ (with $Q_1=Q_2=100$) | $\eta_{max}$ |
| --- | --- | --- |
| 0.05 | 25 | about 67 % |
| 0.10 | 100 | about 82 % |
| 0.20 | 400 | about 90 % |
| 0.30 | 900 | about 94 % |
| 0.50 | 2500 | about 96 % |

Coupling falls with air gap, lateral offset, and angular tilt. A robot that parks 2 cm off center may see $k$ drop enough to reduce efficiency by several points, and the compensation network and converter control must tolerate the change.

#### Compensation Topologies

Series and parallel capacitors on each side cancel coil reactance at the operating frequency. The first letter names the primary connection and the second the secondary.

| Topology | Resonance condition | Behavior | Notes |
| --- | --- | --- | --- |
| Series-Series (SS) | $\omega_0 = 1/\sqrt{L_1 C_1} = 1/\sqrt{L_2 C_2}$ | Secondary current is load-independent when the primary is driven by a voltage source: $\lvert I_2 \rvert = V_1/(\omega_0 M)$ | Primary capacitor independent of $k$ and load. Output behaves like a current source, suited to battery CC charging |
| Series-Parallel (SP) | Secondary parallel capacitor tuned to $L_2$ | Output voltage tends toward load-independent | Suited to constant-voltage output, more load and coupling sensitivity |
| LCC-LCC | Adds series inductor and parallel capacitor on each side | Constant coil currents, better tolerance to coupling and load variation | More components and higher cost, widely studied for EV charging |
| Parallel variants | Parallel capacitor on primary | Useful with current-source inverters | Less common in robot chargers |

**Example**

An SS design at 85 kHz with $L_1 = L_2 = 40\ \mu\text{H}$, $k=0.20$, inverter fundamental voltage $V_1 = 48$ V RMS, and a 7-cell lithium-ion battery at 29.4 V. The rectifier feeds the battery through a capacitive filter, so the AC-side equivalent load is $R_{ac} = (8/\pi^2) R_{dc}$ and the DC current is $I_{dc} = (2\sqrt{2}/\pi)\, I_2$.

```python
import math

f_hz, L1, L2, k = 85e3, 40e-6, 40e-6, 0.20
V1_rms, V_bat, Q = 48.0, 29.4, 100.0

w = 2 * math.pi * f_hz
M = k * math.sqrt(L1 * L2)
C1, C2 = 1 / (w**2 * L1), 1 / (w**2 * L2)

I2 = V1_rms / (w * M)                  # SS at resonance, load-independent
I_dc = 2 * math.sqrt(2) / math.pi * I2  # rectifier output current
P_out = V_bat * I_dc
R_ac = P_out / I2**2                   # equivalent AC load
V2 = I2 * R_ac
I1 = V2 / (w * M)                      # primary current (SS at resonance)

R1, R2 = w * L1 / Q, w * L2 / Q         # coil resistances from Q = wL/R
eta_coil = P_out / (P_out + I1**2 * R1 + I2**2 * R2)

print(f"C1 = C2 = {C1*1e9:.2f} nF")
print(f"M = {M*1e6:.2f} uH, wM = {w*M:.3f} ohm")
print(f"I2 = {I2:.2f} A, I_dc = {I_dc:.2f} A, P_out = {P_out:.1f} W")
print(f"R_ac = {R_ac:.3f} ohm, V2 = {V2:.2f} V, I1 = {I1:.3f} A")
print(f"Coil-pair efficiency ~ {eta_coil*100:.1f} %")

def eta_max(kk, q1, q2):
    x = kk * kk * q1 * q2
    return x / (1 + math.sqrt(1 + x)) ** 2

for kk in (0.05, 0.10, 0.20, 0.30, 0.50):
    print(f"k = {kk:.2f}  eta_max = {eta_max(kk, Q, Q)*100:.1f} %")
```

**Output**

```plaintext
C1 = C2 = 87.65 nF
M = 8.00 uH, wM = 4.273 ohm
I2 = 11.23 A, I_dc = 10.11 A, P_out = 297.4 W
R_ac = 2.356 ohm, V2 = 26.47 V, I1 = 6.195 A
Coil-pair efficiency ~ 89.4 %
k = 0.05  eta_max = 67.2 %
k = 0.10  eta_max = 81.9 %
k = 0.20  eta_max = 90.5 %
k = 0.30  eta_max = 93.6 %
k = 0.50  eta_max = 96.1 %
```

Values are approximate. The coil-loss estimate is first-order and neglects how coil resistance perturbs the currents. The calculation also shows the design sensitivity: $I_2 \propto 1/M$, so if misalignment halves $M$, the open-loop secondary current doubles. This is why real WPT chargers control the inverter or a secondary-side stage instead of running open-loop.

#### Wireless Power Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 340" width="960" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Wireless Power Transfer Chain (svg_diagram)</title>
<rect x="0" y="0" width="960" height="340" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Wireless Power Transfer Chain (svg_diagram)</text>
<rect x="10" y="44" width="400" height="22" rx="4" fill="#eef3fb" stroke="#33507a" />
<text x="210" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Dock (primary side)</text>
<rect x="540" y="44" width="410" height="22" rx="4" fill="#e9f6ee" stroke="#2f6b45" />
<text x="745" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Robot (secondary side)</text>
<rect x="10" y="110" width="115" height="70" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="67" y="138" text-anchor="middle" fill="#111111">Supply</text>
<text x="67" y="156" text-anchor="middle" font-size="11" fill="#333333">PFC rectifier</text>
<text x="67" y="172" text-anchor="middle" font-size="10" fill="#555555">DC bus</text>
<rect x="145" y="110" width="115" height="70" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="202" y="138" text-anchor="middle" fill="#111111">HF Inverter</text>
<text x="202" y="156" text-anchor="middle" font-size="11" fill="#333333">full bridge</text>
<text x="202" y="172" text-anchor="middle" font-size="10" fill="#555555">about 85 kHz</text>
<rect x="280" y="110" width="130" height="70" rx="6" fill="#fff6e5" stroke="#9a6a00" stroke-width="1.5" />
<text x="345" y="138" text-anchor="middle" fill="#111111">Tx Compensation</text>
<text x="345" y="156" text-anchor="middle" fill="#111111">+ Tx Coil L1</text>
<text x="345" y="172" text-anchor="middle" font-size="10" fill="#555555">ferrite and shield</text>
<rect x="540" y="110" width="130" height="70" rx="6" fill="#fff6e5" stroke="#9a6a00" stroke-width="1.5" />
<text x="605" y="138" text-anchor="middle" fill="#111111">Rx Coil L2</text>
<text x="605" y="156" text-anchor="middle" fill="#111111">+ Compensation</text>
<text x="605" y="172" text-anchor="middle" font-size="10" fill="#555555">ferrite and shield</text>
<rect x="690" y="110" width="115" height="70" rx="6" fill="#e9f6ee" stroke="#2f6b45" stroke-width="1.5" />
<text x="747" y="138" text-anchor="middle" fill="#111111">Rectifier</text>
<text x="747" y="156" text-anchor="middle" font-size="11" fill="#333333">+ filter</text>
<text x="747" y="172" text-anchor="middle" font-size="10" fill="#555555">AC to DC</text>
<rect x="825" y="110" width="125" height="70" rx="6" fill="#fdecec" stroke="#8a1c1c" stroke-width="1.5" />
<text x="887" y="138" text-anchor="middle" fill="#111111">DC-DC + BMS</text>
<text x="887" y="156" text-anchor="middle" fill="#111111">+ Battery</text>
<text x="887" y="172" text-anchor="middle" font-size="10" fill="#555555">CC-CV control</text>
<line x1="125" y1="145" x2="145" y2="145" stroke="#33507a" stroke-width="1.5" marker-end="url(#arrw)" />
<line x1="260" y1="145" x2="280" y2="145" stroke="#33507a" stroke-width="1.5" marker-end="url(#arrw)" />
<line x1="410" y1="145" x2="540" y2="145" stroke="#9a6a00" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrw)" />
<text x="475" y="132" text-anchor="middle" font-size="11" fill="#9a6a00">magnetic field</text>
<text x="475" y="166" text-anchor="middle" font-size="10" fill="#555555">air gap, M and k</text>
<line x1="670" y1="145" x2="690" y2="145" stroke="#33507a" stroke-width="1.5" marker-end="url(#arrw)" />
<line x1="805" y1="145" x2="825" y2="145" stroke="#33507a" stroke-width="1.5" marker-end="url(#arrw)" />
<text x="67" y="210" text-anchor="middle" font-size="10" fill="#444444">about 96 %</text>
<text x="202" y="210" text-anchor="middle" font-size="10" fill="#444444">about 97 %</text>
<text x="475" y="210" text-anchor="middle" font-size="10" fill="#444444">coil pair about 94 %</text>
<text x="747" y="210" text-anchor="middle" font-size="10" fill="#444444">about 98 %</text>
<text x="887" y="210" text-anchor="middle" font-size="10" fill="#444444">about 98 %</text>
<path d="M887,180 L887,270 L202,270 L202,180" fill="none" stroke="#5b3a8a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrw)" />
<text x="545" y="262" text-anchor="middle" font-size="11" fill="#5b3a8a">Out-of-band link (BLE, Wi-Fi, or CAN): V and I request, alignment, FOD status</text>
<text x="480" y="300" text-anchor="middle" font-size="11" fill="#333333">Illustrative stage efficiencies multiply to about 84 % end to end</text>
<text x="480" y="318" text-anchor="middle" font-size="10" fill="#555555">Real values depend on power level, alignment, frequency, and component quality</text>
</svg>

End-to-end efficiency is the product of the stage efficiencies:

$$\eta_{sys} = \eta_{PFC}\,\eta_{inv}\,\eta_{coil}\,\eta_{rect}\,\eta_{DC\text{-}DC}$$

**Example**

With $0.96 \times 0.97 \times 0.94 \times 0.98 \times 0.98 \approx 0.84$, about 84 % of mains energy reaches the battery. The 16 % loss appears as heat, mostly in the dock and in the robot's receiver, which must be dissipated. Published system efficiencies for wireless chargers vary with power level and alignment, and are commonly lower than well-maintained contact systems [Unverified].

#### Control and Regulation

The charger must deliver a current or voltage profile that the battery accepts, while coupling and load vary. Common regulation strategies:

| Strategy | Mechanism | Trade-off |
| --- | --- | --- |
| Primary-side control | Adjust inverter voltage, frequency, or phase shift using feedback from the secondary over the communication link | No secondary converter, depends on link latency |
| Secondary-side control | DC-DC converter on the robot regulates battery current | Robust to coupling changes, adds robot weight and loss |
| Dual-side control | Both sides regulate, often to maximize efficiency | Best performance, most complex |
| Frequency tracking | Adjust operating frequency to maintain resonance (or soft switching) as parameters drift | Must stay within allowed frequency band |

Inverters are typically operated to achieve **zero-voltage switching (ZVS)**, which reduces switching loss and electromagnetic interference by turning transistors on when the voltage across them is near zero. This usually requires the load seen by the inverter to be slightly inductive.

#### Communication

| Method | Description | Notes |
| --- | --- | --- |
| Out-of-band radio (BLE, Wi-Fi, Zigbee) | Separate radio carries control messages | Flexible, must handle interference, and must authenticate the pairing |
| In-band (load modulation or frequency shift) | Information encoded on the power link itself | No extra radio, limited bandwidth, used in low-power consumer chargers |
| Wired (CAN through dock contacts) | Small contacts for data | Needs contacts, reintroducing wear |

If communication is lost, the transmitter should stop or reduce to a safe level, because the transmitter then has no information about what the receiver or battery is doing.

#### Safety and Electromagnetic Exposure

- **Foreign object detection (FOD).** Metal objects (coins, tools, fasteners) in the field can heat rapidly. Detection methods include monitoring power balance (transmitted versus received), quality-factor changes, temperature sensors, and auxiliary sensing coils.
- **Living object protection (LOP).** Detect animals or people entering the charging region and reduce or stop power. This is common for systems operating in open spaces.
- **Electromagnetic field limits.** Exposure guidelines such as those from ICNIRP specify reference levels that depend on frequency and on the guideline edition. For instance, the 2010 ICNIRP general-public reference level for magnetic flux density in this frequency range is 27 µT. Verify the level that applies in the jurisdiction and to the intended application.
- **Shielding.** Ferrite backing concentrates flux toward the coupled coil, and conductive shields (aluminum or copper) limit stray field. Shields add eddy-current loss if placed too close, which is accounted for in the coil design.
- **Thermal limits.** Both coil assemblies must tolerate waste heat, and the robot's receiver sits near the battery, so its heat must not raise cell temperature.
- **Pacemakers and implants.** Some facilities set extra restrictions near wireless chargers. Consult site policy.

#### Standards and Regulatory Context

| Standard or body | Scope |
| --- | --- |
| SAE J2954 | Wireless charging of light-duty plug-in electric vehicles, including alignment and communication; operates in the 85 kHz band |
| IEC 61980 series | Wireless power transfer systems for electric road vehicles |
| Wireless Power Consortium (Qi) | Low-power consumer wireless charging, roughly 100–200 kHz |
| AirFuel Alliance | Resonant wireless charging at higher frequencies |
| ICNIRP guidelines | Human exposure limits to electromagnetic fields |
| National spectrum regulations | Permitted frequency bands and emission limits |

Industrial robot wireless chargers often use a frequency and coil design adapted from these standards, but conformance to a road-vehicle standard does not automatically imply conformance for a different application.

#### When Wireless Is Attractive

- Sealed, washable, or explosive environments where exposed contacts are unacceptable
- Very high docking cycle counts, where contact wear would dominate maintenance
- Applications needing tolerance to moderate misalignment
- Charging during brief stops, with infrastructure buried under floors or conveyors

Its drawbacks are lower efficiency than a good contact, higher cost, heavier robot-side hardware, EMF and FOD requirements, and sensitivity to alignment.

### Battery Swapping

**Battery swapping** replaces the robot's depleted pack with a charged one, so the robot's downtime is decoupled from the pack's charge time. The depleted pack charges offline on its own schedule, which permits slower, gentler charging.

#### Swap Architectures

| Architecture | Mechanism | Typical use |
| --- | --- | --- |
| Manual swap | Operator removes and inserts a pack by hand, often using handles or a cart | Small fleets, light packs (a few kilograms) |
| Semi-automatic | Robot docks at a fixture that unlocks and supports the pack, operator assists | Medium packs, flexible sites |
| Fully automatic, side-loading | Pack slides out sideways onto a rack, a fresh pack slides in | Forklift-class AGVs, heavy packs |
| Fully automatic, underbody | Lift mechanism lowers the pack from below and raises a new one | Vehicle-style designs |
| Robot-arm exchange | An arm removes and installs packs, sometimes on an unmodified robot chassis | Drones and small mobile robots |

#### Pack and Interface Design

- **Mechanical capture.** Guide pins, tapered lead-ins, and compliant mounts correct residual misalignment. Positive latches with a position sensor confirm that the pack is locked before power is enabled.
- **Blind-mate connectors.** Power and signal connectors that engage without visual alignment, rated for the expected mating cycles. Staggered pins ensure ground and pilot signals mate first and break last.
- **Hot-swap strategy.** Opening the main power path when a pack is removed would reset the robot's computer and lose its localization. Solutions include a small **bridge battery** or supercapacitor that keeps the control computer alive during the swap, and splitting the power bus into a always-on logic rail and a switched drive rail.
- **Pack identity.** An electronic identity (memory chip or digital ID) stored in the pack lets the robot and fleet software recognize the pack, load its calibration and State of Health, enforce compatibility, and track its cycle history.
- **Inrush control.** The new pack connects into large capacitances in the drive system. Use precharge or soft-start on the robot side, as with any battery connection to capacitive loads.
- **Weight and ergonomics.** Packs above a few kilograms make manual swapping a handling hazard, so larger packs require lifting aids or automation.
- **Thermal state.** Packs fresh off a charger or returning from a hot duty cycle may need time to reach a temperature at which they can safely discharge or charge.

#### Automated Swap Sequence

```mermaid
flowchart TD
    A[Robot reaches swap station staging pose] --> B[Fine alignment with guide features]
    B --> C{Aligned within capture range?}
    C -- No --> R[Retry or recover]
    C -- Yes --> D[Bridge power engaged, drive rail disabled]
    D --> E[BMS opens contactors, current confirmed zero]
    E --> F[Latches release, pack extracted to empty slot]
    F --> G[Fresh pack inserted from charged slot]
    G --> H[Latches engage, lock sensor confirmed]
    H --> I[Pack ID read and validated]
    I --> J{Pack healthy and compatible?}
    J -- No --> K[Reject pack, request alternate]
    J -- Yes --> L[BMS closes contactors with precharge]
    L --> M[Robot resumes mission]
    F --> N[Depleted pack placed on charger slot]
```

Safety requirements specific to swapping:

- Never mate or unmate a connector under load. Use interlocks so the BMS opens its contactors and confirms zero current before the mechanical release is permitted.
- Guard or light-curtain the swap area against human entry during automated motion, and follow the applicable machinery safety standards.
- Verify latch engagement with a sensor, not just a motor command, because a pack that is not locked is a projectile hazard.
- Use charger slot supervision (temperature, smoke, gas for some chemistries) because many packs charge unattended in a rack.

#### Fleet Sizing Mathematics

A robot runs for $T_r$ hours per pack, then spends $T_s$ hours swapping. Packs spend $T_c$ hours on a charger. Define availability as the fraction of time a robot is usefully working:

$$A_{swap} = \frac{T_r}{T_r + T_s}, \qquad A_{plug} = \frac{T_r}{T_r + T_c}$$

For a fleet of $F$ robots, the pack arrival rate at the swap station is $\lambda = F/(T_r+T_s)$. By Little's law (mean number in system equals arrival rate times mean time in system), the mean number of packs on charge is $\lambda\, T_c$. Charger slots must exceed this mean by a margin to absorb variability, and the total pack population is approximately the fleet size plus the slot count.

**Example**

20 robots must be working at any time. Each runs 6 h per pack, a swap takes 3 minutes (0.05 h), and a pack needs 2 h to charge. A 25 % margin is applied to charger occupancy.

```python
import math

def plug_in_fleet(n_working, t_run, t_charge, margin=1.25):
    avail = t_run / (t_run + t_charge)
    robots = math.ceil(n_working / avail)
    occupancy = robots * t_charge / (t_run + t_charge)   # robots on dock on average
    return avail, robots, math.ceil(occupancy * margin)

def swap_fleet(n_working, t_run, t_swap, t_charge, margin=1.25):
    avail = t_run / (t_run + t_swap)
    robots = math.ceil(n_working / avail)
    arrival = robots / (t_run + t_swap)       # pack arrivals per hour
    occupancy = arrival * t_charge            # mean packs on charge (Little's law)
    slots = math.ceil(occupancy * margin)
    return avail, robots, slots, robots + slots

a, r, d = plug_in_fleet(20, 6.0, 2.0)
print(f"Plug-in: availability {a:.3f}, robots {r}, docks {d}")
a, r, s, p = swap_fleet(20, 6.0, 0.05, 2.0)
print(f"Swap:    availability {a:.3f}, robots {r}, slots {s}, packs {p}")
```

**Output**

```plaintext
Plug-in: availability 0.750, robots 27, docks 9
Swap:    availability 0.992, robots 21, slots 9, packs 30
```

Swapping needs six fewer robots but requires 30 packs, charger slots, and a swap station. Which is cheaper depends on robot cost, pack cost, and station cost. The model assumes uniform arrivals and deterministic times, so real sizing should use a queueing model or discrete-event simulation to account for bunching, breakdowns, and shift patterns.

#### Advantages and Drawbacks

| Advantages | Drawbacks |
| --- | --- |
| Near-continuous robot availability | Multiple packs per robot raise capital cost |
| Slow, gentle charging extends pack life | Requires standardized pack, connector, and station |
| Charging heat and fire risk concentrated in a managed area | Mechanical complexity and wear in the swap mechanism |
| Aging packs can be retired and rotated individually | Pack logistics and tracking needed |
| Decouples charging power from the robot | Bridge power and hot-swap design add engineering effort |

### Hybrid and Other Variants

- **Charging rails or busbars.** Robots in a fixed lane pick up power continuously or at stops through sliding contacts. This suits shuttle systems with fixed routes.
- **In-floor inductive tracks.** Coils under the floor charge robots dynamically or at stops. This gives very high availability at high infrastructure cost.
- **Mobile charging robots.** A charging robot drives to a stranded or low-SOC robot and connects to it, which reduces the number of fixed docks.
- **Automatic plug connectors.** A manipulator inserts a standard connector, which reuses standardized vehicle connectors at the cost of a precise insertion mechanism.
- **Capacitive power transfer.** Metal plates on each side form a capacitor that couples energy electrically. It is under research and niche use, with lower power density than inductive systems [Unverified] for typical robot power levels.
- **Mixed strategies.** Fleets may combine opportunity docks during the day with overnight swapping or deep charging, or use swapping for heavy-duty units and docking for light ones.

### Topology Comparison

| Attribute | Contact Dock | Wireless Dock | Battery Swap |
| --- | --- | --- | --- |
| Typical power range | Tens of watts to several kilowatts | Tens of watts to several kilowatts (higher possible) | Not limited by robot-side charging power |
| End-to-end efficiency | High (often above 90 %) | Lower (often 80–92 %) [Unverified] | Charger efficiency only, off-robot |
| Alignment tolerance | Low to moderate | Moderate | Low, corrected by guides |
| Robot downtime per energy cycle | Charge time (minutes to hours) | Charge time | Swap time (minutes or less) |
| Robot-side hardware | Contacts, protection | Receiver coil, rectifier, converter | Latch, connector, bridge power |
| Infrastructure cost | Low | Medium to high | High |
| Wear and maintenance | Contact wear, cleaning | Low mechanical wear, occasional calibration | Mechanism wear, connector wear |
| Environmental robustness | Sensitive to dirt, moisture, corrosion | Sealed, tolerant | Mechanism exposed, packs sealed |
| Safety focus | Touch safety, arcing | EMF, FOD, LOP | Mechanical hazards, pack handling, fire in racks |
| Best fit | Cost-sensitive AMRs with idle time | Harsh or sealed environments, frequent short charges | High-utilization fleets needing continuous availability |

### Fleet-Level Charging Management

#### Thresholds and Hysteresis

Charging decisions should use separate thresholds with hysteresis so robots do not oscillate between docking and working:

- **Low threshold:** request charging at the next task boundary.
- **Critical threshold:** abort the current task and dock or swap immediately.
- **High threshold:** release the robot from the dock.
- **Minimum dwell time:** avoid dock-undock chatter from noisy SOC estimates.

Because SOC is an estimate, the thresholds should account for its uncertainty: a conservative trigger uses the estimate minus a multiple of its standard deviation.

**Example**

```python
from dataclasses import dataclass


@dataclass
class ChargePolicy:
    low: float = 0.25           # request dock at next task boundary
    critical: float = 0.12      # abort task and dock immediately
    high: float = 0.80          # leave dock above this SOC
    min_dwell_s: float = 120.0  # avoid dock/undock chatter


class ChargeSupervisor:
    def __init__(self, policy: ChargePolicy):
        self.p = policy
        self.mode = "WORK"
        self.t_dock = 0.0

    def update(self, soc, docked, now_s, at_task_boundary):
        p = self.p
        if self.mode == "WORK":
            if soc <= p.critical or (soc <= p.low and at_task_boundary):
                self.mode = "GO_DOCK"
        elif self.mode == "GO_DOCK":
            if docked:
                self.mode = "CHARGING"
                self.t_dock = now_s
        elif self.mode == "CHARGING":
            if soc >= p.high and (now_s - self.t_dock) >= p.min_dwell_s:
                self.mode = "WORK"
        return self.mode


sup = ChargeSupervisor(ChargePolicy())
steps = [
    (0.50, False,   0, True),
    (0.24, False,  10, False),
    (0.23, False,  20, True),
    (0.22, True,   60, False),
    (0.85, True,  100, False),
    (0.86, True,  200, False),
]
for soc, docked, t, boundary in steps:
    print(f"t={t:>4}s soc={soc:.2f} -> {sup.update(soc, docked, t, boundary)}")
```

**Output**

```plaintext
t=   0s soc=0.50 -> WORK
t=  10s soc=0.24 -> WORK
t=  20s soc=0.23 -> GO_DOCK
t=  60s soc=0.22 -> CHARGING
t= 100s soc=0.85 -> CHARGING
t= 200s soc=0.86 -> WORK
```

The robot ignores the low threshold mid-task, docks at the next boundary, and stays docked past the high threshold until the dwell time elapses.

#### Dock Assignment and Queueing

With $c$ docks (or charger slots), arrival rate $\lambda$ of charging requests, and mean charge time $t_{chg}$, utilization is:

$$\rho = \frac{\lambda\, t_{chg}}{c}$$

Queue waiting time grows sharply as $\rho$ approaches 1, and $\rho \ge 1$ means the queue grows without bound. Keep planned utilization well below 1 and provision for bursts (shift changes, simultaneous low-battery events).

Fleet management practices:

- Assign docks by distance, current occupancy, and expected wait, not just the nearest free dock.
- Reserve docks to avoid two robots converging on the same one.
- Stagger charging so the whole fleet does not fall below threshold together.
- Route robots away from faulted docks, and report dock health centrally.
- Reserve a minimum number of robots ready for critical tasks rather than letting all charge at once.

Interface standards for fleet communication, such as VDA 5050 for automated guided vehicles, define battery state reporting and named actions such as starting and stopping charging, so a master control system can coordinate charging across vendors. Details depend on the version in use.

### Battery Chemistry Interactions

| Chemistry | Topology implications |
| --- | --- |
| Lithium iron phosphate (LFP) | Tolerates frequent partial cycling and high cycle life, suits opportunity charging. Its flat voltage curve makes SOC estimation rely on current integration, so accurate current sensing at the dock helps |
| Nickel manganese cobalt / nickel cobalt aluminum (NMC / NCA) | High energy density, charging current must be derated at low temperature and high SOC, avoid charging below freezing due to lithium plating risk |
| Lithium titanate (LTO) | Accepts very high charge currents, which stresses contacts or coils and demands high-power docks |
| Lead-acid | Benefits from periodic full charges, frequent partial charging can cause sulfation, may off-gas hydrogen when charging, requiring ventilation |

Cold environments need pre-conditioning: the BMS should limit or disable charging until cells are within the allowed temperature range, and the dock or pack may need heating.

### Safety, Standards, and Compliance

| Hazard | Applies to | Mitigation |
| --- | --- | --- |
| Electric shock | Contact docks | De-energized until engaged, extra-low voltage, shrouds, ground-fault detection |
| Arcing and contact fire | Contact docks, swap connectors | Sequenced make and break, current ramping, rated contacts, current-free mating |
| Overheating of contacts | Contact docks | Resistance monitoring, temperature sensing, derating |
| Electromagnetic exposure | Wireless | Shielding, field limits, distance, LOP |
| Metal heating | Wireless | FOD, power-balance monitoring |
| Mechanical crush or pinch | Swap stations, pantographs | Guarding, light curtains, interlocks, force limits |
| Pack drop or ejection | Swap | Latch sensing, redundant locks |
| Thermal runaway in charging areas | All, concentrated in swap racks | Thermal and smoke detection, suppression, spacing, compartmentalization |
| Hydrogen accumulation | Lead-acid | Ventilation, gas detection |
| Cyber or spoofed charge requests | Networked docks | Authentication, limit enforcement independent of the network |

Standards and frameworks relevant to these topologies (applicability depends on product category, region, and power level):

- **IEC 62619 and UL 1973:** safety of industrial lithium batteries and stationary packs
- **IEC 62133-2:** portable sealed lithium cells and batteries
- **UN 38.3:** transport testing for lithium batteries
- **IEC 61851 series:** conductive charging systems for electric vehicles
- **IEC 61980 and SAE J2954:** wireless charging
- **ISO 3691-4:** driverless industrial trucks, which includes requirements on battery charging
- **ANSI/RIA R15.08:** industrial mobile robot safety
- **ISO 13849-1 and IEC 62061:** safety-related control systems
- **ICNIRP guidelines:** human exposure limits

### Reliability, Maintenance, and Diagnostics

- **Dock health monitoring.** Track charge success rate, time to start charging, contact resistance estimates (voltage drop divided by current), and temperature. A rising drop at constant current signals degrading contacts.
- **Predictive maintenance.** Schedule contact cleaning or replacement from cycle counts and measured resistance, not only calendar time.
- **Failure analytics.** Log docking attempts, retries, and failure reasons by dock and by robot, because a failure that follows a robot points to the robot, and one that follows a dock points to the dock.
- **Wireless alignment drift.** Monitor efficiency and coupling over time, since gradual coil shifts, floor changes, or debris raise losses.
- **Swap mechanism wear.** Count swap cycles, monitor latch and connector forces, and track motor currents.
- **Pack traceability.** Record which pack was in which robot, how many cycles it has completed, and its health history.
- **Spare parts.** Keep spare contacts, pads, connectors, and latches at the site.

### Testing and Validation

| Test | Purpose |
| --- | --- |
| Docking repeatability | Many dock attempts from varied start poses, measuring success rate and pose error |
| Misalignment sweep | Offset laterally, longitudinally, and angularly, recording charge start, efficiency, and temperature |
| Contact endurance | Cycle mating to rated life under representative contamination |
| Contamination and environment | Dust, moisture, salt, temperature, and vibration exposure |
| Handshake fault injection | Drop messages, send invalid requests, reverse polarity, short the output, and verify safe shutdown |
| Arc and inrush measurement | Verify make and break behavior under load and during faults |
| Thermal survey | Thermal imaging of contacts, coils, and power stages during worst-case charge |
| EMF measurement (wireless) | Measure field strength at the locations and distances where people may be |
| FOD response | Place standard test objects and verify detection and shutdown times |
| Swap cycle endurance | Repeated swaps, including power interruption and latch-fault cases |
| Fleet simulation | Discrete-event simulation of charging demand, queueing, and failures before deployment |
| Long-duration soak | Extended operation to reveal slow drift, wear, and intermittent faults |

### Common Pitfalls

- Choosing a topology from a spec sheet without computing the duty fraction, so the dock cannot deliver enough energy between tasks.
- Relying on positional accuracy alone to declare docking success, with no electrical confirmation that charging started.
- Regulating charge voltage at the charger terminals on a contact dock, so contact drop causes early termination or undercharge.
- Energizing dock contacts continuously, which creates a shock and short-circuit hazard.
- Mating or unmating connectors under load, which erodes contacts and causes arcs.
- Ignoring how wireless efficiency drops with misalignment, and sizing the thermal design only for the ideal case.
- Running an open-loop wireless link whose current depends on $1/M$, without regulation or limits.
- Omitting FOD and exposure assessments on wireless systems.
- Letting a swap drop the robot's computer power, losing localization.
- Assuming swap fleets need no charger infrastructure, when charger slots and pack logistics still have to be sized.
- Setting charge thresholds without hysteresis, so robots oscillate between working and docking.
- Letting every robot fall below threshold at the same time, then overloading the docks.
- Charging cold cells without BMS permission, risking lithium plating.
- Trusting network messages as the only protection, instead of enforcing limits locally in the charger and BMS.

**Key Points**

- A charging topology combines an alignment method (docking), an energy transfer mechanism (contact, wireless, or swapping), and a control path between charger and BMS.
- Start from an energy balance, since the fraction of time a robot must spend charging, $f = P_{op}/(\eta P_c + P_{op} - P_{idle})$, sets the required dock power.
- Contact charging is efficient and inexpensive, and its dominant risks are contact resistance growth ($P = I^2R_c$), arcing, and touch safety.
- Kelvin sensing, sequenced mating, and BMS-commanded set-points keep contact charging accurate and safe.
- Wireless charging gives sealed, low-wear interfaces, with efficiency governed by the figure of merit $k^2 Q_1 Q_2$ and sensitive to misalignment.
- Series-series compensation gives a load-independent current, but the magnitude scales as $1/M$, so regulation and communication are needed.
- FOD, field exposure limits, and thermal design are mandatory engineering topics for wireless chargers.
- Swapping decouples availability from charge time, and trades lower robot downtime for more packs, stations, and mechanical complexity.
- Fleet sizing for swapping follows Little's law, with mean packs on charge equal to arrival rate times charge time.
- Fleet management needs thresholds with hysteresis, dock reservation, and utilization kept below saturation.
- Independent limits in both charger and BMS, plus watchdogs, protect against communication loss and faults.

**Conclusion**

No single charging topology is best for all robots. Contact docks dominate cost-sensitive fleets with natural idle time, wireless docks fit sealed or high-cycle environments that can afford the efficiency and cost penalty, and swapping serves operations that cannot afford charge-time downtime. Whichever is chosen, success depends on the same fundamentals: verified alignment, a handshake that keeps power off until both sides agree, limits enforced independently in the charger and BMS, a thermal and safety design that covers the worst case, and fleet-level policies that keep dock demand below capacity.

**Related Topics**

- Charging algorithms (CC-CV, multi-stage, pulse, and fast charge) and their effect on cell aging
- Coil design, ferrite shielding, and compensation network optimization for resonant WPT
- Foreign object detection methods and electromagnetic exposure assessment
- Visual and LiDAR-based dock detection and precision final approach control
- Charger communication protocols (CAN-based handshakes, pilot signaling, ISO 15118 concepts)
- Automatic connection devices, pantographs, and robotic plug insertion
- Swap station mechanical design, pack latching, and blind-mate connector engineering
- Queueing theory and discrete-event simulation for charging infrastructure sizing
- Fleet management interfaces (VDA 5050) and energy-aware task scheduling
- Thermal management and fire protection for battery charging and storage areas
- Predictive maintenance and analytics for dock and pack health