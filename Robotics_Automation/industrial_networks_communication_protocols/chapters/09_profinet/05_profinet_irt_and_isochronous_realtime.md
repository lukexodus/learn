## PROFINET IRT and Isochronous Real-Time


### Overview

PROFINET IRT (Isochronous Real-Time) is the hardware-scheduled real-time class of PROFINET IO. It reserves a dedicated time slot in every communication cycle for time-critical frames, so that cyclic data is transmitted with a fixed, repeatable timing independent of other network load. IRT corresponds to **RT_CLASS_2** and **RT_CLASS_3** in PROFINET terminology and is the basis of **Conformance Class C (CC-C)**. It is specified in IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI).

**Key Points**

- IRT divides each send cycle into a **red interval** (reserved for IRT frames), an optional **orange interval**, and a **green interval** (open for RT and non-real-time traffic).
- All IRT stations share a common time base established by **PTCP** (Precision Transparent Clock Protocol), based on IEEE 1588 principles.
- Frame transmission times are **calculated offline** by the engineering tool from the topology, so IRT frames pass through switches without queuing delay.
- Typical minimum cycle times are about 250 µs, with jitter usually below 1 µs [Unverified] achievable values depend on ASIC, topology, and configuration.
- IRT requires hardware support (dedicated ASICs or FPGAs) in devices and in the switches integrated in them.
- **Isochronous mode** additionally synchronises the application (input sampling, controller program, output update) to the communication cycle.

### Why IRT

RT_CLASS_1 relies on VLAN priority. A high-priority frame can still wait behind one maximum-size frame already being transmitted at each hop, and this wait accumulates along a line topology. IRT eliminates this by reserving bandwidth in time.

| Aspect | RT (RT_CLASS_1) | IRT (RT_CLASS_2/3) |
| --- | --- | --- |
| Scheduling | Priority-based, statistical | Time-scheduled, deterministic |
| Synchronisation | Not required | PTCP clock synchronisation |
| Per-hop delay | Variable (queuing) | Fixed, precomputed |
| Typical cycle | 1 ms and above | Down to about 250 µs |
| Hardware | Standard Ethernet | IRT-capable ASICs |
| Conformance Class | CC-A, CC-B | CC-C |

Typical use cases are multi-axis motion control, printing machines, packaging lines, and other applications where several drives must sample and act at the same instant.

### IRT Classes

| Class | Name | Description |
| --- | --- | --- |
| **RT_CLASS_2** | IRT flexible | Frame positions in the red interval are calculated, but topology flexibility is higher; frames identified by Frame ID and forwarded using MAC-based (dynamic) forwarding [Unverified] terminology varies between editions |
| **RT_CLASS_3** | IRT top / optimised | Frames forwarded by a precomputed schedule with fixed positions in the red interval; the engineered topology must match the real one |

[Unverified] The exact split of behaviour between RT_CLASS_2 and RT_CLASS_3 differs between documents. Use the current PI specification and the device GSDML file to confirm which class a device supports.

### Communication Cycle Structure

Each **send clock cycle** is subdivided into intervals.

```mermaid
flowchart LR
    subgraph Cycle[One send clock cycle, for example 250 us to 4 ms]
        R[Red interval: IRT frames, scheduled, no interference] --> O[Orange interval: reserved, blocks new NRT frames] --> G[Green interval: RT class 1, alarms, NRT traffic]
    end
    Cycle --> N[Next cycle: repeats with same schedule]
```

| Interval | Content | Behaviour |
| --- | --- | --- |
| **Red** | IRT cyclic frames (RT_CLASS_2/3) | Reserved exclusively; ports send only scheduled frames |
| **Orange** | Guard period | No new frame may start that would run into the red interval; ensures the red interval starts cleanly |
| **Green** | RT_CLASS_1, alarms, TCP/IP, and other traffic | Open channel, standard priority handling |

The orange interval exists because Ethernet frames cannot be interrupted. A frame already started at the end of the green interval must be completed before the red interval begins, so the switch stops starting frames early enough to avoid this.

**Fragmentation**

