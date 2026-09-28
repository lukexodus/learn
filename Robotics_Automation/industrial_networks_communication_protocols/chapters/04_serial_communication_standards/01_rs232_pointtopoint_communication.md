## RS-232 Point-to-Point Communication

### Overview

RS-232 (formally EIA/TIA-232, originally "Recommended Standard 232") is a single-ended serial communication standard defining electrical characteristics, signal timing, and connector pinouts for point-to-point data exchange between two devices. Historically the dominant standard for connecting computers to modems and peripherals, RS-232 remains widely used in industrial settings for device configuration ports, legacy PLC programming interfaces, and short-distance point-to-point links to instrumentation. Its defining physical-layer characteristic — single-ended (unbalanced) signaling referenced to a common ground — distinguishes it sharply from the differential signaling used by RS-485 and directly explains both its simplicity and its limitations.

### Electrical Characteristics

**Key Points**

- **Signaling method**: Single-ended, meaning each signal is referenced to a common signal ground shared by both devices, rather than measured as a voltage difference between two dedicated conductors.
- **Voltage levels**: A "space" (logic 0) is represented by a voltage between +3 V and +15 V; a "mark" (logic 1) is represented by a voltage between −3 V and −15 V, with the region between −3 V and +3 V defined as an invalid/transition zone.
- **Logic inversion**: Note the counterintuitive polarity — logic 1 ("mark") is negative voltage, and logic 0 ("space") is positive voltage, opposite to the polarity convention many engineers expect from TTL/CMOS logic.
- **Maximum cable length**: Historically specified around 15 m (50 ft) at standard baud rates, though this figure is capacitance-and-baud-rate dependent rather than a hard physical limit; the actual constraint in the standard is expressed in terms of maximum capacitive load and slew rate, not a fixed distance.
- **Maximum data rate**: Historically associated with up to 20 kbit/s in the original standard, though later revisions and modern transceiver ICs commonly support substantially higher rates (hundreds of kbit/s to low Mbit/s) over short cable runs. [Inference: achievable rate is transceiver- and cable-length dependent; consult the specific transceiver IC datasheet for a given implementation's actual maximum.]

### Signal Lines and DB-9 Pinout

**Key Points**

The common 9-pin (DE-9, colloquially "DB-9") connector pinout for RS-232, as used in the widespread PC-compatible implementation:

| Pin | Signal | Direction (DTE perspective) | Function |
| --- | --- | --- | --- |
| 1 | DCD | In | Data Carrier Detect |
| 2 | RXD | In | Received Data |
| 3 | TXD | Out | Transmitted Data |
| 4 | DTR | Out | Data Terminal Ready |
| 5 | GND | — | Signal Ground |
| 6 | DSR | In | Data Set Ready |
| 7 | RTS | Out | Request to Send |
| 8 | CTS | In | Clear to Send |
| 9 | RI | In | Ring Indicator |

### DTE and DCE Roles

**Key Points**

RS-232 defines two device roles that determine pin directionality:

- **DTE (Data Terminal Equipment)**: The traditional "terminal" role — a computer, PLC programming port, or similar endpoint device. Transmits on TXD, receives on RXD.
- **DCE (Data Communications Equipment)**: The traditional "modem" role — a modem or similar intermediary. Transmits on RXD (from the DTE's perspective) and receives on TXD.

Because two DTE devices (e.g., a laptop and a PLC, both wired as DTE) cannot communicate directly pin-for-pin, a **null modem** cable or adapter crosses TXD/RXD (and typically RTS/CTS, DTR/DSR) so that each device's transmit pin connects to the other's receive pin.

### Illustration: RS-232 Null Modem Wiring (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.box { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.wire { stroke: #1a5fb4; stroke-width: 2; fill: none; }
.cross { stroke: #c01c28; stroke-width: 2; fill: none; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">RS-232 Null Modem Cross-Connection (svg_diagram)</text>
<rect x="40" y="60" width="130" height="160" class="box" />
<text x="55" y="80" class="lbl" font-weight="bold">DTE A</text>
<text x="55" y="110" class="lbl">TXD (pin 3)</text>
<text x="55" y="140" class="lbl">RXD (pin 2)</text>
<text x="55" y="170" class="lbl">GND (pin 5)</text>
<text x="55" y="200" class="lbl">RTS (pin 7)</text>
<rect x="530" y="60" width="130" height="160" class="box" />
<text x="545" y="80" class="lbl" font-weight="bold">DTE B</text>
<text x="545" y="110" class="lbl">TXD (pin 3)</text>
<text x="545" y="140" class="lbl">RXD (pin 2)</text>
<text x="545" y="170" class="lbl">GND (pin 5)</text>
<text x="545" y="200" class="lbl">RTS (pin 7)</text>
<path d="M170,108 C300,108 400,138 530,138" class="cross" />
<path d="M170,138 C300,138 400,108 530,108" class="cross" />
<path d="M170,168 L530,168" class="wire" />
<path d="M170,198 C300,198 400,198 400,198" class="cross" stroke-dasharray="4,3" />

<text x="220" y="230" class="lbl" fill="`#c01c28`">TXD-RXD crossed (both directions)</text>

<text x="220" y="248" class="lbl">GND straight-through</text>

</svg>

### Handshaking: Hardware and Software Flow Control

**Key Points**

- **Hardware flow control (RTS/CTS)**: The transmitting device asserts RTS to request permission to send; the receiving device asserts CTS to grant it. Used to prevent buffer overrun when a receiver's processing rate cannot keep up momentarily with incoming data.
- **DTR/DSR**: Used more for device-presence signaling ("I am powered on and ready") than per-byte flow control, historically used to detect modem connection state.
- **Software flow control (XON/XOFF)**: In-band control characters (XOFF = 0x13, XON = 0x11) sent within the data stream itself to pause/resume transmission, requiring no extra wiring but consuming a small amount of the data channel and risking conflicts if the transmitted data itself contains those byte values in binary (non-text) transfers.
- **No flow control**: Common on short, well-characterized industrial links (e.g., a PLC programming cable) where the application-layer protocol already manages pacing.

### Framing and Character Format

**Key Points**

An RS-232 byte is transmitted asynchronously (no shared clock line) using a defined character frame:

1. **Start bit**: 1 bit, always transitions to the "space" state to signal frame start
2. **Data bits**: Typically 7 or 8 bits, transmitted least-significant-bit first
3. **Parity bit** (optional): None, even, odd, mark, or space parity for basic error detection
4. **Stop bit(s)**: 1, 1.5, or 2 bits, returning the line to the idle "mark" state

A common notation such as "8N1" specifies 8 data bits, no parity, 1 stop bit — both endpoints must be configured identically, since RS-232 has no automatic format negotiation.

### Mermaid Diagram: Async Character Frame Timing

```mermaid
flowchart LR
    A[Idle - Mark] --> B[Start Bit - Space]
    B --> C[Data Bit 0 - LSB]
    C --> D[Data Bit 1]
    D --> E[... Data Bits 2-7]
    E --> F[Parity Bit - optional]
    F --> G[Stop Bit s]
    G --> A
```

### Practical Use Cases in Industrial Systems

**Example**

- **PLC/HMI programming ports**: Many legacy and even some current PLCs retain an RS-232 (or RS-232-compatible USB-serial) console port for initial configuration, firmware updates, and diagnostic access.
- **Instrumentation configuration interfaces**: Devices such as VFDs, protective relays, and analytical instruments often expose an RS-232 service port distinct from their primary fieldbus network interface (which may be RS-485-based).
- **Modem and radio telemetry links**: Point-to-point radio modems in remote monitoring (e.g., water/wastewater SCADA) frequently use RS-232 as the local serial interface between the RTU and the radio unit.
- **USB-to-Serial adapters**: Widely used to bridge modern USB-only computers to legacy RS-232 equipment; introduces a virtual COM port whose electrical characteristics depend on the adapter's internal RS-232 transceiver chip.

### Limitations Driving Adoption of Differential Alternatives

**Key Points**

- **Single-ended susceptibility to noise**: Because the signal is referenced to a shared ground rather than measured differentially, ground potential differences and common-mode noise directly corrupt the signal, in contrast to differential schemes such as RS-485 (as covered under noise immunity design techniques).
- **Short maximum distance**: The distance/data-rate product is significantly lower than differential standards, making RS-232 unsuitable for plant-wide field bus runs.
- **Point-to-point only**: RS-232 has no native multi-drop addressing mechanism; connecting more than two devices requires external multiplexing or protocol conversion, whereas RS-485 natively supports multi-drop bus topologies.

These limitations are the direct motivation for RS-422 (differential, point-to-point/multi-point) and RS-485 (differential, true multi-drop) as physical-layer alternatives in industrial network design.

**Related Topics**

- RS-422 Differential Point-to-Point and Multi-Point Signaling
- RS-485 Multi-Drop Bus Architecture and Termination
- Asynchronous Serial Framing and Parity Error Detection
- USB-to-Serial Bridging and Virtual COM Port Behavior
- Modbus RTU over Serial Physical Layers
- Null Modem and Serial Cable Wiring Conventions