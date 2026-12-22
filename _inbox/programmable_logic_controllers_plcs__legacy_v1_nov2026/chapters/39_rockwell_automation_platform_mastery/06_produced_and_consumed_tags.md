## Produced and Consumed Tags

### Overview

**Produced and consumed tags** are the Logix 5000 mechanism for sharing controller-scoped tag data between Logix controllers over a backplane, EtherNet/IP, or ControlNet network. One controller (the **producer**) publishes a tag's data, and one or more controllers (the **consumers**) receive it into a locally defined tag.

The transfer is **implicit** (cyclic, connection-based CIP messaging, the same transport class used for I/O). No ladder or Structured Text instruction is needed to move the data. The data arrives at a rate set by the consumer's **Requested Packet Interval (RPI)**, independent of the program scan.

**Key Points**

- Producer/consumer data exchange is configured in tag properties and I/O Configuration, not in logic.
- Data is sent as a single packet, so the whole tag (array or UDT) is delivered together rather than member by member.
- It is a one-to-many model: one produced tag can feed multiple consumers.
- Every consumer uses a CIP connection. Connection budgets, not CPU time, are usually the limiting resource.
- Behavior, limits, and dialog labels vary by Studio 5000 Logix Designer revision, controller family, and communication module. Verify against the documentation for your firmware.

---

### Core Terminology

| Term | Definition |
| --- | --- |
| Produced tag | A controller-scoped tag configured with Type = Produced. Its data is made available to remote controllers. |
| Consumed tag | A controller-scoped tag configured with Type = Consumed. It receives data from a produced tag in a remote controller. |
| Producer | The controller that owns the produced tag. |
| Consumer | A controller that holds a consumed tag mapped to a producer's tag. |
| RPI | Requested Packet Interval. The rate at which the consumer requests updates, set in the consumed tag connection. |
| Max Consumers | A produced-tag setting that limits how many consumers may connect. It reserves connection resources. |
| Connection | A CIP connection (Forward_Open) that carries the cyclic data. |
| Multicast / Unicast | Delivery modes. Multicast sends one stream to many consumers. Unicast sends a separate stream per consumer. |
| CPS | Synchronous Copy instruction, used to copy data atomically with respect to the produced/consumed update. |

---

