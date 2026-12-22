## Serial and Fieldbus Interfaces (UART, SPI, I2C, CAN, CAN FD, RS485)


### 1. Overview and Motivation

Robots and automation systems are networks of processors, sensors, drivers, and actuators. Firmware reaches those devices through **serial interfaces**, which carry data one bit at a time over a small number of wires. They fall into two broad groups:

- **On-board (chip-to-chip) buses**: SPI and I2C connect an MCU to nearby ICs (IMUs, ADCs, flash, EEPROMs, gate drivers) over centimeters of PCB trace.
- **Inter-board and field buses**: UART, RS-485, CAN, and CAN FD connect controllers, motor drives, and sensor nodes over cables from tens of centimeters to hundreds of meters, in electrically noisy environments.

Choosing and implementing the right interface determines latency, determinism, wiring cost, noise immunity, and diagnosability. Each interface has a distinct **physical layer** (voltage levels, drivers, wiring), **data-link layer** (framing, arbitration, error detection), and often a **higher-layer protocol** (Modbus, CANopen, J1939) that defines message semantics.

**Key Points**

- UART is asynchronous point-to-point framing. RS-485 and RS-232 are *physical layers* commonly carrying UART framing.
- SPI is synchronous, full-duplex, master-driven, and fast, with one chip-select per slave.
- I2C is a two-wire, open-drain, addressed multi-drop bus, with lower speed and clock-stretching and bus-recovery hazards.
- CAN and CAN FD are multi-master, message-oriented, differential buses with priority arbitration, hardware error handling, and strong noise immunity.
- Register names and peripheral behavior are vendor-specific. Concrete code here uses STM32-style APIs, and the concepts transfer to other MCU families. Confirm all values against the device reference manual.

### 2. Comparison and Selection

| Property | UART | RS-485 | SPI | I2C | CAN | CAN FD |
| --- | --- | --- | --- | --- | --- | --- |
| Wires (signal) | 2 (TX, RX) | 2 (A/B, half-duplex) or 4 (full-duplex) | 4+ (SCLK, MOSI, MISO, CS) | 2 (SDA, SCL) | 2 (CANH, CANL) | 2 (CANH, CANL) |
| Clocking | Asynchronous | Asynchronous | Synchronous | Synchronous | Asynchronous (bit-timed) | Asynchronous (dual bit-rate) |
| Signaling | Single-ended | Differential | Single-ended | Single-ended open-drain | Differential | Differential |
| Topology | Point-to-point | Multi-drop bus | Master + multiple slaves | Multi-drop, multi-master | Multi-drop bus, multi-master | Multi-drop bus, multi-master |
| Typical speed | 9.6 kbps to a few Mbps | Up to 10 Mbps short, 100 kbps at 1200 m (guideline) | Up to tens of Mbps | 100 kHz / 400 kHz / 1 MHz | Up to 1 Mbps | Data phase up to 5 Mbps typical (higher with some transceivers) |
| Typical distance | Board or a few meters (TTL), 15 m (RS-232) | Up to ~1200 m | Centimeters | Centimeters to ~1 m | Up to ~1 km at low rates, 40 m at 1 Mbps (guideline) | Shorter at high data rates |
| Addressing | None | Protocol-defined (e.g., Modbus) | Chip select | 7/10-bit address | Message ID (not node address) | Message ID |
| Error detection | Parity, framing | Protocol-defined (CRC) | None in hardware | ACK/NACK only | CRC, ACK, bit monitoring, stuffing, automatic retransmit | CRC-17/21, same mechanisms |
| Max payload/frame | Byte stream | Protocol-defined | Unlimited | Byte stream | 8 bytes | 64 bytes |

```mermaid
flowchart TD
    A["Need a link"] --> B{"Same PCB, few cm?"}
    B -->|"Yes, high throughput"| SPI["SPI"]
    B -->|"Yes, low speed, many devices, few pins"| I2C["I2C"]
    B -->|"No, cable between nodes"| C{"Multi-node with priority and error handling?"}
    C -->|"Yes, up to 8 bytes per frame"| CAN["CAN"]
    C -->|"Yes, larger payloads or faster data"| CANFD["CAN FD"]
    C -->|"No"| D{"Long distance or noisy?"}
    D -->|"Yes, multi-drop"| RS485["RS-485 + UART framing"]
    D -->|"No, point-to-point"| UART["UART (TTL or RS-232)"]
```

### 3. UART

#### 3.1 Frame format

A **Universal Asynchronous Receiver/Transmitter (UART)** sends bytes with no shared clock. The idle line is high. A frame consists of:

1. **Start bit** (low), which lets the receiver synchronize.
2. **Data bits** (5 to 9, most commonly 8), least significant bit first.
3. Optional **parity bit** (even, odd, or none).
4. **Stop bit(s)** (1, 1.5, or 2, high).

The shorthand **8N1** means 8 data bits, no parity, 1 stop bit, which occupies 10 bit times per byte.

$$t_{bit} = \frac{1}{baud}$$



$$\text{Throughput}_{8N1} = \frac{baud}{10}\ \text{bytes/s}$$

At 115200 baud, throughput is 11520 bytes/s, and one byte takes about $86.8\ \mu s$ on the wire. Real throughput is lower once protocol overhead and inter-frame gaps are counted.

#### 3.2 Baud rate generation and tolerance

The receiver samples each bit near its center, typically using 16x or 8x oversampling. Both ends derive their baud rate from independent clocks, so the accumulated timing error over a frame must remain below about half a bit time at the last sampled bit. For a 10-bit frame the practical limit is a combined transmitter-plus-receiver error of a few percent (roughly 2 to 3%), and lower is preferred. Actual limits depend on the receiver's sampling scheme (verify in the reference manual).

For an STM32-style UART with 16x oversampling:

$$BRR = \frac{f_{PCLK}}{baud}, \qquad baud_{actual} = \frac{f_{PCLK}}{BRR}$$



$$error\,(\%) = \frac{baud_{actual} - baud_{target}}{baud_{target}} \times 100$$

**Example**

With $f_{PCLK} = 84$ MHz and a target of 115200 baud:

$$BRR = \frac{84\,000\,000}{115200} = 729.17 \Rightarrow 729$$



$$baud_{actual} = \frac{84\,000\,000}{729} \approx 115226 \quad\Rightarrow\quad error \approx +0.022\%$$

**Output**

```plaintext
BRR = 729 (0x2D9), actual baud = 115226, error = +0.022 %  -> acceptable
```

Crystal-less MCUs using internal RC oscillators can drift with temperature and voltage, which may cause errors at higher baud rates. Use a crystal or a calibrated clock source when the link must be reliable across temperature.

#### 3.3 Polled and interrupt-driven driver

