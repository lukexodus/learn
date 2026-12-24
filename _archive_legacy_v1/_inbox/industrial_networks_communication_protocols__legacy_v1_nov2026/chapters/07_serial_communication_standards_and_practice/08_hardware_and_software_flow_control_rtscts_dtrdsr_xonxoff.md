## Hardware and Software Flow Control: RTS/CTS, DTR/DSR, XON/XOFF

### Overview

Serial links such as RS-232, and the UART interfaces behind RS-422/RS-485 and USB-serial adapters, move characters at a fixed line rate. Nothing in the framing (start bit, data bits, optional parity, stop bits) tells the sender whether the receiver can still accept data. **Flow control** is the mechanism by which a receiver tells a transmitter to pause and resume, so the receiver's buffers do not overflow and no characters are lost.

Three classical mechanisms exist:

- **RTS/CTS**: hardware (out-of-band) handshake using two dedicated wires per direction.
- **DTR/DSR**: hardware (out-of-band) readiness handshake using a second wire pair.
- **XON/XOFF**: software (in-band) handshake using two reserved ASCII control characters on the data lines themselves.

This reference covers the signaling, wiring, buffer-sizing math, OS and firmware configuration, interoperability pitfalls, and troubleshooting for each, with a focus on industrial devices (PLCs, RTUs, serial device servers, printers, scanners, radio modems).

### Why Flow Control Is Needed

A UART receiver has finite buffering: a shift register, a small hardware FIFO (commonly 1 to 128 bytes), and a driver or firmware ring buffer. If characters arrive faster than software drains them, an **overrun error** occurs and data is lost. Typical causes:

- The consumer is slower than the line rate (slow CPU, busy RTOS task, flash write, printer mechanism).
- Interrupt or scheduling latency produces bursts of backlog.
- The sender transmits long bursts (file transfer, firmware image, label job) without per-message acknowledgment.
- A gateway or serial device server bridges a fast network (TCP) to a slow serial port.

**Character time** is the time to transmit one framed character:

$$T_{char} = \frac{N_{start} + N_{data} + N_{parity} + N_{stop}}{f_{baud}}$$

For 8N1 framing, $N = 10$ bits per character:

| Baud rate | $T_{char}$ (8N1) | Characters per second |
| --- | --- | --- |
| 9,600 | 1.042 ms | 960 |
| 19,200 | 520.8 µs | 1,920 |
| 115,200 | 86.8 µs | 11,520 |
| 921,600 | 10.85 µs | 92,160 |

Any flow-control scheme has a nonzero reaction time, so the receiver must request a pause **before** its buffer is full, while there is still room for the characters that will arrive during the reaction delay.

### RS-232 Signal Background

Flow control relies on RS-232 modem-control circuits. Terminology refresher:

- **DTE (Data Terminal Equipment)**: the terminal, PC, PLC, or controller end of a link.
- **DCE (Data Circuit-terminating Equipment)**: the modem or communications-equipment end.

| Signal | DB9 pin | DB25 pin | Direction (seen from DTE) | ITU-T V.24 circuit | Original meaning |
| --- | --- | --- | --- | --- | --- |
| TxD | 3 | 2 | Output | 103 | Transmitted data |
| RxD | 2 | 3 | Input | 104 | Received data |
| RTS | 7 | 4 | Output | 105 | Request to send |
| CTS | 8 | 5 | Input | 106 | Clear to send |
| DSR | 6 | 6 | Input | 107 | Data set ready |
| GND | 5 | 7 | n/a | 102 | Signal ground |
| DCD | 1 | 8 | Input | 109 | Data carrier detect |
| DTR | 4 | 20 | Output | 108/2 | Data terminal ready |
| RI | 9 | 22 | Input | 125 | Ring indicator |

**Voltage conventions (TIA/EIA-232, V.28):**

- Data lines: a **mark** (logic 1, idle) is a negative voltage of -3 V to -15 V. A **space** (logic 0) is a positive voltage of +3 V to +15 V.
- Control lines: **asserted (ON)** is a positive voltage of +3 V to +15 V. **Deasserted (OFF)** is a negative voltage of -3 V to -15 V.
- Receivers treat the region between -3 V and +3 V as undefined.
- At logic level (TTL/CMOS UART pins, before the RS-232 transceiver), the transceiver inverts, so UART pins named `RTS#` and `CTS#` are normally **active-low**: asserted means the pin is at 0 V.

An **unconnected** RS-232 control input typically resolves to the deasserted state because receivers have an internal pull-down (about 3 to 7 kΩ). A transmitter that waits on an unwired CTS therefore stalls indefinitely. This behavior is transceiver-dependent.

### Flow Control Taxonomy

```mermaid
flowchart TD
    FC["Serial Flow Control"] --> NONE["None: rely on rate margin and buffering"]
    FC --> HW["Hardware: out-of-band control lines"]
    FC --> SW["Software: in-band control characters"]
    HW --> RTSCTS["RTS/CTS: ready-to-receive handshake"]
    HW --> DTRDSR["DTR/DSR: device-ready handshake"]
    SW --> XONXOFF["XON/XOFF: DC1 0x11 resumes, DC3 0x13 pauses"]
    FC --> APP["Application-level: ACK/NAK, windowing, request-response"]
```

Application-level pacing (Modbus request-response, XMODEM ACK/NAK, SLIP/PPP windowing) is independent of link-level flow control and complements it.

### RTS/CTS Flow Control

#### Original Semantics versus Flow-Control Use

