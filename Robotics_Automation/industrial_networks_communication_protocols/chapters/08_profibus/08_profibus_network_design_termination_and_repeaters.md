## PROFIBUS Network Design, Termination, and Repeaters


### Introduction

Designing a PROFIBUS network means choosing a topology, baud rate, cable, termination scheme, and repeater or optical structure so that every station communicates reliably within its timing budget. The rules apply to the RS-485 transmission technology used by DP and FMS (IEC 61158 Type 3, IEC 61784-1 CPF 3). PA segments using MBP have their own rules, which are noted where they differ.

| Design decision | Main influence |
| --- | --- |
| **Baud rate** | Maximum segment length, cycle time, tolerance for stubs |
| **Segment structure** | Node count per segment (32 maximum), need for repeaters |
| **Termination** | Signal integrity, reflection suppression, idle-state bias |
| **Repeaters and optical link modules (OLM)** | Network extension, topology flexibility, added delay |
| **Bus parameters** | Slot time, target rotation time, and other timing values that must reflect the topology |
| **Cabling and grounding** | EMC robustness and maintainability |

**Key Points**

- A **segment** is a section of RS-485 cable between two terminations. It holds at most **32 nodes**, counting masters, slaves, and repeaters.
- The network as a whole is limited to **126 addresses** (0 to 125) regardless of the number of segments.
- Limits below are typical values from the standard and PI installation guidelines. Actual limits depend on cable, devices, and installation, so verify against the current PI guideline and device documentation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Segmented RS-485 Network with Repeater (svg_diagram)</text>
<rect x="30" y="100" width="60" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="60" y="124" text-anchor="middle" fill="#111111">Master</text>
<rect x="130" y="100" width="60" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="160" y="124" text-anchor="middle" fill="#111111">Slave</text>
<rect x="230" y="100" width="60" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="260" y="124" text-anchor="middle" fill="#111111">Slave</text>
<line x1="30" y1="120" x2="290" y2="120" stroke="#166534" stroke-width="2" stroke-dasharray="2 0" />
<rect x="14" y="146" width="28" height="18" fill="#f3e8ff" stroke="#6b21a8" />
<text x="28" y="159" text-anchor="middle" fill="#111111" font-size="10">T</text>
<rect x="278" y="146" width="28" height="18" fill="#f3e8ff" stroke="#6b21a8" />
<text x="292" y="159" text-anchor="middle" fill="#111111" font-size="10">T</text>
<text x="160" y="84" text-anchor="middle" fill="#166534">Segment 1 (max 32 nodes)</text>
<rect x="330" y="95" width="80" height="50" fill="#e5e7eb" stroke="#374151" />
<text x="370" y="117" text-anchor="middle" fill="#111111">Repeater</text>
<text x="370" y="133" text-anchor="middle" fill="#111111">(counts as node)</text>
<line x1="290" y1="120" x2="330" y2="120" stroke="#166534" stroke-width="2" />
<line x1="410" y1="120" x2="450" y2="120" stroke="#166534" stroke-width="2" />
<rect x="450" y="100" width="60" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="480" y="124" text-anchor="middle" fill="#111111">Slave</text>
<rect x="550" y="100" width="60" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="580" y="124" text-anchor="middle" fill="#111111">Slave</text>
<rect x="650" y="100" width="60" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="680" y="124" text-anchor="middle" fill="#111111">Slave</text>
<line x1="450" y1="120" x2="710" y2="120" stroke="#166534" stroke-width="2" />
<rect x="440" y="146" width="28" height="18" fill="#f3e8ff" stroke="#6b21a8" />
<text x="454" y="159" text-anchor="middle" fill="#111111" font-size="10">T</text>
<rect x="698" y="146" width="28" height="18" fill="#f3e8ff" stroke="#6b21a8" />
<text x="712" y="159" text-anchor="middle" fill="#111111" font-size="10">T</text>
<text x="580" y="84" text-anchor="middle" fill="#166534">Segment 2 (max 32 nodes)</text>

