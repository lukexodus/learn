## HMI Performance and Communication Optimization

<syllabot_broad_topic/>

### Overview

**HMI performance** is the responsiveness and reliability of the operator interface as the operator experiences it: how quickly screens open, how quickly live values refresh, how quickly commands take effect, how quickly alarms appear, and how well the system behaves under load and during faults. **Communication optimization** is the set of design and configuration choices that move data between field devices, controllers, HMI servers, historians, and clients efficiently, so that performance targets are met without overloading controllers, networks, or workstations.

Performance is determined by a chain of stages. The slowest or most overloaded stage limits the whole chain.

Several related terms are used throughout this reference:

- **Update rate / scan class**: the period at which the HMI or server requests or receives values for a group of tags.
- **Polling**: the client repeatedly requests values from a device on a fixed period.
- **Subscription / report by exception (RBE)**: the server or device sends a value only when it changes by more than a deadband.
- **Tag/item**: a single addressable data point (for example, a controller tag or register).
- **Block read**: reading a contiguous group of registers or a structure in one request.
- **Latency**: the delay between an event or request and the visible result.
- **Throughput**: the amount of data moved per unit time.
- **Jitter**: variation in latency from one update to the next.
- **Screen call-up time**: the time from the navigation request to a fully rendered, live-updating screen.
- **Quality**: an attribute attached to a value indicating whether it is good, uncertain, or bad (commonly following OPC conventions).

**Key Points**

- Optimize for **operator-relevant** performance. A faster update rate is only valuable if the process dynamics and the operator task need it.
- The controller's primary job is control. Communication load must never starve the control task, so HMI traffic should be sized and, where the platform allows, prioritized below control-critical communication.
- Targets should be **measured**, not assumed. Establish a baseline, change one thing at a time, and re-measure.
- Optimization must not weaken integrity. Reducing traffic by hiding stale data, dropping quality flags, or skipping authoritative validation trades speed for hazard.
- Performance behavior depends on the product, driver, controller model, firmware, and network design. Treat quoted numbers as examples, and verify against the documentation and measurements of the platform in use.

### Performance Objectives and Metrics

Define measurable targets before tuning. The values below are illustrative starting points, and real targets come from the process, the operator task, and site standards.

| Metric | Description | Illustrative Target |
| --- | --- | --- |
| Screen call-up time | Navigation request to fully populated, live screen | Typically within a few seconds for standard displays |
| Value refresh latency | Field change to visible change on screen | Within the update period plus network and processing delay |
| Command response | Operator action to controller acknowledgment and visible status | Perceived as immediate for routine actions, with explicit feedback for slower ones |
| Alarm display latency | Alarm activation in the controller to display and annunciation | Within a few seconds for most systems |
| Trend load time | Request to rendered historical trend | Within a few seconds for default spans |
| Controller communication load | Share of controller resources used for communication | Kept well below the platform's documented limits |
| Network utilization | Link utilization at peak | Leaves comfortable headroom on every link |
| Client CPU and memory | Resource use on the operator station | Stable over days, with no growth (leaks) |
| Availability | Fraction of time the HMI is usable | Defined by site requirement |

### Communication Architecture and Bottlenecks

```mermaid
flowchart LR
    A["Field Devices and I/O"] --> B["Controller: Scan, tag database, comms task"]
    B --> C["Industrial Network: Ethernet switches, VLANs"]
    C --> D["Driver / Data Server: OPC UA, vendor protocol"]
    D --> E["HMI Server: Tag engine, alarms, history, scripts"]
    E --> F["Client Network"]
    F --> G["HMI Clients: Rendering, animations, scripts"]
    E --> H["Historian / Database"]
```

