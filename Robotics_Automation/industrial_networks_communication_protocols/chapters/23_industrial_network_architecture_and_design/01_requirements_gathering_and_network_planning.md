## Requirements Gathering and Network Planning


### Overview

An industrial network is the communication backbone of a plant, machine, or process. Its design determines whether control loops close on time, whether safety functions meet their response times, whether production data reaches the systems that need it, and whether a single fault or attack stays local or spreads. Most expensive network failures trace back to **requirements that were never captured**: an undocumented device with a long polling cycle, a video stream added after commissioning, an assumption that "the network is fast enough," or a maintenance need nobody mentioned.

**Requirements gathering** is the structured process of discovering what the network must do, how well, under which conditions, and for how long. **Network planning** converts those requirements into a quantified design basis: traffic and timing budgets, topology and segmentation, addressing, redundancy, security zones, physical layout, capacity reserves, and a staged implementation plan. The output of this phase is a set of verifiable, traceable statements. Every later design choice (protocol, switch model, cable type, redundancy scheme) should point back to a requirement that justifies it.

**Key Points**

- Requirements come from several stakeholder groups (operations, controls, safety, IT, maintenance, management), and they frequently conflict. Resolving conflicts early is cheaper than redesign.
- Industrial requirements are dominated by **determinism, availability, environmental robustness, safety, and lifecycle length**, in contrast to office networks where throughput and convenience dominate.
- Requirements must be **measurable** (a number, a unit, a condition) so that the finished network can be verified against them.
- Traffic is characterized per flow: source, destination, payload, period, latency bound, jitter bound, and criticality. Aggregate bandwidth alone is a poor planning metric.
- Planning includes growth, change, and failure cases, not only the day-one nominal load.
- A single, versioned design basis document and a traceability matrix keep the project coherent from planning through commissioning and operation.

### Foundational Concepts (Refresher)

| Concept | Concise refresher |
| --- | --- |
| Determinism | The property that a message is delivered within a known, bounded time, every time, regardless of other traffic. |
| Latency / jitter | Latency is the time from transmission to reception. Jitter is the variation of that latency from cycle to cycle. |
| Cycle time / update time | The period at which a controller exchanges process data with a device. The update time seen by an application is typically a multiple of the cycle in the worst case. |
| Availability | The fraction of time a system performs its function: $A = \frac{MTBF}{MTBF + MTTR}$ |
| MTBF / MTTR | Mean time between failures and mean time to repair. |
| Failover / recovery time | The time a redundant network takes to restore communication after a fault. It must be shorter than the application's tolerance. |
| Segmentation | Dividing a network into separate broadcast or security domains using VLANs, routers, or firewalls. |
| Zone and conduit | IEC 62443 model: a zone is a group of assets with common security requirements, and a conduit is a controlled communication path between zones. |
| Purdue model | A reference hierarchy for industrial architectures, from field devices (Level 0) through control (Levels 1–2) and operations (Level 3) to enterprise (Levels 4–5). |
| Brownfield / greenfield | Brownfield means extending or modifying an existing installation. Greenfield means a new installation with no legacy constraints. |
| Ingress Protection (IP) | A rating (for example IP20, IP67) describing a device's resistance to dust and water ingress. |
| Black channel | A communication approach in which the transport is treated as untrusted and safety is assured in the endpoints. |

### Standards and Reference Documents

| Document | Relevance to planning |
| --- | --- |
| IEC 61918 | Installation of communication networks in industrial premises (installation planning, cabling, grounding) |
| IEC 61784-5 series | Installation profiles for specific fieldbus and industrial Ethernet families |
| ISO/IEC 11801-3 | Generic cabling for industrial premises |
| TIA-1005 / TIA-568 | Telecommunications infrastructure standards for industrial and general cabling |
| ANSI/ISA-95 (IEC 62264) | Enterprise-control system integration and the functional hierarchy of manufacturing |
| IEC 62443 series | Industrial security: zones, conduits, security levels, and secure product and system development |
| IEC 61508 / ISO 13849-1 / IEC 62061 | Functional safety requirements that feed network timing and integrity requirements |
| IEC 61784-3 and profile parts | Safety communication profiles |
| IEEE 802.1 TSN standards (for example 802.1Qbv, 802.1AS, 802.1CB) | Deterministic and redundant Ethernet mechanisms for bounded latency |
| IEC 62439 series | High-availability automation networks (PRP, HSR, MRP and others) |
| IEC 60529 | IP ratings |
| IEC 61000-6-2 / 6-4 | EMC immunity and emission standards for industrial environments |
| IEC 60068 series | Environmental testing (temperature, vibration, shock, humidity) |
| NIST SP 800-82 | Guide to operational technology security |

Clause numbers, edition status, and regional adoption vary. Verify the documents applicable to the project and jurisdiction.

### Planning Lifecycle

```mermaid
flowchart TD
    A["Define scope, objectives, and constraints"] --> B["Identify stakeholders and gather requirements"]
    B --> C["Survey existing site, devices, and processes"]
    C --> D["Classify and prioritize requirements"]
    D --> E["Characterize traffic flows and timing"]
    E --> F["Derive capacity, latency, and availability budgets"]
    F --> G["Define zones, topology, and segmentation"]
    G --> H["Plan addressing, naming, and services"]
    H --> I["Plan physical layer, power, and environment"]
    I --> J["Plan redundancy, security, and management"]
    J --> K["Risk assessment, cost, and staging plan"]
    K --> L["Design basis review and approval"]
    L --> M["Detailed design, implementation, and verification"]
    M --> N{"Requirements met?"}
    N -- "No" --> D
    N -- "Yes" --> O["Operate, monitor, and manage change"]
    O --> B
```

The lifecycle is iterative. Verification results, operating experience, and changing production needs feed back into requirements.

### Stakeholders and Their Concerns

