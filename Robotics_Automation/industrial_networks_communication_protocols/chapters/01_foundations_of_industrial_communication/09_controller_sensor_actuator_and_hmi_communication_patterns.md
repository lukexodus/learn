## Controller, Sensor, Actuator, and HMI Communication Patterns


### Overview

An industrial automation system is built from a small number of functional roles that exchange data in characteristic ways:

- **Sensors** convert physical quantities (temperature, pressure, position, flow, presence) into signals or data.
- **Controllers** (PLC, DCS controller, PAC, motion controller, edge controller) execute control logic, reading inputs and computing outputs.
- **Actuators** (valves, drives, motors, solenoids, relays, heaters) convert control commands into physical action.
- **Human-Machine Interfaces (HMI)** present process state to operators and accept commands, setpoints, and acknowledgments.

Although the physical devices vary widely, the **communication patterns** between these roles are limited and recurring. Recognizing the pattern behind a data exchange (cyclic or acyclic, polled or event-driven, one-to-one or one-to-many, request/response or publish/subscribe) is what allows an engineer to choose an appropriate protocol, size the network, and predict timing behavior.

**Key Points**

- Every industrial data exchange can be described by a small set of orthogonal attributes: **initiation** (who starts it), **timing** (cyclic, event, on-demand), **cardinality** (one-to-one, one-to-many, many-to-many), **direction**, **reliability**, and **criticality**.
- The same physical link commonly carries several patterns at once: fast cyclic I/O, occasional parameter access, alarms, and diagnostics.
- Control-critical data (sensor to controller to actuator) is **cyclic and deterministic**; supervisory data (controller to HMI) is **slower and tolerant**; configuration and diagnostics are **acyclic and on-demand**.
- Matching the pattern to the mechanism (cyclic real-time channel, acyclic service, event notification) is a core design skill.

### System Roles and Data Flow

#### The Basic Control Loop

The fundamental unit of industrial control is the **closed feedback loop**: measure, compare, compute, act.

```mermaid
flowchart LR
    SP["Setpoint<br/>(from HMI / recipe / higher-level logic)"] --> C["Controller<br/>Control algorithm (e.g., PID)"]
    C -- "Output command (cyclic)" --> A["Actuator<br/>Valve / drive / heater"]
    A --> P["Physical Process"]
    P --> S["Sensor<br/>Transmitter / encoder / switch"]
    S -- "Process value (cyclic)" --> C
    C -- "Status, values, alarms" --> H["HMI / SCADA"]
    H -- "Commands, setpoints, mode changes" --> SP
```

Each arrow in this diagram is a communication pattern with its own timing and reliability requirements.

#### Roles and Their Typical Data

| Role | Produces | Consumes | Typical Data Size |
| --- | --- | --- | --- |
| Sensor | Process values, status, diagnostics, identity | Configuration, calibration, trigger signals | 1 bit to tens of bytes per cycle |
| Controller | Output commands, setpoints, alarms, status, reports | Sensor values, operator commands, recipes | Hundreds of bytes to kilobytes per cycle across all devices |
| Actuator | Feedback (position, speed, torque), status, faults | Commands, setpoints, parameters | Bytes to tens of bytes per cycle |
| HMI | Operator commands, setpoints, acknowledgments, parameter edits | Process values, alarms, trends, status | Kilobytes per screen refresh |

#### Communication Relationships

```mermaid
flowchart TD
    subgraph FIELD["Field Level"]
        S1["Sensor"]
        S2["Sensor"]
        A1["Actuator"]
        A2["Drive"]
    end
    subgraph CTRL["Control Level"]
        C1["Controller (PLC)"]
    end
    subgraph SUP["Supervisory Level"]
        H1["HMI Panel"]
        H2["SCADA Server"]
        E1["Engineering Station"]
    end
    S1 -- "Cyclic inputs" --> C1
    S2 -- "Cyclic inputs" --> C1
    C1 -- "Cyclic outputs" --> A1
    C1 <-- "Cyclic setpoints and feedback" --> A2
    C1 <-- "Tag read/write, alarms" --> H1
    C1 <-- "Polled or subscribed data" --> H2
    E1 -- "Programming, parameters, diagnostics (acyclic)" --> C1
    E1 -- "Parameter access (acyclic)" --> A2
```

### Fundamental Communication Pattern Taxonomy

#### Classification Attributes

| Attribute | Options | Meaning |
| --- | --- | --- |
| Initiation | Master/slave (polled), producer-initiated, consumer-initiated, event-triggered | Which node causes the transmission |
| Timing | Cyclic (periodic), acyclic (on demand), event-driven (on change), sporadic | When data is sent |
| Cardinality | Unicast (1:1), multicast (1:N), broadcast, many-to-many | How many receivers |
| Interaction model | Request/response, publish/subscribe, producer/consumer, streaming | How exchange is organized |
| Direction | Input, output, bidirectional | Relative to the controller |
| Reliability | Unacknowledged, acknowledged, retried, redundant | How loss is handled |
| Criticality | Hard, firm, soft real-time | Consequence of lateness |

