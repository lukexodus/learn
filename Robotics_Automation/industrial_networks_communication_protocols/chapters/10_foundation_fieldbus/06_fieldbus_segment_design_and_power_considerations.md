## Fieldbus Segment Design and Power Considerations

### Overview

Designing a Foundation Fieldbus H1 segment requires balancing several interdependent physical-layer constraints: cable length, device power budget, signal quality, and — in hazardous locations — intrinsic safety current/energy limits. Unlike higher-layer Function Block or scheduling design, segment design is fundamentally an electrical engineering exercise, since H1's Manchester-encoded signal and, in many installations, bus-supplied device power must both travel reliably over the same twisted-pair wiring. This reference covers the physical design rules governing segment topology, power budgeting, cable selection, and hazardous-area considerations.

### Segment Topology Options

H1 segments can be wired in several topology patterns, often combined within a single segment:

| Topology | Description | Typical Use |
| --- | --- | --- |
| Bus (trunk-and-spur) | A main trunk cable with shorter spur cables dropping to individual devices | Most common; balances wiring simplicity with device accessibility |
| Tree (chicken foot / daisy chain) | Devices connect via a junction box or field termination panel, each with its own home-run spur | Simplifies troubleshooting (isolating one device doesn't affect others) at the cost of more cable |
| Point-to-point | A single device per H1 segment with no other devices sharing the wiring | Rare for standard H1 given the protocol's multi-drop design intent, but sometimes used for critical single-device applications |

```mermaid
flowchart TD
    subgraph Bus["Bus (Trunk-and-Spur)"]
    T1["Trunk Cable"] --- S1["Spur"] --- D1["Device 1"]
    T1 --- S2["Spur"] --- D2["Device 2"]
    T1 --- S3["Spur"] --- D3["Device 3"]
    end
    subgraph Tree["Tree (Chicken Foot)"]
    JB["Junction Box"] --- H1["Home Run"] --- D4["Device 4"]
    JB --- H2["Home Run"] --- D5["Device 5"]
    JB --- H3["Home Run"] --- D6["Device 6"]
    end
```

### Cable Types and Length Limits

Foundation Fieldbus defines several standardized cable types (Type A through Type D), each with different characteristics affecting maximum segment length:

| Cable Type | Description | Relative Maximum Trunk Length |
| --- | --- | --- |
| Type A | Shielded twisted pair, individually shielded (single pair, dedicated fieldbus cable) | Longest — commonly cited around 1900 m |
| Type B | Multiple shielded twisted pairs, overall shield | Shorter than Type A |
| Type C | Multiple twisted pairs, no shield | Shorter still |
| Type D | Multi-conductor, non-twisted, non-shielded (not recommended for new installations) | Shortest, most susceptible to noise |

[Inference: exact maximum length figures for each cable type depend on the specific installation's total spur length, device count, and power supply configuration; the Type A figure above is a commonly cited representative value under favorable conditions rather than a fixed constant applicable to every installation.] Total segment length is calculated as trunk length plus the sum of all spur lengths, meaning a segment with many devices on individually wired spurs consumes length budget faster than one with devices clustered near the trunk.

### Spur Length Constraints

Beyond overall segment length, individual spur length is separately constrained, since excessively long spurs introduce signal reflection and attenuation issues even when total segment length remains within budget:

| Number of Devices on Segment | Typical Maximum Individual Spur Length |
| --- | --- |
| Fewer devices (lower density) | Longer permissible spur length per device |
| More devices (higher density) | Shorter permissible spur length per device |

[Inference: specific spur length limits scale inversely with device count per the Foundation Fieldbus physical layer specification's guidelines, but exact figures depend on cable type and total segment configuration; consult the current Fieldbus Foundation physical layer wiring guidelines for specific length tables.]

### Termination Requirements

Every H1 segment requires exactly two 100Ω terminators, installed at the two physical extremes of the network (not at every device, and not at every branch point):

```mermaid
flowchart LR
    Term1["Terminator<br/>(100Ω)"] --- D1["Device 1"] --- D2["Device 2"] --- D3["Device 3"] --- Term2["Terminator<br/>(100Ω)"]
```

Incorrect termination — missing terminators, terminators installed at intermediate points, or more than two terminators on a segment — produces signal reflections that degrade communication reliability, potentially causing intermittent communication errors that can be difficult to diagnose without dedicated fieldbus signal-quality test equipment. This termination principle is analogous in purpose to the two-terminator requirement seen in CAN-based networks (CANopen, DeviceNet), though H1's Manchester-encoded signal and specific impedance value (100Ω rather than CAN's 120Ω) reflect its distinct physical layer design.

### Bus-Powered Device Current Budget

Many H1 installations use **bus power**, where the same twisted-pair cable carrying communication signals also delivers DC power (commonly 9-32V DC, device-dependent) to field devices, eliminating the need for separate power wiring to each instrument:

```mermaid
flowchart TD
    A["Power Supply<br/>(H1 Power Conditioner)"] --> B["Trunk Cable<br/>(carries both power and signal)"]
    B --> C["Device 1<br/>(draws current from bus)"]
    B --> D["Device 2<br/>(draws current from bus)"]
    B --> E["Device 3<br/>(draws current from bus)"]
```

Because every bus-powered device draws current from the same shared supply, the segment's total device count is constrained by the **power supply's total current capacity divided by each device's individual current draw**, in addition to (and often more restrictively than) the maximum device count otherwise permitted by the segment's communication protocol limits.

**Illustrative power budget calculation:**

$$N_{max} = \left\lfloor \frac{I_{supply}}{I_{device}} \right\rfloor$$

Where $N_{max}$ is the maximum number of devices the segment's power supply can support, $I_{supply}$ is the power conditioner's total available current, and $I_{device}$ is each device's typical current draw (which varies significantly by device type and manufacturer, commonly in the range of 10-30 mA per device, though this varies). [Inference: this simplified calculation ignores voltage drop along the cable length, which becomes a separate and often more restrictive constraint on longer segments — actual segment design requires verifying that the minimum required device operating voltage is maintained at the most distant device on the segment, not just that total current capacity is sufficient.]

### Voltage Drop Considerations

Beyond total current capacity, cable resistance causes voltage drop along the segment's length, meaning the device physically farthest from the power supply receives the lowest voltage. Segment designers must verify that even the most distant device receives sufficient voltage to operate reliably, accounting for:

- Cable gauge and total cable length (longer, thinner cable produces greater voltage drop)
- Cumulative current draw of all devices between the power supply and the device in question
- The specific device's minimum operating voltage specification

[Inference: exact voltage drop calculations require applying standard DC circuit analysis using the specific cable's resistance-per-unit-length rating and the actual current draw profile of all devices on the segment; dedicated Fieldbus segment design software tools are commonly used in practice to perform this calculation rather than manual computation, particularly for complex tree/spur topologies.]

### Intrinsic Safety Considerations in Hazardous Areas

In hazardous (explosive atmosphere) locations, H1 segments frequently must comply with **intrinsic safety (IS)** requirements, which limit the electrical energy available to field devices to levels incapable of igniting a surrounding explosive atmosphere:

| IS Consideration | Effect on Segment Design |
| --- | --- |
| IS barrier/isolator current limiting | Restricts total available current below what a non-IS power conditioner could supply, typically reducing maximum device count on an IS segment compared to a general-purpose (non-hazardous-area) segment |
| Entity concept parameters | Each IS device and barrier has defined maximum voltage/current/power/capacitance/inductance ratings that must be verified as compatible when combined on the same IS segment |
| Cable capacitance/inductance limits | IS installations impose maximum cable length limits based on the cable's electrical characteristics interacting with the IS barrier's energy-limiting parameters, separate from ordinary signal-quality-based length limits |

Because IS current limiting is typically more restrictive than a standard (non-hazardous-area) power conditioner's capacity, IS segments commonly support fewer devices per segment than an equivalent general-purpose installation — a trade-off accepted in exchange for the safety guarantee IS provides in a hazardous atmosphere. [Inference: specific IS entity parameter calculations and applicable regional/national hazardous-area certification requirements (ATEX, IECEx, NEC/CEC Class/Division systems) vary by jurisdiction and specific equipment certification, and must be verified against the actual certified entity parameters of the specific barriers and devices used in a given installation — this is a safety-critical calculation that should be performed by qualified personnel following the applicable regional standards.]

### Segment Design Software and Verification

Given the multiple interacting constraints (cable length, spur length, total current, voltage drop, and potentially IS entity parameters), Foundation Fieldbus segment design is commonly performed using dedicated segment design software tools that model the specific cable type, topology, device power draw, and power supply characteristics to verify a proposed segment design meets all applicable limits before installation. [Inference: specific tool names and current capabilities are vendor-specific and evolve over time; consulting current Fieldbus Foundation or equipment vendor documentation is recommended for tool selection appropriate to a specific project's scale and hazardous-area requirements.]

**Key Points**

- Segment length, spur length, and termination are signal-quality constraints independent of power considerations, while current budget and voltage drop are separate, power-related constraints that often prove more restrictive in bus-powered installations.
- Exactly two 100Ω terminators are required per segment, placed at the physical extremes — a rule directly analogous in purpose to CAN-based networks' own two-terminator requirement despite the differing impedance value.
- Bus-powered device count is limited by the lesser of the communication-protocol-imposed device limit and the power-supply-current-and-voltage-drop-imposed limit, with voltage drop at the most distant device often the binding constraint on longer segments.
- Intrinsic safety requirements in hazardous areas impose additional, typically more restrictive current/energy limits governed by entity-concept parameter matching between barriers, cabling, and devices, requiring qualified verification against applicable hazardous-area standards.

### Related Topics

- Foundation Fieldbus H1 Architecture
- Link Active Scheduler and Deterministic Communication
- Device Description and Capability Files
- Foundation Fieldbus High Speed Ethernet
- Intrinsically Safe Circuit Design for Process Instrumentation
- Comparison of HART, Foundation Fieldbus, and Profibus PA