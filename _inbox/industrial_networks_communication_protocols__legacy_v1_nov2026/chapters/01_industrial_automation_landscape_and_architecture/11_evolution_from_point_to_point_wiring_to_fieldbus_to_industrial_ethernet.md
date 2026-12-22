## Evolution from Point to Point Wiring to Fieldbus to Industrial Ethernet


### Overview and Motivation

Industrial communication has moved through four broad stages, each driven by the same pressures: lower installation cost, more information per device, and tighter integration with higher-level systems.

1. **Point-to-point wiring:** every signal gets its own dedicated physical path. Early systems used pneumatic tubing, later replaced by analog electrical signals such as **4-20 mA**.
2. **Hybrid and early digital links:** digital information is added to existing analog wiring (**HART**) or carried over simple serial links (**Modbus RTU** on **RS-485**).
3. **Fieldbus:** one digital cable serves many devices. Examples are **PROFIBUS**, **FOUNDATION Fieldbus**, **DeviceNet**, **CANopen**, and **AS-Interface**.
4. **Industrial Ethernet:** standard **IEEE 802.3** Ethernet, with real-time extensions, carries control and information traffic. Examples are **PROFINET**, **EtherNet/IP**, **EtherCAT**, and **Modbus TCP**, increasingly together with **TSN**, **Ethernet-APL**, and **OPC UA**.

The stages overlap rather than replace each other. Analog loops, HART, fieldbuses, and Ethernet commonly coexist in a single plant, and migration is usually incremental.

**Key Points**

- Each stage reduced the number of cables per signal and raised the amount of data per device.
- The application-layer concepts (object models, device descriptions, profiles) often survived while the physical and data-link layers changed.
- Determinism, not raw bandwidth, was the central technical obstacle in moving from fieldbus to Ethernet.
- Legacy technologies persist for decades because industrial assets have 15 to 30+ year lifecycles.

### Historical Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="100%" role="img" aria-labelledby="evoTitle">
<title id="evoTitle">Evolution of Industrial Communication Eras (svg_diagram)</title>
<rect x="0" y="0" width="760" height="290" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Evolution of Industrial Communication Eras (svg_diagram)</text>
<rect x="6" y="36" width="140" height="84" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="76" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Pneumatic</text>
<text x="76" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3-15 psi signals</text>
<text x="76" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">one tube per loop</text>
<rect x="158" y="36" width="140" height="84" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="228" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Analog Electrical</text>
<text x="228" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">4-20 mA, 1-5 V, 0-10 V</text>
<text x="228" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">wire pair per signal</text>
<rect x="310" y="36" width="140" height="84" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="380" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Hybrid and Serial</text>
<text x="380" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HART over 4-20 mA</text>
<text x="380" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Modbus RTU, RS-485</text>
<rect x="462" y="36" width="140" height="84" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="532" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Fieldbus</text>
<text x="532" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PROFIBUS, DeviceNet,</text>
<text x="532" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">FOUNDATION Fieldbus</text>
<rect x="614" y="36" width="140" height="84" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="684" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Industrial Ethernet</text>
<text x="684" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PROFINET, EtherCAT,</text>
<text x="684" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">EtherNet/IP, TSN</text>
<line x1="147" y1="78" x2="157" y2="78" stroke="#333333" stroke-width="1.5" marker-end="url(#evoArrow)" />
<line x1="299" y1="78" x2="309" y2="78" stroke="#333333" stroke-width="1.5" marker-end="url(#evoArrow)" />
<line x1="451" y1="78" x2="461" y2="78" stroke="#333333" stroke-width="1.5" marker-end="url(#evoArrow)" />
<line x1="603" y1="78" x2="613" y2="78" stroke="#333333" stroke-width="1.5" marker-end="url(#evoArrow)" />
<text x="76" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">~1940s onward</text>
<text x="76" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Pressure carries signal</text>
<text x="76" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Short distances</text>
<text x="76" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">No remote diagnostics</text>
<text x="228" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">~1960s onward</text>
<text x="228" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Current carries signal</text>
<text x="228" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Live zero detects faults</text>
<text x="228" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Home-run cabling</text>
<text x="380" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">~1980s onward</text>
<text x="380" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Digital data on old wires</text>
<text x="380" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Remote configuration</text>
<text x="380" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Slow, often proprietary</text>
<text x="532" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">~1990s onward</text>
<text x="532" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">One cable, many devices</text>
<text x="532" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Multi-variable digital data</text>
<text x="532" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Device description files</text>
<text x="684" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">~2000s onward</text>
<text x="684" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">IEEE 802.3 + IP stack</text>
<text x="684" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">100 Mbit/s to 1 Gbit/s+</text>
<text x="684" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">IT/OT data convergence</text>
<line x1="6" y1="222" x2="754" y2="222" stroke="#333333" stroke-width="2" marker-end="url(#evoArrow)" />
<text x="748" y="240" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">Time</text>
<text x="380" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Trend: fewer cables, more data per cable, more embedded intelligence, tighter IT integration</text>
</svg>

Dates below are approximate and mark the typical emergence of each technology, not its peak or end of use.

| Approx. Period | Milestone | Significance |
| --- | --- | --- |
| 1940s to 1960s | Pneumatic 3-15 psi (20-100 kPa) instrument signals | First standardized process signal for remote transmission |
| 1960s to 1970s | Electronic 4-20 mA current loop (ANSI/ISA-50.00.01, IEC 60381-1) | Long-distance, noise-tolerant analog transmission with a "live zero" |
| 1969 | First PLC (Modicon 084) | Relay logic replaced by programmable controllers with I/O modules |
| 1979 | Modbus introduced by Modicon | Simple master/slave register protocol over serial links |
| Mid-1980s | HART introduced | Digital communication superimposed on 4-20 mA |
| 1986 | CAN developed by Bosch (later ISO 11898) | Robust multi-master serial bus, adopted by DeviceNet and CANopen |
| Late 1980s to 1990s | PROFIBUS, INTERBUS, AS-Interface, DeviceNet, ControlNet, FOUNDATION Fieldbus | The "fieldbus era," many competing standards |
| 1999 to 2003 | IEC 61158 and IEC 61784 published | International standards accommodate multiple fieldbus families rather than a single bus |
| 1999 to 2003 | Modbus TCP, EtherNet/IP, PROFINET, EtherCAT, POWERLINK appear | Ethernet enters the control layer |
| 2005 onward | SERCOS III, CC-Link IE, and others | Real-time Ethernet for motion and high-speed control |
| 2010s | IEEE 802.1 TSN standards (802.1AS, 802.1Qbv, 802.1Qbu, 802.1CB) | Deterministic services on standard Ethernet |
| 2019 onward | IEEE 802.3cg (10BASE-T1L) and Ethernet-APL | Ethernet reaches field instruments in hazardous areas |
| 2020s | OPC UA FX (Field eXchange) and TSN-based controller-to-controller and controller-to-device profiles | Vendor-neutral, standards-based real-time communication [Inference: adoption pace varies by vendor] |

### Era 1: Pneumatic and Analog Point-to-Point Wiring

#### Pneumatic Signaling

Early process plants transmitted measurements and control outputs as air pressure. The standard range was **3-15 psi** (about 0.2-1.0 bar). A transmitter converted a process variable to a proportional pressure, and a pneumatic controller sent a pressure signal to a valve actuator.

- Each signal required its own tube.
- Tubing runs were limited in length by air-flow lag.
- There was no remote configuration or diagnostics, and no data other than the single value.

#### The 4-20 mA Current Loop

