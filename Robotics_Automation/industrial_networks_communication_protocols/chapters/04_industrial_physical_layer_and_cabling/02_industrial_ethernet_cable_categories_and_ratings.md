## Industrial Ethernet Cable Categories and Ratings


### Purpose and Scope

Industrial Ethernet cabling must satisfy two independent sets of requirements at once:

1. **Electrical/transmission performance:** how well the cable carries high-frequency differential signals over a defined channel length (bandwidth, attenuation, crosstalk, return loss, balance).
2. **Environmental and mechanical robustness:** how well the cable survives its installation environment (EMI, temperature, oil and chemicals, UV, abrasion, flexing, torsion, moisture, fire regulations).

Office structured cabling standards mainly address the first requirement. Industrial cabling standards add the second, and industrial network organizations (PI for PROFINET, ODVA for EtherNet/IP, and others) publish installation guidelines that combine both. A cable that is electrically "Cat 6A" can still be entirely unsuitable for a robot drag chain, a washdown area, or a welding cell if its mechanical and environmental ratings do not match.

A clear understanding of **category/class ratings**, **shielding designations**, **mechanical grades**, **environmental and fire ratings**, **network-specific cable types**, and **connector/IP ratings** allows correct specification, purchasing, and verification.

**Key Points**

- **Category (Cat)** is the TIA (North American) term for a component performance level; **Class** is the ISO/IEC term for a *channel* performance level. Both describe electrical transmission performance, not ruggedness.
- **Industrial suitability** comes from additional attributes: shielding, conductor stranding, jacket material, temperature range, oil/UV/chemical resistance, flame ratings, and mechanical flex ratings.
- **Industrial protocol cable types** (for example, PROFINET Type A/B/C, EtherNet/IP industrial cables) are defined by *installation use case*, not by electrical category alone.
- Ratings printed on a cable jacket are **manufacturer claims** backed (or not) by third-party listings. Verification requires reading datasheets, listings, and, where needed, channel testing.

### Standards Landscape

| Standard / Body | Scope |
| --- | --- |
| **ANSI/TIA-568.2** | Balanced twisted-pair telecommunications cabling and components; defines Categories (Cat 3 through Cat 8) |
| **ISO/IEC 11801 series** | Generic cabling for customer premises; defines Classes (C through I/II) and cable/connector performance; Part 3 (ISO/IEC 11801-3) addresses **industrial premises** |
| **EN 50173 series** | European counterpart to ISO/IEC 11801; EN 50173-3 covers industrial premises |
| **IEC 61156 series** | Multicore and symmetrical pair/quad cables for digital communications (cable-level performance specifications) |
| **IEC 61918** | Installation of communication networks in industrial premises (installation practice, cable selection, grounding) |
| **IEC 61784-5 series** | Installation profiles for fieldbuses and real-time Ethernet (for example, -5-3 for PROFIBUS/PROFINET, -5-2 for other families) |
| **TIA-1005** | Telecommunications infrastructure for industrial premises (North American counterpart focus) |
| **ODVA EtherNet/IP media planning and installation guides** | Cable selection, topology, and installation for EtherNet/IP |
| **PI PROFINET Cabling and Interconnection Technology guideline; PROFINET Installation Guidelines** | Cable types A/B/C, connectors, grounding, testing |
| **UL 444 / UL 1685 / UL 1581, CSA C22.2** | North American safety and flame test standards for communications cables |
| **IEC 60332 series, IEC 61034, IEC 60754** | Flame propagation, smoke density, and halogen/acid gas tests |
| **EN 60811 series / IEC 60811** | Test methods for insulating and sheathing materials (mechanical, thermal, oil resistance) |
| **IEEE 802.3** | Ethernet PHY specifications (10/100/1000BASE-T, 10GBASE-T, 2.5G/5GBASE-T, 25G/40GBASE-T, single-pair Ethernet, PoE) |

[Note: Clause and part numbers vary by edition. Verify against the current edition of each standard before citing in specifications.]

### Electrical Performance Categories and Classes

#### Category vs. Class

- A **Category** (Cat 5e, 6, 6A, 8, etc.) rates the **components** (cable, connectors, patch cords) in the TIA framework.
- A **Class** (D, E, EA, F, FA, I, II) rates the **installed channel or permanent link** in the ISO/IEC framework. A Class EA channel is built from components with matching capability (for example, Cat 6A components).

A channel is only as good as its weakest component; mixing a Cat 6A cable with Cat 5e patch cords yields a channel that will not certify as Class EA.

#### Category Summary

The table below summarizes commonly encountered categories. Values are the nominal standardized characterization frequency range and typical application; they are provided for orientation [verify against the current edition of ANSI/TIA-568.2 and ISO/IEC 11801].

