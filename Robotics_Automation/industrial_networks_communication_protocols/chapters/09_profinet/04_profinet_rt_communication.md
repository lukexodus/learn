## PROFINET RT Communication


### Overview

PROFINET RT (Real-Time) is the soft real-time communication class of PROFINET IO. It carries cyclic process data and acyclic alarms directly on Ethernet Layer 2, bypassing the TCP/IP stack, and relies on IEEE 802.1Q VLAN priority tagging so that standard Ethernet switches forward time-critical frames ahead of ordinary IT traffic. RT is defined in IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI). Within PROFINET terminology it corresponds to **RT_CLASS_1** (unsynchronised RT). Isochronous real time (IRT, RT_CLASS_2/3) is a separate mechanism with hardware scheduling.

**Key Points**

- RT frames use Ethertype `0x8892` and a **Frame ID** that identifies the data stream, with no IP or UDP header in the cyclic path.
- Frames are marked with a VLAN tag (IEEE 802.1Q) whose priority is typically 6 for cyclic RT data.
- Determinism is statistical: it depends on switch queuing, network load, and topology, and not on global time scheduling.
- Typical update times range from about 250 µs (device-dependent) to several hundred ms; common industrial settings are 1 ms to 32 ms [Unverified] achievable minimums depend on controller and device hardware.
- Both directions (controller to device, device to controller) are independent provider/consumer streams within one Application Relationship.

### Position in the Protocol Stack

```mermaid
flowchart TD
    A[Application: IO data objects, IOPS/IOCS, alarms] --> B[PROFINET RT: Frame ID, cycle counter, data status]
    A --> C[DCE/RPC over UDP/IP: connect, control, record data]
    B --> D[Ethernet Layer 2 with 802.1Q VLAN tag, Ethertype 0x8892]
    C --> E[UDP/IP] --> D
    D --> F[Physical: 100BASE-TX, 1000BASE-T, fiber]
```

RT separates traffic into three logical channels on one wire:

| Channel | Transport | Content |
| --- | --- | --- |
| **Cyclic RT** | Layer 2, Ethertype `0x8892`, VLAN priority (typically 6) | Input and output IO data |
| **Acyclic RT (alarms)** | Layer 2, Ethertype `0x8892`, VLAN priority (typically 5) [Unverified] priority values are configurable in some implementations | Alarm high/low priority frames |
| **Non-real-time** | UDP/IP, TCP/IP | Connection setup (DCE/RPC), record data, SNMP, web services |

### RT Frame Structure

An RT cyclic frame is a standard Ethernet frame with a VLAN tag and a compact PROFINET payload.

| Field | Size | Description |
| --- | --- | --- |
| Preamble and SFD | 8 bytes | Ethernet synchronisation (not part of the frame proper) |
| Destination MAC | 6 bytes | Unicast address of the consumer, or a multicast address for multicast CRs |
| Source MAC | 6 bytes | Address of the provider |
| VLAN tag | 4 bytes | TPID `0x8100`, priority bits (PCP), VLAN ID |
| Ethertype | 2 bytes | `0x8892` (PROFINET) |
| **Frame ID** | 2 bytes | Identifies the RT class and the specific data stream |
| **Cyclic data** | 40 to 1440 bytes | IO data objects and status bytes (IOPS/IOCS) for the submodules of the CR |
| **Cycle Counter** | 2 bytes | Time stamp in units of 31.25 µs, wrapping; used by the consumer to detect stale or duplicated frames |
| **Data Status** | 1 byte | Provider state information (see below) |
| **Transfer Status** | 1 byte | Reserved for extended status, normally 0 |
| FCS | 4 bytes | Ethernet frame check sequence |

The minimum Ethernet payload is 46 bytes, so the cyclic data area is at least 40 bytes: shorter data is padded. The frame ID, cycle counter, data status, and transfer status account for the remaining 6 bytes of the 46-byte minimum.

#### Frame ID Ranges

The Frame ID selects the frame's class and function. Commonly cited ranges:

| Frame ID range | Use |
| --- | --- |
| `0x0100` to `0x7FFF` | Reserved or special purpose (for example PTCP synchronisation frames use ranges around `0x0080` to `0x00FF`) [Unverified] exact allocations should be confirmed in the specification |
| `0xC000` to `0xFBFF` | **RT_CLASS_1** cyclic data |
| `0xFC00` to `0xFCFF` | Alarm frames (high priority `0xFC01`, low priority `0xFE01`) [Unverified] |
| `0xFE00` to `0xFEFF` | DCP and related discovery frames (for example `0xFEFE` Identify multicast, `0xFEFF` Identify response) |
| `0xFF00` to `0xFFFF` | Reserved, fragmentation, and other special frames |

