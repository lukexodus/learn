## CC-Link Family


### Overview

The **CC-Link family** is a set of open industrial network technologies managed by the **CC-Link Partner Association (CLPA)**, headquartered in Japan. The technology originated at Mitsubishi Electric (1996) and spans three generations of physical and data link layers:

| Member | Physical Layer | Speed | Class | Typical Role |
| --- | --- | --- | --- | --- |
| **CC-Link** (Ver. 1.x / 2.0) | RS-485 (twisted-pair, "Ver.1.10" cable) | 156 kbit/s to 10 Mbit/s | Fieldbus | Device-level I/O, sensors, actuators |
| **CC-Link IE Controller** | Optical fiber / Ethernet, 1 Gbit/s | 1 Gbit/s | Ethernet, controller level | PLC-to-PLC data sharing |
| **CC-Link IE Field** | Ethernet (1000BASE-T) | 1 Gbit/s | Ethernet, field level | Cell control, motion, distributed I/O |
| **CC-Link IE Field Basic** | Ethernet (100BASE-TX) | 100 Mbit/s | Ethernet, cost-optimized | Small machines using standard Ethernet hardware |
| **CC-Link IE TSN** | Ethernet (100 Mbit/s or 1 Gbit/s), IEEE 802.1 TSN | 100 Mbit/s / 1 Gbit/s | Ethernet with TSN | Converged real-time and IT traffic |

CC-Link IE TSN is standardized in the IEC 61784-2 profile family (CPF 8), and the CC-Link IE Field and CC-Link protocols are also part of IEC 61158 and IEC 61784. Exact clause and profile assignments should be confirmed against the current edition of the standards. [Unverified]

**Key Points**

- CC-Link (fieldbus) uses a **cyclic token-less polling** scheme over RS-485 with a single master.
- CC-Link IE Field uses a **token-passing** method on a full-duplex 1 Gbit/s Ethernet physical layer, with a controller ("master station") and up to 254 stations. [Unverified: station counts depend on network configuration.]
- CC-Link IE TSN combines a **cyclic communication** scheme with the IEEE 802.1 TSN toolset (time synchronization and time-aware scheduling) so that real-time and general Ethernet traffic share the same network.
- All family members share the concept of **link devices** (RX, RY, RWr, RWw) as cyclic memory areas mapped between the master and the stations.
- The CLPA supplies device profiles, conformance testing, and a certification program for interoperability.

### Family Positioning

```mermaid
flowchart TB
    subgraph Enterprise
        IT[MES / ERP / SCADA]
    end
    subgraph Control
        CTRL[CC-Link IE Controller / CC-Link IE TSN: PLC to PLC]
    end
    subgraph Field
        FIELD[CC-Link IE Field / IE Field Basic / IE TSN: cell and drive control]
    end
    subgraph Device
        FB[CC-Link fieldbus: remote I/O, sensors, actuators]
    end
    IT --> CTRL --> FIELD --> FB
```

CC-Link IE TSN aims to collapse the controller, field, and (partly) device tiers into a single Ethernet network, while the fieldbus generation remains widely installed in existing machines.

### CC-Link (Fieldbus Generation)

#### Physical Layer and Topology

- **Medium**: shielded three-core twisted-pair cable (two signal lines DA/DB plus a shield/ground line SLD), RS-485 signaling. A dedicated cable specification ("Ver.1.10 compatible") is required for full distance performance.
- **Topology**: multi-drop bus (daisy-chain), with **terminating resistors** at both ends (110 Ω or 130 Ω depending on cable type).
- **Speeds and lengths**: transmission rate and maximum total cable length are inversely related. Typical published values:

| Rate | Maximum total length (Ver.1.10 cable) |
| --- | --- |
| 156 kbit/s | 1200 m |
| 625 kbit/s | 900 m |
| 2.5 Mbit/s | 400 m |
| 5 Mbit/s | 160 m |
| 10 Mbit/s | 100 m |

[Unverified: exact distances vary with cable type, repeaters, and specification version.]

- **Stations**: up to 64 stations per master, addressed by station numbers 1–64. Each station may occupy 1 to 4 logical station slots depending on data size and version. Repeaters and T-branch options extend the network.

#### Protocol Operation

