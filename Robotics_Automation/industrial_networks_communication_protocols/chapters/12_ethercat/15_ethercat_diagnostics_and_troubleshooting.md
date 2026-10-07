## EtherCAT Diagnostics and Troubleshooting


### Overview

EtherCAT (Ethernet for Control Automation Technology) is a real-time industrial Ethernet protocol standardized in IEC 61158 (Type 12) and IEC 61784-2 (CPF 12). A single **MainDevice** (formerly "master") sends Ethernet frames that pass through every **SubDevice** (formerly "slave") in a logical ring. Each SubDevice processes the frame "on the fly" using an **EtherCAT SubDevice Controller (ESC)**, reading its output data and inserting its input data while the frame is in transit.

Because processing occurs in hardware, most failures are physical-layer, configuration, or synchronization problems rather than software faults. Diagnosis relies on four data sources:

1. **ESC registers** (error counters, link status, AL status, DL status)
2. **Working Counter (WKC)** values returned in each datagram
3. **CoE emergency messages and diagnosis history** (CiA 402 / ETG.1020 mechanisms)
4. **External capture** (Wireshark, TAP devices, oscilloscopes)

**Key Points**

- EtherCAT frames use EtherType `0x88A4`.
- Each datagram carries a **Working Counter** that every addressed SubDevice increments when it successfully reads and/or writes data.
- The ESC maintains per-port hardware error counters that reveal physical-layer faults without any software involvement.
- The EtherCAT State Machine (ESM) has states **Init**, **Pre-Operational**, **Safe-Operational**, and **Operational**, plus an optional **Bootstrap** state; the **Error** flag in the AL Status register reports failed transitions.

### Architecture Relevant to Diagnostics

#### Frame and Datagram Structure

An EtherCAT Ethernet frame contains an EtherCAT header (length, type) followed by one or more datagrams:

| Field | Size | Purpose |
| --- | --- | --- |
| Cmd | 1 byte | Command type (APRD, FPRD, BRD, LRW, etc.) |
| Idx | 1 byte | Index used by MainDevice to match responses |
| Address | 4 bytes | Position, configured-station, or logical address |
| Len/flags | 2 bytes | Data length, "circulating" flag (C), "more" flag (M) |
| IRQ | 2 bytes | Event request register copy |
| Data | 0–1486 bytes | Process data or register data |
| WKC | 2 bytes | Working Counter |

#### Addressing Modes

- **Auto-increment (position) addressing** (APxx): address is decremented by each SubDevice; the one seeing `0` responds. Used during startup, before station addresses are assigned.
- **Fixed (configured station) addressing** (FPxx): uses the 16-bit configured station address set by the MainDevice. Preferred for diagnostics because it is unaffected by topology changes.
- **Broadcast** (BRD, BWR, BRW): all SubDevices respond; the WKC counts responders, which makes it useful for counting SubDevices.
- **Logical addressing** (LRD, LWR, LRW): via FMMUs mapping to a 4 GB logical address space; used for cyclic process data.

#### Working Counter Semantics

The expected WKC for a datagram depends on the command type:

| Command | Increment per SubDevice |
| --- | --- |
| Read (e.g., LRD, BRD, FPRD) | +1 if data read |
| Write (e.g., LWR, BWR, FPWR) | +1 if data written |
| ReadWrite (LRW) | +1 if read only, +2 if written only, +3 if both |

For a logical LRW datagram covering SubDevices with both inputs and outputs, the expected WKC is the sum of contributions:

$$WKC_{expected} = \sum_{i=1}^{N} c_i, \quad c_i \in \{0, 1, 2, 3\}$$

where $c_i$ is the contribution of SubDevice $i$ based on its mapped FMMUs.

**Example (WKC calculation):** A network has 3 SubDevices in one LRW datagram: a digital input module (inputs only, $c=1$), a digital output module (outputs only, $c=2$), and a servo drive (inputs and outputs, $c=3$). Expected WKC = $1 + 2 + 3 = 6$. A received WKC of 5 indicates one SubDevice did not fully process the datagram.

