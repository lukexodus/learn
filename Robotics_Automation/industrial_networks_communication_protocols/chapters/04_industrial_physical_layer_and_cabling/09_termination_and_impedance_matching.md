## Termination and Impedance Matching


### Overview

In industrial networks, a signal traveling along a cable behaves as an electromagnetic wave, not as an instantaneous change in voltage. Whenever that wave meets a change in impedance (a cable end, a connector, a stub, a transceiver input), part of its energy is reflected back toward the source. Termination is the practice of placing a defined impedance at the end (or ends) of a transmission line, and impedance matching is the broader discipline of keeping impedance continuous from driver to receiver so reflections stay low enough for reliable data recovery.

**Key Points**

- A cable has a **characteristic impedance** $Z_0$ determined by its geometry and dielectric, independent of its length.
- Reflections occur wherever the impedance seen by the wave changes.
- Reflections matter when the cable is electrically long relative to the signal edge rate.
- Correct termination differs by physical layer: RS-485 (bus, two terminations), CAN (bus, two terminations), PROFIBUS DP (bus, active terminators), Industrial Ethernet (point-to-point, terminations built into the PHY and magnetics), and 4-20 mA / 24 V discrete (usually no transmission-line concerns).
- Bad termination produces ringing, edge distortion, intersymbol interference, increased bit errors, and in severe cases total link failure.

---

### Transmission Line Fundamentals

#### Characteristic Impedance

For a lossless line with per-unit-length inductance $L'$ and capacitance $C'$:

$$Z_0 = \sqrt{\frac{L'}{C'}}$$

For a lossy line, with series resistance $R'$ and shunt conductance $G'$ per unit length:

$$Z_0 = \sqrt{\frac{R' + j\omega L'}{G' + j\omega C'}}$$

At high frequencies, where $\omega L' \gg R'$ and $\omega C' \gg G'$, the lossy expression converges to the lossless one. $Z_0$ is a property of the cable cross-section and materials, not its length.

#### Typical Characteristic Impedances in Industrial Cabling

| Standard / Medium | Nominal $Z_0$ | Notes |
| --- | --- | --- |
| RS-485 twisted pair | 120 Ω | Typical for TIA/EIA-485 data cable |
| CAN (ISO 11898-2) | 120 Ω | Twisted pair; specified nominal value |
| PROFIBUS DP (Cable Type A) | ~150 Ω | Specified as 135–165 Ω |
| Ethernet Cat5e/Cat6 UTP/STP | 100 Ω | Differential, per pair |
| Industrial Ethernet (M12 D-coded, Cat5e) | 100 Ω | Same as structured cabling |
| 100BASE-T1 / 1000BASE-T1 (single pair) | 100 Ω | Automotive/industrial single-pair Ethernet |
| 10BASE-T1L (IEEE 802.3cg) | 100 Ω | Single Pair Ethernet, long reach |
| RG-58 coax (legacy 10BASE2) | 50 Ω | Historical |
| RG-59 / RG-6 coax | 75 Ω | Video/broadband |

Values are nominal and vary with manufacturer and frequency; consult the cable datasheet and the relevant standard.

#### Propagation Velocity and Delay

The signal velocity is:

$$v_p = \frac{c}{\sqrt{\varepsilon_{eff}}} = \frac{1}{\sqrt{L'C'}}$$

Typical twisted-pair velocity factors are about 0.6 to 0.7 of the speed of light, so a propagation delay near 4.5 to 5.5 ns/m is common. The one-way delay of a cable of length $\ell$ is:

$$t_d = \frac{\ell}{v_p}$$

#### When Is a Cable Electrically Long?

A widely used rule of thumb treats a line as a transmission line (requiring termination consideration) when the round-trip delay exceeds a fraction of the signal rise time $t_r$:

$$2 t_d > \frac{t_r}{n}, \quad n \approx 4 \text{ to } 6$$

Equivalently, the critical length:

$$\ell_{crit} \approx \frac{t_r \cdot v_p}{2n}$$

**Example**

An RS-485 driver with a 10 ns rise time on a cable with $v_p = 2 \times 10^8$ m/s, using $n = 6$:

$$\ell_{crit} = \frac{10 \times 10^{-9} \times 2 \times 10^{8}}{2 \times 6} = \frac{2}{12} \approx 0.17 \text{ m}$$

