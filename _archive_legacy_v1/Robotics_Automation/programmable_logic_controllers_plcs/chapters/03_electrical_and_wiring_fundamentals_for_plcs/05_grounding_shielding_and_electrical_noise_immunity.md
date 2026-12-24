## Grounding, Shielding, and Electrical Noise Immunity


Industrial control panels are electrically hostile environments. Variable frequency drives (VFDs), contactors, solenoids, welders, and switching power supplies all generate electromagnetic interference (EMI) that can corrupt analog signals, disrupt communications, cause phantom digital inputs, and even reset a PLC processor. PLC systems are engineered to tolerate a reasonable level of noise, but that immunity depends heavily on correct grounding, shielding, wire routing, and suppression practices in the installation. This reference covers the physics of noise coupling, grounding architecture, cable shielding, panel layout, surge and transient suppression, and diagnostic techniques.

*Behavior described here reflects general industry practice (IEEE 1100, IEC 61000 series, NFPA 70/NEC, and manufacturer installation guides). Always follow the specific installation manual for your PLC platform, and comply with local electrical codes, which take precedence.*

---

### Fundamentals of Electrical Noise

#### What Is Electrical Noise?

Electrical noise is any unwanted electrical signal that adds to, distorts, or interferes with the intended control signal. In a PLC context, noise is characterized by three elements: a **source** that generates it, a **coupling path** that transmits it, and a **victim** circuit that is affected by it. Effective noise control breaks at least one link in this chain.

$$\text{Noise Problem} = \text{Source} + \text{Coupling Path} + \text{Susceptible Receiver}$$

#### Common Noise Sources in Industrial Panels

| Source | Noise Type | Typical Frequency Content |
| --- | --- | --- |
| VFD / AC drive output | Fast-edge PWM, common-mode current | 2 kHz to 16 kHz carrier, harmonics into tens of MHz |
| Contactor / relay coil de-energizing | Inductive voltage spike | Broadband transient, up to kV |
| Solenoid valves | Inductive kickback | Broadband transient |
| Switching power supplies | Ripple and switching harmonics | 20 kHz to 1 MHz+ |
| Arc welders, plasma cutters | High-energy broadband RF | kHz to hundreds of MHz |
| Motor starting | Inrush and voltage sag | Low frequency, high magnitude |
| Lightning / utility switching | Surge (high-energy transient) | Microsecond rise-time |
| Radio transmitters, handheld radios | RF interference | 27 MHz to GHz |
| Electrostatic discharge (ESD) | Very fast transient | Nanosecond rise-time, tens of kV |

#### Noise Coupling Mechanisms

Noise travels from source to victim through four primary mechanisms:

1. **Conductive (galvanic) coupling**: noise travels through shared conductors, such as a common power supply, shared return path, or shared ground impedance.
2. **Capacitive (electric field) coupling**: a changing voltage on a source conductor injects current into a nearby conductor through the parasitic capacitance between them.
3. **Inductive (magnetic field) coupling**: a changing current in a source conductor induces a voltage in a nearby loop through mutual inductance.
4. **Radiated (electromagnetic) coupling**: high-frequency energy radiates through the air and is picked up by conductors acting as antennas.

**Capacitive coupling** noise current:

$$i_n = C_m \frac{dv}{dt}$$

where $C_m$ is the mutual capacitance between source and victim conductors and $\frac{dv}{dt}$ is the voltage slew rate of the source. Fast edges from VFD outputs make $\frac{dv}{dt}$ very large, so even a few picofarads of coupling can inject significant noise.

**Inductive coupling** induced voltage:

$$v_n = M \frac{di}{dt}$$

where $M$ is the mutual inductance between the source loop and the victim loop. Reducing loop area, increasing separation, and twisting conductors all reduce $M$.

#### Common-Mode vs. Differential-Mode Noise

- **Differential-mode noise** appears between the two conductors of a signal pair (signal and return). It adds directly to the measured signal.
- **Common-mode noise** appears equally on both conductors relative to ground or a reference. It becomes a problem when the receiver's common-mode rejection is limited or when an imbalance converts it into differential-mode noise.

Most PLC analog inputs use differential or isolated front ends to reject common-mode noise, quantified by the **Common-Mode Rejection Ratio (CMRR)**:

$$\text{CMRR (dB)} = 20 \log_{10}\left(\frac{A_d}{A_{cm}}\right)$$

where $A_d$ is the differential gain and $A_{cm}$ is the common-mode gain.

**Key Points**

- Noise problems require a source, a coupling path, and a susceptible receiver; break any one to solve the problem.
- Fast voltage edges (high $dv/dt$) drive capacitive coupling; fast current changes (high $di/dt$) drive inductive coupling.
- Common-mode noise is the dominant issue around VFDs and is best addressed by proper grounding, shielding, and cable selection.

---

### Grounding Fundamentals

#### Terminology: Safety Ground vs. Functional Ground

The word "ground" covers several distinct purposes that must not be confused:

