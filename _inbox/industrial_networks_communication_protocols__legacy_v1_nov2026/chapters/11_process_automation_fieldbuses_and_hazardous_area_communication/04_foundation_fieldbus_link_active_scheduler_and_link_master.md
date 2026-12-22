## FOUNDATION Fieldbus Link Active Scheduler and Link Master


### Scope and Terminology

This reference covers the medium-access control of a FOUNDATION Fieldbus (FF) H1 segment: the Link Active Scheduler (LAS), Link Master (LM) devices, basic devices, the schedule (macrocycle), scheduled and unscheduled traffic, token-based permission to transmit, live list maintenance, LAS redundancy, time distribution, and engineering and troubleshooting practice.

- **FOUNDATION Fieldbus H1:** The 31.25 kbit/s process-automation fieldbus of the FieldComm Group. It uses the IEC 61158-2 Type 1 physical layer and supports control in the field through function blocks that execute in the devices.
- **Data Link Layer (DLL):** In FF, the layer above the physical layer that controls who may transmit and when. It is specified in IEC 61158 (Type 1 data link) and the FF specifications.
- **Link Active Scheduler (LAS):** The single device on an H1 link that, at any moment, controls access to the medium. It issues scheduled and unscheduled transmission permissions, maintains the live list, and distributes time.
- **Link Master (LM):** A device with the capability to become the LAS. It holds a copy of the link schedule and the information needed to take over.
- **Basic device:** A device that cannot become the LAS. It can only transmit when granted permission.
- **Link:** The set of devices sharing one H1 segment (or several segments joined by repeaters) under one LAS. A *link* is defined by a single LAS, even across repeaters.
- **Live list:** The list of devices currently active on the link, maintained by the LAS.
- **Macrocycle:** The repeating period of the schedule. Scheduled communication and function block execution are organized inside it.
- **CD (Compel Data):** A DLL message from the LAS that commands a device to publish a data value (scheduled traffic).
- **PT (Pass Token):** A DLL message from the LAS that gives a device permission to transmit for a limited time (unscheduled traffic).
- **PN (Probe Node) and PR (Probe Response):** The mechanism the LAS uses to discover new devices at unused addresses.
- **TD (Time Distribution):** A DLL message that distributes the link-wide data link time.
- **CT (Compel Time):** A DLL message used to synchronize or request time.
- **Publisher / Subscriber:** The scheduled communication model, in which a publisher sends a value on a CD and subscribers receive it from the same transmission.
- **Client / Server and Report Distribution:** Unscheduled communication models used for configuration, diagnostics, and alarms.
- **VCR (Virtual Communication Relationship):** A configured communication channel in the application layer. FF uses publisher-subscriber, client-server, and source-sink (report distribution) VCRs.
- **Schedule:** The configured timetable of CD messages and function block execution times for one link.
- **Standards and documents:** IEC 61158 (Type 1 DLL and application layer), IEC 61784-1 (CPF 1), and FieldComm Group specifications such as FF-821 (data link layer service) and FF-822 (data link layer protocol). [Unverified: specification numbers and revision levels vary by source, so check the current FieldComm Group catalogue.]

Values below (times, address ranges, and parameters) are commonly published figures or typical practice. Device implementations differ, so always confirm them against the device manuals, the device description (DD), and the system vendor documentation. Behavior may vary between devices and firmware versions.

---

### Role of the LAS in the FF Architecture

H1 is a **deterministic, centrally scheduled** protocol. Unlike a contention-based network, no device transmits on its own initiative. The LAS grants every transmission, so timing is predictable and function block execution can be coordinated with data exchange.

```mermaid
flowchart TD
    UL["User layer: function blocks and schedule"] --> AL["Application layer: FMS and FAS, VCRs"]
    AL --> DLL["Data link layer: LAS, Link Master, token, live list, time distribution"]
    DLL --> PHL["Physical layer: IEC 61158-2 Type 1, 31.25 kbit/s"]
```

The LAS provides these functions:

| Function | Description |
| --- | --- |
| Scheduled communication | Issues CD messages at precise offsets in the macrocycle so publishers send their data |
| Unscheduled communication | Passes the token (PT) to devices in the time left between scheduled transmissions |
| Live list maintenance | Probes for new devices, detects removed devices, and updates the live list |
| Time distribution | Broadcasts the link time so all devices share a common time base |
| Schedule distribution | Holds the active schedule and, through Link Masters, makes it available for backup |
| Redundancy coordination | Backup LMs monitor the LAS and take over on failure |

Without an active LAS, no communication occurs on the link. This is why LAS redundancy is a core design topic.

---

### Device Classes: Basic Device, Link Master, Bridge

| Device class | Can become LAS | Holds schedule copy | Typical role |
| --- | --- | --- | --- |
| Basic device | No | No | Field transmitters, positioners, and simple instruments |
| Link Master (LM) | Yes | Yes (configured or received) | Devices with a larger communications stack, often controllers, host interface cards, or selected field devices |
| Bridge | Yes (and links multiple segments) | Yes | Connects links at the data link layer, with its own LAS responsibilities |

Notes:

- The **Link Master capability** is a property of the device's data link layer implementation. A device may support it but be configured as a basic device.
- A device that is an LM has the parameter `LAS` capability enabled in its data link configuration, and its **node address** relative to the LAS-eligible range determines its priority.
- In many systems the **host interface** (a linking device, H1 card, or controller port) is the primary LAS, and one or more field devices are configured as backup LMs to keep the segment alive if the host interface fails. A segment running with a field-device LAS can continue the scheduled loops even when the host is lost. [Inference: whether the control loops continue depends on the configuration of function blocks and fail-safe behavior.]

---

### Address Space and Priority

H1 node addresses are 8-bit values, partitioned by function.

| Address range (decimal) | Use |
| --- | --- |
| 0 – 15 | Reserved (commonly 0x00 – 0x0F) |
| 16 – 247 | Permanent and visitor device addresses (typically 0x10 – 0xF7) |
| 248 – 251 | Reserved for default (unconfigured) device addresses (0xF8 – 0xFB) |
| 252 – 255 | Visitor or temporary addresses, including 0xFC – 0xFF |

Within the usable range, the following convention applies on most systems:

- **Low addresses (starting at 0x10)** are used for Link Master devices, and the LAS is normally assigned the lowest address in the link. Devices with lower addresses have higher precedence in LAS selection.
- **Higher addresses** go to basic devices.
- **Default addresses (0xF8 – 0xFB)** are the temporary addresses a new or unconfigured device takes until a permanent address and tag are assigned.

The data link layer parameter set includes:

| Parameter | Meaning |
| --- | --- |
| `FUN` (First Unpolled Node) | The first node address that the LAS does **not** poll for the token. Addresses below `FUN` are polled |
| `NUN` (Number of consecutive Unpolled Nodes) | Count of consecutive addresses not polled (the gap) |
| `V(ST)` Slot Time | Maximum time a device waits for a response (in octet times) |
| `V(MID)` Minimum Inter-PDU Delay | Minimum gap between DLPDUs |
| `V(MRD)` Maximum Reply Delay | Maximum time for a reply |
| `V(TTR)` | Target token rotation time (when used) |
| `V(FUN)`, `V(NUN)` | Variable names for `FUN` and `NUN` as stored in the DLL management information base |
| `PHLO` | Physical layer overhead (preamble length and so on) |

The purpose of `FUN` and `NUN` is **efficiency**. If devices only occupy addresses 0x10 – 0x1F and 0xF8 – 0xFB, the LAS does not waste time sending the token to the unused addresses 0x20 – 0xF7. It sets `FUN` and `NUN` so that this large gap is skipped, and only probes it occasionally for new devices.

**Example: effect of address planning**

A link uses 8 devices at addresses 0x10 – 0x17 and nothing else. If `FUN = 0x18` and `NUN = 0xDF` (unpolled addresses 0x18 – 0xF6), the LAS passes the token to only 8 addresses in each pass, plus occasional probing. If `NUN` were set to zero, the LAS would send a token to all addresses from 0x10 to 0xF7, which wastes up to $232 - 8 = 224$ polling slots per rotation.

**Output**

