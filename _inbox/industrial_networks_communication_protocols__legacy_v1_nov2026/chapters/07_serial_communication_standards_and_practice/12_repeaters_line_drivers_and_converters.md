## Repeaters, Line Drivers, and Converters


Serial communication links in industrial plants often have to go farther, serve more devices, cross electrical boundaries, or join different physical layers than a single transceiver pair can support. Three families of devices solve these problems:

- **Repeaters** regenerate or retransmit a signal between two electrical segments of the same physical layer type, resetting the load, length, and reflection budget on each side.
- **Line drivers** (and line receivers, or "extenders") boost, condition, or convert a signal so it survives longer or harsher cable runs. Examples include RS-232 line drivers, RS-422/485 transceiver boosters, and short-haul modems.
- **Converters** translate between physical layers or media, such as RS-232 to RS-485, USB to RS-485, serial to Ethernet, or copper to fiber.

**Key Points**

- Each repeated or converted segment is an independent electrical bus. It needs its own termination, its own bias network, and its own unit load budget.
- A repeater counts as a node on every segment it attaches to. It adds propagation delay (and, for automatic direction control, turnaround and detection delay), which consumes protocol timing margin.
- Half-duplex repeaters must decide which side is transmitting. Hardware-based direction detection and per-baud-rate configuration limit the usable speed range and protocol compatibility.
- Converters change the physical layer but usually pass the serial frame unchanged. Protocol gateways change the frame and are a different device class.
- Galvanic isolation, surge protection, and fiber media are most often introduced through these devices, because they sit at segment boundaries.
- A serial-to-Ethernet converter adds latency and jitter that can break protocols with tight inter-character or turnaround timing, so the timing parameters must be configured and tested.
- Numeric figures below are typical. Verify them against the device datasheet and the applicable protocol installation guideline. Behavior may vary by vendor and firmware.

---

### Terminology

| Term | Meaning |
| --- | --- |
| **Segment** | A section of bus terminated at both ends and electrically independent of its neighbors |
| **Repeater** | A device with two or more ports of the same physical layer that regenerates signals between ports |
| **Hub (multiport repeater)** | A repeater with more than two ports, used to build a star of terminated segments |
| **Line driver** | A device that conditions or boosts a transmit signal for long runs or heavy loads |
| **Converter** | A device that translates between two physical layer standards or media |
| **Gateway** | A device that translates between protocols (frame level), not only the physical layer |
| **Automatic direction control (ADC)** | Hardware that switches a half-duplex transceiver between transmit and receive without a control signal from the host |
| **Unit load (UL)** | The standard measure of RS-485 bus loading. One UL is about 12 kΩ of receiver input resistance |
| **Turnaround time** | The delay between the end of one frame and the moment a device can begin transmitting the next |
| **Jitter** | Variation in delay from one bit or frame to the next |
| **Media converter** | A device that converts between copper and fiber (or other media) while keeping the same signaling |

---

### Where These Devices Fit

```mermaid
flowchart LR
    HOST["Host or PLC (RS-232 or USB)"] --> CONV1["Converter: RS-232 or USB to RS-485"]
    CONV1 --> SEG1["RS-485 Segment 1, terminated, up to 32 UL"]
    SEG1 --> REP["Repeater or hub"]
    REP --> SEG2["RS-485 Segment 2, terminated, up to 32 UL"]
    REP --> FIB["Fiber media converter"]
    FIB --> LONG["Fiber link between buildings"]
    LONG --> FIB2["Fiber media converter"]
    FIB2 --> SEG3["RS-485 Segment 3, isolated"]
    SEG1 --> ETH["Serial to Ethernet device server"]
    ETH --> LAN["Ethernet LAN"]
```

---

### Repeaters

#### Why Repeaters Are Needed

A single RS-485 segment is limited by unit loads (32 UL for classic transceivers), by cable length and signal degradation, and by topology (linear bus only). A repeater resolves each limit by creating a new segment:

| Limit exceeded | How a repeater helps |
| --- | --- |
| More than 32 UL | Each repeater port starts a fresh load budget. The repeater counts as one device on each attached segment. |
| Cable too long for the baud rate | The signal is regenerated, so each segment only has to carry it a shorter distance. |
| Star or tree wiring needed | A multiport repeater makes each branch its own terminated linear segment. |
| Different ground references | An isolated repeater breaks the ground loop and removes the ground potential difference from the receiver's common-mode budget. |
| Different physical media | A repeater with a fiber port converts copper to light for noisy or inter-building runs. |

