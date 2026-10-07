## PLC-to-HMI communication configuration


### Overview

PLC-to-HMI communication configuration is the process of establishing, parameterizing, and validating the data link through which a Human-Machine Interface (HMI) reads values from, and writes commands to, a Programmable Logic Controller (PLC). Every value an operator sees and every button an operator presses depends on this link. A misconfigured link produces stale data, wrong values, slow screens, or commands that never arrive, often without an obvious error message.

The link has several layers, and each must be configured correctly:

| Layer | Question it answers | Typical configuration items |
| --- | --- | --- |
| Physical | How are the devices wired or connected? | Ethernet cable, serial cable, wireless link, connectors, shielding |
| Data link / network | How are devices addressed on the network? | IP address, subnet mask, gateway, VLAN, station number, baud rate |
| Transport | How is data carried between endpoints? | TCP or UDP, port numbers, connection limits |
| Application protocol | How are requests and data formatted? | Modbus, EtherNet/IP, PROFINET, S7, OPC UA, vendor drivers |
| Data mapping | Which PLC memory maps to which HMI tag? | Addresses, data types, byte order, scaling, access mode |

**Key Points**

- Communication is configured on both sides. The PLC must expose the data and permit the connection, and the HMI must define a matching connection and tags.
- Most "wrong value" faults are data-mapping errors (data type, byte or word order, scaling), not network faults.
- Protocol names, driver options, default ports, and connection limits differ by vendor, model, and firmware version, so confirm details in the product documentation.
- Industrial protocols differ widely in built-in security. Network design and access control protect the link when the protocol itself cannot.

### Communication Architecture

```mermaid
flowchart LR
    PLC[PLC: program memory, tags, data blocks] --> IF[PLC Communication Interface: Ethernet port, serial port, fieldbus]
    IF --> NET[Network: switch, cable, or serial line]
    NET --> DRV[HMI Driver / Connection Object]
    DRV --> TAGDB[(HMI Tag Database)]
    TAGDB --> SCR[Screens, Alarms, Trends, Recipes]
    SCR --> OP[Operator]
    OP --> TAGDB
    TAGDB --> DRV
    DRV --> NET
```

Reads flow from the PLC to the HMI at the HMI's polling rate (or on change, for protocols that support subscriptions). Writes flow back through the same connection. Some protocols, such as OPC UA, support subscriptions where the server reports changes, which reduces polling load.

### Communication Models

| Model | Description | Example | Consideration |
| --- | --- | --- | --- |
| Client/server polling | HMI (client) repeatedly requests values from the PLC (server) | Modbus TCP, many vendor-native drivers | Simple, load grows with tag count and rate |
| Subscription / report by exception | Server sends values when they change | OPC UA subscriptions | Lower traffic, needs server support |
| Producer/consumer (cyclic I/O) | Devices exchange data at fixed intervals | EtherNet/IP implicit messaging, PROFINET IO | Deterministic, mainly for controller-to-device I/O |
| Explicit messaging | Request/response on demand | EtherNet/IP explicit, S7 read/write | Typical for HMI data access |
| Gateway / middleware | An intermediate server translates between protocols | OPC server, protocol gateway | Adds a component to maintain and secure |

### Physical and Network Layer Configuration

#### Ethernet

| Item | Guidance |
| --- | --- |
| IP addressing | Assign each device a unique static address in the same subnet, or use documented DHCP reservations. Avoid duplicate addresses |
| Subnet mask | Must match across devices that communicate directly |
| Gateway | Required only when crossing subnets |
| Cabling | Use shielded industrial cable where required, respect length limits (commonly 100 m for copper Ethernet), and use appropriate connectors |
| Switches | Use industrial managed switches where diagnostics, VLANs, or redundancy are needed |
| Network documentation | Keep an address table listing every device, IP, and function |

A subnet check can be automated. Two devices reach each other directly only when they share a network under the same mask:

**Example** (verifying that HMI and PLC addresses share a subnet):

```python
import ipaddress

def same_subnet(ip_a, ip_b, mask):
    net_a = ipaddress.ip_network(f"{ip_a}/{mask}", strict=False)
    net_b = ipaddress.ip_network(f"{ip_b}/{mask}", strict=False)
    return net_a == net_b

print(same_subnet("192.168.10.20", "192.168.10.50", "255.255.255.0"))
print(same_subnet("192.168.10.20", "192.168.20.50", "255.255.255.0"))
```

