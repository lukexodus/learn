## Serial ASCII Device Integration


### Overview

Serial ASCII device integration is the practice of exchanging human-readable, character-based messages between a PLC and a field device over a serial link such as RS-232, RS-422, or RS-485. Typical devices include barcode and 2D code readers, weigh indicators and scales, label and receipt printers, laser markers, temperature controllers, gas analyzers, vision sensors, RFID readers, flow computers, and legacy instruments from vendors that never adopted a fieldbus.

There is no device profile and no description file in this world. The PLC and the device agree on a **message format** documented in the device manual, and the PLC program must build outgoing messages, collect incoming characters, find message boundaries, parse the content, and handle every failure case itself. The work is mostly string handling, buffering, and timing.

**Key Points**

- A serial link delivers a stream of bytes with no inherent message boundaries. The application must define where a message starts and ends (framing).
- Both ends must share identical line settings: baud rate, data bits, parity, stop bits, and flow control. A mismatch produces garbage or silence.
- Electrical standard (RS-232, RS-422, RS-485) determines wiring, distance, and the number of devices. It says nothing about message content.
- PLC serial instructions run asynchronously across scans. They must be called every scan, and receive logic must tolerate partial messages, merged messages, and noise.
- Every request/response exchange needs a timeout, a retry policy, and a defined fault behavior.
- Instruction names, buffer limits, and status codes vary by vendor, module, and firmware. Verify against the manual for your controller's serial port or communication module.

### Serial Communication Fundamentals

#### Asynchronous Character Framing

Each byte is sent as a character frame: one start bit, 5 to 8 data bits (7 or 8 in practice), an optional parity bit, and 1 or 2 stop bits. The line idles high, and the start bit pulls it low to let the receiver synchronize.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 230" width="820" height="230" role="img" aria-label="Asynchronous Serial Character Frame (svg_diagram)">
<title>Asynchronous Serial Character Frame (svg_diagram)</title>
<rect width="820" height="230" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Asynchronous Serial Character Frame (svg_diagram)</text>
<text x="410" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Example: 8 data bits, even parity, 1 stop bit, character 'A' (0x41) sent LSB first</text>
<rect x="60" y="70" width="60" height="50" fill="#ffd0b3" stroke="#333333" />
<text x="90" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Start (0)</text>
<rect x="120" y="70" width="55" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="147" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D0 = 1</text>
<rect x="175" y="70" width="55" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="202" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D1 = 0</text>
<rect x="230" y="70" width="55" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="257" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D2 = 0</text>
<rect x="285" y="70" width="55" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="312" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D3 = 0</text>
<rect x="340" y="70" width="55" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="367" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D4 = 0</text>
<rect x="395" y="70" width="55" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="422" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D5 = 0</text>
<rect x="450" y="70" width="55" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="477" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D6 = 1</text>
<rect x="505" y="70" width="55" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="532" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D7 = 0</text>
<rect x="560" y="70" width="70" height="50" fill="#ffe8b3" stroke="#333333" />
<text x="595" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Parity = 0</text>
<rect x="630" y="70" width="70" height="50" fill="#d1f0d1" stroke="#333333" />
<text x="665" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Stop (1)</text>
<text x="410" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Total frame = 1 start + 8 data + 1 parity + 1 stop = 11 bits per character</text>
<text x="410" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">0x41 = 01000001 contains two 1-bits (even count), so the even-parity bit is 0</text>
<text x="410" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Line idles high (1) between characters</text>
</svg>

**Throughput.** With $n_{frame}$ bits per character and baud rate $B$ (bits per second), the time to send one character and the effective character rate are

$$t_{char}=\frac{n_{frame}}{B},\qquad R_{char}=\frac{B}{n_{frame}}$$

For 9600 baud with an 11-bit frame (8E1), $t_{char}\approx 1.146$ ms and $R_{char}\approx 873$ characters per second. For 8N1 (10 bits), $R_{char}=960$ characters per second.

**Message transfer time.** A message of $L$ characters needs

$$t_{msg}=L\cdot t_{char}$$

A 20-character request at 9600 baud 8N1 takes about 20.8 ms, and a 40-character reply takes about 41.7 ms. A request/response cycle is therefore at least 62.5 ms plus the device's processing time and PLC scan effects. Slow links dominate polling rates.

**Line settings checklist.**

| Setting | Common values | Notes |
| --- | --- | --- |
| Baud rate | 1200, 2400, 4800, 9600, 19200, 38400, 57600, 115200 | Must match exactly. Lower rates tolerate longer cable. |
| Data bits | 7 or 8 | 7-bit ASCII with parity is common on legacy devices. |
| Parity | None, Even, Odd | Detects single-bit errors only. |
| Stop bits | 1 or 2 | 2 stop bits is sometimes used on slow or legacy devices. |
| Flow control | None, RTS/CTS hardware, XON/XOFF software | Many simple devices use none. |

