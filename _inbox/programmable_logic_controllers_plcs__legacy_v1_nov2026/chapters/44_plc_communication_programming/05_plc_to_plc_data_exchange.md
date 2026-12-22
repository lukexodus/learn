## PLC to PLC Data Exchange


### Overview

PLC to PLC data exchange is the transfer of process values, commands, status information, and recipes between two or more programmable controllers over an industrial network. Typical cases are a line controller commanding a palletizer, a cell controller collecting counters from machine controllers, and a redundant or distributed control system sharing state across nodes.

A well-designed exchange has four parts:

- **Transport:** the physical network and protocol that moves the bytes (PROFINET, EtherNet/IP, Modbus TCP, OPC UA, raw TCP/UDP sockets, and others).
- **Exchange model:** who initiates transfers and when (cyclic or event-driven, one-sided or two-sided).
- **Data contract:** the agreed layout, types, byte order, units, and meaning of every transferred value.
- **Supervision:** heartbeats, consistency checks, timeouts, and defined fallback behavior when the link or the peer fails.

**Key Points**

- Choosing a mechanism is mostly a question of vendor mix, determinism requirements, data volume, and security policy.
- Cyclic exchange (producer/consumer, I-Device, link devices) gives predictable update times. Acyclic exchange (read/write requests, messages) gives flexibility and lower configuration effort.
- The sending and receiving programs run in independent scan cycles, so every exchange needs explicit handling of consistency, freshness, and failure.
- A written data contract with a version field is the single most effective defense against integration errors.
- Safety functions must not rely on standard (non-safety) data exchange. Use certified safety protocols such as PROFIsafe or CIP Safety.
- Instruction names, limits, and behavior vary by vendor, model, and firmware. Verify against the manual for your controller.

### Exchange Models

| Model | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Client/server (polling) | One PLC (client) reads from and writes to the memory of the other (server) on request | Server needs little or no program. Simple to reason about. | Client owns timing. The server cannot notify the client. |
| Producer/consumer | A producer publishes a data block. One or more consumers receive it at a configured interval. | Deterministic, one-to-many, efficient | Both sides need matching configuration and data types |
| Master/slave (controller/device) | One controller owns the exchange. The other appears as an intelligent device with defined transfer areas. | Clear ownership, cyclic, deterministic | Asymmetric roles |
| Message-based (two-sided) | Sender and receiver each run send and receive instructions | Flexible, works for events and custom protocols | More code and more failure modes |
| Publish/subscribe via broker | Each PLC publishes to topics on a broker and subscribes to others | Decoupled, scales to many nodes | Needs a broker and latency is less deterministic |

**Cyclic vs acyclic vs event-driven**

- **Cyclic:** data is transferred at a fixed interval whether or not it changed. This suits control values and status.
- **Acyclic (on request):** transfers are triggered by the application or a polling timer. This suits parameters, recipes, and diagnostics.
- **Event-driven (on change):** transfers occur only when a value changes, often with a minimum and maximum interval. This reduces traffic but needs a heartbeat so a silent link can be told apart from an unchanged value.

### Topologies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" role="img" aria-label="PLC Data Exchange Topologies (svg_diagram)">
<title>PLC Data Exchange Topologies (svg_diagram)</title>
<rect width="800" height="260" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">PLC Data Exchange Topologies (svg_diagram)</text>
<text x="145" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">1. Peer-to-peer</text>
<rect x="30" y="90" width="90" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="75" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC A</text>
<rect x="170" y="90" width="90" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="215" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC B</text>
<line x1="120" y1="115" x2="170" y2="115" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="145" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pairwise links:</text>
<text x="145" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">N(N-1)/2</text>
<text x="415" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">2. Producer / consumers</text>
<rect x="300" y="100" width="90" height="50" fill="#d1f0d1" stroke="#333333" />
<text x="345" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Producer</text>
<rect x="450" y="72" width="90" height="40" fill="#ffe8b3" stroke="#333333" />
<text x="495" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Consumer 1</text>
<rect x="450" y="140" width="90" height="40" fill="#ffe8b3" stroke="#333333" />
<text x="495" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Consumer 2</text>
<line x1="390" y1="118" x2="450" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="390" y1="132" x2="450" y2="158" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="415" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">One-to-many, cyclic</text>
<text x="670" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">3. Central hub</text>
<rect x="625" y="80" width="90" height="40" fill="#f3d1ff" stroke="#333333" />
<text x="670" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hub / Broker</text>
<rect x="560" y="165" width="60" height="34" fill="#cfe2ff" stroke="#333333" />
<text x="590" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC 1</text>
<rect x="640" y="165" width="60" height="34" fill="#cfe2ff" stroke="#333333" />
<text x="670" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC 2</text>
<rect x="720" y="165" width="60" height="34" fill="#cfe2ff" stroke="#333333" />
<text x="750" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC 3</text>
<line x1="655" y1="120" x2="590" y2="165" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="670" y1="120" x2="670" y2="165" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="685" y1="120" x2="750" y2="165" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="670" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">N links, one shared hub</text>
<text x="400" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Topologies differ in link count, coupling, and the impact of a single failure.</text>
</svg>

