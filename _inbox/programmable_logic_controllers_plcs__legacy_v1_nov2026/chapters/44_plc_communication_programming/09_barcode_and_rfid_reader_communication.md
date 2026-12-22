## Barcode and RFID Reader Communication


### Introduction and Scope

Barcode scanners and Radio Frequency Identification (RFID) readers give a Programmable Logic Controller (PLC) a way to identify products, pallets, tools, containers, and carriers as they move through a machine or line. The reader converts a physical code or tag into data. The PLC receives that data, validates it, and uses it to select a recipe, route a product, record traceability information, or reject a mismatch.

This reference covers:

- Identification technologies and where each fits.
- Communication interfaces between readers and PLCs (serial, Ethernet socket, industrial fieldbus, IO-Link, discrete I/O).
- Data formats, framing, delimiters, and parsing.
- PLC programming patterns: receive buffers, trigger handshakes, state machines, validation, and error handling.
- RFID-specific topics: tag memory, read/write operations, antenna control, and anti-collision.
- Reliability, throughput, diagnostics, and security.

Product behavior, command sets, and parameter names differ between manufacturers. The examples use generic or illustrative commands, so always confirm exact syntax in the reader's documentation and the PLC vendor's instruction reference.

**Key Points**

- The reader decodes and the PLC decides. Keep decoding inside the reader and keep business logic inside the PLC.
- The interface choice (serial, TCP/IP socket, fieldbus, IO-Link) determines how data arrives and how much parsing work the PLC must do.
- Serial and socket interfaces deliver an unstructured byte stream, so the PLC program must handle framing, partial messages, and multiple messages per scan.
- Fieldbus-integrated readers (PROFINET, EtherNet/IP, EtherCAT) deliver data in cyclic process-image buffers with handshake bits, which is more robust than free-form text.
- A read is only useful if it is validated, timestamped, and tied to the correct product at the correct moment (tracking).
- RFID adds writable memory, multi-tag reads, and RF-environment effects that barcode scanning does not have.

---

### Identification Technologies

#### Barcode Symbologies

| Category | Examples | Typical Use | Notes |
| --- | --- | --- | --- |
| 1D (linear) | Code 128, Code 39, EAN-13/UPC-A, Interleaved 2 of 5, GS1-128 | Labels, packaging, logistics | Simple, fast, requires line-of-sight scan along the bar direction |
| 2D matrix | Data Matrix (ECC 200), QR Code, Aztec | Direct part marking, small parts, electronics | Higher density, built-in error correction, omnidirectional reading |
| Stacked 2D | PDF417, GS1 DataBar variants | Documents, IDs, coupons | Less common on production lines |

Data Matrix is common on factory floors because it holds a lot of data in a small area and tolerates damage through Reed-Solomon error correction. GS1 formats use Application Identifiers (AIs), such as (01) for Global Trade Item Number (GTIN) and (10) for batch or lot, which the PLC may need to split.

#### Reader Types

| Reader Type | Description | Typical Role |
| --- | --- | --- |
| Laser scanner | Sweeps a laser line across 1D codes | Conveyor scanning of 1D labels |
| Camera-based (image) reader | Captures an image and decodes 1D/2D codes | 2D and direct part marking, damaged codes |
| Fixed-mount reader | Mounted over a conveyor or station | Inline tracking, automatic trigger |
| Handheld reader | Operator-triggered | Manual workstations, receiving |
| Vision system with decode tools | Smart camera that also inspects | Combined identification and quality check |

#### RFID Frequency Bands

| Band | Frequency | Typical Read Range | Standards (examples) | Typical Industrial Use |
| --- | --- | --- | --- | --- |
| LF | 125 to 134.2 kHz | Up to about 10 cm | ISO 11784/11785 | Animal ID, harsh environments near metal |
| HF | 13.56 MHz | Up to about 10 to 100 cm | ISO 15693, ISO 14443, ISO 18000-3 | Tool tracking, workpiece carriers, assembly lines |
| UHF | About 860 to 960 MHz (region dependent) | Up to several meters | EPC Gen2 / ISO 18000-63 | Pallets, logistics, long-range multi-tag reads |

Exact frequency allocations and power limits depend on the region and local regulation. Typical ranges are orders of magnitude only, because tag size, antenna, orientation, and surroundings change them considerably [Inference].

#### Choosing Between Barcode and RFID

| Criterion | Barcode / 2D Code | RFID |
| --- | --- | --- |
| Tag cost | Very low (printed) | Higher (chip plus antenna) |
| Line of sight | Required | Not required |
| Multiple items at once | Limited | Supported (anti-collision, especially UHF) |
| Writable data | No (printed) | Yes (read/write tags) |
| Harsh conditions | Labels can wear or be obscured | Tags can be sealed and survive dirt, oil, and washdown |
| Metal and liquids | No effect | Can detune or block RF, needs metal-mount tags |
| Typical PLC integration | Text string or code data | Tag ID plus memory blocks and status bits |

---

### Communication Architecture

```mermaid
flowchart LR
    A["Product with barcode or RFID tag"] --> B["Reader and antenna or optics"]
    T["Trigger: photoeye, PLC bit, or free-run"] --> B
    B --> C["Reader decode and filter"]
    C --> D["Interface: RS-232/422/485, TCP socket, fieldbus, IO-Link, discrete I/O"]
    D --> E["PLC communication handler"]
    E --> F["Frame extraction and parsing"]
    F --> G["Validation and tracking"]
    G --> H["Control logic: route, recipe, reject, log"]
    G --> I["MES, database, or HMI"]
```

#### Interface Options