A repeater does **not** raise the number of addresses a protocol supports. Modbus RTU still allows only addresses 1 to 247 across all segments, and PROFIBUS DP still allows 126 addresses (0 to 125). Repeaters often count as stations in protocol limits, so check the specification.

#### Repeater Types

| Type | Behavior | Typical use |
| --- | --- | --- |
| **Passive-direction (ADC) half-duplex repeater** | Senses activity on one port, enables the opposite driver, and releases it after a timeout | Two-wire RS-485 networks, Modbus RTU, BACnet MS/TP |
| **Controlled-direction repeater** | Direction set by an RTS or enable signal or by protocol awareness | Controlled environments with a known master |
| **Full-duplex (four-wire) repeater** | Two independent unidirectional paths with no direction switching | RS-422 and four-wire RS-485 |
| **Protocol-aware repeater** | Understands frame boundaries for a specific protocol (for example PROFIBUS) and manages direction from the frame structure | PROFIBUS DP, high-speed buses |
| **Isolated repeater** | Adds galvanic isolation between ports | Ground-loop and surge-prone installations |
| **Multiport hub** | One trunk feeds several terminated ports | Star-like physical layouts |
| **Fiber repeater** | One or more ports are fiber | Long runs, electrical hazard areas |

#### How Half-Duplex Automatic Direction Control Works

A half-duplex repeater has two ports, A and B. At idle both drivers are disabled. When port A's line leaves the idle state (a start bit), the repeater enables port B's driver and forwards the data. When activity ends, a hold-off timer expires and both ports return to idle. Both directions must never be active at the same time, or the repeater would latch the bus into a loop (a signal received on A, driven on B, heard back on A, and so on).

```mermaid
stateDiagram-v2
    [*] --> Idle : Both drivers disabled
    Idle --> A_to_B : Start bit detected on port A
    Idle --> B_to_A : Start bit detected on port B
    A_to_B --> Holdoff : Port A line returns to idle
    B_to_A --> Holdoff : Port B line returns to idle
    Holdoff --> Idle : Hold-off timer expires
    Holdoff --> A_to_B : Start bit on port A during hold-off
    Holdoff --> B_to_A : Start bit on port B during hold-off
```

Two design points matter in practice:

1. **Hold-off (release) time.** The repeater keeps the output driver on after the last bit so the stop bit is not truncated. It is typically a fraction of a character time. If it is too short, the last bit is clipped. If it is too long, the repeater is still driving when a reply begins, which clips the first bits of the response.
2. **Baud-rate dependence.** Many ADC repeaters time the hold-off from a configured baud rate (set by DIP switch or a learn function) or from a fixed multiple of a character time. A repeater designed for 9600 baud may fail at 115200 baud or at a very slow rate. Repeaters that auto-detect the bit width on the first character can lose that first character at the beginning of a frame.

#### Delay Budget

Each repeater adds a fixed internal delay $t_{rep}$ in each direction. For a signal that crosses $n$ repeaters and $L$ metres of cable, the one-way delay is:

$$t_{one-way} = n\,t_{rep} + L\,t_{pd}$$

with $t_{pd} = \frac{1}{k\,c}$, where $k$ is the cable velocity factor and $c$ is the speed of light. For $k = 0.66$, $t_{pd} \approx 5.05$ ns/m.

The response time seen by a master is the sum of both directions plus the slave's processing time:

$$t_{resp} = 2\,t_{one-way} + t_{slave}$$

This must stay below the master's configured response timeout $t_{timeout}$.

Higher-level timing matters as well. Modbus RTU uses an inter-frame gap of 3.5 character times and treats a gap longer than 1.5 character times within a frame as a fault. [Unverified] Confirm exact values in the Modbus over Serial Line specification. A repeater that stretches a character, or that inserts delay between characters, can trip these checks. A repeater's added jitter should be a small fraction of the 1.5 character limit.

**Example**

The script below estimates the round-trip delay across chained repeaters and compares it to the Modbus RTU inter-character limit and a typical response timeout.

