## Twisted Pair Construction: UTP, FTP, STP, SF/UTP

### Overview

Balanced twisted-pair copper cable is the dominant physical medium for Industrial Ethernet (PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, POWERLINK, CC-Link IE Field Basic) and for legacy serial fieldbuses (RS-485, PROFIBUS DP, CAN). Its electrical behavior depends on four things: how the conductors are twisted, how the pairs are isolated from each other, how the cable is screened against external fields, and how the screen is terminated.

This reference covers the physical construction of the common variants, namely **U/UTP (UTP)**, **F/UTP (FTP)**, **U/FTP**, **F/FTP**, **S/FTP (commonly called STP)** and **SF/UTP**, and the electrical principles behind each. It also covers industrial cable classes, shield termination, installation, testing, and troubleshooting.

Industrial environments differ from office environments in four ways:

- **Electrical noise:** variable-frequency drives (VFDs) with fast PWM edges, contactors, welders, RF transmitters, and ESD events.
- **Mechanical stress:** flexing, torsion, vibration, and drag-chain motion.
- **Chemical and thermal stress:** oils, coolants, UV, and wide temperature swings.
- **Ground potential differences:** between machines and buildings.

These factors make the choice of screening construction a design decision rather than a default.

### Twisted Pair Fundamentals

#### Differential (Balanced) Signaling

A twisted pair carries a signal as a voltage difference between two conductors. The receiver responds to the difference and rejects voltage common to both conductors:

$$V_d = V_+ - V_-$$



$$V_{cm} = \frac{V_+ + V_-}{2}$$

The receiver's ability to reject common-mode noise is expressed as the common-mode rejection ratio:

$$\text{CMRR} = 20\log_{10}\left(\frac{A_d}{A_{cm}}\right)\ \text{dB}$$

where $A_d$ is the differential gain and $A_{cm}$ is the common-mode gain. Ethernet PHYs use transformer (magnetics) coupling, which adds galvanic isolation and strong common-mode rejection. Constructions with poor pair balance convert common-mode noise into differential noise (mode conversion), which defeats the receiver's rejection.

#### Why Twisting Works

A time-varying magnetic flux $\Phi$ through a loop induces an electromotive force:

$$e = -\frac{d\Phi}{dt}$$

Each half-twist reverses the orientation of the loop formed by the pair. For a uniform field, the EMF induced in adjacent half-twists is equal and opposite, so the net induced differential voltage approaches zero. Twisting also keeps both conductors at nearly the same average distance from any external noise source, so electric-field coupling is nearly equal on both conductors. It then appears as common-mode noise, which the receiver rejects.

Cancellation is imperfect in practice. Causes include field non-uniformity, length mismatch between the two conductors, irregular twist pitch, untwisting at connectors, and geometry deformation from bending, crushing, or tight cable ties.

**Twist lay length (twist pitch)** is the axial distance for one full twist. Within a multi-pair cable, each pair has a different lay length so that no two pairs stay in phase over long distances, which reduces pair-to-pair crosstalk. Typical lay lengths are on the order of 10–25 mm [Inference: vendor-specific; consult datasheets].

#### Characteristic Impedance

A balanced pair behaves as a transmission line:

$$Z_0 = \sqrt{\frac{R + j\omega L}{G + j\omega C}}$$

At high frequencies, $\omega L \gg R$ and $\omega C \gg G$, so $Z_0 \approx \sqrt{L/C}$. Impedance is controlled by conductor diameter, insulation thickness, dielectric constant, and spacing between the two conductors.

| System | Nominal Differential Impedance |
| --- | --- |
| Industrial Ethernet, Cat5e/6/6A/7/8 | 100 Ω |
| RS-485 (generic, terminated) | 120 Ω |
| CAN / CANopen / DeviceNet (CAN-based) | 120 Ω |
| PROFIBUS DP (Cable Type A) | 150 Ω (tolerance band 135–165 Ω) |
| Legacy IBM Type 1 STP (Token Ring) | 150 Ω |

#### Frequency-Dependent Loss

Conductor resistance rises with frequency because of the skin effect:

$$\delta = \sqrt{\frac{1}{\pi f \mu \sigma}}$$

where $f$ is frequency, $\mu$ is permeability, and $\sigma$ is conductivity. AC resistance therefore grows approximately as $\sqrt{f}$. Dielectric loss adds a term roughly proportional to $f$. Insertion loss (attenuation) increases with frequency and length, which is why high-category cables use larger conductors and lower-loss insulation such as foamed or solid polyolefins.

### Designation Scheme (ISO/IEC 11801 / EN 50173)

The standardized designation takes the form **XX/YTP**:

- **XX** is the overall screen around all pairs.
- **Y** is the screen around each individual pair.
- **TP** means twisted pair.

| Letter | Meaning |
| --- | --- |
| U | Unscreened |
| F | Foil (aluminium-polyester laminate) |
| S | Braid (typically tinned copper) |
| SF | Braid plus foil |

