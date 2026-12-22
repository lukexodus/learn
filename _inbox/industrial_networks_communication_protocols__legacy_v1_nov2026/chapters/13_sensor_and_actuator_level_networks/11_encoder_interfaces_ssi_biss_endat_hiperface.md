## Encoder Interfaces: SSI, BiSS, EnDat, HIPERFACE


### Overview

An **absolute encoder** measures shaft or linear position as a unique code, so the position is known immediately at power-up without a homing run. A **serial digital encoder interface** carries that position word over a few differential wires instead of dozens of parallel lines or an analog signal. This gives noise immunity, high resolution (often 24 to 37 bits), fewer conductors, and optional diagnostics and parameter access.

These interfaces sit at the **sensor and actuator level** of an industrial network hierarchy. They are normally *point-to-point links between an encoder and a drive or controller*. They are not fieldbus encoder profiles such as the PNO encoder profile for PROFIBUS and PROFINET or CiA 406 for CANopen. Those profiles network the encoder itself, while the interfaces covered here connect the encoder to a servo drive, I/O module, or FPGA/MCU, which may in turn be networked.

```mermaid
flowchart LR
    subgraph ENC["Encoder Head"]
        SCAN["Optical or magnetic scanning"]
        DSP["Signal processing and position calculation"]
        SCAN --> DSP
    end
    DSP -->|"CLK and DATA, RS-422"| SSI["SSI master"]
    DSP -->|"MA and SLO, RS-422 or RS-485"| BISS["BiSS master"]
    DSP -->|"CLOCK and DATA, RS-485"| ENDAT["EnDat master"]
    DSP -->|"RS-485 UART plus sin/cos 1 Vpp"| HIPER["HIPERFACE master"]
    SSI --> DRV["Drive or Controller"]
    BISS --> DRV
    ENDAT --> DRV
    HIPER --> DRV
    DRV -->|"PROFINET, EtherCAT, CIP, CANopen"| NET["Industrial Network"]
```

**Key Points**

- **SSI** (Synchronous Serial Interface) is the simplest and oldest. It is unidirectional, with clock from the master and data from the encoder, and has no standardized CRC.
- **BiSS** (Bidirectional Synchronous Serial) is an open, vendor-neutral protocol. It has line-delay compensation, CRC, register access, and clocks up to 10 MHz.
- **EnDat** (Encoder Data) is Heidenhain's bidirectional interface. EnDat 2.2 adds propagation-delay compensation, additional information, and clock rates up to 16 MHz.
- **HIPERFACE** (High Performance Interface) is Sick Stegmann's interface, using asynchronous RS-485 plus analog sin/cos tracks. **HIPERFACE DSL** is a fully digital two-wire variant that carries power and data on the same pair.
- The choice is usually driven by ecosystem support (what the drive accepts), required update rate, cable length, diagnostics, and functional safety needs.

### Fundamentals

#### Absolute Positions, Single-Turn and Multi-Turn

A **single-turn** encoder resolves position within one revolution. A **multi-turn** encoder also counts revolutions, using a gear stage or a battery or energy-harvesting counter. The total word is $N = N_{ST} + N_{MT}$ bits.

$$\Delta\theta = \frac{360^\circ}{2^{N_{ST}}}$$



$$\text{unique positions} = 2^{N_{ST}+N_{MT}}$$

| Format | Single-turn bits | Multi-turn bits | Resolution per revolution | Revolutions |
| --- | --- | --- | --- | --- |
| 13-bit | 13 | 0 | 0.0439° | 1 |
| 25-bit | 13 | 12 | 0.0439° | 4096 |
| 37-bit | 25 | 12 | about 0.0000107° | 4096 |

#### Differential Physical Layer

**RS-422** is a balanced differential standard with one driver and up to ten receivers per line pair, typically used for unidirectional signals. **RS-485** is similar but allows multiple drivers on the same pair, so a line can be reversed (half-duplex). Differential signaling rejects common-mode noise, which is why these links work in electrically noisy drive cabinets. Termination of about 120 Ω at the receiving end is common practice, but follow the encoder and master datasheets.

#### Cable Delay Limits the Clock on Uncompensated Links

In a synchronous link the master clock travels to the encoder and the data travels back. The round-trip propagation delay adds to the encoder's output delay. On links without delay compensation, the returning data bit must arrive within about half a clock period.

$$f_{max} \approx \frac{1}{2\,(2 L\, t_{pd} + t_{enc})}$$

Here $L$ is the cable length, $t_{pd}$ is the propagation delay per metre (about 5 ns/m for typical twisted-pair cable), and $t_{enc}$ is the encoder's clock-to-data delay.

**Example**

