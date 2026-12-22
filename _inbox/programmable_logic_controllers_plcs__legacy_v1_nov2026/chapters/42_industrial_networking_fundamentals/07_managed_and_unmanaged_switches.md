## Managed and Unmanaged Switches


### Introduction and Industrial Context

An Ethernet switch is the central building block of a PLC network. It connects controllers, remote I/O, drives, HMIs, SCADA servers, and engineering workstations, and it forwards Ethernet frames between them based on MAC addresses. Switches come in two broad families:

- **Unmanaged switches** work out of the box with a fixed behavior and no configuration interface.
- **Managed switches** expose a configuration and monitoring interface (web, command line, SNMP, or vendor tools) that lets an engineer control how the switch behaves.

A refresher on a concept this topic relies on: a **MAC address** is a 48-bit Layer 2 identifier assigned to a network interface, and a switch learns which MAC address is reachable through which port by reading the source address of incoming frames. It stores that mapping in a **MAC address table** (forwarding database) and uses it to forward each frame out of only the correct port. Frames to unknown destinations, and broadcasts, are flooded to all other ports in the same VLAN.

Choosing between managed and unmanaged switches affects determinism, diagnostics, security, redundancy, and maintainability of the control system. The right choice depends on the size and criticality of the application, the protocols in use, and the support available on site.

> Features, defaults, command syntax, and menu names vary by vendor, model, and firmware. Confirm details in the manufacturer's documentation for the exact switch in use.

**Key Points**

- Unmanaged switches are simple and inexpensive but offer no control, no diagnostics, and no security features.
- Managed switches add VLANs, QoS, IGMP snooping, redundancy protocols, port security, monitoring, and remote diagnostics.
- Industrial Ethernet applications that use multicast, need redundancy, or require segmentation generally call for managed switches.
- Industrial-grade switches differ from commercial-grade switches in temperature range, vibration tolerance, power input, and mounting.

---

### Switch Fundamentals

#### Forwarding Behavior

A Layer 2 switch makes forwarding decisions for each incoming frame.

| Action | Description |
| --- | --- |
| Learning | Records the source MAC address against the ingress port |
| Forwarding | Sends the frame out only the port where the destination MAC was learned |
| Flooding | Sends the frame out all other ports in the VLAN if the destination is unknown, broadcast, or (without snooping) multicast |
| Filtering | Drops the frame if the destination is on the same port it arrived on |
| Aging | Removes MAC table entries after a timeout (commonly 300 seconds, but this varies) |

```mermaid
flowchart TD
    A["Frame arrives on port"] --> B["Learn source MAC to ingress port"]
    B --> C{"Destination MAC known?"}
    C -- "Yes" --> D{"Same port as ingress?"}
    D -- "Yes" --> E["Filter - drop"]
    D -- "No" --> F["Forward to learned port only"]
    C -- "No or broadcast" --> G["Flood to all other ports in VLAN"]
```

#### Switching Methods

| Method | Description | Characteristics |
| --- | --- | --- |
| Store-and-forward | Receives the entire frame, checks the frame check sequence (FCS), then forwards | Filters corrupted frames. Adds latency proportional to frame size. Most common in modern switches |
| Cut-through | Begins forwarding after reading the destination MAC | Lower latency. May forward corrupted frames |
| Fragment-free | Forwards after the first 64 bytes | Compromise between the two |

For a 1500-byte frame, the store-and-forward serialization delay at 100 Mbps is:

$$t = \frac{1500 \times 8}{100 \times 10^{6}} = 120\,\mu s$$

At 1 Gbps the same frame takes $12\,\mu s$. Per-hop latency in a chain of switches accumulates, which matters for time-critical applications.

#### Collision and Broadcast Domains

- Each switch port is its own **collision domain**. Modern full-duplex links have no collisions.
- All ports in the same VLAN share a **broadcast domain**. Broadcast traffic (ARP, BOOTP/DHCP discovery, some discovery protocols) reaches every device in that domain.
- A hub, by contrast, shares one collision domain across all ports and operates in half-duplex. Hubs are obsolete in PLC networks.

