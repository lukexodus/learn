## EtherNet/IP and CC-Link IE over TSN


### Overview

EtherNet/IP (managed by ODVA) and CC-Link IE TSN (managed by the CC-Link Partner Association, CLPA) are two industrial Ethernet protocol families that use Time-Sensitive Networking (TSN) for deterministic delivery on standard Ethernet. They take different routes:

- **EtherNet/IP** is layered. The Common Industrial Protocol (CIP) application layer runs over standard Ethernet and TCP/UDP/IP, and TSN is being added underneath as a new deterministic data-link option without changing the CIP object model.
- **CC-Link IE TSN** was designed with TSN from the start. It defines its own cyclic time-slot structure directly on IEEE 802.1 mechanisms and adds a device and switch certification scheme.

**Key Points**

- Both protocols keep their application layers (CIP objects for EtherNet/IP; cyclic/transient services for CC-Link IE TSN) and change only how time-critical frames are scheduled and delivered.
- Both depend on time synchronization (IEEE 802.1AS) and on the Time-Aware Shaper (IEEE 802.1Qbv) for protected transmission windows.
- Their maturity differs. CC-Link IE TSN has had a complete specification and certified products for several years, while the EtherNet/IP TSN extensions have been positioned as a staged, backward-compatible evolution. The current normative status should be checked with ODVA [Unverified].
- CC-Link IE TSN Plus products can carry EtherNet/IP connections on a CC-Link IE TSN network, so the two can coexist on one physical infrastructure.

### TSN Foundations Refresher

- **IEEE 802.1AS (gPTP):** a Precision Time Protocol profile that gives all bridges and end stations a common time base.
- **IEEE 802.1Qbv (Time-Aware Shaper, TAS):** per-egress-port gates on the traffic-class queues, opened and closed by a periodic Gate Control List (GCL).
- **IEEE 802.1Qbu / 802.3br (frame preemption):** lets a high-priority frame interrupt a lower-priority one, shrinking the guard band.
- **IEEE 802.1Qcc:** defines centralized configuration roles. A CUC (user configuration) states stream requirements and a CNC (network configuration) computes and installs schedules.
- **IEEE 802.1Qci:** per-stream filtering and policing.
- **IEEE 802.1CB (FRER):** seamless redundancy by replicating frames over disjoint paths.
- **IEEE 802.1AB (LLDP):** neighbor discovery, used by configuration entities to learn the topology.

