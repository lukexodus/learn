## RS-485 Grounding and Isolation

RS-485 (TIA/EIA-485-A) uses balanced differential signaling, which rejects noise that appears equally on both conductors. That rejection only works while the voltage on the bus, relative to each receiver's local ground, stays inside the receiver's common-mode input range. Grounding, shielding, and galvanic isolation decide whether it does.

This topic covers four areas:

- How ground potential differences arise and how to budget for them.
- How shield and signal-ground connections create or avoid ground loops.
- How galvanic isolation works and how to specify it.
- How surge and EMC protection coordinate with the grounding scheme.

**Key Points**

- The receiver common-mode range is −7 V to +12 V relative to the receiver's own ground. The sum of the driver's common-mode output, the ground potential difference (GPD), and induced noise must stay inside it.
- Differential signaling does not remove the need for a ground strategy. It only provides a tolerance window.
- Connecting a shield or signal-ground wire at both ends of a long run with no equipotential bonding creates a ground loop, and the GPD drives current through it.
- Galvanic isolation breaks the ground loop, removes the GPD from the receiver's common-mode budget, and protects against fault voltages. It does not replace surge protection, shielding, or a defined reference for the isolated bus.
- An isolated bus domain still needs a deliberate, high-impedance path to earth (a bleed path) so it cannot drift outside the common-mode range.
- Bias resistors (a pull-up and pull-down network that sets a defined idle differential voltage) and termination resistors on an isolated node must reference the isolated ground and supply, not the logic-side ones.
- Values and ratings in this topic are typical. Verify them against transceiver and isolator datasheets, the applicable installation standard, and the protocol specification.

---

### Common-Mode Voltage and Ground Potential Difference

**Common-mode voltage** is the average of the two bus line voltages relative to a reference ground. **Ground potential difference (GPD)** is the voltage between the local grounds of two nodes. A receiver measures the line voltages relative to its own ground, so any GPD adds directly to the common-mode voltage it sees:

$$V_{CM,rx} = V_{OS} + V_{GPD} + V_{n,cm}$$

- $V_{OS}$ is the driver's common-mode (offset) output voltage. The standard limits it to 3 V, and it is typically near $V_{CC}/2$.
- $V_{GPD}$ is the potential of the driver's ground relative to the receiver's ground.
- $V_{n,cm}$ is any additional induced common-mode noise.

The requirement for a classic RS-485 receiver is:

$$-7\ \text{V} \le V_{CM,rx} \le +12\ \text{V}$$

With $V_{OS} \approx 2.5$ V (a 5 V transceiver), which is the exact centre of the range, the tolerable GPD plus noise is approximately:

$$-9.5\ \text{V} \le V_{GPD} + V_{n,cm} \le +9.5\ \text{V}$$

For a 3.3 V transceiver, $V_{OS} \approx 1.65$ V and the window shifts to about −8.65 V to +10.35 V. This is an approximation. Real margins are smaller because $V_{OS}$ varies and noise adds to the GPD. Some transceivers extend the range to ±15 V or beyond. Check the datasheet.

#### Sources of Ground Potential Difference

| Source | Mechanism | Character |
| --- | --- | --- |
| Power-system return currents | Neutral and protective earth (PE) currents flowing through the building ground system between distribution panels | 50/60 Hz AC, volts |
| Leakage from EMI filters and variable-frequency drives (VFDs) | Y-capacitors and motor cable capacitance return current through PE | kHz to MHz, noisy, spiky |
| Different earth electrode systems | Separate buildings with different soil and electrode resistance | DC to low frequency |
| Lightning and surge | Earth potential rise and coupling into long cables | Transients of hundreds of volts to kV |
| Earth-fault currents | Fault current flowing through shared structure | Brief, can be very large |
| DC stray currents | Cathodic protection or DC traction systems | DC offsets of volts |

#### Common-Mode Range Versus Common-Mode Transients

Two different limits apply, and both matter:

- **Common-mode input range** applies to slowly varying or steady voltages (GPD, DC offsets, power-frequency components). Exceeding it can make receivers misread, and sustained excess stresses the input structures.
- **Common-mode transient immunity (CMTI)** applies to fast dV/dt events across an isolation barrier. It is the maximum rate of change between the two sides that an isolator tolerates without corrupting data.

A barrier with capacitance $C_{iso}$ conducts a displacement current during a fast transient:

