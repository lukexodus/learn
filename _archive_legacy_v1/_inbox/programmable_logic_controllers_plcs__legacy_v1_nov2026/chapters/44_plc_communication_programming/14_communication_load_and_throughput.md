## Communication Load and Throughput


### Overview

**Communication load** is the share of a communication resource that traffic consumes. The resource can be network bandwidth, a serial link's time, a PLC's communication processor, the CPU time reserved for communication, a connection or session table, or a message buffer. **Throughput** is the amount of useful data actually delivered per unit time, usually expressed in bytes per second, registers per second, tags per second, or transactions per second.

PLC communication differs from office networking because the traffic is mostly small, periodic, and time-critical. A single message may carry 4 bytes of payload inside 60 or more bytes of headers. The practical limit is therefore usually **latency, per-message overhead, or processing capacity** rather than raw link speed.

Load problems rarely appear as a clean failure. They appear as symptoms:

- Update times that grow gradually as devices are added.
- Intermittent timeouts at busy moments, such as shift start or recipe download.
- Scan time increases when communication tasks compete with the control task.
- HMI screens that refresh slowly or show stale values.
- Connection refusals when a device reaches its connection limit.
- Lost or delayed messages that trigger heartbeat timeouts.

**Key Points**

- Load must be **calculated before commissioning** and **measured after**, since both link utilization and endpoint capacity can be the bottleneck.
- The effective payload fraction of a link is typically small. Overhead per message often exceeds the data.
- Utilization near the link limit raises latency and jitter sharply, so a design target well below 100 percent is used.
- Block transfers, event-driven or change-based reporting, and polling groups reduce load.
- A PLC's communication capacity (connections, messages per second, communication CPU share) is usually a harder limit than the wire.
- Figures such as maximum connections, packet rates, and communication time slices vary by product and firmware, so use vendor documentation for the actual numbers.

### Load and Throughput Concepts

| Term | Definition | Typical unit |
| --- | --- | --- |
| **Bandwidth** | Raw capacity of the link | bit/s |
| **Utilization** | Fraction of the link capacity used by traffic | percent |
| **Payload throughput** | Useful application data delivered per second | byte/s |
| **Goodput** | Payload delivered correctly, excluding overhead and retransmissions | byte/s |
| **Latency** | Time from sending a request until the data is available at the destination | ms |
| **Jitter** | Variation of latency from one message to the next | ms |
| **Update time** | Time between successive refreshes of the same value at the consumer | ms |
| **Packet rate** | Number of packets or frames handled per second | packets/s |
| **Connection count** | Number of simultaneous sessions or connections held | count |

Bandwidth, throughput, and latency are related but separate. A 100 Mbit/s link can still deliver a Modbus value only a few times per second if the client polls devices one at a time with long response timeouts.

### Where the Bottlenecks Lie

```mermaid
flowchart LR
    A[Application Logic] --> B[Communication Task or Instruction Queue]
    B --> C[Protocol Stack]
    C --> D[Communication Processor or NIC]
    D --> E[Network Medium]
    E --> F[Switch or Gateway]
    F --> G[Remote Device Stack]
    G --> H[Remote Application and Memory]
    B -.limited queue depth.-> B
    C -.limited connections and CPU share.-> C
    E -.bandwidth and collisions on serial or shared media.-> E
    G -.limited response rate.-> G
```

| Stage | Typical limit |
| --- | --- |
| Application | Number of communication instructions or requests triggered per scan |
| Instruction queue | Maximum number of concurrent or pending messages |
| Protocol stack | CPU time slice for communication, maximum number of connections |
| Communication processor or NIC | Packet rate, buffer memory |
| Medium | Bandwidth, half-duplex serial turnaround, shared-medium contention |
| Switch or gateway | Packet rate, serial-line conversion speed, buffering |
| Remote device | Response time, concurrent requests supported, processing priority of the communication task |

The slowest stage governs the system. A fast Ethernet link feeding a Modbus gateway that talks to a 9600 baud serial bus runs at the serial bus speed.