The **4-20 mA** loop became the dominant analog standard. A transmitter regulates the loop current in proportion to the measured variable. The receiver (analog input, indicator, or controller) measures the current.

Key properties:

- **Live zero:** 4 mA represents 0% of span, so a 0 mA reading indicates a fault (wire break or loss of power) rather than a valid measurement.
- **Current signaling:** the current is the same at every point of the series loop, so wire resistance does not distort the value, and the signal is relatively tolerant of noise.
- **Two-wire loop power:** a transmitter can be powered from the loop itself, using the 4 mA floor as its supply current.
- **Common wire conventions:** 4-20 mA, 0-10 V, and 1-5 V. A $250\ \Omega$ precision resistor converts 4-20 mA into 1-5 V.

**Scaling equation** for a transmitter calibrated from lower range value $LRV$ to upper range value $URV$:

$$PV = LRV + \frac{I - 4}{16}\,(URV - LRV)$$

For a 0-10 bar pressure transmitter producing $I = 12\ \text{mA}$:

$$PV = 0 + \frac{12 - 4}{16}\times 10 = 5\ \text{bar}$$

**Voltage conversion** across a $250\ \Omega$ sense resistor:

$$V = I \cdot R \Rightarrow 4\ \text{mA}\times 250\ \Omega = 1\ \text{V},\qquad 20\ \text{mA}\times 250\ \Omega = 5\ \text{V}$$

**Loop voltage budget:** the supply must cover the transmitter's minimum operating voltage plus the drops across all series resistances at full-scale current:

$$V_{supply,min} = V_{tx,min} + I_{max}\,(R_{sense} + R_{wire})$$

Example: a transmitter needing at least $10.5\ \text{V}$, a $250\ \Omega$ sense resistor, and $50\ \Omega$ of cable resistance:

$$V_{supply,min} = 10.5 + 0.020\times(250 + 50) = 16.5\ \text{V}$$

A $24\ \text{V}$ supply therefore leaves a margin of $7.5\ \text{V}$.

**Resolution** is determined by the converter, not by the loop. For an $n$-bit analog-to-digital converter spanning the 16 mA range:

$$\Delta I = \frac{16\ \text{mA}}{2^{n}}$$

For $n = 12$, $\Delta I \approx 3.91\ \mu\text{A}$ (about $0.024\%$ of span). For $n = 16$, $\Delta I \approx 0.244\ \mu\text{A}$.

**Fault signaling (NAMUR NE43):** a widely used convention defines the valid measurement range as roughly 3.8 to 20.5 mA. Currents at or below 3.6 mA, or at or above 21 mA, indicate a device failure. Individual vendors configure these values differently, so verify the device manual.

#### Point-to-Point Plant Architecture

In a classic point-to-point (home-run) installation:

1. Each field instrument is wired by an individual twisted pair (often shielded) to a **field junction box**.
2. Junction boxes connect through **multicore cables** to a **marshalling cabinet** in the control building.
3. The marshalling cabinet cross-wires signals to the correct **I/O card** in the controller's rack.
4. I/O cards convert each analog or discrete signal to a digital value in the controller.

Discrete signals (limit switches, push-buttons, solenoid valves) follow the same pattern with 24 VDC, 120/230 VAC, or relay contacts.

**Advantages**

- Technologically simple and widely understood by technicians.
- Each signal is independent, so a single wiring fault affects only one signal.
- Deterministic by nature, because there is no shared medium.
- Very mature, with broad vendor support and straightforward loop checking.

**Limitations**

- Cable and labor cost scale linearly with signal count, including cable trays, glands, terminations, and ferrules.
- Only one process value per pair. Diagnostics, calibration data, and secondary variables are not available without extra wiring.
- Late design changes (adding an instrument or changing an I/O assignment) require physical rewiring.
- Heavy documentation burden (loop sheets, cable schedules, termination lists).
- Analog accuracy is limited by conversion in the transmitter and in the input card.

**Example**

The following Python function converts a 4-20 mA reading to engineering units and classifies it using NE43-style limits.

```python
def ma_to_eu(i_ma, lrv, urv):
    """Scale a 4-20 mA signal to engineering units with NAMUR NE43-style fault limits."""
    if i_ma <= 3.6:
        return None, "FAULT_LOW"       # wire break / fail-safe low
    if i_ma >= 21.0:
        return None, "FAULT_HIGH"      # short circuit / fail-safe high
    pv = lrv + (i_ma - 4.0) / 16.0 * (urv - lrv)
    status = "GOOD" if 3.8 <= i_ma <= 20.5 else "OUT_OF_RANGE"
    return pv, status

for i in (0.0, 3.7, 4.0, 12.0, 20.0, 20.8, 22.0):
    pv, status = ma_to_eu(i, lrv=0.0, urv=10.0)       # 0-10 bar transmitter
    pv_txt = "n/a" if pv is None else f"{pv:.2f}"
    print(f"{i:5.1f} mA | PV={pv_txt:>7} bar | {status}")
```

**Output**

```text
  0.0 mA | PV=    n/a bar | FAULT_LOW
  3.7 mA | PV=  -0.19 bar | OUT_OF_RANGE
  4.0 mA | PV=   0.00 bar | GOOD
 12.0 mA | PV=   5.00 bar | GOOD
 20.0 mA | PV=  10.00 bar | GOOD
 20.8 mA | PV=  10.50 bar | OUT_OF_RANGE
 22.0 mA | PV=    n/a bar | FAULT_HIGH
```

**Key Points**

- The live zero lets a receiver distinguish a valid 0% reading (4 mA) from a broken wire (0 mA).
- Fault thresholds and saturation limits are device-specific and configurable.

### Era 2: Hybrid and Early Digital Links

#### HART (Highway Addressable Remote Transducer)

**HART** superimposes a digital signal on the 4-20 mA analog loop. It uses **Frequency Shift Keying (FSK)** based on the Bell 202 standard:

- Logic 1 is a 1200 Hz tone and logic 0 is a 2200 Hz tone, at **1200 bit/s**.
- The FSK signal has approximately zero average value, so it does not disturb the analog measurement.
- It is a **master/slave** protocol with up to two masters (for example a control system and a handheld communicator).
- Typical throughput is on the order of a few transactions per second, which is adequate for configuration and diagnostics but not for fast control.

HART provides:

- Remote **configuration and calibration** of field devices.
- Access to **secondary variables** (for example sensor temperature) and device status.
- **Multidrop mode:** several devices on one pair, each with a polling address. In multidrop mode the loop current is fixed (typically 4 mA), so the analog value is no longer used. Older revisions support addresses 0 to 15, while later revisions support up to 63.

Related variants are **WirelessHART** (IEC 62591) and **HART-IP**, which carries the HART application layer over Ethernet/IP networks.

Because HART reuses existing 4-20 mA wiring, it provided a gradual migration path. [Inference] Many installed 4-20 mA loops carry HART-capable devices whose digital features are unused, because the I/O card or control system cannot read them.

#### Serial Buses: RS-232, RS-422, and RS-485

Serial links connected PLCs, drives, meters, and instruments:

| Standard | Signaling | Typical Use | Notes |
| --- | --- | --- | --- |
| RS-232 | Single-ended | Point-to-point, short distance | About 15 m; no multi-drop |
| RS-422 | Differential, one driver | Point-to-multipoint | Up to roughly 1200 m at low rates |
| RS-485 | Differential, multi-driver | Multidrop bus, half or full duplex | Up to 32 unit loads in the original specification; roughly 1200 m at low rates and tens of Mbit/s at very short distances |

