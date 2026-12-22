## Bus Termination, Repeaters, and Segment Design

### Overview

PROFIBUS DP, the decentralized peripheral variant, normally uses an **RS-485** (EIA-485) two-wire differential physical layer. RS-485 is a multi-drop balanced signaling standard in which several transceivers share one twisted pair. Because the pair behaves as a transmission line at PROFIBUS data rates, three design disciplines determine whether a network works reliably:

1. **Bus termination:** matching the line ends so that signal energy is absorbed rather than reflected, and biasing the idle line into a defined state.
2. **Repeaters:** active devices that regenerate the signal and electrically separate segments, so a network can exceed the electrical limits of a single segment.
3. **Segment design:** choosing baud rate, cable lengths, station counts, topology, and repeater placement within the electrical and timing limits.

The same questions apply at every scale: how far, how fast, how many devices, and where the cable ends.

---

### Physical Layer Foundations

#### Cable Type A Characteristics

The PROFIBUS RS-485 specification defines a reference cable, **Type A**, a shielded twisted pair. Cable Type B is an older, lower-grade variant that is obsolete and not recommended for new installations.

| Parameter | Type A value |
| --- | --- |
| Characteristic impedance $Z_0$ | 135 to 165 Ω (measured at 3 to 20 MHz) |
| Capacitance per unit length | ≤ 30 pF/m |
| Loop resistance | ≤ 110 Ω/km |
| Conductor diameter | ≥ 0.64 mm |
| Conductor cross-section | ≥ 0.34 mm² |
| Shielding | Foil plus braid, twisted pair |
| Sheath color (convention) | Violet |
| Conductor colors (convention) | Green = line A, red = line B |

Line A is `RxD/TxD-N` and line B is `RxD/TxD-P`. In the idle state, B is positive with respect to A.

#### Baud Rates and Maximum Segment Length

The maximum length of one segment of Type A cable depends on the baud rate. The bit time is $T_{bit}=1/f_{baud}$.

| Baud rate | Bit time | Max segment length (Type A) |
| --- | --- | --- |
| 9.6 kbit/s | 104.2 µs | 1200 m |
| 19.2 kbit/s | 52.1 µs | 1200 m |
| 45.45 kbit/s | 22.0 µs | 1200 m |
| 93.75 kbit/s | 10.67 µs | 1200 m |
| 187.5 kbit/s | 5.33 µs | 1000 m |
| 500 kbit/s | 2.0 µs | 400 m |
| 1.5 Mbit/s | 666.7 ns | 200 m |
| 3 Mbit/s | 333.3 ns | 100 m |
| 6 Mbit/s | 166.7 ns | 100 m |
| 12 Mbit/s | 83.3 ns | 100 m |

A segment is the continuous cable run between two terminated ends. The lengths above are specification values for Type A cable, and the device and cable vendor documentation may impose stricter limits.

#### Why Length Shrinks as Speed Rises

The limit is not propagation delay alone. Bit-time-normalized delay is

$$N_{bits}=\ell\cdot t_{pd}\cdot f_{baud}$$

where $\ell$ is the cable length and $t_{pd}$ is the propagation delay per meter, typically about 5 ns/m for PE-insulated twisted pair (datasheet-dependent).

- At 93.75 kbit/s over 1200 m: $1200\times5\text{ ns}=6\ \mu s$, which is about 0.56 bit times.
- At 12 Mbit/s over 100 m: $100\times5\text{ ns}=500\text{ ns}$, which is about 6 bit times.

Shorter edges at high speed also make reflections, attenuation, and device capacitance more damaging, so segment length is limited by signal integrity as well as delay.

---

### Bus Termination

#### Why Termination Is Required

A signal edge travelling along a line of impedance $Z_0$ reflects at any impedance discontinuity. The reflection coefficient for a load $Z_L$ is

$$\Gamma=\frac{Z_L-Z_0}{Z_L+Z_0}$$

An open line end ($Z_L\to\infty$) gives $\Gamma\to+1$ and a full-amplitude reflection. This causes ringing, distorted edges, and bit errors, especially at ≥ 1.5 Mbit/s. A termination near $Z_0$ at each end absorbs the energy. Termination in the middle of a run, or at more than two points, loads the line and distorts the signal.

