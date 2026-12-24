## HART, Foundation Fieldbus, and PROFIBUS PA


### Overview and Context

HART, FOUNDATION Fieldbus (FF), and PROFIBUS PA are the three classic digital communication technologies for **process automation** field instruments such as pressure, temperature, level, and flow transmitters and control valve positioners. They serve plants in chemicals, oil and gas, pharmaceuticals, power, and water, where devices sit in hazardous (explosive) areas, are powered over the signal wire, and must be commissioned, diagnosed, and replaced with minimal downtime. In CPS and Industry 4.0 terms, they are the path for instrument diagnostics, asset health data, and configuration to reach asset management and analytics systems.

**Refresher: the 4–20 mA loop.** The traditional instrument interface is a two-wire current loop. The transmitter draws 4 mA at the bottom of its measuring range and 20 mA at the top. The same two wires supply power (the 4 mA offset keeps the device alive), and a resistor in the loop turns the current into a voltage at the controller input.

**Refresher: intrinsic safety (IS).** Intrinsic safety limits the electrical energy (voltage, current, capacitance, inductance) that can reach a hazardous area, so a spark or hot surface cannot ignite the atmosphere. It is implemented with barriers or isolators, and for fieldbus with the **FISCO** (Fieldbus Intrinsically Safe Concept) model. FISCO lets a segment be certified as a whole, with defined cable limits and a power supply limit, instead of requiring a per-device energy calculation.

**Key Points**

- **HART** (Highway Addressable Remote Transducer) superimposes a 1200 bit/s FSK digital signal on a 4–20 mA analog loop. It is master/slave, slow, and backward compatible, and it dominates installed bases.
- **FOUNDATION Fieldbus H1** is an all-digital, bus-powered, 31.25 kbit/s network with scheduled communication and **control in the field**. Function blocks such as PID can run inside the instruments.
- **PROFIBUS PA** uses PROFIBUS DP protocol services and a device profile on the same 31.25 kbit/s Manchester Bus Powered (MBP) physical layer as FF H1. It connects to a PROFIBUS DP network through a segment coupler or a link.
- HART and the fieldbuses are managed by organizations that merged or cooperate: **FieldComm Group** (formed in 2015 from the HART Communication Foundation and the Fieldbus Foundation) and **PROFIBUS & PROFINET International (PI)**.
- All three rely on device description technologies (EDDL, FDI) so that host systems and engineering tools can configure any compliant device.
- Their security is minimal in the base protocols, so protection depends on physical access control and network segmentation.

### Process Automation Fundamentals

#### Loop Scaling

With lower range value $LRV$ and upper range value $URV$, the loop current for a process value $PV$ is

$$I = 4 + 16\cdot\frac{PV - LRV}{URV - LRV}\ \text{mA}$$

**Example:** a pressure transmitter ranged 0 to 10 bar reads 2.5 bar:

$$I = 4 + 16\cdot\frac{2.5 - 0}{10 - 0} = 8\ \text{mA}$$

NAMUR NE43 defines the valid measurement range as 3.8 to 20.5 mA. Currents at or below 3.6 mA, or at or above 21 mA, indicate a failure. Exact alarm levels are configurable per device.

#### Loop Power Budget

The largest loop resistance a two-wire transmitter can drive is

$$R_{L,max} = \frac{V_{supply} - V_{min}}{I_{max}}$$

**Example (assumed values):** $V_{supply} = 24\ \text{V}$, transmitter minimum terminal voltage $V_{min} = 12\ \text{V}$, and $I_{max} = 22\ \text{mA}$ for the alarm current:

$$R_{L,max} = \frac{24 - 12}{0.022} \approx 545\ \Omega$$

A 250 Ω receiver resistor leaves about 295 Ω for cable and other loop elements.

#### Timing Quantities

| Quantity | Formula | Value |
| --- | --- | --- |
| HART byte time (11 bits: start, 8 data, odd parity, stop) | $T_{byte} = 11/1200$ | about 9.17 ms |
| MBP bit time (31.25 kbit/s) | $T_{bit} = 1/31250$ | 32 µs |
| MBP byte time | $T_{byte} = 8\cdot 32\ \mu s$ | 256 µs |

Frame transmission time for $N$ bytes is $T_{frame} = N \cdot T_{byte}$, plus turnaround gaps.

### HART

#### Origins and Standards

- Developed by Rosemount in the 1980s as a digital extension of 4–20 mA instruments, then opened through the HART Communication Foundation (now part of FieldComm Group).
- Standardized as IEC 61158 Type 20 and IEC 61784-1 CPF 9. Wireless variant: IEC 62591 (WirelessHART).
- Current protocol generations are HART 5, 6, and 7 (HART 7.x). They differ in polling address range, command sets, and features such as event notification and wireless.

#### Physical Layer and Loop

HART uses **Bell 202 frequency shift keying (FSK)**:

| Parameter | Value |
| --- | --- |
| Bit rate | 1200 bit/s |
| Logic 1 (mark) | 1200 Hz |
| Logic 0 (space) | 2200 Hz |
| Signal amplitude | about ±0.5 mA superimposed on the loop current |
| Character format | 1 start, 8 data, 1 odd parity, 1 stop bit |
| Cable | Shielded twisted pair, typically up to about 1500 m for a single device [Unverified] |
| Total loop resistance | About 230 to 1100 Ω, with a 250 Ω resistor typical |

