## PROFINET Cable Types A, B, and C

### Overview

PROFINET IO is an Industrial Ethernet protocol (part of IEC 61784 Communication Profile Family 3) that runs real-time traffic over IEEE 802.3 Ethernet. Its standard copper physical layer is 100BASE-TX: 100 Mbit/s, full duplex, two twisted pairs (4-wire), MLT-3 line coding at 125 MBd, so cabling must be characterized to at least 100 MHz.

PROFINET classifies copper cable into **three types by mechanical duty**:

- **Type A:** fixed installation. The cable does not move after it is installed.
- **Type B:** flexible installation. The cable sees occasional movement or vibration.
- **Type C:** special applications. This covers continuous movement (drag chain), torsion, robot dress packs, and other demanding duties.

All three types share the same electrical baseline (100 Ω balanced cable, shielded, at least Category 5 performance). The difference is mechanical construction: conductor stranding, core geometry, insulation, shield design, and jacket material. Mechanical class is independent of the **electrical category** (Cat5e, Cat6A, and so on), which rates transmission performance across a frequency range. A cable can meet a high category and still be unsuitable for movement, and the reverse also holds.

Choosing the wrong type is a common cause of intermittent PROFINET faults, such as CRC/FCS errors, link flaps, and dropped IO connections, that appear only at certain machine positions.

### Standards and Guideline Basis

| Document | Role |
| --- | --- |
| IEC 61784-5-3 | Installation profile for CPF 3 (PROFINET). Defines cable types A, B, and C and link requirements |
| PI guideline "PROFINET Cabling and Interconnection Technology" (Order No. 2.252) | Cable types, connectors, link length rules, shield handling |
| PI guideline "PROFINET Installation Guideline for Cabling and Assembly" (Order No. 8.072) | Installation practice and field assembly |
| IEC 61918 | Installation of communication networks in industrial premises |
| ISO/IEC 11801 and EN 50173 | Generic cabling. Class D (Cat5) is the baseline performance reference |
| IEC 61156 series | Symmetrical pair/quad cables for digital communications |
| IEC 60228 | Conductor classes (1 solid, 2 stranded, 5 flexible, 6 extra-flexible) |
| IEEE 802.3 Clause 25 | 100BASE-TX physical layer |
| IEC 61076-2-101, IEC 61076-3-117, IEC 60603-7 | M12 D-coded, push-pull RJ45, and RJ45 connector families |
| IEC 61935-1 | Field testing of generic cabling |
| IEC 60332, IEC 60754, IEC 61034 | Flame propagation, halogen content, and smoke density tests |

Revision numbers and exact limits change between editions, so verify them against the current documents. The A/B/C scheme describes **mechanical class**. It is not a harmonized cycle-life test. Drag chain, torsion, and robot ratings come from manufacturer tests.

### Common Electrical and Construction Baseline

| Parameter | Typical PROFINET Copper Requirement |
| --- | --- |
| Signaling | 100BASE-TX, 100 Mbit/s full duplex, two pairs (4-wire) |
| Nominal impedance | 100 Ω balanced |
| Minimum performance | Category 5 / Class D (to 100 MHz) |
| Core layout | Two twisted pairs or one star quad |
| Conductor colors | Yellow (TD+), orange (TD-), white (RD+), blue (RD-) |
| Screening | Overall screen, typically foil plus tinned-copper braid |
| Jacket color | Green (commonly RAL 6018) by convention |
| Maximum link length | 100 m between two active components |
| Connections per link | Limited number of mated connector pairs (commonly four) |

A **star quad** is four conductors twisted together in a star formation, with diagonal conductors forming the two pairs. Its symmetric cross-section gives good crosstalk performance and helps the cable keep its shape under bending.

The green jacket is a visual convention. It does not prove that a cable meets Type A, B, or C requirements, so check the datasheet.

