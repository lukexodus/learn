## Connectors, Cabling and Harness Design


### Overview

Connectors, cables, and harnesses form the nervous system of a robot or automation cell. They carry power, control signals, fieldbus traffic, sensor data, and safety circuits between boards, actuators, sensors, and controllers. Field-failure statistics for robotic systems consistently implicate interconnects (intermittent contacts, fatigued conductors, noise pickup, and moisture ingress) more often than the electronics they join. [Inference: exact ratios vary by industry and application.]

Interconnect design is a multidisciplinary task that combines electrical engineering (current capacity, voltage drop, signal integrity, EMC), mechanical engineering (strain relief, bend radius, routing, vibration), materials science (insulation, plating, sealing), and manufacturing (crimping, assembly, testing, documentation).

**Key Points**

- Select connectors by electrical, mechanical, environmental, and lifecycle requirements together, not by pin count alone.
- Cable selection must match the motion profile: a fixed cable, a flexing cable, and a continuously moving torsional cable are different products.
- Shielding only works when terminated correctly; a poorly terminated shield can be worse than none.
- Harness design is a documented, testable, manufacturable deliverable, not an ad hoc wiring task.
- Validate with continuity, insulation, hi-pot, pull, and flex testing rather than relying on inspection alone.

### Interconnect System Architecture

```mermaid
flowchart LR
    subgraph CAB[Control Cabinet]
        PSU[Power supply + distribution]
        PLC[PLC / Motion controller]
        DRV[Servo drives]
        SAF[Safety relay / controller]
    end
    subgraph ARM[Robot Arm / Moving Axis]
        M1[Motor + brake + encoder]
        S1[Sensors: vision, force-torque, proximity]
        EE[End effector / tool changer]
    end
    PSU -->|DC/AC power cable| DRV
    DRV -->|Motor power cable, shielded| M1
    DRV -->|Feedback cable, twisted-pair shielded| M1
    PLC -->|Fieldbus: EtherCAT / PROFINET / CAN| DRV
    PLC -->|Industrial Ethernet| S1
    SAF -->|Safety circuit, dual channel| EE
    PSU -->|24 V auxiliary| S1
```

Interconnects are typically grouped into functional classes, each with distinct requirements:

| Class | Typical content | Primary concerns |
| --- | --- | --- |
| Power | Mains, DC bus, motor phases, brake supply | Ampacity, voltage drop, insulation, heating, EMI emission |
| Signal/Control | Digital I/O, analog, encoder, resolver | Noise immunity, shield termination, segregation |
| Communication | Industrial Ethernet, CAN, RS-485, USB, fieldbus | Impedance, bandwidth, latency, connector standard |
| Safety | E-stop, STO, light curtains, safety I/O | Redundancy, fault detection, separation, marking |
| Hybrid | Power + signal in one cable (e.g., single-cable servo) | Shield partitioning, crosstalk, bend life |

### Connector Fundamentals

#### Anatomy of a Connector

- **Contacts**: the conductive elements (pins, sockets, blades) that make the electrical joint. Material is typically copper alloy (brass, phosphor bronze, beryllium copper) with plating.
- **Insulator/housing body**: holds contacts in position, provides insulation and keying.
- **Shell**: metallic or plastic enclosure offering mechanical protection and, when metal, shield continuity.
- **Coupling/locking mechanism**: threaded ring, bayonet, push-pull latch, screw flange, or lever.
- **Seals**: gaskets, O-rings, and wire seals for ingress protection.
- **Strain relief/backshell**: supports the cable at the connector to prevent conductor fatigue.

#### Contact Physics

Contact resistance arises from constriction at microscopic contact spots (a-spots) and surface films. The total contact resistance is approximately:

$$R_c = \frac{\rho}{2a}+R_f$$

where $\rho$ is the contact material resistivity, $a$ is the effective contact-spot radius, and $R_f$ is the film resistance from oxides or contamination. Contact force increases $a$ and helps break through films, which is why normal force specifications matter.

Power dissipated in a contact is:

$$P = I^2 R_c$$

**Example**

A contact carrying 10 A with $R_c = 5\,\text{m}\Omega$ dissipates $P = 10^2 \times 0.005 = 0.5\,\text{W}$. If wear or fretting raises $R_c$ to $20\,\text{m}\Omega$, dissipation rises to 2 W at the same current, locally overheating the housing. This is a common path to connector thermal failure.

**Conclusion**: Specify contact resistance limits both as-new and end-of-life (commonly a permitted increase over the initial value after environmental and mating-cycle testing, per the applicable test standard).

#### Contact Plating

| Plating | Strengths | Cautions |
| --- | --- | --- |
| Gold (over nickel) | Low, stable resistance; corrosion resistant; good for low-level signals | Cost; wear-through with many cycles; avoid mixing with tin |
| Tin | Low cost; good for power | Fretting corrosion under vibration at low force; oxide layer |
| Silver | Excellent conductivity for high current | Tarnishing (sulfur environments) |
| Nickel | Hard; used as barrier or for shells | Higher resistance; not for low-level signals alone |

Avoid mating **dissimilar platings** (for example gold to tin) in low-level signal circuits, because the tin oxide and fretting degrade the joint. [Inference: the degree of degradation depends on normal force, vibration, and environment.]

#### Current Rating and Derating

Connector current ratings are defined at a specified temperature rise and usually assume all contacts loaded simultaneously, at a stated ambient. Real systems require derating:

