## HART Protocol Fundamentals


### Overview

**HART** (Highway Addressable Remote Transducer) is a hybrid analog and digital communication protocol for smart field instruments. It superimposes a low-level digital signal on a conventional 4-20 mA current loop, so a single pair of wires carries the primary process variable as an analog current and, at the same time, a bidirectional digital channel for configuration, diagnostics, and additional process data.

The protocol was originally developed in the 1980s and is now maintained by the FieldComm Group. Because the digital signal has no net DC component, an existing 4-20 mA installation can adopt HART without disturbing the analog signal. This backward compatibility is the main reason HART remains one of the most widely installed field communication protocols in process automation.

**Key Points**

- HART uses **Frequency Shift Keying (FSK)** based on the Bell 202 standard, at 1200 bit/s, layered on the 4-20 mA loop.
- The analog signal is unaffected because the FSK waveform averages to zero.
- HART is a **master/slave** protocol. Field devices respond only when addressed by a master.
- Up to two masters are supported: a primary master (typically the control system or asset management host) and a secondary master (typically a handheld communicator).
- Operating modes include **point-to-point** (analog plus digital) and **multidrop** (digital only, up to 63 devices in HART 5 and later addressing).
- Device data is organized into universal, common-practice, and device-specific command sets, described by Device Descriptions (DD/EDD/FDI packages).
- WirelessHART (IEC 62591) extends the same application layer to a wireless mesh network.

---

### Part 1: Physical Layer

#### FSK Signaling

HART encodes digital bits as two audio-range frequencies superimposed on the loop current:

| Parameter | Value |
| --- | --- |
| Logic 1 (mark) | 1200 Hz |
| Logic 0 (space) | 2200 Hz |
| Modulation | Phase-continuous FSK (Bell 202) |
| Data rate | 1200 bit/s |
| Signal amplitude (current mode) | About 0.5 mA peak (1 mA peak-to-peak) |
| Bit time | About 833 µs |

$$T_{bit} = \frac{1}{1200\ \text{bit/s}} \approx 833\ \mu\text{s}$$

Because the two tones are symmetric around the loop's DC level and each bit occupies whole or near-whole cycles, the average of the FSK component is zero. A 12 mA analog current remains 12 mA on average, and receivers with a suitable low-pass response see only the analog value.

```mermaid
flowchart LR
    A["Analog 4-20 mA<br/>(DC, slow)"] --> S["Summing on loop"]
    B["HART FSK<br/>1200 Hz / 2200 Hz<br/>(about +/-0.5 mA)"] --> S
    S --> L["Same twisted pair"]
    L --> R1["Analog receiver<br/>(low-pass, sees DC)"]
    L --> R2["HART modem<br/>(band-pass, sees FSK)"]
```

#### Voltage and Current Signaling

- A **field device** transmits by modulating its **loop current** by about ±0.5 mA.
- A **master** transmits by modulating **voltage** across the loop, which the field device detects.
- A device receiving in voltage mode needs a minimum loop impedance so that the current modulation produces a detectable voltage.

#### Loop Requirements

| Requirement | Typical guidance |
| --- | --- |
| Minimum loop resistance | About 230 to 250 Ω, so that ±0.5 mA produces a detectable voltage (roughly 115 to 125 mV) |
| Maximum loop resistance | Set by supply voltage and transmitter minimum operating voltage (see the loop budget below) |
| Maximum loop capacitance and cable length | Limited by the cable's capacitance, which attenuates the higher tone |
| Cable | Twisted, shielded pair recommended |

[Unverified] Exact resistance, capacitance, and cable length limits are defined in the HART physical layer specification, and should be confirmed against the current documents.

The detectable signal voltage across a sense resistor $R$ is:

$$V_{HART} = I_{HART}\cdot R$$

**Worked example.** With ±0.5 mA and $R = 250\ \Omega$, $V_{HART} = 0.0005 \times 250 = 125\ \text{mV}$ peak.

#### Loop Voltage Budget

The loop budget for a HART loop is the same as for an ordinary 4-20 mA loop, with the addition of the required minimum resistance:

$$R_{loop,max} = \frac{V_{supply} - V_{tx,min}}{I_{max}}$$

