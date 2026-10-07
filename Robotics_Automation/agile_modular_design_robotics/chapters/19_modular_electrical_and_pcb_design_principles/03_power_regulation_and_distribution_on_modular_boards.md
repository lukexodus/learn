## Power Regulation and Distribution on Modular Boards


### Overview

In an agile, modular robotics architecture, each board (motor driver, sensor hub, compute module, communications node) is a swappable unit that must survive hot-plugging, fault conditions, and variable supply rails without disturbing its neighbors. Power design is therefore a **system-level interface contract**, not just a per-board concern. A well-designed power architecture defines:

- The **bus voltage** and tolerance range delivered to every module
- The **local regulation** strategy each module uses to derive its own rails
- **Protection** (inrush, overcurrent, reverse polarity, overvoltage, transients)
- **Sequencing and monitoring** so modules start and fail predictably
- **PCB layout rules** that keep noisy switching power from corrupting sensitive analog and digital signals

**Key Points**

- Distribute a single intermediate bus (commonly 12 V, 24 V, or 48 V) and regulate locally at the point of load (PoL).
- Treat the backplane or connector as the contract: define voltage range, maximum current per pin, sequencing signals, and fault behavior.
- Isolate faults per module with load switches, eFuses, or hot-swap controllers so one failing board does not brown out the system.
- Layout quality (loop area, return paths, decoupling placement) often matters as much as component selection.

---

### Power Architecture Topologies

#### Centralized Power

A single supply generates all rails and routes them to every board.

- **Advantages:** Simple, one place to design and certify.
- **Disadvantages:** High-current low-voltage rails suffer large IR drops; a single fault can affect everything; poor scalability when modules are added.

#### Distributed Power Architecture (DPA)

A central supply (battery or AC/DC converter) provides an intermediate bus; each module regulates its own rails.

- **Advantages:** Low-current distribution at higher voltage (lower $I^2R$ loss), modularity, per-module fault isolation.
- **Disadvantages:** Each board carries its own converters (cost, area, EMI sources).

#### Intermediate Bus Architecture (IBA)

An isolated or non-isolated bus converter creates a semi-regulated intermediate bus, followed by PoL converters.

#### Comparison

| Attribute | Centralized | Distributed (DPA) | Intermediate Bus (IBA) |
| --- | --- | --- | --- |
| Distribution loss | High at low voltage | Low | Low |
| Modularity | Poor | Excellent | Good |
| Fault containment | Poor | Good | Good |
| Per-board complexity | Low | Medium-High | Medium |
| Typical robotics use | Small single-board robots | Modular arms, mobile bases | Larger platforms with mixed loads |

**Example: Typical Mobile Robot Power Tree**

```mermaid
flowchart TD
    BAT[Battery Pack 24V nominal] --> FUSE[Main Fuse / Contactor]
    FUSE --> RPP[Reverse Polarity and TVS Protection]
    RPP --> BUS[24V Distribution Bus]
    BUS --> HS1[Hot-swap / eFuse Slot 1]
    BUS --> HS2[Hot-swap / eFuse Slot 2]
    BUS --> HS3[Hot-swap / eFuse Slot 3]
    HS1 --> MD[Motor Driver Module: 24V direct + 5V buck + 3.3V LDO]
    HS2 --> CM[Compute Module: 24V to 5V buck, then PoL 3.3V/1.8V/1.0V]
    HS3 --> SH[Sensor Hub: 24V to 5V buck, then 3.3V and 3.3V analog LDO]
```

---

### Voltage Regulation Fundamentals

#### Linear Regulators (LDOs)

An LDO acts as a variable resistor in series with the load, dropping $V_{in} - V_{out}$ across the pass element.

Power dissipation:

$$P_{diss} = (V_{in} - V_{out}) \cdot I_{load} + V_{in} \cdot I_{q}$$

Efficiency (approximate, neglecting quiescent current):

$$\eta \approx \frac{V_{out}}{V_{in}}$$

**Use LDOs when:**

- Output noise must be very low (analog front-ends, ADC references, PLL/VCO supplies, IMUs, MEMS microphones)
- Dropout between input and output is small
- Load current is low (typically under a few hundred mA to 1-2 A depending on package thermals)

**Key LDO parameters:**

