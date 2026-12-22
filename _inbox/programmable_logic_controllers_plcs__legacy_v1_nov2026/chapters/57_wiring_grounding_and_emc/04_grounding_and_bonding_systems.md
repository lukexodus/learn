## Grounding and Bonding Systems


### Overview

**Grounding** (also called earthing) is the intentional electrical connection of a system or equipment to the general mass of the earth, so that the system has a stable voltage reference and fault or lightning currents have a path to dissipate. **Bonding** is the permanent joining of metallic parts so that they form an electrically conductive path with low impedance, keeping them at essentially the same potential. In practice the two are inseparable: grounding ties the installation to earth, and bonding ties everything within the installation to each other.

For a Programmable Logic Controller (PLC) installation, grounding and bonding serve four distinct purposes:

| Purpose | What It Protects | Mechanism |
| --- | --- | --- |
| **Personal safety** | People | Exposed metal parts stay near earth potential, and a fault current is large enough to trip the protective device quickly |
| **Equipment protection** | Hardware | Surge and lightning energy is diverted, and potential differences between connected devices are limited |
| **System reference** | Signal integrity | Provides a stable reference for 24 VDC supplies, analog signals, and communication links |
| **Electromagnetic compatibility (EMC)** | Noise immunity | Provides low-impedance return paths for high-frequency noise currents and a termination for cable shields |

**Key Points**

- Safety grounding is about **low impedance at the fault frequency (50/60 Hz)**. EMC grounding is about **low impedance at high frequency (kHz to hundreds of MHz)**. A single wire can satisfy the first and fail the second.
- A long ground conductor is an inductor. At high frequency, a short, wide, flat conductor outperforms a long, thin, round one of the same resistance.
- **Equipotential bonding** (keeping everything at the same potential) is usually more important to PLC reliability than the absolute resistance of the connection to earth.
- Shield and ground connections can create loops. Loops pick up noise, and correct practice controls where each connection is made.
- Terminology and permitted practices differ between IEC and North American (NEC) systems, and by installation edition and jurisdiction. Confirm against the codes in force and the equipment manufacturer's instructions.

---

### Terminology

| Term | Definition |
| --- | --- |
| **Earth / ground** | The conductive mass of the earth, or a conductive body connected to it. "Ground" is used in North America, "earth" in IEC regions. |
| **Protective Earth (PE)** | Conductor and system that connects exposed conductive parts to the main earthing terminal for safety (IEC term). |
| **Equipment Grounding Conductor (EGC)** | The North American term for the safety conductor that carries fault current back to the source. |
| **Grounding Electrode Conductor (GEC)** | Conductor connecting the system or service neutral to the grounding electrode. |
| **Grounding electrode** | Ground rod, plate, ring, foundation steel, or other buried conductive body in contact with soil. |
| **Main earthing terminal / busbar** | The point where protective conductors, equipotential bonding conductors, and the earthing conductor are joined. |
| **Functional Earth (FE)** | Earth connection used for a purpose other than electrical safety, such as noise reduction or signal reference (IEC term). |
| **Protective Bonding Circuit** | The complete path of PE conductors and bonded conductive parts in a machine (IEC 60204-1 term). |
| **Equipotential bonding** | Connecting conductive parts to bring them to substantially the same potential. |
| **Signal reference ground / 0 V** | The reference for low-voltage signals and logic. It may or may not be connected to PE. |
| **Shield** | Conductive layer (braid, foil, or both) around cable conductors to reduce coupling of electric fields. |
| **Ground loop** | A conductor loop formed by multiple ground connections, in which circulating current can be induced or driven by a potential difference. |
| **Ground potential rise (GPR)** | Temporary voltage rise of a grounding system relative to remote earth during a fault or lightning event. |
| **Earth fault loop impedance** | Total impedance of the circuit that carries a fault current from the fault point back to the source. |

---

### Standards and Regulatory Framework

| Standard | Scope |
| --- | --- |
| IEC 60364 series (notably part 4-41 and part 5-54) | Low-voltage electrical installations: protection against electric shock, earthing arrangements, and protective conductors |
| IEC 60204-1 | Electrical equipment of machines: protective bonding circuit, PE terminal, bonding continuity, and functional bonding |
| NFPA 70 (NEC), Article 250 | Grounding and bonding for US electrical installations |
| NFPA 79 | Electrical standard for industrial machinery (US), including grounding of the equipment |
| UL 508A | Industrial control panels, including grounding and bonding construction |
| IEC 62305 series | Lightning protection, including equipotential bonding and surge protection measures |
| IEC 61000-5-2 | EMC installation guidelines on earthing and cabling |
| IEC 61000-6-2 / 6-4 | EMC generic immunity (industrial) and emission standards |
| IEEE 142 ("Green Book") | Recommended practice for grounding of industrial and commercial power systems |
| IEEE 80 | Safety in AC substation grounding |
| IEC 60445 | Identification of conductors, including the green-yellow protective conductor |
| BS 7671, other national codes | National implementations of the above |