[Unverified] The ranges above are summarised from common documentation and may differ between specification editions. Frame IDs for cyclic streams are assigned by the controller or the engineering tool during connection setup and are returned in the Connect response for the device's provider frame.

#### Data Status Byte

The Data Status byte communicates the provider's state alongside each frame.

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | State | Primary (1) or backup (0) AR, relevant for redundancy |
| 1 | Redundancy | Redundancy indicator |
| 2 | Data Valid | 1 if the data of the frame is valid |
| 3 | Reserved |  |
| 4 | Provider State | 1 = provider in RUN, 0 = provider in STOP |
| 5 | Station Problem Indicator | 0 = problem present (normal state is 1) |
| 6 to 7 | Reserved |  |

[Unverified] Bit assignments are given in the commonly documented layout; verify against the specification edition in use.

### IO Data Object Layout

Within the cyclic data area, the content of each submodule is placed at a fixed offset determined at connection setup.

- For each submodule: **IO data** followed by an **IOPS** (provider status) byte, and for the opposite direction an **IOCS** (consumer status) byte.
- Offsets are fixed by the **IOCRBlockReq** in the Connect request, which lists the IO Data Objects and IOCS entries with their positions (frame offsets).
- No addressing information is transmitted in the cyclic frame. The receiver interprets bytes purely by position.

**Example**

Assume a device with slot 1 (2-byte input submodule) and slot 2 (4-byte output submodule).

Device-to-controller frame:

| Offset | Content |
| --- | --- |
| 0 | Input data slot 1 (2 bytes) |
| 2 | IOPS slot 1 (1 byte) |
| 3 | IOCS for slot 2 outputs (1 byte) |

Data length used: $2 + 1 + 1 = 4$ bytes, padded to 40 bytes to meet the Ethernet minimum.

### Timing Parameters

#### Send Clock and Reduction Ratio

The basic time base is the **send clock**, defined in multiples of 31.25 µs:

$$T_{send} = \text{SendClockFactor} \cdot 31.25\ \mu s$$

Each IO CR runs at an integer multiple of the send clock, given by the **reduction ratio**:

$$T_{update} = T_{send} \cdot \text{ReductionRatio}$$

For RT, common send clocks are 1 ms ($\text{SendClockFactor} = 32$). Reduction ratios follow powers of two in many implementations (1, 2, 4, 8, ... up to 512) [Unverified] permissible values are listed in the device GSDML file.

**Example**

SendClockFactor $= 32$ gives $T_{send} = 1\ ms$. With ReductionRatio $= 16$:

$$T_{update} = 1\ ms \cdot 16 = 16\ ms$$

#### Phase

The **Phase** parameter shifts when, within the reduction ratio, a CR's frames are sent. This spreads the traffic of many devices across cycles and reduces peak load. With ReductionRatio $= 4$, phases 1 to 4 place the frame in the first through fourth send cycle of each update interval.

#### Data Hold Factor and Watchdog

The consumer supervises the provider using the **DataHoldFactor**:

$$T_{watchdog} = \text{DataHoldFactor} \cdot T_{update}$$

**Example:** $T_{update} = 4\ ms$ and $\text{DataHoldFactor} = 3$ give:

$$T_{watchdog} = 3 \cdot 4\ ms = 12\ ms$$

If no valid frame arrives within this time, the consumer declares a communication fault, marks inputs bad, and aborts the AR. Outputs on the device move to their configured substitute or safe state.

#### Cycle Counter Use

The consumer compares the **Cycle Counter** of arriving frames with its expectation:

- A counter that has not advanced indicates a duplicate or stale frame, and the frame is discarded.
- A large jump indicates lost frames.

The counter unit is 31.25 µs, so a 16-bit counter wraps after:

$$T_{wrap} = 65536 \cdot 31.25\ \mu s = 2.048\ s$$

### Cyclic Exchange Sequence

```mermaid
sequenceDiagram
    participant C as IO-Controller (provider of outputs)
    participant D as IO-Device (provider of inputs)
    Note over C,D: Send clock tick (for example every 1 ms)
    C->>D: RT frame, Frame ID out, output data, IOPS, IOCS, cycle counter
    D->>C: RT frame, Frame ID in, input data, IOPS, IOCS, cycle counter
    Note over C,D: Repeats every T_update. Each side runs its own watchdog
```

