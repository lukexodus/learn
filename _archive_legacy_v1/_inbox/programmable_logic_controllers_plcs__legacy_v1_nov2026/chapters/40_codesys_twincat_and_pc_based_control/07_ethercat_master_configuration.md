## EtherCAT Master Configuration


### Overview

**EtherCAT** (Ethernet for Control Automation Technology) is a real-time Industrial Ethernet fieldbus standardized in IEC 61158 and IEC 61784 and maintained by the EtherCAT Technology Group (ETG). A single **master** (current ETG documents say **MainDevice**) transmits Ethernet frames that pass through every **slave** (**SubDevice**) in the network. Each slave extracts its output data and inserts its input data while the frame is passing through ("processing on the fly"). The terms master/slave are still used by TwinCAT and CODESYS tooling. This reference uses them, with MainDevice/SubDevice as the equivalent modern terms.

Master configuration is the engineering work that turns a physical network into a running, deterministic cyclic exchange. It covers:

- Selecting and preparing the network adapter.
- Describing devices (ESI) and the network (ENI).
- Mapping process data (PDOs).
- Setting startup parameters (CoE).
- Configuring synchronization (Distributed Clocks).
- Binding the master's cycle to a PLC task.
- Defining diagnostics and fault behavior.

**Key Points**

- The master does not "discover" behavior at runtime. It executes a configuration that matches the installed slaves by Vendor ID, Product Code, and Revision.
- Cycle time, process data size, topology, and Distributed Clocks settings interact. They should be planned together.
- Menu names, option names, defaults, and diagnostic variable names differ between TwinCAT and CODESYS versions. Verify against the documentation of the installed version.

---

### EtherCAT Protocol Elements Needed for Configuration

#### Frame and Datagram Structure

An EtherCAT frame is a standard Ethernet frame (EtherType `0x88A4`) that carries one or more **datagrams**. Each datagram is a command addressed to slave memory.

| Field | Size | Notes |
| --- | --- | --- |
| Ethernet header | 14 bytes | Destination MAC, source MAC, EtherType `0x88A4` |
| EtherCAT header | 2 bytes | 11-bit length, 1 reserved bit, 4-bit type |
| Datagram header | 10 bytes | Command (1), Index (1), Address (4), Length and flags (2), IRQ (2) |
| Datagram data | 0 to 1486 bytes per frame (sum over all datagrams) | Process data or mailbox data |
| Working Counter (WKC) | 2 bytes per datagram | Incremented by slaves that processed the datagram |
| FCS | 4 bytes | Ethernet frame check sequence |

The 1486-byte limit follows from the 1500-byte Ethernet payload minus the 2-byte EtherCAT header, one 10-byte datagram header, and the 2-byte WKC.

#### Commands and Addressing Modes

| Addressing | Commands (read / write / read-write) | Typical Use |
| --- | --- | --- |
| Auto-increment (position) | APRD / APWR / APRW | Initial network scan before addresses are assigned |
| Configured (station) address | FPRD / FPWR / FPRW | Mailbox, register, and state access by fixed address |
| Broadcast | BRD / BWR / BRW | Counting slaves, global state requests |
| Logical addressing | LRD / LWR / LRW | Cyclic process data via the slave's FMMU |
| Reference-clock commands | ARMW / FRMW | Distributed Clocks drift compensation |

The **FMMU** (Fieldbus Memory Management Unit) in each slave maps a slice of the 4 GB logical address space to physical memory in that slave. Cyclic process data therefore uses logical commands. A **SyncManager** (SM) in each slave controls access to a memory area, either as a mailbox or as process data buffers, and ensures data consistency between the EtherCAT side and the slave application.

#### Working Counter

The **Working Counter (WKC)** is how the master verifies that every expected slave processed a datagram. Each slave increments it by an amount that depends on the operation:

| Operation by a slave | WKC increment |
| --- | --- |
| Successful read | +1 |
| Successful write | +1 for a write-only command, +2 for the write part of a read/write command |
| Successful read and write in one read/write command (LRW) | +3 |

The expected working counter of a datagram is the sum of the contributions of all slaves mapped into it:

$$WKC_{exp} = \sum_{i=1}^{N} w_i$$

Here $w_i$ is the contribution of slave $i$ for that command. If the received WKC differs from $WKC_{exp}$, the master flags a process data fault.

**Example**

A logical read/write (LRW) datagram covers three slaves:

| Slave | Data direction | Contribution |
| --- | --- | --- |
| Digital input module | Inputs only (read) | 1 |
| Digital output module | Outputs only (write) | 2 |
| Analog module | Inputs and outputs | 3 |

$WKC_{exp} = 1 + 2 + 3 = 6$. If the output module is missing or in a state that does not process outputs, the received WKC is 4 and the master reports a working counter error.

---

### Network Topology and Physical Layer

EtherCAT uses 100BASE-TX full-duplex Ethernet. A slave with two ports forwards the frame from port 0 to port 1 and returns it at the end of the line. A slave with three or more ports (a **junction** or branch) allows tree topologies. Conceptually the line is a ring in which the frame travels out and back through the same cables.

```mermaid
flowchart LR
    M["Master NIC (dedicated port)"] --> C["Coupler / Slave 1"]
    C --> S2["Slave 2"]
    S2 --> J["Junction slave (3+ ports)"]
    J --> S3["Slave 3"]
    J --> S4["Slave 4"]
    S4 --> S5["Slave 5 (end of branch)"]
```

**Key Points**

