## Coaxial and Twinaxial Cable

Coaxial and twinaxial cables are shielded, controlled-impedance copper media. Industrial networks use them for fieldbus and controller networks, machine vision, video, timing, RF feeds, and short high-speed equipment links.

**Coaxial cable (coax)** is an unbalanced transmission line. A single center conductor is surrounded by a dielectric and a concentric shield, so the shield acts as both the signal return and the screen against interference.

**Twinaxial cable (twinax)** is a balanced transmission line. Two insulated inner conductors, parallel or twisted, share a common shield, and the signal travels differentially between the two conductors.

Terminology overlaps in practice. "Dual coax" (two separate coaxes in one jacket) and "twin-lead" (an unshielded parallel-wire line) are not twinax. Some shielded twisted-pair (STP) fieldbus cables are marketed as "twinaxial" because of their construction and impedance control.

### Physical Construction

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 380" width="860" height="380" role="img">
<title>Coaxial and Twinaxial Cross-Sections (svg_diagram)</title>
<rect width="860" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Coaxial vs Twinaxial Cross-Sections (svg_diagram)</text>
<circle cx="250" cy="200" r="105" fill="#3d3d3d" />
<circle cx="250" cy="200" r="88" fill="#aeb4bb" stroke="#7d838a" />
<circle cx="250" cy="200" r="82" fill="#dfe3e8" stroke="#9aa0a6" />
<circle cx="250" cy="200" r="72" fill="#f3ecd2" stroke="#b5a97a" />
<circle cx="250" cy="200" r="16" fill="#c8732b" stroke="#7a3f10" />
<g stroke="#c0392b" stroke-width="1.2">
<line x1="62" y1="114" x2="180" y2="135" />
<line x1="78" y1="162" x2="171" y2="170" />
<line x1="74" y1="200" x2="173" y2="200" />
<line x1="68" y1="240" x2="202" y2="214" />
<line x1="110" y1="282" x2="244" y2="205" />
</g>
<g fill="#c0392b">
<circle cx="180" cy="135" r="3" />
<circle cx="171" cy="170" r="3" />
<circle cx="173" cy="200" r="3" />
<circle cx="202" cy="214" r="3" />
<circle cx="244" cy="205" r="3" />
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">
<text x="8" y="118">Jacket</text>
<text x="8" y="166">Braid shield</text>
<text x="8" y="204">Foil shield</text>
<text x="8" y="244">Dielectric</text>
<text x="8" y="286">Center conductor</text>
</g>
<circle cx="600" cy="200" r="105" fill="#3d3d3d" />
<circle cx="600" cy="200" r="88" fill="#aeb4bb" stroke="#7d838a" />
<circle cx="600" cy="200" r="82" fill="#dfe3e8" stroke="#9aa0a6" />
<circle cx="600" cy="200" r="72" fill="#ece6cf" stroke="#b5a97a" />
<circle cx="570" cy="200" r="30" fill="#fffbe6" stroke="#b5a97a" />
<circle cx="630" cy="200" r="30" fill="#fffbe6" stroke="#b5a97a" />
<circle cx="570" cy="200" r="11" fill="#c8732b" stroke="#7a3f10" />
<circle cx="630" cy="200" r="11" fill="#c8732b" stroke="#7a3f10" />
<g stroke="#c0392b" stroke-width="1.2">
<line x1="718" y1="114" x2="670" y2="135" />
<line x1="718" y1="159" x2="678" y2="165" />
<line x1="718" y1="200" x2="636" y2="200" />
<line x1="718" y1="236" x2="648" y2="218" />
<line x1="718" y1="272" x2="645" y2="246" />
</g>
<g fill="#c0392b">
<circle cx="670" cy="135" r="3" />
<circle cx="678" cy="165" r="3" />
<circle cx="636" cy="200" r="3" />
<circle cx="648" cy="218" r="3" />
<circle cx="645" cy="246" r="3" />
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">
<text x="722" y="118">Jacket</text>
<text x="722" y="166">Shield (braid/foil)</text>
<text x="722" y="204">Conductor</text>
<text x="722" y="240">Insulation</text>
<text x="722" y="276">Filler</text>
<text x="250" y="330" text-anchor="middle">Coaxial: unbalanced, return current on the shield</text>
<text x="250" y="350" text-anchor="middle">Typical Z0: 50, 75 or 93 Ω</text>
<text x="600" y="330" text-anchor="middle">Twinaxial: balanced pair inside a common shield</text>
<text x="600" y="350" text-anchor="middle">Typical differential Z: about 100 Ω (Ethernet DAC)</text>
</g>
</svg>