To make better use of the green interval, some IRT devices support **fragmentation** (per PROFINET, distinct from IEEE 802.1Qbu pre-emption): large non-real-time frames are split into fragments so that the orange guard time can be shortened [Unverified] support is device-dependent.

### Send Clock and Cycle Time

The send clock is a multiple of 31.25 µs:

$$T_{send} = \text{SendClockFactor} \cdot 31.25\ \mu s$$

For IRT, permitted send clocks are constrained by the specification and the hardware. Common values include:

| SendClockFactor | Send clock |
| --- | --- |
| 8 | 250 µs |
| 16 | 500 µs |
| 32 | 1 ms |
| 64 | 2 ms |
| 128 | 4 ms |

[Unverified] The minimum permitted send clock depends on the ASIC generation and on the specification edition, and IRT often uses power-of-two values, as shown above.

The update time of a given IO CR is:

$$T_{update} = T_{send} \cdot \text{ReductionRatio}$$

**Example:** SendClockFactor $= 16$ gives $500\ \mu s$. With ReductionRatio $= 2$:

$$T_{update} = 500\ \mu s \cdot 2 = 1\ ms$$

### Time Synchronisation with PTCP

IRT stations must agree on a common cycle start and a common time. PTCP distributes this over the Ethernet cable itself.

#### Synchronisation Domains

- A **Sync Domain** is a set of IRT stations that share the same time base and cycle.
- One station is the **Sync Master** (clock source, commonly the controller or a switch), the others are **Sync Slaves**.
- PTCP messages are carried in dedicated frames using Ethertype `0x8892` with PTCP-specific Frame IDs.
- Stations of different Sync Domains do not share IRT scheduling. IRT frames should not cross domain boundaries [Unverified] boundary behaviour depends on port configuration (sync boundary settings).

#### PTCP Message Types

| Message | Purpose |
| --- | --- |
| **Sync (with Follow-Up)** | Distributes the master's time and cycle start information along the tree |
| **Delay Request / Response** | Measures the line delay (propagation and processing delay) between neighbouring stations |
| **Announce / Follow-up frames** | Provide additional time and status information [Unverified] naming varies between editions |

#### Delay Compensation

Each hop introduces a line delay $T_{line}$ (cable propagation plus PHY delay) and a bridge delay $T_{bridge}$ (time a frame stays within a switch). PTCP measures the line delay, and each device corrects the received time.

The synchronised time at a slave after $n$ hops is approximately:

$$t_{slave} = t_{master} + \sum_{i=1}^{n}\left(T_{line,i} + T_{bridge,i}\right)$$

Slaves subtract this accumulated delay from the received time stamp so that all stations run the same clock. Accuracy is typically in the sub-microsecond range, and the accumulated synchronisation error grows with the number of hops [Inference].

```mermaid
sequenceDiagram
    participant M as Sync Master
    participant S1 as Sync Slave 1
    participant S2 as Sync Slave 2
    M->>S1: PTCP Sync (time, cycle start)
    S1->>S1: Correct by measured line delay and bridge delay
    S1->>S2: PTCP Sync (forwarded with correction)
    S2->>S2: Correct by accumulated delay
    Note over M,S2: All stations start the red interval at the same instant
    S1->>M: PTCP Delay Request
    M-->>S1: PTCP Delay Response
```

### Schedule Calculation

IRT relies on a **communication schedule** generated by the engineering tool.

**Inputs**

- The engineered topology (which port connects to which port, cable lengths).
- The IO CRs with their data lengths, reduction ratios, and phases.
- The delays of each device (bridge delay, line delay).
- The chosen send clock.

**Outputs**

- For every port of every IRT device, the exact time offsets at which each IRT frame is sent or received within the red interval.
- The sizes of the red, orange, and green intervals.

Because the schedule is fixed, IRT frames never wait in a queue. Each frame arrives at a switch at a known time and leaves at a known time.

#### Red Interval Length

A simplified estimate of the red interval needed at a controller port for $N$ devices with a payload of $L_{data}$ bytes each is the sum of frame durations, plus gaps:

$$T_{red} \approx \sum_{i=1}^{N} \frac{8 \cdot (L_{data,i} + L_{overhead})}{R} + N \cdot T_{gap}$$

where $R$ is the link rate and $L_{overhead}$ the per-frame Ethernet and PROFINET overhead. At $R = 100\ \text{Mbit/s}$, one bit takes 10 ns.

**Example:** $N = 10$ devices, each frame occupies 88 bytes on the wire (minimum frame including preamble, header, VLAN tag, padding, FCS, and interframe gap):

$$T_{frame} = \frac{88 \cdot 8}{100 \cdot 10^{6}} = 7.04\ \mu s$$



$$T_{red} \approx 10 \cdot 7.04\ \mu s = 70.4\ \mu s$$

With an orange guard interval of at least one maximum-size frame at 100 Mbit/s:

$$T_{orange} \geq \frac{1538 \cdot 8}{100 \cdot 10^{6}} = 123.04\ \mu s$$

Together, red and orange consume about $193\ \mu s$ of a $250\ \mu s$ cycle in this example, leaving little for the green interval. This shows why fragmentation and careful sizing are important at the shortest cycles [Inference] simplified figures ignore per-hop delays, PTCP frames, and the actual interface timing.

### IRT Frame Handling in Switches

| Mechanism | Description |
| --- | --- |
| **Time-based forwarding** | The switch ASIC forwards an IRT frame according to the schedule, without inspecting a forwarding table at run time (RT_CLASS_3) |
| **Cut-through style handling** | Frames can begin leaving the switch before fully received because timing is known [Unverified] implementation-specific |
| **Port blocking outside slots** | During the red interval, ports do not send non-IRT frames |
| **Sync boundary** | Port setting that prevents PTCP frames from crossing into a different Sync Domain |

This is why IRT devices contain an integrated IRT-capable switch. A standard unmanaged switch placed between IRT devices cannot participate in the schedule, and IRT frames would be handled as ordinary traffic (or dropped) [Inference].

### Isochronous Mode

Isochronous mode (IsoM) extends IRT communication into the application, so that the whole chain acts with a constant relationship to the bus cycle.

```mermaid
flowchart LR
    A[Input sampling in device at time T_i] --> B[Transfer to controller in red interval]
    B --> C[Controller program executes]
    C --> D[Outputs transferred to device in next red interval]
    D --> E[Output update in device at time T_o]
    E --> A
```

Key timing parameters:

| Parameter | Meaning |
| --- | --- |
| **$T_{BASE}$** | Base clock of the isochronous cycle |
| **$T_{DC}$** | Data cycle, the time between two consecutive updates of the same data |
| **$T_{I}$ (Time Input)** | Time at which inputs are sampled inside the device, relative to cycle start |
| **$T_{O}$ (Time Output)** | Time at which outputs are applied, relative to cycle start |
| **$T_{IO\_Input}$ / $T_{IO\_Output}$** | Device-specific input and output processing times |
| **$T_{Cycle}$** | Total cycle, the interval between synchronised operations |

The controller program is executed in an **isochronous task** triggered by the communication cycle. Inputs sampled by all devices at the same $T_I$ are available to the program together, and all outputs calculated are applied at the same $T_O$.

**Consistency Condition (conceptual)**

For proper operation, the time from input sampling to output application must fit the processing chain:

$$T_{O} - T_{I} \geq T_{transfer,in} + T_{program} + T_{transfer,out}$$

where $T_{transfer,in}$ and $T_{transfer,out}$ include the red interval scheduling and $T_{program}$ is the worst-case execution time of the isochronous program. If this condition is violated, outputs are applied one cycle later, or the application runs late, which appears as jitter or a reduced effective bandwidth.

[Unverified] Parameter names and calculation details vary between vendors' engineering tools, and IsoM setups are done by tool-specific dialogs.

### Topology and Engineering Requirements

**Key Points**