**Link-count scaling.** A full mesh of $N$ controllers needs

$$C_{mesh}=\frac{N(N-1)}{2}$$

point-to-point exchanges, while a hub topology needs $C_{hub}=N$. For $N=10$ that is 45 mesh links against 10 hub links, so large systems usually adopt a hierarchical or hub-based design.

### Protocol and Mechanism Landscape

| Mechanism | Model | Typical platforms | Notes |
| --- | --- | --- | --- |
| PROFINET I-Device / PN-PN coupler | Cyclic, controller to controller | Siemens and other PROFINET controllers | A controller exposes transfer areas to a higher-level controller. Deterministic. |
| S7 communication (`PUT`/`GET`, `BSEND`/`BRCV`) | One-sided client/server, acyclic | Siemens S7-1200/1500 (ISO-on-TCP, port 102) | The server side needs no communication code. Requires enabling PUT/GET access. |
| Open User Communication (`TSEND`/`TRCV`, `TUSEND`/`TURCV`) | Two-sided message exchange over TCP or UDP sockets | Siemens | Raw sockets that need custom framing. |
| EtherNet/IP produced/consumed tags | Cyclic, implicit (UDP 2222) | Rockwell Logix and CIP-capable controllers | One producer, multiple consumers. Requires matching data types. |
| CIP explicit messaging (`MSG`) | Acyclic client/server (TCP/UDP 44818) | Rockwell Logix | Data table read/write. Good for parameters and recipes. |
| CC-Link IE (cyclic link devices) | Cyclic shared link memory plus transient messaging | Mitsubishi MELSEC | Data placed in link registers by each station. |
| ADS | Acyclic client/server (TCP 48898) | Beckhoff TwinCAT | Symbol or index-based read/write of another runtime. |
| EtherCAT master-to-master | Cyclic, via a bridge or EAP | Beckhoff and others | Typically needs a dedicated coupler terminal or protocol extension. |
| Modbus TCP (port 502) | Client/server register model | Nearly all vendors | Open and simple. 16-bit registers and limited data types. |
| OPC UA client/server (default port 4840) | Acyclic client/server with typed information model | Most modern controllers | Secure by design, vendor-neutral, higher overhead. |
| OPC UA PubSub (IEC 62541-14) | Publish/subscribe, UDP or broker | Emerging on controllers | [Unverified] Controller support varies widely. |
| MQTT / Sparkplug B | Broker-based publish/subscribe (ports 1883, 8883 with TLS) | Controllers with MQTT client function or gateway | Good for many-to-many and cloud/edge use. |
| CODESYS network variables | Cyclic or on-change UDP-based variable lists | CODESYS-based controllers | [Version dependent] Availability depends on runtime and version. |
| Legacy and gateways | PROFIBUS DP/DP couplers, serial Modbus RTU, protocol converters, hardwired I/O | Mixed brownfield | Used when a native option is absent. |

**Selection flow**

```mermaid
flowchart TD
    A["Need PLC to PLC data exchange"] --> B{"Same vendor and family?"}
    B -- Yes --> C{"Deterministic cyclic exchange needed?"}
    B -- No --> G{"Open standard supported by both?"}
    C -- Yes --> D["Native cyclic: I-Device, produced/consumed, link devices"]
    C -- No --> E["Native acyclic: PUT/GET, MSG, ADS"]
    G -- Yes --> H["OPC UA, Modbus TCP, or MQTT"]
    G -- No --> I["Raw sockets or protocol gateway"]
    D --> J["Add heartbeat, consistency check, timeouts"]
    E --> J
    H --> J
    I --> J
```

### The Data Contract

Every exchange should be documented in an interface control document before programming starts. At minimum:

| Item | What to define |
| --- | --- |
| Direction and owner | Which PLC writes each block and which only reads it |
| Layout | Field order, offsets, sizes, and padding |
| Types | Boolean packing, integer widths, signedness, REAL format |
| Byte and word order | Big- or little-endian, plus 32-bit word order for 16-bit register protocols |
| Units and scaling | Engineering units, fixed-point scaling, valid ranges |
| Update rule | Cyclic interval or trigger condition |
| Supervision | Heartbeat field, timeout, behavior on loss |
| Versioning | Protocol version field and compatibility rules |
| Startup and shutdown | Values assumed before the first valid frame |
| Safety classification | Explicit statement that no safety function depends on this data |

**Example: line controller (PLC A) and palletizer (PLC B)**

PLC A sends a 32-byte command block to PLC B:

| Offset | Size (bytes) | Field | Type | Notes |
| --- | --- | --- | --- | --- |
| 0 | 2 | `protoVer` | UINT | Layout version, currently 1 |
| 2 | 2 | `alive` | UINT | Increments each update, wraps at 65535 |
| 4 | 4 | `seqBegin` | UDINT | Written at the start of each frame update |
| 8 | 2 | `cmd` | WORD | Bit 0 = run request, bit 1 = fault reset |
| 10 | 2 | `recipeId` | UINT | Recipe selector |
| 12 | 4 | `targetCount` | UDINT | Units per batch |
| 16 | 4 | `speedSetpoint` | REAL | Percent of rated speed |
| 20 | 8 | `reserved` | BYTE[8] | Zero. Reserved for future fields. |
| 28 | 4 | `seqEnd` | UDINT | Must equal `seqBegin` in a consistent frame |

PLC B returns a 24-byte status block:

| Offset | Size (bytes) | Field | Type | Notes |
| --- | --- | --- | --- | --- |
| 0 | 2 | `protoVer` | UINT | Layout version |
| 2 | 2 | `alive` | UINT | Heartbeat counter |
| 4 | 4 | `seqBegin` | UDINT | Frame start counter |
| 8 | 2 | `state` | WORD | Machine state code |
| 10 | 2 | `faultCode` | UINT | 0 = no fault |
| 12 | 4 | `actualCount` | UDINT | Units produced |
| 16 | 4 | `actualSpeed` | REAL | Percent of rated speed |
| 20 | 4 | `seqEnd` | UDINT | Frame end counter |

**Layout pitfalls**

- **Alignment:** controllers pad structures differently. Fix the layout with explicit field order and, where needed, reserved bytes, then check the actual offsets in each IDE.
- **Endianness:** Siemens S7 controllers store multi-byte values big-endian. Controllers on x86/ARM runtimes (for example TwinCAT, CODESYS) typically use little-endian. A mismatch shows up as byte-swapped numbers.
- **Boolean packing:** avoid sending individual BOOL variables where memory layout is not guaranteed. Pack bits into a WORD or DWORD with documented bit positions.
- **Strings:** send only the character bytes plus an explicit length. Do not send a vendor's internal string header.
- **Optimized memory:** on Siemens, remote PUT/GET partners need absolute addressing, which requires data blocks with standard (non-optimized) access.

### Timing and Capacity Calculations

**End-to-end latency.** A value changes in PLC A and becomes visible to PLC B's program after approximately

$$T_{worst}\approx T_{scan,tx}+T_{u}+T_{net}+T_{scan,rx}$$

where $T_{scan,tx}$ is the sender's scan time, $T_u$ is the exchange (update or poll) interval, $T_{net}$ is the transport delay, and $T_{scan,rx}$ is the receiver's scan time. This is an approximation. [Inference] The exact result depends on whether the exchange is synchronized to the scan cycle and how the stack buffers data.

**Example**

With $T_{scan,tx}=10$ ms, $T_u=20$ ms, $T_{net}=1$ ms, and $T_{scan,rx}=15$ ms:

$$T_{worst}\approx 10+20+1+15=46\ \text{ms}$$

A command/acknowledge round trip roughly doubles this, so a handshake over this link takes about 92 ms in the worst case.

**Bandwidth.** For payload $B$ bytes, per-message protocol overhead $O$ bytes, and interval $T_u$ seconds:

$$BW=\frac{8\,(B+O)}{T_u}$$

For the palletizer example, $B=32+24=56$ bytes per 50 ms cycle, ignoring $O$:

$$BW=\frac{8\cdot 56}{0.05}=8960\ \text{bit/s}\approx 9\ \text{kbit/s}$$

That is a negligible share of a 100 Mbit/s link. Scan time and polling design, not bandwidth, usually limit performance.

**Link supervision timeout.** With heartbeat interval $T_u$, tolerated missed updates $k$, and jitter allowance $T_{jitter}$:

$$T_{wd}=k\cdot T_{u}+T_{jitter}$$

For $T_u=50$ ms, $k=3$, and $T_{jitter}=20$ ms, $T_{wd}=170$ ms.

### Data Consistency and Freshness

The two PLCs scan independently, so a receiver can read a block at the moment the sender is still updating it. A partial update ("tearing") mixes old and new values, for example a new `recipeId` with an old `targetCount`.

**Defenses**

- **Use transfer areas with guaranteed consistency.** Cyclic mechanisms such as I-Device transfer areas and produced/consumed tags transfer a configured block as a unit up to a documented limit. [Version dependent] The limits differ per platform and model.
- **Begin/end counters.** The sender writes `seqBegin`, then the payload, then `seqEnd`, all with the same value. The receiver accepts the frame only if `seqBegin = seqEnd`. [Inference] This detects tearing only if writes and reads preserve ordering, so add a CRC when ordering is not guaranteed.
- **Write the whole frame in one scan.** Build the frame completely in a single program scan before the transfer is triggered.
- **Handshake for commands.** For commands that must not be missed or executed twice, use a sequence-numbered command/acknowledge handshake (below) instead of a bit.
- **Double buffering.** Alternate between two buffers and publish a "valid buffer" index only after the buffer is fully written.

