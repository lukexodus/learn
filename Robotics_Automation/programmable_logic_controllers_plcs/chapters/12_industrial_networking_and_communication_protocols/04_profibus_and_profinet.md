## PROFIBUS and PROFINET


### Overview

PROFIBUS and PROFINET are industrial communication standards developed under the PROFIBUS & PROFINET International (PI) organization, predominantly associated with Siemens-centric automation architectures but supported broadly across many vendors. PROFIBUS represents the earlier fieldbus-generation serial standard, while PROFINET is its Ethernet-based successor, with both remaining in active industrial use today, often coexisting within the same facility.

### PROFIBUS: Fieldbus Generation

**Physical layer variants:**

- **PROFIBUS DP (Decentralized Peripherals):** The dominant variant for factory automation, using RS-485 differential serial signaling for cyclic master/slave data exchange between a PLC and distributed I/O, drives, and sensors/actuators.
- **PROFIBUS PA (Process Automation):** Designed for process industry applications, using a different physical layer (based on IEC 61158-2, supporting intrinsically safe wiring) suited to hazardous area instrumentation, and typically bridged to a PROFIBUS DP or PROFINET backbone via a segment coupler or link device.

```mermaid
flowchart TD
    A[PROFIBUS DP - RS-485, Factory Automation] --> B[PLC Master]
    C[PROFIBUS PA - IEC 61158-2, Process/Hazardous Areas] --> D[Segment Coupler/Link]
    D --> A
    B --> E[Distributed I/O, Drives, Sensors]
```

**Master/slave architecture:** PROFIBUS DP operates on a token-passing/master-slave hybrid model — one or more active masters (Class 1 masters, typically the controlling PLC) cyclically poll slave devices, while Class 2 masters (engineering/diagnostic tools) can access the bus for configuration and diagnostic purposes without participating in the cyclic control exchange.

**GSD files:** PROFIBUS devices are described via **GSD (General Station Description)** files, analogous in purpose to EtherNet/IP's EDS files — a standardized text file provided by the device manufacturer describing the device's capabilities, configurable parameters, and I/O data structure, imported into PLC engineering software during configuration.

**Addressing and bus parameters:** Each PROFIBUS DP slave is assigned a unique station address (typically 0–125, with some addresses reserved), and network-wide bus parameters (baud rate, slot time, watchdog time) must be consistently configured across the segment — modern engineering tools typically calculate appropriate bus parameters automatically based on the configured device mix and desired baud rate.

**Cable length and baud rate relationship:** As with other RS-485-based standards, achievable segment length decreases as configured baud rate increases (e.g., roughly 1200m at 93.75 kbit/s vs. approximately 100m at 12 Mbit/s, per typical PROFIBUS DP specifications), with repeaters used to extend segments beyond a single length/device-count limit.

### PROFINET: Industrial Ethernet Generation

**Physical layer:** PROFINET runs over standard Ethernet infrastructure, using conventional twisted-pair or fiber cabling and standard or industrial-rated switches, positioning it — similarly to EtherNet/IP — as part of the broader industrial Ethernet category that has largely superseded traditional fieldbus for new installations requiring high performance or large data volumes.

**Device roles:** PROFINET defines standard device roles within its architecture:

- **IO-Controller:** The controlling device (typically the PLC) that exchanges cyclic process data with IO-Devices.
- **IO-Device:** A field device (remote I/O, drive, sensor/actuator interface) that exchanges cyclic data with its assigned IO-Controller.
- **IO-Supervisor:** An engineering/diagnostic tool (e.g., a laptop running configuration software) with temporary access to the network for commissioning or troubleshooting.

```mermaid
flowchart LR
    A[IO-Controller - PLC] -->|Cyclic Process Data| B[IO-Device 1 - Remote I/O]
    A -->|Cyclic Process Data| C[IO-Device 2 - VFD]
    D[IO-Supervisor - Engineering Laptop] -.->|Temporary Diagnostic/Config Access| A
```

### PROFINET Communication Classes

PROFINET supports multiple communication performance classes depending on application timing requirements, distinguishing it from a single fixed-performance protocol:

| Class | Typical Update Cycle | Application |
| --- | --- | --- |
| RT (Real-Time) | ~1-10 ms typical range | Standard factory automation I/O and drive control |
| IRT (Isochronous Real-Time) | Sub-millisecond, tightly synchronized | High-performance motion control requiring precise multi-axis synchronization |
| TCP/IP-based (non-real-time) | Standard Ethernet timing | Configuration, diagnostics, non-time-critical data (comparable to explicit messaging in other protocols) |

**IRT's synchronization mechanism:** Achieving isochronous real-time performance typically requires hardware-supported time-slot scheduling within compatible switches/devices, reserving guaranteed bandwidth windows for time-critical IRT traffic separate from standard RT and TCP/IP traffic sharing the same physical network — a capability requiring PROFINET IRT-certified network infrastructure rather than arbitrary standard Ethernet switches.