For a 24 V supply, a transmitter minimum of 10.5 V, and 22 mA:

$$R_{loop,max} = \frac{24 - 10.5}{0.022} \approx 614\ \Omega$$

so the total loop resistance must fall between about 250 Ω and 614 Ω.

#### Cable and Capacitance Effects

Cable capacitance forms a low-pass filter with the loop resistance. The 2200 Hz tone is attenuated more than the 1200 Hz tone, so long cables or high-capacitance cable degrade communication first.

$$f_c = \frac{1}{2\pi R C}$$

**Worked example.** With $R = 250\ \Omega$ and a total cable capacitance $C = 0.1\ \mu\text{F}$, $f_c \approx 6.4\ \text{kHz}$, comfortably above 2200 Hz. With $C = 0.5\ \mu\text{F}$, $f_c \approx 1.27\ \text{kHz}$, which would strongly attenuate the space tone. [Inference] Real installations also include the device and modem capacitance and the distributed nature of the cable, so treat these figures as first estimates.

---

### Part 2: Data Link Layer

#### Character Format

Each HART byte is transmitted as an **asynchronous UART-style character**:

| Field | Bits |
| --- | --- |
| Start bit | 1 |
| Data bits | 8 (least significant bit first) |
| Parity bit | 1 (odd parity) |
| Stop bit | 1 |

That is 11 bits per character, so a character takes:

$$T_{char} = \frac{11}{1200} \approx 9.17\ \text{ms}$$

and the character rate is about 109 characters per second.

#### Frame Structure

A HART frame consists of the following fields:

| Field | Length | Purpose |
| --- | --- | --- |
| Preamble | 5 to 20 bytes of 0xFF (minimum 5 for most, more for slow devices) | Lets receivers synchronize and detect carrier |
| Start delimiter | 1 byte | Identifies frame type (master-to-slave, slave-to-master, burst) and address format |
| Address | 1 byte (short frame) or 5 bytes (long frame) | Identifies the target device and the master |
| Expansion bytes | 0 to 3 bytes | Reserved for future use |
| Command | 1 byte | Command number (0 to 255) |
| Byte count | 1 byte | Number of bytes in the following status and data fields |
| Status | 2 bytes (response only) | Response code and field device status |
| Data | 0 to 255 bytes (practically limited) | Command parameters or response data |
| Checksum | 1 byte | Longitudinal parity (XOR) of all bytes from the start delimiter up to the last data byte |



```
| Preamble (FF x N) | Delimiter | Address | Command | Byte Count | [Status (2)] | Data ... | Checksum |
```

#### Addressing

- **Short frame (polling address)**: 4-bit polling address (0 to 15), used in HART 5 and earlier and still used with polling address 0 for point-to-point.
- **Long frame (unique address)**: 38-bit address composed of a manufacturer ID and a device type and device ID, unique to each device. HART 6 and later use long-frame addressing for multidrop with up to 63 polling addresses.

The address byte also carries a bit indicating whether the master is primary or secondary, and a burst-mode bit.

#### Checksum Calculation

The checksum is the XOR (longitudinal parity) of every byte in the frame from the delimiter through the last data byte, excluding the preamble.

**Example: HART checksum in Python**

```python
from functools import reduce
from operator import xor

def hart_checksum(frame_without_preamble_and_checksum: bytes) -> int:
    return reduce(xor, frame_without_preamble_and_checksum, 0)

# Command 0 (read unique identifier), short frame, polling address 0, primary master
# Delimiter 0x02 (STX, master to slave, short frame), address 0x80 (primary master, poll addr 0),
# command 0x00, byte count 0x00
body = bytes([0x02, 0x80, 0x00, 0x00])
cs = hart_checksum(body)
frame = bytes([0xFF] * 5) + body + bytes([cs])
print(f"checksum = 0x{cs:02X}")
print(frame.hex(" ").upper())
```

**Output**



```
checksum = 0x82
FF FF FF FF FF 02 80 00 00 82
```

The delimiter and address values reflect the commonly documented short-frame Command 0 request. [Unverified] Confirm delimiter and address bit assignments against the HART data link layer specification before implementing.