- Elevated ambient temperature (cabinets, near motors).
- High contact density (mutual heating).
- Wire gauge smaller than the contact's maximum.
- Altitude and enclosed, unventilated volumes.

A typical derating practice is to operate contacts at no more than 50-80% of rated current for reliable designs. [Inference: the chosen fraction depends on the manufacturer's curve and the required life; consult the datasheet's derating curve.]

#### Voltage, Creepage and Clearance

Voltage ratings depend on clearance (shortest air path), creepage (shortest path along an insulating surface), material group (CTI), pollution degree, and overvoltage category, as defined by standards such as IEC 60664-1. High-voltage DC bus connectors (for example 48 V to 800 V systems) require verification against the applicable product standard and often a **touch-proof (finger-safe)** design and **high-voltage interlock loop (HVIL)** in mobile robots and vehicles.

### Connector Families in Robotics and Automation

| Family | Typical use | Notes |
| --- | --- | --- |
| M8 / M12 circular (A, B, D, X, S, T, K coded) | Sensors, fieldbus, Ethernet, power | Coding prevents mis-mating: D-coded for 100 Mbit Ethernet, X-coded for gigabit, A-coded for sensors/I/O, S-coded for AC power, T-coded for DC power, K-coded for higher-power AC |
| M12 L-coded | 24 V DC power up to about 16 A | Higher current than T-coded |
| Heavy-duty rectangular (Harting Han, Amphenol Industrial-style) | Cabinet-to-machine, tool changers | Modular inserts mix power, signal, data, pneumatics |
| Circular industrial (Intercontec-style, M17/M23 servo connectors) | Servo motor power and feedback | Speedtec/quick-lock variants; hybrid single-cable options |
| D-subminiature | Legacy I/O, serial, encoders | Low cost; limited sealing |
| RJ45 / industrial RJ45 (e.g., push-pull, ix Industrial) | Ethernet | Standard RJ45 is weak against vibration; use locking industrial variants |
| Board-to-wire (Molex Micro-Fit, JST, TE MATE-N-LOK, Deutsch DT/DTM) | Internal harnesses, mobile robots | DT/DTM sealed series popular in mobile platforms |
| Board-to-board and FFC/FPC | Internal compact electronics | Low insertion force; poor vibration tolerance unless latched |
| Terminal blocks (spring, screw, push-in) | Field wiring in cabinets | Choose by wire range, pitch, and tool-free maintenance |
| Power blades and high-current (e.g., Anderson SB-style, XT60/XT90, Amphenol Radsok-style) | Battery and high-current DC | Watch inrush arcing; use precharge for capacitive loads |
| Slip rings | Continuous rotation | Wear, noise at high frequency; consider wireless or rotary unions as alternatives |
| Tool changer modules | Robot end-of-arm tooling | Combine pneumatic, power, signal, and Ethernet ports; specify mating cycles |

#### Ingress Protection (IP) and Environmental Ratings

- **IP codes (IEC 60529)**: IP65 (dust-tight, water jets), IP67 (temporary immersion), IP68 (continuous immersion per manufacturer conditions), IP69K (high-pressure, high-temperature wash-down, relevant to food and hygienic environments).
- IP ratings apply only to a **mated, correctly torqued** connector with the specified cable diameter and seals; an unmated or partly seated connector does not retain its rating.
- Consider also: chemical resistance (cutting fluids, coolants), UV, salt fog, flammability (UL 94), temperature range, and halogen-free requirements.

#### Mating Cycles and Life

Manufacturers specify rated mating cycles (for example 50 for gold-plated fine-pitch, 500 for industrial circular, tens of thousands for tool-changer-class designs). Designs that are frequently reconfigured should use connectors rated well above the expected number of cycles, and field-serviceable connections should avoid locations that force repeated demating during normal operation.

### Connector Selection Process

```mermaid
flowchart TD
    A[Define electrical load: current, voltage, signal type, bandwidth] --> B[Define environment: IP, temperature, chemicals, vibration, shock]
    B --> C[Define mechanical: mating cycles, space, weight, motion, serviceability]
    C --> D[Define standards and approvals: UL, CE, IEC, ISO, ATEX, automotive]
    D --> E[Shortlist families and verify availability, lifecycle, second source]
    E --> F[Check derating, contact plating compatibility, wire range, tooling]
    F --> G[Prototype, test mating, vibration, thermal rise]
    G -->|fail| E
    G --> H[Freeze selection and document in BOM + drawing]
```

**Selection checklist**

- Current per contact and total connector current at maximum ambient.
- Wire gauge range supported by the contact and seal.
- Keying/coding to prevent mis-mating (especially for multiple identical connectors).
- Termination method: crimp, solder, IDC, screw, spring-clamp, press-fit.
- Availability of mating tools, crimp dies, and extraction tools.
- Supply-chain risk: single-source parts, lead time, obsolescence.
- Lock feedback: audible/visual latching confirmation; consider connector-position-assurance (CPA) and terminal-position-assurance (TPA) features.

### Wire and Cable Fundamentals

#### Conductor Construction