### Cross-Section Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 420" width="960" height="420" font-family="Arial, Helvetica, sans-serif" role="img" aria-label="PROFINET cable Types A, B, and C cross-sections (svg_diagram)">
<title>PROFINET Cable Types A, B, and C Cross-Sections (svg_diagram)</title>
<rect width="960" height="420" fill="#ffffff" />
<text x="480" y="32" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">PROFINET Cable Types A, B, and C Cross-Sections (svg_diagram)</text>
<g transform="translate(160,150) scale(1.5)"><g><g>
<circle r="60" fill="#2f855a" stroke="#1c4532" stroke-width="1.2" />
<circle r="52" fill="#e2e8f0" />
<circle r="51" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="3 2" />
<circle r="48" fill="#eef2f7" stroke="#d4a017" stroke-width="1.5" />
<circle cx="-17" cy="-17" r="15" fill="#f2c230" stroke="#444444" stroke-width="0.8" />
<circle cx="17" cy="17" r="15" fill="#ed8936" stroke="#444444" stroke-width="0.8" />
<circle cx="17" cy="-17" r="15" fill="#ffffff" stroke="#444444" stroke-width="0.8" />
<circle cx="-17" cy="17" r="15" fill="#3182ce" stroke="#444444" stroke-width="0.8" />
</g>
</g><g transform="translate(-17 -17)"><g><circle r="9" fill="#c77d3a" stroke="#5a3210" stroke-width="0.6" /></g>
</g><g transform="translate(17 17)"><g><circle r="9" fill="#c77d3a" stroke="#5a3210" stroke-width="0.6" /></g>
</g><g transform="translate(17 -17)"><g><circle r="9" fill="#c77d3a" stroke="#5a3210" stroke-width="0.6" /></g>
</g><g transform="translate(-17 17)"><g><circle r="9" fill="#c77d3a" stroke="#5a3210" stroke-width="0.6" /></g>
</g></g>
<g transform="translate(480,150) scale(1.5)"><g><g>
<circle r="60" fill="#2f855a" stroke="#1c4532" stroke-width="1.2" />
<circle r="52" fill="#e2e8f0" />
<circle r="51" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="3 2" />
<circle r="48" fill="#eef2f7" stroke="#d4a017" stroke-width="1.5" />
<circle cx="-17" cy="-17" r="15" fill="#f2c230" stroke="#444444" stroke-width="0.8" />
<circle cx="17" cy="17" r="15" fill="#ed8936" stroke="#444444" stroke-width="0.8" />
<circle cx="17" cy="-17" r="15" fill="#ffffff" stroke="#444444" stroke-width="0.8" />
<circle cx="-17" cy="17" r="15" fill="#3182ce" stroke="#444444" stroke-width="0.8" />
</g>
</g><g transform="translate(-17 -17)"><g fill="#c77d3a" stroke="#5a3210" stroke-width="0.4"><circle cx="0" cy="0" r="3" /><circle cx="6" cy="0" r="3" /><circle cx="3" cy="5.2" r="3" /><circle cx="-3" cy="5.2" r="3" /><circle cx="-6" cy="0" r="3" /><circle cx="-3" cy="-5.2" r="3" /><circle cx="3" cy="-5.2" r="3" /></g>
</g><g transform="translate(17 17)"><g fill="#c77d3a" stroke="#5a3210" stroke-width="0.4"><circle cx="0" cy="0" r="3" /><circle cx="6" cy="0" r="3" /><circle cx="3" cy="5.2" r="3" /><circle cx="-3" cy="5.2" r="3" /><circle cx="-6" cy="0" r="3" /><circle cx="-3" cy="-5.2" r="3" /><circle cx="3" cy="-5.2" r="3" /></g>
</g><g transform="translate(17 -17)"><g fill="#c77d3a" stroke="#5a3210" stroke-width="0.4"><circle cx="0" cy="0" r="3" /><circle cx="6" cy="0" r="3" /><circle cx="3" cy="5.2" r="3" /><circle cx="-3" cy="5.2" r="3" /><circle cx="-6" cy="0" r="3" /><circle cx="-3" cy="-5.2" r="3" /><circle cx="3" cy="-5.2" r="3" /></g>
</g><g transform="translate(-17 17)"><g fill="#c77d3a" stroke="#5a3210" stroke-width="0.4"><circle cx="0" cy="0" r="3" /><circle cx="6" cy="0" r="3" /><circle cx="3" cy="5.2" r="3" /><circle cx="-3" cy="5.2" r="3" /><circle cx="-6" cy="0" r="3" /><circle cx="-3" cy="-5.2" r="3" /><circle cx="3" cy="-5.2" r="3" /></g>
</g></g>
<g transform="translate(800,150) scale(1.5)"><g><g>
<circle r="60" fill="#2f855a" stroke="#1c4532" stroke-width="1.2" />
<circle r="52" fill="#e2e8f0" />
<circle r="51" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="3 2" />
<circle r="48" fill="#eef2f7" stroke="#d4a017" stroke-width="1.5" />
<circle cx="-17" cy="-17" r="15" fill="#f2c230" stroke="#444444" stroke-width="0.8" />
<circle cx="17" cy="17" r="15" fill="#ed8936" stroke="#444444" stroke-width="0.8" />
<circle cx="17" cy="-17" r="15" fill="#ffffff" stroke="#444444" stroke-width="0.8" />
<circle cx="-17" cy="17" r="15" fill="#3182ce" stroke="#444444" stroke-width="0.8" />
</g>
</g><g transform="translate(-17 -17)"><g fill="#c77d3a" stroke="#5a3210" stroke-width="0.3"><circle cx="0" cy="0" r="1.8" /><circle cx="3.6" cy="0" r="1.8" /><circle cx="1.8" cy="3.1" r="1.8" /><circle cx="-1.8" cy="3.1" r="1.8" /><circle cx="-3.6" cy="0" r="1.8" /><circle cx="-1.8" cy="-3.1" r="1.8" /><circle cx="1.8" cy="-3.1" r="1.8" /><circle cx="7.2" cy="0" r="1.8" /><circle cx="6.2" cy="3.6" r="1.8" /><circle cx="3.6" cy="6.2" r="1.8" /><circle cx="0" cy="7.2" r="1.8" /><circle cx="-3.6" cy="6.2" r="1.8" /><circle cx="-6.2" cy="3.6" r="1.8" /><circle cx="-7.2" cy="0" r="1.8" /><circle cx="-6.2" cy="-3.6" r="1.8" /><circle cx="-3.6" cy="-6.2" r="1.8" /><circle cx="0" cy="-7.2" r="1.8" /><circle cx="3.6" cy="-6.2" r="1.8" /><circle cx="6.2" cy="-3.6" r="1.8" /></g>
</g><g transform="translate(17 17)"><g fill="#c77d3a" stroke="#5a3210" stroke-width="0.3"><circle cx="0" cy="0" r="1.8" /><circle cx="3.6" cy="0" r="1.8" /><circle cx="1.8" cy="3.1" r="1.8" /><circle cx="-1.8" cy="3.1" r="1.8" /><circle cx="-3.6" cy="0" r="1.8" /><circle cx="-1.8" cy="-3.1" r="1.8" /><circle cx="1.8" cy="-3.1" r="1.8" /><circle cx="7.2" cy="0" r="1.8" /><circle cx="6.2" cy="3.6" r="1.8" /><circle cx="3.6" cy="6.2" r="1.8" /><circle cx="0" cy="7.2" r="1.8" /><circle cx="-3.6" cy="6.2" r="1.8" /><circle cx="-6.2" cy="3.6" r="1.8" /><circle cx="-7.2" cy="0" r="1.8" /><circle cx="-6.2" cy="-3.6" r="1.8" /><circle cx="-3.6" cy="-6.2" r="1.8" /><circle cx="0" cy="-7.2" r="1.8" /><circle cx="3.6" cy="-6.2" r="1.8" /><circle cx="6.2" cy="-3.6" r="1.8" /></g>
</g><g transform="translate(17 -17)"><g fill="#c77d3a" stroke="#5a3210" stroke-width="0.3"><circle cx="0" cy="0" r="1.8" /><circle cx="3.6" cy="0" r="1.8" /><circle cx="1.8" cy="3.1" r="1.8" /><circle cx="-1.8" cy="3.1" r="1.8" /><circle cx="-3.6" cy="0" r="1.8" /><circle cx="-1.8" cy="-3.1" r="1.8" /><circle cx="1.8" cy="-3.1" r="1.8" /><circle cx="7.2" cy="0" r="1.8" /><circle cx="6.2" cy="3.6" r="1.8" /><circle cx="3.6" cy="6.2" r="1.8" /><circle cx="0" cy="7.2" r="1.8" /><circle cx="-3.6" cy="6.2" r="1.8" /><circle cx="-6.2" cy="3.6" r="1.8" /><circle cx="-7.2" cy="0" r="1.8" /><circle cx="-6.2" cy="-3.6" r="1.8" /><circle cx="-3.6" cy="-6.2" r="1.8" /><circle cx="0" cy="-7.2" r="1.8" /><circle cx="3.6" cy="-6.2" r="1.8" /><circle cx="6.2" cy="-3.6" r="1.8" /></g>
</g><g transform="translate(-17 17)"><g fill="#c77d3a" stroke="#5a3210" stroke-width="0.3"><circle cx="0" cy="0" r="1.8" /><circle cx="3.6" cy="0" r="1.8" /><circle cx="1.8" cy="3.1" r="1.8" /><circle cx="-1.8" cy="3.1" r="1.8" /><circle cx="-3.6" cy="0" r="1.8" /><circle cx="-1.8" cy="-3.1" r="1.8" /><circle cx="1.8" cy="-3.1" r="1.8" /><circle cx="7.2" cy="0" r="1.8" /><circle cx="6.2" cy="3.6" r="1.8" /><circle cx="3.6" cy="6.2" r="1.8" /><circle cx="0" cy="7.2" r="1.8" /><circle cx="-3.6" cy="6.2" r="1.8" /><circle cx="-6.2" cy="3.6" r="1.8" /><circle cx="-7.2" cy="0" r="1.8" /><circle cx="-6.2" cy="-3.6" r="1.8" /><circle cx="-3.6" cy="-6.2" r="1.8" /><circle cx="0" cy="-7.2" r="1.8" /><circle cx="3.6" cy="-6.2" r="1.8" /><circle cx="6.2" cy="-3.6" r="1.8" /></g>
</g></g>
<text x="160" y="268" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Type A</text>
<text x="160" y="288" text-anchor="middle" font-size="12" fill="#333333">Fixed installation</text>
<text x="160" y="306" text-anchor="middle" font-size="12" fill="#333333">Solid conductor, AWG 22/1</text>
<text x="160" y="324" text-anchor="middle" font-size="12" fill="#333333">No movement after installation</text>
<text x="160" y="342" text-anchor="middle" font-size="12" fill="#333333">Typical jacket: PVC, LSZH, PE</text>
<text x="480" y="268" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Type B</text>
<text x="480" y="288" text-anchor="middle" font-size="12" fill="#333333">Flexible installation</text>
<text x="480" y="306" text-anchor="middle" font-size="12" fill="#333333">Stranded conductor, AWG 22/7</text>
<text x="480" y="324" text-anchor="middle" font-size="12" fill="#333333">Occasional movement or vibration</text>
<text x="480" y="342" text-anchor="middle" font-size="12" fill="#333333">Typical jacket: PVC, PUR, TPE</text>
<text x="800" y="268" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Type C</text>
<text x="800" y="288" text-anchor="middle" font-size="12" fill="#333333">Special applications</text>
<text x="800" y="306" text-anchor="middle" font-size="12" fill="#333333">Fine-stranded, e.g. AWG 22/19 or finer</text>
<text x="800" y="324" text-anchor="middle" font-size="12" fill="#333333">Drag chain, torsion, robot</text>
<text x="800" y="342" text-anchor="middle" font-size="12" fill="#333333">Typical jacket: PUR, TPE</text>
<circle cx="120" cy="372" r="6" fill="#f2c230" stroke="#444444" />
<text x="132" y="376" font-size="12" fill="#111111">TD+ (YE)</text>
<circle cx="225" cy="372" r="6" fill="#ed8936" stroke="#444444" />
<text x="237" y="376" font-size="12" fill="#111111">TD- (OG)</text>
<circle cx="330" cy="372" r="6" fill="#ffffff" stroke="#444444" />
<text x="342" y="376" font-size="12" fill="#111111">RD+ (WH)</text>
<circle cx="435" cy="372" r="6" fill="#3182ce" stroke="#444444" />
<text x="447" y="376" font-size="12" fill="#111111">RD- (BU)</text>
<line x1="545" y1="372" x2="575" y2="372" stroke="#d4a017" stroke-width="3" />
<text x="583" y="376" font-size="12" fill="#111111">Foil screen</text>
<line x1="680" y1="372" x2="710" y2="372" stroke="#555555" stroke-width="3" stroke-dasharray="3 2" />
<text x="718" y="376" font-size="12" fill="#111111">Braid screen</text>
<rect x="810" y="366" width="24" height="12" fill="#2f855a" />
<text x="842" y="376" font-size="12" fill="#111111">Jacket</text>
<text x="480" y="404" text-anchor="middle" font-size="12" fill="#333333">Typical, vendor-specific constructions. Strand counts are illustrative. Confirm on the datasheet.</text>
</svg>

