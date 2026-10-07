## IEC 61131-3 Communication Function Blocks


### Purpose and Scope

A **communication function block (communication FB)** is a reusable, stateful program organization unit (POU) that encapsulates one communication service: opening a connection, sending a message, reading or writing remote data, or receiving unsolicited data. The block hides the protocol stack behind a small interface of inputs, outputs, and status codes, so application logic in Structured Text (ST), Ladder Diagram (LD), Function Block Diagram (FBD), or Sequential Function Chart (SFC) can use network services without handling sockets or frames.

IEC 61131-3 defines the **language and execution model** (function blocks, instances, data types, tasks). It does not define network protocols. Standardized communication behavior comes from companion specifications and vendor libraries.

**Key Points**

- A communication FB is **asynchronous**: a network transaction usually takes longer than one scan, so the block holds internal state across scans and reports progress through status outputs.
- The calling program must run the FB instance **every scan** (unconditionally) and observe its handshake outputs (`Done`, `Busy`, `Error`). Skipping calls breaks state progression and edge detection.
- Handshake conventions (Execute/Done, REQ/DONE, Enable/Valid) differ between vendors. Parameter names, status codes, and abort behavior are platform-specific and firmware-dependent.
- Robust applications wrap communication FBs in a **sequencer** that adds timeouts, retries, backoff, data-quality tracking, and diagnostics.

### Standards and Library Landscape

| Source | What it defines | Notes |
| --- | --- | --- |
| IEC 61131-3 | FB and function semantics, instance data, `VAR_INPUT`/`VAR_OUTPUT`/`VAR_IN_OUT`, edge-detection FBs (`R_TRIG`, `F_TRIG`), timers (`TON`, `TOF`, `TP`), tasks. Edition 3 adds object-oriented extensions (methods, interfaces, namespaces) | No network protocol FBs |
| IEC 61131-5 (Communications) | A generic set of communication FBs and a model of device verification, data acquisition, control, and alarm reporting services | Edition 1.0 dates from 2000 and is rarely implemented verbatim [Inference] |
| PLCopen function block conventions | The Execute/Done/Busy/Error/ErrorID interface style used widely in motion control and reused by many communication libraries | A de facto pattern, not a protocol |
| PLCopen / OPC Foundation OPC UA client function blocks | Standardized FB interface for connect, read, write, subscribe, and method call against OPC UA servers | Check the specification version your runtime implements |
| Vendor libraries | Siemens (`TSEND_C`, `TRCV_C`, `MB_CLIENT`, `PUT`/`GET`), Rockwell (`MSG` instruction), CODESYS runtimes (Modbus, TCP/UDP, OPC UA libraries), Beckhoff (ADS FBs) and others | Most real projects use these |

#### IEC 61131-5 Service Model

The standard groups communication services into categories. The block names below are the commonly cited ones, and the exact names and parameter sets [Unverified] should be confirmed against the edition you use.

| Category | Typical blocks | Purpose |
| --- | --- | --- |
| Device verification | `STATUS`, `USTATUS` | Query or announce a remote device's operational state |
| Polled data acquisition | `READ` | Request data from a remote device |
| Programmed data acquisition | `USEND`, `URCV` | Unsolicited data transfer |
| Parametric control | `WRITE` | Write remote parameters or setpoints |
| Interlocked control | `SEND`, `RCV` | Confirmed transfers between peers |
| Alarm reporting | `NOTIFY`, `ALARM` | Event and alarm messaging |

Common to this model are request inputs, an identifier of the remote partner or connection, a "new data ready" style output, and an error and status pair.

### Architecture: Where the Communication FB Sits

```mermaid
flowchart TD
    APP["Application program: sequencer, data mapping, quality handling"] -->|"Execute, parameters, data buffers"| FB["Communication FB instance: handshake state machine"]
    FB -->|"Status: Done, Busy, Error, ErrorID"| APP
    FB <-->|"Requests and responses via system calls"| STACK["Runtime communication stack and driver: connection table, queues"]
    STACK <--> NIC["Network interface or communication module"]
    NIC <--> NET["Industrial network: TCP/UDP, fieldbus, OPC UA transport"]
    NET <--> REMOTE["Remote device: server, slave, peer PLC"]
```

