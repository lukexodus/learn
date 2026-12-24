## MECHATROLINK-III


### Overview

**MECHATROLINK-III (M-III)** is a real-time, high-speed motion and I/O network developed by Yaskawa Electric and maintained by the **MECHATROLINK Members Association (MMA)**. It succeeds MECHATROLINK-I (2.5 Mbit/s) and MECHATROLINK-II (10 Mbit/s, 32 bytes per station). MECHATROLINK-III moves to a **100 Mbit/s full-duplex Ethernet physical layer** (100BASE-TX, IEEE 802.3) but uses its own frame format and a deterministic, master-controlled communication cycle rather than standard TCP/IP or UDP. It is targeted at multi-axis servo control, inverters, and distributed I/O in machine tools, semiconductor equipment, robotics, and packaging.

**Key Points**

- Physical layer: 100BASE-TX Ethernet with shielded twisted-pair cable (Cat 5e or better) and RJ45 or M12-style connectors; maximum 100 m between stations.
- Topology: line (cascade), star (through branching devices), or a combination; each station typically has two ports for daisy-chaining.
- Up to **62 slave stations** per network (station addresses `0x03` to `0x3E`); the master is address `0x01`. [Unverified: check the MMA specification for exact address ranges.]
- Minimum communication cycle: **125 µs**, with cycle times selectable in multiples such as 125 µs, 250 µs, 500 µs, 1 ms, up to 8 ms. [Unverified: available values depend on the master and slaves.]
- Transmission jitter is specified in the sub-microsecond range. [Unverified: depends on implementation.]
- Data per station: 16 or 32 bytes (**Transmission Byte** setting) in the standard configuration, with **extended** modes supporting more data per station. Command data frames are typically 64 bytes for a 32-byte-per-station setting.
- The protocol is specified as **IEC 61158 (Type 24?)** / IEC 61784 family membership; [Unverified: confirm the exact IEC type and profile assignment for the current edition].
- Supports **synchronous** (cyclic) and **asynchronous** (message) communication, with **retry** for lost frames and **synchronization by a common time base**.

### Architecture

#### Protocol Layers

```mermaid
flowchart TB
    APP[Application: Motion profile, I/O profile, Servo parameters]
    CMD[Command Layer: Commands, Status, Monitor, Parameter access]
    DLL[Data Link Layer: Cyclic + Asynchronous frames, Retry, Sync]
    MAC[MAC: IEEE 802.3, custom EtherType frame]
    PHY[Physical: 100BASE-TX full-duplex, Cat 5e]
    APP --> CMD --> DLL --> MAC --> PHY
```

#### Network Model

