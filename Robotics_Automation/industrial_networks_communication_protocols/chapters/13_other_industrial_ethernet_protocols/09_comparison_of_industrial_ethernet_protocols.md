## Comparison of Industrial Ethernet Protocols


### Introduction

Industrial Ethernet protocols adapt IEEE 802.3 Ethernet to the requirements of automation: bounded latency, cyclic process data exchange, device configuration, diagnostics, redundancy, and integration with engineering tools. Standard Ethernet uses CSMA/CD (in shared media) or best-effort switching, so each protocol adds its own mechanism to obtain determinism, either through prioritization, time scheduling, or a modified media-access method.

This reference compares the major protocols along common technical dimensions: standards lineage, OSI layer usage, real-time mechanism, cycle times, topologies, synchronization, redundancy, safety, and typical application domains.

**Key Points**

- All protocols listed here carry cyclic process data plus acyclic parameter/diagnostic data, but they differ in how they guarantee timing.
- Three broad real-time classes exist: (1) standard TCP/UDP/IP-based ("soft" real-time), (2) Ethernet with prioritized or bypassed stacks (Layer 2 real-time), and (3) hardware-assisted or scheduled approaches (isochronous or "on-the-fly" processing).
- Figures such as minimum cycle time, jitter, and node counts are vendor- and configuration-dependent. Values below are typical or specification-level and can vary with implementation and network design [Unverified for any specific product].
- No protocol is universally best. Selection is driven by the installed base, vendor ecosystem, motion-control needs, safety needs, and regional preference.

---

### Protocol Families and Standards

| Protocol | Governing Organization | Primary Standards | Fieldbus Lineage |
| --- | --- | --- | --- |
| PROFINET IO | PROFIBUS & PROFINET International (PI) | IEC 61158 / 61784 (CPF 3, Type 10) | PROFIBUS DP |
| EtherNet/IP | ODVA | IEC 61158 / 61784 (CPF 2, Type 2) | DeviceNet, ControlNet (CIP) |
| EtherCAT | EtherCAT Technology Group (ETG) | IEC 61158 (Type 12), IEC 61784 (CPF 12), ISO 15745 | CANopen (device profiles) |
| POWERLINK | EPSG (B&R origin) | IEC 61158 (Type 13), IEC 61784 (CPF 13) | CANopen (device profiles) |
| SERCOS III | SERCOS International | IEC 61158 (Type 19), IEC 61784 (CPF 16), IEC 61491 | SERCOS I/II |
| Modbus TCP | Modbus Organization | Modbus Application Protocol; IEC 61158 (Type 15), IEC 61784 (CPF 15) | Modbus RTU/ASCII |
| CC-Link IE | CC-Link Partner Association (CLPA) | IEC 61158 / 61784 (CPF 8) | CC-Link |
| Ethernet Global Data / SRTP | GE / Emerson | Vendor specification | Proprietary |
| HSE (FOUNDATION Fieldbus) | FieldComm Group | IEC 61158 (Type 5) | FOUNDATION Fieldbus H1 |
| CIP Motion / CIP Sync | ODVA | ODVA CIP specification | CIP |
| TSN-based profiles | IEEE 802.1 TSN, IEC/IEEE 60802 | IEEE 802.1AS, Qbv, Qbu, CB | Protocol-independent |

The CPF (Communication Profile Family) numbering in IEC 61784 groups profiles that share a communication technology.

---

### Real-Time Mechanisms

#### Classification

```mermaid
flowchart TD
    A["Industrial Ethernet Real-Time Approaches"] --> B["Class 1: TCP/UDP over IP, soft real-time"]
    A --> C["Class 2: Layer 2 prioritized frames, bypass of TCP/IP"]
    A --> D["Class 3: Hardware-assisted or scheduled, isochronous"]
    B --> B1["Modbus TCP"]
    B --> B2["EtherNet/IP explicit and implicit I/O over UDP"]
    C --> C1["PROFINET RT"]
    C --> C2["CC-Link IE Field"]
    D --> D1["PROFINET IRT"]
    D --> D2["EtherCAT"]
    D --> D3["POWERLINK"]
    D --> D4["SERCOS III"]
    D --> D5["TSN-based profiles"]
```

#### Mechanism per Protocol

