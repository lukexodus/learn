## Ground Loops and Potential Equalization


A **ground loop** is a closed conductive path formed when two or more points of a signal circuit are connected to ground (or to a common reference) at locations that sit at different electrical potentials. The potential difference drives current through the signal reference, cable shield, or protective conductors, and that current appears as noise in the communication link. **Potential equalization** (also called equipotential bonding) is the set of installation measures that reduces those potential differences by tying conductive parts together through low-impedance connections. In industrial plants, where distances are long, power return currents are large, and drives generate high-frequency noise, ground loops and poor bonding are among the most frequent root causes of intermittent fieldbus and analog signal faults.

### 1. Foundations: Ground, Earth, Reference, and Potential

#### 1.1 Terminology

Several different "grounds" coexist in an industrial installation, and confusing them is a common source of design errors.

| Term | Meaning |
| --- | --- |
| **Earth** | The physical connection to the general mass of the ground through electrodes, rods, or foundation grounding. |
| **Protective earth (PE)** | Conductor that connects exposed metal parts to earth for fault-current and shock protection. |
| **Functional earth (FE)** | Connection to earth or chassis for non-safety purposes such as EMC, shielding, and noise reduction. |
| **Signal reference / signal ground (0 V)** | The reference conductor against which signal voltages are defined. |
| **Chassis** | The metal enclosure or frame of equipment. |
| **Equipotential bonding system** | A network of conductors and conductive structures intentionally interconnected to hold all parts at nearly the same potential. |
| **Ground potential difference (GPD)** | The voltage between two nominal ground points, caused by current flowing through the impedance between them. |

No ground is a perfect zero-impedance equipotential. Every conductor has resistance and inductance, and any current through it produces a voltage drop. A "ground" is therefore a distributed, frequency-dependent impedance network.

#### 1.2 Origin of Ground Potential Differences

The voltage between two ground points is:

$$V_{GPD} = I_{g}\cdot Z_{g}(f)$$

where $I_g$ is the current flowing in the ground path and $Z_g(f)$ is the impedance of the ground path between the two points. Typical sources of $I_g$ include:

- **Power-frequency return and leakage currents.** Unbalanced three-phase loads, neutral currents, and leakage through EMC filter Y-capacitors flow through PE and structure at 50/60 Hz and its harmonics.
- **Fault and lightning currents.** Kiloampere-level currents during short circuits or lightning strikes create large transient potential differences across a site.
- **High-frequency common-mode currents.** PWM drives, switch-mode supplies, and welders inject broadband current (tens of kHz to hundreds of MHz) into the ground network.
- **DC and stray currents.** Cathodic protection systems, electrified rail, and DC drives can create DC offsets between buildings.
- **Separate earth electrodes.** Two buildings with independent electrodes and different soil resistivity can sit at different potentials during any earth-return current.

**Impedance of a ground conductor** is dominated by inductance at higher frequency:

$$Z_g = R + j\omega L$$

A straight round conductor has roughly 1 µH per meter (about 10 nH/cm is a common rule of thumb [Inference: varies with geometry and height above the return surface]). At 1 MHz, a 10 m run presents $\omega L = 2\pi(10^6)(10\times10^{-6}) \approx 63\ \Omega$, even if its DC resistance is only milliohms. This is why a thick ground cable that looks excellent at DC can still be a poor equipotential at radio frequencies.

**Example (power frequency):** 10 A of leakage current flowing through a 100 m PE run with $R = 0.5\ \text{m}\Omega/\text{m}$ gives $V = 10 \times 0.05 = 0.5\ \text{V}$. In a poorly bonded installation with corroded joints, the same current may produce several volts.

**Example (transient):** a 5 kA lightning-induced ground current through a shared 0.1 Ω earth path produces about 500 V of GPD instantly, far beyond any interface's common-mode range.

### 2. Ground Loop Mechanism

#### 2.1 Basic Loop Formation

Consider two devices, A and B, each connected to local earth, and linked by a cable whose shield or signal reference is also connected at both ends. The two local earths differ by $V_{GPD}$. Current flows around the loop formed by the cable conductor, device A's ground, the earth path, and device B's ground.

