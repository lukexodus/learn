## CIP Motion and CIP Sync


### Introduction

**CIP Motion** is an extension of the Common Industrial Protocol that lets a motion controller coordinate multiple servo drives over EtherNet/IP. It carries cyclic command and feedback data for each axis, and it relies on **CIP Sync**, the CIP mapping of **IEEE 1588 Precision Time Protocol (PTP)**, to give every node a common notion of time. Together they enable multi-axis coordinated motion (interpolation, camming, gearing) over standard Ethernet infrastructure, with the controller and drives updating on synchronized cycles rather than merely on a shared network period.

Both are specified by ODVA: CIP Motion in the CIP Networks Library, **Volume 1 (Common Industrial Protocol)** and its motion device profile, and CIP Sync in **Volume 1** and **Volume 2 (EtherNet/IP Adaptation of CIP)**. Product details and exact object attributes vary by edition and vendor.

**Refresher: Common Industrial Protocol (CIP).** CIP is an object-oriented, media-independent application protocol defining objects, services, and device profiles, with explicit (request/response) and implicit (cyclic producer/consumer) messaging.

**Refresher: IEEE 1588 PTP.** PTP is a protocol that synchronizes clocks across a network using timestamped Sync, Follow_Up, Delay_Req, and Delay_Resp messages exchanged between a grandmaster clock and slave clocks, achieving sub-microsecond accuracy when hardware timestamping is used.

**Refresher: Implicit I/O connections.** Cyclic connected UDP datagrams (port 2222) exchanged on a producer/consumer basis, with a Requested Packet Interval (RPI) governing update rate and no acknowledgment or retransmission.

### Key Points

- **CIP Sync** provides a **distributed system time** using IEEE 1588 (PTPv2 in current editions) so all devices share a common clock
- **CIP Motion** uses **time-stamped, connected implicit messages** with a **controller update period** and a **drive-side interpolation** model
- Motion devices use the **Motion Axis Object (Class 0x42)** and related objects to model axes
- Devices typically **extrapolate or interpolate** between updates using time stamps, so drive-level control loops run faster than the network update rate
- Synchronization accuracy on the order of **hundreds of nanoseconds to microseconds** is achievable with hardware timestamping and PTP-aware infrastructure [Inference: depends on device hardware and network design]
- **Transparent clocks** and **boundary clocks** in switches reduce the delay variation introduced by network infrastructure
- Standard traffic can share the network, but motion connections should be prioritized with QoS
- Both protocols are soft-real-time on their own; determinism comes from time synchronization, prioritization, and network design rather than a dedicated MAC

### Architecture

```mermaid
flowchart TB
    subgraph TIME["CIP Sync - System Time"]
        GM["PTP Grandmaster Clock"]
        BC["Boundary / Transparent Clock Switches"]
        SL["Slave Clocks in Controller and Drives"]
        GM --> BC --> SL
    end
    subgraph MOTION["CIP Motion - Cyclic Control"]
        MC["Motion Controller"]
        D1["Drive Axis 1"]
        D2["Drive Axis 2"]
        D3["Drive Axis 3"]
        MC -- "Command data + time stamp" --> D1
        MC -- "Command data + time stamp" --> D2
        MC -- "Command data + time stamp" --> D3
        D1 -- "Feedback + time stamp" --> MC
        D2 -- "Feedback + time stamp" --> MC
        D3 -- "Feedback + time stamp" --> MC
    end
    TIME -. "Common time base" .-> MOTION
```

| Layer | Role |
| --- | --- |
| Motion application | Motion planner, camming, gearing, coordinated moves |
| CIP Motion | Connection format, axis data structures, time-stamped update cycles |
| CIP Sync | Distributed clock via IEEE 1588 |
| EtherNet/IP transport | UDP unicast/multicast, QoS, switches |

### CIP Sync

#### PTP Fundamentals as Used by CIP Sync

