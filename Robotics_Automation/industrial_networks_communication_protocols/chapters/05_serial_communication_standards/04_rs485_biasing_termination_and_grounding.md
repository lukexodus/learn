## RS-485 Biasing, Termination, and Grounding


Three installation practices determine whether an RS-485 bus is reliable in the field: **biasing** (forcing a defined idle state when no driver is active), **termination** (matching the line impedance to suppress reflections), and **grounding** (keeping common-mode voltages inside the receiver range and controlling ground-loop currents and shield behavior). RS-485 (TIA/EIA-485-A) defines only the driver and receiver electrical characteristics. Bias, termination, and grounding are left to application guidance such as **TIA TSB-89-A** and to protocol installation guides (for example, PROFIBUS and BACnet MS/TP). Errors in these three areas are among the most common causes of intermittent faults on industrial multidrop buses.

### Terminology

- **Differential voltage ($V_{AB}$):** $V_A - V_B$, the quantity the receiver evaluates against its ±200 mV threshold.
- **Common-mode voltage ($V_{CM}$):** $(V_A + V_B)/2$ relative to the receiver's local ground. The RS-485 receiver operating range is −7 V to +12 V.
- **Idle state:** The mark condition (logic 1), which on the RS-485 convention corresponds to $V_A - V_B \le -200$ mV at the receiver.
- **Fail-safe bias:** Resistors (or receiver design) that force the idle state when all drivers are tri-stated, or the bus is open or shorted.
- **Characteristic impedance ($Z_0$):** The impedance of the cable as a transmission line, commonly 120 Ω for RS-485 cable.
- **Trunk / stub:** The main terminated cable run and a short branch from it to a node.
- **Unit load (UL):** Reference receiver input resistance of 12 kΩ. The standard's limit is 32 UL per segment.
- **Ground potential difference (GPD):** The voltage between the local grounds of two nodes.
- **Reference (signal common) conductor:** A conductor run alongside the pair to tie node references together.
- **Galvanic isolation:** Separation of bus-side and logic-side grounds and supplies by an isolation barrier.

### Why the Three Topics Interact

```mermaid
flowchart TD
    A[RS-485 bus reliability] --> B[Termination]
    A --> C[Biasing]
    A --> D[Grounding and shielding]
    B --> B1[Suppresses reflections at both trunk ends]
    B --> B2[Sets the driver load to about 60 ohm]
    C --> C1[Defines idle level when all drivers are off]
    C --> C2[Adds DC load and reduces differential swing]
    D --> D1[Keeps common-mode within -7 V to +12 V]
    D --> D2[Controls ground-loop current and noise]
    B2 --> X[Total driver load and swing margin]
    C2 --> X
    D1 --> Y[Receiver operating window]
```

- Termination and bias are electrically coupled. The bias resistors sit in parallel with the terminations and the receiver input resistances, so the same network sets both idle voltage and driver load.
- Grounding determines the common-mode voltage that the receivers see. Bias resistors that are referenced to a local ground and supply also shift the bus common-mode level.

### Termination

#### Purpose and Principle

A signal edge that reaches an impedance discontinuity is partly reflected. The reflection coefficient at a load $Z_L$ on a line of impedance $Z_0$ is:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

- Matched termination ($Z_L = Z_0$) gives $\Gamma = 0$ and no reflection.
- An open, unterminated end gives $\Gamma = +1$, so the reflected edge adds to the incident edge and causes ringing and overshoot.
- A short gives $\Gamma = -1$.

For RS-485, the trunk is terminated at **both ends** because any node may transmit and the signal travels in both directions along the bus.

#### Rules for Terminating

| Rule | Detail |
| --- | --- |
| Number of terminations | Exactly two, at the two electrically farthest ends of the trunk |
| Value | Approximately equal to the cable $Z_0$. Typically 120 Ω for RS-485 cable |
| Location | Directly across the A/B pair at the end node (not at intermediate nodes) |
| Combined load | Two 120 Ω resistors in parallel give 60 Ω, plus the receiver input resistances |
| Intermediate nodes | Termination must be disabled or absent |
| Stubs | Kept short. Stubs act as unterminated lines |

