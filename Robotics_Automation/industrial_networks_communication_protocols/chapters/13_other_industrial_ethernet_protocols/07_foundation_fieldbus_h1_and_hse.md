## Foundation Fieldbus H1 and HSE


### Overview

FOUNDATION Fieldbus (FF) is a digital, bidirectional, multi-drop communication system for process automation. It was developed by the Fieldbus Foundation, which merged with the HART Communication Foundation in 2015 to form FieldComm Group. Its distinguishing feature is that control functions can execute inside field devices (control in the field). Devices publish and subscribe to process variables on a deterministic, scheduled bus.

FF defines two communication levels:

- **H1**: a 31.25 kbit/s, bus-powered, intrinsically-safe-capable link between field devices (transmitters, valve positioners, analyzers) and a host or linking device.
- **HSE (High Speed Ethernet)**: a 100 Mbit/s (and faster) backbone built on standard Ethernet, TCP/UDP and IP. It connects H1 segments (through Linking Devices), controllers, hosts, and native Ethernet field devices.

An earlier 1 and 2.5 Mbit/s "H2" level was defined in the original specifications but was superseded by HSE.

**Standards mapping**

| Element | Standard / Designation |
| --- | --- |
| H1 physical layer | IEC 61158-2 (Type 1), FF profile FF-816 |
| H1 data link / application layers | IEC 61158 Parts 3, 4, 5, 6 (Type 1) |
| HSE | IEC 61158 (Type 5) |
| Communication profile families | IEC 61784-1 CPF 1; IEC 61784-2 CP 1/1 (H1), CP 1/2 (HSE) |
| Device description language | EDDL (IEC 61804-3); FDI (IEC 62769) as successor technology |

**Key Points**

- H1 uses Manchester-encoded, voltage-mode signalling at 31.25 kbit/s over a shielded twisted pair, and it can power devices through the same pair.
- Bus access on H1 is centrally scheduled by a Link Active Scheduler (LAS), so scheduled traffic is deterministic.
- Only three OSI layers (1, 2, 7) are implemented, plus a User Layer (layer 8) containing standardized function blocks.
- HSE does not use a LAS. It relies on switched Ethernet and IP services, and Linking Devices bridge H1 segments onto it.
- Interoperability comes from standardized blocks and Device Descriptions (DD), not just the wire protocol.

[Behavioral details below can vary by vendor, firmware, and specification revision; verify against the current FieldComm Group specifications and product documentation.]

---

### Protocol Architecture

FF omits OSI layers 3 to 6 on H1, since a single segment needs no routing or session/presentation functions. The Fieldbus Access Sublayer (FAS) and Fieldbus Message Specification (FMS) together form the application layer. System Management (SM) and Network Management (NM) run alongside the stack.

```mermaid
flowchart TD
    UL["User Layer: Resource, Transducer, Function Blocks, Device Description"]
    AL["Application Layer: FMS + FAS"]
    DLL["Data Link Layer: LAS, Token Passing, CD/DT, Live List"]
    PHL["Physical Layer: IEC 61158-2, 31.25 kbit/s, Manchester"]
    SM["System Management + Network Management"]
    UL --> AL
    AL --> DLL
    DLL --> PHL
    SM -.-> AL
    SM -.-> DLL
```

| Layer | H1 Role |
| --- | --- |
| User Layer | Blocks (resource, transducer, function), Device Description, alerts and trends |
| FMS | Object-dictionary services: Read, Write, Information Report, Get OD, Event Notification, Download/Upload |
| FAS | Maps FMS to the DLL through Virtual Communication Relationships (VCRs) |
| DLL | LAS scheduling, token passing, addressing, frame check |
| PhL | Encoding, medium attachment, power, intrinsic safety |

---

### H1 Physical Layer

#### Signalling

- **Data rate**: 31.25 kbit/s, giving a bit time of $32\,\mu s$.
- **Encoding**: Manchester biphase-L. Each bit has a mid-bit transition, so the signal is self-clocking and has no DC component. That lets a communication signal ride on the DC supply.
- **Mode**: voltage mode, with each transmitter modulating about 20 mA peak-to-peak onto the network.
- **Signal level**: the transmitter produces roughly 0.75 to 1.0 V peak-to-peak across the terminated segment. Receivers must accept 0.15 to 1.0 V peak-to-peak.