CIP Sync maps IEEE 1588 onto EtherNet/IP devices through the **Time Sync Object (Class 0x43)**. Current CIP Sync uses **PTPv2** (IEEE 1588-2008). PTP messages travel over UDP/IPv4 multicast.

| PTP Message | UDP Port | Purpose |
| --- | --- | --- |
| Sync | 319 (event) | Carries the master's transmit time (or an approximation, with a Follow_Up in two-step mode) |
| Follow_Up | 320 (general) | Delivers the precise Sync transmit timestamp in two-step operation |
| Delay_Req | 319 (event) | Slave-initiated message used to measure path delay (end-to-end mechanism) |
| Delay_Resp | 320 (general) | Master's reply carrying the Delay_Req receive time |
| Announce | 320 (general) | Advertises clock quality for Best Master Clock selection |
| Pdelay_Req / Pdelay_Resp | 319 (event) | Peer-to-peer delay measurement between adjacent nodes |

Standard PTP multicast address for the default domain is 224.0.1.129 (primary). Event messages (Sync, Delay_Req, Pdelay) are timestamped at the hardware level to achieve high accuracy.

#### Offset and Delay Computation

With the end-to-end delay mechanism, four timestamps are recorded: $t_1$ (master sends Sync), $t_2$ (slave receives Sync), $t_3$ (slave sends Delay_Req), and $t_4$ (master receives Delay_Req).

$$\text{Mean path delay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$



$$\text{Offset from master} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}$$

These expressions assume a symmetric path, so asymmetry between the forward and reverse delays becomes a direct source of error.

**Worked example.** Let $t_1 = 1000\ \mu s$, $t_2 = 1012\ \mu s$, $t_3 = 1030\ \mu s$, $t_4 = 1038\ \mu s$:

$$\text{Delay} = \frac{12 + 8}{2} = 10\ \mu s$$



$$\text{Offset} = \frac{12 - 8}{2} = 2\ \mu s$$

The slave clock is ahead of the master by 2 µs and corrects its clock accordingly (by adjusting frequency and phase).

```mermaid
sequenceDiagram
    participant M as Master Clock
    participant S as Slave Clock
    M->>S: Sync (t1)
    M->>S: Follow_Up (precise t1)
    Note over S: Records t2 on receipt
    S->>M: Delay_Req (t3)
    Note over M: Records t4 on receipt
    M-->>S: Delay_Resp (t4)
    Note over S: Computes delay and offset, adjusts clock
```

#### Best Master Clock (BMCA)

Clocks exchange **Announce** messages containing quality attributes, and the **Best Master Clock Algorithm** selects the grandmaster. Comparison proceeds through these data set fields in order:

| Order | Attribute | Notes |
| --- | --- | --- |
| 1 | Priority1 | Administratively configured; lower wins |
| 2 | Clock Class | Traceability of the time source |
| 3 | Clock Accuracy | Estimated accuracy |
| 4 | Offset Scaled Log Variance | Stability |
| 5 | Priority2 | Secondary administrative priority |
| 6 | Clock Identity | Tie-break, typically derived from the MAC address |

In a CIP Sync network, the grandmaster is often the controller or a dedicated time source such as a GPS-disciplined clock. Setting Priority1 explicitly avoids unintended grandmaster changes.

#### Clock Types in the Network

| Clock Type | Function | Effect on Accuracy |
| --- | --- | --- |
| Ordinary clock | An endpoint that is either master or slave | Terminates PTP |
| Boundary clock | Terminates PTP on each port and re-generates it downstream | Isolates queuing delay per segment |
| End-to-end transparent clock | Measures residence time in the switch and corrects the Sync/Follow_Up correction field | Removes switch queuing delay from the measurement |
| Peer-to-peer transparent clock | Measures link delay to its neighbor and also corrects residence time | Faster reconvergence after topology change |

