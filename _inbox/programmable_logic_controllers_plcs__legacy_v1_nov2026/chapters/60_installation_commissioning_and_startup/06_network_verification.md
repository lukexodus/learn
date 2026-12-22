## Network Verification


### Purpose and Scope

**Network verification** is the structured process of proving that the communication infrastructure of a PLC-based control system is installed correctly, configured correctly, and performs to specification before the process depends on it. It covers the physical media, the active network devices, the addressing and protocol configuration, the cyclic and acyclic data exchange between controllers, remote I/O, drives, HMIs, and SCADA servers, and the behavior of the network under fault conditions.

Verification answers a layered set of questions:

| Layer | Question Answered | Typical Evidence |
| --- | --- | --- |
| Physical | Are cables, connectors, fiber, shields, and terminations installed correctly and within specification? | Cable certification reports, fiber loss readings, visual inspection |
| Data link | Do links come up at the correct speed and duplex, with no errors, loops, or VLAN misconfiguration? | Switch port statistics, spanning tree status, VLAN tables |
| Network / addressing | Are IP addresses, subnet masks, gateways, and device names unique, correct, and consistent with the plan? | IP address plan comparison, ARP tables, discovery tool results |
| Industrial protocol | Are the connections established, are cyclic update rates met, and is data valid? | Controller diagnostics, device status, packet capture |
| Application | Does the HMI, SCADA, historian, and PLC-to-PLC data match what the process requires? | Tag value comparison, alarm tests, end-to-end signal tests |
| Resilience and security | Does the network tolerate failures and restrict unauthorized access? | Redundancy tests, access rule tests, vulnerability review |

Network verification takes place during commissioning, after power-up and firmware/software loading, and before loop checks, interlock tests, and process startup depend on communications. It is performed as part of Site Acceptance Testing (SAT), the on-site verification that follows the Factory Acceptance Test (FAT) at the vendor's facility. It is repeated, in whole or in part, after network changes, device replacement, or firmware updates.

**Key Points**

- Verify from the **bottom layer up**: a physical fault can masquerade as a protocol or application fault.
- Compare the **as-built network** against the **network design documents** (network diagram, IP plan, VLAN plan, device list) and record every deviation.
- Collect **baseline measurements** (link status, error counters, update times, bandwidth) during commissioning, because they are the reference for future troubleshooting.
- Test **failure behavior** (cable pull, switch power loss, device loss), not only normal operation.
- Behavior, defaults, and diagnostics differ by manufacturer, protocol, and firmware version, so confirm each step against vendor documentation.

---

### Terminology

| Term | Definition |
| --- | --- |
| Industrial Ethernet | Ethernet adapted for industrial use, with robust cabling and connectors and deterministic protocols layered on top (for example EtherNet/IP, PROFINET, Modbus TCP, EtherCAT). |
| Fieldbus | Digital serial communication system linking field devices to controllers (for example PROFIBUS DP/PA, DeviceNet, Modbus RTU, CANopen). |
| RPI / update time | Requested Packet Interval (EtherNet/IP) or update time (PROFINET): the configured period for cyclic I/O data exchange. |
| Cyclic (implicit) data | Time-critical I/O data exchanged at a fixed rate. |
| Acyclic (explicit) data | On-demand messaging such as configuration reads, diagnostics, and parameter writes. |
| Duplex | Whether a link transmits in one direction at a time (half) or both simultaneously (full). |
| Auto-negotiation | Mechanism by which two link partners agree on speed and duplex. |
| CRC error | Frame check sequence failure indicating a corrupted frame. |
| Latency | Time for a frame to travel from source to destination. |
| Jitter | Variation in latency or update interval. |
| Packet loss | Percentage of frames that do not arrive at their destination. |
| VLAN | Virtual LAN: logical segmentation of a switched network at layer 2. |
| Spanning tree (STP/RSTP/MSTP) | Protocols that prevent layer 2 loops by blocking redundant links until needed. |
| Ring redundancy | Topology with fast recovery from a single break (for example MRP in PROFINET, DLR in EtherNet/IP, HSR/PRP in high-availability systems, or vendor-specific protocols). |
| Multicast / IGMP snooping | Group delivery of frames and the switch feature that restricts them to interested ports. |
| LLDP | Link Layer Discovery Protocol: lets devices advertise identity and port connections to neighbors. |
| Device name (PROFINET) | Symbolic station name used by the controller to identify an IO device. |
| EDS / GSDML / GSD | Device description files for EtherNet/IP, PROFINET, and PROFIBUS devices respectively. |
| Termination | Resistor network at the ends of a serial bus (for example RS-485, PROFIBUS) that prevents reflections. |
| Watchdog / connection timeout | Timer that declares a connection lost if expected data does not arrive. |
| Port mirroring (SPAN) | Switch feature that copies traffic from one port to a monitoring port for analysis. |
| Baseline | Recorded reference of normal network behavior and measurements. |
| Network segmentation | Division of a network into zones with controlled traffic between them (IEC 62443 zones and conduits). |

---

### Network Architecture and Verification Layers

