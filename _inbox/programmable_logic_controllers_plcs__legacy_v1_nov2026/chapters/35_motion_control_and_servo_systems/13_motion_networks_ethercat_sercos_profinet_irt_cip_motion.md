## Motion Networks (EtherCAT, SERCOS, PROFINET IRT, CIP Motion)

<syllabot_broad_topic/>

Motion networks are real-time industrial Ethernet systems that connect a motion controller (a PLC, a motion CPU, or a PC-based controller) to servo drives, I/O, and encoders. They carry setpoints and feedback with deterministic timing and tight clock synchronization, so several axes can follow coordinated trajectories (gearing, camming, interpolated paths).

This reference covers four families:

- **EtherCAT**: a summation-frame, processing-on-the-fly protocol.
- **SERCOS III**: a time-slotted (TDMA) ring/line protocol.
- **PROFINET IRT**: a scheduled, bandwidth-reserving class of PROFINET.
- **CIP Motion**: PTP-synchronized, time-stamped motion over EtherNet/IP.

> Disclaimer: Performance figures (cycle times, jitter, forwarding delays) are typical or specification-level values. Actual behavior varies with hardware, firmware, topology, cable length, and master implementation. Verify against the current vendor and standards documents before design decisions.

---

### Role of the Network in a Motion System

#### Cascaded Control Loops

A servo axis normally runs three nested loops:

| Loop | Typical update period | Typical location |
| --- | --- | --- |
| Current/torque loop | 31.25 – 125 µs | Always in the drive |
| Velocity loop | 125 µs – 1 ms | Usually in the drive |
| Position loop | 125 µs – several ms | Drive or controller, depending on the interface |

The network interface level determines which loops the controller closes and therefore how demanding the network is:

| Interface level | Setpoint sent by controller | Loops closed in controller | Network demand |
| --- | --- | --- | --- |
| Torque/current | Torque or current | Position and velocity | Very high (shortest cycle, lowest jitter) |
| Velocity | Speed | Position | High |
| Position (cyclic synchronous) | Target position | None (drive closes all) | Moderate; drive interpolates between updates |
| Drive-based positioning | Target + profile parameters | None | Low; trajectory generated in the drive |

#### Performance Metrics

- **Cycle time** $T_c$: period of the cyclic exchange of process data.
- **Jitter** $\Delta t_j$: variation of the actual cycle or sampling instant around its nominal value.
- **Latency**: delay from a setpoint being computed to the drive applying it (plus the feedback path).
- **Synchronization accuracy**: maximum time offset between the clocks of any two nodes.
- **Determinism**: bounded, predictable worst-case delay, independent of non-real-time traffic.

A timing error converts directly into a position error at speed $v$:

$$\epsilon_x = v \cdot \Delta t_j$$

At $v = 1\,\text{m/s}$ and $\Delta t_j = 1\,\mu\text{s}$, $\epsilon_x = 1\,\mu\text{m}$.

Velocity estimated from positions is quantized by the cycle time:

$$\Delta v_{min} = \frac{\Delta x_{min}}{T_c}$$

With a 20-bit encoder ($2^{20}$ counts/rev) and $T_c = 250\,\mu\text{s}$, one count corresponds to $\approx 3.8\times10^{-3}$ rev/s ($\approx 0.23$ rpm). Shorter cycles worsen velocity resolution unless filtered or computed from high-resolution drive-side data.

#### Wire Time on 100 Mbit/s Ethernet

$$t_{wire} = \frac{8\,(L_{frame} + 20)}{R}, \qquad R = 100\times10^{6}\ \text{bit/s}$$

$L_{frame}$ is the frame length from destination MAC through FCS. The 20 bytes are the preamble/SFD (8) and inter-frame gap (12). One byte takes 80 ns on 100 Mbit/s. A minimum-size frame (64 bytes) occupies $\frac{8 \cdot 84}{10^8} = 6.72\,\mu\text{s}$.

#### Real-Time Ethernet Techniques

| Technique | Used by | Principle |
| --- | --- | --- |
| Summation frame / processing on the fly | EtherCAT | One frame passes all nodes; each node reads and writes its portion in hardware |
| TDMA with time slots | SERCOS III, PROFINET IRT | Cycle divided into reserved real-time and open (non-real-time) intervals |
| Priority tagging (VLAN priority) | PROFINET RT | Real-time frames get higher priority; no hard guarantee |
| Time-stamped, PTP-synchronized UDP | CIP Motion | Controller and drive share a clock; commands carry time stamps; drive interpolates |

---

### EtherCAT

#### Standards and Ecosystem

- Standardized as IEC 61158 Type 12 and IEC 61784-2 CPF 12; maintained by the EtherCAT Technology Group (ETG).
- Slave nodes use an **EtherCAT Slave Controller (ESC)**, implemented as an ASIC, FPGA IP core, or microcontroller with integrated ESC (for example Beckhoff ET1100/ET1200, Microchip LAN9252).
- The master uses a standard Ethernet MAC; the real-time behavior comes from the software stack and OS scheduling.
- Drive profile: **CiA 402** (IEC 61800-7-201/301) over CANopen over EtherCAT (CoE), or Sercos over EtherCAT (SoE).

#### Operating Principle

