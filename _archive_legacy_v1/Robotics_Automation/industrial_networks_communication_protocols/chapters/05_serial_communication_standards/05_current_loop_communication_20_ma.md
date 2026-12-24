## Current Loop Communication


### Overview

**Current loop communication (20 mA)** is a serial signaling method in which binary data is represented by the presence or absence of a loop current rather than by a voltage level. It is one of the oldest serial interfaces, originating in teleprinter (teletypewriter, TTY) systems, where a mechanical or electronic switch opened and closed a series circuit. Two nominal loop currents were used: **60 mA** (older electromechanical teleprinters) and **20 mA** (later electronic equipment). Because the information is carried as a current in a series circuit, the same current flows through every element of the loop regardless of wire resistance, which gives strong immunity to noise and long-distance capability.

In **Industrial Networks & Communication Protocols**, digital 20 mA current loops appear in legacy PLCs, CNC controllers, printers, barcode readers, weighing indicators, and instrumentation from the 1970s to 1990s. They are distinct from the **4–20 mA analog process signal** (where the current magnitude encodes a measured value) and from **HART**, which superimposes an FSK digital signal on the 4–20 mA analog loop.

**Key Points**

- A **digital 20 mA current loop** encodes logic states as current on (mark) and current off (space), typically at 110 baud to 19.2 kbit/s. [Inference: practical upper rates depend on cable length, opto-coupler speed, and loop voltage.]
- The loop is a **series circuit**: one current source (the *active* device), one or more switches/receivers (the *passive* devices), and the wiring.
- Distances of up to roughly 1 km at low baud rates are commonly quoted; noise immunity is high because receivers respond to current, not voltage. [Unverified: exact limits vary by loop voltage, cable, and baud rate.]
- Galvanic isolation is naturally provided when opto-couplers are used at the receiver.
- No universal standard (unlike RS-232 or RS-485) fully defines 20 mA loops for data; implementations follow de facto conventions, so **vendor manuals must be consulted** for polarity, active/passive roles, and pin assignment.

### Distinctions Among Current-Based Signaling

| Aspect | 20 mA digital current loop | 4–20 mA analog loop | HART |
| --- | --- | --- | --- |
| Information | Binary (current on/off) | Analog value (4 mA = 0%, 20 mA = 100%) | Analog value plus FSK digital data |
| Typical use | Serial data between terminals/PLCs/printers | Process sensors/transmitters to controller | Smart transmitter configuration and diagnostics |
| Data rate | 110 baud to about 19.2 kbit/s | Not applicable (DC level) | 1200 bit/s |
| Fault indication | Zero current is a valid "space" | Below 4 mA (for example 3.6 mA or below) signals a fault | Same as 4–20 mA |
| Topology | Point-to-point (or daisy-chain series loop) | Point-to-point | Point-to-point or multidrop (4 mA fixed) |

**Note:** in a digital 20 mA loop, zero current is a legitimate logic state, so a broken wire is indistinguishable from continuous "space" (break condition) without additional protocol-level supervision. This contrasts with 4–20 mA, where the 4 mA "live zero" allows wire-break detection.

### Principle of Operation

#### Signal Encoding

| Logic State | Serial Term | Loop Current | Notes |
| --- | --- | --- | --- |
| Logic 1 | Mark / idle | Current flowing (about 20 mA) | Line idles in mark, so the loop is normally energized |
| Logic 0 | Space / start bit | No current (near 0 mA) | Start bit and logical 0 data bits |

The line encoding follows asynchronous serial framing: an idle mark, a **start bit** (space), 5 to 8 data bits (LSB first), an optional parity bit, and 1 to 2 **stop bits** (mark). Because the idle state is current flowing, a continuous space (no current) longer than one frame time is treated as a **BREAK** condition.

#### Loop Components