#### Core Patterns Summary

| Pattern | Typical Use | Initiation | Timing | Real-Time Class |
| --- | --- | --- | --- | --- |
| Cyclic I/O exchange | Sensor inputs and actuator outputs | Controller-scheduled or producer | Fixed period | Hard to firm |
| Polling (master/slave) | Legacy fieldbus, Modbus | Master | Cyclic, sequential | Firm to soft |
| Producer/consumer | CIP implicit I/O, multicast data sharing | Producer | Cyclic or on change | Firm |
| Publish/subscribe | Telemetry, OPC UA Pub/Sub, MQTT | Publisher | Cyclic or on change | Soft to firm |
| Request/response | Parameter read/write, tag access, configuration | Client | On demand | Soft |
| Event/alarm notification | Alarms, state changes | Device or controller | Event-driven | Firm to soft |
| Change-of-state (COS) | Discrete inputs, reduces traffic | Device | On change plus heartbeat | Firm |
| Subscription with sampling | OPC UA monitored items | Server (after client subscription) | Sampling interval plus deadband | Soft |
| Streaming | Video, high-rate waveform | Source | Continuous | Soft to firm |
| Multicast/broadcast discovery | Device discovery, name resolution | Any | On demand | Soft |
| Synchronized isochronous | Multi-axis motion | Scheduler / master | Fixed, clock-locked | Hard |
| Store-and-forward / buffered | Edge to cloud, historians | Gateway | Batch | Soft |

### Sensor-to-Controller Patterns

#### Cyclic Input Exchange

The dominant pattern for process inputs: the controller receives the current value of every input at every cycle (or each device pushes it). The controller's program scan then uses a consistent snapshot.

**Timing relationship between scan and network cycle:**

A typical PLC executes a repeating scan:

1. Read inputs (from the network image)
2. Execute logic
3. Write outputs

The **input-to-output response time** for a discrete signal depends on how the network cycle, device update, and controller scan align:

$$T_{resp,wc} = T_{filter} + T_{dev,upd} + T_{net} + T_{scan} + T_{prog} + T_{net} + T_{dev,upd} + T_{act}$$

where the worst case includes one full controller scan waiting to read the input, one full scan to execute, and one network cycle each way.

**Example: Worst-case input-to-output response**

A PROFINET line has a 2 ms cycle. A sensor's input filter is 1 ms, the PLC scan is 5 ms, the program executes in 1 ms, and the output module updates in 2 ms plus a 1 ms actuator delay:

$$T_{resp,wc} \approx 1 + 2 + 2 + 5 + 1 + 2 + 2 + 1 = 16\ \text{ms}$$

If a safety or fast-process requirement demands 10 ms, this architecture fails, and the designer must reduce the scan time, move the logic into a faster task, or use a hardware-based path (for example a dedicated fast I/O module with its own logic).

#### Sampling and Aliasing

A sensor sampled at period $T_s$ can faithfully represent only signals below the **Nyquist frequency**:

$$f_N = \frac{1}{2T_s}$$

Signals above $f_N$ alias into lower frequencies. Analog input modules therefore include anti-aliasing filters, and the network update rate must be at least as fast as the control loop requires.

**Example**

A vibration sensor sampled by an analog card at 1 kHz can represent content only up to 500 Hz. If a bearing defect produces energy at 2 kHz, sampling at 1 kHz will alias it to an apparent 0 Hz (DC) or to a false low frequency, misleading any analytics. Condition monitoring therefore uses dedicated high-rate acquisition (tens of kHz) with edge processing instead of streaming raw data through the control network.

#### Change-of-State and Report-by-Exception

For slow-changing or mostly-static data, sending every cycle wastes bandwidth. Two related mechanisms reduce traffic:

- **Change-of-State (COS)**: the device sends a message only when the value changes, plus a periodic **heartbeat** so the receiver can detect device failure.
- **Deadband (exception reporting)**: for analog values, transmit only if the value changes by more than a threshold.

For a deadband $\delta$ around the last reported value $x_r$, a new report is generated when:

$$|x(t) - x_r| \ge \delta$$

**Example: Traffic reduction**

A temperature transmitter with a cyclic rate of 10 messages/s of 8 bytes each, over a slow process where value changes exceed a 0.1 °C deadband about once every 5 s on average, plus a 10 s heartbeat:

- Cyclic: 10 messages/s
- COS with deadband: about $0.2 + 0.1 = 0.3$ messages/s

