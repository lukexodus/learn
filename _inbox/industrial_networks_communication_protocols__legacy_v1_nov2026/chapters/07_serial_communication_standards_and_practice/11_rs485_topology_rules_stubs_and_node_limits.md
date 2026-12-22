## RS-485 Topology Rules, Stubs, and Node Limits

RS-485 (TIA/EIA-485-A) is a balanced differential multipoint physical layer. Its electrical behavior depends on how the cable is routed and how nodes attach to it. A conductor pair longer than a fraction of the driver edge distance behaves as a transmission line, and every branch, tap, and node load changes how that line behaves.

This topic covers four areas:

- Which wiring topologies are valid for passive RS-485 and which are not.
- How stubs (branches off the main cable) distort signals, and how long they may be.
- How the unit load concept and fractional-unit-load transceivers set node limits.
- How repeaters, hubs, and protocol rules extend or restrict a network.

**Key Points**

- The valid passive topology is a **linear bus**: one continuous trunk, two physical ends, one terminator at each end, and nodes attached along the trunk with stubs as short as possible.
- **Star, ring, and tree** wiring create three or more cable ends or no ends at all. Passive resistors cannot terminate these correctly.
- A stub is electrically short only when its delay is a small fraction of the driver edge time. Faster edges demand shorter stubs, so stub limits depend on the transceiver's slew rate as well as the baud rate.
- The classic node limit is **32 unit loads (UL)**. Fractional-UL transceivers (1/2, 1/4, and 1/8 UL) allow up to 64, 128, or 256 devices, provided the total load stays at or below 32 UL.
- Node count has other ceilings: driver output into the total load, cable loading, bus timing, and protocol addressing and segment rules.
- Branches and large node counts are handled with repeaters, hubs, or isolated converters, so that each segment is a terminated linear bus.
- All numeric guidelines below are typical values. Verify them against the transceiver datasheet, cable datasheet, and protocol installation guideline.

---

### Terminology

| Term | Meaning |
| --- | --- |
| **Trunk** | The main continuous cable running between the two physical ends of the bus |
| **Stub (drop, spur, tap)** | A cable branch from the trunk to a node. Its far end is not terminated by a trunk-end terminator |
| **Characteristic impedance** $Z_0$ | The impedance a travelling signal edge sees on the cable, typically about 120 Ω for RS-485 cable |
| **Reflection coefficient** $\Gamma$ | The fraction of a wave reflected at an impedance discontinuity: $\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$ |
| **Unit load (UL)** | The standard measure of bus loading. One UL is a receiver input, or disabled-driver leakage, that draws about 1 mA at +12 V and about −0.8 mA at −7 V, roughly 12 kΩ |
| **Segment** | A section of bus, terminated at both ends, that is electrically independent of other segments |
| **Terminator** | A resistor, typically 120 Ω, across the differential pair at a physical end of the trunk |
| **Rise time** $t_r$ | The time the driver output takes to move between its low and high levels, which sets how quickly the bus reacts to discontinuities |

Propagation delay per unit length depends on the cable velocity factor $k$ (the fraction of the speed of light $c$):

$$t_{pd} = \frac{1}{k\,c}$$

For $k = 0.66$, $t_{pd} \approx 5.05$ ns/m.

---

### Topology Fundamentals

#### Why Topology Matters

A signal edge travelling down a cable is partly reflected at every point where the impedance changes. At a branch point the incoming wave sees the continuing trunk and the stub in parallel. At a node it sees receiver capacitance. At an open end it sees a very high impedance. A topology that keeps these discontinuities small and short, and absorbs the remaining energy in matched terminators, keeps the reflections below the receiver's noise margin.

The cleanest case is a single cable with one driver at one end and terminators at both ends. A multipoint bus approximates this by attaching nodes with connections so short that the signal cannot "see" them.

#### The Linear Bus

In a linear bus:

1. A single cable runs from one physical end to the other.
2. A terminator matched to the cable impedance sits at each end, and only there.
3. Each node connects to the trunk with a short stub or, ideally, a zero-length connection (both cable segments land on the same terminal block).
4. The master (or any node) can sit anywhere along the trunk. Its position does not matter electrically, but the terminators must be at the ends.

The two physical ends are defined by the cable, not by the node numbering. If the trunk extends past the last node, the terminator goes at the cable's end, not at that last node.

