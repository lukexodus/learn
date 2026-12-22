## HART Command Structure: Universal, Common Practice, Device Specific


### Overview

HART (Highway Addressable Remote Transducer) is a master/slave protocol. A master sends a **request frame** containing a one-byte **command number**, and the addressed field device returns a **response frame** with a status header and any requested data. The command number is the application-layer "verb", and it selects which operation the device performs and how the data bytes are laid out.

Command numbers are divided into three classes with different levels of standardization:

- **Universal commands:** mandatory in every HART-compliant device, with identical meaning and payload across all manufacturers.
- **Common practice commands:** optional but standardized, so a device that supports one must implement it as specified.
- **Device specific commands:** defined by the manufacturer for features unique to a device, and documented in a **Device Description (DD)**.

This three-tier split lets a generic host read identification, process variables and basic configuration from any device. The host can use richer functions where the device offers them.

**Key Points**

- The command number is a single byte (0–255) in the base frame. Larger numbers are reached through Command 31, Extended Command (HART 6 and later).
- Universal: all devices must implement them. Common practice: standardized and optional. Device specific: vendor-defined.
- Responses always begin with a two-byte status header: a **response code** and a **device status** byte.
- Multi-byte numbers are big-endian, and floating-point values are IEEE 754 single precision.
- Command 0 (Read Unique Identifier) is the entry point of every HART session. It reports the device's identity and the revision levels that determine which commands exist.
- Exact command classification and payload layouts vary by HART revision (5, 6, 7). Verify against the HCF Command Summary and Command Specification documents for the revision in use.

### Frame Anatomy

Each command rides in a data-link frame. The fields below recap the HART frame (Bell 202 FSK, 1200 bps, 11-bit UART characters: start bit, 8 data bits, odd parity, stop bit).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" width="900" height="250" font-family="sans-serif" font-size="12">
<text x="450" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">HART Frame Fields: Command Position (svg_diagram)</text>
<g fill="none" stroke="#2b6cb0" stroke-width="1.5">
<rect x="20" y="40" width="100" height="60" />
<rect x="120" y="40" width="65" height="60" />
<rect x="185" y="40" width="100" height="60" />
<rect x="285" y="40" width="70" height="60" stroke-dasharray="5 3" />
<rect x="355" y="40" width="65" height="60" stroke="#c05621" stroke-width="3" />
<rect x="420" y="40" width="65" height="60" />
<rect x="485" y="40" width="80" height="60" stroke-dasharray="5 3" />
<rect x="565" y="40" width="140" height="60" />
<rect x="705" y="40" width="75" height="60" />
</g>
<g text-anchor="middle" fill="currentColor">
<text x="70" y="64">Preamble</text><text x="70" y="82" font-size="11">5-20 x 0xFF</text>
<text x="152" y="64">Delimiter</text><text x="152" y="82" font-size="11">1 byte</text>
<text x="235" y="64">Address</text><text x="235" y="82" font-size="11">1 or 5 bytes</text>
<text x="320" y="64">Expansion</text><text x="320" y="82" font-size="11">0-3 bytes</text>
<text x="387" y="64" font-weight="bold">Command</text><text x="387" y="82" font-size="11">1 byte</text>
<text x="452" y="64">Byte Count</text><text x="452" y="82" font-size="11">1 byte</text>
<text x="525" y="64">Status</text><text x="525" y="82" font-size="11">2 (reply only)</text>
<text x="635" y="64">Data</text><text x="635" y="82" font-size="11">command specific</text>
<text x="742" y="64">Checksum</text><text x="742" y="82" font-size="11">1 byte</text>
</g>
<line x1="120" y1="130" x2="705" y2="130" stroke="#718096" stroke-width="1.5" />
<line x1="120" y1="124" x2="120" y2="136" stroke="#718096" stroke-width="1.5" />
<line x1="705" y1="124" x2="705" y2="136" stroke="#718096" stroke-width="1.5" />
<text x="412" y="152" text-anchor="middle" fill="currentColor">Checksum = XOR of every byte from Delimiter through the last Data byte</text>
<text x="450" y="185" text-anchor="middle" fill="currentColor" font-size="11">Dashed boxes are conditional: Expansion bytes are rarely used; the 2-byte Status header exists only in slave-to-master replies.</text>
<text x="450" y="205" text-anchor="middle" fill="currentColor" font-size="11">Byte Count = number of Status + Data bytes that follow it. Master requests count only Data bytes.</text>
</svg>