That is a reduction of about 97%, at the cost of the receiver needing timeout logic to detect a silent failure (the heartbeat provides it). [Inference: actual change frequency depends on process dynamics and noise.]

#### Smart Sensor Data Model

Modern sensors provide more than a single value. A typical data set:

| Element | Purpose |
| --- | --- |
| Process value | Measured quantity in engineering units or raw counts |
| Status / quality | Good, uncertain, bad; out-of-range; sensor fault |
| Diagnostics | Wire break, short circuit, self-test result |
| Identity and metadata | Vendor, serial number, firmware, tag name |
| Configuration | Range, filter, calibration, units |
| Timestamp | Source time (for event ordering) |

Standards such as IO-Link, HART, PROFIBUS PA profiles, and OPC UA companion specifications define these consistently. The cyclic channel usually carries **only value and status**; the rest is exchanged acyclically.

### Controller-to-Actuator Patterns

#### Cyclic Output Exchange

Outputs mirror inputs: the controller writes an output image every cycle, and actuators apply it. Two design rules apply:

1. **Consistency**: all outputs computed in one scan should be applied together, so related actuators do not act on a mixture of old and new data. Some systems provide *output synchronization* or *isochronous update*.
2. **Defined behavior on communication loss**: each actuator needs a configured **fail-safe** or **fail-hold** response.

| Behavior | Action on Communication Loss | Typical Use |
| --- | --- | --- |
| Fail-safe (de-energize / safe state) | Outputs go to a predefined safe value (often off or closed) | Safety functions, most machinery |
| Fail-hold (hold last value) | Outputs keep the last valid command | Processes where an abrupt change is more dangerous than continuing briefly |
| Fail to defined value | Outputs go to a configured value | Valves that must open or close to a specific position |

#### Watchdog Supervision

The actuator or output module monitors the arrival of valid cyclic data. If it receives no valid frame within the watchdog time, it activates the configured failure behavior.

$$T_{WD} = k \times T_{cycle}$$

where $k$ is the watchdog factor (commonly 3 or more).

**Example**

With $T_{cycle} = 4\ \text{ms}$ and $k = 3$:

$$T_{WD} = 12\ \text{ms}$$

The device tolerates two lost frames (about 8 ms) before the third missed cycle triggers the fail-safe response. A network redundancy protocol with recovery time above 12 ms would therefore cause spurious trips, and one below it is transparent to the application.

#### Setpoint-Feedback Pattern for Drives and Positioners

Intelligent actuators (servo drives, frequency converters, valve positioners) exchange a **bidirectional cyclic** data set:

| Direction | Typical Content |
| --- | --- |
| Controller to drive | Control word, target velocity / position / torque, mode selection |
| Drive to controller | Status word, actual velocity / position / torque, error code |

The control word and status word implement a **state machine** (for example the CiA 402 drive profile states: Switch-on disabled, Ready to switch on, Switched on, Operation enabled, Fault). The controller commands transitions by setting bits, and the drive reports the state reached.

```mermaid
stateDiagram-v2
    [*] --> SwitchOnDisabled
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown command
    ReadyToSwitchOn --> SwitchedOn: Switch on command
    SwitchedOn --> OperationEnabled: Enable operation
    OperationEnabled --> SwitchedOn: Disable operation
    SwitchedOn --> ReadyToSwitchOn: Shutdown
    OperationEnabled --> QuickStopActive: Quick stop
    OperationEnabled --> FaultReactionActive: Fault detected
    FaultReactionActive --> Fault
    Fault --> SwitchOnDisabled: Fault reset
    QuickStopActive --> SwitchOnDisabled: Disable voltage
```

[Inference: the state names above follow the CiA 402 / IEC 61800-7 style profile; exact names and transitions vary between profile versions and vendors.]

#### Cascaded Control Across the Network

Motion and high-performance drive systems use nested loops with very different rates:

| Loop | Typical Rate | Where It Usually Runs |
| --- | --- | --- |
| Current (torque) loop | 8 to 32 kHz (about 30 to 125 µs) | Inside the drive |
| Velocity loop | 1 to 8 kHz | Inside the drive (or controller) |
| Position loop | 250 µs to a few ms | Drive or controller |
| Trajectory/interpolation | 1 to 10 ms | Controller |
| Coordination / sequencing | 10 ms to seconds | PLC / supervisory |

The design principle is to **keep faster loops local** to a device and send only slower setpoints over the network. This reduces the communication requirement for fast loops from microsecond-level determinism to the cycle time of the outermost networked loop.

### Controller-to-HMI Patterns

#### Nature of HMI Communication

HMI traffic differs from control traffic:

- Data volume per screen can be large (hundreds of tags).
- Timing is **soft real-time**: a 200 ms to 1 s refresh is typical.
- Traffic is **bursty**, driven by screen changes and operator actions.
- It includes **commands** (setpoints, start/stop, recipe download), which need confirmation, and **alarms/events**, which need reliable delivery and ordering.

#### Polling Versus Subscription

| Mechanism | How It Works | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Cyclic polling | HMI requests all visible tags at a fixed interval | Simple, universally supported | Traffic and controller load scale with tag count and rate; data sent even when unchanged |
| Subscription / monitored items | HMI subscribes; server sends only changes at a sampling interval (with deadband) | Efficient, reduces load, supports queued events | Requires subscription-capable server (OPC UA, some vendor protocols) |
| Unsolicited (push) events | Controller pushes alarms or state changes | Low latency for alarms | Needs reliable delivery and flow control |

**Load estimate for polling:**

$$\text{Requests/s} = \frac{N_{tags}}{N_{per\,req}} \times \frac{1}{T_{poll}}$$

**Example**

An HMI displays 400 tags on the active screen, reading 50 tags per request, with a 500 ms polling interval:

$$\text{Requests/s} = \frac{400}{50} \times \frac{1}{0.5} = 16\ \text{requests/s}$$

With three HMIs plus a SCADA server polling similarly, the controller handles roughly 64 requests per second. Controller communication resources are finite, and many PLCs prioritize the control task over communication, so excessive HMI polling can delay responses or, on poorly configured systems, extend scan time [Unverified: behavior is vendor- and model-specific].

#### Tag-Based Access Models

HMIs address data through **tags** (named variables) rather than raw memory addresses, mapping them through a **tag database**:

| Approach | Description | Trade-offs |
| --- | --- | --- |
| Absolute addressing | HMI references memory addresses (for example Modbus holding register 40001) | Fast to set up, fragile when the program changes |
| Symbolic tag access | HMI reads named variables directly from the controller | Robust to layout changes, protocol must support symbolic access |
| Structured/UDT access | HMI reads structured data types and instances | Reuse across multiple identical machines |
| Semantic model access | HMI browses an information model (OPC UA address space) | Self-describing, best for interoperability |

#### Command Patterns from HMI to Controller

Operator commands need care because of their safety and process consequences:

| Pattern | Description |
| --- | --- |
| Momentary command with handshake | HMI sets a bit, the controller acts and resets it (or acknowledges), avoiding a stuck command |
| Setpoint write with validation | Controller checks range and permissives before accepting a value, and echoes the accepted value |
| Select-before-operate (SBO) | Two-step command: select the target, then operate, used in power systems and critical operations |
| Recipe/batch download | Bulk parameter transfer with checksum and acknowledge |
| Mode change (manual/auto) with interlocks | Requested by HMI, granted by controller logic |

**Example: Handshake command**

```plaintext
HMI:   writes Cmd_Start = 1
PLC:   detects Cmd_Start = 1 and permissives OK
PLC:   starts sequence, sets Sts_Running = 1, clears Cmd_Start = 0
HMI:   sees Sts_Running = 1, displays "RUNNING"
```

The HMI never assumes success from its own write. It waits for a **status echo** from the controller, which prevents display of a state the machine has not actually reached.

#### Alarm and Event Handling

Alarms follow an **event-driven** pattern with additional requirements: ordering, timestamps, acknowledgment state, and no silent loss.

| Feature | Purpose |
| --- | --- |
| Source timestamp | Correct event ordering and root-cause analysis (sequence of events, SOE) |
| Alarm state model | Active/inactive, acknowledged/unacknowledged, shelved, suppressed (per ISA-18.2 and IEC 62682) |
| Queuing and buffering | Preserve alarms if the HMI is disconnected |
| Alarm flood control | Rate limits, grouping, and prioritization |
| Priority and classification | Critical, high, medium, low |

Alarm delivery is commonly implemented as reliable, ordered messages (for example OPC UA Alarms and Conditions, vendor-specific alarm channels) rather than as polled tag values, since polling can miss short-lived alarms between polls.

### Controller-to-Controller Patterns

Multiple controllers coordinate through peer-to-peer exchange.

| Pattern | Description | Examples |
| --- | --- | --- |
| Producer/consumer tags | One controller produces a data set that multiple controllers consume via multicast | EtherNet/IP produced/consumed tags |
| I-Device / shared device | One controller presents itself as an I/O device to another | PROFINET I-Device |
| Message instruction (client/server) | On-demand read/write between controllers | CIP messaging, S7 communication |
| Publish/subscribe | Data sets published cyclically and subscribed to by peers | OPC UA Pub/Sub, DDS |
| GOOSE-style event messaging | Fast multicast for protection and interlocking | IEC 61850 GOOSE |
| Redundant controller synchronization | State replication between primary and standby | Vendor-specific sync links |

