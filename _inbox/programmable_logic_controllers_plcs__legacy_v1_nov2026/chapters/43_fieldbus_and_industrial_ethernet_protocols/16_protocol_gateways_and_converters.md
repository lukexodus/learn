## Protocol Gateways and Converters


### Overview

A **protocol gateway** (or **protocol converter**) is a device or software component that connects two or more industrial communication networks that use different protocols. It translates data and, where required, services between them so that devices that cannot natively talk to each other can still exchange process data, parameters, and diagnostics.

In PLC-based automation, gateways are used to:

- Integrate legacy fieldbus or serial devices (for example, Modbus RTU drives) into a modern Industrial Ethernet controller network (for example, EtherNet/IP or PROFINET).
- Exchange data between PLCs from different vendors that use different native protocols.
- Bridge the OT (operational technology) shop floor to IT systems such as SCADA, MES, historians, and cloud platforms through OPC UA, MQTT, or REST.
- Extend the life of installed equipment without replacing field devices or rewriting working controller code.

A gateway usually acts as a participant on each connected network at the same time. For example, it may be a Modbus RTU master on one side and an EtherNet/IP adapter on the other. It copies data between the two sides according to a configured **mapping**.

### Terminology

The terms below are often used loosely by vendors. Behavior and naming vary by manufacturer, so verify against the product's datasheet.

| Term | Typical meaning |
| --- | --- |
| **Protocol converter** | Translates one protocol to another, often a simple fixed-function box (for example, Modbus RTU to Modbus TCP). |
| **Protocol gateway** | A converter with a configurable mapping engine, usually supporting cyclic data exchange and often several protocol pairs. |
| **Device server / serial server** | Connects serial devices (RS-232/422/485) to Ethernet, either by tunneling raw serial data or by converting a serial protocol to its Ethernet variant. |
| **Linking device / proxy** | A gateway that makes devices on one network appear as native devices on another (for example, PROFIBUS slaves appearing as PROFINET IO devices). |
| **Media converter** | Converts the physical medium only (copper to fiber). It does not translate protocols (OSI Layer 1). |
| **Bridge / switch** | Forwards frames between segments of the same protocol family (OSI Layer 2). |
| **Router** | Forwards packets between IP subnets (OSI Layer 3). It does not translate application protocols. |
| **Edge gateway** | A gateway with computing capability that collects data from many protocols, pre-processes it, buffers it, and publishes it to IT or cloud systems. |
| **Software gateway / OPC server** | Software on an industrial PC or server that provides protocol drivers on one side and OPC UA, MQTT, or similar on the other. |

### Position in the OSI Model

| OSI layer | Typical device | Protocol translation? |
| --- | --- | --- |
| Layer 1 (Physical) | Repeater, media converter | No |
| Layer 2 (Data link) | Bridge, switch | No |
| Layer 3 (Network) | Router | No |
| Layers 4–7 (Transport to Application) | Protocol gateway / converter | Yes |

A gateway must understand the **application-layer semantics** of both protocols, such as registers, assemblies, slots/modules, and objects. That is why configuration (not just wiring) is needed.

### Classification of Gateways

#### By Network Combination

| Category | Examples |
| --- | --- |
| Serial to Industrial Ethernet | Modbus RTU to Modbus TCP, Modbus RTU to EtherNet/IP, Modbus RTU to PROFINET |
| Fieldbus to fieldbus | PROFIBUS DP to Modbus RTU, DeviceNet to PROFIBUS, CANopen to Modbus |
| Fieldbus to Industrial Ethernet | PROFIBUS DP to PROFINET, DeviceNet to EtherNet/IP, CANopen to EtherCAT |
| Industrial Ethernet to Industrial Ethernet | PROFINET to EtherNet/IP, EtherCAT to PROFINET, Modbus TCP to EtherNet/IP |
| Sensor-level to fieldbus | IO-Link master to PROFINET or EtherNet/IP |
| Process instrumentation | HART to Modbus, HART to Ethernet (HART-IP), 4–20 mA with HART multiplexers |
| Building and utility | BACnet to Modbus, M-Bus to Modbus, DNP3 or IEC 60870-5-104 to Modbus |
| OT to IT / cloud | Modbus, PROFINET, or EtherNet/IP to OPC UA, MQTT, Sparkplug B, REST, SQL |
| Wireless and remote | Cellular, LoRaWAN, or Wi-Fi gateways exposing Modbus or MQTT |

#### By Implementation

| Form | Strengths | Limitations |
| --- | --- | --- |
| **Dedicated hardware gateway (DIN-rail)** | Rugged, small footprint, predictable behavior, certified for fieldbus conformance | Fixed protocol pairs, limited customization |
| **PLC communication module** | Tight integration with the PLC backplane and programming tools | Vendor-specific, ties the solution to one PLC family |
| **Industrial PC with software drivers** | Flexible, supports many protocols, scripting, buffering | OS maintenance, weaker determinism, patching burden |
| **Embedded gateway in a drive or device** | No additional hardware | Limited to the vendor's offered options |
| **Cloud-managed edge gateway** | Remote management, fleet deployment | Dependence on connectivity and vendor platform |

### Internal Architecture