#### Parity and Error Detection

HART uses two error-detection levels: odd parity on every character (single-bit error detection) and the longitudinal checksum on the whole frame. Communication status bits in the response report parity, framing, overrun, and checksum errors.

#### Timing

| Timing item | Approximate value |
| --- | --- |
| Character time | 9.17 ms |
| Minimum frame with 5-byte preamble, short-frame Command 0 request (10 bytes) | About 92 ms |
| Typical request/response transaction | Roughly 0.5 s |
| Maximum transaction rate | About 2 transactions per second |
| Burst mode update rate | About 3 to 4 updates per second |

$$T_{frame} = N_{bytes}\cdot T_{char}$$

**Worked example.** A 10-byte request takes $10 \times 9.17 = 91.7\ \text{ms}$. A response carrying about 25 bytes (a typical Command 3 reply with several variables) takes roughly 229 ms. With turnaround delays, a full exchange approaches half a second, so HART is unsuited to fast control. It is intended for configuration, diagnostics, and slowly varying secondary data.

---

### Part 3: Application Layer and Command Structure

#### Command Classes

| Class | Command numbers | Description |
| --- | --- | --- |
| **Universal** | 0 to 30 | Implemented by all HART devices, and provide identification and basic process data |
| **Common practice** | 32 to 126 | Optional commands supported by many devices (for example, trim, write range, set damping) |
| **Device specific** | 128 to 253 | Manufacturer-defined commands for unique features |
| Reserved | Others (for example 31, 127, 254, 255) | Extended command or reserved uses |

#### Commonly Used Universal Commands

| Command | Function |
| --- | --- |
| 0 | Read unique identifier (manufacturer ID, device type, device ID, revision levels) |
| 1 | Read primary variable (PV) |
| 2 | Read loop current and percent of range |
| 3 | Read dynamic variables (PV, SV, TV, QV) and loop current |
| 6 | Write polling address |
| 7 | Read loop configuration |
| 8 | Read dynamic variable classifications |
| 9 | Read device variables with status |
| 11 | Read unique identifier associated with tag |
| 12 | Read message |
| 13 | Read tag, descriptor, date |
| 14 | Read primary variable transducer information |
| 15 | Read device information (range values, units, damping, write protect) |
| 16 | Read final assembly number |
| 17 | Write message |
| 18 | Write tag, descriptor, date |
| 19 | Write final assembly number |
| 20 | Read long tag |
| 22 | Write long tag |

[Unverified] Command numbers and functions are listed from commonly documented behavior. The FieldComm Group command specifications are authoritative.

#### Common Practice Commands (Examples)

| Command | Function |
| --- | --- |
| 33 | Read device variables |
| 34 | Write primary variable damping value |
| 35 | Write primary variable range values |
| 36 | Set primary variable upper range value (applied input) |
| 37 | Set primary variable lower range value (applied input) |
| 38 | Reset configuration changed flag |
| 40 | Enter or exit fixed current mode (loop test) |
| 41 | Perform device self-test |
| 42 | Perform device reset |
| 43 | Set primary variable zero (trim to applied input) |
| 44 | Write primary variable units |
| 45 | Trim loop current zero |
| 46 | Trim loop current gain |
| 48 | Read additional device status |
| 50 to 54 | Assign dynamic variables and read or write assignments |
| 59 | Write number of response preambles |
| 103 to 109 | Burst mode configuration and control |

#### Response Codes and Device Status

Every response contains two status bytes:

1. **First byte (response code)**: indicates communication errors (if the high bit is set) or the command-level result (for example, success, invalid selection, parameter too large, device busy, command not implemented).
2. **Second byte (field device status)**: reports device conditions.

| Field device status bit (commonly documented) | Meaning |
| --- | --- |
| Device malfunction | Hardware or software failure detected |
| Configuration changed | A configuration parameter has changed since the flag was last cleared |
| Cold start | Device has been powered up or reset |
| More status available | Additional status is available via Command 48 |
| Loop current fixed | Device is in a fixed-current (loop test) or multidrop mode |
| Loop current saturated | Loop current is at its limit |
| Non-primary variable out of limits | A secondary variable is beyond its operating range |
| Primary variable out of limits | PV is beyond its operating range |