| Stage | Typical Bottleneck | Symptoms |
| --- | --- | --- |
| Controller | Limited communication bandwidth or connections, large tag counts | Slow or timed-out reads, increased scan time |
| Industrial network | Congestion, broadcast storms, duplex or cabling faults | Packet loss, retries, jitter |
| Driver/data server | Too many items, inefficient request grouping, serial protocol limits | Update times far longer than configured |
| HMI server | CPU load from scripts, alarm processing, logging | Slow updates for all clients |
| Client network | Bandwidth limits (especially wireless or remote links) | Slow screens on remote clients |
| Client workstation | Complex graphics, heavy animations, limited memory | Slow screen redraw, high CPU |
| Historian/database | Write throughput, slow queries | Delayed trends, logging gaps |

A bottleneck analysis should identify the **first stage that saturates** as load grows. Improving other stages gives little benefit until that stage is addressed.

### Data Load Estimation

Estimating load before deployment avoids discovering limits during commissioning.

**Steady-state update load.** An upper-bound estimate of the update rate demanded from a data source is:

$$R = \sum_{g=1}^{G} \frac{N_g}{T_g}$$

where $N_g$ is the number of tags in scan group $g$ and $T_g$ is that group's update period in seconds. For example, 500 tags at 1 s, 1500 tags at 5 s, and 4000 tags at 30 s give:

$$R = \frac{500}{1} + \frac{1500}{5} + \frac{4000}{30} = 500 + 300 + 133.3 \approx 933 \text{ tag reads per second}$$

This is an upper bound for polling. Subscriptions with deadbands usually transfer less, since unchanged values are not sent [Inference: depends on the protocol, driver, and process variability].

**Request count with block reads.** If a device supports reading up to $B$ contiguous items per request, the number of requests per cycle for $N$ contiguous items is:

$$Q = \left\lceil \frac{N}{B} \right\rceil$$

For example, 300 contiguous registers with a block limit of 100 require $\lceil 300/100 \rceil = 3$ requests per cycle, versus 300 requests if each register is read individually. Real request grouping depends on how tags are laid out in controller memory and on driver behavior.

**Cycle time check.** If each request takes an average time $t_{req}$ including network and device processing, a polling cycle for $Q$ requests takes about:

$$T_{cycle} \approx Q \times t_{req}$$

For example, 3 requests at 15 ms each need about 45 ms. If $T_{cycle}$ exceeds the configured update period, the system cannot keep up, and the observed update period lengthens.

**Bandwidth estimate.** The average network demand from a stream of updates is:

$$B_{net} \approx \frac{N_{upd} \times S_{upd}}{T}$$

where $N_{upd}$ is the number of updates in time $T$ and $S_{upd}$ is the average bytes per update including protocol overhead. For example, 933 updates per second at 40 bytes each gives about $933 \times 40 = 37{,}320$ bytes per second, roughly 0.3 Mbit/s. Real overhead varies by protocol and framing.

### Tag and Scan Class Design

The most effective optimization is requesting **less data, less often**, and only what is needed.

| Technique | Description | Benefit |
| --- | --- | --- |
| Scan classes by purpose | Group tags into classes such as fast (control feedback), normal (operator values), and slow (status, configuration) | Fast rates only where justified |
| Subscribe only to visible data | Request tags that are on the current screen, and release them on navigation | Load scales with what operators actually view |
| Use report by exception | Send changes beyond a deadband, instead of polling everything | Lower traffic for slowly changing values |
| Set deadbands to instrument resolution | Ignore changes smaller than meaningful | Reduces noise-driven traffic |
| Avoid duplicate subscriptions | Many objects referencing the same tag should share one request | Lower request count |
| Remove unused tags and unreferenced items | Prune configuration regularly | Smaller tag tables, faster startup |
| Use structures and arrays | Move related data as one block | Fewer requests |
| Keep configuration values on demand | Read rarely changing parameters only when a screen needs them | Avoids constant polling |

#### Matching Update Rate to Process Dynamics

An update rate that is faster than the process or the operator can use wastes capacity. A simple screening rule is that the display update period should not be longer than a fraction of the shortest response time that matters to the operator:

$$T_{upd} \leq \frac{\tau_{min}}{k}$$