RS-485 became the physical layer for many fieldbuses (PROFIBUS DP, Modbus RTU, BACnet MS/TP).

#### Modbus RTU

**Modbus** (Modicon, 1979) is a master/slave protocol based on a simple data model of **coils**, **discrete inputs**, **input registers**, and **holding registers**. In **Modbus RTU** a frame is:

| Field | Size | Description |
| --- | --- | --- |
| Slave address | 1 byte | 1 to 247 |
| Function code | 1 byte | For example 0x03 = Read Holding Registers |
| Data | N bytes | Start address, quantity, values |
| CRC-16 | 2 bytes | Error detection |

Example request: read 3 holding registers starting at address 0x006B from slave 1:

```text
01 03 00 6B 00 03 74 17
```

The protocol is simple and widely supported. Its limitations are no native security, a polled (master-initiated) exchange, and a data model with no semantic description of values. These limitations carried over unchanged when the protocol moved to Ethernet, as shown later.

#### Remote and Distributed I/O

A practical bridge between point-to-point and fieldbus was **remote I/O**: I/O racks placed near the field and connected to the controller through a single serial or proprietary network cable. This reduced home-run wiring while leaving field devices conventionally wired (4-20 mA or discrete) to the remote rack. Distributed I/O is still common today, with Ethernet-based remote I/O replacing earlier proprietary links.

### Era 3: Fieldbus

#### Concept

A **fieldbus** is a digital, serial, multi-drop communication network that connects field devices (sensors, actuators, drives, I/O blocks) to controllers. IEC 61158 defines the term as a digital, serial, multi-drop, data bus for communication with industrial control and instrumentation devices.

**Drivers**

- Reduce **cable and terminations**: one cable replaces many dedicated pairs.
- Transmit **multiple variables and status** per device, not just one analog value.
- Enable **remote parameterization and diagnostics** (asset management).
- Improve **accuracy** by eliminating repeated D/A and A/D conversions.
- Shift part of the control **intelligence to the field** (FOUNDATION Fieldbus function blocks).

**Quantified cabling example** (simplified model)

If $N$ devices each need an individual run of length $d_i$ to the control room:

$$L_{pp} = \sum_{i=1}^{N} d_i$$

With a fieldbus using $J$ junction boxes, each with a trunk of length $D_j$, and spurs $s_i$ to each device:

$$L_{fb} = \sum_{j=1}^{J} D_j + \sum_{i=1}^{N} s_i$$

For $N = 100$ devices at an average of 150 m from the control room, $L_{pp} = 15{,}000$ m. With $J = 10$ junction boxes at 150 m and 20 m spurs, $L_{fb} = 10\times150 + 100\times20 = 3{,}500$ m, a reduction of about $76.7\%$. Real projects typically use multicore cables between junction boxes and marshalling, so the real-world reduction is usually smaller. Fieldbus also adds costs for segment design, power conditioners, and engineering tools.

#### Major Fieldbus Families

| Fieldbus | Origin / Governance | Physical Layer | Typical Data Rate | Typical Capacity | Typical Domain |
| --- | --- | --- | --- | --- | --- |
| HART | HART Foundation (now FieldComm Group) | FSK on 4-20 mA | 1200 bit/s | 1 (point-to-point) or multidrop | Process instruments |
| Modbus RTU | Modicon / Modbus Organization | RS-232 / RS-485 | 1.2 kbit/s to about 115 kbit/s typical | Up to 247 addresses | General purpose |
| PROFIBUS DP | PI (PROFIBUS and PROFINET International), IEC 61158/61784 | RS-485 (also fiber) | 9.6 kbit/s to 12 Mbit/s | 32 stations per segment, 126 addresses | Factory automation |
| PROFIBUS PA | PI | MBP (IEC 61158-2), bus-powered | 31.25 kbit/s | Segment limited by power budget | Process automation, hazardous areas |
| FOUNDATION Fieldbus H1 | FieldComm Group, IEC 61158 | MBP (IEC 61158-2), bus-powered | 31.25 kbit/s | Up to 32 theoretical; fewer in practice | Process automation, control in the field |
| DeviceNet | ODVA, CIP over CAN | CAN with 24 V power in the cable | 125, 250, 500 kbit/s | 64 nodes | Discrete manufacturing |
| CANopen | CiA (CAN in Automation) | CAN (ISO 11898) | Up to 1 Mbit/s | Up to 127 nodes | Machine control, motion, mobile machinery |
| ControlNet | ODVA, CIP | Coaxial cable | 5 Mbit/s | Up to 99 nodes | Time-scheduled controller and I/O networks |
| AS-Interface | AS-International | Unshielded 2-wire flat cable carrying data and power | About 167 kbit/s | 31 or 62 slaves depending on version | Binary sensors and actuators |
| INTERBUS | Phoenix Contact | Ring, 500 kbit/s | 500 kbit/s | Large rings | Factory I/O |
| IO-Link | IO-Link Community, IEC 61131-9 | Point-to-point 3-wire (24 V, 0 V, C/Q) | 4.8, 38.4, 230.4 kbit/s | 1 device per port | Intelligent sensors and actuators |

Figures are nominal and vary by version, cable type, and vendor implementation.

#### Fieldbus Standardization: IEC 61158 and IEC 61784

Industry efforts to agree on a single fieldbus produced a compromise rather than a unified protocol. **IEC 61158** defines the physical, data-link, and application layers as multiple "Types." **IEC 61784** groups them into **Communication Profile Families (CPF)**, for example:

- **CPF 1:** FOUNDATION Fieldbus
- **CPF 2:** CIP (DeviceNet, ControlNet, EtherNet/IP)
- **CPF 3:** PROFIBUS and PROFINET
- **CPF 6:** INTERBUS
- **CPF 8:** CC-Link
- **CPF 9:** HART
- **CPF 12:** EtherCAT
- **CPF 13:** Ethernet POWERLINK
- **CPF 16:** SERCOS

The resulting situation, often called the "fieldbus wars," had practical consequences. Devices were generally interoperable only within a family, controllers needed family-specific interface cards, and engineers had to learn multiple toolchains.

#### Physical Layer and Topology

**PROFIBUS DP over RS-485 (Type A cable):** achievable segment length decreases as the bit rate increases.

| Bit Rate | Max Segment Length (typical) |
| --- | --- |
| 9.6 to 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 to 12 Mbit/s | 100 m |

Repeaters extend the network beyond 32 stations per segment.

**Medium Attachment Unit, MBP (IEC 61158-2, 31.25 kbit/s)** carries data and power on the same pair using Manchester-coded signaling. The maximum segment length is 1900 m without repeaters, and up to four repeaters can extend it. Devices attach in a trunk-and-spur arrangement, and **terminators** (a resistor-capacitor network) are placed at both trunk ends. **FISCO** (Fieldbus Intrinsically Safe Concept) simplifies intrinsic-safety calculations for hazardous areas.

**Worked power-budget example (simplified)** for an H1 segment: supply 24 V, 10 devices at 20 mA each (200 mA total), trunk 800 m, cable loop resistance about $22\ \Omega/\text{km}$.

$$R_{trunk} = 22 \times 0.8 = 17.6\ \Omega,\qquad \Delta V_{max} = 0.2 \times 17.6 = 3.52\ \text{V}$$



$$V_{far\text{-}device} \approx 24 - 3.52 = 20.5\ \text{V} \ge 9\ \text{V (minimum device voltage)}$$

The result ignores the power conditioner's output impedance, spur resistance, and intrinsic-safety limits, which reduce the real margin.