**Freshness.** A receiver cannot tell a steady value from a dead link unless the frame contains something that changes. A heartbeat counter incremented by the sender, and watched by the receiver, provides that. Never use "value unchanged" as a signal of failure.

### Command/Acknowledge Handshake

Use this pattern for actions such as "start batch," "load recipe," or "reset."

```mermaid
sequenceDiagram
    participant A as PLC A (Requester)
    participant B as PLC B (Executor)
    A->>A: cmdSeq = cmdSeq + 1, write command fields
    A->>B: Command block (cmdSeq = 7)
    B->>B: cmdSeq (7) differs from ackSeq (6)? Validate then execute
    B->>A: Status block (ackSeq = 7, result code)
    A->>A: ackSeq equals cmdSeq: command complete, read result
    Note over A,B: If ackSeq does not match before the timeout, A raises an alarm and may retry with the same cmdSeq
```

**Rules**

1. The requester increments `cmdSeq` once per new command and keeps it unchanged during retries.
2. The executor acts only when `cmdSeq` differs from the last value it handled, then stores that value as `ackSeq` and returns a result code.
3. Retries reuse the same `cmdSeq`, so a repeated delivery is not executed twice.
4. The requester applies a timeout and treats a missing acknowledgement as a fault, not as success.
5. The executor must reject commands that are invalid in its current state and return a specific result code.

### Siemens Example: One-Sided Exchange with PUT/GET (SCL)

With S7 communication, the client PLC reads from and writes to the data blocks of the server PLC, and the server needs no communication code. This example follows the palletizer contract: PLC A (client) writes a 32-byte command block into PLC B and reads a 24-byte status block from PLC B.

**Prerequisites**

- Configure an S7 connection between the two CPUs in the network view. The connection provides the `ID` used by the instructions.
- On PLC B, enable "Permit access with PUT/GET communication from remote partner" in the CPU's protection and security settings. It is disabled by default. Enabling it reduces protection, so see the security section.
- On PLC B, create `DB20` ("StatusToA", type `ST_StsBlock`) and `DB21` ("CmdFromA", type `ST_CmdBlock`) as non-optimized data blocks.
- On PLC A, create a data block `ExchangeDB` containing `cmd : ST_CmdBlock`, `rxRaw : ST_StsBlock`, `sts : ST_StsBlock`, and diagnostic variables.

**Types**



```
TYPE "ST_CmdBlock"
STRUCT
    protoVer    : UInt;
    alive       : UInt;
    seqBegin    : UDInt;
    cmd         : Word;
    recipeId    : UInt;
    targetCount : UDInt;
    speedSetpoint : Real;
    reserved    : Array[0..7] of Byte;
    seqEnd      : UDInt;
END_STRUCT
END_TYPE

TYPE "ST_StsBlock"
STRUCT
    protoVer    : UInt;
    alive       : UInt;
    seqBegin    : UDInt;
    state       : Word;
    faultCode   : UInt;
    actualCount : UDInt;
    actualSpeed : Real;
    seqEnd      : UDInt;
END_STRUCT
END_TYPE
```

**Client function block (PLC A)**