For $L = 100\ \text{m}$, $t_{pd} = 5\ \text{ns/m}$, and $t_{enc} = 100\ \text{ns}$:

$$f_{max} \approx \frac{1}{2\,(1000\ \text{ns} + 100\ \text{ns})} \approx 455\ \text{kHz}$$

**BiSS** and **EnDat 2.2** measure the line delay and compensate for it, which is why they can run at multi-MHz clocks over long cables.

#### Position Latching, Latency, and Extrapolation

Synchronous interfaces freeze the position at a defined instant, typically on the first clock edge of a transfer. The drive then receives that value after the transmission and processing time $t_{lat}$. A drive that ignores this latency sees a lagging position.

$$\Delta x = v \cdot t_{lat}$$



$$x_{est}(t_k) = x_{meas} + v\,(t_k - t_{latch})$$

**Example**

At 3000 rpm ($v = 50\ \text{rev/s}$) and $t_{lat} = 50\ \mu s$:

$$\Delta x = 50 \times 50\times10^{-6} = 2.5\times10^{-3}\ \text{rev} = 0.9^\circ$$

Servo drives typically trigger the encoder clock at a fixed point within each control cycle and extrapolate using the latch time, so that multi-axis systems sample consistently.

#### Gray Code

**Gray code** is a binary encoding in which consecutive values differ in exactly one bit. If a master samples a changing position asynchronously, a Gray-coded word is off by at most one count rather than producing a wildly wrong value at a major bit transition. SSI encoders commonly offer Gray or binary output.

$$b_{n-1} = g_{n-1}, \qquad b_i = b_{i+1} \oplus g_i$$



$$g = b \oplus (b \gg 1)$$

### SSI (Synchronous Serial Interface)

#### Origin and Signals

SSI was developed by Max Stegmann GmbH in the 1980s and became a de facto standard supported by almost all encoder vendors. Its low cost and simplicity keep it widespread in legacy and general automation.

| Signal | Direction | Description |
| --- | --- | --- |
| CLK+ / CLK− | Master → Encoder | Differential clock (RS-422) |
| DATA+ / DATA− | Encoder → Master | Differential data (RS-422) |
| +Vs / GND | Power | Typical 5 V or 10–30 V, device dependent |

There is no command channel. The encoder always returns its current position when clocked. Some encoders add discrete inputs for functions such as zero-set or direction reversal, and many pair SSI with 1 Vpp sin/cos incremental tracks.

#### Transfer Timing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" font-family="sans-serif" font-size="12">
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">SSI Transfer Timing, 4-bit Schematic (svg_diagram)</text>
<text x="8" y="85" fill="currentColor">CLK</text>
<text x="8" y="175" fill="currentColor">DATA</text>
<polyline points="40,60 80,60 80,100 115,100 115,60 150,60 150,100 185,100 185,60 220,60 220,100 255,100 255,60 290,60 290,100 325,100 325,60 360,60 360,100 395,100 395,60 680,60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<polyline points="40,150 185,150 185,190 255,190 255,150 395,150 395,190 540,190 540,150 680,150" fill="none" stroke="#c05621" stroke-width="2" />
<line x1="150" y1="60" x2="150" y2="195" stroke="#718096" stroke-width="1" stroke-dasharray="4,3" />
<line x1="220" y1="60" x2="220" y2="195" stroke="#718096" stroke-width="1" stroke-dasharray="4,3" />
<line x1="290" y1="60" x2="290" y2="195" stroke="#718096" stroke-width="1" stroke-dasharray="4,3" />
<line x1="360" y1="60" x2="360" y2="195" stroke="#718096" stroke-width="1" stroke-dasharray="4,3" />
<text x="80" y="48" text-anchor="middle" fill="currentColor">latch</text>
<text x="255" y="48" text-anchor="middle" fill="currentColor">master samples DATA at falling edges (dashed)</text>
<text x="150" y="212" text-anchor="middle" fill="currentColor">MSB D3</text>
<text x="220" y="212" text-anchor="middle" fill="currentColor">D2</text>
<text x="290" y="212" text-anchor="middle" fill="currentColor">D1</text>
<text x="360" y="212" text-anchor="middle" fill="currentColor">LSB D0</text>
<line x1="395" y1="222" x2="540" y2="222" stroke="currentColor" stroke-width="1" />
<text x="467" y="238" text-anchor="middle" fill="currentColor">tm (monoflop, DATA low)</text>
<text x="680" y="52" text-anchor="end" fill="currentColor">idle high</text>
<text x="360" y="262" text-anchor="middle" font-size="11" fill="currentColor">Encoder shifts a new bit after each rising edge. Sampling edge and pulse count (N or N+1) vary by device.</text>
</svg>

