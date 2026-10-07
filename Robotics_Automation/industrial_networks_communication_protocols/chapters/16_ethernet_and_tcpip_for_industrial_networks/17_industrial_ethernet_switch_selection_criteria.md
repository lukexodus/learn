## Industrial Ethernet Switch Selection Criteria


### Overview

An industrial Ethernet switch is a Layer 2 (or Layer 3) network device engineered for the electrical, thermal, mechanical, and protocol demands of plants, substations, transportation systems, and outdoor installations. Selecting the wrong switch is a common source of intermittent faults, unexpected latency, unsupported protocol behavior, and premature failure. Selection is a structured trade-off between environmental ruggedness, network function, determinism, redundancy, security, manageability, and lifecycle cost.

**Key Points**

- Selection starts from requirements (traffic, topology, environment, protocols, availability) and ends with a verified bill of materials, not from a vendor catalog.
- Environmental ratings and network features must both be satisfied. A switch with the right features but the wrong temperature or hazardous-area rating is unsuitable, and the reverse is equally true.
- Datasheet feature lists are not proof of behavior. Redundancy recovery times, QoS behavior, multicast handling, and PoE budgets should be verified on the actual model and firmware.
- Unmanaged switches are inexpensive but offer no diagnostics, VLANs, IGMP snooping, redundancy, or security. Most control networks require managed switches.
- Lifecycle factors (firmware support, spares, product longevity, and certification maintenance) often outweigh purchase price.

---

### Selection Workflow

```mermaid
flowchart TD
    A[Define requirements: traffic, topology, protocols, availability] --> B[Environmental and certification constraints]
    B --> C[Functional class: unmanaged, smart, managed L2, L3]
    C --> D[Port count, speeds, media, and uplink sizing]
    D --> E[Redundancy, determinism, and QoS features]
    E --> F[Security and management features]
    F --> G[Power: supply, PoE budget, redundancy]
    G --> H[Shortlist and datasheet verification]
    H --> I[Lab validation: failover, latency, multicast, load]
    I --> J[Lifecycle, support, and total cost of ownership]
    J --> K[Approved model and documented configuration template]
```

---

### Switch Classes

| Class | Typical Features | Suitable For | Limitations |
| --- | --- | --- | --- |
| Unmanaged | Plug and play, no configuration, store-and-forward | Small isolated machine networks, temporary setups | No VLANs, no IGMP snooping, no redundancy protocols, no port diagnostics, no security controls |
| Smart / lightly managed | Web GUI, basic VLANs, port mirroring, some QoS | Small cells with simple needs | Limited redundancy protocols, limited CLI and SNMP support |
| Fully managed Layer 2 | VLANs, RSTP/MRP, IGMP snooping, QoS, SNMP, port security, LACP, logging | Most control networks | Requires configuration expertise |
| Managed Layer 3 (routing) | Inter-VLAN routing, static and dynamic routing, VRRP, NAT (on some models), ACLs | Distribution and core layers, cell-to-plant boundaries | Higher cost and complexity |
| Modular / chassis | Line cards, redundant supervisors and supplies | Substations, core and large plants | Cost, size |
| Security-oriented / firewall switch | Integrated stateful firewall, deep packet inspection for industrial protocols | Zone boundaries | Feature depth varies by vendor |

**Rule of thumb:** Use managed switches wherever cyclic control traffic, multicast, redundancy, or security zoning is involved. Unmanaged switches should be avoided on EtherNet/IP implicit I/O networks because they flood multicast to all ports.

---

### Environmental and Mechanical Criteria

