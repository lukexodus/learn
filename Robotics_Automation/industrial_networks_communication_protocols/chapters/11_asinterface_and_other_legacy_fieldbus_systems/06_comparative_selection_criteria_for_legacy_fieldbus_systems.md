## Comparative Selection Criteria for Legacy Fieldbus Systems


### Overview

Selecting among the legacy fieldbus systems covered in this material — AS-Interface, Seriplex, Interbus, LonWorks, and by extension the wider set of protocols discussed across this curriculum (CAN-based networks, HART, Foundation Fieldbus, DeviceNet, ControlNet) — requires weighing a consistent set of technical and practical criteria against a specific application's actual requirements, since no single protocol dominates across every dimension. This reference synthesizes the comparative factors most relevant to legacy fieldbus selection, drawing together the architectural distinctions established for each system elsewhere in this material into a structured decision framework.

### Primary Selection Dimensions

| Dimension | Key Question |
| --- | --- |
| Device complexity match | Does the protocol's data payload and command capability match the sophistication of the field devices being connected? |
| Determinism requirement | Does the application require guaranteed, bounded communication timing, or is best-effort/statistical timing acceptable? |
| Cable/topology constraints | What physical installation constraints (length, topology flexibility, termination) does the site impose? |
| Device density and addressing | How many devices must the network support, and how are they physically distributed? |
| Power delivery needs | Can devices be bus-powered, or do they require separate power wiring regardless of communication method? |
| Interoperability/multi-vendor requirement | Does the application require mixing devices from multiple manufacturers under a standardized command/object model? |
| Existing infrastructure and ecosystem | What does the site already have installed, and what tooling/expertise is already available? |

### Device Complexity Matching

