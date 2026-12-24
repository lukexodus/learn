## Explosion Protection Methods


### Purpose and Scope

Explosion protection is the set of technical and organizational measures that prevent an explosive atmosphere from forming, prevent it from being ignited, or limit the damage if it is ignited. For PLC engineers it determines where control hardware may be placed, how field devices are wired, which enclosures are acceptable, and how control logic interacts with gas detection, ventilation and purge systems.

This reference covers the physical principles, hazardous area classification, the electrical and non-electrical protection concepts (IEC/ATEX and North American), PLC architectures for classified areas, verification calculations, inspection practice, and practical examples.

**Disclaimer:** Requirements differ by edition of each standard, by jurisdiction, and by the conditions printed on each equipment certificate. Always verify against the certificate, the manufacturer's instructions, and the Authority Having Jurisdiction (AHJ). This material is not a substitute for a competent-person assessment.

### Fundamentals of Explosive Atmospheres

#### Conditions Required for an Explosion

A gas or vapor explosion requires three elements at once: a flammable substance within its explosive limits, an oxidizer (normally air), and an effective ignition source. A dust explosion additionally requires dispersion of the dust as a cloud and confinement, which allows pressure to build (the "explosion pentagon").

Removing any one element prevents the event, and this is the basis of the protection strategy.

#### Key Substance Properties

| Property | Symbol | Meaning |
| --- | --- | --- |
| Lower / Upper Explosive Limit | LEL / UEL | Concentration range (% by volume in air) in which the mixture can propagate flame |
| Flash point | – | Lowest liquid temperature at which enough vapor forms to ignite |
| Auto-ignition temperature | AIT | Lowest temperature at which a mixture ignites without an external ignition source |
| Minimum ignition energy | MIE | Smallest spark energy that ignites the most easily ignitable mixture |
| Maximum experimental safe gap | MESG | Largest gap in a standard test joint that stops flame transmission |
| Minimum ignition current ratio | MIC ratio | Minimum current to ignite relative to methane, used for intrinsic safety grouping |
| Minimum ignition temperature (dust cloud / layer) | MIT / T5mm | Lowest hot-surface temperature igniting a dust cloud or a 5 mm layer |
| Maximum explosion pressure | $P_{max}$ | Peak pressure of a deflagration in a closed vessel |
| Explosion constant (dust) | $K_{St}$ | Normalized rate of pressure rise |

The dust explosion constant follows the cubic law:

$$K_{St} = \left(\frac{dP}{dt}\right)_{max} V^{1/3}$$

where $V$ is the test vessel volume. Dust classes are St1 (up to 200 bar·m/s), St2 (above 200 up to 300 bar·m/s) and St3 (above 300 bar·m/s).

#### Representative Gas Data

The values below are approximate and vary between sources.

| Substance | IEC group | LEL (% vol) | AIT (°C) | Temperature class | MIE (mJ, approx.) |
| --- | --- | --- | --- | --- | --- |
| Hydrogen | IIC | 4.0 | 560 | T1 | 0.016–0.019 |
| Acetylene | IIC | 2.3–2.5 | 305 | T2 | 0.017 |
| Carbon disulfide | IIC | 1.3 | 90–95 | T6 | 0.009 |
| Ethylene | IIB | 2.7 | 425 | T2 | 0.07–0.08 |
| Diethyl ether | IIB | 1.7 | 160 | T4 | 0.19 |
| Propane | IIA | 2.1 | 450–470 | T1 | 0.25 |
| Methane | IIA | 4.4–5.0 | 537 | T1 | 0.28 |

Gas group assignment is based on MESG (flameproof) and MIC ratio (intrinsic safety), not on MIE alone:

| IEC gas group | MESG | MIC ratio (relative to methane) | Representative gas |
| --- | --- | --- | --- |
| IIA | greater than 0.9 mm | greater than 0.8 | Propane |
| IIB | 0.5–0.9 mm | 0.45–0.8 | Ethylene |
| IIC | less than 0.5 mm | less than 0.45 | Hydrogen, acetylene |

Equipment certified for a more demanding group may be used with a less demanding one: IIC covers IIB and IIA, and IIB covers IIA.

### Ignition Sources

EN 1127-1 identifies thirteen ignition source categories that an explosion protection assessment must consider:

1. Hot surfaces
2. Flames and hot gases (including hot particles)
3. Mechanically generated sparks
4. Electrical apparatus (arcs, sparks, hot components)
5. Stray electric currents and cathodic corrosion protection
6. Static electricity
7. Lightning
8. Radio-frequency electromagnetic waves (about 10⁴ Hz to 3×10¹¹ Hz)
9. Electromagnetic waves (about 3×10¹¹ Hz to 3×10¹⁵ Hz, optical radiation)
10. Ionizing radiation
11. Ultrasonics
12. Adiabatic compression and shock waves
13. Exothermic reactions, including self-ignition of dusts

PLC hardware relates mainly to source 4 (switching contacts, relay outputs, power supplies, terminals, inductive and capacitive field loops), source 1 (heat dissipation), source 6 (plastic housings, labels, cable jackets), source 8 (radios and antennas) and source 9 (fiber-optic and laser devices).

