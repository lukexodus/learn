## Sensor and Actuator Network Selection


### Overview

Selecting a network for sensors and actuators is an engineering decision that balances signal type, data volume, determinism, installation cost, diagnostics, safety, and integration with the higher-level control system. At the device level (the lowest layer of the automation hierarchy, below the controller and fieldbus/Ethernet layers), the main candidate technologies are conventional hard-wired I/O (24 V DC discrete, 4–20 mA / 0–10 V analog), AS-Interface (AS-i), IO-Link (IEC 61131-9, SDCI), IO-Link Wireless, CANopen and DeviceNet (CAN-based), and Industrial Ethernet device-level extensions such as PROFINET, EtherNet/IP, and Single Pair Ethernet (SPE, IEEE 802.3cg 10BASE-T1L and related). The goal is not to find a universally best protocol but to map application requirements to the protocol whose strengths match them.

**Key Points**

- Start from requirements (signal types, node count, data per node, cycle time, environment, safety, diagnostics, lifecycle), not from a preferred technology.
- Device-level networks are often combined: for example, IO-Link for smart sensors, AS-i for binary devices, and a PROFINET or EtherNet/IP backbone.
- Total installed cost includes cabling, connectors, commissioning, spare parts, and downtime, not just the device price.
- Ecosystem factors (vendor support, engineering tools, in-house skills, brownfield compatibility) frequently outweigh small technical differences.
- Values quoted in this document (cycle times, lengths, node counts) are typical or specification-level figures; verify them against the current standards and product datasheets.

### Recap of Candidate Technologies

Each technology is summarized briefly so this content can be read on its own.

| Technology | Core idea | Typical data per node | Topology | Cabling |
| --- | --- | --- | --- | --- |
| Conventional I/O | One wire pair (or more) per signal to I/O modules | 1 bit (discrete) or one analog value | Star / home-run | Multi-core cable, terminal blocks |
| AS-Interface | Single-master polled bus; data and power on one yellow profile cable | 4 bits in / 4 bits out (ASi-5: up to 32 bits) | Line, tree, star, ring | Two-wire unshielded, piercing-tap connectors |
| IO-Link | Point-to-point digital link between a master port and one device | 1 to 32 bytes process data, plus acyclic parameters | Star (master with multiple ports) | Unshielded 3- to 5-wire M12 (up to 20 m) |
| IO-Link Wireless | Wireless extension using 2.4 GHz frequency hopping and scheduled access | Similar to IO-Link | Star via W-Master tracks | Radio (W-Master and W-Devices) |
| CANopen / DeviceNet | Multi-drop bus with message-based addressing | Up to 8 bytes per frame | Trunk and drop | Shielded twisted pair, often with power |
| PROFINET / EtherNet/IP devices | Ethernet-based devices directly on the network | Bytes to kilobytes | Line, star, ring | Industrial Ethernet (copper or fiber) |
| Single Pair Ethernet (SPE) | Ethernet over one twisted pair, potentially with power | Bytes to kilobytes | Line/star, multidrop (10BASE-T1S) | Single twisted pair |

### Selection Criteria

**1. Signal type and data volume**

- **Binary signals** (proximity switches, limit switches, valves): AS-i and discrete I/O are cost-effective; IO-Link works well when devices are already smart.
- **Analog or high-resolution measurements** (temperature, pressure, distance): IO-Link transmits digital values without analog conversion errors; AS-i handles analog via multiplexed profiles at reduced update rates.
- **Parameterization and diagnostics data**: IO-Link provides acyclic parameter access (ISDU) and event reporting natively; AS-i offers limited parameter bits (more with ASi-5 and IO-Link integration).
- **Large or complex payloads** (vision sensors, drives with many variables): device-level Ethernet or CAN-based networks are more appropriate.

**2. Timing and determinism**

The update time seen by the application is bounded by the network cycle time plus device and controller processing:

$$T_{\text{update}} \approx T_{\text{device}} + T_{\text{network cycle}} + T_{\text{master}} + T_{\text{PLC scan}}$$