| Interface | Data Style | Typical Use | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| RS-232 / RS-422 / RS-485 serial | Byte stream, ASCII or binary | Legacy and simple scanners | Universal, simple, cheap | Needs framing logic, limited speed and distance, easy to lose data without handshaking |
| TCP/IP socket (Ethernet) | Byte stream over TCP, or datagrams over UDP | Networked scanners and readers | Long distance, many readers, remote configuration | Needs socket management, reconnect logic, and parsing |
| PROFINET / EtherNet/IP / EtherCAT | Cyclic process data with handshake bits | Industrial RFID and smart readers | Robust, deterministic, tight PLC integration, device parameterization from engineering tool | Needs device description file and vendor function blocks |
| IO-Link | Process data over point-to-point link through a master | Compact RFID heads and code readers | Simple wiring, parameter storage, device replacement support | Limited payload and cycle time |
| Discrete (digital) I/O | Trigger, good/no-read, or limited coded outputs | Presence and pass/fail only | Very simple | No data content |
| USB keyboard wedge | Simulated keystrokes | Handheld scanners at an HMI or PC | Easy at a PC | Not suited to PLC direct use |
| OPC UA / MQTT / REST on the reader | Structured data | Newer readers and edge devices | Self-describing, secure options | Support varies by reader and PLC |

Choose a fieldbus-integrated interface when the PLC platform supports it. Use serial or socket interfaces when the reader is simple or the reader brand has no integration for the PLC.

---

### Serial Communication (RS-232, RS-422, RS-485)

#### Typical Parameters

| Parameter | Common Values |
| --- | --- |
| Baud rate | 9600, 19200, 38400, 57600, 115200 |
| Data bits | 8 (sometimes 7) |
| Parity | None, even, odd |
| Stop bits | 1 (sometimes 2) |
| Flow control | None, RTS/CTS, or XON/XOFF |
| Electrical standard | RS-232 (point-to-point, up to about 15 m), RS-422 or RS-485 (longer, differential) |

Both ends must match exactly. A mismatch in any one parameter normally produces garbage characters or no data.

#### Message Framing

Serial text output usually has this form:



```
[Prefix] Data [Suffix]
```

Examples of delimiters:

| Style | Example (ASCII) | Notes |
| --- | --- | --- |
| CR terminated | `ABC12345<CR>` | Common default |
| CR LF terminated | `ABC12345<CR><LF>` | Common default on many scanners |
| STX ... ETX | `<STX>ABC12345<ETX>` | Explicit start and end markers |
| Fixed length | `ABC12345` (8 chars) | Requires every code to have the same length |
| Length-prefixed | `0008ABC12345` | Less common on scanners |
| Checksum appended | `ABC12345*5A` | Used where error detection is needed |

For "no read" results, many readers send a configurable string, for example `NOREAD` or a specific character. Always configure the reader to send an explicit no-read message so the PLC can distinguish "nothing found" from "communication lost".

#### PLC Serial Handling

PLC platforms differ in how they expose serial communication, but the pattern is similar:

- A serial module or port is configured with the matching parameters.
- The PLC receives bytes into a buffer, with a terminator-based or length-based read instruction, or through a function block that returns data when a complete message arrives.
- The program must handle messages that arrive split across scans or concatenated.

**Example: Frame extraction from a serial receive buffer (IEC 61131-3 Structured Text, vendor-neutral pattern)**

The program below shows the logic only. It assumes a communication function block fills `rxBuf` with new bytes and updates `rxLen` each scan. Names such as `RX_BUF_SIZE` are illustrative.



```
FUNCTION_BLOCK FB_FrameExtractor
VAR_INPUT
    NewBytes    : ARRAY[0..255] OF BYTE;   // bytes received this scan
    NewCount    : INT;                      // number of valid bytes in NewBytes
    ClearErrors : BOOL;
END_VAR
VAR_OUTPUT
    FrameReady  : BOOL;                     // true for one scan when a frame is complete
    Frame       : STRING[80];               // extracted message without terminator
    Overflow    : BOOL;                     // buffer overflow latched
END_VAR
VAR
    acc         : ARRAY[0..199] OF BYTE;    // accumulation buffer
    accLen      : INT := 0;
    i           : INT;
    b           : BYTE;
    j           : INT;
END_VAR

FrameReady := FALSE;
IF ClearErrors THEN
    Overflow := FALSE;
    accLen   := 0;
END_IF;

FOR i := 0 TO NewCount - 1 DO
    b := NewBytes[i];
    IF b = 16#0D THEN                       // CR terminates the frame
        IF accLen > 0 AND accLen <= 80 THEN
            Frame := '';
            FOR j := 0 TO accLen - 1 DO
                // Append printable ASCII only (vendor-specific character helpers may exist)
                Frame := CONCAT(Frame, CHR(acc[j]));
            END_FOR;
            FrameReady := TRUE;
        END_IF;
        accLen := 0;
    ELSIF b = 16#0A THEN                    // ignore LF
        ;
    ELSE
        IF accLen < 200 THEN
            acc[accLen] := b;
            accLen := accLen + 1;
        ELSE
            Overflow := TRUE;               // too long, discard
            accLen   := 0;
        END_IF;
    END_IF;
END_FOR;
END_FUNCTION_BLOCK
```

Notes:

- If two frames arrive in the same scan, this block as written outputs only the last complete frame for that scan. For readers that can burst several codes quickly, either call the block with one frame's worth of bytes at a time, use a FIFO of frames, or use a faster communication task.
- Use a maximum-length check so noise cannot grow the buffer without bound.

---

### Ethernet (TCP/IP and UDP) Communication

#### Socket Roles