where $\tau_{min}$ is the fastest process time constant (or fastest relevant event duration) and $k$ is a safety factor, often a small number such as 3 to 5. For example, a tank level with a time constant of several minutes needs only a slow update, while a fast flow loop with a time constant of 2 s and $k = 4$ suggests an update period near 0.5 s. This is a starting estimate and not a standard requirement [Inference: the factor is a rule of thumb].

| Signal Type | Typical Approach |
| --- | --- |
| Fast control loop feedback | Faster class, only for tuning and critical operator views |
| Normal process values (temperature, level, pressure) | Moderate rate (for example, around 1 to 2 s) |
| Slow variables (tank levels, ambient conditions) | Slow rate (for example, 5 to 30 s) |
| Discrete status and mode | Subscription or change-based updates |
| Configuration and limits | Read on demand |
| Counters and totals | Slow rate or on demand |

Rates in the table are examples, and the right values depend on the process and operator task.

### Controller-Side Optimization

The controller is the scarcest shared resource, and HMI traffic competes with control and I/O communication.

| Practice | Rationale |
| --- | --- |
| Organize HMI-facing data into contiguous structures | Enables block reads and reduces request count |
| Use one structured tag per device with Cmd, Sts, Cfg, Val groups | Matches HMI binding and reduces scattered reads |
| Keep HMI-facing data separate from internal working data | Reduces unnecessary exposure and read targets |
| Avoid exposing large arrays that the HMI never uses | Smaller tag database and fewer requests |
| Mind the controller's maximum connection and request limits | Excess clients cause refused or delayed requests |
| Use produced/consumed or event-based exchange where the platform supports it | Reduces repeated polling for control-to-control data |
| Avoid forcing the HMI to poll bits that change rarely | Use event or change-based mechanisms where available |
| Keep scan time and communication time slice settings within vendor guidance | Prevents HMI traffic from affecting control |

**Example: HMI-Facing Block (IEC 61131-3 Structured Text)**

A packed structure that groups all HMI status data lets the driver read one block per device or area.

```iecst
TYPE UDT_HmiBlock :
STRUCT
    // Status words packed together for efficient block reads
    StatusWord   : WORD;     // bit-packed discrete status
    Mode         : INT;
    AlarmWord1   : WORD;     // bit-packed alarm bits
    AlarmWord2   : WORD;
    PV           : REAL;
    SP           : REAL;
    OutPct       : REAL;
    HeartBeat    : UINT;     // increments to show the controller is alive
END_STRUCT
END_TYPE

VAR_GLOBAL
    HmiBlock : ARRAY[1..50] OF UDT_HmiBlock;   // 50 devices, contiguous in memory
END_VAR
```

**Output**

A driver that supports block reads can fetch several devices per request when the array occupies contiguous memory, instead of issuing one request per tag. Actual memory layout and maximum block size depend on the controller and protocol, so confirm both before relying on this pattern.

The **heartbeat** member lets the HMI detect that the controller is alive, and therefore distinguish a stable value from a frozen communication path, which supports the data-quality guidance later in this reference.

**Bit-packing trade-off.** Packing many alarm or status bits into words reduces read counts, but the HMI must unpack them, and the layout becomes an interface contract. Document the bit assignments and keep the HMI and controller versions aligned.

### Protocol and Driver Considerations

| Protocol/Interface | Characteristics | Optimization Notes |
| --- | --- | --- |
| Native vendor Ethernet protocols | Often efficient, with tag-based or block access | Use structured tags and the vendor's recommended connection settings |
| Modbus TCP/RTU | Register-based, limited block size, simple | Group addresses contiguously, and respect maximum registers per request. Serial links limit throughput considerably |
| OPC UA | Secure, subscription-based, rich data model | Use subscriptions with appropriate publishing and sampling intervals, deadbands, and monitored item limits |
| OPC Classic (DA) | Legacy COM/DCOM-based | Harder to secure and configure, and many sites migrate to OPC UA |
| MQTT | Publish/subscribe, lightweight | Suited to report-by-exception data flows to supervisory or cloud systems, with security enabled |
| Serial (RS-232/485) | Low bandwidth, sequential polling | Minimize tags per device, lengthen scan periods, and check baud rate and timeouts |
| Gateways and protocol converters | Translate between protocols | Add latency and a potential bottleneck, so size them deliberately |