| Category | ISO/IEC Class | Characterized Frequency | Typical Ethernet Speeds (100 m unless noted) | Typical Construction | Industrial Relevance |
| --- | --- | --- | --- | --- | --- |
| Cat 5 | D (legacy) | 100 MHz | 10/100 Mbit/s | U/UTP | Withdrawn in TIA; found in legacy installations |
| Cat 5e | D | 100 MHz | 10/100/1000 Mbit/s | U/UTP, F/UTP, S/FTP | Common baseline for 10/100 industrial Ethernet; PROFINET Type A specifies Cat 5-class performance in its cable definition |
| Cat 6 | E | 250 MHz | 1 Gbit/s; 10GBASE-T only for reduced distances (up to about 37–55 m depending on alien crosstalk) | U/UTP, F/UTP, S/FTP | Common for gigabit industrial backbones |
| Cat 6A | EA | 500 MHz | 10GBASE-T at 100 m; 1G, 2.5G, 5G | F/UTP, U/FTP, S/FTP | Preferred for future-proof industrial backbones and high-noise areas |
| Cat 7 | F | 600 MHz | 10GBASE-T (and legacy applications) | S/FTP, typically with non-RJ45 connectors (GG45/TERA) | Rare in industrial installations; not recognized as a TIA category |
| Cat 7A | FA | 1000 MHz | 10GBASE-T and beyond | S/FTP | Rare in industrial installations |
| Cat 8.1 | I | 2000 MHz | 25GBASE-T and 40GBASE-T (30 m channel, two connectors) | F/UTP, U/FTP, RJ45-compatible | Data center oriented; limited industrial usage |
| Cat 8.2 | II | 2000 MHz | 25GBASE-T and 40GBASE-T (30 m channel) | S/FTP, non-RJ45 connectors (for example, TERA/GG45) | Data center oriented; limited industrial usage |

**Key Points**

- **Cat 7 and 7A** are ISO/IEC classes (F, FA) and not TIA-recognized categories; the "Cat 7" label is widely used in marketing.
- Most **industrial Ethernet field devices (100BASE-TX)** use only **two pairs** at 100 Mbit/s, so the extra bandwidth of higher categories mainly provides **noise margin and crosstalk headroom**, not speed.
- **Gigabit (1000BASE-T)** uses all four pairs bidirectionally, and is more sensitive to pair damage, poor terminations, and delay skew.

#### Key Electrical Parameters

| Parameter | Definition | Why It Matters in Industrial Use |
| --- | --- | --- |
| **Insertion loss (attenuation)** | Signal loss vs. frequency and length | Sets maximum reach; rises with frequency and temperature |
| **NEXT / PSNEXT** | Near-end crosstalk (pair-to-pair, and power sum) | Limits noise margin between adjacent pairs |
| **ACR-N (attenuation-to-crosstalk ratio, near end)** | NEXT minus insertion loss | Indicator of usable signal-to-crosstalk margin |
| **ACR-F / PSACR-F (formerly ELFEXT)** | Far-end crosstalk normalized by insertion loss | Key for 1000BASE-T and 10GBASE-T |
| **Return loss** | Reflected power from impedance mismatch | Important for full-duplex, bidirectional (1G and above) links |
| **TCL / ELTCTL** | Transverse conversion loss and equal-level version | Indicates cable balance; relates to conversion of common-mode noise to differential noise |
| **Coupling attenuation / screening attenuation** | Shield plus balance effectiveness against external noise | Directly relevant to EMI immunity of shielded cable |
| **Transfer impedance ($Z_T$)** | Shield quality metric (lower is better) | Indicator of shield performance across frequency |
| **Propagation delay and delay skew** | Absolute delay and pair-to-pair delay difference | Critical for 1000BASE-T and 10GBASE-T (skew limit on the order of 50 ns for channels) |
| **DC loop resistance and resistance unbalance** | Conductor resistance | Relevant to PoE and to noise balance |
| **Alien crosstalk (AXT)** | Coupling between neighboring cables | Relevant for 10GBASE-T in dense bundles |

The nominal characteristic impedance of Ethernet balanced cable is **100 Ω** (with specified tolerance, commonly ±15 Ω for cable in standards, with tighter control in some products). Return loss requirements assume this impedance across the channel.

A simplified expression for channel budget consideration is:

$$ACR = NEXT_{dB} - IL_{dB}$$

where a positive and sufficiently large ACR indicates that the received signal remains above the crosstalk noise floor. [Note: this is a conceptual relationship. Actual standards define pass/fail limit lines versus frequency.]

#### Ethernet Physical Layer and Pairs Used

| Ethernet Variant | Pairs Used | Encoding | Min. Channel Performance (typical) |
| --- | --- | --- | --- |
| 10BASE-T | 2 | Manchester | Cat 3 / Class C |
| 100BASE-TX | 2 | 4B5B + MLT-3 | Cat 5 / Class D |
| 1000BASE-T | 4 | PAM-5 (5 levels), echo cancellation | Cat 5e / Class D |
| 2.5GBASE-T, 5GBASE-T | 4 | PAM-16, DSP | Cat 5e / 6 (typical guidance; alien crosstalk considerations) |
| 10GBASE-T | 4 | PAM-16, DSP | Cat 6A / Class EA |
| 25GBASE-T, 40GBASE-T | 4 | PAM-16 with higher signaling rate | Cat 8 / Class I or II (30 m) |
| 100BASE-T1, 1000BASE-T1 | 1 | PAM-3 | Automotive-oriented single pair |
| 10BASE-T1L | 1 | PAM-3 | Single-pair, up to 1000 m (link segment type A) |
| 10BASE-T1S | 1 | Differential Manchester | Single-pair multidrop (up to 25 m point-to-point; multidrop link segment up to 25 m with up to 8 nodes, typical) |

