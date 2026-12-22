## Field Junction Boxes and Cable Trays


**Scope and Applicability Note**

This reference covers the field-side wiring infrastructure that connects PLC-controlled instruments, sensors and actuators to marshalling cabinets and control panels. Code articles, standard numbers and numerical values are typical. Requirements vary by jurisdiction, adopted code edition, project specification and manufacturer. Always confirm against the governing documents (for example NFPA 70 / NEC, IEC standards, and the site engineering specification).

### Purpose and Role in a PLC Architecture

A **field junction box (JB)** is an enclosure placed near a group of field devices. It terminates their individual cables and, in most designs, transitions them to a smaller number of larger multi-pair or multicore **home-run cables** that run to a marshalling cabinet or PLC I/O panel.

A **cable tray** is a rigid, open or semi-open support structure that carries those cables (and other cable groups) along a planned route. Together they provide the following:

- **Consolidation:** Many device cables become a few home-run cables, which reduces cable length, labor and tray space.
- **Test and isolation points:** Terminals, disconnects and test points allow loop checks and fault isolation without opening the control cabinet.
- **Environmental protection:** The enclosure rating protects terminations from water, dust, corrosion and impact.
- **Segregation and EMC control:** Cable groups with different noise emission and susceptibility are physically separated. A bonded metal tray also reduces electromagnetic coupling.
- **Maintainability:** Tagged, scheduled and documented cable routes simplify troubleshooting and modification.

**Electromagnetic compatibility (EMC)** is the ability of equipment to operate correctly in its electromagnetic environment without causing unacceptable interference to other equipment. Many EMC outcomes in a PLC installation are decided by JB and tray design.

**Key Points**

- The JB is the termination point and the tray is the transport path. Both must be designed together with the grounding, segregation and hazardous-area strategy.
- Poor JB and tray practice (moisture ingress, overfilled trays, mixed power and signal cables, unbonded tray joints) is a common root cause of intermittent PLC I/O faults.
- Remote or distributed I/O in a field enclosure is an alternative to a passive JB. It replaces many copper home-run pairs with a network cable.

### Wiring Path Overview

(svg_diagram) The following illustration shows the typical signal path from field devices through a junction box and cable tray to a marshalling or PLC panel, along with the bonding network.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Field Wiring Path: Device to Junction Box to Tray to Cabinet (svg_diagram)</text>

<text x="95" y="52" text-anchor="middle" font-weight="bold" fill="`#111111`">Field devices</text>

<rect x="20" y="60" width="150" height="44" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="1.5" />

<text x="95" y="86" text-anchor="middle" fill="`#111111`">Transmitter 4-20 mA</text>

<rect x="20" y="120" width="150" height="44" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="1.5" />

<text x="95" y="146" text-anchor="middle" fill="`#111111`">Discrete limit switch</text>

<rect x="20" y="180" width="150" height="44" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="1.5" />

<text x="95" y="206" text-anchor="middle" fill="`#111111`">Solenoid valve 24 VDC</text>

<rect x="20" y="240" width="150" height="44" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="1.5" />

<text x="95" y="266" text-anchor="middle" fill="`#111111`">Thermocouple / RTD</text>