- **Current source (active side)**: supplies loop voltage and regulates current to about 20 mA, either with a series resistor from a supply or with an active constant-current circuit.
- **Transmitter (switch)**: a transistor or relay contact in series with the loop that opens and closes according to the data.
- **Receiver**: typically an **opto-coupler LED** in series with the loop, which turns on when current flows and provides galvanic isolation to the receiving logic.
- **Wiring**: a twisted pair for each direction (send loop and receive loop). Full-duplex operation needs two separate loops, thus four wires.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="Arial, sans-serif" font-size="12">
<title>20 mA Current Loop Series Circuit (svg_diagram)</title>
<text x="400" y="20" text-anchor="middle" font-size="14" font-weight="bold">20 mA Current Loop Series Circuit (svg_diagram)</text>
<rect x="60" y="60" width="200" height="180" fill="#dbeafe" stroke="#1e3a8a" />
<text x="160" y="80" text-anchor="middle">Transmitting device</text>
<rect x="540" y="60" width="200" height="180" fill="#dcfce7" stroke="#166534" />
<text x="640" y="80" text-anchor="middle">Receiving device</text>
<rect x="90" y="100" width="60" height="30" fill="#fde68a" stroke="#92400e" />
<text x="120" y="120" text-anchor="middle">Supply</text>
<rect x="180" y="100" width="60" height="30" fill="#fecaca" stroke="#991b1b" />
<text x="210" y="120" text-anchor="middle">Switch</text>
<rect x="580" y="100" width="100" height="30" fill="#e9d5ff" stroke="#6b21a8" />
<text x="630" y="120" text-anchor="middle">Opto LED</text>
<line x1="150" y1="115" x2="180" y2="115" stroke="#000" stroke-width="2" />
<line x1="240" y1="115" x2="580" y2="115" stroke="#000" stroke-width="2" />
<line x1="680" y1="115" x2="710" y2="115" stroke="#000" stroke-width="2" />
<line x1="710" y1="115" x2="710" y2="200" stroke="#000" stroke-width="2" />
<line x1="710" y1="200" x2="90" y2="200" stroke="#000" stroke-width="2" />
<line x1="90" y1="200" x2="90" y2="115" stroke="#000" stroke-width="2" />
<text x="400" y="105" text-anchor="middle">I = 20 mA when the switch is closed (mark)</text>
<text x="400" y="220" text-anchor="middle">Return path completes the series loop</text>
<text x="400" y="280" text-anchor="middle">Data is the on/off state of a single series current</text>
</svg>

### Active and Passive Devices

A functioning loop contains exactly one **source of loop power**. Each transmit and receive side may be configured as *active* (supplies the loop power) or *passive* (draws from a loop powered elsewhere).

| Configuration | Transmitter | Receiver | Loop supply |
| --- | --- | --- | --- |
| Active transmitter, passive receiver | Active | Passive | In the transmitting device |
| Passive transmitter, active receiver | Passive | Active | In the receiving device |
| Both passive | Passive | Passive | External supply required |
| Both active | Active | Active | **Invalid**: two sources in series or in conflict; can damage circuits or give wrong current |

**Design rule:** verify that exactly one device (or an external supply) drives each loop. Many devices provide jumpers or DIP switches for selecting active or passive mode on each of the transmit and receive loops.

```mermaid
flowchart LR
    subgraph DevA[Device A - Active Transmit]
        S1[Loop supply + resistor]
        SW1[Transmit switch]
    end
    subgraph DevB[Device B - Passive Receive]
        OPT[Opto-coupler LED]
        LOGIC[UART RX]
    end
    S1 --> SW1 --> OPT --> S1
    OPT -.-> LOGIC
```

### Electrical Design

#### Loop Current and Voltage Budget

The loop must supply enough voltage to drive the required current through all series elements:

$$V_{supply} \ge I_{loop}\,(R_{limit} + R_{wire}) + V_{LED} + V_{sw,sat}$$

where:

- $I_{loop}$ is the loop current (nominally 20 mA)
- $R_{limit}$ is the series current-limiting resistor (if a resistor-limited source is used)
- $R_{wire}$ is the total loop wire resistance (out and return)
- $V_{LED}$ is the forward voltage of the receiver opto-coupler LED (about 1.1 to 1.5 V)
- $V_{sw,sat}$ is the saturation voltage of the transmit switch (about 0.1 to 0.5 V)

