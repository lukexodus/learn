## PROFIBUS and PROFINET


### 1. Overview

**PROFIBUS** (Process Field Bus) and **PROFINET** (Process Field Network) are the two main communication technologies maintained by **PI (PROFIBUS & PROFINET International)**. Both connect controllers (PLCs, robot controllers, motion controllers) to field devices (remote I/O, drives, sensors, valve terminals, identification systems, safety devices).

- **PROFIBUS** is a serial fieldbus on RS-485 (DP) or intrinsically safe Manchester-coded media (PA). It uses a hybrid medium-access scheme: token passing among masters plus master/slave polling.
- **PROFINET** is an industrial Ethernet standard. It runs on IEEE 802.3 full-duplex switched Ethernet and combines standard IT traffic (TCP/UDP/IP) with real-time traffic (Layer 2 frames identified by EtherType `0x8892`).

In robotics and automation system design, PROFIBUS dominates the **installed base**, while PROFINET is the usual choice for **new designs**. PROFINET offers higher bandwidth, flexible topologies, rich diagnostics, integrated safety (PROFIsafe), and deterministic motion control.

**Key Points**

- Both technologies are standardized in **IEC 61158** (PROFIBUS is *Type 3*, PROFINET IO is *Type 10*) and profiled in **IEC 61784-1/-2** (Communication Profile Family 3).
- Both use **device description files** (GSD for PROFIBUS, GSDML for PROFINET) so engineering tools can configure devices from any vendor.
- Both share **application profiles**: PROFIdrive (drives), PROFIsafe (functional safety), and Identification & Maintenance (I&M) data. Application logic can therefore be reused across the two transports.
- PROFINET is not "PROFIBUS over Ethernet". The protocol stack, device model, and timing model are fundamentally different.

### 2. Comparison at a Glance

| Attribute | PROFIBUS DP | PROFIBUS PA | PROFINET IO |
| --- | --- | --- | --- |
| Standard | IEC 61158 Type 3 | IEC 61158 Type 3 + IEC 61158-2 PHY | IEC 61158 Type 10 |
| Medium | RS-485 (copper), fiber optic | MBP (2-wire, bus powered) | Ethernet 100BASE-TX/FX, 1000BASE-T, (10BASE-T1L APL for process) |
| Data rate | 9.6 kbit/s to 12 Mbit/s | 31.25 kbit/s | 100 Mbit/s typical, 1 Gbit/s possible |
| Addressing | Station address 0 to 125 | Station address 0 to 125 | MAC + IP + Name of Station |
| Medium access | Token passing + polling | Same (via coupler/link) | Full-duplex switched, no collisions |
| Topology | Line (bus) with repeaters | Line/tree with couplers | Line, star, tree, ring |
| Typical cycle time | ~1 to 10 ms | ~100 ms or more | 250 µs to 100s of ms (RT/IRT) |
| Acyclic services | DP-V1 read/write/alarm | DP-V1 | Record data over DCE/RPC (UDP) |
| Device description | GSD (text) | GSD | GSDML (XML) |
| Safety | PROFIsafe | PROFIsafe | PROFIsafe |
| Redundancy | Media/line redundancy options | Segment-coupler redundancy | MRP, MRPD, S2/R1/R2 system redundancy |
| Time synchronization | DP-V2 isochronous mode | None | PTCP (IRT), gPTP (TSN) |

### 3. PROFIBUS Fundamentals

#### 3.1 Variants

- **PROFIBUS DP (Decentralized Peripherals):** the workhorse for factory automation. It provides fast cyclic exchange of I/O data between a master and many slaves.
- **PROFIBUS PA (Process Automation):** DP protocol on the IEC 61158-2 physical layer (31.25 kbit/s). It provides power and data over the same two wires and supports intrinsic safety (FISCO model).
- **PROFIBUS FMS (Fieldbus Message Specification):** a legacy peer-to-peer variant, largely obsolete.

#### 3.2 Physical Layer and Topology (RS-485)

DP over RS-485 uses NRZ coding with UART characters of **11 bits** (1 start, 8 data, 1 even-parity, 1 stop). Cable type A is shielded twisted pair with a 135 to 165 Ω characteristic impedance, usually violet-sheathed. Line B is the red wire and line A is the green wire. The standard DB9 connector uses pin 3 for B (RxD/TxD-P), pin 8 for A (RxD/TxD-N), pin 5 for DGND, and pin 6 for VP (+5 V for termination).

| Data rate | Max segment length (cable type A) |
| --- | --- |
| 9.6, 19.2, 45.45, 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3, 6, 12 Mbit/s | 100 m |

**Installation rules**

- **32 stations per segment** (repeaters count as stations); **126 addresses** overall (0 to 125). Address 126 is the default for unconfigured slaves, and 127 is broadcast.
- **Active termination** at both ends of every segment: 390 Ω pull-up to VP, 220 Ω between A and B, 390 Ω pull-down to DGND. Termination must be powered.
- **Spur lines (stubs)** are not permitted at 1.5 Mbit/s and above because of signal reflections.
- The number of repeaters in series is limited; consult the PI installation guideline and repeater vendor data. Behavior and limits vary with data rate.
- **Shielding** must be applied over a large area at both ends, with equipotential bonding along the cable run.

#### 3.3 Protocol Layers and Medium Access

PROFIBUS implements ISO/OSI layers 1 (PHY), 2 (FDL, Fieldbus Data Link), and a user layer (DP). Layers 3 to 6 are empty.

**Hybrid access method**

- **Active stations (masters)** pass a **token** among themselves in a logical ring (ordered by ascending address). The *Live List* and *Gap List* are maintained by the FDL.
- The master holding the token **polls its slaves** (passive stations) with request/response telegrams.
- The time budget for one full token rotation is the **target rotation time** $T_{TR}$. Time left over after the cyclic traffic is used for acyclic traffic and gap maintenance.

**Key bus parameters** (set in the master configuration):

| Parameter | Meaning |
| --- | --- |
| $T_{SL}$ (slot time) | Maximum wait for a response before retry |
| $T_{SDR}$ (min/max) | Responder station delay time |
| $T_{QUI}$, $T_{SET}$ | Modulator quiet time, setup time |
| $T_{TR}$ | Target token rotation time |
| G (GAP update factor) | How often the gap list is refreshed |
| HSA | Highest station address |
| Retry limit | Number of repetitions on missing response |

**Telegram formats**

