## Copper Cabling Types


### Purpose and Scope

Copper cabling is the dominant physical medium for industrial networks at the field, control, and cell levels. It carries both **data signals** and, in many cases, **DC power** (for example, Power over Ethernet, 24 V auxiliary supply in hybrid cables, or bus power on PROFIBUS PA and FOUNDATION Fieldbus H1). Industrial environments impose demands that office cabling does not: electromagnetic interference (EMI) from variable frequency drives (VFDs), welders, contactors, and high-current power cables; mechanical stress from continuous flexing; oil, chemical, UV, and temperature exposure; and long distances in plant-wide installations.

Understanding the construction of each copper cable family, and the reasons behind those construction choices, is the foundation for correct cable selection, shielding and grounding practice, and reliable network operation.

**Key Points**

- Copper cables are classified by **conductor geometry** (twisted pair vs. coaxial), **shielding** (unshielded vs. foil vs. braid vs. combination), and **jacket/insulation material** (PVC, PUR, PE, FEP, TPE).
- The physical construction determines **characteristic impedance**, **attenuation**, **crosstalk performance**, **noise immunity**, **bend radius**, and **maximum segment length**.
- Industrial protocols specify or strongly constrain cable type: for example, Ethernet-based systems use 100 Ω balanced twisted pair; PROFIBUS DP uses 150 Ω shielded twisted pair (Type A); classic Modbus RTU over RS-485 uses shielded twisted pair; legacy 10BASE2 and some CAN/DeviceNet trunk variants relate to different constructions.

### Fundamental Electrical Concepts

#### Characteristic Impedance

A cable behaves as a transmission line when the signal wavelength becomes comparable to cable length. Its **characteristic impedance** $Z_0$ depends on the distributed inductance $L$ and capacitance $C$ per unit length (and, at higher frequencies, resistance $R$ and conductance $G$):

$$Z_0 = \sqrt{\frac{R + j\omega L}{G + j\omega C}}$$

At high frequencies where $R \ll \omega L$ and $G \ll \omega C$, this simplifies to:

$$Z_0 \approx \sqrt{\frac{L}{C}}$$

Mismatches between cable impedance and the transmitter, receiver, or connector impedance cause **signal reflections**, quantified by the **reflection coefficient**:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

and expressed in cabling standards as **return loss** (in dB):

$$RL = -20\log_{10}|\Gamma|$$

#### Attenuation (Insertion Loss)

Signal amplitude falls with distance and frequency due to conductor resistance (skin effect), dielectric loss, and radiation. Attenuation is specified in dB per unit length at reference frequencies. A simplified model is:

$$\alpha(f) \approx k_1\sqrt{f} + k_2 f$$

where $k_1\sqrt{f}$ represents conductor (skin-effect) loss and $k_2 f$ represents dielectric loss. [Note: this is a common engineering approximation; actual cable specifications rely on measured values.]

#### Crosstalk

Crosstalk is unwanted coupling between adjacent pairs or cables:

- **NEXT (Near-End Crosstalk):** coupling measured at the same end as the disturbing transmitter.
- **FEXT (Far-End Crosstalk):** coupling measured at the far end; often normalized as **ELFEXT** (Equal-Level FEXT) by subtracting attenuation.
- **PSNEXT / PSELFEXT:** power-sum versions accounting for all disturbing pairs simultaneously.
- **Alien crosstalk (AXT):** coupling between neighboring cables in a bundle, relevant at 10GBASE-T.

#### Noise Coupling Mechanisms

| Mechanism | Description | Primary Countermeasure |
| --- | --- | --- |
| Capacitive (electric field) coupling | Noise voltage couples via stray capacitance | Electrostatic shielding (foil/braid), separation |
| Inductive (magnetic field) coupling | Time-varying current in a nearby conductor induces voltage in the loop | Twisting, low-frequency magnetic shielding, separation, loop-area minimization |
| Common impedance (ground) coupling | Shared return or ground path carries noise current | Proper grounding topology, equipotential bonding |
| Radiated (far-field) coupling | Electromagnetic waves induce common-mode current | Shielding, filtering, balanced signaling |

### Twisted Pair Cabling

#### Operating Principle

In a **twisted pair**, two insulated conductors are wound around each other along the cable length. Twisting provides two benefits:

1. **Noise cancellation via balanced signaling:** Differential signaling transmits equal and opposite voltages on the two conductors. External interference tends to induce nearly equal voltages on both conductors (common-mode noise), which the differential receiver rejects. Twisting keeps both conductors at nearly the same average distance from any noise source, making induced noise more equal.
2. **Reduced magnetic loop area:** Alternating twists reverse the orientation of the loop every half twist, so induced EMF in adjacent loops has opposite polarity and cancels.

