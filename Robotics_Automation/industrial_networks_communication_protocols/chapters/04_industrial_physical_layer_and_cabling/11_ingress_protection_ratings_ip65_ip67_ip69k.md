## Ingress Protection Ratings (IP65, IP67, IP69K)


Ingress Protection (IP) ratings classify the degree to which an enclosure, connector, cable gland, or device resists intrusion of solid objects (including dust) and liquids. In industrial networks, IP ratings determine where Ethernet switches, M12 connectors, sensors, I/O modules, and cabling can be installed without additional protective cabinets.

### Standards Background

- **IEC 60529**: International standard defining the IP code ("Degrees of protection provided by enclosures"). Adopted as **EN 60529** in Europe, and as **ANSI/IEC 60529** in the US.
- **ISO 20653**: Road vehicles equivalent, which defines the **IP6K9K** designation (commonly written **IP69K**).
- **DIN 40050-9**: The original German standard that defined the high-pressure, high-temperature steam-jet test (the origin of "IP69K"). It was withdrawn and its content absorbed into ISO 20653.
- **NEMA 250 / UL 50E**: North American enclosure type ratings. These are related to, but not directly equivalent to, IP ratings.

### IP Code Structure

An IP code has the form:

`IP` + **first digit** (solids) + **second digit** (liquids) + optional additional letter + optional supplementary letter

Example: `IP67` = dust-tight (6), immersion up to 1 m (7).

If a digit is not specified, it is replaced by the letter `X` (e.g., `IPX7`), meaning that protection was not rated for that category.

### First Digit: Solid Particle Protection

| Digit | Protection Level | Test Object / Condition |
| --- | --- | --- |
| 0 | No protection | None |
| 1 | Objects ≥ 50 mm | 50 mm sphere |
| 2 | Objects ≥ 12.5 mm | 12.5 mm sphere, finger |
| 3 | Objects ≥ 2.5 mm | 2.5 mm probe |
| 4 | Objects ≥ 1 mm | 1 mm wire |
| 5 | Dust protected | Limited dust ingress permitted, must not interfere with operation |
| 6 | Dust tight | No dust ingress, vacuum-based test |

### Second Digit: Liquid Ingress Protection

| Digit | Protection Level | Test Summary |
| --- | --- | --- |
| 0 | None | None |
| 1 | Vertically dripping water | 10 min drip test |
| 2 | Dripping water, 15° tilt | 10 min |
| 3 | Spraying water | Spray up to 60° from vertical |
| 4 | Splashing water | All directions, oscillating tube or spray nozzle |
| 5 | Water jets | 6.3 mm nozzle, 12.5 L/min, from a 3 m distance |
| 6 | Powerful water jets | 12.5 mm nozzle, 100 L/min, from a 3 m distance |
| 6K | Powerful jets at elevated pressure | Defined in ISO 20653 (road vehicles) |
| 7 | Temporary immersion | Up to 1 m depth for 30 min |
| 8 | Continuous immersion | Beyond 1 m; conditions specified by the manufacturer |
| 9 | High-pressure, high-temperature jets | Defined in IEC 60529 (Amendment 2 for IEC 60529:1989+A2:2013) |
| 9K | High-pressure, high-temperature steam jet | Defined in ISO 20653 |

**Key Points**

- The second digit scale is **not cumulative** in the sense that a higher number implies passing the lower tests. In particular, IP67 does not automatically imply IP65 or IP66 compliance, because jet tests and immersion tests stress an enclosure differently. A product that must withstand both jets and immersion is typically marked with both, for example **IP65/IP67** or **IP66/IP68**.
- Digits 7 and 8 do not automatically imply protection against jets (digits 5 and 6), and the IEC 60529 standard makes this explicit.

### Detailed Analysis of IP65, IP67, and IP69K

#### IP65

- **Solids (6):** Dust tight. Vacuum applied to the enclosure (under-pressure up to 2 kPa in the standard test) for a defined duration, with talcum powder in a chamber. No dust ingress is permitted.
- **Liquids (5):** Water jets from a 6.3 mm nozzle at 12.5 L/min, applied for at least 3 minutes (1 minute per m² of enclosure surface, minimum 3 minutes) from a distance of about 3 m, from all practicable directions.
- **Typical uses:** Washdown-light environments, outdoor cabinets, factory-floor field devices exposed to occasional hose-off with low pressure water.