- **Solid conductors** are cheap and rigid; suitable only for fixed wiring and PCB pins. They fatigue quickly under flexing.
- **Stranded conductors** are classified by strand count. Finer strands mean better flexibility and fatigue life: **Class 5** (flexible) and **Class 6** (extra flexible) per IEC 60228.
- Conductor materials: bare or tinned copper (tinned resists corrosion and eases soldering), silver-plated copper (high temperature), copper-clad aluminum (weight savings, mobile applications) [check termination compatibility], and copper alloys for high-flex (e.g., CuSn).

#### American Wire Gauge and Ampacity

Wire gauge must satisfy ampacity, voltage drop, and mechanical robustness. Ampacity depends on insulation temperature rating, bundle size, ambient temperature, and installation method (open air versus conduit versus tightly bundled). Refer to standards such as IEC 60364-5-52, NFPA 79 (industrial machinery), UL 758/UL 1581, and automotive standards (ISO 6722, SAE J1128) for applicable tables.

**Voltage drop**:

$$\Delta V = I \cdot R_{wire} = I \cdot \rho \frac{2L}{A}$$

where $L$ is the one-way length (the factor 2 accounts for out-and-return conductors), $A$ is conductor cross-section, and $\rho_{Cu} \approx 1.72\times10^{-8}\,\Omega\cdot\text{m}$ at 20 °C.

**Example**

A 24 V DC load draws 8 A over a 10 m run (one-way) with 1.5 mm² copper conductors ($A = 1.5\times10^{-6}\,\text{m}^2$):

$$\Delta V = 8 \times 1.72\times10^{-8} \times \frac{2\times10}{1.5\times10^{-6}} \approx 1.83\,\text{V}$$

This is about 7.6% of 24 V, which may starve loads with tight tolerance (for example a ±10% supply window including source tolerance). Moving to 2.5 mm² reduces the drop to about 1.10 V (about 4.6%).

**Conclusion**: Calculate voltage drop at worst-case load and temperature (copper resistance rises about 0.39% per °C), and size conductors for the required end-of-line voltage, not only the thermal limit.

#### Insulation and Jacket Materials

| Material | Characteristics | Typical use |
| --- | --- | --- |
| PVC | Low cost, general purpose, moderate temperature (about -15 to 70-105 °C depending on grade) | Fixed wiring, cabinets |
| PUR (polyurethane) | Abrasion, oil, and hydrolysis resistance (grade dependent), good flex life | Drag chains, robot cables |
| TPE | Flexible over wide temperature, halogen-free options | Flex cables, cold environments |
| PTFE / FEP | High temperature (to about 200-260 °C), chemical inertness | Hot zones, cleanrooms, high-frequency coax |
| Silicone | Very flexible, high temperature, poor abrasion resistance | Heaters, hot areas, medical |
| XLPE / cross-linked polyolefin | Thermal, abrasion, and chemical resistance | Automotive, battery, and rail |
| Halogen-free (LSZH) | Low smoke, low toxic gas emission in fire | Enclosed spaces, rail, buildings |

Specific temperature and chemical-resistance figures vary by compound and supplier; always verify against the datasheet for the intended fluids and temperatures.

#### Cable Constructions

- **Twisted pair (TP)**: twisting cancels magnetic coupling; essential for differential signals (CAN, RS-485, Ethernet, encoders).
- **Shielded twisted pair (STP)** and **screened** cables: add foil, braid, or both.
- **Coaxial**: fixed impedance (50/75 Ω) for RF, video, and some sensor links.
- **Multi-core control cable**: general I/O; often color-coded or numbered cores.
- **Hybrid servo cable**: power, brake, and feedback in one jacket with individual shielding.
- **Ribbon and flat cable**: internal, low-cost, limited EMC performance.
- **Ethernet categories**: Cat5e (1 Gbit/s), Cat6/6A (up to 10 Gbit/s), Cat7/8 for higher bandwidth; industrial cables add robust jackets and flex ratings.

### Flexing Applications and Motion

The motion class determines cable selection. Using a static cable in a moving application is one of the most common causes of premature field failure.

| Motion class | Description | Cable requirement |
| --- | --- | --- |
| Static/fixed | Installed once | Standard cable acceptable |
| Occasional flex | Service movement, infrequent | Flexible stranding (Class 5) |
| Continuous flex (drag chain) | Linear back-and-forth in a cable carrier | Fine-stranded, high-flex rated, PUR or TPE, specified bend radius and cycles |
| Torsion | Rotation about cable axis (robot wrist, J4-J6) | Torsion-rated construction, spiral core lay, specified degrees per meter |
| Combined (3D) motion | Bending plus torsion in multiple axes (robot dress packs) | Robot-rated cable, dress-pack design |

#### Bend Radius

Minimum bend radius is expressed as a multiple of the cable's outside diameter $D$:

| Application | Typical guideline |
| --- | --- |
| Fixed installation | 4-8 × D (depends on cable type) |
| Occasional flex | 7.5-10 × D |
| Continuous flex | 10-15 × D (often 7.5 × D for premium high-flex) |
| Torsion / robot | Per manufacturer specification |

These are guidelines only; the cable datasheet is authoritative and must be followed. Shielded and large-diameter power cables generally require larger radii.

#### Flex-Life Mechanics

Conductor strain in a bent cable approximates:

$$\epsilon \approx \frac{d_s}{2R}$$

where $d_s$ is the strand diameter and $R$ is the bend radius. Smaller strands and larger radii lower strain. Fatigue life follows an inverse power relationship with strain amplitude (Coffin-Manson-type behavior), so modest increases in bend radius can yield large increases in cycle life. [Inference: the exponent depends on the conductor alloy and construction.]

