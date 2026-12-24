## Communication Fault Detection


### Prerequisites

Communication fault detection builds on a handful of concepts. Each is defined here so the rest of the material can rely on it.

| Term | Definition |
| --- | --- |
| **Scan cycle** | The repeating PLC sequence: read inputs, execute program logic, write outputs, perform housekeeping and diagnostics. |
| **Industrial network / fieldbus** | A digital communication network linking controllers, remote I/O, drives, instruments, HMIs, and other controllers (for example, PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, Modbus RTU, PROFIBUS, OPC UA). |
| **Node / device** | Any participant on a network that sends or receives data. |
| **Client / server (master / slave, producer / consumer)** | Roles in a communication relationship. One side requests or produces data, and the other responds or consumes it. Terminology depends on the protocol. |
| **Cyclic communication** | Data exchanged automatically at a fixed update period, regardless of whether values changed. Typical for I/O data. |
| **Acyclic (explicit) communication** | Data exchanged on request, such as a read or write of a parameter or a message instruction. It is asynchronous and not strictly periodic. |
| **Connection** | A defined communication relationship between two nodes, usually with a monitored health state. |
| **Timeout** | A limit on how long a node waits for an expected message or response before declaring a failure. |
| **Watchdog** | A timer that raises an error if an expected event (a message, a counter change) does not occur in time. |
| **Latency** | The time between sending data and its availability to the receiver. |
| **Jitter** | Variation in the arrival time of periodic data. |
| **Signal quality** | A flag or value attached to a signal that states whether it can be trusted (good, uncertain, bad). |
| **Safe state** | A defined output condition that the process can tolerate when control is lost or degraded. |

If any of these terms is unfamiliar, review it first. Detecting a communication fault is a matter of noticing that an *expected exchange did not happen correctly or in time*, which is not meaningful without connections, timeouts, and watchdogs.

### Concrete Starting Example

A bottling line has a PLC that reads fill-level setpoints from a supervisory controller over Ethernet. At 14:02 a network switch is rebooted. For 8 seconds, no new setpoints arrive.

Two designs behave very differently:

- **Design A (no detection):** The PLC keeps reading the setpoint tag. The tag still holds the last received value, which looks perfectly normal. The PLC uses stale data for 8 seconds. When the network returns, a new setpoint arrives and the fill volume jumps. Nobody is told anything happened.
- **Design B (with detection):** A heartbeat counter from the supervisory controller stops changing. After 2 seconds, the PLC declares the link stale, marks the setpoint as bad quality, holds the last value for a bounded time, raises an alarm that names the link, and on return waits for stable data before trusting it again.

The central idea of this topic is that **a communication failure usually does not announce itself. The data simply stops updating, and the last value stays in memory looking valid. Detection means proving, continuously, that the data is fresh and correct.**

### Why Communication Faults Are Hard to See

| Characteristic | Consequence |
| --- | --- |
| **Stale data looks valid** | A tag holding the last received value is indistinguishable from a tag that is just not changing. |
| **Partial failures** | One device, one direction, or one message type may fail while others work. |
| **Intermittent behavior** | Brief dropouts and retries come and go, and are easy to miss. |
| **Asynchronous operation** | A message instruction may take many scans to complete, so "not done yet" is not the same as "failed". |
| **Layered causes** | A symptom at the application level can originate in the cable, a switch, an address conflict, a firewall rule, a device fault, or a software bug. |
| **Protocol-specific signals** | Each protocol reports health in its own way, with its own names and codes. |

**Key Points**

- Communication faults are detected through **absence of expected change** and through **explicit error indications**. Both are needed.
- The program must never assume that a received value is current without evidence.
- Detection is only useful if it triggers a **defined response**.

### Categories of Communication Faults

| Category | Description | Typical cause |
| --- | --- | --- |
| **Physical link loss** | The cable, port, or transceiver is down. | Cable break, loose connector, powered-off switch or device |
| **Connection loss / timeout** | The link is up but the logical connection is not established or has expired. | Device reset, overloaded device, configuration mismatch |
| **Partner failure** | The remote device or program stopped, though the network works. | Remote controller in Stop, application crash |
| **Stale (frozen) data** | The connection appears alive but the values are not being updated. | Remote program stopped writing, frozen data image |
| **Corrupted data** | Data arrives but is damaged or inconsistent. | Electrical noise, bad cabling, software bug |
| **Degraded quality** | Communication works but with retries, delays, or loss. | Marginal cable, congestion, duplex mismatch |
| **Configuration mismatch** | Parties disagree on addresses, data sizes, or formats. | Wrong IP address, changed data structure, firmware change |
| **Address or identity conflict** | Two devices claim the same address, or the wrong device answers. | Duplicate IP, replaced device with wrong identity |
| **Overload / congestion** | More traffic than the network or device can handle. | Broadcast storm, excessive polling, too many connections |
| **Protocol or application error** | The partner returns an error response. | Invalid address, access denied, unsupported function |
| **Time synchronization loss** | Devices lose a shared timebase. | Clock source failure, network delay |
| **Security-related failure** | Connection refused or terminated by a security mechanism. | Expired certificate, firewall rule, authentication failure |

### Detection Layers