Clause numbers, minimum conductor sizes, and test values vary by edition and jurisdiction. Treat numbers in this reference as typical engineering practice, and verify against the applicable code.

---

### Fundamental Concepts

#### Fault Current Path and Protective Device Operation

For a safety ground to protect people, a fault from a live conductor to an exposed metal part must create a current large enough to trip the overcurrent device within the required time. That depends on the **fault loop impedance** $Z_s$:

$$I_f = \frac{U_0}{Z_s}$$

where $U_0$ is the nominal phase-to-earth voltage and $Z_s$ is the total loop impedance (source, line conductor, fault, and protective conductor return). The protective device must satisfy:

$$Z_s \le \frac{U_0}{I_a}$$

where $I_a$ is the current that causes the device to operate within the required disconnection time.

**Example (illustrative values)**

A 230 V circuit protected by a 16 A Type B miniature breaker. A Type B breaker typically operates magnetically at between 3 and 5 times its rating, so use the worst case $I_a = 5 \times 16 = 80\ \text{A}$:

$$Z_{s,max} = \frac{230}{80} = 2.875\ \Omega$$

If the measured loop impedance is 1.4 Ω, then $I_f = 230/1.4 \approx 164\ \text{A}$, which is above 80 A, so the breaker trips almost instantly. If the PE conductor were disconnected or had very high resistance, the fault current would be too small to trip, and the metal part would stay at a hazardous voltage. Disconnection times and the resulting limits depend on the system type (TN, TT, IT) and the code.

#### Touch Voltage

During a fault, a person touching a faulted metal part while standing on earth is exposed to the **touch voltage**, which is the voltage drop across the PE path to the point of touch. With fault current $I_f$ flowing through a protective conductor of resistance $R_{PE}$:

$$U_{touch} \approx I_f \cdot R_{PE}$$

Low-resistance bonding keeps $U_{touch}$ low while the protective device operates.

#### Impedance of Conductors at High Frequency

At power frequency a conductor's resistance dominates. At high frequency, **inductance** and **skin effect** dominate. The reactance of a conductor with inductance $L$ is:

$$X_L = 2\pi f L$$

A straight round wire has an inductance of roughly 1 µH per meter [Inference: a commonly used engineering approximation that varies with diameter and surroundings].

**Example**

Consider a 1 m, 4 mm² (about 2.3 mm diameter) ground wire, with $L \approx 1\ \mu\text{H}$ and resistance of approximately 5 mΩ.

| Frequency | Reactance $X_L = 2\pi f L$ | Compared with 5 mΩ resistance |
| --- | --- | --- |
| 50 Hz | 0.31 mΩ | Resistance dominates |
| 10 kHz | 63 mΩ | About 13 times larger |
| 1 MHz | 6.3 Ω | About 1,260 times larger |
| 30 MHz | 188 Ω | About 37,700 times larger |

The conclusion is that a ground wire with excellent power-frequency resistance is nearly useless as a high-frequency return path. For EMC, use short connections, wide flat straps (a length-to-width ratio of 3:1 or less is a common guideline [Unverified: a rule of thumb]), and large-area metal-to-metal bonds to the backplate.

#### Ground Is Not a Perfect Zero

Different earth points are rarely at identical potential. Fault currents, lightning, large motors, and VFD leakage currents create voltage differences between locations, which is why distant equipment connected with signal cables can see a **common-mode voltage**. The design response is equipotential bonding within the installation, isolation where cables go between areas of different potential, and shield handling that avoids carrying large currents.

---

### System Earthing Arrangements (IEC)

IEC 60364 classifies low-voltage systems with a two- or three-letter code. The first letter describes the source connection to earth (T = directly earthed, I = isolated or impedance-earthed). The second letter describes how exposed conductive parts of the installation are earthed (T = earthed locally, N = connected to the source earth point). Later letters describe whether neutral and protective functions are combined (C) or separate (S).

| System | Source | Exposed Parts | Notes for PLC Panels |
| --- | --- | --- | --- |
| **TN-S** | Earthed | Via separate PE conductor to source | Separate N and PE throughout. Preferred for electronics because PE carries no normal load current. |
| **TN-C** | Earthed | Combined PEN conductor | Neutral current flows in the earth path. Generally avoided inside installations with sensitive electronics, and not permitted in many jurisdictions inside buildings. |
| **TN-C-S** | Earthed | PEN split into separate N and PE at some point | Common in utility supplies. Neutral and PE must be separated only once, then kept apart downstream. |
| **TT** | Earthed | Local electrode, independent of the source earth | Typically requires residual current devices (RCDs) for fault protection, because the earth path impedance is high. |
| **IT** | Isolated or high impedance | Local or grouped earth | A first fault does not trip. Insulation monitoring is required. Used where continuity of supply matters. |

#### North American Equivalent