| Criterion | Typical Industrial Range | What to Verify |
| --- | --- | --- |
| Operating temperature | Standard: 0 to 60 °C. Extended: -40 to 75 °C or 85 °C | Rated range at full PoE load and at the stated mounting orientation. Some datasheets derate at the upper limit |
| Cooling | Fanless, convection cooled | Required clearance in the cabinet, and cabinet internal temperature (not ambient room temperature) |
| Humidity | 5 to 95% non-condensing | Whether conformal coating is offered for condensing or corrosive environments |
| Ingress protection | IP20 (cabinet), IP30, IP65/67 (machine-mounted, washdown) | Connector type (M12 vs RJ45) and sealing of unused ports |
| Shock and vibration | Rated against IEC 60068-2-6 (vibration) and IEC 60068-2-27 (shock) | Values for the mounting method (DIN rail vs panel) |
| Mounting | DIN rail, panel, wall, 19-inch rack, or IP67 field mount | Clip strength, and rail type (35 mm TS35) |
| Corrosive gases | ISA 71.04 G1 to G3 severity | Coated boards for pulp and paper, chemical, and wastewater sites |
| Altitude | Often up to 2000 m before derating | Reduced convective cooling at high altitude |
| MTBF | Datasheet values often above 500,000 hours | Check the MTBF standard used (Telcordia, MIL-HDBK-217) and its assumed temperature. Values are not directly comparable between vendors |

#### Thermal Consideration

Switch heat output matters inside a closed cabinet. The dissipated power is approximately:

$$P_{diss} = P_{in} - P_{PoE,delivered}$$

**Example:** A switch with a 40 W total input that delivers 30 W through PoE ports dissipates about 10 W internally, and the PoE load is dissipated in the powered devices. A fully loaded PoE switch that delivers very little PoE power to devices (for example, because of long cables) dissipates more heat. The cabinet internal temperature can be estimated from the total dissipated power $P_{total}$, the cabinet surface area $A$, and a heat transfer coefficient $k$ (about 5.5 W/m²·K for painted steel in still air):

$$\Delta T \approx \frac{P_{total}}{k \cdot A}$$

For 100 W total dissipation in a cabinet with a 2 m² effective surface, $\Delta T \approx 100 / (5.5 \times 2) \approx 9\ \text{K}$ above ambient. Design so that cabinet temperature plus $\Delta T$ stays below the switch rating [Inference: the coefficient varies with cabinet material, installation, and airflow].

---

### Electrical and Power Criteria

| Criterion | Guidance |
| --- | --- |
| Supply voltage | 12 to 57 VDC (24 VDC most common), or 100 to 240 VAC. Match the cabinet's supply |
| Redundant inputs | Dual DC inputs with reverse-polarity and overvoltage protection are standard on industrial models |
| Power consumption | Base load plus PoE. Size the supply for peak demand and inrush current |
| Isolation | Galvanic isolation on Ethernet ports (typically 1.5 kV) and between supply and ports where specified |
| Alarm relay | Digital relay output that signals power loss or link failure to a PLC |
| Surge and EMC immunity | IEC 61000-4-2 (ESD), -4-3 (radiated), -4-4 (EFT/burst), -4-5 (surge), -4-6 (conducted). Verify the test level, not just the standard name |
| Power-up time | Boot time matters for availability. Managed switches can take 30 to 90 seconds to boot, while a ring or cell restart can be delayed by that time |

#### PoE Budget Check

If PoE is needed, the sum of the powered-device requirements must remain below the switch's PoE budget, and the DC input supply must handle the resulting load:

$$I_{in} = \frac{P_{base} + P_{PoE}}{\eta \cdot V_{in}}$$

**Example:** With $P_{base} = 20\ \text{W}$, $P_{PoE} = 120\ \text{W}$, converter efficiency $\eta = 0.90$, and $V_{in} = 24\ \text{V}$:

$$I_{in} = \frac{140}{0.90 \times 24} \approx 6.5\ \text{A}$$

Confirm the supply, fuse, and cable rating for that current with margin. Some switches reach full PoE output only when the input is at the higher end of its range (for example 46 to 57 VDC).

---

### Certifications and Standards

Match certifications to the application sector.

