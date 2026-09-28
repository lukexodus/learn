## Single Pair Ethernet and IEEE 802.3cg (10BASE-T1L)

### Overview

Single Pair Ethernet (SPE) refers to a family of Ethernet physical layer standards that transmit and receive Ethernet signals over a single twisted wire pair, rather than the multiple pairs (typically four) used by conventional Ethernet cabling (e.g., Cat5e/Cat6 for 100BASE-TX/1000BASE-T). IEEE 802.3cg, ratified in 2019, is the specific standard that defines two 10 Mbit/s single-pair PHY variants aimed at industrial and building automation use cases: **10BASE-T1L** (Long Reach) and **10BASE-T1S** (Short Reach). This entry focuses primarily on 10BASE-T1L, the variant most relevant to field-level industrial sensor/actuator connectivity, while covering the broader SPE context needed to understand its purpose.

### Key Points

- **Single twisted pair**: Reduces cable size, weight, and cost compared to multi-pair Ethernet cabling, enabling thinner, more flexible cabling suited to space-constrained field wiring.
- **10BASE-T1L (Long Reach)**: Targets distances up to 1000 meters over a single pair, explicitly designed for industrial field-level connectivity replacing traditional 4-20mA and fieldbus cabling runs.
- **10BASE-T1S (Short Reach)**: Targets shorter distances (up to 15 meters point-to-point, or a multidrop bus topology), aimed at in-vehicle networking and short-range sensor/actuator connections within automotive and building automation contexts.
- **Power over Data Line (PoDL)**: SPE standards commonly pair with PoDL (IEEE 802.3bu and related amendments) to deliver both power and data over the same single pair, similar in concept to Power over Ethernet (PoE) but adapted for single-pair cabling.
- **APL (Advanced Physical Layer)**: A process-automation-specific ecosystem initiative built on 10BASE-T1L, combining it with intrinsic safety and two-wire power delivery for hazardous-area process industry deployment.

### Motivation: Why Single Pair Ethernet

Traditional industrial field wiring for sensors and actuators has long relied on point-to-point analog signaling (4-20 mA current loops) or fieldbus protocols (HART, Foundation Fieldbus, PROFIBUS PA) specifically because conventional multi-pair Ethernet cabling was too bulky, too short-range (100 m limit for standard copper Ethernet), and too power-hungry to displace these established field-level wiring practices. SPE addresses these limitations directly:

- **Cable simplicity**: A single twisted pair (two conductors) versus four pairs (eight conductors) significantly reduces cable diameter, weight, and cost — relevant at the scale of plant-wide field wiring where cable runs number in the hundreds or thousands.
- **Extended reach**: 10BASE-T1L's 1000-meter reach substantially exceeds standard Ethernet's 100-meter limit, matching the distances field instrumentation is often installed at, particularly in large process plants.
- **Power delivery**: Combined with PoDL, a single pair can carry both Ethernet communication and operating power to a field device, echoing the two-wire loop-powered convenience long relied upon by 4-20mA and Foundation Fieldbus installations.

```mermaid
flowchart LR
    A["Traditional Field Wiring"] --> B["4-20mA Loop / HART / Fieldbus"]
    A --> C["Limited bandwidth, analog or low-speed digital"]
    D["Single Pair Ethernet (10BASE-T1L)"] --> E["Full Ethernet/IP connectivity"]
    D --> F["Extended reach (1000m) + PoDL power delivery"]
    D --> G["Same two-wire field cabling footprint as legacy loop"]
```

### IEEE 802.3cg Standard Scope

IEEE 802.3cg, approved in 2019, added two new PHY types to the IEEE 802.3 Ethernet standard family, both operating at 10 Mbit/s:

| Variant | Reach | Topology | Primary Target Use Case |
| --- | --- | --- | --- |
| 10BASE-T1L | Up to 1000 m | Point-to-point | Industrial process automation field-level connectivity |
| 10BASE-T1S | Up to 15 m (point-to-point) or multidrop bus | Point-to-point or multidrop | Automotive in-vehicle networks, short-range industrial/building automation |