#### Active (Biased) Termination Network

PROFIBUS uses an **active termination**: a 220 Ω resistor between the lines, plus a pull-up and pull-down pair that bias the idle line.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 350" width="460" height="350" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Active RS-485 termination network (svg_diagram)</title>
<rect width="460" height="350" fill="#ffffff" />
<text x="10" y="18" font-size="14" font-weight="bold" fill="#000000">Active RS-485 Termination (svg_diagram)</text>
<text x="210" y="42" text-anchor="middle" fill="#000000">VP +5 V (pin 6)</text>
<line x1="210" y1="48" x2="210" y2="70" stroke="#333333" stroke-width="2" />
<rect x="198" y="70" width="24" height="50" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="236" y="100" fill="#000000">390 Ω</text>
<line x1="210" y1="120" x2="210" y2="140" stroke="#333333" stroke-width="2" />
<circle cx="210" cy="140" r="4" fill="#333333" />
<line x1="210" y1="140" x2="330" y2="140" stroke="#c00000" stroke-width="2" />
<text x="338" y="144" fill="#000000">B RxD/TxD-P (pin 3)</text>
<line x1="210" y1="140" x2="210" y2="160" stroke="#333333" stroke-width="2" />
<rect x="198" y="160" width="24" height="50" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="236" y="190" fill="#000000">220 Ω</text>
<line x1="210" y1="210" x2="210" y2="230" stroke="#333333" stroke-width="2" />
<circle cx="210" cy="230" r="4" fill="#333333" />
<line x1="210" y1="230" x2="330" y2="230" stroke="#2e7d32" stroke-width="2" />
<text x="338" y="234" fill="#000000">A RxD/TxD-N (pin 8)</text>
<line x1="210" y1="230" x2="210" y2="250" stroke="#333333" stroke-width="2" />
<rect x="198" y="250" width="24" height="50" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="236" y="280" fill="#000000">390 Ω</text>
<line x1="210" y1="300" x2="210" y2="320" stroke="#333333" stroke-width="2" />
<text x="210" y="338" text-anchor="middle" fill="#000000">DGND (pin 5)</text>
</svg>

The network has three resistors in series from VP to DGND: 390 Ω to line B, 220 Ω between B and A, and 390 Ω from A to DGND.

**Idle bias voltage** (the 5 V supply divided across the chain):

$$V_{idle}=V_P\cdot\frac{220}{390+220+390}=5\cdot\frac{220}{1000}=1.1\ \text{V}$$

B sits about 1.1 V above A. This exceeds the typical ±200 mV RS-485 receiver threshold, so receivers see a defined logic level when no station transmits. Two terminators in parallel give the same result: $5\cdot110/500=1.1$ V.

**Effective AC termination** at each end, assuming the supply rails are AC-decoupled:

$$R_{T,eff}=220\parallel(390+390)=\frac{220\cdot780}{220+780}\approx171.6\ \Omega$$

With a cable at $Z_0=150\ \Omega$, $\Gamma=(171.6-150)/(171.6+150)\approx0.067$, which is a mild, tolerable mismatch. Two terminated ends in parallel load the driver with about $171.6/2\approx85.8\ \Omega$, comfortably above the standard 54 Ω RS-485 driver test load.

#### Termination Rules

- Terminate **exactly two points per segment**: the two physical ends of the cable run.
- Never terminate a mid-segment station.
- The termination supply (VP, DGND) must be live. The network lives on the terminating device's 5 V supply.
- Both ends of every segment, including segments beyond repeaters, require termination.

#### Connector Pin Assignments

| D-sub 9 pin | Signal | Function |
| --- | --- | --- |
| 1 | Shield | Shield / protective ground |
| 3 | RxD/TxD-P | Line B (red) |
| 4 | CNTR-P | Optional repeater direction control (RTS) |
| 5 | DGND | Data ground |
| 6 | VP | +5 V supply for terminator |
| 8 | RxD/TxD-N | Line A (green) |

Pins 2, 7, and 9 are unused or optional. For M12 B-coded connectors in IP67 field installations, the commonly used assignment is pin 1 VP, pin 2 line A, pin 3 DGND, pin 4 line B, pin 5 shield. Always confirm against the device documentation.