```
FUNCTION_BLOCK "FB_PeerExchange"
VAR_INPUT
    enable   : Bool;
    connId   : DWord;          // connection ID from the S7 connection (type depends on CPU family/version)
    pollTime : Time := T#50MS;
    wdTime   : Time := T#170MS;
END_VAR
VAR_OUTPUT
    linkOk    : Bool;          // peer heartbeat is alive
    dataValid : Bool;          // last status frame was consistent and compatible
    errCount  : UDInt;
    lastStatus: Word;
END_VAR
VAR
    state     : Int;
    get       : GET;
    put       : PUT;
    tPoll     : TON_TIME;
    tJob      : TON_TIME;
    tWd       : TON_TIME;
    seq       : UDInt;
    alive     : UInt;
    lastPeerAlive : UInt;
    aliveChanged  : Bool;
END_VAR

#aliveChanged := FALSE;   // set again below in the scan where a new frame is accepted

// Asynchronous instructions are called every scan, with the request driven by the state
#put(REQ := (#state = 10),
     ID := #connId,
     ADDR_1 := P#DB21.DBX0.0 BYTE 32,   // remote area must be a constant pointer
     SD_1 := "ExchangeDB".cmd);

#get(REQ := (#state = 20),
     ID := #connId,
     ADDR_1 := P#DB20.DBX0.0 BYTE 24,
     RD_1 := "ExchangeDB".rxRaw);

#tPoll(IN := (#state = 0) AND #enable, PT := #pollTime);
#tJob(IN := (#state = 10) OR (#state = 20), PT := T#2S);

CASE #state OF
    0:  // Wait for the poll interval, then stamp and send the command frame
        IF #tPoll.Q THEN
            IF #seq = 16#FFFFFFFF THEN #seq := 0; ELSE #seq := #seq + 1; END_IF;
            IF #alive = 16#FFFF THEN #alive := 0; ELSE #alive := #alive + 1; END_IF;
            "ExchangeDB".cmd.protoVer := 1;
            "ExchangeDB".cmd.alive := #alive;
            "ExchangeDB".cmd.seqBegin := #seq;   // header and trailer carry the same value
            "ExchangeDB".cmd.seqEnd := #seq;
            #state := 10;
        END_IF;

    10: // PUT command block into PLC B
        IF #put.DONE THEN
            #state := 20;
        ELSIF #put.ERROR OR #tJob.Q THEN
            #lastStatus := #put.STATUS;
            #errCount += 1;
            #state := 0;                         // poll timer provides the retry delay
        END_IF;

    20: // GET status block from PLC B
        IF #get.NDR THEN
            IF "ExchangeDB".rxRaw.seqBegin = "ExchangeDB".rxRaw.seqEnd
               AND "ExchangeDB".rxRaw.protoVer = 1 THEN
                "ExchangeDB".sts := "ExchangeDB".rxRaw;   // publish a consistent snapshot
                #dataValid := TRUE;
                IF "ExchangeDB".rxRaw.alive <> #lastPeerAlive THEN
                    #lastPeerAlive := "ExchangeDB".rxRaw.alive;
                    #aliveChanged := TRUE;
                END_IF;
            ELSE
                #dataValid := FALSE;
                #errCount += 1;
            END_IF;
            #state := 0;
        ELSIF #get.ERROR OR #tJob.Q THEN
            #lastStatus := #get.STATUS;
            #errCount += 1;
            #state := 0;
        END_IF;

    ELSE
        #state := 0;
END_CASE;

// Heartbeat supervision: timer resets in every scan where the peer's counter changed
#tWd(IN := NOT #aliveChanged, PT := #wdTime);
#linkOk := #enable AND NOT #tWd.Q;
IF NOT #linkOk THEN
    #dataValid := FALSE;
END_IF;
```

**PLC B logic (no communication instructions required)**



```
// Every scan on PLC B
"StatusToA".protoVer := 1;
"StatusToA".state := #machineState;
"StatusToA".faultCode := #activeFault;
"StatusToA".actualCount := #unitsProduced;
"StatusToA".actualSpeed := #speedActual;
IF #statusSeq = 16#FFFFFFFF THEN #statusSeq := 0; ELSE #statusSeq := #statusSeq + 1; END_IF;
IF "StatusToA".alive = 16#FFFF THEN "StatusToA".alive := 0; ELSE "StatusToA".alive := "StatusToA".alive + 1; END_IF;
"StatusToA".seqBegin := #statusSeq;
"StatusToA".seqEnd := #statusSeq;

// Accept the command block only if it is consistent and compatible
IF "CmdFromA".seqBegin = "CmdFromA".seqEnd AND "CmdFromA".protoVer = 1 THEN
    // copy fields into the machine's command image, then supervise "CmdFromA".alive with a watchdog
END_IF;
```

**Behavior notes**

- [Unverified] The duration of `DONE`/`NDR`/`ERROR` relative to `REQ` can differ between instruction versions. The example drops `REQ` in the same scan in which it sees the result. Verify on your CPU.
- The remote address in `ADDR_1` must be known at compile time. Changing a DB layout requires updating the pointers and the partner's DB.
- The `STATUS` code identifies the failure cause. Latch it and expose it to diagnostics.
- PLC B stamps `seqBegin` and `seqEnd` with the same value each scan. A tear shows up as a mismatch on PLC A.

### Rockwell Example: Produced/Consumed Tags and MSG

**Produced/consumed tags (cyclic, implicit)**

1. Define a user-defined data type (UDT), for example `UDT_LineToPallet`, containing only fields you intend to share.
2. On the producer, create a tag of that type and set its tag type to **Produced**. Set the maximum number of consumers.
3. On the consumer controller, add the producer to the I/O configuration so a connection to it exists.
4. Create a tag of the same UDT, set its type to **Consumed**, select the producer controller, and enter the producer's tag name as the remote data name. Set the requested packet interval (RPI).