The standard's driver test load of 54 Ω (two 108 Ω... in effect, roughly two 120 Ω terminations in parallel with loaded receivers) represents this doubly terminated bus, and the driver must deliver at least 1.5 V differential into it.

#### When Termination Is Needed

Termination is required when the cable's electrical length is significant compared with the signal's transition time. A common rule of thumb terminates when the one-way propagation delay exceeds roughly one-third of the driver rise time. [Inference] Guidelines differ between references, and some use one-fourth or one-sixth.

The one-way delay is:

$$t_{pd} = \frac{L}{\text{NVP} \times c}$$

**Example**

Deciding whether to terminate a 100 m run.

- Cable NVP = 0.66, so $v_p = 0.66 \times 3 \times 10^8 = 1.98 \times 10^8$ m/s
- $t_{pd} = 100 / 1.98 \times 10^8 \approx 0.505\ \mu s$
- Driver rise time $t_r = 10$ ns for a fast transceiver: $t_r/3 \approx 3.3$ ns

**Output**

The 505 ns delay far exceeds 3.3 ns, so termination is required with a fast transceiver. With a slew-rate-limited transceiver (rise time on the order of hundreds of ns) at 9600 baud, the same bus tolerates missing termination in many cases, but termination still improves margin in electrically noisy plants. The critical quantity is edge rate, not baud rate, so a low baud rate does not remove the reflection risk when the transceiver has fast edges.

#### Termination Types

| Type | Circuit | Advantages | Drawbacks |
| --- | --- | --- | --- |
| DC (parallel) | Single resistor equal to $Z_0$ across A/B | Simple, effective | Draws continuous DC current and loads the driver. Interacts with bias |
| AC (RC) | Resistor equal to $Z_0$ in series with a capacitor (for example, 120 Ω and 1 nF) | No DC current, so bias level is preserved | Effective only for edges faster than the RC time constant. Slower signals are effectively unterminated |
| Thevenin / split | Two resistors with their center tapped to a capacitor to ground | Reduces common-mode noise on the line | More parts. The capacitor must suit the ground reference |
| Switchable | Terminator with a DIP switch or jumper | Convenient in field devices | Easy to leave enabled on intermediate nodes |

**Key Points**

- **Terminating too much** (more than two terminators, or termination on middle nodes) overloads the driver, and the differential swing can fall below the 200 mV receiver threshold at distant nodes. Three or more 120 Ω terminations in parallel present 40 Ω or less.
- Matching to the actual cable impedance matters, but tolerance is generous. A 120 Ω terminator on a 100 Ω cable produces a small reflection, and the effect is usually acceptable. [Inference]
- Several industrial protocols define a **specific termination network** (for example, PROFIBUS specifies terminating resistors together with pull-up and pull-down resistors in the connector). Protocol documents override generic values.

#### Stub Length

An unterminated stub reflects the edge back toward the trunk. A guideline limits stub length so the round-trip stub delay is a small fraction of the edge time. In practice this means stubs are kept to a few centimeters at high data rates, and typically below about 0.3 m for moderate rates, with longer stubs tolerated at low baud rates and slow edges. [Inference] The allowed stub length depends on edge speed, cable, and the protocol specification.

### Biasing

#### Why Bias Is Needed

Between transmissions on a half-duplex bus, every driver is tri-stated. With termination across the pair, the differential voltage collapses toward 0 V. Because the receiver thresholds are ±200 mV, the output in that band is undefined, and noise can be interpreted as a start bit, producing spurious characters, framing errors, or false frames.

Bias forces the idle line to the mark state:

- **Line B** (the idle-high side, following the D+ / B convention) pulled toward $V_{CC}$
- **Line A** (D− / A) pulled toward ground

This creates a positive $V_B - V_A$, meaning $V_A - V_B$ is negative, which is the mark state.

#### Bias Network Calculation

