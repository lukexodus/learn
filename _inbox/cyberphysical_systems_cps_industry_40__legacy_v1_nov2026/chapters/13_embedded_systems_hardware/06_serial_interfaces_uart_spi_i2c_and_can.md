## Serial Interfaces: UART, SPI, I2C, and CAN


Serial interfaces move data one bit at a time over a small number of conductors. In embedded and cyber-physical systems (CPS) they connect microcontrollers to sensors, memories, displays, actuators, radios, and other controllers. Four interfaces dominate: **UART** (asynchronous point-to-point), **SPI** (synchronous, high-speed, master-driven), **I²C** (synchronous, two-wire, multi-device addressed bus), and **CAN** (differential, multi-master, priority-arbitrated fieldbus for robust distributed control). This reference covers the electrical layer, framing, timing math, configuration, error handling, and selection criteria of each.

---

### Serial Communication Fundamentals

**Key Points**

- **Serial versus parallel:** serial links use fewer pins and avoid skew between lines, and they scale to higher clock rates and longer distances than wide parallel buses.
- **Synchronous versus asynchronous:**
  - **Synchronous** links (SPI, I²C) carry a shared clock, so the receiver samples on clock edges.
  - **Asynchronous** links (UART) have no clock line. Both ends use pre-agreed baud rates and resynchronize on each start bit.
  - CAN is asynchronous at the wire level but uses bit-stuffing and continuous resynchronization to keep nodes aligned.
- **Duplex:** *simplex* is one direction only. *Half-duplex* alternates directions on the same wires (I²C, CAN, RS-485). *Full-duplex* transmits both directions at once (UART with separate TX/RX, SPI with MOSI/MISO).
- **Topology:** point-to-point (UART), master with multiple selectable slaves (SPI), multi-drop addressed bus (I²C), multi-master broadcast bus (CAN).
- **Signaling:** single-ended (UART at logic levels, SPI, I²C) is sensitive to ground offset and noise. Differential (CAN, RS-485, RS-422) rejects common-mode noise and suits electrically harsh industrial environments.
- **Bit rate versus baud rate:** *baud* is symbols per second. For binary signaling each symbol is one bit, so baud equals bit rate. Payload throughput is lower than the raw rate because of framing overhead.

Effective throughput with $n_{data}$ payload bits out of $n_{frame}$ transmitted bits at raw rate $R$:

$$R_{eff} = R \cdot \frac{n_{data}}{n_{frame}}$$

```mermaid
flowchart TD
    S["Serial interfaces"] --> A["Asynchronous"]
    S --> Y["Synchronous"]
    A --> UART["UART: point-to-point, 2 wires + GND"]
    A --> CAN["CAN: differential multi-master bus"]
    Y --> SPI["SPI: 4 wires, full-duplex, single master"]
    Y --> I2C["I2C: 2 wires, open-drain, addressed"]
    UART --> RS["RS-232 / RS-485 / RS-422 physical layers"]
    CAN --> CF["Classical CAN / CAN FD / CAN XL"]
```

---

### UART (Universal Asynchronous Receiver/Transmitter)

#### Overview

A UART converts parallel data to a serial bit stream and back. Two lines, **TX** and **RX**, cross-connect between two devices (TX of one to RX of the other) together with a common ground. No clock is transmitted.

#### Frame Format

The line idles **high** (mark). A frame consists of:

1. **Start bit:** one bit time at logic 0 (space), marking the falling edge that synchronizes the receiver.
2. **Data bits:** 5 to 9 bits (8 is typical), **least significant bit first**.
3. **Parity bit (optional):** even or odd parity for single-bit error detection.
4. **Stop bit(s):** 1, 1.5, or 2 bits at logic 1, returning the line to idle.

