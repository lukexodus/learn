## HART-IP


### Overview

HART-IP is the Ethernet/IP-based transport for the HART (Highway Addressable Remote Transducer) application protocol, standardized by the FieldComm Group (HCF_SPEC-085 for the HART-IP specification, part of the HART 7 family of specifications). It carries the same HART commands, response codes, device status, and Device Description (DD/EDDL) semantics that traditional 4-20 mA/FSK HART devices use, but over TCP/IP or UDP/IP instead of a point-to-point analog current loop or a serial multiplexer. HART-IP is also specified for use with WirelessHART gateways and Ethernet-APL field devices, allowing HART data to flow to enterprise and cloud systems without dedicated HART multiplexers.

**Key Points**

- HART-IP is an **application-layer transport binding**, not a new command set: the payload is a standard HART frame (command number, byte count, data, status).
- The default port is **5094**, supported on both **UDP and TCP**; HART-IP over TLS uses the secure variant described in the specification.
- A HART-IP **server** (device or gateway) exposes HART devices; a **client** (host, asset management system, or engineering tool) sends HART requests and receives responses.
- HART-IP lets a gateway present multiple wired and WirelessHART devices as addressable HART devices on a single IP endpoint.
- Session, timing, and security details vary by implementation and specification revision; verify against the FieldComm Group specifications and the device vendor documentation.

### Motivation and Background

| Legacy Limitation | HART-IP Approach |
| --- | --- |
| HART/FSK at 1200 bit/s over 4-20 mA loops | Ethernet-speed transport with the same command semantics |
| Multiplexer or modem needed to reach asset data | Direct IP access to devices or gateways |
| Serial connections (RS-232/RS-485) to HART modems | Standard TCP or UDP sockets |
| Separate paths for control I/O and asset management | Asset data via IP alongside 4-20 mA control signals |
| WirelessHART data locked in the gateway | Gateway exposes devices via HART-IP |
| Cybersecurity limited to physical access | Optional TLS and standard IP security controls |

### Protocol Architecture

HART-IP sits between the standard HART application layer and the IP stack.

| Layer | HART-IP Content |
| --- | --- |
| Application | HART commands and responses (Universal, Common Practice, Device Specific) |
| HART-IP session layer | Session initiate, close, keep-alive, and HART-IP message header |
| Transport | TCP or UDP, default port 5094 |
| Network | IPv4 or IPv6 |
| Data link and physical | Ethernet, Ethernet-APL, Wi-Fi, or other IP-capable links |

```mermaid
flowchart TD
    A[HART Application: Commands and Response Codes] --> B[HART-IP Message: Header and Body]
    B --> C{Transport}
    C -->|Port 5094| D[TCP or TLS]
    C -->|Port 5094| E[UDP]
    D --> F[IP]
    E --> F
    F --> G[Ethernet / Ethernet-APL / Wi-Fi]
```

### System Architectures

#### Typical Topologies

| Topology | Description | Notes |
| --- | --- | --- |
| **Native HART-IP device** | The field device has an Ethernet or Ethernet-APL port and runs a HART-IP server itself | Direct access without gateways |
| **HART-IP gateway for wired HART** | Multiplexer or I/O card reads HART from 4-20 mA loops and exposes each as a HART-IP-addressable device | Common brownfield retrofit |
| **WirelessHART gateway** | Gateway aggregates the wireless mesh and exposes devices and gateway data via HART-IP | Widely used for wireless monitoring |
| **Controller/I/O system with HART pass-through** | DCS or PLC I/O modules provide HART-IP access for asset management | Depends on vendor support |
| **Client applications** | Asset management systems, handheld tools, cloud connectors | Use a HART-IP client library or DD interpreter |

```mermaid
flowchart LR
    AMS[Asset Management System - HART-IP Client] -->|TCP 5094| GW1[HART-IP Gateway / I/O System]
    AMS -->|TCP 5094| GW2[WirelessHART Gateway]
    AMS -->|TCP 5094| NDEV[Native HART-IP Device]
    GW1 ---|4-20 mA + HART| D1[Wired HART Transmitter]
    GW1 ---|4-20 mA + HART| D2[Wired HART Valve Positioner]
    GW2 ---|WirelessHART mesh| W1[Wireless Transmitter]
    GW2 ---|WirelessHART mesh| W2[Wireless Transmitter]
    DCS[DCS / PLC] ---|4-20 mA control| D1
```

#### Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, sans-serif" font-size="12">
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">HART-IP Deployment Model (svg_diagram)</text>
<rect x="250" y="44" width="260" height="44" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="380" y="71" text-anchor="middle">Asset Management / Client (HART-IP)</text>
<line x1="380" y1="88" x2="380" y2="128" stroke="#1e3a8a" stroke-width="2" />
<rect x="40" y="128" width="680" height="30" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="380" y="148" text-anchor="middle">IP Network (Ethernet / Ethernet-APL) - TCP/UDP 5094</text>
<line x1="130" y1="158" x2="130" y2="208" stroke="#000" stroke-width="2" />
<line x1="380" y1="158" x2="380" y2="208" stroke="#000" stroke-width="2" />
<line x1="630" y1="158" x2="630" y2="208" stroke="#000" stroke-width="2" />
<rect x="40" y="208" width="180" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="130" y="235" text-anchor="middle">HART-IP Gateway (wired)</text>
<rect x="290" y="208" width="180" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="380" y="235" text-anchor="middle">WirelessHART Gateway</text>
<rect x="540" y="208" width="180" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="630" y="235" text-anchor="middle">Native HART-IP Device</text>
<line x1="130" y1="252" x2="130" y2="292" stroke="#000" stroke-width="2" />
<line x1="380" y1="252" x2="380" y2="292" stroke="#000" stroke-width="2" />
<rect x="40" y="292" width="180" height="40" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="130" y="317" text-anchor="middle">4-20 mA HART Devices</text>
<rect x="290" y="292" width="180" height="40" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="380" y="317" text-anchor="middle">WirelessHART Devices</text>
</svg>

### Message Format

#### HART-IP Header

Every HART-IP message begins with an 8-byte header followed by a variable-length body.

| Field | Size | Description |
| --- | --- | --- |
| Version | 1 byte | HART-IP protocol version (commonly 1) |
| Message Type | 1 byte | Request (0), Response (1), Publish/Notification (2), Error (3), NAK (15) |
| Message ID | 1 byte | Identifies the message function (see table below) |
| Status | 1 byte | Status/response code (0 for requests) |
| Sequence Number | 2 bytes | Matches responses to requests; incremented by the client |
| Byte Count | 2 bytes | Total message length including the header |

```text
| Version | Msg Type | Msg ID | Status | Sequence Number (2) | Byte Count (2) | Body ... |
```

#### Message IDs

| Message ID | Name | Purpose |
| --- | --- | --- |
| 0 | Session Initiate | Opens a session, negotiates inactivity timeout, identifies client type (primary or secondary host) |
| 1 | Session Close | Closes the session |
| 2 | Keep Alive | Prevents inactivity timeout |
| 3 | HART Pass-Through Command | Carries a HART command frame to a device and returns the response |
| 4 | Read Audit Log | Reads the device audit log (where supported) |
| 5 | Read Device Object (bulk read) | Reads a device's summary information [Unverified: exact message set differs between specification revisions] |
| 128 and above | Reserved / Vendor extensions | Implementation dependent |

Message ID values and body layouts are simplified here. Consult the FieldComm Group specification for authoritative definitions.

#### Message Types

| Type | Value | Meaning |
| --- | --- | --- |
| Request | 0 | Client-to-server command |
| Response | 1 | Server-to-client answer |
| Publish / Notification | 2 | Unsolicited server-to-client data (event notification) |
| Error | 3 | Error response |
| NAK | 15 | Negative acknowledgement |

### Session Management

HART-IP over TCP is session-oriented.

1. The client opens a TCP connection to port 5094.
2. The client sends **Session Initiate** with the host type (primary master or secondary master) and an **inactivity close timer** value in milliseconds.
3. The server responds with the accepted parameters.
4. The client exchanges pass-through commands and other messages.
5. The client sends **Keep Alive** messages before the inactivity timer expires.
6. Either side sends **Session Close** or the server terminates an idle session after the timeout.