<text x="380" y="220" text-anchor="middle" fill="`#111111`">T = powered bus termination at each segment end (390 / 220 / 390 ohm)</text>

<text x="380" y="242" text-anchor="middle" fill="`#111111`">The repeater is a node on both segments and regenerates signal shape and timing</text>

<text x="380" y="264" text-anchor="middle" fill="`#374151`">Total network limit: 126 addresses, repeaters do not have addresses</text>

</svg>

---

### Design Fundamentals

#### Baud Rate Selection

The baud rate is one value for the whole network (every segment behind repeaters shares it, apart from special couplers). Higher rates shorten the cycle time but reduce the allowed cable length and stub tolerance.

| Baud rate | Max segment length (Type A) | Typical use |
| --- | --- | --- |
| 9.6, 19.2, 45.45, 93.75 kbit/s | 1200 m | Long distances, PA segment couplers (93.75 kbit/s) |
| 187.5 kbit/s | 1000 m | Medium distances |
| 500 kbit/s | 400 m | Medium machines |
| 1.5 Mbit/s | 200 m | Common factory automation rate |
| 3, 6, 12 Mbit/s | 100 m | Fast drives, isochronous mode |

Choose the highest rate that all devices support (`*_supp` keywords in the GSD files), that the cable length allows, and that the topology can tolerate. Rates of 3 Mbit/s and above call for connectors with built-in inductances, no stubs, and careful termination.

The propagation delay of a segment follows from the cable length and the velocity factor:

$$t_{prop} = \frac{L}{v_p}, \qquad v_p \approx 0.66\,c \approx 2 \times 10^{8}\ \text{m/s (cable dependent)}$$

For 200 m, $t_{prop} \approx 1\ \mu\text{s}$, which is about 1.5 bit times at 1.5 Mbit/s and 12 bit times at 12 Mbit/s. This delay must be included in the slot time.

#### Cable Type A

| Parameter | Typical value |
| --- | --- |
| Construction | Shielded twisted pair |
| Characteristic impedance | 135 to 165 ohm (nominal 150 ohm) |
| Capacitance | Below 30 pF/m |
| Loop resistance | Below 110 ohm/km |
| Conductor cross-section | About 0.34 mm² (22 AWG) |
| Jacket | Violet (standard for DP) |

Older Type B cable is not recommended for new installations. Use only cable specified for PROFIBUS, because generic twisted pair often has the wrong impedance and causes reflections.

#### Topology Rules

| Topology | Feasibility | Notes |
| --- | --- | --- |
| **Line (linear bus)** | Preferred | One trunk with terminated ends. Every device connects through the connector's in/out terminals. |
| **Tree or star (copper)** | Only with repeaters | Each branch becomes its own terminated segment |
| **Spur lines (stubs)** | Avoid | Tolerated only at low rates and short lengths |
| **Ring or redundant ring** | Only with optical link modules or special repeaters | Provides cable-break redundancy |
| **Optical star or line** | Yes, with OLMs | For long distances and EMC-critical environments |

#### Stub (Spur) Rules

Spurs create impedance discontinuities and reflections. Guidance:

| Baud rate | Spur guidance |
| --- | --- |
| Up to 93.75 kbit/s | Short spurs tolerated within the guideline's cumulative length limit |
| 187.5 kbit/s to 1.5 Mbit/s | Limited length per spur and per segment (decreasing with rate), so avoid them where possible |
| Above 1.5 Mbit/s | **No spurs.** Use connectors with in/out terminals and a separate programming device socket |

The exact allowed lengths depend on the rate and the guideline edition, so consult the current PI installation guideline. A programming device (PG) is best attached at a connector with an additional socket, and never through a long plug-in cable that is left permanently connected.

---

### Bus Termination

#### Why Termination Is Needed

