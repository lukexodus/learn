## Seriplex and Other Sensor-Actuator Bus Systems

### Overview

Seriplex (Serial Multiplexed Control Bus), developed in 1987 by Automated Process Control Inc. and later standardized as IEC 62026-6 (now withdrawn), is a legacy sensor-actuator bus sharing AS-Interface's target niche of simple, low-cost binary field devices, but distinguished by its distributed, shift-register-style data distribution mechanism and, in its most distinctive feature, the ability to operate without any supervisory processor at all for basic interlocking logic. This reference examines Seriplex's core architecture alongside a broader survey of other sensor-actuator bus systems that occupied the same low-end automation tier as AS-Interface during the same general era, positioning them relative to the more thoroughly documented systems covered elsewhere in this material.

### Seriplex Physical Layer

Seriplex uses a single cable containing two twisted conductor pairs, physically separating power delivery from communication signaling — a design difference from AS-Interface, which combines power and data on the same two conductors:

| Cable Pair | Function |
| --- | --- |
| Pair 1 | Communication medium (data signaling) |
| Pair 2 | Power delivery to connected devices |

| Physical Characteristic | Seriplex Specification |
| --- | --- |
| Maximum cable run | Approximately 1500 meters, substantially longer than many comparable sensor-actuator buses of the same era, which the source material notes are commonly limited to around 300 meters |
| Target devices | Simple devices such as push buttons, valves, contactors, and limit switches |
| Wiring approach | A single cable connects all devices, reducing cabling costs relative to point-to-point wiring of each device |

### Distributed Logic Without a Supervisory Processor

Seriplex's most architecturally distinctive feature is that its control scheme can operate using **intelligent modules that provide a direct link between inputs and outputs**, functioning similarly to hardwired logic gates, without requiring a central supervisory processor for basic interlocking or control functions:

```mermaid
flowchart TD
    A["Input Module<br/>(e.g., limit switch)"] --> B["Seriplex Bus<br/>(shared data medium)"]
    B --> C["Output Module<br/>(e.g., contactor)"]
    C --> D["Direct input-to-output mapping<br/>configured at the module level,<br/>no host processor required"]
```