<line x1="170" y1="82" x2="270" y2="82" stroke="#333333" stroke-width="2" />
<line x1="170" y1="142" x2="270" y2="142" stroke="#333333" stroke-width="2" />
<line x1="170" y1="202" x2="270" y2="202" stroke="#333333" stroke-width="2" />
<line x1="170" y1="262" x2="270" y2="262" stroke="#333333" stroke-width="2" />
<text x="220" y="52" text-anchor="middle" font-size="11" fill="#111111">Branch cables</text>
<rect x="270" y="45" width="200" height="265" fill="#fff7e0" stroke="#b07a00" stroke-width="2" />
<text x="370" y="64" text-anchor="middle" font-weight="bold" fill="#111111">Field Junction Box</text>
<rect x="285" y="74" width="170" height="40" fill="#ffffff" stroke="#b07a00" />
<text x="370" y="91" text-anchor="middle" font-size="11" fill="#111111">Analog signal terminals</text>
<text x="370" y="106" text-anchor="middle" font-size="11" fill="#111111">pairs + isolated shield bus</text>
<rect x="285" y="124" width="170" height="40" fill="#e3efff" stroke="#2b5d9b" />
<text x="370" y="141" text-anchor="middle" font-size="11" fill="#111111">IS terminals (blue)</text>
<text x="370" y="156" text-anchor="middle" font-size="11" fill="#111111">separated from non-IS</text>
<rect x="285" y="174" width="170" height="40" fill="#ffffff" stroke="#b07a00" />
<text x="370" y="191" text-anchor="middle" font-size="11" fill="#111111">24 VDC / discrete</text>
<text x="370" y="206" text-anchor="middle" font-size="11" fill="#111111">terminals (fused / test)</text>
<rect x="285" y="224" width="170" height="40" fill="#e6f5e6" stroke="#2f7a2f" />
<text x="370" y="241" text-anchor="middle" font-size="11" fill="#111111">PE bar (bonded to body)</text>
<text x="370" y="256" text-anchor="middle" font-size="11" fill="#111111">shield bus (isolated)</text>
<text x="370" y="292" text-anchor="middle" font-size="11" fill="#111111">Glands: bottom / side entry</text>
<line x1="480" y1="150" x2="680" y2="150" stroke="#666666" stroke-width="3" />
<line x1="480" y1="210" x2="680" y2="210" stroke="#666666" stroke-width="3" />
<line x1="490" y1="150" x2="490" y2="210" stroke="#888888" stroke-width="2" />
<line x1="510" y1="150" x2="510" y2="210" stroke="#888888" stroke-width="2" />
<line x1="530" y1="150" x2="530" y2="210" stroke="#888888" stroke-width="2" />
<line x1="550" y1="150" x2="550" y2="210" stroke="#888888" stroke-width="2" />
<line x1="570" y1="150" x2="570" y2="210" stroke="#888888" stroke-width="2" />
<line x1="590" y1="150" x2="590" y2="210" stroke="#888888" stroke-width="2" />
<line x1="610" y1="150" x2="610" y2="210" stroke="#888888" stroke-width="2" />
<line x1="630" y1="150" x2="630" y2="210" stroke="#888888" stroke-width="2" />
<line x1="650" y1="150" x2="650" y2="210" stroke="#888888" stroke-width="2" />
<line x1="670" y1="150" x2="670" y2="210" stroke="#888888" stroke-width="2" />
<line x1="470" y1="180" x2="690" y2="180" stroke="#1b7f3b" stroke-width="6" />
<text x="580" y="138" text-anchor="middle" font-weight="bold" fill="#111111">Cable tray (ladder)</text>
<text x="600" y="232" text-anchor="middle" font-size="11" fill="#111111">Home-run multipair cable</text>
<text x="600" y="248" text-anchor="middle" font-size="11" fill="#111111">tray bonded at every joint</text>
<rect x="690" y="45" width="195" height="265" fill="#eaf7ea" stroke="#2f7a2f" stroke-width="2" />
<text x="787" y="64" text-anchor="middle" font-weight="bold" fill="#111111">Marshalling / PLC Panel</text>
<rect x="702" y="74" width="171" height="40" fill="#ffffff" stroke="#2f7a2f" />
<text x="787" y="99" text-anchor="middle" font-size="11" fill="#111111">Field terminal rows</text>
<rect x="702" y="124" width="171" height="40" fill="#ffffff" stroke="#2f7a2f" />
<text x="787" y="149" text-anchor="middle" font-size="11" fill="#111111">PLC I/O modules</text>
<rect x="702" y="174" width="171" height="40" fill="#ffffff" stroke="#2f7a2f" />
<text x="787" y="191" text-anchor="middle" font-size="11" fill="#111111">Shield ground bar</text>
<text x="787" y="206" text-anchor="middle" font-size="11" fill="#111111">(single-point shield earth)</text>
<rect x="702" y="224" width="171" height="40" fill="#ffffff" stroke="#2f7a2f" />
<text x="787" y="249" text-anchor="middle" font-size="11" fill="#111111">Main PE bus</text>
<rect x="270" y="360" width="615" height="16" fill="#d9d9d9" stroke="#555555" />
<text x="577" y="372" text-anchor="middle" font-size="11" fill="#111111">Equipotential bonding network / ground grid</text>
<line x1="370" y1="310" x2="370" y2="360" stroke="#2f7a2f" stroke-width="2" stroke-dasharray="6,4" />
<text x="378" y="340" font-size="11" fill="#111111">PE bond</text>
<line x1="495" y1="210" x2="495" y2="360" stroke="#2f7a2f" stroke-width="2" stroke-dasharray="6,4" />
<text x="503" y="300" font-size="11" fill="#111111">Tray bond</text>
<line x1="787" y1="310" x2="787" y2="360" stroke="#2f7a2f" stroke-width="2" stroke-dasharray="6,4" />
<text x="795" y="340" font-size="11" fill="#111111">PE / earth</text>

<text x="20" y="410" font-size="11" fill="`#111111`">Solid lines: signal and power cables. Dashed lines: protective and equipotential bonding.</text>

</svg>

### Field Junction Boxes

#### Types and Functions