#### Daisy Chain Versus Tapped Trunk

| Aspect | Daisy chain (cable passes through each node) | Tapped trunk (node on a stub or T-connector) |
| --- | --- | --- |
| Stub length | Near zero if both cables land on the same terminal pair | Non-zero, must be kept short |
| Removing a node | Breaks the trunk unless the connector or terminal block maintains bus continuity | The trunk stays intact |
| Terminator placement | Terminators at the first and last node (or a standalone plug) | Terminators at the trunk ends |
| Common use | PROFIBUS connectors, BACnet MS/TP, many PLC and drive networks | Modbus installations with junction boxes, building automation with field taps |

---

### Permitted and Prohibited Topologies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="900" height="450" font-family="sans-serif" font-size="13">
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">RS-485 Topology Patterns (svg_diagram)</text>
<rect x="20" y="40" width="420" height="190" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<rect x="460" y="40" width="420" height="190" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<rect x="20" y="245" width="420" height="190" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<rect x="460" y="245" width="420" height="190" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<text x="230" y="62" text-anchor="middle" fill="currentColor">A: Linear bus with short stubs (recommended)</text>
<line x1="50" y1="150" x2="410" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="38" y="140" width="12" height="20" fill="currentColor" />
<rect x="410" y="140" width="12" height="20" fill="currentColor" />
<text x="44" y="182" text-anchor="middle" fill="currentColor">RT</text>
<text x="416" y="182" text-anchor="middle" fill="currentColor">RT</text>
<line x1="140" y1="120" x2="140" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="230" y1="120" x2="230" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="320" y1="120" x2="320" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="115" y="90" width="50" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="205" y="90" width="50" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="295" y="90" width="50" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="140" y="110" text-anchor="middle" fill="currentColor">N1</text>
<text x="230" y="110" text-anchor="middle" fill="currentColor">N2</text>
<text x="320" y="110" text-anchor="middle" fill="currentColor">N3</text>
<text x="230" y="212" text-anchor="middle" fill="currentColor">RT = 120 Ω, at the two physical ends only</text>
<text x="670" y="62" text-anchor="middle" fill="currentColor">B: Star (avoid)</text>
<line x1="670" y1="140" x2="530" y2="105" stroke="currentColor" stroke-width="2" />
<line x1="670" y1="140" x2="810" y2="105" stroke="currentColor" stroke-width="2" />
<line x1="670" y1="140" x2="670" y2="185" stroke="currentColor" stroke-width="2" />
<circle cx="670" cy="140" r="4" fill="currentColor" />
<rect x="490" y="90" width="40" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="810" y="90" width="40" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="650" y="185" width="40" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="510" y="110" text-anchor="middle" fill="currentColor">N1</text>
<text x="830" y="110" text-anchor="middle" fill="currentColor">N2</text>
<text x="670" y="205" text-anchor="middle" fill="currentColor">N3</text>
<text x="545" y="190" text-anchor="middle" fill="currentColor">3 open ends:</text>
<text x="545" y="207" text-anchor="middle" fill="currentColor">no valid termination</text>
<text x="230" y="267" text-anchor="middle" fill="currentColor">C: Ring (avoid)</text>
<rect x="120" y="300" width="220" height="90" rx="20" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="230" cy="300" r="6" fill="currentColor" />
<circle cx="230" cy="390" r="6" fill="currentColor" />
<circle cx="120" cy="345" r="6" fill="currentColor" />
<circle cx="340" cy="345" r="6" fill="currentColor" />
<text x="230" y="291" text-anchor="middle" fill="currentColor">N1</text>
<text x="230" y="410" text-anchor="middle" fill="currentColor">N3</text>
<text x="105" y="349" text-anchor="end" fill="currentColor">N4</text>
<text x="355" y="349" text-anchor="start" fill="currentColor">N2</text>
<text x="230" y="428" text-anchor="middle" fill="currentColor">No ends, so nowhere to terminate</text>
<text x="670" y="267" text-anchor="middle" fill="currentColor">D: Long unterminated stub (avoid)</text>
<line x1="490" y1="350" x2="850" y2="350" stroke="currentColor" stroke-width="2" />
<rect x="478" y="340" width="12" height="20" fill="currentColor" />
<rect x="850" y="340" width="12" height="20" fill="currentColor" />
<text x="484" y="382" text-anchor="middle" fill="currentColor">RT</text>
<text x="856" y="382" text-anchor="middle" fill="currentColor">RT</text>
<line x1="570" y1="330" x2="570" y2="350" stroke="currentColor" stroke-width="2" />
<rect x="545" y="300" width="50" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="570" y="320" text-anchor="middle" fill="currentColor">N1</text>
<polyline points="700,350 700,295 790,295" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="790" y="280" width="50" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="815" y="300" text-anchor="middle" fill="currentColor">N2</text>
<text x="745" y="287" text-anchor="middle" fill="currentColor">long stub</text>
<text x="670" y="418" text-anchor="middle" fill="currentColor">Stub delay comparable to edge time causes reflections</text>
</svg>