RS-485 lines behave as transmission lines at PROFIBUS rates. Without matching termination, signals reflect at cable ends and distort the waveform. In addition, when no station is transmitting, the line must rest at a defined idle level (binary 1, line B positive relative to line A), otherwise noise can be read as characters.

#### Standard Termination Network

Each end of every RS-485 segment carries this network:

```text
        VP (+5 V, pin 6)
|
        390 ohm
|
          +------ B (pin 3)  RxD/TxD-P
|
        220 ohm
|
          +------ A (pin 8)  RxD/TxD-N
|
        390 ohm
|
        DGND (pin 5)
```

| Component | Function |
| --- | --- |
| 390 ohm pull-up to VP | Biases line B high in the idle state |
| 220 ohm between A and B | Matches the cable impedance (approximately) |
| 390 ohm pull-down to DGND | Biases line A low in the idle state |

The idle differential voltage follows from the divider formed by the three resistors:

$$V_{idle} = V_P \cdot \frac{220}{390 + 220 + 390} = 5\ \text{V} \cdot 0.22 = 1.1\ \text{V}$$

This is idealized, since the cable resistance and the load of the other stations reduce it slightly, but it shows that the network holds the idle state above the receiver threshold (200 mV for RS-485).

The equivalent load of one terminator seen by the drivers is:

$$R_{term} = 220\ \Omega \parallel (390 + 390)\ \Omega \approx 171.6\ \Omega$$

Two terminators in parallel across the line therefore present about 86 ohm, which is the load the drivers must handle.

#### Termination Rules

| Rule | Reason |
| --- | --- |
| Terminate **exactly two points** per segment, the two physical ends | Three or more terminators overload the drivers and lower the amplitude. A missing terminator causes reflections and a floating idle level. |
| Never terminate intermediate stations | The extra load distorts the signal |
| The terminator must be **powered** | The pull-up and pull-down resistors need VP (+5 V) and DGND. If the station that supplies them is off, termination is lost. |
| Supply the termination from a reliable source | Use active terminators with their own supply, or ensure the end stations are always powered |
| Use a connector's terminator switch instead of loose resistors | Switchable terminators avoid wiring errors, and the switch position is visible |
| Treat a repeater's segment side as a segment end | Each segment needs its own two terminations |

#### Terminator Types

| Type | Description | Comments |
| --- | --- | --- |
| **Connector with switchable terminator** | Integrated network activated by a slide switch | Most common. The terminator is powered from pin 6 and pin 5 of the device it is plugged into. |
| **Active terminator (standalone)** | Terminator with its own power input or supply | Keeps termination alive when end devices are switched off |
| **Repeater with integrated termination** | Termination on each repeater port, often switchable | Powered by the repeater |
| **Discrete resistor termination** | Resistors soldered or clamped at the last device | Not recommended, since errors are easy to make |

**Example: Effect of termination errors**

| Error | Typical symptom |
| --- | --- |
| Terminator switched on at a middle node | Reduced amplitude. Works at low rates, fails at 12 Mbit/s or shows sporadic dropouts. |
| End terminator off or the end device unpowered | Reflections and unstable idle level. Errors correlate with switching devices on or off. |
| Terminator supply pin (pin 6) missing in a custom cable or device | Termination without bias, which yields noise-induced telegram errors |
| Both terminators on one side | The far end reflects, so distant stations have errors |

---

### Repeaters

#### Function

An RS-485 repeater receives a signal on one port, regenerates its amplitude, edges, and timing, and retransmits it on the other port. It is a **bit-level** device and is transparent to the protocol.

| Property | Description |
| --- | --- |
| Signal regeneration | Restores amplitude and edge shape, so cable attenuation and distortion do not accumulate |
| Segment isolation | Each side is a separate segment with its own 32-node limit, terminators, and length limit |
| Direction control | Automatic, detected from the start bit, or with an RTS-style control signal (`Repeater_Ctrl_Sig` in the GSD describes the signal type for devices) |
| Galvanic isolation | Available in some models (isolated segment sides) |
| Topology enablement | Trees, stars, and branches on copper cabling |
| Address | A repeater has **no PROFIBUS address** |