| Term | Purpose | Typical Conductor |
| --- | --- | --- |
| **Equipment Grounding Conductor (EGC) / Protective Earth (PE)** | Personnel and fire safety; provides a low-impedance fault-current path so protective devices operate | Green or green/yellow conductor, sized per code |
| **Grounding Electrode Conductor (GEC)** | Bonds the system to earth electrodes | Bare or green conductor to ground rod or building steel |
| **Functional Earth (FE) / Signal Reference** | Noise reduction and signal reference; not a safety path | Often a short, wide braid or strap to the panel backplane |
| **DC Common / 0 V** | Return path for DC control circuits | Usually black or blue conductor; may or may not be earthed |
| **Chassis Ground** | Bonding of enclosures and metal frames | Direct bond to the panel backplane |

**Safety grounding is mandatory and governed by code.** Noise-immunity measures must never compromise the safety ground path.

#### Why Grounding Matters for Noise

A ground conductor is not an ideal zero-impedance path. At high frequencies, every conductor has inductance, and voltage develops across it whenever noise current flows:

$$V = L \frac{di}{dt}$$

A typical straight wire has an inductance of roughly $1\ \mu\text{H/m}$. A 1 m ground wire therefore presents an impedance of:

$$Z = 2\pi f L \approx 2\pi \times 10\ \text{MHz} \times 1\ \mu\text{H} \approx 63\ \Omega$$

at 10 MHz. This is why long, thin ground wires ("pigtails") are ineffective for high-frequency noise, and why wide, short braided straps and large-area metallic bonds are preferred.

#### Ground Potential Differences

Two grounded points, such as two buildings or two distant panels, are almost never at exactly the same potential. Differences arise from fault currents, unbalanced loads, lightning, and earth resistivity. A signal cable that connects two such points can carry **ground loop current**, which injects noise into the signal path.

#### Grounding Architecture Options

**Single-point (star) grounding.** All grounds return to one reference point. It avoids ground loops and is effective at low frequencies (below roughly 1 MHz), but the long conductors have high impedance at high frequency.

**Multi-point grounding.** Each circuit connects to the nearest ground plane through the shortest possible path. It is effective at high frequencies, and is the typical approach for a metal-backplane panel.

**Hybrid grounding.** Combines both approaches, with single-point behavior at low frequency and multi-point behavior at high frequency (for example, a shield connected directly at one end and through a capacitor at the other).

Typical industrial practice is a **multi-point bonded backplane** for chassis and shield bonding combined with a **single-point connection** of the backplane/PE system to the facility grounding system.

#### The Panel Ground System

```mermaid
flowchart TD
    A[Facility Earth Electrode / Building Steel] --> B[Main Panel PE Bus]
    B --> C[Control Panel PE Terminal Bar]
    C --> D[Bare Metal Backplane - Mounting Plate]
    D --> E[PLC Chassis / Rack Ground]
    D --> F[Power Supply PE Terminal]
    D --> G[VFD Chassis Ground]
    D --> H[Shield Bonding Clamps]
    D --> I[DIN Rail Ground Blocks]
    C --> J[Door and Enclosure Bond Straps]
```

**Best practices for the panel ground system:**

1. Use an **unpainted, bare-metal backplane** (galvanized or zinc-plated steel). Remove paint from mounting points or use star washers so the metal-to-metal bond is low impedance.
2. Bond the backplane to the PE terminal bar with a conductor sized per code; for noise purposes, a short, wide braided strap is better than a long round wire.
3. Mount PLC racks, power supplies, and drives directly to the backplane with bare metal contact.
4. Bond the enclosure door and side panels to the enclosure frame with braided straps, since hinges are unreliable ground paths.
5. Keep ground conductors as **short and direct** as possible.

#### Grounding Resistance Targets

Requirements vary by code, standard, and manufacturer. Commonly cited guidance includes:

- Many PLC vendors recommend a ground resistance (to earth) of **less than 5 ohms**, and sometimes **less than 1 ohm** for sensitive systems [Unverified: verify against the specific vendor manual, since values differ].
- NEC/NFPA 70 requires the grounding electrode system to comply with Article 250; a single rod electrode not measured at 25 ohms or less must be supplemented by an additional electrode.

**Fall-of-potential testing** is the standard method to measure earth electrode resistance.

#### Ungrounded and Floating Systems

Some systems, such as IT (isolated-terra) networks and certain DC control supplies, are intentionally left ungrounded or high-resistance grounded. In those cases, a ground fault does not immediately trip protection, so **ground fault detection** is required. The functional grounding of a 24 VDC supply is a design decision that should follow the PLC manufacturer's guidance.

#### Grounding the 24 VDC Control Supply

Two common approaches exist for a 24 VDC control supply:

| Approach | Description | Considerations |
| --- | --- | --- |
| **Grounded 0 V (negative)** | The 0 V terminal is bonded to the PE at a single point | Common in many regions; allows a single ground fault to be detected by fuse or protective device; reduces noise coupling |
| **Floating (ungrounded)** | Neither 24 V nor 0 V is bonded to earth | Tolerates a single ground fault without tripping; may be more susceptible to common-mode noise unless an isolation monitor is used |

Follow the PLC manufacturer's installation manual, since some analog modules and communication ports assume a specific grounding scheme.

**Key Points**