A typical hardware gateway contains two protocol stacks connected through a shared memory region often called the **process image** (or dual-port memory). Many designs use a dedicated communication controller or ASIC/FPGA for each fieldbus or Industrial Ethernet interface, with a host processor running the mapping engine. [Inference: the exact internal partitioning differs by vendor and generation.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="Arial, Helvetica, sans-serif">
<title>Protocol Gateway Internal Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Protocol Gateway Internal Architecture (svg_diagram)</text>
<rect x="10" y="90" width="130" height="130" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="75" y="125" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Network A</text>
<text x="75" y="147" text-anchor="middle" font-size="11" fill="#111111">Modbus RTU</text>
<text x="75" y="163" text-anchor="middle" font-size="11" fill="#111111">RS-485 slaves</text>
<text x="75" y="179" text-anchor="middle" font-size="11" fill="#111111">(drives, meters)</text>
<rect x="170" y="50" width="470" height="250" rx="10" fill="#f7f7f7" stroke="#555555" stroke-width="2" />
<text x="405" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Gateway</text>
<rect x="180" y="100" width="66" height="120" rx="6" fill="#fff2cc" stroke="#b8860b" />
<text x="213" y="150" text-anchor="middle" font-size="11" fill="#111111">PHY A</text>
<text x="213" y="166" text-anchor="middle" font-size="11" fill="#111111">RS-485</text>
<text x="213" y="182" text-anchor="middle" font-size="11" fill="#111111">transceiver</text>
<rect x="264" y="100" width="76" height="120" rx="6" fill="#dae8fc" stroke="#3b6ea5" />
<text x="302" y="150" text-anchor="middle" font-size="11" fill="#111111">Stack A</text>
<text x="302" y="166" text-anchor="middle" font-size="11" fill="#111111">Modbus RTU</text>
<text x="302" y="182" text-anchor="middle" font-size="11" fill="#111111">master</text>
<rect x="358" y="100" width="94" height="120" rx="6" fill="#d5e8d4" stroke="#2e7d32" />
<text x="405" y="142" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Mapping</text>
<text x="405" y="158" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">engine</text>
<text x="405" y="178" text-anchor="middle" font-size="11" fill="#111111">Process image</text>
<text x="405" y="194" text-anchor="middle" font-size="11" fill="#111111">swap, scaling</text>
<rect x="470" y="100" width="76" height="120" rx="6" fill="#f8cecc" stroke="#a53b3b" />
<text x="508" y="150" text-anchor="middle" font-size="11" fill="#111111">Stack B</text>
<text x="508" y="166" text-anchor="middle" font-size="11" fill="#111111">EtherNet/IP</text>
<text x="508" y="182" text-anchor="middle" font-size="11" fill="#111111">adapter</text>
<rect x="564" y="100" width="66" height="120" rx="6" fill="#fff2cc" stroke="#b8860b" />
<text x="597" y="150" text-anchor="middle" font-size="11" fill="#111111">PHY B</text>
<text x="597" y="166" text-anchor="middle" font-size="11" fill="#111111">Ethernet</text>
<text x="597" y="182" text-anchor="middle" font-size="11" fill="#111111">10/100</text>
<rect x="180" y="240" width="450" height="44" rx="6" fill="#fce5cd" stroke="#b45f06" />
<text x="405" y="266" text-anchor="middle" font-size="11" fill="#111111">Configuration, diagnostics, watchdog, firmware, logging</text>
<rect x="660" y="90" width="130" height="130" rx="8" fill="#fbe8e8" stroke="#a53b3b" />
<text x="725" y="125" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Network B</text>
<text x="725" y="147" text-anchor="middle" font-size="11" fill="#111111">EtherNet/IP</text>
<text x="725" y="163" text-anchor="middle" font-size="11" fill="#111111">PLC scanner</text>
<text x="725" y="179" text-anchor="middle" font-size="11" fill="#111111">(controller)</text>
<line x1="140" y1="160" x2="180" y2="160" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="246" y1="160" x2="264" y2="160" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="340" y1="160" x2="358" y2="160" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="452" y1="160" x2="470" y2="160" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="546" y1="160" x2="564" y2="160" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="630" y1="160" x2="660" y2="160" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="405" y1="240" x2="405" y2="220" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="400" y="322" text-anchor="middle" font-size="11" font-style="italic" fill="#333333">Cyclic data is copied between the two stacks through a shared process image</text>
</svg>

#### Functional Blocks

- **Physical interfaces:** RS-232/422/485, Ethernet ports (often with an internal switch), CAN, or fieldbus connectors.
- **Protocol stacks:** Independent implementations for each side, each having its own state machine, timing, and conformance requirements.
- **Mapping engine:** Copies, reorders, converts, and scales data between the stacks' memory areas.
- **Process image:** Input and output buffers. Data from side A is written to the buffer that side B reads, and vice versa.
- **Management plane:** Configuration web page or software tool, diagnostics, logging, firmware update, and security settings.

### Gateway Operating Models

#### Role Combinations

| Side A role | Side B role | Typical use |
| --- | --- | --- |
| Master / client / scanner | Slave / server / adapter | The gateway polls legacy field devices and presents their data to a PLC as if it were a single device. |
| Slave / server / adapter | Slave / server / adapter | Two PLCs on different networks each see the gateway as a device and exchange data through shared memory (PLC-to-PLC data link). |
| Master | Master | Rare. Used for special configurations or proxy-style solutions. |
| Client | Publisher | Edge gateway that reads from a controller and publishes to an MQTT broker or OPC UA clients. |

A **master** or **client** initiates communication (polls). A **slave** or **server** responds only when asked. A **scanner/adapter** pair (EtherNet/IP) and a **controller/device** pair (PROFINET IO) are the equivalent roles in those protocols.

#### Translation Approaches

| Approach | Description | Characteristics |
| --- | --- | --- |
| **Cyclic data mapping (cached)** | The gateway continuously polls one side, stores data in the process image, and the other side reads it from the image. | Decoupled timing, fast response to the controller, but data can be stale by up to one poll cycle. |
| **Transparent (pass-through) request forwarding** | A request from side B is converted and forwarded immediately to side A, and the response is converted back. | Data is fresh on each request, but latency equals the full downstream transaction and the downstream bus becomes a bottleneck. |
| **Tunneling / encapsulation** | Frames of one protocol are carried unchanged inside another (for example, raw serial over TCP). | Both endpoints must understand the same protocol. The gateway does not interpret the content. |
| **Semantic translation** | Data is exposed using a different information model (for example, registers exposed as OPC UA nodes with names and engineering units). | Requires a configured model and is common for IT/cloud integration. |

#### Cyclic and Acyclic Data

Most gateways map **cyclic (process) data** automatically. **Acyclic data** (parameters, diagnostics, device identity) is usually handled separately:

- Through a **mailbox** or **parameter channel** in the process image.
- Through protocol-specific acyclic services, such as PROFINET record data, EtherNet/IP explicit messaging, or Modbus read/write of dedicated parameter registers.
- Through the gateway's own web or configuration interface.

### Data Mapping in Depth

Mapping is the most error-prone part of a gateway project. A mapping table defines, for every data item, its source, destination, size, type, conversion, and update behavior.

#### Mapping Table Example

| # | Source (Modbus RTU, slave 1) | Type | Conversion | Destination (EtherNet/IP input assembly) |
| --- | --- | --- | --- | --- |
| 1 | Holding reg 40001–40002 | FLOAT32 | Word swap (CDAB to ABCD) | Bytes 0–3 |
| 2 | Holding reg 40003 | INT16 | Value × 0.1 (fixed point) | Bytes 4–5 |
| 3 | Holding reg 40004 | UINT16 bit field | None | Bytes 6–7 |
| 4 | Gateway status | UINT16 | Slave 1 communication OK bit | Bytes 8–9 |

#### Modbus Data Model and Addressing

Modbus defines four data tables. A refresher on the common function codes:

| Table | Access | Common function codes | Traditional notation |
| --- | --- | --- | --- |
| Coils | Read/write bit | 01 (read), 05 (write single), 15 (write multiple) | 0xxxx |
| Discrete inputs | Read-only bit | 02 | 1xxxx |
| Input registers | Read-only 16-bit | 04 | 3xxxx |
| Holding registers | Read/write 16-bit | 03 (read), 06 (write single), 16 (write multiple) | 4xxxx |

**Addressing pitfall:** The traditional reference "40001" corresponds to **address 0** in the protocol data unit of function code 03. Some tools and manuals use 0-based addresses and others use 1-based. A one-register offset error is among the most frequent commissioning problems. Always confirm which convention the gateway and the device manual use.

#### Byte and Word Order

A Modbus register is 16 bits and is transmitted most-significant byte first. A 32-bit value spans two registers, and the standard does not define their order. Devices differ. Consider the IEEE 754 single-precision value 123.456, which equals `0x42F6E979`, with bytes A=`42`, B=`F6`, C=`E9`, D=`79`:

| Name | First register | Second register | Description |
| --- | --- | --- | --- |
| ABCD (big-endian) | `0x42F6` | `0xE979` | High word first, bytes unswapped |
| CDAB (word swap) | `0xE979` | `0x42F6` | Low word first, bytes unswapped |
| BADC (byte swap) | `0xF642` | `0x79E9` | High word first, bytes swapped within each word |
| DCBA (little-endian) | `0x79E9` | `0xF642` | Low word first, bytes swapped within each word |

If a received float is nonsensical (for example, an extremely large or tiny number), a wrong byte/word order is the most probable cause. The same issue applies to 32-bit integers (DINT/UDINT) and 64-bit values.

#### Scaling

Many field devices transmit integers representing engineering values. A linear scaling from raw counts to engineering units is:

$$EU = \frac{raw - raw_{min}}{raw_{max} - raw_{min}} \left( EU_{max} - EU_{min} \right) + EU_{min}$$

For example, a raw value of 6250 on a range of 0 to 10000 mapped to −50.0 to 150.0 °C gives:

$$EU = \frac{6250 - 0}{10000 - 0}(150 - (-50)) + (-50) = 0.625 \times 200 - 50 = 75.0\ ^\circ C$$

**Fixed-point alternative:** transmit the value multiplied by a factor of 10 or 100 as an integer (for example, 235 means 23.5 °C). This avoids floating-point byte-order problems but requires both sides to agree on the factor.

#### Bits, Status, and Diagnostics

- Pack related Boolean values into a single 16-bit word to conserve process image space.
- Reserve a **status word** per downstream device with bits such as "communication OK", "timeout", "exception response", and "data valid".
- Provide a **heartbeat/watchdog counter** that increments on every successful poll cycle so the receiving PLC can detect a frozen gateway.

#### Payload Limits That Constrain Mapping

Limits vary by protocol version, device, and gateway implementation, so verify them in the product documentation.

| Protocol | Typical limit |
| --- | --- |
| Modbus (serial and TCP) | PDU of 253 bytes: at most 125 registers per read (FC03/FC04) and 123 registers per write (FC16) |
| PROFIBUS DP | Up to 244 bytes input and 244 bytes output per slave (368 bytes total) |
| PROFINET IO | Roughly 1.4 kB per IO connection (device-dependent) |
| EtherNet/IP | About 504 bytes per standard connection. Large Forward Open can extend this (device-dependent) |
| DeviceNet | 8 bytes per I/O message, with fragmentation for larger data |
| CANopen | 8 bytes per PDO |
| IO-Link | Up to 32 bytes of process data per device |

### Protocol-Specific Considerations

#### Modbus RTU to Modbus TCP

- **Framing:** Modbus RTU uses a slave address, function code, data, and a 16-bit CRC. Modbus TCP replaces the address and CRC with a 7-byte MBAP header (transaction ID, protocol ID, length, unit ID) and relies on TCP's own checksum. The gateway strips and rebuilds these elements.
- **Unit ID routing:** The Modbus TCP **Unit Identifier** is typically used to select the downstream serial slave address.
- **Serialization:** The RS-485 bus carries only one transaction at a time. Requests from several TCP clients are queued, which increases latency when many clients are active.
- **Serial parameters:** Baud rate, parity, stop bits, and response timeout must match the slave devices. A common mismatch is parity (even vs. none).
- **Device server modes:** Many serial servers offer TCP server, TCP client, UDP, paired-connection, and virtual COM port modes (including RFC 2217 style). These tunnel serial data and do not interpret Modbus.

#### PROFIBUS DP to PROFINET

- A **proxy/linking device** acts as the PROFIBUS master on the downstream segment. It presents each PROFIBUS slave to the PROFINET controller as a PROFINET IO device, so the PLC sees them as ordinary IO devices.
- Each side relies on a device description file: **GSD** for PROFIBUS slaves and **GSDML** for PROFINET devices.
- PROFIBUS cycle time is influenced by baud rate (9.6 kbit/s to 12 Mbit/s) and the number of slaves. This can limit the PROFINET update rate for proxied devices.

#### EtherNet/IP and DeviceNet (CIP)

- Both use the Common Industrial Protocol (CIP), so a linking device can bridge between them with comparatively little semantic translation.
- EtherNet/IP gateways usually present **assembly objects** (input, output, configuration instances) that the PLC reaches by a generic module profile or an **EDS** (Electronic Data Sheet) file.
- Explicit messaging (for example, Get/Set Attribute) can be used for parameters and diagnostics.

#### CANopen and EtherCAT

- A CANopen gateway maps PDOs (Process Data Objects) to the target network's cyclic data and SDOs (Service Data Objects) to acyclic services.
- An EtherCAT gateway commonly appears to the EtherCAT master as a slave described by an **ESI** (EtherCAT Slave Information) file, with process data mapped through its object dictionary.

#### IO-Link Masters

An IO-Link master is itself a gateway: it connects point-to-point IO-Link devices (sensors, actuators) on its ports and exposes their process data to a fieldbus or Industrial Ethernet network. Device parameters (ISDU) are reached through acyclic services of the upper network.

#### HART Gateways

HART superimposes a digital signal (Bell 202 FSK at 1200 baud) on a 4–20 mA loop. HART gateways or multiplexers read digital variables, device status, and diagnostics and expose them over Modbus, Ethernet, or HART-IP, while the analog value continues to serve control.

#### OT-to-IT Gateways

| Target | Role |
| --- | --- |
| **OPC UA** | A platform-independent, secure client/server and publish/subscribe architecture with a structured information model. A gateway exposes mapped values as nodes with names, data types, and engineering units. |
| **MQTT** | A lightweight publish/subscribe messaging protocol using a broker. Well suited to unreliable or bandwidth-limited links. |
| **Sparkplug B** | A specification on top of MQTT that defines topic namespace, payload format (Protobuf), and birth/death state management. The topic structure is `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`. |
| **REST / SQL** | Used for integration with databases, MES, and web services. |

**Trends:** Single-pair Ethernet with APL (Advanced Physical Layer, 10BASE-T1L) for process instruments, Time-Sensitive Networking (TSN), and OPC UA FX (a controller-to-controller communication framework) aim to reduce the number of translation layers. [Inference: adoption timelines are vendor- and region-dependent, and protocol gateways will remain necessary for installed equipment for years.]

### Timing, Latency, and Determinism

#### Why Gateways Reduce Determinism

When a gateway caches data, the two sides run on **independent, asynchronous cycles**. A value that changes on side A is first picked up at the next poll, copied into the image, and then picked up by side B at its next update. The worst-case age of a value on the controller is approximately:

$$T_{e2e,max} \approx T_{A} + T_{gw} + T_{B}$$

where $T_A$ is the source-side update/poll period, $T_{gw}$ is the gateway's internal mapping cycle, and $T_B$ is the destination-side update period (for example, the EtherNet/IP RPI). With uncorrelated cycles, the average age is roughly half of this value plus fixed transmission delays. [Inference: this is a first-order estimate and actual vendors' internal scheduling may add additional delay.]

