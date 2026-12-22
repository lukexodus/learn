## RS-485 Physical Layer, Connectors, and Cabling

PROFIBUS DP (Decentralized Periphery) is a cyclic master/slave fieldbus protocol. Its most widely deployed physical medium is a shielded, twisted-pair copper cable carrying differential signals according to the TIA/EIA-485 (RS-485) electrical standard, profiled by IEC 61158 Type 3 for the specific cable, connector, termination, and timing requirements of PROFIBUS. This reference covers the electrical layer, the termination and biasing network, the cable specification, the connector pinouts and designs, topology rules, installation practice, and diagnostics.

**Note:** Limits and behavior below reflect the PROFIBUS specification and common manufacturer guidance. Actual limits may vary by device vendor, firmware, and cable datasheet, so always verify against the device documentation.

### Standards and Specification Context

| Item | Reference |
| --- | --- |
| Physical layer (wire-based RS-485) | IEC 61158-2, Type 3 |
| Communication profile family | IEC 61784-1, CPF 3 |
| Installation profiles | IEC 61784-5-3 |
| Generic cabling in industrial premises | IEC 61918 |
| Electrical interface basis | TIA/EIA-485-A (balanced multipoint) |
| 9-pin D-sub connector | IEC 60807-3 / DIN 41652 family |
| M12 B-coded connector | IEC 61076-2-101 |
| PNO guidelines | PROFIBUS Installation Guideline for Cabling and Assembly (Order No. 8.022); PROFIBUS Interconnection Technology (Order No. 2.142). Verify current versions. |

### RS-485 Electrical Characteristics

#### Differential Signaling and Receiver Thresholds

RS-485 transmits each bit as a voltage difference between two conductors, so interference that couples equally onto both wires (common-mode noise) is rejected by the receiver.

| Parameter | Typical RS-485 value |
| --- | --- |
| Signaling | Balanced differential, half-duplex, multipoint |
| Driver differential output | ≥ 1.5 V into a 54 Ω load |
| Receiver sensitivity | ±200 mV differential |
| Common-mode range | −7 V to +12 V |
| Receiver load | 1 unit load = 12 kΩ; up to 32 unit loads per segment |
| Encoding | NRZ (Non-Return-to-Zero) |

**Key Points**

- The receiver output depends on the polarity of $V_B - V_A$, not on absolute voltage.
- Only one driver may be active at a time. The master and slaves release the bus (high-impedance driver state) when not transmitting.
- A common-mode voltage beyond −7 V to +12 V (for example, from ground potential differences between cabinets) can cause errors or damage non-isolated transceivers. Galvanic isolation and equipotential bonding address this.

#### A/B Line Naming

PROFIBUS defines the two signal conductors as follows:

| Line | Colour | Signal | D-sub pin |
| --- | --- | --- | --- |
| B line | Red | RxD/TxD-P | 3 |
| A line | Green | RxD/TxD-N | 8 |

**Key Points**

- Logic 1 (idle/mark) corresponds to $V_B > V_A$.
- "A" and "B" labels differ between RS-485 vendors and protocols (some products mark the non-inverting line "A" and others "B"). Always follow the PROFIBUS convention above, not the printed labels on generic RS-485 equipment.

#### Character Framing and Bus Idle

Each PROFIBUS character uses an 11-bit UART frame: 1 start bit (logic 0), 8 data bits, 1 even-parity bit, and 1 stop bit (logic 1). A frame is preceded by an idle period of at least 33 bit times (the synchronization time, $T_{SYN}$).

The bit time is the reciprocal of the baud rate:

$$T_{bit} = \frac{1}{f_{baud}}$$

Between transmissions, no driver is active. The bus is held at the idle level (logic 1) by the termination bias network described below.

### Data Rates, Segment Length, and Station Limits

One baud rate applies to the entire network. The master sets it, and most DP slaves detect it automatically.

