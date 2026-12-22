## GE SNP


### Overview and Historical Context

SNP (Series Ninety Protocol) is the proprietary serial communication protocol of the GE Fanuc Series 90 programmable logic controller family. The family was later marketed under GE Intelligent Platforms and then Emerson. It is used on the Series 90-30, Series 90-70, Series 90 Micro, and VersaMax controllers. Later PACSystems RX3i and RX7i controllers keep an SNP slave capability on their serial ports.

SNP lets a host (a programming workstation, HMI, SCADA driver, data logger, or another controller) read and write PLC memory, read controller status and fault tables, change the PLC run/stop state, and upload or download the control program. The same Series 90 programming software (Logicmaster 90, VersaPro, Control, and Proficy Machine Edition) used SNP over the CPU serial port for connecting to a controller in many installations.

Three related communication choices appear on Series 90 serial ports:

- **SNP (full)** is the original master/slave protocol. It includes status, memory, logic, and configuration services.
- **SNP-X** is a reduced, faster profile for efficient memory access. It was designed so third-party HMI and driver developers could implement it easily.
- **SNP master (via COMMREQ)** lets a CPU or communications module initiate SNP requests to other Series 90 devices.

SNP is a legacy technology that remains common in brownfield plants. Its Ethernet-era counterpart is **SRTP** (Service Request Transport Protocol), which carries the same family of Series 90 service requests over TCP. Product lifecycle status varies by catalog number and should be checked with the vendor.

**Key Points**

- SNP is a **half-duplex master/slave** serial protocol. The master selects ("attaches" to) one slave by its **SNP ID** and then exchanges request/response messages with it.
- A **Break** condition on the line resets slave communication state so that a new attach can be issued. Break handling is a frequent source of trouble with USB-serial adapters and serial-to-Ethernet gateways.
- Data is addressed by **memory type and offset** (for example %R registers, %I inputs, %M markers), not by tag names.
- Ladder logic addresses are **1-based** (%R1 is the first register), while protocol offsets are normally **0-based**.
- Access is controlled by four **privilege levels** protected by passwords. The password is sent without encryption.
- SNP has no encryption, and it offers no authentication beyond the passwords.

### Protocol Stack Architecture

```mermaid
flowchart TD
    A["Host application: programming software, HMI, SCADA driver, data logger"]
    B["Series 90 service requests: read/write memory, status, fault tables, run/stop, program transfer, privilege change"]
    C["SNP / SNP-X message layer: attach, request, response, sequencing, completion status"]
    D["Link control: Break, SNP ID selection, timeouts, turnaround delay"]
    E["Serial framing: start bit, 8 data bits, parity, stop bit"]
    F["Physical: RS-232 via converter, RS-422/485 multidrop"]
    A --> B --> C --> D --> E --> F
```

| Layer | Function in SNP |
| --- | --- |
| Application | Series 90 service requests, the same request family that SRTP carries over Ethernet |
| Message | Attach, request, response, and error status for each exchange |
| Link control | Break handling, SNP ID addressing, response timeout, turnaround delay |
| Framing | Asynchronous serial characters, 8 data bits with optional parity |
| Physical | RS-485 (4-wire style) on the CPU port, RS-232 through a converter |

[Inference: the layer mapping is a simplified summary, because the protocol is documented by the vendor as a single serial protocol rather than as separate OSI layers.]

### Physical Layer and Serial Configuration

#### Interfaces

| Interface | Typical use | Notes |
| --- | --- | --- |
| RS-485 (CPU port) | Native port on Series 90-30 and 90-70 CPUs, 15-pin D-sub | Supports multidrop. Signal pairs for transmit and receive plus handshake lines |
| RS-232 | PC or HMI to one PLC | Normally obtained through an RS-485/RS-232 converter (for example the IC690ACC901 mini converter) or a CPU's second built-in port |
| RS-232 / RS-485 (Micro, VersaMax) | Built-in ports, model dependent | Check the CPU datasheet for the available port types |