#### Delimiter Byte

| Bits | Meaning |
| --- | --- |
| 0–2 | Frame type: 2 = STX (master request), 6 = ACK (slave reply), 1 = BACK (burst frame) |
| 3–4 | Reserved |
| 5–6 | Number of expansion bytes (0–3) |
| 7 | Address type: 0 = short frame, 1 = long frame |

Common values are `0x02` (short request), `0x82` (long request), `0x06` (short reply), `0x86` (long reply), `0x01` and `0x81` (short and long burst).

#### Address Field

- **Short frame (1 byte):** bit 7 is the master address (1 = primary, 0 = secondary), bit 6 is the burst-mode flag, and the low bits are the polling address (0–15 in HART 5, 0–63 in HART 6 and later).
- **Long frame (5 bytes):** the same two flag bits followed by a 38-bit unique address built from manufacturer ID (6 bits), device type (8 bits) and device ID (24 bits). It identifies a device regardless of its polling address.

Short-frame addressing is used for Command 0 during discovery. Long-frame addressing is the normal choice afterward because it is unique and unaffected by polling address changes.

### Command Number Space

| Range | Class | Notes |
| --- | --- | --- |
| 0–30 | Universal | Core identification, variable reads, tag and message access |
| 31 | Extended Command | HART 6 and later: carries a 16-bit extended command number in the data field [Unverified: confirm payload layout in the specification] |
| 32–126 | Common practice | Standard optional functions: ranging, trim, self-test, units, burst control |
| 127 | Reserved |  |
| 128–253 | Device specific | Manufacturer-defined |
| 254–255 | Reserved |  |

A small number of universal commands sit outside 0–30 (for example Command 38, Reset Configuration Changed Flag, and Command 48, Read Additional Device Status). Some commands were also promoted between revisions, so confirm the classification of a specific number against the HCF documentation for the revision in use [Unverified].

```mermaid
flowchart TD
    CMD[Incoming command number] --> U{Universal?}
    U -- Yes --> UI[Execute: guaranteed in every HART device]
    U -- No --> CP{Common practice?}
    CP -- Yes --> CPI{Device implements it?}
    CPI -- Yes --> CPE[Execute per standard layout]
    CPI -- No --> NI[Response code 64: command not implemented]
    CP -- No --> DS{Device specific, 128 to 253?}
    DS -- Yes --> DSI{Defined for this device type and revision?}
    DSI -- Yes --> DSE[Execute per manufacturer DD]
    DSI -- No --> NI
    DS -- No --> NI
```

### Payload Data Types

Command payloads use a small set of data types.

| Type | Size | Notes |
| --- | --- | --- |
| Unsigned integer | 1, 2, 3 or 4 bytes | Big-endian |
| Floating point | 4 bytes | IEEE 754 single, big-endian |
| Enumeration | 1 byte (sometimes 2) | Codes for engineering units, transfer function, alarm selection, etc. |
| Bit enumeration | 1+ bytes | Individual bits carry flags |
| Packed ASCII | 6 bits per character | 4 characters fit in 3 bytes, so an 8-character tag occupies 6 bytes |
| ISO Latin-1 | 1 byte per character | Used by the long tag (32 characters) in HART 6 and later |
| Date | 3 bytes | Day, month, year minus 1900 |

**Selected engineering unit codes:** 6 = psi, 7 = bar, 12 = kPa, 32 = °C, 33 = °F, 39 = mA, 57 = percent.

### Universal Commands

Universal commands guarantee that any host can identify a device, read its primary data and manage its tag and message strings.