Common-mode rejection at the receiver is described by the **Common-Mode Rejection Ratio (CMRR)**:

$$CMRR = 20\log_{10}\left|\frac{A_d}{A_{cm}}\right|$$

where $A_d$ is differential gain and $A_{cm}$ is common-mode gain.

**Twist rate (lay length)** is intentionally varied between pairs within a multi-pair cable so that adjacent pairs do not share identical twist geometry, which reduces pair-to-pair crosstalk. Higher-category cables use tighter twists and tighter manufacturing tolerances.

#### Conductor Construction

| Attribute | Solid Conductor | Stranded Conductor |
| --- | --- | --- |
| Typical use | Permanent, fixed installation (horizontal runs, cable trays) | Patch cords, drag chains, robot cables, frequent movement |
| Flex life | Low (work-hardens and breaks) | High (especially fine-strand, Class 5/6 conductors) |
| Attenuation | Lower | Higher (typically noted as ~20% or more relative to solid; verify per product) |
| Termination | IDC, punch-down, M12 with proper contacts | Crimp, M12/RJ45 with stranded-rated contacts |
| Typical AWG | 22–24 AWG solid | 26–28 AWG stranded (patch), 22–24 AWG fine-stranded (industrial flex) |

#### Unshielded Twisted Pair (UTP)

**Construction:** Pairs of twisted insulated conductors inside an outer jacket, with no metallic shield. Often includes a plastic **spline** (cross filler) to separate pairs and control geometry.

**Characteristics:**

- Relies solely on twisting and balanced signaling for noise immunity.
- Lightweight, flexible, low cost, and simple to terminate.
- Nominal impedance: 100 Ω (Ethernet standards).
- Susceptible to strong EMI environments, especially at higher frequencies where balance degrades.

**Industrial suitability:** Acceptable for control rooms, offices within plants, and low-noise cabinets. Generally discouraged in harsh electrical environments (near VFDs, welders, large motors) unless the EMI environment is verified to be benign. Industrial Ethernet specifications and installation guides (for example, PROFINET guidelines) typically recommend shielded cabling for field installations.

#### Shielded Twisted Pair (STP) and Its Variants

Shielded cabling adds a conductive layer that intercepts electric-field noise and diverts it to ground, and reduces radiated emissions from the cable. Naming conventions follow **ISO/IEC 11801** (`XX/YTP` notation):

- `XX` = **overall (cable) shield**
- `Y` = **individual pair shield**

| Code | Meaning |
| --- | --- |
| `U` | Unshielded |
| `F` | Foil shield |
| `S` | Braided (screen) shield |
| `SF` | Braid plus foil (both layers) |

Common designations:

| Designation | Overall Shield | Pair Shield | Description |
| --- | --- | --- | --- |
| **U/UTP** | None | None | Classic UTP |
| **F/UTP** | Foil | None | Foil-screened, unshielded pairs |
| **U/FTP** | None | Foil per pair | Individually foiled pairs, no overall shield |
| **F/FTP** | Foil | Foil per pair | Overall foil plus individual pair foils |
| **S/FTP** | Braid | Foil per pair | Overall braid plus individual foil pairs (common in Cat 6A/7) |
| **SF/UTP** | Braid + foil | None | Dual-layer overall shield, unshielded pairs |

**Foil shield:** thin aluminum-polyester laminate, typically with a **drain wire** for termination. Provides 100% geometric coverage and effective attenuation of high-frequency electric fields. Mechanically fragile under repeated flexing.

**Braided shield:** woven tinned-copper (or bare copper) strands, with coverage typically 70–95% depending on design. Provides lower DC and low-frequency transfer impedance, better mechanical durability, and effective shielding at lower frequencies.

**Foil + braid combination:** combines the full high-frequency coverage of foil with the low-frequency performance and robustness of braid, widely used in industrial Ethernet cables.

#### Shield Effectiveness: Transfer Impedance

Shield quality is characterized by **transfer impedance** $Z_T$, the ratio of the longitudinal voltage induced on the inner conductors to the current flowing on the shield:

$$Z_T = \frac{V_{induced}}{I_{shield}}\cdot\frac{1}{\ell}$$

where $\ell$ is the cable length. Lower $Z_T$ indicates better shielding. Braid gaps allow magnetic field penetration that increases $Z_T$ at high frequencies, while foil provides better high-frequency coverage but higher DC resistance. Foil-plus-braid constructions generally yield lower $Z_T$ across a wider frequency range.

**Related metric:** **Coupling attenuation** (used in standards for balanced cabling) combines shield performance and pair balance (Unbalance Attenuation). Higher values indicate better immunity and lower emissions.

#### Shield Termination and Grounding Practice