- **Dropout voltage:** minimum $V_{in} - V_{out}$ for regulation
- **PSRR (Power Supply Rejection Ratio):** rejection of input ripple, frequency-dependent and typically degrades at high frequency
- **Output noise density** (e.g., in $\mu V_{RMS}$ over 10 Hz to 100 kHz)
- **Output capacitor requirements:** some LDOs require a minimum ESR range for stability; check the datasheet
- **Quiescent current** ($I_q$)

#### Switching Regulators

Switching converters transfer energy in discrete pulses using an inductor and/or capacitor, achieving high efficiency at the cost of ripple and EMI.

**Buck (step-down) converter, continuous conduction mode:**

$$V_{out} = D \cdot V_{in}$$

where $D$ is the duty cycle.

**Boost (step-up) converter:**

$$V_{out} = \frac{V_{in}}{1 - D}$$

**Buck-boost (inverting):**

$$V_{out} = -\frac{D}{1-D} V_{in}$$

**Inductor ripple current for a buck converter:**

$$\Delta I_L = \frac{(V_{in} - V_{out}) \cdot D}{f_{sw} \cdot L}$$

A common starting design target is $\Delta I_L \approx 20\%$ to $40\%$ of the maximum load current; refine against the controller datasheet's recommendations.

**Output voltage ripple (capacitive component, approximate):**

$$\Delta V_{out} \approx \frac{\Delta I_L}{8 \cdot f_{sw} \cdot C_{out}} + \Delta I_L \cdot ESR$$

**Common topologies used on robot modules:**

| Topology | Function | Typical robotics use |
| --- | --- | --- |
| Buck | Step-down | 24 V/12 V to 5 V, 3.3 V rails |
| Boost | Step-up | Battery to 12 V for servos, LED drivers |
| Buck-boost / SEPIC | Input may be above or below output | Wide-range battery input (e.g., discharge curve crossing the output voltage) |
| Flyback | Isolated, low power | Isolated gate-drive or sensor supplies |
| Isolated DC/DC module | Galvanic isolation | Communication isolation, high-voltage motor sections |

#### LDO vs. Switcher Decision Guide

| Criterion | LDO | Switching Regulator |
| --- | --- | --- |
| Efficiency at large $V_{in}-V_{out}$ | Poor | High (often 85-95%) |
| Noise | Very low | Higher (ripple and switching spikes) |
| Solution size (high current) | Small but hot | Larger (inductor) |
| Complexity | Minimal | Requires layout care |
| Best for | Clean analog/RF rails, small drops | Bulk conversion, high current |

**Hybrid Pattern (Recommended for Mixed-Signal Modules):** Use a buck converter to step down efficiently to an intermediate voltage slightly above the target, then follow with an LDO (optionally with a ferrite bead or LC filter in between) for the noise-sensitive rail.

$$V_{buck} = V_{LDO,out} + V_{dropout} + \text{margin}$$



---

### Input Protection and Front-End Design

Every modular board that connects to an external bus should assume the bus can be miswired, hot-plugged, and subject to transients (particularly from motors and inductive loads).

#### Reverse Polarity Protection

| Method | Drop | Notes |
| --- | --- | --- |
| Series Schottky diode | ~0.3-0.5 V | Simple; wastes power at high current |
| Series P-channel MOSFET (source toward load, gate to ground via resistor) | $I \cdot R_{DS(on)}$ | Low loss; gate voltage must remain within $V_{GS}$ limits |
| Ideal-diode controller with N-channel FET | Very low | Also blocks reverse current from output (useful for OR-ing multiple sources) |

**Example: P-channel reverse protection sizing**

For $I = 5$ A and $R_{DS(on)} = 10\ \text{m}\Omega$:

$$P_{loss} = I^2 R_{DS(on)} = 25 \cdot 0.010 = 0.25\ \text{W}$$

#### Transient and Overvoltage Protection

- **TVS diode** across the input rail: choose standoff voltage above the maximum normal bus voltage and clamping voltage below the absolute maximum rating of downstream components.
- **Load-dump / motor back-EMF considerations:** Motors that regenerate can pump the bus voltage upward when braking. Consider bus-side clamps, brake choppers, or overvoltage-lockout (OVLO) on hot-swap controllers.
- **Inductive kick from long cables:** Cable inductance plus a fast current step can ring the input to roughly twice the bus voltage; add bulk capacitance with damping.