| JB Type | Function | Typical Content |
| --- | --- | --- |
| General instrument JB | Collects individual device cables into a multipair home-run | Feed-through terminals, shield bus, PE bar |
| Discrete/power JB | Handles 24 VDC or low-voltage control wiring | Fused terminals, disconnect terminals, LED terminals |
| Intrinsically safe (IS) JB | Terminates IS circuits in hazardous areas | Blue terminals, separate compartment, IS marking |
| Increased-safety JB (Ex e) | Terminates non-IS circuits in Zone 1/2 | Certified terminals, certified glands |
| Flameproof JB (Ex d, Class I Div 1 type) | Contains an internal explosion | Heavy cast enclosure, threaded flame paths |
| Fieldbus JB (segment coupler) | Trunk-and-spur topology for fieldbus devices | Spur short-circuit protection, terminators |
| Remote I/O enclosure | Houses distributed I/O modules and a network switch | DIN rail I/O, power supply, Ethernet or fieldbus connectors |
| Thermocouple JB | Terminates thermocouple extension cable | Alloy-matched terminals or an isothermal block |

**Intrinsic safety (IS)** is a protection technique that limits electrical and thermal energy in a circuit below the level that can ignite a specific hazardous atmosphere, even under fault conditions.

#### Enclosure Ratings and Materials

Enclosure ratings describe resistance to ingress and environmental hazards.

| Rating | Meaning | Typical Equivalent |
| --- | --- | --- |
| NEMA 4 | Watertight and dust-tight, hose-directed water | Roughly IP66 |
| NEMA 4X | NEMA 4 plus corrosion resistance | Roughly IP66 |
| NEMA 6 | Temporary submersion | Roughly IP67 |
| NEMA 12 | Indoor dust and drip protection | Roughly IP52 |
| NEMA 7 / Ex d | Explosion-proof (Class I) | Ex d (IEC 60079-1) |
| IP65 / IP66 / IP67 | Dust-tight plus water jets / powerful jets / immersion | IEC 60529 |

NEMA 250 provides NEMA-to-IP approximations, but IP ratings cannot be converted into NEMA types because NEMA includes tests (such as corrosion and icing) that IP does not.

| Material | Strengths | Limitations |
| --- | --- | --- |
| Painted carbon steel | Low cost, rigid, good EMC | Corrodes if coating is damaged |
| 304 / 316 stainless steel | Corrosion and washdown resistant | Higher cost, heavier |
| Aluminum (copper-free alloy) | Light, corrosion-resistant, common for Ex | Lower impact resistance |
| GRP (fiberglass-reinforced polyester) | Excellent chemical and marine resistance, non-conductive | No EMC shielding, needs separate bonding |
| Polycarbonate | Low cost, light, transparent lid option | UV and temperature limits, no EMC shielding |

**Key Points**

- Match the enclosure rating to the environment (washdown, dust, outdoor, corrosive atmosphere) and to the hazardous area classification.
- A non-metallic enclosure provides no shielding. Cable shields and armor must be bonded through a dedicated PE or shield terminal, not through the body.
- Use UV-stabilized components and stainless hardware outdoors.

#### Internal Layout and Terminal Selection

A good layout separates functions in distinct zones and provides access.

- **Zones:** Keep IS, low-level analog, 24 VDC discrete and any higher-voltage circuits in separate areas, divided by barriers or physical distance.
- **Terminal types:** Screw-clamp terminals are common. Spring-cage or push-in terminals resist vibration loosening and reduce installation time. Use wire-end ferrules on stranded conductors.
- **Special terminals:** Fused terminals for 24 VDC loops, disconnect (knife) terminals for loop isolation and testing, LED terminals for indication, and green/yellow PE terminals.
- **Color conventions:** Light blue for IS circuits. Orange is commonly used for foreign voltages that stay live when the main supply is isolated, per site standard.
- **Spare capacity:** Commonly 10% to 20% spare terminals and spare pairs in the home-run cable.

The terminal count with spare capacity $s$ (a fraction) is:

$$N_{terminals} = \lceil N_{used}(1+s) \rceil$$

**Example**

A JB serves 38 used pairs with 20% spare capacity:

$$N_{terminals} = \lceil 38 \times 1.2 \rceil = \lceil 45.6 \rceil = 46$$

**Output**

The home-run cable should have at least 46 pairs, so the next standard size (for example 48 pairs) would be selected.

#### Cable Entry, Glands and Sealing

- **Entry position:** Prefer bottom or side entries. Top entries let water run down the cable into the enclosure.
- **Drip loop:** Form a drip loop below the entry so water drips off before reaching the gland.
- **Gland selection:** Match the gland size to the cable outer diameter (OD) range and the ingress rating of the enclosure.
- **EMC glands:** Provide 360° contact between the cable shield or armor and the gland body for high-frequency shield termination.
- **Armor glands:** Cones or clamps grip steel wire armor (SWA) or braid and bond it to the enclosure or an internal bonding ring.
- **Unused entries:** Fit certified blanking plugs of equal rating (never ordinary plastic caps in Ex areas).
- **Hazardous areas:** Glands, plugs and seal fittings must be certified for the area. Conduit systems typically require sealing fittings at specified locations (NEC Articles 501 and 505; IEC 60079-14).
- **Breathers and drains:** Use certified breather-drain plugs where condensation is expected. They relieve pressure and let moisture escape, but they can reduce effective ingress protection in some designs, so verify the rating.