| Legacy / Common Name | ISO/IEC 11801 Code | Overall Screen | Per-Pair Screen |
| --- | --- | --- | --- |
| UTP | U/UTP | None | None |
| FTP, ScTP (screened twisted pair) | F/UTP | Foil | None |
| (pair-screened) | U/FTP | None | Foil |
| (foil on foil) | F/FTP | Foil | Foil |
| STP, PiMF, "SSTP", "S-FTP" | S/FTP | Braid | Foil |
| "SFTP", "S-FTP" (ambiguous) | SF/UTP | Braid plus foil | None |

**Naming caution:** the legacy labels "STP" and "SFTP" are used inconsistently by manufacturers. "STP" may mean any shielded pair construction, and "SFTP" may mean either SF/UTP or S/FTP. Always confirm the construction from the datasheet's layer description rather than the marketing name.

### Cross-Section Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 330" width="960" height="330" font-family="Arial, Helvetica, sans-serif" role="img" aria-label="Twisted pair cross-sections (svg_diagram)">
<title>Twisted Pair Cross-Sections (svg_diagram)</title>
<rect width="960" height="330" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Twisted Pair Cross-Sections (svg_diagram)</text>
<g transform="translate(100,140)"><circle r="72" fill="#4a5568" stroke="#222222" stroke-width="2" /><circle r="64" fill="#eef2f7" /><g><g><path d="M-56 0H56M0 -56V56" stroke="#b8bec7" stroke-width="3" fill="none" /></g>
</g><g><g><g transform="translate(-28,-28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,-28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(-28,28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g></g>
</g></g>
<g transform="translate(290,140)"><circle r="72" fill="#4a5568" stroke="#222222" stroke-width="2" /><circle r="64" fill="#eef2f7" /><circle r="61" fill="none" stroke="#d4a017" stroke-width="3" /><g><g><path d="M-56 0H56M0 -56V56" stroke="#b8bec7" stroke-width="3" fill="none" /></g>
</g><g><g><g transform="translate(-28,-28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,-28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(-28,28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g></g>
</g></g>
<g transform="translate(480,140)"><circle r="72" fill="#4a5568" stroke="#222222" stroke-width="2" /><circle r="64" fill="#eef2f7" /><g><g><path d="M-56 0H56M0 -56V56" stroke="#b8bec7" stroke-width="3" fill="none" /></g>
</g><g><g><g transform="translate(-28,-28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,-28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(-28,28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g></g>
</g><g><g><circle cx="-28" cy="-28" r="17" fill="none" stroke="#d4a017" stroke-width="2" /><circle cx="28" cy="-28" r="17" fill="none" stroke="#d4a017" stroke-width="2" /><circle cx="-28" cy="28" r="17" fill="none" stroke="#d4a017" stroke-width="2" /><circle cx="28" cy="28" r="17" fill="none" stroke="#d4a017" stroke-width="2" /></g>
</g></g>
<g transform="translate(670,140)"><circle r="72" fill="#4a5568" stroke="#222222" stroke-width="2" /><circle r="64" fill="#eef2f7" /><circle r="62" fill="none" stroke="#555555" stroke-width="4" stroke-dasharray="5 3" /><g><g><path d="M-56 0H56M0 -56V56" stroke="#b8bec7" stroke-width="3" fill="none" /></g>
</g><g><g><g transform="translate(-28,-28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,-28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(-28,28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g></g>
</g><g><g><circle cx="-28" cy="-28" r="17" fill="none" stroke="#d4a017" stroke-width="2" /><circle cx="28" cy="-28" r="17" fill="none" stroke="#d4a017" stroke-width="2" /><circle cx="-28" cy="28" r="17" fill="none" stroke="#d4a017" stroke-width="2" /><circle cx="28" cy="28" r="17" fill="none" stroke="#d4a017" stroke-width="2" /></g>
</g></g>
<g transform="translate(860,140)"><circle r="72" fill="#4a5568" stroke="#222222" stroke-width="2" /><circle r="64" fill="#eef2f7" /><circle r="60" fill="none" stroke="#d4a017" stroke-width="3" /><circle r="63" fill="none" stroke="#555555" stroke-width="4" stroke-dasharray="5 3" /><g><g><path d="M-56 0H56M0 -56V56" stroke="#b8bec7" stroke-width="3" fill="none" /></g>
</g><g><g><g transform="translate(-28,-28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,-28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(-28,28) rotate(-35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g><g transform="translate(28,28) rotate(35)"><g><circle cx="-7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /><circle cx="7" cy="0" r="7" fill="#c77d3a" stroke="#5a3210" stroke-width="1" /></g>
</g></g>
</g></g>
<text x="100" y="236" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">U/UTP</text>
<text x="100" y="254" text-anchor="middle" font-size="12" fill="#333333">legacy: UTP</text>
<text x="100" y="270" text-anchor="middle" font-size="12" fill="#333333">no screens</text>
<text x="290" y="236" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">F/UTP</text>
<text x="290" y="254" text-anchor="middle" font-size="12" fill="#333333">legacy: FTP, ScTP</text>
<text x="290" y="270" text-anchor="middle" font-size="12" fill="#333333">overall foil</text>
<text x="480" y="236" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">U/FTP</text>
<text x="480" y="254" text-anchor="middle" font-size="12" fill="#333333">pair-screened</text>
<text x="480" y="270" text-anchor="middle" font-size="12" fill="#333333">foil on each pair</text>
<text x="670" y="236" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">S/FTP</text>
<text x="670" y="254" text-anchor="middle" font-size="12" fill="#333333">legacy: STP, PiMF</text>
<text x="670" y="270" text-anchor="middle" font-size="12" fill="#333333">braid + foil per pair</text>
<text x="860" y="236" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">SF/UTP</text>
<text x="860" y="254" text-anchor="middle" font-size="12" fill="#333333">legacy: SFTP (ambiguous)</text>
<text x="860" y="270" text-anchor="middle" font-size="12" fill="#333333">braid + overall foil</text>
<circle cx="70" cy="303" r="6" fill="#c77d3a" stroke="#5a3210" />
<text x="82" y="307" font-size="12" fill="#111111">Copper conductor</text>
<line x1="230" y1="303" x2="260" y2="303" stroke="#d4a017" stroke-width="3" />
<text x="268" y="307" font-size="12" fill="#111111">Al-polyester foil</text>
<line x1="410" y1="303" x2="440" y2="303" stroke="#555555" stroke-width="4" stroke-dasharray="5 3" />
<text x="448" y="307" font-size="12" fill="#111111">Tinned copper braid</text>
<line x1="600" y1="303" x2="630" y2="303" stroke="#b8bec7" stroke-width="3" />
<text x="638" y="307" font-size="12" fill="#111111">Cross-filler (spline)</text>
<rect x="790" y="297" width="24" height="12" fill="#4a5568" />
<text x="822" y="307" font-size="12" fill="#111111">Outer jacket</text>
</svg>

