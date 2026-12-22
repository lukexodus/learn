## Diagnosing Network Problems


### Overview

Industrial networks connect PLCs to remote I/O, drives, HMIs, SCADA servers, barcode readers, vision systems, safety devices, and enterprise systems. When a network fails or degrades, symptoms often appear far from the cause: a drive faults on "communication loss," an HMI shows stale data, a remote I/O rack goes offline, or a motion axis loses synchronization. Diagnosing network problems means systematically locating the fault in one of these layers:

1. **Physical layer:** cables, connectors, shielding, grounding, power, and media converters.
2. **Data link layer:** switches, MAC addressing, VLANs, loops, duplex and speed negotiation.
3. **Network layer:** IP addressing, subnets, gateways, routing, NAT.
4. **Transport and session layer:** TCP and UDP ports, connections, firewalls, timeouts.
5. **Application and protocol layer:** EtherNet/IP, PROFINET, Modbus TCP, EtherCAT, OPC UA, PROFIBUS, Modbus RTU, and similar protocols, including device configuration and data mapping.
6. **PLC configuration and program:** I/O configuration, connection limits, update rates, and fault handling logic.

**Key Points**

- A majority of industrial network faults originate at the **physical layer** or in **addressing and configuration**. Start there before analyzing protocols.
- Network changes (a new switch, a replaced device, a changed IP address, a firmware update) are the most common trigger of new faults. Always ask what changed.
- Protocols, diagnostic tools, LED meanings, and menu names vary by manufacturer and product. Verify against the documentation of the specific equipment.
- Capturing and analyzing network traffic can expose sensitive data and may be restricted by site policy. Obtain authorization first, and coordinate with IT and OT security teams.

### Safety and Operational Preparation

1. **Understand the consequences** before disconnecting cables, resetting switches, or restarting devices. Network disruption can stop machines, trigger drive faults, or cause unexpected outputs when communication returns.
2. **Do not disturb safety networks** (for example, safety protocols running over standard Ethernet or fieldbus) without following the validated safety procedure. Reconfiguring or replacing safety devices can require revalidation.
3. **Follow change-management procedures.** Record any configuration change, and keep a backup of switch, PLC, and device configurations.
4. **Coordinate with IT/OT security.** Port scans, active probes, and aggressive discovery tools can disrupt fragile industrial devices. Prefer passive methods (observing LEDs, reading device diagnostics, port mirroring) on a running production network.
5. **Follow electrical safety rules** when opening panels. Network cabling often runs alongside power conductors.
6. **Document the starting state:** LED patterns, diagnostic messages, IP addresses, and active alarms, before changing anything.

### Foundational Concepts

#### Layered View of Industrial Communications

```mermaid
flowchart TD
    A["Application: EtherNet/IP, PROFINET, Modbus TCP, OPC UA, EtherCAT"] --> B["Transport: TCP / UDP ports"]
    B --> C["Network: IP address, subnet, gateway"]
    C --> D["Data Link: Ethernet frames, MAC addresses, switches, VLANs"]
    D --> E["Physical: cable, connectors, shield, power, media"]
```

A fault at a lower layer breaks everything above it. A diagnostic sequence therefore generally proceeds **bottom-up**: confirm the link, then addressing, then reachability, then the protocol connection, then data content.

#### Common Industrial Network Types

| Network Type | Typical Medium | Topology | Notes |
| --- | --- | --- | --- |
| EtherNet/IP | Ethernet | Star, line (device-level ring variants), ring | Uses TCP and UDP; implicit (I/O) messaging commonly uses UDP multicast or unicast |
| PROFINET | Ethernet | Star, line, ring (with media redundancy) | Devices identified by device name and IP address; real-time classes vary |
| Modbus TCP | Ethernet | Star | Simple request/response over TCP, commonly port 502 |
| EtherCAT | Ethernet | Line, ring (with redundancy options) | Master sends frames that pass through each slave; specialized master and devices |
| OPC UA | Ethernet | Client-server or pub-sub | Common for PLC-to-SCADA and cross-vendor data exchange; security configuration (certificates) frequently causes connection issues |
| Modbus RTU | RS-485 (or RS-232) | Multi-drop bus | Address, baud rate, parity, and termination must match |
| PROFIBUS-DP | RS-485 | Multi-drop bus | Termination and node addressing are common issues |
| DeviceNet / CANopen | CAN bus | Multi-drop bus | Power on the network cable, termination, and baud rate are common issues |
| IO-Link | 3-wire point-to-point | Star via master | Short cables, device parameter handling |

Default port numbers, multicast behavior, and protocol details vary by implementation and version. Confirm in the vendor documentation.

#### Key Terms

| Term | Meaning |
| --- | --- |
| **Link** | The physical connection between two network ports |
| **Duplex** | Full duplex (send and receive simultaneously) or half duplex (one at a time) |
| **Auto-negotiation** | Process in which two ports agree on speed and duplex |
| **Broadcast domain** | Set of devices that receive each other's broadcast frames |
| **VLAN** | Logical segmentation of a switch into separate broadcast domains |
| **Multicast** | One-to-many transmission, used by some industrial protocols for I/O data |
| **IGMP snooping** | Switch feature that restricts multicast traffic to interested ports |
| **Latency** | Delay between sending and receiving |
| **Jitter** | Variation in latency |
| **Packet loss** | Frames that never arrive |
| **RPI / update time / cycle time** | Configured period for cyclic I/O data exchange |
| **Watchdog / timeout** | Time after which a missing data update is declared a communication loss |

### Systematic Diagnostic Method

