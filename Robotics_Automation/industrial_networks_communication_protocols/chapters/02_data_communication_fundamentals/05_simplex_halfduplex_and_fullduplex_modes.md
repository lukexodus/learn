## Simplex, Half-Duplex, and Full-Duplex Modes


Communication modes describe the **directionality** of data flow between two or more devices on a communication link. In industrial networks, the choice of mode influences protocol design, cabling, transceiver selection, timing, determinism, and cost. Three fundamental modes exist: **simplex**, **half-duplex**, and **full-duplex**.

### Foundational Concepts

**Key Points**

- A **link** is the communication path between two or more nodes (a wire pair, a fiber, a radio channel, or a shared bus).
- A **channel** is the logical or physical resource carrying a single stream of information in one direction.
- **Directionality** is determined by how many channels exist and whether both endpoints may use them at the same time.
- **Transceiver** = **trans**mitter + re**ceiver**. Half- and full-duplex nodes need both functions; simplex nodes need only one per end.
- **Turnaround time** is the interval needed to switch a half-duplex device from transmit to receive (or vice versa). It directly reduces effective throughput.
- **Collision** is the corruption of data when two nodes transmit simultaneously on a shared medium.

### Simplex Mode

In simplex mode, data flows in **one direction only**. One endpoint is permanently a transmitter and the other permanently a receiver. There is no return path for acknowledgments, error reports, or flow control.

**Characteristics**

- Single channel, fixed direction.
- Simplest hardware: no direction control or collision handling.
- No feedback, so reliability must come from redundancy (forward error correction, repeated transmission) or be accepted as best-effort.
- Full channel bandwidth is dedicated to one direction.

**Industrial Examples**

| Application | Transmitter | Receiver | Notes |
| --- | --- | --- | --- |
| Broadcast sensor telemetry | Temperature transmitter | Data logger | Periodic publish with no acknowledgment |
| Radio/RF telemetry beacon | Field beacon | Central listener | Uni-directional radio link |
| Data diode (unidirectional gateway) | OT network | IT/DMZ network | Security boundary enforcing one-way flow |
| Analog 4-20 mA current loop | Transmitter | PLC analog input | Signal flows one way (power/HART aside) |
| Keyboard-to-host, legacy barcode wedge | Device | Host | Input-only peripheral |

**Data Diodes in ICS Security**

A data diode physically enforces simplex flow, often with an optical link where the return path is physically absent (transmit LED on one side, photodiode on the other). This makes it impossible for traffic to travel back into the protected OT zone, regardless of software configuration. Because there is no return channel, protocols needing handshakes (such as TCP) cannot run natively across the diode. Vendors typically use proxy software on each side that emulates the handshake locally and forwards payloads with UDP-style or proprietary reliable-delivery schemes (for example, repeated transmission with sequence numbers).

```mermaid
flowchart LR
    A[Transmitter<br/>TX only] -->|Data flows one way| B[Receiver<br/>RX only]
    B -. no return path .-x A
```

**Advantages**

- Minimal cost and complexity.
- No collisions or turnaround delay.
- Inherently enforces one-way security when physically implemented.

**Disadvantages**

- No acknowledgment or retransmission, so data loss cannot be detected by the sender.
- No remote configuration or diagnostics over the same link.
- Unsuitable for interactive or command/response control.

### Half-Duplex Mode

In half-duplex mode, both endpoints can transmit and receive, but **not at the same time**. The link is shared in time: at any instant, one node transmits while the others listen. A mechanism must arbitrate who may talk and when.

**Characteristics**

- Single shared channel (or one pair) used bidirectionally.
- Requires direction control (transmit enable/receive enable).
- Subject to turnaround delay whenever the direction changes.
- Requires an **arbitration or access-control method** to avoid collisions.

**Common Arbitration Methods**

| Method | Description | Typical Use |
| --- | --- | --- |
| **Master/Slave (polling)** | A single master initiates every exchange; slaves respond only when addressed | Modbus RTU over RS-485, PROFIBUS DP |
| **Token passing** | A token grants transmit rights to one node at a time | PROFIBUS (multi-master), token-ring style buses |
| **CSMA/CD** | Nodes sense the carrier, transmit if idle, detect and back off on collisions | Legacy shared-media Ethernet (hubs, 10BASE2/10BASE5) |
| **CSMA/CA** | Nodes avoid collisions using random backoff and optional RTS/CTS | IEEE 802.11 Wi-Fi |
| **CSMA/CR (bitwise arbitration)** | Non-destructive arbitration by message priority on a dominant/recessive bus | CAN bus |
| **TDMA** | Fixed time slots assigned to nodes | WirelessHART, ISA100.11a |