```c
void uart2_init(uint32_t pclk, uint32_t baud)
{
    RCC->APB1ENR |= RCC_APB1ENR_USART2EN;
    /* PA2 (TX) and PA3 (RX) set to alternate function AF7 in GPIOA elsewhere */
    USART2->BRR = pclk / baud;
    USART2->CR1 = USART_CR1_TE | USART_CR1_RE | USART_CR1_RXNEIE | USART_CR1_UE;
    NVIC_SetPriority(USART2_IRQn, 6U);
    NVIC_EnableIRQ(USART2_IRQn);
}

/* Ring buffers: single-producer / single-consumer, sizes are powers of two */
#define RX_SZ 256U
static volatile uint8_t  rx_buf[RX_SZ];
static volatile uint16_t rx_head, rx_tail;

void USART2_IRQHandler(void)
{
    uint32_t sr = USART2->SR;
    if (sr & (USART_SR_ORE | USART_SR_FE | USART_SR_NE | USART_SR_PE)) {
        (void)USART2->DR;                       /* reading SR then DR clears these flags on this family */
        g_uart_errors++;
        return;
    }
    if (sr & USART_SR_RXNE) {
        uint8_t b = (uint8_t)USART2->DR;
        uint16_t next = (uint16_t)((rx_head + 1U) & (RX_SZ - 1U));
        if (next != rx_tail) { rx_buf[rx_head] = b; rx_head = next; }
        else                 { g_rx_overflow++; }
    }
}
```

The status bits to monitor are **overrun** (a new byte arrived before the previous one was read), **framing error** (stop bit not detected, often a baud mismatch or line break), **noise error**, and **parity error**. Count them as diagnostics.

#### 3.4 DMA reception with idle-line detection

DMA (Direct Memory Access) is a bus-master hardware block that moves data between peripherals and memory without CPU involvement. Per-byte interrupts consume CPU at high baud rates. A common pattern is to run DMA in circular mode into a buffer and use the UART **IDLE line interrupt** (raised after one frame time of silence) to detect the end of a variable-length message.

```c
#define DMA_RX_SZ 512U
static uint8_t dma_rx[DMA_RX_SZ];
static uint16_t last_pos;

void uart_rx_process_idle(void)                 /* called from the IDLE interrupt */
{
    uint16_t pos = (uint16_t)(DMA_RX_SZ - DMA1_Stream5->NDTR);   /* bytes written so far */
    if (pos != last_pos) {
        if (pos > last_pos) {
            parse_bytes(&dma_rx[last_pos], (uint16_t)(pos - last_pos));
        } else {                                /* wrapped around end of the buffer */
            parse_bytes(&dma_rx[last_pos], (uint16_t)(DMA_RX_SZ - last_pos));
            if (pos > 0U) parse_bytes(&dma_rx[0], pos);
        }
        last_pos = pos;
    }
}
```

Add half-transfer and transfer-complete callbacks as well, so that a continuous stream with no idle gaps is still drained before the circular buffer wraps over unread data.

#### 3.5 Flow control and related options

- **Hardware flow control (RTS/CTS)** prevents the transmitter from overrunning a slow receiver. It requires two extra wires.
- **Software flow control (XON/XOFF)** uses in-band control bytes and is unsuitable for binary data unless escaped.
- **LIN mode, IrDA, smartcard, and single-wire half-duplex** modes are available on some UARTs.
- **Break detection** (line held low longer than a frame) is used for synchronization (LIN) or for signaling frame starts.
- **Driver-enable output (DE)**: some UARTs assert a pin automatically around transmission for RS-485 transceivers, as covered below.

#### 3.6 UART framing for binary protocols

A raw byte stream has no message boundaries. Robotics links such as a host-to-motor-controller UART typically add:

| Element | Purpose |
| --- | --- |
| Start marker or delimiter | Resynchronize after corruption |
| Length field | Know how many bytes to expect |
| Message ID / type | Dispatch to the correct handler |
| Sequence number | Detect loss and duplication |
| CRC (16 or 32 bit) | Detect corruption |
| Escaping or COBS | Guarantee the delimiter does not appear inside the payload |

**Consistent Overhead Byte Stuffing (COBS)** removes all zero bytes from the payload by encoding them into a length-linked structure, so a zero byte can be used as an unambiguous frame delimiter. The overhead is at most one byte per 254 payload bytes plus a constant.

```c
size_t cobs_encode(const uint8_t *in, size_t len, uint8_t *out)
{
    size_t read = 0, write = 1, code_pos = 0;
    uint8_t code = 1;
    while (read < len) {
        if (in[read] == 0U) {
            out[code_pos] = code; code = 1; code_pos = write++;
        } else {
            out[write++] = in[read];
            if (++code == 0xFFU) { out[code_pos] = code; code = 1; code_pos = write++; }
        }
        read++;
    }
    out[code_pos] = code;
    return write;                               /* caller appends 0x00 as the frame delimiter */
}
```

CRC-16 (Modbus variant, polynomial `0xA001` reflected, initial value `0xFFFF`):

```c
uint16_t crc16_modbus(const uint8_t *d, size_t n)
{
    uint16_t crc = 0xFFFFU;
    while (n--) {
        crc ^= *d++;
        for (int i = 0; i < 8; i++)
            crc = (crc & 1U) ? (uint16_t)((crc >> 1) ^ 0xA001U) : (uint16_t)(crc >> 1);
    }
    return crc;
}
```

Table-driven or hardware CRC peripherals are faster where available.

### 4. RS-232 and RS-485 Physical Layers

#### 4.1 RS-232 versus TTL UART

MCU UART pins use logic levels (0 V and 3.3 V or 5 V). **RS-232** uses bipolar voltages (about ±3 to ±15 V, with logic 1 as a negative voltage) and needs a level-shifter IC (e.g., MAX232-class). It is single-ended and susceptible to noise, so it is suited to short point-to-point links (up to about 15 m at standard rates).

#### 4.2 RS-485 (TIA/EIA-485)

**RS-485** carries the same UART framing on a **differential pair** (A and B), giving strong common-mode noise rejection, long cable runs, and multi-drop operation.

- Receivers interpret a differential voltage above about +200 mV as one logic state and below -200 mV as the other.
- The standard allows up to 32 unit loads on a bus. Low-unit-load transceivers (1/4, 1/8 UL) support more nodes (up to 256 in the standard case).
- **Half-duplex (2-wire)** shares the pair between transmit and receive, so only one node may drive at a time. **Full-duplex (4-wire)** uses separate pairs and suits a master with polled slaves.
- **Termination**: place a resistor matching the cable characteristic impedance (typically 120 Ω) at **both physical ends** of the bus only, not at intermediate nodes.
- **Fail-safe biasing**: when no driver is active the bus floats. Pull-up on A and pull-down on B (or transceivers with built-in fail-safe) keep the idle state defined so receivers do not interpret noise as data.
- **Topology**: daisy-chain (line) with short stubs. Star and long-stub topologies cause reflections.
- **Ground reference**: the differential pair alone does not bound the common-mode voltage. A ground conductor, or isolation, is required between nodes on different power domains. Isolated transceivers protect against ground potential differences in industrial installations.

