## EtherCAT Topologies and Cabling


### Introduction

EtherCAT supports a wider range of physical topologies than most industrial Ethernet systems: line, tree, star, ring (for cable redundancy), and combinations of these, all without switches. The flexibility comes from the **EtherCAT Slave Controller (ESC)**, which has two to four ports and forwards the master's frame through each open port, then returns it via automatic loopback. Cabling is standard Ethernet copper or fiber, plus the **E-Bus** backplane used inside modular I/O systems.

**Refresher: On-the-fly processing.** In EtherCAT, a single frame originated by the master traverses every slave; each ESC reads outputs from and writes inputs into the frame in hardware as it passes, with forwarding delays of tens to hundreds of nanoseconds per node.

**Refresher: Automatic loopback.** An ESC port with no link partner is closed internally, and the frame is routed back out of the previously used port, so the frame always returns to the master even though the wiring is a line or tree.

**Refresher: Full-duplex Ethernet.** Each 100BASE-TX link has separate transmit and receive pairs, allowing the outgoing and returning frame to share one cable without collisions.

### Key Points

- The **logical topology is always a ring** (frame out and back), while the **physical topology** may be line, tree, star, or ring
- **No switches or hubs** are used inside an EtherCAT segment; junctions are made with multi-port ESCs or dedicated junction devices
- ESCs typically offer **2 to 4 ports**; the port order **0, 1, 2, 3** defines the frame path through a junction
- Standard physical layers: **100BASE-TX** (up to 100 m per segment), **100BASE-FX** (fiber), and **E-Bus** (LVDS, for backplane modules)
- **Cable redundancy** closes a line into a ring by connecting the last slave to a second master port
- **Hot connect** allows groups of slaves to be attached or detached during operation, subject to master and slave support
- Cable quality directly affects availability: frame errors show up as **RX error counters** and **Working Counter** mismatches
- Standard cabling rules (category, shielding, bend radius, grounding) apply; EtherCAT does not need special cable but does demand clean signal integrity
- Connecting an EtherCAT segment to a standard switch is **not** valid; use the master's port or a gateway

### Logical Ring versus Physical Topology

```mermaid
flowchart LR
    M["Master - TX/RX"] -- "Out" --> S1["Slave 1"]
    S1 -- "Out" --> S2["Slave 2"]
    S2 -- "Out" --> S3["Slave 3 - open port closed"]
    S3 -. "Loopback" .-> S2
    S2 -. "Return" .-> S1
    S1 -. "Return" .-> M
```

| Aspect | Description |
| --- | --- |
| Physical line | Devices chained port-to-port; last device has an open port |
| Logical ring | Frame path is out through all devices and back through all devices in reverse order |
| Frame passes each node twice | Once on the way out and once on the return path (line topology) |
| Timing implication | Delay accumulates over twice the node count and cable length |

$$T_{loop} \approx 2 \sum_{i=1}^{N}\left(T_{fwd,i} + T_{cable,i}\right)$$

where $T_{fwd,i}$ is the forwarding delay of node $i$ and $T_{cable,i}$ is the propagation delay of the cable segment (about 5 ns per meter).

### ESC Port Behavior

| Feature | Behavior |
| --- | --- |
| Port numbering | Ports 0, 1, 2, 3 (a 2-port ESC typically uses 0 and 1) |
| Frame entry | Frame normally enters at port 0 (from the master side) |
| Forwarding order | Port 0 → port 3 → port 1 → port 2, then back to port 0 [Inference: order as commonly documented for 4-port ESCs; verify against the ESC datasheet] |
| Closed ports | A port without a link partner is closed; frames skip it |
| Loopback | If no downstream port is open, the ESC reflects the frame to the return path |
| Port status | Link and loop state are readable from the ESC's DL Status register |
| Manual port control | The master can force a port closed via DL Control, useful for redundancy and isolation |

