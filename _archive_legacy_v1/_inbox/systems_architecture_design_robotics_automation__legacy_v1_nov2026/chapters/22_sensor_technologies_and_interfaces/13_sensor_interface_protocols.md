## Sensor Interface Protocols


### Overview and Architectural Role

A **sensor interface protocol** is the set of rules a sensor and its host controller use to exchange measurements, configuration, and status. It covers electrical signalling, bit timing, framing, addressing, error detection, and sometimes discovery and time synchronization. In a robotic or automated system, this choice determines:

- **Bandwidth** (how much data per second the sensor can deliver)
- **Latency and jitter** (how stale or irregular the data is when it arrives)
- **Determinism** (whether delivery time is bounded)
- **Noise immunity and reach** (cable length, galvanic isolation, EMC robustness)
- **Topology and wiring cost** (point-to-point, multidrop bus, daisy chain, switched star)
- **Software integration effort** (kernel drivers, vendor SDKs, middleware message types)
- **Functional safety** (whether the link can be certified for safety functions)

Interfaces are best understood as a layered stack, from the physical phenomenon up to the application.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img" aria-labelledby="sensor_stack_title">
<title id="sensor_stack_title">Layered Sensor Interface Model (svg_diagram)</title>
<rect width="760" height="470" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Layered Sensor Interface Model (svg_diagram)</text>
<rect x="20" y="44" width="330" height="48" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="185" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">1. Physical Phenomenon</text>
<rect x="370" y="44" width="370" height="48" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="380" y="73" font-family="Arial, sans-serif" font-size="13" fill="#111111">Force, light, motion, temperature, magnetic field</text>
<line x1="185" y1="92" x2="185" y2="103" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="20" y="104" width="330" height="48" rx="6" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="185" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">2. Transducer and Analog Front End</text>
<rect x="370" y="104" width="370" height="48" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="380" y="133" font-family="Arial, sans-serif" font-size="13" fill="#111111">Strain bridge, photodiode, MEMS, amplifier, filter</text>
<line x1="185" y1="152" x2="185" y2="163" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="20" y="164" width="330" height="48" rx="6" fill="#93c5fd" stroke="#1e3a8a" />
<text x="185" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">3. Digitization</text>
<rect x="370" y="164" width="370" height="48" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="380" y="193" font-family="Arial, sans-serif" font-size="13" fill="#111111">ADC, comparator, timer capture, on-chip DSP</text>
<line x1="185" y1="212" x2="185" y2="223" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="20" y="224" width="330" height="48" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="185" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">4. Physical Layer</text>
<rect x="370" y="224" width="370" height="48" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="380" y="253" font-family="Arial, sans-serif" font-size="13" fill="#111111">RS-485, CAN PHY, 100BASE-TX, MIPI D-PHY, 24 V logic</text>
<line x1="185" y1="272" x2="185" y2="283" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="20" y="284" width="330" height="48" rx="6" fill="#fcd34d" stroke="#92400e" />
<text x="185" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">5. Link and Protocol</text>
<rect x="370" y="284" width="370" height="48" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="380" y="313" font-family="Arial, sans-serif" font-size="13" fill="#111111">I2C, SPI, CAN FD, IO-Link, EtherCAT, Modbus, UDP</text>
<line x1="185" y1="332" x2="185" y2="343" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="20" y="344" width="330" height="48" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="185" y="373" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">6. Driver and Hardware Abstraction</text>
<rect x="370" y="344" width="370" height="48" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="380" y="373" font-family="Arial, sans-serif" font-size="13" fill="#111111">Kernel driver, userspace driver, ros2_control interface</text>
<line x1="185" y1="392" x2="185" y2="403" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="20" y="404" width="330" height="48" rx="6" fill="#86efac" stroke="#166534" />
<text x="185" y="433" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">7. Middleware and Application</text>
<rect x="370" y="404" width="370" height="48" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="380" y="433" font-family="Arial, sans-serif" font-size="13" fill="#111111">ROS 2 topics, time sync, filtering, state estimation</text>
</svg>

**Key Points**

- The interface protocol spans layers 4 to 6. Errors in any layer (a wrong SPI mode, a missing termination resistor, a wrong register word order) surface as the same symptom: bad or missing data.
- The right choice is rarely "the fastest". It is the one that satisfies the bandwidth, latency, distance, noise, cost, and certification constraints at once.
- Real robots mix several interfaces: SPI or I2C on boards, CAN FD or EtherCAT for joints, Ethernet for perception, and GPIO or PPS lines for timing.

---

### Taxonomy of Sensor Interfaces

#### By Signal Domain

| Class | Examples | Characteristics |
| --- | --- | --- |
| Analog | 0–10 V, 4–20 mA, bridge outputs, thermocouples | Simple, continuous; susceptible to noise and drift; needs ADC and conditioning |
| Digital and pulse | Switch outputs (PNP/NPN), PWM, quadrature, Hall | Minimal protocol; timer or interrupt driven |
| Board-level serial | UART, I2C, SPI, 1-Wire | Short distance, low cost, no built-in routing |
| Field-level bus | CAN/CAN FD, RS-485/Modbus, IO-Link, SSI/BiSS-C | Longer distance, noise tolerant, multi-drop or point-to-point |
| Industrial Ethernet | EtherCAT, PROFINET, EtherNet/IP | Deterministic, high bandwidth, synchronized clocks |
| High-bandwidth perception | GigE Vision, USB3 Vision, MIPI CSI-2, GMSL, LiDAR UDP | Gbit/s streams, strict buffering and timestamping needs |
| Wireless | BLE, Wi-Fi, WirelessHART, LoRa | Convenient but with variable latency and loss; rarely used in tight control loops |

#### By Topology and Timing

- **Point-to-point:** UART, SSI, IO-Link, and SPI with one chip select.
- **Multidrop bus:** I2C, RS-485, CAN, and SPI with several chip selects.
- **Daisy-chain or ring:** EtherCAT, SPI daisy-chain, and some SSI encoder chains.
- **Switched star:** standard Ethernet with a switch.
- **Master/slave (polled)** versus **producer/consumer (broadcast)**. Modbus and I2C are master-driven. CAN and DDS-based middleware are producer-driven, where any node publishes when it has data.
- **Synchronous** (shared clock: SPI, I2C, SSI) versus **asynchronous** (baud-rate agreement: UART, RS-485, CAN bit timing).

---

### Analog Interfaces

#### Common Analog Signal Types

- **Voltage outputs** (0–5 V, 0–10 V, ±10 V): easy to read, but cable resistance and induced noise corrupt them over distance.
- **Ratiometric outputs:** the output is a fraction of the supply voltage. If the ADC reference is the same supply, supply drift cancels.
- **Current loop (4–20 mA):** the current is independent of cable resistance and immune to most induced voltage noise. The "live zero" at 4 mA means a reading near 0 mA signals a broken wire. HART superimposes a 1200 bit/s FSK digital signal on the same loop.
- **Bridge and low-level sensors** (strain gauges, load cells, RTDs, thermocouples): need instrumentation amplifiers, excitation, cold-junction compensation (thermocouples), or 3/4-wire measurement (RTDs).

