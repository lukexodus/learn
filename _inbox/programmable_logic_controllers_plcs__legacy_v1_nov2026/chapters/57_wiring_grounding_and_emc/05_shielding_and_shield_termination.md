## Shielding and Shield Termination

### Purpose and Scope

Shielding reduces electromagnetic interference (EMI) coupled into PLC signal cables from nearby noise sources such as variable frequency drives (VFDs), contactors, relays, welders, switching power supplies, and radio transmitters. Shield termination is how the shield is connected to the system's grounding network. The shield works only if the termination is done correctly, and a poorly terminated shield can inject noise instead of removing it.

This topic covers:

- How shields work at low and high frequency
- Shield and cable constructions
- Single-point, multipoint, and hybrid grounding
- Termination hardware and technique
- Application-specific recommendations for PLC I/O and communication cables
- Verification and troubleshooting

---

### Noise Coupling Refresher

Noise couples into cables through four mechanisms:

- **Capacitive (electric field) coupling:** a varying voltage on a nearby conductor drives displacement current through the stray capacitance between it and the signal conductor. A shield connected to a reference diverts this current away from the signal pair.
- **Inductive (magnetic field) coupling:** a varying current in a nearby conductor induces voltage in the signal loop in proportion to the loop area. Twisting reduces the loop area, and a shield carrying induced return current partially cancels the flux.
- **Common-impedance (conductive) coupling:** two circuits share a return or ground path, so one circuit's current creates a voltage drop that appears in the other.
- **Radiated (far-field) coupling:** cables act as antennas for RF fields, and a continuous conductive shield attenuates them by reflection and absorption.

---

### How Shields Work

#### Electric Field Shielding

A conductive shield connected to a low-impedance reference diverts capacitively coupled current to ground before it reaches the inner conductors. This works at essentially any frequency provided the shield is connected to a reference. An unconnected (floating) shield provides little electric-field protection and can raise coupling.

#### Magnetic Field Shielding

Magnetic shielding depends on frequency and on how the shield is grounded.

- **Low frequency (50/60 Hz, harmonics):** non-magnetic foil or braid is a poor magnetic shield. The skin depth in copper is much larger than the shield thickness:

$$\delta = \frac{1}{\sqrt{\pi f \mu \sigma}}$$

For copper ($\sigma \approx 5.8 \times 10^{7}$ S/m, $\mu \approx \mu_0$), this reduces to $\delta \approx 66\,\text{mm}/\sqrt{f}$ with $f$ in Hz:

| Frequency | Skin depth in copper (approx.) |
| --- | --- |
| 50 Hz | 9.3 mm |
| 10 kHz | 0.66 mm |
| 1 MHz | 66 µm |
| 100 MHz | 6.6 µm |

At power frequencies, magnetic coupling is best reduced by twisted pairs, physical separation, and ferromagnetic steel conduit or trays, not by thin cable shields.

- **High frequency:** when a shield is grounded at both ends, noise-induced current flows along the shield. The shield current produces a flux that opposes the interfering flux, so the net flux linking the inner conductors falls. This effect becomes effective above the shield's characteristic (cutoff) frequency:

$$f_c = \frac{R_s}{2\pi L_s}$$

where $R_s$ is the shield's DC resistance and $L_s$ is the inductance of the loop the shield current flows in. [Inference] For typical installed cables this cutoff lies in the low-kHz range, and the effect is generally considered fully developed at several times $f_c$. The exact value depends on cable construction and on the grounding loop geometry.

#### Transfer Impedance

The quality of a shield is quantified by its **transfer impedance** $Z_t$ (in mΩ/m), the ratio of the voltage induced on the inner conductors per unit length to the current flowing on the shield surface. Lower is better.

$$V_{induced} = Z_t \cdot I_{shield} \cdot \ell$$

**Example:** A cable with $Z_t = 10\,\text{m}\Omega/\text{m}$ at 10 MHz, length $\ell = 20\,\text{m}$, carrying a shield current of 1 A, develops:

$$V_{induced} = 0.010 \times 1 \times 20 = 0.2\,\text{V}$$

This is large relative to a 4–20 mA loop signal. It shows why shield current should be minimized and why high-frequency current should not be forced through a shield that is also the signal's protection.