### Topology and Physical Layer

#### Frame Path Diagram

Frames travel out along the line and return through the ESC loopback at the end (or at any port with no link). This means a break in the cable causes the topology to split into two segments, each returning frames from its own last device.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" font-family="Arial, sans-serif" font-size="12">
<title>EtherCAT Line Topology Frame Path (svg_diagram)</title>
<rect x="10" y="90" width="110" height="60" fill="#dbeafe" stroke="#1e3a8a" />
<text x="65" y="115" text-anchor="middle">MainDevice</text>
<text x="65" y="132" text-anchor="middle">(TX / RX)</text>
<rect x="200" y="90" width="110" height="60" fill="#dcfce7" stroke="#166534" />
<text x="255" y="125" text-anchor="middle">SubDevice 1</text>
<rect x="380" y="90" width="110" height="60" fill="#dcfce7" stroke="#166534" />
<text x="435" y="125" text-anchor="middle">SubDevice 2</text>
<rect x="560" y="90" width="110" height="60" fill="#dcfce7" stroke="#166534" />
<text x="435" y="125" text-anchor="middle">SubDevice 2</text>
<text x="615" y="125" text-anchor="middle">SubDevice 3</text>
<line x1="120" y1="105" x2="200" y2="105" stroke="#1e3a8a" stroke-width="2" />
<line x1="310" y1="105" x2="380" y2="105" stroke="#1e3a8a" stroke-width="2" />
<line x1="490" y1="105" x2="560" y2="105" stroke="#1e3a8a" stroke-width="2" />
<line x1="560" y1="135" x2="490" y2="135" stroke="#b45309" stroke-width="2" stroke-dasharray="5,3" />
<line x1="380" y1="135" x2="310" y2="135" stroke="#b45309" stroke-width="2" stroke-dasharray="5,3" />
<line x1="200" y1="135" x2="120" y2="135" stroke="#b45309" stroke-width="2" stroke-dasharray="5,3" />
<text x="160" y="80" text-anchor="middle" fill="#1e3a8a">outbound</text>
<text x="160" y="170" text-anchor="middle" fill="#b45309">return</text>
<text x="615" y="180" text-anchor="middle">loopback at last port</text>
</svg>

#### Common Physical-Layer Causes

- Damaged or low-quality cabling (Cat 5e minimum; shielded preferred in noisy environments)
- Loose or corroded RJ45/M12 connectors
- Cable lengths exceeding 100 m between nodes (100BASE-TX limit)
- EMC interference from VFDs, welders, or unshielded power runs
- Incorrect shield grounding (ground loops or floating shields)
- Wrong port use: EtherCAT **IN** must connect toward the MainDevice, **OUT** toward the next SubDevice

### ESC Diagnostic Registers

The ESC exposes a register map (ETG.1000, ESC hardware data sheets). The following are the most important for troubleshooting.

| Address | Name | Diagnostic Use |
| --- | --- | --- |
| `0x0110:0x0111` | DL Status | Per-port link (bit 4–7), communication established (bit 8–15 pairs), loop status |
| `0x0130:0x0131` | AL Status | Current ESM state (bits 0–3) and Error Indication (bit 4) |
| `0x0134:0x0135` | AL Status Code | Reason for a failed transition or error |
| `0x0300:0x0307` | Invalid Frame Counter / RX Error Counter (ports 0–3) | CRC/physical errors per port |
| `0x0308:0x030B` | Forwarded RX Error Counter (ports 0–3) | Errors detected by previous device and forwarded |
| `0x030C` | ECAT Processing Unit Error Counter | Frame-processing errors |
| `0x030D` | PDI Error Counter | Errors on the process data interface |
| `0x0310:0x0313` | Lost Link Counter (ports 0–3) | Number of link losses |
| `0x0500:0x0501` | SII EEPROM interface | Read/verify SubDevice identity |
| `0x0910:0x0917` | System Time | DC timestamp for sync diagnosis |
| `0x092C:0x092F` | System Time Difference | DC synchronization quality |