The port ordering matters for topology reconstruction and for predicting propagation delay: a branch on a later port is reached after the earlier branches have been traversed.

### Topology Types

#### Line Topology

Devices are chained one after another using the two ports of each 2-port ESC.

| Property | Details |
| --- | --- |
| Wiring effort | Lowest; short cable runs between neighbors |
| Fault impact | A break or a powered-off device isolates all downstream slaves |
| Delay | Grows linearly with node count |
| Typical use | Machines with linearly arranged I/O and drives |

#### Tree Topology

Branches are created with junction devices (3- or 4-port ESCs, or junction modules).

| Property | Details |
| --- | --- |
| Wiring effort | Shorter total cabling for spread-out layouts |
| Fault impact | A branch failure isolates only that branch (and its sub-branches) |
| Delay | Frame traverses each branch and returns, so the path length includes all branches |
| Typical use | Machines with distinct sections (feeders, stations, robots) |

#### Star Topology

A central junction with several branches, each of which may be a line. Because no switch is involved, the "star" is a tree with a multi-port device in the center.

| Property | Details |
| --- | --- |
| Central device | Multi-port ESC or junction (4-port maximum per ESC; cascade junctions for more) |
| Advantages | Central diagnostics and easy replacement of a branch |
| Limitation | Total ports per junction is bounded by the ESC or junction hardware |

#### Ring Topology (Cable Redundancy)

The last slave in a line connects back to a second port on the master (or to a second master NIC).

```mermaid
flowchart LR
    M["Master - Port A and Port B"] -- "Port A" --> S1["Slave 1"]
    S1 --> S2["Slave 2"]
    S2 --> S3["Slave 3"]
    S3 -- "Return to Port B" --> M
```

| Property | Details |
| --- | --- |
| Normal operation | The master sends the frame from Port A (and typically also Port B); in the intact ring, the frames traverse the line and arrive at the opposite port |
| Cable break | The frame from each port reaches the slaves on its side; the ESC at the break closes the port and loops the frame back, so the master receives partial frames from both ports and combines them |
| Result | All slaves remain reachable after a single cable fault, generally without losing a cycle [Inference: exact behavior depends on the master implementation] |
| Cost | A second Ethernet port on the master and one additional cable |
| Limitation | A second fault partitions the network; maintenance should repair the first fault promptly |

#### Combined Topologies

| Combination | Example |
| --- | --- |
| Line with tree branches | A main line with junctions leading to side branches |
| Redundant ring with branches | Redundancy on the trunk; branches remain single-connected |
| Mixed media | Copper in the cabinet, fiber between distant machine sections |

```mermaid
flowchart TB
    M["Master"] --> S1["Slave 1 - 2 ports"]
    S1 --> J["Junction - 3 ports"]
    J --> B1["Branch 1 Slave A"]
    B1 --> B2["Branch 1 Slave B"]
    J --> C1["Branch 2 Slave C"]
    J --> D1["Branch 3 Slave D"]
    D1 --> D2["Branch 3 Slave E"]
```

### Physical Layers

| Medium | Standard | Distance per segment | Notes |
| --- | --- | --- | --- |
| Copper twisted pair | 100BASE-TX (IEEE 802.3u) | Up to 100 m | Cat 5e or better, typically shielded (S/FTP or SF/UTP) in industrial use |
| Optical fiber | 100BASE-FX | Multimode about 2 km; single-mode farther, depending on the transceiver [Inference: values vary by transceiver] | Immune to EMI, galvanic isolation |
| E-Bus | EtherCAT-specific LVDS | Backplane only (module to module) | Used in modular I/O terminals with integrated connectors |
| Plastic optical fiber (POF) | Vendor-specific | Short distances (tens of meters) | Used in some vendor systems for cost and EMI immunity |
| Gigabit variants | EtherCAT G / G10 | Per the ETG specification | Extends the principle to higher line rates [Inference: verify with current ETG documents] |