The common setting "8N1" means 8 data bits, no parity, 1 stop bit, giving 10 bits per byte.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220" width="700" height="220" role="img" font-family="sans-serif" font-size="13">
<title>UART 8N1 Frame (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">UART 8N1 Frame, Byte 0x55 (svg_diagram)</text>
<text x="20" y="80" fill="currentColor">Idle</text>
<polyline points="60,60 100,60 100,140 140,140 140,60 180,60 180,140 220,140 220,60 260,60 260,140 300,140 300,60 340,60 340,140 380,140 380,60 420,60 420,140 460,140 460,60 500,60 500,140 540,140 540,60 640,60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="120" y="170" text-anchor="middle" fill="currentColor">Start</text>
<text x="160" y="170" text-anchor="middle" fill="currentColor">D0</text>
<text x="200" y="170" text-anchor="middle" fill="currentColor">D1</text>
<text x="240" y="170" text-anchor="middle" fill="currentColor">D2</text>
<text x="280" y="170" text-anchor="middle" fill="currentColor">D3</text>
<text x="320" y="170" text-anchor="middle" fill="currentColor">D4</text>
<text x="360" y="170" text-anchor="middle" fill="currentColor">D5</text>
<text x="400" y="170" text-anchor="middle" fill="currentColor">D6</text>
<text x="440" y="170" text-anchor="middle" fill="currentColor">D7</text>
<text x="480" y="170" text-anchor="middle" fill="currentColor">Stop</text>
<text x="160" y="125" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<text x="200" y="125" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="240" y="125" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<text x="280" y="125" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="320" y="125" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<text x="360" y="125" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="400" y="125" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<text x="440" y="125" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="350" y="205" text-anchor="middle" font-size="11" fill="currentColor">0x55 = 01010101b, transmitted LSB first; one bit time per slot</text>
</svg>

#### Baud Rate and Timing

Common baud rates are 9600, 19200, 38400, 57600, 115200, and 921600. The bit time is:

$$T_{bit} = \frac{1}{\text{baud}}$$

**Example:** at 115200 baud, $T_{bit} \approx 8.68\,\mu s$, and one 8N1 frame (10 bits) takes about $86.8\,\mu s$, so the maximum payload rate is about 11.52 kB/s (80% of raw rate).

Many UARTs generate the baud clock by dividing the peripheral clock by an integer, often with a fractional part and oversampling of 16 (or 8):

$$\text{USARTDIV} = \frac{f_{clk}}{16 \cdot \text{baud}}$$

The divider is quantized, which causes a **baud rate error**:

$$\text{error}\,(\%) = \frac{\text{baud}_{actual} - \text{baud}_{target}}{\text{baud}_{target}} \times 100$$

**Example:** $f_{clk} = 16\,\text{MHz}$, target 115200, oversampling 16: $16\times10^6/(16\times115200) = 8.68$. With an integer divider of 9, actual baud $= 16\times10^6/(16\times9) = 111111$, an error of $-3.55\%$. Fractional dividers reduce this to a small fraction of a percent.

**Tolerance budget:** the receiver samples near the middle of each bit and resynchronizes at every start bit, so the accumulated error across a frame must stay below half a bit. For a 10-bit frame, the combined transmitter plus receiver mismatch should stay within roughly $\pm 2$ to $3\%$ in practice. Crystal-based clocks are recommended. RC oscillators can drift beyond this tolerance across temperature.

#### Receiver Operation

- **Oversampling:** the receiver samples the line 16 times per bit (or 8). After detecting the start-bit falling edge, it verifies the start bit at mid-bit, then samples each data bit at its center (often with majority voting over 3 samples to reject glitches).
- **Error flags:**
  - **Framing error:** stop bit read as 0, which indicates a baud mismatch or a line fault.
  - **Parity error:** parity check failed.
  - **Overrun error:** a new byte arrived before software read the previous one.
  - **Noise flag:** disagreement between oversamples.
  - **Break condition:** the line held low for longer than a full frame, sometimes used as a frame delimiter (for example LIN break).
- **Buffers:** hardware FIFOs (for example 16 bytes), plus software ring buffers with interrupt or DMA service, prevent overruns.

#### Parity

Even parity sets the parity bit so the total count of 1s (data plus parity) is even. A single-bit flip is detected, and an even number of flips is not.

$$p_{even} = d_0 \oplus d_1 \oplus \cdots \oplus d_{n-1}$$

#### Flow Control

- **Hardware flow control:** RTS/CTS lines. A device asserts RTS (request to send) when it can receive, and the transmitter waits for CTS.
- **Software flow control:** XON/XOFF characters (0x11/0x13), unsuitable for binary payloads unless escaped.

#### Physical Layers

| Standard | Signaling | Typical range and rate | Notes |
| --- | --- | --- | --- |
| TTL/CMOS UART | Logic levels (3.3 V or 5 V) | Board level, up to Mbit/s | Direct MCU pins |
| RS-232 | Single-ended, about ±3 to ±15 V, **inverted** logic | About 15 m at 19.2 kbit/s or below | Needs a level shifter such as MAX232. Connect TX to RX, not TX to TX. |
| RS-422 | Differential, full-duplex, one driver with up to 10 receivers | Up to about 1200 m at low rates, up to 10 Mbit/s at short range | Point-to-multipoint |
| RS-485 | Differential, half-duplex, multi-drop (up to 32 unit loads, more with modern transceivers) | About 1200 m at 100 kbit/s, about 10 Mbit/s at short range | Industrial standard for Modbus RTU, PROFIBUS, DMX512 |

**RS-485 practice:**

- Use a twisted pair with **120 Ω termination at both ends** of the bus.
- Add fail-safe biasing so the idle line is a defined logic state.
- The driver-enable (DE) pin switches the transceiver between transmit and receive, and many UARTs provide a hardware DE function with programmable assertion and de-assertion times.
- Allow a turnaround guard time before switching from transmit to receive.

#### Example: Polled Transmit and Interrupt Receive (STM32-style)

```c
/* 115200 8N1 on USART2, fPCLK1 = 42 MHz */
RCC->APB1ENR |= RCC_APB1ENR_USART2EN;
USART2->BRR  = 42000000UL / 115200UL;          /* = 364.58 -> 365 (oversampling 16) */
USART2->CR1  = USART_CR1_TE | USART_CR1_RE | USART_CR1_RXNEIE | USART_CR1_UE;
NVIC_EnableIRQ(USART2_IRQn);

void uart_putc(char c) {
    while (!(USART2->SR & USART_SR_TXE)) { }   /* wait for TX data register empty */
    USART2->DR = c;
}

#define RB_SIZE 128
static volatile uint8_t rb[RB_SIZE];
static volatile uint16_t head = 0, tail = 0;

void USART2_IRQHandler(void) {
    uint32_t sr = USART2->SR;
    if (sr & USART_SR_RXNE) {
        uint8_t b = (uint8_t)USART2->DR;       /* reading DR clears RXNE */
        uint16_t next = (head + 1) % RB_SIZE;
        if (next != tail) { rb[head] = b; head = next; }  /* drop byte if full */
    }
    if (sr & (USART_SR_ORE | USART_SR_FE | USART_SR_NE)) {
        (void)USART2->DR;                      /* read DR to clear error flags (family specific) */
    }
}
```

**Output:** incoming bytes accumulate in a ring buffer, and `uart_putc` transmits one byte per call. The BRR value is $42\times10^6/115200 \approx 364.6$, rounded to 365 (about $-0.1\%$ error). Register layout and flag-clear sequences differ across STM32 families and other vendors.

#### Example: Linux and Python Host Side

```python
import serial  # pyserial

with serial.Serial("/dev/ttyUSB0", baudrate=115200, bytesize=8,
                   parity=serial.PARITY_NONE, stopbits=1, timeout=1.0) as port:
    port.write(b"AT\r\n")
    print(port.readline())
```

#### Protocols Built on UART

Modbus RTU (RS-485), NMEA 0183 (GPS), DMX512, LIN (single-wire automotive), SDI-12 (environmental sensors), AT-command modems, and MIDI (31.25 kbaud current loop).

#### UART Limitations

- Point-to-point only, unless a bus physical layer (RS-485) and an addressing protocol are added.
- No built-in addressing, acknowledgment, or error correction beyond optional parity.
- Both ends must be configured with matching baud rate and format.

---

### SPI (Serial Peripheral Interface)

#### Overview

SPI is a synchronous, full-duplex, single-master serial bus with four signals:

| Signal | Alternate names | Direction | Function |
| --- | --- | --- | --- |
| SCLK | SCK, CLK | Master to slave | Serial clock |
| MOSI | SDO (master), SDI (slave), COPI | Master to slave | Data to slave |
| MISO | SDI (master), SDO (slave), CIPO | Slave to master | Data to master |
| CS / SS | NSS, CSn | Master to slave | Chip select, usually active low |

Each slave requires its own chip-select line (or a daisy-chain or decoder arrangement). Unselected slaves must release MISO (high impedance) so they do not contend with the selected slave.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" font-family="sans-serif" font-size="13">
<title>SPI Master with Three Slaves (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">SPI Bus: One Master, Three Slaves (svg_diagram)</text>
<rect x="30" y="80" width="130" height="150" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="110" text-anchor="middle" fill="currentColor">Master</text>
<text x="95" y="135" text-anchor="middle" font-size="11" fill="currentColor">SCLK / MOSI / MISO</text>
<text x="95" y="175" text-anchor="middle" font-size="11" fill="currentColor">CS0 / CS1 / CS2</text>
<line x1="160" y1="100" x2="500" y2="100" stroke="currentColor" stroke-width="2" />
<line x1="160" y1="120" x2="500" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="160" y1="140" x2="500" y2="140" stroke="currentColor" stroke-width="2" />
<text x="510" y="104" font-size="11" fill="currentColor">SCLK</text>
<text x="510" y="124" font-size="11" fill="currentColor">MOSI</text>
<text x="510" y="144" font-size="11" fill="currentColor">MISO</text>
<rect x="240" y="60" width="0" height="0" fill="none" />
<rect x="300" y="190" width="90" height="45" fill="none" stroke="currentColor" stroke-width="2" />
<text x="345" y="217" text-anchor="middle" fill="currentColor">Slave 0</text>
<rect x="400" y="190" width="90" height="45" fill="none" stroke="currentColor" stroke-width="2" />
<text x="445" y="217" text-anchor="middle" fill="currentColor">Slave 1</text>
<rect x="500" y="190" width="90" height="45" fill="none" stroke="currentColor" stroke-width="2" />
<text x="545" y="217" text-anchor="middle" fill="currentColor">Slave 2</text>
<line x1="330" y1="100" x2="330" y2="190" stroke="currentColor" stroke-width="1" />
<line x1="430" y1="100" x2="430" y2="190" stroke="currentColor" stroke-width="1" />
<line x1="530" y1="100" x2="530" y2="190" stroke="currentColor" stroke-width="1" />
<polyline points="160,180 200,180 200,255 345,255 345,235" fill="none" stroke="currentColor" stroke-width="2" />
<polyline points="160,195 215,195 215,268 445,268 445,235" fill="none" stroke="currentColor" stroke-width="2" />
<polyline points="160,210 230,210 230,281 545,281 545,235" fill="none" stroke="currentColor" stroke-width="2" />
<text x="240" y="250" font-size="11" fill="currentColor">CS0</text>
<text x="250" y="264" font-size="11" fill="currentColor">CS1</text>
<text x="260" y="277" font-size="11" fill="currentColor">CS2</text>
</svg>

#### Clock Polarity and Phase (Modes 0 to 3)

Two parameters define when data is driven and sampled:

- **CPOL (clock polarity):** idle level of SCLK (0 = low, 1 = high).
- **CPHA (clock phase):** 0 = data is sampled on the **first** (leading) clock edge and shifted out on the trailing edge. 1 = data is sampled on the **second** (trailing) edge.

| Mode | CPOL | CPHA | Idle clock | Sample edge |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | Low | Rising |
| 1 | 0 | 1 | Low | Falling |
| 2 | 1 | 0 | High | Falling |
| 3 | 1 | 1 | High | Rising |

The master and slave **must** use the same mode. The slave datasheet specifies which mode it supports, and a mismatch produces shifted or garbled data.

#### Transfer Operation

1. The master pulls the slave's CS low.
2. The master generates 8 (or 16, 32, and so on) clock pulses. On every clock cycle one bit moves master to slave on MOSI and one bit moves slave to master on MISO (simultaneously, using two shift registers joined in a ring).
3. The master releases CS high. Many devices treat the CS rising edge as the command or frame terminator.

Because reading and writing occur together, to read from a slave the master sends a command byte (and address), then clocks out dummy bytes while capturing the slave's reply.

```mermaid
sequenceDiagram
    participant M as Master
    participant S as Slave (CS0)
    M->>S: CS0 low
    M->>S: MOSI = 0x03 (READ cmd), MISO = don't care
    M->>S: MOSI = address byte(s)
    loop for each byte to read
        M->>S: MOSI = 0x00 (dummy), 8 SCLK pulses
        S-->>M: MISO = data byte
    end
    M->>S: CS0 high
```

#### Speed and Timing

- Clock rates range from hundreds of kHz to tens of MHz (over 100 MHz with QSPI/OSPI and careful layout).
- The SPI clock is derived from the peripheral clock through a prescaler:

$$f_{SCLK} = \frac{f_{periph}}{2^{k}}, \quad k = 1, 2, \ldots$$

(the allowed divisor set is peripheral specific).

- **Transfer time** for $n$ bytes at $f_{SCLK}$, ignoring inter-byte gaps:

$$t = \frac{8n}{f_{SCLK}}$$

**Example:** reading 256 bytes at 10 MHz takes about $204.8\,\mu s$, plus command overhead.

- Setup and hold times of slave inputs, slave output delay ($t_{DO}$), and PCB trace delay constrain the maximum frequency, especially for MISO at high speed. [Inference] At high clock rates, the round-trip propagation delay on MISO can push sampling past the valid data window, and some controllers provide a "sample point delay" or MISO-latching option to compensate.

#### Variants

| Variant | Description |
| --- | --- |
| 3-wire SPI | Bidirectional single data line (half-duplex) |
| Dual / Quad / Octal SPI (QSPI, OSPI) | Uses 2, 4, or 8 data lines for higher throughput, common for external NOR flash, PSRAM, and memory-mapped XIP |
| Daisy-chain | Slaves connected in a ring (MISO of one to MOSI of the next) with a shared CS, used by shift registers and LED drivers |
| Microwire | National Semiconductor predecessor, subset of SPI |
| I²S | Audio bus with similar signaling but distinct framing |

#### Advantages and Limitations

- **Advantages:** simple hardware, high speed, full-duplex, no addressing overhead, no pull-ups required (push-pull drivers), and arbitrary word lengths.
- **Limitations:** one CS per slave increases pin count, no hardware acknowledgment (the master cannot tell if a slave is present), no standard error detection, short-distance board-level links only, and no formal standard (devices differ in details).

#### Example: SPI Read of a Register (Arduino-style)

```cpp
#include <SPI.h>
const int CS_PIN = 10;

uint8_t readReg(uint8_t reg) {
  SPI.beginTransaction(SPISettings(4000000, MSBFIRST, SPI_MODE0));
  digitalWrite(CS_PIN, LOW);
  SPI.transfer(reg | 0x80);        /* many sensors: MSB = 1 means read */
  uint8_t value = SPI.transfer(0x00);   /* clock out dummy byte, capture reply */
  digitalWrite(CS_PIN, HIGH);
  SPI.endTransaction();
  return value;
}

void setup() {
  pinMode(CS_PIN, OUTPUT);
  digitalWrite(CS_PIN, HIGH);
  SPI.begin();
}
```

**Output:** `readReg(0x0F)` returns the device's identification register if the slave uses the common "MSB = read" convention. Address bit conventions and modes vary by device.

#### Example: DMA-Driven SPI Transfer Pattern

For bulk transfers (displays, ADCs, flash), configure two DMA channels: one moving a TX buffer to the SPI data register, the other moving the SPI data register into an RX buffer. The CPU starts the transfer and is interrupted at completion. When only transmitting, the RX channel should still drain the receive register to prevent overrun.

---

### I²C (Inter-Integrated Circuit)

#### Overview

I²C (also written I2C or IIC) is a two-wire, synchronous, half-duplex, multi-master, multi-slave bus using:

- **SDA:** serial data
- **SCL:** serial clock

Both lines are **open-drain** (open-collector) and pulled up to $V_{DD}$ by external resistors. Any device can pull a line low, and only the pull-ups bring it high, which implements a **wired-AND** and makes arbitration and clock stretching possible.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" width="640" height="280" role="img" font-family="sans-serif" font-size="13">
<title>I2C Bus Topology (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">I2C Bus with Pull-ups (svg_diagram)</text>
<line x1="60" y1="60" x2="600" y2="60" stroke="currentColor" stroke-width="2" />
<text x="40" y="64" text-anchor="end" fill="currentColor">VDD</text>
<rect x="110" y="75" width="14" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="135" y="100" font-size="11" fill="currentColor">Rp</text>
<line x1="117" y1="60" x2="117" y2="75" stroke="currentColor" stroke-width="2" />
<rect x="170" y="75" width="14" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="195" y="100" font-size="11" fill="currentColor">Rp</text>
<line x1="177" y1="60" x2="177" y2="75" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="140" x2="600" y2="140" stroke="currentColor" stroke-width="2" />
<text x="40" y="144" text-anchor="end" fill="currentColor">SDA</text>
<line x1="60" y1="170" x2="600" y2="170" stroke="currentColor" stroke-width="2" />
<text x="40" y="174" text-anchor="end" fill="currentColor">SCL</text>
<line x1="117" y1="115" x2="117" y2="140" stroke="currentColor" stroke-width="2" />
<line x1="177" y1="115" x2="177" y2="170" stroke="currentColor" stroke-width="2" />
<rect x="240" y="200" width="100" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="290" y="230" text-anchor="middle" fill="currentColor">Master</text>
<rect x="370" y="200" width="100" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="420" y="223" text-anchor="middle" fill="currentColor">Slave</text>
<text x="420" y="240" text-anchor="middle" font-size="11" fill="currentColor">addr 0x48</text>
<rect x="500" y="200" width="100" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="550" y="223" text-anchor="middle" fill="currentColor">Slave</text>
<text x="550" y="240" text-anchor="middle" font-size="11" fill="currentColor">addr 0x50</text>
<line x1="270" y1="140" x2="270" y2="200" stroke="currentColor" stroke-width="1" />
<line x1="310" y1="170" x2="310" y2="200" stroke="currentColor" stroke-width="1" />
<line x1="400" y1="140" x2="400" y2="200" stroke="currentColor" stroke-width="1" />
<line x1="440" y1="170" x2="440" y2="200" stroke="currentColor" stroke-width="1" />
<line x1="530" y1="140" x2="530" y2="200" stroke="currentColor" stroke-width="1" />
<line x1="570" y1="170" x2="570" y2="200" stroke="currentColor" stroke-width="1" />
</svg>

#### Bus Speeds

| Mode | Maximum bit rate |
| --- | --- |
| Standard-mode (Sm) | 100 kbit/s |
| Fast-mode (Fm) | 400 kbit/s |
| Fast-mode Plus (Fm+) | 1 Mbit/s |
| High-speed mode (Hs) | 3.4 Mbit/s |
| Ultra-fast mode (UFm) | 5 Mbit/s, unidirectional push-pull |

#### Protocol

- **START condition:** SDA falls while SCL is high. **STOP condition:** SDA rises while SCL is high. **Data** on SDA may change only while SCL is low and must be stable while SCL is high.
- **Address frame:** the master sends a **7-bit** slave address (10-bit addressing is also defined) followed by a **R/W bit** (0 = write, 1 = read). The 7-bit address `0x48` appears on the wire as `0x90` for write and `0x91` for read.
- **ACK/NACK:** after every 8 data bits, the receiver pulls SDA low during the 9th clock to **acknowledge**. A high level (NACK) indicates no device present, busy device, invalid data, or (for master receivers) the end of the read.
- **Repeated START:** the master issues a new START without a STOP, keeping bus ownership. It is used to switch from writing a register pointer to reading data atomically.
- **Multi-byte transfers:** many devices auto-increment their internal register pointer after each byte.
- **Reserved addresses:** `0x00` (general call), `0x01` to `0x07`, and `0x78` to `0x7F` are reserved, so usable 7-bit addresses are roughly 112. Many chips expose 1 to 3 address-select pins to allow several identical devices.

```mermaid
sequenceDiagram
    participant M as Master
    participant S as Slave 0x48
    M->>S: START
    M->>S: Address 0x48 + W (0)
    S-->>M: ACK
    M->>S: Register pointer 0x00
    S-->>M: ACK
    M->>S: REPEATED START
    M->>S: Address 0x48 + R (1)
    S-->>M: ACK
    S-->>M: Data byte 1
    M->>S: ACK
    S-->>M: Data byte 2
    M->>S: NACK
    M->>S: STOP
```

#### Electrical Design: Pull-up Resistors

The rise time is set by pull-up resistance and total bus capacitance $C_b$ (devices, traces, connectors). For an RC charging from $0.3V_{DD}$ to $0.7V_{DD}$:

$$t_r = 0.8473\, R_p\, C_b$$

The I²C specification limits rise time to 1000 ns (Sm), 300 ns (Fm), and 120 ns (Fm+), and limits bus capacitance to 400 pF (Sm and Fm). This gives the maximum pull-up resistance:

$$R_{p,max} = \frac{t_r}{0.8473\, C_b}$$

The minimum is set by the sink current capability (3 mA for Sm and Fm, per specification) when a device drives the line low ($V_{OL,max} = 0.4\,\text{V}$):

$$R_{p,min} = \frac{V_{DD} - V_{OL,max}}{I_{OL}}$$

**Example:** $V_{DD} = 3.3\,\text{V}$, Fast-mode ($t_r = 300\,\text{ns}$), $C_b = 100\,\text{pF}$:

$$R_{p,max} = \frac{300\times10^{-9}}{0.8473 \times 100\times10^{-12}} \approx 3.54\,\text{k}\Omega, \qquad R_{p,min} = \frac{3.3 - 0.4}{0.003} \approx 967\,\Omega$$

A 2.2 kΩ pull-up lies in the valid range. Higher capacitance needs stronger (smaller) pull-ups or a bus buffer.

#### Arbitration and Clock Stretching

- **Multi-master arbitration:** if two masters start simultaneously, each monitors SDA while transmitting. A master that sends a 1 but sees a 0 has lost arbitration, stops driving, and retries later. The winning master's transmission is not corrupted, because the wired-AND resolves in favor of the lower value (which is the lower address).
- **Clock stretching:** a slave that needs more time holds SCL low after the master releases it, and the master must wait until SCL actually goes high. Some MCU peripherals (and some software bit-bang implementations) handle this poorly, which is a common source of hangs.
- **Bus recovery:** if a slave is left holding SDA low (for example after a master reset mid-transfer), the master can toggle SCL up to 9 times until the slave releases SDA, then issue a STOP.

#### Example: Reading a Temperature Register (Arduino/Wire)

```cpp
#include <Wire.h>
const uint8_t ADDR = 0x48;      // 7-bit address, e.g., TMP102-style sensor

int16_t readTemp() {
  Wire.beginTransmission(ADDR);
  Wire.write(0x00);             // register pointer: temperature
  if (Wire.endTransmission(false) != 0) return INT16_MIN;   // repeated start, check ACK
  if (Wire.requestFrom(ADDR, (uint8_t)2) != 2) return INT16_MIN;
  uint8_t msb = Wire.read();
  uint8_t lsb = Wire.read();
  return (int16_t)((msb \<\< 8) | lsb) \>\> 4;   // 12-bit signed value, 0.0625 C per LSB
}

void setup() { Wire.begin(); Wire.setClock(400000); }
```

**Output:** for a TMP102-style device, a raw value of 400 corresponds to $400 \times 0.0625 = 25.0\,°\text{C}$. The data format differs among sensors.

#### Bus Scanner Pattern

A scanner tries each address from `0x08` to `0x77`, issuing a write with zero data bytes, and records addresses that return ACK. This is a standard way to verify wiring and discover device addresses.

#### Related Two-Wire Protocols and Extensions

- **SMBus:** I²C-derived protocol with stricter timing (10 to 100 kHz), timeouts, and packet error checking (PEC, CRC-8), used in PC and battery systems.
- **PMBus:** power management protocol layered on SMBus.
- **I3C:** MIPI successor with push-pull data phases, in-band interrupts, dynamic address assignment, and speeds up to 12.5 Mbit/s in SDR mode.

#### Advantages and Limitations

- **Advantages:** only two wires regardless of the number of devices, built-in addressing and acknowledgment, multi-master support, and widespread device availability.
- **Limitations:** slower than SPI, limited bus capacitance (short distances, typically under a meter or so on board or short cable), address conflicts between identical parts (mitigated by address pins or an I²C multiplexer such as the TCA9548A), no built-in error detection beyond ACK, and sensitivity to pull-up selection and bus hangs.

---

### CAN (Controller Area Network)

#### Overview

CAN is a robust, differential, message-based, multi-master serial bus standardized in **ISO 11898**. It was developed by Bosch for automotive use and is widely used in industrial automation, robotics, medical equipment, and machinery (CANopen, DeviceNet, J1939, NMEA 2000). Nodes do not have addresses: messages carry an **identifier** describing the content, and every node receives every frame and decides by filter whether to accept it.

#### Physical Layer (ISO 11898-2, High-Speed CAN)

- **Two wires:** CAN_H and CAN_L, a twisted pair carrying a differential signal.
- **Bus states:**
  - **Recessive (logic 1):** CAN_H ≈ CAN_L ≈ 2.5 V (differential about 0 V), which is the idle state.
  - **Dominant (logic 0):** CAN_H ≈ 3.5 V and CAN_L ≈ 1.5 V (differential about 2 V).
- A dominant bit overrides a recessive bit, which is the basis of non-destructive arbitration (wired-AND).
- **Termination:** a **120 Ω resistor at each end** of the bus gives about 60 Ω measured between CAN_H and CAN_L with the bus powered down. The bus is a line topology with short stubs, not a star or ring.
- **Transceiver:** a transceiver IC (for example TJA1050, MCP2551, SN65HVD230 for 3.3 V) sits between the controller's TX/RX pins and the bus.
- **Common-mode range and fault protection:** transceivers tolerate large common-mode offsets (typically −2 V to +7 V or wider) and often include bus-fault protection, which suits noisy environments.

```mermaid
flowchart LR
    N1["Node 1: MCU + CAN controller + transceiver"] --- BUS
    N2["Node 2: MCU + CAN controller + transceiver"] --- BUS
    N3["Node 3: MCU + CAN controller + transceiver"] --- BUS
    BUS["CAN_H / CAN_L twisted pair, 120 ohm at both ends"]
```

#### Bit Rate and Bus Length

Classical CAN supports up to **1 Mbit/s**. Bus length is limited because arbitration requires a bit to propagate to the farthest node and back within roughly the first part of the bit time.

| Bit rate | Typical maximum bus length (approximate) |
| --- | --- |
| 1 Mbit/s | About 40 m |
| 500 kbit/s | About 100 m |
| 250 kbit/s | About 250 m |
| 125 kbit/s | About 500 m |
| 50 kbit/s | About 1000 m |

These values depend on cable quality, transceiver delay, and sample point selection, so treat them as guidelines.

#### Bit Timing

A CAN bit time is divided into **time quanta (TQ)** in four segments:

$$t_{bit} = t_{Sync} + t_{PropSeg} + t_{PhaseSeg1} + t_{PhaseSeg2}$$

- **SyncSeg:** always 1 TQ, where edges are expected.
- **PropSeg:** compensates for physical propagation delay.
- **PhaseSeg1 and PhaseSeg2:** buffer segments that hardware resynchronization lengthens or shortens by up to the **synchronization jump width (SJW)**.
- **Sample point:** located at the end of PhaseSeg1. A sample point of about 75% to 87.5% of the bit time is typical.

The TQ is derived from the controller clock with a prescaler $BRP$:

$$t_q = \frac{BRP}{f_{clk}}, \qquad \text{bit rate} = \frac{1}{t_{bit}} = \frac{f_{clk}}{BRP \cdot (1 + T_{seg1} + T_{seg2})}$$

where $T_{seg1} = PropSeg + PhaseSeg1$ and $T_{seg2} = PhaseSeg2$, both in TQ.

$$\text{sample point} = \frac{1 + T_{seg1}}{1 + T_{seg1} + T_{seg2}}$$

**Example:** $f_{clk} = 42\,\text{MHz}$, target 500 kbit/s. Choose $BRP = 6$ (TQ = 142.9 ns) giving 14 TQ per bit: $42\times10^6/(6\times14) = 500\,\text{kbit/s}$. With $T_{seg1} = 11$ and $T_{seg2} = 2$, the sample point is $12/14 = 85.7\%$.

All nodes on a bus must be configured for the same bit rate, and similar sample points. A mismatch causes error frames.

#### Message Frames

**Classical CAN data frame (CAN 2.0A, 11-bit identifier, "standard frame"):**

| Field | Size (bits) | Purpose |
| --- | --- | --- |
| SOF | 1 | Start of frame, dominant |
| Identifier | 11 | Message identity and **priority** (lower value means higher priority) |
| RTR | 1 | Remote transmission request (0 for data frames) |
| IDE | 1 | Identifier extension (0 for standard frames) |
| r0 | 1 | Reserved |
| DLC | 4 | Data length code, 0 to 8 bytes |
| Data | 0 to 64 | Payload, up to 8 bytes |
| CRC | 15 + 1 delimiter | Cyclic redundancy check |
| ACK | 1 + 1 delimiter | Receivers drive dominant if the frame was received correctly |
| EOF | 7 | End of frame, recessive |
| IFS | 3 | Intermission before the next frame |

- **Extended frame (CAN 2.0B):** 29-bit identifier (11 base + 18 extension bits), indicated by IDE = 1, used by J1939 and CANopen extended messages.
- **Remote frame:** requests transmission of a data frame with the same identifier, with no data field (rarely used in modern designs).
- **Error frame:** six dominant bits (active error flag) followed by an error delimiter, which intentionally violates the stuffing rule so every node notices.
- **Overload frame:** requests extra delay between frames.

**Bit stuffing:** after five consecutive bits of the same polarity, the transmitter inserts one bit of opposite polarity, giving guaranteed edges for resynchronization. The receiver removes the stuffed bit. In the worst case stuffing adds about 20% overhead to the stuffed portion of the frame.

#### Frame Length and Bus Load

The length of a standard-frame data frame with $n$ data bytes before stuffing is:

$$L_{unstuffed} = 44 + 8n \ \text{bits}$$

(SOF through CRC delimiter, ACK, and EOF, excluding intermission). The worst-case stuffed length for 11-bit identifiers is:

$$L_{max} = 44 + 8n + \left\lfloor \frac{34 + 8n - 1}{4} \right\rfloor$$

adding the 3-bit intermission gives $L_{max} + 3$ bits occupied on the bus.

**Example:** 8-byte payload: $44 + 64 = 108$ bits, worst-case stuffing adds $\lfloor 97/4 \rfloor = 24$ bits, for 132 bits (135 with intermission). At 500 kbit/s, the worst-case frame time is $135/500000 = 270\,\mu s$, and the best case is about $111 \times 2\,\mu s = 222\,\mu s$.

Bus utilization for messages of $L_i$ bits at period $T_i$:

$$U = \frac{1}{R}\sum_i \frac{L_i}{T_i}$$

where $R$ is the bit rate. Good practice keeps average utilization well below the level at which worst-case latency becomes unacceptable (commonly targets of about 30% to 50%, depending on the application and on a schedulability analysis).

#### Arbitration

When the bus is idle, any node may start transmitting. If two or more start simultaneously, each transmits its identifier bit by bit while reading the bus. A node that sends **recessive** but reads **dominant** has lost arbitration and immediately becomes a receiver. The lowest numerical identifier wins without corrupting the frame, so arbitration costs no bandwidth.

**Example:** Node A sends ID `0x100` (001 0000 0000b) and Node B sends ID `0x0F0` (000 1111 0000b). The third identifier bit from the MSB is 1 for A and 0 for B, so B overrides, and A drops out and retries after the frame ends.

**Design consequence:** identifier assignment defines priority, so assign lower IDs to urgent control messages (safety, emergency stop) and higher IDs to diagnostics and logging. Because priorities are fixed, response-time analysis is used to verify that deadlines are met for every message under worst-case interference.

#### Error Detection and Fault Confinement

CAN has several layered error mechanisms:

- **Bit monitoring:** a transmitter compares each sent bit to the bus level, except in the arbitration field and ACK slot.
- **Bit-stuffing check:** six consecutive equal bits signal an error.
- **CRC check:** 15-bit CRC with generator polynomial $x^{15}+x^{14}+x^{10}+x^{8}+x^{7}+x^{4}+x^{3}+1$, Hamming distance 6 for the standard frame.
- **Frame-format check:** fixed-form fields (delimiters, EOF) must be recessive.
- **Acknowledgment check:** the transmitter requires at least one receiver to drive the ACK slot dominant.

On an error, the detecting node transmits an **error frame**, and the original sender retransmits automatically.

**Fault confinement:** each node has a **transmit error counter (TEC)** and **receive error counter (REC)**:

| State | Condition | Behavior |
| --- | --- | --- |
| Error-active | TEC and REC below 128 | Participates normally, sends active (dominant) error flags |
| Error-passive | TEC or REC of 128 or more | Sends passive (recessive) error flags and waits an extra suspend period after transmitting |
| Bus-off | TEC above 255 | Node disconnects from the bus and recovers only after a defined sequence of recessive bits or by software restart |

This mechanism isolates a faulty node so that it cannot block the whole bus indefinitely.

#### Acceptance Filtering

Hardware filters and masks select which identifiers are delivered to the receive FIFO or mailboxes. A typical mask-based filter accepts a frame when:

$$(ID_{rx} \ \&\ \text{mask}) = (ID_{filter} \ \&\ \text{mask})$$

**Example:** filter `0x120` with mask `0x7F0` accepts IDs `0x120` through `0x12F` (low nibble ignored).

#### CAN FD and CAN XL

| Property | Classical CAN | CAN FD (ISO 11898-1:2015) | CAN XL (CiA 610 / ISO 11898-1:2024) |
| --- | --- | --- | --- |
| Max payload | 8 bytes | 64 bytes | 2048 bytes |
| Data phase bit rate | Same as arbitration | Up to about 5 to 8 Mbit/s (transceiver dependent) | Up to 10 Mbit/s and above in the data phase, with dedicated transceivers |
| Arbitration rate | Up to 1 Mbit/s | Up to 1 Mbit/s | Up to about 1 Mbit/s |
| CRC | 15-bit | 17-bit (up to 16 bytes) or 21-bit (above 16 bytes) | Larger CRC with extended protection |
| Extra control bits | None | BRS (bit rate switch), FDF, ESI | Adds priority/ID, SDU type, VCID, and addressing fields |

[Unverified] Achievable data-phase rates depend on transceiver, topology, and cable, and vendor maximums differ. In CAN FD, only the data phase runs at the higher rate, so the arbitration field still limits bus length and topology. Nodes that only support classical CAN cannot share a bus with FD traffic unless they are FD-tolerant.

#### Higher-Layer Protocols

| Protocol | Domain | Purpose |
| --- | --- | --- |
| CANopen (CiA 301) | Industrial automation, medical, robotics | Object dictionary, PDO/SDO, NMT, heartbeat |
| J1939 | Heavy vehicles, marine, agriculture | 29-bit ID with priority and PGN, address claiming |
| DeviceNet | Factory automation | CIP over CAN |
| NMEA 2000 | Marine | Based on J1939 |
| ISO-TP (ISO 15765-2) and UDS (ISO 14229) | Diagnostics | Multi-frame transport for segmented messages and diagnostic services |
| CAN-based safety (CANopen Safety, SAE J1939-76) | Functional safety | Redundancy and end-to-end protection |

Raw CAN has no security (no authentication or encryption), so safety- and security-critical systems add message authentication (for example AUTOSAR SecOC) or network segmentation through gateways. [Inference] Any node with physical bus access can inject frames, so perimeter and gateway design matter in connected industrial equipment.

#### Example: Linux SocketCAN

```bash
# Bring up a CAN interface at 500 kbit/s
sudo ip link set can0 type can bitrate 500000
sudo ip link set up can0

# Send a frame: ID 0x123, 3 data bytes
cansend can0 123#DEADBE

# Receive and print all frames
candump can0

# Send a CAN FD frame (requires FD-capable interface configured with dbitrate)
sudo ip link set can0 type can bitrate 500000 dbitrate 2000000 fd on
cansend can0 123##1AABBCCDD
```

```python
import can  # python-can

bus = can.interface.Bus(channel="can0", interface="socketcan")
msg = can.Message(arbitration_id=0x123, data=[0x11, 0x22, 0x33], is_extended_id=False)
bus.send(msg)
rx = bus.recv(timeout=1.0)
if rx: print(hex(rx.arbitration_id), list(rx.data))
```

**Output:** the frame appears in `candump` as `can0 123 [3] DE AD BE` (format may vary by can-utils version). `rx` is `None` on timeout.

#### Example: Bare-Metal CAN Transmit (STM32 bxCAN-style, conceptual)

```c
CAN_TxHeaderTypeDef tx = {
    .StdId = 0x123, .IDE = CAN_ID_STD, .RTR = CAN_RTR_DATA,
    .DLC = 3, .TransmitGlobalTime = DISABLE
};
uint8_t data[3] = {0x11, 0x22, 0x33};
uint32_t mailbox;

HAL_CAN_Start(&hcan);
if (HAL_CAN_AddTxMessage(&hcan, &tx, data, &mailbox) != HAL_OK) {
    /* no free mailbox or bus fault: handle error */
}
```

**Output:** the controller arbitrates, transmits, and retries automatically on error. Peripheral APIs differ across families (for example FDCAN on newer STM32 parts).

#### CAN Design Checklist

- Verify termination (about 60 Ω across the pair with power off), cable impedance (120 Ω nominal twisted pair), and short stubs (keep stub length well below a fraction of the bit time).
- Use identical bit timing parameters and similar sample points on all nodes.
- Assign identifiers deliberately, keeping priority and message-period analysis in mind.
- Choose transceivers with adequate ESD, common-mode, and fault protection, and consider galvanic isolation in industrial machines.
- Monitor TEC and REC, bus-off events, and bus load in diagnostics.

---

### Comparison of UART, SPI, I²C, and CAN

| Property | UART | SPI | I²C | CAN |
| --- | --- | --- | --- | --- |
| Clocking | Asynchronous | Synchronous (master clock) | Synchronous (master clock) | Asynchronous, self-synchronizing |
| Wires (signals) | 2 (TX, RX) + GND | 4 (SCLK, MOSI, MISO, CS) + 1 CS per extra slave | 2 (SDA, SCL) | 2 (CAN_H, CAN_L) |
| Signaling | Single-ended (RS-485: differential) | Single-ended push-pull | Single-ended open-drain | Differential |
| Duplex | Full (TX/RX) or half (RS-485) | Full | Half | Half |
| Topology | Point-to-point (RS-485: multi-drop) | One master, many slaves | Multi-master, multi-slave | Multi-master bus |
| Addressing | None (RS-485 needs a protocol) | Hardware chip-select | 7/10-bit address | Message identifier, no node address |
| Typical speed | 9.6 kbit/s to a few Mbit/s | 1 to 50+ Mbit/s | 100 kbit/s to 5 Mbit/s (3.4 Mbit/s high-speed) | 10 kbit/s to 1 Mbit/s classical, several Mbit/s data phase with FD |
| Typical distance | Meters (RS-232), 1200 m (RS-485) | Centimeters (board level) | Centimeters to about 1 m | Up to 1000 m at low rates |
| Acknowledgment | No | No | Yes (ACK/NACK per byte) | Yes (ACK slot) |
| Error detection | Parity (optional) | None standard | ACK only (SMBus adds PEC) | CRC, stuffing, bit monitoring, frame check, error counters |
| Arbitration | Not needed | Not needed (single master) | Yes (wired-AND) | Yes (bitwise, non-destructive, by ID) |
| Noise immunity | Low (TTL), medium (RS-485) | Low | Low | High |
| Typical use | Consoles, GPS, modems, Modbus RTU | Flash, ADC, displays, SD, radios | Sensors, EEPROM, RTC, PMICs | Automotive, industrial control, robotics |

**Selection guidelines**

| Requirement | Suggested interface |
| --- | --- |
| Debug console, simple link between two devices | UART |
| Long distance in an electrically noisy plant, multi-drop, simple polling | RS-485 (UART) with Modbus RTU |
| High throughput to flash, ADC, display, or radio on the same PCB | SPI (or QSPI/OSPI for memory-mapped flash) |
| Many low-speed sensors with minimal pins | I²C |
| Distributed real-time control with priorities and robust fault handling | CAN or CAN FD |
| Bigger payloads and higher rates in vehicles or machines | CAN FD or CAN XL |

---

### Integrated Example: Distributed Sensor and Actuator Node

A typical CPS node combines all four interfaces.

1. **I²C** connects low-rate sensors (temperature, IMU, EEPROM for calibration data) to the node MCU.
2. **SPI** connects a high-rate ADC and an external NOR flash for firmware and logging.
3. **UART** provides a service/debug console and a link to a GNSS or cellular modem.
4. **CAN** connects the node to the machine's control network, carrying periodic process data and event messages, with a gateway to Ethernet for IT/OT integration.

```mermaid
flowchart LR
    SENS["I2C sensors + EEPROM"] -- "I2C 400 kHz" --> MCU["Node MCU"]
    ADC["External ADC"] -- "SPI 10 MHz" --> MCU
    FLASH["SPI NOR flash"] -- "SPI / QSPI" --> MCU
    MCU -- "UART 115200" --> DBG["Debug console"]
    MCU -- "UART" --> MODEM["GNSS / cellular modem"]
    MCU -- "CAN transceiver" --> BUS["CAN bus (500 kbit/s)"]
    BUS --> PLC["PLC / controller"]
    BUS --> GW["CAN-Ethernet gateway"]
    GW --> CLOUD["Edge / cloud analytics"]
```

**Key Points**

- Match the interface to the distance, noise environment, and bandwidth of each link instead of using one interface everywhere.
- Use DMA for SPI and UART bulk transfers, and interrupt or DMA-based drivers for I²C, to keep the control loop's timing independent of communication.
- Bound worst-case latency on CAN using response-time analysis, and on shared I²C using transaction-level scheduling (only one task should own the bus at a time, protected by a mutex in an RTOS).
- Add timeouts and recovery logic to every blocking transfer: UART framing and overrun handling, I²C bus recovery, SPI watchdog checks, and CAN bus-off recovery.

---

### Debugging and Verification

| Interface | Typical tools | Common faults |
| --- | --- | --- |
| UART | Logic analyzer with async decoder, oscilloscope, USB-UART adapter | Baud mismatch (framing errors, garbage characters), swapped TX/RX, wrong voltage levels (RS-232 versus TTL), missing common ground |
| SPI | Logic analyzer with SPI decoder | Wrong mode (CPOL/CPHA), CS timing, floating MISO, bit order, excessive clock rate |
| I²C | Logic analyzer with I²C decoder, bus scanner | Missing or wrong pull-ups, address confusion (7-bit versus 8-bit notation), clock-stretching hangs, bus held low |
| CAN | CAN analyzer (for example a USB-CAN adapter), oscilloscope with CAN decode, `candump` | Missing termination, bit-rate mismatch, error frames, bus-off, reversed CAN_H/CAN_L, ground offset |

Signal-integrity measurements (rise time, overshoot, differential amplitude) on an oscilloscope should complement protocol decoding.

---

### Security and Safety Considerations

- **UART and SPI debug ports** are commonly exposed on production boards and can be used for firmware extraction or shell access unless disabled or locked. Disable or protect debug interfaces in deployed products.
- **I²C and SPI buses** can be probed or man-in-the-middled at board level, so sensitive keys should live in a secure element or encrypted storage.
- **CAN** has no authentication and no encryption, so injection, spoofing, and denial-of-service (for example flooding with dominant frames) are possible with bus access. Mitigations include network segmentation, gateways with filtering, message authentication (for example SecOC), and intrusion detection.
- **Functional safety:** for safety-related communication, standards such as IEC 61508 and ISO 26262 call for end-to-end protection (sequence counters, CRC, timeouts) in addition to the link-level checks, because link-level CRCs alone do not detect all systematic or gateway-induced faults.

**Conclusion**

UART, SPI, I²C, and CAN cover complementary needs in embedded CPS hardware. UART gives a simple asynchronous link, and with RS-485 it becomes a long-distance multi-drop bus. SPI provides fast, simple, full-duplex transfers to nearby peripherals. I²C minimizes pin count for addressed, moderate-speed peripherals. CAN delivers deterministic, prioritized, fault-tolerant communication between distributed controllers in noisy environments. Correct use depends on matching electrical design (termination, pull-ups, level shifting), timing parameters (baud, SPI mode, I²C pull-up rise time, CAN bit timing), and protocol-level error handling to the application. Values such as speed limits, distance limits, and register names in this reference are typical and vary by device, transceiver, and family, so always confirm them against the datasheets and reference manuals of the actual components.

**Related Topics**

- Modbus RTU/TCP, CANopen, and J1939 protocol stacks
- LIN, FlexRay, and automotive in-vehicle networks
- Industrial Ethernet: PROFINET, EtherCAT, and EtherNet/IP
- Time-Sensitive Networking (TSN) for deterministic Ethernet
- I3C and high-speed memory interfaces (QSPI, OSPI, eMMC)
- CAN FD and CAN XL migration and gateway design
- Real-time response-time analysis and schedulability of CAN messages
- Signal integrity, EMC design, termination, and isolation for industrial buses