```mermaid
flowchart TD
    A["Symptom: device offline, slow, or intermittent"] --> B["What changed? Gather history and alarms"]
    B --> C["Check LEDs on device, switch port, and PLC module"]
    C --> D{"Link established?"}
    D -- "No" --> E["Physical layer: cable, connector, port, power, media converter"]
    D -- "Yes" --> F{"Correct IP / device name / node address?"}
    F -- "No" --> G["Fix addressing: duplicate IP, wrong subnet, name mismatch"]
    F -- "Yes" --> H{"Device reachable (ping or browse)?"}
    H -- "No" --> I["Check VLAN, gateway, switch config, firewall, loops"]
    H -- "Yes" --> J{"Protocol connection established?"}
    J -- "No" --> K["Check configuration match: identity, data size, assemblies, ports, security"]
    J -- "Yes" --> L{"Data correct and timely?"}
    L -- "No" --> M["Check mapping, update rate, load, latency, packet loss"]
    L -- "Yes" --> N["Check PLC logic, scaling, device application"]
    E --> O["Correct and verify"]
    G --> O
    I --> O
    K --> O
    M --> O
    N --> O
    O --> P["Document root cause, update network records"]
```

#### Step-by-Step Process

1. **Define the symptom precisely.** Is one device offline or many? Always or intermittent? Slow or dead? Since when?
2. **Determine scope.** One device suggests a device, cable, or port issue. Many devices behind one switch suggest a switch, uplink, or power issue. All devices suggest a core network, PLC, or configuration issue.
3. **Gather history.** Recent changes, replaced parts, firmware updates, new equipment, construction, weather, or machine start-ups that correlate with the problem.
4. **Check indicators.** LEDs on the PLC network port, the switch port, and the end device.
5. **Check diagnostics.** PLC module status, device diagnostic pages, switch port counters, and the programming software's diagnostic buffer.
6. **Test layer by layer** from physical to application.
7. **Isolate by substitution or segmentation.** Swap a cable, move a device to a known good port, or temporarily connect a laptop directly (following site policy) to split the network in half.
8. **Fix one thing at a time** and verify.
9. **Find the root cause** and document the result.

### Physical Layer Diagnostics

#### Ethernet Cabling

| Item | Typical Practice | Common Faults |
| --- | --- | --- |
| Copper cable | Shielded or unshielded twisted pair, rated category appropriate for the application; industrial-rated cable for flexing, oil, or EMI environments | Broken conductors, crushed cable, poor crimps, wrong category |
| Maximum copper segment length | 100 m for standard twisted-pair Ethernet (channel) | Exceeding length, excessive patch panels, degraded links |
| Connectors | RJ45 or M12 (D-coded for 100 Mbit/s Ethernet; X-coded for higher speeds) | Corrosion, bent pins, loose coupling nuts, moisture ingress |
| Fiber | Multimode or single-mode, with appropriate transceivers | Dirty or damaged connectors, bend radius violations, mismatched fiber and transceiver, excess attenuation |
| Shielding and grounding | Shield terminated per manufacturer and site practice | Ground loops, floating shields, shield used as a current path |
| Routing | Separation from power and VFD motor cables | Parallel runs with high-power conductors, crossing at non-perpendicular angles |

**Key Points**

- 10/100 Mbit/s Ethernet uses only two pairs (four conductors), so a damaged cable may still link at 100 Mbit/s but fail at 1 Gbit/s, which uses all four pairs. A link that negotiates down to a lower speed than expected is a strong cable or connector clue.
- Cables that flex (robots, drag chains) often fail internally while the jacket looks intact.
- Use **industrial-rated** patch cables and connectors in harsh environments.

#### Link Status and Speed/Duplex

Check what each side reports for speed and duplex.

| Observation | Likely Cause |
| --- | --- |
| No link light | Unplugged or broken cable, dead port, unpowered device, wrong media type |
| Link at a lower speed than expected | Damaged cable, poor connector, a device that supports only the lower speed, a forced setting |
| Duplex mismatch | One side forced to full duplex while the other auto-negotiates (and falls back to half duplex). Causes slow performance, collisions, and late-collision or CRC error counters |
| Link flapping (up and down) | Loose or damaged connector, failing port or transceiver, EMI, power instability |

Best practice in most installations is to use **auto-negotiation on both ends**, unless the equipment manufacturer requires otherwise. Some devices and protocols have specific requirements; confirm in the device documentation.

#### Switch Port Counters

Managed switches expose per-port statistics that are very useful for diagnosis.

| Counter | Meaning | Typical Interpretation |
| --- | --- | --- |
| **CRC / FCS errors** | Frames received with a bad checksum | Bad cable, connector, EMI, duplex mismatch, failing port |
| **Alignment errors** | Malformed frames | Duplex mismatch, cable issues |
| **Runts / giants** | Frames too short or too long | Faulty NIC, collisions, MTU mismatch |
| **Collisions / late collisions** | Collision events (half-duplex) | Duplex mismatch, over-long cable |
| **Input / output drops** | Frames discarded due to buffer overflow or policy | Congestion, flooding, loops |
| **Broadcast / multicast rates** | Volume of broadcast or multicast traffic | A storm, misconfigured multicast, or loop |
| **Link up/down transitions** | Number of link state changes | Intermittent physical fault |

Counters should be interpreted as **trends**: record values, clear counters (if permitted), and watch for increases. A small number of historical errors can be harmless; steady growth indicates an active problem.

#### Industrial Environment Factors

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Electromagnetic interference (VFDs, welders, contactors) | CRC errors, intermittent link loss | Shielded cable, correct grounding, separation from power conductors, fiber for noisy runs |
| Ground potential differences | Shield currents, damaged ports | Equipotential bonding, fiber optic links between distant buildings or grounds |
| Temperature | Component aging, link failures | Respect ratings of switches and cables, add ventilation |
| Moisture, dust, chemicals | Corroded connectors, leakage | IP-rated connectors, sealed enclosures |
| Vibration | Loose connectors | Locking connectors, strain relief |
| Power quality | Switch resets, device reboots | Dedicated, regulated 24 VDC for network devices, check supply under load |
| Cable flexing | Internal conductor breaks | Flex-rated cable, appropriate bend radius |

#### Testing Cables