---

### Shield and Cable Constructions

| Construction | Strengths | Weaknesses | Typical PLC Use |
| --- | --- | --- | --- |
| Aluminum-polyester foil with drain wire | 100% coverage, light, inexpensive | Fragile when flexed, high $Z_t$ at low frequency, termination relies on the drain wire | Fixed-installation analog, instrumentation |
| Tinned copper braid (70–95% coverage) | Low $Z_t$ at low and medium frequency, rugged, clamp-friendly | Apertures degrade high-frequency performance, heavier | Encoders, motor feedback, fieldbus |
| Foil plus braid | Good across a wide frequency range | Larger, more expensive | Ethernet, fieldbus, harsh environments |
| Individually shielded pairs plus overall shield | Reduces pair-to-pair crosstalk, good for multipair analog | Costly, bulky, more terminations | Multichannel analog and thermocouple cables |
| Spiral (served) copper | Very flexible | Poor at high frequency (inductive spiral) | Audio, flexing applications (not preferred for EMC-critical PLC use) |
| Metallic conduit, armor, or tray | Mechanical protection plus magnetic and RF shielding (steel) | Continuity and bonding at joints are critical | Power and signal routing in plants |

**Key Points**

- Foil gives full coverage, so it suits electric-field and high-frequency shielding when properly terminated. Braid has lower DC resistance and better low-frequency current-carrying ability.
- Foil-plus-braid gives the widest effective frequency range.
- A **drain wire** is not a substitute for a good 360° termination at high frequency, because its inductance limits the shield's effectiveness.
- A shield is not a signal conductor and must not carry signal return current.

---

### Grounding Schemes

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="sans-serif" font-size="13" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Shield Grounding Schemes (svg_diagram)</title>
<text x="20" y="22" fill="currentColor" stroke="none" font-size="15" font-weight="bold">Shield Grounding Schemes (svg_diagram)</text>


<text x="20" y="48" fill="currentColor" stroke="none">A) Single-point: shield grounded at PLC end only</text>

<rect x="30" y="55" width="110" height="60" />

<text x="85" y="90" fill="currentColor" stroke="none" text-anchor="middle">PLC / Panel</text>

<rect x="620" y="55" width="110" height="60" />

<text x="675" y="90" fill="currentColor" stroke="none" text-anchor="middle">Field Device</text>

<line x1="140" y1="80" x2="620" y2="80" />

<line x1="140" y1="94" x2="600" y2="94" stroke-dasharray="6 4" />

<line x1="170" y1="94" x2="170" y2="114" />

<line x1="160" y1="114" x2="180" y2="114" />

<line x1="165" y1="119" x2="175" y2="119" />

<line x1="168" y1="124" x2="172" y2="124" />

<text x="400" y="116" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">shield cut back and insulated at field end</text>



<text x="20" y="168" fill="currentColor" stroke="none">B) Multipoint: shield grounded at both ends (360 degree)</text>

<rect x="30" y="175" width="110" height="60" />

<text x="85" y="210" fill="currentColor" stroke="none" text-anchor="middle">PLC / Panel</text>

<rect x="620" y="175" width="110" height="60" />

<text x="675" y="210" fill="currentColor" stroke="none" text-anchor="middle">Field Device</text>

<line x1="140" y1="200" x2="620" y2="200" />

<line x1="140" y1="214" x2="620" y2="214" stroke-dasharray="6 4" />

<line x1="170" y1="214" x2="170" y2="234" />

<line x1="160" y1="234" x2="180" y2="234" />

<line x1="165" y1="239" x2="175" y2="239" />

<line x1="168" y1="244" x2="172" y2="244" />

<line x1="590" y1="214" x2="590" y2="234" />

<line x1="580" y1="234" x2="600" y2="234" />

<line x1="585" y1="239" x2="595" y2="239" />

<line x1="588" y1="244" x2="592" y2="244" />

<text x="400" y="236" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">needs low-impedance equipotential bonding</text>



<text x="20" y="288" fill="currentColor" stroke="none">C) Hybrid: direct ground at PLC end, capacitor to ground at field end</text>