[Note: 10BASE-T1S specifics (node counts, lengths) should be verified against IEEE 802.3cg.]

### Shielding Designations

Shielding is the primary electrical differentiator between office and industrial cabling. ISO/IEC 11801 uses the code **`XX/YTP`**, where `XX` is the overall (cable) shield and `Y` is the individual pair shield.

| Code | Overall Shield | Pair Shield | Comment |
| --- | --- | --- | --- |
| **U/UTP** | None | None | Standard office cable; lowest noise immunity |
| **F/UTP** | Foil | None | Common lightweight industrial or high-performance choice |
| **SF/UTP** | Braid + foil | None | Very common industrial Ethernet construction (good LF and HF shielding) |
| **S/UTP** | Braid | None | Braid-only overall shield; better for dynamic use, lower HF coverage |
| **U/FTP** | None | Foil per pair | Excellent crosstalk isolation; good against internal noise; less overall protection against external LF fields |
| **F/FTP** | Foil | Foil per pair | High performance, fixed installation |
| **S/FTP** | Braid | Foil per pair | Highest shielding performance; common in Cat 6A/7/8.2 |

Shield choices reflect trade-offs:

| Shield Layer | Strengths | Weaknesses |
| --- | --- | --- |
| **Foil (aluminum-polyester)** | Near-100% geometric coverage; effective at high frequency; thin and light | Fragile under repeated flexing; higher DC resistance; needs drain wire |
| **Braid (tinned copper)** | Low DC/LF resistance; robust to flexing; good termination via clamping | Gaps (coverage typically 70–95%) reduce HF effectiveness |
| **Foil + braid** | Broad-frequency effectiveness | Higher cost and stiffness |
| **Pair foils** | Reduce pair-to-pair crosstalk, allow smaller cable geometry | Add manufacturing complexity; require correct termination at connectors |

**Key Points**

- **Shield performance depends on termination.** A high-grade S/FTP cable with a poor shield connection (for example, a pigtail) may perform worse than a lower-grade cable with a proper 360° termination.
- Industrial Ethernet standards and vendor guidelines generally recommend shielded cables (commonly **SF/UTP or S/FTP-class** constructions) for installations in EMI-rich environments. [Verify with current PROFINET/EtherNet/IP installation guidelines for the exact recommendation for a given environment.]
- The shield must be **continuous end to end**, including connectors, patch panels, and couplers.

### Industrial Protocol Cable Types

Industrial protocols define **cable types by use case**, combining electrical requirements with mechanical stress classes.

#### PROFINET Copper Cable Types

PROFINET (per PI guidelines and IEC 61784-5-3) defines three copper cable types for 100 Mbit/s. All are 4-wire (two-pair) shielded cables with 100 Ω nominal impedance, for use with 100BASE-TX. Cable jacket color is typically **green** for PROFINET copper cable [verify against the current PI guideline].

| Type | Intended Use | Conductor | Typical Characteristics |
| --- | --- | --- | --- |
| **Type A** | Fixed installation; no movement after installation | Solid (rigid) conductor, typically 22 AWG (AWG 22/1) | Best electrical performance; not for flexing or moving applications |
| **Type B** | Flexible installation; occasional movement (for example, during assembly or maintenance), not continuous flex | Stranded conductor, typically AWG 22/7 or 22/19 | Intermediate flexibility; flex cycles are limited |
| **Type C** | Special applications; continuous movement, trailing cables, drag chains, torsion (robots) | Fine-stranded conductor, typically AWG 22/7 or AWG 24/7 with special construction | Specified for high-flex or torsion; performance data supplied by manufacturer per application class |

PROFINET also defines 4-wire and 8-wire variants (8-wire for 1000BASE-T). Detailed constructions, allowed attenuation (up to 100 m for Type A, with reduced reach in higher-loss flex cables), connector styles, and test procedures appear in the PI Cabling and Interconnection Technology guideline.

**Example**

A PROFINET line to a fixed remote I/O cabinet uses **Type A** cable with an IP20 RJ45 in-cabinet. A cable to a robot end-of-arm tool uses **Type C** (torsion-rated) with M12 D-coded connectors. A cable subjected to occasional relocation (for example, a mobile test station) uses **Type B**.

#### EtherNet/IP Copper Cabling

ODVA recommends shielded and industrial-rated cabling for harsh environments, with categories chosen by required speed. The **EtherNet/IP Media Planning and Installation Manual** provides guidance on:

- **Cat 5e (or better) shielded** for 10/100 Mbit/s and 1 Gbit/s links.
- **Industrial RJ45 (IP20) and M12 (IP67)** connectors, with sealed variants for washdown.
- **Cable segregation and grounding**, similar to PROFINET.
- **Maximum channel length of 100 m** for copper.