### Overhead and Payload Efficiency

Every protocol wraps payload in headers. The **efficiency** of a message is:

$$\eta = \frac{L_{payload}}{L_{payload} + L_{overhead}}$$

where $L_{payload}$ is the useful application data in bytes and $L_{overhead}$ is the sum of all headers, trailers, and framing bytes.

#### Ethernet and TCP/IP Overhead

For a TCP segment on Ethernet, the commonly cited per-frame overhead is:

| Layer | Bytes |
| --- | --- |
| Ethernet preamble and start delimiter | 8 |
| Ethernet header | 14 |
| IPv4 header (no options) | 20 |
| TCP header (no options) | 20 |
| Ethernet frame check sequence | 4 |
| Inter-frame gap (equivalent time) | 12 |
| **Total before the application payload** | **78** |

The minimum Ethernet frame is 64 bytes (excluding preamble), so short payloads are padded.

**Example: Modbus TCP read of 10 holding registers**

- Modbus request payload: MBAP header 7 bytes + PDU 5 bytes = 12 bytes
- Modbus response payload: MBAP header 7 bytes + PDU (function, byte count, 20 data bytes) 22 bytes = 29 bytes
- Request on the wire: $12 + 78 = 90$ bytes (above the minimum frame size after accounting for headers, so no padding is needed)
- Response on the wire: $29 + 78 = 107$ bytes
- Total per transaction: $90 + 107 = 197$ bytes, plus TCP acknowledgment frames if they are not piggybacked on the response, which adds up to roughly 66 bytes each

The useful data is 20 bytes, so:

$$\eta \approx \frac{20}{197} \approx 10\%$$

Reading 120 registers (240 data bytes) in one request raises the efficiency substantially because the overhead is shared:

- Request: $12 + 78 = 90$ bytes. Response: $(7 + 2 + 240) + 78 = 327$ bytes. Total 417 bytes for 240 data bytes.

$$\eta \approx \frac{240}{417} \approx 58\%$$

This is why larger blocks improve throughput. The cost is that a single response now covers more data, so one failed request loses more data and the response takes longer on slow links.

#### Serial Link Overhead

Modbus RTU frames add an address byte, a function code, and a 2-byte CRC, and use 11 bits per character (start, 8 data, parity, stop).

$$T_{frame} = \frac{N_{bytes} \cdot 11}{BR}$$

where $N_{bytes}$ is the number of bytes in the frame and $BR$ is the baud rate. Add the interframe silent time of at least 3.5 character times, and the server's turnaround time, for every transaction.

### Link Utilization Calculation

For a link with capacity $C$ (bit/s), the utilization from a set of periodic messages is:

$$U = \frac{\sum_{i=1}^{n} \frac{8 \cdot L_i}{T_i}}{C}$$

where $L_i$ is the total on-the-wire size in bytes of message $i$ (including all overhead and any acknowledgment traffic) and $T_i$ is its repetition period in seconds.

**Example: A line of 20 devices, each polled every 100 ms with a 197-byte Modbus TCP transaction**

- Traffic per device: $8 \times 197 / 0.1 = 15{,}760$ bit/s
- Total: $20 \times 15{,}760 = 315{,}200$ bit/s, about 0.32 Mbit/s
- On a 100 Mbit/s link: $U = 0.32\ \%$

Raw bandwidth is not a concern in this case. The binding constraints are the **per-device response capacity**, the **PLC's connection and message handling**, and **scan-related delays**, not the wire.

**Example: The same polling on a shared 19200 baud serial bus**

Use the frame-time formula. A 10-register read exchanges 8 request bytes and 25 response bytes (33 bytes in total):

- Frame time: $33 \times 11 / 19200 \approx 18.9$ ms
- Inter-frame gaps (two of 3.5 character times, each about 2.0 ms): about 4.0 ms
- Assumed server turnaround: 5 ms
- Transaction time: about 27.9 ms