| Tool | Use |
| --- | --- |
| **Continuity tester / wire-map tester** | Checks that all conductors are connected and correctly paired |
| **Cable certifier** | Measures length, attenuation, crosstalk, and return loss against a category standard |
| **Time-domain reflectometer (TDR)** | Locates breaks and shorts along the cable |
| **Optical power meter and light source / OTDR** | Measures fiber loss and locates faults |
| **Fiber inspection scope** | Reveals dirty or damaged connector end faces |

Cable testing should be done with the cable disconnected from active devices, following the tester manufacturer's instructions. Do not apply test equipment to Power over Ethernet (PoE) circuits unless the tester is rated for it.

### Data Link and Switch Diagnostics

#### Common Switch-Related Problems

| Problem | Symptoms | Checks |
| --- | --- | --- |
| **Network loop** | Network-wide slowdown or failure, very high broadcast rates, switch CPU high, link LEDs flashing rapidly | Look for a cable that connects two ports of the same switch or an unintended ring; verify spanning tree or ring protocol configuration |
| **Broadcast storm** | Devices unresponsive, high utilization | Port counters, identify the source port, check for loops or faulty devices |
| **Spanning tree reconvergence** | Periodic short network outages | Check topology change events; use edge-port (portfast) settings where appropriate and supported; consider the convergence time against the application timeout |
| **VLAN misconfiguration** | A device is reachable from some ports but not others | Verify access and trunk port VLAN membership and tagging |
| **Multicast flooding** | High traffic on all ports, devices overloaded with multicast frames | Configure IGMP snooping and a querier where the protocol requires multicast |
| **Port security / MAC limit** | A replaced device cannot communicate | Check port security settings and learned MAC addresses |
| **Full MAC address table** | Unexpected flooding | Check the switch's table utilization |
| **Failed switch or power supply** | Group of devices offline | Check switch power, redundant supplies, and uplinks |
| **Uplink saturation** | Slow communication for devices behind an uplink | Check utilization on trunk ports |
| **Switch firmware or configuration issues** | Unexpected behavior after updates | Compare to backup configuration and release notes |

**Key Points**

- Unmanaged switches provide no diagnostics, and a failed or flooded unmanaged switch can be difficult to diagnose. Managed switches (with port statistics, SNMP, and logging) are strongly preferred for production networks.
- Consumer-grade switches can behave poorly with industrial multicast and real-time traffic. Use equipment suitable for industrial protocols as specified by the PLC or protocol vendor.
- **Ring redundancy** protocols (for example, vendor-specific rings, standards such as MRP, PRP, HSR, or RSTP) have defined recovery times; ensure the application's watchdog time is longer than the worst-case recovery time.

#### Ring Redundancy Check

A ring that is physically closed but logically broken by a "ring manager" or blocked port is normal in many designs. Unexpected behavior can occur if the ring is closed without proper configuration, producing a loop. Verify ring status on the manager switch before assuming a cable fault.

#### MAC Address Table Lookup

A switch's MAC table maps device MAC addresses to ports. It is useful for answering "Which port is this device on?"

1. Obtain the device MAC address (device label, diagnostic page, or PLC module properties).
2. Look up the MAC in the switch's address table.
3. If the MAC is not listed, the switch has not seen traffic from the device: suspect the cable, port, or an unpowered device.
4. If the MAC appears on an unexpected port, suspect a wiring error, a loop, or a moved device.

### Network Layer Diagnostics (IP Addressing)

#### Common Addressing Faults

| Fault | Symptoms | Check |
| --- | --- | --- |
| **Duplicate IP address** | Intermittent communication; one or both devices drop; warning in the OS or device | Look for conflict messages, check ARP responses, use a scan (with permission) or the switch's ARP/MAC data |
| **Wrong subnet mask** | A device can reach some devices but not others | Compare the IP and mask of each device |
| **Missing or wrong gateway** | Local communication works, but routed traffic fails | Verify the gateway on devices that must communicate across subnets |
| **Wrong IP after device replacement** | New device is unreachable or uses a default address | Assign the correct address or device name using the vendor tool |
| **DHCP or BOOTP issues** | Device address changes or the device falls back to a default | Verify DHCP reservations or use static assignments per site policy |
| **Address outside the network range** | No communication | Compare with the addressing plan |
| **PROFINET device name mismatch** | Device appears in scans but does not connect to the controller | Check the configured device name (case-sensitive and following naming rules) |

#### Subnet Check

Two devices communicate directly (without a router) only if their addresses fall within the same subnet. For a mask written in prefix notation $/n$, the number of host addresses available is:

$$N_{hosts} = 2^{(32 - n)} - 2$$

**Example**

For a `/24` network (mask 255.255.255.0):

$$N_{hosts} = 2^{8} - 2 = 254$$

Consider two devices, `192.168.1.10` and `192.168.2.20`, both with mask 255.255.255.0. They fall in different subnets (`192.168.1.0/24` and `192.168.2.0/24`), so they cannot communicate directly without a router. A mismatch like this is a classic cause of a device that is physically connected and has a link light but is unreachable.

For a quick test: apply the mask to each address (a bitwise AND). Equal results mean the same subnet.

#### Ping and Basic Reachability

The `ping` command sends ICMP echo requests and measures round-trip time.

```plaintext
ping 192.168.1.50
ping -n 100 192.168.1.50      (Windows: 100 echo requests)
ping -c 100 192.168.1.50      (Linux/macOS: 100 echo requests)
```

| Result | Interpretation |
| --- | --- |
| Replies with low, steady times | Layer 1 to 3 working |
| Request timed out | No route, device offline, blocked ICMP, wrong address, or device busy |
| Destination host unreachable | No route or ARP failure on the local segment |
| Intermittent loss | Physical problems, congestion, or an overloaded device |
| Variable round-trip times | Jitter, congestion, or an overloaded device CPU |

**Key Points**