**OPC UA tuning concepts.** In an OPC UA subscription, three timing parameters interact: the **sampling interval** (how often the server samples the source), the **publishing interval** (how often the server sends notifications to the client), and the **queue size** (how many value changes are buffered between publishes). A deadband filter can further reduce notifications. Setting the sampling interval faster than the underlying source actually changes only increases server load. Exact parameter names and defaults vary by product.

```mermaid
sequenceDiagram
    participant C as OPC UA Client
    participant S as OPC UA Server
    participant D as Device
    C->>S: Create subscription (publishing interval)
    C->>S: Add monitored items (sampling interval, deadband, queue size)
    loop Each sampling interval
        S->>D: Read or receive value
        D-->>S: Value and quality
        S->>S: Apply deadband and queue changes
    end
    S-->>C: Publish notifications (changed values only)
    C-->>S: Acknowledge and continue
```

### Network Optimization

| Area | Practice |
| --- | --- |
| Segmentation | Use VLANs and zones to separate control traffic from supervisory, enterprise, and remote-access traffic |
| Managed switches | Use industrial managed switches, and monitor ports for errors and utilization |
| Speed and duplex | Verify negotiation and cabling, because mismatches cause collisions and retries |
| Broadcast and multicast control | Limit broadcast domains, and use IGMP snooping or equivalent where multicast is used |
| Quality of Service | Prioritize time-critical traffic where the network design and devices support it |
| Redundancy | Use ring or redundant topologies (for example, protocols such as RSTP, PRP, or HSR where appropriate), and verify failover time against requirements |
| Wireless | Treat Wi-Fi and cellular as variable-latency links, and avoid putting control-critical paths on them without analysis |
| Time synchronization | Use NTP or PTP so that timestamps align across systems |
| Cabling and connectors | Test and document, because physical faults appear as intermittent performance problems |
| Capacity headroom | Plan peak utilization with margin, instead of running links near saturation |

Link utilization is:

$$U = \frac{B_{net}}{C_{link}} \times 100\%$$

where $C_{link}$ is the usable link capacity. As a design practice, leave substantial headroom for bursts, retransmissions, and growth. Many designs target moderate sustained utilization, but the appropriate figure depends on traffic type and the network design.

### HMI Server and Client Optimization

#### Graphics and Screen Design

| Practice | Benefit |
| --- | --- |
| Limit objects per screen | Shorter render and update time |
| Prefer vector/native objects over large bitmaps | Lower memory and faster redraw |
| Optimize images (size, format, resolution) | Reduces load time and memory |
| Avoid excessive animation and blinking objects | Less CPU, and less visual distraction |
| Avoid layering many transparent or overlapping objects | Lower rendering cost |
| Use reusable symbols and faceplate types | Consistent behavior and shared resources |
| Load popups and faceplates on demand | Avoids constant background subscriptions |
| Use a single shared popup window re-bound to the selected device | Lower memory and subscription load |
| Cache frequently used displays where the platform supports it | Faster call-up, with test of memory impact |
| Design for the target hardware | Embedded panels have limited CPU, RAM, and graphics performance |

For reusable detail displays that bind to one structured tag per device, see the topic *Faceplates and Reusable Objects*, which describes how parameterized types reduce screen count and subscriptions.

#### Scripting

| Practice | Rationale |
| --- | --- |
| Prefer declarative bindings and expressions over scripts | Lower overhead and easier maintenance |
| Avoid scripts that run on short timers for every object | Per-object timers multiply load |
| Run heavy logic on the server or controller, not on every client | Prevents duplicated computation |
| Avoid blocking operations (database queries, file access) on the UI thread | Prevents frozen screens |
| Set sensible execution intervals for server-side scripts | Avoids saturating the server |
| Handle exceptions and timeouts | A hung query must not block the display |
| Release resources (connections, file handles) | Prevents leaks that degrade over days |

