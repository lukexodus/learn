## Sensor and Actuator Network Requirements


### Overview

The sensor and actuator level (often called the *device level* or *field level*) is the lowest tier of an industrial automation hierarchy. It connects simple and moderately intelligent field devices (proximity switches, photoelectric sensors, encoders, temperature and pressure transmitters, solenoid valves, contactors, motor starters, drives, indicator lamps, and push-button stations) to the controller (PLC, PAC, or industrial PC) or to a remote I/O unit.

Traditionally these devices were connected by **point-to-point hardwired wiring**: one pair (or more) of conductors per signal, usually 24 V DC discrete signals or 4–20 mA analog loops, terminated in marshalling cabinets. A **sensor/actuator network** replaces this with a shared digital medium, which reduces wiring cost, adds diagnostics, and simplifies commissioning. The network, however, must satisfy a demanding set of requirements that differ from those of office or enterprise networks: small and frequent messages, deterministic timing, harsh environments, device powering, low cost per node, and high availability.

**Key Points**

- Device-level traffic is dominated by **short, cyclic payloads** (bits to a few bytes per device), not bulk data.
- The central quality metric is **bounded, predictable latency and jitter**, not raw throughput.
- Requirements span seven dimensions: **functional/communication, timing, topology and physical, electrical and powering, environmental and mechanical, dependability and safety, and engineering/lifecycle**.
- Cost per node is a first-order constraint: the protocol stack and transceiver must fit on low-cost microcontrollers or ASICs.
- Typical device-level technologies include AS-Interface, IO-Link, CAN-based networks (DeviceNet, CANopen), PROFIBUS DP, PROFINET, and EtherNet/IP. Specific figures below are representative; verify against the governing specification and device datasheets.

### Position in the Automation Hierarchy

```mermaid
flowchart TD
    A["Enterprise / Business Level: ERP, MES - seconds to hours, large data"]
    B["Control Level: PLC, PAC, SCADA - 10 ms to 1 s, Ethernet / fieldbus"]
    C["Field Level: remote I/O, drives, valve terminals - 1 to 10 ms, fieldbus / industrial Ethernet"]
    D["Sensor / Actuator Level: switches, sensors, valves, lamps - bits to bytes, sub-ms to ms, low cost"]
    A --> B --> C --> D
```

| Level | Typical Data per Node | Typical Cycle Time | Cost Sensitivity | Typical Media |
| --- | --- | --- | --- | --- |
| Enterprise | Megabytes | Seconds and longer | Low | Ethernet/IP/TCP |
| Control | Kilobytes | 10 ms to 1 s | Moderate | Ethernet, fieldbus |
| Field | Tens to hundreds of bytes | 1 ms to 100 ms | Moderate | Fieldbus, industrial Ethernet |
| Sensor/actuator | 1 bit to a few bytes (up to tens of bytes for smart devices) | Sub-ms to tens of ms | **High** | Unshielded/shielded cable, flat cable, M8/M12 cabling |

### Classification of Devices and Their Network Demands

| Device Class | Examples | Data | Network Demand |
| --- | --- | --- | --- |
| Binary (discrete) devices | Proximity switches, limit switches, solenoid valves, indicator lamps | 1 to 4 bits | Very low cost, very fast cyclic refresh, simple power and signal connection |
| Analog devices | 4–20 mA transmitters, thermocouples, RTDs | 8 to 16 bits (plus status) | Moderate cyclic rate, scaling and diagnostics |
| Intelligent (smart) devices | Smart sensors, drives, valve manifolds, RFID readers, vision sensors | Process data plus parameters, diagnostics | Cyclic process data plus acyclic parameter and diagnostic channels |
| Safety devices | Light curtains, e-stops, safety door switches, safety mats | Safety-related bits plus integrity information | Safe communication layer, defined response time, fault detection |

A device-level network must support a **mix** of these classes on one segment, with different update demands, without mutual interference.

### Functional and Communication Requirements