#### ADC Fundamentals

The least-significant-bit (LSB) size of an $N$-bit unipolar ADC with reference $V_{ref}$ is:

$$\text{LSB} = \frac{V_{ref}}{2^N}$$

For $N=16$ and $V_{ref}=2.5\,\text{V}$, one LSB is about $38.15\,\mu\text{V}$. The sampling theorem requires $f_s \ge 2 f_{max}$, so an analog anti-aliasing filter must precede the converter. Effective resolution is lower than nominal resolution because of noise, so use the ENOB figure from the datasheet.

#### 4–20 mA Scaling and Fault Detection

The loop current maps to a physical value $x$ over the range $[x_{min}, x_{max}]$:

$$x = x_{min} + \frac{I - 4\,\text{mA}}{16\,\text{mA}}\,(x_{max}-x_{min})$$

NAMUR NE43 defines 3.8–20.5 mA as the valid measurement range, with failure signalling below 3.6 mA and above 21 mA.

**Example**

```python
def loop_to_value(code, n_bits=16, vref=2.5, r_shunt=100.0, lo=0.0, hi=10.0):
    """Convert a unipolar ADC code measuring a 4-20 mA loop across a shunt resistor."""
    i_ma = (code * vref / 2**n_bits) / r_shunt * 1000.0
    if i_ma < 3.6 or i_ma > 21.0:   # NAMUR NE43 failure range
        raise RuntimeError(f"Loop fault: {i_ma:.2f} mA (wire break, short, or sensor failure)")
    return lo + (i_ma - 4.0) / 16.0 * (hi - lo)

print(round(loop_to_value(31457), 3))
```

**Output**

```text
5.0
```

A 100 Ω shunt is used so that 20 mA produces 2.0 V, within the 2.5 V ADC reference. A 250 Ω shunt (1–5 V) is common with 5 V converters.

#### Analog Design Notes

- Use twisted shielded pairs and differential or current-mode signalling for runs beyond a short distance.
- Place the anti-aliasing filter and any protection (TVS, series resistor) close to the ADC input.
- Isolate field loops from logic ground with isolation amplifiers or isolated ADC front ends to break ground loops.

---

### Digital and Pulse Interfaces

#### Discrete Switch Outputs

Industrial proximity, photoelectric, and limit sensors typically switch a 24 V rail. **PNP** (sourcing) outputs switch the positive rail to the load. **NPN** (sinking) outputs switch the load to 0 V. The input card must match the type. Add input filtering (debounce) in hardware or software.

#### PWM and Pulse-Width Outputs

Some sensors encode the measurement as a duty cycle or pulse width (for example, ultrasonic echo width, some magnetic angle sensors, RC receivers). Use a timer input-capture peripheral rather than software polling to avoid jitter errors.

#### Incremental Quadrature Encoders

Channels A and B are 90° out of phase, so the order of edges gives direction. An optional index channel Z gives one pulse per revolution. With $PPR$ pulses per revolution, 4x decoding gives:

$$\text{counts per revolution} = 4\cdot PPR, \qquad \Delta\theta = \frac{360^\circ}{4\cdot PPR}$$

Velocity estimates from counts $\Delta N$ over a window $\Delta t$:

$$\omega \approx \frac{2\pi\,\Delta N}{4\cdot PPR\cdot \Delta t}$$

- **M-method:** count edges over a fixed time window. This is good at high speed.
- **T-method:** measure the time between edges. This is good at low speed.

**Example:** a 2500 PPR encoder gives 10,000 counts/rev, or $0.036^\circ$ per count. At 6000 rpm (100 rev/s), channel A runs at 250 kHz and the 4x count rate is 1 Mcount/s. The timer's quadrature decoder and input filters must support that rate.

Long encoder cables should use differential RS-422 line drivers (A, /A, B, /B, Z, /Z) with a differential receiver, rather than single-ended TTL.

#### Hall Sensors and 1-Wire

- **Hall commutation sensors** in brushless motors provide three digital lines giving six rotor sectors, which serve as coarse commutation or a fallback position source.
- **1-Wire** (for example, DS18B20 temperature sensors) uses a single data line with parasitic or external power. Each device has a unique 64-bit ROM ID, and timing is software or UART-bit-banged. Conversion time at 12-bit resolution can reach about 750 ms, so it suits slow thermal monitoring only.

---

### UART and Serial Line Standards

#### UART Framing and Throughput

A UART frame in the common **8N1** format has 1 start bit, 8 data bits, no parity, and 1 stop bit, or 10 bits per byte. Throughput and per-message time are:

$$B_{bytes/s} = \frac{f_{baud}}{10}, \qquad t_{msg} = \frac{10\,N}{f_{baud}}$$

At 115200 baud, a 12-byte packet takes about 1.04 ms. Baud rate error between the two ends must stay within a few percent, or sampling drifts and framing errors appear. Clock-source accuracy on microcontrollers matters at high baud rates.

#### Physical-Layer Standards

| Property | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- |
| Signalling | Single-ended, ±3 to ±15 V | Differential, one driver | Differential, multiple drivers |
| Nodes | 2 | 1 driver, up to 10 receivers | Up to 32 unit loads (more with low-load transceivers) |
| Duplex | Full | Full (4-wire) | Half (2-wire) or full (4-wire) |
| Typical reach | About 15 m | Up to about 1200 m at low rates | Up to about 1200 m at low rates |
| Max rate | Typically ≤ 1 Mbit/s | Up to about 10 Mbit/s | Up to about 10 Mbit/s |

Reach and rate trade off: the maximum achievable rate drops as cable length increases.

#### RS-485 Design Checklist

- **Termination:** about 120 Ω at the two physical ends of the bus only, matching the cable's characteristic impedance.
- **Bias (fail-safe) resistors:** hold the idle bus in a defined state so receivers do not interpret noise as data.
- **Direction control:** half-duplex transceivers need DE/RE driven. Use hardware auto-direction transceivers, or the driver's RS-485 mode (on Linux, the `TIOCSRS485` ioctl or `serial.rs485`), to avoid clipping the last byte.
- **Topology:** a linear daisy-chain with short stubs, not a star.
- **Isolation and protection:** isolated transceivers and TVS diodes in noisy or multi-cabinet installations.

#### Common Serial Sensor Protocols