**Example:** With a 24 V supply, $V_{LED}=1.2$ V, $V_{sw,sat}=0.3$ V, and $R_{wire}=100\ \Omega$ (for example, about 500 m of 0.5 mm² cable each way, with roughly 36 Ω/km per conductor):

$$R_{limit} = \frac{24 - 1.2 - 0.3}{0.020} - 100 = 1125 - 100 = 1025\ \Omega$$

A standard 1 kΩ resistor gives about $\dfrac{22.5}{1100} \approx 20.5$ mA. The resistor dissipates $P = I^2 R = (0.0205)^2 \times 1000 \approx 0.42$ W, so a 0.5 W or 1 W rating is appropriate.

#### Maximum Cable Length

For a resistor-limited loop, the maximum wire resistance for which current stays above the receiver's minimum threshold is:

$$R_{wire,max} = \frac{V_{supply} - V_{LED} - V_{sw,sat}}{I_{min}} - R_{limit}$$

**Example:** With the same 24 V supply and 1 kΩ resistor, if the opto-coupler requires at least $I_{min} = 10$ mA to switch reliably:

$$R_{wire,max} = \frac{22.5}{0.010} - 1000 = 1250\ \Omega$$

This allows a total conductor length of roughly $1250 / 0.036 \approx 34$ km on paper, but **speed, not resistance, usually limits practical length**: cable capacitance and inductance slow the current edges, and the opto-coupler's turn-on and turn-off times limit the bit rate. [Inference: real limits depend on cable capacitance per meter, baud rate, and receiver threshold.]

#### Bit Rate Versus Distance (Typical Guidance)

| Baud Rate | Typical Maximum Distance |
| --- | --- |
| 110–1200 baud | Up to about 1–2 km |
| 9600 baud | Up to about 300–1000 m |
| 19.2 kbit/s | Up to about 100–300 m |

[Unverified: these are approximate rules of thumb; verify against device manuals and test in the actual installation.]

#### Rise Time and Bit Timing

The loop can be modeled as an inductive-resistive circuit with a time constant $\tau = L/R$ (dominated by cable inductance and the loop resistance) and a capacitive component from cable capacitance. The current rise time approaches:

$$t_r \approx 2.2\,\tau$$

For reliable detection, the rise and fall times should be small compared to the bit period $T_{bit} = 1/f_{baud}$. A common design guideline is:

$$t_r + t_{opto} \le 0.1 \cdot T_{bit}$$

**Example:** At 9600 baud, $T_{bit} = 104\ \mu s$, so the combined edge delay should stay below about 10 µs. A standard low-speed opto-coupler such as one with 20 µs turn-on time would already violate this rule, and a faster (high-speed logic-gate) opto-coupler would be needed. [Inference: guideline for margin, not a formal requirement.]

### Interface Circuits

#### Transmitter (UART TX to Loop)

A typical passive-side transmitter uses an NPN transistor driven by the UART TX line:

```text
UART TX ----[Rb]----|>  NPN transistor (base)
|
                    +-- collector --> loop (+)
                    +-- emitter   --> loop (-)
TX = high (mark)  -> transistor conducting -> loop current flows
TX = low  (space) -> transistor off        -> loop current 0
```

Note that logic polarity must match: the UART idles high (mark), and the transistor conducts when TX is high, so mark corresponds to current flowing. Some designs use an inverting stage; check the polarity on a scope or a test loop.

#### Receiver (Loop to UART RX)

The loop current drives the LED of an opto-coupler. The opto-coupler's output transistor pulls the UART RX line low or high:

```text
Loop (+) --> [R] --> Opto LED --> Loop (-)
Opto output transistor pulls RX line to ground when LED is on (inverting stage)
Add a pull-up on RX so that RX idles high when loop current is off
Add an inverter if the desired mapping is: current on = RX high (mark)
```

**Protection**

- A reverse-parallel diode across the opto LED protects against reverse polarity.
- A **Zener or TVS diode** and a series resistor guard against transients when the loop is long or runs near inductive loads.
- Use **shielded twisted pair** cable with the shield grounded at one end to limit noise pickup.

