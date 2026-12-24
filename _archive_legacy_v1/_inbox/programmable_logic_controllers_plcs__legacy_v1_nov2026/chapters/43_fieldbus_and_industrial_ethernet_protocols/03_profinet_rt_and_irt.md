## PROFINET RT and IRT


### Introduction

PROFINET (PROcess FIeld NET) is an industrial Ethernet standard maintained by PROFIBUS & PROFINET International (PI). It is standardized in IEC 61158 (Type 10) and IEC 61784-2 (Communication Profile Family 3). Its IO variant, **PROFINET IO**, connects a PLC (the **IO controller**) to distributed field devices (the **IO devices**) such as remote I/O, drives, valve terminals, encoders and instruments. It uses standard Ethernet cabling and, depending on the performance class, either standard or specialized switch hardware.

PROFINET IO carries three kinds of traffic on one wire:

| Channel | Mechanism | Typical use | Timing character |
| --- | --- | --- | --- |
| **NRT** (non-real-time) | Standard TCP/UDP/IP | Engineering, web servers, SNMP, acyclic parameter access | Best effort, unbounded delay |
| **RT** (Real-Time) | Cyclic frames sent directly in Ethernet (EtherType `0x8892`) with VLAN priority 6, no IP or TCP | Cyclic I/O data, alarms | Soft real-time, update times typically from 1 ms, jitter set by network load |
| **IRT** (Isochronous Real-Time) | Hardware-scheduled time slots with a network-wide synchronized clock | Motion control, printing, packaging, machine tools | Cycles down to 31.25 µs, jitter below 1 µs (as specified by PI) |

Terms used throughout:

- **Cycle:** one repetition of a periodic transmission. **Update time** is the time between two consecutive transmissions of the same frame.
- **Jitter:** variation of the delay or of the transmit instant from one cycle to the next.
- **Application Relationship (AR):** the logical connection between an IO controller and an IO device. It is established during start-up and carries all other relationships.
- **Communication Relationship (CR):** a channel inside an AR. An input or output IOCR carries cyclic data, an alarm CR carries alarms, and a record-data CR carries acyclic read and write.
- **GSDML:** the XML device description file (the successor of the PROFIBUS GSD) that tells the engineering tool what a device offers.

### Why Standard Ethernet Needs Real-Time Mechanisms

Standard switched Ethernet has no bounded delay. A frame already in transmission cannot be interrupted, so a cyclic frame can wait behind a maximum-size best-effort frame at every hop. Switch queues also add delay under load, and no shared time base exists to coordinate transmissions.

Serialization time of a frame is $t_{ser} = \frac{8N}{R}$, where $N$ is the on-wire size in bytes (including 8-byte preamble and 12-byte inter-frame gap) and $R$ is the link rate.

| Frame | On-wire bytes | 100 Mbit/s | 1 Gbit/s |
| --- | --- | --- | --- |
| PROFINET RT frame, 40 B data (minimum, VLAN tagged) | 88 | 7.04 µs | 0.704 µs |
| PROFINET RT frame, 100 B data | 148 | 11.84 µs | 1.184 µs |
| Maximum tagged Ethernet frame | 1542 | 123.36 µs | 12.336 µs |

On 100 Mbit/s links (the standard PROFINET copper rate), one maximum-size NRT frame blocks a port for 123.36 µs. Over $h$ hops, worst-case accumulated blocking jitter is approximately:

$$J_{max} \approx h \cdot \frac{8 \cdot 1542}{R}$$

For $h=5$ at 100 Mbit/s this is about 617 µs. This is a worst case that requires a maximum-size frame to start just before the cyclic frame at every hop. RT tolerates it by using millisecond-range update times. IRT removes the effect by reserving time for cyclic traffic.

### Standards and Conformance Classes

PI defines **Conformance Classes (CC)** that bundle feature sets so that users can specify devices and networks with one label.

| Class | Main content | Real-time class used |
| --- | --- | --- |
| **CC-A** | Basic IO: cyclic RT, acyclic read/write, alarms, Identification & Maintenance (I&M) data. Wired and wireless. | RT_CLASS_1 |
| **CC-B** | CC-A plus network diagnostics and topology: LLDP neighbor detection, SNMP, topology-based device naming and replacement, Media Redundancy Protocol client | RT_CLASS_1 |
| **CC-C** | CC-B plus bandwidth reservation, clock synchronization (PTCP) and isochronous operation (IRT) | RT_CLASS_1 and IRT classes |
| **CC-D** | PROFINET over Time-Sensitive Networking (TSN), using IEEE 802.1 mechanisms instead of the PROFINET-specific IRT scheduling | TSN-based classes |

Three supporting protocols appear in CC-B and above:

- **LLDP (Link Layer Discovery Protocol, IEEE 802.1AB):** each port periodically announces its device name and port ID to its direct neighbor, so the topology can be derived.
- **SNMP (Simple Network Management Protocol):** reads and sets management data from devices and switches.
- **MRP (Media Redundancy Protocol, IEC 62439-2):** ring redundancy with one manager that blocks one ring port in normal operation and opens it on a break.

**Netload classes** (I, II, III) define how much cyclic and acyclic traffic a device must tolerate on a port. Engineering tools use them to verify that a planned network does not overload a device. [Unverified] The class definitions and percentages depend on the PROFINET specification version.

[Unverified] CC-D, the security classes and the exact content of newer specification versions depend on the publication status of each PI document. Check the current PI specification before designing against them.

### Communication Channels and Real-Time Classes

```mermaid
flowchart TD
    PN["PROFINET IO traffic on one Ethernet wire"] --> NRT["NRT: TCP/UDP/IP, SNMP, HTTP, DCE/RPC acyclic"]
    PN --> RT["RT: cyclic IO and alarms, EtherType 0x8892, VLAN priority 6"]
    PN --> IRT["IRT: time-scheduled frames in the red interval"]
    RT --> RTC1["RT_CLASS_1: standard switching, priority queuing"]
    RT --> RTUDP["RT_CLASS_UDP: RT carried in UDP, routable"]
    IRT --> RTC2["RT_CLASS_2: scheduled transmit, address-based forwarding"]
    IRT --> RTC3["RT_CLASS_3: scheduled transmit and scheduled forwarding"]
```

| Class | Mechanism | Network requirement | Typical performance |
| --- | --- | --- | --- |
| **RT_CLASS_1** | Frames tagged with VLAN priority 6, forwarded by normal MAC learning and priority queuing | Any managed or unmanaged switch with priority queuing, PROFINET-aware switch recommended | Update time from 1 ms (some devices support 250 µs or 500 µs), jitter depends on traffic |
| **RT_CLASS_UDP** | RT payload sent inside UDP so it can be routed between subnets | IP routers | Higher latency and jitter, rarely used |
| **RT_CLASS_2** | Frames sent at planned times inside a reserved interval, forwarded by address like normal frames | IRT-capable devices and switches | Basis of the more flexible IRT mode [Unverified: naming varies by document] |
| **RT_CLASS_3** | Frames sent and forwarded according to a precomputed time schedule over a planned topology | IRT-capable devices and switches in a synchronized domain | Cycles 31.25 µs to 4 ms, jitter below 1 µs |