The transmit amplitude follows from the doubly terminated load. Two $100\,\Omega$ terminators in parallel present:

$$R_{eq} = 100\,\Omega \parallel 100\,\Omega = 50\,\Omega$$



$$V_{pp} = I_{pp} \times R_{eq} = 20\,mA \times 50\,\Omega = 1.0\,V$$

#### Frame Structure

```text
| Preamble | Start Delim | DLPDU Header | DLSDU (FAS/FMS PDU) | FCS (16-bit) | End Delim |
| 1-8 B    | 1 B         | type/address | payload (frame <= 256 B) | 2 B     | 1 B       |
```

The start and end delimiters contain non-data symbols (N+ and N-). These are deliberate Manchester code violations, so a receiver can never mistake them for data and can find the frame boundaries unambiguously.

#### Cable Types

| Type | Construction | Approx. Max Length | Loop R (per km) | Attenuation @ 39 kHz |
| --- | --- | --- | --- | --- |
| A | Single twisted pair, shielded, 18 AWG | 1900 m | 44 Ω (22 Ω per conductor) | 3 dB/km |
| B | Multi-pair, overall shield, 22 AWG | 1200 m | 112 Ω | 5 dB/km |
| C | Multi-pair, unshielded, 26 AWG | 400 m | 264 Ω | 8 dB/km |
| D | Multi-core, overall shield, no twist, 16 AWG | 200 m | 40 Ω | 8 dB/km |

Type A cable is the recommended type for new installations. Nominal characteristic impedance is $100\,\Omega \pm 20\%$ at 31.25 kHz.

#### Segment Rules

- Maximum segment length (trunk plus all spurs) is 1900 m for Type A.
- Up to four repeaters can extend a network to five segments (about 9500 m).
- Up to 32 devices can be addressed per segment. Bus-powered non-hazardous segments are typically populated with 12 to 16 devices, and intrinsically safe segments with fewer.
- Exactly two terminators are needed per segment, one at each end of the trunk. Each is a $100\,\Omega$ resistor in series with a $1\,\mu F$ capacitor. The capacitor blocks DC, so the supply is not loaded.

**Maximum spur length by number of devices on the segment**

| Devices on Segment | Max Spur Length |
| --- | --- |
| 1 to 12 | 120 m |
| 13 to 14 | 90 m |
| 15 to 18 | 60 m |
| 19 to 24 | 30 m |
| 25 to 32 | 1 m |

#### Topologies

- **Bus with spurs**: a trunk with device spurs, usually via junction boxes.
- **Tree (chicken-foot)**: a trunk to a junction box with multiple spurs.
- **Point-to-point**: one device on one segment.
- **Daisy-chain**: devices in series along the trunk.
- **Combinations**: mixed topologies, provided the segment length and spur rules are met.

#### Power

H1 devices are powered through a Fieldbus Power Supply (FBPS), a power conditioner with high output impedance. The impedance keeps the supply from shorting the communication signal in the 7.8 to 39 kHz band. Devices operate from about 9 to 32 VDC.

**Voltage drop check (worst case, all device current drawn at far end)**

$$V_{end} = V_{supply} - I_{total} \times R'_{loop} \times L_{trunk}$$

Example with $V_{supply}=24\,V$, $I_{total}=200\,mA$, $R'_{loop}=44\,\Omega/km$, and $L_{trunk}=0.8\,km$:

$$V_{end} = 24 - 0.200 \times 44 \times 0.8 = 16.96\,V$$

This exceeds the 9 V device minimum, leaving about 7.96 V of margin.

**Example**

```python
R_LOOP_OHM_PER_KM = 44.0   # Type A cable, both conductors
V_DEVICE_MIN = 9.0         # minimum device terminal voltage

def segment_check(v_supply, trunk_km, currents_ma, i_supply_max_ma=350.0):
    i_total_a = sum(currents_ma) / 1000.0
    v_drop = i_total_a * R_LOOP_OHM_PER_KM * trunk_km
    v_far_end = v_supply - v_drop
    return {
        "devices": len(currents_ma),
        "i_total_mA": round(i_total_a * 1000, 1),
        "v_drop_V": round(v_drop, 2),
        "v_far_end_V": round(v_far_end, 2),
        "margin_V": round(v_far_end - V_DEVICE_MIN, 2),
        "current_ok": i_total_a * 1000 <= i_supply_max_ma,
        "voltage_ok": v_far_end >= V_DEVICE_MIN,
    }

currents = [15] * 8 + [18] * 2 + [22] * 2
print(segment_check(24.0, 0.8, currents))
```