CC-Link uses a **master-polling cyclic** protocol. The master (Class: Master station) broadcasts a poll frame, and each local/remote station responds in turn. The link scan repeats continuously, and the scan time depends on the number of stations, occupied slots, and data volume.

Station types:

| Station Type | Function |
| --- | --- |
| Master station | One per network; controls the link scan and holds the parameters |
| Local station | Intelligent station (PLC) that exchanges bit and word data with the master and other local stations |
| Remote I/O station | Bit-only devices (RX/RY) |
| Remote device station | Bit and word devices (RX/RY and RWr/RWw), such as drives and analog modules |
| Intelligent device station | Supports transient (acyclic) messaging in addition to cyclic data |
| Standby master station | Takes over if the master fails |

#### Link Devices

Cyclic data is exchanged through memory regions in the master, each mapped to station areas:

| Link Device | Type | Direction (from the master's view) |
| --- | --- | --- |
| **RX** | Bit input | Station to master |
| **RY** | Bit output | Master to station |
| **RWr** | Word input | Station to master |
| **RWw** | Word output | Master to station |

**Example (Ver.1 remote device station):** A servo amplifier occupies 4 station slots, mapping 128 RX/RY bits and 16 RWr/RWw words. The PLC reads status flags from RX, writes control bits to RY, and exchanges position and speed values in RWw/RWr.

#### Versions

- **Ver. 1.x**: original specification, up to 32 bits and 4 words per station slot.
- **Ver. 2.0**: extends the cyclic data per station via **extended cyclic settings** (multiplying the slots' data capacity by 2, 4, or 8) and increases capacity for large payloads; a single station can occupy up to 4 slots with extended cyclic settings.
- **CC-Link/LT**: a compact, low-cost variant for I/O in small spaces (2.5 Mbit/s to 10 Mbit/s). [Unverified: may be considered a legacy variant.]

### CC-Link IE Field

#### Overview

**CC-Link IE Field** is a 1 Gbit/s Ethernet-based network designed for field-level control, offering deterministic cyclic communication with acyclic messaging over standard Cat 5e (or better) cabling.

**Key characteristics**

- Full-duplex 1000BASE-T Ethernet, using a **specialized data link layer** (not standard TCP/IP for cyclic data).
- **Token-passing** access scheme: a token circulates among stations, and the token holder transmits its cyclic data. The master station manages the network and ensures a bounded cycle.
- Topologies: line, star, ring (with redundancy), and combinations. Devices with two ports allow daisy chains without switches.
- Up to 254 stations per network in a single-network configuration, with multiple networks connected through relay stations. [Unverified: actual limits depend on the product.]
- Station types: master, local, remote I/O, remote device stations, and intelligent device stations.
- **Cyclic and transient (acyclic) transmission** coexist. Transient messaging is used for parameter access, diagnostics, and engineering functions.

#### Link Devices in CC-Link IE Field

CC-Link IE Field uses a similar memory model with larger capacity:

| Link Device | Description | Approx. capacity |
| --- | --- | --- |
| **RX** | Remote input (bit) | Up to 16 kbit (16384 points) per network |
| **RY** | Remote output (bit) | Up to 16 kbit per network |
| **RWr** | Remote register, input (word) | Up to 8 kword per network |
| **RWw** | Remote register, output (word) | Up to 8 kword per network |
| **LB / LW** | Link relay / link register (shared by master and local stations) | Controller-level sharing |

[Unverified: capacities differ by master module and engineering software version.]

#### Cycle Time Model

The link scan time $T_{LS}$ for a token-passing network depends on the sum of transmission times of all stations' cyclic data:

$$T_{LS} \approx \sum_{i=1}^{N} \left(T_{tx,i} + T_{token} + T_{prop,i}\right) + T_{trans}$$

where:

- $N$ is the number of stations
- $T_{tx,i}$ is the transmission time of station $i$'s cyclic frame
- $T_{token}$ is the token-handling overhead per station
- $T_{prop,i}$ is the propagation and forwarding delay
- $T_{trans}$ is the time reserved for transient (acyclic) frames in that scan

At 1 Gbit/s the frame transmission time for an $L$-byte frame including preamble and inter-frame gap is:

$$T_{frame} = \frac{8\,(L + 8 + 12)}{10^{9}}\ \text{s}$$

**Example:** A frame of 100 bytes takes $T_{frame} = \dfrac{8 \times 120}{10^9} = 0.96\ \mu s$. With 32 stations, each contributing one frame and about 2 µs of stack/forwarding overhead, the cyclic portion is about $32 \times (0.96 + 2) \approx 95\ \mu s$. Adding a transient window gives a link scan of several hundred microseconds. [Inference: real values depend on hardware and configuration.]

#### Redundancy

- **Ring topology**: a single cable fault causes the network to reconfigure as a line. Recovery is automatic and typically fast (millisecond order). [Unverified: specific recovery time depends on device and settings.]
- **Master redundancy**: a standby master can take over control if the primary master fails.
- **Data loopback**: in ring topology, the "loopback function" keeps stations connected when a cable breaks.

#### Motion and Safety Options

- **SSCNET III/H** is separate from CC-Link IE Field, but CC-Link IE Field motion modules (for example, "Motion" profiles) provide synchronized multi-axis control by cyclic command exchange with a synchronization time base.
- **CC-Link IE Field Safety** is a safety communication layer (black channel) for safety I/O and controllers, with safety data carried inside cyclic frames protected by CRC, sequence, and timeout mechanisms. [Unverified: certified safety integrity levels depend on the certified product.]

### CC-Link IE Field Basic

**CC-Link IE Field Basic** is a lower-cost variant that runs on **standard 100BASE-TX Ethernet** hardware and general-purpose Ethernet controllers. It is aimed at small machines where a full 1 Gbit/s network is unnecessary.

- Uses standard Ethernet switches and cabling, without dedicated ASICs. [Unverified: performance is influenced by the quality and latency of the switches used.]
- Cyclic communication uses **UDP-based** frames (UDP port numbers defined by the specification), with a master that polls stations at a fixed cycle. [Unverified: verify port assignments against the CLPA specification.]
- Supports a limited number of stations (on the order of 64) and smaller cyclic data volumes than CC-Link IE Field.
- Provides an easy path for general-purpose PCs and low-cost controllers to become masters.

### CC-Link IE TSN

#### Overview

**CC-Link IE TSN**, first released in 2018, was the first industrial Ethernet protocol to incorporate the **IEEE 802.1 Time-Sensitive Networking** toolset. It targets converged networks in which control traffic, motion synchronization, and IT traffic coexist on one Ethernet infrastructure.

**Key characteristics**

- **Physical layer**: standard Ethernet, 100 Mbit/s or 1 Gbit/s; cabling and switches follow IEEE 802.3, and TSN-capable switches can be used in the topology.
- **Topologies**: line, star, ring, tree, and mixed configurations.
- **Time synchronization**: based on **IEEE 802.1AS** (generalized Precision Time Protocol, gPTP) so that all stations share a common time base for synchronized motion and I/O. [Unverified: profile details may differ from the generic gPTP profile.]
- **Scheduled traffic**: **IEEE 802.1Qbv** (time-aware shaper) reserves time windows for the cyclic real-time traffic. Some product descriptions mention using a master-controlled cyclic scheme in place of, or in combination with, gate schedules. [Unverified: consult the CLPA specification for the exact mechanism.]
- **Coexistence**: non-real-time traffic (TCP/IP, HTTP, OPC UA, MQTT) shares the network in the remaining time slots, with configurable bandwidth.
- **Standard Ethernet frames**: the cyclic communication uses Ethernet frames within the CC-Link IE TSN data link, with the protocol identified by an EtherType assigned to CC-Link IE. [Unverified: the exact EtherType value should be checked against the specification.]

#### Communication Structure

CC-Link IE TSN organizes traffic in a **communication cycle** divided into two parts:

| Part | Content |
| --- | --- |
| **Cyclic transmission** | Scheduled, deterministic exchange of link device data (RX, RY, RWr, RWw, and related areas) between master and stations |
| **Transient / general traffic** | Acyclic messages, engineering access, and standard Ethernet traffic (IP-based) |

```mermaid
sequenceDiagram
    participant M as Master Station
    participant S1 as Station 1
    participant S2 as Station 2
    participant SW as TSN Switch
    Note over M,S2: gPTP (IEEE 802.1AS) keeps clocks aligned
    Note over M,S2: Cycle n - scheduled window
    M->>S1: Cyclic output data
    S1-->>M: Cyclic input data
    M->>S2: Cyclic output data
    S2-->>M: Cyclic input data
    Note over M,S2: Open window - standard Ethernet, transient messages
    SW-->>M: IT traffic (TCP/IP, OPC UA)
```

#### Time-Aware Scheduling Concept

With IEEE 802.1Qbv, each egress port has a gate control list (GCL) that opens or closes queue gates at scheduled instants. If the cyclic window has duration $T_{RT}$ within a cycle of length $T_{cycle}$, the remaining bandwidth for other traffic is:

$$B_{other} = R \cdot \frac{T_{cycle} - T_{RT} - T_{guard}}{T_{cycle}}$$

where $R$ is the link rate and $T_{guard}$ is the guard band, which prevents a frame that started before the gate closing from overrunning into the scheduled window. The guard band must be at least the transmission time of a maximum-size frame, unless frame preemption (IEEE 802.1Qbu/802.3br) is used:

$$T_{guard} \ge \frac{8\,(1518 + 8 + 12)}{R}$$

**Example:** At $R = 100$ Mbit/s, a maximum-size frame takes $\dfrac{8 \times 1538}{10^8} \approx 123\ \mu s$, so the guard band alone consumes 123 µs per cycle without preemption. At $R = 1$ Gbit/s the same guard band is about 12.3 µs, one reason that gigabit links are preferred for short cycles.

#### Cycle Times and Performance

- Cycle times are configurable, with the fastest cycles in the range of tens to a few hundred microseconds on gigabit networks, and typical machine applications running at 0.5 ms to several ms. [Inference: exact minimum depends on station count, payload, and hardware.]
- Synchronization accuracy among stations is in the sub-microsecond range in typical TSN systems. [Unverified: figure depends on hardware timestamping support.]
- Bandwidth for IT traffic can be reserved without impacting real-time behavior, enabling data collection (for example, condition monitoring) in parallel with control.

#### Station Types and Profiles

The CLPA defines **profiles** so that devices of the same class behave consistently:

| Profile Class | Examples |
| --- | --- |
| Master / Local | PLCs, motion controllers, PCs |
| Remote I/O | Digital and analog I/O modules |
| Drive / Motion | Servo drives, inverters (motion profile with synchronized command and feedback values) |
| Safety | Safety I/O and controllers |
| Others | Vision, RFID, and process instruments |

Later CLPA work also defines a **CC-Link IE TSN Class A and Class B** distinction, describing the performance and functionality level of devices (Class B for standard devices and Class A for TSN-capable, high-precision devices with time-aware scheduling). [Unverified: class definitions should be confirmed with current CLPA documentation.]

#### Engineering and Device Description

- **CSP+ (CC-Link Partner Association Specification Plus)** files describe device parameters, I/O mapping, and profile data in a machine-readable format, analogous to GSDML or ESI files. Engineering tools import CSP+ files to configure cyclic mapping automatically.
- **GX Works3** and other vendor tools handle parameter setting, network topology, and diagnostics for Mitsubishi masters; third-party masters use their own tools.
- **CC-Link IE TSN Motion profile** supports synchronized motion with cyclic position, velocity, and torque command exchange. [Unverified: exact profile names and versions vary.]

### Comparison of Family Members

| Feature | CC-Link | CC-Link IE Field | CC-Link IE Field Basic | CC-Link IE TSN |
| --- | --- | --- | --- | --- |
| Physical layer | RS-485 | 1000BASE-T | 100BASE-TX | 100BASE-TX / 1000BASE-T |
| Maximum speed | 10 Mbit/s | 1 Gbit/s | 100 Mbit/s | 1 Gbit/s |
| Access method | Master polling | Token passing | Master polling over UDP | Scheduled cyclic plus TSN |
| Topology | Bus | Line, star, ring | Star / line via switches | Line, star, ring, tree |
| Time sync | Not defined | Time base for motion (device specific) | Not defined | IEEE 802.1AS |
| Coexistence with IT traffic | No | Limited (transient channel) | Standard Ethernet | Full, TSN-managed |
| Typical station count | 64 | Up to 254 | About 64 | Large, topology dependent |

### Comparison with Other Industrial Ethernet Protocols

| Aspect | CC-Link IE TSN | PROFINET | EtherNet/IP | EtherCAT | SERCOS III |
| --- | --- | --- | --- | --- | --- |
| Real-time mechanism | TSN-based scheduling and cyclic protocol | RT / IRT / TSN | CIP over UDP, CIP Sync | On-the-fly processing | MDT/AT telegrams |
| TSN alignment | Native | Adopting | Adopting | Not TSN-based (gateway) | Not TSN-based |
| Data model | Link devices, CSP+ profiles | GSDML, IO data | CIP objects, EDS | CoE, ESI | IDNs |
| Main region | Asia, growing globally | Europe, global | Americas, global | Global | Europe, global |

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Station not recognized (fieldbus) | Wrong cable, missing terminator, duplicate station number | Check station numbers, terminators, and cable type |
| Data errors on CC-Link fieldbus | Noise, over-length cable, shield grounding | Verify shielding, lower the rate, check cable length limits |
| Station drops from CC-Link IE Field | Cable/connector fault, link speed mismatch | Check link LEDs, cable category, port status |
| Ring shows a break | Cable or port failure in a ring | Use master diagnostics to locate the disconnected segment |
| CC-Link IE TSN cycle overrun | Cycle time too short for station count and payload | Lengthen the cycle time, check schedule, reduce payload |
| Time sync alarm | gPTP problems, non-TSN switch in path | Confirm all switches support required TSN features, check grandmaster |
| Cyclic data mismatch | CSP+ file version differs from device firmware | Update the CSP+ file, re-import, and verify the mapping |

**Diagnostic tools**

- **Engineering software** network monitors (topology display, per-station error counters, link status).
- **Wireshark** dissectors for CC-Link IE frames (availability varies by version). [Unverified.]
- **TSN analyzers** for gPTP offset, queue behavior, and gate timing.
- **Station LEDs**: RUN, ERR, L ER (link error), and per-port link/activity LEDs.

**Example (typical CC-Link IE Field configuration flow):**

1. Set the master station's network number, station number, and mode in the engineering tool.
2. Add stations to the network configuration by selecting them from the CSP+ catalog.
3. Assign link device ranges (RX/RY/RWr/RWw) for each station.
4. Write parameters to the master and reset the CPU.
5. Confirm all stations are in data-link status and check for error counters.

### Migration and Design Guidance

**Key Points**

- Choose **CC-Link IE TSN** for new designs where IT/OT convergence, synchronized motion, or multi-vendor TSN infrastructure is required.
- Use **CC-Link IE Field** where existing gigabit installations and Mitsubishi ecosystems are already established.
- Use **CC-Link IE Field Basic** for cost-sensitive small machines using commodity Ethernet hardware.
- Keep **CC-Link fieldbus** for retrofits and simple I/O, and bridge to Ethernet-level networks through gateways.
- For TSN, choose switches that fully implement the required IEEE 802.1 features (802.1AS, 802.1Qbv, and optionally 802.1Qbu/802.3br). A non-TSN switch in the real-time path can undermine determinism.
- Use gigabit links where short cycles are needed, because the maximum-frame guard band is ten times shorter than at 100 Mbit/s.
- Maintain consistent CSP+ file versions across engineering workstations and device firmware revisions.
- Specific capacities, timing figures, and station limits vary by product and specification version; verify them against CLPA specifications and vendor manuals.

**Conclusion**

The CC-Link family covers the full range from RS-485 fieldbus devices to gigabit and TSN-enabled Ethernet. All generations share the link device memory model (RX, RY, RWr, RWw) and profile-driven interoperability, while the Ethernet generations add higher bandwidth, redundancy, safety, and motion capabilities. CC-Link IE TSN brings IEEE 802.1 time synchronization and scheduled traffic to the family so that deterministic control and open IT communication can share one network.

**Related Topics**

- CC-Link IE TSN Class A and Class B device requirements
- IEEE 802.1AS (gPTP) and 802.1Qbv time-aware shaper configuration
- CSP+ device description file structure
- CC-Link IE Field Safety and safety protocol design
- CC-Link IE TSN Motion profile and synchronized multi-axis control
- Link device memory mapping and cyclic data design
- Gateways between CC-Link and PROFINET, EtherNet/IP, or OPC UA
- TSN switch selection and network engineering
- CLPA conformance testing and certification
- OPC UA over TSN and the convergence of field-level protocols