This obviates the need for a supervisory processor for simple control schemes, meaning a Seriplex segment can implement basic interlocking logic (an input state directly driving an output state) entirely at the device/module level. For applications requiring more sophisticated supervisory control, the network is connected to a host processor via interface adapters, layering conventional PLC/host-based control on top of the same physical bus when needed. This "logic-in-the-bus" capability is a distinctive design point not shared by AS-Interface, which always requires a master device to mediate cyclic data exchange even for the simplest interlocking applications. [oreilly](https://www.oreilly.com/library/view/fieldbus-and-networking/9781466586765/xhtml/C018_chapter13.xhtml)[oreilly](https://www.oreilly.com/library/view/fieldbus-and-networking/9781466586765/xhtml/C018_chapter13.xhtml)

### Comparison with AS-Interface

| Property | Seriplex | AS-Interface |
| --- | --- | --- |
| Cable structure | Two separate twisted pairs (data + power) | Single flat two-conductor cable (data and power combined) |
| Maximum cable run | ~1500 m | ~100 m (without repeaters) |
| Supervisory processor requirement | Optional — direct input/output logic possible without one | Required — Master mediates all cyclic data exchange |
| Standardization status | Formerly IEC 62026-6, now withdrawn | Active, EN 50295 / IEC 62026-2 |
| Target devices | Simple binary I/O (push buttons, valves, contactors, limit switches) | Simple binary I/O (sensors, actuators) |

The substantially longer maximum cable run and the processor-optional logic capability represent Seriplex's principal differentiators from AS-Interface, even though both protocols targeted essentially the same class of simple discrete field devices during overlapping periods of industrial network development.

### Standardization History and Current Status

Seriplex was standardized internationally as part of the IEC 62026 series — the same overall standards family that includes AS-Interface (IEC 62026-2) and DeviceNet (IEC 62026-3) — as Part 6, covering the Seriplex Serial Multiplexed Control Bus interface between controllers and control circuit devices or switching elements. The standard specified the physical and operating characteristics needed for interchangeability of components using the Seriplex interface. However, IEC 62026-6:2001 has since been withdrawn, reflecting Seriplex's declining industry relevance relative to more widely adopted sensor-actuator bus alternatives, particularly AS-Interface, which has remained an actively maintained standard. [IEC 62026-6:2001 +2](https://scc-ccn.ca/standardsdb/standards/2038669)

```mermaid
flowchart TD
    A["IEC 62026 Series:<br/>Low-voltage switchgear/controlgear<br/>controller-device interfaces"] --> B["Part 2: AS-Interface<br/>(active standard)"]
    A --> C["Part 3: DeviceNet<br/>(active standard)"]
    A --> D["Part 6: Seriplex<br/>(withdrawn 2001)"]
```

### Other Sensor-Actuator Bus Systems of the Same Era

Beyond Seriplex, several other sensor-actuator level bus systems occupied a similar low-end automation niche during the period when AS-Interface, DeviceNet, and Foundation Fieldbus were also being established, generally sharing the common design goals of reduced cabling, simple device support, and low per-node cost:

| System | General Characteristics |
| --- | --- |
| SDS (Smart Distributed System) | A CAN-based sensor-actuator bus (distinct from DeviceNet despite also running over CAN), targeting simple sensor/actuator connectivity with a proprietary application layer |
| InterBus Loop / InterBus-S variants | Simplified, lower-cost variants of the full Interbus ring architecture, targeting simpler sensor/actuator applications while retaining the Summation Frame ring concept at reduced scale |
| CompoBus/S | A sensor-level bus developed by a major automation vendor, targeting high-speed binary I/O scanning distinct from that vendor's higher-capability fieldbus offerings |

[Inference: detailed technical specifications for these additional systems (SDS, InterBus Loop, CompoBus/S, and similar era-contemporary sensor-actuator buses) are less thoroughly documented in current, readily available technical literature compared to AS-Interface, DeviceNet, or Foundation Fieldbus, reflecting their generally more limited or vendor-specific historical adoption; the characteristics summarized above represent general positioning rather than verified detailed technical specifications, and should be treated as approximate unless corroborated against surviving vendor or standards documentation for a specific system.]

### Common Architectural Pattern Across Sensor-Actuator Buses

Despite differing physical-layer and data-link mechanisms, this generation of sensor-actuator level buses (AS-Interface, Seriplex, and their less-documented contemporaries) shared a common set of design priorities distinguishing them from higher-capability fieldbuses (DeviceNet, Foundation Fieldbus, Profibus):

| Shared Design Priority | Contrast with Higher-Capability Fieldbuses |
| --- | --- |
| Minimal per-device data payload | A few bits per device, versus bytes-to-tens-of-bytes for process/motion control fieldbuses |
| Simplified or eliminated termination/topology rules | AS-Interface has no termination requirement at all; Seriplex's specific topology rules are less thoroughly documented but targeted similarly simple installation |
| Low per-node cost | Enabling economical connection of very simple, high-volume device types (limit switches, indicator lights) that would not justify a more expensive fieldbus interface |
| Reduced or eliminated need for device-level intelligence | Simple devices need not implement a sophisticated protocol stack, keeping device cost low |

### Why This Bus Tier Existed Separately from Higher-Layer Fieldbuses

The proliferation of distinct sensor-actuator bus systems (AS-Interface, Seriplex, SDS, and others) during this period reflects an industry-wide recognition that the simplest class of field devices — push buttons, limit switches, indicator lights, simple solenoid valves — did not require, and could not economically justify, the fuller command sets, addressing flexibility, and data payload capacity of protocols designed for transmitters, drives, or complex I/O modules. This same underlying rationale is why AS-Interface, as the surviving and actively standardized member of this bus tier, continues to occupy its own layer beneath DeviceNet, CANopen, or Profibus DP in the automation hierarchy rather than being displaced entirely by those more capable protocols. [Inference: the specific competitive and technical factors that led AS-Interface to become the dominant surviving standard in this tier while Seriplex and other contemporaries saw their standards withdrawn or adoption decline are a market-history question not fully addressable from protocol specification documents alone.]

**Key Points**

- Seriplex separates power and data onto distinct twisted pairs within a single cable, achieves a substantially longer maximum cable run than many contemporaries, and uniquely supports direct input-to-output logic without requiring a supervisory host processor.
- Seriplex was standardized as IEC 62026-6 within the same standards family as AS-Interface (Part 2) and DeviceNet (Part 3), but this standard has since been withdrawn, reflecting its diminished industry position relative to AS-Interface.
- Other era-contemporary sensor-actuator buses (SDS, InterBus Loop, CompoBus/S, among others) shared the same general design niche but are, in current available documentation, less thoroughly specified than AS-Interface, DeviceNet, or Seriplex.
- The entire sensor-actuator bus tier existed to serve simple binary field devices whose cost and complexity requirements did not justify the fuller capabilities of higher-layer fieldbuses, a rationale that continues to justify AS-Interface's distinct position in the automation hierarchy today.

### Related Topics

- AS-Interface Architecture and Cable Topology
- AS-Interface Addressing and Master-Slave Cycle
- Interbus Ring Architecture and Summation Frame
- DeviceNet Architecture and CAN-Based Foundation
- CAN Frame Formats and Bitwise Arbitration
- Profibus DP and Profibus PA Architecture Comparison