- Safety ground (PE) and functional ground serve different purposes; never remove or compromise PE for noise reasons.
- Wires have inductance, so short, wide, low-inductance bonds outperform long thin ones at high frequency.
- Use a bare-metal backplane with multi-point bonding for equipment, and a single-point connection to the facility ground.

---

### Ground Loops

#### What Is a Ground Loop?

A ground loop forms when a signal circuit is connected to ground at **two or more points** that are at different potentials. The potential difference drives current through the signal cable's shield or return conductor, which appears as noise in the signal.

$$I_{loop} = \frac{V_{ground\_diff}}{R_{loop}}$$

Ground loops are especially problematic when the ground potential difference contains 50/60 Hz components and their harmonics, which appear as **hum** on analog signals.

```mermaid
flowchart LR
    A[Sensor at Ground Point A] -- Signal Cable with Shield --> B[PLC Analog Input at Ground Point B]
    A -. Earth path .-> C((Earth))
    B -. Earth path .-> C
    C -. Potential difference drives loop current through shield .-> A
```

#### Symptoms of Ground Loop Problems

- Analog readings with a periodic 50/60 Hz ripple
- Offsets that change when nearby equipment starts or stops
- Communication errors on serial links, particularly RS-232 and RS-485 without isolation
- Readings that change when the shield is disconnected at one end

#### Ground Loop Remedies

1. **Ground the shield at one end only** (typically the receiver/PLC end) for low-frequency analog signals.
2. **Use galvanic isolation**: isolated analog input modules, signal isolators, isolated RS-485 transceivers, and optical or transformer isolation.
3. **Use differential inputs** rather than single-ended inputs.
4. **Use fiber-optic links** between buildings or widely separated grounds, since fiber provides complete galvanic isolation.
5. **Equalize potential** with a heavy equipotential bonding conductor run alongside the signal cable so most of the ground-difference current flows through it instead of the shield.

**Example: Identifying a Ground Loop**

A 4-20 mA transmitter reading shows a 60 Hz ripple of about 0.2 mA peak-to-peak. To test for a ground loop:

1. Disconnect the shield at the field (transmitter) end only and observe the reading.
2. If the ripple disappears, ground-loop current through the shield was the cause.
3. Leave the shield connected at the PLC end only, or add isolation, as a permanent fix.

**Output**

After the shield is lifted at the field end, the ripple falls to within the noise floor of the module. [Inference: results depend on the actual installation; a persistent ripple would indicate a different coupling mechanism such as inductive pickup from a nearby power cable.]

---

### Shielding

#### Purpose of Shielding

A shield is a conductive barrier around a cable or enclosure that reduces the coupling of electric fields (capacitive coupling) and, to a lesser degree, magnetic fields and radiated fields. It works in two ways:

1. **Electric-field shielding**: the shield intercepts capacitively coupled noise current and diverts it to ground rather than to the signal conductors.
2. **Magnetic and RF shielding**: at higher frequencies, currents induced in the shield produce opposing fields (eddy-current effect), and the shield also reflects and absorbs incident radiation.

#### Shielding Effectiveness

Shielding effectiveness (SE) is the ratio of the field strength without and with the shield:

$$SE\ (\text{dB}) = 20 \log_{10}\left(\frac{E_{incident}}{E_{transmitted}}\right)$$

Higher SE means better attenuation. Real cable shields lose effectiveness through poor terminations, gaps in coverage, and long unshielded pigtails.

#### Cable Shield Types

| Shield Type | Construction | Coverage | Best For |
| --- | --- | --- | --- |
| **Foil (aluminum-polyester) with drain wire** | Metallized foil wrapped around conductors, drain wire touches the foil | 100% (foil), but drain wire termination is a weak point | Low- to medium-frequency signals; cost-effective; instrumentation cables |
| **Braided (tinned copper)** | Woven copper strands | Typically 65% to 95% | Higher-frequency noise, flexing applications, better low-impedance grounding path |
| **Foil plus braid (combination)** | Both foil and braid layers | Approaching 100% with low impedance | High-noise environments, VFD output, high-speed communications |
| **Spiral/served shield** | Copper strands wound in a spiral | Around 90% | Audio and flexible cables; less effective at high frequency |
| **Armored / conduit** | Metallic armor or conduit enclosure | High | Mechanical protection with magnetic shielding when using steel conduit |

#### Shield Termination Methods

**Termination quality often matters more than shield type.** A high-quality shield terminated through a long "pigtail" wire loses most of its high-frequency effectiveness because the pigtail inductance dominates.

**Best practices:**

1. **360-degree termination**: use a shield clamp that contacts the entire circumference of the exposed shield, bonded directly to the grounded backplane at the point where the cable enters the panel.
2. **Minimize pigtail length**: if a drain wire must be used, keep it as short as possible.
3. **Bond at the entry point**: terminate the shield where the cable enters the enclosure, so noise current is diverted before entering the panel.
4. **Preserve shield continuity** through junction boxes and connectors using shielded connectors and continuous shield terminals.

#### One-End vs. Both-Ends Grounding

The question of whether to ground a shield at one end or both ends depends on the signal frequency and the ground-potential environment.