#### Termination Switch Behavior

Standard PROFIBUS connectors carry a termination switch:

- **OFF:** the signal passes through to the outgoing cable port.
- **ON:** the terminator network is inserted and, in most designs, the outgoing cable is disconnected from the station.

The "ON" position makes the connector the last device on the segment. Do not use it for a station in the middle of the cable. Exact switching behavior varies by connector model.

#### The Powered-Termination Problem

Because the terminator draws its 5 V from the device, powering that device down removes the bias and its end termination. The remaining segment may then suffer reflections and floating-line noise.

**Mitigations:**

- Use a **dedicated active terminator** with its own power supply at segment ends.
- Place **repeaters** at segment ends. The repeater powers the termination of each adjacent segment independently of the field devices.
- Do not put a frequently powered-down or removable device at the end of a segment.
- Use bus-through connectors that keep the cable continuous when a device is unplugged.

#### Verifying Termination with a Multimeter

With devices disconnected and the segment cable connected, measure between A and B:

| Condition | Expected A–B resistance |
| --- | --- |
| Both terminators ON, unpowered | About 110 Ω (two 220 Ω in parallel) |
| One terminator ON, unpowered | About 220 Ω |
| No terminator | High resistance (open) |
| Both ON, powered | About 86 Ω (see calculation above) |

If the unpowered measurement returns about 110 Ω, termination resistors are present, but the 5 V supply still needs a separate check. With powered devices, the idle differential voltage should be approximately 1 V with B positive relative to A (an approximate range that varies with supply tolerance and device loading).

---

### Stub (Spur) Lines and Device Loading

A **stub** (spur or drop line) is a branch cable between the trunk and a device. A stub is an unterminated line segment, so it reflects energy and adds capacitance.

Typical guideline behavior:

- **≤ 93.75 kbit/s:** short stubs are tolerated.
- **187.5 kbit/s to 1.5 Mbit/s:** stubs must be very short, with permitted total stub length per segment shrinking from tens of meters to a few meters.
- **≥ 3 Mbit/s:** stubs must not be used. Connect devices directly at the connector on the trunk.

Exact permitted stub lengths differ among guidelines and vendors. Follow the stricter source.

At 3 Mbit/s and above, use connectors with a series inductor on the tap to compensate for the device's input capacitance. These are often called "12 Mbit/s-capable" connectors.

#### Device Capacitance and Loaded Impedance

Each tapped device adds capacitance, which lowers the effective impedance of the line:

$$Z_{loaded}=\frac{Z_0}{\sqrt{1+C_d/C_0}}$$

where $C_d$ is the distributed device capacitance per unit length and $C_0$ is the cable capacitance per unit length. The effective propagation velocity falls by the same factor.

**Example:** assume 32 devices at 3.125 m spacing over 100 m, 15 pF per device (an assumed value), cable $Z_0=150\ \Omega$ and $C_0=28.5$ pF/m.

- $C_d=15/3.125=4.8$ pF/m
- $Z_{loaded}=150/\sqrt{1+4.8/28.5}\approx138.8\ \Omega$
- The reflection at a 171.6 Ω active termination is then $\Gamma\approx0.106$.

Heavily loaded segments produce more reflection, so station density is a design variable and not just a counting limit.

---

### Repeaters

#### Function

An RS-485 repeater is a bidirectional, transparent, active device that sits between two segments. It:

- **Regenerates** signal amplitude and edge shape (it does not eliminate all accumulated timing distortion).
- **Segments** the network, so each side has its own termination and its own 32-station limit.
- **Optionally isolates** the segments galvanically, which breaks ground loops and tolerates ground potential differences between plant areas.
- **Enables topologies** beyond a single line, such as stars and trees, using multi-port repeaters.

#### Repeater Characteristics