#### Auto-Negotiation and Link Parameters

Switch ports typically negotiate speed (10/100/1000 Mbps) and duplex mode automatically. A mismatch, for example one end hard-coded to 100 Mbps full-duplex while the other end auto-negotiates, can result in a duplex mismatch with high error counts and poor performance. Many vendors recommend leaving both ends on auto-negotiation unless the device documentation says otherwise. Auto-MDI/MDIX, common on modern switches, removes the need for crossover cables.

---

### Unmanaged Switches

#### Characteristics

An unmanaged switch is plug-and-play. It learns MAC addresses and forwards frames, with no user configuration.

| Aspect | Typical unmanaged switch behavior |
| --- | --- |
| Configuration | None, or limited to DIP switches |
| Monitoring | Port link and activity LEDs only |
| VLANs | Not supported |
| QoS | Basic or fixed prioritization at most (some models honor 802.1p tags) |
| Multicast | Floods multicast traffic to all ports |
| Redundancy | None (a loop causes a broadcast storm) |
| Security | None beyond physical access |
| Cost | Lower |

#### Advantages

- Low cost and fast installation.
- No configuration skills needed and no configuration to back up.
- Easy replacement, since the new unit behaves the same way.
- Suitable for small, isolated, low-risk networks.

#### Limitations

- **No visibility:** Faults such as high error rates, link flapping, or duplicate addresses are hard to see.
- **Multicast flooding:** Without IGMP snooping, multicast traffic (such as EtherNet/IP implicit I/O using multicast) reaches every port, which can overload slower devices.
- **No loop protection:** An accidental loop creates a broadcast storm that can take down the whole network.
- **No segmentation or access control:** Every connected device can reach every other device in the broadcast domain.
- **No remote management:** Port states cannot be checked or changed without physical access.

#### Typical Uses

- A small machine-level network with a PLC, an HMI, and a few I/O devices, with unicast-only traffic.
- Temporary connection of a laptop or test equipment.
- Non-critical, low-device-count applications where cost and simplicity dominate.

[Inference: Some vendors offer "lightly managed" or "smart" switches in between, with limited features such as basic VLANs or port mirroring through a web page. The exact feature set differs by product.]

---

### Managed Switches

#### Management Interfaces

| Interface | Description |
| --- | --- |
| Web interface (HTTP/HTTPS) | Browser-based configuration. Use HTTPS where supported |
| Command-line interface (CLI) | Accessed through SSH or a serial console. Telnet is unencrypted and should be avoided |
| SNMP | Monitoring and, in some cases, configuration. Version 3 provides authentication and encryption |
| Vendor tools and industrial protocol integration | Many industrial switches expose diagnostics to the PLC through EtherNet/IP, PROFINET, or Modbus TCP so the controller can read port status |
| Syslog | Sends event logs to a central server |
| Network management systems | Central monitoring, configuration backup, and topology views |

#### Core Feature Set

| Feature | Purpose |
| --- | --- |
| VLANs (802.1Q) | Divide a physical switch into separate Layer 2 broadcast domains |
| Trunking | Carry multiple VLANs over one link using 802.1Q tags |
| Quality of Service (QoS) | Prioritize time-critical traffic using 802.1p or DSCP markings |
| IGMP snooping and querier | Limit multicast traffic to the ports with interested receivers |
| Spanning tree (STP/RSTP/MSTP) | Prevent loops and provide redundancy |
| Industrial ring protocols | Fast ring recovery (MRP, DLR, and proprietary ring protocols) |
| Link aggregation (LACP, 802.3ad) | Combine links for bandwidth and redundancy |
| Port mirroring (SPAN) | Copy traffic to a monitoring port for analysis |
| Port security | Restrict ports by MAC address or limit the number of learned addresses |
| 802.1X | Port-based network authentication |
| DHCP snooping and DHCP Option 82 | Block rogue DHCP servers and support port-based address assignment |
| Dynamic ARP Inspection | Validate ARP packets against trusted bindings |
| Access control lists (ACLs) | Permit or deny traffic by address, protocol, or port |
| LLDP | Discover neighboring devices and port connections |
| Storm control | Limit broadcast, multicast, or unknown unicast rates per port |
| Time synchronization (SNTP, PTP) | Synchronize clocks, including 1588 for precise timing in some applications |
| Power over Ethernet (PoE) | Power cameras, access points, and some field devices (model dependent) |
| Configuration backup and restore | Save and reload the configuration, including onto a replacement switch |