- AS-i: about 5 ms (up to 31 slaves) to about 10 ms (extended addressing with up to 62 slaves), as specified for the classic profiles.
- IO-Link: minimum cycle time as low as about 0.4 ms (COM3, 230.4 kbit/s), with device-specific configured cycle times commonly in the low milliseconds.
- IO-Link Wireless: design target of about 5 ms cycle with scheduled access [Inference: actual latency depends on configuration and RF conditions].
- CAN-based networks: depends on baud rate, bus load, and message priorities [Inference: arbitration-based access gives priority-dependent, not uniform, latency].
- Ethernet-based: scales from milliseconds to sub-millisecond with real-time extensions (for example PROFINET RT/IRT or TSN) depending on the implementation.

**3. Topology, distance, and number of nodes**

| Criterion | AS-i | IO-Link | CANopen | Ethernet device-level |
| --- | --- | --- | --- | --- |
| Max nodes per segment | 31 (62 A/B; ASi-5 up to 96) | One device per port; masters typically 4 to 8 ports | Up to 127 node IDs (practical limits lower) | Limited by switch infrastructure |
| Max distance | 100 m per segment, extendable with repeaters | 20 m device to master | Depends on baud rate (for example 1 Mbit/s over about 25 m to 500 m at lower rates) | 100 m per copper segment |
| Topology flexibility | High (no terminators) | Star only | Bus with terminators | High (switches, rings) |

[Inference: the figures above are typical and should be confirmed per product and specification revision.]

**4. Installation and commissioning**

- **Wiring effort**: AS-i reduces wiring through single-cable, piercing-tap connections; IO-Link uses standard plug-and-play cables; conventional I/O requires the most cable and terminations.
- **Commissioning**: IO-Link supports automatic parameter download to replacement devices (data storage); AS-i supports automatic address programming for single-device replacement; conventional I/O relies on manual calibration.
- **Changeover and flexibility**: IO-Link and IO-Link Wireless support recipe changes by remote parameter setting; wireless options suit moving parts, tool changers, and rotary tables.

**5. Diagnostics and maintenance**

- IO-Link offers rich device-level diagnostics (events, error codes, device identification through IODD files).
- AS-i offers slave-level peripheral fault flags, configuration error detection, and electrical network diagnostics.
- Conventional I/O provides basic channel diagnostics (wire break, short circuit) only with diagnostic-capable modules.
- Predictive maintenance benefits from networks that expose condition data (for example temperature, operating hours, signal quality) to IT or cloud layers.

**6. Functional safety**

- **AS-i Safety at Work**: safe devices coexist with standard devices on one cable, using a safety monitor and a coded sequence; commonly certified up to SIL 3 / PL e depending on product and configuration.
- **IO-Link Safety**: a separate specification extending IO-Link with a safety layer [Unverified: confirm the availability and certification status of specific products].
- **Safe fieldbus (PROFIsafe, CIP Safety, FSoE)**: applicable where safe devices communicate directly through Ethernet or CAN-based networks.
- Wireless links require an appropriate safety concept and certified components before use in safety functions.

**7. Environment**

- **EMC and noise**: shielded cables (CAN, Ethernet) versus unshielded options (AS-i, IO-Link) [Inference: AS-i and IO-Link tolerate typical industrial noise by protocol design, but routing next to high-power cables still requires care].
- **Ingress protection and mechanical robustness**: IP67 M12 connectors (IO-Link, Ethernet) versus piercing-tap profile cable (AS-i) with self-sealing elastomer.
- **Hazardous areas**: intrinsically safe or explosion-protected variants exist for some technologies; availability is product-specific.
- **Moving applications**: wireless, slip-ring alternatives, or flexible cables for robots, rotary tables, and tool changers.

**8. Power**

- AS-i carries about 30 V DC power on the same cable as data, typically with a separate auxiliary 24 V (black) cable for higher-current actuators.
- IO-Link supplies device power through the same M12 connection (class A ports commonly around 200 mA per port; class B ports provide additional auxiliary power) [Inference: verify per master specification].
- CANopen and DeviceNet can include power in the cable; Ethernet devices may use PoE or SPE power options (PoDL) depending on the variant.

### Decision Framework