$$I = C_{iso}\,\frac{dV}{dt}$$

**Example**

A barrier with $C_{iso} = 2$ pF subjected to a 50 kV/µs transient conducts:

$$I = 2\times10^{-12}\ \text{F} \times 5\times10^{10}\ \text{V/s} = 0.1\ \text{A}$$

That is a 100 mA pulse across the barrier, which the isolator's receiver circuit must reject. This is why CMTI is a primary selection parameter near VFDs and fast power switching.

---

### Ground Loops and Shield Currents

A **ground loop** forms when two or more points of a system are connected to ground, and a closed conductive path exists between them. A GPD between those points drives current around the loop. Two coupling mechanisms matter:

1. **Conductive coupling.** The GPD drives current through the shield or signal-ground conductor. The IR drop along that conductor, and the cable's finite transfer impedance, convert part of that current into noise on the signal pair.
2. **Magnetic coupling.** A time-varying magnetic flux $\Phi$ through the loop induces an EMF. For a sinusoidal field of peak flux density $B$ and loop area $A$:

$$V_{ind} = 2\pi f\,B\,A$$

Twisting the pair reduces magnetic pickup on the signal conductors. It does nothing for current flowing in the shield or a separate common wire.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="sans-serif" font-size="13">
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Ground Potential Difference and Shield Loop Current (svg_diagram)</text>
<rect x="60" y="60" width="160" height="100" fill="none" stroke="currentColor" stroke-width="2" />
<text x="140" y="105" text-anchor="middle" fill="currentColor">Node A</text>
<text x="140" y="125" text-anchor="middle" fill="currentColor">(local GND_A)</text>
<rect x="580" y="60" width="160" height="100" fill="none" stroke="currentColor" stroke-width="2" />
<text x="660" y="105" text-anchor="middle" fill="currentColor">Node B</text>
<text x="660" y="125" text-anchor="middle" fill="currentColor">(local GND_B)</text>
<text x="400" y="75" text-anchor="middle" fill="currentColor">Twisted signal pair (A / B)</text>
<line x1="220" y1="85" x2="580" y2="85" stroke="currentColor" stroke-width="2" />
<line x1="220" y1="105" x2="580" y2="105" stroke="currentColor" stroke-width="2" />
<line x1="220" y1="135" x2="580" y2="135" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="400" y="153" text-anchor="middle" fill="currentColor">Shield bonded to chassis at both ends</text>
<line x1="140" y1="160" x2="140" y2="230" stroke="currentColor" stroke-width="2" />
<line x1="660" y1="160" x2="660" y2="230" stroke="currentColor" stroke-width="2" />
<line x1="125" y1="230" x2="155" y2="230" stroke="currentColor" stroke-width="2" />
<line x1="131" y1="236" x2="149" y2="236" stroke="currentColor" stroke-width="2" />
<line x1="137" y1="242" x2="143" y2="242" stroke="currentColor" stroke-width="2" />
<line x1="645" y1="230" x2="675" y2="230" stroke="currentColor" stroke-width="2" />
<line x1="651" y1="236" x2="669" y2="236" stroke="currentColor" stroke-width="2" />
<line x1="657" y1="242" x2="663" y2="242" stroke="currentColor" stroke-width="2" />
<text x="122" y="262" text-anchor="end" fill="currentColor">Earth A</text>
<text x="678" y="262" text-anchor="start" fill="currentColor">Earth B</text>
<line x1="140" y1="242" x2="140" y2="285" stroke="currentColor" stroke-width="2" />
<line x1="140" y1="285" x2="382" y2="285" stroke="currentColor" stroke-width="2" />
<circle cx="400" cy="285" r="18" fill="none" stroke="currentColor" stroke-width="2" />
<text x="400" y="290" text-anchor="middle" fill="currentColor">~</text>
<line x1="418" y1="285" x2="660" y2="285" stroke="currentColor" stroke-width="2" />
<line x1="660" y1="242" x2="660" y2="285" stroke="currentColor" stroke-width="2" />
<text x="400" y="322" text-anchor="middle" fill="currentColor">V_GPD (voltage between earth points A and B)</text>
<text x="400" y="200" text-anchor="middle" fill="currentColor">I_loop circulates: shield, Node B, earth path, Node A</text>
</svg>

**Example**