Without a boundary or transparent clock, switch queuing delay adds jitter to PTP messages and degrades synchronization. Many CIP Sync deployments use switches with PTP support, though a very small system with lightly loaded links may work without it, at reduced accuracy [Inference: depends on traffic load and switch behavior].

#### CIP Sync Time Representation

CIP Sync devices expose time through the Time Sync Object using a 64-bit nanosecond value.

| Element | Description |
| --- | --- |
| System Time | 64-bit count of nanoseconds since the PTP epoch (1 January 1970 TAI-based) |
| Offset from master | Current measured offset, in nanoseconds |
| PTP Enable | Enables or disables synchronization on the device |
| Is Synchronized | Indicates whether the device is locked to a master |
| Grandmaster clock attributes | Class, accuracy, and identity of the current master |

Time-stamped events (such as input latching or output scheduling) use this value. A related feature, **scheduled outputs**, lets a controller tell an output device to change state at a specific system time, giving coordinated actuation across nodes.

### CIP Motion

#### Motion Model

In a CIP Motion system the controller runs the motion planner and position loop, and drives run the servo loops:

| Layer | Typical Update Rate | Location |
| --- | --- | --- |
| Current (torque) loop | 10s of µs | Drive |
| Velocity loop | 100s of µs | Drive |
| Position loop | Sometimes drive, sometimes controller | Drive or controller, by configuration |
| Motion planner | Controller update period | Controller |
| CIP Motion connection update | 0.5 ms to several ms | Network |

Because the network update period is longer than the drive's inner loops, the drive **interpolates** between received command points using the controller's time stamps.

#### Control Modes

| Mode | Description |
| --- | --- |
| Position control | Controller sends position commands; drive closes loops locally |
| Velocity control | Controller sends velocity commands |
| Torque control | Controller sends torque or current references |
| Feedback-only | Drive reports feedback without control (a "feedback axis") |

#### Controller Update Period and Timing Model

The controller defines the **Controller Update Period (CUP)**, the base cycle at which motion data is generated, and each drive works on a related **Drive Update Period**. Connections have an RPI that is a submultiple or multiple of the CUP in supported configurations.

Timing of the cycle proceeds roughly as follows:

1. The controller computes new command data for a future update, and stamps it with the time at which it should take effect.
2. The command connection is sent to each drive before the required time, leaving time for network transit.
3. Each drive receives the command, then applies it at the stamped system time, interpolating between points.
4. Drives sample feedback at a synchronized instant, and return it, time-stamped, on the feedback connection.
5. The controller uses the feedback in the next cycle, potentially compensating for known delays.

$$T_{transit} + T_{jitter,max} < T_{lead}$$

The condition states that commands must arrive earlier than the moment they take effect, with margin for jitter. The lead time (often expressed in update periods) is a configured or derived parameter, and the exact terms are defined in the specification and vendor documentation [Inference: parameter names vary across products].

```mermaid
sequenceDiagram
    participant C as Controller
    participant D as Drive
    Note over C,D: Both share CIP Sync system time
    C->>D: Command update N (time-stamped, effective at T+lead)
    D->>D: Interpolate between update N-1 and N at its local loop rate
    D->>C: Feedback update N (sampled at synchronized instant)
    C->>C: Use feedback in planning update N+1
```

#### Connection Structure

CIP Motion uses connected implicit messaging, generally with one **controller-to-drive (C→D)** and one **drive-to-controller (D→C)** connection per axis, opened with Forward_Open by the controller.

| Item | C→D Connection | D→C Connection |
| --- | --- | --- |
| Content | Command data, control mode, mode/status requests | Feedback data, status, faults |
| Direction | Originator to target | Target to originator |
| Time stamp | Yes; used for update scheduling | Yes; used to align feedback |
| Trigger | Cyclic | Cyclic |
| Transport | UDP, Class 1 | UDP, Class 1 |