**Example**

Halving the strand diameter from 0.2 mm to 0.1 mm at constant $R = 50\,\text{mm}$ reduces strain from 0.2% to 0.1%. With a fatigue exponent around 2-3 for copper [Inference], expect roughly a 4-8× increase in cycles to failure, which is why flexible Class 6 and high-flex conductors dominate in robotics.

#### Cable Carriers (Drag Chains) and Robot Dress Packs

- Fill the carrier no more than about 60% of the cross-sectional area; separate cables with dividers to avoid crossing and abrasion.
- Fix cables at both carrier ends with strain relief, allowing the cable to move freely in the bend zone; the neutral axis of the bend should be free of tension.
- Lay cables loosely, not tightly bundled; do not tie-wrap them together inside the chain.
- Use cables with jackets that are pressure-extruded (filler fills interstices) rather than tube-extruded for better abrasion behavior, if the datasheet supports it.
- For 6-axis robots, dress packs route cables through or around the arm with defined **service loops** and allowances for each axis's range of motion. Consider **hollow-wrist** designs that route internally.

```mermaid
flowchart TD
    A[Identify motion type per segment] --> B{Static or moving?}
    B -->|Static| C[Standard or fixed-rated cable]
    B -->|Linear flex| D[High-flex cable in drag chain]
    B -->|Rotation/torsion| E[Torsion-rated cable, define degrees per meter]
    B -->|Multi-axis| F[Robot-rated cable + dress pack]
    D --> G[Specify bend radius, cycles, speed, acceleration, chain length]
    E --> G
    F --> G
    C --> H[Verify ampacity, voltage drop, EMC, environment]
    G --> H
    H --> I[Prototype test: flex life, thermal, EMC]
```

### Shielding, Grounding and EMC

#### Why Shield

Unshielded cables act as antennas (receiving and radiating). Motor drive cables carry high-dV/dt PWM and produce common-mode currents via parasitic capacitance to ground, which couple into nearby signal cables.

#### Coupling Mechanisms

- **Capacitive (electric field)** coupling: affected by proximity and dV/dt; countered by electrostatic shielding.
- **Inductive (magnetic)** coupling: affected by loop area and dI/dt; countered by twisting and low-frequency magnetic shielding.
- **Common-impedance** coupling: shared return path voltage drops.
- **Radiated** coupling: at higher frequencies where cables approach a fraction of wavelength.

#### Shield Types

| Shield | Coverage | Strengths |
| --- | --- | --- |
| Aluminum/polyester foil | 100% | Good at high frequency; thin; poor mechanical durability; used with drain wire |
| Tinned copper braid | 70-95% | Good low-frequency and mechanical performance; flex-friendly |
| Foil + braid | Near 100% | Broadband performance |
| Spiral (served) shield | 90-97% | Very flexible; weaker at high frequency |
| Metal conduit/trunking | Full | Strong for power lines; rigid |

#### Shield Termination

The shield transfer impedance $Z_T$ quantifies how effectively a shield blocks interference; lower is better. Poor termination (for example a long pigtail) adds inductance $L_p$ in series with the shield:

$$Z_{pigtail} = j\omega L_p$$

A pigtail of about 10 nH/cm is typical [Inference], so a 5 cm pigtail presents approximately $j\,31\,\Omega$ at 100 MHz, largely negating the shield at that frequency.

**Best practices**

- Terminate shields **360°** at the connector backshell or a clamp at the enclosure entry, not via a long drain wire.
- Bond shield to chassis at the cabinet entry point (gland or clamp on a bare metal mounting plate) to divert common-mode current before it enters the enclosure.
- For low-frequency analog signals, single-end grounding may avoid ground loop currents; for high-frequency and digital signals, bond both ends (optionally with a capacitor at one end for hybrid grounding). The choice depends on the system grounding scheme and should be a documented decision.
- Do not use the shield as a signal return conductor.
- Maintain shield continuity through intermediate connectors and terminal blocks using shielded connector shells and shield terminals.
- Use EMC cable glands or shield clamps with a large contact area and good conductivity (avoid painted surfaces).

#### Segregation and Routing

Separate cable classes to reduce crosstalk:

| Pair | Suggested practice |
| --- | --- |
| Motor power vs. encoder/analog | Separate trays or maintain a substantial gap; cross at 90° when crossing is unavoidable |
| AC mains vs. DC/24 V control | Separate bundles |
| Safety circuits vs. power | Separate and clearly identified |
| Ethernet vs. power | Separate by the distance recommended by the fieldbus installation guideline (for example PROFINET and EtherNet/IP installation guides) |

