## Ethernet-APL Architecture and Power Classes

### Overview

Ethernet-APL (Ethernet Advanced Physical Layer) is a specific, single-pair Ethernet physical layer standard built on 10BASE-T1L as defined in IEEE 802.3cg, purpose-built and standardized specifically for process automation field-level connectivity. It is jointly developed and co-owned by **FieldComm Group, OPC Foundation, ODVA, and PROFIBUS & PROFINET International (PI)**, with FieldComm Group managing the Ethernet-APL specifications and providing related conformance services. Because Ethernet-APL describes only the physical layer of the device, the industrial Ethernet communication layer above it — EtherNet/IP, HART-IP, OPC UA, or PROFINET — must be chosen separately according to the communication protocol the plant standardizes on, making Ethernet-APL a genuinely protocol-agnostic transport for the process industries.

### Key Points

- **Built on IEEE 802.3cg's 10BASE-T1L**: 10 Mbit/s, single-pair, long-reach Ethernet PHY, fully compatible with and part of the standard IEEE 802.3 Ethernet specification.
- **Four co-owning standards organizations**: FieldComm Group, OPC Foundation, ODVA, and PI jointly develop and maintain the Ethernet-APL specification suite.
- **2-WISE intrinsic safety**: Ethernet-APL integrates optional intrinsic safety directly into its port and power definitions via the **2-WISE** (2-Wire Intrinsically Safe Ethernet) technical specification, enabling deployment in classified hazardous areas.
- **Defined power classes**: Ethernet-APL specifies distinct power classes limiting maximum supply voltage and current for intrinsically safe and non-intrinsically-safe power delivery, governed by the **Ethernet-APL Port Profile Specification**.
- **Spur and trunk segment architecture**: The network architecture distinguishes between **spur** cabling (from a field switch to an individual device) and **trunk** cabling (backbone connections between field switches and the control system), each with different permitted power classes.

### Network Architecture: Trunk and Spur

Ethernet-APL networks are architected around a two-tier cabling structure connecting field instruments back to the control system:

```mermaid
flowchart TD
    A["Control System / Standard Industrial Ethernet Switch"] -->|"Trunk cable (Power Class 3 or 4)"| B["APL Field Switch"]
    B -->|"Spur cable (Power Class A or C)"| C["Field Device 1 (svg_diagram)"]
    B -->|"Spur cable"| D["Field Device 2"]
    B -->|"Spur cable"| E["Field Device 3"]
```

- **Field Switch**: Converts standard multi-pair Industrial Ethernet on its upstream (trunk) side to 10BASE-T1L on its downstream (spur) side, and typically requires its own auxiliary power supply (24 VDC, 230 VAC, or other voltage supply) to, in turn, power the field devices connected to its spur ports.
- **Trunk**: The backbone segment connecting the control system (via a standard industrial Ethernet switch) to one or more field switches, typically using higher-power, non-intrinsically-safe (or less restrictively rated) power classes given the trunk's role carrying aggregated power for multiple downstream devices.
- **Spur**: The individual cable run from a field switch to a single field instrument (temperature transmitter, pressure transmitter, flow transmitter, positioner, etc.), typically operating under intrinsically safe power classes given spurs commonly terminate directly in hazardous-area-rated field equipment.

### Ethernet-APL Power Classes

Ethernet-APL's Port Profile Specification defines four principal power classes, distinguishing source ports (supplying power, typically on field switches/trunk) from load ports (consuming power, typically on field devices), along with which segment types (spur or trunk) each class is permitted on:

| Power Class | Max Voltage | Min Output Power | Permitted Segment Class | Permitted Load Port Classes |
| --- | --- | --- | --- | --- |
| Power Class A | 15 VDC | 0.54 W | S-spur | Power Class A |
| Power Class C | 15 VDC | 1.1 W | S-spur | Power Class A and C |
| Power Class 3 | 50 VDC | 57.5 W | T-trunk | Power Class 3 |
| Power Class 4 | 50 VDC | 92 W | T-trunk | Power Class 3 and 4 |