**RS-485 as a Half-Duplex Example**

RS-485 (TIA/EIA-485) uses a differential pair, and in its two-wire form all nodes share the same pair. The driver of a node must be enabled only while transmitting and must be released (high impedance) afterward so other nodes can drive the bus.

```mermaid
flowchart LR
    M[Master<br/>DE/RE control] --- BUS{{Shared A/B pair<br/>2-wire RS-485}}
    S1[Slave 1] --- BUS
    S2[Slave 2] --- BUS
    S3[Slave 3] --- BUS
```

**Example: Direction Control on an RS-485 Transceiver**

Many RS-485 transceivers (for example, MAX485-class parts) expose a driver enable (DE) pin and an active-low receiver enable (RE#) pin. Tying them together allows one GPIO to switch direction.

```python
import serial
import time
import RPi.GPIO as GPIO

DE_RE_PIN = 18  # DE and RE# tied together
GPIO.setmode(GPIO.BCM)
GPIO.setup(DE_RE_PIN, GPIO.OUT, initial=GPIO.LOW)  # LOW = receive

port = serial.Serial("/dev/ttyUSB0", baudrate=9600, timeout=0.5)

def send_request(frame: bytes) -> bytes:
    GPIO.output(DE_RE_PIN, GPIO.HIGH)       # enable driver (transmit)
    port.write(frame)
    port.flush()                            # wait until bytes leave the UART buffer
    time.sleep(0.002)                       # guard time so last bit clears the line
    GPIO.output(DE_RE_PIN, GPIO.LOW)        # release bus (receive)
    return port.read(256)                   # listen for the slave's response

# Modbus RTU: read 2 holding registers from slave 1 starting at address 0
request = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x02, 0xC4, 0x0B])
response = send_request(request)
print(response.hex())
```

**Output** (illustrative; values depend on the device)



```
010304000a000b...
```

**Key Points**

- Switching to receive too early truncates the final transmitted bytes; switching too late causes the node to miss the beginning of the reply. The guard time must be tuned to baud rate and driver latency.
- Software-controlled direction is timing sensitive; hardware auto-direction transceivers and USB-RS-485 adapters with automatic direction control remove this concern.
- On a multi-drop bus, only one driver may be active at a time; two simultaneously active drivers cause bus contention.

**Timing Analysis**

For a half-duplex request/response exchange, the total cycle time is:

$$T_{cycle} = T_{req} + T_{turn,1} + T_{proc} + T_{resp} + T_{turn,2}$$

where $T_{req}$ and $T_{resp}$ are frame transmission times, $T_{proc}$ is the slave's processing time, and $T_{turn,1}$, $T_{turn,2}$ are the direction turnaround times.

The transmission time of a frame of $N$ bits at bit rate $R$ is:

$$T_{frame} = \frac{N}{R}$$

For example, a Modbus RTU frame of 8 bytes (each byte sent as 11 bits including start, parity, and stop) at 9600 bit/s:

$$T_{req} = \frac{8 \times 11}{9600} \approx 9.17\ \text{ms}$$

**Effective Throughput**

Because only one direction is active at a time, half-duplex link utilization for bidirectional traffic is bounded by the shared capacity:

$$R_{total} \le R$$

where $R$ is the link's raw bit rate, shared across both directions.

**Advantages**

- Fewer conductors than full-duplex (one pair versus two pairs on RS-485).
- Natural fit for multi-drop, shared-bus topologies.
- Lower cabling and connector cost.

**Disadvantages**

- Lower throughput due to turnaround time and shared capacity.
- Requires arbitration logic; contention-based schemes add non-determinism.
- Latency increases with the number of nodes and the bus load.

### Full-Duplex Mode

In full-duplex mode, both endpoints can transmit and receive **simultaneously**. This requires independent channels for each direction, or a technique that separates the two directions on shared media.

**Characteristics**

- Two independent paths (two wire pairs, two fibers, or two frequency/time-separated channels).
- No collisions between the two directions on a point-to-point link, so CSMA/CD is disabled.
- Aggregate throughput can reach twice the single-direction rate.
- Requires transceivers capable of simultaneous transmit and receive.

**Methods of Achieving Full-Duplex**

| Method | Mechanism | Example |
| --- | --- | --- |
| **Separate physical pairs** | Dedicated TX pair and RX pair | 4-wire RS-422/RS-485, 100BASE-TX (uses 2 of 4 pairs) |
| **Separate fibers** | One fiber per direction | 100BASE-FX, 1000BASE-SX |
| **Frequency Division Duplexing (FDD)** | Different carrier frequencies for each direction | Cellular systems, some DSL |
| **Time Division Duplexing (TDD)** | Rapid alternation of time slots, perceived as simultaneous | Some wireless systems (technically half-duplex at the PHY) |
| **Echo cancellation / hybrid circuits** | Both directions share the same pair; the receiver subtracts the known transmitted signal | 1000BASE-T (Gigabit Ethernet over copper) |

**Ethernet: From Half-Duplex to Full-Duplex**

Early Ethernet on coaxial cable or through hubs was half-duplex and relied on CSMA/CD. With the introduction of **switches** and dedicated cabling, each switch port forms a private point-to-point segment with its own collision domain, allowing full-duplex operation. In full-duplex Ethernet, the CSMA/CD algorithm is disabled because no collisions can occur. IEEE 802.3x adds **flow control** using PAUSE frames, which lets a receiver ask a sender to halt transmission briefly.

```mermaid
flowchart LR
    A[Device A<br/>TX / RX] <-->|TX pair to RX pair| SW[Switch Port]
    SW <-->|RX pair to TX pair| A
```

**Auto-Negotiation and Duplex Mismatch**

Ethernet devices use **auto-negotiation** (IEEE 802.3 Clause 28 for twisted pair) to advertise capabilities such as speed and duplex mode and to select the best common mode. A **duplex mismatch** occurs when one end operates at full-duplex and the other at half-duplex (commonly because one side was manually forced while the other auto-negotiated).

Typical symptoms of a duplex mismatch:

- Link appears up, but throughput is poor and erratic, especially under load.
- The half-duplex side reports collisions and late collisions.
- The full-duplex side reports CRC/FCS errors, runts, and frame alignment errors.
- Small, light-traffic operations (such as ping) may appear normal while bulk transfers degrade.

**Example: Checking and Setting Duplex on Linux**

```bash
# Inspect link speed and duplex
ethtool eth0

# Force 100 Mbit/s full-duplex (disable auto-negotiation) - use only if both ends are configured identically
sudo ethtool -s eth0 speed 100 duplex full autoneg off

# Re-enable auto-negotiation (recommended default)
sudo ethtool -s eth0 autoneg on
```

**Output** (abridged, typical)



```
Settings for eth0:
        Supported link modes:   10baseT/Half 10baseT/Full
                                100baseT/Half 100baseT/Full
                                1000baseT/Full
        Speed: 1000Mb/s
        Duplex: Full
        Auto-negotiation: on
        Link detected: yes
```

**Full-Duplex Industrial Examples**

| Protocol / Medium | Duplex Behavior |
| --- | --- |
| Switched Industrial Ethernet (EtherNet/IP, PROFINET, Modbus TCP) | Full-duplex on switch ports |
| PROFINET IRT / TSN | Full-duplex with scheduled traffic |
| 4-wire RS-422 | Full-duplex point-to-point or one-master multi-drop (master TX pair to all slaves, slaves share a return pair) |
| 4-wire RS-485 | Full-duplex master/slave topology with separate TX and RX pairs |
| EtherCAT | Full-duplex physical layer; frames pass through slaves "on the fly" in a logical ring |
| Fiber-optic industrial links | Separate TX and RX fibers |

**Advantages**

- Highest throughput for bidirectional traffic.
- No collision domain on point-to-point links, so lower and more predictable latency.
- Enables simultaneous command and status/feedback traffic.

**Disadvantages**

- More conductors, fibers, or spectrum required.
- More complex transceivers (for example, echo cancellation).
- Point-to-point topology often requires switches, increasing infrastructure cost.

### Comparative Analysis

| Attribute | Simplex | Half-Duplex | Full-Duplex |
| --- | --- | --- | --- |
| Directions | One, fixed | Two, alternating | Two, simultaneous |
| Minimum channels | 1 | 1 (shared) | 2 (or separated by technique) |
| Feedback / ACK | None | Yes, after turnaround | Yes, concurrent |
| Collision possibility | None | Yes (shared medium) | None (point-to-point) |
| Arbitration needed | No | Yes | Generally no |
| Hardware complexity | Lowest | Moderate | Highest |
| Peak bidirectional throughput | N/A (one way) | $\le R$ shared | Up to $2R$ aggregate |
| Typical industrial use | Telemetry, data diodes, 4-20 mA | RS-485 2-wire, CAN, legacy Ethernet, Wi-Fi | Switched Ethernet, 4-wire RS-485, fiber |

```mermaid
sequenceDiagram
    participant A as Node A
    participant B as Node B
    Note over A,B: Simplex
    A->>B: Data (one way only)
    Note over A,B: Half-Duplex
    A->>B: Request
    Note right of B: Turnaround
    B->>A: Response
    Note over A,B: Full-Duplex
    A->>B: Data stream 1
    B->>A: Data stream 2 (simultaneous)
```

### Timing Comparison Example

Consider transferring a 1,000-byte request and receiving a 1,000-byte response over a 1 Mbit/s link, ignoring protocol overhead and processing time.

- Frame time per direction:

$$T_{frame} = \frac{1000 \times 8}{1{,}000{,}000} = 8\ \text{ms}$$

- **Half-duplex** sequential exchange (request, turnaround, response): $8 + T_{turn} + 8$ ms, so at least 16 ms plus turnaround.
- **Full-duplex** exchange when both directions carry independent data simultaneously: the two 8 ms transfers overlap, so bidirectional bulk transfer completes in about 8 ms. Note that a strict request/response dependency (the response cannot begin until the request is fully processed) still serializes the exchange logically, so full-duplex gains most for concurrent, independent flows.

**Key Points**

- Full-duplex does not speed up a purely sequential request/response pair; it improves capacity when traffic flows in both directions at once (for example, streaming outputs to actuators while collecting inputs from sensors).
- Deterministic industrial protocols exploit full-duplex by running cyclic output and input data concurrently.

### Selection Guidelines for Industrial Networks

**Choose simplex when:**

- The security architecture requires a physically enforced one-way flow (OT-to-IT data diode).
- The application is pure broadcast telemetry with tolerance for loss.
- Cost and simplicity dominate and no feedback is needed.

**Choose half-duplex when:**

- A multi-drop bus with minimal wiring is needed (long RS-485 runs across a plant).
- Master/slave polling with modest throughput is adequate (Modbus RTU, PROFIBUS DP).
- Legacy equipment supports only shared-media operation.

**Choose full-duplex when:**

- Determinism and low latency are required (motion control, PROFINET, EtherCAT).
- High-bandwidth bidirectional traffic is expected.
- Modern switched Ethernet infrastructure is available.

### Common Pitfalls and Troubleshooting

**Key Points**

- **Duplex mismatch**: Verify both ends via `ethtool`, switch port statistics, or vendor tools; prefer auto-negotiation on both ends. Fixed settings should be mirrored exactly on both sides.
- **RS-485 direction control glitches**: Symptoms include truncated frames, missed first bytes, or corrupted replies. Tune guard times, use hardware auto-direction, and confirm the RX line is not left enabled while transmitting (unless echo is handled in software).
- **Bus contention on half-duplex RS-485**: Ensure only one driver is enabled at a time and that failsafe biasing and termination (typically 120 ohm at both bus ends) are present.
- **Hubs in industrial Ethernet**: Repeater hubs force half-duplex and one shared collision domain; replace with managed switches for determinism.
- **Wireless "full-duplex"**: Many wireless links are TDD or half-duplex at the physical layer; verify the actual mode rather than assuming.
- **Data diode protocol assumptions**: Protocols expecting return traffic (TCP, ARP replies, most session-based industrial protocols) do not function directly across a one-way link; use vendor-provided proxies or replication agents.

**Behavioral Note**: Exact timing values, guard times, and auto-negotiation outcomes vary by hardware, firmware, cable quality, and vendor implementation. Validate configurations in the target environment.

### Conclusion

Simplex, half-duplex, and full-duplex describe how directionality and simultaneity are provided on a communication link. Simplex offers one-way flow with the lowest complexity and can physically enforce security boundaries. Half-duplex shares a single channel between both directions using arbitration and turnaround, trading throughput for wiring economy in multi-drop industrial buses. Full-duplex provides simultaneous bidirectional communication using separate channels or signal-separation techniques, enabling the high-performance, low-latency behavior of modern switched industrial Ethernet. Selecting the appropriate mode requires balancing cost, wiring, determinism, security, and throughput requirements.

**Related Topics**

- Serial standards: RS-232, RS-422, and RS-485 electrical characteristics
- Media access control methods: CSMA/CD, CSMA/CA, token passing, and TDMA
- Ethernet auto-negotiation (IEEE 802.3 Clause 28) and duplex mismatch diagnosis
- IEEE 802.3x flow control and PAUSE frames
- Unidirectional gateways and data diode architectures in ICS security
- Master/slave versus peer-to-peer communication models
- Bus termination, biasing, and topology rules for RS-485 networks
- Time-Sensitive Networking (TSN) and deterministic Ethernet
- Frequency Division Duplexing versus Time Division Duplexing
- Collision domains, broadcast domains, and switch operation