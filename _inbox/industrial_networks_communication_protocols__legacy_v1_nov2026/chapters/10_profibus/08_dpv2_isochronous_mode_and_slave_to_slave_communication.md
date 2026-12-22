## DP-V2 Isochronous Mode and Slave to Slave Communication


### Overview

**PROFIBUS DP-V2** is the third functional level of the PROFIBUS DP protocol, standardized in IEC 61158 / IEC 61784-1 (CPF 3/1). It adds capabilities aimed mainly at drive technology and motion control. Two of the most important are:

- **Isochronous mode (IsoM):** the bus cycle becomes strictly **equidistant** (fixed period, minimal jitter). Inputs are sampled and outputs are applied at the **same instants** in all participating slaves, locked to a bus-wide clock.
- **Slave-to-slave communication (DXB, Data eXchange Broadcast):** a slave (the **publisher**) makes its input data directly available to other slaves (the **subscribers**) in the same bus cycle, without routing the data through the master application.

**Key Points**

- Classic DP-V0 cyclic exchange is master-driven polling. The cycle time varies with load, retries, and acyclic traffic, and slaves sample and apply data at unrelated moments.
- Isochronous mode fixes the cycle period $T_{DP}$ and defines sampling and output instants relative to the cycle clock, so all axes act on a consistent process snapshot.
- DXB uses a publisher/subscriber pattern on top of normal polling. The publisher's normal response is sent as a **broadcast**, so subscribers can read it as well as the master.
- Both features are optional. A device declares support in its GSD file, and the master configures them through parameterization and configuration telegrams.
- Typical applications are multi-axis motion control, electronic gearing and camming, and encoder-to-drive coupling (for example PROFIdrive application classes that need clock synchronization).
- DP-V2 is backward compatible by design, so DP-V0/V1 slaves can normally share the segment with DP-V2 slaves. They are not synchronized. [Inference] Exact mixed-operation behavior depends on the master implementation.

---

### Refresher: PROFIBUS DP Cyclic Communication

PROFIBUS DP uses a **master-slave** access method on top of a token-passing layer for multi-master systems. A class 1 master (DPM1) polls each slave in turn with a **Data_Exchange** request carrying output data. The slave answers with a response carrying input data. These telegrams use the Layer 2 SRD service. Telegram characters are UART frames of 11 bits (start, 8 data, parity, stop).

The **Global_Control** telegram is a broadcast (destination address 127, DSAP 58) carrying a control command byte. Its commands include:

| Command | Effect |
| --- | --- |
| SYNC / UNSYNC | Slaves freeze applying outputs until the next SYNC, so outputs from different slaves take effect together |
| FREEZE / UNFREEZE | Slaves freeze their input image until the next FREEZE |
| CLEAR_DATA | Slaves clear output data (fail-safe state) |

SYNC and FREEZE give a coarse form of synchronization in DP-V0/V1. The Global_Control telegram is sent whenever the master chooses, so there is no guaranteed cycle period. Sampling instants are not related to a precise common clock. Typical jitter is therefore in the range of the cycle time itself.

---

### Why Isochronous Mode

| Problem in standard cyclic mode | Consequence |
| --- | --- |
| Cycle time varies (retries, acyclic services, load) | Control loops see variable sampling periods and jitter |
| Inputs of different slaves sampled at different instants | Skew between axes, making consistent position snapshots impossible |
| Outputs applied when each slave receives its telegram | Axes act at different times, causing contouring errors |
| Master application not tied to the bus cycle | Variable and unknown loop delay |

For a control loop with period $T$ and sampling jitter $J$, the effective timing uncertainty directly degrades position accuracy. For an axis moving at velocity $v$, the position error caused by a timing offset $\Delta t$ is approximately:

$$\Delta x \approx v \cdot \Delta t$$

At $v = 1\ \text{m/s}$, a 1 ms skew gives a 1 mm error, while a 1 µs skew gives only 1 µm. This is why isochronous mode targets jitter on the order of microseconds.

---

### Isochronous Mode

#### Principle

In isochronous mode:

1. The master sends the **Global_Control** telegram at the **start of every bus cycle**, at exactly equidistant intervals. This telegram acts as the **clock** (cycle start marker) for the whole segment.
2. Each isochronous slave locks an internal clock (a PLL) to the reception of this telegram.
3. After the Global_Control telegram, the master performs the cyclic Data_Exchange with all slaves, then an acyclic window, then idle time until the next cycle.
4. Slaves **sample inputs** and **apply outputs** at configured offsets ($T_I$ and $T_O$) relative to the cycle clock, not when their individual telegrams happen to arrive.
5. The master application (for example a PLC or motion controller task) runs in a cycle $T_{MAPC}$ that is an integer multiple of $T_{DP}$. It is synchronized to the same clock.

#### Cycle Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="sans-serif" font-size="13">
<rect x="0" y="0" width="760" height="270" fill="#ffffff" />
<text x="20" y="24" font-size="15" font-weight="bold" fill="#000000">Isochronous Bus Cycle (svg_diagram)</text>
<text x="40" y="55" fill="#000000">Bus activity</text>
<rect x="40" y="65" width="50" height="40" fill="#f8cecc" stroke="#333333" />
<text x="65" y="90" text-anchor="middle" fill="#000000">GC</text>
<rect x="90" y="65" width="320" height="40" fill="#dae8fc" stroke="#333333" />
<text x="250" y="90" text-anchor="middle" fill="#000000">Cyclic Data_Exchange (slaves 1..n, DXB)</text>
<rect x="410" y="65" width="130" height="40" fill="#d5e8d4" stroke="#333333" />
<text x="475" y="90" text-anchor="middle" fill="#000000">Acyclic window</text>
<rect x="540" y="65" width="130" height="40" fill="#fff2cc" stroke="#333333" />
<text x="605" y="90" text-anchor="middle" fill="#000000">Reserve / idle</text>
<rect x="670" y="65" width="50" height="40" fill="#f8cecc" stroke="#333333" />
<text x="695" y="90" text-anchor="middle" fill="#000000">GC</text>
<line x1="40" y1="130" x2="670" y2="130" stroke="#000000" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="355" y="152" text-anchor="middle" fill="#000000">T_DP (equidistant cycle period)</text>
<line x1="130" y1="105" x2="130" y2="195" stroke="#000000" stroke-dasharray="5,4" />
<text x="130" y="212" fill="#000000">To: outputs applied (offset after GC)</text>
<line x1="630" y1="105" x2="630" y2="225" stroke="#000000" stroke-dasharray="5,4" />
<text x="630" y="242" text-anchor="end" fill="#000000">Ti: inputs sampled (offset before next GC)</text>
</svg>

GC denotes the Global_Control telegram. The exact placement of $T_I$ and $T_O$ is defined by the parameters below and by the engineering tool, and the diagram shows the typical pipeline convention. [Inference]

#### Isochronous Timing Parameters

The parameters are transmitted to each isochronous slave during parameterization (Set_Prm). Names follow the IEC 61158 style notation.

| Parameter | Meaning |
| --- | --- |
| $T_{BASE\_DP}$ | Time base for DP cycle values, nominally $1/12\ \mu s \approx 83.33\ ns$ |
| $T_{DP}$ | Bus cycle time, expressed as a multiple of $T_{BASE\_DP}$ |
| $T_{MAPC}$ | Master application cycle time, an integer multiple of $T_{DP}$ |
| $T_{BASE\_IO}$ | Time base for $T_I$ and $T_O$ |
| $T_I$ | Instant of input value acquisition (actual values sampled) |
| $T_O$ | Instant of output value activation (setpoints applied) |
| $T_{DX}$ | Time reserved for the cyclic data exchange (including DXB) within the cycle |
| $T_{PLL\_W}$ | PLL window: the tolerance the slave accepts for the arrival time of the cycle clock |
| $T_{PLL\_D}$ | PLL delay: the offset between receiving the clock telegram and the slave's internal cycle start |

[Inference] Binary encodings and exact field layouts of these parameters in the Set_Prm extension are defined in IEC 61158-6-3, and implementers should use the standard rather than this summary.

**Conversion example.** With a time base of $1/12\ \mu s$, a cycle of 1 ms corresponds to:

$$N_{DP} = \frac{T_{DP}}{T_{BASE\_DP}} = 1000\ \mu s \cdot 12\ \mu s^{-1} = 12000$$