**Output**

```text
True
False
```

#### Serial (RS-232, RS-422, RS-485)

| Item | Guidance |
| --- | --- |
| Standard | RS-232 is point-to-point, RS-422 and RS-485 support longer distances and multi-drop |
| Baud rate | Must match on all devices (for example, 9600 or 19200) |
| Data bits, parity, stop bits | Must match, for example 8 data bits, even parity, 1 stop bit, written 8E1 |
| Station / slave address | Unique per device on a multi-drop bus |
| Termination and biasing | RS-485 buses typically need termination at both ends and biasing resistors, per the device documentation |
| Wiring | Twisted pair, shield grounded per manufacturer guidance, keep away from power cables |

Serial links are slower than Ethernet. The approximate time to transmit a frame of $n$ bytes is:

$$T_{frame} \approx \frac{n \times b_{char}}{baud}$$

where $b_{char}$ is the number of bits per character including start, parity, and stop bits (commonly 10 to 12). At 9600 baud with 11 bits per character, a 20-byte frame takes about $20 \times 11 / 9600 \approx 23$ ms, before protocol turnaround delays.

#### Wireless

Use a site survey, encryption (WPA2-Enterprise or WPA3-Enterprise), and segmentation. Latency and dropouts are less predictable than wired links, so avoid wireless for time-critical control functions.

### Protocol Selection and Configuration

| Protocol | Typical ecosystem | Data model | Common transport / port | Notes |
| --- | --- | --- | --- | --- |
| Modbus TCP | Multi-vendor | Flat registers and coils | TCP 502 | Simple, widely supported, no native security |
| Modbus RTU | Multi-vendor | Flat registers and coils | Serial | Master/slave, one request at a time per bus |
| EtherNet/IP (CIP) | Rockwell and others | Symbolic tags or assemblies | TCP 44818 (explicit), UDP 2222 (implicit) | Tag-name access on supported controllers |
| PROFINET | Siemens and others | IO data and diagnostics | Ethernet Layer 2 and UDP/TCP | Mostly device I/O, HMI often uses S7 or OPC UA |
| S7 communication | Siemens | Data blocks, symbolic or absolute | TCP 102 | Access settings on the PLC may need enabling |
| OPC UA | Multi-vendor | Browsable typed nodes | Commonly TCP 4840 | Supports security modes and subscriptions |
| MQTT / Sparkplug | IIoT | Publish/subscribe topics | TCP 1883 or 8883 (TLS) | Common for edge and cloud integration |
| Vendor-native driver | Single vendor | Optimized for the PLC family | Varies | Often the simplest for machine-level panels |

Port numbers above are common defaults. Actual ports, driver names, and required PLC-side settings depend on the vendor and firmware.

#### Choosing a Protocol

1. Prefer the vendor-native driver when the HMI and PLC share a vendor, since it is usually optimized and supports symbolic tags.
2. Prefer OPC UA for multi-vendor integration, browsing, and security features.
3. Use Modbus for simple or third-party devices, understanding its lack of authentication and encryption.
4. Match the protocol to the required data volume and update rate, and to the security posture of the site.

### Configuring the Connection

#### PLC-Side Configuration

| Task | Description |
| --- | --- |
| Set the communication interface | Assign IP address or serial parameters to the PLC port |
| Enable the required service | Some controllers require enabling the protocol server, for example a Modbus server or S7 access permission |
| Configure access protection | Set the controller's protection level and connection permissions consistent with the security design |
| Create the data area | Define the data blocks, tags, or register ranges the HMI will use |
| Allocate connection resources | Ensure the PLC supports enough simultaneous connections for all clients |
| Optimize access | Where supported, use non-optimized or explicitly addressed data for drivers that require absolute addressing |

#### HMI-Side Configuration

| Parameter | Description |
| --- | --- |
| Driver / protocol | Selects the communication driver |
| Device address | PLC IP address or station number, plus rack/slot or path where applicable |
| Port | Transport port if not the default |
| Timeout | Time to wait for a response before declaring a failure |
| Retries | Number of retries before the connection is marked bad |
| Polling / update rate | How often data is requested |
| Byte and word order | Ordering for multi-byte and multi-register values |
| Connection monitoring | Heartbeat or status tag to detect communication loss |
| Maximum request size | Largest block read per request |