Setting the unpolled gap correctly removes about 224 unnecessary slot-time waits from each token cycle. With a slot time of, for example, 8 octet times (about 2 ms), the saving would be hundreds of milliseconds. [Inference: the actual slot time and the exact polling behavior depend on the device implementation and the configured DLL parameters.]

---

### Communication Types Controlled by the LAS

#### Scheduled (Cyclic) Communication

- The LAS holds a **schedule** listing the time offset (within the macrocycle) at which each CD message is issued.
- When the offset arrives, the LAS sends a CD to a specific device and VCR (buffer). The addressed **publisher** puts the data on the bus, and all configured **subscribers** receive it from that same transmission.
- This is a **publish-subscribe** exchange. One transmission serves many receivers, which conserves bandwidth.
- Scheduled messages carry process data (for example the OUT parameter of an AI block going to a PID block) and keep exact timing.

```mermaid
sequenceDiagram
    participant LAS as LAS
    participant P as Publisher (AI device)
    participant S1 as Subscriber 1 (PID device)
    participant S2 as Subscriber 2 (Host)
    LAS->>P: CD (Compel Data) for VCR n
    P-->>LAS: DT (data, value + status)
    Note over P,S2: Subscribers receive the same DT frame
    P-->>S1: DT received as buffered data
    P-->>S2: DT received as buffered data
```

#### Unscheduled (Acyclic) Communication

- In the time between scheduled CDs, the LAS passes a **token (PT)** to devices in the live list, one after another.
- A device holding the token may transmit unscheduled messages (client-server requests and responses, alarm and event reports, trend data, and diagnostics) until it has no more to send or until its maximum token-hold time expires.
- It then returns the token to the LAS.
- Unscheduled traffic is therefore **best-effort within the available window**. Scheduled traffic has priority.

```mermaid
sequenceDiagram
    participant LAS as LAS
    participant D1 as Device A
    participant D2 as Device B
    LAS->>D1: PT (Pass Token)
    D1-->>D1: Send queued messages (client/server, alarms)
    D1-->>LAS: Return token
    LAS->>D2: PT (Pass Token)
    D2-->>D2: Send queued messages
    D2-->>LAS: Return token
    Note over LAS: Next scheduled CD time approaches, token passing pauses
```

| Aspect | Scheduled | Unscheduled |
| --- | --- | --- |
| Trigger | Time-based CD from the LAS | Token (PT) from the LAS |
| VCR type | Publisher / subscriber | Client / server, report distribution |
| Typical content | Process variable values and status for control | Parameter reads and writes, alarms, trends, configuration |
| Determinism | Exact time slot | Depends on the remaining free time |
| Priority | Highest | Lower |

#### Alarm and Event Handling

Alarms and events use the unscheduled **report distribution (source-sink)** VCR. A device with an alarm waits for the token and then sends the report. Because the token reaches every device at least once per cycle (when the schedule leaves room), alarm latency is bounded in a well-engineered link but is not as strict as scheduled traffic. [Inference: alarm latency depends on schedule loading and the number of devices, so measure on the actual segment.]

---

### The Schedule and Macrocycle

#### Structure

The schedule has two parts that must be consistent:

1. **Function block execution schedule:** The start times at which each device executes its function blocks (for example AI at 0 ms, PID at 120 ms, AO at 180 ms).
2. **Communication schedule:** The CD times (offsets) at which the LAS compels each publisher to send its data, positioned *after* the producing block completes and *before* the consuming block starts.

The two together are repeated every **macrocycle**.

$$T_{macrocycle} = \text{schedule period (for example 500 ms, 1 s)}$$

Typical macrocycle lengths are in the range of a few hundred milliseconds to a few seconds, chosen to match the process (for example 1 s for temperature and level, shorter for fast flow or pressure control). [Inference: values depend on the application and the loading of the link.]

```mermaid
gantt
    title Macrocycle example (500 ms, times in ms)
    dateFormat  X
    axisFormat %L
    section Device A (AI)
    AI execution       :a1, 0, 40
    section Link
    CD AI -> PID       :c1, 40, 60
    section Device B (PID)
    PID execution      :b1, 60, 120
    section Link
    CD PID -> AO       :c2, 120, 140
    section Device C (AO)
    AO execution       :d1, 140, 180
    section Link
    Unscheduled window :u1, 180, 500
```

