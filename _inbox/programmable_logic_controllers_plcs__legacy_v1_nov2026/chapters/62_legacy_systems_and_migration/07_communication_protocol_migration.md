## Communication Protocol Migration


### Overview

**Communication protocol migration** is the planned transition of data exchange between PLCs, remote I/O, drives, instruments, HMI/SCADA systems, and enterprise systems from legacy networks and protocols (serial links, proprietary fieldbuses, early vendor-specific networks) to modern, typically Ethernet-based, architectures.

Protocol migration is more than swapping cables or modules. A protocol defines **addressing, data representation, timing, error handling, diagnostics, and security properties**. Changing it changes the behavior of the control system, even when the application logic is untouched.

**Key Points**

- Protocol migration touches four layers at once: the **physical layer** (cabling, connectors, electrical standard), the **data link and network layer** (framing, addressing, topology), the **application layer** (data model, services, object structure), and the **operational layer** (diagnostics, security, procedures).
- Legacy networks are usually **master/slave or token-based, polled, and low bandwidth**. Modern industrial Ethernet is **switched, full duplex, and supports producer/consumer or publish/subscribe** exchange, so timing and determinism characteristics change.
- The main migration patterns are **direct replacement, gateway or bridge coexistence, protocol conversion at the device, and layered architectures** where fieldbus and information-level protocols are separated.
- **Data semantics** (byte order, word size, scaling, signed versus unsigned interpretation, bit numbering, string format) cause most silent errors.
- **Safety communication** (for example black-channel safety protocols) must be treated as a new validated design, not as a transparent substitution.
- Protocol features, device support, and performance figures vary by vendor, firmware, and configuration. Verify against current device documentation and protocol specifications.

### Why Migrate

| Driver | Description |
| --- | --- |
| Obsolescence | Legacy network cards, scanners, and gateways are discontinued or hard to source |
| Bandwidth and capacity | Legacy buses have low data rates and node limits |
| Integration | Need to connect to MES, historians, cloud, or analytics through standard interfaces |
| Diagnostics | Modern protocols expose richer device and network diagnostics |
| Cabling and cost | Standard Ethernet cabling and switches replace specialized media |
| Cybersecurity | Legacy protocols typically lack authentication and encryption |
| Skills | Fewer engineers and tools support legacy networks |
| Controller migration | New controllers may not support the old network at all |

### Protocol Landscape

The table groups protocols by role. Names and capabilities are given as orientation, and exact feature sets depend on the specific implementation.

| Category | Examples | Typical characteristics |
| --- | --- | --- |
| Legacy serial | Modbus RTU (RS-485), Modbus ASCII, DF1 (RS-232), vendor point-to-point serial | Master/slave polling, low speed, simple data model, no security |
| Legacy proprietary networks | Early remote I/O networks, token-passing vendor networks | Vendor-specific, fixed node limits, specialized media and terminators |
| Classic fieldbuses | PROFIBUS DP/PA, DeviceNet, CC-Link, CANopen, INTERBUS | Cyclic I/O exchange, deterministic, device profiles, configuration files |
| Industrial Ethernet (real-time) | PROFINET, EtherNet/IP, EtherCAT, POWERLINK, CC-Link IE, SERCOS III, Modbus TCP | Switched Ethernet, higher bandwidth, varying determinism mechanisms |
| Information level | OPC UA, MQTT, REST/HTTP, database connectors | Vendor-neutral data modeling, IT/OT integration |
| Safety communication | PROFIsafe, CIP Safety, FSoE (FailSafe over EtherCAT), others | Black-channel safety layers on top of a standard transport |