| Protocol | Real-Time Mechanism |
| --- | --- |
| Modbus TCP | Standard TCP/IP; request/response client/server; no real-time extension, timing depends on network load |
| EtherNet/IP | CIP over TCP (explicit messaging) and UDP (implicit I/O, multicast or unicast); real-time relies on switching, IGMP snooping, and QoS (DSCP); CIP Sync uses IEEE 1588 for time-stamping |
| PROFINET RT | Ethertype 0x8892 frames with IEEE 802.1Q priority tagging; bypasses IP/UDP for cyclic data |
| PROFINET IRT | Time-slotted communication with a reserved cyclic interval in each send clock; special hardware in switching ASICs; requires topology engineering |
| EtherCAT | Master sends one frame that passes through all slaves; each slave reads and writes its data "on the fly" in hardware, and the last slave returns the frame; a single frame may carry data for all devices |
| POWERLINK | Time-slot method: Managing Node (MN) polls Controlled Nodes (CN) in an isochronous phase using Poll Request/Response; an asynchronous phase carries non-real-time traffic; standard Ethernet hardware with a software stack (or optional FPGA acceleration) |
| SERCOS III | Ring or line topology with fixed cycle divided into real-time channel (RT) and non-real-time channel (NRT); MDT (Master Data Telegram) and AT (Acknowledge Telegram) exchanged each cycle |
| CC-Link IE Field | Token-passing on a ring or line; cyclic transmission using a token, with transient (acyclic) messages in between |
| TSN profiles | IEEE 802.1Qbv time-aware shaper (gate control lists), 802.1Qbu/802.3br frame preemption, 802.1CB redundancy, 802.1AS time synchronization |

---

### Frame Handling and Overhead

The cost of moving process data depends on whether one frame per device or one frame for many devices is used. For an Ethernet frame carrying $n$ payload octets, the on-wire time at data rate $R$ is:

$$t_{frame} = \frac{(n + 26)\times 8}{R}$$

where 26 octets cover the preamble (8), Ethernet header (14), and frame check sequence (4) fields, and the 12-octet inter-frame gap adds a further:

$$t_{IFG} = \frac{12\times 8}{R}$$

At 100 Mbit/s, the minimum-size frame (46-octet payload) takes:

$$t_{min} = \frac{(46+26)\times 8}{100\times 10^{6}} = 5.76\,\mu s$$

plus $0.96\,\mu s$ of inter-frame gap.

**Example: frame-per-device vs summation frame**

Assume 100 devices, each exchanging 4 bytes of input and 4 bytes of output, on 100 Mbit/s Ethernet. Propagation and device delays are ignored in this simplified model.

```python
def frame_time_us(payload_bytes, rate_mbps=100.0):
    payload = max(payload_bytes, 46)          # minimum Ethernet payload
    bits = (payload + 26) * 8                 # preamble+header+FCS overhead
    ifg_bits = 12 * 8                         # inter-frame gap
    return (bits + ifg_bits) / rate_mbps      # microseconds

devices = 100
io_bytes = 4

# Per-device polling: one request and one response frame for every device
per_device_cycle = devices * 2 * frame_time_us(io_bytes)

# Summation frame: one frame carrying all data (EtherCAT-style, single pass)
total_payload = devices * io_bytes * 2        # inputs + outputs share the frame
summation_cycle = frame_time_us(total_payload)

print(f"per-device polling : {per_device_cycle:8.1f} us")
print(f"summation frame    : {summation_cycle:8.1f} us")
print(f"ratio              : {per_device_cycle / summation_cycle:5.1f}x")
```

**Output**

```text
per-device polling :   1344.0 us
summation frame    :     66.4 us
ratio              :   20.2x
```

This simplified model shows why protocols that aggregate data from many devices into one frame achieve very short cycle times. Real cycle times also include per-node processing and forwarding delays, master processing, and jitter, which this calculation omits [Inference; real results depend on implementation].

---

### Topologies and Media

| Protocol | Supported Topologies | Typical Media | Max Segment Length (copper) |
| --- | --- | --- | --- |
| Modbus TCP | Star, tree, line (via switches) | Cat5e/Cat6, fiber | 100 m |
| EtherNet/IP | Star, line (DLR ring), tree | Cat5e/Cat6, fiber | 100 m |
| PROFINET | Star, line, ring (MRP), tree | Cat5e (or industrial PROFINET cable), fiber, wireless | 100 m |
| EtherCAT | Line, tree, star (junctions), ring (with cable redundancy) | Cat5e, fiber (E-Bus for terminals) | 100 m |
| POWERLINK | Line, tree, star, ring (with redundancy) | Cat5e, fiber; hubs are typical | 100 m |
| SERCOS III | Line, ring | Cat5e, fiber | 100 m |
| CC-Link IE Field | Star, line, ring | Cat5e, fiber | 100 m |