- **No bus address.** A repeater is not a PROFIBUS station and does not consume one of the 126 usable addresses (0 to 125).
- **Electrical load.** A repeater counts as one station load on **each** segment it connects, toward the 32-station electrical limit of that segment.
- **Automatic direction control.** There is no explicit direction signal. In the idle state both sides listen. When the repeater detects the start of a frame on one side, it forwards in that direction and blocks the other side until the frame ends.
- **Latency.** Each traversal adds delay. This lengthens the round trip and must be covered by the network's timing parameters.
- **Isolation variants.** Common designs provide isolation between the power supply and each segment (three-way isolation).
- **Terminations.** Repeater ports typically have switchable terminations powered from the repeater supply.

#### Repeater Variants

| Variant | Notes |
| --- | --- |
| 2-port repeater | Extends a line by one segment |
| Multi-port (star) repeater | Creates a tree or star with several full-length segments |
| Diagnostic repeater | Monitors signal quality and can help locate cable faults |
| Field (IP65/IP67) repeater | For installation outside the cabinet |
| Optical link module (OLM) | Converts to fiber; see the fiber-optic section |

#### Placement Rules

- Place a repeater at the **end** of a segment, with the termination of that side switched ON.
- If cable continues beyond the repeater on a side, that side's termination must be OFF, and the repeater tap acts as a stub, which is acceptable only at low baud rates.
- A cascade of repeaters in series is limited. The specification allows up to **9 repeaters** in series between any two stations. Vendor documentation often recommends fewer, such as 3, particularly at 12 Mbit/s, because each repeater adds delay and edge distortion (vendor-dependent).
- Limits apply to the **longest path** through the network, not the total repeater count.

#### Station-Count Arithmetic

The 32-per-segment limit counts every electrical load, including repeaters. A segment that includes two repeaters can hold at most 30 other stations.

The network-wide address limit still applies independently: at most 126 addressable stations (0 to 125) in total, regardless of how many segments.

---

### Segment Design Methodology

#### Design Flow

```mermaid
flowchart TD
    A["Define cycle time and slowest device baud rate"] --> B["Select baud rate"]
    B --> C["Look up max segment length for baud rate"]
    C --> D{"Cable run longer than limit or more than 32 stations?"}
    D -- "No" --> E["Single segment with terminators at both ends"]
    D -- "Yes" --> F["Split into segments and place repeaters at boundaries"]
    F --> G["Count repeaters on longest path"]
    G --> H{"Repeater chain within limit?"}
    H -- "No" --> I["Re-topologize: star repeater, lower baud rate, or fiber"]
    I --> C
    H -- "Yes" --> J["Check stub lengths and device loading"]
    E --> J
    J --> K["Assign terminations with reliable power source"]
    K --> L["Calculate bus parameters: slot time, TTR, HSA"]
    L --> M["Install, verify DC and AC, and document"]
```