| Baud rate | Bit time $T_{bit}$ | Max. segment length (Type A) |
| --- | --- | --- |
| 9.6 kbit/s | 104.17 µs | 1200 m |
| 19.2 kbit/s | 52.08 µs | 1200 m |
| 45.45 kbit/s | 22.0 µs | 1200 m |
| 93.75 kbit/s | 10.67 µs | 1200 m |
| 187.5 kbit/s | 5.33 µs | 1000 m |
| 500 kbit/s | 2.0 µs | 400 m |
| 1.5 Mbit/s | 666.7 ns | 200 m |
| 3 Mbit/s | 333.3 ns | 100 m |
| 6 Mbit/s | 166.7 ns | 100 m |
| 12 Mbit/s | 83.3 ns | 100 m |

**Key Points**

- A **segment** is the electrical section of cable between two terminations. Limits apply per segment, and repeaters create additional segments.
- A segment holds at most 32 stations (RS-485 transceivers). A repeater connection counts as one station on each segment it joins.
- The network supports 126 addressable stations (addresses 0 to 125) in total.
- Up to 9 repeaters may be placed in series in a typical configuration. Each repeater adds propagation delay that must be accounted for in the bus timing parameters (slot time and related values) configured in the engineering tool.
- 45.45 kbit/s is mainly relevant for DP/PA segment-coupler arrangements. Most RS-485-only installations use 93.75 kbit/s to 12 Mbit/s.
- Lower baud rates tolerate more mismatch and noise. Choose the lowest rate that meets the required cycle time.

#### Stub (Drop) Lines

Stubs are branches off the trunk and create impedance discontinuities and reflections.

| Baud rate | Stub guidance |
| --- | --- |
| ≤ 93.75 kbit/s | Short stubs tolerated; total length per segment on the order of tens of metres [Unverified, manufacturer-dependent] |
| 187.5 kbit/s to 1.5 Mbit/s | Progressively shorter; typically only a few metres in total per segment [Unverified, manufacturer-dependent] |
| > 1.5 Mbit/s (3, 6, 12 Mbit/s) | **No stubs.** Use connectors with in/out cable entries. |

Best practice at any baud rate is a pure daisy-chain with no stubs.

### Bus Termination and Biasing

