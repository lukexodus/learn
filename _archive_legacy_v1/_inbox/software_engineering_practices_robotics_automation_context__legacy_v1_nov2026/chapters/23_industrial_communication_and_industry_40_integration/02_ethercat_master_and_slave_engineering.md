## EtherCAT Master and Slave Engineering


### Introduction

**EtherCAT** (Ethernet for Control Automation Technology) is an Industrial Ethernet protocol standardized as IEC 61158 Type 12 and IEC 61784 CPF 12, maintained by the EtherCAT Technology Group (ETG). A single Ethernet frame leaves the **master** and passes through every **slave** in a logical ring. Each slave's hardware, the **EtherCAT Slave Controller (ESC)**, reads its output data and inserts its input data while the frame is still being forwarded. This "processing on the fly" gives high payload efficiency, cycle times down to tens of microseconds, and sub-microsecond synchronization through **Distributed Clocks (DC)**.

Engineering an EtherCAT system means building or configuring two kinds of software and hardware:

- **Slave engineering**: choosing an ESC, wiring its process data interface (PDI) to an application processor or I/O, implementing the application layer (state machine, mailbox, object dictionary, process data), and delivering a device description (ESI) plus a configured identity EEPROM (SII).
- **Master engineering**: scanning and configuring the network, driving the cyclic exchange from a real-time host, handling acyclic mailbox traffic, managing Distributed Clocks, and supervising errors, redundancy, and topology changes.

**Key Points**

- The ESC implements the protocol in hardware. Slave software never touches the cyclic frame path, only the ESC's memory through the PDI.
- The master owns all timing and configuration. It is the only node that originates frames, so its host-OS determinism sets the jitter floor of a software master.
- Interoperability rests on four artifacts: the ESI (device description), the SII EEPROM (identity and default configuration inside the slave), the ENI (network configuration for the master), and conformance testing.

---

### Roles and Responsibilities

| Aspect | Master | Slave |
| --- | --- | --- |
| Frame handling | Originates, sends, and receives frames | Forwards frames, processes datagrams in the ESC hardware |
| Timing | Defines the cycle (software timer or DC-synchronized) | Follows the cycle (free run, SM-synchronous, or DC SYNC0-synchronous) |
| Configuration | Writes FMMU, SyncManager, DC, and mailbox registers; sends SDO startup commands | Exposes registers, object dictionary, and defaults from the SII EEPROM |
| State machine | Requests states (Init, Pre-Op, Safe-Op, Op) | Validates requests, reports the AL status and AL status code |
| Addressing | Chooses addressing mode per datagram | Matches position, station address, or logical address through FMMUs |
| Error detection | Working counter, link status, AL states, CRC counters | Per-port RX error counters, lost-link counters, SM watchdog |
| Typical software | Real-time loop on an industrial PC, PLC, or robot controller | Firmware on a microcontroller, FPGA, or no software at all (digital I/O mode) |

---

### Protocol Essentials for Implementers

#### Frame Structure

| Field | Size | Notes |
| --- | --- | --- |
| Ethernet destination MAC | 6 B | Usually broadcast `FF:FF:FF:FF:FF:FF` |
| Ethernet source MAC | 6 B | Master NIC MAC. The ESC modifies it on forwarding (sets bit `0x02` of the first octet) so the master can tell returned frames from its own outgoing frames |
| EtherType | 2 B | `0x88A4` for EtherCAT. UDP encapsulation (port `0x88A4`) exists for routed, non-hard-real-time use |
| EtherCAT header | 2 B | 11-bit length, 1 reserved bit, 4-bit type (1 = datagrams, 4 = network variables, 5 = mailbox gateway) |
| Datagram header | 10 B | Command (1), index (1), address (4), 11-bit length + flags (circulating, more-follows) (2), IRQ (2) |
| Datagram data | n B | Process data or register content |
| Working counter (WKC) | 2 B | Incremented by each slave that processed the datagram |
| Ethernet FCS | 4 B | Standard CRC-32 |

One Ethernet frame can carry several datagrams. The maximum datagram data per frame is $1500 - 2 - 10 - 2 = 1486$ bytes.

#### Datagram Commands

| Command | Code | Addressing | Operation |
| --- | --- | --- | --- |
| NOP | 0 | none | No operation |
| APRD / APWR / APRW | 1 / 2 / 3 | Auto-increment (position) | Read, write, read-write one slave by position |
| FPRD / FPWR / FPRW | 4 / 5 / 6 | Configured station address | Read, write, read-write one slave by address |
| BRD / BWR / BRW | 7 / 8 / 9 | Broadcast | All slaves. BRD returns the bitwise OR of all responses |
| LRD / LWR / LRW | 10 / 11 / 12 | Logical (via FMMU) | Process data in the 32-bit logical address space |
| ARMW / FRMW | 13 / 14 | Auto-increment / configured | One slave is read, all others write the value (used for DC drift compensation) |

#### Addressing Modes

- **Auto-increment (position) addressing**: each slave increments the 16-bit address field as the frame passes. The slave that sees the value 0 is addressed, so the master uses $ADP = (-\text{position}) \bmod 2^{16}$. This works before any addresses are assigned, so it is used for scanning.
- **Configured station addressing**: the master writes a 16-bit station address to ESC register `0x0010`. This is the normal mode for acyclic access. An optional alias address (register `0x0012`, loaded from the SII EEPROM) identifies a device independent of its position.
- **Broadcast**: all slaves respond. It is used for counting slaves, resets, and global state requests.
- **Logical addressing**: a 4-byte address selects a location in a 4 GB logical space. Each **FMMU** (Fieldbus Memory Management Unit) in a slave translates a logical window (bit-granular) into a physical ESC memory region, so one datagram can serve many slaves.

#### Working Counter

Each slave increments the WKC when it successfully handles a datagram: +1 for a successful read, +1 for a write on write-only commands, and for read-write commands +1 for read, +2 for write, +3 for both. The master compares the received WKC with the expected value. For a logical read-write (LRW) datagram:

$$WKC_{expected} = 2 \cdot N_{out} + 1 \cdot N_{in}$$

where $N_{out}$ is the number of slaves with output data in the datagram and $N_{in}$ the number with input data. A slave with both contributes 3.

#### Timing and Efficiency Estimates

Serialization time of a frame of $L$ bytes on the wire (including preamble, FCS, and inter-frame gap) at $R$ bits per second:

$$T_{frame} = \frac{8 L}{R}$$

An approximate minimum cycle for a line topology:

$$T_{cycle,min} \approx T_{frame} + N \cdot t_{slave} + T_{cable,rt} + T_{master}$$

where $t_{slave}$ is the total round-trip contribution per slave (outbound and return forwarding, hardware and PHY dependent), $T_{cable,rt}$ is the round-trip cable propagation (about 5 ns per meter each way), and $T_{master}$ is the host's send and receive overhead.

**Example**

32 slaves, each with 4 output bytes and 4 input bytes, one LRW datagram, 100 Mbit/s, 100 m of cable in total:

- Datagram data: $32 \cdot (4 + 4) = 256$ B.
- Wire length: preamble 8 + Ethernet header 14 + EtherCAT header 2 + datagram header 10 + data 256 + WKC 2 + FCS 4 + inter-frame gap 12 = 308 B = 2464 bits.
- $T_{frame} = 2464 / 100\,000\,000\,s = 24.64\,\mu s$.
- Slave contribution, assuming $t_{slave} \approx 1\,\mu s$: $32\,\mu s$ [Inference: hardware dependent].
- Cable round trip: $2 \cdot 100\,m \cdot 5\,ns/m = 1\,\mu s$.
- $T_{cycle,min} \approx 57.6\,\mu s + T_{master}$. A 250 µs or 1 ms cycle therefore leaves ample margin on the wire, and the host dominates the budget.
- Bus utilization at a 1 ms cycle: $24.64 / 1000 \approx 2.5\%$.