#### Modbus RTU Transaction Time

For a function code 03 read of $N$ registers, the request is 8 bytes and the response is $5 + 2N$ bytes. Each serial character is 11 bits (start, 8 data, parity, stop), so:

$$T_{frame} = \frac{N_{bytes} \times 11}{baud}$$

A complete transaction adds the inter-frame silent interval (at least 3.5 character times) before each frame and the slave's processing time:

$$T_{trans} = T_{req} + T_{resp} + 2\,T_{gap} + T_{slave}$$

The bus scan time for $n$ devices is:

$$T_{scan} = \sum_{i=1}^{n} T_{trans,i}$$

**Example:** Read $N = 10$ registers at 19200 baud.

- Request: $8 \times 11 / 19200 = 4.58$ ms
- Response: $25 \times 11 / 19200 = 14.32$ ms
- Gaps: $2 \times 3.5 \times 11 / 19200 \approx 4.0$ ms
- Assumed slave processing: 3 ms
- $T_{trans} \approx 25.9$ ms, so eight identical devices give $T_{scan} \approx 207$ ms.

With a gateway mapping cycle of 10 ms and an EtherNet/IP RPI of 20 ms, the worst-case end-to-end age is about $207 + 10 + 20 = 237$ ms. This is adequate for supervision and slow setpoints but unsuitable for fast closed-loop control. Consider that polling more devices or more registers lengthens the scan, and error handling (timeouts and retries on a non-responding slave) can extend it considerably.