### Type Comparison

| Property | Type A | Type B | Type C |
| --- | --- | --- | --- |
| Duty | Fixed, no movement after installation | Flexible, occasional movement or vibration | Special: continuous movement, torsion, robot |
| Conductor | Solid, AWG 22/1 | Stranded, AWG 22/7 | Finer stranding, e.g. AWG 22/19 or finer [Inference: manufacturer-specific] |
| Strand diameter (AWG 22) | 0.644 mm (solid) | About 0.24-0.25 mm | About 0.15 mm or finer |
| Typical termination | Insulation displacement (IDC) | Stranded-wire-rated IDC or crimp | Crimp or screw contacts for fine strands |
| Shield | Foil, braid, or both | Foil plus braid | Braid or spiral shield, foil avoided in continuous motion |
| Typical jacket | PVC, LSZH, PE | PVC, PUR, TPE | PUR, TPE |
| Attenuation | Lowest | Moderately higher | Highest of the three |
| Typical bend radius (× D) | About 4-8 (installation only) | About 7.5-10 when moved | About 7.5-15 dynamic, torsion/robot vendor-specific |
| Typical use | Cable trays, ducts, cabinets, conduits | Doors, hinged panels, portable stations, vibrating machines | Gantries, linear axes, turntables, robot arms |
| Relative cost | Lowest | Medium | Highest |