Unlike PROFINET, EtherNet/IP does not define cable *Types A/B/C*; instead, users select cable by manufacturer performance and application grade (for example, "continuous flex", "oil-resistant"). [Verify with the current ODVA publication.]

#### Other Real-Time Ethernet Protocols

| Protocol | Cabling Notes |
| --- | --- |
| **EtherCAT** | Cat 5e or better, shielded recommended; 100BASE-TX; max 100 m between nodes; EtherCAT P adds 24 V power in the same cable (specific EtherCAT P connectors and cables) |
| **POWERLINK** | Standard Ethernet cabling (Cat 5e or better), shielded recommended |
| **Modbus TCP** | Standard Ethernet cabling |
| **SERCOS III** | Cat 5e industrial shielded, ring or line topology |
| **CC-Link IE Field** | Gigabit Ethernet over Cat 5e or better shielded cable; specific approved cable types |
| **CC-Link IE TSN** | Similar, with TSN capability, uses standard Ethernet cabling meeting category requirements |

#### Fieldbus Cables (Non-Ethernet, for Contrast)

| Protocol | Cable Type | Nominal Impedance |
| --- | --- | --- |
| PROFIBUS DP (Type A) | Shielded twisted pair, violet jacket | 150 Ω |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | Shielded twisted pair (Type A, per IEC 61158-2) | ~100 Ω |
| DeviceNet | Shielded twisted pair for data plus separate power pair (thick, thin, flat cable variants) | 120 Ω |
| CANopen | Shielded twisted pair | 120 Ω |

These are not Ethernet-compatible; Ethernet requires 100 Ω balanced cable with category-specific performance.

### Conductor and Construction Ratings

#### Conductor Stranding and Class

Conductor flexibility is standardized in **IEC 60228** (conductor classes):

| Conductor Class | Description | Typical Use |
| --- | --- | --- |
| **Class 1** | Solid | Fixed installation |
| **Class 2** | Stranded (standard) | Fixed installation, limited flexibility |
| **Class 5** | Flexible stranded (fine wires) | Flexible installation, occasional movement, dynamic use |
| **Class 6** | Extra-flexible (very fine wires) | Continuous flex, drag chains, robotics |

AWG designations combine gauge and stranding, for example **AWG 24/1** (solid), **AWG 24/7** (7 strands), **AWG 26/7**, **AWG 22/19**.

**Key Points**

- **Solid conductors** have lower attenuation, and are best for fixed runs; they **work-harden and break** under flexing.
- **Stranded conductors** tolerate movement but have higher attenuation and DC resistance, so **maximum channel lengths for flexible cable are typically shorter** than for solid cable. In structured cabling, TIA guidance derates patch-cord length allowances for stranded cable used in the channel. [Verify derating factors in the current standard and manufacturer datasheets.]
- **Wire gauge** affects both attenuation and PoE capability: a lower AWG number (thicker wire) reduces DC resistance.

#### Insulation Materials

| Insulation | Properties | Use |
| --- | --- | --- |
| **Solid PE** | Good dielectric properties, moderate temperature | General |
| **Foam-skin PE** | Lower capacitance and loss, lower weight | High-performance cables |
| **FEP / PFA (fluoropolymers)** | High temperature, chemically inert, low smoke | Plenum-rated and high-temperature cable |
| **PP (polypropylene)** | Low cost, good electrical properties | Some industrial cables |
| **XLPE / TPE** | Improved thermal stability or flexibility | Specialty industrial cable |

### Jacket Materials and Environmental Ratings

The outer jacket determines survivability in industrial environments.

| Jacket Material | Chemical/Oil Resistance | Abrasion | Flexibility (Cold) | Halogen-Free? | Typical Use |
| --- | --- | --- | --- | --- | --- |
| **PVC** | Moderate; limited oil resistance unless oil-resistant compound used | Fair | Fair; stiffens at low temperature | No (contains chlorine) | Cabinet wiring, cable trays, general fixed installation |
| **LSZH / LSOH / LS0H** | Varies by compound | Fair | Fair | Yes | Enclosed spaces, tunnels, marine, public buildings |
| **PUR (polyurethane)** | Excellent (oils, coolants, many chemicals) | Excellent | Good | Typically yes (halogen-free variants) | Machine tools, robotics, drag chains, food and beverage |
| **TPE / TPU** | Good | Good | Very good | Typically yes | Cold environments, highly dynamic use |
| **PE (polyethylene)** | Good water and chemical resistance | Fair | Good | Yes | Outdoor, direct burial (with proper construction and water-blocking) |
| **FEP / PFA** | Excellent chemical and temperature resistance | Moderate | Good | Halogenated fluorine (not halogen-free, though low smoke) | High temperature, harsh chemical, plenum |
| **Silicone rubber** | Good thermal range | Poor abrasion | Excellent | Yes | Very high or very low temperature environments |