Polling 20 devices in turn takes about $20 \times 27.9 \approx 558$ ms. A 100 ms polling interval is impossible on this bus, and the achievable cycle is about 560 ms or longer. Serial utilization is the limiting factor, so the options are a higher baud rate, fewer registers per device, fewer devices per bus, or splitting the bus.

### Utilization and Latency

As utilization approaches 100 percent, queuing delay grows steeply. A simple single-queue model (M/M/1) gives the mean time in the system as:

$$W = \frac{1}{\mu - \lambda} = \frac{T_s}{1 - \rho}$$

where $T_s$ is the average service time, $\mu = 1/T_s$ is the service rate, $\lambda$ is the arrival rate, and $\rho = \lambda / \mu$ is the utilization.

| Utilization $\rho$ | Mean delay as a multiple of $T_s$ |
| --- | --- |
| 0.30 | 1.4 |
| 0.50 | 2.0 |
| 0.70 | 3.3 |
| 0.90 | 10 |
| 0.95 | 20 |

[Inference] Industrial traffic is periodic rather than random, so the M/M/1 model overestimates queuing at low load and does not capture burst effects. It is a useful guide to the trend: delay grows rapidly past about 70 percent utilization. Common design practice keeps shared serial links and communication processors well below saturation (for example below 50 to 70 percent), and the exact target depends on the timing tolerance of the application.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" font-family="sans-serif" font-size="12">
<title>Delay Versus Utilization (svg_diagram)</title>
<text x="40" y="22" font-size="15" font-weight="bold" fill="currentColor">Delay Versus Utilization (svg_diagram)</text>
<line x1="80" y1="270" x2="700" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="270" x2="80" y2="50" stroke="currentColor" stroke-width="1.5" />

<text x="390" y="312" text-anchor="middle" fill="currentColor">Utilization (0 to 100 percent)</text>

<text x="25" y="160" fill="currentColor" transform="rotate(-90 25 160)" text-anchor="middle">Mean delay (multiple of service time)</text>

<path d="M80,258 C250,250 400,230 500,195 C580,165 620,120 650,60" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="500" y1="270" x2="500" y2="195" stroke="#d9534f" stroke-width="1" stroke-dasharray="4 3" />
<text x="500" y="288" text-anchor="middle" fill="#d9534f">about 70 percent</text>
<rect x="80" y="50" width="420" height="220" fill="currentColor" fill-opacity="0.05" stroke="none" />
<text x="290" y="80" text-anchor="middle" fill="currentColor">Comfortable operating region</text>
<text x="620" y="50" text-anchor="middle" fill="#d9534f">Saturation</text>
</svg>

### Throughput of Request-Response Protocols

Protocols such as Modbus use a request-response pattern. Each transaction must finish before the next starts on the same connection, unless the protocol supports pipelining. The maximum rate for one connection is:

$$R_{max} \approx \frac{1}{T_{rtt} + T_{proc} + T_{client}}$$

where $T_{rtt}$ is the network round-trip time, $T_{proc}$ is the server's processing time, and $T_{client}$ is the client-side delay caused by the scan and the communication task interval.

**Example**

- Round-trip time: 2 ms
- Server processing: 8 ms
- Client delay (the PLC issues a request once per 20 ms scan): 20 ms

$$R_{max} \approx \frac{1}{0.002 + 0.008 + 0.020} \approx 33\ \text{transactions/s}$$

The client scan time dominates here. If the PLC can only issue one request per scan, increasing network speed changes nothing. Improving throughput means issuing multiple requests concurrently (several connections, if supported) or running the communication in a faster task.

**Throughput with several concurrent connections**

$$R_{total} = \min\left( N_{conn} \cdot R_{max},\; R_{server\ limit},\; R_{client\ limit} \right)$$

The aggregate rate is capped by whichever of the server or client has the lowest capacity.

### Throughput of Cyclic (Implicit) Protocols

Cyclic real-time protocols, such as PROFINET IO and EtherNet/IP implicit I/O, work on a **producer-consumer** model with fixed update rates (cycle time or Requested Packet Interval). Each connection consumes a predictable share of bandwidth and device capacity.