#### VLANs and Trunking

A **VLAN** (Virtual LAN) separates traffic into logical networks even when devices share the same physical switch. Each VLAN is its own broadcast domain and normally maps to one IP subnet.

- **Access port:** Belongs to a single VLAN. Frames leave the port untagged. Used for PLCs, I/O, and HMIs.
- **Trunk port:** Carries several VLANs, with each frame carrying an 802.1Q tag that holds a 12-bit VLAN ID. Used between switches or toward a router.
- **Native VLAN:** The VLAN whose frames cross a trunk untagged.
- **Inter-VLAN routing:** Traffic between VLANs must pass through a Layer 3 device (router, firewall, or Layer 3 switch).

The 802.1Q tag adds 4 bytes after the source MAC address and contains a 3-bit priority field (PCP), a 1-bit drop-eligible indicator, and the 12-bit VLAN ID.

```mermaid
flowchart TB
    L3["Layer 3 switch or firewall"]
    SW1["Managed switch A"]
    SW2["Managed switch B"]
    L3 -- "Trunk: VLANs 10, 30, 31, 32" --> SW1
    SW1 -- "Trunk: VLANs 31, 32" --> SW2
    SW1 -- "Access VLAN 31" --> PLC1["PLC Cell 1"]
    SW1 -- "Access VLAN 10" --> MGMT["Management laptop"]
    SW2 -- "Access VLAN 31" --> RIO1["Remote I/O Cell 1"]
    SW2 -- "Access VLAN 32" --> PLC2["PLC Cell 2"]
```

**Example (conceptual configuration, Cisco IOS style)**

Syntax differs across vendors. This example shows the logic only.



```
vlan 31
 name Cell1_Control
vlan 32
 name Cell2_Control

interface GigabitEthernet1/0/1
 description PLC Cell 1
 switchport mode access
 switchport access vlan 31

interface GigabitEthernet1/0/24
 description Trunk to core
 switchport mode trunk
 switchport trunk allowed vlan 10,31,32
```

#### Quality of Service (QoS)

QoS lets a switch handle time-sensitive frames ahead of bulk traffic when a port becomes congested.

- **Layer 2 marking:** The 3-bit PCP field in the 802.1Q tag (values 0–7, 7 highest, though common practice often reserves the top values for network control).
- **Layer 3 marking:** DSCP values in the IP header.
- **Queues and scheduling:** Strict priority, weighted round robin, or combinations. Strict priority can starve lower queues if high-priority traffic is excessive.

PROFINET RT frames carry a VLAN priority tag, commonly priority 6 for real-time cyclic data, and EtherNet/IP uses DSCP and CIP priority mappings that vary by configuration. [Unverified: confirm the exact recommended markings in the current protocol and vendor guidelines before configuring.]

QoS only matters when congestion occurs. On a lightly loaded network, it has no visible effect.

#### Multicast Management: IGMP Snooping and Querier

Some industrial protocols, notably EtherNet/IP implicit (produced/consumed) I/O, can use IP multicast. Switches without multicast awareness flood this traffic to every port.

**Internet Group Management Protocol (IGMP)** is how hosts tell the network which multicast groups they want to receive. **IGMP snooping** lets the switch read those membership reports and forward multicast frames only to the interested ports. A device called the **IGMP querier** periodically asks which hosts remain members, which keeps the switch tables current.

Requirements:

- Enable IGMP snooping on every switch in the multicast path and VLAN.
- Ensure exactly one active querier per VLAN. A router or Layer 3 switch can act as the querier, or a managed switch can be configured to do so when no router is present.
- Verify behavior against the device documentation, since defaults and options vary (for example, handling of unknown multicast groups).

```mermaid
sequenceDiagram
    participant Q as IGMP Querier
    participant S as Managed Switch
    participant C as Consumer device
    participant P as Producer device
    Q->>S: General query (periodic)
    S->>C: Forwards query
    C->>S: Membership report for group 239.192.1.5
    Note over S: Snooping records group 239.192.1.5 on the consumer port
    P->>S: Multicast I/O data to 239.192.1.5
    S->>C: Forwarded only to the port with a member
```

#### Redundancy and Loop Prevention

Ethernet frames have no hop count at Layer 2, so a physical loop makes broadcast frames circulate indefinitely (a **broadcast storm**), which can saturate links and halt controllers. Managed switches provide protocols to avoid this while enabling redundant paths.

| Protocol | Standard | Typical recovery | Notes |
| --- | --- | --- | --- |
| STP | IEEE 802.1D | Tens of seconds | Original spanning tree. Slow convergence is usually unsuitable for control |
| RSTP | IEEE 802.1w (now in 802.1D-2004 and 802.1Q) | Often under a few seconds | Common in general-purpose and industrial networks |
| MSTP | IEEE 802.1s | Seconds | Multiple spanning tree instances per VLAN group |
| MRP | IEC 62439-2 | Typically tens of milliseconds, in a ring | Used with PROFINET rings. Requires a Media Redundancy Manager |
| DLR | ODVA, EtherNet/IP | Typically tens of milliseconds, in a ring | Device Level Ring, often built into the end devices |
| PRP / HSR | IEC 62439-3 | Zero recovery time | Parallel or ring-based duplication of frames. Used in demanding applications such as substations |
| Proprietary ring protocols | Vendor specific | Varies | Interoperability limited to the same vendor family |

[Inference: Recovery times depend on ring size, number of devices, switch model, and configuration. Treat published figures as typical values and verify them for the actual design.]

**Example topology**

```mermaid
flowchart LR
    SW1["Switch 1 - ring manager"] --- SW2["Switch 2"]
    SW2 --- SW3["Switch 3"]
    SW3 --- SW4["Switch 4"]
    SW4 --- SW1
    SW1 --- PLC["PLC"]
    SW3 --- IO["Remote I/O"]
```

In a ring using MRP or a similar protocol, one device blocks a port during normal operation to prevent a loop. When a link fails, the blocked port opens, and traffic reroutes the other way around the ring.

**Spanning tree protection features** (names vary by vendor):

| Feature | Purpose |
| --- | --- |
| Edge port / PortFast | Lets ports facing end devices skip the listening and learning delay |
| BPDU guard | Disables an edge port if it receives spanning tree messages, which protects against accidental switches or loops |
| Root guard | Prevents an unexpected switch from becoming the root bridge |

#### Link Aggregation

**Link aggregation** (IEEE 802.1AX, formerly 802.3ad, commonly with LACP) combines several physical links into one logical link, increasing bandwidth and providing failover. Traffic is distributed across links using a hash of address fields, so a single conversation uses one link and does not exceed its speed.

#### Security Features

| Feature | Description |
| --- | --- |
| Disable unused ports | Prevents unauthorized devices from connecting |
| Port security | Limits MAC addresses per port or binds a port to specific addresses |
| 802.1X | Requires authentication before a port forwards traffic |
| DHCP snooping | Allows DHCP offers only from trusted ports |
| Dynamic ARP Inspection | Blocks spoofed ARP packets |
| Storm control | Caps broadcast, multicast, and unknown unicast traffic |
| ACLs | Filter by address and protocol |
| Secure management | Use SSH or HTTPS, SNMPv3, strong credentials, a dedicated management VLAN, and disable unused services |
| Default credential changes | Change the factory username and password on first use |
| Firmware updates | Apply vendor security updates under change control |