- **NMEA 0183** (GNSS receivers): ASCII sentences with an XOR checksum, typically 4800 or 9600 baud, though modern receivers often run faster.
- **Vendor binary protocols** (for example, u-blox UBX): sync bytes, class and ID, length, payload, and checksum.
- **Dynamixel Protocol 2.0:** smart servo and sensor packets over TTL half-duplex or RS-485.
- **SBUS:** inverted UART at 100 kbaud, 8E2, for RC receivers.

#### Robust Framing and Parsing

Serial links deliver an unframed byte stream, so the parser must resynchronize after noise or partial reads. A typical frame is `SYNC | LEN | PAYLOAD | CRC`.

**Example**

```python
SYNC = b"\xAA\x55"

def crc8(data: bytes, poly: int = 0x07, init: int = 0x00) -> int:
    crc = init
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = ((crc << 1) ^ poly) & 0xFF if crc & 0x80 else (crc << 1) & 0xFF
    return crc

class FrameParser:
    """Stream parser for: SYNC(2) | LEN(1) | PAYLOAD(LEN) | CRC8(1), CRC over LEN+PAYLOAD."""
    def __init__(self, max_len: int = 64):
        self.buf = bytearray()
        self.max_len = max_len

    def feed(self, data: bytes):
        self.buf.extend(data)
        frames = []
        while True:
            i = self.buf.find(SYNC)
            if i < 0:
                del self.buf[:-1]          # keep last byte; it may be the first sync byte
                break
            if i > 0:
                del self.buf[:i]           # discard garbage before sync
            if len(self.buf) < 3:
                break
            length = self.buf[2]
            if length > self.max_len:
                del self.buf[:1]           # implausible length: false sync, resync
                continue
            total = 3 + length + 1
            if len(self.buf) < total:
                break                      # wait for more bytes
            if crc8(bytes(self.buf[2:3 + length])) == self.buf[3 + length]:
                frames.append(bytes(self.buf[3:3 + length]))
                del self.buf[:total]
            else:
                del self.buf[:1]           # bad CRC: resync
        return frames

payload = b"\x01\x02\x03"
frame = SYNC + bytes([len(payload)]) + payload
frame += bytes([crc8(frame[2:])])
p = FrameParser()
print(p.feed(b"\x00\x11" + frame[:4]))   # partial frame preceded by garbage
print(p.feed(frame[4:]))                 # remainder completes the frame
```

**Output**

```text
[]
[b'\x01\x02\x03']
```

---

### I2C

#### Electrical and Protocol Basics

I2C (Inter-Integrated Circuit) is a two-wire, multidrop, half-duplex bus: **SDA** (data) and **SCL** (clock). Both lines are open-drain with pull-up resistors, so any device can pull a line low and no device drives it high. This enables wired-AND behavior for clock stretching and multi-master arbitration.

| Mode | Max clock | Notes |
| --- | --- | --- |
| Standard | 100 kHz | Max rise time 1000 ns |
| Fast | 400 kHz | Max rise time 300 ns |
| Fast-mode Plus | 1 MHz | Max rise time 120 ns; stronger sink current |
| High-speed | 3.4 MHz | Requires special bus-master handling |
| Ultra Fast | 5 MHz | Unidirectional write-only |

Devices use a 7-bit address (with an optional 10-bit extension) plus a read/write bit. Several address ranges are reserved, and many sensors expose only one to four selectable addresses.

#### Typical Register Read Transaction

```mermaid
sequenceDiagram
    participant M as Controller
    participant S as Sensor 0x48
    M->>S: START, Address 0x48 + Write
    S-->>M: ACK
    M->>S: Register pointer 0x00
    S-->>M: ACK
    M->>S: Repeated START, Address 0x48 + Read
    S-->>M: ACK
    S-->>M: Data byte 1 (MSB)
    M->>S: ACK
    S-->>M: Data byte 2 (LSB)
    M->>S: NACK
    M->>S: STOP
```

The master sends NACK after the final byte to tell the slave to release the bus before STOP.

#### Pull-Up Resistor Sizing

The pull-up must be small enough to meet the rise time with the total bus capacitance $C_b$, and large enough that devices can sink the current while holding the line below $V_{OL}$:

$$R_{p(max)} = \frac{t_r}{0.8473\,C_b}, \qquad R_{p(min)} = \frac{V_{DD}-V_{OL(max)}}{I_{OL}}$$

**Example:** Fast mode, $V_{DD}=3.3\,\text{V}$, $C_b=100\,\text{pF}$, $t_r=300\,\text{ns}$, $V_{OL}=0.4\,\text{V}$, $I_{OL}=3\,\text{mA}$:

$$R_{p(max)} = \frac{300\times10^{-9}}{0.8473\times100\times10^{-12}} \approx 3.54\,\text{k}\Omega, \qquad R_{p(min)} = \frac{3.3-0.4}{0.003} \approx 967\,\Omega$$

A value around 2.2 kΩ is a safe pick. The specification limits $C_b$ to 400 pF for Standard and Fast modes, so I2C suits short on-board or in-enclosure wiring, not long cables.

#### Practical Features and Pitfalls

- **Clock stretching:** a slave holds SCL low to delay the master. Some controllers handle it poorly (a known concern with certain SoC I2C peripherals) [behavior varies by hardware and driver].
- **Address conflicts:** use an I2C multiplexer (for example, TCA9548A-class parts) or devices with address-select pins.
- **Level shifting:** use bidirectional open-drain level shifters between voltage domains.
- **Stuck bus:** if a slave holds SDA low after a reset mid-transfer, the master can toggle SCL up to 9 times, then issue STOP, to clock the slave out of its state ("bus clear").
- **Variants:** SMBus adds timeouts and optional packet error checking (PEC). I3C (MIPI) adds dynamic addressing, in-band interrupts, and higher data rates (up to 12.5 MHz in SDR mode).

**Example**

```python
from smbus2 import SMBus

I2C_BUS = 1
ADDR = 0x48         # TMP117 with ADD0 tied to GND
REG_TEMP = 0x00
LSB_C = 0.0078125   # degrees C per LSB for TMP117

with SMBus(I2C_BUS) as bus:
    msb, lsb = bus.read_i2c_block_data(ADDR, REG_TEMP, 2)
    raw = int.from_bytes(bytes([msb, lsb]), "big", signed=True)
    print(f"{raw * LSB_C:.4f} C")
```

**Output** (raw bytes `0x0C 0x50`, which is 3152 LSB)

```text
24.6250 C
```

Many I2C sensors transmit multi-byte values most-significant-byte first. The SMBus `read_word_data` call assumes little-endian byte order and would require a byte swap here, so block reads avoid the confusion.

---

### SPI

#### Signals and Modes

SPI (Serial Peripheral Interface) is a synchronous, full-duplex, single-master bus with four signals: **SCLK**, **MOSI**, **MISO**, and one **CS** (chip select) per slave. There is no addressing or acknowledgement in the protocol itself. Clock rates reach tens of MHz, so SPI is the usual choice for IMUs, high-rate ADCs, and magnetic encoders.