Detection can occur at several layers. A good design uses more than one, because each catches faults the others miss.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img">
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Communication Fault Detection Layers (svg_diagram)</text>
<rect x="60" y="55" width="400" height="48" fill="#4e79a7" />
<text x="260" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#ffffff">5. Application: heartbeat, plausibility, sequence</text>
<rect x="60" y="115" width="400" height="48" fill="#59a14f" />
<text x="260" y="145" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">4. Message: done / error / timeout of instruction</text>
<rect x="60" y="175" width="400" height="48" fill="#edc948" />
<text x="260" y="205" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">3. Connection: protocol watchdog, connection status</text>
<rect x="60" y="235" width="400" height="48" fill="#f28e2b" />
<text x="260" y="265" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">2. Network: error counters, retries, topology</text>
<rect x="60" y="295" width="400" height="48" fill="#e15759" />
<text x="260" y="325" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#ffffff">1. Physical: link up/down, signal level</text>
<text x="500" y="85" font-family="sans-serif" font-size="12" fill="#111111">Catches stale data behind a healthy-looking link</text>
<text x="500" y="145" font-family="sans-serif" font-size="12" fill="#111111">Catches failed requests and error codes</text>
<text x="500" y="205" font-family="sans-serif" font-size="12" fill="#111111">Catches lost or expired connections</text>
<text x="500" y="265" font-family="sans-serif" font-size="12" fill="#111111">Catches degradation before failure</text>
<text x="500" y="325" font-family="sans-serif" font-size="12" fill="#111111">Catches cable and port faults</text>
<text x="450" y="385" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Lower layers are detected by hardware; higher layers are detected by program logic</text>
</svg>

**Key Points**

- A healthy link (layer 1) does not prove healthy data (layer 5). Always verify at the highest layer that matters to the process.
- Lower layers give fast, precise location of the problem. Higher layers give the proof that the *data* is usable.

### Detection Technique 1: Connection Status and Protocol Watchdogs

Many protocols maintain a monitored connection and report its state to the program.

| Mechanism | Description |
| --- | --- |
| **Connection status bits or structures** | The platform exposes whether each connection is established, faulted, or timed out. |
| **Protocol watchdog / timeout** | The partner (or the controller) expects a message within a configured time. If none arrives, the connection is declared lost. |
| **Update-time / RPI settings** | The configured data exchange period, with a multiplier that sets the timeout. |
| **Device presence and identity** | The controller verifies that the device on the connection matches the configuration. |

**Timeout derivation**

A common relationship is that the connection timeout is a multiple of the update period:

$$T_{\text{timeout}} = N \cdot T_{\text{update}}$$

where $N$ is the number of consecutive missed updates tolerated. For example, with $T_{\text{update}} = 10$ ms and $N = 4$, the timeout is 40 ms.

**Choosing $N$**

| Choice | Effect |
| --- | --- |
| Small $N$ | Fast detection, but brief disturbances cause false trips. |
| Large $N$ | Tolerates disturbances, but delays detection, so the process may act on stale data longer. |

[Unverified] The names of these settings, their allowed ranges, and the default multipliers differ by protocol and vendor. Confirm them in the product documentation and configuration tool.

**Key Points**

- The detection time is bounded by $T_{\text{timeout}}$. The process must be able to tolerate that much stale data.
- The timeout in the **device** and the timeout in the **controller** are independent, and each side must respond to its own detection.

### Detection Technique 2: Heartbeat and Alive Counters

When the protocol does not provide a trustworthy liveness indication, or when the *application* on the other side must be proven alive (not merely the network stack), use an **application heartbeat**.

A heartbeat is a value that the partner changes regularly. The receiver verifies that it keeps changing.

#### Why a Changing Counter

| Heartbeat type | Weakness |
| --- | --- |
| **Fixed bit set to TRUE** | A frozen data image or stuck value looks healthy. |
| **Toggling bit** | Better, but a partner that toggles at the wrong rate or a stuck toggle can be mistaken for alive. |
| **Incrementing counter** | Strong: any frozen image stops changing, and the sequence can be checked. |

#### Receiver Logic

```iecst
// Heartbeat monitoring (runs every scan of the receiving task)
VAR
    udiRemoteBeat : UDINT;   // value received from the partner
    udiBeatSeen   : UDINT;   // last value observed here
    udiScans      : UDINT;   // scans since the last change
    bLinkStale    : BOOL;
END_VAR

udiScans := udiScans + 1;
IF udiRemoteBeat <> udiBeatSeen THEN
    udiBeatSeen := udiRemoteBeat;
    udiScans    := 0;                       // counter changed: partner alive
END_IF

bLinkStale := (udiScans > C_STALE_SCANS);
```

**Choosing the limit**

$$C_{\text{STALE\_SCANS}} = \left\lceil \frac{T_{\text{stale,max}}}{T_{\text{scan}}} \right\rceil$$

Example: the process tolerates 2 s of stale data and the task runs every 10 ms, so:

$$C_{\text{STALE\_SCANS}} = \left\lceil \frac{2000}{10} \right\rceil = 200$$

The limit must also exceed the partner's own update period, with margin for jitter. If the partner increments its counter every 500 ms, a limit of 2 s (four partner periods) tolerates three missed increments.

#### Sender Logic

```iecst
// Partner side: increment at a fixed rate
tBeat(IN := NOT tBeat.Q, PT := T#500ms);
IF tBeat.Q THEN
    udiMyBeat := udiMyBeat + 1;
END_IF
```