These measures support defense-in-depth strategies aligned with standards such as IEC 62443. They do not replace firewalls or network segmentation.

#### Monitoring and Diagnostics

| Capability | Use |
| --- | --- |
| Port statistics | Counters for errors, CRC failures, discards, and utilization show failing cables or connectors |
| Link up/down events | Reveal intermittent connections |
| MAC address table | Locates devices by switch port |
| Port mirroring (SPAN) | Sends a copy of traffic to an analyzer such as Wireshark |
| LLDP neighbor table | Documents which device connects to which port |
| SNMP traps and syslog | Alert on faults and keep a history |
| Industrial protocol diagnostics | A PLC can read switch port status and alarm conditions |
| Cable diagnostics | Some switches report approximate cable faults or length |
| Temperature and power monitoring | Warns of environmental problems and power supply loss |
| Alarm relay contact | A hardwired output that signals a switch fault to a PLC input (model dependent) |

---

### Comparison: Managed vs Unmanaged

| Criterion | Unmanaged | Managed |
| --- | --- | --- |
| Setup | Plug and play | Requires planning and configuration |
| Cost | Lower | Higher |
| Visibility | LEDs only | Statistics, logs, SNMP, protocol diagnostics |
| VLAN support | No | Yes |
| Multicast control | No (floods) | IGMP snooping and querier |
| Redundancy | None | RSTP, MRP, DLR support, link aggregation |
| Security | Minimal | Port security, ACLs, 802.1X, DHCP snooping |
| QoS | None or fixed | Configurable |
| Remote management | No | Yes |
| Replacement effort | Trivial | Requires configuration restore |
| Risk of misconfiguration | None | Present, so process and documentation matter |
| Suitable scale | Small, simple | Small to very large |

---

### Industrial-Grade vs Commercial-Grade Hardware

| Characteristic | Commercial (office) | Industrial |
| --- | --- | --- |
| Operating temperature | Typically 0 to 40 °C | Often −40 to +75 °C or wider, depending on the model |
| Mounting | Desktop or rack | DIN rail, panel, or rack |
| Power input | AC adapter | Wide-range DC input (commonly 12–48 V DC or 24 V DC), often with redundant inputs |
| Enclosure | Plastic | Metal, often fanless |
| Vibration and shock | Not rated | Rated to standards for rail, marine, or factory use |
| Surge and EMC immunity | Basic | Higher immunity rated for industrial environments |
| Ingress protection | None | Some models rated IP30 to IP67 |
| Alarm contacts | Rare | Common |
| Lifecycle | Short | Longer product availability |
| Hazardous locations | Not applicable | Some models are certified for specific zones. Check certifications for the installation |

Using office-grade switches in control cabinets can cause failures due to heat, dust, power quality, and vibration, even when they work well on a bench.

---

### Switch Selection Criteria

| Question | Guidance |
| --- | --- |
| How many ports are needed? | Count devices, uplinks, spares, and growth. A common practice is 20–30% spare ports |
| What speeds are required? | 100 Mbps for most field devices, 1 Gbps for uplinks, servers, and aggregated traffic. Fiber ports for long distances or noisy environments |
| Is multicast used? | If yes, choose managed switches with IGMP snooping and a querier |
| Is redundancy needed? | Choose switches supporting the ring protocol the devices use (for example, MRP for PROFINET or DLR for EtherNet/IP) |
| Is segmentation needed? | Choose managed switches with VLANs, or Layer 3 capability for inter-VLAN routing |
| What environment? | Check temperature, vibration, dust, moisture, and hazardous-area ratings |
| What power is available? | Match the supply voltage and consider redundant power inputs |
| What protocols and diagnostics? | Check support for protocol-specific profiles, device description files, and diagnostics integration with the PLC |
| What vendor support is required? | Consider vendor-validated architectures and compatibility with the PLC platform |
| Who will maintain it? | Select a platform the maintenance team can configure and support |
| What cybersecurity requirements apply? | Check for secure management protocols, role-based access, logging, and firmware update policy |
| PoE needed? | Verify per-port and total power budgets |