Proper shield termination is as important as the cable's construction. A shield only performs as designed when it is bonded correctly.

**Key Points**

- **360° termination:** Connect the shield to the connector housing or cable gland around its full circumference to preserve shielding at high frequencies. "Pigtail" (drain wire) terminations add inductance and degrade high-frequency shielding.
- **Grounding approaches:**
  - **Both-ends grounding:** effective against high-frequency noise; requires **equipotential bonding** between the two grounding points to avoid ground loop currents flowing on the shield (which can themselves inject noise or overheat the shield).
  - **Single-end grounding:** avoids low-frequency ground loops but provides little protection against high-frequency interference (the shield acts as a floating antenna at high frequency). Commonly used in some analog instrumentation loops.
  - **Hybrid grounding:** one end solidly grounded and the other capacitively coupled to ground, giving high-frequency grounding and DC/low-frequency isolation.
- Industrial Ethernet and PROFIBUS installation guidelines generally recommend **both-end, large-area, low-impedance shield bonding** combined with a well-designed **equipotential bonding network** [verify against the relevant installation guideline for the specific protocol].
- Shield continuity must be maintained through connectors, patch panels, and junction points. A single break can turn the shield into a noise antenna.

#### Twisted Pair Categories and Performance

Twisted pair performance is defined in **ANSI/TIA-568** (Categories) and **ISO/IEC 11801** (Classes). The following table summarizes commonly encountered categories; values represent typical standardized capabilities [Note: verify against current standard editions].

| Category | Class (ISO/IEC) | Bandwidth (up to) | Typical Ethernet Support | Common Construction |
| --- | --- | --- | --- | --- |
| Cat 3 | C | 16 MHz | 10BASE-T | U/UTP |
| Cat 5 | D (legacy) | 100 MHz | 100BASE-TX | U/UTP |
| Cat 5e | D | 100 MHz | 1000BASE-T | U/UTP, F/UTP |
| Cat 6 | E | 250 MHz | 1000BASE-T, limited 10GBASE-T | U/UTP, F/UTP |
| Cat 6A | EA | 500 MHz | 10GBASE-T (100 m) | F/UTP, U/FTP, S/FTP |
| Cat 7 | F | 600 MHz | 10GBASE-T | S/FTP (often with non-RJ45 connectors) |
| Cat 7A | FA | 1000 MHz | 10GBASE-T and beyond | S/FTP |
| Cat 8.1 | I | 2000 MHz | 25GBASE-T / 40GBASE-T (30 m channel) | F/UTP, U/FTP |
| Cat 8.2 | II | 2000 MHz | 25/40GBASE-T (30 m channel) | S/FTP |

For most industrial Ethernet applications at 10/100/1000 Mbit/s, **Cat 5e** is a common minimum, with **Cat 6/6A shielded** often selected for future-proofing and better noise margin.

#### Ethernet Pair Usage

| Standard | Pairs Used | Signaling Notes |
| --- | --- | --- |
| 10BASE-T | 2 pairs (1 TX, 1 RX) | Manchester encoding |
| 100BASE-TX | 2 pairs (1 TX, 1 RX) | MLT-3, 4B5B encoding |
| 1000BASE-T | 4 pairs, bidirectional on each | PAM-5, hybrid echo cancellation |
| 10GBASE-T | 4 pairs, bidirectional | PAM-16 with advanced DSP |
| 100BASE-T1 / 1000BASE-T1 (single-pair Ethernet) | 1 pair | Automotive-origin, relevant to SPE |
| 10BASE-T1L / 10BASE-T1S (single-pair Ethernet) | 1 pair | Long-reach (up to 1000 m) or multidrop industrial variants |

#### Industrial-Grade Twisted Pair Cable Features

Industrial Ethernet cables (for example, those marketed for PROFINET, EtherNet/IP, or general industrial use) typically include:

- **Conductor:** fine-stranded copper (Class 5 or 6) for flexibility; solid for fixed runs.
- **Insulation:** foamed PE, solid PE, or FEP (for high temperature or low capacitance).
- **Shielding:** foil + tinned-copper braid, sometimes with individual pair foil.
- **Jacket:**

| Jacket Material | Properties | Typical Use |
| --- | --- | --- |
| **PVC** | Low cost, adequate flexibility, moderate chemical resistance, halogenated | Cabinet, cable tray, general fixed installation |
| **PUR (polyurethane)** | Excellent abrasion, oil, and coolant resistance; halogen-free; good flex life | Machine tools, robots, drag chains, food processing |
| **PE (polyethylene)** | Water and UV resistant | Outdoor and direct burial (with rated construction) |
| **TPE / TPU** | High flex, temperature range | Highly dynamic applications, cold environments |
| **FEP / PFA** | High temperature, chemical inertness | Extreme temperature or chemical exposure |
| **LSZH (low smoke zero halogen)** | Emits limited smoke and no halogen gases in fire | Enclosed spaces, tunnels, marine, public areas |