The FB runs in the **task** that calls it, at the task's rate. The stack and driver typically run independently (separate thread, communication processor, or time slice), which is why the FB sees completion only at its next call after the response arrives.

### Function Block Mechanics That Matter for Communication

1. **Instance data persistence**: each FB instance owns its internal variables. Handshake state, timers, and connection handles survive between calls. Each concurrent transaction needs its **own instance** (or a block that explicitly queues requests).
2. **Call every scan**: the FB advances its state machine only when called. Calling an instance inside an `IF` branch means a falling edge or abort condition may never be seen.
3. **One call per scan per instance**: calling the same instance twice in one scan produces undefined sequencing on many platforms.
4. **Single-task ownership**: calling one instance from two tasks of different priority creates race conditions on its instance data.
5. **`VAR_IN_OUT` buffers**: large buffers are passed by reference so the FB reads or writes the application's memory directly. The buffer must not change while a transaction is in progress, or the data can be inconsistent.
6. **Functions cannot hold FB instances**: functions have no persistent state, so communication FB instances live in programs or other FBs.
7. **Online change and download** can reset instance data or drop connections. Design the sequencer to recover from an FB returning to its initial state.

### Handshake Conventions

| Style | Typical inputs | Typical outputs | Completion signal | How the block resets |
| --- | --- | --- | --- | --- |
| Execute/Done (PLCopen style) | `Execute` (rising edge starts) | `Done`, `Busy`, `Error`, `ErrorID` | `Done` is held until `Execute` goes low | `Execute` falls |
| REQ/DONE (vendor style) | `REQ` (rising edge starts) | `DONE`, `BUSY`, `ERROR`, `STATUS` | Often reported for a single call | Automatic. Behavior differs by block and firmware |
| Enable/Valid | `Enable` (level) | `Valid`, `Busy`, `Error`, `ErrorID` | `Valid` stays true while `Enable` is true and data is current | `Enable` falls |
| REQ/NDR (IEC 61131-5 style) | `REQ`, partner ID | `NDR` (new data ready), `ERROR`, `STATUS` | `NDR` flags fresh data | Block-specific |
| Message structure flags | Rung or enable condition | Flags in a message data structure such as `.EN`, `.DN`, `.ER` | Done and error bits | Condition falls and re-asserts |

**Key Points**

- **Execute-style** blocks are *edge-triggered*: holding `Execute` high does not repeat the transaction. To repeat, drop `Execute` for at least one call and raise it again.
- **Enable-style** blocks run continuously (for example a subscription or a persistent connection) and expose `Valid` to indicate that outputs are current.
- Never start a new request on a block while `Busy` is true unless its documentation explicitly allows queuing.

#### State Machine Inside a Typical Communication FB

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Busy: Execute rising edge, parameters latched
    Busy --> Done: Valid response received
    Busy --> Error: Timeout, protocol fault, or exception response
    Done --> Idle: Execute falls
    Error --> Idle: Execute falls
    Busy --> Idle: Abort when Execute falls (implementation-specific)