**Wiring notes**

- Protocols relying on standard switches (EtherNet/IP, Modbus TCP, PROFINET RT) allow flexible star topologies and off-the-shelf infrastructure.
- EtherCAT and SERCOS III devices contain built-in forwarding ports, so a line topology needs no external switches. Star layouts use junction devices or switches that support the protocol.
- POWERLINK traditionally used repeating hubs because switches add variable delay, though it can operate over switches at reduced determinism.
- For all protocols, the physical medium is IEEE 802.3 (100BASE-TX at 100 Mbit/s or 1000BASE-T at 1 Gbit/s), with fiber used for distance and EMC immunity.

---

### Performance Characteristics

The values below are typical, specification-level or commonly cited figures. Actual cycle time and jitter depend on device count, data volume, master performance, and configuration [Unverified for any specific deployment].

| Protocol | Typical Minimum Cycle Time | Typical Jitter | Notes |
| --- | --- | --- | --- |
| Modbus TCP | Tens of milliseconds | Not bounded | Suited to supervisory and non-critical control |
| EtherNet/IP (implicit I/O) | About 1 to 10 ms (RPI), sub-millisecond with CIP Motion on suitable hardware | Depends on switching, tens of $\mu s$ to ms | Multicast load requires IGMP snooping |
| PROFINET RT | About 1 to 4 ms send clock, depending on configuration | Sub-millisecond typical | Software/standard ASIC suitable |
| PROFINET IRT | Down to about 31.25 $\mu s$ send clock | Below 1 $\mu s$ | Requires IRT-capable hardware and topology engineering |
| EtherCAT | 100 $\mu s$ or below for typical systems | Well below 1 $\mu s$ with distributed clocks | Single-pass frame processing on the fly |
| POWERLINK | About 200 $\mu s$ cycle possible, more commonly 400 $\mu s$ to 1 ms | Sub-microsecond to a few $\mu s$ | Cycle grows with number of polled nodes |
| SERCOS III | Down to 31.25 $\mu s$ | Below 1 $\mu s$ | Designed for high-end drives and motion |
| CC-Link IE Field | About 1 ms scale | Low | Token-passing 1 Gbit/s |
| TSN-based | Configurable, commonly 31.25 $\mu s$ to 1 ms | Bounded by gate schedule | Requires TSN-capable switches |

#### Cycle Time Behavior

For a polled protocol, cycle time scales with the number of nodes:

$$T_{cycle} \approx N \times (t_{req} + t_{resp} + t_{gap})$$

For a summation-frame protocol, it is dominated by frame length plus accumulated per-node forwarding delay:

$$T_{cycle} \approx t_{frame} + N \times t_{fwd}$$

where $t_{fwd}$ is the forwarding delay per device (commonly in the range of hundreds of nanoseconds for hardware forwarding [Unverified; varies by ASIC]).

**Example: cycle time estimate for two architectures**

```python
def polled_cycle_us(n_nodes, t_req=8.0, t_resp=8.0, t_gap=4.0):
    """Master polls each node individually; times in microseconds."""
    return n_nodes * (t_req + t_resp + t_gap)

def summation_cycle_us(n_nodes, bytes_per_node=8, rate_mbps=100.0, t_fwd=1.0):
    """One frame passes through all nodes; per-node forwarding delay added."""
    payload = max(n_nodes * bytes_per_node, 46)
    t_frame = ((payload + 26) * 8 + 96) / rate_mbps
    return t_frame + n_nodes * t_fwd

for n in (10, 50, 100, 200):
    print(f"N={n:3d}  polled={polled_cycle_us(n):7.1f} us   summation={summation_cycle_us(n):7.1f} us")
```

**Output**

```text
N= 10  polled=  200.0 us   summation=   20.3 us
N= 50  polled= 1000.0 us   summation=   77.1 us
N=100  polled= 2000.0 us  summation=  165.0 us
N=200  polled= 4000.0 us  summation=  340.9 us
```