- **Mechanical grades:** **Fixed installation**, **flexible (occasional movement)**, **continuous flex (drag chain)**, and **torsion/robot** variants exist; each has specified minimum bend radius (often expressed as a multiple of cable outer diameter), flex cycles, and torsion limits.
- **Environmental ratings:** oil resistance (for example, per EN 60811 or UL oil-resistance ratings), UV resistance, temperature range, flame retardance (IEC 60332 series, UL VW-1, CM/CMR/CMP/CMX in North America), and halogen content.

#### Color Codes for Industrial Ethernet

Many industrial Ethernet ecosystems define **cable jacket colors** to help identification. For example, PROFINET uses **green** for its standard copper cable [verify against current PROFINET cabling guidelines], while PROFIBUS DP uses **violet** for standard cable. Other systems (EtherNet/IP, Modbus TCP) do not enforce a single color, though site conventions are common.

For 4-wire M12 D-coded Ethernet, the typical conductor color pairing is:

| Pin | Signal | Wire Color |
| --- | --- | --- |
| 1 | TX+ | Yellow |
| 2 | RX+ | White |
| 3 | TX− | Orange |
| 4 | RX− | Blue |

Wire colors and pin assignments for **RJ45** follow **T568A** or **T568B** conventions:

| Pin | T568B Color | T568A Color | 10/100 Signal |
| --- | --- | --- | --- |
| 1 | White/Orange | White/Green | TX+ |
| 2 | Orange | Green | TX− |
| 3 | White/Green | White/Orange | RX+ |
| 4 | Blue | Blue | (unused in 10/100, used in PoE/1000) |
| 5 | White/Blue | White/Blue | (unused in 10/100) |
| 6 | Green | Orange | RX− |
| 7 | White/Brown | White/Brown | (unused in 10/100) |
| 8 | Brown | Brown | (unused in 10/100) |

#### Twisted Pair in Serial Fieldbuses

Twisted pair is also used far beyond Ethernet:

| Protocol / Interface | Cable Type | Typical Impedance | Notes |
| --- | --- | --- | --- |
| **RS-485** (Modbus RTU, PROFIBUS DP physical layer basis, BACnet MS/TP) | Shielded twisted pair (STP) | 120 Ω typical (RS-485 recommends approx. 120 Ω) | Multi-drop, differential, termination resistors at both ends of the bus |
| **PROFIBUS DP** (RS-485 physical layer) | Type A cable: shielded twisted pair | 135–165 Ω (nominal 150 Ω) | Violet jacket, up to 12 Mbit/s, length depends on baud rate |
| **PROFIBUS PA** (MBP, IEC 61158-2) | Shielded twisted pair | ~100 Ω | Bus-powered, intrinsically safe options, 31.25 kbit/s |
| **FOUNDATION Fieldbus H1** (IEC 61158-2) | Shielded twisted pair | ~100 Ω | 31.25 kbit/s, bus power |
| **CAN / CANopen / DeviceNet** | Shielded twisted pair (plus power pair in DeviceNet) | 120 Ω | DeviceNet thick/thin cables include separate power pair |
| **CC-Link** | Shielded twisted pair | ~110 Ω | Specified cable types for network |
| **HART (4–20 mA)** | Twisted pair (shielded typical) | N/A (low frequency FSK on current loop) | 1200 Hz / 2200 Hz FSK |
| **Interbus / Sercos (electrical variants)** | Shielded twisted pair | Varies | Legacy and specific variants |

**Key Points**

- **Termination is critical** on multi-drop differential buses (RS-485, CAN, PROFIBUS) to prevent reflections. The terminator resistor should match the characteristic impedance of the cable at both physical ends of the bus.
- Because PROFIBUS Type A has nominally 150 Ω impedance and Ethernet uses 100 Ω, the two cable types are **not interchangeable** even though both are shielded twisted pair.
- **Maximum segment length** for RS-485-based PROFIBUS DP depends on data rate:

| Baud Rate | Max Segment Length (Type A) |
| --- | --- |
| 9.6 – 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 – 12 Mbit/s | 100 m |

[Note: values are per PROFIBUS standard guidance; verify against the current PI installation guideline.]

#### Power over Ethernet (PoE) and Copper Cabling

Twisted pair cables can deliver DC power alongside data:

| Standard | Common Name | Max PSE Output Power | Pairs Used | Min. Cable Category |
| --- | --- | --- | --- | --- |
| IEEE 802.3af | PoE (Type 1) | 15.4 W | 2 pairs | Cat 3 or better (Cat 5e recommended) |
| IEEE 802.3at | PoE+ (Type 2) | 30 W | 2 pairs | Cat 5 or better |
| IEEE 802.3bt Type 3 | 4PPoE / PoE++ | 60 W | 4 pairs | Cat 5e/6 recommended |
| IEEE 802.3bt Type 4 | 4PPoE / PoE++ | 90–100 W | 4 pairs | Cat 6/6A recommended |

Conductor resistance and DC loop resistance limit cable length and delivered power. Bundled cables carrying high PoE currents can experience **temperature rise**, which increases attenuation [standards such as TIA TSB-184-A provide guidance on bundle sizes and temperature effects].

For **Single Pair Ethernet (SPE)**, **Power over Data Line (PoDL, IEEE 802.3bu)** provides power over the same single pair.

### Coaxial Cabling

#### Construction

A **coaxial cable** consists of concentric layers:

1. **Center conductor:** solid or stranded copper (or copper-clad steel or copper-clad aluminum).
2. **Dielectric insulator:** solid PE, foamed PE, PTFE, or air-spaced PE, determining velocity factor and loss.
3. **Shield:** one or more layers of foil and/or braid, forming the return conductor and the electromagnetic shield.
4. **Outer jacket:** PVC, PE, FEP, LSZH, etc.

The geometry produces a well-defined and uniform characteristic impedance:

$$Z_0 = \frac{138}{\sqrt{\varepsilon_r}}\log_{10}\left(\frac{D}{d}\right)$$

where $D$ is the inner diameter of the outer conductor, $d$ is the outer diameter of the center conductor, and $\varepsilon_r$ is the relative permittivity of the dielectric.

Signals travel as an **unbalanced (single-ended)** transmission in the space between the center conductor and shield, with the electromagnetic field largely confined inside the cable. This yields:

- Excellent shielding effectiveness (the shield is a complete tube, not a twisted pair with a peripheral screen).
- Low radiation and high immunity, especially at high frequencies.
- Low attenuation per unit length compared with equivalent-cost twisted pair at high frequencies.

**Velocity factor** (fraction of the speed of light at which the signal propagates):

$$VF = \frac{1}{\sqrt{\varepsilon_r}}$$

Foam PE dielectrics give a velocity factor around 0.78–0.85; solid PE is around 0.66.

#### Common Coaxial Types

| Type | Impedance | Typical Application | Notes |
| --- | --- | --- | --- |
| **RG-58** | 50 Ω | 10BASE2 "Thinnet" Ethernet, test equipment, RF | Thin, flexible, higher loss |
| **RG-8 / RG-213** | 50 Ω | 10BASE5 "Thicknet" Ethernet, RF | Thick, low loss, stiff |
| **RG-59** | 75 Ω | Analog video (CCTV), some broadband | Higher loss than RG-6 |
| **RG-6** | 75 Ω | CATV, satellite, broadband | Lower loss, common in DOCSIS |
| **RG-11** | 75 Ω | Long CATV drops | Very low loss |
| **RG-62** | 93 Ω | ARCNET (legacy), some IBM systems | Legacy networks |
| **Triaxial ("triax")** | Varies | Broadcast cameras, some instrumentation | Additional isolation shield |
| **Twinaxial ("twinax")** | ~100–110 Ω differential | Short-reach data (SFP+ DAC, legacy IBM) | Two inner conductors inside a shield, balanced signaling |

[Note: "RG" designations are legacy military specifications; modern cables are typically sold by manufacturer part numbers with nominal RG-equivalence.]

#### Coaxial Applications in Industrial and Networking Contexts

| Application | Cable | Description |
| --- | --- | --- |
| **10BASE5 / 10BASE2 Ethernet** | RG-8 (50 Ω), RG-58 (50 Ω) | Legacy shared-medium Ethernet; bus topology with BNC T-connectors (10BASE2) or vampire taps (10BASE5); 50 Ω terminators at both ends. Obsolete in modern plants but may remain in old installations. |
| **ARCNET** | RG-62 (93 Ω) | Legacy token-passing network used in some industrial and building automation systems |
| **CCTV / machine vision (analog)** | RG-59 / RG-6 (75 Ω) | Analog video; increasingly replaced by IP cameras |
| **CoaXPress (machine vision)** | 75 Ω coax | High-speed frame-grabber-to-camera link, with power and control on the same coax |
| **Broadband (DOCSIS), MoCA** | RG-6 (75 Ω) | Data over existing coax infrastructure in buildings |
| **Ethernet over coax** | 75 Ω coax with adapters | Extending Ethernet using media converters; not part of baseline Ethernet standards for copper |
| **RF and wireless infrastructure (antenna feed)** | 50 Ω (for example, LMR-400 style) | Connecting wireless access points, radios, and GPS antennas to antennas |
| **Time and frequency distribution** | 50 Ω | IRIG-B, pulse-per-second (PPS) timing signals, test equipment |
| **Some SCADA and telemetry systems** | Various | Modem, radio, and legacy links |
| **Sensors (piezoelectric, ICP/IEPE)** | Low-noise coaxial | Vibration and acoustic sensors use special low-noise coax to avoid triboelectric noise |

