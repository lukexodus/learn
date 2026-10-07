## Industrial Connectors (M12, M8, RJ45, D-Sub, Push-Pull, Screw Terminals)


### Overview

Industrial connectors are the electromechanical interfaces that join cables to devices, or cables to cables, on the plant floor. They must keep signal integrity, power delivery, shielding continuity, and sealing intact under vibration, temperature swings, moisture, oils, and repeated handling. Commercial office connectors seldom survive such conditions.

**Key Points**

- Connector choice is driven by four factors: **electrical function** (signal, fieldbus, Ethernet, power), **environment** (ingress, vibration, chemicals, temperature), **data rate** (bandwidth category), and **serviceability** (tool-free mating, field termination, mating cycles).
- **M12** and **M8** circular connectors dominate IP65/IP67/IP69K field-level wiring (sensors, actuators, I/O blocks, Industrial Ethernet devices).
- **RJ45** (8P8C) is the dominant Ethernet interface inside control cabinets (IP20). Sealed or ruggedized variants extend it to the field.
- **D-Sub** connectors remain widespread for legacy serial links (RS-232, RS-485, PROFIBUS DP, CAN) and multi-pin I/O.
- **Push-Pull** locking gives fast, tool-free mating for RJ45, fiber, and power interfaces.
- **Screw terminals** (and related spring-clamp and push-in terminals) provide permanent, field-wired connections for power, analog loops, and fieldbus trunks.
- Connectors are part of the channel: each mated pair adds insertion loss, return-loss impairment, and crosstalk, so shielding continuity and pin assignment matter as much as the cable.

### Selection Criteria

| Criterion | What to Evaluate |
| --- | --- |
| Ingress protection | IP code (Ingress Protection, IEC 60529) of the mated connector, plus caps for unmated ports |
| Data rate | Bandwidth category (Cat5e for 100 Mb/s to 1 Gb/s, Cat6A for 10 Gb/s), coding, pair count |
| Current and voltage | Per-contact current, rated voltage, creepage and clearance, derating with temperature |
| Mechanical robustness | Vibration and shock, retention force, locking style, cable strain relief |
| Mating cycles | Rated insertion/withdrawal count before contact wear affects performance |
| Environment | Temperature range, UV, oil, coolant, washdown chemicals, salt spray |
| Shielding | 360° shield termination, EMC (electromagnetic compatibility) performance |
| Termination method | Molded, field-attachable (screw, IDC, crimp, solder), or pluggable terminals |
| Standards compliance | IEC 61076 series, IEC 60603-7, IEC 61918, fieldbus installation guides |

### Ingress Protection and Environmental Ratings

The IP code (IEC 60529) has two digits: solids protection and liquid protection.

| Rating | Meaning (Summary) | Typical Connector |
| --- | --- | --- |
| IP20 | Finger-safe, no liquid protection | Cabinet RJ45, D-Sub, screw terminals |
| IP65 | Dust-tight, protected against water jets | Mated M12/M8, sealed RJ45 |
| IP67 | Dust-tight, temporary immersion (about 1 m, 30 min) | Mated M12/M8, push-pull |
| IP68 | Continuous immersion under manufacturer-specified conditions | Specialty M12/M8 |
| IP69K | High-pressure, high-temperature washdown (ISO 20653) | Stainless-steel M12/M8 for food and beverage |

The rating applies **only when mated and correctly torqued or latched**. Unmated ports need sealing caps, and the rating can be lost if a cable gland or seal is damaged, or if a connector is overtightened or cross-threaded.

Typical construction materials:

- **Nickel-plated brass** for general industry.
- **Stainless steel (e.g., 316L)** for washdown and corrosive environments.
- **Zinc die-cast** for shielded housings.
- **PUR** (polyurethane) cable jackets for oil, abrasion, and flex resistance.
- **PVC** jackets for general use.
- **Gold-plated contacts** for low-level signals, and **tin- or nickel-plated contacts** in some power types.

Rail applications add vibration and shock requirements (for example EN 50155 and EN 61373), so use connectors qualified for those standards.