#### Port Count and Bandwidth Estimate

A simple capacity check of an uplink compares the sum of expected edge traffic against the uplink speed.

$$U = \frac{\sum_{i=1}^{n} T_i}{C_{uplink}}$$

Here $T_i$ is the average traffic of device $i$ and $C_{uplink}$ is the uplink capacity. Keep $U$ well below 1 (a common planning target is below about 0.5) to leave room for bursts.

**Example**

Twelve devices each exchange about 2 Mbps of cyclic I/O data, so the total is $12 \times 2 = 24$ Mbps. On a 100 Mbps uplink:

$$U = \frac{24}{100} = 0.24$$

This leaves ample headroom. In practice, add the traffic of HMIs, diagnostics, and any video or file transfers to the total.

---

### Network Topologies With Switches

| Topology | Description | Managed switch need |
| --- | --- | --- |
| Star | Each device connects to a central switch | Unmanaged acceptable for small, simple cases |
| Line (daisy chain) | Devices with built-in two-port switches connect in series | A break isolates all downstream devices. Each hop adds latency |
| Ring | Line with both ends joined to form a loop | Requires ring protocol support to avoid storms and recover from a break |
| Tree (hierarchical) | Access switches uplink to distribution and core | Managed switches with VLANs and RSTP common |
| Redundant star or mesh | Multiple uplinks between switches | Requires spanning tree or similar |

Many industrial devices contain an **embedded two-port switch**. This allows line and ring wiring without an external switch, but it is not the same as a managed switch. The embedded switch may offer little or no diagnostics, and a device power loss can interrupt the chain unless the hardware bypasses it. Behavior varies by product.

```mermaid
flowchart TB
    CORE["Core Layer 3 switch"]
    D1["Distribution switch Line 1"]
    D2["Distribution switch Line 2"]
    CORE --- D1
    CORE --- D2
    D1 --- A1["Access switch - Cell 1"]
    D1 --- A2["Access switch - Cell 2"]
    D2 --- A3["Access switch - Cell 3"]
    A1 --- P1["PLC and I/O"]
    A2 --- P2["PLC and drives"]
    A3 --- P3["PLC and HMI"]
```

---

### Commissioning and Configuration Workflow

1. **Plan:** Document the VLANs, IP subnets, device names, port assignments, trunk links, and redundancy design before touching a switch.
2. **Secure the defaults:** Change default passwords, disable unused services (such as Telnet and unneeded web servers), and assign a management IP address in a management VLAN.
3. **Update firmware:** Apply an approved firmware version under change control.
4. **Create VLANs and assign ports:** Define access ports for end devices and trunk ports for uplinks. Restrict allowed VLANs on trunks.
5. **Configure loop protection:** Enable the required redundancy protocol, mark edge ports, and enable BPDU guard on edge ports where appropriate.
6. **Configure multicast handling:** Enable IGMP snooping and ensure one querier per VLAN where multicast I/O is used.
7. **Configure QoS if required:** Match markings to the protocol recommendations.
8. **Apply security:** Disable unused ports, enable port security or 802.1X as the site policy requires, and enable storm control.
9. **Enable monitoring:** Configure SNMPv3, syslog, SNTP, and any PLC integration.
10. **Test:** Verify connectivity, I/O connection status, redundancy failover (for example, by unplugging a ring link), and multicast behavior.
11. **Document and back up:** Save the configuration, record the firmware version, and store it with the project documentation.

**Example: management-plane hardening (conceptual, vendor syntax varies)**