#### Slave Synchronization (PLL)

Each isochronous slave contains a phase-locked loop that locks a local cycle clock to the Global_Control telegram:

- The slave measures the arrival time of each Global_Control telegram.
- It accepts arrival deviations within $T_{PLL\_W}$ and filters them, so a single late or early telegram does not disturb the local clock.
- It starts its internal isochronous cycle $T_{PLL\_D}$ after the reception reference.
- All time-critical actions ($T_I$, $T_O$) are triggered from this local clock.

The requirement on the master is bounded jitter of the Global_Control transmission:

$$J_{GC} = \max_n \left| t_{GC}[n] - t_{GC}[0] - n \cdot T_{DP} \right| \le T_{PLL\_W}$$

**Key Points**

- A typical specified bound on the clock jitter for DP-V2 isochronous operation is on the order of 1 µs. [Inference] The exact guaranteed value is device- and master-dependent.
- If Global_Control telegrams are lost or arrive outside the PLL window, the slave may lose synchronization and signal this through diagnostics. The reaction is device-specific.
- The jitter of the master's clock generation, not the wire, is usually the dominant contributor, which is why isochronous masters use dedicated hardware timers or ASIC support.

#### Data Flow Pipeline

In isochronous mode, data moves through a fixed pipeline of whole cycles. For $T_{MAPC} = T_{DP}$, the typical flow is:

```mermaid
sequenceDiagram
    participant S as Slave (I/O, drive, encoder)
    participant B as Bus master (DP cycle)
    participant A as Master application
    Note over S: Cycle n+1 clock: inputs sampled at Ti before GC
    B->>S: GC (cycle n+1 start)
    B->>S: Data_Exchange request (outputs from earlier calculation)
    S-->>B: Response (inputs sampled at Ti)
    B->>A: Inputs delivered, application cycle runs
    A->>B: New outputs calculated
    Note over B,S: Cycle n+2: outputs transmitted
    B->>S: Data_Exchange request (new outputs)
    Note over S: Cycle n+3 clock: outputs applied at To after GC
```

The input-to-output latency in this pipeline, with $T_{MAPC} = T_{DP}$, is approximately:

$$L = T_I + 2 \cdot T_{DP} + T_O$$

where $T_I$ is the sampling lead time before the cycle start and $T_O$ is the output offset after the cycle start. [Inference] The number of pipeline stages depends on how the master application is scheduled relative to the bus cycle, so verify it in the master's documentation.

**Example**

For $T_{DP} = 1\ \text{ms}$, $T_I = 0.2\ \text{ms}$, and $T_O = 0.3\ \text{ms}$:

$$L = 0.2 + 2 \cdot 1.0 + 0.3 = 2.5\ \text{ms}$$

The latency is fixed and repeatable, which is the property control algorithms need, even though it is not minimal.

#### Cycle Time Budget

The cycle must contain, with margin:

$$T_{DP} \ge T_{GC} + T_{DX} + T_{acyclic} + T_{reserve}$$

where $T_{DX}$ is the sum over all slaves of request time, response time, slave response delay ($T_{SDR}$), and idle time. For a slave with $n_{out}$ output bytes and $n_{in}$ input bytes using the standard SD2 telegram (9 bytes of overhead, 11 bits per character) at bit time $t_{bit} = 1/f_{baud}$:

$$T_{slave} = \left[ 11(9 + n_{out}) + 11(9 + n_{in}) + b_{idle} \right] \cdot t_{bit}$$

where $b_{idle}$ is the sum of response delay and idle bit times, which depends on the baud rate and device settings. The reserve covers telegram repetitions, which must be included in the budget because a retry must still fit inside the fixed cycle.

**Example (Python estimate)**

```python
def frame_bits(data_bytes, overhead_bytes=9):
    return (overhead_bytes + data_bytes) * 11

def cyclic_time_us(baud, slaves, gc_chars=11, idle_bits=60):
    t_bit = 1e6 / baud                      # microseconds per bit
    total = (gc_chars * 11 + idle_bits) * t_bit
    for out_b, in_b in slaves:
        bits = frame_bits(out_b) + frame_bits(in_b) + idle_bits
        total += bits * t_bit
    return total

slaves = [(8, 8)] * 8                       # 8 slaves, 8 bytes in and out each
t = cyclic_time_us(12e6, slaves)
t_dp = 1000.0
print(f"cyclic exchange: {t:.1f} us")
print(f"left in cycle:   {t_dp - t:.1f} us")
print(f"bus load:        {100 * t / t_dp:.1f} %")
```