The script below checks the common-mode headroom for several GPD values. It then compares loop current for three grounding schemes over a 200 m run with 15 Ω/km shield resistance, 0.5 Ω bonding resistance per end, and a 3.0 V RMS, 60 Hz GPD. The GPD source is treated as ideal, so real currents are lower. It is illustrative, not a prediction.

```python
import math

def cm_headroom(v_gpd, v_os=2.5, cm_min=-7.0, cm_max=12.0):
    lo = v_os - v_gpd
    hi = v_os + v_gpd
    margin = min(cm_max - hi, lo - cm_min)
    return lo, hi, margin, (lo >= cm_min and hi <= cm_max)

print("Common-mode headroom (driver Vos = 2.5 V, range -7 V to +12 V)")
for g in (3.0, 6.0, 9.0, 12.0):
    lo, hi, m, ok = cm_headroom(g)
    status = "OK" if ok else "FAIL"
    print(f"GPD +/-{g:4.1f} V | Vcm at Rx {lo:+5.1f} V .. {hi:+5.1f} V | margin {m:+5.1f} V | {status}")

def loop_z(r_series, c_series=None, f=60.0):
    if c_series is None:
        return r_series
    xc = 1.0 / (2 * math.pi * f * c_series)
    return math.hypot(r_series, xc)

v_gpd = 3.0
r_shield = 15.0 * 0.200  # 15 ohm/km over 200 m = 3.0 ohm
cases = [
    ("Shield bonded at both ends",         loop_z(r_shield + 2 * 0.5)),
    ("Common wire, 100 ohm at each node",  loop_z(r_shield + 2 * 100.0)),
    ("Hybrid shield, 10 nF at one end",    loop_z(r_shield + 2 * 0.5, 10e-9)),
]
print()
print("Ground-loop current for 3.0 V RMS at 60 Hz over 200 m")
for name, z in cases:
    print(f"{name:<38} | |Z_loop| = {z:>10.1f} ohm | I = {v_gpd / z * 1e3:>9.4f} mA")
```

**Output**

```text
Common-mode headroom (driver Vos = 2.5 V, range -7 V to +12 V)
GPD +/- 3.0 V | Vcm at Rx  -0.5 V ..  +5.5 V | margin  +6.5 V | OK
GPD +/- 6.0 V | Vcm at Rx  -3.5 V ..  +8.5 V | margin  +3.5 V | OK
GPD +/- 9.0 V | Vcm at Rx  -6.5 V .. +11.5 V | margin  +0.5 V | OK
GPD +/-12.0 V | Vcm at Rx  -9.5 V .. +14.5 V | margin  -2.5 V | FAIL

Ground-loop current for 3.0 V RMS at 60 Hz over 200 m
Shield bonded at both ends               | |Z_loop| =        4.0 ohm | I =  750.0000 mA
Common wire, 100 ohm at each node        | |Z_loop| =      203.0 ohm | I =   14.7783 mA
Hybrid shield, 10 nF at one end          | |Z_loop| =   265258.2 ohm | I =    0.0113 mA
```

The shield bonded at both ends is the worst case, because the loop impedance is only a few ohms. A 100 Ω series resistor in a common wire limits the current by roughly 50 times. A capacitor at one shield end reduces the power-frequency loop current by several orders of magnitude, while still presenting a low impedance at high frequency.

---

### Grounding Strategies

#### Reference Conductor and Shield Options

| Strategy | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Two-wire, no common reference | Twisted pair only. Each node's ground floats relative to the others. | No ground loop through a signal conductor. | Common-mode range can be exceeded when the GPD is large. Common-mode voltage can drift if no node defines a reference. |
| Three-wire with common (signal ground) conductor | A third conductor connects node grounds, often through about 100 Ω in series at each node (value is design-dependent). | Holds all nodes to a similar reference, reducing common-mode voltage. | Carries GPD-driven current. The series resistor reduces current but also reduces the clamping effect. |
| Shield at one end only | Shield bonded to PE or chassis at a single point. | No low-frequency loop current. | The unbonded end can act as an antenna at high frequency, and lower shielding effectiveness at RF. |
| Shield at both ends | Shield bonded at every node, usually with large-area contacts. | Best high-frequency shielding. | Large loop current if the GPD is not controlled. Safe only with good equipotential bonding. |
| Hybrid (capacitive) shield | One end bonded directly. The other end connects through a capacitor, commonly 10 nF to 100 nF with a voltage rating suited to the expected transients. | Blocks low-frequency loop current while giving RF termination. | An extra component. The capacitor value and rating are design choices. |
| Isolated bus with defined bleed path | Each node isolated, with a high-resistance path from the isolated ground to earth. | Eliminates GPD from the common-mode budget. | Isolation cost, extra power, and the need for a deliberate bleed path. |