```mermaid
flowchart LR
    M["Master MCU + UART"] --- T1["RS-485 transceiver"]
    T1 ---|"A/B twisted pair"| BUS(("Bus"))
    BUS --- T2["Transceiver"] --- S1["Slave 1 UART"]
    BUS --- T3["Transceiver"] --- S2["Slave 2 UART"]
    BUS --- R1["120 ohm termination at far end"]
    T1 -. "120 ohm termination at near end" .- BUS
```

#### 4.3 Direction control (half-duplex)

The transceiver has driver-enable (DE) and receiver-enable (RE) pins. The firmware must enable the driver only while transmitting.

Sequence for a transmit:

1. Assert DE (enable driver).
2. Send bytes.
3. **Wait for the transmission-complete flag** (`TC`), which indicates the last stop bit has left the shift register, not merely that the data register is empty (`TXE`).
4. De-assert DE and return to receive.

Releasing DE too early truncates the last byte. Releasing it too late blocks the response from the peer. Many MCUs provide hardware **driver-enable (DE) signal generation** with programmable assertion and de-assertion times, and some transceivers use automatic direction sensing.

```c
void rs485_send(const uint8_t *buf, uint16_t n)
{
    GPIOB->BSRR = (1UL << 1);                         /* DE high: enable driver */
    for (uint16_t i = 0; i < n; i++) {
        while (!(USART1->SR & USART_SR_TXE)) { }
        USART1->DR = buf[i];
    }
    while (!(USART1->SR & USART_SR_TC)) { }           /* last bit fully shifted out */
    GPIOB->BSRR = (1UL << (1 + 16));                  /* DE low: back to receive */
}
```

Real code should bound the wait loops with timeouts and preferably use DMA and the TC interrupt.

#### 4.4 Modbus RTU as a representative RS-485 protocol

Modbus RTU is a master/slave protocol widely used on PLCs, drives, meters, and sensors.

| Field | Size |
| --- | --- |
| Slave address | 1 byte (1 to 247, 0 = broadcast) |
| Function code | 1 byte (e.g., 0x03 read holding registers, 0x06 write single register, 0x10 write multiple registers) |
| Data | N bytes |
| CRC-16 | 2 bytes (low byte first) |

Frame boundaries are defined by **silence**: a gap of at least 3.5 character times separates frames, and a gap above 1.5 character times inside a frame indicates an error. For baud rates above 19200, the specification fixes these intervals at approximately 1.75 ms and 0.75 ms. One character is 11 bits (start, 8 data, parity, stop) in the default configuration.

$$t_{3.5} = 3.5 \cdot \frac{11}{baud}$$

At 9600 baud, $t_{3.5} \approx 4.0$ ms. Timing based on silence requires timer support (a hardware timeout or a timer restarted on each received byte).

### 5. SPI

#### 5.1 Signals and topology

The **Serial Peripheral Interface (SPI)** is a synchronous, full-duplex bus with a single master that generates the clock.

| Signal | Aliases | Direction |
| --- | --- | --- |
| SCLK | SCK, CLK | Master to slave |
| MOSI | SDO (master), SDI (slave), COPI | Master to slave |
| MISO | SDI (master), SDO (slave), CIPO | Slave to master |
| CS | SS, NSS, CSn | Master to slave, active low typically |

Each transfer shifts bits out of the master and slave simultaneously, so **every read is also a write** (the master sends dummy bytes to clock data in).

```mermaid
flowchart LR
    MCU["SPI master MCU"] -->|"SCLK"| S1["Slave 1"]
    MCU -->|"MOSI"| S1
    S1 -->|"MISO"| MCU
    MCU -->|"CS1"| S1
    MCU -->|"SCLK"| S2["Slave 2"]
    MCU -->|"MOSI"| S2
    S2 -->|"MISO (tri-state when not selected)"| MCU
    MCU -->|"CS2"| S2
```

Slaves must tri-state MISO when their chip select is inactive. A slave that does not may corrupt the shared MISO line, so verify this in the slave datasheet.

**Daisy-chain** topologies (used by some ADCs, shift-register I/O expanders, and LED drivers) connect the MISO of one device to the MOSI of the next to save chip-select lines, at the cost of longer transfers.

#### 5.2 Clock polarity and phase (modes)

Two settings define the clock behavior: **CPOL** (idle level of SCLK) and **CPHA** (which clock edge samples data).

| Mode | CPOL | CPHA | Idle clock | Data sampled on | Data changes on |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | Low | Rising edge | Falling edge |
| 1 | 0 | 1 | Low | Falling edge | Rising edge |
| 2 | 1 | 0 | High | Falling edge | Rising edge |
| 3 | 1 | 1 | High | Rising edge | Falling edge |

The correct mode is specified in the slave datasheet. A wrong mode typically produces data shifted by one bit or garbage, and it is among the most frequent SPI bring-up problems. Different slaves on the same bus with different modes require reconfiguring the master between transactions.

#### 5.3 Speed and timing

- The SPI clock is derived from the peripheral bus clock through a prescaler: $f_{SCLK} = f_{PCLK} / 2^{k}$ on STM32-style prescalers.
- The maximum clock is set by the slowest of: the slave's rated SCLK, the master's limits, and signal integrity (trace length, capacitance).
- Check chip-select setup and hold times and the minimum inter-transaction CS-high time in the slave datasheet.
- Some slaves require CS to toggle between bytes or to remain asserted for a full multi-byte transaction, so control CS in software (as a GPIO) for flexibility.

#### 5.4 Register-level master example

```c
void spi1_init_master(void)
{
    RCC->APB2ENR |= RCC_APB2ENR_SPI1EN;
    /* PA5 SCK, PA6 MISO, PA7 MOSI as AF5; PA4 as GPIO output for CS, initially high */
    SPI1->CR1 = SPI_CR1_MSTR                 /* master */
| SPI_CR1_SSM | SPI_CR1_SSI    /* software slave management */
| (3U << SPI_CR1_BR_Pos)       /* fPCLK/16 */
              /* CPOL=0, CPHA=0 -> mode 0 */
| SPI_CR1_SPE;                 /* enable */
}

static inline void cs_low(void)  { GPIOA->BSRR = (1UL << (4 + 16)); }
static inline void cs_high(void) { GPIOA->BSRR = (1UL << 4); }

uint8_t spi1_txrx(uint8_t tx)
{
    while (!(SPI1->SR & SPI_SR_TXE)) { }
    *(volatile uint8_t *)&SPI1->DR = tx;
    while (!(SPI1->SR & SPI_SR_RXNE)) { }
    return *(volatile uint8_t *)&SPI1->DR;
}

/* Typical register read from an IMU: first byte has the read bit (bit 7) set */
uint8_t imu_read_reg(uint8_t reg)
{
    cs_low();
    (void)spi1_txrx(reg | 0x80U);
    uint8_t v = spi1_txrx(0x00U);            /* dummy byte clocks the reply in */
    while (SPI1->SR & SPI_SR_BSY) { }        /* wait for the bus to go idle before releasing CS */
    cs_high();
    return v;
}
```