The master sends one Ethernet frame (EtherType `0x88A4`, optionally UDP-encapsulated) that contains one or more **datagrams**. Each ESC reads outputs addressed to it, inserts input data, and forwards the frame with a delay of a few hundred ns to about 1 µs [Inference: device- and PHY-dependent]. The last node in a line loops the frame back, and the frame returns through the same full-duplex cable to the master.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Arial, Helvetica, sans-serif">
<title>EtherCAT processing on the fly in a line topology (svg_diagram)</title>
<rect x="0" y="0" width="780" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">EtherCAT line topology: processing on the fly (svg_diagram)</text>
<rect x="20" y="60" width="120" height="90" rx="6" fill="#dbe9f6" stroke="#1f4e79" stroke-width="2" />
<text x="80" y="95" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">EtherCAT</text>
<text x="80" y="113" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Master</text>
<text x="80" y="134" text-anchor="middle" font-size="11" fill="#333333">standard MAC</text>
<rect x="210" y="60" width="120" height="90" rx="6" fill="#e2f0d9" stroke="#38761d" stroke-width="2" />
<text x="270" y="92" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Slave 1</text>
<text x="270" y="112" text-anchor="middle" font-size="11" fill="#333333">ESC: read outputs</text>
<text x="270" y="128" text-anchor="middle" font-size="11" fill="#333333">write inputs</text>
<rect x="370" y="60" width="120" height="90" rx="6" fill="#e2f0d9" stroke="#38761d" stroke-width="2" />
<text x="430" y="92" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Slave 2</text>
<text x="430" y="112" text-anchor="middle" font-size="11" fill="#333333">ESC: read outputs</text>
<text x="430" y="128" text-anchor="middle" font-size="11" fill="#333333">write inputs</text>
<rect x="530" y="60" width="120" height="90" rx="6" fill="#e2f0d9" stroke="#38761d" stroke-width="2" />
<text x="590" y="92" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Slave 3</text>
<text x="590" y="112" text-anchor="middle" font-size="11" fill="#333333">ESC: read outputs</text>
<text x="590" y="128" text-anchor="middle" font-size="11" fill="#333333">write inputs</text>
<line x1="140" y1="88" x2="208" y2="88" stroke="#1f4e79" stroke-width="2" marker-end="url(#ah)" />
<line x1="330" y1="88" x2="368" y2="88" stroke="#1f4e79" stroke-width="2" marker-end="url(#ah)" />
<line x1="490" y1="88" x2="528" y2="88" stroke="#1f4e79" stroke-width="2" marker-end="url(#ah)" />
<line x1="208" y1="124" x2="142" y2="124" stroke="#c55a11" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#ah2)" />
<line x1="368" y1="124" x2="332" y2="124" stroke="#c55a11" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#ah2)" />
<line x1="528" y1="124" x2="492" y2="124" stroke="#c55a11" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#ah2)" />
<path d="M650,88 C700,88 700,124 652,124" fill="none" stroke="#c55a11" stroke-width="2" marker-end="url(#ah2)" />
<text x="715" y="110" font-size="11" fill="#c55a11">auto</text>
<text x="715" y="124" font-size="11" fill="#c55a11">loop-back</text>
<text x="20" y="178" font-size="12" fill="#1f4e79">Solid arrows: forward path</text>
<text x="230" y="178" font-size="12" fill="#c55a11">Dashed arrows: return path (same full-duplex cable)</text>
<rect x="60" y="200" width="90" height="34" fill="#d9d9d9" stroke="#555555" />
<text x="105" y="221" text-anchor="middle" font-size="11" fill="#111111">Eth hdr 14 B</text>
<rect x="150" y="200" width="60" height="34" fill="#cfe2f3" stroke="#555555" />
<text x="180" y="221" text-anchor="middle" font-size="11" fill="#111111">ECAT 2 B</text>
<rect x="210" y="200" width="80" height="34" fill="#fff2cc" stroke="#555555" />
<text x="250" y="221" text-anchor="middle" font-size="11" fill="#111111">Dgram hdr 10 B</text>
<rect x="290" y="200" width="300" height="34" fill="#d9ead3" stroke="#555555" />
<text x="440" y="221" text-anchor="middle" font-size="11" fill="#111111">Process data (slave 1 ... slave N)</text>
<rect x="590" y="200" width="60" height="34" fill="#fce5cd" stroke="#555555" />
<text x="620" y="221" text-anchor="middle" font-size="11" fill="#111111">WKC 2 B</text>
<rect x="650" y="200" width="60" height="34" fill="#d9d9d9" stroke="#555555" />
<text x="680" y="221" text-anchor="middle" font-size="11" fill="#111111">FCS 4 B</text>
<text x="390" y="272" text-anchor="middle" font-size="12" fill="#333333">One frame per cycle: each ESC modifies it in hardware as it passes, then the last node returns it.</text>
</svg>

#### Datagram Commands and Addressing

Each datagram has a 10-byte header (command, index, 32-bit address, length/flags, IRQ), the data, and a 2-byte **working counter (WKC)**.

| Command family | Addressing | Typical use |
| --- | --- | --- |
| APRD / APWR / APRW | Auto-increment (position in ring) | Bus scanning at startup |
| FPRD / FPWR / FPRW | Configured station address | Register and mailbox access |
| BRD / BWR / BRW | Broadcast | Reading AL status of all slaves, resetting registers |
| LRD / LWR / LRW | Logical (32-bit logical address space) | Cyclic process data via FMMUs |
| ARMW / FRMW | Auto-increment or configured | Distributed Clocks time distribution |

The payload limit of one datagram in a standard frame is 1486 bytes of data (1500-byte Ethernet payload minus the 2-byte EtherCAT header and 12 bytes of datagram overhead).

**Working counter rules**: each slave increments the WKC by 1 for a successful read and by 2 for a successful write (3 for both with LRW). The master compares the returned WKC with the expected value to detect missing or failed slaves.

#### ESC Building Blocks

- **DPRAM**: process data RAM (for example 8 KB on the ET1100) plus registers.
- **FMMU (Fieldbus Memory Management Unit)**: maps a slice of the 32-bit logical address space onto physical ESC memory, with bit-level granularity.
- **SyncManager (SM)**: manages consistent, handshake-controlled access to a memory area. By convention SM0/SM1 are mailbox out/in and SM2/SM3 are process data outputs/inputs.
- **Mailbox**: acyclic, acknowledged channel for CoE, SoE, FoE, EoE, AoE, and VoE.

#### EtherCAT State Machine

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> PreOp: IP
    PreOp --> SafeOp: PS
    SafeOp --> Op: SO
    Op --> SafeOp: OS
    SafeOp --> PreOp: SP
    PreOp --> Init: PI
    Init --> Bootstrap: IB
    Bootstrap --> Init: BI