The capacitor impedance at high frequency is:

$$Z_C = \frac{1}{2\pi f C}$$

A 10 nF capacitor presents about 265 kΩ at 60 Hz and about 1.6 Ω at 10 MHz. That is why it can block power-frequency current yet still terminate RF.

#### Shield Termination Practice

- Terminate the shield with a **360° contact** to the connector shell or a cable clamp. A "pigtail" (a wire from the shield to a terminal) adds inductance.
- As a rule of thumb, wire inductance is roughly 1 nH per mm. A 5 cm pigtail is about 50 nH, which has an impedance at 100 MHz of:

$$X_L = 2\pi f L = 2\pi \times 10^{8} \times 50\times10^{-9} \approx 31.4\ \Omega$$

That impedance largely defeats the shield at high frequency.

- Never use the shield as the signal common conductor. Shield current and signal-return current should not share a conductor.
- Maintain shield continuity through connectors, terminal blocks, and junction boxes.
- Route RS-485 cable away from power cables and VFD motor cables, and cross them at 90° where unavoidable.

#### Equipotential Bonding

The best way to reduce GPD is to lower the impedance between the grounds of the connected equipment:

- Run a **bonding conductor** (or use a cable tray or structure) in parallel with the signal cable, so it carries most of the ground current instead of the shield.
- Bond equipment frames and enclosures to a common grounding system. IEC 61000-5-2 gives EMC-oriented guidance on earthing and cabling.
- Bonding is effective at low frequency and for power-frequency currents. At high frequency, conductor inductance limits it, so shielding and isolation are still needed.

#### Protocol-Specific Shield Conventions

| Protocol | Typical shield practice | Note |
| --- | --- | --- |
| PROFIBUS DP | Shield connected to PE at each station through a large-area contact, with equipotential bonding along the route | Follow the PROFIBUS installation guideline |
| BACnet MS/TP | Shield connected to earth at a single point | [Inference] Verify against the edition of the BACnet standard in use |
| Modbus over serial line | Optional third conductor (Common) with shield and common handling described in the implementation guide | Verify against the current Modbus serial line guide |

---

### Galvanic Isolation

**Galvanic isolation** separates two circuits so that no direct conductive path exists between them. Signals and power cross the barrier by non-conductive means (light, electric field, or magnetic field). An isolated RS-485 node has two domains:

- The **logic domain** (VCC1, GND1) connects to the microcontroller or UART.
- The **bus domain** (VCC2, GND2) connects to the transceiver and the cable.

#### What Isolation Does and Does Not Do

| Isolation does | Isolation does not |
| --- | --- |
| Break ground loops through the node | Remove the need for shielding and good cable practice |
| Remove the GPD from the receiver's common-mode budget (up to the barrier rating) | Provide surge protection for the bus pins by itself |
| Protect the logic side from fault voltages on the bus | Define a reference for the isolated bus domain |
| Raise the CMTI so VFD and switching transients are rejected | Make the whole product safe, since enclosure, PCB creepage, and other standards still apply |

#### Barrier Technologies

| Technology | Mechanism | Typical CMTI (device-dependent) | Notes |
| --- | --- | --- | --- |
| Optocoupler | LED and photodetector across an insulating gap | Tens of kV/µs for high-CMR parts | LED aging and higher power. Data rate varies widely with part. |
| Capacitive | Differential capacitive coupling across a silicon dioxide or polymer barrier | Commonly 50 to 150 kV/µs | Low power and high speed. Long insulation lifetime. |
| Magnetic (transformer) | Chip-scale or discrete transformers | Commonly 25 to 100 kV/µs or higher | Some families integrate an isolated DC-DC. Check the magnetic field immunity specification. |

#### Isolated Power

The bus-domain transceiver needs a supply that is itself isolated from the logic-domain supply. Options include:

- A discrete **isolated DC-DC converter** module (fly-back or push-pull topology).
- An **integrated isolated transceiver** with on-chip isolated power (examples include families such as ADI ADM2587E and TI ISOW1412, so verify current parts).
- A **signal-only isolated transceiver** powered from a supply that is already isolated or that lives on the field side (for example a 24 V field supply).