| Format | Start delimiter | Description |
| --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data: `DA SA FC FCS ED` |
| SD2 | `0x68` | Variable length: `SD2 LE LEr SD2 DA SA FC [DATA] FCS ED` |
| SD3 | `0xA2` | Fixed length with 8 data bytes |
| SD4 | `0xDC` | Token: `DA SA` |
| SC | `0xE5` | Short acknowledgment |

The end delimiter ED is `0x16`. LE (length) equals 3 plus the number of data bytes (DA, SA, FC, and data). The frame check sequence is the **arithmetic sum modulo 256** of DA, SA, FC, and all data bytes. The Function Code (FC) of a request encodes the frame type, the FCB/FCV bits (duplicate-frame protection), and the service, for example SRD high priority `0x0D`.

#### 3.4 DP Versions and Services

| Version | Capabilities |
| --- | --- |
| **DP-V0** | Cyclic data exchange, diagnostics, parameterization, configuration check, SYNC/FREEZE global control |
| **DP-V1** | Acyclic read/write (slot/index addressing), alarms (process, diagnostic, pull/plug, status, update), integration with FDT/DTM and EDD tools |
| **DP-V2** | Isochronous mode, slave-to-slave communication (DXB), time stamps, clock-synchronous operation (used in PROFIdrive AC4) |

**Master classes**

- **Class 1 master (DPM1):** the cyclic controller, such as a PLC or robot controller.
- **Class 2 master (DPM2):** engineering, diagnostic, or HMI tool performing acyclic access and commissioning.

**Global control commands** (sent as multicast to groups of slaves): `SYNC` (freeze output states and apply them simultaneously on the next command), `FREEZE` (latch inputs simultaneously), `UNSYNC`, `UNFREEZE`, `CLEAR_DATA`. These support coordinated sampling and actuation across slaves.

#### 3.5 Slave Startup and Parameterization

A DP slave goes through a fixed state machine before data exchange begins. The master sends the following in order: `Get_Diag`, `Set_Prm`, `Chk_Cfg`, `Get_Diag`, then starts cyclic `Data_Exchange`.

```mermaid
stateDiagram-v2
    [*] --> POWER_ON_RESET
    POWER_ON_RESET --> WAIT_PRM : Initialization done
    WAIT_PRM --> WAIT_CFG : Set_Prm accepted
    WAIT_PRM --> WAIT_PRM : Set_Prm rejected, Prm_Fault flagged
    WAIT_CFG --> DATA_EXCHANGE : Chk_Cfg accepted
    WAIT_CFG --> WAIT_PRM : Chk_Cfg rejected, Cfg_Fault flagged
    DATA_EXCHANGE --> WAIT_PRM : Watchdog timeout or master release
    DATA_EXCHANGE --> DATA_EXCHANGE : Cyclic Data_Exchange
```

- **`Set_Prm`** carries station status, watchdog factors, minimum $T_{SDR}$, the **Ident_Number** (the 16-bit device identity that must match the GSD), group assignment, and user parameters.
- **`Chk_Cfg`** carries *configuration bytes* that define the I/O layout (module sizes and directions). For example, `0x10` means 1 input byte and `0x20` means 1 output byte in the special identifier format.
- **Slave watchdog:** the slave switches outputs to a safe state if it receives no master telegram within

$$T_{WD} = 10\,\text{ms} \cdot WD\_Fact\_1 \cdot WD\_Fact\_2$$

- **Diagnostics:** `Slave_Diag` returns Station_Status_1/2/3, Master_Add, Ident_Number, and extended device-/ID-/channel-related diagnostics.

#### 3.6 GSD Files

A GSD (General Station Description) is a plain-text key/value file supplied by the device vendor and imported into the engineering tool. The following is a heavily abbreviated sample; real files contain many more keywords.



```
#Profibus_DP
GSD_Revision = 5
Vendor_Name = "Example Automation"
Model_Name = "RIO-8DI8DO"
Ident_Number = 0x1234
Protocol_Ident = 0
Station_Type = 0
Hardware_Release = "A1"
Software_Release = "V1.0"
9.6_supp = 1
1.5M_supp = 1
12M_supp = 1
MaxTsdr_12M = 15
Freeze_Mode_supp = 1
Sync_Mode_supp = 1
Auto_Baud_supp = 1
Min_Slave_Intervall = 6
Modular_Station = 1
Max_Module = 8
Max_Input_Len = 16
Max_Output_Len = 16
Max_Data_Len = 32
Module = "8 DI" 0x10
EndModule
Module = "8 DO" 0x20
EndModule
```

`Min_Slave_Intervall = 6` is expressed in units of 100 µs (so 0.6 ms). The `Module` lines map directly to the configuration bytes sent in `Chk_Cfg`.

#### 3.7 PROFIBUS PA

- **MBP (Manchester Bus Powered)** transmission at 31.25 kbit/s per IEC 61158-2, with the bus supplying device power.
- **Intrinsic safety:** the FISCO model simplifies Ex-area planning. Fewer devices are allowed per segment in hazardous areas, depending on current budget.
- **Topology:** trunk-and-spur, tree, or line. Segment lengths up to roughly 1900 m are possible in non-Ex installations.
- **Coupling to DP:** a *segment coupler* (transparent, fixed DP speed, typically 45.45 kbit/s) or a *link* (a gateway that decouples DP speed, so the DP side can run faster).
- **PA Profile:** devices are modeled as Physical Block, Transducer Blocks, and Function Blocks (AI, AO, DI, DO, PID). Measured values are exchanged as a **4-byte IEEE-754 float plus a 1-byte status** (quality) value.

#### 3.8 Cycle-Time Estimation

Each character takes 11 bit-times. A DP data-exchange request to one slave with $N_{out}$ output bytes uses an SD2 telegram of $9+N_{out}$ characters, and the response is $9+N_{in}$ characters. The per-slave time is

$$T_{slave} = \frac{11\,(18 + N_{out} + N_{in}) + B_{idle}}{R}$$

where $R$ is the baud rate and $B_{idle}$ is the sum of idle bit-times (sync time, $T_{SDR}$, and master turnaround).

**Example**

30 slaves, each with 4 output bytes and 4 input bytes, at 12 Mbit/s. Assume $B_{idle}\approx 60$ bit-times [Inference: actual idle times depend on the configured $T_{SDR}$ and the master implementation].

- Bits per slave: $11\times(18+4+4)+60 = 346$
- Time per slave: $346/12\times10^{6}\approx 28.8\,\mu s$
- Cycle for 30 slaves: $\approx 0.87\,ms$ plus token/acyclic overhead

At 1.5 Mbit/s the same load needs about 6.9 ms, which illustrates why high baud rates matter for motion-adjacent I/O.

#### 3.9 Example: Building an SD2 Data-Exchange Telegram