### Protection Strategy: Primary, Secondary and Tertiary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-label="Three-Level Explosion Protection Strategy (svg_diagram)" font-family="sans-serif" font-size="13">
<title>Three-Level Explosion Protection Strategy (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Three-Level Explosion Protection Strategy (svg_diagram)</text>
<rect x="20" y="50" width="265" height="290" rx="10" fill="rgba(46,160,67,0.15)" stroke="currentColor" />
<rect x="317" y="50" width="265" height="290" rx="10" fill="rgba(210,153,34,0.15)" stroke="currentColor" />
<rect x="614" y="50" width="265" height="290" rx="10" fill="rgba(218,54,51,0.15)" stroke="currentColor" />
<line x1="285" y1="195" x2="315" y2="195" stroke="currentColor" stroke-width="2" marker-end="url(#arrA)" />
<line x1="582" y1="195" x2="612" y2="195" stroke="currentColor" stroke-width="2" marker-end="url(#arrA)" />
<text x="152" y="80" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Primary</text>
<text x="152" y="102" text-anchor="middle" fill="currentColor">Avoid explosive atmosphere</text>
<text x="36" y="140" fill="currentColor">• Substitute flammable materials</text>
<text x="36" y="168" fill="currentColor">• Inerting (nitrogen blanketing)</text>
<text x="36" y="196" fill="currentColor">• Ventilation and dilution</text>
<text x="36" y="224" fill="currentColor">• Closed, leak-tight systems</text>
<text x="36" y="252" fill="currentColor">• Gas detection with alarm/trip</text>
<text x="36" y="280" fill="currentColor">• Housekeeping (dust control)</text>
<text x="449" y="80" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Secondary</text>
<text x="449" y="102" text-anchor="middle" fill="currentColor">Avoid effective ignition sources</text>
<text x="333" y="140" fill="currentColor">• Hazardous area classification</text>
<text x="333" y="168" fill="currentColor">• Certified Ex equipment</text>
<text x="333" y="196" fill="currentColor">• Temperature class limits</text>
<text x="333" y="224" fill="currentColor">• Bonding, earthing, static control</text>
<text x="333" y="252" fill="currentColor">• Hot-work and isolation permits</text>
<text x="333" y="280" fill="currentColor">• Inspection and maintenance</text>
<text x="746" y="80" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Tertiary</text>
<text x="746" y="102" text-anchor="middle" fill="currentColor">Limit effects of an explosion</text>
<text x="630" y="140" fill="currentColor">• Explosion venting</text>
<text x="630" y="168" fill="currentColor">• Explosion suppression</text>
<text x="630" y="196" fill="currentColor">• Explosion isolation (flaps, valves)</text>
<text x="630" y="224" fill="currentColor">• Pressure-shock-resistant design</text>
<text x="630" y="252" fill="currentColor">• Segregation, layout, blast walls</text>
<text x="630" y="280" fill="currentColor">• Emergency shutdown actions</text>
</svg>

| Level | Goal | Typical measures | Role of the PLC or control system |
| --- | --- | --- | --- |
| Primary | Prevent a hazardous explosive atmosphere | Substitution, inerting, ventilation, leak prevention, gas detection | Ventilation interlocks, inert gas flow monitoring, gas detection alarms and shutdown logic |
| Secondary | Prevent ignition of any atmosphere that does form | Zoning, Ex-certified equipment, IS circuits, purging, static control | Interfaces via IS barriers and isolators, status monitoring of purge systems, power isolation |
| Tertiary | Contain or mitigate an explosion | Venting, suppression, isolation, containment | Dedicated high-speed suppression controllers, shutdown of feeding equipment and conveyors |

The hierarchy is ordered by preference: primary measures are favored because they remove the hazard rather than rely on every ignition source being controlled.

### Hazardous Area Classification

Hazardous area classification divides a facility into zones (or divisions) according to the likelihood and duration of an explosive atmosphere. Equipment is then selected to match.

#### Gas and Vapor Zones (IEC / ATEX)

| Zone | Definition | Commonly cited indicative duration* |
| --- | --- | --- |
| Zone 0 | Explosive gas atmosphere present continuously, for long periods, or frequently | More than 1000 h/year |
| Zone 1 | Likely to occur occasionally in normal operation | 10–1000 h/year |
| Zone 2 | Not likely in normal operation; if it occurs, persists for a short time only | Less than 10 h/year |

*These hour ranges are indicative guidance values, not normative limits. Classification is performed by a competent person using the release grade (continuous, primary, secondary), ventilation degree and availability.

#### Dust Zones (IEC / ATEX)

| Zone | Definition |
| --- | --- |
| Zone 20 | Explosive dust cloud present continuously, for long periods, or frequently |
| Zone 21 | Likely to occur occasionally in normal operation |
| Zone 22 | Not likely in normal operation; if it occurs, only for a short period |

Dust groups: IIIA (combustible flyings), IIIB (non-conductive dust), IIIC (conductive dust, resistivity of 1000 Ω·m or less).

#### North American Classification (NEC / CEC)

| System | Classes and groups | Divisions or zones |
| --- | --- | --- |
| NEC Article 500 (Class/Division) | Class I (gas/vapor): Group A acetylene, B hydrogen, C ethylene, D propane/methane. Class II (dust): E metal, F carbonaceous, G grain/flour/plastics. Class III: fibers and flyings | Division 1 (hazard normally or frequently present) and Division 2 (hazard present only under abnormal conditions) |
| NEC Article 505 (Class I Zone) | Groups IIC, IIB, IIA | Zone 0, 1, 2 |
| NEC Article 506 (Zone, dust) | Groups IIIA, IIIB, IIIC | Zone 20, 21, 22 |

Class I Division 1 broadly corresponds to Zone 0 and Zone 1, and Division 2 broadly corresponds to Zone 2. The correspondence is approximate, and certificates are not automatically interchangeable between the Division and Zone systems.

#### Temperature Classes

Equipment's maximum surface temperature must stay below the auto-ignition temperature of the gas present, with a margin.

| Class | Max. surface temperature | Example gas by AIT |
| --- | --- | --- |
| T1 | 450 °C | Hydrogen, methane |
| T2 | 300 °C | Ethylene, acetylene |
| T3 | 200 °C | Hexane, many fuels |
| T4 | 135 °C | Diethyl ether, acetaldehyde |
| T5 | 100 °C | Rare in practice |
| T6 | 85 °C | Carbon disulfide |

For dust, the equipment marks a maximum surface temperature (for example T80 °C) rather than a class. The limit is the lower of two values:

$$T_{max} \le \min\left(\tfrac{2}{3}\,T_{CL},\; T_{5mm} - 75\,\text{K}\right)$$

where $T_{CL}$ is the minimum ignition temperature of the dust cloud in °C and $T_{5mm}$ is the minimum ignition temperature of a 5 mm dust layer. For layers thicker than 5 mm, IEC 60079-14 requires a further reduction.

#### Equipment Protection Levels and ATEX Categories

| Hazard | Zone | EPL | ATEX category | Typical protection concepts |
| --- | --- | --- | --- | --- |
| Gas | 0 | Ga | 1G | Ex ia, Ex ma, Ex op is, Ex s |
| Gas | 1 | Gb | 2G | Ex db, Ex eb, Ex ib, Ex px/py, Ex mb, Ex ob, Ex q |
| Gas | 2 | Gc | 3G | Ex ec, Ex nC, Ex nR, Ex ic, Ex pz, Ex mc, Ex dc |
| Dust | 20 | Da | 1D | Ex ia, Ex ma, Ex ta |
| Dust | 21 | Db | 2D | Ex tb, Ex ib, Ex mb |
| Dust | 22 | Dc | 3D | Ex tc, Ex ic, Ex mc |
| Mining (firedamp) | – | Ma / Mb | M1 / M2 | Group I equipment |

Higher-level protection may be installed in a lower-risk zone: Ga equipment is acceptable in Zone 1 or 2, and Gb equipment in Zone 2.

#### Classification Calculation (Ventilation-Based)

IEC 60079-10-1 uses a dilution calculation to estimate the minimum ventilation flow needed to dilute a release below a fraction of the lower flammable limit:

$$\left(\frac{dV}{dt}\right)_{min} = \frac{\left(\frac{dG}{dt}\right)_{max}}{k \cdot LFL_m}\cdot\frac{T}{293}$$

where $dG/dt$ is the release rate in kg/s, $LFL_m$ is the lower flammable limit in kg/m³, $k$ is a safety factor (about 0.25 for continuous and primary grade releases and 0.5 for secondary grade), and $T$ is the ambient temperature in kelvin. The hypothetical volume of explosive atmosphere is then:

$$V_z = \frac{f\cdot\left(\frac{dV}{dt}\right)_{min}}{C}$$

where $C$ is the number of air changes per unit time and $f$ is a ventilation effectiveness factor (typically 1 to 5).

**Example**

A secondary-grade leak of methane at $2\times10^{-3}$ kg/s at 20 °C (293 K) in an enclosed compressor shelter. With $LFL_m \approx 0.033$ kg/m³ (5 % vol.) and $k = 0.5$:

$$\left(\frac{dV}{dt}\right)_{min} = \frac{0.002}{0.5\times0.033} \approx 0.12\ \text{m}^3/\text{s}$$

The result is illustrative. A real classification study uses the project's release scenarios, the actual standard edition, and documented ventilation availability.

### Standards Framework

| Standard | Subject |
| --- | --- |
| IEC 60079-0 | General requirements for equipment |
| IEC 60079-1 | Flameproof enclosures "d" |
| IEC 60079-2 | Pressurized enclosures "p" |
| IEC 60079-5 | Powder filling "q" |
| IEC 60079-6 | Oil immersion "o" |
| IEC 60079-7 | Increased safety "e" (includes "ec") |
| IEC 60079-10-1 / -10-2 | Classification of gas / dust areas |
| IEC 60079-11 | Intrinsic safety "i" (ia, ib, ic) |
| IEC 60079-13 | Pressurized rooms and ventilated rooms |
| IEC 60079-14 | Electrical installation design, selection and erection |
| IEC 60079-15 | Type of protection "n" (nC, nR; older editions also nA) |
| IEC 60079-17 | Inspection and maintenance |
| IEC 60079-18 | Encapsulation "m" |
| IEC 60079-19 | Repair, overhaul and reclamation |
| IEC 60079-25 | Intrinsically safe electrical systems |
| IEC 60079-26 | Equipment for Zone 0 (EPL Ga) |
| IEC 60079-27 | FISCO / FNICO fieldbus concepts |
| IEC 60079-28 | Optical radiation protection "op" |
| IEC 60079-29-x | Gas detectors |
| IEC 60079-31 | Dust protection by enclosure "t" |
| IEC 60079-33 | Special protection "s" |
| IEC TS 60079-47 | 2-WISE (two-wire intrinsically safe Ethernet) |
| ISO 80079-36 / -37 | Non-electrical equipment: basic method and protection types (c, b, k) |
| EN 1127-1 | Explosion prevention and protection: basic concepts |
| EN 14491, EN 14373, EN 15089, EN 14460 | Dust explosion venting, suppression, isolation, pressure-shock-resistant design |
| NFPA 70 (NEC) Art. 500–506 | North American hazardous location wiring |
| NFPA 496 | Purged and pressurized enclosures |
| NFPA 497 / 499 | Classification of gas / dust areas |
| NFPA 68 / 69 | Explosion venting / explosion prevention systems |
| ANSI/ISA 12.12.01, UL 913, UL 1203, FM 3600 series | North American equipment approval standards |
| IEC 61511 / IEC 61508 | Functional safety (SIS design) |

**Legal frameworks** (examples): the ATEX Directive 2014/34/EU applies to manufacturers of equipment and protective systems, and Directive 1999/92/EC applies to employers and requires zoning and an Explosion Protection Document. The IECEx scheme provides international certification. The UK applies equivalent UKCA-based regulations. Other regions (for example China, India, Brazil, EAEU) operate their own schemes. Verify the applicable one for each project.

### Equipment Protection Concepts (Electrical)

#### Overview Table

| Concept | Symbol | Principle | Typical EPL | Typical use around PLCs |
| --- | --- | --- | --- | --- |
| Flameproof | Ex d | Contains an internal explosion and cools escaping gas in flame paths | Ga/Gb/Gc (da/db/dc) | Enclosures for PLCs, drives, switches, motors, cable glands |
| Increased safety | Ex e | Eliminates arcs, sparks and hot surfaces by design | Gb/Gc (eb/ec) | Terminal boxes, junction boxes, enclosure shells |
| Intrinsic safety | Ex i | Limits electrical and thermal energy below ignition level | Ga/Gb/Gc (ia/ib/ic) | Field instruments, barriers, remote I/O, HART/fieldbus |
| Pressurization | Ex p | Keeps protective gas at positive pressure inside the enclosure | Gb/Gc | PLC panels, analyzer houses, rooms |
| Encapsulation | Ex m | Embeds ignition-capable parts in compound | Ga/Gb/Gc (ma/mb/mc) | Solenoid coils, sensors, power supply modules |
| Oil immersion | Ex o | Immerses ignition-capable parts in oil | Gb | Transformers, some switchgear |
| Powder filling | Ex q | Fills enclosure with quartz or glass powder | Gb | Capacitors, some electronics |
| Type "n" family | Ex ec, nC, nR, ic | Zone 2 measures against ignition in normal operation | Gc | Zone 2 PLC modules, power supplies, HMIs |
| Dust-tight enclosure | Ex t | Dust-tight housing with surface temperature limits | Da/Db/Dc (ta/tb/tc) | Panels, sensors, junction boxes in dust zones |
| Optical radiation | Ex op | Limits or interlocks optical power | Ga/Gb/Gc (is/pr/sh) | Fiber-optic links, laser sensors |
| Special | Ex s | Concepts proven by test or analysis outside the other types | Per certificate | Novel designs |

Protection concepts can be combined, for example Ex db eb (a flameproof compartment with an increased-safety terminal compartment).

#### Flameproof Enclosure (Ex d)

A flameproof enclosure withstands the pressure of an internal gas explosion without rupture and does not transmit the flame to the surrounding atmosphere. Hot gas escaping through the joints (flame paths) is cooled below ignition temperature.

Key design points:

- The flame path (flanges, spigots, threads, shaft clearances) is defined by the maximum gap and minimum path length, which depend on gas group. IIC enclosures require tighter gaps and longer paths. Typical gaps are on the order of 0.1–0.5 mm.
- Enclosures are type-tested at overpressure above the reference explosion pressure (commonly 1.5 times), and routine testing is required.
- Pressure piling can occur in multi-compartment enclosures, and the certificate states the limits.
- Painting, corrosion, or damage to flame paths invalidates the protection.
- Certified Ex d cable glands or conduit seals are required at entries, and unused entries need certified stopping plugs.
- Dissipated power is limited by the certified temperature class.
- Enclosures typically carry warnings such as "Do not open when energized" and may specify a delay time after power-off.
- Opening a live Ex d enclosure in a hazardous area normally requires a gas-free certificate or hot-work permit under site procedures.

#### Increased Safety (Ex e)

Increased safety applies to equipment that does not produce arcs, sparks or excessive temperatures in normal operation or under specified overload conditions. It relies on enhanced creepage and clearance distances, secure terminals, and a minimum enclosure ingress protection (IP54 is typical for bare live parts, and IP44 for insulated live parts, subject to the standard's specific conditions).

It is widely used for junction and terminal boxes that connect field cabling to Ex i and Ex d equipment. Sparking devices such as contactors are not "e" by themselves. They must be inside an Ex d or other protected compartment.

#### Intrinsic Safety (Ex i)

Intrinsic safety limits the energy in a circuit (voltage, current, capacitance, inductance, power) so that neither a spark nor a hot surface can ignite the atmosphere, even under defined fault conditions. It is the most common method for instrumentation and PLC field I/O, and its details are in the Intrinsic Safety section that follows.

| Level | Faults considered | Safety factor on voltage/current | Zone |
| --- | --- | --- | --- |
| ia | Up to two countable faults | 1.5 | 0, 1, 2 |
| ib | One countable fault | 1.5 | 1, 2 |
| ic | No fault (normal operation) | 1.0 | 2 |

#### Pressurization (Ex p)

Pressurization keeps a protective gas (air or inert gas) inside an enclosure at a higher pressure than the surrounding atmosphere. This prevents the external atmosphere from entering. It is used when standard industrial equipment (a PLC rack, drives, analyzers) must operate in a classified area. The Pressurization section later covers its operation in detail.

#### Encapsulation (Ex m)

Parts that could ignite an atmosphere through sparking or heating are embedded in a compound (resin) that prevents the atmosphere from contacting them. Typical examples are solenoid valve coils, proximity sensors, and potted power supplies. Levels ma, mb and mc correspond to Zone 0 (or Da), Zone 1 and Zone 2. Mechanical damage to the compound can invalidate protection.

#### Oil Immersion (Ex o) and Powder Filling (Ex q)

Oil immersion submerges sparking components in oil so the atmosphere cannot contact them. It is used for some transformers and switchgear, and requires monitoring of oil level. Powder filling surrounds components with quartz or glass powder that quenches arcs and limits surface temperature. Both are uncommon in modern PLC-based designs.

#### Zone 2 Concepts (Ex n family, Ex ec, Ex ic)

Zone 2 equipment need only avoid ignition in normal operation, so protection is lighter:

- **Ex ec** (increased safety, non-sparking): the modern designation for non-sparking equipment formerly marked Ex nA. Many PLC modules, power supplies and enclosure shells are certified this way. [Version-dependent: marking and the standard that contains it differ between editions, so check the certificate.]
- **Ex nC**: sparking equipment with protected contacts (enclosed-break, hermetically sealed, non-incendive components).
- **Ex nR**: restricted-breathing enclosure that prevents flammable gas from reaching internal components.
- **Ex ic**: intrinsic safety for Zone 2, with no fault considered.

Certificates for Zone 2 PLCs often carry an "X" suffix with special conditions, such as installation in an enclosure rated IP54 or better, or limits on ambient temperature or transient protection.

#### Dust Protection by Enclosure (Ex t)

Ex t relies on a dust-tight enclosure (IP6X) combined with a limited surface temperature. Levels ta, tb and tc correspond to Zone 20, 21 and 22. The marking states the maximum surface temperature, for example T80 °C, and the equipment must be derated for dust layer accumulation as specified in the installation standard. Cable glands and entries must also be dust-tight.

#### Optical Radiation (Ex op) and Special Protection (Ex s)

Fiber-optic communications and laser-based sensors can ignite atmospheres through absorbed optical power. Protection is by inherently safe radiation (op is), protected radiation (op pr) or interlocked shutdown (op sh). Ex s applies to concepts that do not fit another type but are demonstrated safe by test or analysis, and the certificate defines the conditions.

#### Pressurized and Ventilated Rooms

IEC 60079-13 covers entire rooms (for example analyzer shelters or control rooms) kept at positive pressure or artificially ventilated, so that equipment inside can be less protected than the surrounding zone. Design, purge, air intake location and monitoring are addressed in the standard.

#### Non-Electrical Equipment

Mechanical equipment (pumps, couplings, valve actuators, gearboxes, fans) can also ignite an atmosphere through hot surfaces or friction sparks. ISO 80079-36 sets the basic method and ISO 80079-37 defines the protection types: constructional safety (c), control of ignition source (b) and liquid immersion (k). Pneumatic or hydraulic actuators controlled by a PLC may need assessment under these standards.

### Intrinsic Safety in Depth

#### Energy Limitation Principle

A spark or hot component ignites a mixture only if it delivers more than the minimum ignition energy. For stored energy in reactive elements:

$$E_C = \tfrac{1}{2} C U^2 \qquad E_L = \tfrac{1}{2} L I^2$$

For a linear (resistively limited) source, the maximum power transferable to a load is:

$$P_o = \frac{U_o I_o}{4}$$

**Example (stored energy)**

A 1 µF capacitor charged to 24 V stores $E_C = 0.5\times10^{-6}\times24^2 \approx 0.29$ mJ. That is well above the roughly 0.02 mJ ignition energy of hydrogen, so such a capacitance would not be acceptable in a Group IIC intrinsically safe circuit without limitation. A 50 mH inductor carrying 93 mA stores $E_L = 0.5\times0.05\times0.093^2 \approx 0.22$ mJ. This comparison is illustrative only. Actual IS verification uses certified ignition curves and safety factors from IEC 60079-11, not a simple MIE comparison.

#### IS Loop Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 350" width="100%" role="img" aria-label="Intrinsically Safe Loop with Entity Parameters (svg_diagram)" font-family="sans-serif" font-size="13">
<title>Intrinsically Safe Loop with Entity Parameters (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Intrinsically Safe Loop with Entity Parameters (svg_diagram)</text>
<rect x="10" y="50" width="400" height="230" rx="10" fill="rgba(46,160,67,0.12)" stroke="currentColor" />
<rect x="490" y="50" width="400" height="230" rx="10" fill="rgba(218,54,51,0.12)" stroke="currentColor" stroke-dasharray="8 5" />
<text x="210" y="74" text-anchor="middle" font-weight="bold" fill="currentColor">Non-hazardous area</text>
<text x="690" y="74" text-anchor="middle" font-weight="bold" fill="currentColor">Hazardous area (Zone 1 / Zone 2)</text>
<rect x="30" y="120" width="130" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="158" text-anchor="middle" fill="currentColor">PLC analog</text>
<text x="95" y="178" text-anchor="middle" fill="currentColor">input module</text>
<rect x="245" y="120" width="140" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="315" y="150" text-anchor="middle" fill="currentColor">Barrier / isolator</text>
<text x="315" y="170" text-anchor="middle" fill="currentColor">[Ex ia] associated</text>
<text x="315" y="190" text-anchor="middle" fill="currentColor">apparatus</text>
<text x="315" y="232" text-anchor="middle" fill="currentColor">Uo, Io, Po, Co, Lo</text>
<text x="315" y="256" text-anchor="middle" fill="currentColor">Earth (Zener only)</text>
<rect x="670" y="120" width="190" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="765" y="158" text-anchor="middle" fill="currentColor">Field transmitter</text>
<text x="765" y="178" text-anchor="middle" fill="currentColor">Ex ia IIC T4 Ga</text>
<text x="765" y="232" text-anchor="middle" fill="currentColor">Ui, Ii, Pi, Ci, Li</text>
<line x1="160" y1="165" x2="245" y2="165" stroke="currentColor" stroke-width="2" marker-end="url(#arrB)" />
<line x1="385" y1="165" x2="670" y2="165" stroke="currentColor" stroke-width="2" marker-end="url(#arrB)" />
<text x="540" y="150" text-anchor="middle" fill="currentColor">IS cable (blue): Cc, Lc</text>
<text x="450" y="318" text-anchor="middle" font-weight="bold" fill="currentColor">Uo ≤ Ui, Io ≤ Ii, Po ≤ Pi, Co ≥ Ci + Cc, Lo ≥ Li + Lc</text>
</svg>

**Entity concept:** an IS loop is acceptable when the source (associated apparatus) parameters are within the field device's input limits, and the cable and device reactive elements can be absorbed by the source's allowed capacitance and inductance.

#### Worked Verification Example

An illustrative 28 V Zener barrier feeds a 2-wire transmitter through 200 m of cable. All values are illustrative; use the actual certificates.

| Parameter | Barrier (output) | Field device (input) | Cable | Check |
| --- | --- | --- | --- | --- |
| Voltage | $U_o = 28$ V | $U_i = 30$ V | – | $28 \le 30$ ✓ |
| Current | $I_o = 93$ mA | $I_i = 100$ mA | – | $93 \le 100$ ✓ |
| Power | $P_o = 0.65$ W | $P_i = 0.75$ W | – | $0.65 \le 0.75$ ✓ |
| Capacitance | $C_o = 83$ nF | $C_i = 10$ nF | $C_c = 0.15\ \text{nF/m} \times 200 = 30$ nF | $83 \ge 10 + 30 = 40$ ✓ |
| Inductance | $L_o = 4.2$ mH | $L_i = 0.1$ mH | $L_c = 0.8\ \mu\text{H/m} \times 200 = 0.16$ mH | $4.2 \ge 0.1 + 0.16 = 0.26$ ✓ |

**Output:** all five conditions are satisfied, so the loop is acceptable on these assumed parameters. The gas group (IIC) and temperature class (T4) of the barrier and field device certificates must also be compatible with the area classification.

#### Barriers and Isolators

| Type | Description | Earthing | Notes |
| --- | --- | --- | --- |
| Zener barrier | Passive: fuse, resistor and Zener diodes shunt excess energy | Requires a dedicated high-integrity earth (commonly 1 Ω or less to the equipotential bonding system) | Low cost, no galvanic isolation, earth integrity is critical |
| Galvanic isolator | Active isolation with transformer or optocoupler plus energy limitation | No IS earth required | Supports HART, easier on grounded systems, requires power |
| IS remote I/O | Modular I/O system with IS interfaces for Zone 1/2 mounting | Per manufacturer | Reduces cabling to the PLC, product families include Siemens ET 200iSP, Turck excom, Pepperl+Fuchs remote I/O and R. STAHL IS1 |

#### Simple Apparatus

Passive devices that neither store nor generate more than 1.5 V, 100 mA and 25 mW (switches, thermocouples, RTDs, simple contacts) may be connected to IS circuits without separate certification, provided they meet temperature and installation conditions in IEC 60079-11.

#### IS Wiring and Installation Rules

- IS wiring is commonly identified by light-blue cable sheaths or markings.
- IS terminals are separated from non-IS terminals, typically by 50 mm clearance or a partition.
- Cable capacitance and inductance (or the L/R ratio) are included in the entity calculation.
- Shield earthing should avoid creating multiple earth paths or ground loops, and is typically made at a single point on the safe-area side.
- Associated apparatus must be installed in the non-hazardous area, or in a hazardous area within a suitably protected enclosure.
- Multi-core cables carrying several IS circuits need circuit segregation per the installation standard.
- A documented loop drawing or system certificate is required for each IS loop.

#### Fieldbus and Ethernet

- **FISCO / FNICO** (IEC 60079-27): a simplified fieldbus method that allows certified devices to be mixed on one segment without per-device entity calculation, subject to trunk length and power supply limits.
- **HART** signals ride on 4–20 mA loops through barriers and isolators that explicitly pass HART.
- **PROFIBUS PA** and **FOUNDATION Fieldbus** use IS segments with FISCO.
- **Ethernet-APL / 2-WISE** (IEC TS 60079-47, the 10BASE-T1L physical layer): provides intrinsically safe Ethernet over two wires for field devices up to about 1000 m. Adoption varies by vendor.
- **NAMUR proximity sensors** (EN 60947-5-6) use a roughly 8 V source and typical current thresholds of about 1.2 mA (off) and 2.1 mA (on), with line-fault detection for wire break and short circuit.

#### Zone 0 Considerations

For Group IIC in Zone 0, ia circuits are required, and additional restrictions apply to plastics (electrostatic charging), light alloys (friction ignition risk), and stored energy. IEC 60079-26 covers equipment placed across a Zone 0 boundary.

### Pressurization in Depth

Pressurization lets non-Ex-certified equipment operate inside a protected enclosure in a classified area. It works only when pressure and purge conditions are continuously maintained and monitored.

#### Types

| IEC type (gas) | Area of installation | Interior after purge | NFPA 496 equivalent |
| --- | --- | --- | --- |
| px | Zone 1 | Non-hazardous | Type X (Division 1) |
| py | Zone 1 | Reduced to Zone 2-equivalent | Type Y |
| pz | Zone 2 | Non-hazardous | Type Z (Division 2) |

Current marking uses forms such as Ex pxb, Ex pyb and Ex pzc, where px/py/pz is the pressurization type and b/c indicates the EPL. [Edition-dependent: marking conventions and dust-related provisions vary between editions of IEC 60079-2.]

#### Operating Sequence

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Purging : Enclosure closed and protective gas supplied
    Purging --> Pressurized : Min. pressure reached and purge volume or time completed
    Pressurized --> PowerEnabled : Purge controller releases power contactor
    PowerEnabled --> LowPressure : Pressure or flow below limit
    LowPressure --> PowerEnabled : Pressure recovers (alarm only, if internals suitable)
    LowPressure --> PowerOff : Power trip (px or py with non-Ex internals)
    PowerOff --> Purging : Fault corrected, door closed, re-purge required
    PowerEnabled --> Idle : Normal shutdown
```

#### Requirements and Behavior

- **Minimum overpressure:** IEC 60079-2 specifies a minimum of 50 Pa (0.5 mbar). NFPA 496 specifies 25 Pa (0.1 in. w.c.). Requirements may vary by edition.
- **Purge:** before power is applied, enough volume of protective gas must flow through the enclosure (and associated ducts) to dilute any hazardous gas. The purge time or volume is defined by the pressurization system certificate, commonly in the range of several enclosure volumes. [Value is installation- and certificate-dependent.]
- **Leakage compensation vs continuous flow:** leakage compensation holds pressure by replacing leaks only, while continuous flow keeps a steady throughput, used when internal sources of release or heat exist.
- **Loss of pressure:** for px and py in Zone 1, loss of pressure normally requires automatic disconnection of power to non-Ex internals. For pz in Zone 2, an alarm is typically accepted.
- **Door interlock:** opening the enclosure must trigger loss of pressure behavior or require a gas-free permit.
- **Protective gas source:** the intake must be located in a safe area, and the gas must not contaminate the interior (for example, instrument air quality and dew point).

#### PLC Interaction

The pressurization controller should be a separate certified safety device with its own logic, pressure and flow sensors, and power contactor. The enclosed PLC can read status outputs (pressure OK, purge in progress, alarm, trip) for supervision, but it should not be the device that performs the safety function. Behavior is certificate-dependent.

### North American Protection Methods

| North American method | Abbreviation | Principle | Closest IEC/ATEX analogue |
| --- | --- | --- | --- |
| Explosionproof | XP | Enclosure withstands internal explosion and prevents propagation | Ex d |
| Intrinsically safe | IS | Energy limitation (FM 3610 / UL 913 / ISA-60079-11) | Ex i |
| Nonincendive | NI | Not capable of igniting in normal operation (Class I Div 2) | Ex ec / nA / nC / ic |
| Purged / pressurized | Type X, Y, Z | NFPA 496 | Ex px / py / pz |
| Oil immersion | – | Immersion of arcing parts | Ex o |
| Hermetically sealed | – | Sealed device, no atmosphere ingress | Ex nC (sealed device) |
| Dust-ignitionproof | DIP | Excludes dust, limits surface temperature (Class II) | Ex t |
| Dusttight | – | Excludes dust (Class II Div 2, Class III) | Ex tc |

**Conduit seals:** in Class I Division 1 (and at boundary crossings), conduit seals are required near enclosures containing arcing or high-temperature equipment. NEC 501.15 sets the distance at 450 mm (18 in) from the enclosure, and also requires seals where conduits leave a classified area. Seals prevent the passage of gases and flames through the conduit and limit pressure piling.

**Wiring methods:** Division 1 typically requires threaded rigid metal conduit or specified cables with listed fittings, while Division 2 allows broader methods (including certain cable types with listed fittings). Installation requirements are set by the applicable edition of NEC or CEC.

**Division 2 PLCs:** industrial PLC platforms from many manufacturers are listed for Class I Division 2 Groups A–D, usually with conditions such as installation in a suitable enclosure and use of specific wiring. In this case the installation should meet nonincendive field wiring requirements and the equipment's control drawing.

### Reading Equipment Markings

A typical marking has CE/UKCA marks, the specific explosion protection mark, equipment group and category, protection concept(s), gas/dust group, temperature class or maximum surface temperature, EPL, and certificate number.

| Marking | Interpretation |
| --- | --- |
| II 2G Ex db eb IIC T4 Gb | Group II, Category 2G, flameproof compartment with increased-safety terminal compartment, gas group IIC, T4, EPL Gb (Zone 1) |
| II 3G Ex ec IIC T4 Gc | Category 3G, increased safety (non-sparking), IIC, T4, EPL Gc (Zone 2) |
| II 1G Ex ia IIC T4 Ga | Category 1G, intrinsic safety level ia, IIC, T4, EPL Ga (Zone 0 capable) |
| [Ex ia Ga] IIC | Associated apparatus (barrier) that powers an ia circuit and is installed outside the hazardous area |
| II 2D Ex tb IIIC T80°C Db IP66 | Category 2D, protection by enclosure tb, conductive dust, max. surface 80 °C, EPL Db (Zone 21) |
| Class I, Div 2, Groups A, B, C, D, T4 | North American Division 2 marking, all gas groups, T4 |
| Certificate suffix "X" | Specific conditions of use apply and must be read in the certificate |
| Certificate suffix "U" | Ex component, not a complete certified product |

Also check the permitted ambient temperature range (Ta), which may differ from the standard −20 °C to +40 °C if marked.

### PLC Architectures for Classified Areas

```mermaid
flowchart TD
    A["Start: PLC or I/O location required"] --> B{"Is the location classified?"}
    B -- "No" --> C["Standard industrial PLC panel in non-hazardous area"]
    B -- "Yes" --> D{"Can the PLC and I/O be moved to a safe area?"}
    D -- "Yes" --> E["PLC in safe area with IS barriers or isolators to field devices"]
    D -- "No" --> F{"Zone type and level?"}
    F -- "Zone 2 or Div 2" --> G["Zone 2 / Div 2 rated PLC in suitable enclosure (Ex ec, nC, NI)"]
    F -- "Zone 1 or Div 1" --> H{"Preferred protection"}
    H -- "IS remote I/O" --> I["Ex ib remote I/O in Ex e or Ex d enclosure"]
    H -- "Standard PLC with purge" --> J["PLC in pressurized enclosure Ex p with certified purge controller"]
    H -- "Flameproof" --> K["PLC in Ex d enclosure with certified entries"]
    F -- "Zone 0 or Div 1 Gas" --> L["Locate PLC in safe area; use Ex ia devices only in field"]
    E --> M["Document IS loops and verify entity parameters"]
    G --> N["Verify enclosure IP rating, ambient limits and X conditions"]
    I --> N
    J --> O["Verify purge sequence, interlocks and power trip"]
    K --> P["Verify gland, flame path and thermal limits"]
    L --> M
```

| Architecture | Advantages | Limitations |
| --- | --- | --- |
| PLC in safe area + IS barriers | Standard PLC hardware, easy maintenance, no Ex enclosure work | Long IS cable runs, many barriers, loop-by-loop documentation |
| IS remote I/O in Zone 1/2 | Fewer cables, fieldbus back to the safe area, live-work practices possible for IS circuits | Limited module variety, energy limits on field devices |
| PLC in pressurized enclosure | Allows standard hardware and HMI in classified areas | Needs purge air or inert gas supply, purge controller, higher engineering and maintenance |
| PLC in Ex d enclosure | Robust, long-established | Heavy, limited heat dissipation, difficult access (gas-free permit) |
| Zone 2 / Div 2 PLC | Common and economical for Zone 2 | Not for Zone 1, relies on installation conditions in the certificate |
| Wireless IS devices | Flexible, avoids cabling | Needs antenna and RF-energy assessment, battery and certification review |

#### Typical Field Devices and Their Protection

| Device | Common protection |
| --- | --- |
| Transmitters (pressure, temperature, level, flow) | Ex ia / Ex ib (2-wire) or Ex db |
| Proximity switches (NAMUR) | Ex ia |
| Solenoid valves | Ex mb, Ex ia, Ex db |
| Limit switches and position sensors | Ex db or Ex ia |
| Gas detectors | Ex db, Ex ia |
| Beacons and sirens | Ex db, Ex eb, Ex mb |
| Mobile devices (tablets, handhelds) | Ex ia (Zone 1), Ex ic or Ex ec (Zone 2) |
| HMIs | Ex px purged, Ex db, Zone 2 certified |
| Motors and drives | Ex db, Ex eb, Ex tb for dust |

### Primary and Tertiary Measures Involving Control Systems

#### Gas Detection, Ventilation and Inerting

Gas detection does not replace Ex-rated equipment. It reduces the probability or duration of an explosive atmosphere and can shut down ignition sources automatically. Common practice uses a staged alarm and trip philosophy, for example an alarm near 20 % of the LEL and shutdown near 40 % of the LEL. Setpoints are site-specific and are set by the risk assessment, so these values are typical examples only.

PLC-related considerations:

- Detector failure (loss of signal, out-of-range current) should be annunciated and handled per the site safety philosophy.
- High-integrity shutdown logic is normally implemented in a safety-rated system, not a general-purpose PLC, with design per IEC 61511 or IEC 61508.
- Ventilation failure, fan status, damper position, and differential pressure are interlocks that can change classification or require power isolation.
- Inert gas systems require oxygen monitoring, because an oxygen-depleted atmosphere creates a separate asphyxiation hazard.

#### Dust Explosion Mitigation

| Measure | Principle | Control interface |
| --- | --- | --- |
| Venting | Panels or doors relieve pressure to a safe direction | Usually passive, may include burst sensors |
| Suppression | Detectors trigger rapid injection of extinguishing agent | Dedicated high-speed control unit, response in milliseconds |
| Isolation | Flap valves, rotary valves, chemical barriers block propagation through ducts | Triggered by suppression control unit or detectors |
| Containment | Vessel designed to withstand $P_{max}$ | None |
| Housekeeping and extraction | Controls dust deposits | Interlocks on dust collectors, differential pressure, fan status |

Suppression and isolation actuate within milliseconds. A general-purpose PLC scan cycle is typically too slow and not certified for the function, so a dedicated, certified explosion protection controller is used. The PLC may supervise status and perform process shutdown.

### Practical Examples

#### Example 1: Loop Engineering Checklist

**Example**

For each IS loop, the PLC project documentation should include:

1. Loop identifier and service
2. Area classification (zone, gas group, temperature class)
3. Barrier or isolator model, certificate, and entity parameters
4. Field device model, certificate, and entity parameters
5. Cable type, length, capacitance and inductance per length
6. Verification of the five entity conditions
7. Earthing arrangement (Zener barriers) and shield termination
8. Installation drawing reference and inspection record

#### Example 2: Structured Text for 4–20 mA Monitoring (NAMUR NE43)

The following function block reads a 4–20 mA loop current from an IS-isolated analog input and flags faults using NAMUR NE43 ranges (valid measuring range 3.8–20.5 mA, failure below 3.6 mA or above 21 mA).

```iecst
FUNCTION_BLOCK FB_AI_NE43
VAR_INPUT
    RawMA   : REAL;  (* Loop current in mA *)
    EngLo   : REAL;  (* Engineering value at 4 mA *)
    EngHi   : REAL;  (* Engineering value at 20 mA *)
END_VAR
VAR_OUTPUT
    Value    : REAL;
    Valid    : BOOL;
    FailLow  : BOOL;
    FailHigh : BOOL;
    OutRange : BOOL;
END_VAR

FailLow  := RawMA < 3.6;
FailHigh := RawMA > 21.0;
OutRange := (RawMA < 3.8 AND NOT FailLow) OR (RawMA > 20.5 AND NOT FailHigh);
Valid    := NOT (FailLow OR FailHigh);

IF Valid THEN
    Value := EngLo + (RawMA - 4.0) * (EngHi - EngLo) / 16.0;
END_IF
END_FUNCTION_BLOCK
```

**Output:** for `EngLo = 0`, `EngHi = 100`, and `RawMA = 12.0`, `Value` is 50.0 and `Valid` is TRUE. For `RawMA = 3.2`, `FailLow` is TRUE and `Valid` is FALSE.

#### Example 3: Gas Detection Stage Logic (Supervisory Level)

This illustrates supervisory alarm logic only. The safety function itself should reside in a system designed and verified to the required safety integrity level.

```iecst
FUNCTION_BLOCK FB_GasStages
VAR_INPUT
    PctLEL      : REAL;
    SensorValid : BOOL;
    Ack         : BOOL;
END_VAR
VAR_OUTPUT
    Alarm1 : BOOL;  (* Non-latching low alarm *)
    Alarm2 : BOOL;  (* Latching high alarm *)
    Fault  : BOOL;
END_VAR
VAR
    SP1  : REAL := 20.0;
    SP2  : REAL := 40.0;
    Hyst : REAL := 2.0;
END_VAR

Fault := NOT SensorValid;

IF SensorValid THEN
    IF PctLEL >= SP1 THEN
        Alarm1 := TRUE;
    ELSIF PctLEL < (SP1 - Hyst) THEN
        Alarm1 := FALSE;
    END_IF

    IF PctLEL >= SP2 THEN
        Alarm2 := TRUE;
    END_IF

    IF Ack AND (PctLEL < (SP2 - Hyst)) THEN
        Alarm2 := FALSE;
    END_IF
END_IF
(* Detector-fault action (annunciate, trip, or both) is defined by site philosophy. *)
END_FUNCTION_BLOCK
```

#### Example 4: Design Walk-Through for a Compressor Skid

**Example**

A natural gas compressor skid is located in a Zone 2 area (methane, Group IIA, T1). Ambient range is −20 °C to +50 °C. The skid needs a PLC, a local HMI, pressure and temperature transmitters, and solenoid valves.

| Decision | Option A: PLC in control room | Option B: PLC on skid in Zone 2 |
| --- | --- | --- |
| Location | Safe area control room | Zone 2 skid enclosure |
| Field instruments | Ex ia/ic loops through isolators, or Ex d | Ex ic or Ex ec loops, or Ex d |
| PLC hardware | Standard | Zone 2 certified (Ex ec or Div 2), enclosure IP54 or better, check X conditions |
| HMI | Standard in control room | Zone 2 certified HMI |
| Ambient check | Not required for PLC | Ensure −20 to +50 °C is within the certified Ta range |
| Documentation | IS loops | Equipment certificates, installation conditions |

Both options are acceptable if certificates and installation conditions are met. Option A reduces certification dependence in the field, while Option B reduces long cable runs. The correct choice depends on project constraints.

### Installation, Inspection and Maintenance

#### Installation (IEC 60079-14)

- Select equipment based on zone, gas or dust group, temperature class, ambient range and external influences (corrosion, UV, vibration).
- Use certified cable glands, plugs and adaptors suitable for the cable type and the protection concept.
- Bond all exposed conductive parts, and consider static and stray currents.
- Maintain required IP ratings and thread engagement.
- Install conduit seals, if applicable, in the required locations.
- Protect against lightning and surges per the risk assessment.
- Provide required warning labels and zone markings.

#### Inspection Grades (IEC 60079-17)

| Grade | Scope |
| --- | --- |
| Visual | Inspection without tools or access equipment, finds obvious defects |
| Close | Includes access equipment, finds defects such as loose bolts |
| Detailed | Includes opening enclosures, tools, and test equipment, finds hidden defects |

| Inspection type | Purpose |
| --- | --- |
| Initial | Before commissioning (detailed) |
| Periodic | At defined intervals, set by risk and equipment type |
| Sample | A subset of equipment, supplementing other inspections |
| Continuous supervision | Regular attendance by trained personnel |

Competence: personnel performing design, installation, inspection and repair should hold documented competence (for example the CompEx scheme or equivalent).

#### Repair and Modification

Repairs follow IEC 60079-19. Modification without manufacturer or certification body approval can invalidate certification. Management of change processes should include a hazardous area review.

#### Live Work and Isolation

- IS circuits generally allow live work on field wiring with suitable instruments, subject to site procedures.
- Ex d enclosures normally require isolation and a gas-free permit before opening, except where the certificate allows otherwise.
- Ex p enclosures require following the purge and door-opening procedures of the system.
- Test instruments used in classified areas need appropriate certification.

### Common Pitfalls and Troubleshooting

| Symptom or issue | Likely cause | Corrective action |
| --- | --- | --- |
| IS loop faults after modification | Wrong cable length or type, changed device, exceeded entity parameters | Re-verify entity calculation, update loop documentation |
| Zener barrier readings noisy or unstable | Poor or high-resistance earth | Check IS earth integrity and resistance |
| Ex d enclosure fails inspection | Paint, corrosion or damage on flame path, missing bolts | Clean or replace per manufacturer, never use non-standard fasteners |
| Purge system trips unexpectedly | Low air supply, blocked vent, door seal leak, sensor fault | Inspect supply, pressure sensor, seals and purge controller settings |
| Zone 2 PLC overheating | Enclosure heat limits, ambient above certified Ta | Verify power dissipation and temperature class conditions |
| Condensation or ingress | Poor gland selection, damaged gaskets, unused entry open | Use certified glands and plugs, replace seals |
| Shielding noise in IS loops | Multiple earth points or ground loops | Single-point shield earthing in safe area |
| Non-certified replacement used | Substitution during maintenance | Replace with certified like-for-like, record in the equipment register |
| Gas detector drift or fault | Sensor poisoning, calibration lapse, blocked inlet | Calibrate per IEC 60079-29-2 practice, follow manufacturer schedule |
| Electrostatic hazard | Plastic enclosure, labels, or covers in Group IIC area | Verify against IEC 60079-0 limits and certificate, use dissipative materials or wipe methods per instructions |

**Key Points**

- Explosion protection acts at three levels: avoid the atmosphere, avoid ignition, and limit consequences.
- Area classification (zones, divisions, groups, temperature class) is the basis for all equipment selection, and EPL or ATEX category must match the zone.
- Protection concepts (Ex d, e, i, p, m, o, q, n family, t, op, s) each use a different principle, and many industrial PLC architectures combine several.
- Intrinsic safety is the dominant method for instrumentation and requires entity parameter verification, correct earthing, and loop documentation.
- Pressurization can protect standard PLC hardware in classified areas, but the purge controller should be an independent certified device.
- Certificates, "X" and "U" suffixes, ambient limits and installation conditions are part of the protection and must be followed.
- Gas detection, ventilation interlocks and suppression systems rely on control systems but are normally implemented with dedicated or safety-rated hardware, not general-purpose logic alone.
- Inspection, maintenance and competence are required to keep protection effective over the equipment lifetime.

**Conclusion**

Selecting an explosion protection method for PLC-based systems is a coordinated decision across classification, equipment certification, architecture, and lifecycle practice. Where possible, keep control hardware in safe areas and use intrinsically safe interfaces to the field. Use pressurization, flameproof or Zone 2 certified solutions when equipment must be installed in the hazard. Always verify the specific requirements against current standards, certificates, manufacturer instructions, and local regulation.

**Related Topics**

- Hazardous Area Classification Studies (IEC 60079-10-1 / -10-2, NFPA 497 / 499)
- ATEX Directives and Explosion Protection Document
- IECEx Certification Scheme and Ex Equipment Certification
- Intrinsic Safety Loop Design and Entity Calculations
- FISCO, FNICO and Ethernet-APL in Hazardous Areas
- Pressurization and Purge System Design (IEC 60079-2, NFPA 496)
- Cable Glands, Conduit Seals and Wiring Methods for Classified Areas
- Static Electricity, Bonding and Earthing in Hazardous Areas
- Fire and Gas Detection System Design
- Safety Instrumented Systems and Functional Safety (IEC 61511)
- Dust Explosion Protection: Venting, Suppression and Isolation
- Inspection, Maintenance and Competence for Ex Installations (IEC 60079-17 / -19)