#### IP67

- **Solids (6):** Dust tight, same as IP65.
- **Liquids (7):** Temporary immersion. Enclosure is immersed with the lowest point 1 m below the water surface and the highest point at least 0.15 m below the surface, for 30 minutes.
- **Typical uses:** Field sensors and connectors that may be temporarily submerged, for example due to flooding of a cable trench or a wash cycle in which equipment may be dunked.
- **Limitation:** IP67 does not verify resistance to high-pressure jets. A device tested only to IP67 may fail under pressure washing.

#### IP69K

- **Designation origin:** Defined in ISO 20653 as IP6K9K, derived from the withdrawn DIN 40050-9.
- **Solids (6):** Dust tight.
- **Liquids (9K):** High-pressure, high-temperature steam-jet cleaning.
- **Test parameters (ISO 20653):**
  - Water temperature: **80 °C**
  - Water pressure at the nozzle: **80 to 100 bar** (about 8 to 10 MPa)
  - Flow rate: **14 to 16 L/min**
  - Nozzle distance: **100 to 150 mm** from the specimen
  - Spray angles: **0°, 30°, 60°, and 90°**
  - Duration: **30 seconds per angle**, with the specimen rotating on a turntable at about 5 rpm
- **Typical uses:** Food and beverage processing, dairy, meat processing, pharmaceutical washdown, agricultural machinery, and truck or vehicle cleaning.

**Key Points**

- IEC 60529 IPX9 (Amendment 2) uses different test parameters from ISO 20653 IPX9K (a different nozzle and other conditions). The designations should not be treated as interchangeable. [Inference] Some manufacturers use "IP69" and "IP69K" loosely as synonyms, so the datasheet should be checked to see which test standard was applied.

### Comparison Table

| Attribute | IP65 | IP67 | IP69K |
| --- | --- | --- | --- |
| Dust | Dust tight | Dust tight | Dust tight |
| Water mode | Low-pressure jets | Temporary immersion | High-pressure, high-temperature jets |
| Pressure | Low (12.5 L/min, 6.3 mm nozzle) | Hydrostatic (1 m depth) | 80 to 100 bar |
| Temperature | Ambient | Ambient | 80 °C |
| Duration | Min. 3 min | 30 min | 30 s per angle |
| Standard | IEC 60529 | IEC 60529 | ISO 20653 |
| Typical cable interface | M12 or RJ45 with IP65 housing | M12 A/D-coded overmolded | M12 stainless steel with high-grade seals |

### Application to Industrial Network Components

#### Connectors

- **M12 (A-coded, D-coded, X-coded):** The dominant connector family for IP65/IP67 industrial Ethernet, IO-Link, and fieldbus wiring. Properly mated and torqued, M12 connectors reach IP67. Some IP69K-rated variants use stainless steel housings and FKM or FFKM seals.
- **M8:** Compact sensor connector, typically IP67 when mated.
- **M12 Push-Pull and M12 Power (L-coded):** Available in IP67 and IP69K variants.
- **RJ45 (IP67 variants):** Standard RJ45 jacks are IP20. IP67 RJ45 variants use a protective housing such as Push-Pull IP67 (PROFINET-oriented variant, per IEC 61076-3-117), or a screw-locked bayonet version.
- **7/8" mini-change:** Used for DeviceNet and power, available in sealed IP67 versions.

**Key Points**

- The IP rating of a connector applies only in the **mated and locked condition**, with the mating parts torqued correctly. Unmated connectors typically require a **protective cap** to maintain the rating.
- The IP rating for a **panel-mount** connector depends on a proper **panel seal** (O-ring or gasket) and correct panel cutout.

#### Cables and Cable Glands