#### Node Counting

A repeater counts as **one node on each connected segment**. A segment can therefore hold 31 other stations plus one repeater (or 30 plus two repeaters at its ends).

$$N_{stations,seg} + N_{repeaters,seg} \le 32$$

The network as a whole still allows only 126 addresses, so adding repeaters cannot increase the number of stations beyond that.

**Example:** A line has a master and 28 slaves in segment 1, then a repeater to segment 2 with 30 slaves. Segment 1 has 29 stations plus 1 repeater = 30 nodes (allowed). Segment 2 has 30 slaves plus 1 repeater = 31 nodes (allowed). The total is 59 stations, all addressable.

#### Delay and Cascading

Each repeater adds a delay of a few bit times (typically about 2 to 4 bit times per repeater, device dependent), and the delay accumulates in series.

| Aspect | Guidance |
| --- | --- |
| Repeaters in series | Guidance commonly cites up to 9 repeaters in a path. Some references limit this to 3 at the highest rates, and the practical limit depends on the timing budget. Verify with the guideline and the vendor. |
| Effect on timing | The slot time $T_{SL}$, the maximum station delay $\max T_{SDR}$, and related parameters must include the repeater delays. |
| Effect on cycle time | Delays add to every exchange, because a request and a response each pass every repeater on the path. |

$$T_{delay,path} = 2 \cdot \left( N_{rep} \cdot t_{rep} + \frac{L_{total}}{v_p} \right)$$

The factor of 2 covers the round trip (request and response). The engineering tool normally receives the number of repeaters as an input and adjusts the bus parameters. If the tool does not model them, the slot time may be too short, so slaves appear to time out under load.

**Example (illustrative):** A path has 3 repeaters at about 3 bit times each and 350 m of total cable at 1.5 Mbit/s ($t_{bit} = 0.667\ \mu\text{s}$).

- Repeater delay: $3 \times 3 = 9$ bit times $= 6.0\ \mu\text{s}$
- Cable delay: $350 / (2 \times 10^{8}) = 1.75\ \mu\text{s}$, which is about 2.6 bit times
- Round trip: $2 \times (6.0 + 1.75) = 15.5\ \mu\text{s}$, about 23 bit times

The slot time must exceed the sum of these delays and the other terms (request, slave delay, response).

#### Repeater Applications

| Use | Notes |
| --- | --- |
| **Extend length** | Beyond one segment's limit at a given rate |
| **Add nodes** | Beyond 32 per segment |
| **Create branches (tree or star)** | For distributed machinery or building layouts |
| **Isolate a section** | Isolated repeaters break ground loops, or separate a noisy section |
| **Convert copper to fiber** | Some repeaters or OLMs interface to optical media |
| **Isolate faults** | Some repeaters can partition a faulty segment, for example a short circuit |

```mermaid
flowchart LR
    M["Master"] --- S1["Slave 1"]
    S1 --- S2["Slave 2"]
    S2 --- R1["Repeater 1"]
    R1 --- S3["Slave 3"]
    R1 --- R2["Repeater 2"]
    R2 --- S4["Slave 4"]
    R2 --- S5["Slave 5"]
    subgraph SEG1["Segment 1: terminators at both ends"]
        M
        S1
        S2
    end
    subgraph SEG2["Segment 2: terminators at both ends"]
        S3
    end
    subgraph SEG3["Segment 3: terminators at both ends"]
        S4
        S5
    end
```

In a real tree, each repeater port defines a segment with its own two terminations. A repeater in the middle of a line, such as between segments 1 and 2 above, terminates each side at the repeater, so the repeater's ports serve as the segment ends.

---

### Optical Networks