The raw SVG below shows a typical PLC network with the points at which each verification activity is performed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img">
<title>PLC Network Architecture and Verification Points (svg_diagram)</title>
<rect x="0" y="0" width="900" height="430" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">PLC Network Architecture and Verification Points (svg_diagram)</text>
<rect x="320" y="50" width="260" height="50" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="450" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">SCADA / Historian / Engineering</text>
<text x="450" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Supervisory network</text>
<rect x="320" y="130" width="260" height="50" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="450" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Core / Distribution Switch</text>
<text x="450" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">VLANs, routing, firewall</text>
<rect x="60" y="230" width="200" height="50" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="160" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC / Controller</text>
<text x="160" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control network</text>
<rect x="350" y="230" width="200" height="50" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="450" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Industrial Switch Ring</text>
<text x="450" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Redundant topology</text>
<rect x="640" y="230" width="200" height="50" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="740" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">HMI Panels</text>
<text x="740" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Operator network</text>
<rect x="210" y="330" width="200" height="50" rx="6" fill="#f0e8fe" stroke="#5a2a9a" />
<text x="310" y="353" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Remote I/O, Drives</text>
<text x="310" y="371" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Device network</text>
<rect x="490" y="330" width="200" height="50" rx="6" fill="#f0e8fe" stroke="#5a2a9a" />
<text x="590" y="353" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Fieldbus Segment</text>
<text x="590" y="371" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PROFIBUS / Modbus RTU</text>
<line x1="450" y1="100" x2="450" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#nv1)" />
<line x1="400" y1="180" x2="160" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#nv1)" />
<line x1="450" y1="180" x2="450" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#nv1)" />
<line x1="500" y1="180" x2="740" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#nv1)" />
<line x1="420" y1="280" x2="310" y2="330" stroke="#333333" stroke-width="2" marker-end="url(#nv1)" />
<line x1="480" y1="280" x2="590" y2="330" stroke="#333333" stroke-width="2" marker-end="url(#nv1)" />
<circle cx="35" cy="75" r="12" fill="#c62828" />
<text x="35" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">1</text>
<text x="55" y="80" font-family="Arial, sans-serif" font-size="11" fill="#111111">Physical: cable tests</text>
<circle cx="35" cy="105" r="12" fill="#c62828" />
<text x="35" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">2</text>
<text x="55" y="110" font-family="Arial, sans-serif" font-size="11" fill="#111111">Link: speed, errors</text>
<circle cx="35" cy="135" r="12" fill="#c62828" />
<text x="35" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">3</text>
<text x="55" y="140" font-family="Arial, sans-serif" font-size="11" fill="#111111">Addressing: IP, names</text>
<circle cx="35" cy="165" r="12" fill="#c62828" />
<text x="35" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">4</text>
<text x="55" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111111">Protocol: connections</text>
<circle cx="35" cy="195" r="12" fill="#c62828" />
<text x="35" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">5</text>
<text x="55" y="200" font-family="Arial, sans-serif" font-size="11" fill="#111111">Application: tag data</text>
<circle cx="35" cy="225" r="12" fill="#c62828" />
<text x="35" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">6</text>
<text x="55" y="230" font-family="Arial, sans-serif" font-size="11" fill="#111111">Resilience and security</text>
<rect x="60" y="400" width="780" height="22" rx="4" fill="#f5f5f5" stroke="#666666" />
<text x="450" y="415" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Verification proceeds from layer 1 upward; a lower-layer defect invalidates results above it (svg_diagram)</text>
</svg>

---

### Verification Workflow Overview

```mermaid
flowchart TD
    A["Collect network design documents: diagram, IP plan, VLAN plan, device list"] --> B["Physical inspection and cable or fiber testing"]
    B --> C{"Physical tests pass?"}
    C -->|"No"| D["Repair or re-terminate, log on punch list"]
    D --> B
    C -->|"Yes"| E["Power up switches and verify link speed, duplex, and error counters"]
    E --> F["Verify VLANs, spanning tree or ring redundancy, multicast settings"]
    F --> G["Verify IP addresses, device names, and discovery against the plan"]
    G --> H["Bring devices online: controller, remote I/O, drives, HMI"]
    H --> I["Verify protocol connections and cyclic update times"]
    I --> J["Verify application data: HMI, SCADA, PLC-to-PLC tags"]
    J --> K["Measure baseline: bandwidth, latency, load, packet loss"]
    K --> L["Test fault behavior: cable pull, switch power loss, device loss"]
    L --> M["Verify security: segmentation, access control, unused ports"]
    M --> N["Document results, take configuration backups, update as-built drawings"]
```

---

### Phase 1: Documentation and Readiness

#### Required Documents

- **Network topology diagram** showing every switch, router, firewall, controller, remote I/O node, drive, HMI, server, and the cable between them with port labels.
- **IP address plan** listing each device's address, subnet mask, gateway, VLAN, device name, MAC address (if known), and function.
- **VLAN and segmentation plan** with zones, conduits, and allowed traffic flows.
- **Switch configuration files** and port assignment table (access/trunk, speed, VLAN, security settings).
- **Cable schedule** with cable IDs, type (Cat5e, Cat6, fiber, PROFIBUS cable), length, route, and termination points.
- **Protocol configuration documents**: I/O connection list, update times, device description file versions, and multicast addressing.
- **Test procedure** with acceptance criteria and sign-off blocks.
- **Baseline software versions** for switches, controllers, and communication modules.