The single most consequential selection criterion is matching protocol capability to the actual sophistication of the devices being connected — a mismatch in either direction (over-provisioning a simple sensor with an unnecessarily capable protocol, or attempting to force a complex device's data needs through an under-capable bus) produces avoidable cost or functional limitation:

```mermaid
flowchart TD
    A["Device Complexity Spectrum"] --> B["Simple Binary I/O<br/>(push buttons, limit switches, indicator lights)"]
    A --> C["Moderate Complexity<br/>(analog transmitters, simple drives)"]
    A --> D["High Complexity<br/>(intelligent transmitters, multi-axis drives, control-capable positioners)"]
    B -.->|"Best fit"| E["AS-Interface, Seriplex"]
    C -.->|"Best fit"| F["DeviceNet, CANopen, HART"]
    D -.->|"Best fit"| G["Foundation Fieldbus H1, ControlNet, LonWorks"]
```

Connecting simple push-button or limit-switch devices via a protocol designed for complex process transmitters (Foundation Fieldbus H1, for example) would impose unnecessary per-device cost and configuration complexity for data that AS-Interface's few-bit payload already fully represents; conversely, attempting to convey an intelligent transmitter's rich diagnostic and configuration parameter set through AS-Interface's minimal payload would require awkward workarounds or simply prove infeasible.

### Determinism Requirement Assessment

| Determinism Level | Example Requirement | Matching Protocols |
| --- | --- | --- |
| Hard real-time, guaranteed worst-case latency | Closed-loop motion control, coordinated multi-axis synchronization | ControlNet (CTDMA scheduled slots), Foundation Fieldbus H1 (LAS Compel Data) |
| Deterministic but statistically arbitrated | Priority-ordered process/discrete control where lower-priority messages tolerate occasional delay under load | CAN-based networks (CANopen, DeviceNet) via bitwise arbitration |
| Fixed, linearly predictable cyclic scan | Simple discrete I/O scanning where cycle time scales predictably with device count | AS-Interface (fixed master/slave polling cycle) |
| Best-effort / statistical | Building automation, monitoring, non-time-critical status reporting | LonWorks (predictive p-persistent CSMA) |

An application's actual tolerance for communication jitter and worst-case latency should drive this assessment directly — a hard real-time closed-loop control application misapplied to a best-effort protocol risks control loop instability or missed control deadlines, while a simple monitoring application over-specified onto a hard-real-time protocol incurs unnecessary engineering and configuration overhead without a corresponding functional benefit.

### Cable and Topology Constraints

| Protocol | Topology Flexibility | Termination Requirement | Notable Physical Constraint |
| --- | --- | --- | --- |
| AS-Interface | Arbitrary (star, tree, line, ring, mixed) | None | ~100 m without repeaters |
| Seriplex | Single-cable, less topology-restrictive than bus protocols | Less documented, generally simplified | ~1500 m maximum run |
| CAN-based (CANopen, DeviceNet) | Bus/trunk-and-drop | Required (120Ω x2) | Bit-rate/distance trade-off |
| Foundation Fieldbus H1 | Bus, tree, or point-to-point | Required (100Ω x2) | Voltage drop constrains bus-powered device count |
| Interbus | Physical ring, active repeating | Not applicable (ring completion is the integrity check) | Ring interruption at any point affects entire segment |
| LonWorks | Flexible, multi-media, router-interconnected | Media-dependent | Supports heterogeneous media within one logical network |

A site's existing conduit runs, device physical distribution, and hazardous-area classification requirements often constrain topology choice as much as, or more than, pure protocol capability considerations — an installation with many widely scattered simple devices favors AS-Interface's topology-free flat cable, while an installation requiring long single-cable runs to distant simple devices might favor Seriplex's greater maximum distance, where still available and supportable.

### Device Density and Addressing Capacity

| Protocol | Practical Maximum Devices per Segment |
| --- | --- |
| AS-Interface (Standard) | 31 |
| AS-Interface (Extended A/B) | 62 |
| DeviceNet | 64 (MAC ID 0-63) |
| CANopen | 127 (Node-ID 1-127) |
| Foundation Fieldbus H1 | Commonly 12-16 devices practical (bus-powered), up to 32 in less power-constrained configurations |
| LonWorks | Very large (thousands of nodes achievable via multi-channel router interconnection) |

Applications requiring very high device counts on a single logical network favor protocols with either large native address spaces or router-based segment interconnection (LonWorks), while applications with modest device counts but requiring rich per-device data exchange favor protocols like Foundation Fieldbus H1, where device count is deliberately traded against per-device data/control sophistication.

### Power Delivery Considerations

| Protocol | Bus Power Capability | Practical Implication |
| --- | --- | --- |
| AS-Interface | Native (power and data share the same 2 conductors) | Eliminates separate power wiring entirely for compatible devices |
| Foundation Fieldbus H1 | Supported, but power budget/voltage drop is a binding segment design constraint | Requires careful segment power calculation (covered separately) |
| DeviceNet | Supported (separate power conductors within the same cable) | Simplifies wiring versus fully separate power runs |
| Seriplex | Supported via a dedicated power pair within the same cable | Similar wiring simplification to DeviceNet's approach |
| HART (wired) | Loop-powered devices common in Point-to-Point mode | Long-established practice in process instrumentation |
| LonWorks | Media-dependent; not universally bus-powered | Power delivery approach varies by selected physical medium |

Where eliminating separate power wiring runs is a significant installation cost driver — common in retrofit or brownfield projects with limited additional conduit capacity — bus-powered options (AS-Interface, DeviceNet, Foundation Fieldbus H1 within its power budget limits) offer a meaningful installation cost advantage over protocols requiring independent power distribution.

### Interoperability and Multi-Vendor Requirements

| Protocol | Standardization/Interoperability Mechanism |
| --- | --- |
| CANopen | Object Dictionary + standardized device profiles (CiA 401, 402, etc.) |
| DeviceNet | CIP object model + standardized device profiles, shared with ControlNet/EtherNet/IP |
| Foundation Fieldbus | Standardized Function Blocks + DD/Capability Files |
| HART | Universal/Common Practice/Device-Specific command tiers + DD files |
| AS-Interface | Standardized device profiles for common device categories |
| LonWorks | Standard Network Variable Types (SNVTs) |

Applications requiring devices from multiple manufacturers to interoperate reliably under a single standardized data/command model benefit from protocols with mature, well-adopted device profile ecosystems; a single-vendor or tightly controlled device population may tolerate a less standardized or more proprietary approach without practical interoperability difficulty, potentially opening up a wider range of otherwise-unsuitable protocol choices.

### Existing Infrastructure and Ecosystem Considerations

Beyond pure technical fit, practical selection is frequently constrained by factors external to the protocols' technical characteristics:

- **Existing installed base**: extending an existing plant's predominant fieldbus (rather than introducing a second, unrelated protocol) often reduces spare parts, training, and integration complexity, even where a different protocol might offer marginally better technical fit for a specific new application.
- **Available engineering expertise**: a site's existing staff familiarity with a particular protocol's configuration tools, diagnostic practices, and troubleshooting patterns has real operational value that pure technical comparison does not capture.
- **Vendor and product availability**: a technically well-suited protocol offers little practical benefit if the specific device types required for an application are not available, or are available only from a limited vendor pool, for that protocol.
- **Long-term support and standard status**: a formally withdrawn standard (such as Seriplex's IEC 62026-6) carries greater long-term supportability risk than an actively maintained one (AS-Interface's ongoing EN 50295/IEC 62026-2 status), a consideration particularly relevant for long-service-life industrial installations.

### Structured Decision Summary

```mermaid
flowchart TD
    A["Start: Characterize the application"] --> B{"Device complexity?"}
    B -->|"Simple binary I/O"| C{"Bus power +<br/>topology freedom priority?"}
    C -->|"Yes"| D["AS-Interface"]
    C -->|"No, longer distance priority"| E["Seriplex (if still supportable)<br/>or evaluate alternatives"]
    B -->|"Moderate (analog, simple drives)"| F{"Hard real-time<br/>determinism required?"}
    F -->|"Yes"| G["ControlNet or Foundation Fieldbus H1"]
    F -->|"No"| H["CANopen, DeviceNet, or HART"]
    B -->|"Complex (intelligent devices,<br/>control-in-the-field)"| I["Foundation Fieldbus H1"]
    B -->|"Building automation,<br/>multi-media, peer-to-peer"| J["LonWorks"]
```

This decision structure is illustrative rather than exhaustive — real selection decisions typically weigh several of the above dimensions simultaneously, and existing infrastructure or vendor constraints frequently override an otherwise clean technical-fit conclusion. [Inference: an actual field selection decision should incorporate a formal requirements analysis specific to the application, site constraints, and organizational context, rather than relying solely on the generalized comparative framework presented here.]

**Key Points**

- Device complexity matching is the most consequential selection criterion, since both over-provisioning and under-provisioning protocol capability relative to actual device sophistication carry avoidable cost or functional limitations.
- Determinism requirements separate hard-real-time-capable protocols (ControlNet, Foundation Fieldbus H1) from statistically-arbitrated (CAN-based) and best-effort (LonWorks) alternatives, and should be assessed against the application's actual latency/jitter tolerance rather than assumed.
- Physical constraints (cable length, topology, bus power feasibility) and device density requirements often narrow protocol choice as much as pure application-layer capability considerations.
- Non-technical factors — existing infrastructure, staff expertise, vendor availability, and a standard's ongoing maintenance status — frequently carry practical weight equal to or exceeding pure technical comparison in real-world selection decisions.

### Related Topics

- AS-Interface Architecture and Cable Topology
- Seriplex and Other Sensor-Actuator Bus Systems
- Interbus Ring Architecture and Summation Frame
- LonWorks and LonTalk Protocol Architecture
- Foundation Fieldbus H1 Architecture
- CAN in Industrial versus Automotive Applications