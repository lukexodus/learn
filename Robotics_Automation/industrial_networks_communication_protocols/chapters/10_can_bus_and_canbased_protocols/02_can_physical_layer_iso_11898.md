## CAN Physical Layer (ISO 11898)


### Overview

The **CAN physical layer** defines how bits from a CAN controller become electrical signals on a wire pair and back again: voltage levels, transceiver behavior, cable and termination requirements, timing budgets, low-power modes and fault handling. It is specified mainly in the **ISO 11898** family. **Controller Area Network (CAN)** is a multi-master serial bus where every node sees every frame, and the lowest identifier wins arbitration bit by bit. That arbitration only works because the physical layer guarantees a **dominant** bit overrides a **recessive** bit on the shared medium (a "wired-AND" bus).

**Key Points**

- CAN uses **differential signaling** on a twisted pair (CAN_H and CAN_L). Receivers evaluate the voltage *difference*, so noise that hits both wires equally is rejected.
- A **dominant** bit (logical 0) is actively driven and overrides a **recessive** bit (logical 1), which is only the idle state of the bus.
- The bus is a **terminated linear topology** with **120 Ω at both ends** and short stubs. Long branches, stars and missing terminators are the most common cause of field problems.
- The **bit rate and the bus length are coupled**, because every bit must propagate along the whole bus and back within the bit time for arbitration to work.
- ISO 11898-2 covers the **high-speed** transceiver (PMA sublayer), ISO 11898-3 the **low-speed fault-tolerant** transceiver, and newer transceiver classes (CAN FD, SIC, SIC XL) extend the same physical principles to higher data rates.
- Transceivers, not controllers, provide bus protection: TXD dominant timeout, thermal shutdown, short-circuit limiting, ESD and common-mode tolerance, and wake-up detection.

---

### Standards Family and Status

| Standard | Content |
| --- | --- |
| ISO 11898-1 | Data link layer and *physical coding sublayer* (PCS): frame format, arbitration, bit timing, bit stuffing, error handling |
| ISO 11898-2 | **High-speed** physical medium attachment (PMA): transceiver electrical specification, with optional low-power and selective wake-up functions |
| ISO 11898-3 | **Low-speed, fault-tolerant** PMA, typically up to 125 kbit/s |
| ISO 11992-1 | Fault-tolerant point-to-point CAN between towing and towed heavy vehicles (125 kbit/s) |
| SAE J2411 | Single-wire CAN, about 33.3 kbit/s, not recommended for new designs |
| ISO 16845-2 | Conformance test plan for high-speed CAN transceivers [Unverified numbering, confirm in the standard catalog] |
| IEC 62228-3 | EMC evaluation of CAN transceivers [Unverified numbering, confirm in the standard catalog] |
| CiA 102 | Recommendations for CAN physical layer in industrial applications (connectors, bit timing, bit rate versus length) |
| CiA 303-1 | Recommended connector pin assignments and cabling for CAN-based systems |

#### Evolution of ISO 11898-2

Earlier editions of the high-speed physical layer and its low-power extensions were merged into a single part 2. The 2024 edition describes the high-speed PMA sublayers with and without low-power mode and selective wake-up, and its Annex A adds PMAs with **signal improvement capability (SIC)** and **FAST mode**. The physical medium dependent (PMD) sublayer, meaning the actual cable and connector, is outside the scope of ISO 11898-2.

Transceiver terminology used in the CAN community distinguishes the following classes:

- **CAN HS:** legacy transceivers for bit rates up to 1 Mbit/s.
- **CAN FD:** legacy transceivers used at 2 Mbit/s and above, typically in well-controlled topologies.
- **CAN SIC:** transceivers with signal improvement capability, supporting bit rates up to 8 Mbit/s.
- **CAN SIC XL:** transceivers with signal improvement and the FAST mode with error signaling disabled, up to 20 Mbit/s, without selective wake-up.

The signal improvement specifications were originally published as CiA 601-4 and CiA 610-3 and were withdrawn after their content moved into ISO 11898-2:2024.

**Status caution:** publication records differ. One ISO catalog entry marks the 2024 edition as withdrawn, and CiA newsletter items from 2025 describe a further updated ISO 11898-2 (including the CAN SIC XL PMA specification) submitted for balloting. CiA also released a corrigendum proposal (CiA 140) because some figures and tables in the 2024 edition were inconsistent. Always confirm the current edition and any corrigenda before using numeric limits from a specific document, and prefer the parameters in the transceiver data sheet for a real design.