---

### Slave Engineering

#### Hardware Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>EtherCAT Slave Architecture (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">EtherCAT Slave Architecture (svg_diagram)</text>
<rect x="15" y="75" width="80" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="55" y="97" text-anchor="middle" font-size="12" fill="currentColor">PHY 0</text>
<text x="55" y="113" text-anchor="middle" font-size="10" fill="currentColor">(in / master)</text>
<rect x="15" y="215" width="80" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="55" y="237" text-anchor="middle" font-size="12" fill="currentColor">PHY 1</text>
<text x="55" y="253" text-anchor="middle" font-size="10" fill="currentColor">(out / next)</text>
<line x1="95" y1="100" x2="135" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#sa)" />
<line x1="135" y1="240" x2="97" y2="240" stroke="currentColor" stroke-width="2" marker-end="url(#sa)" />
<rect x="135" y="45" width="385" height="255" rx="10" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="327" y="68" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">EtherCAT Slave Controller (ESC)</text>
<rect x="150" y="85" width="130" height="55" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="215" y="108" text-anchor="middle" font-size="11" fill="currentColor">Frame processing</text>
<text x="215" y="124" text-anchor="middle" font-size="11" fill="currentColor">and auto-forwarder</text>
<rect x="150" y="155" width="130" height="45" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="215" y="182" text-anchor="middle" font-size="11" fill="currentColor">Distributed Clocks</text>
<rect x="150" y="215" width="130" height="45" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="215" y="236" text-anchor="middle" font-size="11" fill="currentColor">Error counters,</text>
<text x="215" y="250" text-anchor="middle" font-size="11" fill="currentColor">DL status, watchdogs</text>
<rect x="300" y="85" width="105" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="352" y="110" text-anchor="middle" font-size="11" fill="currentColor">FMMUs</text>
<rect x="300" y="135" width="105" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="352" y="160" text-anchor="middle" font-size="11" fill="currentColor">SyncManagers</text>
<rect x="300" y="185" width="105" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="352" y="205" text-anchor="middle" font-size="11" fill="currentColor">Registers</text>
<text x="352" y="218" text-anchor="middle" font-size="10" fill="currentColor">0x0000 and up</text>
<rect x="420" y="85" width="85" height="140" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="462" y="140" text-anchor="middle" font-size="11" fill="currentColor">Process</text>
<text x="462" y="156" text-anchor="middle" font-size="11" fill="currentColor">data RAM</text>
<text x="462" y="172" text-anchor="middle" font-size="10" fill="currentColor">0x1000 and up</text>
<rect x="300" y="238" width="205" height="30" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="402" y="258" text-anchor="middle" font-size="11" fill="currentColor">SII EEPROM interface</text>
<rect x="300" y="315" width="205" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,3" />
<text x="402" y="336" text-anchor="middle" font-size="11" fill="currentColor">SII EEPROM (I2C): identity, defaults</text>
<line x1="402" y1="315" x2="402" y2="270" stroke="currentColor" stroke-width="1.5" marker-end="url(#sa)" />
<line x1="520" y1="150" x2="585" y2="150" stroke="currentColor" stroke-width="2" marker-start="url(#sa)" marker-end="url(#sa)" />
<text x="552" y="140" text-anchor="middle" font-size="10" fill="currentColor">PDI</text>
<line x1="520" y1="195" x2="585" y2="195" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#sa)" />
<text x="552" y="213" text-anchor="middle" font-size="10" fill="currentColor">IRQ, SYNC0/1</text>
<rect x="585" y="95" width="180" height="135" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="675" y="118" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Application MCU / FPGA</text>
<text x="675" y="140" text-anchor="middle" font-size="11" fill="currentColor">EtherCAT slave stack</text>
<text x="675" y="158" text-anchor="middle" font-size="11" fill="currentColor">AL state machine</text>
<text x="675" y="176" text-anchor="middle" font-size="11" fill="currentColor">Mailbox and CoE objects</text>
<text x="675" y="194" text-anchor="middle" font-size="11" fill="currentColor">PDO mapping</text>
<text x="675" y="212" text-anchor="middle" font-size="11" fill="currentColor">Device application</text>
<line x1="675" y1="230" x2="675" y2="275" stroke="currentColor" stroke-width="2" marker-end="url(#sa)" />
<rect x="595" y="275" width="160" height="45" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="675" y="302" text-anchor="middle" font-size="11" fill="currentColor">Sensors, actuators, drive</text>
</svg>

The ESC is either a dedicated ASIC, an FPGA IP core, or a block integrated in a microcontroller or SoC. The application never sits in the frame path. It reads and writes the ESC's dual-ported memory through the **PDI** and reacts to events (interrupts, SYNC0).

#### ESC Options

| Option | Type | Typical Use |
| --- | --- | --- |
| Beckhoff ET1100 | ASIC, up to 4 ports, about 8 KB process RAM | Full-featured devices, drives, couplers |
| Beckhoff ET1200 | ASIC, 2–3 ports, about 1 KB process RAM | Compact devices |
| Microchip LAN9252 / LAN9253 | ASIC with integrated PHYs, SPI or parallel host interface | Sensor and I/O nodes with a small MCU |
| Infineon XMC4800 | Cortex-M4 MCU with integrated ESC | Single-chip slaves |
| TI Sitara (ICSS-based) and Renesas RZ/T, RZ/N families | SoC with firmware- or hardware-implemented ESC | Drives, PLC-class devices |
| Beckhoff ESC IP core | FPGA IP for common FPGA families | Custom, high-performance, multi-protocol designs |

Port counts, RAM sizes, and features differ by revision and variant. Confirm against the current datasheet [Unverified].

#### Process Data Interface (PDI) Choices

| PDI | Characteristics |
| --- | --- |
| Digital I/O | No application processor. The ESC drives a few dozen I/O pins directly (no CoE, no mailbox) |
| SPI | Few pins, lower throughput, access latency counts against the cycle budget |
| 8/16-bit parallel (asynchronous or synchronous microcontroller interface) | Higher throughput, more pins |
| On-chip bus (for FPGA or SoC integration) | Lowest latency, memory-mapped access |

Choose the PDI by process data size, cycle time, and how many register accesses the ISR needs per cycle. At 250 µs cycles, an SPI link at a few MHz can consume a large part of the budget.

#### Essential ESC Registers

| Address | Function |
| --- | --- |
| `0x0000`–`0x0008` | Type, revision, build, supported FMMUs/SyncManagers, RAM size, port descriptor, features |
| `0x0010` / `0x0012` | Configured station address / station alias |
| `0x0100` / `0x0110` | DL control / DL status (port link, loop state, communication per port) |
| `0x0120` | AL control (state request, error acknowledge bit `0x10`) |
| `0x0130` / `0x0134` | AL status (with error flag) / AL status code |
| `0x0204` / `0x0220` | AL event mask / AL event request (SM events, DC events, mailbox events) |
| `0x0300`+ | Per-port RX error counters, forwarded RX errors, ECAT processing unit error counter, lost-link counters |
| `0x0400`, `0x0420`, `0x0440` | Watchdog divider, process data watchdog time, watchdog status |
| `0x0500` | SII EEPROM interface |
| `0x0600`+ | FMMU configuration (16 bytes each) |
| `0x0800`+ | SyncManager configuration (8 bytes each) |
| `0x0900`+ | DC receive time stamps per port |
| `0x0910` | DC system time |
| `0x0920` / `0x0928` | DC system time offset / system time delay |
| `0x0981` | DC activation (cyclic operation, SYNC0, SYNC1) |
| `0x0990` / `0x09A0` / `0x09A4` | DC start time / SYNC0 cycle time / SYNC1 cycle time |
| `0x1000`+ | Process data RAM (mailboxes and process data buffers are placed here) |