```mermaid
flowchart TD
    A["Start: define signals, node count, data per node, cycle time"] --> B{"Safety functions required?"}
    B -- "Yes" --> C["Select safety-capable option: ASi Safety, safe fieldbus, or IO-Link Safety"]
    B -- "No" --> D{"Devices mostly binary?"}
    C --> D
    D -- "Yes" --> E{"Dense layout, many nodes along a line?"}
    E -- "Yes" --> F["AS-Interface"]
    E -- "No" --> G["Discrete I/O or IO-Link with digital I/O ports"]
    D -- "No, smart or analog" --> H{"Parameterization and diagnostics needed?"}
    H -- "Yes" --> I["IO-Link (wired)"]
    H -- "No" --> J{"Large data or high speed?"}
    J -- "Yes" --> K["Ethernet-based device-level (PROFINET, EtherNet/IP, SPE)"]
    J -- "No" --> L["CANopen / DeviceNet or conventional analog"]
    I --> M{"Moving or rotating parts?"}
    F --> M
    M -- "Yes" --> N["Consider IO-Link Wireless or contactless coupling"]
    M -- "No" --> O["Wired solution"]
```

### Comparative Matrix

| Aspect | Conventional I/O | AS-Interface | IO-Link | IO-Link Wireless | CANopen / DeviceNet | Ethernet device-level |
| --- | --- | --- | --- | --- | --- | --- |
| Data per node | 1 signal | 4 bits (ASi-5: up to 32 bits) | Bytes plus parameters | Bytes plus parameters | Up to 8 bytes per frame | Bytes to kB |
| Cycle time (typical) | Controller scan | 5 to 10 ms | about 0.4 ms and up | about 5 ms target | Configurable | Sub-ms to ms |
| Wiring effort | High | Low | Low to medium | Very low (no cable) | Medium | Medium |
| Smart diagnostics | Limited | Moderate | High | High | Moderate | High |
| Parameter management | Manual | Limited | Automatic (data storage) | Automatic | Through EDS/SDO | Through device tools |
| Safety integration | Hard-wired | ASi Safety at Work | IO-Link Safety (separate) | Requires certified concept | CANopen Safety, CIP Safety | PROFIsafe, CIP Safety, FSoE |
| Cost per node | Low device, high wiring | Low | Low to medium | Medium to high | Medium | Higher (switch ports, stacks) |
| Retrofit friendliness | High | High | Medium (master ports needed) | High (W-Bridge) | Medium | Medium |

### Cost Model

Total installed cost of a device-level solution can be estimated as:

$$C_{\text{total}} = C_{\text{devices}} + C_{\text{masters/gateways}} + C_{\text{cabling}} + C_{\text{engineering}} + C_{\text{commissioning}} + C_{\text{lifecycle}}$$

- $C_{\text{cabling}}$ grows with the number of home-run connections in conventional I/O, and is small for AS-i.
- $C_{\text{masters/gateways}}$ for IO-Link scales with the number of masters required ($N_{\text{masters}} = \lceil N_{\text{devices}} / N_{\text{ports}} \rceil$).
- $C_{\text{lifecycle}}$ includes spare parts, downtime during device replacement, and the effort of maintaining documentation.

**Example: Scoring model**

A weighted decision matrix converts qualitative judgments into a comparable score:

$$S_j = \sum_{i} w_i \cdot r_{ij}$$

where $w_i$ is the weight of criterion $i$ (with $\sum w_i = 1$), and $r_{ij}$ is the rating (for example 1 to 5) of option $j$ on criterion $i$.

```plaintext
Criterion            Weight   AS-i   IO-Link   CANopen   Ethernet
Wiring/installation   0.20     5       4         3         3
Data/diagnostics      0.25     2       5         3         5
Cycle time            0.15     3       4         3         5
Safety integration    0.15     5       3         3         4
Cost per node         0.15     5       4         3         2
Ecosystem/skills      0.10     4       4         3         4

Scores:
  AS-i     = 0.20*5 + 0.25*2 + 0.15*3 + 0.15*5 + 0.15*5 + 0.10*4 = 3.85
  IO-Link  = 0.20*4 + 0.25*5 + 0.15*4 + 0.15*3 + 0.15*4 + 0.10*4 = 4.10
  CANopen  = 0.20*3 + 0.25*3 + 0.15*3 + 0.15*3 + 0.15*3 + 0.10*3 = 3.00
  Ethernet = 0.20*3 + 0.25*5 + 0.15*5 + 0.15*4 + 0.15*2 + 0.10*4 = 3.95
```