**Output**

```text
cyclic exchange: 304.4 us
left in cycle:   695.6 us
bus load:        30.4 %
```

The assumed idle and response overhead of 60 bit times per exchange is a rough estimate. Real values depend on the slave ASIC, the configured $T_{SDR}$ and idle times, and the baud rate, so use the engineering tool's computed timing for real projects.

**Key Points**

- Isochronous mode is normally used at high baud rates, most commonly 12 Mbit/s, to keep the cyclic part short. [Inference] The specification does not require 12 Mbit/s, but short cycles are only practical at high rates.
- The master tool usually computes the minimum cycle time, then the user selects $T_{DP}$ above this minimum.
- Each slave's GSD file specifies its minimum supported values (minimum cycle time, minimum $T_I$, minimum $T_O$, and PLL tolerances).

#### Acyclic Services in Isochronous Mode

DP-V1 acyclic services (MSAC_C1 and MSAC_C2 read/write, alarms) still operate in isochronous mode. They use the **acyclic window** at the end of the cycle, so they never disturb the equidistant clock:

- The window is a fixed portion of the cycle, so acyclic throughput is bounded and depends on the reserved time.
- A class 2 master (engineering or diagnostic tool) sees reduced response times when the acyclic window is small.
- Large acyclic transfers span multiple cycles.

#### Configuration Workflow

```mermaid
flowchart TD
    A[Import GSD files<br/>check isochronous support] --> B[Select bus parameters:<br/>baud rate, min Tsdr, retries]
    B --> C[Enable equidistant bus cycle<br/>choose T_DP]
    C --> D[Assign slaves to isochronous mode<br/>set Ti and To per slave]
    D --> E{Tool check:<br/>T_DP >= computed minimum?<br/>Ti, To within slave limits?}
    E -- No --> F[Increase T_DP, adjust Ti/To,<br/>reduce I/O data or slave count]
    F --> C
    E -- Yes --> G[Set master application cycle T_MAPC<br/>synchronized to bus clock]
    G --> H[Download configuration<br/>Set_Prm and Chk_Cfg to slaves]
    H --> I[Start-up: slaves enter Data_Exchange<br/>PLLs lock to Global_Control]
    I --> J[Verify jitter and sync status<br/>via diagnostics]
```

At start-up the master sends **Set_Prm** (including the isochronous parameters) and **Chk_Cfg** to each slave. Each slave verifies that it can support the requested $T_{DP}$, $T_I$, and $T_O$ and reports a parameter fault in diagnostics if not.

In a Siemens S7 environment, for example, isochronous projects use the HW Config *Equidistance* settings, synchronous cycle interrupt organization blocks (OB61 to OB64), and the system functions SYNC_PI (SFC 126) and SYNC_PO (SFC 127) to update the process image partitions synchronously. [Inference] Exact names and availability depend on the controller family and engineering software version.

#### Failure Handling

| Event | Typical consequence |
| --- | --- |
| Global_Control telegram lost or outside PLL window | Slave may lose synchronization, set a diagnostic flag, and may hold or fail-safe its outputs |
| Slave does not respond within its time slot | Master repeats if reserve time exists, otherwise the slave is marked failed for that cycle |
| Cycle overrun in the master | Cycle is no longer equidistant, so the system should report a fault since synchronized operation is no longer guaranteed |
| Slave watchdog expires | Slave leaves data exchange and applies its fail-safe state |

Reactions are device- and master-specific, and behavior may vary.

---

### Slave-to-Slave Communication (DXB)

#### Concept

In standard DP, data flows only between the master and each slave. To pass a slave's input to another slave, the master application must read the first slave's inputs and write them to the second slave's outputs. This costs at least one additional cycle of latency and burdens the master application.