Isolated DC-DC converters add switching noise (typically 100 kHz to a few MHz) and inter-winding capacitance across the barrier. Both can degrade EMC performance, so the design needs filtering and layout care.

#### Key Isolation Ratings

| Parameter | Meaning |
| --- | --- |
| Isolation withstand voltage ($V_{ISO}$) | Test voltage the barrier survives for a stated time, for example 2.5 kVrms or 5 kVrms for one minute (UL 1577-style rating) |
| Working voltage ($V_{IORM}$) | Maximum continuous repetitive peak voltage across the barrier |
| Surge voltage ($V_{IOSM}$) | Maximum surge the barrier withstands (for example a 6 kV to 10 kV class) |
| CMTI | Maximum common-mode dV/dt rejected without data corruption, in kV/µs |
| Creepage and clearance | Surface and air distance between domains (wide-body SOIC-16 packages commonly provide about 8 mm, narrow-body about 4 mm) |
| Basic versus reinforced isolation | Reinforced provides roughly double the protection and is used where users or mains-referenced circuits are involved |

Relevant standards include UL 1577, IEC 60747-17 (the successor to DIN VDE V 0884-11), IEC 61010-1, IEC 62368-1, and IEC 60601-1 for medical products. Which one applies depends on the product and market.

A peak working voltage is derived from an RMS value as:

$$V_{peak} = \sqrt{2}\,V_{rms}$$

For a 230 V RMS circuit, $V_{peak} \approx 325$ V. The isolator's $V_{IORM}$ must be above the maximum working voltage after applying the standard's derating rules.

#### Choosing an Isolation Level

[Inference] The following mapping is typical practice, not a normative requirement.

| Scenario | Typical approach |
| --- | --- |
| Nodes in one cabinet sharing a 0 V reference, short run | Non-isolated transceivers with ESD protection |
| Separate cabinets in one building with common power distribution | Isolated transceiver (about 2.5 kVrms class) and a hybrid shield scheme |
| Different buildings or different supply systems | Isolated transceivers, full surge protection, or fiber-optic links between buildings |
| Connection to mains-referenced equipment or user-accessible circuits | Reinforced isolation (about 5 kVrms class) per the applicable product safety standard |

#### Isolator Default States

Digital isolators define an output state when the input side is unpowered. This matters for fail-safe behavior:

- Choose an isolator with a **default low** output on the channel that drives the driver-enable (DE) pin, so the driver stays off if the logic side loses power.
- Choose a **default high** output on the transmit data (TXD) channel, so the idle line stays in the mark state.

---