- The IP rating of the enclosure is limited by the weakest point, often the cable entry.
- **Cable glands** (for example, metric M12, M16, M20, M25) should carry an IP rating at least equal to that of the enclosure. Cable outer diameter must fall within the gland's clamping range for the seal to hold.
- **Cable jackets:** PUR (polyurethane) is commonly specified for oil, coolant, and mechanical abrasion resistance. PVC is widely used for general purposes. TPE and FEP/PFA are used in special environments. For washdown, jackets must also withstand cleaning chemicals and temperature. [Inference] Chemical resistance of a jacket compound to specific cleaning agents should be verified against the manufacturer's chemical compatibility data.

#### Switches, I/O Modules, and Field Devices

- **Unmanaged/managed IP67 switches:** Machine-mounted Ethernet switches with M12 D-coded ports, avoiding the need for a control cabinet.
- **IO-Link masters and fieldbus I/O blocks:** Often rated IP65/IP67, and some hygienic variants IP69K.
- **Wireless access points and industrial cameras:** Common IP66/IP67 ratings; IP69K for food and beverage hygiene zones.

### Seal Materials and Design Considerations

| Material | Typical Characteristics |
| --- | --- |
| NBR (nitrile) | Good oil resistance, limited ozone/UV resistance |
| EPDM | Good water, steam, and weathering resistance; poor with mineral oils |
| Silicone (VMQ) | Wide temperature range; low mechanical strength |
| FKM (Viton) | Good chemical and heat resistance |
| FFKM | Extreme chemical resistance, high cost |

**Key Points**

- For IP69K, seals must tolerate repeated thermal shock (ambient to 80 °C water) and alkaline or acidic cleaning agents (for example, caustic foaming cleaners and chlorinated sanitizers).
- Pressure equalization: Enclosures with temperature cycling can draw in moisture through "breathing." **Vent elements** (for example, membrane-based breather vents such as ePTFE) equalize pressure while maintaining IP rating and blocking liquid ingress.
- Housing materials: Die-cast aluminum, stainless steel (304, 316L), and engineered plastics (PA6 GF, PBT, polycarbonate). Food and beverage areas commonly use 316L stainless steel for corrosion resistance. [Inference] The specific grade needed depends on the cleaning chemistry and the site hygiene design requirements.

### Test Procedure Overview

```mermaid
flowchart TD
    A[Device Under Test] --> B{Solid Ingress Test}
    B -->|Category 1 or 2 enclosure| C[Dust chamber with vacuum]
    C --> D{Dust ingress?}
    D -->|Yes| X[Fail first digit 6]
    D -->|No| E[First digit 6 confirmed]
    E --> F{Liquid Test Selected}
    F -->|Digit 5| G[6.3 mm jet, 12.5 L/min, 3 m]
    F -->|Digit 7| H[Immersion 1 m, 30 min]
    F -->|Digit 9K| I[80 to 100 bar, 80 C, 14 to 16 L/min, 100 to 150 mm]
    G --> J[Inspect for water ingress]
    H --> J
    I --> J
    J -->|No harmful ingress| K[Rating awarded]
    J -->|Ingress| L[Fail]
```