[Note: Actual performance depends on the specific compound formulation. Manufacturers provide test data such as oil resistance per EN 60811-404, UL oil-resistance ratings (for example, "OIL RES I / II"), and hydrolysis resistance data.]

#### Temperature Ratings

| Rating Type | Meaning |
| --- | --- |
| **Operating temperature (fixed)** | Cable in static installation, no movement |
| **Operating temperature (flexed)** | Cable subject to movement; usually narrower range because of material stiffening |
| **Installation temperature** | Minimum temperature at which cable may be handled or bent without cracking |
| **Storage temperature** | Range for spools/unused cable |
| **Short-term or peak temperature** | Brief excursions (for example, soldering, reflow, cleaning) |

Typical industrial ranges include –40 °C to +80 °C, –40 °C to +105 °C, or –50 °C to +125 °C for high-performance constructions; products differ widely. [Verify on the datasheet.]

Attenuation rises with temperature (an often-quoted rule of thumb is approximately 0.4% per °C for unshielded and about 0.2% per °C for shielded cable in standards guidance, though these coefficients vary by standard and construction). Because of this, hot environments and PoE-induced bundle heating can reduce maximum usable length.

#### Ingress, Chemical, and Special Environment Ratings

| Attribute | Description |
| --- | --- |
| **UV resistance** | Required for outdoor use; often tested by weathering standards (for example, UL 1581 carbon black and sunlight resistance ratings) |
| **Water/moisture resistance** | Water-blocking gels or tapes, flooding compound, or PE jackets for direct burial and wet locations |
| **Rodent resistance** | Metallic armor or special jacket compounds |
| **Ozone and hydrolysis resistance** | Relevant to PUR jackets in humid or hot-wet environments |
| **Weld-spatter resistance** | Special jackets for welding cells |
| **Halogen-free and low-smoke** | For fire safety in enclosed spaces |
| **Silicone-free ("LABS-free" / "PWIS-free")** | Paint-wetting-impairment-substance-free cable for automotive paint shops |
| **Food and beverage / washdown** | Materials compatible with cleaning chemicals and FDA/EU food-contact where required |
| **Hazardous-area suitability** | Cable used in intrinsically safe circuits must satisfy the relevant standards and system documentation (for example, IEC 60079-14 requirements, blue jacket color commonly used for intrinsically safe circuits per convention) |

### Mechanical Ratings

#### Application Grades

| Grade | Typical Use | Examples |
| --- | --- | --- |
| **Fixed installation** | No movement after installation | Cable trays, walls, conduit |
| **Flexible / occasional movement** | Moved during setup or maintenance | Mobile equipment relocation, occasional repositioning |
| **Continuous flex (drag chain)** | Repeated bending in energy chains | CNC machines, gantries, pick-and-place |
| **Torsion (robot)** | Repeated twisting around cable axis | Robot arms, rotating tables |
| **Reeling / festoon / crane** | Repeated winding and unwinding, or traveling | Cranes, mobile machinery |
| **Direct burial or outdoor aerial** | Buried or aerial installation | Plant-wide backbones, outdoor sensors |

Manufacturers typically specify:

- **Minimum bend radius:** given as a multiple of cable outer diameter (OD), with separate values for fixed and flexed operation.
- **Flex life:** number of bending cycles at a specified bend radius, travel distance, speed, and acceleration in a defined test setup (often in millions of cycles for drag chain cable).
- **Torsion life:** cycles at a specified angle (for example, ±180° per meter of cable length).
- **Tensile strength / maximum pulling force.**
- **Crush and impact resistance.**

Typical bend-radius guidance (verify per product):

| Condition | Typical Minimum Bend Radius |
| --- | --- |
| Fixed installation, shielded industrial Ethernet | 4–8 × OD |
| Flexible, occasional movement | 7.5–10 × OD |
| Continuous flex (drag chain) | 10–15 × OD |
| Torsion applications | Manufacturer-specified (often with a minimum free length) |

**Key Points**

- **Flex ratings are test-condition dependent.** A "10 million cycles" claim only applies to the tested radius, speed, travel length, and temperature.
- **Do not mix cable grades in dynamic applications.** A fixed-installation PROFINET Type A cable placed in a drag chain will typically fail prematurely because the solid conductors fatigue.
- **Strain relief and cable management** (chains, clamps, spacing, separation of cables in a chain) strongly affect service life.

### Fire and Safety Ratings

Fire performance is regulated by region and building type.

#### North America (NEC / UL / CSA)

| Marking | Meaning | Typical Use |
| --- | --- | --- |
| **CM** | General-purpose communications cable | Non-plenum, non-riser (limited, for example, within a single-floor run) |
| **CMG** | General-purpose (equivalent to CM in NEC) | General |
| **CMR** | Riser-rated communications cable | Vertical shafts between floors |
| **CMP** | Plenum-rated communications cable | Air-handling spaces (plenums) |
| **CMX** | Limited-use (residential, in raceway) | Dwelling and raceway uses |
| **LS / LSZH markings** | Low-smoke or halogen-free variants (not NEC categories per se) | Enclosed or sensitive spaces |
| **UL 1581 VW-1** | Vertical-wire flame test | Wire and cable flame ratings |
| **UL 1685 FT4** (also CSA FT4) | Vertical tray flame propagation | Cable tray installations |
| **CSA FT1 / FT4 / FT6** | Canadian flame tests | Canadian installations |
| **Industrial-specific markings such as TC-ER, PLTC, ITC, MTW, AWM** | Tray cable, power-limited tray cable, instrumentation tray cable, machine tool wire, appliance wiring material | Industrial installation categories used for exposure in cable trays or machinery |