- The **engineered topology must match the physical topology** for RT_CLASS_3. Port interconnections are defined in the project, and LLDP neighbourhood data is compared with the engineering data.
- Each IRT device must be assigned to a **Sync Domain**, and one **Sync Master** must be defined.
- Cable lengths are configurable, since the line delay depends on them. Delays are normally measured by PTCP, but the schedule uses engineered values [Unverified] behaviour depends on the tool.
- Supported topologies are line, star (via IRT switches), tree, and ring (with MRP or MRPD, see below).
- **Device replacement** in RT_CLASS_3 depends on topology-based naming, so LLDP support and correct port wiring are important.

#### Typical Engineering Workflow

1. Define the network in the engineering tool: controller, devices, switches.
2. Draw the topology with exact port interconnections.
3. Create a Sync Domain and select the Sync Master.
4. Choose the IRT class per device and the send clock.
5. Set update times and phases for each IO CR.
6. Let the tool calculate the schedule and check that it fits within the send clock.
7. Download the configuration to the controller. The controller transfers schedule data to the devices during AR establishment.
8. Verify synchronisation status and topology match in diagnostics.

### Redundancy with IRT

| Mechanism | Description |
| --- | --- |
| **MRP (IEC 62439-2)** | Ring redundancy with a Media Redundancy Manager. Reconfiguration is not bumpless; typical times are in the range of about 200 ms, which is too long for many IRT applications [Unverified] |
| **MRPD (Media Redundancy for Planned Duplication)** | Each IRT frame is sent in both directions around the ring, and the receiver takes the first arrival and discards the duplicate. Failover is bumpless [Unverified] naming and support differ between editions |

MRPD reserves twice the red-interval bandwidth in a ring, since both copies must be scheduled.

### Comparison with TSN

Time-Sensitive Networking (IEEE 802.1) provides standardised mechanisms for deterministic Ethernet: time synchronisation (IEEE 802.1AS), scheduled traffic (IEEE 802.1Qbv), frame pre-emption (IEEE 802.1Qbu with IEEE 802.3br), and redundancy (IEEE 802.1CB).

| Aspect | PROFINET IRT | PROFINET over TSN |
| --- | --- | --- |
| Time synchronisation | PTCP | IEEE 802.1AS (gPTP) |
| Scheduling | Red/orange/green intervals, PROFINET-specific | Time-aware shaper, IEEE 802.1Qbv gate control |
| Hardware | IRT ASICs | TSN-capable switches and endpoints |
| Standard basis | PROFINET-specific | IEEE 802.1 standards, shared across protocols |
| Conformance Class | CC-C | CC-D |

[Inference] TSN aims to let several protocols share one deterministic network, while IRT is specific to PROFINET and its dedicated hardware. Migration paths and interoperability depend on product support.

### Application Profile Interaction: PROFIdrive

PROFIdrive uses IRT for **clock-synchronous motion control**.

- The controller sends setpoints (for example position or speed with DSC, Dynamic Servo Control) in each isochronous cycle.
- Drives sample encoder positions at the same instant $T_I$ and report them in the same cycle.
- Drive-to-drive data exchange (**Direct Data Exchange**, publisher/subscriber) lets one axis publish its actual position to other axes without passing through the controller [Unverified] terminology and support vary.

A typical multi-axis setup might use a 1 ms or 500 µs send clock, with all axes as members of one Sync Domain.

### Worked Example: Two-Axis Servo Application

**System**

- One IRT-capable controller (Sync Master).
- Two servo drives with integrated IRT switches, connected in a line.
- One IO station with standard RT (CC-A) connected at the end of the line.

**Configuration**

```plaintext
Sync Domain: "Motion", Sync Master: Controller
Send clock: SendClockFactor 16 (500 us)
Drive 1: RT_CLASS_3, ReductionRatio 1, data 16 bytes in / 16 bytes out
Drive 2: RT_CLASS_3, ReductionRatio 1, data 16 bytes in / 16 bytes out
IO station: RT_CLASS_1, ReductionRatio 8 (4 ms), in green interval
```

**Timing calculation**

Frame duration for a minimum frame (padded to 46-byte payload) at 100 Mbit/s: $7.04\ \mu s$. Two drives, two directions, on the controller's port:

$$T_{red} \approx 4 \cdot 7.04\ \mu s = 28.16\ \mu s$$