#### Dynamic Variables and Device Variables

HART distinguishes **device variables** (measurements inside the device, for example temperature sensor 1, sensor 2, electronics temperature) from **dynamic variables** (the four mapped roles a host reads in one command):

| Dynamic variable | Role |
| --- | --- |
| PV (Primary Variable) | Mapped to the 4-20 mA analog output |
| SV (Secondary Variable) | Available digitally |
| TV (Tertiary Variable) | Available digitally |
| QV (Quaternary Variable) | Available digitally |

Each value is transmitted as a 32-bit IEEE 754 floating-point number together with an engineering units code.

**Example: decoding a HART float**

```python
import struct

def hart_float(b: bytes) -> float:
    return struct.unpack(">f", b)[0]   # big-endian IEEE 754

raw = bytes([0x41, 0xC8, 0x00, 0x00])
print(hart_float(raw))
```

**Output**



```
25.0
```

The bytes 0x41C80000 are the IEEE 754 encoding of 25.0.

#### PV Scaling and Loop Current

The analog output follows the PV mapped over the configured range:

$$I_{loop} = 4 + 16\cdot\frac{PV - LRV}{URV - LRV}$$

where LRV and URV are the lower and upper range values. Changing the range digitally (Command 35) changes the analog scaling without altering the sensor's calibration.

---

### Part 4: Operating Modes

#### Point-to-Point (Analog plus Digital)

One device per loop, polling address 0, and the 4-20 mA signal represents the PV. The digital channel is used simultaneously for configuration and extra variables. This is the most common mode.

#### Multidrop

Several devices share one pair. Each device has a unique polling address (1 to 63 in HART 6 and later, 1 to 15 in earlier revisions), and each device's loop current is **fixed at a minimum value, typically 4 mA**, so the analog output no longer carries information. All data travels digitally.

```mermaid
flowchart LR
    M["Host / Master"] --- BUS["Shared twisted pair<br/>(4 mA per device, digital only)"]
    BUS --- D1["Device addr 1"]
    BUS --- D2["Device addr 2"]
    BUS --- D3["Device addr 3"]
    BUS --- DN["Device addr n"]
```

**Multidrop current budget.** The total loop current is the sum of all device currents:

$$I_{total} = N\cdot I_{fixed}$$

With 15 devices at 4 mA, $I_{total} = 60\ \text{mA}$, so the supply and barrier (if in a hazardous area) must accommodate this current. Update time grows with the number of devices because each is polled in turn:

$$T_{scan} \approx N\cdot T_{transaction}$$

With 15 devices at about 0.5 s each, a full scan takes roughly 7.5 s.

#### Burst Mode

A device configured for burst mode transmits a chosen command's response **repeatedly without being polled**, at roughly 3 to 4 updates per second. Burst mode is useful for repeating the same variables continuously. Masters can still interrupt burst mode with commands between bursts.

#### Catch Device and Other Features

- **Catch device**: a mode in which a device holds a value written to it (for example a PV substitution) for use by a control system, when supported.
- **Event notification** (HART 7): a device can signal an event to the master using an extended burst mechanism when status conditions occur.
- **Block data transfer** and **trend** commands may exist in specific revisions. [Unverified] Availability depends on the HART revision and the device.

---

### Part 5: Network Topology and Master Types

#### Two Masters

| Master | Typical device | Notes |
| --- | --- | --- |
| Primary | DCS, PLC HART interface, asset management system | Continuous, host-driven access |
| Secondary | Handheld communicator or laptop with modem | Temporary connection for commissioning and maintenance |

The address byte's master bit lets a device reply to the master that made the request. Both masters share the line by respecting timing rules (**token passing behavior** is not used. Instead, each master waits for the line to be idle and observes the timing of the slave response and inter-frame gaps). [Inference] Collisions are avoided by protocol timing conventions rather than a formal arbitration mechanism.

#### Connecting a HART Communicator

A handheld communicator connects in **parallel** across the transmitter terminals or across the loop resistance, and never in series. It needs the loop resistance to be in the acceptable range (about 250 Ω or more between the communicator and the supply) to communicate.