| Setting | Guideline |
| --- | --- |
| RPI | Choose the slowest rate that meets the process need. Do not use the minimum by default. |
| Data type | The UDT definitions on both sides must match exactly. A mismatch faults the connection. |
| Size | Standard connections typically limit a tag to roughly 500 bytes, and larger sizes require support for large connections. [Version dependent] |
| Member types | [Unverified] Produced/consumed tags are commonly restricted to types such as DINT and REAL (and structures or arrays of them). Pack BOOLs into a DINT and verify against your Logix version. |
| Connection status | The consumed tag exposes connection status. Use it to drive link-lost handling. |
| Safety | Use CIP Safety produced/consumed tags on GuardLogix controllers for safety data. |

**Why it works well:** the connection is monitored by the protocol (a lost connection raises a fault flag), and consumers receive the entire UDT as one unit.

**Explicit messaging with `MSG` (CIP Data Table Read/Write)**

| `MSG` setting | Example |
| --- | --- |
| Message Type | CIP Data Table Read (or Write) |
| Source/Destination | Remote tag name and a local destination tag |
| Number of elements | Count of items to transfer |
| Communication path | `1, 2, 2, 192.168.1.20, 1, 0` |

The example path means: backplane port 1 to slot 2 (local Ethernet module), Ethernet port 2 to IP `192.168.1.20`, then backplane port 1 to slot 0 (target controller). Your slots and IP addresses will differ.



```
// Structured Text: poll a remote controller at a fixed interval
pollTimer(IN := NOT rdMsg.EN, PT := T#200MS);   // TON, started while no message is active

IF pollTimer.Q AND NOT rdMsg.EN THEN
    trigger := TRUE;
END_IF;

IF trigger THEN
    MSG(rdMsg);          // keep executing until .DN or .ER
END_IF;

IF rdMsg.DN THEN
    trigger := FALSE;    // success: consume the destination tag
END_IF;

IF rdMsg.ER THEN
    trigger := FALSE;    // failure: latch rdMsg.ERR and rdMsg.EXERR for diagnostics
    errCount := errCount + 1;
END_IF;
```

[Unverified] Rockwell's guidance for how and when `MSG` must be executed (rung or ST condition kept true until completion) is version-sensitive. Follow the instruction reference for your Logix version. Messages are queued per controller, so avoid triggering many concurrent messages.

### Modbus TCP Example: Register-Based Exchange Between Two PLCs

Modbus TCP is the lowest common denominator for mixed-vendor exchange. One PLC acts as the **server** and publishes a register map. The other acts as the **client** and polls it.

| Holding register (0-based address) | Size | Direction | Content |
| --- | --- | --- | --- |
| 0 | 1 | A to B | `protoVer` |
| 1 | 1 | A to B | `alive` |
| 2 | 1 | A to B | `cmd` bits |
| 3 | 1 | A to B | `recipeId` |
| 4–5 | 2 | A to B | `targetCount` (UDINT, high word first) |
| 100 | 1 | B to A | `protoVer` |
| 101 | 1 | B to A | `alive` |
| 102 | 1 | B to A | `state` |
| 103 | 1 | B to A | `faultCode` |
| 104–105 | 2 | B to A | `actualCount` (UDINT, high word first) |

**Practical rules**

- **Function codes:** read with FC03 (up to 125 registers per request) and write with FC16 (up to 123 registers per request).
- **Address offset:** many tools show 1-based or 4xxxx-style addresses (for example 40001) while the protocol uses 0-based offsets. Document which convention your engineering tool uses.
- **32-bit and REAL values:** Modbus defines only 16-bit registers. The word order for 32-bit values is a convention, so document it and test with known values.
- **Unit ID:** for direct TCP connections, check whether the device expects a particular unit identifier (commonly 1 or 255).
- **Atomicity:** a single FC03/FC16 request is the unit of consistency. Group related values into one contiguous request.
- **Heartbeat:** include an `alive` register because Modbus has no connection supervision beyond TCP.

**Test client (Python, raw frames)**

```python
import socket
import struct


def recv_exact(sock, n):
    data = b""
    while len(data) < n:
        chunk = sock.recv(n - len(data))
        if not chunk:
            raise ConnectionError("Connection closed by peer")
        data += chunk
    return data


def read_holding(host, start, qty, unit=1, tid=1, port=502):
    pdu = struct.pack(">BHH", 0x03, start, qty)
    mbap = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit)
    with socket.create_connection((host, port), timeout=2) as s:
        s.sendall(mbap + pdu)
        rtid, proto, length, runit = struct.unpack(">HHHB", recv_exact(s, 7))
        body = recv_exact(s, length - 1)
        fc = body[0]
        if fc & 0x80:
            raise RuntimeError(f"Modbus exception code {body[1]}")
        count = body[1]
        return list(struct.unpack(f">{count // 2}H", body[2:2 + count]))


print(read_holding("192.168.1.20", 100, 6))
```

**Output**



```
[1, 4021, 2, 0, 0, 1500]
```

The values correspond to `protoVer = 1`, `alive = 4021`, `state = 2`, `faultCode = 0`, and `actualCount = 1500` (the two registers `0` and `1500`, high word first).

