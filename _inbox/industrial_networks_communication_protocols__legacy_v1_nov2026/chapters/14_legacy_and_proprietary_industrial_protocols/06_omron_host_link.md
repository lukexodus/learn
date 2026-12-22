## Omron Host Link


### Overview and Historical Context

Host Link is Omron's proprietary ASCII-based serial command/response protocol, used since the early SYSMAC C-series PLCs to let a host computer (PC, HMI, SCADA station, or another controller) read and write PLC memory, change the operating mode, and read status information. It is carried over RS-232C, RS-422A, or RS-485 serial ports, normally the built-in peripheral/host port or a serial communications unit/board.

Two protocol variants are commonly documented:

- **Host Link (C-mode) commands:** the original command set, designed around the C-series and CPM/CQM/CJ/CS/CP family memory areas. Commands use a two-character header code (for example, `RD`, `WR`, `RR`, `WR`, `MS`, `SC`) and are the form most often encountered in legacy installations.
- **FINS commands over Host Link (FINS-mode, also called "Host Link with FINS"):** a FINS (Factory Interface Network Service) message wrapped in a Host Link frame, which gives access to the larger CS/CJ/CP/NJ-era command set and to FINS network routing across serial, Controller Link, and Ethernet networks.

Host Link is a legacy technology that remains common in the installed base, particularly for HMI-to-PLC links, barcode and instrument gateways, and older SCADA drivers. Newer Omron systems favor EtherNet/IP, FINS/UDP, FINS/TCP, and OPC UA. Product lifecycle status varies by catalog number and should be checked with the vendor.

**Key Points**

- Host Link is a **master/slave** protocol: the host sends a command frame, and the PLC (identified by a unit number) sends exactly one response frame.
- The frames are **human-readable ASCII**, which makes the protocol easy to debug with a terminal emulator.
- Every frame is delimited by `@` (start) and `*` followed by a carriage return (end), and protected by a **two-character FCS** (an XOR checksum written in hexadecimal).
- Up to **32 PLCs** (unit numbers 00 to 31) can share one RS-422A/485 line, and one RS-232C link addresses a single PLC.
- Long data exchanges are split across multiple frames using a **delimiter** mechanism.
- Host Link has no authentication, encryption, or integrity protection beyond the FCS.

### Protocol Stack Architecture

```mermaid
flowchart TD
    A["Host application: SCADA, HMI, PC program"]
    B["Host Link C-mode commands (RD, WR, RR, MS, SC, ...)"]
    C["FINS-mode: FINS command wrapped in a Host Link frame (header code FA)"]
    D["Host Link frame: @, unit number, header code, text, FCS, *, CR"]
    E["Serial link: RS-232C, RS-422A, RS-485, 7 or 8 data bits"]
    A --> B --> D
    A --> C --> D
    D --> E
```

| Layer | Function in Host Link |
| --- | --- |
| Application | Memory read/write, status read, mode change, error read/clear, test |
| Command layer | C-mode two-character headers or FINS command codes |
| Frame layer | ASCII framing, unit addressing, FCS, delimiters, segmentation |
| Physical | RS-232C (point-to-point), RS-422A (4-wire multidrop), RS-485 (2-wire multidrop) |

### Physical Layer and Serial Settings

#### Interfaces

| Interface | Typical use | Notes |
| --- | --- | --- |
| RS-232C | One host to one PLC, short distance | Typical maximum cable length 15 m |
| RS-422A (4-wire) | Multidrop with up to 32 units | Typical maximum length 500 m to 1.2 km depending on baud rate and unit |
| RS-485 (2-wire) | Multidrop with up to 32 units | Requires correct termination and bias; verify the transmission-control settings on the unit |

[Inference: length limits depend on the specific port, cable, and baud rate. Consult the operation manual of the exact CPU or serial unit.]

#### Communication Parameters