```mermaid
flowchart LR
    PS["24 V supply"] --> R["Loop resistor<br/>250 ohm"]
    R --> TX["HART transmitter"]
    TX --> PS
    HC["Handheld communicator"] -. "in parallel across<br/>transmitter or resistor" .-> TX
```

#### HART Multiplexers and Gateways

Multiplexers connect many HART loops to one host by scanning each channel, and gateways translate HART to Modbus, OPC UA, or Ethernet-based protocols so that asset management systems can reach device data.

---

### Part 6: Device Descriptions and Configuration Tools

Because device-specific commands are manufacturer-defined, hosts need a machine-readable description of each device.

| Technology | Description |
| --- | --- |
| **DD (Device Description)** | Text-based description in the Device Description Language (DDL), compiled to a binary for hosts |
| **EDDL (Electronic Device Description Language)** | Standardized DD language (IEC 61804-3), used by HART, FOUNDATION Fieldbus, and PROFIBUS |
| **DTM (Device Type Manager)** | FDT-based software driver with its own graphical interface |
| **FDI (Field Device Integration)** | Newer standard (IEC 62769) that packages EDD, user interface plugins, and documentation into one device package |

[Unverified] Confirm the standard designations and current adoption for each technology with the relevant organizations.

Tools include handheld communicators, PC-based configuration software with a HART modem (USB, RS-232, Bluetooth), asset management systems, and control system integrated HART I/O modules.

**Example: identifying a device with Command 0 using a serial HART modem (Python sketch)**

```python
import serial

# Placeholder port. The modem must handle FSK and RTS-controlled carrier.
ser = serial.Serial("/dev/ttyUSB0", 1200, bytesize=8,
                    parity=serial.PARITY_ODD, stopbits=1, timeout=1.5)

def build_cmd0():
    body = bytes([0x02, 0x80, 0x00, 0x00])
    cs = 0
    for b in body:
        cs ^= b
    return bytes([0xFF] * 5) + body + bytes([cs])

ser.rts = True                  # many modems key the carrier with RTS
ser.write(build_cmd0())
ser.flush()
ser.rts = False                 # release the carrier before the reply
reply = ser.read(40)
print(reply.hex(" "))
ser.close()
```

Modem behavior differs. Some require RTS to enable the transmit carrier and release it before the reply, others handle this automatically, and the timing of releasing RTS must respect the frame end and the device's response delay. The reply parsing (status bytes, manufacturer and device IDs) is omitted here. This sketch is conceptual and needs error handling, timing control, and a proper modem for production use.

---

### Part 7: Diagnostics and Device Health

HART's digital channel is often used more for diagnostics than for the analog value.

| Function | Value |
| --- | --- |
| Remote configuration | Change range, damping, units, and tags without visiting the device |
| Loop test | Command 40 forces a fixed current to verify wiring and input scaling |
| Trim | Sensor trim (zero and span against a reference) and loop current trim (DAC trim) |
| Device status | Malfunction, configuration changed, and additional status (Command 48) |
| NAMUR NE107 status mapping | Categories such as Failure, Function Check, Out of Specification, Maintenance Required, in devices supporting it |
| Secondary variables | Electronics temperature, sensor temperature, and other process variables |
| Asset management | Central database of device configuration and calibration history |

**Loop test and trim relationships.** The loop current DAC trim adjusts the analog output so that a commanded 4 mA and 20 mA are measured correctly by an external reference meter. The sensor trim adjusts the digital PV reading against a known applied input. These are different corrections. Perform sensor trim to fix the digital reading and loop current trim to fix the analog signal.

**Example: comparing digital PV with analog loop current**

```python
def expected_ma(pv, lrv, urv):
    return 4.0 + 16.0 * (pv - lrv) / (urv - lrv)

pv_digital = 6.25          # bar, read via HART
lrv, urv = 0.0, 10.0
measured_ma = 14.05        # from a reference meter in the loop

exp = expected_ma(pv_digital, lrv, urv)
err_pct = (measured_ma - exp) / 16.0 * 100.0
print(f"expected {exp:.3f} mA, measured {measured_ma:.3f} mA, error {err_pct:+.2f}% of span")
```

