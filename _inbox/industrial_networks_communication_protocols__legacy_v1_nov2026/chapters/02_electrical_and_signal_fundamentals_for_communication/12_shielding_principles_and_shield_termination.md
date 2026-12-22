## Shielding Principles and Shield Termination


A **shield** is a conductive (or, for low-frequency magnetic fields, high-permeability) barrier placed around conductors, circuits, or enclosures to reduce the coupling of electromagnetic energy between a noise source and a victim. In industrial networks, shielding of cables, connectors, and enclosures is the main defense against capacitive, inductive, and radiated interference, and it also limits the emissions a cable radiates. A shield works only as well as its **termination**: the way it is bonded to chassis, connector shells, and the equipotential bonding network at its ends. A superb shield with a poor termination often performs worse than a modest shield with a 360° termination.

### 1. Why Shields Work: Physical Principles

#### 1.1 Field Types and Coupling Paths

Shielding addresses three coupling mechanisms, each requiring a different mechanism of attenuation:

| Coupling | Field | Shield mechanism | What matters most |
| --- | --- | --- | --- |
| **Capacitive (electric field)** | Electric field between a high-dV/dt source and a victim | Shield intercepts field lines and diverts displacement current to its own ground reference | Shield coverage and a low-impedance connection to the reference |
| **Inductive (magnetic field), low frequency** | Magnetic field linking the signal loop | Shield current (when grounded at both ends and above the shield cutoff) produces opposing flux. High-permeability materials divert flux at low frequency | Loop closure through the shield, shield resistance and inductance |
| **Radiated (far-field plane wave)** | Combined E and H wave | Reflection and absorption in the shield material, leakage through apertures | Material, thickness, and openings |

For a near-field source, the **wave impedance** $Z_w = E/H$ determines which mechanism dominates. In the far field it equals the free-space value of about 377 Ω.

- **High-impedance (electric-field) sources** (high voltage, low current, for example a floating switching node) have $Z_w > 377\ \Omega$ in the near field. Reflection loss is large, so thin conductive shields are effective.
- **Low-impedance (magnetic-field) sources** (high current, low voltage, for example a motor cable or a transformer) have $Z_w < 377\ \Omega$ in the near field. Reflection loss is small, and low-frequency magnetic shielding is difficult.

The near-field/far-field boundary is approximately $r \approx \lambda/2\pi$.

#### 1.2 Shielding Effectiveness

**Shielding effectiveness (SE)** is the ratio, in dB, of the field strength without the shield to the field strength with the shield:

$$SE_{dB} = 20\log_{10}\left(\frac{E_{without}}{E_{with}}\right) = 20\log_{10}\left(\frac{H_{without}}{H_{with}}\right)$$

A solid homogeneous barrier has three loss components:

$$SE = A + R + B$$

- **Absorption loss $A$**: energy dissipated as the wave travels through the shield, which depends on thickness $t$ relative to the **skin depth** $\delta$:

$$A_{dB} = 8.686\,\frac{t}{\delta},\qquad \delta = \frac{1}{\sqrt{\pi f \mu \sigma}}$$

- **Reflection loss $R$**: energy reflected from the impedance mismatch between the wave and the metal surface. $R$ is large for electric fields and plane waves, and small for low-frequency magnetic fields.
- **Multiple-reflection correction $B$**: usually negative (reduces SE) and relevant only for thin shields where $A$ is small (below about 10 dB) [Inference: standard approximation from classic shielding theory].

**Skin depth examples** (copper, $\sigma = 5.8\times10^{7}\ \text{S/m}$, $\mu = \mu_0$):

| Frequency | Skin depth $\delta$ |
| --- | --- |
| 50 Hz | about 9.3 mm |
| 10 kHz | about 0.66 mm |
| 1 MHz | about 66 µm |
| 100 MHz | about 6.6 µm |

**Example:** a 30 µm copper foil at 100 MHz gives $t/\delta \approx 4.5$, so $A \approx 39\ \text{dB}$ of absorption. At 50 Hz the same foil is far thinner than one skin depth, so absorption is negligible, which illustrates why thin foils shield high-frequency electric fields well but give no low-frequency magnetic shielding.

#### 1.3 Low-Frequency Magnetic Shielding

At power frequency and audio frequencies, copper and aluminium offer little shielding against **magnetic fields**. Two approaches work:

1. **High-permeability materials** (mu-metal, steel, nickel-iron alloys) divert flux through a low-reluctance path. They are effective at low frequency, saturate under strong fields, and lose performance when mechanically stressed or machined.
2. **Shield current cancellation.** When a conductive shield is grounded at both ends and carries a return current that follows the signal conductors, the shield current's field opposes the interfering flux. This works above the shield's **cutoff frequency**:

$$f_c = \frac{R_s}{2\pi L_s}$$

where $R_s$ is the shield's DC resistance and $L_s$ is its self-inductance. Above about $5 f_c$ the current divides in favor of the lowest-impedance path, which is the shield itself, and shielding of magnetic fields becomes effective. For typical braided cable shields, $f_c$ is on the order of a few kHz [Inference: depends on construction and length].

**Key Points**

- Electric-field and high-frequency shielding is easy and is dominated by coverage and termination.
- Low-frequency magnetic shielding is difficult. Practical installation relies on shield current, twisted pairs, separation, and, where needed, high-permeability enclosures.
- SE of a solid barrier is $A + R + B$, but real cable shields are limited by their **transfer impedance** and by termination quality, not by material SE.