```mermaid
sequenceDiagram
    participant C as HART-IP Client
    participant S as HART-IP Server (Gateway or Device)
    participant D as HART Field Device
    C->>S: TCP connect (port 5094)
    C->>S: Session Initiate (primary master, timeout 60000 ms)
    S-->>C: Session Initiate Response (accepted)
    C->>S: Pass-Through: HART Command 0 (Read Unique Identifier)
    S->>D: HART frame (4-20 mA FSK or wireless)
    D-->>S: HART response
    S-->>C: Pass-Through Response (device identity)
    C->>S: Pass-Through: HART Command 3 (Read Dynamic Variables)
    S-->>C: Response (PV, SV, TV, QV, loop current)
    loop Before timeout
        C->>S: Keep Alive
        S-->>C: Keep Alive Response
    end
    C->>S: Session Close
    S-->>C: Session Close Response
```

Notes:

- The server may limit the number of simultaneous sessions, and the number of primary and secondary master sessions is bounded by the specification. Exceeding limits produces an error status.
- UDP is connectionless, so sequence numbers and application-layer retries manage reliability. TCP is generally preferred for engineering and asset management traffic. [Inference: UDP is more common for lightweight or legacy clients.]

### HART Command Carriage

The pass-through message (ID 3) encapsulates a complete HART frame body.

#### HART Command Classes

| Class | Command Range | Description |
| --- | --- | --- |
| **Universal** | 0 to 30 | Implemented by all HART devices |
| **Common Practice** | 32 to 126 | Optional but standardized functions |
| **Device Specific** | 128 to 253 | Manufacturer-defined |
| **Extended** | 254 and above (expanded command numbers) | Extended command numbering supported in HART 6 and later |

#### Frequently Used Commands

| Command | Name | Purpose |
| --- | --- | --- |
| 0 | Read Unique Identifier | Manufacturer ID, device type, device ID, HART revision |
| 1 | Read Primary Variable | PV value and units |
| 2 | Read Loop Current and Percent of Range | Analog output readback |
| 3 | Read Dynamic Variables and Loop Current | PV, SV, TV, QV, and loop current |
| 6 | Write Polling Address | Set address and loop current mode |
| 7 | Read Loop Configuration | Address and loop current mode |
| 9 | Read Device Variables with Status | Multiple variables with status |
| 13 | Read Tag, Descriptor, Date | Identification data |
| 15 | Read Output Information | Range values, units, alarm selection |
| 20 | Read Long Tag | 32-character long tag (HART 6 and later) |
| 38 | Reset Configuration Changed Flag | Clears the configuration-changed status bit |
| 48 | Read Additional Device Status | Extended device diagnostics |
| 533 | Read Device Variables (extended) | Extended number format [Unverified: verify command numbering] |

#### Response Codes and Device Status

Each HART response carries two status bytes: a **response code** (communication errors or command errors) and a **field device status**.

| Field Device Status Bit | Meaning |
| --- | --- |
| Bit 7 | Field device malfunction |
| Bit 6 | Configuration changed |
| Bit 5 | Cold start |
| Bit 4 | More status available (use Command 48) |
| Bit 3 | Loop current fixed |
| Bit 2 | Loop current saturated |
| Bit 1 | Non-primary variable out of limits |
| Bit 0 | Primary variable out of limits |

Modern devices align diagnostics with NAMUR NE 107 categories (Failure, Function Check, Out of Specification, Maintenance Required) through extended status commands and the DD.

### Addressing and Device Discovery

| Mechanism | Description |
| --- | --- |
| **IP address plus port** | Locates the HART-IP server (device or gateway) |
| **HART address (polling address)** | 0 to 63 in HART 5 and later (0 to 15 in older revisions) identifies a device on a multidrop loop |
| **Long address (unique ID)** | 5-byte address from manufacturer ID, device type, and device ID |
| **Gateway device index** | Gateways expose subordinate devices through long addresses, index numbers, or a device list |
| **Tag / long tag** | Human-readable identity (up to 32 characters for the long tag) |

A client normally discovers devices by issuing Command 0 or Command 11/21 (read by tag or long tag) through the gateway, or by reading the gateway's device list. WirelessHART gateways typically provide an object listing every device on the network.

### Device Description Integration