**Conversion between media.** Media converters or ESCs with fiber PHYs bridge copper and fiber. Any converter adds latency that must be included in propagation and cycle calculations.

### Cabling Practice

#### Copper Cable Selection

| Parameter | Recommendation |
| --- | --- |
| Category | Cat 5e minimum; Cat 6 or higher gives margin |
| Shielding | Shielded twisted pair for industrial environments |
| Conductor type | Solid for fixed installation; stranded (flexible) for moving parts or drag chains |
| Wire pairs | 100BASE-TX uses two pairs (1-2 and 3-6); four-pair cables are common, and unused pairs may be terminated or unused |
| Connectors | RJ45 for cabinet use; M12 D-coded (4-pin) for machine-mounted devices; IP67-rated types where washdown or dust is present |
| Maximum length | 100 m per segment including patch cords |
| Bend radius | Follow the cable data sheet; tighter limits apply to moving cables |
| Cable colors | Green is the conventional color for EtherCAT cabling in many installations, though this is a convention rather than a requirement |

#### M12 D-coded Pinout (100BASE-TX)

| Pin | Signal |
| --- | --- |
| 1 | TD+ (transmit +) |
| 2 | RD+ (receive +) |
| 3 | TD- (transmit -) |
| 4 | RD- (receive -) |

M12 D-coded pinouts are drawn from common industrial Ethernet practice and should be confirmed against the device manual [Inference].

#### RJ45 Pinout (100BASE-TX)

| Pin | Signal |
| --- | --- |
| 1 | TX+ |
| 2 | TX- |
| 3 | RX+ |
| 6 | RX- |

EtherCAT slave ports use standard MDI/MDI-X handling in the PHY, so straight-through or crossover cables both typically work through auto-crossover. In practice, always use straight-through patch cables for predictability.

#### Shielding and Grounding

| Practice | Rationale |
| --- | --- |
| Ground the cable shield at both ends where the equipotential bonding is good | Provides EMI protection; bonding must be reliable to avoid ground loops |
| Use one-end grounding only when a ground loop risk is documented | Prevents circulating currents in installations with poor potential equalization |
| Separate data cables from power cables | Reduces coupling of interference |
| Cross power cables at right angles | Minimizes induced noise |
| Use dedicated cable trays or separation distances specified by installation guidelines (for example ISO/IEC 11801 and the ETG installation guideline) | Ensures compliance and reliability |
| Terminate connectors using proper tools | Prevents intermittent faults |
| Use fiber where high electrical noise or potential differences exist | Avoids ground loops and EMI entirely |

Refer to the **EtherCAT Installation Guideline (ETG.1600)** and to the cable manufacturer's instructions for site-specific practice [Inference: document numbering as commonly cited; confirm with the ETG].

### Network Size and Delay

| Parameter | Value |
| --- | --- |
| Maximum slaves per segment | 65535 (limited by 16-bit addressing) |
| Typical per-node forwarding delay (100BASE-TX) | About 300 to 500 ns including the PHY, less with faster PHYs [Inference: varies by ESC and PHY] |
| Cable delay | About 5 ns per meter |
| Wire time per byte at 100 Mbit/s | 80 ns |

**Worked example.** A line of 60 slaves with 10 m between devices, using 400 ns forwarding delay per node pass:

$$T_{fwd} = 2 \times 60 \times 400\ \text{ns} = 48\ \mu s$$



$$T_{cable} = 2 \times 60 \times 10\ \text{m} \times 5\ \text{ns/m} = 6\ \mu s$$

The topology contributes about 54 µs to the loop time before adding the frame transmission time and the master's processing and jitter allowance. A tree with the same node count has similar forwarding delay because every node is still visited twice, but the cable length total depends on branch lengths.

$$T_{cycle} \geq T_{frame} + T_{fwd} + T_{cable} + T_{master}$$

### Junctions and Branching