The connection data is organized into a **header** (with update ID, time stamp, and status fields) followed by **cyclic data blocks** whose content is selected by the axis configuration, plus optional **event** and **service** channels for non-cyclic requests (such as get/set attribute or event handling).

| Channel | Purpose |
| --- | --- |
| Cyclic channel | Command and feedback values each update |
| Event channel | Time-stamped event notifications (for example, registration inputs, homing markers) |
| Service channel | Piggybacked CIP explicit services (such as attribute access) without a separate TCP session |

The exact header fields and bit layout are defined in the CIP Motion specification, and implementations differ in the optional data blocks they support [Inference: consult the ODVA specification and the device documentation for byte-level detail].

#### Axis Object and Device Profile

The **Motion Axis Object (Class 0x42)** models a servo axis. Attributes and services cover:

| Category | Examples |
| --- | --- |
| Configuration | Motor and feedback types, loop gains, limits, scaling |
| Commands | Position, velocity, and torque commands; enable and disable |
| Status | Axis state, fault bits, actual position and velocity |
| Events | Registration and home events with time stamps |
| Services | Start/stop, homing, fault reset, tuning services |

The axis follows a state model (for example, **Stopped/Disabled**, **Starting**, **Running**, **Stopping**, **Faulted**) that governs which commands are accepted. Exact state names and transitions vary by profile and vendor.

#### Motion Planning Features

Depending on the controller, the following are available on top of the CIP Motion connection:

| Feature | Description |
| --- | --- |
| Coordinated (interpolated) motion | Linear or circular interpolation among several axes |
| Electronic gearing | Slave axis follows a master axis at a ratio |
| Electronic camming | Slave position follows a profile as a function of a master position |
| Registration | Position capture at the moment of an input event, using time-stamped latching |
| Master axes as virtual or feedback axes | A reference axis derived from a feedback device or generated internally |

### Time Synchronization and Motion Together

CIP Motion depends on a shared time base for three reasons:

1. **Coordinated updates.** Multiple drives must apply commands at the same instant despite different network delays.
2. **Feedback alignment.** Position samples from different axes must correspond to the same moment for accurate coordinated control.
3. **Event time stamping.** Registration events need timestamps to compute positions between updates.

The timing relationship can be summarized as:

$$\text{Skew}_{max} \approx |\Delta_{clock}| + \Delta_{apply}$$

where $\Delta_{clock}$ is the residual clock offset between two devices and $\Delta_{apply}$ is the variation in the point at which each drive applies the update. The skew must be small relative to the update period so that coordinated axes remain aligned.

**Worked example.** With a controller update period of 2 ms and a residual clock offset of 1 µs, the offset amounts to 0.05% of the period. Even a 10 µs offset stays at 0.5%, so clock accuracy is rarely the limiting factor; network jitter and lead-time margin usually matter more.

### Network Design Requirements

| Requirement | Rationale |
| --- | --- |
| Full-duplex switched Ethernet, 100 Mbit/s or 1 Gbit/s | Removes collisions; leaves bandwidth headroom |
| PTP-aware switches (transparent or boundary clocks) | Removes queuing variation from time synchronization |
| DSCP and 802.1p prioritization of motion and PTP traffic | Reduces jitter |
| Managed switches with IGMP snooping and a querier | Contains multicast and PTP traffic where multicast is used |
| Limited hop count for motion traffic | Reduces accumulated delay and jitter |
| Linear or ring topologies with care | Embedded-switch daisy chains add per-hop delay; DLR recovery must fit motion timeouts |
| Avoiding large bursts of explicit or bulk traffic on motion links | Prevents queueing delays |
| Verified drive and controller firmware compatibility | Timing behavior depends on implementation |

Recommended DSCP values from the CIP QoS Object are typically Scheduled (47) or High (43) for motion, with PTP event messages marked at high priority. Verify device defaults and switch configuration.

