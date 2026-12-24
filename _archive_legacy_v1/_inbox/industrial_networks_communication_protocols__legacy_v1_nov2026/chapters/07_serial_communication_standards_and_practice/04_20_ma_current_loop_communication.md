## 20 mA Current Loop Communication


### Overview

A **20 mA current loop** is a serial communication method in which logic states are represented by the presence or absence of current in a series loop, not by a voltage level. The most common convention is:

- **Mark (logic 1, idle):** current flowing, nominally 20 mA
- **Space (logic 0):** no current flowing, nominally 0 mA

It descends from teleprinter (teletype) networks, whose selector magnets were driven by a keyed DC current. Early machines used 60 mA, and later equipment commonly used 20 mA. Industrial controllers, CNC machines, older PLC programming ports (the "TTY" interface), scientific instruments and some computer serial cards kept the technique. A 5 mA relative of it is still used in MIDI.

The 20 mA loop is **not** the same as the 4-20 mA analog loop used for process variables. The analog loop carries a continuously varying current as an analog quantity. The 20 mA digital loop switches current fully on and off to carry asynchronous serial bits. HART, covered separately, overlays a digital signal on the analog 4-20 mA loop, which is a different mechanism.

There is no single universal standard for the 20 mA current loop. Its behavior is defined by convention and by vendor documentation, so thresholds, polarity, connectors and supply arrangements vary between products. Always check the device manual.

**Key Points**

- Information is carried by loop current. A current source (or a voltage source plus resistor) drives a series loop containing the transmitter switch and the receiver.
- Mark is current on and space is current off in the usual convention. This makes an open circuit distinguishable from an idle line.
- Each loop is unidirectional. Full-duplex communication needs two loops, so four wires.
- Receivers are typically optocoupler LEDs, giving galvanic isolation as a by-product.
- Only one device in a loop supplies power. It is called the **active** device, and the others are **passive**.
- A series loop is relatively immune to induced voltage noise and to cable resistance, because the current is set by a source and is the same everywhere in the loop.
- Typical practical speeds range from tens of baud to roughly 19.2 kbps, and typical distances are up to about 1 km or more at modest rates [Unverified: depends on cable, optocoupler speed and loop voltage].
- Behavior varies by vendor, so confirm voltages, currents and wiring in the device documentation.

### Principle of Operation

A current loop is a series circuit: a power source, a transmitter switch, the cable, one or more receivers and the return cable.

$$I = \frac{V_{\text{supply}} - V_{\text{drops}}}{R_{\text{series}} + R_{\text{cable}}}$$

where $V_{\text{drops}}$ includes the receiver LED forward voltage(s) and the transmitter switch saturation voltage. Because the same current flows through every element of a series loop, current at the receiver equals current at the transmitter regardless of the cable's resistance, as long as the supply has enough **compliance voltage** to push the intended current through the total resistance. Interference that induces a voltage in the loop barely changes the current if the loop is driven from a high-impedance source, which explains the good noise immunity.

```mermaid
flowchart LR
    PS[Loop supply, active side] --> R[Current-limiting resistor or current source]
    R --> SW[Transmitter switch: transistor]
    SW --> CAB1[Cable, forward conductor]
    CAB1 --> LED[Receiver: optocoupler LED]
    LED --> CAB2[Cable, return conductor]
    CAB2 --> PS
    UTX[UART TX, TTL] --> SW
    LED --> PT[Phototransistor] --> URX[UART RX, TTL]
```

### Current Waveform and Framing

The 20 mA loop carries the output of a standard UART. Asynchronous framing is the same as in other serial links: idle is mark, the start bit is space, data bits follow LSB first, then optional parity and stop bit(s). Because idle equals current on, a continuous loop current shows a healthy idle line.

**Example**