Bend radii and similar numbers are typical, vendor-specific values [Inference]. Confirm them on the manufacturer datasheet.

### Type A: Fixed Installation

**Definition.** Type A is for permanent installation. The cable is bent only during installation and never again in service.

**Construction**

- **Conductors:** solid copper, AWG 22/1 (0.644 mm, 0.326 mm²). Solid conductors have the lowest attenuation, the most stable pair geometry, and the best fit with IDC termination.
- **Core:** two twisted pairs or a star quad, usually with foam-skin or solid polyethylene insulation for tight impedance control.
- **Shield:** an overall aluminium-polyester foil with a tinned-copper braid, or either of the two, depending on the design.
- **Jacket:** PVC for control cabinets and general indoor use, LSZH where smoke and halogen limits apply, and PE for outdoor, UV, and moisture exposure.

**Common variants**

| Variant | Purpose |
| --- | --- |
| Standard PVC | Cabinets, trays, conduits |
| LSZH (low smoke, zero halogen) | Public buildings, tunnels, transport, enclosed areas |
| PE outdoor / direct burial | UV and moisture exposure, underground ducts |
| Armored (steel wire braid or tape) | Rodent and crush protection, mechanically exposed routes |
| Marine or offshore | Specific type approvals, oil and flame resistance |

**Limits**

- Solid copper work-hardens and cracks under repeated bending, often with no visible sign. A Type A cable on a door hinge or a swing arm will eventually fail.
- Installation bends must respect the minimum radius. Crushing, tight cable ties, and kinks change pair geometry and degrade return loss.

### Type B: Flexible Installation

**Definition.** Type B is for cables that move occasionally or experience vibration. Examples are a service loop that is repositioned, a cabinet door opened a few times per shift, a portable control panel, or a machine that is reconfigured from time to time.

**Construction**

- **Conductors:** stranded copper, AWG 22/7 (seven strands of roughly 0.25 mm). This construction is more tolerant of bending than solid copper but coarser than fine-stranded flexible conductors.
- **Core:** twisted pairs or star quad with a moderate lay length, insulated with PE, PP, or foam-skin variants.
- **Shield:** foil plus braid is common, with a braid angle and coverage chosen for moderate flexing.
- **Jacket:** PVC (economical), PUR (abrasion and oil resistance), or TPE (wider temperature range).

**Conductor class note.** The AWG 22/7 stranding of Type B does not map one-to-one onto IEC 60228 conductor classes. Seven strands of about 0.25 mm are coarser than the strand limits associated with class 5 flexible conductors [Inference: verify the class designation with the manufacturer]. Treat the PROFINET type as the governing mechanical statement, not a class number.

**Limits**

- Type B is not a drag chain cable, even when it looks similar. It is built for a limited number of flex events, and its rated cycle count is not equivalent to Type C.
- Daily, high-rate, or guided motion requires Type C.

### Type C: Special Applications

**Definition.** Type C covers demanding mechanical duties and special environments where Type A and B are inadequate. The PROFINET guideline defines it as a catch-all for special applications, and the actual limits are stated by the cable manufacturer's datasheet and test program.

**Typical Type C subclasses (manufacturer terminology)**