**Common topologies:** bus with trunk and spurs, daisy chain, tree (junction boxes or "chicken-foot"), ring (INTERBUS, certain redundant variants), and point-to-point (IO-Link).

**Termination rules:** a shared-medium bus requires correct termination at both ends (for example 120 Ω for RS-485 and CAN). Incorrect termination, excessive spurs, and ground loops are leading causes of intermittent faults.

#### Device Description and Engineering

A major fieldbus advance was the **electronic device description**, which lets configuration tools understand a device without custom code:

| Technology | Description File / Mechanism |
| --- | --- |
| PROFIBUS | GSD (General Station Description) |
| PROFINET | GSDML (GSD Markup Language, XML) |
| CIP (DeviceNet, EtherNet/IP) | EDS (Electronic Data Sheet) |
| EtherCAT | ESI (EtherCAT Slave Information, XML) |
| HART / FOUNDATION Fieldbus / PROFIBUS PA | DD / EDD (Electronic Device Description), FDT/DTM, FDI (IEC 62769) |

Device descriptions made plug-and-play configuration and asset management possible across vendors within a family.

#### Fieldbus Timing Model

Many fieldbuses use **polling**: the master addresses each slave in turn and the slave responds. The cycle time is the sum over all slaves of request time, response time, and protocol idle/turnaround time:

$$T_{cycle} = \sum_{i=1}^{n}\left(T_{req,i} + T_{resp,i} + T_{idle,i}\right)$$

The scheduled-traffic buses (FOUNDATION Fieldbus H1 and ControlNet) use a **Link Active Scheduler** or equivalent to allocate time slots for cyclic data and leave residual time for unscheduled messages.

#### Limitations of Fieldbus

- Fragmented ecosystem (multiple incompatible families) and vendor-specific tools.
- Limited bandwidth, especially for low-speed process buses (31.25 kbit/s).
- Specialized interface hardware, cabling, and test equipment.
- Limited integration with enterprise IT networks, usually requiring gateways.
- Segment length and node-count constraints tied to the physical layer.

**Key Points**

- Fieldbus replaced many dedicated cables with a shared digital cable and brought remote diagnostics and device descriptions.
- Standardization produced several coexisting families rather than one universal bus.
- Bit rate, segment length, and power budget are tightly coupled in the physical layer design.

### Wiring Architectures Compared

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 365" width="100%" role="img" aria-labelledby="topoTitle">
<title id="topoTitle">Wiring Architectures Compared (svg_diagram)</title>
<rect x="0" y="0" width="760" height="365" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Wiring Architectures Compared (svg_diagram)</text>
<rect x="10" y="40" width="240" height="290" fill="#f9fafb" stroke="#374151" stroke-width="1.5" />
<text x="130" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">1. Point-to-Point Wiring</text>
<rect x="70" y="80" width="120" height="30" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="130" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Controller / I/O</text>
<line x1="90" y1="110" x2="42" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="110" y1="110" x2="102" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="150" y1="110" x2="162" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="170" y1="110" x2="222" y2="250" stroke="#111111" stroke-width="1.5" />
<rect x="22" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="42" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D1</text>
<rect x="82" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="102" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D2</text>
<rect x="142" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="162" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D3</text>
<rect x="202" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="222" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D4</text>
<text x="130" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">One cable run per device</text>
<text x="130" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Many terminations at the I/O</text>
<rect x="260" y="40" width="240" height="290" fill="#f9fafb" stroke="#374151" stroke-width="1.5" />
<text x="380" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">2. Fieldbus (Trunk and Spur)</text>
<rect x="320" y="80" width="120" height="30" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="380" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Controller / Master</text>
<line x1="380" y1="110" x2="380" y2="150" stroke="#111111" stroke-width="1.5" />
<line x1="282" y1="150" x2="462" y2="150" stroke="#111111" stroke-width="3" />
<rect x="276" y="144" width="6" height="12" fill="#b91c1c" />
<rect x="462" y="144" width="6" height="12" fill="#b91c1c" />
<line x1="282" y1="150" x2="282" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="342" y1="150" x2="342" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="402" y1="150" x2="402" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="462" y1="150" x2="462" y2="250" stroke="#111111" stroke-width="1.5" />
<rect x="262" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="282" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D1</text>
<rect x="322" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="342" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D2</text>
<rect x="382" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="402" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D3</text>
<rect x="442" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="462" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D4</text>
<text x="380" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">One shared cable, short spurs</text>
<text x="380" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Red blocks are bus terminators</text>
<rect x="510" y="40" width="240" height="290" fill="#f9fafb" stroke="#374151" stroke-width="1.5" />
<text x="630" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">3. Industrial Ethernet</text>
<rect x="570" y="80" width="120" height="30" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="630" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Controller</text>
<line x1="630" y1="110" x2="630" y2="140" stroke="#111111" stroke-width="1.5" />
<rect x="590" y="140" width="80" height="26" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="630" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Switch</text>
<line x1="610" y1="166" x2="542" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="620" y1="166" x2="602" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="640" y1="166" x2="662" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="682" y1="264" x2="702" y2="264" stroke="#111111" stroke-width="1.5" />
<rect x="522" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="542" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D1</text>
<rect x="582" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="602" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D2</text>
<rect x="642" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="662" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D3</text>
<rect x="702" y="250" width="40" height="28" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="722" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">D4</text>
<text x="630" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Star, line (daisy chain) or ring</text>
<text x="630" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Standard IEEE 802.3 + IP</text>
<text x="380" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fewer cables, more data per cable, more topology flexibility</text>
</svg>

#### Example: Cabling and Polled-Bus Cycle-Time Model

The script below implements two simplified estimates: total cable length for home-run versus trunk/spur wiring, and the cycle time of a polled master/slave bus at several bit rates. The bit counts assume PROFIBUS DP-style UART characters (11 bits each) with an SD2 telegram of 9 overhead bytes plus 8 data bytes, a 33-bit sync idle time, and an 11-bit minimum station delay. Real cycle times depend on master implementation, bus parameters, and diagnostic traffic.

```python
# Part A - simplified cabling model (home-run cables vs. trunk/spur fieldbus)
N, BOXES, TRUNK_M, SPUR_M, HOMERUN_M = 100, 10, 150, 20, 150
pp = N * HOMERUN_M                     # one home-run cable per device
fb = BOXES * TRUNK_M + N * SPUR_M      # one trunk per junction box + one spur per device

print("Part A - cable length")
print(f"Point-to-point cable : {pp:>7,} m")
print(f"Fieldbus trunk/spur  : {fb:>7,} m")
print(f"Reduction            : {100 * (pp - fb) / pp:>7.1f} %")

# Part B - simplified polled-bus cycle time (PROFIBUS DP-style master/slave exchange)
BITS_PER_TXN = 187 + 187 + 33 + 11     # request + response + sync idle + min station delay
SLAVES = 20
print("\nPart B - polled bus cycle time, 20 slaves x 8 bytes in/out")
for rate in (12_000_000, 1_500_000, 93_750):
    t = SLAVES * BITS_PER_TXN / rate
    print(f"{rate / 1e3:>9.2f} kbit/s -> cycle = {t * 1e3:8.3f} ms")
```

**Output**

```text
Part A - cable length
Point-to-point cable :  15,000 m
Fieldbus trunk/spur  :   3,500 m
Reduction            :    76.7 %

Part B - polled bus cycle time, 20 slaves x 8 bytes in/out
 12000.00 kbit/s -> cycle =    0.697 ms
  1500.00 kbit/s -> cycle =    5.573 ms
    93.75 kbit/s -> cycle =   89.173 ms
```