**Frame ID ranges** identify the type of a PROFINET frame in the two bytes after the EtherType. [Unverified] Verify the exact ranges against IEC 61158-6-10 for the version in use.

| FrameID range | Content |
| --- | --- |
| `0x0100` to `0x7FFF` | RT_CLASS_3 (IRT) cyclic frames |
| `0x8000` to `0xBFFF` | RT_CLASS_2 cyclic frames |
| `0xC000` to `0xFBFF` | RT_CLASS_1 cyclic frames |
| `0xFC01` / `0xFE01` | Alarm high priority / alarm low priority |
| `0xFEFC` to `0xFEFF` | DCP (Hello, Get/Set, Identify request, Identify response) |
| Other ranges | PTCP synchronization and delay measurement, MRP and other services |

**Port and EtherType reference**

| Item | Value |
| --- | --- |
| PROFINET EtherType | `0x8892` |
| LLDP EtherType / multicast | `0x88CC` / `01-80-C2-00-00-0E` |
| MRP EtherType | `0x88E3` |
| DCP Identify multicast MAC | `01-0E-CF-00-00-00` |
| UDP port for DCE/RPC (acyclic and connection set-up) | 34964 |
| UDP ports for RT_CLASS_UDP | 34962 (unicast), 34963 (multicast) |

### Device Model and Application Relationships

#### Device Model

A PROFINET IO device is modeled as a modular station:

- **API (Application Process Identifier):** a namespace for profile-specific data. API 0 is the default.
- **Slot:** a module position. Slot 0 holds the **Device Access Point (DAP)**, the module that represents the device's network interface.
- **Subslot:** a submodule inside a slot. The DAP's interface submodule uses subslot `0x8000`, and its ports use `0x8001` and following.
- **Submodule:** the smallest unit that carries input data, output data, or both, with its own identification number and diagnostics.

Each (API, slot, subslot) triple addresses data cyclically and acyclically.

#### Application and Communication Relationships

```mermaid
flowchart LR
    CTRL["IO Controller (PLC)"] ---|"AR"| DEV["IO Device"]
    subgraph AR_Contents["Inside one AR"]
        IOCR_OUT["Output IOCR: controller to device"]
        IOCR_IN["Input IOCR: device to controller"]
        ALCR["Alarm CR"]
        RECCR["Record data CR: acyclic read and write"]
    end
    CTRL --- AR_Contents
    AR_Contents --- DEV
```

An AR is described by blocks exchanged in the connect request:

| Block | Content |
| --- | --- |
| AR block | AR type, UUID, controller MAC, timeout |
| IOCR block | Direction, RT class, FrameID, data length, send clock factor, reduction ratio, phase, data hold factor, list of submodules in the frame |
| Alarm CR block | Alarm priorities, retry timing |
| Expected submodule block | The modules and submodules the controller expects in each slot, with identification numbers |
| Parameter server block | Optional, for parameter server use |

If the real device configuration differs from the expected configuration, the device reports the mismatch and rejects or marks the affected submodules.

#### IOPS and IOCS

Each submodule's data in a cyclic frame is followed by an **IOPS** (IO Provider Status) byte, which tells the receiver whether the sender considers this data valid. The opposite direction carries an **IOCS** (IO Consumer Status) byte, which tells the data's provider whether the consumer could use it.

| Bit | Meaning |
| --- | --- |
| 7 | Data state: `1` good, `0` bad |
| 6 to 5 | Instance that detected the problem (subslot, slot, device, controller) |
| Others | Reserved or extension |