```

| State | Mailbox | Process data | Notes |
| --- | --- | --- | --- |
| Init | No | No | Station addresses and mailbox SMs configured |
| Pre-Operational | Yes | No | SDO configuration (PDO mapping, modes) happens here |
| Safe-Operational | Yes | Inputs only | Outputs held in safe state; DC and SM2/SM3 are set up |
| Operational | Yes | Inputs and outputs | Drive follows controller outputs |
| Bootstrap | Yes (FoE) | No | Firmware update |

#### Distributed Clocks (DC)

DC gives every DC-capable slave a common 64-bit (some ESCs 32-bit) time in nanoseconds, with epoch 1 January 2000. The first DC-capable slave is the **reference clock**. Synchronization has three steps:

1. **Propagation delay measurement.** The master writes to register `0x0900` by broadcast, which makes every ESC latch the arrival time of the frame on each port. In a line topology, slave $k$ records a forward timestamp $t_{k,0}$ and a return timestamp $t_{k,1}$, so $\Delta_k = t_{k,1} - t_{k,0}$. The delay between adjacent slaves is:

$$d_{k,k+1} = \frac{\Delta_k - \Delta_{k+1}}{2}$$

This assumes symmetric forward and return paths.

2. **Offset compensation.** The master computes and writes the system time offset (register `0x0920`) so that local time plus offset equals system time:

$$o_k = t_{ref,0} + d_{ref \to k} - t_{k,0}$$

3. **Drift compensation.** Crystals drift (for example $\pm 100$ ppm, which gives up to 100 ns of error per millisecond). The master periodically distributes the reference time with an ARMW/FRMW datagram so each slave's local clock adjusts its rate.

With synchronized clocks, the slave starts its local control loop and latches inputs on **SYNC0** (and optionally SYNC1) pulses. A **shift time** offsets SYNC0 relative to frame arrival so outputs are guaranteed to be present before SYNC0 fires. Reported synchronization jitter is typically well below 1 µs [Inference: topology and hardware dependent].

#### CANopen over EtherCAT (CoE) and CiA 402

CoE carries the CANopen object dictionary over EtherCAT:

- **SDO** (acyclic, mailbox) for parameters.
- **PDO** (cyclic, process data) for real-time values. SyncManager PDO assignment objects are `0x1C12` (outputs, SM2) and `0x1C13` (inputs, SM3); RxPDO mapping objects start at `0x1600` and TxPDO mapping objects at `0x1A00`.

Common CiA 402 objects:

| Index | Name | Type | Direction |
| --- | --- | --- | --- |
| `0x6040` | Controlword | UINT16 | Master → drive |
| `0x6041` | Statusword | UINT16 | Drive → master |
| `0x6060` | Modes of operation | INT8 | Master → drive |
| `0x6061` | Modes of operation display | INT8 | Drive → master |
| `0x607A` | Target position | INT32 | Master → drive |
| `0x60FF` | Target velocity | INT32 | Master → drive |
| `0x6071` | Target torque | INT16 | Master → drive |
| `0x6064` | Position actual value | INT32 | Drive → master |
| `0x606C` | Velocity actual value | INT32 | Drive → master |
| `0x6077` | Torque actual value | INT16 | Drive → master |
| `0x6502` | Supported drive modes | UINT32 | Read-only capability |

Modes of operation (`0x6060`): 1 = Profile Position, 3 = Profile Velocity, 4 = Profile Torque, 6 = Homing, 7 = Interpolated Position, 8 = **Cyclic Synchronous Position (CSP)**, 9 = Cyclic Synchronous Velocity (CSV), 10 = Cyclic Synchronous Torque (CST). In CSP, the controller streams a target position every cycle and the drive closes the position, velocity, and current loops, with interpolation if its internal loops are faster.

```mermaid
stateDiagram-v2
    [*] --> SwitchOnDisabled
    SwitchOnDisabled --> ReadyToSwitchOn: CW 0x0006
    ReadyToSwitchOn --> SwitchedOn: CW 0x0007
    SwitchedOn --> OperationEnabled: CW 0x000F
    OperationEnabled --> SwitchedOn: CW 0x0007
    SwitchedOn --> ReadyToSwitchOn: CW 0x0006
    ReadyToSwitchOn --> SwitchOnDisabled: CW 0x0000
    OperationEnabled --> Fault: fault detected
    Fault --> SwitchOnDisabled: CW 0x0080 rising edge
```

Statusword masks commonly used to decode the state: `(SW & 0x004F) == 0x0040` Switch on disabled; `(SW & 0x006F) == 0x0021` Ready to switch on; `(SW & 0x006F) == 0x0023` Switched on; `(SW & 0x006F) == 0x0027` Operation enabled; `(SW & 0x004F) == 0x0008` Fault.

#### Other Mailbox Protocols and Features

- **SoE**: transports Sercos IDN parameters and drive profile over EtherCAT.
- **EoE**: tunnels standard Ethernet frames (for example IP) through EtherCAT.
- **FoE**: file transfer for firmware.
- **AoE / VoE**: ADS-style and vendor-specific mailbox protocols.
- **FSoE (Safety over EtherCAT)**: black-channel functional safety protocol.
- **Redundancy**: a second master port closes the line into a ring (cable redundancy); a broken cable causes a topology change handled without losing the cycle.
- **Hot connect**: ESC-based groups of slaves can be attached or removed at runtime.
- **EtherCAT P**: carries 24 V power and EtherCAT communication on the same four-wire cable.
- **EtherCAT G / G10**: gigabit-class physical layers published by ETG for higher bandwidth; check ETG for current status and device availability.

#### Cycle-Time Estimation

$$T_{c,min} \approx t_{wire} + \sum_{i=1}^{N}\left(t_{fwd,i} + t_{ret,i}\right) + 2\,t_{cable} + t_{master}$$

**Example**: 30 drives, each with 20 bytes of outputs and 20 bytes of inputs, mapped into one LRW datagram.

- Data: $30 \times 40 = 1200$ bytes.
- Frame: $14 + 2 + 10 + 1200 + 2 + 4 = 1232$ bytes.
- $t_{wire} = \frac{8 \times (1232 + 20)}{10^8} = 100.16\,\mu\text{s}$.
- Forward plus return through 30 nodes at about 1 µs per node: $\approx 30\,\mu\text{s}$ [Inference: device dependent].
- Cable: 30 hops × 5 m × 5 ns/m, doubled for the return path: $\approx 1.5\,\mu\text{s}$.
- Master software overhead: assume $20\,\mu\text{s}$ (very platform dependent).
- $T_{c,min} \approx 100.16 + 30 + 1.5 + 20 \approx 152\,\mu\text{s}$.

A practical choice would be $T_c = 250\,\mu\text{s}$, giving bandwidth utilization $U = \frac{100.16}{250} \approx 40\%$ and margin for master jitter and acyclic mailbox traffic.

#### Master Example: CSP with SOEM

The following is a condensed C example using the open-source SOEM master on Linux. It maps a CiA 402 drive, enables it through the CiA 402 state machine, and streams a ramp in CSP mode at a 250 µs cycle. It requires root or `CAP_NET_RAW`, and a PREEMPT_RT kernel is recommended. Behavior varies by SOEM version, drive vendor, and PDO defaults.

```c
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <sched.h>
#include <sys/mman.h>
#include "ethercat.h"              /* SOEM */

#define NSEC_PER_SEC   1000000000LL
#define CYCLE_NS       250000LL    /* 250 us */
#define SYNC0_SHIFT_NS 50000LL     /* SYNC0 offset relative to cycle start */

#pragma pack(push, 1)
typedef struct {
    uint16_t controlword;          /* 0x6040:00 */
    int8_t   mode_of_op;           /* 0x6060:00 */
    int32_t  target_position;      /* 0x607A:00 */
} drive_rxpdo_t;                   /* master -> drive */

typedef struct {
    uint16_t statusword;           /* 0x6041:00 */
    int8_t   mode_display;         /* 0x6061:00 */
    int32_t  actual_position;      /* 0x6064:00 */
} drive_txpdo_t;                   /* drive -> master */
#pragma pack(pop)

static char IOmap[4096];
static volatile int running = 1;

static int sdo_wr(uint16 slave, uint16 idx, uint8 sub, int size, void *val)
{
    return ec_SDOwrite(slave, idx, sub, FALSE, size, val, EC_TIMEOUTRXM);
}