Guard interval for a maximum frame:

$$T_{orange} \geq 123.04\ \mu s$$

Sum of intervals reserved: about $151\ \mu s$ of $500\ \mu s$, leaving roughly $349\ \mu s$ for the green interval, where the RT_CLASS_1 stream to the IO station and any other traffic runs [Inference] simplified figures; the engineering tool computes the real values including PTCP frames and device delays.

**Pseudo-code: checking schedule fit**

```python
# Conceptual illustration only. Real schedules come from the engineering tool.
def check_irt_fit(send_clock_us, frame_count, frame_us=7.04, orange_us=123.04):
    red_us = frame_count * frame_us
    used = red_us + orange_us
    return red_us, used, send_clock_us - used

print(check_irt_fit(500.0, 4))
```

**Output**

```plaintext
(28.16, 151.2, 348.8)
```

### Diagnostics and Troubleshooting

| Symptom | Probable cause | Action |
| --- | --- | --- |
| IRT devices report synchronisation loss | Broken PTCP path, wrong Sync Master, sync boundary misconfigured | Check sync status in engineering diagnostics, verify Sync Domain settings |
| AR aborts at startup in IRT | Topology mismatch with the engineered topology, wrong cable connection | Compare LLDP neighbours with the project, correct wiring |
| Schedule cannot be calculated | Send clock too short, too many frames for the red interval | Increase the send clock or reduction ratios, reduce data volume |
| RT (green) traffic slow or lossy | Red and orange intervals occupy most of the cycle | Increase send clock, use fragmentation if available |
| IRT frames dropped | Non-IRT switch in the path | Replace with IRT-capable switch or route the path through IRT devices |
| Jitter larger than expected | Poor synchronisation, wrong delay values, isochronous task overrun | Check PTCP diagnostics, verify cable length settings, review task execution time |

**Tools**

- Engineering tool diagnostics for Sync Domain state, sync master status, and topology comparison.
- Network analysers with PROFINET and PTCP dissectors (for example Wireshark).
- Device web pages and SNMP for port and synchronisation statistics.

**Behaviour may vary** by device vendor, ASIC generation, and specification edition. Always consult device manuals, GSDML files, and PI documents.

### Common Pitfalls

- **Mixing IRT and non-IRT infrastructure:** standard switches between IRT devices break the schedule.
- **Topology deviating from the project:** RT_CLASS_3 depends on the exact interconnection defined during engineering.
- **Multiple Sync Masters or none:** each Sync Domain requires exactly one defined Sync Master.
- **Underestimating orange interval:** large non-real-time frames consume guard time and reduce green bandwidth.
- **Ignoring isochronous task time:** the controller program must complete within the isochronous cycle.
- **Wrong cable length data:** inaccurate delays can degrade synchronisation accuracy, since the schedule is derived from them.
- **Assuming IRT is needed everywhere:** RT is sufficient for many applications, and IRT adds engineering effort and hardware requirements.

### Conclusion

PROFINET IRT achieves deterministic, low-jitter communication by combining a time-synchronised network (PTCP), a cycle divided into red, orange, and green intervals, and an offline-calculated schedule executed by dedicated hardware. Isochronous mode extends this determinism into the application, aligning input sampling, program execution, and output update to the bus cycle, which is essential for multi-axis motion control with profiles such as PROFIdrive. IRT demands careful engineering of topology, Sync Domains, and timing, and it is gradually complemented by TSN-based transport in newer Conformance Classes.

**Related Topics**

- PTCP and IEEE 1588 / IEEE 802.1AS synchronisation
- PROFINET RT_CLASS_1 versus RT_CLASS_2/3 frame handling
- Sync Domains, Sync Master, and sync boundaries
- MRP and MRPD redundancy for IRT networks
- PROFIdrive clock-synchronous motion control and DSC
- Direct Data Exchange between IRT devices
- Engineering tools: topology editor and schedule calculation
- TSN: IEEE 802.1Qbv, 802.1Qbu, 802.1AS, and 802.1CB
- Network Load Classes and Conformance Class C requirements