1. **Cyclic process data exchange.** Periodic exchange of inputs (from sensors) and outputs (to actuators) between a master/scanner/controller and the devices. This is the dominant traffic type and must be efficient for small payloads.
2. **Acyclic (event-driven or on-request) services.** Parameterization, configuration, diagnostics, firmware information, and alarms must be possible without disturbing cyclic traffic.
3. **Master/slave and, where needed, multi-master or producer/consumer models.** Many device-level networks use a single master polling slaves (AS-Interface, IO-Link); others support peer-to-peer or producer/consumer exchange (CAN-based networks, EtherNet/IP).
4. **Efficient small-frame protocol.** Overhead per message must be low, because payloads are only a few bits or bytes. Header, addressing, and error-check fields should not dominate the frame.
5. **Addressing and identification.** Each device needs a unique, easily assigned address (switch, software, or automatic address assignment), and an electronic identification (device type, vendor, version) to support commissioning.
6. **Device replacement ("hot swap" and automatic reconfiguration).** A replacement device should be recognized and configured automatically, with no engineering tool where possible.
7. **Diagnostics.** The network must convey device health (wire break, short circuit, over-temperature, contamination of an optical sensor, low supply voltage) and network health (error counters, missing devices).
8. **Interoperability and profiles.** Standard device profiles and electronic datasheets (such as EDS, GSD, or IODD files, depending on the technology) let devices from multiple vendors work together.
9. **Backward and forward compatibility.** Plants have long lifecycles, so new device versions should coexist with existing networks.

### Timing and Real-Time Requirements

Timing is typically the most important technical requirement at this level.

#### Key Timing Parameters

| Parameter | Definition |
| --- | --- |
| **Cycle time** ($T_{cycle}$) | Time to complete one full refresh of all inputs and outputs on a segment |
| **Update time** | Interval between successive refreshes of a given device's data |
| **Response (reaction) time** | Time from a physical event at an input to the corresponding output action |
| **Latency** | Delay of a single message across the network |
| **Jitter** | Variation of cycle time or latency from one cycle to the next |
| **Determinism** | Guarantee that the worst-case cycle, latency, and jitter are bounded and known |

The end-to-end response time for a controller-based loop has several contributors:

$$T_{response} = T_{sensor} + T_{input\ net} + T_{PLC\ scan} + T_{output\ net} + T_{actuator}$$

In the worst case, network cycles and the controller scan are not synchronized, so each can contribute up to one full cycle:

$$T_{response,\max} \approx T_{sensor} + 2\,T_{cycle,net} + 2\,T_{scan} + T_{actuator}$$

[Inference] The factor of two is a commonly used conservative approximation for unsynchronized cyclic systems; exact bounds depend on the technology and are published by each fieldbus organization.

#### Cycle Time of a Polled Network

For a master/slave polling network with $N$ slaves, where each exchange consumes an on-wire time $t_{xchg}$ (request, slave turnaround, and response), the cycle time is approximately:

$$T_{cycle} \approx N \cdot t_{xchg} + t_{overhead}$$

**Example.** Consider a polled network with 31 slaves, where each exchange (including turnaround) takes 150 µs, and 600 µs is spent on master overhead and repeats:

$$T_{cycle} \approx 31 \times 150\ \mu s + 600\ \mu s = 5.25\ \text{ms}$$

Reducing the number of slaves per segment, or choosing a technology with a faster per-slave exchange, shortens the cycle.

```python
def polled_cycle_time_us(n_slaves: int, t_exchange_us: float, t_overhead_us: float = 0.0) -> float:
    """Approximate cycle time of a master/slave polled network, in microseconds."""
    return n_slaves * t_exchange_us + t_overhead_us

for n in (8, 16, 31, 62):
    t = polled_cycle_time_us(n, 150, 600)
    print(f"{n:>2} slaves -> {t/1000:.2f} ms")
```

**Output**

```text
 8 slaves -> 1.80 ms
16 slaves -> 3.00 ms
31 slaves -> 5.25 ms
62 slaves -> 9.90 ms
```

#### Typical Timing Classes

| Application | Typical Required Cycle or Response | Examples |
| --- | --- | --- |
| Process monitoring, building-like automation | 100 ms to seconds | Temperature, level |
| General discrete manufacturing | 5 to 20 ms | Conveyors, material handling, assembly |
| Fast discrete machines | 1 to 5 ms | Packaging, sorting, pick-and-place |
| Motion and synchronized drives | 31.25 µs to 1 ms (with synchronization) | Servo axes, robotics, printing |
| Safety reaction | Defined by the safety function (commonly tens to hundreds of ms) | Machine guarding |