| Role | Description | Typical Use |
| --- | --- | --- |
| Reader as TCP server | Reader listens on a port, PLC connects as client | Reader with fixed IP, PLC initiates and controls the connection |
| Reader as TCP client | Reader connects to the PLC (which listens) | Many readers connect to one PLC, or PLC is the "server" |
| UDP datagram | Fire-and-forget messages, no connection | Simple broadcast of results, tolerates loss |

TCP is a byte stream, so one message may arrive in several pieces and several messages may arrive together. Treat TCP like a serial line when parsing.

#### Connection Management

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Connecting: Enable and retry timer elapsed
    Connecting --> Connected: Connection established
    Connecting --> Disconnected: Failed, wait before retry
    Connected --> Receiving: Data available
    Receiving --> Connected: Frame processed
    Connected --> Disconnected: Remote closed or error
    Connected --> Disconnected: Watchdog timeout
```

Design points:

- Retry connection attempts with a back-off timer, so the PLC does not flood the network.
- Use a watchdog or keep-alive. If no data or heartbeat arrives for a configured time, close and reopen the socket.
- Raise a clear diagnostic when the connection is down. Do not let the program treat a stale last value as a new read.
- Reserve the reader's IP address (static address or DHCP reservation) so the PLC can always find it.

#### Python Example: Reading a TCP Barcode Reader (Test Tool)

The following script mimics what a PLC does, and is useful for commissioning, since it shows the raw bytes a reader sends. The IP address and port are placeholders.

```python
import socket

READER_IP = "192.168.1.50"
READER_PORT = 2001
TERMINATOR = b"\r"

def frames(sock):
    """Yield complete frames from a TCP stream, handling split and merged messages."""
    buf = b""
    while True:
        chunk = sock.recv(1024)
        if not chunk:
            raise ConnectionError("Reader closed the connection")
        buf += chunk
        while TERMINATOR in buf:
            frame, buf = buf.split(TERMINATOR, 1)
            frame = frame.strip(b"\n")
            if frame:
                yield frame.decode("ascii", errors="replace")

with socket.create_connection((READER_IP, READER_PORT), timeout=5) as s:
    s.settimeout(30)
    for code in frames(s):
        if code == "NOREAD":
            print("No read")
        else:
            print(f"Code: {code}")
```

**Output** (illustrative)



```
Code: ABC12345
Code: ABC12346
No read
Code: ABC12347
```

#### Pattern: Command and Response over a Socket

Some readers accept commands such as "trigger on", "trigger off", and "set parameter". A generic exchange looks like:

| Step | PLC Sends | Reader Replies |
| --- | --- | --- |
| 1 | Trigger-on command | Optional acknowledgement |
| 2 | (waits) | Decoded data or no-read string |
| 3 | Trigger-off command (if latching trigger) | Optional acknowledgement |

Command text, end characters, and acknowledgement formats are reader-specific, so use the reader's interface manual. Use a response timeout and treat a timeout as an error state, not as a no-read.

---

### Fieldbus-Integrated Readers

Industrial RFID readers and many code readers appear to the PLC as a device with cyclic process data. The PLC engineering tool imports a device description file (for example GSDML for PROFINET, EDS for EtherNet/IP, ESI for EtherCAT), and the vendor supplies a function block or add-on instruction that wraps the handshake.

#### Typical Process Image Structure (Illustrative)

The layout below is an example pattern only. Real layouts are defined by the reader vendor.

| Direction | Field | Purpose |
| --- | --- | --- |
| PLC to reader | Command code | Read, write, stop, configure, and so on |
| PLC to reader | Command toggle or request bit | Edge or toggle that starts the command |
| PLC to reader | Start address and length | Tag memory region (RFID) |
| PLC to reader | Write data buffer | Data to write to the tag |
| Reader to PLC | Status or handshake bits | Ready, busy, done, error |
| Reader to PLC | Error code | Result code |
| Reader to PLC | Data length | Bytes valid in the read buffer |
| Reader to PLC | Read data buffer | Tag ID, tag memory, or code content |

#### Handshake Patterns

Two common patterns are used. Check which one the reader uses.

| Pattern | How It Works | Risk |
| --- | --- | --- |
| Toggle handshake | PLC changes a toggle bit to start a command, and the reader mirrors the toggle in its status when done | Missed toggle changes cause stuck commands |
| Request / acknowledge (edge based) | PLC sets a request bit, reader sets "done" or "busy", PLC clears the request | Must clear the request before the next command |

**Example: Request / acknowledge handshake (Structured Text, generic pattern)**



```
FUNCTION_BLOCK FB_ReaderCommand
VAR_INPUT
    Execute     : BOOL;          // rising edge starts a command
    CmdCode     : INT;           // command code for the reader
END_VAR
VAR_OUTPUT
    Busy        : BOOL;
    Done        : BOOL;
    Error       : BOOL;
    ErrorCode   : INT;
END_VAR
VAR_IN_OUT
    // Process image mapped to the reader's I/O addresses
    Req         : BOOL;          // PLC to reader: request bit
    Cmd         : INT;           // PLC to reader: command
    RdDone      : BOOL;          // reader to PLC: command done
    RdBusy      : BOOL;          // reader to PLC: command in progress
    RdErr       : BOOL;          // reader to PLC: error flag
    RdErrCode   : INT;           // reader to PLC: error code
END_VAR
VAR
    rtrig       : R_TRIG;
    state       : INT := 0;
    tmo         : TON;
END_VAR