The character `A` (0x41 = 01000001 in binary) with 8N1 framing is sent LSB first as: start 0, data bits 1 0 0 0 0 0 1 0, stop 1. The loop current therefore follows: 0 mA, 20, 0, 0, 0, 0, 0, 20, 0, 20 mA.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 230" width="700" height="230" font-family="sans-serif" font-size="12">
<text x="350" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">20 mA Loop Current for the Character A, 8N1 (svg_diagram)</text>
<g stroke="#888888" stroke-width="1" stroke-dasharray="3 4">
<line x1="80" y1="45" x2="80" y2="165" />
<line x1="130" y1="45" x2="130" y2="165" />
<line x1="180" y1="45" x2="180" y2="165" />
<line x1="230" y1="45" x2="230" y2="165" />
<line x1="280" y1="45" x2="280" y2="165" />
<line x1="330" y1="45" x2="330" y2="165" />
<line x1="380" y1="45" x2="380" y2="165" />
<line x1="430" y1="45" x2="430" y2="165" />
<line x1="480" y1="45" x2="480" y2="165" />
<line x1="530" y1="45" x2="530" y2="165" />
<line x1="580" y1="45" x2="580" y2="165" />
</g>
<path d="M40,80 L80,80 L80,140 L130,140 L130,80 L180,80 L180,140 L430,140 L430,80 L480,80 L480,140 L530,140 L530,80 L620,80" fill="none" stroke="#2b6cb0" stroke-width="2.5" />
<g fill="currentColor" text-anchor="middle" font-size="11">
<text x="60" y="62">Idle</text>
<text x="105" y="62">Start</text>
<text x="155" y="62">D0=1</text>
<text x="205" y="62">D1=0</text>
<text x="255" y="62">D2=0</text>
<text x="305" y="62">D3=0</text>
<text x="355" y="62">D4=0</text>
<text x="405" y="62">D5=0</text>
<text x="455" y="62">D6=1</text>
<text x="505" y="62">D7=0</text>
<text x="555" y="62">Stop</text>
<text x="600" y="62">Idle</text>
</g>
<g fill="currentColor" font-size="11" text-anchor="end">
<text x="36" y="84">20 mA</text>
<text x="36" y="144">0 mA</text>
</g>
<text x="350" y="200" text-anchor="middle" fill="currentColor" font-size="11">Mark = current on (20 mA), Space = current off (0 mA). Idle line carries continuous current.</text>
</svg>

**Historical speeds and framing**

| Era or equipment | Typical rate | Framing |
| --- | --- | --- |
| Baudot teleprinters | 45.45, 50 or 75 baud | 5 data bits, start bit, 1.5 or 2 stop bits |
| ASCII teleprinters (Model 33 class) | 110 baud | 8 bits plus 2 stop bits |
| Industrial and instrument ports | 300 to 19 200 baud | Usually 7E1, 8N1 or 8E1 |

### Active and Passive Devices

A single loop must contain **exactly one power source**. A device is called:

- **Active** if it supplies the loop voltage and limiting resistance or current source.
- **Passive** if it merely provides a switch (for a transmitter) or an LED (for a receiver) and depends on someone else for power.

Hence there are four combinations for the transmitter-receiver pair.

| Transmitter | Receiver | Valid? |
| --- | --- | --- |
| Active | Passive | Yes, the usual arrangement |
| Passive | Active | Yes, the receiver supplies the loop |
| Passive | Passive | Only with an external loop supply |
| Active | Active | No. Two sources fight and can exceed 20 mA or reverse-bias the LEDs |

```mermaid
flowchart TD
    subgraph A[Active transmitter, passive receiver]
        direction LR
        A1[Transmitter with loop supply and switch] --> A2[Passive receiver: optocoupler LED]
        A2 --> A1
    end
    subgraph B[Passive transmitter, active receiver]
        direction LR
        B1[Receiver with loop supply and optocoupler] --> B2[Passive transmitter: open-collector switch]
        B2 --> B1
    end
    subgraph C[Passive both, external supply]
        direction LR
        C1[External supply] --> C2[Passive transmitter switch]
        C2 --> C3[Passive receiver LED]
        C3 --> C1
    end
```

Terminal labels commonly seen are TX+, TX−, RX+ and RX−. Their polarity must be matched to the current direction, because an optocoupler LED conducts in only one direction.

### Full-Duplex and Multidrop Configurations