Both variants use full-duplex signaling over the single pair (as opposed to earlier single-pair automotive Ethernet efforts like 100BASE-T1/1000BASE-T1, which use different, higher-speed signaling schemes for automotive in-vehicle networking) and are designed to be significantly simpler and lower-power than higher-speed multi-pair Ethernet PHYs, appropriate for the typically modest bandwidth needs of individual field sensors/actuators.

### 10BASE-T1L Technical Characteristics

- **Data rate**: 10 Mbit/s, full duplex over a single twisted pair.
- **Reach**: Up to 1000 meters, with two defined operating classes/link segment types trading off maximum reach against power consumption and signal levels (commonly referenced as a shorter/lower-power option and a longer-reach/higher-power option within the standard's defined link segment classes).
- **Signaling**: Uses a physical coding scheme designed for robust, long-reach transmission over a single pair in electrically noisy industrial environments, distinct from the encoding schemes used in shorter-reach, higher-speed Ethernet PHYs.
- **Full Ethernet compatibility**: Despite the modest 10 Mbit/s rate, 10BASE-T1L carries standard Ethernet frames, meaning devices connected via 10BASE-T1L are addressable and routable using standard IP-based protocols and can participate in standard Ethernet switched networks (via appropriate media converters/switches supporting the T1L PHY), rather than requiring protocol translation gateways as legacy fieldbus protocols typically do.

```mermaid
flowchart TD
    A["Field Device (Sensor/Actuator)"] -->|"Single twisted pair, up to 1000m"| B["10BASE-T1L PHY"]
    B --> C["Field Switch / Advanced Physical Layer Power Switch"]
    C -->|"Standard multi-pair Ethernet uplink"| D["Plant Ethernet Network"]
    D --> E["Standard IP-based protocols (OPC UA, HTTP, MQTT, etc.)"]
```

### Power over Data Line (PoDL)

Power over Data Line, standardized primarily under IEEE 802.3bu (and related amendments), defines how DC power can be delivered over the same single pair carrying 10BASE-T1L (or other single-pair Ethernet) data, analogous in purpose to how Power over Ethernet (802.3af/at/bt) delivers power over standard multi-pair Ethernet cabling. PoDL defines multiple power classes specifying available voltage and current combinations, allowing field device power budgets to be matched to appropriate PoDL power delivery classes.

This combination — 10BASE-T1L data plus PoDL power — is what allows a single two-wire cable run to fully replace what previously required either a separate power cable alongside a fieldbus cable, or a loop-powered analog/fieldbus connection with inherently limited bandwidth.

### Advanced Physical Layer (APL)

**Advanced Physical Layer (APL)** is an industry initiative, driven by a consortium of major process automation vendors and standards organizations (including FieldComm Group, ODVA, OPC Foundation, and PROFIBUS & PROFINET International), that builds on 10BASE-T1L specifically for **process automation** field-level connectivity, adding:

- **Two-wire power and data delivery** via PoDL, matching the wiring practice process plants have historically used for 4-20mA/HART/Fieldbus loop-powered devices.
- **Intrinsic safety variants**: APL defines power classes and specifications compatible with intrinsically safe (Ex ia) installation in hazardous (explosive atmosphere) areas, a critical requirement for process industries such as oil & gas, chemical, and pharmaceutical manufacturing where standard electrical equipment cannot be used in classified hazardous zones without specific safety measures.
- **Protocol-agnostic Ethernet transport**: APL is explicitly designed to carry multiple upper-layer industrial protocols (e.g., PROFINET, EtherNet/IP, HART-IP, OPC UA) over the same physical 10BASE-T1L infrastructure, positioning it as a converged physical layer for process automation regardless of which application-layer protocol a given plant standardizes on.

```mermaid
flowchart TD
    A["Advanced Physical Layer (APL)"] --> B["10BASE-T1L Physical Layer"]
    A --> C["Power over Data Line (PoDL)"]
    A --> D["Intrinsic Safety Power Classes (Ex ia compatible)"]
    B --> E["Field Switch"]
    C --> E
    D --> E
    E --> F1["PROFINET Field Device"]
    E --> F2["EtherNet/IP Field Device"]
    E --> F3["HART-IP Field Device"]
    E --> F4["OPC UA Field Device"]
```

[Inference] The specific set of protocols with mature, commercially available APL-compatible field devices continues to expand as the ecosystem matures; the current breadth of available APL-compatible instrumentation should be verified against current FieldComm Group, ODVA, and PI (PROFIBUS & PROFINET International) documentation rather than assumed static.

### Comparison: 10BASE-T1L vs. Traditional Field Wiring Approaches

| Aspect | 4-20mA / HART | Traditional Fieldbus (PROFIBUS PA, Foundation Fieldbus) | 10BASE-T1L / APL |
| --- | --- | --- | --- |
| Data rate | Very low (HART overlay ~1.2 kbit/s) | Low (typically 31.25 kbit/s) | 10 Mbit/s |
| Cabling | Two-wire loop | Two-wire bus | Two-wire (single pair) |
| Reach | Long (loop-powered, km-scale possible) | Up to ~1900m (segment-dependent) | Up to 1000 m |
| Native IP/Ethernet integration | No (requires gateway) | No (requires gateway) | Yes (native Ethernet frames) |
| Intrinsic safety support | Mature, well-established | Mature, well-established | Available via APL power classes |
| Protocol flexibility | Single-purpose (analog + HART overlay) | Protocol-specific | Multi-protocol capable (APL) |

### Typical Applications

- **Process instrumentation**: Pressure, temperature, flow, and level transmitters in process plants, particularly where APL's intrinsic safety and long-reach two-wire power/data delivery directly displace legacy 4-20mA/HART or fieldbus segment wiring.
- **Building automation**: Sensor and actuator connectivity for HVAC, lighting, and access control systems benefiting from simplified, lower-cost single-pair cabling runs.
- **Discrete manufacturing field devices**: Simple sensors and actuators at the field level where full Ethernet connectivity is desired but standard multi-pair cabling would be unnecessarily bulky or costly for the modest bandwidth actually required.
- **Automotive in-vehicle networks** (primarily via 10BASE-T1S and related higher-speed single-pair automotive Ethernet PHYs such as 100BASE-T1/1000BASE-T1): reducing vehicle wiring harness weight and complexity, though this is a somewhat distinct application domain from industrial process automation.

### Example: Simplified 10BASE-T1L Link Budget Considerations

```text
Link Segment Type A (shorter reach, lower power):
  Max distance: ~200-500 m (class-dependent, per standard's defined segment types)
  Insertion loss budget accommodates typical field cabling characteristics

Link Segment Type B (longer reach):
  Max distance: up to 1000 m
  Requires cabling meeting the standard's specified electrical characteristics 
  (e.g., appropriate gauge, shielding per installation environment)

PoDL Power Class (illustrative, class-dependent):
  Available power at end device: ranges across defined PoDL classes, 
  from lower-power sensor-class devices up to higher-power classes 
  suitable for more power-hungry field instruments
```

[Inference] Exact distance and power class figures depend on the specific link segment type and PoDL class selected per the IEEE 802.3cg and associated PoDL standard's defined parameters, and actual achievable performance in a given installation depends on cable quality, electrical noise environment, and conformance of the specific transceiver hardware used; installation-specific link budget calculations should reference the device manufacturer's documentation and the relevant standard's defined segment specifications.

### Conclusion

IEEE 802.3cg's 10BASE-T1L standard enables native Ethernet connectivity over the same simple, long-reach, two-wire field cabling footprint that industrial process automation has relied on for decades with 4-20mA and fieldbus technologies, combining a 1000-meter-capable single-pair PHY with Power over Data Line to deliver both data and power over one cable run. Building on this foundation, the Advanced Physical Layer (APL) initiative adds intrinsic safety compatibility and multi-protocol support, positioning 10BASE-T1L as a converged, future-proof physical layer capable of displacing legacy analog and fieldbus field wiring while providing full IP-based connectivity down to the individual field device level.

**Related Topics**

- Power over Data Line (PoDL) power classes and IEEE 802.3bu
- Advanced Physical Layer (APL) consortium and intrinsic safety power classes
- 10BASE-T1S multidrop bus topology for automotive and short-range automation
- Migration strategies from 4-20mA/HART/Fieldbus to APL-based field networks
- Intrinsically safe equipment design for hazardous area process automation
- Multi-protocol Ethernet transport (PROFINET, EtherNet/IP, HART-IP, OPC UA) over APL infrastructure