<rect x="30" y="295" width="110" height="60" />

<text x="85" y="330" fill="currentColor" stroke="none" text-anchor="middle">PLC / Panel</text>

<rect x="620" y="295" width="110" height="60" />

<text x="675" y="330" fill="currentColor" stroke="none" text-anchor="middle">Field Device</text>

<line x1="140" y1="320" x2="620" y2="320" />

<line x1="140" y1="334" x2="620" y2="334" stroke-dasharray="6 4" />

<line x1="170" y1="334" x2="170" y2="354" />

<line x1="160" y1="354" x2="180" y2="354" />

<line x1="165" y1="359" x2="175" y2="359" />

<line x1="168" y1="364" x2="172" y2="364" />

<line x1="590" y1="334" x2="590" y2="344" />

<line x1="580" y1="344" x2="600" y2="344" />

<line x1="580" y1="350" x2="600" y2="350" />

<line x1="590" y1="350" x2="590" y2="358" />

<line x1="580" y1="358" x2="600" y2="358" />

<line x1="585" y1="363" x2="595" y2="363" />

<line x1="588" y1="368" x2="592" y2="368" />

<text x="400" y="356" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">capacitor blocks low-frequency loop current, passes RF</text>

</svg>

#### Single-Point Grounding (One End)

The shield is bonded to ground at one end only, and the other end is left floating and insulated.

- **Advantage:** no shield current loop at power frequency, so there is no ground-loop current from potential differences between the two grounding points.
- **Limitation:** the floating end offers no high-frequency shielding. Once cable length approaches an appreciable fraction of the noise wavelength, the shield behaves like an antenna and can radiate or pick up noise.
- **Typical use:** low-frequency analog signals (4–20 mA, 0–10 V, RTD, thermocouple) in environments with poor equipotential bonding, with the grounded end usually at the PLC or panel.

**Wavelength rule of thumb:** a cable is considered electrically short if its length is below about $\lambda/20$, where:

$$\lambda = \frac{v_f \cdot c}{f}$$

with $c = 3 \times 10^{8}$ m/s and $v_f$ the cable's velocity factor (about 0.6–0.7 for common PVC-insulated cables).

| Noise frequency | $\lambda$ ($v_f = 0.66$) | $\lambda/20$ |
| --- | --- | --- |
| 100 kHz | about 1980 m | about 99 m |
| 1 MHz | about 198 m | about 9.9 m |
| 10 MHz | about 19.8 m | about 0.99 m |
| 100 MHz | about 1.98 m | about 0.1 m |

If significant noise energy exists above a few MHz, single-point grounding of a cable longer than about a metre leaves the shield partly ineffective at those frequencies. This is why fast-edge noise from drives pushes designers toward multipoint or hybrid schemes.

#### Multipoint Grounding (Both Ends and Along the Run)

The shield is bonded at both ends, and optionally at intermediate points, using low-inductance 360° terminations.

- **Advantage:** effective at high frequency and for magnetic shielding because the shield carries a return current that opposes the interfering flux.
- **Risk:** a ground potential difference between the two ends drives low-frequency current through the shield. This current can couple into the signal as hum or offset.
- **Mitigation:** run a parallel equipotential bonding conductor alongside the cable so the equalizing current takes that path instead of the shield. A commonly cited guideline is that the equipotential conductor should have a cross-section several times (often cited as roughly 10×) that of the shield. Confirm against the applicable installation guideline.

#### Hybrid Grounding

One end is grounded directly, and the other end is grounded through a capacitor (typically in the 10 nF–100 nF range, voltage rating appropriate for the installation, often ≥ 1 kV).

- At low frequency the capacitor's reactance is high:

$$X_C = \frac{1}{2\pi f C}$$

For $C = 100\,\text{nF}$ at 50 Hz, $X_C \approx 31.8\,\text{k}\Omega$, which blocks ground-loop current. At 10 MHz, $X_C \approx 0.16\,\Omega$, so the shield behaves as grounded at both ends for RF.

- The capacitor lead length matters. A long lead adds series inductance and reduces effectiveness at high frequency.

#### Decision Flow