| Mode | CPOL | CPHA | Idle clock | Data sampled on |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | Low | Rising edge |
| 1 | 0 | 1 | Low | Falling edge |
| 2 | 1 | 0 | High | Falling edge |
| 3 | 1 | 1 | High | Rising edge |

Master and slave must agree on the mode. A mismatched mode is a frequent cause of bit-shifted or garbage readings.

#### Transaction Time and Patterns

For a command byte and $N$ data bytes at clock $f_{SCLK}$:

$$t_{xfer}\approx\frac{8\,(N+1)}{f_{SCLK}} + t_{CS}$$

where $t_{CS}$ is the chip-select setup and hold overhead. Reading 12 bytes of IMU data at 1 MHz takes about $8\times13/10^6 \approx 104\,\mu\text{s}$, versus about 345 µs on 400 kHz I2C and about 1.04 ms on 115200 baud UART, ignoring inter-byte gaps.

Typical register access uses a read flag in the address byte and an auto-increment flag for burst reads. Burst-reading all axes in one chip-select assertion gives a coherent sample set.

Many sensors provide a **data-ready (DRDY) interrupt** pin and a **FIFO**. The interrupt tells the host when a new sample exists, avoiding blind polling, and the FIFO tolerates scheduling jitter on non-real-time operating systems.

**Example**

```python
import spidev, struct

spi = spidev.SpiDev()
spi.open(0, 0)                 # bus 0, chip select 0
spi.max_speed_hz = 1_000_000
spi.mode = 0b00                # CPOL=0, CPHA=0 (Mode 0)

READ, MULTI = 0x80, 0x40       # LIS3DH: bit 7 = read, bit 6 = address auto-increment

def read_reg(reg, n=1):
    cmd = reg | READ | (MULTI if n > 1 else 0)
    return spi.xfer2([cmd] + [0x00] * n)[1:]

assert read_reg(0x0F)[0] == 0x33      # WHO_AM_I identity check
spi.xfer2([0x20, 0x57])               # CTRL_REG1: 100 Hz, X/Y/Z enabled
spi.xfer2([0x23, 0x88])               # CTRL_REG4: block data update + high-resolution

x, y, z = struct.unpack("<hhh", bytes(read_reg(0x28, 6)))   # little-endian int16
x, y, z = (v >> 4 for v in (x, y, z))                       # 12-bit left-justified data
print(x, y, z)
```

**Output** (sensor at rest, Z axis up; values depend on the device)

```text
-12 8 1004
```

The right-shift and scale (1 mg/LSB at ±2 g in high-resolution mode) are specific to this device's configuration and must be taken from its datasheet.

#### SPI Pitfalls

- Long wires cause ringing and clock-edge distortion. Keep traces short and use series resistors on SCLK.
- Slaves must release MISO when not selected, or shared-MISO buses collide.
- Hold CS low for an entire burst. Some drivers toggle it between bytes by default, so use the driver's `cs_change` and transfer-list controls.
- Daisy-chained SPI devices (shift-register style) share one CS and pass data through, which saves pins but makes every transfer as long as the full chain.

---

### Synchronous Serial Encoder Interfaces: SSI and BiSS-C

Absolute encoders report their position directly as a digital word.

- **SSI (Synchronous Serial Interface):** the master sends a differential clock, and the encoder shifts out position data (binary or Gray code) on a differential data line. It has no built-in error checking, and a monoflop (idle) time between readings must be respected. Maximum clock rate falls as cable length grows.
- **BiSS-C:** an open, bidirectional protocol compatible with SSI-style wiring, with CRC-protected data, register access, and clock rates up to about 10 MHz. It supports daisy-chaining multiple sensors and is widely used for servo feedback.

Use differential (RS-422) transceivers for both, and latch position on a hardware trigger for deterministic sampling instants.

---

### CAN and CAN FD

#### Fundamentals

CAN (Controller Area Network) is a two-wire differential multi-master bus (CANH and CANL) with 120 Ω termination at both ends. Messages carry an **identifier** (not a destination address) that also sets priority through bitwise arbitration. The lowest ID wins the bus without collision, which gives bounded latency for high-priority traffic.

| Property | Classical CAN | CAN FD |
| --- | --- | --- |
| Max payload | 8 bytes | 64 bytes |
| Bit rate | Up to 1 Mbit/s | Arbitration phase up to 1 Mbit/s; data phase commonly 2–8 Mbit/s |
| CRC | 15-bit | 17-bit or 21-bit |

CAN XL extends payloads further (up to 2048 bytes) with higher data-phase rates.

Typical maximum bus length versus bit rate (guidance only; actual limits depend on cable, topology, and stub length): about 40 m at 1 Mbit/s, about 100 m at 500 kbit/s, about 250 m at 250 kbit/s, and about 500 m at 125 kbit/s.

#### Bus Load Calculation

A standard-ID frame with $n$ data bytes has about $44+8n$ bits before stuffing, plus 3 interframe bits. Worst-case bit stuffing adds up to $\lfloor (34+8n-1)/4 \rfloor$ bits. For $n=8$ the worst case is 135 bits per frame:

$$U = \frac{\sum_i f_i\cdot b_i}{f_{bit}}$$

where $f_i$ is the transmission rate of message $i$ and $b_i$ its worst-case bit length.

**Example:** 10 sensors, each sending one 8-byte frame at 100 Hz, on a 500 kbit/s bus:

$$U = \frac{10\times100\times135}{500{,}000} = 0.27 = 27\%$$

A planning ceiling of roughly 30–50% worst-case load leaves headroom for retransmissions and future messages [Inference: a common heuristic, not a standard].

#### Higher-Layer Protocols

- **CANopen** (CiA 301): defines NMT (network management), heartbeat, PDO (process data objects for cyclic real-time data), SDO (service data objects for configuration), SYNC, and an object dictionary. CiA 402 covers drives and CiA 404 covers measuring devices.
- **J1939:** vehicle and heavy-machinery PGN/SPN scheme.
- **Custom ID maps:** allocate ID blocks by priority (safety, control, sensor data, diagnostics), and include a message counter so receivers detect lost frames.

#### Linux SocketCAN Usage

```text
sudo ip link set can0 up type can bitrate 500000
sudo ip link set can0 up type can bitrate 500000 dbitrate 2000000 fd on
candump can0
```

Use one of the two `ip link` lines (classical CAN or CAN FD).

**Example**

```python
import struct
import can

bus = can.Bus(channel="can0", interface="socketcan")
try:
    while True:
        msg = bus.recv(timeout=0.1)
        if msg is None:
            continue                      # timeout: mark data stale, feed watchdog
        if msg.arbitration_id == 0x123 and msg.dlc >= 4:
            a, b = struct.unpack("<hh", bytes(msg.data[:4]))
            print(f"t={msg.timestamp:.6f} a={a} b={b}")
finally:
    bus.shutdown()
```