In the original RS-232 modem model, a DTE asserts **RTS** to ask the modem to prepare its transmitter (raise carrier, which was necessary on half-duplex and multipoint lines). The DCE asserts **CTS** after its carrier delay, and the DTE may then transmit.

Modern RTS/CTS flow control is a **de facto convention** that reinterprets the pair for full-duplex links:

- **RTS** (output) means "I am ready to receive data" (often called **RTR**, Ready To Receive).
- **CTS** (input) means "my peer permits me to transmit."

Each device continuously drives its own RTS to reflect free buffer space. The peer samples its CTS input and transmits only while it is asserted.

#### Operation

1. The receiver keeps RTS asserted while its receive buffer is below the **high watermark**.
2. When the fill level reaches the high watermark, the receiver deasserts RTS.
3. The sender sees CTS deassert and stops starting new characters. A character already in the shift register typically completes.
4. As the application drains the buffer to the **low watermark**, the receiver reasserts RTS and the sender resumes.

```mermaid
sequenceDiagram
    participant A as Sender DTE A
    participant B as Receiver DTE B
    Note over B: RX buffer below high watermark
    B->>A: RTS asserted (wired to A CTS)
    A->>B: Data characters
    Note over B: Fill reaches high watermark
    B->>A: RTS deasserted
    Note over A: CTS low, stops starting new characters
    A-->>B: In-flight character completes (plus any ungated TX FIFO bytes)
    Note over B: Application drains buffer to low watermark
    B->>A: RTS asserted
    A->>B: Data resumes
```

#### Wiring