#### Shield Termination and Grounding Inside the JB

A **cable shield** is a conductive layer (foil or braid) around conductors that reduces coupled noise. A **drain wire** is a bare conductor in contact with a foil shield to simplify termination.

Typical practice for analog instrument cabling:

1. Terminate each pair's shield on an **insulated (isolated) shield bus** inside the JB so shield continuity passes through to the home-run cable without touching the enclosure.
2. Connect the shield to earth at **one point**, normally at the PLC or marshalling cabinet shield ground bar, to avoid ground loops.
3. Keep the PE bar (safety ground) separate from the shield bus. Bond the PE bar to the enclosure body and the grounding system.
4. Keep unshielded conductor length at terminations short, and insulate and tape shield drain wires so they cannot touch grounded metal.

For high-frequency noise (VFD cables, industrial Ethernet, fast digital signals), a 360° bond to the enclosure at the entry point (through an EMC gland or connector) is often preferred. Whether single-point or multipoint shield grounding is appropriate depends on frequency content, cable length and the site grounding system, so follow the device manufacturer guidance and project standard.

**Key Points**

- Keep the shield bus insulated from the JB body for single-point shield grounding of low-frequency analog signals.
- Do not use the shield or drain wire as a signal conductor or a power return.
- Do not let shields touch each other unless the design specifically intends it.

#### Special Signal Considerations

| Signal Type | JB Considerations |
| --- | --- |
| 4-20 mA analog | Individually shielded pairs, keep away from power, avoid extra terminations |
| Thermocouple | Use extension cable of matching alloy and thermocouple-grade terminals. Mixed-metal junctions in a JB create parasitic thermocouple junctions that cause measurement error. |
| RTD (3-wire/4-wire) | Keep conductor lengths and resistances matched, use all conductors of a single cable |
| Discrete 24 VDC | Fused or disconnect terminals, separate from analog pairs |
| Fieldbus (FOUNDATION Fieldbus H1, PROFIBUS PA) | Trunk-spur topology, spur short-circuit protection, correct terminators |
| Industrial Ethernet | Prefer sealed connectors (for example M12) or a field switch over loose copper terminations. The copper channel limit is typically 100 m. Fiber can be used for long runs or electrically harsh areas. |

**Loop voltage budget (4-20 mA)**

The maximum allowed cable resistance depends on the supply voltage $V_{ps}$, the transmitter minimum terminal voltage $V_{tx,min}$, the loop current at upper alarm $I_{max}$, and the load (input) resistance $R_{load}$:

$$R_{cable,max} = \frac{V_{ps} - V_{tx,min}}{I_{max}} - R_{load}$$

**Example**

Assume $V_{ps}=24$ V, $V_{tx,min}=10.5$ V (device-specific), $I_{max}=22$ mA and $R_{load}=250$ Ω:

$$R_{cable,max} = \frac{24 - 10.5}{0.022} - 250 \approx 613.6 - 250 = 363.6\ \Omega$$

**Output**

With 0.75 mm² copper at about 26 Ω/km per conductor (52 Ω/km loop resistance), the resistance budget would allow about 7 km, so cable length rarely limits a typical plant loop. The practical JB risks are intermittent contact, moisture leakage and corrosion, not the resistance budget.

#### Intrinsically Safe and Hazardous Location JBs

- **Area classification:** The JB must suit the classified location (Class/Division or Zone, gas group and temperature class) per NEC Articles 500 to 506 or IEC 60079.
- **IS wiring separation:** IS circuits are kept separate from non-IS circuits, commonly by about 50 mm (2 in) clearance or a grounded metal partition (see NEC Article 504 and IEC 60079-14).
- **Identification:** IS wiring and terminals are marked, commonly light blue.
- **Entity parameters:** The safety barrier or isolator output parameters ($U_o$, $I_o$, $P_o$, $C_o$, $L_o$) must be compatible with the field device input parameters ($U_i$, $I_i$, $P_i$, $C_i$, $L_i$) plus cable parameters:

$$U_o \le U_i, \quad I_o \le I_i, \quad P_o \le P_i$$



$$C_i + C_{cable} \le C_o, \quad L_i + L_{cable} \le L_o$$

**Example** (illustrative values)

A barrier has $C_o = 0.083\ \mu F$ and $L_o = 3.9$ mH. The field device has $C_i = 5$ nF and $L_i = 10\ \mu H$. The cable is 300 m with 200 pF/m and 1 µH/m.

$$C_{cable} = 300 \times 200\ pF = 0.060\ \mu F, \quad C_i + C_{cable} = 0.065\ \mu F \le 0.083\ \mu F$$



$$L_{cable} = 300 \times 1\ \mu H = 0.3\ mH, \quad L_i + L_{cable} \approx 0.31\ mH \le 3.9\ mH$$