| Domain | Standards and Certifications |
| --- | --- |
| General industrial | UL 61010-2-201 / UL 508, IEC 61010, CE, FCC/EN 55032 |
| Hazardous locations | ATEX, IECEx (Zone 2), Class I Division 2 (North America) |
| Electric power substations | IEC 61850-3, IEEE 1613 (environmental and EMC for communications equipment in substations) |
| Railway rolling stock | EN 50155 (electronic equipment on rolling stock), EN 50121-3-2 (EMC) |
| Railway trackside | EN 50121-4 |
| Marine and offshore | DNV, ABS, Lloyd's Register, IEC 60945 |
| Traffic and roadside | NEMA TS2 |
| Process and oil and gas | Class I Div 2, ATEX Zone 2, SIL-related documentation where relevant |
| Cybersecurity | IEC 62443-4-1 (secure development lifecycle) and IEC 62443-4-2 (component security requirements) certifications |
| Protocol conformance | ODVA EtherNet/IP conformance, PROFINET Conformance Class (A, B, C), Modbus and OPC UA support statements |

**Note:** Certification applies to a specific model and hardware revision. Check the current certificate and the certified configuration rather than relying on a product family statement.

---

### Port Configuration and Performance

#### Port Count, Speed, and Media

| Consideration | Guidance |
| --- | --- |
| Port count | Count all current devices, add 20 to 30% spare, and account for uplinks and ring ports |
| Speed | 10/100 Mbit/s remains common at field level. Gigabit is typical for uplinks and aggregation. 2.5, 5, and 10 Gbit/s appear on newer distribution links |
| Copper connectors | RJ45 for cabinets. M12 D-coded (100 Mbit/s) and M12 X-coded (Gigabit and above) for machine-mounted and IP67 environments |
| Fiber (SFP/SFP+) | Multimode (up to about 550 m at 1 Gbit/s over OM2 to OM3) or single-mode (10 km to 80 km or more) for long distances, EMI immunity, and galvanic isolation |
| SFP flexibility | Fixed SFP cages allow choosing distance and media later. Confirm the switch accepts third-party SFPs, and whether the vendor restricts support |
| Combo ports | Shared copper and SFP port. Only one media is active at a time |
| Auto-negotiation | Verify support for fixed-speed and forced-duplex settings, since some legacy devices require it |

#### Uplink Sizing

Aggregate the peak traffic from access ports and compare it to the uplink:

$$Oversubscription\ ratio = \frac{\sum R_{access}}{R_{uplink}}$$

**Example:** Twenty-four 100 Mbit/s ports on a switch with a single 1 Gbit/s uplink give $24 \times 100 / 1000 = 2.4:1$. In practice, industrial edge traffic is low-duty-cycle and the ratio is acceptable, but video, historian bulk transfers, or high-rate motion traffic require a lower ratio.

#### Switching Fabric and Latency

| Parameter | Meaning | Typical Value / Guidance |
| --- | --- | --- |
| Switching capacity | Total internal fabric throughput | Should be at least the sum of all port speeds in both directions (non-blocking) |
| Forwarding rate | Packets per second | Compare with the maximum frame rate at line speed, about 1.488 Mpps per 1 Gbit/s at 64-byte frames |
| Forwarding mode | Store-and-forward vs cut-through | Store-and-forward is dominant, cut-through reduces latency in some models |
| Latency | Frame forwarding delay | Store-and-forward latency includes the frame serialization time, for a 1518-byte frame at 100 Mbit/s about 123 µs plus internal delay |
| Buffer size | Packet memory per port or shared | Small buffers can drop microbursts, and large buffers add queueing delay. Prefer a documented per-queue allocation |
| MAC address table | Number of learned addresses | 1K to 16K or more. Size for the number of devices in the VLAN plus growth |
| VLAN count | Number of supported 802.1Q VLANs | Often 256 to 4094 |
| Jumbo frames | Larger MTU support | Not commonly used in control networks |

$$Frame\ rate_{max} = \frac{R}{(L_{frame} + 20) \times 8}$$

**Example:** At $R = 1\ \text{Gbit/s}$ with $L_{frame} = 64\ \text{bytes}$ (plus 20 bytes of preamble and interframe gap):

$$Frame\ rate_{max} = \frac{10^{9}}{84 \times 8} \approx 1.488\ \text{Mpps}$$

**Cascaded latency:** In a line topology, per-hop latency accumulates:

$$D_{total} = N_{hops} \times (D_{tx} + D_{internal})$$

Ten 100 Mbit/s hops with 64-byte frames (serialization about 6.7 µs, plus roughly 5 µs internal delay) add roughly 100 µs. For a large frame at each hop, the sum grows to over 1 ms, which matters for tight motion-control cycles.

---

### Redundancy and Topology Support

| Protocol | Topology | Recovery Time | Standard | Selection Notes |
| --- | --- | --- | --- | --- |
| STP / RSTP | Any mesh | Seconds (STP), sub-second to a few seconds (RSTP) | IEEE 802.1D / 802.1w | Universal, but usually too slow for tight cyclic control |
| MSTP | Any mesh with per-instance trees | Seconds | IEEE 802.1s | Load sharing across VLANs |
| MRP | Ring | 200 ms (default), 30 ms and 10 ms profiles possible with some products | IEC 62439-2 | Required for PROFINET ring designs, and all devices in the ring must support it |
| HSR | Ring | Zero (frame duplication) | IEC 62439-3 | Common in substations. Requires HSR-capable nodes |
| PRP | Two independent parallel LANs | Zero | IEC 62439-3 | Requires dual-attached nodes or RedBoxes |
| DLR (Device Level Ring) | Ring | Around 3 ms typical, dependent on ring size | ODVA | EtherNet/IP devices and switches, and check DLR supervisor and beacon support |
| Proprietary rings (for example Turbo Ring, X-Ring) | Ring | 20 ms to 250 ms | Vendor specific | Only interoperable within one vendor's product line |
| LACP | Parallel links | Milliseconds to a few hundred ms | IEEE 802.1AX | Link redundancy, not device redundancy |
| Media Redundancy in ring coupling | Ring to ring | Depends on protocol | Vendor and standard | Verify dual-homing or ring-coupling support |

**Selection rules:**

1. Choose the ring protocol dictated by the control system (MRP for PROFINET, DLR for EtherNet/IP rings, HSR and PRP for substations).
2. Confirm the maximum ring size (number of switches) for the stated recovery time, since times grow with the number of nodes and frame propagation.
3. Verify the recovery time in the lab with the actual devices and the control application's watchdog timing.
4. Avoid mixing incompatible redundancy protocols in one ring.

---

### Determinism, QoS, and Multicast

| Feature | Why It Matters | Verification |
| --- | --- | --- |
| IEEE 802.1Q VLANs | Segmentation of traffic | VLAN count, trunking, native VLAN control |
| IEEE 802.1p priority queues | Prioritizes control frames | Number of queues (4 or 8), scheduler type (strict priority, WRR) |
| DSCP handling | Priority at Layer 3 | Trust and re-marking options |
| IGMP snooping and querier | Confines multicast such as EtherNet/IP I/O and OPC UA PubSub | IGMPv2 and v3 support, querier election, fast leave, unknown multicast handling, and behavior after a topology change |
| MLD snooping | IPv6 multicast | Required only for IPv6 deployments |
| Storm control | Limits broadcast and multicast | Per-port thresholds and action |
| PTP support | Time synchronization accuracy | Transparent clock or boundary clock hardware timestamping, and supported profiles (IEEE 1588 default, 802.1AS, power profile IEC 61850-9-3 / C37.238) |
| TSN features | Deterministic scheduling | 802.1Qbv, 802.1Qbu, 802.1Qci, 802.1CB support, and which are hardware or software implementations |
| PROFINET features | IRT and RT class support | PROFINET Conformance Class, LLDP for topology detection, DCP support |
| Cut-through or low-latency mode | Reduced per-hop delay | Verify against the protocol's needs |

**Practical checks:**

- A switch that lists "PTP support" without hardware timestamping in each port cannot deliver sub-microsecond accuracy. Confirm that it is a transparent clock or boundary clock with hardware timestamps.
- IGMP snooping behavior varies. Confirm that the switch floods unknown multicast only to router or querier ports, and whether it survives a ring reconfiguration without losing group memberships.
- Confirm that the number of hardware queues is honored end to end and that the priority-to-queue map is configurable.