| Cmd | Name | Request data | Response data (after the 2-byte status) |
| --- | --- | --- | --- |
| 0 | Read Unique Identifier | none | Fixed value 254, manufacturer ID, device type, preamble count, universal command revision, device-specific command revision, software revision, hardware revision with signaling code, flags, 3-byte device ID (HART 7 adds expanded fields) |
| 1 | Read Primary Variable | none | PV unit code (1 byte), PV (float) |
| 2 | Read Loop Current and Percent of Range | none | Loop current in mA (float), percent of range (float) |
| 3 | Read Dynamic Variables and Loop Current | none | Loop current (float), then unit code and float for each of PV, SV, TV and QV |
| 6 | Write Polling Address | Polling address (HART 6+: plus loop current mode) | Echo of the values |
| 7 | Read Loop Configuration | none | Polling address, loop current mode |
| 8 | Read Dynamic Variable Classifications | none | Classification code for each dynamic variable |
| 9 | Read Device Variables with Status | Device variable codes | Per variable: code, classification, unit, value, status |
| 11 | Read Unique Identifier Associated with Tag | Tag (packed ASCII) | Same layout as Command 0 |
| 12 | Read Message | none | 24-byte packed message |
| 13 | Read Tag, Descriptor, Date | none | Tag (6 bytes), descriptor (12 bytes), date (3 bytes) |
| 14 | Read Primary Variable Transducer Information | none | Sensor serial number, limits units, upper and lower sensor limits, minimum span |
| 15 | Read Device Information | none | Alarm selection, transfer function, PV units, upper and lower range values, damping, write-protect, distributor code, analog channel flags |
| 16 | Read Final Assembly Number | none | 3-byte number |
| 17, 18, 19 | Write Message, Write Tag/Descriptor/Date, Write Final Assembly Number | New values | Echo of the values |
| 20, 21, 22 | Read Long Tag, Read Unique ID by Long Tag, Write Long Tag | Long tag where applicable | 32-byte long tag or identifier (HART 6+) |
| 38 | Reset Configuration Changed Flag | none (HART 7 variants include a counter) | Status only |
| 48 | Read Additional Device Status | none (or echo of previous status) | Device-specific status bytes plus standardized status fields, layout revision-dependent |

#### Command 0 in Detail

Command 0 is special because it works before the master knows anything about the device. The master can address it by polling address (short frame). The legacy response carries these 12 data bytes after the 2-byte status:

| Offset | Content |
| --- | --- |
| 0 | `254` (fixed value) |
| 1 | Manufacturer ID |
| 2 | Device type |
| 3 | Minimum number of preambles the device needs on requests |
| 4 | Universal command revision (5, 6 or 7) |
| 5 | Device-specific command revision |
| 6 | Software revision |
| 7 | Hardware revision (5 bits) and physical signaling code (3 bits) |
| 8 | Flags |
| 9–11 | Device ID (24 bits) |

From these fields the master builds the long address (manufacturer ID, device type, device ID) and learns two revision numbers that govern which commands and payload layouts apply. The manufacturer ID, device type and device-specific revision together select the correct **Device Description**.

### Common Practice Commands

Common practice commands standardize functions that many devices share but not all need. If a device supports one, it must follow the standard layout. If it does not, it answers with response code 64.

| Cmd | Name | Typical request data |
| --- | --- | --- |
| 33 | Read Device Variables | Up to four device variable codes |
| 34 | Write Primary Variable Damping Value | Damping in seconds (float) |
| 35 | Write Primary Variable Range Values | Units code, upper range value (float), lower range value (float) |
| 36 | Set Primary Variable Upper Range Value | none (uses the present PV) |
| 37 | Set Primary Variable Lower Range Value | none (uses the present PV) |
| 40 | Enter/Exit Fixed Current Mode | Current in mA (float), 0 exits |
| 41 | Perform Self Test | none |
| 42 | Perform Device Reset | none |
| 43 | Set Primary Variable Zero | none |
| 44 | Write Primary Variable Units | Units code |
| 45 | Trim Loop Current Zero | Measured current (float) |
| 46 | Trim Loop Current Gain | Measured current (float) |
| 47 | Write Primary Variable Transfer Function | Code (0 = linear, 1 = square root, others vary) |
| 49 | Write Primary Variable Sensor Serial Number | 3-byte number |
| 50, 51 | Read and Write Dynamic Variable Assignments | Device variable codes for PV, SV, TV, QV |
| 53 | Write Device Variable Units | Variable code, units code |
| 54 | Read Device Variable Information | Variable code |
| 55 | Write Device Variable Damping Value | Variable code, damping |
| 57, 58 | Read and Write Unit Tag, Descriptor, Date | Tag, descriptor, date |
| 59 | Write Number of Response Preambles | Count |
| 103–109 | Burst mode configuration (burst period, trigger, command number, variable selection, control) | Command specific (HART 6 and later) |