### 2. Cable Shield Performance: Transfer Impedance

#### 2.1 Definition

A real cable shield is not a solid sheet. It has holes (braid weave), seams (foil overlap), and finite resistance. Its figure of merit is the **surface transfer impedance** $Z_T$: the ratio of the longitudinal voltage induced on the inner conductors (per unit length) to the current flowing on the outer surface of the shield.

$$Z_T = \frac{1}{I_s}\,\frac{dV_i}{d\ell}\quad[\Omega/\text{m}]$$

**Lower $Z_T$ means a better shield.** It is measured with a triaxial or line-injection method, and expressed as a function of frequency, usually in mΩ/m.

#### 2.2 Components of Transfer Impedance

At low frequency, $Z_T$ equals the shield's DC resistance per meter. At higher frequency it develops two terms:

$$Z_T = R_{DC}\,\frac{\gamma t}{\sinh(\gamma t)} + j\omega L_T$$

- **Diffusion term:** the first term, which decreases with frequency for a solid tubular shield because of skin effect (current penetration decreasing with frequency).
- **Leakage (hole inductance) term** $j\omega L_T$: magnetic field leaking through holes in the braid or seams in the foil, which rises linearly with frequency. $L_T$ is the **transfer inductance**.

For a braided shield, $L_T$ depends on weave angle and optical coverage, and **increases** when the coverage is lower. For a typical single braid it is on the order of 1 nH/m to a few tens of nH/m, while a double braid or a foil-plus-braid is lower [Inference: representative range, depends on the specific cable].

The overall behavior is a **U-shaped (or V-shaped) curve** of $|Z_T|$ versus frequency: it falls at low and mid frequency as the diffusion effect improves, and rises at higher frequency as the leakage inductance dominates.

#### 2.3 Induced Voltage Estimate

The open-circuit noise voltage induced on the inner conductors by shield current $I_s$ over a cable length $\ell$ is approximately:

$$V_{induced} \approx I_s\,|Z_T|\,\ell$$

**Example:** $|Z_T| = 20\ \text{m}\Omega/\text{m}$ at 10 MHz, $\ell = 20\ \text{m}$, and $I_s = 50\ \text{mA}$ of shield noise current give $V = 0.05\times0.020\times20 = 20\ \text{mV}$, mostly common-mode.

The relationship holds while the cable is electrically short. For longer cables, the coupling is distributed and resonances appear. [Inference: first-order estimate].

#### 2.4 Shield Constructions

| Construction | Description | $Z_T$ behavior | Flexibility | Typical use |
| --- | --- | --- | --- | --- |
| **Foil (Al/polyester) with drain wire** | Metallized tape wrapped around the conductors, plus an uninsulated drain wire | High DC resistance. Good high-frequency electric-field shielding and 100% coverage, but poor at lower frequency | Moderate. Foil can crack with repeated flexing | Fixed installation, data cable with limited current |
| **Braid (tinned copper)** | Woven copper wires, 65% to 95% optical coverage | Low DC resistance, good low-to-mid frequency, rises at HF from hole leakage | Good, widely used in flexing applications | Fieldbus, Ethernet, motor cables |
| **Foil + braid (F/UTP + braid, "combined shield")** | Foil under a braid | Best broadband performance: foil covers the holes at high frequency, braid provides low resistance | Moderate | Industrial Ethernet, PROFIBUS, demanding environments |
| **Double braid** | Two braids | Very low $Z_T$ over a wide range | Lower | Harsh EMC environments |
| **Spiral (served) shield** | Helically wound strands | Good flexibility, but high inductance at HF because of the helical path | Excellent | Audio, robotics where flexing dominates |
| **Armor / conduit / metal tray** | Steel wire armor, metal conduit, closed cable tray | Provides both electromagnetic and magnetic shielding, with low-frequency magnetic performance from steel | Low | Power cables, outdoor and heavy-duty installations |

#### 2.5 Cable Designation Codes

Shield constructions in twisted-pair cabling follow the ISO/IEC 11801 designation format **XX/YTP**, where XX is the overall shield, and Y is the individual pair shield:

| Code | Meaning |
| --- | --- |
| **U/UTP** | Unshielded cable, unshielded pairs |
| **F/UTP** | Overall foil, unshielded pairs |
| **S/UTP** | Overall braid, unshielded pairs |
| **SF/UTP** | Overall braid and foil, unshielded pairs |
| **U/FTP** | No overall shield, foil-shielded pairs |
| **S/FTP** | Overall braid, foil-shielded pairs |

**Key Points**

- Transfer impedance, not nominal shield material, determines how much shield current appears as inner-conductor noise.
- Foil blocks high-frequency fields through its complete coverage. Braid carries current and provides low-frequency performance. Combined shields cover both.
- Flexing cables (robotics, drag chains) need flex-rated braid or serve constructions, because foil fatigues.

### 3. Shield Termination Fundamentals

#### 3.1 The Role of Termination

A shield only works if noise current on its outer surface has a **low-impedance path** to the chassis or bonding network, at both the cable's entry to the enclosure and at the device. The termination controls three things:

1. **Where the shield current goes.** The current should flow to the chassis at the entry point, **before** it penetrates into the enclosure.
2. **How much common-mode voltage appears.** A terminated shield with an impedance $Z_{term}$ carrying current $I_s$ drops $V = I_s Z_{term}$, which appears as a disturbance voltage in the inner conductors and the enclosure.
3. **Whether the shield acts as an antenna.** A poorly bonded shield becomes a radiating or receiving element, especially at resonance.

#### 3.2 The Pigtail Problem

A **pigtail** is a wire connected from the shield to a ground terminal, instead of terminating the shield directly to the shell. A pigtail adds series inductance, so the shield is isolated from the chassis at high frequency.

$$Z_{pigtail} \approx \omega L_{pigtail}\quad\text{with}\quad L_{pigtail} \approx 10\ \text{nH per cm}\ [\text{Inference: rule of thumb}]$$

**Example:** a 5 cm pigtail (about 50 nH) at 100 MHz presents $2\pi\times10^8\times50\times10^{-9} \approx 31\ \Omega$. With 10 mA of shield noise current, the voltage across the pigtail is 0.31 V in series with the shield, entering the signal path as common-mode noise. At 10 MHz the same pigtail is about 3 Ω.

A pigtail also interrupts the shield's **360° coverage** at the connector, and the extended, open geometry radiates and receives.

Rule: the shield-to-chassis connection should be **short, wide, and 360°**, and its impedance at the frequencies of interest should be negligible relative to the circuit impedances.

(svg_diagram) Pigtail versus 360° termination:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" width="800" height="320" role="img">
<title>Pigtail vs 360 Degree Shield Termination (svg_diagram)</title>
<rect width="800" height="320" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Pigtail vs 360 Degree Shield Termination (svg_diagram)</text>
<text x="200" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#c0392b">Pigtail (poor at HF)</text>
<rect x="40" y="200" width="320" height="30" fill="#d5d8dc" stroke="#566573" stroke-width="2" />
<text x="200" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Chassis / enclosure wall</text>
<rect x="40" y="95" width="130" height="30" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="105" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cable shield</text>
<path d="M 170 110 C 200 110 200 150 230 150 C 260 150 260 200 260 200" fill="none" stroke="#c0392b" stroke-width="2.5" />
<text x="290" y="160" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">long wire = inductance</text>
<text x="290" y="176" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">Z = jwL (about 10 nH/cm)</text>
<text x="200" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">High impedance at RF, shield current enters the enclosure</text>
<text x="600" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1e8449">360 degree clamp or gland (good)</text>
<rect x="440" y="200" width="320" height="30" fill="#d5d8dc" stroke="#566573" stroke-width="2" />
<text x="600" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Chassis / enclosure wall</text>
<rect x="440" y="95" width="130" height="30" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="505" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cable shield</text>
<rect x="570" y="85" width="60" height="50" rx="4" fill="#eafaf1" stroke="#1e8449" stroke-width="2" />
<text x="600" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Clamp</text>
<line x1="600" y1="135" x2="600" y2="200" stroke="#1e8449" stroke-width="5" />
<text x="600" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Low impedance at RF, current diverted at the entry</text>
</svg>

#### 3.3 360° Termination Methods

| Method | Description | Notes |
| --- | --- | --- |
| **Shield clamp on a bonded rail or plate** | Metal saddle or spring clamp presses the exposed braid directly against a bare, bonded metal surface | Common in cabinets. Strip the outer jacket, expose a band of braid, clamp with sufficient pressure. Cable shield rails are standard accessories |
| **EMC cable gland** | Metal gland with internal spring fingers or cone that contacts the braid around its full circumference and bonds to the enclosure wall | For cable entries to enclosures and machines. Select glands rated for the cable diameter and the enclosure material |
| **Shielded connector shell (M12, RJ45, D-sub, M23 and others)** | Cable shield connected 360° to the connector's metallic backshell, which mates with the shell of the counterpart and the device chassis | Verify that the shield terminates inside the backshell without a pigtail, and that shell-to-chassis contact is preserved |
| **Conductive gasket or finger stock** | Spring contacts that make a continuous bond between mating metal surfaces | Used at connector panels and enclosure seams |
| **Shield-bonding terminal blocks and DIN-rail shield terminals** | Terminal element with a spring contact on the shield and direct contact to the DIN rail or mounting plate | Preferred for shield continuity through marshalling points |

#### 3.4 Preparing a Shield Termination

1. Strip the outer jacket to expose the braid over the width of the clamp or gland.
2. **Do not** unravel the braid and twist it into a pigtail. Fold the braid back over the jacket (for glands) or clamp the intact braid.
3. Remove foil and drain-wire arrangements as specified by the connector manufacturer, and connect the drain wire according to the connector's instructions (it often carries the shield's low-frequency continuity but must not replace the 360° bond).
4. Ensure bare metal-to-metal contact: remove paint, anodizing, and oxide at the mounting surface, or use plated, conductive surfaces. Use star washers or serrated hardware as appropriate.
5. Apply the clamp with the specified torque. Over-tightening can deform thin braids and reduce flexibility. Under-tightening gives a high-resistance joint.
6. Keep the **length of unshielded inner conductors** beyond the clamp as short as practical, because this exposed part is an antenna.

**Key Points**