| Subclass | Motion | Key Construction Features |
| --- | --- | --- |
| Drag chain (trailing, continuous flex) | Linear bending in one plane inside an energy chain | Fine-stranded conductors, sliding layers, braided or spiral shield, PUR or TPE jacket |
| Torsion | Twisting about the cable axis | Long lay length, low-friction core wrap, anti-torsion braid lay, TPE or PUR jacket |
| Robot | Combined bending and torsion in three dimensions | Superset of drag chain and torsion designs, abrasion and spatter resistant jacket |
| Harsh environment | Fixed or moving, with chemicals, oils, or temperature extremes | Special jacket materials, such as polyether PUR or TPE |

**Construction features**

- **Conductors:** finer stranding than Type B, for example AWG 22/19 or finer [Inference: manufacturer-specific]. Many thin wires cut the bending strain per wire.
- **Core design:** elements are laid with lay lengths and wraps that let conductors and pairs slide against each other instead of locking in place. Some designs add a central tension member such as aramid.
- **Insulation:** PP, TPE, or foam-skin materials that stay elastic and low in friction.
- **Shield:** braid or spiral-served copper. Aluminium foil cracks under repeated bending, so foil-only shielding is avoided where motion is continuous. Spiral shields are very flexible but give weaker high-frequency shielding than a tight braid.
- **Jacket:** PUR or TPE, selected for abrasion, oil, hydrolysis, and temperature. Pressure-extruded jackets fill gaps and hold geometry, while tube-extruded jackets let the core float. Both approaches exist, depending on the manufacturer.

**Parameters that define the rating**

| Parameter | What It Means |
| --- | --- |
| Dynamic bend radius | Smallest inner radius allowed during motion |
| Travel, speed, acceleration | Test conditions of the rated life |
| Torsion rate | Twist in degrees per metre of free length |
| Rated cycles | Number of cycles to a defined failure criterion under the stated conditions |
| Moving and static temperature range | The moving range is typically narrower |
| Maximum tensile load | Limit on pull force in service |

**Torsion rate.** For a free length $L_t$ absorbing a total twist angle $\Delta\phi$:

$$\tau = \frac{\Delta\phi}{L_t}$$

A total twist of ±270° over 1.5 m is ±180°/m. The same twist over 0.5 m is ±540°/m and would exceed many ratings. Lengthening the free zone is the simplest way to lower the torsion rate.

**Continuous rotation.** Torsion cables handle limited angles. Unlimited rotation needs a slip ring or rotary joint, and Ethernet through a slip ring should be verified with the vendor for error rate and shield continuity.

### Conductor Stranding and Fatigue

A wire bent to radius $R$ sees a surface strain that scales with its diameter. For a strand of diameter $d_s$, a first-order estimate is:

$$\varepsilon_b \approx \frac{d_s}{2R}$$

Metal fatigue under repeated strain follows a power law:

$$N_f = C\,\varepsilon^{-b}$$

where $N_f$ is cycles to failure, $C$ is a constant for the material and construction, and $b$ is a fatigue exponent. [Inference: $b \approx 2$ is an illustrative value. Real values depend on copper temper, plating, and construction.]

**Worked comparison at a 50 mm bend radius**

| Conductor | Strand Diameter | Bending Strain | Relative Life (illustrative, $b = 2$) |
| --- | --- | --- | --- |
| AWG 22/1 solid (Type A) | 0.644 mm | 0.644 % | 1× |
| AWG 22/7 (Type B) | About 0.25 mm | About 0.25 % | About 6.6× |
| AWG 22/19 (Type C style) | About 0.15 mm | About 0.15 % | About 18× |

The values show why solid conductors are acceptable only for fixed installation, and why continuous-motion cables use many thin wires. Real cable life also depends on lay length, sliding layers, shield design, jacket, and installation, so the table is for orientation only.

### Electrical Consequences of Stranding

**Attenuation.** Stranded and fine-stranded conductors have higher attenuation than solid conductors of the same nominal gauge. Type B and Type C therefore consume more of a link's insertion loss budget per metre than Type A.

**Link budget.** A copper link is acceptable when its total insertion loss at 100 MHz stays within the channel limit:

$$IL_{link} = \sum_i \alpha_i L_i + n_c \cdot IL_c \le IL_{max}$$

where $\alpha_i$ is the attenuation per metre of segment $i$, $L_i$ its length, $n_c$ the number of mated connections, $IL_c$ the loss per connection, and $IL_{max}$ the limit. For a Class D (Cat5) channel, $IL_{max}$ is about 24 dB at 100 MHz, and the standard includes a channel of up to four connections.

**Length derating.** Cable datasheets for flexible and chain-rated cables often state maximum link lengths below 100 m. Mixed links that combine Type A with Type B or Type C segments must be checked against the datasheet limits of the weakest cable [Inference: limits are vendor-specific]. Patch cords made of fine-gauge stranded wire (AWG 24 or AWG 26) shorten the usable length further.

**Propagation delay.** Signal delay per length depends on the nominal velocity of propagation (NVP):

$$t_d = \frac{L}{NVP \cdot c}$$

With $NVP = 0.65$ to $0.70$, delay is about 4.8 to 5.1 ns per metre, or roughly 480 to 510 ns for 100 m. PROFINET devices measure the line delay on each port for time synchronization, so the cable's actual delay matters for isochronous operation [Inference: actual NVP varies by cable design].

**Loop resistance.** For copper, DC resistance is $R = \rho L / A$. AWG 22 (0.326 mm²) has about 5.3 Ω per 100 m per conductor, so a pair loop is about 10.6 Ω per 100 m at 20 °C. Fine stranding adds a little resistance through helical lay length and tinning.