| Stakeholder | Typical concerns | Example requirements |
| --- | --- | --- |
| Operations / production | Uptime, throughput, visibility, ease of use | Line must not stop for more than a defined time on a single network fault |
| Control engineering | Cycle times, determinism, vendor protocol support, I/O count | Update time per device, protocols per cell, support for specific controllers |
| Functional safety engineering | Safety function response times, integrity, separation | Safety connection watchdog limits, dedicated safety segment |
| IT / OT security | Segmentation, access control, monitoring, patching | Zone definitions, remote access method, logging |
| Maintenance | Diagnostics, spare parts, replacement speed, tool access | Replace a device without engineering tools, accessible link and port diagnostics |
| Plant management | Cost, schedule, risk, compliance | Budget limits, staged rollout, audit evidence |
| Quality / regulatory | Traceability, data integrity, regulated process records | Time-stamped records with retention rules |
| Facilities / electrical | Cable routes, power, grounding, cabinet space | Route separation from power cables, grounding scheme |
| Suppliers / machine builders | Interface definitions, supported protocols, remote service access | Interface specification per machine |
| Future operators / growth planners | Expansion, new technologies | Capacity reserve, spare ports, upgrade path |

Conflicts are normal. Production wants remote access for fast service, while security wants no inbound connections. A structured conflict log, with a decision owner for each item, avoids silent compromise.

### Requirements Categories

#### Functional Requirements

What the network must carry and connect.

- Control data exchange between controllers and I/O, drives, and instruments.
- Controller-to-controller communication (interlocks, handshakes, recipes).
- Safety communication between safety controllers, safe I/O, and safe drives.
- Motion control synchronization between drives.
- Supervisory data to SCADA, HMI, historians, and manufacturing execution systems.
- Vision, barcode, RFID, and weighing systems.
- Engineering, diagnostics, and asset management access.
- Voice, video, and wireless access where needed.
- Remote service connections for machine builders.

#### Performance Requirements

| Parameter | Description | Typical expression |
| --- | --- | --- |
| Update / cycle time | How often process data is refreshed | "Axis drive data every 1 ms" |
| End-to-end latency | Maximum delay for a specific flow | "Interlock signal to actuator in ≤ 10 ms" |
| Jitter | Allowed variation of latency | "≤ 1 µs for synchronized axes" [value is application-specific] |
| Bandwidth | Data volume per unit time | "Camera stream 50 Mbit/s sustained" |
| Time synchronization accuracy | Required clock alignment between devices | "≤ 1 µs between drives, ≤ 1 ms for event logging" |
| Throughput headroom | Reserve for growth and transient bursts | "Peak utilization ≤ 30 % on control links" |
| Scalability | Maximum number of nodes and flows | "Up to 200 nodes per line" |

#### Availability and Reliability Requirements

| Parameter | Description |
| --- | --- |
| Target availability | Percentage uptime of the network function (for example 99.99 %) |
| Maximum recovery time | Time to restore communication after a single fault (for example ≤ 50 ms for motion, ≤ 1 s for supervisory data) |
| Fault tolerance | Number and type of simultaneous faults the network must survive (single link, single switch, power feed) |
| Maintenance windows | When changes and repairs may be performed |
| Mean time to repair target | Spare strategy and diagnostics needed to meet it |

Availability targets translate into downtime budgets:

$$T_{down} = (1 - A) \cdot 8760\ \text{h/year}$$

| Availability | Allowed downtime per year |
| --- | --- |
| 99 % | ≈ 87.6 h |
| 99.9 % | ≈ 8.76 h |
| 99.99 % | ≈ 52.6 min |
| 99.999 % | ≈ 5.26 min |

For serial components (every element must work), availabilities multiply. For redundant parallel paths, unavailabilities multiply:

$$A_{series} = \prod_i A_i \qquad\qquad A_{parallel} = 1 - \prod_i (1 - A_i)$$

**Example**

A line has an access switch with $A = 0.9995$ and a distribution switch with $A = 0.9998$ in series, plus a link with $A = 0.9999$:

$$A_{series} = 0.9995 \cdot 0.9998 \cdot 0.9999 \approx 0.9992$$

Doubling the distribution switch in a redundant pair (assuming independent failures and perfect failover) gives:

$$A_{dist} = 1 - (1 - 0.9998)^2 = 0.99999996$$



$$A_{new} = 0.9995 \cdot 0.99999996 \cdot 0.9999 \approx 0.9994$$

The access switch and the link now dominate. Redundancy gives diminishing returns unless the weakest elements are addressed too, and real failover is never perfect.

#### Safety Requirements

- The list of safety functions that use the network, with their required SIL or PL.
- The safety protocol and its transport (for example a safety fieldbus profile on the industrial Ethernet).
- Maximum safety function response times, which constrain watchdog times, cycle times, and the number of hops.
- Whether safety traffic shares the physical network with standard traffic or has a dedicated segment.
- Any hardwired safety layer that remains independent of the network.

#### Security Requirements

- Zone and conduit definitions and target security levels.
- Allowed external connections (remote service, historian export, cloud connectivity).
- Authentication, logging, and monitoring needs.
- Patching and update constraints for validated systems.
- Physical access controls and port protection.
- Regulatory requirements in the applicable jurisdiction.

#### Environmental and Physical Requirements

| Factor | Planning consideration |
| --- | --- |
| Temperature range | Industrial-grade devices with the required operating range, with allowance for cabinet heating |
| Humidity, dust, water, washdown | IP rating of devices and connectors (IP20 for cabinets, IP65/IP67/IP69K for machine-mounted or washdown) |
| Vibration and shock | Rated devices and connectors, strain relief, locking connectors |
| Electromagnetic interference | Shielded cable, grounding scheme, separation from power cables, fiber in severe environments |
| Chemical exposure | Cable jacket materials (oil, coolant, solvents) |
| Hazardous areas | Intrinsic safety or other protection concepts where explosive atmospheres exist, with area classification |
| Mechanical movement | Flex-rated cable for drag chains and robots |
| Distances | Copper reach limits, fiber for longer runs and electrical isolation |
| Power availability | PoE, 24 V DC supply, UPS and redundancy needs |

#### Lifecycle and Operational Requirements

- Expected lifetime of the installation (often 15–25 years) compared with the shorter lifetime of network equipment.
- Product availability and support commitments of vendors, and an obsolescence plan.
- Spare parts strategy and standardization of device models.
- Staff skills and tools available for operation.
- Documentation, labeling, and as-built records needed.
- Change management rules and approval authorities.

### Requirements Gathering Methods