The FSK signal averages to zero over a bit period, so it does not disturb the analog value, and the analog current continues to serve legacy equipment. Field devices transmit by modulating the loop **current**, and masters transmit by modulating the **voltage** across the loop.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 290" width="800" height="290" role="img" font-family="sans-serif">
<title>HART Loop Wiring and Signal Superposition (svg_diagram)</title>
<rect width="800" height="290" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">HART Loop Wiring and Signal Superposition (svg_diagram)</text>
<text x="385" y="48" text-anchor="middle" font-size="12">4–20 mA loop with FSK: 1200 Hz = 1, 2200 Hz = 0, about ±0.5 mA</text>
<path d="M110,110 V60 H660 V110" fill="none" stroke="#222" stroke-width="2" />
<path d="M110,170 V220 H660 V170" fill="none" stroke="#222" stroke-width="2" />
<line x1="530" y1="60" x2="530" y2="110" stroke="#222" stroke-width="2" />
<line x1="530" y1="170" x2="530" y2="220" stroke="#222" stroke-width="2" />
<rect x="60" y="110" width="100" height="60" fill="#edc948" stroke="#222" />
<text x="110" y="136" text-anchor="middle" font-size="13">24 V DC</text>
<text x="110" y="154" text-anchor="middle" font-size="13">supply</text>
<rect x="610" y="110" width="100" height="60" fill="#4e79a7" stroke="#222" />
<text x="660" y="136" text-anchor="middle" font-size="13" fill="#fff">2-wire</text>
<text x="660" y="154" text-anchor="middle" font-size="13" fill="#fff">transmitter</text>
<rect x="470" y="110" width="120" height="60" fill="#59a14f" stroke="#222" />
<text x="530" y="136" text-anchor="middle" font-size="13" fill="#fff">Handheld</text>
<text x="530" y="154" text-anchor="middle" font-size="12" fill="#fff">(secondary master)</text>
<rect x="260" y="209" width="80" height="22" fill="#e15759" stroke="#222" />
<text x="300" y="225" text-anchor="middle" font-size="12" fill="#fff">250 Ω</text>
<line x1="270" y1="231" x2="270" y2="248" stroke="#222" stroke-width="2" />
<line x1="330" y1="231" x2="330" y2="248" stroke="#222" stroke-width="2" />
<rect x="210" y="248" width="180" height="34" fill="#b07aa1" stroke="#222" />
<text x="300" y="269" text-anchor="middle" font-size="12" fill="#fff">Host AI card + HART modem</text>
</svg>

#### Topologies and Addressing

| Mode | Description |
| --- | --- |
| **Point-to-point** | One device per loop, polling address 0, analog 4–20 mA plus digital |
| **Multidrop** | Several devices on one pair, each with a non-zero polling address. Loop current is fixed at the minimum (typically 4 mA), so only the digital channel carries data. Address range 1 to 15 in HART 5, up to 63 in HART 6 and 7 |
| **Burst mode** | A device repeatedly sends a configured response (for example Command 1 or 3) without being polled, at roughly 3 to 4 updates per second |

Two masters can coexist: a **primary master** (host/control system) and a **secondary master** (for example a handheld communicator).

**Addressing formats:**

- **Short frame:** 1 address byte. Bit 7 is the master address bit (1 = primary), bit 6 is the burst bit, and bits 5 to 0 hold the polling address.
- **Long frame:** 5 address bytes forming a unique 38-bit address made of a manufacturer ID (6 bits), device type (8 bits), and device ID (24 bits), plus the master and burst bits.

#### Frame Structure

| Field | Size | Notes |
| --- | --- | --- |
| Preamble | 5 to 20 bytes | `0xFF`, lets receivers synchronize |
| Start delimiter | 1 byte | Bits 2 to 0 give the frame type (2 = master request, 6 = slave response, 1 = burst), and bit 7 distinguishes short (0) from long (1) addressing. Examples: `0x02`, `0x82`, `0x06`, `0x86` |
| Address | 1 or 5 bytes | See above |
| Expansion bytes | 0 to 3 | Optional |
| Command | 1 byte | Command number |
| Byte count | 1 byte | Length of status plus data |
| Status | 2 bytes | Responses only: response code and device status |
| Data | Variable | Command-specific |
| Check byte | 1 byte | Longitudinal parity: XOR of all bytes from the start delimiter through the last data byte |

**Response code and device status:**

- If bit 7 of the response code is set, it flags a **communication error** (parity, overrun, framing, check byte, or receive buffer overflow). Otherwise the value is a command-specific response code.
- **Device status bits** (typical assignment): 7 field device malfunction, 6 configuration changed, 5 cold start, 4 more status available, 3 loop current fixed, 2 loop current saturated, 1 non-primary variable out of limits, 0 primary variable out of limits.

#### Command Set

| Class | Range | Description |
| --- | --- | --- |
| **Universal** | 0 to 30 | Must be supported by every device |
| **Common practice** | 32 to 126 | Optional, standardized |
| **Device specific** | 128 to 253 | Manufacturer-defined |

Selected universal commands:

| Command | Function |
| --- | --- |
| 0 | Read unique identifier (manufacturer ID, device type, revisions, device ID) |
| 1 | Read primary variable (PV) with units |
| 2 | Read loop current and percent of range |
| 3 | Read loop current and up to four dynamic variables (PV, SV, TV, QV) |
| 6 | Write polling address |
| 11 | Read unique identifier associated with tag |
| 12 | Read message |
| 13 | Read tag, descriptor, date |
| 15 | Read device information (ranges, alarm selection, write protect) |

Command 48 (read additional device status) is a common practice command often used for diagnostics.

#### Example: Frame Timing

A Command 0 exchange with a short address uses 10 request bytes and 24 response bytes (5 preamble, 4 header, 14 status plus data, 1 check byte):

$$T_{exchange} \approx (10 + 24)\cdot 9.17\ \text{ms} \approx 312\ \text{ms}$$