$$U_{conn} = \frac{8 \cdot L_{frame}}{T_{cycle} \cdot C}$$

Total network load is the sum over all connections. Because cyclic traffic is constant, it should be budgeted explicitly, leaving margin for acyclic traffic (diagnostics, configuration, HMI, engineering access).

**Example**

- 40 I/O devices, each exchanging a 100-byte frame in each direction every 4 ms on a 100 Mbit/s link
- Per device, both directions: $2 \times 100 \times 8 / 0.004 = 400{,}000$ bit/s
- Total: $40 \times 0.4 = 16$ Mbit/s, which is 16 percent of 100 Mbit/s

Reducing the cycle time to 1 ms multiplies the load by 4, to 64 percent, which leaves little margin for other traffic. Choose the **slowest cycle time that the process permits**. Not every device needs the same rate, so assign slower update rates to slowly changing signals where the protocol allows it.

[Unverified] Many cyclic protocols reserve a fixed share of the cycle for real-time traffic (for example, a defined fraction for real-time and the rest for standard traffic), and the exact limits and mechanisms depend on the protocol, the device, and the switch capabilities. Check the product documentation.

### Message-Based Communication in the PLC

#### Instruction and Queue Limits

PLC communication instructions (message, send/receive, socket, and client blocks) typically have limits that affect throughput:

- A maximum number of **simultaneously active** instructions or connections.
- A queue where excess requests wait, sometimes with a fixed depth and an error or drop when it overflows.
- A fixed **time slice** for the communication task per scan, so a longer program scan can reduce the communication rate.
- An internal retry or timeout, so a dead device occupies a connection slot for the length of its timeout.

[Inference] Because these limits differ among platforms, a design that polls 50 devices with 50 simultaneous instructions may overflow queues on one platform and work on another. Look up the concurrent-instruction and connection limits of the target CPU.

#### Scheduling the Requests

Do not trigger all requests in the same scan. Spread them over time so the load is smooth and the queue does not overflow.

```pascal
// Round-robin scheduler: one request in flight, advance on completion or error
TYPE ST_Device :
STRUCT
    bEnabled   : BOOL := TRUE;
    uiAddress  : UINT;           // Start address
    uiCount    : UINT;           // Number of registers
    tTimeout   : TIME := T#500MS;
    udiOkCount : UDINT;
    udiErrCount: UDINT;
    tLastCycle : TIME;
END_STRUCT
END_TYPE

VAR
    arrDev      : ARRAY[0..19] OF ST_Device;
    iCurrent    : INT := 0;
    bReqActive  : BOOL;
    tonReqTime  : TON;
    fbModbusRead : FB_ModbusRead;   // Vendor or library read block
END_VAR

// Start the next request when the previous one has finished
IF NOT bReqActive THEN
    IF arrDev[iCurrent].bEnabled THEN
        fbModbusRead(Execute := FALSE);
        fbModbusRead(Execute := TRUE,
                     Addr    := arrDev[iCurrent].uiAddress,
                     Quantity := arrDev[iCurrent].uiCount);
        bReqActive := TRUE;
    ELSE
        iCurrent := (iCurrent + 1) MOD 20;      // Skip disabled devices
    END_IF
END_IF

tonReqTime(IN := bReqActive, PT := arrDev[iCurrent].tTimeout);

IF bReqActive THEN
    IF fbModbusRead.Done THEN
        arrDev[iCurrent].udiOkCount := arrDev[iCurrent].udiOkCount + 1;
        arrDev[iCurrent].tLastCycle := tonReqTime.ET;
        bReqActive := FALSE;
        iCurrent   := (iCurrent + 1) MOD 20;
    ELSIF fbModbusRead.Error OR tonReqTime.Q THEN
        arrDev[iCurrent].udiErrCount := arrDev[iCurrent].udiErrCount + 1;
        bReqActive := FALSE;
        iCurrent   := (iCurrent + 1) MOD 20;
    END_IF
END_IF
```