Fiber optic transmission extends distance, gives galvanic isolation and EMC immunity, and supports ring redundancy. An **Optical Link Module (OLM)** converts between RS-485 and optical signals.

| Fiber | Typical range | Application |
| --- | --- | --- |
| Plastic (POF) | Up to about 50 m | Short links inside machines |
| PCF/HCS | Up to about 300 m | Medium links |
| Multimode glass | Up to about 2 to 3 km | Plant backbones |
| Single-mode glass | Tens of kilometers | Long distances |

| Optical topology | Description | Notes |
| --- | --- | --- |
| **Star** | OLMs branch from a central OLM | Simple fault isolation |
| **Line** | OLMs chained | A powered-off node may interrupt the line unless bypassed |
| **Ring** | OLMs in a closed loop | A single cable break is bridged by reconfiguration |
| **Redundant ring** | Dual rings with monitoring | Higher availability. Reconfiguration time is vendor dependent. |

Fiber and OLM delays must be added to the timing budget:

$$t_{fiber} = \frac{L}{v_g}, \qquad v_g \approx 2 \times 10^{8}\ \text{m/s}$$

About 5 µs per kilometer, which is more than 7 bit times at 1.5 Mbit/s. Rings with many OLMs accumulate significant delay, so the tool must use the manufacturer's values.

---

### Bus Parameters and Timing Impact

The engineering tool computes a bus parameter set that must be **identical on all masters**. The network design determines several of these values.

| Parameter | Meaning | Topology influence |
| --- | --- | --- |
| $T_{SL}$ | Slot time: maximum wait for a response | Increases with cable length, repeaters, and OLMs |
| $\min T_{SDR}$, $\max T_{SDR}$ | Range of responder delay | Set from device data. Repeaters can influence the effective values seen by the master. |
| $T_{SET}$, $T_{QUI}$ | Setup and quiet times | Increase where repeaters or slow transceivers need them |
| $T_{TR}$ | Target token rotation time | Sized from the number of masters and slaves, and telegram lengths |
| G | GAP update factor | Trade-off between ring join time and overhead |
| HSA | Highest station address for active stations | A lower value shortens GAP scanning |
| Max retry limit | Repetitions before a station is declared failed | Higher limits mask transient errors but delay failure detection |

The slot time must cover the whole path:

$$T_{SL} \ge T_{SDR,max} + T_{req} + T_{resp} + T_{delays} + \text{margin}$$

**Example:** Repeaters and OLMs added to a working network without recomputing the bus parameters are a common cause of new, intermittent "station failed" events, because $T_{SL}$ becomes too short. After any topology change, regenerate the parameters in the engineering tool.

---

### Grounding, Shielding, and Cable Routing

| Practice | Rationale |
| --- | --- |
| Connect the cable shield to the equipotential system at **every device**, with a large-area, low-inductance connection | High-frequency shielding and low transfer impedance |
| Provide **potential equalization** between all parts of the installation (a parallel bonding conductor where needed) | Prevents shield currents from ground potential differences |
| Avoid long "pigtail" shield connections | They add inductance and lose effectiveness at high frequency |
| Use isolating repeaters or fiber between buildings or where potential differences exist | Prevents ground loops and lightning-induced damage |
| Route the bus cable **separately from power cables** | Reduces coupling. Follow guideline distances, typically at least 20 cm from unshielded power cables, more for high-power conductors. |
| Cross power cables at **right angles** | Minimizes coupling |
| Use metal cable trays with separated compartments | Extra shielding and mechanical protection |
| Add surge protection at building transitions and exposed runs | Protects the transceivers |
| Keep the cable's minimum bending radius | Prevents impedance changes and conductor damage |

The plant's own grounding concept takes precedence. Some sites use single-ended grounding with capacitive coupling elsewhere, so follow the site standard.

---

### Design Procedure