#### Polling Sequence Diagram

```mermaid
sequenceDiagram
    participant PLC as PLC (EtherNet/IP scanner)
    participant GW as Gateway
    participant D1 as Drive 1 (Modbus RTU)
    participant D2 as Drive 2 (Modbus RTU)
    loop Gateway poll cycle
        GW->>D1: FC03 Read Holding Registers
        D1-->>GW: Register data
        GW->>GW: Update input image
        GW->>D2: FC03 Read Holding Registers
        D2-->>GW: Register data
        GW->>GW: Update input image
    end
    loop PLC RPI cyclic I/O
        GW-->>PLC: Input assembly (latest cached data)
        PLC->>GW: Output assembly (setpoints and commands)
    end
    Note over GW: Output image changes are written to the drives with FC16 in the next poll slot
```

#### Timing Guidelines

- Poll only the registers that are needed. Group contiguous registers into as few requests as possible.
- Poll fast-changing data more often than slow-changing data, if the gateway supports per-group poll rates.
- Set the slave response timeout just above the slowest device's response time to avoid long stalls on a failed device.
- Limit the number of Modbus TCP clients connected to a gateway that fronts a serial bus.
- Do not place a cached gateway in a path with hard real-time requirements without measuring the actual latency.

### Data Consistency, Data Quality, and Fail-Safe Behavior