For a bias network with pull-up $R_{pu}$ on line B and pull-down $R_{pd}$ on line A, $R_{pu} = R_{pd} = R_b$, and an equivalent load $R_{eq}$ across the pair (terminations in parallel with receiver input resistances):

$$V_{bias} = V_{CC} \cdot \frac{R_{eq}}{2R_b + R_{eq}}$$

The required bias resistance for a target idle voltage is:

$$R_b = \frac{R_{eq}}{2}\left(\frac{V_{CC}}{V_{bias}} - 1\right)$$

The common-mode voltage created on an idle bus is approximately $V_{CC}/2$ when the two bias resistors are equal.

The DC current drawn from the supply by the bias string is:

$$I_{bias} = \frac{V_{CC}}{2R_b + R_{eq}}$$

**Example**

Design of a bias network for a 5 V bus with two 120 Ω terminations and 32 receivers at 12 kΩ.

- Termination parallel: $120 \parallel 120 = 60\ \Omega$
- Receiver parallel: $12\ \text{k}\Omega / 32 = 375\ \Omega$
- $R_{eq} = \dfrac{60 \times 375}{60 + 375} \approx 51.7\ \Omega$
- Target $V_{bias} = 0.4$ V (twice the 200 mV threshold, for margin)

$$R_b = \frac{51.7}{2}\left(\frac{5}{0.4} - 1\right) = 25.85 \times 11.5 \approx 297\ \Omega$$

- Bias current: $I_{bias} = \dfrac{5}{2(297) + 51.7} \approx 7.7$ mA

**Output**

A bias resistor of about 300 Ω (nearest standard value 300 Ω or 330 Ω) yields an idle differential of roughly 0.4 V. With 330 Ω, $V_{bias} = 5 \times 51.7 / (660 + 51.7) \approx 0.363$ V. The design must then be checked against the driver's ability to deliver 1.5 V minimum into the combined load, since the bias resistors add a small additional load in parallel. Fewer receivers or fractional-UL transceivers raise $R_{eq}$ and reduce the needed bias current. The result depends on the actual receiver input resistance and threshold, so datasheet values govern.

**Example (quick check with one common value)**

Using $R_b = 560\ \Omega$, $R_{eq} = 60\ \Omega$ (ignoring receiver loading), $V_{CC} = 5$ V:

$$V_{bias} = 5 \times \frac{60}{1120 + 60} \approx 0.254\ \text{V}$$

**Output**

About 254 mV, only slightly above the 200 mV threshold, so it offers little noise margin. Lower resistor values (for example, 390 Ω, giving about 0.34 V) improve margin at the cost of more DC current and driver load.

#### Where to Place Bias

| Approach | Description | Notes |
| --- | --- | --- |
| Single bias point | One bias network on the whole bus, usually at the master or at one end node with termination | Recommended. Predictable and easy to calculate |
| Distributed bias | Each node has its own bias resistors | Multiple bias networks are in parallel, so the effective bias resistance falls as nodes are added. This overloads the bus and can shift the idle level unpredictably |
| No external bias (fail-safe transceivers) | Receivers with built-in fail-safe thresholds ensure a defined output on idle, open, or shorted inputs | Preferred in new designs where the protocol does not specify bias |

Where a protocol defines its own bias (for example, PROFIBUS connectors that include a pull-up and pull-down network in the terminated connector), follow the protocol, and do not add extra bias networks.

#### Fail-Safe Receivers

Many modern RS-485 transceivers set the receiver thresholds to a range such as −200 mV to −50 mV (instead of −200 mV to +200 mV). With a properly terminated bus at 0 V differential, the receiver output stays high (mark), and the idle state is defined without external bias. Such receivers also give a defined output for open and shorted inputs. [Inference] Fail-safe implementations vary, so the transceiver datasheet must be checked for the specific guaranteed behavior, and some parts reduce noise margin as a trade-off.

#### Bias Side Effects