RS-485 in PROFIBUS uses an **active termination network** at both ends of every segment. It performs two functions: it matches the cable's characteristic impedance to suppress reflections, and it biases the idle bus to a defined logic-1 level so receivers do not float to random states.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-labelledby="t1">
<title id="t1">PROFIBUS Active Termination Network (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" stroke="#999999" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#000000">PROFIBUS Active Termination Network (svg_diagram)</text>
<circle cx="300" cy="60" r="5" fill="#000000" />
<text x="318" y="64" font-family="sans-serif" font-size="12" fill="#000000">VP (pin 6): +5 V</text>
<line x1="300" y1="60" x2="300" y2="80" stroke="#000000" stroke-width="2" />
<rect x="288" y="80" width="24" height="44" fill="#ffffff" stroke="#000000" stroke-width="2" />
<text x="322" y="106" font-family="sans-serif" font-size="12" fill="#000000">390 Ω</text>
<line x1="300" y1="124" x2="300" y2="150" stroke="#000000" stroke-width="2" />
<circle cx="300" cy="150" r="4" fill="#cc0000" />
<line x1="40" y1="150" x2="300" y2="150" stroke="#cc0000" stroke-width="3" />
<text x="40" y="141" font-family="sans-serif" font-size="12" fill="#cc0000">B line (red) · pin 3 · RxD/TxD-P</text>
<line x1="300" y1="150" x2="300" y2="170" stroke="#000000" stroke-width="2" />
<rect x="288" y="170" width="24" height="44" fill="#ffffff" stroke="#000000" stroke-width="2" />
<text x="322" y="196" font-family="sans-serif" font-size="12" fill="#000000">220 Ω</text>
<line x1="300" y1="214" x2="300" y2="240" stroke="#000000" stroke-width="2" />
<circle cx="300" cy="240" r="4" fill="#007700" />
<line x1="40" y1="240" x2="300" y2="240" stroke="#007700" stroke-width="3" />
<text x="40" y="231" font-family="sans-serif" font-size="12" fill="#007700">A line (green) · pin 8 · RxD/TxD-N</text>
<line x1="300" y1="240" x2="300" y2="260" stroke="#000000" stroke-width="2" />
<rect x="288" y="260" width="24" height="44" fill="#ffffff" stroke="#000000" stroke-width="2" />
<text x="322" y="286" font-family="sans-serif" font-size="12" fill="#000000">390 Ω</text>
<line x1="300" y1="304" x2="300" y2="324" stroke="#000000" stroke-width="2" />
<circle cx="300" cy="324" r="5" fill="#000000" />
<text x="318" y="328" font-family="sans-serif" font-size="12" fill="#000000">DGND (pin 5): 0 V</text>
<text x="420" y="130" font-family="sans-serif" font-size="12" fill="#000000">Idle bias, one network:</text>
<text x="420" y="150" font-family="sans-serif" font-size="12" fill="#000000">I = 5 V / 1000 Ω = 5 mA</text>
<text x="420" y="170" font-family="sans-serif" font-size="12" fill="#000000">V(B) = 3.05 V</text>
<text x="420" y="190" font-family="sans-serif" font-size="12" fill="#000000">V(A) = 1.95 V</text>
<text x="420" y="210" font-family="sans-serif" font-size="12" fill="#000000">V(B) - V(A) = +1.1 V → logic 1</text>
</svg>

#### Termination Rules

- Enable termination at exactly **two points per segment**: the first and last stations (or repeater ports) on that segment.
- Intermediate stations must have termination switched **off**.
- The network is powered from the station's VP (+5 V, pin 6) and DGND (pin 5). Each active termination draws roughly 5 mA, so the station must be powered for the termination to work.
- If a terminating station is powered down, the segment loses its bias and termination at that end. Typical mitigations are keeping end stations powered, using externally powered active terminators, or terminating at a powered repeater.
- Too few terminations cause reflections and an undefined idle state. Too many terminations overload the driver and reduce signal amplitude.

#### Termination Calculations

For one network, with $R_1 = R_3 = 390\ \Omega$ and $R_2 = 220\ \Omega$:

$$I = \frac{V_P}{R_1 + R_2 + R_3} = \frac{5\ \text{V}}{1000\ \Omega} = 5\ \text{mA}$$



$$V_B = V_P - I R_1 = 3.05\ \text{V}, \qquad V_A = I R_3 = 1.95\ \text{V}$$



$$V_B - V_A = I R_2 = 1.1\ \text{V}$$

The idle differential of +1.1 V is well above the ±200 mV receiver threshold, giving a solid logic-1 level.

The differential impedance one termination presents to the line is:

$$Z_{term} = R_2 \parallel (R_1 + R_3) = 220\ \Omega \parallel 780\ \Omega \approx 171.6\ \Omega$$

### Cable Specifications

#### Type A Cable (Recommended)

| Parameter | Type A value |
| --- | --- |
| Construction | Shielded twisted pair, 1 pair |
| Characteristic impedance | 135 to 165 Ω (measured at 3 to 20 MHz) |
| Capacitance per unit length | ≤ 30 pF/m |
| Loop resistance | ≤ 110 Ω/km |
| Core diameter | 0.64 mm (typically AWG 22) |
| Core cross-section | ≥ 0.34 mm² |
| Signal attenuation | ≤ 9 dB over the total segment length |
| Shield | Copper braid, or braid plus foil |
| Typical jacket colour | Violet |

Loop resistance check for a 0.34 mm² copper conductor ($\rho \approx 0.0172\ \Omega\,\text{mm}^2/\text{m}$ at 20 °C):

$$R_{loop} = \frac{2\rho L}{A} = \frac{2 \times 0.0172 \times 1000}{0.34} \approx 101\ \Omega/\text{km}$$

This is consistent with the 110 Ω/km limit.

#### Legacy Type B Cable

Type B was an older, lower-specification cable (lower impedance, higher capacitance, smaller conductors). It supports shorter segment lengths and lacks high-baud-rate support. Do not use it for new installations. If it exists in a legacy plant, do not mix it with Type A inside one segment, and verify permissible lengths with the PNO documentation.

#### Construction and Variants

| Variant | Typical use |
| --- | --- |
| Fixed-installation (solid core) | Cable trays, ducts, permanent routing |
| Flexible/trailing (stranded core) | Cable carriers, moving machinery |
| Torsion/festoon | Rotating or hanging applications |
| Halogen-free, flame-retardant | Buildings and tunnels where low smoke is required |
| Direct burial/armoured | Outdoor and underground runs |
| Chemical/oil-resistant jacket (e.g., PUR) | Machine-tool and process environments |

**Key Points**

- Stranded cables normally have slightly higher attenuation than solid-core cables. Check the datasheet.
- Minimum bend radius is typically around 10× cable diameter for fixed runs and around 20× for flexible cables [Inference; follow the cable datasheet].
- Never mix cable types or manufacturers casually in one segment, because impedance changes at the joints cause reflections.
- Propagation velocity depends on the cable dielectric (commonly about 65 to 80 % of the speed of light [Inference; follow the cable datasheet]). Typical delay is on the order of 5 ns per metre.

#### Shielding and Grounding

- Connect the shield at **every station** with a large-area, 360° contact. Avoid "pigtail" shield terminations, because their inductance reduces shield effectiveness at high frequencies.
- Pin 1 of the D-sub is optional. In most designs the shield is connected through the connector's metal housing and clamp.
- Where ground potential differences exist between cabinets or buildings, run a parallel equipotential bonding conductor (commonly ≥ 16 mm² Cu [Inference; verify against local standards such as IEC 60364 and the PNO guideline]). Without it, shield currents can flow and disturb signals.
- For links between buildings or very different grounding systems, galvanic isolation (isolated repeaters) or fiber optic links are often preferred.

#### Routing and EMC Separation

- Keep PROFIBUS cables away from power cables, motor leads, and VFD (variable frequency drive) output cables. Typical guidance is at least 20 cm spacing, or a grounded metallic divider in a shared tray [Inference; verify against IEC 61918, EN 50174-2, and the PNO guideline].
- Cross power cables at 90°, not in parallel.
- Avoid kinks, tight bends, crushing under cable ties, and tension on connectors.
- Provide strain relief at each connector.

### Connectors

#### 9-Pin D-Sub Pinout

The device side uses a 9-pin female D-sub socket, and the cable-side bus connector is a male plug.

| Pin | Signal | Function | Required |
| --- | --- | --- | --- |
| 1 | Shield/PE | Shield or protective earth | Optional |
| 2 | M24 | 24 V return | Optional |
| 3 | RxD/TxD-P | B line (red) | Mandatory |
| 4 | CNTR-P | Repeater direction control (RTS) | Optional |
| 5 | DGND | Data ground, reference for VP | Mandatory |
| 6 | VP | +5 V termination supply | Mandatory |
| 7 | P24 | +24 V output | Optional |
| 8 | RxD/TxD-N | A line (green) | Mandatory |
| 9 | CNTR-N | Repeater direction control | Optional |

#### Bus Connector Design

A typical PROFIBUS bus connector contains:

- Screw or insulation-displacement terminals for the incoming cable (A1/B1) and the outgoing cable (A2/B2).
- A **termination switch** (ON/OFF) that inserts the active termination network. In many designs, setting it to ON also disconnects the outgoing terminals (A2/B2), so the connector ends the segment.
- A shield clamp that bonds the cable shield to the metal housing.
- On some models, an additional PG (programming device) port that connects a diagnostic tool without interrupting the bus.
- Cable outlet angles (straight, 35°, or 90°) to fit tight cabinets.

For baud rates above 1.5 Mbit/s, use connectors explicitly rated for 6 or 12 Mbit/s. These designs typically compensate for device input capacitance (for example, with series inductance in the data lines [Inference; design varies by manufacturer]).

#### M12 B-Coded Connector

Used for IP65/IP67 field devices without a cabinet.

| Pin | Signal | Wire colour |
| --- | --- | --- |
| 1 | VP (+5 V) | n/a |
| 2 | RxD/TxD-N (A line) | Green |
| 3 | DGND | n/a |
| 4 | RxD/TxD-P (B line) | Red |
| 5 | Shield | n/a |

**Key Points**

- B-coding prevents mating with A-coded M12 connectors used for sensors, power, and other fieldbuses.
- Field devices typically have two M12 connectors (bus in and bus out), arranged so that in and out cannot be confused. Follow the manufacturer's drawing.
- Termination for M12 networks is usually done with a dedicated M12 terminator plug (a plug containing the 390/220/390 network).

#### Other Connection Methods

| Method | Notes |
| --- | --- |
| Direct screw terminals | Common on compact I/O modules inside cabinets |
| Hybrid connectors | Combine data and power in one housing (for example, Han-Brid), manufacturer-specific |
| Fiber optic links (OLM) | Optical Link Modules convert RS-485 to fiber for noise immunity or long distances |

#### Cable Assembly Procedure

1. Strip the outer jacket to the length specified by the connector manufacturer.
2. Fold back the shield braid and foil so it contacts the shield clamp over 360°.
3. Insert the green (A) and red (B) cores into the correct terminals (A1/B1 for the incoming cable, A2/B2 for the outgoing cable). Do not nick the copper.
4. Tighten the shield clamp and the strain relief.
5. Set the termination switch: ON for first and last stations on a segment, OFF otherwise.
6. Plug the connector in and secure the locking screws.

### Topology and Repeaters

The standard topology is a **linear bus** (daisy chain). Repeaters regenerate the signal and extend the network beyond the 32-station or length limit of a single segment.

```mermaid
flowchart LR
    subgraph SEG1["Segment 1"]
        M["Master<br/>Termination ON"] --- S1["Slave 1<br/>Termination OFF"] --- S2["Slave 2<br/>Termination OFF"] --- RP1["Repeater side A<br/>Termination ON"]
    end
    subgraph SEG2["Segment 2"]
        RP2["Repeater side B<br/>Termination ON"] --- S3["Slave 3<br/>Termination OFF"] --- S4["Slave 4<br/>Termination ON"]
    end
    RP1 ---|"regenerative link, galvanic isolation"| RP2
```

**Key Points**

- Each repeater side terminates its own segment, so repeater ports usually include a switchable termination.
- A repeater occupies one station slot on each connected segment but does not need its own PROFIBUS address.
- Star and tree topologies are built with multi-port repeaters (hubs). Each branch is its own segment with its own terminations and length limit.
- Repeaters add propagation delay that must be reflected in the configured bus parameters.
- Isolated repeaters break ground loops and protect against excessive common-mode voltage between segments.

### Signal Integrity Analysis

#### Reflection Coefficient

A mismatch between the line impedance $Z_0$ and the load $Z_L$ causes a reflection:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

For $Z_0 = 150\ \Omega$ (nominal) and a terminated end with $Z_L \approx 171.6\ \Omega$:

$$\Gamma = \frac{171.6 - 150}{171.6 + 150} \approx 0.067$$

This is about a 6.7 % reflection, which is acceptable. An unterminated (open) end has $\Gamma = +1$, which sends the full signal back down the line.

#### Propagation Delay

$$t_{prop} = L \cdot t_{m}$$

where $t_m$ is the per-metre delay (about 5 ns/m for typical cable). At 12 Mbit/s over a 100 m segment:

$$t_{prop} \approx 100 \times 5\ \text{ns} = 500\ \text{ns} \approx 6\ T_{bit}$$

where $T_{bit} = 83.3$ ns.

#### Resistive Load on the Driver

With two terminations, the combined differential load is:

$$Z_{2term} = \frac{171.6}{2} \approx 85.8\ \Omega$$

With 32 receivers at 12 kΩ each (about 375 Ω combined), the DC load seen by a driver is approximately:

$$85.8\ \Omega \parallel 375\ \Omega \approx 69.8\ \Omega$$

This ignores cable resistance. A third (erroneous) termination lowers the load further and reduces signal amplitude.

### Installation Checklist

- Use only Type A cable of the correct variant for the environment.
- Confirm one baud rate for the entire network, and check segment length against the table.
- Plan segments so each has ≤ 32 stations (counting repeater connections).
- Use a daisy-chain with no stubs, especially above 1.5 Mbit/s.
- Terminate exactly two points per segment, and keep terminating stations powered.
- Wire A (green, pin 8) to A and B (red, pin 3) to B at every station.
- Bond the shield with a 360° clamp at each station.
- Run an equipotential bonding conductor between locations with different ground potentials.
- Separate data cables from power cables, and cross at 90°.
- Respect minimum bend radii and provide strain relief.
- Label segments, connectors, and termination positions in the documentation.

### Commissioning Measurements

| Test | Method | Expected result |
| --- | --- | --- |
| Continuity | Multimeter, connectors unplugged | A-A, B-B, shield-shield continuous |
| Isolation | Multimeter | No A-B, A-shield, or B-shield shorts |
| Termination resistance | Multimeter on a de-energized segment with both terminations ON | Approximately 110 Ω A-B [Inference; varies with device internals] |
| Idle differential voltage | Multimeter or oscilloscope on an energized idle bus | Approximately +1.1 V (B above A) |
| Cable length / discontinuities | TDR (time-domain reflectometer) | Length within limit; no significant impedance steps |
| Signal quality | Dedicated PROFIBUS tester or oscilloscope | Amplitude, rise time, and jitter within PNO limits; no excessive telegram repeats |

### Troubleshooting

```mermaid
flowchart TD
    A["No or unstable communication"] --> B{"All stations powered and uniquely addressed?"}
    B -- No --> B1["Fix power or duplicate addresses"]
    B -- Yes --> C{"Exactly two terminations ON per segment?"}
    C -- No --> C1["Enable end-of-segment terminations only and verify they are powered"]
    C -- Yes --> D{"A/B wiring consistent: green to A, red to B?"}
    D -- No --> D1["Correct swapped A/B conductors"]
    D -- Yes --> E{"Segment length, stubs, and station count within limits?"}
    E -- No --> E1["Shorten the segment, add a repeater, or remove stubs"]
    E -- Yes --> F{"Shield and equipotential bonding intact?"}
    F -- No --> F1["Repair 360 degree shield contact and bonding"]
    F -- Yes --> G["Use a bus analyzer to inspect amplitude, reflections, and telegram repeats"]
```

| Symptom | Likely cause | Check |
| --- | --- | --- |
| No station responds | Swapped A/B, no termination power, wrong baud rate | Verify wiring colours, VP at termination, master baud rate |
| Intermittent errors under load | Missing or extra termination, stub, damaged cable | Count terminations, inspect cable and connectors |
| Errors only when machinery starts | EMC coupling or poor shielding | Check shield clamps, cable routing, bonding |
| Errors only at higher baud rates | Segment too long, stubs, non-rated connectors | Reduce baud rate or length; use 12 Mbit/s-rated connectors |
| Stations drop out in groups | Failed repeater, loss of termination at powered-down end | Test repeater and end-station power |
| Excess telegram repeats | Reflections, noise, marginal amplitude | Analyze signal quality at problem stations |

### Worked Examples

#### Example: Termination Bias with Multiple Networks

The following Python script computes idle bias voltages and differential load when one or more termination networks are connected.

```python
def termination_bias(vp=5.0, r_up=390.0, r_diff=220.0, r_down=390.0, n_term=2):
    """n_term identical active termination networks in parallel."""
    ru = r_up / n_term
    rd = r_diff / n_term
    rg = r_down / n_term
    i = vp / (ru + rd + rg)
    v_b = vp - i * ru
    v_a = i * rg
    v_diff = v_b - v_a
    load = rd * (ru + rg) / (rd + ru + rg)  # rd in parallel with (ru + rg)
    return i, v_b, v_a, v_diff, load

for n in (1, 2, 3):
    i, vb, va, vd, load = termination_bias(n_term=n)
    print(f"n_term={n}: I={i*1000:.2f} mA, V(B)={vb:.3f} V, "
          f"V(A)={va:.3f} V, Vdiff={vd:.3f} V, load={load:.1f} ohm")
```

**Output**



```
n_term=1: I=5.00 mA, V(B)=3.050 V, V(A)=1.950 V, Vdiff=1.100 V, load=171.6 ohm
n_term=2: I=10.00 mA, V(B)=3.050 V, V(A)=1.950 V, Vdiff=1.100 V, load=85.8 ohm
n_term=3: I=15.00 mA, V(B)=3.050 V, V(A)=1.950 V, Vdiff=1.100 V, load=57.2 ohm
```

The idle voltage is unchanged, but the driver load shrinks as terminations are added. A third termination therefore degrades the transmitted amplitude even though the idle bias looks correct.

#### Example: Segment and Repeater Planning

The following script estimates the number of segments and repeaters needed for a linear network.

```python
import math

# Max Type A segment length in metres per baud rate (bit/s)
MAX_LEN_TYPE_A = {
    9_600: 1200, 19_200: 1200, 45_450: 1200, 93_750: 1200,
    187_500: 1000, 500_000: 400, 1_500_000: 200,
    3_000_000: 100, 6_000_000: 100, 12_000_000: 100,
}
MAX_STATIONS_PER_SEGMENT = 32  # counts repeater connections too

def plan_network(baud, total_length_m, stations,
                 max_series_repeaters=9, ns_per_m=5.0):
    if baud not in MAX_LEN_TYPE_A:
        raise ValueError(f"Unsupported baud rate: {baud}")
    if stations > 126:
        raise ValueError("At most 126 addressable stations (0..125)")
    seg_len = MAX_LEN_TYPE_A[baud]
    n = max(1, math.ceil(total_length_m / seg_len))
    # each internal repeater consumes one station slot on two segments
    while MAX_STATIONS_PER_SEGMENT * n - 2 * (n - 1) < stations:
        n += 1
    repeaters = n - 1
    if repeaters > max_series_repeaters:
        raise ValueError(f"{repeaters} repeaters exceed limit {max_series_repeaters}")
    t_bit = 1.0 / baud
    cable_delay = total_length_m * ns_per_m * 1e-9
    return {
        "segments": n,
        "repeaters": repeaters,
        "t_bit_ns": round(t_bit * 1e9, 2),
        "cable_delay_us": round(cable_delay * 1e6, 2),
        "cable_delay_bits": round(cable_delay / t_bit, 1),
    }

print(plan_network(baud=12_000_000, total_length_m=450, stations=40))
```

**Output**



```
{'segments': 5, 'repeaters': 4, 't_bit_ns': 83.33, 'cable_delay_us': 2.25, 'cable_delay_bits': 27.0}
```

At 12 Mbit/s, a 450 m line needs 5 segments of at most 100 m, which means 4 repeaters. Each repeater also adds its own delay (vendor-specific), which the engineering tool must account for in the bus timing parameters.

### Conclusion

The PROFIBUS RS-485 physical layer is a tightly profiled use of the RS-485 standard. Its reliability depends on four things: the correct Type A cable, exactly two powered active terminations per segment, 360° shield bonding with proper equipotential bonding, and segment limits matched to the chosen baud rate. Most field problems trace back to violations of these basics: swapped A/B conductors, wrong termination count, stubs at high speed, or poor shield contact.

**Related Topics**

- PROFIBUS DP bus timing parameters (slot time, TSDR, repeater delay compensation)
- PROFIBUS RS-485-IS (intrinsically safe RS-485) for hazardous areas
- PROFIBUS PA and MBP (Manchester Bus Powered) physical layer
- Fiber optic PROFIBUS and Optical Link Modules
- Grounding, shielding, and EMC practice for industrial networks
- PROFIBUS commissioning with bus analyzers and signal-quality metrics
- Redundant PROFIBUS architectures
- PROFIBUS diagnostics and fault-finding workflows
- IEC 61918 and IEC 61784-5-3 installation practice