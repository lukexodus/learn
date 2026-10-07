## Brownfield Migration and Coexistence Design


### Purpose and Scope

Brownfield migration is the process of modernizing, restructuring, or extending an operating industrial network without a clean-slate rebuild. Coexistence design is the set of architectural techniques that allow legacy and new network elements (switches, protocols, addressing schemes, security zones, controllers, and fieldbuses) to operate side by side, safely and predictably, for as long as the transition requires, which can be months or many years.

Brownfield conditions differ from greenfield design in several ways:

- **The plant is running.** Production schedules, safety obligations, and batch or continuous process constraints limit when and how changes can be made. Outage windows may occur only a few times per year.
- **Documentation is incomplete or wrong.** Drawings, address lists, and configurations drift from reality. Undocumented devices, serial-to-Ethernet gateways, and unmanaged switches are common.
- **Devices have long lifecycles and limited capability.** Controllers, drives, and instruments may be 15 to 30 years old, may support only IPv4, only 10 Mbit/s half-duplex, only static addressing, or only a legacy protocol, and may not support modern security features.
- **Dependencies are hidden.** Hard-coded IP addresses in PLC logic, HMI tag sources, historian collectors, and vendor tools create coupling that surfaces only when something changes.
- **Vendor and warranty constraints apply.** OEM machines may have certified configurations, fixed addressing, or support agreements that restrict modification.
- **Risk tolerance is low.** A failed migration step can stop production or create a safety hazard, so each step needs a tested rollback.

**Key Points**

- Discover the actual state first, using passive methods, before designing the target.
- Define the target architecture, then plan the migration as a sequence of small, independently reversible steps.
- Use coexistence mechanisms (overlay addressing, NAT, protocol gateways, transparent firewalls, parallel networks) to avoid forcing changes on devices that cannot change.
- Migrate from the top of the architecture downward and from the least critical zones to the most critical, so that early steps deliver risk reduction with low production impact.
- Treat every step as a change with a documented test plan, success criteria, rollback trigger, and rollback procedure.
- Maintain a current inventory and baseline throughout, since the baseline is both the migration input and the verification reference.
- Plan the retirement of coexistence scaffolding (temporary NAT, secondary addresses, gateways), or it becomes permanent technical debt.

---

### Typical Brownfield Starting Conditions

| Condition | Description | Risk |
| --- | --- | --- |
| Flat network | A single large VLAN and subnet carrying controllers, HMIs, servers, and sometimes office devices | Broadcast storms, lateral movement of malware, no policy enforcement points |
| Direct IT/OT connectivity | Plant devices reachable from the corporate network, sometimes through a single router | Exposure to enterprise threats, no brokered boundary |
| Unmanaged switches | Commodity switches with no VLAN, snooping, or monitoring capability | No segmentation, no visibility, no multicast control |
| Mixed generations | Several vintages of switches and controllers with different protocol versions | Interoperability gaps, firmware-dependent behavior |
| Legacy fieldbus and serial | Modbus RTU, DH-485, Profibus DP, DeviceNet, and similar, with gateways to Ethernet | Single points of failure in gateways, limited bandwidth |
| Hard-coded addressing | IP addresses embedded in programs and HMI projects | Renumbering is expensive and error-prone |
| Overlapping or conflicting address space | Duplicate subnets across sites or machines, or overlap with IT space | Routing failures, NAT dependence |
| Undocumented connections | Vendor modems, laptops left connected, wireless bridges | Unknown attack surface |
| Obsolete operating systems | Unpatched Windows or embedded systems that cannot be upgraded | Compensating controls required |
| Spanning-tree or ring designs of unknown topology | Loops and redundant paths added over time | Unpredictable convergence |

---

### Migration Drivers and Objectives

| Driver | Typical objective |
| --- | --- |
| Cybersecurity risk reduction | Introduce zones, conduits, an industrial DMZ, and monitoring (IEC 62443 alignment) |
| Reliability and performance | Remove flat-network instability, segment broadcast and multicast domains |
| End-of-life equipment | Replace unsupported switches, controllers, or protocols |
| Capacity growth | Move from 100 Mbit/s to 1 Gbit/s or 10 Gbit/s backbones, add new lines |
| Standardization | Adopt a consistent addressing, VLAN, and device naming scheme |
| Digital transformation | Enable data flow to analytics, MES, and cloud services through secure paths |
| Consolidation and acquisition | Merge networks from multiple plants or companies |
| Regulatory compliance | Meet sector-specific requirements for segmentation, remote access, and logging |

Express objectives as measurable outcomes (for example, "no direct path from enterprise to Level 1 and Level 2 devices," "all cells isolated in their own VLAN with a documented conduit," "ring recovery under 50 ms," "100 percent of devices in the asset inventory").

---

### Phase 1: Discovery and Baseline

#### Passive Discovery First