**Bandwidth estimation.** A motion connection carrying 60 bytes of payload each direction at a 2 ms update period, with roughly 60 bytes of protocol overhead:

$$\text{Bandwidth per direction} \approx \frac{8 \times (60 + 60 + 20)}{0.002} = 560{,}000\ \text{bit/s}$$

For 16 axes in both directions this totals about 17.9 Mbit/s, which is significant on a 100 Mbit/s link and motivates gigabit uplinks or fewer axes per segment. Actual payload sizes vary by axis configuration.

### Example

**Example: Estimating motion network load and synchronization margin**

The following Python sketch models bandwidth and jitter margin for a set of axes. It illustrates the arithmetic and does not implement the protocol.

```python
def motion_bandwidth_bps(axes, payload_bytes, overhead_bytes, period_s):
    frame = payload_bytes + overhead_bytes + 20   # +20: preamble and inter-frame gap
    per_direction = 8 * frame / period_s
    return per_direction * axes * 2               # C->D and D->C

def lead_time_margin_us(update_period_us, lead_periods, transit_us, jitter_us):
    lead = update_period_us * lead_periods
    return lead - (transit_us + jitter_us)

axes = 16
bps = motion_bandwidth_bps(axes, payload_bytes=60, overhead_bytes=60, period_s=0.002)
print(f"Aggregate motion load: {bps/1e6:.1f} Mbit/s")

margin = lead_time_margin_us(update_period_us=2000, lead_periods=2, transit_us=150, jitter_us=100)
print(f"Lead-time margin: {margin} us")
print("OK" if margin > 0 else "Command may arrive late")

def ptp_offset_delay(t1, t2, t3, t4):
    delay = ((t2 - t1) + (t4 - t3)) / 2
    offset = ((t2 - t1) - (t4 - t3)) / 2
    return delay, offset

print(ptp_offset_delay(1000, 1012, 1030, 1038))
```

**Output**

```plaintext
Aggregate motion load: 17.9 Mbit/s
Lead-time margin: 3750 us
OK
(10.0, 2.0)
```

Results are illustrative. The lead-time model is a simplified illustration; real systems use manufacturer-defined connection timing and diagnostics.

**Example: Reading Time Sync state with pycomm3**

```python
from pycomm3 import CIPDriver, Services

TIME_SYNC_CLASS = 0x43

def read_attr(drv, attr):
    r = drv.generic_message(
        service=Services.get_attribute_single,
        class_code=TIME_SYNC_CLASS,
        instance=1,
        attribute=attr,
        connected=False,
        unconnected_send=False,
        route_path=False,
        data_type=None,
    )
    if r.error:
        raise RuntimeError(r.error)
    return r.value

with CIPDriver("192.168.1.40") as drv:
    print("PTP Enable raw:", read_attr(drv, 1))
    print("Is Synchronized raw:", read_attr(drv, 2))
```

**Output**

```plaintext
PTP Enable raw: b'\x01'
Is Synchronized raw: b'\x01'
```

Attribute numbers and value encodings are illustrative and should be verified against the Time Sync Object definition and the device documentation [Unverified: attribute numbering varies by edition and vendor].

### Commissioning Workflow

1. Plan the topology, and place PTP-capable switches in the motion path.
2. Set a deterministic grandmaster by configuring Priority1 (for example, on the controller or a dedicated time source).
3. Enable CIP Sync on the controller and all drives and confirm each reports synchronized status.
4. Configure the controller update period and axis parameters in the engineering tool.
5. Download the configuration and let the controller open the C→D and D→C connections for each axis.
6. Verify connection status, update counters, and the absence of late or lost updates.
7. Check QoS markings and confirm motion traffic is prioritized.
8. Perform tuning and motion tests, then measure behavior under peak network load.

### Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| Axis faults with "connection update fault" or "late update" | Network jitter, congestion, or lead time too small | Increase update period; apply QoS; reduce hops; reduce non-motion traffic |
| Devices report not synchronized | No PTP master, PTP blocked by a switch, or mismatched domain | Verify grandmaster, multicast handling, and domain number |
| Grandmaster changes unexpectedly | Priority1 not set; another clock with better quality on the network | Set explicit priorities; isolate rogue clocks |
| Large or drifting clock offset | Switch without PTP support; asymmetric path | Use transparent or boundary clocks; check path symmetry |
| Motion coordination jitter between axes | Clock offset or different update periods across drives | Confirm sync status; align update periods |
| Sync lost after a topology change | Ring reconfiguration or PTP reconvergence | Verify DLR recovery time; consider peer-to-peer transparent clocks |
| Connection fails to open | Unsupported update period or axis configuration mismatch | Choose a supported period; align EDS and firmware versions |
| Intermittent faults during large file transfers | Bulk traffic sharing the link | Prioritize motion and PTP; segment or rate-limit bulk traffic |

Wireshark filters: `ptp` for PTP messages, `udp.port == 319 || udp.port == 320` for PTP UDP traffic, and `udp.port == 2222` for CIP implicit I/O including motion connections. Field names vary by Wireshark version.

### Security and Reliability Considerations

- PTP messages are **unauthenticated** in standard deployments, so a rogue device can advertise a superior clock and take over as grandmaster, disturbing time-dependent applications
- CIP Motion data is unauthenticated and unencrypted unless **CIP Security** is applied; the added processing may limit achievable update rates on constrained hardware [Inference: impact depends on device implementation]
- Restrict which ports and devices may participate in PTP using switch features such as PTP boundary settings, port security, or ACLs
- Monitor grandmaster identity and synchronization status, and alarm on changes
- Safety functions are not built on CIP Motion or CIP Sync; safe motion functions (such as safe torque off or safely limited speed) use **CIP Safety** with its own error detection and timing rules
- Track firmware versions on drives and controllers, since timing behavior and supported features change between releases

### Comparison with Other Industrial Motion Networks

| Feature | CIP Motion / CIP Sync | EtherCAT | PROFINET IRT | SERCOS III |
| --- | --- | --- | --- | --- |
| Time synchronization | IEEE 1588 PTP | Distributed clocks | IRT synchronization | Master sync telegram |
| Special hardware | Hardware timestamping support | EtherCAT slave controller | IRT-capable ASIC | SERCOS-capable hardware |
| Standard Ethernet infrastructure | Yes (PTP-aware switches recommended) | Restricted topology, dedicated master | IRT-capable switches | Dedicated cyclic channel |
| Typical cycle times | Sub-millisecond to milliseconds | 100 µs and below possible | Sub-millisecond | Sub-millisecond |
| Coexistence with standard traffic | Native, using QoS | Via a mailbox or a switch port | Reserved time slots | Non-real-time channel |

Figures are typical and vary by product and configuration.

### Conclusion

CIP Sync supplies EtherNet/IP with a network-wide IEEE 1588 time base, and CIP Motion uses that time base to time-stamp commands and feedback so multiple drives can interpolate and act in coordination over standard Ethernet. Achieving reliable motion depends on a well-chosen update period, PTP-aware and prioritized network infrastructure, a deliberately configured grandmaster clock, and monitoring of synchronization and update health. Safety-related motion functions remain the domain of CIP Safety, and cybersecurity needs separate treatment through segmentation and CIP Security where supported.

### Related Topics

- Time Sync Object attributes and PTP configuration
- IEEE 1588 PTPv2, boundary clocks, and transparent clocks
- Motion Axis Object and CIP Motion device profiles
- Controller update period and connection RPI selection
- Scheduled outputs and time-stamped inputs
- Electronic gearing, camming, and coordinated motion
- QoS and DSCP configuration for motion traffic
- Device Level Ring behavior in motion systems
- CIP Safety for safe motion functions
- CIP Security and protecting PTP and motion traffic