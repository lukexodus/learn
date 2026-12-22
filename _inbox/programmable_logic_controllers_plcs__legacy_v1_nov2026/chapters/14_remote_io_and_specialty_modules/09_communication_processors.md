## Communication Processors


### Overview

A **communication processor (CP)** is a PLC module (or an integrated interface block) that has its own microprocessor, memory, and protocol stack, and handles communication tasks on behalf of the CPU. It terminates a network or serial link, runs the protocol (framing, addressing, retransmission, session management, security), and exchanges data with the CPU through the backplane, a shared memory area, or dedicated function blocks. Vendors use different names: communication processor (CP), communication module (CM), communication interface module, network interface card, or communication coprocessor.

A CP exists because communication is a time-consuming, interrupt-heavy workload. Without a dedicated processor, connection handling, packet parsing, and retransmission would consume CPU scan time and add jitter to the control program.

**Key Points**

- A CP offloads protocol processing from the CPU, so the control program keeps a predictable scan time.
- CPs extend a PLC with additional **networks** (Ethernet, PROFIBUS, serial, CAN, wireless/cellular), additional **connections**, or additional **services** (web server, FTP, email, VPN, firewall, OPC UA, MQTT).
- Data moves between CP and CPU through the backplane, process image, mailbox, or function blocks. Each path has its own timing and consistency rules.
- Network configuration (IP addressing, device names, node IDs, baud rate, connection resources) is often the main source of commissioning problems.
- A CP that connects to a plant or external network is a **security boundary** and needs hardening.
- Behavior, limits, resource counts, and terminology vary by vendor, firmware, and engineering-software version. Always verify against the device manual.

### Why Use a Communication Processor

| Reason | Explanation |
| --- | --- |
| Add a network type | The CPU lacks the required interface (for example PROFIBUS DP master, serial RS-485, CANopen, DeviceNet) |
| Add capacity | More Ethernet ports, more simultaneous connections, or more I/O devices than the CPU interface supports |
| Network segregation | Separate the control/I/O network from the plant (IT) network, with each on its own interface |
| Protocol offload | Handle heavy or specialized protocols such as Modbus master polling, ASCII/serial parsing, or OPC UA servers without loading the CPU |
| Security functions | Firewall, VPN, NAT, and certificate handling on a dedicated device |
| Remote access | Cellular or telecontrol links for remote sites |
| Legacy integration | Connect older equipment through serial or older fieldbuses |
| Specialty services | Web server, email, FTP, database or MQTT connectivity |

### Architecture

#### Functional Blocks

| Block | Function |
| --- | --- |
| Network interface (PHY and MAC, or transceiver) | Electrical and link-layer connection (Ethernet, RS-232/422/485, CAN, wireless) |
| Communication CPU | Runs the protocol stack and application services |
| Memory | Program/firmware flash, RAM for buffers and connection tables, non-volatile memory for configuration |
| Backplane interface | Exchanges data with the PLC CPU, using a dual-port memory, a bus controller, or a packet interface |
| Switch or multi-port logic | Some CPs include an integrated Ethernet switch with two or more ports |
| Real-time clock and time sync | Time stamping and synchronization (NTP, PTP, or vendor mechanisms) |
| Diagnostic and status indicators | LEDs, status registers, web diagnostics |
| Security engine | Hardware or software support for encryption, certificates, and filtering (in secure models) |
| Power supply | Backplane power or an external supply for isolated interfaces |

(svg_diagram) Placement of a communication processor between the CPU and networks:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="900" height="320" role="img">
<title>Communication Processor Between CPU and Networks (svg_diagram)</title>
<rect x="0" y="0" width="900" height="320" fill="#ffffff" />
<text x="450" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Communication Processor Between CPU and Networks (svg_diagram)</text>
<rect x="30" y="110" width="150" height="100" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="105" y="150" font-family="Arial, sans-serif" font-size="14" text-anchor="middle" fill="#111111">PLC CPU</text>
<text x="105" y="170" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">control program</text>
<line x1="180" y1="160" x2="290" y2="160" stroke="#111111" stroke-width="3" />
<text x="235" y="150" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">backplane</text>
<rect x="290" y="90" width="190" height="140" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="385" y="125" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Communication</text>
<text x="385" y="143" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">processor</text>
<text x="385" y="170" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">protocol stack</text>
<text x="385" y="186" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">buffers, connections</text>
<text x="385" y="202" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">security, services</text>
<line x1="480" y1="120" x2="600" y2="70" stroke="#166534" stroke-width="3" />
<line x1="480" y1="160" x2="600" y2="160" stroke="#1e3a8a" stroke-width="3" />
<line x1="480" y1="200" x2="600" y2="250" stroke="#92400e" stroke-width="3" />
<rect x="600" y="45" width="270" height="50" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="735" y="75" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Plant / IT Ethernet (HMI, SCADA, MES)</text>
<rect x="600" y="135" width="270" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="735" y="165" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Fieldbus (PROFIBUS, DeviceNet, CANopen)</text>
<rect x="600" y="225" width="270" height="50" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="735" y="255" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Serial devices (RS-232/485, Modbus RTU)</text>
</svg>