### Cable Construction Elements

Mermaid view of the layer build-up from the inside out:

```mermaid
flowchart LR
    A["Copper conductor"] --> B["Insulation"]
    B --> C["Pair twisting"]
    C --> D["Optional pair foil"]
    D --> E["Core assembly with cross-filler"]
    E --> F["Optional overall foil"]
    F --> G["Optional overall braid"]
    G --> H["Outer jacket"]
```

#### Conductors

| AWG | Diameter (mm) | Area (mm²) | DC Resistance (Ω/100 m at 20 °C) | Typical Use |
| --- | --- | --- | --- | --- |
| 22 | 0.644 | 0.326 | 5.29 | Industrial fixed and flexible cable (PROFINET Types A/B), PROFIBUS, long PoE runs |
| 23 | 0.573 | 0.259 | 6.66 | Cat6A/Cat7 horizontal cable |
| 24 | 0.511 | 0.205 | 8.41 | Cat5e/Cat6 horizontal cable |
| 26 | 0.405 | 0.129 | 13.38 | Patch cords (short lengths) |

Standards generally cap horizontal-cable DC resistance at about 9.38 Ω/100 m at 20 °C. The values above are calculated for annealed copper.

- **Solid conductors** have lower attenuation and a stable geometry, and they suit insulation-displacement termination (IDC) in fixed installations. They fatigue and break under repeated flexing.
- **Stranded conductors** (for example AWG 22/7, meaning 7 strands) tolerate bending and vibration. Attenuation is slightly higher, and termination needs connectors designed for stranded wire.
- **Fine-stranded constructions** (more, thinner strands, often with special lay and insulation) are used for drag chains and robots.
- **Copper-clad aluminium (CCA)** has higher resistance and is not accepted by structured-cabling standards. It should be avoided in industrial installations, especially with PoE.

#### Insulation

| Material | Characteristics | Typical Use |
| --- | --- | --- |
| Solid polyethylene (PE) | Low loss, stable dielectric | Cat5e/6 horizontal cable |
| Foam-skin PE | Lower dielectric constant, smaller diameter | Cat6A and higher |
| Polypropylene (PP) | Low loss, good for flexing | Flexible industrial cable |
| FEP (fluorinated polymer) | High temperature, flame resistant | Plenum-rated cable |
| PVC | Economical, lower electrical performance | Patch cords, low-speed cable |

#### Pair Formation and Core Geometry

- **Cross-filler (spline, separator):** a plastic or flame-retardant cross-shaped member that keeps pairs in fixed positions, controls pair spacing, and improves crosstalk. It is used in Cat6 and above and in many industrial cables.
- **Star quad:** four conductors twisted together in a star formation, with diagonal conductors forming the two pairs. It is common in 4-wire (2-pair) industrial Ethernet cable used with 100BASE-TX over M12 D-coded connectors. Its symmetric cross-section gives good crosstalk performance and improved robustness to bending.
- **Core wrap or binder tape:** holds the assembled core together before shielding or jacketing.

#### Shield Materials

**Foil.** Aluminium-polyester laminate, typically with a thin aluminium layer, wrapped longitudinally or helically with overlap to give 100 % coverage. A tinned-copper **drain wire** runs in contact with the metallic side of the foil to give a termination point and to preserve shield continuity.

**Braid.** Interlaced tinned-copper wires with optical coverage K given by:

$$F = \frac{N \cdot P \cdot d}{\sin\alpha}$$



$$K = (2F - F^2) \times 100\%$$