**Note:** Exact register bit layouts can vary between ESC types (e.g., ET1100, ET1200, LAN9252, ESC20). Always consult the specific ESC data sheet. [Unverified for a specific vendor's implementation without the data sheet.]

#### Interpreting Error Counters

- **RX Error Counter high on port n**: physical-layer fault on the link *entering* port n (bad cable, connector, EMI).
- **Invalid Frame Counter increasing with RX Error Counter**: corrupted frames at that port.
- **Forwarded RX Error Counter** but not the RX Error Counter on a device: the fault occurred upstream, not on this link.
- **Lost Link Counter increasing**: intermittent connection, power dropouts, or loose plug.

**Localization rule:** find the first SubDevice (closest to the MainDevice) whose RX Error Counter is nonzero and increasing. The faulty link is the one directly upstream of that port.

### AL Status Codes

When an ESM transition fails, the SubDevice sets the Error bit in AL Status and writes a code to `0x0134`. Commonly encountered codes (ETG.1000.6):

| Code | Meaning |
| --- | --- |
| `0x0000` | No error |
| `0x0001` | Unspecified error |
| `0x0002` | No memory |
| `0x0011` | Invalid requested state change |
| `0x0012` | Unknown requested state |
| `0x0013` | Bootstrap not supported |
| `0x0014` | No valid firmware |
| `0x0015` | Invalid mailbox configuration (Bootstrap) |
| `0x0016` | Invalid mailbox configuration (Pre-Op) |
| `0x0017` | Invalid sync manager configuration |
| `0x0018` | No valid inputs available |
| `0x0019` | No valid outputs |
| `0x001A` | Synchronization error |
| `0x001B` | Sync manager watchdog |
| `0x001C` | Invalid sync manager types |
| `0x001D` | Invalid output configuration |
| `0x001E` | Invalid input configuration |
| `0x001F` | Invalid watchdog configuration |
| `0x0020` | SubDevice needs cold start |
| `0x0021` | SubDevice needs INIT |
| `0x0022` | SubDevice needs PREOP |
| `0x0023` | SubDevice needs SAFEOP |
| `0x0024` | Invalid input mapping |
| `0x0025` | Invalid output mapping |
| `0x0026` | Inconsistent settings |
| `0x0027` | Freerun not supported |
| `0x0028` | Synchronous mode not supported |
| `0x0029` | Freerun needs 3-buffer mode |
| `0x002A` | Background watchdog |
| `0x002B` | No valid inputs and outputs |
| `0x002C` | Fatal sync error |
| `0x002D` | No sync error |
| `0x0030` | Invalid DC SYNC configuration |
| `0x0031` | Invalid DC latch configuration |
| `0x0032` | PLL error |
| `0x0033` | DC sync IO error |
| `0x0034` | DC sync timeout error |
| `0x0035` | DC invalid sync cycle time |
| `0x0036` | DC invalid Sync0 cycle time |
| `0x0037` | DC invalid Sync1 cycle time |
| `0x0042` | MBX_EOE |
| `0x0043` | MBX_COE |
| `0x0044` | MBX_FOE |
| `0x0045` | MBX_SOE |
| `0x004F` | MBX_VOE |
| `0x0050` | EEPROM no access |
| `0x0051` | EEPROM error |
| `0x0060` | SubDevice restarted locally |
| `0x0061` | Device identification value updated |
| `0x00F0` | Application controller available |

Vendor-specific codes fall in the `0x8000`–`0xFFFF` range and must be looked up in the device manual.

### ESM Transition Troubleshooting

The MainDevice drives each SubDevice through Init → Pre-Op → Safe-Op → Op. Failures at each step have characteristic causes.

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> PreOp: Mailbox SM configured (0x0016 if invalid)
    PreOp --> SafeOp: PDO mapping + SM2/SM3 + FMMU + DC (0x0017, 0x001D, 0x001E, 0x0024, 0x0025, 0x0030)
    SafeOp --> Op: Valid outputs, SM watchdog, sync running (0x001B, 0x001A, 0x002C)
    Op --> SafeOp: Watchdog / WKC / sync failure
    SafeOp --> PreOp
    PreOp --> Init
    Init --> Bootstrap: Firmware update
    Bootstrap --> Init
```

| Transition | What the MainDevice does | Typical failure causes |
| --- | --- | --- |
| Init → Pre-Op | Configures mailbox Sync Managers (SM0/SM1), verifies identity via SII | Wrong mailbox size/address vs. ESI file; EEPROM corrupted; vendor/product ID mismatch |
| Pre-Op → Safe-Op | Sends startup SDOs, configures SM2/SM3, FMMUs, PDO mapping, DC | Invalid PDO mapping, ESI revision mismatch, DC configuration errors, missing startup parameters |
| Safe-Op → Op | Starts outputs; SubDevice verifies valid outputs | Output SM not receiving data, watchdog timeout, DC sync not stable |
| Op → Safe-Op (unexpected) | SubDevice self-demotes | SM watchdog expiry, WKC error, sync loss, local fault |

### Working Counter Error Diagnosis

A WKC mismatch signals that at least one addressed SubDevice did not process (fully) the datagram. The strategy is:

1. **Identify which datagram** has the mismatch (most MainDevice stacks report per-datagram or per-group WKC).
2. **Compare expected vs. actual** using the formula for the command type.
3. **Read the AL Status** of all SubDevices in that datagram (`0x0130`) to find those not in OP.
4. **Read DL Status** (`0x0110`) to check link and loop states.
5. **Check error counters** (`0x0300`+) to locate physical faults.

| Symptom | Probable Cause |
| --- | --- |
| WKC lower than expected, constant | A SubDevice is not in OP, or its FMMU/SM is misconfigured |
| WKC drops intermittently | Physical-layer glitch, cable/connector fault, EMI |
| WKC = 0 | Frame not returning: broken link, MainDevice port wrong, no SubDevices in the segment |
| WKC higher than expected | Configuration mismatch (SubDevice added or ENI outdated), or frame processed twice (loop) |
| WKC correct but data wrong | Mapping/offset error, byte-order or PDO assignment issue |

### Distributed Clocks (DC) Diagnostics

DC synchronizes SubDevice local clocks to a reference clock (usually the first DC-capable SubDevice). Failures cause AL Status codes `0x001A`, `0x002C`, and `0x0030`–`0x0037`, or degraded motion control performance.

**Key checks**

- **System Time Difference (`0x092C`)**: shows the absolute difference between the local time and the reference. It should converge to a small value (typically well below 100 ns after settling, though achievable values depend on the hardware and topology). [Inference: typical values depend on ESC type and cable/topology.]
- **Propagation delay measurement**: the MainDevice measures each device's delay via the receive-time registers `0x0900`–`0x090F`. Inconsistent values may indicate a cable or port fault.
- **Cycle time and jitter of the MainDevice**: DC compensates SubDevice clocks, but a MainDevice that sends frames with high jitter can cause the SubDevice's SYNC0 window to be missed.

**Example (DC drift check pseudocode):**

```python
# Pseudocode: poll System Time Difference on each DC SubDevice
for sd in dc_subdevices:
    diff = read_register(sd.station_addr, 0x092C, size=4)
    # Register holds sign-magnitude value in ns (bit 31 = sign)
    magnitude = diff & 0x7FFFFFFF
    if magnitude > THRESHOLD_NS:
        log.warning(f"{sd.name}: DC offset {magnitude} ns exceeds limit")
```

**Common DC problems**

- Reference clock SubDevice is not the topologically first DC device, creating unnecessarily long propagation compensation.
- Non-DC-capable SubDevice placed between DC devices; this is generally allowed but can complicate delay calculation.
- Missing or wrong `SYNC0` cycle time, causing `0x0036`.
- MainDevice not tracking the drift with periodic ARMW/FRMW datagrams.

### Mailbox Protocol Diagnostics

Mailbox protocols (CoE, FoE, EoE, SoE, VoE) use SM0 (write) and SM1 (read).

**CoE (CANopen over EtherCAT)**

- **SDO abort codes** returned in failed SDO transfers (from CiA 301) identify the failure, for example:
  - `0x06010002` Attempt to write a read-only object
  - `0x06020000` Object does not exist in the object dictionary
  - `0x06040041` Object cannot be mapped to the PDO
  - `0x06090011` Sub-index does not exist
  - `0x06090030` Value range of parameter exceeded
  - `0x08000021` Data cannot be transferred because of local control
  - `0x08000022` Data cannot be transferred due to the present device state
- **Emergency messages**: SubDevices can send emergency frames containing an error code (2 bytes), error register (1 byte), and 5 bytes of manufacturer data. Standard error code classes include `0x1xxx` generic, `0x2xxx` current, `0x3xxx` voltage, `0x4xxx` temperature, `0x8xxx` monitoring/communication.
- **Diagnosis History object `0x10F3`** (ETG.1020): a standardized buffer of diagnostic messages with flags, timestamps, and text IDs. It is preferred over emergencies when a device supports it.

**Mailbox troubleshooting**

| Symptom | Likely Cause |
| --- | --- |
| SDO timeout | Mailbox SM misconfigured, SubDevice busy, mailbox full (unread response) |
| Mailbox stuck | Repeat handling not used, or a previous response was never read |
| Mailbox works in Pre-Op but not Op | Application firmware disables mailbox during cyclic operation (uncommon) |

### Redundancy and Cable Redundancy Diagnostics

EtherCAT supports **cable redundancy** by closing the ring back to a second MainDevice port. The MainDevice sends frames out of both ports so that a single break still leaves every device reachable.

- The MainDevice must monitor which port(s) receive frames. A drop in redundancy status is a **warning**, not a failure, but it means one more fault will cause outage.
- Diagnose the break location by comparing DL Status of the SubDevices adjacent to the failure; the two devices bordering the break will show no link on the facing ports.
- **Hot Connect** groups let entire segments be disconnected/reconnected during operation; the MainDevice must expect these and ignore their absence.

### Tools for Diagnostics

#### Wireshark

- Filter: `ecat` (or `eth.type == 0x88a4`).
- Requires a **network TAP** or a mirror port that does not disturb the EtherCAT frame path. Standard switches do not forward EtherCAT correctly in a live network, so capture on the MainDevice port with a passive TAP.
- Useful checks: WKC per datagram, frame timing, cycle jitter (`frame.time_delta`), missing frames, retransmissions.

```text
# Example Wireshark display filters
ecat.cmd == 0x0A                # LRW
ecat.wkc != 6                   # datagrams where WKC differs from expected 6
ecat && frame.time_delta > 0.00105   # gaps > 1.05 ms in a 1 ms cycle
```

#### Vendor and Open Tools

| Tool | Purpose |
| --- | --- |
| Beckhoff TwinCAT System Manager | Scan devices, show WKC, DC status, ESC registers, CoE online |
| Acontis EC-Engineer / EC-Master diagnostics | MainDevice diagnostics, ENI generation |
| Hilscher netANALYZER | Hardware capture with timestamps |
| SOEM (Simple Open EtherCAT Master) | Open-source MainDevice for register reads and scripting |
| IgH EtherCAT Master (Linux) | `ethercat` CLI: `slaves`, `pdos`, `sdos`, `reg_read`, `states` |
| EtherCAT Technology Group (ETG) tools | Conformance test tool (CTT) for SubDevice validation |

**Example (IgH EtherCAT master CLI):**

```bash
# List SubDevices and their states
ethercat slaves -v

# Read ESC RX error counters (0x0300, 8 bytes) from SubDevice 2
ethercat reg_read -p 2 0x0300 8

# Read AL Status and AL Status Code
ethercat reg_read -p 2 0x0130 2
ethercat reg_read -p 2 0x0134 2

# Read an SDO
ethercat upload -p 2 0x6041 0x00
```

**Example (SOEM C snippet to read error counters):**

```c
uint8 rx_err[8];
int wkc = ec_FPRD(ec_slave[i].configadr, 0x0300, sizeof(rx_err), rx_err, EC_TIMEOUTRET);
if (wkc == 1) {
    for (int port = 0; port < 4; port++) {
        uint8 invalid_frame = rx_err[port * 2];
        uint8 rx_error      = rx_err[port * 2 + 1];
        if (invalid_frame || rx_error) {
            printf("SubDevice %d port %d: invalid=%u rxerr=%u\n",
                   i, port, invalid_frame, rx_error);
        }
    }
}
```

#### Physical Tools

- Cable testers (continuity, pair mapping, length)
- Ethernet cable certifiers for Cat 5e/6 validation
- Oscilloscope for signal integrity and EMI investigation
- Clamp meters/multimeters for shield and ground verification

### Systematic Troubleshooting Workflow

```mermaid
flowchart TD
    A[Fault reported] --> B{All SubDevices found by scan?}
    B -- No --> C[Check power, cabling, IN/OUT ports, DL Status link bits]
    B -- Yes --> D{All in OP?}
    D -- No --> E[Read AL Status Code 0x0134 on failing SubDevice]
    E --> F[Fix config: ESI/ENI, PDO mapping, DC, startup SDOs]
    D -- Yes --> G{WKC correct and stable?}
    G -- No --> H[Read error counters 0x0300+ on all SubDevices]
    H --> I[Locate first SubDevice with rising RX errors]
    I --> J[Replace cable/connector, check EMC and shielding]
    G -- Yes --> K{Sync or performance issue?}
    K -- Yes --> L[Check DC 0x092C, cycle jitter, MainDevice real-time]
    K -- No --> M[Application-level or intermittent fault: long-term logging + Wireshark]
```

**Step-by-step**

1. **Define the symptom**: total loss, single SubDevice fault, intermittent drops, or degraded performance.
2. **Check the MainDevice status**: link on its port(s), cycle timing, WKC monitoring, logs.
3. **Scan the network**: compare the discovered SubDevices against the configuration (vendor ID, product code, revision, serial where used).
4. **Read DL Status and AL Status** from each SubDevice.
5. **Read the error counters**, reset them (writing any value to `0x0300` clears them), run for a defined period, then read again to see which increase.
6. **Inspect the physical layer** at the location the counters identify.
7. **Check configuration** if states or mappings fail: regenerate ENI from the current ESI files, confirm firmware/ESI revision compatibility.
8. **Verify timing** if sync-related: DC settings, MainDevice cycle jitter, OS real-time configuration.
9. **Capture traffic** with a TAP if the fault is still unexplained.
10. **Document and monitor**: keep a baseline of counter values after fixes.

### Common Fault Scenarios

| Scenario | Indicators | Resolution |
| --- | --- | --- |
| Cable break in line topology | Devices past the break missing, WKC drops by their contribution, lost link on the adjacent ports | Replace cable; add cable redundancy for critical systems |
| Intermittent connector | Lost Link Counter and RX errors rising sporadically, vibration-correlated | Replace connector, use locking industrial connectors (M12, latched RJ45) |
| IN/OUT ports swapped | SubDevice not found or topology unexpected | Reconnect to correct ports |
| ESI/firmware mismatch | Fails Init → Pre-Op or Pre-Op → Safe-Op with `0x0016`/`0x0017`/`0x0024` | Use ESI matching the device revision; update ENI |
| Watchdog timeout | Fall from OP to SAFEOP with `0x001B` | Increase watchdog time if too tight, fix MainDevice jitter or lost frames |
| EMI-induced errors | RX errors correlated with drive switching or welding | Improve shielding/grounding, separate cables, use shielded Cat 5e+ |
| DC instability | `0x001A`/`0x002C`, large System Time Difference | Verify DC reference clock, cycle time, MainDevice jitter |
| Non-real-time OS jitter | Sporadic single-frame losses | Use RT-patched kernel, isolate CPUs, use a dedicated NIC with a supported driver |
| Too many SubDevices for cycle | Cycle overruns | Lengthen cycle time or split into multiple frames/segments |

### Cycle Time and Bandwidth Estimation

The minimum cycle time depends on frame length and per-device latency. A simplified estimate:

$$T_{cycle} \gtrsim T_{frame} + N \cdot T_{fwd} + T_{cable} + T_{MainDevice}$$

where:

- $T_{frame} = \dfrac{8 \cdot L_{bytes}}{10^8}$ seconds at 100 Mbit/s
- $N$ is the number of SubDevices
- $T_{fwd}$ is the ESC forwarding delay per device (on the order of several hundred nanoseconds; device-specific)
- $T_{cable}$ is propagation delay (approximately 5 ns per meter)
- $T_{MainDevice}$ is software/driver processing time

**Example:** A 1000-byte frame at 100 Mbit/s takes $T_{frame} = \dfrac{8000}{10^8} = 80\,\mu s$. With 50 SubDevices at 600 ns each, forwarding adds 30 µs. Together with cable delay and MainDevice processing, a 250 µs cycle is feasible, whereas a 100 µs cycle would likely overrun. [Inference: actual limits depend on hardware and OS.]

Cycle overruns show up as missed deadlines, WKC gaps, or watchdog trips, so compare measured cycle time against this budget when diagnosing performance faults.

### Preventive Diagnostics and Monitoring

- **Continuous counter polling**: read `0x0300`–`0x0313` periodically and alarm on nonzero deltas rather than absolute values.
- **Link-loss and topology change events**: subscribe to DL Status changes.
- **Diagnosis History (`0x10F3`)** aggregation into HMI/SCADA alarms.
- **Baseline captures** of a healthy network (WKC, cycle jitter, DC offsets) for future comparison.
- **Installation practice**: follow ETG.1600 (Installation Guideline) and ETG.1600-related guidance; use industrial cables, correct shield termination, and separation from power cables.
- **Redundancy** for critical lines, and **Hot Connect** for modular machines.
- **Firmware and ESI version control**: record device revisions in the project.

### Best Practices Summary

**Key Points**

- Diagnose from the bottom up: physical layer (link, error counters) → ESM states and AL codes → WKC/mapping → DC/timing → application.
- Reset counters, observe over time, and localize the fault to the first affected link.
- Always compare expected and actual WKC using the command-specific increment rules.
- Prefer FPxx (configured-station) addressing for diagnostics reads.
- Use a passive TAP for reliable capture, not a switch in the live path.
- Behavior of registers, AL codes, and tool commands may vary between ESC vendors, stack implementations, and versions; verify against device documentation.

**Conclusion**

EtherCAT's hardware-based processing gives it rich built-in diagnostics: per-port error counters, link status, AL status codes, and the Working Counter together let engineers pinpoint failures to a specific cable segment or SubDevice. Systematic use of these mechanisms, combined with correct configuration, sound installation practice, and proactive monitoring, resolves the large majority of EtherCAT problems quickly.

**Related Topics**

- EtherCAT State Machine (ESM) and AL Status Codes in depth
- Distributed Clocks synchronization mechanisms
- CoE, FoE, EoE, and SoE mailbox protocols
- ESI and ENI file structure and generation
- EtherCAT cable redundancy and Hot Connect
- ETG.1600 installation guidelines and EMC practice
- EtherCAT MainDevice real-time tuning (Linux PREEMPT_RT, DPDK, dedicated NICs)
- Wireshark EtherCAT dissector and TAP-based capture
- EtherCAT Conformance Test Tool (CTT)
- EtherCAT G/G10 and higher-speed variants
- Safety over EtherCAT (FSoE) diagnostics