**Sequence of a transfer:**

1. The clock and data lines idle high.
2. The **first falling clock edge** latches the position into the encoder's shift register and starts the **monoflop** timer.
3. After each rising edge the encoder presents the next bit, **MSB first**. The master samples each bit within its stable window, commonly at the following falling edge, which gives N+1 pulses for N bits. Some masters sample late in the high phase instead.
4. When the clock stops, the data line goes low for the **monoflop time $t_m$** (typically in the range of tens of microseconds, device dependent), then returns high.
5. The master must wait for the data line to go high before starting the next transfer. Starting earlier can corrupt the next frame.

**Note:** Exact edge conventions and timing parameters differ between encoder models. Always check the datasheet's timing diagram.

#### Transfer Time and Update Rate

$$t_{update} = (N+1)\,T_{clk} + t_m$$

**Example**

For a 25-bit encoder at 1 MHz with $t_m = 20\ \mu s$:

$$t_{update} = 26\ \mu s + 20\ \mu s = 46\ \mu s \;\Rightarrow\; \approx 21.7\ \text{kHz maximum polling rate}$$

#### Frame Content

- **Typical word lengths:** 13 bits (single-turn) and 25 bits (12-bit multi-turn plus 13-bit single-turn). Other lengths up to 32 bits exist.
- **Code:** binary or Gray, selected in the encoder or in the master configuration.
- **Optional extra bits:** parity or an error/alarm bit, if the encoder provides them.
- **Repeat or ring mode:** if the clock continues past the data length, some encoders resend the same word or output zeros. Masters can exploit repeat mode to read the word twice and compare the two copies as a basic integrity check. This is device dependent.

#### Indicative Maximum Clock versus Cable Length

**[Inference]** The values below are first-order estimates from the cable-delay formula with $t_{pd} = 5\ \text{ns/m}$ and $t_{enc} = 100\ \text{ns}$, capped by the common 2 MHz SSI ceiling. They are not vendor guarantees.

| Cable length | Estimated max clock |
| --- | --- |
| 10 m | 2 MHz (cap) |
| 25 m | about 1.4 MHz |
| 50 m | about 830 kHz |
| 100 m | about 455 kHz |
| 200 m | about 240 kHz |
| 400 m | about 120 kHz |

#### Master Configuration Parameters

SSI input modules and controller function blocks typically expose:

- Data length (number of bits)
- Code (Gray or binary)
- Clock frequency
- Monoflop or pause time
- Parity or error-bit evaluation
- Bit alignment (left or right justified in the register)
- Optional offset or preset

#### Limitations

- No standard error detection beyond what some encoders add.
- No bidirectional data channel, so no parameter or diagnostic access.
- No delay compensation, so the clock is bounded by cable length.
- A noisy line can silently corrupt bits, so use plausibility checks (maximum position step per cycle) in the controller.

**Example**

Bit-banged SSI read in C (generic embedded pattern). It assumes RS-422 receiver and driver stages and GPIO helper functions.

```c
#include <stdint.h>

extern void clk_low(void);
extern void clk_high(void);
extern int  data_read(void);        // returns 0 or 1 from the RS-422 receiver
extern void delay_us(uint32_t us);

#define HALF_PERIOD_US   1u         // about 500 kHz clock
#define MONOFLOP_US      30u        // choose above the encoder's tm

uint32_t ssi_read(uint8_t nbits)
{
    uint32_t value = 0;
    for (uint8_t i = 0; i < nbits; i++) {
        clk_low();                  // falling edge (the first one latches the position)
        delay_us(HALF_PERIOD_US);
        clk_high();                 // rising edge: encoder presents the next bit
        delay_us(HALF_PERIOD_US);
        value = (value << 1) | (uint32_t)data_read();  // sample late in the high phase
    }
    clk_high();
    delay_us(MONOFLOP_US);          // let the monoflop expire before the next frame
    return value;
}
```

**Note:** Behavior varies by encoder. Some require N+1 pulses, and the best sampling point should be verified on an oscilloscope.

**Example**

Gray decoding and multi-turn splitting in Python for a 25-bit word (12-bit multi-turn, 13-bit single-turn):

```python
def gray_to_bin(g: int) -> int:
    b = 0
    while g:
        b ^= g
        g >>= 1
    return b

raw_gray = 0x32800
binary   = gray_to_bin(raw_gray)
mt       = binary >> 13
st       = binary & 0x1FFF
angle    = (mt + st / 8192) * 360.0
print(binary, mt, st, angle)
```

**Output**

```text
143360 17 4096 6300.0
```

The word decodes to 17 full turns plus a half turn, which is 17.5 revolutions or 6300°.