**Key Points**

- Peer exchange needs **consistent data sets**: values published together must be consumed together, so structured data sets or transactions are used.
- Data freshness must be supervised (timeouts, counters), since a subscriber cannot otherwise tell a stable value from a stale one.

### Interaction Models in Detail

#### Master/Slave Polling

A single master sequentially addresses each slave, which replies. Access is deterministic and collision-free.

$$T_{cycle} = \sum_{i=1}^{N}\left(t_{req,i} + t_{turn,i} + t_{resp,i}\right)$$

**Example: Modbus RTU polling cycle**

A Modbus RTU network at 19200 bit/s (11 bits per character) with 10 slaves, each read request of 8 bytes and response of 13 bytes (reading 5 registers), plus 3.5-character silent intervals and a 5 ms slave turnaround:

- Character time: $\frac{11}{19200} \approx 0.573\ \text{ms}$
- Request: $8 \times 0.573 = 4.6\ \text{ms}$; response: $13 \times 0.573 = 7.4\ \text{ms}$
- Inter-frame gaps: about $2 \times 3.5 \times 0.573 = 4.0\ \text{ms}$
- Per transaction: $4.6 + 5 + 7.4 + 4.0 \approx 21\ \text{ms}$

$$T_{cycle} \approx 10 \times 21 = 210\ \text{ms}$$

Each slave is updated only every 210 ms, adequate for slow supervisory data but not for fast control. Adding slaves lengthens the cycle linearly.

#### Producer/Consumer

Data is identified by content rather than by a pairing of two endpoints. A producer transmits; any number of consumers accept it. This exploits multicast to serve many receivers with one transmission.

**Example: Traffic savings**

A controller must share a 100-byte status data set with 5 other controllers every 10 ms.

- Point-to-point request/response: 5 requests + 5 responses per cycle = 10 frames per 10 ms.
- Producer/consumer multicast: 1 frame per 10 ms.

$$\text{Frame reduction} = 1 - \frac{1}{10} = 90\%$$

This also guarantees that all consumers receive the *same* data sample at the same instant.

#### Publish/Subscribe

A broker or fabric decouples publishers from subscribers.

| Aspect | Description |
| --- | --- |
| Decoupling | Publishers need not know who subscribes |
| Topics / data-centric addressing | Messages are addressed by topic or by data type/key |
| Quality of service | Reliability, durability, deadline, and history settings (for example in DDS; QoS 0/1/2 in MQTT) |
| Scalability | Adding subscribers does not change publishers |
| Latency | Broker-based models add a hop; brokerless models (DDS, OPC UA Pub/Sub over UDP multicast) reduce it |

**Example: MQTT topic design for a machine**

```plaintext
plant1/line2/filler01/state            (retained, QoS 1)
plant1/line2/filler01/telemetry/fill   (QoS 0 or 1)
plant1/line2/filler01/alarm/+          (QoS 1)
plant1/line2/filler01/cmd/start        (QoS 1, from authorized clients only)
```

The `+` wildcard subscribes to all alarm subtopics. Retained state messages let a new subscriber receive the current state immediately.

#### Request/Response (Client/Server)

The client sends a request and waits for a response, suitable for **acyclic, on-demand** exchanges:

- Reading or writing parameters.
- Uploading or downloading programs and recipes.
- Browsing device structure.
- Method calls (for example "start calibration").

Timeouts and retry policies are essential, since the pattern is synchronous from the client's perspective.

### Cyclic Versus Acyclic Communication

Most industrial protocols separate the two traffic types so that occasional large transfers do not disturb time-critical cyclic exchange.

| Attribute | Cyclic (Process Data) | Acyclic (Service Data) |
| --- | --- | --- |
| Purpose | Real-time I/O, setpoints, feedback | Parameters, diagnostics, identification, firmware, alarms |
| Timing | Fixed period | On demand |
| Data size | Small, fixed layout | Variable, can be large |
| Reliability method | Next cycle supersedes a lost frame; watchdog | Acknowledged, retried |
| Transport | Real-time channel (Layer 2, UDP, PDO, implicit messaging) | Standard channel (TCP/UDP, SDO, explicit messaging) |
| Priority | High | Lower |

**Protocol mapping examples:**

| Ecosystem | Cyclic Mechanism | Acyclic Mechanism |
| --- | --- | --- |
| PROFINET | Real-time cyclic I/O data (RT/IRT) | Record data read/write, alarms via acyclic services |
| EtherNet/IP | CIP implicit messaging (Class 1, UDP) | CIP explicit messaging (Class 3 / UCMM, TCP) |
| EtherCAT | Process Data Objects (PDO) via cyclic frames | CoE SDO, FoE, EoE via mailbox |
| CANopen | PDO (process data objects) | SDO (service data objects) |
| PROFIBUS DP | Cyclic data exchange (DP-V0) | Acyclic services (DP-V1) |
| IO-Link | Cyclic process data | On-request data (ISDU) and events |
| Modbus | Repeated read/write requests by the master | Same mechanism, no separation |