| Junction Type | Description |
| --- | --- |
| Multi-port ESC device | Slave with 3 or 4 ports (for example junction modules or drives with multiple ports) |
| Junction terminal | Dedicated passive-function module that has ESC ports and no I/O |
| Cascaded junctions | Junctions in series to reach more branches |
| Ethernet switch | **Not used** inside EtherCAT segments; a standard switch would break frame handling |
| Switch port on master | Allowed for connecting the master to enterprise or engineering networks through a **separate** NIC, not the EtherCAT line |

**Frame order through a junction.** The ESC forwards the frame to open ports in numeric order after entry, waits for the frames to return on the same ports, and merges them into the return path. Consequently, branches behind later ports see the frame later, which affects Distributed Clocks compensation (measured by the master during startup).

### Hot Connect and Topology Changes

**Hot connect** allows portions of the network to be added or removed at run time, such as tool changers, exchangeable machine modules, or mobile carts.

| Aspect | Details |
| --- | --- |
| Requirement | Slaves at the junction must support the function, and the master must handle the changing WKC |
| Mechanism | The master assigns configured station addresses through explicit alias addressing (a fixed alias in the SII EEPROM or a rotary/DIP switch) so devices are recognized regardless of position |
| Typical use | Tool changers and detachable modules |
| Master handling | The master detects the change through link status and WKC differences, then reconfigures only the affected group |
| Considerations | Group-level Working Counter expectations should be split so that the missing group does not fault the whole network |

**Second address (alias).** Devices can be identified by an alias address stored in the SII EEPROM or set by hardware, allowing the master to find them at any position. This is also useful for replacing devices without re-engineering.

### Cable Redundancy Details

| Element | Details |
| --- | --- |
| Master hardware | Two Ethernet ports (or two NICs) dedicated to EtherCAT |
| Frame handling | Frames are sent on both ports in each cycle; the master compares and merges the returned data |
| Fault detection | Loss of frames on one port, changed link state, and WKC differences reveal the location |
| Fault localization | Reading DL Status and RX error counters from slaves pinpoints the link |
| Repair | Replace the cable during operation; the ring closes automatically |
| Scope | Protects against cable and connector faults, and slave power loss where the slave's port can loop back; a slave failure with no bypass still affects that slave's own I/O |

Redundancy also protects against master-side port faults if the master uses two independent interfaces, though a complete master failure requires **master redundancy** through a hot-standby scheme, which is a separate mechanism [Inference: master redundancy schemes are vendor-specific].

### Power and Powered-off Devices

| Case | Behavior |
| --- | --- |
| Device powered off | A slave without power generally cannot forward frames, so downstream devices are isolated, unless the ESC or a bypass relay provides pass-through [Inference: depends on the device design] |
| Bypass relays | Some junction or I/O devices offer relay-based bypass for tool-changer use |
| E-Bus modules | Modules share power through the backplane; a module removed from the bus interrupts the chain |
| Supply design | Feed critical branch heads from reliable supplies, or use redundancy so branch power is not a single point of failure |

### Example

**Example: Estimating loop delay for different topologies in Python**

The sketch compares the propagation and forwarding contribution for a line and a tree with the same number of devices and cable length. It illustrates the arithmetic only.

```python
def loop_delay_us(nodes, total_cable_m, fwd_ns=400, extra_branch_m=0):
    """Frame visits every node twice and every cable twice."""
    t_fwd = 2 * nodes * fwd_ns / 1000.0                      # µs
    t_cab = 2 * (total_cable_m + extra_branch_m) * 5 / 1000.0  # 5 ns/m, out and back
    return t_fwd, t_cab, t_fwd + t_cab

# Line: 40 devices, 39 segments of 5 m
line = loop_delay_us(nodes=40, total_cable_m=39 * 5)

# Tree: 40 devices, main trunk of 10 segments (5 m) plus 30 branch segments (3 m)
tree = loop_delay_us(nodes=40, total_cable_m=10 * 5 + 30 * 3)

for name, (f, c, t) in {"line": line, "tree": tree}.items():
    print(f"{name:<5} forwarding {f:5.1f} us  cable {c:5.2f} us  total {t:5.1f} us")
```

