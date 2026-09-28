## Addressing Schemes and Network Identification

### Layered Addressing in Industrial Networks

**Key Points**

Industrial devices are identified through multiple, coexisting addressing schemes operating at different layers — a MAC address, an IP address, and often a protocol-specific device/node address all identify the same physical device simultaneously, each serving a distinct purpose in how traffic reaches it.

### MAC Addressing (Layer 2)

Every network interface has a **Media Access Control (MAC) address**, a 48-bit identifier typically expressed as six hexadecimal octets (e.g., `00:1B:1B:4A:3F:2C`), assigned by the manufacturer and intended to be globally unique.

**Structure:**

- The first 24 bits form the **Organizationally Unique Identifier (OUI)**, assigned to the manufacturer and identifying the vendor.
- The remaining 24 bits are assigned by the manufacturer to uniquely identify each individual device.

**Industrial relevance:**

- Switches build MAC address tables by learning source addresses, using this information for Layer 2 forwarding decisions.
- Some industrial protocols use MAC addresses directly for real-time frame addressing when operating below the IP layer (e.g., EtherCAT's summation-frame approach references device order/position rather than needing IP resolution for each real-time exchange).
- MAC addresses generally do not change even if a device's IP address is reconfigured, making them useful for device identification during network diagnostics (e.g., correlating a "new device" alert to a specific physical unit).

### IP Addressing (Layer 3)

As covered in the TCP/IP suite fundamentals, IPv4 addresses (32-bit, commonly written as four decimal octets, e.g., `192.168.1.20`) provide logical, routable addressing.

**Industrial-specific IP addressing practices:**

- **Static assignment** is standard practice for control-level devices, since predictable addressing simplifies replacement and troubleshooting.
- **Subnet masks** define the boundary between network and host portions of an address, determining which devices are considered "local" (reachable via switching) versus requiring routing.
- **Reserved address ranges** within a facility (e.g., a documented block per production cell) support systematic IP address management (IPAM) and simplify troubleshooting by making a device's location inferable from its address range.

$$\text{Example: } 192.168.10.0/24 \text{ reserved for Cell 1; } 192.168.20.0/24 \text{ for Cell 2}$$

### Protocol-Specific Device Addressing

Many industrial protocols layer their own addressing scheme on top of (or independent of) MAC/IP addressing, reflecting each protocol's specific device identification needs.

| Protocol | Addressing Scheme | Notes |
| --- | --- | --- |
| Modbus | Unit ID / Slave ID (1 byte, 1-247 typical range) | Identifies a specific device on a shared serial line or, for Modbus TCP, may route to a specific sub-device behind a gateway |
| Profibus DP | Station address (0-125 range, protocol-dependent limits) | Configured via DIP switches or software during commissioning |
| DeviceNet / CIP-based protocols | MAC ID (0-63 typical range) | Node address on the CAN-based physical network |
| PROFINET | Device name (human-readable) plus IP address | Devices are primarily identified by a configurable name; IP address is often assigned via the engineering tool during commissioning |
| EtherCAT | Fixed physical position addressing / configured station alias | Devices are frequently addressed by their physical position in the ring, since data passes through each device sequentially |

### Illustration: Multi-Layer Addressing of a Single Device (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340">
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold">Coexisting Address Layers for One Device (svg_diagram)</text>
<rect x="220" y="40" width="200" height="60" fill="#ffcf8b" stroke="#b8860b" stroke-width="2" />
<text x="320" y="65" text-anchor="middle" font-size="12" font-weight="bold">Physical Device</text>
<text x="320" y="85" text-anchor="middle" font-size="10">e.g., a PLC on the plant floor</text>
<line x1="320" y1="100" x2="320" y2="130" stroke="#333" />
<rect x="60" y="130" width="160" height="50" fill="#dbe9ff" stroke="#2b5797" />
<text x="140" y="152" text-anchor="middle" font-size="11" font-weight="bold">MAC Address</text>
<text x="140" y="168" text-anchor="middle" font-size="9">00:1B:1B:4A:3F:2C</text>
<rect x="240" y="130" width="160" height="50" fill="#a2c9ff" stroke="#2b5797" />
<text x="320" y="152" text-anchor="middle" font-size="11" font-weight="bold">IP Address</text>
<text x="320" y="168" text-anchor="middle" font-size="9">192.168.10.20</text>
<rect x="420" y="130" width="160" height="50" fill="#b9d6ff" stroke="#2b5797" />
<text x="500" y="152" text-anchor="middle" font-size="11" font-weight="bold">Protocol Address</text>
<text x="500" y="168" text-anchor="middle" font-size="9">Modbus Unit ID: 5</text>

<text x="140" y="200" text-anchor="middle" font-size="9">Layer 2 forwarding</text>

<text x="320" y="200" text-anchor="middle" font-size="9">Layer 3 routing</text>

<text x="500" y="200" text-anchor="middle" font-size="9">Application-layer identification</text>

<line x1="320" y1="100" x2="140" y2="130" stroke="#333" />
<line x1="320" y1="100" x2="500" y2="130" stroke="#333" />
</svg>

### Address Resolution Between Layers

Moving data between layers requires resolution mechanisms that map one addressing scheme to another:

```mermaid
flowchart TD
    A[Application wants to reach IP 192.168.10.20] --> B{Address in ARP cache?}
    B -->|No| C[Broadcast ARP Request]
    C --> D[Device 192.168.10.20 responds with its MAC]
    D --> E[ARP cache updated: IP to MAC mapping stored]
    B -->|Yes| F[Retrieve MAC from cache]
    E --> F
    F --> G[Frame sent to resolved MAC address]
    G --> H{Modbus request within frame?}
    H -->|Yes| I[Unit ID in Modbus ADU selects specific sub-device]
```

### Gateway and Sub-Device Addressing

A common industrial pattern involves a **protocol gateway** that presents a single IP address to the network while internally addressing multiple sub-devices via protocol-specific addressing. For example, a Modbus TCP-to-RTU gateway might expose one IP address, with the specific downstream serial device selected via the Modbus Unit ID field embedded in each request:

$$\text{Single IP} \to \text{Gateway} \to \{\text{Unit ID 1, Unit ID 2, ..., Unit ID } n\} \to \text{Individual serial devices}$$

This allows a single network connection point to aggregate access to many legacy serial devices without requiring an individual IP address (and corresponding network port) for each one.

### Practical Example: Structured IP Address Planning

A facility with four production areas might adopt a structured addressing scheme to make device location inferable from address alone:

| Octet 3 (Area) | Octet 4 Range | Purpose |
| --- | --- | --- |
| .10 | .1 - .49 | Area 1: PLCs |
| .10 | .50 - .99 | Area 1: HMI/SCADA nodes |
| .10 | .100 - .199 | Area 1: Remote I/O and sensors |
| .20 | .1 - .49 | Area 2: PLCs |

Under this scheme, an engineer encountering IP `192.168.20.15` can immediately infer it is a PLC in Area 2 without consulting separate documentation, illustrating a common structured-addressing convention adopted for maintainability. [Inference: specific address range conventions vary by organization; this table illustrates a common structuring principle rather than a mandated standard.]

### Common Pitfalls

- Reusing the same protocol-specific address (e.g., Modbus Unit ID) for two devices on the same shared bus, causing addressing conflicts and unpredictable response behavior.
- Assuming a device's MAC address changes when its IP address is reconfigured; the two are independent, and confusing them during troubleshooting can mislead fault diagnosis.
- Neglecting to document IP address assignments in a facility, making device replacement or network expansion error-prone without a clear addressing convention to follow.

**Related Topics**

- The TCP/IP Protocol Suite Fundamentals
- Modbus RTU and TCP Protocol Mechanics
- Industrial Network Addressing and Subnetting Strategy
- Protocol Gateways and Legacy Device Integration
- Switching, Bridging, and Routing Concepts