| Method | Description | Best for |
| --- | --- | --- |
| Stakeholder interviews | Structured conversations with each group, using a common question set | Capturing intent, constraints, and unwritten assumptions |
| Workshops | Cross-functional sessions to resolve conflicts and agree priorities | Safety, security, and operations trade-offs |
| Documentation review | P&IDs, I/O lists, network diagrams, equipment manuals, vendor specifications, previous incident reports | Establishing the baseline |
| Site survey | Walk-through of cabinets, cable routes, environmental conditions, existing devices | Brownfield sites and physical planning |
| Asset inventory | List of devices, models, firmware, protocols, and addresses (manual or via passive discovery) | Establishing what exists |
| Passive traffic capture | Mirror port or tap captures of existing traffic over representative periods | Measuring real traffic and timing in brownfield networks |
| Process walk-through | Following the production flow to find data dependencies | Finding hidden flows and sequencing |
| Failure scenario analysis | Asking "what if this link, switch, or power feed fails?" per area | Deriving availability and recovery requirements |
| Prototyping and lab tests | Test bench with representative devices and traffic | Validating timing and compatibility assumptions before commitment |

**Caution for active discovery:** aggressive scanning of live control networks can disrupt fragile devices. Prefer passive methods on production networks, and use active tools only with approval, during maintenance windows, or on a test copy.

#### Interview Question Set (Example)

1. Which processes depend on this network, and what is the consequence of an outage of 1 second, 1 minute, and 1 hour?
2. Which data flows are time-critical, and what are their cycle times and latency limits?
3. Which devices use which protocols, and are any proprietary or legacy?
4. Which functions are safety-related, and what are their response time limits?
5. Who needs access to which data, from where, and how often?
6. Are there planned expansions, new machines, or technology changes in the next five years?
7. What are the maintenance windows, and who performs repairs?
8. What are the environmental conditions in each area?
9. Which existing standards, vendor preferences, or corporate policies apply?
10. What is the budget and schedule, and which requirements are mandatory versus desirable?

### Requirements Documentation and Quality

#### Writing Good Requirements

A good requirement is:

- **Unambiguous**: one interpretation only.
- **Measurable**: includes a value, unit, and condition.
- **Testable**: can be verified by test, inspection, analysis, or demonstration.
- **Traceable**: has an identifier, a source stakeholder, and a rationale.
- **Prioritized**: marked mandatory, important, or desirable.
- **Feasible**: within technology, budget, and schedule limits.

| Weak statement | Improved requirement |
| --- | --- |
| "The network must be fast." | NET-PERF-01: The control network shall deliver process data between each controller and its I/O devices with an update time ≤ 2 ms and a worst-case jitter ≤ 100 µs. Source: Controls. Verification: measurement. |
| "The network must be reliable." | NET-AVL-02: A single link or switch failure shall not interrupt cyclic control communication for longer than 50 ms. Source: Operations. Verification: fault injection test. |
| "The network must be secure." | NET-SEC-03: No direct connection shall exist between the enterprise zone and the control zone. Data export shall pass through a DMZ with allow-listed protocols. Source: IT/OT security. Verification: configuration review and test. |
| "Support future growth." | NET-GRW-04: Each access switch shall retain at least 20 % unused ports, and the backbone shall operate at ≤ 30 % utilization at the end of year 5. Source: Management. Verification: calculation and design review. |

#### Requirements Register (Template)

| ID | Category | Requirement | Priority | Source | Verification method | Status |
| --- | --- | --- | --- | --- | --- | --- |
| NET-PERF-01 | Performance | Update time ≤ 2 ms, jitter ≤ 100 µs on control network | Mandatory | Controls | Measurement | Draft |
| NET-AVL-02 | Availability | Recovery ≤ 50 ms after single link or switch failure | Mandatory | Operations | Fault injection | Agreed |
| NET-SAF-05 | Safety | Safety connections shall have a worst-case response time within the safety function budget | Mandatory | Functional safety | Analysis and measurement | Agreed |
| NET-ENV-06 | Environment | Machine-mounted devices rated IP67, −10 °C to +60 °C | Mandatory | Facilities | Datasheet review | Agreed |

#### Constraints and Assumptions

Record constraints (fixed vendor choice, existing cabling, regulatory rules, budget ceiling) and assumptions (expected growth, availability of maintenance windows). Each assumption should have an owner and a way to check it, because wrong assumptions are a leading cause of late design changes.

### Traffic Characterization

#### Flow Inventory

List every communication flow with the attributes needed for planning.

| Attribute | Meaning |
| --- | --- |
| Flow ID | Unique reference |
| Source / destination | Devices or groups, and their zones |
| Communication model | Cyclic, event-driven, request/response, streaming, bulk transfer |
| Protocol and transport | For example a real-time Ethernet protocol, a TCP-based protocol, or a multicast stream |
| Payload size | Application data bytes |
| Period or rate | Cycle time or messages per second |
| Latency and jitter limits | Maximum and variation bounds |
| Criticality | Safety, motion, control, supervisory, best-effort |
| Direction and cast type | Unicast, multicast, broadcast |
| Growth | Expected increase |

**Example: Flow Inventory (illustrative)**

| ID | Flow | Model | Payload | Period | Latency limit | Criticality |
| --- | --- | --- | --- | --- | --- | --- |
| F1 | Controller to 40 remote I/O devices | Cyclic | 40 B each | 4 ms | 8 ms | Control |
| F2 | Controller to 6 servo drives | Cyclic, synchronized | 32 B each | 1 ms | 2 ms | Motion |
| F3 | Safety controller to 10 safe nodes | Cyclic, safety layer | 12 B each | 8 ms | Within the safety budget | Safety |
| F4 | HMI to controller | Request/response | 500 B | 100 ms | 200 ms | Supervisory |
| F5 | Vision camera to image server | Streaming | 1 MB per image | 10 images/s | Best effort, bounded jitter | Quality |
| F6 | Historian collection | Polled | 20 kB | 1 s | 2 s | Information |
| F7 | Engineering download | Bulk | up to 100 MB | Ad hoc | None | Maintenance |

#### Bandwidth Estimation

For each flow, the line-rate bandwidth must include protocol overhead. For Ethernet, every frame carries 38 bytes of overhead on the wire beyond the payload of the Ethernet frame (preamble and start-of-frame 8 bytes, header 14, frame check sequence 4, interframe gap 12), and the Ethernet payload has a minimum of 46 bytes. Higher-layer headers (for example IP, UDP, and the industrial protocol header) add further bytes.