#### Example Topology with Two Repeaters

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 260" width="780" height="260" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Segmented PROFIBUS DP network with two repeaters (svg_diagram)</title>
<rect width="780" height="260" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#000000">Segmented RS-485 Network with Two Repeaters (svg_diagram)</text>
<line x1="30" y1="120" x2="270" y2="120" stroke="#333333" stroke-width="3" />
<line x1="320" y1="120" x2="520" y2="120" stroke="#333333" stroke-width="3" />
<line x1="570" y1="120" x2="750" y2="120" stroke="#333333" stroke-width="3" />
<rect x="270" y="98" width="50" height="44" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="295" y="124" text-anchor="middle" fill="#000000">REP 1</text>
<rect x="520" y="98" width="50" height="44" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="545" y="124" text-anchor="middle" fill="#000000">REP 2</text>
<line x1="85" y1="86" x2="85" y2="120" stroke="#333333" stroke-width="2" />
<rect x="55" y="52" width="60" height="34" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="85" y="73" text-anchor="middle" fill="#000000">Master</text>
<line x1="160" y1="86" x2="160" y2="120" stroke="#333333" stroke-width="2" />
<rect x="135" y="52" width="50" height="34" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="160" y="73" text-anchor="middle" fill="#000000">S1</text>
<line x1="225" y1="86" x2="225" y2="120" stroke="#333333" stroke-width="2" />
<rect x="200" y="52" width="50" height="34" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="225" y="73" text-anchor="middle" fill="#000000">S2</text>
<line x1="370" y1="120" x2="370" y2="154" stroke="#333333" stroke-width="2" />
<rect x="345" y="154" width="50" height="34" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="370" y="175" text-anchor="middle" fill="#000000">S3</text>
<line x1="450" y1="120" x2="450" y2="154" stroke="#333333" stroke-width="2" />
<rect x="425" y="154" width="50" height="34" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="450" y="175" text-anchor="middle" fill="#000000">S4</text>
<line x1="630" y1="86" x2="630" y2="120" stroke="#333333" stroke-width="2" />
<rect x="605" y="52" width="50" height="34" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="630" y="73" text-anchor="middle" fill="#000000">S5</text>
<line x1="705" y1="86" x2="705" y2="120" stroke="#333333" stroke-width="2" />
<rect x="680" y="52" width="50" height="34" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="705" y="73" text-anchor="middle" fill="#000000">S6</text>
<rect x="21" y="111" width="18" height="18" fill="#f4b183" stroke="#333333" />
<text x="30" y="124" text-anchor="middle" font-size="11" fill="#000000">T</text>
<rect x="249" y="111" width="18" height="18" fill="#f4b183" stroke="#333333" />
<text x="258" y="124" text-anchor="middle" font-size="11" fill="#000000">T</text>
<rect x="323" y="111" width="18" height="18" fill="#f4b183" stroke="#333333" />
<text x="332" y="124" text-anchor="middle" font-size="11" fill="#000000">T</text>
<rect x="499" y="111" width="18" height="18" fill="#f4b183" stroke="#333333" />
<text x="508" y="124" text-anchor="middle" font-size="11" fill="#000000">T</text>
<rect x="573" y="111" width="18" height="18" fill="#f4b183" stroke="#333333" />
<text x="582" y="124" text-anchor="middle" font-size="11" fill="#000000">T</text>
<rect x="732" y="111" width="18" height="18" fill="#f4b183" stroke="#333333" />
<text x="741" y="124" text-anchor="middle" font-size="11" fill="#000000">T</text>
<text x="150" y="225" text-anchor="middle" fill="#000000">Segment 1</text>
<text x="420" y="225" text-anchor="middle" fill="#000000">Segment 2</text>
<text x="660" y="225" text-anchor="middle" fill="#000000">Segment 3</text>
<text x="390" y="248" text-anchor="middle" font-size="11" fill="#000000">T = active termination (powered) REP = repeater (counts as one load on each adjacent segment)</text>
</svg>

#### Step-by-Step Procedure

1. **Select the baud rate** from the application's cycle-time requirement and the slowest device's supported rate. Lower rates allow longer segments and simpler wiring.
2. **Look up the maximum segment length** for that baud rate and the cable type.
3. **Draw the physical layout** and measure real cable routes, including vertical runs and slack.
4. **Split into segments** where length or station count would be exceeded.
5. **Place repeaters** at segment boundaries, then count repeaters on the longest path.
6. **Check stub lengths** against the baud-rate limit. At ≥ 3 Mbit/s, remove all stubs.
7. **Assign terminations** and decide which device or active terminator powers each.
8. **Verify station arithmetic** per segment, including repeaters, and the 126-address network limit.
9. **Compute bus parameters** (slot time, target rotation time, highest station address). Engineering tools normally compute these from the device description files and the declared repeater count.
10. **Document** cable lengths, connector positions, termination points, and repeater settings.

#### Worked Example

**Requirement:** 1 master and 54 slaves (55 stations) in a linear arrangement over 560 m at 1.5 Mbit/s.

- Maximum segment length at 1.5 Mbit/s is 200 m, so $\lceil560/200\rceil=3$ segments are needed, using 2 repeaters. Each segment is about 187 m.
- Station distribution is 18, 18, and 19 stations across the three segments.
- Electrical loads per segment, including repeaters:
  - Segment 1: 18 + REP 1 = 19
  - Segment 2: REP 1 + 18 + REP 2 = 20
  - Segment 3: REP 2 + 19 = 20
- All three are ≤ 32.
- The longest path has 2 repeaters in series, which is ≤ 9.
- No stubs are used at 1.5 Mbit/s.
- There are six terminated ends: the master end, both sides of REP 1, both sides of REP 2, and the final device. Because the master end and final device terminations depend on those devices staying powered, use dedicated active terminators there if the master or last device can be powered down.