**Dynamic electrical behavior.** Pair geometry can change as a moving cable flexes. A link that passes static certification may still show errors at particular axis positions, so test at representative positions and, where possible, during motion.

### Wiring and Pinout

PROFINET 100 Mbit/s uses two pairs. The standard colors are yellow, orange, white, and blue.

| Signal | Wire Color | RJ45 Pin | M12 D-Coded Pin |
| --- | --- | --- | --- |
| TD+ | Yellow (YE) | 1 | 1 |
| TD- | Orange (OG) | 2 | 3 |
| RD+ | White (WH) | 3 | 2 |
| RD- | Blue (BU) | 6 | 4 |
| Shield | Braid / foil | Housing | Housing (threaded coupling nut) |

- In a star quad, the diagonal conductors form pairs, so the transmit pair is yellow and orange and the receive pair is white and blue.
- RJ45 pins 4, 5, 7, and 8 are unused in a 4-wire cable.
- PROFINET devices generally implement automatic crossover, so a straight-through cable is the usual choice [Inference: confirm per device].
- Gigabit links (1000BASE-T and above) use four pairs (8-wire) with M12 X-coded or RJ45 connectors. The PROFINET guideline describes 8-wire cable constructions in a comparable manner to the 4-wire types [Inference: confirm in the current guideline].

### Connectors and Termination

| Connector | Typical Use | Notes |
| --- | --- | --- |
| RJ45 IP20 (IEC 60603-7) | Cabinet and control-room devices | Shielded housings required for shield contact |
| Push-pull RJ45 IP65/67 (IEC 61076-3-117) | Field devices, machine-mounted equipment | Common for PROFINET field wiring |
| M12 D-coded, 4-pin (IEC 61076-2-101) | Sensors, I/O blocks, compact devices | 2 pairs, 100 Mbit/s |
| M12 X-coded, 8-pin | Gigabit field devices | 4 pairs |

**Matching conductor and contact**

- **IDC contacts** suit solid conductors (Type A). Many IDC connectors are not designed for stranded wire, and fine strands can be cut or spread.
- **Stranded conductors (Type B and C)** need contacts rated for stranded wire, such as crimp or screw-type contacts or special IDC designs.
- Use the connector manufacturer's stated conductor range, since the wrong pairing is a common source of intermittent faults.

**Mechanical weak points.** Terminations are where moving cables fail first. Use strain relief and bend-relief boots, and keep a straight section before the first bend, consistent with the connector manufacturer's guidance.

### Shield Termination and Bonding

A shield works only when it is terminated properly. A poorly terminated shield can be worse than no shield.

- **360° contact:** connect the shield to the connector shell or cable gland around its full circumference. Fold the braid back over the jacket and clamp it.
- **Foil with drain wire:** where the cable has a foil screen with a drain wire, connect the drain wire to the shield contact.
- **Avoid pigtails:** a shield lead adds inductance, roughly 1 nH per millimetre as a rule of thumb. For a 50 mm lead at 100 MHz:

$$X_L = 2\pi f L \approx 2\pi \times 10^8 \times 50\times10^{-9} \approx 31.4\ \Omega$$

This impedance in series with the shield destroys its high-frequency effectiveness.

- **Both ends bonded:** PROFINET practice calls for the shield to be connected at both ends with large-area contact, which keeps shield impedance low at Ethernet frequencies. This requires an equipotential bonding system so that ground-potential differences do not drive circulating currents on the shield.
- **Equipotential bonding conductors** run alongside the data cable to reduce the voltage difference between its ends. Size and routing follow the applicable installation standards (IEC 61918 and local electrical codes).
- **Shield continuity:** every patch panel, coupler, and connector in the link must be shielded and bonded. One unshielded component breaks continuity.
- **In motion:** shield wear lowers coverage and raises shield resistance, so EMC problems may appear before any conductor fails.

### Jacket Materials and Environment

| Jacket | Strengths | Limitations | Typical Type |
| --- | --- | --- | --- |
| PVC | Economical, flame-retardant options | Limited oil and flex resistance, stiffens in the cold | A, B |
| LSZH | Low smoke, no halogens in fire | Often stiffer, so confirm the flex rating | A |
| PE | UV and moisture resistance | Stiff, mainly for outdoor fixed cable | A |
| PUR, polyester-based | Excellent abrasion and oil resistance | Can degrade by hydrolysis in hot, humid conditions | B, C |
| PUR, polyether-based | Good hydrolysis and microbial resistance | Typically somewhat lower oil resistance | B, C |
| TPE | Wide temperature range, flexible in the cold | Can be softer against abrasion | B, C |

**MICE classification.** ISO/IEC 11801-3 and IEC 61918 describe industrial environments with the MICE scheme, which grades Mechanical, Ingress, Climatic/chemical, and Electromagnetic conditions from level 1 (mild) to level 3 (severe). Jacket, screening, and connector rating are selected according to the levels that apply.

**Special requirements**

- **Oils and coolants:** PUR or TPE with verified oil resistance against the actual fluids.
- **Paint shops:** silicone-free (free of paint-wetting impairment substances) cable.
- **Welding cells:** spatter-resistant jackets and protective sleeves.
- **Fire codes:** halogen-free, low-smoke, flame-retardant jackets tested to IEC 60332, IEC 60754, and IEC 61034, or the local equivalents.
- **Temperature:** the moving-cable range is narrower than the static range. Read both on the datasheet.

### Selection Guide