- Terminate at the **entry point** so interference current stays on the outside of the enclosure.
- The termination is a high-frequency component. Short, wide, 360° beats long and thick.
- Never extend the shield through a thin wire and a screw terminal at the enclosure boundary if the cable is exposed to EMI.

### 4. Shield Grounding Schemes

The choice of **how many ends** and **how** to ground a shield depends on frequency of the noise, cable length, quality of equipotential bonding, and signal type.

#### 4.1 Both Ends Grounded (Direct)

- **Effect:** provides a closed loop through the shield for current at all frequencies, a low-impedance path for high-frequency interference currents, and a magnetic-field-opposing current above the cutoff frequency $f_c$.
- **Condition:** requires an effective potential equalization system between the two ends. Otherwise, the ground potential difference drives shield current (a ground loop) that couples into the signal through $Z_T$.
- **Standards practice:** IEC 61918, EN 50174-2, and fieldbus installation guides (PROFIBUS, PROFINET and others) commonly specify both-ends shield bonding in industrial installations with a meshed bonding network, supplemented by parallel bonding conductors where the equalization is not adequate. [Inference: confirm clauses in the current edition and the technology's installation guideline].

#### 4.2 One End Grounded

- **Effect:** removes the low-frequency ground loop, which prevents power-frequency equalizing current from flowing in the shield.
- **Drawback:** the open end floats and the shield becomes ineffective at high frequency once the cable length exceeds roughly $\lambda/20$ at the interference frequency. At 30 MHz, $\lambda/20$ is 0.5 m. The floating end can also pick up capacitive-coupled voltage.
- **Applicable situations:** low-frequency instrumentation (thermocouples, strain gauge bridges, audio), where the dominant concern is power-frequency pickup and no strong HF environment exists, or where regulations require it. Ground at the **receiver** (signal reference) end for low-level signals in many instrumentation practices. [Inference: practice varies between vendors and industries, so confirm against the equipment manual].

#### 4.3 Hybrid Grounding (One End Direct, the Other via a Capacitor)

- **Effect:** the capacitor blocks low-frequency current (breaking the 50/60 Hz loop) and presents a low impedance at high frequency, so the shield works as if grounded at both ends for RF.
- **Capacitor selection:** 1 nF to 100 nF, with a voltage rating well above any potential difference and surge (commonly 1 kV or higher for industrial use), low-inductance (ceramic or film, with very short leads). The capacitor's own lead inductance and self-resonance limit performance at high frequency.
- **Impedance example:** a 10 nF capacitor has $X_C = 1/(2\pi\times50\times10^{-8}) \approx 318\ \text{k}\Omega$ at 50 Hz (blocks the loop) and $X_C \approx 1.6\ \Omega$ at 10 MHz (effective short for RF).

$$X_C = \frac{1}{2\pi f C}$$

#### 4.4 Both Ends via Capacitors, or Floating Shield

Used where galvanic separation must be maintained for safety or in hazardous areas (intrinsically safe circuits have specific rules). Shielding effectiveness at low frequency is reduced.

#### 4.5 Multi-Point Grounding (Grounding at Intervals)

For long cables or cables routed through noisy areas, bonding the shield at intermediate points (to the bonded cable tray, structure, or cabinet) reduces the effective length of each floating section and keeps the shield close to the potential of the surrounding structure.

#### 4.6 Comparison

| Scheme | Low-frequency loop current | High-frequency shielding | Requires good bonding network | Typical use |
| --- | --- | --- | --- | --- |
| **Both ends, direct** | Possible (if GPD exists) | Excellent | Yes, or add a parallel bonding conductor | Industrial fieldbus and Ethernet in plants with equipotential bonding |
| **One end** | Blocked | Poor beyond about $\lambda/20$ | No | Low-frequency analog and audio in quiet environments |
| **Hybrid (direct + capacitor)** | Blocked | Good | Partly | Long runs between separately earthed locations, mixed LF and RF issues |
| **Both ends via capacitors** | Blocked | Reduced at LF, good at HF | No | Safety-driven isolation |
| **Multi-point** | Depends on network | Best for long runs | Yes | Long routes in strong fields |

(svg_diagram) Shield grounding schemes:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img">
<title>Shield Grounding Schemes (svg_diagram)</title>
<rect width="800" height="400" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Shield Grounding Schemes (svg_diagram)</text>
<text x="30" y="75" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">A. Both ends direct</text>
<rect x="200" y="55" width="60" height="30" rx="3" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="540" y="55" width="60" height="30" rx="3" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<line x1="260" y1="70" x2="540" y2="70" stroke="#111111" stroke-width="3" />
<line x1="230" y1="85" x2="230" y2="100" stroke="#1e8449" stroke-width="3" />
<line x1="570" y1="85" x2="570" y2="100" stroke="#1e8449" stroke-width="3" />
<line x1="215" y1="100" x2="245" y2="100" stroke="#111111" stroke-width="2" />
<line x1="555" y1="100" x2="585" y2="100" stroke="#111111" stroke-width="2" />
<text x="400" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">shield</text>
<text x="30" y="175" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">B. One end only</text>
<rect x="200" y="155" width="60" height="30" rx="3" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="540" y="155" width="60" height="30" rx="3" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<line x1="260" y1="170" x2="540" y2="170" stroke="#111111" stroke-width="3" />
<line x1="230" y1="185" x2="230" y2="200" stroke="#1e8449" stroke-width="3" />
<line x1="215" y1="200" x2="245" y2="200" stroke="#111111" stroke-width="2" />
<text x="570" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">open (floating)</text>
<text x="30" y="275" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">C. Hybrid (direct + capacitor)</text>
<rect x="200" y="255" width="60" height="30" rx="3" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<rect x="540" y="255" width="60" height="30" rx="3" fill="#eaf2f8" stroke="#2471a3" stroke-width="1.5" />
<line x1="260" y1="270" x2="540" y2="270" stroke="#111111" stroke-width="3" />
<line x1="230" y1="285" x2="230" y2="300" stroke="#1e8449" stroke-width="3" />
<line x1="215" y1="300" x2="245" y2="300" stroke="#111111" stroke-width="2" />
<line x1="570" y1="285" x2="570" y2="293" stroke="#1e8449" stroke-width="3" />
<line x1="555" y1="293" x2="585" y2="293" stroke="#111111" stroke-width="2.5" />
<line x1="555" y1="299" x2="585" y2="299" stroke="#111111" stroke-width="2.5" />
<line x1="570" y1="299" x2="570" y2="312" stroke="#1e8449" stroke-width="3" />
<line x1="555" y1="312" x2="585" y2="312" stroke="#111111" stroke-width="2" />
<text x="640" y="300" font-family="Arial, sans-serif" font-size="11" fill="#111111">capacitor to chassis</text>
<text x="400" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Green = shield bond, ground symbol = chassis or equipotential bonding network</text>
</svg>

#### 4.5 Decision Flow

```mermaid
flowchart TD
    A["Select shield grounding scheme"] --> B{"Meshed equipotential bonding<br/>between both ends?"}
    B -- "Yes" --> C["Both ends, 360 degree, direct<br/>Also bond at cabinet entries"]
    B -- "No" --> D{"Can a parallel bonding conductor<br/>be installed?"}
    D -- "Yes" --> E["Install PBC, then both ends direct"]
    D -- "No" --> F{"Is high-frequency noise<br/>a concern?"}
    F -- "Yes" --> G["Hybrid: one end direct,<br/>other via capacitor, or use isolation / fiber"]
    F -- "No" --> H["One end at receiver for low-level analog<br/>or capacitor-coupled both ends"]
```

### 5. Shield Currents, Ground Loops, and the Parallel Bonding Conductor

When a shield is bonded at both ends, any potential difference $V_{GPD}$ drives a **loop current** in the shield:

$$I_{loop} = \frac{V_{GPD}}{Z_{shield} + Z_{earth\ path}}$$

Through the transfer impedance, this current induces $V_{induced} = I_{loop}\,Z_T\,\ell$ in the signal conductors. At power frequency this is largely common-mode, which the receiver's CMRR attenuates, but a large current can overheat a thin shield, and the induced voltage at higher harmonics can be significant.

**Parallel bonding conductor (PBC).** A conductor laid along the cable, bonded to the same equipotential points at each end, carries most of the equalizing current so that the shield does not. For two parallel paths, the current division follows:

$$\frac{I_{shield}}{I_{total}} = \frac{Z_{PBC}}{Z_{PBC} + Z_{shield}}$$

**Example:** a shield with $R = 2\ \Omega$ over 100 m and a 16 mm² copper PBC with $R \approx 0.11\ \Omega$ gives a shield share of $0.11/(0.11+2) \approx 5\%$, so the PBC carries about 95% of the current.

Practical rules:

- The PBC should have a cross-section considerably larger than the shield. Common installation guides recommend at least 6 to 16 mm² copper, or at least about 10 times the shield cross-section [Inference: values differ by guideline. Confirm with the project specification].
- Route the PBC **adjacent** to the cable, to keep the loop area small. A PBC far from the cable leaves a large loop that picks up magnetic fields and weakens the benefit.
- A bonded metal cable tray can act as a PBC when it is continuous and bonded at every joint.

### 6. Shielding at Connectors and Enclosures

#### 6.1 Connector Shields

A shielded connector system is a chain: cable shield → connector backshell → mating shell → device chassis. The weakest link sets the system's performance.

| Interface | Shield termination practice |
| --- | --- |
| **RJ45 shielded (industrial Ethernet)** | Braid contacts the metal shell around the full circumference. Verify that the shell's spring tabs contact the jack's shield. The mounted jack's shield must bond to the PCB chassis ground or the panel |
| **M12 (D-coded Ethernet, A-coded fieldbus)** | Metal coupling nut and body contact the shield. Ensure correct torque so the nut contacts the mating shell, and that the device's panel-mount connector is bonded to the housing |
| **D-sub (PROFIBUS DP, RS-232/485)** | Metalized or metal hood with a 360° clamp or compression ring. The shield must not terminate on a pin through a pigtail. PROFIBUS connectors have a clamp or contact feature to bond the shield to the connector housing |
| **Terminal block** | A shield terminal element with a direct contact to the DIN rail or the mounting plate, instead of a screw terminal with a wire |
| **Round (M23) motor and encoder connectors** | Shield bonded to the metal body through a clamp ring. Motor cable shield bonded 360° at the drive and at the motor |

#### 6.2 Enclosure Apertures

An aperture degrades the enclosure's shielding effectiveness. For a slot of maximum dimension $l$:

$$SE_{dB} \approx 20\log_{10}\left(\frac{\lambda}{2l}\right)$$

(valid for $l < \lambda/2$, with no shielding when $l \ge \lambda/2$). At 1 GHz, $\lambda = 30\ \text{cm}$, and a 1 cm slot gives about 23.5 dB. If several apertures are present, the SE reduces further in a way that depends on their number and spacing [Inference: first-order estimates].

Design guidance:

- Keep the maximum aperture dimension below $\lambda/20$ at the highest frequency of concern.
- Use **conductive gaskets, finger stock, or overlapping seams** at door and panel joints, with bare-metal mating surfaces.
- Use **honeycomb (waveguide-below-cutoff) vents** instead of large perforations for ventilation, since a long narrow tube attenuates fields below its cutoff.
- Treat cable entries and displays as apertures, and use EMC glands, filtered connectors, and conductive window materials as needed.

#### 6.3 Filtered Connectors and Feed-Through Elements

Where cables with unshielded or noisy wiring must enter, use **feed-through capacitors** or **filtered connectors** that bond to the enclosure wall at the entry. They divert conducted high-frequency noise to the enclosure before it penetrates, maintaining the shield boundary.

### 7. Shielding in Specific Industrial Applications

| Application | Shielding practice |
| --- | --- |
| **PROFIBUS DP (RS-485)** | Shielded twisted pair (type A cable). Shield bonded 360° at each station connector and at cabinet entries, with equipotential bonding along the bus. Avoid shield breaks at connectors. |
| **PROFINET, EtherNet/IP, EtherCAT (Industrial Ethernet)** | Shielded cable (S/FTP, SF/UTP, F/UTP) with shielded RJ45 or M12 connectors. Shield bonded at both ends, and at cabinet entries, with equipotential bonding. |
| **CAN / CANopen / DeviceNet** | Shielded twisted pair. Shield bonded per installation guidelines, commonly at each node's connector to the chassis, or at a single defined point depending on the specification and the bonding network. |
| **Analog 4–20 mA and 0–10 V** | Shielded twisted pair. Shield bonded at the receiver (control cabinet) end, or both ends with equipotential bonding, depending on bonding quality and local practice. |
| **Thermocouples and RTDs** | Shielded twisted pair, shield grounded at one point (typically the instrument end), with isolated inputs. |
| **VFD motor cable** | Symmetrical shielded motor cable (three phase conductors plus symmetrically arranged PE conductors, with an overall braid or foil+braid shield), shield bonded 360° at both the drive and the motor, to carry common-mode currents back to the drive. |
| **Encoder and resolver cables** | Individual pair shields plus an overall shield. Terminate the overall shield 360° at the drive or controller and the encoder housing, with individual shields connected according to the manufacturer's scheme. |
| **Power and signal cable crossing** | Shielded signal cable crossing at 90° with spacing, or running in a separate bonded metal trunking. |

Standards and installation guides (IEC 61918, EN 50174-2/-3, ISO/IEC 14763-2, the PROFIBUS and PROFINET installation guidelines, the ODVA EtherNet/IP planning and installation manual) define the details. Specifics vary by edition and by technology. Verify against the applicable document.

### 8. Cable Routing and Segregation

Shielding complements, but does not replace, good routing.

- **Segregate cable classes** (power, control, analog, data) with distance or metal separators. Segregation distances depend on shield quality, parallel length, and signal sensitivity. A shielded data cable in a bonded metal tray needs much less spacing than unshielded cable. [Inference: confirm distances against EN 50174-2 or the technology guideline].
- **Cross at 90°** where cables must cross, to minimize coupling.
- **Use bonded, continuous metal trays or conduits** as additional shielding, with all joints and splices bonded, and cover and lid contact maintained.
- **Route along the bonding structure** so the return path for common-mode current is close, minimizing loop area.
- **Avoid splitting a shielded cable** and bridging with unshielded segments. Each break is a leakage point.
- **Keep unshielded conductor length short** at the termination.

### 9. Verification and Measurement

| Method | What it shows |
| --- | --- |
| **Visual inspection** | Presence of 360° clamps, absence of pigtails, shield continuity at splices and junctions, damaged braid |
| **Four-wire milliohm bonding test** | DC resistance of shield-to-chassis connections and PBC continuity (commonly required in the low-milliohm range, per project specification) |
| **Shield continuity test** | Resistance of the shield end-to-end |
| **Clamp-on current measurement** | Power-frequency and broadband shield current. Persistent high current indicates a ground potential difference or ground loop |
| **Transfer impedance measurement (lab)** | $Z_T$ of a cable sample versus frequency, using triaxial or line-injection methods (IEC 62153-4-3, IEC 62153-4-4 for shielding of cables and connectors) |
| **Cable certification** | Cat5e/6/6A parameters including alien crosstalk and, for shielded systems, the shield continuity check offered by testers |
| **Near-field probe and spectrum analyzer** | Locate leaking apertures, poor terminations, and radiating cables |
| **Protocol error counters** | System-level check: CRC, FCS, CAN error counts compared before and after changes |

### 10. Worked Examples

#### 10.1 Example: Skin Depth and Foil Absorption

**Given:** 20 µm aluminum foil ($\sigma = 3.5\times10^{7}\ \text{S/m}$), frequency 10 MHz.

**Steps**

1. Skin depth: $\delta = 1/\sqrt{\pi f\mu_0\sigma} = 1/\sqrt{\pi\times10^{7}\times4\pi\times10^{-7}\times3.5\times10^{7}}$. The product under the root is $\pi\times10^{7}\times4\pi\times10^{-7} = 39.48$, times $3.5\times10^{7}$ gives $1.382\times10^{9}$, whose square root is about $3.72\times10^{4}$, so $\delta \approx 26.9\ \mu\text{m}$.
2. Thickness ratio: $t/\delta = 20/26.9 \approx 0.74$.
3. Absorption: $A = 8.686\times0.74 \approx 6.5\ \text{dB}$.

**Result:** at 10 MHz, 20 µm foil gives only about 6.5 dB of absorption loss. Its shielding of electric fields still comes mainly from **reflection loss**, which is much larger. The foil's SE is dominated by reflection for electric fields and by coverage and termination in a real cable. [Inference: B term and wave impedance effects not included].

#### 10.2 Example: Pigtail Impact on Shield Performance

**Given:** 30 mA of shield noise current at 50 MHz (for example induced from a nearby transmitter or a drive's edges), a cable terminated with a 4 cm pigtail (about 40 nH), versus a 360° clamp with about 2 nH of effective inductance.

**Steps**

1. Pigtail impedance: $2\pi\times50\times10^{6}\times40\times10^{-9} \approx 12.6\ \Omega$.
2. Voltage across the pigtail: $0.030\times12.6 \approx 0.38\ \text{V}$.
3. 360° clamp impedance: $2\pi\times50\times10^{6}\times2\times10^{-9} \approx 0.63\ \Omega$. Voltage: $0.030\times0.63 \approx 19\ \text{mV}$.
4. Ratio: $12.6/0.63 = 20$, which equals $26\ \text{dB}$ improvement.

**Result:** the 360° termination reduces the common-mode voltage injected at the shield boundary by roughly 26 dB for these assumed values. [Inference: inductance values are illustrative, since real values depend on geometry].

#### 10.3 Example: Hybrid Grounding Capacitor Selection

**Given:** 100 m cable between two buildings with 2 V of 50 Hz ground potential difference, and interference around 10 MHz. Select a capacitor for the remote end.

**Steps**

1. Choose $C = 10\ \text{nF}$.
2. At 50 Hz: $X_C = 1/(2\pi\times50\times10\times10^{-9}) \approx 318\ \text{k}\Omega$. The loop current is about $2/318{,}000 \approx 6\ \mu\text{A}$, negligible.
3. At 10 MHz: $X_C = 1/(2\pi\times10^{7}\times10^{-8}) \approx 1.6\ \Omega$ (ideal), so the shield is effectively grounded at the remote end for RF, as long as lead inductance is small. With 20 nH of lead inductance, $X_L = 2\pi\times10^{7}\times20\times10^{-9} \approx 1.26\ \Omega$, which partially cancels the reactance near resonance, so keep the leads as short as possible.
4. Select a capacitor rated for the expected surge and fault voltages (for example 1 kV or higher) and install it at the shortest possible distance from the shell bond.

**Result:** the capacitor blocks the power-frequency loop and keeps RF shield continuity. A lightning or surge event would still require SPDs and bonding for protection.

#### 10.4 Example: Python Shielding Calculators

```python
import math

MU0 = 4 * math.pi * 1e-7


def skin_depth(f_hz, sigma, mu_r=1.0):
    return 1.0 / math.sqrt(math.pi * f_hz * MU0 * mu_r * sigma)


def absorption_loss_db(t_m, f_hz, sigma, mu_r=1.0):
    return 8.686 * t_m / skin_depth(f_hz, sigma, mu_r)


def pigtail_impedance(l_h, f_hz):
    return 2 * math.pi * f_hz * l_h


def capacitor_reactance(c_f, f_hz):
    return 1.0 / (2 * math.pi * f_hz * c_f)


def induced_voltage(i_shield, zt_ohm_per_m, length_m):
    return i_shield * zt_ohm_per_m * length_m


def current_share(z_main, z_parallel):
    """Fraction of current in the 'main' branch (shield) vs parallel (PBC)."""
    y1, y2 = 1 / z_main, 1 / z_parallel
    return y1 / (y1 + y2)


def slot_se_db(wavelength_m, slot_m):
    if slot_m >= wavelength_m / 2:
        return 0.0
    return 20 * math.log10(wavelength_m / (2 * slot_m))


SIGMA_CU = 5.8e7
SIGMA_AL = 3.5e7

for f in (50, 10e3, 1e6, 100e6):
    print(f"Cu skin depth at {f:>11.0f} Hz: {skin_depth(f, SIGMA_CU) * 1e6:10.1f} um")

print(f"20 um Al foil absorption at 10 MHz: {absorption_loss_db(20e-6, 10e6, SIGMA_AL):.2f} dB")

z_pig = pigtail_impedance(40e-9, 50e6)
z_clamp = pigtail_impedance(2e-9, 50e6)
print(f"Pigtail 40 nH at 50 MHz: {z_pig:.1f} Ohm ; clamp 2 nH: {z_clamp:.2f} Ohm")
print(f"Improvement: {20 * math.log10(z_pig / z_clamp):.1f} dB")

print(f"10 nF at 50 Hz: {capacitor_reactance(10e-9, 50) / 1e3:.0f} kOhm ; "
      f"at 10 MHz: {capacitor_reactance(10e-9, 10e6):.2f} Ohm")

print(f"Induced voltage: {induced_voltage(0.05, 0.020, 20) * 1e3:.1f} mV")
print(f"Shield current share with PBC: {current_share(2.0, 0.108) * 100:.1f} %")
print(f"1 cm slot SE at 1 GHz: {slot_se_db(0.3, 0.01):.1f} dB")
```

**Output**

```text
Cu skin depth at          50 Hz:     9265.4 um
Cu skin depth at       10000 Hz:      661.1 um
Cu skin depth at     1000000 Hz:       66.1 um
Cu skin depth at   100000000 Hz:        6.6 um
20 um Al foil absorption at 10 MHz: 6.46 dB
Pigtail 40 nH at 50 MHz: 12.6 Ohm ; clamp 2 nH: 0.63 Ohm
Improvement: 26.0 dB
10 nF at 50 Hz: 318 kOhm ; at 10 MHz: 1.59 Ohm
Induced voltage: 20.0 mV
Shield current share with PBC: 5.1 %
1 cm slot SE at 1 GHz: 23.5 dB
```

### 11. Design and Installation Checklist

| Area | Checks |
| --- | --- |
| **Cable selection** | Shield type suited to frequency range and mechanical use (flexing, drag chain). Low transfer impedance up to the highest frequency of concern. Correct category and designation for Ethernet |
| **Shield termination** | 360° clamp or gland at every entry and connector. No pigtails. Bare-metal contact surfaces |
| **Grounding scheme** | Scheme chosen according to bonding quality. Both ends direct with meshed bonding or a parallel bonding conductor, otherwise hybrid or isolation |
| **Bonding network** | Cabinet frames, trays, and machine structures bonded at many points. Bonding resistance verified |
| **Continuity** | Shield continuous through splices, terminal blocks, and connectors. No breaks or unshielded gaps |
| **Enclosure** | Apertures minimized. Gaskets and honeycomb vents where needed. Filtered or EMC-glanded cable entries |
| **Routing** | Segregation of power and signal classes, 90° crossings, routing along bonded structures |
| **Interface compatibility** | Shielding scheme consistent with the fieldbus guideline (PROFIBUS, PROFINET, CAN, EtherNet/IP) |
| **Safety and protection** | Shield-bond capacitors rated for voltage and surge. SPDs at zone boundaries where required |
| **Verification** | Bonding resistance, shield current, error counters, and certification results recorded |
| **Maintenance** | Inspection for corrosion, loosened clamps, damaged shields, and mechanical wear |

### 12. Common Pitfalls

- Terminating a shield with a pigtail, and assuming the cable's shield quality compensates for it.
- Grounding the shield at one end only to cure hum, and removing high-frequency protection in an environment with drives or radio transmitters.
- Grounding a shield at both ends without equipotential bonding, creating a ground loop with large shield current.
- Using the drain wire alone as the shield connection when a 360° termination is required.
- Breaking the shield at junction boxes and terminal blocks, and reconnecting through unshielded wire.
- Leaving a long length of unshielded, untwisted conductor beyond the clamp.
- Painted or anodized mounting surfaces that prevent metal-to-metal contact for clamps and glands.
- Selecting foil-only shielded cable for a flexing application, which leads to cracked foil and degraded shielding.
- Using the shield as a signal return or as a power conductor, which injects signal current into the shield.
- Ignoring enclosure apertures, such as unused cable cutouts, ventilation grilles, and seams, which can leak more than the cable shields.
- Terminating the shield inside the enclosure far from the entry point, which lets interference current flow across the enclosure's interior.
- Assuming a shielded cable guarantees immunity, when the connectors, terminations, and bonding system are the usual weak points.

**Conclusion**

Shielding works by intercepting electric fields, diverting displacement currents, opposing magnetic flux through shield current, and reflecting and absorbing radiated waves. For real cables, the figure of merit is the transfer impedance, which depends on the shield construction (foil for high-frequency coverage, braid for low resistance, combined shields for broadband performance) and which is only realized when the shield is terminated correctly. A 360° termination at the cable entry diverts noise current to the enclosure before it penetrates, whereas pigtails, floating ends, and breaks in shield continuity destroy the benefit at high frequency. The grounding scheme (both ends, one end, hybrid, or multi-point) should follow from the quality of the equipotential bonding network, supplemented by parallel bonding conductors, capacitive coupling, or galvanic isolation where potential differences exist. Combined with proper segregation, enclosure aperture control, and verification by measurement, shielding becomes a repeatable engineering discipline instead of a source of mysterious intermittent faults.

**Related Topics**

- Cable Shield Types and Transfer Impedance Measurement
- Grounding, Bonding, and Meshed Equipotential Networks
- Ground Loops and Potential Equalization
- Parallel Bonding Conductors and Cable Tray Bonding
- EMC Glands, Shield Clamps, and Cabinet Entry Design
- Shielded Connector Systems (RJ45, M12, D-sub, M23)
- Enclosure Shielding, Gaskets, and Aperture Control
- Common Mode and Differential Mode Noise
- Segregation Distances and Cable Routing (EN 50174-2)
- VFD Motor Cable Installation and Output Filtering
- Galvanic Isolation and Fiber-Optic Links
- Surge, ESD, and Lightning Protection