The scheduler keeps exactly one request active, advances on completion or error, and records the time and the success and failure counts per device. The `FB_ModbusRead` name stands for whatever read block the platform or library provides.

**Effect of one non-responding device.** If a device never answers, the timeout holds the single request slot for the entire timeout interval. With 20 devices, one dead device with a 500 ms timeout adds 500 ms to every polling cycle. Mitigations are:

- Use a **short timeout** appropriate to the device's real response time.
- After repeated failures, move the device to a **slow retry list** polled only every few seconds, so it stops delaying healthy devices.
- Run several independent request channels in parallel if the platform allows.

### Techniques to Reduce Communication Load

| Technique | How it helps | Trade-off |
| --- | --- | --- |
| **Block reads** | Shares overhead across many values | Larger responses, wasted data in gaps |
| **Reorganize the register or tag map** | Puts values that are read together in contiguous ranges | Requires control over the map |
| **Polling groups by rate** | Slow values are read less often | More scheduling logic |
| **Change-based reporting (report by exception)** | Sends data only when it changes beyond a deadband | Needs a periodic refresh and a liveness mechanism |
| **Deadband and filtering** | Suppresses insignificant changes | Fine detail is lost, and the deadband must be chosen with process engineering |
| **Publish-subscribe or cyclic producer-consumer** | One transmission serves several consumers | Needs protocol support and a defined update rate |
| **Compact data types** | Scaled integers or packed bits rather than floats and separate coils | Extra decoding logic |
| **Data aggregation at a gateway or edge device** | Local polling hides the details from the upstream network | Adds a device and a point of failure |
| **Separating traffic classes (VLANs, QoS)** | Protects control traffic from bulk transfers | Needs managed switches and configuration |
| **Scheduled bulk transfers** | Recipe or log downloads happen during idle periods | Needs operator or sequence coordination |
| **Reducing HMI subscription counts** | Only visible screen tags are updated | Depends on HMI features |

#### Deadband and Heartbeat Together

Change-based reporting reduces traffic but makes silence ambiguous: no message can mean "no change" or "dead link." Combine it with a **periodic refresh** or a heartbeat, so the consumer can tell the two cases apart.

$$T_{refresh} \le \frac{T_{timeout}}{N_{miss} + 1}$$

where $T_{timeout}$ is the staleness time the consumer tolerates and $N_{miss}$ is the number of refreshes it may miss before declaring the data stale.

### Effect on the PLC Scan

Communication consumes CPU time, and PLC runtimes handle it in different ways.

- Some CPUs reserve a configurable percentage of the scan for communication processing. A larger share slows the control scan, while a smaller share slows communication.
- Some run communication in a lower-priority task or thread, so it uses idle time and never delays control, but can be starved when the control load is high.
- Some use offloaded communication processors with their own CPU and memory.

[Inference] Because these designs differ, the effect of heavy communication on the scan time depends on the platform. Measure the scan time (average and maximum) before and after enabling the communication load, instead of assuming it is unaffected.

$$T_{scan,eff} \approx T_{program} + T_{I/O} + T_{comm}$$

where $T_{program}$ is the application execution time, $T_{I/O}$ is the I/O update time, and $T_{comm}$ is the communication time slice used in the scan. If $T_{comm}$ is a fixed share $\alpha$ of the scan, then:

$$T_{scan,eff} = \frac{T_{program} + T_{I/O}}{1 - \alpha}$$

For example, with $T_{program} + T_{I/O} = 8$ ms and a 20 percent communication share, $T_{scan,eff} = 8 / 0.8 = 10$ ms.

**Large data handling.** Copying large arrays or structures inside the scan, such as a 10,000-register image, consumes scan time in proportion to the size. Spread the copy over several scans or move it to a lower-priority task, taking care that the data stays consistent (see techniques such as double buffering and sequence counters).

### Connection and Session Limits

Devices support a limited number of simultaneous connections. Examples of what counts toward the limit:

- Each TCP connection from a client, HMI, or SCADA.
- Each cyclic I/O connection.
- Each engineering or diagnostic session.
- Each web-server or OPC UA session.