**Output**

Both capacitance and inductance conditions are satisfied, so the cable length is acceptable (voltage and current conditions must also be checked against the actual datasheets).

#### Thermal and Moisture Management

- **Condensation:** Temperature swings cause moisture inside sealed enclosures. Use breather-drains, a small thermostatically controlled heater, or desiccant, as appropriate.
- **Solar load:** Outdoor enclosures in direct sun benefit from sunshades or light-colored finishes.
- **Heat from electronics:** Remote I/O enclosures with power supplies dissipate heat. The allowable internal dissipation for passive cooling is approximately:

$$P_{allowed} = k \cdot A \cdot \Delta T$$

where $k$ is the heat transfer coefficient, $A$ is the effective radiating surface area and $\Delta T$ is the allowed internal-to-ambient rise.

**Example**

For painted steel, $k \approx 5.5\ W/(m^2 \cdot K)$ (typical; stainless is lower, near 3.7), with $A = 0.8\ m^2$ and $\Delta T = 15$ K:

$$P_{allowed} = 5.5 \times 0.8 \times 15 = 66\ W$$

**Output**

About 66 W of internal dissipation can be tolerated passively, before considering solar load and the maximum temperature rating of the installed components.

#### Mounting and Access

- Mount at a height that provides safe access, commonly 1.2 m to 1.5 m to the enclosure center, per project standard.
- Keep required working clearance in front of the enclosure for the door swing and technician access.
- Use stainless or corrosion-resistant supports outdoors. Avoid mounting in locations subject to vehicle impact, washdown spray or vibration, or add guards or vibration isolation.

### Cable Trays

#### Types

| Tray Type | Construction | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- | --- |
| Ladder | Two side rails with rungs (commonly 150, 230, 300 mm or 6, 9, 12 in) | High load, long spans, good ventilation, easy cable entry and exit | Weakest shielding, cables unsupported between rungs | Power and heavy mixed cable runs |
| Ventilated trough | Continuous bottom with ventilation slots | Good support for small cables, partial ventilation | Heavier than ladder | Instrument and control cable |
| Solid bottom | Continuous solid bottom | Best EMC and mechanical protection, supports small cables | Poor ventilation, traps water and heat unless drained | Sensitive signals, data cable |
| Channel | Narrow trough, 75 to 150 mm | Small, simple branches | Low capacity | Short drops |
| Wire mesh (basket) | Welded wire grid | Lightweight, fast installation, flexible routing | Lower load, sharp wire ends need care | Indoor control and data cabling |

#### Materials and Finishes

| Material | Suitability |
| --- | --- |
| Pre-galvanized steel | Indoor, dry, light-duty |
| Hot-dip galvanized (after fabrication) | Outdoor and industrial, general purpose |
| Aluminum | Corrosion-resistant, light, non-magnetic, high thermal expansion |
| Stainless steel (304/316L) | Washdown, chemical and marine environments |
| FRP (fiberglass) | Highly corrosive areas, non-conductive, requires a separate bonding conductor |

#### Load Class and Support Spacing

Tray manufacturers rate trays by load per unit length at a given support span. NEMA VE 1 designates load classes with a number (load in lb/ft, for example 8, 12, 16, 20) and a letter (support span, for example A for 12 ft, B for 20 ft, C for 25 ft). Verify the exact classification table in the edition you are using.

The total distributed cable weight must not exceed the tray's rated load for the chosen span:

$$w_{total} = \sum_{i} n_i \, w_i \le w_{rated}$$

where $n_i$ is the number of cables of type $i$ and $w_i$ is the weight per meter of that cable.

Other loading considerations include a concentrated load (NEMA VE 1 includes a concentrated load test, commonly 200 lb or about 91 kg), and, outdoors, wind, snow and ice loads. Support tray at manufacturer-specified intervals, and support fittings and expansion joints per the manufacturer and NEMA VE 2 installation guidance.

#### Fill Limits

NEC Article 392 limits how much of the tray cross-section may be occupied. For multiconductor control and signal cables only, the commonly cited maximum fill is about 50% of the interior cross-sectional area for ladder or ventilated trough tray and about 40% for solid-bottom tray. Verify against the adopted code edition, because the exact rule, the maximum usable depth considered and the treatment of mixed cable types differ.

**Example**

Tray: 300 mm wide ladder, 100 mm usable depth. Cable: 12 mm OD multipair, mass 0.28 kg/m. Rated load: 20 lb/ft (about 29.76 kg/m).

Interior area and cable area:

$$A_{tray} = 300 \times 100 = 30{,}000\ mm^2$$



$$A_{cable} = \frac{\pi \times 12^2}{4} \approx 113.1\ mm^2$$

Area-limited cable count at 50% fill:

$$N_{area} = \left\lfloor \frac{0.5 \times 30{,}000}{113.1} \right\rfloor = 132$$

