## HART Protocol Fundamentals


### Overview

**HART** (Highway Addressable Remote Transducer) is a hybrid analog and digital communication protocol for process instrumentation. It superimposes a low-level digital signal on a conventional 4–20 mA current loop, so a single pair of wires carries both the analog process variable and bidirectional digital data (configuration, diagnostics, additional process variables, device status).

HART was introduced by Rosemount in the 1980s and later became an open protocol. It is maintained by the **FieldComm Group** (which also maintains FOUNDATION Fieldbus and absorbed the HART Communication Foundation). It is standardized in IEC 61158 and IEC 61784 (as a communication profile family) and is the most widely installed digital field protocol in process industries, with a very large installed base of devices worldwide.

The key idea is **backward compatibility**: existing 4–20 mA wiring, power supplies, and analog input cards continue to work, while HART-aware tools gain access to the digital data on the same wires.

**Key Points**

- HART uses **Bell 202 frequency-shift keying (FSK)**: 1200 Hz represents logic 1 and 2200 Hz represents logic 0, at 1200 bit/s.
- The FSK signal has a **zero average value**, so it does not disturb the DC analog current.
- Communication is **master/slave** (command/response). Up to two masters (a primary and a secondary) can be present.
- Devices can operate in **point-to-point** mode (analog + digital) or **multidrop** mode (digital only, up to 63 devices in HART 5 and later versions).
- Data is organized around **universal**, **common practice**, and **device-specific** commands, plus a **Device Description (DD/EDD)** for tool-independent device support.
- The current major protocol revision in common use is **HART 7** (HART 5, 6, and 7 are widely deployed). Exact feature sets vary by revision and device.
- **WirelessHART** (IEC 62591) is a separate wireless mesh protocol that reuses HART's application layer and command set.

---

### Where HART Fits in an Industrial Network

```mermaid
flowchart LR
    TX["HART Field Device: Transmitter / Positioner"] -->|"4-20 mA + FSK"| AI["HART-capable I/O Module or Multiplexer"]
    AI --> CTRL["PLC / DCS Controller"]
    AI --> GW["HART Gateway / Multiplexer"]
    GW -->|"Ethernet: Modbus TCP, EtherNet/IP, PROFINET, OPC UA"| AMS["Asset Management System"]
    HH["Handheld Communicator (Secondary Master)"] -.->|"Clip-on across loop"| TX
    PC["PC + HART Modem (USB / Bluetooth)"] -.->|"Across loop resistor"| TX
    CTRL --> HMI["Operator HMI / SCADA"]
```

In practice, HART provides two data paths from the same field device:

1. The **analog path** (4–20 mA) used by the control system for real-time control.
2. The **digital path** (FSK) used by asset management, configuration tools, and diagnostics.

---

### Physical Layer

#### Bell 202 FSK Modulation

| Parameter | Value |
| --- | --- |
| Modulation | Frequency-shift keying (Bell 202 standard) |
| Logic 1 (Mark) | 1200 Hz |
| Logic 0 (Space) | 2200 Hz |
| Data rate | 1200 bit/s |
| Signal amplitude (current mode) | About 0.5 mA peak-to-peak (typically $\pm 0.25$ mA) |
| Signal amplitude (voltage mode) | About 120 mV minimum receive threshold, 400 mV to 600 mV transmitted by a master (typical, per the physical-layer specification) |
| Character format | 1 start bit, 8 data bits, 1 odd-parity bit, 1 stop bit (11 bits per byte) |
| Phase | Continuous-phase FSK |