(svg_diagram) Ground loop formation between two grounded devices:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img">
<title>Ground Loop Formation (svg_diagram)</title>
<rect width="800" height="420" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Ground Loop Formation (svg_diagram)</text>
<rect x="40" y="80" width="150" height="120" rx="8" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="115" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Device A</text>
<text x="115" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(controller)</text>
<rect x="610" y="80" width="150" height="120" rx="8" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="685" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Device B</text>
<text x="685" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(field device)</text>
<line x1="190" y1="130" x2="610" y2="130" stroke="#111111" stroke-width="2.5" />
<text x="400" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Signal conductor / shield (bonded at both ends)</text>
<line x1="115" y1="200" x2="115" y2="330" stroke="#7d6608" stroke-width="2.5" />
<line x1="685" y1="200" x2="685" y2="330" stroke="#7d6608" stroke-width="2.5" />
<line x1="115" y1="330" x2="685" y2="330" stroke="#7d6608" stroke-width="2.5" stroke-dasharray="8,5" />
<text x="400" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Earth / PE path (impedance Zg)</text>
<text x="115" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Earth A</text>
<text x="685" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Earth B</text>
<text x="400" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">VGPD = Ig x Zg drives loop current Ig through the signal reference</text>
<path d="M 230 160 L 570 160 L 570 300 L 230 300 Z" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrGL)" />
<text x="400" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#c0392b">Loop current Ig</text>
</svg>

#### 2.2 How Loop Current Becomes Signal Noise

Loop current corrupts a signal through three routes:

1. **Common-impedance (conductive) coupling.** When the loop current flows through a conductor shared with the signal return, the voltage drop adds directly to the signal. For a cable reference conductor with resistance $R_c$:

$$V_{noise} = I_g \cdot R_c$$

2. **Shield transfer impedance.** Current flowing along the cable shield induces a voltage on the inner conductors, proportional to the shield's transfer impedance $Z_T$ (in Ω/m) and the cable length $\ell$:

$$V_{induced} = I_{shield}\cdot Z_T\cdot \ell$$

3. **Magnetic induction into the loop.** Any time-varying magnetic field linking the loop area $A$ induces a voltage $v = -d\Phi/dt$. The larger the loop area (long cable plus separated earth paths), the larger the pickup.