- **Reduced driver swing:** The bias network loads the driver, lowering the differential output slightly. Verify that the far-end swing stays at least 1.5 V (and the receiver sees more than 200 mV) in the worst case.
- **DC current draw:** Milliamps of continuous current flow through the bias string, which matters in battery or loop-powered nodes.
- **Common-mode shift:** The bias divider sets the idle common-mode near half the supply voltage, and this must remain within −7 V to +12 V of every receiver's ground.
- **Polarity dependence:** Reversing A and B at the bias point reverses the idle state. Bias polarity must match the polarity convention of the transceivers.

### Grounding

#### Common-Mode Range and Ground Potential Difference

RS-485 receivers reject common-mode voltage only within −7 V to +12 V relative to the receiver's local ground. The common-mode voltage on the bus comprises the driver's output offset, the ground potential difference between the driving and receiving nodes, and induced noise:

$$V_{CM,rx} = V_{CM,driver} + V_{GPD} + v_{noise}$$

If the sum exceeds the receiver range, the receiver can misread data, and larger excursions can damage the transceiver. Ground potential differences arise from ground-return currents of motors, drives, and welding equipment, different building earths, and lightning transients. [Inference] Differences of several volts are common between distant panels, and transient excursions can be much higher.

#### Reference (Common) Conductor

A twisted pair alone does not fix the bus common-mode relative to each node's ground, because the differential receiver has high common-mode impedance. Running a **third conductor (signal reference)** in the cable, connected at each node to its logic ground, holds all node references at similar potentials.

The trade-off is that tying separately grounded nodes together with a conductor creates a **ground loop** through which equalizing current flows.

| Measure | Effect |
| --- | --- |
| Series resistor in the reference lead at each node (commonly about 100 Ω) | Limits ground-loop current while still holding the common-mode voltage inside the receiver range |
| Isolated transceiver | Breaks the ground loop and tolerates large GPD |
| Omitting the reference conductor | Removes the loop, but the common-mode voltage is undefined and may drift out of range, particularly with GPD |

[Inference] Practice differs by industry and standard, so the reference-conductor approach should follow the protocol installation guidelines and TSB-89-A.

#### Galvanic Isolation

Isolated RS-485 transceivers place a barrier (digital isolator plus isolated DC-DC supply) between the logic side and the bus side.

- Each node's bus-side ground is a local floating reference, so GPD is absorbed across the isolation barrier instead of appearing on the receiver.
- Isolation ratings are commonly 1 kV to 5 kV (working voltage and surge ratings vary), and datasheets give the working, withstand, and surge values.
- Isolation is recommended between buildings, between separate power systems, and near motors and drives, and in general wherever the ground potential difference is unknown.
- When the bus side of each node is isolated, a reference conductor between isolated bus sides is still commonly used to keep all bus-side references within common-mode range of one another, and the isolators' bus-side supplies float relative to each other. [Inference] Whether a shared reference conductor is needed depends on the transceiver and system.

```mermaid
flowchart LR
    subgraph NodeA["Node A"]
    LA["Logic ground A"] --- IA["Isolation barrier"]
    IA --- BA["Bus-side reference A"]
    end
    subgraph NodeB["Node B"]
    LB["Logic ground B"] --- IB["Isolation barrier"]
    IB --- BB["Bus-side reference B"]
    end
    BA ---|"Twisted pair A/B"| BB
    BA -.->|"Reference conductor (optional, with series R)"| BB
    LA -. "Ground potential difference absorbed at barrier" .- LB
```

#### Shield Termination

The cable shield reduces capacitively coupled noise and radiated coupling. Its grounding scheme affects ground-loop current and high-frequency performance.

| Scheme | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| One-end grounding | Shield connected to ground at one point only | No shield ground-loop current at low frequency | Poor high-frequency shielding on long runs, since the free end floats |
| Both-end grounding | Shield bonded at every end or every node | Best high-frequency shielding when equipotential bonding is good | Ground-loop current flows through the shield if the bonding is poor, which can inject noise |
| One end direct, other end via capacitor | Direct at one end, a small capacitor (for example, 10 nF to 100 nF, voltage rated) at the other | Blocks low-frequency loop current, and provides RF shielding | Capacitor must be rated for the fault and transient voltage |
| Multiple grounding via capacitors along the run | Shield grounded through capacitors at intermediate nodes | Good HF performance on long runs | More components |

