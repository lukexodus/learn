## Distributed Clocks and Synchronization


Distributed Clocks (DC) is the EtherCAT mechanism that gives every participating slave (SubDevice) a common, precisely aligned notion of time. Each EtherCAT Slave Controller (ESC) contains a local hardware clock. The master (MainDevice) uses special datagrams to measure propagation delays, compute per-slave offsets, and continuously compensate for crystal drift, so all local clocks track a single **reference clock**. Slaves can then generate synchronized pulses (SYNC0/SYNC1) and timestamp events (LATCH0/LATCH1) with jitter far below the network cycle jitter. The normative definitions are in IEC 61158 (Type 12) and ETG.1000, with implementation guidance in ETG.1020 and ETG.1000.6; register-level details should be verified against the current specification and the relevant ESC data sheet.

### Why Distributed Clocks

**Key Points**

- Cyclic frames reach slaves at slightly different times due to cable and forwarding delays, and the master's transmit time has software jitter. Without DC, outputs of different slaves change at different moments.
- With DC, the slave application is triggered by a **local SYNC0 event derived from shared system time**, not by frame arrival. Network jitter therefore does not appear in the output timing.
- DC also allows **input latching** at a precise system time and **time-stamping of external events** (LATCH inputs) with nanosecond resolution.
- DC is optional. Simple I/O typically runs in free-run or SM-synchronous mode; drives, high-speed analog, and coordinated multi-axis motion typically use DC.
- Achievable synchronization accuracy is commonly specified well below 1 µs across a network, but the actual figure depends on ESC hardware, PHYs, cable lengths, topology, and master implementation [Unverified: figures vary by system].

### Concepts and Terminology