Power Classes A and C are specifically intended for **spur** connections to individual field devices, where intrinsic safety requirements (in Ex ia hazardous-area installations) inherently limit available power to well under a few watts at the device — commonly cited as approximately 0.5 W for Class A and 1.0–1.3 W for Class C once internal electronic current limitation in the field switch and cable resistance losses are accounted for. Power Classes 3 and 4 are intended for **trunk** connections, where significantly more power (tens of watts) is needed to aggregate supply for multiple downstream field switches and their attached devices; Power Class 4 was introduced after Power Class 3 specifically to allow a field switch to supply significantly more field devices at similar or only slightly increased infrastructure cost, since Class 3's original 57.5 W minimum (nominally 46 V × 1.25 A) became a practical limiting factor as deployments scaled.

```mermaid
flowchart LR
    A["Power Class 3 or 4 Trunk (svg_diagram)"] --> B["Field Switch"]
    B --> C["Power Class A Spur"]
    B --> D["Power Class C Spur"]
    C --> E["Ex ia Field Device (~0.5 W)"]
    D --> F["Ex ia Field Device (~1.0-1.3 W)"]
```

[Inference] The specific minimum output power figures cited above reflect commonly published values from Ethernet-APL Engineering Guideline documentation; exact available power at any specific field device also depends on cable length, gauge, and resulting voltage drop, which the Engineering Guideline explicitly requires accounting for when determining maximum supported cable length on powered segments.

### Intrinsic Safety: 2-WISE

**2-WISE (2-Wire Intrinsically Safe Ethernet)** is the IEC technical specification underpinning Ethernet-APL's intrinsic safety capability, defining how two-wire power and data delivery can meet intrinsic safety requirements for use in classified hazardous (explosive atmosphere) areas — critical for process industries such as oil & gas, chemical, and pharmaceutical manufacturing. Under the Ethernet-APL specification, Zone 0 (highly explosive area) equipment has line power strictly limited to approximately 500–540 mW to ensure intrinsic safety is maintained, which is why Power Class A's minimum output power (0.54 W) is specifically calibrated near this Zone 0 intrinsic safety threshold. Devices connected to a given power class switch must fulfill the same electrical requirements as that class regardless of intrinsic safety certification, though point and end devices in an Ex-ia system must additionally be certified as intrinsically safe — intrinsic safety is an additional certification layer on top of, not a replacement for, the underlying power class specification.

### Port Profile and Conformance Specifications

Ethernet-APL's interoperability is governed by a defined suite of specifications maintained by FieldComm Group:

| Specification | Purpose |
| --- | --- |
| Ethernet-APL/Ethernet-SPE Port Profile Specification (FCG TS10186) | Defines the ports as fundamental connection points, providing industrial automation extensions to realize a standardized, interoperable IEEE 802.3cg network |
| Ethernet-APL Power Test Specification (FCG TT10189) | Defines tests ensuring consistent implementation of at least one defined Port Profile, including noise, power, and other electrical characteristics |
| Ethernet-APL Power CTS Method of Implementation (FCG AG10334) | Implementation guidance for the Power Conformance Test Specification |
| Ethernet-APL Data Tests Method of Implementation (FCG AG10335) | Implementation guidance for data-layer conformance testing |

Completion of a device's Power testing conformance depends on successful intrinsic safety certification and EMC testing, reflecting that power class conformance and hazardous-area safety certification are evaluated as interdependent, not entirely separate, qualification processes.

### Relationship to Broader PoDL Power Classes

It is worth distinguishing Ethernet-APL's four process-automation-specific power classes (A, C, 3, 4) from the broader, more general Power over Data Line (PoDL) power class framework defined for single-pair Ethernet generally under IEEE 802.3, which specifies additional classes (commonly referenced as Classes 10–15) spanning a wider range of voltages and power levels for single-pair Ethernet applications beyond process automation specifically:

| PoDL Class Range | System Voltage | Approx. Max PD Power | Typical Application |
| --- | --- | --- | --- |
| Classes 10–12 | 24 VDC | ~1.2 W, 3.4 W, 8.4 W respectively | Low-power sensors (temperature, humidity) |
| Classes 13–15 | 50–58 VDC | Higher power tiers | Cameras, industrial actuators requiring more power |

Ethernet-APL's own power classes (A, C, 3, 4) are specifically profiled and constrained subsets appropriate to process automation's intrinsic safety and trunk/spur architecture needs, rather than the full general-purpose PoDL class range; a given Ethernet-APL product typically supports one or a small number of the process-automation-relevant classes rather than the complete broader PoDL class set, since for economic reasons it does not make sense for a given power sourcing or powered device to support all defined classes.

### Cable and Wiring Considerations

- **Voltage drop over distance**: For powered APL segments, the voltage drop over the cable must be factored into determining the maximum supported cable length, since resistive losses reduce power actually available at the field device as spur/trunk length increases.
- **Connector types**: APL devices use various connector types (screw/clamp terminals, M12, M8), with the specific device typically defining which connector type applies; network planners must account for connection hardware accordingly during design.
- **Network topology options**: Beyond simple point-to-point spur connections, Ethernet-APL/SPE architectures can support bus-powered line structures and, where power requirements are greater or voltage drop too high, distributed power supply arrangements with additional resupply points along a segment.

### Example: Simplified APL Network Power Planning

```text
Trunk Segment:
  Field Switch supplied via Power Class 4 trunk
  Available power at field switch (after cable losses): ~57.6 W 
  (illustrative, derived from nominal 28.8 V x 2 A at the switch end 
  after trunk cable resistance is accounted for)

Spur Segments (from Field Switch):
  Device 1: Power Class A spur -> Ex ia pressure transmitter, ~0.5 W consumption
  Device 2: Power Class C spur -> Ex ia flow transmitter, ~1.0-1.3 W consumption
  Device 3: Power Class C spur -> non-Ex-rated positioner, higher power draw 
            permitted per Class C's load port allowances

Design check: Sum of spur device power demands + cable losses must remain 
  within the field switch's available power budget from its trunk supply
```

[Inference] This example illustrates the general power budgeting exercise required in Ethernet-APL network design rather than prescribing specific universal values; actual power planning for a real installation must use the specific device manufacturers' published port profile sheets and entity parameters, cross-checked against the Ethernet-APL Engineering Guideline's cable loss and segment length methodology.

### Conclusion

Ethernet-APL extends 10BASE-T1L's long-reach, single-pair Ethernet capability into a fully profiled, process-automation-specific physical layer standard, adding a defined trunk/spur network architecture, four power classes (A, C, 3, 4) calibrated to intrinsic safety and infrastructure power delivery needs, and 2-WISE-based intrinsic safety support for hazardous-area deployment. Jointly maintained by FieldComm Group, OPC Foundation, ODVA, and PI, and explicitly designed to carry multiple upper-layer industrial protocols over the same physical infrastructure, Ethernet-APL positions itself as the converged physical layer capable of bringing native Ethernet connectivity down to individual process field instruments while preserving the two-wire, loop-powered installation practices the process industries have relied on for decades.

**Related Topics**

- IEEE 802.3cg and 10BASE-T1L physical layer fundamentals
- 2-WISE intrinsic safety technical specification details
- Ethernet-APL Port Profile Specification and conformance testing
- Trunk and spur network design and voltage drop calculations
- Multi-protocol transport (PROFINET, EtherNet/IP, HART-IP, OPC UA) over Ethernet-APL
- Hazardous area classification (Zone 0/1/2) and Ex ia equipment certification