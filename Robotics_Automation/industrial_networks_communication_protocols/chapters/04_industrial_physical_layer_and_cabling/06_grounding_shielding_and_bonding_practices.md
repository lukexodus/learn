## Grounding, Shielding, and Bonding Practices


### Overview

Grounding, shielding, and bonding are the three interlocking disciplines that keep industrial communication links reliable in electrically hostile plants. Variable-frequency drives (VFDs), contactors, welders, switching power supplies, and radio transmitters generate conducted and radiated interference. Long cable runs between buildings and machines pick up ground-potential differences. Without a deliberate design, these effects produce CRC errors, dropped fieldbus nodes, corrupted analog values, and damaged interface hardware.

- **Grounding (earthing)** connects a circuit or enclosure to the earth reference. It serves two distinct purposes: *protective earthing* for personnel safety and fault-current clearing, and *functional earthing* for noise reduction and signal reference.
- **Bonding** joins conductive parts (enclosures, cable trays, machine frames, structural steel) so that they sit at the same potential and provide low-impedance return paths for high-frequency currents.
- **Shielding** encloses conductors in a conductive barrier (foil, braid, or both) that intercepts electric-field coupling and, with proper termination, carries interference currents to ground instead of into the signal pair.

**Key Points**

- Safety earthing is governed by electrical codes (for example IEC 60364, NFPA 70/NEC, IEC 60204-1 for machinery). Communication-oriented practices such as shield termination follow IEC 61918, IEC 61784-5, and the installation guidelines of each protocol. Code and safety requirements always take priority over noise-reduction preferences.
- A shield only works if it is terminated correctly. A 360° low-impedance termination at high frequency matters far more than the DC resistance of the drain wire.
- Bonding is not the same as grounding. A mesh of low-impedance bonds gives high-frequency noise currents a controlled path, whereas a single long ground conductor behaves as an inductor and does very little above a few hundred kilohertz.
- Ground loops between separately earthed buildings can be eliminated altogether by using fiber or galvanically isolated interfaces.

### Core Concepts

| Term | Definition |
| --- | --- |
| **Protective Earth (PE)** | Conductor that connects exposed metal parts to the earthing system so that fault current trips protective devices and touch voltages stay safe |
| **Functional Earth (FE)** | Earth connection used for EMC, filtering, or signal reference, not for safety |
| **Equipotential bonding** | Electrical connection of conductive parts that brings them to substantially the same potential |
| **Common bonding network (CBN)** | Set of interconnected metallic structures that form a mesh of low-impedance bonds |
| **Ground loop** | Closed conductive path formed by two or more earth connections, through which a voltage difference drives circulating current |
| **Ground potential difference (GPD)** | Voltage between two earth points, caused by fault currents, lightning, or leakage currents |
| **Common-mode (CM) noise** | Noise voltage that appears equally on both conductors relative to ground |
| **Differential-mode (DM) noise** | Noise voltage between the two conductors of a pair |
| **Transfer impedance ($Z_T$)** | Measure of shield quality; the ratio of the voltage induced on the inner conductors to the current flowing on the shield, per unit length |
| **Coupling attenuation** | Combined measure of shield and balance quality for twisted-pair cable, expressed in dB |
| **Screening effectiveness** | How well a shield reduces coupling between the outside environment and the inside conductors |
| **Pigtail** | Short wire used to connect a shield to a ground point; adds inductance and degrades high-frequency performance |
| **Galvanic isolation** | Separation of circuits so that no direct conductive path exists (transformer, optocoupler, capacitive isolator, fiber) |
| **TN / TT / IT systems** | Low-voltage earthing system types classified by how the supply source and the loads are earthed |

### Noise Coupling Mechanisms

Understanding how noise gets into a circuit determines which countermeasure applies.

| Mechanism | Description | Typical Source | Primary Countermeasure |
| --- | --- | --- | --- |
| **Conductive (common impedance)** | Two circuits share a return path; current from one creates a voltage drop seen by the other | Shared ground conductors, shared power supplies | Separate returns, star grounding for low-frequency signals, bonding mesh |
| **Capacitive (electric field)** | Changing voltage on a nearby conductor couples through stray capacitance | Motor cables, switching nodes | Shielding, separation, twisted pair |
| **Inductive (magnetic field)** | Changing current in a nearby conductor induces voltage in the loop | Motor and power cables, busbars | Twisted pair, small loop area, separation, magnetic shielding, conduit |
| **Radiated (far field)** | Electromagnetic waves induce voltage on cables acting as antennas | Radio transmitters, welders, arcs | Shielding, filtering, short cables |
| **Ground loop** | GPD between two earth points drives current through the cable shield or signal ground | Separate building earths, fault currents | Isolation, equipotential bonding, fiber |