**Point-to-point full-duplex.** Two independent loops are used. Loop 1 carries data from device A to device B, and loop 2 carries data from B to A. Each loop has its own active side.

**Half-duplex on one loop.** A single loop can serve both directions if the protocol ensures only one device transmits at a time. All transmit switches and receivers are in series, so each device also hears its own output. Any device that is powered off or disconnected breaks the loop for all others, so this arrangement is uncommon.

**Multidrop series loop.** One transmitter and several receivers connect in series in a single loop. Every receiver sees the same current. The cost is that each receiver LED adds a voltage drop, and a break anywhere stops the whole loop.

```mermaid
flowchart LR
    S[Loop supply and resistor] --> T[Master transmitter switch]
    T --> R1[Receiver 1 LED]
    R1 --> R2[Receiver 2 LED]
    R2 --> R3[Receiver 3 LED]
    R3 --> S
```

For a multidrop loop with $n$ receivers, the supply requirement grows with $n$:

$$V_{\text{supply}} \ge I\,(R_{\text{series}} + R_{\text{cable}}) + n\,V_{F} + V_{CE(\text{sat})}$$

where $V_F$ is the optocoupler LED forward voltage (about 1.1 V to 1.5 V for typical infrared LEDs) and $V_{CE(\text{sat})}$ is the transmitter transistor saturation voltage (around 0.2 V to 0.4 V).

### Receiver and Transmitter Circuits

#### Transmitter

A UART's TTL TX output drives a transistor (or an optocoupler output stage) that closes or opens the loop. The idle state of a UART TX pin is high (mark), so a transistor that turns **on** when TX is high yields the correct polarity: idle current on, start bit current off.

#### Receiver

The loop current passes through an optocoupler LED. The phototransistor on the secondary side, with a pull-up, produces a logic level. Because a conducting phototransistor pulls its output **low** when the LED is on, the receiver output is inverted relative to the UART's expectation (idle high). The designer either adds an inverter, uses an optocoupler with an inverting output stage, or arranges the output stage so that the correct polarity appears at the UART RX pin.

#### Optocoupler Speed