#### Tools and Equipment

| Tool | Use |
| --- | --- |
| Copper cable certifier | Certifies Cat5e/Cat6 links against standard limits, producing a pass/fail report with length, wire map, attenuation, and crosstalk |
| Basic cable tester | Wire map, continuity, and split-pair detection |
| Optical power meter and light source or OTDR | Fiber loss and fault location |
| Fiber inspection scope | Connector end-face cleanliness check |
| Laptop with network analyzer (for example Wireshark with industrial protocol dissectors) | Packet capture and protocol analysis |
| Network scanner or discovery tool | Device discovery, address conflicts, vendor discovery protocols |
| Vendor engineering software | Controller diagnostics, topology views, device identification |
| Managed switch console or web interface | Port statistics, VLAN, redundancy status |
| Bandwidth and latency test tools | Throughput and round-trip time measurement |
| Oscilloscope or bus analyzer | Signal quality on serial fieldbus segments (PROFIBUS, RS-485) |
| Protocol testers (vendor-specific) | Conformance and diagnostics, for example PROFIBUS and PROFINET testers |

Test equipment should carry valid calibration certificates where measurement results form acceptance evidence. Tools that actively scan or inject traffic should be used with care on live control networks, because some industrial devices respond poorly to aggressive scanning.

#### Readiness Conditions

- Mechanical installation, cable routing, grounding, and power are complete and inspected.
- The controllers and devices are powered and loaded with the baseline firmware and configuration.
- Authorization is in place to connect test equipment to the control network.
- The process is in a safe state, and affected personnel know that network disturbances (cable pulls, switch restarts) will be tested.

---

### Phase 2: Physical Layer Verification

#### Visual Inspection

| Item | Check |
| --- | --- |
| Cable type | Correct category and shielding, industrial-rated jacket where required |
| Connectors | Industrial connectors (M12, IP67 RJ45) correctly assembled, locked, and sealed |
| Bend radius | Not below manufacturer's minimum |
| Segregation | Data cables separated from power cables by the distance or barriers required by the installation standard |
| Shielding | Shield terminations per the design; shield bonded at the specified points |
| Cable ties and strain relief | Not crushing cables; strain relief in place |
| Labels | Cable and port labels match the cable schedule |
| Patch panels | Correct port assignment, clean cabling |
| Enclosure | Switch environmental ratings and ventilation suitable for the location |

#### Copper Twisted-Pair Testing

Certification testers measure and report standard parameters. Typical measured parameters include:

- **Wire map:** correct pin-to-pin connection, no opens, shorts, crossed pairs, or split pairs.
- **Length:** within the channel limit. For standard Ethernet twisted-pair, the maximum channel length is commonly 100 m (permanent link 90 m plus patch cords), though industrial variants and specific cabling standards vary.
- **Insertion loss (attenuation), return loss, NEXT (near-end crosstalk), and related parameters:** pass/fail against the chosen performance category.
- **Propagation delay and delay skew.**

Industrial installations may follow the guidelines of the protocol organization (for example PROFINET installation guidelines) or cabling standards such as TIA-568 or ISO/IEC 11801. Acceptance limits depend on the specification.

**Example: Cable Test Record**

| Cable ID | From | To | Length (m) | Wire Map | Result |
| --- | --- | --- | --- | --- | --- |
| NC-101 | SW-01 Port 3 | PLC01 X1 P1 | 18 | Pass | Pass |
| NC-102 | SW-01 Port 4 | RIO-01 P1 | 42 | Pass | Pass |
| NC-103 | SW-02 Port 7 | HMI-01 | 95 | Pass | Fail (length exceeds limit in channel) |

Values are illustrative. A failed length means the run needs a switch or media converter, or a fiber link.

#### Fiber Optic Testing

For fiber links, verify:

- Connector end-face cleanliness and inspection.
- Correct fiber type (multimode or single-mode) and matching transceivers.
- Optical power at the receiver within the transceiver's receive range.
- Total link loss against the loss budget.

The loss budget is the sum of the contributions along the link:

$$L_{total} = \alpha \cdot d + N_{conn}\cdot L_{conn} + N_{splice}\cdot L_{splice}$$

where $\alpha$ is the fiber attenuation per kilometer, $d$ is the length in kilometers, $N_{conn}$ and $L_{conn}$ are the number and loss per connector pair, and $N_{splice}$ and $L_{splice}$ are the number and loss per splice. The measured loss must not exceed the design budget, and the received power must leave margin above the receiver sensitivity.

**Example**

A 2 km multimode link with attenuation of 3.0 dB/km (typical order of magnitude at 850 nm), 2 connector pairs at 0.5 dB each, and 1 splice at 0.1 dB:

$$L_{total} = 3.0 \times 2 + 2 \times 0.5 + 1 \times 0.1 = 7.1\ \text{dB}$$

The result is compared with the transceiver's link budget. Attenuation values vary by fiber type and wavelength, so use manufacturer and standard values for the actual installation.