The voltage induced in a loop by a magnetic field follows Faraday's law:

$$V_{ind} = -\frac{d\Phi}{dt} = -A\,\frac{dB}{dt}$$

where $A$ is the loop area and $B$ is the magnetic flux density. Reducing the loop area, for example by twisting the pair, directly reduces induced noise.

The capacitive coupling current into a victim conductor from an aggressor with voltage change $dV/dt$ through stray capacitance $C_s$ is:

$$I_{noise} = C_s \frac{dV}{dt}$$

A VFD output with a 5 kV/µs edge rate and a 10 pF stray capacitance therefore injects about 50 mA of transient current, which is substantial for an analog input with a 250 Ω sense resistor (about 12.5 V).

### Grounding Systems

#### Protective Earthing and Supply Systems

The supply earthing type affects where fault and leakage currents flow.

| System | Source Earth | Load Earth | Notes for Communication Networks |
| --- | --- | --- | --- |
| **TN-S** | Earthed at source | Separate PE and N conductors throughout | Cleanest for EMC; PE carries no normal load current |
| **TN-C** | Earthed at source | Combined PEN conductor | Load current in PEN flows through structural steel and shields, causing noise; generally avoided within installations with sensitive electronics |
| **TN-C-S** | Earthed at source | PEN splits to PE and N at the service entrance | Common in utilities; make the split once only, at the origin |
| **TT** | Earthed at source | Independent local earth electrode | Higher earth-loop impedance; usually requires RCDs; GPD between buildings is more likely |
| **IT** | Isolated or high-impedance earth | Local earth electrode | Insulation monitoring required; continuity of supply during first fault |

Communication-network installation guidance (IEC 61918) assumes a TN-S style arrangement inside the plant wherever practical, because it avoids operating currents on the bonding network.

#### Grounding Strategies for Electronics

Three classical approaches exist. Their suitability depends on frequency.

| Strategy | How It Works | Best For | Weakness |
| --- | --- | --- | --- |
| **Single-point (star) ground** | All grounds meet at one point; no loops | Low-frequency analog (below about 1 MHz), audio, sensors | Long conductors become high impedance at high frequency |
| **Multipoint (mesh) ground** | Each circuit grounds to the nearest low-impedance plane or structure | High-frequency digital, Ethernet, drives | Ground loops are possible at low frequency unless GPD is small |
| **Hybrid** | Single-point at low frequency, multipoint at high frequency (capacitor coupling) | Mixed systems with sensitive analog and fast digital | More components and careful design |

A rule of thumb sometimes quoted is that single-point grounding works when conductor length is under $\lambda/20$ at the highest relevant frequency; above that, use multipoint bonding [Inference: exact thresholds depend on the application and acceptable emissions].

The inductive reactance of a ground conductor rises with frequency:

$$Z = R + j\omega L \approx R + j\,2\pi f L$$

A 1 m wire has roughly 1 µH of inductance. At 10 MHz its reactance is about 63 Ω, much higher than its DC resistance of a few milliohms. This is why long green-yellow earth wires do not stop high-frequency noise and why flat, wide bonding straps and meshes are used instead.

For a flat strap or wide conductor, the inductance per unit length is lower than that of a round wire of the same cross-section, and a length-to-width ratio of 5:1 or less is a common goal for bonding straps [Inference: guideline used in EMC practice; verify against the site standard].

### Bonding Practices

Bonding creates a **common bonding network** of low-impedance, metal-to-metal connections.

**Key Points**

1. **Bond all conductive structures** (cabinet frames, machine bases, cable tray, conduit, structural steel, mounting plates) to the local bonding network.
2. **Use paint-free, clean contact surfaces.** Remove paint, anodizing, or oxidation at bonding points; use star or tooth washers, or conductive gaskets. Protect with an anti-corrosion coating after assembly.
3. **Use wide, short conductors.** Braided straps or flat copper are preferred to round wire at high frequencies.
4. **Bond cable trays continuously.** Metal trays should be electrically continuous with bonding jumpers across joints and bonded at both ends and at intervals.
5. **Use large-area surfaces.** Mount DIN rails, drives, switches, and power supplies directly on an unpainted, bonded metal backplane.
6. **Keep the PE and functional bonding networks coordinated.** Never use the signal shield as a substitute for a protective conductor. In IEC 60204-1 and NEC practice, the PE conductor must be sized for fault current, while the shield only carries small currents.
7. **Avoid mixing dissimilar metals** without corrosion protection (galvanic corrosion), particularly aluminum and copper in damp or outdoor sites.

#### Equipotential Bonding Between Buildings

When two structures have separate earth electrodes, a fault or lightning strike raises one earth relative to the other by hundreds or thousands of volts, and the communication cable becomes the only link between them. Options:

| Approach | Description | Trade-offs |
| --- | --- | --- |
| **Fiber optic link** | Dielectric cable with no conductive path | Best isolation; requires media converters or SFPs |
| **Parallel equipotential conductor** | Heavy bonding conductor or mesh run alongside the cable | Reduces loop current; cost of trenching; inductive coupling still exists |
| **Galvanic isolation** | Isolated RS-485 transceivers, transformer-coupled Ethernet, isolated I/O | Isolation rating limits (for example 1.5–2.5 kV); does not remove surge threat completely |
| **Shield grounded at one end** | Break the loop by grounding only one shield end | Poor high-frequency shielding; leaves the other end floating |
| **Surge protection devices (SPD)** | Suppress transient overvoltage at each end | Does not eliminate steady-state GPD |

Guidance in IEC 61918 and vendor installation guides recommends fiber or equipotential bonding of low-impedance for any link between separately earthed structures.

### Cable Shielding

#### Shield Constructions

| Type | Construction | Strengths | Weaknesses | Typical Designation (ISO/IEC 11801) |
| --- | --- | --- | --- | --- |
| **Foil (F)** | Aluminum-polyester foil, 100% coverage | Good high-frequency shielding, thin | Fragile, high DC resistance, needs drain wire, poor at low frequency | F/UTP, U/FTP |
| **Braid (S)** | Tinned or bare copper braid, typically 60–90% coverage | Low DC resistance, good low-frequency and mechanical performance | Coverage gaps allow high-frequency leakage | S/UTP, SF/UTP |
| **Foil plus braid (SF)** | Both layers | Broadband effectiveness, low transfer impedance | Larger, stiffer, more costly | SF/UTP, S/FTP |
| **Individually foil-shielded pairs (U/FTP, S/FTP)** | Each pair has its own foil | Excellent alien/inter-pair crosstalk suppression | More costly termination | S/FTP for Cat6A/7 |
| **Spiral (served) shield** | Copper wires wound helically | Flexible for moving cable | Inductance at high frequency | Audio and flex cable |
| **Conduit or solid tube** | Metallic pipe | Best magnetic-field shielding (steel), very robust | Cost, weight, less flexibility | Not a cable construction |

The designation format is **overall shield / pair shield + twisted pair**: for example, `SF/UTP` means an overall foil plus braid over unshielded pairs, and `S/FTP` means an overall braid over individually foil-shielded pairs.

Industrial Ethernet cable is commonly S/FTP, SF/UTP, or F/UTP. PROFINET cable types A, B, and C use foil and braid shielding with flex rating variations.

#### Shield Effectiveness

Shield performance at high frequency is described by the **transfer impedance**:

$$Z_T = \frac{V_{induced,inner}}{I_{shield}\cdot \ell}\quad(\Omega/\text{m})$$

A lower $Z_T$ means a better shield. Braid shields give low $Z_T$ at low frequency (dominated by DC resistance) but rise at high frequency due to hole inductance, whereas foil shields have higher DC resistance but stay flat at high frequency. Combined foil-plus-braid gives low $Z_T$ over a wide band.

Shielding effectiveness (SE) in decibels is often written as:

$$SE = 20\log_{10}\left(\frac{E_{without}}{E_{with}}\right)\ \text{dB}$$

with an analogous form for magnetic fields.

Skin depth $\delta$ determines how thick a shield must be at a given frequency:

$$\delta = \sqrt{\frac{2}{\omega\mu\sigma}} = \frac{1}{\sqrt{\pi f \mu \sigma}}$$

For copper at 1 MHz, $\delta \approx 66\ \mu m$, so a thin foil suffices for absorption of electric fields at high frequency, while low-frequency magnetic fields (50/60 Hz) penetrate copper foil easily and need high-permeability steel or physical separation.

#### Twisted Pair Is Also a Shield

The twist keeps the pair balanced and shrinks the loop area, so magnetic pickup on each half-twist cancels the neighbor's. Balanced differential signaling (Ethernet, RS-485, CAN) rejects common-mode noise. **Shielding and twisting are complementary**: the shield addresses electric-field and radiated coupling, and the twist addresses magnetic-field and common-mode coupling. A damaged twist (for example, from untwisting too much length at a connector) degrades noise immunity even in shielded cable.

Untwist no more than the connector datasheet allows, typically less than 13 mm (0.5 in) for Cat5e and less for Cat6A.

### Shield Termination

Termination quality decides real-world shield performance.

#### Termination Methods