Waiting for `BSY` to clear before de-asserting CS is required. Releasing it early truncates the last bit on the slave.

#### 5.5 DMA and burst reads

For sensors that produce a burst of data (IMU FIFOs, ADCs), DMA in both directions (TX from a dummy or command buffer, RX into memory) frees the CPU, and a **timer or data-ready interrupt** starts each transaction. The completion callback releases CS. On cores with data caches, invalidate the RX buffer after DMA completion before the CPU reads it.

#### 5.6 Variants

- **Dual/Quad/Octal SPI (QSPI, OSPI)**: use 2, 4, or 8 data lines for external flash and memory-mapped execution.
- **3-wire SPI**: one bidirectional data line, used by some sensors.
- **SPI slave mode**: the MCU responds to an external master (common for inter-processor links). The slave must prepare the reply *before* the master clocks it, which requires DMA or careful interrupt timing.
- **Hardware NSS management** can pulse or hold CS automatically on some peripherals.

### 6. I2C

#### 6.1 Bus structure

**I2C (Inter-Integrated Circuit)** uses two open-drain lines, **SDA** (data) and **SCL** (clock), with external **pull-up resistors**. Devices only pull the lines low, and the pull-ups return them high, which allows multiple masters and clock stretching without driver contention.

| Mode | Maximum SCL |
| --- | --- |
| Standard-mode | 100 kHz |
| Fast-mode | 400 kHz |
| Fast-mode Plus | 1 MHz |
| High-speed mode | 3.4 MHz |
| Ultra-fast mode | 5 MHz (unidirectional) |

#### 6.2 Protocol elements

- **START**: SDA falls while SCL is high. **STOP**: SDA rises while SCL is high.
- Data on SDA changes only while SCL is low and is sampled while SCL is high.
- After each 8-bit byte, the receiver drives SDA low for the **ACK** bit (high means **NACK**).
- The first byte after START holds the **7-bit address** and a read/write bit (0 = write, 1 = read).
- **Repeated START** changes direction without releasing the bus, which is used for register-read transactions.
- **Clock stretching**: a slave holds SCL low to delay the master. Some MCU I2C peripherals do not support it, and the bit-banged fallback must honor it.
- **Multi-master arbitration**: masters monitor SDA while transmitting. A master that sends a 1 but reads a 0 has lost arbitration and stops.
- **10-bit addressing** and the **general call** address (0x00) exist. Some 7-bit addresses (0x00 to 0x07 and 0x78 to 0x7F) are reserved.

Typical register read transaction:

```plaintext
S | ADDR+W | ACK | REG | ACK | Sr | ADDR+R | ACK | DATA | NACK | P
```

(S = START, Sr = repeated START, P = STOP.) The master NACKs the last byte it reads to end the transfer.

```mermaid
sequenceDiagram
    participant M as Master
    participant S as Slave (addr 0x68)
    M->>S: START, address 0x68 + Write
    S-->>M: ACK
    M->>S: Register pointer 0x3B
    S-->>M: ACK
    M->>S: Repeated START, address 0x68 + Read
    S-->>M: ACK
    S-->>M: Data byte 1
    M->>S: ACK (more data wanted)
    S-->>M: Data byte 2
    M->>S: NACK (last byte)
    M->>S: STOP
```

#### 6.3 Pull-up resistor selection

The pull-up value is bounded on both sides:

$$R_{p,min} = \frac{V_{DD} - V_{OL,max}}{I_{OL}}$$

which ensures the driver can pull the line low within its sink-current rating, and

$$R_{p,max} = \frac{t_r}{0.8473 \cdot C_b}$$

which ensures the rise time $t_r$ (30% to 70% of $V_{DD}$) meets the mode's limit given the total bus capacitance $C_b$.

**Example**

For $V_{DD} = 3.3$ V, $V_{OL,max} = 0.4$ V, and $I_{OL} = 3$ mA:

$$R_{p,min} = \frac{3.3 - 0.4}{0.003} \approx 967\ \Omega$$

For Fast-mode ($t_r \le 300$ ns) and $C_b = 100$ pF:

$$R_{p,max} = \frac{300 \times 10^{-9}}{0.8473 \times 100 \times 10^{-12}} \approx 3.54\ \text{k}\Omega$$

**Output**

```plaintext
Rp range: 967 ohm .. 3.54 kohm  -> choose about 2.2 kohm (standard value inside the window)
```

The specification limits total bus capacitance (400 pF for Standard and Fast modes), which caps how many devices and how much cable a bus can carry. Weak pull-ups cause slow edges and errors at high speed, while excessively strong ones exceed sink-current limits.

#### 6.4 Master driver example (HAL-style)

```c
/* Using STM32 HAL: read n bytes starting at a register of a 7-bit-address device */
HAL_StatusTypeDef i2c_read_regs(I2C_HandleTypeDef *h, uint8_t addr7, uint8_t reg,
                                uint8_t *buf, uint16_t n)
{
    return HAL_I2C_Mem_Read(h, (uint16_t)(addr7 << 1), reg, I2C_MEMADD_SIZE_8BIT,
                            buf, n, 10U /* ms timeout */);
}
```

Notes: HAL functions take the address **left-shifted by one** (the read/write bit position), a frequent source of "device not found" bugs where datasheet 7-bit addresses are used unshifted. Non-blocking variants (`_IT`, `_DMA`) with completion callbacks avoid stalling a real-time loop.

#### 6.5 Failure modes and bus recovery

- **Stuck SDA low**: a slave was reset mid-transfer and holds SDA low waiting for clocks. The remedy is to toggle SCL up to 9 times as GPIO (until SDA releases), then generate a STOP.
- **Stuck SCL low**: a slave or the bus is shorted, or a stretching device has hung. A power cycle of the device may be required.
- **Master peripheral lock-up**: some MCU I2C peripherals require a software reset (toggling the `SWRST` bit or re-initialization) after a bus error. The behavior varies by family and silicon revision, so check errata.
- **Timeouts**: always bound waits. SMBus mandates a 25 to 35 ms clock-low timeout, and many I2C implementations adopt a similar rule.

```c
void i2c_bus_recover(void)                 /* SCL/SDA temporarily as open-drain GPIO */
{
    scl_release(); sda_release();
    for (int i = 0; i < 9 && !sda_read(); i++) {
        scl_low();  delay_us(5);
        scl_release(); delay_us(5);
    }
    /* generate STOP: SDA low -> SCL high -> SDA high */
    sda_low();  delay_us(5);
    scl_release(); delay_us(5);
    sda_release();
}
```

#### 6.6 Address conflicts and multiplexing

Many sensors have fixed addresses. When two identical devices are needed, options are address-select pins, an **I2C multiplexer** (e.g., TCA9548A-class), or separate buses. Use bus-buffer or level-shifter ICs when voltage domains differ.

### 7. CAN

#### 7.1 Principles