---

### Layered View

```mermaid
flowchart TD
    APP[Application and higher-layer protocol: CANopen, J1939, UDS] --> LLC[Data link layer: framing, arbitration, error handling]
    LLC --> PCS[Physical coding sublayer: bit timing, NRZ encoding, bit stuffing, synchronization]
    PCS --> PMA[Physical medium attachment: transceiver, dominant/recessive levels, protection, wake-up]
    PMA --> MDI[Medium dependent interface: connector, cable, termination, stubs]
    MDI --> BUS[(Twisted pair CAN_H / CAN_L)]
```

| Sublayer | Where it lives | Responsibility |
| --- | --- | --- |
| PCS | CAN controller (digital) | Bit time segmentation, NRZ coding, stuffing, sample point |
| PMA | CAN transceiver (analog and mixed-signal) | Converts TXD to differential drive, converts differential voltage to RXD, provides protection, biasing and modes |
| MDI and medium | Cable, connectors, termination | Impedance, propagation delay, attenuation, reflections |

The controller talks to the transceiver through two logic lines: **TXD** (controller to transceiver, 0 means send dominant) and **RXD** (transceiver to controller, reflects the bus state). Because the controller reads back its own bit through RXD, the round-trip delay TXD → bus → RXD directly limits bit rate and bus length.

---

### Signaling and Voltage Levels

#### Dominant and Recessive States

| State | Logic level | What the transceiver does | Typical bus voltages |
| --- | --- | --- | --- |
| **Recessive** | 1 | Output stage off, bus biased to the mid-level by the transceiver's bias network and the termination | CAN_H about 2.5 V, CAN_L about 2.5 V, difference about 0 V |
| **Dominant** | 0 | Drives CAN_H high and CAN_L low | CAN_H about 3.5 V, CAN_L about 1.5 V, difference about 2 V |