- One **master (controller)** and up to 62 **slaves (servo drives, inverters, I/O modules)**.
- The master issues a **command frame** at the start of each communication cycle. It passes through all slaves in sequence; each slave reads its assigned area, writes its response, and forwards the frame.
- The frame returns to the master carrying the response data of all stations. This is conceptually a **daisy-chained, single-frame** exchange, similar to the "summation frame" idea, but slaves use assigned data fields within a fixed-size frame rather than on-the-fly ESC processing. [Inference: implementation details of forwarding vs. store-and-forward vary by slave hardware.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 220" width="800" height="220" font-family="Arial, sans-serif" font-size="12">
<title>MECHATROLINK-III Line Topology (svg_diagram)</title>
<text x="400" y="20" text-anchor="middle" font-size="14" font-weight="bold">MECHATROLINK-III Line Topology (svg_diagram)</text>
<rect x="20" y="80" width="120" height="60" fill="#dbeafe" stroke="#1e3a8a" />
<text x="80" y="115" text-anchor="middle">Master (0x01)</text>
<rect x="200" y="80" width="110" height="60" fill="#dcfce7" stroke="#166534" />
<text x="255" y="115" text-anchor="middle">Slave 1</text>
<rect x="370" y="80" width="110" height="60" fill="#dcfce7" stroke="#166534" />
<text x="425" y="115" text-anchor="middle">Slave 2</text>
<rect x="540" y="80" width="110" height="60" fill="#dcfce7" stroke="#166534" />
<text x="595" y="115" text-anchor="middle">Slave n</text>
<line x1="140" y1="100" x2="200" y2="100" stroke="#1e3a8a" stroke-width="2" />
<line x1="310" y1="100" x2="370" y2="100" stroke="#1e3a8a" stroke-width="2" />
<line x1="480" y1="100" x2="540" y2="100" stroke="#1e3a8a" stroke-width="2" />
<line x1="540" y1="125" x2="480" y2="125" stroke="#b45309" stroke-width="2" stroke-dasharray="5,3" />
<line x1="370" y1="125" x2="310" y2="125" stroke="#b45309" stroke-width="2" stroke-dasharray="5,3" />
<line x1="200" y1="125" x2="140" y2="125" stroke="#b45309" stroke-width="2" stroke-dasharray="5,3" />
<text x="170" y="75" text-anchor="middle" fill="#1e3a8a">command</text>
<text x="170" y="155" text-anchor="middle" fill="#b45309">response</text>
<text x="400" y="200" text-anchor="middle">Full-duplex: command frame out, response frame back (one shared cycle)</text>
</svg>

### Communication Cycle

Each communication cycle is divided into two time areas:

| Area | Purpose |
| --- | --- |
| **Synchronous communication area** | Deterministic exchange of cyclic command and response data (motion commands, feedback, I/O) between master and all slaves |
| **Asynchronous communication area** | Transfer of message-type data, such as parameter read/write, larger transfers, or engineering commands; carries no timing guarantees per cycle but is scheduled so it does not disturb cyclic traffic |

In the synchronous area the master sends a **command frame** and receives the **response frame**; all slaves apply new command data at a **common instant** derived from the cycle timing, giving synchronized axes. Because the frame passes through the daisy chain, each slave's position in the chain adds a small, fixed propagation delay that the master measures and compensates during startup.

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    participant Sn as Slave n
    Note over M,Sn: Communication cycle start
    M->>S1: Command frame (synchronous, 64-byte-class data)
    S1->>S2: forward + write response fields
    S2->>Sn: forward + write response fields
    Sn-->>M: Response frame returns via chain
    Note over M,Sn: Asynchronous area - messages and parameter access
    M->>S1: Message frame
    S1-->>M: Message response
    Note over M,Sn: Idle until next cycle
```

#### Timing Model

The minimum cycle time must cover frame transmission, per-station forwarding delay, cable propagation, and the asynchronous window:

$$T_{cycle} \ge T_{cmd} + T_{rsp} + N \cdot T_{fwd} + T_{cable} + T_{async} + T_{margin}$$

where:

- $T_{cmd}$ and $T_{rsp}$ are the transmission times of the command and response frames
- $N$ is the number of stations
- $T_{fwd}$ is the per-station forwarding delay
- $T_{cable}$ is the propagation delay (roughly 5 ns/m)
- $T_{async}$ is the reserved asynchronous window
- $T_{margin}$ is guard time

Frame transmission time for $L$ bytes at 100 Mbit/s, including preamble and inter-frame gap, is:

$$T_{frame} = \frac{8\,(L + 8 + 12)}{10^{8}}\ \text{s}$$

**Example:** A command frame of 224 bytes (for 6 stations at 32 bytes plus header) takes $T_{frame} = \dfrac{8 \times 244}{10^8} \approx 19.5\ \mu s$. The response frame takes the same. Together with forwarding delays of about 1 µs per station for 6 stations, cable delay of a few microseconds, and a short asynchronous window, a 125 µs or 250 µs cycle is achievable. With 62 stations at 32 bytes each, the frame grows beyond a single maximum-size Ethernet frame, so the cycle must lengthen (typically 1 ms or more). [Inference: exact figures depend on hardware and the number of stations.]

The relationship between stations and shortest cycle is roughly linear in station count and data size, so the design procedure is: choose the transmission byte setting, count the stations, compute the frame time, and select the smallest available cycle that leaves margin.

### Frame Structure

MECHATROLINK-III frames are Ethernet frames with a proprietary payload, identified by a dedicated EtherType. [Unverified: verify the exact EtherType value in the MMA specification.]

| Field | Description |
| --- | --- |
| Destination / Source MAC | Ethernet addressing (may be fixed or derived from station addresses) |
| EtherType | Identifies the MECHATROLINK-III protocol |
| Common header | Frame type (command, response, message), station address range, cycle counter/sync information |
| Data area | Per-station fields (16 or 32 bytes each) for commands and responses |
| FCS | Standard Ethernet frame check sequence |

Frame categories:

- **Command frame**: master to slaves; contains control words, target positions, velocities, torque limits, and I/O outputs.
- **Response frame**: slaves to master; contains status words, actual position, velocity, torque, alarm codes, and I/O inputs.
- **Message frame**: asynchronous data transfer, such as parameter access, using a segmented protocol.

### Command Set and Profiles

MECHATROLINK-III defines a **command-based** interface for servo drives, in contrast with the object-dictionary approach of CoE or CANopen. Profiles include:

| Profile | Use |
| --- | --- |
| **Standard servo profile** | Motion commands for servo drives (Yaskawa-defined) |
| **Inverter profile** | Speed and torque control for inverters |
| **I/O profile** | Digital and analog I/O modules |
| **Stepper motor profile** | Stepper drives |
| **Motion controller (master) command set** | Controller-side handling of axis groups |

#### Common Servo Commands (examples)

| Command | Function |
| --- | --- |
| `NOP` | No operation; obtain status |
| `ID_RD` | Read device identification |
| `CONFIG` | Apply parameter settings and reconfigure |
| `ALM_RD` / `ALM_CLR` | Read / clear alarms and warnings |
| `SYNC_SET` | Start synchronous communication |
| `CONNECT` | Establish connection and select the communication mode |
| `DISCONNECT` | End the connection |
| `PPRM_RD` / `PPRM_WR` | Read / write parameters (persistent) |
| `SV_ON` / `SV_OFF` | Servo on / off |
| `INTERPOLATE` | Interpolation feed with positions per cycle |
| `POSING` | Positioning to a target |
| `FEED` | Constant-speed feed |
| `LATCH` | Latch position on an external signal |
| `VELCTRL` / `TRQCTRL` | Velocity control / torque control |

[Unverified: command names and codes should be confirmed against the MECHATROLINK-III command specification for the specific profile and version.]

#### Motion Control Modes

- **Interpolation feed**: the master computes a position reference every cycle and sends it in the command; the drive follows with its own control loops. This is the standard mode for CNC and coordinated multi-axis paths.
- **Positioning (point-to-point)**: the master sends a target position, speed, and acceleration; the drive generates the profile internally.
- **Velocity and torque control**: for spindle, winding, and force control.
- **Synchronous latch**: high-speed capture of position on external events, synchronized to the network time base.

### Synchronization

- All stations derive timing from the **communication cycle**, and the master corrects for the propagation delay that varies with position in the chain.
- **Wait time**: during startup, the master measures the delay to each slave and sets a wait time so that all slaves apply the command at the same moment.
- Jitter is kept low because the frame cadence is set by hardware timers in the master and re-timed in slaves. [Inference: real jitter depends on the master's timing source.]

### Connection Sequence

Bringing up a MECHATROLINK-III network follows a defined sequence:

```mermaid
stateDiagram-v2
    [*] --> Phase1
    Phase1: Phase 1 - Link detection and station scan
    Phase2: Phase 2 - Asynchronous communication established, ID read
    Phase3: Phase 3 - Synchronous communication (CONNECT, SYNC_SET)
    Phase4: Phase 4 - Cyclic operation (SV_ON and motion)
    Phase1 --> Phase2: stations found
    Phase2 --> Phase3: parameters and mode set
    Phase3 --> Phase4: sync established
    Phase4 --> Phase2: DISCONNECT
    Phase3 --> Phase1: link lost
    Phase4 --> Phase1: link lost
```

1. **Scan**: the master detects links and counts stations by sending asynchronous frames.
2. **Identification**: master reads device IDs (`ID_RD`) and determines profiles and supported communication modes.
3. **Connection**: master sends `CONNECT`, selecting the transmission byte size and cycle time, and configures parameters (`CONFIG`).
4. **Synchronization**: master starts the synchronous phase (`SYNC_SET`) and delay measurement.
5. **Operation**: the master enables servos (`SV_ON`) and issues motion commands.

### Reliability Features

- **Retry function**: if a frame is lost or corrupted in one cycle, the master can retransmit within the same cycle (thanks to a reserved retry window) so that a transient error does not immediately cause a communication fault. The retry capability uses spare time in the cycle. [Unverified: retry depth and window sizing depend on the implementation.]
- **Communication watchdog and error thresholds**: slaves monitor consecutive missed frames and can raise an alarm or stop safely if tolerance is exceeded.
- **CRC/FCS check** on every frame.
- **Cable redundancy**: MECHATROLINK-III does not natively define a ring topology; a cable break isolates downstream stations. [Unverified: check for vendor-specific redundancy options.]
- **Hot swap and station replacement**: vendor-dependent features exist for replacing stations, and network reconnection follows the connection sequence.

### Topology and Wiring

| Item | Guideline |
| --- | --- |
| Cable | Shielded twisted pair, Cat 5e or better; MMA-approved cables |
| Segment length | Up to 100 m between adjacent stations |
| Connector | RJ45 or industrial connectors per device design |
| Topology | Cascade (line) preferred; star with a branching device; combined |
| Termination | Terminator/loopback at the last station in some configurations (auto in modern devices) |
| Shielding | Ground the shield per the installation guide; keep away from power lines |
| Total stations | Up to 62 slaves |

Wiring practice: separate signal cables from motor power cables, use ferrite cores or shielded runs where EMI is high, and keep cable bend radii within specification.

### Comparison with Related Protocols

| Feature | MECHATROLINK-III | EtherCAT | SERCOS III | CC-Link IE TSN |
| --- | --- | --- | --- | --- |
| Physical layer | 100BASE-TX | 100BASE-TX | 100BASE-TX | 100 M / 1 G Ethernet |
| Access method | Master frame through daisy chain | On-the-fly processing | MDT/AT telegrams | Scheduled cyclic plus TSN |
| Minimum cycle | 125 µs | About 12.5–50 µs typical practical | About 31.25 µs | Hundreds of µs typical |
| Maximum stations | 62 | 65535 (theoretical) | 511 | Large, topology dependent |
| Redundancy | Not native | Ring option | Ring native | Ring option |
| Data model | Command/profile based | CoE / CiA 402 | IDN | CSP+ profiles |
| Main ecosystem | Yaskawa and MMA members | Global | Bosch Rexroth and SI members | Mitsubishi and CLPA members |
| Coexistence with IP traffic | Asynchronous area for messages | EoE | NRT channel | Full TSN coexistence |

[Inference: values are typical published figures and depend on configuration.]

### Configuration Workflow

1. **Design the axis count and data**: choose which commands and monitor values each axis needs.
2. **Select transmission byte size** (16 or 32 bytes per station) and cycle time using the timing model.
3. **Assign station addresses** using switches or network-assigned addresses.
4. **Prepare device descriptions**: import the supplier's device files into the engineering tool.
5. **Configure the master**: set the cycle, the mode (interpolation or positioning), and the axis grouping.
6. **Wire and power up**, then run the scan and connection sequence.
7. **Verify** synchronization, cycle timing, and retry counters.
8. **Tune** drive loops with the network in operation.

**Example (pseudocode for a master startup routine):**

```python
# Pseudocode: simplified MECHATROLINK-III startup sequence
master.scan_stations()                    # Phase 1: discover slaves
for s in master.stations:
    s.id = master.send(s.addr, "ID_RD")   # Phase 2: read identification
master.select_mode(byte_size=32, cycle_us=250)
for s in master.stations:
    master.send(s.addr, "CONNECT", mode=master.mode)
    master.send(s.addr, "CONFIG")
master.start_sync()                       # Phase 3: SYNC_SET and delay compensation
for s in master.stations:
    master.send(s.addr, "SV_ON")          # Phase 4: enable servos
while running:
    master.cyclic_exchange()              # send INTERPOLATE, read status/position
```

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Station not detected | Cable fault, wrong port, station address duplicated | Check link LEDs, cable, and address switches |
| Connection fails at `CONNECT` | Mismatch in byte size or cycle time versus device capability | Reduce cycle or byte size; confirm supported modes via `ID_RD` |
| Frequent retry counts | EMI, poor cable, connector faults | Improve shielding and grounding; replace cable |
| Communication alarm on drive | Consecutive missed frames | Inspect wiring and master timing; check the alarm code |
| Axis synchronization drift | Wait time not set or master timing jitter | Re-run sync setup; check master hardware timer |
| Cycle overrun | Too many stations or data for the cycle | Increase cycle time or reduce data per station |
| Parameter write fails | Wrong state or protected parameter | Ensure servo off and proper command sequence |

**Diagnostic tools**

- **Master engineering software** with network monitoring: link status, retry counters, and per-station alarms.
- **Servo drive alarm displays and LEDs**: link, communication status, and alarm code indicators.
- **Protocol analyzers** from MMA members for capturing MECHATROLINK-III frames (standard Wireshark may not fully decode the frames). [Unverified: analyzer availability and dissector support.]
- **Oscilloscope and cable testers** for physical layer issues.

### Comparison of Generations

| Property | MECHATROLINK-I | MECHATROLINK-II | MECHATROLINK-III |
| --- | --- | --- | --- |
| Speed | 4 Mbit/s [Unverified] | 10 Mbit/s | 100 Mbit/s |
| Physical layer | RS-485 | RS-485 | Ethernet (100BASE-TX) |
| Data per station | 17 bytes | 17 or 32 bytes | 16, 32 bytes or extended |
| Stations | 15 | 30 | 62 |
| Minimum cycle | 0.35 ms [Unverified] | 0.25 ms | 0.125 ms |
| Synchronization | Limited | Yes | Yes, with delay compensation |

[Unverified: early-generation specifications are approximate and should be verified.]

### Best Practices

**Key Points**

- Use the **shortest cycle that leaves adequate margin**; larger data per station or more axes require longer cycles.
- Prefer **interpolation feed** for coordinated multi-axis motion, and keep the controller's motion cycle an integer multiple of the communication cycle.
- Reserve time for the **asynchronous area** so that parameter access and monitoring do not compete with cyclic traffic.
- Monitor **retry counters** as an early warning of physical-layer degradation.
- Follow MMA wiring guidelines: approved cables, shield grounding, cable separation from power lines.
- Keep firmware and device description versions consistent across stations.
- Because there is no native ring redundancy, plan maintenance access and consider cable routing that limits the consequence of a single break.
- Command sets, timing figures, and limits vary by profile version and vendor implementation; verify against MMA specifications and vendor manuals.

**Conclusion**

MECHATROLINK-III delivers deterministic, synchronized motion control over 100 Mbit/s Ethernet cabling through a master-driven cycle in which a command frame traverses the daisy chain and returns with responses from every station. Its command-based profiles, delay-compensated synchronization, retry mechanism, and combined synchronous and asynchronous communication areas make it well suited to multi-axis servo systems, while its cycle time down to 125 µs supports demanding machine-tool and semiconductor applications.

**Related Topics**

- MECHATROLINK-III command set and servo profile details
- MECHATROLINK-4 (successor with higher speed and improved performance)
- Delay measurement and synchronization algorithms
- Retry mechanism design and cycle budgeting
- Interpolation feed and CNC path generation over fieldbus
- MECHATROLINK-III I/O and inverter profiles
- Comparison of motion fieldbuses (EtherCAT, SERCOS III, MECHATROLINK-III)
- Wiring, EMC, and installation guidelines for motion networks
- Gateways between MECHATROLINK-III and other industrial Ethernet networks