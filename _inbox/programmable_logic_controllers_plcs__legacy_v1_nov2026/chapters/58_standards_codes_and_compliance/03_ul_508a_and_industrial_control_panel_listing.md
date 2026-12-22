## UL 508A and Industrial Control Panel Listing


### Overview

UL 508A, the *Standard for Industrial Control Panels*, is the main North American safety standard for custom-built industrial control panels. It covers panels that group power and control components such as disconnects, branch circuit protection, motor controllers, PLCs, power supplies, and terminal blocks inside an enclosure. A panel built and certified to UL 508A carries a listing mark from a Nationally Recognized Testing Laboratory (NRTL). Inspectors in the United States (and, with matching Canadian certification, in Canada) generally accept this mark as evidence of compliance.

UL 508A evaluates the assembled panel, not the individual devices in it. Components are expected to be listed or recognized to their own standards. The panel standard then governs how they are selected, rated, spaced, wired, protected, marked, and documented.

**Key Points**

- UL 508A covers industrial control panels operating at 1000 V or less, AC or DC.
- The panel's **short-circuit current rating (SCCR)** must be determined using the method in Supplement SB and marked on the panel.
- A UL 508A listing comes from a certification program (commonly the UL or Intertek ETL panel shop programs). It is not a self-declaration.
- UL 508A applies alongside the National Electrical Code (NEC) and, for machine panels, NFPA 79. It does not replace them.
- Component choice, wire ratings, spacing, overcurrent protection, and nameplate content are the most common sources of nonconformity.

### Standard Status and Edition