### Beckhoff ADS and Other Native Options

**ADS (TwinCAT).** ADS lets one TwinCAT runtime read or write symbols or memory areas of another. The target is addressed by an **AMS NetId** and a **port** (typically 851 for the first TwinCAT 3 PLC runtime). The library function blocks `ADSREAD` and `ADSWRITE` take the target NetId, port, an index group and offset (or a symbol handle), a length, and a data buffer. They follow the `bExecute`-style pattern: trigger, wait while busy, then evaluate the error output. [Unverified] Route configuration (AMS routes between the two machines) and the index groups used for symbol access are version-specific, so follow the TwinCAT documentation.

**PROFINET I-Device.** One PLC is configured as an intelligent device of another controller. Input and output **transfer areas** are mapped to memory in each program, and the PROFINET IO cycle moves them. Update times are configurable. [Version dependent] Maximum area sizes and consistency lengths depend on the CPU.

**CC-Link IE.** Each station writes its own cyclic link registers and reads the others'. Link-device assignments, refresh ranges, and refresh times are defined in the network parameters. Transient (acyclic) messaging handles occasional data.

**OPC UA between PLCs.** One PLC runs an OPC UA server that exposes typed nodes. The other uses client function blocks to read and write them, or subscribes to changes. It brings authentication, signing, and encryption, at the cost of more configuration and processing time. [Inference] It is generally less suited to tight cyclic control exchange than a native fieldbus mechanism.

**MQTT.** Each PLC publishes retained status topics and subscribes to command topics on a broker. Use a clear topic namespace, quality-of-service levels appropriate to each topic, and TLS. A Last Will message lets the broker announce a PLC that disconnects unexpectedly.

### Link Supervision, Startup, and Failure Behavior

**Link state machine**

```mermaid
stateDiagram-v2
    [*] --> Down
    Down --> Connecting: enable
    Connecting --> Syncing: transport up
    Syncing --> Healthy: first consistent frame and version match
    Healthy --> Degraded: heartbeat missed
    Degraded --> Healthy: heartbeat resumes
    Degraded --> Down: watchdog timeout
    Syncing --> Down: version mismatch or timeout
    Down --> Connecting: retry delay elapsed
```

**Recommended failure behavior**

| Event | Receiver action |
| --- | --- |
| Heartbeat missing beyond $T_{wd}$ | Set link-fault alarm, mark all received data as stale |
| Stale command data | Fall back to a defined safe or neutral value (for example stop request, zero setpoint) as the process requires |
| Stale status data | Hold the last value with a "quality = stale" flag, or substitute a default |
| Version mismatch | Reject data, raise an alarm, never interpret an unknown layout |
| Peer in STOP or being downloaded | Treat as link loss. [Version dependent] Whether the peer's published data freezes, zeroes, or disappears differs between platforms. |
| Link recovery | Re-run the sync step. Do not apply stale commands automatically. Require a fresh command or operator acknowledgement where appropriate. |

**Startup sequencing**

1. Initialize all exchange data to safe defaults at the first scan.
2. Do not use received data until the first consistent frame with a matching `protoVer` has been accepted.
3. After a restart of either PLC, discard pending handshakes and begin from a known idle state.
4. For commands that start motion or process steps, require an explicit enable from the local PLC in addition to the remote command.

**Design guidance for command semantics**

- Use edge or sequence-number commands for actions. Never use a level that remains active after a link loss to keep a machine running.
- Keep authority local. The PLC that owns a machine decides whether a remote request is acceptable.
- Validate ranges (speeds, counts, recipe IDs) in the receiver before using them.

### Time Synchronization

If values need timestamps (event logs, sequence-of-events, trending), synchronize the controllers to a common source such as NTP or IEEE 1588 PTP, depending on what the hardware supports. Send timestamps as a documented format (for example UTC milliseconds in a LINT or two UDINTs). Exchange latency is variable, so apply timestamps at the source where the event occurred, not on arrival.

### Security Considerations

- **Enable only what is needed.** Remote access features such as S7 PUT/GET or Modbus write access reduce the controller's protection. Enable them only on connections that require them.
- **Restrict peers.** Configure IP allow-lists where the platform supports them, and use firewalls between zones. IEC 62443 describes zones and conduits.
- **Segment networks.** Put cell-to-cell traffic on dedicated VLANs or subnets and keep it separate from office and internet traffic.
- **Prefer authenticated, encrypted options where available.** OPC UA with signing and encryption, MQTT over TLS, and secured controller-to-controller communication on newer firmware ([Version dependent]) add protection that raw register protocols lack.
- **Validate all received data.** Treat peer data as untrusted input: range-check values and bounds-check any value used as an index.
- **Limit write scope.** Expose only the registers or tags a peer needs. Do not give peers direct write access to safety-relevant outputs.
- **Monitor.** Log connection events and access errors, and alarm on unexpected peers or repeated failures.