- Some industrial devices **do not respond to ping** or rate-limit ICMP. A failed ping is therefore a clue, not definitive proof, and a successful ping only proves low-level reachability, not that the protocol connection is healthy.
- Heavy or large-packet pings against a fragile device can add load. Use moderate counts and sizes.
- A device that answers ping but whose I/O connection is faulted points to the protocol, configuration, or application layer.

The loss percentage is:

$$\%\ \text{loss} = \frac{N_{sent} - N_{received}}{N_{sent}} \times 100\%$$

Even small, repeated losses can matter: a cyclic I/O connection with a short watchdog may drop after only a few consecutively missed packets.

#### ARP and Neighbor Tables

ARP maps IP addresses to MAC addresses on the local segment.

```plaintext
arp -a
```

| Observation | Meaning |
| --- | --- |
| IP resolves to an unexpected MAC | Duplicate IP address, or a different device using the address |
| No entry for the IP | The device is not responding to ARP: link, power, or VLAN issue |
| Same MAC for several IPs | A proxy ARP arrangement or a device with multiple IP aliases |

Interpretation of ARP output depends on the operating system.

#### Other Command-Line Tools

| Tool | Command Example | Use |
| --- | --- | --- |
| `ipconfig` / `ifconfig` / `ip addr` | `ipconfig /all` | Show the laptop's IP configuration |
| `tracert` / `traceroute` | `tracert 10.10.20.5` | Show the router hops toward a destination |
| `nslookup` | `nslookup server01` | Test name resolution |
| `netstat` | `netstat -an` | Show active connections and listening ports on the PC |
| `Test-NetConnection` (PowerShell) | `Test-NetConnection 192.168.1.50 -Port 502` | Test whether a TCP port is reachable |
| `telnet` / `nc` | `nc -vz 192.168.1.50 502` | Test TCP port connectivity |

Only perform active tests on a production network after verifying they are permitted and safe for the equipment.

### Transport and Application Layer Diagnostics

#### Common Port Numbers

Commonly used well-known ports (confirm for your specific product and version):

| Protocol | Typical Port(s) |
| --- | --- |
| Modbus TCP | TCP 502 |
| EtherNet/IP explicit messaging | TCP 44818 |
| EtherNet/IP implicit I/O | UDP 2222 |
| OPC UA (default) | TCP 4840 |
| HTTP / HTTPS device web pages | TCP 80 / 443 |
| SNMP | UDP 161 (queries), UDP 162 (traps) |
| PROFINET | Uses DCP and RT/IRT frames at the Ethernet layer, with UDP and TCP elements for some functions |
| EtherCAT | Operates directly at the Ethernet layer (EtherType 0x88A4), not IP |

A firewall or access-control list that blocks a required port, or a PLC with limited connection capacity, causes connection failures even when ping succeeds.

#### Connection Limits and Capacity

PLCs and devices support a limited number of simultaneous connections. Exceeding the limit produces failures that can look intermittent.

| Resource | Symptom When Exceeded |
| --- | --- |
| PLC communication connections (for example, HMI, SCADA, MSG, and I/O connections) | New connections rejected, devices fail to connect, "connection limit" diagnostics |
| Device CIP/TCP connection count | Additional clients fail |
| Modbus TCP client count on a device | New clients refused |
| PLC communication time slice | Slow HMI updates, reduced scan performance [platform-dependent] |

A typical case is a new SCADA, HMI, or engineering workstation added to the network that consumes connection or bandwidth resources the controller needed for existing clients.

#### Cyclic I/O Connections and Watchdogs

Cyclic I/O communication is configured with an **update period** (often called requested packet interval (RPI), update time, or cycle time) and a **timeout** typically expressed as a multiple of that period. Many protocols declare a connection failed after a number of consecutive missed packets.

$$T_{timeout} = N_{miss} \times T_{update}$$

**Example**

An RPI of $T_{update} = 20\ \text{ms}$ with a timeout multiplier of $N_{miss} = 4$ gives:

$$T_{timeout} = 4 \times 20 = 80\ \text{ms}$$

If a network event (for example, a ring reconfiguration, a spanning-tree recalculation, or a burst of traffic) interrupts packets for longer than $80\ \text{ms}$, the connection faults. The remedy may be a faster recovery protocol, a larger timeout, or removing the cause of the disruption. Configurable multipliers and defaults depend on the protocol and vendor.

**Overloaded updates:** If a device is asked for updates faster than it can process, or if many devices at fast rates saturate the controller or network, the result is dropped or late packets, even with sufficient raw bandwidth.

Total approximate bandwidth consumed by a cyclic connection can be estimated:

$$B \approx \frac{S_{frame} \times 8}{T_{update}}$$

where $S_{frame}$ is the frame size in bytes (including overhead) and $T_{update}$ is the update period in seconds.

**Example**

A 100-byte frame sent every 10 ms:

$$B \approx \frac{100 \times 8}{0.010} = 80{,}000\ \text{bit/s} = 80\ \text{kbit/s}$$

A single connection is small, but dozens of fast connections, plus multicast replication, add up. Link utilization should be evaluated against the link speed.

$$U_{\%} = \frac{B_{total}}{B_{link}} \times 100\%$$

A common guideline for industrial networks is to keep sustained utilization well below saturation (often cited in the range of 30-50%, depending on protocol and architecture). Treat such numbers as rules of thumb [Inference], and follow the guidance from the protocol or equipment vendor.

#### Configuration Match Checks (Protocol Level)

When the controller cannot establish a connection to a device that is otherwise reachable, compare the controller's configuration with the actual device:

| Item | Mismatch Symptom |
| --- | --- |
| Device identity (vendor, product code, revision) | "Electronic keying" or identity mismatch fault |
| I/O data size or assembly instance | Connection rejected or wrong data |
| Device name (PROFINET) | Controller cannot assign the device |
| Module and slot configuration for modular devices | Module mismatch or diagnostic alarm |
| IP address or node ID | Wrong device addressed |
| Firmware compatibility | Failed connections after firmware updates |
| Security settings (certificates, access control, trusted lists) | Authentication or session failures (OPC UA and some secured services) |
| Time synchronization | Certificate failures, timestamp issues, or mismatched logs (when protocols require time agreement) |