- Connect the master NIC directly to the first slave. Do not place a standard Ethernet switch or hub in the EtherCAT segment.
- Use a dedicated NIC for EtherCAT. Do not share it with office or IT traffic.
- The maximum cable length between two nodes is 100 m for copper 100BASE-TX. Fiber and other physical layers extend this.
- The EtherCAT G variants (gigabit-class) exist in recent ETG specifications. Master and slave support is product-specific [Unverified for any given installed product].
- **Cable redundancy** needs a master that supports a second port. The line is closed to a ring, and a single cable break leaves every slave reachable from one side or the other.

---

### EtherCAT State Machine

Every slave implements the **EtherCAT State Machine (ESM)**. The master controls it by writing the requested state to the AL Control register (`0x0120`). The slave reports its state in AL Status (`0x0130`) and a cause code in AL Status Code (`0x0134`).

| State | Code | Capabilities |
| --- | --- | --- |
| Init | 0x01 | No mailbox or process data. The master sets station addresses and checks identity |
| Pre-Operational (PreOp) | 0x02 | Mailbox communication active. The master configures mailbox SyncManagers and runs CoE startup parameters |
| Safe-Operational (SafeOp) | 0x04 | Process data SyncManagers active. Inputs are valid and outputs stay in a safe state |
| Operational (Op) | 0x08 | Inputs and outputs are both valid and outputs are active |
| Bootstrap (optional) | 0x03 | Firmware update via FoE |

Upward transitions must go step by step (Init, PreOp, SafeOp, Op). Downward transitions can skip states. An error is signaled by an error flag in the AL Status value (bit 4, `0x10`).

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
    Op --> PreOp: OP
    Op --> Init: OI
    Init --> Boot: IB
    Boot --> Init: BI
```

**What the master does during each upward transition**

| Transition | Master activity |
| --- | --- |
| Init → PreOp (IP) | Verifies identity (Vendor ID, Product Code, Revision), configures mailbox SyncManagers (SM0 and SM1), and sets up DC propagation delays and offsets if used |
| PreOp → SafeOp (PS) | Executes configured CoE/SoE startup commands, configures PDO mapping and process data SyncManagers (SM2 and SM3), configures FMMUs, and sets the DC cycle and SYNC registers |
| SafeOp → Op (SO) | Starts sending valid output data. The slave switches its outputs from the safe state to the process image |

---

### Device and Network Description Files

#### ESI (EtherCAT Slave Information)

An **ESI** file is an XML device description supplied by the slave manufacturer (specified in ETG.2000). It contains:

- Identity: Vendor ID, Product Code, Revision.
- Supported PDOs and their entries (index, subindex, bit length, data type).
- SyncManager configuration and default PDO assignment.
- Supported DC operation modes and their default SYNC cycle and shift settings.
- Mailbox protocols and sizes, plus CoE initialization commands.
- Physical layer info (ports) and the object dictionary description.

The same information is also stored in the slave's **SII EEPROM** in a compact form. Engineering tools usually need the ESI XML file for full functionality, such as PDO selection and the device list for offline configuration.

#### ENI (EtherCAT Network Information)

An **ENI** file (ETG.2100) is an XML description of an entire network configuration: the slaves in topology order, their addresses, SyncManager and FMMU settings, PDO mapping, init commands, and cyclic frame and datagram layout. Masters that do not generate their own configuration read an ENI exported by an engineering tool.

An abbreviated, illustrative excerpt (a real ENI contains many more elements):

```xml
<EtherCATConfig Version="1.3">
  <Config>
    <Master>
      <Info>
        <Name>EtherCAT Master</Name>
      </Info>
    </Master>
    <Slave>
      <Info>
        <Name>Drive 1</Name>
        <VendorId>#x00000002</VendorId>
        <ProductCode>#x...</ProductCode>
        <RevisionNo>#x...</RevisionNo>
        <PhysAddr>1001</PhysAddr>
      </Info>
      <ProcessData>
        <Recv> ... </Recv>
        <Send> ... </Send>
      </ProcessData>
      <InitCmds> ... </InitCmds>
    </Slave>
    <Cyclic>
      <Frame> ... </Frame>
    </Cyclic>
  </Config>