### Architecture and Connection Model

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Produced and Consumed Tag Data Flow (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Produced and Consumed Tag Data Flow (svg_diagram)</text>
<rect x="20" y="100" width="210" height="200" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="125" y="128" text-anchor="middle" font-weight="bold" fill="#000000">Controller A (Producer)</text>
<text x="125" y="156" text-anchor="middle" fill="#000000">Produced tag:</text>
<text x="125" y="176" text-anchor="middle" fill="#000000">P_Line1_Status</text>
<text x="125" y="204" text-anchor="middle" fill="#000000">Type: Line1_Data (UDT)</text>
<text x="125" y="224" text-anchor="middle" fill="#000000">Size: 48 bytes</text>
<text x="125" y="252" text-anchor="middle" fill="#000000">Max Consumers: 2</text>
<text x="125" y="272" text-anchor="middle" fill="#000000">Unicast allowed: Optional</text>
<rect x="300" y="165" width="180" height="70" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="390" y="192" text-anchor="middle" font-weight="bold" fill="#000000">EtherNet/IP Network</text>
<text x="390" y="212" text-anchor="middle" fill="#000000">Class 1 implicit connections</text>
<rect x="550" y="55" width="210" height="130" rx="8" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="655" y="82" text-anchor="middle" font-weight="bold" fill="#000000">Controller B (Consumer)</text>
<text x="655" y="108" text-anchor="middle" fill="#000000">Consumed tag: C_Line1_Status</text>
<text x="655" y="128" text-anchor="middle" fill="#000000">Type: Line1_Data (UDT)</text>
<text x="655" y="148" text-anchor="middle" fill="#000000">Remote Data: P_Line1_Status</text>
<text x="655" y="168" text-anchor="middle" fill="#000000">RPI: 50 ms</text>
<rect x="550" y="215" width="210" height="130" rx="8" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="655" y="242" text-anchor="middle" font-weight="bold" fill="#000000">Controller C (Consumer)</text>
<text x="655" y="268" text-anchor="middle" fill="#000000">Consumed tag: Line1_In</text>
<text x="655" y="288" text-anchor="middle" fill="#000000">Type: Line1_Data (UDT)</text>
<text x="655" y="308" text-anchor="middle" fill="#000000">Remote Data: P_Line1_Status</text>
<text x="655" y="328" text-anchor="middle" fill="#000000">RPI: 100 ms</text>
<line x1="230" y1="200" x2="298" y2="200" stroke="#1f2937" stroke-width="2.5" marker-end="url(#arrow)" />
<line x1="480" y1="185" x2="548" y2="130" stroke="#1f2937" stroke-width="2.5" marker-end="url(#arrow)" />
<line x1="480" y1="215" x2="548" y2="270" stroke="#1f2937" stroke-width="2.5" marker-end="url(#arrow)" />
<text x="390" y="365" text-anchor="middle" font-size="12" fill="currentColor">Data flows producer to consumers. Each consumer initiates its own connection and sets its own RPI.</text>
</svg>

#### Connection Establishment and Data Flow

The following sequence shows a typical lifecycle. Exact packet-level behavior may vary by platform and firmware.

```mermaid
sequenceDiagram
    participant C as Consumer Controller
    participant P as Producer Controller
    C->>P: Forward_Open (remote tag name, size, RPI, keying)
    P-->>C: Forward_Open response (accepted or extended error code)
    loop Every RPI while connection is healthy
        P->>C: Connected data packet (entire tag + sequence count)
        C->>C: Update consumed tag asynchronously to program scan
    end
    Note over C,P: If no packets arrive within RPI x timeout multiplier, connection times out
    C->>C: Set ConnectionFaulted, retain last received data
    C->>P: Re-attempt Forward_Open
```

#### How the Transfer Works

1. The consumer is configured with the producer controller in its I/O Configuration, the remote tag name, and an RPI.
2. When the consumer goes to Run (or the module is inhibited/uninhibited), it opens a connection to the producer. The producer verifies the tag name, data size, and electronic keying.
3. Once open, the producer sends the tag data cyclically at the negotiated rate.
4. The consumer copies the received data into its consumed tag **asynchronously** to the program scan, using the controller's communication service.
5. If packets stop arriving within the connection timeout (a multiple of the RPI, commonly 4× although version-dependent), the connection faults. A consumed tag typically retains its last received values, which can look like valid data.

---

### Supported Platforms and Networks

| Aspect | Details |
| --- | --- |
| Controller families | ControlLogix, GuardLogix, CompactLogix (5370, 5380, 5480 and others), SoftLogix, and Logix Emulate. Model-level support varies, so check the specific catalog number. |
| Networks | Local chassis backplane, EtherNet/IP, ControlNet. |
| Not supported | Micro800 and MicroLogix/SLC/PLC-5 families. These use MSG instructions instead. |
| Tag scope | Controller scope only. Program-scoped tags cannot be produced or consumed. |
| ControlNet | Produced/consumed connections can be scheduled (through RSNetWorx for ControlNet or equivalent). |
| EtherNet/IP | Unscheduled connections. Multicast or unicast delivery. |

---

### Data Types and Sizing Rules

#### Permitted Data

| Category | Guidance |
| --- | --- |
| Base types | SINT, INT, DINT, and REAL are supported. DINT and REAL are preferred for efficiency. |
| Arrays | Supported, for example `DINT[20]` or `REAL[16]`. |
| User-defined types (UDT) | Preferred. The structure must be **identical** in both controllers, including member names, types, and order. |
| Predefined/module-defined structures | Some are restricted. Verify in your software revision before relying on them. |
| BOOL | A standalone BOOL cannot be produced. BOOL members inside a UDT are allowed and are packed into hidden host bytes. |
| Size limit | Commonly cited limit is 500 bytes of data per produced tag. Platforms supporting larger connection sizes (Large Forward_Open) may allow more. [Unverified] for specific modern controllers, so check the product documentation. |

#### Sizing Example

A UDT is padded to alignment boundaries. For this UDT, assuming standard 4-byte alignment:

| Member | Type | Bytes |
| --- | --- | --- |
| Heartbeat | DINT | 4 |
| Mode | DINT | 4 |
| Setpoints | REAL[8] | 32 |
| StatusBits | DINT (32 packed bits) | 4 |
| AlarmBits | DINT (32 packed bits) | 4 |

$$S_{total} = 4 + 4 + (8 \times 4) + 4 + 4 = 48 \text{ bytes}$$

Adding spare members (for example `Spare : DINT[4]`) at design time keeps the size stable and avoids breaking consumer connections when a new value is needed later.

---

### Configuring a Produced Tag

**Procedure (Studio 5000 Logix Designer)**

1. In the producer project, open **Controller Tags** and select **New Tag**.
2. Set **Name** (for example `P_Line1_Status`), **Type = Produced**, **Scope = Controller**, and the **Data Type** (for example `Line1_Data`).
3. Click **Connection...** to open the produced-tag connection settings.
4. Set **Max Consumers** to the number of controllers that will consume the tag (commonly defaults to 2). Setting it higher than necessary wastes connection resources.
5. Optionally enable the unicast option (labeled approximately **Allow Unicast Consumer Connections**, version-dependent) if the network or consumers cannot use multicast.
6. Click OK and download. Write logic that populates the produced tag.

---

### Configuring a Consumed Tag

**Procedure**

1. In the consumer project, open **I/O Configuration**.
2. Add the producer controller as a module under the appropriate communication path. For example, add a `1756-L8x` controller under a `1756-EN2T` bridge or under the embedded Ethernet port of a CompactLogix 5380. Use a controller module of the correct type, major revision, and **electronic keying** setting.
3. Create a new tag with **Type = Consumed**, **Scope = Controller**, and the **same Data Type** as the producer's tag.
4. Click **Connection...** and set:
   - **Producer**: the remote controller module added in step 2.
   - **Remote Data**: the exact name of the produced tag (case-insensitive). Some revisions allow an instance number instead.
   - **RPI**: the update rate in milliseconds.
   - Optionally the unicast checkbox (labeled approximately **Use Unicast Connection over EtherNet/IP**, version-dependent).
5. Download and go to Run. The consumed tag is updated automatically.

---

### Complete Example

**Scenario:** `PLC_A` monitors Line 1 and produces a status structure. `PLC_B` consumes it for supervisory logic and display. PLC_B sends no data back.

#### Shared UDT (identical in both projects)

```text
UDT: Line1_Data
  Heartbeat   : DINT        // Incrementing counter from producer logic
  Mode        : DINT        // 0=Stop, 1=Manual, 2=Auto
  Setpoints   : REAL[8]     // Process setpoints
  StatusBits  : DINT        // Bit-packed status
  AlarmBits   : DINT        // Bit-packed alarms
```

#### Producer (PLC_A) Tags

| Tag | Type | Data Type | Notes |
| --- | --- | --- | --- |
| `P_Line1_Status` | Produced | Line1_Data | Max Consumers = 1 |
| `Stage_Line1` | Base | Line1_Data | Staging tag for building data |

#### Producer Logic (Structured Text, periodic task at 100 ms)

```text
// Build the data in a staging tag
Stage_Line1.Heartbeat := (Stage_Line1.Heartbeat + 1) MOD 1000000;
Stage_Line1.Mode := Line1_ModeActual;
Stage_Line1.StatusBits := Line1_StatusWord;
Stage_Line1.AlarmBits := Line1_AlarmWord;
// Setpoints are copied/assigned here as needed

// Atomic copy of the whole structure into the produced tag
CPS(Stage_Line1, P_Line1_Status, 1);
```

#### Consumer (PLC_B) Configuration

| Item | Setting |
| --- | --- |
| I/O Configuration | Producer module `PLC_A` added under the Ethernet module |
| Tag | `C_Line1_Status`, Type = Consumed, Data Type = Line1_Data |
| Producer | `PLC_A` |
| Remote Data | `P_Line1_Status` |
| RPI | 100 ms |

#### Consumer Logic (Structured Text) with Heartbeat Watchdog

```text
// Local snapshot of consumed data for consistent use during the scan
CPS(C_Line1_Status, Line1_Local, 1);

// Detect heartbeat movement
Hb_Changed := (Line1_Local.Heartbeat <> Hb_Last);
Hb_Last := Line1_Local.Heartbeat;

// Watchdog timer: runs while no heartbeat change is seen
IF Hb_Changed THEN
    RES(Wd_Timer);
ELSE
    Wd_Timer.PRE := 2000;     // 2 seconds
    TON(Wd_Timer);
END_IF;

Line1_Comms_OK := NOT Wd_Timer.DN;
```

**Output**

| Condition | `Line1_Comms_OK` | Interpretation |
| --- | --- | --- |
| Producer running, connection healthy | 1 | Heartbeat increments every 100 ms, so the watchdog keeps resetting. |
| Producer stops but connection stays open | 0 after 2 s | The data is stale, and the heartbeat shows the producer's logic is no longer updating it. |
| Cable disconnected / connection timeout | 0 after 2 s | The consumed tag holds its last values, and the watchdog still detects the loss. |

---

### Multicast vs. Unicast

| Aspect | Multicast | Unicast |
| --- | --- | --- |
| Packets on network | One stream serves all consumers | One stream per consumer |
| Bandwidth with many consumers | Low | Scales linearly with consumers |
| Switch requirements | IGMP snooping recommended on managed switches, otherwise multicast frames flood all ports | None beyond standard switching |
| Routing | Needs multicast routing and an adequate TTL value. Many EtherNet/IP modules default to a low TTL, so multicast does not traverse routers by default. | Routable like ordinary traffic |
| Per-consumer RPI | Producer sends at a common rate, which is generally the fastest consumer RPI. | Each connection runs at its consumer's RPI. |
| Typical use | Many consumers on one flat network | Few consumers, routed networks, or where multicast is not allowed |

**Bandwidth Estimate**

Packets per second for one stream at an RPI in milliseconds:

$$PPS = \frac{1000}{RPI}$$

Payload throughput for $N$ streams of $S$ bytes each (ignoring protocol overhead):

$$BW_{payload} = N \times S \times PPS$$

For a 200-byte tag at 20 ms RPI ($PPS = 50$):

- Multicast, 10 consumers: $N = 1$, so $1 \times 200 \times 50 = 10{,}000$ B/s (about 80 kbps).
- Unicast, 10 consumers: $N = 10$, so $10 \times 200 \times 50 = 100{,}000$ B/s (about 800 kbps).

Real network load is higher once Ethernet, IP, UDP, and CIP overhead are included.

---

### Connection Budgeting

Each consumed tag uses a connection in the consumer, and the producer reserves connection resources based on **Max Consumers**. Connections are finite in both the controller and the communication module, so every produced/consumed relationship competes with I/O modules, MSG instructions, HMI traffic, and produced/consumed tags from other applications.

| Resource | Practical guidance |
| --- | --- |
| Controller | Controller families have connection limits that differ widely. Consult the controller's documentation. |
| Communication module | EtherNet/IP bridge modules have their own CIP connection limits (typically in the range of dozens to a few hundred, depending on the model). [Unverified] for exact numbers, so check the catalog documentation. |
| Producer | Roughly one connection per consumer plus overhead. [Unverified] for the exact formula in a given revision. |
| Strategy | Combine related data into one UDT or array and consume it once, rather than creating many small tags that each need a connection. |

**Rule of thumb:** one large, well-organized tag consumes one connection, while twenty small tags consume twenty.

---

### Data Integrity and Coherence

Because produced and consumed tag updates happen asynchronously to the program scan, partially updated data is a risk when logic reads or writes a tag while the communication service is updating it.

**Guidelines**

- **Consume a whole UDT or array** as one tag. The packet is delivered as one unit, so members within a single tag stay consistent with each other.
- **Do not assume consistency across different tags.** Two separate consumed tags may be updated at different moments.
- **Use a staging tag and CPS** (Synchronous Copy) to write into a produced tag and to read from a consumed tag. CPS prevents the communication update from interleaving with the copy.
- **Avoid member-by-member writes** into a produced tag when consumers rely on the members being consistent.
- **Include a heartbeat counter** (and optionally a data-version or checksum member) so consumers can detect stale or incompatible data.
- **Treat the latency estimate as approximate:**

$$T_{worst} \approx T_{prod\_update} + RPI + T_{network} + T_{cons\_scan}$$

[Inference] This is a conceptual estimate for design purposes, not a guaranteed value. Actual latency depends on task periods, network load, and controller communication time slice.

---

### Monitoring and Diagnostics

| Method | What it tells you |
| --- | --- |
| Consumed-tag connection status (such as `.ConnectionFaulted`) | Indicates whether the consumer's connection to the producer is faulted. Member availability and naming are version-dependent. |
| Heartbeat watchdog | Confirms that the producer's logic is still updating the data, even if the connection looks healthy. |
| `GSV` instruction on the producer module object (for example `EntryStatus`, `FaultCode`, `FaultInfo`) | Reads the module-level status of the remote controller entry in I/O Configuration. |
| Module Properties > Connection tab | Shows connection status text and extended error codes online. |
| Controller Organizer I/O Configuration icons | Yellow warning or red fault indicators flag a broken or inhibited connection. |
| Controller properties > Communication / Advanced | Shows connection usage in some revisions. |

**Recommended pattern:** combine a connection-status check (fast fault detection) with a heartbeat watchdog (logic-alive detection). Use both to drive a single `Comms_OK` permissive, then define in your control logic what each machine should do when it drops.

---

### Troubleshooting

#### Common Connection Errors

Extended status codes below are standard CIP Forward_Open codes. Exact display text varies by software and firmware.

| Code | Typical Meaning | Typical Resolution |
| --- | --- | --- |
| 16#0100 | Connection in use or duplicate Forward_Open | Wait for the prior connection to time out, or cycle inhibit on the module. Check for duplicate consumer definitions. |
| 16#0106 | Ownership conflict | Another originator already holds an exclusive connection. Review configuration. |
| 16#0109 | Invalid connection size | The consumed tag's data type or size does not match the produced tag. Make the UDTs identical. |
| 16#0111 | RPI not supported | Choose a slower RPI that the producer or network module supports. |
| 16#0113 | Out of connections (originator side) | Reduce connections used or move to a controller or module with more capacity. |
| 16#011A | Target out of connections | Producer or its communication module is out of connections. Increase capacity or consolidate tags. |
| 16#0114 / 16#0115 / 16#0116 | Electronic keying mismatch (vendor, product type, or revision) | Match the I/O Configuration entry to the actual producer, or relax keying. |
| 16#0117 | Invalid produced or consumed application path | The remote tag name is wrong, not produced, or Max Consumers is too low. |
| 16#0203 | Connection timed out | Check network health, switch settings, multicast handling, and RPI/timeout. |
| 16#0204 | Connection request timed out | The producer is unreachable, off, or in a state that cannot respond. Check the path and addressing. |

#### Troubleshooting Flow

```mermaid
flowchart TD
    A[Consumed tag not updating] --> B{Module in I/O Configuration faulted?}
    B -- No --> C{Heartbeat changing?}
    C -- No --> D[Producer logic not updating staging or produced tag]
    C -- Yes --> E[Check consumer logic and tag references]
    B -- Yes --> F{Extended error code?}
    F -- 0109 --> G[Fix UDT or data size mismatch]
    F -- 0117 --> H[Verify remote tag name, Type = Produced, Max Consumers]
    F -- 0113 or 011A --> I[Free connections or consolidate tags]
    F -- 0114 to 0116 --> J[Correct electronic keying and module definition]
    F -- 0203 or 0204 --> K{Multicast in use?}
    K -- Yes --> L[Check IGMP snooping, TTL, routing or switch to unicast]
    K -- No --> M[Check cabling, IP addressing, path, and producer mode]
```

---

### Best Practices

- Define **one shared UDT** per data exchange and manage it from a single exported source so both projects stay identical.
- Reserve **spare members** in every UDT to avoid size changes later.
- Align the UDT on **DINT or REAL** boundaries and pack status flags into DINT words.
- Include a **heartbeat** and consider a **version identifier** member so consumers can detect an incompatible producer.
- Set **Max Consumers** to the actual number of consumers.
- Choose the **slowest RPI that still meets the process requirement**. A 10 ms RPI on non-critical data wastes bandwidth and CPU.
- Use **managed switches with IGMP snooping** when multicast is used, or choose unicast.
- Use **naming conventions** that reveal direction, such as `P_` for produced and `C_` for consumed tags.
- Decide in advance how each controller behaves on **loss of connection**, because the consumed tag keeps stale values.
- Make interlocks and safety-relevant decisions based on explicit status and watchdog logic rather than on data alone.
- **Plan changes carefully.** Altering the UDT or size of a produced tag generally requires updating and downloading every consumer, and some edits require offline changes or momentary connection loss. Test in a staging environment.

---

### Comparison with MSG-Based Transfers

| Feature | Produced/Consumed Tags | MSG (CIP Data Table Read/Write) |
| --- | --- | --- |
| Messaging class | Implicit (Class 1, connected, cyclic) | Explicit (connected or unconnected, event-driven) |
| Trigger | Automatic at RPI | Logic-triggered per message |
| Configuration | Tag properties and I/O Configuration | Message instruction and path configuration |
| Data integrity | Whole tag in one packet | Per message, with a data limit for each type of message |
| Multiple receivers | Native (multicast) | One message per destination |
| Targets | Logix controllers | Logix, SLC, PLC-5, MicroLogix, and others |
| Typical use | Cyclic status and command exchange among Logix controllers | Occasional, on-demand, or legacy-device transfers |
| Programming effort | Low | Higher, because of handshaking and error handling |
| Connection usage | One connection per consumed tag | One per cached connected MSG, or none if unconnected |

**Selection guideline:** use produced/consumed tags for repetitive, time-based exchanges between Logix controllers. Use MSG for on-demand transfers, non-Logix targets, or when the connection budget is exhausted.

---

### Safety Considerations (GuardLogix)

GuardLogix controllers support **safety tags** that can be produced and consumed between safety controllers using the CIP Safety protocol, with additional configuration, such as the safety network number (SNN), and a different connection model. Standard produced/consumed tags must not be used to exchange safety-rated data, and standard tags must not be relied upon for safety functions. Follow the controller's safety reference manual and the applicable safety standards for any safety application.

---

**Conclusion**

Produced and consumed tags provide a configuration-driven, deterministic-style way to exchange data between Logix controllers without message instructions. They work best when the data is organized into well-defined UDTs, connection budgets are managed, and consumers add their own watchdogs to detect stale data. Their consumed values persist when the connection fails, so a design must decide what happens in that case rather than assuming the data is current.

**Next Steps**

- Build a producer and consumer pair in Logix Emulate or on lab hardware, and deliberately break the connection to observe the retained values and error codes.
- Add a heartbeat watchdog and `ConnectionFaulted` handling to an existing project.
- Calculate the connection budget of a controller and its bridge modules for a planned system.

**Related Topics**

- CIP Connections and Requested Packet Interval (RPI) Tuning
- Electronic Keying and Module Compatibility
- MSG Instruction and CIP Data Table Read/Write
- EtherNet/IP Multicast, IGMP Snooping, and Network Segmentation
- User-Defined Data Types (UDTs) and Data Alignment
- Synchronous Copy (CPS) and Data Integrity Across Tasks
- Controller Connection Limits and Capacity Planning
- CIP Safety Produced/Consumed Tags in GuardLogix
- Add-On Instructions for Wrapping Comms Health Logic
- ControlNet Scheduled Connections