### Converged Network Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="800" height="440" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">EtherNet/IP and CC-Link IE over TSN Converged Network (svg_diagram)</text>
<rect x="300" y="40" width="200" height="44" rx="6" fill="#e8f0fe" stroke="#1a56b0" stroke-width="1.5" />
<text x="400" y="59" text-anchor="middle" fill="#111111" font-weight="bold">gPTP Grandmaster</text>
<text x="400" y="75" text-anchor="middle" fill="#111111">IEEE 802.1AS time base</text>
<rect x="560" y="40" width="210" height="44" rx="6" fill="#e8f0fe" stroke="#1a56b0" stroke-width="1.5" />
<text x="665" y="59" text-anchor="middle" fill="#111111" font-weight="bold">CNC / Schedule Authority</text>
<text x="665" y="75" text-anchor="middle" fill="#111111">Topology, GCL, stream setup</text>
<rect x="300" y="130" width="200" height="44" rx="6" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="400" y="149" text-anchor="middle" fill="#111111" font-weight="bold">Core TSN Bridge</text>
<text x="400" y="165" text-anchor="middle" fill="#111111">TAS, 802.1Qci, LLDP</text>
<line x1="400" y1="84" x2="400" y2="130" stroke="#1a56b0" stroke-width="1.5" />
<text x="410" y="112" fill="#1a56b0">gPTP</text>
<line x1="600" y1="84" x2="480" y2="130" stroke="#1a56b0" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="560" y="116" fill="#1a56b0">config</text>
<rect x="70" y="215" width="200" height="44" rx="6" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="170" y="234" text-anchor="middle" fill="#111111" font-weight="bold">Edge Bridge (EtherNet/IP zone)</text>
<text x="170" y="250" text-anchor="middle" fill="#111111">PCP/DSCP classification + TAS</text>
<rect x="530" y="215" width="200" height="44" rx="6" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="630" y="234" text-anchor="middle" fill="#111111" font-weight="bold">Class B Switch (CC-Link IE TSN)</text>
<text x="630" y="250" text-anchor="middle" fill="#111111">802.1Qbv time slots</text>
<line x1="350" y1="174" x2="190" y2="215" stroke="#333333" stroke-width="2" />
<line x1="450" y1="174" x2="610" y2="215" stroke="#333333" stroke-width="2" />
<rect x="20" y="320" width="150" height="46" rx="6" fill="#e6f4ea" stroke="#1e7a34" stroke-width="1.5" />
<text x="95" y="340" text-anchor="middle" fill="#111111" font-weight="bold">EtherNet/IP Scanner</text>
<text x="95" y="356" text-anchor="middle" fill="#111111">Class 1 I/O originator</text>
<rect x="185" y="320" width="150" height="46" rx="6" fill="#e6f4ea" stroke="#1e7a34" stroke-width="1.5" />
<text x="260" y="340" text-anchor="middle" fill="#111111" font-weight="bold">EtherNet/IP Adapter</text>
<text x="260" y="356" text-anchor="middle" fill="#111111">Drive / I/O (CIP Motion)</text>
<line x1="120" y1="259" x2="95" y2="320" stroke="#333333" stroke-width="2" />
<line x1="220" y1="259" x2="260" y2="320" stroke="#333333" stroke-width="2" />
<rect x="465" y="320" width="150" height="46" rx="6" fill="#e6f4ea" stroke="#1e7a34" stroke-width="1.5" />
<text x="540" y="340" text-anchor="middle" fill="#111111" font-weight="bold">CC-Link IE TSN Master</text>
<text x="540" y="356" text-anchor="middle" fill="#111111">Cyclic + transient</text>
<rect x="630" y="320" width="150" height="46" rx="6" fill="#e6f4ea" stroke="#1e7a34" stroke-width="1.5" />
<text x="705" y="340" text-anchor="middle" fill="#111111" font-weight="bold">CC-Link IE TSN Slave</text>
<text x="705" y="356" text-anchor="middle" fill="#111111">Class B remote station</text>
<line x1="580" y1="259" x2="540" y2="320" stroke="#333333" stroke-width="2" />
<line x1="680" y1="259" x2="705" y2="320" stroke="#333333" stroke-width="2" />
<rect x="300" y="385" width="200" height="40" rx="6" fill="#f3f3f3" stroke="#666666" stroke-width="1.5" />
<text x="400" y="403" text-anchor="middle" fill="#111111" font-weight="bold">IT/OT Traffic</text>
<text x="400" y="418" text-anchor="middle" fill="#111111">OPC UA, MQTT, HTTP (best effort)</text>
<line x1="400" y1="174" x2="400" y2="385" stroke="#666666" stroke-width="2" stroke-dasharray="6,4" />
</svg>

### EtherNet/IP over TSN

#### CIP and EtherNet/IP Refresher

EtherNet/IP carries CIP over unmodified standard Ethernet and TCP/IP. CIP is a media-independent application layer that addresses everything through an object model of classes, instances and attributes. Two messaging types matter for real-time design:

- **Explicit messaging** is request/response over TCP (port 44818), used for configuration, diagnostics and connection establishment (for example, Forward_Open).
- **Implicit (Class 1) I/O messaging** is producer/consumer cyclic data over UDP (port 2222), often multicast. The **Requested Packet Interval (RPI)** sets how often each connection produces data.

CIP Sync uses IEEE 1588 for time distribution, CIP Motion builds on it for coordinated axes, and CIP Safety and CIP Security are separate extensions. All of these sit above the data-link layer, which is where TSN attaches.

#### Design Approach and Status