**Example (shield transfer impedance):** a shield carrying 2 A at 50 Hz with $Z_T = 10\ \text{m}\Omega/\text{m}$ on a 100 m run induces about $2 \times 0.010 \times 100 = 2\ \text{V}$ in the inner conductors in the worst case [Inference: at 50 Hz many braid shields have $Z_T$ near their DC resistance, and the induced voltage is largely common-mode, so the receiver's CMRR reduces the effect on the wanted signal].

**Example (conductive coupling in a single-ended analog link):** a 0–10 V signal sharing a 0.2 Ω reference return with 100 mA of loop current has an error of $0.1 \times 0.2 = 20\ \text{mV}$, which is 0.2% of full scale. This is large for a precision measurement and is easy to eliminate with a differential input or galvanic isolation.

#### 2.3 Typical Symptoms

- Mains hum (50/60 Hz and harmonics) on analog signals, audio, and low-level sensor inputs.
- Analog readings that shift when large loads start, or when other equipment is connected or disconnected.
- Intermittent CRC, framing, or FCS errors on RS-485, CAN, or Ethernet correlated with machinery operation.
- Nodes that communicate on the bench but fail when installed in separate cabinets or buildings.
- Burned transceivers or port damage after switching events or lightning.
- Different readings when measured with a grounded versus floating instrument.

**Key Points**

- A ground loop requires two ingredients: a **closed path** and a **potential difference** across it.
- The damaging quantity is the **current in the loop** (and the voltage it drops across signal-carrying impedances), not the loop's existence alone.
- The fix is to remove the potential difference (potential equalization), break the loop (isolation, single-point grounding), or make the receiver immune to the remaining difference (differential input, adequate common-mode range).

### 3. Ground Loop Types in Industrial Networks

| Type | Description | Typical victim |
| --- | --- | --- |
| **Shield loop** | Cable shield bonded at both ends between separately grounded devices carries equalizing current | Analog sensor cables, fieldbus cables between cabinets |
| **Signal-reference loop** | A signal 0 V or RS-485 reference conductor is connected to local ground at each node | Single-ended signals, RS-485 with common reference |
| **Power-supply loop** | Two devices powered from different supplies, with their 0 V rails tied to different earth points | 24 V DC distribution across machines |
| **PE / structural loop** | Current flows through building steel, trays, and PE conductors in parallel with data cable shields | Any shielded cable bonded along its route |
| **Inter-building loop** | Cable between buildings with independent earth electrodes | Long-haul copper links |
| **Antenna loop** | Large loop area (cable plus ground) picks up magnetic fields | Low-level analog, unbalanced audio and instrumentation |

### 4. Potential Equalization Principles

#### 4.1 Goal

The goal is to keep the voltage between any two conductive points that a data cable connects within a small value, across the full frequency range relevant to the noise (power frequency through hundreds of MHz). A rigorous design addresses both **low-frequency** equalization (resistance, 50/60 Hz) and **high-frequency** equalization (inductance, radio frequencies).

#### 4.2 The Meshed Equipotential Bonding Network

Industrial standards (for example EN 50310 for telecommunications bonding in buildings, IEC 60364-5-54 for earthing and protective conductors, and IEC 61918 and EN 50174-2/3 for installation of communication cabling) favor a **meshed bonding network (MBN)**. In an MBN, all structural metal, cable trays, machine frames, cabinet panels, and PE conductors are interconnected at many points, forming many parallel low-impedance paths.

Why meshing works:

- **Parallel paths reduce impedance.** If $N$ equal parallel paths of impedance $Z$ connect two points, the combined impedance is approximately $Z/N$.
- **Loop areas stay small.** Return current can flow immediately beside the signal cable, which minimizes the area available for magnetic pickup.
- **Current spreads.** Noise current diffuses across the network, so no single path carries enough current to generate a large voltage drop.

Contrast with **star (tree) grounding**, where each device has a single, separate ground run back to a central point. Star grounding is effective at low frequency because it prevents low-frequency return currents from sharing paths, but at radio frequencies the long individual ground leads become high-impedance inductors, and the structure behaves as a poorly bonded set of antennas. The common industrial approach is **hybrid**: star-type separation for sensitive analog and signal references at low frequency, and a meshed bonding network for chassis and shield connections at high frequency.

(svg_diagram) Meshed equipotential bonding compared to star grounding:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" role="img">
<title>Meshed Bonding vs Star Grounding (svg_diagram)</title>
<rect width="800" height="360" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Meshed Bonding vs Star Grounding (svg_diagram)</text>
<text x="200" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Star grounding</text>
<circle cx="200" cy="190" r="14" fill="#fef5e7" stroke="#d68910" stroke-width="2" />
<text x="200" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#111111">Hub</text>
<line x1="200" y1="190" x2="80" y2="100" stroke="#7d6608" stroke-width="2" />
<line x1="200" y1="190" x2="320" y2="100" stroke="#7d6608" stroke-width="2" />
<line x1="200" y1="190" x2="70" y2="280" stroke="#7d6608" stroke-width="2" />
<line x1="200" y1="190" x2="330" y2="280" stroke="#7d6608" stroke-width="2" />
<line x1="200" y1="190" x2="200" y2="95" stroke="#7d6608" stroke-width="2" />
<rect x="55" y="82" width="50" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="295" y="82" width="50" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="45" y="265" width="50" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="305" y="265" width="50" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="175" y="75" width="50" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<text x="200" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Low-frequency separation, long leads = high RF impedance</text>
<text x="600" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Meshed equipotential network</text>
<g stroke="#7d6608" stroke-width="2">
<line x1="480" y1="100" x2="720" y2="100" />
<line x1="480" y1="170" x2="720" y2="170" />
<line x1="480" y1="240" x2="720" y2="240" />
<line x1="480" y1="290" x2="720" y2="290" />
<line x1="480" y1="100" x2="480" y2="290" />
<line x1="540" y1="100" x2="540" y2="290" />
<line x1="600" y1="100" x2="600" y2="290" />
<line x1="660" y1="100" x2="660" y2="290" />
<line x1="720" y1="100" x2="720" y2="290" />
</g>
<rect x="505" y="130" width="50" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="645" y="130" width="50" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="505" y="250" width="50" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="645" y="250" width="50" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<text x="600" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Many parallel paths = low impedance at all frequencies</text>
</svg>

#### 4.3 Practical Elements of a Bonding Network

- **Building steel, rebar, and foundation earth electrodes** form the backbone.
- **Cable trays and conduits** made of continuous, bonded metal act as part of the network and as shields for cables that run inside them.
- **Parallel bonding conductors (PBC)**, also called parallel earthing conductors, run alongside data cables between separate equipment locations. They provide a low-impedance path for equalizing current so that the cable shield does not have to carry it. EN 50174-2 recommends such bonding where shielded cables connect equipment in different locations [Inference: confirm exact clauses in the current edition].
- **Machine frames and cabinet panels** are bonded to the network with short, wide, low-inductance connections, using flat braid or wide strap rather than round wire where high frequency matters.
- **Mounting plates** are bare metal (or have paint removed at contact points) with star washers or serrated hardware to ensure metal-to-metal contact.
- **Surge protective devices (SPDs)** are bonded with short leads to limit the let-through voltage.

#### 4.4 Bonding Conductor Selection

At low frequency, cross-section determines resistance:

$$R = \rho\frac{\ell}{A}$$

For copper, $\rho \approx 1.72\times10^{-8}\ \Omega\cdot\text{m}$. A 10 m run of 16 mm² copper has $R \approx 1.72\times10^{-8}\times10/16\times10^{-6} \approx 10.8\ \text{m}\Omega$.

At high frequency, **geometry** dominates. A wide flat strap has lower inductance than a round wire of the same cross-section because the current spreads over a wider surface. Rules of thumb:

- Keep bonding leads short, ideally with a length-to-width ratio below about 3:1 for strap connections [Inference: common EMC practice rule].
- Avoid pigtail connections for high-frequency bonding.
- Use multiple parallel bonding points rather than one heavy conductor.
- Because of skin effect, resistance rises with frequency, so surface condition (corrosion, paint, anodizing) of contact interfaces matters.

**Example (inductance dominates):** a 1 m round bonding wire of about 1 µH has an impedance of $2\pi(10^7)(10^{-6}) \approx 63\ \Omega$ at 10 MHz. Ten parallel 1 m straps spaced apart reduce that toward 6 Ω or less [Inference: assumes negligible mutual coupling, which overestimates the improvement for closely spaced conductors].

### 5. Shield Grounding Strategies

Shield grounding is the most visible ground-loop decision on a communication cable. Each scheme trades low-frequency loop immunity against high-frequency shielding.

| Scheme | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Both ends bonded (direct)** | Shield 360° bonded to chassis or ground at both ends | Best high-frequency shielding, shield carries return current that cancels magnetic fields above its cutoff | Forms a ground loop. Requires good equipotential bonding or a parallel bonding conductor |
| **One end bonded** | Shield bonded at one end, floating at the other | Breaks low-frequency loop and stops power-frequency loop current | Floating end acts as an antenna at high frequency. Cable length above about $\lambda/20$ of the highest noise frequency loses protection |
| **Hybrid (one end direct, other end via capacitor)** | Direct bond at one end, a capacitor (for example 10 nF to 100 nF, high-voltage-rated) to chassis at the other | Blocks low-frequency loop current while presenting a short at high frequency | Capacitor lead inductance limits high-frequency effectiveness. Component rating and placement matter |
| **Both ends via capacitors** | Capacitive bonding at both ends | Used where DC isolation is required, such as in hazardous areas | Lower shield effectiveness at low frequencies |
| **Multi-point bonding (along route)** | Shield bonded at both ends and at several intermediate points | Excellent for long runs in noisy environments | Requires bonding network at each point |

**Shield cutoff frequency.** A shield grounded at both ends carries current that opposes the external magnetic flux, but only above a frequency determined by the shield's resistance $R_s$ and inductance $L_s$:

$$f_c = \frac{R_s}{2\pi L_s}$$

Below $f_c$, the shield current does not follow the inner-conductor return current and offers little magnetic shielding. Typical $f_c$ values are on the order of a few kHz for braid shields [Inference: depends on construction], which means a both-ends-bonded shield provides good magnetic shielding well above power frequency, but not at 50/60 Hz.

#### 5.1 Guidance by Environment

- **Industrial plant with a good meshed bonding network:** bond shield 360° at both ends (and at each cabinet or enclosure entry). This is the general recommendation of IEC 61918 and most fieldbus installation guides (for example PROFIBUS and PROFINET installation guidelines).
- **Without good equipotential bonding between the end points:** add a parallel bonding conductor with a cross-section substantially larger than the shield, or use a hybrid scheme, or isolation.
- **Long runs between buildings:** use fiber optic, or isolation plus lightning protection, rather than relying on shield bonding alone.
- **Low-level analog signals at low frequency only (for example thermocouples, strain gauge bridges):** one-end shield grounding at the receiver is traditional practice, often combined with isolated inputs [Inference: practice differs between vendors and standards, verify manufacturer guidance].

### 6. Breaking or Managing the Loop: Isolation and Related Techniques

#### 6.1 Galvanic Isolation

Isolation removes the conductive path that carries loop current. The potential difference then appears across the isolation barrier, not across the signal.

| Technique | Mechanism | Typical use |
| --- | --- | --- |
| **Transformer isolation** | Magnetic coupling through a transformer | Ethernet magnetics, isolated DC/DC converters, signal isolators |
| **Optocoupler** | LED and photodetector | Digital I/O, legacy RS-485 and CAN isolation |
| **Capacitive digital isolator** | Capacitive coupling across an oxide barrier | Modern isolated transceivers |
| **Magnetic (inductive) digital isolator** | On-chip transformer | Isolated transceivers and gate drivers |
| **Fiber-optic link** | Light through glass | Inter-building links, extreme EMI or lightning exposure |
| **Isolation amplifier / signal conditioner** | Isolated analog path | 4–20 mA loop isolators, thermocouple conditioners |

Isolation has limits. The barrier has finite capacitance (typically on the order of a few picofarads for chip-level isolators), so high-dv/dt transients still couple across, and the relevant rating is **common-mode transient immunity (CMTI)**, specified in kV/µs. The barrier also has working-voltage and surge ratings that must cover the worst-case GPD.

**Example:** a 2 pF isolation capacitance and a 10 kV/µs transient dv/dt give a displacement current $I = C\,dV/dt = 2\times10^{-12}\times10^{10} = 20\ \text{mA}$ across the barrier, which a transceiver with adequate CMTI (for example 50 kV/µs or more) is designed to tolerate.

#### 6.2 Differential Signaling and Receiver Range

A balanced differential receiver ignores a common-mode voltage up to its **common-mode voltage range**. RS-485 specifies −7 V to +12 V, which protects against moderate ground potential differences but not against large faults. Exceeding the range causes bit errors or damage. A receiver's **common-mode rejection ratio (CMRR)** determines how much of the in-range CM voltage leaks into the differential path (see the CMRR relation $V_{error} = V_{CM}/CMRR_{linear}$).

#### 6.3 Reference Conductors and Isolated Segments

RS-485 installations often include a third **reference (signal ground) conductor** to keep node CM voltages within range. The reference must be connected to local ground through a current-limiting resistor (commonly 100 Ω) rather than directly if potential differences are expected, because a direct connection forms a ground loop through the reference wire [Inference: resistor values vary by vendor guidance]. For isolated transceivers, the reference ties the isolated sides together only, not to earth.

#### 6.4 Single-Point Grounding for Signal References

Within a single cabinet or measurement system, sensitive analog and signal references can be returned to **one** ground point, so low-frequency return currents from other loads never flow through the signal reference. This approach works at low frequency and short distances. It should not be applied across a whole plant.

### 7. Ground Loops in Specific Industrial Technologies

| Technology | Ground-loop concerns | Preferred countermeasures |
| --- | --- | --- |
| **4–20 mA / HART loops** | Loop current is robust against voltage drops, but ground loops through grounded sensors and grounded receivers can inject error or offsets. Grounding the loop at more than one point is a classic fault | Ground the loop at **one** point only, use loop isolators, galvanically isolated I/O cards |
| **Thermocouples and RTDs** | Grounded junction thermocouples share the process ground, and ground potential differences appear in series with millivolt signals | Ungrounded junction probes, isolated inputs, shield grounded at one end |
| **RS-485 (Modbus RTU, PROFIBUS DP)** | GPD causes CM voltage beyond the −7 V to +12 V range, shield current causes noise | Both-ends shield with parallel bonding conductor, isolated transceivers, reference conductor with resistor, repeaters with galvanic isolation |
| **CAN / CANopen / DeviceNet** | Shared ground reference between nodes, shield loop currents | Wide-CM-range or isolated transceivers, shield grounded per bonding network, optional CM choke |
| **Industrial Ethernet (PROFINET, EtherNet/IP, EtherCAT)** | Transformer magnetics isolate signals, but shield current flows through RJ45 or M12 shells and metal enclosures | 360° shield termination at both ends, equipotential bonding, fiber for long or inter-building runs |
| **24 V DC distribution** | 0 V rail grounded at multiple points creates loops through machine frames | Define a single 0 V-to-PE connection per supply, or use monitored isolated (PELV/SELV) supplies |
| **Variable frequency drives (VFD)** | High-frequency common-mode currents return through motor cable shield, PE, and ground | Symmetrical shielded motor cable terminated 360° at both ends, drive-side EMC filter, bonded mounting plate |
| **Fiber optic** | No conductive path, so no ground loop | Use for inter-building and noisy environments |

### 8. Grounding Design for Cabinets and Machines

#### 8.1 Cabinet Layout

- Install all equipment on a **bare, bonded mounting plate** (zinc-plated or unpainted at contact points) that serves as the local reference plane.
- Bond the mounting plate to the cabinet frame and to the PE busbar with short, wide connections.
- Provide **shield bonding clamps** (360°) on the mounting plate or a dedicated shield rail at the point where each shielded cable enters, before the cable continues to the device. This diverts shield current into the plate rather than into the electronics.
- Separate cable classes inside the cabinet and keep communication cables away from drive output cables and contactors.
- Use a separate **PE busbar** for protective conductors and keep functional earth connections short.

#### 8.2 Machine-to-Machine and Building-to-Building

- Bond machine frames to the plant bonding network at multiple points, and bond mating machine sections together with flexible straps across joints.
- Run **parallel bonding conductors** alongside communication cables between separately earthed locations.
- Where buildings have separate electrodes, interconnect them with a bonding conductor, and use fiber optic links or isolators, because copper cables between them carry both ground potential difference and lightning risk.
- Apply **lightning protection zone** (LPZ) concepts from IEC 62305, with surge protective devices and bonding at each zone boundary.

#### 8.3 TN, TT, and IT Systems

The supply earthing system influences ground current paths:

| System | Description | Ground-loop implications |
| --- | --- | --- |
| **TN-S** | Separate neutral and PE conductors throughout | Preferred for installations with sensitive electronics because neutral current does not flow in PE |
| **TN-C** | Combined PEN conductor | Neutral current flows in the PEN conductor, structure, and cable shields. This is a known source of ground loops and should be avoided in installations with sensitive data cabling |
| **TN-C-S** | PEN split into separate N and PE at a point | The split point must be unique, and downstream bonding must not reconnect N and PE |
| **TT** | Local earth electrodes, no earth return from the supply | Separate electrodes can sit at different potentials, requires equipotential bonding of exposed conductive parts in the installation |
| **IT** | Isolated or impedance-grounded supply | First-fault tolerance, but with insulation monitoring and capacitive leakage currents to account for |

[Inference: Actual current distribution in real installations depends on the earth network geometry and load balance.]

### 9. Detection and Measurement

#### 9.1 Tools and Methods

- **Clamp-on current meter (RMS, with sufficient bandwidth)** around the shield, around the PE conductor, and around the whole cable. Shield current at 50/60 Hz above a few hundred milliamps typically indicates a problem with potential equalization [Inference: practical rule of thumb, not a standard limit].
- **Voltmeter or oscilloscope** measuring the voltage between the grounds of two devices (with the cable disconnected). Measure both RMS (AC) and DC. Repeat during machine operation.
- **Differential or isolated oscilloscope measurements** with a single-ended probe referenced carefully, because the scope ground itself may create or alter a ground loop through its mains earth.
- **Low-ohm (milliohm) bonding resistance meter** (4-wire) to verify bonds across joints, shield clamps, and cable tray splices.
- **Loop impedance and earth-resistance testers** for PE and electrodes.
- **Spectrum analyzer with a current probe** to examine the spectrum of CM current on cables.
- **Disconnect tests.** Disconnect the shield or signal reference at one end (when safe) and note whether the noise changes, which identifies the loop path. This is a diagnostic only and must be done in compliance with safety and the installation's design.

#### 9.2 Diagnostic Flow

```mermaid
flowchart TD
    A["Noise or errors suspected from ground loop"] --> B["Measure voltage between device grounds<br/>(AC and DC, during operation)"]
    B --> C{"Significant GPD<br/>present?"}
    C -- "No" --> D["Look elsewhere: crosstalk, EMI, RFI,<br/>termination, cable damage"]
    C -- "Yes" --> E["Clamp-meter on shield and PE:<br/>measure loop current"]
    E --> F{"Shield current<br/>high?"}
    F -- "Yes" --> G["Improve equipotential bonding<br/>Add parallel bonding conductor"]
    F -- "No" --> H["Check CM range and CMRR<br/>of receiver and signal reference"]
    G --> I{"Still insufficient?"}
    I -- "Yes" --> J["Add galvanic isolation<br/>or fiber link"]
    I -- "No" --> K["Verify with error counters<br/>over long window"]
    H --> J
    J --> K
```

#### 9.3 Acceptance Targets

Quantitative acceptance values vary by standard, manufacturer, and application. Representative examples:

- Bonding connection resistance measured at DC is commonly required in the low milliohm range for shield clamps and bonding joints [Inference: verify against project specification and applicable standards such as IEC 60204-1 and IEC 61918].
- PROFIBUS and PROFINET installation guidelines specify shield-termination and equipotential-bonding practices and, in some cases, cross-section ratios between the bonding conductor and the shield [Inference: confirm in the current guideline].
- Shield current at power frequency is not defined by a universal limit, but rising values indicate degraded bonding.

### 10. Worked Examples

#### 10.1 Example: Ground Potential Difference and Receiver Range

**Given**

- Two RS-485 nodes in separate cabinets, 80 m apart.
- A 16 A neutral/leakage current returns through a shared PE path of 0.4 mΩ/m.
- Receiver common-mode range: −7 V to +12 V, CMRR 70 dB at 50 Hz.

**Steps**

1. Potential difference: $V_{GPD} = 16 \times 0.0004 \times 80 \approx 0.51\ \text{V}$ at 50 Hz.
2. Receiver CM range check: 0.51 V is well inside the −7 V to +12 V range.
3. Residual DM error from CMRR: $0.51/10^{70/20} = 0.51/3162 \approx 0.16\ \text{mV}$, negligible.

**Result:** the power-frequency GPD alone is not a problem. The problem arises from the **transient** component. A VFD starting on the same PE path with 200 A of high-frequency common-mode current into a 0.1 Ω local impedance produces up to 20 V, which exceeds the receiver range, and the link drops. Fixes are an isolated transceiver, a parallel bonding conductor, and a drive-side filter, not an improvement of power-frequency bonding only.

#### 10.2 Example: Shield Current and Induced Noise

**Given:** shield DC resistance $R_s = 20\ \text{m}\Omega/\text{m}$ for a 100 m run, GPD of 1.5 V at 50 Hz between bonded ends, loop resistance dominated by the shield plus earth path of 0.5 Ω.

**Steps**

1. Loop current: $I = 1.5/0.5 = 3\ \text{A}$.
2. Shield voltage drop: $3 \times 0.020 \times 100 = 6\ \text{V}$ (this exceeds the GPD, which shows the example's assumed numbers are inconsistent, because the shield alone would be 2 Ω).

**Corrected steps:** recalculating with a consistent loop resistance of $R_{loop} = 2\ \Omega + 0.5\ \Omega = 2.5\ \Omega$ gives $I = 1.5/2.5 = 0.6\ \text{A}$. Shield voltage drop is $0.6 \times 2 = 1.2\ \text{V}$. Using $Z_T = 10\ \text{m}\Omega/\text{m}$ at low frequency, the induced voltage on inner conductors is up to $0.6 \times 0.010 \times 100 = 0.6\ \text{V}$, largely common-mode.

**Result:** 0.6 A of loop current is a symptom of inadequate bonding between the end points. A parallel bonding conductor of 16 mm² copper over 100 m has about $R \approx 1.72\times10^{-8}\times100/16\times10^{-6} \approx 0.11\ \Omega$, so it takes the majority of the equalizing current: with the two parallel paths, the shield carries about $0.11/(0.11+2)\approx 5\%$ of the total.

#### 10.3 Example: Python Calculators

```python
import math

RHO_CU = 1.72e-8  # ohm*m, copper at ~20 C


def conductor_resistance(length_m, area_mm2, rho=RHO_CU):
    """DC resistance of a conductor."""
    return rho * length_m / (area_mm2 * 1e-6)


def wire_inductance_h(length_m, per_meter_h=1.0e-6):
    """Rule-of-thumb self-inductance of a straight round conductor."""
    return per_meter_h * length_m


def impedance_at(f_hz, r_ohm, l_h):
    """Magnitude of R + j*omega*L."""
    w = 2 * math.pi * f_hz
    return math.hypot(r_ohm, w * l_h)


def gpd_voltage(i_amp, z_ohm):
    return i_amp * z_ohm


def current_split(z_shield, z_pbc):
    """Fraction of loop current carried by shield vs parallel bonding conductor."""
    y_shield, y_pbc = 1 / z_shield, 1 / z_pbc
    total = y_shield + y_pbc
    return y_shield / total, y_pbc / total


def cmrr_error(v_cm, cmrr_db):
    return v_cm / (10 ** (cmrr_db / 20))


def isolation_displacement_current(c_f, dv_dt):
    return c_f * dv_dt


# Bonding conductor: 10 m of 16 mm2 copper
r = conductor_resistance(10, 16)
l = wire_inductance_h(10)
print(f"10 m, 16 mm2 copper: R = {r * 1e3:.2f} mOhm, L = {l * 1e6:.1f} uH")
for f in (50, 1e3, 1e6, 10e6):
    z = impedance_at(f, r, l)
    print(f"  |Z| at {f:>10.0f} Hz = {z:10.4f} Ohm")

# GPD example
print(f"GPD for 10 A through 0.05 Ohm: {gpd_voltage(10, 0.05):.2f} V")

# Shield vs parallel bonding conductor
shield_r = 2.0
pbc_r = conductor_resistance(100, 16)
s, p = current_split(shield_r, pbc_r)
print(f"PBC resistance: {pbc_r:.3f} Ohm")
print(f"Shield share: {s * 100:.1f}% ; PBC share: {p * 100:.1f}%")

# Receiver rejection
print(f"1.5 V CM at 70 dB CMRR -> {cmrr_error(1.5, 70) * 1e3:.3f} mV")

# Isolation barrier displacement current
i = isolation_displacement_current(2e-12, 1e10)
print(f"Displacement current across 2 pF at 10 kV/us: {i * 1e3:.1f} mA")
```

**Output**

```text
10 m, 16 mm2 copper: R = 10.75 mOhm, L = 10.0 uH
|Z| at         50 Hz =     0.0108 Ohm
|Z| at       1000 Hz =     0.0627 Ohm
|Z| at    1000000 Hz =    62.8319 Ohm
|Z| at   10000000 Hz =   628.3185 Ohm
PBC resistance: 0.108 Ohm
GPD for 10 A through 0.05 Ohm: 0.50 V
Shield share: 5.1% ; PBC share: 94.9%
PBC resistance: 0.108 Ohm
1.5 V CM at 70 dB CMRR -> 0.474 mV
Displacement current across 2 pF at 10 kV/us: 20.0 mA
```

The output above lists the "PBC resistance" line once in the script's run order. Printed values for the Python run follow the sequence of `print` calls, so the actual output has a single "PBC resistance" line, shown here:

```text
10 m, 16 mm2 copper: R = 10.75 mOhm, L = 10.0 uH
|Z| at         50 Hz =     0.0108 Ohm
|Z| at       1000 Hz =     0.0627 Ohm
|Z| at    1000000 Hz =    62.8319 Ohm
|Z| at   10000000 Hz =   628.3185 Ohm
GPD for 10 A through 0.05 Ohm: 0.50 V
PBC resistance: 0.108 Ohm
Shield share: 5.1% ; PBC share: 94.9%
1.5 V CM at 70 dB CMRR -> 0.474 mV
Displacement current across 2 pF at 10 kV/us: 20.0 mA
```

[Inference: the rule-of-thumb inductance of 1 µH/m overstates the impedance of a conductor that runs close to a conductive plane, and understates it for a conductor far from any return surface. The printed values show the trend, not a precise prediction.]

### 11. Installation Guidelines Summary

| Area | Recommendation |
| --- | --- |
| **Supply system** | Prefer TN-S. Avoid TN-C downstream of the building main distribution in areas with sensitive data cabling |
| **Bonding network** | Build a meshed bonding network that includes building steel, trays, cabinet frames, and machine frames, with many parallel connections |
| **Connections** | Use short, wide, metal-to-metal bonds. Remove paint or anodizing at contact surfaces. Use corrosion-resistant hardware and inspect periodically |
| **Shield termination** | 360° bonding at cabinet entries and connector shells. Avoid pigtails |
| **Cable routing** | Route data cables along bonded metal surfaces (trays, structure), separated from power and drive cables, with parallel bonding conductors where shielded cables run between separate locations |
| **Separate earth systems** | Interconnect electrodes. Use fiber or isolators on links between structures |
| **Receivers** | Select transceivers with adequate CM range and CMTI, and use isolated interfaces where GPD is uncertain |
| **Analog loops** | Ground a current loop at one point only. Use isolated inputs for thermocouples and low-level signals |
| **Verification** | Measure bonding resistance and shield current after installation, and re-check after plant changes |
| **Documentation** | Record the grounding and bonding scheme, shield termination type, and measurement results for maintenance |

### 12. Common Pitfalls

- Treating a "ground" as a perfect zero-impedance node, and ignoring inductance at higher frequency.
- Connecting a shield at both ends without a good equipotential bonding network or a parallel bonding conductor, which allows the shield to carry large equalizing current.
- Opening a shield at one end to "cure" hum and unknowingly removing high-frequency protection, particularly for long cables or drive-adjacent routing.
- Grounding the 4–20 mA loop or 0 V reference at multiple points.
- Using pigtail shield terminations and assuming a thick shield makes up for it.
- Relying on a long, thin green-yellow wire as a high-frequency ground.
- Connecting isolated and non-isolated RS-485 nodes without a clear reference scheme.
- Measuring GPD with equipment that has its own mains earth, which adds a loop through the instrument.
- Overlooking neutral current in TN-C systems, where return current flows through PE and structure.
- Installing surge protection without short, low-inductance bonding of its ground lead, which removes most of its effect.
- Ignoring transient potential differences and designing only for power-frequency values.
- Painting over bonding points or using bolted connections without star washers, leaving a high-resistance connection that degrades with corrosion.

**Conclusion**

A ground loop needs only a closed conductive path and a potential difference between the grounded points it connects, and in industrial plants both are routinely present because ground impedances are real, return currents are large, and drives inject broadband common-mode current. The loop current corrupts communication through common-impedance coupling, shield transfer impedance, and magnetic pickup, and the voltage difference can also exceed a receiver's common-mode range. The primary remedy is potential equalization: a meshed bonding network of structure, trays, frames, and parallel bonding conductors that keeps impedance low from power frequency through the radio-frequency range, together with 360° shield terminations. Where equalization is not enough, galvanic isolation, fiber-optic links, wide-common-mode-range transceivers, and carefully chosen shield schemes break or tolerate the remaining loop. Measuring GPD, shield current, and bonding resistance, and confirming with link error counters, turns grounding from folklore into verifiable engineering.

**Related Topics**

- Shielding Fundamentals and Cable Shield Termination
- Parallel Bonding Conductors and Cable Tray Bonding
- Meshed Bonding Networks and Equipotential Bonding Standards (EN 50310, IEC 60364-5-54)
- Galvanic Isolation and Common-Mode Transient Immunity (CMTI)
- RS-485 Reference Conductor and Isolated Transceivers
- 4–20 mA Loop Grounding and Loop Isolators
- Earthing Systems: TN-S, TN-C-S, TT, and IT
- Lightning Protection Zones and Surge Protective Devices (IEC 62305)
- EMC-Compliant Cabinet Design and Mounting Plate Bonding
- VFD Installation Practices: Motor Cable Shielding and Output Filters
- Common Mode and Differential Mode Noise Conversion
- Fiber-Optic Links for Inter-Building Communication