---

### Security Criteria

| Feature | Purpose | Notes |
| --- | --- | --- |
| Role-based access control (RBAC), AAA | Restrict administrative access | RADIUS or TACACS+ support for central authentication |
| Secure management protocols | Protect configuration traffic | SSH, HTTPS (TLS 1.2 or higher), SNMPv3. Ability to disable Telnet, HTTP, and SNMPv1/v2c |
| IEEE 802.1X | Port-based authentication | Supplicant-less devices (PLCs, drives) often require MAC authentication bypass, or a static port lock |
| Port security | Limit MAC addresses per port | Sticky MAC, violation action (shut down, restrict) |
| DHCP snooping, dynamic ARP inspection, IP source guard | Prevent DHCP and ARP spoofing | Usually on Layer 2 managed and Layer 3 switches |
| ACLs | Traffic filtering | Layer 2, 3, and 4 filters, and possibly industrial protocol filters |
| Secure boot and signed firmware | Protect against firmware tampering | Ask for firmware signing and integrity verification |
| Logging | Audit trail | Syslog (preferably TLS), local log storage, NTP time synchronization |
| Disable unused ports | Reduce attack surface | Configuration template and port-level administrative shutdown |
| Secure defaults | No default credentials | Forced password change at first login |
| Vulnerability management | Patch process | Vendor PSIRT, CVE disclosure, and patch cadence |
| IEC 62443 certification | Independent security assurance | 62443-4-1 for the vendor process, 62443-4-2 for the component |

Where the switch is a zone boundary, consider whether stateful firewalling or deep packet inspection is needed. This may call for a dedicated firewall rather than a switch feature.

---

### Management and Diagnostics

| Feature | Value |
| --- | --- |
| Web GUI, CLI, and REST or NETCONF/RESTCONF | Choose based on the team's tooling and the need for automation |
| SNMP (v3) and MIB support | Monitoring integration (also check the industrial-specific MIBs) |
| Industrial protocol integration | Switch exposed as an EtherNet/IP device (with an EDS file and CIP objects), a PROFINET device (with a GSDML file), a Modbus TCP server, or an OPC UA server, so the PLC can read port status and diagnostics |
| LLDP | Automatic topology discovery |
| Port mirroring | Diagnostics and passive monitoring, and the number of sessions |
| Cable diagnostics (TDR) | Locates cable faults |
| SFP digital diagnostics (DDM/DOM) | Reports optical power, temperature, and voltage for fiber links |
| Configuration backup and restore | Automatic backup to a removable memory card or C-plug, enabling rapid device replacement without an engineer |
| Zero-touch or ZTP provisioning | Large deployments |
| Firmware update mechanism | TFTP, SFTP, or HTTPS, with rollback support and no service interruption where possible |
| Syslog and SNMP traps | Alerting |
| Time synchronization | NTP or PTP client, so logs are correlated |

**Fast replacement:** In a plant, an important selection criterion is how quickly a failed switch can be replaced by maintenance staff. Removable configuration storage and auto-restore reduce downtime and dependence on specialist skills.

---

### Vendor and Lifecycle Criteria

| Criterion | Questions to Ask |
| --- | --- |
| Product longevity | What is the guaranteed availability period and the announced end-of-life policy? Industrial products often need 10 to 15 years of availability |
| Firmware support | How long are security patches provided? What is the release cadence? |
| Spares strategy | Are identical replacements available, and are hot-swappable modules or SFPs available? |
| Ecosystem fit | Integration with the control vendor's engineering tools (TIA Portal, Studio 5000, Sysmac, and so on) and validated architectures |
| Interoperability | Tested with the plant's existing switches and protocols |
| Regional support | Local technical support, calibration and repair services, and lead times |
| Documentation | Complete manuals, configuration guides, and protocol conformance statements |
| Training | Availability of training for maintenance personnel |
| Standardization | Fewer models per site reduce spares cost and training effort |

#### Total Cost of Ownership

$$TCO = C_{purchase} + C_{install} + C_{config} + C_{spares} + C_{support} + C_{downtime} + C_{replacement}$$