```

Parameters are normally latched on the rising edge of `Execute`. Changing input values while `Busy` is true usually has no effect on the transaction in progress, but this is implementation-specific.

#### Timing Across Scans

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Execute/Busy/Done Handshake Across Scans (svg_diagram)</title>
<rect x="0" y="0" width="900" height="330" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Execute/Busy/Done Handshake Across Scans (svg_diagram)</text>
<g stroke="#bbbbbb" stroke-width="1" stroke-dasharray="4,4">
<line x1="150" y1="50" x2="150" y2="290" />
<line x1="220" y1="50" x2="220" y2="290" />
<line x1="290" y1="50" x2="290" y2="290" />
<line x1="360" y1="50" x2="360" y2="290" />
<line x1="430" y1="50" x2="430" y2="290" />
<line x1="500" y1="50" x2="500" y2="290" />
<line x1="570" y1="50" x2="570" y2="290" />
<line x1="640" y1="50" x2="640" y2="290" />
<line x1="710" y1="50" x2="710" y2="290" />
<line x1="780" y1="50" x2="780" y2="290" />
<line x1="850" y1="50" x2="850" y2="290" />
</g>
<g font-size="11" fill="#555555" text-anchor="middle">
<text x="185" y="62">scan 0</text>
<text x="255" y="62">scan 1</text>
<text x="325" y="62">scan 2</text>
<text x="395" y="62">scan 3</text>
<text x="465" y="62">scan 4</text>
<text x="535" y="62">scan 5</text>
<text x="605" y="62">scan 6</text>
<text x="675" y="62">scan 7</text>
</g>

<text x="20" y="108" font-size="13" fill="`#111111`">Execute</text>

<text x="20" y="188" font-size="13" fill="`#111111`">Busy</text>

<text x="20" y="268" font-size="13" fill="`#111111`">Done</text>

<path d="M150,115 L220,115 L220,90 L500,90 L500,115 L850,115" fill="none" stroke="#2b5d9b" stroke-width="3" />
<path d="M150,195 L220,195 L220,170 L430,170 L430,195 L850,195" fill="none" stroke="#b86a14" stroke-width="3" />
<path d="M150,275 L430,275 L430,250 L500,250 L500,275 L850,275" fill="none" stroke="#2e7d32" stroke-width="3" />

<text x="228" y="82" font-size="11" fill="`#111111`">request accepted, parameters latched</text>

<text x="228" y="162" font-size="11" fill="`#111111`">network transaction in progress (asynchronous)</text>

<text x="436" y="242" font-size="11" fill="`#111111`">result seen at next call</text>

<text x="506" y="108" font-size="11" fill="`#111111`">program drops Execute after reading result</text>

<text x="506" y="218" font-size="11" fill="`#111111`">Done falls with Execute</text>

</svg>

The response may arrive in the middle of a scan, but the FB reports completion only when it is next called. The program therefore sees `Done` at the next scan boundary, and a transaction costs at least two scans of handshake overhead on top of the network round-trip time.

### Timing and Throughput Analysis

If a transaction has network round-trip time $RTT$ and the FB is called once per scan of duration $T_{scan}$, the number of scans a sequential transaction occupies is approximately:

$$k \approx \lceil RTT / T_{scan} \rceil + 2$$

where the extra scans account for submission and for observing completion and releasing the block. This is a simple model, and actual scheduling varies by runtime.

The time to poll $N$ items sequentially with a single FB instance is:

$$T_{poll} \approx N \cdot k \cdot T_{scan}$$

**Example**

With $T_{scan} = 10$ ms, $RTT = 8$ ms, and $N = 20$ reads: $k \approx \lceil 0.8 \rceil + 2 = 3$, so

$$T_{poll} \approx 20 \times 3 \times 10\ \text{ms} = 600\ \text{ms}$$

Running 4 FB instances in parallel (if the remote device and connection limits allow) reduces this to roughly $5 \times 3 \times 10 = 150$ ms. A larger block transfer is usually better still: reading 10 contiguous registers in one request is far cheaper than 10 single-register requests.

#### Timeout and Retry Budget

A timeout must exceed the worst-case response time of the whole path, including scan quantization:

$$T_{timeout} > RTT_{max} + 2 \cdot T_{scan}$$

With $n_r$ retries, the time before declaring a communication fault is:

$$T_{fault} \approx (n_r + 1) \cdot T_{timeout}$$

For $T_{timeout} = 2$ s and $n_r = 3$, the fault is declared after about 8 s. If the process needs faster detection, use a shorter timeout and a data-freshness watchdog instead of long retry chains.

Frame sizing for a Modbus TCP read of 10 holding registers: the request is 12 bytes (7-byte MBAP header plus 5-byte PDU), and the response is $9 + 2 \times 10 = 29$ bytes. A single Modbus read is limited to 125 registers.