```mermaid
flowchart TD
    A["Select shielded cable for the circuit"] --> B{"Signal type"}
    B -->|"Low-frequency analog, thermocouple, RTD"| C{"Low-impedance equipotential bonding between both ends?"}
    B -->|"Fieldbus, Ethernet, encoder, high-speed digital"| F["Terminate 360 degrees at both ends"]
    B -->|"VFD or motor power cable"| G["Terminate 360 degrees at drive and motor, bond to PE"]
    C -->|"Yes"| D["Both ends, or hybrid with capacitor at field end"]
    C -->|"No or uncertain"| E["Single point at panel end, add equipotential conductor if feasible"]
    D --> H["Verify shield continuity and absence of shield current"]
    E --> H
    F --> H
    G --> H
```

---

### Termination Technique

#### Pigtail vs. 360° Termination

A shield that is gathered into a wire (pigtail) and connected to a terminal adds series inductance. Approximately 1 nH per millimetre of lead is a widely used rule of thumb, so:

$$Z_{pigtail} = 2\pi f L$$

**Example:** a 100 mm pigtail is roughly 100 nH.

- At 30 MHz: $Z = 2\pi \times 30 \times 10^{6} \times 100 \times 10^{-9} \approx 18.9\,\Omega$
- At 100 MHz: $Z \approx 62.8\,\Omega$

At these frequencies, the pigtail impedance is comparable to or larger than the noise source impedance, so the shield cannot divert RF current effectively. A 360° termination bonds the shield around its full circumference to a grounded surface, minimizing inductance.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="sans-serif" font-size="13" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Pigtail Versus 360 Degree Shield Termination (svg_diagram)</title>
<text x="20" y="22" fill="currentColor" stroke="none" font-size="15" font-weight="bold">Pigtail Versus 360 Degree Shield Termination (svg_diagram)</text>


<text x="190" y="48" fill="currentColor" stroke="none" text-anchor="middle">Pigtail (higher inductance)</text>

<rect x="130" y="60" width="40" height="70" />

<text x="150" y="100" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">jacket</text>

<rect x="130" y="130" width="40" height="20" stroke-dasharray="4 3" />

<path d="M150 150 C150 185 260 150 260 196" />

<circle cx="260" cy="198" r="4" />

<rect x="40" y="205" width="300" height="14" />

<text x="190" y="240" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">grounded shield bar</text>

<text x="280" y="170" fill="currentColor" stroke="none" font-size="11">long tail adds inductance</text>



<text x="570" y="48" fill="currentColor" stroke="none" text-anchor="middle">360 degree clamp (low inductance)</text>

<rect x="550" y="60" width="40" height="70" />

<text x="570" y="100" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">jacket</text>

<rect x="550" y="130" width="40" height="50" stroke-dasharray="4 3" />

<rect x="536" y="140" width="68" height="30" rx="6" stroke-width="3" />

<line x1="570" y1="170" x2="570" y2="205" />

<rect x="420" y="205" width="300" height="14" />

<text x="570" y="240" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">grounded shield bar</text>

<text x="620" y="160" fill="currentColor" stroke="none" font-size="11">clamp contacts full braid</text>

</svg>

#### Termination Steps for a Braided Shield

1. Strip the outer jacket back only as far as needed, with the stripped braid located directly at the grounded shield bar or at the clamp.
2. Do not unravel the braid into a pigtail. Leave it intact so the clamp contacts the full circumference.
3. Fit a clamp, saddle, or EMC-style gland on the exposed braid with enough pressure for gas-tight contact but not enough to damage the conductors.
4. Bond the clamp or bar directly to a bare-metal grounded mounting plate. Remove paint and anodizing at the contact area, and use star or serrated washers where appropriate.
5. Route the cable's inner conductors from the termination point directly to the terminals, keeping the unshielded length as short as possible.

#### Termination Steps for a Foil Shield with Drain Wire

1. Fold the foil back over the jacket so the conductive side contacts the clamp or gland where possible.
2. Terminate the drain wire in a dedicated shield terminal with the shortest practical length. Guidance commonly cited for pigtails is to keep them as short as possible, often below roughly 25–50 mm.
3. Insulate the shield at any end intended to float, for example with heat-shrink over the cut-back foil and drain wire.
4. Keep the drain wire out of the signal wiring path.