Both frames are sent independently. Neither frame is a response to the other. Each side is simultaneously a provider and a consumer, and the provider sends without waiting for a request.

### Quality of Service and Network Behaviour

#### VLAN Priority

RT frames carry a VLAN tag with a priority code point (PCP). Switches map the PCP to egress queues, and strict-priority scheduling lets RT frames pass ahead of lower-priority traffic.

| PCP | Typical use |
| --- | --- |
| 6 | Cyclic RT data |
| 5 | Alarms [Unverified] |
| 0 to 4 | Non-real-time traffic, DCE/RPC, IT services |

Because a frame already being transmitted cannot be interrupted (unless frame pre-emption per IEEE 802.1Qbu is in use, which is not part of RT_CLASS_1), a high-priority frame can wait for one maximum-size low-priority frame at each hop.

#### Per-Hop Delay Estimate

The worst-case additional wait behind a maximum-size Ethernet frame (1518 bytes plus preamble and interframe gap, 1538 bytes on the wire) on a 100 Mbit/s link is:

$$T_{block} = \frac{1538 \cdot 8\ \text{bits}}{100 \cdot 10^{6}\ \text{bit/s}} = 123.04\ \mu s$$

Each store-and-forward switch hop adds this possible blocking plus its forwarding latency. For a line topology with $n$ hops, jitter can accumulate roughly with $n$, which is why RT jitter grows with topology depth and background load [Inference].

#### Network Load Estimate

For a frame with 40 bytes of data area on the wire (8 preamble, 14 header, 4 VLAN tag, 46 payload, 4 FCS, 12 interframe gap = 88 bytes):

$$L_{frame} = 88 \cdot 8 = 704\ \text{bits}$$

At an update time of 1 ms, one stream loads a 100 Mbit/s link by:

$$\text{Load} = \frac{704\ \text{bits}}{1\ ms} = 704\ \text{kbit/s} \approx 0.7\ \%$$

For a device with two streams (input and output) and $N$ devices sharing a controller link, multiply accordingly:

$$\text{Load}_{controller\ link} \approx N \cdot 2 \cdot 0.7\ \%$$

so 30 devices at 1 ms with minimum frames already load the controller uplink by roughly 42 % in a single direction of aggregate traffic [Inference] since the outputs travel from the controller and the inputs toward it, each direction carries about 21 %.

### Multicast and Special Communication Relationships

| Type | Description |
| --- | --- |
| **Unicast CR** | Standard point-to-point stream between one provider and one consumer |
| **Multicast CR** | One provider, several consumers, used for shared input and some redundancy configurations |
| **Shared Input** | Multiple controllers read the same input data of a device |
| **Fast Start-Up (FSU)** | Optimised connection establishment for devices that support it, reducing startup times to a few hundred ms [Unverified] device dependent |

### Alarms in RT

Alarms travel through the **Alarm CR** as acyclic RT frames with their own Frame IDs and priorities.

- **Alarm High priority:** used for critical alarms such as diagnosis, plug, and pull.
- **Alarm Low priority:** less time-critical alarms.
- Alarms use a protocol layer (ALPMI/ALPMR) with acknowledgement and retransmission, since Layer 2 delivery is not guaranteed.

```mermaid
sequenceDiagram
    participant D as IO-Device
    participant C as IO-Controller
    D->>C: Alarm Notification (Alarm CR, high priority)
    C-->>D: Alarm ACK (transport level)
    C->>D: Read Record (diagnosis details, via RPC)
    D-->>C: Record data
    C-->>D: Alarm ACK (application level)
```

### Connection Setup and RT Parameters

RT parameters are negotiated in the DCE/RPC **Connect** request (which runs over UDP/IP, outside the RT channel).

| Block in Connect | RT-relevant content |
| --- | --- |
| **IOCRBlockReq** | IO CR type (input, output, multicast), RT class, Frame ID, send clock factor, reduction ratio, phase, data hold factor, data length, IO data object and IOCS offsets |
| **AlarmCRBlockReq** | Alarm CR type, VLAN priorities, RTA timeout factor, retries |
| **ExpectedSubmoduleBlockReq** | Modules and submodules with data descriptions |

The device returns its own Frame ID for its provider stream in the **IOCRBlockRes**.

### Configuration Example (Conceptual)

```plaintext
Controller configuration for device "io-station-01":
  IO CR (output): SendClockFactor 32, ReductionRatio 4, Phase 1, DataHoldFactor 3
  IO CR (input) : SendClockFactor 32, ReductionRatio 4, Phase 1, DataHoldFactor 3
  Resulting update time: 4 ms, watchdog: 12 ms
```