**Key Points**

- The same 20 devices need about 0.7 ms per cycle at 12 Mbit/s but about 89 ms at 93.75 kbit/s, so the long-distance bit rates trade away update speed.
- The cabling model is deliberately simple. It ignores multicore cables, redundancy, shielding, and engineering cost.

### Era 4: Industrial Ethernet

#### Terminology

| Term | Meaning |
| --- | --- |
| **Industrial Ethernet** | Ethernet (IEEE 802.3) using hardened components: DIN-rail or IP67 devices, wide temperature range, EMC and vibration robustness, industrial connectors (M12, M8, push-pull RJ45) |
| **Real-Time Ethernet (RTE)** | Ethernet-based protocols with added mechanisms to guarantee cycle time and jitter bounds for control |
| **Industrial IoT (IIoT)** | Architectures that move plant data to analytics and cloud platforms, often over MQTT or OPC UA |

#### Why Ethernet Displaced Proprietary Fieldbus Physical Layers

- **Bandwidth:** 100 Mbit/s and 1 Gbit/s versus 31.25 kbit/s to 12 Mbit/s for fieldbuses.
- **Economies of scale:** commodity Ethernet silicon (PHYs, MACs, switches) is cheaper and more widely available than fieldbus ASICs.
- **Convergence:** one network for control, configuration, diagnostics, video, and enterprise data, using standard IP services (HTTP, SNMP, DHCP, NTP).
- **Topology flexibility:** star, line, ring, and tree, with switches and fiber for distance and isolation.
- **Skills and tooling:** IT engineers and network analyzers (such as protocol dissectors) are broadly available.
- **Scalability:** many devices per network, VLAN segmentation, and routing across subnets.

#### Challenges for Control Traffic

The original shared-medium Ethernet used **CSMA/CD** (Carrier Sense Multiple Access with Collision Detection). Collisions and random back-off made access time probabilistic, which was unsuitable for control loops. Other challenges were:

- **Harsh environments:** temperature, vibration, EMI, and washdown conditions require ruggedized hardware and connectors.
- **Real-time requirements:** cycle times from milliseconds down to tens of microseconds with low jitter.
- **Availability:** loss of communication must be detected and recovered quickly, so redundancy mechanisms are needed.
- **Power for field devices:** Ethernet traditionally lacks intrinsically safe, long-reach, two-wire power and data, which Ethernet-APL addresses.
- **Safety and security:** safety protocols must run over a non-safe network, and security requirements grow with connectivity.

#### Techniques That Make Ethernet Deterministic

1. **Full-duplex switched Ethernet:** each link has dedicated transmit and receive paths and each switch port is its own collision domain, so CSMA/CD collisions no longer occur.
2. **Traffic prioritization:** IEEE 802.1Q priority code points (PCP) and DSCP classify control traffic above best-effort traffic.
3. **Time-division scheduling:** a master schedules transmission slots (PROFINET IRT, POWERLINK, SERCOS III).
4. **Processing on the fly:** a single frame is processed by each device as it passes through (EtherCAT).
5. **Time-Sensitive Networking (TSN):** standards-based time synchronization, scheduled traffic, frame preemption, and redundancy on standard Ethernet.
6. **Network engineering:** limiting hop counts, avoiding oversubscription, and isolating real-time traffic with VLANs.

#### Real-Time Performance Tiers

A commonly used classification (the exact class names differ between sources and standards, so treat the boundaries as approximate) groups industrial Ethernet by how the real-time behavior is achieved:

| Tier | Mechanism | Typical Cycle Time (indicative) | Examples |
| --- | --- | --- | --- |
| Non-real-time / best effort | Standard TCP/UDP/IP stack | Tens to hundreds of ms | Modbus TCP, EtherNet/IP explicit messaging, OPC UA client/server, HTTP |
| Soft real-time | Prioritized frames (UDP or Layer 2) on switched networks | About 1 to 10 ms | EtherNet/IP implicit (I/O) messaging, PROFINET RT |
| Hard real-time / isochronous | Hardware-assisted timing, scheduling, or on-the-fly processing | Tens of microseconds to about 1 ms, with microsecond-class jitter | PROFINET IRT, EtherCAT, POWERLINK, SERCOS III, TSN-based profiles |

#### Industrial Ethernet Protocol Overview

| Protocol | Governance | Identifier / Transport | Real-Time Mechanism | Typical Domain |
| --- | --- | --- | --- | --- |
| Modbus TCP | Modbus Organization | TCP port 502 | None (best effort) | General purpose, supervisory data access |
| EtherNet/IP | ODVA (CIP) | TCP/UDP 44818; UDP 2222 for implicit I/O | Producer/consumer with Requested Packet Interval, UDP multicast | Discrete and process control |
| PROFINET IO RT | PI | EtherType 0x8892 with VLAN priority | Prioritized Layer 2 frames | Factory and process automation |
| PROFINET IRT | PI | EtherType 0x8892 | Time-scheduled transmission with hardware support | Motion control |
| EtherCAT | ETG (IEC 61158 Type 12) | EtherType 0x88A4 | Processing on the fly, distributed clocks | Motion control, high-speed I/O |
| Ethernet POWERLINK | EPSG (IEC 61784 CPF 13) | EtherType 0x88AB | Managing node polling with time slots | Motion and machine control |
| SERCOS III | Sercos International | EtherType 0x88CD | Master-controlled telegrams in a fixed cycle | Motion control |
| CC-Link IE Field / TSN | CLPA | Gigabit Ethernet | Token passing (Field); TSN scheduling (TSN) | Factory automation |
| OPC UA (with PubSub and TSN) | OPC Foundation, IEC 62541 | opc.tcp (4840), UDP, MQTT, AMQP | PubSub over TSN for deterministic exchange | Vendor-neutral data exchange, controller-to-controller |

Cycle-time ranges are indicative and depend on the device hardware, network size, and configuration.

#### Mechanisms of Selected Protocols

**EtherNet/IP and CIP.** EtherNet/IP carries the **Common Industrial Protocol (CIP)** over standard TCP/IP and UDP/IP. **Explicit messaging** (TCP 44818 and UDP 44818) handles configuration and request/response. **Implicit messaging** (UDP 2222) carries cyclic I/O under a **producer/consumer** model, and each connection has a **Requested Packet Interval (RPI)**. Producers often use IP multicast, so switches should use **IGMP snooping** with an IGMP querier. The ring technology is **Device Level Ring (DLR)**. The same CIP object model is shared with DeviceNet and ControlNet.

**PROFINET.** A **PROFINET IO** system has an **IO-Controller** (typically a PLC), **IO-Devices** (field devices), and an **IO-Supervisor** (engineering tool). **DCP** (Discovery and Configuration Protocol) assigns device names and IP addresses, and **LLDP** supports topology discovery. Cyclic data uses **RT** frames (EtherType 0x8892), and **IRT** reserves time slots for isochronous exchange with hardware support. Devices are described by **GSDML** files. PROFINET conformance classes (CC-A, CC-B, CC-C) define increasing functionality, with IRT in the highest class. **MRP** (Media Redundancy Protocol, IEC 62439-2) provides ring redundancy.

**EtherCAT.** The master sends one Ethernet frame through all slaves in a line (or tree). Each slave reads its output data and inserts its input data **on the fly** while forwarding the frame, and the last slave returns it. Because all devices share one frame, bandwidth utilization for small process data is high. **Distributed Clocks** synchronize slaves with sub-microsecond-class accuracy per ETG documentation. Slaves are described by **ESI** XML files. Standard Ethernet traffic can be tunneled using **EoE** (Ethernet over EtherCAT) and other mailbox protocols.