Weight-limited cable count:

$$N_{weight} = \left\lfloor \frac{29.76}{0.28} \right\rfloor = 106$$

**Output**

The weight limit governs, so the maximum is 106 cables. At 132 cables, the load would be about 36.96 kg/m (roughly 24.8 lb/ft), which exceeds the 20 lb/ft rating. To carry more cables, use a higher load class, shorter support spacing or an additional tray.

#### Thermal Expansion

Tray length changes with temperature:

$$\Delta L = \alpha \cdot L \cdot \Delta T$$

**Example**

A 30 m run subject to a 50 K temperature swing:

- Aluminum, $\alpha \approx 23.6 \times 10^{-6}\ /K$: $\Delta L = 23.6 \times 10^{-6} \times 30 \times 50 = 0.0354\ m \approx 35.4$ mm
- Steel, $\alpha \approx 12 \times 10^{-6}\ /K$: $\Delta L = 12 \times 10^{-6} \times 30 \times 50 = 0.018\ m = 18$ mm

**Output**

Long outdoor runs, especially aluminum, require expansion joints (with bonding jumpers across them) at intervals set by the manufacturer and the expected temperature range.

#### Bends, Fittings and Vertical Runs

- **Fitting radius:** Tray fitting radii are commonly 300, 600 and 900 mm (12, 24, 36 in). The radius must not be smaller than the largest minimum bend radius of any cable it carries. Minimum bend radius is cable-specific, often in the range of 8 to 12 times the cable outer diameter, so follow the manufacturer's value.
- **Vertical runs:** Use closer rung spacing (commonly 300 mm or less, per manufacturer) and secure cables with ties or clamps at regular intervals so their weight does not hang on the terminations.
- **Sharp edges:** Use edge protection, bushings or radius drop-outs where cables leave the tray so the jacket is not cut.
- **Cable entry and exit:** Prefer smooth drop-out fittings. Avoid pulling cable over unprotected tray edges.

#### Permitted Cable Types

NEC Article 392 permits specific wiring methods in cable tray. Common types for PLC field wiring include:

- **TC (Tray Cable)** and **TC-ER (exposed run)**: Power and control tray cable (NEC Article 336).
- **ITC (Instrumentation Tray Cable)**: For instrumentation and control circuits (NEC Article 727).
- **PLTC (Power-Limited Tray Cable)**: For Class 2/3 and power-limited circuits (NEC Article 725).
- **MC / MC-HL** and armored cables: For mechanical protection or hazardous areas.
- **Flame ratings:** Cables in tray are generally required to be listed for tray use and to pass tray flame tests (for example, IEEE 1202 type tests or equivalent). Low-smoke, halogen-free (LSZH) jackets are often specified for enclosed or occupied spaces.

Only listed and marked cables of the correct type may be installed in tray. Hazardous areas further restrict which cable types and tray installations are permitted (NEC Articles 501, 505, 506), so verify the area classification rules before routing.

#### Segregation of Cable Groups

Cables with different noise emission or susceptibility should be segregated in the tray. IEEE 518 and similar guidance group signals by susceptibility level.

| Level | Description | Examples |
| --- | --- | --- |
| 1 | Highly susceptible analog | 4-20 mA, thermocouple, RTD, load cells, low-level encoder signals |
| 2 | Digital and communications | 24 VDC discrete I/O, fieldbus, Ethernet |
| 3 | Control power | 120/230 VAC control, relay and contactor wiring |
| 4 | Power | Motor feeders, VFD output cables, large power feeders |

[Inference] The following separation values are indicative, commonly used design guidelines, and the specific values vary by standard, manufacturer and project specification:

| Between Levels | Same Tray (Divider) | Separate Trays |
| --- | --- | --- |
| 1 and 2 | Grounded metal divider | 50 to 150 mm |
| 1 and 3 | Grounded metal divider | 150 to 300 mm |
| 1 and 4 | Not recommended | 300 to 600 mm or more |
| 2 and 3 | Grounded metal divider | 150 mm |
| 3 and 4 | Divider or separate tray | 150 to 300 mm |

Cross different groups at 90° when they must intersect, since perpendicular crossing minimizes the coupled length.

```text
Cross-section of a divided ladder tray (text illustration)

+--------------------+---------------------+
|  Level 1 / 2       |   Level 3           |
|  (analog, digital) |   (control power)   |
|                    |                     |
|  [shielded pairs]  |   [control cables]  |
+--------------------+---------------------+
 ^ rail     ^ grounded metal divider        ^ rail

Level 4 (VFD / power feeders) -> separate tray at
 required spacing, not in the same tray as Level 1.
```

Rules from the NEC that apply to mixed systems include:

- **NEC 300.3(C):** Conductors of different systems may share a raceway only if all are insulated for the highest voltage present, with exceptions.
- **NEC Article 725:** Class 2 and Class 3 circuits have separation requirements from power and Class 1 conductors, and Article 392 permits some mixed-cable installations only with a solid fixed barrier (for example, between cables above and below 600 V).
- **Intrinsically safe circuits:** Separated from non-IS cables per NEC Article 504 and IEC 60079-14.

#### Bonding and Grounding of Tray

A cable tray system should be electrically continuous.

- **Bonding at joints:** Use splice plates with bonding hardware or bonding jumpers at every joint, expansion joint and non-continuous section.
- **Connection to ground:** Bond the tray to the facility grounding system at both ends and at intervals set by the project standard.
- **Tray as an equipment grounding conductor:** NEC 392.60 permits metal tray to serve as an equipment grounding conductor only when specific conditions are met (listed and marked tray, minimum cross-section per the code table, and continuity). Otherwise a separate conductor is installed.
- **Non-metallic tray:** Fiberglass tray needs a separate bonding or grounding conductor.
- **Signal ground separation:** The tray is a protective bonding path. It is not a signal return or a substitute for the instrument shield ground.

#### EMC Performance of the Tray

- A continuous, bonded metal tray with a solid cover reduces coupled interference compared with an open ladder.
- Solid-bottom or channel tray offers better shielding than ladder tray. Cables laid in the corners of a metal trough benefit from the walls.
- Steel (magnetic) tends to perform better against low-frequency magnetic fields, while aluminum and copper-bonded designs perform well at high frequency [Inference].
- Bonding quality dominates the result. A tray with unbonded joints can behave as an antenna, not a shield.
- Keep cables flat against the tray bottom and sides, and avoid loose loops that increase coupled area.

#### Hazardous Areas, Fire and Outdoor Conditions

- **Hazardous areas:** Tray use depends on the classification (Division or Zone) and the cable type. Sealing is required where cables cross from a hazardous area to a non-hazardous area, to prevent gas migration through the cable. Verify the sealing and installation requirements in the applicable code.
- **Fire barriers:** Where tray passes through fire-rated walls or floors, use listed firestop systems (see NEC 300.21).
- **Outdoor:** Use covers on outdoor trays to reduce solar heating, UV exposure and mechanical damage, and use drainage-capable designs and stainless or UV-rated ties.
- **Power cable heat:** Covered or stacked trays reduce ventilation for power cables, which can require ampacity derating (see NEC 392.80).

### Design Workflow

```mermaid
flowchart TD
    A["Collect I/O list and P&ID loop data"] --> B["Define area classification and environment"]
    B --> C{"Hazardous area?"}
    C -- "No" --> D["General purpose JB: NEMA 4X or IP66"]
    C -- "Yes" --> E{"Circuit type"}
    E -- "Intrinsically safe" --> F["Dedicated IS JB: blue terminals, 50 mm clearance, entity check"]
    E -- "Non-IS" --> G["Certified JB: Ex e, Ex d, or Class I Div 1 or 2 enclosure"]
    D --> H["Group signals by level and voltage class"]
    F --> H
    G --> H
    H --> I["Assign cable types and sizes"]
    I --> J["Route trays and select type, material, load class"]
    J --> K["Check fill, weight, bend radius and segregation"]
    K --> L{"Checks pass?"}
    L -- "No" --> J
    L -- "Yes" --> M["Specify bonding, expansion joints, supports"]
    M --> N["Produce JB, cable and tray schedules"]
    N --> O["Install, test, commission and document as-built"]
```

### Installation Best Practices

**Key Points**

- Install the complete tray system, including supports and bonding, before pulling cables (NEC 392 requires trays to be installed as a complete system).
- Keep a consistent tier arrangement for stacked trays, with adequate vertical spacing for access (commonly 300 mm or more, per code and manufacturer).
- Fasten cables at regular intervals, especially on vertical runs.
- Torque terminals to the manufacturer's values, and retorque where specified after thermal cycling.
- Leave service loops and keep conductors in the JB neatly dressed and labeled.
- Cap or plug unused entries and verify that gaskets are seated and undamaged before closing the lid.
- Do not run field wiring through the tray that is not part of the documented design.

### Testing and Commissioning

| Test | Purpose | Typical Practice |
| --- | --- | --- |
| Visual inspection | Check glands, gaskets, labeling, termination quality, bend radii | Before energization |
| Continuity | Verify each conductor and shield | Point-to-point from device to panel |
| Insulation resistance | Detect moisture or damage | Commonly 500 VDC test for instrument cabling, per project standard and device limits (disconnect electronics first) |
| Tray bonding continuity | Confirm electrical continuity across joints | Low-resistance measurement, with acceptance value per project specification |
| Ground resistance / PE check | Verify the grounding connection | Per site grounding specification |
| Shield continuity and isolation | Confirm single-point shield grounding | Check the shield is isolated at the JB and grounded only at the designated point |
| Loop check | Verify the I/O signal end to end | Simulate at the device and confirm at the PLC |