**Example: Avoiding a Heavy Timer Script (Ignition-Style Python)**

An illustrative example showing a script that does work only when data changes, instead of running every second on every object. Function names and behavior vary by platform and version.

```python
# Less efficient pattern: poll and recompute every second in every instance
# (avoid)
# def runScript():
#     value = system.tag.readBlocking(["[default]Plant/Area1/P101/Val/PV"])[0].value
#     self.getSibling("Label").props.text = "%.1f" % value

# Preferred: bind the label to the tag and format with an expression binding,
# so the platform updates the property only when the tag changes.
# Binding (expression):  numberFormat({[default]Plant/Area1/P101/Val/PV}, "0.0")
```

#### Memory and Resource Stability

| Concern | Mitigation |
| --- | --- |
| Memory growth over days | Monitor process memory, and test long-duration runs (soak tests) |
| Unreleased subscriptions | Unsubscribe when a screen or popup closes, and verify on the server |
| Large in-memory trend buffers | Limit buffer length, and backfill from history when needed |
| Log file growth | Rotate and cap logs |
| Disk and database growth | Apply retention policies and monitor free space |
| Scheduled restarts | Use only as a documented mitigation, not as a substitute for fixing leaks |

### Alarm and Event Performance

Alarm handling must remain responsive during an upset, which is exactly when load peaks.

| Concern | Optimization |
| --- | --- |
| Alarm floods | Reduce nuisance alarms through rationalization, deadbands, and on-delays so the system is not burdened with events that carry no value |
| Alarm detection location | Controller-based alarm detection with source timestamps reduces HMI polling dependence and improves timestamp accuracy |
| Alarm journal writes | Size the database for peak event rates, and test during simulated floods |
| Summary refresh | Update summary lists incrementally rather than rebuilding the whole list |
| Annunciation | Make sure audio and banner updates are not blocked by other processing |
| Multiple clients | Confirm acknowledgment propagation time across stations |

For alarm lifecycle, priorities, filtering, and flood metrics, see the topic *Alarm Displays on HMI*. Excess alarm volume is both an operator-effectiveness problem and a performance problem, because floods consume server, database, and network capacity at the moment they are most needed.

### Trending and Historian Optimization

| Concern | Optimization |
| --- | --- |
| Logging every tag at high rates | Use on-change logging with deadbands, compression, and a maximum time between stored values |
| Large historical queries | Downsample on the server, request a number of points matched to the chart width, and limit default time spans |
| Peak preservation | Use min/max aggregation when spikes matter, since averaging hides excursions |
| Live trend buffers | Limit pens and buffer length, and update only visible charts |
| Database indexing | Index by tag and timestamp, and monitor query times |
| Write throughput | Batch writes, and verify the database keeps up at peak logging load |
| Store-and-forward | Buffer at the collector during outages and forward afterward, to avoid data loss without loading the network at the wrong moment |

A rough bucket size for chart queries is:

$$\Delta t_{bucket} = \frac{T_{window}}{W_{px}}$$

where $T_{window}$ is the displayed time span and $W_{px}$ is the chart width in pixels. For example, a 24 h window on a 1200 px chart gives $86400 / 1200 = 72$ s per pixel column, so returning raw one-second data (86,400 points) wastes bandwidth. For historian storage, compression and logging design, see the topic *Trends and Historical Charts*.

### Remote, Mobile, and Web Client Performance

| Concern | Optimization |
| --- | --- |
| Variable bandwidth and latency | Reduce update rates, limit trend point counts, and compress responses |
| Heavy graphics over WAN | Use simplified, lightweight views for remote and mobile clients |
| Many concurrent sessions | Size the server, load test, and consider load balancing where supported |
| Connection drops | Detect quickly, show a connection-lost indicator, and resubscribe on reconnect |
| Stale data | Show age or quality, and never present cached values as live |
| Reverse proxy and WebSocket support | Make sure the proxy passes persistent connections and has appropriate timeouts |