**Ethernet POWERLINK.** A **Managing Node** polls each **Controlled Node** within a fixed cycle that consists of an isochronous phase (start-of-cycle, poll request, poll response) and an asynchronous phase. It is based on standard Ethernet hardware and has an open-source implementation (openPOWERLINK).

**SERCOS III.** A master-controlled telegram structure with a fixed cycle for real-time data, designed for drive and motion synchronization. Minimum cycle time is specified in the tens of microseconds range.

**Modbus TCP.** The same Modbus PDU (function code plus data) is wrapped in an **MBAP header** (Modbus Application Protocol) in place of the serial address and CRC, because TCP already provides reliability.

| Field | Size | Example |
| --- | --- | --- |
| Transaction ID | 2 bytes | 00 01 |
| Protocol ID | 2 bytes | 00 00 |
| Length | 2 bytes | 00 06 |
| Unit ID | 1 byte | 01 |
| Function code | 1 byte | 03 |
| Data | N bytes | 00 6B 00 03 |

Full frame for the same request shown earlier for Modbus RTU:

```text
00 01 00 00 00 06 01 03 00 6B 00 03
```

#### Ethernet Timing Mathematics

The time a frame occupies a link of rate $R$ is determined by its length plus the preamble and inter-frame gap:

$$t_{frame} = \frac{8\,(L + 20)}{R}$$

where $L$ is the frame length in bytes (header, payload, and FCS) and 20 bytes accounts for the 8-byte preamble/start frame delimiter plus the 12-byte inter-frame gap. For the minimum $L = 64$ bytes at $R = 100\ \text{Mbit/s}$:

$$t_{frame} = \frac{8\times 84}{10^{8}} = 6.72\ \mu\text{s}$$

For the maximum untagged $L = 1518$ bytes:

$$t_{frame} = \frac{8\times 1538}{10^{8}} = 123.04\ \mu\text{s}$$

**Per-hop latency in a store-and-forward switch** is the sum of serialization, switch processing, queuing, and propagation:

$$t_{e2e} = \sum_{h=1}^{H}\left(t_{ser,h} + t_{proc,h} + t_{queue,h}\right) + t_{prop}$$

A control frame can be delayed behind a non-real-time frame already being transmitted. With 10 hops at 100 Mbit/s, one maximum-size blocking frame per hop can add up to $10 \times 123.04 \approx 1230\ \mu\text{s}$ to the worst-case latency. This is why unmanaged traffic mixing can defeat sub-millisecond control, and why **frame preemption** (IEEE 802.1Qbu with 802.3br) and **time-aware shaping** (IEEE 802.1Qbv) exist.

**Payload efficiency** is the ratio of useful data $P$ to total wire occupancy $W$:

$$\eta = \frac{P}{W}$$

A device sending 8 bytes of I/O in a minimum-size frame achieves $\eta = 8/84 \approx 9.5\%$. An EtherCAT frame aggregating 320 bytes of process data for 20 slaves achieves roughly $320/372 \approx 86\%$.

#### Example: Frame Timing and Efficiency Estimate

The script below computes frame transmission times, worst-case blocking, and a rough EtherCAT cycle estimate. The EtherCAT estimate assumes 20 slaves with 8 bytes of input and 8 bytes of output each (320 bytes total), a per-slave round-trip forwarding delay of 1.0 µs, and ignores cable propagation and master jitter. [Inference] The 1.0 µs value is an illustrative assumption; actual device delays depend on the PHY and slave hardware.

```python
def wire_bytes(frame_bytes):
    """Bytes occupied on the wire: frame + 8 B preamble/SFD + 12 B inter-frame gap."""
    return frame_bytes + 8 + 12

def tx_time_us(frame_bytes, rate_bps):
    return wire_bytes(frame_bytes) * 8 / rate_bps * 1e6

for name, size in (("min", 64), ("max", 1518)):
    for rate in (100e6, 1e9):
        print(f"{name} frame @ {rate / 1e6:>5.0f} Mbit/s : {tx_time_us(size, rate):7.2f} us")

# Worst-case blocking by one max-size frame per store-and-forward hop (100 Mbit/s)
HOPS = 10
print(f"\nBlocking, {HOPS} hops x 1 max frame : {HOPS * tx_time_us(1518, 100e6):8.1f} us")

# Payload efficiency and an illustrative EtherCAT cycle estimate
MIN_WIRE = wire_bytes(64)                               # 84 bytes
# preamble/SFD + Ethernet header + EtherCAT header + datagram header + data + WKC + FCS + IFG
ECAT_WIRE = 8 + 14 + 2 + 10 + 320 + 2 + 4 + 12          # 372 bytes
ecat_cycle = ECAT_WIRE * 8 / 100e6 * 1e6 + 20 * 1.0     # + 20 slaves x 1.0 us (assumed)

rows = [
    ("Efficiency, 8 B in min frame", f"{100 * 8 / MIN_WIRE:5.1f} %"),
    ("Efficiency, EtherCAT 320 B", f"{100 * 320 / ECAT_WIRE:5.1f} %"),
    ("EtherCAT 20-slave cycle (est.)", f"{ecat_cycle:5.1f} us"),
]
print()
for label, value in rows:
    print(f"{label:<32}{value}")
```

**Output**

```text
min frame @   100 Mbit/s :    6.72 us
min frame @  1000 Mbit/s :    0.67 us
max frame @   100 Mbit/s :  123.04 us
max frame @  1000 Mbit/s :   12.30 us

Blocking, 10 hops x 1 max frame :   1230.4 us

Efficiency, 8 B in min frame      9.5 %
Efficiency, EtherCAT 320 B       86.0 %
EtherCAT 20-slave cycle (est.)   49.8 us
```

**Key Points**

- Aggregating many devices into one frame (EtherCAT) or scheduling traffic (IRT, TSN) avoids the large per-frame overhead and blocking delays of naive Ethernet.
- Compared with the 0.697 ms polled-fieldbus estimate for the same 20 slaves at 12 Mbit/s, the Ethernet estimate is more than an order of magnitude shorter. Both are simplified models.

#### Polling Versus Summation Frame

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    participant S3 as Slave 3
    alt Polled fieldbus (PROFIBUS DP style)
        M->>S1: Request (outputs for Slave 1)
        S1-->>M: Response (inputs from Slave 1)
        M->>S2: Request (outputs for Slave 2)
        S2-->>M: Response (inputs from Slave 2)
        M->>S3: Request (outputs for Slave 3)
        S3-->>M: Response (inputs from Slave 3)
    else Summation frame (EtherCAT style)
        M->>S1: One frame carrying all process data
        S1->>S2: Slave 1 reads outputs and inserts inputs on the fly
        S2->>S3: Slave 2 reads outputs and inserts inputs on the fly
        S3-->>S2: Last slave returns the frame
        S2-->>S1: Frame travels back
        S1-->>M: Frame with all inputs arrives at the master
    end