| Term | Description |
| --- | --- |
| **Reference clock** | The clock all others follow; typically the first DC-capable slave in the network (closest to the master) |
| **System time** | The common time base, counted in nanoseconds since 1 January 2000, 00:00 (EtherCAT epoch); 64-bit in ESCs that support it, 32-bit in others |
| **Local time** | Free-running counter of each ESC, driven by its own oscillator |
| **Receive time** | Local time latched when a frame's start of frame passes a port |
| **Propagation delay** | Signal travel time from the reference clock to a given slave |
| **System time offset** | Difference between a slave's local time and system time, stored in the slave |
| **System time delay** | Propagation delay compensation value stored in the slave |
| **SYNC0 / SYNC1** | Synchronization pulses generated from system time |
| **LATCH0 / LATCH1** | Input events time-stamped in system time |
| **DC cycle time** | Period of SYNC0, normally an integer multiple or fraction of the master cycle time |
| **Shift time** | Offset between SYNC0 and the master frame or between SYNC0 and SYNC1 |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" font-family="sans-serif" font-size="12">
<title>Distributed Clocks Overview (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">Distributed Clocks Reference Clock and Slaves (svg_diagram)</text>
<rect x="20" y="90" width="110" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="75" y="115" text-anchor="middle">Master</text>
<text x="75" y="132" text-anchor="middle">cycle Tc</text>
<rect x="190" y="90" width="120" height="60" fill="#fef9c3" stroke="#854d0e" />
<text x="250" y="112" text-anchor="middle">Slave 1</text>
<text x="250" y="128" text-anchor="middle">Reference clock</text>
<text x="250" y="142" text-anchor="middle">offset = 0</text>
<rect x="370" y="90" width="120" height="60" fill="#dcfce7" stroke="#166534" />
<text x="430" y="112" text-anchor="middle">Slave 2</text>
<text x="430" y="130" text-anchor="middle">delay d2, offset o2</text>
<rect x="550" y="90" width="120" height="60" fill="#dcfce7" stroke="#166534" />
<text x="610" y="112" text-anchor="middle">Slave 3</text>
<text x="610" y="130" text-anchor="middle">delay d3, offset o3</text>
<line x1="130" y1="120" x2="190" y2="120" stroke="#111" stroke-width="2" />
<line x1="310" y1="120" x2="370" y2="120" stroke="#111" stroke-width="2" />
<line x1="490" y1="120" x2="550" y2="120" stroke="#111" stroke-width="2" />
<path d="M250 90 C250 50 430 50 430 88" fill="none" stroke="#b91c1c" stroke-width="2" marker-end="url(#a)" />
<path d="M250 90 C250 35 610 35 610 88" fill="none" stroke="#b91c1c" stroke-width="2" marker-end="url(#a)" />
<text x="380" y="48" text-anchor="middle" fill="#b91c1c">system time distributed by ARMW / FRMW</text>
<line x1="250" y1="150" x2="250" y2="210" stroke="#111" stroke-dasharray="4,3" />
<line x1="430" y1="150" x2="430" y2="210" stroke="#111" stroke-dasharray="4,3" />
<line x1="610" y1="150" x2="610" y2="210" stroke="#111" stroke-dasharray="4,3" />
<text x="250" y="225" text-anchor="middle">SYNC0</text>
<text x="430" y="225" text-anchor="middle">SYNC0</text>
<text x="610" y="225" text-anchor="middle">SYNC0</text>
<text x="380" y="262" text-anchor="middle" fill="#444">All SYNC0 pulses occur at the same system time despite different frame arrival times</text>
</svg>

### ESC DC Hardware

Each DC-capable ESC contains:

- **Local clock**: 64-bit (or 32-bit) counter incrementing in nanoseconds (or in an equivalent scaled unit) from the ESC oscillator, typically 25 MHz.
- **Receive time latches** at each port, capturing local time when the frame start passes.
- **System time offset** and **system time delay** registers, plus the difference (time difference) register used by the control loop.
- **Speed counter** and **PLL** (a digital control loop) that adjust the local clock rate to follow the reference clock.
- **Sync/Latch unit** that generates SYNC0/SYNC1 outputs and captures LATCH0/LATCH1 inputs in system time.

**Selected DC registers** (address ranges typical for ET1100/ET1200-class ESCs; verify against the data sheet)

| Register | Address | Function |
| --- | --- | --- |
| Receive Time Port 0 | 0x0900 | Local time when a frame passed port 0; a write (broadcast) to this register triggers the latching on all ports |
| Receive Time Port 1-3 | 0x0904, 0x0908, 0x090C | Local time latched at ports 1 to 3 |
| System Time | 0x0910 | Current system time (readable and writable) |
| Receive Time ECAT Processing Unit | 0x0918 | Local time when the frame passed the processing unit (port 0 latch), used for delay calculation |
| System Time Offset | 0x0920 | Offset between local time and system time |
| System Time Delay | 0x0928 | Propagation delay from reference clock to this slave |
| System Time Difference | 0x092C | Measured difference between received and local system time (control loop input) |
| Speed Counter Start | 0x0930 | Bandwidth of the drift compensation |
| Speed Counter Diff | 0x0932 | Deviation between local and reference clock speed |
| Filter depth | 0x0934 | Averaging depth for system time difference and speed counter |
| Cyclic Unit Control | 0x0980 | Assigns SYNC/LATCH unit to ECAT or PDI |
| Activation | 0x0981 | Enables cyclic operation and SYNC0/SYNC1 generation |
| Sync Pulse Length | 0x0982 | Width of SYNC output pulse |
| SYNC0 Cycle Time | 0x09A0 | Period of SYNC0 in ns |
| SYNC1 Cycle Time | 0x09A4 | Delay of SYNC1 relative to SYNC0 |
| Start Time Cyclic Operation | 0x0990 | System time at which the first SYNC0 fires |
| Latch0/1 Control and Status | 0x09A8 to 0x09AF | Configure and read latch events |

Register offsets, widths, and availability differ between ESC types (for example 32-bit versus 64-bit DC). Consult the specific ESC data sheet.

### Step 1: Propagation Delay Measurement

The master determines the cable and forwarding delay between the reference clock and each slave.

1. The master sends a **broadcast write (BWR)** to register 0x0900. Every ESC latches its local time on each port at which the frame arrives, on both the **outgoing** path and the **returning** path (the frame is looped back at the last slave or open port).
2. The master reads the latched timestamps from each slave (FPRD of 0x0900 through 0x090C).
3. Using the topology (which port connects to which neighbor), the master calculates the delay for each segment.

For a simple line topology, the outgoing timestamp $t_{out}$ and the returning timestamp $t_{ret}$ of a slave give the round-trip time from that slave to the end of the line and back. For two neighboring slaves $k$ and $k+1$ (with slave $k+1$ and everything beyond it forming the "loop" seen by $k$), the segment delay is:

$$d_{k \to k+1} = \frac{(t_{ret,k} - t_{out,k}) - (t_{ret,k+1} - t_{out,k+1})}{2}$$

The delay from the reference clock to slave $n$ is the sum of segment delays:

$$d_n = \sum_{k=1}^{n-1} d_{k \to k+1}$$

For tree topologies, branch nodes and the ESC port ordering (0, 3, 1, 2 processing order in ET1100-class ESCs) must be taken into account, which is why master stacks contain topology-aware delay algorithms. [Inference: exact port ordering and per-ESC internal delay constants differ per ESC family; use the vendor-provided formulas.]

**Example** (line of three slaves, local times in ns)

| Slave | $t_{out}$ | $t_{ret}$ | $t_{ret} - t_{out}$ |
| --- | --- | --- | --- |
| 1 | 1000 | 2200 | 1200 |
| 2 | 1300 | 2100 | 800 |
| 3 | 1600 | 1800 | 200 |

Here, all values are on each slave's own local clock, but only differences within a slave are used, so unknown offsets cancel.

$$d_{1 \to 2} = \frac{1200 - 800}{2} = 200\ \text{ns}, \qquad d_{2 \to 3} = \frac{800 - 200}{2} = 300\ \text{ns}$$



$$d_2 = 200\ \text{ns}, \qquad d_3 = 200 + 300 = 500\ \text{ns}$$

Each computed delay is then written into the **System Time Delay** register (0x0928) of the corresponding slave.

### Step 2: Offset Compensation

After the delay measurement, the master also read each slave's local **receive time (0x0918)** at the moment of the same broadcast. It now computes each slave's offset relative to the reference clock:

$$Offset_n = t_{ref,rx} + d_n - t_{n,rx}$$

where $t_{ref,rx}$ is the reference clock's receive time, $d_n$ the propagation delay to slave $n$, and $t_{n,rx}$ the slave's own receive time. Writing $Offset_n$ into the **System Time Offset** register (0x0920) makes

$$T_{system,n} = T_{local,n} + Offset_n$$

equal to the reference clock's system time at the same instant (delay-corrected). Typically, the master also sets the reference clock's offset so that its system time corresponds to a chosen epoch value, such as the master's own time or the current time of day.

### Step 3: Drift Compensation

Local oscillators run at slightly different speeds (typically tens of ppm). Left alone, the aligned clocks would diverge. Drift compensation is a continuous closed loop:

1. Every cycle (or every few cycles), the master includes an **ARMW** (auto-increment read multiple write) or **FRMW** (configured-address read multiple write) datagram. The reference clock's **System Time (0x0910)** is read, and the value is written into the System Time register of all other slaves as the datagram passes.
2. Each slave's ESC compares the received reference time (corrected by its stored propagation delay) with its own system time, and stores the result in **System Time Difference (0x092C)**.
3. The ESC's PLL adjusts its local clock rate to drive that difference toward zero, using the Speed Counter registers.

$$e_n = T_{ref,received} + d_n - T_{system,n}$$

The control loop tries to minimize $e_n$. The master can monitor 0x092C (mean of the absolute difference over the filter depth) to know when the network has **converged**.

**Key Points**

- Use ARMW/FRMW with the reference clock as the read slave; placing the reference clock at the start of the network keeps propagation delay compensation small and reduces error accumulation.
- Drift compensation is needed **continuously**; stopping the datagram lets clocks drift apart again.
- After startup or a topology change, the network needs a settling time before the difference falls under the target. Masters commonly send many DC-only frames (hundreds to thousands of cycles) before requesting Safe-Op, or check 0x092C until below a threshold.
- The reference clock itself is **not** corrected; it is the time source. If the master wants system time to match a real-time clock, it must adjust the reference clock's time through the master's own control loop (some masters implement "master shift" or "bus shift" modes).

### Step 4: SYNC0 and SYNC1 Generation

Once clocks are aligned, each slave can generate pulses from system time.

1. Write **SYNC0 Cycle Time** (0x09A0) with the cycle in ns.
2. Optionally write **SYNC1 Cycle Time** (0x09A4) as the delay of SYNC1 after SYNC0.
3. Write **Start Time Cyclic Operation** (0x0990) with a system time in the future, aligned to the cycle grid.
4. Set **Activation** (0x0981) to enable the cyclic unit and SYNC0/SYNC1 outputs.

SYNC events occur at:

$$T_{SYNC0,k} = T_{start} + k \cdot T_{cycle}, \qquad k = 0, 1, 2, \ldots$$

If SYNC1 is configured, it fires at

$$T_{SYNC1,k} = T_{SYNC0,k} + T_{SYNC1delay}$$

The SYNC0 pulse triggers the slave application (via interrupt on the PDI, or a dedicated pin) to update outputs and sample inputs. SYNC1 is typically used to separate the input sampling moment from the output update, or to schedule internal processing steps such as a servo control loop.

**Start time selection**

The master should choose $T_{start}$ far enough in the future that all slaves are configured and clocks converged, and it should align the value to a multiple of the cycle time so SYNC0 aligns with the master cycle grid:

$$T_{start} = \left\lceil \frac{T_{now} + T_{margin}}{T_{cycle}} \right\rceil \cdot T_{cycle} + T_{shift}$$

### Synchronization Modes (0x1C32 / 0x1C33)

Objects 0x1C32 (outputs) and 0x1C33 (inputs) in the CoE object dictionary describe and select how the slave application is synchronized.

| Subindex | Name | Purpose |
| --- | --- | --- |
| 0x01 | Synchronization Type | Selected mode (see below) |
| 0x02 | Cycle Time | Cycle time in ns |
| 0x03 | Shift Time | Time between SYNC0 and output/input event |
| 0x04 | Synchronization Types Supported | Bitmask of supported modes |
| 0x05 | Minimum Cycle Time | Smallest cycle the slave can run |
| 0x06 | Calc and Copy Time | Time required to process and copy data |
| 0x09 | Delay Time | Delay between SYNC0 and output/input valid |
| 0x0B | SM Event Missed Counter | Counts missed events |
| 0x0C | Cycle Time Too Small Counter | Cycle time violation counter |
| 0x20 | Sync Error | Set when synchronization has failed |

**Synchronization Type values** (subindex 0x01; verify exact assignments in ETG.1020)

| Value | Mode | Behavior |
| --- | --- | --- |
| 0x0000 | Free Run | Application runs on its own local timer; no relation to the network |
| 0x0001 | Synchronous with SM2/SM3 event | Application triggered when process data arrives (or is ready) |
| 0x0002 | DC SYNC0 synchronous | Application triggered by SYNC0 |
| 0x0003 | DC SYNC1 synchronous | Application triggered by SYNC1 |

```mermaid
flowchart TD
    A[Free Run<br/>local timer] --> B{Need network alignment?}
    B -- No --> A
    B -- Yes --> C{Need jitter below network jitter?}
    C -- No --> D[SM-synchronous<br/>trigger on SM2/SM3 event]
    C -- Yes --> E[DC SYNC0<br/>trigger on system time pulse]
    E --> F{Separate input latch and output update?}
    F -- No --> E
    F -- Yes --> G[DC SYNC1<br/>SYNC1 = SYNC0 + delay]
```

### Timing Relationships in a DC Cycle

A typical DC-synchronous cycle for outputs works as follows:

1. The master transmits the process data frame before SYNC0 by an amount that guarantees arrival at **all** slaves before their SYNC0 (the **master shift** or **send time offset**).
2. Each slave's ESC writes the output data into its SM2 buffer when the frame passes.
3. At SYNC0 (identical system time on all slaves), the slave application applies the buffered output values.
4. Inputs are latched at SYNC0 (or at a shifted time using SYNC1), stored into SM3, and delivered in the frame of the next cycle.

The timing constraint for the last slave in the line is:

$$T_{send} + T_{frame} + d_{last} + T_{proc} < T_{SYNC0}$$

where $T_{send}$ is the master transmit time, $T_{frame}$ the frame duration, $d_{last}$ the propagation delay to the last slave, and $T_{proc}$ the slave's internal processing time from the 0x1C32 calc and copy time. If the frame arrives after SYNC0, the slave uses the previous cycle's data (one cycle of extra latency) and may raise a sync error or increment the SM event missed counter.

**Example**

Network cycle $T_c = 1\ \text{ms}$, 30 slaves, $d_{last} = 25\ \mu s$, frame time $T_{frame} = 20\ \mu s$, slave processing $T_{proc} = 30\ \mu s$. The master must send at least

$$25 + 20 + 30 = 75\ \mu s$$

before SYNC0, plus a margin for master jitter (for example 50 to 100 µs, depending on the OS and hardware). Choosing a master shift of about 150 µs would be a reasonable starting point in this example [Inference: appropriate margins depend on master jitter measurements].

### Master Synchronization Modes

Beyond aligning the slaves to each other, the master itself must align its cycle to the DC time base. Common strategies:

| Strategy | Description |
| --- | --- |
| **Free-run master** | The master cycle uses its own OS timer; SYNC0 is only loosely related to the master send time, so jitter of the master cycle can push frames across SYNC0 |
| **Master follows DC (bus-shift or DC-synchronous master)** | The master periodically reads the reference clock time, computes the phase error to its own cycle timer, and adjusts its timer period or phase to lock onto the reference clock |
| **DC follows master (master shift)** | The master writes its own time into the reference clock so the network time tracks the master timer |
| **External synchronization** | System time is disciplined from an external source such as IEEE 1588 PTP or a GPS-based clock through the master |

**PI control of the master timer** (conceptual)

$$\Delta T = K_p \cdot e_{phase} + K_i \sum e_{phase}$$

where $e_{phase}$ is the difference between the master's frame send time and the intended offset before SYNC0. The result adjusts the next sleep interval of the cyclic task.

### Latch Inputs and Time Stamping

The ESC can capture **system time** on a rising or falling edge of LATCH0 or LATCH1 input pins:

- Enable single-event or continuous mode in Latch0/1 Control.
- The event time is stored in Latch0 Time Positive Edge, Latch0 Time Negative Edge (and equivalents for LATCH1).
- The master reads the times through registers or via mapped PDO entries (for example, CiA 402 Touch Probe objects 0x60B8 to 0x60BA).

Because the timestamp is in system time, the master can compute event intervals across different slaves with nanosecond-scale resolution.

### Master Startup Sequence for DC

```mermaid
sequenceDiagram
    participant M as Master
    participant S as Slaves
    M->>S: Init: assign station addresses
    M->>S: BWR to 0x0900 (latch receive times)
    M->>S: FPRD 0x0900..0x090C, 0x0918 (read timestamps)
    M->>M: Compute delays and offsets
    M->>S: FPWR 0x0928 (delay), 0x0920 (offset)
    M->>S: Cyclic ARMW/FRMW drift compensation begins
    M->>S: Wait until 0x092C below threshold
    M->>S: Write 0x09A0, 0x0990, 0x0981 (SYNC0 setup)
    M->>S: Request Safe-Op then Op
```

1. **Detect DC-capable slaves** by reading the DC feature flags (register 0x0008 features, or the ESI `DC` entries).
2. **Select the reference clock** (normally the first DC-capable slave).
3. **Measure delays** (BWR 0x0900, read timestamps, compute).
4. **Write offsets and delays.**
5. **Start drift compensation** with cyclic ARMW/FRMW in the process data frame.
6. **Wait for convergence** by monitoring the system time difference registers.
7. **Configure SYNC0/SYNC1** through the 0x09xx registers (or through the ESI-defined DC operation mode, which lists the register values and enable flags).
8. **Set 0x1C32/0x1C33** parameters (synchronization type, cycle time, shift time) via CoE.
9. **Request Safe-Op and Op.** Many DC slaves verify their configuration at this stage; invalid settings result in AL Status Codes 0x0030 to 0x0037.

### ESI DC Configuration

The ESI file declares the DC modes of a device, for example:

```xml
<Dc>
  <OpMode>
    <Name>DCSync</Name>
    <Desc>DC-Synchron</Desc>
    <AssignActivate>#x0300</AssignActivate>
    <CycleTimeSync0 Factor="1">0</CycleTimeSync0>
    <ShiftTimeSync0 Input="1">0</ShiftTimeSync0>
  </OpMode>
  <OpMode>
    <Name>FreeRun</Name>
    <Desc>Free Run</Desc>
    <AssignActivate>#x0000</AssignActivate>
  </OpMode>
</Dc>
```

The `AssignActivate` value is written to the Activation register (0x0981 and 0x0980 area, as defined by the device) to enable SYNC0. `CycleTimeSync0 Factor` states the multiple of the master cycle at which SYNC0 should fire. Exact attribute semantics are defined in ETG.2000.

### Master-Side Code Example

The following SOEM-style sketch configures DC and SYNC0 on all DC-capable slaves. API names and behavior vary by SOEM version.

```c
#include "ethercat.h"

#define CYCLE_NS 1000000   /* 1 ms */

int setup_dc(void)
{
    /* Measure delays, write offsets and delays, start reference clock handling */
    if (!ec_configdc())
        return -1;

    /* Enable SYNC0 for every DC-capable slave with a 1 ms cycle and no shift */
    for (int i = 1; i <= ec_slavecount; i++) {
        if (ec_slave[i].hasdc) {
            ec_dcsync0(i, TRUE, CYCLE_NS, 0);
        }
    }
    return 0;
}

/* Cyclic task: send process data, then correct the master timer from DC time */
void cyclic_step(int64 *toff)
{
    ec_send_processdata();
    int wkc = ec_receive_processdata(EC_TIMEOUTRET);
    (void)wkc;

    /* ec_DCtime is the reference clock time captured from the ARMW/FRMW datagram */
    ec_sync(ec_DCtime, CYCLE_NS, toff);    /* PI-style offset for the next sleep */
}
```

**Output** (illustrative)

```text
DC capable : 1 (all slaves)
Slave 1 hasdc=1 delay=0 ns
Slave 2 hasdc=1 delay=612 ns
Slave 3 hasdc=1 delay=1240 ns
SYNC0 enabled, cycle 1000000 ns
```

### Accuracy Considerations

| Source of error | Effect | Mitigation |
| --- | --- | --- |
| Timestamp resolution | ESC counts in 10 ns steps in many designs | Rely on PLL averaging and filter depth |
| PHY latency variation | Fixed latency differs per PHY and per port; MII/RMII differences | Use PHYs with deterministic latency; ESC data sheets list required corrections |
| Cable length uncertainty | Propagation is about 5 ns per meter | Delay measurement compensates automatically |
| Temperature drift of oscillators | Changing clock speed | Continuous drift compensation |
| Filter depth setting | Long filters converge slowly but reduce noise | Tune 0x0934 for the application |
| Master jitter | Affects frame arrival relative to SYNC0, not the SYNC0 event itself | Adequate master shift; a DC-synchronous master |
| Long lines with many slaves | Error accumulation over many hops | Reference clock in the middle of the network is supported by some masters [Inference: benefit depends on implementation] |

### Redundancy and Hot Connect

- With **cable redundancy**, the delay measurement can be repeated for both directions, and the reference clock stays valid as long as it is reachable. If the reference clock is lost, the master must select a new one and re-run the process.
- With **Hot Connect groups**, slaves that appear at runtime need their own delay and offset calculation, and their drift compensation must converge before they enter DC-synchronous operation. Some masters exclude such groups from DC or run them in SM-synchronous mode.
- Masters should re-measure delays after any topology change since propagation values depend on the position of each device.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| AL Status Code 0x0030-0x0037 on Safe-Op or Op request | Invalid SYNC0/SYNC1 cycle or latch configuration | Compare cycle time in 0x09A0 and 0x1C32:2 with the slave's minimum cycle |
| Code 0x0032 (PLL error) | Clock not locked, ARMW/FRMW not sent or too rare | Verify DC datagram is present each cycle; monitor 0x092C |
| Code 0x001A / 0x002C (synchronization or fatal sync error) | SYNC0 missing or process data arrives after SYNC0 | Increase master shift; check jitter |
| Growing 0x092C values | Drift compensation not running or lost frames | Check WKC of the ARMW/FRMW datagram |
| SM event missed counter (0x1C32:0x0B) increases | Frame arrives too late or too early relative to SYNC0 | Adjust master send offset |
| Jitter in outputs despite DC | Slave application not triggered by SYNC0 | Confirm 0x1C32:1 = DC mode and that the ESI OpMode was activated |
| Unstable delays after cable change | Delays not re-measured | Restart network configuration |

Useful register checks: 0x0910 (system time, compare across slaves), 0x092C (mean difference), 0x0932 (speed counter difference), 0x0981 (activation), and 0x09A0 (SYNC0 cycle). Wireshark can display the ARMW/FRMW datagrams and the times they carry.

### Design Considerations

**Key Points**

- Put a DC-capable slave with stable oscillator and low PHY jitter first in the line, since it becomes the reference clock.
- Send the drift compensation datagram **every cycle** at a fixed position in the frame.
- Delay SYNC0 start until clocks have converged, and align the start time to a multiple of the cycle time.
- Choose the DC cycle time as an integer multiple (or exact divisor) of the master cycle, following the ESI `Factor` guidance.
- Use SYNC1 or shift times to separate input sampling and output application when control loops need it.
- Leave a timing margin between the master send instant and SYNC0 equal to worst-case master jitter plus frame travel and slave processing time.
- Do not mix devices that require DC and devices that require free-run in a way that the shared cycle time violates either device's constraints; check 0x1C32:5 (minimum cycle time) for every slave.
- Timing behavior, register widths, and error handling differ among ESC families and stacks; verify against the ESC data sheet and device manual.

### Common Pitfalls

- **Skipping the convergence wait**: Enabling SYNC0 while clocks still differ by microseconds leads to sync errors at Safe-Op.
- **Start time in the past**: A SYNC0 start time earlier than current system time may cause immediate or irregular first pulses or a configuration error.
- **Master cycle not locked to DC**: A free-running master timer slowly walks across SYNC0 and eventually delivers data after the deadline.
- **Wrong reference clock**: Choosing a slave without DC support, or one placed behind non-DC devices, gives inaccurate delays.
- **Ignoring ESC-specific corrections**: Some ESC and PHY combinations require additional fixed delay corrections in the delay calculation.
- **Mixing time bases**: Treating system time as a wall-clock time and overlooking its offset from the epoch when comparing to external timestamps.
- **Truncating 64-bit time to 32 bits**: 32-bit system time wraps after roughly 4.29 seconds (in ns), so tools must handle rollover.

$$T_{wrap,32} = \frac{2^{32}}{10^9}\ \text{s} \approx 4.29\ \text{s}$$

### Conclusion

Distributed Clocks combines three mechanisms: propagation delay measurement, offset compensation, and continuous drift compensation. Together they give every slave a shared system time with sub-microsecond alignment, from which SYNC0/SYNC1 pulses and latch timestamps are derived. Configured through the ESC's 0x09xx registers, the CoE synchronization objects 0x1C32 and 0x1C33, and the ESI DC operation modes, DC lets slave applications act on a common time base rather than on frame arrival. A robust implementation selects a good reference clock, compensates drift every cycle, waits for convergence, starts SYNC0 on a cycle-aligned future time, and locks the master's own cycle to the DC time base.

**Related Topics**

- ESC Register Map (0x0900 to 0x09FF DC Registers)
- Synchronization Modes and Objects 0x1C32 / 0x1C33
- ARMW and FRMW Datagrams
- Master Timer Control and DC-Synchronous Master Design
- ESI Dc OpMode Configuration
- CiA 402 Cyclic Synchronous Modes and Touch Probe
- Cable Redundancy and Reference Clock Handover
- EtherCAT and IEEE 1588 PTP Integration
- PHY Latency and Delay Compensation
- Wireshark and Analyzer-Based DC Diagnostics