| Topology | Cable ends | Terminable with passive resistors? | Verdict |
| --- | --- | --- | --- |
| Linear bus (daisy chain) | 2 | Yes, one terminator per end | Recommended |
| Linear bus with short stubs | 2 | Yes, provided stubs meet the length guideline | Acceptable |
| Linear bus with long stubs | 2 plus the stub ends | Partly. Stub ends remain unterminated | Avoid. Reflections appear at the tap |
| Star (all branches meet at one point) | 3 or more | No. Terminating every end overloads the driver, and terminating only two leaves open ends | Avoid. Use a hub or repeater |
| Tree (branches off branches) | 3 or more | No | Avoid. Segment with repeaters |
| Ring | None | No. There is no end to terminate | Avoid for passive RS-485 |
| Redundant ring | Logical break | Needs active devices that open the ring | Outside plain passive RS-485 |

#### Why a Star Cannot Be Terminated

Consider a hub with three arms of equal length, each ending in a node.

- If all three ends carry 120 Ω terminators, a signal launched from one end sees the other two terminators in parallel (60 Ω) in series with... in practice the junction splits the wave among branches, and the three terminators in parallel give a driver load of about 40 Ω, below the 54 Ω test load a compliant driver must handle. Signal amplitude and the driver output stage both suffer.
- If only two of the three ends carry terminators, the third arm is a long open stub and reflects.
- A very short, very slow star may work without termination because the reflections settle within the bit time. This depends on cable length, edge time, and baud rate, so it should not be assumed.

The reliable solution is to put an **active hub or repeater** at the star point so that each arm is its own terminated segment.

#### Passive Ring

A ring has no free ends, so there is nowhere to put a terminator. A signal travels both ways around the ring and meets itself. Plain passive RS-485 cannot use a ring, but some industrial ring technologies use active devices that logically open the ring at one point. Those devices implement their own physical layer rules.

---

### Terminator Placement Across Topologies

A terminator placed anywhere other than the physical trunk end acts as a shunt load, not a termination. A terminator across the mid-point of a trunk of impedance $Z_0$ sees the line continuing in the forward direction. The wave arriving at that point sees the terminator in parallel with the continuing line:

$$Z_L = R_T \parallel Z_0 = \frac{120 \times 120}{120 + 120} = 60\ \Omega$$



$$\Gamma = \frac{60 - 120}{60 + 120} = -\frac{1}{3}$$

About one third of the wave amplitude reflects with inverted polarity, and only two thirds continues down the cable. The mid-line terminator also reduces the driver's load impedance. This same $-1/3$ result applies to a long stub, as shown later.

| Situation | Cause | Effect |
| --- | --- | --- |
| Terminator left at the old end after the bus was extended | Bus grew but terminators were not moved | Partial reflection and extra load at the old end |
| Terminator enabled on a mid-bus node | Jumper or DIP switch left on | Same as above |
| Three or more terminators | Devices with built-in terminators | Driver load falls below about 54 Ω, and the amplitude drops |
| Only one terminator | One end forgotten | Reflections from the open end. This is worse at higher baud rates |

**Practice for extending a bus**

1. Identify the current end terminators.
2. Disable the terminator at the old end.
3. Add the new node and cable.
4. Enable the terminator at the new physical end.

---

### Stub Design

#### Two Electrical Regimes

The behavior of a stub depends on whether the signal "sees" it as a lump or as a line.

**Regime 1: Electrically short stub.** If the stub's delay is much less than the edge time, the stub acts as a lumped shunt capacitance $C_{stub}$ made up of the stub cable capacitance plus the node's input capacitance. Treating the trunk impedance on both sides as $Z_0$, the capacitance charges through $Z_0/2$, giving a time constant:

$$\tau = \frac{Z_0\,C_{stub}}{2}$$

When $\tau \ll t_r$, the peak reflection is approximately:

$$\rho_{pk} \approx \frac{Z_0\,C_{stub}}{2\,t_r}$$

Each node therefore reflects a small, inverted bump. The reflections from many nodes accumulate, and faster edges make each bump larger.

**Regime 2: Electrically long stub.** When the stub's delay is comparable to the edge time, the stub behaves as a transmission line. At the junction, the incoming wave sees the trunk and stub impedances in parallel, $Z_0 \parallel Z_0 = Z_0/2$:

$$\Gamma_j = \frac{Z_0/2 - Z_0}{Z_0/2 + Z_0} = -\frac{1}{3}$$

A third of the wave amplitude reflects back at the junction. The part that goes down the stub is reflected by the stub's open end (or high-impedance node), returns after a round trip of $2\,L_{stub}\,t_{pd}$, and arrives as a second disturbance on the trunk. If that delay lands in the receiver's sampling window it can cause bit errors.

#### Stub Length Guideline

A common design guideline limits the stub's one-way delay to a fraction $1/k_s$ of the driver rise time:

$$L_{stub,max} = \frac{t_r}{k_s\,t_{pd}}$$

[Inference] Sources differ on the factor $k_s$. A conservative value is $k_s = 10$, and a more relaxed value is about $k_s = 4$. The guideline is not part of the standard, so verify with a scope on the real network.

The table below uses $t_{pd} = 5.05$ ns/m.

| Driver rise time $t_r$ | Typical transceiver class | $L_{stub,max}$ at $k_s = 10$ | $L_{stub,max}$ at $k_s = 4$ |
| --- | --- | --- | --- |
| 10 ns | High-speed (10 to 50 Mbps class) | about 0.2 m | about 0.5 m |
| 20 ns | Fast | about 0.4 m | about 1.0 m |
| 50 ns | Medium | about 1.0 m | about 2.5 m |
| 100 ns | Medium-slow | about 2.0 m | about 5.0 m |
| 500 ns | Slew-limited | about 9.9 m | about 24.8 m |
| 1 µs | Slew-limited (250 kbps class) | about 19.8 m | about 49.5 m |

Rise time is a property of the transceiver, not the baud rate. A fast transceiver run at 9600 baud still produces fast edges, so its stubs must be short. A slew-rate-limited transceiver slows its edges, which allows longer stubs and reduces emissions, but it restricts the maximum data rate.

**Example**

The script below applies the guideline for a 20 ns driver edge on a cable with 42 pF/m capacitance, $Z_0 = 120\ \Omega$, and a node input capacitance of 10 pF.

```python
Z0 = 120.0
K_VEL = 0.66
C_LIGHT = 3.0e8
T_PD = 1.0 / (K_VEL * C_LIGHT)   # seconds per metre (about 5.05 ns/m)
C_PER_M = 42e-12                 # cable capacitance, farads per metre
C_NODE = 10e-12                  # node input capacitance, farads
T_R = 20e-9                      # driver rise time
K_S = 10                         # conservative guideline factor

l_max = T_R / (K_S * T_PD)

for ls in (0.1, 0.3, 1.0, 3.0):
    t_one = ls * T_PD
    if t_one <= T_R / K_S:
        c_stub = C_PER_M * ls + C_NODE
        rho = Z0 * c_stub / (2 * T_R)
        model = "lumped C"
        verdict = "OK"
    else:
        rho = 1.0 / 3.0
        model = "line stub"
        verdict = "TOO LONG"
    print(f"stub {ls:4.1f} m | one-way {t_one*1e9:5.2f} ns | limit {l_max:4.2f} m | "
          f"{model:<9} | peak reflection {rho*100:4.1f}% | {verdict}")
```

**Output**

```text
stub  0.1 m | one-way  0.51 ns | limit 0.40 m | lumped C  | peak reflection  4.3% | OK
stub  0.3 m | one-way  1.52 ns | limit 0.40 m | lumped C  | peak reflection  6.8% | OK
stub  1.0 m | one-way  5.05 ns | limit 0.40 m | line stub | peak reflection 33.3% | TOO LONG
stub  3.0 m | one-way 15.15 ns | limit 0.40 m | line stub | peak reflection 33.3% | TOO LONG
```