**Data eXchange Broadcast** removes this detour. The **publisher** slave sends its input data in a response that every station on the segment can receive. **Subscriber** slaves, configured in advance, extract the relevant bytes directly. The master still receives the same data, so it can monitor or use it.

**Key Points**

- The publisher's data is sent only once, so the bus cost is the same as a normal poll.
- Subscribers must be configured with the publisher's address, the position of the data, and the length.
- One publisher can serve multiple subscribers, and a subscriber can listen to multiple publishers, up to device limits defined in the GSD file.
- The data volume that can be published is limited by the publisher's input data per telegram (maximum 244 bytes in DP).

#### Telegram Flow

```mermaid
sequenceDiagram
    participant M as Master
    participant P as Publisher (e.g. encoder, addr 3)
    participant S as Subscriber (e.g. drive, addr 5)
    M->>P: Data_Exchange request (outputs)
    P-->>M: Response sent as broadcast (DA = 127)
    P-->>S: Same telegram, received by subscriber
    Note over S: Subscriber extracts configured bytes<br/>(sample offset, length)
    M->>S: Data_Exchange request (outputs)
    S-->>M: Response (inputs)
```

In the broadcast response, the destination address is the broadcast address 127 instead of the master's address. Every station sees it, and only stations configured as subscribers to that publisher use the data. [Inference] The detailed telegram encoding (service access points and function code) is defined in IEC 61158-6-3.

#### Roles and Configuration

| Role | Responsibility | Configured through |
| --- | --- | --- |
| Master | Polls the publisher at a position in the cycle that precedes the subscribers, enables the publisher's broadcast behavior, and distributes subscriber tables | Engineering tool, Set_Prm and Chk_Cfg |
| Publisher | Sends its input data in a broadcast response | Parameterization from the master |
| Subscriber | Listens for configured publishers and extracts data into a dedicated receive area | Link table in Set_Prm, plus matching configuration |

A **subscriber link table** entry typically contains:

| Field | Meaning |
| --- | --- |
| Publisher address | Station address of the publishing slave |
| Sample offset | Byte offset within the publisher's input data where the needed data starts |
| Data length | Number of bytes to take |

[Inference] Field names and encodings follow the DP-V2 extension of Set_Prm. The GSD files of publisher and subscriber advertise their DXB capabilities and limits (for example, the maximum number of publishers a subscriber can monitor).

**Example**

An encoder at address 3 publishes 8 bytes of input data: a 4-byte position, a 2-byte status word, and a 2-byte timestamp. A drive at address 5 needs only the position.

| Item | Value |
| --- | --- |
| Publisher address | 3 |
| Sample offset | 0 |
| Data length | 4 bytes |

The drive then receives the encoder position in the same cycle in which the encoder answers, without waiting for the master to forward it.

#### Timing and Cycle Order

The benefit depends on **polling order**. Within one cycle, the publisher must be polled **before** the subscribers that depend on its data. Otherwise the subscriber has no fresh data when it is polled and uses the previous cycle's value.

| Poll order | Subscriber sees |
| --- | --- |
| Publisher before subscriber | Data from the current cycle |
| Subscriber before publisher | Data from the previous cycle (one cycle older) |

In isochronous mode, subscribers typically apply the received data at their next cycle-synchronous instant. [Inference] The exact instant at which a subscriber's application sees the data depends on the slave implementation. Check the slave's documentation for the guaranteed latency.

**Comparison of latency paths** (with $T_{MAPC} = T_{DP}$):

| Path | Approximate delay from publisher sampling to subscriber availability |
| --- | --- |
| Via master application | Multiple cycles, due to read, processing, and later write |
| Via DXB | Within the same cycle in which the publisher answered |

#### Subscriber Failure Behavior

If a subscriber does not receive valid publisher data, for example after a lost telegram or a failed publisher:

- Subscribers check the telegram's frame check sequence, so corrupted broadcast telegrams are discarded.
- The subscriber may continue with the last value, set a diagnostic, or enter a fail-safe state, depending on its configuration and design.
- The master should treat a failed publisher as a system-level event, because the subscribers' dependent functions are affected even though the subscribers themselves still answer polls.

Applications that use DXB for motion control should explicitly define what each subscriber does when publisher data is missing, and test it.

#### Mixed Operation