1. **Collect requirements:** Number of stations, physical layout, required cycle time, environment (EMC, hazardous areas, outdoor), and availability needs.
2. **Choose the baud rate:** The highest rate supported by all GSDs and permitted by the cable length and the topology. Reduce the rate if spurs or long lines are unavoidable.
3. **Define the segments:** Divide the network so that each segment respects the length limit for the rate and holds at most 32 nodes, including repeaters.
4. **Choose the topology:** Prefer a single line. Use repeaters for trees and stars, and OLMs for long distances, EMC-critical areas, or rings.
5. **Plan termination:** Identify the two end points of each segment. Choose switchable-terminator connectors or active terminators, and ensure the supply is always present.
6. **Assign addresses:** Unique addresses 0 to 125. Keep masters at low addresses, use a low HSA, and reserve some addresses for engineering tools.
7. **Select components:** PROFIBUS-rated cable, connectors with terminator switches (and inductances for high rates), repeaters, and OLMs.
8. **Define grounding and routing:** Apply the shield connection and separation rules.
9. **Compute the bus parameters:** Enter repeaters, OLMs, and cable lengths into the tool, and verify the resulting cycle time.
10. **Document:** Record the topology, cable lengths, addresses, terminator locations, repeater positions, and the bus parameter set.
11. **Commission and measure:** Test each segment before and after connecting devices, and store the measurements as a baseline.

**Example design.** A packaging line has 1 PLC, 40 slave devices spread over 260 m, and drives that need a fast cycle.

- Rate: 1.5 Mbit/s is chosen. A 260 m line exceeds the 200 m limit at this rate.
- Segmentation: Split into two segments with a repeater at about 130 m. Each segment holds 20 slaves plus the repeater (and the master on segment 1), all below 32 nodes.
- Termination: Four terminated points in total, two per segment. The repeater ports provide the terminators at the repeater side.
- Timing: The tool receives one repeater and 260 m of cable, and it recomputes $T_{SL}$ and the other parameters.
- Check: Estimated cycle time is compared with the requirement. If it is too long, options are fewer slaves per master, larger blocks per slave, or a second master or DP/DP coupler.

```python
# Illustrative network planning check for a PROFIBUS DP RS-485 design.
# Educational sketch only: limits come from the PI guideline and device data.

MAX_LEN_M = {9600: 1200, 19200: 1200, 45450: 1200, 93750: 1200,
             187500: 1000, 500000: 400, 1500000: 200,
             3000000: 100, 6000000: 100, 12000000: 100}

def check_segment(baud, length_m, stations, repeaters_on_segment):
    issues = []
    if length_m > MAX_LEN_M[baud]:
        issues.append(f"length {length_m} m exceeds {MAX_LEN_M[baud]} m at {baud} bit/s")
    nodes = stations + repeaters_on_segment
    if nodes > 32:
        issues.append(f"{nodes} nodes exceeds 32")
    return issues or ["ok"]

def path_delay_us(baud, n_rep, rep_bits, length_m, vp=2e8):
    t_bit = 1e6 / baud
    return 2 * (n_rep * rep_bits * t_bit + (length_m / vp) * 1e6)

if __name__ == "__main__":
    print(check_segment(1_500_000, 130, stations=21, repeaters_on_segment=1))
    print(check_segment(1_500_000, 260, stations=41, repeaters_on_segment=0))
    print(f"{path_delay_us(1_500_000, 1, 3, 260):.1f} us round-trip delay")
```

---

### Commissioning and Measurement

| Step | Method | Expected result |
| --- | --- | --- |
| Visual inspection | Check connectors, A/B wiring, terminator switches, and shield clamps | Terminators ON only at segment ends, A and B not swapped |
| Cable test (power off) | Continuity, shield continuity, short-circuit, and insulation checks | No shorts. Conductors and shield intact. |
| Termination check | Measure resistance A to B with the terminators powered, or use a bus tester | Two terminators per segment, resistance consistent with the network |
| Segment test with a tester | Measure amplitude, rise and fall times, reflections, and jitter at each station | Values within the tester's limits. No reflections beyond thresholds. |
| Station check | Verify that every station reaches data exchange, and read the diagnostic counters | No retries or repeated telegrams |
| Baseline | Store the measurement report with the project | Reference for later fault finding |