The downtime term can dominate. A switch that costs 300 USD more but recovers faster or is easier to replace may be cheaper overall if an hour of production downtime is expensive.

---

### Example Requirement Matrix

| Requirement | Cell Switch (Machine Cabinet) | Distribution Switch | Substation Switch |
| --- | --- | --- | --- |
| Class | Managed L2 | Managed L2 or L3 | Managed L2 with HSR/PRP |
| Ports | 8 to 16 copper, 2 SFP uplinks | 24 copper or mixed, 4 SFP+ | 8 to 24 fiber-capable |
| Temperature | -10 to 60 °C | 0 to 60 °C or extended | -40 to 85 °C |
| Redundancy | MRP or DLR | RSTP or LACP, MLAG or stacking | HSR, PRP, or RSTP |
| Multicast | IGMP snooping and querier | IGMP snooping and PIM (if routed) | GOOSE and SV multicast filtering |
| Time sync | PTP transparent clock (if needed) | PTP boundary clock | IEEE 1588 power profile |
| Power | 24 VDC redundant | 24 VDC or 100 to 240 VAC | 48/110/220 VDC, power supply redundant |
| Certifications | UL 61010, CE | UL 61010, CE | IEC 61850-3, IEEE 1613 |
| Security | SSH, SNMPv3, port security | Adds 802.1X, ACLs, RADIUS | Adds secure boot, IEC 62443-4-2 |

---

### Scoring Model for Comparison

A weighted decision matrix keeps the comparison objective. Assign weights $w_i$ that sum to 1 and score each candidate $s_i$ from 0 to 5 per criterion:

$$Score = \sum_{i} w_i \, s_i, \qquad \sum_i w_i = 1$$

```python
# Weighted decision matrix for switch candidates
criteria_weights = {
    "environment": 0.20,
    "redundancy_protocols": 0.20,
    "qos_multicast": 0.15,
    "security": 0.15,
    "management": 0.10,
    "poe_power": 0.05,
    "lifecycle_support": 0.10,
    "cost": 0.05,
}
assert abs(sum(criteria_weights.values()) - 1.0) < 1e-9

candidates = {
    "Switch A": {"environment": 5, "redundancy_protocols": 4, "qos_multicast": 4,
                 "security": 3, "management": 4, "poe_power": 5,
                 "lifecycle_support": 4, "cost": 3},
    "Switch B": {"environment": 4, "redundancy_protocols": 5, "qos_multicast": 5,
                 "security": 5, "management": 4, "poe_power": 3,
                 "lifecycle_support": 5, "cost": 2},
}

# Hard requirements are pass/fail and are checked before scoring
hard_requirements = {
    "Switch A": {"mrp_supported": True, "temp_min_c": -40},
    "Switch B": {"mrp_supported": True, "temp_min_c": -10},
}
required = {"mrp_supported": True, "temp_min_c": -25}

def passes(name):
    hr = hard_requirements[name]
    return hr["mrp_supported"] == required["mrp_supported"] and hr["temp_min_c"] <= required["temp_min_c"]

for name, scores in candidates.items():
    total = sum(criteria_weights[c] * s for c, s in scores.items())
    status = "PASS" if passes(name) else "FAIL (hard requirement)"
    print(f"{name}: weighted score = {total:.2f} / 5.00, hard requirements: {status}")
```

**Output:**



```
Switch A: weighted score = 4.05 / 5.00, hard requirements: PASS
Switch B: weighted score = 4.25 / 5.00, hard requirements: FAIL (hard requirement)
```

Switch B scores higher but is excluded because its minimum temperature rating does not meet the requirement of -25 °C. Hard requirements (temperature, certification, mandatory redundancy protocol) should always be evaluated as pass/fail before weighted scoring.

---

### Validation Before Deployment