#### Inrush Current Limiting and Hot-Swap

When a module with large input capacitance is plugged into a live bus, the inrush current can arc connector contacts and sag the bus.

$$I_{inrush} = C_{load} \cdot \frac{dV}{dt}$$

**Hot-swap controllers / eFuses** provide:

- Controlled turn-on ramp (soft start via slew-rate-limited MOSFET gate)
- Overcurrent limiting and circuit-breaker behavior
- Undervoltage lockout (UVLO) and overvoltage lockout (OVLO)
- Fault flag outputs and, in many parts, current-monitor outputs
- Thermal shutdown

**Example: Soft-start ramp calculation**

Given $C_{load} = 470\ \mu F$ and a desired inrush of 0.5 A:

$$dt = \frac{C \cdot dV}{I} = \frac{470 \times 10^{-6} \cdot 24}{0.5} \approx 22.6\ \text{ms}$$

A hot-swap controller configured for a ramp near this duration would limit the charging current to about the target.

**Long-lead / staggered connector pins:** On hot-pluggable connectors, use a longer ground pin (mates first) and a shorter "precharge/enable" pin (mates last) so the module sees ground reference before power and the hot-swap controller is enabled only after full mating.

```mermaid
sequenceDiagram
    participant Conn as Connector
    participant HS as Hot-swap Controller
    participant Load as Module Load
    Conn->>HS: GND pin mates first
    Conn->>HS: VBUS pins mate
    Conn->>HS: Short PRESENT pin mates last
    HS->>HS: UVLO qualifies input voltage
    HS->>Load: Ramp gate (soft start, limited inrush)
    HS->>Load: Assert POWER_GOOD after ramp completes
    Load->>Load: Release reset, begin initialization
```

---

### Power Distribution Networks (PDN)

#### Distribution Voltage Selection

Higher bus voltage reduces current for the same power:

$$I = \frac{P}{V}$$



$$P_{loss} = I^2 R_{trace}$$

Doubling bus voltage halves current and, for the same conductor, quarters resistive loss. This is why 24 V and 48 V buses are common for modular platforms with multiple motors.

Trade-offs: higher voltage requires higher-rated components, larger creepage/clearance, and may bring safety standards into play (e.g., extra-low-voltage thresholds; verify against the applicable standard for your jurisdiction and product).

#### Conductor and Trace Sizing

Trace current capacity depends on copper weight, allowable temperature rise, layer (external vs. internal), and airflow. Rely on **IPC-2152** guidance rather than the older IPC-2221 charts where possible.

Resistance of a trace:

$$R = \rho \cdot \frac{L}{W \cdot t}$$

where $\rho \approx 1.68 \times 10^{-8}\ \Omega\cdot m$ for copper at 20 °C (increases with temperature), $L$ is length, $W$ is width, and $t$ is thickness (1 oz/ft² is roughly 35 µm).

**Example: Voltage drop on a power trace**

A 5 A load over a 100 mm trace, 3 mm wide, 1 oz copper (35 µm):

$$R = 1.68\times10^{-8} \cdot \frac{0.100}{0.003 \cdot 35\times10^{-6}} \approx 16\ \text{m}\Omega$$



$$V_{drop} = I \cdot R = 5 \cdot 0.016 = 0.08\ \text{V}$$



$$P_{loss} = I^2 R = 25 \cdot 0.016 = 0.4\ \text{W}$$

Prefer copper pours/planes for high-current paths and use multiple vias in parallel when changing layers.

#### Via Current Capacity and Placement