**Output**



```
expected 14.000 mA, measured 14.050 mA, error +0.31% of span
```

A discrepancy between the digital PV and the analog output points to a loop current DAC error or a receiver problem rather than a sensor problem.

---

### Part 8: HART Revisions and WirelessHART

| Revision | Notable features |
| --- | --- |
| HART 5 | Widely deployed. Short (4-bit) polling addressing and long-frame addressing, universal commands |
| HART 6 | Long-frame multidrop addressing (up to 63 devices), more universal commands, burst mode enhancements |
| HART 7 | Adds WirelessHART, event notification, expanded device variable and status handling, long tag |

[Unverified] Feature-to-revision mapping is summarized from common documentation. Verify with the FieldComm Group specifications.

**WirelessHART (IEC 62591)** uses the same command and application layer over a **2.4 GHz IEEE 802.15.4 mesh network** with time-synchronized channel hopping (TSMP-based time-slotted communication) and network-level security. Field devices route each other's messages to a **gateway**, which connects the mesh to the host system. It suits monitoring applications where wiring is expensive. Battery life and update rate trade against each other. Wireless links are generally used for monitoring rather than for fast or safety-critical control. [Unverified] Confirm frequency band, security features, and standard number with the current specification.

**HART-IP** carries HART commands over Ethernet (TCP/UDP), letting hosts reach HART devices or gateways over IP networks.

---

### Part 9: Installation and Compatibility Considerations

#### Components That Can Block or Degrade HART

| Item | Effect |
| --- | --- |
| Isolators and barriers without HART pass-through | Filter out the 1200 to 2200 Hz band, so digital communication fails while analog works |
| Loop resistance below about 230 Ω | Signal too small for reliable detection |
| Loop resistance too high | Transmitter cannot reach its minimum operating voltage |
| Excess cable capacitance | Attenuates the FSK signal |
| Input filters on analog modules that are not HART-compatible | May distort or block the signal, or the module may read the ripple as noise |
| Noise from VFD cables and power lines | Corrupts the digital signal |
| Surge protectors with high capacitance | Add capacitance to the loop |

#### Analog Input Modules and Filtering

Analog input modules should include a filter that rejects the HART FSK band so that the AI value is not disturbed by the digital signal. Modules described as "HART-enabled" also carry a modem for passing the digital data to the host. Check that the module's input filter is correct and that the HART pass-through is supported for the chosen isolators.

#### Intrinsic Safety

HART devices can be used in intrinsically safe loops, with barriers or galvanic isolators that are **HART-transparent**. The entity parameters (including the capacitance and inductance of the HART device) apply as with any IS loop, and the barrier's resistance must be included in the loop budget while still keeping the total within the HART communication range.

#### Grounding and Shielding

Follow the usual practice for 4-20 mA loops: twisted shielded pair, single-point shield grounding, and single-point loop grounding. Ground loops and induced noise reduce the signal-to-noise ratio of the FSK signal.

---

### Part 10: Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| No HART communication, analog works | Loop resistance too low, barrier or isolator blocking HART, wrong modem wiring | Measure the loop resistance (needs about 230 to 250 Ω), verify HART pass-through of interfaces |
| Communication intermittent | Noise, excess cable capacitance, marginal loop resistance | Reduce noise sources, shorten cable, check shield grounding |
| Communicator finds no device | Wrong polling address (multidrop), device in burst mode, wrong master type | Try polling addresses 0 to 63, check for burst mode, try scanning by tag |
| Communication works at the device but not from the control room | Analog input module without HART support, or an isolator in the path | Use a HART-enabled module or a passthrough isolator |
| Analog reading differs from the digital PV | Loop current DAC out of trim, receiver scaling, ranges mismatch | Perform loop current trim, and compare the configured LRV and URV with the receiver |
| Loop current fixed at 4 mA and unresponsive | Multidrop mode enabled (polling address non-zero), or fixed-current test mode active | Read the polling address, and exit fixed-current mode (Command 40) |
| Configuration changed flag stuck | Flag not cleared after a change | Acknowledge the change (Command 38) after review |
| Communication errors reported (parity, framing, checksum) | Noise, wrong loop impedance, or a modem with incorrect timing | Inspect signal amplitude with an oscilloscope, and check the modem |
| Writes rejected | Write-protect switch or parameter set, or device in a mode that refuses writes | Check the write protect status, and see the response code |
| Device not visible after replacement | Different device revision, DD not installed on the host | Install the matching DD or FDI package |