**Output (illustrative timing check):** suppose each repeater traversal adds $4\,T_{bit}$ (an assumed, vendor-dependent figure, labelled [Inference]). A request and its response each pass through 2 repeaters, so there are 4 traversals, giving $16\,T_{bit}\approx10.7\ \mu s$. Cable round trip adds $2\times560\times5\text{ ns}=5.6\ \mu s$. The added latency beyond the slave's own response time is therefore about $16.3\ \mu s$, or about 24 bit times at 1.5 Mbit/s. The slot time must cover this plus the slave's maximum response time and a safety margin.

#### Timing Parameters

The PROFIBUS bus parameters affected by repeaters and cable length are:

- **Slot time ($T_{SL}$):** the time a master waits for a response before retrying. A simplified model is

$$T_{SL}\gtrsim T_{SDR(max)}+2\,T_{TD}+T_{SM}$$

where $T_{SDR(max)}$ is the maximum station delay of responder, $T_{TD}$ is the one-way transmission delay (cable plus repeaters), and $T_{SM}$ is a safety margin.

- **Min/Max station delay of responder ($T_{SDR}$):** bounds on how quickly slaves respond.
- **Target rotation time ($T_{TR}$):** the token-cycle budget.
- **Highest station address (HSA):** the upper limit for master-to-master token passing.

Engineering tools typically derive these automatically from the declared baud rate, the station list, and repeater/optical-module counts. Entering the wrong repeater count is a frequent cause of marginal timing. Exact formulas and any per-repeater delay values are vendor-specific.

---

### Shielding, Grounding, and Routing

- **Shield bonding:** connect the cable shield to protective earth at **both ends** of each segment and at each device connector, using large-area (preferably 360°) contact at the connector housing.
- **Equipotential bonding:** where there are ground potential differences between plant areas, install a parallel bonding conductor with ample cross-section. Do not rely on the shield to carry equalizing currents. Galvanically isolated repeaters are an alternative.
- **Separation:** keep PROFIBUS cable apart from power and motor cables per the installation guideline (see the PI Installation Guideline for PROFIBUS, Order No. 8.022), and cross power cables at right angles where unavoidable.
- **Mechanical care:** respect the minimum bend radius, strain relief, and cable cutting and stripping instructions. Poorly prepared cable ends change local impedance and cause reflections.
- **Cable ends:** keep the unshielded length at the connector as short as possible.

---

### Fiber-Optic Segment Extension

**Optical link modules (OLM)** and fiber-capable repeaters replace long copper runs where there is high EMI, a need for galvanic separation, or distances beyond copper limits.

- Topologies include star, line, and redundant ring.
- Fiber types include plastic fiber (short distances), glass multimode, and glass single-mode (longest reach). Achievable distances are product-dependent.
- Optical modules add conversion delay. Include them in the bus parameter calculation like repeaters.
- Each OLM copper port is its own segment with its own termination rules.

---

### PROFIBUS PA (MBP) Termination and Segments

**PROFIBUS PA** uses **Manchester Bus Powered (MBP)** transmission at 31.25 kbit/s per IEC 61158-2, delivering power and data over the same two wires. It is used in process automation, including hazardous areas. A **segment coupler** or **DP/PA link** joins PA segments to the DP network.

#### Termination

- A **bus terminator** consists of a **100 Ω resistor in series with a 1 µF capacitor** across the two lines.
- Place **one terminator at each end of the trunk**. Many segment couplers include one terminator at the coupler end, so only the far end needs an external terminator.
- Do not terminate at spurs. Extra terminators overload the line and reduce signal amplitude.

#### Segment Design Parameters

| Parameter | Typical value |
| --- | --- |
| Cable Type A impedance | 100 Ω ±20% at 31.25 kHz |
| Max DC loop resistance | 44 Ω/km |
| Max attenuation | 3 dB/km at 39 kHz |
| Max total length (trunk + all spurs) | 1900 m |
| Max devices per segment (non-hazardous) | 32 |
| Max devices (hazardous area, intrinsically safe) | Fewer, limited by supply current budget |