| Method | Description | High-Frequency Performance | Comments |
| --- | --- | --- | --- |
| **360° clamp or gland** | Shield contacts the enclosure or connector shell around the full circumference | Excellent | Preferred at cabinet entry and connector shells |
| **Shield clamp on grounded rail** | Clamp presses shield braid onto a bonded metal bar close to the entry point | Very good | Standard in cabinets; remove outer jacket locally |
| **EMC cable gland** | Metal gland with integral shield contact | Very good | Common for panel and machine entries |
| **Connector with integral shield contact** | Shielded RJ45, M12 or D-Sub with metal shell and shield spring | Good to excellent | Must bond shell to device chassis |
| **Pigtail (drain wire)** | Shield twisted into a wire and connected to a terminal | Poor above about 1–10 MHz | Avoid for high-frequency systems; acceptable for very low-frequency analog only when other methods are unavailable |
| **Capacitive termination (RC or ceramic capacitor to earth)** | Shield is DC-isolated but AC-grounded via capacitor | Good at high frequency, blocks 50/60 Hz loop current | Used at one end to combine loop-breaking with HF shielding |

A pigtail of length $\ell$ adds series inductance of roughly $L \approx 10\text{–}20\ \text{nH/cm}$. At 30 MHz, 5 cm of pigtail (about 75 nH) presents $Z \approx 2\pi\times 30\times10^{6}\times 75\times10^{-9} \approx 14\ \Omega$, which is far higher than a proper 360° connection of a few milliohms.

#### One-End vs. Both-End Shield Grounding

This is the most commonly misunderstood decision in industrial wiring.

| Configuration | Advantage | Disadvantage | Typical Use |
| --- | --- | --- | --- |
| **Shield grounded at both ends** | Effective against electric, magnetic, and radiated noise at high frequency; shield carries induced current which cancels part of the field | Ground loops if GPD exists; circulating current at 50/60 Hz and harmonics | Ethernet, PROFIBUS, PROFINET, EtherCAT inside a well-bonded plant |
| **Shield grounded at one end** | No low-frequency loop current | Limited high-frequency protection (shield acts as an antenna above about $\lambda/20$ of the cable length); leaves the other end floating | Low-frequency analog signals, audio, situations with large GPD and no bonding |
| **Hybrid (one end direct, other end via capacitor)** | Blocks low-frequency loop current, provides high-frequency grounding | Capacitor choice and voltage rating matter | Analog instrumentation, long cables between separate earths |

Current best practice in industrial communications (IEC 61918, PROFIBUS and PROFINET installation guides) is **both ends grounded, supported by a low-impedance equipotential bonding network** along the whole cable route. If bonding is poor, fix the bonding rather than lifting the shield. Where the GPD can be large or bonding is impractical, use fiber, isolation, or the hybrid method.

The current $I_{loop}$ in a shield loop for a potential difference $V_{gpd}$ is:

$$I_{loop} = \frac{V_{gpd}}{R_{shield} + R_{bond}}$$

If $V_{gpd} = 2$ V and a shield of 20 mΩ/m over 100 m gives $R_{shield} = 2\ \Omega$, then $I_{loop} \approx 1$ A, enough to cause heating, noise, and even damage to a thin shield. Lowering the bonding-network resistance with a parallel bonding conductor (for example a 16 mm² copper conductor, or a cable tray) diverts most of that current away from the shield.

**Example**

The following Python script estimates the shield current for a range of GPD values, with and without a parallel equipotential bonding conductor. Resistances are illustrative.

```python
def parallel(r1, r2):
    return (r1 * r2) / (r1 + r2)

def shield_current(v_gpd, shield_ohm_per_m, length_m,
                   bond_ohm_per_m=None, end_bond_ohm=0.05):
    r_shield = shield_ohm_per_m * length_m
    if bond_ohm_per_m is None:
        r_path = r_shield
        i_total = v_gpd / (r_path + 2 * end_bond_ohm)
        i_shield = i_total
    else:
        r_bond = bond_ohm_per_m * length_m
        r_path = parallel(r_shield, r_bond)
        i_total = v_gpd / (r_path + 2 * end_bond_ohm)
        # current divider: share carried by the shield
        i_shield = i_total * (r_bond / (r_shield + r_bond))
    return i_total, i_shield

length = 100.0
shield = 0.020   # ohm/m, braided industrial Ethernet cable
bond = 0.0011    # ohm/m, about 16 mm2 copper (0.0011 ohm/m at 20 C)

print(f"{'GPD (V)':>8} | {'No bond: I_shield (A)':>22} | {'With bond: I_shield (A)':>24}")
for v in (0.5, 1.0, 2.0, 5.0):
    _, i_no = shield_current(v, shield, length)
    _, i_bd = shield_current(v, shield, length, bond_ohm_per_m=bond)
    print(f"{v:8.1f} | {i_no:22.3f} | {i_bd:24.3f}")
```

**Output**