#### Data Exchange With the CPU

| Mechanism | Description | Timing and consistency notes |
| --- | --- | --- |
| Process image mapping | CP data appears as input/output addresses in the CPU process image | Updated per scan or per bus cycle; data consistency limited to a defined width |
| Function blocks (send/receive) | The program calls blocks that transfer a buffer to and from the CP | Asynchronous; the block reports busy, done, and error |
| Mailbox / dual-port memory | Shared memory area with a handshake | Needs toggling or sequence counters |
| Tag-based services | CP publishes or consumes named tags (for example OPC UA, CIP tags) | Update rates set in configuration |
| Interrupt/event | CP signals the CPU on receipt of a message | Allows event-driven handling |

The CP–CPU interface is often the bottleneck. A fast network does not help if the backplane transfer is limited to small blocks per scan.

### Communication Processor Types

| Type | Function | Typical use |
| --- | --- | --- |
| Ethernet CP | Adds Ethernet ports and TCP/IP, UDP, industrial Ethernet protocols | Extra network segment, more connections, PROFINET or EtherNet/IP controller or device |
| Fieldbus master CP | Acts as master/scanner on PROFIBUS DP, DeviceNet, CANopen, CC-Link, AS-Interface | Connect remote I/O, drives, and instruments |
| Fieldbus slave/adapter CP | Makes the PLC appear as a device on another controller's network | Controller-to-controller exchange |
| Serial CP | RS-232/422/485 with Modbus RTU, ASCII, or custom (freeport) protocols | Instruments, barcode readers, printers, drives |
| Gateway / protocol converter CP | Converts between two protocols | Legacy to modern network |
| Security CP | Firewall, VPN, and NAT on an Ethernet interface | Cell protection, remote access |
| Telecontrol / wireless CP | Cellular (4G/5G), radio, or satellite communication, with telecontrol protocols such as DNP3 and IEC 60870-5-104 | Remote stations, water, energy, oil and gas |
| OPC UA / MQTT / IT gateway CP | Publishes PLC data to IT or cloud systems | IIoT, data collection |
| Time-sensitive networking (TSN) / high-performance CP | Deterministic Ethernet with time synchronization | Motion and high-speed control [availability depends on product] |
| Dedicated motion or drive-bus CP | Real-time drive interface (for example SERCOS, EtherCAT) | Multi-axis systems |

#### Serial Communication Processors

Serial CPs handle byte-oriented links and are common for instruments and legacy devices.

| Interface | Signaling | Typical limits |
| --- | --- | --- |
| RS-232 | Single-ended, point-to-point | About 15 m at 19.2 kbit/s (nominal) |
| RS-422 | Differential, one driver and up to 10 receivers | Up to about 1200 m at low speed |
| RS-485 | Differential, multi-drop, half-duplex (2-wire) or full-duplex (4-wire) | Up to about 1200 m, 32 unit loads per segment without repeaters |

**Frame time and throughput**

For an asynchronous serial link with start, data, parity, and stop bits, the time for one character is:

$$t_c = \frac{N_{bits}}{f_{baud}}$$

**Example**

A link at 19200 baud with 1 start, 8 data, 1 parity, and 1 stop bit has $N_{bits} = 11$.

- $t_c = \frac{11}{19200} \approx 0.573\ \text{ms}$
- A 60-byte message takes $60 \cdot 0.573 \approx 34.4\ \text{ms}$
- Add turnaround and inter-frame silent times, and a request/response exchange with a 60-byte reply often takes more than 40 ms.