The mini converter is normally powered from the +5 V pin of the CPU port, so a converter that appears dead may indicate a wiring or port fault. [Unverified: pin assignments and the converter's power source vary by hardware generation. Consult the installation manual for the module in use.]

#### Typical Serial Parameters

| Parameter | Typical options or default |
| --- | --- |
| Data rate | 300 to 19200 bit/s on older CPUs, up to 115200 bit/s on later CPUs and PACSystems |
| Data bits | 8 |
| Parity | Odd (common default), even, or none |
| Stop bits | 1 or 2 |
| Flow control | None or hardware, depending on the port and mode |
| Timeout | None, very long, long, medium, or short |
| Turnaround delay | None, 10 ms, 100 ms, or 500 ms |
| SNP ID | Up to 7 ASCII characters, used to select a slave on a multidrop line |

A frequently cited default is **19200 bit/s, odd parity, 8 data bits, 1 stop bit** on the Series 90 CPU port. [Unverified: defaults depend on the CPU model and firmware release.]

With the parity bit enabled, each character on the wire is 11 bits (1 start, 8 data, 1 parity, 1 stop). The character time is therefore

$$t_{char} = \frac{n_{bits}}{\text{baud}} = \frac{11}{19200} \approx 0.573\ \text{ms}$$

#### Multidrop Topology

```mermaid
flowchart LR
    H["Host PC with RS-232 port"] --- CV["RS-232 to RS-485 converter"]
    CV --- BUS["Shielded twisted-pair trunk"]
    BUS --- A["PLC A (SNP ID: LINE01)"]
    BUS --- B["PLC B (SNP ID: LINE02)"]
    BUS --- C["PLC C (SNP ID: LINE03)"]
    BUS --- T["Terminator at far end"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" role="img">
<title>SNP Multidrop RS-485 Wiring (svg_diagram)</title>
<rect x="0" y="0" width="760" height="260" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">SNP Multidrop RS-485 Wiring (svg_diagram)</text>
<rect x="20" y="90" width="110" height="60" rx="6" fill="#e6f0fa" stroke="#1f4e79" stroke-width="2" />
<text x="75" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Host PC</text>
<text x="75" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">RS-232 port</text>
<rect x="160" y="100" width="90" height="40" rx="6" fill="#fff4d6" stroke="#8a6d00" stroke-width="2" />
<text x="205" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Converter</text>
<line x1="130" y1="120" x2="160" y2="120" stroke="#222222" stroke-width="3" />
<line x1="250" y1="120" x2="700" y2="120" stroke="#222222" stroke-width="5" />
<rect x="700" y="108" width="24" height="24" fill="#f5d6d6" stroke="#8a1c1c" stroke-width="2" />
<text x="712" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#8a1c1c">Term.</text>
<line x1="340" y1="120" x2="340" y2="170" stroke="#222222" stroke-width="3" />
<line x1="460" y1="120" x2="460" y2="170" stroke="#222222" stroke-width="3" />
<line x1="580" y1="120" x2="580" y2="170" stroke="#222222" stroke-width="3" />
<rect x="290" y="170" width="100" height="56" rx="6" fill="#e6f0fa" stroke="#1f4e79" stroke-width="2" />
<rect x="410" y="170" width="100" height="56" rx="6" fill="#e6f0fa" stroke="#1f4e79" stroke-width="2" />
<rect x="530" y="170" width="100" height="56" rx="6" fill="#e6f0fa" stroke="#1f4e79" stroke-width="2" />
<text x="340" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PLC A</text>
<text x="340" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">ID: LINE01</text>
<text x="460" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PLC B</text>
<text x="460" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">ID: LINE02</text>
<text x="580" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PLC C</text>
<text x="580" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">ID: LINE03</text>
</svg>

Design rules:

- Every PLC on the line needs a **unique SNP ID**. A PLC left at the blank default is suitable only for a point-to-point link.
- Use shielded twisted-pair cable. Terminate the two physical ends of the trunk only, and ground the shield at one point.
- The commonly cited limits are about 8 PLCs per multidrop line and about 1200 m (4000 ft) of RS-485 cable, with RS-232 limited to roughly 15 m. [Unverified: limits depend on the CPU, baud rate, and cable. Confirm them in the hardware manual.]
- Keep the data rate the same on every device.

### Session Model: Break, Attach, Request, Response

SNP is connection-oriented in a lightweight sense. The master does not send a request to a slave directly. It first **attaches** to that slave by sending the slave's SNP ID, and only the attached slave answers subsequent requests.

```mermaid
sequenceDiagram
    participant M as SNP Master
    participant A as Slave A (ID LINE01)
    participant B as Slave B (ID LINE02)
    M->>A: Break (all slaves return to idle)
    M->>A: Attach (SNP ID = LINE01)
    A-->>M: Attach response
    M->>A: Request: read %R100, 10 words
    A-->>M: Response: completion status plus data
    M->>A: Request: read %I, bit mode
    A-->>M: Response
    M->>B: Break
    M->>B: Attach (SNP ID = LINE02)
    B-->>M: Attach response
    M->>B: Request: read %R1, 5 words
    B-->>M: Response
```

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Break: Master needs a new slave
    Break --> Attaching: Break complete
    Attaching --> Attached: Attach response with matching ID
    Attaching --> Idle: Timeout or no response
    Attached --> Attached: Request and response exchange
    Attached --> Break: Switch slave or recover from error
    Attached --> Idle: Session closed
```

Operational rules:

- The master drives all traffic. A slave never transmits spontaneously.
- When the master wants to talk to a different slave, it typically issues a Break and a new Attach. Polling many slaves in round-robin fashion therefore carries a per-switch overhead. [Inference: the per-switch cost depends on the Break duration and the attach message length, so measure it on the actual link.]
- A Break is a continuous space condition longer than a normal character. Its minimum duration and the slaves' idle timeout are set in the device manuals. [Unverified: exact duration values vary by device.]
- If a response does not arrive within the timeout, the master should treat the session as lost, send a Break, and re-attach.

### Message Structure

Each SNP message carries a message type, sequencing information, a length, a data section, and a check value that lets the receiver detect corrupted messages. Attach messages carry the 7-character SNP ID. Request messages carry a Series 90 service request code and its parameters. Response messages carry a completion status (success, or a major/minor error code pair) followed by returned data.

| Message element | Purpose |
| --- | --- |
| Message type | Distinguishes attach, request, response, and acknowledgement messages |
| Sequence information | Matches a response to the request that caused it |
| Length | Number of data bytes in the message |
| Service request code | Identifies the operation, such as read system memory or return PLC status |
| Parameters | Memory selector, starting offset, number of elements |
| Data | Values written to or read from the PLC |
| Check value | Detects transmission errors |

[Unverified: byte offsets, message-type codes, and the exact check algorithm are defined in the GE SNP reference manual and are not reproduced here. Use the vendor document or a verified driver when implementing a custom stack.]

Long transfers, such as program blocks or large memory ranges, are split across several messages. The master assembles the segments in order and treats any missing or malformed segment as a failed transaction.

### Series 90 Service Requests

| Service group | Typical operations |
| --- | --- |
| Status and identity | Return PLC short status, controller type and ID, control program name, PLC date and time |
| Memory read | Read system memory (registers, discretes, analog), task memory, program block memory |
| Memory write | Write system memory, task memory, program block memory |
| Forcing | Toggle or set overrides on discrete points |
| Fault handling | Read the PLC fault table and I/O fault table, clear faults |
| Control | Set the PLC to RUN or STOP, set the date and time |
| Program transfer | Upload or download logic blocks and configuration |
| Access control | Change the privilege level (password entry) |

SNP-X exposes mainly the status and memory read/write operations. Program transfer and configuration services are normally limited to full SNP. [Unverified: the exact SNP-X command subset varies by CPU and firmware.]

### Memory Types and Addressing

#### Series 90 Reference Memory

| Memory | Meaning | Size of one element | Typical range on a Series 90-30 CPU |
| --- | --- | --- | --- |
| %I | Discrete inputs | 1 bit | 512 points |
| %Q | Discrete outputs | 1 bit | 512 points |
| %M | Internal markers | 1 bit | 1024 points |
| %T | Temporary markers | 1 bit | 256 points |
| %G | Genius global data | 1 bit | 1280 points |
| %S | System status bits (read only) | 1 bit | 128 points |
| %SA, %SB, %SC | System status bits | 1 bit | 128 points each |
| %AI | Analog inputs | 16-bit word | 128 to 512 words |
| %AQ | Analog outputs | 16-bit word | 64 to 128 words |
| %R | Registers | 16-bit word | 1024 to 32640 words |

[Unverified: ranges vary by CPU model. Check the CPU data sheet for the exact limits.]

#### Memory Selector Codes

Series 90 service requests identify a memory area with a numeric selector. Discrete memories can be accessed either in **byte mode** (8 points per byte) or in **bit mode** (one point per element).

| Memory | Word / byte selector | Bit-mode selector |
| --- | --- | --- |
| %R | 8 | not applicable |
| %AI | 10 | not applicable |
| %AQ | 12 | not applicable |
| %I | 16 | 70 |
| %Q | 18 | 72 |
| %T | 20 | 74 |
| %M | 22 | 76 |
| %SA | 24 | 78 |
| %SB | 26 | 80 |
| %SC | 28 | 82 |
| %S | 30 | 84 |
| %G | 56 | 86 |

[Inference: these selector numbers match those documented for the Series 90 service-request model, including the model carried over SRTP. Confirm them against the SNP reference before using them in a custom driver.]

#### Address Conversion

Ladder programs and programming software number memory from 1. Protocol requests use a zero-based offset.

$$offset = address_{PLC} - 1$$

**Example**

Read 10 registers starting at %R100:

- Memory selector: 8 (%R)
- Starting offset: $100 - 1 = 99 = \text{0x0063}$
- Element count: $10 = \text{0x000A}$
- Expected data size: $10 \times 2 = 20$ bytes

**Output**

The PLC replies with a completion status followed by 20 data bytes. The first two bytes hold the value of %R100, the next two hold %R101, and so on.

#### Data Encoding

- A 16-bit word is transmitted low byte first (little-endian). [Inference: this follows the byte order of the Intel-based CPUs and the documented Series 90 data format. Verify with captured traffic.]
- A 32-bit integer (DINT) or a 32-bit floating-point value (REAL) occupies **two consecutive registers**, with the least significant word in the lower-numbered register.
- REAL values use IEEE 754 single precision. Floating-point support depends on the CPU model. Some early Series 90-30 CPUs do not support REAL math.

**Example**

Registers %R101 and %R102 hold `0x0000` and `0x3F80`. The combined 32-bit value is `0x3F800000`, which is IEEE 754 for 1.0.

**Output**

The host decodes the pair as REAL 1.0. If the host assumes the opposite word order, it would read `0x00003F80` as a tiny denormalized number, so word order must be checked once against a known value.

### Privilege Levels and Passwords

Series 90 CPUs protect data and program access with four privilege levels, each of which can be protected by a password.

| Level | Typical access (varies by CPU) |
| --- | --- |
| 1 | Read access to data and status |
| 2 | Read access plus limited data writes |
| 3 | Data and override writes, with restrictions on program changes |
| 4 | Unrestricted access, including program and configuration changes |

A master that needs more access than the default level sends a **change privilege level** service request containing the password. If the level is not high enough for an operation, the slave rejects the request with an insufficient-privilege status. [Unverified: the exact rights per level differ by CPU family.]

The password is sent without encryption, so anyone able to capture the serial line can recover it (see Security Considerations).

### SNP Master Operation

A Series 90 CPU or communications module that supports SNP master functions initiates requests through a **COMMREQ** function block. The ladder program builds a command block in registers, and the COMMREQ instruction passes it to the serial port task.

A typical COMMREQ command block contains:

| Word | Content |
| --- | --- |
| 1 | Length of the data block |
| 2 | Wait/no-wait flag |
| 3 | Status pointer memory type |
| 4 | Status pointer offset |
| 5 | Idle timeout |
| 6 | Maximum communication time |
| 7 onward | Command-specific data (for example the SNP ID, memory selector, offset, and count) |

**Example**



```
// Ladder pseudo-structure for an SNP master read
|--[ TRIGGER ]--------------------------[ COMMREQ ]--|
                                         IN    = %R0001  (command block start)
                                         SYSID = rack/slot of the port
                                         TASK  = port task number
                                         FT    => %Q0001 (fault output)
```

**Output**

If the function block executes normally, the serial task performs the attach and read exchange and writes a completion status to the status pointer location. The ladder program checks the status word before using the received data. [Unverified: command block layout, task numbers, and master support depend on the CPU or module. Consult the serial communications manual for the specific product.]

### CPU Scan Interaction

Series 90 CPUs service serial port requests during a dedicated portion of the scan, called the **programmer window** for the programmer/SNP port. The window mode and its length are configured in the CPU settings:

- **Run-to-completion** processes every pending request fully, which minimizes communication latency but can stretch the scan.
- **Constant window** reserves a fixed time (in milliseconds) per scan for communications, which keeps the scan predictable but limits throughput.

Response latency therefore includes the CPU scan time in addition to the serial transmission time. [Unverified: default window times differ by CPU model.]

### Performance Estimation

The time to transmit $N$ characters is

$$T_{tx} = N \cdot t_{char} = \frac{11 \cdot N}{\text{baud}}$$

and a single transaction takes approximately

$$T_{trans} \approx T_{req} + T_{CPU} + T_{turn} + T_{resp}$$

where $T_{CPU}$ is the time until the CPU services the request in its window and $T_{turn}$ is the configured turnaround delay.

**Example**

Read 10 registers at 19200 bit/s with 11 bits per character. Assume 20 bytes of request overhead and 20 bytes of response overhead plus 20 data bytes. [Inference: the overhead values are assumptions for illustration only.]

- Request: $20 \times 0.573 = 11.5\ \text{ms}$
- Response: $(20 + 20) \times 0.573 = 22.9\ \text{ms}$
- Wire time: $11.5 + 22.9 = 34.4\ \text{ms}$

With an assumed 10 ms CPU service delay and no turnaround delay, the transaction takes about 45 ms.

**Output**

The link can sustain roughly 20 such reads per second per slave at best. If the master must Break and re-attach on every switch between slaves, the effective rate across a multidrop line is lower, so group related data into contiguous register blocks and read it with a few large requests.

Design guidance:

- Place data that an HMI or SCADA system needs in **contiguous %R ranges** so that one request retrieves it.
- Poll at the slowest rate the process allows.
- Keep each slave attached for several requests before switching.
- Use the highest baud rate that the cable length and the slowest device support.

### Host-Side Implementation Reference

The following Python helpers cover the parts that do not depend on the exact frame layout: address conversion, memory selectors, data decoding, and timing. The message encoder and the attach sequence must follow the vendor SNP reference.

```python
import struct
from dataclasses import dataclass

# Series 90 memory selectors (word/byte mode and bit mode)
SEL_WORD = {"%R": 8, "%AI": 10, "%AQ": 12}
SEL_BYTE = {"%I": 16, "%Q": 18, "%T": 20, "%M": 22,
            "%SA": 24, "%SB": 26, "%SC": 28, "%S": 30, "%G": 56}
SEL_BIT  = {"%I": 70, "%Q": 72, "%T": 74, "%M": 76,
            "%SA": 78, "%SB": 80, "%SC": 82, "%S": 84, "%G": 86}

def to_offset(plc_address: int) -> int:
    """Ladder addresses are 1-based, protocol offsets are 0-based."""
    if plc_address < 1:
        raise ValueError("PLC addresses start at 1")
    return plc_address - 1

def char_time_s(baud: int, data_bits: int = 8, parity: bool = True,
                stop_bits: int = 1) -> float:
    bits = 1 + data_bits + (1 if parity else 0) + stop_bits
    return bits / baud

def words_to_bytes(words):
    return struct.pack(f"<{len(words)}H", *words)

def bytes_to_words(raw: bytes):
    return list(struct.unpack(f"<{len(raw) // 2}H", raw))

def dint(lo: int, hi: int) -> int:
    return struct.unpack("<i", struct.pack("<HH", lo, hi))[0]

def real(lo: int, hi: int) -> float:
    return struct.unpack("<f", struct.pack("<HH", lo, hi))[0]

@dataclass
class ReadRequest:
    selector: int
    offset: int
    count: int

class SnpSession:
    def __init__(self, port, snp_id: str):
        self.port = port            # a pyserial Serial object
        self.snp_id = snp_id[:7]

    def send_break(self, duration: float = 0.1):
        self.port.send_break(duration=duration)   # duration per device manual

    def attach(self):
        raise NotImplementedError("Attach message layout: see GE SNP reference")

    def read(self, req: ReadRequest) -> bytes:
        raise NotImplementedError("Request encoding: see GE SNP reference")

print(char_time_s(19200) * 1000)       # about 0.573 ms per character
print(real(0x0000, 0x3F80))            # 1.0
print(to_offset(100))                  # 99
```

Implementation guidance:

- Verify the **Break** support of the serial adapter. Many USB-serial adapters cannot generate a controllable Break.
- Flush the receive buffer before each request, and validate the check value and completion status of every response.
- Implement a timeout that triggers Break and re-attach rather than blind retries.
- Do not write to registers that the ladder logic also writes, unless the program is designed for it.
- Respect the CPU's privilege level, and request a higher level only for the duration of the operation that needs it.

### Configuration and Commissioning Workflow

1. Open the CPU's hardware configuration in the programming software, and select the serial port (for example Port 1) and its protocol mode (SNP, SNP-X, RTU, or Serial I/O, depending on the CPU).
2. Set the data rate, parity, stop bits, flow control, timeout, and turnaround delay. Use the same settings in the host driver.
3. Assign a unique **SNP ID** to each PLC on a multidrop line.
4. Store the configuration to the PLC and cycle power if the CPU requires it.
5. Wire the cable, install the converter if the host has RS-232, and place terminators at the two ends of the trunk.
6. Connect with the programming software or a driver test utility, and confirm that every PLC answers on its SNP ID.
7. Read a known register (for example a test value written by ladder logic) to validate address offset and word order.
8. Verify the privilege levels, and confirm that writes are rejected at the lowest level.
9. Document the SNP IDs, serial settings, and the register map that the host application uses.

### Comparison with Related Protocols

| Attribute | GE SNP | GE SRTP | Modbus RTU | Omron Host Link | Mitsubishi MC Protocol (serial) |
| --- | --- | --- | --- | --- | --- |
| Medium | RS-232/485 serial | Ethernet (TCP) | RS-232/485 serial | RS-232/422/485 serial | RS-232/422/485 serial |
| Encoding | Binary | Binary | Binary | ASCII | ASCII or binary |
| Addressing | Memory selector and offset | Memory selector and offset | Coil and register numbers | Memory area headers and addresses | Device code and number |
| Session model | Break and attach by SNP ID | TCP connection | Slave address per frame | Unit number per frame | Station number per frame |
| Program transfer | Yes (full SNP) | Yes | No | Limited | Yes |
| Access control | Four privilege levels with passwords | Same privilege model | None | None | Remote password on some modules |
| Typical use | Programming, HMI, data logging | Programming and monitoring over Ethernet | General interoperability | Omron PLC integration | Mitsubishi PLC integration |

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No response at all | Wrong data rate or parity, wrong cable, port not set to SNP mode, converter unpowered | Compare the host and CPU settings, verify the port mode, check converter power and wiring |
| Attach fails | SNP ID mismatch, ID not configured, trailing characters in the ID | Read the ID from the configuration, and match case and length exactly |
| Works for one PLC but not the second | Duplicate or missing SNP ID, missing Break, terminator on the wrong node | Check each PLC's ID, and confirm that the master issues a Break before attaching |
| Intermittent timeouts | Noise, long cable, poor shield grounding, timeout or turnaround setting too short | Shorten the cable, ground the shield at one point, lengthen the timeout and turnaround delay |
| Break not recognized | USB-serial adapter cannot send a true Break, or a gateway drops it | Use a native serial port or an adapter with Break support |
| Reads succeed, writes are rejected | Privilege level too low, CPU in a protected state, memory protect switch on | Change the privilege level with the correct password, check the switch and protection settings |
| Values appear swapped or wrong | Word order or byte order assumed incorrectly, or 0-based and 1-based offsets confused | Test with a known REAL and a known register, and subtract 1 from ladder addresses |
| Request rejected as illegal memory | Address beyond the CPU's configured range, wrong selector | Compare the request with the CPU's memory sizes |
| Slow response times | Low baud rate, long scan, constant-window setting too small, frequent re-attach | Raise the baud rate, adjust the window mode, and group requests |
| CPU in STOP or faulted | Run/stop switch, fault condition | Read the PLC fault table, and review the status request response |

Useful tools include the programming software's communications diagnostics, a serial line monitor or protocol analyzer with Break detection, a loopback tester for the cable, and a multimeter or oscilloscope for the RS-485 signal levels.

### Security Considerations

- SNP provides **no encryption**. Passwords sent with the change-privilege request, and all process data, appear in cleartext on the line.
- The only built-in protection is the **privilege-level password mechanism**. Short passwords are guessable, and a captured password can be replayed. [Unverified: password strength rules depend on the CPU and software version.]
- A master with sufficient privilege can write data, force points, stop the CPU, and download a replacement program, so physical access to the serial port is equivalent to control of the machine.
- Serial-to-Ethernet gateways that tunnel SNP extend this exposure to the IP network.

Mitigations:

- Restrict physical access to serial ports and cabinets, and disable or cover unused ports where the hardware supports it.
- Set strong passwords at all four privilege levels, and avoid leaving a CPU at the default open access.
- Use the CPU's run/stop and memory protect switches, and enable block locking or OEM protection for critical logic where available.
- Place any serial gateway behind a firewall, and allow only the authorized host to reach it.
- Monitor for unexpected STOP commands, program downloads, and privilege changes.
- Move supervisory access to secured Ethernet-based interfaces, such as OPC UA on PACSystems controllers, when practical.

### Migration and Interoperability

- **SNP to SRTP or Modbus TCP:** Series 90-30 CPUs with built-in Ethernet and Ethernet interface modules, and PACSystems controllers, offer SRTP and Modbus TCP. SRTP uses the same family of service requests, so a driver that already understands Series 90 memory selectors needs mostly a transport change.
- **SNP to OPC UA:** PACSystems RX3i and RX7i controllers and gateway software can expose data through OPC UA, which adds authentication and encryption.
- **Serial gateways:** a gateway that tunnels the serial stream over TCP keeps the existing host software running, but it must pass the Break condition. [Inference: many generic device servers do not forward a Break, which makes the attach sequence fail. Check for a "Break forwarding" option.]
- **Memory map documentation:** before replacing a CPU, record the register ranges, the data types (INT, DINT, REAL), the word order, and the SNP IDs that the host depends on.
- **Spares and obsolescence:** many Series 90 CPUs, converters, and programming cables are discontinued or in limited-supply phases. Archive the project files, the serial settings, and the software versions [Unverified: lifecycle status varies by product].

### Common Pitfalls

- Using 1-based ladder addresses as protocol offsets, which reads the neighboring register.
- Giving two PLCs on a multidrop line the same SNP ID, or leaving the ID blank on a multidrop line.
- Mismatching parity between the host and the CPU. Odd parity is a common default, and many drivers default to none.
- Using an adapter or gateway that cannot send or forward a Break.
- Forgetting a termination resistor, or terminating at an intermediate node.
- Assuming the REAL word order without testing against a known value.
- Writing to a memory area from both the host and the ladder program, which causes data overwrites.
- Leaving the CPU at open privilege access with no password.
- Setting the timeout or turnaround delay too short for a long cable or a slow scan.
- Polling many slaves in an interleaved pattern, which causes a Break and attach for every request.

### Review Questions

1. Explain the role of the SNP ID and the Break condition. Why does a multidrop master need both?
2. Calculate the character time, and the wire time for a 60-byte message, at 9600 bit/s with 8 data bits, odd parity, and 1 stop bit.
3. A ladder program stores a setpoint in %R250. What offset does a host use to read it, and what memory selector applies?
4. Two registers hold `0x0000` (lower) and `0x40A0` (higher). What REAL value do they represent if the lower register holds the least significant word?
5. List three reasons a read request might succeed while a write request is rejected.
6. Describe how SNP-X differs from full SNP, and name an operation that is normally available only in full SNP.
7. Name three security weaknesses of SNP and three countermeasures.

**Conclusion**

GE SNP is a half-duplex serial master/slave protocol for the Series 90 PLC family, built around Break-and-attach slave selection by SNP ID and a set of Series 90 service requests that read and write memory, report status, control the CPU, and transfer programs. Its main design features are zero-based memory selector and offset addressing, four password-protected privilege levels, and a reduced SNP-X profile for efficient third-party access. Engineers who maintain installed systems need to understand serial settings, multidrop wiring, address and word-order conventions, scan-window effects on latency, and the lack of encryption in the protocol. They also need a plan for moving supervisory access to Ethernet-based interfaces. Specific limits, defaults, frame layouts, and command availability vary by CPU family and firmware, so verify them against the vendor documentation before modifying a live system.

**Related Topics**

- GE SRTP (Service Request Transport Protocol) over Ethernet
- Series 90-30 and 90-70 CPU serial port configuration
- COMMREQ function block and serial communications modules (CMM, PCM)
- Modbus RTU slave mode on Series 90 and PACSystems controllers
- Serial I/O (custom ASCII) protocol on Series 90 ports
- GE Ethernet Global Data (EGD) and PACSystems RX3i communications
- Proficy Machine Edition and VersaPro communication setup
- RS-485 wiring, termination, and grounding practices
- Serial-to-Ethernet gateways and Break forwarding
- Migration planning from Series 90 to PACSystems platforms