where $N$ is the number of wires per carrier, $P$ is picks per unit length, $d$ is wire diameter, and $\alpha$ is the braid angle relative to the cable axis. Typical industrial braids have coverage of roughly 60–95 %. Higher coverage costs more, adds stiffness, and improves shielding at lower frequencies.

| Property | Aluminium Foil | Tinned Copper Braid |
| --- | --- | --- |
| Coverage | About 100 % (with overlap) | 60–95 % (optical) |
| High-frequency performance | Strong, with no apertures | Degrades as apertures couple inductively |
| Low-frequency / DC resistance | Higher (thin layer) | Low |
| Flex life | Poor, can crack under repeated bending | Good |
| Termination | Drain wire or foil-to-shell contact | Clamp or 360° contact |
| Cost and weight | Lower | Higher |

#### Jacket Materials

| Material | Characteristics | Industrial Role |
| --- | --- | --- |
| PVC | General purpose, economical, limited oil and flex resistance | Control cabinets, fixed installation |
| LSZH (low smoke zero halogen) | Low smoke and no halogens in fire (tests such as IEC 60332-1, IEC 61034, IEC 60754) | Enclosed public or transport spaces |
| PUR (polyurethane) | Abrasion, oil, hydrolysis, and flex resistance | Machine building, drag chains, robots |
| PE | UV and moisture resistance | Outdoor and direct burial |
| TPE | Wide temperature range, flexible | Cold or hot environments, welding cells |

Armored variants (steel-wire braid, corrugated steel tape, or interlocked armor) add rodent and crush protection for harsh areas.

### Construction by Type

#### U/UTP (UTP)

- **Construction:** four unscreened twisted pairs, with or without a cross-filler, under a single jacket.
- **Immunity mechanism:** relies entirely on pair balance and twist geometry. No metallic barrier blocks external fields.
- **Strengths:** low cost, small diameter, light weight, easy termination (no shield to bond), and typically the most flexible and smallest bend radius.
- **Weaknesses:**
  - Susceptible to strong RF fields and to EFT/burst disturbances.
  - Susceptible to common-mode noise from VFD motor cables.
  - Cat6A U/UTP in dense bundles suffers alien crosstalk.
  - No screen means no path for fault or leakage currents.
- **Industrial fit:** control-room and light-duty areas, such as MICE category E1 (see below). Use outside cabinets only in low-noise zones.

#### F/UTP (FTP)

- **Construction:** four unscreened pairs wrapped by one overall aluminium-polyester foil with a drain wire, under the jacket.
- **Immunity mechanism:** the foil attenuates external electric fields and RF, and reduces alien crosstalk from neighboring cables. Pair-to-pair crosstalk inside the cable is not reduced by the overall foil.
- **Strengths:** good high-frequency shielding at moderate cost, small diameter, and common in Cat6A and Cat8.1.
- **Weaknesses:**
  - Foil is fragile under repeated flexing and torsion.
  - It depends on the drain wire or a connector shell being properly bonded, because a floating foil can radiate and couple noise.
  - Poor low-frequency performance and low-frequency magnetic-field protection.
- **Industrial fit:** fixed installation in moderate EMI areas.

#### U/FTP

- **Construction:** each pair has its own foil wrap (and usually a drain wire), with no overall screen.
- **Immunity mechanism:** isolates pairs from each other, which gives excellent internal crosstalk performance and low alien crosstalk. It gives limited protection against strong external fields if the foils are not bonded at the connector.
- **Strengths:** high bandwidth with a small diameter. Cat8.1 commonly uses U/FTP or F/UTP.
- **Weaknesses:** proper connector shield contact is needed for each pair foil, and the cable is more stiff than U/UTP.
- **Industrial fit:** dense high-speed data links where EMI is controlled and alien crosstalk is the main concern.

#### F/FTP

- **Construction:** foil on each pair plus an overall foil. The most complete foil-only screening.
- **Strengths:** low crosstalk and low alien crosstalk, good HF immunity.
- **Weaknesses:** limited mechanical flex endurance, and the cable is larger and costlier.
- **Industrial fit:** high-bandwidth fixed installations (Cat7A, Cat8.2) in noisy areas.

#### S/FTP (commonly called STP)

- **Construction:** each pair is wrapped in foil, and the assembled core is covered by an overall braided screen, under the jacket. This is the legacy "PiMF" (pairs in metal foil) type.
- **Immunity mechanism:** the pair foils give excellent crosstalk performance, and the braid gives low-frequency and mechanical robustness. The combination gives high screening attenuation and coupling attenuation across a wide frequency range.
- **Strengths:** best overall immunity and emissions performance among standard constructions, good for Cat7/7A/8.2 and 10GBASE-T.
- **Weaknesses:** largest diameter, stiffest, heaviest, and most expensive. It needs shielded connectors and careful termination.
- **Industrial fit:** harsh EMI areas, high-speed backbones, and mixed power/data trays.

#### SF/UTP