| Scenario | Recommended Approach | Rationale |
| --- | --- | --- |
| Low-frequency analog (4-20 mA, thermocouple, RTD), ground potential differences likely | Ground at one end only (usually the PLC/receiver end) | Avoids ground loop current in shield |
| High-frequency or digital signals, RF noise environment | Ground at both ends (or one end directly and the other through a capacitor) | The shield needs a low-impedance path at high frequency to work as an RF barrier |
| Long cable run with poor equipotential bonding | One end direct, other end via a small capacitor (hybrid grounding) | The capacitor blocks 50/60 Hz loop current but passes RF |
| Ethernet / fieldbus with specified shield rules | Follow the protocol standard (for example, PROFIBUS and EtherNet/IP cabling guidelines) | Protocols may specify both-ends grounding with equipotential bonding |
| VFD output (motor) cables | Ground shield at both ends with 360-degree termination | Provides the return path for common-mode current and contains radiated EMI |

[Inference: the one-end vs. both-ends decision is a trade-off; the best choice depends on the installation, and manufacturer documentation for the specific module or fieldbus should be treated as authoritative.]

#### Shield Termination Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" font-family="Arial, Helvetica, sans-serif">
<title>Shield Termination (svg_diagram)</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" />
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Shield Termination at Panel Entry (svg_diagram)</text>

<rect x="20" y="120" width="110" height="80" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="75" y="155" font-size="13" text-anchor="middle" fill="#111">Field Sensor</text>
<text x="75" y="175" font-size="11" text-anchor="middle" fill="#333">(shield open)</text>

<line x1="130" y1="150" x2="430" y2="150" stroke="#444" stroke-width="3" />
<line x1="130" y1="170" x2="430" y2="170" stroke="#444" stroke-width="3" />
<rect x="130" y="140" width="300" height="40" fill="none" stroke="#888" stroke-width="2" stroke-dasharray="6,4" />
<text x="280" y="132" font-size="12" text-anchor="middle" fill="#333">Twisted pair inside shield</text>

<rect x="430" y="60" width="270" height="220" fill="#f7f7f7" stroke="#333" stroke-width="2" />
<text x="565" y="80" font-size="13" font-weight="bold" text-anchor="middle" fill="#111">Control Panel</text>

<rect x="450" y="240" width="230" height="20" fill="#b0b0b0" stroke="#333" stroke-width="1" />
<text x="565" y="255" font-size="11" text-anchor="middle" fill="#111">Bare-metal backplane (PE bonded)</text>

<rect x="440" y="140" width="24" height="40" fill="#d9822b" stroke="#7a4500" stroke-width="2" />
<line x1="452" y1="180" x2="452" y2="240" stroke="#7a4500" stroke-width="3" />
<text x="452" y="205" font-size="11" fill="#7a4500" transform="rotate(90 452 205)" text-anchor="middle">short direct bond</text>
<text x="452" y="125" font-size="11" text-anchor="middle" fill="#7a4500">360° clamp</text>

<rect x="540" y="120" width="140" height="80" fill="#e6f4ea" stroke="#1e6b34" stroke-width="2" />
<text x="610" y="155" font-size="13" text-anchor="middle" fill="#111">PLC Analog</text>
<text x="610" y="175" font-size="13" text-anchor="middle" fill="#111">Input Module</text>
<line x1="464" y1="150" x2="540" y2="150" stroke="#444" stroke-width="3" />
<line x1="464" y1="170" x2="540" y2="170" stroke="#444" stroke-width="3" />


<text x="20" y="290" font-size="11" fill="#333">Shield bonded at PLC end only; field end left open to prevent ground loop current.</text>

</svg>

**Key Points**

- Shield termination quality (360-degree, short, low-inductance) matters as much as shield construction.
- Use one-end grounding for low-frequency analog signals in installations prone to ground potential differences, and both-ends grounding when high-frequency immunity or VFD containment is the priority.
- Never use the shield as a signal or power conductor.

---

### Twisted-Pair Cabling

Twisting the signal and return conductors together reduces **magnetic (inductive) coupling** because the loop area is minimized and adjacent twists have opposite orientation, so induced voltages in successive twists cancel.

- The tighter the twist (more twists per meter), the better the magnetic-field rejection.
- Twisted pair provides little protection against electric-field (capacitive) coupling by itself; a shield addresses that.
- **Shielded twisted pair (STP)** combines both benefits and is the standard for analog instrumentation and most fieldbus cabling.

The noise reduction from twisting depends on how well the two conductors are balanced with respect to the noise source. Untwisting long lengths at terminations (for example, more than about 25 mm or 1 inch) degrades performance, so keep terminations tidy.

---

### Wire Routing and Segregation

#### Cable Categories and Separation

Conductors are commonly grouped by their noise emission and susceptibility. Manufacturer guides (for example, the Rockwell Automation "Industrial Automation Wiring and Grounding Guidelines") use categories similar to the following:

| Category | Description | Examples |
| --- | --- | --- |
| **Category 1 (Power)** | High-power AC/DC conductors, noisy | AC power feeds, motor leads, VFD output cables, 480 V lines |
| **Category 2 (Control)** | Medium-power discrete control | 120/240 VAC control, 24 VDC discrete I/O to relays and solenoids |
| **Category 3 (Signal)** | Low-level and sensitive signals | Analog I/O, thermocouple, RTD, encoder, low-level DC signals |
| **Category 4 (Communications)** | Data links | Ethernet, fieldbus (PROFIBUS, DeviceNet), serial (RS-232/485) |

[Unverified: category definitions and exact separation distances vary by manufacturer and standard; consult the specific installation guide.]

#### General Routing Principles

1. **Separate noisy and sensitive cables** by physical distance; increased spacing reduces both capacitive and inductive coupling.
2. **Cross at right angles**: when a power cable and a signal cable must cross, cross them at 90 degrees to minimize coupled length.
3. **Use separate raceways, trays, or dividers**: metal dividers grounded at multiple points in cable trays provide additional isolation.
4. **Route cables close to grounded metal surfaces** (backplane, tray walls); a grounded plane under a cable reduces loop area and acts as a return path.
5. **Keep VFD output cables away from everything else**, and use shielded VFD cable.
6. **Avoid running signal wiring in parallel** with power wiring over long distances.

#### Typical Separation Guidance (Illustrative)

The following values are commonly seen in manufacturer guides, but they are **illustrative and vary by document**:

| Noisy Cable | Sensitive Cable | Typical Minimum Separation (Open Tray, No Divider) |
| --- | --- | --- |
| AC power < 20 A | Analog / signal | About 150 mm (6 in) |
| AC power 20 A to 100 A | Analog / signal | About 300 mm (12 in) |
| AC power > 100 A | Analog / signal | About 600 mm (24 in) |
| VFD output cable | Analog / signal | About 300 mm to 600 mm (12 in to 24 in), or in separate metal conduit |

[Unverified: exact values differ across vendors and standards; treat these as starting points and defer to the applicable installation manual.]

#### Panel Layout Zoning

Within an enclosure, physically separate functional zones:

```mermaid
flowchart LR
    subgraph Left["Power Zone (noisy)"]
        A[Main Disconnect]
        B[Contactors and Starters]
        C[VFDs and Drives]
        D[Power Transformer]
    end
    subgraph Middle["Control Zone"]
        E[24 VDC Power Supply]
        F[Relays and Terminal Blocks]
        G[Circuit Protection]
    end
    subgraph Right["Signal Zone (sensitive)"]
        H[PLC CPU and I/O Racks]
        I[Analog I/O Modules]
        J[Communication Modules]
    end
    Left --> Middle --> Right
```

**Layout recommendations:**

- Mount VFDs and contactors at one end of the panel, PLC and analog modules at the opposite end.
- Keep the PLC rack away from transformers, drives, and power contactors; distance reduces coupled fields.
- Route AC power wiring along one side or the top, and low-level signal wiring along the opposite side or bottom.
- Keep wire runs short; longer conductors pick up more noise.
- Use separate wiring ducts for power and signal conductors.

---

### VFD-Specific Noise Considerations

#### Why VFDs Are Major Noise Sources

A VFD's output stage uses fast-switching semiconductors (IGBTs) to produce a pulse-width-modulated waveform. The very fast edges ($dv/dt$ on the order of kV per microsecond) create:

- **Common-mode currents** that flow through motor winding capacitance and stray capacitances to ground and return via the ground system.
- **Radiated and conducted EMI** across a wide frequency band.
- **Reflected-wave voltage overshoot** on long motor cables, which stresses motor insulation.
- **Bearing currents** in the motor, which can damage bearings over time.

#### Mitigation Techniques

| Technique | Purpose |
| --- | --- |
| **Shielded, symmetrical VFD cable** (for example, three-phase conductors plus three symmetrical ground conductors within a shield) | Contains radiated EMI and provides a low-impedance common-mode return path |
| **360-degree shield termination at both ends** (drive and motor) | Completes the common-mode return path to the drive |
| **Short motor cable length** | Reduces reflected-wave voltage and radiated emission |
| **Line reactors / DC chokes (input side)** | Reduce harmonic current and mitigate supply-side disturbances |
| **Output (load) reactors or dV/dt filters** | Reduce edge rates and voltage overshoot on the motor cable |
| **EMC (RFI) input filters** | Reduce conducted emissions back onto the supply |
| **Common-mode chokes** | Attenuate common-mode current |
| **Sine-wave filters** | Produce near-sinusoidal output for very long cables or sensitive loads |
| **Separate routing** of motor cable from all signal wiring | Reduce coupling |
| **Shaft grounding rings / insulated bearings** | Mitigate bearing currents [Unverified: effectiveness depends on motor and application] |

Always follow the drive manufacturer's grounding and wiring instructions, since internal EMC filter grounding options (for example, jumpers or screws that connect filter capacitors to ground) can affect leakage current, noise performance, and compatibility with certain supply grounding schemes.

**Example: VFD Motor Cable Termination**

```plaintext
Drive enclosure
|
   +-- Motor cable (shielded, symmetrical)
|
|-- Phase conductors U, V, W  -> drive output terminals
|-- Symmetrical PE conductors -> drive PE terminal
|-- Shield -> 360-degree clamp bonded to backplane at drive
                    -> 360-degree clamp bonded to motor terminal box at motor
```