**Key Points**

- Increment the counter **only when the partner's application is genuinely running its main logic**, for example at the end of a complete program cycle. A counter incremented by an independent timer could keep running while the real logic is frozen.
- Make the heartbeat **bidirectional** when both sides need assurance: each side sends its own counter and monitors the other's.
- Handle **counter wrap-around**. Using a "has it changed" test (inequality) rather than "is it larger" avoids wrap-around errors.

### Detection Technique 3: Message Instruction and Function Block Status

Acyclic communication (message instructions, read/write function blocks, client requests) reports its own outcome. The common status pattern is **Busy, Done, Error, ErrorID**.

#### State Model

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Busy: Execute rising edge
    Busy --> Done: Response OK
    Busy --> Error: Error response
    Busy --> Timeout: No response in time
    Done --> Idle: Execute cleared
    Error --> Idle: Execute cleared
    Timeout --> Idle: Execute cleared
```

#### Handling Pattern

```iecst
fbRead(Execute := bTrigger, Source := stRemote, Timeout := T#2s);

IF fbRead.Done THEN
    rRemoteValue    := stRemote.rValue;      // capture result
    rLastGoodValue  := rRemoteValue;
    udiFailCount    := 0;
    bRemoteStale    := FALSE;
ELSIF fbRead.Error THEN
    udiLastErrorId  := fbRead.ErrorID;       // capture
    udiFailCount    := udiFailCount + 1;
    IF udiFailCount >= C_FAIL_LIMIT THEN
        bRemoteStale := TRUE;                // consecutive failures: declare fault
    END_IF
END_IF
```

**Key Points**

- **Do not treat "not Done" as failure.** The instruction may still be Busy. Only an Error output or the application's own timeout means failure.
- **Always apply an application-level timeout** to acyclic requests, in case the instruction never reports completion. A request that hangs forever blocks the whole communication sequence.
- **Capture the error code** immediately. It identifies the failure type, and the instruction's outputs may be reset on the next execution.
- Use a **consecutive-failure counter** to avoid declaring a fault on a single lost message, while still detecting persistent loss.
- Do not issue a new request every scan unconditionally. Use a trigger, respect the Busy state, and bound the rate so the network and the partner are not overloaded.

### Detection Technique 4: Data Plausibility and Integrity Checks

A connection can be alive while the data is wrong. Content checks catch this.

| Check | Method | Detects |
| --- | --- | --- |
| **Range check** | Compare the value against its physically possible limits | Corrupted values, wrong units, wrong scaling |
| **Rate-of-change check** | Compare the change per update to the maximum plausible step | Spikes, glitches |
| **Frozen-value check** | Value is exactly unchanged far longer than the process allows | Stuck partner, frozen image |
| **Sequence number** | A message counter increments by exactly one per message | Lost, duplicated, or reordered messages |
| **Checksum / CRC** | A calculated value over the payload is compared to a transmitted value | Corrupted payload |
| **Redundant encoding** | The same value is sent in two forms (for example, value and its bitwise inverse) | Single-word corruption |
| **Structure version / size check** | Compare a version or length field with the expected one | Configuration mismatch after a change |
| **Cross-check against a local measurement** | Compare a received value with an independent local one | Wrong or stale remote data |

#### Sequence Number Check

```iecst
// Detect lost or duplicate messages
udiExpected := udiLastSeq + 1;
IF udiRxSeq = udiLastSeq THEN
    udiDuplicateCount := udiDuplicateCount + 1;      // same message seen again
ELSIF udiRxSeq <> udiExpected THEN
    udiLostCount := udiLostCount + (udiRxSeq - udiExpected);   // gap: messages lost
END_IF
udiLastSeq := udiRxSeq;
```

Unsigned subtraction handles wrap-around correctly in the gap calculation, as long as fewer than the full counter range is lost at once.

#### Redundant Encoding Check

```iecst
// Value and its bitwise inverse should always agree
IF (wValue XOR wValueInv) <> 16#FFFF THEN
    udiCorruptCount := udiCorruptCount + 1;
    bDataInvalid    := TRUE;
END_IF
```

**Key Points**

- Plausibility checks are cheap, and they give protection that does not depend on the network stack.
- These checks detect many random errors. They do **not** make a standard link suitable for safety functions. Safety communication uses certified protocols.
- When a check fails, **do not use the data**. Mark it bad and apply the fallback.

### Detection Technique 5: Network Health Monitoring

Degradation often shows up in counters before a connection fails.

| Indicator | What it suggests |
| --- | --- |
| **Rising CRC / frame error counts** | Electrical noise, damaged cable, bad connector |
| **Retransmissions / retries** | Packet loss, congestion, marginal link |
| **Increasing round-trip time** | Congestion, overloaded device, routing change |
| **Link flaps (up/down events)** | Loose connector, failing port or transceiver |
| **Duplex or speed mismatch** | Misconfigured port, causing collisions and loss |
| **Dropped packets at switch ports** | Congestion, buffer overflow |
| **Broadcast or multicast rate** | Possible loop or broadcast storm |
| **Cycle time overruns of cyclic exchange** | Overloaded controller or network |
| **Topology changes** | A cable moved, a device replaced, or a ring reconfigured |

#### Sources of Network Health Data

| Source | Notes |
| --- | --- |
| **Controller or interface module statistics** | Counters for frames, errors, and connections, exposed as tags or status structures |
| **Managed switch diagnostics** | Port counters, link state, topology, often reached through SNMP or a web interface |
| **Device diagnostics** | Per-device error counters and diagnostic buffers |
| **Dedicated network monitoring system** | An external system that collects and trends data |
| **Topology discovery protocols** | Detect neighbors and changes in structure |

[Unverified] Availability and naming of these counters differ by vendor, interface, and firmware version.

#### Counter-Based Warning Pattern

Counters grow forever, so detect **rate of change** over a window, not the raw total.

```iecst
// Run once per second in a slow task
udiErrNow   := udiNetErrorCounter;               // capture once
udiErrDelta := udiErrNow - udiErrLast;           // errors in the last second (wrap-safe)
udiErrLast  := udiErrNow;

// Warning if the rate exceeds a threshold for several consecutive seconds
IF udiErrDelta > C_ERR_RATE_WARN THEN
    uiBadSeconds := uiBadSeconds + 1;
ELSE
    uiBadSeconds := 0;
END_IF
bNetDegraded := (uiBadSeconds >= C_BAD_SECONDS);
```

**Key Points**

- A *rate* thresholds over time catches degradation without alarming on old, historical errors.
- Network warnings give maintenance time to act **before** the process is affected.
- [Inference] Threshold values depend on the network, the cabling, and the equipment. They must be established from observed baseline behavior for the installation.

### Detection Technique 6: Timing Supervision

Timing can reveal faults before a timeout occurs.

| Measurement | Use |
| --- | --- |
| **Actual update interval** | Compare to the configured period. Growth indicates congestion or overload. |
| **Round-trip time of requests** | Trend over time. A rising value is an early warning. |
| **Message age** | Time since the data was last updated. Compare to the allowed maximum. |
| **Jitter** | Spread of arrival times. High jitter can affect time-critical control. |

#### Message Age

$$A = t_{\text{now}} - t_{\text{last update}}$$

```iecst
// Age of received data
IF bNewDataArrived THEN
    udiLastArrival := udiNowMs;                   // from a free-running ms counter (placeholder)
END_IF
udiAgeMs := udiNowMs - udiLastArrival;            // unsigned subtraction is wrap-safe
bDataTooOld := (udiAgeMs > C_MAX_AGE_MS);
```

**Key Points**

- **Age** is a more direct measure of fitness for use than a simple alive flag, because it states exactly how old the value is.
- The maximum allowed age comes from the process, for example how long a controlled variable can go without a fresh setpoint.
- Where partners have synchronized clocks, **timestamps** in the data allow age to be measured end to end, not only at arrival.

### Signal Quality for Communicated Data

The same quality concept used for hardware signals applies to communicated data. Combine all detection results into one quality decision per data item.

| State | Meaning | Typical use |
| --- | --- | --- |
| **Good** | Connection healthy, data fresh, checks passed | Use normally |
| **Uncertain** | Degraded link, near age limit, or minor check failure | Use with caution, raise a warning |
| **Bad** | Connection lost, data stale, or integrity check failed | Do not use for control, apply the fallback |

```iecst
bConnOk    := bConnectionEstablished AND bDeviceIdentityOk;
bFresh     := NOT bLinkStale AND NOT bDataTooOld;
bIntegrity := NOT bDataInvalid AND bRangeOk;

IF bConnOk AND bFresh AND bIntegrity THEN
    IF bNetDegraded THEN
        eQuality := E_QUALITY_UNCERTAIN;
    ELSE
        eQuality := E_QUALITY_GOOD;
    END_IF
ELSE
    eQuality := E_QUALITY_BAD;
END_IF
```

Evaluate quality **in one place**, then let every consumer of the data use the result.

### Responding to a Communication Fault

Detection must lead to a **defined response**. A typical sequence is bounded substitution, then escalation.

| Stage | Action |
| --- | --- |
| **1. Detect** | Quality becomes bad. Latch the event and capture first-out data. |
| **2. Hold** | Use the last good value for a short, defined time, only if the process tolerates it. |
| **3. Fallback** | Switch to a safe default, a local setpoint, or a degraded mode. |
| **4. Escalate** | If the condition persists beyond a limit, start a controlled stop or move to the safe state. |
| **5. Recover** | On return, verify identity, wait for stable data, re-initialize, and require a reset for severe losses. |

```iecst
CASE eQuality OF
    E_QUALITY_GOOD, E_QUALITY_UNCERTAIN:
        rSetpoint  := rRxSetpoint;
        rLastGood  := rRxSetpoint;
        tBadHold(IN := FALSE);
        bCommFault := FALSE;

    E_QUALITY_BAD:
        tBadHold(IN := TRUE, PT := T#2s);
        rSetpoint := rLastGood;                    // short hold of last good value
        IF tBadHold.Q THEN
            rSetpoint  := C_SAFE_SETPOINT;         // defined fallback
            bCommFault := TRUE;                    // escalation flag for the sequence
        END_IF
END_CASE
```

**Key Points**

- Holding the last value indefinitely is dangerous. The process may change while the program is using stale data.
- The hold time and the fallback come from the **process hazard analysis**, not from convenience.
- **Both directions matter.** The PLC must handle loss of *incoming* data. The *partner* must also handle loss of data from the PLC, and the PLC's outputs on a remote module depend on that module's own fault-state configuration.

### Outputs on Remote Devices

When the PLC sends commands to a remote output device, a communication fault means the PLC can no longer control that device. The device must protect itself.

| Setting | Purpose |
| --- | --- |
| **Output fault state** | What the remote outputs do when the connection is lost (off, hold, defined value) |
| **Fault-state delay or hold time** | [Unverified] Some devices allow a delay before the fault state is applied. Availability varies. |
| **Device-side watchdog** | The device detects that the controller stopped sending and acts on its own |

**Key Points**

- The remote device's configured fault state is the **only** protection while the link is down. The PLC cannot act on a device it cannot reach.
- Set the fault state per device from the hazard analysis so that it matches the process safe state.
- Verify the behavior by physically disconnecting the link on a test system.

### Reconnection Handling

Recovery is a risk point. A device that returns after a loss may hold stale state, or the PLC may resume with outdated assumptions.

1. **Confirm identity.** Verify that the returning device matches the configuration (same type, address, firmware where relevant).
2. **Wait for stable data.** Require a continuous period of good quality before trusting it again.
3. **Re-initialize.** Rewrite parameters or setpoints the device lost during the outage.
4. **Bound automatic retries.** Limit re-enable attempts in a time window.
5. **Require authorization** for severe losses, with an operator reset.
6. **Resume gradually** where a sudden jump in a setpoint or command could cause harm.

```iecst
// Require stable data before declaring recovery
tStable(IN := (eQuality = E_QUALITY_GOOD), PT := T#3s);
bLinkRecovered := tStable.Q;

IF bCommFault AND bLinkRecovered AND bOperatorReset THEN
    bCommFault := FALSE;
END_IF
```

### Alarm Design for Communication Faults

| Technique | Purpose |
| --- | --- |
| **Root-cause grouping** | One "network segment lost" alarm instead of one alarm per device behind it |
| **Location and identity** | State which partner, which link, and which address failed |
| **Delay filtering** | Require the condition to persist briefly, so transient glitches do not alarm |
| **Severity levels** | Distinguish warnings (degraded link) from faults (link lost) |
| **First-out capture** | Preserve the earliest fault, since later ones are often consequences |
| **Rate limiting** | Prevent a flapping link from flooding the alarm list |
| **Counters** | Record the number of occurrences and the last time |

| Level | Example | Response |
| --- | --- | --- |
| Information | Link established | Log only |
| Warning | Error rate rising, round-trip time growing | Notify maintenance |
| Minor fault | Non-critical partner lost | Alarm, degraded operation |
| Major process fault | Critical partner lost | Controlled stop |

[Inference] This severity scale is a design convention. It is not defined by IEC 61131-3.

### Uniform Diagnostic Structure

Use one data structure per monitored link, so that every link behaves identically and can be scanned by one routine.

```iecst
TYPE ST_CommLink :
STRUCT
    sName          : STRING[40];     // for example 'Supervisory PLC link'
    eQuality       : E_Quality;      // good, uncertain, bad
    bConnected     : BOOL;           // connection established
    bFresh         : BOOL;           // heartbeat and age checks passed
    bIntegrityOk   : BOOL;           // plausibility and checksum passed
    bActive        : BOOL;           // present fault condition
    bLatched       : BOOL;           // latched until reset
    udiAgeMs       : UDINT;          // age of last update
    udiLastErrorId : UDINT;          // last captured error code
    udiFailCount   : UDINT;          // consecutive failures
    udiTotalFaults : UDINT;          // occurrence counter
    dtFirstSeen    : DATE_AND_TIME;  // timestamp of first occurrence
END_STRUCT
END_TYPE
```

Scan an array of these with a bounded loop to build summary flags for the HMI.

```iecst
bAnyCommFault := FALSE;
FOR i := 1 TO C_NUM_LINKS DO
    IF aLink[i].bActive THEN bAnyCommFault := TRUE; END_IF
END_FOR
```

### Detection Flow

```mermaid
flowchart TD
    A["Collect indicators<br/>(connection status, heartbeat, message status, counters)"] --> B["Check connection and identity"]
    B --> C["Check freshness<br/>(heartbeat change, data age)"]
    C --> D["Check integrity<br/>(range, sequence, checksum)"]
    D --> E{"All checks passed?"}
    E -- "Yes" --> F["Quality good<br/>(uncertain if link degraded)"]
    E -- "No" --> G["Quality bad:<br/>latch event, capture first-out"]
    G --> H["Hold last good value<br/>for bounded time"]
    H --> I{"Condition persists<br/>beyond hold time?"}
    I -- "No" --> F
    I -- "Yes" --> J["Fallback / controlled stop / safe state"]
    J --> K["Alarm with location, group by root cause"]
    K --> L["Recovery: identity check, stable data,<br/>re-initialize, operator reset"]
    F --> M["Use data normally"]
```

### Worked Example: Supervisory Link with Remote I/O Station

**Scenario:** a filling line PLC receives a setpoint and a recipe number from a supervisory controller over Ethernet, and controls a remote I/O station over an industrial network. The requirements are:

1. Loss of the supervisory link must not stop the PLC. The line holds the last setpoint for up to 2 s, then switches to a local safe setpoint and raises an alarm.
2. Loss of the remote I/O station must cause a controlled stop of the line.
3. Stale supervisory data must be detected even if the network link stays up.
4. A rising network error rate must raise a warning before the link fails.
5. After recovery, data must be stable for 3 s and an operator must reset the fault.
6. Every detection must record a first-out event with a timestamp.

**Step 1: Classify each condition**

| Condition | Detection | Level | Response |
| --- | --- | --- | --- |
| Supervisory heartbeat stops (limit 2 s) | Heartbeat counter | 2 | Hold 2 s, then local safe setpoint, alarm |
| Supervisory connection lost | Connection status | 2 | Same response, grouped under one alarm |
| Setpoint outside range | Range check | 2 | Reject, keep last good value, alarm |
| Remote I/O station lost | Connection status and module diagnostics | 3 | Controlled stop, alarm |
| Network error rate high for 5 s | Counter rate | 1 | Warning to maintenance |
| Recovery after loss | Stable-data timer and operator reset | 0 | Log |

**Step 2: Configure the platform**

| Item | Setting |
| --- | --- |
| Supervisory link loss | Does **not** cause a controller major fault (the program handles it) |
| Remote I/O connection timeout | Set to a multiple of the update period, chosen to balance fast detection against false trips |
| Remote output module fault state | Outputs **off** (the safe state for this line) |
| Network statistics | Interface error counters exposed to the program |

**Step 3: Program the handling**

```iecst
// ---- Supervisory heartbeat (runs every 10 ms) ----
udiScans := udiScans + 1;
IF udiSupBeat <> udiBeatSeen THEN
    udiBeatSeen := udiSupBeat;
    udiScans    := 0;
END_IF
bSupStale := (udiScans > 200);                       // 200 x 10 ms = 2 s

// ---- Quality ----
bRangeOk := (rRxSetpoint >= C_SP_MIN) AND (rRxSetpoint <= C_SP_MAX);
IF bSupConnected AND NOT bSupStale AND bRangeOk THEN
    eSupQuality := E_QUALITY_GOOD;
ELSE
    eSupQuality := E_QUALITY_BAD;
END_IF

// ---- Hold, then fallback ----
IF eSupQuality = E_QUALITY_GOOD THEN
    rSetpoint := rRxSetpoint;
    rLastGood := rRxSetpoint;
    tSupHold(IN := FALSE);
ELSE
    tSupHold(IN := TRUE, PT := T#2s);
    rSetpoint := rLastGood;
    IF tSupHold.Q THEN
        rSetpoint := C_LOCAL_SAFE_SETPOINT;
        aLink[C_SUP].bActive := TRUE;
    END_IF
END_IF

// ---- Remote I/O station: controlled stop ----
IF NOT bStationOk THEN
    bRequestControlledStop := TRUE;
    aLink[C_STATION].bActive := TRUE;
END_IF

// ---- First-out ----
IF (aLink[C_SUP].bActive OR aLink[C_STATION].bActive) AND NOT bFirstOutLocked THEN
    dtFirstOut      := GetDateTime();                // placeholder
    udiFirstOutLink := SelectedLinkIndex();          // placeholder
    bFirstOutLocked := TRUE;
END_IF
```

**Step 4: Network warning (slow task, 1 s)**

```iecst
udiErrNow   := udiIfErrorCounter;
udiErrDelta := udiErrNow - udiErrLast;
udiErrLast  := udiErrNow;
IF udiErrDelta > C_ERR_RATE_WARN THEN
    uiBadSeconds := uiBadSeconds + 1;
ELSE
    uiBadSeconds := 0;
END_IF
bNetWarning := (uiBadSeconds >= 5);
```

**Step 5: Verify on a test system**

| Test | Expected result |
| --- | --- |
| Unplug the supervisory cable | Setpoint held for 2 s, then local safe setpoint, one alarm naming the link, controller stays in Run |
| Stop the supervisory program but leave the network up | Heartbeat stops, stale detected, same response as above |
| Send an out-of-range setpoint | Rejected, last good value kept, alarm raised |
| Unplug the remote I/O station | Controlled stop, outputs go to the configured fault state, one root-cause alarm |
| Reconnect the supervisory link | Data must be good for 3 s, then operator reset clears the fault |
| Inject network errors on a test segment | Warning appears after 5 consecutive bad seconds |
| Cause two faults in sequence | First-out record keeps the earlier one |

**Output**



```
Supervisory cable unplugged: hold 2 s -> local safe setpoint, alarm, controller Run
Supervisory app frozen:      heartbeat stale -> same response
Remote station lost:         controlled stop, outputs to fault state
Error rate rising:           warning before any loss of link
```

**Conclusion:** the design proves data freshness instead of trusting the link, bounds the use of stale values, separates fault levels by consequence, and relies on the remote device's configured fault state to protect the process while the link is down.

### Platform and Protocol Notes

The detection mechanisms differ across protocols. The table lists general patterns, not guaranteed features.

| Protocol family | Typical detection features |
| --- | --- |
| **PROFINET** | Device presence and watchdog supervision of the cyclic connection, diagnostic alarms with incoming and outgoing states, topology and port statistics |
| **EtherNet/IP** | Connection timeout derived from the update interval and a multiplier, connection status, and per-module fault information |
| **EtherCAT** | Working counter checking on each frame, link and device state machine, per-slave error counters |
| **PROFIBUS** | Station diagnostics, watchdog on slave side, live list of stations |
| **Modbus TCP / RTU** | Exception responses, request timeouts, no built-in liveness, so the application must add a heartbeat or polling check |
| **OPC UA** | Session and subscription status, keep-alive messages, status codes with each value, and server timestamps |
| **IO-Link** | Port status, device presence, event messages, validity flags for process data |

[Unverified] Feature names, defaults, and behavior differ by vendor, device, and firmware version. Always verify them against the documentation for the target equipment.

**Key Points**

- Protocols with **built-in connection supervision** still need application-level freshness checks for data *content*.
- Protocols **without** built-in supervision (Modbus is a common example) depend entirely on application timeouts and heartbeats.
- OPC UA values carry a status code and timestamps, and the program should use them.

### Safety and Standards Considerations

- **Standard communication is not safety communication.** Safety-related data (emergency stop, guard interlocks) must use certified safety communication profiles and safety controllers, following IEC 61508, IEC 62061, ISO 13849, and the manufacturer's safety manual. Safety protocols add their own sequence numbers, time expectation, addressing, and CRC protection, which standard heartbeat logic cannot reproduce.
- **Do not suppress communication faults to keep running.** Any suppression must be authorized, time-limited, recorded, and justified.
- **Define the safe state** for every remote output and verify it on loss of communication.
- **Cybersecurity** is a related concern. Communication failures can also be caused by deliberate attacks, and security standards such as IEC 62443 address that. Detection logic for reliability does not replace a security design.
- **Document** the detection design: which links are monitored, the timeouts, the responses, and the ownership of each alarm.

[Inference] Regulatory and customer requirements differ by industry. Confirm the applicable requirements for the specific application.

### Testing Communication Fault Detection

A detection path that was never triggered is untested. Faults are rare, and the first real occurrence should not be the first execution.

| Technique | Description |
| --- | --- |
| **Cable disconnect** | Unplug the link at the device and at the switch, and verify detection time and response. |
| **Device power-off or reset** | Cycle the partner's power and observe reconnection behavior. |
| **Partner application stop** | Stop the remote program with the network up, to test heartbeat and freshness detection. |
| **Switch or segment shutdown** | Disable a port or segment and observe root-cause grouping. |
| **Network impairment** | Use a test tool to add delay, loss, or errors on a test network, and observe warnings and thresholds. |
| **Corrupt data injection** | Send out-of-range, wrong-length, or inconsistent data and verify rejection. |
| **Configuration mismatch** | Change an address or data structure on the partner and observe identity and size checks. |
| **Repeated and concurrent faults** | Trigger several faults and verify first-out, grouping, and rate limiting. |
| **Detection-time measurement** | Measure the time from the failure to the program's response, and compare it with the process tolerance. |
| **Power-cycle and restart** | Verify that counters, latches, and logs behave as designed across a restart. |

**Key Points**

- Perform tests on a system that is not connected to a live process, or with outputs disabled.
- Measure **actual detection time** and compare it with the tolerance of the process.
- Re-test after firmware updates and network changes, since behavior is platform-specific.

### Common Pitfalls

| Pitfall | Why it hurts | Remedy |
| --- | --- | --- |
| Trusting the last received value | Stale data looks valid | Prove freshness with a heartbeat or age check |
| Relying on link status alone | The partner's application may be frozen | Add an application-level heartbeat |
| Fixed-bit heartbeat | A frozen image looks healthy | Use a changing counter |
| Heartbeat driven by an independent timer | Keeps running while the real logic is frozen | Increment it from the partner's main program cycle |
| Treating "not Done" as an error | The request may still be Busy | Use Error outputs and an application timeout |
| No application timeout on requests | A hung request blocks the sequence | Add a bounded timeout to every acyclic request |
| Declaring a fault on one lost message | Nuisance faults | Use a consecutive-failure count or a tolerance of $N$ updates |
| Timeout too long | The process acts on stale data too long | Derive the timeout from the process tolerance |
| Timeout too short | False trips from jitter | Include margin for jitter and retries |
| Holding the last value indefinitely | The process may drift unobserved | Bound the hold time, then apply a fallback |
| Ignoring the remote device's fault state | The device may run unsafely when the link drops | Configure the output fault state from the hazard analysis |
| Resuming immediately on reconnection | Stale or uninitialized state | Verify identity, require stable data, re-initialize |
| Alarm floods | Operators miss the root cause | Group by root cause and show location |
| Using raw error totals | Old errors cause permanent alarms | Use rate-of-change over a window |
| Unbounded or per-scan message requests | Network and partner overload | Trigger on demand and bound the rate |
| Counter wrap-around errors | False faults at wrap | Use inequality tests and unsigned subtraction |
| Treating standard heartbeat logic as safety | False sense of integrity | Use certified safety communication |
| Not testing detection paths | Failures found in production | Inject faults and measure detection time |

### Design Checklist

| Question | Pass condition |
| --- | --- |
| Is every communication link classified by criticality and tolerance to stale data? | Yes, documented |
| Does each link have detection at more than one layer? | Yes |
| Is data freshness proven (heartbeat, age, or sequence)? | Yes |
| Are connection timeouts derived from update period and process tolerance? | Yes |
| Do all acyclic requests have error handling and an application timeout? | Yes |
| Are plausibility and integrity checks applied to received data? | Yes |
| Is quality evaluated in one place for each data item? | Yes |
| Is the use of stale data bounded in time, with a defined fallback? | Yes |
| Is the output fault state set for every remote output device? | Yes, matching the safe state |
| Is reconnection handled with identity check, stable-data wait, and reset? | Yes |
| Are alarms grouped by root cause with location and first-out? | Yes |
| Are network error rates monitored as rates, with warnings? | Yes |
| Is a uniform diagnostic structure used? | Yes |
| Has each detection path been tested and its detection time measured? | Yes |
| Are safety functions kept on certified safety communication? | Yes |

### Checkpoint: Verify Understanding

Answer these before moving on. Answers follow.

1. Why is a tag that still holds a plausible value not proof that communication is healthy?
2. A partner increments a heartbeat every 500 ms. The receiver runs every 10 ms and must tolerate at most 3 s of staleness. What is a suitable stale-scan limit, and what must be true of the relationship to the partner's period?
3. A message instruction shows neither Done nor Error for several scans. Is this a failure? What should the design add?
4. Why is a changing counter a better heartbeat than a bit that is always TRUE?
5. A network error counter has reached 1,000,000 over two years. Why is a threshold on the raw total a poor warning, and what is better?
6. A remote output module loses its connection to the PLC. Which setting, rather than the PLC's program, determines what its outputs do?
7. Can heartbeat and CRC logic in standard PLC code make a link suitable for an emergency stop signal? Explain.

**Answers**

1. A communication failure usually leaves the last received value in memory unchanged, and that value looks valid. Without evidence of fresh updates (a changing heartbeat, data age, or sequence number), stale data cannot be told apart from a value that is simply not changing.
2. $\lceil 3000 / 10 \rceil = 300$ scans. The limit must exceed the partner's update period with margin for jitter. Here 3 s covers six partner periods, so several missed increments are tolerated before declaring staleness.
3. Not by itself, because the instruction may still be Busy. The design should add an application-level timeout on the request, capture the error code when Error appears, and use a consecutive-failure counter before declaring a link fault.
4. A fixed TRUE bit can remain TRUE in a frozen data image, so it looks healthy even when the partner has stopped. A counter must keep changing, so a frozen image is detected.
5. The total includes historical errors that no longer matter, so the warning would stay active permanently or never be meaningful. A better method is to calculate errors per interval (a rate, using wrap-safe subtraction) and warn when the rate stays above a threshold for several consecutive intervals.
6. The module's configured output fault state (off, hold, or a defined value), together with any device-side watchdog, because the PLC cannot act on a device it can no longer reach.
7. No. Safety-related signals require certified safety communication profiles and safety controllers, which provide sequence checks, time expectation, addressing, and CRC protection under a safety certification. Standard-code checks provide no safety integrity level.

### Summary

**Key Points**

- Communication faults rarely announce themselves. **Stale data looks valid**, so the program must prove freshness and correctness continuously.
- Detect at **several layers**: physical link, network statistics, connection status, message results, and application-level heartbeat and plausibility.
- Derive **timeouts** from the update period and the process tolerance: $T_{\text{timeout}} = N \cdot T_{\text{update}}$.
- Use **incrementing heartbeat counters** driven by the partner's real program cycle, and use inequality tests to survive wrap-around.
- Treat acyclic requests with **Busy, Done, Error** handling, a capture of the error ID, an application timeout, and a consecutive-failure count.
- Add **plausibility, sequence, and checksum** checks, and monitor **rates** of network errors for early warning.
- Combine results into one **quality** decision per data item, **bound** the use of stale values, then apply a fallback or controlled stop.
- Configure **remote output fault states** from the hazard analysis, since they protect the process while the link is down.
- Handle **reconnection** with identity check, stable-data wait, re-initialization, and an authorized reset.
- Group alarms by **root cause**, capture **first-out**, use a **uniform diagnostic structure**, test every path by fault injection, and keep safety functions on **certified safety communication**.

**Conclusion**

Communication fault detection replaces the assumption that data is current with continuous evidence that it is. A sound design layers connection supervision, heartbeats, message status handling, integrity checks, and network health monitoring, then converts the results into a single quality decision that drives a bounded and well-defined response. Combined with deliberate configuration of remote output fault states, careful reconnection handling, and root-cause alarming, this approach keeps the process under control through network disturbances and gives maintenance the information needed to find the cause quickly.

**Related Topics**

- Module and device diagnostics
- Major and minor fault classification and controller response
- Fault routines and error organization blocks
- Industrial Ethernet diagnostics (PROFINET, EtherNet/IP, EtherCAT)
- Modbus and serial communication error handling
- OPC UA session, subscription, and status code handling
- Network monitoring with SNMP and managed switch diagnostics
- Redundant networks and ring topologies (media redundancy)
- Alarm management and root-cause suppression
- Signal quality, validation, and substitution strategies
- Industrial cybersecurity and secure communication (IEC 62443)
- Functional safety communication profiles and safety protocols (IEC 61508, IEC 62061, ISO 13849)