</EtherCATConfig>
```

| Aspect | Online (scan) configuration | Offline (ESI-based) configuration |
| --- | --- | --- |
| Input | Network physically connected | ESI files only |
| Typical use | Commissioning, first configuration | Pre-engineering, templates, reuse |
| Risk | Scanned revisions may differ from what is later installed | Identity must match the real hardware |

**Key Points**

- Slave identity matching (Vendor ID, Product Code, Revision) is the most common cause of a master refusing to start slaves after a hardware replacement. Revision tolerance (for example, accepting newer revisions) is configurable in some masters.
- Keep the ESI files used for a project under version control together with the project.

---

### Process Data Configuration

Process data is exchanged cyclically through **PDOs** (Process Data Objects):

- **RxPDO** carries data received by the slave (outputs from the master's perspective).
- **TxPDO** carries data transmitted by the slave (inputs to the master).

With the **CoE** (CANopen over EtherCAT) protocol, PDOs are defined in the slave's object dictionary:

| Object | Meaning |
| --- | --- |
| `0x1600`–`0x17FF` | RxPDO mapping objects (list of entries per PDO) |
| `0x1A00`–`0x1BFF` | TxPDO mapping objects |
| `0x1C12` | SyncManager 2 PDO assignment (which RxPDOs are active) |
| `0x1C13` | SyncManager 3 PDO assignment (which TxPDOs are active) |
| `0x1C32` / `0x1C33` | SM output/input parameters, including sync mode, cycle time, and minimum cycle time |
| `0x6000` / `0x7000` ranges | Input and output data objects in many device profiles (Beckhoff convention) |
| `0x8000` range | Configuration (settings) objects in Beckhoff devices |

Typical SyncManager assignment:

| SyncManager | Purpose | Direction |
| --- | --- | --- |
| SM0 | Mailbox out | Master to slave |
| SM1 | Mailbox in | Slave to master |
| SM2 | Process data outputs | Master to slave |
| SM3 | Process data inputs | Slave to master |

**Configuration rules**

1. Select the smallest PDO set that the application needs. Each extra byte lengthens every cycle's frame.
2. Change PDO assignment and mapping only in PreOp. They are applied during the PreOp to SafeOp transition.
3. Prefer a PDO set predefined in the ESI. Custom mapping (for example, "expert process data") requires slave support for variable mapping.
4. After changing PDOs, relink variables. Mapping changes alter the process image layout.

**Example**

For a servo drive using a cyclic synchronous position profile, a typical mapping might be:

| Direction | Entries (illustrative) |
| --- | --- |
| RxPDO (master to drive) | Controlword (16 bit), Target position (32 bit), Modes of operation (8 bit) |
| TxPDO (drive to master) | Statusword (16 bit), Actual position (32 bit), Following error (32 bit) |

---

### Mailbox Communication and Startup Parameters

The **mailbox** is an acyclic, reliable request/response channel carried in SM0 and SM1. The master polls the mailbox state or reads it from cyclic data. Supported protocols are announced in the ESI:

| Protocol | Purpose |
| --- | --- |
| CoE | Object dictionary access (SDO), PDO configuration, emergency messages |
| FoE | File transfer, typically firmware update |
| EoE | Tunneling standard Ethernet frames to and through slaves |
| SoE | Servo drive profile (IEC 61800-7) parameter access |
| AoE / VoE | ADS over EtherCAT and vendor-specific protocols |

**Startup parameters** (also called init commands) are SDO writes executed by the master during a state transition, usually PreOp to SafeOp. They configure slave behavior, for example filter settings of an analog input, sensor type, or drive limits. Each entry has:

- Index and subindex.
- Data value.
- The transition it runs on.
- A "fail on error" option.
- Often a comment.

**Key Points**

- A failing startup SDO normally blocks the state transition, and the slave stays in PreOp with the error shown in the master diagnostics.
- Startup parameters are applied after a slave power-cycle or reconnect. A parameter changed manually online is lost at the next restart unless it is also stored in the startup list or the slave's non-volatile memory.
- Mailbox timeouts (default values are tool-specific) may need an increase for slaves with slow internal processing.

---

### Distributed Clocks

**Distributed Clocks (DC)** is the EtherCAT mechanism that gives every DC-capable slave a common 64-bit system time (in ns). The time is counted from 1 January 2000 in the standard. It lets all slaves apply outputs and sample inputs at the same instant, independent of their position in the line and independent of master jitter.

#### How DC Is Established

1. The first DC-capable slave after the master becomes the **reference clock**. All other DC slaves synchronize to it.
2. The master sends a broadcast write to the receive-time registers. Each slave latches the local time when the frame passes on each port.
3. From these latched times, the master computes each slave's **propagation delay** and **local time offset** relative to the reference clock. It writes them back to the slaves (system time delay and system time offset registers).
4. During operation, the master sends a clock-distribution datagram (ARMW or FRMW) each cycle. It reads the reference clock time and writes it to the other slaves. Each slave's control loop trims its local clock to compensate drift.
5. The master programs the cyclic unit control registers, including the **SYNC0** cycle time and start time, and activates the SYNC outputs.

#### DC Operation Modes

| Mode | Behavior |
| --- | --- |
| Free Run | Slave application runs on its own local clock and cycle, not synchronized to the master cycle |
| SM-Synchronous | Slave application is triggered by the process data SyncManager event, which follows the master frame arrival time |
| DC-Synchronous (SYNC0) | Slave application and output/input timing are triggered by the SYNC0 event, aligned to the system time |
| DC with SYNC1 | A second event offset from SYNC0, used by some slaves (for example, drives with a defined processing pipeline) |

#### Key DC Parameters

| Parameter | Meaning |
| --- | --- |
| SYNC0 cycle time | Period of the SYNC0 event. It normally equals the master cycle time or an integer divisor of it |
| SYNC0 shift time | Offset of the SYNC0 event relative to the cycle start. Chosen so that the frame has reached all slaves before SYNC0 |
| SYNC1 cycle/shift | Optional second event timing |
| Input shift | Offset of the input sampling instant, if the slave supports it |
| Sync window | A tolerance for DC deviation. The master can monitor whether all slaves stay within this window |

The timing constraint that the shift time must satisfy is that the output data of a cycle arrives at every slave before the SYNC0 event at that slave:

$$t_{rx,i} + t_{proc,i} < t_{SYNC0,i}$$

Here $t_{rx,i}$ is the arrival time of the cyclic frame at slave $i$ and $t_{proc,i}$ is that slave's internal processing time (from `0x1C32` and its ESI entries). The farthest slave in the line sees the frame last, so it determines the minimum shift.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" font-family="Arial, Helvetica, sans-serif">
<title>DC-Synchronized EtherCAT Cycle Timing (svg_diagram)</title>
<rect x="0" y="0" width="800" height="360" fill="#ffffff" stroke="#999999" />
<text x="400" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#111111">DC-Synchronized EtherCAT Cycle Timing (svg_diagram)</text>
<rect x="130" y="45" width="650" height="50" fill="#f3f3f3" />
<rect x="130" y="105" width="650" height="50" fill="#f3f3f3" />
<rect x="130" y="165" width="650" height="50" fill="#f3f3f3" />
<rect x="130" y="225" width="650" height="50" fill="#f3f3f3" />
<text x="8" y="66" font-size="12" font-weight="bold" fill="#111111">Master task</text>
<text x="8" y="82" font-size="11" fill="#333333">PLC + frame send</text>
<text x="8" y="126" font-size="12" font-weight="bold" fill="#111111">Frame on wire</text>
<text x="8" y="142" font-size="11" fill="#333333">out and back</text>
<text x="8" y="186" font-size="12" font-weight="bold" fill="#111111">Slave 1</text>
<text x="8" y="202" font-size="11" fill="#333333">near master</text>
<text x="8" y="246" font-size="12" font-weight="bold" fill="#111111">Slave N</text>
<text x="8" y="262" font-size="11" fill="#333333">end of line</text>
<line x1="140" y1="40" x2="140" y2="285" stroke="#555555" stroke-dasharray="5,4" />
<line x1="460" y1="40" x2="460" y2="285" stroke="#555555" stroke-dasharray="5,4" />
<line x1="780" y1="40" x2="780" y2="285" stroke="#555555" stroke-dasharray="5,4" />
<rect x="140" y="57" width="60" height="26" fill="#2196f3" stroke="#0d47a1" />
<text x="170" y="74" font-size="11" text-anchor="middle" fill="#ffffff">PLC task</text>
<rect x="460" y="57" width="60" height="26" fill="#2196f3" stroke="#0d47a1" />
<text x="490" y="74" font-size="11" text-anchor="middle" fill="#ffffff">PLC task</text>
<path d="M200,95 l-4,-9 h8 z" fill="#c62828" />
<path d="M520,95 l-4,-9 h8 z" fill="#c62828" />
<rect x="205" y="117" width="85" height="26" fill="#ff9800" stroke="#e65100" />
<text x="247" y="134" font-size="11" text-anchor="middle" fill="#111111">frame in transit</text>
<rect x="525" y="117" width="85" height="26" fill="#ff9800" stroke="#e65100" />
<text x="567" y="134" font-size="11" text-anchor="middle" fill="#111111">frame in transit</text>
<rect x="212" y="177" width="12" height="26" fill="#9e9e9e" stroke="#424242" />
<rect x="532" y="177" width="12" height="26" fill="#9e9e9e" stroke="#424242" />
<rect x="268" y="237" width="12" height="26" fill="#9e9e9e" stroke="#424242" />
<rect x="588" y="237" width="12" height="26" fill="#9e9e9e" stroke="#424242" />
<text x="218" y="217" font-size="10" text-anchor="middle" fill="#333333">rx</text>
<text x="274" y="277" font-size="10" text-anchor="middle" fill="#333333">rx</text>
<line x1="380" y1="165" x2="380" y2="275" stroke="#c62828" stroke-width="2" />
<line x1="700" y1="165" x2="700" y2="275" stroke="#c62828" stroke-width="2" />
<text x="380" y="160" font-size="11" font-weight="bold" text-anchor="middle" fill="#c62828">SYNC0</text>
<text x="700" y="160" font-size="11" font-weight="bold" text-anchor="middle" fill="#c62828">SYNC0</text>
<rect x="380" y="177" width="40" height="26" fill="#4caf50" stroke="#1b5e20" />
<text x="400" y="194" font-size="10" text-anchor="middle" fill="#111111">outputs</text>
<rect x="380" y="237" width="40" height="26" fill="#4caf50" stroke="#1b5e20" />
<text x="400" y="254" font-size="10" text-anchor="middle" fill="#111111">outputs</text>
<rect x="700" y="177" width="40" height="26" fill="#4caf50" stroke="#1b5e20" />
<text x="720" y="194" font-size="10" text-anchor="middle" fill="#111111">outputs</text>
<rect x="700" y="237" width="40" height="26" fill="#4caf50" stroke="#1b5e20" />
<text x="720" y="254" font-size="10" text-anchor="middle" fill="#111111">outputs</text>
<line x1="140" y1="305" x2="460" y2="305" stroke="#111111" stroke-width="1.5" />
<line x1="140" y1="299" x2="140" y2="311" stroke="#111111" />
<line x1="460" y1="299" x2="460" y2="311" stroke="#111111" />
<text x="300" y="322" font-size="12" text-anchor="middle" fill="#111111">T_cycle (task cycle = SYNC0 cycle)</text>
<path d="M630,305 l-4,-9 h8 z" fill="#c62828" />
<text x="640" y="309" font-size="11" fill="#111111">= frame send</text>
<text x="400" y="346" font-size="11" text-anchor="middle" fill="#333333">The frame reaches every slave before SYNC0. All outputs are then applied at the same DC time, regardless of position in the line.</text>
</svg>

**Key Points**

- DC accuracy is typically far better than the master's cycle jitter. [Inference] Sub-microsecond synchronization is commonly achievable but depends on slave hardware, cable lengths, and topology.
- Enable DC only where it is needed (for example, drives, fast analog I/O, and timestamped inputs). Plain digital I/O does not need it.
- If the master's task cycle and the DC SYNC0 cycle drift apart, the frame arrives at a varying distance from SYNC0. A common cause of intermittent DC errors is a task period that is not an exact multiple of the SYNC0 time.

---

### Cycle Time and Bandwidth Planning

#### Frame Time

At 100 Mbit/s one bit takes 10 ns, so one byte takes 80 ns. Each frame on the wire also occupies 8 bytes of preamble and start delimiter plus a 12-byte inter-frame gap, 20 bytes in total. With $L$ the Ethernet frame length in bytes including the FCS:

$$t_{frame} = 80\,\text{ns} \times (L + 20)$$

For a single datagram carrying $D$ bytes of process data:

$$L = 14 + 2 + 10 + D + 2 + 4 = D + 32$$

(An Ethernet frame is at least 64 bytes, so very small frames are padded.)

#### Minimum Cycle Time Estimate

The round-trip time of a frame through a line topology is approximately:

$$T_{min} \approx t_{frame} + N \cdot t_{fwd} + 2 \cdot L_{cable} \cdot 5\,\text{ns/m} + t_{master}$$

Where:

- $N$ is the number of slaves.
- $t_{fwd}$ is the per-slave forwarding delay, roughly on the order of 1 µs per slave for 100BASE-TX [Inference: the value varies with PHY and ESC type].
- $L_{cable}$ is the total cable length in a line (the frame travels each cable twice).
- $t_{master}$ is the master and driver processing time.

The task cycle must also leave room for PLC execution time, so the chosen cycle is usually a multiple of the estimate above, not equal to it.

**Example**

A line of 50 slaves with 200 bytes of cyclic process data in one datagram and 100 m of total cable:

| Quantity | Value |
| --- | --- |
| Frame length $L = 200 + 32$ | 232 bytes |
| $t_{frame} = 80\,\text{ns} \times 252$ | about 20.2 µs |
| Forwarding $50 \times 1$ µs | about 50 µs |
| Cable $2 \times 100 \times 5$ ns | about 1 µs |
| Estimated wire round trip | about 71 µs |
| Master/driver overhead (assumed) | 10–30 µs |
| Practical minimum | roughly 100 µs |

A 500 µs or 1 ms task cycle therefore leaves substantial margin for PLC execution and jitter. The bandwidth efficiency of this frame is about $200 / 252 \approx 79\%$.

**Key Points**

- Process data larger than about 1486 bytes needs multiple frames per cycle, which lengthens the cycle.
- Slaves publish their own minimum cycle time (for example, in object `0x1C32` subindex 5). The shortest slave cycle in the network is a hard lower bound.
- Choose a base cycle that is a multiple of the DC SYNC0 cycle and make slower tasks integer multiples of it.
- Do not select the shortest cycle the network allows. Select the longest cycle that satisfies the control requirement.

---

### TwinCAT 3 EtherCAT Master Configuration

#### Architecture Refresher

In TwinCAT 3 the **EtherCAT master** is a real-time driver, running inside the TwinCAT real-time kernel, that sends frames directly through a real-time Ethernet driver. The engineering environment (XAE) represents it as a **Device** under **I/O → Devices**. Its cyclic exchange is driven by a **TwinCAT task with image**, a cyclic real-time task that owns a process image and updates I/O at its cycle. Cyclic EtherCAT communication therefore runs at that task's cycle time.

#### Prerequisites

1. Hardware with a supported NIC. Intel and a number of other controller families are supported by Beckhoff's real-time Ethernet drivers. See the vendor's compatibility list for exact chipsets.
2. Install the real-time Ethernet driver on the NIC used for EtherCAT. In the XAE use **TwinCAT → Show Realtime Ethernet Compatible Devices**, select the adapter, and choose **Install**. The adapter then appears as a TwinCAT real-time device and no longer carries normal Windows network traffic.
3. Ensure the target system has the required ESI files. The TwinCAT installation supplies those for Beckhoff devices, and third-party ESI files go into the TwinCAT ESI directory.

#### Procedure: Online Scan

1. Switch the target to **Config mode**.
2. In the solution tree, right-click **I/O → Devices** and choose **Scan**.
3. Confirm the scan hint, select the EtherCAT device found on the real-time adapter, and accept the **Scan for boxes** and **Activate Free Run** prompts.
4. Inspect the result. Slaves appear in topology order. The default station addresses start at 1001 and increase by one per slave.
5. If servo drives are present, accept the prompt to scan for axes, which creates NC axes.

#### Procedure: Offline Configuration

1. Right-click **I/O → Devices → Add New Item**, choose **EtherCAT Master**, and select the adapter on the **Adapter** tab.
2. Right-click the device, choose **Add New Item**, and select slaves from the ESI-based list.
3. Verify that Vendor ID, Product Code, and Revision match the hardware before going online.

#### Master Device Tabs

| Tab | Function |
| --- | --- |
| General | Name, object ID, disable flag |
| Adapter | Network adapter selection, MAC address, adapter compatibility |
| EtherCAT | Master settings, advanced settings, ENI export, topology view, sync unit assignment, and the number of slaves |
| Online | Online diagnostic view with slave states and error counters |
| CoE – Online | Object dictionary of a selected slave, read and write online |

The **Advanced Settings** of the EtherCAT tab group the master options: state machine behavior and timeouts, cyclic frame settings, **Distributed Clocks**, EoE support, redundancy, and diagnostics. Names and structure can vary by version.

#### Slave (Box) Configuration

Select a slave in the tree to access these tabs:

| Tab | Function |
| --- | --- |
| General / EtherCAT | Name, station address, identity, ESI-based type |
| Process Data | SyncManager list, PDO assignment and content, entry list, and a PDO set (predefined) selector |
| Startup | Startup parameters (CoE or SoE commands) with transition, index, data, and comment |
| CoE – Online | Live object dictionary access and a save to the startup list |
| DC | DC operation mode selection (Free Run, SM-Synchron, DC-Synchron, and variants of DC-Synchron), SYNC unit cycle, SYNC0 and SYNC1 shift times |
| Online | Current and requested state, error counters, and the ability to request a state change |
| Diag | Slave diagnosis history (messages and error codes) |

#### Binding the Master Cycle to a Task

1. Add a task under **SYSTEM → Tasks** (a task with image) with the required cycle time. The cycle time of a TwinCAT task is the number of cycle ticks times the real-time base time.
2. In the EtherCAT device, open the **Process Data** or mapping page and ensure its process image is assigned to this task. The device otherwise uses an I/O idle task with a default cycle.
3. Link the PLC task's variables to the EtherCAT slave channels (select the variable, choose **Linked to**, then the slave channel).
4. For DC, set the DC SYNC0 cycle to the task cycle or an integer divisor, and choose a shift time that leaves room for the frame transit time.

The exact placement of frame transmission within the task cycle (I/O at task begin versus at the end of the task) is version- and setting-dependent. Check the task's I/O update options in the installed version [Inference regarding option names].

**Example**

A packaging machine on a TwinCAT controller with four servo drives and I/O:

| Device | Role | PDO / Mode |
| --- | --- | --- |
| EK1100 | Coupler (end of local segment) | No process data |
| EL1008 | 8 digital inputs | Default PDO, free run |
| EL2008 | 8 digital outputs | Default PDO, free run |
| EL3004 | 4 analog inputs | Default PDO, startup filter set via SDO |
| Drive 1–4 | Servo drives | Cyclic synchronous position PDO set, DC-Synchron |
| EL9011 | End cap | none |

Configuration:

| Setting | Value |
| --- | --- |
| Task cycle | 1 ms |
| DC SYNC0 cycle | 1 ms (equal to the task) |
| SYNC0 shift | Larger than the frame round trip plus drive processing time, taken from the drive ESI default or `0x1C32` |
| Master state | Op after activation |

Steps:

1. Scan, verify topology order against the electrical drawing, and rename slaves.
2. Open each drive's **DC** tab and select DC-Synchron.
3. Open each drive's **Startup** tab and verify the startup commands.
4. Link PLC variables, activate the configuration, and restart in Run mode.
5. Confirm all slaves show **OP** in the Online tab.

#### Diagnostics in the PLC

The master and each slave expose diagnostic variables in the process image. Names vary by version, so verify them. Typical items:

- Per slave: a **WcState** (0 means the working counter was correct and the data is valid, 1 means invalid) and an **InfoData → State** (the slave's current ESM state).
- Per master: a device state word containing the master state (low nibble: 1 Init, 2 PreOp, 4 SafeOp, 8 Op) and error flags, plus slave counts that can be compared against the configured count.

The PLC library `Tc2_EtherCAT` provides function blocks for CoE access and state handling, such as `FB_EcCoESdoRead`, `FB_EcCoESdoWrite`, `FB_EcGetAllSlaveStates`, and `FB_EcReqMasterState`. Parameter names can differ between library versions.

**Example**

```pascal
PROGRAM PRG_EcDiag
VAR
    // Linked in the I/O tree to the slave's WcState and the master's state word
    bWcStateDrive1  AT %I* : BOOL;     // TRUE = working counter error (data invalid)
    nMasterState    AT %I* : UINT;     // master state word; low nibble = state

    bEcOperational  : BOOL;
    bEcFault        : BOOL;

    // CoE SDO read of the Identity object (0x1018:01 = Vendor ID)
    fbSdoRead       : FB_EcCoESdoRead;
    nVendorId       : UDINT;
    bReadVendor     : BOOL;
    sMasterNetId    : T_AmsNetId := '0.0.0.0.0.0';   // replace with the AMS Net ID of the EtherCAT master
    nDrive1Addr     : UINT := 1001;                  // station address from the I/O tree