- **Category 1 enclosures** (the enclosure's internal air pressure changes as the temperature varies, for example, a sealed housing without a vent) are tested with a vacuum applied. **Category 2 enclosures** (no pressure difference relative to the ambient air) are tested without an internal vacuum, and dust deposit is inspected instead.
- The acceptance criterion for water ingress is that water that enters must not interfere with correct operation or impair safety. For protection against dust, acceptable ingress is limited for digit 5 and prohibited for digit 6.

### Selection Guidance

```mermaid
flowchart TD
    S[Select installation environment] --> Q1{High-pressure hot washdown?}
    Q1 -->|Yes| R1[IP69K required]
    Q1 -->|No| Q2{Risk of temporary submersion?}
    Q2 -->|Yes| R2[IP67 or IP68]
    Q2 -->|No| Q3{Hose-down or splashing water?}
    Q3 -->|Yes| R3[IP65 or IP66]
    Q3 -->|No| R4[IP20 in cabinet]
```

**Recommended practice**

- Match the rating to the **worst credible cleaning or exposure event**, not just the nominal environment.
- If both jetting and immersion are plausible, require **dual-rated** products (for example, IP66/IP67 or IP67/IP69K).
- Specify the rating for **the entire assembly**: enclosure, connectors, cable glands, cable, and unused-port protective caps.

### Rating vs. Other Environmental Requirements

IP ratings only address ingress by solids and water. They do **not** cover:

- Chemical or corrosion resistance (salt spray, cleaning agents, oils)
- UV exposure and weathering
- Mechanical impact (rated separately under **IK codes**, IEC 62262)
- Temperature range and thermal shock
- Explosive atmospheres (ATEX, IECEx)
- Vibration and shock (IEC 60068-2 series)
- Ice formation or condensation risk in some cases

**Related mechanical impact code:** IK00 to IK10, which are separate from IP.

### Example: Specification and Verification

**Example**

A packaging line in a beverage plant is cleaned nightly with a pressure washer using hot alkaline foam at 80 °C, and an industrial Ethernet switch mounted on the machine frame needs to be specified.

Requirements derived:

1. Cleaning method uses high-pressure, high-temperature jets, so **IP69K** is needed for the switch and connectors.
2. Ports use **M12 D-coded** (Fast Ethernet) or **M12 X-coded** (Gigabit) connectors with IP69K-rated cordsets.
3. Unused ports are fitted with **IP69K-rated protective caps**, torqued to the manufacturer's specification.
4. Cable jacket: PUR, verified against the plant's cleaning chemistry.
5. Housing: 316L stainless steel, smooth surfaces with a sloped top to avoid pooling.

Verification checklist:

```plaintext
[ ] Datasheet states the test standard (ISO 20653 IP6K9K vs. IEC 60529 IPX9)
[ ] Connector mated rating confirmed (torque value, locking mechanism)
[ ] Protective caps installed on unused ports
[ ] Cable glands sized to the cable outside diameter
[ ] Seals inspected and replaced per maintenance schedule
[ ] Vent element (if any) is not blocked by paint or residue
```

**Output**

A compliant installation, verified through documentation review and a visual and torque inspection. IP ratings are demonstrated through type testing by the manufacturer. Field verification usually consists of inspection rather than re-testing the ingress performance.

### Common Failure Modes

- **Unmated or partially mated connectors:** The most common cause of ingress. Connector caps missing or not tightened.
- **Incorrect torque:** Under-torqued M12 coupling nuts fail to compress the O-ring; over-torquing can damage seals or threads. Follow the manufacturer's torque range.
- **Cable gland mismatch:** Cable diameter outside the clamping range, or cable jacket that has hardened or shrunk.
- **Seal aging:** Thermal cycling, chemical attack, and compression set reduce sealing force over time.
- **Damage from high-pressure cleaning:** Directing the jet at a seam or seal from a very short distance can force water past a seal, even in IP69K-rated products, if the rating's test conditions are exceeded. [Inference] Operating conditions beyond the test envelope may not be covered by the rating.
- **Condensation:** Temperature cycles can generate internal condensation even in a well-sealed enclosure. Breather vents or desiccants are common mitigation options.
- **Assumption of implied ratings:** Treating IP67 as covering IP65/IP66/IP69K.

**Conclusion**

IP65 addresses dust-tight protection with low-pressure water jets, IP67 addresses dust-tight protection with temporary immersion, and IP69K addresses dust-tight protection with high-pressure, high-temperature washdown. Because the liquid-ingress digits test different stresses, selection must be tied to the actual exposure profile, with dual ratings specified where needed. In industrial networks, the effective rating of an installation is set by the weakest element among connector, cable gland, cable, and housing, and depends on correct mating, torque, and maintenance. Behavior may vary by manufacturer and test lab, so datasheets and test reports should be reviewed.

**Related Topics**

- M12 and M8 connector coding (A, B, D, X, L, S, T, K)
- IEC 61076-2-101 (M12) and IEC 61076-3-117 (Push-Pull)
- Industrial Ethernet cable construction and jacket materials (PUR, PVC, TPE)
- NEMA enclosure types and IP-to-NEMA mapping
- IK impact protection ratings (IEC 62262)
- Cable gland selection and EMC glands
- Hygienic design (EHEDG, 3-A, FDA-compliant materials)
- ATEX/IECEx enclosure protection for hazardous areas
- Environmental testing (IEC 60068: vibration, shock, thermal cycling)
- Pressure equalization and breather vent design