**Output**

```plaintext
line  forwarding  32.0 us  cable  1.95 us  total  33.9 us
tree  forwarding  32.0 us  cable  1.40 us  total  33.4 us
```

Forwarding delay dominates because it scales with node count, while cable propagation is small at typical machine dimensions. Real designs should use datasheet forwarding delays for the specific ESCs and PHYs and the DC propagation delays measured by the master.

**Example: Reading link and error state with the SOEM master library**

The following C fragment uses **SOEM** (Simple Open EtherCAT Master) to scan the network, print each slave's position, name, and parent-port information, and read the port receive error counter registers. It is a diagnostic sketch for lab or maintenance use.

```c
#include <stdio.h>
#include <string.h>
#include "ethercat.h"

int main(int argc, char *argv[])
{
    char ifname[] = "eth1";
    if (!ec_init(ifname)) { printf("No socket\n"); return 1; }

    if (ec_config_init(FALSE) > 0) {
        printf("%d slaves found\n", ec_slavecount);
        for (int i = 1; i <= ec_slavecount; i++) {
            uint16 rxerr[4] = {0};
            // RX error counters: register 0x0300 (2 bytes per port)
            ec_FPRD(ec_slave[i].configadr, 0x0300, sizeof(rxerr), rxerr, EC_TIMEOUTRET);
            printf("Slave %2d: %-20s  parent=%d  RXerr p0=%u p1=%u p2=%u p3=%u\n",
                   i, ec_slave[i].name, ec_slave[i].parent,
                   rxerr[0], rxerr[1], rxerr[2], rxerr[3]);
        }
    }
    ec_close();
    return 0;
}
```

**Output**

```plaintext
5 slaves found
Slave  1: EK1100                parent=0  RXerr p0=0 p1=0 p2=0 p3=0
Slave  2: EL1008                parent=1  RXerr p0=0 p1=0 p2=0 p3=0
Slave  3: EL2008                parent=2  RXerr p0=0 p1=0 p2=0 p3=0
Slave  4: EL3004                parent=3  RXerr p0=3 p1=0 p2=0 p3=0
Slave  5: EL9011                parent=4  RXerr p0=0 p1=0 p2=0 p3=0
```

Output is illustrative. A steadily increasing counter on a port (here slave 4, port 0) points to a fault on the cable or connector between that slave and its upstream neighbor. The layout of the error counter registers (invalid frame, RX error, forwarded RX error, ECAT processing unit error, lost link) and the meaning of each byte should be verified in the ESC datasheet, and SOEM API details vary by version.

### Design Guidelines

| Guideline | Rationale |
| --- | --- |
| Prefer line or tree topologies that match the machine layout | Minimizes cable and simplifies diagnostics |
| Use fiber for long runs, high-EMI areas, or where potential differences exist | Avoids ground loop and noise problems |
| Group hot-connect sections behind a junction dedicated to that group | Isolates changing sections from the main network |
| Add cable redundancy where downtime is costly | Removes a single cable as a single point of failure |
| Keep total cable segments below 100 m for copper | Avoids signal integrity problems |
| Provide test access (spare junction ports or TAP positions) | Allows captures without disturbing timing |
| Document the topology with device names, positions, port assignments, and cable IDs | Speeds maintenance and replacement |
| Use consistent alias addresses if position independence is needed | Supports device replacement and hot connect |
| Reserve margin in the cycle time for future expansion | Avoids re-engineering when devices are added |
| Do not join an EtherCAT segment to a standard switch | Prevents malformed operation and possible security exposure |

### Connection to Standard Ethernet Networks