#### Termination Hardware

- **Shield bars and rail-mounted shield terminals:** bonded to the grounded back plate near the cable entry.
- **Shield connection elements (clamps):** saddle clamps or spring clamps that contact the braid around its full circumference.
- **EMC cable glands:** provide 360° contact where the cable passes through an enclosure wall, with the shield bonded to the gland body.
- **Connector backshells:** metallic backshells (for example D-sub, M12, and RJ45 shielded connectors) maintain 360° shield contact through the connector.
- **Conduit fittings:** metal conduit connected to enclosures with bonding hubs or grounding bushings maintains shield continuity from conduit to enclosure.

**Key Points**

- Terminate shields at the point of cable entry to the cabinet, not deep inside the panel after the cable has been run across unshielded space.
- The shield bar should be bonded to the cabinet back plate with a low-inductance connection, using short wide braid or direct surface contact.
- Do not connect shield bars to the logic/signal 0 V reference unless the equipment manufacturer specifies it.

---

### Application-Specific Guidance

The table gives common practice. [Inference] Specific requirements vary by manufacturer, module design, and installation standard, and the product installation manual takes precedence.

| Application | Typical Shield Scheme | Notes |
| --- | --- | --- |
| 4–20 mA / 0–10 V analog | Single-point at PLC/panel end, or both ends if equipotential bonding is good | Some vendors specify module-end termination only, so check the module manual |
| Thermocouple | Single point | Avoid creating a second ground path with a grounded-junction thermocouple |
| RTD (3-wire/4-wire) | Single point at the measuring end | Avoid grounding the RTD sensing circuit at two places |
| Incremental/absolute encoder | Both ends, 360° | Overall shield bonded to chassis at the encoder and the receiver |
| RS-485 / serial | Typically one end, or both ends via RC network | Follow the protocol standard and device manual |
| PROFIBUS DP | Both ends at each node, 360° contact via connector or clamp | Shield continuity through the entire segment is critical |
| Industrial Ethernet (shielded) | Both ends through shielded connector, bonded to chassis | Use shielded patch cords and shielded jacks consistently |
| VFD output (drive to motor) | 360° at drive and motor, bonded to PE | Symmetrical, shielded VFD cable is preferred |
| Digital I/O (24 VDC discrete) | Often unshielded twisted pair, or shielded with both-end termination if noise is a concern | Separation from power is the main defense |
| Intrinsically safe circuits | Per the control drawing and approved IS guidelines | Shield grounding is usually at the safe-area end only; do not deviate from the approved drawing |

---

### Cable Routing and Separation

Shielding does not replace segregation. Combine both:

- Keep signal and fieldbus cables separate from power and motor cables, in separate trays or conduits, or with metallic dividers.
- Cross power cables at 90° where crossing is unavoidable.
- Keep shielded cable run lengths short and avoid loops, coils, and excess slack that act as inductors or antennas.
- Maintain shield continuity through junction boxes using dedicated shield terminals, never through a drain wire joined to a signal terminal.
- Do not route shielded cables in parallel with unshielded noise sources for longer distances than necessary.

---

### Equipotential Bonding

Shields work best on a low-impedance, equipotential grounding network. Equipotential bonding reduces the voltage difference between the shield's two endpoints:

- Bond all metalwork (enclosures, trays, machine frames) with short, low-impedance connections. Wide flat braid is preferred over round wire at high frequency.
- Run a dedicated parallel bonding conductor alongside cable runs between buildings or remote cabinets if shields are grounded at both ends.
- Use a mesh/meshed-bonding approach for the cabinet back plate and machine frame where possible.

---

### Common Mistakes

| Mistake | Consequence |
| --- | --- |
| Long pigtails to shield terminals | High HF impedance, shield becomes ineffective |
| Leaving a shield unterminated at both ends | No electric-field shielding, may act as an antenna |
| Using the shield as a signal return | Noise current flows in the signal path |
| Using the shield as the safety ground (PE) | Shield not rated for fault current, which is a safety hazard |
| Grounding at both ends with poor bonding | Ground-loop current causes hum and offset |
| Breaking shield continuity at junction boxes | Gaps in shielding, antenna effect |
| Paint under clamps or bonding surfaces | High-resistance contact |
| Daisy-chaining shields using drain wires in terminal blocks | Increased inductance, intermittent contact |
| Terminating shields far inside the cabinet | Noise enters the cabinet before being diverted |