#### AL State Machine

| State | Code | Meaning | Outputs |
| --- | --- | --- | --- |
| Init | `0x01` | No mailbox, no process data. Master sets station address | Not driven |
| Pre-Operational | `0x02` | Mailbox active (SDO, FoE, etc.), parameterization | Not driven |
| Bootstrap | `0x03` | Optional. Mailbox restricted to firmware download (FoE) | Not driven |
| Safe-Operational | `0x04` | Mailbox plus inputs valid | Safe state |
| Operational | `0x08` | Mailbox, inputs, and outputs all valid | Driven from process data |

Legal sequence: Init to Pre-Op to Safe-Op to Op. Any step down is allowed. When a slave refuses a transition it sets the error flag (`0x10`) in the AL status and writes a code to `0x0134`. The master must acknowledge by writing the state plus `0x10` to AL control.

| AL Status Code | Typical Meaning |
| --- | --- |
| `0x0011` | Invalid requested state change |
| `0x0012` | Unknown requested state |
| `0x0016` | Invalid mailbox configuration (Pre-Op) |
| `0x0017` | Invalid SyncManager configuration |
| `0x001A` | Synchronization error |
| `0x001B` | SyncManager watchdog (process data not refreshed in time) |
| `0x001D` / `0x001E` | Invalid output / input configuration |
| `0x0024` / `0x0025` | Invalid input / output mapping |
| `0x002C` | Fatal synchronization error |
| `0x0030` | Invalid DC SYNC configuration |
| `0x0032` | DC PLL error |
| `0x0050` | EEPROM no access |

Consult the protocol specification (ETG.1000) and device documentation for the complete table.

#### SyncManagers and FMMUs

A **SyncManager (SM)** guards a region of ESC memory for consistent exchange between the EtherCAT side and the application. It is configured by an 8-byte structure: physical start address (2 B), length (2 B), control byte, status, activate, and PDI control.

- **Mailbox mode**: single-buffer handshake. SM0 carries master-to-slave mailbox messages and SM1 carries slave-to-master messages (by convention).
- **Buffered mode** (three-buffer): used for process data. SM2 carries outputs (master to slave) and SM3 carries inputs (slave to master) by convention. Reads always return the last complete data set, and writers never block.

An **FMMU** is a 16-byte descriptor: logical start address (4 B), length (2 B), logical start and stop bit (1 B each), physical start address (2 B), physical start bit (1 B), type (read/write direction), and activation. It binds a window in the logical address space to an SM buffer.

#### Mailbox and CANopen over EtherCAT (CoE)

The mailbox header is 6 bytes: length (2), address (2), channel and priority (1), type and counter (1). Mailbox types:

| Type | Protocol | Purpose |
| --- | --- | --- |
| 0 | Error | Mailbox error reply |
| 1 | AoE | ADS over EtherCAT |
| 2 | EoE | Ethernet tunneling |
| 3 | CoE | CANopen over EtherCAT: SDO, SDO information, emergencies, PDO |
| 4 | FoE | File access, used for firmware update in Bootstrap |
| 5 | SoE | SERCOS over EtherCAT |
| 15 | VoE | Vendor-specific |

**CoE** organizes a device through an **object dictionary** addressed by index and subindex. Objects relevant to engineering:

| Index | Content |
| --- | --- |
| `0x1000`, `0x1008`–`0x100A`, `0x1018` | Device type, name, versions, identity object (vendor ID, product code, revision, serial) |
| `0x1600`–`0x17FF` | RxPDO mapping objects (outputs, received by the slave) |
| `0x1A00`–`0x1BFF` | TxPDO mapping objects (inputs, transmitted by the slave) |
| `0x1C00` | SyncManager communication types |
| `0x1C10`–`0x1C2F` | PDO assignment per SyncManager |
| `0x1C32` / `0x1C33` | Output / input SyncManager parameters (synchronization mode, cycle time, shift time, supported modes) |
| `0x6000`–`0x9FFF` | Device profile objects (for example CiA 402 drives: `0x6040` controlword, `0x6041` statusword, `0x607A` target position, `0x6064` position actual value) |

A mapping entry is a 32-bit value: index (16 bits), subindex (8 bits), bit length (8 bits). For example, mapping the controlword is `0x60400010` (index `0x6040`, subindex 0, 16 bits). Changing PDO assignment is only allowed in Pre-Op.

#### SII EEPROM

At power-up the ESC loads its configuration area from an I²C EEPROM (the **Slave Information Interface**). Selected word offsets:

| Word Address | Content |
| --- | --- |
| `0x0000`–`0x0003` | PDI control and configuration, sync impulse length, PDI configuration 2 |
| `0x0004` | Configured station alias |
| `0x0007` | Checksum of the configuration area (low byte) |
| `0x0008`, `0x000A`, `0x000C`, `0x000E` | Vendor ID, product code, revision, serial number (32 bits each) |
| `0x0014`–`0x001B` | Bootstrap and standard mailbox offsets and sizes |
| `0x001C` | Supported mailbox protocols |
| `0x0040` | Start of the category area |

Categories in the area following word `0x0040` are type-length-value records: strings (10), general (30), FMMU (40), SyncManager (41), TxPDO (50), RxPDO (51), DC (60), terminated by `0xFFFF`. A wrong PDI setting or checksum stops the ESC from starting its PDI correctly, a classic first-prototype failure.

**Example: SII Configuration Checksum**

```python
def sii_config_crc(first_14_bytes: bytes) -> int:
    """CRC-8, polynomial 0x07, initial value 0xFF, over words 0..6 of the SII."""
    assert len(first_14_bytes) == 14
    crc = 0xFF
    for byte in first_14_bytes:
        crc ^= byte
        for _ in range(8):
            crc = ((crc << 1) ^ 0x07) & 0xFF if crc & 0x80 else (crc << 1) & 0xFF
    return crc
```

Cross-check the result against the output of your vendor's EEPROM tool before relying on it [Unverified: parameters follow the common ESC datasheet description].

#### ESI File Authoring

The **EtherCAT Slave Information (ESI)** is an XML file, validated against ETG's schema, describing identity (vendor ID, product code, revision), supported physics, mailbox settings, SyncManagers, PDOs and their entries, DC modes, and optionally modular device profiles. Engineering rules:

- The vendor ID is assigned by ETG. Product code and revision are managed by the vendor. Incompatible changes to the object dictionary or PDO layout require a new revision number so that masters can match ESI and device exactly.
- Keep the ESI, the SII content, and the object dictionary generated from the same source (a single device model), and check consistency in CI.
- Provide separate `Device` entries per PDO layout variant, or use alternative mappings (`Mandatory`, `Default`, `Fixed`, `Sm` attributes), so tools can offer valid selections.

#### Slave Software Structure

Synchronization modes the application can support (advertised in `0x1C32`/`0x1C33` and in the ESI):

