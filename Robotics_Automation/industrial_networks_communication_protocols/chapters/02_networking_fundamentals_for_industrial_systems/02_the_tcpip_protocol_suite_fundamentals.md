## The TCP/IP Protocol Suite Fundamentals

### The Four-Layer Model

**Key Points**

The **TCP/IP suite** predates and operates alongside the OSI model, using a simpler four-layer structure that maps loosely onto OSI's seven layers. It forms the addressing and transport foundation for the majority of Industrial Ethernet protocols' non-real-time traffic (configuration, diagnostics, engineering access) and for entire protocols such as Modbus TCP and standard EtherNet/IP.

| TCP/IP Layer | Rough OSI Equivalent | Function |
| --- | --- | --- |
| Application | Layers 5-7 | Protocol-specific data formatting (Modbus ADU, HTTP, HART-IP) |
| Transport | Layer 4 | End-to-end delivery via TCP (reliable) or UDP (unreliable, lower overhead) |
| Internet | Layer 3 | Logical addressing and routing via IP |
| Link | Layers 1-2 | Physical transmission and local addressing (Ethernet MAC) |

### IP Addressing in Industrial Networks

Industrial devices are typically assigned static IP addresses rather than relying on DHCP, because predictable, fixed addressing simplifies troubleshooting, supports device replacement procedures (a spare part must be pre-configured with the correct address), and avoids the risk of address reassignment disrupting a running control system.

**Common industrial addressing practices:**

- Private address ranges (e.g., 192.168.x.x, 10.x.x.x) are standard, since industrial networks are rarely directly routable to the public internet.
- **Subnetting** isolates functional areas (e.g., one subnet per production line or cell) to contain broadcast traffic and simplify access control.
- Some device families use a documented default IP address out of the box (varying by vendor) that must be reconfigured during commissioning to avoid address conflicts when multiple identical devices are connected.

$$\text{Subnet mask example: } 255.255.255.0 \implies 2^8 - 2 = 254 \text{ usable host addresses per subnet}$$

### TCP versus UDP: Selection Criteria

| Characteristic | TCP | UDP |
| --- | --- | --- |
| Connection model | Connection-oriented (handshake required) | Connectionless |
| Reliability | Guaranteed delivery, retransmission on loss | No delivery guarantee |
| Ordering | Guaranteed in-order delivery | No ordering guarantee |
| Overhead | Higher (headers, acknowledgments, handshake) | Lower |
| Latency characteristic | Retransmission can introduce variable delay | Predictable, minimal per-packet delay |
| Typical industrial use | Configuration, engineering access, Modbus TCP, HMI/SCADA data | Cyclic I/O data where an occasional lost update is preferable to retransmission delay (e.g., EtherNet/IP implicit messaging) |

The choice between TCP and UDP for industrial protocols reflects a fundamental trade-off: **TCP's retransmission guarantees reliability at the cost of unpredictable delay**, since a lost packet triggers a retransmission cycle whose timing depends on network conditions — directly conflicting with determinism requirements. UDP instead accepts potential data loss to preserve predictable per-packet timing, on the reasoning that for cyclic control data, a fresh updated value will arrive on the next cycle regardless, making retransmission of a stale value less valuable than simply waiting for the next cycle.

### Why Standard TCP/IP Alone Is Insufficient for Hard Real-Time Control

```mermaid
flowchart TD
    A[TCP/IP Standard Stack] --> B[OS Scheduling Overhead]
    A --> C[Variable Queueing Delay]
    A --> D[TCP Retransmission Timing]
    A --> E[ARP Resolution Delay]
    B --> F[Non-deterministic total latency]
    C --> F
    D --> F
    E --> F
    F --> G[Unsuitable for hard real-time - sub-ms - control]
    F --> H[Acceptable for soft real-time supervisory/config traffic]
```