The classification of individual numbers, and the numbering in the burst range, can vary by revision [Unverified]. Rely on the HCF Command Summary Specification for the target revision.

**Example: Range a Transmitter with Command 35**

To set 0–100 psi, the master sends Command 35 with 9 data bytes:

```plaintext
Data: 06  42 C8 00 00  00 00 00 00
|   |            |
|   |            +-- lower range value 0.0 (float)
|   +--------------- upper range value 100.0 (float, 0x42C80000)
      +------------------- units code 6 = psi
```

The device validates the values (response codes 3 and 4 indicate "passed parameter too large/small", and code 9 or 10 covers range-specific violations) and echoes the accepted values. Write commands may also return response code 7 (write-protect mode) if the device is locked. Behavior varies by device.

**Example: Fixed-Current Mode for Loop Testing**

Command 40 with a float payload of 12.0 forces the loop to 12 mA so a technician can verify the DCS input. Bit 3 of the device status byte ("loop current fixed") stays set until the master exits fixed mode by sending 0.0.

### Device Specific Commands

Device specific commands occupy 128–253. Each manufacturer defines them for features such as:

- Sensor characterization tables and calibration coefficients
- Proprietary diagnostics (for example valve signature tests, impulse-line blockage detection, vibration spectra)
- Advanced configuration (flow compensation, totalizer setup, display layout)
- Firmware and parameter management

Because the meaning of command 140 on one device bears no relation to command 140 on another, a host cannot interpret device specific commands without outside information. That information is the **Device Description (DD)**, a machine-readable file (HCF DD Language, later IEC 61804 EDDL) that lists the device's parameters, command numbers, data layouts, menus and help text. Newer tooling uses FDI packages (IEC 62769) or FDT/DTM components for the same purpose [Inference: tooling support varies by vendor and host].

The host's DD selection flow is:

```mermaid
flowchart LR
    C0[Send Command 0] --> ID[Read manufacturer ID, device type, device revision]
    ID --> LK[Look up matching DD in library]
    LK --> F{DD found?}
    F -- Yes --> FULL[Full access: universal, common practice and device specific commands via DD]
    F -- No --> GEN[Generic mode: universal and common practice commands only]
```

When no matching DD exists, a host still operates in generic mode. It can read variables, tags and status, and it can use common practice commands where supported.

### Response Structure

#### Response Code (first status byte)

If bit 7 is 0, the byte is a command response code. If bit 7 is 1, it signals a communication error detected at the data-link level.

| Value | Meaning |
| --- | --- |
| 0 | Success, no command-specific errors |
| 1 | Undefined |
| 2 | Invalid selection |
| 3 | Passed parameter too large |
| 4 | Passed parameter too small |
| 5 | Too few data bytes received |
| 6 | Device-specific command error |
| 7 | In write-protect mode |
| 8 | Update failure or warning (command-dependent) |
| 16 | Access restricted |
| 32 | Device busy |
| 33–36 | Delayed-response states (initiated, running, dead, conflict) |
| 64 | Command not implemented |

Codes 1–8 and others have command-specific nuances, so the table gives the general sense only [Unverified for every command].

**Communication error bits (when bit 7 is set):** bit 6 is vertical (parity) error, bit 5 is overrun, bit 4 is framing error, bit 3 is longitudinal (checksum) error, and bit 1 is buffer overflow. A device that detects a communication error generally returns the error code and the status byte, with no data.

#### Device Status (second status byte)

| Bit | Meaning |
| --- | --- |
| 7 | Field device malfunction |
| 6 | Configuration changed |
| 5 | Cold start |
| 4 | More status available (read it with Command 48) |
| 3 | Loop current fixed |
| 2 | Loop current saturated |
| 1 | Non-primary variable out of limits |
| 0 | Primary variable out of limits |