- Use several vias in parallel for power transitions; a single via typically handles on the order of an ampere or so depending on drill size, plating, and thermal conditions [Inference: verify with an IPC-2152 based calculator and your fabricator's plating specification].
- Place vias so current spreads evenly, avoiding a single narrow neck.

#### Connector Considerations for Modular Boards

- **Current rating per pin:** derate for temperature and for adjacent pins all carrying current. Datasheet ratings are often for specific conditions.
- **Contact resistance:** power dissipation $P = I^2 R_{contact}$, which degrades over mating cycles.
- **Redundant pins:** allocate multiple power and ground pins in parallel.
- **Return pin ratio:** provide at least as many ground pins as power pins, and interleave ground pins between signal pins to control return paths and crosstalk.
- **Keying and polarization:** prevent mating in the wrong orientation or wrong slot type.
- **Mating cycle rating** relative to expected reconfiguration frequency in an agile setup.

---

### Local Regulation and Point-of-Load (PoL) Design

#### Module Power Interface Contract

Define and document a **module power specification**, for example:

| Parameter | Example Value |
| --- | --- |
| Input bus nominal | 24 V |
| Operating input range | 18-30 V |
| Absolute maximum (survive without damage) | 36 V |
| Max continuous input current per module | 3 A |
| Max inrush (peak, first 10 ms) | 1 A |
| Enable input | Active-high, 3.3 V logic, open-drain compatible |
| Power-good output | Open-drain, active-high |
| Fault behavior | Latch-off until re-enable, or auto-retry with hiccup mode |

Publishing this contract lets different teams design boards that plug in without integration surprises.

#### Rail Grouping by Sensitivity

Group loads into rails by noise tolerance and dynamic behavior:

| Rail Class | Typical Loads | Regulation Approach |
| --- | --- | --- |
| Power rail (noisy) | Motor drivers, servos, actuators | Direct from bus or high-current buck |
| Digital core | MCU/SoC, FPGA core, memory | Buck converter with tight transient response |
| I/O | Digital I/O, transceivers | Buck or LDO from digital supply |
| Analog | ADC, op-amps, sensors, references | LDO after buck, with filtering; separate from digital rail |
| RF / clock | PLL, oscillator, radios | Low-noise LDO, LC filtered |

#### Multi-Rail Sequencing

Many SoCs, FPGAs, and mixed-signal ICs specify **power-up and power-down order** (for example core before I/O, or vice versa). Violating it can cause latch-up, excess current, or undefined states.

Sequencing methods:

1. **Enable chaining:** each regulator's power-good (PG) output drives the next regulator's enable (EN) pin. Simple and robust.
2. **RC-delayed enables:** low cost, but timing varies with component tolerance and temperature.
3. **Supervisor / sequencer IC:** precise control, programmable delays, monitoring of multiple rails.
4. **PMIC:** integrated multi-rail regulators with configurable sequencing (common for application processors and SoMs).
5. **Ratiometric or simultaneous tracking:** some devices require rails to ramp together.

```mermaid
flowchart LR
    VBUS[VBUS Valid] --> B1[Buck 5V EN]
    B1 -->|PG| B2[Buck 1.8V EN]
    B2 -->|PG| L1[LDO 3.3V analog EN]
    L1 -->|PG| RST[Reset Supervisor]
    RST -->|Release after delay| MCU[MCU / SoC Reset Released]
```

#### Reset and Brownout Handling

- Use a **voltage supervisor** with a threshold matched to the minimum operating voltage of the most sensitive device and a reset delay long enough for rails and oscillators to stabilize.
- Consider **brownout detection** in MCU firmware plus a hardware supervisor for defense in depth.
- For actuators, ensure the **safe state** on power loss (motors coast or brake as intended, brakes engage by default if fail-safe design requires).

---

### Decoupling and Bulk Capacitance

#### Purpose

Capacitors supply transient current locally so the supply rail does not sag when a device switches, and they shunt high-frequency noise to ground.

#### Hierarchy

| Stage | Typical Components | Role |
| --- | --- | --- |
| Bulk | Electrolytic, polymer, or tantalum (e.g., 10-470 µF) | Low-frequency energy reservoir, hold-up during load steps |
| Mid-frequency | MLCC 1-10 µF | Fill in between bulk and high-frequency |
| High-frequency | MLCC 100 nF and smaller (10 nF, 1 nF for very fast edges) | Local pin-level decoupling |

#### Key Practices

- Place the smallest decoupling capacitor **closest to the device power pin**, with the shortest, widest connection to the pin and to ground (minimize loop inductance).
- Prefer connecting the capacitor to the pin, then the pin to the plane, or via placement adjacent to the capacitor pads.
- **MLCC DC bias derating:** effective capacitance of high-K dielectrics (X5R, X7R) can drop significantly under applied DC voltage; check manufacturer curves. Use voltage ratings well above the working voltage.
- **Self-resonant frequency (SRF):**

$$f_{SRF} = \frac{1}{2\pi\sqrt{L_{ESL} \cdot C}}$$

Above SRF, a capacitor behaves inductively.

- Avoid random "one of each value" decoupling schemes without analysis; anti-resonance peaks between parallel capacitors of different values may occur, and the PDN impedance should be evaluated against a target.

#### Target Impedance

A frequently used PDN design criterion:

$$Z_{target} = \frac{\Delta V_{allowed}}{\Delta I_{transient}}$$

**Example:** A 3.3 V rail with 3% ripple tolerance ($\Delta V = 0.099$ V) and a 1 A transient step:

$$Z_{target} = \frac{0.099}{1} \approx 99\ \text{m}\Omega$$

The PDN impedance (from regulator output through planes and capacitors) should stay below this value across the relevant frequency range, up to the frequency where the load's switching edge content ends.

#### Bulk Capacitance for Hold-up and Load Steps

Rough estimate of capacitance needed to ride through a load step while a regulator responds:

$$C \ge \frac{\Delta I \cdot t_{response}}{\Delta V}$$

Use as a first-order sizing; validate with simulation or bench measurement.

---

### Motor and High-Current Load Distribution

Motors, solenoids, and servos create the harshest power environment on a robot.

- **Separate motor power from logic power** at the source or via distinct regulators; join grounds at a controlled point or via a well-defined return topology.
- **Local bulk capacitance** near each motor driver absorbs PWM ripple current and regenerative energy. Ripple current rating of electrolytic capacitors must be respected.
- **Regenerative braking:** energy returned to the bus raises voltage. Mitigate with an overvoltage clamp, brake resistor, or battery that can accept charge; hot-swap OVLO may otherwise shut the bus off during braking.
- **Current sensing:** low-side or inline shunts with current-sense amplifiers enable overcurrent detection, torque estimation, and system power monitoring.
- **Stall and inrush:** motor start/stall currents can be many times the running current; size fuses, traces, and regulators for peak conditions and ensure protection thresholds accommodate expected transients without nuisance trips.

---

### Grounding and Return Path Strategy

#### Principles

- Current always returns to its source; the return current on a solid plane under a signal or power trace tends to follow the path of lowest impedance, which at high frequency is directly beneath the trace.
- Keep **loop areas** of high di/dt paths (switching regulator input capacitor, switch node, and diode/synchronous FET) as small as possible.

#### Ground Plane Approaches

| Approach | Description | When suitable |
| --- | --- | --- |
| Single solid ground plane | One continuous plane, with careful placement of noisy and quiet zones | Most modern mixed-signal boards |
| Split analog/digital planes | Separate planes joined at one point | Only with careful control; splits can force return currents to detour and increase EMI. Often a solid plane with partitioned placement is better [Inference: outcome depends on layout and stackup] |
| Star ground | Multiple returns join at one point | Low-frequency, high-current or audio-type circuits |

#### Multi-Board Grounding

- Use **multiple ground pins** on inter-board connectors and distribute them among signals.
- Avoid ground loops through shielded cables and chassis when precise analog measurement is needed; consider isolation for sensors or communication buses that cross large potential differences (e.g., isolated CAN or RS-485).
- Connect chassis, shield, and signal ground deliberately, often through a single point or an RC/ferrite network, per the system's EMC strategy.

---

### PCB Layout Guidelines for Power Stages

#### Switching Regulator Layout Checklist

1. Place the **input capacitor** immediately adjacent to the IC's VIN and PGND pins.
2. Minimize the **switch node (SW) copper area**: large enough for current and thermal needs, but small to reduce radiated noise.
3. Keep the **feedback trace** short, routed away from the switch node and inductor, and referenced to a quiet ground; connect the divider to the analog ground of the IC.
4. Use a **solid ground plane** directly under the power stage on the adjacent layer.
5. Place the **inductor** close to the SW pin; avoid routing sensitive signals underneath unshielded inductors.
6. Provide **thermal vias** under exposed pads and connect to internal copper for heat spreading.
7. Follow the manufacturer's reference layout; deviations can change stability and EMI.

```mermaid
flowchart LR
    VIN[VIN] --> CIN[Input Capacitor]
    CIN --> IC[Buck IC: high-side FET and low-side FET]
    IC --> SW[Switch Node]
    SW --> L[Inductor]
    L --> COUT[Output Capacitor]
    COUT --> VOUT[VOUT]
    VOUT --> FB[Feedback Divider]
    FB --> IC
    CIN -. tight hot loop .- IC
```

#### LDO Layout

- Place input and output capacitors close to the LDO; confirm the output capacitor ESR range for stability.
- Provide adequate copper area for heat dissipation, since $P_{diss}$ may be significant.
- Route the sense/feedback connection (if remote-sense) directly to the load point.

#### Thermal Management

Junction temperature estimate:

$$T_J = T_A + P_{diss} \cdot R_{\theta JA}$$

**Example:** An LDO dropping 5 V to 3.3 V at 0.5 A:

$$P_{diss} = (5 - 3.3) \cdot 0.5 = 0.85\ \text{W}$$

With $R_{\theta JA} = 60\ °C/W$ and $T_A = 50\ °C$:

$$T_J = 50 + 0.85 \cdot 60 = 101\ °C$$

This may be acceptable or not depending on the device's maximum junction temperature and derating policy; the effective $R_{\theta JA}$ depends heavily on PCB copper area and airflow.

#### Stackup Recommendations

For a 4-layer modular board, a common arrangement is:

| Layer | Content |
| --- | --- |
| L1 | Signals and components |
| L2 | Solid ground plane |
| L3 | Power planes / pours |
| L4 | Signals and components |

Keeping power and ground planes on adjacent layers with thin dielectric increases interplane capacitance and reduces PDN impedance at high frequency.

---

### Noise, EMI, and Filtering

#### Sources

- Switching regulator ripple and switch-node edges
- Motor PWM current and back-EMF
- Digital load transients (SoCs, FPGAs)
- Hot-plug events

#### Mitigation Techniques

| Technique | Function |
| --- | --- |
| Input LC or ferrite filter (pi filter) | Attenuate conducted emissions back onto the bus |
| Ferrite bead + capacitor on sensitive rails | High-frequency isolation; beware of resonance and DC bias saturation of the bead |
| Snubber (RC) on switch node | Damp ringing |
| Spread-spectrum clocking (where available) | Reduce peak emissions [Inference: benefit depends on measurement bandwidth and standard] |
| Synchronizing switching frequencies | Avoid beat frequencies between converters |
| Shielded inductors | Reduce magnetic field coupling |
| Careful frequency selection | Keep switching harmonics away from sensitive sensor or radio bands |

**LC filter cutoff:**

$$f_c = \frac{1}{2\pi\sqrt{LC}}$$

Add damping (series resistance or parallel RC damping branch) to avoid peaking near $f_c$, particularly when the filter's output impedance interacts with the input impedance of a switching converter.

#### Negative Input Impedance and Filter Stability

A regulated switching converter presents a **negative incremental input resistance** to its source:

$$R_{in} \approx -\frac{V_{in}^2}{P_{in}}$$

An input filter must have output impedance well below $|R_{in}|$ across frequency to avoid instability (Middlebrook criterion). Ensure that the filter's peak output impedance stays a comfortable margin below $|R_{in}|$.

---

### Monitoring, Diagnostics, and Telemetry

Agile robotics benefits from modules reporting power health so faults can be located and handled at runtime.

- **Current and voltage monitors** (e.g., I²C power monitors) report bus voltage, current, and power per module.
- **Temperature sensors** near regulators or MOSFETs.
- **Fault flags** (open-drain) aggregated on a shared line with per-module identification through a bus query.
- **Event logging** of brownouts, overcurrent trips, and thermal shutdowns.
- **Health-based policies:** software may throttle motors, shut down noncritical modules, or transition the robot to a safe state when bus voltage drops below thresholds.

**Example: ROS 2 style diagnostics publisher (conceptual pseudocode)**

```python
# Conceptual example: publish per-module power telemetry
# Behavior depends on the specific power-monitor IC and ROS 2 distribution.
import rclpy
from rclpy.node import Node
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus, KeyValue

class PowerMonitorNode(Node):
    def __init__(self):
        super().__init__('power_monitor')
        self.pub = self.create_publisher(DiagnosticArray, '/diagnostics', 10)
        self.timer = self.create_timer(0.5, self.publish_status)

    def read_module(self, slot):
        # Replace with real I2C reads (bus voltage, current)
        return {'voltage': 24.1, 'current': 1.2}

    def publish_status(self):
        msg = DiagnosticArray()
        msg.header.stamp = self.get_clock().now().to_msg()
        for slot in range(3):
            data = self.read_module(slot)
            status = DiagnosticStatus()
            status.name = f'power/slot_{slot}'
            status.hardware_id = f'slot_{slot}'
            if data['voltage'] < 20.0:
                status.level = DiagnosticStatus.WARN
                status.message = 'Low bus voltage'
            else:
                status.level = DiagnosticStatus.OK
                status.message = 'OK'
            status.values = [
                KeyValue(key='voltage_V', value=str(data['voltage'])),
                KeyValue(key='current_A', value=str(data['current'])),
            ]
            msg.status.append(status)
        self.pub.publish(msg)

def main():
    rclpy.init()
    rclpy.spin(PowerMonitorNode())

if __name__ == '__main__':
    main()
```

---

### Fault Handling and Safety

#### Protection Behaviors

| Fault | Typical Protection | Response Options |
| --- | --- | --- |
| Overcurrent / short circuit | eFuse, current-limit, fuse | Latch-off, hiccup retry, current foldback |
| Overvoltage | TVS, OVLO, crowbar | Disconnect load, clamp |
| Undervoltage / brownout | UVLO, supervisor | Hold in reset, disable outputs |
| Overtemperature | Thermal shutdown, NTC monitoring | Throttle, shut down, auto-restart with hysteresis |
| Reverse polarity | Ideal-diode / P-FET | Block current |
| Backfeed (module powered from one side) | Ideal diode, load switch with reverse-current blocking | Prevent partially powered states |

#### Backfeeding and Partial Power States

In modular systems, signal lines between a powered and an unpowered board can leak current through ESD protection diodes, partially powering the unpowered board ("phantom powering") and causing undefined behavior. Mitigations:

- Use ICs with **power-off protection / Ioff** specifications on inter-board signals.
- Add series resistors or buffers with partial-power-down support.
- Gate inter-board signal drivers with the power-good state.

#### Safety-Related Considerations

- For robots operating near people, power-path design intersects with **functional safety** (e.g., safe torque off, emergency stop that removes actuator power independent of software). Follow applicable standards for the intended application; the specific standards and required performance levels depend on the robot type and jurisdiction.
- Battery systems require additional protection (cell balancing, overcurrent, thermal limits, and often a battery management system); treat the battery pack's protection design as a separate, safety-critical subsystem.

---

### Battery and Source Considerations

- **Discharge curve:** battery voltage varies with state of charge and load; regulators must accommodate the full range (for example, a 6S lithium pack spans roughly 19 V to 25.2 V, with sag under load; confirm against your chemistry and cell specifications).
- **Source impedance:** internal resistance causes voltage sag on load steps; downstream UVLO thresholds should account for it.
- **Power path management:** for systems that accept both battery and external supply, use ideal-diode OR-ing or a power-path controller.
- **Peak vs. average power:** size the source and connectors for peak demand (motors accelerating, compute bursts).

---

### Design Workflow for a Modular Power Subsystem

1. **Enumerate loads:** list every rail, nominal and peak current, voltage tolerance, noise sensitivity, and sequencing requirements.
2. **Choose the distribution bus voltage** and define the module power contract.
3. **Select regulators** by topology (buck, LDO, PMIC) using efficiency, noise, and thermal analysis.
4. **Design input protection:** reverse polarity, TVS, hot-swap/eFuse, and fusing.
5. **Plan sequencing and supervision** (PG chains, supervisors, reset).
6. **Size the PDN:** trace widths, plane strategy, connector pins, decoupling to meet target impedance.
7. **Layout** with the hot loop and return paths prioritized; follow reference layouts.
8. **Simulate:** SPICE for stability, transient response, inrush; thermal estimates.
9. **Prototype and measure:** ripple and noise (with proper probing technique, e.g., tip-and-barrel or coaxial connection), load-step response, inrush, hot-plug behavior, thermal imaging, and fault injection.
10. **Document** the power specification and test results so future modules remain compatible.

**Example: Power Budget Table**

| Rail | Source | Load | Typical (A) | Peak (A) | Regulator | Efficiency (est.) | Dissipation (W) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 24 V bus | Battery | Motor driver | 2.0 | 8.0 | None (direct) | n/a | n/a |
| 5 V | 24 V buck | Logic, USB | 0.8 | 1.5 | Buck | 90% | ~0.44 at typical |
| 3.3 V digital | 5 V buck | MCU, memory | 0.4 | 0.7 | Buck | 92% | ~0.11 at typical |
| 3.3 V analog | 5 V via LDO | ADC, IMU | 0.05 | 0.08 | LDO | ~66% | ~0.085 at typical |

Buck dissipation at 5 V/0.8 A output (4 W): $P_{loss} = P_{out}\left(\frac{1}{\eta} - 1\right) = 4 \cdot (1/0.9 - 1) \approx 0.44$ W. LDO dissipation: $(5 - 3.3) \cdot 0.05 = 0.085$ W. Efficiency figures are illustrative estimates and vary with load, input voltage, and device.

---

### Testing and Validation

| Test | What It Verifies | Notes |
| --- | --- | --- |
| Input range sweep | Regulation across min/max bus voltage | Include UVLO/OVLO threshold behavior |
| Load-step response | Transient droop and recovery | Use electronic load with programmable slew |
| Ripple/noise measurement | Rail cleanliness | Use short ground spring or coax probing to avoid pickup |
| Inrush capture | Hot-swap behavior | Current probe on input during plug-in |
| Hot-plug cycling | Connector and protection robustness | Repeat many cycles, watch for latch-up |
| Sequencing capture | Rail order and timing | Multi-channel scope with rails, PG, and reset |
| Short-circuit and overload | Protection function and recovery | Verify no damage and defined recovery behavior |
| Thermal soak | Steady-state temperatures | Thermal camera or thermocouples at worst-case load and ambient |
| EMI pre-compliance | Conducted/radiated emissions | Near-field probes, LISN measurements as available |
| Brownout / power-loss | Safe state and data integrity | Ramp supply down slowly and abruptly |

---

### Common Pitfalls

- **Ignoring MLCC DC-bias derating**, leaving regulators with less output capacitance than the loop was designed for.
- **Choosing an LDO with a large input-output drop** and overheating it.
- **Undersized connector pins or traces** causing voltage drop and heating under peak loads.
- **Missing hot-swap control**, leading to connector arcing, bus sag, and resets on neighboring modules.
- **Ground splits without a plan**, forcing return currents into large loops.
- **Feedback trace routed near the switch node**, injecting noise into the control loop.
- **No sequencing** on multi-rail ICs, causing intermittent startup failures.
- **Assuming the bus is clean**, when motors and long cables can produce large transients.
- **Relying on ferrite beads without checking impedance curves and DC bias behavior**, which may provide little attenuation in the target band.
- **Neglecting regenerative energy**, tripping overvoltage protection during braking.

---

### Conclusion

Effective power regulation and distribution on modular boards rests on a clear power contract at the module interface, local point-of-load regulation matched to each rail's noise and current needs, robust input protection (reverse polarity, transient suppression, inrush control), deliberate sequencing and supervision, and disciplined layout of high-current and high-di/dt paths. Adding telemetry and fault containment lets a modular robot reconfigure quickly while remaining diagnosable and safe. Actual component behavior, thermal performance, and EMI results vary by part, layout, and environment, so verify designs with simulation and bench measurement.

**Related Topics**

- Hot-swap controller and eFuse selection and configuration
- PDN impedance analysis and simulation (target impedance, decoupling optimization)
- Switching regulator compensation and loop stability analysis
- Power sequencing with PMICs and supervisors
- EMI/EMC design and pre-compliance testing for robotics
- Battery management systems and power path control
- Isolated power and communication design (isolated DC/DC, isolated CAN)
- Backplane and connector design for modular robot systems
- Functional safety of power paths (safe torque off, emergency stop)
- Thermal design and derating of power components
- Power monitoring telemetry and diagnostics integration (I²C, CAN, ROS 2)