For Modbus RTU, a frame ends after a silent interval of at least $3.5$ character times, and at baud rates above 19200 the specification fixes it at 1.75 ms.

**Serial protocol modes**

| Mode | Description |
| --- | --- |
| Modbus RTU master/slave | CP polls devices (master) or answers polls (slave), usually with built-in function codes and configuration tables |
| ASCII / freeport | The program defines the framing, delimiters, and parsing, with the CP providing buffering and timeouts |
| Vendor protocols (for example 3964R or similar) | Block-check and handshake protocols implemented in the CP |
| Printer and barcode modes | Simple character streaming |

Termination and biasing resistors are required at the ends of an RS-485 segment, and the shield and signal reference connection must follow the CP manual.

#### Ethernet Communication Processors

An Ethernet CP typically provides one or more RJ45 ports (often an integrated switch) and supports multiple services simultaneously.

| Service or protocol | Purpose |
| --- | --- |
| TCP and UDP sockets | Open user communication with custom devices and applications |
| PROFINET IO controller/device | Real-time I/O exchange |
| EtherNet/IP scanner/adapter | CIP implicit and explicit messaging |
| Modbus TCP client/server | Register-based data exchange (port 502) |
| OPC UA server/client | Standardized, secure data access for IT and SCADA |
| MQTT client | Publish/subscribe to a broker for IIoT |
| S7 or other vendor-specific protocols | PLC-to-PLC and HMI/SCADA access |
| FTP/SFTP | File transfer, such as recipe or log files |
| SMTP | Email alarms |
| HTTP/HTTPS | Web diagnostics and embedded pages |
| SNMP | Network management and diagnostics |
| NTP/PTP | Time synchronization |
| DHCP, DNS, LLDP | Network configuration and discovery |

**Connection resources:** a CP has a finite number of simultaneous connections for each protocol. Exceeding it causes refused connections. Plan the number of clients (HMIs, SCADA, engineering tools, other PLCs) and the connections each one opens.

**Example: Connection Budget**

A CP supports 16 simultaneous TCP/OPC UA/HMI connections [assumed value]. Planned clients:

- 3 HMI panels at 2 connections each: 6
- 1 SCADA server at 4 connections: 4
- 1 engineering workstation: 1
- 2 PLC-to-PLC links: 2

Total: 13 connections, leaving 3 spare. Adding a second SCADA server at 4 connections would exceed the limit (17), so the design must reduce connections or use a CP with more capacity.

### Throughput and Timing

#### Ethernet Payload Time

On Fast Ethernet (100 Mbit/s), the time to send a frame of $L$ bytes (including overhead) is:

$$t_{frame} = \frac{8L}{R}$$

**Example**

A 1500-byte frame at 100 Mbit/s: $t_{frame} = \frac{8 \cdot 1500}{100 \times 10^6} = 120\ \mu\text{s}$. The wire speed is rarely the limit. The CP's stack and the CPU transfer rate usually dominate.

#### Cycle and Update Time

For cyclic exchange (for example PROFINET or EtherNet/IP), the effective data age seen by the program is approximately:

$$T_{age} \approx T_{scan,sender} + T_{update} + T_{scan,receiver}$$

Worst case adds one more scan at each end because an event can occur just after a sample. The update interval (RPI, update time, or send clock) should be as long as the process allows. Short intervals increase network and CP load.

#### Message-Based (Acyclic) Transfers

Send/receive blocks are asynchronous. A transfer typically needs several PLC scans, because the request goes to the CP in one scan, the CP completes the network exchange, and the completion is signaled in a later scan.

$$T_{transfer} \approx n_{scans} \cdot T_{scan} + T_{network} + T_{remote}$$

**Example**

A request/response exchange with a remote device needs 2 scans on each side (10 ms each), a 5 ms network time, and a 20 ms remote processing time. $T_{transfer} \approx 4 \cdot 10 + 5 + 20 = 65\ \text{ms}$. Programs that poll many devices must account for this per-transaction delay.

#### Modbus Polling Capacity

For a serial Modbus master with $N$ slaves and a per-slave exchange time of $t_{slave}$:

$$T_{poll} = N \cdot t_{slave}$$

**Example**