If two nodes transmit different values at the same time, the bus takes the dominant value. That is the property arbitration relies on.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="12">
<title>CAN Differential Signaling Levels (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">CAN Differential Signaling Levels (svg_diagram)</text>
<line x1="80" y1="70" x2="700" y2="70" stroke="#ccc" stroke-dasharray="4" />
<line x1="80" y1="110" x2="700" y2="110" stroke="#ccc" stroke-dasharray="4" />
<line x1="80" y1="150" x2="700" y2="150" stroke="#ccc" stroke-dasharray="4" />
<text x="72" y="74" text-anchor="end">3.5 V</text>
<text x="72" y="114" text-anchor="end">2.5 V</text>
<text x="72" y="154" text-anchor="end">1.5 V</text>
<polyline points="80,108 240,108 250,70 430,70 445,108 700,108" fill="none" stroke="#c0392b" stroke-width="2" />
<polyline points="80,112 240,112 250,150 430,150 445,112 700,112" fill="none" stroke="#2c6fbb" stroke-width="2" />
<text x="705" y="66" fill="#c0392b">CAN_H</text>
<text x="705" y="160" fill="#2c6fbb">CAN_L</text>
<line x1="80" y1="250" x2="700" y2="250" stroke="#999" />
<line x1="80" y1="200" x2="700" y2="200" stroke="#ccc" stroke-dasharray="4" />
<line x1="80" y1="227" x2="700" y2="227" stroke="#e67e22" stroke-dasharray="3" />
<line x1="80" y1="237" x2="700" y2="237" stroke="#27ae60" stroke-dasharray="3" />
<text x="72" y="254" text-anchor="end">0 V</text>
<text x="72" y="204" text-anchor="end">2 V</text>
<text x="705" y="230" fill="#e67e22" font-size="11">0.9 V dominant threshold</text>
<text x="705" y="242" fill="#27ae60" font-size="11">0.5 V recessive threshold</text>
<polyline points="80,250 240,250 250,200 430,200 445,250 700,250" fill="none" stroke="#333" stroke-width="2" />
<text x="705" y="204" font-size="11">V_diff</text>
<text x="160" y="285" text-anchor="middle">Recessive (1)</text>
<text x="340" y="285" text-anchor="middle">Dominant (0)</text>
<text x="570" y="285" text-anchor="middle">Recessive (1)</text>
</svg>

The dominant-to-recessive edge is drawn slower than the recessive-to-dominant edge because the recessive transition is passive: the bus is released, and the termination network and cable capacitance bring it back. This asymmetry limits the maximum bit rate.

#### Typical Electrical Parameters of a High-Speed Transceiver

Values below are representative planning numbers for ISO 11898-2 style transceivers. Always use the data sheet and the current edition of the standard for design limits [Unverified, edition- and part-specific].

| Parameter | Typical value or range |
| --- | --- |
| Recessive output, CAN_H and CAN_L | about 2.0 V to 3.0 V, nominal 2.5 V |
| Dominant output, CAN_H | nominal 3.5 V |
| Dominant output, CAN_L | nominal 1.5 V |
| Transmitted dominant differential voltage | about 1.5 V to 3 V into a 45 Ω to 65 Ω test load |
| Receiver dominant threshold | differential voltage of 0.9 V or more is read as dominant |
| Receiver recessive threshold | differential voltage of 0.5 V or less is read as recessive |
| Receiver hysteresis region | 0.5 V to 0.9 V (outcome not guaranteed, real parts add hysteresis) |
| Receiver common-mode range | older editions about −2 V to +7 V, newer transceivers about ±12 V |
| Differential input resistance | tens of kΩ per node |
| Transceiver loop delay (TXD to RXD) | about 255 ns or less for standard transceivers |
| Supply | 5 V, or 3.3 V and separate logic supply (VIO) on many modern parts |

The 0.5 V to 0.9 V band gives the receiver noise margin around the nominal 0 V and 2 V levels.

---

### Transceiver Architecture and Protection



```
   Controller                      Transceiver                        Bus
  ┌─────────┐  TXD   ┌───────────────────────────────┐
  │         ├───────►│ Driver ──► CAN_H / CAN_L      ├──── CAN_H ────
  │  CAN    │        │ TXD timeout, current limit,   │
  │ controller       │ thermal shutdown              │
  │         │  RXD   │ Receiver (differential comp.) │
  │         │◄───────┤ ◄──────────────────────────── ├──── CAN_L ────
  └─────────┘  STB/EN│ Mode control, wake-up detect, │
        ▲ mode pins  │ bias (Vcc/2 or ground)        │
                     └───────────────────────────────┘
```

| Function | Purpose |
| --- | --- |
| **Driver with slope control** | Limits edge rate to reduce emissions. Faster edges give higher bit rates but worse EMC |
| **Differential receiver** | Converts the bus difference to a logic level, with filtering for noise |
| **TXD dominant timeout** | Releases the bus if TXD stays low too long (for example a software crash), so one node cannot hold the bus dominant forever |
| **Bus dominant timeout** [on some parts] | Signals to the controller if the bus is stuck dominant |
| **Thermal shutdown and current limiting** | Protects against short circuits to supply or ground |
| **Undervoltage detection** | Keeps the node passive on supply dips, so it does not disturb the bus |
| **Bus biasing** | Holds the recessive level near mid-supply in normal mode. In low-power modes the bus is usually biased toward ground through high-impedance paths |
| **ESD and transient robustness** | Automotive parts are typically tested to several kV ESD and to pulse tests on the bus pins [Unverified for particular levels] |
| **Unpowered-node behavior** | A node without power must not load or disturb the bus (high-impedance, low leakage) |
| **Mode control** | Normal, silent or listen-only, standby and sleep, depending on the part |

**TXD timeout and minimum bit rate.** Because the transceiver releases the bus after a dominant timeout $t_{dom}$, the lowest usable bit rate is bounded by the longest run of dominant bits in a frame or error sequence, $N_{dom}$:

$$f_{bit,min} \approx \frac{N_{dom}}{t_{dom}}$$

**Example:** with $N_{dom} = 13$ bits and $t_{dom} = 1.2\ ms$, $f_{bit,min} \approx 10.8\ kbit/s$ [Inference, the true longest dominant run and timeout depend on the standard and the part]. Very low bit rates therefore need a transceiver with a suitably long timeout.

#### Operating Modes and Wake-Up

Automotive and battery-powered systems keep the bus network mostly asleep. Transceivers offer power-saving modes controlled by pins or an SPI interface.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Standby: Controller requests low power (STB pin or register)
    Standby --> Normal: Controller requests normal mode
    Standby --> Sleep: Controller requests sleep (on parts with sleep mode)
    Sleep --> Standby: Wake-up pattern on bus or local wake pin
    Standby --> Standby: Wake-up flagged to controller through RXD or INH
    Normal --> Normal: TXD timeout releases bus, node continues
```

| Mode | Bus drive | Receive | Wake-up detection | Typical use |
| --- | --- | --- | --- | --- |
| Normal | Yes | Yes | Not needed | Communication |
| Listen-only or silent | No | Yes | Not needed | Monitoring, diagnostics, bit-rate detection |
| Standby | No | Low-power receiver | Yes | Fast return to normal |
| Sleep | No | Off or ultra-low-power | Yes | Lowest quiescent current |

**Wake-up pattern (WUP).** In standard low-power transceivers, a specific bus pattern wakes the node: a dominant phase longer than a filter time, followed by a recessive phase longer than the filter time, followed by another dominant phase, all within a defined time window. The filter time is on the order of a microsecond and the window on the order of milliseconds [Unverified numbers, see the data sheet]. This rejects short noise pulses.

**Selective wake-up (partial networking).** Some transceivers decode CAN frames in low-power mode and wake the microcontroller only for frames with a configured identifier and data mask. The SIC generation supports selective wake-up using CAN classical wake-up frames, while SIC XL does not support it.

---

### Bus Topology, Cable and Termination

#### Topology Rules

- A **single linear trunk** with a termination resistor at **each** physical end, and only there.
- Nodes connect with **stubs** (drop lines). Stubs must be short because an unterminated stub reflects the signal.
- **No star wiring** with a single termination for classic high-speed CAN, and no more than the two end terminators.
- Point-to-point links (two nodes) are the simplest case and allow the highest data rates.
- Active star couplers or gateways split larger networks into separate, individually terminated segments.

#### Cable Requirements (ISO 11898-2 Style)

| Parameter | Typical requirement |
| --- | --- |
| Characteristic impedance | about 120 Ω (commonly quoted 108 Ω to 132 Ω) |
| Propagation delay | about 5 ns per meter |
| Conductor resistance | low, on the order of tens of mΩ per meter for the copper pair, which matters on long lines |
| Construction | Twisted pair, unshielded (automotive) or shielded (industrial) |
| Optional conductors | Ground reference, shield drain wire, power pair (24 V) in some industrial cables |

Propagation speed follows from the dielectric of the cable:

$$v = \frac{c}{\sqrt{\varepsilon_r}} \qquad t_{prop} = \frac{1}{v}$$

**Example:** a polyethylene-insulated pair with $\varepsilon_r \approx 2.3$ gives $v \approx 0.66c$, so $t_{prop} = \dfrac{1}{0.66 \times 3 \times 10^{8}\ m/s} \approx 5.05\ ns/m$.

#### Termination

Each terminator is a **120 Ω** resistor (about 1 % to 10 % tolerance, with sufficient power rating) between CAN_H and CAN_L. It matches the cable impedance so that signals are absorbed at the ends instead of reflected.

The reflection coefficient at a load $Z_L$ on a line of impedance $Z_0$ is:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

- Matched end: $Z_L = 120\ \Omega$ gives $\Gamma = 0$.
- Open end (missing terminator): $Z_L \to \infty$ gives $\Gamma = +1$, so the full signal reflects and adds to later bits.
- Two terminators in parallel at a single point: $Z_L = 60\ \Omega$ gives $\Gamma = \dfrac{60 - 120}{180} = -0.33$, still a considerable reflection.

**Loaded bus resistance.** With both terminators fitted and the power off, the resistance between CAN_H and CAN_L is:

$$R_{bus} = \frac{120 \times 120}{120 + 120} = 60\ \Omega$$

Each dominant driver sees about 60 Ω, so the dominant current for a 2 V difference is roughly:

$$I_{dom} \approx \frac{2\ V}{60\ \Omega} \approx 33\ mA$$

Each terminator dissipates $P = \dfrac{V^2}{R} = \dfrac{(2\ V)^2}{120\ \Omega} \approx 33\ mW$ during dominant bits, so ordinary 0.25 W resistors are sufficient.

| Termination variant | Description | Use |
| --- | --- | --- |
| Standard | One 120 Ω resistor at each end | Default |
| **Split termination** | Two 60 Ω resistors in series with a capacitor (about 4.7 nF) from their midpoint to ground | Improves common-mode noise filtering and reduces emissions on some networks [Unverified, part- and application-specific] |
| Integrated terminator | Switchable resistor inside a node or connector | Field convenience in industrial devices |
| Bias network | Resistors that hold the recessive level (some industrial and selective wake-up designs) | Only where specified |

#### Stubs and Node Count

- ISO 11898-2 style limits for classical high-speed CAN keep the drop lines to about 0.3 m at 1 Mbit/s, with longer allowances at lower rates [Unverified, check the standard and the CiA guidelines].
- A practical planning rule is that the stub's round-trip delay should be small compared with the signal edge time, so reflections settle before the sample point:

$$2 \, L_{stub} \, t_{prop} \lesssim \frac{t_{rise}}{10}$$

[Unverified planning rule, confirm by measurement.] For a 20 ns edge time this gives $L_{stub} \lesssim 0.2\ m$.

- The classical specification quotes on the order of 30 nodes for the reference transceivers, and modern high-impedance transceivers allow more (about 110 nodes is a frequent figure), limited by the summed input resistance and leakage loading of all nodes [Unverified, transceiver-specific].

---

### Bit Rate, Bus Length and Timing Budget

#### Why Length Limits the Bit Rate

During arbitration and acknowledgment, a transmitter must see the effect of the farthest node's bit before its own sample point. The signal path is transmitter → cable → receiver → (response) → cable → transmitter. The propagation segment of the bit time must cover this round trip:

$$T_{PropSeg} \ge 2\left(t_{bus} + t_{tx} + t_{rx}\right) \qquad t_{bus} = L \cdot t_{prop}$$

where $t_{tx}$ and $t_{rx}$ are the transmit and receive delays of the transceiver and controller.

A simple maximum-length estimate uses the time available before the sample point. With sample point fraction $SP$ and a safety margin $t_{margin}$ for edge asymmetry, oscillator tolerance and synchronization:

$$t_{avail} = SP \cdot T_{bit} - t_{margin} \qquad L_{max} = \frac{\dfrac{t_{avail}}{2} - t_{node}}{t_{prop}}$$

where $t_{node} = t_{tx} + t_{rx}$ is the node delay.

#### Planning Values

Widely used planning values for classical CAN, such as those in industrial recommendations, are:

| Bit rate | Approximate maximum bus length |
| --- | --- |
| 1 Mbit/s | 25 m |
| 800 kbit/s | 50 m |
| 500 kbit/s | 100 m |
| 250 kbit/s | 250 m |
| 125 kbit/s | 500 m |
| 50 kbit/s | 1000 m |
| 20 kbit/s | 2500 m |
| 10 kbit/s | 5000 m |

These are planning numbers, and real limits depend on transceiver delay, cable and connector quality, sample point and the number of nodes. On long lines, conductor resistance and the resulting DC voltage drop also start to matter, and the cable cross-section must be increased for lengths beyond a few hundred meters.

#### Calculator

The script estimates the propagation-limited maximum length from the equation above. It is a planning aid that ignores cable attenuation, oscillator tolerance details and stub effects.

```python
#!/usr/bin/env python3
"""Propagation-limited CAN bus length estimate (planning aid)."""


def max_length_m(bitrate, sample_point, t_node_ns, margin_ns=100.0, t_prop_ns_per_m=5.0):
    t_bit = 1e9 / bitrate                      # bit time in ns
    t_avail = sample_point * t_bit - margin_ns  # time before sample point, minus margin
    return (t_avail / 2.0 - t_node_ns) / t_prop_ns_per_m


def diagnose_resistance(ohms):
    """Interpret a CAN_H to CAN_L resistance measured with power off."""
    if ohms < 5:
        return "short circuit between CAN_H and CAN_L"
    if 50 <= ohms <= 70:
        return "OK: two 120 ohm terminators in parallel"
    if 100 <= ohms <= 140:
        return "only one terminator effective (missing terminator or broken wire)"
    if 35 <= ohms < 50:
        return "too many terminators (three 120 ohm resistors give about 40 ohm)"
    if ohms > 1000:
        return "no terminator or open circuit"
    return "unexpected value: check for extra loads, damaged transceivers or wiring"


if __name__ == "__main__":
    cases = [(1_000_000, 0.75), (500_000, 0.875), (250_000, 0.875), (125_000, 0.875)]
    for rate, sp in cases:
        length = max_length_m(rate, sp, t_node_ns=150.0)
        print(f"{rate // 1000:5d} kbit/s  SP {sp * 100:4.1f} %  L_max = {length:6.1f} m")
    print(diagnose_resistance(61))
    print(diagnose_resistance(119))
```

**Output**



```
 1000 kbit/s  SP 75.0 %  L_max =   35.0 m
  500 kbit/s  SP 87.5 %  L_max =  135.0 m
  250 kbit/s  SP 87.5 %  L_max =  310.0 m
  125 kbit/s  SP 87.5 %  L_max =  660.0 m
OK: two 120 ohm terminators in parallel
only one terminator effective (missing terminator or broken wire)
```

The estimates exceed the conservative planning table because they do not include cable attenuation, stubs, connector discontinuities or the tolerance stack-up, which is why the planning table remains the safer basis for design.

**Transceiver delay is part of the budget.** Choosing a transceiver with a lower loop delay (for example 150 ns instead of 250 ns) lengthens the usable bus at high rates. A 100 ns saving on the node delay adds up to about 20 m at 1 Mbit/s in the model above.

#### Sample Point and Edge Quality

The controller samples each bit at the sample point, generally between 75 % and 87.5 % of the bit time for classical CAN. A later sample point gives more time for propagation and ringing to settle but leaves less time for resynchronization after the sample. All nodes on a bus should use the same nominal bit rate and closely matched sample points.

---

### High Data Rates: CAN FD, SIC and SIC XL

**CAN FD** switches to a faster bit rate for the data phase of a frame while arbitration still runs at the slower nominal rate. The physical layer must then support the data-phase rate with sufficient signal quality.

#### Physical Challenges

| Issue | Effect | Mitigation |
| --- | --- | --- |
| **Ringing after the dominant-to-recessive edge** | Reflections cause false transitions or reduce the eye opening | Short stubs, good termination, transceivers with signal improvement (SIC) |
| **Bit-time asymmetry** | Dominant and recessive bits differ in duration, which erodes the timing margin at high rates | Transceivers specified for symmetric transmit and receive timing at the data rate |
| **Loop delay longer than a data bit** | The controller cannot sample its own TXD echo at the normal sample point | **Transceiver delay compensation (TDC)** in the controller |
| **EMC** | Faster edges raise emissions | Slope control, common-mode choke, layout |
| **Bus topology** | Star or long-stub layouts fail at 5 Mbit/s and above | Point-to-point or short-stub linear layouts |

**Secondary sample point.** With TDC, the controller measures the transceiver loop delay and places the data-phase sample point relative to the transmitted edge:

$$SSP = t_{loop,measured} + SSP_{offset}$$

**Signal improvement capability (SIC).** A SIC transceiver actively drives the bus during the dominant-to-recessive transition to damp ringing, so the recessive level settles faster. This improves the timing margin and allows bit rates up to 8 Mbit/s and more forgiving topologies.

**FAST mode and CAN SIC XL.** For the extended-payload protocol (CAN XL), the transceiver adds a FAST mode used during the data phase, where error signaling is disabled and the bus is driven to reach up to 20 Mbit/s. CAN SIC XL devices remain pin-compatible with conventional high-speed CAN transceivers in typical product families, which simplifies upgrades. Mixed networks require care, because classical-only and FD-only nodes cannot share a bus with active FD traffic unless they are FD-tolerant.

| Transceiver class | Maximum bit rate (typical claim) | Notes |
| --- | --- | --- |
| CAN HS | 1 Mbit/s | Classical CAN |
| CAN FD capable | 2 to 5 Mbit/s | Data-phase limits depend on topology |
| CAN SIC | up to 8 Mbit/s | Ringing suppression, selective wake-up possible |
| CAN SIC XL | up to 20 Mbit/s | FAST mode, no selective wake-up |

---

### Other Physical Layer Variants

#### Low-Speed Fault-Tolerant CAN (ISO 11898-3)

| Property | Description |
| --- | --- |
| Bit rate | Up to about 125 kbit/s |
| Signaling | Differential, with separate line drivers and receivers for each wire |
| Fault tolerance | Communication continues if one wire is broken, shorted to ground or shorted to supply, by switching to single-wire evaluation |
| Termination | Distributed, with resistors at each node instead of only at the ends |
| Topology | Star or bus, since the termination is distributed |
| Typical use | Automotive body and comfort networks in older designs |

The trade-offs are a lower bit rate and more complex transceivers, in exchange for tolerance to wiring faults.

#### Single-Wire CAN (SAE J2411)

One signal wire plus ground, about 33.3 kbit/s, with a high-speed mode for programming. It was used in older passenger vehicles and is not recommended for new designs.

#### Other CAN Physical Layers

- **Intrinsically safe CAN** for hazardous areas (see CiA 103), which limits energy on the bus.
- **Optical and wireless** or transformer-coupled variants exist for special applications [Unverified, non-standard].
- **Power over the bus:** industrial cable systems such as DeviceNet and CANopen with 24 V supply carry power and data in a single cable, with the power pair separate from the signal pair.

---

### Connectors and Pinouts

Standard ISO 11898-2 does not mandate connectors. Industry recommendations define common pin assignments.

| Connector | CAN_H | CAN_L | Ground | Other |
| --- | --- | --- | --- | --- |
| **DB9** (CiA 303-1) | pin 7 | pin 2 | pin 3 (and optionally 6) | pin 5 optional shield, pin 9 optional V+ |
| **M12, 5-pin** (DeviceNet and CANopen style) | pin 4 | pin 5 | pin 3 | pin 1 shield, pin 2 V+ |
| **RJ45** (CiA 303-1) | pin 1 | pin 2 | pin 3 (and optionally 7) | pin 6 shield, pin 8 V+ (optional) [Unverified, check the current CiA 303-1] |
| **OBD-II** (vehicle diagnostics) | pin 6 | pin 14 | pins 4 and 5 | pin 16 battery positive |

Practical rules:

- Swapping CAN_H and CAN_L is a common wiring mistake. It makes the node invisible or generates errors, but usually does not damage transceivers.
- Connectors must not open the trunk when unplugged unless the topology is designed for it, because removing a node from the middle of a T-tap must leave the trunk continuous and terminated.
- Screw terminals and daisy-chained connectors on nodes (two connectors per node, trunk passing through) are common in industrial equipment. The stub inside the node must stay very short.

---

### Grounding, Shielding, Isolation and EMC

**Ground reference and common mode.** The differential receiver rejects common-mode voltage, but only within its common-mode range. If node grounds differ by more than that range (large ground offset in industrial plants, long cables, vehicle chassis with high currents), communication fails or errors rise. Options are a ground reference conductor in the cable, equipotential bonding, or **galvanic isolation** at the node.

| Measure | Purpose |
| --- | --- |
| **Third conductor (CAN_GND)** | Keeps node grounds within the receiver range |
| **Galvanic isolation** (digital isolator or isolated transceiver with isolated supply) | Breaks ground loops, protects against high common-mode voltage |
| **Shielding** | Reduces coupling of external fields. Shield connection practice (one end, both ends, or capacitive at one end) depends on the environment and the installation standard |
| **Common-mode choke** | Suppresses common-mode noise and emissions. Typical parts are in the tens of µH range and must be rated for CAN [Unverified, part-specific] |
| **ESD and surge protection** | Low-capacitance TVS diodes at the connector. Excess capacitance distorts high-rate signals |
| **Split termination** | Additional common-mode filtering |
| **Separation from power cables** | Reduces induced noise on the trunk |
| **Twisted pair quality** | Maintains balance so differential signaling rejects noise |

Emissions and immunity of transceivers are qualified with dedicated test methods, such as those in the IEC transceiver EMC specification and in vehicle manufacturer requirements. Choice of edge rate, choke, layout and termination form a joint optimization. Faster edges permit higher bit rates but increase emissions, so use the slowest edge rate and lowest bit rate that meets the timing requirements.

---

### Fault Behavior and Diagnostics

#### Wire Faults on a High-Speed Bus

| Fault | Typical consequence for an ISO 11898-2 HS network |
| --- | --- |
| CAN_H open (one wire broken) | Communication becomes unreliable or fails, since differential swing halves and noise immunity drops. Behavior varies by transceiver [Inference] |
| CAN_L open | Same as above |
| CAN_H short to CAN_L | Differential voltage collapses to about 0 V, so the bus looks permanently recessive, transmitters see bit errors and their error counters rise |
| CAN_H short to ground | Dominant level cannot be reached properly, communication fails |
| CAN_L short to supply | Dominant level cannot be reached properly, communication fails |
| Missing terminator | Reflections, errors at higher rates, resistance reads about 120 Ω |
| Extra terminators | Lower total resistance (about 40 Ω for three), higher driver load, reduced amplitude |
| Node holding bus dominant | TXD timeout releases the bus in the transceiver, otherwise all traffic stops |
| Unpowered or faulty node loading the bus | Distorted levels, need to isolate nodes one at a time |

Fault-tolerant low-speed CAN handles single-wire faults, and high-speed CAN does not.

#### Diagnostic Sequence

1. **Power off and measure the resistance** between CAN_H and CAN_L at a connector. Expect about 60 Ω. Interpretation:

| Reading | Meaning |
| --- | --- |
| about 60 Ω | Two terminators, healthy |
| about 120 Ω | One terminator missing or wire broken between terminators |
| about 40 Ω | Three terminators |
| near 0 Ω | Short between the wires |
| very high | No termination or open trunk |

2. **Measure DC levels with the bus idle and powered.** CAN_H and CAN_L should each sit near 2.5 V. A line near 0 V or near the supply indicates a short.
3. **Use an oscilloscope** with differential probing (or two probes with math subtraction):
   - Dominant differential level near 2 V, recessive near 0 V.
   - Clean edges with no large ringing and no steps (steps indicate reflections).
   - Compare CAN_H and CAN_L symmetry around 2.5 V.
   - Check that the sample point falls in the stable part of each bit.
4. **Use a bus analyzer** to count error frames, bus-off events and bus load, and identify the node causing errors. Frames with wrong bit timing appear as error bursts.
5. **Isolate nodes**: disconnect branches or nodes one at a time and observe whether errors disappear.
6. **Check bit rate and sample point** on all nodes. A node with a different bit rate corrupts frames and causes error frames from other nodes.

---

### Design Procedure

```mermaid
flowchart TD
    A[Define bit rate, cable length, node count, environment] --> B{Classical CAN or higher data rate?}
    B -- Classical --> C[Select HS transceiver, check loop delay against length]
    B -- CAN FD or faster --> D[Select FD, SIC or SIC XL transceiver, plan short stubs or point-to-point]
    C --> E[Choose cable: 120 ohm twisted pair, shield and ground conductor as needed]
    D --> E
    E --> F[Plan linear trunk, 120 ohm at both ends only, minimize stubs]
    F --> G[Define grounding and isolation: common-mode range, ground offsets]
    G --> H[Add protection: ESD diodes, common-mode choke, optional split termination]
    H --> I[Compute timing budget: propagation, sample point, TDC settings]
    I --> J[Build prototype and measure: resistance, levels, eye, ringing, EMC]
    J --> K{Margins and EMC pass?}
    K -- No --> L[Shorten stubs, lower bit rate, change transceiver, improve layout]
    L --> I
    K -- Yes --> M[Document topology, termination, connector pinout and bit timing]
```

**Design Checklist**

- Transceiver type matches the bit rate, and its loop delay is included in the timing budget.
- Trunk is linear with exactly two 120 Ω terminators, and measured resistance is about 60 Ω.
- Stub lengths are within the limits for the chosen bit rate, and no unintended star topology exists.
- Cable impedance, cross-section and length are suitable, including DC drop on long lines.
- Ground offset between nodes stays inside the receiver common-mode range, or isolation is used.
- Shield connection and ESD protection are defined, and protection components have low capacitance.
- All nodes use identical nominal bit rates and compatible sample points.
- Low-power and wake-up behavior are defined, including wake-up patterns or selective wake-up filters.
- EMC and wire-fault behavior have been tested, and bus-off recovery is defined at application level.
- Connector pinout is documented and consistent (CAN_H and CAN_L not swapped).
- Data sheet limits and the current edition of the standard (and corrigenda) are checked for the final numbers.

---

### Conclusion

The CAN physical layer turns a simple idea into a robust network: a twisted differential pair with two terminators, a dominant state that overrides the recessive state, and transceivers that protect the bus from faulty nodes. Arbitration depends on the bus reaching every node within the sample point, so bit rate, cable length, stub length, transceiver delay and sample point are one connected design problem. ISO 11898-2 defines the high-speed transceiver, ISO 11898-3 the fault-tolerant low-speed variant, and newer transceiver classes (CAN FD, SIC, SIC XL) add signal improvement, delay compensation and FAST mode to reach several to twenty Mbit/s. Because the standard's edition status and details have been evolving, the transceiver data sheet, the current standard and installation recommendations such as CiA 102 and CiA 303-1 should be the reference for final parameters. Reliable installations come from correct termination, short stubs, an adequate ground concept, appropriate EMC measures and verification by measurement.

**Related Topics**

- CAN Bit Timing, Sample Point and Synchronization
- CAN FD Transceiver Delay Compensation and Data-Phase Timing
- CAN SIC and CAN SIC XL Transceivers
- CAN XL Physical Layer and FAST Mode
- Low-Speed Fault-Tolerant CAN (ISO 11898-3)
- CAN Transceiver Low-Power Modes and Selective Wake-Up
- CAN Cabling, Connectors and CiA 102 / CiA 303-1 Recommendations
- CAN EMC Design: Common-Mode Chokes, ESD Protection and Layout
- Galvanic Isolation for CAN Nodes
- CAN Conformance and Physical Layer Testing
- Oscilloscope and Analyzer-Based CAN Debugging
- CAN Bus Error Handling and Bus-Off Recovery