In US systems under the NEC, the source neutral is bonded to ground at the service entrance (and at a separately derived source such as a transformer), and an equipment grounding conductor runs with the circuit conductors. Neutral and ground are bonded **at one point only** (the main bonding jumper at the service or at the separately derived system). Downstream, neutral and ground must remain separate. Bonding them again downstream would divert neutral current through the ground path and metal enclosures.

---

### Grounding and Bonding System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 500" width="720" height="500" role="img" aria-label="Grounding and bonding architecture of a PLC installation">
<rect x="0" y="0" width="720" height="500" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Grounding and Bonding Architecture (svg_diagram)</text>
<rect x="30" y="44" width="150" height="56" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="105" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Utility service /</text>
<text x="105" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">source transformer</text>
<rect x="30" y="140" width="150" height="46" rx="6" fill="#fff4e0" stroke="#e8590c" stroke-width="2" />
<text x="105" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Main earthing terminal</text>
<text x="105" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#495057">single reference point</text>
<line x1="105" y1="100" x2="105" y2="140" stroke="#2b8a3e" stroke-width="3" marker-end="url(#arrG)" />
<rect x="40" y="220" width="130" height="40" rx="6" fill="#f1f3f5" stroke="#495057" stroke-width="2" />
<text x="105" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Grounding electrode</text>
<line x1="105" y1="186" x2="105" y2="220" stroke="#2b8a3e" stroke-width="3" marker-end="url(#arrG)" />
<line x1="60" y1="270" x2="150" y2="270" stroke="#495057" stroke-width="3" />
<line x1="72" y1="278" x2="138" y2="278" stroke="#495057" stroke-width="3" />
<line x1="84" y1="286" x2="126" y2="286" stroke="#495057" stroke-width="3" />
<line x1="105" y1="260" x2="105" y2="270" stroke="#495057" stroke-width="3" />
<line x1="180" y1="163" x2="260" y2="163" stroke="#2b8a3e" stroke-width="3" />
<rect x="260" y="130" width="440" height="190" rx="8" fill="#f8f9fa" stroke="#495057" stroke-width="2" />
<text x="480" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Control Panel</text>
<rect x="276" y="162" width="130" height="30" rx="4" fill="#fff4e0" stroke="#e8590c" stroke-width="2" />
<text x="341" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">PE busbar</text>
<rect x="276" y="206" width="130" height="30" rx="4" fill="#f1f3f5" stroke="#868e96" stroke-width="1.5" />
<text x="341" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Bare metal backplate</text>
<rect x="276" y="250" width="130" height="30" rx="4" fill="#f1f3f5" stroke="#868e96" stroke-width="1.5" />
<text x="341" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Door (bonding strap)</text>
<rect x="430" y="162" width="124" height="34" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="492" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">PLC and I/O</text>
<rect x="430" y="208" width="124" height="34" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="492" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">VFD with EMC filter</text>
<rect x="430" y="254" width="124" height="34" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="492" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">24 VDC supply</text>
<rect x="570" y="162" width="118" height="46" rx="4" fill="#f3e8ff" stroke="#7048e8" stroke-width="1.5" />
<text x="629" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Shield bar</text>
<text x="629" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#495057">360 degree clamps</text>
<rect x="570" y="222" width="118" height="46" rx="4" fill="#f3e8ff" stroke="#7048e8" stroke-width="1.5" />
<text x="629" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Surge protective</text>
<text x="629" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">devices (SPD)</text>
<line x1="406" y1="177" x2="430" y2="177" stroke="#2b8a3e" stroke-width="2" />
<line x1="406" y1="221" x2="430" y2="225" stroke="#2b8a3e" stroke-width="2" />
<line x1="406" y1="265" x2="430" y2="271" stroke="#2b8a3e" stroke-width="2" />
<line x1="554" y1="185" x2="570" y2="185" stroke="#2b8a3e" stroke-width="2" />
<line x1="554" y1="245" x2="570" y2="245" stroke="#2b8a3e" stroke-width="2" />
<rect x="260" y="350" width="150" height="46" rx="6" fill="#fdecec" stroke="#c92a2a" stroke-width="2" />
<text x="335" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Motor and machine frame</text>
<text x="335" y="386" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#495057">bonded to panel PE</text>
<rect x="440" y="350" width="150" height="46" rx="6" fill="#fdecec" stroke="#c92a2a" stroke-width="2" />
<text x="515" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Field cable trays</text>
<text x="515" y="386" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#495057">continuous metal, bonded</text>
<rect x="620" y="350" width="80" height="46" rx="6" fill="#fdecec" stroke="#c92a2a" stroke-width="2" />
<text x="660" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Sensors</text>
<text x="660" y="386" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#495057">shield one end</text>
<line x1="341" y1="192" x2="341" y2="206" stroke="#2b8a3e" stroke-width="2" />
<line x1="341" y1="236" x2="341" y2="250" stroke="#2b8a3e" stroke-width="2" />
<line x1="335" y1="320" x2="335" y2="350" stroke="#2b8a3e" stroke-width="2.5" stroke-dasharray="6,3" />
<line x1="515" y1="320" x2="515" y2="350" stroke="#2b8a3e" stroke-width="2.5" stroke-dasharray="6,3" />
<line x1="660" y1="320" x2="660" y2="350" stroke="#2b8a3e" stroke-width="2.5" stroke-dasharray="6,3" />
<line x1="30" y1="430" x2="60" y2="430" stroke="#2b8a3e" stroke-width="3" />
<text x="68" y="434" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Protective earth / bonding conductor</text>
<line x1="320" y1="430" x2="350" y2="430" stroke="#2b8a3e" stroke-width="2.5" stroke-dasharray="6,3" />
<text x="358" y="434" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Equipotential bond to field metalwork</text>
<text x="360" y="470" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">All protective conductors converge on one main earthing terminal. Bonds to the backplate are metal to metal.</text>
</svg>