**Example** (a generic connection definition; field names are illustrative and must be adapted to the platform):

```json
{
  "connection": "PLC_Line1",
  "driver": "ModbusTCP",
  "address": "192.168.10.50",
  "port": 502,
  "unit_id": 1,
  "timeout_ms": 1000,
  "retries": 3,
  "poll_rate_ms": 500,
  "word_order": "big",
  "max_block_registers": 100
}
```

### Data Mapping

#### Addressing Methods

| Method | Description | Advantage | Drawback |
| --- | --- | --- | --- |
| Absolute addressing | Uses register number or memory offset | Works with any device | Fragile when memory layout changes |
| Symbolic addressing | Uses PLC tag or variable names | Readable, resilient | Needs support and import or browse |
| Structured (UDT) addressing | Maps a whole structure to a structured HMI tag | Consistent, scalable | Requires matching structures |
| Browse / import | Reads the PLC symbol list into the HMI | Fast, fewer typos | Depends on PLC naming quality |

**Example** (generic mapping table; syntax varies by vendor):

```text
HMI Tag              PLC Address / Path              Type    Access
Tank1_Level_PV       HR40001 (2 regs)                Float32 Read
Tank1_Level_SP       HR40003 (2 regs)                Float32 ReadWrite
Pump1_Run_Sts        Coil 00010                      Bool    Read
Pump1_Start_Cmd      Coil 00011                      Bool    Write
Line2_Speed          DB10.DBD4                       Real    Read
Mixer_Speed_SP       Program:Main.Mixer.Speed_SP     Real    ReadWrite
```

#### Data Types and Byte Order

The HMI tag data type must match the PLC data type and layout. A 32-bit value stored in two 16-bit registers can be ordered in four ways depending on byte and word order.

| Order | Register 1 | Register 2 | Common name |
| --- | --- | --- | --- |
| Big-endian (ABCD) | High word | Low word | Standard |
| Word-swapped (CDAB) | Low word | High word | Common in Modbus devices |
| Byte-swapped (BADC) | Swapped bytes, high word | Swapped bytes, low word | Less common |
| Little-endian (DCBA) | Reversed | Reversed | Less common |

A mismatch produces a plausible but wrong value with no error, which makes byte order a frequent commissioning fault.

**Example** (decoding two Modbus registers as a 32-bit float under different orders):

```python
import struct

regs = [0x41C8, 0x0000]   # represents 25.0 as IEEE 754 float (0x41C80000)

def decode(regs, word_swap=False):
    hi, lo = (regs[1], regs[0]) if word_swap else (regs[0], regs[1])
    raw = struct.pack(">HH", hi, lo)
    return struct.unpack(">f", raw)[0]

print("Big-endian:  ", decode(regs, word_swap=False))
print("Word-swapped:", decode(regs, word_swap=True))
```

**Output**

```text
Big-endian:   25.0
Word-swapped: 5.740162e-41
```

Reading with the wrong word order gives a meaningless value, which is a useful symptom to recognize during troubleshooting.

#### Scaling

Analog values often arrive as raw counts. Apply scaling in one place only, either the PLC or the HMI, to avoid double scaling:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}} \times (EU_{max} - EU_{min})$$

Raw count ranges depend on the analog module (for example, 0 to 27648 on some families, other ranges on others), so confirm in the module documentation.

### Performance Tuning

The HMI reads values in blocks. Fewer, larger, contiguous requests are faster than many small ones.

$$T_{cycle} \approx N_{requests} \times T_{request}$$

Here $N_{requests}$ is the number of block requests per polling cycle and $T_{request}$ is the average round-trip time per request. [Inference: real cycle time also includes driver overhead, PLC response time, and network conditions, so measure on the actual system.]

| Technique | Effect |
| --- | --- |
| Group related tags in contiguous PLC memory | Fewer block requests |
| Assign scan classes (fast, medium, slow) | Lower load, faster values where needed |
| Poll only tags used on visible screens or logged | Reduces traffic where the runtime supports it |
| Use subscriptions where available | Sends data only on change |
| Avoid mixing very fast and very slow tags in one block | Prevents over-polling slow data |
| Limit the number of simultaneous HMI clients per PLC | Respects PLC connection limits |
| Use dedicated network segments for HMI traffic | Avoids contention with other traffic |