When the limit is reached, the device refuses new connections, and the symptom is that a client cannot connect even though the network is fine. Typical causes are a client that opens a new connection on every poll without closing the old one, half-open connections left after a cable pull, and too many HMI or SCADA clients.

Mitigations:

- Reuse a persistent connection instead of reconnecting for each request.
- Set TCP keepalives or application heartbeats so dead connections are closed and released.
- Route multiple consumers through a single gateway or data-concentrator, which keeps one connection to the field device.
- Count connections in the design and compare them with the device's documented maximum.

### Network-Level Factors

| Factor | Effect | Guidance |
| --- | --- | --- |
| **Switched vs shared medium** | Hubs and shared serial buses have contention, and switches isolate collisions | Use switched, full-duplex Ethernet |
| **Broadcast and multicast traffic** | Floods all ports and burdens simple devices | Segment with VLANs, use managed multicast (for example IGMP snooping) |
| **Network loops and storms** | Saturate links and stop communication | Use spanning tree or a ring redundancy protocol, and storm control |
| **Mixed traffic** | Bulk transfers delay time-critical traffic | Apply QoS prioritization and VLAN separation |
| **Cable and port faults** | Retransmissions inflate load and latency | Monitor error counters and duplex mismatches |
| **Switch capacity** | A low-end switch may not sustain a high packet rate | Check the packet-per-second rating, not only the port speed |
| **Gateways and converters** | Serial conversion and protocol translation impose a lower speed and extra latency | Treat the gateway as the bottleneck for its downstream bus |
| **Wireless links** | Variable bandwidth and latency, retransmissions | Add margin, and avoid wireless for fast control traffic |

### Measurement and Diagnostics

Measure load rather than relying on estimates.

| Method | What it shows |
| --- | --- |
| **Switch port statistics** | Utilization, packet and error counters, broadcast and multicast rates |
| **SNMP polling** | Trends of interface load over time |
| **Packet capture (for example a mirror port)** | Message sizes, timing, retransmissions, and protocol errors |
| **PLC diagnostic buffers and communication statistics** | Connection counts, message counts, error counters |
| **Scan time monitoring** | Average and maximum scan, and its correlation with communication events |
| **Application-level timers** | Measured request-to-response times and per-device cycle times |

Useful in-program metrics:

```pascal
// Per-transaction timing and statistics
tonXact(IN := bXactActive, PT := T#10S);

IF bXactDone THEN
    tXactLast := tonXact.ET;
    IF tXactLast > tXactMax THEN
        tXactMax := tXactLast;
    END_IF
    // Exponential moving average of the transaction time (alpha = 0.1)
    rXactAvgMs := 0.9 * rXactAvgMs + 0.1 * TIME_TO_REAL(tXactLast);
    udiXactCount := udiXactCount + 1;
END_IF

// Poll-cycle time: time from one start of the full device list to the next
IF bCycleStart THEN
    tCycle := tonCycle.ET;
    tonCycle(IN := FALSE);
END_IF
tonCycle(IN := TRUE, PT := T#1H);
```

`TIME_TO_REAL` returns the value in milliseconds on many runtimes, but this varies, so check the unit on the target platform.

Trend and alarm on these:

- Rising **maximum transaction time** with a steady average points to bursts or intermittent congestion.
- A rising **average** points to growing load or a slowing device.
- **Error and retry counters** show link quality problems.
- A poll cycle that no longer meets its target indicates the system has reached capacity.

### Capacity Planning Procedure

1. **List all communication relationships**: client, server, protocol, data size, and required update time.
2. **Calculate the on-the-wire size** of each message, including headers, acknowledgments, and padding.
3. **Sum the load per link** with the utilization formula and compare it against a design target.
4. **Check endpoint limits**: connections, requests per second, concurrent instructions, and communication time slice.
5. **Check serial segments and gateways separately**, since they often limit the system.
6. **Compute the update time** each consumer will see, including client scan effects and polling-cycle length.
7. **Add margin** for acyclic traffic, retries, growth, and burst events.
8. **Verify by measurement** during commissioning, and under worst-case conditions such as startup, recipe download, and failover.