```

#### Physical Layer Evolution

| Technology | Standard | Medium | Reach | Notes |
| --- | --- | --- | --- | --- |
| 10BASE-T / 100BASE-TX | IEEE 802.3 | Twisted pair (Cat5e or better) | 100 m channel | Dominant control-network copper link; M12 D-coded connectors in IP67 devices |
| 1000BASE-T | IEEE 802.3ab | Four-pair twisted pair (M12 X-coded or RJ45) | 100 m | Used for controller backbones and TSN networks |
| 100BASE-FX / 1000BASE-SX/LX | IEEE 802.3 | Fiber | Hundreds of meters to kilometers | Long distance, EMI immunity, galvanic isolation |
| 10BASE-T1S | IEEE 802.3cg | Single pair, short reach, multidrop with PLCA | Short (tens of meters) | Candidate for sensor-level and machine-internal networks |
| 10BASE-T1L (Ethernet-APL) | IEEE 802.3cg | Single twisted pair | Up to 1000 m | 10 Mbit/s full duplex, power over the same pair |
| Power over Ethernet | IEEE 802.3af / at / bt | Standard Ethernet pairs | 100 m | Powers cameras, access points, some I/O |
| Power over Data Lines | IEEE 802.3bu | Single pair | Depends on PHY | Power and data on one pair |

**Ethernet-APL (Advanced Physical Layer)** targets process automation. It is based on 10BASE-T1L, supports trunk lengths up to about 1000 m and spurs up to about 200 m, delivers power over the same pair, and is designed for intrinsic safety in hazardous areas (using the two-wire intrinsically safe Ethernet concept, IEC TS 60079-47, known as 2-WISE). It aims to bring the functions of 4-20 mA/HART and FOUNDATION Fieldbus/PROFIBUS PA instruments onto Ethernet, with protocols such as PROFINET, EtherNet/IP, HART-IP, and OPC UA running over it.

#### Redundancy

| Technology | Standard | Behavior |
| --- | --- | --- |
| RSTP | IEEE 802.1w | General loop prevention; recovery time depends on topology and configuration |
| MRP | IEC 62439-2 | Ring redundancy with a manager; configurable recovery-time profiles (commonly 500, 200, 30, and 10 ms classes) |
| DLR | ODVA | Ring for EtherNet/IP end devices |
| PRP | IEC 62439-3 | Two independent parallel networks, no switch-over time |
| HSR | IEC 62439-3 | Ring-based frame duplication, no switch-over time |
| FRER | IEEE 802.1CB | Frame replication and elimination on TSN networks |

#### Time-Sensitive Networking (TSN)

TSN is a collection of IEEE 802.1 and 802.3 standards that add deterministic services to Ethernet while allowing best-effort traffic to share the same links:

| Standard | Function |
| --- | --- |
| IEEE 802.1AS | Time synchronization (a profile of IEEE 1588 PTP) |
| IEEE 802.1Qbv | Time-aware shaper: scheduled transmission windows |
| IEEE 802.1Qbu / IEEE 802.3br | Frame preemption |
| IEEE 802.1CB | Frame replication and elimination for reliability |
| IEEE 802.1Qci | Per-stream filtering and policing |
| IEEE 802.1Qcc | Stream reservation and configuration |

TSN is a transport foundation rather than an application protocol. Industrial protocols (PROFINET, CC-Link IE TSN, OPC UA PubSub, and others) use it for determinism. Real-world performance depends on end-device and switch support, so verify per product.

#### OPC UA and MQTT Above the Fieldbus Layer

Industrial Ethernet also made it practical to use IT-style information protocols at the plant floor:

- **OPC UA (IEC 62541)** provides a platform-independent, secure (X.509-based) service architecture and information modeling. Companion specifications standardize models for machine types and industries.
- **MQTT** (with the **Sparkplug B** specification for industrial payloads and state management) provides lightweight publish/subscribe transport to brokers and cloud platforms.

These protocols generally sit above, not in place of, real-time control protocols, although OPC UA PubSub over TSN targets cyclic exchange as well.

### Continuity of Application Layers Across Technologies

A recurring pattern is that vendors and standards bodies retained the application model and device description while replacing the lower layers. This reduced re-engineering and protected investments in tools and training.

| Application Concept | Fieldbus Realization | Ethernet Realization |
| --- | --- | --- |
| Modbus data model and PDU | Modbus RTU on RS-232/RS-485 | Modbus TCP (PDU wrapped in MBAP header) |
| CIP object model and EDS | DeviceNet (CAN), ControlNet | EtherNet/IP |
| PROFIBUS profiles and device descriptions | PROFIBUS DP/PA (GSD) | PROFINET IO (GSDML), same application profiles such as PROFIdrive |
| CANopen object dictionary | CANopen over CAN | CANopen-style objects over EtherCAT (CoE) |
| FOUNDATION Fieldbus function blocks | H1 | HSE (High Speed Ethernet, 100 Mbit/s) |
| HART commands | HART over 4-20 mA / WirelessHART | HART-IP over Ethernet, and over Ethernet-APL |

### Functional Safety Evolution

Safety signals (emergency stops, light curtains, safety interlocks) were historically **hardwired** through safety relays or safety PLC I/O. Safety fieldbus and Ethernet protocols use the **black channel** principle defined in IEC 61784-3: the safety layer adds its own sequence numbers, time-outs, addressing, and CRCs on top of an unmodified, non-safe network, so the standard communication channel does not need to be certified.

| Safety Protocol | Carrier / Family |
| --- | --- |
| PROFIsafe | PROFIBUS and PROFINET |
| CIP Safety | DeviceNet and EtherNet/IP |
| Safety over EtherCAT (FSoE) | EtherCAT |
| openSAFETY | Ethernet POWERLINK and others |
| CC-Link IE Safety | CC-Link IE |

Achievable Safety Integrity Level (SIL, per IEC 61508/IEC 62061) or Performance Level (PL, per ISO 13849) depends on the complete safety function (sensors, logic, network, and actuators), not on the protocol alone.

### Wireless Extensions

Wireless links extend both analog and digital architectures where cabling is impractical:

- **WirelessHART (IEC 62591)** and **ISA100.11a (IEC 62734)**: low-power mesh networks for process instrumentation.
- **Wi-Fi (IEEE 802.11)** and **private cellular (4G/5G)**: higher-bandwidth links for mobile equipment, AGVs, and flexible production. Suitability for control depends on latency, coverage, and interference at the site.

### Technology Comparison Matrix

| Attribute | Point-to-Point (4-20 mA, discrete) | Fieldbus | Industrial Ethernet |
| --- | --- | --- | --- |
| Cabling per device | Dedicated pair or more | Shared trunk, short spur | Switched or daisy-chained link |
| Data per device | One value (plus HART if used) | Multiple values, status, diagnostics | Multiple values, rich diagnostics, web services |
| Bandwidth | Not applicable | 31.25 kbit/s to 12 Mbit/s typical | 100 Mbit/s to 1 Gbit/s+ |
| Determinism | Inherent (dedicated path) | Good (polling or scheduled) | Good to excellent with real-time mechanisms or TSN |
| Interoperability | High at signal level | Within family; limited across families | High at network level; protocols still vendor/family specific |
| Topology | Star (home-run) | Bus, tree, ring | Star, line, ring, tree |
| Power over the cable | Loop-powered (2-wire) | Bus-powered (H1, AS-i, DeviceNet) | PoE, PoDL, APL; many field devices use separate power |
| Remote configuration | Limited (HART only) | Yes, with device descriptions | Yes, with device descriptions and IP services |
| IT integration | Requires conversion at the I/O | Requires gateway | Native IP-based |
| Typical weakness | Cost scales with signal count | Fragmentation, low speed | Needs network engineering and security management |
| Typical strength | Simplicity, robustness | Fewer cables, diagnostics | Bandwidth, convergence, tooling |

### Migration Strategies

Complete replacement of installed plant networks is rare. Typical migration approaches are:

1. **Coexistence with gateways:** protocol converters or **proxies** connect legacy fieldbus segments to an Ethernet backbone (for example a PROFINET-to-PROFIBUS proxy, a DeviceNet linking device, or a Modbus RTU-to-Modbus TCP gateway).
2. **Remote I/O replacing marshalling:** Ethernet-connected remote I/O in the field replaces long multicore cables to a central marshalling cabinet, while field devices remain wired with 4-20 mA or discrete signals.
3. **HART data extraction:** HART multiplexers or HART-IP gateways bring the digital data from already-installed instruments to asset-management systems without rewiring.
4. **IO-Link at the sensor level:** an IO-Link master concentrates sensors and actuators on a fieldbus or Ethernet network and exposes parameters and diagnostics.
5. **Ethernet-APL for new instruments:** new process installations can use APL for instrumentation, with 4-20 mA retained where required.
6. **Monitoring-only data paths:** the Monitoring and Optimization concept used in the NAMUR Open Architecture reads data from existing automation without altering the core control path.

```mermaid
flowchart TB
    subgraph NET["Supervisory and Control Layer - Industrial Ethernet"]
        SCADA["SCADA / HMI"]
        PLC["PLC / DCS Controller"]
        SW["Managed Industrial Switch"]
    end
    subgraph GWL["Migration Layer - Gateways and Proxies"]
        G1["PROFINET-to-PROFIBUS Proxy"]
        G2["EtherNet/IP-to-DeviceNet Linking Device"]
        G3["HART Multiplexer / HART-IP Gateway"]
        G4["IO-Link Master"]
    end
    subgraph LEG["Field Layer - Legacy and Sensor Level"]
        PB["PROFIBUS DP / PA Devices"]
        DN["DeviceNet Devices"]
        HT["HART 4-20 mA Instruments"]
        IOL["IO-Link Sensors and Actuators"]
    end
    SCADA --- SW
    PLC --- SW
    SW --- G1
    SW --- G2
    SW --- G3
    SW --- G4
    G1 --- PB
    G2 --- DN
    G3 --- HT
    G4 --- IOL