The device status byte appears in every reply, so a host monitoring Command 1 or Command 3 learns of malfunctions and configuration changes with no extra traffic. When bit 4 is set, a follow-up Command 48 reveals details. Command 38 clears the configuration-changed flag after a host has recorded the change.

### Worked Example: Command 1 Transaction

Assume a transmitter with manufacturer ID `0x1A`, device type `0x07` and device ID `0x123456` (hypothetical values), addressed by a primary master with a long frame.

**Address bytes:** `9A 07 12 34 56`. The first byte is `0x1A` with the master bit (`0x80`) set.

**Request (Command 1, no data):**

```plaintext
FF FF FF FF FF | 82 | 9A 07 12 34 56 | 01 | 00 | 6E
 preamble       delim   address        cmd  bc   checksum
```

Checksum: `82 ^ 9A ^ 07 ^ 12 ^ 34 ^ 56 ^ 01 ^ 00 = 6E`.

**Response (PV = 12.5 psi, no status flags set):**

```plaintext
FF FF FF FF FF | 86 | 9A 07 12 34 56 | 01 | 07 | 00 00 | 06 41 48 00 00 | 62
 preamble       delim   address        cmd  bc   rc st    unit + PV float   checksum
```

The byte count `07` equals 2 status bytes plus 5 data bytes. The PV bytes `41 48 00 00` decode as the IEEE 754 float 12.5 and unit code `06` is psi. The checksum is `86 ^ 9A ^ 07 ^ 12 ^ 34 ^ 56 ^ 01 ^ 07 ^ 00 ^ 00 ^ 06 ^ 41 ^ 48 ^ 00 ^ 00 = 62`.

**Timing.** Each byte takes 11 bits on the wire.

$$T_{\text{char}} = \frac{11}{1200} \approx 9.17\ \text{ms}$$

The request is 14 bytes and the reply is 21 bytes, so

$$T_{\text{req}} = \frac{14 \times 11}{1200} \approx 128.3\ \text{ms}, \qquad T_{\text{resp}} = \frac{21 \times 11}{1200} \approx 192.5\ \text{ms}$$



$$T_{\text{total}} \approx 128.3 + 192.5 = 320.8\ \text{ms}$$

This excludes the device's turnaround time, carrier-detect settling and the master's inter-message gap, which push a real transaction closer to 400–500 ms [Unverified exact figures; they depend on device and master]. Longer replies, such as Command 3 with a 26-byte data section, take proportionally longer.

### Python Frame Builder and Parser

The following sketch builds a long-frame request and parses a long-frame reply. It is a teaching model and assumes zero expansion bytes. It is not a certified HART stack.

```python
import struct
from functools import reduce

def checksum(data: bytes) -> int:
    return reduce(lambda a, b: a ^ b, data, 0)

def long_address(mfr_id, dev_type, dev_id, primary=True, burst=False):
    b0 = (mfr_id & 0x3F) | (0x80 if primary else 0) | (0x40 if burst else 0)
    return bytes([b0, dev_type & 0xFF]) + dev_id.to_bytes(3, "big")

def build_request(cmd, addr, data=b"", preambles=5):
    body = bytes([0x82]) + addr + bytes([cmd, len(data)]) + data
    return b"\xFF" * preambles + body + bytes([checksum(body)])

def parse_reply(frame: bytes):
    body = frame.lstrip(b"\xFF")
    delim = body[0]
    alen = 5 if delim & 0x80 else 1
    cmd = body[1 + alen]
    bc = body[2 + alen]
    end = 3 + alen + bc
    if checksum(body[:end]) != body[end]:
        raise ValueError("checksum mismatch")
    payload = body[3 + alen:end]
    return cmd, payload[0], payload[1], payload[2:]   # cmd, rc, status, data

addr = long_address(0x1A, 0x07, 0x123456)
req = build_request(1, addr)
print(" ".join(f"{b:02X}" for b in req))

reply = bytes.fromhex("FFFFFFFFFF869A07123456" + "010700000641480000" + "62")
cmd, rc, status, data = parse_reply(reply)
unit = data[0]
pv = struct.unpack(">f", data[1:5])[0]
print(f"cmd={cmd} response_code={rc} device_status=0x{status:02X}")
print(f"PV = {pv} (unit code {unit})")
```