[Inference] Both-end grounding with a properly meshed equipotential bonding system is widely used in industrial installations, while one-end grounding is common for isolated instrumentation. The applicable installation standard (for example, TIA TSB-89-A, IEC 61918, or the protocol installation guide) governs the choice.

**Key Points**

- The shield is **not** the signal reference. Do not use the shield as the signal return conductor, since that mixes noise current with the reference.
- Terminate the shield with **360° contact** to the connector shell or ground clamp rather than a long pigtail, because a pigtail adds inductance and defeats shielding at higher frequencies.
- Bond the shield through the same protective earth or equipotential system as the panel, and avoid connections to instrumentation grounds that are not part of the bonding system.

#### Surge and ESD Protection

- **Transceiver ESD:** Industrial-grade parts commonly provide ±15 kV HBM protection on the bus pins, and some offer higher levels.
- **External surge protection:** Transient voltage suppressors (bidirectional TVS diodes with a standoff voltage above the maximum common-mode range), gas discharge tubes, and series resistors or PTC devices protect against surge and lightning-induced transients on field cabling.
- **Protection with bias and termination:** Series resistors and TVS capacitance reduce edge speed, so their capacitance must be compatible with the data rate.
- **Bonding:** The protection devices must return to the protective earth with short, low-inductance leads, or the protection is ineffective.

### Complete Bus Design

```mermaid
flowchart LR
    T1["120 ohm termination (end 1)"] --- M["Master with bias network: pull-up on B, pull-down on A"]
    M --- N1["Node 1 (no termination)"]
    N1 --- N2["Node 2 (no termination)"]
    N2 --- N3["Node N-1"]
    N3 --- E["Last node (end 2)"]
    E --- T2["120 ohm termination (end 2)"]
    REF["Reference conductor with about 100 ohm series R at each node"] -.- M
    SH["Shield: bonded per site scheme"] -.- N2
```

**Recommended configuration for a typical non-isolated bus**

1. Linear daisy-chain trunk with two 120 Ω terminations at the two physical ends.
2. One bias network at one location (often the master), sized for at least about 250 to 400 mV of idle differential, or fail-safe transceivers with no external bias.
3. Shielded twisted pair with a third reference conductor, and a series resistor of about 100 Ω in each node's reference connection.
4. Shield terminated per the site bonding scheme, with 360° connector contact.
5. TVS or surge devices on exposed cable runs.

**Recommended configuration for an isolated bus**

1. Isolated transceivers at every node, with rated working voltage above the expected GPD.
2. Two terminations and one bias point, as above.
3. Shield bonded at one or both ends per the site scheme.
4. Reference conductor tying isolated bus-side references together where the transceiver datasheet recommends it.

### Verification and Measurement

| Check | Method | Expected Result |
| --- | --- | --- |
| Termination present | Power off, measure resistance across A/B at the bus | About 60 Ω with two 120 Ω terminations (slightly lower with receivers). About 120 Ω means one termination is missing. Much lower means extra terminations |
| Bias level | Power on, bus idle, measure $V_A - V_B$ with a multimeter | Idle polarity, magnitude above 200 mV, and commonly 250 to 500 mV or more |
| Common-mode voltage | Measure each of A and B relative to the local reference at several nodes | Within −7 V to +12 V at all nodes. Both A and B near the same level |
| Driver swing | Oscilloscope at the farthest node during a transmission | At least about 1.5 V differential and clean edges |
| Reflections | Oscilloscope at the far end and at a mid-bus node | No ringing or steps at the edge of transitions |
| Ground potential difference | Multimeter between node grounds (AC and DC) | Small compared with the common-mode limit. Investigate large values |
| Ground-loop current | Clamp meter on shield or reference conductor | Low current, and investigate if significant |
| Error rate | Long-duration test with all nodes active, counting CRC or framing errors | Zero errors over the test period |