At 19200 baud, a read of 10 holding registers takes about $18.9 + 4.0 + 3.0 \approx 25.9\ \text{ms}$ per slave (request 8 bytes and response 25 bytes at 0.573 ms per character, two 2.0 ms inter-frame gaps, and an assumed 3 ms slave turnaround). With 12 slaves, $T_{poll} \approx 311\ \text{ms}$. Retries after timeouts add significantly to this figure, since a non-responding slave stalls the cycle for the full timeout period.

### Addressing and Configuration

| Network | Identification | Configuration notes |
| --- | --- | --- |
| Ethernet (IP) | IP address, subnet mask, gateway | Set by engineering tool, DHCP, BOOTP, or the program; avoid duplicate IPs |
| PROFINET | Device name plus IP | Name assigned through DCP; the controller matches by name |
| EtherNet/IP | IP address | Assigned by BOOTP/DHCP or a utility |
| PROFIBUS DP | Station address 0 to 125 | Set by switch or tool; baud rate set on the master |
| DeviceNet / CANopen | MAC ID or node ID | Baud rate must be uniform on the segment |
| Modbus RTU | Slave ID 1 to 247 | Baud rate, parity, and stop bits must match |
| Wireless/cellular | SIM, APN, credentials | Operator and security settings |

**Device description files** (GSD, GSDML, EDS, ESI, and similar) are imported into the engineering tool so that the CP and the connected devices are configured correctly. A version mismatch between the file and the firmware is a common source of module configuration faults.

**IP planning**

For a subnet with mask length $p$ bits (for example /24), the number of usable host addresses is:

$$N_{hosts} = 2^{32-p} - 2$$

**Example:** a /24 subnet gives $2^{8} - 2 = 254$ hosts. A /27 gives $2^{5} - 2 = 30$.

Typical practice assigns separate subnets to the plant network and the device (I/O) network, with the CP's two interfaces on different subnets. Routing between them is then an explicit decision, and the CP's routing and NAT behavior must be configured deliberately. Some CPs do not forward traffic between their interfaces unless this is enabled.

### Protocol Services in Detail

#### Open User Communication (TCP/UDP)

The program opens and manages sockets, so it must handle:

- **Connection roles:** active (client) or passive (server).
- **Framing:** TCP is a byte stream with no message boundaries. The application must define a length prefix or delimiter.
- **Timeouts and reconnection:** connections can drop without notice.
- **Buffer limits:** the maximum send and receive sizes are CP-specific.

**Example: Structured Text for a Send/Receive Wrapper**

The function block below uses an abstract send/receive interface. `CP_Send` and `CP_Recv` stand for the platform's communication blocks, and the names and parameters differ between vendors.