### Practical Pattern: A Robust Polling Sequencer

The following is vendor-neutral and uses a hypothetical `FB_ReadRegisters` with an Execute/Done interface. Real libraries differ in names and parameters.

```iecst
FUNCTION_BLOCK FB_ReadRegisters
VAR_INPUT
    Execute   : BOOL;
    UnitId    : USINT;
    StartAddr : UINT;
    Quantity  : UINT;
END_VAR
VAR_OUTPUT
    Done    : BOOL;
    Busy    : BOOL;
    Error   : BOOL;
    ErrorID : DWORD;
END_VAR
VAR_IN_OUT
    Data : ARRAY[0..124] OF WORD;
END_VAR
// Implementation supplied by a vendor library; shown for interface only.
END_FUNCTION_BLOCK
```

```iecst
TYPE E_PollState :
(
    ST_IDLE    := 0,
    ST_WAIT    := 1,
    ST_RELEASE := 2,
    ST_BACKOFF := 3
);
END_TYPE
```

```iecst
PROGRAM PRG_Poller
VAR
    State        : E_PollState := ST_IDLE;
    Rd           : FB_ReadRegisters;
    Regs         : ARRAY[0..124] OF WORD;
    Process      : ARRAY[0..9] OF WORD;

    PollTimer    : TON;
    TimeoutTimer : TON;
    BackoffTimer : TON;
    StaleTimer   : TON;
    RttTimer     : TON;

    LastOk       : BOOL;
    RetryCount   : UINT;
    CommFault    : BOOL;
    DataQuality  : BOOL;
    LastRtt      : TIME;
    LastErrorID  : DWORD;
    OkCount      : UDINT;
    FailCount    : UDINT;
    i            : UINT;
END_VAR

// Timers are called every scan; their IN conditions follow the state
PollTimer(IN := (State = ST_IDLE), PT := T#100MS);
TimeoutTimer(IN := (State = ST_WAIT), PT := T#2S);
BackoffTimer(IN := (State = ST_BACKOFF), PT := T#5S);
RttTimer(IN := (State = ST_WAIT), PT := T#1H);

// The FB is called unconditionally every scan
Rd(Execute := (State = ST_WAIT),
   UnitId := 1,
   StartAddr := 0,
   Quantity := 10,
   Data := Regs);

CASE State OF
    ST_IDLE:
        IF PollTimer.Q THEN
            State := ST_WAIT;                 // Execute rises on entry
        END_IF

    ST_WAIT:
        IF Rd.Done THEN
            LastRtt := RttTimer.ET;
            FOR i := 0 TO 9 DO
                Process[i] := Regs[i];        // copy only after a successful read
            END_FOR
            LastOk := TRUE;
            RetryCount := 0;
            CommFault := FALSE;
            OkCount := OkCount + 1;
            State := ST_RELEASE;
        ELSIF Rd.Error OR TimeoutTimer.Q THEN
            LastErrorID := Rd.ErrorID;
            LastOk := FALSE;
            RetryCount := RetryCount + 1;
            FailCount := FailCount + 1;
            State := ST_RELEASE;
        END_IF

    ST_RELEASE:
        // Execute is now FALSE; wait until the FB is idle again before reuse
        IF NOT Rd.Busy THEN
            IF LastOk THEN
                State := ST_IDLE;
            ELSIF RetryCount > 3 THEN
                CommFault := TRUE;
                State := ST_BACKOFF;          // stop hammering a failed partner
            ELSE
                State := ST_IDLE;
            END_IF
        END_IF

    ST_BACKOFF:
        IF BackoffTimer.Q THEN
            RetryCount := 0;
            State := ST_IDLE;
        END_IF
END_CASE

// Freshness supervision: quality is good only if a read succeeded recently
StaleTimer(IN := NOT Rd.Done, PT := T#3S);
DataQuality := NOT StaleTimer.Q;
```

**Key Points**