**Output**

```text
{'devices': 12, 'i_total_mA': 200.0, 'v_drop_V': 7.04, 'v_far_end_V': 16.96, 'margin_V': 7.96, 'current_ok': True, 'voltage_ok': True}
```

#### Intrinsic Safety

H1 supports installation in hazardous areas through the following approaches:

- **Entity concept**: each device and barrier is certified with parameters ($U_i, I_i, P_i, C_i, L_i$ against $U_o, I_o, P_o, C_o, L_o$), and the installer verifies compatibility for every combination.
- **FISCO (Fieldbus Intrinsically Safe Concept)**: certified apparatus and cable are assessed against a fixed, conservative model, avoiding per-device parameter calculations. Total cable length is limited (typically 1000 m for trunk plus spurs, with spur length limited), and the segment supply is limited in voltage and current according to gas group.
- **FNICO**: the non-incendive counterpart for Zone 2 / Division 2 areas.
- **High-energy trunk with intrinsically safe spurs**: an Ex e (increased safety) trunk feeds field barriers or segment protectors, each providing intrinsically safe spur outputs with short-circuit limiting. This allows more devices per segment than a fully intrinsically safe trunk.

The number of devices on an intrinsically safe segment is limited by the current budget of the certified supply.

---

### H1 Data Link Layer

#### Node Roles

| Role | Description |
| --- | --- |
| Basic device | Communicates when polled or scheduled; cannot become LAS |
| Link Master (LM) | Capable of becoming the LAS if the current LAS fails |
| LAS | The single Link Master currently controlling bus access |
| Bridge | Connects two or more links (in practice, a Linking Device) |

#### Node Addressing

| Range (hex) | Range (decimal) | Use |
| --- | --- | --- |
| 0x00 to 0x0F | 0 to 15 | Reserved |
| 0x10 to 0xF7 | 16 to 247 | Permanent addresses (Link Masters conventionally use the lower part) |
| 0xF8 to 0xFB | 248 to 251 | Default/temporary addresses for devices with no assigned address |
| 0xFC to 0xFF | 252 to 255 | Visitor addresses (e.g., portable configurators) |

The LAS polls only the range not expected to hold devices (bounded by the DLL parameters "first unpolled node" and "number of unpolled nodes"). Configuring these to cover only the addresses in use shortens the time spent probing empty addresses.

#### Key Data Link PDUs

| PDU | Name | Function |
| --- | --- | --- |
| CD | Compel Data | LAS commands a publisher to transmit its buffered data (scheduled traffic) |
| DT | Data Transfer | Carries data from the publisher, received by all subscribers |
| PT | Pass Token | LAS grants a node permission to transmit (unscheduled traffic) |
| RT | Return Token | Node returns the token to the LAS |
| PN | Probe Node | LAS asks whether a specific address holds a device |
| PR | Probe Response | Device answers a probe, joining the live list |
| TD | Time Distribution | LAS broadcasts data-link time for synchronization |
| CL / TL | Claim LAS / Transfer LAS | Mechanisms for LAS handover and takeover |
| Idle | Idle | Sent by the LAS when nothing else is scheduled |

#### Scheduled and Unscheduled Traffic

The LAS repeats a **macrocycle** (schedule) that interleaves:

- **Scheduled (cyclic) communication**: the LAS sends a CD to each publisher at a configured offset. The publisher answers with a DT, and every subscriber for that data captures it. This is used for process variables and control-loop signals, and it repeats every macrocycle.
- **Unscheduled (acyclic) communication**: in the time between scheduled transfers, the LAS passes the token (PT) to nodes on the live list in turn. A node uses its token time for client/server requests, alerts and events, trends, and configuration traffic, then returns it (RT).
- **Maintenance functions**: the LAS also probes addresses for new devices, distributes time (TD), and updates the live list.

```mermaid
sequenceDiagram
    participant LAS as LAS (Link Master)
    participant P as Publisher (Transmitter)
    participant S as Subscriber (Valve PID)
    participant N as Other Node
    Note over LAS,N: Scheduled window (from macrocycle schedule)
    LAS->>P: CD (Compel Data)
    P-->>S: DT (buffered data, e.g. AI.OUT)
    Note over LAS,N: Unscheduled window
    LAS->>N: PT (Pass Token)
    N->>LAS: RT (Return Token, after client/server or alert traffic)
    LAS->>N: PN (Probe Node)
    N-->>LAS: PR (Probe Response, new device joins live list)
    LAS-->>N: TD (Time Distribution, broadcast)
```