### BiSS (Bidirectional Synchronous Serial)

#### Origin and Variants

BiSS was introduced by iC-Haus GmbH around 2002 as an **open** interface. The protocol description is publicly available, and iC-Haus offers master and slave implementations including IP for FPGAs. It has two protocol modes:

- **BiSS B:** register (command) communication interrupts the sensor data stream. It is the older mode.
- **BiSS C:** sensor data and control data are exchanged in every cycle, so register access does not interrupt position updates. This is the mode in common use today.

#### Signals

| Signal | Direction | Description |
| --- | --- | --- |
| MA | Master → Slave | Master clock |
| SLO | Slave → Master | Slave data out |
| MO | Master → Slave | Optional master data line (bidirectional configurations) |
| SLI | Slave in | Optional, used for daisy-chained slaves |

The minimal **unidirectional** link uses only MA and SLO. Physical layers are RS-422 or RS-485.

#### Cycle Structure (C-Mode)

| Phase | Description |
| --- | --- |
| Idle | MA and SLO high |
| MA clock starts | Master begins clocking |
| ACK | Slave pulls SLO low. The master uses this response to measure the **line delay**. |
| Start | Start bit (high) |
| CDS | **Control Data Slave** bit, one bit of register data from slave per cycle |
| Sensor data | Position plus error and warning bits |
| CRC6 | 6-bit CRC over the data, typically transmitted inverted |
| Timeout | SLO low until the slave is ready for the next cycle |

The **Control Data Master (CDM)** bit sent from the master carries command and register write data, also one bit per cycle. In bidirectional configurations a separate MO line is used. **[Unverified]** In unidirectional configurations CDM is encoded on the master's clock-line signaling. Consult the BiSS C protocol description for the exact scheme.

```mermaid
sequenceDiagram
    participant M as BiSS Master
    participant S as BiSS Slave
    M->>S: MA clock pulses start
    S-->>M: ACK, SLO low (master measures line delay)
    S-->>M: Start bit and CDS bit
    S-->>M: Sensor data (position, error, warning)
    S-->>M: CRC6 (inverted)
    Note over M,S: Timeout, SLO low until the slave is ready
    M->>S: MA returns to idle high
```

#### Key Features

- **Clock rates up to 10 MHz** (C-mode), with cable lengths up to around 100 m at high clock rates. Verify limits against the device datasheets.
- **Line delay compensation** through the ACK measurement, so long cables do not force slow clocks.
- **CRC6** for sensor data. The commonly used polynomial is $x^6 + x + 1$ (0x43), initial value 0, transmitted inverted. The data length and CRC coverage are device dependent.
- **Flexible data length.** The slave sends however many bits it is configured for, so the same master hardware supports many encoder resolutions.
- **Register access.** Slaves expose a register space (identification, serial number, resolution, zero offset, diagnostics) read and written through the CDM/CDS channel. Standardized **BiSS Profiles** define the register layout for common device classes.
- **Multi-slave operation.** Several slaves can share a bus with slave IDs, or form a daisy chain through SLI and SLO. **[Unverified]** A limit of around eight slaves per master port is commonly cited, so check the specification for your configuration.
- **Actuator support.** BiSS C also supports actuator and I/O slaves, not just sensors.
- **BiSS Safety.** A safety layer for functional safety applications, up to SIL 3 or PL e depending on the device and implementation.
- **BiSS Line.** A variant that reduces wire count by transferring data over the supply wiring ("single cable"). **[Unverified]** Details differ from the standard point-to-point link.

**Example**

CRC6 for BiSS sensor data in Python (polynomial 0x43, start value 0, bits processed MSB first):

```python
def biss_crc6(bits):
    crc = 0
    for bit in bits:
        top = ((crc >> 5) & 1) ^ bit
        crc = (crc \<\< 1) & 0x3F
        if top:
            crc ^= 0x03          # low bits of polynomial 0x43
    return crc

def check_frame(data_bits, rx_crc_bits):
    rx_crc = 0
    for b in rx_crc_bits:
        rx_crc = (rx_crc << 1) | b
    expected = (~biss_crc6(data_bits)) & 0x3F   # transmitted inverted
    return expected == rx_crc

# Round-trip self test: build a CRC from data and verify it
data = [1, 0, 1, 1, 0, 0, 1, 0, 1, 1, 1, 0]
tx_crc = (~biss_crc6(data)) & 0x3F
tx_bits = [(tx_crc \>\> i) & 1 for i in range(5, -1, -1)]
print(check_frame(data, tx_bits))
```

**Output**

```text
True
```