For two DTEs (PC to PLC, controller to controller), the cable is a **null modem with handshake**: TxD crosses to RxD, **RTS crosses to CTS**, and DTR crosses to DSR. Ground is straight through. For DTE-to-DCE (PC to modem), the cable is straight through.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 430" width="720" height="430" role="img" aria-label="Null-modem wiring with full handshake (svg_diagram)" font-family="sans-serif" font-size="13">
<title>Null-Modem Wiring with Full Handshake (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="360" y="26" text-anchor="middle" font-size="15" font-weight="bold">Null-Modem Wiring with Full Handshake (svg_diagram)</text>
<text x="120" y="72" text-anchor="middle" font-weight="bold">DTE A (DB9)</text>
<text x="600" y="72" text-anchor="middle" font-weight="bold">DTE B (DB9)</text>
<text x="52" y="115">TxD (pin 3)</text>
<text x="52" y="155">RxD (pin 2)</text>
<text x="52" y="195">RTS (pin 7)</text>
<text x="52" y="235">CTS (pin 8)</text>
<text x="52" y="275">DTR (pin 4)</text>
<text x="52" y="315">DSR (pin 6)</text>
<text x="52" y="355">GND (pin 5)</text>
<text x="668" y="115" text-anchor="end">RxD (pin 2)</text>
<text x="668" y="155" text-anchor="end">TxD (pin 3)</text>
<text x="668" y="195" text-anchor="end">CTS (pin 8)</text>
<text x="668" y="235" text-anchor="end">RTS (pin 7)</text>
<text x="668" y="275" text-anchor="end">DSR (pin 6)</text>
<text x="668" y="315" text-anchor="end">DTR (pin 4)</text>
<text x="668" y="355" text-anchor="end">GND (pin 5)</text>
<text x="360" y="104" text-anchor="middle" font-size="11">Data: A TxD to B RxD</text>
<text x="360" y="144" text-anchor="middle" font-size="11">Data: B TxD to A RxD</text>
<text x="360" y="184" text-anchor="middle" font-size="11">A ready-to-receive (RTS) to B permission (CTS)</text>
<text x="360" y="224" text-anchor="middle" font-size="11">B ready-to-receive (RTS) to A permission (CTS)</text>
<text x="360" y="264" text-anchor="middle" font-size="11">A ready (DTR) to B sense (DSR)</text>
<text x="360" y="304" text-anchor="middle" font-size="11">B ready (DTR) to A sense (DSR)</text>
<text x="360" y="344" text-anchor="middle" font-size="11">Signal ground (straight through)</text>
<text x="360" y="412" text-anchor="middle" font-size="12">Pins shown for DB9 DTE connectors. Optionally strap DTR to DCD locally at each end.</text>
</g>
<g stroke="currentColor" fill="none" stroke-width="1.5">
<rect x="40" y="46" width="160" height="340" rx="8" stroke-width="2" />
<rect x="520" y="46" width="160" height="340" rx="8" stroke-width="2" />
<line x1="200" y1="110" x2="520" y2="110" marker-end="url(#arrowNM)" />
<line x1="520" y1="150" x2="200" y2="150" marker-end="url(#arrowNM)" />
<line x1="200" y1="190" x2="520" y2="190" marker-end="url(#arrowNM)" />
<line x1="520" y1="230" x2="200" y2="230" marker-end="url(#arrowNM)" />
<line x1="200" y1="270" x2="520" y2="270" marker-end="url(#arrowNM)" />
<line x1="520" y1="310" x2="200" y2="310" marker-end="url(#arrowNM)" />
<line x1="200" y1="350" x2="520" y2="350" />
</g>
</svg>

#### In-Flight Characters and Reaction Latency

RTS/CTS is not instantaneous. After the receiver deasserts RTS, additional characters may still arrive:

- One character may already be in the sender's shift register.
- If the sender's UART gates only the **shift-register load** on CTS, up to one character follows. If the **driver** checks CTS only when it fills a TX FIFO (for example a 16-byte FIFO) and the FIFO itself is not gated, up to a full FIFO of characters can still be sent.
- USB-serial adapters add their own buffering and latency. The FIFO and USB packetization can add many characters of in-flight data, and the adapter's CTS gating point varies by chip and driver.

#### Auto Flow Control in UART Hardware

Many UARTs implement RTS/CTS in silicon, with no software involvement per character:

| Platform | Mechanism |
| --- | --- |
| 16C650/16750/16C950-class UARTs | Auto-flow control enable bit (AFE) in the modem control register. The standard 16550A has no auto-flow control. |
| STM32 USART | `RTSE`/`CTSE` bits (HAL: `UART_HWCONTROL_RTS_CTS`) |
| ESP32 UART | `uart_set_hw_flow_ctrl()` with an RX FIFO threshold |
| Linux | `CRTSCTS` in `c_cflag`; the serial core's throttle handler drops RTS when the tty buffer fills |
| Windows | `fRtsControl = RTS_CONTROL_HANDSHAKE`, `fOutxCtsFlow = TRUE` in the DCB |

Exact gating points, such as whether a frame in progress completes and at what FIFO level RTS drops, are family-specific. Verify against the device reference manual.

#### RTS for RS-485 Driver Enable

RS-485 is a half-duplex differential bus with no handshake lines. Many RS-232/USB-to-RS-485 converters and UART drivers therefore reuse **RTS as the driver-enable (DE) control**: RTS is asserted during transmission and released afterward so the node can receive. This is **direction control, not flow control**. Linux exposes it through the RS-485 ioctl interface (`TIOCSRS485`), and Windows through `RTS_CONTROL_TOGGLE`. Do not enable RTS/CTS flow control on a port whose RTS pin is used for DE.

**Key Points**

- RTS/CTS reacts within roughly one character time on hardware-gated UARTs, which makes it the preferred scheme above about 38.4 kbaud.
- It is binary-transparent because no data values are reserved.
- It needs at least 5 wires (TxD, RxD, RTS, CTS, GND) and both ends configured consistently.
- Cabling mistakes (RTS/CTS not crossed, or CTS unconnected) cause total transmit stalls.

### DTR/DSR Flow Control

#### Semantics

- **DTR** (output from DTE): the DTE is powered and ready to communicate.
- **DSR** (input to DTE): the DCE or peer device is powered, connected, and ready.

For a modem, DSR means "modem on and in data mode," and dropping DTR commands the modem to hang up (depending on its `&D` setting). For flow control, certain peripherals reuse the pair as a **buffer-ready handshake**: the device asserts a line while it can accept data and deasserts it when its buffer is nearly full. This was common with serial printers, plotters, and some label printers, often as a **busy/ready line on DTR (DB25 pin 20)** wired to the host's DSR or CTS input.

Because this use is convention-driven, there is no universal definition. Always check the peripheral's manual to learn which pin carries the ready signal and its polarity.

#### Operation

1. The receiver keeps DTR asserted while it can accept data.
2. When its buffer reaches the high watermark, it deasserts DTR.
3. The transmitter, configured for DSR-based output flow control, monitors DSR and stops sending while it is deasserted.
4. Reassertion resumes the transfer.

In a null-modem connection, DTR on one side is wired to DSR on the other (and often also to DCD), as shown in the wiring diagram.

#### OS Support Differences

| OS | DTR/DSR flow control support |
| --- | --- |
| Windows | `fOutxDsrFlow` (honor DSR on output), `fDtrControl = DTR_CONTROL_HANDSHAKE` (driver manages DTR from input buffer fill), plus `fDsrSensitivity` (discard received bytes while DSR is low) |
| BSD/macOS | termios extensions `CDTR_IFLOW` and `CDSR_OFLOW`; whether the serial driver honors them is driver-dependent |
| Linux | No standard termios flag. Implement in user space by polling or waiting on modem-line state with `TIOCMGET`/`TIOCMIWAIT` and gating writes |
| pyserial | `dsrdtr=True`; on POSIX platforms kernel-level DTR/DSR handshaking is generally not available, so verify behavior for your library and OS version |

User-space gating is coarse. Once bytes are handed to the kernel TX buffer and UART FIFO, they are sent regardless of DSR, so the peer needs headroom for those bytes.

**Key Points**

- DTR/DSR is a readiness signal, and its use as buffer-level flow control depends on the peripheral.
- Dropping DTR can have side effects, for example modem hang-up, device reset, or session teardown. Many operating systems also toggle DTR/RTS when a port is opened, which can reset devices wired to those lines.
- Prefer RTS/CTS where both ends support it.

### XON/XOFF Flow Control

#### Control Characters

XON/XOFF is **in-band** flow control: the receiver sends special characters over its normal transmit line.

| Name | ASCII | Hex | Keyboard | Meaning |
| --- | --- | --- | --- | --- |
| XON (DC1) | 17 | 0x11 | Ctrl-Q | Transmit on, resume sending |
| XOFF (DC3) | 19 | 0x13 | Ctrl-S | Transmit off, pause sending |

The sender, upon receiving XOFF, stops transmitting data. Upon receiving XON, it resumes. These characters are consumed by the flow-control layer and not delivered to the application.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: Data stream
    Note over R: Fill reaches high watermark
    R->>S: XOFF (0x13) on receiver TxD
    Note over S: Detects XOFF in RX path and pauses TX
    S-->>R: In-flight characters (headroom absorbs them)
    Note over R: Application drains buffer to low watermark
    R->>S: XON (0x11)
    Note over S: Detects XON and resumes TX
    S->>R: Data resumes
```

#### Watermarks and Hysteresis

Using separate high and low watermarks (hysteresis) prevents rapid XOFF/XON chatter. A typical starting point is XOFF at 50 to 75 percent fill and XON at 12 to 25 percent fill. The remaining space above the high watermark is the **headroom reserve** for characters still in flight.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" role="img" aria-label="Receive buffer watermarks and headroom (svg_diagram)" font-family="sans-serif" font-size="13">
<title>Receive Buffer Watermarks and Headroom (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="360" y="26" text-anchor="middle" font-size="15" font-weight="bold">Receive Buffer Watermarks and Headroom (svg_diagram)</text>
<text x="60" y="68" text-anchor="start" font-size="11">0 bytes (empty)</text>
<text x="660" y="68" text-anchor="end" font-size="11">R bytes (full)</text>
<text x="135" y="110" text-anchor="middle">Drain zone</text>
<text x="360" y="110" text-anchor="middle">Hysteresis band</text>
<text x="585" y="110" text-anchor="middle">Headroom reserve</text>
<text x="210" y="160" text-anchor="middle">L: low watermark</text>
<text x="210" y="176" text-anchor="middle" font-size="11">assert RTS / send XON</text>
<text x="510" y="160" text-anchor="middle">H: high watermark</text>
<text x="510" y="176" text-anchor="middle" font-size="11">deassert RTS / send XOFF</text>
<text x="660" y="222" text-anchor="end" font-size="12">Headroom must cover in-flight characters</text>
<text x="60" y="246" text-anchor="start" font-size="11">Fill level increases from left to right.</text>
</g>
<g stroke="currentColor" fill="none" stroke-width="1.5">
<rect x="60" y="80" width="150" height="50" fill="currentColor" fill-opacity="0.08" />
<rect x="210" y="80" width="300" height="50" fill="currentColor" fill-opacity="0.18" />
<rect x="510" y="80" width="150" height="50" fill="currentColor" fill-opacity="0.40" />
<line x1="210" y1="72" x2="210" y2="140" stroke-width="2" />
<line x1="510" y1="72" x2="510" y2="140" stroke-width="2" />
<line x1="510" y1="198" x2="660" y2="198" marker-start="url(#arrowWM)" marker-end="url(#arrowWM)" />
</g>
</svg>

#### Advantages

- Needs only three wires (TxD, RxD, GND), so it works on minimal cabling, modems, and radio links with no control lines.
- No dependency on correct RTS/CTS wiring.

#### Limitations

- **Not binary-transparent.** The bytes 0x11 and 0x13 appear in arbitrary binary data (firmware images, compressed or encrypted payloads, raw sensor frames) and would be misinterpreted as flow commands.
- **Higher latency.** XOFF is queued behind whatever the receiver is transmitting, must be received, parsed, and acted on by the sender's software or driver, and only then stops data. Headroom must be larger than for hardware handshaking.
- **Needs a working reverse channel.** Both directions must be full-duplex and unconstrained, and the receiver must be able to transmit even while its own TX path is busy or blocked.
- **Fragile under noise.** A corrupted or lost XON leaves the sender paused indefinitely (a deadlock), and a corrupted data byte that resembles XOFF causes a spurious pause.
- **Intermediate devices.** Modems with compression, terminal servers, or protocol converters that process control characters can swallow or generate XON/XOFF unpredictably.

#### Techniques for Binary Data

1. **Escape the control bytes.** Reserve an escape byte (for example 0x7D in HDLC-style framing, or a custom DLE) and transmit 0x11 and 0x13 as an escape followed by the byte XOR-ed with 0x20 (or equivalent). ZMODEM uses control-character escaping so it can cross XON/XOFF-controlled links.
2. **Encode the payload** as Base64 or hex so that only printable ASCII travels on the wire, at a cost of 33 percent (Base64) or 100 percent (hex) overhead.
3. **Switch to hardware flow control** for binary transfers whenever the cabling allows it.

#### Recovery Strategies

- **Resend XON periodically.** While the receiver is below the low watermark after having sent XOFF, retransmit XON at a fixed interval (for example every 100 to 500 ms, or after a configurable idle time).
- **Sender-side resume timeout.** If no XON arrives within a configured time, the sender resumes on its own. This sacrifices strict safety but avoids permanent stalls.
- **POSIX `IXANY`.** Any received character restarts output after XOFF. This is mostly meant for interactive terminals and is rarely appropriate for machine links.

**Key Points**

- XOFF must be sent early enough that the headroom covers all characters in flight, including those queued in the sender's FIFO.
- Use priority insertion for XON/XOFF in the transmit path. The Linux serial core, for example, has a dedicated `x_char` slot that is sent ahead of queued data.
- Never enable XON/XOFF on a link carrying unescaped binary data.

### Buffer Sizing and Throughput Math

#### Required Headroom

The minimum headroom (free space above the high watermark) is:

$$N_{headroom} \ge \left\lceil \frac{t_{react} + t_{wire}}{T_{char}} \right\rceil + N_{txFIFO} + 1$$

where:

- $t_{react}$ is the delay from the watermark crossing until the stop request is actually issued (interrupt latency, task scheduling, queueing behind other TX data).
- $t_{wire}$ is the delay for the request to reach and be acted on by the sender. For XON/XOFF this includes one $T_{char}$ for the XOFF itself plus the sender's software reaction time. For hardware lines it is the propagation and UART gating delay (usually below one character time).
- $N_{txFIFO}$ is the number of characters already committed to the sender's transmit FIFO that are not gated by the flow-control signal.
- The $+1$ accounts for the character already in the shift register.

**Example: RTS/CTS at 115,200 baud, 8N1.** Receiver interrupt latency is 500 µs, $t_{wire}$ is negligible, and the sender has an ungated 16-byte TX FIFO.

$$N_{headroom} \ge \left\lceil \frac{500\ \mu s}{86.8\ \mu s} \right\rceil + 16 + 1 = 6 + 16 + 1 = 23\ \text{characters}$$

**Example: XON/XOFF at 115,200 baud, 8N1.** Receiver latency is 500 µs, XOFF transmission takes 86.8 µs, sender reaction is 1 ms, and the sender has a 16-byte ungated FIFO.

$$N_{headroom} \ge \left\lceil \frac{500 + 86.8 + 1000}{86.8} \right\rceil + 16 + 1 = 19 + 16 + 1 = 36\ \text{characters}$$

**Example: check an existing design.** A 256-byte ring buffer (usable 255) with a high watermark at 192 leaves 63 characters of headroom. At 115,200 baud this tolerates $63 \times 86.8\ \mu s \approx 5.5$ ms of total reaction time. At 921,600 baud the same headroom tolerates only $63 \times 10.85\ \mu s \approx 0.68$ ms, so the same firmware may be safe at one baud rate and lossy at another.

#### Throughput Under Flow Control

If the line character rate is $r_{line} = f_{baud} / N$ and the consumer drains at $r_c < r_{line}$, then the average throughput converges to $r_c$, and the fraction of time the transmitter is enabled is:

$$D = \frac{r_c}{r_{line}}$$

For 115,200 baud 8N1, $r_{line} = 11{,}520$ char/s. With $r_c = 4{,}800$ char/s, $D = 4800/11520 \approx 0.417$.

With watermarks $H$ and $L$ (ignoring headroom effects), one pause/resume cycle takes:

$$T_{cycle} = \frac{H - L}{r_{line} - r_c} + \frac{H - L}{r_c}$$

For $H - L = 128$: $\frac{128}{6720} + \frac{128}{4800} \approx 19.0\ \text{ms} + 26.7\ \text{ms} \approx 45.7\ \text{ms}$, or about 22 pause/resume events per second. With XON/XOFF this costs two control characters per cycle. With hardware handshaking, it is two edges on the control line.

### Comparison of Methods

| Aspect | RTS/CTS | DTR/DSR | XON/XOFF |
| --- | --- | --- | --- |
| Signaling | Out-of-band (dedicated wires) | Out-of-band (dedicated wires) | In-band (0x11 / 0x13 on data lines) |
| Minimum wiring | TxD, RxD, RTS, CTS, GND | TxD, RxD, DTR, DSR, GND | TxD, RxD, GND |
| Reaction latency | Very low (hardware-gated) | Low, but often software-polled | Higher (character time plus software) |
| Binary-transparent | Yes | Yes | No (needs escaping or encoding) |
| Standard OS support | Broad (Linux `CRTSCTS`, Windows DCB, BSD) | Windows DCB, BSD/macOS flags; not standard in Linux termios | Broad (`IXON`/`IXOFF`, DCB `fOutX`/`fInX`) |
| High baud rates | Well suited | Possible if hardware-gated | Marginal without large headroom |
| Failure modes | Miswired or unconnected CTS stalls TX | Same, plus modem-hangup side effects | Lost XON deadlock, data bytes mistaken for control |
| Typical use | Industrial serial links, modems, GPS, PLC upload, USB-serial | Printers, plotters, legacy peripherals | Terminals, 3-wire links, text-oriented devices |

### Cable Reference

| Cable | Connections | Flow control supported |
| --- | --- | --- |
| 3-wire null modem | TxD to RxD, RxD to TxD, GND to GND | XON/XOFF only |
| Null modem with loopback handshake | Above, plus RTS to CTS and DTR to DSR/DCD strapped locally at each end | Software only, but satisfies devices that require CTS/DSR/DCD to be asserted |
| Full-handshake null modem | Crossed TxD/RxD, RTS/CTS, DTR/DSR, GND (shown in the wiring diagram) | RTS/CTS, DTR/DSR, XON/XOFF |
| Straight-through (DTE to DCE) | Pin-for-pin | Depends on the DCE; RTS/CTS and DTR/DSR operate as defined by the device |
| Local RTS-to-CTS jumper | Short RTS to CTS at one connector | Forces CTS asserted whenever RTS is asserted, effectively disabling gating (a workaround for stalls) |

### Configuration Examples

#### Linux Shell

**Example**

```bash
# Enable RTS/CTS only
stty -F /dev/ttyUSB0 115200 cs8 -parenb -cstopb crtscts -ixon -ixoff

# Enable XON/XOFF only
stty -F /dev/ttyUSB0 115200 cs8 -parenb -cstopb -crtscts ixon ixoff -ixany

# Display current settings
stty -F /dev/ttyUSB0 -a
```

**Output** (representative; exact fields vary by system and `stty` version)



```
speed 115200 baud; rows 0; columns 0; line = 0;
intr = ^C; quit = ^\; erase = ^?; kill = ^U; eof = ^D; start = ^Q; stop = ^S; ...
-parenb -parodd -cmspar cs8 hupcl -cstopb cread clocal crtscts
-ignbrk -brkint -ignpar -parmrk -inpck -istrip -inlcr -igncr -icrnl ixon ixoff -ixany ...
```

#### Linux C (termios and Modem Lines)

Behavior of flow-control flags depends on the UART driver and kernel version. After `tcsetattr`, read the settings back, because `tcsetattr` reports success if **any** requested change was applied.

**Example**

```c
#define _DEFAULT_SOURCE            /* exposes CRTSCTS in glibc */
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <termios.h>
#include <unistd.h>

int open_serial(const char *dev, speed_t baud, int use_rtscts, int use_xonxoff)
{
    int fd = open(dev, O_RDWR | O_NOCTTY);
    if (fd < 0) { perror("open"); return -1; }

    struct termios tio;
    if (tcgetattr(fd, &tio) < 0) { perror("tcgetattr"); close(fd); return -1; }

    cfmakeraw(&tio);                       /* 8-bit, no parity, no output processing */
    cfsetispeed(&tio, baud);
    cfsetospeed(&tio, baud);
    tio.c_cflag |= (CLOCAL | CREAD);       /* ignore DCD, enable receiver */
    tio.c_cflag &= ~CSTOPB;                /* 1 stop bit */

    tio.c_cflag &= ~CRTSCTS;               /* start from a known state */
    tio.c_iflag &= ~(IXON | IXOFF | IXANY);

    if (use_rtscts)
        tio.c_cflag |= CRTSCTS;            /* hardware RTS/CTS */

    if (use_xonxoff) {
        tio.c_iflag |= (IXON | IXOFF);     /* IXON: honor peer XOFF; IXOFF: send XOFF/XON */
        tio.c_cc[VSTART] = 0x11;           /* XON  (DC1) */
        tio.c_cc[VSTOP]  = 0x13;           /* XOFF (DC3) */
    }

    tio.c_cc[VMIN]  = 1;
    tio.c_cc[VTIME] = 0;

    if (tcsetattr(fd, TCSANOW, &tio) < 0) { perror("tcsetattr"); close(fd); return -1; }

    /* Verify that the driver accepted the flow-control settings. */
    struct termios chk;
    tcgetattr(fd, &chk);
    if (use_rtscts && !(chk.c_cflag & CRTSCTS))
        fprintf(stderr, "warning: driver did not enable CRTSCTS\n");
    return fd;
}

/* Read modem-control lines. */
void print_lines(int fd)
{
    int st;
    if (ioctl(fd, TIOCMGET, &st) == 0)
        printf("CTS=%d DSR=%d DCD=%d RI=%d RTS=%d DTR=%d\n",
               !!(st & TIOCM_CTS), !!(st & TIOCM_DSR), !!(st & TIOCM_CAR),
               !!(st & TIOCM_RNG), !!(st & TIOCM_RTS), !!(st & TIOCM_DTR));
}

/* DTR/DSR user-space gating (coarse: gated per chunk, not per character). */
ssize_t write_gated_by_dsr(int fd, const unsigned char *buf, size_t len, int timeout_ms)
{
    const size_t CHUNK = 16;               /* peer must absorb at least this much after DSR drops */
    size_t sent = 0;
    int waited = 0;

    while (sent < len) {
        int st;
        if (ioctl(fd, TIOCMGET, &st) < 0) return -1;

        if (!(st & TIOCM_DSR)) {           /* peer not ready */
            if (waited >= timeout_ms) { errno = ETIMEDOUT; return -1; }
            usleep(1000);
            waited++;
            continue;
        }
        waited = 0;

        size_t n = (len - sent < CHUNK) ? (len - sent) : CHUNK;
        ssize_t w = write(fd, buf + sent, n);
        if (w < 0) return -1;
        sent += (size_t)w;
    }
    return (ssize_t)sent;
}
```

#### Python (pyserial)

Always set a write timeout. Without one, a `write()` blocks forever if the peer never asserts CTS.

**Example**

```python
import serial

ser = serial.Serial(
    port="/dev/ttyUSB0",
    baudrate=115200,
    bytesize=serial.EIGHTBITS,
    parity=serial.PARITY_NONE,
    stopbits=serial.STOPBITS_ONE,
    timeout=1.0,          # read timeout
    write_timeout=5.0,    # prevents indefinite blocking when flow-controlled
    rtscts=True,          # hardware RTS/CTS
    dsrdtr=False,         # hardware DTR/DSR (platform support varies)
    xonxoff=False,        # software XON/XOFF
)

try:
    ser.write(b"A" * 4096)
except serial.SerialTimeoutException:
    print("Write timed out: peer not asserting CTS or XON never received")
    print(f"CTS={ser.cts} DSR={ser.dsr} RI={ser.ri} CD={ser.cd}")

ser.dtr = True            # manual control of DTR
ser.close()
```

#### Windows (Win32 DCB)

With `RTS_CONTROL_HANDSHAKE`, the Windows serial driver raises RTS while the input buffer is less than about half full and lowers it when it is more than about three-quarters full (per Microsoft's DCB documentation). Thresholds depend on the buffer size set with `SetupComm`.

**Example**

```c
#include <windows.h>

BOOL configure_port(HANDLE h, int mode /* 0=RTS/CTS, 1=DTR/DSR, 2=XON/XOFF */)
{
    DCB dcb = {0};
    dcb.DCBlength = sizeof(dcb);
    if (!SetupComm(h, 4096, 4096)) return FALSE;      /* input/output buffer sizes */
    if (!GetCommState(h, &dcb))    return FALSE;

    dcb.BaudRate = CBR_115200;
    dcb.ByteSize = 8;
    dcb.Parity   = NOPARITY;
    dcb.StopBits = ONESTOPBIT;
    dcb.fBinary  = TRUE;

    /* Start from a clean state. */
    dcb.fOutxCtsFlow = FALSE;  dcb.fRtsControl = RTS_CONTROL_ENABLE;
    dcb.fOutxDsrFlow = FALSE;  dcb.fDtrControl = DTR_CONTROL_ENABLE;
    dcb.fDsrSensitivity = FALSE;
    dcb.fOutX = FALSE;         dcb.fInX = FALSE;

    switch (mode) {
    case 0:  /* RTS/CTS */
        dcb.fOutxCtsFlow = TRUE;
        dcb.fRtsControl  = RTS_CONTROL_HANDSHAKE;
        break;
    case 1:  /* DTR/DSR */
        dcb.fOutxDsrFlow = TRUE;
        dcb.fDtrControl  = DTR_CONTROL_HANDSHAKE;
        break;
    case 2:  /* XON/XOFF */
        dcb.fOutX = TRUE;           /* stop sending on received XOFF */
        dcb.fInX  = TRUE;           /* send XOFF/XON based on input buffer fill */
        dcb.XonChar  = 0x11;
        dcb.XoffChar = 0x13;
        dcb.XonLim   = 512;         /* semantics per MS docs: buffered-byte threshold for XON */
        dcb.XoffLim  = 512;         /* free-space threshold used for XOFF */
        break;
    }
    return SetCommState(h, &dcb);
}
```

#### STM32 HAL and ESP-IDF

**Example (STM32 HAL)**

```c
UART_HandleTypeDef huart2;

void MX_USART2_UART_Init(void)
{
    huart2.Instance          = USART2;
    huart2.Init.BaudRate     = 115200;
    huart2.Init.WordLength   = UART_WORDLENGTH_8B;
    huart2.Init.StopBits     = UART_STOPBITS_1;
    huart2.Init.Parity       = UART_PARITY_NONE;
    huart2.Init.Mode         = UART_MODE_TX_RX;
    huart2.Init.HwFlowCtl    = UART_HWCONTROL_RTS_CTS;   /* enables RTSE and CTSE */
    huart2.Init.OverSampling = UART_OVERSAMPLING_16;
    if (HAL_UART_Init(&huart2) != HAL_OK) { Error_Handler(); }
    /* USART2_RTS and USART2_CTS pins must also be configured as alternate functions. */
}
```

**Example (ESP-IDF)**

```c
uart_config_t cfg = {
    .baud_rate           = 115200,
    .data_bits           = UART_DATA_8_BITS,
    .parity              = UART_PARITY_DISABLE,
    .stop_bits           = UART_STOP_BITS_1,
    .flow_ctrl           = UART_HW_FLOWCTRL_CTS_RTS,
    .rx_flow_ctrl_thresh = 122,        /* RTS deasserts at this RX FIFO fill (FIFO is 128 bytes) */
    .source_clk          = UART_SCLK_DEFAULT,
};
ESP_ERROR_CHECK(uart_param_config(UART_NUM_1, &cfg));
ESP_ERROR_CHECK(uart_set_pin(UART_NUM_1, TX_PIN, RX_PIN, RTS_PIN, CTS_PIN));
ESP_ERROR_CHECK(uart_driver_install(UART_NUM_1, 2048, 2048, 0, NULL, 0));
```

On STM32, RTS is deasserted when the receiver has data it has not yet moved out of the data register, and CTS is checked before a new frame starts. This works at single-character granularity unless DMA is used. Exact behavior varies by family, so consult the reference manual.

#### Bare-Metal XON/XOFF

This is a minimal firmware implementation of both roles: a receiver that issues XOFF/XON from watermarks, and a transmitter that obeys the peer's XOFF/XON. `uart_send_priority()`, `uart_tx_kick()`, and the `USART_*` macros are platform-specific placeholders.

**Example**

```c
#include <stdint.h>
#include <stdbool.h>

#define XON      0x11u
#define XOFF     0x13u
#define RX_SZ    256u              /* power of two */
#define RX_MASK  (RX_SZ - 1u)
#define HI_WM    192u              /* send XOFF at or above this fill */
#define LO_WM    64u               /* send XON at or below this fill */

static volatile uint8_t  rx_buf[RX_SZ];
static volatile uint16_t rx_head, rx_tail;
static volatile bool     xoff_sent;      /* we have asked the peer to pause */
static volatile bool     peer_paused;    /* the peer has asked us to pause */
static volatile uint32_t rx_overrun;

static inline uint16_t rx_fill(void) { return (uint16_t)((rx_head - rx_tail) & RX_MASK); }

extern void uart_send_priority(uint8_t c);  /* inserts ahead of queued TX data */
extern void uart_tx_kick(void);             /* re-enable TX interrupt if data pending */

void USART_IRQHandler(void)
{
    if (USART_RXNE()) {
        uint8_t c = USART_READ();

        if (c == XOFF)      { peer_paused = true; }           /* consume flow chars */
        else if (c == XON)  { peer_paused = false; uart_tx_kick(); }
        else {
            uint16_t next = (uint16_t)((rx_head + 1u) & RX_MASK);
            if (next != rx_tail) { rx_buf[rx_head] = c; rx_head = next; }
            else                 { rx_overrun++; }

            if (!xoff_sent && rx_fill() >= HI_WM) {
                xoff_sent = true;
                uart_send_priority(XOFF);
            }
        }
    }
    /* TX path (not shown) must check peer_paused before starting each character. */
}

int uart_getc(void)                  /* called from application context */
{
    int ch = -1;
    __disable_irq();
    if (rx_head != rx_tail) {
        ch = rx_buf[rx_tail];
        rx_tail = (uint16_t)((rx_tail + 1u) & RX_MASK);
        if (xoff_sent && rx_fill() <= LO_WM) {
            xoff_sent = false;
            uart_send_priority(XON);
        }
    }
    __enable_irq();
    return ch;
}
```

A hardware-handshake variant replaces `uart_send_priority(XOFF/XON)` with driving the RTS GPIO (remembering active-low polarity at logic level) to the deasserted or asserted state. A robust implementation also adds a timer that retransmits XON periodically while `xoff_sent` is false and the buffer is at or below the low watermark, to recover from a lost XON.

### Serial Device Servers and Network Bridges

Industrial serial device servers (terminal servers, "serial-to-Ethernet" gateways) expose per-port flow-control settings, typically **None**, **RTS/CTS**, **DTR/DSR**, and **XON/XOFF**. These govern only the **serial side** of the gateway. The network side relies on TCP's own window-based back-pressure, so a slow serial device still causes the gateway to buffer data and eventually to stop reading from the TCP socket.

**RFC 2217** (Telnet COM Port Control Option) lets a remote client configure the serial port settings of a server, including flow control mode, DTR/RTS state, and modem-line notifications (for example CTS/DSR changes via `NOTIFY-MODEMSTATE`), plus explicit flow-control suspend and resume commands. Mismatched configuration between the virtual COM port driver and the device server is a frequent cause of stalls.

Typical guidance:

- Match flow control settings on the device server port to the attached device, not to the network client.
- Size the gateway's per-port buffer for the worst-case burst plus the network round-trip latency, because the network-side reaction to back-pressure is slower than a direct serial link.
- Avoid XON/XOFF through virtual COM ports with binary protocols, since the extra network latency makes the headroom requirements much larger.

### Troubleshooting

| Symptom | Likely cause | Diagnostic or remedy |
| --- | --- | --- |
| Transmission hangs at the first byte | Peer never asserts CTS or DSR: RTS/CTS not crossed, CTS unconnected, wrong cable type | Read CTS/DSR state (`TIOCMGET`, `ser.cts`); measure the pin voltage; temporarily strap RTS to CTS |
| Data lost despite hardware flow control | Enabled on only one side, USB-serial adapter FIFO not gated, high watermark too high, application-level buffer overrun | Enable on both ends; reduce the RX threshold; increase buffers; check adapter and driver documentation |
| Corrupt or missing bytes 0x11 / 0x13 in a binary transfer | XON/XOFF consuming data bytes | Disable XON/XOFF, escape the bytes, or use hardware flow control |
| Terminal freezes | A Ctrl-S (XOFF) was sent or echoed | Send Ctrl-Q, or run `stty -ixon` |
| Transfer stalls permanently after line noise | XON lost with XON/XOFF | Add periodic XON resend and a sender-side resume timeout |
| Intermittent loss only at high baud rates | Reaction latency exceeds headroom | Recompute $N_{headroom}$; lower the watermark or increase buffer size |
| RTS toggles unexpectedly | RTS reused for RS-485 DE control by the converter or driver | Disable RTS/CTS flow control on that port; use auto-direction hardware |
| Device resets when the port opens | OS asserts DTR/RTS at open and the device uses DTR as a reset | Adjust driver or port-open behavior; add hardware isolation; configure the device's DTR handling |
| Peer sees "always paused" with TTL-level signals | Active-low inversion or missing RS-232 transceiver | Check polarity at the UART pin versus the connector |

### Best Practices

- Prefer **RTS/CTS** for any link above 19.2 kbaud or carrying binary data, provided both devices and the cable support it.
- Configure **both ends** identically and document the flow-control mode in the device configuration records.
- Compute headroom for the **worst-case** baud rate and reaction latency, then add a safety margin, rather than testing on a lightly loaded bench only.
- Use hysteresis (separate low and high watermarks) to avoid rapid toggling.
- Give XON/XOFF control characters **priority** in the transmit path and add periodic XON resend plus a timeout.
- Set **write timeouts** in host software so a missing handshake produces an error instead of an infinite block.
- Account for USB-serial adapter buffering and driver latency, and test the specific adapter model in use.
- Keep application-level framing and acknowledgment (for example Modbus request-response, length-prefixed frames with CRC) as the end-to-end integrity layer, because flow control only prevents overrun and does not detect corrupted data.

**Conclusion**

Flow control keeps a fast sender from overrunning a slower receiver on serial links that carry no built-in acknowledgment. RTS/CTS provides fast, binary-transparent, hardware-gated pacing and is the preferred choice when five wires are available. DTR/DSR is a related readiness signaling pair that is peripheral-specific and less uniformly supported by operating systems. XON/XOFF needs only three wires but trades away binary transparency and reaction speed, so it needs larger buffer headroom and recovery logic. Correct operation depends on matching configuration at both ends, correct cabling, and headroom sized from the character time, interrupt latency, and FIFO depth of the actual devices.

**Related Topics**

- RS-232 electrical characteristics and line drivers/receivers (MAX232-class transceivers)
- RS-422 and RS-485 multidrop networking and driver-enable direction control
- UART frame format, baud-rate error tolerance, and FIFO/DMA receive design
- Null-modem and loopback test cables, break-out boxes, and line-state diagnostics
- Modbus RTU framing, 3.5-character silent interval, and request-response pacing
- XMODEM, YMODEM, and ZMODEM serial file-transfer protocols and escaping
- USB-to-serial bridge chips (FTDI, CP210x, CH340): latency timers and flow-control behavior
- Serial device servers, virtual COM ports, and RFC 2217
- Modem control commands (`&D`, `&K`) and Hayes AT command flow-control settings
- Linux tty layer internals: throttling, `x_char`, and the line discipline buffers