/* Called by SOEM during the PRE-OP -> SAFE-OP transition. */
static int drive_setup(uint16 slave)
{
    uint8_t  zero = 0, n1 = 1, n3 = 3;
    uint16_t rx_pdo = 0x1600, tx_pdo = 0x1A00;
    uint32_t m;

    /* RxPDO 0x1600: controlword, mode of operation, target position */
    sdo_wr(slave, 0x1C12, 0, 1, &zero);
    sdo_wr(slave, 0x1600, 0, 1, &zero);
    m = 0x60400010; sdo_wr(slave, 0x1600, 1, 4, &m);
    m = 0x60600008; sdo_wr(slave, 0x1600, 2, 4, &m);
    m = 0x607A0020; sdo_wr(slave, 0x1600, 3, 4, &m);
    sdo_wr(slave, 0x1600, 0, 1, &n3);
    sdo_wr(slave, 0x1C12, 1, 2, &rx_pdo);
    sdo_wr(slave, 0x1C12, 0, 1, &n1);

    /* TxPDO 0x1A00: statusword, mode display, actual position */
    sdo_wr(slave, 0x1C13, 0, 1, &zero);
    sdo_wr(slave, 0x1A00, 0, 1, &zero);
    m = 0x60410010; sdo_wr(slave, 0x1A00, 1, 4, &m);
    m = 0x60610008; sdo_wr(slave, 0x1A00, 2, 4, &m);
    m = 0x60640020; sdo_wr(slave, 0x1A00, 3, 4, &m);
    sdo_wr(slave, 0x1A00, 0, 1, &n3);
    sdo_wr(slave, 0x1C13, 1, 2, &tx_pdo);
    sdo_wr(slave, 0x1C13, 0, 1, &n1);
    return 1;
}

static uint16_t cia402_next_cw(uint16_t sw)
{
    if ((sw & 0x004F) == 0x0008) return 0x0080;   /* Fault -> reset        */
    if ((sw & 0x004F) == 0x0040) return 0x0006;   /* Switch on disabled    */
    if ((sw & 0x006F) == 0x0021) return 0x0007;   /* Ready to switch on    */
    if ((sw & 0x006F) == 0x0023) return 0x000F;   /* Switched on -> enable */
    return 0x000F;                                /* Operation enabled     */
}