```
 GPD (V) |  No bond: I_shield (A) |  With bond: I_shield (A)
     0.5 |                  0.238 |                    0.021
     1.0 |                  0.476 |                    0.042
     2.0 |                  0.952 |                    0.084
     5.0 |                  2.381 |                    0.210
```

The parallel bonding conductor diverts roughly 90% of the loop current away from the shield. Actual values depend on conductor sizes, the soil and structure resistance between electrodes, and the frequency content of the disturbance, which is dominated by inductance rather than DC resistance at high frequency.

### Termination in Connectors and Enclosures

| Location | Recommended Practice |
| --- | --- |
| **Cabinet entry** | Strip the outer jacket locally, clamp the exposed braid with a 360° shield clamp onto a bonded, unpainted bar or backplane within about 10 cm of the entry, before the cable goes to the device |
| **Shielded RJ45 or M12** | Metal connector shell must contact the cable shield around the full circumference; the device jack shell must bond to chassis |
| **D-Sub (RS-485, PROFIBUS)** | Use a metalized hood with cable clamp; the clamp connects the shield to the hood, and the hood to the connector shell and device chassis |
| **Terminal blocks (analog, low speed)** | Use shield terminal blocks that clamp directly to the DIN rail's PE bar; avoid connecting shield via a pigtail into the signal terminal |
| **Field device with plastic housing** | Follow the device manual. Often the shield is left unconnected at the plastic device or connected through a capacitor, and grounded at the controller end |
| **Patch panels** | Shielded panels must bond to the rack, and each shielded jack must connect to the panel shield |
| **Splices and junction boxes** | Preserve shield continuity through the splice; do not break shield to daisy-chain through a terminal |

**Do not** connect a shield to a pin used for signal or supply (for example a "pin 5" shield in a sensor connector) unless the device manual defines it as the shield connection. **Do not** terminate the shield to a circuit ground (0 V) inside a device unless that is the specified design, since this injects shield currents into the signal reference.

### Protocol-Specific Guidelines

| Protocol / Interface | Shield and Grounding Guidance (Summary) |
| --- | --- |
| **Ethernet (copper, S/FTP, SF/UTP)** | Ground shield at both ends through connector shells; use shielded RJ45 and shielded patch panels; PoE and remote sites benefit from equipotential bonding |
| **PROFINET** | Both-end 360° shield contact; equipotential bonding along the cable route; separate cable classes for drives; shield contact within the connector housing |
| **PROFIBUS DP (RS-485)** | Shield connected to functional earth at each device through the connector hood and at the cabinet entry via clamp; shield not used for signal |
| **CAN / CANopen / DeviceNet** | Shield grounded at one point (commonly at the power supply) in DeviceNet; CANopen practice often specifies connection at each node through a capacitor or at one point. Follow the specific profile |
| **Modbus RTU (RS-485)** | Ground the shield at one end (commonly at the master) or via a capacitor at the other; signal ground (common) wire is often required for non-isolated transceivers |
| **IO-Link and analog 4–20 mA** | Ground the shield at the controller end; use twisted shielded pair; connect the far end only if the cable is short and bonding is good |
| **EtherCAT** | Shielded Cat5e or better; shield through connector shells at each node |
| **Fiber optic** | No shielding is needed for the glass; armored or metallic-member cables must be bonded or grounded at entry points |

CAN, DeviceNet, and Modbus practices vary by vendor and profile, and some specifications explicitly mandate single-point shield grounding. [Inference: the correct choice depends on the profile and installation guide in use; consult the relevant guideline before wiring.]

### Cable Segregation and Routing

Routing determines how much interference a cable sees before shielding is even relevant. IEC 61918 and vendor guidelines classify cables by EMC susceptibility and emission, then define minimum separation distances.

| Cable Class | Examples | Notes |
| --- | --- | --- |
| **Sensitive** | Analog signals, sensor cables, encoder lines, fieldbus, Ethernet | Victim cables |
| **Moderate / control** | 24 V DC I/O, relay control | Low-level DC, usually shielded from the noisy class |
| **Noisy (interferer)** | Motor cables from VFDs, welding, high-current AC, contactor coils, SCR drives | Aggressor cables |
| **Very noisy** | Power lines of high-current converters, spark-generating equipment | Route separately, shield, or use metal conduit |

**Key Points**

1. **Separate** noisy and sensitive cables in different trays or on opposite sides of a divided metal tray; the more metal between them, the better.
2. **Cross at right angles** when crossing is unavoidable, since perpendicular crossings minimize magnetic coupling.
3. **Use metallic trays or conduits** for the noisy class (shielded motor cables are strongly recommended) and bond them at both ends.
4. **Keep cables against the grounded metal surface**, because a cable tucked into a tray corner or in contact with the frame sees less loop area.
5. **Long parallel runs matter most.** Coupling increases with the length over which cables run side by side. Follow the separation distances in the protocol's installation guideline; distances of 20–30 cm between power and communication cable are typical starting points without shielding barriers, and less with a grounded metal divider [Inference: values depend on standard and cable shielding class; check IEC 61918 Annex tables and vendor guidance].
6. **Drive output cables** should be symmetrical shielded cable with 360° termination at both the drive and the motor, and should not share a bundle with communication cable.