#### Example: Software-Level Configuration (Python with pyserial)

Current loop adapters (RS-232 to 20 mA converters) present a normal serial port to the host. The software configuration is therefore an ordinary UART setup:

```python
import serial

# Adapter appears as a standard serial port; the 20 mA loop is handled in hardware
port = serial.Serial(
    port="/dev/ttyUSB0",
    baudrate=9600,
    bytesize=serial.EIGHTBITS,
    parity=serial.PARITY_EVEN,
    stopbits=serial.STOPBITS_ONE,
    timeout=0.5,
)
port.write(b"\x02READ\x03")
reply = port.read(32)
# A continuous 'space' (no loop current) appears as a BREAK or framing errors;
# treat repeated framing errors as a possible open-loop fault
```

### Framing and Protocol Considerations

- **Asynchronous UART framing** is used: start bit, 5–8 data bits, optional parity, and 1–2 stop bits. Teletype-era equipment often used 5-bit Baudot code at 45.45 or 50 baud, and later 7-bit ASCII with parity at 110 baud (with 2 stop bits).
- **No hardware flow control lines**: the loop has no RTS/CTS wires, so flow control uses software (XON/XOFF) or the application protocol.
- **Half-duplex vs. full-duplex**: full duplex needs two loops. Half-duplex sharing one loop is possible but requires turn-around protocols.
- **Multidrop series loops**: several passive receivers can be placed in series on a single loop, with all seeing the same data (broadcast). Multi-master arrangements require an application-level protocol and careful current budgeting, because each additional element adds voltage drop.
- **Break detection**: a wire break or powered-down device looks like continuous space. Protocols therefore add **heartbeat messages, timeouts, or checksums** for supervision.
- **Common protocols carried over 20 mA loops** include vendor-proprietary PLC programming links (for example, older Siemens PG interfaces), CNC DNC transfer links, and some early instrument protocols. [Unverified: specific vendor examples vary; consult device documentation.]

### Comparison with Other Serial Standards

| Feature | 20 mA current loop | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- | --- |
| Signaling | Single-ended current (series) | Single-ended voltage (±3 to ±15 V) | Differential voltage | Differential voltage |
| Typical distance | Up to about 1 km (low speed) | About 15 m at 19.2 kbit/s | Up to 1200 m at low speed | Up to 1200 m at low speed |
| Typical maximum rate | About 19.2 kbit/s | 115.2 kbit/s (up to about 1 Mbit/s) | 10 Mbit/s | 10 Mbit/s |
| Nodes | 2 (or a few in a series loop) | 2 | 1 driver, up to 10 receivers | Up to 32 unit loads (more with modern transceivers) |
| Duplex | Two loops for full duplex | Full duplex | Full duplex (4 wire) | Half duplex (2 wire) or full duplex (4 wire) |
| Galvanic isolation | Inherent with opto-couplers | Not inherent | Not inherent | Not inherent |
| Noise immunity | High (current-mode) | Low | High | High |
| Standardization | De facto | TIA/EIA-232 | TIA/EIA-422 | TIA/EIA-485 |

### Conversion and Migration

Legacy current-loop devices are commonly integrated into modern systems using converters:

- **RS-232 to 20 mA converters** with selectable active/passive mode for both transmit and receive loops.
- **RS-485 to 20 mA converters** for connecting loop devices to multidrop industrial buses.
- **Protocol gateways** that additionally translate the application protocol (for example, to Modbus RTU or Modbus TCP).
- **USB to current loop adapters** for engineering laptops.

**Selection checklist**

1. Identify whether each legacy device is active or passive on its send and receive loops.
2. Match the loop current (20 mA, or 60 mA for older teleprinter gear) and voltage; converters typically support only 20 mA.
3. Confirm baud rate, data format, parity, and handshaking (XON/XOFF or none).
4. Verify galvanic isolation ratings if the loop crosses grounding domains.
5. Test with the actual cable length at the desired baud rate.

### Installation and Wiring Practice