Response delays and the master's own timing bring a practical transaction to around 500 ms, which explains the typical rate of about 2 transactions per second.

#### Example: Building and Parsing HART Frames in Python

```python
import struct
from functools import reduce

PREAMBLE = b"\xFF" * 5

def check_byte(data: bytes) -> int:
    """Longitudinal parity: XOR from the start delimiter to the last data byte."""
    return reduce(lambda a, b: a ^ b, data, 0)

def build_short_request(poll_addr: int, command: int, data: bytes = b"") -> bytes:
    addr = 0x80 | (poll_addr & 0x3F)                  # primary master bit set
    body = bytes([0x02, addr, command, len(data)]) + data
    return PREAMBLE + body + bytes([check_byte(body)])

def build_long_request(mfr: int, dev_type: int, dev_id: int,
                       command: int, data: bytes = b"") -> bytes:
    addr = bytes([0x80 | (mfr & 0x3F), dev_type]) + dev_id.to_bytes(3, "big")
    body = bytes([0x82]) + addr + bytes([command, len(data)]) + data
    return PREAMBLE + body + bytes([check_byte(body)])

def parse_response(raw: bytes) -> dict:
    i = 0
    while raw[i] == 0xFF:                              # skip preamble
        i += 1
    f = raw[i:]
    addr_len = 5 if f[0] & 0x80 else 1
    cmd_idx = 1 + addr_len
    cmd, count = f[cmd_idx], f[cmd_idx + 1]
    end = cmd_idx + 2 + count
    if check_byte(f[:end]) != f[end]:
        raise ValueError("check byte mismatch")
    payload = f[cmd_idx + 2:end]
    return {"command": cmd, "response_code": payload[0],
            "device_status": payload[1], "data": payload[2:]}

print(build_short_request(0, 0).hex(" "))                         # Command 0, poll address 0
print(build_long_request(0x3E, 0x0A, 0x123456, 1).hex(" "))       # Command 1, long address

# Illustrative Command 0 response (HART 5 layout, constructed values)
r0 = bytes.fromhex("ffffffffff06 80 00 0e 00 00 fe 3e 0a 05 05 01 01 01 00 12 34 56 33".replace(" ", ""))
d = parse_response(r0)
print({**d, "data": d["data"].hex(" ")})

# Illustrative Command 1 response: units code 0x20 (32), PV = IEEE 754 float 100.0
r1 = bytes.fromhex("ffffffffff" "86be0a123456" "01" "07" "0000" "20" "42c80000" "ee")
d1 = parse_response(r1)
units = d1["data"][0]
pv = struct.unpack(">f", d1["data"][1:5])[0]
print(f"PV = {pv} (unit code {units})")
```

**Output:**

```plaintext
ff ff ff ff ff 02 80 00 00 82
ff ff ff ff ff 82 be 0a 12 34 56 01 00 47
{'command': 0, 'response_code': 0, 'device_status': 0, 'data': 'fe 3e 0a 05 05 01 01 01 00 12 34 56'}
PV = 100.0 (unit code 32)
```

On a real network, the frames are sent through a HART modem (FSK modem with carrier detect and request-to-send control). Real Command 0 responses in HART 6 and 7 are longer than the HART 5 layout shown. [Unverified: unit code 32 corresponds to degrees Celsius in the common unit code table; confirm against the HART common tables.]

#### Device Descriptions

- **DD (Device Description)** files written in the Device Description Language describe a device's variables, commands, menus, and methods, so hosts can present and configure device-specific features.
- **EDDL** (Electronic Device Description Language, IEC 61804-3) evolved from DDL and is shared with the fieldbuses.
- **FDI** (Field Device Integration, IEC 62769) combines EDDL-based device packages with optional UI plug-ins, and aims at a single integration technology across HART, FF, PROFIBUS, and others.

#### WirelessHART and HART-IP

- **WirelessHART** (HART 7) uses IEEE 802.15.4 radios in the 2.4 GHz band with a TDMA scheme (10 ms time slots), channel hopping over 15 channels, and mesh routing. A Network Manager schedules the network and a Gateway bridges to wired systems. Security uses AES-128 based encryption and authentication with network and join keys.
- **HART-IP** carries HART commands over TCP or UDP (port 5094) on Ethernet, so asset management systems can reach devices without a serial multiplexer.

#### Diagnostics and Asset Management

- HART's 2-byte status plus Command 48 provide device health, mapped in many devices to the NAMUR NE107 categories: Failure, Function check, Out of specification, and Maintenance required.
- **HART-enabled I/O cards** and **HART multiplexers** pass the digital data from many loops to an asset management system without disturbing the analog control path.
- Handheld communicators and DTM or FDI-based tools support configuration and calibration (zero trim, sensor trim, range change).

**Key Points**

- Strength: leaves the analog control path untouched, which allows gradual digital upgrade of existing 4–20 mA plants.
- Limitation: low bandwidth, no scheduled communication, and no multi-variable control. HART is best for configuration, diagnostics, and slow secondary variables.
- In multidrop mode, network power must supply every device at its minimum current, and the speed per device is low.

### FOUNDATION Fieldbus

#### Origins and Standards

- Developed in the 1990s by the Fieldbus Foundation (ISP and WorldFIP groups), later merged into FieldComm Group.
- **H1** (31.25 kbit/s) is specified in IEC 61158 Type 1 (physical layer IEC 61158-2), profile IEC 61784-1 CP 1/1. **HSE** (High Speed Ethernet) is IEC 61158 Type 5, profile CP 1/2.
- [Inference] New project activity has shifted toward HART and Ethernet-APL based solutions, but large FF H1 installations remain in service and are maintained for decades.