### Isolated Node Reference Design

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 370" width="900" height="370" font-family="sans-serif" font-size="13">
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Isolated RS-485 Node: Signal, Power, and Ground Domains (svg_diagram)</text>
<rect x="20" y="45" width="300" height="270" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<rect x="500" y="45" width="380" height="270" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="170" y="65" text-anchor="middle" fill="currentColor">Logic domain (VCC1 / GND1)</text>
<text x="690" y="65" text-anchor="middle" fill="currentColor">Bus domain (VCC2 / GND2, isolated)</text>
<text x="410" y="65" text-anchor="middle" fill="currentColor">Isolation barrier</text>
<rect x="40" y="90" width="120" height="110" fill="none" stroke="currentColor" stroke-width="2" />
<text x="100" y="140" text-anchor="middle" fill="currentColor">MCU</text>
<text x="100" y="160" text-anchor="middle" fill="currentColor">UART</text>
<text x="250" y="105" text-anchor="middle" fill="currentColor">TXD</text>
<line x1="160" y1="110" x2="340" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#arrow2)" />
<text x="250" y="140" text-anchor="middle" fill="currentColor">DE / RE</text>
<line x1="160" y1="145" x2="340" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arrow2)" />
<text x="250" y="175" text-anchor="middle" fill="currentColor">RXD</text>
<line x1="340" y1="180" x2="160" y2="180" stroke="currentColor" stroke-width="2" marker-end="url(#arrow2)" />
<rect x="340" y="90" width="140" height="110" fill="none" stroke="currentColor" stroke-width="2" />
<text x="410" y="140" text-anchor="middle" fill="currentColor">Digital isolator</text>
<text x="410" y="160" text-anchor="middle" fill="currentColor">(signal path)</text>
<line x1="480" y1="110" x2="520" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="480" y1="145" x2="520" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="520" y1="180" x2="480" y2="180" stroke="currentColor" stroke-width="2" marker-end="url(#arrow2)" />
<rect x="520" y="90" width="110" height="110" fill="none" stroke="currentColor" stroke-width="2" />
<text x="575" y="140" text-anchor="middle" fill="currentColor">RS-485</text>
<text x="575" y="160" text-anchor="middle" fill="currentColor">transceiver</text>
<line x1="630" y1="145" x2="660" y2="145" stroke="currentColor" stroke-width="2" />
<rect x="660" y="90" width="110" height="110" fill="none" stroke="currentColor" stroke-width="2" />
<text x="715" y="130" text-anchor="middle" fill="currentColor">TVS + bias</text>
<text x="715" y="150" text-anchor="middle" fill="currentColor">+ termination</text>
<text x="715" y="170" text-anchor="middle" fill="currentColor">(ref. GND2)</text>
<line x1="770" y1="145" x2="790" y2="145" stroke="currentColor" stroke-width="2" />
<rect x="790" y="90" width="75" height="110" fill="none" stroke="currentColor" stroke-width="2" />
<text x="827" y="135" text-anchor="middle" fill="currentColor">A / B</text>
<text x="827" y="155" text-anchor="middle" fill="currentColor">SHLD</text>
<rect x="40" y="232" width="120" height="55" fill="none" stroke="currentColor" stroke-width="2" />
<text x="100" y="264" text-anchor="middle" fill="currentColor">VCC1 supply</text>
<line x1="160" y1="260" x2="340" y2="260" stroke="currentColor" stroke-width="2" marker-end="url(#arrow2)" />
<rect x="340" y="232" width="140" height="55" fill="none" stroke="currentColor" stroke-width="2" />
<text x="410" y="256" text-anchor="middle" fill="currentColor">Isolated DC-DC</text>
<text x="410" y="274" text-anchor="middle" fill="currentColor">(power path)</text>
<line x1="480" y1="260" x2="520" y2="260" stroke="currentColor" stroke-width="2" marker-end="url(#arrow2)" />
<rect x="520" y="232" width="110" height="55" fill="none" stroke="currentColor" stroke-width="2" />
<text x="575" y="264" text-anchor="middle" fill="currentColor">VCC2 (isolated)</text>
<line x1="575" y1="232" x2="575" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="40" y1="305" x2="405" y2="305" stroke="currentColor" stroke-width="2" />
<line x1="405" y1="294" x2="405" y2="316" stroke="currentColor" stroke-width="2" />
<line x1="415" y1="294" x2="415" y2="316" stroke="currentColor" stroke-width="2" />
<line x1="415" y1="305" x2="860" y2="305" stroke="currentColor" stroke-width="2" />
<text x="45" y="299" fill="currentColor">GND1</text>
<text x="525" y="299" fill="currentColor">GND2</text>
<text x="410" y="337" text-anchor="middle" fill="currentColor">Y capacitor between GND1 and GND2 (about 1 to 4.7 nF, 2 kV or higher rating)</text>
<line x1="827" y1="200" x2="827" y2="250" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<line x1="812" y1="250" x2="842" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="818" y1="256" x2="836" y2="256" stroke="currentColor" stroke-width="2" />
<line x1="824" y1="262" x2="830" y2="262" stroke="currentColor" stroke-width="2" />
<text x="827" y="282" text-anchor="middle" fill="currentColor">Shield to PE</text>
<text x="450" y="358" text-anchor="middle" fill="currentColor">The GND2 bleed path to PE and the shield scheme are design choices (see text)</text>
</svg>

#### Design Rules for the Bus Domain