#### Consistency

A multi-register value (such as a 32-bit float) can be **torn** if the reader accesses the image between the writes of its two halves. Mitigations:

- Use gateways that update related data atomically or that document the size of the consistent data block.
- Use a toggle bit or sequence counter validated by the receiver.
- Prefer a single contiguous block for related values, so that the network's own consistency mechanism (for example, an entire assembly or IO module) covers them.

#### Quality and Staleness

A cyclic image can look healthy even if the downstream device stopped responding, because the last value remains in memory. The gateway should expose per-device status bits and a heartbeat so the PLC can distinguish fresh data from stale data.

#### Behavior on Communication Loss

Check what the gateway does for each failure case, and configure it deliberately:

| Failure | Options usually offered |
| --- | --- |
| Downstream device stops responding | Hold last value, set to zero, set to a configured fail-safe value, set status bit |
| PLC (upstream) connection lost | Hold outputs, clear outputs, apply fail-safe values to downstream devices |
| Gateway restart | Outputs to defined initial values until the PLC re-establishes the connection |

Hold-last-value on an output can be dangerous (for example, a motor that keeps running after the controller connection is lost). Define the safe state in the application design.

### Configuration Workflow

A gateway generally needs configuration on each of its networks:

- **Network identity:** IP address, subnet mask, and gateway (Ethernet side), station address (PROFIBUS, Modbus RTU), or device name (PROFINET, assigned by DCP, the Discovery and Configuration Protocol).
- **Communication parameters:** baud rate, parity, poll rate, timeouts, RPI, update time.
- **Device description file:** EDS, GSD/GSDML, or ESI, imported into the PLC's engineering software.
- **Mapping:** which data goes where, with types, order, and scaling.

```mermaid
flowchart TD
    A["Define data requirements"] --> B["Collect device manuals and register maps"]
    B --> C["Design the mapping table"]
    C --> D["Configure gateway side A"]
    D --> E["Configure gateway side B"]
    E --> F["Import EDS, GSDML or ESI into the PLC project"]
    F --> G["Download and go online"]
    G --> H{"Data matches field values?"}
    H -->|"No"| I["Check byte order, offsets, sizes and scaling"]
    I --> D
    H -->|"Yes"| J["Test fault behavior and timeouts"]
    J --> K["Document and back up the configuration"]
```

### Worked Scenarios

**Example: Modbus RTU Drives and a Power Meter to an EtherNet/IP PLC**

```mermaid
flowchart LR
    PLC["PLC<br/>EtherNet/IP Scanner"] <-->|"Ethernet"| GW["Protocol Gateway<br/>EtherNet/IP Adapter and Modbus RTU Master"]
    GW <-->|"RS-485 bus"| D1["VFD 1<br/>Slave address 1"]
    GW <-->|"RS-485 bus"| D2["VFD 2<br/>Slave address 2"]
    GW <-->|"RS-485 bus"| M1["Power meter<br/>Slave address 3"]
```