| Item | Guideline |
| --- | --- |
| Cable | Shielded twisted pair, one pair per loop (two pairs for full duplex); pair capacitance kept low for higher baud rates |
| Shield | Grounded at one end (typically the receiving device end) to avoid ground loops |
| Routing | Separated from power and motor cables |
| Polarity | Observe the marking (+/-) on each device; reversed polarity yields no current flow or blocked opto-coupler operation |
| Loop supply | Isolated, regulated, and sized for total loop drop with margin |
| Protection | Series resistor, reverse-polarity diode, and TVS for surge protection |
| Documentation | Label each loop with its source device and current |

### Diagnostics and Troubleshooting

| Symptom | Likely Cause | Diagnostic Approach |
| --- | --- | --- |
| No data, no loop current | Open circuit, reversed polarity, or no active source | Measure loop current with a series milliammeter; verify exactly one source |
| No data, current stuck at 20 mA | Transmitter stuck in mark, or software not sending | Check idle state (mark) and sender configuration |
| Constant framing errors or BREAK | Loop open (continuous space) or wrong baud/format | Check continuity and settings on both ends |
| Corrupted data at high baud rate | Slow opto-coupler or excessive cable capacitance | Reduce the baud rate; use a faster opto-coupler or shorter cable |
| Intermittent errors near motors or drives | Noise coupling | Improve shielding and routing; add a TVS diode and filter |
| Loop current too low (less than 10 mA) | Insufficient supply voltage or excessive resistance | Recalculate the voltage budget; check connections for corrosion |
| Damaged interface after connection | Two active sources connected | Verify active/passive selection on both devices before powering |
| Works in one direction only | Only one of the two loops is wired or powered | Check the second loop and its source |

**Diagnostic tools**

- **Digital multimeter in mA mode**, in series with the loop, to read the mark current (about 20 mA expected).
- **Oscilloscope** across a small sense resistor (for example, 10 Ω, giving 200 mV at 20 mA) to view bit waveforms, edge rates, and distortion.
- **Serial protocol analyzer** on the converter's RS-232 side to inspect framing.
- **Loop test box** or breakout that allows the selection of active/passive modes for troubleshooting.

**Best Practices**

**Key Points**

- Confirm the active/passive role of every device and ensure that each loop has exactly one current source.
- Design for the minimum current at the worst-case supply voltage and maximum wire resistance, and verify that the maximum current stays within device ratings.
- Choose opto-couplers whose switching times are compatible with the chosen baud rate, and limit the baud rate to what the cable allows.
- Add supervision (timeouts, heartbeat, and checksums) at the protocol level because a broken loop looks like a valid space.
- Use shielded twisted pair with single-ended shield grounding, and protect the loop with reverse-polarity and surge protection.
- For new designs, prefer RS-485, RS-422, or industrial Ethernet, and use 20 mA converters only for legacy integration.
- Loop currents, polarity conventions, pin assignments, and timing limits are not uniformly standardized, so verify all values against the specific device documentation and test the installed link.

**Conclusion**

The 20 mA current loop encodes serial data as the presence or absence of a series current, giving good noise immunity, natural galvanic isolation, and useful distance at low to moderate baud rates. Its lack of a formal standard, its ambiguous handling of open-circuit faults, and its limited speed have led to replacement by RS-485, RS-422, and Ethernet-based networks, but it remains in service in legacy PLC, CNC, and instrumentation installations. Correct integration depends on understanding the active/passive configuration, the loop voltage budget, and the timing limits of the opto-couplers and cabling.

**Related Topics**

- 4–20 mA analog current loop and live-zero fault detection
- HART protocol and FSK signaling over 4–20 mA loops
- RS-232, RS-422, and RS-485 electrical standards
- Opto-isolation design for serial interfaces
- Asynchronous serial framing, parity, and BREAK conditions
- Serial-to-Ethernet gateways and legacy protocol migration
- Cable selection, shielding, and grounding for serial links
- Surge protection and EMC design for long serial cables
- Teletype (TTY) history and Baudot/ASCII encoding