For remote and mobile design, security, and connectivity behavior, see the topic *Mobile and Web Based HMIs*.

### Data Quality, Timeouts, and Fail-Safe Behavior

Optimization must preserve **truthful display**. A fast screen that shows old values as if current is worse than a slower, accurate one.

| Condition | Recommended Behavior |
| --- | --- |
| Communication loss to a controller | Mark all affected values as bad quality, with a distinct visual indicator, and raise a communication alarm |
| Slow or timed-out reads | Show the last value with a stale indicator after a defined timeout, not as normal data |
| Value not updating | Use a controller heartbeat or timestamp to detect freezing |
| Partial failure (one device offline) | Isolate the failure so that other devices continue to update |
| Reconnection | Resubscribe and refresh values, and indicate resynchronization |
| Write timeout | Report the failure to the operator, and never assume the write succeeded |

**Example: Heartbeat Supervision in the Controller (IEC 61131-3 Structured Text)**

```iecst
FUNCTION_BLOCK FB_HmiHeartbeat
VAR_INPUT
    iHmiBeat   : UINT;       // counter written by the HMI or gateway at a fixed interval
    iTimeout   : TIME;       // maximum allowed time between changes
END_VAR
VAR_OUTPUT
    qHmiOk     : BOOL;       // TRUE while the HMI heartbeat is changing
END_VAR
VAR
    uLast      : UINT;
    tWatch     : TON;
    xChanged   : BOOL;
END_VAR

xChanged := (iHmiBeat <> uLast);
uLast    := iHmiBeat;

// Timer runs while the heartbeat is NOT changing
tWatch(IN := NOT xChanged, PT := iTimeout);

// Reset the timer when a change is seen (IN false resets TON)
qHmiOk := NOT tWatch.Q;
```

**Output**

If the HMI or gateway stops incrementing its heartbeat for longer than `iTimeout`, `qHmiOk` goes FALSE. The controller logic can then raise an alarm or take the documented fallback action. Note that, as written, the timer resets and restarts each time a change is seen, so a missed update is detected only when the interval between changes exceeds the timeout. The controller must remain safe on its own when the HMI is absent, because the heartbeat is a diagnostic and not a safety function.

### Write and Command Performance

| Concern | Optimization |
| --- | --- |
| Many sequential single-tag writes | Write structured blocks where the driver supports it, instead of hundreds of individual writes |
| Command latency | Use the request-bit handshake and display controller status for confirmation, so the HMI does not guess |
| Write confirmation | Read back or use a status bit, and show success or failure explicitly |
| Retries | Limit automatic retries for commands, because repeating a command may produce an unintended repeated action |
| Recipe downloads | Stage values and issue a single load command, so a partial transfer never reaches the process |

For the request-bit handshake and staged recipe patterns, see the topics *Faceplates and Reusable Objects* and *Recipe Screens and Data Entry*. Retrying a **write of a value** is generally safe, while retrying a **momentary command** (such as a start pulse) needs care, and the design should state which commands are idempotent (safe to repeat) and which are not.

### Redundancy and Availability

| Element | Considerations |
| --- | --- |
| Redundant HMI servers | Failover time, state synchronization, and client reconnection behavior |
| Redundant networks | Failover time should be measured, not assumed |
| Redundant controllers | HMI data connections must follow the active controller (switchover behavior depends on the platform) |
| Redundant historians/collectors | Avoid duplicate or missing data after failover |
| Load balancing | Distribute client sessions across servers where supported |
| Fallback modes | Define what operators see if a server fails (for example, a local panel with a reduced view) |

Redundancy adds load (synchronization traffic) and complexity, so performance testing must include the redundant configuration under failover conditions.

### Optimization Workflow

```mermaid
flowchart TD
    A["Define performance targets"] --> B["Measure baseline: screen call-up, latency, loads"]
    B --> C["Identify the first saturating stage"]
    C --> D["Choose one change: scan classes, block reads, graphics, network"]
    D --> E["Apply change in test environment"]
    E --> F["Re-measure and compare with baseline"]
    F --> G{"Target met and data integrity intact?"}
    G -- No --> C
    G -- Yes --> H["Deploy under change control"]
    H --> I["Monitor in service and review periodically"]
    I --> B
```