HART-IP is designed to work with the same **DD/EDDL** (IEC 61804-3) and **FDI** packages used for wired HART:

- A host loads the DD for the device type, revision, and manufacturer identified in Command 0.
- The DD interpreter presents menus, methods, parameters, and calibration procedures.
- The transport underneath (FSK modem, multiplexer, or HART-IP) is abstracted away.

This means one asset management system can maintain devices across wired HART, WirelessHART, and Ethernet-APL by using the same DD and a different physical transport.

### Security

| Feature | Description |
| --- | --- |
| **TLS support** | HART-IP specification revisions define secure operation using TLS on TCP (typically the same or a designated secure port; verify the specification) |
| **Authentication** | Server certificate validation, and client authentication depending on implementation |
| **Audit logging** | Read Audit Log message to retrieve changes and access records (where supported) |
| **Write protection** | Devices provide hardware or software write-protect; commands modifying configuration return an error if protected |
| **Role separation** | Primary versus secondary master session types |
| **Network controls** | Firewalls, segmentation, and access lists around port 5094 |

Recommended practices:

- Treat plain TCP/UDP HART-IP as unauthenticated: anyone reaching port 5094 can read data and, unless write-protected, change configuration.
- Place gateways in a dedicated OT zone under IEC 62443 zone and conduit principles.
- Use TLS-capable products where possible, and manage certificates with a defined PKI lifecycle.
- Restrict client IP addresses with firewall rules and monitor session initiation attempts.
- Enable device write-protection for safety-related and SIS transmitters, and log all write commands.
- Do not expose HART-IP to the internet; use VPN or a secure broker for remote access.

### Ethernet-APL and HART-IP

**Ethernet-APL** (Advanced Physical Layer, 10BASE-T1L based on IEEE 802.3cg, with IEC 63284 and the APL Project specifications) provides two-wire, intrinsically safe-capable Ethernet for field devices. Devices on APL use standard IP protocols and can implement HART-IP alongside PROFINET, EtherNet/IP, or OPC UA.

| Aspect | Description |
| --- | --- |
| Physical layer | 10 Mbit/s over single twisted pair, power and data on the same pair |
| Distance | Up to 1000 m trunk, with spur limits per the APL specification |
| Protocol options | PROFINET, EtherNet/IP, OPC UA, HART-IP, and Modbus TCP (product dependent) |
| Role of HART-IP | Carries HART device parameters, diagnostics, and configuration for asset management on APL devices |
| Migration | Existing HART DDs and command semantics carry over to APL devices that implement HART-IP |

### Comparison of HART Transport Options

| Attribute | HART FSK (4-20 mA) | WirelessHART | HART-IP |
| --- | --- | --- | --- |
| Medium | Analog loop with FSK overlay | 2.4 GHz IEEE 802.15.4 mesh | Ethernet, APL, Wi-Fi via IP |
| Data rate | 1200 bit/s | 250 kbit/s radio | Network dependent |
| Topology | Point-to-point or multidrop (up to 63 devices, addresses 0 to 63) | Self-organizing mesh | Star or any IP topology |
| Analog control signal | Yes (4-20 mA) | No | Not by itself (unless combined with 4-20 mA) |
| Host access | Modem or multiplexer | Gateway | IP client |
| Security | Physical | AES-128 encryption, network keys | TLS options, IP security controls |
| Typical use | Control and configuration | Monitoring and diagnostics | Asset management, IT/OT integration |
| Update rate | About 2 to 3 transactions per second | Seconds to minutes (configurable) | Limited by the gateway and field link |

### Performance Considerations

- **Field link bottleneck**: a HART-IP gateway still communicates with wired devices at 1200 bit/s, so a typical request/response transaction takes roughly 0.3 to 0.5 s per device. The IP link is fast, but device polling remains slow.
- **Transaction time estimate**: a HART frame of $N$ bytes at 1200 bit/s (11 bits per byte including start, parity, and stop bits) takes:

$$T_{frame} = \frac{N \times 11}{1200}\ \text{s}$$

For example, a 25-byte request and response pair (about 50 bytes total) needs roughly $\frac{50 \times 11}{1200} \approx 0.46$ s plus device turnaround. [Inference: measured performance varies by device and multiplexer design.]