#### Coaxial Cable Layers

| Layer | Common Options | Engineering Impact |
| --- | --- | --- |
| Center conductor | Solid or stranded copper, silver-plated copper, copper-clad steel (CCS), copper-clad aluminum (CCA) | Sets DC resistance, flexibility and skin-effect loss. CCS and CCA have higher DC resistance, which matters for powered coax. |
| Dielectric | Solid polyethylene (PE), foam PE, gas-injected foam, PTFE/FEP, air-spaced with spacers | Sets $\varepsilon_r$, velocity factor, capacitance, loss and temperature rating. |
| Shield | Aluminum-polyester foil, tinned or bare copper braid, foil + braid, tri-shield, quad-shield, solid corrugated tube | Sets shielding effectiveness (transfer impedance), flexibility and low-frequency screening. |
| Jacket | PVC, PE (outdoor/UV), LSZH, PUR, TPE, FEP | Sets chemical, oil, abrasion, flame and temperature performance. |

#### Twinaxial Cable Layers

- **Inner conductors:** two solid or stranded conductors, typically 20–30 AWG. Twisted or parallel, with fixed spacing to hold differential impedance.
- **Insulation:** PE, foam PE, FEP, or PTFE on each conductor.
- **Shield:** foil and/or braid over the pair. Foil-shielded designs usually add a **drain wire**, a bare conductor in contact with the foil, for termination.
- **Jacket:** chosen for the environment, as for coax.

#### Triaxial Cable (Related Variant)

Triax adds a second, isolated shield around a coax core: center conductor, inner shield (guard or return), and outer shield. It is used in low-level measurement, some sensor systems and broadcast cameras. It improves noise rejection and leakage control because the outer shield can be grounded independently of the signal return.

**Key Points**

- Coax: signal and return share one axis, and the shield is part of the signal path.
- Twinax: the differential pair carries the signal, and the shield only screens it. This is why twinax tolerates common-mode noise better.
- Cable values below are representative. Dimensions, loss and capacitance vary by manufacturer, so datasheets govern.

### Electrical Theory

#### Characteristic Impedance

A **transmission line** is a cable long enough, relative to the signal wavelength or edge rate, that its distributed inductance and capacitance control behavior. Its **characteristic impedance** $Z_0$ is the ratio of voltage to current for a wave traveling along it:

$$Z_0 = \sqrt{\frac{R + j\omega L}{G + j\omega C}} \approx \sqrt{\frac{L}{C}} \quad \text{(high frequency)}$$

For coax with shield inner diameter $D$, center conductor diameter $d$, and dielectric constant $\varepsilon_r$:

$$Z_0 = \frac{138}{\sqrt{\varepsilon_r}}\log_{10}\left(\frac{D}{d}\right)\ \Omega$$

The distributed parameters are:

$$C = \frac{2\pi\varepsilon_0\varepsilon_r}{\ln(D/d)}, \qquad L = \frac{\mu_0}{2\pi}\ln\left(\frac{D}{d}\right)$$

For twinax, the differential impedance depends on conductor spacing, conductor diameter, insulation $\varepsilon_r$ and shield proximity. Manufacturers control it through geometry, with common values of 100 Ω for Ethernet direct-attach copper (DAC) and 150 Ω for 1000BASE-CX.

#### Velocity of Propagation and Capacitance

$$v_p = \frac{c}{\sqrt{\varepsilon_r}}, \qquad VF = \frac{v_p}{c} = \frac{1}{\sqrt{\varepsilon_r}}$$