Active scanning can crash fragile devices (old PLC network stacks, serial gateways, and instruments are known to fail under port scans). Prefer passive methods and use active methods only with vendor-approved, device-aware tools and during controlled windows.

| Method | What it reveals | Notes |
| --- | --- | --- |
| Switch tables (MAC, ARP, CDP/LLDP neighbors) | Connected devices, topology, port mapping | Low risk, requires managed switches |
| SPAN or TAP-fed passive monitoring | Protocols, communication pairs, rates, multicast groups, undocumented devices | Preferred. A TAP gives complete capture, and a SPAN session can drop frames or load the switch. |
| Controller and engineering project files | Configured I/O connections, IP addresses, update rates, tag sources | Authoritative for planned communication relationships |
| HMI, SCADA, and historian configuration | Data source addresses, polling groups | Reveals upper-level dependencies |
| Firewall and router configuration | Routes, NAT, ACLs | Reveals implicit policy and legacy exceptions |
| DHCP and DNS logs | Dynamic devices and name usage | May show devices not otherwise documented |
| Physical walk-down | Cabling, unmanaged switches, media converters, wireless bridges | Catches items invisible to the network |
| Interviews | Operational knowledge, upcoming changes, tribal knowledge | Validates and complements technical data |

#### Deliverables of Discovery

1. **Asset inventory:** device, role, vendor, model, firmware, IP and MAC, location, switch and port, protocols, criticality.
2. **Communication matrix:** source, destination, protocol, port, direction, rate, and purpose (a flow map).
3. **Topology map:** physical and logical, including redundancy mechanisms and spanning-tree roots.
4. **Address and VLAN map:** subnets in use, overlaps, gaps, and conflicts.
5. **Constraint register:** devices that cannot be changed (fixed address, no VLAN tag support, no 802.1X, single-speed ports), maintenance windows, vendor restrictions.
6. **Baseline measurements:** utilization, packet rates, multicast rates, latency, controller connection health, and error counters, captured across representative production cycles including peaks.

Capture baselines over a period long enough to include shift changes, batch starts, recipe downloads, backup windows, and alarm events. A baseline taken during a quiet period understates real load.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 220" width="900" height="220" role="img">
<title>(svg_diagram) Brownfield Migration Phases</title>
<rect x="0" y="0" width="900" height="220" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">(svg_diagram) Brownfield Migration Phases</text>
<rect x="10" y="60" width="130" height="80" fill="#a8d0f0" stroke="#333" />
<text x="75" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">1. Discover</text>
<text x="75" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">inventory, flows,</text>
<text x="75" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">baseline</text>
<rect x="155" y="60" width="130" height="80" fill="#b5e0b0" stroke="#333" />
<text x="220" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">2. Design</text>
<text x="220" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">target, zones,</text>
<text x="220" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">address plan</text>
<rect x="300" y="60" width="130" height="80" fill="#f4c27a" stroke="#333" />
<text x="365" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">3. Plan</text>
<text x="365" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">stages, coexistence,</text>
<text x="365" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">rollback</text>
<rect x="445" y="60" width="130" height="80" fill="#f0e07a" stroke="#333" />
<text x="510" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">4. Stage</text>
<text x="510" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">lab test, pre-</text>
<text x="510" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">configure</text>
<rect x="590" y="60" width="130" height="80" fill="#e8b0b0" stroke="#333" />
<text x="655" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">5. Cut over</text>
<text x="655" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">in windows, verify,</text>
<text x="655" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">roll back if needed</text>
<rect x="735" y="60" width="150" height="80" fill="#d9d9d9" stroke="#333" />
<text x="810" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">6. Retire</text>
<text x="810" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">remove scaffolding,</text>
<text x="810" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">update records</text>
<line x1="140" y1="100" x2="155" y2="100" stroke="#333" />
<line x1="285" y1="100" x2="300" y2="100" stroke="#333" />
<line x1="430" y1="100" x2="445" y2="100" stroke="#333" />
<line x1="575" y1="100" x2="590" y2="100" stroke="#333" />
<line x1="720" y1="100" x2="735" y2="100" stroke="#333" />
<text x="450" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Repeat phases 4 to 6 for each zone or cell. Update baseline and inventory after every stage.</text>
</svg>

---

### Phase 2: Target Architecture and Gap Analysis

Define the end state using the reference models the organization follows:

- **Purdue model / ISA-95 levels** for functional layering, with a Level 3.5 industrial DMZ between OT and IT.
- **IEC 62443 zones and conduits** for security partitioning and target security levels.
- **Hierarchical addressing** with one subnet per VLAN and one VLAN per zone (see addressing and segmentation practices).
- **Cell/area zone architecture** for real-time Layer 2 domains, with Layer 3 boundaries between cells.
- **Redundancy architecture** appropriate to the protocols and timing needs (ring, PRP/HSR, redundant uplinks with RSTP, routed access).

Then perform a **gap analysis**: for each element of the current state, record the target state, the change required, the dependencies, the risk, and whether the device can support the target at all.