### Relative Size of Common Connector Families

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="sz">
<title id="sz">Approximate Relative Connector Size (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Approximate Relative Connector Size (svg_diagram)</text>

<circle cx="70" cy="140" r="24" fill="#d9e6f5" stroke="#345" stroke-width="2" />
<circle cx="63" cy="133" r="3" fill="#345" /><circle cx="77" cy="133" r="3" fill="#345" />
<circle cx="63" cy="147" r="3" fill="#345" /><circle cx="77" cy="147" r="3" fill="#345" />

<circle cx="160" cy="140" r="36" fill="#d9e6f5" stroke="#345" stroke-width="2" />
<circle cx="148" cy="128" r="3.5" fill="#345" /><circle cx="172" cy="128" r="3.5" fill="#345" />
<circle cx="148" cy="152" r="3.5" fill="#345" /><circle cx="172" cy="152" r="3.5" fill="#345" />
<circle cx="160" cy="140" r="3.5" fill="#345" />

<circle cx="290" cy="140" r="67" fill="#d9e6f5" stroke="#345" stroke-width="2" />
<circle cx="290" cy="110" r="4" fill="#345" /><circle cx="318" cy="132" r="4" fill="#345" />
<circle cx="307" cy="165" r="4" fill="#345" /><circle cx="273" cy="165" r="4" fill="#345" />
<circle cx="262" cy="132" r="4" fill="#345" />

<rect x="400" y="115" width="70" height="50" rx="3" fill="#e8e8e8" stroke="#345" stroke-width="2" />
<line x1="410" y1="122" x2="410" y2="140" stroke="#345" stroke-width="2" />
<line x1="417" y1="122" x2="417" y2="140" stroke="#345" stroke-width="2" />
<line x1="424" y1="122" x2="424" y2="140" stroke="#345" stroke-width="2" />
<line x1="431" y1="122" x2="431" y2="140" stroke="#345" stroke-width="2" />
<line x1="438" y1="122" x2="438" y2="140" stroke="#345" stroke-width="2" />
<line x1="445" y1="122" x2="445" y2="140" stroke="#345" stroke-width="2" />
<line x1="452" y1="122" x2="452" y2="140" stroke="#345" stroke-width="2" />
<line x1="459" y1="122" x2="459" y2="140" stroke="#345" stroke-width="2" />

<polygon points="520,102 705,102 695,177 530,177" fill="#e8e8e8" stroke="#345" stroke-width="2" />
<circle cx="556" cy="127" r="4" fill="#345" /><circle cx="584" cy="127" r="4" fill="#345" />
<circle cx="612" cy="127" r="4" fill="#345" /><circle cx="640" cy="127" r="4" fill="#345" />
<circle cx="668" cy="127" r="4" fill="#345" />
<circle cx="570" cy="152" r="4" fill="#345" /><circle cx="598" cy="152" r="4" fill="#345" />
<circle cx="626" cy="152" r="4" fill="#345" /><circle cx="654" cy="152" r="4" fill="#345" />

<g font-family="Arial, sans-serif" font-size="12" fill="#222" text-anchor="middle">
<text x="70" y="220">M8</text><text x="70" y="236">~8 mm thread</text>
<text x="160" y="220">M12</text><text x="160" y="236">~12 mm thread</text>
<text x="290" y="220">7/8"-16UN</text><text x="290" y="236">~22 mm thread</text>
<text x="435" y="220">RJ45</text><text x="435" y="236">~12 mm wide</text>
<text x="612" y="220">D-Sub DE-9</text><text x="612" y="236">~31 mm shell width</text>
</g>
<text x="380" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">Schematic only: 1 mm is about 6 px. Coupling nuts and housings are larger than the thread diameters shown.</text>
</svg>

### M12 Circular Connectors

The **M12** connector uses an M12×1 metric thread coupling nut. It is the most widely used sealed connector in factory automation. The general mechanical and electrical specification is IEC 61076-2-101 (A-, B-, and D-coded variants). Other parts of the IEC 61076-2 series cover X-coded and power codings.

**Key Points**

- **Coding** is a mechanical keying scheme (key and groove geometry) that prevents mating incompatible types, such as a power connector into a data port.
- Coding is independent of pin count, so a "4-pin" connector can be A-coded or D-coded, and these do not mate.
- Both **male (pins)** and **female (sockets)** versions exist. Devices usually carry the socket for sensors and the pin type for Ethernet ports, but check each vendor's convention.
- Hand-tightening torque is typically about 0.4–0.6 N·m, but follow the datasheet, because over-torque damages seals and threads.

#### Common M12 Codings

| Coding | Pins | Typical Function | Typical Rating (Vendor-Dependent) |
| --- | --- | --- | --- |
| **A-coded** | 3, 4, 5, 8, 12, 17 | Sensors, actuators, DC power, DeviceNet/CANopen, IO-Link | 4 A / 250 V (4-pin); fewer amps at higher pin counts |
| **B-coded** | 5 | PROFIBUS DP | Low-current signal |
| **D-coded** | 4 | Fast Ethernet (100 Mb/s), PROFINET, EtherNet/IP | Data only; low current |
| **X-coded** | 8 | Gigabit and 10 Gigabit Ethernet (Cat6A, up to 500 MHz) | Low current; shielded |
| **T-coded** | 4 | DC power | About 63 V DC, 12 A |
| **L-coded** | 4 + PE | DC power | About 63 V DC, 16 A |
| **S-coded** | 3 + PE | AC power | About 630 V AC, 12 A |
| **K-coded** | 4 + PE | AC/DC power (e.g., motor supply) | About 630 V, 12–16 A |

Additional codings exist (for example, hybrid and IO-Link-specific ones). Power coding part numbers in the IEC 61076-2-1xx family are edition-dependent [Unverified: exact part-to-coding mapping]. Confirm against the current standard and the manufacturer catalog.

#### Common M12 Pin Assignments

**A-coded 4/5-pin sensor connection (typical, DC sensors and IO-Link):**

| Pin | Wire Color (Typical) | Sensor Function | IO-Link Function |
| --- | --- | --- | --- |
| 1 | Brown | +24 V supply | L+ |
| 2 | White | Second output / input, or not connected | I/Q (extra I/O) or L2+ (Class B) |
| 3 | Blue | 0 V | L− |
| 4 | Black | Switching output | C/Q (communication/switching) |
| 5 | Gray | Functional earth or extra signal | Not connected or N24 (Class B) |

IO-Link is a point-to-point sensor/actuator communication interface (IEC 61131-9) that runs over standard 3-wire cabling on A-coded M12 or M8.

**D-coded 4-pin, 100 Mb/s Ethernet (PROFINET/EtherNet/IP):**

| Pin | Signal | Typical Wire Color |
| --- | --- | --- |
| 1 | TD+ (transmit +) | Yellow |
| 2 | RD+ (receive +) | White |
| 3 | TD− (transmit −) | Orange |
| 4 | RD− (receive −) | Blue |

The D-coded connector supports only two pairs, so it is limited to 10/100 Mb/s. Gigabit needs four pairs, which is why X-coded exists.

**X-coded 8-pin:** four twisted pairs are carried on pins 1-2, 3-4, 5-6, and 7-8. The mapping of these pairs to RJ45 pin numbers is defined in IEC 61076-2-109 and is not a straight one-to-one order, so use vendor pinout tables when field-terminating.

**B-coded 5-pin PROFIBUS DP:** pin 1 = VP (+5 V), pin 2 = A (RxD/TxD-N), pin 3 = DGND, pin 4 = B (RxD/TxD-P), pin 5 = shield.

**A-coded 5-pin CANopen/DeviceNet (CiA 303-1 style):** pin 1 = shield/drain, pin 2 = V+, pin 3 = V−/GND, pin 4 = CAN_H, pin 5 = CAN_L.

#### M12 Termination Options

| Style | Description | Notes |
| --- | --- | --- |
| Overmolded cordset | Factory-molded cable with connector | Best sealing and repeatability |
| Field-attachable (screw terminals) | Screw clamps or cage-clamp inside a housing | Suitable for repair and custom lengths |
| Field-attachable (IDC) | Insulation-displacement contacts | Fast for Ethernet cable |
| Crimp / solder | Contact insert terminated in the workshop | Common in OEM manufacturing |
| Panel-mount (front/rear) | Device-side receptacle with O-ring | Seal the panel cutout; mind the torque |
| Quick-lock (e.g., SPEEDCON type) | Half-turn (about 180°) locking coupling | Faster than a full thread; check that mating parts are compatible |

#### M12 Power and Single Pair Ethernet Notes

- M12 A-coded connectors carry sensor-level power. Motor and drive supply needs T-, L-, S-, or K-coded parts. **Never** use a data-coded connector for high-current power.
- **Single Pair Ethernet (SPE)**, a one-twisted-pair Ethernet family (IEEE 802.3bw 100BASE-T1, 802.3bp 1000BASE-T1, 802.3cg 10BASE-T1L), has dedicated connector interfaces standardized in the IEC 63171 series, including sealed industrial variants. Cabling requirements are covered by ISO/IEC 11801-3. Confirm the specific interface style against the current edition.

### M8 Circular Connectors

The **M8** connector uses an M8×1 thread and is a compact alternative to M12, standardized under IEC 61076-2-104. It appears where space is limited: miniature proximity sensors, compact valve terminals, small I/O modules, and grippers.

| Attribute | Typical Value (Vendor-Dependent) |
| --- | --- |
| Thread | M8×1 |
| Pin counts | 3, 4, 6, 8 |
| Locking | Screw coupling, or snap-in (push-in, no thread) |
| Current / voltage | About 1.5–4 A, 30–60 V |
| Ingress protection | IP65/IP67 when mated (snap-in variants may be lower for vibration resistance) |
| Data | Signal/sensor use, and 100 Mb/s Ethernet with 4-pin versions; some 8-pin versions support Gigabit Ethernet |

**Typical 3-pin M8 sensor pinout:** pin 1 = +V (brown), pin 3 = 0 V (blue), pin 4 = output (black). The pin numbering intentionally skips pin 2.

**Typical 4-pin M8 sensor pinout:** pin 1 = +V (brown), pin 2 = white signal, pin 3 = 0 V (blue), pin 4 = black signal.

**Design considerations:**

- Snap-in M8 versions speed up assembly and save space but have lower retention force, so avoid them on machines with heavy vibration unless the datasheet supports it.
- The small contact size means lower current, and small conductor cross-sections (about 0.14–0.34 mm²) increase voltage drop over long cables.
- Confirm gender and coding conventions before mixing brands.

### Other Circular Families (Brief)

| Family | Thread / Size | Typical Use |
| --- | --- | --- |
| M5 (micro) | M5 | Miniature sensors, small pneumatic valve coils |
| 7/8"-16UN | About 22 mm | DC power distribution, legacy DeviceNet/ControlNet power (mini-change) |
| M23 | M23 | Servo motors, encoders, resolvers; power + signal hybrids |
| Heavy-duty rectangular (Han-type) | Modular inserts | Machine-to-machine power and signal, drives, tool changers |

### RJ45 Connectors

The **RJ45** (formally 8P8C, eight positions, eight contacts) is the modular connector used for Ethernet. Its interface is defined in IEC 60603-7 and the associated ANSI/TIA-568 and ISO/IEC 11801 cabling standards. In industrial networks it appears in two forms:

1. **IP20 RJ45** inside control cabinets, DIN-rail switches, PLCs, and drives.
2. **Sealed/ruggedized RJ45** (IP65/IP67) using an outer housing with push-pull, bayonet, or screw locking. IEC 61076-3-106 addresses industrial RJ45 variants with protective housings.

#### Wiring Schemes

**T568A and T568B** are the two 8-conductor pin assignments used in structured cabling:

| Pin | T568B Color | T568A Color | 10/100BASE-T Signal |
| --- | --- | --- | --- |
| 1 | White/Orange | White/Green | TD+ |
| 2 | Orange | Green | TD− |
| 3 | White/Green | White/Orange | RD+ |
| 4 | Blue | Blue | (used at 1000BASE-T: BI_DC+) |
| 5 | White/Blue | White/Blue | (used at 1000BASE-T: BI_DC−) |
| 6 | Green | Orange | RD− |
| 7 | White/Brown | White/Brown | (used at 1000BASE-T: BI_DD+) |
| 8 | Brown | Brown | (used at 1000BASE-T: BI_DD−) |

Both ends of a straight-through patch cable must use the same scheme. Auto-MDI/MDIX in modern switches removes the need for crossover cables in most cases.

**PROFINET 4-wire cable color code** (used with RJ45 and D-coded M12): pin 1 (TD+) = yellow, pin 2 (TD−) = orange, pin 3 (RD+) = white, pin 6 (RD−) = blue. This differs from the T568 color scheme, so map by **pin function**, not by color name alone.

#### Industrial RJ45 Considerations

| Topic | Guidance |
| --- | --- |
| Shielding | Use fully shielded connectors (metal housing) with 360° cable-shield contact for S/FTP or SF/UTP cable in industrial EMC environments |
| Cable type | Solid conductors for fixed installation, stranded (flex) for patch cords and moving parts; connectors must match the conductor type |
| Latch strength | Standard plastic latches break easily. Use latch protectors, locking RJ45 variants, or push-pull housings in vibration areas |
| Mating cycles | Standard RJ45 is specified at around 750 cycles [vendor and grade dependent]; sealed field versions may differ |
| Termination | IDC in field-attachable plugs, or a punch-down/keystone jack with a shielded patch cord for permanent link |
| Bandwidth | Cat5e for 100 Mb/s to 1 Gb/s; Cat6A (500 MHz) for 10 Gb/s. Choose the connector category to match or exceed the cable |
| Channel limits | Total channel length (typically 100 m) includes patch cords. Extra connections raise crosstalk and return-loss risk |

**The ix Industrial connector** (IEC 61076-3-124) is a newer small-format Ethernet interface, smaller than RJ45, targeting high-speed links (up to 10 Gb/s) in compact industrial devices with higher mechanical robustness. [Inference] Adoption depends on device vendors, so check for interoperability with existing RJ45 infrastructure. The two are not mechanically compatible.

**Power over Ethernet (PoE)** on RJ45 or D-coded M12 uses the data pairs (or spare pairs) to carry DC power under IEEE 802.3af/at/bt. Contact heating at higher PoE classes is more severe, so use connectors rated for the current and observe cable bundle heating limits.

### D-Sub Connectors

**D-subminiature (D-Sub)** connectors have a D-shaped metal shell, two or three rows of pins or sockets, and typically UNC 4-40 or M3 jackscrews. They follow IEC 60807-3 and MIL-DTL-24308 in general.

#### Shell Sizes and Common Names

| Shell Size Letter | Standard Pin Count | Common (Informal) Name | Typical Industrial Use |
| --- | --- | --- | --- |
| E | 9 | DE-9 (often "DB-9") | RS-232, RS-485, PROFIBUS DP, CANopen |
| A | 15 | DA-15 | Legacy MIDI/game, encoders, some I/O |
| B | 25 | DB-25 | RS-232 parallel and serial, legacy I/O |
| C | 37 | DC-37 | Multi-channel I/O, data acquisition |
| D | 50 | DD-50 | High-density I/O, SCSI |

High-density variants (for example 15, 26, 44, 62, 78 pins) use three rows in the same shell size.

- **Male** connectors have pins, **female** have sockets.
- For RS-232, DTE (data terminal equipment) devices typically have male DE-9 connectors and DCE (data communication equipment) devices have female. Verify by datasheet.
- Ingress protection is normally IP20. Sealed or hooded variants exist but are less common than M12.

#### DE-9 Pin Assignments in Industrial Use

| Pin | RS-232 (TIA/EIA-232) | PROFIBUS DP | CANopen (CiA 303-1) |
| --- | --- | --- | --- |
| 1 | DCD | Shield | Reserved |
| 2 | RxD | M24 (optional) | CAN_L |
| 3 | TxD | RxD/TxD-P (B) | CAN_GND |
| 4 | DTR | CNTR-P (RTS) | Reserved |
| 5 | GND | DGND | CAN_SHLD (optional) |
| 6 | DSR | VP (+5 V) | GND (optional) |
| 7 | RTS | P24 (optional) | CAN_H |
| 8 | CTS | RxD/TxD-N (A) | Reserved |
| 9 | RI | CNTR-N | CAN_V+ (optional) |

PROFIBUS DP DE-9 connectors often include an integrated bus-termination switch and a screw-terminal cable entry, so they act as a hybrid of D-Sub and screw terminal.

**Design considerations:**

- Use the jackscrews. D-Sub friction retention alone is weak under vibration.
- Use metalized hoods with cable clamps for 360° shielding.
- Signal integrity: for RS-485 and CAN, controlled cable impedance (typically about 120 Ω) and proper termination matter more than the connector itself.
- Avoid hot-plugging RS-232 ports on unpowered ground-referenced equipment, as ground potential differences can cause damage. [Inference] Effects depend on equipment design.

### Push-Pull Connectors

**Push-Pull** locking replaces threaded or latch-tab coupling with a sliding sleeve or latch that snaps in with a push and releases with a pull on the housing. Mating is fast and requires no tools, and the housing typically gives haptic and audible feedback.

| Family | Description | Typical Use |
| --- | --- | --- |
| **PROFINET PushPull (RJ45, IP65/67)** | Shielded RJ45 in a sealed push-pull housing, specified for PROFINET installations. Related standards include IEC 61076-3-117 (variant numbering may differ by edition [Unverified]) | Field devices, drives, I/O modules |
| **PushPull Power** | Hybrid or dedicated 24 V/power push-pull connectors | Supply lines to field modules |
| **PushPull fiber (SC-RJ or LC)** | Duplex fiber connector in a sealed push-pull housing | Fiber links to field devices |
| **M12 quick-lock** | Half-turn or push-to-lock M12 that keeps the M12 interface | Where full threading is slow |

**Benefits:**

- Fast mating and reduced installation time on assembly lines with frequent tool or module changes.
- Consistent locking force compared with hand-tightened threads.
- Positive coding and keying to avoid mismatches.

**Limitations:**

- Larger footprint than M12 for equivalent function.
- Sealing depends on complete latching. A half-mated connector may not give the rated IP protection.
- Interoperability is limited to the same family, so mix vendors only when the standard interface is explicitly compatible.

### Screw Terminals and Related Clamp Terminals

Terminal blocks connect stripped wire directly to the device or to a rail-mounted distribution block. They remain the standard for permanent wiring of power, analog signals, digital I/O, and fieldbus trunks in cabinets.

#### Terminal Technologies

| Technology | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| **Screw clamp** | Screw presses the wire against a busbar, sometimes via a clamping yoke | Familiar, robust, accepts a wide wire range | Needs periodic retorquing in vibration; tool needed |
| **Cage clamp / spring clamp** | Spring force holds the wire, released with a tool | Vibration resistant, maintenance free, fast | Wire cross-section range is limited |
| **Push-in (direct plug-in)** | Ferruled or solid wire pushes in without a tool | Fastest wiring, vibration resistant | Requires ferrules or solid conductors for stranded wire; tool needed to release |
| **IDC** | Blade pierces insulation | No stripping, fast for multi-core cable | Specific conductor sizes and cable types; typically limited re-termination |
| **Pluggable terminal blocks** | Header plus removable plug | Pre-wiring and quick device swap | Adds a mated interface with a rated cycle count |
| **DIN-rail terminal blocks** | Modular blocks on rail | Distribution, fusing, disconnect, ground | Standardized by IEC 60947-7-1 |

#### Typical Parameters (Vendor-Dependent)

| Parameter | Typical Values |
| --- | --- |
| Pitch of pluggable blocks | 3.5, 3.81, 5.0, 5.08, 7.5, 7.62, 10.16 mm |
| Wire range (small pitch, 3.5 mm class) | About 0.14–1.5 mm² (26–16 AWG) |
| Wire range (5.08 mm class) | About 0.2–2.5 mm² (24–12 AWG) |
| Strip length | About 6–10 mm, per datasheet |
| Screw tightening torque | About 0.2–0.25 N·m (M2), 0.4–0.5 N·m (M2.5), 0.5–0.6 N·m (M3) |
| Ingress | IP20 (finger-safe), cabinet mounting |

Always use the torque and strip length specified on the terminal datasheet. Under-torque raises contact resistance and heating, while over-torque cracks the housing or shears the screw.

#### Wire Ferrules

Wire-end ferrules protect stranded conductors from splaying and improve contact reliability. Ferrule dimensions follow DIN 46228. The commonly used color coding for collar ferrules (DIN 46228-4) is:

| Cross-Section (mm²) | Collar Color |
| --- | --- |
| 0.5 | White |
| 0.75 | Gray |
| 1.0 | Red |
| 1.5 | Black |
| 2.5 | Blue |
| 4.0 | Gray |
| 6.0 | Yellow |
| 10 | Red |
| 16 | Blue |

Crimp with a matched tool (square or trapezoidal profile) and verify the ferrule does not have loose strands.

**Do not solder-tin the stranded wire end** for screw terminals. Solder cold-flows under clamp pressure, loosening the connection over time.

#### Fieldbus and Signal Wiring at Terminals

- **RS-485/PROFIBUS trunk:** connect A/B conductors consistently (polarity matters), terminate only at the two physical ends of the bus (about 120 Ω for RS-485 class lines; PROFIBUS uses a specific network with pull-up/pull-down resistors), and terminate the shield with 360° or a low-impedance shield clamp.
- **4–20 mA loops:** use twisted shielded pair, and note that a poor terminal adds series resistance, which can push the loop out of compliance voltage.
- **Field-attachable M12/RJ45 connectors** commonly use screw or cage-clamp terminals inside the housing.

### Shielding and Grounding at Connectors

Connectors are a frequent weak link for EMC (electromagnetic compatibility) because the cable shield must be continuous through the connector shell.

**Key Points**

- Use a **360° shield contact** (a full-circumference clamp or spring finger) rather than a "pigtail" drain wire, which behaves as an inductance at high frequency.
- Ensure the connector shell bonds to the device chassis or to a functional-earth reference according to the installation guideline.
- Avoid ground loops. For Industrial Ethernet, the installation guidelines often specify shield connection at both ends with a proper equipotential bonding system.
- Check that the shield is not left floating by a plastic-bodied connector on a metal-shielded cable.

### Electrical Considerations

**Contact resistance** $R_c$ causes voltage drop and heating. Voltage drop across a contact carrying current $I$ is:

$$\Delta V = I \cdot R_c$$

and the dissipated power is:

$$P = I^2 R_c$$

For example, a poor 50 mΩ contact carrying 4 A dissipates $P = 4^2 \times 0.05 = 0.8$ W locally, which is enough to raise contact temperature noticeably in a small connector.

**Temperature derating** reduces allowable current as ambient temperature rises. A commonly used approximation is:

$$I_{amb} \approx I_{rated}\sqrt{\frac{T_{max}-T_{amb}}{T_{max}-T_{ref}}}$$

where $T_{max}$ is the maximum contact temperature, $T_{ref}$ is the reference temperature of the rated current, and $T_{amb}$ is the actual ambient temperature. For example, with $I_{rated} = 4$ A, $T_{ref} = 40$ °C, $T_{max} = 125$ °C, and $T_{amb} = 70$ °C, the estimate is $4\sqrt{55/85} \approx 3.2$ A. This is only an approximation. The manufacturer's derating curve, based on the test method in IEC 60512-5-2, governs.

**Example**

The following Python script estimates the voltage drop and heat dissipation in a 24 V DC supply line to a sensor, including connector contact resistance. Values are illustrative.

```python
RHO_CU = 0.0175  # ohm*mm^2/m, copper at about 20 C

def supply_drop(v_supply, current_a, length_m, area_mm2,
                mated_pairs_per_conductor, contact_res_ohm):
    r_wire = RHO_CU * length_m / area_mm2             # one conductor
    r_conn = mated_pairs_per_conductor * contact_res_ohm
    r_loop_wire = 2 * r_wire                          # supply + return
    r_loop_conn = 2 * r_conn
    r_loop = r_loop_wire + r_loop_conn
    v_drop = current_a * r_loop
    v_load = v_supply - v_drop
    p_wire = current_a ** 2 * r_loop_wire
    p_conn = current_a ** 2 * r_loop_conn

    print(f"Loop resistance (wire):     {r_loop_wire:.3f} ohm")
    print(f"Loop resistance (contacts): {r_loop_conn:.3f} ohm")
    print(f"Voltage drop:               {v_drop:.3f} V ({100 * v_drop / v_supply:.2f} %)")
    print(f"Load voltage:               {v_load:.3f} V")
    print(f"Power in cable:             {p_wire:.3f} W")
    print(f"Power in contacts:          {p_conn:.3f} W")

supply_drop(v_supply=24.0, current_a=0.5, length_m=30.0, area_mm2=0.34,
            mated_pairs_per_conductor=2, contact_res_ohm=0.005)
```

**Output**



```
Loop resistance (wire):     3.088 ohm
Loop resistance (contacts): 0.020 ohm
Voltage drop:               1.554 V (6.48 %)
Load voltage:               22.446 V
Power in cable:             0.772 W
Power in contacts:          0.005 W
```

The cable resistance dominates the drop here. The contacts contribute little unless they are degraded (dirt, corrosion, or loose terminals), which is why contact quality shows up as sudden intermittent faults rather than a steady loss. Check the sensor's minimum supply voltage against the 22.4 V figure.

### Connector Comparison

| Connector | Typical Protection (Mated) | Locking | Typical Data Capability | Typical Location | Notes |
| --- | --- | --- | --- | --- | --- |
| M12 A-coded | IP65/67/68/69K | Screw | Sensor signals, CAN, IO-Link | Field | Very wide ecosystem |
| M12 D-coded | IP65/67/69K | Screw | 100 Mb/s Ethernet | Field | 2 pairs |
| M12 X-coded | IP65/67/69K | Screw | Up to 10 Gb/s | Field | 4 pairs, shielded |
| M12 power (T/L/S/K) | IP65/67 | Screw | Power | Field | Do not confuse with data codings |
| M8 | IP65/67 | Screw or snap | Sensor signals, 100 Mb/s (some Gb/s) | Field | Compact |
| RJ45 (standard) | IP20 | Latch | Up to 10 Gb/s (Cat6A) | Cabinet | Weak latch |
| RJ45 (sealed) | IP65/67 | Push-pull, bayonet, or screw | Up to 1 Gb/s or more | Field | Larger than M12 |
| D-Sub | IP20 (sealed variants exist) | Jackscrews | Serial, fieldbus, multi-pin I/O | Cabinet | Legacy but common |
| Push-Pull (PROFINET) | IP65/67 | Sliding sleeve | 100 Mb/s to 1 Gb/s, power, fiber | Field | Tool-free |
| Screw/spring terminals | IP20 | Screw or spring | Power, analog, fieldbus | Cabinet | Permanent wiring |

Cycle ratings, current ratings, and Ethernet categories vary by manufacturer and product grade. Rely on the individual datasheet rather than these general values.

### Selecting a Connector

```mermaid
flowchart TD
    A["Start: define signal type and location"] --> B{"Inside a control cabinet?"}
    B -- "Yes" --> C{"Signal type?"}
    B -- "No, field / machine" --> D{"Signal type?"}
    C -- "Ethernet" --> E["IP20 RJ45<br/>Cat5e or Cat6A shielded"]
    C -- "Serial / fieldbus" --> F["D-Sub DE-9 or<br/>pluggable terminal block"]
    C -- "Power / analog / I/O" --> G["Screw, spring, or push-in<br/>terminals with ferrules"]
    D -- "Ethernet 100 Mb/s" --> H["M12 D-coded<br/>or sealed RJ45"]
    D -- "Ethernet 1-10 Gb/s" --> I["M12 X-coded<br/>or sealed RJ45 / ix Industrial"]
    D -- "Sensor / actuator" --> J{"Space limited?"}
    D -- "Power" --> K["M12 T/L/S/K-coded<br/>or 7/8 inch / M23"]
    J -- "Yes" --> L["M8 (screw or snap-in)"]
    J -- "No" --> M["M12 A-coded"]
    H --> N{"Frequent tool-free swaps?"}
    I --> N
    N -- "Yes" --> O["Push-Pull or M12 quick-lock"]
    N -- "No" --> P["Standard threaded M12"]
    E --> Q["Verify IP rating, shielding,<br/>pinout, mating cycles"]
    F --> Q
    G --> Q
    L --> Q
    M --> Q
    K --> Q
    O --> Q
    P --> Q
```

### Installation Best Practices

**Key Points**

1. **Match coding and gender** before ordering cordsets. A D-coded plug will not mate with an A-coded socket by design.
2. **Torque threaded connectors** to the datasheet value (M12 and M8 typically hand-tight to a specified N·m range). Use a torque wrench for panel-mount seals.
3. **Inspect seals and O-rings** before mating. Replace damaged or missing seals, and do not reuse compression-deformed ones.
4. **Cap unused ports** immediately. Open M12 sockets collect coolant and metal chips.
5. **Provide strain relief** and follow the minimum bend radius (commonly about 5× to 10× cable outer diameter for fixed, and larger for flexing, according to the cable datasheet).
6. **Use flex-rated cable and connectors** for drag chains and robotics, and do not use fixed-installation solid-conductor cable in moving applications.
7. **Terminate shields correctly** at 360° and keep the unshielded conductor length short at connector entries.
8. **Label both ends** and record pin assignments for field-terminated connectors.
9. **Retorque** screw terminals after initial thermal cycling or as part of scheduled maintenance, per the manufacturer's recommendation.
10. **Test** copper Ethernet links with a certifier appropriate to the class (for example Cat5e/Class D, Cat6A/Class EA). Test fieldbus lines for continuity, termination, and shield integrity.

### Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Device does not power on | Wrong pin assignment, wrong coding, reversed polarity, loose terminal | Verify pinout with a multimeter, check the M12 coding, reseat and retorque |
| Ethernet link down at both ends | Wrong pin/wire mapping (T568 versus PROFINET colors), broken conductor, wrong connector category | Check pin-by-pin continuity, use a cable tester |
| Link up but slow or with CRC errors | Damaged shield, poor termination, crushed cable, connector degraded, excess connections in channel | Certify the channel, inspect connectors, re-terminate |
| Link works only at 100 Mb/s, not 1 Gb/s | D-coded M12 (2 pairs) or 2-pair wiring in the channel | Replace with 4-pair X-coded or Cat5e/6 wiring |
| Intermittent faults with machine motion | Fatigued conductors in fixed cable, cracked latch, loose coupling nut | Use flex-rated cable, add latch protection, check strain relief |
| Water or coolant in enclosure | Missing cap, damaged O-ring, overtightened or cross-threaded connector | Replace seal or connector, verify IP protection and mounting |
| Fieldbus dropouts (RS-485/CAN/PROFIBUS) | Missing or extra termination, reversed A/B, poor shield, loose D-Sub jackscrews | Measure termination resistance, verify polarity, tighten hardware |
| Warm or discolored terminal | High contact resistance from loose screw, oxidation, or over-current | De-energize, inspect, clean or replace, retorque, verify current rating |
| Corroded contacts | Moisture, incompatible platings, aggressive chemicals | Use a proper IP-rated and plated connector for the environment |

Failure behavior depends on the specific device and installation, so treat these as diagnostic starting points.

### Relevant Standards

| Standard | Scope |
| --- | --- |
| IEC 61076-2-101 | M12 circular connectors (A-, B-, D-coded) |
| IEC 61076-2-109 | M12 X-coded connectors for data up to 10 Gb/s |
| IEC 61076-2-104 | M8 circular connectors |
| IEC 60603-7 series | Modular 8-position connectors (RJ45 interface) |
| IEC 61076-3-106 | Industrial RJ45 connectors with protective housings |
| IEC 61076-3-117 | Shielded RJ45-style connectors including push-pull variants |
| IEC 61076-3-124 | ix Industrial connector |
| IEC 60807-3 | Rectangular connectors with D-shaped shell (D-Sub) |
| IEC 60947-7-1 | DIN-rail terminal blocks for copper conductors |
| IEC 60999-1 | Screw-type and screwless clamping units |
| IEC 60529 | IP code (degrees of protection) |
| ISO 20653 | IP69K road-vehicle-derived high-pressure washdown rating |
| ISO/IEC 11801-3 | Generic cabling for industrial premises |
| IEC 61918 | Installation of communication networks in industrial premises |
| IEC 61784-5 series | Installation profiles for fieldbuses |
| ANSI/TIA-568 | Commercial building cabling, T568A/B |
| IEC 63171 series | Single Pair Ethernet connectors |

Standard part numbers, variants, and editions change over time. Check the current edition when specifying.

**Conclusion**

Industrial connectors translate the physical layer's electrical and optical requirements into rugged, serviceable hardware. M12 and M8 provide sealed, coded interfaces for sensors, actuators, power, and Ethernet in the field. Standard RJ45 serves cabinet-level Ethernet, while sealed and push-pull versions extend Ethernet to harsh areas. D-Sub keeps legacy serial and fieldbus interfaces alive. Screw, spring-clamp, and push-in terminals remain the workhorse for permanent power and signal wiring. Correct selection depends on matching the coding, bandwidth, current rating, ingress protection, and shielding to the application, then following disciplined termination and torque practices. Ratings and performance figures vary between manufacturers and product grades, so always rely on the datasheet and the applicable installation standard for the final design.

**Related Topics**

- M12 X-coded and Single Pair Ethernet (SPE) connector interfaces
- Industrial Ethernet cable categories, shielding types, and flex classes (PROFINET Type A/B/C)
- IO-Link wiring, port classes, and cable specifications
- Shield termination and equipotential bonding (IEC 61918, EMC practices)
- Wire ferrule selection, crimping tools, and terminal torque management
- Cordset design: overmolding, strain relief, and cable jackets (PUR versus PVC versus TPE)
- Power over Ethernet (PoE) in industrial devices and connector heating
- Copper Ethernet channel testing and certification (Cat5e, Cat6A)
- PROFIBUS DP, CANopen, and DeviceNet physical-layer wiring and termination
- Hazardous-area connectors (intrinsic safety, ATEX and IECEx)