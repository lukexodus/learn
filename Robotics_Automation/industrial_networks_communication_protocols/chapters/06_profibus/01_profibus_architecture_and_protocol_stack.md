## PROFIBUS Architecture and Protocol Stack


### Overview

PROFIBUS (Process Field Bus) is a fieldbus communication standard developed in Germany beginning in the late 1980s, standardized under IEC 61158 and IEC 61784, and widely deployed across manufacturing and process automation for connecting PLCs, sensors, actuators, drives, and distributed I/O. Unlike Modbus's originally proprietary-then-openly-published single-lineage design (covered separately), PROFIBUS was developed from the outset through a multi-vendor consortium (now managed by PROFIBUS & PROFINET International, PI) and split into distinct variants optimized for different application domains — a deliberate architectural choice reflected throughout its protocol stack.

### PROFIBUS Variants

**Key Points**

- **PROFIBUS DP (Decentralized Peripherals)**: The dominant variant, optimized for fast cyclic data exchange between a controller and distributed I/O devices, sensors, and actuators — analogous in role to Modbus's typical PLC-to-field-device polling use case, but with a fundamentally different bus-access mechanism (token-passing hybrid, covered below) rather than pure master/slave polling.
- **PROFIBUS PA (Process Automation)**: A variant specifically designed for process industries (chemical, oil and gas, pharmaceutical) requiring intrinsically safe field wiring and simultaneous data and power delivery over the same two-wire cable, using the same MBP (Manchester Bus Powered) physical layer as its foundation — connecting to the topics of intrinsic safety and hazardous area considerations, and FISCO fieldbus segment design, covered under physical layer technologies.
- **PROFIBUS FMS (Fieldbus Message Specification)**: An older, more flexible peer-to-peer messaging variant intended for controller-to-controller communication rather than fast cyclic I/O scanning; largely superseded in modern deployments by PROFIBUS DP combined with higher-layer messaging extensions, or by PROFINET (the Ethernet-based successor, covered as its own separate topic).

### The Three-Layer OSI-Reduced Model

**Key Points**

PROFIBUS does not implement the full 7-layer OSI model; instead, it uses a reduced three-layer architecture common among fieldbus protocols of its generation:

| OSI-Equivalent Layer | PROFIBUS Component | Function |
| --- | --- | --- |
| Layer 1 (Physical) | RS-485 or MBP (Manchester Bus Powered) | Electrical signaling and cabling |
| Layer 2 (Data Link) | Fieldbus Data Link (FDL) | Bus access control, token passing, addressing, error detection |
| Layer 7 (Application) | DP, PA, or FMS application profile | Defines the actual data exchange semantics for the specific variant |

Layers 3-6 of the full OSI model are intentionally omitted, a design pattern shared with many fieldbus protocols of this era, reflecting a priority on minimizing protocol overhead and maximizing deterministic cyclic-scan performance over the general-purpose flexibility a full OSI stack would provide.