| Element | Current | Target | Gap | Constraint |
| --- | --- | --- | --- | --- |
| Plant backbone | Unmanaged 100 Mbit/s star | Managed 1 Gbit/s redundant ring or routed core | Replace switches, add VLAN support | Cabling reuse, outage windows |
| Cell network | Shared flat VLAN | One VLAN per cell, Layer 3 gateway with ACLs | Create VLANs, subnets, gateways | Hard-coded addresses in PLC logic |
| IT/OT boundary | Single router, any-any | Firewall pair plus DMZ | Insert DMZ and brokered services | Historian and MES integration changes |
| Remote access | Vendor modems and VPNs into the plant | PAM jump host in DMZ | Re-route vendor access | Vendor contracts |
| Legacy serial devices | Terminal servers on flat LAN | Isolated serial gateway zone | Place in a dedicated VLAN with ACLs | Gateway firmware limits |

Classify each gap as **must-fix** (safety, reliability, compliance driver), **should-fix**, or **opportunistic** (do when the equipment is touched anyway). This produces the prioritized backlog that drives the roadmap.

---

### Migration Strategies

Several strategic patterns exist. Most real programs combine them.

| Strategy | Description | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- | --- |
| Big bang (rip and replace) | Replace the whole network during a long shutdown | Fast, no coexistence complexity | High risk, requires long outage, no incremental learning | Small plants, planned turnarounds, new lines |
| Phased by zone | Migrate one area, cell, or line at a time | Limits blast radius, builds experience | Longer duration, long coexistence period | Most manufacturing plants |
| Layered (overlay) | Build the new architecture on top of or beside the old, then move devices over gradually | Allows parallel running and testing | Requires duplicate infrastructure and space | Plants with spare capacity and cabling |
| Parallel network (shadow) | Stand up a complete new network and cut devices over individually | Excellent rollback (move device back) | Highest equipment and cabling cost | Critical continuous processes |
| Top-down | Start at the IT/OT boundary and move downward | Early risk reduction, minimal plant-floor impact | Floor-level issues remain until later phases | Cybersecurity-driven programs |
| Bottom-up | Start at cells and work toward the core | Early local reliability gains | Core limits remain, may require rework | Reliability-driven programs |
| Opportunistic (lifecycle-driven) | Migrate each area when its equipment is replaced or a project touches it | Lowest incremental cost | Slow, risk of inconsistency | Large, long-lived facilities |
| Strangler pattern | New services and zones take over functions incrementally while the legacy element shrinks | Gradual, reversible | Needs clear interfaces | Systems with separable functions |

**Recommended general sequence** (phased, top-down then outward):

1. Establish visibility (passive monitoring, inventory) with no production impact.
2. Introduce the industrial DMZ and control IT/OT flows.
3. Build the new core or distribution layer alongside the old.
4. Migrate cells one at a time, starting with low-criticality areas.
5. Isolate and wrap legacy and unpatchable devices.
6. Migrate high-criticality areas last, with the most rehearsal.
7. Retire the legacy infrastructure and coexistence scaffolding.

---

### Coexistence Techniques

#### Addressing Coexistence

| Technique | Description | Use | Cautions |
| --- | --- | --- | --- |
| Secondary IP addresses on Layer 3 interfaces | A VLAN interface carries both the old and new subnet temporarily | Lets old and new addressing coexist on one VLAN during renumbering | Temporary only. Complicates routing and ACLs. Some platforms limit secondary addresses. |
| Dual addressing on devices | Device holds both old and new address | Where the device supports multiple addresses | Many industrial devices do not. |
| 1:1 static NAT at the cell boundary | Maps a machine's fixed internal subnet to a unique plant subnet | OEM equipment with fixed addressing, overlapping subnets | Breaks protocols that embed addresses. Hides true addresses. Needs documentation. |
| Renumber in place by cell | Change addresses cell by cell during a window | Preferred long-term outcome | Requires updating all dependents. |
| DHCP with reservations or Option 82 | Move devices that support DHCP or BOOTP to server-managed addressing | Simplifies later replacement | Not all devices support it. |
| Overlay supernet | Allocate the new plan from a distinct supernet so old and new never overlap | Avoids collisions during migration | Needs routing between old and new spaces. |

**Example: temporary secondary addressing during a cell renumbering (Cisco IOS-style, syntax varies by platform)**



```
interface Vlan67
 description Cell 03 gateway
 ip address 10.12.67.1 255.255.255.0
 ip address 192.168.10.1 255.255.255.0 secondary
```

Devices on the legacy `192.168.10.0/24` subnet continue to reach the gateway while devices are moved to `10.12.67.0/24`. The legacy subnet is removed from the interface only after verification that no device still uses it.

#### Dependency Update Checklist for Renumbering

When a device address changes, every system referencing it must change in the same window:

- Controller I/O configuration and message instructions (producer/consumer tags, MSG paths).
- HMI and SCADA data sources and alarm servers.
- Historian collector and OPC server configurations.
- Other controllers that communicate with it.
- Firewall rules, ACLs, and NAT entries.
- DNS records, DHCP reservations, and monitoring configuration.
- Vendor remote-access whitelists and licensing tied to IP or MAC.
- Documentation and IPAM records.

#### Protocol Coexistence

| Scenario | Technique |
| --- | --- |
| Legacy serial (Modbus RTU, DH-485, Profibus DP) with new Ethernet network | Protocol gateways or serial device servers, isolated in a dedicated zone and VLAN with tight ACLs |
| Old fieldbus (DeviceNet, Profibus) alongside EtherNet/IP or PROFINET | Linking devices and gateways, with data mapped into the controller |
| Controllers from different vendors | Standard protocols (OPC UA, Modbus TCP) or a gateway layer |
| Legacy OPC Classic (DCOM) | OPC UA wrapper or tunneler, to avoid exposing DCOM across zones |
| Real-time Layer 2 protocols to be segmented | Keep the controller and its devices in the same VLAN, and apply Layer 3 policy only at the cell boundary |
| Multicast-dependent I/O in a network being segmented | Verify IGMP snooping and queriers, and convert single-consumer connections to unicast where possible |

Gateways introduce a **single point of failure and a latency contribution**. Document each gateway's throughput limit and failure behavior, and consider redundant gateways for critical data paths.

#### Network Infrastructure Coexistence

- **Mixed switch generations:** keep spanning-tree interoperation in mind. Mixing RSTP and legacy STP, or different vendors' ring protocols, can cause unexpected convergence. Define the spanning-tree root explicitly in the new design and test interaction at the boundary between old and new domains.
- **Speed and duplex mismatches:** legacy devices that cannot autonegotiate may need fixed settings. Verify both ends match, since a mismatch produces errors that look like intermittent faults.
- **VLAN tagging and native VLAN:** old unmanaged switches pass tagged frames unpredictably (some drop them, some pass them). Do not place unmanaged switches in the path of tagged trunks.
- **Ring and redundancy protocol boundaries:** MRP, DLR, RSTP, and proprietary rings must not be joined without a defined interconnect. Use the vendor-supported coupling method.
- **Power over Ethernet and cabling:** verify cable category and length for any speed upgrade. Older cabling may not support 1 Gbit/s over the same runs.
- **Management coexistence:** managed and unmanaged devices will coexist. Plan management VLANs and SNMP or syslog collection to cover the new devices while accepting limited visibility into the old ones.

#### Security Coexistence

- **Transparent (bridge-mode) firewalls** can be inserted in front of a cell or critical device without changing IP addresses, enforcing policy while renumbering remains impractical. Behavior varies by firewall; confirm that required Layer 2 protocols (for example, multicast, PROFINET DCP, LLDP) are passed or intentionally blocked.
- **Compensating controls** protect devices that cannot be patched or hardened: network isolation, allow-list firewall rules, protocol-aware deep packet inspection, passive monitoring, and strict physical and logical access control.
- **Virtual patching** at an inline firewall or IPS can mitigate known vulnerabilities in unpatchable devices, with careful testing to avoid blocking valid traffic.
- **Allow-listing in learn mode:** run new firewall rules in **log-only (permit and log)** mode first to confirm the communication matrix, then switch to enforcement.
- **Legacy authentication:** where devices cannot do 802.1X, use MAC authentication bypass, static port assignment, or port security as an interim control.

```mermaid
flowchart TD
    subgraph LEG[Legacy flat network]
        L1[Legacy PLC 192.168.10.20]
        L2[Legacy HMI 192.168.10.100]
        L3[Serial gateway 192.168.10.50]
    end
    TFW{{Transparent firewall - bridge mode}}
    subgraph NEWCORE[New segmented architecture]
        GW[New L3 gateway and cell VLANs]
        DMZ[Industrial DMZ]
        MON[Passive monitoring]
    end
    subgraph IT[Enterprise IT]
        ERP[Business systems]
    end
    LEG --> TFW --> GW
    GW --> DMZ --> IT
    TFW -.-> MON
    GW -.-> MON
```

In the figure, legacy devices keep their addresses behind a transparent firewall while the new architecture grows around them. Later steps renumber the legacy devices into cell VLANs and remove the temporary bridge.

---

### Phase 3: Migration Planning

#### Decompose into Reversible Steps

Divide the program into stages sized so that each can be completed, verified, and rolled back within a single maintenance window. A stage should change one class of thing at a time (for example, "install new switches in parallel without moving devices," then "move devices," then "enable policy"). Avoid combining infrastructure replacement, renumbering, and policy enforcement in the same window.