A baud mismatch typically produces framing errors and characters like `ÿ`, `�`, or random symbols. A parity or data-bit mismatch produces occasional or systematic bad characters.

### Electrical Standards and Wiring

| Property | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- |
| Signaling | Single-ended, voltage levels ±3 to ±15 V | Differential, one driver and up to 10 receivers | Differential, multi-drop with multiple drivers |
| Topology | Point-to-point | Point-to-multipoint | Multi-drop bus |
| Typical maximum distance | About 15 m at 9600 baud | Up to 1200 m at low rates | Up to 1200 m at low rates |
| Devices | 2 | 1 driver, up to 10 receivers | Up to 32 unit loads (more with high-impedance transceivers) |
| Duplex | Full (separate TX/RX) | Full (4-wire) | Half (2-wire) or full (4-wire) |
| Typical PLC use | Scanner, scale, printer on the PLC's built-in port | Longer point-to-point runs | Networks of instruments or controllers |

Distance and speed trade off, and actual limits depend on cable quality, noise, and transceivers. [Inference] Values above are common guideline figures, not guarantees.

**RS-232 wiring (DB9 pin assignments).**

| DB9 pin | Signal | Direction (DTE) |
| --- | --- | --- |
| 2 | RXD | Input |
| 3 | TXD | Output |
| 5 | GND | Common |
| 7 | RTS | Output |
| 8 | CTS | Input |
| 4 | DTR | Output |
| 6 | DSR | Input |
| 1 | DCD | Input |

- **DTE vs DCE:** a PLC port is usually wired as DTE (transmits on pin 3, receives on pin 2), as is a PC. Connecting two DTE devices requires a **null-modem** (crossover) cable that swaps TXD and RXD. Connecting a DTE to a DCE device (some modems, certain instruments) uses a straight-through cable. Confirm the device manual's pin table rather than assuming.
- **Minimum cable:** TXD, RXD, and GND are often sufficient when flow control is off. Some devices need RTS/CTS loopbacks or handshaking lines wired high to operate.

**RS-485 wiring rules.**

- Use a daisy-chain (bus) layout, not a star, with short stubs.
- Terminate both physical ends of the bus with a resistor matching the cable characteristic impedance (typically 120 Ω). Do not terminate intermediate nodes.
- Apply bias (fail-safe) resistors at one point so the idle line has a defined state when no driver is active, avoiding spurious start bits.
- Use shielded twisted-pair cable, and keep a common-reference (signal ground) connection where the transceivers need one.
- 2-wire half-duplex requires direction control: either automatic in the transceiver, or the PLC drives an RTS line to enable the transmitter only while sending.
- Label A/B (or D−/D+) carefully. Vendors invert the naming conventions, so swapping the pair is the first thing to try when nothing is received.

### ASCII Basics and Message Formats

ASCII uses 7-bit codes. Control characters used for framing:

| Name | Hex | Decimal | Typical use |
| --- | --- | --- | --- |
| STX | `0x02` | 2 | Start of text |
| ETX | `0x03` | 3 | End of text |
| EOT | `0x04` | 4 | End of transmission |
| ENQ | `0x05` | 5 | Enquiry |
| ACK | `0x06` | 6 | Positive acknowledge |
| LF | `0x0A` | 10 | Line feed |
| CR | `0x0D` | 13 | Carriage return |
| XON | `0x11` | 17 | Resume transmission |
| XOFF | `0x13` | 19 | Pause transmission |
| NAK | `0x15` | 21 | Negative acknowledge |

**Common message structures.**

| Pattern | Example | Notes |
| --- | --- | --- |
| Delimiter-terminated | `1234567890123<CR><LF>` | Barcode readers and many instruments terminate with CR, LF, or CR+LF. |
| STX/ETX framed | `<STX>ST,GS, 12.34,kg<ETX>` | Explicit start and end characters help resynchronization. |
| Command and response | `?T1<CR>` answered by `T1=23.5<CR>` | Request/reply instruments, often with an address prefix. |
| Fixed length | `+012.34kg\r` | Fixed positions per field. |
| Delimited fields | `A,B,C<CR>` | Comma, semicolon, space, or tab separates values. |
| Checksum-protected | `<STX>text<ETX><BCC>` | Extra block check character (see below). |

**Terminators and encoding.** Confirm the actual terminator from the manual: it may be CR, LF, or CR+LF, and may be configurable on the device. Text is almost always ASCII or an 8-bit extension such as ISO 8859-1. Treat any byte above `0x7F` carefully.

### Framing and Error Detection

#### Block Check Character (LRC / XOR)

A simple checksum is often defined as the exclusive-OR of all bytes between STX and ETX (and sometimes including ETX):

$$BCC=b_1\oplus b_2\oplus\cdots\oplus b_n$$