**Note:** Which bits the CRC covers (position only, or position plus error and warning bits), and the exact start value, can vary by device. Confirm with the encoder's datasheet.

### EnDat (Encoder Data)

#### Origin and Variants

EnDat was developed by Dr. Johannes Heidenhain GmbH for rotary, angle, and linear encoders. EnDat 2.1 is the older generation, and **EnDat 2.2** is the current one. Heidenhain's ordering designations indicate the generation and whether analog incremental signals accompany the serial link:

| Designation | Generation | Incremental signals |
| --- | --- | --- |
| EnDat 01 | 2.1 | 1 Vpp sin/cos in parallel |
| EnDat 21 | 2.1 | None (purely serial) |
| EnDat 02 | 2.2 | 1 Vpp sin/cos in parallel |
| EnDat 22 | 2.2 | None (purely serial) |

Heidenhain has reportedly introduced a successor generation named EnDat 3, focused on higher data rates and simpler cabling. **[Unverified]** Details should be taken from current Heidenhain documentation.

#### Physical Layer and Wiring

- **CLOCK±:** master to encoder, RS-485 levels.
- **DATA±:** **bidirectional** half-duplex, driven by the master during the command phase and by the encoder during the response.
- **Supply:** a nominal 5 V ±5% for many encoders, with some families accepting a wider range such as 3.6 V to 14 V.
- **Sense lines (UP sense, 0 V sense):** let the drive compensate for voltage drop on long cables.
- **Optional 1 Vpp A/B tracks:** present on the "with incremental signals" variants.

#### Clock Rate and Cable Length

- EnDat 2.1: clock range up to about 2 MHz.
- EnDat 2.2: clock up to **16 MHz**, depending on the encoder and cable length. **Propagation delay compensation** measures the cable delay at the start of the transfer so the master can sample correctly at high clock rates over cables up to roughly 100 m (device dependent).

#### Protocol Cycle

Every transfer starts with a **mode command** from the master, and the encoder then responds:

| Phase | Direction | Content |
| --- | --- | --- |
| Clock idle high |  | Lines idle |
| Initial clock pulses | Master → Encoder | Position latched on the first falling edge |
| Mode command | Master → Encoder | 6 bits on DATA (for example, `000111` for "encoder transmit position values") |
| Calculation time $t_{cal}$ |  | Encoder computes the response, and the master measures line delay (2.2) |
| Start bit and alarm bits | Encoder → Master | S, F1 (EnDat 2.1), F1 and F2 (EnDat 2.2) |
| Position value | Encoder → Master | **LSB first** |
| CRC | Encoder → Master | 5-bit CRC over the response |
| Additional information (2.2, optional) | Encoder → Master | Appended after the position, with its own CRC |

EnDat transmits position data **LSB first**, whereas SSI sends the MSB first. Masters must handle bit order per interface.

```mermaid
sequenceDiagram
    participant M as Master (Drive)
    participant E as EnDat Encoder
    M->>E: Clock starts, position latched at first falling edge
    M->>E: Mode command (6 bit) on DATA
    Note over M,E: Delay measurement and encoder calculation time
    E-->>M: Start bit and alarm bits F1 and F2
    E-->>M: Position value (LSB first)
    E-->>M: CRC (5 bit)
    E-->>M: Optional additional information
    M->>E: Clock returns to idle high
```

#### Transfer Time

$$t_{cycle} = t_{cal} + \frac{n_{cmd} + n_{resp}}{f_{clk}}$$

**Example**

**[Inference]** An illustrative calculation for an encoder with a 25-bit single-turn position at 8 MHz, assuming about 8 command-side clocks, about 33 response clocks (start, two alarm bits, 25 position bits, 5 CRC bits), and $t_{cal} \approx 5\ \mu s$:

$$t_{cycle} \approx 5\ \mu s + \frac{41}{8\ \text{MHz}} \approx 5\ \mu s + 5.1\ \mu s \approx 10\ \mu s$$

Real timing depends on the encoder model, so use the datasheet values. At 16 MHz the clock portion roughly halves, but $t_{cal}$ then dominates.

#### Additional Information (EnDat 2.2)

Selected by the mode command, additional information rides along with the position value and is protected by its own CRC. Typical examples include status and diagnostic data, a second position value, temperature from an encoder or motor sensor, acceleration, and commutation or limit-position information. Content varies by encoder model, so check the product documentation.

#### Memory Areas and Electronic Data Sheet

Separate mode commands let the master select a memory area, then read or write parameters. Areas typically hold:

- **Encoder manufacturer parameters:** type, resolution, number of revolutions, supply range, maximum speed.
- **Operating parameters:** user-adjustable settings such as offsets.
- **OEM area:** motor manufacturers store motor parameters here (rated current, pole pairs, thermal data), which enables **plug-and-play drive commissioning** with an "electronic nameplate."
- **Operating status:** diagnostics and warnings.