### VFD (Drive) Specific Practices

VFDs generate high-dV/dt common-mode noise and bearing currents. The following practices reduce their effect on networks.

- Use **symmetrical shielded motor cable** (three phase conductors plus symmetrically arranged PE conductors under a copper braid), terminated 360° at both ends.
- Keep the **motor cable as short as practical** and route it away from communication cable.
- Install **EMC (RFI) filters** on the drive input and consider **dv/dt or sine filters** on long output runs.
- **Bond the drive heat sink and backplane** to the cabinet ground.
- Connect the motor frame to the drive PE with the cable's PE conductors and a high-frequency bond (strap) to the machine frame.
- Ensure the **PE conductor size** meets code, given the higher leakage current typical for drives (often above 3.5 mA, which triggers a reinforced or dual-PE requirement in IEC 61800-5-1).

### Surge and Lightning Protection

Lightning and switching surges induce large transient currents in long cable runs.

| Measure | Description |
| --- | --- |
| **Lightning protection zones (LPZ)** | Divide the plant into zones with decreasing surge exposure (IEC 62305). Bond cable shields at each zone boundary and install SPDs at zone transitions |
| **SPDs on data lines** | Gas discharge tubes plus TVS diodes suited to the signal type (RS-485, Ethernet, 4–20 mA); select working voltage and data-rate compatibility |
| **Low-impedance SPD earth** | Keep the SPD-to-earth connection as short and direct as possible; a long ground lead negates the protection because of its inductance |
| **Bond shields at building entry** | Terminate shield at the entry point to divert surge current before it reaches the interior |
| **Fiber for inter-building links** | Eliminates the conductive path; ensure any metallic armor is bonded and surge-protected |

The overvoltage at a protected device includes the SPD clamping voltage plus the drop across the lead inductance:

$$V_{residual} = V_{clamp} + L \frac{dI}{dt}$$

For a surge with $dI/dt = 1\ \text{kA/}\mu\text{s}$ and 0.5 m of lead (about 0.5 µH), the lead adds roughly 500 V. This is why SPD leads must be short and straight.

### Grounding and Shielding Layout