Another common variant is the longitudinal redundancy check (the two's complement of the byte sum):

$$LRC=(-\sum_{i=1}^{n} b_i)\bmod 256$$

Always follow the device's documented algorithm: which bytes are included, and whether the result is sent as a raw byte or as two ASCII hex characters.

**Example (XOR).** For the message text `AB` (bytes `0x41`, `0x42`):

$$BCC=0x41\oplus 0x42=0x03$$

**Example (LRC).** Sum $=0x41+0x42=0x83$, then $LRC=(-0x83)\bmod 256=0x7D$.

#### Parity and CRC

Hardware parity detects single-bit errors per character. For stronger protection some ASCII protocols append a CRC. The CRC-16 variant, polynomial, initial value, and reflection settings differ between devices, so use exactly the documented variant.

#### Stream Parsing Strategy

```mermaid
flowchart TD
    A["Receive new characters"] --> B["Append to receive accumulator"]
    B --> C{"Terminator or ETX found?"}
    C -- No --> D{"Accumulator beyond max length or idle timeout?"}
    D -- Yes --> E["Discard buffer, count framing error, resync"]
    D -- No --> F["Wait for more characters"]
    C -- Yes --> G["Extract one complete message"]
    G --> H{"Checksum and format valid?"}
    H -- No --> I["Count error, discard message, request retry if applicable"]
    H -- Yes --> J["Parse fields, convert, publish to application"]
    J --> K{"More complete messages in buffer?"}
    K -- Yes --> G
    K -- No --> F
```

A message may arrive in several pieces, and two messages may arrive in one read. The parser must loop until no complete message remains in the accumulator.

### Communication Patterns

| Pattern | Description | Example devices | Design notes |
| --- | --- | --- | --- |
| Unsolicited (push) | Device sends data without being asked | Barcode scanners, continuous-output scales, RFID readers | The receiver must always be listening. Data may arrive at any time. |
| Request/response (poll) | PLC sends a command, device replies | Instruments, temperature controllers, analyzers | Needs a response timeout and retry. |
| Command only | PLC sends a command, no reply | Simple printers, relays, displays | No delivery confirmation unless an ACK is defined. |
| Handshake | ENQ/ACK or XON/XOFF control | Legacy printers and weighing systems | Implement the state machine documented by the vendor. |
| Addressed multi-drop (RS-485) | One master, several addressed slaves | Instrument networks | Only the addressed slave replies. One transaction at a time. |

**Response timing.** For request/response, the expected time between the end of the request and the end of the reply is approximately

$$T_{rt}\approx t_{req}+T_{dev}+t_{resp}+T_{scan,rx}$$

where $t_{req}$ and $t_{resp}$ are the character-transfer times, $T_{dev}$ is the device's processing delay, and $T_{scan,rx}$ is the extra PLC scan latency before the received data is processed. This is an approximation. Select a response timeout comfortably above the worst-case $T_{rt}$ from the device manual, and use the same value for retries.

For a 10-character request and 30-character reply at 9600 baud 8N1 with $T_{dev}=50$ ms and $T_{scan,rx}=10$ ms:

$$T_{rt}\approx 10.4+50+31.3+10\approx 102\ \text{ms}$$

A timeout of 300 to 500 ms would be a reasonable starting point.

### PLC Serial Interfaces

[Unverified] Instruction names and capabilities differ per platform and module. Confirm all details in the vendor manual.

| Platform | Typical interface | Typical instructions or libraries |
| --- | --- | --- |
| Siemens S7-1200/1500 | CM 1241 (RS-232, RS-422/485), CM PtP, or ET 200SP CM PtP | `Send_P2P`, `Receive_P2P`, `Receive_Reset`, `P3964_Config`, `Port_Config`, `Signal_Get`, `Signal_Set` (PtP communication library) |
| Rockwell Logix | Controller serial port (on certain models), 1756-EN2T plus serial module, or 1769 serial modules | `ASCII` instructions: `ACB`, `ABL`, `ARD`, `ARL`, `AWA`, `AWT`, `ACL`; or the `MSG` instruction through a gateway |
| Mitsubishi MELSEC | Serial communication module or built-in RS-232/485 | No-protocol communication instructions (for example `ONDEMAND`, `OUTPUT`, `INPUT`) or protocol support function |
| Omron | Serial option board or built-in port | `TXD`, `RXD` (no-protocol mode), protocol macros |
| Beckhoff TwinCAT | EL6001 (RS-232), EL6022 (RS-422/485), or Windows COM ports | `Tc2_SerialCom` library: `ComPortOpen`, `ComPortClose`, `ComPortRead`, `ComPortWrite`, or `SerialLineControl`, `ReceiveBuffer`, `SendBuffer`, `ClearComBuffer` |
| CODESYS | Runtime COM port driver | `SysCom` / `SysComOpen2`, `SysComWrite`, `SysComRead`, `SysComClose` |
| Gateways | Ethernet-to-serial device servers | Serial tunneled over TCP/IP, then socket function blocks. Preserves serial semantics while allowing network placement. |

**Receive modes commonly offered.**

- **Fixed length:** the block completes when a set number of characters has arrived.
- **Start/end delimiter:** the block completes when a configured end character (or start plus end) is seen.
- **Idle-line timeout (character gap):** the block completes when the line has been silent for a set interval.
- **Raw/ad hoc:** the block returns whatever has accumulated since the last call.

The receive-mode choice must match the device's message structure. A fixed-length receive that is set larger than the real message will wait indefinitely, and a delimiter mode with the wrong terminator will never complete.

### Asynchronous Communication Model

Serial instructions complete over many scans and are controlled through handshake signals such as `REQ`/`DONE`/`BUSY`/`ERROR`/`STATUS` (naming varies).

**Rules for reliable design.**

1. **Call every serial block every scan.** An asynchronous block advances only while it is being called. Do not place calls inside a conditional `CASE` branch that can be skipped.
2. **Treat completion outputs as short-lived.** `DONE`, `NDR`, and `ERROR` may last a single scan. Handle them in that scan.
3. **Latch error information.** Copy `STATUS` into your own variable when an error appears.
4. **Use a state machine.** Separate states for idle, sending, waiting for response, parsing, and fault/retry.
5. **Add timeouts to every wait.** An unresponsive device must not freeze the program.
6. **Use a fixed-size byte array for buffers,** and bounds-check every index.
7. **One outstanding request per port,** or per RS-485 bus. Do not send a new request before the previous one is completed or timed out.
8. **Keep processing per scan bounded.** Parse a limited number of messages per scan so the control task keeps its scan time.

### Siemens Example: Request/Response Device (SCL)

This function block polls a device on a CM 1241 port. It sends `?T1<CR>` and expects an ASCII reply such as `T1=023.5<CR>`. The example uses `Send_P2P` and `Receive_P2P`.

**Prerequisites.**

- The communication module's port is configured (baud rate, parity, data bits, stop bits, flow control) in the device configuration.
- The receive message start/end conditions are configured to match the device (for example, "end on character CR" or "idle line").
- `Receive_P2P` is called every scan. `Send_P2P` is triggered through its `REQ` input.

**Example**



```
FUNCTION_BLOCK "FB_AsciiPoll"
VAR_INPUT
    enable   : Bool;
    hwId     : HW_IO;                      // hardware identifier of the communication port
    pollTime : Time := T#1S;
    respTimeout : Time := T#500MS;
    maxRetry : Int := 3;
END_VAR
VAR_OUTPUT
    value     : Real;
    valueOk   : Bool;
    commFault : Bool;
    errCount  : UDInt;
    lastStatus: Word;
END_VAR
VAR
    state     : Int;
    send      : Send_P2P;
    recv      : Receive_P2P;
    tPoll     : TON_TIME;
    tResp     : TON_TIME;
    reqSend   : Bool;
    retries   : Int;
    txBuf     : Array[0..15] of Byte;
    rxBuf     : Array[0..63] of Byte;
    rxLen     : UInt;
    txLen     : UInt;
    parsedOk  : Bool;
END_VAR

// Asynchronous blocks run every scan
#send(REQ := #reqSend, PORT := #hwId, BUFFER := #txBuf, LENGTH := #txLen);
#recv(EN_R := #enable, PORT := #hwId, BUFFER := #rxBuf);

#tPoll(IN := (#state = 0) AND #enable, PT := #pollTime);
#tResp(IN := (#state = 20), PT := #respTimeout);

CASE #state OF
    0:  // Idle: wait for the poll interval
        IF NOT #enable THEN
            #valueOk := FALSE;
        ELSIF #tPoll.Q THEN
            // Build request "?T1" + CR
            #txBuf[0] := 16#3F;   // '?'
            #txBuf[1] := 16#54;   // 'T'
            #txBuf[2] := 16#31;   // '1'
            #txBuf[3] := 16#0D;   // CR
            #txLen := 4;
            #reqSend := TRUE;
            #state := 10;
        END_IF;

    10: // Sending
        IF #send.DONE THEN
            #reqSend := FALSE;
            #state := 20;
        ELSIF #send.ERROR THEN
            #reqSend := FALSE;
            #lastStatus := #send.STATUS;
            #errCount += 1;
            #state := 90;
        END_IF;

    20: // Waiting for reply
        IF #recv.NDR THEN
            #rxLen := #recv.LENGTH;
            #state := 30;
        ELSIF #recv.ERROR THEN
            #lastStatus := #recv.STATUS;
            #errCount += 1;
            #state := 90;
        ELSIF #tResp.Q THEN
            #errCount += 1;
            #state := 90;
        END_IF;

    30: // Parse "T1=023.5" + CR
    // Validate: at least 8 characters, starts with "T1=", ends with CR
        #parsedOk := FALSE;
        IF #rxLen >= 8
           AND #rxBuf[0] = 16#54 AND #rxBuf[1] = 16#31 AND #rxBuf[2] = 16#3D
           AND #rxBuf[#rxLen - 1] = 16#0D THEN
            // Digits at fixed positions: d d d . d (bytes 3..7)
            IF #rxBuf[3] >= 16#30 AND #rxBuf[3] <= 16#39
               AND #rxBuf[4] >= 16#30 AND #rxBuf[4] <= 16#39
               AND #rxBuf[5] >= 16#30 AND #rxBuf[5] <= 16#39
               AND #rxBuf[6] = 16#2E
               AND #rxBuf[7] >= 16#30 AND #rxBuf[7] <= 16#39 THEN
                #value := INT_TO_REAL(
                              (#rxBuf[3] - 16#30) * 100 +
                              (#rxBuf[4] - 16#30) * 10 +
                              (#rxBuf[5] - 16#30))
                          + INT_TO_REAL(#rxBuf[7] - 16#30) / 10.0;
                #parsedOk := TRUE;
            END_IF;
        END_IF;
        IF #parsedOk THEN
            #valueOk := TRUE;
            #commFault := FALSE;
            #retries := 0;
            #state := 0;
        ELSE
            #errCount += 1;
            #state := 90;
        END_IF;

    90: // Error handling: retry or latch a communication fault
        #retries += 1;
        IF #retries >= #maxRetry THEN
            #commFault := TRUE;
            #valueOk := FALSE;
            #retries := 0;
        END_IF;
        #state := 0;               // the poll timer provides the retry delay

    ELSE
        #state := 0;
END_CASE;
```

**Notes on the example.**

- Parameters, structure, and the `P2P` block names are illustrative of the S7-1200/1500 PtP instruction set. [Version dependent] Parameter names (`BUFFER`, `LENGTH`, `PORT`) and the data type of the hardware identifier vary by TIA Portal and firmware version. Consult the instruction help.
- The hand-written digit parser keeps the example self-contained. A production block would use the platform's string conversion functions and parse delimited fields.
- A failed parse counts toward the retry limit so a misbehaving device eventually raises `commFault`.
- Stale input data in the receive buffer after a timeout can be discarded with the module's buffer-reset instruction (`Receive_Reset` on Siemens) before the next request. This avoids pairing a late reply with the wrong request.
- `commFault` should drive an alarm and force the dependent process logic to a safe fallback.

### Rockwell Example: Barcode Scanner with ASCII Instructions

Rockwell controllers with a serial port use the ASCII instruction family. The typical pattern for an unsolicited, CR-terminated barcode scanner is:

1. **Configure the port** in the controller properties: baud rate, parity, data bits, stop bits, control line, and the terminator characters (for example CR in the termination field).
2. **Use `ACB`** (ASCII Chars in Buffer) to check how many characters are waiting.
3. **Use `ABL`** (ASCII Test For Buffer Line) to determine if a complete terminated line is present and how long it is.
4. **Use `ARL`** (ASCII Read Line) to read one line into a `STRING` tag when the line is present.
5. **Use `ACL`** (ASCII Clear Buffer) to flush a stale buffer on startup or after an error.



```
// Structured Text outline (Studio 5000)
// Instruction usage is illustrative. Verify syntax in the Logix 5000 General Instructions reference.
ABL(serialChannel, abl_ctrl);

IF abl_ctrl.DN AND abl_ctrl.UL > 0 THEN
    // Check the ABL result before reading, then read exactly one terminated line
    ARL(serialChannel, scanString, arl_ctrl, abl_ctrl.UL);
END_IF;

IF arl_ctrl.DN THEN
    // Process scanString.DATA / scanString.LEN
    // Validate length and characters, then copy to the application tag
END_IF;
```

[Unverified] The control structures and result members (`.DN`, `.ER`, `.UL`) and the exact argument lists differ among Logix versions and module types. Verify against the instruction reference for your platform.

### Beckhoff TwinCAT Example: Serial Terminal (EL6001)

The EL6001 (RS-232) and EL6022 (RS-422/RS-485) terminals present the serial port as process data with control and status words. The `Tc2_SerialCom` library provides the function block that handles the handshake.



```
PROGRAM MAIN
VAR
    stComIn     AT %I* : EL6inData22B;      // terminal input process image
    stComOut    AT %Q* : EL6outData22B;     // terminal output process image
    fbCom       : SerialLineControl;        // handles data exchange with the terminal
    rxBuf       : ComBuffer;                // receive buffer
    txBuf       : ComBuffer;                // transmit buffer
    fbReceive   : ReceiveString;            // reads a terminated string
    sReply      : STRING(80);
    sTerm       : STRING(1) := '$R';        // terminator CR
    tResp       : TON;
    bSend       : BOOL;
    sCmd        : STRING(20) := '?T1$R';
    fbSend      : SendString;
END_VAR

// Cyclic call: exchanges data with the terminal and fills/empties the buffers
fbCom(Mode := SERIAL_LINE_MODE_EL6_22B, pComIn := ADR(stComIn), pComOut := ADR(stComOut),
      SizeComIn := SIZEOF(stComIn), Error => , ErrorID => ,
      pReceiveBuffer := ADR(rxBuf), pSendBuffer := ADR(txBuf));

// Read one terminated string from the receive buffer
fbReceive(Prefix := '', Suffix := sTerm, Timeout := T#2S,
          ReceivedString := sReply, Buffer := rxBuf, Error => , ErrorID => , RxTimeout => );
```

[Unverified] Library type names, mode constants, and function block parameters change between TwinCAT versions and terminal revisions. Use the documentation and sample projects shipped with your library version. Beckhoff also uses `$R` and `$L` as string escapes for CR and LF in IEC 61131-3 string literals, and `$0D` for a literal hex byte.

### Parsing and Data Conversion

**String-handling techniques in IEC 61131-3.**

| Task | Typical functions |
| --- | --- |
| Find a delimiter | `FIND`, `FIND` with offsets, or manual byte loop |
| Extract a substring | `MID`, `LEFT`, `RIGHT` |
| Convert string to number | `STRING_TO_REAL`, `STRING_TO_INT`, `STRING_TO_DINT`, or vendor-specific `ATOF` / `STRG_VAL` |
| Convert number to string | `REAL_TO_STRING`, `INT_TO_STRING`, or formatted conversion functions |
| Concatenate | `CONCAT`, `+` operator (platform dependent) |
| Trim characters | Manual byte loop or vendor library |

**Cautions.**

- **Locale and decimal separator.** Some conversion functions expect a dot, and some devices send a comma. Replace the separator before converting, or parse manually.
- **Leading and trailing spaces.** Fixed-width instruments pad fields with spaces. Trim them before conversion.
- **Signs and units.** Fields like `+012.34` or `- 12.3 kg` need explicit handling. Verify the unit text before using the value.
- **STRING internals.** A Siemens `STRING` has a two-byte header (maximum length and current length), and a Beckhoff `STRING` is null-terminated. Copying raw bytes into a string variable requires setting the length correctly. Platform string-from-byte-array functions exist for this, for example `Chars_TO_Strg` on Siemens.
- **Buffer limits.** Verify the received length against the buffer size before every index operation.
- **Invalid values.** Check for overload indicators (for example `OL`, `-----`, `?`) and error strings that some instruments send instead of numbers.

**Weigh indicator example.**

A scale sends a continuous stream such as `ST,GS,+0012.34,kg<CR><LF>`, where `ST` means stable, `US` means unstable, and `GS` means gross. The parser should do the following:

1. Split the message on commas.
2. Accept the weight value for process decisions only if the stability field indicates stable.
3. Convert the numeric field with the correct decimal separator and sign.
4. Verify the unit string against the expected unit.
5. Discard and flag any message that fails these checks.

[Unverified] Field names and codes differ for each scale manufacturer. Use the device's protocol manual.

**Outgoing messages.** Build commands from fixed templates plus validated variables. Avoid arbitrary strings from the HMI or network, and escape or reject any characters that conflict with delimiters. Include the terminator exactly as the device requires.

### Multi-Drop RS-485 Master Design

For several addressed devices on one bus:

```mermaid
sequenceDiagram
    participant PLC as PLC (Master)
    participant D1 as Device 1
    participant D2 as Device 2
    PLC->>D1: Request (address 01)
    D1-->>PLC: Response (address 01)
    Note over PLC: Wait for end of response or timeout
    PLC->>D2: Request (address 02)
    D2-->>PLC: Response (address 02)
    Note over PLC: Next device in the polling list
    PLC->>D1: Request (address 01)
    Note over D1: No response (device fault)
    Note over PLC: Timeout, count a failure, move on to Device 2
```

**Design points.**

- **Strict master/slave discipline:** only one request outstanding at a time.
- **Round-robin or priority polling:** poll critical devices more often. Use a poll table with an interval for each entry.
- **Direction control:** if the PLC controls the transceiver direction via RTS, enable the driver just before the first transmitted character and release it after the last character has fully left the shift register. Releasing early truncates the message.
- **Turnaround delay:** allow the slave a minimum time to switch from receive to transmit before expecting the reply, and wait for the bus to be silent before the next request.
- **Skip failed devices:** after repeated timeouts, mark a device offline and poll it less often so one dead device does not slow the whole bus.
- **Cycle time:** the full poll cycle is the sum of all transaction times,

$$T_{cycle}=\sum_{i=1}^{N}\left(t_{req,i}+T_{dev,i}+t_{resp,i}\right)+T_{gaps}$$

For 8 devices at about 100 ms each, a full cycle is roughly 800 ms before timeouts. Timeouts from offline devices add directly to this figure.

### Flow Control

| Method | Mechanism | Notes |
| --- | --- | --- |
| None | No handshake | Fine when the receiver can always keep up. Buffer overflow loses data. |
| Hardware (RTS/CTS) | The receiver deasserts CTS (or RTS) to pause the sender | Requires wired control lines. Reliable at high rates. |
| Software (XON/XOFF) | Receiver sends `0x13` to pause and `0x11` to resume | Needs 8-bit-clean text only. Binary data containing these byte values breaks it. |

A PLC with a small receive buffer connected to a continuously streaming device can overflow. Mitigate by lowering the device's output rate, enabling flow control, polling the buffer every scan, and keeping the program scan time short.

### Error Handling and Diagnostics

**Serial error categories.**

| Error | Cause | Typical effect |
| --- | --- | --- |
| Framing error | Missing stop bit, baud mismatch, noise | Garbage characters |
| Parity error | Parity mismatch or noise | Discarded or flagged characters |
| Overrun | Receiver not read fast enough | Lost characters |
| Buffer overflow | Receive buffer full | Truncated or lost messages |
| Break condition | Line held low | Treated as an error by some ports |
| Timeout | No reply within the allowed time | Retry or fault |
| Checksum or format error | Corruption or wrong parsing | Message rejected |

Most platforms expose counters or status bits for these errors on the communication module or port. Expose them to diagnostics and watch trends. A rising framing-error count points to a baud, wiring, or noise problem.

**Recommended practices.**

- Maintain counters for messages received, messages rejected, timeouts, and retries.
- Keep the last raw message (as hexadecimal and ASCII) in a diagnostic buffer. It is invaluable during commissioning.
- Raise a communication fault after a defined number of consecutive failures.
- After recovery, require the data to pass validation again before it is used for control.
- Mark the data from a failed device as invalid. Do not keep using the last value silently.

### Testing and Commissioning

**Procedure.**

1. Read the device manual and write down the protocol: line settings, message formats, terminators, timing, error responses, and checksum algorithm.
2. Verify the device alone with a PC terminal program (for example, a serial terminal in text and hexadecimal modes) and a USB-to-serial adapter. Confirm that the device behaves as documented.
3. Wire the PLC port. Verify pinout and whether a null-modem cable is needed.
4. Configure the port parameters on both sides, then test a minimal send and receive.
5. Inspect raw bytes (hex view) to confirm terminators and any non-printing characters.
6. Add the full parser, then test with known good, boundary, and malformed inputs.
7. Test failure modes: unplug the cable, power-cycle the device, send noise, and stop the device in the middle of a message.
8. Verify behavior when the PLC enters STOP and restarts.
9. Document the final settings and the parser's accepted formats.

**Python simulator for the temperature device.** A PC-side peer reproduces the device so the PLC program can be tested without hardware. This uses the `pyserial` package.

```python
import serial

# Replace with your COM port (for example "COM5" on Windows or "/dev/ttyUSB0" on Linux)
port = serial.Serial("COM5", baudrate=9600, bytesize=8, parity="N", stopbits=1, timeout=1)
temperature = 23.5

print("Simulator running. Waiting for requests...")
buf = b""
while True:
    chunk = port.read(64)
    if not chunk:
        continue
    buf += chunk
    while b"\r" in buf:
        line, buf = buf.split(b"\r", 1)
        print(f"RX: {line!r}")
        if line == b"?T1":
            reply = f"T1={temperature:05.1f}\r".encode("ascii")
            port.write(reply)
            print(f"TX: {reply!r}")
        else:
            port.write(b"ERR\r")
```

**Output**



```
Simulator running. Waiting for requests...
RX: b'?T1'
TX: b'T1=023.5\r'
RX: b'?T1'
TX: b'T1=023.5\r'
```

**Test tools.**

| Tool | Use |
| --- | --- |
| Serial terminal programs (text and hex view) | Talk to the device directly, view raw bytes |
| USB-to-serial adapters (RS-232, RS-485) | Connect a PC to the device or the PLC |
| Serial line monitors or protocol analyzers | Passively capture both directions of a link |
| Breakout box or multimeter | Check pin assignments and voltage levels |
| Oscilloscope | Inspect bit timing, signal levels, termination, and noise |
| Software simulators and loopback plugs | Test the PLC logic without the device |

A passive serial tap (Y-cable or line monitor) captures the exact bytes exchanged, which is often decisive when a vendor's documentation is unclear.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No data at all | TX/RX swapped, missing null-modem, port not enabled, wrong COM port, device not powered, flow control waiting on a handshake line | Check wiring and the pin table, try a crossover, disable flow control, verify with a terminal program |
| Garbled characters | Baud, parity, or data-bit mismatch, wrong voltage standard, noise | Match all line settings, try common baud rates, check for ground reference and cable quality |
| Works, then stops | Receive buffer overflow, program not calling the receive block every scan, flow control stuck, device lockup | Check buffer status, call blocks unconditionally, reset the port after errors |
| Messages merged or split | No framing logic, wrong receive mode | Use delimiter-based reception or an accumulator parser |
| Receive block never completes | Wrong terminator configured, fixed length set longer than the message | Inspect raw bytes, adjust the end condition |
| Timeouts on every request | Wrong device address, missing terminator on the command, device needs a delay, wrong baud | Compare the request with the manual, test with a terminal |
| Intermittent errors | Noise, missing termination, ground loops, loose connector, long unshielded cable | Add shielding and termination, reroute cables away from drives, check connectors |
| RS-485 devices interfere | Two drivers active at once, direction control timing wrong, duplicate addresses, no bias resistors | Check addressing, direction signals, and bias and termination |
| Numbers wrong or zero | Decimal separator, signed values, wrong substring offsets, string length not set | Print the raw string, check offsets, set string length correctly |
| First character lost | Direction control or transmitter enable too late, device wake-up time | Add a short pre-transmit delay or a dummy leading character if the manual allows |
| Last character lost | Transmitter disabled too early on RS-485 | Hold the driver enabled until the last stop bit is out |
| Works on PC, not on PLC | Different cable, flow control settings, timing, terminator handling | Compare line settings, capture both links with a monitor |

### Security and Safety Considerations

- **Physical access:** serial links have no authentication or encryption. Anyone with access to the line or the device's port can send commands. Protect cabling and device ports in locked cabinets.
- **Device servers and gateways:** when serial devices are exposed over Ethernet through a device server, treat that traffic as an ordinary network service. Place it in a segmented network, restrict which hosts may connect, and disable unused services. [Inference] Many legacy gateways lack modern authentication.
- **Input validation:** treat every received message as untrusted. Check lengths, characters, ranges, and checksums. Never use a received value as an array index or loop bound without bounds checking.
- **Command safety:** do not allow external text to be forwarded as device commands unchecked. For example, a label printer or laser marker should only receive messages built from validated templates.
- **Fail-safe behavior:** define what the process does when the device goes silent (for example, scale data lost leads to stop dosing). Do not hold a stale value.
- **Safety functions:** serial ASCII links provide no safety integrity. Do not use them for safety-related signals or interlocks.

### Best Practices Checklist

- Write the protocol down (line settings, framing, fields, timing, errors) before programming, and verify the device with a PC terminal first.
- Match line settings exactly on both ends, and confirm terminators with a hexadecimal view.
- Use the correct electrical standard and wiring: null-modem when needed, termination and bias on RS-485, shielded twisted pair.
- Call every serial instruction unconditionally every scan.
- Implement framing with an accumulator that handles partial and merged messages, with a maximum length and an idle timeout.
- Validate every message: length, structure, characters, checksum, range, and stability or status fields.
- Use a state machine with timeouts, bounded retries, and a latched communication fault.
- Allow only one outstanding request per port or bus, and flush stale receive data after errors.
- Handle decimal separators, signs, padding, and units explicitly during parsing.
- Keep counters and the last raw message for diagnostics, and expose them to the HMI.
- Test failures: cable pull, power cycle, noise, truncated messages, PLC STOP and restart.
- Do not rely on serial ASCII links for safety functions, and protect gateways and physical ports.

**Conclusion**

Serial ASCII device integration has no standard profile, so reliability comes from engineering discipline. Success depends on exact agreement of line settings and message format, correct electrical wiring, a stream parser that finds message boundaries and rejects bad data, and a state machine that supervises every exchange with timeouts and defined fault behavior. The vendor-specific parts are the serial instruction names and limits, while the underlying methods (framing, validation, timing, and fault handling) apply to Siemens, Rockwell, Beckhoff, Mitsubishi, Omron, and CODESYS controllers alike. Testing the device alone first and capturing raw bytes during commissioning resolves most integration problems.

**Related Topics**

- Modbus RTU master and slave implementation
- Socket programming with TCP and UDP for Ethernet-attached devices
- Serial device servers and Ethernet-to-serial gateways
- CRC-16 and LRC checksum algorithms
- IEC 61131-3 string handling and data conversion
- Barcode, RFID, and vision system integration
- Weighing system and scale indicator integration
- RS-485 network design, termination, and grounding
- Drive and instrument integration
- Device description files (GSD, GSDML, EDS, ESI)
- Protocol analyzers and serial line monitoring
- Custom protocol design for PLC applications