Solid PE ($\varepsilon_r \approx 2.25$) gives $VF \approx 0.66$. Foam PE typically gives $0.78$–$0.85$, and PTFE about $0.69$–$0.70$. Because $Z_0=\sqrt{L/C}$ and $v_p=1/\sqrt{LC}$, capacitance per unit length follows directly:

$$C = \frac{1}{Z_0\, v_p}$$

For 50 Ω solid-PE cable this gives about 101 pF/m. For 75 Ω solid-PE cable it gives about 67 pF/m. Capacitance matters for tap loading on bus networks and for intrinsically safe energy limits.

#### Attenuation

Total attenuation is the sum of conductor and dielectric loss. Conductor loss rises with $\sqrt{f}$ and dielectric loss rises with $f$.

$$\alpha_c = \frac{R_s}{2\pi Z_0}\left(\frac{1}{d}+\frac{1}{D}\right)\ \text{Np/m}, \qquad R_s=\sqrt{\frac{\pi f\mu_0}{\sigma}}$$



$$\alpha_d = \frac{\pi f\sqrt{\varepsilon_r}\tan\delta}{c}\ \text{Np/m}$$

To convert nepers to decibels, multiply by 8.686.

**Skin effect** confines high-frequency current to a thin surface layer of depth:

$$\delta = \frac{1}{\sqrt{\pi f\mu_0\sigma}}$$

In copper, $\delta \approx 66\ \mu\text{m}$ at 1 MHz and $\approx 6.6\ \mu\text{m}$ at 100 MHz. This is why silver plating and smooth conductor surfaces help at RF, and why CCS cable works well at high frequency despite its steel core.

#### Reflections and Termination

A signal reflects wherever impedance changes, such as at a connector, tap, open end, or kink. For a load $Z_L$ on a line of impedance $Z_0$:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}, \qquad VSWR=\frac{1+|\Gamma|}{1-|\Gamma|}, \qquad RL = -20\log_{10}|\Gamma|\ \text{dB}$$

Bus networks such as ControlNet and 10BASE2 therefore require a terminator equal to $Z_0$ at each end. A 75 Ω load on a 50 Ω line gives $\Gamma = 0.2$, VSWR = 1.5 and a return loss of about 14 dB, so 4% of the incident power is reflected.

#### Impedance Classes

| $Z_0$ | Rationale | Typical Uses |
| --- | --- | --- |
| 50 Ω | Compromise between power handling and loss in air-dielectric lines | RF, antennas, test equipment, 10BASE5/10BASE2 |
| 75 Ω | Near-minimum loss for a given size | Video, CATV, SDI, ControlNet, CoaXPress |
| 93 Ω | Low capacitance per meter | ARCNET, IBM 3270 terminals |

#### Shielding Effectiveness

A shield's quality is expressed as **transfer impedance** $Z_T$, the voltage induced per unit length on the inner circuit per ampere of shield current:

$$Z_T = \frac{V_{induced}}{I_{shield}\cdot \ell}\quad (\text{m}\Omega/\text{m})$$

Lower is better. A single braid leaks more at higher frequency through its apertures, foil + braid combinations improve high-frequency coverage, and solid-tube shields give the best performance.

In coax at high frequency, skin effect drives the return current onto the inside surface of the shield and the interference current onto its outside surface, so the cable is largely self-shielding. At low frequency, return current spreads over the whole shield. This makes ground loops and 50/60 Hz hum a real concern in unbalanced coax.

#### Balanced vs Unbalanced Behavior

- **Coax (unbalanced):** noise coupled to the shield appears directly in series with the signal. Rejection relies on shield quality, grounding practice, and isolation (transformers, baluns, ground-loop isolators).
- **Twinax (balanced):** noise couples roughly equally onto both conductors as common-mode voltage. A differential receiver with good common-mode rejection (CMRR) cancels it, and the shield provides further screening.

#### Usable Bandwidth Limit

Above the cutoff of the first higher-order mode, coax stops behaving as a clean single-mode line. An approximate TE11 cutoff is:

$$f_c \approx \frac{2c}{\pi (D+d)\sqrt{\varepsilon_r}}$$

For RG-58-class geometry this is on the order of tens of GHz, so it is irrelevant to most industrial work but sets limits for precision RF connectors.

### Standard Coaxial Cable Types

"RG" designations originate from legacy US military specifications (MIL-C-17). Modern commercial cables are specified by manufacturer datasheets, and cables sold under one RG name can differ in shielding, center conductor and dielectric.

| Type | $Z_0$ (Ω) | Nominal OD (mm) | Dielectric / VF | Approx. Loss at 100 MHz (dB/100 m) | Typical Industrial Use |
| --- | --- | --- | --- | --- | --- |
| RG-174 | 50 | ~2.8 | Solid PE / 0.66 | ~30 | Flexible jumpers, accelerometer leads |
| RG-58 | 50 | ~4.95 | Solid PE / 0.66 | ~16 | 10BASE2, test leads, short RF runs |
| RG-59 | 75 | ~6.1 | Solid PE / 0.66 (foam variants ~0.78) | ~10 | Analog CCTV, baseband video |
| RG-6 (quad shield) | 75 | ~6.9 | Foam PE / ~0.82–0.85 | ~6 | ControlNet, SDI, CATV/satellite, CoaXPress |
| RG-11 | 75 | ~10.3 | Foam PE / ~0.82–0.85 | ~4 | Long video and CATV runs |
| RG-62 | 93 | ~6.1 | Semi-solid or air-spaced PE / ~0.84 | ~9 | ARCNET, IBM 3270 |
| RG-213 | 50 | ~10.3 | Solid PE / 0.66 | ~7 | RF feedlines, SCADA radio |
| LMR-400-class | 50 | ~10.3 | Foam PE / ~0.85 | ~4 | Low-loss antenna feeds up to several GHz |
| 10BASE5 "Thicknet" | 50 | ~10 | Foam PE | n/a | Legacy IEEE 802.3 backbone |

[Unverified] The attenuation column is a rounded representative figure only. Actual loss varies by manufacturer, braid coverage and temperature, so use the datasheet for link budgets.

### Connectors

| Connector | $Z_0$ | Coupling | Typical Range | Typical Use |
| --- | --- | --- | --- | --- |
| BNC | 50 or 75 Ω variants | Bayonet | Up to roughly 4 GHz (50 Ω) | ControlNet, CCTV, SDI, test gear |
| TNC | 50 Ω | Threaded | Up to roughly 11 GHz | Vibration-prone RF |
| N-type | 50 or 75 Ω | Threaded | Up to roughly 11 GHz | Outdoor antenna feeds, weather-sealed |
| F-type | 75 Ω | Threaded | Up to roughly 1–3 GHz | CATV, satellite, MoCA |
| SMA | 50 Ω | Threaded | Up to 18 GHz | Compact RF modules |
| UHF (PL-259) | Not constant-impedance | Threaded | Up to roughly 300 MHz | Legacy RF only |

Mixing 50 Ω and 75 Ω BNC parts can cause poor contact or mechanical damage because the center pin diameters differ. Match the connector impedance to the cable and equipment.

**Twinax connection methods**

- **Rockwell 3-pin screw terminal (Phoenix-style):** used for Blue Hose (Data Highway Plus and Remote I/O) with signal, shield and signal terminals.
- **Twinax bayonet connectors:** used on military and legacy IBM systems.
- **Integrated module plugs:** SFP+, SFP28, QSFP+, QSFP28, QSFP-DD and OSFP DAC assemblies are factory-terminated.

### Industrial and Network Applications