#### Functional Safety

Heidenhain offers encoders certified for functional safety using EnDat 2.2, where the position is generated in two independent channels and cross-checked by the safe controller. Safety integrity levels (typically SIL 2 or PL d class applications, higher with additional measures) depend on the specific encoder and evaluation unit, so check the safety manual.

**Example**

Field extraction from a received EnDat 2.2 response frame in Python (CRC verification must be implemented per the specification):

```python
def parse_endat22(bits, pos_len):
    s, f1, f2 = bits[0], bits[1], bits[2]
    pos_bits  = bits[3:3 + pos_len]
    position  = sum(b << i for i, b in enumerate(pos_bits))   # LSB first
    crc_bits  = bits[3 + pos_len: 3 + pos_len + 5]
    return {"start": s, "F1": f1, "F2": f2, "position": position, "crc": crc_bits}

frame = [1, 1, 1,  1, 0, 1, 0,  0, 1, 1, 0, 1]
print(parse_endat22(frame, 4))
```

**Output**

```text
{'start': 1, 'F1': 1, 'F2': 1, 'position': 5, 'crc': [0, 1, 1, 0, 1]}
```

The polarity and meaning of the alarm bits are defined by the EnDat specification and are not interpreted here.

**Note:** In practice EnDat 2.2 masters are implemented in dedicated hardware (FPGA IP or an ASIC), because of the clock rates and timing requirements. Software bit-banging is rarely suitable.

### HIPERFACE

#### Origin and Architecture

HIPERFACE was introduced by Max Stegmann GmbH (now SICK STEGMANN) for servo motor feedback. It is a **hybrid** interface:

- An **asynchronous RS-485 serial channel** (UART style) provides absolute position, parameters, and diagnostics.
- **Analog sin/cos 1 Vpp tracks** provide high-resolution, high-bandwidth incremental position.

At power-up, the drive reads the absolute position over RS-485. During operation it tracks position from the sin/cos signals, which are sampled and interpolated at high rate, and can periodically cross-check against the serial value.

#### Connections

A typical 8-wire link includes supply (commonly 7–12 V, device dependent), GND, +SIN and REFSIN, +COS and REFCOS, and DATA+ and DATA− for the RS-485 channel.

#### Sin/Cos Interpolation and Resolution

The angle within one sin/cos period follows from the two analog channels:

$$\phi = \operatorname{atan2}(V_{sin},\, V_{cos})$$

With $P$ periods per revolution and $k$ bits of interpolation:

$$\text{counts per revolution} = P \cdot 2^{k}$$

**Example**

For $P = 1024$ periods and $k = 12$ bits of interpolation:

$$1024 \times 4096 = 4{,}194{,}304 = 2^{22} \text{ counts per revolution}$$

#### Serial Channel

- **Format:** 8 data bits with start and stop bits and a parity bit, at 9600 baud by default. Higher baud rates such as 19200 and 38400 are supported. **[Unverified]** The parity convention (commonly odd) should be confirmed in the specific encoder's documentation.
- **Master/slave:** the drive sends a request, and the encoder replies.
- **Telegram:** `Address | Command | Data bytes | Checksum`, where the checksum is the **XOR of all preceding bytes**.
- **Representative commands** (not exhaustive, consult the specification for the full set):

| Command | Function |
| --- | --- |
| 0x42 | Read position |
| 0x43 | Set position |
| 0x44 | Read analog value |
| 0x49 | Read data (from the encoder data field) |
| 0x4A | Store data |
| 0x50 | Read encoder type |
| 0x52 | Reset encoder |

- **Electronic nameplate:** the encoder's non-volatile data field stores motor parameters and identification, enabling plug-and-play commissioning of the motor and drive.

#### Why the Serial Channel Is Not Used Cyclically

At 9600 baud each character with start, 8 data, parity, and stop bits is 11 bits, or about 1.146 ms. A read-position exchange (3-byte request plus 7-byte response, 10 bytes) takes roughly 11.5 ms, or about 2.9 ms at 38400 baud. That is far too slow for current-loop control, which is why the analog sin/cos tracks carry the fast position information.

**Example**

Reading a position over a HIPERFACE RS-485 link with Python and pyserial (assuming a USB-to-RS-485 adapter with automatic direction control):