### Testing and Commissioning

**Test plan**

| Test | Expected result |
| --- | --- |
| Normal operation at the full update rate | Values match on both sides, no errors, scan times stay within budget |
| Pull the network cable (each side) | Link alarm within $T_{wd}$, safe fallback applied, automatic recovery after reconnection |
| Power-cycle each PLC | Clean re-sync, no stale commands executed |
| Put the peer in STOP, then RUN | Link loss detected, then recovery without operator intervention (or with the required acknowledgement) |
| Download a program change to one PLC | Version check prevents misinterpretation if the layout changed on one side only |
| Send out-of-range values from a test tool | Receiver rejects them and reports a fault |
| Inject a mismatched `seqBegin`/`seqEnd` | Frame is rejected and not applied |
| Maximum network load or broadcast storm simulation | Exchange degrades safely, control task keeps its scan time |
| Repeated commands with the same sequence number | Executed only once |

**Tools**

- Engineering software online monitoring and trace functions on both PLCs.
- Network capture with Wireshark (filters by IP address and port, for example `ip.addr == 192.168.1.20 && tcp.port == 502`).
- Protocol simulators or scripted clients and servers (such as the Python example above) to isolate PLC faults from network faults.
- Watch tables with forced or simulated peer data for single-sided testing.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No connection | Wrong IP or subnet, firewall, remote access disabled (for example PUT/GET), wrong port | Ping the peer, check subnet masks and gateway, confirm the peer is listening and permits access |
| Connection works but values are wrong | Offset or layout mismatch, endianness, word order, optimized memory access | Send known test values, compare byte by byte, verify DB or UDT definitions on both sides |
| Intermittent mismatched values | Tearing between partially updated blocks | Add begin/end counters or CRC, write the frame in one scan |
| Data stops updating but no error | Heartbeat not supervised, instruction not called every scan | Add a heartbeat watchdog, call asynchronous blocks unconditionally |
| Occasional timeouts under load | Message queue overflow, too many concurrent jobs, scan time too long | Serialize requests, increase poll intervals, review scan time |
| Fault after a program change | Mismatched UDT or DB layout, missing version check | Compare layouts, add `protoVer` and reject unknown versions |
| Consumer connection fault (produced/consumed) | Data type mismatch, producer tag not found, RPI too fast for network or module | Compare UDT definitions, verify tag names, increase the RPI |
| Commands executed twice | Retries without sequence numbers | Use sequence-numbered command/acknowledge |

### Best Practices Checklist

- Write the data contract (layout, types, byte order, units, versioning) before programming.
- Prefer native cyclic mechanisms for time-critical exchange between controllers of the same family, and open standards for mixed-vendor systems.
- Keep exchanged blocks small, contiguous, and fixed in layout. Reserve spare bytes for growth.
- Include a protocol version, a heartbeat counter, and a consistency mechanism (begin/end counters or CRC) in every block.
- Supervise the link with a watchdog sized by $T_{wd}=k\cdot T_u+T_{jitter}$ and define fallback behavior for every received value.
- Use sequence-numbered command/acknowledge handshakes for actions, and make retries idempotent.
- Call asynchronous communication blocks every scan, and add timeouts to every job.
- Latch status and error codes and expose them to HMI and diagnostics.
- Choose update intervals from process needs, not from the fastest value the hardware allows.
- Keep authority local, validate remote inputs, and never base safety functions on standard data exchange.
- Segment and restrict networks, enable only the remote-access features you need, and prefer secured protocols where available.
- Test link loss, power cycles, STOP/RUN transitions, and downloads before commissioning.

**Conclusion**

PLC to PLC data exchange combines a transport mechanism with an engineering discipline. The mechanism (I-Device, produced/consumed tags, PUT/GET, Modbus TCP, OPC UA, MQTT, and others) determines timing, scale, and configuration effort. The discipline determines whether the system behaves correctly when something goes wrong. A written data contract, version and heartbeat fields, consistency checks, sequence-numbered handshakes, explicit timeouts, and defined fallback behavior are what turn a working demo into a dependable multi-controller system. These practices apply on any platform even though the instruction names differ.

**Related Topics**

- PROFINET I-Device and PN/PN coupler configuration
- EtherNet/IP implicit and explicit messaging in depth
- Modbus TCP client and server function blocks
- OPC UA information modeling and PubSub for controllers
- MQTT and Sparkplug B for industrial data
- Safety communication between controllers (PROFIsafe, CIP Safety)
- Socket programming with TCP and UDP for custom protocols
- Industrial network segmentation and IEC 62443
- Time synchronization with NTP and IEEE 1588 PTP
- Redundant controller synchronization
- Protocol gateways and protocol conversion
- Wireshark analysis of industrial protocols