**Spur length limits** (non-hazardous areas) depend on the number of spurs on the segment:

| Devices on segment | Max spur length |
| --- | --- |
| 1 to 12 | 120 m |
| 13 to 14 | 90 m |
| 15 to 18 | 60 m |
| 19 to 24 | 30 m |
| 25 to 32 | 1 m |

In hazardous areas, spur lengths and device counts are further limited by the intrinsic-safety design rules (for example FISCO).

---

### Commissioning, Diagnostics, and Troubleshooting

#### Verification Sequence

1. **Visual and mechanical:** check connector assembly, shield contact, strain relief, and termination switch positions.
2. **Continuity and A/B polarity:** confirm A–A and B–B continuity end to end, no A/B swaps, and no shorts between lines or to shield.
3. **Termination resistance:** compare against the expected values listed earlier.
4. **Idle voltage:** with devices powered, measure about 1 V with B positive relative to A.
5. **Signal quality:** use a bus analyzer or an oscilloscope with a differential probe to check amplitude, edge shape, reflections, and noise.
6. **Telegram statistics:** check retry/repeat counts and station diagnostics under normal operation.

#### Common Faults

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Intermittent station dropouts | Missing, excess, or unpowered termination | Verify exactly two powered terminations per segment |
| Nothing works after one device is switched off | Terminator powered by that device | Use a dedicated active terminator or repeater at the end |
| Errors rise with baud rate | Stubs, excess length, poor connectors | Remove stubs, shorten segments, add repeater |
| Station count seems fine yet communication fails | Repeaters not counted toward the 32-load limit | Recount loads per segment |
| Slow cycle or timeouts after adding repeaters | Bus parameters not updated | Recompute slot time and related parameters |
| Single station unreachable | A/B reversed or defective connector | Check polarity and replace connector |
| Errors correlate with machinery starting | EMC or ground loop | Improve shield bonding, equipotential bonding, routing; isolate with repeater |
| Mixed cable types in one segment | Impedance discontinuity | Use one cable type throughout |

Behavior can vary by device, connector, and repeater model, so consult vendor documentation for the exact symptoms and settings of specific products.

---

### Design Checklist

**Key Points**

- Terminate **only the two ends** of each segment, with a **powered** active termination (220 Ω between lines, 390 Ω pull-up and pull-down).
- Idle bias is about 1.1 V, B positive with respect to A.
- Maximum segment length depends on baud rate, from 1200 m at ≤ 93.75 kbit/s down to 100 m at ≥ 3 Mbit/s.
- At most **32 loads per segment**, with repeaters counting as loads on both adjacent segments. At most **126 addresses** (0 to 125) per network.
- Repeaters regenerate signals, add latency, and have no bus address. Up to 9 may be in series per the specification, with fewer typically recommended.
- Avoid stubs above 1.5 Mbit/s. At ≥ 3 Mbit/s, use no stubs at all.
- Update bus parameters whenever repeaters or optical modules are added.
- Ground shields at both ends and provide equipotential bonding or galvanic isolation where needed.
- Use dedicated terminators or repeaters at segment ends to avoid the powered-termination problem.
- PROFIBUS PA uses a 100 Ω plus 1 µF terminator at each end of the trunk.

**Conclusion**

Reliable PROFIBUS RS-485 networks come from treating the cable as a transmission line. Correct end termination with a live bias supply, segmentation by repeaters when length or load is exceeded, and conservative stub and device-loading rules all keep the signal intact at the receiver. Treat the length and count figures here as specification limits, and apply any stricter vendor requirements.

**Related Topics**

- PROFIBUS cable types, connectors, and installation guidelines (grounding and EMC)
- PROFIBUS bus parameters and timing (slot time, TTR, TSDR, HSA) in detail
- RS-485-IS for hazardous areas
- DP/PA links, segment couplers, and FISCO design
- Fiber-optic PROFIBUS: OLM topologies and redundant rings
- PROFIBUS diagnostics: bus analyzers, signal-quality measurement, and telegram statistics
- Redundancy in PROFIBUS (media and master redundancy)
- RS-485 electrical fundamentals: transmission-line theory and reflections