- The layered design lets EtherNet/IP use TSN features underneath the existing CIP layers. ODVA's own conference material states that TSN should not change existing user workflows, and that existing EtherNet/IP devices may work on TSN networks without modification, albeit without deterministic guarantees. ODVA's TSN integration material lists as outcomes that non-TSN EtherNet/IP devices can converge onto TSN networks and that existing devices may work with them unchanged. [odva](https://www.odva.org/wp-content/uploads/2022/03/2022_ODVA_Conference_Integration-of-Time-Sensitive-Networking-into-EIP-Technologies_Hantel-Woods_FINAL.pdf)
- The same material introduces a **TSN domain** concept, where devices inside a domain share a time base and schedule and non-TSN devices attach at the boundary. It also ties the direction of the work to the IEC/IEEE 60802 industrial profile. Check its current publication and adoption status [Unverified].
- ODVA added LLDP to the EtherNet/IP specification as a required building block for TSN, laying groundwork for adopting TSN later. Configuration entities need LLDP for topology discovery. [automationworld](https://www.automationworld.com/products/networks/product/21131447/odva-ethernet-ip-enhanced-to-further-address-industry-40-and-iiot)
- As of April 2026, the CIP Networks Library lists Volume 2 (the EtherNet/IP Adaptation of CIP) at v1.36. The precise scope of normative TSN content in the released volumes is specification-dependent and should be confirmed directly with ODVA [Unverified]. [odva](https://www.odva.org/subscriptions-services/specifications/)

#### Traffic Classification and Mapping

EtherNet/IP already defines QoS marking. The CIP QoS Object (class 0x48) configures DSCP values and 802.1Q tag usage per traffic type. Under TSN, the classification key becomes the VLAN Priority Code Point (PCP), which selects the egress queue and therefore whether the frame lands in a scheduled window. A typical mapping is shown below. The exact assignments are an implementation choice [Inference].

| Traffic | Example PCP/TC | Treatment |
| --- | --- | --- |
| gPTP | Reserved high priority | Always protected |
| CIP Motion / scheduled implicit I/O (Class 1, UDP 2222) | 7 | TAS-protected window |
| Non-scheduled implicit I/O | 6 | Strict priority or reserved bandwidth |
| CIP Safety I/O | 6-7 | Same class as, or a dedicated slice of, scheduled traffic |
| Explicit messaging (TCP 44818), alarms | 3-5 | Priority, policed |
| Best effort (IT, OPC UA, HTTP) | 0 | Open outside protected windows |

#### Cycle Alignment

Each implicit connection produces one frame per RPI. To keep the schedule finite, RPIs are normally chosen as integer multiples of the TAS cycle, or the TAS cycle is chosen as a divisor of the shortest RPI:

$$RPI_j = k_j\,T_{cycle},\quad k_j\in\mathbb{N}$$

Link utilization inside the scheduled window is:

$$U=\frac{\sum_i t_{tx,i}}{T_{cycle}},\qquad t_{tx}=\frac{8\,(L_f+20)}{R}$$

where $L_f$ is the frame length including FCS and 20 bytes cover preamble/SFD and inter-frame gap.

With bridge time-sync error $\varepsilon$ at each window edge, the window must satisfy:

$$t_{win}\ge \sum_i t_{tx,i}+2\varepsilon$$

**Example**

50 EtherNet/IP adapters each exchange one implicit connection in each direction (100 frames) with a 1 ms RPI and TAS cycle. Assume a 32-byte payload, giving approximately a 106-byte VLAN-tagged frame. The layout is 14 MAC + 4 VLAN + 20 IP + 8 UDP + about 20 CIP/CPF item overhead + 4 Run/Idle header + 32 data + 4 FCS. That is roughly 126 bytes on the wire [Inference; exact framing depends on the connection format].

- At 100 Mbit/s: $t_{tx}=\dfrac{8\cdot126}{100\times10^{6}}=10.08\ \mu s$, so 100 frames need 1008 µs. That is more than the whole 1 ms cycle, so the design is infeasible.
- At 1 Gbit/s: $t_{tx}=1.008\ \mu s$, so 100 frames need 100.8 µs, which is 10.1% utilization.
- With $\varepsilon=1\ \mu s$: $t_{win}\ge100.8+2=102.8\ \mu s$.
- Guard band for a 1522-byte frame at 1 Gbit/s: $\dfrac{8\cdot1542}{10^{9}}\approx12.3\ \mu s$. The protected slice is about 115 µs, or 11.5% of the cycle.

#### Marking Frames on a Linux Adapter or Gateway

The following shows how an EtherNet/IP implicit-I/O sender on Linux can place UDP 2222 traffic into a chosen PCP and hardware queue. It is an end-station illustration only, and offload support depends on the NIC and driver.

```bash
# VLAN interface: map socket priority 6 to PCP 6
ip link add link eth0 name eth0.100 type vlan id 100 \
    egress-qos-map 0:0 6:6 7:7
ip link set eth0.100 up
```

```python
import socket

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.setsockopt(socket.SOL_SOCKET, socket.SO_PRIORITY, 6)  # -> PCP 6 via VLAN map
sock.setsockopt(socket.IPPROTO_IP, socket.IP_TOS, 0xB8)    # DSCP 46 (EF), optional
sock.sendto(b"\x00" * 32, ("192.168.100.20", 2222))        # placeholder implicit payload
```

Explicit messaging, which sets up connections and reads attributes, can be tested with a generic CIP library. This example uses `pycomm3` (API details vary by version):

```python
from pycomm3 import CIPDriver, Services

with CIPDriver("192.168.100.20") as drv:
    rsp = drv.generic_message(
        service=Services.get_attributes_all,
        class_code=0x01,        # Identity Object
        instance=1,
        connected=False,
        unconnected_send=False,
        route_path=False,
    )
    print(rsp)
```

**Output**

`rsp` carries the Identity Object attributes (vendor ID, device type, product code, revision, serial number, product name). If the call times out, check the VLAN, the PCP-to-window mapping for TCP 44818, and whether the explicit-messaging class is allowed in any open TAS window.

#### Connection and Schedule Lifecycle

The sequence below is a reference workflow for an EtherNet/IP scanner establishing a scheduled connection over TSN. The actual signaling between CIP and the network configuration entity depends on ODVA's TSN extensions and vendor tooling [Inference].

```mermaid
sequenceDiagram
    participant ENG as Engineering Tool (CUC role)
    participant CNC as CNC
    participant BR as TSN Bridges
    participant SC as EtherNet/IP Scanner
    participant AD as EtherNet/IP Adapter
    BR->>CNC: LLDP topology and capabilities
    ENG->>CNC: Stream request (talker, listener, size, RPI, max latency)
    CNC->>CNC: Compute paths and gate schedules
    CNC->>BR: Install GCL, filters, priority mappings
    CNC-->>ENG: Stream accepted
    SC->>AD: Forward_Open over TCP 44818 (explicit)
    AD-->>SC: Forward_Open response
    SC->>AD: Implicit I/O over UDP 2222 in scheduled window
    AD->>SC: Implicit I/O over UDP 2222 in scheduled window
```

### CC-Link IE TSN

#### Overview and Key Parameters

CLPA announced completion of the CC-Link IE TSN specification as a next-generation network that adds TSN standards to CC-Link IE to integrate OT and IT, with compatible products expected from 2019. The published core parameters are: [controldesign](https://www.controldesign.com/industry-news/news/11307931/clpa-announces-cc-link-ie-tsn-specification)

| Item | Value |
| --- | --- |
| Speed | 1 Gbps and 100 Mbps |
| Synchronization | IEEE 802.1AS and IEEE 1588v2 compliant |
| Node count | Up to 64,770 devices per network (masters plus slaves) |
| Distance between nodes | 100 m twisted pair, 550 m multimode fiber, 20 m SI-POF, 100 m SI-HPCF |
| Topologies | Line, star, line/star mixed, ring, ring/star mixed and mesh |
| Transient transmission | Server and client function per station, with capacity equivalent to SLMP |
| Motion cycle | Better than 31.25 µs is achievable by separating high- and low-performance device communication |

#### Protocol Versions and Communication Methods

Protocol version 2.0 supports both the time-sharing method and the time-managed polling method, follows IEEE 802.1AS, and requires VLAN for cyclic transmission. Version 1.0 supports the time-sharing method with IEEE 802.1AS and IEEE 1588, and VLAN is optional. [cc-link](https://as.cc-link.org/en/support/cclinkie_tsn_flow/index.html)

- **Time-sharing method:** the communication cycle is divided into time slots, with cyclic (control) data, transient (message) data and general IP traffic each given a protected share of the cycle. Slots are separated by VLAN priority and TAS gates [Inference on internal slot structure].
- **Time-managed polling method (v2.0):** the master schedules polling of slave stations within managed time. It is intended to let lower-cost or lower-performance devices participate while preserving determinism [Inference]. Consult the CLPA specification for the exact timing rules.

#### Certification Classes

CC-Link IE TSN certifies devices and switches into two classes:

- Certification classes are A and B, with B being the higher-function class. Class B devices also support cyclic broadcast and multicast, whereas Class A supports unicast cyclic transmission. [cc-link](https://as.cc-link.org/en/support/cclinkie_tsn_flow/index.html)
- Class B switches require time-aware queuing compliant with IEEE 802.1Qbv. [cc-link](https://in.cc-link.org/en/material/documents/bap-c3007eng-001-b.pdf)
- Synchronization accuracy depends on the mix of devices and switches. A Class B switch is needed for a star topology of Class B devices, and Class B devices are required for ±1 µs high-accuracy synchronization, with Class A devices placed on a separate branch line. [mitsubishielectric](https://us.mitsubishielectric.com/fa/en/products/cnt/programmable-controllers/network-related-products/cclink-ie-tsn/specifications/)

**Key Points**

- Class A and Class B devices can coexist, but Class A traffic should not be placed on the path of Class B devices that need the tight time-sync and cycle-time targets.
- Because Class B switches implement TAS, unmanaged or non-TSN switches cannot be used in the scheduled portion of the network.
- Cycle-time performance depends on both protocol version and the class of each node and bridge on the path.

#### Cycle Structure

```mermaid
sequenceDiagram
    participant M as Master Station
    participant SW as Class B Switches (802.1Qbv)
    participant S as Slave Stations
    Note over M,S: gPTP time base shared by all nodes
    Note over M,S: Cycle start (aligned to TAS base time)
    M->>S: Cyclic slot (protected VLAN priority)
    S->>M: Cyclic responses in assigned time slots
    Note over M,S: Transient slot (SLMP-style messages)
    M->>S: Transient request
    S-->>M: Transient response
    Note over M,S: Remaining time: general IP traffic (best effort)
```

**Example**

Guard-band impact at a short motion-oriented cycle. Assume a 31.25 µs TAS cycle at 1 Gbit/s. This is illustrative and does not reproduce the CLPA slot layout [Inference].

- A full-size 1522-byte frame occupies $\dfrac{8\cdot1542}{10^{9}}=12.34\ \mu s$, or about 39% of the cycle.
- If lower-priority frames are capped at about 1000 bytes on the wire, the guard band is 8.0 µs, or about 26%.
- Frame preemption or tighter lower-priority frame-size limits shrink this overhead further.

This is why short-cycle TSN designs constrain best-effort frame sizes or rely on preemption.

### CC-Link IE TSN Plus and EtherNet/IP Coexistence

Some CC-Link IE TSN master modules also speak EtherNet/IP over the same network. Published specifications for one such module list a time-sharing communication method, 1 Gbps/100 Mbps speed, Class 1 communication of 1444 bytes per connection at 12000 pps, and Class 3 connections of 96 (server) and 256 (client). The two protocols share the TSN infrastructure, so gPTP and TAS windows must be sized for both traffic sets. [mitsubishielectric](https://www.mitsubishielectric.com/fa/products/cnt/plcnet/pmerit/cclink_ie_tsn/spec/index.html)

**Key Points**

- Use one time domain and one CNC/master authority to avoid conflicting schedules.
- Treat EtherNet/IP Class 1 traffic as a scheduled or reserved class in the same GCL as CC-Link IE TSN cyclic traffic, and size windows for the combined load.
- The extra per-connection limits (packet rate and connection counts) bound how many EtherNet/IP devices a single module can serve.

### Comparison

| Aspect | EtherNet/IP over TSN | CC-Link IE TSN |
| --- | --- | --- |
| Steward | ODVA | CLPA |
| Application layer | CIP (object model, EDS) | CC-Link IE cyclic and transient services, SLMP |
| TSN integration | Layered under CIP; backward-compatible domain approach | Native, defined into the cyclic time-slot structure |
| Time sync | IEEE 1588 (CIP Sync) today; gPTP under TSN [Inference on migration] | IEEE 802.1AS (and IEEE 1588 in v1.0) |
| Scheduling | TAS windows sized to RPIs | Time-sharing / time-managed polling with 802.1Qbv |
| Interoperability model | ODVA conformance test | CLPA certification, Classes A and B |
| Typical link speeds | 100 Mbit/s and 1 Gbit/s | 100 Mbit/s and 1 Gbit/s |
| Brownfield strategy | Non-TSN devices attach at domain boundary | Class A devices on separate branches from Class B |

### Design and Migration Guidelines

- **Choose the domain boundary first.** Put deterministic devices in the TSN domain and let legacy devices attach through boundary bridges that classify frames into non-scheduled classes.
- **Prefer 1 Gbit/s trunks** in scheduled domains, as the utilization example shows, and use 100 Mbit/s at the edge only where the frame budget allows.
- **Align cycles.** Pick a TAS cycle that divides the shortest RPI (EtherNet/IP) or matches the protocol's cycle (CC-Link IE TSN).
- **Budget time error.** Add $2\varepsilon$ to each protected window and confirm actual synchronization accuracy with logging before enabling schedules.
- **Bound lower-priority frame size** or use preemption when cycles are short.
- **Police critical streams** with IEEE 802.1Qci so a misbehaving talker cannot consume other streams' windows.
- **Use FRER selectively** for critical streams, since it doubles bandwidth for protected flows.
- **Keep security in layers.** TSN provides isolation and policing, not authentication. Combine it with CIP Security for EtherNet/IP and with network segmentation.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Implicit I/O jitter or missed packets | gPTP not locked, or PCP mapping wrong | Sync offset logs, `SO_PRIORITY`/VLAN map, queue-to-gate mapping |
| Forward_Open times out | TCP 44818 blocked by class or VLAN | GCL windows for the explicit-messaging class, VLAN membership |
| Periodic drops at cycle boundary | Guard band too small | Recompute $t_{guard}$ and check max lower-priority frame size |
| CC-Link IE TSN node fails to join | Non-Class B switch in scheduled path, or VLAN missing | Certification class of all bridges, VLAN configuration |
| Sync accuracy worse than expected | Class A devices mixed in Class B path | Move Class A devices to a separate branch |
| Total load exceeds cycle | Link speed or RPI too aggressive | Recompute $U$ and consider 1 Gbit/s or a longer RPI |

Useful Wireshark display filters for EtherNet/IP are `enip` (encapsulation), `cip` (CIP requests) and `cipio` (implicit I/O), together with `ptp` for time-sync frames. Capture with hardware timestamping where possible when checking schedule adherence.

**Conclusion**

EtherNet/IP and CC-Link IE TSN reach the same end, deterministic industrial Ethernet on TSN, by different routes. EtherNet/IP is evolving CIP toward TSN with a layered, backward-compatible domain model, and CC-Link IE TSN embeds TSN in a certified time-slot architecture. The engineering discipline is the same for both: a single time base, cycle-aligned protected windows sized with margin for sync error and guard bands, and a clear boundary between TSN and non-TSN devices. Product capabilities and specification status change over time, so verify them against current ODVA and CLPA documentation.

**Related Topics**

- IEEE 802.1AS-2020 gPTP: multiple time domains and hardware timestamping
- IEEE 802.1Qbv TAS: GCL synthesis and guard-band optimization
- IEEE 802.1Qbu / 802.3br frame preemption
- IEEE 802.1Qcc and YANG models: CUC/CNC interfaces and NETCONF
- IEEE 802.1Qci per-stream policing and IEEE 802.1Qcr Asynchronous Traffic Shaping
- IEEE 802.1CB FRER seamless redundancy
- IEC/IEEE 60802 TSN profile for industrial automation
- CIP Motion, CIP Sync and CIP Safety over deterministic networks
- CIP Security and network segmentation
- CC-Link IE TSN certification classes and switch conformance
- OPC UA over TSN and PROFINET over TSN interworking
- TSN schedule synthesis: ILP, SMT and heuristic approaches