**Output**

```plaintext
FF FF FF FF FF 82 9A 07 12 34 56 01 00 6E
cmd=1 response_code=0 device_status=0x00
PV = 12.5 (unit code 6)
```

A production implementation must also handle expansion bytes, parity and framing errors at the UART, response-code and device-status interpretation, retries, and master arbitration timing.

### Special Mechanisms Related to Commands

#### Burst Mode

In **burst mode** a device repeatedly transmits a configured command reply (commonly Command 1, 2, 3 or 9, or in HART 7 several selected messages) without being polled. The delimiter's burst frame type (`0x01` or `0x81`) and the burst bit in the address flag these frames. Burst mode increases the update rate on point-to-point loops. The common practice burst commands configure which reply to send, its variables and its trigger or period.

#### Delayed Response

If a command takes too long to execute, the device can answer with response code 33 ("delayed response initiated"). The master then retries the same request periodically. Code 34 means the operation is still running, and the final successful reply returns the real data. Codes 35 and 36 report failure and conflict.

#### Extended Command

Command 31 allows command numbers above 255 by carrying a 16-bit command number inside the data field [Unverified: confirm exact byte layout]. This extends the command space without changing the base frame.

### Design and Implementation Guidance

- **Always start with Command 0.** Use the returned revision levels to select the correct payload layouts, because Command 15 or Command 48 can differ between HART 5, 6 and 7.
- **Handle response code 64 gracefully.** A host should degrade to the commands a device supports rather than treat "not implemented" as a fault.
- **Treat device status as health data.** Check bits 7 (malfunction) and 4 (more status) on every reply.
- **Respect write protection.** A write command that returns code 7 or 16 reflects a device lock or access restriction. Do not retry blindly.
- **Never hard-code device specific commands without a DD.** The same number can mean different things across manufacturers, device types and even device-specific revisions.
- **Validate before writing.** Range, units and damping commands accept floats that can silently reshape a control loop, so confirm values and the loop's control state first.
- **Restore fixed-current mode.** After a loop test with Command 40, send the exit value so the device returns to normal output.
- **Verify the checksum and parity.** Reject frames with communication error bits or a bad longitudinal parity and retry.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Response code 64 | Command not supported by this device or revision | Confirm class and revision from Command 0 and the DD |
| Response code 5 | Request carried too few data bytes | Check payload length against the command specification |
| Response code 7 | Device write-protected | Check the hardware jumper or software lock |
| Bit 7 set in the first status byte | Communication error | Inspect parity, framing and checksum; check loop noise and capacitance |
| Reply values nonsensical | Wrong payload layout for the device's HART revision | Re-read Command 0 and use the matching specification |
| Device specific command behaves strangely | DD mismatched to device-specific revision | Load the DD that matches manufacturer, type and revision |
| Configuration-changed flag keeps reappearing | Host never sent Command 38 | Acknowledge the change after recording it |

### Conclusion

The HART command structure balances interoperability and flexibility. Universal commands give every host the same view of identity, process variables, tags and status. Common practice commands standardize shared optional functions such as ranging, trim, fixed-current testing and burst configuration. Device specific commands expose each manufacturer's unique features, and they are interpreted through a Device Description selected by the manufacturer ID, device type and revision returned by Command 0. Every reply carries a response code and a device status byte, so success, errors and device health are reported with each transaction. A correct implementation identifies the device first, selects the layouts that match its revisions, validates each frame's checksum and status, and uses device specific commands only with the proper DD.

**Related Topics**

- HART data link layer: preamble, delimiter, address and checksum handling
- HART physical layer: Bell 202 FSK modulation and loop electrical requirements
- Point-to-point and multidrop addressing, polling and long-frame discovery
- Device Description technologies: HCF DD, EDDL (IEC 61804), FDI (IEC 62769), FDT/DTM
- HART 7 features: report-by-exception, multiple burst messages, event notification, expanded device types
- Loop calibration and trim procedures using Commands 40, 43, 45 and 46
- Additional device status (Command 48) and NAMUR NE107 diagnostic mapping
- HART gateways, multiplexers and I/O cards for asset management systems
- HART protocol conformance testing and registration