### GSDML Files

PROFINET devices are described using **GSDML (GSD Markup Language)** files — an XML-based evolution of the original PROFIBUS GSD file format, serving the same fundamental purpose of describing device capabilities and I/O data structure for import into PLC engineering software.

### Network Topology and Media Redundancy

PROFINET commonly supports linear, star, tree, and ring topologies, with ring topology combined with the **Media Redundancy Protocol (MRP)** providing network resiliency: if a break occurs in the ring, a designated Media Redundancy Manager (MRM) device detects the fault and reconfigures the active data path, similarly in concept to EtherNet/IP's Device Level Ring.

```mermaid
flowchart LR
    A[PLC / MRM] --- B[IO-Device 1]
    B --- C[IO-Device 2]
    C --- D[IO-Device 3]
    D --- A
```

### Device Naming and IP Configuration

A distinctive PROFINET commissioning characteristic is its use of a **device name** (rather than solely IP address) as the primary means of identifying and configuring a device on the network — the IO-Controller assigns IP address configuration to each IO-Device based on its configured device name during startup, using the **Discovery and Configuration Protocol (DCP)**, which simplifies device replacement since a replacement device can be assigned the correct name and will then automatically receive the correct IP configuration from the controller without manual re-addressing.

```mermaid
flowchart TD
    A[New/Replacement IO-Device Powers On] --> B[Device Name Assigned via DCP - by engineering tool or PLC]
    B --> C[IO-Controller Recognizes Configured Device Name]
    C --> D[IO-Controller Assigns IP Address via DCP]
    D --> E[Cyclic Process Data Exchange Begins]
```

### PROFIBUS to PROFINET Migration Considerations

Because both standards remain widely deployed, and many facilities operate a mix of legacy PROFIBUS DP field devices alongside a modern PROFINET backbone, **proxy/gateway devices** (sometimes called PROFIBUS-PROFINET links or IE/PB Links) are commonly used to bridge a PROFIBUS DP segment onto a PROFINET network, presenting the PROFIBUS slaves as if they were PROFINET IO-Devices from the controlling PLC's perspective.

```mermaid
flowchart LR
    A[PROFINET IO-Controller - PLC] --> B[PROFINET Network]
    B --> C[PROFIBUS-PROFINET Proxy/Link]
    C -->|PROFIBUS DP| D[Legacy PROFIBUS Slave Devices]
```

### PROFIBUS vs. PROFINET Comparison

| Aspect | PROFIBUS DP | PROFINET |
| --- | --- | --- |
| Physical layer | RS-485 serial | Standard Ethernet |
| Device description file | GSD | GSDML |
| Max devices per segment | Typically up to 126 (address-limited), fewer per physical segment without repeaters | Limited primarily by network design, not protocol addressing |
| Real-time performance | Fixed cyclic polling, deterministic within its bus cycle | Configurable RT/IRT classes, IRT suited to demanding motion applications |
| Device identification | Station address | Device name (with automatic IP assignment via DCP) |
| Topology | Primarily linear/bus (trunk with drop cables or daisy-chain) | Linear, star, tree, ring (with MRP redundancy) |
| Typical new-installation status | Largely legacy for new designs, still widely serviced/extended in existing plants | Standard choice for new Siemens-centric automation architecture |

### Common Integration and Troubleshooting Considerations

- **GSD/GSDML version mismatches:** Using an outdated device description file relative to actual device firmware can result in missing parameters or incorrect I/O data interpretation, paralleling the equivalent EDS file issue in EtherNet/IP systems.
- **PROFIBUS bus parameter miscalculation:** Manually-entered or incorrectly auto-calculated slot time/watchdog parameters can cause intermittent communication timeouts, particularly as devices are added to an existing segment.
- **PROFINET device name conflicts:** Duplicate or incorrectly assigned device names can prevent an IO-Controller from correctly identifying and configuring an IO-Device during startup.
- **Mixing RT and IRT devices without IRT-capable infrastructure:** Attempting to achieve isochronous real-time performance using standard (non-IRT-certified) switches will not deliver the expected timing guarantees, since IRT's bandwidth reservation typically depends on compatible hardware throughout the relevant network path.
- [Inference] The specific mix of RT vs. IRT device support, and the exact infrastructure requirements for a given performance class, vary across PROFINET-compliant device and switch vendors, so vendor documentation for the specific hardware in use should guide infrastructure selection rather than assuming uniform IRT support across all PROFINET-labeled equipment.

**Related Topics:**

- EtherNet/IP Fundamentals
- Serial Communication Using RS-232 and RS-485
- Servo Motor Control Basics (Isochronous Motion Synchronization)
- Industrial Ethernet Network Design and Media Redundancy
- Device Description Files: GSD, GSDML, and EDS Compared
- Integrating Variable Frequency Drives with PLCs