```pascal
FUNCTION_BLOCK FB_CommLink
VAR_INPUT
    Enable      : BOOL;
    Trigger     : BOOL;           // request a transfer
    Timeout     : TIME := T#2S;
END_VAR
VAR_OUTPUT
    Connected   : BOOL;
    Busy        : BOOL;
    Done        : BOOL;
    Error       : BOOL;
    ErrorCode   : WORD;
    RxValid     : BOOL;
END_VAR
VAR
    TxBuf       : ARRAY[0..63] OF BYTE;
    RxBuf       : ARRAY[0..63] OF BYTE;
    RxLen       : UINT;
    rtTrig      : R_TRIG;
    tWatch      : TON;
    tRetry      : TON;
    State       : INT := 0;     // 0 idle, 1 connecting, 2 connected, 3 waiting reply, 9 fault
END_VAR

rtTrig(CLK := Trigger);
tWatch(IN := (State = 1 OR State = 3), PT := Timeout);
tRetry(IN := (State = 9), PT := T#5S);

CASE State OF
    0:  // idle, wait for enable
        Connected := FALSE; Busy := FALSE;
        IF Enable THEN
            State := 1;
        END_IF;

    1:  // connecting (platform connection block called here)
        Busy := TRUE;
        // CP_Connect(...) -> sets Connected when established
        IF Connected THEN
            State := 2;
        ELSIF tWatch.Q THEN
            Error := TRUE; ErrorCode := 16#0001;   // connect timeout
            State := 9;
        END_IF;

    2:  // connected, wait for a request
        Busy := FALSE;
        IF NOT Enable THEN
            State := 0;
        ELSIF rtTrig.Q THEN
            Done := FALSE; Error := FALSE; RxValid := FALSE;
            // CP_Send(Data := TxBuf, Len := ...)
            State := 3;
        END_IF;

    3:  // wait for the reply
        Busy := TRUE;
        // CP_Recv(Data := RxBuf, Len => RxLen) -> sets RxValid
        IF RxValid THEN
            Done := TRUE; Busy := FALSE;
            State := 2;
        ELSIF tWatch.Q THEN
            Error := TRUE; ErrorCode := 16#0002;   // reply timeout
            State := 9;
        END_IF;

    9:  // fault: back off, then retry
        Busy := FALSE; Connected := FALSE;
        IF NOT Enable THEN
            Error := FALSE;
            State := 0;
        ELSIF tRetry.Q THEN
            Error := FALSE;
            State := 1;
        END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

The function block deliberately separates connection, request, and fault states, and applies a back-off delay before reconnecting so that a failed link does not flood the CP with connection attempts. The calls shown as comments depend on the platform. Also, buffer ownership during an active transfer and the exact semantics of the busy, done, and error outputs differ between products.

#### Modbus Master Operation

A Modbus master CP is typically configured with a poll table.

| Field | Meaning |
| --- | --- |
| Slave address / unit ID | Target device |
| Function code | 01 and 02 (read coils/discrete inputs), 03 and 04 (read holding/input registers), 05/06/15/16 (write) |
| Start address | First register (check 0-based versus 1-based documentation) |
| Quantity | Number of registers or bits |
| Poll interval | How often the request is sent |
| Timeout and retries | Wait time and retry count before the device is flagged as failed |
| Destination/source | Location in PLC memory for the data |

Register numbering conventions (such as "40001" for holding register address 0) vary between device manuals and can offset data by one. Multi-register values (32-bit integers and floats) require a known **byte order and word order**, which differ between devices and are often selectable in the CP.

#### OPC UA

An OPC UA server CP exposes PLC variables as nodes in an information model, with browsing, subscriptions, and built-in security (certificates, signing, and encryption).

- Subscriptions let clients receive data on change, with a configured sampling and publishing interval, instead of polling.
- Security policy and certificate trust must be configured on both server and client.
- The number of sessions, subscriptions, and monitored items is limited by the CP.

#### MQTT and Cloud Connectivity

An MQTT client CP publishes data to a broker and can subscribe to command topics.

- **Quality of service** levels 0, 1, and 2 trade delivery guarantees against overhead.
- **Last Will and Testament** reports an unexpected disconnect.
- Topic naming, payload format (often JSON), and the publish rate need a defined structure.
- TLS and client authentication should be enabled for any link that leaves the control network.

#### Telecontrol Protocols

Remote-station CPs support protocols designed for slow, unreliable links, such as DNP3 and IEC 60870-5-104. They support **report by exception**, event buffering with time stamps, and store-and-forward behavior when the link is down [feature sets vary by product].

### Redundancy and Availability

| Mechanism | Description |
| --- | --- |
| Dual CPs / redundant networks | Two CPs on independent networks, with the program or the protocol selecting the active one |
| Ring topology | Media redundancy protocols (for example MRP, DLR, or RSTP) recover from a cable break; recovery time depends on protocol and settings |
| PRP / HSR | Parallel redundancy, with zero-time recovery, using duplicated frames |
| Redundant controller pairs | CP in each controller, with switchover on failure [vendor-specific] |
| Link supervision | Heartbeat and watchdog functions to detect link loss |

The CP's behavior during switchover, such as whether connections survive or must be re-established, is product-specific and must be tested.

### Security

A CP with Ethernet connectivity is a network node and should be treated like other industrial network infrastructure.

| Measure | Description |
| --- | --- |
| Network segmentation | Separate control, supervisory, and enterprise networks into zones, connected through controlled conduits (zones and conduits model of IEC 62443) |
| Firewall and access lists | Allow only required IP addresses, protocols, and ports |
| Disable unused services | Web server, FTP, Telnet, SNMP v1/v2c, and discovery protocols when not needed |
| Credentials and roles | Replace default passwords, use role-based access where supported |
| Encrypted protocols | Use OPC UA security, HTTPS, SFTP, and MQTT over TLS; Modbus and many fieldbus protocols have no built-in authentication or encryption |
| VPN | Protect remote access and site-to-site links |
| Certificate management | Track expiry, trust lists, and revocation |
| Firmware management | Keep firmware current, verify the source, and follow vendor advisories |
| Logging and monitoring | Use syslog and SNMP traps with a monitoring system, and keep time synchronized |
| Physical protection | Lock cabinets, and disable unused ports where possible |

Commonly used ports include TCP 502 (Modbus TCP), TCP 44818 and UDP 2222 (EtherNet/IP), UDP 34964 (PROFINET context), TCP 4840 (OPC UA, default), and TCP 8883 (MQTT over TLS) [defaults can be changed]. Confirm the ports used by the actual product and restrict them at the firewall.

**Example: Firewall Rule Set (conceptual)**

| Rule | Source | Destination | Service | Action |
| --- | --- | --- | --- | --- |
| 1 | SCADA server (10.10.20.5) | CP (10.10.30.10) | OPC UA TCP 4840 | Allow |
| 2 | Engineering workstation (10.10.20.50) | CP | Engineering protocol and HTTPS | Allow |
| 3 | CP | Historian (10.10.20.8) | MQTT over TLS TCP 8883 | Allow |
| 4 | Any | CP | Any | Deny and log |

The addresses are illustrative.

### Time Synchronization

Distributed systems need a consistent time base for event logs and sequence-of-events analysis.

| Method | Typical accuracy | Notes |
| --- | --- | --- |
| NTP / SNTP | Milliseconds to tens of milliseconds | Common, simple |
| PTP (IEEE 1588) | Sub-microsecond to microsecond with hardware support | Used in motion, power systems, and TSN |
| Vendor-specific clock sync | Varies | Through the PLC network |
| GPS / IRIG-B | Microseconds | Telecontrol and substations |

The clock error across a network is the sum of the synchronization error and the timestamp resolution:

$$\Delta t_{total} \approx \Delta t_{sync} + \Delta t_{stamp}$$

Time-stamping at the source (in the CP or the I/O device) is more accurate than stamping at the receiving SCADA system.

### Diagnostics

| Level | Typical indicators |
| --- | --- |
| Module | Power, run, error, and maintenance LEDs, and module diagnostic alarms in the CPU |
| Port / link | Link, activity, speed, duplex, and error counters (CRC, collisions, dropped frames) |
| Connection | State (connected, closed, error), last error code, retry count |
| Protocol | Device status, station failure, communication timeout, exception responses (Modbus), CIP status codes |
| Network | Topology discovery (LLDP), SNMP statistics, packet capture |
| Resource | CPU load of the CP, memory use, number of open connections |
| Security | Authentication failures, blocked traffic, certificate errors |

A **mirrored port** on a managed switch with a packet analyzer (such as Wireshark) is one of the most effective methods for analyzing communication problems. Be aware that capturing industrial traffic on a live network should follow site policy, and mirroring can add load on the switch.

**Watchdog and heartbeat:** the program should supervise each link with a heartbeat counter or a timeout so that stale data is never used as live data.

### Commissioning Workflow

```mermaid
flowchart TD
    A["Define network architecture, protocols, and data list"] --> B["Plan addresses, names, subnets, and connection counts"]
    B --> C["Install CP, wire network, check termination and shielding"]
    C --> D["Install description files and set CP parameters"]
    D --> E["Download hardware configuration"]
    E --> F{"Link up and devices reachable?"}
    F -- "No" --> G["Check cabling, addresses, baud rate, firewall, config version"]
    G --> D
    F -- "Yes" --> H["Configure data mapping and function blocks"]
    H --> I["Test each data item end to end"]
    I --> J["Test timeouts, link loss, and reconnection"]
    J --> K["Apply security hardening and restrict services"]
    K --> L["Measure load, cycle times, and response"]
    L --> M["Document and back up configuration and firmware versions"]