**Key Points**

- Measure with the network in its normal operating state, including drives switching, because EMC problems often appear only under load.
- Repeat the measurement after any change of cable, connector, repeater, or termination.
- Instrument limits and acceptance values vary by tester manufacturer, so use the tester's guidance and the PI commissioning guideline.

---

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Stations drop out intermittently, worse at high baud rates | Missing or extra terminator, spur too long, poor connector, ground loop | Verify termination points, remove spurs, use active terminators, and measure the signal |
| Network works with the PG connected but fails without it | The PG's own termination or loading changes the bus | Re-check the terminators, and check that the PG connection is not acting as a terminator or stub |
| New repeater causes sporadic timeouts | Bus parameters not recomputed, delay exceeds $T_{SL}$ | Enter the repeater in the tool and download new parameters |
| Errors correlate with drive or contactor operation | EMC coupling, shield connection defects, cable routed near power cables | Improve separation and shield bonding, and check the equipotential system |
| One segment dead after a device is switched off | Terminator powered from that device | Use an active terminator or a permanently powered end station |
| Signal amplitude too low | Too many nodes, cable too long, extra terminator, wrong cable | Count nodes, reduce the length or baud rate, and check terminators and cable type |
| A/B swapped at one device | Miswired connector | Inspect the wiring, since swapped lines can disturb the whole bus |
| Address conflicts | Duplicate addresses across segments | Scan with a class 2 master or an analyzer |
| Long cycle times after expansion | Added slaves and repeater delay, low baud rate | Recompute the parameters, and consider a higher rate, larger data blocks, or a second master |

**Tools:** Handheld bus testers (termination, signal quality, topology, and topology mapping), protocol analyzers, oscilloscopes with differential probes, and the master's diagnostic buffer.

**Key Points**

- Most PROFIBUS faults are physical: termination, shielding, cable quality, connector wiring, and grounding.
- After every topology change, update the documentation and the bus parameters.
- Values and limits differ between component vendors and standard editions, so treat the tables as planning aids.

---

### PA Segment Notes

The MBP-based PROFIBUS PA segment follows different rules, in summary:

| Aspect | RS-485 (DP) | MBP (PA) |
| --- | --- | --- |
| Termination | 390 / 220 / 390 ohm, powered | 100 ohm plus 1 µF at both trunk ends |
| Nodes per segment | 32 | Up to 32 by protocol, fewer in practice because of the current budget |
| Spurs | Avoided | Allowed with length limits by the number of spurs |
| Repeaters | Used to extend the network | Not used. Segments are coupled to DP through segment couplers or DP/PA links. |
| Power | Not on the bus | On the bus |

---

### Conclusion

A reliable PROFIBUS network results from disciplined, conservative design: a baud rate matched to the cable length, segments of at most 32 nodes, exactly two powered terminations per segment, no spurs at high rates, repeaters and optical modules used deliberately with their delays entered into the bus parameters, and careful shielding, grounding, and cable routing. Commissioning with measurements and keeping the documentation up to date turn the design into a maintainable installation.

**Related Topics**

- PROFIBUS Physical Layer: RS-485 Signaling and Cable Specification
- Bus Parameter Calculation (Slot Time, Target Rotation Time, GAP Factor, HSA)
- Optical Link Modules and Redundant Ring Topologies
- PROFIBUS Installation Guidelines: Grounding and EMC
- Handheld Bus Testers and Signal Quality Analysis
- Segment Couplers and DP/PA Link Design
- Troubleshooting Intermittent Slave Failures
- Migration from PROFIBUS to PROFINET