---

### Protective Earth Conductors

#### Sizing

Protective conductors must carry the prospective fault current for the disconnection time without damage. IEC 60364-5-54 gives the **adiabatic equation**:

$$S = \frac{\sqrt{I^2 t}}{k}$$

where $S$ is the minimum cross-sectional area (mm²), $I$ is the fault current (A, RMS), $t$ is the disconnection time (s), and $k$ is a material and insulation constant. For copper with PVC insulation, $k = 143$ for a conductor that is part of a multicore cable or bundled with the live conductors, and $k = 143$ in the common published tables for insulated conductors not bundled, and $k = 159$ for bare conductors in some conditions [Unverified: confirm values in the applicable edition of the standard for your insulation and conditions].

The standards also give a **simplified table** relating the PE size to the phase conductor size, which is the usual practical method:

| Phase Conductor $S$ (mm², copper) | Minimum PE Conductor |
| --- | --- |
| $S \le 16$ | $S$ (same size) |
| $16 < S \le 35$ | 16 mm² |
| $S > 35$ | $S/2$ |

IEC 60204-1 and the NEC (Table 250.122, based on the rating of the overcurrent device) give their own tables. The IEC 60204-1 minimum for a machine PE terminal and conductor also has additional rules, such as a 10 mm² minimum PE cable cross-section where the leakage current is high (above 10 mA) [Unverified: confirm for the edition in force].

**Example**

A fault current of 2,000 A is cleared by a protective device in 0.1 s. For a copper PVC-insulated conductor with $k = 143$:

$$S = \frac{\sqrt{2000^2 \times 0.1}}{143} = \frac{632.5}{143} \approx 4.4\ \text{mm}^2$$

Round up to the next standard size (6 mm²) and then apply any code minimum, which is often larger than the thermal result. For a 16 mm² phase conductor, the simplified table already gives 16 mm². Use the larger result of all applicable rules.

#### Identification and Termination

- The PE conductor is identified by **green-yellow** insulation (IEC 60445). In the NEC, the EGC is green, or green with a yellow stripe, or bare. Green-yellow must not be used for any other purpose.
- Use one conductor per terminal for PE, unless the terminal is rated for multiple conductors.
- Terminate with the correct lug or ferrule, and torque to the manufacturer's value.
- Do not use PE terminals to anchor structural fasteners or other mechanical hardware.
- Protective conductor joints must withstand vibration. Use lock washers or serrated hardware, or locking terminals.
- A protective conductor must not be interrupted by switches or fuses.

#### Conductor Continuity

IEC 60204-1 requires that the protective bonding circuit be continuous and that exposed metal parts be connected to it. Parts such as the backplate, door, and mounting rails are commonly bonded by direct metal contact plus a dedicated bonding conductor where the metal contact is unreliable (for example painted surfaces or hinges).

---

### Bonding Practices Inside the Control Panel

#### Backplate as Reference Plane

A **bare, unpainted, zinc-plated steel backplate** is a low-impedance common reference plane. Connect it to the PE system at one or more points, and mount metallic devices (rails, drives, filters, shield bars, and power supplies with metal cases) directly to it with good metal-to-metal contact.

- Remove paint, powder coat, anodizing, or oxide under every bonding fastener. Use star or serrated washers to bite through remaining finishes, and restore corrosion protection afterward.
- Use bonding hardware designed for the purpose where a high-quality connection is needed (bonding studs, welded studs, or a conductive paint-piercing washer).
- Mount the DIN rail to the backplate with screws every 100 mm to 200 mm so that the rail is bonded along its length [Unverified: follow the rail and device manufacturer guidance].
- Keep bonding connections **short and wide**. A flat braid or strap is better than a round wire for high frequency.

#### Doors, Panels, and Hinges