```python
K_VEL = 0.66
C_LIGHT = 3.0e8
T_PD = 1.0 / (K_VEL * C_LIGHT)   # seconds per metre

def char_time(baud, bits_per_char=11):
    return bits_per_char / baud   # start + 8 data + parity + stop

def one_way_delay(n_repeaters, t_rep, length_m):
    return n_repeaters * t_rep + length_m * T_PD

def report(baud, n_rep, t_rep_us, length_m, t_slave_ms, timeout_ms):
    t_rep = t_rep_us * 1e-6
    t_ow = one_way_delay(n_rep, t_rep, length_m)
    t_rt = 2 * t_ow + t_slave_ms * 1e-3
    t_c = char_time(baud)
    limit_1p5 = 1.5 * t_c
    frac = t_ow / limit_1p5
    status = "OK" if (t_rt * 1e3 < timeout_ms and t_ow < limit_1p5 / 2) else "CHECK"
    print(f"{baud:7d} baud | {n_rep} rep x {t_rep_us:5.1f} us | {length_m:5.0f} m | "
          f"one-way {t_ow*1e6:7.2f} us | round trip {t_rt*1e3:7.3f} ms | "
          f"1.5 char {limit_1p5*1e6:7.1f} us | one-way/1.5char {frac:5.2f} | {status}")

report(9600,   2, 10.0,  500, 5.0, 100)
report(115200, 2, 10.0,  500, 5.0, 100)
report(115200, 4, 50.0, 1000, 5.0, 100)
report(921600, 3, 10.0,  300, 1.0,  50)
```

**Output**

```text
   9600 baud | 2 rep x  10.0 us | 500 m | one-way  22.53 us | round trip   5.045 ms | 1.5 char 1718.8 us | one-way/1.5char  0.01 | OK
 115200 baud | 2 rep x  10.0 us | 500 m | one-way  22.53 us | round trip   5.045 ms | 1.5 char  143.2 us | one-way/1.5char  0.16 | OK
 115200 baud | 4 rep x 50.0 us | 1000 m | one-way 205.05 us | round trip   5.410 ms | 1.5 char  143.2 us | one-way/1.5char  1.43 | CHECK
 921600 baud | 3 rep x 10.0 us | 300 m | one-way  51.52 us | round trip   1.103 ms | 1.5 char  17.9 us | one-way/1.5char  2.88 | CHECK
```

A fixed delay is not itself a problem, because every character is delayed by the same amount. The limit is **delay variation** (jitter) and any inter-character gap the repeater adds. The "CHECK" flag marks cases where the fixed delay is large relative to the character timing, so the actual jitter and gap behavior should be measured. All numbers here are illustrative.

#### Repeater Installation Rules

1. Terminate **each segment at both of its physical ends**. A repeater port is often a segment end, so use the repeater's built-in terminator (or an external one) at that end, and disable it when the repeater sits mid-segment.
2. Apply bias to **one location per segment**. A repeater may include bias on each port. If it does, do not add a second bias network on the same segment.
3. Count the repeater as **one unit load** (or its datasheet value) on each segment it attaches to.
4. Respect the maximum number of repeaters in series for the protocol and the device. [Inference] Many installation guides allow only a few in cascade because of delay and jitter. Verify against the protocol installation guideline.
5. Match the baud rate and framing settings the repeater supports. Confirm that parity and stop-bit variations are tolerated if the protocol uses them.
6. Power the repeater from a stable supply with surge and ground protection appropriate to the installation.
7. Add isolation at the repeater when its segments have different ground references.

---

### Line Drivers

A **line driver** conditions a signal to travel farther or to survive a harsher environment. The term is used for several device types.

#### RS-232 Line Drivers and Extenders

RS-232 (TIA/EIA-232-F) is a single-ended, ground-referenced interface with a specified maximum cable capacitance of 2500 pF. Typical cable capacitance is about 50 pF/m, which gives a practical limit of around 15 m at 19.2 kbps, and shorter at higher rates. Line drivers extend this by converting RS-232 to a balanced signal for the cable and back at the far end, or by using higher drive levels.

| Device class | Method | Typical reach (verify with datasheet) |
| --- | --- | --- |
| Standard RS-232 transceiver | ±5 V minimum, ±15 V maximum output levels | About 15 m at 19.2 kbps |
| RS-232 to RS-422/485 extender pair | Balanced transmission between two converters | Up to about 1200 m at low baud rates |
| Short-haul modem (line driver) | Modulated or balanced signaling over twisted pair | Typically 1 to several km at low rates |
| Fiber extender | Light over fiber | Hundreds of metres to many km |

The maximum RS-232 receiver input resistance range is 3 kΩ to 7 kΩ, which is why a long RS-232 cable cannot be multi-dropped. Extenders also remove the ground-referenced path, which reduces ground loop exposure on balanced links.