```mermaid
flowchart TD
    A{"Does the cable move after installation?"}
    A -- "No" --> E{"Outdoor, buried, or fire-code space?"}
    E -- "No" --> TA["Type A: solid AWG 22/1, PVC jacket"]
    E -- "Yes" --> TA2["Type A variant: PE for outdoor, LSZH for fire code, or armored"]
    A -- "Occasionally: doors, service loops, vibration" --> TB["Type B: stranded AWG 22/7"]
    A -- "Continuously" --> M{"Motion profile"}
    M -- "Linear travel in an energy chain" --> C1["Type C drag chain cable"]
    M -- "Twist about the cable axis" --> C2["Type C torsion cable"]
    M -- "Bending and twisting on several axes" --> C3["Type C robot cable"]
    TA --> V["Verify link length budget, connectors, shield termination, and environment"]
    TA2 --> V
    TB --> V
    C1 --> V
    C2 --> V
    C3 --> V
    V --> Q["Qualify by testing, and plan replacement before rated life is consumed"]
```

**Decision rules**

- If the cable moves at all after installation, do not use Type A.
- If it moves daily, in a guided path, or with twisting, do not use Type B. Use Type C with a rating that covers the real radius, travel, speed, and torsion.
- Use the lowest-attenuation type that fits the duty, and keep Type C segments as short as practical to preserve link length.
- Match the jacket to the fluids, temperature, and fire requirements, not just to the mechanical class.

### Installation Practices

| Topic | Guidance |
| --- | --- |
| Bend radius | Observe the datasheet minimums for installation and for dynamic use. Shielded Ethernet cable is stiffer than unshielded control cable |
| Pulling force | Stay within the datasheet limit. Moving cables can carry only small loads through the copper, often on the order of tens of newtons for a 4-wire cable [Inference: vendor-specific] |
| Twist preservation | Keep the untwisted length at the connector as short as possible |
| Crushing | Avoid tight cable ties and compression. Use hook-and-loop ties |
| Segregation | Separate data from power cables per IEC 61918 and EN 50174-2, and keep Ethernet away from unshielded motor feeders |
| Drag chain | Lay cables loosely, untwisted, side by side with separators. Do not bind or tape cables together in the moving zone. Respect the chain's fill ratio and fix the cable at both ends outside the moving zone |
| Torsion | Use the longest practical free length, clamp outside the torsion zone, and avoid axial tension |
| Robot | Follow the robot manufacturer's dress pack guidance for free length, clamp positions, and permitted torsion per axis |
| Link composition | Count every connector in the link, and check total length against the datasheets of all cable types used |

### Testing and Commissioning

- **Cable certification:** test installed links against Class D (or higher) limits using a field tester per IEC 61935-1. Typical measurements are wire map, length, propagation delay, insertion loss, NEXT, return loss, and DC loop resistance.
- **Shield check:** verify shield continuity end to end and the quality of the bonding connections.
- **Protocol diagnostics:** PROFINET devices and managed switches report port statistics, such as FCS/CRC error counters, link status, and line delay. Rising error counts under motion are an early warning of conductor or shield fatigue.
- **TDR:** time-domain reflectometry reveals geometry changes and damage along the cable.
- **Motion testing:** for Type C, test at representative axis positions and under actual motion where possible.
- **Preventive replacement:** replace moving cables at a planned fraction of rated life, with the margin chosen by criticality [Inference].

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Check or Remedy |
| --- | --- | --- |
| Intermittent link loss at specific axis positions | Conductor or shield fatigue, or the wrong type | Measure continuity while moving. Replace with a Type C cable rated for the motion |
| Failure after repeated door or hinge movement | Type A solid cable used in a moving application | Use Type B, or Type C for frequent movement |
| CRC errors that rise when a drive or contactor operates | Poor shield termination or close routing to power cables | Check 360° contact, bonding, and segregation |
| Breaks near the connector | Insufficient strain or bend relief | Add boots, move the first bend further from the connector |
| Link fails to reach 100 m | Stranded or fine-stranded segments raise attenuation, or too many connectors | Recalculate the budget, shorten the run, or use lower-loss cable |
| Cut or damaged strands at termination | Fine-stranded wire in a connector designed for solid wire | Use contacts rated for the conductor type |
| Jacket crumbles or turns sticky in humid heat | Hydrolysis of polyester-based PUR | Use polyether-based PUR or TPE |
| Jacket swells or softens | Oil or solvent incompatibility | Check chemical resistance against the actual fluids |
| Unexplained EMC problems with no visible damage | Broken braid wires or cracked foil | Measure shield resistance and replace the cable |
| Assuming "green means PROFINET compliant" | Jacket color treated as a rating | Confirm type, category, and duty on the datasheet |

Actual behavior varies by cable, connector, installation, and environment, so confirm against datasheets and test results.

**Example**

The following Python script models a PROFINET copper link made of Type A, B, and C segments. It adds segment attenuation to connector loss and compares the total with the Class D channel limit at 100 MHz. All attenuation values are illustrative assumptions and not vendor data: Type B is set at 1.2× and Type C at about 1.29× the Type A attenuation.