After device replacement, many protocols require a device name, address, or configuration to be re-applied. Some platforms support automatic name or address assignment by a neighbor-detection function; support depends on the vendor, topology, and configuration.

### Serial Fieldbus Diagnostics (RS-485, Modbus RTU, PROFIBUS)

Serial buses depend heavily on correct physical configuration.

| Parameter | Must Match Across the Network |
| --- | --- |
| Baud rate | All nodes |
| Parity, data bits, stop bits | All nodes |
| Node address | Unique per node |
| Protocol and mode (RTU vs. ASCII) | All nodes |
| Termination | Correct at both physical ends of the bus, and only there |
| Biasing | Applied at one location per the standard or vendor guidance |

#### Typical Serial Faults

| Symptom | Likely Causes |
| --- | --- |
| No response from any device | Wrong baud or parity, A/B (D+/D-) wires reversed, missing common reference, no termination, master not transmitting |
| One device not responding | Wrong address, duplicate address, disconnected drop, power issue, damaged device |
| Intermittent timeouts or CRC errors | Missing or excess termination, long stubs, noise, poor shield, wrong cable type, wrong baud for the cable length |
| Works when short, fails when long | Cable length versus baud rate, termination, voltage drop |
| Works with some devices, not others | Mixed baud or parity, address conflict, device response-time timing |
| Errors when a drive runs | EMI from the drive, wiring near power cables |