| Stage type | Typical content | Production impact |
| --- | --- | --- |
| Preparatory (no impact) | Install passive monitoring, document, pre-stage and test configurations, pull new cabling, add new switches in standby | None |
| Parallel build | Bring up new infrastructure alongside old, connected but carrying no production traffic | None to minimal |
| Device cutover | Move devices to new ports, VLANs, or addresses | Brief per device or cell |
| Policy enforcement | Enable ACLs and firewall rules after log-only validation | Low if validated |
| Decommission | Remove old equipment and temporary mechanisms | None to minimal |

#### Sequencing Principles

- **Do the invisible first:** monitoring, documentation, and DMZ construction before anything on the plant floor.
- **Start with the least critical and most representative cell** to prove the pattern. Use the results to refine procedures.
- **Migrate related devices together:** a controller and its I/O, drives, and HMI as a unit, since Layer 2 protocols and tag references couple them.
- **Respect process dependencies:** do not migrate two interdependent areas in the same window unless required.
- **Align with natural outages:** annual turnarounds, scheduled maintenance, line changeovers.
- **Keep high-criticality and safety systems for last**, with the most rehearsal and strictest rollback criteria.
- **Limit concurrent change:** one change window should have one primary change owner and a defined scope.

#### Risk Assessment per Stage

For each stage, record:

- Failure modes (what could go wrong), likelihood, and consequence.
- Detection (how failure would be noticed and how quickly).
- Rollback trigger (objective criteria such as "any controller connection fault lasting more than 30 seconds after cutover" or "packet loss above baseline by a stated margin").
- Rollback procedure and time required.
- Safety implications, and whether process safety management or a management-of-change (MOC) review applies.

A simple prioritization uses a risk score:

$$R = L \times C \times (1 - D)$$

where $L$ is likelihood (1 to 5), $C$ is consequence (1 to 5), and $D$ is the detection factor between 0 and 1 reflecting how reliably the failure would be caught before it propagates. This is an illustrative heuristic, not a standard method; organizations typically use their own risk matrices.

#### Rollback Time Constraint

A stage is acceptable only if the rollback can complete within the available window:

$$t_{cutover} + t_{verify} + t_{rollback} \leq t_{window} - t_{margin}$$

**Example**

A maintenance window is 4 hours. Cutover is estimated at 60 minutes, verification at 45 minutes, rollback at 40 minutes, and the margin required is 30 minutes:

$$60 + 45 + 40 = 145 \;\text{min} \leq 240 - 30 = 210 \;\text{min}$$

The stage fits with 65 minutes of slack. If the window were 3 hours, $145 \leq 150$ would fit with only 5 minutes of slack, which is too tight, and the stage should be split.

---

### Phase 4: Staging and Testing

#### Lab and Pre-Production Validation

- Build a **representative test bed** with spare or retired controllers, I/O, drives, HMIs, and the new switches and firewalls. Include devices of each vintage present in the plant.
- **Pre-configure** all new switches, firewalls, and gateways, and store configurations in version control.
- **Replay and verify communications:** confirm that every communication in the flow matrix works through the new design, including multicast subscriptions, Layer 2 discovery, and redundancy behavior.
- **Test failure scenarios:** link breaks, ring recoveries, switch reboots, querier failure, firewall failover, gateway failure. Compare recovery times with controller connection timeouts and watchdogs.
- **Use digital twins or emulation** where available to simulate the network (for example, vendor network emulators or virtualized switch images) while remembering that emulation does not reproduce real device quirks.
- **Test the rollback** during staging, not for the first time during the real window.

#### Acceptance Criteria Examples

| Criterion | Measure |
| --- | --- |
| All documented flows operate | Flow matrix verification: 100 percent of required flows pass |
| No new connection faults | Controller diagnostics show zero connection timeouts for the observation period |
| Latency and jitter within budget | Measured values at or below baseline plus allowed increase |
| Redundancy recovers within limits | Ring or uplink recovery below connection timeout minus one update period |
| Multicast contained | Non-member ports show no foreign multicast streams |
| Policy matches design | Firewall and ACL hit counters show only expected flows, with zero unexpected permit-and-log entries before enforcement |
| Monitoring covers the zone | Passive sensor sees the expected devices and protocols |

---

### Phase 5: Execution and Cutover

#### Pre-Window Checklist

1. Approved change request and management-of-change review where required.
2. Production and safety stakeholders informed, with operations present or on call.
3. Verified current backups of all controller programs, HMI projects, switch and firewall configurations, and historian configuration.
4. Staged and tested configurations ready, with the rollback package prepared.
5. Spare switches, cables, transceivers, and laptops on hand.
6. Console and out-of-band access to network devices verified.
7. Baseline snapshot captured immediately before the change.
8. Roles and communication plan assigned (change lead, network engineer, controls engineer, operator, safety contact).

#### Cutover Patterns