The **Controller Area Network (CAN)** is a multi-master, broadcast, message-oriented serial bus standardized as ISO 11898. Messages carry an **identifier** describing their content and priority, not a destination address. Every node receives every frame and its hardware filters decide whether to accept it.

Key properties:

- **Non-destructive bitwise arbitration** using the identifier gives deterministic priority resolution with no lost bandwidth.
- **Differential signaling** on CANH and CANL provides noise immunity.
- **Built-in error detection and confinement** with automatic retransmission.
- **Dominant/recessive bus states**: dominant (logic 0) overrides recessive (logic 1) when multiple nodes transmit simultaneously.

#### 7.2 Physical layer

- The differential voltage is near 0 V for recessive and about 2 V for dominant (typical, high-speed CAN per ISO 11898-2).
- **Twisted pair cabling**, **120 Ω termination at each end** of the linear bus (measure about 60 Ω between CANH and CANL on a powered-down correctly terminated bus), and short stubs.
- A **CAN transceiver** converts the MCU's TX/RX logic signals to bus levels. The MCU's CAN controller connects to the transceiver, not directly to the bus.
- **Bit rate versus length** (typical guidelines, dependent on cable and topology): about 1 Mbps at up to 40 m, 500 kbps at about 100 m, 250 kbps at about 250 m, 125 kbps at about 500 m, and lower rates for over a kilometer. The limit arises because the signal must propagate to the farthest node and back within the bit time, so arbitration still works.

$$t_{prop,loop} \approx 2 \cdot (t_{bus} + t_{transceiver})\quad\text{must fit within the propagation segment of the bit}$$

- **Isolation**: isolated transceivers protect against ground offsets and transients.
- **Common-mode choke, TVS diodes, and split termination** improve EMC.

```mermaid
flowchart LR
    N1["Node 1: MCU + CAN controller"] --- X1["Transceiver"]
    N2["Node 2"] --- X2["Transceiver"]
    N3["Node 3"] --- X3["Transceiver"]
    X1 --- H(("CANH / CANL twisted pair"))
    X2 --- H
    X3 --- H
    H --- T1["120 ohm termination (end A)"]
    H --- T2["120 ohm termination (end B)"]
```

#### 7.3 Classic CAN frame format

| Field | Standard (11-bit ID) | Extended (29-bit ID) |
| --- | --- | --- |
| SOF | 1 dominant bit | same |
| Identifier | 11 bits | 11 bits + SRR + IDE + 18 bits |
| RTR (remote request) | 1 bit | 1 bit |
| Control (IDE, r0, DLC) | 6 bits | 6 bits |
| Data | 0 to 8 bytes | 0 to 8 bytes |
| CRC | 15 bits + delimiter | same |
| ACK | slot + delimiter | same |
| EOF | 7 recessive bits | same |
| Intermission | 3 bits | same |

**Bit stuffing**: after five consecutive bits of equal value, the transmitter inserts a complementary bit. This guarantees edges for resynchronization and lets receivers detect stuff errors. Stuffing applies from SOF through the CRC sequence.

**Frame length**

Without stuffing, a standard data frame with $N$ data bytes (including 3 intermission bits) has:

$$L_{nominal} = 47 + 8N\ \text{bits}$$

The worst-case length with stuffing is:

$$L_{worst} = 47 + 8N + \left\lfloor \frac{34 + 8N - 1}{4} \right\rfloor\ \text{bits}$$

**Example**

For $N = 8$: $L_{nominal} = 111$ bits and $L_{worst} = 111 + \lfloor 97/4 \rfloor = 135$ bits. At 500 kbps, the bit time is 2 µs, so the worst-case frame time is 270 µs.

$$BusLoad = \frac{\sum_i (L_i \cdot f_i)}{bitrate} \times 100\%$$

where $L_i$ is the frame length in bits and $f_i$ is the transmission rate of message $i$. Designers commonly keep sustained bus load well below the maximum (a guideline often cited is 30 to 50% for periodic-traffic-only systems) to leave headroom for worst-case latency analysis, though the right figure depends on the deadline requirements and should be verified by schedulability analysis.

#### 7.4 Arbitration

When multiple nodes start transmitting at the same time, each transmits its ID bit by bit while monitoring the bus. A node sending a recessive bit but reading a dominant bit has lost arbitration and becomes a receiver. Lower numeric IDs win, because dominant is 0.

```mermaid
sequenceDiagram
    participant A as Node A (ID 0x120)
    participant B as Node B (ID 0x100)
    participant Bus as Bus level
    A->>Bus: ID bits 0 0 1 0 0 1 0 0 0 0 0
    B->>Bus: ID bits 0 0 1 0 0 0 0 0 0 0 0
    Note over A,B: First 5 bits identical
    Bus-->>A: Bit 6: A sends 1 (recessive), bus reads 0
    Note over A: A loses arbitration and switches to receive
    Note over B: B continues and completes the frame
```

Because arbitration loss is non-destructive, the high-priority frame is not delayed and the loser retries automatically. Two nodes must **never transmit the same ID with different data**, because that leads to undetected bit errors after arbitration.

#### 7.5 Bit timing

Each bit is divided into **time quanta** ($t_q$) in four segments: Sync (1 $t_q$), Propagation, Phase Segment 1, and Phase Segment 2. Controllers typically combine the Propagation and Phase 1 into one register field (`TS1`).

$$t_q = \frac{BRP}{f_{CAN}}$$



$$t_{bit} = (1 + TS1 + TS2) \cdot t_q$$



$$bitrate = \frac{f_{CAN}}{BRP \cdot (1 + TS1 + TS2)}$$



$$SamplePoint = \frac{1 + TS1}{1 + TS1 + TS2}$$

**Example**

With $f_{CAN} = 42$ MHz, target 500 kbps, and 14 quanta per bit (1 + 11 + 2... adjusted to 1 + 11 + 2 = 14 with sample point 85.7%): $BRP = 42\,000\,000 / (500\,000 \cdot 14) = 6$.

**Output**

```plaintext
BRP = 6, tq = 142.9 ns, bit = 14 tq = 2.0 us, TS1 = 11, TS2 = 2
Sample point = (1 + 11) / 14 = 85.7 %, bitrate = 500 kbps
```

Sample points around 75 to 87.5% are common, and higher-level standards (CANopen, DeviceNet, automotive specifications) recommend particular values. The **Synchronization Jump Width (SJW)** limits how much resynchronization can adjust the bit per edge. The oscillator tolerance requirement is on the order of 1.5% for typical configurations (dependent on segment lengths), so crystal or ceramic resonator clock sources are preferred to internal RC oscillators.

#### 7.6 Error detection and fault confinement

CAN detects errors using five mechanisms: bit monitoring, bit-stuffing check, CRC check, form check, and ACK check. A node that detects an error transmits an **error flag**, causing all nodes to discard the frame, and the transmitter automatically retransmits.

Each controller keeps a **Transmit Error Counter (TEC)** and **Receive Error Counter (REC)**:

| State | Condition | Behavior |
| --- | --- | --- |
| Error Active | TEC and REC below 128 | Normal, sends active (dominant) error flags |
| Error Passive | TEC or REC at least 128 | Sends passive (recessive) error flags, suspends transmission after each frame |
| Bus Off | TEC above 255 | Disconnected from the bus, no participation |

```mermaid
stateDiagram-v2
    [*] --> ErrorActive
    ErrorActive --> ErrorPassive: TEC or REC >= 128
    ErrorPassive --> ErrorActive: TEC and REC < 128
    ErrorPassive --> BusOff: TEC > 255
    BusOff --> ErrorActive: Recovery after 128 occurrences of 11 recessive bits, or software restart
```

A common bus-off cause is a bit-rate mismatch or a missing terminator or a node alone on the bus with no ACK (a transmitter with no other node acknowledging accumulates TEC). Firmware should handle bus-off events (log, delay, restart) and avoid tight retry loops that flood the bus.

#### 7.7 Acceptance filtering and mailboxes

CAN controllers have **hardware filters** (ID and mask, or ID lists) to reduce CPU load. Received frames go into **FIFOs** or **message buffers**, and transmit uses **mailboxes** with priority ordering (by ID or by mailbox number, depending on the controller).

A mask-mode filter accepts an incoming ID when:

$$(ID_{rx} \;\&\; mask) = (ID_{filter} \;\&\; mask)$$

- **Transmit priority inversion**: if the controller picks the transmit mailbox by mailbox number and not by lowest ID, a low-priority message may be sent ahead of a high-priority one. Some controllers provide a "transmit FIFO order" or "by ID" option, so configure it deliberately.
- **Abort on error/NART (no automatic retransmission)** may be configured for time-triggered systems.
- **Timestamps** can be captured by hardware for accurate sensor data timing.

#### 7.8 Example: bxCAN with HAL

```c
CAN_HandleTypeDef hcan1;

void can_start(void)
{
    /* Bit timing values come from a bit-timing calculator; shown for 500 kbps at fPCLK1 = 42 MHz */
    hcan1.Instance = CAN1;
    hcan1.Init.Prescaler = 6;
    hcan1.Init.Mode = CAN_MODE_NORMAL;
    hcan1.Init.SyncJumpWidth = CAN_SJW_1TQ;
    hcan1.Init.TimeSeg1 = CAN_BS1_11TQ;
    hcan1.Init.TimeSeg2 = CAN_BS2_2TQ;
    hcan1.Init.AutoBusOff = ENABLE;                 /* automatic recovery from bus-off */
    hcan1.Init.AutoRetransmission = ENABLE;
    HAL_CAN_Init(&hcan1);

    CAN_FilterTypeDef f = {0};
    f.FilterBank = 0;
    f.FilterMode = CAN_FILTERMODE_IDMASK;
    f.FilterScale = CAN_FILTERSCALE_32BIT;
    f.FilterIdHigh = 0x0000; f.FilterIdLow = 0x0000;
    f.FilterMaskIdHigh = 0x0000; f.FilterMaskIdLow = 0x0000;   /* accept all: narrow this in production */
    f.FilterFIFOAssignment = CAN_RX_FIFO0;
    f.FilterActivation = ENABLE;
    HAL_CAN_ConfigFilter(&hcan1, &f);

    HAL_CAN_ActivateNotification(&hcan1, CAN_IT_RX_FIFO0_MSG_PENDING | CAN_IT_BUSOFF);
    HAL_CAN_Start(&hcan1);
}

HAL_StatusTypeDef can_send_setpoint(uint16_t id, const uint8_t *data, uint8_t len)
{
    CAN_TxHeaderTypeDef h = { .StdId = id, .IDE = CAN_ID_STD, .RTR = CAN_RTR_DATA, .DLC = len };
    uint32_t mailbox;
    return HAL_CAN_AddTxMessage(&hcan1, &h, (uint8_t *)data, &mailbox);
}

void HAL_CAN_RxFifo0MsgPendingCallback(CAN_HandleTypeDef *h)
{
    CAN_RxHeaderTypeDef rh; uint8_t d[8];
    if (HAL_CAN_GetRxMessage(h, CAN_RX_FIFO0, &rh, d) == HAL_OK) {
        dispatch_can_message(rh.StdId, d, rh.DLC);        /* keep the ISR short: enqueue and return */
    }
}
```

**Testing modes**: loopback and silent modes allow bench testing without a bus or ACK, and listen-only mode enables passive bus monitoring without affecting the bus.

#### 7.9 CAN on Linux-based robot controllers

Linux exposes CAN through **SocketCAN**, where CAN interfaces appear as network devices.

```plaintext
sudo ip link set can0 type can bitrate 500000
sudo ip link set up can0
candump can0                  # print all frames
cansend can0 123#DEADBEEF     # send ID 0x123 with 4 data bytes
```

Middleware such as ROS 2 typically uses SocketCAN bridges, with CANopen or vendor protocols decoded above them.

### 8. CAN FD

#### 8.1 Motivation and differences

**CAN FD (Flexible Data-rate)**, defined in ISO 11898-1, addresses classic CAN's 8-byte payload and 1 Mbps limits.

| Feature | Classic CAN | CAN FD |
| --- | --- | --- |
| Max data bytes | 8 | 64 |
| Bit rate | Single rate, up to 1 Mbps | Arbitration phase at the nominal rate, data phase at a higher rate (typically up to 5 Mbps, higher with some transceivers) |
| Control bits | IDE, r0, DLC | IDE, **FDF** (FD format), **BRS** (bit rate switch), **ESI** (error state indicator), DLC |
| CRC | 15 bit | 17 bit (up to 16 data bytes), 21 bit (over 16 bytes) |
| Stuffing | Dynamic stuff bits through the CRC | Dynamic stuff bits in the header/data, plus **fixed stuff bits** in the CRC field |
| RTR | Supported | Not in FD frames |

#### 8.2 Data length code (DLC) mapping

| DLC | 0 to 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Bytes | 0 to 8 | 12 | 16 | 20 | 24 | 32 | 48 | 64 |

Payloads that do not match a valid length must be padded to the next valid size.

#### 8.3 Dual bit-rate operation

```mermaid
flowchart LR
    A["Arbitration phase: SOF, ID, control up to BRS (nominal bit rate)"] --> B{"BRS = 1?"}
    B -->|"Yes"| C["Data phase: data bytes and CRC at the faster data bit rate"]
    B -->|"No"| D["Data phase at the nominal rate"]
    C --> E["Return to nominal rate: CRC delimiter, ACK, EOF"]
    D --> E
```

Arbitration must still occur at a rate suitable for the full bus length and propagation delay, so the **nominal** phase stays slow while the **data** phase, which has only one transmitter, can be faster. Each phase has its own set of bit-timing parameters (`NBRP/NTSEG1/NTSEG2` and `DBRP/DTSEG1/DTSEG2` naming in many controllers).