int main(int argc, char *argv[])
{
    const char *ifname = (argc > 1) ? argv[1] : "eth0";
    struct sched_param sp = { .sched_priority = 80 };
    struct timespec ts;
    int32_t target = 0, step = 100;   /* counts per cycle */
    int enabled = 0;

    sched_setscheduler(0, SCHED_FIFO, &sp);
    mlockall(MCL_CURRENT | MCL_FUTURE);

    if (!ec_init(ifname))               { fprintf(stderr, "No socket on %s\n", ifname); return 1; }
    if (ec_config_init(FALSE) <= 0)     { fprintf(stderr, "No slaves found\n"); ec_close(); return 1; }

    ec_slave[1].PO2SOconfig = drive_setup;      /* hook before mapping */
    ec_config_map(&IOmap);
    ec_configdc();                              /* delay + offset measurement */
    ec_dcsync0(1, TRUE, CYCLE_NS, SYNC0_SHIFT_NS);

    ec_statecheck(0, EC_STATE_SAFE_OP, EC_TIMEOUTSTATE * 4);

    int expected_wkc = ec_group[0].outputsWKC * 2 + ec_group[0].inputsWKC;
    drive_rxpdo_t *rx = (drive_rxpdo_t *)ec_slave[1].outputs;
    drive_txpdo_t *tx = (drive_txpdo_t *)ec_slave[1].inputs;

    /* Request OP, keep exchanging process data while the slave transitions */
    ec_slave[0].state = EC_STATE_OPERATIONAL;
    ec_send_processdata();
    ec_receive_processdata(EC_TIMEOUTRET);
    ec_writestate(0);
    for (int i = 0; i < 200 && ec_slave[0].state != EC_STATE_OPERATIONAL; i++) {
        ec_send_processdata();
        ec_receive_processdata(EC_TIMEOUTRET);
        ec_statecheck(0, EC_STATE_OPERATIONAL, 5000);
    }
    if (ec_slave[0].state != EC_STATE_OPERATIONAL) { fprintf(stderr, "OP not reached\n"); ec_close(); return 1; }

    clock_gettime(CLOCK_MONOTONIC, &ts);
    while (running) {
        ts.tv_nsec += CYCLE_NS;
        while (ts.tv_nsec >= NSEC_PER_SEC) { ts.tv_nsec -= NSEC_PER_SEC; ts.tv_sec++; }
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL);

        ec_send_processdata();
        int wkc = ec_receive_processdata(EC_TIMEOUTRET);
        if (wkc < expected_wkc) continue;           /* lost datagram: skip cycle */

        rx->controlword = cia402_next_cw(tx->statusword);
        rx->mode_of_op  = 8;                        /* CSP */

        if ((tx->statusword & 0x006F) == 0x0027) {  /* Operation enabled */
            if (!enabled) { target = tx->actual_position; enabled = 1; }
            target += step;
        } else {
            target = tx->actual_position;           /* avoid a jump on enable */
            enabled = 0;
        }
        rx->target_position = target;
    }

    ec_slave[0].state = EC_STATE_INIT;
    ec_writestate(0);
    ec_close();
    return 0;
}
```

Production code should additionally align the application loop to the DC time (for example by adjusting the sleep target with a PI controller on the DC offset), handle fault recovery, and enforce position, velocity, and following-error limits.

**Output** (illustrative console log if a print statement is added on each state change):

```text
Slaves found and configured: 1
Slave 1 'EXAMPLE-SERVO' outputs=7 bytes inputs=7 bytes DC=yes
All slaves reached SAFE_OP
All slaves reached OPERATIONAL
cycle 0001 SW=0x0250 (Switch on disabled)   CW->0x0006
cycle 0002 SW=0x0231 (Ready to switch on)   CW->0x0007
cycle 0003 SW=0x0233 (Switched on)          CW->0x000F
cycle 0004 SW=0x0237 (Operation enabled)    target = actual + 100
```

#### Useful ESC Registers for Diagnostics

| Address | Name | Use |
| --- | --- | --- |
| `0x0130` / `0x0134` | AL Status / AL Status Code | Current state and error reason |
| `0x0300` – `0x0313` | RX error and lost-link counters | Locate bad cables or connectors |
| `0x0900` – `0x090C` | Receive time per port | Propagation delay measurement |
| `0x0910` | System time | Current DC time |
| `0x0920` / `0x0928` | System time offset / delay | DC compensation values |
| `0x092C` | System time difference | Sync quality (smaller is better) |
| `0x0981` | Sync activation | Enable SYNC0/SYNC1 |
| `0x0990` | Start time of cyclic operation | First SYNC0 instant |
| `0x09A0` / `0x09A4` | SYNC0 / SYNC1 cycle time | Configured sync periods |

**Key Points**

- One frame per cycle serves all nodes, so bandwidth utilization is high even for small data per node.
- Slaves need ESC hardware; the master does not.
- Distributed Clocks, not the frame arrival time, provide the sub-microsecond synchronization.
- CiA 402 CSP is the dominant motion interface; PDO mapping and DC settings must match drive capabilities.
- Cycle time is bounded by frame wire time plus node forwarding delays.

---

### SERCOS

#### History and Standards

- **SERCOS I/II** (SErial Real-time COmmunication System): optical-fiber ring, 2–16 Mbit/s, IEC 61491.
- **SERCOS III**: Ethernet-based (100 Mbit/s) with real-time and non-real-time channels; IEC 61158 Type 19 and IEC 61784-2 CPF 16, EtherType `0x88CD`. Drive profile mapping is in IEC 61800-7-204.
- Maintained by Sercos International. Slaves need Sercos-capable hardware (ASIC or FPGA IP core). Masters can use standard Ethernet controllers, though very short cycles generally rely on dedicated hardware support [Inference].

#### Cycle Structure

Each communication cycle is divided into time slots. Cycle times per the Sercos III specification range from 31.25 µs, 62.5 µs, 125 µs, and 250 µs up to 65 ms (multiples of 250 µs).

| Element | Sent by | Purpose |
| --- | --- | --- |
| **MST** (Master Synchronization Telegram) | Master | Defines the cycle start; carries phase and cycle counter; synchronizes all slaves |
| **MDT0–MDT3** (Master Data Telegrams) | Master | Setpoints and control words to slaves |
| **AT0–AT3** (Amplifier Telegrams) | Slaves insert data | Feedback and status words; each slave writes only its own field |
| **NRT channel** | Any | Non-real-time traffic (for example IP, service channel via UCC) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="780" height="290" font-family="Arial, Helvetica, sans-serif">
<title>Cyclic time-slot structures: PROFINET IRT and Sercos III (svg_diagram)</title>
<rect x="0" y="0" width="780" height="290" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Cyclic time-slot structures: PROFINET IRT and Sercos III (svg_diagram)</text>
<text x="40" y="62" font-size="13" font-weight="bold" fill="#111111">PROFINET IRT send clock</text>
<rect x="40" y="72" width="245" height="50" fill="#ea9999" stroke="#555555" />
<text x="162" y="95" text-anchor="middle" font-size="12" fill="#111111">Red: IRT frames</text>
<text x="162" y="111" text-anchor="middle" font-size="11" fill="#111111">reserved, scheduled</text>
<rect x="285" y="72" width="70" height="50" fill="#f9cb9c" stroke="#555555" />
<text x="320" y="95" text-anchor="middle" font-size="12" fill="#111111">Orange</text>
<text x="320" y="111" text-anchor="middle" font-size="11" fill="#111111">guard</text>
<rect x="355" y="72" width="385" height="50" fill="#b6d7a8" stroke="#555555" />
<text x="547" y="95" text-anchor="middle" font-size="12" fill="#111111">Green: RT and non-real-time (TCP/IP, LLDP, DCP)</text>
<text x="547" y="111" text-anchor="middle" font-size="11" fill="#111111">open interval</text>
<text x="40" y="162" font-size="13" font-weight="bold" fill="#111111">Sercos III communication cycle</text>
<rect x="40" y="172" width="56" height="50" fill="#9fc5e8" stroke="#555555" />
<text x="68" y="201" text-anchor="middle" font-size="12" fill="#111111">MST</text>
<rect x="96" y="172" width="154" height="50" fill="#6fa8dc" stroke="#555555" />
<text x="173" y="195" text-anchor="middle" font-size="12" fill="#111111">MDT0..MDT3</text>
<text x="173" y="211" text-anchor="middle" font-size="11" fill="#111111">master data</text>
<rect x="250" y="172" width="154" height="50" fill="#a4c2f4" stroke="#555555" />
<text x="327" y="195" text-anchor="middle" font-size="12" fill="#111111">AT0..AT3</text>
<text x="327" y="211" text-anchor="middle" font-size="11" fill="#111111">slave feedback</text>
<rect x="404" y="172" width="336" height="50" fill="#d9d9d9" stroke="#555555" />
<text x="572" y="195" text-anchor="middle" font-size="12" fill="#111111">NRT channel (IP traffic, UCC)</text>
<text x="572" y="211" text-anchor="middle" font-size="11" fill="#111111">open interval</text>
<line x1="40" y1="250" x2="740" y2="250" stroke="#333333" stroke-width="1.5" />
<text x="40" y="270" font-size="11" fill="#333333">t = 0 (cycle start)</text>
<text x="740" y="270" text-anchor="end" font-size="11" fill="#333333">t = T_cycle</text>
<text x="390" y="270" text-anchor="middle" font-size="11" fill="#555555">Proportions illustrative; real phase lengths are derived from the configuration.</text>
</svg>

Slaves lock to the cycle using the MST. Specification-level synchronization jitter is below 1 µs, which depends on the implementation [Inference].

#### Communication Phases

```mermaid
flowchart LR
    CP0["CP0: link check, MST only"] --> CP1["CP1: topology and address detection"]
    CP1 --> CP2["CP2: parameter setup via service channel"]
    CP2 --> CP3["CP3: transition check of parameters"]
    CP3 --> CP4["CP4: cyclic operation"]
    CP4 -. fault or re-init .-> CP0