**Requirements:**

- Read speed feedback and fault code from each VFD, and write a speed setpoint and run command.
- Read active power (a 32-bit float) from the meter.
- Report communication status for each slave.

**Gateway configuration (illustrative values):**

| Item | Value |
| --- | --- |
| RS-485 settings | 19200 baud, 8 data bits, even parity, 1 stop bit |
| Poll list | Slave 1 (FC03, 40001–40004), Slave 2 (FC03, 40001–40004), Slave 3 (FC03, 40101–40102) |
| Write list | Slave 1 (FC16, 40011–40012), Slave 2 (FC16, 40011–40012) |
| EtherNet/IP identity | IP 192.168.10.50, subnet 255.255.255.0 |
| Input assembly | 24 bytes: 4 words per VFD, 2 words for the meter float, status words |
| Output assembly | 8 bytes: 2 words of setpoint and command per VFD |

The assembly instance numbers (for example 100 for input, 101 for output) and the data sizes are defined by the gateway vendor's EDS file or manual, so the values above are examples only.

**PLC-side steps (Rockwell-style engineering environment, general approach):**

1. Import the gateway's EDS file, or add a generic Ethernet module.
2. Enter the gateway's IP address.
3. Enter the input, output, and configuration assembly instance numbers and sizes exactly as documented by the vendor.
4. Set a Requested Packet Interval (RPI) appropriate for the data, for example 20–100 ms, since the RS-485 scan is slower than a fast RPI.
5. Download, go online, and confirm that the connection state is healthy.
6. Monitor the controller tags and compare them with the values read directly from the devices.

**Example: IEC 61131-3 Structured Text Handling of Gateway Data**

This code interprets an input image where words 0–1 hold a 32-bit float (ABCD register order, high word first), word 2 holds a raw count scaled to −50.0…150.0 °C, word 3 holds a status word, and word 4 holds a heartbeat counter. The `UNION` type is supported in CODESYS-based systems. Other platforms use their own instruction, such as the COP (copy) instruction in Studio 5000 or MOVE/type-conversion blocks in TIA Portal, and conversion functions like `DWORD_TO_REAL` may convert by value or by bit pattern depending on the platform. Check your vendor documentation.

```pascal
TYPE U_RealWords :
UNION
    r : REAL;
    w : ARRAY[0..1] OF WORD;
END_UNION
END_TYPE

PROGRAM GatewayData
VAR
    awGwIn      : ARRAY[0..4] OF WORD;   // gateway input image (mapped from the I/O configuration)
    uPower      : U_RealWords;
    rPower      : REAL;                  // engineering value from the float
    iRawTemp    : INT;
    rTemp       : REAL;                  // degrees Celsius
    wLastHB     : WORD;
    bChanged    : BOOL;
    tonStale    : TON;
    bSlave1Ok   : BOOL;
    bGwFault    : BOOL;
END_VAR

// 32-bit float, ABCD register order, on a little-endian target:
// the first register holds the high word, which is stored in w[1].
uPower.w[1] := awGwIn[0];
uPower.w[0] := awGwIn[1];
rPower := uPower.r;

// For CDAB (word swapped) data, swap the assignments:
// uPower.w[0] := awGwIn[0];
// uPower.w[1] := awGwIn[1];

// Scaled integer: 0..10000 maps to -50.0..150.0 degC
iRawTemp := WORD_TO_INT(awGwIn[2]);
rTemp := -50.0 + (INT_TO_REAL(iRawTemp) / 10000.0) * 200.0;

// Status bit 0: slave 1 communication OK
bSlave1Ok := (awGwIn[3] AND 16#0001) <> 0;

// Heartbeat supervision: the counter must change at least every 2 seconds
IF awGwIn[4] <> wLastHB THEN
    wLastHB := awGwIn[4];
    bChanged := TRUE;
ELSE
    bChanged := FALSE;
END_IF
tonStale(IN := NOT bChanged, PT := T#2S);
bGwFault := tonStale.Q;
```

**Output:** If the meter transmits `0x42F6` then `0xE979` and the gateway's float order is ABCD, `rPower` evaluates to approximately 123.456. A raw temperature of 6250 yields `rTemp` = 75.0. If `bGwFault` becomes TRUE, the heartbeat has not advanced for 2 seconds and all values from the gateway should be treated as invalid.

**Example: Software Edge Gateway from Modbus TCP to MQTT (Python)**

This is a minimal illustration of an OT-to-IT gateway. It omits TLS, authentication, buffering, and robust reconnect logic, which a production deployment requires. Library APIs change between releases: the keyword for the Modbus unit ID differs across pymodbus versions (`slave` in many 3.x releases, `device_id` in newer ones), and paho-mqtt 2.x requires a callback API version argument that 1.x does not accept. Check your installed versions.