| Mode | Trigger for application cycle | Use |
| --- | --- | --- |
| Free run | Local timer, independent of the bus | Slow I/O |
| SM-synchronous | SM2 (outputs) or SM3 (inputs) event, tied to the frame arrival | Fast I/O with bounded jitter equal to the master jitter |
| DC-synchronous | SYNC0 (and optionally SYNC1) event from the DC unit | Coordinated motion, simultaneous sampling |

A typical firmware layout (event-driven):

1. Initialize hardware and the ESC; the stack checks the SII-loaded configuration.
2. Main loop services the mailbox (SDO, FoE) and AL state transitions at lower priority.
3. A high-priority ISR (SM2 event or SYNC0) calls the application: copy outputs from ESC RAM, run the control step, copy inputs to ESC RAM.
4. On Safe-Op and Pre-Op entry, outputs go to a defined safe state.

**Example: Application Layer Skeleton for a Drive Built on a Slave Stack**

The function names follow the Beckhoff Slave Stack Code (SSC) convention. Names and signatures vary between stack versions and generators [Unverified], so treat this as a structural template.

```c
#include <string.h>
#include "ecat_def.h"
#include "applInterface.h"

typedef struct { uint16_t controlword; int32_t target_position; } rxpdo_t;  /* 0x1600 */
typedef struct { uint16_t statusword;  int32_t actual_position; } txpdo_t;  /* 0x1A00 */

static rxpdo_t rx;
static txpdo_t tx;

UINT16 APPL_StartMailboxHandler(void) { return ALSTATUSCODE_NOERROR; }
UINT16 APPL_StopMailboxHandler(void)  { return ALSTATUSCODE_NOERROR; }

/* Pre-Op -> Safe-Op: validate the mapping the master configured via SDO */
UINT16 APPL_StartInputHandler(UINT16 *pIntMask)
{
    /* Reject unsupported mappings with ALSTATUSCODE_INVALIDINPUTMAPPING */
    return ALSTATUSCODE_NOERROR;
}

/* Safe-Op -> Op: allow the power stage to follow outputs */
UINT16 APPL_StartOutputHandler(void) { return ALSTATUSCODE_NOERROR; }

/* Op -> Safe-Op (also on SM watchdog expiry): drive to a safe state */
UINT16 APPL_StopOutputHandler(void)
{
    rx.controlword = 0x0000;          /* disable power stage */
    return ALSTATUSCODE_NOERROR;
}

void APPL_InputMapping(UINT16 *pData)  { memcpy(pData, &tx, sizeof(tx)); }
void APPL_OutputMapping(UINT16 *pData) { memcpy(&rx, pData, sizeof(rx)); }

/* Runs on the SM2 or SYNC0 event, keep it short and deterministic */
void APPL_Application(void)
{
    /* control_step(&rx, &tx); */
}
```

Keep the ISR free of blocking calls, dynamic allocation, and slow PDI transfers. Measure the worst-case execution time against the cycle time and the SYNC0 shift time.

#### Watchdogs and Safe Outputs

The process data watchdog is configured by a divider and a count:

$$T_{wd} = \text{count} \cdot \frac{\text{divider} + 2}{25\,\text{MHz}}$$

With the common default divider 2498, one count equals $2500 / 25\,\text{MHz} = 100\,\mu s$, so a count of 1000 gives 100 ms. When the SM2 watchdog expires, the ESC reports the event, the slave falls back from Op to Safe-Op, and the application must drive outputs to their safe state. Choose the watchdog time as a small multiple of the master cycle time, and never disable it on devices that control actuators.

#### Hardware Design Checklist

- Use a PHY that supports 100BASE-TX full duplex with the fast link-loss detection and deterministic latency the ESC needs. Disable Energy-Efficient Ethernet and any feature that changes latency or delays link-down reporting. Follow the ESC vendor's PHY selection guidance.
- Use a 25 MHz clock with the tolerance the ESC datasheet requires. DC accuracy and drift depend on oscillator quality.
- Route link/activity signals to the ESC so DL status and port loop control are correct. Wrong port wiring produces topologies the master cannot detect.
- Provide proper magnetics, ESD protection, and shielding. EtherCAT frames traverse every node twice (out and back), so an error at any hop impacts the entire cycle.
- Verify the unconnected-port behavior: an open port must loop the frame back automatically.

#### Conformance and Certification

Production devices require ETG membership and a vendor ID. The ETG **Conformance Test Tool (CTT)** exercises the state machine, mailbox, SII, DC, and ESI consistency, and ETG offers certification at test labs. Run the CTT in CI where hardware setups allow it, and treat ESI validation as a gate on every release.

---

### Master Engineering

#### Architecture

```mermaid
flowchart LR
    APP["Application / Control Task"] -->|"process image"| CE["Cyclic Engine"]
    APP -->|"SDO / FoE requests"| MB["Acyclic and Mailbox Handler"]
    CFG["ESI / ENI Configuration"] --> SM["Master State Machine and Configurator"]
    SM --> CE
    SM --> MB
    SM --> DC["DC Manager"]
    CE --> DRV["Frame Scheduler and NIC Driver"]
    MB --> DRV
    DC --> CE
    DRV --> NIC["Ethernet Port 1 and optional Port 2"]
    DIAG["Diagnostics and Logging"] -.-> CE
    DIAG -.-> SM
```

| Component | Responsibility |
| --- | --- |
| NIC driver | Raw frame access with minimal latency: kernel-bypass or dedicated driver, or `AF_PACKET` raw sockets for moderate cycle times |
| Frame scheduler | Packs datagrams into frames (cyclic LRW, DC FRMW, acyclic mailbox polling), handles retries and redundancy |
| Cyclic engine | Executes the periodic send and receive, checks WKC per datagram, exposes the process image |
| Acyclic handler | SDO read and write (including segmented transfer), emergencies, FoE, EoE; must never delay the cyclic task |
| Configurator | Applies ENI or discovered configuration, drives the state machine per slave |
| DC manager | Delay measurement, offset compensation, drift compensation, SYNC0 programming |
| Supervisor | Link state, slave states, error counters, recovery, hot connect |

#### Master Stack Options

| Stack | Characteristics |
| --- | --- |
| SOEM (Simple Open EtherCAT Master) | Open-source C library, user-space, raw sockets; easy to embed, modest real-time performance unless paired with an RT kernel and a good NIC |
| IgH EtherCAT Master | Open-source Linux kernel module with a user-space API and the `ethercat` command-line tool; requires a supported or generic driver |
| Acontis EC-Master, Beckhoff TwinCAT | Commercial stacks with broad feature coverage, real-time OS and driver support, and conformance-tested feature sets |
| EtherCrab | Rust-based open-source master with an async-oriented API [Unverified: check current maintenance status and feature coverage] |
| ros2_control adapters | ROS 2 hardware-interface plugins that wrap an EtherCAT master for robotics [Unverified: maintenance status varies] |

Licensing and feature sets change between releases. Verify them before committing a product. ETG also defines master classes and conformance expectations (ETG.1500). Check the current revision for the mandatory features.

#### Startup and Configuration Sequence

```mermaid
flowchart TD
    A["Open NIC, verify link, no foreign traffic"] --> B["BWR: reset ESC registers, request INIT"]
    B --> C["BRD register 0x0000: WKC equals slave count"]
    C --> D["APWR: assign station addresses via position"]
    D --> E["Read SII: vendor, product, revision, mailbox, categories"]
    E --> F["Compare with ENI or ESI, read DL status for topology"]
    F --> G["Configure mailbox SyncManagers 0 and 1"]
    G --> H["Request PRE-OP and check AL status"]
    H --> I["SDO startup commands: PDO assignment and mapping, modes"]
    I --> J["Compute process image, configure SM2, SM3 and FMMUs"]
    J --> K["DC: measure delays, set offsets, compensate drift, program SYNC0"]
    K --> L["Request SAFE-OP, start cyclic frames"]
    L --> M["Verify WKC, inputs valid"]
    M --> N["Request OP"]
```