[Note: The NEC and its Articles (for example, 725, 727, 800) determine which cable types are allowed in each location. Consult the current NEC edition and the local authority having jurisdiction.]

#### Europe and International

| Standard | Purpose |
| --- | --- |
| **IEC 60332-1** | Flame propagation on a single vertical insulated wire or cable |
| **IEC 60332-3** | Flame propagation on bunched vertical cables (categories A, B, C, D) |
| **IEC 61034** | Smoke density |
| **IEC 60754-1 / -2** | Halogen content and acidity/conductivity of gases emitted |
| **EN 50575 (Construction Products Regulation, CPR)** | European reaction-to-fire classification for cables permanently installed in buildings: **Aca, B1ca, B2ca, Cca, Dca, Eca, Fca**, with additional classes for smoke (s1, s1a, s1b, s2, s3), droplets (d0, d1, d2), and acidity (a1, a2, a3) |

Under **CPR**, cables installed in buildings in the EU must carry a **Declaration of Performance (DoP)** and a **CE marking** that states the reaction-to-fire class. Industrial machine-internal wiring is generally outside the CPR scope, but building-installed industrial infrastructure may fall within it. [Verify applicability with local regulations.]

### Power over Ethernet and Cable Ratings

PoE increases current in conductors, causing heating and additional voltage drop. Cable selection therefore includes:

| Standard | Type | Max PSE Power | Max PD Power (after cable loss) | Pairs |
| --- | --- | --- | --- | --- |
| IEEE 802.3af | Type 1 | 15.4 W | 12.95 W | 2 |
| IEEE 802.3at | Type 2 | 30 W | 25.5 W | 2 |
| IEEE 802.3bt | Type 3 | 60 W | 51 W | 4 |
| IEEE 802.3bt | Type 4 | 90 W (often called 100 W) | 71.3 W | 4 |

Considerations:

- **Conductor gauge and DC loop resistance:** lower resistance (for example, 22–23 AWG) reduces losses; TIA and IEEE define worst-case channel resistance assumptions for PoE budgets.
- **Bundle heating (temperature rise):** TIA TSB-184-A provides guidance on bundle sizes and ampacity, and rating categories (Cat 6A, and shielded cables) generally dissipate heat better than Cat 5e.
- **Contact wear at connectors:** unmating under power (particularly at higher PoE levels) can cause arcing and contact damage; connectors and PDs should be specified for the PoE class used.
- **Shielded cables and connector grounding:** ensure shield bonding remains intact with PoE injectors and midspans.

**Single Pair Ethernet with Power over Data Line (PoDL, IEEE 802.3bu)** delivers power over the single data pair, with power classes defined in the standard; and **Advanced Physical Layer (APL, 10BASE-T1L)** targets process-industry field devices with intrinsically safe power options. Details are outside this topic but relevant to future cable ratings for process automation.

### Connector and Ingress Protection Ratings

Cable ratings must be matched by connector ratings for the complete channel.

| Connector | Typical Environment | Notes |
| --- | --- | --- |
| **RJ45 (IP20)** | Control cabinets, clean indoor | Standard latch; limited vibration and ingress resistance |
| **Industrial RJ45 (for example, with locking or metal housing)** | Cabinet, semi-harsh | Improved retention and shield contact |
| **M12 D-coded (4-pin)** | Machine level, IP65/67 | Standard for 10/100 industrial Ethernet in field devices |
| **M12 X-coded (8-pin)** | Machine level, IP65/67 | Supports Gigabit and 10G (Cat 6A capable versions exist) |
| **M12 A-coded 5-pin (for EtherCAT P, and so on)** | Machine level | Carries data and power (with specific coding variants) |
| **M8** | Very small devices, sensors | 3- and 4-pin Ethernet variants exist |
| **PROFINET PushPull (RJ45, M12, SCRJ, and so on)** | Industrial, various IP ratings | Push-pull locking mechanism with defined variants |
| **Hybrid connectors (for example, M23 hybrid for drives)** | Drives, servo cables | Combine power, feedback, and Ethernet |

**IP (Ingress Protection) ratings** per **IEC 60529**:

| Code | Meaning |
| --- | --- |
| **IP20** | Protected against fingers; no protection against water |
| **IP65** | Dust-tight; protected against water jets |
| **IP67** | Dust-tight; protected against temporary immersion (up to 1 m for 30 min) |
| **IP68** | Dust-tight; protected against continuous immersion under conditions agreed with the manufacturer |
| **IP69K** (per ISO 20653) | Dust-tight; protected against high-pressure, high-temperature water jets (washdown) |