Standard DP-V0/V1 slaves ignore broadcast responses addressed to station 127 that are not meant for them, so DXB does not affect them. However, a DP-V0 slave can never be a subscriber.

---

### Combining Isochronous Mode and DXB

The two features are complementary and are often used together in motion control:

```mermaid
flowchart LR
    CNC[Master / motion controller<br/>sends Global_Control clock] -->|setpoints, cyclic| D1[Drive 1<br/>subscriber]
    CNC -->|setpoints, cyclic| D2[Drive 2<br/>subscriber]
    CNC -->|poll| ENC[Encoder<br/>publisher]
    ENC -.->|DXB broadcast: actual position| D1
    ENC -.->|DXB broadcast: actual position| D2
    ENC -->|same data| CNC
```

- The **isochronous clock** ensures that the encoder samples its position at the same instant for every cycle and the drives apply their setpoints and run their control loops synchronously.
- **DXB** moves the position from encoder to drives within the same cycle, which reduces the delay and removes the master application from the data path.
- This combination enables applications such as electronic gearing, printing registration, and master/follower axes (for example PROFIdrive application classes requiring clock synchronization and slave-to-slave data exchange).

---

### Implementation Examples

#### Subscriber Link Table (C Sketch)

This sketch illustrates how a slave might store and apply a DXB subscriber table. It is not a complete stack, and the structure layout is illustrative.

```c
#include <stdint.h>
#include <string.h>

#define MAX_LINKS 8

typedef struct {
    uint8_t publisher_addr;   /* station address of publisher    */
    uint8_t sample_offset;    /* byte offset in publisher input  */
    uint8_t length;           /* number of bytes to copy         */
    uint8_t dst_offset;       /* position in subscriber rx area  */
} dxb_link_t;

typedef struct {
    dxb_link_t links[MAX_LINKS];
    uint8_t    count;
    uint8_t    rx_area[64];   /* subscribed data visible to application */
} dxb_state_t;

/* Called when a broadcast response (DA = 127) with a valid FCS is received */
void dxb_on_broadcast(dxb_state_t *st, uint8_t source_addr,
                      const uint8_t *data, uint8_t data_len)
{
    for (uint8_t i = 0; i < st->count; i++) {
        const dxb_link_t *l = &st->links[i];
        if (l->publisher_addr != source_addr)
            continue;
        if ((uint16_t)l->sample_offset + l->length > data_len)
            continue;                         /* telegram too short: ignore */
        memcpy(&st->rx_area[l->dst_offset],
               &data[l->sample_offset], l->length);
    }
}
```

#### Cycle Planning Helper (Python)

```python
def plan_isochronous(t_dp_us, t_cyclic_us, t_acyclic_us, t_retry_reserve_us):
    used = t_cyclic_us + t_acyclic_us + t_retry_reserve_us
    margin = t_dp_us - used
    n_dp = round(t_dp_us * 12)       # units of 1/12 us
    return {"T_DP_units": n_dp, "used_us": used, "margin_us": margin,
            "ok": margin > 0}

print(plan_isochronous(1000.0, 304.4, 200.0, 150.0))
```

**Output**

```text
{'T_DP_units': 12000, 'used_us': 654.4, 'margin_us': 345.6, 'ok': True}
```

The conversion to units assumes a time base of $1/12\ \mu s$, which matches the common DP-V2 convention. [Inference]

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Slave reports parameter fault when starting isochronous mode | Requested $T_{DP}$, $T_I$, or $T_O$ outside the slave's GSD limits | Compare against the GSD minimum values and engineering tool warnings |
| Slave repeatedly loses synchronization | Global_Control jitter exceeds $T_{PLL\_W}$, or telegrams lost | Check master load, bus quality, termination, and cable length, and capture traffic with an analyzer |
| Cycle time longer than configured | Too many slaves or too much I/O data for $T_{DP}$ | Recompute the budget, reduce I/O, raise the baud rate, or lengthen $T_{DP}$ |
| Acyclic access very slow | Small acyclic window in the cycle | Increase the window or $T_{DP}$ |
| Subscriber shows stale or zero data | Poll order places subscriber before publisher, or wrong link table entries | Check polling order, publisher address, offset, and length |
| Subscriber receives nothing | Publisher not configured to broadcast, or subscriber does not support DXB | Check GSD capabilities and parameterization |
| Intermittent subscriber data loss | Frame corruption on the segment | Inspect physical layer, check FCS error counters |
| Axes not synchronized despite isochronous mode | Application not synchronized to the bus clock | Verify that the master application cycle is tied to $T_{DP}$ and the isochronous process image is used |