END_VAR

bEcOperational := (nMasterState AND 16#000F) = 8;
bEcFault       := bWcStateDrive1 OR NOT bEcOperational;

fbSdoRead(
    sNetId     := sMasterNetId,
    nSlaveAddr := nDrive1Addr,
    nIndex     := 16#1018,
    nSubIndex  := 1,
    pDstBuf    := ADR(nVendorId),
    cbBufLen   := SIZEOF(nVendorId),
    bExecute   := bReadVendor,
    tTimeout   := T#3S);

IF NOT fbSdoRead.bBusy AND fbSdoRead.bError THEN
    ;  // evaluate fbSdoRead.nErrId and raise an alarm
END_IF
```

**Output**

For a Beckhoff device, the Vendor ID read returns `16#00000002` (Beckhoff Automation) in `nVendorId`. A drive from another manufacturer returns its own registered Vendor ID.

#### Redundancy, Hot Connect, and Sync Units

- **Cable redundancy**: add a second adapter to the master and enable redundancy in its settings. A break in the line is then bridged by traffic from the second port. Behavior of DC under redundancy is more restrictive. Verify against the documentation.
- **Hot Connect**: a group of slaves defined as optional, such as a tool changer. The master tolerates their absence during startup and brings them to Op when they appear. Hot Connect typically requires an explicit identification value (such as an alias address or configured ID) so the master recognizes the group.
- **Sync Units**: slaves are grouped so the master evaluates working counters per group. A fault in one unit then does not necessarily invalidate the entire network's data. Configure this through the Sync Unit assignment on the EtherCAT tab.

---

### CODESYS EtherCAT Master Configuration

#### Architecture Refresher

In CODESYS, the EtherCAT master is a fieldbus I/O driver that runs inside the CODESYS runtime. Its cyclic exchange is triggered by a **bus cycle task**, a cyclic task in the application's Task Configuration that owns the I/O update. How real-time the master is depends on the runtime and operating system underneath. A PREEMPT_RT Linux runtime with a tuned platform or a real-time extension of the OS is needed for hard real-time performance. A plain Windows soft PLC is suitable for simulation and non-critical use only.

#### Procedure

1. **Install ESI files**: **Tools → Device Repository → Install**, and select the manufacturer's ESI XML files. The slaves become available in the **Add Device** dialog.
2. **Add the master**: right-click the PLC device (or the application's device node), choose **Add Device → Fieldbuses → EtherCAT → Master**, and select the EtherCAT Master. Variants that include motion (SoftMotion) or additional features appear as separate entries.
3. **Select the network adapter**: in the master editor's **General** tab, choose the network interface. On Windows the adapter is selected by name or MAC address. On Linux it is typically the interface name, for example `eth1`.
4. **Scan or add slaves**: use **Scan for Devices** on the master and copy the result into the project, or add devices manually through **Add Device** using ESI-based entries.
5. **Process data**: in each slave editor, select the PDO set or expert process data and check the **EtherCAT I/O Mapping** tab to connect variables to channels.
6. **Startup parameters**: add CoE init commands in the slave's **Startup Parameters** tab with index, subindex, value, and transition.
7. **Distributed Clocks**: enable DC in the master and select each slave's operation mode (such as DC-synchronous) if supported by the ESI. The SYNC0 cycle is normally set equal to the bus cycle.
8. **Bus cycle task**: in the master's I/O mapping settings, choose the task that drives the bus. Set its interval to the required bus cycle.
9. **Compile, download, and login**: open the master's status or diagnosis view and verify that all slaves report Operational.

#### Master Options

| Option | Purpose |
| --- | --- |
| Autoconfig Master/Slaves | The master builds its configuration (addresses, SyncManagers, FMMUs, PDO mapping) itself at start, based on the project's slave list. When disabled, an externally generated ENI file is used |
| Distributed Clocks enable | Activates DC computation and reference clock handling |
| Sync offset (percent of the cycle) | Position of the SYNC0 event within the cycle. Must leave enough time for frame transit |
| Sync window monitoring | Checks DC deviation against a window and signals if exceeded |
| Bus cycle task | Defines which task triggers the cyclic frame exchange |
| Always update variables | Controls whether I/O variables are refreshed even when unused by a task, so that all channels stay current |

#### Slave Editor Tabs

| Tab | Function |
| --- | --- |
| General | Name, station address, vendor information |
| Process Data | PDO assignment and mapping |
| Startup Parameters | CoE init commands per transition |
| EtherCAT Parameters | Slave-specific parameters, DC selection, and watchdog times |
| EtherCAT I/O Mapping | Variable mapping of channels to IEC variables |
| Online / Diagnosis | State, error counters, and CoE online access |

Option names, tab names, and library function-block names differ between CODESYS versions and vendor packages. Verify these against the documentation of the installed master.

**Example**

A CODESYS Control for Linux SL system with an isolated real-time core:

| Task | Type | Interval | Role |
| --- | --- | --- | --- |
| BusTask | Cyclic | 1 ms | Bus cycle task for the EtherCAT master |
| MainTask | Cyclic | 10 ms | Sequence control |
| DiagTask | Cyclic | 100 ms | Diagnostics, SDO access |

Configuration:

1. Set the master's network to the dedicated real-time interface and enable DC with the SYNC0 cycle at 1 ms.
2. Assign `BusTask` as the bus cycle task and enable its watchdog.
3. Put the application code that uses fast I/O into `BusTask`, and slower logic into `MainTask`.
4. Verify in the task monitor that `BusTask` jitter stays within a fraction of the cycle under load.

---

### Diagnostics

#### Common Diagnostic Sources

| Source | Information |
| --- | --- |
| Master state | Whether the master reached Op, and the number of slaves found compared with the configured number |
| Slave state and AL Status Code | Whether each slave reached the requested state, and why not |
| Working counter | Whether the number of processed datagrams matches expectation |
| ESC error counters (register block from `0x0300`) | Invalid frame, RX error, forwarded error, and lost link counters per port |
| DC status | Whether DC slaves are inside the sync window |
| Master frame statistics | Lost frames, late frames, and frame counters |
| Emergency messages (CoE) | Device-specific error reports from slaves |

#### Frequently Seen AL Status Codes

The codes below are from the ETG.1000 numbering. Vendors may add device-specific codes, so verify against the slave manual.

| Code | Meaning |
| --- | --- |
| `0x0011` | Invalid requested state change |
| `0x0016` | Invalid mailbox configuration |
| `0x0017` | Invalid SyncManager configuration |
| `0x001A` | Synchronization error |
| `0x001B` | SyncManager watchdog (process data not refreshed in time) |
| `0x001D` | Invalid output configuration |
| `0x001E` | Invalid input configuration |
| `0x0030` | Invalid DC SYNC configuration |
| `0x0032` | PLL error (DC clock could not lock) |
| `0x0035` | Invalid DC sync cycle time |
| `0x0050` | EEPROM (SII) not accessible |
| `0x0051` | EEPROM error |

#### Process Data Watchdog

The ESC SyncManager watchdog monitors whether the master updates outputs in time. When it expires, the slave leaves Op or drives outputs to the configured safe state. The watchdog divider register (`0x0400`) and the process data watchdog time register (`0x0420`) control its timing. A common ESC default is a divider giving 100 µs units and a watchdog time of about 100 ms [Inference: defaults vary by slave and ESC type]. Configure it so it is longer than several cycles but short enough for the process safety requirement.

**Key Points**

- A watchdog on the slave side is independent of the controller's task watchdog. Configure both.
- The slave's output state on a communication loss (hold, zero, or defined value) is device-specific and usually parameterized through startup parameters.
- EtherCAT diagnostics are not a safety function. Safety-related functions use safety protocols such as FSoE (Safety over EtherCAT) running on certified hardware.

---

### Commissioning Workflow

```mermaid
flowchart TD
    A["Prepare master NIC and real-time driver"] --> B["Install ESI files"]
    B --> C["Scan network or add devices offline"]
    C --> D["Compare topology with wiring plan"]
    D --> E["Select PDOs and map variables"]
    E --> F["Add startup parameters (CoE)"]
    F --> G["Configure DC modes, SYNC0 cycle, shift times"]
    G --> H["Bind master cycle to task / bus cycle task"]
    H --> I["Download or activate configuration"]
    I --> J{"All slaves in Op and WKC correct?"}
    J -- No --> K["Check AL status codes, error counters, WKC, identity"]
    K --> E
    J -- Yes --> L["Run load test, long-term monitoring, export ENI"]
```

---

### Troubleshooting

| Symptom | Probable cause | Remedy |
| --- | --- | --- |
| Master finds fewer slaves than configured | Cable break, wrong port order, slave without power, or a standard switch in the segment | Check link LEDs, cable, IN/OUT port orientation, and power. Verify there is no switch |
| Slave stays in Init | Identity mismatch or no mailbox configuration | Compare Vendor ID, Product Code, and Revision with the ESI. Check the AL status code |
| Slave stays in PreOp | A startup SDO failed or the mailbox timed out | Read the diagnosis message. Verify startup entries and the mailbox timeout |
| Slave stops at SafeOp with error | Invalid PDO or SyncManager configuration, or DC settings the slave rejects (for example `0x001D`, `0x001E`, `0x0030`) | Reset PDO assignment to defaults. Check the DC mode, cycle, and shift against the ESI |
| Slave drops from Op to SafeOp during operation | SyncManager watchdog expired or a lost frame | Check cycle overruns, frame loss, and the watchdog time |
| Intermittent WKC errors | CRC or RX errors on a cable, EMC interference, or a poor connector | Read the ESC error counters per port. Locate the segment where the counters start rising |
| DC slaves out of sync | Task cycle not a multiple of the SYNC0 time, shift too small, or a changed topology | Align cycle and SYNC0. Increase the shift time. Re-run the DC initialization |
| Jitter in outputs despite DC | Output data arrives after the SYNC0 event | Increase the shift time or lengthen the cycle |
| Cycle overruns with many slaves | Process image too large or the cycle too short | Reduce PDO content or increase the cycle. Split fast and slow slaves into separate tasks where supported |
| After replacing a slave, the master reports a revision error | Revision differs from the ESI used | Update the ESI and the configuration, or allow compatible revisions where the master supports it |
| Slave startup parameters lost after power cycle | Parameter changed online but not stored in the startup list | Add the value to the Startup list, or store it in the slave's non-volatile memory |

---

### TwinCAT and CODESYS Compared

| Aspect | TwinCAT 3 | CODESYS |
| --- | --- | --- |
| Master location | Real-time driver in the TwinCAT kernel, shown under I/O → Devices | I/O driver in the CODESYS runtime, added as a fieldbus device |
| Network adapter | Real-time Ethernet driver installed on the NIC | NIC selected in the master editor (interface name or MAC) |
| Cycle source | Task with image assigned to the device | Bus cycle task |
| Configuration generation | Master builds from the project at activation. ENI can be exported | Autoconfig master/slaves, or an external ENI |
| Slave identification | Vendor ID, Product Code, Revision from ESI | Vendor ID, Product Code, Revision from ESI |
| DC setup | Per-slave DC tab and master DC settings | Master DC option plus per-slave DC selection and sync offset |
| PLC diagnostics | `Tc2_EtherCAT` library, WcState, InfoData, master state word | EtherCAT library function blocks and master status (names version-dependent) |
| Redundancy | Second adapter, version-dependent | Version- and package-dependent |

---

### Best Practices Summary

**Key Points**

- Use a dedicated, supported NIC and a real-time driver. Never route EtherCAT through a standard switch.
- Keep ESI files and exported ENI files under version control with the project.
- Choose the longest cycle that meets the application requirement, and keep every task period an integer multiple of the bus cycle.
- Reduce process data to what the application needs.
- Enable DC only for devices that benefit from it. Make the SYNC0 cycle equal to or an integer divisor of the task cycle.
- Set shift times from the measured frame transit time plus the slave's processing time, not by trial only.
- Store startup parameters in the configuration so replacement hardware starts consistently.
- Configure slave-side watchdogs and safe output states deliberately.
- Monitor the working counter, ESC error counters, and DC status continuously in the PLC and log them.
- Test with the full topology and worst-case load, and re-test after any change to topology, firmware, or ESI revisions.

**Conclusion**

EtherCAT master configuration is the link between the physical network and the cyclic control task. A correct configuration matches slave identity, defines the PDO set and startup parameters, chooses a cycle time that the network can sustain, aligns the Distributed Clocks events with the frame transit time, and exposes diagnostics to the application. TwinCAT and CODESYS use different dialogs and library names for the same underlying concepts: ESI-based devices, the EtherCAT state machine, process data mapping, DC modes, and a task that drives the bus cycle. A configuration that is planned with the timing model above and verified through working counters, error counters, and long-duration testing performs predictably in production.

**Related Topics**

- EtherCAT Distributed Clocks tuning and SYNC1 usage
- CoE object dictionary and SDO/PDO deep dive
- EtherCAT slave stack and ESC hardware (SII EEPROM, ESC registers)
- Safety over EtherCAT (FSoE) configuration
- EtherCAT cable redundancy and Hot Connect design
- EoE and FoE usage (Ethernet tunneling and firmware update)
- Motion control over EtherCAT (CiA 402 drives, cyclic synchronous modes)
- EtherCAT network diagnostics with a frame analyzer (Wireshark, tap hardware)
- Real-time kernel and task configuration for the master cycle
- EtherCAT Technology Group conformance and the ETG.2000/ETG.2100 specifications