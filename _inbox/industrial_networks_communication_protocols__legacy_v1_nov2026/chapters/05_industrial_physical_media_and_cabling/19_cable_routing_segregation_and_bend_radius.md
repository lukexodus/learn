## Cable Routing, Segregation, and Bend Radius


### Prerequisites

We need these ideas first, because every routing rule in this item is a way of controlling either electromagnetic coupling or mechanical stress.

| Concept | Concise refresher |
| --- | --- |
| **Electromagnetic interference (EMI)** | Unwanted electrical energy that couples from a noise *source* (a motor drive, relay, welder) into a *victim* circuit (a data cable, analog sensor). |
| **Coupling paths** | *Capacitive* (electric field between conductors), *inductive* (magnetic field from changing current), *conductive* (a shared ground or impedance), and *radiated* (propagating waves). Spacing and parallel length mostly govern the first two. |
| **Common-mode vs differential-mode** | A differential signal travels on the two conductors of a pair in opposite directions. Noise that hits both conductors equally (common mode) is rejected by a balanced receiver, so twisting and balance matter. |
| **Shield** | A conductive layer around a cable that diverts coupled noise to earth. Naming follows ISO/IEC 11801-1 style: U = unshielded, F = foil, S = braid. For example U/UTP is unshielded, F/UTP has an overall foil, and S/FTP has an overall braid plus foil on each pair. |
| **Equipotential bonding** | Joining metal parts with low-impedance conductors so they sit at nearly the same potential and noise currents have a controlled path. |
| **Bend radius** | The radius of the curve a cable makes. The *minimum bend radius* is the smallest curve that avoids damage or loss of performance, usually expressed as a multiple of the cable's outer diameter (OD). |
| **MICE** | Environmental severity classes: **M**echanical, **I**ngress, **C**limatic/chemical, **E**lectromagnetic, each graded 1 (benign) to 3 (harsh). |

**Checkpoint 1.** Why can a balanced twisted-pair receiver reject some noise even in an unshielded cable? *(Answer: noise coupling equally onto both conductors is common-mode and is cancelled by the differential receiver; twisting keeps the coupling nearly equal on both conductors.)*

---

### Concrete Scenario: A Cable Tray That Fails Only When the Motor Ramps

A packaging line runs an 11 kW motor from a variable-frequency drive (VFD) through a 30 m motor cable. A PROFINET cable shares the same open tray for 25 m. Operators see CRC errors and brief link drops only during motor acceleration.

What is happening: the VFD output switches in fast voltage steps, so the motor cable carries very high $dV/dt$ and large high-frequency common-mode currents. The adjacent data cable is a victim of capacitive and inductive coupling over 25 m of parallel run.

The fixes follow the topics in this item: separate the two cables physically (distance or a metal divider), use shielded cable with proper shield termination, cross unavoidable intersections at 90°, bond the shield and tray correctly, and keep the data cable's bend radius and support from creating a second problem.

---

### Cable Classification for Routing

Routing starts by sorting cables by what they *emit* and how *susceptible* they are. Different standards and vendors use different group names, but the logic is consistent.

| Group (typical) | Examples | Role | Routing guidance |
| --- | --- | --- | --- |
| **Very sensitive** | Low-level analog (thermocouple, RTD, strain gauge), encoders, microphone-level signals | Victim | Dedicated shielded, twisted-pair cable; furthest from power |
| **Signal and communication** | Industrial Ethernet, fieldbus (PROFIBUS, CAN), RS-485, analog 4–20 mA, 24 V digital I/O | Victim, moderate source | Shielded; dedicated duct or compartment |
| **Control and switching** | 24 V DC supplies, relay and contactor circuits, solenoids | Moderate source | Separate from data; may share a tray with a divider |
| **Power** | AC mains feeders, VFD motor cables, welding cables, transformer and heater circuits | Strong source | Separate tray or compartment; shielded motor cables |

Example sources of group definitions:

- One automation vendor's guideline uses groups A, B and C: groups A and B are routed in separate bundles or in ducts at least 10 cm apart, and group C at least 50 cm from the other groups. [revolutionpi](https://revolutionpi.com/en/?p=504)
- A four-tier framework adapted from IEEE Std 422 places high-voltage power in the highest tray, then low-voltage power, then instrumentation, then communication and data in the lowest tier. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/cable-routing-and-segregation-standards-for-industrial-control)
- A PLC vendor sorts cables into power current, power supply, signal, and data groups, and recommends 20 cm or more between signal/data cables and power cables, routed in separate ducts or bundles. [abb](https://help.plc.abb.com/cable_routing.html)

**Key Points**

- Classify each cable by emission level and susceptibility before choosing a pathway.
- Group names differ between standards and vendors; the principle (keep strong sources away from sensitive victims) does not.

---

### Segregation Methods

#### The Five Levers

| Lever | How it reduces coupling |
| --- | --- |
| **Distance** | Mutual capacitance and mutual inductance fall as spacing increases. |
| **Barrier (divider)** | A metal divider shields the electric field; a *steel* divider also attenuates low-frequency magnetic fields better than aluminium or plastic. |
| **Shielding** | A screened cable (or screened power cable) diverts coupled energy to earth. |
| **Crossing angle** | Crossing at 90° minimizes the length over which two cables run parallel. |
| **Fibre** | Optical fibre is immune to electromagnetic coupling and is the ultimate segregation for very noisy zones. |

Two supporting practices: lay signal and data cables close to earthed metal surfaces so that return and noise currents stay on the metal, and keep unavoidable parallel runs short.

#### The Classic Separation Table (EN 50174-2)

The widely reproduced EN 50174-2 table gives distances for unscreened power cables beside unscreened IT cables of 200 mm with no divider or a non-metallic divider, 100 mm with an aluminium divider, and 50 mm with a steel divider. The full table, as commonly reproduced from an earlier edition, is: [workers](https://2.zoppoz.workers.dev/https/www.scribd.com/document/415648701/02-Whole)

| Power cable | Data (IT) cable | No divider / non-metallic divider | Aluminium divider | Steel divider |
| --- | --- | --- | --- | --- |
| Unscreened | Unscreened | 200 mm | 100 mm | 50 mm |
| Unscreened | Screened | 50 mm | 20 mm | 5 mm |
| Screened | Unscreened | 30 mm | 10 mm | 2 mm |
| Screened | Screened | 0 mm | 0 mm | 0 mm |

Under that edition, EN 50174 also permits no separation over the final 15 m of a horizontal cable run. That relaxation is a building-cabling provision; do **not** carry it into a plant with VFDs or welders. [connectixcablingsystems](https://connectixcablingsystems.com/themes/connectix_2024/pdf/ElectricalDistance.pdf)

**Edition caution.** [Unverified] Later editions of EN 50174-2 express segregation through classes that depend on the number of power circuits, screening, and cable type. One 2026 installation guide for PROFIBUS, SPE and APL cables states its clearances are taken from EN 50174-2 (2018), assuming power cables up to 1000 V. Use the edition and tables that your project specification names; the numbers above are for teaching the structure, not a substitute for the standard. [bizlinktech](https://factory-automation-machinery.bizlinktech.com/fileadmin/dateien/Bilder_Pool_Webseiten/Factory_Automation/publications/installation_recommendations-en-2026.pdf)

#### Other Reference Distances

| Source | Condition | Distance |
| --- | --- | --- |
| ANSI/NECA/BICSI 568 (as commonly summarized) | Unshielded power lines or equipment near open or non-metallic pathways: under 2 kVA, 127 mm; 2–5 kVA, 305 mm; above 5 kVA, 610 mm; electrical motors and transformers, 1220 mm | 127–1220 mm |
| CommScope power-separation guidance | Feeder circuits or groups of more than 30 branch circuits: 600 mm from data cables and patch panels in open frames, halved to 300 mm for armoured power cables; fluorescent light fixtures: 50 mm | 50–600 mm |
| PROFIBUS cabling guidance | Shielded data cable beside unshielded power or analog cables: 200 mm, 100 mm or 50 mm depending on the divider; beside shielded cables: 0 mm | 0–200 mm |
| Industrial cable manufacturer guideline | Unshielded power cables beside data network cables with no separator or a non-metallic separator: at least 200 mm | 200 mm |
| PROFINET practice | At least 20 cm between PROFINET cables and unshielded supply cables above 400 V; 50 cm or more for medium to high-voltage lines, and crossings at 90° | 200–500 mm [0% found this document useful (0 votes) +5](https://www.scribd.com/document/470538320/ElectricalDistance) |

Different sources give different numbers because they assume different cable screening, voltage, and current levels. When two requirements conflict, apply the larger distance.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img" aria-labelledby="traytitle">
<title id="traytitle">Segregated cable tray cross-section (svg_diagram)</title>
<rect width="900" height="380" fill="#ffffff" />
<text x="450" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Segregated Cable Tray Cross-Section (svg_diagram)</text>
<rect x="60" y="80" width="780" height="170" rx="4" fill="#f8fafc" stroke="#475569" stroke-width="3" />
<rect x="446" y="80" width="10" height="170" fill="#334155" />
<text x="451" y="72" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Steel divider (earthed)</text>

<text x="253" y="106" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="`#111111`">Power compartment</text>

<circle cx="140" cy="170" r="28" fill="`#fecaca`" stroke="`#991b1b`" stroke-width="2" />

<circle cx="215" cy="170" r="28" fill="`#fecaca`" stroke="`#991b1b`" stroke-width="2" />

<circle cx="290" cy="170" r="28" fill="`#fecaca`" stroke="`#991b1b`" stroke-width="2" />

<circle cx="365" cy="170" r="28" fill="`#fecaca`" stroke="`#991b1b`" stroke-width="2" />

<text x="253" y="228" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#111111`">VFD motor cables, mains feeders</text>

<text x="648" y="106" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="`#111111`">Data compartment</text>

<circle cx="540" cy="170" r="16" fill="`#bfdbfe`" stroke="`#1e3a8a`" stroke-width="2" />

<circle cx="585" cy="170" r="16" fill="`#bfdbfe`" stroke="`#1e3a8a`" stroke-width="2" />

<circle cx="630" cy="170" r="16" fill="`#bfdbfe`" stroke="`#1e3a8a`" stroke-width="2" />

<circle cx="690" cy="170" r="12" fill="`#bbf7d0`" stroke="`#166534`" stroke-width="2" />

<circle cx="725" cy="170" r="12" fill="`#bbf7d0`" stroke="`#166534`" stroke-width="2" />

<text x="648" y="228" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#111111`">Shielded Ethernet (blue) and fibre (green)</text>

<line x1="393" y1="300" x2="540" y2="300" stroke="#111111" stroke-width="2" />
<line x1="393" y1="292" x2="393" y2="308" stroke="#111111" stroke-width="2" />
<line x1="540" y1="292" x2="540" y2="308" stroke="#111111" stroke-width="2" />
<text x="466" y="325" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Clearance depends on divider type and screening</text>
<text x="466" y="345" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">(no divider: largest; steel divider: smallest)</text>
</svg>

#### Worked Example 1: Illustrative Coupling Estimate

Capacitive coupling injects a current $I = C_m \frac{dV}{dt}$, where $C_m$ is the mutual capacitance between source and victim and $dV/dt$ is the voltage slew rate on the source. Inductive coupling induces a voltage $V = M \frac{dI}{dt}$, where $M$ is the mutual inductance.

Illustrative values (not measured data): $C_m = 10$ pF between a VFD motor lead and an unshielded victim wire over the parallel run, and a switching edge of 2 kV/µs ($2 \times 10^{9}$ V/s).

$$I = (10 \times 10^{-12}) \times (2 \times 10^{9}) = 20 \times 10^{-3}\ \text{A} = 20\ \text{mA}$$

**Output:** a peak injected current of about 20 mA. A receiver input expects microamps to milliamps of signal current, so that coupling can corrupt a bit stream. Increasing the distance lowers $C_m$, and a grounded shield diverts most of the current to earth instead of into the signal pair. [Inference] The estimate is a worst-case order-of-magnitude illustration; real coupling depends on geometry, shielding, and the receiver's common-mode rejection.

#### Worked Example 2: Choosing a Separation

A screened Cat 6A S/FTP cable must run beside **unscreened** 400 V motor wiring in a steel tray with an earthed steel divider.

1. The classic table (screened IT beside unscreened power, steel divider) gives about 5 mm.
2. Industrial guidance for PROFINET beside unshielded supply cables above 400 V is 20 cm in open routing.
3. The strict-minimum case also depends on motor cable screening: VFD output wiring is a strong emitter.

**Decision:** specify a **screened** VFD motor cable, use the steel divider, and keep the data cable at the far side of its compartment. Where the divider cannot be used, keep to the larger industrial clearance (200 mm). The conservative choice costs little and avoids a hard-to-diagnose intermittent fault.

**Checkpoint 2.** Which divider material allows the smallest spacing in the classic table, and why? *(Answer: steel, because it screens both electric and, to a useful degree, magnetic fields better than aluminium or plastic.)*

---

### Routing Principles for Industrial Pathways

#### Pathway Planning

- **Use MICE to choose routes.** Route through lower-severity zones where possible. Where a route must cross an M3/I3/C3/E3 area, add conduit, armour, or a tray cover, and select a jacket that suits the chemicals and temperature.
- **Keep clear of heat and traffic.** Maintain distance from hot pipes, furnaces, and exhausts, and avoid low-hanging runs where forklifts or cranes can snag them.
- **Separate pathways, not just cables.** Separate trays, ducts, or divided compartments are easier to inspect and to keep segregated than a bundle tied by hand.
- **Use earthed metallic pathways.** Metal trays, conduits, and ducts that are bonded end to end provide a return path and extra screening.
- **Plan outdoor and inter-building runs separately.** Fibre is generally preferred between buildings because it removes ground potential difference and lightning-induced surge paths. The PROFINET Assembling Guideline (version 2.12, September 2022) has dedicated sections on routing cables, routing outside buildings, and mechanical protection. [profibus](https://se.profibus.com/fileadmin/media/downloadsection/installation_guide/PROFINET_Assembling_8072_V212_Sept22.pdf)

#### Crossings, Parallel Runs, and Layering

- Cross power and data at 90°, with a metal divider or barrier at the crossing if the cables touch.
- Limit the length of unavoidable parallel runs.
- In stacked trays, tray order matters: the tiered scheme above places power in the highest tray and communications in the lowest, so that heavy and hot circuits do not sit above sensitive ones.

#### Inside Control Cabinets

- Divide the cabinet into a "noisy" zone (drives, contactors, power supplies) and a "quiet" zone (controllers, I/O, switches).
- Use separate ducts for power, control, and data; cross at 90°.
- Keep cables flat against the earthed mounting plate.
- Terminate shields with 360° clamps at a shield bonding bar close to the cable entry; avoid long "pigtail" shield tails.
- Enter shielded cables through EMC-rated glands or entry plates where the cabinet shielding must be preserved.

#### Supports, Ties, and Fill

- Support horizontal runs at regular intervals and avoid unsupported spans that sag.
- Do not over-tighten cable ties. Crushing the cable deforms the pair geometry and degrades return loss; prefer hook-and-loop straps in finished bundles.
- Leave a service loop that respects the bend radius at each end.
- Respect tray weight ratings and conduit fill limits.

**Worked Example 3: Conduit fill.** A conduit has an inner diameter of 35 mm and a planning fill limit of 40 %. [Unverified] A 40 % limit is widely used for conduits with more than two cables, but the governing code and edition decide.

- Conduit area: $\pi \times 17.5^2 \approx 962\ \text{mm}^2$
- Usable area at 40 %: $0.40 \times 962 \approx 385\ \text{mm}^2$
- Cable (OD 7 mm) area: $\pi \times 3.5^2 \approx 38.5\ \text{mm}^2$
- Maximum cable count: $385 / 38.5 \approx 10$

**Output:** about 10 cables. Round cables pack less efficiently than the area calculation suggests, so treat 10 as an upper bound.

#### Pull Tension

Pulling a cable too hard stretches pairs and changes their geometry. [Unverified] For four-pair balanced twisted-pair cable, the commonly cited installation limit is 110 N (about 25 lbf) per cable. Fibre and industrial cables have their own rated pulling tension; read the datasheet and use a tension-limiting pulling aid for long pulls.

---

### Shield Termination and Bonding Interaction

Segregation and shielding work together, and a poorly terminated shield can *add* noise.

- A shield bonded at both ends at high frequency, with 360° contact to a conductive housing, diverts coupled noise efficiently.
- If the two ends sit at different potentials, a circulating current flows in the shield (a ground loop). The remedy is an **equipotential bonding conductor** laid alongside the data cable, so the bonding path has a much lower impedance than the shield. One guideline states that the bonding impedance should be about 10 % of the shield impedance when shielded signal cables are earthed at both ends. [revolutionpi](https://revolutionpi.com/en/?p=504)
- Analog low-frequency signals are sometimes shielded at one end only; follow the sensor or controller manufacturer's guidance.
- Fibre needs no shield, but armoured or metal-strength-member cable must still be bonded and protected for lightning exposure.

---

### Bend Radius

#### Why Bending Matters

| Medium | Damage mechanism | Symptom |
| --- | --- | --- |
| **Balanced copper** | Tight bends distort the pair twist and spacing, causing impedance ripple. Return loss tends to lose margin first, and then NEXT and PS-ANEXT follow. | Certification failures, CRC errors at high speed |
| **Screened cable** | Braid and foil can crack or open at tight bends, and flex fatigue breaks strands | Reduced shielding, intermittent faults |
| **Optical fibre** | Macrobending lets light leak from the core, raising attenuation. Microbends and mechanical stress can fracture the glass over time. | Rising insertion loss, falling RX power, eventual break |
| **All cables** | Jacket stress and conductor fatigue | Cracks, short circuits, open conductors [ampcom](https://www.ampcom.com/blogs/industry-insights/bend-radius-vs-return-loss) |

#### The Rule

$$R_{min} = k \times d$$

where $R_{min}$ is the minimum bend radius, $d$ is the cable's outer diameter, and $k$ is a multiplier from the standard or the cable's datasheet. The multiplier depends on the cable type and whether the cable is installed (static) or being pulled or flexed (dynamic).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img" aria-labelledby="bendtitle">
<title id="bendtitle">Minimum bend radius geometry (svg_diagram)</title>
<rect width="900" height="360" fill="#ffffff" />
<text x="450" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Minimum Bend Radius Geometry (svg_diagram)</text>
<path d="M 100 70 L 100 190 A 100 100 0 0 0 200 290 L 360 290" fill="none" stroke="#1e3a8a" stroke-width="16" stroke-linecap="round" />
<circle cx="200" cy="190" r="5" fill="#991b1b" />
<line x1="200" y1="190" x2="100" y2="190" stroke="#991b1b" stroke-width="2" stroke-dasharray="5 4" />
<text x="150" y="182" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#991b1b">R</text>
<text x="215" y="150" font-family="Arial, sans-serif" font-size="12" fill="#111111">Bend centre</text>
<text x="60" y="130" font-family="Arial, sans-serif" font-size="12" text-anchor="end" fill="#111111">Cable OD = d</text>

<text x="470" y="110" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="`#111111`">R (minimum) = k x d</text>

<text x="470" y="145" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">Unscreened 4-pair copper: k about 4</text>

<text x="470" y="170" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">Screened copper (typical): k about 8</text>

<text x="470" y="195" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">Multi-pair copper: k about 10</text>

<text x="470" y="220" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">Fibre cable, installed: k about 10</text>

<text x="470" y="245" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">Fibre cable under pulling tension: k about 20</text>

<text x="470" y="285" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Always prefer the cable datasheet over generic multipliers.</text>

</svg>

#### Reference Multipliers

| Cable type | Installed (static) | During pulling or under tension | Notes |
| --- | --- | --- | --- |
| Unscreened 4-pair balanced copper (Cat 5e/6) | 4 × OD | 4 × OD in one commonly cited summary | A commonly cited table gives 4× OD for UTP, 8× for shielded Cat 6A, 10× for multi-pair telephone cable, and 10× installed / 20× pulling for fibre. |
| Shielded balanced copper (F/UTP, S/FTP) | About 8 × OD | About 8 × OD | One practical guide recommends at least 8× OD as a safe rule for most shielded runs. Some manufacturers specify other values; use the datasheet. |
| Multi-pair copper | 10 × OD | 10 × OD |  |
| Older ISO draft for balanced cable | 4 × (horizontal), 6 × (riser) | 8 × | An earlier ISO draft listed 8× OD when pulling, 6× installed for riser cable, and 4× for horizontal runs. |
| Optical fibre cable | 10 × OD | 20 × OD | The common recommendation is 20× OD under tension during pulling and 10× OD for long-term installed radius. |
| Bend-insensitive fibre cable | 10 × OD | Some rated 15 × OD | Some bend-insensitive fibre cables handle 15× OD under tension, but larger radii are recommended in cold environments where cable stiffens. |
| Fibre installation cable (EN 50174-2 rule) | At least 50 mm or 10 × OD, whichever is greater |  | DIN EN 50174-2 sets the smallest bending radius for fibre installation cables at 50 mm or ten times the diameter, whichever is larger. |
| Industrial flexible / drag-chain cable | Datasheet-defined | Datasheet-defined | [Unverified] Typically larger multipliers than fixed installation; see below. [minimum bend radius +5](https://www.comms-express.com/infozone/glossary/minimum-bend-radius/) |

**Conflicting sources.** Even for PROFINET, published guidance disagrees. One guide gives 10× OD for fixed and 15× OD for moving cable, while another gives about 4× OD for fixed installations and 8× OD for flexible applications. The correct value is the one on the datasheet of the specific cable, which depends on construction, jacket, and the rating class (fixed, occasionally flexed, or continuously moving). [l-com](https://www.l-com.com/resources/blog/complete-guide-to-profinet-cables)[l-com](https://www.l-com.com/resources/blog/best-practices-for-installing-profinet-cables)

#### Worked Example 4: Bend Radius Numbers

| Cable | OD | Multiplier | Minimum radius | Minimum bend diameter |
| --- | --- | --- | --- | --- |
| Unscreened Cat 6 | 6.0 mm | 4 | 24 mm | 48 mm |
| Screened Cat 6A S/FTP | 8.0 mm | 8 | 64 mm | 128 mm |
| Fibre installation cable | 13 mm | 10 (installed) | 130 mm | 260 mm |
| Same fibre cable while pulling | 13 mm | 20 | 260 mm | 520 mm |
| Duplex fibre patch cord | 3.0 mm | 10 | 30 mm (EN 50174-2 floor of 50 mm applies to installation cable) | 60 mm |

**Output:** the 13 mm fibre example gives 260 mm radius under tension, which matches the worked example in the Fiber Optic Association's bend-radius guidance. The practical lesson is that a drum, sheave, or corner fitting used during pulling must be large enough for the *pulling* radius, not just the installed one.

#### Dynamic and Drag-Chain Installations

- Use cables rated for the movement type (continuous flexing, torsion, or occasional movement). A fixed-installation cable placed in a drag chain fails early.
- Keep the chain's bend radius at or above the cable's dynamic radius, and separate cables with dividers or carrier bars so they do not twist around each other.
- Provide strain relief at the fixed ends and let the cable move freely inside the chain.
- Do not mix cable types with very different stiffness in one chain section without dividers.

#### Practical Rules

- Use sweeping bends rather than the minimum radius whenever space allows. A gradual bend reduces jacket tension and helps signal integrity. [comms-express](https://www.comms-express.com/infozone/?p=3556)
- Use waterfall and radius drop-out fittings at tray edges, so cables do not fold over a sharp corner.
- Do not bend a cable immediately at a connector or gland; allow a short straight lead-out, or use a right-angle connector designed for the purpose.
- Inspect for kinks and flattened spots. Sharp or compressed sections often indicate the damage that testing later finds as a return-loss or attenuation failure.
- Increase the radius at low temperatures, where jackets stiffen.

**Checkpoint 3.** A 7.5 mm screened Cat 6A cable has k = 8. What is the minimum installed bend radius and what is the minimum bend *diameter*? *(Answer: $R = 8 \times 7.5 = 60$ mm; the diameter is 120 mm.)*

---

### Standards and References

| Area | Document |
| --- | --- |
| Installation of industrial networks | IEC 61918 (fourth edition with amendments in 2022 and 2024), which references ISO/IEC 11801-3 for industrial premises cabling |
| Fieldbus-specific installation rules | IEC 61784-5 series installation profiles (for example the PROFINET profile, IEC 61784-5-3) |
| Cabling installation planning and practice | EN 50174-1 / -2 / -3; ISO/IEC 14763-2 [Unverified: confirm current editions] |
| EMC installation | IEC 61000-5-2 (earthing and cabling) |
| Machine wiring | IEC 60204-1, NFPA 79; NFPA 79 does not specify numeric tray-to-tray distances and refers to good engineering practice, a gap that IEEE 518 fills numerically |
| Pathways and spaces | ANSI/TIA-569; ANSI/NECA/BICSI 568; BS 6701 |
| Grounding and bonding | ANSI/TIA-607 |
| Industrial telecom infrastructure | TIA-1005; ISO/IEC 11801-3 (MICE classification) |
| Vendor installation guides | PROFINET Assembling Guideline (Order No. 8.072); PROFIBUS installation guideline [IEC 61918:2018+AMD1:2022+AMD2:2024 CSV +2](https://webstore.iec.ch/publication/93274) |

---

### Planning Workflow

```mermaid
flowchart TD
    A["Inventory cables and classify by emission and susceptibility"] --> B["Map areas and assign MICE levels"]
    B --> C["Select cable construction: shielding, jacket, fixed or flexible rating"]
    C --> D["Assign pathways: separate trays, dividers or conduits"]
    D --> E["Set clearances and make crossings at 90 degrees"]
    E --> F["Check bend radii, fill, pull tension and support spacing"]
    F --> G["Plan shield termination and equipotential bonding"]
    G --> H["Install and inspect against checklist"]
    H --> I["Test: certification, fibre loss, bonding resistance, error counters"]
    I --> J{"Pass?"}
    J -->|"No"| K["Locate fault: bends, separation or grounding"]
    K --> D
    J -->|"Yes"| L["Document as-built routes and record baseline"]
```

---

### Inspection, Testing, and Troubleshooting

#### Inspection Checklist

1. Separation and dividers match the drawing; crossings are at 90°.
2. No visible kinks, flattened sections, or tight ties.
3. Bend radius respected at corners, tray edges, glands, and connectors.
4. Shields terminated with 360° contact and bonded to the correct earth point.
5. Bonding conductors present and continuous where specified.
6. Penetrations through fire barriers sealed; jackets suit the area.
7. Labels and as-built drawings are current.

#### Tests

| Test | What it detects |
| --- | --- |
| Copper certification (permanent link or channel) | Return loss, NEXT, insertion loss, wire map; reveals bend or crush damage |
| Fibre insertion loss / OTDR | Macrobend and microbend loss, damaged sections |
| Shield continuity and bonding resistance | Open shields, poor bonds |
| Network error counters (CRC, frame errors) trended against machine events | Noise coupling that only appears under load |
| Spot EMC survey (current clamp, near-field probe) [Unverified: practice varies] | Common-mode currents on shields and cables |

#### Troubleshooting Table

| Symptom | Likely routing cause | Action |
| --- | --- | --- |
| Errors only when a drive or motor ramps | Parallel run with motor cable, unshielded motor cable, poor shield bond | Increase separation, add a steel divider, use screened motor cable, check bonds |
| Link passes at 100 Mb/s but fails at 1 Gb/s | Tight bend or crushed cable raising return loss or NEXT | Re-route with larger radius, replace damaged section |
| Rising fibre loss after a cabinet door or rack change | New tight bend or pinch | Inspect the route, restore the radius |
| Intermittent faults in a drag chain after months | Wrong cable class, radius too small, twisting | Replace with flex-rated cable, match chain radius, add dividers |
| Hum or offset on analog signals | Ground loop through both-end shield or shared pathway with power | Add bonding conductor, separate pathways, check shield strategy |
| Errors correlated with welding or switching | Insufficient segregation or fibre not used in a harsh zone | Add distance or barrier; consider fibre |

---

### Common Pitfalls

- Applying the building-cabling "last 15 m" relaxation inside an industrial area.
- Using a minimum table value (for example 5 mm) as a target rather than a floor, then adding no margin.
- Mixing power and data in one tray without a metal divider, trusting only the shield.
- Leaving shields pigtailed or grounded at only one end without understanding the consequence.
- Using cable ties as clamps, crushing the cable.
- Forgetting that the pulling bend radius is larger than the installed bend radius.
- Using fixed-installation cable in a drag chain or robot.
- Choosing bend radii from generic web tables rather than the cable datasheet.
- Bending sharply at the connector or gland.
- Skipping post-installation testing and trending, so damage is found only after an outage.

---

### Checkpoint Questions

1. List three ways to reduce coupling between a motor cable and a data cable without changing the cable types. *(Answer: increase distance, add a metal divider or separate trays, and cross at 90° while limiting parallel length.)*
2. Why is the pulling bend radius for fibre larger than the installed radius? *(Answer: tension adds mechanical stress to the glass and cable; 20× OD under tension versus 10× OD installed.)*
3. A designer takes 5 mm separation from a table for screened IT beside unscreened power and a steel divider. What should be checked before relying on it? *(Answer: the edition, the screening of the power cable, the actual EMC environment such as VFD output, and the project or vendor requirement, which may demand a larger clearance such as 200 mm.)*
4. Which cable rating must a drag-chain cable have that a fixed cable does not? *(Answer: a continuous-flex (dynamic) rating with a datasheet bend radius and cycle life.)*

---

**Key Points**

- Classify cables by emission and susceptibility, then control coupling with distance, dividers, shielding, crossing at 90°, and fibre.
- Separation tables are edition- and assumption-dependent; treat them as minimums and apply the larger requirement when sources conflict.
- Shield termination and equipotential bonding are part of segregation, not a separate topic.
- The minimum bend radius is a multiple of the cable's outer diameter: about 4× for unscreened copper, about 8× for screened copper, 10× installed and 20× under tension for fibre, always subject to the datasheet.
- Bend damage shows up first as return loss (copper) or attenuation (fibre), and is found with certification and loss testing.

**Conclusion**

Reliable industrial cabling is a combination of electrical and mechanical discipline. Route each cable according to what it emits and what it can tolerate, use physical separation and metal barriers first and shielding as a complement, bond shields so that noise currents have a low-impedance path, and respect bend radii during both pulling and the cable's installed life. Document the route, test the result, and trend error counters so that routing faults are caught before they become outages.

**Related Topics**

- Shielding, grounding, and equipotential bonding in industrial networks
- EMC fundamentals (IEC 61000 series) for industrial installations
- Industrial Ethernet cable construction (conductor class, shielding types, jacket materials)
- Drag-chain and robot cabling
- Fibre-optic installation: cleaning, testing, and OTDR interpretation
- Cabinet design and EMC glands
- Hazardous-area and surge protection for field cabling
- Cable administration and labelling (ANSI/TIA-606 family)