### Illustration: PROFIBUS Reduced Protocol Stack (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.app { fill: #fbe3e3; stroke: #c01c28; stroke-width: 1.5; }
.dll { fill: #fdf3d0; stroke: #a87b00; stroke-width: 1.5; }
.phy { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">PROFIBUS Reduced 3-Layer Stack (svg_diagram)</text>
<rect x="150" y="50" width="400" height="50" class="app" />
<text x="165" y="80" class="lbl">Application Layer: DP / PA / FMS Profile</text>
<rect x="150" y="120" width="400" height="50" class="dll" />
<text x="165" y="150" class="lbl">Data Link Layer: FDL (Token Passing + Master/Slave)</text>
<rect x="150" y="190" width="400" height="50" class="phy" />
<text x="165" y="220" class="lbl">Physical Layer: RS-485 (DP) or MBP (PA)</text>

<text x="20" y="235" class="lbl">Layers 3-6 (Network,</text>

<text x="20" y="250" class="lbl">Transport, Session,</text>

<text x="580" y="235" class="lbl">Presentation)</text>

<text x="580" y="250" class="lbl">intentionally omitted</text>

</svg>

### Physical Layer: RS-485 for PROFIBUS DP

**Key Points**

PROFIBUS DP's standard physical layer is RS-485 (as covered under RS-485 multidrop network design), with several PROFIBUS-specific conventions layered atop the base RS-485 electrical specification:

- **Standard 9-pin D-sub connector**: A widely adopted (though not universally mandatory) mechanical connector convention, with defined pin assignments for the A/B differential pair and, on some connector variants, an integrated switchable bus terminator.
- **Baud rate range**: PROFIBUS DP supports a wide range of standardized baud rates from 9.6 kbit/s up to 12 Mbit/s, with the maximum permissible cable length decreasing as baud rate increases — following the same fundamental length/data-rate tradeoff described under RS-422/RS-485 fundamentals, but with PROFIBUS defining its own specific standardized length tables per baud rate (e.g., commonly cited reference figures include up to 1200 m at 9.6 kbit/s scaling down to around 100 m at 12 Mbit/s, though exact figures depend on cable type per the PROFIBUS cable specification).
- **Repeaters**: Used to extend total bus length beyond a single segment's baud-rate-dependent maximum, and also to increase the maximum device count beyond a single segment's electrical unit-load limit, analogous in principle to RS-485 repeater usage generally.

### Physical Layer: MBP for PROFIBUS PA

**Key Points**

PROFIBUS PA uses **Manchester Bus Powered (MBP)** signaling, a fundamentally different physical layer from DP's RS-485, chosen specifically to support the process-industry requirements of intrinsic safety and combined power/data delivery over a single two-wire pair:

- **Manchester encoding**: Data is encoded as a transition (rather than a voltage level) within each bit period, which has the useful property that the signal carries no DC offset over time — a key enabler of superimposing the AC-coupled data signal onto a DC power supply carried on the same two wires without interference, conceptually similar in principle to how HART's FSK signal (covered under 4-20 mA current loop communication) superimposes on a DC analog signal without disturbing it.
- **Bit rate**: Fixed at 31.25 kbit/s, deliberately much slower than DP's range, reflecting PA's design priority of intrinsically safe, simple field-device communication over DP's cyclic-scan performance priority.
- **Bus topology and termination**: MBP segments require specific termination and are commonly deployed using the FISCO or FNICO simplified entity concept (as covered under intrinsic safety and hazardous area considerations) to allow multiple field devices on a single intrinsically safe segment without individually verifying entity parameters for every device combination.

### Data Link Layer: Hybrid Token-Passing and Master/Slave Access

**Key Points**

PROFIBUS DP's bus access method is a distinctive hybrid combining two mechanisms:

- **Token passing among masters**: On a segment with multiple active masters (e.g., a PLC and an engineering/diagnostic tool sharing the same bus), a logical token is passed around the ring of masters in address order, granting each master, in turn, the right to communicate for a bounded time before passing the token onward — providing deterministic, bounded worst-case access latency for each master, a property pure CSMA-style contention-based access cannot guarantee.
- **Master/slave polling beneath each master's token possession**: While holding the token, a master conducts its own master/slave request/response exchanges with its assigned slave devices (I/O modules, drives, sensors), conceptually similar to Modbus's master/slave polling model but occurring only during that master's token-holding window rather than continuously.

This hybrid model allows PROFIBUS DP networks with multiple masters (a common topology, since a PLC and an separate HMI/engineering station might both need bus access) to coexist deterministically, avoiding the contention and unbounded-latency risk that a naive shared-bus, no-arbitration scheme (as in unmanaged RS-485 without an application-layer discipline) would otherwise present.

### GSD Files and Device Description

**Key Points**

PROFIBUS devices are described to engineering/configuration tools via a standardized **GSD (General Station Description) file**, an ASCII text file published by the device manufacturer that describes the device's capabilities: supported baud rates, I/O data structure and length, diagnostic capabilities, and parameterization options. This is architecturally analogous in purpose (though textually and structurally quite different in format) to the register-map documentation challenge covered under Modbus addressing and register mapping — both exist to bridge the gap between a device's raw protocol-level data exchange and a human-configurable engineering tool, but PROFIBUS's GSD file approach is a formally standardized, machine-parseable file format rather than free-form manufacturer documentation, allowing engineering tools to automatically import and configure device I/O mapping rather than requiring manual register-by-register entry.

### Illustration: PROFIBUS DP Hybrid Bus Access (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.master { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 2; }
.slave { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.wire { stroke: #333; stroke-width: 2; fill: none; }
.token { stroke: #a87b00; stroke-width: 2; fill: none; stroke-dasharray: 6,3; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">PROFIBUS DP Token Ring + Master/Slave Polling (svg_diagram)</text>
<rect x="80" y="30" width="130" height="45" class="master" />
<text x="90" y="57" class="lbl">Master 1 (PLC)</text>
<rect x="480" y="30" width="130" height="45" class="master" />
<text x="490" y="57" class="lbl">Master 2 (HMI)</text>
<path d="M210,52 C300,10 400,10 480,52" class="token" />
<text x="300" y="20" class="lbl">Token passed in address order</text>
<line x1="30" y1="150" x2="650" y2="150" class="wire" />
<rect x="80" y="170" width="110" height="45" class="slave" />
<text x="90" y="197" class="lbl">Slave (I/O)</text>
<rect x="290" y="170" width="110" height="45" class="slave" />
<text x="300" y="197" class="lbl">Slave (Drive)</text>
<rect x="480" y="170" width="110" height="45" class="slave" />
<text x="490" y="197" class="lbl">Slave (Sensor)</text>
<path d="M145,75 L145,150" class="wire" stroke-dasharray="3,2" />
<path d="M545,75 L545,150" class="wire" stroke-dasharray="3,2" />

<text x="30" y="240" class="lbl">Each master polls its assigned slaves during its own token-holding window</text>

</svg>

### Cyclic and Acyclic Data Exchange

**Key Points**

PROFIBUS DP distinguishes between two categories of application-layer data exchange:

- **Cyclic data exchange**: The core, performance-critical function — a master continuously polls its assigned slaves at a fixed, deterministic cycle time, exchanging bounded-size I/O data (input status from sensors, output commands to actuators) on every cycle, analogous in purpose to Modbus's repeated polling of holding/input registers but with PROFIBUS's token-based timing providing a formally bounded worst-case cycle time guarantee.
- **Acyclic data exchange**: A secondary, lower-priority communication channel used for less time-critical operations such as device parameterization, diagnostics, and configuration changes, which occurs opportunistically without disrupting the ongoing cyclic data exchange's deterministic timing.

### Relationship to PROFINET

**Key Points**

PROFIBUS's later Ethernet-based successor, PROFINET, replaces PROFIBUS's RS-485/MBP physical layers and token-passing data link layer with standard Ethernet, while conceptually preserving much of PROFIBUS's application-layer device modeling philosophy (GSD-equivalent device description, cyclic/acyclic data distinction). PROFINET is covered as its own dedicated topic; this architecture section notes only that the transition mirrors, in broad conceptual shape, the same serial-to-Ethernet transport substitution pattern seen in Modbus's own evolution from RTU/ASCII to Modbus TCP (covered under Modbus TCP/IP encapsulation), though the specific technical mechanisms PROFINET uses to achieve deterministic real-time performance over Ethernet are substantially more involved than Modbus TCP's comparatively simple MBAP encapsulation. [Inference: this comparison is offered at a conceptual/architectural level; the actual real-time mechanisms PROFINET employs are a distinct and more complex subject addressed fully under its own topic.]

### Mermaid Diagram: PROFIBUS Variant Selection by Application Domain

```mermaid
flowchart TD
    A[Select PROFIBUS Variant] --> B{Process Industry with Hazardous Area Requirements?}
    B -->|Yes| C[PROFIBUS PA - MBP Physical Layer]
    C --> D[Consider FISCO/FNICO Segment Design]
    B -->|No| E{Fast Cyclic I/O Scanning Priority?}
    E -->|Yes| F[PROFIBUS DP - RS-485 Physical Layer]
    E -->|No, Peer-to-Peer Messaging| G[PROFIBUS FMS - Largely Legacy]
    F --> H{Multiple Masters on Same Segment?}
    H -->|Yes| I[Token Passing Coordinates Master Access]
    H -->|No| J[Single Master Polls All Slaves Continuously]
```

**Related Topics**

- PROFIBUS DP Cyclic Data Exchange and GSD Configuration
- PROFIBUS PA and Intrinsically Safe Process Automation Wiring
- Intrinsic Safety and Hazardous Area Considerations
- FISCO and FNICO Fieldbus Segment Design Rules
- PROFINET Architecture and Real-Time Ethernet
- RS-485 Multidrop Network Design