#### Serial Fieldbus Physical Checks (PROFIBUS DP, Modbus RTU, RS-485)

- Verify correct cable type and characteristic impedance (PROFIBUS cable is specified at roughly 150 Ω).
- Verify termination at **both ends** of each segment and **only** at the ends. Active termination requires the terminated device to be powered.
- Verify the maximum segment length for the chosen baud rate and the maximum number of nodes per segment before repeaters are required.
- Verify that the A and B signal lines are not swapped.
- Verify shield grounding practice and the absence of stubs beyond permitted lengths.
- Use a bus analyzer or tester to measure signal levels, reflections, and telegram errors.

For PROFIBUS DP, maximum segment length depends on baud rate. For example, a 1.5 Mbit/s segment is commonly limited to about 200 m with standard cable, and 12 Mbit/s to about 100 m. Confirm limits against the applicable installation guideline.

---

### Phase 3: Link and Switch Verification

#### Link Status, Speed, and Duplex

For every port in use:

1. Confirm the link is **up** and that the speed and duplex match the design (for example 100 Mbit/s full duplex, 1 Gbit/s full duplex).
2. Verify that both sides agree. A **duplex mismatch** (one side full, the other half) is a classic cause of high collision counts, late collisions, and poor throughput, even though the link appears up.
3. Check the port error counters (CRC/FCS errors, alignment errors, collisions, runts, giants, discards, and input errors). On a healthy new link, error counters should stay at or very near zero.
4. Note whether any ports are flapping (repeated up/down transitions).

Many industrial specifications recommend leaving auto-negotiation enabled for modern devices. Some legacy devices or specific protocols require a fixed setting. Follow the vendor's guidance and the design.

**Typical switch diagnostic commands (generic, vendor syntax varies)**

```text
show interfaces status
show interfaces counters errors
show mac address-table
show vlan brief
show spanning-tree summary
show lldp neighbors
```

These example commands resemble the command line of managed switches from many vendors. Exact commands and output formats differ by manufacturer, and many industrial switches are configured through a web interface or vendor software instead.

**Example: Port Verification Record**

| Switch / Port | Connected Device | Expected | Observed | CRC Errors | Result |
| --- | --- | --- | --- | --- | --- |
| SW-01 / 3 | PLC01 | 1 Gbit/s FD | 1 Gbit/s FD | 0 | Pass |
| SW-01 / 4 | RIO-01 | 100 Mbit/s FD | 100 Mbit/s FD | 0 | Pass |
| SW-01 / 5 | HMI-01 | 100 Mbit/s FD | 100 Mbit/s HD | 214 | Fail (duplex mismatch) |

#### VLAN and Trunk Verification

- Confirm each access port is assigned to the correct VLAN per the port assignment table.
- Confirm trunk ports carry only the intended VLANs and that the native VLAN is set per the design.
- Confirm inter-VLAN routing or firewall rules allow only the intended traffic.
- Confirm unused ports are disabled or placed in an isolated VLAN, in line with the security policy.

#### Spanning Tree and Ring Redundancy

- Verify that exactly one root bridge exists and that it is the intended switch (when spanning tree is used).
- Verify that blocked ports are in the expected locations.
- For ring protocols (MRP, DLR, vendor rings), verify that the ring manager is configured, the ring is closed, and the status shows healthy.
- Record recovery times during fault testing (see Phase 7).

#### Multicast and IGMP

Some industrial protocols use multicast. EtherNet/IP implicit I/O commonly uses multicast addressing for produced data by default, though unicast can be selected. Without IGMP snooping, multicast frames flood to all ports, which can overload low-capability devices. Verify:

- IGMP snooping is enabled and an IGMP querier is present on the segment where required.
- Multicast group membership appears in the switch tables for the expected devices.
- No device is receiving unexpected multicast traffic.

#### Time Synchronization

If the system uses synchronized time (NTP, SNTP, or IEEE 1588 PTP), verify the time source, the offset on each participating device, and the alarm behavior on loss of synchronization. Accurate timestamps support sequence-of-events recording and event log correlation.

---

### Phase 4: Addressing and Identity Verification

#### IP Address Verification

1. Compare each device's configured address, subnet mask, and gateway with the IP address plan.
2. Confirm that no address is duplicated. Duplicate addresses cause intermittent connectivity and are common after device replacement or cloning.
3. Confirm that devices belong to the intended subnet and that the broadcast domain size is appropriate.
4. Confirm that default gateways are set only where routed communication is needed.

```bash
# Reachability test from the engineering laptop
ping -c 4 192.168.10.10

# Linux: list neighbors resolved on the local segment
ip neigh show

# Linux: scan a small control subnet for live hosts
# (use only with authorization, some devices react poorly to scans)
nmap -sn 192.168.10.0/24
```

```powershell
# Windows: reachability and neighbor table
ping 192.168.10.10
arp -a
```

Some industrial devices are configured not to respond to ICMP, so a failed ping does not alone prove a fault. Network scanning on a live control network should be authorized and performed carefully.

A short script can compare the discovered addresses against the IP plan:

```python
import csv

# ip_plan.csv columns: name,ip
# discovered.csv columns: name,ip   (exported from a discovery tool)

def load(path):
    with open(path, newline="") as f:
        return {row["name"]: row["ip"] for row in csv.DictReader(f)}

plan = load("ip_plan.csv")
found = load("discovered.csv")

problems = 0

for name, ip in plan.items():
    if name not in found:
        print(f"MISSING   {name} (expected {ip})")
        problems += 1
    elif found[name] != ip:
        print(f"MISMATCH  {name}: plan {ip}, found {found[name]}")
        problems += 1

for name, ip in found.items():
    if name not in plan:
        print(f"UNPLANNED {name} at {ip}")
        problems += 1

# Detect duplicate addresses in the discovered set
seen = {}
for name, ip in found.items():
    if ip in seen:
        print(f"DUPLICATE {ip}: {seen[ip]} and {name}")
        problems += 1
    seen[ip] = name

print("RESULT:", "PASS" if problems == 0 else f"FAIL ({problems} issue(s))")
```

**Output**

```text
MISMATCH  HMI-01: plan 192.168.10.50, found 192.168.10.51
DUPLICATE 192.168.10.51: HMI-01 and LAPTOP-ENG
UNPLANNED LAPTOP-ENG at 192.168.10.51
RESULT: FAIL (3 issue(s))
```

#### Subnet Sizing Check

A subnet with prefix length $p$ provides a number of usable host addresses of:

$$N_{hosts} = 2^{(32 - p)} - 2$$

**Example**

A /24 subnet provides $2^{8} - 2 = 254$ usable host addresses. A /26 provides $2^{6} - 2 = 62$. Verify that the planned device count plus spare capacity fits the subnet.

#### Device Names and Identity (PROFINET, EtherNet/IP, and Others)

- **PROFINET:** each IO device needs a unique station name that matches the name in the controller's hardware configuration. The controller finds the device using the Discovery and Configuration Protocol (DCP). A device with an empty or mismatched name will not connect. Names must follow the allowed character format. LLDP neighbor information can be used by some systems to assign names automatically to replacement devices.
- **EtherNet/IP:** devices are identified by IP address and electronic keying parameters (vendor, product type, product code, and revision). Verify the keying configuration matches the installed device, or that the intended compatibility level is set.
- **PROFIBUS DP:** each device needs a unique station address on the segment, set by switch or software. Verify that no address is duplicated and that addresses match the configuration.
- **Modbus TCP and RTU:** verify the unit identifier or slave address, register map, data types, and byte/word order.

#### Device Description Files

Verify that the correct description file version is installed for each device type and matches the device's firmware. A mismatched description file can cause parameter mismatches or connection rejection.

---

### Phase 5: Protocol and Connection Verification

#### Online Device Status

In the controller's engineering tool:

1. Verify that every configured device shows **online/running** with no diagnostic fault.
2. Verify that each device's module list and slot configuration matches the installed hardware.
3. Read the connection status of each I/O connection (running, connected, faulted, or timed out).
4. Review the controller's diagnostic buffer for communication warnings.

#### Cyclic Update Rate Verification

The configured update interval governs how often I/O data is exchanged. It should be selected to meet the process response requirements without overloading the network or devices.

The bandwidth consumed by cyclic data can be estimated as:

$$BW = \sum_{i=1}^{n} \frac{F_i \times 8}{T_i}$$

where $F_i$ is the frame size in bytes (including headers and overhead) for connection $i$, $T_i$ is its update interval in seconds, and $n$ is the number of connections. Network utilization is then:

$$U = \frac{BW}{B_{link}} \times 100\%$$

where $B_{link}$ is the link speed in bits per second.

**Example**

A controller exchanges data with 40 remote devices. Each connection sends about 100 bytes per frame in each direction (200 bytes round-trip total) at a 10 ms update interval, on a 100 Mbit/s link:

$$BW = 40 \times \frac{200 \times 8}{0.010} = 40 \times 160{,}000 = 6{,}400{,}000\ \text{bit/s} = 6.4\ \text{Mbit/s}$$



$$U = \frac{6.4}{100} \times 100\% = 6.4\%$$

This is a simplified estimate for the controller's port. Real overhead (Ethernet preamble, interframe gap, headers) and traffic from other sources add to the figure, so measure actual utilization. Many designs target sustained utilization well below the link capacity to leave headroom, though the target is a design decision.

Verify the actual achieved update rates with the controller's connection diagnostics or a packet capture. Look for consistent intervals with low jitter, and for connection timeouts or missed packets.

**Example: Update Rate Verification**

| Device | Configured Update | Measured Average | Measured Maximum | Timeouts | Result |
| --- | --- | --- | --- | --- | --- |
| RIO-01 | 10 ms | 10.0 ms | 10.6 ms | 0 | Pass |
| VFD-101 | 20 ms | 20.0 ms | 21.2 ms | 0 | Pass |
| RIO-02 | 10 ms | 10.1 ms | 38.0 ms | 4 | Fail (investigate jitter and multicast load) |

Values are illustrative.

#### Connection Timeout and Watchdog Verification

Industrial protocols detect loss of communication when a number of consecutive packets are missed. The detection time is generally:

$$t_{timeout} = N_{miss} \times T_{update}$$