Reflection estimates are first-order approximations. Real results depend on connector, PCB trace, and cable details and may vary.

#### Stub Practice Rules

1. Keep every stub as short as practical. Prefer zero-length connections where both trunk cables land on the same terminal block.
2. Never terminate a stub. A terminator on a stub end is a mid-line shunt.
3. Do not branch a stub off another stub.
4. Keep the total number of stubs small. Reflections from separate stubs add up, so ten 0.3 m stubs are worse than one.
5. Use the same cable type for stubs as for the trunk. Twisted pair stub conductors must stay twisted, and do not substitute untwisted wire.
6. Space stubs unevenly where possible. Equal spacing can make reflections add in phase. [Inference] This effect is usually minor at industrial baud rates.
7. Keep stub conductors out of parallel with power cables.
8. On a PCB, keep the transceiver's bus-side traces short and routed as a differential pair, since these traces are stubs too.

#### Allowed Stub Lengths in Industrial Protocols

| Protocol | Stub guidance | Note |
| --- | --- | --- |
| PROFIBUS DP | Spur lines are discouraged and not permitted at high baud rates. Typically 1.5 Mbps and above require no stubs, and connectors with built-in terminators are used | Follow the PROFIBUS installation guideline |
| Modbus over serial line | A tap (drop) length limit of about 20 m is commonly quoted, with a smaller total for hubs with several taps | [Unverified] Quoted from memory. Confirm against the current Modbus serial line implementation guide |
| BACnet MS/TP | Daisy-chain wiring, with no star or tree | Verify against the edition of the BACnet standard in use |

---

### Node Density and Cable Loading

Every node adds capacitance (transceiver pin, ESD and TVS parts, connector, PCB trace). Spread along the cable, this extra capacitance lowers the effective characteristic impedance and increases the propagation delay. With a distributed added capacitance $C_d$ and the cable's own capacitance $C_0$ over the same length:

$$Z_0' = \frac{Z_0}{\sqrt{1 + C_d/C_0}}, \qquad t_{pd}' = t_{pd}\sqrt{1 + C_d/C_0}$$

**Example**

A 120 Ω cable with 42 pF/m, loaded with 10 pF nodes at different spacings:

| Node spacing | Added capacitance per metre | $C_d/C_0$ | $Z_0'$ | $t_{pd}'$ | $\Gamma$ of a 120 Ω terminator |
| --- | --- | --- | --- | --- | --- |
| 10 m | 1 pF/m | 0.024 | about 119 Ω | about 5.1 ns/m | about +0.00 |
| 1 m | 10 pF/m | 0.238 | about 108 Ω | about 5.6 ns/m | about +0.05 |
| 0.25 m | 40 pF/m | 0.952 | about 86 Ω | about 7.1 ns/m | about +0.17 |

Closely spaced nodes, such as modules mounted side by side in one rack, lower the impedance noticeably. A dense cluster may justify a slightly lower terminator value. This is a design choice that should be checked on the real bus. The extra delay also shortens the stub length that counts as electrically short.

---

### Node Limits

#### Unit Load Arithmetic