The ratings above are illustrative, not measured benchmarks; real projects must assign ratings and weights from their own requirements.

### Typical Application Mappings

| Application | Recommended approach | Rationale |
| --- | --- | --- |
| Conveyor with many proximity sensors and valves | AS-Interface | Dense binary I/O, tap-anywhere cabling, low cost per node |
| Packaging machine with smart sensors and frequent format changes | IO-Link | Recipe-based parameter download, diagnostics, automatic device replacement |
| Robot end-of-arm tooling with tool changer | IO-Link Wireless, or IO-Link through a contactless coupler | Avoids connector wear and rotating cable issues |
| Safety perimeter with emergency stops and door switches | AS-i Safety at Work or safe fieldbus | Shared cable with standard devices, certified safety chain |
| Drive systems and complex motion devices | PROFINET, EtherNet/IP, or CANopen | High data volume and real-time requirements |
| Process plant field instruments | 4–20 mA/HART, PROFIBUS PA, or SPE-based solutions | Hazardous area support and long distances [Inference: choice depends on plant standards] |
| Retrofit of older machine with limited cable space | AS-i, or IO-Link Wireless with W-Bridge | Minimal rewiring |

### Combining Networks

Most modern machines use a hierarchy in which several device-level networks feed one controller network:

```mermaid
flowchart TD
    PLC["PLC / Controller"] --> ETH["Industrial Ethernet (PROFINET / EtherNet/IP)"]
    ETH --> IOLM["IO-Link Master"]
    ETH --> ASGW["AS-i Gateway / Master"]
    ETH --> DRV["Drives (Ethernet-based)"]
    ETH --> WM["IO-Link Wireless Master"]
    IOLM --> SS["Smart sensors / actuators"]
    ASGW --> BIN["Binary sensors / valves / safety devices"]
    WM --> MOV["Moving tool / rotary table devices"]
```

**Integration considerations**

- Keep process image mappings documented per gateway or master (byte offsets, bit meanings).
- Use consistent naming and address conventions across networks.
- Verify that gateways and masters are supported by the PLC vendor's engineering tool (GSDML, EDS, or add-on profiles).
- Plan network load and cycle time at the backbone, since every device-level master contributes cyclic data.

### Selection Workflow

1. **Collect requirements**: list signals, signal types, counts, positions, environmental conditions, safety functions, cycle times, and diagnostic needs.
2. **Classify devices**: binary simple, smart/analog, complex/high-data, safety, moving.
3. **Screen technologies**: eliminate options that violate hard constraints (distance, safety, hazardous areas, data volume).
4. **Score remaining options** with a weighted matrix and estimate total installed cost.
5. **Check ecosystem**: device availability from preferred vendors, PLC support, engineering tools, staff skills, and spare parts strategy.
6. **Prototype or pilot** critical parts, especially wireless links and timing-sensitive applications.
7. **Document decisions** (architecture diagrams, address plans, parameter management strategy) for maintenance.
8. **Plan validation**: measure actual cycle times, check diagnostic visibility, and run failure tests (device replacement, cable break, power loss).

### Example

**Example: Selecting networks for a filling and packaging line**

Requirements:

```plaintext
- 120 binary sensors (proximity, presence) along conveyors
- 40 solenoid valves in valve islands
- 25 smart sensors (level, pressure, distance) needing parameter changes per product
- 6 emergency stops and 8 guard doors
- 1 rotary capping head with 4 sensors
- Required update time: less than 20 ms for binary, less than 10 ms for critical sensors
- PLC backbone: PROFINET
```

Proposed architecture:

```plaintext
Binary sensors + valves:       AS-i (4 masters/gateways, about 40 devices per master incl. A/B addressing)
Smart sensors (25):            IO-Link (4 masters with 8 ports each = 32 ports)
Safety (E-Stops, doors):       AS-i Safety at Work on the same cables (safety monitors per zone)
Rotary capping head sensors:   IO-Link Wireless (1 W-Master, 4 W-Devices)
Backbone:                      PROFINET to all masters and gateways
```