| Application | Medium | Notes |
| --- | --- | --- |
| **ControlNet** (CIP-based controller network, IEC 61158 Type 2) | 75 Ω RG-6 quad-shield coax, BNC taps | 5 Mbps, passive bus with taps |
| **Data Highway Plus (DH+) / Remote I/O** | Twinax "Blue Hose" (Belden 9463 / Rockwell 1770-CD class) | 57.6, 115.2 or 230.4 kbps |
| **10BASE5 / 10BASE2** (IEEE 802.3, legacy) | 50 Ω coax | 500 m and 185 m segments |
| **ARCNET** | 93 Ω RG-62 | 2.5 Mbps token-bus, still found in older factory and building systems |
| **MIL-STD-1553** | Shielded twinax, 70–85 Ω | 1 Mbps, transformer-coupled bus |
| **IBM 5250 terminals** (legacy midrange) | Twinax | Daisy-chain of terminals |
| **1000BASE-CX** (IEEE 802.3, Clause 39) | 150 Ω balanced shielded cable | 25 m, 1.25 Gb/s |
| **10GBASE-CX4** (IEEE 802.3ak) | 4-lane 100 Ω twinax | 15 m |
| **SFP+/SFP28/QSFP DAC** | 100 Ω differential twinax | Switch-to-switch and switch-to-server inside cabinets |
| **CoaXPress machine vision** | 75 Ω coax | Up to 12.5 Gb/s per cable, can carry power |
| **SDI video** | 75 Ω coax | SD, HD, 3G and 12G rates |
| **Timing and sync** | Coax | IRIG-B, 10 MHz/1PPS, GPS antenna feeds with LNA bias |
| **Vibration and proximity sensing** | Coax and triax | IEPE accelerometers, eddy-current probes |
| **Wireless infrastructure** | 50 Ω coax | 900 MHz SCADA, Wi-Fi, cellular, RFID antennas |
| **Legacy retrofit** | Existing coax | MoCA or Ethernet-over-coax adapters reuse installed 75 Ω runs |

Note that PROFIBUS, FOUNDATION Fieldbus H1, DeviceNet, CAN and Modbus RTU use shielded twisted pairs, not coax or twinax.

### ControlNet Coax Reference

ControlNet is a deterministic CIP network that runs on a passive 75 Ω coax trunk at 5 Mbps. Nodes connect through **taps**, each with an integral 1 m drop to the node's BNC port, and both trunk ends carry 75 Ω terminators.

```mermaid
flowchart LR
    TERM1["75 ohm terminator"] --- TAP1["Tap 1"]
    TAP1 --- TAP2["Tap 2"]
    TAP2 --- TAPN["Tap N"]
    TAPN --- TERM2["75 ohm terminator"]
    TAP1 -.-|1 m drop| NODE1["Node 1"]
    TAP2 -.-|1 m drop| NODE2["Node 2"]
    TAPN -.-|1 m drop| NODEN["Node N"]
```

Per Rockwell planning documentation, trunk length shrinks as taps are added, because each tap's capacitance loads the line:

$$L_{max} = 1000 - 16.3\,(N_{taps} - 2)\ \text{m}$$

This gives 1000 m with 2 taps and about 250 m with 48 taps, the per-segment maximum. Up to 99 node addresses exist per network, with repeaters or fiber used to extend and branch. Verify exact figures and the approved parts against the current ODVA/Rockwell planning guide.

**Troubleshooting measurement:** two 75 Ω terminators in parallel present about 37.5 Ω between center conductor and shield when the trunk is healthy and nodes are disconnected. A reading near 75 Ω suggests a missing terminator, and a reading near 0 Ω suggests a short.

### Twinax Fieldbus Reference: Blue Hose

DH+ and Allen-Bradley Remote I/O share a 3-conductor twinax (two signal conductors plus a drain/shield). Per Rockwell documentation, maximum trunk length depends on data rate:

| Data Rate | Max Cable Length |
| --- | --- |
| 57.6 kbps | 3,048 m (10,000 ft) |
| 115.2 kbps | 1,524 m (5,000 ft) |
| 230.4 kbps | 762 m (2,500 ft) |

The lengths follow the usual trade-off: higher data rate means higher bandwidth requirement, so shorter allowable cable. Droplines are typically limited to about 30 m. External terminators are required at both ends, with a value that depends on the data rate (Rockwell documentation cites 150 Ω at 57.6 kbps and 82 Ω at 230.4 kbps). [Unverified] Confirm the resistor values and node limits in the current Rockwell manual for your product revision.