- **Construction:** four unscreened pairs inside an overall foil, surrounded by an overall braid, under the jacket. Pairs are not individually screened.
- **Immunity mechanism:** the foil gives high-frequency coverage and the braid gives low-impedance, mechanically robust shielding at low frequency. The two layers together reduce the shield's transfer impedance across a broad frequency range.
- **Strengths:** very good external immunity at moderate diameter, good flexibility relative to pair-screened constructions, and a common choice for industrial Ethernet cable (for example 4-wire or 8-wire PROFINET, EtherNet/IP, and EtherCAT cables).
- **Weaknesses:** no pair-to-pair shielding, so internal crosstalk depends on twist, spline, and geometry, which limits bandwidth to about Cat5e/Cat6A-level performance in typical designs.
- **Industrial fit:** the default workhorse for machine-level and cabinet-to-field cabling.

### Shielding Mechanics

#### Shielding Effectiveness

Shielding effectiveness is typically decomposed as:

$$SE_{dB} = A_{dB} + R_{dB} + B_{dB}$$

where $A$ is absorption loss, $R$ is reflection loss, and $B$ is the multiple-reflection correction. For thin foils and braids, reflection and aperture effects dominate over absorption at the frequencies relevant to Ethernet.

**Important limit:** thin non-magnetic shields (aluminium, copper) offer little protection against low-frequency magnetic fields such as 50/60 Hz. Twisting reduces magnetic coupling, and physical separation from power conductors does the rest.

#### Transfer Impedance

For a screened cable, the shield's quality is characterized by its transfer impedance:

$$Z_T = \frac{V_i}{I_s \cdot L}$$

where $V_i$ is the voltage induced on the inner conductors, $I_s$ is the current flowing along the shield, and $L$ is the length. $Z_T$ is expressed in mΩ/m. Lower is better.

- At very low frequency, $Z_T$ approaches the shield's DC resistance per unit length.
- A **braid** typically shows an inductive rise at higher frequency because of its apertures.
- A **seam-overlapped foil** generally keeps $Z_T$ low at high frequency, but the seam and the drain-wire termination limit its real-world performance.
- A **braid plus foil** combines both behaviors and gives low $Z_T$ over a wide frequency range.

#### Screening Attenuation and Coupling Attenuation

- **Screening attenuation** measures how well the screen blocks coupling of a differential signal into or out of the cable.
- **Coupling attenuation** combines screening attenuation with the cable's unbalance attenuation. It is the preferred metric for balanced cables because it includes mode conversion.

Both are measured with triaxial methods defined in the IEC 62153-4 series. Datasheets often quote coupling attenuation in dB over a frequency range, and higher is better.

### Crosstalk and Alien Crosstalk

| Metric | Meaning |
| --- | --- |
| NEXT | Near-end crosstalk between pairs, measured at the same end as the disturbing transmitter |
| FEXT / ACR-F | Far-end crosstalk, with ACR-F being FEXT normalized for insertion loss (formerly ELFEXT) |
| PSNEXT / PSACR-F | Power-sum versions that sum the effect of all other pairs |
| ACR-N | Attenuation-to-crosstalk ratio, the signal-to-noise margin at the receiver |
| Return loss (RL) | Reflection caused by impedance mismatch |
| TCL / ELTCTL | Balance metrics for mode conversion |
| PSANEXT / PSAACR-F | Alien crosstalk, which is crosstalk between different cables in a bundle |

Definitions:

$$\text{ACR-N} = \text{NEXT} - \text{IL}$$



$$\text{PSNEXT}_i = -10\log_{10}\sum_{j \ne i} 10^{-\text{NEXT}_{ij}/10}$$

where IL is insertion loss in dB. Alien crosstalk cannot be canceled by the receiver's digital signal processing the way internal crosstalk can in 10GBASE-T, so it is controlled by cable construction. F/UTP, U/FTP, S/FTP, and SF/UTP all greatly reduce alien crosstalk compared with U/UTP, which matters in densely packed cable trays.

### Categories and Classes

| TIA Category | ISO/IEC Class | Frequency | Common Constructions | Typical Application |
| --- | --- | --- | --- | --- |
| Cat5e | D | 100 MHz | U/UTP, F/UTP, SF/UTP | 100BASE-TX, 1000BASE-T, most Industrial Ethernet |
| Cat6 | E | 250 MHz | U/UTP, F/UTP, SF/UTP | 1000BASE-T, margin for noise |
| Cat6A | EA | 500 MHz | F/UTP, U/FTP, S/FTP | 10GBASE-T to 100 m |
| Cat7 | F | 600 MHz | S/FTP, F/FTP | Shielded high-speed cabling |
| Cat7A | FA | 1000 MHz | S/FTP, F/FTP | Shielded high-speed cabling |
| Cat8.1 | I | 2000 MHz | U/FTP, F/UTP | 25/40GBASE-T, short links (30 m channel) |
| Cat8.2 | II | 2000 MHz | F/FTP, S/FTP | 25/40GBASE-T, short links (30 m channel) |

Notes:

- Standard Ethernet copper channel length is 100 m (typically 90 m permanent link plus patch cords), except for Cat8, which is limited to 30 m.
- 100BASE-TX uses two pairs (pins 1/2 and 3/6). 1000BASE-T and 10GBASE-T use all four pairs.
- Most Industrial Ethernet protocols run at 100 Mbit/s and therefore need only two pairs, which is why 4-wire star-quad cable is common in the field.
- Cat7/7A and Cat8 connector systems (for example GG45 or TERA) differ from standard RJ45 in some cases. Check connector compatibility.