---

### Verification and Troubleshooting

#### Pre-Commissioning Checks (Power Off, Modules Disconnected)

- **Shield continuity:** measure end-to-end shield resistance. It should be a low value consistent with the cable's specified DC resistance.
- **Shield isolation (single-point schemes):** confirm the floating end is isolated from ground. Use a low-voltage ohmmeter and disconnect the cable from electronic modules before any insulation test, because a megger or high-voltage tester can damage I/O circuits.
- **Mechanical check:** confirm clamps are tight, bonding surfaces are bare metal, and no strands are shorting to adjacent terminals.

#### In-Service Measurements

- **Clamp-meter measurement of shield current:** use an AC current clamp around the cable's shield (or the shield-to-bar connection) to detect ground-loop current in both-end schemes. Significant low-frequency current suggests a ground-potential difference.
- **Oscilloscope check:** measure noise at the PLC input terminals with a short ground lead. Compare the noise before and after changes to termination.
- **Process variable check:** monitor the analog input raw value for jitter or offset correlated with drive operation or switching events.

**Example (illustrative values only, not measured data):**

```text
Cable: 20 m shielded twisted pair, 4-20 mA loop, shield grounded both ends
Condition                         Shield current   Input noise (p-p)
Before: 150 mm pigtail at PLC     1.8 A (50 Hz)    120 uA
After: 360-degree clamp,
       equipotential conductor    0.05 A           8 uA
```

Real results depend on installation, equipment, and measurement method.

#### Troubleshooting Matrix

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| 50/60 Hz hum on analog signal | Ground loop through shield | Move to single-point or hybrid, add equipotential conductor |
| Noise correlated with VFD operation | Poor drive-cable shield termination or no shielding | Use symmetrical shielded VFD cable with 360° terminations at both ends |
| Intermittent fieldbus faults | Shield discontinuity or poor connector contact | Test shield continuity, re-terminate with 360° contact |
| Noise only when machine moves | Flexing breaks shield strands | Replace with a flex-rated braided cable and secure strain relief |
| Noise increases after installation changes | Shield bonding disturbed or paint under clamp | Inspect and clean bonding surfaces |

---

### Standards and References

The following documents are commonly applied. Edition and applicability vary by region and industry:

- **IEC 61000-5-2:** installation and mitigation guidelines, earthing and cabling
- **IEC 60204-1:** electrical equipment of machines
- **IEC 61131-2:** programmable controllers, equipment requirements and tests, including immunity
- **IEC 61000-4-4 / 4-5 / 4-6:** immunity tests for electrical fast transients, surge, and conducted RF disturbances
- **ISO/IEC 11801 and EN 50174-2:** generic cabling and installation planning
- **PROFIBUS and PROFINET installation guidelines (PI):** installation rules for those networks
- **NFPA 70 (NEC):** grounding and bonding requirements in North America

---

**Conclusion**

Effective shielding combines the right cable construction, the right grounding scheme for the signal frequency and installation, and a low-impedance termination. Choose single-point grounding for sensitive low-frequency analog circuits in poorly bonded systems, 360° multipoint termination for high-frequency and power-related noise, and hybrid grounding when both low-frequency loop control and RF shielding are needed. Support every scheme with good equipotential bonding, physical separation from noise sources, and verification after installation.

**Related Topics**

- Equipotential bonding and meshed grounding in control cabinets
- Cable segregation and routing in trays and conduits
- Ground loops and galvanic isolation for analog I/O
- Surge protection and transient suppression for PLC I/O
- EMC filtering for drives and power supplies
- Differential signaling and twisted-pair design
- Fieldbus and industrial Ethernet installation guidelines (PROFIBUS, PROFINET, EtherNet/IP)
- VFD cable selection and output filters (dV/dt, sine filters)
- Intrinsically safe circuit grounding
- Cabinet layout for EMC