| Step | Datagrams and Registers | Failure Indicators |
| --- | --- | --- |
| Count slaves | BRD to `0x0000` | WKC differs from the ENI slave count |
| Reset | BWR to FMMU (`0x0600`..), SM (`0x0800`..), DC (`0x0980`..), then AL control | Not all slaves reached Init |
| Address assignment | APWR to `0x0010` with $ADP = -\text{position}$ | WKC not 1 for each datagram |
| Identity check | SII read through registers `0x0500`+ | Vendor/product/revision mismatch with ENI |
| Mailbox setup | SM0 and SM1 from SII or ENI (address, size, control byte) | AL status code `0x0016` |
| Pre-Op configuration | CoE SDO downloads | SDO abort codes, timeouts |
| Process data setup | SM2/SM3 and FMMU registers | AL status codes `0x0017`, `0x001D`, `0x001E`, `0x0024`, `0x0025` |
| Safe-Op to Op | AL control writes with state polling | `0x001A`, `0x001B`, `0x002C`, DC codes `0x0030`–`0x0035` |

Safe-Op is entered only after the master has begun sending cyclic frames, because slaves with an SM watchdog or DC need valid process data to validate their configuration.

#### ESI and ENI

The **ESI** describes a device type. The **ENI (EtherCAT Network Information)** describes one concrete network: the order and identity of slaves, mailbox and process data parameters, SyncManager and FMMU setup, initialization commands per transition, and the process image layout. An engineering tool generates the ENI from the ESI files, and the master loads it at startup. Masters can also configure dynamically from the ESI plus the discovered topology. Strict ENI-based commissioning gives repeatable behavior and detects wrong or swapped devices at startup, which matters in production.

#### Process Image and Logical Addressing

The master assigns logical addresses to each slave's output and input regions and creates one or several LRW (or LWR plus LRD) datagrams that cover the whole region. Every slave's FMMUs map from the logical windows to its SM2 and SM3 buffers. With separate FMMUs for output and input data, a single LRW datagram both delivers outputs and collects inputs:

- The datagram carries the outputs from the master in its data field.
- Each slave copies its output bytes from the passing datagram and writes its input bytes into the corresponding input bytes.
- When the frame returns, the master finds the up-to-date inputs in the same buffer.

If a process image exceeds one frame, the master splits it across several frames or datagrams. Each datagram has its own WKC and its own expected value.

#### Cyclic Engine

**Example: SOEM Cyclic Master with a Pre-Op Hook**

SOEM's API differs between major versions. Verify function names against the version you build [Unverified].

```c
#include <stdio.h>
#include <string.h>
#include <time.h>
#include "ethercat.h"

#define CYCLE_NS      1000000L          /* 1 ms */
#define DRIVE_VENDOR  0x00000000u       /* placeholder: replace with the device identity */
#define DRIVE_PRODUCT 0x00000000u

static char IOmap[4096];

/* Called by SOEM between Pre-Op and Safe-Op for the matching slave */
static int drive_setup(uint16 slave)
{
    uint8 mode = 8;                     /* CiA 402 object 0x6060: cyclic synchronous position */
    ec_SDOwrite(slave, 0x6060, 0x00, FALSE, sizeof(mode), &mode, EC_TIMEOUTRXM);
    ec_dcsync0(slave, TRUE, CYCLE_NS, 0);   /* program SYNC0 for this slave */
    return 1;
}

static void add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) { t->tv_nsec -= 1000000000L; t->tv_sec++; }
}

int main(int argc, char *argv[])
{
    if (argc < 2) { fprintf(stderr, "usage: %s <ifname>\n", argv[0]); return 1; }
    if (!ec_init(argv[1])) { fprintf(stderr, "ec_init failed\n"); return 1; }

    if (ec_config_init(FALSE) <= 0) {
        fprintf(stderr, "no slaves found\n");
        ec_close();
        return 1;
    }

    for (int i = 1; i <= ec_slavecount; i++) {
        if (ec_slave[i].eep_man == DRIVE_VENDOR && ec_slave[i].eep_id == DRIVE_PRODUCT)
            ec_slave[i].PO2SOconfig = drive_setup;
    }

    ec_config_map(&IOmap);
    ec_configdc();                                            /* DC delay and offset setup */
    ec_statecheck(0, EC_STATE_SAFE_OP, EC_TIMEOUTSTATE * 4);

    int expected_wkc = ec_group[0].outputsWKC * 2 + ec_group[0].inputsWKC;

    ec_slave[0].state = EC_STATE_OPERATIONAL;
    ec_send_processdata();
    ec_receive_processdata(EC_TIMEOUTRET);
    ec_writestate(0);
    for (int chk = 200; chk > 0 && ec_slave[0].state != EC_STATE_OPERATIONAL; chk--) {
        ec_send_processdata();
        ec_receive_processdata(EC_TIMEOUTRET);
        ec_statecheck(0, EC_STATE_OPERATIONAL, 50000);
    }
    if (ec_slave[0].state != EC_STATE_OPERATIONAL) {
        fprintf(stderr, "not all slaves reached OP\n");
        ec_slave[0].state = EC_STATE_INIT;
        ec_writestate(0);
        ec_close();
        return 1;
    }

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (int cycle = 0; cycle < 10000; cycle++) {
        add_ns(&next, CYCLE_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        /* write outputs: memcpy(ec_slave[1].outputs, &cmd, ec_slave[1].Obytes); */
        ec_send_processdata();
        int wkc = ec_receive_processdata(EC_TIMEOUTRET);

        if (wkc < expected_wkc) {
            /* fault path: command safe outputs, find the failing slave, run recovery */
            ec_readstate();
        } else {
            /* read inputs: ec_slave[1].inputs, ec_slave[1].Ibytes */
        }
    }

    ec_slave[0].state = EC_STATE_INIT;
    ec_writestate(0);
    ec_close();
    return 0;
}
```

This sketch omits drift compensation for the DC reference clock and fault recovery. Production masters add a PI controller on the cycle start time (or on the reference clock offset) and a recovery state machine. `ec_receive_processdata` timeouts are in microseconds. Raw socket access requires root or `CAP_NET_RAW`.

**Example: IgH Master Application (Domains and DC)**