- **Multiplexer scanning**: a gateway with many channels scans channels in sequence or in parallel depending on hardware. A gateway with $M$ independent modems polls $D$ devices in about $\lceil D / M \rceil \times T_{transaction}$.
- **Caching**: gateways commonly cache device data and serve client requests from the cache, reducing field traffic but returning slightly stale data. Clients should check timestamps or status where available.
- **Keep-alive tuning**: shorter timeouts recover from dead clients quickly but increase overhead.
- **Session limits**: plan for the maximum simultaneous clients per gateway.

### Practical Examples

**Example**

A conceptual Python client that opens a HART-IP TCP session and sends Command 0 through the pass-through message. The byte layouts are simplified and illustrative; real implementations must follow the specification exactly.

```python
import socket
import struct

HOST, PORT = "10.10.30.20", 5094

def hart_ip_header(msg_type, msg_id, status, seq, body_len):
    total = 8 + body_len
    return struct.pack(">BBBBHH", 1, msg_type, msg_id, status, seq, total)

sock = socket.create_connection((HOST, PORT), timeout=5)

# Session Initiate: host type 1 (primary), inactivity timer 60000 ms
body = struct.pack(">BI", 1, 60000)
sock.sendall(hart_ip_header(0, 0, 0, 1, len(body)) + body)
resp = sock.recv(256)
print("Session response header:", resp[:8].hex())

# Pass-through: short-frame HART Command 0 (poll address 0), simplified
hart_frame = bytes([0x02, 0x80, 0x00, 0x00, 0x82])  # illustrative frame with checksum placeholder
sock.sendall(hart_ip_header(0, 3, 0, 2, len(hart_frame)) + hart_frame)
resp = sock.recv(512)
print("Command 0 response:", resp.hex())

# Close session
sock.sendall(hart_ip_header(0, 1, 0, 3, 0))
sock.close()
```

**Output** (illustrative)

```text
Session response header: 0101000000010011
Command 0 response: 0101030000020025 06 80 ...
```

**Example**

Asset management polling plan for a gateway with 24 wired transmitters (illustrative YAML):

```yaml
hart_ip_client:
  gateway: 10.10.30.20:5094
  session:
    host_type: secondary_master
    inactivity_timeout_ms: 60000
    keepalive_interval_ms: 30000
  polling:
    identity:
      command: 0
      interval_s: 3600
    dynamic_variables:
      command: 3
      interval_s: 60
    device_status:
      command: 48
      trigger: status_bit_more_status_available
    config_changed_check:
      command: 0
      interval_s: 300
  security:
    tls: required_if_supported
    allowed_source_ips: [10.10.40.5]
```

### Integration with Other Systems

| Integration Path | Method | Notes |
| --- | --- | --- |
| **Asset management (AMS)** | HART-IP client with DD/FDI | Configuration, calibration, diagnostics |
| **OPC UA** | Gateway or server mapping HART variables to OPC UA nodes, sometimes via FDI-based information model | Enables MES, historian, and cloud connectivity |
| **DCS / PLC** | I/O cards with HART-IP or pass-through | Vendor dependent |
| **MQTT / cloud** | Edge gateway converting HART-IP data to MQTT or REST | Requires mapping and security controls |
| **NAMUR Open Architecture (NOA)** | Parallel monitoring and optimization channel separate from the control path | HART-IP is a common NOA data source |
| **Historian** | Poll dynamic variables and diagnostics | Consider polling rate limits on gateways |

NOA note: HART-IP suits the NOA "monitoring and optimization" side channel, since it reads data without interfering with the 4-20 mA control path. [Inference: architecture choices depend on plant policy.]

### Migration Strategies

| Scenario | Recommended Approach |
| --- | --- |
| Existing 4-20 mA HART instruments, no host access | Add HART-enabled I/O cards or HART-IP multiplexers/gateways |
| Plant with WirelessHART monitoring | Use gateway HART-IP for integration with asset and historian systems |
| New construction with Ethernet-APL | Specify APL devices with HART-IP support and DD/FDI packages |
| Legacy serial HART modems | Replace with HART-IP gateways to remove serial cabling and modem drivers |
| Cybersecurity hardening | Enable TLS, segment gateways, restrict clients, and enable write protection |