Specific separation distances depend on cable types, shielding, and the governing standard or installation guide (for example, IEC 61918 and the fieldbus organizations' guidelines); consult those documents for numbers.

#### Filtering

- Place **common-mode chokes**, ferrite clamps, or line filters at the cable entry point.
- Use **output (dV/dt or sine) filters** and shielded, low-capacitance motor cables for long motor leads; long cables cause reflected-wave voltage overshoot at the motor terminals, which stresses winding insulation. Maximum cable length is typically specified by the drive manufacturer.
- Use inverter-duty motor cable with symmetrical (three-symmetric ground conductors) construction to reduce common-mode current.

### Industrial Communication Cabling

| Protocol | Physical layer | Cable/connector notes |
| --- | --- | --- |
| EtherCAT, PROFINET, EtherNet/IP | 100BASE-TX over twisted pair | Cat5e or better, industrial shielded, M12 D-coded or RJ45 industrial; maximum 100 m per segment |
| Gigabit Ethernet | 1000BASE-T | Cat6A recommended, M12 X-coded; 4 pairs |
| Single Pair Ethernet (SPE) | 10BASE-T1L, 100BASE-T1, 1000BASE-T1 | Emerging for compact sensors and field devices; standardized connectors (IEC 63171 family) |
| CAN / CAN-FD | Differential, 120 Ω terminated at both bus ends | Twisted pair, 120 Ω cable; keep stubs short; bit rate limits maximum length |
| RS-485 / Modbus RTU / PROFIBUS | Differential, terminated at both ends | Shielded twisted pair; PROFIBUS uses a violet-jacket cable and specific connector |
| IO-Link | 3-wire point-to-point, 24 V | Unshielded standard cable, up to 20 m; M12 or M8 |
| SSI / BiSS / EnDat / Hiperface | Synchronous serial encoders | Shielded twisted pair with separate supply and data pairs; length and bitrate limited |
| USB | Differential with power | Limited length without active extension; industrial locking connectors |

**CAN bus length trade-off**

CAN bit-time constraints limit the cable length at a given bit rate. As a general guideline: around 1 Mbit/s is limited to roughly 25-40 m, 500 kbit/s to roughly 100 m, and 125 kbit/s to roughly 500 m, though real limits depend on propagation delay, transceiver delays, and topology. [Inference: confirm with a design calculation per the applicable standard and transceiver datasheet.]

**Ethernet channel considerations**

The 100 m channel limit for twisted-pair Ethernet includes patch cords and connections. Flex-rated patch cables have higher attenuation per meter than solid permanent-link cables, so de-rate the allowed length where flexible cables form a large portion of the channel.

### Power Distribution Cabling

#### DC Distribution in Robots

- Use a **star or tree topology** from a central distribution point with fused or protected branches (electronic fuses or breakers) sized for the smallest wire in each branch. Protection must open before the wire insulation is damaged: $I_{trip} \le I_{ampacity}$ under the relevant time-current behavior.
- Fuse/breaker selection must also tolerate motor inrush and regenerative conditions.
- For battery-powered mobile robots, treat the battery as a high-short-circuit-current source: incorporate a main fuse or contactor close to the battery terminals.
- Use **precharge** circuits for capacitive loads, and keep connector mating arcs away from personnel (for example, through sequenced contacts or a first-mate-last-break ground contact, where provided).

#### Return Paths and Grounding

- Bond protective earth (PE) per the applicable safety standard; a separate, correctly sized PE conductor with low-impedance terminations is mandatory for mains-powered equipment (IEC 60204-1 for machinery).
- Avoid multiple current return paths that form ground loops with signal shields.
- In mobile robots with a chassis return, treat the chassis as a high-impedance, noisy return and use dedicated return wires for sensitive circuits.

#### Wire Sizing Workflow

```mermaid
flowchart TD
    A[Determine load current: continuous + peak + inrush] --> B[Apply derating: temperature, bundling, insulation rating]
    B --> C[Select candidate gauge from ampacity table]
    C --> D[Compute voltage drop at worst-case load and temperature]
    D --> E{Within limit?}
    E -->|No| F[Increase gauge or shorten run]
    F --> D
    E -->|Yes| G[Verify protective device protects the wire]
    G --> H[Check mechanical: flex, termination range, weight]
    H --> I[Release in harness spec]
```

### Termination Technologies

| Method | Description | Strengths | Cautions |
| --- | --- | --- | --- |
| Crimp | Mechanical compression of a contact onto stripped conductor | Gas-tight, reliable when controlled; industry standard for harnesses | Needs correct die, wire range, strip length; verify with pull test and micro-section |
| Solder | Metallurgical joint | Good electrical joint | Wicking makes wire stiff at the joint and creates fatigue point; workmanship-dependent |
| Insulation displacement (IDC) | Blades cut insulation and grip conductor | Fast, ribbon cable | Limited to specific wire type; lower vibration resistance |
| Screw terminal | Clamp with screw | Field serviceable | Needs torque control and ferrules; loosens under vibration unless retained |
| Spring-clamp / push-in | Spring force contact | Vibration resistant, fast | Wire range limits; ferrule recommendations |
| Ultrasonic welding | Solid-state weld of strands | High-reliability, used for battery and automotive | Specialized equipment |
| Press-fit | Compliant pin into PCB hole | No solder; good for high-reliability | Requires hole tolerance control |

**Crimp quality factors**

- Correct contact/wire pairing and crimp tool (die) per the connector manufacturer.
- Correct strip length, without nicked or cut strands.
- Crimp height and width verification (micrometer or crimp-height gauge); **crimp force monitoring** (CFM) in production.
- **Pull-force tests** (minimum values specified by standards such as UL 486A-486B, IPC/WHMA-A-620, and manufacturer specifications).
- **Cross-section (micro-section) analysis** for qualification: check compaction, void fill, and strand capture.
- Use **ferrules** on stranded conductors in screw/spring terminals to prevent strand splay and loosening.

### Strain Relief and Mechanical Design

- Always anchor the cable mechanically near the connector so that flexing occurs away from the termination. Place a support clamp at a distance of a few cable diameters from the connector.
- Use backshells, cable clamps, bend-relief boots, and overmolds sized for the cable outer diameter.
- Include a **service loop** in static runs so that connectors can be re-terminated or serviced without tension.
- Avoid routing cables over sharp edges; use grommets, edge trim, and abrasion sleeving.
- Consider cable weight and dynamics in moving applications: hanging cable mass affects robot payload and inertia, and cable whip can impact surrounding equipment.
- Secure cable bundles at intervals (typically every 100-300 mm depending on application) with clamps, P-clips, or cable ties; do not overtighten, since crushing deforms cable geometry and impedance.

### Harness Design

#### What a Harness Is

A wire harness is a pre-assembled, tested bundle of wires, cables, connectors, terminals, and protection materials built to a drawing so that the assembly installs as a single unit. Benefits include reduced installation errors, repeatability, faster assembly, and testability.

#### Harness Design Process

```mermaid
flowchart TD
    A[System requirements + interface control document] --> B[Connection list / wiring diagram: from-to]
    B --> C[Select wires, cables, connectors, terminals, seals, accessories]
    C --> D[3D routing in CAD: lengths, bend radii, clamp points, branch points]
    D --> E[Generate 2D nailboard drawing + BOM + cut list]
    E --> F[Design review: electrical, mechanical, manufacturing, EMC]
    F -->|changes| B
    F --> G[Prototype harness build]
    G --> H[Test: continuity, insulation, hi-pot, pull, fit-check]
    H --> I[Release + revision control + production documentation]
```

#### Documentation Set

- **Schematic / wiring diagram**: logical connections with wire IDs, colors, gauges, signal names.
- **Connection (from-to) table / wire list**: each wire's origin pin, destination pin, length, color, gauge, and notes.
- **Nailboard (formboard) drawing**: to-scale layout showing branch geometry, lengths, breakouts, clamp positions, tape/sleeve coverage, and connector orientation.
- **Bill of materials (BOM)**: wires, cable, connectors, contacts, seals, plugs for unused cavities, sleeving, tape, labels, with manufacturer part numbers.
- **Cut list**: wire lengths with tolerances, strip lengths, and terminal part numbers.
- **Labeling specification**: wire markers, connector IDs, and cable labels legible after aging.
- **Test specification**: test program, limits, and acceptance criteria.

Common data exchange formats include KBL and the VEC (Vehicle Electric Container) standard for harness data, used by automotive and industrial harness CAD tools.

#### Example Connection Table

| Wire ID | From | Pin | To | Pin | Gauge | Color | Signal | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| W101 | X1 | 1 | X5 | A | 0.75 mm² | Red | +24 V_AUX | Fused 5 A |
| W102 | X1 | 2 | X5 | B | 0.75 mm² | Blue | 0 V_AUX |  |
| W103 | X1 | 3 | X5 | C | 0.25 mm² (TP1) | White | CAN_H | Twisted pair, shielded |
| W104 | X1 | 4 | X5 | D | 0.25 mm² (TP1) | Green | CAN_L | Twisted pair, shielded |
| SH1 | X1 | Shell | X5 | Shell |  |  | Cable shield | 360° backshell termination |

#### Wire Identification and Color Coding

- Follow the applicable convention: IEC 60204-1 for machinery (for example black for AC/DC power, blue for neutral and DC common, green/yellow exclusively for protective earth, orange for circuits that remain live when the main supply is disconnected), or automotive practice (ISO 6722) for vehicles.
- Use **printed wire numbers** or heat-shrink markers and keep IDs consistent with the schematic.
- Make safety circuits identifiable (color, labels, or sleeving), and keep conductor colors consistent across variants.

#### Protection Materials

| Material | Purpose |
| --- | --- |
| Braided PET / expandable sleeving | Abrasion protection, flexible, economical |
| Corrugated conduit (split/closed loom) | Abrasion and crush protection; metal versions for EMC and mechanical protection |
| Heat-shrink tubing (adhesive-lined) | Strain relief, sealing splices and connector transitions |
| Harness tape (cloth, PVC, foam) | Bundling, noise dampening; choose temperature-rated types |
| Convoluted metal hose / armored conduit | Mechanical protection in harsh environments |
| Overmolding | Sealed, robust connector-to-cable transitions |
| Grommets and bulkhead seals | Enclosure pass-through with sealing |

#### Branching and Bundle Design

- Minimize branch complexity and bundle diameter; larger bundles are stiffer and heavier.
- Stagger splices (if permitted) to avoid bulges; prefer **no splices** in safety and critical-signal circuits.
- Include **unused cavity plugs** for sealed connectors, since an unplugged cavity defeats the seal.
- Allow for **tolerance stack-up**: harness length tolerance (commonly ±1-3% or a specified ±mm range) versus the mechanical tolerances of mounting points; include slack to avoid tension without creating excess that can snag.
- Place connectors so that mating direction, tool access, and visibility are suitable for assembly and service.

### Reliability and Failure Modes

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Intermittent contact | Fretting corrosion, contamination, insufficient normal force, dissimilar plating | Gold or matched plating, locking mechanism, adequate contact force, sealed connectors |
| Conductor fatigue break | Bending at a stress concentration near the strain relief, inadequate bend radius | Proper strain relief, fine stranding, larger bend radius, correct cable for motion |
| Insulation damage | Abrasion, chemical attack, heat | Appropriate jacket, protective sleeving, routing away from sharp edges and heat |
| Shield fatigue | Braid cutting in repeated flex | High-flex shield construction, spiral shield, protect shield at termination |
| Water/moisture ingress | Missing seals, wrong cable diameter for gland, wicking through conductors | Matched gland, unused cavity plugs, potting, drip loops |
| Overheating | Undersized wire, high contact resistance, poor ventilation | Derating, thermal inspection, current-sharing analysis |
| Mis-mating | Identical connectors in proximity | Unique coding/keying, color coding, labels |
| Vibration loosening | Screw terminals, unlocked connectors | Locking connectors, spring terminals, thread-locking where permitted, clamps |
| EMI coupling | Poor shield termination, inadequate segregation | 360° termination, segregation, filters |
| Corrosion | Galvanic mismatch, salt/humidity | Material compatibility, sealing, conformal coating, dielectric grease where specified |

**Design practices for reliability**

- Perform **Failure Mode and Effects Analysis (FMEA)** on interconnects; include harness and connector items in DFMEA and PFMEA.
- Apply **derating** and designed-in margin on current, temperature, and flex cycles.
- Identify connectors and cables as **maintenance items** with defined replacement intervals where wear-out is expected (for example robot dress packs on high-duty-cycle cells).
- Apply design-for-service: accessible connectors, modular harness sections, keyed and labeled, with replacement kits.

### Safety and Regulatory Considerations

- **Machinery**: IEC 60204-1 (electrical equipment of machines) and NFPA 79 cover wiring, color codes, protective bonding, and conductor sizing.
- **Functional safety**: safety circuits should use dedicated, identifiable wiring and, where required by the category/performance level (ISO 13849-1) or SIL (IEC 62061, IEC 61508), physically separated redundant channels with fault exclusion justification for wiring faults (for example cable short-circuit protection by protected installation).
- **Hazardous locations**: ATEX/IECEx/UL Class-Division ratings for explosive atmospheres.
- **Product approvals**: UL/CSA (for example AWM style listings, UL 2238 for cable assemblies in industrial use), CE marking requirements, and RoHS/REACH substance restrictions for materials and plating.
- **Automotive and mobile**: ISO 6722 (road vehicle conductors), USCAR-2 (connector performance), ISO 16750 (environmental), and LV 214/LV 216 for high-voltage vehicle cabling.
- **Fire safety**: flame-retardant ratings (IEC 60332 series), UL VW-1, and halogen-free requirements for enclosed environments.
- **Medical and cleanroom robotics**: outgassing, particle generation, cleanability, and biocompatibility requirements affect jacket material choices.

### Testing and Validation

#### Production Tests

| Test | Purpose | Notes |
| --- | --- | --- |
| Continuity/wiring verification | Correct pin-to-pin connections, no opens | 100% test in production; automated testers map the from-to list |
| Short/isolation resistance | Detect unintended connections and leakage | Typically megaohm-range thresholds at a defined voltage |
| Hi-pot (dielectric withstand) | Verify insulation integrity | Apply specified AC/DC voltage for a set time; take care to avoid damaging low-voltage electronics |
| Contact resistance (milliohm / 4-wire) | Detect poor crimps, high-resistance joints | Kelvin measurement for low values |
| Crimp pull test | Mechanical strength of the terminal joint | Sampling per process plan |
| Crimp height/CFM | Process control for crimp quality | In-line monitoring |
| Visual/AOI inspection | Workmanship, strip length, labeling | Follow IPC/WHMA-A-620 acceptance criteria |
| Sealing/leak test | IP integrity of overmolded or sealed assemblies | Pressure-decay or immersion |

#### Qualification and Environmental Tests

- **Flex-life testing**: run the cable in a representative carrier or robot path for the specified cycles, monitoring continuity and shield integrity in real time.
- **Vibration and shock** (for example per IEC 60068-2-6 and -27, MIL-STD-202) with continuity monitoring for microsecond-scale interruptions (event detectors).
- **Thermal cycling and humidity** (IEC 60068-2-14, -78).
- **Salt fog, chemical exposure, and IP testing** (IEC 60529, IEC 60068-2-11).
- **Mating cycle durability** and contact resistance drift.
- **EMC testing**: conducted and radiated emissions, immunity (burst, surge, ESD) with the actual cabling and shield terminations, since the harness is part of the EMC system.
- **Signal integrity**: Ethernet cable certification, time-domain reflectometry (TDR) to locate impedance discontinuities, and bit-error-rate tests for high-speed links.

**Example: Flex-Life Test Plan Outline**

1. Mount the cable in a representative chain (same radius, travel, fill, and speed as the final design).
2. Load electrical circuits with monitoring (continuity, shield, and insulation resistance checks).
3. Cycle to the target count (for example 5 to 10 million cycles for a continuous-flex application) or to failure.
4. Record failure location and mode; compare against the datasheet claim.
5. Inspect post-test for jacket wear, strand breakage, and shield damage.

**Conclusion**: Datasheet flex ratings are obtained under specific conditions (temperature, speed, travel length, radius); application conditions that exceed those (higher acceleration, tighter radius, colder temperature) shorten life, so validate on the real installation when flex life is critical.

### Worked Example: 6-Axis Robot Cell Wiring

**Requirements**: 6-axis articulated robot with a wrist-mounted force-torque sensor and vision camera, plus a pneumatic gripper with position sensors. The controller sits in a cabinet 8 m from the robot base. The robot base connects to a manufacturer-supplied arm harness, and the customer designs the tool-side interconnect.

**Architecture decisions**

1. **Cabinet-to-robot cables**: use manufacturer-specified, pre-made robot cables (motor power, encoder/feedback, and safety), with length options matched to the 8 m run. Route them in separate grounded steel trays or chains; keep motor power and feedback cables in separate compartments.
2. **Tool-side dress pack**: route a hybrid cable set along the forearm with a service loop at each of the joints whose range of motion demands slack. Use torsion-rated (for example **TPE or PUR jacketed, robot-grade**) cable for the wrist section.
3. **Tool changer**: select a modular tool changer with integrated pneumatic ports, a 24 V power module, an M12 D-coded Ethernet module (EtherCAT or PROFINET), and a safety/sensor signal module. Specify the mating cycle rating above the expected changeover count (for example 1 million cycles).
4. **Ethernet link to the camera**: M12 X-coded (for gigabit cameras) in a robot-grade flex cable; verify the channel length limit and attenuation with the cable in the dress-pack bend radius.
5. **Power to tool**: separate 24 V rails for logic and for actuators (for example valves), each fused at the source; calculate voltage drop at the tool with the maximum valve count energized, to keep the end-of-line voltage within the sensor specifications.
6. **Shielding**: 360° shield termination at the tool-changer connector and at the cabinet gland plate; shield continuity through the tool changer module via a dedicated shielded contact. Keep the force-torque sensor's analog or digital signals on a separate shielded twisted pair.
7. **Safety**: dual-channel E-stop and tool-side safety signals on distinct, labeled conductors (yellow or designated markers) in a separate cable jacket; apply ISO 13849 fault-exclusion justification only where wiring protection permits.
8. **Labeling and documentation**: each cable, connector, and wire carries IDs tied to the wiring diagram; test each assembly with an automated continuity and hi-pot tester before shipment; deliver harness drawings with a revision history.
9. **Maintenance plan**: log flex cycles or operating hours, inspect dress pack wear points at defined intervals, and keep spare dress pack cables and tool-side connectors in stock.

**Output**: A documented, testable interconnect design with separated power, signal, communication, and safety circuits, cables matched to their motion class, and verified shield terminations. Final validation still requires system-level EMC testing and a flex-life assessment on the actual robot, because behavior varies with installation, routing, and duty cycle.

### Common Pitfalls

- Using fixed-installation cable in a flexing or torsional application.
- Terminating shields with long pigtails, or grounding shields at only one end without analysing the high-frequency consequence.
- Running motor power cables in parallel with encoder, analog, or fieldbus cables.
- Mixing connector coding systems and leaving identical connectors adjacent with no keying or labeling.
- Forgetting to derate contacts for temperature and density.
- Ignoring voltage drop on long 24 V or low-voltage DC runs, leading to brownouts under load.
- Leaving unused cavities unplugged in sealed connectors, defeating the IP rating.
- Crimping with the wrong tool or die, or without pull-test and crimp-height process control.
- Tight bend radii at connector exits, with no strain relief or backshell.
- No service loops or length tolerance, forcing tension on connectors after installation.
- Treating the harness drawing as an afterthought, resulting in undocumented or inconsistent variants.
- Skipping real-world validation (flex, vibration, EMC) and relying only on datasheet claims.

### Tools and Standards

- **Design tools**: harness and electrical CAD (for example Zuken E3.series, Siemens Capital, EPLAN Electric P8 and Harness proD, SolidWorks Electrical, Altium-adjacent workflows, KiCad for PCB-level connector footprints), mechanical CAD with 3D routing for cable length and bend radius checks, and spreadsheet or PLM-managed connection lists.
- **Manufacturing tools**: automatic wire cutting/stripping/crimping machines, crimp force monitors, formboards, automated continuity and hi-pot testers, label printers.
- **Standards**:
  - IPC/WHMA-A-620 (requirements and acceptance for cable and wire harness assemblies)
  - IEC 60204-1 and NFPA 79 (machinery electrical equipment)
  - IEC 60228 (conductor classes), IEC 60529 (IP codes), IEC 60664-1 (insulation coordination)
  - IEC 61076 (connectors for electronic equipment, including M8/M12 families) and IEC 61918 (industrial communication installation)
  - ISO 11801 and TIA-568 (structured cabling), ANSI/TIA-1005 (industrial premises cabling)
  - ISO 6722, USCAR-2, and ISO 16750 (automotive)
  - UL 758, UL 1581, UL 2238, and UL 486A-486B (wire, cable assemblies, and terminals)
  - ISO 13849-1, IEC 62061, and IEC 61508 (functional safety)
  - IEC 61000 series (EMC)

### Related Topics

- Industrial Network Cabling and Fieldbus Installation
- Shielding, Grounding and Bonding Practice
- Cable Carrier and Robot Dress Pack Design
- Power Distribution and Protection Design
- Motor Drive Cabling and dV/dt Filtering
- High-Voltage Interconnect Design and HVIL
- Wire Harness Manufacturing and Quality Control
- Electromagnetic Compatibility Testing and Mitigation
- Connector Reliability and Contact Physics
- Functional Safety Wiring Architecture (ISO 13849, IEC 61508)