### Layered View of What Changes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Protocol Layers Affected by Migration (svg_diagram)">
<title>Protocol Layers Affected by Migration (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" stroke="#999999" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Protocol Layers Affected by Migration (svg_diagram)</text>
<text x="170" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Legacy</text>
<text x="590" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Modern</text>
<rect x="40" y="75" width="260" height="55" rx="6" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="170" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Operational</text>
<text x="170" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Node switches, vendor tools</text>
<rect x="460" y="75" width="260" height="55" rx="6" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="590" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Operational</text>
<text x="590" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">IP plan, device names, security</text>
<rect x="40" y="140" width="260" height="55" rx="6" fill="#eaf6ea" stroke="#3a7d3a" />
<text x="170" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Application</text>
<text x="170" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Register or file addresses</text>
<rect x="460" y="140" width="260" height="55" rx="6" fill="#eaf6ea" stroke="#3a7d3a" />
<text x="590" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Application</text>
<text x="590" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Tags, objects, structured types</text>
<rect x="40" y="205" width="260" height="55" rx="6" fill="#fdf1e3" stroke="#a8641a" />
<text x="170" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Data Link / Network</text>
<text x="170" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Polling, token, node numbers</text>
<rect x="460" y="205" width="260" height="55" rx="6" fill="#fdf1e3" stroke="#a8641a" />
<text x="590" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Data Link / Network</text>
<text x="590" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Switched Ethernet, IP, VLANs</text>
<rect x="40" y="270" width="260" height="55" rx="6" fill="#e6e0f5" stroke="#5b3f9e" />
<text x="170" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Physical</text>
<text x="170" y="311" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Twisted pair bus, terminators</text>
<rect x="460" y="270" width="260" height="55" rx="6" fill="#e6e0f5" stroke="#5b3f9e" />
<text x="590" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Physical</text>
<text x="590" y="311" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Industrial Ethernet cabling</text>
<line x1="302" y1="160" x2="458" y2="160" stroke="#333333" stroke-width="2" marker-end="url(#plArrow)" />
<text x="380" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Every layer changes: cabling, addressing, data model, timing, and operating procedures</text>
<text x="380" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Application logic can be unchanged and still behave differently</text>
</svg>

### Migration Patterns

| Pattern | Description | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- | --- |
| Direct replacement | Replace network and all attached devices with a new protocol at once | Clean architecture, no gateways | Needs all devices to support the new protocol, large outage | Small systems, full rebuild |
| Gateway coexistence | Gateways translate between legacy and new networks during transition | Phased migration, retains legacy devices | Added latency, failure point, security exposure, mapping effort | Phased projects, mixed fleets |
| Scanner or bridge module | New controller reads legacy network devices through a dedicated module | Controller modernized without touching field devices | Depends on module availability, performance limits | Controller-first migration |
| Device-level conversion | Replace a legacy communication card in the device with a new-protocol card or option module | Device logic retained, network modernized | Device must offer such a card; firmware compatibility | Drives, instruments, third-party equipment |
| Protocol server or concentrator | Central OPC or data server aggregates legacy data for modern clients | Fast IT/OT connectivity | Not suited to deterministic control exchange | Monitoring and data collection |
| Layered architecture | Real-time control protocol at the cell level, information protocol above | Separation of concerns, scalable | Requires careful design of boundaries | Plant-wide redesign |

```mermaid
flowchart TD
    A["Legacy network inventory"] --> B{"Do all devices have new-protocol options?"}
    B -->|Yes| C["Direct replacement of network and devices"]
    B -->|No| D{"Is the exchange control-critical or deterministic?"}
    D -->|Yes| E["Device-level conversion, or gateway with verified timing"]
    D -->|No, monitoring only| F["Protocol server or data concentrator"]
    C --> G["Design addressing, timing, security"]
    E --> G
    F --> G
    G --> H["Test on bench, then phased or cold cutover"]
```

### Discovery and Inventory

A reliable migration starts with an accurate picture of what talks to what.

**Network inventory table (template)**

| Field | Description |
| --- | --- |
| Device and location | Tag, panel, physical location |
| Protocol and version | For example Modbus RTU, 19200 baud, even parity |
| Node or address | Station number, slave ID, node address |
| Role | Master, slave, producer, consumer, router |
| Data exchanged | Variables, direction, update rate |
| Consumers | Which controllers, HMIs, historians use the data |
| Physical media | Cable type, length, terminations, repeaters |
| Firmware and options | Device firmware, available communication options |
| Criticality | Control, interlock, monitoring, convenience |
| Replacement path | New card, gateway, or replace device |

**Discovery methods**

- Read the configuration from controllers, scanners, and gateways.
- Inspect message instructions and communication-driver configuration in controller programs.
- Review HMI/SCADA driver and tag databases, which often hold the most complete list of external consumers.
- Walk the network physically to record cabling, termination, and DIP switch settings.
- Use authorized, passive network capture where available (for example a mirrored switch port) to identify actual traffic. On serial buses, a protocol analyzer or serial tap serves the same purpose.
- Interview operators and maintenance staff about informal or occasional links (laptops, handhelds, barcode readers, scales).

**Hidden consumers** are a major risk. A tag that no ladder rung reads may still be consumed by an HMI, a historian, or a third-party system.

### Data Mapping

#### Address and data-model translation

Legacy protocols typically expose flat register or file spaces. Modern protocols often expose named, structured data. A mapping table links the two.

| Legacy item (illustrative) | Modern item (illustrative) | Notes |
| --- | --- | --- |
| Modbus holding register 40001 | Named tag or structure member | Modbus uses 1-based "reference" notation versus 0-based protocol addressing in many implementations |
| File-based address `N7:10` | Tag array element `N7[10]` | Data type width may change |
| Remote I/O rack and slot address | Module-defined I/O tag or IO-device submodule | Configured through hardware catalog |
| Device parameter via serial command | Explicit message, parameter object, or cyclic assembly | Cyclic versus acyclic access |
| Bit within a word | Bit member of a structure | Bit numbering conventions vary |

**Modbus addressing caution.** Many documents use "reference numbers" such as 40001 for the first holding register, while the protocol data unit carries a zero-based address (0). Mixing the conventions is a common cause of off-by-one errors, so confirm which convention each tool uses.

#### Word, byte, and bit ordering

A 32-bit value stored in two 16-bit registers can be arranged in four common ways, depending on word order and byte order:

| Arrangement | Register 1 | Register 2 | Notes |
| --- | --- | --- | --- |
| Big-endian (ABCD) | high word | low word | Widely used in Modbus devices |
| Word-swapped (CDAB) | low word | high word | Common in many devices |
| Byte-swapped (BADC) | bytes swapped inside each word |  | Less common |
| Little-endian (DCBA) | fully reversed |  | Less common |

For a 32-bit floating-point number the value follows the IEEE 754 single-precision format, which has a sign bit, 8 exponent bits, and 23 fraction bits:

$$x = (-1)^{s} \times 2^{(e-127)} \times \left(1 + \frac{f}{2^{23}}\right)$$

where $s$ is the sign bit, $e$ is the exponent field, and $f$ is the fraction field.

**Example**

The float value $100.0$ is encoded as hexadecimal `42C80000`. In big-endian word order, register 1 holds `0x42C8` and register 2 holds `0x0000`. A device using word-swapped order sends `0x0000` first and `0x42C8` second. A reader that assumes the wrong order interprets the pair `0x0000, 0x42C8` as `0x000042C8`, which as a float is a tiny denormal value of roughly $2.3\times10^{-41}$ (not meaningful as a process value). Always verify order with a known test value.

#### Scaling and units

Registers often carry **scaled integers** rather than floats, for example temperature in tenths of a degree:

$$EU = \frac{raw}{S} + O$$

where $S$ is the scale divisor and $O$ is an offset. A temperature register of $2375$ with $S=10$ and $O=0$ represents $237.5$ degrees. Migrating to a protocol that carries floats natively requires deciding where the conversion happens (at the device, gateway, or controller) and documenting it once. Duplicate conversion in two places is a common defect.

#### Signed versus unsigned

A 16-bit register value $0\text{x}FF38$ is $65336$ unsigned and $-200$ signed (two's complement). Confirm the interpretation for every register, especially for values that can be negative (temperatures, positions, error terms).

#### Strings and structured data

Check text encoding, string length conventions (fixed length, length-prefixed, null-terminated), and padding. Structured types in modern controllers may have alignment and padding rules that differ from packed legacy arrays.

### Timing and Determinism

Legacy and modern networks use different timing mechanisms, and the effects show up in control behavior.

| Mechanism | Description | Consideration |
| --- | --- | --- |
| Master/slave polling | Master queries each node in turn | Update time grows with node count and slow devices |
| Token passing | Nodes pass a token to gain transmit rights | Token rotation time depends on node count |
| Cyclic producer/consumer | Devices publish data at configured intervals | Interval is configured per connection |
| Time-scheduled or isochronous | Transmission slots are scheduled | Needs network-wide time synchronization and compatible hardware |
| Event or report-by-exception | Data sent on change | Lower traffic, but loss detection needs a heartbeat |

#### Polling cycle time

For a polled serial network with $N$ slaves, each exchange sends a request of $B_{req}$ bits and receives a response of $B_{resp}$ bits at line rate $R$ (bits per second), plus a turnaround time $t_{turn}$ and a frame gap $t_{gap}$ per transaction. The cycle time is approximately:

$$T_{cycle} \approx \sum_{i=1}^{N}\left(\frac{B_{req,i} + B_{resp,i}}{R} + t_{turn,i} + t_{gap,i}\right)$$

**Example** (hypothetical): 10 slaves on RS-485 at $19200$ bit/s. Each Modbus RTU read of 10 registers has a request of 8 bytes and a response of 25 bytes. At 11 bits per byte, that is $(8+25)\times 11 = 363$ bits. Transfer time per slave is $363/19200 \approx 18.9$ ms. With $t_{turn}+t_{gap} \approx 10$ ms per slave, each transaction is about $28.9$ ms, so:

$$T_{cycle} \approx 10 \times 28.9 \approx 289 \text{ ms}$$

Process data on that bus is refreshed roughly every $0.29$ s per slave. Moving to a cyclic Ethernet connection with a $10$ ms packet interval changes this by more than an order of magnitude, which can expose logic that implicitly relied on slow updates (for example, edge detection or counters tuned to the old rate).

#### Ethernet connection timing

For a cyclic I/O connection with requested packet interval $RPI$, the end-to-end response of an input-to-output chain is bounded approximately by:

$$T_{response} \lesssim T_{filter} + RPI_{in} + T_{scan} + RPI_{out} + T_{out}$$

where $T_{filter}$ is the input filter time, $T_{scan}$ is the controller scan or task period, and $T_{out}$ is output module delay. Exact bounds depend on the platform's update model and configuration. Treat this as a planning estimate and confirm with measurement.

#### Connection loss supervision

Cyclic connections commonly use a **watchdog** that declares a connection failed after a number of missed packets. A typical design relationship is:

$$T_{timeout} = k \times RPI$$

where $k$ is a multiplier (commonly configurable). A larger $k$ tolerates network disturbances but delays fault detection, and a smaller $k$ detects faults quickly but risks nuisance trips. The chosen value must be matched to the process's tolerance for stale data and the configured output behavior on loss of communication (hold last state, go to a safe default, or trip).

#### Bandwidth estimate

For a network segment, estimate utilization from packet size, rate, and the number of connections:

$$U = \frac{\sum_{j} (S_j + O_h) \times 8 \times f_j}{B_{link}} \times 100\%$$

where $S_j$ is payload size in bytes for connection $j$, $O_h$ is per-packet overhead in bytes (Ethernet, IP, UDP, and protocol headers), $f_j$ is the packet rate in packets per second, and $B_{link}$ is link speed in bits per second.

**Example** (hypothetical): 40 connections, each with 32 bytes payload and 70 bytes overhead, sent at 100 packets per second on a 100 Mbit/s link:

$$U = \frac{40 \times (32+70) \times 8 \times 100}{100\times10^{6}} \times 100\% = \frac{3{,}264{,}000}{10^{8}} \times 100\% \approx 3.3\%$$

This is well within capacity. Real designs must also account for multicast behavior, diagnostic traffic, and switch capability, and many designs target conservative utilization limits.

### Network Architecture Design

#### Topology

| Topology | Description | Considerations |
| --- | --- | --- |
| Star | Devices connect to a central switch | Simple and robust. The switch is a single point of failure unless redundant |
| Line (daisy chain) | Devices with built-in switches connect in series | Low cabling cost. A failed device or cable can split the chain |
| Ring | Redundant path with ring management protocols | Fast recovery with supported protocols, and needs compatible devices |
| Tree (hierarchical) | Core, distribution, and access switches | Scales across a plant, needs planning for latency and segmentation |

Ring recovery protocols (such as media redundancy protocols and device-level ring variants) are vendor- and protocol-specific. Recovery times vary by implementation and configuration, so verify against the specific device documentation.

#### Addressing plan

Define an addressing plan before purchasing or configuring devices:

1. **Zones and subnets.** Separate cell or machine networks from plant-level networks.
2. **IP ranges and conventions.** Assign ranges by function or location, document reserved ranges, and avoid conflicts with the corporate network.
3. **Device naming.** Some protocols identify devices by name as well as address. Use a consistent naming convention.
4. **VLANs.** Use VLANs for traffic separation where managed switches are available.
5. **Address assignment method.** Static addressing is common for control devices. If using DHCP-like mechanisms, use reservations and controlled processes.
6. **Documentation.** Maintain one authoritative address register.

#### Segmentation and security

Segment the control network into zones and conduits and control traffic between them, consistent with IEC 62443 concepts. Basic practices:

- Place control devices in dedicated zones behind firewalls or controlled routers.
- Disable unused ports, services, and protocols on controllers and switches.
- Use managed switches with port security, and set up access control and logging.
- Prefer protocol variants and services with authentication and encryption where available (for example secured profiles of OPC UA and MQTT), and be aware that many real-time industrial Ethernet protocols have limited or no built-in security.
- Treat temporary migration links (gateways, laptops, vendor remote access) as security-relevant, and remove them after use.

### Gateways and Protocol Conversion

#### Gateway design principles

| Principle | Rationale |
| --- | --- |
| Document each mapped item | Source, destination, data type, scaling, update rate, direction |
| One writer per data item | Avoid contention and unpredictable results |
| Define behavior on communication loss | Hold, default, or flag as bad quality, and test it |
| Keep interlocks off best-effort paths | Safety and equipment-protection logic should use deterministic paths |
| Monitor gateway health | Heartbeat counters, diagnostics, and alarms for stale data |
| Plan removal | Each gateway needs a retirement task and date |

**Latency of a gateway path**

A polled legacy network behind a gateway adds the legacy poll time and the gateway's processing and exchange interval:

$$T_{path} \approx T_{poll,legacy} + T_{gw} + RPI_{new} + T_{scan}$$

**Example** (hypothetical): legacy poll cycle $290$ ms, gateway internal processing and mapping $20$ ms, new cyclic interval $20$ ms, controller task period $10$ ms gives $T_{path} \approx 340$ ms. The worst case can be larger, because these stages are not synchronized and each adds up to a full cycle of jitter.

#### Stale data detection

A gateway or bridge can keep presenting the **last good value** after the legacy link has failed, which hides faults. Add a heartbeat or a quality indicator:

- A counter that the gateway increments on each successful legacy exchange.
- Logic in the controller that declares the data stale if the counter does not change within a timeout.

**Example**

The following Structured Text (IEC 61131-3) function block pattern detects stale data from a gateway counter. It is a teaching sketch, and timing values need tuning to the real exchange rate.

```iecst
FUNCTION_BLOCK FB_StaleDetect
VAR_INPUT
    Heartbeat  : UINT;        (* counter incremented by gateway on each good exchange *)
    Timeout    : TIME := T#2s;
END_VAR
VAR_OUTPUT
    DataValid  : BOOL;
END_VAR
VAR
    LastValue  : UINT;
    Watchdog   : TON;
    Changed    : BOOL;
END_VAR

Changed := (Heartbeat <> LastValue);
LastValue := Heartbeat;

(* Restart the timer whenever the counter moves; expire if it stalls *)
Watchdog(IN := NOT Changed, PT := Timeout);

DataValid := NOT Watchdog.Q;
END_FUNCTION_BLOCK
```

The `TON` input is true only while the counter is unchanged, so its elapsed time is reset each time the heartbeat moves. The function block must be called every scan, and `DataValid` must feed alarming and, where appropriate, fail-safe logic.

### Protocol-Specific Migration Notes

The notes below are orientation points. Details vary by device, vendor, and firmware.

| Legacy protocol | Typical migration target | Considerations |
| --- | --- | --- |
| Modbus RTU (serial) | Modbus TCP, EtherNet/IP, PROFINET, or OPC UA via gateway | Keep register maps, confirm byte and word order, adapt for different timing, replace serial gateway or card in the device where available |
| Modbus ASCII | Modbus RTU or Modbus TCP | Framing differs, convert at the gateway |
| DF1 or similar vendor serial | Ethernet-based message services or gateways | Message instruction conversion, address mapping, file-based versus tag-based access |
| PROFIBUS DP | PROFINET | Device GSD to GSDML description change, gateway or proxy for PROFIBUS devices, address versus device-name model |
| PROFIBUS PA | Via DP/PA coupler and PROFINET proxy, or replace instruments | Instrument support varies |
| DeviceNet | EtherNet/IP | Gateways or linking devices exist for coexistence. Assembly and parameter object mapping is needed |
| CC-Link | CC-Link IE | Station and device mapping changes |
| CANopen | EtherCAT (CANopen over EtherCAT) or CANopen gateways | Object dictionary can often be preserved |
| Legacy proprietary remote I/O | Vendor-recommended Ethernet remote I/O or conversion adapters | Often hardware-specific, rack and slot addressing changes to tag-based modules |
| OPC Classic (COM/DCOM) | OPC UA | DCOM configuration complexity and security problems are eliminated, use wrappers or gateways during transition |
| Proprietary SCADA drivers | Standard OPC UA or vendor-supported drivers | Re-map tag databases |

#### Fieldbus-to-Ethernet device identity changes

Classic fieldbus devices are identified by numeric station address. Many Ethernet protocols use **device names, IP addresses, and MAC addresses** and sometimes electronic data sheets (device description files). The identity model must be planned, including how a replacement device obtains its identity (for example name assignment by neighbor detection or stored configuration) so that field replacement in the plant is quick and safe.

### Serial Migration Example: Modbus RTU to Modbus TCP

**Example**

A water treatment skid has eight power meters on an RS-485 Modbus RTU line, polled by a legacy PLC with a serial module. The new controller has no serial module, and the plant wants Ethernet connectivity.

**Option A: Serial-to-Ethernet gateway**

A gateway sits on the RS-485 line and exposes the meters on Modbus TCP, using either one IP address per slave or one IP with a unit identifier per slave.

**Option B: Replace communication option in devices**

If the meters offer an Ethernet option card, replace it and remove the serial line.

**Mapping table (excerpt)**

| Meter | Slave ID (RTU) | TCP unit ID | Register | Content | Type | Scaling |
| --- | --- | --- | --- | --- | --- | --- |
| Meter 1 | 1 | 1 | 40001-40002 | Active power | FLOAT32 (CDAB word order) | 1.0 kW |
| Meter 1 | 1 | 1 | 40003 | Frequency | UINT16 | 0.01 Hz |
| Meter 1 | 1 | 1 | 40004 | Power factor | INT16 | 0.001 |

**Frame comparison**

A Modbus RTU request to read two holding registers starting at address 0 from slave 1 contains the slave ID, function code `0x03`, start address, quantity, and a CRC-16. Modbus TCP replaces the CRC and slave-ID framing with a 7-byte MBAP header (transaction ID, protocol ID, length, unit ID) and relies on the TCP and Ethernet checksums.

```text
RTU : 01 03 00 00 00 02 C4 0B
TCP : 00 01 00 00 00 06 01 03 00 00 00 02
|---- MBAP ----| |------- PDU -------|
```

**Reading the result**

- The PDU (function code `03`, address `0000`, quantity `0002`) is identical in both frames.
- RTU adds the slave address at the front and a CRC at the end.
- TCP adds the MBAP header, with unit ID (here `01`) carrying the slave ID role.

#### Test client script

The following Python script reads registers via Modbus TCP using only the standard library. It is a teaching aid for bench verification and decodes a 32-bit float with a configurable word order, which is the kind of check needed to settle byte-order questions. Run it only against devices you are authorized to test, ideally on an isolated bench network.

```python
#!/usr/bin/env python3
"""Minimal Modbus TCP read-holding-registers client with float decoding.

Usage: python3 mbtest.py HOST UNIT_ID START COUNT [ABCD|CDAB]
Read-only (function code 0x03). Intended for bench verification.
"""
import socket
import struct
import sys


def read_holding(host, unit, start, count, port=502, timeout=2.0):
    # MBAP: transaction id, protocol id (0), length (unit+PDU = 6), unit id
    pdu = struct.pack(">BHH", 0x03, start, count)
    mbap = struct.pack(">HHHB", 1, 0, len(pdu) + 1, unit)
    with socket.create_connection((host, port), timeout=timeout) as s:
        s.sendall(mbap + pdu)
        hdr = s.recv(7)
        if len(hdr) < 7:
            raise IOError("short MBAP header")
        _, _, length, _ = struct.unpack(">HHHB", hdr)
        body = b""
        while len(body) < length - 1:
            chunk = s.recv(length - 1 - len(body))
            if not chunk:
                raise IOError("connection closed")
            body += chunk
    if body[0] & 0x80:
        raise IOError(f"Modbus exception code {body[1]}")
    nbytes = body[1]
    return list(struct.unpack(f">{nbytes // 2}H", body[2:2 + nbytes]))


def to_float(regs, order="ABCD"):
    hi, lo = (regs[0], regs[1]) if order == "ABCD" else (regs[1], regs[0])
    return struct.unpack(">f", struct.pack(">HH", hi, lo))[0]


if __name__ == "__main__":
    host, unit, start, count = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
    order = sys.argv[5] if len(sys.argv) > 5 else "ABCD"
    regs = read_holding(host, unit, start, count)
    print("Raw registers :", [f"0x{r:04X}" for r in regs])
    print("Unsigned      :", regs)
    print("Signed        :", [r - 65536 if r > 32767 else r for r in regs])
    if len(regs) >= 2:
        print(f"Float ({order})   : {to_float(regs, order):.4f}")
```

**Output** (illustrative, with a device returning the float 100.0 in CDAB word order)

```text
$ python3 mbtest.py 192.168.10.21 1 0 2 CDAB
Raw registers : ['0x0000', '0x42C8']
Unsigned      : [0, 17096]
Signed        : [0, 17096]
Float (CDAB)   : 100.0000
```

Using `ABCD` on the same registers would decode the value incorrectly, which demonstrates why a known test value from the device display should be used to confirm word order before building the mapping.

### Fieldbus Example: PROFIBUS DP to PROFINET

**Example**

A packaging line has a PROFIBUS DP network with a mix of drives, remote I/O, and a barcode reader. The new controller supports PROFINET only.

**Design decisions**

| Item | Decision |
| --- | --- |
| Drives | Replace PROFIBUS option cards with PROFINET option cards where offered, preserving drive parameter sets |
| Remote I/O | Replace with PROFINET I/O stations, or retain behind a PROFIBUS-to-PROFINET proxy device during the transition |
| Barcode reader | Keep on PROFIBUS behind a proxy until replacement can be scheduled |
| Configuration files | Replace GSD files with GSDML files for the new devices |
| Addressing | Assign device names and IP addresses per the addressing plan, since station numbers no longer identify devices |
| Process data | Preserve the module and submodule order so that the cyclic data layout matches the logic expectations, or remap deliberately |
| Update time | Configure send clock and reduction ratio to match or exceed legacy update times |
| Diagnostics | Migrate diagnostic alarms to the new protocol's alarm mechanisms |

**Verification** includes comparing cyclic data content bit by bit against the legacy layout, testing device replacement (swap a device and confirm it receives its identity), and verifying behavior on network interruptions.

### Migration of Controller-to-Controller Communication

Messaging between controllers is a frequent hidden dependency. Legacy programs often use message instructions with fixed addresses, while newer controllers use produced and consumed tags or named data exchange.

| Concern | Approach |
| --- | --- |
| Message instruction conversion | Replace with the target platform's messaging or produced/consumed mechanism |
| Data layout | Define a shared structure (data type) with explicit field order and size on both sides |
| Update behavior | Decide whether data is cyclic, event-triggered, or on request, and handle loss of communication |
| Handshake logic | Re-verify request/acknowledge sequences against the new timing |
| Version management | Version the shared data structure so changes are coordinated between controllers |

A **versioned interface structure** helps keep two controllers synchronized during phased migration:

```iecst
TYPE ST_Interface_V1 :
STRUCT
    Version      : UINT := 1;      (* interface layout version *)
    Heartbeat    : UINT;           (* incremented every 100 ms by the writer *)
    Cmd_Start    : BOOL;
    Cmd_Stop     : BOOL;
    Status_Run   : BOOL;
    Status_Fault : BOOL;
    Setpoint     : REAL;           (* engineering units *)
    ProcessValue : REAL;           (* engineering units *)
END_STRUCT
END_TYPE
```

Each side checks the `Version` field on connection and the `Heartbeat` for freshness. A mismatch raises an alarm and puts the interface in a defined safe state.

### HMI, SCADA, and Historian Migration

Communication migration affects every client that reads or writes controller data.

- **Driver replacement.** Move HMI and SCADA drivers from legacy protocols to the new protocol or to OPC UA.
- **Tag re-mapping.** Rebuild or script the mapping from legacy addresses to new tag paths. Keep a cross-reference.
- **Update rates and subscriptions.** Re-tune scan groups, subscription intervals, and polling rates for the new protocol, since excessive request rates can overload controllers.
- **Data quality and timestamps.** Verify how the new interface reports quality and timestamps, and how the historian handles gaps.
- **Alarm continuity.** Verify alarm states and acknowledgments across the change, and retain historical records as required by quality or regulatory rules.
- **Write paths.** Identify every client that writes to the controller and apply access control and a single-writer rule for each tag.

### Safety Communication

Safety-related communication (e-stop signals, safety I/O, safe drive functions) is normally carried on a **black channel**: a certified safety protocol layer is added on top of a standard transport, with its own addressing, sequence counters, time-outs, and cyclic redundancy checks, so that transport faults are detected by the safety layer.

- Treat any change of safety communication as a **new design** subject to the applicable functional safety standards and organizational procedures (for example IEC 61508 and sector standards, or machinery standards such as ISO 13849-1 and IEC 62061).
- Update the safety requirement specification and verify response times, which must account for the new network's delays and watchdog settings.
- Safety protocols impose rules on device addressing and configuration (for example unique safety addresses and network identifiers), and misconfiguration can disable or invalidate safety functions.
- Re-validate every safety function after migration, and retain independent review as required.
- Do not use a standard (non-safety) gateway to carry safety signals.

### Testing and Verification

| Test stage | Purpose |
| --- | --- |
| Bench integration test | Verify connectivity, addressing, and data exchange with real devices on an isolated network |
| Data mapping verification | Compare every mapped value against a known source (device display, injected value) for type, scaling, byte order |
| Timing measurement | Measure actual update times and jitter, compare with design values |
| Fault injection | Disconnect cables, power-cycle devices, and flood traffic (on a bench) to verify loss-of-communication behavior |
| Load test | Verify performance under peak traffic, including diagnostics and HMI polling |
| Device replacement test | Swap a device and confirm fast, safe re-identification and reconnection |
| Security review | Verify segmentation, open ports, access control, and remote access paths |
| Site acceptance test | Verify the integrated system, including HMI, historian, and external interfaces |
| Soak period | Observe for stability over an extended period |

**Mapping verification table (example)**

| Signal | Source value | Expected raw | Observed at new tag | Result |
| --- | --- | --- | --- | --- |
| Motor speed | 1480 rpm | 14800 (scale 0.1) | 1480.0 | Pass |
| Valve position | 37.5 % | 375 | 3.75 | Fail, scaling divisor applied twice |
| Alarm word bit 3 | Set | 0x0008 | Bit 4 set | Fail, bit numbering off by one |

Each failure should be traced to its cause (duplicate scaling, one-based versus zero-based bit numbering) and fixed in the mapping source, not patched locally.

#### Mapping check script

The following Python script compares expected and observed values from a CSV, with tolerance, and flags probable cause patterns (a ratio near 10, 100, or 1000, which suggests a scaling error).

```python
#!/usr/bin/env python3
"""Compare expected vs observed signal values and hint at likely mapping errors.

CSV columns: signal,expected,observed,tolerance_pct
"""
import csv
import math
import sys


def hint(expected, observed):
    if observed == 0 or expected == 0:
        return "zero value, check offset or missing mapping"
    ratio = expected / observed
    for p in (10, 100, 1000):
        for r in (p, 1 / p):
            if math.isclose(ratio, r, rel_tol=0.02):
                return f"ratio ~{r:g}, likely scaling error"
    if math.isclose(expected, -observed, rel_tol=0.02):
        return "sign flip, check signed/unsigned interpretation"
    return "unclassified, check byte order, bit numbering, addressing"


def main(path):
    failures = 0
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            exp, obs = float(row["expected"]), float(row["observed"])
            tol = float(row["tolerance_pct"]) / 100.0
            ok = abs(exp - obs) <= tol * max(abs(exp), 1e-12)
            status = "PASS" if ok else "FAIL"
            line = f"{status}  {row['signal']}: expected {exp}, observed {obs}"
            if not ok:
                failures += 1
                line += f"  -> {hint(exp, obs)}"
            print(line)
    print(f"\n{failures} failure(s)")
    sys.exit(1 if failures else 0)


if __name__ == "__main__":
    main(sys.argv[1])
```

**Output**

```text
PASS  Motor_Speed: expected 1480.0, observed 1480.0
FAIL  Valve_Position: expected 37.5, observed 3.75  -> ratio ~10, likely scaling error
PASS  Tank_Level: expected 2.5, observed 2.5

1 failure(s)
```

### Migration Workflow

```mermaid
flowchart LR
    A["Inventory networks, devices, consumers"] --> B["Select pattern per segment"]
    B --> C["Design: topology, addressing, security, timing"]
    C --> D["Build data map and gateway specs"]
    D --> E["Bench test with real devices"]
    E --> F["Pilot segment cutover"]
    F --> G{"Acceptance criteria met?"}
    G -->|Yes| H["Roll out remaining segments"]
    G -->|No| I["Fix mapping, timing, or design"]
    I --> E
    H --> J["Remove gateways and legacy media"]
    J --> K["Update documentation and training"]
```

**Step details**

1. **Inventory.** Build the network and consumer register, including informal links.
2. **Select a pattern** for each segment. A single plant often needs several (direct replacement for new equipment, gateways for stable legacy devices).
3. **Design** topology, addressing, segmentation, and timing budgets, and include spare capacity.
4. **Build the data map** and gateway specifications, including data types, scaling, and loss-of-communication behavior.
5. **Bench test** with real devices, including fault injection and device replacement.
6. **Pilot** a low-criticality segment and capture lessons.
7. **Roll out** remaining segments in a planned order, keeping the legacy path available for rollback until acceptance.
8. **Remove temporary gateways and legacy media** as tracked tasks. Unremoved gateways persist as obsolescence and security liabilities.
9. **Update** drawings, address registers, backups, and training material.

### Documentation Deliverables

| Deliverable | Contents |
| --- | --- |
| Network architecture drawing | Topology, switches, zones, redundancy |
| Address register | IP, device name, MAC, VLAN, role, location |
| Data map | Every mapped item with type, scaling, byte order, direction, writer |
| Gateway specifications | Mappings, timing, failure behavior, health indicators |
| Device configuration archive | Device parameter sets, description files, firmware versions, hashed and version controlled |
| Switch and firewall configuration | Exported and archived configurations |
| Test records | Mapping verification, timing measurements, fault injection results |
| Security documentation | Zones, conduits, allowed traffic, remote access paths |
| Operating procedures | Device replacement, backup and restore, troubleshooting |
| Retirement register | Temporary links and legacy media scheduled for removal |

### Common Mistakes

- **Treating the migration as a cable swap.** Timing, addressing, data representation, and security all change.
- **Ignoring hidden consumers.** HMIs, historians, scales, handhelds, and third-party systems often read and write controller data outside the PLC program.
- **Getting byte and word order wrong.** Verify with a known test value, and do not trust documentation alone.
- **Off-by-one addressing.** Confirm whether tools and documents use one-based reference numbers or zero-based protocol addresses.
- **Double-applying scaling.** Decide once where each conversion takes place and document it.
- **Faster updates breaking slow-network assumptions.** Edge detection, counters, and timers tuned to a slow poll cycle can behave differently when data refreshes faster.
- **Stale data from gateways.** Without a heartbeat, a failed legacy link can present the last good value indefinitely.
- **Placing interlocks on best-effort paths.** Equipment-protection and safety logic belongs on deterministic, validated paths.
- **Skipping loss-of-communication testing.** Verify actual output behavior when a link fails, with hold, default, or trip states confirmed.
- **Flat networks.** Putting control, enterprise, and remote-access traffic on one network invites both performance and security problems.
- **Leaving gateways in place indefinitely.** Temporary bridges become permanent liabilities unless removal is tracked.
- **Treating safety communication as ordinary data.** Safety functions require a separate validated design.
- **Weak device-replacement planning.** Without a plan for identity assignment, a failed device can cause a long outage even when a spare is on hand.

### Final Readiness Checklist

**Before cutover**

1. Network and consumer inventory complete, including informal links.
2. Topology, addressing plan, and segmentation design reviewed and frozen.
3. Data map verified on the bench against known values for type, scaling, byte order, and bit numbering.
4. Timing measured and compared with the process requirement.
5. Loss-of-communication behavior tested for every link and gateway.
6. Safety communication design validated, if applicable.
7. Device configurations, switch configurations, and legacy network settings archived and hashed.
8. Rollback path defined and tested.
9. Security review complete, with unused ports and services disabled.

**After cutover**

1. Every mapped signal verified end to end, including HMI and historian.
2. Network health baseline captured (utilization, error counters, latency).
3. Device-replacement procedure tested and documented.
4. Temporary gateways and legacy media scheduled for removal.
5. Documentation and training material updated.
6. Post-implementation review scheduled.

**Conclusion**

Communication protocol migration replaces more than a network: it changes how data is addressed, represented, timed, secured, and diagnosed. The most reliable projects begin with a thorough inventory of devices and hidden consumers, choose a migration pattern per segment, and treat the data map as a controlled engineering artifact. They validate byte order, scaling, and addressing on a bench with real devices, measure timing instead of assuming it, test loss-of-communication behavior, segment and secure the new network, and handle safety communication as a separately validated design. Temporary gateways are tracked and retired. The result is a modern network that preserves the behavior the process depends on while enabling the connectivity, diagnostics, and security that motivated the migration.

**Related Topics**

- Industrial Ethernet Protocol Selection
- Modbus Addressing and Data Encoding
- PROFIBUS to PROFINET Migration
- DeviceNet to EtherNet/IP Migration
- OPC Classic to OPC UA Migration
- Network Segmentation and IEC 62443 Zoning
- Industrial Network Topology and Redundancy
- Gateway Design and Stale Data Handling
- HMI and SCADA Tag Migration
- Safety Communication and Black Channel Principles
- Network Timing, Bandwidth, and Determinism Analysis
- Device Replacement and Identity Management in Industrial Networks