### Design Guidelines

1. **Choose the gateway deliberately**: check channels per unit, cache behavior, session limits, and TLS support.
2. **Keep control on the analog or fieldbus path**: use HART-IP for asset data rather than closed-loop control.
3. **Plan IP addressing and segmentation**: dedicate a VLAN or zone and document gateway addresses and ports.
4. **Maintain DD/FDI packages**: match DD versions to installed device revisions.
5. **Limit polling**: use event-driven status checks (the "more status available" bit) rather than continuous heavy polling.
6. **Define write policy**: restrict who can write, log changes, and enable device write protect.
7. **Test failover**: verify client reconnection behavior and gateway redundancy options.
8. **Time synchronization**: keep audit-log and event timestamps consistent across systems.
9. **Document tag mapping**: align HART long tags with plant asset tags to avoid ambiguity.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Cannot connect to port 5094 | Firewall, wrong IP, server not enabled | Test with `nc` or `telnet`; check gateway service settings |
| Session initiation rejected | Session limit reached, wrong host type, TLS required | Review gateway session table and security settings |
| Session drops after idle time | Keep-alive not sent, timeout too short | Send keep-alive at half the inactivity timer |
| Command returns communication error | Device offline, wiring fault, multiplexer channel issue | Check loop resistance (typically 230 to 600 ohm), signal level, and HART connection |
| Slow responses | 1200 bit/s field link, many devices per channel | Reduce poll rate, use cached reads, add channels |
| Wrong or missing parameters in host | DD version mismatch | Compare device revision and DD/FDI package |
| Write command refused | Write protect enabled, insufficient authority | Check device write-protect status and session role |
| Devices missing from gateway list | Address conflicts, device not discovered, wireless join pending | Rescan, verify polling addresses, check WirelessHART network status |
| TLS handshake fails | Certificate expiry, wrong trust chain, clock error | Check certificates and time sync |
| Stale values | Gateway cache, low scan rate | Read timestamp or force a refresh where supported |

Useful tools: Wireshark (dissectors for HART-IP exist in some versions; otherwise inspect raw payloads on port 5094), HART modems and loop calibrators for field-side checks, vendor gateway diagnostics, and asset management system communication logs.

### Common Pitfalls

- Assuming HART-IP increases the speed of field device data: wired HART devices still respond at 1200 bit/s behind the gateway.
- Exposing port 5094 without TLS or network controls.
- Using HART-IP for time-critical control instead of the analog signal or a deterministic fieldbus.
- Ignoring gateway session limits when several applications connect simultaneously.
- Mismatched DD versions leading to incorrect parameter display.
- Forgetting write protection on safety-related instruments.
- Polling every variable of every device at high rates, overloading the multiplexer.
- Treating cached gateway data as live measurements.
- Not aligning HART long tags and plant asset tags.
- Overlooking that multiple primary masters are not permitted on the same loop segment without coordination.

**Conclusion**

HART-IP brings the installed base of HART instrumentation onto IP networks by carrying standard HART commands inside a session-managed, TCP/UDP-based message format on port 5094. It enables asset management, diagnostics, and NOA-style monitoring without dedicated multiplexer serial links, and it extends naturally to WirelessHART gateways and Ethernet-APL devices while retaining DD/FDI-based device integration. Successful deployments recognize that the field-side HART link often remains slow, secure the IP interface with TLS, segmentation, and write protection, keep control paths independent of HART-IP, and manage DD and firmware versions. Message details, limits, and security features vary by specification revision and vendor implementation, so consult the FieldComm Group HART-IP specification and product documentation for authoritative behavior.

**Related Topics**

- HART protocol fundamentals: FSK physical layer, frame format, and command structure
- WirelessHART network architecture and gateway management
- Ethernet-APL physical layer and profile design
- EDDL, FDI packages, and device integration technology
- NAMUR Open Architecture (NOA) and NE 107 diagnostics
- OPC UA information models for process instrumentation
- HART multiplexers and HART-enabled I/O systems
- IEC 62443 zones and conduits for process automation networks
- Certificate management and TLS for OT gateways
- Migration from 4-20 mA/HART to Ethernet-APL and PROFINET