| Parameter | Typical options |
| --- | --- |
| Baud rate | 1200, 2400, 4800, 9600, 19200, 38400, 57600, 115200 bit/s (unit dependent) |
| Data length | 7 or 8 bits |
| Stop bits | 1 or 2 |
| Parity | Even, odd, or none |
| Mode selection | Host Link (default on most Omron serial ports), NT Link, no-protocol, Peripheral Bus, or other modes depending on the unit |
| Unit number | 00 to 31 (decimal), set on the CPU or serial unit |

A common default is **7 data bits, 2 stop bits, even parity, 9600 bit/s** on many legacy CPUs, but settings differ among models, so the host and PLC must be configured identically. Mismatched parity or data length is the most frequent cause of "no response" faults.

On newer CPUs the settings are stored in the PLC Setup (data memory words DM6645 to DM6654 on the CQM1/C200H series, and the PLC Setup area in CS/CJ/CP series). Some CPUs apply the Host Link standard settings if a DIP switch or a pin is in a given position, regardless of the stored setup [Unverified: switch behavior varies by model].

### Frame Format (C-mode)

#### Command Frame



```
@  xx  HH  [text ...]  FCS  *  CR
```

| Field | Size | Description |
| --- | --- | --- |
| Start character | 1 byte | `@` (0x40) |
| Unit number | 2 ASCII characters | Decimal 00 to 31 of the target PLC |
| Header code | 2 ASCII characters | Two-letter command code, such as `RD` |
| Text | Variable | Command parameters (addresses, counts, data), all ASCII hexadecimal or BCD digits |
| FCS | 2 ASCII characters | Frame check sequence (hex of the XOR of all preceding bytes) |
| Terminator | 2 bytes | `*` (0x2A) followed by CR (0x0D) |

#### Response Frame



```
@  xx  HH  EE  [text ...]  FCS  *  CR
```

The response repeats the unit number and the header code, then adds a two-character **end code** (EE) that reports the result, followed by any returned data.

| End code | Meaning (C-mode, typical) |
| --- | --- |
| 00 | Normal completion |
| 01 | Not executable in RUN mode |
| 02 | Not executable in MONITOR mode |
| 04 | Address over (address range exceeded) |
| 0B | Not executable in PROGRAM mode |
| 13 | FCS error |
| 14 | Format error (frame format, parameter, or length error) |
| 15 | Entry number data error (data out of range) |
| 16 | Command not supported |
| 18 | Frame length error |
| 19 | Not executable (for example, due to an overflow, or the unit is in an error state) |
| 20 | Could not read |
| 21 | Not executable due to CPU unit error |
| 22 | Not executable due to memory protection |
| 23 | Not executable, write-protected |
| A3 | Aborted due to FCS error in transmit data |
| A4 | Aborted due to format error in transmit data |
| A5 | Aborted due to entry number data error in transmit data |
| A6 | Aborted due to frame length error in transmit data |

[Unverified: end code definitions and numbering differ slightly across CPU families. Verify against the command reference for the specific model.]

#### The FCS (Frame Check Sequence)

The FCS is the **exclusive-OR (XOR) of every character in the frame from the start character `@` up to the character before the FCS** itself, expressed as two ASCII hexadecimal digits.

$$FCS = b_1 \oplus b_2 \oplus \cdots \oplus b_n$$

where $b_1 = \text{0x40}$ (`@`) and $b_n$ is the last character of the text field. The terminator `*` and CR are not included.

**Example**

Calculating the FCS for the frame text `@00RD00000001` (a C-mode read of one word from DM area address 0000, shown in detail below). The characters and their ASCII codes are:

| Char | `@` | `0` | `0` | `R` | `D` | `0` | `0` | `0` | `0` | `0` | `0` | `0` | `1` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Hex | 40 | 30 | 30 | 52 | 44 | 30 | 30 | 30 | 30 | 30 | 30 | 30 | 31 |

Running XOR:

- 0x40 ⊕ 0x30 = 0x70
- 0x70 ⊕ 0x30 = 0x40
- 0x40 ⊕ 0x52 = 0x12
- 0x12 ⊕ 0x44 = 0x56
- 0x56 ⊕ 0x30 = 0x66
- 0x66 ⊕ 0x30 = 0x56
- 0x56 ⊕ 0x30 = 0x66
- 0x66 ⊕ 0x30 = 0x56
- 0x56 ⊕ 0x30 = 0x66
- 0x66 ⊕ 0x30 = 0x56
- 0x56 ⊕ 0x30 = 0x66
- 0x66 ⊕ 0x30 = 0x56
- 0x56 ⊕ 0x31 = 0x67

**Output**

FCS = `67`, so the full frame sent on the wire is `@00RD0000000167*` followed by CR (0x0D).

Because the XOR is computed over the ASCII characters (not the decoded numeric values), any one-character error changes the FCS. An even number of identical flipped bits in the same bit position across different characters can cancel out, so the XOR check does not detect all multi-bit errors.

### Frame Exchange Sequence

```mermaid
sequenceDiagram
    participant H as Host computer
    participant P as PLC (unit 00)
    H->>P: @00RD00000001 67 * CR
    Note over P: Verify unit number, FCS, and format
    P-->>H: @00RD00 1234 FCS * CR
    Note over H: Check end code 00 and decode data
```

Operational rules:

- The host sends **one command and waits for the response** before sending the next command to the same PLC. The PLC never transmits spontaneously.
- On a multidrop line, all PLCs receive every command, but only the PLC whose unit number matches responds.
- The host should apply a **response timeout** (typically from several hundred milliseconds to a few seconds, depending on baud rate, frame length, and CPU scan time) and retry a limited number of times.
- A PLC that detects a framing error, an FCS error, or a missing terminator may not respond at all, or may respond with an end code such as 13 or 14, depending on the model. Hosts should handle both outcomes.

### Segmented (Multi-Frame) Responses

A single Host Link frame is limited in length (commonly **131 characters** in total for a C-mode frame on many CPUs, and about 1,000+ characters on later FINS-mode implementations) [Unverified: limit depends on the model].

When a response is longer than one frame, the PLC sends the first frame ending with a **delimiter** (CR only, with no `*`) instead of the `*` and CR terminator. The host then sends a bare CR (a "continue" frame) to request the next segment. The last frame of the response ends with `*` and CR.

```mermaid
sequenceDiagram
    participant H as Host
    participant P as PLC
    H->>P: @00RD00000040 FCS * CR (read 64 words)
    P-->>H: First frame, data part 1, FCS, CR (delimiter only)
    H->>P: CR (request next frame)
    P-->>H: Second frame, data part 2, FCS, CR (delimiter only)
    H->>P: CR
    P-->>H: Final frame, remaining data, FCS, * CR
```

Each segment carries its own FCS. The host must reassemble the data in order and treat a missing or malformed segment as a failed transaction.

### C-mode Command Set

The following table lists commonly used C-mode commands. Availability depends on the CPU family.