rtrig(CLK := Execute);
tmo(IN := (state = 1 OR state = 2), PT := T#3s);

CASE state OF
    0: // Idle
        Busy := FALSE; Done := FALSE; Error := FALSE;
        IF rtrig.Q THEN
            Cmd := CmdCode;
            Req := TRUE;
            state := 1;
        END_IF;

    1: // Wait for reader to accept
        Busy := TRUE;
        IF RdBusy OR RdDone THEN
            state := 2;
        ELSIF tmo.Q THEN
            Error := TRUE; ErrorCode := 16#8001;   // application-defined: no response
            Req := FALSE; state := 3;
        END_IF;

    2: // Wait for completion
        IF RdErr THEN
            Error := TRUE; ErrorCode := RdErrCode;
            Req := FALSE; state := 3;
        ELSIF RdDone THEN
            Done := TRUE;
            Req := FALSE; state := 3;
        ELSIF tmo.Q THEN
            Error := TRUE; ErrorCode := 16#8002;   // application-defined: timeout
            Req := FALSE; state := 3;
        END_IF;

    3: // Wait for reader to release, and for Execute to drop
        Busy := FALSE;
        IF NOT RdDone AND NOT RdBusy AND NOT Execute THEN
            state := 0;
        END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

The error codes `16#8001` and `16#8002` are application-defined placeholders, so keep them separate from the reader's own error codes.

#### Cycle Time and Throughput

Fieldbus update time sets how fast a command and response can complete. A rough estimate of the best-case time for one command/response cycle is:

$$T_{cmd} \approx 2 \times T_{bus} + T_{reader}$$

where $T_{bus}$ is the effective bus update time (the PLC-to-device time) and $T_{reader}$ is the reader's internal processing time (decode or tag access). The factor of two reflects one transfer to start the command and one to return the result. In practice, scan time and reader-side handshaking can add more [Inference].

---

### IO-Link Readers

IO-Link readers use a master module with a point-to-point 3-wire connection. Process data (cyclic) carries the identification result and status, and service data (acyclic) carries parameters.

Typical features:

- Compact RFID read/write heads and small code readers.
- Parameter server in the master: when a device is replaced, the master can restore the stored parameters automatically.
- Limited process data size, so large tag memory transfers may need several cycles or acyclic access.
- The PLC accesses data from the master's process image or through an IO-Link function block that reads or writes parameters.

Because the process data is small and the cycle time is longer than a fast fieldbus, check that the cycle time fits the product speed [Inference: depends on the master and device].

---

### Data Formats and Parsing

#### Common Message Content

| Content | Example | Notes |
| --- | --- | --- |
| Raw code string | `ABC12345` | Direct ASCII read |
| Code with symbology identifier | `]d2` + data (Data Matrix) | AIM symbology identifier prefix is an option on many readers |
| GS1 data with AIs | `(01)09506000134352(10)LOT123` | Fixed and variable length fields with delimiters |
| Multiple fields in one string | `PART=1234;LOT=A7;SN=0089` | Custom format from a label printer |
| RFID tag ID | `E2801160600002054C3A0B2A` | 96-bit EPC shown as 24 hex digits |
| RFID memory block | Hex bytes | Needs a defined memory map |

Character encoding is usually ASCII. Some readers send binary or UTF-8 for special characters. Group Separator (GS, ASCII 29, `16#1D`) often delimits variable-length GS1 fields. Handle non-printable characters with care, since text functions in some PLC platforms handle them differently.

#### Parsing Delimited Strings

A defensive parser should:

1. Check length limits before extracting.
2. Search for delimiters, and handle missing fields.
3. Convert numeric fields only after validating that they contain digits.
4. Reject frames that fail a checksum or format rule.

**Example: Split `PART=1234;LOT=A7;SN=0089` (Python reference model)**

```python
def parse_record(s: str) -> dict:
    result = {}
    for item in s.split(";"):
        if "=" not in item:
            raise ValueError(f"Malformed field: {item!r}")
        key, value = item.split("=", 1)
        result[key.strip().upper()] = value.strip()
    required = {"PART", "LOT", "SN"}
    missing = required - result.keys()
    if missing:
        raise ValueError(f"Missing fields: {sorted(missing)}")
    if not result["SN"].isdigit():
        raise ValueError("Serial number must be numeric")
    return result

print(parse_record("PART=1234;LOT=A7;SN=0089"))
```

**Output**



```
{'PART': '1234', 'LOT': 'A7', 'SN': '0089'}
```

The same logic in Structured Text uses `FIND`, `MID`, `LEFT`, and `STRING_TO_INT` (or equivalent vendor functions) and should include the same checks.

#### Check Digits

Some codes include a check digit. For EAN-13 and UPC-A, the check digit is computed as follows: sum the digits in odd positions (1st, 3rd, ...) weighted by 1 and even positions weighted by 3 (counting from the left, over the first 12 digits for EAN-13), and the check digit makes the total a multiple of 10:

$$C = \left(10 - \left(\sum_{i=1}^{12} w_i d_i \bmod 10\right)\right) \bmod 10, \quad w_i = \begin{cases} 1 & i \text{ odd} \\ 3 & i \text{ even} \end{cases}$$

**Example**

For `400638133393` (the first 12 digits of an EAN-13 code): weighted sum $= 4 + 3\cdot0 + 0 + 3\cdot6 + 3 + 3\cdot8 + 1 + 3\cdot3 + 3 + 3\cdot3 + 9 + 3\cdot3 = 4 + 0 + 0 + 18 + 3 + 24 + 1 + 9 + 3 + 9 + 9 + 9 = 89$. Then $89 \bmod 10 = 9$ and $C = (10 - 9) \bmod 10 = 1$, so the full code is `4006381333931`.

```python
def ean13_check_digit(first12: str) -> int:
    total = sum(int(d) * (3 if i % 2 else 1) for i, d in enumerate(first12))
    return (10 - total % 10) % 10

print(ean13_check_digit("400638133393"))
```

**Output**



```
1
```

Most readers verify check digits internally. Do it in the PLC only when the application needs an independent check.

#### Code Quality Grading

Some camera readers report a print quality grade (for example ISO/IEC 15415 or ISO/IEC 15416 grades A to F, or AIM DPM grading for direct part marks). Trend the grade. A falling grade signals worsening print or marking quality before reads start to fail.

---

### PLC Programming Patterns for Identification

#### Trigger Strategies

| Strategy | How It Works | Best For |
| --- | --- | --- |
| Hardware trigger (photoeye to reader) | Sensor wired to the reader's trigger input | Fast, low-latency reads on conveyors |
| PLC-controlled trigger | PLC sends a trigger command or bit when the product is in position | Position-dependent reads, stop-and-read stations |
| Free-run / continuous | Reader scans constantly | Handheld, or tracking where codes appear unpredictably |
| Encoder-based trigger | Reader triggers by distance | Tracking and multi-code layouts on moving conveyors |

For moving products, a hardware trigger gives the lowest and most repeatable latency. If the PLC triggers the read, scan time and network delay add jitter.

#### Station State Machine

A robust identification station typically follows this sequence:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> WaitProduct: Station enabled
    WaitProduct --> Triggering: Product present
    Triggering --> WaitResult: Trigger sent
    WaitResult --> Validate: Data received
    WaitResult --> Retry: No read or timeout
    Retry --> Triggering: Retries remaining
    Retry --> Fault: Retries exhausted
    Validate --> Accept: Data valid and expected
    Validate --> Reject: Data invalid or mismatch
    Accept --> Release: Store result and release product
    Reject --> Divert: Route to reject or operator
    Release --> Idle: Product left station
    Divert --> Idle: Product cleared
    Fault --> Idle: Operator reset
```

Implementation guidance:

- Clear old data when a new product arrives, so a stale code is never used for the next product.
- Use a retry counter with a limit, and a timeout for every wait state.
- Distinguish: no read (reader answered "nothing"), timeout (reader did not answer), communication fault (link down), and validation fail (data present but wrong).
- Store the code with a timestamp and product tracking ID.

#### Tracking Data to the Correct Product

On a moving line the read result must be tied to the correct physical item. Common approaches:

- **Shift register / FIFO tracking:** each product position has a data slot, and slots advance when the conveyor moves or as sensors detect products.
- **Encoder-based tracking:** record the encoder count at the read, then compute when the product reaches downstream stations.
- **Tracking ID:** the PLC assigns a sequence number at entry, and every record references it.

Gaps, double products, and missing products must be detectable, for example by comparing product counts between sensors.

#### Validation Rules

| Check | Purpose | Action on Failure |
| --- | --- | --- |
| Length check | Reject truncated or merged strings | Reject, retry |
| Character set check | Reject unexpected characters | Reject, log |
| Check digit or CRC | Confirm integrity | Reject, retry |
| Lookup against order or recipe | Confirm the product belongs here | Divert to reject |
| Duplicate check | Detect the same code read twice for different items | Alarm or divert |
| Sequence check | Detect missing or out-of-order items | Alarm |
| Timestamp / age check | Make sure data is fresh | Ignore stale data |

#### Recipe Selection from a Code

A product code can select a recipe from a lookup table in the PLC or from a database via MES. The PLC should fail safely if the code is unknown: do not default to the last recipe.



```
// Structured Text: simple array lookup of product code to recipe index
FUNCTION FC_FindRecipe : INT
VAR_INPUT
    Code : STRING[20];
END_VAR
VAR_IN_OUT
    Codes : ARRAY[1..50] OF STRING[20];
END_VAR
VAR
    i : INT;
END_VAR

FC_FindRecipe := -1;                  // -1 means not found
FOR i := 1 TO 50 DO
    IF Codes[i] = Code THEN
        FC_FindRecipe := i;
        EXIT;
    END_IF;
END_FOR;
END_FUNCTION
```

The caller must treat `-1` as a reject and must not start production.

---

### RFID-Specific Programming

#### Tag Memory Organization

| Standard | Memory Areas (typical) | Notes |
| --- | --- | --- |
| EPC Gen2 (UHF) | Reserved (passwords), EPC (identifier), TID (chip ID, read-only), User (optional data) | EPC memory is usually 96 bits or longer, user memory size varies by chip |
| ISO 15693 (HF) | Blocks of 4 bytes (some chips use 8 bytes), numbered addresses, UID is fixed | Block size and count depend on the chip |
| ISO 14443 (HF, such as MIFARE) | Sectors and blocks with key-based access | Memory layout and security are chip-specific |

Design the **memory map** deliberately: define which fields (part number, serial number, process status, timestamps) live at which addresses, their length, their encoding, and who may write them.

**Example memory map (illustrative, HF tag with 4-byte blocks)**

| Block | Bytes | Content | Writer |
| --- | --- | --- | --- |
| 0 to 1 | 8 | Part number (ASCII, padded) | Station 1 |
| 2 | 4 | Serial number (UINT32) | Station 1 |
| 3 | 4 | Process step flags (bit field) | Each station sets its bit |
| 4 | 4 | Last update timestamp (UNIX seconds) | Last station |
| 5 | 4 | CRC32 over blocks 0 to 4 | Last writer |

#### Read and Write Operations

| Operation | Description | Notes |
| --- | --- | --- |
| Read tag ID (UID or EPC) | Fast identification | Often the main operation |
| Read memory | Read a block or range | Needs address and length |
| Write memory | Write a block or range | Tag must stay in the antenna field for the whole write |
| Lock / protect | Prevent later writes | Irreversible on some tags, so use with care |
| Kill / disable (UHF) | Permanently disable the tag | Password protected |

Write operations take longer than reads, because the tag must be powered during the write and the chip needs write time (often milliseconds per block, though values depend on the chip and reader [Inference]). The tag must remain in the field for this time.

**Dwell time check.** The product speed and antenna field length must allow enough time to complete the operation:

$$t_{dwell} = \frac{L_{field}}{v}$$



$$t_{dwell} \geq t_{op} + t_{margin}$$

**Example**

An HF antenna has an effective read zone of 0.10 m along the conveyor, and the product moves at 0.5 m/s:

$$t_{dwell} = \frac{0.10}{0.5} = 0.20\ \text{s} = 200\ \text{ms}$$

If a 5-block write takes about 60 ms including reader overhead (an assumed value for this example), the available margin is $200 - 60 = 140$ ms. That is comfortable, but a retry after a failed write may consume most of the margin. For high speeds, increase the field length, slow the conveyor, or stop the carrier at the station for the write.

#### Write Verification and Data Integrity

- **Read-after-write:** read back the written blocks and compare.
- **Add a CRC** over the data blocks and verify it on every read.
- **Keep write counts low.** Tags have limited write endurance (often in the order of 100,000 or more cycles, which varies by chip [Inference]).
- **Avoid writes while the product is moving out of the field.** Use a position sensor or stop the carrier for critical writes.
- **Use a "commit" flag** written last, so a partly written record can be recognized as invalid after a power loss or tag removal.

**Example: CRC over a tag record (Python reference model, CRC-16/CCITT-FALSE)**

```python
def crc16_ccitt(data: bytes, poly=0x1021, init=0xFFFF) -> int:
    crc = init
    for byte in data:
        crc ^= byte << 8
        for _ in range(8):
            crc = ((crc << 1) ^ poly) & 0xFFFF if crc & 0x8000 else (crc << 1) & 0xFFFF
    return crc

record = b"PN1234  " + (89).to_bytes(4, "big")
print(hex(crc16_ccitt(record)))
print(hex(crc16_ccitt(b"123456789")))     # standard check value
```

**Output**



```
0x7fea
0x29b1
```

The second line is the well-known check value for this CRC variant (`0x29B1` for the string `123456789`), which is useful for verifying a PLC implementation. The first value depends on the record bytes shown.

#### Multi-Tag Reading and Anti-Collision

When several tags are in the field, readers use an anti-collision protocol (slotted ALOHA with Q-algorithm for EPC Gen2, binary tree or slot-based schemes for HF standards). Programming implications:

- The reader may return a **list** of tags. The PLC program must handle a variable count and variable order.
- Reads are probabilistic, so a tag may be missed on one inventory round and found on the next.
- Use a **read window** (time or distance) and accumulate unique IDs, then evaluate the set against the expected list.
- Filter by EPC prefix, memory content, or signal strength (RSSI) to separate wanted tags from stray tags.

**Example: Verify an expected pallet manifest (Python reference model)**

```python
expected = {"E280116060000205", "E280116060000206", "E280116060000207"}

def check_manifest(read_tags: set):
    missing = expected - read_tags
    extra = read_tags - expected
    return len(missing) == 0 and len(extra) == 0, missing, extra

ok, missing, extra = check_manifest({"E280116060000205", "E280116060000207", "E280116060000999"})
print(ok, sorted(missing), sorted(extra))
```

**Output**



```
False ['E280116060000206'] ['E280116060000999']
```

#### Antenna and Multiplexing

- Readers with several antenna ports switch between antennas in sequence. The PLC or reader configuration selects which antennas are active and for how long.
- Fewer active antennas give faster cycles. Use only the antennas that cover the needed zone.
- Adjacent antennas and neighboring readers can interfere. Control this with spacing, power reduction, frequency or channel plans, and time slicing, as the local regulations and reader features allow.

#### RF Environment Considerations

| Condition | Effect | Mitigation |
| --- | --- | --- |
| Metal near the tag or antenna | Detuning, reflections, shadow zones | Use metal-mount tags, spacers, and test in place |
| Liquids and water-rich products | Absorption (especially UHF) | Choose tag type and position for the product, test |
| Orientation of tag relative to the antenna | Polarization loss (linear antennas) | Use circularly polarized antennas for UHF, orient tags consistently |
| Nearby readers | Interference | Channel planning, time slicing, reduce power |
| Electrical noise | Reduced range | Shielded cables, separation from drives, correct grounding |
| Reflections (multipath) | Unreliable reads at certain positions | Aim, shield, or adjust power |

The practical read range must be proven on the real line with real products and tags, not taken from a datasheet number [Inference].

---

### Throughput and Timing

#### Barcode Read Rate and Conveyor Speed

For a reader with a scan zone length $L_{zone}$ (distance along the conveyor over which a code is readable), the time the code spends in the zone is:

$$t_{zone} = \frac{L_{zone}}{v}$$

The reader needs at least $t_{read}$ per attempt, so the number of attempts available is approximately:

$$N_{attempts} = \left\lfloor \frac{t_{zone}}{t_{read}} \right\rfloor$$

**Example**

A camera reader has a usable zone of 0.20 m, a conveyor speed of 1.0 m/s, and an average decode time of 25 ms:

$$t_{zone} = 0.20\ \text{s}, \quad N_{attempts} = \left\lfloor \frac{200}{25} \right\rfloor = 8$$

Eight attempts gives good tolerance, but if decode takes longer for damaged codes, the attempt count falls quickly. Measure the worst-case decode time, not only the average.

#### Throughput Estimate

For a line with a product rate of $P$ items per minute, the available time per item is:

$$T_{item} = \frac{60}{P}$$

The identification chain (trigger to validated result in the PLC) must complete well within this window. The chain time is approximately:

$$T_{chain} = T_{trigger} + T_{decode} + T_{transfer} + T_{plc\_scan} + T_{logic}$$

**Example**

At 120 items per minute, $T_{item} = 0.5$ s. If trigger latency is 5 ms, decode 30 ms, transfer 20 ms, PLC processing (up to two scans at 10 ms) 20 ms, and logic 10 ms, then $T_{chain} = 85$ ms, which uses 17 percent of the available time. If a downstream gate must be set before the item arrives, also compare $T_{chain}$ against the distance from the reader to the gate divided by the line speed.

#### Serial Baud Rate and Message Time

A serial character with 1 start bit, 8 data bits, no parity, and 1 stop bit uses 10 bit times. The transfer time for a message of $n$ characters is:

$$t_{msg} = \frac{10 \cdot n}{baud}$$

**Example**

A 20-character code plus CR (21 characters) at 9600 baud: $t_{msg} = 210 / 9600 = 21.9$ ms. At 115200 baud: $1.8$ ms. For fast lines, use a higher baud rate or an Ethernet interface.

---

### Diagnostics and Error Handling

#### Error Categories

| Category | Examples | Typical PLC Response |
| --- | --- | --- |
| Communication | Link down, socket closed, timeout, framing error | Raise alarm, retry connection, stop accepting data |
| Reader status | Hardware fault, overtemperature, illumination fault, antenna fault | Alarm, switch to a fallback or stop the line |
| Read result | No read, partial read, low quality | Retry up to a limit, then divert |
| Data validation | Wrong length, bad check digit, unknown code | Reject product, log event |
| Tag operation (RFID) | Write failed, tag not in field, memory locked, authentication failure | Retry, then reject or operator action |
| Process | Product missing, double product, sequence break | Alarm, manual intervention |

#### Useful Diagnostic Data to Capture

- Reader connection state and last communication time.
- Read success rate (reads over triggers) per shift.
- Retry counts and no-read counts.
- Decode time and code quality grade (for camera readers).
- RFID: RSSI, number of tag reads per inventory, write error counts.
- Last code, timestamp, and result for display on the HMI.

**Read rate calculation**

$$RR = \frac{N_{good}}{N_{triggers}} \times 100\%$$

A typical acceptance target is a high first-read rate (for example above 99 percent) with the remainder resolved by retry, but the target depends on the application and should be defined by the project [Inference].

#### Stale Data Protection

A common bug is reusing the previous value when the reader does not respond. Prevent it with:

- A **data valid** flag that is set by a new frame and cleared when the data is consumed.
- A **sequence or read counter** from the reader (when provided) that must change for the data to be new.
- A timestamp of the last valid read and a maximum-age check.

---

### Configuration and Commissioning

#### Reader Configuration Checklist

| Item | Description |
| --- | --- |
| Symbologies enabled | Enable only the codes in use to speed decoding and avoid false reads |
| Trigger mode | Hardware, command, or free-run, with correct timing |
| Output format | Prefix, suffix, delimiter, symbology identifier, no-read string |
| Interface settings | Serial parameters, IP address, port, fieldbus device name |
| Read filters | Length, character, and duplicate filters |
| Illumination and focus | Set for the product, color, and surface |
| Timeouts | Maximum read time, tag access time |
| RFID power and antenna settings | Output power, antenna selection, session and Q parameters for UHF |
| Parameter backup | Save configuration to a file and, where supported, to the PLC or IO-Link master |

#### PLC Commissioning Steps

1. **Verify wiring and power** to the reader, and shielding and grounding for serial and RF installations.
2. **Verify the link** with a terminal tool (serial terminal or TCP client) to see the raw data before writing PLC code.
3. **Match communication settings** on both ends.
4. **Read test codes** from a set covering good, damaged, wrong, and absent labels or tags.
5. **Check the data format**: length, delimiters, character set, hidden characters (CR, LF, GS).
6. **Test the handshake** and the timeout behavior by disconnecting the reader and observing the PLC response.
7. **Run throughput tests** at the maximum line speed with worst-case product spacing and orientation.
8. **Test failure modes**: no code, dirty code, multiple codes, wrong code, reader power loss, network loss.
9. **Document** the final settings, data format, memory map, and test results.
10. **Back up** reader and PLC projects.

---

### Security and Safety Considerations

- **Network segmentation:** place readers on the control network or a dedicated VLAN, and restrict access to reader ports and web interfaces. Follow the IEC 62443 zones and conduits concept.
- **Change default credentials** on readers with web or Secure Shell (SSH) interfaces, and disable unused services.
- **Treat reader data as untrusted input.** A label can contain unexpected content. Validate length and characters before using data in string operations, database queries, or recipe selection.
- **RFID data security:** standard EPC identifiers are readable by any compliant reader. For sensitive data, use chips with authentication or encryption, and protect keys. Cloning and eavesdropping risks depend on the tag technology.
- **Write protection:** lock or password-protect tag memory where writes must be restricted.
- **Process safety:** an identification system is not a safety function. Do not rely on a barcode or RFID read as the only protection against a hazardous condition. Use a safety-rated solution where a hazard exists, and follow the machine's risk assessment.
- **Fail safe:** on no read or communication loss, the process should move to a defined safe or rejecting state rather than guessing.
- **RF exposure and regulation:** RFID readers must comply with local radio regulations, including power limits and channel plans.

---

### Platform Notes

Programming details differ among PLC platforms. The list below gives orientation and is not a substitute for vendor documentation.

| Platform Family | Typical Approaches |
| --- | --- |
| Siemens SIMATIC | Vendor RFID and code-reader function blocks and library blocks for PROFINET readers, serial communication modules or CM interfaces, and `TCON`, `TSEND`, `TRCV` or `TRCV_C` style instructions for open user communication |
| Rockwell Automation (Allen-Bradley) | EtherNet/IP readers with Add-On Profiles and Add-On Instructions, serial `ASCII` instructions (`ARD`, `ARL`, `AWT`) on the controller serial port, and socket services through message instructions or modules |
| Schneider Electric | Modbus-based or Ethernet readers, and communication function blocks in EcoStruxure Machine Expert and Control Expert |
| Omron | EtherNet/IP or serial protocol macros, and specific RFID unit instructions |
| Mitsubishi Electric | Serial communication and socket communication instructions, and dedicated RFID interface units |
| CODESYS-based controllers | Libraries for serial, TCP, and UDP communication, and vendor-supplied reader libraries |
| Beckhoff TwinCAT | EtherCAT-integrated readers, serial EL60xx terminals, and TCP/IP function blocks |

Check instruction behavior for buffer size, blocking, timeouts, and handling of binary data in the instruction manual for the exact controller and firmware version.

---

### Troubleshooting

| Symptom | Likely Cause | Suggested Action |
| --- | --- | --- |
| Garbage characters from a serial reader | Baud rate, parity, or stop bit mismatch, wrong RS-232 or RS-485 wiring | Match parameters, check TX/RX crossover and ground, test with a terminal |
| No data at the PLC, reader reads codes | Wrong interface or protocol settings, wrong port, reader not sending | Check output settings on the reader, test with a PC tool, verify wiring |
| Data arrives but PLC does not recognize frames | Terminator mismatch (CR vs CR LF), prefix or suffix not handled | Inspect raw bytes, adapt the parser or reader format |
| Concatenated or split codes | TCP or serial stream not framed correctly | Use terminator-based framing, accumulate bytes across scans |
| Stale code reused for a new product | No clear of old data, no new-data flag | Clear data on product entry, use a valid flag and counter |
| Frequent no-reads | Poor label quality, wrong focus or illumination, trigger timing, code outside the field of view | Adjust optics, improve print quality, align trigger, enable only needed symbologies |
| Intermittent reads on a moving line | Insufficient read attempts in the zone, speed too high | Compute zone time, slow the line, add a second reader, adjust exposure |
| PLC communication stops after a network hiccup | No reconnect logic, socket left half-open | Add watchdog, close and reopen the socket, alarm on no data |
| RFID tag not detected | Detuning by metal or liquid, wrong orientation, insufficient power, tag out of range | Change tag type or position, use spacers, adjust antenna power, test in situ |
| RFID write fails or data corrupt | Tag left the field during write, interference, protected memory | Increase dwell time or stop the carrier, add verify and retry, check access settings |
| Extra tags read (unwanted pallets) | Wide read zone, reflections | Reduce power, change antenna aim, filter by EPC or RSSI |
| Fieldbus reader stuck in busy | Handshake not cleared, toggle out of sync, missing reset | Add timeout and reset sequence, check function block usage |
| Duplicate or missing records in the database | Race between reads and tracking, retries storing twice | Add duplicate filter and tracking ID, store only after validation |
| Wrong recipe selected | Parsing error, unexpected whitespace, case mismatch | Trim and normalize strings, reject unknown codes |

---

### Best Practices

- Choose the interface that gives the most structure: fieldbus first, then Ethernet sockets, then serial.
- Have the reader send explicit no-read and error messages, and keep the data format as simple and fixed as possible.
- Enable only the symbologies you need, and set the reader's own filters to match the expected code format.
- Frame, validate, and timestamp every message before using it.
- Always bound waits with timeouts, and bound retries with counters.
- Clear read data when a new product enters the station, and use a valid flag.
- Tie every read to a tracking ID or position, not only to the order of arrival.
- For RFID, document the memory map, add a CRC, verify writes, and keep write cycles low.
- Test with worst-case conditions: worst-quality labels, fastest line speed, maximum tag density, and metal or liquid products.
- Trend read rates and quality grades as part of maintenance, so degradation is seen before failures.
- Back up reader parameters and PLC code, and record the configuration.
- Keep the identification system separate from safety functions.

**Conclusion**

Barcode and RFID reader communication connects physical identification to PLC control logic. The reader handles decoding and RF operations, while the PLC handles framing or handshaking, validation, tracking, and the process decision. Serial and socket readers provide flexible byte streams that need careful framing, buffering, and reconnect logic. Fieldbus and IO-Link readers provide structured process data with handshakes that are easier to make robust. RFID adds tag memory, anti-collision, and RF-environment effects, so memory maps, CRCs, dwell-time calculations, and on-site tests matter. Reliable systems combine well-chosen interfaces, explicit error handling, timeouts and retries, product tracking, and measured read rates under real production conditions.

**Related Topics**

- Open user communication, socket programming, and TCP framing on specific PLC platforms
- PROFINET, EtherNet/IP, and EtherCAT device integration and device description files
- IO-Link master configuration, parameter servers, and acyclic data access
- GS1 Application Identifiers and GS1-128 parsing
- Machine vision integration with PLCs and code-quality grading (ISO/IEC 15415, 15416, AIM DPM)
- EPC Gen2 inventory parameters (sessions, Q algorithm, target flags)
- RFID tag memory design, lock states, and cryptographic tag security
- Conveyor tracking with encoders and shift-register FIFOs
- Traceability and genealogy data models with MES and databases
- OPC UA companion specifications for AutoID devices
- Serial communication troubleshooting with protocol analyzers
- RFID site surveys and RF interference management