#### RS-422 and RS-485 Line Drivers

These are differential transceivers that are already designed for long runs. Additional "line driver" devices are used when:

- Edges are too slow or too small for the cable length (a booster or repeater restores the amplitude).
- The load is high (many terminators or unit loads reduce the driver's output swing).
- The environment requires higher common-mode range, higher fault voltage tolerance, or surge capability.

Some key transceiver parameters that define line driver capability:

| Parameter | Meaning | Typical classic value |
| --- | --- | --- |
| Differential output $V_{OD}$ into 54 Ω | Minimum differential voltage the driver must produce with the standard test load | At least 1.5 V |
| Common-mode range | Input voltage range relative to local ground that the receiver tolerates | −7 V to +12 V |
| Receiver sensitivity | Smallest differential voltage that the receiver reads reliably | ±200 mV |
| Slew rate (edge rate) | Speed of the output transition | Device-dependent. Controlled slew parts trade speed for lower emissions |
| Fault protection | Overvoltage the bus pins survive without damage | Device-dependent. Some parts tolerate ±40 V or more |

#### Driver Strength and Load

The differential amplitude at the driver depends on the load it sees. Terminators, bias networks, and receivers all load the driver. The load impedance is:

$$R_{eq} = R_{T,total} \parallel R_{rx} \parallel 2R_b$$

where $R_{T,total}$ is the parallel combination of the two end terminators (60 Ω for two 120 Ω terminators), $R_{rx} = \frac{12\ \text{k}\Omega}{UL_{total}}$, and $2R_b$ is the bias network seen across the pair.

If $R_{eq}$ falls below the load the driver is specified for, the amplitude drops. A heavier **line driver** with a higher output current rating, or a split into separate segments with a repeater, restores the amplitude.

#### Long-Haul Considerations

On a long cable, conductor resistance and dielectric loss attenuate the signal. The simplified DC divider estimate for the far-end amplitude is:

$$V_{far} \approx V_S\,\frac{R_{far}}{R_{far} + R_{loop}}$$

For 24 AWG, loop resistance is on the order of 170 Ω/km [Inference, typical copper value]. At higher frequencies, skin effect and dielectric loss add attenuation, which slows the edges and causes **inter-symbol interference** (ISI) at high baud rates. The practical rule of thumb for RS-485 is:

$$L \cdot f_{bit} \lesssim 1.2 \times 10^{8}\ \text{m·bit/s}$$

| Data rate | Approximate trunk length guideline |
| --- | --- |
| 10 Mbps | about 12 m |
| 1 Mbps | about 120 m |
| 115.2 kbps | about 1000 m |
| 100 kbps or less | about 1200 m (practical cap) |

[Inference] These are conservative guidelines for 24 AWG twisted pair. Cable quality, edge rate, node count, and error tolerance change the practical result.

---

### Converters

#### Converter Categories

| Category | Input side | Output side | Typical use |
| --- | --- | --- | --- |
| **RS-232 to RS-485/422** | Single-ended, point-to-point | Differential, multi-drop | Connecting a legacy RS-232 device to a multi-drop bus |
| **USB to RS-485/RS-232** | USB (virtual COM port) | Serial | PC access to field devices and commissioning |
| **Serial to Ethernet (device server)** | Serial | TCP/UDP over Ethernet | Remote access, integration with SCADA over IP |
| **Serial to fiber** | Serial (copper) | Fiber optic | Long runs, noise immunity, electrical isolation |
| **RS-485 to RS-485 isolated converter** | RS-485 | RS-485 (isolated) | Breaking ground loops, surge isolation |
| **Wireless bridge** | Serial | Radio (for example sub-GHz, Wi-Fi, cellular) | Cable-less or mobile links |
| **Protocol gateway** | One protocol (for example Modbus RTU) | Another protocol (for example Modbus TCP, PROFINET, EtherNet/IP) | Integration across protocol families |

A **protocol gateway** is separate from a converter. A converter keeps the serial frame intact. A gateway parses and rewrites it.

#### RS-232 to RS-485 Converters

RS-232 is full-duplex point-to-point and RS-485 two-wire is half-duplex multi-drop. The converter must therefore manage direction. There are three common methods:

| Direction control method | How it works | Notes |
| --- | --- | --- |
| **RTS control** | The host asserts RTS while transmitting, and the converter enables its driver | Needs software or driver support. Switching accuracy depends on host timing |
| **Automatic (hardware) direction control** | The converter senses TXD activity, enables the driver, and releases it after a timeout | Works with any host. Release timing depends on baud rate and can clip the last bit |
| **Four-wire (full-duplex)** | Separate transmit and receive pairs, no direction switching | Used for RS-422 or four-wire RS-485 |

#### USB to RS-485 Converters

A USB adapter presents a virtual COM port using a USB-to-UART chip and an RS-485 transceiver. Aspects to evaluate:

- **Direction control.** Many adapters use hardware ADC. Others rely on RTS toggling in the driver, which has more latency because it passes through the USB stack and operating system.
- **USB latency.** USB polling and driver buffering add latency. Some drivers batch received bytes with a latency timer (for example a 16 ms default on some FTDI devices), which can disturb protocols with tight timing. The latency timer is usually adjustable, so check the driver settings.
- **Isolation.** A non-isolated adapter connects the PC's ground to the bus ground. Isolated adapters protect the PC from ground potential differences and surges.
- **Termination and bias.** Many adapters include switchable termination and bias. Check them before adding external ones, because duplicated bias networks overload the driver.

**Example (Linux, pyserial with RS-485 mode)**

```python
import serial
import serial.rs485

ser = serial.Serial("/dev/ttyUSB0", baudrate=19200, timeout=1)
ser.rs485_mode = serial.rs485.RS485Settings(
    rts_level_for_tx=True,
    rts_level_for_rx=False,
    loopback=False,
    delay_before_tx=0.0,
    delay_before_rx=0.0,
)
ser.write(b"\x01\x03\x00\x00\x00\x02\xC4\x0B")  # Modbus RTU read request
reply = ser.read(9)
print(reply.hex())
```

RS-485 mode in pyserial depends on kernel and driver support for the adapter. Adapters with automatic direction control may not need it. Behavior may vary.

#### Serial-to-Ethernet Device Servers

A **device server** (serial server, terminal server) encapsulates serial bytes in TCP or UDP packets so that a serial device can be reached over a network.

| Operating mode | Description | Typical use |
| --- | --- | --- |
| **Raw TCP server** | The device server listens on a TCP port. The host connects and sends bytes that are forwarded to the serial port | SCADA or software opens a TCP socket in place of a COM port |
| **Raw TCP client** | The device server initiates a connection to a host | Serial device pushes data to a server |
| **UDP** | Datagram transport of serial data | Low overhead, no connection state |
| **Virtual COM (real COM redirection)** | A driver on the host maps a remote device server port to a local COM port | Legacy software that expects a COM port |
| **Pair (tunnel) mode** | Two device servers form a transparent serial-over-IP link | Replacing a serial cable over a network |
| **Modbus gateway mode** | Converts Modbus TCP requests to Modbus RTU and the reverse | Modbus TCP master to Modbus RTU slaves |

Packetization settings strongly affect serial timing:

| Setting | Effect |
| --- | --- |
| **Packing length (bytes)** | The device server accumulates up to this many bytes before sending a packet |
| **Delimiter character** | A specific byte that forces the packet to be sent |
| **Force transmit (idle) timeout** | Time of serial silence after which accumulated bytes are sent |
| **TCP Nagle algorithm and delayed ACK** | Can add tens of milliseconds of latency. Often disabled for low-latency serial traffic |
| **Inter-character timeout on transmit side** | How the device server paces bytes onto the serial line, which determines whether the frame has gaps |

For Modbus RTU, the receiving serial device treats a gap of more than 1.5 character times as a framing error. If the device server sends a frame onto the serial line with gaps caused by network jitter, the slave discards the frame. The remedy is to buffer the entire frame (using the idle timeout or a frame-aware mode) before sending it onto the serial side. Raw bridging of a RTU frame is risky. A Modbus gateway mode that rebuilds frames is the safer approach.

Network latency also adds to the master's response timeout:

$$t_{resp} = t_{net,fwd} + t_{ser,tx} + t_{slave} + t_{ser,rx} + t_{net,back}$$

**Example**

The script below estimates the serial-side frame time and compares it to a force-transmit timeout and an Ethernet latency budget.

```python
def frame_time_s(n_bytes, baud, bits_per_char=11):
    return n_bytes * bits_per_char / baud

def check(baud, req_bytes, resp_bytes, t_net_ms, t_slave_ms, timeout_ms, idle_timeout_ms):
    t_req = frame_time_s(req_bytes, baud)
    t_resp = frame_time_s(resp_bytes, baud)
    t_char = 11 / baud
    t_gap = 3.5 * t_char
    total = (2 * t_net_ms * 1e-3) + t_req + t_slave_ms * 1e-3 + t_resp + (idle_timeout_ms * 1e-3) * 2
    ok = total * 1e3 < timeout_ms
    print(f"{baud:6d} baud | req {t_req*1e3:6.2f} ms | resp {t_resp*1e3:6.2f} ms | "
          f"3.5 char {t_gap*1e3:5.2f} ms | est. total {total*1e3:7.2f} ms | "
          f"timeout {timeout_ms:4d} ms | {'OK' if ok else 'TOO SLOW'}")

check(9600,   8, 9,  5.0, 10.0, 1000,  4.0)
check(115200, 8, 9,  5.0, 10.0,  100,  1.0)
check(9600,   8, 255, 40.0, 10.0, 300, 20.0)
```

**Output**

```text
  9600 baud | req   9.17 ms | resp  10.31 ms | 3.5 char  4.01 ms | est. total  47.48 ms | timeout 1000 ms | OK
115200 baud | req   0.76 ms | resp   0.86 ms | 3.5 char  0.33 ms | est. total  13.62 ms | timeout  100 ms | OK
  9600 baud | req   9.17 ms | resp 267.19 ms | 3.5 char  4.01 ms | est. total 427.36 ms | timeout 300 ms | TOO SLOW
```

The 3.5-character gap is only 0.33 ms at 115200 baud, which is smaller than typical network jitter. Device servers at high baud rates therefore need frame-aware packetization, because a force-transmit timeout in the millisecond range is already much larger than the Modbus frame gap. The numbers are illustrative, not measured.

#### Serial to Fiber Converters

Fiber converters replace the metallic cable with an optical link between two units. The benefits and limits are:

| Aspect | Detail |
| --- | --- |
| **Isolation** | Complete galvanic isolation across the fiber. No ground loop through the link |
| **Noise immunity** | Immune to EMI, lightning-induced currents, and ground potential differences |
| **Reach** | Multimode fiber typically reaches hundreds of metres to a few km. Single-mode reaches tens of km (verify with datasheet) |
| **Topology** | Point-to-point, or a fiber ring or star with active hubs. Some products offer a fiber loop that opens at a logical break |
| **Timing** | Add a small fixed delay per converter pair. Half-duplex versions use the same direction detection as repeaters |

Fiber is the standard choice between buildings, in areas with strong electrical noise, and where lightning exposure is high.

#### Isolated Converters

An isolated converter adds a galvanic barrier. Typical ratings and parameters are listed below.

| Parameter | Meaning |
| --- | --- |
| Isolation voltage | The test voltage the barrier survives, for example 2.5 kVrms to 5 kVrms for one minute |
| Working voltage | The maximum continuous voltage across the barrier |
| Common-mode transient immunity (CMTI) | The fastest dV/dt across the barrier the device tolerates without data corruption, in kV/µs |
| Power isolation | Whether the bus side is powered through an isolated DC-DC converter or from a separate supply |
| Bleed path | A high-impedance connection from the isolated bus ground to earth so the isolated domain cannot drift out of the receiver's common-mode range |

An isolated bus domain with no reference can float. Add a defined path (for example a high-value resistor in parallel with a small capacitor) from the isolated ground to protective earth at one point on each isolated segment. Values are design-dependent. [Inference] Around 1 MΩ in parallel with a few nF is a common starting point.

#### Wireless Bridges

A wireless bridge replaces the cable with a radio link. Typical points to check:

- **Latency and jitter.** Radio protocols add variable delay, and retransmissions can stretch it further. Check against the protocol response timeouts.
- **Throughput.** The usable serial throughput over radio is lower than the raw radio rate.
- **Packetization.** As with device servers, frames must be reassembled correctly on the receiving side.
- **Security.** Radio links need authentication and encryption to avoid unauthorized access.
- **Licensing and regulation.** Frequency band and power limits vary by region.

---

### Signal Path and Timing Comparison

| Device | Added delay (typical, verify per product) | Jitter | Baud-rate sensitivity | Isolation |
| --- | --- | --- | --- | --- |
| Non-isolated transceiver converter | Tens to hundreds of ns | Very low | Low | None |
| ADC half-duplex repeater | Microseconds to tens of µs | Low to medium | High (hold-off timing) | Optional |
| Fiber media converter | Microseconds | Low | Medium | Complete |
| USB to RS-485 adapter | Milliseconds (driver latency) | Medium to high | Medium | Optional |
| Serial-to-Ethernet device server | Milliseconds to tens of ms | High | High (packetization) | Optional |
| Wireless bridge | Tens to hundreds of ms | High | High | Complete (no wire) |

[Inference] The ranges above are typical orders of magnitude. Individual products differ widely, so request the delay and jitter figures from the vendor.

---

### Selection Guide

| Requirement | Recommended device | Reason |
| --- | --- | --- |
| Add more than 32 UL | Repeater or fractional-UL transceivers | New load budget per segment, or less load per node |
| Star or branch layout | Multiport repeater (hub) | Each arm is a terminated segment |
| Longer run than the baud rate allows | Repeater, lower baud rate, or fiber | Regenerates signal or removes copper limits |
| Different ground potentials | Isolated repeater or isolated converter | Breaks the ground loop |
| Between buildings | Fiber converter | Isolation, lightning immunity, long reach |
| PC to field bus | Isolated USB to RS-485 adapter | Protects the PC |
| Remote access over IP | Serial-to-Ethernet device server, or Modbus TCP to RTU gateway | Network integration |
| High-speed bus (for example PROFIBUS 12 Mbps) | Protocol-aware repeater | Direction control keyed to frame structure |
| Legacy RS-232 device on a bus | RS-232 to RS-485 converter | Physical layer translation |
| Protocol conversion | Gateway | Frame rewriting, not just physical layer |

```mermaid
flowchart TD
    A["Identify the problem"] --> B{"Is the limit electrical: load, length, topology, or ground?"}
    B -- "Load, length, topology" --> C{"Do all segments share the same physical layer?"}
    B -- "Ground or surge" --> D["Use an isolated repeater, isolated converter, or fiber"]
    C -- "Yes, RS-485 everywhere" --> E["Use a repeater or hub, terminate each segment"]
    C -- "No, different media or standard" --> F{"Does the protocol also change?"}
    F -- "No" --> G["Use a physical layer converter: RS-232 to RS-485, USB, fiber, or device server"]
    F -- "Yes" --> H["Use a protocol gateway"]
    E --> I["Check delay budget, jitter, baud rate support, and repeater count limits"]
    G --> I
    H --> I
    D --> I
    I --> J["Terminate and bias each segment once, verify idle voltage and timing on the installed network"]
```

---

### Wiring and Configuration Practices

1. **Terminate each segment at both ends.** Use the device's built-in terminator only where it is at a physical end of the segment.
2. **Bias each segment at one point only.** Check whether the repeater or converter has built-in bias, and count it.
3. **Count unit loads per segment.** Add the repeater or converter's unit load to each segment it connects to.
4. **Set direction control correctly.** For RTS-controlled converters, confirm the host driver toggles RTS with the required timing. For automatic converters, confirm the baud rate and release time.
5. **Match serial parameters.** Baud rate, parity, data bits, and stop bits should be the same on both sides of a converter. Some converters ignore or misdetect nonstandard framing such as 9-bit or mark and space parity.
6. **Match protocol timing.** Adjust response timeouts, retries, and inter-frame gaps to include repeater, converter, and network latency.
7. **Manage ground and shield.** Use isolation where grounds differ, and follow a single shield scheme per segment. Do not connect the shield to the signal ground of an isolated bus.
8. **Protect against surge.** Fit a coordinated protection chain at cable entries for runs that leave a building or run near high-energy equipment.
9. **Use cable and connectors rated for the environment.** Repeaters and converters at junction points should have strain relief and sealed enclosures when outdoors.
10. **Document the topology.** Record the position of every repeater, converter, terminator, and bias network.

---

### Verification and Troubleshooting

#### Measurements

- **Segment resistance (power off).** Measure the resistance between the two lines on each segment. About 60 Ω indicates two 120 Ω terminators. Adjust for bias networks and receivers, which reduce the reading slightly.
- **Idle voltage (bus powered, drivers off).** Confirm the bias network sets the designed idle differential on each segment, and that the polarity is correct.
- **Waveforms with a scope.** Probe at the repeater port and at the far end of each segment. Look for clipped last bits (hold-off too short), clipped first bits (hold-off too long), ringing, and chatter.
- **Timing.** Capture the delay between a request and a response with the repeater or converter in the path, and compare it to the master timeout.
- **Network latency (device servers).** Measure round trips with ping and with real protocol traffic. Check for periodic spikes caused by buffering.

#### Symptom Guide

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Last character of each frame is corrupted or missing | Repeater or ADC converter releases direction too early | Baud rate setting, hold-off time, TX-complete handling in the host |
| First character of replies is lost | Repeater still driving from the previous direction, or auto-detection consuming the first bit | Hold-off time, baud rate learn feature |
| Communication works at one baud rate and fails at another | Repeater timing tuned for a specific baud rate | Repeater baud-rate configuration |
| Bus locks up (continuous activity) | A loop through two repeaters, or a latch from echo | Topology. Remove loops. Check that repeaters do not feed each other |
| Intermittent timeouts through a device server | Network jitter, Nagle algorithm, or a timeout shorter than network round trip | Packetization settings, TCP no-delay, master timeout |
| Modbus frame errors only through the device server | Serial-side gaps in frames | Use frame-aware or gateway mode, set the idle timeout above the packet interval |
| USB adapter misses the first reply bytes | USB latency or RTS toggling delay | Driver latency timer, switch to hardware ADC adapter |
| Far-end segment has weak signal | Too many unit loads, extra terminators, or long thin cable | Load calculation, terminator count, cable |
| Errors when a motor or drive starts | Common-mode transients | Isolated repeater with sufficient CMTI, shield scheme, bonding |
| Isolated segment misbehaves after power-up | Floating bus domain | Add a bleed path to earth at one point |
| Duplicated frames or echoes | Echo of transmitted data received through the receiver (RE tied on) | Receiver-enable control, or disable echo in the host |

---

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Not terminating a segment because it sits "after a repeater" | Reflections on that segment | Terminate both ends of every segment |
| Leaving the repeater's built-in terminator on when it is mid-segment | Mid-line shunt, reflections, driver overload | Enable it only at a physical segment end |
| Bias at the repeater plus bias at the master on the same segment | Bias resistance halves, driver overloaded | Bias once per segment |
| Cascading many ADC repeaters | Accumulated delay and jitter break protocol timing | Limit repeaters per protocol guidance, or use a hub topology |
| Using a hold-off tuned for 9600 baud at a different rate | Truncated bits | Set the baud rate in the repeater or choose a baud-independent design |
| Treating a device server as a transparent cable | Frame gaps and added latency | Configure packetization and timeouts |
| Assuming a converter changes the protocol | Frames pass through unchanged | Use a gateway for protocol translation |
| Skipping isolation between buildings | Large ground potential difference, equipment damage | Isolated converters, or fiber |
| Ignoring the unit load of the repeater | Segment exceeds 32 UL | Count the repeater on every connected segment |
| Floating isolated segments | Common-mode drift | Add a bleed path |
| Connecting a repeater's two ports to the same segment | Positive feedback loop | Each port connects to a different segment |
| Not checking USB driver latency | Random timeouts | Set the latency timer low, or use a hardware direction adapter |

---

**Conclusion**

Repeaters, line drivers, and converters are the tools that let a serial network grow beyond the limits of one terminated linear bus. Repeaters and hubs create fresh load, length, and topology budgets at the cost of added delay and direction control constraints. Line drivers restore amplitude and edge quality over long or heavily loaded runs. Converters change the physical layer or medium, and when they add isolation or fiber they also remove ground-loop and surge paths. In every case each segment must be terminated and biased on its own, protocol timing must absorb the added latency and jitter, and the real installation should be verified with measurements. Specifications in this topic are typical values, so confirm them against vendor datasheets and the relevant protocol guidelines.

**Related Topics**

- RS-485 termination, biasing, and fail-safe design
- RS-485 topology rules, stubs, and node limits
- RS-485 grounding, isolation, and surge protection
- RS-232 and RS-422 electrical characteristics and cable limits
- Modbus RTU framing, timing, and Modbus TCP gateway behavior
- PROFIBUS DP repeaters and segment design
- Serial device server configuration, virtual COM ports, and packetization tuning
- Fiber-optic serial links and industrial redundant ring technologies
- Wireless serial bridges and industrial radio modems
- Protocol gateways and industrial Ethernet integration (PROFINET, EtherNet/IP)
- Bus timing analysis: turnaround, polling cycles, and added latency