**Output** (illustrative)

```text
t=1767312000.123456 a=512 b=-37
```

CAN controllers maintain transmit and receive error counters. A node that accumulates too many errors goes **bus-off**, and the application must implement an explicit recovery policy.

---

### Industrial Fieldbus and Industrial Ethernet

#### Protocol Comparison

| Protocol | Medium | Access model | Typical cycle | Sensor relevance |
| --- | --- | --- | --- | --- |
| Modbus RTU | RS-485 serial | Master polls slaves | 10–100 ms typical | Legacy meters, simple sensors |
| Modbus TCP | Ethernet (TCP port 502) | Client/server | 10–100 ms typical | Gateways, energy meters |
| IO-Link | 3-wire point-to-point, 24 V | Master cyclic exchange | Roughly 0.4–several ms | Smart sensors with parameterization |
| PROFIBUS DP | RS-485 up to 12 Mbit/s | Master polling | ms range | Legacy plants |
| PROFINET RT/IRT | Ethernet | Scheduled, with IRT hardware | RT in ms; IRT sub-ms | Factory I/O, drives |
| EtherCAT | Ethernet, on-the-fly processing | Single frame passes all slaves | About 50 µs to several ms | Servo drives, encoders, F/T sensors |
| EtherNet/IP | Ethernet, CIP over UDP/TCP | Producer/consumer | ms range | Factory I/O |
| CANopen | CAN | PDO/SYNC | 1–10 ms | Drives, distributed sensors |
| OPC UA | TCP, or pub/sub over UDP/MQTT/TSN | Client/server and pub/sub | Not hard real-time by itself | Information model, integration |
| MQTT | TCP | Publish/subscribe | Variable | Telemetry, not control |

#### Modbus

Modbus organizes data as four logical tables:

| Table | Access | Function codes |
| --- | --- | --- |
| Coils | Read/write bits | 0x01, 0x05, 0x0F |
| Discrete inputs | Read-only bits | 0x02 |
| Input registers | Read-only 16-bit | 0x04 |
| Holding registers | Read/write 16-bit | 0x03, 0x06, 0x10 |

An RTU frame is `Address (1) | Function (1) | Data (n) | CRC-16 (2, low byte first)`. The CRC-16 uses reflected polynomial 0xA001 with initial value 0xFFFF. Frames are delimited by idle gaps (at least 3.5 character times at or below 19200 baud). Modbus TCP replaces the CRC with a 7-byte MBAP header (transaction ID, protocol ID, length, unit ID), because TCP provides its own integrity.

Practical pitfalls:

- Vendor manuals sometimes list 1-based register numbers (for example, 40001), while the protocol data unit uses 0-based addresses. An off-by-one is a classic bug.
- 32-bit floats occupy two registers, and word and byte order vary by vendor (ABCD, CDAB, and so on). Verify with a known test value.
- Master timeouts and retries must be tuned so one dead slave does not stall the poll cycle.

**Example**

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