TIA/EIA-485-A allows up to **32 unit loads** on a bus. A unit load reflects a receiver input (or a disabled driver's leakage) of about 12 kΩ. The total load is the sum over all devices:

$$UL_{total} = \sum_i n_i\,u_i \le 32$$

Here $n_i$ is the number of devices of type $i$ and $u_i$ is the unit load each represents. Receiver inputs add in parallel, so the combined receiver resistance is:

$$R_{rx} = \frac{12\ \text{k}\Omega}{UL_{total}}$$

The driver sees this combined with the two terminators (two 120 Ω terminators in parallel give 60 Ω):

$$R_{eq} = 60\ \Omega \parallel R_{rx}$$

With 32 UL, $R_{rx} = 375\ \Omega$ and $R_{eq} \approx 51.7\ \Omega$, which is the worst-case load that the driver output specification is built around (the standard's test load is 54 Ω).

#### Fractional-Unit-Load Transceivers

Modern transceivers use higher input resistances so that more of them fit within the 32 UL budget:

| Class | Input resistance (typical) | Devices for 32 UL |
| --- | --- | --- |
| 1 UL | 12 kΩ | 32 |
| 1/2 UL | 24 kΩ | 64 |
| 1/4 UL | 48 kΩ | 128 |
| 1/8 UL | 96 kΩ | 256 |

Devices of different classes can share a bus provided the weighted sum is at most 32 UL. For a given $R_{eq}$ budget, 256 devices at 1/8 UL load the driver the same as 32 devices at 1 UL.

**Example**

```python
R_UNIT = 12_000.0     # ohms per unit load
R_TERM = 60.0         # two 120 ohm terminators in parallel

def parallel(*r):
    return 1.0 / sum(1.0 / x for x in r)

def bus_load(groups):
    total_ul = sum(n * ul for n, ul in groups)
    r_rx = R_UNIT / total_ul
    r_eq = parallel(R_TERM, r_rx)
    return total_ul, r_rx, r_eq

cases = [
    ("32 x 1 UL",                 [(32, 1.0)]),
    ("64 x 1/2 UL",               [(64, 0.5)]),
    ("256 x 1/8 UL",              [(256, 0.125)]),
    ("20 x 1 UL + 100 x 1/8 UL",  [(20, 1.0), (100, 0.125)]),
    ("40 x 1/2 UL",               [(40, 0.5)]),
    ("12 x 1 UL",                 [(12, 1.0)]),
]

for name, groups in cases:
    ul, r_rx, r_eq = bus_load(groups)
    ok = "yes" if ul <= 32 else "NO"
    print(f"{name:<26} | {ul:5.1f} UL | R_rx {r_rx:6.1f} ohm | R_eq {r_eq:5.2f} ohm | within 32 UL: {ok}")
```

**Output**

```text
32 x 1 UL                  |  32.0 UL | R_rx  375.0 ohm | R_eq 51.72 ohm | within 32 UL: yes
64 x 1/2 UL                |  32.0 UL | R_rx  375.0 ohm | R_eq 51.72 ohm | within 32 UL: yes
256 x 1/8 UL               |  32.0 UL | R_rx  375.0 ohm | R_eq 51.72 ohm | within 32 UL: yes
20 x 1 UL + 100 x 1/8 UL   |  32.5 UL | R_rx  369.2 ohm | R_eq 51.61 ohm | within 32 UL: NO
40 x 1/2 UL                |  20.0 UL | R_rx  600.0 ohm | R_eq 54.55 ohm | within 32 UL: yes
12 x 1 UL                  |  12.0 UL | R_rx 1000.0 ohm | R_eq 56.60 ohm | within 32 UL: yes
```

The mixed case exceeds the limit by only half a unit load, which shows that a mixed bus needs a weighted sum and not a simple device count.

#### Limits Beyond Unit Loads

Node count is also bounded by the following:

| Limit | Mechanism |
| --- | --- |
| Driver output | Terminators, bias network, and receivers all load the driver. The loaded differential output must stay at or above the minimum the receivers need after cable loss |
| Bias and fixed terminators | Each bias network or built-in terminator adds load. A bias network across the bus appears as $2R_b$ in parallel with the load, so several bias networks lower the driver load further |
| Cable capacitance | Many nodes load the line as described above, which slows edges and lowers $Z_0'$ |
| DC loss | Cable conductor resistance divides against the load. For 24 AWG, loop resistance is on the order of 170 Ω/km [Inference, typical copper value] |
| Bus timing | Polling or token cycle time grows with the node count and must fit the application |
| Protocol addressing | Address ranges and segment rules cap the number of devices regardless of electrical capability |

A simplified DC estimate of the far-end differential amplitude treats the driver as an ideal source of $V_S$ behind the loop resistance $R_{loop}$:

$$V_{far} \approx V_S\,\frac{R_{far}}{R_{far} + R_{loop}}$$

For a 1200 m run of 24 AWG ($R_{loop} \approx 202\ \Omega$), a 2.0 V source, and an effective far-end load of 120 Ω, $V_{far} \approx 2.0 \times 120/322 \approx 0.75$ V. This remains well above the receiver's ±200 mV sensitivity. The estimate ignores AC loss and node loading, so a real bus has less margin.

#### Four-Wire (Full-Duplex) Networks

A four-wire network uses one pair for master-to-slave traffic and a second pair for slave-to-master traffic. Each pair is a separate bus with its own termination.

| Pair | Drivers | Receivers | Unit load considerations |
| --- | --- | --- | --- |
| Master transmit pair | 1 (master) | All slaves | Count slave receiver loads |
| Slave transmit pair | All slaves (only one enabled at a time) | 1 (master) | Count disabled-driver leakage of each slave plus the master receiver |

Both pairs need terminators at their two physical ends. The slave transmit pair is multipoint and follows the same topology rules as a two-wire bus.

#### Protocol Node and Segment Limits

| Protocol | Typical nodes per segment | Overall limit | Note |
| --- | --- | --- | --- |
| Modbus over serial line | 32 (1 UL devices), more with fractional-UL parts | Addresses 1 to 247 | [Unverified] Confirm against the current implementation guide |
| PROFIBUS DP | 32 stations per segment, with repeaters counting as stations | 126 addresses (0 to 125) across segments | Repeater count and timing limits depend on the devices used |
| BACnet MS/TP | 32 nodes per segment (1 UL), more with fractional-UL parts | MAC addresses 0 to 127 for masters | [Inference] Verify against the standard edition in use |

PROFIBUS Type A cable segment length depends on the baud rate:

| Baud rate | Maximum segment length (Type A cable) |
| --- | --- |
| 9.6 to 93.75 kbps | 1200 m |
| 187.5 kbps | 1000 m |
| 500 kbps | 400 m |
| 1.5 Mbps | 200 m |
| 3 to 12 Mbps | 100 m |

---

### Segment Length and Data Rate

TIA/EIA-485-A does not fix a maximum cable length. Length is limited by cable attenuation, edge degradation, and the bit time. The commonly quoted relationship is a rule of thumb:

$$L \cdot f_{bit} \lesssim 1.2 \times 10^{8}\ \text{m·bit/s}$$

| Data rate | Approximate trunk length from the guideline |
| --- | --- |
| 10 Mbps | about 12 m |
| 1 Mbps | about 120 m |
| 500 kbps | about 240 m |
| 250 kbps | about 480 m |
| 115.2 kbps | about 1000 m |
| 100 kbps or less | about 1200 m (practical cap) |

[Inference] These figures are conservative guidelines for 24 AWG twisted pair. Cable quality, transceiver edge rate, node count, and error tolerance change the practical result, and some installations exceed them at low baud rates.

---

### Extending the Network with Repeaters and Hubs

When the node count, length, or branching requirement exceeds what one linear segment can provide, split the network into several segments, each a terminated linear bus.

```mermaid
flowchart TD
    SEG1["Segment 1 trunk, RT at both ends, up to 32 UL"] --> HUB["Active repeater or hub"]
    HUB --> SEG2["Segment 2 trunk, RT at both ends, up to 32 UL"]
    HUB --> SEG3["Segment 3 trunk, RT at both ends, up to 32 UL"]
    HUB --> SEG4["Segment 4 trunk, RT at both ends, up to 32 UL"]
```

| Device | Function | Considerations |
| --- | --- | --- |
| **Repeater** | Regenerates the signal between two segments and resets the unit load count on each side | Adds propagation delay. The repeater counts as a node on each segment it connects. Direction control may be automatic, and automatic detection can limit baud rates |
| **Hub (multiport repeater)** | Provides several terminated ports from one trunk. This is the correct way to build a star | Each port is a segment and needs its own termination |
| **Isolated repeater or converter** | Adds galvanic isolation between segments | Helps where segments have different ground references. Each side needs its own bias and termination reference |
| **Fiber-optic converter** | Replaces a metallic segment with fiber | Useful between buildings and in high-noise areas |

Repeaters add latency that eats into protocol timing. A master that waits for a response must tolerate the extra delay, and the number of repeaters in series is limited by protocol timing and device specifications.

---

### Design Workflow

```mermaid
flowchart TD
    A["Plan the network: node list, cable route, baud rate"] --> B{"Can the route be one continuous line?"}
    B -- "Yes" --> C["Use a daisy-chain trunk with a terminator at each physical end"]
    B -- "No, branches are needed" --> D{"Is each branch within the stub length guideline?"}
    D -- "Yes" --> E["Allow short stubs and keep the stub count low"]
    D -- "No" --> F["Use repeaters or a hub so each branch is its own terminated segment"]
    C --> G{"Total unit load at most 32?"}
    E --> G
    F --> G
    G -- "No" --> H["Use fractional-UL transceivers or split into more segments"]
    G -- "Yes" --> I{"Length within the data rate guideline and protocol limits?"}
    H --> I
    I -- "No" --> J["Lower the baud rate, shorten the trunk, or add a repeater"]
    I -- "Yes" --> K["Check driver load with terminators and bias, then verify on the installed bus"]
    J --> K
```

---

### Verification and Troubleshooting

#### Measurements

**With the bus powered down**

- Measure resistance between the two signal lines at any node. Two 120 Ω terminators give about 60 Ω, and receiver inputs and bias networks reduce this slightly. A reading near 120 Ω means one terminator is missing, and a reading near 40 Ω suggests three.
- Check continuity of each trunk conductor end to end, including through connectors and junction boxes.
- Measure the actual trunk length and list every stub with its length.

**With the bus powered**

- Use an oscilloscope with differential probing at the driver end and at the far end. Look for ringing, overshoot, and inverted bumps at the delays that correspond to stub positions.
- A **time-domain reflectometer (TDR)** on the idle, disconnected cable locates stubs, mid-line terminators, and breaks by distance.
- Confirm the idle differential voltage set by the bias network is as designed at the farthest node.

#### Symptom Guide

| Symptom | Likely topology cause | Check |
| --- | --- | --- |
| Errors at high baud rates, fewer at low baud rates | Long stub or missing terminator | TDR or scope at the far end, stub list, terminator resistance |
| Works with some nodes, fails when a specific node is added | That node sits on a long stub, or has an enabled terminator | Stub length and terminator jumpers |
| Bus fails when a node is unplugged | Daisy-chain continuity broken through the node | Use bus-through connectors or taps with short stubs |
| Reflections of about one third amplitude | Mid-line terminator or long stub | Power-off resistance and cable layout |
| Reduced amplitude at far nodes | Too many terminators, too many unit loads, or long thin cable | Load calculation, terminator count, loop resistance |
| Intermittent errors in a star or ring layout | Unterminable topology | Replace with a hub or repeater-based layout |
| Errors after adding many nodes | Total UL above 32, or cable loading | Weighted UL sum, node spacing |
| Driver runs hot | Total load too low (extra terminators or bias networks) | Count terminators and bias sources |

---

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Wiring a star of equal-length arms | Open ends and unavoidable reflections | Use a hub or repeater, one terminated segment per arm |
| Putting a terminator on a stub end | Mid-line shunt, about $-1/3$ reflection | Terminate only the trunk ends |
| Terminating every node | Driver load far below 54 Ω | Two terminators only |
| Leaving the old end terminator in place after extending the bus | Mid-line terminator | Move the terminator to the new end |
| Using long drops "because the baud rate is low" with a fast transceiver | Edge time still short, reflections remain | Size stubs from rise time, not baud rate |
| Counting devices instead of unit loads | Overloaded bus | Sum fractional unit loads |
| Assuming 256 nodes just because the transceivers are 1/8 UL | Other limits (driver load, timing, protocol) are ignored | Check all limits |
| Wiring a passive ring | No termination point | Use a linear bus, or active ring devices designed for it |
| Mixing slew-limited and fast transceivers without checking the fastest edge | Stub limits set by the fastest driver | Use the shortest rise time on the bus |
| Mid-bus terminator on a junction box | Partial reflection | Remove it from non-end positions |

---

**Conclusion**

A reliable RS-485 network is a linear bus with exactly two terminators at its physical ends, short or zero-length stubs sized from the transceiver's edge time, and a total unit load of at most 32. Anything that needs branches, a star, or more devices should be split into separate terminated segments with repeaters, hubs, or isolated converters. Protocol limits, cable loss, driver loading, and timing also bound the design, so the numbers here should be confirmed with datasheets, the protocol installation guideline, and measurements on the installed bus.

**Related Topics**

- RS-485 termination, biasing, and fail-safe design
- Transmission line theory, reflection lattice diagrams, and TDR measurement
- RS-485 grounding, isolation, and surge protection
- RS-485 transceiver selection: slew rate, fractional unit load, and fault protection
- Repeaters, hubs, and isolated RS-485 converters
- Cable selection: impedance, capacitance, gauge, and shielding
- Modbus RTU, PROFIBUS DP, and BACnet MS/TP installation guidelines
- Four-wire full-duplex RS-485 and RS-422 networks
- Bus timing: turnaround, polling cycles, and repeater latency
- Fiber-optic serial links and industrial redundant ring technologies