```c
#include <ecrt.h>
#include <stdint.h>

#define VENDOR_ID    0x00000000   /* placeholder identity */
#define PRODUCT_CODE 0x00000000
#define CYCLE_NS     1000000u

static ec_pdo_entry_info_t rx_entries[] = {
    {0x6040, 0x00, 16},   /* controlword */
    {0x607A, 0x00, 32},   /* target position */
};
static ec_pdo_entry_info_t tx_entries[] = {
    {0x6041, 0x00, 16},   /* statusword */
    {0x6064, 0x00, 32},   /* position actual value */
};
static ec_pdo_info_t rx_pdos[] = { {0x1600, 2, rx_entries} };
static ec_pdo_info_t tx_pdos[] = { {0x1A00, 2, tx_entries} };
static ec_sync_info_t syncs[] = {
    {0, EC_DIR_OUTPUT, 0, NULL,    EC_WD_DISABLE},
    {1, EC_DIR_INPUT,  0, NULL,    EC_WD_DISABLE},
    {2, EC_DIR_OUTPUT, 1, rx_pdos, EC_WD_ENABLE},
    {3, EC_DIR_INPUT,  1, tx_pdos, EC_WD_DISABLE},
    {0xff}
};

static unsigned int off_ctrl, off_target, off_status, off_actual;
static const ec_pdo_entry_reg_t regs[] = {
    {0, 0, VENDOR_ID, PRODUCT_CODE, 0x6040, 0, &off_ctrl},
    {0, 0, VENDOR_ID, PRODUCT_CODE, 0x607A, 0, &off_target},
    {0, 0, VENDOR_ID, PRODUCT_CODE, 0x6041, 0, &off_status},
    {0, 0, VENDOR_ID, PRODUCT_CODE, 0x6064, 0, &off_actual},
    {}
};

int setup(ec_master_t **mp, ec_domain_t **dp, uint8_t **pdp)
{
    ec_master_t *master = ecrt_request_master(0);
    ec_domain_t *domain = master ? ecrt_master_create_domain(master) : NULL;
    if (!master || !domain) return -1;

    ec_slave_config_t *sc = ecrt_master_slave_config(master, 0, 0, VENDOR_ID, PRODUCT_CODE);
    if (!sc || ecrt_slave_config_pdos(sc, EC_END, syncs)) return -1;
    if (ecrt_domain_reg_pdo_entry_list(domain, regs)) return -1;

    ecrt_slave_config_dc(sc, 0x0300, CYCLE_NS, 0, 0, 0);   /* SYNC0 enabled, no shift */

    if (ecrt_master_activate(master)) return -1;
    *mp = master; *dp = domain; *pdp = ecrt_domain_data(domain);
    return 0;
}

/* One cycle; app_time_ns is the application time in ns since 2000-01-01 (DC epoch) */
void cycle(ec_master_t *m, ec_domain_t *d, uint8_t *pd, uint64_t app_time_ns)
{
    ecrt_master_receive(m);
    ecrt_domain_process(d);

    uint16_t status = EC_READ_U16(pd + off_status);
    int32_t  actual = EC_READ_S32(pd + off_actual);
    (void)status; (void)actual;
    EC_WRITE_U16(pd + off_ctrl, 0x000F);
    EC_WRITE_S32(pd + off_target, 0);

    ecrt_domain_queue(d);
    ecrt_master_application_time(m, app_time_ns);
    ecrt_master_sync_reference_clock(m);
    ecrt_master_sync_slave_clocks(m);
    ecrt_master_send(m);
}
```

Use `ethercat slaves -v`, `ethercat pdos`, and `ethercat upload` from the IgH tool to discover identities and PDO layouts for the structures above. Driver availability and packaging differ across Linux distributions and kernel versions [Unverified].

#### Acyclic Traffic: SDO, FoE, and Firmware Update