### Illustration: Packet Encapsulation Overhead (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220">
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold">TCP/IP Encapsulation Overhead (svg_diagram)</text>
<rect x="30" y="60" width="80" height="50" fill="#8bbcff" stroke="#2b5797" />
<text x="70" y="90" text-anchor="middle" font-size="10">Ethernet</text>
<text x="70" y="102" text-anchor="middle" font-size="9">14 bytes</text>
<rect x="110" y="60" width="90" height="50" fill="#a2c9ff" stroke="#2b5797" />
<text x="155" y="90" text-anchor="middle" font-size="10">IP Header</text>
<text x="155" y="102" text-anchor="middle" font-size="9">20 bytes</text>
<rect x="200" y="60" width="100" height="50" fill="#b9d6ff" stroke="#2b5797" />
<text x="250" y="85" text-anchor="middle" font-size="10">TCP Header</text>
<text x="250" y="97" text-anchor="middle" font-size="9">20 bytes</text>
<text x="250" y="108" text-anchor="middle" font-size="8">(min, no options)</text>
<rect x="300" y="60" width="300" height="50" fill="#dbe9ff" stroke="#2b5797" />
<text x="450" y="90" text-anchor="middle" font-size="11">Application Payload (e.g., Modbus ADU)</text>

<text x="320" y="150" text-anchor="middle" font-size="11">Total fixed overhead before payload: ~54 bytes</text>

<text x="320" y="170" text-anchor="middle" font-size="10">(Ethernet + IP + TCP headers, excluding TCP options)</text>

</svg>

### Practical Example: Effect of Overhead on Small Payloads

Consider a single Modbus TCP request reading one holding register (2 bytes of actual data):

$$\text{Total frame size} = \underbrace{14}_{\text{Ethernet}} + \underbrace{20}_{\text{IP}} + \underbrace{20}_{\text{TCP}} + \underbrace{~7}_{\text{Modbus ADU header}} + \underbrace{2}_{\text{data}} \approx 63\ \text{bytes}$$



$$\text{Overhead ratio} = \frac{63 - 2}{63} \approx 97\%$$

This illustrates why cyclic polling of many small data points via TCP-based protocols is comparatively inefficient at the wire-protocol level, and why protocols aiming for higher I/O density per cycle (like EtherCAT) instead use compact, header-minimal formats operating directly at the data-link layer rather than through the full TCP/IP stack. [Inference: the general overhead pattern shown here is well established for minimal single-register Modbus TCP requests; overhead ratios naturally decrease as more registers or data points are requested per single message.]

### Application Layer Protocols Built on TCP/IP

| Protocol | Transport | Typical Use |
| --- | --- | --- |
| Modbus TCP | TCP, port 502 | Simple register-based read/write to PLCs and devices |
| EtherNet/IP (explicit messaging) | TCP, port 44818 | Configuration and non-time-critical data exchange |
| EtherNet/IP (implicit messaging) | UDP, port 2222 | Cyclic I/O data exchange |
| HTTP/HTTPS | TCP, ports 80/443 | Web-based device configuration interfaces, REST APIs for IIoT |
| OPC UA | TCP (typically port 4840) or HTTPS | Structured data modeling and exchange across control/enterprise boundary |

### ARP and Network Discovery Considerations

The **Address Resolution Protocol (ARP)**, which maps IP addresses to MAC addresses, introduces a discovery delay the first time two devices communicate on a subnet. In control applications where the very first cyclic exchange must occur within a bounded startup time, devices sometimes issue a **gratuitous ARP** proactively at startup to populate switch/device ARP caches before real-time communication begins, avoiding an unpredictable delay during the initial handshake of a time-critical session.

### Common Pitfalls

- Assigning IP addresses via DHCP in a production control network, risking an address change on lease renewal that can disrupt fixed device-to-controller communication paths.
- Choosing TCP for cyclic real-time I/O data under the assumption that "reliable" delivery is always preferable, without accounting for the jitter TCP's retransmission behavior can introduce.
- Overlooking IP subnet planning during network design, leading to broadcast domains that are too large and generate excessive background traffic on control-critical segments.

**Related Topics**

- The OSI Reference Model in Industrial Contexts
- Modbus TCP Protocol Details
- EtherNet/IP Explicit and Implicit Messaging
- Industrial Network Addressing and Subnetting Strategy
- OPC UA Architecture and Information Modeling