**Bandwidth partitioning example:**

A 100 Mbit/s PROFINET network with 1 ms cycle time reserves a fraction of each cycle for real-time frames. If cyclic frames occupy 30 µs of a 1000 µs cycle (about 3%), the remaining bandwidth is available for acyclic, TCP/IP, and best-effort traffic.

### Data Consistency and Synchronization

#### Consistency of Multi-Word Values

A value spanning several registers (for example a 32-bit float across two 16-bit registers, or a structured recipe) can be read in an inconsistent state if the writer updates it while the reader is fetching. Countermeasures:

| Technique | Description |
| --- | --- |
| Atomic transfer | Transfer the whole structure in one message / cyclic frame |
| Handshake / toggle | Writer sets data, then flips a "valid" bit; reader copies, then acknowledges |
| Sequence counter (double-read) | Read counter, read data, read counter again; retry if the counter changed |
| Snapshot consistency at the controller | Process image is frozen for the scan |

**Example: Toggle handshake**

```plaintext
Writer:  1. Write data words D1..Dn
         2. Toggle Valid bit
Reader:  1. Detect Valid changed
         2. Read D1..Dn
         3. Copy Valid into Ack bit
Writer:  Wait until Ack == Valid before writing new data
```

#### Time Alignment of Inputs

Inputs from different sensors may be sampled at different instants. For high-precision applications such as multi-axis position capture or electrical measurement, hardware **time-stamped inputs** or **synchronized sampling** (via distributed clocks or a common trigger) are used. Without it, the maximum sample skew between two inputs sampled independently within the same cycle is up to one cycle time:

$$\Delta t_{skew,max} = T_{cycle}$$

**Example**

For two position sensors on a moving conveyor at $v = 1.5\ \text{m/s}$ with a 2 ms cycle and no synchronization:

$$\Delta x_{max} = v \cdot \Delta t = 1.5 \times 0.002 = 3\ \text{mm}$$

A synchronized-capture input reduces this to microseconds, cutting the error by orders of magnitude.

#### Stale Data Detection

| Mechanism | Description |
| --- | --- |
| Heartbeat / life counter | An incrementing counter changes each update; the receiver detects a frozen counter |
| Timestamp with age check | Receiver compares the timestamp to the local time |
| Quality flag | Data marked bad or uncertain when the source is lost |
| Timeout and default values | Receiver substitutes a safe default after a timeout |

### Reliability Patterns

| Pattern | Description | Where Used |
| --- | --- | --- |
| Watchdog | Receiver supervises arrival of cyclic data | All cyclic exchange |
| Sequence numbers | Detect loss, duplication, and reordering | Safety protocols, reliable messaging |
| Acknowledged delivery with retry | Acknowledgment plus retransmission | Acyclic services, TCP, MQTT QoS 1/2 |
| Redundant paths | Duplicate transmission over independent paths | PRP, HSR, 802.1CB |
| Redundant devices | Controller and I/O redundancy with bumpless transfer | High-availability processes |
| Redundant sensors with voting | 2oo3 voting on sensor values | Safety and critical measurement |
| Fail-safe defaults | Defined output on loss | Actuators |
| Store-and-forward buffering | Data buffered during communication outage | Edge gateways, historians |
| Quality propagation | Status travels with value | Smart sensors, OPC UA |

**Example: Sensor voting (2oo3)**

Three redundant pressure transmitters report 5.02, 5.05, and 7.90 bar. The median (5.05 bar) is selected as the controlled value, and the outlier (7.90) is flagged as a deviation alarm. Deviation from the median is computed as:

$$\Delta_i = |x_i - \tilde{x}|$$

Here $\tilde{x} = 5.05$, giving $\Delta_3 = 2.85$ bar, which exceeds a 0.5 bar deviation limit and marks channel 3 as suspect. The control continues on channels 1 and 2 while maintenance is notified.

### Bandwidth and Load Estimation

#### Cyclic Data Budget

The network bandwidth consumed by cyclic data from $N$ devices each exchanging $S$ bytes of payload (plus frame overhead $O$ bytes) at period $T$ is:

$$B = \frac{8 N (S + O)}{T}$$

Ethernet frame overhead per transfer is about 38 bytes at Layer 2 (preamble 8, header 14, FCS 4, inter-frame gap 12), plus any protocol header (for example 4 to 12 bytes for PROFINET RT).

**Example**