```

#### Topology and Redundancy

- **Line**: master on one end, last slave closes the line automatically.
- **Ring**: both master ports are used; frames travel in both directions (primary and secondary channel). A single cable break leaves all slaves reachable, with no loss of the real-time cycle.
- **Hot-plug**: slaves can be added or removed at runtime in supported configurations.

#### Parameters, Connections, and Profiles

- Parameters are addressed by **IDN** (Identification Number): standard `S-0-xxxx` and product-specific `P-0-xxxx`.
- Real-time data is organized in **connections**: a producer writes data into a field of an MDT or AT, and one or more consumers read it.
- **Cross communication (CC)**: slave-to-slave data exchange without routing through the master. **Controller-to-controller (C2C)** is also supported.
- **Sercos Communication Profile (SCP)** and function-specific profiles (FSP Drive, FSP IO, and others) define which capabilities a device supports.
- **UCC (Unified Communication Channel)**: IP traffic shares the cable in the NRT channel.
- Safety: CIP Safety on Sercos (often called Sercos Safety).

Selected IDNs for a servo axis:

| IDN | Name | Typical placement |
| --- | --- | --- |
| S-0-0001 | NC cycle time (TNcyc) | Parameter |
| S-0-0002 | Communication cycle time (TScyc) | Parameter |
| S-0-0032 | Primary operation mode | Parameter |
| S-0-0134 | Master control word | MDT |
| S-0-0135 | Drive status word | AT |
| S-0-0036 | Velocity command value | MDT |
| S-0-0040 | Velocity feedback value | AT |
| S-0-0047 | Position command value | MDT |
| S-0-0051 | Position feedback 1 value | AT |

A typical connection setup for a position-controlled axis maps S-0-0134 and S-0-0047 into the MDT connection and S-0-0135 and S-0-0051 into the AT connection. The configuration tool or master generates this during CP2, and then validates it in CP3.

**Key Points**

- Slot-based timing (MST, MDT, AT) makes the real-time behavior predictable, and the NRT interval lets standard Ethernet traffic coexist.
- Ring topology with dual-channel transmission provides redundancy without cycle loss.
- IDNs form a standardized, vendor-spanning parameter model.
- Phase progression CP0 → CP4 is mandatory; parameters can be changed only in the permitted phases.

---

### PROFINET IRT

#### Standards and Conformance Classes

- PROFINET is IEC 61158 Type 10 and IEC 61784-2 CPF 3, maintained by PROFIBUS & PROFINET International (PI).
- **CC-A**: basic RT communication. **CC-B**: adds network diagnostics and topology functions. **CC-C**: adds IRT (Isochronous Real-Time) for motion. PI has also defined a TSN-based class (CC-D); check current specification status.
- Cyclic frames use EtherType `0x8892`. Acyclic services use DCE/RPC over UDP (port 34964). Device discovery and naming use **DCP**, and neighbor detection uses **LLDP**.

#### RT versus IRT

| Aspect | PROFINET RT | PROFINET IRT |
| --- | --- | --- |
| Mechanism | VLAN priority (6) | Reserved, scheduled time slots |
| Send clock | Multiples of 31.25 µs; in practice about 1 ms or more is typical | Planned send clock; motion typically 250 µs – 4 ms [device dependent] |
| Jitter | Depends on other traffic and switches | Below 1 µs (specification-level claim) |
| Hardware | Standard Ethernet MAC | IRT-capable ASIC/FPGA in every device and switch |
| Topology knowledge | Not required | Required (schedule is computed from topology) |

#### Cycle Phases

The send clock is divided into:

- **Red phase (IRT)**: reserved bandwidth for isochronous frames at planned times. No collisions, no other traffic.
- **Orange phase**: guard interval so that non-real-time frames do not extend into the next red phase.
- **Green phase**: open interval for RT_CLASS_1 frames and non-real-time traffic. Large non-real-time frames can be fragmented to fit.

Frame transmission times in the red phase are computed offline by the engineering tool from the topology. Siemens tools expose planning modes labeled "high flexibility" and "high performance". High performance gives the best bandwidth use and requires a fixed topology.

#### Clock Synchronization (PTCP)

The **Precision Transparent Clock Protocol (PTCP)** distributes a common time from a sync master. Each device measures line delays with DelayReq/DelayResp frames and corrects forwarded sync frames with their transit time. All devices in a **sync domain** share the same time base and send-clock grid.

#### Dynamic Frame Packing (DFP)

In line topologies, DFP lets the controller send one packed frame that every device in the line passes through, extracting its own output data and appending its input data. This reduces per-frame overhead and wire time compared with one IRT frame per device.

#### Redundancy

- **MRP (Media Redundancy Protocol, IEC 62439-2)** provides ring redundancy with recovery in the hundreds-of-milliseconds range, which suits RT but not isochronous motion.
- **MRPD (Media Redundancy for Planned Duplication)** sends planned duplicated IRT frames in both directions on a ring so a cable break causes no frame loss, which suits IRT.

#### Connection Establishment

```mermaid
sequenceDiagram
    participant E as Engineering tool
    participant C as IO-Controller
    participant D as IO-Device
    E->>C: Download hardware config, topology, IRT schedule
    C->>D: DCP Identify multicast
    D-->>C: Identify response with name, MAC, IP
    C->>D: DCP Set station name and IP
    C->>D: Connect request via RPC, AR and IO CR setup
    D-->>C: Connect response
    C->>D: Write records for parameters, port data, sync config
    C->>D: Parameter End
    D-->>C: Application Ready
    C->>D: Cyclic IO data, RT or IRT
    D-->>C: Cyclic IO data, RT or IRT
```

Key objects: **AR (Application Relation)** is the overall connection; **CR (Communication Relation)** is a channel within the AR (IO CR for cyclic data, Alarm CR, Record Data CR for acyclic access). **GSDML** is the XML device description imported into the engineering tool.

#### PROFIdrive

PROFIdrive (IEC 61800-7-203) defines drive application classes and standard telegrams. Application classes relevant to motion are those where the controller interpolates centrally (speed or position setpoint interface). Common standard telegrams:

| Telegram | Content (simplified) |
| --- | --- |
| 1 | Speed setpoint/actual, 16 bit; STW1/ZSW1 |
| 2 | Speed setpoint/actual, 32 bit; STW1/ZSW1, STW2/ZSW2 |
| 3 | Speed control, 32 bit, with one position encoder interface (`G1_STW`, `G1_ZSW`, `G1_XIST1`, `G1_XIST2`) |
| 4 | Speed control with two position encoders |
| 5 | Dynamic Servo Control (DSC), one encoder: adds `XERR` and `KPC` |
| 6 | DSC with two encoders |
| 7 / 9 | Basic positioner (drive-side positioning) |
| 102 / 105 / 111 | Vendor-extended telegrams (for example torque reduction, DSC with torque limit, EPOS); vendor specific |

**Dynamic Servo Control (DSC)** moves the final position-loop proportional action into the drive, which runs faster than the bus. The controller sends the speed feed-forward $n_{ff}$, the position error $x_{err}$ at its own sample instant, and the gain $K_{PC}$; the drive computes:

$$n_{set} = n_{ff} + K_{PC}\,x_{err}$$

with $x_{err}$ updated using the drive's own faster feedback. This increases stiffness and reduces the effect of bus latency.

#### Controller Programming Example (SCL, PLCopen-style)

Using a Siemens S7-1500 positioning axis technology object bound to an IRT drive. Instance and tag names are illustrative:

```pascal
// Enable axis with position control
"MC_Power_DB"(Axis      := "Axis_1",
              Enable    := "Cmd".Enable,
              StartMode := 1,      // 1 = position-controlled
              StopMode  := 0);     // 0 = emergency stop

// Fault acknowledgement
"MC_Reset_DB"(Axis    := "Axis_1",
              Execute := "Cmd".Reset,
              Restart := FALSE);

// Active homing
"MC_Home_DB"(Axis     := "Axis_1",
             Execute  := "Cmd".Home,
             Position := 0.0,
             Mode     := 3);       // 3 = active homing

// Absolute move
"MC_MoveAbsolute_DB"(Axis     := "Axis_1",
                     Execute  := "Cmd".Go,
                     Position := 250.0,
                     Velocity := 100.0);