A **half-duplex RS-485 multi-drop network** should be wired as a daisy-chain (line), not a star, with terminations (commonly $120\ \Omega$ for typical twisted-pair, though the correct value depends on the cable's characteristic impedance) at the two farthest ends. Many polarity problems come from inconsistent labeling of A/B or +/- terminals between manufacturers, so reversing the two conductors is a legitimate test when labeling is unclear (with the equipment de-energized or when the manual permits).

Measure the idle bus voltage with a multimeter: with the bus idle, a properly biased RS-485 line has a small steady differential voltage (often a few hundred millivolts or more, depending on the biasing), and a reading of nearly zero commonly indicates missing bias or a shorted line [verify values against the standard and device documentation].

A **protocol analyzer or serial monitor** (a PC with a USB-RS-485 adapter in listen-only mode) can show whether requests are being sent and replies returned, and whether replies have correct CRC values.

For Modbus RTU, the CRC and the inter-frame silent interval matter. Typical troubleshooting uses:

| Exception Code | Meaning |
| --- | --- |
| 01 | Illegal function |
| 02 | Illegal data address |
| 03 | Illegal data value |
| 04 | Server (slave) device failure |
| 06 | Server device busy |

An exception response proves the device is reachable and powered; the configuration (address, function, register range) is the issue. A timeout with no response points more toward physical or addressing problems.

#### CAN-Based Networks (DeviceNet, CANopen)

| Item | Check |
| --- | --- |
| Termination | One terminating resistor at each end of the trunk (commonly $120\ \Omega$; confirm for your system) |
| Baud rate versus length | Longer trunks require lower baud rates |
| Bus power (DeviceNet) | Voltage at the farthest node within the specification |
| Node address (MAC ID) | Unique per node |
| Shield and grounding | Per the network standard |
| Bus-off states | Often triggered by wiring faults or baud mismatch |

A resistance measurement between the two signal conductors with the network de-energized should show roughly the parallel combination of the terminators. For two $120\ \Omega$ terminators:

$$R_{bus} = \frac{120 \times 120}{120 + 120} = 60\ \Omega$$

A reading near $120\ \Omega$ suggests only one terminator; a reading near infinity suggests none or a broken conductor; and a much lower reading suggests extra terminators or a short. Whether the measured value is consistent depends on device input resistance and the standard in use.

### Interpreting LEDs and PLC Diagnostics

#### Typical LED Indicators

| LED | Typical Meaning | Notes |
| --- | --- | --- |
| **Link** | Physical connection detected | Off means no link |
| **Activity** | Traffic present | Constant solid with no blink may indicate a problem; interpretation varies |
| **Speed** | Link speed indicator | Colors and patterns vary by product |
| **Module status (MS)** | Device health | Colors typically differentiate normal, standby, minor fault, and major fault |
| **Network status (NS)** | Connection state | Often indicates no connection, connected, timed out, or duplicate IP |
| **Bus fault (BF) / System fault (SF)** | Controller or master indicates a bus or system diagnostic | Check the diagnostic buffer for the reason |
| **Maintenance (MT)** | Maintenance requested (on some PROFINET devices) | Often indicates a non-critical condition |

Color and flash code definitions differ by vendor and are documented in each product's manual. A systematic approach is to photograph the LEDs and match them to the manual's table.

#### Controller-Side Diagnostics

| Resource | Contents |
| --- | --- |
| **Programming software I/O configuration view** | Shows each device with status icons (connected, faulted, inhibited) |
| **Module and device properties / diagnostic pages** | Detailed error codes and connection status |
| **Controller diagnostic buffer / fault log** | Time-stamped events: connection loss, module faults, station failures |
| **Controller or module web pages** | Often show IP configuration, statistics, and connection counts |
| **Online monitoring of status tags or diagnostic blocks** | Programs can read device status and connection health |
| **Network topology views** | Some platforms display discovered topology to find unexpected connections or breaks |

#### Detecting Network Health in the PLC Program

A well-designed program monitors network health so faults are visible and handled safely.

**Example**

```pascal
// Structured Text: monitor remote device connection and handle loss
// Assumes: Dev1_Connected (BOOL) from device/module status
//          TON_Lost (TON) and TON_Restore (TON)

// Debounce: declare loss only after 500 ms of disconnected status
TON_Lost(IN := NOT Dev1_Connected, PT := T#500ms);
Dev1_CommFault := TON_Lost.Q;

// Require 2 s of stable connection before declaring restored
TON_Restore(IN := Dev1_Connected, PT := T#2s);
Dev1_CommOK := TON_Restore.Q;

// On fault: set a safe state for dependent logic and latch an alarm
IF Dev1_CommFault THEN
    Dev1_Data_Valid := FALSE;       // stop trusting remote data
    Dev1_Alarm      := TRUE;        // latched until reset
    Dev1_FaultCount := Dev1_FaultCount + 1;   // increment once per event if edge-detected externally
END_IF;

// Allow reset only when the device is healthy
IF Alarm_Reset AND Dev1_CommOK THEN
    Dev1_Alarm := FALSE;
    Dev1_Data_Valid := TRUE;
END_IF;
```

**Output**

| Condition | Result |
| --- | --- |
| Connection lost for under 500 ms | No fault (transient) |
| Connection lost for 500 ms or longer | `Dev1_CommFault` TRUE, data marked invalid, alarm latched |
| Connection restored and stable for 2 s | `Dev1_CommOK` TRUE; operator can reset the alarm |

The `Dev1_FaultCount` line increments every scan while the fault is true unless it is wrapped in rising-edge detection; in production code, use a one-shot (rising edge) before incrementing. Debounce times are example values, and syntax and status-tag names differ across platforms and vendors.

Also decide what the **safe state** is when communication is lost: outputs on a remote I/O rack can be configured (on many platforms) to hold the last state, turn off, or take a defined fallback value. Verify this behavior in the device configuration and test it.

### Network Monitoring and Analysis Tools

| Tool Type | Purpose | Notes |
| --- | --- | --- |
| **Vendor engineering software** | Browse the network, set IP or device names, view diagnostics | First choice for device-specific diagnostics |
| **Managed switch interface (web, CLI)** | Port statistics, MAC and ARP tables, VLAN and spanning-tree state, logs | Back up the configuration before changing |
| **SNMP-based network management systems** | Continuous monitoring of switch ports, utilization, and device status | Requires SNMP configured on devices; apply access controls |
| **Passive network taps and port mirroring (SPAN)** | Provide traffic copies for analysis without disturbing the network | Mirroring can add load to the switch; plan carefully |
| **Packet capture and protocol analyzers** (for example, Wireshark) | Decode industrial protocols, find retransmissions, malformed frames, duplicate IPs | Authorized use only; large captures need filters |
| **Industrial network analyzers and cable testers** | Layer 1 and 2 verification, topology and loop detection | Often handheld |
| **Serial protocol analyzer / RS-485 monitor** | Capture serial traffic | Use listen-only mode |
| **Oscilloscope** | Observe the electrical signal quality on serial buses or CAN | For waveform issues, reflections, noise |
| **Fiber optical power meter** | Verify optical levels | For fiber links |
| **Network discovery tools** | Identify devices and addresses | Active scanning can disrupt fragile devices; use only with permission |

#### Packet Capture Basics

Capturing packets gives ground truth about what is on the wire. A typical workflow:

1. Obtain authorization, and plan where to capture (a mirrored port on the switch, or a tap, close to the suspect device).
2. Capture only what is needed. Use a **capture filter** to restrict traffic by host or port:

```plaintext
   host 192.168.1.50
   port 502
```

3. Analyze with **display filters** (examples using Wireshark syntax):

```plaintext
   ip.addr == 192.168.1.50
   tcp.analysis.retransmission
   arp.duplicate-address-detected
   modbus
   cip
```

4. Look for characteristic problems.

| Observation in Capture | Interpretation |
| --- | --- |
| Repeated TCP retransmissions | Packet loss, congestion, or an unresponsive peer |
| TCP resets (RST) | Connection rejected, firewall action, or application refusal |
| ARP requests without replies | Device offline, wrong VLAN, or wrong IP |
| Duplicate-IP ARP warnings | Two devices claim the same address |
| Missing cyclic packets, or gaps in the expected interval | Network disruption, device overload, or switch problems |
| Large bursts of broadcast or multicast | Loop, storm, or misconfigured multicast |
| Malformed or truncated frames | Faulty NIC or cable |
| Protocol error responses (exception codes, CIP status codes) | Device-level configuration or request problems |

Interpretation of protocol-specific fields depends on the protocol version and vendor extensions.

**Key Points**

- Use a dedicated diagnostic laptop with known-good settings, and do not bridge networks accidentally by connecting a laptop with multiple active adapters.
- Patch levels, antivirus agents, and extra services on a diagnostic laptop can generate unexpected traffic; a clean configuration is best.
- Captures may contain credentials or process data. Protect and delete them according to policy.

### Intermittent Network Problems

Intermittent faults are the hardest to solve. Use a structured approach.

1. **Quantify.** How often, how long, and at what time? Correlate with machine events (a large motor starting, a welder firing, a washdown, a shift change).
2. **Capture evidence continuously.** Enable switch logging, SNMP polling, or periodic ping logs. Use PLC diagnostic buffer timestamps.
3. **Check for patterns.** Periodic events at fixed intervals may suggest a timer-based process, a spanning-tree recalculation, a DHCP lease renewal, or a scheduled scan or backup.
4. **Check counters.** Increasing CRC errors or link up/down transitions point to physical issues.
5. **Wiggle test, with care.** While monitoring link status, gently flex cables and connectors. Do not do this near moving machinery or energized hazards.
6. **Check power.** Brief supply dips can reboot switches or devices without leaving much evidence. Use a meter's min/max function or a power logger.
7. **Substitute one element at a time:** cable, port, patch panel, media converter, device.
8. **Review recent changes,** including firmware, configuration, new connected equipment, and increased traffic.
9. **Look at the load.** Check utilization, multicast volume, and CPU usage on switches and controllers during the event.

A **ping log** is an easy first monitor:

```plaintext
ping -t 192.168.1.50 > ping_log.txt            (Windows; add timestamps via a script or tool)
```

Because the basic Windows `ping` command does not timestamp each line, a small script or a monitoring tool that logs timestamps is more useful for correlating events.

### Wireless Industrial Networks

Wi-Fi and other wireless links are used for mobile equipment, AGVs, handhelds, and remote areas. They are more variable than wired links.

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Intermittent connection loss | Weak signal, interference, roaming delays, access point overload | Signal strength (RSSI), signal-to-noise ratio, channel utilization, roaming logs |
| High latency or jitter | Congestion, retransmissions, poor signal | Site survey results, channel plan, load |
| Cannot connect | Wrong SSID or credentials, certificate issues, MAC filtering, DHCP failure | Authentication logs, client configuration |
| Works in some areas only | Coverage gaps, physical obstructions | Site survey, access point placement |
| Fails when equipment runs | EMI from machinery, reflections | Spectrum analysis, change channels or add shielding |

Wireless is generally unsuitable for safety-critical or hard real-time control unless the system has been specifically designed and validated for it. Check the vendor's guidance for the application.

### Time-Critical and Real-Time Networks

For motion control and synchronized I/O (for example, EtherCAT, PROFINET IRT, and time-sensitive networking features), tight timing matters.

| Symptom | Possible Causes |
| --- | --- |
| Axis synchronization faults | Network jitter, cable faults, incorrect topology, mismatched cycle time, distributed clock errors |
| Lost frames in a line topology | A failed device or cable in the chain affects downstream devices |
| Cycle time overruns | Too many devices or too much data for the configured cycle, controller overload |
| Faults after adding a device | Exceeded bandwidth or topology constraints |
| Frequent resynchronization | Poor connectors, EMI, power instability |

In line-topology networks (such as EtherCAT), a break at one point makes **all devices after that point** disappear. Locate the **first** device that fails to respond: the fault is typically between it and its upstream neighbor. Many masters report the position and port of the first break.

### Security-Related Network Faults

Security controls can legitimately block communication and appear as network faults.

| Cause | Symptom | Check |
| --- | --- | --- |
| Firewall or access-control list change | Previously working connection stops; ping may still work | Check rules and logs for the affected ports and addresses |
| Segmentation between IT and OT networks | Cross-zone traffic blocked | Review the conduit rules in the segmentation design |
| Expired or untrusted certificates | OPC UA or secure protocol sessions fail | Check the certificate validity, trust lists, and system time |
| Time desynchronization | Authentication failures, certificate errors | Verify NTP or other time sources |
| Disabled or enabled device services | Device web page or protocol port no longer available | Check device settings (for example, services that were intentionally disabled during hardening) |
| Network device compromise or malware (suspected) | Unusual traffic, flooding, scanning, unexpected devices | Escalate to the security team and follow incident response procedures; do not just reboot and move on |

Unauthorized devices on the network (an unmanaged switch added by a user, a personal router, a laptop with a conflicting address) can disrupt communication and also represent a security risk. Document devices in an authoritative inventory and use port security or access control where appropriate.

### Common Failure Scenarios and Resolutions

#### Scenario 1: Remote I/O Rack Offline

| Step | Action |
| --- | --- |
| 1 | Check the rack's power and module/network LEDs |
| 2 | Verify the link LED at the rack and the switch port |
| 3 | Check whether other devices on the same switch are also offline |
| 4 | Ping the rack (if it responds to ICMP) and check the IP address and name |
| 5 | Check the PLC's diagnostic buffer for the connection error and its code |
| 6 | Swap the patch cable, then try a different switch port |
| 7 | Verify the configured identity (product code, revision) against the device |

#### Scenario 2: Drive Reports Communication Loss After a Switch Replacement

| Step | Action |
| --- | --- |
| 1 | Compare the new switch's configuration with the backup (VLANs, IGMP snooping, spanning-tree, port settings) |
| 2 | Check whether multicast filtering is configured as the protocol requires |
| 3 | Verify that ports use auto-negotiation consistently |
| 4 | Check spanning-tree edge-port settings so that new links do not spend a long time blocking before forwarding |
| 5 | Compare the drive's communication-loss timeout with the measured network recovery time |

#### Scenario 3: HMI Shows Stale Data

| Step | Action |
| --- | --- |
| 1 | Confirm that the HMI is communicating with the correct PLC IP address and path |
| 2 | Check the PLC's connection count and communication load |
| 3 | Examine the HMI's tag update rate and the number of tags requested |
| 4 | Look for packet loss or latency between the HMI and PLC |
| 5 | Confirm that the PLC is in the expected mode and that tag addresses have not changed after a program download |

#### Scenario 4: Entire Network Slow After a New Device Is Added

| Step | Action |
| --- | --- |
| 1 | Check switch CPU and broadcast/multicast rates |
| 2 | Look for a loop created by the new device's cabling |
| 3 | Check for a duplicate IP address |
| 4 | Remove the new device and confirm that normal operation returns |
| 5 | Review the device's configuration (multicast, discovery, or heavy polling behavior) |

### Quick Reference: Symptom to Probable Cause

| Symptom | First Checks | Probable Causes |
| --- | --- | --- |
| No link light | Cable, port, device power | Broken cable, dead port, unpowered device |
| Link up, no communication | IP, subnet, VLAN, device name | Addressing, VLAN, or configuration problem |
| Ping works, I/O connection fails | Identity, data size, ports, firewall | Configuration mismatch, blocked port, connection limit |
| Ping fails, link up | IP and mask, gateway, VLAN, ARP | Wrong subnet, duplicate IP, VLAN mismatch |
| Intermittent drops | Port error counters, link flaps, EMI, power | Cable or connector fault, noise, supply dips |
| Slow response | Utilization, duplex, CPU, multicast | Congestion, duplex mismatch, storm, overloaded device |
| Entire network down | Loops, core switch, power | Loop or storm, switch failure, uplink failure |
| One segment down | Uplink and switch power | Failed uplink or switch |
| Devices after one point missing (line topology) | First non-responding device | Break or fault immediately upstream of that device |
| Serial bus: no response | Baud, parity, address, A/B polarity, termination | Parameter mismatch, wiring reversed, no termination |
| Serial bus: CRC errors | Termination, shield, routing | Noise, wrong termination, long stubs |
| Works after replacing device, fails later | Address or name assignment, firmware | Missing configuration on the new device |
| Fault after security change | Firewall, certificates, time | Blocked ports, expired certificate, time mismatch |

### Best Practices

1. **Start at the physical layer.** Check LEDs, cables, connectors, and power before analyzing protocols.
2. **Know the topology.** Maintain an up-to-date network diagram, IP and device-name list, and VLAN plan.
3. **Back up configurations** of switches, routers, PLCs, and network devices, and store them with version information.
4. **Use managed industrial switches** with port statistics, logging, and SNMP, and monitor them.
5. **Use auto-negotiation consistently,** and avoid mixed forced and auto settings unless required by the vendor.
6. **Segment the network** (VLANs, zones, firewalls) in line with the site's architecture, and document the allowed traffic.
7. **Plan addressing.** Use a documented scheme and reserve addresses; avoid duplicate IPs; label devices physically.
8. **Match timeouts to network recovery times,** including ring and spanning-tree reconfiguration behavior.
9. **Monitor network health in the PLC program** and design safe responses to communication loss.
10. **Keep diagnostic data.** Record counters, logs, and captures when an event occurs; the data is lost when devices restart.
11. **Change one thing at a time,** and record each change.
12. **Use proper cable practices:** correct category, shielded or industrial-rated cable where required, separation from power, and strain relief.
13. **Coordinate with IT and security** teams on changes, scans, and captures.
14. **Test failover behavior** (redundant paths, ring recovery) during commissioning and periodically.
15. **Follow vendor documentation,** because LED meanings, defaults, and diagnostic procedures differ by product.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Assuming a link light means a healthy link | Missed speed, duplex, or error problems | Check speed, duplex, and error counters |
| Using unmanaged or office-grade switches for demanding industrial traffic | Multicast flooding, no diagnostics | Use managed industrial switches suited to the protocol |
| Creating a loop by connecting a spare cable | Network-wide outage | Label spare ports, use loop protection |
| Duplicate IP addresses | Intermittent failures | Maintain an address plan; use reservations |
| Forcing duplex on one side only | Duplex mismatch, poor performance | Use auto-negotiation on both ends, or force both ends consistently where required |
| Active scanning of fragile devices | Device crash or disruption | Prefer passive methods; get approval |
| Treating a failed ping as proof of failure (or a successful ping as proof of health) | Misdiagnosis | Check the protocol connection status as well |
| Ignoring multicast configuration | Traffic floods the network | Configure IGMP snooping and a querier as required |
| Timeouts shorter than ring or spanning-tree recovery | Faults on every reconfiguration | Align timeouts with measured recovery times |
| Terminating or biasing a serial bus incorrectly | Intermittent or total failure | Terminate only at the ends, bias per the standard |
| Star-wiring an RS-485 bus | Reflections and errors | Use daisy-chain topology |
| No backup of device configurations | Slow recovery after replacement | Back up regularly and after changes |
| Ignoring EMI and routing | Persistent, hard-to-find intermittent faults | Separate power and network cables, shield, use fiber |
| Not recording evidence before reboot | Lost diagnostic data | Capture logs, counters, and LED states first |
| Replacing parts without a plan | Wasted time and parts | Isolate by layer and scope first |

**Key Points**

- Network diagnosis proceeds from the physical layer upward and from wide scope to narrow scope: determine whether one device, a segment, or everything is affected.
- Most faults are traced to cabling and connectors, addressing and configuration errors, switch problems (loops, multicast, VLANs), or timeouts that do not match network behavior.
- Behavior, defaults, LED codes, and diagnostic procedures vary by manufacturer, protocol, firmware, and product line. Verify against the official documentation for the equipment in use.
- This reference is general technical guidance and does not replace site procedures, manufacturer instructions, security policy, or applicable safety requirements.

### Next Steps and Practice

1. Draw a network map of a training system: devices, IP addresses, subnets, switch ports, and cable types.
2. Practice reading LEDs and mapping them to the manufacturer's tables for a PLC network port, a managed switch, and a remote I/O device.
3. Use a managed switch to read port counters, then deliberately introduce a bad patch cable on a lab network and observe the CRC and link-state changes.
4. Practice subnet calculations: decide whether pairs of addresses and masks can communicate directly.
5. Create a duplicate-IP condition on an isolated lab network and observe the symptoms in the PLC diagnostics and in a packet capture.
6. Capture and filter a short Modbus TCP or EtherNet/IP exchange in a lab, and identify the request, the response, and any error codes.
7. Configure a PLC program to monitor a remote device's connection, with debounce, a latched alarm, and a safe fallback state.
8. On a serial bus trainer, practice diagnosing wrong baud, wrong parity, reversed A/B, and missing termination.
9. Measure the recovery time of a ring or spanning-tree network when a cable is removed, and compare it with the connection timeouts of the devices.
10. Create a network troubleshooting checklist and a backup procedure for switch and device configurations.

**Related Topics**

- Industrial Ethernet Protocols: EtherNet/IP, PROFINET, Modbus TCP
- IP Addressing and Subnetting for Automation
- Managed Switch Configuration for Industrial Networks
- Network Redundancy: RSTP, MRP, PRP, HSR, and Ring Topologies
- VLANs, Segmentation, and OT Network Architecture
- Wireshark and Packet Analysis for Industrial Protocols
- Serial Communications: RS-485, Modbus RTU, PROFIBUS
- CAN-Based Networks: DeviceNet and CANopen
- OPC UA Configuration and Troubleshooting
- Grounding, Shielding, and Noise Mitigation
- Industrial Cybersecurity for PLC Networks
- Diagnosing Motors and Drives
- Diagnosing Sensors and Actuators
- Online Monitoring and Cross Reference Tools
- PLC Backup, Restore, and Configuration Management