```python
import json
import struct
import time

from pymodbus.client import ModbusTcpClient
import paho.mqtt.client as mqtt

PLC_HOST = "192.168.10.20"
UNIT_ID = 1
BROKER = "broker.example.local"
TOPIC = "plant1/line2/meter1/telemetry"


def regs_to_float(regs, word_order="CDAB"):
    """Decode two 16-bit registers to an IEEE 754 float."""
    hi, lo = (regs[0], regs[1]) if word_order == "ABCD" else (regs[1], regs[0])
    return struct.unpack(">f", struct.pack(">HH", hi, lo))[0]


modbus = ModbusTcpClient(PLC_HOST, port=502)
mqttc = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
mqttc.connect(BROKER, 1883)
mqttc.loop_start()

while True:
    payload = {"ts": time.time(), "quality": "bad"}
    try:
        if not modbus.connected:
            modbus.connect()
        rr = modbus.read_holding_registers(100, count=2, slave=UNIT_ID)
        if not rr.isError():
            payload["power_kw"] = round(regs_to_float(rr.registers), 3)
            payload["quality"] = "good"
    except Exception as exc:
        payload["error"] = str(exc)
    mqttc.publish(TOPIC, json.dumps(payload), qos=1)
    time.sleep(1.0)
```

**Output:** (one published message)

```text
{"ts": 1763200000.12, "power_kw": 123.456, "quality": "good"}
```

The `quality` field follows the same principle as the PLC-side status bits: the consumer must be able to tell fresh, valid data from failed reads.

### Functional Safety Considerations

- Safety protocols such as PROFIsafe, CIP Safety, and Fail-safe over EtherCAT (FSoE) follow the **black channel principle** (IEC 61784-3). The safety layer adds its own CRC, sequence counter, timeout, and addressing, so the underlying standard network is treated as untrusted.
- Because of this, standard network devices can usually **carry** unmodified safety telegrams, but a standard gateway must **not** be assumed to provide safe protocol translation.
- Converting between two different safety protocols requires a device that is certified for safety and that participates as a safety node on both sides. Verify the safety manual and certificates before using any device in a safety function.
- Keep standard (non-safety) data translation separate from safety communication paths.

### Cybersecurity Considerations

Gateways concentrate access to many devices and often sit at network boundaries, which makes them attractive targets. Many legacy protocols, including Modbus, have no built-in authentication or encryption.

| Risk | Mitigation |
| --- | --- |
| Unauthenticated protocol access (Modbus, EtherNet/IP) | Network segmentation, firewalls with industrial protocol inspection, allow-lists of permitted clients |
| Default or weak credentials on the web interface | Change defaults, use strong unique passwords, restrict management access to an engineering network |
| Unused services enabled (FTP, Telnet, HTTP) | Disable them, and use HTTPS/SSH where supported |
| Outdated firmware | Maintain a patch and firmware management process, and subscribe to vendor security advisories |
| Plain-text OT-to-IT data | Use OPC UA security modes, TLS for MQTT, and certificate management |
| Gateway as a bridge between zones | Treat it as part of a zone/conduit architecture (IEC 62443), and do not rely on it as a firewall unless it is designed and certified as one |

A protocol gateway is not by default a security boundary, because it copies data rather than inspecting or filtering it. Where one-way transfer is required, a dedicated unidirectional gateway (data diode) is a different product class.

### Redundancy and High Availability

- Single gateways are single points of failure. Assess the impact of failure on the process.
- Some gateways provide dual power inputs, dual Ethernet ports for ring topologies (for example, Media Redundancy Protocol), or hot-standby pairs. Support depends on the model.
- Multi-master redundancy on a single RS-485 bus is generally not supported by Modbus RTU. Redundancy there is usually implemented with separate buses or with a dedicated redundant gateway design.
- Redundant PLC architectures (for example, PROFINET S2/R1 system redundancy) require that the gateway explicitly supports them.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| No response from slave | Wrong address, baud, or parity; wiring polarity swapped; missing termination or bias | RS-485 A/B polarity, 120 Ω termination at both bus ends, device settings, bus idle voltage |
| Intermittent timeouts | Electrical noise, long stubs, timeout too short, ground differences | Shielding and grounding, cable routing, response timeout, error counters |
| Values off by a constant offset | 0-based vs. 1-based register addressing | Address convention in both the gateway and the device manual |
| Float values nonsensical | Word or byte order mismatch | Try ABCD, CDAB, BADC, and DCBA |
| Integer values wrong in sign or magnitude | Signed vs. unsigned interpretation, scaling factor missing | Data type definitions, scaling in the device manual |
| PLC connection will not establish | Wrong assembly instance or size, EDS/GSDML mismatch, device name or IP conflict | Vendor documentation, module properties, duplicate IP addresses |
| Data looks valid but is stale | Cached data, downstream device failed, no status monitoring | Status bits, heartbeat counter, gateway diagnostics |
| High latency | Large poll list, many clients queued on the serial bus, retries | Poll configuration, number of Modbus TCP clients, error counters |
| PROFINET device not found | Device name not set, GSDML version mismatch | DCP name assignment, topology, firmware version |

**Useful tools:**

- Gateway diagnostic web page and status LEDs.
- Wireshark for Ethernet-based protocols (Modbus TCP, EtherNet/IP, PROFINET, OPC UA).
- A serial line analyzer or RS-485 sniffer for Modbus RTU and PROFIBUS.
- A Modbus master/slave simulator for isolating a device from the gateway.
- Oscilloscope or bus tester for physical-layer faults.

### Selection Criteria