**Connector Families**

| Connector | Coupling | Impedance | Typical Use |
| --- | --- | --- | --- |
| **BNC** | Bayonet | 50 Ω or 75 Ω | 10BASE2, test equipment, video |
| **F-connector** | Screw thread | 75 Ω | CATV, satellite, broadband |
| **N-type** | Screw thread | 50 Ω (75 Ω variants exist) | RF, antenna, outdoor |
| **SMA** | Screw thread | 50 Ω | Small RF, wireless modules |
| **TNC** | Screw thread | 50 Ω | Vibration-tolerant BNC variant |
| **UHF (PL-259)** | Screw thread | Not constant impedance | Legacy RF |

Connector impedance should match cable impedance; mixing 50 Ω and 75 Ω components introduces reflections (a small mismatch may be tolerable for short lengths or low frequencies, but is undesirable in high-speed links).

#### Termination and Bus Topologies with Coax

In shared-medium coaxial Ethernet (10BASE2/10BASE5), both cable ends require a **terminator** equal to the characteristic impedance (50 Ω) to prevent reflections. A missing or damaged terminator, a break in the cable, or a shorted T-connector can disrupt the **entire segment**, which is a key reason coax bus topologies were replaced by star-wired twisted pair with switches.

**Coax segment limits (10BASE2 example):**

| Parameter | Value |
| --- | --- |
| Max segment length | 185 m |
| Max nodes per segment | 30 |
| Min distance between nodes | 0.5 m |
| Terminators | 50 Ω at each end (one end grounded) |

[Note: values are from the IEEE 802.3 Clause 10 specification for 10BASE2; verify against the standard as needed.]

### Comparative Analysis

#### Twisted Pair vs. Coaxial

| Aspect | Twisted Pair (Balanced) | Coaxial (Unbalanced) |
| --- | --- | --- |
| Signaling | Differential (balanced) | Single-ended (unbalanced), except twinax |
| Noise rejection mechanism | Common-mode rejection + twisting + optional shield | Concentric shield containing the field |
| High-frequency shielding | Depends on shield type and balance | Excellent inherent shielding |
| Attenuation at high frequency | Higher for a given diameter | Lower |
| Flexibility | Good (especially stranded) | Stiffer for large diameters |
| Cost | Low (UTP) to moderate (S/FTP) | Moderate |
| Typical connectors | RJ45, M12, M8, IDC, terminal blocks | BNC, F, N, SMA |
| Typical modern use in plants | Industrial Ethernet, fieldbuses | RF/antenna, video, timing, legacy networks |
| Topology support | Point-to-point (Ethernet), multidrop (RS-485) | Historically bus (10BASE2), now point-to-point |

#### Shield Types Compared

| Shield Type | HF Coverage | LF/DC Performance | Flex Durability | Typical Use |
| --- | --- | --- | --- | --- |
| None (UTP) | None | None | Not applicable | Offices, cabinets |
| Foil only | Excellent (approx. 100% coverage) | Poor (high resistance) | Poor to moderate | Fixed installation, F/UTP |
| Braid only | Moderate (70–95% coverage) | Good | Good | Dynamic installations, lower-frequency EMI |
| Foil + braid | Excellent | Good | Good | Industrial Ethernet, harsh EMI |
| Individual pair foil + overall braid (S/FTP) | Excellent, with pair-to-pair isolation | Good | Moderate | Cat 6A/7, high-speed, harsh EMI |

### Installation Practices

#### Segregation and Routing

Separation between data cables and power cables reduces coupling. Distances are determined by cable type, shielding, and power levels; guidelines such as **EN 50174-2**, **IEC 61918**, **TIA-1005**, and **PROFINET/PROFIBUS installation guidelines** provide distance tables or rules of thumb. General principles:

- **Route data cables away from VFD output cables, motor cables, contactors, and high-current conductors.**
- **Cross power cables at 90°** rather than running in parallel to minimize coupling.
- Use **metal cable trays or conduit with continuous bonding** as additional shielding for sensitive runs.
- Separate **cable trays or compartments** for power and data where possible; metallic separators between categories add attenuation.
- **VFD cables** should use dedicated shielded motor cable with 360° shield bonding at both ends.