```python
ALPHA = {"A": 0.210, "B": 0.252, "C": 0.270}   # dB/m at 100 MHz, illustrative
CONN_LOSS_DB = 0.4       # per mated connection, illustrative
N_CONN = 4               # mated connections in the link
LIMIT_DB = 24.0          # Class D channel insertion loss at 100 MHz
MAX_LEN = 100.0          # maximum link length in metres

def insertion_loss(segments):
    return sum(ALPHA[t] * length for t, length in segments) + N_CONN * CONN_LOSS_DB

cases = [
    ("100 m Type A",              [("A", 100)]),
    ("90 m A + 10 m B",           [("A", 90), ("B", 10)]),
    ("70 m A + 10 m B + 15 m C",  [("A", 70), ("B", 10), ("C", 15)]),
    ("40 m A + 10 m B + 50 m C",  [("A", 40), ("B", 10), ("C", 50)]),
]
for name, seg in cases:
    il = insertion_loss(seg)
    length = sum(l for _, l in seg)
    verdict = "PASS" if il <= LIMIT_DB and length <= MAX_LEN else "FAIL"
    print(f"{name:<28} {length:>5.0f} m  IL {il:5.2f} dB  margin {LIMIT_DB - il:+5.2f} dB  {verdict}")

print()
cord_b = 10.0            # Type B patch cords at the link ends
for l_c in (10, 20, 40, 60):
    budget = LIMIT_DB - N_CONN * CONN_LOSS_DB - ALPHA["B"] * cord_b
    max_a = min((budget - ALPHA["C"] * l_c) / ALPHA["A"], MAX_LEN - cord_b - l_c)
    total = max_a + cord_b + l_c
    print(f"Chain {l_c:>2} m Type C -> max Type A {max_a:5.1f} m, total link {total:5.1f} m")
```

**Output**



```
100 m Type A                   100 m  IL 22.60 dB  margin +1.40 dB  PASS
90 m A + 10 m B                100 m  IL 23.02 dB  margin +0.98 dB  PASS
70 m A + 10 m B + 15 m C        95 m  IL 22.87 dB  margin +1.13 dB  PASS
40 m A + 10 m B + 50 m C       100 m  IL 26.02 dB  margin -2.02 dB  FAIL

Chain 10 m Type C -> max Type A  80.0 m, total link 100.0 m
Chain 20 m Type C -> max Type A  69.0 m, total link  99.0 m
Chain 40 m Type C -> max Type A  43.2 m, total link  93.2 m
Chain 60 m Type C -> max Type A  17.5 m, total link  87.5 m
```

The results show three points:

- Replacing low-loss Type A with higher-loss Type B and Type C segments consumes margin, even when the physical length stays at or below 100 m.
- A link with 50 m of Type C and 10 m of Type B fails the insertion loss budget under these assumptions despite being only 100 m long.
- As the Type C segment grows, the achievable total link length falls, which is why chain-rated sections should be kept as short as the machine geometry allows.

Real limits depend on the actual cable attenuation, connector quality, and temperature, so use the datasheet values and certification results for design.

**Key Points**

- PROFINET copper cable is classified by **mechanical duty**: Type A (fixed), Type B (flexible, occasional movement), and Type C (special applications such as continuous movement, torsion, and robot use).
- All three types share the same electrical baseline: 100 Ω balanced, shielded, at least Category 5 / Class D performance, 4-wire for 100 Mbit/s, and a 100 m maximum link.
- Type A uses solid AWG 22/1 conductors, Type B uses stranded AWG 22/7, and Type C uses finer stranding with purpose-built core, shield, and jacket designs.
- Bending strain scales with strand diameter and inversely with bend radius, and fatigue life depends steeply on strain. Finer strands extend life disproportionately.
- Stranded cables have higher attenuation than solid cable, so mixed links must be checked against the insertion loss budget and datasheet length limits.
- Standard colors are yellow (TD+), orange (TD-), white (RD+), and blue (RD-). RJ45 uses pins 1, 2, 3, and 6, and M12 D-coded uses pins 1, 3, 2, and 4 for TD+, TD-, RD+, and RD-.
- Match connector contacts to the conductor type. IDC suits solid wire, and fine strands need contacts rated for stranded wire.
- Shield termination needs 360° contact, shielded components throughout the link, and equipotential bonding.
- Type C ratings (cycles, bend radius, torsion rate) come from manufacturer tests. Compare test conditions, not just headline numbers.
- Jacket choice follows the environment: PVC for general cabinets, LSZH for fire codes, PE for outdoor, polyether PUR for hot and humid conditions, polyester PUR for oil and abrasion, and TPE for cold and torsion.
- A green jacket does not certify compliance. Confirm type and performance on the datasheet.

**Conclusion**

PROFINET Cable Types A, B, and C translate mechanical stress into construction choices on top of a common Ethernet electrical baseline. Type A gives the lowest attenuation and best geometry stability for permanent installation. Type B adds stranding for occasional movement and vibration. Type C uses fine stranding, sliding core layers, flexible shields, and durable jackets for continuous movement, torsion, and robot duty, at the cost of higher attenuation, higher price, and stricter installation rules. A reliable design defines the real motion and environment, selects a type whose tested conditions cover them with margin, verifies the link budget with the correct attenuation for each segment, terminates the shield with 360° contact, and certifies and monitors the installed link.

**Related Topics**

- Industrial cable classes: fixed, flexible, drag chain, torsion, and robot
- Twisted pair construction and shielding (U/UTP, F/UTP, S/FTP, SF/UTP)
- Cable categories (Cat5e to Cat8) and channel length derating
- M12 D-coded and X-coded connectors, push-pull RJ45, and field assembly
- Shield termination, grounding, and equipotential bonding
- PROFINET fiber optic media (POF, HCS, multimode, and single-mode)
- PROFINET Gigabit links and 8-wire cabling
- Ethernet-APL and Single Pair Ethernet (10BASE-T1L) for process automation
- PROFINET commissioning, cable testing, and port diagnostics
- Energy chain design, robot dress packs, and cable lifetime estimation