#### Macrocycle Time Budget

For a macrocycle, the available unscheduled time is what remains after scheduled traffic.

$$T_{unscheduled} = T_{macrocycle} - \sum_{k=1}^{N} T_{CD,k}$$

where $T_{CD,k}$ is the time on the wire for each scheduled exchange (the CD message, the device turn-around, and the data frame DT with its overhead).

**Example**

A 1 s macrocycle contains 10 scheduled publications. Each exchange comprises:

- CD frame: about 3 bytes of DLL data plus preamble, start delimiter, and end delimiter, so roughly 6 bytes on the wire.
- Turn-around delay: 1 ms (assumed).
- DT frame: 5 bytes of data (value plus status) with DLL header and trailer, so roughly 14 bytes on the wire.

At 31.25 kbit/s, one octet takes $8 \times 32\ \mu s = 256\ \mu s$.

- CD frame time: $6 \times 256\ \mu s = 1.54\ \text{ms}$
- DT frame time: $14 \times 256\ \mu s = 3.58\ \text{ms}$
- Per exchange: $1.54 + 1.0 + 3.58 \approx 6.1\ \text{ms}$
- Ten exchanges: $\approx 61\ \text{ms}$

$$T_{unscheduled} \approx 1000 - 61 = 939\ \text{ms}$$

**Output**

About 94 % of the macrocycle remains for unscheduled traffic, time distribution, and live-list maintenance, so this link has ample capacity. If the same segment ran 100 publications in a 250 ms macrocycle, the scheduled load alone would be about 610 ms, which exceeds the macrocycle and is not schedulable. [Inference: byte counts are estimates. Real frame lengths include additional DLL fields, and the engineering tool computes the schedule for the actual devices.]

A common design guideline is to keep scheduled traffic well below the macrocycle, leaving substantial time for unscheduled communication, because alarms, diagnostics, and engineering access all depend on it. Vendors often recommend a maximum scheduled loading in the range of 50 – 70 %. [Unverified: the exact recommended figure differs between vendors.]

#### Schedule Generation and Download

- The schedule is produced by the **engineering tool** (configurator) from the control strategy: which function blocks run in which device, and which block outputs feed which inputs.
- The tool calculates execution times and CD offsets, accounting for block execution durations (from the DD or device data) and communication times.
- The schedule is downloaded to the LAS (and typically to the other Link Masters, so they can take over).
- Changing the control strategy, adding a device, or changing a block's execution rate requires **regenerating and downloading the schedule**. Download behavior (online or offline, with or without process interruption) depends on the system vendor.

Key design relationships:

| Design choice | Effect |
| --- | --- |
| Shorter macrocycle | Faster loop updates, but a higher scheduled loading |
| More publications | More scheduled load per macrocycle |
| Multiple function blocks per device | Fewer publications, because blocks in the same device exchange data internally with no bus traffic |
| Field-based control (PID in the transmitter or positioner) | Removes the controller from the loop, and reduces scheduled traffic to the host |

Because blocks in the **same device** communicate internally, placing a PID block in the valve positioner or in the same device as the AI block eliminates bus exchanges for that connection. This is a central advantage of FF control in the field, but it must be balanced against device execution capacity and maintainability.

---

### Live List Maintenance

The LAS maintains the **live list**, which records every device that responds on the link.

| Mechanism | Description |
| --- | --- |
| **Probe Node (PN)** | The LAS sends a PN to an address inside the unpolled range, one address per probing round |
| **Probe Response (PR)** | A device at that address answers, and the LAS adds it to the live list |
| **Removal** | If a device in the live list fails to return or use the token correctly (does not respond to PT or CD) after a configured number of attempts, the LAS removes it from the live list |
| **Live list changes broadcast** | The LAS signals live list changes so that other devices (notably Link Masters) can update their copies |
| **Node activation** | A new device is added to the live list and then to token passing, and its VCRs become operational once configured |

The LAS spreads probing across successive cycles, so that scanning the full unpolled address space does not interfere with scheduled communication. A newly connected device therefore may take multiple seconds up to a minute to appear in the live list, depending on the gap size and probing rate. [Inference: discovery time depends on the number of probed addresses and the LAS implementation.]