#### Physical Layer and Segment Design

| Parameter | Value |
| --- | --- |
| Bit rate | 31.25 kbit/s |
| Coding | Manchester biphase-L (mid-bit transition carries the data) |
| Signal | About 0.75 to 1.0 V peak-to-peak, voltage mode, from a transmit current of about 15 to 20 mA peak-to-peak |
| Power | Bus powered, 9 to 32 V DC at the device |
| Cable (Type A) | Shielded twisted pair, 100 Ω characteristic impedance, about 22 Ω/km per conductor |
| Segment length | Up to 1900 m with Type A cable, up to about 9500 m with four repeaters |
| Devices per segment | Up to 32 (non-IS, no repeaters). In practice, 12 to 16 for planned bus-powered segments, fewer for IS segments [Inference] |
| Terminators | Two per segment, each 100 Ω in series with 1 µF, placed at the ends of the trunk |

**Refresher: Manchester coding.** Each bit is encoded as a transition in the middle of the bit period (low-to-high for one value, high-to-low for the other), so the receiver can recover the clock from the signal and the signal carries no DC component. This allows the same two wires to carry power and data.

**Topologies:** bus with spurs (the common "chicken-foot" or trunk with field junction boxes), daisy chain, tree, and point-to-point.

**Maximum spur length (guideline, one device per spur):**

| Devices on segment | Spur length |
| --- | --- |
| 1 to 12 | 120 m |
| 13 to 14 | 90 m |
| 15 to 18 | 60 m |
| 19 to 24 | 30 m |
| 25 to 32 | 1 m |

[Unverified] These are widely quoted values from FF installation guidelines. Confirm them against the current application guide and note that limits differ with multiple devices per spur and in IS (FISCO) segments, where commonly cited limits are 1000 m trunk and 30 m spur.

**Segment power budget:**

$$I_{seg} = \sum_{i=1}^{N} I_{q,i} + I_{FDE}$$



$$V_{dev,min} = V_{supply} - I_{seg}\cdot R_{cable} \ge 9\ \text{V}$$

where $I_{q,i}$ is the quiescent current of device $i$ and $I_{FDE}$ is a reserve for future device expansion.

**Example (assumed values):** 8 devices at 15 mA plus a 30 mA reserve, so $I_{seg} = 150\ \text{mA}$. The Type A loop resistance is about 44 Ω/km, so for a 1 km trunk $R_{cable} \approx 44\ \Omega$. Assuming all devices at the far end (a conservative worst case):

$$V_{dev,min} = 24 - 0.150\cdot 44 = 17.4\ \text{V}$$