**Example**

A shielded PROFINET copper cable is routed in a cable tray shared with unshielded 24 V DC sensor wiring, separated from 400 V VFD motor cabling by a metal divider. The PROFINET shield is bonded 360° at each M12 connector housing, and connector housings bond to the machine frame, which connects to the plant equipotential bonding network.

#### Bend Radius and Mechanical Handling

| Condition | Typical Minimum Bend Radius | Notes |
| --- | --- | --- |
| UTP, installation (static) | 4 × outer diameter | Per common cabling practice |
| Shielded twisted pair, installation | 6–8 × outer diameter | Depends on construction |
| Industrial flexible cable (drag chain) | 7.5–15 × outer diameter (specified per product) | Follow manufacturer data |
| Coaxial (small, RG-58/RG-59) | 5–10 × outer diameter | Sharp bends alter impedance |
| Coaxial (large, LMR-400) | Approximately 10 × outer diameter (installed), higher during pulling | Follow manufacturer data |

[Note: bend radii vary by product. Manufacturer datasheets and standards such as ANSI/TIA-568 and ISO/IEC 11801 take precedence.]

Additional handling rules: limit **pulling tension** (for example, 25 lbf (about 110 N) for 4-pair UTP per TIA guidance; verify per product), avoid **kinks** (which change local impedance and can damage pair geometry), avoid **tight cable-tie compression**, and maintain **untwist length** at terminations as short as the category allows (Cat 5e typically ≤ 13 mm; higher categories tighter).

#### Channel and Permanent Link Definitions

Structured cabling standards define **permanent link** (fixed horizontal cabling plus connecting hardware) and **channel** (end-to-end including patch cords) models for testing. For a copper Ethernet channel:

- Maximum **channel length** for 10/100/1000BASE-T and 10GBASE-T (Cat 6A): **100 m** total (90 m permanent link + up to 10 m of patch cords; patch cord allowances vary with construction).
- Industrial installation guidelines (for example, PROFINET or EtherNet/IP guidelines, ISO/IEC 11801-3 for industrial premises) may define specific channel models with different connection counts and cable types.

#### Testing and Certification

Copper cabling is validated with field testers measuring:

| Test Parameter | Meaning |
| --- | --- |
| **Wire map** | Correct pin-to-pin continuity, opens, shorts, crossed/split pairs |
| **Length** | Electrical length by Time Domain Reflectometry (TDR) |
| **Propagation delay / delay skew** | Timing difference between pairs (critical for 1000BASE-T and above) |
| **Insertion loss (attenuation)** | Signal loss versus frequency |
| **NEXT / PSNEXT** | Near-end crosstalk (pair-to-pair and power sum) |
| **ACR-F / PSACR-F (ELFEXT)** | Far-end crosstalk normalized by attenuation |
| **Return loss** | Reflection due to impedance mismatch |
| **ACR-N (attenuation-to-crosstalk ratio)** | Signal-to-crosstalk margin |
| **DC loop resistance** | Relevant to PoE |
| **Alien crosstalk (AXT)** | Cable-to-cable coupling (Cat 6A/10GBASE-T) |
| **Shield continuity** | Verifies shield connectivity through link |
| **TCL/ELTCTL** | Balance metrics related to noise immunity |

For **PROFIBUS**, dedicated testers check **signal quality, termination, reflections, and shield integrity**. For **PROFINET/EtherNet/IP**, industrial-aware testers verify both cabling parameters and network diagnostics.

### Selection Guidance for Industrial Environments

```mermaid
flowchart TD
    A[Start: define application] --> B{Signal type?}
    B -->|RF / video / timing / antenna| C[Coaxial<br/>match 50 or 75 ohm]
    B -->|Ethernet| D{EMI environment?}
    B -->|Serial fieldbus RS-485 / CAN / PROFIBUS| E[Protocol-specified<br/>shielded twisted pair]
    D -->|Benign: control room, cabinet| F[U/UTP or F/UTP<br/>Cat 5e / 6]
    D -->|Moderate to harsh: near VFDs, motors, welders| G[Shielded S/FTP or SF/UTP<br/>Cat 5e / 6A, 360 degree shield bonding]
    G --> H{Movement?}
    H -->|Fixed| I[Solid conductor, PVC or LSZH jacket]
    H -->|Flexing / drag chain / robot| J[Stranded conductor, PUR / TPE jacket<br/>rated for flex or torsion]
    F --> K{Need power?}
    I --> K
    J --> K
    K -->|Yes| L[Check PoE class, cable category, bundle heating]
    K -->|No| M[Verify channel length and test/certify]
    L --> M
```

**Selection Checklist**