```

Parameter names and enumerations can differ across firmware and technology-object versions; verify in the instruction manual.

**Key Points**

- IRT needs planning: topology, sync domain, send clock, and reserved bandwidth are defined in the engineering tool.
- Every device and switch in the IRT path must support IRT in hardware.
- PTCP provides the shared time base; DFP and MRPD improve efficiency and redundancy.
- PROFIdrive telegrams define the data layout; DSC compensates for bus latency in the position loop.

---

### CIP Motion

#### Standards and Architecture

- CIP (Common Industrial Protocol) is maintained by ODVA. **EtherNet/IP** carries CIP over standard Ethernet/IP (IEC 61158 Type 2, CPF 2).
- **CIP Motion** defines the motion axis object, connection formats, and behavior for drives. It is used in Rockwell Automation Logix systems (Integrated Motion on EtherNet/IP) and by third-party drives that implement it.
- **CIP Sync** uses IEEE 1588 (PTP) to provide **Coordinated System Time (CST)** to all devices.
- Implicit (I/O) messaging uses UDP port 2222; explicit messaging uses TCP/UDP port 44818.

#### Update Model: Controller Plans, Drive Interpolates

The controller's motion planner runs at the **coarse update period** (CUP) of its motion group, for example 2 ms. It sends time-stamped command data (position, velocity, torque, and control bits) to the drive. The drive uses the shared CST to place the command in time and **interpolates** between updates at its own **fine update** rate, for example 125 µs, then closes its position, velocity, and current loops. Feedback and status travel back with time stamps.

Linear interpolation of the position command between updates $k$ and $k+1$:

$$x(t) = x_k + \frac{x_{k+1} - x_k}{T_{cup}}\,(t - t_k), \qquad t_k \le t < t_{k+1}$$

With $T_{cup} = 2\,\text{ms}$ and a drive loop of $125\,\mu\text{s}$, the drive generates $2000/125 = 16$ interpolated references per update. Higher-order (for example cubic Hermite using velocity) interpolation is also possible. Interpolation adds roughly one coarse period of command latency unless compensated by vendor-specific prediction or extrapolation [Inference]. Drives typically tolerate a limited number of missed updates by extrapolating before declaring a fault; the allowed count is vendor and configuration specific.

```mermaid
flowchart LR
    GM["PTP grandmaster clock"]
    subgraph CTRL["Logix controller"]
        PLAN["Motion planner at coarse update period"]
    end
    subgraph DRV["Servo drive"]
        INT["Time-stamped interpolator"] --> POS["Position loop"]
        POS --> VEL["Velocity loop"]
        VEL --> CUR["Current loop"]
    end
    GM -. "CIP Sync IEEE 1588" .-> PLAN
    GM -. "CIP Sync IEEE 1588" .-> INT
    PLAN -- "C2D command with time stamp" --> INT
    CUR -- "D2C feedback and status" --> PLAN
```

#### Connection Content (Simplified)

A CIP Motion connection between the controller and a drive carries, per axis:

- A **connection header** (format revision, update ID or counter, node control/status, time stamp).
- **Cyclic data** (command and feedback values).
- **Event data** (for example registration or marker events with time stamps).
- **Service data** (acyclic axis attribute get/set carried inside the connection).

Exact field layouts depend on connection format and revision; refer to the ODVA specification for definitive details.

#### Network Design Requirements

- Switches should support **IEEE 1588 transparent clock or boundary clock** functionality for accurate CIP Sync.
- **IGMP snooping** is needed if multicast is used for implicit connections, to avoid flooding.
- Topologies: star, linear (device-integrated switches), and **Device Level Ring (DLR)** for single-fault ring redundancy. DLR reconvergence is in the low-millisecond range, with figures around 3 ms cited for small rings [Unverified].
- Time synchronization quality depends on hardware time stamping in each device and the number of PTP hops.

#### Controller Programming Example (Logix Structured Text)

Rockwell Studio 5000 Logix Designer; the axis is an `AXIS_CIP_DRIVE` tag configured in a motion group. Operand lists and enumerations are abbreviated to illustrate usage and can vary by firmware revision; verify in the Motion Instruction Set reference manual.

```pascal
// Enable the servo loop
MSO(Axis01, Axis01_MSO);

// Home using the homing configuration stored in the axis properties
MAH(Axis01, Axis01_MAH);

// Absolute move: trapezoidal or S-curve profile, units per second
MAM(Axis01, Axis01_MAM,
    0,        // Move type: 0 = absolute
    360.0,    // Position
    120.0,    // Speed
    0,        // Speed units: 0 = units per second
    500.0,    // Accel rate
    0,        // Accel units: 0 = units per second^2
    500.0,    // Decel rate
    0,        // Decel units
    1,        // Profile: 1 = S-curve
    5000.0,   // Accel jerk
    5000.0,   // Decel jerk
    0,        // Jerk units
    0, 0, 0, 0, 0, 0);  // Merge, merge speed, lock position/direction, event distance, calculated data