This is well above 9 V. An IS segment with a supply limited to about 13.5 V and a current limit of around 100 mA (for a gas group IIC FISCO supply) behaves differently: with $I_{seg} = 100\ \text{mA}$ and 500 m of cable ($R_{cable} \approx 22\ \Omega$), $V_{dev,min} = 13.5 - 2.2 = 11.3\ \text{V}$, which satisfies the 9 V minimum but leaves less margin. [Unverified: FISCO supply voltage and current limits depend on the gas group and the certified supply; use the supply's certificate.]

#### Data Link Layer: Link Active Scheduler

**Refresher: centralized bus arbitration.** A bus with a single scheduler that decides who may transmit at any time avoids collisions and gives deterministic timing for scheduled traffic.

FF H1 uses a **Link Active Scheduler (LAS)**, a role held by one Link Master (LM) device at a time. Devices are classified as:

- **Basic devices**: cannot become LAS.
- **Link Master devices**: can take over as LAS if the active LAS fails (LAS failover), usually the host interface card plus one or more field devices.

The LAS uses these main data link PDUs:

| PDU | Meaning |
| --- | --- |
| **CD** (Compel Data) | Orders a publisher to place buffered data on the bus (scheduled traffic) |
| **PT** (Pass Token) | Grants a device the right to transmit queued unscheduled messages for a limited time |
| **RT** (Return Token) | Device returns the token to the LAS |
| **PN** / **PR** (Probe Node / Probe Response) | Detects new devices and maintains the **live list** |
| **TD** (Time Distribution) | Distributes data link time for synchronization |
| **CL** (Claim LAS) | A backup LM taking over after LAS failure |

**Frame:** preamble (1 byte or more), start delimiter, data link PDU, 16-bit frame check sequence, and end delimiter. The start and end delimiters contain deliberate Manchester code violations that make them unique. Maximum payload size is on the order of a few hundred bytes. [Unverified]

**Addressing (guideline):** addresses `0x00` to `0x0F` reserved, `0x10` to `0xF7` for permanent devices, `0xF8` to `0xFB` temporary, and `0xFC` to `0xFF` for visitors. Devices without a permanent address receive a temporary address through system management, which can also set an address by device tag. [Unverified]

#### Application Layer and System Management

- **FAS (Fieldbus Access Sublayer)** provides **Virtual Communication Relationships (VCRs)**:
  - **Client/Server** for acyclic requests such as configuration and parameter access.
  - **Report Distribution** (source/sink) for alarms and event notification, typically to operator stations.
  - **Publisher/Subscriber** for cyclic, scheduled process data. A publisher puts data on the bus once, and all subscribers read it.
- **FMS (Fieldbus Message Specification)** defines the services on VCRs (read, write, information report, and others) for accessing the object dictionary.
- **System Management (SM)** handles device identification, tag and address assignment, function block scheduling, and application clock synchronization. Each device has a unique **Device ID** and a user-assigned **physical device tag**.

#### User Layer: Blocks and Control in the Field

An FF device is modeled as blocks:

| Block | Role |
| --- | --- |
| **Resource Block (RB)** | Device-wide data: identification, health, mode, write lock |
| **Transducer Block (TB)** | Interface to the sensor or actuator hardware, calibration, linearization |
| **Function Block (FB)** | Standardized signal processing and control algorithms |

Standard function blocks include AI (Analog Input), AO (Analog Output), DI, DO, PID, ML (Manual Loader), BG (Bias/Gain), RA (Ratio), SC (Signal Characterizer), IS (Input Selector), AR (Arithmetic), and others. **Flexible Function Blocks (FFB)** support discrete and hybrid control, mainly on HSE.

```mermaid
flowchart LR
    S["Sensor"] --> TB["Transducer Block"]
    TB --> AI["AI Function Block"]
    AI -->|"OUT value and status"| PID["PID Function Block"]
    PID -->|"OUT value and status"| AO["AO Function Block"]
    AO --> TB2["Transducer Block of valve positioner"]
    TB2 --> V["Actuator"]
    RB1["Resource Block of transmitter"] -.-> TB
    RB2["Resource Block of positioner"] -.-> TB2
```

Every block input and output is a **value plus status** pair. The status byte encodes:

$$\text{status} = (Q \ll 6) + (S \ll 2) + L$$

with quality $Q$ (0 Bad, 1 Uncertain, 2 Good non-cascade, 3 Good cascade), sub-status $S$ (4 bits), and limits $L$ (0 not limited, 1 low limited, 2 high limited, 3 constant).

**Block modes** are set per block: OOS (out of service), IMan (initialization manual), LO (local override), Man, Auto, Cas (cascade), RCas (remote cascade), and ROut (remote output). A PID block in cascade mode takes its setpoint from an upstream block, with back-calculation signals preventing integrator windup.

#### Scheduling and the Macrocycle

The LAS repeats a configured **link schedule** every **macrocycle**. The schedule contains the scheduled communications (CDs) and the start times of function block execution inside each device. Time not used by scheduled traffic is **unscheduled time**, used for token passing (alarms, trends, parameter access) and live list maintenance.

$$U_{sched} = \frac{T_{sched}}{T_{macro}}, \qquad T_{unsched} = T_{macro} - T_{sched}$$

For a control loop with blocks chained across devices, the macrocycle must satisfy

$$T_{macro} \ge \sum_{j \in \text{chain}} \left(T_{FB,j} + T_{comm,j}\right)$$

**Example (assumed values):** an AI block in a transmitter runs 30 ms, a publish takes about 7 ms (CD of roughly 7 bytes is about 1.8 ms, the publisher frame of roughly 13 bytes is about 3.3 ms, plus gaps), and the PID (40 ms) and AO (30 ms) blocks execute in the valve positioner:

$$T_{chain} = 30 + 7 + 40 + 30 = 107\ \text{ms}$$

If six similar loops share the segment, scheduled traffic is about $6\cdot 7 = 42\ \text{ms}$. With $T_{macro} = 250\ \text{ms}$, $U_{sched} = 16.8\%$, leaving ample unscheduled time. [Inference: real function block execution times and frame times are device and stack dependent, so use the configuration tool's computed schedule.]

```mermaid
sequenceDiagram
    participant LAS as Link Active Scheduler
    participant TX as Transmitter with AI block
    participant VP as Valve positioner with PID and AO
    Note over LAS,VP: Macrocycle start
    TX->>TX: Execute AI block
    LAS->>TX: CD for AI.OUT
    TX-->>VP: Publish AI.OUT with status
    VP->>VP: Execute PID block, then AO block
    LAS->>VP: PT in unscheduled window
    VP-->>LAS: Alarms, trends, client server traffic
    LAS->>TX: PN to probe next live list address
    LAS->>LAS: TD for time distribution
    Note over LAS,VP: Idle until next macrocycle
```

**Key Points**

- **Control in the field** means that PID loops continue to run in the instruments even if the host or the LAS host card fails, provided a backup LAS exists on the segment.
- Scheduled traffic is deterministic and unaffected by unscheduled load, but the schedule must be regenerated when blocks or devices change.
- The segment is time-synchronized through TD, so timestamps for alarms and events are consistent.

#### Device Description and Integration

Each FF device ships with a **DD** (binary `.ffo` and symbol `.sym` files, generated from EDDL source) and a **CFF** (Capabilities File) that describes supported blocks, VCRs, and timing. Host systems use them for offline configuration. FDI packages are replacing DD-only approaches in newer systems.

#### HSE and Linking Devices

**HSE (High Speed Ethernet)** is a 100 Mbit/s Ethernet backbone for FF, running on UDP and TCP over IP. It connects **linking devices** (gateways between H1 segments and HSE), controllers, and workstations. HSE supports redundancy and flexible function blocks. A linking device acts as an H1 host and LAS and provides the H1 data to the HSE network.

#### Commissioning and Diagnostics

1. **Verify the segment:** DC supply voltage, termination, cable shield integrity, and signal level at the device (about 0.75 to 1.0 V peak-to-peak).
2. **Commission devices:** assign physical device tags and addresses from the host.
3. **Configure blocks:** set the block mode, scaling, alarm limits, and linkages.
4. **Generate and download the schedule**, then bring the blocks to Auto.
5. **Monitor:** use a fieldbus analyzer or the host diagnostic tool to check signal quality, noise, communication errors, and the live list.

### PROFIBUS PA

#### Origins and Standards

- **PROFIBUS** (Process Field Bus) is defined by PI. **PROFIBUS DP** (Decentralized Periphery) is the cyclic I/O protocol for factory automation, and **PA** (Process Automation) adapts it for process instruments.
- PROFIBUS is standardized in IEC 61158 Type 3 and IEC 61784-1 CPF 3. PROFIBUS PA is profile CP 3/2. Its physical layer is IEC 61158-2 (MBP), the same as FF H1.
- The application profile is the **PROFIBUS PA Profile for Process Control Devices** (version 3.x). [Unverified: exact sub-version in current use; verify with PI documentation.]

**Refresher: PROFIBUS DP master classes.** A **Class 1 master** (typically the PLC or DCS controller) performs cyclic data exchange with its assigned slaves. A **Class 2 master** (an engineering or asset management station) performs acyclic parameterization and diagnostics. DP-V1 added acyclic read and write services for both master classes, and DP-V2 added isochronous features that PA does not use.

#### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img" font-family="sans-serif">
<title>PROFIBUS PA Network Architecture (svg_diagram)</title>
<rect width="800" height="300" fill="#ffffff" />
<text x="400" y="20" text-anchor="middle" font-size="15" font-weight="bold">PROFIBUS PA Network Architecture (svg_diagram)</text>
<rect x="60" y="34" width="140" height="40" fill="#4e79a7" stroke="#222" />
<text x="130" y="58" text-anchor="middle" font-size="12" fill="#fff">DP Master Class 1</text>
<rect x="220" y="34" width="130" height="40" fill="#b07aa1" stroke="#222" />
<text x="285" y="58" text-anchor="middle" font-size="12" fill="#fff">Master Class 2</text>
<line x1="130" y1="74" x2="130" y2="95" stroke="#222" stroke-width="2" />
<line x1="285" y1="74" x2="285" y2="95" stroke="#222" stroke-width="2" />
<line x1="40" y1="95" x2="340" y2="95" stroke="#222" stroke-width="4" />
<text x="190" y="115" text-anchor="middle" font-size="11">PROFIBUS DP (RS-485)</text>
<rect x="340" y="70" width="110" height="50" fill="#edc948" stroke="#222" />
<text x="395" y="92" text-anchor="middle" font-size="12">Segment coupler</text>
<text x="395" y="108" text-anchor="middle" font-size="12">or link</text>
<line x1="450" y1="95" x2="744" y2="95" stroke="#222" stroke-width="4" />
<rect x="452" y="86" width="14" height="18" fill="#e15759" stroke="#222" />
<rect x="744" y="86" width="14" height="18" fill="#e15759" stroke="#222" />
<text x="600" y="80" text-anchor="middle" font-size="11">PA trunk (MBP, 31.25 kbit/s, bus powered)</text>
<rect x="440" y="140" width="345" height="115" fill="none" stroke="#555" stroke-dasharray="6,4" />
<text x="612" y="156" text-anchor="middle" font-size="11">Field area (Ex zone possible, FISCO)</text>
<line x1="505" y1="95" x2="505" y2="175" stroke="#222" stroke-width="2" />
<line x1="610" y1="95" x2="610" y2="175" stroke="#222" stroke-width="2" />
<line x1="715" y1="95" x2="715" y2="175" stroke="#222" stroke-width="2" />
<rect x="455" y="175" width="100" height="50" fill="#59a14f" stroke="#222" />
<text x="505" y="196" text-anchor="middle" font-size="12" fill="#fff">Pressure TX</text>
<text x="505" y="212" text-anchor="middle" font-size="11" fill="#fff">address 5</text>
<rect x="560" y="175" width="100" height="50" fill="#59a14f" stroke="#222" />
<text x="610" y="196" text-anchor="middle" font-size="12" fill="#fff">Flow meter</text>
<text x="610" y="212" text-anchor="middle" font-size="11" fill="#fff">address 6</text>
<rect x="665" y="175" width="100" height="50" fill="#59a14f" stroke="#222" />
<text x="715" y="196" text-anchor="middle" font-size="12" fill="#fff">Positioner</text>
<text x="715" y="212" text-anchor="middle" font-size="11" fill="#fff">address 7</text>
<text x="400" y="285" text-anchor="middle" font-size="12">Terminators (100 Ω + 1 µF) at both trunk ends; the coupler or link supplies segment power</text>
</svg>

**Coupling options:**

| Option | Behavior |
| --- | --- |
| **Segment coupler** | A physical layer converter between RS-485 (DP) and MBP (PA). It is transparent to the protocol, so the DP side must run at a fixed low bit rate, commonly 45.45 kbit/s (some couplers also support 93.75 kbit/s). [Unverified: supported rates differ per product] |
| **Link** | A gateway acting as a DP slave on the upper network and as a master on the PA segment. The DP side can run at high speeds (up to 12 Mbit/s), because the link decouples the two bus speeds and caches PA data |

**Key Points**

- With couplers, the whole PA cycle sits inside the DP cycle at low speed, which suits small installations. With links, large plants can combine a fast DP backbone with many PA segments.
- Both options commonly offer **redundant** versions (redundant couplers or links, and ring redundancy on the DP side).
- DP addresses (0 to 125 for slaves) are shared across the whole DP network, including PA devices behind couplers. Links consume only one DP address for the link itself plus one per PA device, depending on the design.

#### Physical Layer and Ex Considerations

PROFIBUS PA uses **MBP** (Manchester Bus Powered) as described for FF H1: 31.25 kbit/s, Manchester coding, a two-wire shielded twisted pair carrying both data and power, up to 32 devices per segment and 1900 m with Type A cable in non-IS installations. In intrinsically safe applications, **MBP-IS** with the FISCO model restricts the number of devices (typically a handful, depending on current consumption), the trunk length (commonly 1000 m), and the spur length (commonly 30 m). [Unverified: confirm against the certificates and PI installation guidelines.]

#### Communication Services

- **Cyclic data exchange** (DP-V0): the Class 1 master exchanges input and output data with each slave in turn at the DP cycle rate. For PA devices, the cyclic data are the **measured value or setpoint as a 5-byte structure**: a 4-byte IEEE 754 floating point value followed by a 1-byte status.
- **Acyclic services** (DP-V1): MSAC_C1 (Class 1) and MSAC_C2 (Class 2) read and write services use **slot and index** addressing. Function numbers are `0x5E` for read and `0x5F` for write. Acyclic services are used for parameterization, calibration, diagnostics, and asset management.
- **Diagnostics and alarms:** standard diagnosis messages (device hardware faults, extended diagnosis) and DP-V1 alarms (process, diagnostic, update). Many devices map their status to NAMUR NE107.

#### PA Device Profile and Blocks

A PA device follows the profile's block model:

| Block | Role |
| --- | --- |
| **Physical Block (PB)** | Device identification, hardware and software revisions, write protection, device-level diagnostics |
| **Transducer Block (TB)** | Sensor and actuator specific parameters, calibration, units |
| **Function Block (FB)** | Standardized functions: Analog Input (AI), Analog Output (AO), Discrete Input (DI), Discrete Output (DO), Totalizer |

Slot 0 typically holds the Physical Block and management objects, and further slots hold the transducer and function blocks, each accessible by index through DP-V1. [Inference: exact slot allocation is device specific and described in the GSD and the device manual.]

Control loops in PROFIBUS PA run in the **host controller** (DP master), not in the field devices. This differs from the FF "control in the field" model.

#### Cyclic Value and Status Byte

The 5-byte AI cyclic input carries the value and the status. The status byte follows the same layout as in FF:

| Bits | Field |
| --- | --- |
| 7 to 6 | Quality: 0 Bad, 1 Uncertain, 2 Good (non-cascade), 3 Good (cascade) |
| 5 to 2 | Sub-status |
| 1 to 0 | Limits (0 not limited, 1 low limited, 2 high limited, 3 constant) |

Common values are `0x80` (Good, OK), `0x0C` (Bad, device failure), and `0x10` (Bad, sensor failure). [Unverified: the exact set of status codes and their use depends on the profile version; confirm in the PA profile specification.]

```python
import struct

QUALITY = {0: "Bad", 1: "Uncertain", 2: "Good", 3: "Good (cascade)"}
LIMITS = {0: "not limited", 1: "low limited", 2: "high limited", 3: "constant"}

def decode_pa_input(five_bytes: bytes) -> dict:
    """Decode the 5-byte PA analog value: IEEE 754 float (big endian) + status byte."""
    value = struct.unpack(">f", five_bytes[:4])[0]
    status = five_bytes[4]
    return {
        "value": value,
        "quality": QUALITY[(status >> 6) & 0x3],
        "substatus": (status >> 2) & 0xF,
        "limits": LIMITS[status & 0x3],
    }

print(decode_pa_input(bytes.fromhex("41C8000080")))   # 25.0, good
print(decode_pa_input(bytes.fromhex("000000000C")))   # bad, sub-status 3
```

**Output:**

```plaintext
{'value': 25.0, 'quality': 'Good', 'substatus': 0, 'limits': 'not limited'}
{'value': 0.0, 'quality': 'Bad', 'substatus': 3, 'limits': 'not limited'}
```

For sub-status 3 in the Bad category, the FF/PA-style coding means "device failure".

#### Device Integration: GSD, EDD, FDI

- **GSD (General Station Description)** is a text file that tells the DP master how to configure the device for cyclic exchange: supported baud rates, identification number, and the available modules (for example AI, AO, Totalizer) with their configuration identifier bytes. For example, an AI module is commonly configured with identifier `0x94` (input, 5 bytes, consistent over the whole length). [Unverified: confirm in the GSD of the device used.]
- **EDD, FDI, and DTM** packages handle acyclic parameterization and diagnostics through the Class 2 master or a host tool.
- The device's **identification number** selects the GSD. PA devices can often be set to a profile-specific identification number (generic behavior) or the manufacturer-specific one (full functionality).

#### PA Cycle Time

Per PA device, a Data_Exchange transaction consists of a request and a response telegram. Assuming a request of about 12 bytes on MBP (9 bytes of SD2 framing plus preamble and delimiters) and a response of about 17 bytes (the same framing plus the 5-byte AI value):

$$T_{dev} \approx (12 + 17)\cdot 256\ \mu s \approx 7.4\ \text{ms} + T_{gaps}$$

With turnaround and idle times of about 2 to 3 ms, this is roughly 10 ms per device, so

$$T_{PA} \approx N\cdot T_{dev}$$

**Example:** 20 devices give about 200 ms for one PA cycle. [Inference: measured cycle times depend on the coupler or link, device response times, and the acyclic load.] A link delivers data at the DP rate from its cache, so the DP cycle can be much shorter than the PA cycle, but the data freshness is bounded by the PA cycle.

### Comparison

| Aspect | HART | FOUNDATION Fieldbus H1 | PROFIBUS PA |
| --- | --- | --- | --- |
| Organization | FieldComm Group | FieldComm Group | PI |
| IEC standard | 61158 Type 20, 61784-1 CPF 9 | 61158 Type 1, 61784-1 CP 1/1 | 61158 Type 3, 61784-1 CP 3/2 |
| Physical layer | Bell 202 FSK on 4–20 mA | IEC 61158-2, Manchester, 31.25 kbit/s | IEC 61158-2 (MBP), 31.25 kbit/s |
| Bus power | Loop powered (analog) | Yes (9 to 32 V) | Yes (9 to 32 V) |
| Digital data rate | 1200 bit/s | 31.25 kbit/s | 31.25 kbit/s (coupler or link to DP) |
| Topology | Point-to-point, multidrop | Bus with spurs, tree | Bus with spurs, tree |
| Devices per segment | 1 (point-to-point), up to 15 or 63 (multidrop) | Up to 32 | Up to 32 |
| Medium access | Master/slave polling, burst | LAS: scheduled CD plus token passing | DP master polling through coupler or link |
| Control location | Host (analog loop) | In the field or in the host | Host controller |
| Cyclic data model | Variables over commands | Publisher/subscriber, value plus status | 5-byte value plus status |
| Safety extension | HART devices in SIS with analog trip current (digital data for diagnostics) | FF SIS (safety instrumented function blocks, black channel) [Unverified] | PROFIsafe over DP (black channel) |
| Typical strength | Retrofit, diagnostics on 4–20 mA | Control in the field, rich blocks | Integration with PROFIBUS DP and PLC world |
| Typical limitation | Slow, no scheduling | Complex engineering, schedule management | Control not distributed, coupler speed limits |

### Selection, Migration, and Ethernet-APL

**Key Points**

- **HART** fits plants with existing 4–20 mA infrastructure that want diagnostics and configuration with minimal rewiring.
- **FF H1** fits greenfield process plants that want fewer I/O cards, distributed control, and rich block-based data, usually in DCS ecosystems that have mature FF support.
- **PROFIBUS PA** fits plants built around PROFIBUS DP and Siemens-style or other PROFIBUS-centered automation, particularly where a single vendor-neutral ecosystem with PLC integration matters.
- **Ethernet-APL** (Advanced Physical Layer) is an emerging replacement for the process fieldbuses at the physical layer. It uses single-pair Ethernet (IEEE 802.3cg, 10BASE-T1L, 10 Mbit/s full duplex, up to about 1000 m) with power over the same pair and intrinsic-safety capability. It carries protocols such as HART-IP, PROFINET, EtherNet/IP, and OPC UA. [Unverified: product availability and the exact set of supported protocols and power classes evolve; confirm with the APL project documentation.]
- Migration of device descriptions is simpler because EDDL and FDI are shared. Wiring and segment design must still be reworked, so staged migration typically uses gateways and linking devices.

### Security Considerations

- The base protocols of HART, FF H1, and PROFIBUS PA provide no message authentication or encryption. [Inference] Any device with access to the wires, or to a gateway, may be able to read or change parameters.
- Typical countermeasures include controlling physical access to junction boxes and marshalling cabinets, hardware **write-protect** switches or jumpers, software write locks (for example the FF Resource Block WRITE_LOCK parameter), role-based access in the engineering tools, and monitoring of configuration changes (the HART "configuration changed" status bit helps here).
- WirelessHART adds AES-128 based encryption and authentication. HART-IP, FF HSE, and PROFINET-based links need firewalls and segmentation, following IEC 62443 zone and conduit principles.
- Gateways between field networks and enterprise systems (HART multiplexers, linking devices, DP/PA links) are the main attack surface and should be hardened and monitored.

### Troubleshooting Reference

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| HART device does not respond | Loop resistance below about 230 Ω or too high, wrong polling address, noise, device in fixed-current multidrop at a different address | Measure loop resistance and supply voltage, try Command 0 at addresses 0 to 15, check for additional capacitance on long cables |
| HART signal too weak | Shield or ground faults, barriers or isolators that distort the signal, excessive cable capacitance | Check amplitude across the resistor, bypass the isolator for testing |
| FF segment unstable | Missing or doubled terminators, low supply voltage, noisy shield grounding, too many devices | Measure DC voltage at each device (at least 9 V), signal amplitude, noise level, termination |
| FF device not in live list | Address conflict, wiring polarity or spur too long, device in OOS or not commissioned | Check addresses and tags, review the LAS live list, check the spur |
| FF loop not running | Schedule not downloaded, blocks in OOS, linkage missing | Check block modes, regenerate and download the schedule |
| PA device missing | Wrong DP address, wrong GSD or identification number, coupler or link configuration, MBP wiring | Check the DP address in the master and the device, GSD version, signal quality |
| PA value status Bad | Sensor fault, configuration error, device out of service | Read the diagnosis and the Physical Block status, check the transducer block |
| Intermittent errors in all protocols | EMC, ground loops, damaged cable, water ingress in junction boxes | Inspect shields and glands, check insulation, use an analyzer or an oscilloscope |

**Conclusion:** HART, FOUNDATION Fieldbus, and PROFIBUS PA offer three approaches to digital process instrumentation. HART adds a slow digital channel to the 4–20 mA loop, which makes upgrades easy and keeps the analog control path intact. FF H1 combines a scheduled, bus-powered fieldbus with function blocks that allow control to run in the instruments. PROFIBUS PA reuses the PROFIBUS DP protocol and a process device profile on the same intrinsically safe physical layer, connecting to the controller through couplers or links. Understanding loop and segment power budgets, byte and frame timing, addressing, scheduling or polling behavior, status coding, and device description technologies lets engineers design, commission, and diagnose these networks, and plan the move toward Ethernet-APL and digital asset management in Industry 4.0 plants.

**Related Topics**

- Ethernet-APL, single-pair Ethernet (IEEE 802.3cg), and 2-WISE
- Intrinsic safety concepts: FISCO, FNICO, entity parameters, and barriers
- EDDL, FDI (IEC 62769), and FDT/DTM device integration
- NAMUR NE107 device diagnostics and asset management systems
- PROFIBUS DP and PROFIsafe functional safety
- HART-IP and WirelessHART network management
- OPC UA and MQTT gateways for process field data
- Safety instrumented systems (IEC 61511) with digital field devices