| Header | Name | Description |
| --- | --- | --- |
| `RR` | Read CIO area | Reads words from the I/O relay (CIO) area |
| `RL` | Read LR area | Reads words from the link relay area (C-series) |
| `RH` | Read HR area | Reads words from the holding relay area |
| `RC` | Read timer/counter PV | Reads present values of timers and counters |
| `RG` | Read timer/counter status | Reads completion flags |
| `RD` | Read DM area | Reads words from data memory |
| `RJ` | Read AR area | Reads words from the auxiliary relay area |
| `RE` | Read EM area | Reads words from the extended memory bank |
| `WR` | Write CIO area | Writes words to the I/O relay area |
| `WL` | Write LR area | Writes words to the link relay area |
| `WH` | Write HR area | Writes words to the holding relay area |
| `WC` | Write timer/counter PV | Writes present values |
| `WD` | Write DM area | Writes words to data memory |
| `WJ` | Write AR area | Writes words to the auxiliary relay area |
| `WE` | Write EM area | Writes words to the extended memory bank |
| `R#` | Read set value 1 | Reads a timer/counter set value (SV) |
| `W#` | Write set value 1 | Writes a timer/counter set value |
| `MS` | Status read | Reads the operating mode, error flags, and message status |
| `SC` | Status write | Changes the operating mode (PROGRAM, MONITOR, RUN) |
| `MF` | Error read | Reads the FAL/FALS error information |
| `KS` | Forced set | Forces a bit ON |
| `KR` | Forced reset | Forces a bit OFF |
| `FK` | Multi-point forced set/reset | Forces several bits |
| `KC` | Cancel forced set/reset | Releases all forced bits |
| `MM` | PC model read | Reads the CPU model code |
| `TS` | Test | Returns the data sent (echo test) |
| `RP` | Program read | Reads program memory |
| `WP` | Program write | Writes program memory |
| `XZ` | Abort | Aborts the current command (no response; the PLC discards the pending data) |
| `**` | Initialize | Initializes the transmission control procedure, with no response |
| `IC` | Undefined command | The PLC returns this header to a command it cannot interpret |

[Unverified: the exact list differs by CPU series. For example, newer CS/CJ/CP PLCs support the memory-area commands with different area codes, and program memory commands (`RP`, `WP`) are limited on some models.]

#### Memory Area Read Examples

**Example**

Read 2 words starting at DM0100 from PLC unit 05. The `RD` command text carries a 4-digit starting word address and a 4-digit word count:



```
@05RD01000002  FCS  *  CR
```

The FCS is computed over `@05RD01000002`. The PLC replies with an end code and four ASCII hex digits per word:



```
@05RD00 0A1B FF03 FCS * CR
```

**Output**

The end code `00` indicates normal completion. The first word (DM0100) contains 0x0A1B (decimal 2587) and the second (DM0101) contains 0xFF03.

Data words are transmitted as four hexadecimal characters, **most significant digit first**. Timer and counter values and some other data may be transmitted as BCD, in which each digit is a decimal digit 0 to 9, so the receiver must decode each area according to the command definition.

**Example**

Write the value 0x1234 to DM0050 on unit 00 using `WD`:



```
@00WD0050 1234 FCS * CR
```

**Output**

The PLC replies with `@00WD00 FCS * CR`, where `00` is the end code. A write to a protected area (end code 22 or 23) or while the CPU is in a mode that disallows the write (end code 01, 02, or 0B) returns a non-zero end code instead.

#### Mode Control

The `SC` command sets the PLC operating mode, and `MS` reads status.

| Command text | Result |
| --- | --- |
| `@00SC00*` | Switch to PROGRAM mode |
| `@00SC02*` | Switch to MONITOR mode |
| `@00SC03*` | Switch to RUN mode |