`0x80` is the usual value for "good". A PLC program should evaluate the IOPS (and the device's diagnostic state) before trusting input values.

#### Device Description: GSDML

The GSDML file is an XML document that describes device identity, supported RT classes, supported timing, modules, submodules, I/O lengths and parameters. The engineering tool uses it to build the AR configuration. The following is an **abbreviated, illustrative** excerpt. Attributes depend on the GSDML schema version.

```xml
<DeviceIdentity VendorID="0x0000" DeviceID="0x0001">
  <VendorName Value="Example Automation"/>
</DeviceIdentity>

<DeviceAccessPointItem ID="DAP1" PhysicalSlots="0..16"
    ModuleIdentNumber="0x00000010" MinDeviceInterval="32"
    DNS_CompatibleName="ex-io" ImplementationType="EX-PN">
  <IOConfigData MaxInputLength="240" MaxOutputLength="240"/>
  <SystemDefinedSubmoduleList>
    <InterfaceSubmoduleItem ID="IDS_I" SubslotNumber="32768"
        SubmoduleIdentNumber="0x00000100"
        SupportedRT_Classes="RT_CLASS_1" SupportedProtocols="SNMP;LLDP">
      <ApplicationRelations NumberOfAR="1">
        <TimingProperties SendClock="32"
            ReductionRatio="1 2 4 8 16 32 64 128 256 512"/>
      </ApplicationRelations>
    </InterfaceSubmoduleItem>
  </SystemDefinedSubmoduleList>
</DeviceAccessPointItem>
```

Timing attributes are expressed in units of 31.25 µs. `MinDeviceInterval="32"` means the device's shortest supported update time is $32 \times 31.25\ \mu s = 1\ ms$. IRT-capable devices add IRT-specific properties in the same file.

### Network Discovery and Start-up

#### Device Identification and Addressing

Every PROFINET device has a **NameOfStation**, a DNS-style label such as `ex-io-1`. Rules (summary):

- Lowercase letters, digits, hyphen and dot.
- A label is at most 63 characters and the whole name at most 240.
- It must not look like an IP address and must be unique in the network.

The name, not the IP address, identifies a device in the controller's configuration. The IP address is assigned at start-up or by DHCP.

**DCP (Discovery and Configuration Protocol)** runs directly on Ethernet (no IP) and provides:

| DCP service | Purpose |
| --- | --- |
| Identify | Multicast request that returns name, MAC, IP, vendor and device ID of matching devices |
| Get / Set | Read or write name, IP address, mask, gateway, role |
| Hello | Device announces itself at power-up |
| Signal | Make a device blink its LED, for physical identification |
| Reset to factory | Return communication parameters to defaults |

DCP is not routable. Controllers use it to find a device by name and to assign its IP address when the device is configured that way.

**Topology-based replacement (CC-B):** each device reports its neighbors through LLDP. If a failed device is replaced by an unconfigured one, the controller can recognize the port and neighbor position, assign the stored name and IP address, and restart the AR without an engineering tool. This requires the topology to be engineered.

#### Start-up Sequence

```mermaid
sequenceDiagram
    participant C as IO Controller
    participant D as IO Device
    C->>D: DCP Identify (multicast, by NameOfStation)
    D-->>C: DCP Identify response (MAC, IP, device ID)
    C->>D: DCP Set (IP address, if not yet assigned)
    C->>D: DCE/RPC Connect (AR, IOCR, AlarmCR, expected submodules)
    D-->>C: Connect response (confirmed or per-submodule errors)
    C->>D: DCE/RPC Write (parameter records)
    C->>D: Control: Parameter End
    D-->>C: Response to Parameter End
    D->>C: Control: Application Ready (device is ready)
    C-->>D: Application Ready response
    loop every update time
        C->>D: Cyclic output frame (RT or IRT)
        D->>C: Cyclic input frame (RT or IRT)
    end
```

After the AR is established, the controller can read and write records, and the device can send alarms. If cyclic frames stop for longer than the data hold time, the AR is aborted and the device moves outputs to its configured safe state.

### Cyclic RT Communication

#### Frame Format

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 280" width="100%" role="img" aria-label="PROFINET RT cyclic frame layout (svg_diagram)">
<title>PROFINET RT Cyclic Frame Layout (svg_diagram)</title>
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">PROFINET RT Cyclic Frame Layout (svg_diagram)</text>
<rect x="20" y="50" width="80" height="50" fill="#1565c0" stroke="#0d47a1" />
<text x="60" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Dst MAC</text>
<text x="60" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">6 B</text>
<rect x="100" y="50" width="80" height="50" fill="#1565c0" stroke="#0d47a1" />
<text x="140" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Src MAC</text>
<text x="140" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">6 B</text>
<rect x="180" y="50" width="80" height="50" fill="#1565c0" stroke="#0d47a1" />
<text x="220" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">VLAN tag</text>
<text x="220" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">4 B, PCP 6</text>
<rect x="260" y="50" width="90" height="50" fill="#1565c0" stroke="#0d47a1" />
<text x="305" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">EtherType</text>
<text x="305" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">0x8892</text>
<rect x="350" y="50" width="80" height="50" fill="#2e7d32" stroke="#1b5e20" />
<text x="390" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">FrameID</text>
<text x="390" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">2 B</text>
<rect x="430" y="50" width="190" height="50" fill="#43a047" stroke="#1b5e20" />
<text x="525" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">IO data and IOPS/IOCS</text>
<text x="525" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">40 to 1440 B (padded)</text>
<rect x="620" y="50" width="100" height="50" fill="#ef6c00" stroke="#e65100" />
<text x="670" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">APDU status</text>
<text x="670" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">4 B</text>
<rect x="720" y="50" width="80" height="50" fill="#c62828" stroke="#8e0000" />
<text x="760" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">FCS</text>
<text x="760" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">4 B</text>
<path d="M20 110 v6 H350 v-6" fill="none" stroke="currentColor" />
<text x="185" y="132" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Ethernet header, 18 B</text>
<path d="M350 110 v6 H720 v-6" fill="none" stroke="currentColor" />
<text x="535" y="132" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">PROFINET RT payload: FrameID + data + APDU status</text>
<text x="20" y="168" font-size="13" font-weight="bold" font-family="sans-serif" fill="currentColor">APDU status (4 B)</text>
<rect x="20" y="180" width="160" height="44" fill="#ef6c00" stroke="#e65100" />
<text x="100" y="206" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Cycle Counter 2 B</text>
<rect x="180" y="180" width="200" height="44" fill="#f57c00" stroke="#e65100" />
<text x="280" y="206" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Data Status 1 B (typ. 0x35)</text>
<rect x="380" y="180" width="160" height="44" fill="#ef6c00" stroke="#e65100" />
<text x="460" y="206" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Transfer Status 1 B</text>
<text x="20" y="252" font-size="12" font-family="sans-serif" fill="currentColor">All multi-byte fields are big-endian. Cycle Counter ticks in units of 31.25 µs. Capture tools often strip the FCS.</text>
<text x="20" y="270" font-size="12" font-family="sans-serif" fill="currentColor">The wire size with preamble and inter-frame gap is 48 B plus the IO data length.</text>
</svg>

The on-wire size of an RT frame carrying $n$ bytes of IO data ($n \ge 40$, shorter data is padded) is:

$$N_{wire} = 48 + n$$

This is 26 bytes of preamble, MAC addresses, VLAN tag and EtherType, 2 bytes of FrameID, 4 bytes of APDU status, 4 bytes of FCS and 12 bytes of inter-frame gap.

**Data Status bits** (APDU status byte)

| Bit | Meaning |
| --- | --- |
| 0 | State: `1` primary, `0` backup (redundancy) |
| 1 | Redundancy indication |
| 2 | DataValid: `1` the data is valid |
| 4 | ProviderState: `1` provider is in Run, `0` in Stop |
| 5 | StationProblemIndicator: `1` normal, `0` problem (a diagnostic is pending) |
| 7 | Ignore |

`0x35` (bits 0, 2, 4 and 5 set) is the typical healthy value: primary, valid, running, no problem. A value of `0x15` indicates a pending station problem.

The **Cycle Counter** is a 16-bit counter that increments in units of 31.25 µs. A receiver uses it to detect lost, repeated or stale frames. It wraps every $65536 \times 31.25\ \mu s = 2.048\ s$.

#### Timing Parameters

| Parameter | Meaning |
| --- | --- |
| **Send Clock Factor (SCF)** | Basic cycle, $T_{sc} = SCF \times 31.25\ \mu s$ |
| **Reduction Ratio (RR)** | Update time is $RR$ times the send clock |
| **Phase** | In which of the $RR$ cycles the frame is sent, so that many devices are spread over time |
| **Data Hold Factor (DHF)** | Number of update times without a valid frame before the receiver declares a failure |

$$T_{sc} = SCF \times 31.25\ \mu s \qquad T_{upd} = T_{sc} \times RR \qquad T_{DH} = DHF \times T_{upd}$$

| SCF | Send clock |
| --- | --- |
| 1 | 31.25 µs |
| 2 | 62.5 µs |
| 4 | 125 µs |
| 8 | 250 µs |
| 16 | 500 µs |
| 32 | 1 ms |
| 64 | 2 ms |
| 128 | 4 ms |

**Example:** $SCF=32$ (1 ms), $RR=4$, $DHF=3$ gives $T_{upd}=4\ ms$ and $T_{DH}=12\ ms$. A device that receives no valid output frame for 12 ms aborts the AR and applies its safe outputs.

RT_CLASS_1 normally uses 1 ms as the send clock, with reduction ratios that are powers of two up to 512. [Unverified] The allowed send clocks and reduction ratios depend on the device and on the specification version. The GSDML file lists the values each device supports.

#### Provider-Consumer Model

Each IOCR is a **provider-consumer** relationship. The provider sends the frame at its update time without a request, and the consumer only checks it. There is no per-frame acknowledgement, so a lost frame is not retransmitted. Instead, the next update delivers fresh data, and a failure is declared only after the data hold time. This matches the demands of control, where the newest value is more useful than a late retransmission.

PROFINET also supports **multicast** IOCRs (one provider, several consumers) for features such as Shared Input and device-to-device communication. A **Shared Device** lets several controllers each own different submodules of one IO device.

#### Network Load Calculation

The cyclic load per direction on a controller port is:

$$U = \frac{1}{R}\sum_{i=1}^{N}\frac{8\,N_{wire,i}}{T_{upd,i}}$$

**Example:** 10 devices, each with 8 bytes of input and 8 bytes of output, 1 ms update time, 100 Mbit/s. Each frame is padded to 40 bytes of data, so $N_{wire}=88$ B, or 704 bits:

$$U = \frac{10 \times 704\ \text{bit}}{1\ \text{ms} \times 100\ \text{Mbit/s}} = \frac{7.04\ \text{Mbit/s}}{100\ \text{Mbit/s}} = 7.04\%$$

**Output:** the same network with 100 devices at 1 ms would carry 70.4%, which leaves little bandwidth for NRT traffic and increases queuing delay. Raising the reduction ratio to 8 (8 ms updates) gives 8.8%. Many design guidelines keep cyclic RT utilization well below the link rate, for example at or below 50%. [Unverified] Use the target given by the system vendor or by PI.

Frame padding matters: a device with 1 byte of data still produces an 88-byte frame, so many small devices are more expensive than the data volume suggests.

#### Latency and Jitter in RT

One-way latency across a line of $h$ switch hops, ignoring queuing, is approximately:

$$L \approx (h+1)\,t_{ser} + h\,t_{sw} + t_{cable}$$

where $t_{sw}$ is the switch forwarding delay (typically a few µs for store-and-forward switches at 100 Mbit/s) and $t_{cable} \approx 5\ ns$ per meter. For 10 hops with 88-byte frames and a 5 µs switch delay, $L \approx 11 \times 7.04 + 10 \times 5 \approx 127\ \mu s$ [Inference: the switch delay is an assumed value].

Queuing adds to this. RT_CLASS_1 provides priority but no isolation, so jitter grows with the amount and size of NRT traffic, the number of hops, and the number of simultaneous RT frames converging on one port. This is acceptable for update times of 1 ms or more. It is not acceptable for isochronous motion control.

#### RT over UDP

RT_CLASS_UDP wraps the RT payload in a UDP datagram on ports 34962 and 34963, so frames can pass routers. It is slower, jitter is higher, support is limited, and it is rarely used. Cyclic RT in standard installations stays within one layer-2 network.

### Acyclic Services, Alarms and Diagnostics

#### Record Data (Read and Write)

Parameters, configuration and diagnostic data are read and written acyclically using **DCE/RPC** (Remote Procedure Call) over UDP port 34964. A record is addressed by API, slot, subslot and a 16-bit **index**. Examples:

| Index | Content |
| --- | --- |
| `0xAFF0` | I&M0: vendor ID, order number, serial number, hardware and software revision |
| `0xAFF1` to `0xAFF3` | I&M1 to I&M3: tag function, tag location, installation date, descriptor |
| Vendor-specific ranges | Device parameters and calibration data |

I&M (Identification & Maintenance) records give plant-wide asset information in a uniform format.

#### Alarms

Alarms are event-driven messages sent from a device to its controller on the alarm CR (FrameIDs `0xFC01` high priority and `0xFE01` low priority). Each alarm is acknowledged by the controller, and the sender retries if no acknowledgement arrives. Main alarm types:

| Alarm | Meaning |
| --- | --- |
| Diagnosis / Diagnosis disappears | A channel error appeared or went away |
| Process | A process event, for example a limit exceeded |
| Pull / Plug | A module was removed or inserted |
| Plug wrong submodule | The inserted submodule does not match the configuration |
| Status | A device status changed |
| Update | Parameters were changed |
| Port data change, sync data changed and similar | Network and topology events |

#### Diagnostics

A device reports **channel diagnostics** with a channel number, error type and severity. The severity classes are **fault**, **maintenance demanded** and **maintenance required**. Diagnostics appear to the PLC as alarms, as the StationProblemIndicator bit in the cyclic data status, and as readable records.

**Example: typical PLC reaction to a device problem**

| Event | Detection in the program | Reaction |
| --- | --- | --- |
| Cable removed | Station failure alarm, AR aborted | Mark the device's data invalid, stop the affected section in a defined way |
| Module pulled | Pull alarm | Alarm, hold or substitute the values |
| Sensor wire break | Channel diagnosis | Mark the value bad, switch the loop to manual or a safe fallback |

### Performance Limits of RT

- Soft real-time only. Jitter and latency depend on topology, traffic and switch quality.
- No bandwidth guarantee and no bounded worst-case delay without engineering analysis.
- Useful update times start around 1 ms. Faster updates (250 or 500 µs) are possible with suitable devices and light load, but jitter then becomes a larger fraction of the cycle.
- Unmanaged congestion (broadcast storms, unknown-multicast flooding, large file transfers on the same network) can make RT frames late or lost.

RT is well suited to discrete I/O, remote I/O islands, drives with moderate dynamics, and instruments. When cycle times fall to a few hundred µs or when jitter must be below a few µs, IRT or a TSN-based class is used.

### Isochronous Real-Time (IRT)

#### Principle

IRT divides each send clock cycle into time intervals and assigns exclusive time to cyclic frames. Every IRT device knows when each frame is sent and when it passes through each switch, so cyclic frames never queue behind other traffic. Three ingredients are needed:

1. **A shared clock** with sub-microsecond accuracy, provided by PTCP.
2. **A time schedule** computed by the engineering tool from the planned topology, frame sizes and timing.
3. **Hardware support** in every device and switch of the IRT domain that sends and forwards frames at precise times.

Without these, a device cannot take part in IRT communication. Hardware typically uses a PROFINET ASIC or FPGA/PRU-based Ethernet subsystem (for example ERTEC, TPS-1, netX or Sitara PRU-ICSS families). [Unverified] Verify IRT support and feature level per silicon and firmware version.

#### Cycle Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 300" width="100%" role="img" aria-label="IRT send clock cycle intervals (svg_diagram)">
<title>IRT Send Clock Cycle, 250 µs (svg_diagram)</title>
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">IRT Send Clock Cycle, 250 µs (svg_diagram)</text>
<text x="100" y="52" font-size="13" font-weight="bold" font-family="sans-serif" fill="currentColor">With frame fragmentation (short guard interval)</text>
<rect x="100" y="60" width="252" height="50" fill="#c62828" stroke="#8e0000" />
<text x="226" y="90" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Red: IRT frames, 0 to 90 µs</text>
<rect x="352" y="60" width="408.8" height="50" fill="#2e7d32" stroke="#1b5e20" />
<text x="556.4" y="90" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Green: RT, UDP, NRT, 90 to 236 µs</text>
<rect x="760.8" y="60" width="39.2" height="50" fill="#ef6c00" stroke="#e65100" />
<text x="780.4" y="90" text-anchor="middle" font-size="10" font-family="sans-serif" fill="#ffffff">14 µs</text>
<text x="100" y="152" font-size="13" font-weight="bold" font-family="sans-serif" fill="currentColor">Without fragmentation (guard interval of a maximum-size frame)</text>
<rect x="100" y="160" width="252" height="50" fill="#c62828" stroke="#8e0000" />
<text x="226" y="190" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Red: IRT frames, 0 to 90 µs</text>
<rect x="352" y="160" width="100.8" height="50" fill="#2e7d32" stroke="#1b5e20" />
<text x="402.4" y="190" text-anchor="middle" font-size="10" font-family="sans-serif" fill="#ffffff">Green 36 µs</text>
<rect x="452.8" y="160" width="347.2" height="50" fill="#ef6c00" stroke="#e65100" />
<text x="626.4" y="190" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Guard: 124 µs</text>
<line x1="100" y1="226" x2="800" y2="226" stroke="currentColor" />
<line x1="100" y1="220" x2="100" y2="232" stroke="currentColor" />
<line x1="352" y1="220" x2="352" y2="232" stroke="currentColor" />
<line x1="452.8" y1="220" x2="452.8" y2="232" stroke="currentColor" />
<line x1="760.8" y1="220" x2="760.8" y2="232" stroke="currentColor" />
<line x1="800" y1="220" x2="800" y2="232" stroke="currentColor" />
<text x="100" y="248" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">0</text>
<text x="352" y="248" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">90</text>
<text x="452.8" y="248" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">126</text>
<text x="760.8" y="248" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">236</text>
<text x="800" y="248" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">250</text>
<text x="450" y="272" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Time within the send clock cycle (µs), 100 Mbit/s. The cycle repeats every 250 µs.</text>
<text x="450" y="290" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Guard interval: ports start a frame only if it finishes before the next red interval.</text>
</svg>

Within each send clock cycle:

| Interval | Content |
| --- | --- |
| **Red** | Reserved for IRT frames. Only scheduled frames are sent. |
| **Green** | Open interval for RT_CLASS_1, RT over UDP and NRT frames. |
| **Guard (orange/yellow in the standard's terminology)** | End of the cycle, just before the next red interval. A port starts a frame only if it will finish before red begins. |

[Unverified] The standard defines orange and yellow periods with specific roles that differ between documents. The behavior above is the functional effect: red is exclusive, green is open, and a guard band protects the start of red.

A port decides whether to start a frame at time $t$ with the rule:

$$t + t_{ser}(N_{frame}) \le t_{red,next}$$

**Frame fragmentation** splits a long non-real-time frame into fragments so the guard interval can shrink from one maximum-size frame to roughly one fragment. [Unverified] The fragment size and support depend on the device and specification version. Without fragmentation, the guard interval equals the transmission time of a maximum-size frame, $t_{ser}(1542) = 123.36\ \mu s$ at 100 Mbit/s.

#### Sizing the Red Interval

For a line topology with the controller at one end and $N$ devices, each full-duplex wire pair is independent, so each direction carries $N$ frames at the controller port:

$$T_{red} \ge \sum_{i=1}^{N} t_{ser}(N_{wire,i}) + t_{sync} + t_{margin}$$



$$T_{red} + T_{guard} + T_{green,min} \le T_{sc}$$

where $t_{sync}$ covers synchronization frames and $t_{margin}$ covers clock error and forwarding differences. The remaining time is green.

**Example: 250 µs send clock, 100 Mbit/s, controller plus 10 IRT devices in a line, 8 B in and 8 B out each**

1. Each frame is padded to 40 bytes of data: $N_{wire}=88$ B, $t_{ser}=7.04\ \mu s$.
2. Per direction: $10 \times 7.04 = 70.4\ \mu s$.
3. Add 19.6 µs for synchronization traffic and margin [Inference: assumed value]: $T_{red} = 90\ \mu s$.
4. With fragmentation, guard about 14 µs: green $= 250 - 90 - 14 = 146\ \mu s$, or 58.4% of the cycle.
5. Without fragmentation, guard 124 µs: green $= 250 - 90 - 124 = 36\ \mu s$, or 14.4% of the cycle.

**Output:** fragmentation returns about four times more bandwidth to RT and NRT traffic in this example. At a 31.25 µs send clock, the cycle cannot hold more than a few minimum-size frames plus guard, so such cycles are used only with very few devices or with Dynamic Frame Packing.

#### Time Synchronization: PTCP

**PTCP (Precision Transparent Clock Protocol)** is the PROFINET clock synchronization protocol. It follows the same idea as IEEE 1588 PTP (a master clock distributes time using timestamped messages), but it is specified inside PROFINET and runs directly on layer 2.

- A **sync master** sends synchronization frames at a configured interval. A common default is 30 ms, which is 960 times 31.25 µs. [Unverified] Verify for the device and tool used.
- A **follow-up** frame carries the precise transmit timestamp.
- Each device measures the **line delay** to its neighbor with a request-response exchange and adds line and bridge delays to a delay field as the frame passes. This makes every device a **transparent clock**.
- Several sync domains can coexist, and redundant sync masters are supported.

The line delay is computed as in a peer-to-peer delay measurement, with $t_1$ the request transmit time, $t_2$ its receive time, $t_3$ the response transmit time and $t_4$ its receive time:

$$d_{line} = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

A device's local time at the moment it processes a sync frame is:

$$T_{local} = T_{origin} + d_{accumulated}$$

where $d_{accumulated}$ is the sum of line and bridge delays along the path. [Inference: PTCP follows this transparent-clock principle, and field names and units follow the specification.]

PI specifies synchronization accuracy below 1 µs across a long line of devices. Schedule margins must exceed the worst-case clock error:

$$t_{margin} \ge \epsilon_{sync} + \epsilon_{jitter}$$

#### Scheduling, Domains and Topology

- **IRT domain:** all devices that take part in IRT share one sync domain and one IRT schedule. The engineering tool computes send offsets from the planned topology, frame sizes and cycle times. In IRT, each switch forwards scheduled frames using a time-driven table, not MAC-address learning.
- **Planned topology:** the tool knows which port connects to which. Devices check their neighbors with LLDP, and a mismatch (a swapped cable, a missing neighbor) raises a port data alarm and can disable IRT on that link.
- **Sync boundary:** a port can be configured so that synchronization frames do not cross it, separating sync domains or non-IRT parts.
- **Forwarding modes:** the specification allows forwarding frames at fixed delays after receipt (relative) or at scheduled instants (absolute). [Unverified] The GSDML attribute and supported modes depend on the device.
- **IRT variants:** engineering tools offer a topology-planned mode for the shortest cycles and a more flexible mode that is less sensitive to topology changes, at the cost of longer cycles. Names differ by vendor, for example "high performance" and "high flexibility". [Inference]

Mixed networks work as follows: IRT devices and standard RT devices can share one network, but only the green interval is available to non-IRT devices. A non-IRT switch inside an IRT line breaks the IRT path.

#### Dynamic Frame Packing and Other IRT Optimizations

**Dynamic Frame Packing (DFP)** applies to line topologies. The controller sends one aggregated frame through the line. Each device extracts its output data and the frame is shortened as it passes. In the opposite direction, each device inserts its input data into a growing frame. This avoids per-device frame overhead and minimum-size padding.

**Example (same 10 devices, 8 B in and 8 B out):** without DFP, 10 padded frames per direction take 70.4 µs. With DFP, about 100 bytes of aggregated data in one frame is $N_{wire}\approx 148$ B, so $t_{ser}\approx 11.84\ \mu s$, plus per-device element overhead. [Inference: element overhead is approximate] The red interval can therefore shrink by several times, which allows shorter cycles or more green bandwidth.

Other CC-C functions:

- **Fast Start-Up (FSU):** devices reconnect much faster (well under a second) using stored parameters. It is used in tool changers and applications with frequent device exchanges. [Unverified] Exact times depend on device and settings.
- **MRPD (Media Redundancy for Planned Duplication):** IRT frames are sent in both directions around a ring, so a cable break causes no outage (see Redundancy).

#### Isochronous Application Mode

IRT synchronizes the network. **Isochronous mode** also synchronizes the application: input sampling, program execution and output update happen at fixed instants relative to the network cycle.

| Quantity | Meaning |
| --- | --- |
| $T_{DC}$ | Data cycle, $T_{DC} = T_{sc} \times RR$ |
| $T_I$ | Time at which a device samples its inputs, relative to the cycle start |
| $T_O$ | Time at which a device applies its outputs, relative to the cycle start |

The outputs must reach the device before they are applied, and inputs must be sampled early enough to be sent in the same cycle's frame:

$$T_{O,min} \approx t_{arrival,max} + t_{out,proc}$$

where $t_{arrival,max}$ is the latest arrival time of the output frame at any isochronous device and $t_{out,proc}$ is the device's output processing time. [Inference: the exact formula and constants are defined by the device and tool.] The controller's isochronous task must also finish before the transmit time of the next output frame. Engineering tools calculate $T_I$ and $T_O$ values and check them against device limits, with the result that a drive, a sensor and an encoder in different places sample and act at the same instant.

### Redundancy

| Mechanism | Principle | Recovery |
| --- | --- | --- |
| **MRP** (ring) | One MRP manager blocks one ring port and sends test frames (EtherType `0x88E3`). On a break it opens the blocked port. | Profile-dependent, commonly 200 ms, faster profiles (30 ms, 10 ms) need hardware support |
| **MRPD** (IRT ring) | IRT frames are duplicated and sent in both directions of a planned ring. The receiver discards the second copy. | No interruption in case of a single break |
| **System redundancy** | Redundant controllers each hold an AR to the device. Data Status bits mark the primary. | Depends on model (names S2, R1, R2) [Unverified: see the PI redundancy guideline] |

For MRP, the device must survive the reconfiguration time without aborting its AR. The data hold time must exceed the recovery time:

$$DHF \times T_{upd} > T_{recovery}$$

**Example:** a 1 ms update time and a 200 ms MRP recovery need $DHF \ge 201$. An engineer would typically choose 300 or more, so the AR survives. If the data hold time is shorter, the device falls into a safe state during a ring break even though the ring works as designed.

### Comparison: RT, IRT and TSN-Based PROFINET

**Time-Sensitive Networking (TSN)** is a family of IEEE 802.1 standards that adds deterministic delivery to standard Ethernet: synchronized time (IEEE 802.1AS), time-aware shaping with scheduled gates (IEEE 802.1Qbv), frame preemption (IEEE 802.1Qbu with IEEE 802.3br) and redundancy by frame duplication (IEEE 802.1CB). PROFINET CC-D maps PROFINET real-time traffic onto these standard mechanisms.

| Aspect | RT (RT_CLASS_1) | IRT (RT_CLASS_3) | PROFINET over TSN (CC-D) |
| --- | --- | --- | --- |
| Typical cycle | 1 ms and above | 31.25 µs to 4 ms | Application-dependent, in the IRT range [Unverified] |
| Jitter | Depends on load, tens to hundreds of µs | Below 1 µs | Bounded by the schedule |
| Time sync | Not required | PTCP, required | IEEE 802.1AS |
| Scheduling | None, priority only | PROFINET-specific time schedule | IEEE 802.1Qbv gate schedule |
| Hardware | Standard Ethernet | IRT-capable ASIC or FPGA in every device and switch | TSN-capable silicon and switches |
| Topology awareness | None | Planned topology required | Configuration through network configuration entities [Unverified] |
| Mixed traffic | Shares priority queues | Red, green and guard intervals | Gates and optional preemption |
| Typical use | Discrete and process I/O | Motion control, high-speed machines | Converged networks, future-oriented designs |

```mermaid
flowchart TD
    A["Application requirement"] --> B{"Cycle time at or above 1 ms, jitter in the tens of µs acceptable?"}
    B -- Yes --> RT["PROFINET RT (CC-A or CC-B)"]
    B -- No --> C{"Cycle time below 1 ms, jitter below a few µs, planned topology acceptable?"}
    C -- Yes --> IRT["PROFINET IRT (CC-C)"]
    C -- No --> D{"Converged network with TSN infrastructure available?"}
    D -- Yes --> TSN["PROFINET over TSN (CC-D)"]
    D -- No --> IRT
```

### Engineering Workflow

1. **Import GSDML files** for all devices into the engineering tool's hardware catalog.
2. **Create the IO controller and its PROFINET interface.** Set the device name, IP address and subnet.
3. **Add IO devices and modules.** The slot order must match the physical device.
4. **Assign device names.** Use DCP, or let the controller name devices by topology when the topology is engineered (CC-B).
5. **Configure timing.** For RT, choose the send clock, reduction ratio, phase and data hold factor. For IRT, set up a sync domain with a sync master, set the IRT cycle, and define the topology (port interconnections).
6. **Map I/O addresses** into the process image.
7. **Compile and let the tool check** the netload, the IRT schedule and topology consistency.
8. **Download** to the controller and verify that all devices reach data exchange.
9. **Verify safe-state behavior** by removing cables and powering off devices.

### Code Examples

**Example: parse a PROFINET RT frame (Python, standard library only)**

```python
import struct

def parse_pn_rt(frame: bytes) -> dict:
    dst, src = frame[0:6], frame[6:12]
    off = 12
    ethertype = struct.unpack(">H", frame[off:off + 2])[0]
    pcp = vid = None
    if ethertype == 0x8100:                      # 802.1Q tag present
        tci, ethertype = struct.unpack(">HH", frame[14:18])
        pcp, vid, off = tci >> 13, tci & 0x0FFF, 18
    else:
        off = 14
    if ethertype != 0x8892:
        raise ValueError("not a PROFINET frame")
    frame_id = struct.unpack(">H", frame[off:off + 2])[0]
    payload = frame[off + 2:]                    # assumes the FCS was stripped
    io_data, apdu = payload[:-4], payload[-4:]
    cycle, data_status, transfer = struct.unpack(">HBB", apdu)
    if 0xC000 <= frame_id <= 0xFBFF:
        rt_class = "RT_CLASS_1"
    elif 0x8000 <= frame_id <= 0xBFFF:
        rt_class = "RT_CLASS_2"
    elif 0x0100 <= frame_id <= 0x7FFF:
        rt_class = "RT_CLASS_3"
    else:
        rt_class = "other"
    return {
        "dst": dst.hex(":"), "src": src.hex(":"), "pcp": pcp, "vid": vid,
        "frame_id": hex(frame_id), "rt_class": rt_class,
        "cycle_counter": cycle, "cycle_time_us": cycle * 31.25,
        "data_valid": bool(data_status & 0x04),
        "run": bool(data_status & 0x10),
        "no_station_problem": bool(data_status & 0x20),
        "io_len": len(io_data),
    }

frame = (bytes.fromhex("001122334455") + bytes.fromhex("aabbccddeeff") +
         bytes.fromhex("8100c000") + bytes.fromhex("8892") +
         bytes.fromhex("c001") + bytes(40) + bytes.fromhex("1f400035") + b"")
frame = frame[:-0] if False else frame           # FCS omitted, as in many captures
print(parse_pn_rt(frame))
# cycle_counter 0x1F40 = 8000 -> 250000 us, data_valid/run/no_station_problem True
```

The cycle counter is stored in units of 31.25 µs, so a value of 8000 corresponds to 250 ms of counter time. Whether the frame is "late" is judged by comparing consecutive counters with the configured update time.

**Example: RT load and IRT red interval calculator (Python)**

```python
def wire_bytes(io_bytes: int) -> int:
    """On-wire size of an RT/IRT frame; data is padded to 40 bytes."""
    return 48 + max(io_bytes, 40)

def t_ser_us(n_bytes: int, rate_bps: float = 100e6) -> float:
    return n_bytes * 8 / rate_bps * 1e6

def rt_load(devices, rate_bps=100e6):
    """devices: list of (out_bytes, in_bytes, update_time_s).
    Returns (controller TX load, controller RX load) as fractions."""
    tx = sum(wire_bytes(o) * 8 / t for o, i, t in devices)
    rx = sum(wire_bytes(i) * 8 / t for o, i, t in devices)
    return tx / rate_bps, rx / rate_bps

def irt_red_us(devices, extra_us=0.0, rate_bps=100e6):
    """Line topology, controller at one end, no DFP."""
    tx = sum(t_ser_us(wire_bytes(o), rate_bps) for o, i, t in devices)
    rx = sum(t_ser_us(wire_bytes(i), rate_bps) for o, i, t in devices)
    return max(tx, rx) + extra_us

devs = [(8, 8, 1e-3)] * 10
print(rt_load(devs))                    # (0.0704, 0.0704)
print(irt_red_us(devs))                 # 70.4
print(irt_red_us(devs, extra_us=19.6))  # 90.0
```

**Example: device-side data exchange (C, open-source p-net stack, illustrative)**

```c
/* Function names follow the open-source p-net stack. Signatures differ between
   versions, so check the installed headers before use. */
pnet_t *net = pnet_init(&cfg);              /* cfg: station name, I&M data, callbacks */

for (;;) {
    pnet_handle_periodic(net);              /* run the stack, called at the tick period */

    /* provide inputs to the controller */
    pnet_input_set_data_and_iops(net, API, slot, subslot,
                                 in_buf, in_len, PNET_IOXS_GOOD);

    /* fetch outputs written by the controller */
    bool new_data;
    uint8_t iops;
    uint16_t len = sizeof(out_buf);
    pnet_output_get_data_and_iops(net, API, slot, subslot,
                                  &new_data, out_buf, &len, &iops);
    if (new_data && iops == PNET_IOXS_GOOD) {
        apply_outputs(out_buf, len);
    }
    sleep_until_next_tick();
}
```

Open-source device stacks of this kind implement RT_CLASS_1 on standard hardware. IRT requires dedicated hardware support and a vendor stack.

**Example: Wireshark and capture usage**

```text
# capture filter (BPF): only PROFINET frames
ether proto 0x8892

# Wireshark display filters (protocol names can vary by version)
eth.type == 0x8892          all PROFINET frames
pn_rt                       cyclic RT frames and alarms
pn_dcp                      discovery and configuration
pn_io                       DCE/RPC connect, read, write, control
pn_ptcp                     synchronization and delay measurement
lldp                        neighbor information
```

### PLC Integration

Implementation differs by platform, so use the controller's own documentation for exact names. Typical controller-side features:

- **Hardware configuration:** the PLC's PROFINET interface appears as an IO controller in the engineering tool. Device I/O is mapped into the process image like local I/O.
- **Asynchronous exchange:** cyclic frames are exchanged independently of the program scan. For consistent related values, copy the data once per scan into working variables. Data larger than the CPU's consistent-access width may need special instructions or consistency settings in the module configuration.
- **Diagnostics:** most controllers provide organization blocks or interrupts for station failure, module pull and plug, and diagnosis alarms. The program should react in a defined way.
- **Isochronous mode (IRT):** some controllers offer a synchronous-cycle task that runs once per network cycle, locked to the IRT cycle, for example Siemens OB 61 to OB 64 and the Servo OB in the S7-1500 family. [Version-dependent]
- **Substitute values:** configure what the device does with outputs on AR loss (hold last value, zero, or substitute value) per module.

**Example: reaction logic for a station failure (generic structured text, vendor-neutral pseudocode)**

```iecst
(* Function and variable names are illustrative *)
IF stationFailure[dev] THEN
    devData[dev].valid := FALSE;           (* never use stale inputs *)
    IF devCritical[dev] THEN
        machineState := SAFE_STOP;         (* controlled stop of the affected section *)
    END_IF;
    alarmLog(dev, 'Station failure');
END_IF;
```

### Installation and Network Design

**Cabling and connectors**

- Copper Ethernet (100BASE-TX): maximum 100 m per segment, shielded cable with 100 Ω impedance.
- PROFINET cable types: A (fixed installation), B (flexible), C (continuously moving).
- Connectors: RJ45 for IP20 enclosures, M12 D-coded for IP65/67 field devices, push-pull variants for rugged environments.
- Fiber (multimode, single-mode, POF/HCS) is used for long distances, high EMC exposure and electrical isolation.

**Topology**

- **Line:** the most common in machines. Cabling is short and IRT forwarding is simple. Many devices have an integrated two-port switch. A line breaks if a device in the middle fails or loses power.
- **Star:** uses switches, with good fault isolation and no dependency between devices.
- **Ring:** uses MRP for redundancy, or MRPD in an IRT domain.
- **Tree and mixed topologies:** combinations are common in plant networks.

**Switches.** Use switches that support VLAN priority, LLDP and SNMP. In IRT domains they must be IRT-capable. Standard IT switches without priority queuing, with large buffers, or with energy-saving features such as Energy Efficient Ethernet can add delay and jitter. Disable such features on PROFINET ports where they affect timing. [Unverified] Check the vendor's recommendation.

**Design guidelines**

1. Calculate the cyclic load per link and keep headroom (see the load formula).
2. Limit line depth (hops) so worst-case RT latency and jitter fit the update time. [Inference] There is no single universal limit.
3. Separate PROFINET from office traffic with VLANs or dedicated switch ports where possible.
4. Prevent broadcast and unknown-multicast storms (storm control, IGMP snooping where multicast IOCRs are used).
5. Set the data hold factor with margin for retries, ring recovery and brief interruptions.
6. Use fixed link settings that match the engineered port properties (typically 100 Mbit/s full duplex). Autonegotiation behavior depends on the device profile and engineering settings.
7. Document topology, names and IP addresses so that device replacement is repeatable.

### Commissioning and Troubleshooting

#### Commissioning Checklist

1. Verify cabling, shielding and grounding, and test links for continuity and quality.
2. Assign unique device names and IP addresses, and confirm them with a network scan.
3. Check LLDP neighbor information against the planned topology.
4. Download the configuration and confirm that every device reaches data exchange without diagnostics.
5. For IRT: confirm that the sync master is elected, that all devices are synchronized, and that no port data or sync alarm is active.
6. Measure the actual update time and jitter of critical frames (cycle counter or capture timestamps).
7. Test failure behavior: remove a cable, power off a device, switch the controller to Stop, and break a ring link if MRP is used.

#### Troubleshooting Table

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Device not found in a scan | Wrong subnet or VLAN, multicast blocked, device not powered or wrong cable | DCP reachability, switch multicast filtering, link LEDs |
| Controller cannot connect (name error) | Name mismatch, duplicate names, bad name format | NameOfStation in the device and in the project, DCP Identify results |
| Module mismatch, plug-wrong-submodule alarm | GSDML version or module layout differs from the physical device | Expected and real submodule identification numbers, slot order |
| Random AR aborts under load | Data hold time too short, congestion, bursts of NRT traffic, EMC problems | Data hold factor, netload, switch queues, cable and shield quality |
| AR aborts when a ring link is cut | Data hold time shorter than ring recovery time | Compare $DHF \times T_{upd}$ with MRP recovery time |
| High jitter on RT frames | Large NRT frames, many hops, unknown-multicast flooding, non-prioritizing switch | Capture timestamps, QoS and priority settings, storm control |
| IRT devices do not synchronize | No sync master, wrong sync domain, non-IRT switch in path, sync boundary misconfigured | PTCP status, domain settings, device and switch IRT support |
| Port data check / topology alarm | Cables swapped or neighbors differ from the plan | LLDP neighbor list against the engineered topology |
| IRT cycle will not start | Schedule does not fit (red interval too long for the cycle) | Tool schedule report, frame sizes, number of devices, DFP option |
| Device renamed or reset unexpectedly | DCP Set or Reset by another station | DCP traffic in a capture, access control on the network |
| New device is not restored automatically | Topology not engineered, LLDP disabled, device not at factory defaults | Topology configuration, device default state |

**Tools:** protocol analyzers with PROFINET decoding, free or vendor diagnostic tools that scan topology and names (for example vendor commissioning utilities), switch counters and port mirroring, oscilloscopes or dedicated network analyzers for signal quality, and the diagnostic views of the engineering tool.

### Security Considerations

PROFINET RT and IRT were designed for closed, trusted networks. Cyclic RT frames and DCP are unauthenticated and unencrypted layer-2 protocols. A station on the same network segment can read cyclic data, change a device's name or IP address with DCP, or reset it to factory defaults.

Mitigations:

- Segment the network and protect it with firewalls, following the IEC 62443 zone and conduit model. PROFINET RT is not routable, so it stays within a layer-2 domain, and gateways and routers form the boundary.
- Disable unused switch ports and use port security or 802.1X where supported.
- Restrict engineering access. Use authentication on controllers, web servers and management interfaces, and change default SNMP community strings or use SNMPv3.
- Many devices offer a setting to block DCP write access once commissioned. [Unverified] Availability depends on the device.
- Monitor for unexpected devices, changed names or addresses, and abnormal DCP traffic.
- PI defines PROFINET security classes (1 to 3) with increasing protection. [Unverified] The scope of each class and device support depend on the specification version.

### Limitations and Design Trade-offs

- **RT is soft real-time.** Its timing depends on traffic and topology, and there are no guaranteed bounds without analysis.
- **IRT needs special hardware** in every device and switch of the domain, a planned topology and an engineering tool that computes the schedule. This reduces flexibility and increases cost.
- **Topology dependence of IRT.** Changing the topology generally requires a new schedule and a download.
- **Padding overhead.** Small devices still produce 88-byte frames, so the cyclic load scales with the device count more than the data volume.
- **Layer-2 only.** Cyclic RT is not routable (except RT over UDP), which limits the physical and logical size of one real-time domain.
- **No built-in security.** Network design must provide it.
- **Interoperability and feature support.** Device and tool support for CC-B, CC-C features, DFP, FSU, MRPD and CC-D differs between vendors. Test with the actual devices.
- **Figures** for cycle times, jitter, recovery times and device counts depend on hardware, firmware, topology and configuration, and should be confirmed by calculation in the engineering tool and by measurement.

**Key Points**

- PROFINET IO carries NRT, RT and IRT traffic on the same Ethernet. RT and IRT frames use EtherType `0x8892` and bypass the IP stack.
- RT (RT_CLASS_1) uses VLAN priority 6 and standard switching, with update times from about 1 ms and jitter that depends on network load. IRT (RT_CLASS_3) uses synchronized clocks and a precomputed schedule, with cycles from 31.25 µs and jitter below 1 µs.
- Conformance classes CC-A, CC-B, CC-C and CC-D bundle feature sets: basic RT, network diagnostics and topology, IRT and synchronization, and TSN.
- Devices are identified by NameOfStation, discovered and addressed with DCP, and connected through an Application Relationship that contains IOCRs, an alarm CR and acyclic record data.
- Timing is set by send clock factor, reduction ratio, phase and data hold factor: $T_{upd} = SCF \times 31.25\ \mu s \times RR$ and $T_{DH} = DHF \times T_{upd}$.
- Each device's cyclic data is accompanied by IOPS/IOCS status, and each frame carries a cycle counter and data status byte (typically `0x35`).
- RT network load grows with the number of padded minimum-size frames, so calculate $U$ per link and keep headroom.
- IRT splits each cycle into a red interval for scheduled frames, a green interval for everything else, and a guard interval. Fragmentation and Dynamic Frame Packing increase the usable bandwidth.
- PTCP provides sub-microsecond synchronization through sync, follow-up and delay messages, and every IRT device acts as a transparent clock.
- MRP gives ring redundancy with recovery times that the data hold time must exceed. MRPD gives bumpless ring redundancy in IRT.
- PROFINET relies on network-level security (segmentation, access control, DCP protection) because RT and DCP carry no authentication.

**Conclusion**

PROFINET RT and IRT let a PLC system use one Ethernet infrastructure for I/O, drives, diagnostics and IT traffic. RT covers most factory and process I/O with simple, standard network components and update times of a millisecond or more. IRT adds hardware-scheduled, synchronized communication for motion control and other applications that need cycle times in the hundreds or tens of microseconds with very low jitter. Successful designs choose the class by cycle-time and jitter requirements, calculate network load and schedule feasibility, set data hold times to match recovery behavior, engineer and document the topology, and protect the network with segmentation and access control.

**Related Topics**

- PROFINET Conformance Class D and PROFINET over TSN
- Time-Sensitive Networking mechanisms (IEEE 802.1AS, 802.1Qbv, 802.1Qbu, 802.1CB)
- IEEE 1588 PTP and clock synchronization accuracy analysis
- PROFINET system redundancy models (S2, R1, R2) and controller redundancy
- Media Redundancy Protocol (MRP) and MRPD ring design
- PROFIsafe over PROFINET and functional safety communication
- PROFIdrive telegrams and isochronous drive control over PROFINET
- GSDML authoring and PROFINET device stack development
- DCP, LLDP and SNMP for PROFINET network management
- PROFINET network load calculation and netload classes
- PROFINET security classes and IEC 62443 for PROFINET networks
- PROFINET diagnostics with protocol analyzers and topology tools
- Comparison of industrial Ethernet protocols (EtherNet/IP, EtherCAT, POWERLINK, CC-Link IE)