Phototransistor optocouplers are slow, typically with turn-on and turn-off times of several microseconds to tens of microseconds, which limits baud rate. For rates above a few tens of kilobaud, high-speed logic-output optocouplers are used [Unverified: check the specific part's propagation delay and pulse-width distortion].

**Pulse-width distortion** matters at high rates:

$$\text{PWD} = \left|t_{PHL} - t_{PLH}\right|$$

A rule of thumb for asynchronous links is to keep the total timing error well below about 10% to 20% of a bit time, which leaves margin for the UART's sampling.

For a 19 200 baud link, one bit lasts $1/19\,200 \approx 52.1\ \mu\text{s}$, so a 20 µs PWD would be about 38% of a bit and would risk errors, while 5 µs is about 10% and is usually acceptable.

### Loop Design Calculations

#### Setting the Series Resistance

The designer chooses the supply voltage and calculates the resistor that sets the current.

$$R_{\text{series}} = \frac{V_{\text{supply}} - n\,V_{F} - V_{CE(\text{sat})}}{I} - R_{\text{cable}}$$

with the cable's loop resistance

$$R_{\text{cable}} = 2 \times L \times r$$

where $L$ is the one-way length and $r$ is the resistance per unit length of one conductor.

**Example 1: 1 km point-to-point link**

Given $V_{\text{supply}} = 12\ \text{V}$, one receiver ($V_F = 1.2\ \text{V}$), $V_{CE(\text{sat})} = 0.3\ \text{V}$, $I = 20\ \text{mA}$, and 24 AWG cable at about 84 Ω/km:

$$R_{\text{cable}} = 2 \times 1\ \text{km} \times 84\ \Omega/\text{km} = 168\ \Omega$$



$$R_{\text{series}} = \frac{12 - 1.2 - 0.3}{0.020} - 168 = 525 - 168 = 357\ \Omega$$

The nearest standard E24 value is 360 Ω, giving an actual current of

$$I = \frac{12 - 1.2 - 0.3}{360 + 168} = \frac{10.5}{528} \approx 19.9\ \text{mA}$$

The resistor dissipates $I^2 R \approx 0.0199^2 \times 360 \approx 0.14\ \text{W}$.

**Example 2: 2 km loop with three receivers in series**

Given $V_{\text{supply}} = 24\ \text{V}$, $n = 3$, same LED and transistor values, 2 km of 24 AWG:

$$R_{\text{cable}} = 2 \times 2 \times 84 = 336\ \Omega$$



$$R_{\text{series}} = \frac{24 - 3(1.2) - 0.3}{0.020} - 336 = 1005 - 336 = 669\ \Omega$$

Choosing 680 Ω gives $I = 20.1 / (680 + 336) \approx 19.8\ \text{mA}$.

A higher supply voltage makes the current less sensitive to cable length, because the fixed resistor dominates over the cable resistance. The trade-off is more power dissipation.

#### Using a Current Source

A **constant-current source** (a transistor circuit, a current-regulating diode or a regulator configured as a current limiter) holds the loop at about 20 mA over a wide range of cable lengths and supply variations. It needs enough compliance voltage to operate, so verify the headroom at maximum loop resistance.

#### Receiver Thresholds

Receivers do not switch at exactly 20 mA. Typical designs treat roughly 10 mA or more as mark and a few milliamps or less as space, though the actual thresholds depend on the optocoupler's current transfer ratio and output stage [Unverified: check the device data]. The designer should check that the minimum guaranteed loop current exceeds the receiver's maximum "on" threshold with margin, and that leakage current in the "off" state stays below the "off" threshold.

### Python Sketch: Loop Budget Calculator

The following sketch computes the series resistor, the standard-value current and the dissipation for a loop. It is a teaching model and ignores temperature drift, LED aging and optocoupler tolerance.

```python
E24 = [10, 11, 12, 13, 15, 16, 18, 20, 22, 24, 27, 30,
       33, 36, 39, 43, 47, 51, 56, 62, 68, 75, 82, 91]

def nearest_e24(r):
    best = None
    for decade in (1, 10, 100, 1000, 10000):
        for base in E24:
            cand = base * decade / 10
            if best is None or abs(cand - r) < abs(best - r):
                best = cand
    return best

def loop_design(v_supply, i_target, n_rx, v_led, v_sat, length_km, ohm_per_km):
    r_cable = 2 * length_km * ohm_per_km
    v_avail = v_supply - n_rx * v_led - v_sat
    r_series = v_avail / i_target - r_cable
    r_std = nearest_e24(r_series)
    i_actual = v_avail / (r_std + r_cable)
    p_res = i_actual ** 2 * r_std
    return r_cable, r_series, r_std, i_actual * 1000, p_res

for label, args in [
    ("1 km, 1 receiver, 12 V", (12, 0.020, 1, 1.2, 0.3, 1.0, 84)),
    ("2 km, 3 receivers, 24 V", (24, 0.020, 3, 1.2, 0.3, 2.0, 84)),
]:
    rc, rs, rstd, ia, p = loop_design(*args)
    print(f"{label}: R_cable={rc:.0f} ohm, R_series={rs:.0f} ohm -> "
          f"{rstd:.0f} ohm, I={ia:.1f} mA, P_R={p:.2f} W")
```

**Output**

```plaintext
1 km, 1 receiver, 12 V: R_cable=168 ohm, R_series=357 ohm -> 360 ohm, I=19.9 mA, P_R=0.14 W
2 km, 3 receivers, 24 V: R_cable=336 ohm, R_series=669 ohm -> 680 ohm, I=19.8 mA, P_R=0.27 W
```

### Cable, Distance and Speed

The loop is driven from a high-impedance source, so cable resistance matters little up to the compliance limit. Speed is limited by:

- **Optocoupler response time** (often the dominant factor)
- **Cable capacitance and inductance**, which slow edges. The loop's low-impedance current path charges the capacitance quickly, but long cables still round the edges
- **Inductive loads**, such as teleprinter selector magnets or relay coils, whose inductance opposes sudden current changes ($v = L\,di/dt$)

Typical practice runs from about 9 600 baud over 1 km to 19 200 baud over shorter distances, though specific products may specify other limits [Unverified]. Twisted-pair cable reduces magnetic coupling because the induced voltages in successive twists cancel. Shielded twisted pair is recommended in electrically noisy plants, with the shield grounded at one point.

### Isolation, Protection and Safety

- **Galvanic isolation.** An optocoupler provides isolation between the loop and the logic circuits. Isolation voltage ratings of a few kilovolts are typical for common parts [Unverified: check the datasheet].
- **Reverse-polarity protection.** An optocoupler LED has a low reverse breakdown voltage (often around 5 V or less), so an anti-parallel diode or a series diode protects it against reversed wiring.
- **Transient protection.** Place TVS diodes across the loop terminals, and add a series resistor or PTC device for fault current limiting.
- **Inductive kickback.** When the loop includes an inductor, add a flyback diode so the switch is not damaged when current is interrupted.
- **Supply compliance.** A loop supply of 12 V to 24 V is typical. Make sure that if a fault shorts the loop, the dissipation in the limiting resistor and the transmitter transistor stays within ratings.

### Fault Behavior and Diagnostics

An advantage of using current-on as idle is that faults are visible:

| Condition | Loop current | Receiver sees |
| --- | --- | --- |
| Healthy idle | About 20 mA | Continuous mark |
| Active data | Pulsed 20 mA / 0 mA | Valid frames |
| Open circuit (broken wire, unplugged device) | 0 mA | Continuous space, which a UART reports as a **break** condition or framing errors |
| Short circuit | Limited by the resistor or current source | Normal, or higher current if the source is not limited |
| Loop supply failure | 0 mA | Continuous space |

A continuous space looks like a break, which a UART can detect. A protocol or watchdog that expects regular traffic can therefore treat a persistent break as a loop fault. A multidrop series loop has a drawback in that a single disconnected or unpowered device breaks the loop for every device.

### Comparison with Other Serial Interfaces

| Attribute | 20 mA current loop | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- | --- |
| Signal quantity | Current (20 mA on/off) | Voltage (±3 V to ±15 V) | Differential voltage | Differential voltage |
| Isolation | Inherent with optocoupler receiver | Not inherent | Not inherent | Not inherent |
| Topology | Series loop | Point-to-point | One driver, up to 10 receivers | Multipoint |
| Duplex | One loop per direction | Full | Full (2 pairs) | Half (1 pair) or full (2 pairs) |
| Typical distance | Up to about 1 km or more at modest rates | About 15 m | About 1200 m | About 1200 m |
| Typical speed | Up to roughly 19.2 kbps | Up to 20 kbps (standard), higher in practice | Up to 10 Mbps | Up to 10 Mbps |
| Formal standard | None (de facto) | TIA-232-F | TIA-422-B | TIA-485-A |
| Noise immunity | Good | Moderate | High | High |
| Fault visibility | Open loop shows as break | Not directly | Needs fail-safe design | Needs fail-safe design |

Because there is no formal standard, mixing equipment from different vendors requires checking the current levels, polarity and supply arrangements.

### Interfacing with Modern Systems

Modern computers and microcontrollers do not have current loop ports, so conversion is needed.

- **Current loop to RS-232 converters.** Small boxes with an optocoupler-isolated loop interface on one side and an RS-232 DE-9 on the other. Some are active and some passive. Configuration switches or jumpers set the loop supply mode.
- **Current loop to USB or RS-485 converters.** Adapters that expose the loop through a UART bridge.
- **Discrete circuits.** A UART with a transistor driver and optocoupler can be built on a board. This is common in embedded products that need to talk to legacy equipment.

When selecting a converter, confirm: active or passive mode for both transmit and receive, loop voltage and current, supported baud rates, number of loops (one or two), and polarity.

### Practical Example: Linking a Legacy CNC Controller to a PC

A CNC controller has a 20 mA current loop port (passive TX and passive RX, with polarity marked on the terminals). The PC has a USB port. The cable run is 200 m.

1. **Identify roles.** Both CNC ports are passive, so the converter must be **active** on both loops and supply the current.
2. **Select the converter.** Use a USB-to-current-loop converter with two loops (full duplex), 20 mA active mode and a loop supply of 12 V to 24 V.
3. **Wire the loops.** Connect converter TX loop terminals to the CNC RX terminals with the correct polarity, and the CNC TX terminals to the converter RX terminals. Use shielded twisted pairs, one pair per loop.
4. **Check the current.** Insert a milliammeter in series. The idle current should read about 20 mA. If it reads 0 mA, check polarity, that the supply is on and the cable is continuous.
5. **Set framing.** Configure the PC's serial port to match the CNC (for example 4800 baud, 7E1 or 8N1 as documented).
6. **Test.** Send a known command and confirm the response. Measure on a scope across a sense resistor, if needed, to confirm clean edges.
7. **Harden.** Ground the shield at one end, add transient protection where the cable enters the cabinet and label the polarity at both ends.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No communication, loop current 0 mA | Open loop, loop supply off or LED polarity reversed | Check continuity, supply and LED polarity, and measure current with a milliammeter |
| No communication, both sides passive | No loop supply | Make one side active, or add an external supply |
| Both sides active and erratic | Two supplies fighting | Configure one side as passive |
| Continuous break or framing errors | Open loop (continuous space) or stuck transmitter | Check wiring and loop supply, and verify the idle current |
| Garbage characters | Mismatched baud rate, parity or data bits | Match the framing at both ends |
| Data inverted | Receiver polarity wrong, or inversion missing at the optocoupler output | Check the output stage and the UART idle level |
| Errors at higher baud rates | Slow optocoupler, high pulse-width distortion or heavy cable capacitance | Use a faster optocoupler, lower the baud rate and check edges on a scope |
| Intermittent errors near motors or drives | Magnetic or electric noise coupling | Use shielded twisted pair, re-route cables and add filtering |
| Loop current too low or too high | Wrong series resistor or supply voltage, or cable length different from design | Recompute the resistor or use a current source |
| Transmitter transistor overheats | Shorted loop with no current limiting | Add current limiting and confirm the dissipation rating |
| Receiver LED fails | Reverse voltage or excess current | Add an anti-parallel diode and verify the current limit |

### Design Guidelines

- Decide which device is **active** in each loop and make sure there is exactly one supply per loop.
- Calculate the series resistance from supply, LED drops, cable resistance and target current, or use a constant-current source.
- Confirm that the **minimum** loop current exceeds the receiver's on-threshold with margin, and that the **maximum** current stays within LED and transistor ratings.
- Choose an optocoupler whose speed fits the baud rate, and check pulse-width distortion.
- Protect receivers with reverse-polarity and transient protection, and add a flyback diode across inductive loads.
- Use twisted pair (shielded in noisy areas), with the shield grounded at one point.
- Prefer point-to-point full-duplex loops over series multidrop loops, because a single break or powered-down device disables a multidrop loop.
- Document polarity, current, voltage, active or passive role and framing for each port.
- For new designs that need long distances or multipoint operation, consider RS-485. Use a current loop converter only where legacy equipment demands it.

### Conclusion

The 20 mA current loop transmits asynchronous serial data by switching a loop current on and off, with current-on as the idle (mark) state. A series loop with a high-impedance source is resilient to cable resistance and induced noise, an optocoupler receiver provides isolation, and a persistent loss of current identifies a fault. The method has no formal standard, so success depends on matching active and passive roles, current and voltage levels, polarity and optocoupler speed to the documentation of each device. It survives in legacy industrial and instrumentation equipment, where current loop converters bridge it to RS-232, USB and RS-485.

**Related Topics**

- Optocoupler selection: current transfer ratio, speed and pulse-width distortion
- RS-232 electrical and mechanical specification
- RS-422 differential signaling
- RS-485 multidrop networks
- 4-20 mA analog current loops and loop power budgeting
- HART FSK physical layer on 4-20 mA loops
- MIDI 5 mA current loop and optical isolation practice
- Serial protocol converters and serial-to-Ethernet gateways
- Surge protection and EMC for field wiring
- Legacy teleprinter and Baudot coding