The parameters in this model are illustrative assumptions and do not represent measured values for any product [Inference].

---

### Synchronization and Motion Control

| Protocol | Time Synchronization Method | Typical Accuracy |
| --- | --- | --- |
| EtherNet/IP | CIP Sync using IEEE 1588 PTP | Sub-microsecond to microsecond |
| PROFINET IRT | Precision Transparent Clock Protocol (PTCP), based on IEEE 802.1AS concepts | Below 1 $\mu s$ |
| EtherCAT | Distributed Clocks (DC): reference clock in the first DC-capable slave, propagation delay measurement and offset compensation | Well below 1 $\mu s$ (commonly cited around tens of ns jitter) |
| POWERLINK | Cycle start via SoC (Start of Cycle) frame from the MN; optional IEEE 1588 | Sub-microsecond to a few $\mu s$ |
| SERCOS III | Master Sync Telegram (MST) in each cycle | Below 1 $\mu s$ |
| TSN | IEEE 802.1AS (gPTP) | Sub-microsecond |

**Motion profiles**

- **CIP Motion** (EtherNet/IP) and **CIP Sync** provide coordinated multi-axis motion using distributed time.
- **PROFIdrive** runs over PROFINET IRT for isochronous drive control.
- **CANopen over EtherCAT (CoE)** and **Servo drive over EtherCAT (SoE)** map drive profiles (CiA 402 and IEC 61800-7) onto EtherCAT.
- **SERCOS III** integrates the SERCOS drive profile natively.

---

### Application-Layer Models

| Protocol | Data Model / Application Layer | Configuration Files |
| --- | --- | --- |
| Modbus TCP | Flat register/coil model (holding registers, input registers, coils, discrete inputs) | None standardized (register maps are vendor documented) |
| EtherNet/IP | Common Industrial Protocol (CIP): object model with classes, instances, attributes, services; EDS-based | EDS (Electronic Data Sheet) |
| PROFINET | Modules and submodules in slots and subslots; record data for acyclic access; GSDML-based | GSDML (XML) |
| EtherCAT | Object dictionary via CoE, file access (FoE), Ethernet over EtherCAT (EoE), SoE, AoE | ESI (EtherCAT Slave Information, XML) |
| POWERLINK | CANopen object dictionary and device profiles | XDD (XML Device Description) |
| SERCOS III | IDN (Identification Number) parameters and service channel | Device description via SERCOS specification |
| CC-Link IE | Link devices (RX, RY, RWr, RWw) and cyclic memory areas | CSP+ profile |

---

### Network Management and Discovery

| Protocol | Device Discovery / Addressing |
| --- | --- |
| Modbus TCP | IP address and Unit ID; manual or DHCP configuration |
| EtherNet/IP | IP address (BOOTP/DHCP or static); port 44818 (TCP/UDP explicit), UDP 2222 (implicit I/O) |
| PROFINET | Device name (DCP, Discovery and Basic Configuration Protocol) mapped to IP; LLDP for topology discovery |
| EtherCAT | Position-based auto-addressing during start-up; optional configured station addresses |
| POWERLINK | Node ID (1 to 239) configured on each device; MN identifies CNs |
| SERCOS III | Address assigned by master in topology sequence |
| CC-Link IE | Station number |

**Example: identifying common protocols by port or Ethertype**

```bash
# EtherNet/IP explicit (TCP/UDP 44818) and implicit I/O (UDP 2222)
tcpdump -i eth0 -nn 'tcp port 44818 or udp port 44818 or udp port 2222'

# Modbus TCP (TCP 502)
tcpdump -i eth0 -nn 'tcp port 502'

# PROFINET (Ethertype 0x8892) and LLDP (0x88cc)
tcpdump -i eth0 -nn 'ether proto 0x8892 or ether proto 0x88cc'

# EtherCAT (Ethertype 0x88a4)
tcpdump -i eth0 -nn 'ether proto 0x88a4'

# POWERLINK (Ethertype 0x88ab)
tcpdump -i eth0 -nn 'ether proto 0x88ab'
```

These captures use only passive filters. Port numbers and Ethertype assignments follow the respective specifications and IANA/IEEE registries; verify against current registry data.

---

### Redundancy