$$B_{flow} = \frac{8 \cdot (L_{payload} + L_{overhead})}{T_{period}}$$

**Example**

A drive flow with a 32-byte application payload, 20 bytes of higher-layer headers, and 38 bytes of Ethernet wire overhead, sent every 1 ms. The Ethernet payload is $32 + 20 = 52 \ge 46$ so no padding applies.

$$B = \frac{8 \cdot (32 + 20 + 38)}{0.001} = 720\,000\ \text{bit/s} = 0.72\ \text{Mbit/s}$$

Six such flows (one per drive) in each direction produce about 4.3 Mbit/s per direction, a small share of a 100 Mbit/s link.

**Utilization**

$$U = \frac{\sum_i B_i}{R_{link}}$$

Planning guidance commonly keeps utilization of control links below a conservative fraction (values such as 30–50 % are often used for headroom against bursts and growth) [Inference: application- and technology-specific; follow the vendor's design guidelines].

```python
from dataclasses import dataclass

ETH_WIRE_OVERHEAD = 38      # preamble+SFD (8) + header (14) + FCS (4) + IFG (12)
ETH_MIN_PAYLOAD = 46


@dataclass(frozen=True)
class Flow:
    name: str
    app_payload: int        # bytes of application data
    hdr_overhead: int       # bytes of IP/UDP/protocol headers
    period_s: float
    count: int = 1          # number of identical flows on the link

    def bits_per_second(self) -> float:
        eth_payload = max(self.app_payload + self.hdr_overhead, ETH_MIN_PAYLOAD)
        frame_bits = 8 * (eth_payload + ETH_WIRE_OVERHEAD)
        return self.count * frame_bits / self.period_s


def utilization(flows, link_bps):
    total = sum(f.bits_per_second() for f in flows)
    return total, total / link_bps


if __name__ == "__main__":
    link = 100e6  # 100 Mbit/s
    flows = [
        Flow("I/O devices (to controller)", 40, 20, 0.004, count=40),
        Flow("Servo drives (to controller)", 32, 20, 0.001, count=6),
        Flow("Safety nodes (to controller)", 12, 20, 0.008, count=10),
        Flow("HMI polling", 500, 60, 0.100, count=2),
    ]
    total, u = utilization(flows, link)
    for f in flows:
        print(f"{f.name:<32} {f.bits_per_second() / 1e6:6.3f} Mbit/s")
    print(f"{'Total':<32} {total / 1e6:6.3f} Mbit/s  ({u * 100:.1f} % of 100 Mbit/s)")
```

**Output**

```plaintext
I/O devices (to controller)       6.080 Mbit/s
Servo drives (to controller)      4.320 Mbit/s
Safety nodes (to controller)      1.040 Mbit/s
HMI polling                       0.968 Mbit/s
Total                            12.408 Mbit/s  (12.4 % of 100 Mbit/s)
```

The average load is small, but average utilization hides the real planning problems: **bursts**, **multicast and broadcast fan-out**, **streaming flows** (a camera can saturate a link), and **latency accumulation** across hops. Those are handled in the latency budget below.

#### Traffic Classes

Group flows into classes to drive prioritization, segmentation, and queue configuration.

| Class | Examples | Planning treatment |
| --- | --- | --- |
| Safety-critical | Safety protocol connections | Highest priority, dedicated or strictly protected path, watchdog-based timing |
| Isochronous / motion | Synchronized drive cycles | Scheduled or reserved bandwidth where the technology supports it |
| Cyclic control | I/O and controller exchanges | High priority, bounded latency |
| Alarms and events | Event-driven messages | Medium priority |
| Supervisory | HMI, SCADA polling | Medium to low priority |
| Bulk and best-effort | Engineering downloads, backups, file transfers | Lowest priority, rate-limited |
| Streaming | Video | Isolated or rate-controlled to avoid starving control traffic |

### Latency and Timing Budgets

#### End-to-End Latency Model

For a flow crossing several network elements, a conservative worst-case latency is the sum of the stages:

$$T_{e2e} = T_{app,tx} + \sum_{h=1}^{H}\left(t_{ser,h} + t_{prop,h} + t_{proc,h} + t_{queue,h}\right) + T_{app,rx}$$

| Term | Meaning |
| --- | --- |
| $T_{app,tx}$, $T_{app,rx}$ | Controller and device application and stack latency, including task cycle alignment |
| $t_{ser}$ | Serialization time on a hop: $8L / R$ |
| $t_{prop}$ | Propagation delay: roughly 5 ns per meter of copper or fiber |
| $t_{proc}$ | Switch or device forwarding delay (store-and-forward switches wait for the whole frame, cut-through switches do not) |
| $t_{queue}$ | Time waiting behind other frames. This is the dominant and least predictable term on a shared network. |

**Example**

A 100-byte frame (800 bits) at 100 Mbit/s over 3 store-and-forward hops with 100 m cable each:

$$t_{ser} = \frac{8 \cdot (100 + 38)}{10^{8}} = 11.0\ \mu s \text{ per hop}$$



$$t_{prop} = 100\ \text{m} \cdot 5\ \text{ns/m} = 0.5\ \mu s \text{ per hop}$$

Assume 5 µs forwarding delay per switch and the worst-case queuing of one maximum-size frame (1538 bytes on the wire, which takes $8 \cdot 1538 / 10^{8} = 123\ \mu s$) at each hop on an unprioritized network:

$$T_{net} \approx 3 \cdot (11.0 + 0.5 + 5 + 123) = 418.5\ \mu s$$

Without queuing, the same path is about $3 \cdot 16.5 = 49.5\ \mu s$. Queuing behind a single large frame dominates, which is why traffic prioritization, frame preemption (where supported), and isolation of bulk traffic matter more than raw link speed.

#### Application-Level Update Time

The update time seen by the application is not equal to the network latency. In the worst case, the end-to-end reaction of a control loop includes the sampling period of the input device, the network cycle, the controller task cycle, the network cycle again, and the output device update:

$$T_{loop} \approx T_{in} + T_{net,in} + T_{task} + T_{net,out} + T_{out}$$

with each periodic stage commonly bounded at one period of waiting plus one period of processing. This is a conservative engineering rule, and the vendor's timing guidance takes precedence [Inference; product-specific].

#### Time Synchronization Planning

| Need | Typical accuracy class | Approach |
| --- | --- | --- |
| Event time-stamping for alarms and logs | Milliseconds | NTP with a hierarchical, authenticated time source |
| Sequence-of-events recording | Sub-millisecond | PTP, or dedicated time-stamping inputs |
| Synchronized motion, scheduled traffic | Microsecond or better | PTP profile (for example IEEE 802.1AS or an industrial power or automation profile), hardware time-stamping, defined grandmaster and backup |

Plan the **grandmaster location**, its holdover capability, redundancy, and the number of hops through devices that support the chosen synchronization profile. Devices without hardware time-stamping or profile support degrade accuracy and must be identified during the survey.

### Capacity and Growth Planning

- **Baseline** the current load (measured in brownfield, calculated in greenfield).
- **Apply growth factors** for new devices, higher data rates, additional machines, and new applications such as vision, analytics, and condition monitoring.
- **Plan headroom** at each layer: spare ports, spare fiber strands, spare switch slots, spare IP address space, spare power and cabinet space.
- **Plan for failure cases**: when a redundant link fails, the remaining link carries all traffic. The failure-mode load must still meet requirements.

$$U_{fail} = \frac{\sum_i B_i}{R_{surviving}}$$

**Example: Growth Table (illustrative)**

| Item | Year 0 | Year 3 | Year 5 | Planning note |
| --- | --- | --- | --- | --- |
| Nodes per line | 120 | 150 | 180 | 20 % spare ports required at each switch |
| Backbone load | 12 % | 22 % | 30 % | Must stay at or below the 30 % utilization target in the requirements |
| Camera streams | 2 | 6 | 10 | Requires isolated VLAN or dedicated uplink |
| Remote service sessions | 1 | 2 | 3 | Through DMZ only |

### Topology and Architecture Planning

#### Reference Architecture

```mermaid
flowchart TB
    subgraph L5["Enterprise zone (Purdue Levels 4-5)"]
        E1["Business systems"]
    end
    subgraph DMZ["Industrial DMZ"]
        D1["Remote access gateway"]
        D2["Historian replica / data broker"]
    end
    subgraph L3["Operations zone (Level 3)"]
        O1["MES / SCADA servers"]
        O2["Engineering and asset management"]
    end
    subgraph CELL["Cell / area zones (Levels 0-2)"]
        C1["Controllers and HMI"]
        C2["Field network: I/O, drives, instruments"]
        C3["Safety zone: safety controller and safe I/O"]
    end
    E1 -- "Firewall" --> D1
    D1 -- "Firewall" --> O1
    D2 -- "Firewall" --> O1
    O1 -- "Firewall" --> C1
    C1 --- C2
    C1 --- C3
```

The reference hierarchy gives a starting point. Real plants adapt it: some control networks are flat inside a machine, some processes need dedicated or isolated networks, and cloud or edge integration introduces additional zones.

#### Topology Options

| Topology | Description | Strengths | Weaknesses | Typical use |
| --- | --- | --- | --- | --- |
| Star | Each device connects to a central switch | Simple, easy fault isolation, standard cabling | Switch is a single point of failure, more cable | Cabinets, machine cells, access layer |
| Line (daisy chain) | Devices connect in series, often using devices with built-in switches | Minimal cabling, matches machine layout | Failure of a device or link can cut off downstream devices, latency accumulates per hop | Machines with distributed I/O |
| Ring | Devices or switches connected in a closed loop with a redundancy protocol | Single-fault tolerance with moderate cabling | Recovery time depends on the protocol, a second fault can split the ring | Production lines, plants |
| Dual ring / parallel redundancy | Two independent networks or seamless redundancy protocols | Zero or near-zero recovery time | More cabling and devices, devices must support the protocol | High-availability processes |
| Tree / hierarchical | Layered access, distribution, and core | Scalable, supports segmentation | Core and uplink design matter | Plant backbones |
| Mesh (partial or full) | Multiple interconnections between switches | High resilience, flexible paths | Complex, needs spanning tree or routing | Backbones, large sites |
| Hybrid | Combination of the above | Fits real layouts | Harder to document and troubleshoot | Most real plants |

#### Redundancy Planning

| Mechanism | Principle | Recovery behavior | Notes |
| --- | --- | --- | --- |
| Spanning tree variants (RSTP, MSTP) | Loop prevention that reconverges after a fault | Typically tens of milliseconds to seconds, depending on topology and settings | General purpose, often too slow for demanding control loops |
| Media Redundancy Protocol (MRP, IEC 62439-2) | Ring manager blocks one port and unblocks it on failure | Typically tens of milliseconds, configurable profiles | Common in industrial Ethernet rings |
| Device-level ring and similar vendor ring protocols | Ring supervision with fast reconfiguration | Typically milliseconds to tens of milliseconds | Vendor- or ecosystem-specific |
| Parallel Redundancy Protocol (PRP, IEC 62439-3) | Frames sent over two independent networks, duplicates discarded | Zero recovery time | Requires two networks and PRP-capable nodes or redundancy boxes |
| High-availability Seamless Redundancy (HSR, IEC 62439-3) | Frames sent in both directions around a ring | Zero recovery time | Ring bandwidth and device support must be planned |
| Link aggregation | Parallel links combined for capacity and resilience | Fast failover of member links | Used for uplinks |
| First-hop and routing redundancy | Redundant gateways and routing protocols | Depends on protocol and timers | Used at zone boundaries |
| TSN frame replication and elimination (IEEE 802.1CB) | Replicated streams over disjoint paths | Zero recovery for protected streams | Requires TSN-capable network |

The required recovery time (from the availability requirements) selects the mechanism. A recovery time shorter than the application's tolerance (for example the watchdog of a control or safety connection) avoids a machine stop. A redundancy protocol that recovers in 200 ms is not suitable for a loop with a 50 ms tolerance, even if it is standards-compliant. Typical recovery figures vary with ring size, settings, and vendor, so confirm them from product documentation and test them [Unverified for any specific product].

**Common-cause failures** undermine redundancy. Two paths routed through the same cable tray, powered from the same feed, or served by the same switch are not independent. Plan physical separation of redundant paths, separate power feeds, and separate cabinets where the availability target requires it.

#### Segmentation Planning

Reasons to segment: contain broadcast domains, limit fault and attack propagation, apply security policy, separate traffic classes, and simplify troubleshooting.

| Segmentation criterion | Example |
| --- | --- |
| Functional | Control, safety, vision, engineering, voice, building services |
| Geographic | Per production cell, line, or building |
| Security zone | Zones and conduits from the risk assessment |
| Ownership | Machine builder networks kept separate from plant networks through a gateway |
| Protocol | Layer 2 real-time protocols kept in their own segments, because many are not routable |

Guidelines:

- Keep **real-time Layer 2 protocols** within a segment that the protocol supports, and connect segments through controllers or gateways rather than bridging them.
- Use **VLANs** for logical separation on shared infrastructure, but a VLAN is a logical boundary. Where the risk assessment demands strong isolation, use separate physical networks or firewalls.
- Limit **broadcast domain size**, and enable storm control and multicast filtering (for example IGMP snooping) where multicast is used.
- Plan **machine-level NAT or routing** so that identical machines can be installed repeatedly without address conflicts.

#### Machine Network Integration

Machine builders deliver machines with their own internal network. Define the **interface** in the specification: the point of connection, protocol, address range, VLAN, bandwidth, security requirements, and remote access method. A standard machine interface specification prevents each machine from becoming a one-off integration.

### Addressing, Naming, and Network Services Planning

| Topic | Planning guidance |
| --- | --- |
| IP address plan | Allocate ranges per zone, area, and device type, leave room for growth, avoid overlap with enterprise and machine-builder ranges, and document it |
| Device identity | A naming convention that encodes plant, area, line, and device role, used consistently in documentation, labels, and tools |
| DHCP vs. static | Use static or reserved addresses for controllers and critical devices, and a controlled mechanism for device replacement |
| DNS | Decide whether the OT network runs its own name service |
| Time service | Planned as described above |
| Network management | Choose protocol and tools for monitoring and configuration (for example SNMP v3, vendor tools), with a management VLAN |
| Logging and monitoring | Central log collection with time synchronization, retention rules, and capacity |
| Device configuration backup | Automated backup and restore of switch and device configurations |
| Certificate and credential management | Planned wherever devices or services use credentials |
| Protocol-specific addressing | Safety addresses and domain identifiers, fieldbus station names and node numbers, with uniqueness rules |

**Example: Address Plan (illustrative)**

| Zone / VLAN | Purpose | Subnet |
| --- | --- | --- |
| VLAN 10 | Management | 10.10.10.0/24 |
| VLAN 100 | Line 1 control | 10.10.100.0/24 |
| VLAN 110 | Line 1 vision | 10.10.110.0/24 |
| VLAN 200 | Line 2 control | 10.10.200.0/24 |
| VLAN 900 | DMZ | 10.10.90.0/24 |

### Physical Layer Planning

#### Media Selection

| Medium | Typical reach | Strengths | Considerations |
| --- | --- | --- | --- |
| Shielded twisted pair (Cat 5e / 6 / 6A, industrial grade) | Up to 100 m per segment for 10/100/1000BASE-T | Low cost, widely supported, PoE capable | EMI exposure, grounding practice matters, flex-rated variants for moving parts |
| 2-pair Fast Ethernet cable (100BASE-TX over 4 wires) | 100 m | Common in industrial connectors | Gigabit needs 4 pairs |
| Single-pair Ethernet (for example 10BASE-T1L, 100BASE-T1, 1000BASE-T1) | Varies by type (10BASE-T1L up to 1000 m) | Thin cable, long reach, supports power over the data line in some variants | Newer technology, device availability and ecosystem maturity vary [verify for the project] |
| Multimode fiber | Hundreds of meters up to a few kilometers depending on rate and type | Immune to EMI, electrical isolation | Connector and installation skills, cost |
| Single-mode fiber | Kilometers and beyond | Long distance, high bandwidth | Cost of transceivers, skills |
| Wireless (Wi-Fi, private cellular, others) | Depends on technology and environment | Mobile assets, difficult cabling | Latency variability, interference, security, not suitable for hard real-time or safety-critical loops without specialized solutions |

#### Cabling Practices

- Follow the **installation standards** (IEC 61918 and the relevant installation profile) for routing, bending radius, grounding, and shield termination.
- **Separate** data cables from power and motor cables, using the separation distances or barriers given by the installation guidelines.
- Use **flex-rated** cable in drag chains, and select jackets for the chemical environment.
- Use **locking, rated connectors** (for example M12, rugged RJ45 variants) in the field. Match coding (A, D, X) to speed and application.
- **Label** every cable end, port, and device consistently with the naming scheme.
- Document **cable lengths and routes**, because attenuation and delay budgets and troubleshooting depend on them.
- Reserve **spare conductors or fibers** in trunks, and leave service loops.

#### Power and Environment

- Plan **24 V DC supplies**, power redundancy, and the grounding scheme (including equipotential bonding) together with the network.
- Decide where **PoE** is acceptable, and check power budgets of switches.
- Specify **UPS** for switches and controllers that must ride through brief outages.
- Check **cabinet thermal design**: switches and power supplies generate heat, and a cabinet that is too hot reduces device life.
- Check **EMC** at the design stage: variable-frequency drives and welding equipment are strong noise sources.

### Security Planning Integration

Security belongs in the planning phase, because retrofitting segmentation and access control is far more costly than designing them in.

- Perform a **security risk assessment** and define zones, conduits, and target security levels.
- Define **allowed flows between zones** (an explicit allow-list) and the enforcement points.
- Plan the **remote access architecture** (terminate in a DMZ, strong authentication, session logging, approval workflow).
- Plan **monitoring** (passive network monitoring, log collection, alerting) and the capture points it needs (mirror ports, taps).
- Plan **hardening** (unused ports disabled, management access restricted, secure protocols enabled, default credentials removed).
- Plan **physical security** (cabinet locks, port locks, tamper evidence).
- Plan **patch and update paths** compatible with validation and maintenance windows.
- If **functional safety** functions use the network, plan the safety zone and the interface with security controls as one joint analysis, and re-verify timing after adding security controls.

### Risk Assessment of the Network Design

| Risk | Example | Mitigation |
| --- | --- | --- |
| Single point of failure | One core switch serves the whole line | Redundant switches, ring or dual-homed uplinks, separate power feeds |
| Undocumented dependency | A legacy device that broadcasts heavily | Survey, passive capture, isolation in its own segment |
| Overload by new traffic | Cameras added to the control network | Dedicated VLAN or uplink, rate limiting, prioritization |
| Timing violation | Latency budget exceeded after adding hops | Hop count limits, re-measurement on every topology change |
| Obsolete devices | Components without vendor support | Obsolescence register, spares, replacement plan |
| Skills gap | Operators cannot troubleshoot the chosen technology | Training, standard tools, simpler architecture |
| Vendor lock-in | Network depends on one vendor's proprietary features | Prefer open standards where practical, document exit paths |
| Cabling error or EMI | Intermittent faults from poor shield termination | Installation standard compliance, certification testing of cabling |
| Security compromise | Flat network lets an infection spread | Segmentation, monitoring, hardening |
| Schedule pressure | Stages compressed, tests skipped | Staged commissioning plan with exit criteria per stage |

Rank risks by likelihood and consequence, and assign an owner and a mitigation to each one above the acceptance threshold.

### Brownfield Considerations

Existing plants add constraints that planning must handle:

- **Heterogeneous protocols** from different generations, including serial fieldbuses and gateways.
- **Undocumented networks**, where the as-built state differs from drawings.
- **Fragile devices** that fail under scans or unexpected traffic.
- **Limited downtime**, so migration must be staged with fallback.
- **Mixed vendor equipment**, and unmanaged switches without diagnostics or priority support.
- **Existing cabling** that may not meet the requirements of new technology (category, shielding, length).

Recommended approach:

1. Survey passively and build an inventory.
2. Capture representative traffic over complete production cycles, including start-up, changeover, and fault cases.
3. Identify high-risk devices and flows.
4. Design the target architecture and a **migration path** with intermediate states, each of which is operable.
5. Pilot on one cell or line, then expand.
6. Keep rollback procedures for each stage.

### Documentation Deliverables

| Deliverable | Content |
| --- | --- |
| Requirements specification | Register of requirements with IDs, priorities, and verification methods |
| Design basis | Assumptions, constraints, standards, performance, availability, safety, and security criteria |
| Flow inventory and traffic model | Flows, classes, bandwidth and latency calculations |
| Network architecture document | Zones, topology, segmentation, redundancy, and rationale |
| Logical design | VLANs, address plan, routing, naming, service architecture |
| Physical design | Cable plans, layouts, cabinet drawings, power and grounding |
| Security design | Zone and conduit model, firewall rules, remote access, monitoring |
| Bill of materials and spares plan | Devices, firmware versions, spares, support terms |
| Risk register | Risks, owners, mitigations, residual risk |
| Test and acceptance plan | Verification procedures traced to requirements |
| Staging and migration plan | Sequence, fallback, schedule |
| Operation and maintenance plan | Monitoring, backup, patching, change management |

### Verification and Traceability

Each requirement is linked to a verification method and later to a test result.

| Method | Use |
| --- | --- |
| Inspection | Physical checks (cabling, labeling, IP ratings) |
| Analysis | Calculation of bandwidth, latency, availability |
| Demonstration | Showing a function operates (for example failover) |
| Test and measurement | Quantitative checks (latency, jitter, recovery time, throughput) |
| Review | Configuration and documentation reviews |

**Traceability matrix (illustrative)**

| Requirement | Design element | Verification | Result |
| --- | --- | --- | --- |
| NET-PERF-01 (update time, jitter) | Dedicated control VLAN, prioritization, hop limit of 4 | Measurement under maximum load | Pass |
| NET-AVL-02 (recovery ≤ 50 ms) | Ring with fast redundancy protocol, separate power feeds | Fault injection per link and switch | Pass |
| NET-SEC-03 (DMZ) | Two firewalls and DMZ servers | Rule review and connectivity test | Pass |
| NET-GRW-04 (spare ports, utilization) | 20 % spare ports, 10 GbE uplinks | Inspection and calculation | Pass |

### Worked Example: Packaging Line Network Plan

**Scenario:** A greenfield packaging line with 45 remote I/O nodes, 8 servo drives, a safety controller with 12 safe nodes, 3 vision cameras, 2 HMIs, and a plant historian. Production requires a 99.9 % line availability target for the network, a motion cycle of 1 ms, and a safety function response time limit of 60 ms (including the stopping time of the hazard, treated separately). The plant requires remote service by the machine builder and has a 5-year growth plan.

**Step 1: Requirements (excerpt)**

| ID | Requirement |
| --- | --- |
| NET-PERF-01 | Motion data update time 1 ms with jitter ≤ 1 µs between drives |
| NET-PERF-02 | I/O update time ≤ 4 ms |
| NET-AVL-01 | A single link or switch failure shall not stop the line. Recovery ≤ 50 ms for control and motion. |
| NET-SAF-01 | The safety network path shall meet the safety function response time budget. Safety traffic shall be isolated from vision traffic. |
| NET-SEC-01 | Remote service only through a DMZ with multi-factor authentication. No inbound connection to the control zone. |
| NET-GRW-01 | 20 % spare ports and 30 % maximum backbone utilization at year 5 |
| NET-ENV-01 | Field devices IP67, flex cable for the robot axis |

**Step 2: Traffic Model**

| Class | Flows | Bandwidth (illustrative) | Treatment |
| --- | --- | --- | --- |
| Motion | 8 drives at 1 ms | About 6 Mbit/s per direction | Synchronized, highest priority |
| I/O control | 45 nodes at 4 ms | About 6 Mbit/s | High priority |
| Safety | 12 safe nodes at 8 ms | About 1.3 Mbit/s | Dedicated segment |
| Vision | 3 cameras, 10 images/s each at 1 MB | About 240 Mbit/s | Dedicated VLAN and uplink |
| Supervisory | HMIs, historian | Under 2 Mbit/s | Medium to low priority |

The camera load (3 × 10 images/s × 1 MB × 8 bits = 240 Mbit/s) exceeds a 100 Mbit/s link by a wide margin, which is a clear case for a gigabit uplink and a separate VLAN or a dedicated physical path. The control and motion flows are small, so their problem is timing, not bandwidth.

**Step 3: Architecture Decisions**

| Decision | Rationale |
| --- | --- |
| Machine network with a ring topology using a fast media redundancy protocol, separate power feeds per switch | Meets recovery time NET-AVL-01 for control and motion, and avoids a single switch or link failure stopping the line |
| Vision cameras on a separate VLAN with a gigabit uplink to the image server | Prevents streaming from starving control traffic (NET-SAF-01, NET-PERF-01) |
| Safety controller and safe nodes on a dedicated physical segment | Keeps the safety function timing predictable, minimizes the attack surface |
| Control zone separated from the operations zone by a firewall, with a DMZ for remote access and historian replication | Meets NET-SEC-01 |
| Gigabit uplinks from the machine network to the plant backbone | Backbone utilization stays under the 30 % limit at year 5 [verify by calculation] |
| 20 % spare ports and spare fiber strands in each cabinet | Meets NET-GRW-01 |
| Grandmaster clock with a backup source in the control cabinet, with devices selected for the required synchronization profile | Supports the 1 µs synchronization requirement |

**Step 4: Verification Plan**

| Test | Acceptance |
| --- | --- |
| Latency and jitter measurement for motion and I/O under maximum vision and bulk traffic | Within NET-PERF-01 and NET-PERF-02 |
| Fault injection on each ring link and each switch power feed | Recovery ≤ 50 ms, no safety trips, no line stop |
| Safety connection fault tests and response time measurement | Within the safety budget |
| Firewall rule and remote access test | Only the allow-listed flows work, no inbound connection to the control zone |
| Cabling certification and labeling audit | All links pass, labels match documentation |
| Spare capacity inspection | At least 20 % spare ports per switch |

**Observations**

- Bandwidth was not the constraint for control traffic. Timing, isolation of streaming traffic, and recovery time drove the architecture.
- The vision requirement alone justified a separate VLAN and a faster uplink.
- Every design decision traces back to a numbered requirement, which makes the later verification and any future change assessment straightforward.

### Common Mistakes

| Mistake | Consequence |
| --- | --- |
| Starting with product selection instead of requirements | A design that fits the vendor catalog but not the process |
| Using average bandwidth as the only planning metric | Missed bursts, multicast fan-out, and latency problems |
| Ignoring the failure-mode load | Redundant link overloads when its partner fails |
| Planning for day-one load only | Early saturation and rework |
| Vague requirements ("fast", "reliable", "secure") | Disputes at acceptance, no way to verify |
| Not involving safety, security, and maintenance early | Late conflicts and costly changes |
| Mixing video and bulk traffic with control traffic without isolation | Missed cycles and unexplained control faults |
| Treating redundancy as independent when paths share a tray, power feed, or switch | Common-cause outage |
| Choosing a redundancy mechanism by name without checking the recovery time against the application tolerance | Machine stops during failover |
| Flat network without segmentation | Broadcast storms and fast spread of faults and malware |
| Duplicate IP or safety addresses between identical machines | Connection failures at commissioning |
| Active scanning of fragile live networks | Production disturbance |
| Poor documentation and labeling | Long repair times, errors during changes |
| Ignoring EMC, grounding, and cable separation | Intermittent faults that are hard to diagnose |
| Selecting components with a short support horizon for a long-lived plant | Obsolescence problems |
| No staging or rollback plan in brownfield projects | High risk of unplanned downtime |
| Skipping verification against the original requirements | Unknown compliance, hidden defects |

### Design Best Practices

- Capture requirements as **numbered, measurable, testable statements** with an owner, and maintain a register through the project.
- Engage **all stakeholder groups** early, and record conflicts and their resolution.
- **Measure** existing networks passively, and **calculate** new ones. Validate critical assumptions in a lab prototype.
- Plan around **flows, classes, and timing**, not only bandwidth.
- Keep **headroom** at every layer, and check the **failure-mode** capacity.
- Choose **redundancy by required recovery time** and provide physical independence of redundant paths.
- Segment by **function and security zone**, and keep real-time Layer 2 domains within their supported scope.
- Standardize **device models, naming, addressing, and machine interfaces** to reduce operating complexity.
- Integrate **security and safety** into the plan from the beginning.
- Plan for the **lifecycle**: spares, firmware management, obsolescence, backups, monitoring, and training.
- Deliver **documentation** that matches the as-built state, and keep it under change control.
- Stage the implementation with **entry and exit criteria**, and verify each stage against the requirements.

### Limitations and Assumptions

- Numerical values in this document (utilization limits, recovery times, growth factors, and example budgets) are illustrative. Real values depend on the technology, vendor, and application, and the manufacturers' design guidelines take precedence.
- Latency and jitter models are simplified. Detailed analysis of scheduled or prioritized networks requires the vendor's or standard's calculation methods.
- Redundancy protocol recovery times depend on ring size, configuration, and device implementations. Verify them by test.
- Standards and regulatory requirements differ by region, industry, and edition. Verify the applicable set for the project.
- Planning cannot remove all uncertainty. The design basis should state assumptions and provide a way to check them during commissioning and operation.

**Conclusion**

Requirements gathering and network planning turn an ambiguous need into a verifiable design basis. The process begins with all stakeholders, captures functional, performance, availability, safety, security, environmental, and lifecycle requirements as measurable statements, characterizes traffic flow by flow, and derives latency, capacity, and availability budgets. Those budgets drive the choice of topology, segmentation, redundancy, addressing, physical layer, and security zones, and the whole design is documented, risk-assessed, staged, and traced back to the requirements for verification. A network planned this way meets its performance and safety targets at commissioning and remains manageable as the plant grows and changes.

**Related Topics**

- Network architecture models: Purdue model, zones and conduits, and IEC 62443 reference designs
- Redundancy protocols: MRP, RSTP, PRP, HSR, and TSN frame replication
- Time-Sensitive Networking for deterministic traffic and scheduled communication
- Time synchronization with PTP and NTP in industrial networks
- Industrial switch selection, configuration, VLANs, QoS, and multicast management
- Industrial cabling, grounding, EMC, and installation practice (IEC 61918)
- Industrial wireless and mobile connectivity planning
- Network monitoring, diagnostics, and asset management for OT
- Industrial DMZ and secure remote access design
- Commissioning, acceptance testing, and handover documentation