Always disconnect or protect sensitive electronics before insulation testing, because test voltages can damage field devices and I/O modules.

### Documentation and Labeling

- **Tag naming:** Use a consistent scheme (for example, JB-U100-01 for unit 100, box 01).
- **Terminal numbering:** Number terminals and tie them to the cable and loop drawings.
- **Schedules:** Maintain a JB schedule, cable schedule (cable tag, type, size, from, to, route) and tray schedule (tray ID, type, size, load class, material).
- **Wiring tables:** Include a terminal assignment table in each JB lid or document pocket.
- **As-built drawings:** Update after commissioning so changes made in the field are captured.

**Example**

```text
JB-U100-01 Terminal Schedule (excerpt)

Terminal  Cable Tag   Pair  Loop Tag   Description        Destination
1 / 2     C-1001-A    P01   FT-1001    Flow transmitter   PLC AI-01 ch0
3 / 4     C-1001-A    P02   PT-1002    Pressure xmtr      PLC AI-01 ch1
5 / 6     C-1001-A    P03   TT-1003    Temp transmitter   PLC AI-01 ch2
SH1       C-1001-A    SH    --         Shield bus         Panel shield bar
PE        --          --    --         Enclosure PE       Ground grid
```

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Intermittent analog reading | Loose or corroded terminal, moisture in JB | Inspect, reterminate, replace gasket or gland, use heater or breather |
| Noisy analog signal | Shield not terminated correctly, ground loop, cable close to VFD or power cable | Check single-point shield grounding, increase separation, use a divided tray |
| Wrong thermocouple reading | Copper terminals or splices on a thermocouple circuit | Use alloy-matched extension cable and terminals |
| Ground fault or leakage alarm | Water ingress, damaged cable jacket | Locate with insulation test, replace damaged cable, reseal the entry |
| Communication errors on Ethernet or fieldbus | Poor shield bonding, damaged connector, excessive length | Test the cable, check connectors and bonding, shorten the run or use fiber |
| Tray joint corrosion or heating | Missing bonding jumper, poor contact | Restore bonding, clean contact surfaces, replace hardware |
| Cable jacket damage in tray | Overfilled tray, sharp edges, tight bend | Reduce fill, add edge protection, increase bend radius |

### Common Mistakes

- Running analog instrument cables and VFD output cables in the same tray without a divider or required spacing.
- Treating the tray as the instrument signal ground.
- Leaving tray joints unbonded or omitting expansion-joint bonding jumpers.
- Overloading trays by weight even though area fill looks acceptable.
- Using top cable entries on outdoor enclosures or omitting drip loops.
- Mixing IS and non-IS terminals without the required separation and marking.
- Splicing copper into thermocouple circuits.
- Grounding shields at both ends of low-frequency analog cables without evaluating ground loop effects.
- Ignoring the minimum bend radius of the cable at tray fittings and enclosure entries.
- Forgetting spare capacity in terminals, pairs and tray space.

### Standards and Reference Documents

| Topic | Examples |
| --- | --- |
| Wiring and cable trays | NFPA 70 (NEC) Article 392; NEMA VE 1 and VE 2; IEC 61537; IEC 60364-5-52 |
| Cable types | NEC Articles 336 (TC), 725 (Class 1/2/3, PLTC), 727 (ITC); IEEE 1202 flame test |
| Grounding and bonding | NEC Article 250 and 392.60; IEC 61000-5-2; IEEE 518 |
| Cable segregation (data/telecom) | EN 50174-2 |
| Hazardous locations | NEC Articles 500 to 506; IEC 60079-14; IEC 60079-11 (IS); ISA-RP12.06.01 |
| Enclosures | NEMA 250; IEC 60529 (IP code); IEC 62208 |
| Fire protection | NEC 300.21 (spread of fire) |
| Network cabling guidance | ODVA EtherNet/IP media planning guide; PI PROFINET and PROFIBUS installation guidelines |

**Conclusion**

Field junction boxes and cable trays form the physical backbone of PLC field wiring. A reliable design requires the right enclosure rating, careful terminal and shield handling, disciplined segregation of cable groups, correctly sized and bonded trays, and complete testing and documentation. Following these practices reduces nuisance faults and EMC problems, and shortens troubleshooting time over the life of the plant.

**Related Topics**

- Cable shielding and drain wire termination techniques
- Single-point versus multipoint grounding and ground loops
- Surge protection devices in field junction boxes
- Intrinsic safety barriers and galvanic isolators
- Cable glands, conduit hubs and sealing fittings
- Conduit systems versus cable tray
- Industrial Ethernet and fieldbus cabling topologies
- Marshalling cabinet design and layout
- VFD output cabling and motor cable EMC
- Lightning protection and equipotential bonding
- Cable sizing, ampacity and voltage drop
- Remote and distributed I/O enclosure design