$$bitrate_{data} = \frac{f_{CAN}}{DBRP \cdot (1 + DTS1 + DTS2)}$$

**Effective throughput** rises with both a larger payload and faster data phase. For a frame with 64 data bytes, most bits transmit at the data-phase rate.

#### 8.4 Transceiver delay compensation (TDC)

At high data rates the transmitter's own loop delay (TX to transceiver, bus, back to RX) can exceed one bit time. The transmitter samples the returned bit for error checking, so it needs a **secondary sample point** shifted by the measured delay:

$$SSP = t_{loop,measured} + offset$$

TDC must be enabled in the controller when the data bit rate exceeds roughly 1 Mbps (a guideline, dependent on the device), and the offset is configured from the bit timing.

#### 8.5 Coexistence and migration

- **Classic CAN controllers cannot participate on a bus carrying CAN FD frames.** They interpret FD frames as errors, and this disrupts communication.
- Some controllers implement **protocol exception handling** (ISO 11898-1:2015) and remain silent (tolerating FD frames without error flags) during FD traffic, but they cannot receive them.
- Migration paths are to convert all nodes at once, or to segregate FD traffic into separate buses joined by gateways.
- Transceivers must support the higher data rate (look for CAN FD-capable and, for rates above 2 Mbps, ideally CAN SIC (signal improvement capability) devices, as described in CiA 601-4 and ISO 11898-2:2024 [Unverified, check the current version of the standards]).
- **CAN XL** is a further evolution (up to 2048-byte payloads, higher data rates) whose availability in mainstream MCUs is still developing [Inference].

#### 8.6 Configuration example (FDCAN, STM32-style HAL)

```c
FDCAN_HandleTypeDef hfdcan1;

void fdcan_start(void)
{
    hfdcan1.Instance = FDCAN1;
    hfdcan1.Init.FrameFormat = FDCAN_FRAME_FD_BRS;       /* FD frames with bit-rate switching */
    hfdcan1.Init.Mode = FDCAN_MODE_NORMAL;
    hfdcan1.Init.NominalPrescaler = 4;   hfdcan1.Init.NominalSyncJumpWidth = 4;
    hfdcan1.Init.NominalTimeSeg1  = 15;  hfdcan1.Init.NominalTimeSeg2 = 4;    /* example values */
    hfdcan1.Init.DataPrescaler    = 1;   hfdcan1.Init.DataSyncJumpWidth    = 4;
    hfdcan1.Init.DataTimeSeg1     = 15;  hfdcan1.Init.DataTimeSeg2         = 4;
    HAL_FDCAN_Init(&hfdcan1);

    HAL_FDCAN_ConfigTxDelayCompensation(&hfdcan1, hfdcan1.Init.DataTimeSeg1 * hfdcan1.Init.DataPrescaler, 0);
    HAL_FDCAN_EnableTxDelayCompensation(&hfdcan1);

    HAL_FDCAN_Start(&hfdcan1);
}

void fdcan_send(uint32_t id, const uint8_t *data, uint32_t dlc_code)
{
    FDCAN_TxHeaderTypeDef h = {
        .Identifier = id, .IdType = FDCAN_STANDARD_ID, .TxFrameType = FDCAN_DATA_FRAME,
        .DataLength = dlc_code,                          /* e.g., FDCAN_DLC_BYTES_32 */
        .ErrorStateIndicator = FDCAN_ESI_ACTIVE,
        .BitRateSwitch = FDCAN_BRS_ON, .FDFormat = FDCAN_FD_CAN,
        .TxEventFic = FDCAN_NO_TX_EVENTS, .MessageMarker = 0
    };
    HAL_FDCAN_AddMessageToTxFifoQ(&hfdcan1, &h, (uint8_t *)data);
}
```

The timing numbers above are placeholders. Compute them for your clock and bit-rate targets using the vendor's bit-timing tool. FDCAN peripherals use a **message RAM** partitioned into filter, FIFO, and buffer regions, and the DMA-like access to it can run into stall or overflow conditions if configured too tightly.

### 9. Higher-Layer Protocols

| Protocol | Physical layer | Notes |
| --- | --- | --- |
| **Modbus RTU / ASCII** | RS-485 or RS-232 | Master/slave register model, silence-delimited RTU frames, CRC-16 |
| **CANopen (CiA 301)** | CAN | Object dictionary, PDO (real-time data), SDO (configuration), NMT (state control), heartbeat, SYNC. Drive profile CiA 402 is common for servo drives |
| **CANopen FD** | CAN FD | Extends CANopen with larger payloads |
| **SAE J1939** | CAN (29-bit IDs) | Heavy vehicles, generators, agricultural and mobile machinery |
| **DroneCAN / UAVCAN v0** | CAN | Robotics and UAV peripherals with dynamic node allocation |
| **Cyphal** | CAN, CAN FD, UDP | Transport-agnostic, publish/subscribe model |
| **DeviceNet** | CAN | Industrial automation (legacy) |
| **RS-485 based: PROFIBUS DP, BACnet MS/TP, DMX512** | RS-485 | Industrial and building automation, lighting |
| **SMBus, PMBus** | I2C-derived | Power and battery management |

A typical servo-drive interaction on CANopen:

- **NMT** commands move the node through states (Pre-operational, Operational, Stopped).
- **RPDO**/**TPDO** messages are mapped to specific object-dictionary entries such as target position and actual velocity, and are sent on SYNC or on change.
- **SDO** transfers configure parameters (PID gains, limits) with acknowledged, segmented access.
- **Heartbeat** or **node guarding** lets the master detect a failed node and command a safe stop.
- **Emergency (EMCY)** messages report faults.

### 10. Robotics and Automation Design Considerations

**Interface selection guidelines**

| Need | Recommended |
| --- | --- |
| IMU, encoder chips, gate-driver configuration on-board | SPI (fast, deterministic), or I2C for slow, simple sensors |
| Environmental sensors, EEPROM, RTC | I2C |
| Multi-node joint controllers on a robot arm | CAN or CAN FD |
| Long-cable industrial sensor network with legacy devices | RS-485 with Modbus RTU |
| Debug console, GPS, simple peripheral modules | UART |
| Host-computer-to-MCU link | UART/USB CDC, or CAN/CAN FD via adapter or SocketCAN |

**Determinism and real-time behavior**

- CAN's priority arbitration allows worst-case latency analysis. Assign lower IDs to safety- and control-critical messages.
- Periodic control traffic (setpoints, feedback) should use fixed IDs and fixed periods, and diagnostic and configuration traffic should use lower priority.
- Use **timeouts and heartbeats**: if setpoints stop arriving, a drive should enter a defined safe state (zero torque, brake engaged) rather than hold the last command.
- Include a **message counter** and a **CRC or checksum in the payload** (end-to-end protection) for safety-relevant data, since CAN's link-level CRC does not protect against gateway faults, stuck data, or misrouted frames. Applicable functional safety standards (e.g., IEC 61508, ISO 13849, ISO 26262) define acceptable diagnostic coverage, and the necessary measures depend on the safety integrity level.

**Electrical robustness**

- Use **twisted, shielded pair** for cables in electrically noisy plants, with shield grounded at one point or per the system EMC design.
- Place **ESD/TVS protection** on cable-facing lines, and use **isolated interfaces** across ground domains (motor drive power stages produce large ground bounce).
- **Termination and topology mistakes** are among the most frequent field problems, so measure the terminated resistance and verify the topology is a line and not a star.
- Consider **cable and connector reliability** (locking connectors, strain relief) for robots that flex and vibrate.

**Software architecture**

- Keep interrupt handlers minimal. Move data into queues and process in tasks or the main loop. The interrupt should copy bytes or frames and signal a consumer.
- Separate the **driver layer** (hardware access) from the **protocol layer** (framing, CRC, state machines) and the **application layer**, so protocol code can be unit-tested on a host with recorded traffic.
- Use **DMA** with circular buffers for UART and SPI, and hardware FIFOs or message RAM for CAN.
- Implement **watchdog and link supervision** per interface, and expose error counters (UART framing errors, CAN TEC/REC and bus-off count, I2C NACK count) in telemetry.

### 11. Debugging and Test Tools

| Tool | Use |
| --- | --- |
| Logic analyzer with protocol decoders | Inspect UART, SPI, I2C bit timing and decode transactions |
| Oscilloscope with serial decode | Analog quality: rise times, ringing, termination, differential levels on RS-485 and CAN |
| CAN analyzer / USB-CAN adapter (e.g., candump, PCAN-style tools) | Capture, replay, and inject frames, measure bus load |
| Bus simulators (Vector CANoe-class, open-source SavvyCAN) | Simulate nodes, run test scripts |
| Loopback modes | Bring-up without external hardware |
| Modbus master utilities | Poll registers and verify slave responses |

**Bring-up checklist**

1. Verify peripheral clock, pin alternate function, and pin electrical configuration (open-drain for I2C, push-pull for SPI).
2. Confirm voltage levels and common ground.
3. Check physical layer with a scope before debugging software (termination, pull-ups, rise time).
4. Test in the peripheral's loopback or self-test mode.
5. Verify bit rate and timing parameters independently (measure actual bit time).
6. Add counters for errors and dropped frames from the start.

### 12. Common Pitfalls

**Key Points**

- **UART**: baud rate error from the wrong clock source or wrong clock-tree assumption. Ignoring overrun errors. Treating a byte stream as message-aligned. Using an RC oscillator at high baud.
- **RS-485**: missing termination or biasing, termination on intermediate nodes, releasing the driver-enable line before the last byte is shifted out (`TXE` versus `TC`), no ground reference, and star topologies.
- **SPI**: wrong CPOL/CPHA mode, releasing CS before the transfer completes (`BSY` still set), MISO contention from slaves that do not tri-state, excessive clock rate for the trace, and forgetting the dummy byte for reads.
- **I2C**: pull-ups too weak or absent, address off-by-one from shift handling, no bus-recovery routine, lock-ups after a mid-transfer reset, and clock stretching unsupported by the driver. Long cables at 400 kHz and above.
- **CAN**: missing or double termination (measure about 60 Ω), a node alone on the bus (no ACK, leading to error-passive and bus-off), bit-timing mismatch across nodes, duplicated IDs from different nodes, and unhandled bus-off recovery. Mailbox transmit ordering causing priority inversion.
- **CAN FD**: enabling FD frames with classic-only nodes on the bus, transceivers not rated for the data rate, missing TDC at high data rates, and DLC values that do not map to valid lengths.
- **All**: unbounded polling loops without timeouts, long work inside ISRs, unprotected shared buffers between ISR and main code, missing CRC or sequence checking in application protocols, and no defined fail-safe behavior on link loss.

### 13. Exercises

1. Compute the `BRR` value and baud error for 921600 baud at a 48 MHz peripheral clock, and decide whether the error is acceptable for an 8N1 link.
2. Build a UART receiver using circular DMA plus idle-line detection, feed it a COBS-framed stream with a CRC-16 trailer, and report bad-frame counters.
3. Implement half-duplex RS-485 transmit using the `TC` flag for driver disable, and measure the turnaround time with a logic analyzer. Compare with hardware DE.
4. Write an SPI driver for a MEMS IMU with a timer-triggered DMA burst read of 12 bytes, and verify that CS timing matches the datasheet.
5. Given a bus with $C_b = 200$ pF at 400 kHz, choose a pull-up resistance and justify it using both bounds. Then implement the 9-clock bus-recovery routine and test by resetting the slave mid-transaction.
6. Calculate the bit timing for 1 Mbps CAN at 48 MHz clock with a sample point near 87.5%, then compute the worst-case bus load for a set of five periodic messages with given IDs, DLCs, and periods.
7. Configure CAN FD with a 500 kbps nominal and 2 Mbps data rate, send a 32-byte frame, and capture it with an analyzer to confirm BRS and the DLC mapping.
8. Design a heartbeat and timeout scheme for a joint controller on CAN so that loss of the setpoint stream for 3 cycles triggers a safe stop, and specify the message counters and CRC fields.

**Conclusion**

UART, SPI, I2C, RS-485, CAN, and CAN FD each occupy a distinct niche. SPI and I2C serve short on-board links, with SPI favoring throughput and I2C favoring pin economy. UART, especially over RS-485, provides simple and long-reach connectivity for legacy and industrial protocols such as Modbus. CAN and CAN FD provide robust multi-master networking with prioritized arbitration and built-in error handling, which makes them a foundation of distributed robotic and automation control. Reliable implementations combine correct physical-layer design (termination, biasing, pull-ups, isolation), accurate timing configuration, DMA and interrupt-efficient drivers, and application-level safeguards such as CRCs, sequence counters, heartbeats, and defined safe states. Register names, timing limits, and peripheral quirks differ across vendors, families, and silicon revisions, so confirm details against the device reference manual, datasheets, and errata.

**Related Topics**

- Industrial Ethernet and real-time fieldbuses: EtherCAT, PROFINET, EtherNet/IP, and Time-Sensitive Networking
- CANopen object dictionary, PDO mapping, and CiA 402 drive profile
- CAN bootloaders and firmware update over CAN or UART
- Bit-timing calculation and oscillator tolerance analysis
- Functional safety communication: end-to-end protection, black-channel principle, and Safety over EtherCAT/CIP Safety
- Interrupt priority design and deferred processing for communication peripherals
- DMA configuration, cache coherency, and buffer placement for serial peripherals
- USB (CDC, HID) and high-speed host-to-MCU connectivity
- LIN, RS-422, and SPI-based isolators and digital isolation techniques
- EMC design, cable shielding, grounding, and transient protection for communication lines
- Real-time schedulability analysis of CAN message sets
- ROS 2 and micro-ROS transports over UART, CAN, and serial links