```python
def build_sd2(da: int, sa: int, fc: int, data: bytes) -> bytes:
    """Build a PROFIBUS FDL SD2 (variable-length) telegram without SAPs."""
    le = 3 + len(data)                       # DA + SA + FC + data
    fcs = (da + sa + fc + sum(data)) & 0xFF  # arithmetic sum modulo 256
    return bytes([0x68, le, le, 0x68, da, sa, fc]) + data + bytes([fcs, 0x16])

# Master 2 -> Slave 5, SRD high priority, FCV=1, FCB=1 => FC = 0x40|0x20|0x10|0x0D = 0x7D
frame = build_sd2(da=5, sa=2, fc=0x7D, data=bytes([0x01, 0x02]))
print(frame.hex(" "))
```

**Output**



```
68 05 05 68 05 02 7d 01 02 87 16
```

The FCS is $(5+2+125+1+2)\bmod 256 = 135 = \texttt{0x87}$.

### 4. PROFINET Fundamentals

#### 4.1 Variants

- **PROFINET IO:** the device-level model that is current practice. A controller exchanges cyclic I/O data with devices, similar in spirit to DP but with an Ethernet-native, slot/subslot device model.
- **PROFINET CBA (Component Based Automation):** a legacy component-and-wiring model for distributed machine modules, no longer actively developed.

Everything below refers to PROFINET IO.

#### 4.2 Protocol Architecture and Traffic Classes

PROFINET runs several traffic types simultaneously on the same Ethernet link, separated by priority and (in the IRT/TSN cases) by time:

| Channel | Transport | Used for | Determinism |
| --- | --- | --- | --- |
| **NRT** (non-real-time) | TCP/UDP/IP, SNMP, DCP (L2), LLDP (L2), HTTP, etc. | Engineering, diagnostics, web, IT | None (best effort) |
| **RT** (real-time) | Ethernet Layer 2, EtherType `0x8892`, VLAN priority 6 | Cyclic I/O, alarms | Soft real-time; ms range; jitter depends on load and switches |
| **IRT** (isochronous RT) | Layer 2, scheduled time slots with hardware support | Motion control | Hard real-time; down to 31.25 µs send clock, jitter < 1 µs [vendor-reported figures vary] |
| **TSN** (Time-Sensitive Networking) | Layer 2 with IEEE 802.1 TSN mechanisms | Converged deterministic traffic | Scheduled/shaped; defined by Conformance Class D |

RT frames are Layer 2 and therefore **not routable** across IP routers. Controller and devices must share a Layer 2 domain (VLAN). Acyclic and connection-management traffic (DCE/RPC) is UDP/IP-based and can be routed.