1. **Reference bias and termination to GND2 and VCC2.** The bias pull-up goes to VCC2 and the pull-down to GND2. This keeps the idle differential voltage defined relative to the transceiver that sees it. Termination resistors (matched to the cable's characteristic impedance, typically 120 Ω, at the two physical ends of the trunk) are placed on the bus side of the barrier.
2. **Place TVS devices on the bus side.** Line-to-line protection protects against differential transients. Line-to-GND2 (and, in surge-prone installations, an additional path to PE) protects against common-mode transients.
3. **Provide a bleed path for GND2.** A fully floating bus domain can drift through leakage or static accumulation. A common solution connects GND2 (at one node, typically the master) to PE through a high-value resistor, often in parallel with a capacitor. The values are design-dependent. [Inference] Values of around 1 MΩ in parallel with a few nF are a common starting point, which should be validated against the application.
4. **Never connect GND1 to GND2** outside the Y capacitor. A direct connection defeats isolation.
5. **Do not connect the shield to GND1.** Shield-to-PE or shield-to-GND2 is the normal choice, depending on the scheme.
6. **Keep the barrier gap clean in layout.** No copper, silkscreen, or traces should cross under the isolator beyond the manufacturer's keep-out.

#### Mixed Topologies

- A bus can mix isolated and non-isolated nodes. The non-isolated nodes' grounds then participate in the common-mode reference, so apply the GPD calculation to those nodes.
- To extend a bus beyond the node limit or to cross a potential boundary, use an **isolated repeater** or an **isolated converter**. This creates separately terminated, separately referenced segments.
- For links between buildings or across very high-noise areas, **fiber-optic RS-485 converters** remove the metallic path entirely.

---

### Surge, ESD, and EMC Protection Coordination

Isolation and grounding interact with the protection circuit. A transient must be diverted to PE or chassis without passing through the logic ground. The protection is arranged in stages:

```mermaid
flowchart LR
    BUS["Bus connector A, B, shield"] --> GDT["Gas discharge tube, line to PE"]
    GDT --> RS["Series resistor, PTC, or inductor"]
    RS --> TVS["Low-capacitance TVS array, line to line and line to GND2"]
    TVS --> XCVR["Isolated RS-485 transceiver"]
    BUS -. "shield" .-> PE["PE or chassis ground"]
    GDT -. "surge current return" .-> PE
    TVS -. "return" .-> GND2["GND2 bus-side ground"]
```

- The **gas discharge tube (GDT)** handles large surge energy and sits at the entry point. It is slow to respond, so it is not enough alone.
- A **series element** (resistor, PTC, or inductor) limits current into the following stage and helps coordinate the stages.
- The **TVS array** clamps the fast residual transient. For RS-485 it must conduct outside the transceiver's common-mode range, which is why asymmetric devices such as the SM712 (standoff voltages of about +12 V and −7 V) are common. Choose low-capacitance parts so the bus edges are not degraded.
- Surge return currents should flow to **PE or chassis**, with short, low-inductance connections, not through the logic ground.

#### Typical Immunity Tests

| Phenomenon | Standard | Typical industrial test level for signal ports (verify edition and product standard) |
| --- | --- | --- |
| Electrostatic discharge | IEC 61000-4-2 | ±4 kV contact, ±8 kV air |
| Electrical fast transient (burst) | IEC 61000-4-4 | ±1 kV on signal lines |
| Surge | IEC 61000-4-5 | ±1 kV line-to-ground on longer signal lines |
| Conducted RF disturbances | IEC 61000-4-6 | 10 V (industrial level) |

Many fault-protected transceivers specify ±15 kV ESD (human-body model) on the bus pins, and some tolerate continuous bus-pin overvoltages of ±40 V or more. These ratings apply to the device pins only. System-level surge protection is still needed to meet system-level immunity tests.

---

### Installation and Verification

#### Decision Workflow

```mermaid
flowchart TD
    A["Start: define bus segment, nodes, cabling route"] --> B{"Do all nodes share one equipotential ground, same cabinet or bonded structure?"}
    B -- "Yes, short run" --> C["Non-isolated transceivers may suffice; use ESD protection and the shield scheme required by the protocol"]
    B -- "No or unknown" --> D["Measure ground potential difference, AC and DC, between node grounds"]
    D --> E{"GPD plus noise within roughly plus or minus 7 V, no surge exposure?"}
    E -- "No" --> F["Use isolated transceivers at every node, add surge protection, consider fiber between buildings"]
    E -- "Yes" --> G{"Does the cable leave the building or cross areas with a different supply?"}
    G -- "Yes" --> F
    G -- "No" --> H["Isolated transceivers recommended; non-isolated with common wire via 100 ohm series resistor is acceptable"]
    F --> I["Choose the shield scheme, hybrid capacitive or per protocol, and define one bleed path to PE"]
    H --> I
    C --> J["Verify idle voltage, shield current, GPD, and common-mode noise on a scope"]
    I --> J
```

#### Measurements

- **Ground potential difference.** With the bus cable disconnected from at least one end, measure AC and DC voltage between the local grounds of the two nodes using a true-RMS meter and a scope. Measure under typical and worst-case load (motors and VFDs running).
- **Shield current.** Use a clamp meter around the shield to measure current. A shield carrying large current indicates a ground loop.
- **Common-mode on the bus.** Measure each line relative to the local ground with a scope. The common-mode voltage must stay within the receiver range.
- **Isolation resistance.** Measure with an insulation tester only when the manufacturer's guidance allows it. Do not apply a high-voltage test across TVS devices or through the transceiver. Remove or disconnect them as the design requires.
- **Idle voltage.** Confirm the bias network still sets the designed idle differential after the isolation and protection stages are fitted.

Work on mains-connected or high-GPD systems should be done only by qualified personnel using appropriate safety procedures.

#### Symptom Guide

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Errors begin when a motor or VFD starts | Common-mode transient above CMTI or common-mode range | Scope the common-mode noise. Use an isolator with higher CMTI. Improve bonding. |
| Port damaged after a storm or fault | Inadequate surge protection or very large GPD | Protection chain, PE bonding, isolation rating |
| Errors only when shield is bonded at both ends | Shield loop current coupling noise into the pair | Clamp meter on shield. Use a hybrid shield or add bonding. |
| Errors disappear when the shield is lifted at one end | GPD-driven loop current | Confirm with the GPD measurement, then adopt a proper scheme |
| Shield or cable runs warm | Large loop current | Equipotential bonding, isolation |
| Works on the bench, fails in the field | Floating isolated bus drifting, or no bleed path | Measure the DC common-mode voltage of the bus relative to GND2. Add a bleed path. |
| Errors increase when another node is powered | That node adds a ground path to the bus | Check which nodes share ground and consider isolating them |
| Emissions test failure | DC-DC switching noise, missing Y capacitor, cable acting as an antenna | Add or adjust the Y capacitor, ferrites, and shield termination |

---

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Connecting GND1 to GND2 across the barrier | Isolation defeated | Keep the domains separate, joined only by the Y capacitor |
| Using the shield as the signal common | Noise current flows in the signal reference | Use a separate common conductor or rely on isolation |
| Long pigtail shield connection | High-frequency shielding lost | Use a 360° clamp or connector shell termination |
| Grounding the shield at both ends with no bonding | Large loop current | Add equipotential bonding or use a hybrid scheme |
| Floating isolated bus with no bleed path | Common-mode drift and unpredictable behavior | Add a high-resistance path to PE at one point |
| Referencing bias or termination to the logic-side supply | Wrong idle voltage, isolation defeated | Reference them to VCC2 and GND2 |
| Ignoring CMTI near VFDs | Random corrupted frames | Choose an isolator with sufficient CMTI |
| Relying on isolation alone for surge protection | Isolator or transceiver destroyed by transients | Add a coordinated GDT, series element, and TVS chain |
| Hi-pot testing through TVS devices | Test fails or parts damaged | Follow manufacturer guidance and remove or disconnect devices as needed |
| Assuming a component's isolation rating makes the product safe | Non-compliant product | Check creepage, clearance, and the applicable product standard |

---

**Conclusion**

Reliable RS-485 grounding starts by measuring or estimating the ground potential difference and budgeting it against the receiver's common-mode range. Shield and signal-ground connections must then be chosen to avoid ground loops while retaining high-frequency shielding. Hybrid shield schemes, equipotential bonding, and galvanic isolation are the main tools. An isolated node needs correctly rated barriers, isolated power, bias and termination referenced to the isolated domain, a bleed path to earth, and a coordinated surge protection chain returning to PE. The numerical limits given here are typical, so confirm them against the transceiver and isolator datasheets, the protocol installation guideline, and the applicable safety and EMC standards.

**Related Topics**

- RS-485 termination, biasing, and fail-safe design
- Transmission line theory and reflection analysis
- RS-485 transceiver selection: slew rate, unit load, common-mode range, and fault protection
- Digital isolator and isolated DC-DC converter design
- Surge, ESD, and EMC protection design for industrial ports
- Shielded cable selection and installation practice
- Equipotential bonding and earthing systems (IEC 61000-5-2)
- Common-mode chokes and ferrite filtering
- PROFIBUS DP, BACnet MS/TP, and Modbus RTU installation guidelines
- Fiber-optic serial converters and isolated repeaters
- Product safety standards for isolation (IEC 61010-1, IEC 62368-1, IEC 60601-1)