- `Execute` is derived from the state, so leaving `ST_WAIT` always drops it and re-arms the edge trigger.
- Data is copied to the process area **only after success**, so a failed read never overwrites good values with partial data.
- A separate release state prevents starting a new request while the block is still `Busy`.
- The backoff state limits retry traffic against an unresponsive partner.
- Aborting a request by dropping `Execute` mid-transaction is implementation-specific. Some libraries finish the transaction internally and keep `Busy` high, which is why the release state waits for `Busy` to clear.

### Vendor Implementation Examples

These are illustrative. Verify block names, parameters, and status codes against the documentation for your exact CPU and firmware.

#### Siemens: Modbus TCP Client Call (SCL)

```iecst
"MB_CLIENT_DB"(REQ          := #req,
               DISCONNECT   := FALSE,
               MB_MODE      := 0,                 // 0 = read, 1 = write
               MB_DATA_ADDR := 40001,             // holding registers from address 0
               MB_DATA_LEN  := 10,
               MB_DATA_PTR  := "ModbusData".Regs,
               CONNECT      := "ModbusConnDB",    // connection description
               DONE         => #done,
               BUSY         => #busy,
               ERROR        => #err,
               STATUS       => #status);
```

Raise `REQ` for a new transaction. Watch `BUSY`, then evaluate `DONE` or `ERROR` together with `STATUS`. For generic TCP, the `TSEND_C` and `TRCV_C` family combine connection establishment with data transfer. Their outputs (`DONE`, `NDR`, `BUSY`, `ERROR`, `STATUS`) are normally evaluated in the call in which they change, so latch results in your own logic if needed.

#### Rockwell Logix: MSG Instruction

The `MSG` instruction is configured through a `MESSAGE` data structure. The application starts it with a rung condition and evaluates status bits in the structure (enable, enable-waiting, done, error, and timeout flags, plus extended error codes). Typical practice is to trigger the message on a one-shot, guard it with the `.EN` bit so it is not retriggered while active, and condition it on connection health.

#### CODESYS and Similar Runtimes

Modbus, TCP/UDP socket, and OPC UA client capabilities are normally supplied as libraries of function blocks with Execute or Enable style interfaces. The handshake pattern shown in the sequencer applies directly.

### OPC UA Client Function Blocks

OPC UA communication FBs (as specified for IEC 61131-3 by PLCopen and the OPC Foundation) follow the same pattern but with richer services:

| Service | Typical FB role | Handshake style |
| --- | --- | --- |
| Connect and disconnect | Establish a secure channel and session | Execute/Done |
| Read and write (single or list) | Access node values by node ID | Execute/Done |
| Subscription and monitored items | Receive value changes at a publishing interval | Enable/Valid |
| Method call | Invoke server methods with arguments | Execute/Done |
| Browse and node handle lookup | Resolve names to node references | Execute/Done |

Practical points:

- Resolve node identifiers or handles **once** at connection time and reuse them, because repeated browsing is slow.
- A subscription's sampling interval faster than the program's task cycle yields no extra information on the PLC side. Queue sizes decide whether intermediate changes are kept.
- Use a security policy with signing and encryption for production, manage certificates (including expiry), and avoid anonymous write access.

### Data Mapping and Serialization

Network data arrives as bytes or 16-bit words, while the application uses typed variables. The mapping layer must handle:

| Issue | Description | Mitigation |
| --- | --- | --- |
| Byte order | Big-endian network order versus the CPU's native order | Convert at the boundary and document it |
| Word order | 32-bit and 64-bit values spanning registers may have swapped word order between devices | Test at commissioning with a known value |
| Type reinterpretation | Treating a pair of words as a `REAL` requires a bit-pattern reinterpretation, not a numeric conversion. Whether a `DWORD_TO_REAL` conversion reinterprets bits or converts the number differs between implementations | Use the vendor's reinterpretation mechanism and test it |
| Structure packing | Compiler padding can change the layout of a `STRUCT` | Use explicitly packed structures or byte arrays |
| Strings | Character encoding and length-prefix conventions vary | Convert explicitly and bound lengths |
| Scaling | Raw integers represent engineering values | Apply scaling in one documented place |