```mermaid
flowchart TD
    A[List communication relationships] --> B[Compute message sizes and rates]
    B --> C[Calculate link utilization]
    C --> D{Under design target?}
    D -- No --> E[Reduce load: block reads, slower rates, split segments]
    E --> B
    D -- Yes --> F[Check endpoint and gateway limits]
    F --> G{Within limits?}
    G -- No --> E
    G -- Yes --> H[Estimate update times]
    H --> I{Meets process requirements?}
    I -- No --> E
    I -- Yes --> J[Commission and measure]
    J --> K[Trend and re-evaluate as the system grows]
```

### Worked Example: Packaging Line

A packaging line has one master PLC, 12 drives, 6 remote I/O stations, and an HMI. The drives are Modbus TCP devices, the I/O stations use a cyclic protocol, and everything shares one 100 Mbit/s switched network.

**Drives (Modbus TCP).** The PLC reads 8 registers (status, speed, current, fault, and so on) from each drive and writes 2 registers (command, setpoint), once per 100 ms.

- Read transaction, about 8 registers: request on the wire 90 bytes, response $(7 + 2 + 16) + 78 = 103$ bytes, about 193 bytes
- Write transaction, 2 registers (function code 16): request about $(7 + 6 + 4) + 78 = 95$ bytes, response about $12 + 78 = 90$ bytes, about 185 bytes
- Per drive per cycle: about 378 bytes, ignoring separate TCP acknowledgments
- Rate: $12 \times 378 \times 8 / 0.1 = 362{,}880$ bit/s, about 0.36 Mbit/s

**Remote I/O (cyclic).** Each station exchanges 60 bytes in each direction every 8 ms.

- Per station: $2 \times 60 \times 8 / 0.008 = 120{,}000$ bit/s, and for 6 stations about 0.72 Mbit/s
- Add per-frame overhead of about 78 bytes on each frame: $2 \times (60 + 78) \times 8 / 0.008 = 276{,}000$ bit/s per station, and about 1.66 Mbit/s for 6 stations

**HMI.** Assume about 200 tags refreshed every 500 ms through a few block reads, which comes to roughly 0.1 to 0.3 Mbit/s [Inference], depending on the HMI driver's grouping.

**Total.** About $0.36 + 1.66 + 0.3 \approx 2.3$ Mbit/s, which is roughly 2 percent of 100 Mbit/s. The link is comfortably loaded.

**Endpoint check.** The PLC polls 12 drives with Modbus TCP. If the PLC issues one request at a time and each takes about 15 ms (a 2 ms round trip, a 10 ms drive response, and about 3 ms of scan-related delay), a read plus a write costs about 30 ms per drive, so 12 drives take about 360 ms. The 100 ms target cannot be met with a single request channel. Options:

- Open parallel connections, one per drive, with all active at once, if the CPU supports that many concurrent instructions.
- Use a single combined read/write request (function code 23) to halve the transactions per drive, if the drives support it.
- Move the drives to a cyclic protocol.
- Accept a slower update where the process tolerates it.

This shows the typical pattern: the **wire is nearly idle, and the endpoint request handling is the constraint**.

### Common Pitfalls