# Read 2 holding registers starting at address 0 from slave 1 (function 0x03)
pdu = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x02])
crc = crc16_modbus(pdu)
frame = pdu + crc.to_bytes(2, "little")
print(frame.hex(" "))
```

**Output**

```text
01 03 00 00 00 02 c4 0b
```

#### IO-Link

IO-Link (IEC 61131-9, SDCI) is a point-to-point link over a standard 3-wire sensor cable (L+, L-, and C/Q signal), with cables up to 20 m. An IO-Link **master** typically has multiple ports and connects upstream to a fieldbus such as PROFINET or EtherCAT. Its main properties:

- Transmission speeds: COM1 4.8 kbaud, COM2 38.4 kbaud, COM3 230.4 kbaud. Minimum cycle times of roughly 400 µs are possible on COM3 [device-dependent].
- Three data channels: cyclic **process data**, acyclic **service data** (parameters, identification), and **events** (diagnostics).
- Ports can fall back to standard I/O (SIO) mode for basic digital sensors.
- An **IODD** file describes each device's parameters, so tools can configure it without custom code. Replacing a failed sensor can restore its parameters automatically.

#### EtherCAT

EtherCAT sends one Ethernet frame (EtherType 0x88A4) that passes through every slave. Each slave extracts its outputs and inserts its inputs "on the fly" in hardware (the EtherCAT slave controller, ESC). Key properties:

- Very low per-node latency and high utilization of the Ethernet frame.
- **Distributed clocks (DC)** synchronize slave clocks, with sub-microsecond jitter typical, enabling simultaneous sampling across axes.
- **PDO mapping** selects which objects (such as encoder position or torque) are exchanged cyclically, with the **ESI** XML file describing each slave.
- Open-source and commercial masters exist, for example SOEM and IgH EtherCAT Master. A real-time master typically needs a dedicated NIC and a real-time kernel or well-isolated CPU core.

#### Self-Describing Device Files

| Technology | Description file |
| --- | --- |
| IO-Link | IODD |
| EtherCAT | ESI (XML) |
| PROFINET | GSDML |
| EtherNet/IP and CANopen | EDS |
| GenICam cameras | GenICam XML (feature tree) |

#### Functional Safety

Safety-rated sensors (safety laser scanners, light curtains, safe encoders) use either hardwired redundant outputs (OSSD) or safety protocols over standard buses: Safety over EtherCAT (FSoE), PROFIsafe, and CIP Safety. They add sequence counters, time expectation, and strong CRCs inside a "black channel". Certification applies to the whole safety function, not only the protocol.

---

### High-Bandwidth Perception Sensor Interfaces

#### Interface Overview

| Interface | Bandwidth | Typical use | Notes |
| --- | --- | --- | --- |
| GigE Vision (1000BASE-T) | 1 Gbit/s | Industrial cameras, LiDAR | Up to 100 m cable, PoE possible, UDP streaming |
| 10GigE | 10 Gbit/s | High-resolution or high-frame-rate cameras | Needs capable NIC and CPU for packet handling |
| USB3 Vision / UVC | 5 Gbit/s and up | Depth and machine-vision cameras | Short passive cables, bus power |
| MIPI CSI-2 | Multi-Gbit/s per lane group | Embedded camera modules | Board-level, needs SoC and ISP support |
| GMSL / FPD-Link (SerDes) | Multi-Gbit/s | Automotive or mobile-robot cameras | Coax or shielded twisted pair; reach from metres to about 15 m depending on generation and cable |
| CoaXPress | Up to 12.5 Gbit/s per coax (CXP-12) | High-speed machine vision | Power and trigger over coax, needs frame grabber |
| Automotive Ethernet (100BASE-T1, 1000BASE-T1) | 100 Mbit/s – 1 Gbit/s | Radar, LiDAR, cameras | Single twisted pair, optional power over data lines |

**GenICam** standardizes camera feature access (naming and control), with GigE Vision and USB3 Vision defining transport. On Linux, Aravis is a common open-source library for these cameras, and V4L2 and libcamera cover UVC and CSI cameras.

#### Bandwidth Budgeting

Uncompressed camera bandwidth is:

$$B = W\times H\times b_{pix}\times f_{fps}$$

- 1920×1080, 3 bytes/pixel (RGB8), 30 fps: $2{,}073{,}600\times3\times30 = 186.6\,\text{MB/s}\approx1.49\,\text{Gbit/s}$, which exceeds a single Gigabit Ethernet link.
- 1920×1080 mono8 (1 byte/pixel) at 30 fps: about 62.2 MB/s, or 498 Mbit/s, which fits.

For LiDAR with $R_{pts}$ points per second and $b_{pt}$ bytes per point (header overhead ignored):

$$B = R_{pts}\cdot b_{pt}\cdot 8$$

A 640,000 points/s sensor at 16 bytes per point produces about 82 Mbit/s, which is near the practical ceiling of a 100 Mbit/s link and comfortable on gigabit.

#### LiDAR and Radar Interfaces

Most spinning and solid-state LiDARs stream UDP packets of measurements, usually in vendor-defined formats, plus a separate control channel (HTTP, TCP, or a vendor API). Practical considerations:

- Packet loss causes missing azimuth blocks, so enlarge the socket receive buffer (on Linux, `net.core.rmem_max` and per-socket `SO_RCVBUF`) and run the receive loop on its own thread.
- Use jumbo frames only if the entire path supports them.
- Time-stamp sources include sensor internal clock, GPS with PPS and NMEA, or PTP, and the driver must convert the packet time into the host time base.
- Automotive and mobile-robot radars commonly use CAN FD for object lists and automotive Ethernet or CSI-2 for raw data, depending on the product.

#### Camera Triggering

For multi-camera rigs and sensor fusion, use a **hardware trigger** line (a GPIO pulse or the camera's trigger input) and **strobe output** to synchronize exposure across cameras, LiDAR, and IMU. Distinguish exposure start, exposure middle, and frame-arrival times. A rolling-shutter camera exposes rows at different instants and needs row-time compensation for precise fusion.

---

### Time Synchronization and Timestamping

#### Why It Matters

Sensor fusion assumes each measurement is associated with the correct instant. A timing error $\Delta t$ becomes a position error $\Delta x = v\,\Delta t$ and an orientation error $\Delta\theta = \omega\,\Delta t$.

**Example:** a robot at 2 m/s with a 10 ms timestamp error sees a 2 cm displacement. At 1 rad/s yaw rate, a 5 ms skew is 5 mrad (about 0.29°), which shifts a LiDAR return at 10 m by about 5 cm.

#### Synchronization Mechanisms

| Mechanism | Accuracy class | Notes |
| --- | --- | --- |
| NTP | Milliseconds | Adequate for logging, not tight fusion |
| GNSS PPS plus NMEA time | Sub-microsecond to microseconds | PPS gives the edge, NMEA gives the second label |
| PTP (IEEE 1588-2008) | Sub-microsecond with hardware timestamping | Needs PTP-aware NICs and, ideally, switches |
| gPTP (IEEE 802.1AS) | Sub-microsecond | PTP profile used by TSN and automotive Ethernet |
| EtherCAT distributed clocks | Sub-microsecond | Within the EtherCAT segment |
| Hardware trigger lines | Microseconds or better | Simple and deterministic for a few devices |

PTP exchanges four timestamps: $t_1$ (master sends Sync), $t_2$ (slave receives Sync), $t_3$ (slave sends Delay_Req), and $t_4$ (master receives Delay_Req). Assuming a symmetric path:

$$\text{offset} = \frac{(t_2-t_1)-(t_4-t_3)}{2}, \qquad \text{mean path delay} = \frac{(t_2-t_1)+(t_4-t_3)}{2}$$

On Linux, `linuxptp` provides `ptp4l` (protocol daemon) and `phc2sys` (synchronize the system clock to the NIC's hardware clock):

```text
sudo ptp4l -i eth0 -m
sudo phc2sys -s eth0 -c CLOCK_REALTIME -O 0 -m
```

Configuration (profile, hardware versus software timestamping, slave-only mode) varies with the NIC and the network, so treat the above as a starting point.

Time-Sensitive Networking (TSN) adds IEEE 802.1Qbv scheduled traffic and 802.1Qbu/802.3br frame preemption, so time-critical sensor and control streams get bounded latency on shared Ethernet.

#### Driver-Level Timestamping

From best to worst:

1. **Sensor-provided hardware timestamp**, mapped to host time through a clock-offset estimate.
2. **Interrupt timestamp** captured in the ISR or by an input-capture timer on a DRDY or trigger edge.
3. **Driver receive timestamp** from `SO_TIMESTAMPING` on sockets or the kernel packet timestamp.
4. **Application read time**, which includes scheduling and queuing delay and is usually the least accurate.

When a device has its own free-running clock, estimate a linear mapping between device time and host time with regression or a lower-envelope filter over many samples. Never trust a single sample, because transport jitter inflates it.

---

### Electrical Design and Signal Integrity

- **Ground loops:** differing ground potentials between cabinets inject current in shields and signal returns. Use galvanic isolation (digital isolators, isolated transceivers, isolation amplifiers) and ground shields at one end for low-frequency signals or both ends for high-frequency noise [site-specific practice].
- **Twisted pairs and shielding:** differential links (RS-485, CAN, RS-422, Ethernet) rely on twist for common-mode rejection.
- **Termination:** match the characteristic impedance (120 Ω for CAN and RS-485, 100 Ω for Ethernet pairs) at the line ends, and avoid long stubs.
- **Protection:** ESD and surge diodes (TVS), series resistors, reverse-polarity protection, and fusing at the connector.
- **Level compatibility:** 1.8 V, 3.3 V, and 5 V logic domains need appropriate level translators. Open-drain buses (I2C) need bidirectional translators.
- **Connectors:** M8 and M12 (with defined coding for sensors, Ethernet, and fieldbus) provide strain relief and ingress protection in industrial robots.
- **Power delivery:** IO-Link supplies L+ on the cable. Ethernet devices can use PoE (IEEE 802.3af/at/bt). Automotive Ethernet can use power over data lines (PoDL). USB and CoaXPress carry power over the data cable. Budget the cable voltage drop and inrush current.
- **EMC:** route sensor cables away from motor power cables, cross them at 90°, use ferrites and filters where needed, and keep high-speed clocks off analog inputs.

---

### Reliability: Error Detection, Fault Handling, and Diagnostics

#### Error Detection

| Mechanism | Detects | Examples |
| --- | --- | --- |
| Parity | Single-bit errors | UART |
| Checksum (sum or XOR) | Some random errors | NMEA, simple vendor protocols |
| CRC | Burst errors with high probability | CAN (15/17/21-bit), Modbus RTU CRC-16, Ethernet FCS CRC-32, BiSS-C |
| Sequence counter or alive counter | Lost, duplicated, or frozen messages | Safety protocols, custom CAN schemes |
| Timestamp or timeout | Stale data | Heartbeats, watchdogs |

#### Fault Handling Patterns

| Failure mode | Symptom | Mitigation |
| --- | --- | --- |
| Wire break or disconnect | Timeouts, zero readings, 4–20 mA below 3.6 mA | Heartbeat or timeout monitoring, live-zero checks |
| Bus lockup (I2C SDA held low) | All devices on the bus unresponsive | Bus-clear clock pulses, power-cycle via GPIO switch, bus recovery in the kernel driver |
| CAN bus-off | Node stops transmitting | Controlled recovery with backoff, fault logging |
| Buffer overflow or packet loss | Gaps in UDP or serial streams | Larger buffers, dedicated receive threads, loss counters |
| Frozen sensor output | Repeating identical values with valid CRC | Alive counters, plausibility and variance checks |
| Clock drift | Fusion inconsistencies | Continuous offset estimation, PTP or PPS discipline |
| EMI-induced bit errors | Occasional CRC failures | Shielding, isolation, retry with limit |

Additional practices:

- Use bounded **retries with backoff**, and escalate to a degraded mode rather than blocking the control loop.
- Run **plausibility checks** (physical range, rate of change, cross-sensor consistency) and **redundant sensing** for critical measurements.
- Publish structured **diagnostics** (for ROS 2, the `diagnostic_msgs/DiagnosticArray` message) with counters for CRC errors, timeouts, dropped packets, and bus-off events.

---

### Software Integration: Drivers, Hardware Abstraction, and Middleware

#### Layered Driver Design

Separate responsibilities so each layer can be tested independently:

1. **Transport:** open, read, write, and timeout handling for a specific bus (I2C, SPI, serial, CAN, UDP).
2. **Codec:** pure functions that encode and decode frames, with no I/O. This makes unit tests and replay of recorded byte streams trivial.
3. **Device driver:** device initialization, calibration, scaling, state machine, and fault policy.
4. **Publisher or hardware interface:** exposes data to the rest of the system with correct units, frame IDs, and timestamps.

#### Linux Kernel and User-Space Access

| Bus | Common access path |
| --- | --- |
| I2C | `/dev/i2c-N` (i2c-dev), kernel drivers, IIO or hwmon |
| SPI | `/dev/spidevB.C` (spidev), kernel drivers, IIO |
| UART/RS-485 | `/dev/ttyS*`, `/dev/ttyUSB*`, termios, `TIOCSRS485` |
| CAN | SocketCAN (`can0`), AF_CAN sockets |
| GPIO | libgpiod (character device `/dev/gpiochipN`) |
| Ethernet sensors | UDP/TCP sockets, `AF_PACKET`, `SO_TIMESTAMPING` |
| Cameras | V4L2 (`/dev/videoN`), libcamera, Aravis for GigE/USB3 Vision |

The **Industrial I/O (IIO)** subsystem provides standard kernel drivers and buffered, triggered sampling for many I2C and SPI sensors (IMUs, ADCs, pressure sensors), exposed under `/sys/bus/iio/devices`. Prefer a mainline IIO driver over a custom userspace driver when one exists.

#### Real-Time Considerations

- Keep blocking I/O out of the control loop thread. Use a dedicated acquisition thread with a lock-free ring buffer.
- Use DMA and interrupts for high-rate buses on microcontrollers.
- On Linux, use real-time scheduling (`SCHED_FIFO`), CPU isolation, and a `PREEMPT_RT` kernel when deadlines are tight. Latency results depend on hardware, kernel configuration, and load, so measure with your own workload.

#### ROS 2 Integration

ROS 2 publishes sensor data on topics using standard message types: `sensor_msgs/Imu`, `LaserScan`, `PointCloud2`, `Image`, `CameraInfo`, `NavSatFix`, `Range`, `Temperature`, and `JointState`. Conventions: SI units, a meaningful `header.frame_id`, and a `header.stamp` that reflects the measurement time. **QoS (Quality of Service)** profiles define reliability, durability, and queue depth for DDS (Data Distribution Service) communication. High-rate sensor topics normally use the sensor-data profile (best-effort reliability, volatile durability, small keep-last queue) so a slow subscriber does not stall the publisher. For control hardware, `ros2_control` defines a `hardware_interface::SensorInterface` that exposes sensor values as state interfaces. For microcontrollers, micro-ROS lets constrained devices participate via serial or UDP transports.

**Example**

```python
import spidev
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import Imu