### Monitoring and Diagnostics

| What to Monitor | Examples |
| --- | --- |
| Driver statistics | Requests per second, error counts, timeouts, average and maximum response time |
| Controller diagnostics | Scan time, communication load, connection counts, memory use |
| Network | Port utilization, error and discard counters, broadcast rates, link status |
| HMI server | CPU, memory, thread counts, script execution times, queue lengths |
| Client | CPU, memory, screen call-up time, frame rate or redraw time |
| Database/historian | Write rate, query times, disk free space, queue backlog |
| Alarm system | Alarm rate per operator, journal write latency |
| Communication quality | Count of bad-quality tags, communication-failure events |
| Trends over time | Baselines and drift, which expose slow leaks and growth |

Include **synthetic checks** where practical, such as a scheduled test that measures screen call-up time or tag round-trip latency, so degradation is detected before operators complain.

### Worked Example: Reducing Slow Screen Update on a Packaging Line

**Situation:** operators report that values on the line overview screen update every 8 to 10 seconds although the configured update period is 1 second. The server and controller are otherwise healthy.

1. **Baseline:** driver statistics show about 2,400 individual tag requests per cycle and an average cycle time of 8.5 s, consistent with the observed delay. Controller communication load is high.
2. **Bottleneck:** the driver is issuing one request per tag, because the HMI-facing data is scattered across many unrelated controller tags.
3. **Change 1:** restructure HMI-facing data into one `UDT_HmiBlock` array per line area, in contiguous memory, as in the earlier example. Driver requests drop from 2,400 to roughly 40 block reads per cycle (the exact number depends on block size limits).
4. **Change 2:** place rarely changing configuration tags in a slow scan class (30 s), and read them on demand when the configuration screen opens.
5. **Change 3:** change the overview screen so that only visible area tiles subscribe to tags, and the faceplate subscribes only while open.
6. **Re-measure:** cycle time falls from 8.5 s to a value below the 1 s update period, and controller communication load drops. Screen call-up time improves.
7. **Integrity check:** confirm that quality flags and the heartbeat-based communication alarm still work, and that the stale-data indicator appears when a controller is unplugged during test.
8. **Deploy and monitor:** release under change control, and keep the driver statistics as the new baseline.

The estimate for step 3 (about $\lceil 2400 / 60 \rceil = 40$ requests, assuming an average of 60 items per block) is illustrative, and real figures depend on the driver and controller.

### Testing and Validation

| Test Case | Expected Result |
| --- | --- |
| Baseline measurement | Documented screen call-up time, update latency, and loads before any change |
| Steady-state load | Update periods match configuration, and no resource saturates |
| Peak load (upset or alarm flood) | Display remains responsive, with the highest-priority alarms still visible |
| Maximum clients | Server and network remain within limits with all planned clients connected |
| Long-duration soak test | No memory, handle, or disk growth beyond expected limits over days |
| Communication loss | Values marked bad quality, communication alarm raised, other devices unaffected |
| Recovery | Resubscription completes, values refresh, and quality returns to good |
| Slow network simulation | Remote clients remain usable, and stale data is clearly indicated |
| Failover (if redundant) | Failover time within requirement, with clients reconnecting as designed |
| Write and command latency | Commands acknowledged and visible within target, with explicit failure feedback |
| Block read verification | Driver statistics confirm the expected reduction in requests |
| Data integrity check | Optimized configuration does not drop quality flags, timestamps, or deadband-sensitive events |
| Controller impact | Controller scan time and communication load stay within vendor guidance |
| Target hardware | Embedded panels meet call-up time and memory limits |
| Alarm timing | Alarm display latency and acknowledgment propagation meet targets |
| Trend query time | Default and long-span trends load within target, with peaks preserved |