- Do not rely on hinges or latches for bonding, because the contact resistance is unstable and degrades with wear and corrosion.
- Fit a **flexible bonding strap or braid** (a common requirement is a conductor of at least 4 mm² to 6 mm² or the size required by the standard) from the door to the enclosure frame or PE bar.
- Bond removable panels, gland plates, and covers in the same way, particularly where they carry devices or EMC gaskets.
- Use conductive EMC gaskets on doors only where high shielding effectiveness is required, and keep the gasket surface free of paint.

#### PE Busbar and Distribution

- Install one **PE busbar** at the cable entry, connected to the incoming PE conductor and the enclosure.
- Run a bonding conductor from the busbar to the backplate and other major metal parts.
- Keep PE and neutral separate (apart from the single permitted bonding point of the system). Do not mix them on one busbar unless the system design requires it.
- Give each outgoing PE conductor (to a motor, field enclosure, or remote cabinet) its own terminal on the busbar, rather than daisy-chaining PE connections, so that disconnecting one device does not break the protection of another.

#### Device Grounding

| Device | Typical Guidance |
| --- | --- |
| PLC CPU and I/O modules | Follow the manufacturer's grounding diagram. Many mount on a grounded DIN rail or plate with a short dedicated functional earth connection. Never daisy-chain the earth connection through modules. |
| 24 VDC power supply | Connect the PE terminal to the PE busbar. Whether the 0 V rail is also connected to PE depends on the system design (see signal reference below). |
| Variable frequency drive | Use the PE terminals provided, with the largest conductor the terminal accepts, short and direct. Large leakage current needs duplicated or enlarged PE conductors as the manual requires. |
| EMC filter | Mount on the grounded backplate with its metal case in direct contact, and connect filter PE per the manual. |
| Surge protective devices | Connect with the shortest possible conductors to the PE bar. |
| HMI | Ground per its manual, and bond the door cutout area if the HMI frame is conductive. |
| Industrial network switches | Ground the metal housing through the rail or a PE terminal, and manage shield connections of Ethernet cables (see below). |

---

### Signal Reference and 24 VDC Grounding

Whether to connect the 0 V of the 24 VDC control circuit to PE is a design decision with different conventions.

| Approach | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Grounded 0 V** (functionally earthed, PELV type) | 0 V rail connected to PE at one point, usually at the power supply | Defined reference potential, limits voltage buildup, supports ground fault detection in some designs | A second ground path elsewhere creates a loop, and a ground fault on the 24 V line then carries current |
| **Floating (isolated) 0 V** (SELV type) | No connection to PE | No ground loop, and a first earth fault does not cause an immediate fault | Needs an insulation monitor to detect a first fault, and common-mode noise has no defined path |
| **Grounded via high-value resistor/capacitor network** | Reference tied to PE through RC | Combines a bleed path for static with limited ground current | More components, and not all equipment supports it |

**PELV** (Protective Extra-Low Voltage) circuits are earthed, and **SELV** (Safety Extra-Low Voltage) circuits are not, with both separated from higher voltages by double or reinforced insulation. Equipment instructions and the national code decide which is acceptable. Many machine standards (such as IEC 60204-1) allow either with conditions, and some require grounding of control circuits so that a single insulation fault cannot cause an unexpected machine start or prevent a stop.

**Rule:** connect the 0 V to PE at **one point** only, unless the manufacturer's diagram explicitly shows more.

---

### Shield Grounding

A **shield** reduces coupling of electric fields into signal cables. Its effectiveness depends on the termination method, not just on the presence of the shield.

#### Single-Point vs. Multipoint Shield Termination

| Method | When Appropriate | Notes |
| --- | --- | --- |
| **Single-end (one-point) grounding** | Low-frequency analog signals (e.g., 4-20 mA, thermocouple, RTD) over long runs between areas with different ground potential | Prevents ground loop current in the shield. Provides little protection against high-frequency noise because the open end acts as an antenna at high frequency. |
| **Both-end (multipoint) grounding** | High-frequency noise, and where the equipotential bonding between the two ends is excellent (e.g., within one cabinet or machine) | Shield carries high-frequency noise currents to ground. Needs low-impedance bonding between the two ends to avoid ground loop current. |
| **Hybrid grounding** | Mixed noise environment | One end solid, the other end through a capacitor (for example 10 nF to 100 nF, rated for the voltage), which blocks low-frequency loop currents and grounds the shield at high frequency [Inference: common practice, confirm value with the application]. |

Many industrial communication networks (such as Profibus, Profinet, and EtherNet/IP) specify both-end shield termination, with a low-impedance equipotential bond along the cable route. Always follow the network guidelines for the specific protocol.

**Shield termination detail.** Terminate the shield with a **360 degree clamp** to a grounded shield bar at the cable entry, rather than through a "pigtail" (a short wire connecting the shield to a terminal). A pigtail adds inductance and cancels shielding at high frequency. Where a pigtail cannot be avoided, keep it as short as possible, for example under 25 mm to 50 mm [Unverified: rule of thumb].