UL 508A is currently sold as the Third Edition, with a reprint that includes revisions through June 26, 2025. An earlier reprint dated August 5, 2021 corrected an error in the table of required marking locations (Table 52.1). An Intertek standards update notice lists an effective date of June 26, 2027 for certification against the 2025 revision level. UL publishes future effective dates for certification requirement changes on a dedicated page rather than inside the standard. [Most Popular From UL +3](https://store.accuristech.com/publishers/156)

Some secondary websites misstate the edition numbering, so always identify the edition and revision date from UL, ANSI, or your certification body. Transition dates and program rules differ between certification bodies and change over time, so confirm them with the body you are using.

### Scope, Exclusions, and Terminology

The standard covers industrial control panels for general industrial use, operating at 1000 V or less. Specific-use panels (listed in the structure section below) have additional requirements. [standards](https://shop.standards.ie/en-ie/standards/ul-508a-3ed-2018-04-24-1070082_saig_ul_ul_2487195)

Panels or panel types handled by other standards include:

- Panels for hazardous (classified) locations with intrinsically safe barriers, which fall under a separate standard (UL 698A).
- Elevator control panels, which are evaluated to the ASME A17.1 elevator safety code. [globalspec](https://standards.globalspec.com/std/14550211/ul-508a)
- Fire pump controllers (UL 218).
- Individual control devices, which are covered by the component standard UL 508. UL 508 states that industrial control panels are covered by UL 508A. [ansi](https://webstore.ansi.org/standards/ul/ul508ed192024)

**Terminology**

| Term | Meaning |
| --- | --- |
| NRTL | Nationally Recognized Testing Laboratory accredited by OSHA to test and certify products (for example UL, Intertek, CSA Group) |
| AHJ | Authority having jurisdiction, the inspector or body that approves an installation |
| Listed | Product evaluated to a standard by an NRTL and subject to ongoing follow-up inspection, authorised to bear the listing mark |
| Recognized | Component evaluated for use inside another product, not for stand-alone use. Recognized components are typically conditional on use within their stated ratings and conditions |
| Field evaluation | On-site inspection of an installed or built panel by an NRTL, producing a field label |
| SCCR | The highest prospective short-circuit current at which the panel or component can safely be used, usually stated in kA rms symmetrical at a maximum voltage |
| Available fault current | The prospective short-circuit current at the equipment's supply terminals |

### Regulatory Context

| Document | Role |
| --- | --- |
| NEC (NFPA 70) Article 409 | Installation and marking rules for industrial control panels, including the SCCR requirement (section numbering varies between NEC editions) |
| NEC Article 430 | Motor circuits, conductors, overload, and branch circuit protection |
| NEC Article 670 | Industrial machinery, which points to NFPA 79 for machine electrical equipment |
| NEC 110.10 | Requires equipment ratings to be adequate for the available fault current |
| NFPA 79 | Electrical standard for industrial machinery |
| CSA C22.2 No. 286 | Canadian counterpart for industrial control panels, harmonized in many areas with UL 508A |

NFPA 79 is effective in its 2024 edition, with the 2027 edition progressing through its revision cycle, and NFPA 79 requires a nameplate showing the SCCR calculated using the UL 508A Supplement SB methodology. A machine panel therefore often has to satisfy NFPA 79 for the machine and UL 508A for the panel assembly at the same time. [wevolver](https://www.wevolver.com/article/nfpa-79-the-electrical-standard-for-industrial-machinery)

Local adoption of the NEC edition and local amendments varies, so confirm the edition your AHJ enforces.

### Structure of UL 508A

The standard has Part 1 (general use industrial control panels) with sections on introduction, construction, rating, and markings. Part 2 covers specific-use panel types: enclosures, industrial machinery, crane control, service equipment use, elevator control, flame control, marine use, and air conditioning and refrigeration equipment. It also includes Supplement SA (component requirements), Supplement SB (short-circuit current ratings), Appendix A (standards for components), and Appendix B (use of components that are not UL listed or recognized). [standards](https://shop.standards.ie/en-ie/standards/ul-508a-3ed-2018-04-1070082_saig_ul_ul_2487195)

Section and table numbers shift between revisions, so cite the edition together with the clause number in project documents.

### Certification Paths

| Path | Description | Typical use |
| --- | --- | --- |
| Panel shop program (listing) | A panel shop is evaluated and authorised by an NRTL, builds panels to UL 508A under documented procedures, and applies listing labels. The NRTL performs periodic follow-up inspections | Repeat or custom panel production |
| Individual panel evaluation | An NRTL evaluates a specific design, often with testing | One-off or unusual designs |
| Field evaluation | An NRTL field engineer inspects a finished panel on site and applies a field label | Existing, relocated, or modified panels |
| Component-level compliance only | Panel uses listed components and a documented SCCR, but carries no panel listing mark | May not satisfy the AHJ or customer; acceptability varies by jurisdiction |

Intertek offers its ETL Panel Builder Certification Program for UL 508A and CSA C22.2 No. 286 certification of custom panels. Other NRTLs run comparable programs. Program rules, inspection frequency, fees, and label designs vary by certification body, and a panel shop typically needs a documented quality procedure, trained personnel, controlled drawings and bills of material, calibrated test equipment, and a process for handling nonconforming product. [cristalstandards](https://w3inte.cristalstandards.com/resources/white-papers/2025/industrial-control-panels-ul-508a-updates/)

```mermaid
flowchart TD
    A["Panel design complete"] --> B{"Built by an NRTL-authorised panel shop?"}
    B -- "Yes" --> C["Build under shop procedures and apply listing label"]
    B -- "No" --> D{"Listing required before shipment?"}
    D -- "Yes" --> E["Request NRTL evaluation of the panel design"]
    D -- "No" --> F{"Installed panel needs approval at site?"}
    F -- "Yes" --> G["Request NRTL field evaluation and field label"]
    F -- "No" --> H["Document component listings and SCCR; confirm AHJ acceptance"]
    C --> I["Install with documentation"]
    E --> I
    G --> I
    H --> I
```

### Component Requirements

- Components should be UL listed or recognized for their function and used within their ratings and installation conditions.
- Supplement SA collects component-specific requirements. Appendix A lists the component standards. Appendix B sets out how a component that is not listed or recognized may be evaluated for use in a panel, which usually means extra construction review or testing and may limit acceptability.
- Power circuit devices (disconnects, circuit breakers, fuses and holders, contactors, overload relays, drives, power distribution blocks, terminal blocks, busbars) all affect the SCCR.
- Programmable controllers are typically certified to UL 61010-2-201 or, for older products, UL 508 [version-dependent]. PLCs and their I/O mostly sit in control circuits, but the power supplies and field wiring feeding them are within the panel evaluation.
- Class 2 power sources (limited-energy circuits) are evaluated to their own standard, and their circuits need segregation from higher-energy wiring.

Using a component outside its listed conditions can invalidate its listing within the panel. Examples are installing a Type 1 enclosure part in a washdown area or applying a device above its altitude or temperature rating.

### Construction Requirements

**Enclosures**

- Choose an enclosure type (Type 1, 3R, 4, 4X, 12, 13 and so on, rated under the NEMA/UL 50 family) suited to the environment, and mark the type on the panel.
- Cutouts, hubs, and cable entries must not reduce the enclosure's rating. Use fittings of the same or higher type rating.
- Enclosure doors and covers need bonding to maintain ground continuity.
- Components generating heat need thermal evaluation so that internal temperatures stay within component ratings (commonly based on a 40 °C ambient reference).

**Spacings**

NFPA 79 refers readers to Part 1, Section 10 of UL 508A for component spacings. Spacing requirements are expressed as minimum through-air and over-surface distances between uninsulated live parts of different potential and between live parts and grounded metal. The required distances increase with voltage, and field wiring terminals have larger requirements than other internal parts. Use the standard's tables for values, because the numbers depend on voltage class and the part type. [wevolver](https://www.wevolver.com/article/nfpa-79-the-electrical-standard-for-industrial-machinery)

**Wiring**

- Internal conductors are sized from the standard's ampacity tables according to the load and the overcurrent protection that applies. Field wiring terminals and conductors are sized according to NEC rules and the terminal temperature rating (commonly 60 °C or 75 °C, copper only).
- Use appropriately rated insulation for voltage and temperature, and use flexible stranded wire where conductors move, such as across door hinges.
- Provide wire bending space, and consider the standard's rules for terminal torque, number of conductors per terminal, and strain relief.
- Segregate circuits of different voltage classes, and keep Class 2 wiring separate from power wiring or separated by barriers or insulation as required.
- Fill of wiring ducts is limited, commonly to about 50 percent of the cross-sectional area for plastic duct [verify against the edition and the duct manufacturer's rating].

**Branch circuit and motor protection**

- Provide short-circuit and ground-fault protection for each branch circuit, and overload protection for each motor, following the applicable NEC rules for motor circuits.
- Group motor installations, tap conductors, and combination motor controllers (including self-protected types) each have specific conditions of use. Check that the combination of branch protection and controller is listed for the intended fault level.
- Control circuit transformers and power supplies need overcurrent protection on the primary, secondary, or both, according to the standard's requirements.

**Grounding and bonding**

- Provide an equipment grounding terminal or bar sized for the incoming feeder protection.
- Bond doors, mounting plates, and metal components to the grounding system, removing paint or using star washers at bonding points as needed.

**Disconnecting means**

- The incoming power requires a disconnecting means, typically a disconnect switch or circuit breaker, lockable in the open position.
- NEC rules generally limit the operating handle height to 2.0 m (6 ft 7 in) above the floor or working platform in its highest position [verify against the NEC edition].
- Where a panel has more than one source of power, a warning marking is typically required.

### Worked Example: Motor Branch Conductor

A 10 hp, three-phase, 460 V motor has a full-load current of 14 A according to the NEC motor current table (Table 430.250). Motor branch conductors are generally sized at 125 percent of the full-load current:

$$I_{cond} = 1.25 \times 14\ \text{A} = 17.5\ \text{A}$$

A 14 AWG copper conductor is listed at 20 A in the 75 °C column, which satisfies 17.5 A. Many designers still select 12 AWG for margin and voltage drop. Always confirm the terminal temperature rating, the NEC edition, and any restrictions that apply to the overcurrent protective device.

### Worked Example: Enclosure Thermal Check

Passive dissipation through the enclosure surface is approximated by:

$$P_{pass} = k \cdot A \cdot \Delta T$$

where $k$ is the heat transmission coefficient of the enclosure surface (typically about 5.5 W/(m²·K) for painted sheet steel [Inference: manufacturer values vary]), $A$ is the effective radiating surface area, and $\Delta T$ is the allowed difference between internal and external temperatures.

Consider a wall-mounted enclosure of 800 mm height, 600 mm width, and 300 mm depth with an effective surface area of about 1.32 m² (all faces except the back). Internal heat load is 450 W, maximum ambient is 35 °C, and the maximum internal temperature is 45 °C:

$$P_{pass} = 5.5 \times 1.32 \times 10 \approx 73\ \text{W}$$



$$P_{cool} = 450 - 73 \approx 377\ \text{W}$$

A cooling unit rated above this value, with margin, is needed to keep the interior at 45 °C. The calculation ignores solar gain, neighbouring heat sources, and filter clogging.

### Short-Circuit Current Rating (Supplement SB)

The panel SCCR is the rating that must be marked on the panel and compared to the available fault current at the installation. A panel must not be installed where the available fault current exceeds its SCCR.

**Procedure outline**

1. Identify the power circuit components that are in the path of short-circuit current (disconnects, protective devices, motor controllers, overload relays, drives, power distribution blocks, terminal blocks, busbars). Components in qualifying low-energy control circuits are treated differently under the supplement, so apply its conditions carefully.
2. Assign an SCCR to each component from one of three sources: the rating marked on the device or its installation instructions, a tested combination rating (for example a motor starter tested with a specific class and size of fuse or breaker), or, for unmarked devices, the default values in the supplement's table (Table SB4.1). Default values are generally low (often 5 kA for many unmarked devices), so check the actual table.
3. Evaluate whether a current-limiting device upstream (such as certain fuse classes or breakers marked current limiting) reduces the let-through current seen by lower-rated downstream components. The supplement provides let-through tables for this purpose and conditions on when they may be used.
4. The panel SCCR is set by the lowest rated component after applying these considerations, and by any additional limits for the specific component types.

**Illustrative example** (values are for demonstration only)

| Component | Basis | SCCR |
| --- | --- | --- |
| Class J fuses | Marked interrupting rating | 200 kA |
| Fusible disconnect used with Class J fuses | Marked rating with specified fuses | 100 kA |
| Variable frequency drive with specified fuse | Marked rating | 100 kA |
| Motor starter combination with Class J fuses | Tested combination | 65 kA |
| Power distribution block | Marked rating | 25 kA |
| Terminal block | Default (unmarked) | 10 kA |

The lowest value is the terminal block at 10 kA, so the panel SCCR is 10 kA unless the terminal block is replaced by a device with a higher marked rating or the upstream current limiting analysis allows a higher value.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" role="img" aria-label="Weakest-link SCCR example (svg_diagram)">
<title>Weakest-Link SCCR Example (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="20" y="26" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Weakest-Link SCCR Example (svg_diagram)</text>

<text x="240" y="72" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Class J fuses</text>

<rect x="250" y="55" width="400" height="24" fill="`#cfe3ff`" stroke="`#333333`" />

<text x="656" y="72" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">200 kA</text>

<text x="240" y="112" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Fusible disconnect</text>

<rect x="250" y="95" width="200" height="24" fill="`#cfe3ff`" stroke="`#333333`" />

<text x="456" y="112" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">100 kA</text>

<text x="240" y="152" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">VFD with fuse</text>

<rect x="250" y="135" width="200" height="24" fill="`#cfe3ff`" stroke="`#333333`" />

<text x="456" y="152" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">100 kA</text>

<text x="240" y="192" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Motor starter combination</text>

<rect x="250" y="175" width="130" height="24" fill="`#cfe3ff`" stroke="`#333333`" />

<text x="386" y="192" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">65 kA</text>

<text x="240" y="232" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Power distribution block</text>

<rect x="250" y="215" width="50" height="24" fill="`#cfe3ff`" stroke="`#333333`" />

<text x="306" y="232" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">25 kA</text>

<text x="240" y="272" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Terminal block (default)</text>

<rect x="250" y="255" width="20" height="24" fill="`#f4b6b6`" stroke="`#333333`" />

<text x="276" y="272" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">10 kA</text>

<line x1="270" y1="45" x2="270" y2="290" stroke="#b00020" stroke-width="2" stroke-dasharray="6,4" />
<text x="290" y="305" font-family="Arial, sans-serif" font-size="12" fill="#b00020">Panel SCCR = lowest component = 10 kA</text>
</svg>

**Available fault current check.** At a transformer secondary, the available three-phase fault current with an infinite source is approximately:

$$I_{sc} = \frac{kVA \times 1000}{\sqrt{3} \times V_{LL} \times (Z_{\%}/100)}$$

For a 500 kVA transformer, 480 V secondary, and 5.75 % impedance:

$$I_{sc} = \frac{500\,000}{1.732 \times 480 \times 0.0575} \approx 10\,460\ \text{A}$$

The panel SCCR must be at least this value, so the 10 kA panel in the example above is not adequate at this location. Real installations also need to account for conductor impedance, motor contribution, and the actual source, which usually reduce the value. The calculation as written is conservative.

**Typical marked SCCR values** include 5, 10, 14, 18, 22, 25, 30, 35, 42, 50, 65, 85, and 100 kA, but any value derived using the supplement may be marked.

### Marking and Documentation

The panel nameplate and markings required by the standard and the NEC generally include:

- Manufacturer's name, trademark, or other identification
- Model or identification number and, where applicable, a serial number or date code
- Supply voltage, number of phases, frequency, and full-load current for each incoming supply circuit
- The largest motor or other load information where the standard requires it
- Maximum rating of the short-circuit protective device for the incoming supply, where applicable
- SCCR in kA rms symmetrical at a stated maximum voltage, and any conditions attached (for example a required protective device type and rating)
- Enclosure type
- Reference to the electrical wiring diagram, or the diagram number
- Listing mark and file or certification identification, where the panel is listed

Other markings on or in the panel include:

- Field wiring terminal information (conductor size range, temperature rating, copper only, tightening torque)
- Warning labels for hazardous voltage and multiple sources
- Device and circuit identification matching the drawings

The standard includes a table specifying where each required marking must be placed. Check that table in the edition you are using, since some markings must be on the exterior and some on the interior. [standards](https://shop.standards.ie/en-ie/standards/ul-508a-3ed-2018-04-1070082_saig_ul_ul_2487195)

Documentation normally includes a wiring diagram, a bill of materials identifying each component by manufacturer and catalog number, SCCR calculations, and records of the panel's inspections and tests. Panel shop programs typically have a job-specific record used to document these items.

### Industrial Machinery Panels and NFPA 79

When the panel will be installed in an industrial machine, the panel must satisfy the Part 2 requirements for industrial machinery in UL 508A, and the machine installation must satisfy NFPA 79. Typical points where they interact:

- NFPA 79 specifies control circuit voltage limits, conductor identification practices, disconnect and emergency stop requirements, and nameplate content, including the SCCR.
- UL 508A provides the evaluation and listing route for the panel hardware, and the SCCR method that NFPA 79 relies on.
- Both standards expect documentation that lets inspectors and maintainers trace the circuits.

### Comparison with IEC 60204-1

| Topic | UL 508A / NFPA 79 / NEC | IEC 60204-1 |
| --- | --- | --- |
| Nature | Panel listing and installation rules | Machine electrical equipment requirements |
| Compliance evidence | NRTL listing or field label | Manufacturer's declaration supported by verification tests (formal certification optional) |
| Short-circuit rating | SCCR calculated per Supplement SB and marked | Short-circuit rating stated, with calculation method not prescribed in the same way |
| Control voltage | Commonly 120 V AC or 24 V DC | Commonly 24 V DC PELV, AC up to the standard's limit |
| Enclosure rating | NEMA/UL enclosure types | IP code |
| Conductor colour | NEC and NFPA 79 conventions | IEC colour conventions |
| Wire sizing | AWG and NEC ampacity tables | mm² and IEC tables |

Panels destined for multiple markets often combine certifications and use components bearing both UL and IEC approvals.

### Panel Build and Listing Workflow

```mermaid
flowchart TD
    A["Define application, supply, environment"] --> B["Select listed or recognized components"]
    B --> C["Layout: spacings, wiring duct, thermal design"]
    C --> D["Size conductors and branch circuit protection"]
    D --> E["Calculate SCCR per Supplement SB"]
    E --> F{"SCCR at least available fault current?"}
    F -- "No" --> G["Change components or add current limiting protection"]
    G --> E
    F -- "Yes" --> H["Prepare nameplate, markings, drawings, bill of materials"]
    H --> I["Build, inspect, and test under shop procedures"]
    I --> J["Apply listing label and release"]
    J --> K["Follow-up inspections and change control"]
```

### Common Nonconformities

- Using unlisted or unrecognized components without evaluating them under the standard's provisions for such components.
- Failing to calculate the SCCR, relying on a single device's rating, or marking a value not supported by the calculation.
- Installing a panel where the available fault current exceeds its SCCR.
- Applying fuses or breakers that differ from those used in a tested combination or marked rating.
- Selecting conductors or terminals with inadequate temperature rating, or omitting the copper-only marking.
- Insufficient spacing, missing barriers, or mixing Class 2 and power wiring without separation.
- Control transformers or power supplies without the required overcurrent protection.
- Enclosure type not matching the environment, or modifications that compromise the rating.
- Missing, misplaced, or incomplete nameplate, warning labels, or wiring diagram reference.
- Making field modifications after listing without re-evaluation.
- Overloaded wiring duct or lack of heat management that pushes components beyond their temperature ratings.

**Conclusion**

UL 508A gives panel builders a defined way to select components, construct panels, calculate and mark the short-circuit current rating, and obtain third-party certification that inspectors and customers recognise. For PLC panels, the standard governs the power side of the assembly (disconnects, protection, power supplies, and field wiring), while the PLC hardware itself is certified to its own product standard. Because edition dates, transition dates, and certification program rules change, confirm the current requirements with your certification body and your AHJ at the start of each project.

**Related Topics**

- NEC Article 409 and Article 670 requirements for industrial control panels and machinery
- NFPA 79 electrical standard for industrial machinery
- CSA C22.2 No. 286 and cULus certification for Canada
- SCCR calculation methods, current-limiting devices, and let-through analysis
- UL 508 industrial control equipment and UL 61010-2-201 control equipment standards
- UL 698A panels for hazardous (classified) locations
- Enclosure types (UL 50 / NEMA) and thermal management
- Class 2 power sources and limited-energy circuits
- NRTL panel shop program requirements and follow-up inspections
- IEC 60204-1 electrical equipment of machines