```
hostname CELL1-SW01
no ip http server
ip http secure-server
ip ssh version 2
no service telnet
snmp-server group PLANT v3 priv
logging host 10.20.10.20
ntp server 10.20.10.1
```

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Network slow or unresponsive, all link LEDs blinking rapidly | Broadcast storm from a loop | Find and remove the loop. Enable spanning tree or ring protocol and storm control |
| I/O connection timeouts at the PLC | Multicast flooding, congestion, bad cable, or duplex mismatch | Check port error counters, enable IGMP snooping and a querier, check cables and link negotiation |
| High CRC or FCS error counters on a port | Damaged cable, poor connector, EMI, or duplex mismatch | Replace the cable, check shielding and grounding, check speed and duplex |
| Link flaps up and down | Faulty cable, connector, or device power issue | Review link event logs, swap cable and port |
| Device unreachable after VLAN change | Port in the wrong VLAN, or VLAN not allowed on trunk | Verify access VLAN, trunk allowed list, and native VLAN |
| Device cannot reach another subnet | Missing inter-VLAN routing or gateway | Check Layer 3 routing, gateway setting, and ACLs |
| Device blocked after replacement | Port security tied to the old MAC address | Update the allowed address or clear the secure entry per site procedure |
| Ring recovery slower than expected | Wrong protocol settings, too many devices, or mixed protocols | Verify manager role, timers, and protocol compatibility |
| Multicast reaches all ports | IGMP snooping disabled or no querier | Enable snooping and configure a single querier |
| Duplicate or unexpected DHCP offers | Rogue DHCP server | Enable DHCP snooping with trusted ports only |
| Cannot access the switch management page | Wrong management IP or VLAN, or ACL blocking | Use the serial console or the vendor discovery tool, and review management VLAN settings |

**Useful diagnostic steps**

- Check the **MAC address table** to locate a device by port.
- Read **port counters** (errors, discards, collisions, utilization).
- Use **port mirroring** with Wireshark to see actual traffic.
- Use **LLDP neighbors** to confirm what is connected where.
- Compare the running configuration with the stored backup.

---

### Best Practices

- Use managed switches wherever multicast, redundancy, segmentation, security, or remote diagnostics matter, which includes most plant-floor networks above a small stand-alone machine.
- Choose industrial-grade switches for installation in control cabinets and harsh environments.
- Use one VLAN per function or security zone, matched to one IP subnet, and restrict trunk VLANs to those needed.
- Dedicate a management VLAN and restrict management access.
- Enable the loop-protection or ring protocol that the devices and design call for, and test failover during commissioning.
- Enable IGMP snooping with a querier when multicast I/O is used.
- Use a consistent addressing and port-assignment scheme, and label cables and ports.
- Disable unused ports and unnecessary services, and change all default credentials.
- Keep firmware under change control, and keep configuration backups together with PLC project backups.
- Standardize on a small number of switch models to simplify spares and training.
- Leave spare ports and spare capacity for growth.
- Train maintenance staff on reading switch diagnostics and on the restore procedure for a failed switch.
- Avoid mixing office-grade unmanaged switches into a managed control network, since they can introduce loops, multicast flooding, and unmonitored failure points.

---

**Conclusion**

Unmanaged switches provide simple, low-cost connectivity that suits small, isolated, low-risk systems, but they offer no control over traffic, no diagnostics, and no protection against loops or multicast flooding. Managed switches add VLAN segmentation, QoS, multicast control, redundancy protocols, security features, and rich diagnostics, which are the capabilities that modern PLC and industrial Ethernet networks depend on. Selecting the right class of switch, using industrial-grade hardware, and following a documented configuration and testing process produces a network that is deterministic, secure, diagnosable, and maintainable.

**Related Topics**

- VLANs and 802.1Q trunking
- Spanning tree (RSTP, MSTP) configuration
- Ring redundancy with MRP and DLR
- PRP and HSR zero-recovery redundancy
- IGMP snooping and multicast for EtherNet/IP implicit I/O
- Quality of Service for real-time industrial traffic
- Layer 3 switching and inter-VLAN routing
- Port security, 802.1X, and DHCP snooping
- SNMP and syslog monitoring for OT networks
- Network segmentation and the Purdue model
- IEC 62443 zones and conduits
- Fiber optic and copper cabling for industrial Ethernet
- Time-Sensitive Networking (TSN) and IEEE 1588 PTP
- Network diagnostics with Wireshark