**Output**

With proper 360-degree bonding at both ends, common-mode current returns to the drive through the cable shield rather than through unintended paths (structural steel, PLC signal shields, or network cabling), which typically reduces observed noise on nearby analog and communication circuits. [Inference: actual reduction varies by installation.]

---

### Transient and Surge Suppression

#### Inductive Load Suppression

Coils of relays, contactors, and solenoids generate a large voltage spike when de-energized because the collapsing magnetic field forces current to continue flowing:

$$V_{spike} = L \frac{di}{dt}$$

This spike can reach hundreds or thousands of volts, damaging output modules and coupling into adjacent wiring. Suppression should be applied **directly across the coil**, as close to it as practical.

| Device | Where Used | Advantages | Considerations |
| --- | --- | --- | --- |
| **Flyback (freewheeling) diode** | DC coils | Very effective voltage clamp, low cost | Slows dropout of the coil (contact release delay); polarity must be correct |
| **Diode plus Zener** | DC coils | Faster dropout than a diode alone | Slightly higher clamp voltage |
| **RC snubber** | AC or DC coils | Works with both AC and DC; reduces dV/dt | Leakage current through the snubber can keep small loads energized |
| **Metal-oxide varistor (MOV)** | AC or DC coils | Clamps voltage at a defined level; fast | Degrades over repeated surges; may fail short |
| **Transient voltage suppressor (TVS) diode** | DC coils | Fast, precise clamping | Cost; requires correct selection |

**Example: DC Solenoid Flyback Diode**

For a 24 VDC solenoid driven by a transistor PLC output, place a diode across the coil with the cathode toward the positive supply side:

```plaintext
   +24V ------+-------------+
|             |
            [Coil]       [Diode]  (cathode to +24V, anode to coil low side)
|             |
   Output ----+-------------+
```

When the output turns off, the coil current recirculates through the diode instead of producing a large spike at the output.

**Conclusion (for coil suppression):** Suppress every inductive load at the source. Do not rely solely on the PLC output module's internal protection.

#### Surge Protective Devices (SPDs)

SPDs (also called TVSS or surge arresters) protect equipment from higher-energy transients on power and signal lines. They are applied in coordinated stages:

- **Type 1 / Type 2 SPDs** at the service entrance or distribution panel.
- **Point-of-use SPDs** near sensitive equipment, including on 24 VDC supplies and on analog or communication lines that leave the building or run outdoors.

Signal-line surge protectors should be installed at the point where the cable enters the enclosure, and bonded to the panel ground with a short, direct connection, since a long ground lead defeats the protection.

#### Power Line Conditioning

| Device | Function |
| --- | --- |
| **Isolation transformer** | Provides galvanic isolation and a defined neutral-ground bond; attenuates common-mode noise |
| **Line filter (EMI/RFI filter)** | Attenuates conducted high-frequency noise on the AC supply |
| **Constant-voltage transformer (CVT)** | Regulates voltage against sags and swells |
| **Uninterruptible power supply (UPS)** | Rides through outages and conditions supply for controllers |
| **Line reactor** | Limits inrush and harmonic current |

---

### PLC Power Supply and I/O Noise Considerations

#### Separate Supplies

Use **separate 24 VDC supplies** (or well-filtered, isolated branches) for:

- PLC CPU and logic
- Analog I/O and sensors
- Noisy loads such as solenoids, contactor coils, and motors

This prevents switching disturbances from the load supply from contaminating the logic and analog supplies.

#### Digital Input Noise

Discrete inputs can register false transitions from induced voltage on long parallel cable runs. Mitigations include:

- Keeping input wiring away from power cables
- Using **input filter time settings** on the module (a longer filter time rejects short noise pulses at the cost of response time)
- Using **bleeder (load) resistors** across the input when leakage from a sensor or induced AC creates a residual voltage that holds the input on
- Using shielded cable for long runs

#### Analog Input Noise

Analog signals are the most noise-sensitive I/O. Best practices:

- Use **current-loop signals (4-20 mA)** in preference to voltage signals over long distances, because current loops are inherently more noise-immune and the 4 mA live zero allows broken-wire detection.
- Use **shielded twisted-pair cable**, terminated per the module manufacturer's instructions.
- Use **differential or isolated input modules**.
- Apply **module-level filtering** (for example, 50/60 Hz notch filters and configurable averaging) available in many analog modules.
- Apply **software filtering** (moving average or low-pass filter) as a last layer, remembering it adds response delay.

A simple first-order low-pass filter in software:

$$y[n] = y[n-1] + \alpha \,(x[n] - y[n-1]), \quad 0 < \alpha \leq 1$$

where $x[n]$ is the raw sample, $y[n]$ is the filtered output, and a smaller $\alpha$ yields stronger filtering with more lag.

**Example: Structured Text Low-Pass Filter**