where $N_{miss}$ is the configured number of tolerated missed packets (for example the watchdog factor in PROFINET or the timeout multiplier in EtherNet/IP) and $T_{update}$ is the update interval.

**Example**

With a 10 ms update interval and a tolerance of 3 missed packets, communication loss is detected in approximately 30 ms. Verify that the device and the controller respond to this loss as designed (output fault state, alarm generation), as part of the fault testing in Phase 7.

#### Protocol Analysis with Packet Capture

A packet capture on a mirrored port reveals problems that status indicators hide. Items to look for:

- Cyclic frames present at the expected interval with consistent timing.
- Retransmissions, TCP resets, or repeated connection attempts.
- Unexpected broadcast or multicast storms.
- Rogue or unplanned devices (unknown MAC addresses, DHCP servers, other protocols).
- Malformed frames or protocol errors flagged by the dissector.
- Excessive ARP traffic or address conflicts.

```bash
# Capture traffic on a mirrored interface into a file (authorized use only)
tcpdump -i eth0 -w commissioning_capture.pcap

# Count frames by source MAC for a rapid look at talkers (requires tshark)
tshark -r commissioning_capture.pcap -T fields -e eth.src | sort | uniq -c | sort -nr | head
```

Port mirroring and packet capture should follow the site's security policy, and the captures may contain sensitive data, so store them securely.

#### Fieldbus Segment Verification (PROFIBUS Example)

- All configured stations appear in the live list with the correct addresses.
- Bus-level diagnostics report no repeated telegrams, retries, or station dropouts.
- Signal levels measured at multiple points are within the specification.
- The bus cycle time is within the application's requirement.

---

### Phase 6: Application-Level Verification

Application verification confirms that **data that matters to the process** moves correctly.

#### Controller-to-Device Data

- For each remote I/O node, confirm that a known input change appears at the correct controller tag, and that a known output command appears at the correct field terminal. Detailed per-signal checking belongs to I/O and loop checks.
- For drives and smart devices, confirm that control words, status words, setpoints, and feedback values map to the correct controller tags with the correct scaling and data types.
- Confirm byte order and data type conversion for third-party devices (for example Modbus register interpretation, 16-bit vs 32-bit registers, and word swap).

#### Controller-to-Controller Data

- Verify produced/consumed tags or data exchange blocks between PLCs.
- Verify heartbeat or watchdog values that confirm the partner controller is alive.
- Verify handshake logic and data validity flags.
- Test what the consumer does if the producer stops (stale data handling).

#### HMI and SCADA Data

- Verify the communication driver or connection to each controller shows healthy status.
- Compare a sample of tag values between the PLC and the HMI/SCADA display.
- Verify that writes from the HMI (setpoints, commands) reach the controller and are acknowledged.
- Verify alarm and event delivery with correct timestamps.
- Verify historian logging rates and trend data.

#### Enterprise and Third-Party Interfaces

- Verify OPC UA, OPC DA, MQTT, REST, or database interfaces, including endpoints, security policies, certificates, and subscriptions.
- Verify the data exchange with MES, ERP, or other systems against the interface specification.

**Example: Data Path Verification Record**

| Tag | Source | Destination | Test Value | Observed | Result |
| --- | --- | --- | --- | --- | --- |
| Pump01_Speed_SP | HMI-01 | PLC01 | 45.0 | 45.0 | Pass |
| Tank01_Level | RIO-01 CH2 | SCADA historian | 62.5 | 62.5 | Pass |
| Line2_Ready | PLC02 | PLC01 | TRUE | FALSE | Fail (consumer tag mapping error) |

---

### Phase 7: Performance, Resilience, and Fault Testing

#### Baseline Measurements

Record normal behavior once the system is healthy and running representative traffic:

| Measurement | Method | Purpose |
| --- | --- | --- |
| Link utilization per key port | Switch statistics or monitoring tool | Detect overload and size growth |
| Round-trip latency between key devices | ICMP or protocol-level diagnostic | Compare with application timing needs |
| Jitter of cyclic update intervals | Packet capture analysis or controller diagnostics | Verify determinism |
| Packet loss | Sustained test or error counter review | Verify link integrity |
| Controller CPU load attributable to communications | Controller diagnostics | Verify capacity margin |
| Broadcast and multicast rate | Switch counters or capture | Detect storms and misconfiguration |

Latency and loss on a path can be sampled with repeated ping tests, though ICMP behavior is not identical to protocol traffic:

```bash
# 100 pings, summary shows packet loss and round-trip time statistics
ping -c 100 192.168.10.20
```

**Output**

```text
--- 192.168.10.20 ping statistics ---
100 packets transmitted, 100 received, 0% packet loss, time 99121ms
rtt min/avg/max/mdev = 0.28/0.41/1.92/0.19 ms
```

Values are illustrative. A baseline should be recorded under normal operating load, since idle-network results can be misleading.

#### Redundancy and Failover Testing

Test each redundancy mechanism the design relies on and record the measured recovery time:

| Test | Action | Expected Behavior | Recovery Time Measured |
| --- | --- | --- | --- |
| Ring break | Disconnect one ring cable | Ring reconfigures; I/O connections stay up or recover within design time | Record |
| Switch power loss | Remove power from one switch | Traffic reroutes through the redundant path; devices on that switch lose connection as designed | Record |
| Redundant controller switchover | Force a switchover per vendor procedure | Bumpless transfer; no unwanted output change | Record |
| Redundant network path (PRP/HSR or dual network) | Disconnect one path | Zero or minimal recovery time; alarm raised | Record |
| Cable restoration | Reconnect the cable | Ring/network returns to normal; no flapping | Record |

The acceptance criterion is that the recovery time is shorter than the watchdog time of the affected connections, so devices do not fault:

$$t_{recovery} < t_{timeout} = N_{miss} \times T_{update}$$

**Example**

If the ring recovers in 20 ms but the connection timeout is 30 ms (3 missed packets at 10 ms), the connections survive with limited margin. If recovery takes 200 ms, the connections time out, devices apply fault states, and the design requires either a faster redundancy protocol or longer watchdog settings. Recovery times depend on the protocol, ring size, and implementation, so measure rather than assume.

#### Device Loss and Fault Behavior

For each critical device (remote I/O, drive, HMI, partner PLC):

1. Disconnect the network cable or remove the device's power.
2. Verify the controller raises a diagnostic and alarm.
3. Verify the outputs of the lost device go to their configured safe state (hold, zero, or defined value).
4. Verify the program's response to lost inputs (bad quality flags, fallback values, trips if designed).
5. Restore the device and verify automatic reconnection, alarm clearing, and orderly resumption. Check that the process does not restart unsafely.

Fault tests must be coordinated with operations, and performed when the process is in a safe state or equipment is isolated.

#### Load and Stress Observation

Where the specification requires, verify behavior under heavier traffic, for example during an alarm flood, a recipe download, a historian burst, or a large file transfer. Observe whether cyclic I/O update times degrade. Quality-of-service settings (such as DSCP or priority tagging) and VLAN separation of control and enterprise traffic reduce the interference between traffic classes. Behavior of QoS varies with switch capability and configuration.

---

### Phase 8: Network Security Verification

Security verification confirms that the network enforces the segmentation and access control that the design assumes. Good practice is aligned with frameworks such as the IEC 62443 series and NIST SP 800-82.

| Check | Expected Result |
| --- | --- |
| Unused switch ports | Disabled or isolated |
| Default credentials | Changed on switches, controllers, HMIs, and servers |
| Unused services | Disabled (for example unused web servers, FTP, Telnet, SNMPv1/v2c, remote programming ports) |
| Management access | Restricted to a management VLAN or authorized hosts, using secure protocols |
| Zone and conduit rules | Firewall rules allow only the documented traffic between zones |
| Physical port security | Port security or 802.1X where required; physical covers or locks on exposed ports |
| Controller protection | Passwords, access levels, and mode switch positions set per policy |
| Remote access | Routed through a controlled gateway with authentication, not directly exposed to the internet |
| Firmware | Network devices on the approved baseline version, with known vulnerabilities reviewed |
| Logging and monitoring | Switch and firewall logs, SNMP traps or syslog configured to the monitoring system |
| Time synchronization | Authenticated or controlled time source where required |
| Wireless | Encryption and authentication configured; rogue access point check |

Verify rules by **testing**, not only by reading configuration. For example, from a host in a lower-trust zone, attempt a connection that policy forbids, and confirm it is blocked and logged. Active testing on production networks should be authorized and carefully scoped.

---

### Network Verification Record

A verification package typically includes:

| Record | Content |
| --- | --- |
| Cable certification reports | One per tested cable, with pass/fail and measured values |
| Fiber test reports | Loss measurements and end-face inspection results |
| Switch configuration backups | Exported configuration files with version and hash |
| IP address and device name verification | Plan versus discovered comparison with sign-off |
| Link and error counter snapshot | Ports, speed, duplex, error counts at completion |
| Redundancy test results | Test steps and measured recovery times |
| Protocol connection report | Device status and update time results |
| Baseline measurements | Utilization, latency, jitter, and load figures |
| Packet capture samples | Reference captures of normal traffic, stored securely |
| Security verification results | Checks and findings |
| Punch list | Deviations, owner, due date, retest status |
| As-built network documentation | Updated diagram, IP plan, and cable schedule |

**Example: Sign-Off Summary**

| Field | Entry |
| --- | --- |
| Project / network | Packaging Line Control Network |
| Procedure revision | Rev B |
| Date |  |
| Performed by / witnessed by |  |
| Physical layer result | Pass / Fail with reference |
| Link and switch verification result | Pass / Fail with reference |
| Addressing verification result | Pass / Fail with reference |
| Protocol and connection verification result | Pass / Fail with reference |
| Application data verification result | Pass / Fail with reference |
| Redundancy tests result | Pass / Fail with reference |
| Security verification result | Pass / Fail with reference |
| Open punch list items |  |
| Final configuration backup reference |  |
| Approval signature |  |

---

### Common Faults and Troubleshooting