These are indicative ranges; actual requirements follow from the machine or process analysis.

#### Determinism Mechanisms

- **Master-controlled polling**: the master schedules every exchange, so access is conflict-free.
- **Time-slot or TDMA-based access**: each device owns a time slot.
- **Priority-based arbitration**: deterministic for high-priority messages (as in CAN's bitwise arbitration), provided bus load is controlled.
- **Hardware-based scheduling and clock synchronization**: used in isochronous industrial Ethernet for motion control, with jitter in the microsecond or sub-microsecond range.

[Inference] A network using contention-based access without priority control (for example, unswitched shared Ethernet with CSMA/CD) cannot give hard guarantees, which is why industrial networks add switching, priority tagging, or time-triggered scheduling.

### Topology and Physical Requirements

#### Topology Options

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" font-family="sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Device-Level Network Topologies (svg_diagram)</text>
<text x="130" y="55" text-anchor="middle" fill="currentColor" font-weight="bold">Line / Bus</text>
<line x1="30" y1="100" x2="230" y2="100" stroke="currentColor" stroke-width="3" />
<line x1="60" y1="100" x2="60" y2="130" stroke="currentColor" stroke-width="2" />
<line x1="110" y1="100" x2="110" y2="130" stroke="currentColor" stroke-width="2" />
<line x1="160" y1="100" x2="160" y2="130" stroke="currentColor" stroke-width="2" />
<line x1="210" y1="100" x2="210" y2="130" stroke="currentColor" stroke-width="2" />
<rect x="45" y="130" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="95" y="130" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="145" y="130" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="195" y="130" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<text x="130" y="175" text-anchor="middle" fill="currentColor" font-size="11">Low cabling effort; shared medium</text>
<text x="380" y="55" text-anchor="middle" fill="currentColor" font-weight="bold">Star</text>
<rect x="355" y="90" width="50" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="110" text-anchor="middle" fill="currentColor">Hub</text>
<line x1="355" y1="95" x2="310" y2="70" stroke="currentColor" stroke-width="2" />
<line x1="405" y1="95" x2="450" y2="70" stroke="currentColor" stroke-width="2" />
<line x1="355" y1="115" x2="310" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="405" y1="115" x2="450" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="290" y="58" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="450" y="58" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="290" y="145" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="450" y="145" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="190" text-anchor="middle" fill="currentColor" font-size="11">Point-to-point links; fault isolation</text>
<text x="630" y="55" text-anchor="middle" fill="currentColor" font-weight="bold">Ring</text>
<circle cx="630" cy="115" r="45" fill="none" stroke="currentColor" stroke-width="3" />
<rect x="615" y="60" width="30" height="20" fill="currentColor" stroke="currentColor" />
<rect x="670" y="105" width="30" height="20" fill="currentColor" stroke="currentColor" />
<rect x="615" y="150" width="30" height="20" fill="currentColor" stroke="currentColor" />
<rect x="560" y="105" width="30" height="20" fill="currentColor" stroke="currentColor" />
<text x="630" y="190" text-anchor="middle" fill="currentColor" font-size="11">Media redundancy; single-fault tolerance</text>
<text x="380" y="235" text-anchor="middle" fill="currentColor" font-weight="bold">Trunk / Drop (tree)</text>
<line x1="60" y1="270" x2="700" y2="270" stroke="currentColor" stroke-width="3" />
<line x1="150" y1="270" x2="150" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="300" y1="270" x2="300" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="450" y1="270" x2="450" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="600" y1="270" x2="600" y2="300" stroke="currentColor" stroke-width="2" />
<rect x="135" y="300" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="285" y="300" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="435" y="300" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="585" y="300" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="257" text-anchor="middle" fill="currentColor" font-size="11">Flexible layout following the machine structure</text>
</svg>

| Topology | Advantages | Considerations |
| --- | --- | --- |
| Line / bus | Minimum cable length; simple extension | Break disrupts devices downstream; stub and termination rules apply |
| Star | Isolated faults; easy diagnosis | More cable; needs a hub or switch |
| Tree / trunk-drop | Fits machine layout; mixes cable types | Cumulative drop-length limits, power budget |
| Ring | Single-fault tolerance via redundant path | Needs a redundancy protocol and ring-capable devices |
| Point-to-point (for example, a single IO-Link device link) | Simple, deterministic, no addressing | One cable per device |

#### Physical Requirements

- **Distance.** A typical segment must cover from a few meters (within a machine) to a few hundred meters (conveyor lines, process areas). Repeaters, bridges, or switches extend reach.
- **Node count.** Device-level segments should support from a handful to a few dozen or more devices (for example, 31 to 62 slaves for AS-Interface variants, 64 nodes for DeviceNet).
- **Installation and connection.** Quick-connect technologies such as M8 and M12 round connectors, flat-cable piercing connectors, and IP67 modules enable fast installation, and tool-free wiring reduces errors. Connector coding (A, B, D, etc.) prevents mismating.
- **Compactness.** Devices are small, so connectors, electronics, and the network interface must have a small footprint.
- **Standardized wiring.** Color codes and pin assignments shall be uniform across vendors.

### Electrical and Powering Requirements

1. **Device powering over the network cable.** A major advantage of many device-level buses is delivering power together with data, reducing the number of cables and power supplies. Examples include DeviceNet (24 V DC on a five-wire cable), AS-Interface (a two-wire yellow cable carrying data and power, with a separate black cable for actuators needing more power), and IO-Link (a three- to five-wire connection with 24 V supply). Power-over-Ethernet variants exist for industrial Ethernet devices.
2. **Voltage range and tolerance.** Industrial 24 V DC systems typically specify a range of roughly 18 to 30 V at the device (nominal 24 V, −15% / +20% commonly cited), plus defined ripple limits. The network must tolerate voltage drops along the cable.
3. **Current budget.** The cable's current rating and the supply capacity limit how many and what type of devices can be powered. Higher-current actuators generally need a separate auxiliary power circuit.
4. **Galvanic isolation.** Isolation between the bus interface and the device electronics (and sometimes between actuator power and logic power) reduces ground-loop problems and improves immunity.
5. **Reverse-polarity and overvoltage protection.** Prevent damage during incorrect wiring or transient events.
6. **Short-circuit and overload protection.** Fuses, electronic current limits, or protected outputs limit fault effects and protect the cable.
7. **Hot plugging.** Devices should be connectable and removable on a live network, with inrush current limited so the connected devices do not brown out.
8. **Low power consumption.** Particularly for battery or energy-harvesting wireless devices, and to keep the power budget and heat low.

**Voltage drop check.** For a supply feeding a load $I$ over a cable of length $L$ with per-conductor resistance $R_m$ (Ω/m), the loop drop (supply and return conductors) is:

$$V_{drop} = 2 \cdot I \cdot R_m \cdot L$$

**Example.** A 24 V supply feeds a 1.2 A load over 40 m of cable with $R_m = 0.037\ \Omega/\text{m}$ per conductor (about 0.5 mm² copper, representative):

$$V_{drop} = 2 \times 1.2 \times 0.037 \times 40 = 3.55\ \text{V}$$



$$V_{device} = 24 - 3.55 = 20.45\ \text{V}$$

This is within an 18 V minimum, but only with limited margin; a larger conductor cross-section or a closer supply would increase the margin.

```python
def device_voltage(v_supply: float, current_a: float, r_per_m: float, length_m: float) -> float:
    """Voltage available at the far-end device for a two-conductor supply loop."""
    return v_supply - 2 * current_a * r_per_m * length_m

v = device_voltage(24.0, 1.2, 0.037, 40)
print(f"Device voltage: {v:.2f} V  ->  {'OK' if v >= 18.0 else 'LOW'}")
```

**Output**

```text
Device voltage: 20.45 V  ->  OK
```

### Environmental and Mechanical Requirements

Device-level networks operate in the plant, not in a control room.

| Factor | Requirement / Typical Concern |
| --- | --- |
| Temperature | Commonly −25 °C to +70 °C or wider, depending on application |
| Ingress protection | IP65/IP67 (dust and water) is common for field-mounted devices; IP69K for washdown (food, beverage) |
| Vibration and shock | Secure connectors, locking mechanisms (threaded M8/M12), strain relief |
| Chemicals, oils, coolants | Resistant cable jackets (PUR, PVC variants), sealed housings |
| EMC (electromagnetic compatibility) | Immunity to electrical fast transients, surges, and radiated fields near drives and welders; emissions within limits (see IEC 61000 series) |
| Mechanical stress on cable | Flexible cables for moving machine parts (drag chains), minimum bend radii |
| Hazardous areas | Intrinsic safety or explosion-protected variants where required (for example, process industries) |
| Washdown and hygienic design | Smooth surfaces, resistant materials |

**EMC measures** include twisted pairs, shielding, careful shield termination, physical separation from power cables, differential signaling, filtering, and galvanic isolation. Some low-cost networks (for example, AS-Interface) rely on a special modulation and unshielded flat cable, using the signal design rather than shielding for noise immunity.

### Dependability, Availability, and Safety Requirements

#### Reliability and Fault Handling

- **Error detection.** Strong error-detection mechanisms (CRC, parity, Manchester or other line coding violations, frame format checks), with automatic retransmission or error signaling.
- **Fault containment.** A failing device should not bring down the whole segment. Fault confinement (such as CAN's error-passive and bus-off states), short-circuit-proof drops, and isolation of defective segments support this.
- **Defined behavior on communication loss.** Outputs must move to a defined **fail-safe state** (hold last value, go to zero, or a configured substitute value) when communication is lost. Devices commonly use a **watchdog** or timeout to detect missing messages.
- **Wire-break and short detection** at sensor inputs and actuator outputs.
- **Redundancy where needed.** Redundant cables, ring topologies, or redundant masters for high-availability applications.

#### Availability

$$A = \frac{MTBF}{MTBF + MTTR}$$

where MTBF is the mean time between failures and MTTR is the mean time to repair. Device-level networks improve availability by minimizing MTTR through diagnostics, automatic device replacement, and quick-connect wiring.

**Example.** If a segment has an MTBF of 200,000 h and a mean repair time of 2 h:

$$A = \frac{200000}{200000 + 2} \approx 0.99999$$

#### Functional Safety

Safety-related sensors and actuators (emergency stops, light curtains, safety mats, safety valves) require communication that can detect and handle errors with very high confidence. The "**black channel**" principle used by safety protocols treats the underlying network as unreliable and adds a safety layer on top, so standard networks can carry safety data. Typical safety-layer measures include:

- Consecutive numbering (sequence counters) to detect loss, duplication, and re-ordering.
- Time expectation (watchdog or timeout) to detect delays.
- Connection authentication (unique identifiers) to detect masquerade and misrouting.
- Data integrity checks (strong CRCs, redundancy) to detect corruption.

Requirements are expressed through **Safety Integrity Level (SIL, IEC 61508/IEC 62061)** or **Performance Level (PL, ISO 13849)**, and the network's contribution to the **safety function response time** and its residual error probability must be accounted for in the safety calculation. Examples of safety-capable device-level technologies include ASi Safety at Work, PROFIsafe, CIP Safety, FSoE (FailSafe over EtherCAT), and IO-Link Safety. Certification of components is performed by recognized bodies. [Unverified] Specific SIL/PL claims for a given product or protocol version should be verified in the manufacturer's certification documents.

#### Cybersecurity

As device-level networks connect to higher-level and enterprise networks, requirements increasingly include secure configuration, authentication of devices, disabling of unused services, network segmentation (for example, zones and conduits per IEC 62443), and protection of firmware integrity. Many legacy device-level buses lack built-in security and rely on physical access control and segmentation. [Inference] Where a protocol offers no security features, protection depends on architecture, such as gateways and firewalls at the boundary.

### Engineering, Commissioning, and Lifecycle Requirements

| Requirement | Description |
| --- | --- |
| Simple addressing | Rotary switches, push-button addressing handhelds, or automatic address assignment |
| Electronic device descriptions | EDS, GSD/GSDML, IODD, and similar files that describe parameters and data layouts |
| Parameter management | Central storage of device parameters on the master, with automatic download to a replacement device |
| Plug-and-play replacement | A swapped device comes online with the right configuration, with no tool |
| Diagnostics access | Standardized status and error codes; LEDs on devices; software diagnostics |
| Tool support | Configuration, scan, and monitoring tools, ideally vendor-neutral |
| Scalability | Easy addition of nodes or segments without redesign |
| Documentation | Wiring, addressing, and parameter documentation exportable from the engineering tool |
| Long-term availability | Components and protocols supported for 10 to 20 years or more |
| Cost | Low cost per node, per connection point, and per cable meter, plus low engineering and commissioning cost |

### Requirement Summary by Dimension

```mermaid
flowchart LR
    R["Sensor / Actuator Network Requirements"]
    R --> F["Functional: cyclic data, acyclic services, profiles, diagnostics"]
    R --> T["Timing: cycle time, latency, jitter, determinism"]
    R --> P["Physical: topology, distance, node count, connectors"]
    R --> E["Electrical: powering, voltage range, isolation, protection"]
    R --> V["Environmental: temperature, IP rating, EMC, vibration"]
    R --> D["Dependability: error handling, fail-safe, redundancy, safety, security"]
    R --> L["Lifecycle: addressing, device description, replacement, cost"]
```

### Comparing Representative Technologies Against the Requirements

The table gives representative characteristics for orientation only. Values change with specification versions and product variants, so consult the current specification.

| Technology | Typical Payload per Node | Powering over Network Cable | Topology | Typical Strength |
| --- | --- | --- | --- | --- |
| AS-Interface | 4 bits in/4 bits out per slave (more with extended profiles) | Yes (yellow flat cable, about 30 V) | Line, tree, star (with repeaters) | Very low cost for binary devices, simple installation |
| IO-Link | Up to 32 bytes process data per port (device-dependent) | Yes (24 V on the 3- to 5-wire cable) | Point-to-point (master ports) | Smart sensor parameterization, standardized, works under any fieldbus |
| DeviceNet (CIP over CAN) | Up to 8 bytes per CAN frame, with fragmentation | Yes (24 V on 5-wire cable) | Trunk and drop | Mature, flexible mix of devices |
| CANopen | Up to 8 bytes per frame (PDO) | Optional (profile and connector dependent) | Line with short stubs | Rich device profiles, strong in machine building |
| PROFIBUS DP | Up to 244 bytes per slave | Separate (not powered by bus in standard form) | Line with repeaters | Wide installed base, high speeds |
| PROFINET / EtherNet/IP | Up to hundreds of bytes per device | Separate, or PoE variants | Line, star, ring (with switches) | High bandwidth, Ethernet integration, synchronization (TSN/IRT variants) |
| Wireless (for example, WirelessHART, IO-Link Wireless) | Small payloads | Battery or harvesting | Mesh or star | Cable-free for moving or hard-to-wire locations |

### Example: Requirement Specification for a Packaging Line Segment

A worked, representative specification shows how the requirements translate into measurable criteria.

**Scenario.** A packaging machine with 48 binary sensors, 24 solenoid valves, and 6 smart sensors, plus an emergency-stop circuit, controlled by a PLC with a 2 ms program scan.

| Requirement | Specification Value (Illustrative) |
| --- | --- |
| Process data | 48 bits in, 24 bits out, 6 × 4 bytes in (smart sensors) |
| Network cycle time | ≤ 2 ms (to match the PLC scan) |
| Worst-case response (sensor to valve) | ≤ 10 ms, computed with $T_{response,\max}$ |
| Jitter | ≤ 100 µs |
| Segment length | ≤ 60 m |
| Device powering | 24 V on cable for sensors; separate auxiliary 24 V circuit for valves |
| Supply voltage at far device | ≥ 20 V |
| Protection class | IP67 |
| Ambient temperature | 0 to 55 °C |
| Safety | Emergency stop through a certified safety protocol, PL d (as defined by the machine risk assessment) |
| Diagnostics | Wire-break, short-circuit, and low voltage at each valve and sensor |
| Commissioning | Automatic parameter download on device replacement |
| Cost | Minimize cost per I/O point |

**Check of the response time budget.** Using the worst-case formula with a 0.5 ms sensor delay, a 2 ms network cycle, a 2 ms PLC scan, and a 5 ms valve response time:

$$T_{response,\max} \approx 0.5 + 2(2) + 2(2) + 5 = 13.5\ \text{ms}$$

This exceeds the 10 ms target. Possible remedies are a faster network cycle (for example, 1 ms), a faster PLC task, a synchronized (isochronous) network-to-controller exchange, or relaxing the requirement if the process allows it.

```python
def worst_case_response_ms(t_sensor, t_net_cycle, t_scan, t_actuator):
    """Conservative end-to-end response time for unsynchronized cyclic exchange."""
    return t_sensor + 2 * t_net_cycle + 2 * t_scan + t_actuator

before = worst_case_response_ms(0.5, 2.0, 2.0, 5.0)
after  = worst_case_response_ms(0.5, 1.0, 1.0, 5.0)
print(f"Initial design: {before:.1f} ms (target 10 ms)")
print(f"Faster cycles : {after:.1f} ms")
```

**Output**

```text
Initial design: 13.5 ms (target 10 ms)
Faster cycles : 9.5 ms
```

### Design Guidelines

1. Classify devices (binary, analog, smart, safety) and estimate the data per device and update rate before choosing a technology.
2. Derive the required response time from the machine or process, then budget it across the sensor, network, controller, and actuator.
3. Keep segments within the specification's limits for length, drop length, node count, and power, and verify the voltage at the farthest device.
4. Separate power circuits for logic/sensors from high-current actuators where the cable or supply cannot handle both.
5. Define the fail-safe state for every output, and set watchdog times consistent with the process.
6. Use shielded or specified cable, correct shield termination, and routing separated from power and drive cables, according to the technology's installation guidelines.
7. Select an ingress protection class and connector system matching the environment, and use coded connectors to prevent errors.
8. Plan diagnostics and device replacement procedures at design time, including parameter backup.
9. Integrate a safety protocol if safety functions run over the network, and verify its contribution to response time and residual error rate.
10. Segment and secure the connection between the device network and higher-level networks.
11. Document addresses, parameters, topology, and the power budget.

### Common Pitfalls

- Selecting a network by bandwidth alone, when the deciding factors are cycle time, jitter, and cost per node.
- Ignoring the voltage drop and current budget on long or heavily loaded cables.
- Powering high-current actuators from the same circuit as sensitive logic, causing brown-outs and noise.
- Not defining fail-safe output behavior on communication loss.
- Underestimating response time by forgetting the unsynchronized controller scan and device internal delays.
- Violating drop-length, node-count, or termination rules in bus-based segments.
- Routing network cables next to motor or drive cables without separation.
- Mixing safety and standard devices without a certified safety layer, or assuming a standard network meets safety requirements.
- Assigning duplicate addresses, or leaving factory-default addresses on multiple devices.
- Neglecting diagnostics, which leads to long troubleshooting times when a device fails.
- Overlooking future expansion capacity (spare addresses, power margin, bandwidth).

**Conclusion**

Sensor and actuator networks exist to move small amounts of data quickly, predictably, and cheaply between controllers and field devices in rugged industrial environments. Their requirements therefore combine bounded and repeatable timing, low protocol overhead, convenient installation with device powering, robust electrical and environmental design, strong fault handling and optional functional safety, and lifecycle features such as automatic addressing, electronic device descriptions, and plug-and-play replacement. A sound design starts from the application's response-time and device-class needs, budgets timing and power explicitly, and then selects a technology whose physical layer, protocol, and engineering tools satisfy these requirements at an acceptable cost per node.

**Related Topics**

- AS-Interface (ASi): architecture, profiles, and ASi Safety at Work
- IO-Link: master/device architecture, process data, and IODD files
- DeviceNet and CANopen at the device level
- PROFIBUS DP, PROFINET, and EtherNet/IP device-level implementations
- Industrial Ethernet real-time mechanisms: IRT, TSN, and CIP Motion
- Functional safety protocols: PROFIsafe, CIP Safety, FSoE
- Industrial wireless for sensors and actuators
- EMC, grounding, and shielding for device-level cabling
- Network diagnostics and device replacement strategies
- IEC 62443 and security zones for industrial networks