**Measuring the signal.** With an oscilloscope across the loop resistor, a healthy HART response shows about 100 to 150 mV peak-to-peak of FSK riding on the DC level when using a 250 Ω resistor, with visible 1200 Hz and 2200 Hz bursts during a device response. [Inference] Exact expected amplitude varies with the device and loop conditions.

---

### Part 11: Advantages, Limitations, and Alternatives

| Advantages | Limitations |
| --- | --- |
| Works on existing 4-20 mA wiring | Slow (1200 bit/s, about 2 transactions per second) |
| Adds diagnostics and configuration without new cables | Not suitable for fast control loops |
| Very large installed base and device choice | Multidrop gives up the analog signal and is slow |
| Simple, robust physical layer | Interface hardware (barriers, isolators, AI modules) must be HART-compatible |
| Supports both handheld and host-based tools | Device descriptions must be managed for each device and revision |
| Wireless extension through WirelessHART | Security is limited on the wired protocol, so access control is external |

Alternatives and companions include FOUNDATION Fieldbus, PROFIBUS PA, PROFINET-based devices, IO-Link for smaller sensors, and Ethernet-APL for new installations. Many plants keep HART in place for existing loops and use it as the migration path to digital asset management.

**Security note.** Wired HART has no built-in authentication or encryption, so anyone with physical access to the loop can read or change parameters. Use the device's write-protect features, restrict access to loop terminals and HART gateways, and segment HART-IP traffic on the network, following site cybersecurity policy.

---

### Part 12: Design and Commissioning Checklist

1. Confirm that the loop resistance is between about 250 Ω and the compliance limit, using worst-case supply voltage and 22 mA.
2. Confirm that all barriers, isolators, and analog input modules are HART-compatible and, where relevant, HART-transparent.
3. Use twisted shielded pair, and plan single-point shield and loop grounding.
4. Assign unique tags and polling addresses (address 0 for point-to-point), and keep long tags consistent with the asset database.
5. Install the correct device descriptions (DD, EDD, or FDI package) on the host and the handheld.
6. Verify communication with Command 0 and read back the device identification, then compare with the documentation.
7. Configure the range (LRV and URV), units, damping, and the failure direction (downscale or upscale) per the process safe state.
8. Perform a loop test (fixed current at 4, 12, and 20 mA) and verify readings at the control system.
9. Trim the sensor and loop current where required, and record as-found and as-left values.
10. Enable write protection where appropriate, and document the configuration.
11. Record device status baselines and configure alarm handling for the device status and NE107 categories where supported.
12. Include HART devices in the cybersecurity and change management procedures.

---

### Conclusion

HART turns a conventional 4-20 mA loop into a two-way digital channel by superimposing a 1200 Hz and 2200 Hz FSK signal that averages to zero and so leaves the analog measurement untouched. Its master/slave frame structure, universal, common-practice, and device-specific command classes, and device description technology give hosts consistent access to configuration, diagnostics, and secondary process variables across manufacturers. The protocol is slow and depends on a loop with sufficient resistance and HART-compatible interfaces, but those constraints are easy to design around, which explains its long service life. Applied with a verified loop budget, compatible barriers and input modules, sound grounding, and disciplined configuration and change management, HART delivers substantial diagnostic value from existing analog infrastructure.

**Related Topics**

- 4-20 mA current loop standard and NAMUR NE43 fault signaling
- Loop power and intrinsic safety barriers, HART-transparent isolators
- Two-wire, three-wire, and four-wire transmitters
- EDDL, FDI, and DTM device integration technologies
- WirelessHART network architecture and security
- HART-IP and gateways to Modbus, OPC UA, and Ethernet
- NAMUR NE107 device diagnostics
- Transmitter trim and calibration procedures
- FOUNDATION Fieldbus, PROFIBUS PA, and Ethernet-APL