```

### Engineering Considerations

#### Selecting a Technology

| Requirement | Typical Choice |
| --- | --- |
| Few remote instruments, simple signals, maximum simplicity | 4-20 mA (with HART for configuration) |
| Binary sensors and actuators in a machine | AS-Interface or IO-Link |
| Existing PROFIBUS base, moderate speed | Keep PROFIBUS, add PROFINET proxy or gateway as needed |
| Process instrumentation in hazardous areas, new build | Ethernet-APL, or PROFIBUS PA / FOUNDATION Fieldbus H1 where already standardized |
| High-speed motion with tight synchronization | EtherCAT, PROFINET IRT, SERCOS III, or TSN-based profiles |
| Plant-wide data exchange and analytics | OPC UA, MQTT/Sparkplug over Ethernet |
| Simple supervisory data access | Modbus TCP |

#### Network Design Checklist for Industrial Ethernet

1. **Inventory and requirements:** list devices, protocols, update rates, and criticality.
2. **Topology:** choose star, line, or ring per cell. Limit line-topology depth because each device in a daisy chain adds forwarding delay and a failure dependency.
3. **Segmentation:** separate control, supervisory, safety, and IT traffic with VLANs, and route between zones through firewalls.
4. **Multicast handling:** enable IGMP snooping and a querier for protocols that use multicast I/O (for example EtherNet/IP implicit messaging).
5. **QoS:** map real-time traffic to high-priority queues (802.1p PCP and DSCP). Specific mappings are vendor and protocol dependent.
6. **Redundancy:** select MRP, DLR, RSTP, PRP, or HSR to meet the required recovery time, and validate by pulling cables.
7. **Time synchronization:** deploy PTP (IEEE 1588 or 802.1AS) where timestamped or isochronous operation is needed.
8. **Cabling and EMC:** use industrial-grade cable and connectors, observe bend radius and shielding practices, and separate power and signal routing.
9. **Security:** harden switches, disable unused ports and services, use role-based access, and monitor the network passively where legacy devices are fragile.
10. **Validation:** measure real cycle times and jitter with the actual devices. Documented performance varies by hardware and firmware.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Ignoring termination and spur rules on shared-bus fieldbuses | Intermittent communication errors, reflections |
| Using unmanaged switches for real-time or multicast-heavy networks | Multicast flooding, loss of determinism |
| Oversubscribed uplinks shared with IT traffic | Latency spikes, jitter in control traffic |
| Long daisy chains without redundancy | A single cable or device failure splits the network |
| Mixing device-description or firmware versions without testing | Configuration mismatch, unexpected behavior (behavior varies by vendor) |
| Assuming Ethernet equals real-time | Soft real-time protocols can miss deadlines under load |
| Treating gateways as transparent | Protocol conversion can add latency and may not map all diagnostic data |
| Retaining insecure legacy protocols (for example Modbus) without network controls | Unauthenticated writes are possible, because the base protocol has no authentication |

### Emerging Directions

- **Single-pair Ethernet (SPE)** from sensor to cloud, reducing the number of different physical layers.
- **TSN-based convergence** of controller-to-controller and controller-to-device communication, with OPC UA FX as a vendor-neutral candidate. [Inference] Full multi-vendor interoperability will take time and will vary by product class.
- **Software-defined and virtualized control**, with controllers running in containers or on edge servers, increasing reliance on deterministic network services.
- **Ethernet-APL adoption** in process plants, gradually replacing 4-20 mA/HART and fieldbus H1/PA in new installations. [Inference] Because of the installed base, 4-20 mA is expected to remain in service for many years.
- **Wireless and private 5G** for mobile and retrofit applications, with determinism depending on network configuration.
- **Security by design** (IEC 62443), with authenticated and encrypted industrial protocols (OPC UA security, CIP Security, PROFINET security classes).

**Conclusion**

Industrial communication evolved from one signal per tube or wire pair, to analog loops with digital overlays, to shared-medium fieldbuses, and then to switched Ethernet with deterministic extensions. Each step reduced cabling per signal, increased the information available from field devices, and brought control networks closer to enterprise IT. Fieldbuses delivered digital diagnostics and device descriptions but fragmented into incompatible families. Industrial Ethernet restored a common physical and network foundation and gained determinism through switching, prioritization, scheduling, processing on the fly, and TSN. In practice the technologies coexist, so engineers need to understand all of them and the gateways between them. Careful topology design, correct termination or segmentation, adequate bandwidth, and validation of real timing are required in every generation.

**Related Topics**

- 4-20 mA loop design, calibration, and loop checking
- HART protocol commands and multidrop configuration
- RS-485 physical layer design and Modbus RTU troubleshooting
- PROFIBUS DP and PA installation, termination, and diagnostics
- FOUNDATION Fieldbus H1 segment design, FISCO, and function blocks
- CAN, CANopen, and DeviceNet
- AS-Interface and IO-Link at the sensor level
- IEC 61158 and IEC 61784 communication profile families
- PROFINET IO configuration (RT, IRT, conformance classes)
- EtherNet/IP and CIP object model
- EtherCAT distributed clocks and topology design
- Time-Sensitive Networking configuration and OPC UA FX
- Industrial Ethernet redundancy (MRP, DLR, PRP, HSR, RSTP)
- Ethernet-APL and single-pair Ethernet
- Functional safety over industrial networks (black channel, PROFIsafe, CIP Safety, FSoE)
- Industrial wireless (WirelessHART, ISA100.11a, private 5G)
- Migration planning and gateway selection for brownfield plants
- IEC 62443 security for converged industrial networks