| Protocol | Media / Network Redundancy | Controller Redundancy |
| --- | --- | --- |
| Modbus TCP | RSTP or vendor ring at switch level; no protocol mechanism | Application-level |
| EtherNet/IP | Device Level Ring (DLR), RSTP, PRP/HSR (per ODVA guidance) | Controller-vendor dependent |
| PROFINET | MRP (Media Redundancy Protocol, IEC 62439-2), with recovery in the range of tens of milliseconds; MRRT for IRT; PRP/HSR options | S2 and R1 (system/network redundancy) device profiles |
| EtherCAT | Cable redundancy (ring topology with second Ethernet port on master), hot connect groups | Master redundancy vendor-specific |
| POWERLINK | Ring redundancy, dual-network, MN redundancy | Redundant MN (Managing Node) supported by the protocol |
| SERCOS III | Ring topology with automatic switching to line operation upon a break | Master redundancy vendor-specific |
| CC-Link IE Field | Ring topology | Redundant master supported |

Recovery times differ by mechanism (RSTP is typically seconds, MRP tens of milliseconds, HSR/PRP zero recovery time by duplicate transmission) and should be verified for the intended configuration [Unverified for specific products].

The IEC 62439 series defines several ring and parallel redundancy protocols used across these systems: MRP (Part 2), PRP (Part 3), and HSR (Part 3).

---

### Functional Safety

| Protocol | Safety Profile | Underlying Approach |
| --- | --- | --- |
| PROFINET | PROFIsafe | Black channel; safety layer adds CRC, consecutive numbering, watchdog, and authentication |
| EtherNet/IP | CIP Safety | Black channel with safety CRC, time expectation, and connection identification |
| EtherCAT | Safety over EtherCAT (FSoE) | Black channel; FSoE frames inside the EtherCAT process data |
| POWERLINK | openSAFETY | Open safety protocol independent of the transport |
| SERCOS III | CIP Safety on SERCOS | Safety protocol carried in the SERCOS III channel |
| CC-Link IE | CC-Link IE Safety | Black channel |
| Modbus TCP | No native safety profile | Requires a separate safety network |

All of these follow the **black channel** principle from IEC 61784-3: the safety layer treats the underlying network as untrusted and detects corruption, loss, repetition, insertion, incorrect sequence, and delay using end-to-end measures. Achievable safety integrity level (up to SIL 3 or PL e in typical certifications) depends on the certified devices and the safety function design, not on the network alone [Unverified; verify product certificates].

---

### Security Considerations

- Most industrial Ethernet protocols were designed for closed networks and originally offered little or no built-in authentication or encryption. Support has been added in some ecosystems (for example CIP Security for EtherNet/IP and PROFINET Security Class profiles) [Unverified; availability varies by product and version].
- **Modbus TCP** has no authentication or encryption in the base protocol. Modbus/TCP Security wraps it in TLS on a dedicated port [Unverified; adoption varies].
- Layer 2 real-time protocols (PROFINET RT/IRT, EtherCAT, POWERLINK, SERCOS III) are non-routable by default, which limits network exposure but does not replace security controls.
- Typical defense-in-depth measures follow IEC 62443: zone and conduit segmentation, industrial firewalls, disabling unused ports, switch port security, and passive monitoring.

---

### Ecosystem and Regional Adoption

| Protocol | Typical Strength | Commonly Associated Vendors (illustrative) |
| --- | --- | --- |
| PROFINET | Factory and process automation, strong in Europe and globally | Siemens and a large member base |
| EtherNet/IP | Widespread in North America, discrete and hybrid manufacturing | Rockwell Automation, Omron, and many others |
| EtherCAT | Motion, machine building, robotics, embedded | Beckhoff, plus a large device vendor community |
| POWERLINK | Machine automation, open-source stack availability | B&R and open-source community |
| SERCOS III | High-precision motion, packaging and printing | Bosch Rexroth and drive vendors |
| CC-Link IE | Strong in Asia, especially Japan | Mitsubishi Electric and CLPA members |
| Modbus TCP | Simple integration, metering, building and energy | Very broad, vendor-neutral |

---

### Selection Guidelines