**Example** (estimating block requests by grouping addresses):

```python
def count_blocks(addresses, max_span=100):
    """Group sorted register addresses into blocks no wider than max_span."""
    addresses = sorted(addresses)
    blocks, start = 0, None
    for a in addresses:
        if start is None or a - start >= max_span:
            blocks += 1
            start = a
    return blocks

scattered = [0, 300, 700, 1200, 1900]
contiguous = list(range(0, 50))
print("Scattered tags  ->", count_blocks(scattered), "requests")
print("Contiguous tags ->", count_blocks(contiguous), "requests")
```

**Output**

```text
Scattered tags  -> 5 requests
Contiguous tags -> 1 requests
```

### Handshaking and Command Design

Commands and events must survive slow polling and dropped connections.

| Pattern | Description |
| --- | --- |
| Latched command with PLC reset | HMI sets a command bit and the PLC logic acts, then clears it, so a lost connection cannot leave it stuck |
| Request/acknowledge handshake | HMI sets a request, PLC sets an acknowledge, HMI clears the request, PLC clears the acknowledge |
| Heartbeat (watchdog) | A counter or toggling bit changes periodically so each side detects a stopped partner |
| Recipe transfer with validation | Values are written, then a "valid" or "done" flag confirms the PLC accepted the set |
| Write-then-verify | HMI reads back a written value to confirm |

**Example** (structured-text-style logic for a heartbeat and communication-fail detection in the PLC; adapt syntax to the platform):

```text
// HMI increments HMI_Heartbeat each second.
// PLC checks that the value keeps changing.

IF HMI_Heartbeat <> Last_Heartbeat THEN
    Last_Heartbeat := HMI_Heartbeat;
    WatchdogTimer(IN := FALSE);
ELSE
    WatchdogTimer(IN := TRUE, PT := T#5s);
END_IF;

HMI_Comm_Fault := WatchdogTimer.Q;
```

Where a fault occurs, the process should move to a defined safe or holding state through PLC logic. The HMI is not a safety layer, so interlocks and protective functions remain in the PLC or safety system.

### Redundancy and Reliability

| Feature | Description |
| --- | --- |
| Redundant network paths | Ring topologies with protocols such as MRP or RSTP, or parallel networks such as PRP, where supported |
| Redundant HMI servers | Primary and standby SCADA servers with failover |
| Redundant PLC connections | HMI switches to a backup controller or path on failure |
| Store-and-forward | Data buffered locally during an outage and forwarded on reconnection |
| Connection status indication | Visible communication-loss indicator on every screen |
| Stale-data handling | Values marked as bad quality and visually distinguished after a timeout |

Failover times and behavior depend on the protocol and product, so verify them by test rather than by datasheet alone.

### Security of the Communication Link

| Control | Description |
| --- | --- |
| Network segmentation | Separate HMI/PLC traffic from enterprise networks, consistent with the zones-and-conduits concept of IEC 62443 |
| Firewall rules | Permit only required protocols, ports, and addresses |
| Encryption and authentication | Use OPC UA security modes, TLS-secured protocols, or VPN tunnels where supported |
| Controller access protection | Enable connection permissions and passwords on the PLC, and disable unused services |
| Change of defaults | Replace default credentials and disable unused ports |
| Monitoring | Watch for unexpected connections and write attempts |

Many legacy protocols, such as plain Modbus TCP, have no authentication, so any device that reaches the port can read or write. Segmentation and access control are therefore essential.

### Commissioning Workflow

```mermaid
flowchart TD
    A[Collect device list, protocols, addresses, and I/O map] --> B[Assign IP or serial parameters and document them]
    B --> C[Verify physical link: cable, port LEDs, ping]
    C --> D[Enable protocol service and access on PLC]
    D --> E[Create HMI connection with matching parameters]
    E --> F[Test communication with a single tag]
    F --> G{Value correct?}
    G -- No --> H[Check address, type, byte order, scaling, access rights]
    H --> F
    G -- Yes --> I[Import or create all tags and assign scan classes]
    I --> J[Verify reads and writes against PLC online monitor]
    J --> K[Test failure cases: cable pull, PLC stop, restart]
    K --> L[Tune update rates and measure performance]
    L --> M[Back up projects and record final settings]
```