The following SVG shows a recommended layout for a cabinet with shield clamps, a bonded backplane, and 360° terminations.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img" aria-labelledby="gl">
<title id="gl">Cabinet Grounding and Shield Termination (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Cabinet Grounding and Shield Termination (svg_diagram)</text>

<rect x="120" y="50" width="540" height="330" fill="#f7f7f7" stroke="#345" stroke-width="3" />
<text x="130" y="70" font-family="Arial, sans-serif" font-size="12" fill="#345">Control cabinet (bonded metal enclosure)</text>

<rect x="140" y="85" width="500" height="250" fill="#e8f0e8" stroke="#4a4" stroke-width="2" />
<text x="150" y="103" font-family="Arial, sans-serif" font-size="11" fill="#252">Unpainted, bonded mounting plate (multipoint ground)</text>

<rect x="170" y="120" width="110" height="70" fill="#d9e6f5" stroke="#345" stroke-width="2" />
<text x="225" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">PLC</text>
<rect x="330" y="120" width="110" height="70" fill="#d9e6f5" stroke="#345" stroke-width="2" />
<text x="385" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Switch</text>
<rect x="490" y="120" width="130" height="70" fill="#f5d9d9" stroke="#534" stroke-width="2" />
<text x="555" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">VFD</text>

<rect x="170" y="290" width="450" height="12" fill="#b58900" stroke="#654" stroke-width="1.5" />
<text x="395" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333">Shield clamp bar (bonded to backplane, 360 degree contact)</text>

<line x1="270" y1="420" x2="270" y2="302" stroke="#1f77b4" stroke-width="3" />
<rect x="258" y="288" width="24" height="18" fill="#888" stroke="#333" />
<line x1="270" y1="288" x2="225" y2="190" stroke="#1f77b4" stroke-width="2" />
<text x="270" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f77b4">Ethernet / fieldbus cable</text>

<line x1="560" y1="420" x2="560" y2="302" stroke="#d62728" stroke-width="4" />
<rect x="546" y="288" width="28" height="18" fill="#888" stroke="#333" />
<line x1="560" y1="288" x2="555" y2="190" stroke="#d62728" stroke-width="3" />
<text x="560" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#d62728">Shielded motor cable</text>

<line x1="415" y1="335" x2="415" y2="420" stroke="#999" stroke-width="2" stroke-dasharray="6 4" />
<text x="415" y="450" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#666">Keep separated</text>

<rect x="140" y="350" width="500" height="10" fill="#2a9d3a" stroke="#164" stroke-width="1.5" />
<text x="640" y="372" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#164">PE bar to plant earth (green-yellow conductor)</text>

<line x1="150" y1="335" x2="150" y2="350" stroke="#164" stroke-width="3" />
<line x1="630" y1="335" x2="630" y2="350" stroke="#164" stroke-width="3" />
</svg>

### Installation Workflow

```mermaid
flowchart TD
    A["Start: survey site and earthing system"] --> B{"Separate building earths<br/>or large GPD risk?"}
    B -- "Yes" --> C["Use fiber or isolated interfaces<br/>plus SPDs"]
    B -- "No" --> D["Verify equipotential bonding<br/>along cable route"]
    C --> E["Classify cables:<br/>sensitive / control / noisy"]
    D --> E
    E --> F["Plan segregation and<br/>metal tray / conduit routing"]
    F --> G["Prepare bonded, unpainted<br/>backplane and shield clamp bars"]
    G --> H{"Cable type?"}
    H -- "Ethernet / fieldbus" --> I["360 degree shield termination<br/>at both ends via connector or clamp"]
    H -- "Analog / low frequency" --> J["Ground at controller end,<br/>far end via capacitor if needed"]
    H -- "Motor / drive" --> K["Symmetrical shielded cable,<br/>360 degree at drive and motor"]
    I --> L["Measure bonding resistance<br/>and shield continuity"]
    J --> L
    K --> L
    L --> M{"Within limits?"}
    M -- "No" --> N["Rework bonds, clamps,<br/>paint removal"]
    N --> L
    M -- "Yes" --> O["Test network:<br/>error counters, EMC check"]
    O --> P["Document and record baseline"]
```

### Testing and Verification

| Test | Instrument | What It Verifies | Notes |
| --- | --- | --- | --- |
| **Bonding / PE continuity** | Low-resistance ohmmeter (4-wire, at least 200 mA per IEC 60204-1 and IEC 60364) | Continuity and resistance of PE and bonding connections | Typical acceptance is a few tens of milliohms or less between parts [Inference: exact limits vary by code and project specification] |
| **Earth electrode resistance** | Fall-of-potential tester or clamp-on earth tester | Resistance of the earth electrode to remote earth | Typical targets range from less than 1 Ω to 10 Ω depending on system and standard |
| **Insulation resistance** | Megohmmeter | Insulation of cable and equipment | Power circuits; do not apply to connected electronics |
| **Shield continuity** | Ohmmeter or cable tester | Shield intact end to end; correct bonding at connectors | Also checks for accidental grounding at intermediate points |
| **Ground loop current** | Clamp-on ammeter (mA range, AC/DC) | Current on shield or PE conductors | High current (hundreds of mA or more) on a communication shield indicates a bonding problem |
| **Ground potential difference** | High-impedance voltmeter (AC and DC) | Voltage between remote earth points | Measure under representative operating loads |
| **Copper cable certification** | Cable certifier (Cat5e, Cat6A) | Wiremap, length, attenuation, crosstalk, and shield continuity | Confirms the channel class |
| **Network error counters** | Switch or PLC diagnostics | CRC, alignment, retransmission counts | Compare before and after drive cycles and noisy operations |
| **EMC pre-compliance / near-field probing** | Spectrum analyzer with probes, LISN | Emission sources and coupling paths | Diagnostic use on site |
| **Thermal imaging** | IR camera | Hot terminals, overloaded shield or PE connections | Under load |

Measurement outcomes depend on operating state (drives running or idle), weather, soil moisture, and temperature, so repeat critical tests under representative conditions.

### Common Mistakes

| Mistake | Consequence | Correct Practice |
| --- | --- | --- |
| Long pigtail shield connections | High-frequency noise passes through the shield termination | Use 360° clamps or connector shell contacts |
| Painted or anodized mounting surfaces | High-resistance bond, ineffective shield clamps | Bare metal contact, star washers, corrosion protection after assembly |
| Shield used as neutral or return conductor | Noise and safety hazards | Use dedicated conductors |
| Lifting the shield at one end to "cure" a ground loop without analysis | Loss of HF shielding, floating shield acting as antenna | Improve bonding, use isolation, or use the capacitor method |
| Mixing power and communication cables in the same bundle | Crosstalk and interference | Segregate by cable class |
| Daisy-chaining PE through shield terminals | Loss of protection if one connection opens | Independent PE connections to each device |
| Ground wires with sharp bends and long lengths for SPDs | Ineffective surge protection | Short, straight, low-inductance connection |
| Ignoring TN-C currents on structures | Noise currents on shields and steel | Use TN-S inside installations, single PEN split |
| Connecting a plastic-housing device's shield to an internal signal 0 V | Injects noise into the signal reference | Follow the device manual |
| Neglecting shield continuity at patch panels and junctions | Local hole in shield | Use shielded panels, bonded and continuous |

### Troubleshooting

| Symptom | Likely Cause | Actions |
| --- | --- | --- |
| Ethernet CRC errors rise when a drive starts | Poor shield termination, motor cable near the data cable, insufficient bonding | Inspect 360° terminations, separate cables, add a drive output filter, check bonding |
| Analog readings jump or drift | Ground loop, capacitive coupling, unshielded cable, shield pigtail | Check shield grounding, use twisted shielded pair, isolate the signal |
| Fieldbus devices drop off intermittently | Shield grounded at multiple non-bonded points, high loop current, connector shell not bonded | Measure the shield current with a clamp meter, improve bonding, verify connector contact |
| Interface hardware fails after storms | Surge coupling through cables between buildings | Add fiber, SPDs, equipotential bonding, improve SPD earthing |
| Shock or tingle from equipment enclosures | PE discontinuity, leakage current, reversed wiring | De-energize, test PE continuity, correct wiring; this is a safety issue that requires a qualified electrician |
| High current measured on communication cable shield | Ground potential difference, missing bonding conductor | Install parallel bonding conductor, consider fiber or isolation |
| Noise appears only at certain machine positions | Moving cable shield fatigue, chain-mounted cable damage | Use flex-rated shielded cable, inspect the shield, check the clamp |
| PLC input errors during welding | Radiated and conducted noise | Shield and filter, separate cables, improve bonding to the weld cell frame, use fiber for signals |

Behavior in a real installation depends on the specific equipment, frequency content of the interference, and layout, so treat these actions as diagnostic starting points.

### Relevant Standards and References

| Standard | Scope |
| --- | --- |
| IEC 61918 | Installation of communication networks in industrial premises (includes grounding, bonding, and shield practice) |
| IEC 61784-5 series | Installation profiles for fieldbus and real-time Ethernet |
| ISO/IEC 11801-3 | Generic cabling for industrial premises, including EMC classes |
| IEC 60364 series | Low-voltage electrical installations, including earthing |
| IEC 60204-1 | Electrical equipment of machines, including PE and bonding requirements |
| IEC 61000-6-2 / 6-4 | EMC immunity and emission for industrial environments |
| IEC 61000-4 series | EMC test methods (surge, EFT, ESD, conducted and radiated immunity) |
| IEC 62305 series | Lightning protection |
| IEC 61643 series | Surge protective devices |
| IEC 61800-3 / 61800-5-1 | EMC and safety for adjustable-speed drives |
| IEC 62153-4 series | Metallic cable test methods, including transfer impedance and screening attenuation |
| NFPA 70 (NEC), Articles 250 and 800 | Grounding and bonding, communications circuits (North America) |
| IEEE 1100 (Emerald Book) | Powering and grounding electronic equipment |
| PROFIBUS/PROFINET International installation guidelines | Protocol-specific guidance |
| ODVA, CiA, and EtherCAT Technology Group installation guides | Protocol-specific guidance |

Editions and national deviations differ, so confirm which edition and local code apply to the project.

### Conclusion

Effective grounding, shielding, and bonding rely on a systems view. Protective earthing keeps people safe, equipotential bonding gives noise currents a low-impedance path, and shielding blocks coupling into signal conductors when it is terminated correctly. The decisive practices are consistent: bond everything into a mesh, terminate shields 360° at high frequency, segregate noisy and sensitive cables, use fiber or isolation between separately earthed structures, protect long runs with properly earthed surge devices, and verify results with measurement. Details of shield-end grounding and protocol-specific rules differ, so the installation guideline for each protocol, the local electrical code, and the manufacturer's documentation are the authoritative sources for the final design.

**Related Topics**

- Cable segregation distances and EMC cable classes in IEC 61918
- Shield transfer impedance measurement and screening attenuation testing
- VFD installation for EMC: filters, motor cable design, bearing current mitigation
- Surge protection design and lightning protection zones (IEC 62305)
- Galvanic isolation techniques for RS-485, CAN, and analog signals
- Ground loop analysis and equipotential bonding network design
- Industrial Ethernet cable types and flex classes (PROFINET Type A/B/C)
- EMC compliance testing (IEC 61000-4 series) for industrial equipment
- Intrinsic safety grounding and hazardous-area bonding (IEC 60079)
- Power quality, harmonics, and leakage current effects on grounding