### Troubleshooting

| Symptom | Possible Cause | Corrective Action |
| --- | --- | --- |
| Garbage characters or false frames when the bus is idle | No bias and no fail-safe receiver, or the bias is too weak | Add a bias network at one point, or use fail-safe transceivers, then verify idle voltage |
| Idle voltage reads about 0 V | No bias, or terminations only | Add bias and check polarity |
| Idle polarity inverted (logic 0 when idle) | Bias applied with A and B reversed, or A/B labeling differs between devices | Correct the bias polarity and verify the vendor labeling |
| Weak signal at far nodes | Too many terminations, multiple bias networks, or an overloaded bus | Remove extra terminators and bias, recompute loading |
| Ringing and overshoot on edges | Missing or wrong termination, long stubs | Terminate both ends, shorten stubs |
| Works at low baud, fails at high baud | Missing termination, stubs, cable capacitance | Terminate, shorten stubs, lower the rate, and use low-capacitance cable |
| Errors correlate with machine start or drive operation | GPD, common-mode noise, poor shield termination | Add isolation, improve bonding, correct shield termination, and re-route cable |
| Transceivers fail repeatedly | Overvoltage from GPD, surge, or ESD | Use isolated transceivers, add surge protection, and check bonding |
| Errors after adding a node | Node adds termination or bias, or draws additional load | Disable the added node's termination and bias, and recalculate unit loads |
| High shield or reference current | Ground loop between separately grounded points | Add series resistance in the reference lead, use isolation, or change the shield scheme |
| Bus works with a laptop connected but not without | The laptop's ground reference is fixing the common-mode voltage | Add a proper reference conductor or use isolation |

**Recommended practices**

- Terminate exactly two locations, at the far ends of the trunk, and never at intermediate nodes.
- Bias the bus at a single point, or choose fail-safe transceivers and verify the idle voltage by measurement.
- Recalculate the total load (terminations, bias, and receiver inputs) against the driver's ability to deliver 1.5 V minimum differential.
- Control the common-mode voltage with a reference conductor and current-limiting resistors, or use isolation.
- Choose a shield termination scheme consistent with the site's equipotential bonding, and terminate with 360° contact.
- Fit ESD and surge protection appropriate to the environment, keeping its capacitance compatible with the data rate.
- Follow protocol-specific rules (PROFIBUS, BACnet MS/TP, Modbus) where they define their own termination and bias networks.
- Document the terminator, bias, and grounding locations, and record measured baseline values.

**Conclusion**

Termination, biasing, and grounding are the three installation-level controls that turn a standards-compliant RS-485 transceiver into a reliable field bus. Termination with a resistor matched to the cable impedance at exactly the two trunk ends suppresses reflections and sets the driver load near 60 Ω. Biasing, applied at a single point or provided by fail-safe receivers, defines the idle mark state so noise is not decoded as data, and it must be sized together with the terminations because they share the same network. Grounding keeps the common-mode voltage within the −7 V to +12 V receiver window through a reference conductor with limiting resistors or through galvanic isolation, while shield termination and surge protection control noise and transients. Because these elements interact, each change should be followed by measurement of resistance, idle differential voltage, common-mode level, and edge quality. Actual values depend on transceiver, cable, topology, and site conditions, so datasheets, protocol installation guides, and TIA TSB-89-A should govern the final design.

**Related Topics**

- Transmission line theory: characteristic impedance, reflections, and stub limits
- Fail-safe RS-485 transceivers and receiver threshold design
- Unit loads, fractional-UL transceivers, and bus loading calculations
- Isolated RS-485 transceivers and isolation ratings
- Shield termination and equipotential bonding (IEC 61918, TIA TSB-89-A)
- Surge, ESD, and lightning protection for serial field wiring
- PROFIBUS DP connector termination and bias networks
- Modbus RTU and BACnet MS/TP installation guidelines
- RS-485 repeaters and isolated hubs
- Common-mode noise, CMRR, and EMC in industrial installations