G = 9.80665
READ, MULTI = 0x80, 0x40

class AccelDriver(Node):
    def __init__(self):
        super().__init__("accel_driver")
        self.declare_parameter("spi_bus", 0)
        self.declare_parameter("spi_cs", 0)
        self.declare_parameter("rate_hz", 100.0)
        self.declare_parameter("frame_id", "imu_link")

        self.spi = spidev.SpiDev()
        self.spi.open(self.get_parameter("spi_bus").value, self.get_parameter("spi_cs").value)
        self.spi.max_speed_hz = 1_000_000
        self.spi.mode = 0

        if self.spi.xfer2([0x0F | READ, 0x00])[1] != 0x33:
            raise RuntimeError("Unexpected WHO_AM_I: check wiring, SPI mode, chip select")
        self.spi.xfer2([0x20, 0x57])   # 100 Hz, XYZ enabled
        self.spi.xfer2([0x23, 0x88])   # block data update + high-resolution

        self.errors = 0
        self.pub = self.create_publisher(Imu, "imu/data_raw", qos_profile_sensor_data)
        self.create_timer(1.0 / self.get_parameter("rate_hz").value, self.poll)

    def poll(self):
        stamp = self.get_clock().now().to_msg()   # receive-time stamp; hardware stamps are better
        try:
            raw = self.spi.xfer2([0x28 | READ | MULTI] + [0] * 6)[1:]
        except OSError as exc:
            self.errors += 1
            self.get_logger().warn(f"SPI error #{self.errors}: {exc}")
            return
        x, y, z = (int.from_bytes(bytes(raw[i:i + 2]), "little", signed=True) >> 4
                   for i in (0, 2, 4))
        msg = Imu()
        msg.header.stamp = stamp
        msg.header.frame_id = self.get_parameter("frame_id").value
        msg.orientation_covariance[0] = -1.0        # convention: no orientation estimate
        msg.angular_velocity_covariance[0] = -1.0   # convention: no gyroscope data
        scale = 0.001 * G                           # 1 mg/LSB at +/-2 g, 12-bit mode (datasheet-specific)
        msg.linear_acceleration.x = x * scale
        msg.linear_acceleration.y = y * scale
        msg.linear_acceleration.z = z * scale
        self.pub.publish(msg)