| Pattern | Description | Rollback |
| --- | --- | --- |
| Parallel uplink swap | New switch connected in parallel and uplink moved, with old uplink kept in place disabled | Re-enable old uplink |
| Port-by-port device move | Each device cable moves from old to new switch port in a defined sequence, verifying after each | Move cable back |
| VLAN cutover with dual gateway | New gateway interface created, then devices moved by VLAN or address | Revert interface and addresses |
| DNS or name-based switch | Applications use names that are re-pointed to new addresses | Re-point to old addresses |
| Staged policy enforcement | Firewall rules in log-only, then enforce one rule group at a time | Disable rule group |
| Hot-standby swap | New redundant device installed as standby, then promoted | Fail back to old device |

#### Verification During the Window

After each step, check:

- Link state and error counters on affected ports.
- Controller diagnostics (connection status, packet intervals, late or lost packets).
- HMI and SCADA communication indicators and data quality flags.
- Packet-level confirmation that expected flows are present and unexpected flows are absent.
- Process indicators confirming normal behavior with operations staff.

Define a **go or no-go decision point** at fixed times in the window. If the verification criteria are not met by the decision time, execute the rollback without further troubleshooting. Troubleshooting resumes outside the window using captured evidence.

---

### Phase 6: Stabilization and Retirement

#### Post-Cutover Monitoring

- Observe the new configuration through at least one full production cycle, including peak and special events (batch starts, recipe downloads, shift changes).
- Compare against the pre-change baseline. Investigate any increase in errors, drops, retransmissions, multicast rates, or connection faults.
- Retain the legacy path in a disabled-but-available state for a defined fallback period.
- Move firewall rules from log-only to enforcement after the observation period confirms no legitimate denied flows.

#### Retire Scaffolding

Coexistence mechanisms exist to bridge a transition, so each must have an owner and a removal date:

| Scaffolding | Retirement trigger |
| --- | --- |
| Secondary IP addresses | All devices moved to the new subnet and traffic on the old subnet is zero |
| Temporary NAT | Device renumbered, or the machine supplier approves new addressing |
| Transparent firewalls in bridge mode | Device placed into a routed segment with a standard policy point |
| Protocol gateways | Legacy devices replaced or upgraded to native protocol support |
| Old switches and cabling | All ports idle and verified through counters and a walk-down |
| Permit-and-log catch-all rules | Replaced by explicit allow rules and a default deny |
| Temporary vendor access paths | Replaced by the PAM or jump host path |

Track scaffolding in a register. Unremoved scaffolding is a common source of hidden risk, because temporary rules and addresses are forgotten and then persist for years.

#### Update Records

After each stage, update the asset inventory, topology diagrams, IP and VLAN records, firewall rule documentation, configuration backups, and the monitoring baseline. A migration that leaves documentation stale recreates the starting condition.

---

### Special Topics

#### Legacy and Unpatchable Devices

Some devices will never meet the target security posture. Treat them as managed exceptions:

1. Identify them in the inventory with a risk rating.
2. Place them in a dedicated zone and VLAN, with an allow-list firewall or ACL permitting only required communication partners and protocols.
3. Disable unused services, ports, and interfaces where the device allows it.
4. Place passive monitoring on the zone to detect anomalies.
5. Restrict physical and engineering access.
6. Schedule replacement based on risk, and record the compensating controls and review date.

#### OEM Machines and Skids

- Use **1:1 NAT or a routed demarcation** at the machine boundary so OEM addressing remains untouched.
- Negotiate **standard interface specifications** with machine builders for future purchases (defined subnet policy, VLAN scope, protocol and port list, remote-access method).
- Verify that warranty and support terms permit any proposed inline devices.
- Treat the machine boundary as a documented conduit with a single connection point.

#### Redundancy Migration

Moving between redundancy technologies (for example, from RSTP to MRP, DLR, PRP, or routed access) requires special care because loops can form during transition:

- Never connect old and new redundant domains in a way that creates an unmanaged loop. Disable ports or use a defined interconnect.
- Verify recovery times for the new mechanism against controller connection timeouts before moving devices.
- Where dual paths exist during transition, ensure that spanning-tree root placement is deterministic, with the root set explicitly to a known switch.

#### Controller and Firmware Dependencies

Network changes can expose firmware limitations:

- Older Ethernet modules may lack IGMPv3, large packet rate capacity, or modern TLS versions.
- Some devices cannot change IP addresses without a program download, which may require a process stop.
- Device replacement tools (automatic device configuration, address-by-name) can reduce the effort of replacement but must be tested for each device type.
- Firmware upgrades should be decoupled from network migration steps wherever possible, to isolate causes of any fault.

#### Data and Application Migration

Moving historian, MES, and SCADA components to new zones or servers is a migration in its own right:

- Maintain **dual data paths** (old and new collectors) during transition to validate data equivalence.
- Use **store-and-forward** collectors to avoid data gaps during cutover.
- Migrate **OPC and database connections** with names instead of IP addresses where possible, so later address changes have lower impact.
- Verify **time synchronization** across the old and new zones, since timestamp inconsistencies corrupt historian data and event sequences.

#### Multi-Site and Acquisition Integration

