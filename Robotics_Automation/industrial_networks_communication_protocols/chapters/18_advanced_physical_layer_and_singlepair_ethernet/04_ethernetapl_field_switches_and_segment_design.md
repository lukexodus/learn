## Ethernet-APL Field Switches and Segment Design

### Overview

Ethernet-APL field switches are the network infrastructure devices that bridge standard, multi-pair Industrial Ethernet on their upstream (trunk) side to single-pair 10BASE-T1L on their downstream (spur) side, converting Industrial Ethernet to Ethernet-APL while typically also sourcing the power delivered to attached field devices. Segment design — the process of planning trunk and spur cable runs, selecting appropriate power classes, and validating cable length against voltage drop and signal integrity constraints — is the core engineering task involved in deploying an Ethernet-APL network correctly. This entry covers field switch architecture, the trunk/spur segment model, and the practical design considerations (cable parameters, power budgeting, topology options) needed to plan a working installation.

### Key Points

- **Field switches convert and typically power**: An Ethernet-APL field switch converts industrial Ethernet to Ethernet-APL and, in most deployments, needs its own auxiliary power supply to power the subordinate APL devices connected to its spur ports; some field switch variants do not power downstream devices and instead only convert protocol/physical layer.
- **Segment types and permitted power classes are linked**: The Ethernet-APL specification defines segment classes (commonly referenced as S-spur and T-trunk) that constrain which power classes are permitted on that segment type.
- **Voltage drop governs maximum cable length on powered segments**: For powered APL segments, the voltage drop over the cable must be taken into account to determine the maximum supported cable length, in addition to the electrical/signal integrity limits.
- **Multiple topology options exist**: Point-to-point, bus-powered line structures, and bus-powered with additional resupply points are all valid network topology patterns depending on power and distance requirements.
- **Port profile documentation drives design**: Vendors must provide port profile sheets, entity parameters, and zone certificates as part of a bid package, since these documents contain the specific electrical values a segment design calculation depends on.

### Field Switch Architecture and Role

```mermaid
flowchart TD
    A["Control System"] --> B["Standard Industrial Ethernet Switch"]
    B -->|"Trunk cable, Power Class 3 or 4"| C["Ethernet-APL Field Switch (svg_diagram)"]
    D["Auxiliary Power Supply (24VDC / 230VAC)"] --> C
    C -->|"Spur cable, Power Class A or C"| E["Field Device 1"]
    C -->|"Spur cable"| F["Field Device 2"]
    C -->|"Spur cable"| G["Field Device 3"]
```

A field switch performs two conceptually distinct functions that may or may not both be present in a given product:

1. **Physical/protocol conversion**: Translating between standard multi-pair Ethernet (100BASE-TX/1000BASE-T, typically) on the trunk side and 10BASE-T1L on the spur side, allowing standard Ethernet frames to pass through transparently — Ethernet-APL describes only the physical layer, so the industrial communication protocol above it (PROFINET, EtherNet/IP, HART-IP, OPC UA) passes through the field switch unmodified.
2. **Power sourcing**: Supplying Power over Data Line to attached spur-side field devices, drawing from the switch's own auxiliary power input (commonly 24 VDC or 230 VAC) or, in some architectures, from power delivered via its own trunk connection.

Because these two functions are separable, some field switch products are explicitly non-powering — converting Industrial Ethernet to Ethernet-APL but not powering the subordinate APL devices, which then require their own separate power source — while others integrate both functions into a single device that both converts and powers.

### Segment Classes: S-Spur and T-Trunk

Ethernet-APL's power class framework ties specific power classes to specific segment types, reflecting the different electrical and safety characteristics of trunk versus spur cabling:

| Segment Class | Typical Role | Permitted Power Classes |
| --- | --- | --- |
| S-spur | Field switch to individual field device | Power Class A, Power Class C |
| T-trunk | Control system / backbone switch to field switch | Power Class 3, Power Class 4 |