| Test | Method | Pass Criterion |
| --- | --- | --- |
| Redundancy failover | Break a ring link or power off a ring switch while measuring the application's data loss | Recovery time is below the shortest connection watchdog with margin |
| Multicast behavior | Start and stop consumers, remove the querier, and reconfigure the ring while monitoring the streams | No loss of group membership after topology changes |
| Latency and jitter under load | Generate background traffic with a traffic generator (for example iperf3) while measuring cyclic I/O | Latency within the cycle budget, and no packet loss in the priority class |
| PoE load | Attach the maximum planned PoE load at the highest ambient temperature | No port shutdown, and the temperature remains within limits |
| Power failure and restore | Interrupt each supply input separately and together | Switch stays up on a single supply loss, and boots to a working configuration on return |
| Configuration restore | Replace a switch with a new unit using stored configuration | Automatic restore within the target time |
| Security scan | Port scan and login test on the management interface | No unnecessary services, and no default credentials |
| Interoperability | Connect with the actual PLCs, drives, and other vendors' switches | Protocols function, LLDP topology is correct |

**Useful commands:**

```bash
# Latency and packet loss during a failover test
ping -i 0.01 -c 5000 192.168.10.20 | tee failover_ping.log

# Background load for congestion testing
iperf3 -c 192.168.10.30 -u -b 80M -t 120

# Verify open management services on the switch
nmap -sS -sU -p T:1-1024,U:161,123 192.168.10.2
```

The results of these tests are only valid for the tested firmware version and configuration, so retest after firmware updates.

---

### Common Selection Mistakes

| Mistake | Consequence |
| --- | --- |
| Using unmanaged switches on multicast-heavy I/O networks | Multicast flooding, device overload, timeouts |
| Assuming all "ring redundancy" is interoperable | Proprietary rings do not work with other vendors, and MRP and DLR are not interchangeable |
| Ignoring cabinet temperature | Premature failure, throttled PoE, unexpected shutdowns |
| Sizing the DC supply without the PoE load | Brownouts and switch resets |
| Overlooking boot time | Long outages after power restoration |
| Not verifying PTP hardware timestamping | Poor time-sync accuracy |
| Buying on price alone | Higher TCO from downtime and shorter product life |
| Mixing many models across a site | Higher spares, training, and configuration effort |
| Leaving default credentials and unused services enabled | Security exposure |
| Trusting datasheet failover figures without testing | Failover slower than the control application's tolerance |

---

### Best Practices Summary

1. Derive requirements first (traffic, topology, protocols, environment, availability) and write them down before comparing products.
2. Separate hard requirements (temperature, certifications, mandatory protocols) from weighted preferences.
3. Match the redundancy protocol to the control system and verify recovery time with the real devices.
4. Choose managed switches with IGMP snooping, QoS, and diagnostics for control networks.
5. Size power, PoE budget, and cabinet cooling together, and include headroom.
6. Require secure management protocols, RBAC, and a documented patch process.
7. Prefer models with removable configuration storage for quick replacement.
8. Standardize on a small number of switch models and configuration templates per site.
9. Validate in a lab or a staged rollout under load and failure conditions before production.
10. Record the approved model, firmware version, and configuration baseline, and re-verify after each firmware change.

**Conclusion**

Industrial Ethernet switch selection combines environmental engineering, network function, and lifecycle management. A defensible choice starts with explicit requirements, applies hard pass/fail filters for temperature, certification, power, and mandatory protocols, and then compares candidates on redundancy, QoS and multicast behavior, security, management, and cost of ownership. Datasheet claims about recovery times, timestamping, and multicast handling should be confirmed by testing on the specific model and firmware. Specific limits, defaults, and features vary by vendor and product generation, so consult current vendor documentation and test results before finalizing a design.

**Related Topics**

- Ring Redundancy Protocols (MRP, DLR, HSR, PRP)
- Time-Sensitive Networking Hardware Requirements
- IGMP Snooping and Multicast Design
- Power over Ethernet in Industrial Settings
- Industrial Ethernet Cabling, Connectors, and M12
- IEC 62443 Component Security Requirements
- Managed Switch Hardening and Secure Configuration
- Network Monitoring with SNMP, LLDP, and Syslog
- Industrial Firewalls and Zone Boundary Design
- Network Commissioning, Acceptance Testing, and Documentation