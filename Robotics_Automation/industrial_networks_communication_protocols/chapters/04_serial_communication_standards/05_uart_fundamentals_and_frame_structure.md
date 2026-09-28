## UART Fundamentals and Frame Structure

### Overview

A Universal Asynchronous Receiver/Transmitter (UART) is the hardware building block responsible for converting parallel data (as held in a microcontroller or processor's internal registers) into a serial bit stream for transmission, and performing the reverse conversion on reception — all without a shared clock signal between transmitter and receiver. UART is not itself a communication standard defining electrical voltage levels; rather, it defines the **framing and timing logic** that electrical-layer standards such as RS-232, RS-422, and RS-485 all build upon. Understanding UART framing is therefore foundational to every asynchronous serial standard covered elsewhere in this chapter, since the physical transceiver (RS-232, RS-422, RS-485) simply translates the UART's logic-level bit stream into the appropriate electrical signaling scheme.

### Asynchronous Operation Principle

**Key Points**

Unlike synchronous serial protocols (e.g., SPI) that transmit a dedicated clock signal alongside data, UART communication relies on both endpoints being pre-configured to an agreed-upon baud rate (bit rate) and character format, and the receiver recovering timing internally using the frame's start bit as a synchronization reference for each individual character. This eliminates the need for a clock wire, at the cost of requiring the receiver's internal clock to remain sufficiently accurate for the duration of a single character frame — a tradeoff that works reliably because each frame is short (typically under a few hundred microseconds at common baud rates), limiting the accumulated clock drift within any single frame.

### UART Frame Structure

**Key Points**

A UART frame is built from the following fields, transmitted least-significant-bit (LSB) first:

1. **Idle state**: The line rests in the "mark" (logic 1) condition between frames.
2. **Start bit**: Exactly 1 bit, always a transition to "space" (logic 0), signaling frame start and providing the timing reference the receiver uses to align its internal bit-sampling clock.
3. **Data bits**: Commonly 5, 6, 7, or 8 bits (8 is by far the most common in modern systems), transmitted LSB first.
4. **Parity bit (optional)**: A single bit providing basic single-bit error detection, computed as one of:
   - **None**: No parity bit is sent (most common in modern systems, where higher-layer protocols often provide their own error checking such as CRC).
   - **Even**: Parity bit set so the total number of 1 bits (data + parity) is even.
   - **Odd**: Parity bit set so the total number of 1 bits is odd.
   - **Mark**: Parity bit always fixed at logic 1, regardless of data content.
   - **Space**: Parity bit always fixed at logic 0, regardless of data content.
5. **Stop bit(s)**: 1, 1.5, or 2 bits, always returning the line to "mark" (logic 1), providing a guaranteed minimum idle period before the next frame's start bit can be recognized.

### Illustration: UART Frame Timing Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220">
\<style\>
.wire { stroke: #1a5fb4; stroke-width: 2; fill: none; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
.grid { stroke: #ccc; stroke-width: 1; stroke-dasharray: 2,2; }
\</style\>
<text x="20" y="25" class="title">UART Frame: 8N1 Transmitting 0x41 'A' (svg_diagram)</text>
<line x1="30" y1="100" x2="670" y2="100" class="grid" />
<path d="M30,60 L70,60 L70,140 L110,140 L110,60 L150,60 L150,140 L190,140 L190,140 L230,140 L230,60 L270,60 L270,60 L310,60 L310,60 L350,60 L350,60 L390,60 L390,140 L430,140 L430,60 L470,60 L470,60 L510,60 L510,60 L550,60 L550,60 L590,60" class="wire" />

<text x="30" y="180" class="lbl">Idle</text>

<text x="75" y="180" class="lbl">Start</text>

<text x="115" y="180" class="lbl">D0</text>

<text x="155" y="180" class="lbl">D1</text>

<text x="195" y="180" class="lbl">D2</text>

<text x="235" y="180" class="lbl">D3</text>

<text x="275" y="180" class="lbl">D4</text>

<text x="315" y="180" class="lbl">D5</text>

<text x="355" y="180" class="lbl">D6</text>

<text x="395" y="180" class="lbl">D7</text>

<text x="435" y="180" class="lbl">Stop</text>

<text x="475" y="180" class="lbl">Idle</text>

<text x="30" y="55" class="lbl" font-size="10">Mark(1)</text>

<text x="30" y="150" class="lbl" font-size="10">Space(0)</text>

</svg>

### Baud Rate and Bit Timing

**Key Points**

Baud rate defines the number of signal symbol changes (in basic UART, equivalent to bits, since each symbol carries one bit) transmitted per second. The duration of a single bit period is:

$$T_{bit} = \frac{1}{\text{baud rate}}$$

**Example**

At a common industrial baud rate of 9600 baud:

$$T_{bit} = \frac{1}{9600} \approx 104.2\ \mu s$$

For a full 8N1 (8 data bits, no parity, 1 stop bit) frame — 1 start bit + 8 data bits + 1 stop bit = 10 bit periods total:

$$T_{frame} = 10 \times 104.2\ \mu s \approx 1.042\ ms$$

This yields a maximum theoretical character throughput of approximately 960 characters/second at 9600 baud with 8N1 framing (before accounting for any inter-frame idle gaps introduced by the transmitting application).

### Character Format Notation

**Key Points**

UART configurations are conventionally described using shorthand such as "8N1," "7E1," or "8O2," decoded as:

| Notation | Data Bits | Parity | Stop Bits |
| --- | --- | --- | --- |
| 8N1 | 8 | None | 1 |
| 7E1 | 7 | Even | 1 |
| 8O2 | 8 | Odd | 2 |
| 7N2 | 7 | None | 2 |

Both communicating devices must be configured to the identical format; UART itself provides no mechanism to negotiate or auto-detect the character format, unlike higher-layer protocols that may include format information within their own message structure.

### Common Baud Rate Standard Values

**Key Points**

While technically any baud rate can be configured (subject to hardware clock-divider granularity), a standardized set of common rates is widely supported for interoperability: 300, 1200, 2400, 4800, 9600, 19200, 38400, 57600, and 115200 baud, among others. Industrial devices frequently default to 9600 baud for configuration/diagnostic ports (balancing reliability over longer or noisier cable runs against reasonable throughput), while higher rates such as 115200 baud are common for local firmware/debug interfaces where cable runs are short and controlled.

### Baud Rate Mismatch and Clock Tolerance

**Key Points**

Because the receiver has no independent clock reference from the transmitter, both devices' baud-rate clock sources must be accurate enough that accumulated timing error across a full character frame does not cause the receiver to sample a bit at the wrong position. A generally cited tolerance guideline is that combined clock error should remain within a few percent (commonly cited as up to approximately ±2% for standard UART hardware, though the precise tolerable margin depends on the specific UART's oversampling ratio and clock-generation method) of the nominal bit period across the frame length. [Inference: exact tolerable clock error percentage depends on the specific UART peripheral's oversampling implementation; consult the microcontroller or transceiver IC's datasheet for its architecture-specific worst-case timing tolerance.]

### Parity Error Detection Limitations

**Key Points**

Parity checking detects only an **odd number** of bit errors within a single character frame — a single bit flip is detected, but two simultaneous bit flips within the same character cancel out and pass parity checking undetected. Because of this limited coverage, many modern industrial protocols running atop UART framing (Modbus RTU, for example) forgo UART parity in favor of a stronger frame-level or message-level checksum (Modbus RTU uses a 16-bit CRC across the entire message), providing substantially more robust error detection than a single parity bit per character could offer. UART parity, where still used, functions as a lightweight first-line check rather than a complete data-integrity guarantee.

### Framing and Overrun Errors

**Key Points**

- **Framing error**: Occurs when the receiver, having synchronized to what it interpreted as a start bit, does not find the expected "mark" (logic 1) state at the stop bit position — indicating either a genuine transmission fault, baud-rate mismatch, or noise-induced misdetection of a false start bit.
- **Overrun error**: Occurs when a new character is fully received by the UART hardware before the previous character has been read out of the receive buffer by software, causing data loss. This typically indicates the receiving application is not servicing the UART's receive interrupt or buffer with sufficient frequency relative to the incoming data rate.
- **Break condition**: A special line state where the transmitter holds the line in "space" (logic 0) for longer than a full character frame duration, conventionally used as an out-of-band signal (e.g., to request auto-baud detection or signal a reset condition), distinct from any valid data frame.

### Mermaid Diagram: UART Receiver Bit Sampling Logic

```mermaid
flowchart TD
    A[Line Idle - Mark State] --> B{Falling Edge Detected?}
    B -->|No| A
    B -->|Yes| C[Start Timer, Assume Start Bit]
    C --> D[Sample Mid-Bit to Confirm Start Bit Valid]
    D --> E[Sample Each Data Bit at Bit-Center Intervals]
    E --> F{Parity Bit Configured?}
    F -->|Yes| G[Sample and Check Parity]
    F -->|No| H[Sample Stop Bit]
    G --> H
    H --> I{Stop Bit = Mark?}
    I -->|No| J[Flag Framing Error]
    I -->|Yes| K[Deliver Character to Receive Buffer]
    K --> A
```

**Related Topics**

- RS-232 Point-to-Point Communication
- RS-485 Multidrop Network Design
- Modbus RTU Frame Structure and CRC Error Checking
- Auto-Baud Detection Techniques
- Synchronous Serial Protocols (SPI/I2C) Compared to UART
- Break Condition Signaling and Bus Reset Mechanisms