### Industrial Cable Variants

#### Mechanical Classes (PROFINET Cable Types)

IEC 61784-5-3 and the PROFINET installation guidelines describe cable types by mechanical load:

| Type | Use | Typical Conductor |
| --- | --- | --- |
| Type A | Fixed installation, no movement after installation | Solid, AWG 22/1 |
| Type B | Occasional movement, flexible installation | Stranded, AWG 22/7 |
| Type C | Special applications such as continuous movement or torsion | Finer stranding, vendor-specific |

Details of strand counts and exact limits depend on the guideline revision and the manufacturer.

#### MICE Environmental Classification

ISO/IEC 11801-3 and ANSI/TIA-1005 classify industrial environments using **MICE**: Mechanical, Ingress, Climatic/chemical, and Electromagnetic. Each is graded 1 (least severe) to 3 (most severe).

| Letter | Meaning | Design Impact |
| --- | --- | --- |
| M | Mechanical (shock, vibration, crush, tensile) | Conductor stranding, jacket, armoring |
| I | Ingress (dust, water, immersion) | Connector IP rating, sealed jackets |
| C | Climatic / chemical (temperature, humidity, oils, solvents, UV) | Jacket material (PUR, TPE, PE), insulation |
| E | Electromagnetic (conducted and radiated noise, ESD) | Screening: U/UTP for E1, shielding for E2 and E3 |

Higher E levels typically justify screened cable and shielded connectors, with thresholds specified in the standard.

#### Flexible and Robotic Cable

- Fine-stranded or bunched-stranded conductors with a short lay length for flex fatigue life.
- PP or similar insulation with a foam-skin design.
- A braid designed for flex cycles (and sometimes anti-torsion lay).
- PUR jacket for abrasion, oil, and hydrolysis resistance.
- Larger bend radius spec during motion, often 7.5–15× outer diameter [Inference: vendor-specific; check datasheet].

#### Connectors

- **M12 D-coded (4-pin):** two pairs, for 100BASE-TX Industrial Ethernet.
- **M12 X-coded (8-pin):** four pairs, for 1000BASE-T and up to 10GBASE-T with Cat6A.
- **M8, RJ45 (IP20 and IP67 variants), push-pull RJ45:** shielded versions bond the cable shield to a metal housing.

### Legacy Serial Fieldbus Twisted Pair

| Bus | Typical Cable | Notes |
| --- | --- | --- |
| RS-485 (Modbus RTU) | Shielded twisted pair, 120 Ω | Terminate both ends, shield bonded at one or both ends per vendor guidance |
| PROFIBUS DP | Cable Type A, 150 Ω, about 0.34 mm² (AWG 22), shielded | Violet jacket convention, up to 12 Mbit/s with length limits |
| CAN / CANopen / DeviceNet | 120 Ω shielded twisted pair | Termination at both ends of the trunk |

Here "STP" simply means a shielded twisted pair, typically foil with drain wire or braid, and it must not be confused with the ISO/IEC 11801 designation.

### Shield Termination and Grounding

A shield only works when it is terminated properly. A poorly terminated shield can be worse than no shield.

**360° termination:** the shield should contact the connector shell or cable gland around its full circumference. Braid is folded back over the jacket and clamped. Foil-only shields rely on the drain wire or on foil folded back to touch the connector shell.

**Pigtail penalty:** a shield "pigtail" (a wire from the shield to a terminal) adds inductance. A common rule of thumb is about 1 nH per millimeter of lead, so:

$$X_L = 2\pi f L$$

For a 50 mm pigtail ($L \approx 50\ \text{nH}$) at 100 MHz:

$$X_L = 2\pi \times 10^8 \times 50\times10^{-9} \approx 31.4\ \Omega$$

This impedance in series with the shield destroys effectiveness at high frequency. Use connector shells and EMC glands instead of pigtails.

**Bonding at one or both ends:**

- **Both ends bonded:** preferred for high-frequency (Ethernet-range) noise because it keeps shield impedance low. This requires a good equipotential bonding system, since ground potential differences drive circulating currents on the shield (ground loops).
- **One end bonded (or capacitive coupling at the second end):** sometimes used for low-frequency analog or legacy fieldbus applications where ground loops are a concern. It leaves the shield ineffective at high frequency.
- **Equipotential bonding conductors** running parallel to the data cable reduce the voltage difference between ends and the current carried by the shield (see EN 50174-2, IEC 61918, and IEC 61784-5 installation profiles).

Device designs commonly connect the RJ45 or M12 shield to chassis ground through an RC network or directly, and practice varies by vendor.

**Maintain continuity through the channel:** every patch panel, coupler, and connector in the path should be shielded and bonded, because one unshielded component breaks shield continuity.

### Installation Practices