| Symptom | Likely Causes | Corrective Action |
| --- | --- | --- |
| Link will not come up | Damaged cable, wrong cable type (for example crossover where not supported), unsupported speed setting, disabled port, bad connector | Test the cable, check port settings, swap the cable or port, reseat the connector |
| Link up but high CRC errors | Poor termination, crushed cable, electrical noise, excessive length, bad shield bonding | Recertify the cable, check routing near power cables, check the shield, replace the cable |
| Slow throughput, collisions, late collisions | Duplex mismatch, forced speed on one side only | Set both ends to auto-negotiate or to matching fixed values |
| Intermittent device dropouts | Loose connector, duplicate IP address, multicast flooding, overloaded switch uplink, watchdog too tight | Check connectors, search for duplicate addresses, enable IGMP snooping, review utilization and watchdog settings |
| Device not found by the controller (PROFINET) | Empty or wrong device name, name format error, wrong subnet, discovery blocked by VLAN | Reassign the name with the discovery tool, correct the subnet or VLAN |
| Connection rejected (EtherNet/IP) | Electronic keying mismatch, wrong module definition, unsupported revision | Compare configured and actual module identity, adjust keying or the configuration |
| Duplicate IP address warning | Cloned device, manual address error, laptop on the control network, DHCP overlap | Locate both devices by MAC address, correct the addressing, remove unplanned devices |
| Network storm (very high broadcast or multicast rate) | Layer 2 loop, spanning tree failure, misconfigured device, missing IGMP snooping | Locate the loop or source, enable loop protection, verify spanning tree or ring configuration |
| Ring does not recover on cable break | Ring manager not configured, protocol mismatch between switches, blocked port stuck | Verify the ring configuration on all members and protocol version, check the manager status |
| Update time jitter and timeouts | Bandwidth saturation, QoS not configured, switch buffer overflow, CPU overload in the device or controller | Measure utilization, segment traffic, adjust update times, enable QoS where supported |
| PROFIBUS station dropouts | Missing or double termination, A/B swapped, bad shield, wrong baud rate, excessive stubs | Measure the bus with a tester, verify termination and wiring, verify the baud rate |
| Modbus values wrong | Register offset (0-based vs 1-based) error, wrong data type, word or byte swap | Check the device map and the addressing convention, adjust data type and swap settings |
| HMI/SCADA shows stale data | Communication driver fault, wrong controller path, subscription timeout, firewall blocking | Verify the driver and the path, test connectivity, check the firewall rules |
| Time stamps drifting between devices | Time source unreachable, wrong time zone, PTP or NTP misconfiguration | Verify the time source and the configuration on each device |
| Communication works on the bench but not in the cabinet | Noise coupling, grounding errors, different switch configuration, cable length | Verify cabling practice, grounding, and the switch configuration against the plan |
| Ping works, but protocol connections fail | Firewall or ACL blocking protocol ports, wrong keying or device name, multicast not delivered | Check the allowed ports and multicast behavior, verify device identity configuration |

---

### Safety and Best Practices

- Obtain authorization before connecting test equipment, scanning, mirroring ports, or disturbing communications on a control network.
- Perform disruptive tests (cable pulls, switch power-offs, forced switchovers) only when the process is in a safe state and the affected equipment is isolated or can safely fail.
- Verify from the physical layer upward, and do not diagnose protocol symptoms before the physical layer passes.
- Keep control networks **separate** from enterprise networks, and connect them only through controlled conduits (firewalls, DMZs).
- Use industrial-rated cables, connectors, and switches for the environment (temperature, vibration, moisture, EMC).
- Maintain separation between data cables and power cables, and apply shielding and grounding as specified.
- Do not connect unmanaged devices or personal laptops to the control network, and use dedicated, scanned engineering workstations.
- Use the minimum scanning intensity needed, and avoid aggressive scans on legacy devices.
- Store configuration backups, captures, and records securely and under revision control.
- Record every deviation, temporary patch, and workaround, and clear or formally approve them before handover.
- Re-run the relevant verification steps after any network change, firmware update, or device replacement.
- Behavior of switches, controllers, protocols, and diagnostic tools varies by manufacturer, product family, and firmware version, so confirm each step against vendor documentation and the applicable installation guidelines.

**Conclusion**

Network verification gives commissioning teams documented evidence that the communication backbone of a PLC system is physically sound, correctly addressed, correctly configured, resilient to faults, and secure. Working from cable tests through link, addressing, protocol, application, and resilience checks, and recording baseline measurements along the way, produces a reliable foundation for loop checks, interlock testing, and process startup, and gives maintenance teams the reference data needed to diagnose problems for the life of the plant.

**Related Topics**

- Industrial Ethernet cabling standards and installation guidelines
- PROFINET, EtherNet/IP, Modbus TCP, and EtherCAT configuration and diagnostics
- PROFIBUS and serial fieldbus commissioning
- Managed switch configuration, VLANs, and spanning tree
- Ring redundancy protocols (MRP, DLR, HSR, PRP)
- Network time synchronization (NTP, PTP)
- Industrial cybersecurity: IEC 62443 zones and conduits, NIST SP 800-82
- Packet capture and industrial protocol analysis
- OPC UA and enterprise data interfaces
- Loop checks and instrument calibration
- Firmware and software loading
- Network monitoring and asset management