### Twinax for High-Speed Direct Attach

A **Direct Attach Copper (DAC)** cable is a factory-terminated assembly with pluggable module ends joined by twinax. Each lane (one transmit pair, one receive pair) uses a shielded 100 Ω differential twinax, usually 24–30 AWG. A QSFP assembly bundles four transmit and four receive pairs.

- **Passive DAC:** no electronics beyond an EEPROM identifying the cable. Loss must stay within the host SerDes equalization budget, which limits length.
- **Active DAC:** adds a redriver or retimer in the plug ends. This allows longer, thinner cable at higher power.
- **Active Optical Cable (AOC):** fixed-length fiber with built-in optical transceivers. It is lighter, longer-reach and immune to EMI and ground potential differences, at higher cost and power.

Typical passive reach is about 1–7 m at 10 Gb/s, about 3–5 m at 25 Gb/s, and about 3–5 m at 100 Gb/s per QSFP28 link, depending on AWG, vendor and host. The channel's loss at the Nyquist frequency governs reach:

$$f_N = \frac{R_{baud}}{2}, \qquad IL(f) \approx k_c\sqrt{f} + k_d f$$

A 10.3125 GBd lane has $f_N \approx 5.16$ GHz, and a 25.78125 GBd lane has $f_N \approx 12.9$ GHz.

Operational notes:

- **Vendor coding:** some switches reject third-party EEPROM codes. Use compatible or vendor-coded assemblies.
- **Bend radius:** twinax is stiff, and tight bends add return loss and CRC errors.
- **Isolation:** the shield bonds to chassis through the module cage at both ends. Use fiber or isolated links between cabinets with different ground potentials.
- **Industrial grade:** select assemblies with an extended temperature rating when cabinet conditions require it.

### Installation Practices

- **Bend radius:** follow the datasheet. A common rule is about 10× OD static, with larger radii during pulling and for dynamic flex.
- **Pulling tension and crush:** exceeding limits deforms the dielectric and shifts $Z_0$, creating reflection points.
- **Termination quality:** use the correct crimp or compression tool, strip dimensions and connector type for the cable. Poor crimps are a leading cause of intermittent coax faults.
- **Minimize connectors and adapters:** each one is a potential impedance discontinuity.
- **Grounding:** coax shields carry signal return, so they must be continuous. Manage ground loops with isolation hardware and by following the network vendor's grounding guidance. For twinax, ground the shield per the fieldbus installation guide, typically at a single point for low-frequency systems to avoid circulating currents.
- **Segregation:** route away from power conductors and VFD output cables. Industrial premises cabling guidance appears in IEC 61918, ISO/IEC 11801-3 and ANSI/TIA-1005.
- **Environment:** select jackets for oil, UV, chemicals, flame rating (UL CM/CMR/CMP/CATV classes, IEC 60332) and low smoke zero halogen (LSZH) where required. Use high-flex constructions for drag chains and robots.
- **Weatherproofing:** seal outdoor connectors with self-amalgamating tape or adhesive-lined heat shrink. Use drip loops and surge arrestors on antenna feeds, bonded to a proper ground.
- **Intrinsic safety:** cable capacitance and inductance count toward the entity parameters of an intrinsically safe loop, so include them in the safety calculation.
- **Powered coax:** when a cable carries DC (GPS LNA bias, CoaXPress), CCS center conductors limit current because of their higher resistance.

### Testing and Troubleshooting

**Time-Domain Reflectometry (TDR)** sends a fast edge down the cable and measures reflections to locate impedance discontinuities, opens and shorts. Distance to a fault is:

$$d = \frac{VF \cdot c \cdot t}{2}$$

where $t$ is the round-trip echo time.

Common tools include a multimeter (loop resistance, termination checks), a TDR or cable analyzer, a vector network analyzer (return loss, insertion loss, distance-to-fault), a signal-level meter for broadband systems, and BER or error-counter tests for DAC links. On Linux hosts, module and cable data can be read with:

```bash
ethtool -m eth1
ethtool eth1
ethtool -S eth1
```

Support for `ethtool -m` varies with driver and module type.

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Intermittent errors | Poor crimp, corroded BNC, kinked cable | Re-terminate, replace cable, check bend radius |
| High reflections, no link | Missing or extra terminator, wrong impedance part | Verify terminators and 50/75 Ω part matching |
| Hum or noise | Ground loop, damaged shield | Check bonding, add isolation, replace cable |
| Bus unstable as nodes are added | Segment limit exceeded | Recalculate length vs tap count, add repeater |
| Water ingress | Unsealed outdoor connector | Replace damaged section, re-seal |
| DAC unsupported or errors | Vendor lock, over-length, wrong rate | Use compatible assembly, shorten, check host speed |
| Rising CRC errors on DAC | Over-bend, damaged shield | Replace assembly, re-route |

### Worked Calculation Script

**Example**

```python
import math

C0 = 299_792_458.0  # speed of light, m/s
MU0 = 4e-7 * math.pi
SIGMA_CU = 5.8e7    # copper conductivity, S/m

def coax_z0(D_mm, d_mm, er):
    return (138.0 / math.sqrt(er)) * math.log10(D_mm / d_mm)

def velocity_factor(er):
    return 1.0 / math.sqrt(er)

def capacitance_pf_per_m(z0, vf):
    return 1e12 / (z0 * vf * C0)

def reflection(zl, z0):
    g = (zl - z0) / (zl + z0)
    vswr = (1 + abs(g)) / (1 - abs(g))
    rl_db = -20 * math.log10(abs(g)) if g != 0 else float("inf")
    return g, vswr, rl_db

def tdr_distance_m(round_trip_s, vf):
    return vf * C0 * round_trip_s / 2.0

def controlnet_max_segment_m(taps):
    return 1000.0 - 16.3 * (taps - 2)

def skin_depth_um(f_hz):
    return 1e6 / math.sqrt(math.pi * f_hz * MU0 * SIGMA_CU)

def scaled_loss_db(a_ref_db_per_100m, f_ref_mhz, f_mhz, length_m):
    # Conductor-dominated approximation: loss scales with sqrt(f)
    return a_ref_db_per_100m * math.sqrt(f_mhz / f_ref_mhz) * length_m / 100.0

print(f"Z0 (RG-58-like geometry): {coax_z0(2.95, 0.9, 2.25):.1f} ohm")
print(f"Velocity factor: {velocity_factor(2.25):.3f}")
print(f"C at Z0=50, VF=0.66: {capacitance_pf_per_m(50, 0.66):.1f} pF/m")
g, s, rl = reflection(75, 50)
print(f"75 ohm load on 50 ohm line: gamma={g:.3f}, VSWR={s:.2f}, RL={rl:.2f} dB")
print(f"TDR echo 1.2 us -> {tdr_distance_m(1.2e-6, 0.66):.1f} m")
print(f"ControlNet segment, 20 taps: {controlnet_max_segment_m(20):.1f} m")
print(f"ControlNet segment, 48 taps: {controlnet_max_segment_m(48):.1f} m")
print(f"Skin depth Cu @ 1 MHz: {skin_depth_um(1e6):.2f} um")
print(f"Skin depth Cu @ 100 MHz: {skin_depth_um(100e6):.2f} um")
print(f"Estimated loss RG-58-class, 50 m @ 400 MHz: {scaled_loss_db(16, 100, 400, 50):.1f} dB")
```

**Output**



```
Z0 (RG-58-like geometry): 47.4 ohm
Velocity factor: 0.667
C at Z0=50, VF=0.66: 101.1 pF/m
75 ohm load on 50 ohm line: gamma=0.200, VSWR=1.50, RL=13.98 dB
TDR echo 1.2 us -> 118.7 m
ControlNet segment, 20 taps: 706.6 m
ControlNet segment, 48 taps: 250.2 m
Skin depth Cu @ 1 MHz: 66.09 um
Skin depth Cu @ 100 MHz: 6.61 um
Estimated loss RG-58-class, 50 m @ 400 MHz: 16.0 dB
```