- **SDO access**: the master writes a request into the slave's mailbox SM, then polls (or is notified through the SM1 mailbox-full event) for the reply. Large objects use segmented transfer. Always enforce timeouts and handle SDO abort codes.
- **Isolation from the cyclic path**: queue acyclic requests in a lower-priority task and interleave them as additional datagrams only when the cycle has slack. A blocking SDO inside the cyclic task is a common source of missed cycles.
- **Firmware update (FoE)**: request Bootstrap state from Init, transfer the file through FoE write (with the device's password if required), then re-initialize. A power loss during update should leave the device recoverable, so implement dual-bank or protected bootloaders in the slave.

#### Distributed Clocks

**Distributed Clocks** give every DC-capable slave a local copy of a 64-bit system time (nanoseconds since 2000-01-01). 32-bit ESCs wrap after about 4.29 s, so the master must handle both widths. One slave, normally the first DC-capable slave, is the **reference clock**.

Master procedure:

1. **Latch receive times**: a broadcast write to `0x0900` makes every slave store the time at which the frame passed each port. The master then reads these stamps.
2. **Compute propagation delays**. In a line, with $t_{n,0}$ the time stamp of the outbound pass at slave $n$ and $t_{n,1}$ the stamp of the returning frame at its downstream port, the cable delay between slave $n$ and slave $n+1$ is approximately:

$$t_{cable}(n, n{+}1) = \frac{(t_{n,1} - t_{n,0}) - (t_{n+1,1} - t_{n+1,0})}{2}$$

Branches in tree or star topologies need the full topology graph. Write the cumulative delay to `0x0928`.

3. **Compute offsets**. For slave $n$ with accumulated delay $d_n$ from the reference, reference stamp $t_{ref}$, and local stamp $t_n$ of the same frame:

$$\text{offset}_n = t_{ref} + d_n - t_n$$

Write it to `0x0920`.

4. **Static drift compensation**: send several thousand FRMW/ARMW datagrams so each slave's local clock locks to the reference before SYNC0 is enabled. This avoids large jumps.
5. **Program SYNC0**: write the cycle time (`0x09A0`), a start time well in the future aligned to the cycle (`0x0990`), then set the activation register (`0x0981`). Writing the start time in the past causes erratic output.
6. **Runtime drift compensation**: add one FRMW or ARMW datagram to every cycle that copies the reference clock's `0x0910` into all subsequent slaves.
7. **Master synchronization**: either adjust the master cycle start to the reference clock, or send the master's time into the reference slave. Monitor system time differences (`0x092C`) and the AL status for DC errors.

Timing constraint: process data must reach every slave before SYNC0 fires. With transmit time $t_{tx}$ on the master's time base:

$$t_{SYNC0} \ge t_{tx} + T_{frame} + t_{prop,max} + t_{margin}$$

The margin is the ESC and application latency plus the master's cycle jitter. A shift time (`SYNC0` offset relative to the cycle start) implements this margin.

#### Supervision, Error Handling, and Recovery

| Event | Detection | Reaction |
| --- | --- | --- |
| Frame lost | No receive within timeout, WKC missing | Count consecutive losses, tolerate a configured number, then escalate |
| Slave missing or cable break | WKC below expected, DL status port changes, lost-link counters | Locate via topology scan, stop outputs, attempt recovery |
| Slave fell back to Safe-Op or Pre-Op | Poll AL status (FPRD per slave) after any WKC fault | Read the AL status code, acknowledge, reconfigure, re-enter Op |
| High CRC or RX error counters | Poll `0x0300`+ periodically | Flag the segment for cable, connector, or EMC inspection |
| SM watchdog expiry | AL code `0x001B`, SM watchdog status | Check master cycle jitter and watchdog configuration |
| DC desynchronization | DC error codes, system time difference | Re-run DC init, check reference clock and cable changes |

Redundancy options:

- **Cable redundancy**: the master has two ports and sends the frame out of both, closing a line into a ring. After a break, the frames still reach all slaves from either side, and the master combines the two partial results. Cable redundancy works with ESCs that loop frames at open ports, with no slave-side software.
- **Master redundancy** (hot standby): needs a synchronized process image and a defined takeover protocol, usually vendor-specific [Unverified: no single standard approach].
- **Hot connect groups**: slaves that may be absent at startup (tool changers, mobile modules) are placed in groups that the master can attach and detach at runtime. Use alias addressing so devices can be identified independent of position.

#### Real-Time Host Tuning

A software master is only as deterministic as its host. Typical measures:

```bash
# Dedicated NIC for EtherCAT (example interface name: enp3s0). Option support depends on the driver.
sudo ip link set enp3s0 up
sudo ethtool -C enp3s0 rx-usecs 0 tx-usecs 0 adaptive-rx off adaptive-tx off   # no interrupt coalescing
sudo ethtool -K enp3s0 gro off gso off tso off lro off                         # no offload batching
sudo ethtool --set-eee enp3s0 eee off                                          # no energy-efficient Ethernet

# Fixed CPU frequency
echo performance | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor

# Kernel command line (example): reserve cores 2 and 3 for the control task
#   isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 irqaffinity=0,1 processor.max_cstate=1

# Check achievable latency under load before trusting a cycle time
sudo cyclictest -m -Sp90 -i200 -h400 -q
```

Combine these with a PREEMPT_RT kernel, `SCHED_FIFO` priority, locked memory (`mlockall`), pre-allocated buffers, absolute-time sleeps (`clock_nanosleep` with `TIMER_ABSTIME`), and CPU affinity for the IRQ handler and the cyclic thread. Achievable jitter depends on the platform, drivers, and system load.

---

### Software Engineering Practices

#### Testable Master Logic with a Simulated Bus

Separating the bus transport from the configuration and state-machine logic allows unit tests in CI without hardware. The simulation below models only the pieces needed to test startup: broadcast, auto-increment, and configured-address datagrams; the working counter; and a simplified AL state machine.

```python
import pytest

INIT, PREOP, SAFEOP, OP = 0x01, 0x02, 0x04, 0x08
AL_ERROR_ACK = 0x10
REG_TYPE = 0x0000
REG_STATION = 0x0010
REG_AL_CONTROL = 0x0120
REG_AL_STATUS = 0x0130
REG_AL_STATUS_CODE = 0x0134
ALLOWED_UP = {(INIT, PREOP), (PREOP, SAFEOP), (SAFEOP, OP)}


class StateChangeError(RuntimeError):
    """args[0] maps slave position to (AL status byte, AL status code)."""


class SimSlave:
    """Minimal ESC register model: station address and a simplified AL state machine."""

    def __init__(self):
        self.mem = bytearray(0x1000)
        self.mem[REG_TYPE] = 0x11            # arbitrary value for the simulation
        self.mem[REG_AL_STATUS] = INIT

    @property
    def al_state(self):
        return self.mem[REG_AL_STATUS] & 0x0F

    def write(self, ado, data):
        self.mem[ado:ado + len(data)] = data
        if ado <= REG_AL_CONTROL < ado + len(data):
            self._handle_al_control(self.mem[REG_AL_CONTROL])

    def _set_status(self, state, code, error=False):
        self.mem[REG_AL_STATUS] = state | (AL_ERROR_ACK if error else 0)
        self.mem[REG_AL_STATUS_CODE:REG_AL_STATUS_CODE + 2] = code.to_bytes(2, "little")

    def _handle_al_control(self, value):
        requested, ack = value & 0x0F, bool(value & AL_ERROR_ACK)
        current = self.al_state
        if self.mem[REG_AL_STATUS] & AL_ERROR_ACK and not ack:
            return                                   # error stays latched until acknowledged
        self._set_status(current, 0x0000)            # clears any latched error
        if requested == current:
            return
        if requested not in (INIT, PREOP, SAFEOP, OP):
            self._set_status(current, 0x0012, error=True)    # unknown requested state
        elif requested < current or (current, requested) in ALLOWED_UP:
            self._set_status(requested, 0x0000)
        else:
            self._set_status(current, 0x0011, error=True)    # invalid state change


class SimBus:
    def __init__(self, count):
        self.slaves = [SimSlave() for _ in range(count)]
        self.reachable = count

    def break_before(self, position):
        """Simulate a cable break: slaves at index >= position are not reached."""
        self.reachable = position

    def transact(self, cmd, adp, ado, data=b"", length=None):
        n = len(data) if length is None else length
        out = bytearray(n)
        wkc = 0
        for pos, slave in enumerate(self.slaves[: self.reachable]):
            if cmd in ("BRD", "BWR"):
                hit = True
            elif cmd in ("APRD", "APWR"):
                hit = ((adp + pos) & 0xFFFF) == 0
            elif cmd in ("FPRD", "FPWR"):
                hit = int.from_bytes(slave.mem[REG_STATION:REG_STATION + 2], "little") == adp
            else:
                raise ValueError(cmd)
            if not hit:
                continue
            if cmd.endswith("RD"):
                for i in range(n):
                    out[i] |= slave.mem[ado + i]     # broadcast reads are OR-ed
            else:
                slave.write(ado, data)
            wkc += 1
        return bytes(out), wkc


class Master:
    BASE_ADDR = 0x1001

    def __init__(self, bus):
        self.bus = bus
        self.count = 0

    def scan(self, expected=None):
        _, wkc = self.bus.transact("BRD", 0, REG_TYPE, length=1)
        if expected is not None and wkc != expected:
            raise RuntimeError(f"expected {expected} slaves, WKC reports {wkc}")
        self.count = wkc
        for pos in range(self.count):
            adp = (-pos) & 0xFFFF
            addr = (self.BASE_ADDR + pos).to_bytes(2, "little")
            _, w = self.bus.transact("APWR", adp, REG_STATION, addr)
            if w != 1:
                raise RuntimeError(f"address assignment failed at position {pos}")
        return self.count

    def _read(self, pos, reg, length):
        data, w = self.bus.transact("FPRD", self.BASE_ADDR + pos, reg, length=length)
        if w != 1:
            raise RuntimeError(f"slave {pos} did not answer")
        return data

    def request_state(self, target):
        _, wkc = self.bus.transact("BWR", 0, REG_AL_CONTROL, bytes([target]))
        if wkc != self.count:
            raise RuntimeError(f"state request reached {wkc} of {self.count} slaves")
        failed = {}
        for pos in range(self.count):
            status = self._read(pos, REG_AL_STATUS, 1)[0]
            if status != target:
                code = int.from_bytes(self._read(pos, REG_AL_STATUS_CODE, 2), "little")
                failed[pos] = (status, code)
                ack = bytes([(status & 0x0F) | AL_ERROR_ACK])
                self.bus.transact("FPWR", self.BASE_ADDR + pos, REG_AL_CONTROL, ack)
        if failed:
            raise StateChangeError(failed)

    def bring_up(self):
        for state in (INIT, PREOP, SAFEOP, OP):
            self.request_state(state)


def test_bring_up_reaches_op():
    bus = SimBus(3)
    master = Master(bus)
    assert master.scan(expected=3) == 3
    master.bring_up()
    assert all(s.al_state == OP for s in bus.slaves)


def test_illegal_transition_reports_status_code():
    bus = SimBus(2)
    master = Master(bus)
    master.scan(expected=2)
    with pytest.raises(StateChangeError) as exc:
        master.request_state(SAFEOP)         # Init -> Safe-Op is not a legal request
    assert exc.value.args[0][0][1] == 0x0011
    assert all(s.al_state == INIT for s in bus.slaves)   # error acknowledged


def test_cable_break_detected_by_working_counter():
    bus = SimBus(4)
    bus.break_before(2)
    with pytest.raises(RuntimeError):
        Master(bus).scan(expected=4)
```

The simulation extends naturally: add SII reads, mailbox SMs, an SDO responder, DC time registers, and fault injection (random frame loss, WKC drops) to exercise the supervisor.

#### ESI Inspection and Validation in CI

A short parser helps check that the ESI matches the firmware's object dictionary and the PDO sizes the application expects.

```python
import sys
import xml.etree.ElementTree as ET


def parse_hex(text):
    t = (text or "").strip()
    return int(t[2:], 16) if t.lower().startswith("#x") else int(t, 0)


def pdo_bits(pdo):
    return sum(parse_hex(e.findtext("BitLen")) for e in pdo.iterfind("Entry"))


def summarize_esi(path):
    root = ET.parse(path).getroot()
    vendor_id = parse_hex(root.findtext("./Vendor/Id"))
    print(f"Vendor ID: 0x{vendor_id:08X}")
    for dev in root.iterfind("./Descriptions/Devices/Device"):
        type_el = dev.find("Type")
        product = parse_hex(type_el.get("ProductCode"))
        revision = parse_hex(type_el.get("RevisionNo"))
        print(f"Device {type_el.text}: product 0x{product:08X}, revision 0x{revision:08X}")
        for sm_index, sm in enumerate(dev.iterfind("Sm")):
            print(f"  SM{sm_index}: start {sm.get('StartAddress')}, control {sm.get('ControlByte')}, {sm.text}")
        rx = sum(pdo_bits(p) for p in dev.iterfind("RxPdo"))
        tx = sum(pdo_bits(p) for p in dev.iterfind("TxPdo"))
        print(f"  RxPDO total bits (outputs): {rx}, TxPDO total bits (inputs): {tx}")


if __name__ == "__main__":
    summarize_esi(sys.argv[1])
```

This handles flat device descriptions only. Real ESI files may use modules, slots, and mandatory or fixed PDO attributes, so extend the parser or use the ETG schema and validator for full checks. A CI job can fail when product code or revision change without a version bump, when PDO bit lengths differ from the compiled structs, or when the ESI no longer validates against the schema.

#### Recommended Practices

- **Abstract the master behind a port** (an interface for cyclic exchange, SDO access, and state requests). Application code stays testable against a simulated bus and portable across master stacks.
- **Keep the cyclic task minimal**: no logging to disk, no allocation, no blocking calls. Push diagnostics through lock-free queues to a lower-priority thread.
- **Version-pin the configuration set**: ESI files, ENI, firmware version, and PDO mapping are one deliverable. Validate them together on every build.
- **Verify identity at startup**: compare vendor ID, product code, revision (and optionally serial number) with the ENI before leaving Init, and refuse to enter Op on mismatch.
- **Record per-cycle statistics**: cycle time min, mean, and max, missed cycles, WKC faults, DC offset, and port error counters. They are the earliest warning for cabling and scheduling problems.
- **Test with faults**: cable pulls, slave power cycles, EMC-style frame corruption, and simulated overload of the host. Define the safe output behavior for each and test it.
- **Plan firmware updates**: provide a Bootstrap state with FoE, verify images before activation, and keep a recovery path.

---

### Diagnostics and Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Slave count lower than expected | Cable or connector fault, ESC without power, PHY or magnetics problem, wrong port wiring | Link LEDs, DL status (`0x0110`), try a different cable, scan with a vendor tool |
| Slave stays in Init | Station address assignment failed, SII or PDI misconfiguration, EEPROM checksum error | AL status code, SII dump, verify PDI settings and EEPROM checksum |
| Pre-Op refused (`0x0016`) | Mailbox SM addresses or sizes differ from the SII or ENI | Compare SM0/SM1 with the ESI values |
| Safe-Op refused (`0x0017`, `0x001D`, `0x001E`, `0x0024`, `0x0025`) | PDO mapping inconsistent with the device, SM sizes wrong, mapping changed outside Pre-Op | Read `0x1C12`/`0x1C13` and the PDO mapping objects, compare with the ESI |
| Op drops to Safe-Op with `0x001B` | SM watchdog expired: master jitter, missed cycles, watchdog time too short | Measure cycle jitter, raise the watchdog count, check host tuning |
| DC errors (`0x001A`, `0x002C`, `0x0030`–`0x0035`) | SYNC0 start time in the past, cycle time not a multiple of the device granularity, reference clock instability | Check start-time alignment, device-supported cycle times in `0x1C32`/`0x1C33`, reference slave choice |
| WKC mismatch with all slaves present | Wrong expected WKC after a configuration change, slave in wrong state, datagram split mismatch | Recompute expected WKC per datagram, poll AL status |
| Rising RX error counters | EMC problem, bad connector, cable too long or damaged, marginal PHY | Locate the segment by comparing counters between neighbors, replace cabling, improve shielding |
| Sporadic missed cycles | Host scheduling, interrupt coalescing, shared NIC, power management | Dedicated NIC, RT kernel, CPU isolation, `cyclictest` under load |
| Wrong values in PDOs | Byte order, bit offset, padding entries missing in the mapping | Compare against ESI entry list, check little-endian layout, include gap entries |

Useful tools: Wireshark with the EtherCAT dissector (capture with a TAP or mirror port; a capture on the master NIC sees both outgoing and returned frames), vendor engineering tools for topology and diagnostics, and the IgH `ethercat` command for object and register inspection.

---

### Safety and Security Considerations

- **Functional safety**: safety data travels as a black channel inside normal process data using Safety over EtherCAT (FSoE), with sequence numbers, CRCs, and watchdogs implemented in the endpoints. Safety-relevant slave firmware and the safety master must be certified for the target integrity level. The standard ESC and master stack are not safety components.
- **Physical security**: EtherCAT has no built-in authentication or encryption. Anyone with access to the segment can inject frames or read process data. Keep the EtherCAT segment physically separate and wired directly to the master's dedicated port.
- **Gateways and mailbox protocols**: EoE and AoE can bridge the control network to other networks. Disable them when unused, and apply firewalling and segmentation at gateways.
- **Firmware integrity**: sign and verify firmware images for FoE updates where the platform allows, and protect the bootloader from unauthorized writes.

---

**Key Points**

- The ESC hardware carries the cyclic traffic. The slave application only exchanges data with ESC memory through the PDI, driven by SM2 or SYNC0 events.
- Slave quality depends on correct hardware (PHY, clock, link signals), a consistent SII/ESI/object dictionary triple, and a deterministic ISR.
- Master quality depends on a clean startup sequence (count, address, identity check, Pre-Op parameters, process data mapping, DC, Safe-Op, Op), WKC supervision, and real-time host tuning.
- Distributed Clocks need ordered steps: measure delays, apply offsets, compensate drift, then program a future SYNC0 start time. Runtime compensation continues in every cycle.
- Keep acyclic traffic away from the cyclic task, and verify identities and configuration before entering Op.
- Simulated buses, ESI validation, and fault-injection tests catch most integration errors before hardware is available.

**Conclusion**

EtherCAT moves the real-time frame processing into the slave hardware, which leaves master and slave engineers with a well-defined division of work. Slave engineering centers on ESC selection and wiring, a consistent object dictionary, ESI and SII data, and a minimal, deterministic application layer. Master engineering centers on configuration discipline, a jitter-controlled cyclic task, careful Distributed Clocks handling, and a supervisor that responds correctly to faults. Treating configuration artifacts as versioned, testable code, and testing the full fault space on a simulated and a real bus, are what make EtherCAT systems reliable in production.

**Related Topics**

- EtherCAT Distributed Clocks: delay measurement, PLL design, and sync-mode tuning
- CANopen over EtherCAT and CiA 402 drive profile engineering
- Safety over EtherCAT (FSoE) implementation and the black channel
- ESI schema, modular device profiles, and ENI generation
- Real-time Linux (PREEMPT_RT) and kernel-bypass NIC drivers for EtherCAT masters
- EtherCAT cable redundancy and hot connect group design
- EtherCAT gateways: EoE, AoE, and OPC UA bridging to IT systems
- ros2_control hardware interfaces for EtherCAT-connected robot joints
- ETG conformance testing and certification workflow
- Hardware design of EtherCAT slaves: PHY selection, EMC, and SII EEPROM programming