```

**Example: Bringing Up a Serial Modbus Master**

1. Wire RS-485 with shielded twisted pair in a daisy chain, with termination at both physical ends and biasing at one point.
2. Set the CP's baud rate, parity, and stop bits to match every slave, and give each slave a unique address.
3. Configure the poll table with function codes, start addresses, and quantities taken from each slave's register map, and select the byte and word order.
4. Download the configuration and check the CP's status and error counters for each slave.
5. Compare the values received with a reference reading on the device display, and force a known value to confirm write operations.
6. Disconnect one slave to confirm that the PLC sees the communication-failure flag and that the other slaves keep updating without a large delay.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| CP not recognized by the CPU | Wrong module type or firmware, configuration mismatch, seating problem | Compare the hardware configuration with the installed module, and reseat |
| No communication at all | Wrong IP, subnet, or gateway, duplicate IP, cable fault, switch or VLAN issue | Verify addresses with ping and ARP, check the link LED, check the VLAN |
| Intermittent timeouts | Network congestion, bad cable or connector, EMC, overloaded CP, short timeouts | Check error counters, cable quality, the load, and timeout values |
| Connection refused or dropped | Connection limit reached, firewall block, wrong port | Count active connections, check the firewall rules and port configuration |
| Data is shifted or garbled | Byte or word order, register offset by one, data type mismatch | Verify the map, byte order, and 0-based versus 1-based addressing |
| Values update slowly | Poll table too large, timeouts of failed devices stalling the cycle, long update interval | Remove failed nodes, reduce the retry count, split poll groups |
| PROFINET device not found | Device name mismatch or not assigned | Assign the name, and check the subnet |
| Serial frames corrupted | Baud rate or parity mismatch, missing termination, noise, ground issues | Check the settings, termination, shield, and cable routing |
| Function block stays busy | Missing completion, wrong handshake, buffer not released | Check the block call pattern, the reset of the request input, and the error code |
| Works at first, then stops after hours | Connection leak, watchdog not retriggered, DHCP lease expiry, certificate expiry | Check connection state, use static IPs, check certificate dates |
| Cannot reach the PLC from the plant network | Routing or NAT not configured, firewall rule missing | Verify the routing table and the rules, and test from both sides |
| Time stamps are inconsistent | Time sync not working, time zone or daylight settings | Check the NTP/PTP status and time zone configuration |

### Selection Checklist

- Network type, speed, and the number of ports (and whether an integrated switch is present).
- Protocols and roles supported (controller/device, client/server, master/slave).
- Maximum connections, devices, and data per connection, with margin for growth.
- Data exchange method with the CPU (process image size, function-block transfer limits, update times).
- Compatibility with the CPU family, firmware, and engineering software.
- Security features: firewall, VPN, secure protocols, certificate support, role-based access.
- Redundancy options: ring protocols, PRP/HSR, dual CPs.
- Time synchronization support and accuracy.
- Diagnostic features: web server, SNMP, counters, packet statistics.
- Environmental ratings, isolation, hazardous-area approvals, and operating temperature range.
- Hot-swap and configuration backup or restore support.
- Long-term availability, firmware update policy, and vendor support.

### Best Practices

- Plan the network, addresses, names, and connection counts before configuring.
- Separate control and plant networks, and treat the CP as a security boundary.
- Choose the longest update interval that the process allows, and avoid overloading the CP.
- Verify byte order, word order, and register addressing for every connected device.
- Supervise each link with a heartbeat or timeout, and flag stale data as invalid.
- Use a back-off delay for reconnection attempts to avoid flooding a recovering device or network.
- Keep communication function blocks in a periodic, well-structured program, with clear handling of busy, done, and error states.
- Disable unused services, change default credentials, and manage certificates and firmware.
- Define the process response to communication loss (hold, substitute, or safe state) as part of the risk assessment.
- Capture and keep documentation: address plan, mapping tables, firewall rules, parameters, and firmware versions.
- Test failure cases (cable removal, device power loss, switchover) during commissioning.

**Conclusion**

Communication processors give a PLC additional networks, connections, and services while protecting the CPU scan from protocol workload. Reliable use depends on matching protocol, physical layer, and addressing, planning connection and throughput budgets, understanding how data moves between the CP and the CPU, securing the interfaces, supervising links with watchdogs, and testing how the system behaves when communication fails.

**Related Topics**

- Industrial Ethernet protocols: PROFINET, EtherNet/IP, Modbus TCP, EtherCAT
- Serial communication: RS-232/485 wiring, Modbus RTU, and freeport protocols
- OPC UA information models, security, and subscriptions
- MQTT and Sparkplug for IIoT data collection
- Network redundancy: MRP, DLR, RSTP, PRP, and HSR
- Industrial network security and IEC 62443 zones and conduits
- Time synchronization: NTP, PTP, and sequence-of-events recording
- Remote telemetry, DNP3, and IEC 60870-5-104
- Managed switches, VLANs, and network diagnostics with packet capture
- Gateways and protocol conversion between fieldbuses