| Factor | Considerations |
| --- | --- |
| **Protocol requirement** | Impedance, pair count, category, shielding (for example, PROFIBUS Type A, PROFINET Type A/B/C, CAN 120 Ω) |
| **EMI environment** | Proximity to VFDs, welders, radio transmitters, high-current cables |
| **Data rate and distance** | Category/bandwidth, attenuation budget, channel length limit |
| **Mechanical stress** | Fixed vs. flexing vs. torsion; bend radius; abrasion |
| **Chemical and thermal environment** | Oils, coolants, solvents, UV, ozone, temperature extremes |
| **Fire and safety rating** | LSZH, plenum (CMP), riser (CMR), UL/IEC flammability classes; hazardous-area approvals (intrinsic safety) |
| **Connectors** | RJ45 (IP20 environments), M12 D-coded/X-coded, M8, IP67 RJ45 housings, push-pull (PROFINET PushPull) |
| **Power delivery** | PoE class, DC loop resistance, bundle heating |
| **Grounding scheme** | Equipotential bonding availability; both-end vs. single-end shield grounding |
| **Standards compliance** | ISO/IEC 11801-3, TIA-1005, IEC 61918, EN 50173-3, UL/CSA listings |
| **Lifecycle and maintainability** | Field-terminable vs. pre-assembled, spare-part strategy |

### Common Failure Modes and Troubleshooting

| Symptom | Possible Cause | Corrective Action |
| --- | --- | --- |
| Intermittent packet loss or CRC errors near motors/drives | Insufficient shielding, poor shield termination, cable routed parallel to power cables | Use shielded cable, 360° shield bonding, increase separation, cross at 90° |
| Link negotiates at reduced speed (1000 → 100 Mbit/s) | Damaged pair, poor termination, wrong category, excessive untwist at connector | Re-terminate, retest with certifier, replace cable |
| Gradual increase in errors after machine movement | Conductor or shield fatigue in flexed cable | Replace with drag-chain-rated cable, verify bend radius and strain relief |
| RS-485/PROFIBUS bus errors, some nodes drop | Missing/incorrect termination, wrong cable impedance, stubs too long, reversed A/B lines | Verify terminators at both ends only, use correct cable, shorten stubs, check polarity |
| Ground-loop noise (analog or low-frequency interference) | Multiple ground references without equipotential bonding, shield carrying circulating current | Improve equipotential bonding; consider hybrid shield grounding |
| Coax bus segment fully down (10BASE2 legacy) | Open/short in cable, missing terminator, faulty T-connector | Locate fault with TDR, restore terminators, replace damaged section |
| Cable jacket cracking or swelling | Incompatible chemical exposure (oil, solvent), UV, temperature | Select suitable jacket (PUR, FEP), verify chemical compatibility |
| PoE device resets under load | Excess voltage drop, undersized cable, bundle heating, wrong class | Verify cable category and length, reduce bundle size, use higher-class PSE |

[Note: troubleshooting outcomes depend on the specific installation, equipment, and standards in use.]

### Conclusion

Copper cabling remains the backbone of industrial connectivity, and each cable family exists to solve a specific set of physical-layer problems. **Twisted pair** balances cost, flexibility, and noise immunity through differential signaling and geometry, with shielding added as the electromagnetic environment demands. **Shielded constructions** (F/UTP, U/FTP, S/FTP, SF/UTP) trade a small increase in cost and installation effort for markedly better immunity and lower emissions, but only when the shield is terminated and bonded correctly. **Coaxial cable** provides a uniform-impedance, inherently shielded, unbalanced medium suited to RF, video, timing, and legacy bus networks. Selecting the right cable requires matching protocol-mandated impedance and category, the EMI and mechanical environment, and installation practice.

**Related Topics**

- Balanced vs. unbalanced signaling and line coding (Manchester, MLT-3, PAM-5, PAM-16)
- EMC fundamentals: grounding, bonding, and equipotential systems in industrial plants
- Connector standards: RJ45, M12 (A/D/X-coded), M8, PushPull, IP67 Ethernet connectors
- Single Pair Ethernet (10BASE-T1L, 10BASE-T1S, IEEE 802.3cg) and Advanced Physical Layer (APL)
- RS-485 and RS-422 electrical characteristics, termination, and biasing
- Fiber optic cabling (multimode vs. single-mode) as an alternative in high-EMI or long-distance links
- Cable testing and certification procedures (TDR, NEXT, return loss, alien crosstalk)
- Hazardous-area wiring: intrinsic safety (Ex i), cable parameters, and barriers
- Structured cabling standards: ANSI/TIA-568, ISO/IEC 11801, EN 50173, TIA-1005, IEC 61918
- Power over Ethernet in industrial deployments (IEEE 802.3af/at/bt, PoDL)