- Detect **address overlaps** early between sites and between plant and enterprise space.
- Use an **overlay or translation layer** (NAT at the site edge) as a bridge, with a plan to renumber toward the common scheme.
- Build a standard **site template** (zones, VLANs, addressing, firewall policy, monitoring) and migrate each site toward it.
- Prioritize standardized remote access and monitoring first, since these give common visibility across inherited sites.

---

### Worked Example: Packaging Plant Migration

**Starting condition.** A packaging plant has a single flat `192.168.1.0/24` network spanning 4 lines with 180 devices on unmanaged and legacy managed switches. The network is directly routed to the corporate LAN through one router. Several OEM machines use identical internal addresses and were connected by changing a few of them to avoid conflicts. IP addresses are hard-coded in PLC message instructions and HMI projects. Maintenance windows are available for 4 hours on one weekend per month, and a 5-day shutdown occurs once per year.

**Objectives.** Establish an industrial DMZ, segment each line into a cell VLAN with a Layer 3 boundary, isolate legacy devices, adopt a hierarchical address plan (`10.12.0.0/16`), and enable monitoring, without unplanned downtime.

**Step 1: Discovery (months 1 to 2, no impact).**

- Deploy a TAP and passive monitoring at the router uplink and the core switch. Collect 6 weeks of traffic including month-end and recipe changes.
- Walk the plant: find 11 unmanaged switches, 3 undocumented wireless bridges, 2 vendor modems, and 4 serial-to-Ethernet gateways.
- Extract communication relationships from 14 controller projects and the SCADA configuration.
- Result: 192 devices (12 undocumented), a flow matrix of 640 distinct flows, and a list of 27 hard-coded address dependencies.

**Step 2: Target design.**

- Core: two managed Layer 3 switches with redundant uplinks (new).
- Four cell VLANs (one per line) with Layer 3 gateways, one supervisory VLAN, one server VLAN, one DMZ, one legacy-isolation VLAN, one management VLAN.
- Addressing: `10.12.0.0/16` per the hierarchical plan, with function blocks allocated per line.
- Boundary firewall pair with an industrial DMZ for historian replication and remote access broker.
- Legacy and unpatchable devices (6 instruments and 2 old HMIs running unsupported operating systems) placed in the legacy-isolation VLAN behind an allow-list firewall policy.

**Step 3: Roadmap.**

| Stage | Content | Window | Impact |
| --- | --- | --- | --- |
| A | Passive monitoring, documentation, new core staged in parallel (no traffic) | Continuous | None |
| B | Insert boundary firewall pair and DMZ; move historian replication and vendor access into the DMZ; firewall in permit-and-log mode | Window 1 | Brief interruption of IT/OT link |
| C | Enforce IT/OT policy after 4 weeks of log review | Window 2 | None expected |
| D | Migrate Line 4 (least critical) to a new access switch and VLAN, with a secondary address on the gateway for coexistence | Window 3 | Line 4 stopped about 1 hour |
| E | Renumber Line 4 to `10.12.x.x`, update dependencies, remove secondary address | Window 4 | Line 4 stopped about 2 hours |
| F | Repeat D and E for Lines 3, 2, 1, applying lessons from Line 4 | Windows 5 to 10 | One line at a time |
| G | Place OEM machines behind 1:1 NAT routers (outside addresses from the line block) | With line windows | Within each line window |
| H | Isolate legacy devices; apply allow-list policy | Annual shutdown | Planned |
| I | Remove old switches, temporary NAT and secondary addresses, finalize documentation | Annual shutdown | None |

**Step 4: Line 4 cutover detail (Window 3).**

1. Pre-staged access switch installed beside the existing one. Uplink to new core connected but port to old network disabled.
2. Rollback package: old cabling map, saved configurations, instruction to re-enable old ports.
3. Devices moved one by one per the cabling map, with controller connection status checked after each.
4. After all devices move, the Line 4 VLAN gateway is verified, and traffic to the SCADA server and historian is confirmed through the new path.
5. The decision point at 90 minutes verifies: zero connection faults for 15 minutes, packet loss at baseline, all 31 flows in the matrix present. Criteria met, so the stage is accepted.

**Step 5: Renumbering Line 4 (Window 4).**

Line 4 devices are changed from `192.168.1.x` to `10.12.67.x`. In the same window the 5 PLC message paths, 2 HMI data sources, the historian collector, and the firewall rules are updated. A rollback copy of all programs and projects is staged. The secondary address (`192.168.1.1`) remains on the Line 4 gateway for 2 weeks and is removed after traffic counters on the old subnet reach zero.

**Step 6: OEM machines.** A packaging machine with fixed internal `192.168.0.0/24` addressing is connected through a NAT router mapping `192.168.0.0/24` to `10.12.68.0/24`. The OEM's remote support tool is reconfigured to connect through the DMZ jump host.