| Criterion | Questions to ask |
| --- | --- |
| Protocol support | Are both protocols (and the required roles: master/slave, scanner/adapter) supported? Which versions? |
| Data capacity | Are the maximum I/O sizes, number of devices, and number of registers sufficient? |
| Performance | What are the specified poll rates, mapping cycle, and latency? |
| Mapping flexibility | Does it support byte/word swap, scaling, bit extraction, and data type conversion? |
| Configuration tools | Is the tool free, scriptable, and able to export and import configurations? |
| Diagnostics | Are per-device status, error counters, and logging available? |
| Fail-safe behavior | Can hold, zero, or fail-safe values be configured for each failure case? |
| Certifications | Conformance tests (ODVA, PI), safety certification (if needed), UL, ATEX/IECEx, marine approvals |
| Environmental and mechanical | Temperature range, vibration, DIN-rail mounting, power input range, enclosure rating |
| Security | Role-based access, HTTPS, disabled services, signed firmware, support for IEC 62443-4-2 |
| Lifecycle and support | Vendor longevity, firmware update policy, long-term availability, local support |
| Cost of ownership | Licensing, engineering time, spares, training |

### Gateways Compared with Alternatives

| Option | Advantages | Disadvantages |
| --- | --- | --- |
| **Dedicated gateway** | Fast to deploy, no PLC code needed, isolates protocol complexity | Additional hardware, one more device to configure, monitor, and secure |
| **Native PLC communication module or library** (for example, a serial module or a Modbus library in the PLC program) | Direct control, fewer devices, protocol handled in the application | Consumes PLC resources and programming effort, vendor-specific |
| **Replace the device** with one that supports the PLC's native protocol | Cleanest long-term solution | Cost and downtime, possible requalification |
| **Remote I/O** | Native performance for discrete and analog signals | Not applicable when the device is a "smart" device with its own protocol |
| **OPC UA / middleware server** | Vendor-neutral, rich data model, suitable for IT integration | Not usually suitable for deterministic control-level exchange |
| **Native multi-protocol PLC or controller** | Single platform, tight integration | Limited to the protocols the vendor offers |

### Best Practices

- Document the mapping table before configuring, and keep it under revision control with the project files.
- Prefer protocols and devices with native support when a new installation is designed, and use gateways mainly for brownfield integration and special cases.
- Verify every mapped value against the source device's display or software, covering negative numbers, end-of-range values, and floats.
- Include status and heartbeat information in every mapping and handle it in the PLC program.
- Define and test failure behavior, including cable removal, device power-off, and gateway reboot.
- Keep serial wiring practices strict: shielded twisted pair, daisy-chain topology, termination at both ends, consistent grounding.
- Separate management and process traffic where possible, and restrict the gateway's network exposure.
- Back up the gateway configuration after commissioning and store the firmware version used.
- Measure real end-to-end latency during commissioning instead of relying on datasheet values.

### Commissioning Checklist

1. Confirm both protocols' parameters (addresses, baud rates, IP addresses, device names).
2. Verify physical wiring, termination, and shielding.
3. Test each downstream device individually (for example, with a simulator or master tool).
4. Configure the gateway and verify the downstream polling statistics.
5. Import the gateway description file into the PLC project and configure the connection.
6. Compare all mapped values on the PLC with the source values.
7. Test write paths (setpoints and commands) with the process in a safe state.
8. Simulate failures and verify status bits and fail-safe behavior.
9. Record latency, poll times, and error counters under normal load.
10. Save the configuration and document the final settings.

**Key Points**

- A protocol gateway translates application-layer data and services between networks, unlike repeaters, bridges, and routers that do not interpret application semantics.
- Most gateways use a cached process image between two independent protocol stacks, which decouples the two sides but adds latency and breaks strict determinism.
- Mapping details such as register offset conventions, data types, byte and word order, and scaling cause most commissioning errors.
- Timing must be calculated, especially for serial buses where the bus scan time grows with every device and register.
- Always supervise gateway health with status bits and a heartbeat, and define the safe behavior for communication loss.
- Standard gateways are not safety devices and are not security boundaries unless explicitly designed, certified, and configured as such.
- Gateways are a practical way to integrate legacy equipment and OT-to-IT data flows, but native protocol support is preferable in new designs where feasible.

**Conclusion**

Protocol gateways and converters allow PLC systems to integrate equipment from different eras, vendors, and protocol families. A successful gateway design depends on understanding both protocols' data models, planning the mapping and timing quantitatively, handling failures explicitly, and treating the gateway as a component that must be secured and maintained. Careful documentation and structured commissioning turn a gateway from a source of subtle bugs into a reliable integration element.

**Related Topics**

- Modbus RTU and Modbus TCP data model and function codes in detail
- PROFIBUS DP and PROFINET IO device configuration (GSD, GSDML, device naming)
- EtherNet/IP and CIP assemblies, EDS files, and RPI tuning
- EtherCAT and CANopen object dictionaries and PDO mapping
- IO-Link master configuration and ISDU parameter access
- HART and HART-IP integration
- OPC UA information modeling, security modes, and OPC UA FX
- MQTT and Sparkplug B for OT-to-IT data publishing
- Edge computing architectures for industrial data collection
- Functional safety communication (PROFIsafe, CIP Safety, FSoE) and the black channel principle
- IEC 62443 zones, conduits, and industrial network security
- Industrial network diagnostics with Wireshark and serial analyzers
- Time-Sensitive Networking (TSN) and Advanced Physical Layer (APL)