1. **Checking only bandwidth.** The link looks nearly empty, but the PLC's request handling, connection limit, or a serial segment is saturated.
2. **Ignoring overhead.** Treating payload size as message size underestimates load several times over for small messages.
3. **Polling everything at the fastest rate.** Slow variables (totals, temperatures, configuration) consume capacity needlessly.
4. **Triggering all requests in the same scan.** The queue overflows, requests are dropped, or latency becomes uneven.
5. **Long timeouts on dead devices.** One offline device stalls the whole polling loop. Use short timeouts and a slow retry list.
6. **Opening a new connection per request.** Connection setup overhead and connection exhaustion follow. Keep persistent connections.
7. **No margin for startup and recovery.** After a power cycle or link recovery, all devices reconnect and resend at once, creating a burst.
8. **Mixing bulk and time-critical traffic without separation.** A recipe download or file transfer delays control data.
9. **Forgetting acyclic traffic.** Diagnostics, engineering tools, web servers, and HMI add load that was not budgeted.
10. **Large array copies in the scan.** Communication buffers moved in one scan increase the scan time and jitter.
11. **Change-based reporting without a refresh.** Silence cannot be told apart from a dead link.
12. **Not measuring.** Estimates differ from reality because of device behavior, retransmissions, and gateways.
13. **Assuming load scales linearly.** Delay rises sharply near saturation, so a small increase in devices can break timing.
14. **Using shared media for fast traffic.** Hubs, wireless links, and shared serial buses add contention and variability.

### Commissioning and Test Checklist

- Record the baseline: link utilization, PLC scan time, and per-device transaction times with the system idle.
- Enable all communication relationships and compare utilization, scan time, and cycle times against the calculated values.
- Test the worst case: startup of all devices, simultaneous HMI screen changes, recipe download, and engineering access during operation.
- Verify that no queue overflows, dropped messages, or growth in error counters occurs under load.
- Check that connection counts remain below the device limits, including after a cable pull and reconnect.
- Disconnect a device and confirm that the polling cycle of the remaining devices is not delayed beyond the allowed limit.
- Confirm that time-critical traffic keeps its update time while bulk traffic runs.
- Review switch statistics for errors, discards, broadcast levels, and duplex mismatches.
- Trend maximum and average transaction times and set alarms for degradation.
- Document the measured load and the margin to the limits, for use when the system is extended.

### Best Practices Summary

| Area | Recommendation |
| --- | --- |
| Planning | Calculate load and update times before commissioning, then verify by measurement |
| Overhead | Account for headers, acknowledgments, padding, and serial framing |
| Targets | Keep shared links and communication processors well below saturation |
| Bottlenecks | Check endpoints, connection limits, gateways, and serial segments, not only bandwidth |
| Request design | Use block reads, polling groups by update rate, and contiguous data layouts |
| Scheduling | Spread requests over time, and avoid triggering every request in the same scan |
| Failure handling | Use short timeouts, retry lists, and isolation of non-responding devices |
| Efficiency | Use change-based reporting with a periodic refresh, deadbands, and compact data types |
| Cyclic traffic | Choose the slowest cycle time the process allows, and budget acyclic traffic separately |
| Network design | Use switched full-duplex Ethernet, VLANs, QoS, and storm control where needed |
| Scan impact | Measure scan time with communication load, and spread large copies over several scans |
| Monitoring | Trend utilization, transaction times, retries, and connection counts |
| Growth | Re-run the capacity calculation whenever devices or data are added |
| Safety | Do not rely on best-effort traffic for safety functions, and use certified safety protocols |

**Conclusion**

Communication load and throughput are determined by the whole communication path, which includes the application scheduling, the PLC's communication resources, the protocol overhead, the medium, gateways, and the remote devices. Raw bandwidth is usually not the constraint on modern switched Ethernet. The limits are more often per-message overhead, request-response latency, serial segments, connection counts, and the communication share of the CPU. A robust design calculates the on-the-wire load and the achievable update time, keeps utilization well below saturation, spreads requests over time, reduces unnecessary traffic, isolates failing devices, and measures the result under worst-case conditions. Capacity figures, queue depths, communication time slices, and connection limits vary by platform and firmware, so confirm them against the product documentation and verify on the real system.

**Related Topics**

- Modbus register mapping
- Heartbeat and timeout handling
- Data consistency and handshaking
- PROFINET IO cycle time and real-time classes
- EtherNet/IP RPI and connection management
- OPC UA subscriptions and publishing intervals
- Network segmentation, VLANs, and QoS for industrial networks
- Serial communication timing and baud rate selection
- Packet capture and network diagnostics
- Scan time analysis and task configuration
- Edge gateways and data concentrators
- Report-by-exception and deadband design