#### LAS Redundancy

All Link Masters listen to the bus. If the LAS goes silent beyond a configured timeout, the Link Master with the highest priority (determined by address and DLL timing parameters) claims the LAS role and continues the schedule. The backup LM must hold a copy of the LAS schedule and live list, which the current LAS keeps updated. Typical designs place at least one backup LM in each segment, often in a device or Linking Device that stays powered.

#### Timing

Macrocycle length and function-block start offsets are expressed in units of 1/32 ms ($31.25\,\mu s$); 32 units equal 1 ms. The transmission time of a frame is:

$$t_{frame} = N_{octets} \times 8 \times 32\,\mu s = N_{octets} \times 0.256\,ms$$

For an illustrative publication (about 22 octets across the CD and DT frames, including overhead), the raw transmission time is:

$$t_{frame} = 22 \times 0.256\,ms \approx 5.6\,ms$$

Inter-frame delay (minimum inter-PDU delay), maximum response delay, and slot time add to this. Schedule builders in host systems commonly allocate on the order of 10 ms per scheduled publication [Inference; verify against your host system's scheduler]. An upper bound on scheduled transfers per macrocycle follows:

$$N_{max} \approx \left\lfloor \frac{T_{macro} \times (1 - U_{unsched})}{t_{pub}} \right\rfloor$$

where $U_{unsched}$ is the fraction reserved for unscheduled traffic. For $T_{macro}=1000\,ms$, $U_{unsched}=0.4$, and $t_{pub}=10\,ms$, this gives $N_{max}=60$.

---

### H1 Application Layer

#### Virtual Communication Relationships

A VCR is a configured communication channel between two application endpoints on the segment. Three types exist:

| VCR Type | Delivery Model | Typical Use |
| --- | --- | --- |
| Client/Server | Queued, user-triggered, bidirectional | Parameter reads/writes, configuration, download |
| Report Distribution (Source/Sink) | Queued, user-triggered, unidirectional | Alarms, events, trend reports to a host |
| Publisher/Subscriber | Buffered, network-scheduled, unidirectional | Cyclic process values between blocks |

"Buffered" means only the latest value is retained and stale values are overwritten. "Queued" means every message is delivered in order.

#### FMS and the Object Dictionary

Every device exposes an **Object Dictionary (OD)**. Parameters of blocks are addressed by index and sub-index. Core FMS services:

- **Initiate / Abort**: establish or tear down a client/server relationship.
- **Read / Write**: access a parameter by index.
- **Information Report**: unsolicited delivery of data.
- **Get OD / Put OD**: retrieve or load the object dictionary.
- **Event Notification**: alarm and event delivery.
- **Download / Upload services**: load or retrieve configuration.

#### System Management

System Management provides:

- **Device identification**: each device has a 32-character Device ID (built from manufacturer ID, device type, and serial number) and a Physical Device (PD) Tag.
- **Address and tag assignment**: a device that powers up at a default address (0xF8 to 0xFB) is discovered by the host, which assigns a PD Tag and then a permanent address.
- **Function block scheduling**: SM triggers each block's execution at the configured offset within the macrocycle.
- **Time distribution**: SM distributes application time with 1/32 ms resolution, enabling time-stamped alarms and sequence-of-events recording.

Network Management configures VCRs, DLL parameters, and stack management objects through a Network Management Information Base (NMIB).

---

### User Layer and Function Blocks

#### Block Types

| Block | Purpose |
| --- | --- |
| Resource Block | Describes the device hardware (manufacturer, device type, revision, memory, device-level status) |
| Transducer Block | Interfaces to the sensor or actuator (calibration, linearization, temperature compensation) |
| Function Block | Implements a standardized control or I/O algorithm |

All blocks share common header parameters, including static revision counter (ST_REV), tag description (TAG_DESC), strategy (STRATEGY), alert key (ALERT_KEY), mode (MODE_BLK), and block error (BLOCK_ERR).

#### Standard Function Blocks

| Block | Function |
| --- | --- |
| AI | Analog Input: scales and filters a transducer channel |
| AO | Analog Output: drives an actuator channel, provides readback |
| DI / DO | Discrete Input / Output |
| PID | Proportional-Integral-Derivative control with feedforward, tracking, and back-calculation |
| PD | Proportional-Derivative control |
| RA | Ratio |
| BG | Bias/Gain |
| CS | Control Selector (override control) |
| ISEL | Input Selector |
| OS | Output Splitter |
| SPG | Setpoint Ramp Generator |
| ARTH | Arithmetic |
| CHAR | Signal Characterizer |
| MAI / MAO / MDI / MDO | Multiple analog/discrete input and output blocks |

Key AI parameters include CHANNEL, XD_SCALE, OUT_SCALE, L_TYPE (Direct, Indirect, Indirect Square Root), LOW_CUT, PV_FTIME, and alarm limits.

#### Block Modes

The MODE_BLK parameter contains TARGET, ACTUAL, PERMITTED, and NORMAL modes.

| Mode | Meaning |
| --- | --- |
| OOS | Out of Service |
| IMAN | Initialization Manual |
| LO | Local Override |
| MAN | Manual |
| AUTO | Automatic |
| CAS | Cascade |
| RCAS | Remote Cascade |
| ROUT | Remote Output |

#### Status Byte

Every process value carries an 8-bit status. Bits 7 and 6 are quality (0 bad, 1 uncertain, 2 good non-cascade, 3 good cascade), bits 5 to 2 are substatus, and bits 1 and 0 are limits (00 not limited, 01 low limited, 10 high limited, 11 constant). Downstream blocks use the status to decide whether to use, hold, or fall back from an input.

#### Device Descriptions

A **Device Description (DD)**, written in Device Description Language (DDL/EDDL), describes a device's blocks, parameters, menus, and methods so any host can configure it. Related files include the Capability File (CF) declaring supported features and the Common File Format (CFF). Mismatched DD and device revisions are a frequent commissioning problem, so the host must have the DD matching the device's revision.

**Example: control in the field**

A flow loop can run entirely on one segment:

1. The flow transmitter runs an AI block and publishes AI.OUT.
2. The valve positioner runs a PID block, subscribes to AI.OUT, and computes the output.
3. The positioner's AO block drives the actuator and returns BKCAL_OUT to the PID for anti-windup.

Sample schedule (macrocycle 1000 ms, which is 32000 units of 1/32 ms):

| Item | Device | Start (ms) | Duration (ms) |
| --- | --- | --- | --- |
| AI execute | Transmitter | 0 | 30 |
| AI.OUT publish (CD/DT) | Bus | 30 | 10 |
| PID execute | Valve positioner | 40 | 40 |
| AO execute | Valve positioner | 80 | 30 |

Because the PID and AO blocks share one device, only the AI.OUT publication uses the bus.

```python
TICKS_PER_MS = 32  # schedule units are 1/32 ms

def validate(macrocycle_ms, slots):
    """slots: (name, start_ms, duration_ms) for bus transactions"""
    slots = sorted(slots, key=lambda s: s[1])
    for a, b in zip(slots, slots[1:]):
        if a[1] + a[2] > b[1]:
            raise ValueError(f"Overlap: {a[0]} / {b[0]}")
    last = slots[-1]
    if last[1] + last[2] > macrocycle_ms:
        raise ValueError("Schedule exceeds macrocycle")
    used = sum(s[2] for s in slots)
    return used, macrocycle_ms - used

slots = [
    ("FT101.AI.OUT", 30, 10),
    ("TT102.AI.OUT", 60, 10),
    ("PT103.AI.OUT", 90, 10),
    ("LT104.AI.OUT", 120, 10),
]
used, free = validate(1000, slots)
print(f"scheduled bus time: {used} ms, unscheduled time: {free} ms")
for name, start, _ in slots:
    print(f"{name}: start={start * TICKS_PER_MS} units")
print(f"macrocycle = {1000 * TICKS_PER_MS} units")
```

**Output**

```text
scheduled bus time: 40 ms, unscheduled time: 960 ms
FT101.AI.OUT: start=960 units
TT102.AI.OUT: start=1920 units
PT103.AI.OUT: start=2880 units
LT104.AI.OUT: start=3840 units
macrocycle = 32000 units
```

---

### H1 Commissioning Workflow

1. **Install and terminate**: wire the trunk, install exactly two terminators, ground the shield at one point, and connect the FBPS.
2. **Verify the physical layer**: check terminal voltage at each device (at least 9 V), signal amplitude, and terminator count.
3. **Discover devices**: the host reads the live list. Unassigned devices appear at default addresses (0xF8 to 0xFB).
4. **Assign tags and addresses**: the host uses System Management to set the PD Tag, then a permanent address for each device.
5. **Load the DD**: ensure the host has the DD matching each device revision.
6. **Configure blocks**: set channels, scaling, modes, and control parameters.
7. **Create the control strategy**: link block inputs and outputs, which creates the publisher/subscriber VCRs.
8. **Build and download the schedule**: the host computes the macrocycle and sends it to the LAS and devices.
9. **Set LAS redundancy**: configure at least one backup Link Master.
10. **Place blocks in service**: change block modes from OOS to AUTO, then verify status and loop behaviour.

---

### High Speed Ethernet (HSE)

#### Purpose and Architecture

HSE integrates multiple H1 segments and higher-level systems over standard Ethernet. Typical uses include controller-to-controller and controller-to-Linking-Device links, engineering and asset-management access, and native HSE field devices.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" font-family="sans-serif" font-size="12">
<title>Foundation Fieldbus Architecture (svg_diagram)</title>
<text x="20" y="22" fill="currentColor" font-size="14" font-weight="bold">Foundation Fieldbus Architecture (svg_diagram)</text>
<rect x="50" y="38" width="130" height="30" fill="none" stroke="currentColor" />
<text x="115" y="58" text-anchor="middle" fill="currentColor">Host / DCS</text>
<rect x="210" y="38" width="150" height="30" fill="none" stroke="currentColor" />
<text x="285" y="58" text-anchor="middle" fill="currentColor">Engineering Station</text>
<rect x="390" y="38" width="140" height="30" fill="none" stroke="currentColor" />
<text x="460" y="58" text-anchor="middle" fill="currentColor">HSE Field Device</text>
<line x1="115" y1="68" x2="115" y2="100" stroke="currentColor" />
<line x1="285" y1="68" x2="285" y2="100" stroke="currentColor" />
<line x1="460" y1="68" x2="460" y2="100" stroke="currentColor" />
<line x1="30" y1="100" x2="700" y2="100" stroke="currentColor" stroke-width="3" />
<text x="545" y="92" fill="currentColor" font-size="11">HSE backbone (Ethernet)</text>
<rect x="90" y="130" width="150" height="32" fill="none" stroke="currentColor" />
<text x="165" y="151" text-anchor="middle" fill="currentColor">Linking Device 1</text>
<rect x="440" y="130" width="150" height="32" fill="none" stroke="currentColor" />
<text x="515" y="151" text-anchor="middle" fill="currentColor">Linking Device 2</text>
<line x1="165" y1="100" x2="165" y2="130" stroke="currentColor" />
<line x1="515" y1="100" x2="515" y2="130" stroke="currentColor" />
<line x1="165" y1="162" x2="165" y2="215" stroke="currentColor" />
<line x1="515" y1="162" x2="515" y2="215" stroke="currentColor" />
<line x1="64" y1="215" x2="336" y2="215" stroke="currentColor" stroke-width="2" />
<rect x="50" y="207" width="14" height="16" fill="none" stroke="currentColor" />
<text x="57" y="219" text-anchor="middle" fill="currentColor" font-size="10">T</text>
<rect x="336" y="207" width="14" height="16" fill="none" stroke="currentColor" />
<text x="343" y="219" text-anchor="middle" fill="currentColor" font-size="10">T</text>
<line x1="100" y1="215" x2="100" y2="250" stroke="currentColor" />
<line x1="200" y1="215" x2="200" y2="250" stroke="currentColor" />
<line x1="300" y1="215" x2="300" y2="250" stroke="currentColor" />
<rect x="60" y="250" width="80" height="32" fill="none" stroke="currentColor" />
<text x="100" y="270" text-anchor="middle" fill="currentColor" font-size="10">Xmtr (AI)</text>
<rect x="160" y="250" width="80" height="32" fill="none" stroke="currentColor" />
<text x="200" y="270" text-anchor="middle" fill="currentColor" font-size="10">Valve PID/AO</text>
<rect x="260" y="250" width="80" height="32" fill="none" stroke="currentColor" />
<text x="300" y="270" text-anchor="middle" fill="currentColor" font-size="10">Analyzer</text>
<line x1="424" y1="215" x2="696" y2="215" stroke="currentColor" stroke-width="2" />
<rect x="410" y="207" width="14" height="16" fill="none" stroke="currentColor" />
<text x="417" y="219" text-anchor="middle" fill="currentColor" font-size="10">T</text>
<rect x="696" y="207" width="14" height="16" fill="none" stroke="currentColor" />
<text x="703" y="219" text-anchor="middle" fill="currentColor" font-size="10">T</text>
<line x1="460" y1="215" x2="460" y2="250" stroke="currentColor" />
<line x1="560" y1="215" x2="560" y2="250" stroke="currentColor" />
<line x1="660" y1="215" x2="660" y2="250" stroke="currentColor" />
<rect x="420" y="250" width="80" height="32" fill="none" stroke="currentColor" />
<text x="460" y="270" text-anchor="middle" fill="currentColor" font-size="10">Positioner</text>
<rect x="520" y="250" width="80" height="32" fill="none" stroke="currentColor" />
<text x="560" y="270" text-anchor="middle" fill="currentColor" font-size="10">Xmtr (AI)</text>
<rect x="620" y="250" width="80" height="32" fill="none" stroke="currentColor" />
<text x="660" y="270" text-anchor="middle" fill="currentColor" font-size="10">Analyzer</text>
<text x="60" y="308" fill="currentColor" font-size="11">H1 segment 1 (31.25 kbit/s, LAS in Linking Device 1)</text>
<text x="410" y="308" fill="currentColor" font-size="11">H1 segment 2 (31.25 kbit/s, LAS in Linking Device 2)</text>
<text x="60" y="326" fill="currentColor" font-size="11">T = terminator; each trunk is powered by a fieldbus power supply</text>
</svg>

#### HSE Protocol Stack

| Layer | HSE Implementation |
| --- | --- |
| User Layer | Function blocks, Flexible Function Blocks (FFB), Device Descriptions |
| Application | Field Device Access (FDA) agent: maps FMS services onto sessions over UDP/TCP |
| Transport | UDP and TCP |
| Network | IP (unicast and multicast) |
| Data link / physical | Ethernet (IEEE 802.3), commonly 100BASE-TX or fiber |
| Management | System Management and Network Management, with standard IP services such as SNTP for time [behavior may vary by vendor] |

**Registered ports** (verify against the IANA registry):

| Port | Name | Use |
| --- | --- | --- |
| 1089 | ff-annunc | FF annunciation (device presence, alarms) |
| 1090 | ff-fms | FF Fieldbus Message Specification traffic |
| 1091 | ff-sm | FF System Management |
| 3622 | ff-lr-port | FF LAN redundancy |

**Example**

Capturing HSE traffic on a monitoring port, using only port filters (behavior may vary by network configuration):

```bash
tcpdump -i eth0 -nn 'udp port 1089 or udp port 1090 or udp port 1091 or tcp port 1090'
```

#### Linking Devices

A Linking Device connects one or more H1 ports to the HSE backbone. Its functions include:

- Acting as the LAS (and usually the host interface) for each attached H1 segment.
- Exposing H1 device blocks and parameters to HSE clients through FDA.
- Bridging publisher/subscriber data between H1 segments, so a signal from a transmitter on one segment can reach a valve on another.
- Optionally executing function blocks itself.
- Distributing time from HSE to each H1 segment.

Linking Devices commonly carry two to eight H1 ports. Vendor-specific gateway features such as OPC or Modbus access vary by product [Unverified; check product documentation].

#### HSE Field Devices and Flexible Function Blocks

HSE field devices attach directly to Ethernet and are suited to higher-bandwidth or discrete/hybrid applications. In addition to standard blocks, HSE defines **Flexible Function Blocks (FFB)** for discrete, sequential, and batch logic, programmable in IEC 61131-3 languages [Unverified; check the current specification for supported languages].

#### Redundancy and Time

- **Network redundancy**: two independent Ethernet networks can be used, with devices monitoring each link and switching on failure. Standard mechanisms such as rapid spanning tree or ring protocols may also be used at the switch level. Switchover times depend on the implementation [Unverified].
- **Device redundancy**: redundant controllers, Linking Devices, or hosts operate as active/standby pairs.
- **Time synchronization**: HSE devices synchronize using SNTP, and Linking Devices propagate that time onto their H1 segments through System Management.
- **Multicast**: publisher/subscriber traffic uses IP multicast. Configuring IGMP snooping on switches keeps multicast from flooding every port [Inference].

#### Security Considerations

The original HSE specifications do not provide built-in authentication or encryption for application-layer messages [Unverified; check the current specification and product security features]. Deployments therefore normally apply defense in depth, following IEC 62443 zones and conduits:

- Isolate the HSE backbone on a dedicated control network.
- Restrict access with firewalls, and allow only the required ports.
- Disable unused switch ports and apply port security.
- Monitor for unexpected device announcements on the FF ports.

---

### H1 and HSE Compared

| Aspect | H1 | HSE |
| --- | --- | --- |
| Data rate | 31.25 kbit/s | 100 Mbit/s and above |
| Medium | Twisted pair (Type A recommended) | Ethernet copper or fiber |
| Bus power | Yes (about 9 to 32 VDC) | No (separate power) |
| Intrinsic safety | Yes (Entity, FISCO, FNICO) | Not by itself (outside hazardous zones or via isolation) |
| Bus access | LAS with scheduled and unscheduled windows | Switched Ethernet, no LAS |
| Determinism | Deterministic scheduled traffic | Depends on network design and switching |
| Transport | FAS/FMS directly on DLL | FDA over UDP/TCP/IP |
| Typical role | Field-level device link | Backbone, controller, and Linking Device connectivity |
| Max nodes | 32 addresses per segment | Limited by IP network design |

**Comparison with related field-level protocols**

| Aspect | FF H1 | PROFIBUS PA | HART |
| --- | --- | --- | --- |
| Physical layer | IEC 61158-2, 31.25 kbit/s | IEC 61158-2, 31.25 kbit/s | Analog 4-20 mA with FSK overlay |
| Control in field | Yes | No (control in the controller) | No |
| Bus arbitration | LAS scheduling | Master/slave polling | Master/slave |

---

### Diagnostics and Troubleshooting

| Symptom | Likely Causes |
| --- | --- |
| Devices missing from live list | Wrong or missing terminators, cabling fault, insufficient voltage, spur too long |
| Low signal amplitude | Three or more terminators, shorted spur, over-length segment |
| Reflections or ringing | Missing terminator, non-Type A cable, poor splices |
| Intermittent communication | Noise, shield grounded at multiple points, water ingress in junction box |
| Devices drop off at start-up | Voltage below 9 V at far end, current limit of the supply exceeded |
| Loop stops when LAS device fails | No backup Link Master configured |
| Host cannot configure a device | DD or capability file mismatch with device revision |
| Schedule fails to download | Macrocycle too short for the number of publications, overlapping bus transactions |
| Duplicate address conflict | Two devices assigned the same permanent address |
| Block stuck in OOS | Resource block out of service, or block in OOS by configuration |

FF field diagnostics profiles commonly classify device conditions using the NAMUR NE107 categories: Failed, Function Check, Out of Specification, and Maintenance Required. Segment-level checks (voltage at every device, signal level, noise, terminator count) should follow the FieldComm Group engineering and commissioning guidelines, since pass/fail limits vary by document revision.

---

**Conclusion**

FOUNDATION Fieldbus H1 provides deterministic, bus-powered, intrinsically-safe-capable digital communication with control-in-the-field capability, built on a LAS-driven schedule, standardized function blocks, and Device Descriptions. HSE extends the architecture onto Ethernet, bridging multiple H1 segments through Linking Devices and integrating controllers, hosts, and native Ethernet field devices. Reliable deployments depend on correct segment design (cable, terminators, spurs, power), a well-built macrocycle schedule, LAS redundancy, and, for HSE, a segmented and monitored network.

**Related Topics**

- PROFIBUS PA and the IEC 61158-2 physical layer
- HART and WirelessHART
- FDI and EDDL device integration
- Intrinsic safety concepts (Entity, FISCO, FNICO) and high-energy trunk design
- FOUNDATION Fieldbus function block programming and advanced control blocks
- Ethernet-APL (Advanced Physical Layer) for two-wire Ethernet in hazardous areas
- IEC 62443 security zones and conduits for industrial networks
- Network redundancy protocols (RSTP, HSR/PRP) for industrial Ethernet