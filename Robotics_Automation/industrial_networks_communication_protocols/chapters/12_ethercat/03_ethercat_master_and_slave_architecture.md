## EtherCAT Master and Slave Architecture


EtherCAT (Ethernet for Control Automation Technology) is a real-time industrial Ethernet technology standardized in IEC 61158 (Type 12) and IEC 61784-2 (CPF 12). Its architecture is asymmetric: a **master** that uses a standard Ethernet MAC, and **slaves** (SubDevices) that use dedicated hardware, the EtherCAT Slave Controller (ESC), to process frames "on the fly."

### Terminology Note

Recent ETG (EtherCAT Technology Group) documents use **MainDevice** (formerly master) and **SubDevice** (formerly slave). This document uses "master" and "slave" for consistency with the large body of existing literature, and the terms are equivalent.

### Architectural Overview

**Key Points**

- The master needs **no special hardware**: a standard Ethernet port (NIC) suffices.
- Slaves process frames in hardware. Each ESC reads data addressed to it and inserts data into the frame while the frame passes through, with a per-node forwarding delay typically on the order of hundreds of nanoseconds (varies by ESC and PHY).
- Topology is a **logical ring** on a physical line, tree, star, or daisy chain. The last slave (or a disconnected port) closes the loop, returning the frame to the master.
- One Ethernet frame can carry data for many slaves, giving high bandwidth utilization.
- Master and slave form a strict **master-initiated** communication model: slaves never originate frames (except via optional mechanisms such as hot-connect handling and the master's own polling).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="sans-serif" font-size="13">
<title>EtherCAT Master and Slave Topology (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold">EtherCAT Logical Ring on Physical Line Topology (svg_diagram)</text>
<rect x="20" y="90" width="120" height="70" fill="#dbeafe" stroke="#1e40af" />
<text x="80" y="118" text-anchor="middle">Master</text>
<text x="80" y="136" text-anchor="middle">(Std. NIC)</text>
<rect x="200" y="90" width="100" height="70" fill="#dcfce7" stroke="#166534" />
<text x="250" y="118" text-anchor="middle">Slave 1</text>
<text x="250" y="136" text-anchor="middle">ESC</text>
<rect x="360" y="90" width="100" height="70" fill="#dcfce7" stroke="#166534" />
<text x="410" y="118" text-anchor="middle">Slave 2</text>
<text x="410" y="136" text-anchor="middle">ESC</text>
<rect x="520" y="90" width="100" height="70" fill="#dcfce7" stroke="#166534" />
<text x="570" y="118" text-anchor="middle">Slave N</text>
<text x="570" y="136" text-anchor="middle">ESC</text>
<line x1="140" y1="110" x2="200" y2="110" stroke="#000" stroke-width="2" />
<line x1="300" y1="110" x2="360" y2="110" stroke="#000" stroke-width="2" />
<line x1="460" y1="110" x2="520" y2="110" stroke="#000" stroke-width="2" />
<line x1="200" y1="140" x2="140" y2="140" stroke="#b91c1c" stroke-width="2" stroke-dasharray="5,3" />
<line x1="360" y1="140" x2="300" y2="140" stroke="#b91c1c" stroke-width="2" stroke-dasharray="5,3" />
<line x1="520" y1="140" x2="460" y2="140" stroke="#b91c1c" stroke-width="2" stroke-dasharray="5,3" />
<text x="360" y="200" text-anchor="middle" fill="#000">Solid: outgoing frame path | Dashed red: return path (internal loopback at last slave)</text>
<text x="360" y="225" text-anchor="middle" fill="#444">Frame is processed "on the fly" at each ESC</text>
</svg>

### EtherCAT Master Architecture

#### Role and Responsibilities

The master is the sole initiator of communication. Its responsibilities include:

- Network scanning and topology detection
- Slave configuration and state machine control (INIT to OP)
- Cyclic process data exchange (PDO)
- Acyclic mailbox communication (CoE, FoE, EoE, SoE, VoE, AoE)
- Distributed Clocks (DC) synchronization setup and drift compensation
- Diagnostics, error handling, and redundancy management
- Hot-connect group handling (optional)

#### Master Software Layers

| Layer | Function |
| --- | --- |
| Application | PLC runtime, motion control, user code |
| Process Image Manager | Maps PDO data to application variables |
| Mailbox Handler | Manages CoE/FoE/EoE and other acyclic protocols |
| State Machine Manager | Drives ESM transitions for each slave |
| Configuration Engine | Reads ENI file or auto-scans; configures SyncManagers, FMMUs, DC |
| Frame Scheduler | Builds and sends cyclic and acyclic datagrams |
| DC Manager | Propagation delay measurement, offset compensation, drift control |
| Ethernet Driver | Raw Ethernet frame TX/RX through NIC |

#### Master Classes (ETG.1500)

ETG.1500 defines two master classes:

- **Class A**: Full-featured master. Supports the complete set of network configuration, mailbox protocols (at least CoE), cyclic and acyclic communication, DC, and diagnostics; intended for standalone controllers.
- **Class B**: Reduced functionality master, suitable for simpler devices and applications with a limited feature set (for example, no support for all optional features).

The exact feature lists are defined in ETG.1500; consult the current version for conformance details.

#### Master Implementation Approaches

- **Kernel-space / real-time OS drivers**: Direct NIC access with optimized drivers for low jitter (e.g., IgH EtherCAT Master on Linux, using patched NIC drivers).
- **User-space with raw sockets**: Simpler, but higher jitter (e.g., SOEM, Simple Open EtherCAT Master, using raw sockets or libpcap/WinPcap).
- **Commercial stacks**: Beckhoff TwinCAT, acontis EC-Master, KUNBUS, and others, often with real-time extensions.
- **Hardware-assisted**: Dedicated Ethernet controllers or FPGA-based masters for very low jitter.

Achievable cycle times and jitter depend heavily on OS, driver, hardware, and network size [Inference: typical software masters reach cycle times from roughly 100 µs to several ms, but this varies substantially by platform].

### EtherCAT Slave Architecture

#### EtherCAT Slave Controller (ESC)

The ESC is the defining element of slave architecture. It can be implemented as an ASIC (e.g., Beckhoff ET1100, ET1200), an FPGA IP core, or integrated into a microcontroller (e.g., Infineon XMC4800, TI Sitara, Renesas RZ/T1).

**Key ESC functional blocks:**

- **Ethernet PHY interfaces / MII or RMII ports**: Usually 2-4 ports for line, tree, and branch topologies.
- **Frame processing unit (FPU)**: Analyzes incoming frames, extracts and inserts data on the fly, and updates the working counter.
- **Auto-forwarding and loopback control**: Closes the ring at open ports.
- **Address handling**: Supports position (auto-increment), node (configured station), and logical addressing.
- **FMMUs (Fieldbus Memory Management Units)**: Map logical addresses to physical ESC memory.
- **SyncManagers**: Control access to ESC memory for consistent data exchange.
- **Process Data RAM (DPRAM)**: Typically 1 KB to 60 KB depending on ESC type (varies by device).
- **Distributed Clock unit**: 64-bit (or 32-bit) system time, offset and delay registers, SYNC/LATCH signals.
- **Register space**: Address range 0x0000-0x0FFF for control and status; process memory starts at 0x1000.
- **PDI (Process Data Interface)**: Interface to the local application controller.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="12">
<title>EtherCAT Slave Internal Architecture (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-weight="bold">EtherCAT Slave Architecture (svg_diagram)</text>
<rect x="40" y="40" width="640" height="200" fill="#f0fdf4" stroke="#166534" stroke-width="2" />
<text x="360" y="60" text-anchor="middle" font-weight="bold">EtherCAT Slave Controller (ESC)</text>
<rect x="60" y="80" width="90" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="108" text-anchor="middle">Port 0</text>
<text x="105" y="124" text-anchor="middle">(PHY/MII)</text>
<rect x="60" y="160" width="90" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="188" text-anchor="middle">Port 1</text>
<text x="105" y="204" text-anchor="middle">(PHY/MII)</text>
<rect x="190" y="90" width="130" height="120" fill="#fef9c3" stroke="#854d0e" />
<text x="255" y="130" text-anchor="middle">Frame Processing</text>
<text x="255" y="148" text-anchor="middle">Unit (FPU)</text>
<text x="255" y="170" text-anchor="middle">+ Working Counter</text>
<rect x="360" y="80" width="130" height="50" fill="#fce7f3" stroke="#9d174d" />
<text x="425" y="110" text-anchor="middle">FMMUs</text>
<rect x="360" y="145" width="130" height="50" fill="#fce7f3" stroke="#9d174d" />
<text x="425" y="175" text-anchor="middle">SyncManagers</text>
<rect x="360" y="205" width="130" height="25" fill="#fce7f3" stroke="#9d174d" />
<text x="425" y="222" text-anchor="middle">DC Unit</text>
<rect x="520" y="90" width="140" height="120" fill="#ede9fe" stroke="#5b21b6" />
<text x="590" y="140" text-anchor="middle">DPRAM</text>
<text x="590" y="158" text-anchor="middle">Registers +</text>
<text x="590" y="176" text-anchor="middle">Process Memory</text>
<line x1="150" y1="110" x2="190" y2="110" stroke="#000" />
<line x1="150" y1="190" x2="190" y2="190" stroke="#000" />
<line x1="320" y1="150" x2="360" y2="150" stroke="#000" />
<line x1="490" y1="150" x2="520" y2="150" stroke="#000" />
<line x1="590" y1="210" x2="590" y2="270" stroke="#000" stroke-width="2" />
<rect x="490" y="270" width="200" height="50" fill="#ffedd5" stroke="#9a3412" />
<text x="590" y="292" text-anchor="middle">PDI</text>
<text x="590" y="310" text-anchor="middle">(SPI / Parallel / Digital I/O)</text>
<rect x="240" y="270" width="200" height="50" fill="#fee2e2" stroke="#991b1b" />
<text x="340" y="292" text-anchor="middle">Application Controller</text>
<text x="340" y="310" text-anchor="middle">(MCU / Slave Stack)</text>
<line x1="440" y1="295" x2="490" y2="295" stroke="#000" stroke-width="2" />
</svg>

#### Slave Types

| Type | Description | Typical Use |
| --- | --- | --- |
| **Simple (no-controller) slave** | ESC with digital I/O directly on the PDI; no microcontroller or firmware | Basic digital I/O terminals |
| **Complex slave** | ESC plus microcontroller running an EtherCAT slave stack (SSC, or commercial stacks) | Drives, analog modules, sensors, gateways |
| **Modular slave** | Backplane or bus coupler with dynamically discovered modules (Modular Device Profile, ETG.5001) | Modular I/O systems |

#### Process Data Interface (PDI)

The PDI is the ESC's link to the local application. Common PDI options include:

- **Digital I/O**: Up to 32 bits, no microcontroller required.
- **SPI**: Serial interface for microcontrollers.
- **8/16-bit asynchronous or synchronous parallel bus**: Higher throughput.
- **On-chip bus (AXI, Avalon, or similar)**: For FPGA or SoC integration.

The PDI options available depend on the specific ESC.

### EtherCAT State Machine (ESM)

The application layer of each slave implements the EtherCAT State Machine, controlled by the master through the AL Control register (0x0120) and reflected in the AL Status register (0x0130).

| State | Code | Communication Allowed |
| --- | --- | --- |
| **Init** | 0x01 | No mailbox, no process data; master configures basic registers (station address, SyncManagers for mailbox) |
| **Pre-Operational** | 0x02 | Mailbox communication available; parameter and PDO configuration |
| **Safe-Operational** | 0x04 | Inputs are valid and cyclic; outputs remain in a safe state |
| **Operational** | 0x08 | Full cyclic input and output process data |
| **Bootstrap** | 0x03 | Optional; firmware update via FoE |

Error indication is signaled by setting the error bit (0x10) in AL Status, with the reason in the AL Status Code register (0x0134).

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> PreOp: IP
    PreOp --> SafeOp: PS
    SafeOp --> Op: SO
    Op --> SafeOp: OS
    SafeOp --> PreOp: SP
    PreOp --> Init: PI
    SafeOp --> Init: SI
    Op --> Init: OI
    Op --> PreOp: OP
    Init --> Bootstrap: IB
    Bootstrap --> Init: BI
```

### Frame Structure and Datagram Processing

An EtherCAT frame is an Ethernet frame with EtherType **0x88A4**. It contains an EtherCAT header followed by one or more datagrams.

**Datagram structure:**

| Field | Size | Description |
| --- | --- | --- |
| Cmd | 1 byte | Command type (APRD, APWR, FPRD, FPWR, BRD, BWR, LRD, LWR, LRW, ARMW, FRMW, etc.) |
| Idx | 1 byte | Index chosen by master to match responses |
| Address | 4 bytes | Position, node, or logical address (or 16-bit ADP plus 16-bit ADO) |
| Len / flags | 2 bytes | Data length (11 bits) and flags (round-trip, more-datagrams bit) |
| IRQ | 2 bytes | Event request register content |
| Data | 0-1486 bytes | Payload (upper bound depends on frame overhead; verify against the specification) |
| WKC | 2 bytes | Working Counter |

#### Addressing Modes

- **Position (auto-increment) addressing**: The address is a negative slave position; each slave increments it, and the slave that sees zero processes the datagram. Used primarily during startup before node addresses are assigned.
- **Node (configured station) addressing**: The master assigns a fixed 16-bit address to each slave. Robust against topology changes.
- **Logical addressing**: A 32-bit logical address space. FMMUs in each slave map logical bit and byte ranges to physical memory. This mode is used for cyclic process data so a single datagram (e.g., LRW) can serve many slaves.
- **Broadcast**: All slaves respond, useful for scanning and simultaneous register writes.

#### Working Counter (WKC)

Each datagram carries a working counter incremented by every slave that successfully reads or writes data. The master compares the returned WKC with the expected value to detect missing or non-responding slaves.

Increment rules depend on the command:

- Read: incremented by 1 on successful read
- Write: incremented by 1 on successful write
- Read/write (LRW): incremented by 1 for a read-only success, 2 for a write-only success, and 3 if both occur

$$WKC_{expected} = \sum_{i=1}^{N} inc_i$$

where $inc_i$ is the increment contributed by slave $i$ according to the command and its mapping.

### Memory Management: FMMU and SyncManager

#### FMMU (Fieldbus Memory Management Unit)

Each FMMU translates a logical address range into a physical ESC memory address, at bit granularity. Configuration parameters include logical start address, length, logical start bit, physical start address, physical start bit, direction (read/write), and enable.

#### SyncManager

SyncManagers guarantee consistent, collision-free data exchange between the EtherCAT side and the local application. Two modes are defined:

- **3-buffer mode (buffered)**: Used for cyclic process data; writer and reader never block each other, and the reader always gets the latest consistent data.
- **1-buffer mode (mailbox)**: Used for acyclic mailbox data with handshake; the buffer is either full or empty, and a new write is blocked until the previous data is read.

Typical assignment (convention, may vary by device):

| SyncManager | Purpose |
| --- | --- |
| SM0 | Mailbox Out (master to slave) |
| SM1 | Mailbox In (slave to master) |
| SM2 | Process Data Outputs (master to slave) |
| SM3 | Process Data Inputs (slave to master) |

### Process Data Objects and Mapping

Cyclic data is defined by PDOs in the CANopen-style object dictionary (CoE):

- **RxPDO** (0x1600-0x17FF): Data received by the slave (outputs).
- **TxPDO** (0x1A00-0x1BFF): Data transmitted by the slave (inputs).
- **SM PDO assignment objects**: 0x1C10-0x1C13 assign PDOs to SyncManagers.

**Example: mapping a drive's control word and target position**

```text
0x1600:0  = 2                 # number of mapped entries
0x1600:1  = 0x60400010        # Controlword (0x6040), sub 0, 16 bit
0x1600:2  = 0x607A0020        # Target position (0x607A), sub 0, 32 bit
0x1C12:0  = 1                 # one PDO assigned to SM2
0x1C12:1  = 0x1600            # RxPDO 0x1600
```

Each mapping entry is a 32-bit value: index (16 bits), subindex (8 bits), bit length (8 bits).

### Distributed Clocks (DC)

DC provides sub-microsecond synchronization of local slave clocks across the network. The reference clock is typically the first slave with DC capability.

**Mechanism:**

1. **Propagation delay measurement**: The master sends a broadcast write to the receive-time registers (0x0900); each ESC latches the time at which the frame arrived at each port. The master reads these timestamps and calculates per-segment delays.
2. **Offset compensation**: The master writes the system time offset (0x0920) into each slave so all local clocks align with the reference clock.
3. **Drift compensation**: Periodically, the master sends an ARMW/FRMW datagram that reads the reference clock and writes it to all other slaves, allowing hardware to adjust for crystal drift.
4. **SYNC0 / SYNC1 generation**: Slaves generate synchronous pulses derived from the shared system time, used to trigger local outputs or sampling.

$$t_{slave,\,sys} = t_{slave,\,local} + offset$$

The propagation delay between the reference clock and slave $k$ is approximated as half the round-trip time difference:

$$d_k = \frac{(t_{r,k}^{out} - t_{r,k}^{in}) \, \text{adjusted for topology}}{2}$$

[Inference: exact delay formulae depend on the topology and how the ESC exposes the port timestamps; refer to the ESC hardware data sheet, Section on DC, for exact register-level algorithms.]

Achievable synchronization jitter is commonly specified as well below 1 µs, but actual figures depend on hardware, cable length, and implementation.

### Mailbox Protocols

Acyclic communication uses the mailbox (SM0/SM1) and supports several protocols:

| Protocol | Full Name | Purpose |
| --- | --- | --- |
| **CoE** | CANopen over EtherCAT | Object dictionary access (SDO), PDO configuration, emergency messages |
| **FoE** | File access over EtherCAT | Firmware download, file transfer |
| **EoE** | Ethernet over EtherCAT | Tunnels standard Ethernet frames through the EtherCAT network |
| **SoE** | Servo drive profile over EtherCAT | IEC 61800-7 SERCOS parameter access |
| **AoE** | ADS over EtherCAT | Beckhoff ADS protocol tunneling |
| **VoE** | Vendor-specific over EtherCAT | Proprietary protocols |

### Slave Configuration Sequence

A typical master startup sequence:

1. **Scan the bus**: Broadcast read (BRD) of register 0x0000 to count slaves.
2. **Assign station addresses**: Auto-increment write (APWR) to register 0x0010 for each slave.
3. **Read identity and capabilities**: SII EEPROM (vendor ID, product code, revision, mailbox configuration, default PDO layout).
4. **Reset slaves to Init**: Write AL Control.
5. **Configure mailbox SyncManagers** (SM0/SM1) and request Pre-Operational.
6. **Run CoE configuration**: SDO downloads (startup parameters, PDO mapping).
7. **Configure process data SyncManagers (SM2/SM3) and FMMUs**.
8. **Configure DC** (if used): measure delays, set offsets, enable SYNC.
9. **Request Safe-Operational**, then begin sending cyclic frames.
10. **Request Operational** once valid inputs are received.

```c
/* Illustrative SOEM-style pseudo-flow (API details vary by version) */
#include "ethercat.h"

char IOmap[4096];

int main(void) {
    if (ec_init("eth0") > 0) {
        if (ec_config_init(FALSE) > 0) {
            ec_config_map(&IOmap);
            ec_configdc();

            ec_statecheck(0, EC_STATE_SAFE_OP, EC_TIMEOUTSTATE * 4);

            ec_slave[0].state = EC_STATE_OPERATIONAL;
            ec_send_processdata();
            ec_receive_processdata(EC_TIMEOUTRET);
            ec_writestate(0);

            int chk = 200;
            do {
                ec_send_processdata();
                ec_receive_processdata(EC_TIMEOUTRET);
                ec_statecheck(0, EC_STATE_OPERATIONAL, 50000);
            } while (chk-- && (ec_slave[0].state != EC_STATE_OPERATIONAL));

            /* cyclic loop */
            for (;;) {
                ec_send_processdata();
                int wkc = ec_receive_processdata(EC_TIMEOUTRET);
                /* compare wkc with expected: (outputs*2 + inputs) */
                /* process IOmap */
                osal_usleep(1000); /* 1 ms cycle - example only */
            }
        }
        ec_close();
    }
    return 0;
}
```

**Output** (illustrative console trace; exact text varies by SOEM version):

```text
ec_init on eth0 succeeded.
3 slaves found and configured.
Slaves mapped, state to SAFE_OP.
Request operational state for all slaves
Operational state reached for all slaves.
```

### Network Topologies and Redundancy

- **Line**: Simplest; each slave connects to the next.
- **Tree / Branch**: Junction slaves with 3 or 4 ports (e.g., ET1100 supports up to 4 ports) create branches.
- **Star**: Achieved through junction devices; note that Ethernet switches are not typically used inside an EtherCAT segment (they add latency and jitter), though EtherCAT can pass through standard Ethernet via EtherCAT-capable devices.
- **Ring (cable redundancy)**: The master uses two Ethernet ports. If a cable breaks, frames are sent out of both ports, and each segment is served from one side, preserving communication with all slaves. Recovery is typically fast, on the order of one cycle or less [Inference: dependent on master implementation].
- **Hot Connect**: Groups of slaves can be attached or detached during operation, defined in the ENI configuration.
- **Master redundancy**: Standardized approaches exist (ETG specifications for hot-standby masters); implementation details are vendor-specific.

### Cycle Time and Performance

Approximate frame transit time for a line topology:

$$T_{cycle,\,min} \approx T_{frame} + N \cdot T_{fwd} + N \cdot T_{cable} + T_{master}$$

where:

- $T_{frame}$ = frame duration on the wire ($\text{bits} / 100\text{ Mbit/s}$)
- $N$ = number of slaves
- $T_{fwd}$ = per-slave forwarding delay (typically on the order of 0.5-1 µs for two directions combined, depending on PHY/ESC) [Unverified: figure varies by hardware]
- $T_{cable}$ = propagation delay per cable segment (about 5 ns/m)
- $T_{master}$ = master processing and OS latency

**Example**: a 1000-byte frame at 100 Mbit/s takes approximately $\frac{1000 \times 8}{100 \times 10^6} = 80\ \mu s$ on the wire, plus preamble, header, and inter-frame gap overhead.

Because one frame carries all the process data, EtherCAT reaches high utilization (often cited above 90% for large payload frames).

### Conformance and Tooling

- **ETG.1000 series**: Base protocol specification.
- **ETG.2000**: EtherCAT Slave Information (ESI) file format (XML) describing slave capabilities.
- **ENI (EtherCAT Network Information)**: XML file describing a complete network configuration for the master.
- **EtherCAT Conformance Test Tool (CTT)**: Verifies slave conformance.
- **Slave Stack Code (SSC)** and **Slave Sample Code**: Provided by ETG and Beckhoff for developing slaves.
- **Analyzers**: Wireshark (dissector for EtherType 0x88A4), Beckhoff ET2000 hardware probe, and others.

### Design Considerations

**Key Points**

- Use the ESI file to guarantee the master's understanding of the slave's PDO, SyncManager, and DC capabilities.
- Match SyncManager and FMMU counts to the ESC used; simple ESCs may provide only a few.
- Validate the WKC each cycle; a mismatched WKC signals a missing slave or partial frame processing.
- Keep the process image contiguous and aligned where possible to reduce master copy overhead.
- For high-precision motion, enable DC with the SYNC0 event and align the master cycle to the DC clock (DC-synchronous master mode).
- Behavior of specific features (timeouts, error recovery, hot connect) may vary among master and slave implementations; verify with the vendor documentation.

### Common Pitfalls

- **Switch insertion**: Using standard unmanaged switches in the real-time segment breaks determinism.
- **Wrong WKC expectation**: Forgetting the LRW increment rules leads to false alarms.
- **Stale SII EEPROM contents**: Incorrect EEPROM data can prevent proper mailbox or PDO configuration.
- **Insufficient master timing**: OS jitter can cause missed cycles and watchdog errors in slaves (SyncManager watchdog).
- **Ignoring watchdog configuration**: The SM watchdog (register 0x0400 and related) must be set to match the master's cycle and jitter.

### Conclusion

EtherCAT's architecture separates a lightweight, standard-hardware master from hardware-accelerated slaves whose ESC processes frames on the fly. Combining logical addressing, FMMUs, SyncManagers, the working counter, and Distributed Clocks yields deterministic, high-efficiency cyclic communication, while mailbox protocols provide flexible acyclic services.

**Related Topics**

- EtherCAT Frame Format and Datagram Commands
- FMMU and SyncManager Configuration
- Distributed Clocks Synchronization
- CANopen over EtherCAT (CoE) and Object Dictionary
- EtherCAT State Machine and Error Handling
- ESI and ENI Configuration Files
- EtherCAT Cable Redundancy and Hot Connect
- Master Implementations (SOEM, IgH, TwinCAT, EC-Master)
- Slave Stack Code and ESC Selection
- Safety over EtherCAT (FSoE)
- EtherCAT G and G10 (Gigabit Extensions)