IP ratings apply to **mated connectors** with proper torque and sealing, and not to unmated connectors or damaged seals.

**Mating cycles and vibration:** industrial connectors specify a number of mating cycles (for example, 50 for RJ45 field connectors, 100 or more for M12) and vibration/shock ratings (IEC 60068-2-6/-27). [Verify against datasheet.]

### Cable Marking and Reading Datasheets

A typical industrial Ethernet cable print line may contain:



```
MANUFACTURER  INDUSTRIAL ETHERNET CAT.5e SF/UTP 4x2xAWG22/7 PROFINET TYPE C  PUR  -40C..+80C  (UL) AWM STYLE 21161 80C 30V VW-1  CE  RoHS  METER MARK
```

Interpreting that:

| Field | Meaning |
| --- | --- |
| **CAT.5e** | Electrical performance category of the components |
| **SF/UTP** | Overall braid + foil shield, unshielded pairs |
| **4x2xAWG22/7** | Four conductors arranged as two pairs (4x2 typically indicates 4 pairs of 2; here the notation varies: 4x2 = 4 pairs) — verify with datasheet — AWG 22 with 7 strands |
| **PROFINET TYPE C** | Suitability for PROFINET Type C (high-flex/torsion) applications, per manufacturer/PI certification |
| **PUR** | Polyurethane jacket |
| **-40C..+80C** | Temperature range (fixed vs. flexed range usually specified in datasheet) |
| **UL AWM STYLE 21161 80C 30V VW-1** | UL appliance wiring material style listing, temperature and voltage ratings, flame test |
| **CE / RoHS** | European conformity and hazardous substances compliance |
| **Meter marks** | Length markings aiding installation |

**Datasheet Checklist**

| Item | What to Verify |
| --- | --- |
| Category / class and reference standard | Cat 5e/6/6A, IEC 61156-x, TIA-568.2 or ISO/IEC 11801 compliance |
| Shield construction | Foil, braid, coverage percentage, transfer impedance data |
| Conductor | AWG, stranding class, material (bare copper vs. tinned) |
| Characteristic impedance and tolerance | 100 Ω ±x |
| Attenuation at 100 MHz (and other frequencies) | Compare to channel budget and derating |
| Jacket | Material, color, outside diameter |
| Temperature (fixed and flexed) | Operating, installation, and storage limits |
| Mechanical | Bend radius (fixed and flexed), flex cycles, torsion rating, tensile force |
| Chemical/environmental | Oil, UV, hydrolysis, ozone, halogen-free, silicone-free |
| Fire | UL CM/CMR/CMP, FT4, VW-1, IEC 60332-x, CPR class |
| Approvals | UL/CSA, PROFINET/ODVA/EtherCAT conformity statements, hazardous-area approvals if any |
| Test data | Fully tested per IEC/TIA, or "for information" typical values |

### Selection Workflow

```mermaid
flowchart TD
    A[Define link requirements<br/>speed, length, PoE, protocol] --> B[Choose electrical category<br/>Cat 5e / 6 / 6A per speed and margin]
    B --> C{EMI environment?}
    C -->|Low| D[F/UTP or U/UTP acceptable<br/>verify protocol guideline]
    C -->|Moderate/High| E[SF/UTP or S/FTP shielded<br/>360 degree termination]
    D --> F{Mechanical stress?}
    E --> F
    F -->|Fixed| G[Solid conductor, PVC / LSZH<br/>PROFINET Type A style]
    F -->|Occasional movement| H[Stranded conductor<br/>PROFINET Type B style]
    F -->|Continuous flex / torsion| I[Fine-stranded, PUR / TPE<br/>drag-chain or torsion rated<br/>PROFINET Type C style]
    G --> J{Environment?}
    H --> J
    I --> J
    J -->|Oil, coolant, chemicals| K[PUR or suitable compound<br/>check oil resistance data]
    J -->|Outdoor / UV / burial| L[UV-stable PE or PUR<br/>water-blocked if buried]
    J -->|Building / fire code| M[CPR class, CMR / CMP, LSZH as required]
    J -->|Washdown / food| N[Hygienic jacket, IP67 / IP69K connectors]
    K --> O[Select connectors and IP rating]
    L --> O
    M --> O
    N --> O
    O --> P[Specify, install, then test and certify the channel]
```

### Application Examples

**Example 1 — Fixed cabinet-to-cabinet PROFINET backbone**

- Requirement: 1 Gbit/s, 70 m, in cable tray, moderate EMI, no movement.
- Selection: Cat 6A **S/FTP** or **SF/UTP**, solid conductor (fixed installation), PVC or LSZH jacket according to building requirements, RJ45 IP20 in cabinets with shield-bonded connectors.
- Verification: certify the permanent link (Class EA or the required class) and verify shield continuity.

**Example 2 — Robot-mounted camera on EtherNet/IP**