This segmentation reflects the underlying design intent: spur segments commonly terminate in individual, often hazardous-area-rated field instruments, so they use the lower-power, intrinsically-safe-compatible power classes; trunk segments aggregate power for multiple downstream field switches and their devices, requiring substantially more available power and typically running through less hazardous or non-hazardous portions of the plant before reaching a field switch.

```mermaid
flowchart LR
    A["T-trunk Segment"] -->|"Power Class 3 or 4"| B["Field Switch"]
    B -->|"S-spur Segment, Power Class A or C"| C["Field Device"]
```

### Voltage Drop and Maximum Cable Length

For any **powered** APL segment (one where the field switch or trunk source is delivering DC power to the far end alongside data), the achievable maximum cable length is not determined by signal integrity/reach limits alone — the resistive voltage drop across the cable, which increases with both cable length and current draw, must also be accounted for to ensure the far-end device still receives sufficient voltage to operate within its rated power class.

```mermaid
flowchart TD
    A["Determine Field Device Power Requirement"] --> B["Select Power Class (A/C for spur, 3/4 for trunk)"]
    B --> C["Calculate Cable Resistance per Unit Length (gauge-dependent)"]
    C --> D["Calculate Voltage Drop at Required Current over Candidate Length"]
    D --> E{"Voltage at Far End >= Device Minimum Operating Voltage?"}
    E -->|Yes| F["Cable Length Acceptable"]
    E -->|No| G["Reduce Length, Increase Gauge, or Add Resupply Point"]
```

This voltage-drop-driven length constraint means that, unlike purely signal-reach-limited scenarios, a powered APL segment's practical maximum length can be shorter than 10BASE-T1L's nominal 1000-meter signal reach if the attached device's power draw and the cable's resistance would otherwise drop the delivered voltage below the device's minimum operating threshold. Conversely, a segment carrying only data with power supplied separately (a "non-powered" or externally-powered configuration) may be able to approach the full signal-reach distance, since voltage drop is not a limiting factor in that configuration.

### Network Topology Options

Ethernet-APL and single-pair Ethernet power delivery generally support several topology patterns, selected based on the specific power and distance requirements of a given segment:

**1. Point-to-Point**

The simplest topology: one field switch port connects directly to one field device via a single spur cable. This is the most straightforward to design and is common where field devices are spatially dispersed enough that a shared bus does not offer meaningful cabling savings.

**2. Bus-Powered (Line Structure)**

Multiple field devices connect along a shared bus segment, with power distributed along the line from a single source point. This can reduce cabling relative to fully point-to-point spurs where several devices are physically close together along a common route.

**3. Bus-Powered with Additional Resupply Points**

Where power requirements of the connected devices are greater, or voltage drop along a bus-powered line would otherwise be too high, the network can be divided and equipped with distributed (multiple) power supply/resupply points along its length, effectively segmenting a longer bus into shorter power-budget-compliant sections while maintaining a continuous data path.

```mermaid
flowchart TD
    A["Topology Selection"] --> B{"Devices spatially dispersed?"}
    B -->|Yes| C["Point-to-Point Spurs"]
    B -->|No, clustered along a route| D{"Single power source sufficient for full bus length?"}
    D -->|Yes| E["Bus-Powered Line Structure"]
    D -->|No, voltage drop too high| F["Bus-Powered with Additional Resupply Points"]
```

### Connector and Wiring Considerations

APL devices use various connector types — screw or clamp terminals, M12, or M8 — and the specific field device typically defines which connector type is required, meaning the person planning an APL network must select connection hardware accordingly rather than assuming a universal connector standard across all vendors' equipment. Some hybrid connector approaches (e.g., M8 Hybrid per IEC 63171-6) allow both data and a separate power pair to be combined in the same physical connector and cable where a project's power architecture calls for delivering power via a separate pair alongside the single-pair Ethernet data connection, rather than relying solely on Power over Data Line.

### Design Documentation Requirements

Effective segment design depends on obtaining and cross-referencing specific vendor documentation for every device in the segment:

- **Port profile sheets**: Document a given port's electrical characteristics (voltage, current, power class) per the Ethernet-APL Port Profile Specification.
- **Entity parameters**: For intrinsically safe segments, the specific voltage, current, power, and capacitance/inductance limits that must be matched between field switch (source) and field device (load) ports to maintain a valid intrinsically safe system per 2-WISE/IEC TS 60079-47.
- **Zone certificates**: Documentation confirming the specific hazardous area zone (e.g., Zone 0, Zone 1, Zone 2) for which a given device or field switch port is certified.

Best practice, per process automation engineering guidance, is to always require vendors to provide the port profile sheet, entity parameters, and zone certificate as part of the bid package, ensuring the design engineer has the necessary data to validate a proposed segment before installation rather than discovering a mismatch during commissioning.

### Network Load and Scale Estimation

Segment and network design also involves estimating aggregate network load as the number of connected field devices grows, since Ethernet-APL's 10 Mbit/s shared-segment bandwidth (particularly on bus-powered/multidrop-style deployments) must remain adequate for the cyclic and acyclic traffic generated by all devices on that segment as scale increases — engineering guideline documentation provides network load estimation guidance for deployments ranging from smaller installations (tens of devices) up to larger-scale deployments (on the order of 250 devices) on 10 Mbit/s Ethernet-APL infrastructure. [Inference] The specific practical device-count ceiling for a given segment depends on the actual traffic pattern (cyclic update rate, payload size per device, coexisting acyclic/diagnostic traffic) generated by the specific upper-layer protocol in use, and should be validated against that protocol's and the field switch vendor's network load guidance rather than treated as a fixed universal limit.

### Example: Simplified Segment Design Worksheet

```text
Trunk Segment:
  Source: Field Switch input, Power Class 3 (50V max, 57.5W min output)
  Cable: Trunk-rated cable, gauge per vendor cable specification
  Length: Determined by trunk cable's voltage drop at the aggregate 
          current draw of all downstream spur loads

Spur Segment (per field device):
  Source: Field Switch spur port, Power Class A (15V max, 0.54W min output)
  Device requirement: ~0.5 W (Ex ia certified pressure transmitter)
  Cable: Spur-rated cable, AWG per vendor specification
  Length check: Voltage at device end = Source voltage - (Current x Cable 
                Resistance x Length); must remain >= device minimum 
                operating voltage
  Zone certificate check: Field switch port and field device both 
                          certified for the installation's hazardous 
                          area zone
```

[Inference] This worksheet illustrates the general categories of calculation and verification involved in segment design rather than providing a complete, ready-to-use design methodology; actual segment design must use the specific manufacturer's published port profile sheets, entity parameters, and cable specifications, and should follow the full calculation procedures detailed in the Ethernet-APL Engineering Guideline.

### Conclusion

Ethernet-APL field switches serve as the critical conversion point between standard multi-pair Industrial Ethernet and single-pair 10BASE-T1L, typically also sourcing Power over Data Line to downstream field devices across trunk (T-trunk, Power Class 3/4) and spur (S-spur, Power Class A/C) segments. Effective segment design requires accounting for voltage drop across powered cable runs to determine practical maximum lengths, selecting an appropriate topology (point-to-point, bus-powered, or bus-powered with resupply points) based on device spacing and power budget, matching connector hardware to device requirements, and thoroughly cross-referencing vendor-supplied port profile sheets, entity parameters, and zone certificates — particularly critical for intrinsically safe installations where mismatched parameters could compromise the validity of the installed system's hazardous-area safety certification.

**Related Topics**

- Ethernet-APL power classes and trunk/spur power class permissions
- 2-WISE intrinsic safety entity parameter matching methodology
- Ethernet-APL Port Profile Specification and FieldComm Group documentation
- Cable gauge and resistance calculations for powered single-pair segments
- Multi-protocol traffic estimation for 10 Mbit/s Ethernet-APL networks
- Hazardous area zone certification and equipment marking requirements