**Key Points**

- Use a PROFIBUS analyzer that can timestamp telegrams to measure actual Global_Control periodicity and jitter.
- Verify DXB behavior by capturing the publisher's response and confirming that the destination address is 127.

---

### Best Practices

1. **Check capabilities in the GSD files first.** Confirm that every slave supports isochronous mode, and DXB where used, along with its minimum $T_{DP}$, $T_I$, and $T_O$.
2. **Use the highest practical baud rate**, commonly 12 Mbit/s, and keep I/O data per slave small to shorten the cyclic part.
3. **Reserve time deliberately** for retries and acyclic services, and do not size $T_{DP}$ to the theoretical minimum.
4. **Keep cabling and termination clean**, because retries consume reserve and bus errors threaten synchronization.
5. **Order the poll list** so publishers precede their subscribers.
6. **Define a failure strategy** for lost synchronization and missing publisher data, and test it, including fail-safe behavior of drives.
7. **Separate time-critical slaves** from slow devices where possible, or use a dedicated segment so slow devices do not extend the cycle.
8. **Document the timing:** record $T_{DP}$, $T_{MAPC}$, $T_I$, $T_O$, and the DXB link table for each device so commissioning and maintenance are reproducible.
9. **Remember that DXB broadcasts are unauthenticated.** Any station on the segment can read published data, and PROFIBUS offers no built-in protection, so protect the physical segment and its gateways.
10. **Verify after changes.** Any change of slave count, I/O size, or baud rate can invalidate the timing budget, so re-run the tool's timing check and re-measure jitter.

---

### Related DP-V2 Features

| Feature | Description |
| --- | --- |
| Time synchronization / time stamping | Distribution of a system time and time-stamped events, for sequence-of-events recording |
| Up/download | Loading of larger data blocks (for example firmware or parameter sets) through acyclic services |
| Redundancy | Support for redundant master and slave configurations |
| HART on DP | Tunnelling of HART commands through the DP acyclic services |
| Extended alarm handling | Additional alarm types and alarm acknowledgement, built on DP-V1 |

[Inference] The exact list of DP-V2 features and their names differs somewhat between documents, so confirm against the current PROFIBUS specification set.

---

### Conclusion

DP-V2 isochronous mode turns PROFIBUS DP's polling cycle into a deterministic, clock-driven one. The master sends a Global_Control telegram at precisely equidistant intervals, slaves lock a PLL to it, and inputs are sampled and outputs applied at configured offsets $T_I$ and $T_O$. This gives jitter on the order of microseconds and a fixed, repeatable loop latency, at the price of careful cycle budgeting. Slave-to-slave communication through Data eXchange Broadcast complements this by letting a publisher's data reach subscribers in the same cycle without passing through the master application. Together they make PROFIBUS suitable for coordinated multi-axis motion control. Reliable deployment depends on matching the capabilities in GSD files, ordering the poll list correctly, reserving time for retries and acyclic services, and defining and testing failure behavior.

---

**Related Topics**

- PROFIBUS DP-V0 Cyclic Data Exchange and Global_Control (SYNC / FREEZE)
- PROFIBUS DP-V1 Acyclic Services (MSAC_C1 / MSAC_C2) and Alarms
- PROFIBUS Telegram Formats (SD1, SD2, SD3, SD4, SC) and Timing Parameters (TSDR, TID, TSL)
- GSD Files and Device Parameterization
- PROFIdrive Profile and Application Classes
- PROFIBUS Physical Layer: RS-485, Termination, Baud Rates up to 12 Mbit/s
- PROFIBUS Diagnostics and Troubleshooting with Protocol Analyzers
- Multi-Master Token Passing and Class 2 Masters
- Redundancy Concepts in PROFIBUS DP
- PROFINET IRT as the Successor for Isochronous Real-Time Communication