Because the FSK waveform is a continuous-phase sine wave with equal time spent at each frequency in the long term and zero DC offset, its **average current is zero**. A receiver (or analog input card) that averages over many cycles does not see the HART signal as a change in the 4–20 mA value.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-label="HART FSK signal superimposed on 4-20 mA (svg_diagram)" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="2">
<title>HART FSK Signal Superimposed on 4-20 mA (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor" stroke="none">HART FSK on Analog Current (svg_diagram)</text>
<line x1="60" y1="40" x2="60" y2="260" />
<line x1="60" y1="260" x2="690" y2="260" />
<text x="20" y="150" fill="currentColor" stroke="none" transform="rotate(-90 20 150)" text-anchor="middle">Loop current</text>
<text x="375" y="288" text-anchor="middle" fill="currentColor" stroke="none">Time</text>
<line x1="60" y1="150" x2="690" y2="150" stroke-dasharray="6 4" stroke-width="1" />
<text x="695" y="154" fill="currentColor" stroke="none">DC level (e.g. 12 mA)</text>
<path stroke-width="1.5" d="M 70 150 L 80 150 C 83 130, 87 130, 90 150 C 93 170, 97 170, 100 150 C 103 130, 107 130, 110 150 C 113 170, 117 170, 120 150 C 123 130, 127 130, 130 150 C 133 170, 137 170, 140 150 C 143 130, 147 130, 150 150 C 153 170, 157 170, 160 150 C 163 130, 167 130, 170 150 C 173 170, 177 170, 180 150 C 183 130, 187 130, 190 150 C 193 170, 197 170, 200 150 C 202 130, 204 130, 206 150 C 208 170, 210 170, 212 150 C 214 130, 216 130, 218 150 C 220 170, 222 170, 224 150 C 226 130, 228 130, 230 150 C 232 170, 234 170, 236 150 C 238 130, 240 130, 242 150 C 244 170, 246 170, 248 150 C 250 130, 252 130, 254 150 C 256 170, 258 170, 260 150 C 262 130, 264 130, 266 150 C 268 170, 270 170, 272 150 C 274 130, 276 130, 278 150 C 280 170, 282 170, 284 150 C 286 130, 288 130, 290 150 C 292 170, 294 170, 296 150 L 300 150" />
<text x="140" y="115" text-anchor="middle" fill="currentColor" stroke="none">1200 Hz = "1"</text>
<text x="255" y="115" text-anchor="middle" fill="currentColor" stroke="none">2200 Hz = "0"</text>
<text x="500" y="100" fill="currentColor" stroke="none">Amplitude is about 0.5 mA p-p</text>
<text x="500" y="118" fill="currentColor" stroke="none">Mean value is zero, so the analog</text>
<text x="500" y="136" fill="currentColor" stroke="none">4-20 mA value is not shifted</text>
<line x1="470" y1="110" x2="320" y2="145" stroke-width="1" />
</svg>

#### Modes of Signaling

| Mode | Description |
| --- | --- |
| **Current mode** | A slave device modulates its current output across the loop (the usual way a transmitter responds) |
| **Voltage mode** | A master or device modulates voltage across a loop resistance; the receiver detects the resulting voltage across a load |

In practice, a field device acts as a **current source** that varies loop current by about $\pm 0.25$ mA. The signal develops a voltage across the loop's total resistance:

$$V_{HART} = I_{pp} \times R_{loop}$$

**Example**

With $I_{pp} = 0.5\ \text{mA}$ and $R_{loop} = 250\ \Omega$:

$$V_{HART} = 0.0005 \times 250 = 0.125\ \text{V} = 125\ \text{mV}$$

This is above the typical minimum receive threshold of about $120\ \text{mV}$, but with little margin, which is why a loop resistance of at least about $230\ \Omega$ is generally required (see below).

#### Loop Resistance and Impedance Requirements

HART needs a defined resistance in the loop for the signal voltage to develop, and an upper limit so the DC supply can still drive 20 mA and the signal is not excessively attenuated.

| Quantity | Typical Guidance |
| --- | --- |
| Minimum loop resistance (communication) | About $230\ \Omega$ (often a $250\ \Omega$ resistor is used) |
| Maximum loop resistance | Limited by supply voltage and the transmitter's minimum operating voltage; physical-layer limits are commonly cited at about $1100\ \Omega$ |
| Minimum loop supply | Must satisfy the voltage budget below |

The supply voltage must cover the transmitter's minimum operating voltage plus all voltage drops at the maximum loop current:

$$V_{supply} \ge V_{tx,min} + I_{max} \times R_{loop}$$

**Example**

For $V_{tx,min} = 10.5\ \text{V}$, $I_{max} = 22\ \text{mA}$ (allowing for NAMUR alarm levels), and $R_{loop} = 250 + 40 = 290\ \Omega$:

$$V_{supply} \ge 10.5 + 0.022 \times 290 = 10.5 + 6.38 = 16.88\ \text{V}$$

A 24 V supply therefore provides adequate margin. The maximum permissible loop resistance for the same transmitter and supply is:

$$R_{max} = \frac{V_{supply} - V_{tx,min}}{I_{max}} = \frac{24 - 10.5}{0.022} \approx 614\ \Omega$$

Real devices publish their own load-line (operating region) charts, which take precedence.

#### Cable Length and Capacitance

Cable capacitance and resistance attenuate and distort the FSK signal. The achievable cable length depends on cable type, device capacitance, and number of devices. Commonly cited guidance for single-pair shielded twisted cable:

| Cable | Approximate Maximum Length (point-to-point) |
| --- | --- |
| 24 AWG (about 0.2 mm²) shielded twisted pair, low capacitance | About 1500 m |
| 18 AWG (about 0.8 mm²) low-capacitance shielded pair | Up to about 3000 m |

[Inference: these are typical rules of thumb; the actual limit depends on the total network capacitance, the network resistance, and the combined device and cable characteristics specified in the HART physical-layer requirements.] The relationship is often expressed through a network **time constant** consideration, where the loop's resistance and total capacitance form a low-pass filter:

$$f_c = \frac{1}{2\pi R C}$$

**Example**

For $R = 250\ \Omega$ and $C = 100\ \text{nF}$ total network capacitance:

$$f_c = \frac{1}{2\pi \times 250 \times 100\times10^{-9}} \approx 6366\ \text{Hz}$$

That cutoff is comfortably above the 2200 Hz space frequency. Higher capacitance or resistance moves the cutoff down toward the signaling band and degrades signal amplitude, so cable length must be reduced.

#### Interaction with Isolators, Barriers, and Filters

- Intrinsic-safety barriers and signal isolators must be **HART-transparent**. Some analog isolators and low-pass filters intended for noise suppression remove the 1200/2200 Hz signal.
- Loop-powered displays and indicators add series impedance and capacitance that must be included in the loop analysis.
- Surge protectors add capacitance and series resistance, and should be rated for HART use.
- Analog input modules without HART support still work for the 4–20 mA value because the FSK averages to zero, but they cannot read the digital data.

---

### Network Topologies and Operating Modes

#### Point-to-Point Mode

One field device is connected to one host or I/O channel. The loop carries a valid 4–20 mA analog signal **and** the digital HART signal at the same time. The device's **polling address is 0**.

This is the most common configuration in plants because the analog signal continues to drive control and the digital data supplements it.

#### Multidrop Mode

Several devices share one wire pair. Each device has a unique polling address, and the **analog loop current is fixed** (commonly 4 mA per device) so that the analog signal no longer carries process information. All process data is communicated digitally.

| Parameter | Value |
| --- | --- |
| Polling address range (HART 5 and later) | 0–63 (address 0 normally means point-to-point; non-zero addresses fix the current) |
| Polling address range (HART 4 and earlier) | 0–15 |
| Fixed current per device | Typically 4 mA (some devices 0 mA in specific configurations) |
| Practical device count | Often limited to fewer than the theoretical 63 by cable, power, and update rate |

**Example (power check)**

For a multidrop segment of 8 devices drawing 4 mA each (fixed current):

$$I_{total} = 8 \times 4\ \text{mA} = 32\ \text{mA}$$

The supply and loop resistance must be sized for 32 mA, not 20 mA.

**Update rate considerations:** a HART transaction (request and response) takes roughly 500 ms in typical conditions. Multidrop networks that poll many devices will therefore have update periods of several seconds, making multidrop unsuitable for fast control. [Inference: exact timing depends on command length, device response delay, and master turn-around.]

```mermaid
flowchart TD
    subgraph P2P["Point-to-Point (Address 0)"]
        A1["Device"] --- A2["4-20 mA analog + HART digital"] --- A3["Host / AI card"]
    end
    subgraph MD["Multidrop (Addresses 1..63)"]
        B1["Device addr 1"] --- BUS["Shared 2-wire loop with fixed current per device"]
        B2["Device addr 2"] --- BUS
        B3["Device addr N"] --- BUS
        BUS --- B4["Host: digital polling only"]
    end
```

#### Burst Mode

In **burst mode** a slave device repeatedly transmits a response message (for example Command 1 or Command 3) without being polled. A master receives the stream while still being allowed to issue commands between bursts. This increases the digital update rate (to about 2–3 updates per second) and is most commonly used for dedicated monitoring of a single device. HART 7 supports multiple burst messages and triggered burst conditions (on a change in value or a threshold crossing). Behavior depends on device and revision.

#### Masters

HART supports up to two masters:

| Master | Typical Role |
| --- | --- |
| **Primary master** | The control or asset-management host (DCS, PLC, multiplexer) |
| **Secondary master** | A handheld communicator or a laptop with a HART modem |

The master address bit in the frame allows a device to direct its reply to the master that sent the command. Masters coordinate through **timing** rules (a master must wait for a response or a time-out before initiating another transaction, and the secondary master has an extra delay slot) to avoid collisions. HART uses no explicit arbitration; correct timing keeps both masters from transmitting simultaneously.

---

### Data Link Layer: Frame Structure

A HART message (also called a frame or telegram) is a sequence of 11-bit characters (start, 8 data, odd parity, stop).

```mermaid
flowchart LR
    P["Preamble (5-20 bytes of 0xFF)"] --> D["Delimiter (1 byte)"]
    D --> A["Address (1 or 5 bytes)"]
    A --> E["Expansion (0-3 bytes)"]
    E --> C["Command (1 byte)"]
    C --> L["Byte Count (1 byte)"]
    L --> S["Status (response only: 2 bytes)"]
    S --> DA["Data (0-N bytes)"]
    DA --> CK["Checksum (1 byte)"]
```

#### Field Description

| Field | Size | Description |
| --- | --- | --- |
| **Preamble** | 5–20 bytes of `0xFF` | Lets the receiver synchronize its modem and carrier detection. The master typically uses 5 or more; a device may request a longer preamble through its configuration |
| **Start Delimiter** | 1 byte | Identifies the frame type (STX, ACK, or BACK) and whether the address is short (1 byte) or long (5 bytes) |
| **Address** | 1 byte (short frame) or 5 bytes (long frame) | Identifies the target device and the master (primary or secondary) |
| **Expansion bytes** | 0–3 bytes | Reserved for future use; count is indicated in the delimiter |
| **Command** | 1 byte | Command number (0–253 and expanded in HART 6/7 with 16-bit command numbers using command 31) |
| **Byte Count** | 1 byte | Number of status and data bytes that follow |
| **Response Code / Status** | 2 bytes (responses only) | Response code (first byte) and device status (second byte) |
| **Data** | Variable | Command parameters or response values |
| **Checksum (Longitudinal parity)** | 1 byte | XOR of all bytes from the start delimiter to the last data byte |

#### Delimiter Values

| Frame Type | Short Address | Long Address |
| --- | --- | --- |
| Master to slave request (STX) | `0x02` | `0x82` |
| Slave to master response (ACK) | `0x06` | `0x86` |
| Burst frame (BACK) | `0x01` | `0x81` |

The most significant bit of the delimiter distinguishes long frame (set) from short frame (clear). Delimiter bits 6–5 indicate the number of expansion bytes in newer revisions.

#### Addressing

**Short-frame addressing (1 byte):**

- Bit 7: Master address (1 = primary master, 0 = secondary master).
- Bit 6: Burst mode flag (set by a slave when it is in burst mode).
- Bits 5–0: Polling address (0–63).

**Long-frame addressing (5 bytes, also called the unique identifier):**

- The first byte contains the master bit, burst bit, and the high 6 bits of the manufacturer ID. In HART 5/6/7 the manufacturer ID is 1 byte (with the most significant bits masked) and the **Device Type** is 1 byte.
- The remaining 3 bytes are the **Device ID** (unique serial-like number).

Combined, manufacturer ID + device type + device ID give a globally unique identifier. The **Command 0** response returns these values, allowing a master to discover a device's long address. In HART 7, the expanded device type uses 2 bytes (including the manufacturer ID in a combined arrangement), and the unique identifier remains 5 bytes in the frame.

#### Checksum

The checksum is a longitudinal (XOR) parity over all bytes in the frame, from the delimiter to the last data byte. Together with the per-character odd parity, this provides basic error detection.

$$Checksum = B_0 \oplus B_1 \oplus \dots \oplus B_{n}$$

**Example**

Python code to build a Command 0 request in short-frame format (point-to-point, polling address 0, primary master):

```python
def hart_checksum(frame_bytes):
    cs = 0
    for b in frame_bytes:
        cs ^= b
    return cs

def build_short_frame_cmd0(polling_addr=0, primary_master=True, preamble_len=5):
    preamble = [0xFF] * preamble_len
    delimiter = 0x02  # STX, short frame
    address = (0x80 if primary_master else 0x00) | (polling_addr & 0x3F)
    command = 0x00     # Universal Command 0: Read Unique Identifier
    byte_count = 0x00  # No data bytes in the request
    body = [delimiter, address, command, byte_count]
    checksum = hart_checksum(body)
    return bytes(preamble + body + [checksum])

frame = build_short_frame_cmd0()
print(" ".join(f"{b:02X}" for b in frame))
```

**Output**



```
FF FF FF FF FF 02 80 00 00 82
```

The checksum is $0x02 \oplus 0x80 \oplus 0x00 \oplus 0x00 = 0x82$.

#### Response Code and Device Status

Every response contains **two status bytes**:

| Byte | Meaning |
| --- | --- |
| **First byte: Response Code** | If bit 7 is set, a communication error occurred (parity, framing, overrun, checksum, and so on) and the remaining bits identify the error. If bit 7 is clear, the message was received correctly and the lower bits convey a command-specific response code (for example success, parameter out of range, device busy) |
| **Second byte: Device Status** | Summary status of the device, including bits such as field device malfunction, configuration changed, cold start, more status available, loop current fixed, loop current saturated, non-primary variable out of limits, and primary variable out of limits |

The "**More Status Available**" bit directs the master to read detailed status with Command 48 (Read Additional Device Status) for device-specific diagnostics. The "**Configuration Changed**" flag is set when any device configuration is altered and remains set until a master clears it (Command 38), which supports audit and change-tracking.

#### Timing

HART communication is half-duplex, with defined timing limits between messages:

| Timer | Purpose | Typical Value |
| --- | --- | --- |
| **STO (Slave Time-Out)** | Maximum time a master waits for a slave's response before assuming failure | About 256 ms (HART 5/6/7 defaults; may be adjusted) |
| **RT1 (Primary master)** | Time the primary master waits after the last transaction before it may start a new one | About 305 ms (primary) |
| **RT1 (Secondary master)** | Longer wait for the secondary master so it does not collide with the primary | About 305 ms plus a guard interval, commonly cited as 3 more character times beyond the primary [Inference: values vary slightly between revisions of the data link specification] |
| **HOLD** | Time a master keeps the line after the last transmission | Fixed per specification |
| **RT2** | Time a master waits before sending a retry or another command | Revision-dependent |
| **Burst delay** | Pause between burst messages | Device-dependent |

A single complete request and response typically takes about **500 ms**, giving roughly 2 transactions per second in non-burst operation. [Inference: the exact value depends on frame length and preamble count.]

---

### Application Layer and Command Structure

HART defines the meaning of the data bytes through **commands** grouped into classes.

#### Universal Commands

Universal commands must be implemented by **every** HART device, and give any host basic access to identification and process data.

| Command | Function |
| --- | --- |
| 0 | Read Unique Identifier (manufacturer, device type, revision levels, device ID) |
| 1 | Read Primary Variable (PV) with units |
| 2 | Read Loop Current and Percent of Range |
| 3 | Read Dynamic Variables (PV, SV, TV, QV) and Loop Current |
| 6 | Write Polling Address |
| 7 | Read Loop Configuration |
| 8 | Read Dynamic Variable Classifications |
| 9 | Read Device Variables with Status |
| 11 | Read Unique Identifier by Tag |
| 12 | Read Message |
| 13 | Read Tag, Descriptor, Date |
| 14 | Read Primary Variable Transducer Information |
| 15 | Read Device Information |
| 16 | Read Final Assembly Number |
| 17 | Write Message |
| 18 | Write Tag, Descriptor, Date |
| 19 | Write Final Assembly Number |
| 20 | Read Long Tag |
| 21 | Read Unique Identifier by Long Tag |
| 22 | Write Long Tag |
| 38 | Reset Configuration Changed Flag |
| 48 | Read Additional Device Status |

(Not every number in the 0–127 range is a universal command, and HART 7 adds a few more such as 74, 75, 76, and 77 for I/O system and sub-device support. The list above is representative.)

#### Common Practice Commands

Common practice commands are optional but standardized, so devices that implement them behave consistently. Examples:

| Command | Function |
| --- | --- |
| 33 | Read Device Variables |
| 34 | Write Primary Variable Damping Value |
| 35 | Write Primary Variable Range Values |
| 36 | Set Primary Variable Upper Range Value (Span set) |
| 37 | Set Primary Variable Lower Range Value (Zero set) |
| 40 | Enter/Exit Fixed Current Mode |
| 41 | Perform Device Self Test |
| 42 | Perform Device Reset |
| 43 | Set Primary Variable Zero |
| 44 | Write Primary Variable Units |
| 45 | Trim Loop Current Zero |
| 46 | Trim Loop Current Gain |
| 47 | Write Primary Variable Transfer Function |
| 50 | Read Dynamic Variable Assignments |
| 51 | Write Dynamic Variable Assignments |
| 53 | Write Device Variable Units |
| 54 | Read Device Variable Information |
| 59 | Write Number of Response Preambles |
| 107–109 | Burst mode configuration commands (HART 7) |

#### Device-Specific Commands

Device-specific commands (typically numbered 128–253, and expanded in HART 6/7 with Command 31 for 16-bit command numbers) expose manufacturer-specific functionality such as calibration routines, sensor characterization, and advanced diagnostics. Their meaning is described by the device's **Device Description (DD)**.

#### Command Categories Summary

```mermaid
flowchart TD
    CMD["HART Command Set"] --> UNI["Universal (0-30, 38, 48, ...): required in all devices"]
    CMD --> CP["Common Practice (32-126, ...): optional, standardized"]
    CMD --> DS["Device Specific (128-253, plus expanded numbering): manufacturer-defined"]
    UNI --> U1["Identify, read PV/SV/TV/QV, tag, status"]
    CP --> C1["Range, units, damping, trim, self-test"]
    DS --> D1["Sensor trim, vendor diagnostics, special calibration"]
```

#### Dynamic Variables and Device Variables

HART distinguishes **device variables** from **dynamic variables**:

| Concept | Description |
| --- | --- |
| **Device Variable** | A measured or calculated quantity inside the device (for example sensor temperature, electronics temperature, pressure, flow). Identified by a device variable code |
| **Dynamic Variable** | One of four slots (**PV**, **SV**, **TV**, **QV**) that map to device variables. The PV is always tied to the 4–20 mA loop output in point-to-point mode |

| Dynamic Variable | Meaning |
| --- | --- |
| **PV** | Primary Variable (drives the analog output) |
| **SV** | Secondary Variable |
| **TV** | Tertiary Variable |
| **QV** | Quaternary Variable |

Command 3 returns the loop current plus all four dynamic variables in a single response, making it a popular polling command. In HART 6/7, Command 9 and Command 33 return device variables with units and status.

**Device Variable Status (HART 6/7):** each variable has a **quality** field (Bad, Poor Accuracy, Manual/Fixed, Good) and a **limit status** (not limited, low limited, high limited, constant), which helps hosts judge data validity.

#### Example Command 3 Response Layout



```
Response data bytes (after the 2 status bytes):
  Bytes 0-3  : Loop current (IEEE 754 float, mA)
  Byte  4    : PV units code
  Bytes 5-8  : PV value (IEEE 754 float)
  Byte  9    : SV units code
  Bytes 10-13: SV value (IEEE 754 float)
  Byte  14   : TV units code
  Bytes 15-18: TV value (IEEE 754 float)
  Byte  19   : QV units code
  Bytes 20-23: QV value (IEEE 754 float)
```

Floating-point values are transmitted as big-endian IEEE 754 32-bit numbers.

**Example**

Python code to decode a Command 3 data payload:

```python
import struct

UNITS = {
    32: "degC", 33: "degF", 34: "degR", 35: "K",
    6: "psi", 7: "bar", 8: "mbar", 12: "kPa",
    57: "percent", 39: "mA",
}

def decode_cmd3(payload: bytes):
    # payload = 24 data bytes after the 2 status bytes
    loop_ma = struct.unpack(">f", payload[0:4])[0]
    result = {"loop_current_mA": loop_ma}
    offsets = [4, 9, 14, 19]
    names = ["PV", "SV", "TV", "QV"]
    for name, off in zip(names, offsets):
        unit_code = payload[off]
        value = struct.unpack(">f", payload[off + 1: off + 5])[0]
        result[name] = (value, UNITS.get(unit_code, f"code {unit_code}"))
    return result

# Example payload: loop current 12.0 mA, PV = 5.0 bar (code 7)
payload = (
    struct.pack(">f", 12.0) + bytes([7]) + struct.pack(">f", 5.0) +
    bytes([32]) + struct.pack(">f", 25.5) +
    bytes([32]) + struct.pack(">f", 30.0) +
    bytes([57]) + struct.pack(">f", 50.0)
)
print(decode_cmd3(payload))
```

**Output**



```
{'loop_current_mA': 12.0, 'PV': (5.0, 'bar'), 'SV': (25.5, 'degC'), 'TV': (30.0, 'degC'), 'QV': (50.0, 'percent')}
```

The unit-code table above is a partial illustration; the full list of unit codes is defined by the HART specification (Common Tables).

---

### Device Identification and Revisions

The **Command 0** response provides the identity information that a master uses to select the correct driver or Device Description.

| Field | Purpose |
| --- | --- |
| Manufacturer ID | Registered with FieldComm Group |
| Device Type | Unique per manufacturer and model |
| Device ID | Unique serial-like identifier |
| Universal Command Revision | Which revision of the universal command set the device implements (for example 5, 6, or 7) |
| Device Revision | Revision of the device's own command set |
| Software Revision, Hardware Revision | Firmware and hardware versions |
| Minimum Preambles | How many preamble bytes the device requires from the master |
| Number of Response Preambles | How many the device sends |
| Device Flags | Capability flags (for example multi-sensor, EEPROM control, protocol bridge) |

The **tag** (up to 8 packed-ASCII characters in the short tag, and up to 32 ISO Latin-1 characters in the HART 6/7 long tag) provides a human-readable device name. Because packed-ASCII characters use 6 bits each, 8 characters occupy 6 bytes.

#### HART Revisions

| Revision | Notable Characteristics |
| --- | --- |
| HART 4 | Polling addresses 0–15, earlier command set |
| HART 5 | Widely deployed; polling addresses 0–63; established the universal, common-practice, and device-specific model |
| HART 6 | Long tags (32 characters), device variable status, additional variable support, expanded device types |
| HART 7 | Multiple burst messages, event notification, WirelessHART support commands, improved time-stamping, expanded command number space, and enhanced security-related and diagnostic features [Inference: some features are optional and not implemented by all HART 7 devices] |

Hosts generally support multiple revisions simultaneously. A host that only supports revision 5 can often still communicate with HART 7 devices through the universal command subset, though advanced features may be unavailable.

---

### Device Description Technology

HART's usefulness for configuration rests on tool-independent device descriptions.

| Technology | Description |
| --- | --- |
| **DD (Device Description)** | A file written in **DDL (Device Description Language)** that describes a device's variables, commands, menus, and methods. Compiled into a binary `.fm6`, `.fm8`, or `.fms` file depending on the HART revision |
| **EDD (Electronic Device Description)** | The IEC 61804-3 standardized form; EDDL is shared with PROFIBUS and FOUNDATION Fieldbus in part |
| **DTM (Device Type Manager)** | A FDT/DTM driver, a Windows-based component that plugs into an FDT frame application (often for richer graphical configuration) |
| **FDI (Field Device Integration)** | IEC 62769 technology that combines EDD-based device packages with optional UI plug-ins. Positioned as a platform-independent successor to separate EDD and DTM approaches |
| **Generic / universal driver** | A host's fallback that uses only universal and common practice commands |

A host without the DD for a specific device model can still use universal commands (read PV, tag, status) but cannot properly present device-specific parameters.

---

### Typical Configuration and Maintenance Tasks via HART

| Task | Notes |
| --- | --- |
| Read the PV, SV, TV, QV | Universal commands 1, 2, 3 |
| Set tag, long tag, descriptor, message, date | Commands 18, 22, 17 (documentation within the device) |
| Re-range the transmitter (LRV and URV) | Command 35, or "apply values" with Commands 36 and 37 using a real input |
| Change damping | Command 34 (affects both the digital and analog output) |
| Change engineering units and transfer function | Commands 44, 47 (for example linear versus square root for DP flow) |
| **Loop current trim (D/A trim)** | Commands 45 (zero) and 46 (gain), used to align the device's analog output with a reference milliammeter |
| **Sensor trim** | Device-specific or common practice, aligns the sensor reading with a reference input |
| Loop test (fixed current output) | Command 40, drives 4, 12, 20 mA for wiring and I/O verification |
| Self-test and reset | Commands 41, 42 |
| Change the polling address | Command 6 (switch to multidrop) |
| Read device diagnostics | Command 48 plus device-specific commands |

**Key Points**

- **Range changes** and **calibration (trim)** are distinct: a range change alters which process values map to 4 and 20 mA, while a trim corrects the sensor or the D/A converter accuracy.
- **Loop current trim** affects only the analog output stage; **sensor trim** affects the digital PV itself.
- Placing a loop in **manual/fixed current mode** (Command 40) affects the control system, so the controller should be in manual or the loop bypassed before testing. Observe site procedures and management of change.
- Writing configuration values can change process behavior. Write protection (hardware jumper or software lock) is recommended after commissioning.

#### Mapping the Analog Signal to the Process Variable

For a linear transmitter, the loop current for a given PV is:

$$I = 4 + 16 \times \frac{PV - LRV}{URV - LRV}\ \text{mA}$$

where LRV and URV are the lower and upper range values.

**Example**

For a pressure transmitter ranged 0–10 bar and a measured PV of 7.5 bar:

$$I = 4 + 16 \times \frac{7.5 - 0}{10 - 0} = 4 + 12 = 16\ \text{mA}$$

Python code to scale in both directions, with NAMUR NE43 range checks:

```python
def pv_to_current(pv, lrv, urv):
    return 4.0 + 16.0 * (pv - lrv) / (urv - lrv)

def current_to_pv(ma, lrv, urv):
    return lrv + (ma - 4.0) / 16.0 * (urv - lrv)

def classify_current(ma):
    # NAMUR NE43 typical defaults (devices and sites may configure differently)
    if ma < 3.6:
        return "FAULT (downscale alarm)"
    if ma > 21.0:
        return "FAULT (upscale alarm)"
    if ma < 3.8 or ma > 20.5:
        return "SATURATED (out of measuring range)"
    return "VALID"

for ma in (3.5, 3.7, 12.0, 20.6, 22.0):
    print(f"{ma:5.1f} mA -> {classify_current(ma)}")

print("PV at 16 mA =", current_to_pv(16.0, 0.0, 10.0), "bar")
```

**Output**



```
  3.5 mA -> FAULT (downscale alarm)
  3.7 mA -> SATURATED (out of measuring range)
 12.0 mA -> VALID
 20.6 mA -> SATURATED (out of measuring range)
 22.0 mA -> FAULT (upscale alarm)
PV at 16 mA = 7.5 bar
```

---

### Communication Sequence Example

```mermaid
sequenceDiagram
    participant M as Master (Host / Handheld)
    participant D as Field Device
    M->>D: Command 0 (Read Unique Identifier), short frame, address 0
    D-->>M: Response: manufacturer, device type, device ID, revisions
    M->>D: Command 13 (Read Tag, Descriptor, Date), long frame
    D-->>M: Response: tag, descriptor, date
    M->>D: Command 3 (Read Dynamic Variables and Loop Current)
    D-->>M: Response: loop current, PV, SV, TV, QV with units
    M->>D: Command 48 (Read Additional Device Status)
    D-->>M: Response: device-specific status bytes
```

A typical discovery workflow on an unknown device:

1. **Poll addresses 0 to 63** with Command 0 using the short-frame address, until a response arrives (or, if the long address is known, use it directly).
2. Use the long address (manufacturer ID, device type, device ID) from the response for all subsequent commands.
3. Select the matching DD or driver using manufacturer ID, device type, and device revision.
4. Read the tag, descriptor, and dynamic variables.
5. Check the device status bits and Command 48 for diagnostics.

---

### Integration into Control and Asset Management Systems

#### HART-Enabled I/O

| Approach | Description |
| --- | --- |
| **HART-enabled AI/AO modules** | Each channel has a modem and a passthrough to the analog converter. The module may expose HART variables as additional tags or via a tunneled interface |
| **HART multiplexer** | A standalone multiplexer scans many field loops (often through terminal boards) and connects to asset management software over a serial or Ethernet connection |
| **HART-IP** | A HART variant that runs HART commands over IP networks (TCP or UDP, default port 5094). Allows direct network access to HART data from devices and gateways |
| **HART gateway to fieldbus or Ethernet** | Converts HART data into Modbus, EtherNet/IP, PROFINET, or OPC UA |
| **Wireless adapter** | A WirelessHART adapter attached to a wired device so that its HART data is available over a wireless network |
| **PC modem** | A USB, serial, or Bluetooth HART modem connected across a 250 Ω resistor for configuration |

#### Connecting a Modem or Handheld

A handheld or modem is connected **in parallel** across the loop resistance (or across the transmitter terminals), not in series. It must be placed where the loop impedance is at least about $230\ \Omega$, so the FSK voltage develops properly.

```mermaid
flowchart LR
    PS["24 V DC Supply"] --> RL["250 ohm Loop Resistor (or AI card input)"]
    RL --> TX["2-wire Transmitter"]
    TX --> PS
    HH["HART Modem / Handheld"] -.->|"Connected in parallel across resistor or transmitter terminals"| RL
```

#### HART Data Access Challenges

- Many DCS and PLC analog modules **pass only the 4–20 mA value** to the control logic, so HART diagnostics are available only with HART-capable I/O, multiplexers, or HART-IP.
- Without a HART-aware path, device alerts and diagnostics (for example "configuration changed" or "sensor degraded") are not visible to operators.
- NAMUR NE107 standardizes status signals (Failure, Function Check, Out of Specification, Maintenance Required), and many modern HART devices and asset management systems map HART diagnostics to these categories.

---

### Advantages and Limitations

#### Advantages

- Reuses existing 4–20 mA wiring and analog I/O, reducing migration cost.
- Provides remote configuration, calibration, and diagnostics without climbing to the device.
- Carries multiple variables (PV, SV, TV, QV) beyond the single analog value.
- Wide supplier support and a very large installed base.
- Works in intrinsically safe installations through HART-compatible barriers.
- Supports asset management and predictive maintenance programs.

#### Limitations

| Limitation | Impact |
| --- | --- |
| Low data rate (1200 bit/s) | Slow updates (about 2–3 per second, or fewer in multidrop), unsuitable for fast control over digital |
| Master/slave polling | Throughput limited, at most two masters |
| Analog I/O path often lacks HART access | Diagnostics unavailable unless HART-capable I/O is used |
| Multidrop limits | Few devices in practice, slow update, loss of analog signal |
| Noise or filter sensitivity | Loop filters, isolators, and surge protectors may suppress the signal |
| Limited security (original design) | No built-in encryption or authentication in the base protocol; modern deployments address this at the network and architecture level, and HART-IP supports some security features [Inference: specific feature availability depends on the implementation] |
| Configuration risk | Write access can change measurement behavior and alarms |

---

### Troubleshooting HART Communication

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| No response from any device | Loop resistance below 230 Ω, modem connected in series, loop not powered | Check the loop supply and resistance; connect the modem in parallel |
| Intermittent communication | Noise, poor shield termination, long cable, high capacitance | Check shielding and grounding, cable type, and total capacitance |
| Communication fails only through a barrier or isolator | Device is not HART-transparent | Use a HART-compatible barrier or isolator |
| Works at the device but not at the control room | Filters, surge protectors, or non-HART AI card in the path | Inspect the loop for series filters and units that block the FSK |
| Device found at address 0 only, expected multidrop | Device still configured for point-to-point | Change the polling address (Command 6), and verify the loop current is fixed |
| Handheld unable to find device with address 0 | Device is in multidrop with a non-zero address | Poll all addresses 0–63 |
| Collision or garbled replies | Two masters not respecting timing, too many masters, or reversed polarity | Reduce masters, review timing |
| Analog reading unexpectedly fixed at 4 mA | Device in multidrop or fixed current mode | Exit fixed-current mode (Command 40) or address 0 |
| Loop current disagrees with the digital PV | D/A trim needed, or the analog input scaling is mismatched | Perform a loop current trim and check scaling |
| "Configuration changed" flag persistent | Flag not reset after configuration | Clear using Command 38 after review |
| Cannot reach 20 mA | Insufficient compliance voltage | Recalculate the voltage budget (see above) |

---

### Security and Safety Considerations

- Treat HART write commands as **change-control events**. Use write-protect switches, role-based access in asset management software, and audit logs.
- Place HART multiplexers and gateways within a segmented network architecture (for example following IEC 62443 zone and conduit concepts). HART-IP gateways expose field-device data on IP networks and should be treated as OT assets.
- When connecting tools in hazardous areas, use **intrinsically safe** certified communicators and modems, and include their entity parameters in the system analysis.
- Do not place a loop in fixed-current or test mode while a safety function depends on it, unless the safety procedure covers the bypass. HART devices used in safety instrumented functions may offer additional protection such as write protection and a "safety mode" (device-specific).

---

### Summary of Key Parameters

| Parameter | Typical Value |
| --- | --- |
| Modulation | Bell 202 FSK, continuous phase |
| Frequencies | 1200 Hz (logic 1), 2200 Hz (logic 0) |
| Data rate | 1200 bit/s |
| Character frame | 1 start, 8 data, 1 odd parity, 1 stop |
| Signal amplitude | About 0.5 mA peak-to-peak |
| Minimum loop resistance | About 230 Ω (often 250 Ω) |
| Masters | Up to 2 (primary and secondary) |
| Point-to-point polling address | 0 |
| Multidrop polling addresses | 1–63 (HART 5 and later) |
| Transaction time | About 500 ms |
| Update rate | About 2–3 per second (burst or single device) |
| Long address | 5 bytes (manufacturer ID, device type, device ID) |
| Checksum | XOR longitudinal parity, plus per-character odd parity |
| Typical NAMUR NE43 limits | Valid 3.8–20.5 mA, faults below 3.6 mA or above 21 mA |
| HART-IP port | 5094 (TCP/UDP) |

---

**Conclusion**

HART succeeds because it adds a digital communication channel to the most widespread analog signaling standard in process automation without breaking compatibility. A 1200 bit/s Bell 202 FSK signal rides on the 4–20 mA loop, giving access to configuration, calibration, multiple process variables, and device diagnostics. Effective use depends on a correct loop (resistance of at least about 230 Ω, adequate compliance voltage, and HART-transparent barriers, isolators, and filters), correct addressing and mode selection (point-to-point versus multidrop), a clear understanding of the command hierarchy (universal, common practice, device-specific), and a data path that actually carries HART information into asset management systems. Combined with Device Descriptions (EDD, DTM, FDI) and structured diagnostics such as NAMUR NE107, HART turns a simple analog loop into a manageable and maintainable digital asset.

**Related Topics**

- HART Command Reference and Device Variable Status Handling
- HART Device Description Languages (EDDL, DDL) and FDI Packages
- HART-IP and HART over Ethernet Gateways
- WirelessHART Architecture and Network Management
- HART Multiplexers and Asset Management Integration
- HART Loop Calibration, Trim, and Loop Checking Procedures
- NAMUR NE43 and NE107 Diagnostics in HART Devices
- HART in Intrinsically Safe Installations
- Cybersecurity of HART Networks and Field Device Access
- Comparison of HART with FOUNDATION Fieldbus, PROFIBUS PA, and Ethernet-APL