```python
import serial

def frame(addr, cmd, data=b""):
    body = bytes([addr, cmd]) + data
    chk = 0
    for b in body:
        chk ^= b
    return body + bytes([chk])

def read_position(port="/dev/ttyUSB0", addr=0xFF):
    with serial.Serial(port, 9600, bytesize=8,
                       parity=serial.PARITY_ODD, stopbits=1, timeout=0.05) as ser:
        ser.reset_input_buffer()
        ser.write(frame(addr, 0x42))
        resp = ser.read(7)
    if len(resp) != 7:
        raise TimeoutError("no response")
    chk = 0
    for b in resp[:-1]:
        chk ^= b
    if chk != resp[-1]:
        raise ValueError("checksum error")
    return int.from_bytes(resp[2:6], "big")
```

**Note:** The address value, parity setting, and response layout vary by encoder family and configuration. Verify them in the device manual before use.

#### HIPERFACE DSL (Digital Servo Link)

**HIPERFACE DSL** removes the analog tracks and uses a **two-wire** link carrying both power and data on the same pair. This enables **one-cable technology (OCT)**, where the feedback signal runs inside the motor power cable.

- **Data rate:** about 9.375 Mbit/s over an RS-485-style physical layer, with the encoder powered over the same two conductors (typically 7–12 V).
- **Cyclic structure:** each cycle multiplexes a fast position channel with channels for parameters, diagnostics, and optional sensor data such as temperature. Safe channels support functional safety use. **[Inference]** Exact channel layout and frame timing are defined in the SICK specification and may differ between protocol versions.
- **Examples:** SICK's EKS and EKM families.
- **Benefits:** fewer conductors, lower cabling cost, deterministic position delivery synchronous to the drive cycle, and electronic nameplate support.
- **Constraint:** the drive must support HIPERFACE DSL, and the protocol is licensed through SICK.

### Comparison

| Feature | SSI | BiSS C | EnDat 2.2 | HIPERFACE | HIPERFACE DSL |
| --- | --- | --- | --- | --- | --- |
| Owner and openness | De facto standard | Open (iC-Haus) | Heidenhain (published, licensed) | SICK STEGMANN | SICK STEGMANN (licensed) |
| Physical layer | RS-422 | RS-422/RS-485 | RS-485 | RS-485 plus analog | RS-485 style, 2-wire |
| Signal lines | CLK±, DATA± | MA±, SLO± (opt. MO, SLI) | CLOCK±, DATA± | DATA± plus SIN/COS | DSL± (power and data) |
| Timing | Synchronous | Synchronous | Synchronous | Asynchronous UART | Cyclic digital |
| Typical rate | 100 kHz–2 MHz | up to 10 MHz | up to 16 MHz | 9600–38400 baud | about 9.375 Mbit/s |
| Bidirectional | No | Yes | Yes | Yes | Yes |
| Error detection | None standard | CRC6 | CRC5 | XOR checksum | Protocol CRC |
| Delay compensation | No | Yes | Yes (2.2) | Not applicable | Protocol-defined |
| Diagnostics/parameters | Limited | Registers | Memory areas, add. info | Data field | Parameter channel |
| Functional safety | No | BiSS Safety | EnDat safety encoders | Via safe variants | Safe channels |
| Typical use | Legacy, general automation | Open servo and machine feedback | CNC, servo drives | Servo motors (analog hybrid) | One-cable servo motors |

### Selection Guidance

```mermaid
flowchart TD
    A["Need absolute position feedback"] --> B{"One-cable servo motor?"}
    B -->|Yes| C["HIPERFACE DSL, EnDat 2.2 or BiSS Line, depending on drive support"]
    B -->|No| D{"Need fast clock, CRC, diagnostics?"}
    D -->|"No, legacy or simple"| E["SSI"]
    D -->|Yes| F{"Which ecosystem?"}
    F -->|"Heidenhain-based drive or CNC"| G["EnDat 2.2"]
    F -->|"Vendor-neutral, open"| H["BiSS C"]
    F -->|"SICK servo motors"| I["HIPERFACE with sin/cos"]
```

Factors to weigh:

- **Drive and controller support** is usually decisive. Check the supported encoder list and the supported generation (EnDat 2.1 versus 2.2, BiSS B versus C).
- **Update rate and latency:** high-speed servo control favors BiSS C, EnDat 2.2, or HIPERFACE DSL.
- **Cable length:** long runs favor interfaces with delay compensation.
- **Diagnostics and plug-and-play:** EnDat, BiSS registers, and the HIPERFACE electronic nameplate allow automatic commissioning.
- **Safety:** use certified encoder and evaluation combinations and follow the safety manual.
- **Cost and simplicity:** SSI remains attractive for simple positioning at moderate rates.

### System Integration