**Example**

A vendor-extension `UNION` overlay (not part of the base IEC 61131-3 language) can reinterpret two words as a `REAL`, assuming a little-endian target and a source device that sends the high word first:

```iecst
TYPE U_WordsToReal :
UNION
    w : ARRAY[0..1] OF WORD;
    r : REAL;
END_UNION
END_TYPE
```

```iecst
// Regs[0] = high word, Regs[1] = low word from the remote device
Conv.w[0] := Regs[1];
Conv.w[1] := Regs[0];
Temperature := Conv.r;
```

Verify the result with a known test value, because endianness and word order are both device- and platform-dependent.

**Data consistency**: a multi-register structure read in one transaction is consistent as seen by the remote device only if that device updates it atomically. When it does not, use a head/tail sequence counter or a "data valid" handshake. Reading related values in a single request beats several separate requests.

### Server, Peer, and Unsolicited Communication

Not all communication is client-initiated polling.

| Pattern | Typical FBs | Design considerations |
| --- | --- | --- |
| TCP/UDP server | Listen, accept, receive, send | Limit simultaneous connections, validate message length and content before use, handle partial frames (stream protocols deliver bytes, not messages) |
| Producer/consumer | Cyclic data exchange between controllers | Add a heartbeat or sequence counter to detect frozen data |
| Unsolicited send/receive (`USEND`/`URCV` style) | Event-driven data | Define buffering behavior when the receiver is slow |
| Event and alarm reporting | `NOTIFY`/`ALARM` style or protocol-specific events | Acknowledge, deduplicate, and timestamp events |

For stream protocols such as TCP, a receive FB may return part of a message or several messages in one call. Frame reassembly (length prefix or delimiter) belongs in the application layer.

### Object-Oriented Abstraction (IEC 61131-3 Edition 3)

Edition 3 supports interfaces, which allow application logic to be independent of the transport:

```iecst
INTERFACE ITransport
    METHOD Request : BOOL
    VAR_INPUT
        Address : UINT;
        Count   : UINT;
    END_VAR
    END_METHOD

    METHOD IsDone : BOOL
    END_METHOD
END_INTERFACE
```

A Modbus FB and an OPC UA FB can each implement the same interface, so the sequencer, data mapping, and diagnostics are written once. Support for these constructs differs between runtimes.

### Error Handling and Diagnostics

#### Error Classes

| Class | Examples | Typical response |
| --- | --- | --- |
| Local configuration | Invalid parameter, buffer too small, connection resources exhausted | Fix configuration. Retry does not help |
| Connection | Refused, reset, unreachable, DNS failure, certificate rejected | Backoff and reconnect |
| Timeout | No response within the allowed time | Limited retries, then declare communication fault |
| Protocol | Exception response, malformed frame, version mismatch | Log with error code, avoid blind retry |
| Application | Remote device busy, value out of range | Handle per device semantics |

Modbus exception codes returned by a server include `0x01` (illegal function), `0x02` (illegal data address), `0x03` (illegal data value), `0x04` (server device failure), `0x0A` (gateway path unavailable), and `0x0B` (gateway target device failed to respond).

#### Diagnostic Data Structure

Expose per-link diagnostics to the HMI and historian:

```iecst
TYPE ST_LinkDiag :
STRUCT
    Connected   : BOOL;
    DataQuality : BOOL;
    LastErrorID : DWORD;
    OkCount     : UDINT;
    FailCount   : UDINT;
    LastRtt     : TIME;
    MaxRtt      : TIME;
    ReconnectCount : UINT;
END_STRUCT
END_TYPE
```

Trend `LastRtt` and `MaxRtt` together with the scan time. A rising round-trip time often shows overload before timeouts occur.

### Safe Behavior on Communication Loss

Define for every link what outputs and logic do when the data is stale:

- **Hold last value** for slowly changing, non-critical measurements, with a quality flag set to bad.
- **Substitute a safe value** for commands and interlocks.
- **Trip or stop** when loss of the link makes the process unsafe.

Safety-related data should use a certified safety protocol with its own watchdog (for example PROFIsafe or CIP Safety). Standard communication FBs must not be used for safety functions.

### Security Considerations

- Restrict which remote addresses a server FB accepts, and bound message sizes before processing.
- Validate every received value (range, rate of change) before it influences outputs.
- Write operations deserve the same scrutiny as write commands from an operator. Where possible, route remote commands through a command buffer that the program latches at a defined point in the scan.
- Use encrypted and authenticated transports where the runtime supports them, and keep credentials and certificates out of program source.
- Disable unused services and unused connection endpoints on the controller.

### Testing and Commissioning

1. **Unit-test the sequencer** in simulation by replacing the communication FB with a stub that produces `Done`, `Error`, or no response on demand.
2. **Fault injection**: unplug cables, power-cycle the remote device, delay responses, and send malformed frames. Check that the state machine recovers without manual intervention.
3. **Protocol capture**: use a mirror port or network tap and a protocol analyzer to verify addresses, lengths, byte order, and timing.
4. **Load test**: run at the target poll rate with all links active and compare the scan-time trend with and without communication load.
5. **Online change test**: confirm the sequencer returns to a defined state after a program modification.

### Design Checklist

1. Use one FB instance per concurrent transaction, called unconditionally every scan in a single task.
2. Wrap each FB in a sequencer with timeout, bounded retries, release state, and backoff.
3. Compute $T_{timeout}$ from the worst-case path and scan time, not from the typical response time.
4. Prefer block transfers over many small requests, and stagger periodic requests.
5. Copy received data to process variables only after a successful completion.
6. Track data freshness with a heartbeat or counter. A stable process value is not evidence of stale data.
7. Define the safe state for each link and document word order, scaling, and units.
8. Expose link diagnostics, including error codes and round-trip statistics.
9. Pin library and firmware versions in the project documentation, since handshake details change between releases.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| FB called only when a condition is true | Edge never re-arms, state machine stalls | Call every scan and control the `Execute` input instead |
| `Execute` held high permanently | Only one transaction occurs (edge-triggered block) | Drop and re-raise `Execute` |
| Same instance used by two tasks | Race conditions, corrupted state | One owner task per instance |
| New request while `Busy` | Ignored or rejected request, unexpected errors | Use a release state |
| Copying data before checking `Done` | Partial or stale values used | Copy only on success |
| Timeout shorter than path latency | Spurious faults, duplicate requests | Budget from worst case |
| No backoff on failure | Network flooding, partner overload | Retry limit with backoff delay |
| Ignoring status codes | Unexplained intermittent faults | Log `ErrorID` and `STATUS` values |
| Word-order and type-conversion assumptions | Silent wrong values | Commissioning test with known values |
| Polling faster than the remote device updates | Wasted load, no new information | Match poll rate to process dynamics |

**Conclusion**

IEC 61131-3 supplies the function block mechanism, and communication FBs apply it to network services through an asynchronous handshake that spans several scans. Reliable systems depend on understanding that handshake: one instance per transaction, unconditional calls every scan, edge-triggered requests released cleanly, and results consumed only on success. A sequencer around the vendor block adds the timeouts, retries, freshness tracking, and diagnostics that the block itself does not provide. Treating timing budgets, data mapping, and failure behavior as design items, and verifying them with fault injection and protocol captures, keeps communication predictable across platforms and firmware versions.

**Related Topics**

- PLC communication architecture and scan cycle interaction
- IEC 61131-5 service model and PLCopen function block conventions
- Modbus TCP and RTU client/server implementation details
- OPC UA client and server function blocks, subscriptions, and security policies
- Siemens PUT/GET, TSEND_C/TRCV_C, and Rockwell MSG configuration
- Data consistency, endianness, and structure packing across controllers
- Communication watchdogs, heartbeats, and safe-state design
- Protocol capture and fault injection for commissioning