Test on the deployed architecture (controllers, switches, servers, clients, redundancy), since behavior can differ from a single-station development setup.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Setting every tag to the fastest update rate | Saturated drivers and controllers | Use scan classes matched to process dynamics |
| Individual-tag reads across scattered memory | Many requests and slow updates | Structured, contiguous HMI-facing data and block reads |
| Subscribing to hidden or closed screens | Unnecessary load | Subscribe only to visible data and release on navigation |
| Heavy per-object timer scripts | High CPU and slow clients | Declarative bindings and server-side logic |
| Oversized bitmaps and excessive animation | Slow redraw and memory pressure | Lightweight vector graphics and limited effects |
| Ignoring controller communication limits | Control task impact or refused connections | Respect vendor limits and monitor diagnostics |
| Optimizing without a baseline | Cannot prove improvement or find regressions | Measure before and after, one change at a time |
| Hiding stale data to look fast | Operators trust old values | Quality flags, timeouts, and stale indicators |
| Averaging that removes spikes in trends and logs | Missed excursions | Peak-preserving aggregation and on-change logging with maximum interval |
| Unbounded queries and logs | Slow displays and full disks | Default limits, retention policies, and monitoring |
| Treating serial links like Ethernet | Very slow updates | Minimize items, lengthen scan periods, and verify baud and timeout settings |
| Automatic retry of momentary commands | Repeated unintended actions | Define idempotent versus non-idempotent commands |
| Single point of failure in gateways | Total loss of data path | Size, monitor, and provide redundancy where required |
| Wi-Fi for control-critical paths without analysis | Intermittent loss and jitter | Wired links, or documented wireless engineering |
| Memory leaks masked by scheduled restarts | Recurring degradation | Fix the cause, and use restarts only as a documented stopgap |
| No monitoring after go-live | Gradual degradation unnoticed | Dashboards, alerts, and periodic reviews |
| Performance change without change control | Unexpected side effects | Test, approve, document, and keep rollback options |

### Documentation Checklist for Performance and Communication Design

- Performance objectives and measured baselines
- Tag inventory with scan class, deadband, and logging settings
- Communication architecture diagram (controllers, networks, servers, clients)
- Data layout documentation: structures, block layouts, and bit-assignment tables
- Driver and protocol configuration (connection limits, block sizes, timeouts, OPC UA intervals)
- Controller communication load limits and measured values
- Network design: segmentation, QoS, redundancy, and measured utilization
- Screen design standards: object limits, image rules, popup behavior
- Scripting standards and review notes
- Alarm and historian load estimates and test results
- Data quality and fail-safe behavior rules
- Monitoring plan, thresholds, and responsible roles
- Load, soak, failover, and recovery test records
- Change history of performance-related configuration

**Conclusion**

HMI performance is the outcome of the whole data path, from controller memory layout and driver request grouping, through networks and servers, to the graphics and scripts running on each client. The most effective optimizations reduce demand at the source: scan classes matched to process dynamics, subscriptions limited to what is visible, structured and contiguous HMI-facing data that supports block reads, lightweight screens, and declarative bindings in place of scripts. Network design, protocol tuning, historian and alarm sizing, and remote-client design then keep the system responsive under load. Throughout, optimization must preserve integrity: quality flags, stale-data indication, heartbeat supervision, controller-side validation, and cautious handling of command retries keep the display truthful. Measure a baseline, change one factor at a time, validate on the deployed architecture under peak, failure, and long-duration conditions, and monitor in service so that degradation is found early.

**Related Topics**

- OPC UA subscriptions, sampling intervals, and monitored item tuning
- Industrial Ethernet design, VLANs, and QoS
- Network redundancy protocols (RSTP, PRP, HSR)
- Controller communication load and connection management
- Driver configuration and block read optimization
- Historian compression and store-and-forward design
- Alarm flood reduction and alarm system performance metrics
- HMI graphics optimization and rendering performance
- Load testing and capacity planning for HMI servers
- Network monitoring and OT diagnostics tools
- Time synchronization (NTP and PTP) for control systems
- Edge gateways and protocol conversion design