[Inference: the mode codes shown follow the common C-mode pattern. Verify the codes and the effect of the CPU's mode switch in the operation manual.]

Changing the PLC mode remotely, with no authentication, is a significant security risk (see the Security section), and some CPUs reject mode changes when the front-panel keyswitch or a DIP switch is in a protected position.

### FINS-mode over Host Link

FINS commands give access to the full CS/CJ/CP command set, including all memory areas, clock access, file memory, and network routing. Over a serial link, a FINS message is wrapped in a Host Link frame with the header code **`FA`**.

#### Command Frame



```
@  UU  FA  [ICF RSV GCT DNA DA1 DA2 SNA SA1 SA2 SID]  [Command code]  [Parameters]  FCS  *  CR
   unit      FINS header (ASCII hex, 20 chars)           (4 chars)
```

| FINS header field | Size (ASCII chars) | Meaning |
| --- | --- | --- |
| ICF | 2 | Information control field (command/response flag, response required bit) |
| RSV | 2 | Reserved, 00 |
| GCT | 2 | Gateway count (number of bridges allowed), typically 02 |
| DNA | 2 | Destination network address (00 = local) |
| DA1 | 2 | Destination node address |
| DA2 | 2 | Destination unit address (00 = CPU) |
| SNA | 2 | Source network address |
| SA1 | 2 | Source node address |
| SA2 | 2 | Source unit address |
| SID | 2 | Service ID (matches responses to requests) |

The FINS command code (two bytes, for example `0101` for MEMORY AREA READ) and its parameters follow the header. The response begins with the same unit number and `FA`, followed by the FINS response header, the command code echo, a two-byte response code (MRES and SRES), and the data.

#### Common FINS Commands Used Through Host Link

| Command code | Name |
| --- | --- |
| 0101 | Memory area read |
| 0102 | Memory area write |
| 0103 | Memory area fill |
| 0104 | Multiple memory area read |
| 0105 | Memory area transfer |
| 0401 | Run |
| 0402 | Stop |
| 0501 | Controller data read |
| 0601 | Controller status read |
| 0701 | Clock read |
| 0702 | Clock write |
| 2101 | Error clear |
| 2102 | Error log read |

#### FINS Memory Area Codes (Word Access)

| Area | Code (hex) | Example |
| --- | --- | --- |
| CIO | B0 | CIO 0100 |
| Work area (WR) | B1 | W010 |
| Holding area (HR) | B2 | H010 |
| Auxiliary area (AR) | B3 | A100 |
| DM | 82 | D00100 |
| EM bank 0 | A0 | E0_00100 |
| Timer/counter PV | 89 | T0000 |

[Unverified: area codes shown are the common CS/CJ-series word-access codes. Confirm them in the FINS command reference for the target PLC.]

**Example**

Read 10 words from D00100 on a CJ-series CPU (host serial unit 00), with the PLC node address 1 on network 0:

Memory area read parameters: command `0101`, area `82`, beginning address `0064` (100 decimal), bit `00`, number of items `000A`.



```
@00FA 000000 0100 00 0000 00 0000 0101 82 0064 00 000A  FCS * CR
```

(Field separators are shown only for readability; no spaces are sent on the wire.)

**Output**

The response contains the FINS response header, command `0101`, response code `0000` for normal completion, and 10 words of data, each as four ASCII hex characters. A nonzero response code, such as `1101` (area classification missing) or `1103` (address out of range), identifies the fault.

### Multidrop Operation (RS-422A/485)

On a multidrop line, one host communicates with up to 32 PLCs.

```mermaid
flowchart LR
    H["Host computer"] --- B["RS-422A/485 trunk"]
    B --- P0["PLC unit 00"]
    B --- P1["PLC unit 01"]
    B --- P2["PLC unit 02"]
    B --- PN["PLC unit 31"]
    B --- T["Terminator at far end"]
```

Design rules:

- Assign a **unique unit number** to every PLC. Duplicate unit numbers cause multiple PLCs to answer simultaneously and corrupt the response.
- Use shielded twisted-pair cable, with terminators enabled only at the physical ends of the line.
- On 2-wire RS-485, the host must switch its driver on only while transmitting, and release the line quickly after the last character so that the PLC's response is not truncated. RS-232C to RS-485 converters with automatic direction control simplify this.
- Poll units **sequentially**, with a timeout and an error counter per unit, so that a failed unit does not block the whole polling cycle.
- Keep a **no-response station** on the polling list at a reduced rate, so that a recovered unit rejoins quickly.

#### Timing Estimate

For 10 bits per character (1 start, 7 data, 1 parity, 2 stop gives 11), the time to transmit an ASCII frame of $N$ characters is

$$T_{frame} = \frac{N \times n_{bits}}{\text{baud}}$$

For the 15-character read command in the earlier example at 9600 bit/s with 11 bits per character: $T = 15 \times 11 / 9600 \approx 17.2\ \text{ms}$. A response carrying 2 words (4 characters each) plus header, end code, FCS, and terminator is about 22 characters, which takes about $25.2\ \text{ms}$. With CPU turnaround (often one scan cycle, which can be 1 to 50 ms or more), a single transaction commonly takes 50 to 100 ms. [Inference: actual turnaround depends on the CPU's cycle time and its peripheral-servicing time setting.]

Because every data word needs four ASCII characters, the effective payload efficiency is low. A 64-word read at 9600 bit/s needs more than 256 characters of data plus overhead, so tens of words per transaction at a low baud rate can take a few hundred milliseconds.

### Host-Side Implementation Reference

```python
import serial  # pyserial

def fcs(text: str) -> str:
    """XOR of all characters, returned as two uppercase hex digits."""
    x = 0
    for ch in text:
        x ^= ord(ch)
    return f"{x:02X}"

def build(unit: int, header: str, body: str = "") -> bytes:
    payload = f"@{unit:02d}{header}{body}"
    return (payload + fcs(payload) + "*\r").encode("ascii")

def read_dm(port: serial.Serial, unit: int, addr: int, count: int):
    port.reset_input_buffer()
    port.write(build(unit, "RD", f"{addr:04d}{count:04d}"))
    raw = port.read_until(b"\r").decode("ascii")
    # Expected: @UURDEE<data>FCS*\r
    body, rcv_fcs = raw[:-3], raw[-3:-1]
    if not raw.endswith("*\r") or fcs(body) != rcv_fcs:
        raise IOError("Bad frame or FCS")
    end_code = body[5:7]
    if end_code != "00":
        raise IOError(f"PLC end code {end_code}")
    data = body[7:]
    return [int(data[i:i+4], 16) for i in range(0, len(data), 4)]

ser = serial.Serial("COM3", 9600, bytesize=7, parity="E", stopbits=2, timeout=1.0)
print(read_dm(ser, unit=0, addr=100, count=2))
```

[Inference: the example is a minimal illustration. It ignores multi-frame (delimiter) responses, retries, and PLC models whose DM read uses a different address or count format. Check the command reference for the target CPU.]

Implementation guidance:

- Always **flush the receive buffer** before each command.
- Validate the **unit number, header code, end code, and FCS** in every response.
- Handle **delimiter-terminated segments** by sending a bare CR and concatenating the results.
- Implement a **retry policy** (for example, up to 3 attempts), and distinguish communication faults from PLC end codes.
- Do not write to areas that the PLC program owns without a coordination convention, because the PLC program can overwrite them on the next scan.

### Typical System Architectures

```mermaid
flowchart TD
    SC["SCADA / HMI (Host Link master)"] -->|"RS-232C"| P1["CP1 / CQM1H PLC (unit 00)"]
    SC2["PC data logger"] -->|"RS-485 multidrop"| MD["RS-485 bus"]
    MD --> P2["CJ1M with serial unit (unit 01)"]
    MD --> P3["CPM2A (unit 02)"]
    MD --> P4["C200HX (unit 03)"]
    GW["Serial-to-Ethernet gateway"] -->|"Host Link over TCP tunnel"| MD
```

Common deployment roles:

- **PC/SCADA drivers:** vendor and third-party drivers (including Omron CX-Server and many HMI protocol libraries) poll PLC memory using Host Link.
- **HMI panels:** Omron NT-series terminals in **NT Link** mode use a different high-speed protocol, while other HMIs commonly use Host Link.
- **Gateways:** serial device servers tunnel Host Link ASCII frames over TCP or UDP, which lets a modern network reach legacy serial ports.

### Comparison with Related Protocols

| Attribute | Omron Host Link (C-mode) | Omron Host Link with FINS | Modbus RTU | Mitsubishi MC Protocol (1C/3C frame) |
| --- | --- | --- | --- | --- |
| Encoding | ASCII | ASCII | Binary | ASCII or binary |
| Framing | `@` start, `*` CR end | `@` start, `*` CR end | Silent-interval delimited | ENQ/STX-style framing |
| Error check | XOR FCS (2 hex chars) | XOR FCS (2 hex chars) | CRC-16 | Sum check |
| Addressing | Unit number 00 to 31 | Unit number plus FINS network, node, unit | Slave address 1 to 247 | Station number |
| Data model | PLC memory areas (CIO, DM, HR, AR, EM) | Memory area codes via FINS | Coils and registers | Device codes (D, M, X, Y) |
| Routing | No | Yes (FINS network routing) | No | Limited |
| Payload efficiency | Low (4 ASCII chars per word) | Low | High | Moderate |
| Programming access | Yes (limited program read/write) | Yes (through FINS) | No | Yes |

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No response at all | Wrong baud rate, parity, data length, or stop bits; wrong cable (straight vs. null-modem); port not in Host Link mode; unit number mismatch | Check the PLC Setup and the host serial settings; use a terminal emulator to send `@00TS...` and watch for an echo; verify wiring and signal ground |
| End code 13 (FCS error) | Frame corrupted by noise, or the host calculated the FCS incorrectly | Verify the FCS range (from `@` through the last text character, without `*` and CR); check shielding and grounding |
| End code 14 or 18 | Format or frame length error | Check field lengths (4-digit addresses and counts), and keep the frame within the maximum length |
| End code 04 | Address or count exceeds the memory area | Compare the request with the area size of the CPU |
| End code 01, 02, 0B | Command not allowed in the current CPU mode | Check the CPU mode; write commands may require MONITOR or PROGRAM mode |
| End code 22 or 23 | Memory or program protected | Check the write-protect switch or setting |
| Garbled response | Data-length or parity mismatch; two units with the same unit number | Check settings; scan unit numbers one at a time |
| Intermittent timeouts on a multidrop bus | Missing or duplicate termination, long cable, direction-control timing, noise | Verify terminators at both ends; slow the baud rate; add a turnaround delay |
| Response truncated at the first segment | Host did not send the continuation CR for a delimiter-terminated frame | Implement the multi-frame handshake |
| FINS-mode response code nonzero | Wrong node address, area code, or unsupported command | Read the response code and consult the FINS reference |

Useful tools:

- **Serial terminal software** with a hexadecimal view and a configurable terminator, to send ASCII frames manually and observe the response.
- **Protocol analyzers or serial line monitors**, which show timing between the command and the response.
- **CX-Programmer or Sysmac Studio** online diagnostics to confirm the serial settings and the unit number stored in the PLC.
- **Loopback and test command (`TS`)**, which verifies the physical link and the framing with no dependency on PLC data addresses.

### Security Considerations

- Host Link has **no authentication, authorization, or encryption**. Anyone who can send frames to the serial port, or to a serial-to-Ethernet gateway tunneling it, can read and write memory, change the CPU mode, force bits, and, on models that support it, read and write the program.
- The **XOR FCS** is an error-detection code only. It offers no protection against deliberate tampering, because an attacker can compute a valid FCS for any modified frame.
- Physical access to the serial port is equivalent to full control of the controller unless a hardware protection (write-protect switch, keyswitch, or password) is active.
- **Mitigations:**
  - Place serial-to-Ethernet gateways behind firewalls and restrict which hosts can reach them.
  - Enable memory and program protection (including password protection of the program on CS/CJ/CP and later CPUs) where available.
  - Disable unused serial ports, or set the unused port mode to "no protocol" or an inert setting.
  - Restrict the mode-change and forced-set commands by using the front-panel protection feature of the CPU, where supported.
  - Monitor for unexpected `SC` (mode change), `KS`/`KR` (force), and `WP` (program write) commands.
  - Migrate supervisory links to secured Ethernet-based interfaces such as OPC UA when the controller supports them.

### Migration and Interoperability

- **Host Link to FINS/UDP or FINS/TCP:** Omron CPUs with Ethernet ports or Ethernet units use the same FINS command set encapsulated in UDP (port 9600 typical) or TCP, so applications that already speak FINS-mode can move to Ethernet with a change in the transport layer only.
- **Host Link to EtherNet/IP:** NJ/NX-series controllers expose tags through EtherNet/IP and OPC UA, and the legacy memory-area addressing is replaced by symbolic variables.
- **Serial gateways:** device servers can preserve the serial interface for older SCADA software while moving the trunk to Ethernet. This keeps the Host Link ASCII frames intact, so the security concerns above remain.
- **Address mapping:** when replacing a CPM, CQM1, or C200H CPU with a CP1 or CJ series CPU, check the changes in the memory map (for example, the layout of AR, HR, and the status words), because absolute addresses in the host application may need updates.
- **Lifecycle:** many C-series CPUs and Host Link-only units are discontinued or in a limited lifecycle phase. Archive PLC Setup parameters, the unit-number assignment table, and the host application's polling list [Unverified: status varies by product].

### Common Pitfalls

- Mismatched serial parameters between the host and the PLC, particularly 7-bit/even-parity versus 8-bit/no-parity settings.
- Calculating the FCS over the wrong range, for example including `*` or CR, or excluding the `@`.
- Forgetting the `*` and CR terminator, or sending a bare CR when a full terminator is needed (or the reverse).
- Using a decimal count where a hexadecimal value is required, or using binary data where the protocol requires ASCII hex digits.
- Duplicating unit numbers on a multidrop network.
- Not handling multi-frame (delimiter) responses, and thus losing the tail of a long read.
- Sending the next command before the response is complete, or before the PLC's response timeout has expired.
- Writing to memory words that the PLC program also writes, which gives inconsistent values.
- Leaving 2-wire RS-485 direction control too slow, so the first characters of the response are lost.
- Assuming that the end code `00` means the PLC has acted on the data in the same scan. It means the command was accepted, and the PLC program may use the data on a later cycle.

### Review Questions

1. Explain the structure of a Host Link command frame and how the FCS is computed. Compute the FCS for the text `@00MS`.
2. A host sends `@03RD01000004*` to a multidrop network, but two PLCs reply. What is the most probable cause, and how would you find the offending unit?
3. Describe how a PLC returns a long read in multiple frames and what the host must send to retrieve each segment.
4. Estimate the transaction time for a 10-word DM read at 19200 bit/s with 11 bits per character, assuming a 20 ms CPU turnaround.
5. Compare C-mode Host Link with FINS-mode Host Link. When does FINS-mode become necessary?
6. List three security risks of exposing a Host Link serial gateway to a plant network, and three countermeasures.

**Conclusion**

Omron Host Link is a simple, ASCII-based master/slave serial protocol that gives a host direct read/write access to PLC memory, operating mode, and status, using unit-number addressing, an XOR frame check sequence, and an optional FINS wrapper for the full modern command set. Its readability and ease of implementation explain its long life in installed systems, while its low payload efficiency, serial speed limits, and complete lack of security explain why it is gradually replaced by FINS over Ethernet, EtherNet/IP, and OPC UA. Engineers supporting installed systems must master the frame format, serial settings, end-code handling, and multi-frame behavior, and must treat the protocol as an unauthenticated control interface. Specific limits, command availability, and defaults vary by CPU family and firmware, so verify them against the vendor documentation before modifying a live system.

**Related Topics**

- FINS protocol (FINS/UDP, FINS/TCP) and FINS network routing
- Omron NT Link and Peripheral Bus protocols
- Omron Controller Link and CompoNet networks
- CX-Programmer and CX-Server serial configuration
- Omron CS/CJ/CP serial communications units and PLC Setup
- RS-232C, RS-422A, and RS-485 wiring and termination practices
- Mitsubishi MC Protocol and other ASCII-based PLC protocols
- Serial-to-Ethernet gateways and protocol tunneling
- Legacy protocol security hardening and segmentation
- Migration planning from C-series PLCs to NJ/NX and Sysmac platforms