**Output**

```plaintext
Verification summary (illustrative)
  AS-i cycle time (extended addressing):  about 10 ms   -> meets binary requirement (< 20 ms)
  IO-Link cycle time (configured):        about 2 ms     -> meets critical sensor requirement (< 10 ms)
  IO-Link Wireless cycle time:            about 5 ms     -> meets requirement; validate in site survey
  Number of masters/gateways on PROFINET: 9              -> within controller connection limits [verify]
```

The example's device counts, cycle times, and port counts are illustrative and must be validated with actual product data.

### Design Guidelines

- Prefer a small number of network types to reduce spare parts, training, and troubleshooting complexity.
- Choose IO-Link for new smart-sensor applications, since the master port cost is small relative to the gained diagnostics and parameter management.
- Choose AS-i where binary devices are numerous and spread along a machine, and where safety devices benefit from sharing the cable.
- Reserve spare capacity (for example, 20% free ports or addresses) for future expansion.
- Avoid wireless for safety functions unless a certified safety concept exists.
- Evaluate vendor lock-in risk: check that device descriptions (IODD, GSDML, EDS) and standards-based interfaces are available.
- Include cybersecurity in the decision: device-level networks usually lack built-in authentication or encryption, so segmentation and physical access control matter [Inference: applies to most classic device-level protocols].
- Re-evaluate periodically, because technologies such as ASi-5, IO-Link Safety, IO-Link Wireless, and SPE continue to evolve.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Selecting by device price only | Higher wiring and lifecycle cost | Use total installed cost analysis |
| Ignoring power budget | Voltage drop and unstable operation | Calculate supply current, use auxiliary power where needed |
| Underestimating cycle time impact of extended addressing | Missed timing requirements | Verify the cycle time for the final node count |
| Mixing too many technologies | Complex maintenance | Standardize on a limited set |
| No parameter backup strategy | Long downtime on device replacement | Use data storage features (IO-Link) and documented configurations |
| Wireless without site survey | Unreliable links | Perform RF survey and monitor link quality |
| Treating diagnostic data as safety data | Safety function compromised | Keep safety functions in certified safety paths |

### Limitations and Caveats

- Specification limits (node counts, cable lengths, cycle times) vary with protocol version, profile, and vendor implementation; always confirm with current standards and datasheets.
- Technology landscapes change: ASi-5, IO-Link Safety, IO-Link Wireless, and SPE are newer or evolving, and product availability differs by region and vendor [Unverified: confirm current market availability].
- Scores and cost models are decision aids and depend on assumptions; they do not replace pilot testing.
- Regional standards, plant policies, and legacy installed base can override purely technical optimization.

**Key Points (Summary)**

- Select device-level networks by mapping requirements (signal type, data, timing, safety, environment, cost) to protocol strengths.
- AS-i suits dense binary I/O and shared safety cabling; IO-Link suits smart devices with parameters and diagnostics; IO-Link Wireless suits moving parts; CAN-based and Ethernet-based options suit larger data and complex devices.
- Combine networks under a common Industrial Ethernet backbone and keep the number of technologies manageable.
- Use weighted scoring, total installed cost, and pilot validation to support decisions.

**Conclusion**

Sensor and actuator network selection is a structured trade-off between wiring effort, data richness, determinism, safety, and ecosystem support. A requirements-first workflow, combined with a small, well-documented set of complementary technologies (for example IO-Link, AS-i, and a PROFINET or EtherNet/IP backbone), generally delivers the best balance of cost, flexibility, and maintainability.

**Related Topics**

- AS-Interface architecture, addressing, and Safety at Work
- IO-Link and IO-Link Wireless
- IO-Link Safety and safety communication profiles
- CANopen and DeviceNet device profiles
- Single Pair Ethernet (10BASE-T1L, 10BASE-T1S) in automation
- PROFINET and EtherNet/IP device integration
- Total cost of ownership analysis for automation architectures
- Industrial network cybersecurity and segmentation (IEC 62443)