### Testing and Verification

| Test | Method |
| --- | --- |
| Physical link | Check link LEDs, cable integrity, and serial wiring |
| Network reachability | Ping the PLC from the HMI network, and confirm no address conflicts |
| Port availability | Confirm the target port is open using an approved tool and with authorization |
| Read accuracy | Compare HMI values with the PLC online monitor at several points |
| Write accuracy | Write test values and confirm arrival in the PLC |
| Data type and order | Test values that expose byte and word order, such as known floats |
| Scaling | Inject known raw values or use a calibrator on the loop |
| Update rate | Change a value and time how long the HMI takes to show it |
| Failure handling | Disconnect the network, stop the PLC, and restart each device, then confirm indication and recovery |
| Connection limits | Connect the maximum expected number of clients |
| Time synchronization | Confirm PLC and HMI clocks agree so events line up |

Testing on live equipment must follow site safety and change-control procedures. Some legacy devices react badly to network scanning, so coordinate testing.

### Common Problems and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No communication at all | Wrong IP or subnet, cable fault, firewall block, protocol service disabled on PLC | Ping, link LEDs, firewall rules, PLC service settings |
| Intermittent dropouts | Cable or connector fault, EMI, network congestion, timeout too short | Cable test, error counters, timeout and retry settings |
| Values wrong but plausible | Data type, byte or word order, or scaling mismatch | Compare with PLC monitor, review order and scaling settings |
| Value updates slowly | Slow scan class, too many tags, overloaded connection | Update rate, tag count, block grouping |
| Writes have no effect | Read-only access, PLC logic overwriting the value, permission missing | Tag access mode, PLC program, security permissions |
| Communication fails after PLC download | Address layout changed, optimized access setting changed, tags renamed | Re-import tags, review addressing mode |
| Serial link errors | Baud or parity mismatch, missing termination, duplicate station address | Parameters on both ends, termination, address table |
| Connection refused | PLC connection limit reached, or access protection blocks the client | Connection count, PLC protection settings |
| Stale values shown as good | No quality handling or watchdog | Add quality indication and a heartbeat |
| Duplicate address conflicts | Two devices with the same IP | Check address table and switch tables |

### Documentation

Keep the following under version control with the project files:

1. Network address table (device, IP, subnet, function, location).
2. Connection parameters for every driver (protocol, port, timeout, poll rate, byte order).
3. Tag mapping list (HMI tag, PLC address, type, scaling, access).
4. Protocol and service settings enabled on each PLC.
5. Firewall rules and network diagrams.
6. Test results and known limitations.

### Best Practices

1. Document addresses and mappings before configuring, and keep names consistent between PLC and HMI where possible.
2. Prefer symbolic or structured addressing when the platform supports it.
3. Apply scaling in only one place.
4. Group tags in contiguous memory and use scan classes matched to need.
5. Use latched commands, handshakes, and heartbeats so slow or lost communication cannot leave the process in an unsafe state.
6. Keep interlocks and protective logic in the PLC or safety system.
7. Show communication status and mark stale data visibly.
8. Segment networks, restrict traffic, and use encrypted, authenticated protocols where available.
9. Test failure cases, not only normal operation.
10. Back up projects and record final communication settings after commissioning.

**Conclusion**

PLC-to-HMI communication configuration links a physical or network connection, a protocol and driver, and a precise mapping of PLC data to HMI tags. Reliable results come from matching addresses and parameters on both sides, choosing an appropriate protocol, defining data types, byte order, and scaling correctly, and tuning update rates against network and PLC capacity. Handshaking, heartbeats, and clear communication-loss indication make the system behave predictably when the link fails, while segmentation, access control, and encryption protect it. Systematic commissioning, failure testing, and documentation keep the configuration maintainable over the life of the plant.

**Related Topics**

- HMI software and tag database configuration
- OPC UA information modeling, subscriptions, and security
- Modbus TCP and RTU register mapping
- EtherNet/IP and PROFINET communication concepts
- Industrial Ethernet network design and redundancy (RSTP, MRP, PRP)
- Network segmentation and IEC 62443 zones and conduits
- Time synchronization (NTP, PTP) for events and logging
- Recipe management and data handshaking
- Protocol gateways and OPC server configuration
- Diagnostics and troubleshooting tools for industrial networks