A controller exchanges data with 40 I/O devices, each with 16 bytes of input and 16 bytes of output data, at a 2 ms cycle. Assume 46-byte overhead per frame (Layer 2 plus protocol header) and separate frames for input and output:

Per device per cycle: 2 frames × (16 + 46) bytes = 124 bytes

$$B = \frac{8 \times 40 \times 124}{0.002} = 19{,}840{,}000\ \text{bit/s} \approx 19.8\ \text{Mbit/s}$$

That is about 20% of a 100 Mbit/s link, leaving room for acyclic and best-effort traffic but showing why large I/O counts at fast cycles demand careful topology and switching design. A summation-frame protocol (EtherCAT) carries the same data far more efficiently by packing all devices into one frame.

#### Utilization and Headroom Guidance

A common design guideline is to keep worst-case cyclic utilization on any link below a fraction of capacity (often quoted around 30% to 50% for real-time segments) to leave headroom for bursts, acyclic traffic, and future expansion [Unverified: exact thresholds are vendor and application dependent].

#### HMI and SCADA Traffic

$$B_{HMI} = \frac{8\,N_{tags}\,S_{tag}}{T_{refresh}}$$

**Example**

An HMI refreshing 400 tags of 8 bytes payload (with roughly 20% protocol overhead) every 0.5 s:

$$B_{HMI} \approx \frac{8 \times 400 \times 8 \times 1.2}{0.5} \approx 61{,}440\ \text{bit/s} \approx 61\ \text{kbit/s}$$

This is negligible for bandwidth but can be significant for the *controller's communication processor*, which is why request counts matter more than bit rates here.

### End-to-End Latency Budgets by Pattern

| Pattern | Typical Latency Components | Typical Budget |
| --- | --- | --- |
| Sensor to controller (cyclic) | Sensor conversion + filter + device update + network + controller input update | 1 to 20 ms |
| Controller to actuator (cyclic) | Program execution + output update + network + device processing + actuator response | 1 to 20 ms |
| Sensor to actuator (full loop) | Sum of the above plus scan wait | 2 to 50 ms typical for discrete; sub-ms with dedicated motion networks |
| Controller to HMI value | Polling or subscription interval + network + rendering | 100 ms to 2 s |
| HMI command to controller | Operator action + network + acceptance in next scan | 50 ms to 1 s |
| Alarm event to HMI display | Event detection + queuing + delivery + rendering | 100 ms to a few seconds |
| Parameter read/write (acyclic) | Request + service processing + response | 10 to 500 ms |
| Controller to controller (producer/consumer) | Production interval + network + consumer update | 1 to 100 ms |
| Edge to cloud telemetry | Batch interval + WAN + broker + ingestion | Seconds to minutes |

[Inference: figures are typical orders of magnitude and vary significantly with technology, configuration, and load.]

### Worked Example: Filling Station

A filling station uses a PLC, distributed I/O, a servo pump drive, and an operator panel.

| Function | Pattern | Timing | Real-Time Class | Mechanism |
| --- | --- | --- | --- | --- |
| Level sensor to PLC | Cyclic input | 4 ms | Firm | Distributed I/O, PROFINET RT |
| Valve solenoid outputs | Cyclic output with fail-safe | 4 ms, watchdog 12 ms | Firm | Same I/O device |
| Pump servo setpoint and feedback | Bidirectional cyclic, isochronous | 1 ms | Hard | PROFINET IRT / motion profile |
| Emergency stop | Safety cyclic (black channel) | 8 ms safety cycle | Hard | PROFIsafe or CIP Safety |
| Operator panel values | Subscription or polled tags | 500 ms | Soft | Symbolic tag access / OPC UA |
| Start/stop from panel | Command with handshake | On event | Soft | Bit write plus status echo |
| Alarms | Event notification with timestamp | On event | Firm to soft | Alarm channel |
| Recipe download | Acyclic bulk transfer | On demand | Soft | Explicit messaging or file transfer |
| Drive parameterization | Acyclic record access | On demand | Soft | Record data / explicit messages |
| Production counters to MES | Publish (batched) | 10 s | Soft | MQTT or OPC UA via edge gateway |

```mermaid
sequenceDiagram
    participant S as Level Sensor (I/O)
    participant C as PLC
    participant V as Fill Valve (I/O)
    participant H as HMI
    H->>C: Cmd_Start = 1 (write, acyclic)
    C->>C: Check permissives, latch sequence
    C-->>H: Sts_Running = 1 (status echo)
    loop Every 4 ms (cyclic)
        S->>C: Level value + quality
        C->>V: Valve command
    end
    S->>C: Level >= Setpoint
    C->>V: Close valve (next cycle)
    C-->>H: Alarm/Event: Fill complete (timestamped)
    C-->>H: Sts_Running = 0
```