Even a short cable can be electrically long for a fast-edge driver. This is why slew-rate-limited RS-485 transceivers are used for low-speed, long-distance links: slower edges relax the termination requirement [Inference: the exact threshold depends on the acceptable ringing amplitude and the receiver's noise margin].

---

### Reflections

#### Reflection Coefficient

At a discontinuity between a line of impedance $Z_0$ and a load $Z_L$:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

The transmission coefficient for voltage is $T = 1 + \Gamma$.

| Load Condition | $Z_L$ | $\Gamma$ | Behavior |
| --- | --- | --- | --- |
| Matched | $Z_0$ | 0 | No reflection, all energy absorbed |
| Open circuit | $\infty$ | +1 | Full, same-polarity reflection |
| Short circuit | 0 | −1 | Full, inverted reflection |
| $Z_L = 2Z_0$ | $2Z_0$ | +0.33 | Partial positive reflection |
| $Z_L = Z_0/2$ | $Z_0/2$ | −0.33 | Partial negative reflection |

#### Return Loss and VSWR

$$RL\,(\text{dB}) = -20\log_{10}|\Gamma|$$



$$VSWR = \frac{1 + |\Gamma|}{1 - |\Gamma|}$$

A load of 150 Ω on a 120 Ω line gives $\Gamma = 30/270 = 0.111$, a return loss of about 19.1 dB and a VSWR of about 1.25.

#### Bounce Diagram Behavior

When both source and load are mismatched, the wave reflects back and forth. With source impedance $Z_S$ and load impedance $Z_L$:

$$\Gamma_S = \frac{Z_S - Z_0}{Z_S + Z_0}, \quad \Gamma_L = \frac{Z_L - Z_0}{Z_L + Z_0}$$

Each round trip multiplies the residual wave by $\Gamma_S \Gamma_L$, and the final steady-state voltage settles to the DC divider value. If $|\Gamma_S \Gamma_L|$ is close to 1, ringing decays slowly.

```mermaid
sequenceDiagram
    participant D as Driver (Zs)
    participant L as Line (Z0)
    participant R as Receiver (ZL)
    D->>L: Incident wave V+
    L->>R: Arrives after td
    R-->>L: Reflected wave (Gamma_L x V+)
    L-->>D: Arrives after 2td
    D-->>L: Re-reflected (Gamma_S x Gamma_L x V+)
    Note over D,R: Repeats, amplitude scaled by Gamma_S x Gamma_L each round trip
```

---

### Termination Strategies

#### Parallel (Shunt) Termination

A resistor $R_T = Z_0$ is placed across the line at the far end. It absorbs the incident wave, giving $\Gamma_L = 0$. This is the standard approach for RS-485, CAN, and PROFIBUS.

- **Advantage:** Effective and simple, and it also defines the idle bus state when combined with biasing.
- **Drawback:** Continuous DC load current, which reduces the differential swing available to the receivers and increases driver power.

The DC load current with a differential driver output $V_{OD}$ and two 120 Ω terminations in parallel (60 Ω) is:

$$I = \frac{V_{OD}}{R_T \parallel R_T} = \frac{V_{OD}}{60}$$

For $V_{OD} = 2$ V this is about 33 mA, which is why standard RS-485 drivers are specified to drive a 54 Ω load (60 Ω of termination with additional receiver loading).

#### Series Termination

A resistor $R_S = Z_0 - Z_{out}$ is placed at the source, so the source impedance matches the line. The initial wave launches at half amplitude, reflects fully at the open far end, and the returning wave brings the load to full amplitude. This is used on point-to-point, single-driver, on-board or short-cable links; it is not suitable for multidrop buses because intermediate receivers see a half-amplitude step for a round trip.

#### AC (RC) Termination

A resistor $R = Z_0$ in series with a capacitor $C$ is placed across the line. The capacitor blocks DC, removing static power draw, while passing the high-frequency edge energy.

The capacitor should satisfy a time constant well above the round-trip delay, and a common design guideline is:

$$C \geq \frac{3 \cdot 2 t_d}{Z_0}$$

so that the capacitor stays mostly charged-through over the edge transition [Inference: exact component values are design-dependent and are often tuned empirically]. Typical values are 1 nF to 100 nF.

**Drawback:** With DC blocked, the idle-state voltage is determined by the bias network and the capacitor charge, which can create data-dependent baseline shift.

#### Thevenin (Split) Termination

Two resistors $R_1$ (to supply) and $R_2$ (to ground) form a divider whose parallel equivalent equals $Z_0$. This also sets a DC bias level, but it draws continuous current.

#### Split Termination for Common-Mode Filtering (CAN)

CAN often uses two 60 Ω resistors in series with a capacitor (typically 4.7 nF) tied to ground at their midpoint. The differential termination remains 120 Ω, and the capacitor shunts common-mode noise to ground.

```mermaid
flowchart LR
    A[CANH] --- R1[60 ohm]
    R1 --- M((Midpoint))
    M --- R2[60 ohm]
    R2 --- B[CANL]
    M --- C[4.7 nF]
    C --- G[GND]
```

---

### Termination Across Industrial Physical Layers

#### RS-485

RS-485 is a multipoint differential bus supporting up to 32 unit loads in the original specification (more with fractional-unit-load transceivers).

- **Topology:** Linear daisy chain with **exactly two terminations, one at each physical end** of the bus. Intermediate nodes must not be terminated.
- **Termination value:** 120 Ω, matching the cable's characteristic impedance.
- **Stubs:** Keep drops as short as practical. A common guideline is that stub length should be less than about one-sixth of the signal rise-time length, though many practitioners simply keep them under a few tens of centimeters at high baud rates.
- **Failsafe biasing:** When no driver is enabled, differential input voltage is undefined. Bias resistors pull the bus to a known idle state.

The bias network typically consists of a pull-up resistor on A/B (non-inverting line) toward $V_{CC}$ and a pull-down resistor on the inverting line toward ground, placed at **one** point on the bus (usually the master or one end). The resulting idle differential voltage must exceed the receiver threshold (typically ±200 mV in older devices).

Example calculation for a bus with two 120 Ω terminators (60 Ω effective), 5 V supply, and a desired idle differential of at least 250 mV, using equal bias resistors $R_B$:

$$V_{diff} = V_{CC} \cdot \frac{R_T'}{2R_B + R_T'}$$

where $R_T' = 60\,\Omega$. Solving for $V_{diff} = 0.25$ V:

$$0.25 = 5 \cdot \frac{60}{2R_B + 60} \Rightarrow 2R_B + 60 = 1200 \Rightarrow R_B = 570\,\Omega$$

A practical choice is the standard value 560 Ω. Many modern transceivers include built-in failsafe (receiver threshold at −50 mV to −200 mV), which can eliminate the need for external bias.

```mermaid
flowchart LR
    VCC[+5V] --- RB1[Rb 560]
    RB1 --- A[Bus A]
    A --- RT[Rt 120 ohm]
    RT --- B[Bus B]
    B --- RB2[Rb 560]
    RB2 --- GND[GND]
```

#### CAN and CAN FD

- **Termination:** 120 Ω at each of the two ends of the trunk.
- **Verification:** With the bus powered down, measuring between CANH and CANL should read about 60 Ω (two 120 Ω in parallel). Approximately 120 Ω indicates one terminator missing; an open reading indicates both missing; a much lower reading suggests extra terminators or a short.
- **Stub length:** Limits depend on bit rate; CAN FD data phases at 2 to 8 Mbit/s require considerably shorter stubs and careful topology because sample-point margin shrinks [Inference: exact limits depend on transceiver, cable, and sample point configuration].

#### PROFIBUS DP

PROFIBUS DP over RS-485 uses Cable Type A (about 150 Ω) with **active bus termination** built into the connector or device.

- The termination network consists of a 390 Ω pull-up to +5 V, a 220 Ω resistor between the data lines, and a 390 Ω pull-down to ground.
- The +5 V supply for the termination is provided by the device, so **the terminated device must remain powered**, or the bus can become unreliable.
- Termination is switched on only at the first and last stations on each segment.

Equivalent differential impedance of the network (looking into the A/B pair) is:

$$R_{diff} = 220 \parallel (390 + 390) = \frac{220 \times 780}{220 + 780} \approx 172\,\Omega$$

This value sits within the tolerance the standard permits relative to cable impedance and also provides fail-safe biasing.

```mermaid
flowchart TD
    V[+5V] --- R1[390 ohm]
    R1 --- A[Data line B / RxD-TxD-P]
    A --- R2[220 ohm]
    R2 --- B[Data line A / RxD-TxD-N]
    B --- R3[390 ohm]
    R3 --- G[DGND]
```

#### Industrial Ethernet (100BASE-TX, 1000BASE-T)

Ethernet is a point-to-point, differential link. Termination is **not applied externally by the installer**:

- The PHY and integrated magnetics (transformer, common-mode choke) present approximately 100 Ω differential impedance.
- A Bob Smith termination on the center taps of the magnetics (typically 75 Ω resistors joined to a common node, then through a capacitor rated for high voltage to chassis ground) terminates common-mode signals and improves EMC performance.
- Impedance discontinuities arise mainly from connectors, poorly terminated field-attachable plugs, untwisting of pairs at the termination point, and mixed cable categories.

Installation practices that preserve impedance:

- Preserve twist up to the contact point; excessive untwist degrades return loss and NEXT.
- Maintain the minimum bend radius (commonly 4× cable outer diameter for installed UTP; consult vendor data for industrial cables with flex ratings).
- Do not mix 100 Ω cable with 120 Ω or 150 Ω components without a defined reason.
- Use connectors and patch cords rated for the required category (Cat5e, Cat6, Cat6A) and the industrial environment (M12 D-coded or X-coded, IP67).

#### 10BASE-T1L and Single Pair Ethernet

Single-pair Ethernet uses a differential pair with about 100 Ω nominal impedance and is terminated by the PHY and coupling network, with **no** external termination resistor at the ends. Multidrop variants (10BASE-T1S, IEEE 802.3cg) do specify termination at the trunk ends. [Inference: the 10BASE-T1S mixing segment uses 100 Ω terminations at each end, consistent with its multidrop bus topology; confirm against the standard for a specific deployment.]

#### Analog and Discrete I/O

For 4–20 mA loops, 0–10 V signals, and 24 V DC digital I/O, the signal frequencies are low and the cable is electrically short relative to the wavelength, so transmission-line termination does not apply. Load resistors (typically 250 Ω for a 1–5 V conversion of 4–20 mA) are sensing elements, not impedance-matching terminations.

---

### Topology Rules and Stub Effects

#### Bus vs. Star vs. Ring

| Topology | Termination Approach | Comment |
| --- | --- | --- |
| Linear bus (RS-485, CAN, PROFIBUS) | Two terminators at physical ends only | Preferred topology |
| Star with passive hub | Difficult to terminate correctly | Each branch creates reflections; avoid at high speed |
| Star with active repeater/hub | Each branch is a separate segment, terminated individually | Repeater regenerates the signal |
| Ring (e.g., MRP, HSR, PRP) | Point-to-point links, terminated per link by PHY | No bus-style termination |

#### Stub Effect

A stub (a branch off the main trunk) acts as an unterminated line that reflects energy back onto the trunk. Its effect grows with stub length relative to signal rise time. A conservative guideline is:

$$\ell_{stub} < \frac{t_r \cdot v_p}{10}$$

For $t_r = 10$ ns and $v_p = 2 \times 10^8$ m/s, this yields $\ell_{stub} < 0.2$ m. [Inference: this guideline is a rule of thumb; real limits depend on acceptable jitter and margin.]

#### Termination in Multi-Segment Networks

When repeaters or gateways join segments, each segment is a separate transmission line requiring its own termination at both ends. Verify that repeater/gateway ports are treated as the segment end, and that internal termination options (DIP switches, jumpers, software configuration) are set appropriately.

---

### Practical Verification and Measurement

#### Resistance Check (Power Off)

| Measured Between Bus Lines | Interpretation (two 120 Ω terminators expected) |
| --- | --- |
| ≈ 60 Ω | Correct: two terminators in parallel |
| ≈ 120 Ω | One terminator missing or one disconnected |
| Open / very high | No terminators or open conductor |
| ≈ 40 Ω or below | Extra terminator(s) installed, or a partial short |
| ≈ 0 Ω | Short circuit |

This check only applies to passive resistive terminations, and PROFIBUS active terminations must be measured with the terminated device powered.

#### Oscilloscope Signal Integrity Checks

- Probe differentially (or with two probes and math subtraction) at the far end of the bus.
- Look for ringing after edges, overshoot or undershoot, slow or rounded edges, and reflections appearing at multiples of $2t_d$.
- Compare eye diagrams at different nodes; the worst-case eye typically appears at the node farthest from the driver or at mid-bus stubs.

#### Time Domain Reflectometry (TDR)

A TDR sends a fast step or pulse into the cable and records the reflected voltage versus time. Distance to a discontinuity is:

$$d = \frac{v_p \cdot t}{2}$$

where $t$ is the round-trip time. The sign and magnitude of the reflection indicate whether the fault is an open (positive), a short (negative), a capacitive discontinuity (negative dip), or an inductive discontinuity (positive bump).

#### Cable Certifiers

For Industrial Ethernet, handheld certifiers (Fluke DSX series and equivalents) measure return loss, NEXT, insertion loss, propagation delay, and wire map against Cat5e/Cat6/Cat6A limits. Return loss is the direct indicator of impedance mismatch.

#### Protocol-Level Indicators

- **RS-485/Modbus RTU:** CRC errors, timeouts, and intermittent failure of the farthest slaves.
- **CAN:** Error frame counters (TEC/REC), bus-off events, increased retransmissions.
- **PROFIBUS:** Diagnostic telegram counters, retry statistics, and bus analyzer signal quality measurements (e.g., ProfiTrace).

---

### Common Faults and Remedies

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Errors increase with baud rate | Missing/incorrect termination, long stubs | Install terminators at both ends, shorten stubs |
| Errors at far nodes only | Mismatch or extra load, attenuation | Check termination, reduce nodes, lower baud rate |
| Intermittent communication when a node is powered off | PROFIBUS active terminator unpowered | Keep terminated device powered or use a separate terminator with its own supply |
| Bus idle line noise / garbage characters | No failsafe biasing on RS-485 | Add bias resistors at one point, or use failsafe transceivers |
| Communication fails after adding a device | Added device terminator enabled mid-bus | Disable termination on non-end nodes |
| Reduced signal amplitude | More than two terminators present | Remove extra terminators, target ≈ 60 Ω total |
| Ethernet link negotiates at lower speed | Poor termination of connector, pair untwisting, damaged cable | Re-terminate, replace patch cords, certify link |

---

### Design Guidelines and Best Practices

**Key Points**

1. Match terminator value to the cable's characteristic impedance ($Z_0$), not to a generic default.
2. Terminate **only** at the physical ends of a linear bus.
3. Keep stubs as short as possible; prefer daisy-chain connectors over T-taps.
4. Use shielded twisted-pair cable with the shield grounded according to the installation standard (single-point or multi-point depending on the environment and frequency; consult the relevant standard for the protocol in use).
5. Add failsafe biasing at exactly one location on RS-485 buses that lack failsafe receivers.
6. Use slew-rate-limited drivers when high speed is not required, since slower edges reduce reflection severity and EMI.
7. Document terminator locations and enable states (DIP switch positions) in network drawings.
8. Verify with a power-off resistance check and a functional test under load before commissioning.
9. Re-verify termination whenever nodes are added, removed, or relocated.

**Example**

A 1,000 m RS-485 Modbus RTU network at 19,200 baud uses Belden-type 120 Ω cable with 24 nodes:

- Two 120 Ω resistors are fitted at the master end and the far-end node.
- All 22 intermediate nodes have their internal termination switches set to OFF.
- Bias resistors of 560 Ω to +5 V and to ground are fitted at the master only.
- Stubs are held under 0.3 m using daisy-chained screw terminals.
- Power-off measurement across A and B reads ≈ 60 Ω at any node.

**Output**

- Idle differential voltage at the master ≈ 250 mV or more.
- Clean edge shape at the far end with minimal ringing.
- No CRC errors or timeouts under sustained polling.

[Inference: exact idle voltage and ringing observations depend on the transceivers, cable, and supply tolerances used.]

---

### Behavior Caveats

Behavior described above reflects standard transmission-line theory and the commonly published requirements of the cited standards. Actual performance varies with cable manufacturer, connector quality, ambient noise, transceiver model, firmware configuration, and installation practices. Always consult the current revision of the relevant standard (TIA/EIA-485, ISO 11898, IEC 61158, IEC 61784, IEEE 802.3, IEC 61918) and the device datasheets for normative values.

---

**Conclusion**

Termination and impedance matching keep the wave energy on an industrial cable from bouncing between discontinuities and corrupting data. The principle is universal: make the impedance seen by the wave continuous, and absorb the residual energy at the end of the line. The application depends on the physical layer, with two resistive terminations at the ends of a linear bus for RS-485 and CAN, active powered terminators for PROFIBUS DP, and PHY-integrated termination for point-to-point Ethernet. Disciplined topology, correct component values, short stubs, and verification through resistance checks, scope captures, TDR, and certifiers are the practical foundation of a reliable industrial physical layer.

**Related Topics**

- Signal integrity and eye diagram analysis
- Shielding, grounding, and equipotential bonding
- Crosstalk (NEXT/FEXT) and alien crosstalk in industrial cabling
- Cable categories and performance parameters (attenuation, return loss, ACR)
- Fieldbus segment design and repeater placement
- Differential signaling and common-mode rejection
- Bob Smith termination and magnetics design
- TDR measurement techniques and fault location
- EMC and surge protection for industrial communication lines
- Single Pair Ethernet (SPE) and Advanced Physical Layer (APL) for process automation