- **PLC input modules:** SSI modules (for example, Siemens SM 338 or Beckhoff EL5001/EL5002) read the position and map it to process data on a fieldbus. Configure frame length, code, clock, and monoflop time to match the encoder.
- **Servo drives:** drives integrate EnDat, BiSS, and HIPERFACE masters on dedicated encoder ports, often through optional encoder or sensor modules.
- **FPGA and MCU designs:** BiSS and SSI masters are available as FPGA IP. EnDat 2.2 and HIPERFACE DSL masters typically come from the vendors' IP or ASIC offerings.
- **Fieldbus mapping:** the position word is usually delivered to the controller as a 32-bit or 64-bit process data object, with status bits for errors.
- **Synchronization:** trigger the encoder clock at a fixed offset in the control cycle, record the latch time, and extrapolate to the control instant as described in the fundamentals.

### Wiring, EMC, and Grounding

- Use **shielded twisted-pair cables** with each differential pair (CLK, DATA) twisted together.
- Terminate the shield at the drive or controller end with a low-impedance connection. Terminating at both ends is often recommended for high-frequency noise, but follow the vendor's grounding guidance to avoid ground loops.
- Keep encoder cables **separate from motor power cables** or use screened hybrid cables designed for the purpose.
- Use the **sense lines** (where provided) or a suitable supply voltage to compensate cable voltage drop.
- Verify termination resistors at the receiving end and avoid unterminated stubs.
- Respect the maximum cable length and clock combination in the datasheet.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| All bits 1 or all bits 0 | Wiring, supply, or clock missing | Supply voltage, A/B polarity of differential pairs, clock activity |
| Position jumps by one count near transitions | Binary code sampled asynchronously | Enable Gray code or synchronize sampling |
| Bit-shifted position (SSI) | Wrong sampling edge or pulse count | Datasheet timing, N versus N+1 pulses |
| Incorrect decoded value | Wrong code or alignment | Gray versus binary, bit order (MSB or LSB first), data length |
| CRC errors at high clock | Clock too fast for cable, noise, no delay compensation | Lower clock, check cable and shielding, check termination |
| Intermittent error flags | Supply droop, EMI | Measure supply at the encoder, review grounding and routing |
| No response (RS-485) | Direction control, wrong baud rate or address | Adapter direction handling, baud rate and parity, encoder address |
| Position drift between sin/cos and serial (HIPERFACE) | Analog offset or gain error | Check analog levels and reference voltage |

### Functional Safety Considerations

Functional safety uses encoders and evaluation units certified together against IEC 61508 and ISO 13849 (SIL and PL classes), commonly with redundant position generation, cyclic cross-checks, and fault detection in the data stream. Relevant options include BiSS Safety, EnDat safety encoders, and HIPERFACE DSL safe channels. Achieved integrity levels depend on the specific encoder, evaluation hardware, and application, so follow the vendor safety manuals.

### Best Practices

- Select the interface based on **drive support first**, then on performance and cost.
- Confirm **frame length, code, and bit order** against the datasheet before commissioning.
- Add **plausibility checks** (maximum position change per cycle) in the controller, especially for SSI.
- Use **delay-compensated** interfaces for long cables or high speeds.
- Log encoder **warning and error bits** and expose them to diagnostics.
- Keep a **record of encoder parameters** (resolution, offset, direction) for replacement and commissioning.
- Validate behavior with an **oscilloscope or protocol analyzer**, since device behavior may vary between models and firmware.

**Conclusion**

SSI, BiSS, EnDat, and HIPERFACE are all digital serial links between an encoder and its drive or controller, but they differ in capability. SSI is the simplest, with unidirectional MSB-first data and a clock limited by cable delay. BiSS C and EnDat 2.2 add bidirectional communication, CRC protection, delay compensation, and multi-MHz clocks. HIPERFACE combines a slow serial channel with fast analog sin/cos tracks, and HIPERFACE DSL replaces this with a two-wire digital link that carries power and data. Compatibility with the drive or controller, update rate, cable length, diagnostics, and safety requirements together determine the best fit.

**Related Topics**

- RS-422 and RS-485 physical layer design, termination, and biasing
- Incremental encoder interfaces: TTL/HTL quadrature and 1 Vpp sin/cos interpolation
- Gray code, CRC calculation, and checksum methods for embedded protocols
- Fieldbus encoder profiles (PNO encoder profile, CiA 406 CANopen encoders)
- One-cable technology for servo motors
- Functional safety for motion feedback (IEC 61508, ISO 13849, IEC 61800-5-2)
- Servo drive control cycles, latency compensation, and multi-axis synchronization
- FPGA implementation of BiSS and SSI masters
- Other vendor encoder protocols (for example, Tamagawa, Nikon, Panasonic serial encoders)
- EMC and shielding practices for motor feedback cabling