**Pseudo-code: computing timing values**

```python
# Conceptual illustration only.
def rt_timing(send_clock_factor, reduction_ratio, data_hold_factor):
    t_send_us = send_clock_factor * 31.25
    t_update_us = t_send_us * reduction_ratio
    t_watchdog_us = t_update_us * data_hold_factor
    return t_send_us, t_update_us, t_watchdog_us

print(rt_timing(32, 4, 3))
```

**Output**

```plaintext
(1000.0, 4000.0, 12000.0)
```

### RT versus IRT

| Aspect | RT (RT_CLASS_1) | IRT (RT_CLASS_2/3) |
| --- | --- | --- |
| Scheduling | Priority-based, no global schedule | Time-scheduled, reserved bandwidth in the red interval |
| Synchronisation | Not required | PTCP clock synchronisation |
| Switch hardware | Standard managed or unmanaged switches with VLAN priority | Specialised ASICs in devices and switches |
| Typical cycle | 1 ms and above (device dependent) | Down to about 250 µs |
| Jitter | Dependent on load and topology | Typically below 1 µs [Unverified] |
| Conformance Class | CC-A and CC-B | CC-C |

[Inference] For the majority of discrete and process automation tasks, RT is adequate. IRT is chosen where multi-axis motion requires synchronised sampling and output.

### Design Guidelines

- **Choose update times based on need:** use the largest update time the process allows, and stagger phases across devices.
- **Keep the RT load low:** engineering guidance from PI (Network Load Classes) recommends limiting the share of bandwidth used by RT traffic so that non-real-time traffic is not starved [Unverified] specific percentages depend on the guideline edition.
- **Use switches with strict-priority queuing** and VLAN priority support, and avoid unmanaged switches in demanding networks.
- **Limit topology depth:** long line topologies add store-and-forward delay and jitter at each hop.
- **Set the data hold factor with margin:** a value of 3 is common, and a higher value tolerates bursts at the price of slower fault detection.
- **Separate the automation network** from office IT networks, and control traffic at the boundary (firewall or router).
- **Avoid broadcast storms:** loops without a redundancy protocol (for example MRP) can flood the network and disable RT communication.

### Diagnostics and Troubleshooting

| Symptom | Probable cause | Action |
| --- | --- | --- |
| Device drops out sporadically | Watchdog too tight, network overload, cable or connector fault | Increase DataHoldFactor, check load and physical layer |
| Cycle counter irregularities | Lost or delayed frames, congested switch queue | Capture traffic, check switch queues and priorities |
| AR aborts after startup | Unit failed to receive frames within watchdog | Verify Frame IDs, VLAN handling, and firewall or switch filtering of Ethertype `0x8892` |
| High jitter | Large frames or bulk IT traffic on the same path | Apply QoS, limit non-real-time traffic, reduce topology depth |
| No cyclic data but device found by DCP | Switch drops VLAN-tagged frames or blocks the Ethertype | Reconfigure switch ports for tagged frames |

**Tools**

- **Protocol analysers** such as Wireshark with the PROFINET dissector show Frame IDs, cycle counters, data status, and IOPS/IOCS.
- **Controller and device diagnostics** show the AR state, module differences, and alarm history.
- **Managed switch statistics** show queue drops, port errors, and load.

**Behaviour may vary** by device implementation, switch model, and specification edition. Consult device manuals, GSDML files, and PI documents.

### Conclusion

PROFINET RT delivers cyclic process data over standard Ethernet by placing compact, position-coded frames directly on Layer 2 with VLAN priority, avoiding the IP stack. Timing is defined by the send clock, reduction ratio, phase, and data hold factor, while the cycle counter and data status byte let consumers detect stale data and provider state. Alarms use the same Layer 2 transport with acknowledgement. RT provides statistical determinism suitable for most automation tasks, and its performance depends on network load, topology, and switch quality. Applications needing synchronised, sub-millisecond behaviour use IRT or TSN-based transport.

**Related Topics**

- PROFINET IRT and PTCP synchronisation
- Frame ID allocation and RT class definitions
- PROFINET alarms: ALPMI/ALPMR protocol
- Network Load Classes and bandwidth planning
- VLAN tagging and QoS configuration on industrial switches
- Fast Start-Up (FSU) and connection establishment
- Wireshark analysis of PROFINET traffic
- PROFINET over TSN (IEEE 802.1 standards)
- MRP and redundancy behaviour in RT networks