- Requirement: 100 Mbit/s (or 1 Gbit/s), 15 m, torsion and continuous flex, oil mist.
- Selection: **SF/UTP** shielded, fine-stranded (Class 6) conductors, **PUR** jacket, torsion-rated (manufacturer-specified degrees per meter), M12 D-coded (100 Mbit/s) or X-coded (1 Gbit/s), IP67.
- Verification: verify bend radius in chain, minimum free length for torsion, and cycle rating against expected life.

**Example 3 — Outdoor pump-station link**

- Requirement: 100 Mbit/s, 60 m, UV, moisture, lightning-prone site.
- Selection: outdoor-rated **PE-jacketed**, water-blocked, shielded cable; surge protective devices at both ends; grounding per lightning protection standards. Consider fiber optic for longer or lightning-exposed links (galvanic isolation).

**Example 4 — Washdown zone in food processing**

- Requirement: 100 Mbit/s, frequent high-pressure hot-water cleaning with alkaline detergents.
- Selection: **PUR** or **TPE** jacket rated for cleaning agents, stainless-steel or coated M12 connectors rated **IP67/IP69K**, cable glands with proper sealing.

### Installation, Testing, and Verification

- **Segregation:** maintain separation from power cabling per **IEC 61918 / EN 50174-2 / TIA-1005** and the protocol guideline; use metal separators or shielded cables where separation is limited.
- **Grounding and bonding:** bond shields at both ends with 360° low-impedance connections, in conjunction with an **equipotential bonding** network; avoid relying on the shield as a protective earth conductor.
- **Bend radius and pulling tension:** follow manufacturer limits; avoid tight cable-tie compression and sharp edges.
- **Field terminations:** industrial field-terminable connectors (IDC or crimp) must match the conductor type (solid vs. stranded); using the wrong connector for the conductor type is a common failure cause.
- **Testing:** certify with a field tester against the selected class/channel limit (wire map, length, insertion loss, NEXT, PSNEXT, return loss, ACR-F, propagation delay/skew, and shield continuity where supported). For PROFINET, PI-approved cable testers and network diagnostics provide additional validation such as cable length and quality indicators.
- **Documentation:** record cable IDs, test results, cable type, and installation date for traceability.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using **office U/UTP cable** in a high-EMI cell | Intermittent CRC errors, link drops | Use shielded (SF/UTP, S/FTP) cable with proper shield bonding |
| **Mixing solid-conductor cable with dynamic use** | Conductor breakage, intermittent faults | Use Class 5/6 stranded, flex-rated cable (PROFINET Type C or equivalent) |
| **"Cat 7" label assumed to guarantee industrial suitability** | Unsuitable jacket or connector for the environment | Check mechanical and environmental data separately |
| **Mixing shielded cable with unshielded connectors** or poor shield termination | Loss of shielding effectiveness; ground loops | Use shielded connectors and 360° terminations |
| **Exceeding channel length with flexible cable** | Higher attenuation than solid cable; link errors | Apply derating and verify with testers |
| **Ignoring temperature effects** | Increased attenuation near hot surfaces or in high-temperature enclosures | Use higher temperature-rated cable; reduce length; check derating |
| **Unrated PoE bundles** | Excess heating and voltage drop | Use larger conductors, smaller bundles, higher-category cable |
| **PVC in oil-splashed areas** | Jacket swelling, cracking | Use PUR or oil-resistant compounds |
| **Wrong fire rating for location** | Code violation, rejection at inspection | Verify NEC / CPR / local regulations before purchase |
| **Assuming IP rating on unmated or improperly torqued connectors** | Water or dust ingress | Ensure proper mating, torque, and seals; use dummy caps for unused ports |

### Conclusion

Industrial Ethernet cable specification is a multi-dimensional selection problem. **Category/class** answers only the question of electrical transmission capability. **Shielding designation** determines noise immunity and emissions, provided the shield is terminated correctly. **Conductor class and jacket material** determine flexibility, chemical resistance, and lifetime under mechanical stress. **Fire, temperature, and ingress ratings** determine regulatory acceptance and survivability. Protocol-specific cable types (such as PROFINET Types A, B, and C) package these attributes into practical use-case classes. Systematic use of datasheets, standards, and channel certification ensures that installed cabling meets both the electrical needs of the network and the physical realities of the plant.

**Related Topics**

- Copper cabling fundamentals: twisted pair construction, shielding theory, and coaxial cable
- Shield grounding, bonding, and equipotential systems in industrial plants
- Industrial connector standards: RJ45, M12 (A/D/X-coded), M8, PushPull, hybrid connectors
- Fiber optic cabling for industrial environments (multimode, single-mode, POF, and hard-clad silica)
- Single Pair Ethernet, 10BASE-T1L, 10BASE-T1S, and Advanced Physical Layer (APL)
- Power over Ethernet and Power over Data Line in industrial deployments
- Cable testing and certification (permanent link vs. channel, TDR, NEXT, alien crosstalk)
- Segregation and installation rules for power and data cabling (IEC 61918, EN 50174-2, TIA-1005)
- Hazardous-area cabling and intrinsic safety considerations
- Cable management in drag chains, robotics, and moving machinery