```plaintext
// IEC 61131-3 Structured Text - first-order low-pass filter
// Alpha between 0.0 and 1.0; smaller = smoother but slower
FUNCTION_BLOCK FB_LowPass
VAR_INPUT
    rInput  : REAL;   // raw analog value (scaled)
    rAlpha  : REAL := 0.1;
END_VAR
VAR_OUTPUT
    rOutput : REAL;
END_VAR
VAR
    bInit   : BOOL := FALSE;
END_VAR

IF NOT bInit THEN
    rOutput := rInput;   // seed on first scan
    bInit   := TRUE;
ELSE
    rOutput := rOutput + rAlpha * (rInput - rOutput);
END_IF
END_FUNCTION_BLOCK
```

**Output**

For a steady 12.0 mA signal with superimposed spikes, the filtered value converges toward 12.0 mA and attenuates short excursions. [Inference: exact response depends on scan time and $\alpha$; behavior may vary with the PLC platform's timing and REAL-type handling.]

#### Communication Network Noise

- Use **shielded twisted-pair** (industrial Ethernet, PROFIBUS, RS-485) cable rated for the protocol.
- Use **isolated transceivers** for RS-485/RS-232 across areas with ground potential differences.
- Observe **termination resistor** requirements (for example, RS-485 line termination) to prevent reflections.
- Use **fiber-optic** cable between buildings, across high-noise areas, or where lightning exposure is possible.
- Keep communication cabling in a separate raceway from power and VFD cables.
- Follow protocol-specific rules for shield grounding (PROFIBUS and industrial Ethernet installation guides typically specify shield bonding rules).

---

### Enclosure-Level Noise Control

- **Metal enclosures** provide shielding against radiated fields; ensure continuous bonding between panels, doors, and gland plates.
- Use **EMC-rated cable glands and cable entry plates** so that shields bond to the enclosure at the point of entry.
- Use **conductive gaskets** where enclosure seams must maintain shielding continuity.
- Avoid **slots and apertures** that approach a significant fraction of a wavelength of the noise frequency, because they leak radiated energy.
- Where door-mounted devices such as HMIs or pushbuttons are used, shield or filter their wiring at the door penetration.
- Keep the **enclosure door closed** during normal operation; open doors expose sensitive electronics to radiated fields, including from handheld radios.

---

### Electrostatic Discharge (ESD) Precautions

ESD from personnel can damage PLC electronics or trigger spurious resets. Recommended practices:

- Use a **wrist strap** or ESD-safe workstation when handling modules.
- Touch a grounded metal surface before handling modules.
- Store modules in **antistatic bags**.
- Avoid handling terminals or backplane connectors unnecessarily.
- Maintain adequate humidity in dry environments where practical.

ESD immunity of PLC equipment is usually specified per IEC 61000-4-2 test levels (contact and air discharge) [Unverified: specific test levels differ by product; refer to the product datasheet].

---

### Standards and Regulatory Context

| Standard / Guide | Scope |
| --- | --- |
| **NFPA 70 (NEC), Article 250** | Grounding and bonding requirements (North America) |
| **IEC 60364** | Low-voltage electrical installations, including earthing |
| **IEC 60204-1** | Electrical equipment of machines, including protective bonding |
| **IEC 61000 series** | Electromagnetic compatibility (immunity and emission testing methods and limits) |
| **IEC 61131-2** | PLC equipment requirements and tests, including EMC immunity |
| **IEEE 1100 (Emerald Book)** | Powering and grounding electronic equipment |
| **IEEE 518** | Guide for controlling noise from industrial power equipment |
| **Manufacturer wiring and grounding guides** | Platform-specific grounding and shielding requirements |

Compliance with **electromagnetic compatibility (EMC)** directives (such as the EU EMC Directive with CE marking) typically requires that equipment meet both emission and immunity limits, and machine builders remain responsible for the installed system's EMC performance.

---

### Troubleshooting Noise and Grounding Problems

#### Systematic Approach

```mermaid
flowchart TD
    A[Observe symptom: erratic I/O, comms errors, resets] --> B{Correlates with a specific event or machine?}
    B -- Yes --> C[Identify likely noise source: VFD, contactor, welder]
    B -- No --> D[Check power quality and supply voltage]
    C --> E[Inspect routing and separation from the source]
    D --> E
    E --> F[Inspect grounding: bonds, shield terminations, ground continuity]
    F --> G{Ground loop suspected?}
    G -- Yes --> H[Test lifting shield at one end; add isolation]
    G -- No --> I[Check suppression on inductive loads]
    H --> J[Re-test]
    I --> J
    J --> K{Resolved?}
    K -- No --> L[Measure with oscilloscope or power quality analyzer]
    K -- Yes --> M[Document fix]
    L --> E
```

#### Diagnostic Tools

| Tool | Use |
| --- | --- |
| **Digital multimeter (DMM)** | Verify continuity of ground conductors, measure AC voltage between ground points (a significant AC voltage between two "grounds" indicates a ground potential difference) |
| **Oscilloscope** | Visualize noise on signals and supplies; use differential probes for accurate common-mode measurements |
| **Clamp-on ammeter (true-RMS)** | Measure current on shields and ground conductors to detect ground loop current |
| **Power quality analyzer** | Capture sags, swells, harmonics, and transients on the AC supply |
| **Ground resistance tester** | Measure earth electrode resistance (fall-of-potential method) and bonding continuity |
| **Insulation resistance tester (megohmmeter)** | Detect insulation degradation and ground faults (de-energized circuits only, following safety procedure) |
| **Spectrum analyzer / near-field probes** | Identify frequency content and locate radiated noise sources |

**Safety:** Perform electrical measurements only with appropriate PPE, qualified personnel, and lockout/tagout procedures where required. Never disconnect a safety ground to "test" a noise problem.

#### Common Symptoms and Likely Causes

| Symptom | Likely Cause | First Checks |
| --- | --- | --- |
| 50/60 Hz ripple on analog input | Ground loop, or inductive pickup from AC wiring | Shield grounding, cable separation |
| Analog reading jumps when a VFD or motor starts | Common-mode noise, poor VFD cable shielding or bonding | VFD cable termination, routing |
| Random digital input flicker | Capacitive/inductive coupling, missing suppression | Input filter time, cable routing, coil suppression |
| PLC resets or faults intermittently | Supply disturbance, ground potential rise, ESD, radiated EMI | Power supply health, grounding, enclosure integrity |
| Communication errors on a fieldbus | Poor shielding, missing termination, ground loop | Cable type, shield bonding, termination |
| Output module failure (repeated) | Inductive kickback without suppression | Coil suppression devices |
| Problems appear after new equipment installation | New noise source or altered ground path | Review recent changes |

#### Worked Example: Diagnosing an Erratic Analog Level Transmitter

**Symptoms:** A tank level transmitter (4-20 mA) reading fluctuates by about 3% whenever a nearby pump on a VFD accelerates.

**Steps:**

1. Confirm correlation: log the level signal while cycling the pump. Fluctuations align with VFD ramping.
2. Inspect routing: the transmitter cable shares a cable tray with the VFD motor cable.
3. Inspect shielding: the motor cable is unshielded, and the transmitter shield is grounded at both ends with a pigtail.
4. Corrective actions:
   - Replace the motor cable with shielded symmetrical VFD cable, terminated 360 degrees at both ends.
   - Move the transmitter cable to a separate tray, or add a grounded metal divider.
   - Terminate the transmitter shield at the PLC end with a short, direct bond, and open the field end if ground loop current is present.
   - Enable the analog module's input filter.
5. Re-test under the same pump cycling.

**Output**

The level reading stabilizes within the transmitter's normal accuracy band during pump ramping. [Inference: results depend on the installation; if fluctuation persists, measure with an oscilloscope to determine whether the noise is common-mode or differential.]

---

### Best Practices Checklist

**Grounding**

- Bond the PLC backplane and equipment to a bare-metal mounting plate, with clean metal-to-metal contact.
- Connect the panel PE system to the facility ground at a single, code-compliant point.
- Use short, wide, low-inductance bonds for high-frequency grounding; avoid long thin ground wires.
- Never compromise safety grounding for noise reduction.

**Shielding**

- Use shielded twisted-pair cable for analog, encoder, and communication signals.
- Terminate shields with 360-degree clamps at the panel entry point.
- Choose one-end or both-ends grounding based on signal type and the installation's ground-potential environment, following manufacturer guidance.

**Routing**

- Separate power, control, signal, and communication cabling by category and distance.
- Cross noisy and sensitive cables at right angles.
- Keep VFD output cables isolated from all other wiring.

**Suppression**

- Suppress every inductive load (coils, solenoids) at the load.
- Install SPDs at power entry and on signal lines that leave the building.
- Use line reactors, EMC filters, and dV/dt filters with VFDs as recommended.

**Power**

- Use separate, filtered 24 VDC supplies for logic, analog, and noisy loads.
- Consider isolation transformers, line filters, and UPS units where power quality is poor.

**Maintenance**

- Periodically inspect ground connections for corrosion and loosening.
- Re-test ground resistance at intervals appropriate to the site.
- Document grounding and shielding schemes in the panel drawings.

**Conclusion**

Reliable PLC operation in electrically noisy environments depends less on any single device than on a coherent, layered strategy: a low-impedance, well-bonded grounding system; properly terminated shielded cabling; disciplined wire segregation and panel layout; suppression at the noise source; and clean, isolated power. Noise problems that appear mysterious are usually traced to a break in one of these layers, most often shield terminations, ground loops, missing suppression, or poor cable separation. Because installation specifics and manufacturer requirements differ, treat the values and practices here as general guidance and defer to the applicable product manuals and electrical codes.

---

**Related Topics**

- Isolation techniques for analog and digital I/O (optocouplers, transformer isolation, signal isolators)
- Power supply selection, sizing, and redundancy for PLC systems
- Surge protection coordination and lightning protection zones
- EMC compliance testing (IEC 61000-4 series) and CE marking
- Industrial network cabling: PROFIBUS, PROFINET, EtherNet/IP, and Modbus RTU installation rules
- Panel design and layout best practices, including thermal management
- Analog signal conditioning: filtering, scaling, and calibration
- Harmonic mitigation and power quality analysis
- Hazardous-area wiring, intrinsic safety barriers, and their grounding requirements
- Predictive maintenance using power quality and noise monitoring