- **Segregation from power:** follow EN 50174-2 and IEC 61918 for separation distances. Shielded cable in metal trays or conduits permits smaller separation. Cross power cables at 90°.
- **Motor and VFD cables:** keep Ethernet cables well away from unshielded motor feeders. Use shielded motor cable with 360° terminations at the drive.
- **Bend radius:** typical guidance is 4× outer diameter for U/UTP and larger (often 8×) for shielded cable under installation, with larger values for dynamic use. Always follow the datasheet.
- **Pulling tension:** commonly limited to about 110 N (25 lbf) for 4-pair cable (follow vendor and TIA guidance).
- **Preserve twist at termination:** keep the untwisted length as short as possible. A commonly cited limit is about 13 mm (0.5 in) for Cat5e, with tighter limits for higher categories (vendor- and connector-specific).
- **Avoid crushing:** tight cable ties and compression change pair geometry and degrade return loss and balance. Use hook-and-loop ties.
- **Cable length derating:** flexible stranded cable has higher attenuation, so shorten the maximum run according to the datasheet.
- **Moisture and chemical protection:** seal jacket ends and connectors, and match the jacket material to fluids present.

### Power over Ethernet Considerations

PoE currents flow through the same conductors as data, so conductor size, temperature, and bundling matter. DC loop resistance sets the voltage drop and heat dissipation:

$$R = \frac{\rho L}{A}$$

with copper $\rho \approx 1.724\times10^{-8}\ \Omega\cdot\text{m}$ at 20 °C, rising by about 0.393 % per °C. For two-pair PoE, current travels out on two conductors in parallel and returns on two in parallel, so the loop resistance equals the single-conductor resistance (assuming equal lengths). Larger-gauge conductors (AWG 22/23) reduce heating for 4-pair PoE in bundles. Shielded cable generally conducts heat better than U/UTP in some designs, but results depend on the specific cable and installation.

**Example**

The following Python script calculates conductor DC resistance versus temperature, braid optical coverage, and a PoE loop estimate. All braid parameters are illustrative.

```python
import math

RHO_CU_20C = 1.724e-8   # ohm*m, annealed copper at 20 C
ALPHA_CU = 0.00393      # 1/K temperature coefficient

def dc_resistance(diameter_mm, length_m, temp_c=20.0):
    area = math.pi * (diameter_mm * 1e-3 / 2) ** 2
    r20 = RHO_CU_20C * length_m / area
    return r20 * (1 + ALPHA_CU * (temp_c - 20.0))

def braid_coverage_percent(n_wires, picks_per_mm, wire_d_mm, angle_deg):
    f = n_wires * picks_per_mm * wire_d_mm / math.sin(math.radians(angle_deg))
    return (2 * f - f ** 2) * 100

for name, d in [("AWG26", 0.405), ("AWG24", 0.511), ("AWG22", 0.644)]:
    r20 = dc_resistance(d, 100, 20)
    r60 = dc_resistance(d, 100, 60)
    print(f"{name}: {r20:.2f} ohm/100 m @20C, {r60:.2f} ohm @60C")

k = braid_coverage_percent(n_wires=8, picks_per_mm=0.45, wire_d_mm=0.10, angle_deg=30)
print(f"Braid optical coverage: {k:.1f} %")

i = 0.600  # amps, two-pair PoE type 2 class 4 style current
for t in (20, 60):
    r = dc_resistance(0.511, 100, t)   # loop of two-pair PoE equals one conductor
    print(f"AWG24 @{t}C: loop {r:.2f} ohm, drop {i*r:.2f} V, dissipation {i*i*r:.2f} W")
```

**Output**



```
AWG26: 13.38 ohm/100 m @20C, 15.49 ohm @60C
AWG24: 8.41 ohm/100 m @20C, 9.73 ohm @60C
AWG22: 5.29 ohm/100 m @20C, 6.12 ohm @60C
Braid optical coverage: 92.2 %
AWG24 @20C: loop 8.41 ohm, drop 5.04 V, dissipation 3.03 W
AWG24 @60C: loop 9.73 ohm, drop 5.84 V, dissipation 3.50 W
```

The output shows that a hot control cabinet raises conductor resistance by about 16 % at 60 °C, and that AWG 22 saves roughly 37 % resistance relative to AWG 24 on long runs.

### Selection Guide

```mermaid
flowchart TD
    A["Define channel: speed, length, PoE, flexing"] --> B{"Strong EMI sources nearby? VFDs, welders, RF, large motors"}
    B -- "No, controlled E1 environment" --> C{"Cat6A or higher in dense bundles?"}
    C -- "No" --> U1["U/UTP"]
    C -- "Yes, alien crosstalk risk" --> F1["F/UTP or U/FTP"]
    B -- "Moderate" --> F2["F/UTP, U/FTP or SF/UTP"]
    B -- "Severe or mixed with power" --> D{"Mechanical stress: flexing, vibration, torsion?"}
    D -- "No, fixed installation" --> S1["SF/UTP or S/FTP"]
    D -- "Yes, drag chain or robot" --> S2["Flexible SF/UTP or S/FTP with fine-stranded conductors and PUR jacket"]
    U1 --> Z["Confirm connectors, bonding, and certification"]
    F1 --> Z
    F2 --> Z
    S1 --> Z
    S2 --> Z
```

### Comparison Summary