**Example: discovery time**

The unpolled gap contains 224 addresses. The LAS probes one address in each of a series of probe opportunities, and one probe occurs once per macrocycle (an assumed implementation).

$$T_{discovery,max} = 224 \times T_{macrocycle} = 224 \times 1\ \text{s} = 224\ \text{s}$$

**Output**

In the worst case, a new device could need almost four minutes to be discovered. Placing new devices on default addresses (0xF8 – 0xFB) and configuring `FUN` and `NUN` so those addresses are probed more often shortens this. This is why default and visitor addresses are located outside the main permanent range and are treated deliberately in the DLL configuration. [Inference: the probing rate is implementation-specific.]

---

### Time Distribution

All devices on a link need a common time base so that scheduled function block execution and time-stamped alarms and events align.

- The LAS periodically sends a **TD (Time Distribution)** message that carries the current **data link time**.
- Each device synchronizes its local clock to this value, and keeps its own timer between updates.
- Function block execution start times are expressed as offsets from the macrocycle start in link time, so a consistent link time is what makes cross-device coordination work.
- An **application clock** (with calendar time) is distributed separately through a **Link Master or a system time publisher** designated in the system, and is used for event time stamping. [Inference: the exact split between data link time and application clock depends on the specification version and device implementation.]

Accuracy and drift:

$$\Delta t_{drift} = \delta \cdot T_{TD}$$

where $\delta$ is the relative clock tolerance of a device and $T_{TD}$ is the interval between time distribution messages.

**Example**

A device clock has a tolerance of 100 ppm ($\delta = 10^{-4}$), and TD messages arrive every 5 s:

$$\Delta t_{drift} = 10^{-4} \times 5\ \text{s} = 0.5\ \text{ms}$$

**Output**

The worst-case drift between corrections is about 0.5 ms, which is small relative to typical function block execution times and macrocycles of hundreds of milliseconds. [Inference: TD interval and clock tolerance are device and system dependent.]

---

### LAS Redundancy and Link Master Failover

#### Why Redundancy Matters

If the active LAS fails, scheduled communication stops, the function blocks lose their inputs, and devices apply their fail-safe actions. A **backup LAS** limits this outage.

#### Failover Mechanism

Link Masters other than the active LAS are in a **monitoring state**. They listen for the LAS's activity (CD, PT, TD, and other messages).

1. A backup LM monitors the link for LAS messages. If it detects **no LAS activity for a defined time** (a timeout related to the slot time and a priority-based delay), it concludes that the LAS has failed.
2. The backup LMs compete for the role in order of **node address priority**: the LM with the lowest address (highest priority) waits the shortest time before claiming the LAS role.
3. The winning LM begins to issue LAS messages. Other LMs detect the new LAS and return to monitoring.
4. The new LAS starts executing the schedule it holds. If it has the **current schedule**, scheduled communication resumes. If not, only basic communication works until a schedule is available.

```mermaid
stateDiagram-v2
    [*] --> Monitoring: LM powered, LAS present
    Monitoring --> Claiming: No LAS activity detected (timeout by address priority)
    Claiming --> ActiveLAS: Claim succeeds, starts schedule
    Claiming --> Monitoring: Higher-priority LM claims LAS
    ActiveLAS --> Monitoring: Higher-priority LM takes over (handback)
    ActiveLAS --> [*]: LAS fails or powered down
```

The timeout before an LM claims the LAS is derived from the DLL parameters (the slot time and the node address relative to the priority order), so that lower-address LMs act first and conflicts are rare. [Inference: the exact timing formula is defined in the data link specification and implementations differ in details.]

#### Handover Behavior