**Network load check:** 20 I/O devices with 8 bytes in and 8 bytes out at 4 ms, plus the servo at 1 ms with 24 bytes each way:

- I/O: $\frac{8 \times 20 \times 2 \times (8 + 46)}{0.004} = 8.64\ \text{Mbit/s}$
- Servo: $\frac{8 \times 2 \times (24 + 46)}{0.001} = 1.12\ \text{Mbit/s}$
- Total cyclic ≈ 9.8 Mbit/s, about 10% of a 100 Mbit/s link, leaving ample capacity for HMI, alarms, and acyclic traffic.

### Design Guidelines

1. **Identify the pattern before choosing the protocol**: classify each data exchange by initiation, timing, cardinality, and criticality.
2. **Keep fast loops local**: run current, velocity, and other fast loops inside the drive or device, and send only slower setpoints over the network.
3. **Use cyclic communication for control data and acyclic for configuration**, keeping large transfers off the real-time channel.
4. **Configure watchdogs and fail-safe behavior on every actuator**, and make the watchdog time consistent with the network's recovery time.
5. **Prefer subscription or change-of-state to polling for HMI and SCADA** where supported, and limit polling rates and tag counts.
6. **Design HMI commands with handshakes and status echoes**, never assuming that a write equals an action.
7. **Time-stamp events at the source** and carry quality information with each value.
8. **Guarantee data consistency** for multi-word and structured values using atomic transfers or handshakes.
9. **Use multicast/producer-consumer for one-to-many data**, with IGMP snooping to contain multicast traffic.
10. **Budget bandwidth and latency per pattern**, and keep headroom on every link.
11. **Separate networks or classes by criticality**, using VLANs, priority queues, or TSN schedules, and protect control traffic from HMI, engineering, and IT traffic.
12. **Secure the patterns that write**: authenticate and authorize HMI commands, engineering access, and remote parameter changes.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Polling the controller too aggressively from many HMIs | Controller communication overload, delayed responses, possible scan time impact |
| Missing or default-disabled watchdog on outputs | Actuators continue with stale commands after communication loss |
| Assuming HMI writes take effect immediately | Screen shows an unreached state; operator confusion |
| Sending raw high-rate sensor data over the control network | Bandwidth exhaustion and jitter; edge processing is required |
| Inconsistent multi-word reads | Corrupted values (for example half-updated floats) |
| Relying on polling to catch alarms | Short-lived alarms are missed between polls |
| Not synchronizing sampled inputs | Position or measurement errors proportional to speed and cycle time |
| Mixing large acyclic transfers into the cyclic channel | Cycle overruns and jitter |
| Unmanaged multicast from producer/consumer traffic | Flooding of the network and endpoints |
| Ignoring stale-data detection | Consumers act on outdated values indefinitely |
| Same tag update rate for all data | Wasted bandwidth for slow signals and insufficient rate for fast ones |
| Unauthenticated command paths from HMI or remote clients | Unauthorized or accidental changes to process setpoints |

### Conclusion

Communication among controllers, sensors, actuators, and HMIs reduces to a compact set of recurring patterns. Cyclic input/output exchange carries deterministic control data between field devices and controllers, protected by watchdogs and defined fail-safe behavior. Acyclic request/response services carry parameters, diagnostics, and configuration without disturbing the real-time channel. Producer/consumer and publish/subscribe models share data efficiently among many receivers. Event-driven alarm and change-of-state mechanisms deliver time-stamped notifications with minimal traffic, and HMI interactions use subscription or bounded polling with handshaked commands. Selecting the right pattern for each data flow, keeping fast loops local, budgeting bandwidth and latency, guaranteeing data consistency and freshness, and securing every write path produce systems that are efficient, predictable, and maintainable.

### Related Topics

- Cyclic and acyclic services in PROFINET, EtherNet/IP (CIP), EtherCAT, and CANopen
- PDO/SDO mechanisms and object dictionaries
- IO-Link process data, ISDU, and events
- CiA 402 and IEC 61800-7 drive profiles
- OPC UA subscriptions, monitored items, and Alarms and Conditions
- MQTT and Sparkplug topic design and QoS
- DDS quality of service policies
- Alarm management: ISA-18.2 and IEC 62682
- HMI and SCADA tag architecture and communication drivers
- Select-before-operate and IEC 61850 GOOSE
- Data consistency techniques and handshake design
- Watchdog and fail-safe configuration in I/O and drives
- Redundant sensor voting and controller redundancy
- Sampling theory, anti-aliasing, and synchronized input capture
- Bandwidth and latency budgeting for industrial Ethernet
- Multicast management with IGMP snooping in industrial networks
- Edge processing and protocol translation for sensor data