#### Ground Loops

A **ground loop** forms when two ground connections at different points are joined by a conductor path (such as a shield), and a potential difference between the two ground points drives current through the loop. This current produces a voltage drop along the shield that can couple into the signal.

The induced loop voltage from a changing magnetic flux $\Phi$ through the loop is, by Faraday's law:

$$V = -\frac{d\Phi}{dt}$$

and the current driven by a ground potential difference $\Delta V$ through loop resistance $R_{loop}$ is:

$$I = \frac{\Delta V}{R_{loop}}$$

**Example (illustrative values)**

Two cabinets 50 m apart have a ground potential difference of 2 V (RMS, 50 Hz) due to return currents in the building steel. A signal cable shield is grounded at both ends. The shield loop resistance is 1 Ω (shield plus bonds).

$$I = \frac{2}{1} = 2\ \text{A}$$

A shield carrying about 2 A would heat the cable and couple noise into the signal wires. Solutions: add a parallel equipotential bonding conductor (a cable tray or a heavy conductor along the cable route) so the potential difference falls and the loop current divides, ground the shield at one end only, or isolate the signal with a signal isolator.

#### Equipotential Bonding Along Cable Routes

Where cable shields are grounded at both ends, run a **parallel earthing conductor** (a bare copper conductor or a metal cable tray bonded at both ends) alongside the cable, so that most of the loop current flows through it rather than through the shield. A common guideline for the cross-section of that conductor is at least 10 times the shield cross-section [Unverified: guideline; confirm against the standard in use].

---

### VFD, Motor, and Leakage Current Considerations

Variable frequency drives create high-frequency common-mode currents through motor and cable capacitance, and through EMC filter capacitors. These currents return to the drive through the grounding system and can disturb sensitive electronics if they take a path through signal reference circuits.