| Event | Behavior |
| --- | --- |
| LAS failure | Highest-priority backup LM becomes LAS after its timeout |
| Failed LAS returns | Depending on the system and configuration, the returning LM may reclaim the LAS role if it has higher priority, or remain as a backup. Some systems prevent automatic handback to avoid a second disturbance |
| Controlled changeover | A host can instruct a new LAS to take over deliberately, for maintenance |
| Multiple LAS (conflict) | Two devices briefly claim the LAS role, and the DLL rules resolve it (for example by priority or by a recognition of another LAS's activity). Persistent multiple LAS indicates misconfiguration |

#### Schedule Availability in the Backup

A backup LM can only continue the control loops if it has the **current schedule**.

- Many systems download the schedule to the primary LAS and to **all configured backup LMs**.
- If the backup holds an outdated or missing schedule, the new LAS may run an old schedule (inconsistent with the current control strategy) or only perform basic functions.
- After any schedule change, verify that the backup LMs received the update.

**Key Points**

- Configure at least one backup LM for any segment where a LAS loss would be unacceptable.
- Choose backup LMs with robust power and communications (not a device that is frequently removed for calibration).
- Assign lower addresses to preferred LAS candidates, in order of preference.
- Keep the schedule in sync across all LMs, and verify after each change.
- Test the failover during commissioning by a controlled disconnection of the active LAS, and observe the loop behavior (this is only done in a safe test condition).

#### Host Interface as LAS versus Field Device as LAS

| Option | Advantages | Disadvantages |
| --- | --- | --- |
| Host interface or linking device as primary LAS | Controlled central configuration, powerful hardware, easy monitoring | If the interface fails, control relies on a field device LAS |
| Field device as backup LAS | Link continues autonomously, supports field-based control during host loss | Field devices may have lower processing capacity, and may be disconnected for maintenance |
| Redundant host interfaces both as LMs | High availability on the host side | More hardware, and requires system support for synchronization |

[Inference: the best choice depends on the control architecture and the system vendor.]

---

### Bridges and Multi-Segment Links

- Several H1 segments can be joined by **repeaters** to form one **link** under a single LAS. All devices share the same schedule and timing, and the repeater count and total length are limited by the physical layer rules.
- A **bridge** connects separate links at the data link layer. Each link has its own LAS, and the bridge forwards messages between them. A bridge allows more devices than a single link permits, and isolates scheduling and fault domains.
- Linking to a higher-level network (for example HSE, High Speed Ethernet) uses a **linking device**, which acts as an H1 interface (often the LAS) and gateway to the Ethernet side.

```mermaid
flowchart LR
    HOST["Host / controller (HSE)"] --- LD["Linking device (H1 interface, primary LAS)"]
    LD --- SEG1["H1 segment 1"]
    SEG1 --- D1["Field device (basic)"]
    SEG1 --- D2["Field device (backup LM)"]
    SEG1 --- RPT["Repeater"]
    RPT --- SEG2["H1 segment 2 (same link)"]
    SEG2 --- D3["Field device (basic)"]
    SEG2 --- D4["Field device (basic)"]
```

---

### Engineering Workflow

```mermaid
flowchart TD
    A["1. Plan segments: devices, addresses, LAS and LM candidates"] --> B["2. Configure DLL parameters: FUN, NUN, slot time, MID, MRD"]
    B --> C["3. Commission devices: assign tags and permanent addresses"]
    C --> D["4. Build control strategy: function blocks and links"]
    D --> E["5. Generate schedule and macrocycle"]
    E --> F["6. Download schedule to LAS and backup LMs"]
    F --> G["7. Verify live list, LAS status, and loop execution"]
    G --> H["8. Test LAS failover and fail-safe behavior"]
    H --> I["9. Baseline and documentation"]
```

#### Step Details

1. **Planning:** Decide the device count per segment (limited by power, Ex rules, and the schedule loading), choose which devices are LAS candidates, and plan the address allocation (low addresses for LMs, high for basic devices).
2. **DLL parameters:** Set `FUN`, `NUN`, slot time, `MID` (minimum inter-PDU delay), and `MRD` (maximum reply delay) according to the slowest device on the link and the repeater delays. The engineering tool or host interface commonly computes the defaults. The slot time must exceed the worst-case device response delay plus propagation, or devices appear as faulty.
3. **Commissioning:** A new device starts at a default address (0xF8 – 0xFB). Use the commissioning tool to assign a **physical device tag** and a **permanent node address**, then check that the device moves into the live list at its new address.
4. **Control strategy:** Define blocks (AI, PID, AO, and others) and the links between them. Decide where each block executes (in the device or in the host).
5. **Schedule:** The tool calculates the macrocycle and CD times. Check for warnings such as insufficient time for unscheduled traffic or block execution overlaps.
6. **Download:** Send the schedule to the LAS and the backup LMs. Confirm successful download on each.
7. **Verification:** Confirm the live list shows all devices, one LAS is active, blocks are executing in the configured mode, and subscribers receive fresh data with good status.
8. **Failover test:** In a safe condition, disable the active LAS and observe that a backup takes over and loops continue (or fail safely), then restore it.
9. **Baseline:** Record the live list, LAS identity, macrocycle, schedule loading, and diagnostic counters.

#### Address and Role Plan Example

| Address | Device | Role |
| --- | --- | --- |
| 0x10 | Host H1 interface | Primary LAS (LM) |
| 0x11 | Valve positioner FV-101 | Backup LM |
| 0x12 | Flow transmitter FT-101 | Basic device |
| 0x13 | Pressure transmitter PT-101 | Basic device |
| 0x14 | Temperature transmitter TT-101 | Basic device |
| 0xF8 – 0xFB | New or unconfigured devices | Default addresses |

[Inference: the exact address allocation depends on the system vendor's conventions.]

---

### Diagnostics and Monitoring

Useful link-level diagnostics (usually available through the host interface or an H1 analyzer):

| Diagnostic | Meaning | Interpretation |
| --- | --- | --- |
| Live list | Devices currently active | Unexpected missing or extra entries indicate faults or address conflicts |
| Active LAS identity | Which device is the LAS | Unexpected change signals a failover event |
| LAS changeover count or log | Number and time of LAS transitions | Frequent changes indicate an unstable LAS or marginal physical layer |
| Schedule loading (%) | Share of the macrocycle used by scheduled traffic | High values leave little room for unscheduled traffic |
| Unscheduled time available | Remaining time for tokens and alarms | Low values delay alarms and engineering access |
| Retries, lost PDUs, FCS errors | Frame-level problems | Physical layer or timing problems |
| CD timeout or missed publication | A publisher did not answer a CD | Subscribers see stale data, and the status shows a bad or uncertain quality |
| Device removal and addition events | Live list changes | Intermittent connection or power issues |
| Time distribution status | Synchronization state | Time-stamp and scheduling inconsistencies |
| Block execution status | Whether function blocks run in the scheduled time | Missed executions indicate overload or schedule faults |

**Subscriber status handling:** When a scheduled publication is missed, the subscribing block's input status degrades (for example to bad, or uncertain with a "last usable value"), and the subscribing block applies its configured fail-safe or status-handling options. Plant philosophy should define how PID and AO blocks react to a bad input.

---

### Common Faults and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| No communication on the segment | No LAS active (no LM present or powered), physical layer fault | Check power, terminators, and LM presence, and verify the host interface |
| Device not in the live list | Wrong or duplicate address, address inside the unpolled gap and not yet probed, physical fault | Check the address, wait for the probe cycle or adjust `FUN` and `NUN`, and measure the signal |
| Device appears and disappears | Marginal signal level, intermittent connection, power dip | Inspect wiring and junction boxes, and check the signal and voltage |
| Repeated LAS changeovers | Unstable LAS (power or signal problems), or competing LMs | Identify the failing LAS, check the physical layer, and review the LM priorities |
| Two LAS detected | Misconfiguration or a split segment (for example a broken trunk with LMs on each side) | Restore the trunk, review the LM configuration |
| Loops stop after the LAS fails | Backup LM has no schedule, or no backup configured | Download the schedule to the backup, and configure backup LMs |
| Schedule download rejected or fails | Overloaded macrocycle, device not in the live list, communication problem | Reduce publications or lengthen the macrocycle, verify device status |
| Alarms delayed or lost | High scheduled loading leaves little unscheduled time | Reduce scheduled loading, extend the macrocycle, or split the link |
| Stale subscriber data with bad status | Missed CD, publisher offline, block not executing | Check publisher diagnostics, block mode, and the schedule |
| New device takes a long time to appear | Large unpolled gap with slow probing | Use default addresses, tune `FUN` and `NUN` |
| Intermittent timeouts on long segments | Slot time too short for repeater and cable delay | Increase slot time and related DLL parameters |
| Commissioning tool cannot find devices | Tool on a different link, or LAS not forwarding | Confirm the tool's connection point and the LAS state |
| Control action differs after changeover | Backup LAS runs an outdated schedule | Resynchronize schedules, and verify after every change |

Always check the **physical layer first** (supply, terminators, signal level, noise), because many apparent data link faults originate there, and then examine the live list, LAS identity, and schedule.

---

### Comparison with Other Medium-Access Methods

| Aspect | FF H1 (LAS) | PROFIBUS DP / PA | Modbus RTU | CAN |
| --- | --- | --- | --- | --- |
| Access control | Central scheduler with token for acyclic traffic | Token passing between masters, master polls slaves | Single master polls slaves | Priority-based arbitration (CSMA/CR) |
| Determinism | Strict for scheduled traffic | Cycle depends on polling | Depends on polling | Priority dependent |
| Peer data exchange | Publisher/subscriber, device to device | Via the master | Via the master | Producer broadcast |
| Control in field devices | Yes, with scheduled block execution | Not in the standard model | No | Application-defined |
| Redundant scheduler | Backup LM takes over as LAS | Redundant masters (vendor-specific) | Application-specific | Not applicable |
| Time distribution | Built-in link time and application clock | Optional (DPV2) | None | Application-specific |

**Key Points**

- FF H1 deliberately combines a central scheduler with device-to-device publication, so control loops can run entirely between field devices.
- The LAS is a function that moves between devices. It is not a fixed physical box.
- Predictable behavior depends on correct schedule generation, adequate unscheduled time, and consistent schedules in all Link Masters.

---

### Best-Practice Checklist

**Key Points**

- Always configure at least one backup Link Master where loss of the LAS would interrupt critical loops.
- Give LAS-capable devices the lowest addresses, ordered by preference, and give basic devices higher addresses.
- Set `FUN` and `NUN` to skip unused addresses, and keep default and visitor addresses reachable by probing.
- Set slot time, `MID`, and `MRD` for the slowest device, the cable length, and the repeaters.
- Keep scheduled loading well below the macrocycle so alarms, diagnostics, and engineering access have time. Treat vendor guidance of roughly 50 – 70 % as a starting point and check it against the system documentation.
- Place tightly coupled function blocks (for example AI and PID, or PID and AO) in the same device where practical, to remove bus traffic and delay.
- Regenerate the schedule after every strategy change, and confirm that the LAS and every backup LM received it.
- Test LAS failover during commissioning in a safe condition, and record the result.
- Monitor the live list, LAS identity, changeover log, and retry counters continuously where the system supports it.
- Verify the physical layer (power, termination, signal quality) before investigating data link problems.
- Define the plant philosophy for subscriber status handling (bad and uncertain inputs), so loops fail in a controlled way.
- Archive the schedule, DLL parameters, address plan, and device tag list as part of the as-built documentation.

**Conclusion**

The Link Active Scheduler gives FOUNDATION Fieldbus H1 its deterministic character. It issues scheduled data compels at exact offsets in the macrocycle, hands out the token for acyclic traffic in the remaining time, maintains the live list, and distributes time. Link Master devices hold the schedule and the ability to take over, which turns the LAS into a redundant function that can move between devices. Reliable operation depends on sound address planning, correct data link parameters, a schedule with adequate unscheduled time, schedule synchronization across all Link Masters, and tested failover behavior.

**Related Topics**

- FOUNDATION Fieldbus H1 physical layer
- FOUNDATION Fieldbus data link layer PDUs and state machines
- FOUNDATION Fieldbus application layer: FMS, FAS, and VCR types
- Function blocks: AI, AO, PID, and block modes and status handling
- Resource and transducer blocks, device descriptions (DD), and FDI packages
- FOUNDATION Fieldbus HSE and linking devices
- Fieldbus power supplies, FISCO, and segment design
- Function block scheduling and macrocycle optimization
- Fieldbus analyzers and segment diagnostics for FF
- Migration from FOUNDATION Fieldbus to Ethernet-APL and related technologies