| Property | U/UTP | F/UTP | U/FTP | S/FTP | SF/UTP |
| --- | --- | --- | --- | --- | --- |
| Overall screen | None | Foil | None | Braid | Braid + foil |
| Pair screens | None | None | Foil | Foil | None |
| External EMI immunity | Low | Good (HF) | Moderate | Very high | Very high |
| Internal pair crosstalk | Geometry only | Geometry only | Excellent | Excellent | Geometry only |
| Alien crosstalk | Weak | Strong | Strong | Strong | Strong |
| Flexibility | Best | Good | Fair | Fair to poor | Good |
| Diameter / weight | Smallest | Small | Medium | Largest | Medium |
| Termination complexity | Lowest | Medium | Higher | Highest | Medium |
| Relative cost | Lowest | Low–medium | Medium | Highest | Medium–high |
| Typical industrial use | Offices, low-noise cabinets | Moderate-EMI fixed runs | Dense high-speed links | Harsh EMI, backbones | General machine and field cabling |

### Testing and Certification

Standards-based testing (TIA-1152-A, IEC 61935-1) validates channels and permanent links. Typical measurements:

- Wire map (opens, shorts, crossed or split pairs), length, and propagation delay or delay skew.
- Insertion loss, NEXT, PSNEXT, ACR-F, PSACR-F, ACR-N, and return loss.
- DC loop resistance (important for PoE).
- TCL and ELTCTL balance parameters for screened systems.
- Shield continuity (a built-in check on many modern testers).
- Alien crosstalk sampling for 10GBASE-T on Cat6A U/UTP systems.

For PROFINET and EtherNet/IP, follow the relevant network installation guidelines and consider acceptance tests with a certification tool plus protocol diagnostics (error counters, link quality indicators).

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| CRC or FCS errors that rise when a VFD or contactor operates | Poor shielding or shield termination, close routing to power cables | Shield bonding, segregation, 360° termination |
| 1000 Mbit/s link negotiates down to 100 Mbit/s | Damaged pair, wrong connector (2-pair M12 D-coded where 4-pair is needed), high crosstalk | Wire map, connector type, tester results |
| Intermittent link flapping in a moving cable | Conductor or shield fatigue | Replace with flexible-class (Type B/C) cable, verify bend radius |
| Circulating currents or hum on shields | Ground loops between bonding points | Equipotential bonding, review one-end vs both-end termination |
| High return loss near a connector | Untwisted length too long, crushed cable, poor termination | Retermination, bend and tie review |
| Unexpected emissions or radiated noise | Open, floating, or damaged shield | Shield continuity, connector shell contact |
| Overheating in PoE bundles | High loop resistance, bundling, hot ambient | Larger AWG, reduced bundle size, derating |

Actual behavior varies by cable, connector, and installation, so confirm against datasheets and test results.

**Key Points**

- **U/UTP, F/UTP, U/FTP, F/FTP, S/FTP, and SF/UTP** describe overall and pair screens as XX/YTP. Legacy names (UTP, FTP, STP, SFTP) are ambiguous, so confirm the construction from the datasheet.
- Twisting plus balanced signaling cancels induced noise. Screens add protection against external fields and alien crosstalk.
- **Foil** gives full coverage and good high-frequency shielding but weak flex endurance. **Braid** gives low DC resistance and good flex behavior but has apertures. **Braid plus foil** (SF/UTP, S/FTP) gives the widest frequency coverage.
- **Pair foils** (U/FTP, F/FTP, S/FTP) reduce internal crosstalk and enable Cat7/7A/8 bandwidths. SF/UTP does not.
- Industrial selection is driven by MICE class, EMI sources, mechanical load, and bandwidth, not just by category.
- A shield is only as good as its termination: 360° contact, continuous shielded connectors, and equipotential bonding matter more than the nominal construction.
- Conductor gauge, stranding, and temperature affect attenuation and PoE heating.
- Cable behavior varies by manufacturer, so verify datasheets and certification results.

**Conclusion**

Twisted pair construction trades off cost, size, flexibility, bandwidth, and noise immunity. U/UTP works where the electromagnetic environment is benign, F/UTP and U/FTP add moderate protection or crosstalk control, and SF/UTP is the standard choice for general industrial machine and field cabling. S/FTP (STP) provides the highest performance in harsh EMI conditions and high-speed links. In every case, correct shield termination, grounding, and installation practice determine whether the theoretical shielding effectiveness is achieved in the field.

**Related Topics**

- Industrial Ethernet connectors: M12 D-coded and X-coded, M8, and push-pull RJ45
- Shield grounding and equipotential bonding (EN 50174-2, IEC 61918)
- EMC fundamentals: common-mode vs differential noise, VFD noise, and IEC 61000-4 immunity tests
- Cable certification and testing (TIA-1152-A, IEC 61935-1)
- Fiber optic cabling for EMI-immune links and long distances
- Single Pair Ethernet (10BASE-T1L, 100BASE-T1) and Ethernet-APL
- Power over Ethernet (IEEE 802.3af/at/bt) in industrial environments
- RS-485 and PROFIBUS cabling, termination, and shielding rules
- Cable segregation, tray design, and routing in control cabinets
- Drag chain and robotic cable selection and lifetime estimation