(PROFINET and PROFIBUS robot cell architecture, raw SVG follows.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>PROFINET and PROFIBUS Robot Cell Architecture (svg_diagram)</title>
<rect width="760" height="430" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">PROFINET and PROFIBUS Robot Cell Architecture (svg_diagram)</text>
<rect x="40" y="50" width="170" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="125" y="72" text-anchor="middle" fill="#111111" font-weight="bold">Engineering Tool</text>
<text x="125" y="88" text-anchor="middle" fill="#111111">IO-Supervisor</text>
<rect x="295" y="50" width="170" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="380" y="72" text-anchor="middle" fill="#111111" font-weight="bold">PLC / Cell Controller</text>
<text x="380" y="88" text-anchor="middle" fill="#111111">IO-Controller, F-Host</text>
<rect x="295" y="150" width="170" height="40" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="380" y="168" text-anchor="middle" fill="#111111" font-weight="bold">Managed Switch</text>
<text x="380" y="182" text-anchor="middle" fill="#111111">VLAN, LLDP, MRP</text>
<path d="M125,100 V125 H340 V150" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<path d="M380,100 V150" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<path d="M380,190 V220 H85 V250" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<path d="M380,190 V220 H235 V250" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<path d="M380,190 V250" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<path d="M380,190 V220 H535 V250" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<path d="M380,190 V220 H680 V250" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<rect x="20" y="250" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="85" y="274" text-anchor="middle" fill="#111111" font-weight="bold">Robot Controller</text>
<text x="85" y="290" text-anchor="middle" fill="#111111">IO-Device</text>
<rect x="170" y="250" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="235" y="274" text-anchor="middle" fill="#111111" font-weight="bold">Servo Drive</text>
<text x="235" y="290" text-anchor="middle" fill="#111111">PROFIdrive, IRT</text>
<rect x="320" y="250" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="385" y="274" text-anchor="middle" fill="#111111" font-weight="bold">Safety I/O</text>
<text x="385" y="290" text-anchor="middle" fill="#111111">F-Device, PROFIsafe</text>
<rect x="470" y="250" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="535" y="274" text-anchor="middle" fill="#111111" font-weight="bold">RFID Reader</text>
<text x="535" y="290" text-anchor="middle" fill="#111111">Ident profile</text>
<rect x="620" y="250" width="120" height="60" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="680" y="274" text-anchor="middle" fill="#111111" font-weight="bold">Proxy Gateway</text>
<text x="680" y="290" text-anchor="middle" fill="#111111">PROFINET to DP</text>
<line x1="680" y1="310" x2="680" y2="360" stroke="#b45309" stroke-width="3" />
<line x1="555" y1="360" x2="745" y2="360" stroke="#b45309" stroke-width="4" />
<line x1="605" y1="360" x2="605" y2="385" stroke="#b45309" stroke-width="2.5" />
<line x1="695" y1="360" x2="695" y2="385" stroke="#b45309" stroke-width="2.5" />
<rect x="565" y="385" width="80" height="35" rx="5" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="605" y="406" text-anchor="middle" fill="#111111">DP Slave 3</text>
<rect x="655" y="385" width="80" height="35" rx="5" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="695" y="406" text-anchor="middle" fill="#111111">DP Slave 5</text>
<text x="545" y="364" text-anchor="end" fill="#111111">PROFIBUS DP (RS-485)</text>
<text x="20" y="350" fill="#1d4ed8" font-weight="bold">Blue: PROFINET (100BASE-TX, RT/IRT)</text>
<text x="20" y="368" fill="#b45309" font-weight="bold">Amber: PROFIBUS DP (legacy segment)</text>
<text x="20" y="386" fill="#374151">Gateway acts as IO-Device on PROFINET and master on DP</text>
</svg>

#### 4.3 Device Roles

| Role | Description | Typical product |
| --- | --- | --- |
| **IO-Controller** | Runs the automation program; establishes Application Relations with devices; sends outputs, receives inputs | PLC, robot controller, soft-PLC on industrial PC |
| **IO-Device** | Field device that exchanges cyclic data and alarms with one or more controllers | Remote I/O, drive, sensor, valve terminal, robot (device mode) |
| **IO-Supervisor** | Engineering/diagnostic tool with temporary access to devices | Engineering workstation, HMI, handheld |

Special arrangements: **Shared Device** (different submodules of one device owned by different controllers, useful for separating safety and standard control), **Shared Input** (multiple controllers read the same inputs), and **proxy devices** (a gateway presenting legacy subnetworks as PROFINET devices).

#### 4.4 Device Model

A PROFINET IO device is modeled as a hierarchy that mirrors its physical and logical structure:

- **API (Application Process Identifier):** the application context for a profile. API 0 is the default; profiles such as PROFIdrive use their own API values.
- **Slot:** a physical or logical module position. Slot 0 is the *Device Access Point (DAP)*.
- **Subslot:** the unit that actually carries I/O data and diagnostics. Subslots `0x8000` (interface) and `0x8001+` (ports) are reserved for system-defined items.
- **Module / Submodule identification numbers:** `ModuleIdentNumber` and `SubmoduleIdentNumber` are defined in the GSDML and verified by the controller during connection (*expected* vs *real* configuration).
- **Channel:** a diagnostic granularity below the subslot.
- **Index / record data:** acyclic read/write addressing by (API, slot, subslot, index).

If the expected configuration does not match the real one, the device reports a *wrong module* or *substitute module* condition, and the affected submodule is not placed in data exchange.

#### 4.5 Communication Relationships

- **AR (Application Relation):** the logical connection between an IO-Controller (or Supervisor) and an IO-Device, established by a Connect request.
- **CR (Communication Relation)** within an AR:
  - **IO CR (Input and Output):** cyclic data in each direction, each with its own frame ID and update parameters.
  - **Alarm CR:** event-driven alarm transport (process, diagnosis, pull/plug, return-of-submodule).
  - **Record Data CR:** acyclic read/write via DCE/RPC.
- **IOPS / IOCS:** each data element in a cyclic frame is followed by a 1-byte status. **IOPS** (IO Provider Status) states whether the provider's data is valid (`0x80` = GOOD). **IOCS** (IO Consumer Status) reports whether the consumer accepted the data.

**Timing parameters of an IO CR**

$$T_{send} = SCF \cdot 31.25\,\mu s \qquad T_{update} = T_{send} \cdot RR$$

- $SCF$ is the **send clock factor** (default 32, giving a 1 ms send clock). $RR$ is the **reduction ratio** (a power of two such as 1, 2, 4, ..., 512).
- The **data hold time** (watchdog) after which a consumer declares loss of the connection is

$$T_{hold} = T_{send} \cdot RR \cdot DHF$$

where $DHF$ is the **DataHoldFactor**. For $T_{update}=2$ ms and $DHF=3$, the consumer tolerates 6 ms without a valid frame.

#### 4.6 Cyclic Frame Format

An RT Class 1 cyclic frame is a standard Ethernet frame:

| Field | Size (bytes) | Notes |
| --- | --- | --- |
| Destination MAC | 6 | Unicast (device or controller) or multicast |
| Source MAC | 6 |  |
| VLAN tag (optional but typical) | 4 | TPID `0x8100`, PCP = 6 for RT |
| EtherType | 2 | `0x8892` |
| FrameID | 2 | Identifies the frame type or IO CR |
| C_SDU (IO data + IOPS/IOCS) | 40 to 1440 | Padded to 40 bytes minimum |
| Cycle counter | 2 | Increments in units of 31.25 µs |
| Data status | 1 | State, redundancy, DataValid, ProviderState (RUN/STOP), StationProblemIndicator |
| Transfer status | 1 | Reserved, normally 0 |
| FCS | 4 |  |

A typical healthy data status value is `0x35` (State primary, DataValid, ProviderState RUN, no station problem).

**Selected FrameID ranges** (defined in IEC 61158-6-10; verify against the specification edition you use)

| FrameID | Purpose |
| --- | --- |
| `0x0100` to `0x7FFF` | RT Class 3 (IRT) cyclic |
| `0x8000` to `0xBFFF` | RT Class 2 cyclic |
| `0xC000` to `0xFBFF` | RT Class 1 cyclic |
| `0xFC01` | Alarm high priority |
| `0xFE01` | Alarm low priority |
| `0xFEFC` to `0xFEFF` | DCP (Hello, Get/Set, Identify request, Identify response) |

**Wire-time of an RT frame**

For $n\ge 40$ bytes of C_SDU on a VLAN-tagged frame, the bytes occupying the wire are 8 (preamble/SFD) + 18 (header with tag) + 2 (FrameID) + $n$ + 4 (APDU status) + 4 (FCS) + 12 (inter-frame gap) $= n+48$:

$$T_{frame}(n) = \frac{8\,(n+48)}{R}$$

At $R = 100$ Mbit/s, a minimum frame ($n=40$) takes $704/10^{8}=7.04\,\mu s$, and a maximum frame ($n=1440$) takes $119.04\,\mu s$.

**Bandwidth example**

A controller with 32 devices, each exchanging 40-byte C_SDUs in each direction, updated every 1 ms:

- Per direction on the controller link: $32\times 7.04\,\mu s = 225.3\,\mu s$ per cycle
- Link utilization per direction: $225.3\,\mu s/1000\,\mu s \approx 22.5\%$
- At a 4 ms update time the load drops to about 5.6%

In a line topology, the link closest to the controller carries the traffic of every downstream device, so it is the first to saturate. Engineering tools calculate and check this load; the permitted share of bandwidth for cyclic traffic depends on the Conformance Class and tool settings.

**Latency across hops (store-and-forward RT)**

$$T_{path} \approx \sum_{k=1}^{h}\left(T_{frame}+T_{bridge,k}\right)$$

For 8 line-connected devices with small frames and an assumed 3 µs bridge delay per hop [Inference: typical figure; actual delay depends on the device ASIC], the one-way delay to the last device is about $8\times(7.04+3)\approx 80\,\mu s$. This is negligible for ms-range RT but significant for IRT cycles, which therefore use cut-through forwarding with planned delays.

#### 4.7 Startup Sequence

A device is first made reachable on the network using the **DCP (Discovery and Configuration Protocol)**, a Layer 2 protocol (multicast `01:0E:CF:00:00:00`) that identifies devices and assigns the **Name of Station** and IP parameters. Then the controller establishes the AR.

```mermaid
sequenceDiagram
    participant ENG as Engineering Tool
    participant IOC as IO-Controller
    participant IOD as IO-Device
    ENG->>IOD: DCP Set name of station and IP suite
    IOC->>IOD: DCP Identify request multicast
    IOD-->>IOC: DCP Identify response with name, MAC, IP
    IOC->>IOD: RPC Connect request to UDP 34964 with AR, IO CR, Alarm CR, expected submodules
    IOD-->>IOC: RPC Connect response with module diff
    IOC->>IOD: RPC Write record data with parameters
    IOC->>IOD: RPC DControl PrmEnd
    IOD-->>IOC: DControl response
    IOD->>IOC: RPC CControl ApplicationReady
    IOC-->>IOD: CControl response
    IOC->>IOD: Cyclic RT output frames
    IOD->>IOC: Cyclic RT input frames
```

**Key Points**

- The device identity used by the controller is the **Name of Station** (DNS-compatible, such as `robot-io-1`), not the IP address. The IP address is bound to the name.
- Well-known UDP ports include 34962 and 34963 (RT over UDP, unicast/multicast) and 34964 (DCE/RPC context manager).
- Device replacement without an engineering tool is possible because the neighbor relationship learned via LLDP identifies the device's position; the controller can then reassign the name automatically (requires controller and device support).

#### 4.8 Conformance Classes

| Class | Principal features | Typical use |
| --- | --- | --- |
| **CC-A** | RT cyclic I/O, alarms, parameterization, I&M, basic diagnostics; wireless allowed | Simple remote I/O, sensors |
| **CC-B** | CC-A plus mandatory network diagnostics (SNMP, LLDP, topology), MRP client | Plant-wide automation |
| **CC-C** | CC-B plus IRT (hardware scheduling, synchronization, bandwidth reservation) and send clocks down to 31.25 µs | Motion control, high-speed packaging |
| **CC-D** | TSN-based real-time (IEEE 802.1 mechanisms) with netload classes | Converged deterministic networks |

Each device must pass conformance testing at a PI Test Lab to carry a certificate for its class. The achievable minimum update time also depends on the specific controller and device implementation.

#### 4.9 IRT, PTCP, and TSN

**IRT cycle structure.** The send clock is divided into time phases, planned by the engineering tool:

| Phase | Content |
| --- | --- |
| **Red** | Reserved bandwidth for IRT frames, forwarded on a precomputed schedule |
| **Orange** | Reserved (time-critical) interval that blocks standard frames from starting so a following red phase is not delayed |
| **Green** | Open for RT and NRT traffic |

IRT requires **synchronized clocks**, achieved with **PTCP (Precision Transparent Clock Protocol)**: a sync master sends time information, and every device measures and corrects line and bridge delays so all devices share a common time base with sub-microsecond accuracy [vendor-reported]. IRT requires IRT-capable switch hardware in every device on the path, and the topology must be known at engineering time.

**TSN (Time-Sensitive Networking)** is a set of IEEE 802.1 standards that bring determinism to standard Ethernet. Relevant components:

- **IEEE 802.1AS (gPTP):** time synchronization
- **IEEE 802.1Qbv:** time-aware shaper (scheduled gates per queue)
- **IEEE 802.1Qbu / 802.3br:** frame preemption
- **IEEE 802.1CB:** frame replication and elimination for seamless redundancy
- **IEEE 802.1Qcc:** stream reservation and centralized configuration

PROFINET over TSN (Conformance Class D) lets PROFINET cyclic traffic coexist with other deterministic protocols on one network. **Netload classes** define the amount of NRT load a device must tolerate without disturbing RT traffic.

#### 4.10 Redundancy

- **MRP (Media Redundancy Protocol, IEC 62439-2):** a ring topology with one *Media Redundancy Manager (MRM)* that blocks one ring port during normal operation and unblocks it on failure. The recovery time is configurable by profile (500, 200, 30, or 10 ms). Frames are lost during reconfiguration, so the application must tolerate or bridge this interval (for example, via $T_{hold}$).
- **MRPD (Media Redundancy for Planned Duplication):** in IRT networks, cyclic frames are sent in both ring directions for seamless (zero-recovery-time) redundancy.
- **System redundancy (S2, R1, R2):** device-to-controller redundancy models in which a device keeps ARs to redundant controllers (a primary and a backup). They differ in how many ARs and network paths are used; consult the PROFINET specification for the exact semantics.
- **PRP/HSR (IEC 62439-3):** parallel or high-availability seamless redundancy can be used at the controller or network level where required.

#### 4.11 Topology Detection, Diagnostics, and Alarms

- **LLDP (Link Layer Discovery Protocol, IEEE 802.1AB):** each port periodically advertises its identity (multicast `01:80:C2:00:00:0E`, EtherType `0x88CC`) together with PROFINET-specific TLVs (port delay, MRP status). This lets the controller learn the real topology.
- **SNMP:** standard MIB access (LLDP MIB, MIB-II) for managed switches and CC-B devices, used by network management tools.
- **Alarms** (acyclic but prioritized): process alarm, diagnosis alarm, pull/plug alarm, update alarm, status alarm, return-of-submodule alarm.
- **Diagnosis model:** channel diagnosis, extended channel diagnosis, and qualified channel diagnosis, plus maintenance information (*maintenance required*, *maintenance demanded*) for predictive maintenance.
- **I&M (Identification and Maintenance) data:** I&M0 holds mandatory read-only identity (vendor ID, order ID, serial number, hardware/software revision); I&M1 to I&M4 hold optional tag, location, date, and signature fields.

#### 4.12 Security

PROFINET is intended to operate within a defense-in-depth concept (aligned with IEC 62443):

- **Cell protection:** place the PROFINET cell behind a firewall/security gateway so that only required conduits (such as engineering access) cross the boundary.
- **Network segmentation:** use VLANs and separate physical segments for safety, motion, and IT/OT interfaces.
- **Device hardening:** disable unused services (web server, SNMP write access), set strong credentials, and restrict engineering access.
- **PROFINET security classes (1 to 3):** PI defines escalating levels, from baseline protection to authenticated and encrypted PROFINET communication, in newer specification versions [Unverified: exact capabilities and availability vary by specification release and vendor implementation].

#### 4.13 Cabling and Connectors

- **Fast Ethernet over copper:** shielded 4-wire Cat 5e or better (green sheath by convention), maximum 100 m per segment.
- **Connectors:** RJ45 (IP20 control cabinet), M12 D-coded (IP65/67 field), and push-pull variants (IEC 61076-3-117).
- **Fiber:** multimode/single-mode glass, POF, or HCS for electrically harsh or long-distance segments.
- **Auto-negotiation and Auto-MDIX** are required (devices commonly fix the port at 100 Mbit/s full duplex for deterministic behavior).
- **Integrated switches:** most field devices provide two ports, enabling line topology without external switches.
- **Process-automation PHY:** Ethernet-APL (Advanced Physical Layer, 10BASE-T1L) provides single-pair, bus-powered, intrinsically safe Ethernet for process plants and is the emerging successor to PROFIBUS PA.

#### 4.14 Example: GSDML Skeleton

GSDML is an XML file that describes the device's DAP, modules, submodules, and timing capabilities. The abbreviated skeleton below shows structure only and is not schema-complete.

```xml
<ISO15745Profile xmlns="http://www.profibus.com/GSDML/2003/11/DeviceProfile">
  <ProfileHeader> <!-- ProfileIdentification, ProfileRevision, ProfileName, ... --> </ProfileHeader>
  <ProfileBody>
    <DeviceIdentity VendorID="0x00FF" DeviceID="0x0101">
      <InfoText TextId="T_INFO"/>
      <VendorName Value="Example Automation"/>
    </DeviceIdentity>
    <DeviceFunction>
      <Family MainFamily="I/O" ProductFamily="Remote IO"/>
    </DeviceFunction>
    <ApplicationProcess>
      <DeviceAccessPointList>
        <DeviceAccessPointItem ID="DAP1" PhysicalSlots="0..8"
            ModuleIdentNumber="0x00000001" MinDeviceInterval="32"
            DNS_CompatibleName="rio-8x8" ImplementationType="Example"
            MultipleWriteSupported="true">
          <IOConfigData MaxInputLength="64" MaxOutputLength="64"/>
          <UseableModules> <!-- ModuleItemRef entries --> </UseableModules>
          <SystemDefinedSubmoduleList>
            <InterfaceSubmoduleItem ID="IDS_I" SubslotNumber="32768"
                SupportedRT_Classes="RT_CLASS_1" SupportedProtocols="SNMP;LLDP"/>
            <PortSubmoduleItem ID="IDS_P1" SubslotNumber="32769" MAUTypes="16"/>
            <PortSubmoduleItem ID="IDS_P2" SubslotNumber="32770" MAUTypes="16"/>
          </SystemDefinedSubmoduleList>
        </DeviceAccessPointItem>
      </DeviceAccessPointList>
      <ModuleList> <!-- ModuleItem: 8 DI, 8 DO with SubmoduleIdentNumbers --> </ModuleList>
    </ApplicationProcess>
  </ProfileBody>
</ISO15745Profile>
```

`MinDeviceInterval="32"` means $32\times 31.25\,\mu s = 1$ ms, the fastest update interval the device supports. Subslot `32768` (`0x8000`) is the interface, and `32769`/`32770` are the two ports.

#### 4.15 Example: Device Stack Skeleton (p-net)

**p-net** (by rt-labs) is an open-source PROFINET device stack for embedded Linux and RTOS targets. The skeleton below shows the typical integration pattern: configure, initialize, plug modules, then run the periodic handler and exchange cyclic data. Function and field names follow p-net's public API but can differ between versions; verify them against the headers of the version you build.

```c
#include <string.h>
#include "pnal.h"
#include "pnet_api.h"

#define APP_API         0
#define SLOT_IO         1
#define SUBSLOT_IO      1
#define MOD_IO_IDENT    0x00000032
#define SUBMOD_IO_IDENT 0x00000001

typedef struct { uint8_t inputs[8]; uint8_t outputs[8]; } app_data_t;

/* Callbacks (state, connect, release, dcontrol, ccontrol, read, write,
 * exp_module, exp_submodule, alarm) are implemented by the application. */
extern int app_exp_module_ind(pnet_t *net, void *arg, uint32_t api,
                              uint16_t slot, uint32_t module_ident);
/* ... other callbacks omitted ... */

int main(void)
{
    static app_data_t app;
    pnet_cfg_t cfg;
    memset(&cfg, 0, sizeof(cfg));

    cfg.tick_us        = 1000;                 /* periodic handler every 1 ms */
    cfg.cb_arg         = &app;
    cfg.exp_module_cb  = app_exp_module_ind;   /* verify callback field names */
    strcpy(cfg.station_name, "robot-io-1");
    strcpy(cfg.if_cfg.main_netif_name, "eth0");

    pnet_t *net = pnet_init(&cfg);
    if (net == NULL) return 1;

    /* Plug the DAP (slot 0) and one I/O module/submodule */
    pnet_plug_module(net, APP_API, 0, 0x00000001);
    pnet_plug_submodule(net, APP_API, 0, 1, 0x00000001, 0x00000001,
                        PNET_DIR_NO_IO, 0, 0);
    pnet_plug_module(net, APP_API, SLOT_IO, MOD_IO_IDENT);
    pnet_plug_submodule(net, APP_API, SLOT_IO, SUBSLOT_IO, MOD_IO_IDENT,
                        SUBMOD_IO_IDENT, PNET_DIR_IO, 8, 8);

    for (;;) {
        bool new_data = false; uint16_t len = sizeof(app.outputs); uint8_t iops;
        pnet_output_get_data_and_iops(net, APP_API, SLOT_IO, SUBSLOT_IO,
                                      &new_data, app.outputs, &len, &iops);
        /* ... apply outputs to hardware, sample inputs into app.inputs ... */
        pnet_input_set_data_and_iops(net, APP_API, SLOT_IO, SUBSLOT_IO,
                                     app.inputs, sizeof(app.inputs),
                                     PNET_IOXS_GOOD);
        pnet_handle_periodic(net);             /* stack timers, DCP, alarms */
        pnal_usleep(1000);
    }
}
```

The module/submodule identifiers plugged here must match the GSDML the controller imports, or the connection will report a module difference.

#### 4.16 Example: Parsing a Cyclic RT Frame

```python
import struct

PN_ETHERTYPE = 0x8892

def parse_pn_rt(raw: bytes) -> dict:
    """Parse a PROFINET RT cyclic Ethernet frame (FCS already stripped)."""
    dst, src = raw[0:6], raw[6:12]
    ethertype, = struct.unpack_from("!H", raw, 12)
    offset, pcp = 12, None
    if ethertype == 0x8100:                       # 802.1Q VLAN tag present
        tci, ethertype = struct.unpack_from("!HH", raw, 14)
        pcp, offset = tci >> 13, 16
    if ethertype != PN_ETHERTYPE:
        raise ValueError("not a PROFINET frame")
    frame_id, = struct.unpack_from("!H", raw, offset + 2)
    payload = raw[offset + 4:]
    cycle, data_status, transfer_status = struct.unpack_from("!HBB", payload, len(payload) - 4)
    return {
        "dst": dst.hex(":"), "src": src.hex(":"), "vlan_pcp": pcp,
        "frame_id": hex(frame_id),
        "c_sdu_len": len(payload) - 4,
        "cycle_counter": cycle,
        "cycle_time_ms": cycle * 31.25 / 1000,
        "data_valid": bool(data_status & 0x04),
        "provider_run": bool(data_status & 0x10),
        "station_ok": bool(data_status & 0x20),
        "transfer_status": transfer_status,
    }

def pn_rt_wire_time_us(c_sdu_bytes: int, rate_mbps: float = 100.0) -> float:
    """Wire time of a VLAN-tagged RT frame including preamble, FCS and IFG."""
    n = max(c_sdu_bytes, 40)
    return 8 * (n + 48) / rate_mbps

demo = (bytes.fromhex("0050c2aabbcc") + bytes.fromhex("0019aa010203")
        + struct.pack("!HHH", 0x8100, 6 << 13, PN_ETHERTYPE)
        + struct.pack("!H", 0x8000)
        + bytes([0x12, 0x34, 0x80]) + bytes(37)          # 40-byte C_SDU
        + struct.pack("!HBB", 0x1F40, 0x35, 0x00))
print(parse_pn_rt(demo))
for n in (40, 256, 1440):
    print(n, "bytes ->", round(pn_rt_wire_time_us(n), 2), "us")
```

**Output**



```
{'dst': '00:50:c2:aa:bb:cc', 'src': '00:19:aa:01:02:03', 'vlan_pcp': 6, 'frame_id': '0x8000', 'c_sdu_len': 40, 'cycle_counter': 8000, 'cycle_time_ms': 250.0, 'data_valid': True, 'provider_run': True, 'station_ok': True, 'transfer_status': 0}
40 bytes -> 7.04 us
256 bytes -> 24.32 us
1440 bytes -> 119.04 us
```

### 5. Application Profiles for Robotics and Automation

#### 5.1 PROFIdrive

PROFIdrive is the PI profile for electric drives. It defines the drive state machine, control and status words, and standardized **telegrams** (process data layouts) usable on both PROFIBUS and PROFINET.

**Application classes (selection)**

| Class | Description |
| --- | --- |
| AC1 | Standard drive; speed setpoint, drive controls speed |
| AC3 | Single-axis positioning; drive handles the motion task |
| AC4 | Central motion control; speed setpoint interface with position feedback to the controller, usually isochronous |

**Common standard telegrams:** Telegram 1 (speed control, 2 words each way), Telegram 3 (speed control with one position encoder), and Telegram 5 (adds Dynamic Servo Control, DSC, for position control with a short cycle). Exact word counts and extensions are in the PROFIdrive specification and vendor manuals.

**Control word 1 (STW1) bits commonly used for speed control**

| Bit | Meaning |
| --- | --- |
| 0 | ON / OFF1 |
| 1 | No coast stop (OFF2) |
| 2 | No quick stop (OFF3) |
| 3 | Enable operation |
| 4 | Enable ramp generator |
| 5 | Unfreeze ramp generator |
| 6 | Enable setpoint |
| 7 | Acknowledge fault |
| 10 | Control by PLC |

A typical enable sequence writes `0x047E` (all enables set, drive not yet switched on) and then `0x047F` (ON). Behavior and bit usage can differ by vendor implementation.

**Status word 1 (ZSW1) common bits:** 0 ready to switch on, 1 ready for operation, 2 operation enabled, 3 fault present, 6 switching-on inhibited, 7 warning present.

**Robotics note:** a multi-axis robot's internal axes are normally driven by the manufacturer's robot controller. PROFINET connects the *cell controller* to the robot controller (command/status data, program selection, safety signals). PROFIdrive on PROFINET (often IRT) is used for external axes such as gantries, positioners, and synchronized conveyors.

#### 5.2 PROFIsafe

PROFIsafe is a **black-channel** safety protocol: the standard PROFIBUS or PROFINET network is treated as untrusted, and safety is ensured by additional end-to-end measures between the **F-Host** (safety controller) and **F-Device**:

- **Consecutive number:** detects lost, repeated, or reordered messages
- **Time-out monitoring (F_WD_Time):** detects excessive delay
- **CRC:** detects data corruption
- **F-addresses (source/destination):** detect misrouted messages (authenticity)
- **Fail-safe substitute values:** outputs go to the safe state upon any detected error

PROFIsafe supports applications up to **SIL 3** (IEC 61508) and **PL e / Category 4** (ISO 13849) when implemented in certified devices. As a design rule, $F\_WD\_Time$ must exceed the worst-case end-to-end transport time including controller scan time and update-time jitter [Inference: a common engineering approach is a safety margin of a few times the update time; follow the safety-controller vendor's calculation tool].

#### 5.3 Other Profiles Relevant to Robotics

- **Identification systems (Ident profile):** a common interface for RFID readers and barcode/data-matrix scanners (tool and workpiece tracking).
- **PROFIenergy:** commands to place machine groups into standby during pauses and to report energy consumption.
- **I&M functions:** uniform device identification, location tags, and firmware revision for asset management.

### 6. PROFIBUS-to-PROFINET Migration

| Strategy | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| **Proxy gateway** | A gateway acts as DP master on one side and presents each DP slave (or the whole segment) as PROFINET IO devices on the other | Keeps field devices and wiring; staged migration | Added latency and cycle decoupling; gateway has its own configuration; device-level diagnostics may be limited |
| **Replace controller only** | New PROFINET controller with an integrated or external DP master port | Reuses I/O while modernizing control | Control-system compatibility |
| **Replace devices and wiring** | Full conversion to native PROFINET devices | Best diagnostics and performance | Highest cost and downtime |
| **Parallel operation** | New cell on PROFINET, legacy cell stays on DP, coupled via the controller | Low risk | Two engineering environments |

**Migration checklist**

- Map each DP slave address to a PROFINET device name (DNS-compatible, unique).
- Import GSDML files for new devices; keep GSD files for any DP slaves behind a gateway.
- Re-evaluate cycle times: DP bus cycle at 12 Mbit/s and PROFINET RT update time are independent, and a proxy adds its own conversion delay.
- Re-check PROFIsafe parameters (F-addresses, $F\_WD\_Time$) because the transport delay changes. Safety functions must be re-validated.
- Plan Layer 2 segmentation and switch hardware (managed, with LLDP and, if required, MRP).
- Replace PROFIBUS PA instruments with PA via DP/PA link and proxy, or plan a transition to Ethernet-APL where the plant allows.

### 7. Troubleshooting and Diagnostics

#### 7.1 PROFIBUS

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No slaves found | Wrong baud rate, A/B swapped, missing termination | Check wiring polarity, termination power, baud setting |
| Intermittent dropouts | Reflections, poor shielding, stubs, EMC | Bus analyzer (signal quality), shield grounding, remove stubs |
| One slave gives `Cfg_Fault` | Mismatch between configured and real modules | Compare `Chk_Cfg` bytes with GSD modules |
| One slave gives `Prm_Fault` | Wrong parameter data or Ident_Number | Re-import GSD, verify Ident_Number |
| Slow cycle | Low baud rate, too many slaves, large $T_{TR}$ | Recompute cycle estimate, increase baud rate if cabling allows |
| Slave outputs go safe | Watchdog expired | Check $T_{WD}$ vs actual master cycle, check master stop state |

Typical tools: bus analyzers or hand-held testers (signal quality, reflections, wiring faults), protocol analyzers (telegram traces), and the master's diagnostics buffer.

#### 7.2 PROFINET

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Device not found by controller | Name of Station mismatch, wrong VLAN, no DCP reachability | DCP Identify from engineering tool, compare configured and actual names |
| Device found but no data exchange | Module/submodule mismatch, IP conflict, firewall blocking UDP 34964 | Review module differences, IP uniqueness, switch ACLs |
| Frequent connection loss | Insufficient $T_{hold}$, cable/connector fault, port flapping, overloaded link | Port statistics (CRC/FCS errors), LLDP neighbor stability, bandwidth calculation |
| Ring reconfiguration disturbs process | MRP recovery time longer than $T_{hold}$ | Choose faster MRP profile or larger DataHoldFactor |
| Wrong topology / device replacement fails | LLDP disabled on a switch, unmanaged switch in the path | Enable LLDP, use PROFINET-aware switches |
| High jitter | Unprioritized traffic, non-PROFINET-aware switch, storm | Verify VLAN PCP 6 and QoS settings; look for broadcast storms |

Useful commands and filters:

```bash
# Capture only PROFINET real-time and DCP traffic
tcpdump -i eth0 -w pn.pcap "ether proto 0x8892"

# Inspect LLDP neighbors on a Linux host with lldpd installed
lldpctl
```

Wireshark display filters: `pn_rt` (cyclic RT), `pn_dcp` (discovery/configuration), `pn_io` (RPC-based connection management), `lldp`, and `snmp`. Wireshark can also decode PROFIsafe-over-PROFINET payloads if the F-parameters are configured.

### 8. Design Guidelines for Robotics and Automation Systems

**Selecting update times** (typical ranges; always confirm against device and controller capability)

| Application | Typical update time | Typical class |
| --- | --- | --- |
| Discrete remote I/O, valve terminals | 2 to 16 ms | CC-A / CC-B (RT) |
| Safety I/O (PROFIsafe) | 4 to 20 ms (set by $F\_WD\_Time$ and safety response requirements) | CC-A / CC-B (RT) |
| Standard servo/drive speed control | 1 to 4 ms | CC-B (RT) |
| Synchronized multi-axis motion | 250 µs to 1 ms | CC-C (IRT) or CC-D (TSN) |
| Identification / RFID | 8 to 64 ms | CC-A / CC-B (RT) |

**Network design**

- Keep the cyclic network on a dedicated Layer 2 segment (VLAN) and separate it from enterprise IT traffic. Use PROFINET-aware managed switches.
- Estimate bandwidth per link using $T_{frame}(n)$ and the update times; pay particular attention to the first link in a line topology.
- Do not rely on routers for RT traffic; RT frames are not routable.
- Limit line depth when update times are short, because each hop adds store-and-forward delay and accumulates jitter. [Inference: there is no single fixed hop limit; it depends on update time, frame sizes, and device latency.]
- Use MRP rings for availability, and choose a recovery profile compatible with $T_{hold}$ and the safety $F\_WD\_Time$.

**Robustness and failure behavior**

- Define each output module's **fail-safe behavior** (hold last value, zero, or substitute value) in the device parameters, and make sure it is consistent with the machine's safe-state definition.
- Set $DHF$ so that a brief network event does not trip the machine, but still detects real failures within the process safety time.
- Use IOPS/IOCS and the diagnostic alarm model in the application program to detect invalid data; do not assume data is valid solely because frames are arriving.
- For maintainability, adopt **topology-based device naming** and configure I&M tags to identify locations and tools.

**Commissioning checklist**

1. Verify cabling, port speeds (100 Mbit/s full duplex), and shield termination.
2. Assign names via DCP and verify IP addressing is unique.
3. Import GSDML files and match real to expected modules.
4. Download the configuration; confirm all ARs reach data exchange.
5. Check LLDP topology against the engineering topology.
6. Measure actual network load and verify update times and watchdogs under load.
7. Validate safety functions end to end, including loss-of-communication reactions.
8. Document the configuration and keep an offline backup of device parameters.

### 9. Conclusion

PROFIBUS and PROFINET share a common vendor ecosystem, device-description approach, and application profiles, but they serve different technology generations. PROFIBUS DP and PA remain widespread in installed machinery and process plants, with proven determinism and simple but strict physical-layer rules. PROFINET builds on switched Ethernet and provides a richer device model, topology awareness, scalable real-time (RT, IRT, TSN), integrated diagnostics, redundancy, and security options. A robotics or automation architect should understand both: PROFIBUS for maintaining and migrating existing assets, PROFINET for new cell designs where bandwidth, motion synchronization, and functional safety must coexist on one network. Actual timing and behavior always depend on the specific devices, firmware, and engineering tool, so calculated values should be confirmed by measurement.

**Related Topics**

- PROFIsafe protocol internals (F-parameters, CRC polynomials, state machine)
- PROFIdrive motion control and isochronous mode (AC4, DSC, clock synchronization)
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv, 802.1Qbu, 802.1CB, 802.1Qcc)
- Media Redundancy Protocol (IEC 62439-2) and PRP/HSR (IEC 62439-3)
- Ethernet-APL (10BASE-T1L) and migration from PROFIBUS PA
- IO-Link integration through PROFINET masters
- OPC UA and PROFINET coexistence (OPC UA FX, PI/OPC Foundation companion specifications)
- IEC 62443 industrial cybersecurity and PROFINET security classes
- Other industrial Ethernet protocols: EtherNet/IP, EtherCAT, Modbus TCP, POWERLINK
- Network planning tools and PROFINET conformance/certification testing