| Method | Description |
| --- | --- |
| Second NIC on the master | Separate port for engineering, HMI, or enterprise connectivity |
| Gateway or bridge device | Dedicated EtherCAT-to-Ethernet gateway (for example for Ethernet-based mailbox protocols such as EoE) |
| Firewall and segmentation | Controls traffic between the machine network and the plant network |
| EtherCAT over UDP | Possible for remote communication between masters or tools, but not for the cyclic control network (adds latency and overhead) |

Ethernet over EtherCAT (**EoE**) can tunnel standard Ethernet frames through the EtherCAT network via the mailbox channel, which allows devices like cameras or engineering ports behind an EtherCAT slave, with limited bandwidth compared with a direct switched network.

### Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| WKC lower than expected after a specific slave | Cable break or power loss at that position | Read DL Status and link flags; check the cable and power |
| Increasing RX error counter on one port | Damaged cable, poor connector, EMI, or wrong cable type | Replace the cable; check shielding and routing |
| Lost link counter increments | Intermittent connection or connector vibration | Re-seat or replace the connector; add strain relief |
| Frames lost occasionally | EMI, ground potential problems, or marginal cable length | Improve shielding; use fiber; check bonding |
| Slaves appear in unexpected order | Ports wired to the wrong junction port | Verify wiring against the topology plan and port order |
| Ring redundancy does not switch over | Second master port not connected or not enabled; slave at the break not able to loop back | Check the redundancy configuration and cabling |
| Hot-connect group causes network errors | Expected WKC not split by group; the group is not addressed by alias | Configure the group and alias addressing in the master |
| Cannot capture traffic | Standard switch or mirror port inserted into the line | Use a TAP or a passive inline capture device |
| Long cycle times unexpectedly | Many nodes, large cable lengths, or slow PHYs | Recalculate delays and reduce the node count or use faster hardware |
| Device not detected after replacement | EEPROM alias, ordering, or ESI mismatch | Confirm the identity and alias, and update the master configuration |

Wireshark can dissect EtherCAT with the `ecat` filter. Capture with an inline TAP, since frames traverse the network in a single cycle and a mirror port on a standard switch is not part of a valid EtherCAT topology.

### Security and Reliability Considerations

- Physical access to any cable or open port allows an attacker to connect a rogue master or device, since standard EtherCAT has **no authentication or encryption**; secure enclosures, locked cabinets, and disabled or capped spare junction ports reduce exposure
- Do not leave spare ports at accessible junctions connected to unmanaged devices
- Keep EtherCAT segments physically and logically separate from IT networks; connect only through the master or a controlled gateway
- Treat sudden topology changes (new devices, changed order, altered alias addresses) as events to alarm on, since they may indicate tampering or hardware faults
- Cable redundancy protects availability against single physical faults, but it does not protect against a malicious device on the segment
- Monitor WKC, link status, and error counters continuously to detect degradation before failure

### Conclusion

EtherCAT offers flexible cabling: physically a line, tree, star, or redundant ring, logically a single ring traversed by one frame. Multi-port ESCs create branches without switches, automatic loopback keeps the frame returning to the master, and cable redundancy plus hot connect address availability and modularity. Good results depend on standards-compliant copper or fiber cabling, careful shielding and grounding, an accurate delay budget, correct port and alias planning, and monitoring of link status and error counters so that physical faults are found before they affect the process.

### Related Topics

- EtherCAT Slave Controller ports, DL Control, and DL Status registers
- Frame processing on the fly and the Working Counter
- Distributed Clocks and propagation delay measurement across topologies
- Cable redundancy and master redundancy schemes
- Hot connect groups and alias addressing
- E-Bus and modular terminal systems
- EtherCAT G and G10 for gigabit operation
- EoE (Ethernet over EtherCAT) and gateway use
- Installation guidelines: shielding, grounding, and cable routing
- Diagnostics with RX error counters, SOEM, and Wireshark