```

Other commonly used instructions: MAJ (jog), MAS (stop), MAG (gearing), MAPC (position cam), MCLM/MCCM (coordinated linear/circular moves).

**Key Points**

- The controller plans at a coarse period; the drive interpolates and closes the fast loops.
- CIP Sync (PTP) provides the shared time base; time stamps tie commands to the drive's clock.
- Standard Ethernet silicon can be used on the drive side, but PTP hardware time stamping is essential for accuracy.
- Network design (PTP-aware switches, multicast control, DLR) is decisive for performance.

---

### Side-by-Side Comparison

| Attribute | EtherCAT | SERCOS III | PROFINET IRT | CIP Motion |
| --- | --- | --- | --- | --- |
| Governing body | ETG | Sercos International | PI | ODVA |
| IEC reference | 61158 Type 12 / CPF 12 | 61158 Type 19 / CPF 16 | 61158 Type 10 / CPF 3 | 61158 Type 2 / CPF 2 |
| Real-time method | Summation frame, on-the-fly | TDMA (MST/MDT/AT/NRT) | TDMA (red/orange/green) | PTP-synchronized time-stamped UDP |
| Sync mechanism | Distributed Clocks (SYNC0/1) | MST-based | PTCP | CIP Sync (IEEE 1588) |
| Typical servo cycle | 100 µs – 1 ms | 31.25 µs – 1 ms | 250 µs – 4 ms | Coarse 0.5 – 32 ms with drive-side fine interpolation |
| Sync accuracy | Typically well below 1 µs | Below 1 µs | Below 1 µs | Sub-µs to about µs, hardware dependent |
| Topology | Line, tree, star, ring (cable redundancy) | Line, ring (redundant) | Line (planned), star; ring via MRP/MRPD | Star, line, DLR |
| Slave hardware | ESC (ASIC/FPGA/MCU) | Sercos ASIC/FPGA IP | IRT ASIC/FPGA | Standard Ethernet MAC plus PTP time stamping |
| Master hardware | Standard MAC | Standard MAC or dedicated hardware | Dedicated IRT hardware | Standard Ethernet |
| Drive profile | CiA 402 (CoE), SoE | Sercos drive profile, IDNs | PROFIdrive | CIP Motion axis object |
| Safety | FSoE, CIP Safety | CIP Safety (Sercos Safety) | PROFIsafe | CIP Safety |
| Non-real-time coexistence | EoE, switch ports | NRT channel (UCC) | Green phase | Same network with QoS |

These ranges are typical, not absolute; performance depends on node count and hardware.

---

### Time-Sensitive Networking and Convergence

TSN is a set of IEEE 802 standards that add deterministic services to standard Ethernet:

- **IEEE 802.1AS**: generalized PTP time synchronization.
- **IEEE 802.1Qbv**: time-aware shaper (scheduled gates).
- **IEEE 802.1Qbu / 802.3br**: frame preemption.
- **IEEE 802.1CB**: frame replication and elimination for redundancy.
- **IEEE 802.1Qcc**: centralized configuration.

The IEC/IEEE 60802 profile targets industrial automation. Industry bodies have published or are developing TSN-based variants (for example PROFINET over TSN, EtherNet/IP over TSN, and TSN use with Sercos and EtherCAT). Check current specification and product availability, as adoption is evolving. OPC UA FX is aimed at controller-to-controller and controller-to-device communication on TSN-capable networks.

---

### Design and Selection Guidelines

1. **Start from the control architecture.** Decide where the position loop is closed (controller or drive) and what the interpolation strategy is. A drive-side position loop with CSP, DSC, or CIP-style interpolation relaxes cycle-time demands.
2. **Compute a cycle-time budget.** Use $t_{wire}$ plus node delays and master overhead, then leave 30–50% margin. Do the same for utilization $U = t_{RT}/T_c$ in TDMA systems.
3. **Match the ecosystem.** Controller vendor, engineering tools, and drive availability often decide the protocol. Mixed fleets favor open, widely implemented standards.
4. **Plan topology and cabling.** Keep within 100 m of Cat5e/Cat6 between nodes (or use fiber), use shielded M12/RJ45 connectors, and observe EMC practice. Prefer line or ring for short wiring; use junction nodes for tree layouts in EtherCAT.
5. **Specify synchronization needs.** CNC interpolation, cams, and printing registration need sub-µs inter-axis sync; simple point-to-point moves tolerate far looser timing.
6. **Decide on redundancy.** Ring options (EtherCAT cable redundancy, Sercos ring, MRPD, DLR) differ in recovery time and cycle impact; choose by the process tolerance for interruption.
7. **Plan diagnostics and safety.** Use the protocol's functional safety profile (FSoE, CIP Safety, PROFIsafe) and ensure the diagnostic tooling exists for the chosen stack.

---

### Commissioning Workflow

| Step | EtherCAT | SERCOS III | PROFINET IRT | CIP Motion |
| --- | --- | --- | --- | --- |
| 1. Description files | Import ESI XML | Load device description and profile | Import GSDML | Import EDS or Add-On Profile |
| 2. Topology | Scan network | Detect in CP1 | Define in topology editor | Assign IP addresses; define switches |
| 3. Timing | Set master cycle, DC SYNC0 and shift | Set TNcyc/TScyc | Define sync domain, send clock, IRT planning | Set time sync, motion group CUP |
| 4. Data mapping | PDO mapping (`0x1C12`/`0x1C13`) | Connection and IDN assignment | Select PROFIdrive telegram | Select axis connection format |
| 5. Drive config | CiA 402 mode, limits | IDN parameters (CP2) | Technology object parameters | Axis properties |
| 6. Bring-up | Init → Pre-Op → Safe-Op → Op | CP0 → CP4 | AR establishment | Connection run mode |
| 7. Tuning | Drive-based or controller-based | Drive-based | Drive and controller | Autotune in axis properties |

---

### Diagnostics and Troubleshooting

Capture with a mirror port or inline tap, and use hardware time stamping where possible. Common Wireshark display filters:

| Protocol | Example filter |
| --- | --- |
| EtherCAT | `ecat` |
| PROFINET | `pn_rt`, `pn_dcp`, `pn_io`, `pn_ptcp` |
| EtherNet/IP and CIP | `enip`, `cip`, `ptp` |
| Sercos III | `sercosiii` |

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| EtherCAT WKC lower than expected | Slave in wrong state, missing slave, cable fault | AL status code `0x0134`, RX error counters, link status |
| Drive faults on missed sync | Cycle overruns, jitter, DC misconfigured | Master timing histogram, `0x092C` system time difference |
| Sercos phase will not leave CP2 or CP3 | Parameter mismatch, unsupported cycle time | IDN errors in service channel, TScyc versus device capability |
| PROFINET device not found | Name or IP mismatch, DCP blocked | Station name, LLDP neighbor data, VLAN and switch config |
| IRT sync lost | Device not IRT-capable in path, sync master loss | Sync domain status, port delays, topology versus plan |
| CIP Motion connection faults | PTP lost, multicast flooding, switch not PTP-aware | CST status, IGMP snooping, switch configuration |
| Position noise at low speed | Quantization, cycle too short for resolution | Encoder resolution, filtering, velocity computation source |

**Common Pitfalls**

- Over-sizing the cycle time target without checking master OS jitter (a non-real-time OS can dominate jitter).
- Forgetting to initialize the target position to the actual position before enabling a drive (causes a jump).
- Mixing non-IRT devices into an IRT path.
- Using non-PTP-aware switches in a CIP Motion network.
- Ignoring the difference between nominal and sustained maximum cycle time under worst-case acyclic load.

---

**Conclusion**

Motion networks differ in how they obtain determinism: EtherCAT by on-the-fly summation frames with Distributed Clocks, SERCOS III and PROFINET IRT by reserved time slots, and CIP Motion by shared time (PTP) combined with drive-side interpolation. All of them support multi-axis synchronized motion at the level required for demanding machinery when the cycle time, topology, hardware, and engineering workflow are designed together. Selection is driven mainly by the control architecture, required synchronization accuracy, ecosystem, and redundancy needs.

**Related Topics**

- CiA 402 drive profile and homing methods
- PLCopen Motion Control function blocks (Part 1, Part 4 coordinated motion)
- PROFIdrive application classes and telegram engineering
- IEEE 1588 / 802.1AS time synchronization
- TSN configuration (Qbv schedules, Qbu preemption, CB redundancy) and IEC/IEEE 60802
- OPC UA FX
- Mechatrolink-III and Ethernet POWERLINK
- Functional safety over industrial Ethernet (FSoE, CIP Safety, PROFIsafe)
- Real-time Linux (PREEMPT_RT) tuning for EtherCAT masters
- Network redundancy protocols (MRP, MRPD, DLR, PRP, HSR)
- Cam profiles, electronic gearing, and coordinated multi-axis kinematics
- Servo loop tuning and following-error analysis