def main():
    rclpy.init()
    node = AccelDriver()
    try:
        rclpy.spin(node)
    finally:
        node.spi.close()
        node.destroy_node()
        rclpy.shutdown()

if __name__ == "__main__":
    main()
```

Python timers and the Linux scheduler add jitter, so for high-rate or timing-critical sensing, move acquisition into a real-time-capable component (a microcontroller with hardware timestamping, or a C++ node on an isolated core) and publish the measurement time rather than the callback time.

---

### Reference Topology

A mobile manipulator typically uses several interface classes, each matched to its sensors.

```mermaid
flowchart LR
    subgraph HOST["Main Compute with ROS 2"]
        NODES["Drivers and Fusion Nodes"]
        ECAT["EtherCAT Master NIC"]
        GBE["Gigabit Ethernet NIC with PTP"]
        CANA["CAN FD Adapter"]
        SER["USB or UART"]
    end

    ECAT -->|"EtherCAT 1 kHz"| DRV1["Joint Drive 1 with SSI or BiSS-C encoder"]
    DRV1 --> DRV2["Joint Drive 2"]
    DRV2 --> FTS["Force and Torque Sensor"]

    GBE -->|"GigE and PTP"| SW["Managed Switch"]
    SW --> LIDAR["3D LiDAR over UDP"]
    SW --> CAM1["Camera 1 GigE Vision"]
    SW --> CAM2["Camera 2 GigE Vision"]

    CANA -->|"CAN FD 500 kbit/s"| BMS["Battery Management"]
    CANA --> GRIP["Gripper Controller"]

    SER --> MCU["Sensor MCU"]
    MCU -->|"SPI"| IMU["IMU with DRDY timestamp"]
    GNSS["GNSS Receiver"] -->|"UART and PPS"| MCU

    SAFE["Safety Laser Scanner"] -->|"Safety fieldbus"| PLC["Safety Controller"]
```

#### Example Bandwidth Budget

| Sensor | Interface | Rate and payload | Approximate bandwidth |
| --- | --- | --- | --- |
| 3D LiDAR | Gigabit Ethernet UDP | 640,000 points/s at 16 B | 82 Mbit/s |
| 2 × mono cameras | One GigE link each | 1280×720 mono8 at 30 fps | 221 Mbit/s per camera |
| IMU | SPI via MCU | 400 Hz, 12 B | 38.4 kbit/s |
| 7 joint drives | EtherCAT | 1 kHz, 32 B per joint of process data | About 1.8 Mbit/s (process data only, ignoring frame overhead) |
| Battery management | CAN FD at 500 kbit/s | 5 frames at 10 Hz | About 1.35% worst-case bus load |

Giving each camera its own gigabit link, or using one 10GigE or USB3 path, keeps each stream well below link capacity. The EtherCAT and perception networks stay on separate NICs so bursty image traffic cannot disturb the cyclic control frames.

---

### Protocol Selection Guide

| Requirement | Candidate interfaces | Notes |
| --- | --- | --- |
| Low-cost on-board sensor, a few bytes at kHz | SPI, I2C | SPI for speed, I2C for pin economy |
| High-rate IMU or ADC | SPI with DRDY interrupt and FIFO | Hardware timestamp on the interrupt |
| Cable of tens of metres, noisy environment | CAN FD, RS-485, IO-Link, EtherCAT | Differential signalling, isolation |
| Many distributed nodes, event-driven | CAN FD, CANopen | Priority arbitration bounds latency |
| Hard real-time multi-axis feedback | EtherCAT, PROFINET IRT, TSN | Distributed clocks, cyclic deterministic frames |
| Smart sensor with remote parameterization | IO-Link | IODD files, automatic device replacement |
| Legacy meters and simple instruments | Modbus RTU/TCP | Low speed, simple master |
| Camera or LiDAR streaming | GigE Vision, 10GigE, USB3, MIPI CSI-2, GMSL | Check bandwidth, cable length, CPU load |
| Safety-rated sensing | Safety fieldbus (FSoE, PROFIsafe, CIP Safety) or OSSD | Certified end to end |
| Multi-sensor fusion with tight timing | PTP or gPTP, PPS, hardware triggers | Design timing together with the interface |

---

### Common Pitfalls and Design Checklist

- Verify **electrical compatibility** first: logic levels, open-drain versus push-pull, common mode range, and isolation.
- Confirm **mode, polarity, and bit order**: SPI CPOL/CPHA, UART parity and stop bits, endianness of multi-byte values.
- Calculate **bandwidth and worst-case latency**, including protocol overhead, stuffing, and retransmissions, before choosing the bus.
- Provide **termination and biasing** for differential buses, and **pull-ups sized for capacitance** on I2C.
- Include **framing, resynchronization, and integrity checks** in every custom serial protocol.
- Implement **timeouts, watchdogs, and stale-data flags** on every sensor path, and make failure behavior explicit.
- Design **timestamping** at the start: pick the clock source, the capture point, and the mapping to host time.
- Isolate or segregate **high-bandwidth traffic** from deterministic control traffic.
- Log **diagnostic counters** (CRC errors, dropped packets, bus-off, buffer overruns) so field failures can be diagnosed.
- Test with **fault injection**: unplugged connectors, stuck bus lines, corrupted frames, and delayed packets. Behavior varies by hardware, firmware, driver, and kernel version, so validate on the target system.

---

**Conclusion**

Sensor interface protocols form a layered design space in which electrical signalling, framing, timing, and software integration must be chosen together. Board-level buses (SPI, I2C, UART) serve compact sensors, while CAN FD, RS-485, and IO-Link provide robust field-level connectivity. EtherCAT and TSN-capable Ethernet supply deterministic, synchronized transport, and gigabit-class links carry perception data. Reliable systems add explicit error detection, bounded retries, diagnostics, and a deliberate timestamping strategy on top of whichever physical interface is selected.

**Related Topics**

- Signal conditioning and analog front-end design for bridge and thermocouple sensors
- ADC architectures: SAR, sigma-delta, and oversampling
- Sensor calibration and compensation
- Time-Sensitive Networking (IEEE 802.1 standards) for converged control and perception traffic
- EtherCAT master configuration and distributed-clock tuning
- CANopen object dictionaries and PDO mapping
- GenICam, GigE Vision, and multi-camera synchronization
- ROS 2 QoS, DDS tuning, and micro-ROS
- Real-time Linux (PREEMPT_RT) for sensor acquisition
- Functional safety for sensors (ISO 13849, IEC 61508, safety fieldbus protocols)
- Sensor fusion and clock-offset estimation
- OPC UA information models for robotics