**Outcome.** The plant completes migration over 10 months with no unplanned downtime. The one issue found was a legacy HMI that polled a controller by the old address at an interval not captured in the initial baseline (a monthly report job). The log-only policy phase detected the denied flow, and it was added to the documented communication matrix and updated before enforcement.

**Conclusion of the example.** The success factors were passive discovery that exposed hidden devices and dependencies, one-line-at-a-time cutovers with tested rollback, a log-only phase before enforcement, and explicit scaffolding removal.

---

### Verification and Metrics

| Metric | Purpose |
| --- | --- |
| Percentage of devices in inventory with known owner, role, and firmware | Discovery completeness |
| Percentage of flows documented and validated | Communication matrix accuracy |
| Number of zones with enforced conduit policy | Security progress |
| Number of devices in each zone and exception list size | Residual risk tracking |
| Unplanned downtime attributable to migration activities | Operational impact |
| Stage success rate and number of rollbacks | Process maturity |
| Time-to-detect and time-to-rollback during cutovers | Rollback readiness |
| Count of active scaffolding items and age | Technical debt control |
| Mean and maximum latency, jitter, and packet loss versus baseline | Performance preservation |
| Documentation currency (days since last verified against live discovery) | Record accuracy |

---

### Common Pitfalls

- Designing from outdated drawings without passive discovery of the real network.
- Active scanning of fragile devices, causing outages during discovery.
- Combining infrastructure replacement, renumbering, and policy enforcement in a single window.
- Missing hard-coded address dependencies in PLC logic, HMI projects, historian collectors, and vendor tools.
- Enforcing firewall policy before a log-only validation period, blocking infrequent but legitimate flows (monthly reports, backups, shift-change jobs).
- Joining old and new redundant domains and creating an unmanaged loop.
- Unmanaged or legacy switches in the path of tagged VLAN trunks.
- No tested rollback, or a rollback that exceeds the window.
- Failing to capture baselines across peak and special events.
- Treating coexistence scaffolding as permanent, leaving temporary NAT, secondary addresses, and catch-all rules in place for years.
- Ignoring vendor warranty and support conditions for OEM equipment.
- Migrating the most critical area first, before the pattern is proven.
- Not decoupling firmware upgrades from network changes, making root-cause analysis impossible.
- Neglecting time synchronization and data continuity for historians during application migration.
- Leaving documentation and the inventory stale after the cutover.
- Underestimating the human factors: operator training, procedures, and communication during the window.

---

### Migration Checklist

1. Perform passive discovery and build the asset inventory, flow matrix, topology map, and constraint register.
2. Capture baselines across representative production cycles, including peaks.
3. Define the target architecture (zones, VLANs, addressing, DMZ, redundancy) and perform a prioritized gap analysis.
4. Choose the migration strategy and sequence stages so that each is independently reversible and fits its window with rollback.
5. Identify coexistence mechanisms required (secondary addressing, NAT, gateways, transparent firewalls, parallel infrastructure) and assign each a retirement trigger.
6. Isolate and apply compensating controls to legacy and unpatchable devices.
7. Stage, pre-configure, and test in a lab, including failure scenarios and rollback.
8. Prepare change records, backups, rollback packages, and communication plans for each window.
9. Execute cutovers with defined verification steps, go or no-go decision points, and objective rollback triggers.
10. Run firewall and ACL policy in log-only mode before enforcement, and review logs for legitimate unexpected flows.
11. Monitor through full production cycles, compare against baseline, and then retire scaffolding.
12. Update inventory, diagrams, IPAM, firewall documentation, and baselines after every stage.

---

**Conclusion**

Brownfield migration succeeds when it is treated as a controlled sequence of small, reversible, well-verified changes layered over an accurate understanding of the running plant. Passive discovery and baselining reveal the real network and its hidden dependencies, and the target architecture and gap analysis turn that knowledge into a prioritized roadmap. Coexistence techniques (secondary addressing, NAT, protocol gateways, transparent firewalls, parallel infrastructure, and compensating controls) allow old and new elements to operate together safely while devices are moved at the plant's pace. Rigorous staging, objective go or no-go criteria, tested rollback, log-only policy validation, and disciplined retirement of temporary scaffolding keep production risk low and prevent the transition from becoming permanent technical debt.

**Related Topics**

- IP Addressing Plans for Industrial Sites
- VLAN and Segmentation Strategies
- Industrial DMZ Design
- Multicast Domain Design
- Latency Budget and Update Rate Calculation
- Bandwidth and Traffic Load Estimation
- Remote Site and WAN Connectivity
- IEC 62443 Zones, Conduits, and Security Levels
- Passive OT Network Monitoring and Asset Discovery
- Network Address Translation for Machine Builders
- Transparent Firewalls and Inline OT Security
- Ring Redundancy: MRP, DLR, RSTP, PRP, and HSR
- Management of Change and Maintenance Window Planning
- Legacy Fieldbus and Serial Gateway Integration
- OPC Classic to OPC UA Migration
- Network Documentation, IPAM, and Configuration Management