The calculated 47.4 Ω is slightly below 50 Ω because stranded conductors have a different effective diameter than the nominal value assumed here. The $\sqrt{f}$ loss scaling ignores dielectric loss, so real loss at higher frequency is somewhat larger.

### Selection Guidance

```mermaid
flowchart TD
    A["Define link requirement"] --> B{"Carries RF, video or timing signal?"}
    B -- Yes --> C["Coax: choose Z0, loss budget, connector"]
    B -- No --> D{"Short rack-level link at 10G or higher?"}
    D -- Yes --> E["Twinax DAC or AOC"]
    D -- No --> F{"Legacy fieldbus specifies twinax?"}
    F -- Yes --> G["Use the mandated cable, e.g. Blue Hose"]
    F -- No --> H{"Distance over 100 m or ground potential differences?"}
    H -- Yes --> I["Fiber optic"]
    H -- No --> J["Shielded twisted pair Ethernet or fieldbus cable"]
```

| Property | Coax | Twinax | Shielded Twisted Pair | Fiber |
| --- | --- | --- | --- | --- |
| Signal mode | Unbalanced | Balanced | Balanced | Optical |
| EMI immunity | Good with quality shield | Very good | Very good | Immune |
| Galvanic isolation | None | None | None | Complete |
| Typical reach | Short to long, loss-limited | Short (high speed) to long (low speed) | 100 m class | Up to km |
| Field termination | Practical with tools | Fieldbus: yes; DAC: no | Practical | Needs specialized tools |
| Typical cost | Low to moderate | Low (DAC) to moderate | Low | Higher |

### Standards and Compliance

- **IEC 61196:** coaxial communication cables
- **IEC 61169 / IEC 60169:** RF connectors
- **MIL-C-17:** origin of RG designations
- **IEEE 802.3:** 10BASE5 and 10BASE2 coax, 1000BASE-CX (Clause 39), 10GBASE-CX4 (Clause 54), and later copper twinax PHYs (40GBASE-CR4, 100GBASE-CR4, 25GBASE-CR)
- **SFF-8431, SFF-8636 and related multi-source agreements:** SFP+ and QSFP module and cable interfaces
- **SMPTE ST 259 / ST 424 / ST 2082:** SDI over 75 Ω coax
- **ANSI/TIA-568.4:** broadband coaxial cabling
- **IEC 61158 / IEC 61784:** ControlNet physical layer and profiles
- **IEC 61918, ISO/IEC 11801-3, ANSI/TIA-1005:** industrial premises cabling and installation
- **MIL-STD-1553:** twinax data bus
- **NEC Article 820 and UL CATV/CM ratings:** installation and flame classification (regional rules vary)

**Conclusion**

Coax and twinax are controlled-impedance, shielded copper media. Coax suits RF, video, timing and legacy controller networks such as ControlNet. Twinax suits balanced fieldbus links like Blue Hose and short, high-speed equipment interconnects like DAC. In both, impedance consistency, correct terminators, quality terminations, appropriate shielding and sound grounding determine reliability. Each medium has fixed length and loading limits that must be checked against the vendor's planning guides. Where distance, isolation or EMI conditions exceed what copper can deliver, move to fiber.

**Related Topics**

- Shielded Twisted Pair (STP) and Industrial Ethernet Cabling Categories
- Fiber Optic Cabling and Media Converters
- Single Pair Ethernet (SPE) and Ethernet-APL
- Grounding, Shielding and EMC Practices for Industrial Cabling
- Industrial Connectors: M12, M8, RJ45 and BNC
- Cable Testing: TDR, VNA and Certification
- Surge Protection for Antenna and Signal Lines
- ControlNet and CIP Network Planning
- PROFIBUS and FOUNDATION Fieldbus Physical Layers
- Intrinsic Safety and Hazardous-Area Cabling