- Use **shielded, symmetric motor cable** (or armored cable) and terminate the shield with 360 degree clamps at both the drive and the motor. This returns common-mode current to the drive along the shield rather than through the PE system and building steel.
- Bond the motor frame to the machine and to the PE system with a conductor that can carry the fault current.
- Keep motor cables separated from signal cables (typically 200 mm or more, and in separate trays or ducts where possible) [Unverified: follow the drive manufacturer's guide].
- **Leakage current:** EMC filters and motor cable capacitance cause continuous earth leakage current. Where leakage current exceeds 3.5 mA AC, IEC 61800-5-1 and IEC 60204-1 require special PE arrangements, such as a fixed PE connection with a minimum conductor size or a duplicated conductor, and a warning label. Where it exceeds 10 mA, additional conditions apply (for example a minimum cross-section of 10 mm²) [Unverified: confirm thresholds and requirements in the edition applicable to your equipment].
- RCDs used with drives must be of the **type** that tolerates DC and high-frequency components (typically Type B), and nuisance trips are possible from filter leakage. Follow the drive manual.

---

### Lightning and Surge Protection Bonding

Surge energy follows the lowest-impedance path. A good bonding system gives the surge a safe route and prevents dangerous voltage differences from appearing between equipment.

- Install **Surge Protective Devices (SPDs)** at the power entry, and where signal or communication cables enter or leave a protected zone.
- Connect the SPD to the PE bar with the **shortest and straightest** conductor possible. Each meter of conductor adds roughly 1 µH of inductance, producing an inductive voltage during the fast surge current rise:

$$V = L \frac{di}{dt}$$

**Example**

A surge with a rate of rise of 1 kA/µs flowing through 0.5 m of SPD ground lead (about 0.5 µH):

$$V = 0.5 \times 10^{-6}\ \text{H} \times \frac{1000\ \text{A}}{10^{-6}\ \text{s}} = 500\ \text{V}$$

This 500 V adds to the SPD's own clamping voltage, so the equipment sees a higher voltage than the SPD rating alone suggests. A short lead is therefore critical.

- Use the **lightning protection zone (LPZ)** concept of IEC 62305: define zones from the exterior (LPZ 0) to the interior of the building and cabinet, with bonding and SPDs at each zone boundary.
- Bond all incoming metallic services (power, water, gas, communication shields, cable trays) to the main earthing terminal at the point of entry.
- Where buildings are connected by cables, use a bonded network of earth conductors between them (a meshed earthing system) to reduce potential differences during a surge.

---

### Grounding Electrode System and Earth Resistance

The grounding electrode system connects the installation to the earth. For personal safety in TN systems the fault current returns through the metallic conductor path rather than through the soil, so the earth electrode resistance is less critical to disconnection time. In TT systems the earth electrode is part of the fault loop and its resistance matters directly.

#### Electrode Types

| Electrode | Notes |
| --- | --- |
| Driven ground rod | Commonly 1.5 m to 3 m copper-clad or galvanized steel |
| Ground plate or strip | Buried plate, or horizontal strip conductor |
| Ring electrode | Conductor loop around the building |
| Foundation (concrete-encased) electrode | Reinforcing steel or a conductor within the foundation, with good long-term stability |
| Ground grid or mesh | Used for industrial sites and substations |

#### Resistance of a Single Rod

An approximate formula for a vertical rod of length $L$ and diameter $d$ in soil of resistivity $\rho$ is:

$$R \approx \frac{\rho}{2\pi L}\left(\ln\frac{4L}{d} - 1\right)$$

**Example (illustrative values)**

A 3 m rod of 16 mm diameter in soil with $\rho = 100\ \Omega\cdot\text{m}$:

$$R \approx \frac{100}{2\pi \times 3}\left(\ln\frac{4 \times 3}{0.016} - 1\right) = 5.31 \times (\ln 750 - 1) = 5.31 \times 5.62 \approx 29.8\ \Omega$$

Soil resistivity varies widely with moisture, temperature, and soil type, so field measurement is necessary for any design that depends on a target value. Multiple rods spaced at least their own length apart reduce resistance, though not in direct proportion because their zones overlap. Values such as 25 Ω or 5 Ω are sometimes used as targets, but the required value depends on the code, the system, and the application [Unverified: confirm the requirement].

#### Earth Resistance Measurement

Common methods include the **fall-of-potential (three-point) method** with a test current electrode and a potential probe placed at distance, the **clamp-on method** for loops with multiple parallel paths, and **earth resistivity (Wenner four-point) surveys** before design. Use a calibrated earth tester and record soil conditions at the time of the test.

---

### Common Grounding Errors in PLC Installations

| Error | Consequence | Correction |
| --- | --- | --- |
| Painted backplate or painted bonding point | High-impedance bond, poor EMC | Remove finish at contact points and use bonding hardware |
| Long, thin ground wires to devices | High inductance, ineffective at high frequency | Use short, flat, wide straps to the backplate |
| Daisy-chaining PE through devices | One removed device interrupts protection for the rest | Star-connect each PE to a bus |
| Neutral-ground bond downstream of the service | Neutral current in PE and enclosures, noise and shock risk | Bond only at the permitted point |
| Shield grounded with a pigtail | Reduced shielding at high frequency | Use 360 degree clamps |
| Shield grounded at both ends without equipotential bonding | Ground loop current in the shield | Add parallel bonding conductor, or ground one end |
| Shield used as a signal return | Noise couples into the signal | Use a separate conductor |
| Multiple 0 V to PE connections | Ground loops through the control circuit | One 0 V to PE connection only |
| Hinges used for door bonding | Unreliable bond | Fit a dedicated bonding strap |
| SPD with long leads | High let-through voltage | Shorten and straighten the SPD ground path |
| Separate "clean ground" electrode not bonded to the main earth | Hazardous potential difference during faults, and a code violation in most jurisdictions | Bond all grounding electrodes together |
| Ignoring leakage current from VFD filters | Nuisance RCD trips, or unsafe touch currents | Follow the drive manual PE requirements |

A particular misconception is the "isolated" or "clean" ground, which is an earth electrode installed separately from the building system to avoid noise. Separate grounding electrodes must be bonded together under most electrical codes, and independent grounding allows dangerous potential differences between systems during a fault or lightning event. Where isolated grounding receptacles or isolated ground terminals are used, they remain connected to the equipment grounding system through an insulated conductor, not to a separate electrode.

---

### Testing and Verification

#### Protective Bonding Continuity

- Measure resistance between the PE terminal and each exposed conductive part with a low-resistance ohmmeter that applies a specified test current (IEC 60204-1 describes a test current in the range of 0.2 A to 10 A from a source with no-load voltage not above 24 V) [Unverified: confirm test current and acceptance limits for the edition in force].
- Typical panel-internal bonds measure in the low milliohm range. A high or unstable reading indicates a poor joint.

#### Earth Fault Loop Impedance

- Measure $Z_s$ at the farthest point of each circuit with a loop impedance tester, and compare it with the maximum permitted for the protective device.
- Test with the instrument manufacturer's method, and consider that a loop tester with an RCD in the circuit may trip it, which some instruments handle with a no-trip mode.

#### Insulation Resistance

- Measure at 500 V DC (typical) between live conductors and PE with sensitive electronics disconnected. A typical minimum is 1 MΩ, but confirm the requirement in the standard.

#### Earth Electrode Resistance

- Use the fall-of-potential, clamp-on, or other appropriate method as described above, and record the season and soil conditions.

#### Noise and Signal Quality Checks

- Check analog signals for noise using an oscilloscope or the PLC's own diagnostic values, with the process running and drives operating.
- Verify communication error counters on industrial networks under load.
- Use a **current clamp** around the shield or around cable pairs to detect circulating ground loop current.

#### Periodic Inspection

Grounding degrades through corrosion, loosened fasteners, and modifications. Inspect and re-test at defined intervals, and after any modification or fault event. Thermography and torque checks are useful during maintenance outages.

**Example script to log a continuity test series and flag exceedances**

```python
import csv

LIMIT_MOHM = 100.0   # example limit; use the applicable standard/spec

def check_bonding(csv_path, limit_mohm=LIMIT_MOHM):
    """CSV columns: point, resistance_mohm, test_current_A"""
    failures = []
    with open(csv_path, newline="") as fh:
        for row in csv.DictReader(fh):
            r = float(row["resistance_mohm"])
            status = "PASS" if r <= limit_mohm else "FAIL"
            print(f'{row["point"]:<28} {r:>8.1f} mΩ  @ {row["test_current_A"]} A  {status}')
            if status == "FAIL":
                failures.append(row["point"])
    return failures

if __name__ == "__main__":
    bad = check_bonding("bonding_test.csv")
    print("Failures:", bad if bad else "none")
```

**Output (illustrative)**

```text
PE bar to enclosure             4.0 mΩ  @ 10 A  PASS
PE bar to door strap           11.0 mΩ  @ 10 A  PASS
PE bar to VFD heatsink          8.0 mΩ  @ 10 A  PASS
PE bar to gland plate         145.0 mΩ  @ 10 A  FAIL
Failures: ['PE bar to gland plate']
```

The failing gland plate would be re-bonded (paint removed, hardware replaced) and re-tested. The 100 mΩ limit is only an example, because real limits come from the standard and the project specification.

---

### Design Workflow

```mermaid
flowchart TD
    A["Identify supply system type: TN-S, TN-C-S, TT, or IT"] --> B["Define main earthing terminal and electrode system"]
    B --> C["Size PE conductors by fault current and code tables"]
    C --> D["Design panel bonding: backplate, door, rails, PE bus"]
    D --> E["Decide 0 V reference strategy: grounded, floating, or RC"]
    E --> F["Select shield termination method per signal and protocol"]
    F --> G["Plan equipotential bonding along cable routes and between buildings"]
    G --> H["Place SPDs at zone boundaries with short leads"]
    H --> I["Check VFD leakage current and RCD compatibility"]
    I --> J["Document in drawings and installation notes"]
    J --> K["Install, then test: continuity, loop impedance, insulation, earth resistance"]
    K --> L{"All tests pass?"}
    L -- "No" --> M["Locate defect, correct, re-test"]
    M --> K
    L -- "Yes" --> N["Record results and schedule periodic re-inspection"]
```

---

### Practical Checklist

| Area | Check |
| --- | --- |
| System | Earthing arrangement identified, and neutral-ground bonded at the permitted point only |
| PE conductors | Sized per code, green-yellow, one per terminal, no switches or fuses in the PE path |
| Panel bonding | Backplate bare and bonded, door strap fitted, rails bonded, paint removed at joints |
| PE distribution | Star topology from the PE bar, with no daisy-chaining through devices |
| 24 VDC reference | One defined 0 V to PE connection, or documented floating design with insulation monitoring |
| Shields | Termination method chosen per signal type and protocol, 360 degree clamps, equipotential bond where both ends are grounded |
| VFD and motors | Shielded motor cable terminated at both ends, PE per the leakage current rules |
| SPDs | Installed at entries, shortest possible ground leads |
| Electrodes | All bonded together, with resistance measured where required |
| Field metalwork | Cable trays, machine frames, and enclosures bonded into one equipotential network |
| Verification | Continuity, loop impedance, insulation, and electrode tests recorded |
| Maintenance | Inspection interval defined, with re-test after modification |

---

**Conclusion**

Grounding and bonding systems combine two goals that need different design thinking. Safety demands a continuous, adequately sized, low-impedance path that lets protective devices clear faults fast. EMC demands short, wide, low-inductance connections, controlled shield terminations, and an equipotential network that keeps ground loop currents out of signal circuits. Good PLC installations use a single defined earth reference, a star-connected PE structure, bare bonded backplates and doors with dedicated straps, 360 degree shield terminations, SPDs with short leads, and equipotential bonding along cable routes. Verification by continuity, loop impedance, insulation, and electrode tests, with periodic re-inspection, keeps the system effective as the installation ages. Because requirements differ across IEC and North American codes and between editions, the final design must be checked against the codes and the equipment manufacturers' instructions that apply to the project.

**Related Topics**

- Shielding, cable routing, and segregation in industrial installations
- EMC filtering and VFD installation practice
- Surge protection and lightning protection zones (IEC 62305)
- Isolation techniques: signal isolators, optocouplers, and isolation transformers
- Earth fault protection: RCDs, ground-fault relays, and insulation monitoring devices
- Functional earth and PELV/SELV circuit design
- Earth electrode design, soil resistivity surveys, and earth testing methods
- Industrial network cabling and shield practice (Profinet, EtherNet/IP, Profibus)
- Panel inspection and testing before shipping
- Hazardous area bonding and static electricity control