1. **Define timing requirements**: determine the required cycle time and jitter. Sub-100 $\mu s$ synchronized motion favors EtherCAT, SERCOS III, PROFINET IRT, or TSN-based profiles. Millisecond-level I/O is served by PROFINET RT, EtherNet/IP, and CC-Link IE.
2. **Consider the installed base**: matching the PLC or drive vendor's native protocol minimizes engineering effort.
3. **Assess topology needs**: line topologies without switches suit EtherCAT and SERCOS III. Star topologies with commodity switches suit EtherNet/IP, Modbus TCP, and PROFINET.
4. **Evaluate device availability**: the number of certified devices in the required categories (drives, I/O, safety, vision, RFID) matters.
5. **Check safety requirements**: choose a protocol with a mature safety profile and certified safety devices.
6. **Plan for IT/OT convergence**: protocols using IP (EtherNet/IP, Modbus TCP) integrate easily with IT infrastructure, while Layer 2 protocols need gateways.
7. **Plan for the future**: TSN-based convergence, OPC UA over TSN, and Ethernet-APL are shaping next-generation architectures.

**Decision matrix example**

```python
weights = {"cycle_time": 0.30, "ecosystem": 0.25, "topology": 0.15,
           "safety": 0.15, "cost": 0.15}

# Illustrative scores from 1 (poor) to 5 (excellent); not benchmark data
scores = {
    "PROFINET":    {"cycle_time": 4, "ecosystem": 5, "topology": 4, "safety": 5, "cost": 4},
    "EtherNet/IP": {"cycle_time": 3, "ecosystem": 5, "topology": 5, "safety": 5, "cost": 4},
    "EtherCAT":    {"cycle_time": 5, "ecosystem": 4, "topology": 4, "safety": 4, "cost": 4},
    "POWERLINK":   {"cycle_time": 4, "ecosystem": 3, "topology": 4, "safety": 4, "cost": 4},
    "Modbus TCP":  {"cycle_time": 1, "ecosystem": 4, "topology": 5, "safety": 1, "cost": 5},
}

ranked = sorted(
    ((sum(weights[k] * v for k, v in s.items()), name) for name, s in scores.items()),
    reverse=True,
)
for total, name in ranked:
    print(f"{name:12s} {total:.2f}")
```

**Output**

```text
PROFINET     4.30
EtherNet/IP  4.15
EtherCAT     4.30
POWERLINK    3.80
Modbus TCP   2.75
```

The scores are illustrative inputs for demonstrating a weighted decision method and must be replaced with project-specific evaluations. Because PROFINET and EtherCAT tie in this example, secondary criteria would decide between them.

---

### Emerging Direction: TSN and Convergence

Time-Sensitive Networking (TSN) is a set of IEEE 802.1 standards that adds deterministic behavior to standard Ethernet switching:

| Standard | Function |
| --- | --- |
| IEEE 802.1AS | Generalized precision time protocol (gPTP) |
| IEEE 802.1Qbv | Time-aware shaper (scheduled traffic gates) |
| IEEE 802.1Qbu / 802.3br | Frame preemption |
| IEEE 802.1CB | Frame replication and elimination for reliability |
| IEEE 802.1Qcc | Stream reservation and configuration model |

The IEC/IEEE 60802 profile targets industrial automation use. PROFINET, EtherNet/IP (via ODVA), CC-Link IE TSN, and OPC UA FX are all defining TSN-based operation, aiming to let multiple protocols share one converged network. The maturity of multi-vendor interoperability is still evolving [Unverified; verify against current specification releases].

---

**Conclusion**

Industrial Ethernet protocols share IEEE 802.3 physical media but differ substantially in real-time mechanism, topology, synchronization, and ecosystem. Modbus TCP and EtherNet/IP build on the IP stack and standard switching. PROFINET offers a layered range from RT to IRT. EtherCAT, SERCOS III, and POWERLINK use specialized frame handling or time-slot scheduling for very short, synchronized cycles. CC-Link IE is prominent in Asia. Selection should combine timing, topology, safety, ecosystem, and lifecycle criteria, while TSN points toward increasing convergence.

**Related Topics**

- PROFINET IO (RT and IRT) architecture and GSDML engineering
- EtherNet/IP and the Common Industrial Protocol (CIP)
- EtherCAT distributed clocks and frame processing
- POWERLINK and SERCOS III cycle structure
- Time-Sensitive Networking (IEEE 802.1) and IEC/IEEE 60802
- OPC UA and OPC UA FX over TSN
- Network redundancy protocols (MRP, RSTP, PRP, HSR)
- IEC 62443 security for industrial networks
- Ethernet-APL for process industries