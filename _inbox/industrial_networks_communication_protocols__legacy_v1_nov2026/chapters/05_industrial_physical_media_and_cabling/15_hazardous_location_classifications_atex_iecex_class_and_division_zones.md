## Hazardous Location Classifications: ATEX, IECEx, Class and Division, Zones


### Introduction

A hazardous (classified) location is an area where a flammable gas, vapour, mist, combustible dust, or ignitable fibre may be present in quantities sufficient to produce an explosive or ignitable atmosphere. In such areas, electrical and electronic equipment (including industrial network cables, connectors, switches, media converters, and fieldbus devices) must not become an ignition source. Industrial networks (PROFIBUS PA, FOUNDATION Fieldbus H1, PROFINET, EtherNet/IP, Modbus, HART, Ethernet-APL, 10BASE-T1L) are routinely extended into oil and gas, chemical, pharmaceutical, mining, grain handling, wastewater, and paint and coating facilities where such atmospheres exist.

Three ingredients are needed for an explosion, often drawn as the **fire triangle**: a fuel (gas, vapour, dust), an oxidant (normally the oxygen in air), and an ignition source (an arc, spark, hot surface, or electrostatic discharge). Hazardous-area protection concepts work by removing or controlling one or more of these ingredients. Area classification controls the **likelihood that fuel is present**, and equipment protection controls the **likelihood that equipment becomes an ignition source**.

**Key Points**

- Classification systems describe the **area** (how often, and how long, an explosive atmosphere is present). Protection concepts describe the **equipment** (how it avoids ignition).
- Two major classification philosophies are in use: the **Zone system** (IEC 60079-10-1 and 60079-10-2, adopted in ATEX and IECEx, and also accepted in North America as NEC Article 505 and CEC Section 18) and the **Class and Division system** (NEC Article 500, CEC Annex J).
- ATEX is a **European legal framework** (directives with mandatory conformity assessment). IECEx is a **voluntary international certification scheme**. Class and Division is a **North American installation classification** system, and the associated product certifications are performed by NRTLs such as UL, FM, and CSA.
- Certification of a product for one scheme does not automatically satisfy another. Equipment must be marked, documented, and accepted by the **authority having jurisdiction (AHJ)** for the installation site.
- Details of standards, editions, and national deviations change over time and vary by region. Always verify against the current standard edition, the product certificate, and the site's classification documentation.

---

### Overview of Classification Systems

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img" aria-label="Relationship between hazardous location classification systems and certification schemes">
<title>Hazardous Location Frameworks and Their Roles (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Hazardous Location Frameworks and Their Roles (svg_diagram)</text>

<text x="150" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Area classification</text>
<text x="400" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Equipment standards</text>
<text x="650" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Certification or legal basis</text>

<rect x="30" y="76" width="240" height="52" rx="6" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="150" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Zones 0, 1, 2 (gas)</text>
<text x="150" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Zones 20, 21, 22 (dust)</text>
<rect x="280" y="76" width="240" height="52" rx="6" fill="#d9f2d9" stroke="#2e6b2e" stroke-width="2" />
<text x="400" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IEC 60079 series</text>
<text x="400" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">EN 60079 (harmonised)</text>
<rect x="530" y="76" width="240" height="52" rx="6" fill="#fde9c9" stroke="#8a5a00" stroke-width="2" />
<text x="650" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IECEx (international scheme)</text>
<text x="650" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ATEX (EU legal framework)</text>

<rect x="30" y="152" width="240" height="52" rx="6" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="150" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Class I, II, III</text>
<text x="150" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Division 1, Division 2</text>
<rect x="280" y="152" width="240" height="52" rx="6" fill="#d9f2d9" stroke="#2e6b2e" stroke-width="2" />
<text x="400" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">UL 913, UL 121201, FM 3610</text>
<text x="400" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CSA C22.2 series, ISA 60079</text>
<rect x="530" y="152" width="240" height="52" rx="6" fill="#fde9c9" stroke="#8a5a00" stroke-width="2" />
<text x="650" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">NEC / CEC installation codes</text>
<text x="650" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">NRTL listing (UL, FM, CSA)</text>

<rect x="30" y="228" width="240" height="52" rx="6" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="150" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Class I Zone 0, 1, 2</text>
<text x="150" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Zone 20, 21, 22</text>
<rect x="280" y="228" width="240" height="52" rx="6" fill="#d9f2d9" stroke="#2e6b2e" stroke-width="2" />
<text x="400" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">UL 60079 series</text>
<text x="400" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CSA C22.2 No. 60079 series</text>
<rect x="530" y="228" width="240" height="52" rx="6" fill="#fde9c9" stroke="#8a5a00" stroke-width="2" />
<text x="650" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">NEC Article 505 and 506</text>
<text x="650" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CEC Section 18 (Zone system)</text>
<text x="400" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Schematic summary. Standard numbers and editions vary by jurisdiction, so verify locally.</text>
</svg>

---

### Core Concepts

#### Explosive Atmosphere Parameters

Whether a release of flammable material can actually ignite depends on measurable properties of the material.

| Property | Meaning | Why it matters |
| --- | --- | --- |
| Lower explosive limit (LEL) | Minimum fuel concentration in air that can propagate a flame | Below LEL the mixture is too lean to burn |
| Upper explosive limit (UEL) | Maximum fuel concentration in air that can propagate a flame | Above UEL the mixture is too rich to burn |
| Flash point | Lowest liquid temperature at which enough vapour forms to ignite | Determines whether a liquid can produce an ignitable atmosphere at ambient temperature |
| Autoignition temperature (AIT) | Temperature at which a mixture ignites without an external spark or flame | Sets the maximum allowed equipment surface temperature |
| Minimum ignition energy (MIE) | Smallest spark energy that ignites the most easily ignited mixture | Sets how weak a spark can be and still be dangerous |
| Maximum experimental safe gap (MESG) | Largest gap that stops flame transmission through a joint | Defines gas group for flameproof enclosures |
| Minimum igniting current (MIC) ratio | Ratio of the minimum current to ignite the gas relative to methane | Defines gas group for intrinsic safety |
| Dust layer ignition temperature | Temperature at which a settled dust layer ignites on a hot surface | Dust equipment temperature limit and derating |
| Dust cloud ignition temperature | Temperature at which a dispersed cloud ignites | Dust equipment temperature limit |

The flammable range of a gas is the span between its LEL and UEL. A mixture can also be described by the fuel concentration as a fraction of LEL (the "% LEL" reading of a gas detector):

$$\%\text{LEL}=100\times\frac{C_{gas}}{C_{LEL}}$$

where $C_{gas}$ is the measured volume concentration and $C_{LEL}$ is the volume concentration at the lower explosive limit.

**Example**

```python
def percent_lel(conc_vol_pct, lel_vol_pct):
    return 100.0 * conc_vol_pct / lel_vol_pct

# Typical published LEL/UEL values, rounded (verify with the material safety data)
gases = {
    "Methane":  (5.0, 15.0),
    "Propane":  (2.1, 9.5),
    "Hydrogen": (4.0, 75.0),
    "Ethylene": (2.7, 36.0),
}

measured_pct = 0.5  # 0.5 % by volume of the gas in air
print(f"{'Gas':10s} {'LEL %':>6s} {'UEL %':>6s} {'Reading at 0.5 vol%':>22s}")
for name, (lel, uel) in gases.items():
    print(f"{name:10s} {lel:6.1f} {uel:6.1f} {percent_lel(measured_pct, lel):20.1f} %LEL")
```

**Output**

```plaintext
Gas         LEL %  UEL % Reading at 0.5 vol%
Methane       5.0   15.0                 10.0 %LEL
Propane       2.1    9.5                 23.8 %LEL
Hydrogen      4.0   75.0                 12.5 %LEL
Ethylene      2.7   36.0                 18.5 %LEL
```

The limit values above are rounded published figures that vary by source and by temperature and pressure, so use the site's material safety data.

#### Gas Groups and Temperature Classes

Equipment is marked for the **gas group** it can safely handle and the **maximum surface temperature** it can reach, because different gases are ignited by different energies and at different temperatures.

**Gas and vapour groups (IEC and ATEX Zone system)**

| Group | Representative gas | Ignition characteristics |
| --- | --- | --- |
| I | Methane (firedamp) in mines | Underground mining |
| IIA | Propane, acetone, methane (surface industry) | Least easily ignited of Group II, least stringent |
| IIB | Ethylene | Intermediate |
| IIC | Hydrogen, acetylene | Most easily ignited, most stringent |

Equipment certified for a higher letter can be used with the lower letters, so IIC equipment is suitable for IIB and IIA gases (the reverse is not allowed).

**Gas groups (North American Class and Division, Class I)**

| Group | Representative gas | Approximate IEC equivalent |
| --- | --- | --- |
| A | Acetylene | IIC |
| B | Hydrogen | IIC |
| C | Ethylene | IIB |
| D | Propane, gasoline, methane | IIA |

**Temperature classes**

| Temperature class (IEC and North American "T" rating) | Maximum surface temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

North American markings add intermediate sub-classes (such as T2A, T2B, T3A, and others), which the IEC system does not use. The equipment's maximum surface temperature must be **below the autoignition temperature of the gas** present, normally with the margin required by the standard. For example, a T4 device (135 °C) is suitable for any gas whose autoignition temperature is higher than that, subject to the standard's rules, and is not suitable for carbon disulfide (autoignition temperature of about 90 °C, a typical T6-only case).

**Example**

```python
def suitable_temperature_class(ait_c, classes=None):
    """Return the temperature classes whose max surface temperature is below the gas AIT.
    Real designs apply the margins and rules in IEC 60079-0 and the product certificate."""
    if classes is None:
        classes = {"T1": 450, "T2": 300, "T3": 200, "T4": 135, "T5": 100, "T6": 85}
    return [name for name, tmax in classes.items() if tmax < ait_c]

# Illustrative autoignition temperatures in degrees C (verify with safety data)
gases = {"Hydrogen": 560, "Propane": 470, "Acetone": 465, "Diethyl ether": 160, "Carbon disulfide": 90}

for name, ait in gases.items():
    ok = suitable_temperature_class(ait)
    print(f"{name:17s} AIT {ait:4d} C -> allowed classes: {', '.join(ok) if ok else 'none'}")
```

**Output**

```plaintext
Hydrogen          AIT  560 C -> allowed classes: T1, T2, T3, T4, T5, T6
Propane           AIT  470 C -> allowed classes: T1, T2, T3, T4, T5, T6
Acetone           AIT  465 C -> allowed classes: T1, T2, T3, T4, T5, T6
Diethyl ether     AIT  160 C -> allowed classes: T4, T5, T6
Carbon disulfide  AIT   90 C -> allowed classes: T6
```

The AIT values are illustrative, and the code is a simplified screen that does not replace the margin rules in the applicable standard.

#### Ignition Sources Relevant to Networks

| Ignition source | Network-related example |
| --- | --- |
| Electrical sparks and arcs | Opening a live connector, a loose terminal, a short circuit |
| Hot surfaces | A switch or power supply running above the temperature class |
| Electrostatic discharge | Charge on plastic enclosures or insulated cable jackets |
| Stray currents and equipotential differences | Ground loops, cable shield currents between areas |
| Lightning and induced surges | Long outdoor cable runs |
| Optical radiation | High-power laser or LED light from fibre ends (IEC 60079-28) |
| Mechanical sparks | Impact or friction of metal housings |

Fibre optic links are **not electrically conductive**, which makes them attractive in hazardous areas, but high optical power can still ignite certain atmospheres under defined conditions, and it is evaluated under IEC 60079-28 (optical radiation) and the intrinsic-safety-like "protected by inherently safe optical radiation" concept.

---

### Zone System (IEC, ATEX, and NEC Article 505)

#### Zone Definitions

The Zone system classifies an area by **how frequently and for how long** an explosive atmosphere is expected to be present during normal operation.

**Gas and vapour zones**

| Zone | Definition | Typical presence |
| --- | --- | --- |
| 0 | Explosive atmosphere present continuously, for long periods, or frequently | Interior of a tank headspace, interior of a vessel |
| 1 | Explosive atmosphere likely to occur occasionally in normal operation | Near vents, filling points, around pump seals |
| 2 | Explosive atmosphere not likely in normal operation, and if it occurs, it persists for a short time only | Surrounding areas, enclosed areas with good ventilation |

**Dust zones**

| Zone | Definition | Typical presence |
| --- | --- | --- |
| 20 | Combustible dust cloud present continuously, for long periods, or frequently | Interior of mills, silos, dust collectors |
| 21 | Combustible dust cloud likely to occur occasionally in normal operation | Near filling and discharge points |
| 22 | Combustible dust cloud not likely in normal operation, and short-lived if it occurs | Surroundings, areas with layers that can be disturbed |

Many standards and guidance documents give indicative durations to help assessors (for example, more than 1 000 hours per year for Zone 0, between 10 and 1 000 hours per year for Zone 1, and less than 10 hours per year for Zone 2). These figures are **informative guidance** and not strict limits, and the zone assigned by the responsible person depends on the full hazard assessment.

#### Area Classification Process

IEC 60079-10-1 (gas) and IEC 60079-10-2 (dust) describe the method:

1. Identify the **flammable substances** and their properties (flash point, LEL, gas group, AIT).
2. Identify the **sources of release** (continuous, primary, secondary grades of release).
3. Assess **ventilation** (degree, availability) because dilution reduces the extent and persistence of the cloud.
4. Determine the **zone type and extent** around each source.
5. Document the result in a **hazardous area classification drawing and dossier**, and review it whenever the process, materials, or layout change.

The relationship between release grade, ventilation, and the resulting zone is summarised in the table below for gas.

| Grade of release | Good ventilation, high availability | Fair ventilation | Poor ventilation |
| --- | --- | --- | --- |
| Continuous | Zone 0 (NE) or Zone 2 | Zone 0 + Zone 2 | Zone 0 |
| Primary | Zone 1 (NE) or Zone 2 | Zone 1 + Zone 2 | Zone 1 or Zone 0 |
| Secondary | Zone 2 (NE) | Zone 2 | Zone 1 and even Zone 0 |

"NE" means a negligible extent, where the classified zone is so small it can be ignored. The table is a simplified reading of the guidance, so use the standard's own method for real classification.

#### Zones 0, 1, 2 Extent Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img" aria-label="Schematic of Zone 0, Zone 1 and Zone 2 around a flammable liquid storage tank vent">
<title>Zone Layout Around a Vented Tank (svg_diagram)</title>
<rect x="0" y="0" width="760" height="320" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Zone Layout Around a Vented Tank (svg_diagram)</text>

<ellipse cx="380" cy="210" rx="300" ry="90" fill="#fff7d6" stroke="#8a5a00" stroke-width="2" />

<ellipse cx="380" cy="205" rx="200" ry="65" fill="#ffe0b3" stroke="#b36b00" stroke-width="2" />

<rect x="300" y="160" width="160" height="100" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />

<rect x="312" y="172" width="136" height="50" fill="#ffb3b3" stroke="#8a1f1f" stroke-width="2" />
<text x="380" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Zone 0 (vapour space)</text>

<line x1="380" y1="160" x2="380" y2="110" stroke="#1f4e79" stroke-width="4" />
<text x="380" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vent outlet</text>

<text x="380" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Liquid</text>
<text x="590" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Zone 1 (near vent and fittings)</text>
<text x="640" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Zone 2 (surrounding area)</text>
<text x="380" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">Schematic only, not to scale. Real extents come from the area classification study.</text>
</svg>

---

### Class and Division System (NEC Article 500, CEC Annex J)

#### Classes (Type of Hazardous Material)

| Class | Hazardous material | Examples |
| --- | --- | --- |
| Class I | Flammable gases or vapours | Petroleum refineries, gas plants, paint spraying |
| Class II | Combustible dusts | Grain elevators, coal handling, metal powders, flour mills |
| Class III | Ignitable fibres or flyings (not likely to be in suspension) | Textile mills, wood-working, cotton gins |

#### Divisions (Likelihood of Presence)

| Division | Definition |
| --- | --- |
| Division 1 | The hazard exists under **normal operating conditions**, or frequently because of repair, maintenance, or leakage, or a failure could cause equipment to fail and become an ignition source at the same time |
| Division 2 | The hazard is **handled, processed, or used only in closed containers or systems**, and would be present only in **abnormal conditions** (accidental rupture or failure), or is normally prevented by positive ventilation |

Class II gas groups apply to dusts as well.

| Class II group | Material |
| --- | --- |
| E | Combustible metal dusts (aluminium, magnesium and alloys) |
| F | Carbonaceous dusts (coal, carbon black, coke) |
| G | Other combustible dusts (flour, grain, wood, plastic, chemicals) |

#### Mapping Between Systems (Approximate)

The Division system is **less granular** than the Zone system. Division 1 roughly covers Zones 0 and 1, and Division 2 roughly corresponds to Zone 2. This is an approximation. The two systems are **not strictly equivalent** and the mapping is not reversible.

| Class and Division | Approximate Zone equivalent |
| --- | --- |
| Class I, Division 1 | Zone 0 and Zone 1 |
| Class I, Division 2 | Zone 2 |
| Class II, Division 1 | Zone 20 and Zone 21 |
| Class II, Division 2 | Zone 22 |
| Class III, Division 1 | Zone 21 and Zone 22 (approximate) |
| Class III, Division 2 | Zone 22 (approximate) |

**Practical differences**

- Under the Division system, a single area is often classified more broadly (Division 1 around a whole pump skid), which means more equipment needs the stricter protection. The Zone system permits a more precise and sometimes more economical approach, which is one reason many new North American projects use Zones.
- Protection methods for Division 1 and Division 2 differ from the IEC concepts. A Division 2 area allows **non-incendive** wiring and equipment, which has no direct IEC counterpart with the same name.
- North American product listings may be to the Division standard, the Zone standard, or both. Check the label, because the markings differ.

#### Class and Division Marking Example

A typical North American product label may read:

```plaintext
Class I, Division 2, Groups A, B, C, D, T4
Class II, Division 2, Groups F, G
Class III
-40 C <= Ta <= +70 C
```

Interpretation: suitable for Class I gas groups A to D in Division 2, Class II dust groups F and G in Division 2, Class III fibres, at ambient temperatures from -40 °C to +70 °C, with a maximum surface temperature in the T4 class (135 °C).

---

### ATEX (European Union)

#### Legal Framework

ATEX stands for "ATmosphères EXplosibles". It consists of two EU directives.

| Directive | Common name | Addresses | Applies to |
| --- | --- | --- | --- |
| 2014/34/EU | ATEX Equipment Directive | Equipment and protective systems intended for use in potentially explosive atmospheres | Manufacturers, importers, distributors |
| 1999/92/EC | ATEX Workplace Directive (also written "ATEX 137") | Minimum safety requirements for workers in explosive atmospheres | Employers and site operators |

The Equipment Directive requires **conformity assessment** and **CE marking** for covered equipment, and the Workplace Directive requires the **explosion protection document (EPD)** for each workplace. In practice, the manufacturer meets the Equipment Directive and the operator meets the Workplace Directive, so each side has its own responsibilities. [Inference: after the UK left the EU, Great Britain uses the separate UKCA regime (UK Explosive Atmospheres Regulations), and the rules there may differ. Verify for the specific jurisdiction.]

#### Equipment Groups and Categories

| Group | Category | Protection level | Suitable zones (gas) | Suitable zones (dust) |
| --- | --- | --- | --- | --- |
| I (mining) | M1 | Very high, equipment stays functional with explosive atmosphere present | Underground mining | Underground mining |
| I (mining) | M2 | High, de-energised in an explosive atmosphere | Underground mining | Underground mining |
| II (surface) | 1 | Very high | Zone 0 | Zone 20 |
| II (surface) | 2 | High | Zone 1 (and Zone 2) | Zone 21 (and Zone 22) |
| II (surface) | 3 | Normal | Zone 2 | Zone 22 |

The atmosphere letter follows the category: **G** for gas, vapour, or mist, and **D** for dust.

#### ATEX Marking

An ATEX-marked product carries the CE mark, the identification number of a notified body (when one is involved), the Ex hexagon symbol, the group and category, and the atmosphere letter. The harmonised marking usually continues with the protection-concept and gas-group details.

**Example marking**

```plaintext
CE 0123  <Ex>  II 2 G  Ex db IIC T6 Gb
          II 2 D  Ex tb IIIC T85 C Db
```

**Reading the marking**

| Element | Meaning |
| --- | --- |
| CE 0123 | CE mark and notified body number (example) |
| (Ex) | Specific explosion-protection symbol (hexagon) |
| II | Equipment group II, surface industry |
| 2 | Category 2, suitable for Zone 1 (and Zone 2 gas), Zone 21 (and Zone 22 dust) |
| G | Gas, vapour, or mist atmosphere |
| Ex db | Flameproof protection concept (see protection concepts) |
| IIC | Gas group IIC |
| T6 | Maximum surface temperature 85 °C |
| Gb | Equipment protection level Gb (high protection, for Zone 1) |
| D | Dust atmosphere |
| Ex tb | Protection by enclosure (dust) |
| IIIC | Dust group IIIC (conductive dust) |
| T85 C | Maximum surface temperature 85 °C |
| Db | Equipment protection level Db |

#### Certification Routes

| Route | Description |
| --- | --- |
| EU-Type Examination by a notified body | Mandatory for Category 1 and 2 equipment with electrical ignition sources, results in an EU-Type Examination Certificate (marked, for example, "BVS 21 ATEX E 123 X") |
| Internal production control | Manufacturer self-declares for Category 3 and for certain non-electrical equipment, supported by a technical file |
| Quality assurance (production or product) | Notified body audits the manufacturer's production quality system |

Certificate numbers ending in **X** denote **special conditions for safe use**, and these conditions in the certificate must be observed during installation. A **U** suffix denotes an unfinished component certificate, which is not a complete product.

#### Dust Groups (IEC and ATEX)

| Group | Dust type |
| --- | --- |
| IIIA | Combustible flyings |
| IIIB | Non-conductive dust |
| IIIC | Conductive dust |

---

### IECEx (International)

#### Purpose and Structure

IECEx is the **IEC System for Certification to Standards Relating to Equipment for Use in Explosive Atmospheres**. It is a voluntary, international scheme designed to facilitate trade by providing a single set of certified conformity documents accepted across participating countries. It is built on the IEC 60079 series of standards.

| IECEx element | Purpose |
| --- | --- |
| IECEx Certificate of Conformity (CoC) | Product certification, issued by an IECEx Certification Body (ExCB) after testing by an ExTL |
| Test Report (ExTR) and Quality Assessment Report (QAR) | Supporting evidence for the certificate |
| IECEx Scheme for Service Facilities | Certification of repair and overhaul operations |
| IECEx Certified Persons Scheme | Competence certification of personnel (for example, installers and inspectors) |
| Online certificate database | Public verification of every certificate |

An IECEx certificate number has a form such as "IECEx BVS 21.0001X". The same "X" and "U" conventions apply.

#### Equipment Protection Levels (EPL)

EPL expresses the protection level independently of zone, which gives a clear path from the zone to the equipment.

| EPL | Used in | Protection level | Suitable zone |
| --- | --- | --- | --- |
| Ma | Mines | Very high | Mines with firedamp |
| Mb | Mines | High | Mines with firedamp |
| Ga | Gas | Very high | Zone 0, 1, 2 |
| Gb | Gas | High | Zone 1, 2 |
| Gc | Gas | Enhanced | Zone 2 |
| Da | Dust | Very high | Zone 20, 21, 22 |
| Db | Dust | High | Zone 21, 22 |
| Dc | Dust | Enhanced | Zone 22 |

EPLs map to ATEX categories (Ga with Category 1G, Gb with 2G, Gc with 3G, and similarly for dust) as a general correspondence, which is why the marking carries the EPL.

#### ATEX and IECEx Together

Many products carry both an ATEX certificate and an IECEx certificate. IECEx certification does not replace the ATEX notified body assessment within the EU, but the IECEx test reports can often be used as a basis to reduce duplicate testing. [Inference: the exact recognition rules between the two schemes evolve, so confirm the current arrangements with the certification body.]

---

### Protection Concepts

A protection concept is the engineering method that prevents equipment from igniting the atmosphere. IEC 60079 assigns each concept a letter code and a standard part.

#### Concept Summary

| Concept | Code | Standard (IEC 60079 part) | Principle | Typical zone (gas) |
| --- | --- | --- | --- | --- |
| Flameproof enclosure | Ex d (db, da) | -1 | Enclosure withstands internal explosion and prevents flame transmission through gaps | 1 (and 2) |
| Increased safety | Ex e (eb, ec) | -7 | Prevents arcs, sparks, and excessive temperatures through enhanced construction | 1 or 2 |
| Intrinsic safety | Ex i (ia, ib, ic) | -11 | Limits electrical energy so sparks and heat cannot ignite | 0 (ia), 1 (ib), 2 (ic) |
| Pressurisation | Ex p (px, py, pz) | -2 | Enclosure kept at positive pressure of clean air or inert gas | 1 or 2 |
| Oil immersion | Ex o | -6 | Ignition sources immersed in oil | 1 |
| Powder filling | Ex q | -5 | Ignition sources surrounded by quartz sand | 1 |
| Encapsulation | Ex m (ma, mb, mc) | -18 | Sources embedded in compound | 0, 1, 2 |
| Non-sparking | Ex n (nA) | -15 (older), now Ex ec | Normal operation produces no ignition | 2 |
| Dust protection by enclosure | Ex t (ta, tb, tc) | -31 | Dust-tight enclosure with surface temperature limit | 20, 21, 22 |
| Optical radiation | Ex op (is, pr, sh) | -28 | Limits or controls optical power | Per EPL |
| Type of protection "Ex ec" | Ex ec | -7 | Increased safety for Zone 2 style equipment (replaces Ex nA) | 2 |

The older code "Ex n" for Zone 2 equipment has been folded into the "e" family (Ex ec) and related codes in newer editions. Equipment certified under earlier editions may still show the older codes.

#### Intrinsic Safety in Detail

Intrinsic safety is the protection concept most relevant to **low-power instrumentation and fieldbus networks**, because it allows live work, live maintenance, and use in Zone 0.

Intrinsic safety limits **energy** to a level below what is needed to ignite the surrounding atmosphere under normal and specified fault conditions. A system has three parts.

```mermaid
flowchart LR
    A["Safe area: power supply, controller"] --> B["Associated apparatus: barrier or isolator with entity limits"]
    B --> C["Field cable: capacitance and inductance"]
    C --> D["Intrinsically safe field device in hazardous area"]
    B -. "Voltage, current, power limits" .-> D
```

**Entity concept parameters**

| Parameter | Associated apparatus (barrier) | Field device and cable |
| --- | --- | --- |
| Maximum voltage | $U_o$ (output) | $U_i$ (input) |
| Maximum current | $I_o$ | $I_i$ |
| Maximum power | $P_o$ | $P_i$ |
| Maximum capacitance | $C_o$ (allowed external) | $C_i$ (internal) plus cable $C_c$ |
| Maximum inductance | $L_o$ (allowed external) | $L_i$ (internal) plus cable $L_c$ |

The system is acceptable when the barrier's output limits do not exceed the field device's input limits, and the barrier's allowed external capacitance and inductance cover everything on the hazardous side:

$$U_o\le U_i,\qquad I_o\le I_i,\qquad P_o\le P_i$$



$$C_o\ge C_i+C_c,\qquad L_o\ge L_i+L_c$$

where $C_c=c\,\ell$ and $L_c=l\,\ell$ for a cable of length $\ell$ with per-metre capacitance $c$ and inductance $l$.

**Example**

```python
def entity_check(barrier, device, cable_len_m, c_per_m_nf, l_per_m_uh):
    """barrier: dict with Uo (V), Io (mA), Po (mW), Co (nF), Lo (uH)
       device : dict with Ui (V), Ii (mA), Pi (mW), Ci (nF), Li (uH)"""
    c_cable = c_per_m_nf * cable_len_m
    l_cable = l_per_m_uh * cable_len_m
    c_total = device["Ci"] + c_cable
    l_total = device["Li"] + l_cable
    checks = {
        "Uo <= Ui": barrier["Uo"] <= device["Ui"],
        "Io <= Ii": barrier["Io"] <= device["Ii"],
        "Po <= Pi": barrier["Po"] <= device["Pi"],
        "Co >= Ci + Cc": barrier["Co"] >= c_total,
        "Lo >= Li + Lc": barrier["Lo"] >= l_total,
    }
    return checks, c_total, l_total

barrier = {"Uo": 28.0, "Io": 93.0, "Po": 650.0, "Co": 83.0, "Lo": 2000.0}   # illustrative
device  = {"Ui": 30.0, "Ii": 100.0, "Pi": 750.0, "Ci": 5.0, "Li": 20.0}      # illustrative

for length in (200, 500, 1000):
    checks, c_tot, l_tot = entity_check(barrier, device, length, 0.2, 1.0)
    status = "PASS" if all(checks.values()) else "FAIL"
    failed = [k for k, v in checks.items() if not v]
    print(f"Cable {length:4d} m: Ctotal {c_tot:6.1f} nF, Ltotal {l_tot:7.1f} uH -> {status} {failed if failed else ''}")
```

**Output**

```plaintext
Cable  200 m: Ctotal   45.0 nF, Ltotal   220.0 uH -> PASS 
Cable  500 m: Ctotal  105.0 nF, Ltotal   520.0 uH -> FAIL ['Co >= Ci + Cc']
Cable 1000 m: Ctotal  205.0 nF, Ltotal  1020.0 uH -> FAIL ['Co >= Ci + Cc']
```

All parameter values are illustrative. A real system calculation uses the certified entity parameters from the barrier and device certificates, the cable manufacturer's data, and the applicable standard's safety factors.

**Intrinsic safety levels**

| Level | Fault tolerance | Gas zone |
| --- | --- | --- |
| ia | Safe with up to two independent faults | Zone 0 (and 1, 2) |
| ib | Safe with one fault | Zone 1 (and 2) |
| ic | Safe in normal operation | Zone 2 |

**Fieldbus-oriented intrinsic safety concepts**

| Concept | Description |
| --- | --- |
| FISCO (Fieldbus Intrinsically Safe Concept) | Simplified model for Group IIC and IIB fieldbuses (PROFIBUS PA, FOUNDATION Fieldbus H1) with fixed cable parameter limits, which avoids calculating entity values for each device |
| FNICO (Fieldbus Non-Incendive Concept) | The analogous model for non-incendive (Division 2, Zone 2) fieldbuses |
| High-power trunk concept | Protection by Ex e or other methods on the trunk with intrinsically safe spurs, which allows higher power on long trunks |
| Ethernet-APL | Advanced Physical Layer for 10BASE-T1L with intrinsic-safety capability for Zone 0, 1, and Division 1 and 2 areas, defined through IEC 60079-47 (2-WISE) and related port profiles [Unverified: confirm the current standard edition and port-profile names with the Ethernet-APL specification] |

#### Cable and Connector Considerations

| Item | Requirement or practice |
| --- | --- |
| Intrinsically safe cable colour | Light blue sheath is the common convention for Ex i circuits (a recommendation in IEC 60079-14, and a requirement in some jurisdictions) |
| Separation | Ex i and non-Ex i circuits are physically separated, or the Ex i cable has the insulation and screening needed to maintain safe separation |
| Cable capacitance and inductance | Included in the entity calculation |
| Cable entry devices (glands) | Must be certified for the protection concept of the enclosure (Ex d, Ex e, or Ex t) and suitable for the cable type |
| Unused entries | Closed with certified blanking elements |
| Connectors | Certified for the area, or used only in the safe area, or used as part of a certified Ex e or Ex i assembly |
| Thread and sealing | Correct thread type (metric, NPT) and sealing as in the certificate |
| Shield grounding | Follows the IS system documentation, with attention to equipotential bonding and avoiding ground loops |
| Fibre optics | Non-conductive but subject to optical power limits (IEC 60079-28) |

---

### Equipment Selection Logic

Choose equipment by working from the **classification** to the **marking**.

```mermaid
flowchart TD
    A["Area classification result"] --> B{"Which system?"}
    B -- "Zone (gas)" --> C["Zone 0, 1 or 2"]
    B -- "Zone (dust)" --> D["Zone 20, 21 or 22"]
    B -- "Class and Division" --> E["Class, Group, Division"]
    C --> F["Required EPL: Ga, Gb or Gc"]
    D --> G["Required EPL: Da, Db or Dc"]
    E --> H["Division 1 or 2 listing, or Zone listing"]
    F --> I["Check gas group IIA, IIB, IIC"]
    G --> J["Check dust group IIIA, IIIB, IIIC"]
    H --> K["Check Groups A to D or E to G"]
    I --> L["Check temperature class against AIT"]
    J --> M["Check maximum surface temperature against dust ignition"]
    K --> L
    L --> N["Check ambient range, IP, and special conditions"]
    M --> N
    N --> O["Verify certificate, marking, and AHJ acceptance"]
```

**Selection checklist**

- **Area:** zone or division, gas or dust group, temperature class, and ambient temperature range.
- **Marking:** the equipment marking must **cover** all of these (gas group at least as demanding as the site, temperature class at least as safe as needed, EPL at least as high as the zone requires).
- **Certificate:** read the certificate and its **special conditions for safe use** (the "X" marking), and check the certificate number against the issuing body's database.
- **Enclosure rating:** the IP rating (for example IP66) required for the dust or weather environment, because Ex ratings do not imply a specific IP level.
- **Installation standard:** IEC 60079-14 (electrical installations), NEC Articles 500 to 506, CEC Section 18, or the national equivalent.
- **Competence:** installation, inspection, and maintenance performed by trained and, where required, certified persons (IEC 60079-17 for inspection and maintenance, and IEC 60079-19 for repair).
- **Documentation:** classification drawings, equipment register, and the explosion protection document for ATEX workplaces.

---

### Dust Hazards

Dust areas are classified separately because the ignition mechanism differs from gas.

| Aspect | Gas | Dust |
| --- | --- | --- |
| Hazard form | Homogeneous mixture | Cloud and also settled layers |
| Primary hazards | Explosion | Explosion and smouldering layer fires |
| Surface temperature | Compared to the gas autoignition temperature | Compared to both cloud ignition temperature (with a safety factor) and layer ignition temperature (with a derating for thickness) |
| Housekeeping | Less significant | Critical, because layer thickness changes the permitted temperature |

A common rule from the dust standards limits the maximum surface temperature to the lower of two values:

$$T_{max}\le\min\left(\tfrac{2}{3}\,T_{cloud},\ T_{layer}-75\ \text{K}\right)$$

where $T_{cloud}$ is the minimum cloud ignition temperature and $T_{layer}$ is the minimum layer ignition temperature (for a 5 mm layer), both in °C. For layers thicker than 5 mm, the standard prescribes a further reduction. Equipment marked with a temperature value (for example "T85 °C") is compared directly with this limit.

**Example**

```python
def dust_tmax(t_cloud_c, t_layer_5mm_c):
    """Simplified IEC 60079-14 style limit for equipment surface temperature (deg C).
    Real use must apply the layer-thickness derating and the margins in the standard."""
    return min((2.0 / 3.0) * t_cloud_c, t_layer_5mm_c - 75.0)

dusts = {
    "Wheat flour (example)": (410, 320),
    "Coal dust (example)":   (550, 180),
    "Sawdust (example)":     (430, 220),
}
for name, (tc, tl) in dusts.items():
    print(f"{name:24s} cloud {tc:3d} C, layer {tl:3d} C -> max surface {dust_tmax(tc, tl):6.1f} C")
```

**Output**

```plaintext
Wheat flour (example)    cloud 410 C, layer 320 C -> max surface  245.0 C
Coal dust (example)      cloud 550 C, layer 180 C -> max surface  105.0 C
Sawdust (example)        cloud 430 C, layer 220 C -> max surface  145.0 C
```

The ignition temperatures are illustrative and not authoritative, so use measured values for the actual dust.

**Network implications**

- Choose enclosures with a high dust ingress rating (IP6X).
- Account for dust layers insulating the housing, which reduces heat dissipation.
- Prefer low-power or fanless devices, and avoid ventilated enclosures in dust areas.
- Keep housekeeping routines in place, because they are part of the safety case.

---

### Comparison of the Systems

| Aspect | ATEX | IECEx | Class and Division (NEC/CEC) | Zones in North America |
| --- | --- | --- | --- | --- |
| Nature | EU legal directives | Voluntary international scheme | Installation codes and NRTL listings | Installation codes with IEC-based product standards |
| Jurisdiction | EU and EEA (and recognising markets) | Participating countries worldwide | USA and Canada | USA and Canada |
| Granularity of area | Zones 0, 1, 2, 20, 21, 22 | Zones 0, 1, 2, 20, 21, 22 | Division 1 and 2 | Zones 0, 1, 2, 20, 21, 22 |
| Marking style | CE, Ex hexagon, group, category, atmosphere | Ex, protection, group, temperature, EPL | Class, Division, Group, temperature code | Class, Zone, AEx or Ex, protection, group, temperature |
| Material grouping (gas) | I, IIA, IIB, IIC | I, IIA, IIB, IIC | A, B, C, D | IIA, IIB, IIC |
| Authority | Notified bodies | ExCBs and ExTLs | NRTLs (UL, FM, CSA), AHJ | NRTLs, AHJ |
| Key installation standard | EN 60079-14 | IEC 60079-14 | NEC Articles 500 to 504, CEC Annex J | NEC Articles 505 and 506, CEC Section 18, ANSI/ISA 60079-14 |
| Equipment must show | Certificate and CE mark | IECEx certificate (voluntary), often accepted by national authorities | NRTL listing mark | NRTL listing mark |

North American marking carries "AEx" for Zone-based products certified to the US Zone standards, and "Ex" for the Canadian equivalent.

---

### Installation, Inspection, and Maintenance Practices

#### Installation Principles

| Topic | Practice |
| --- | --- |
| Documentation | Hazardous area classification drawing, equipment schedule, and the loop diagrams or control drawings for Ex i circuits |
| Cable selection | Cable type suitable for the area and temperature, with sheath resistant to the process chemicals (see environmental ratings) |
| Cable entries | Certified glands installed with the correct thread, sealing, and torque, and matched to the cable construction (armoured or unarmoured) |
| Sealing and barriers | Conduit seals in the Class and Division system, and sealing elements in the Zone system, to prevent passage of gas through the conduit or cable |
| Bonding and earthing | Equipotential bonding across the installation, and a documented earthing scheme for Ex i systems |
| Segregation | Ex i circuits kept separate from non-Ex i circuits and from power circuits |
| Spare entries | Plugged with certified plugs |
| Thread engagement | Full thread engagement on flameproof joints, and no paint or damage on flame paths |
| Labelling | Equipment tags, circuit identification, and warning labels as required |

#### Inspection Grades (IEC 60079-17)

| Inspection type | Scope | Typical timing |
| --- | --- | --- |
| Initial | Detailed inspection of new installation, checks all items | Before commissioning |
| Periodic | Visual or close inspection at planned intervals | Planned interval set by risk assessment |
| Sample | Subset inspection to confirm general condition | Between periodic inspections |
| Continuous supervision | Regular presence of trained personnel who monitor the installation | Ongoing |

Inspection grades are **visual**, **close**, and **detailed**, increasing in depth.

#### Working in or Near Hazardous Areas

- **Do not open** a live flameproof or increased-safety enclosure in an area where the atmosphere may be present, unless a gas-free certificate or hot-work permit allows it.
- **Intrinsically safe** circuits can be worked live under the conditions in the certificate, but only with approved test instruments (certified intrinsically safe meters and testers).
- **Use certified tools and instruments.** A standard laptop, cable tester, or fibre inspection scope is generally **not** allowed in a classified area unless it is certified or the area is declared gas-free under a permit to work.
- **Control static electricity.** Use anti-static clothing and avoid charging plastic enclosures when the standard flags a risk (for example, rubbing a plastic housing in Group IIC).
- **Keep the documentation current.** Any modification of the equipment or the process that changes release sources requires reassessment of the classification.

---

### Industrial Network Applications

| Network or technology | Hazardous-area approach |
| --- | --- |
| PROFIBUS PA and FOUNDATION Fieldbus H1 | Intrinsic safety with FISCO or FNICO, or high-power trunk with Ex e and IS spurs |
| HART and 4–20 mA loops | Intrinsic safety through barriers or galvanic isolators, or Ex d and Ex e field devices |
| Ethernet-APL (10BASE-T1L) | Intrinsically safe two-wire Ethernet with port profiles for Zone 0, 1, and 2, and Division 1 and 2 |
| Remote I/O | Zone 1 or Zone 2 remote I/O stations that connect Ex i field circuits, with a conventional Ethernet or fieldbus backbone to the safe area |
| Industrial Ethernet switches | Zone 2 (Ex ec, Category 3G) or Class I Division 2 switches are widely available. For Zone 1, Ex d or Ex e enclosures, or pressurised cabinets, are needed |
| Wireless (Wi-Fi, WirelessHART, ISA100) | Certified wireless access points and field devices with radiated power limits (IEC 60079-0 and IEC 60079-28 where optical) |
| Fibre optic backbone | Non-conductive link, with attention to optical power limits and to certified media converters at the boundary |
| Cameras and HMIs | Ex d housings, pressurised enclosures, or Ex e, and certified touchscreens or IS terminals |
| Power over Ethernet | Not generally allowed in hazardous areas unless the entire PoE system and PD are certified for the zone, and approved power-limiting concepts apply |

**Design pattern for a networked hazardous area**

```mermaid
flowchart LR
    A["Safe area: control room, switches, controller"] -- "Fibre or shielded Ethernet" --> B["Zone 2 or Div 2 panel: Ex ec or non-incendive switch"]
    B -- "Ex e or Ex d connection" --> C["Zone 1 remote I/O or Ex d enclosure"]
    C -- "Ex i field circuits with barriers" --> D["Zone 0 or 1 sensors and valves"]
```

A common principle is to **minimise the amount of electronics in the classified area**. Where possible, place switches and controllers in a safe area or a Zone 2 location, and use intrinsically safe or fibre connections to extend into higher-risk locations.

---

### Documentation and Compliance

| Document | Purpose |
| --- | --- |
| Area classification report and drawings | Defines zones, divisions, gas and dust groups, and temperature class |
| Explosion protection document (ATEX Workplace Directive) | Describes hazards, risk assessment, protective measures, and areas |
| Equipment register | Lists every Ex item, its marking, certificate, and location |
| Certificates (EU-Type Examination, IECEx CoC, NRTL listing) | Evidence of compliance, including special conditions of use |
| Control drawings and loop diagrams (Ex i systems) | Show entity parameter matching for each circuit |
| Inspection and maintenance records | Evidence for IEC 60079-17 or local inspection requirements |
| Declaration of conformity and instructions | Supplied with the product and kept with the installation file |
| Competency records | Evidence that installers and inspectors are suitably trained |

---

### Common Faults and Troubleshooting

| Symptom or finding | Likely cause | Corrective action |
| --- | --- | --- |
| Equipment marked for the wrong gas group installed | Device Group IIA used in an IIC area | Replace with equipment suitable for the area's gas group, and review the equipment register |
| Temperature class exceeded in operation | High ambient, solar heating, or dust layers | Check the ambient range on the certificate, add sunshades, improve housekeeping, or select a lower T-class device |
| Intrinsically safe loop fails the entity check | Cable length too long, or device parameters not matched | Reduce cable length, choose a cable with lower capacitance, or choose a barrier with larger $C_o$ and $L_o$ |
| Special condition of use ignored | The "X" certificate suffix not read | Obtain the certificate, implement the conditions, and document them |
| Missing or wrong cable gland | Uncertified or incorrect gland used | Replace with a certified gland matching the concept and cable type |
| Unused cable entry left open | Missing blanking plug | Fit a certified plug |
| Damaged flame path on a flameproof enclosure | Paint, corrosion, or scoring on the joint surfaces | Replace the enclosure or cover, never repair flame paths without the manufacturer's approval |
| Intermittent network fault in an Ex e enclosure | Loose terminal, damaged cable | De-energise under permit, re-terminate, and re-inspect |
| Classification outdated after a process change | New release sources or changed ventilation | Re-run the classification study and update the documents |
| Non-certified tester used in the area | Gas-free procedure not followed | Apply the permit-to-work procedure, use certified instruments |
| Static discharge concern on plastic housing | Charging by rubbing, low humidity | Use anti-static wipes or cleaning per the instructions, and label the enclosure |
| Equipment certified to a different scheme than the site accepts | Division product in a Zone-only jurisdiction, or the reverse | Check with the AHJ, obtain the appropriate certification, or use a certified equivalent |

---

### Design and Standards Notes

- **The area classification is the starting point.** Without a current classification, equipment selection is unsupported. The classification is a responsibility of the plant owner or operator, with competent persons.
- **Marking covers the equipment, not the system.** The installer must assemble certified items according to the certificates, and Ex i systems need a system-level compatibility check.
- **Zones and Divisions can co-exist on a site.** International projects often show both systems, so documentation must state which one governs.
- **Standards evolve.** The IEC 60079 series is regularly updated, so equipment certified under earlier editions can remain valid but may not meet a current edition. Check the edition referenced by the local regulation. [Inference: in-service equipment is typically allowed to continue under the edition it was certified to, but local rules differ.]
- **Not covered here.** Mining (Group I), process safety such as SIL or functional safety, explosives and munitions, and area-specific regulations (for example marine, offshore, and rail) have their own requirements beyond this reference.
- **Behavior and requirements vary by jurisdiction.** This reference is a technical overview and does not replace the applicable standards, the certificates, or advice from a qualified competent person.

**Conclusion**

Hazardous location classification systems provide a shared language for describing where explosive atmospheres can occur and how equipment must be built to avoid igniting them. The Zone system (IEC, ATEX, and NEC Articles 505 and 506) grades areas by frequency and duration of an explosive atmosphere, while the Class and Division system (NEC Article 500) groups materials by type and areas into two divisions. ATEX is the mandatory European legal framework, IECEx is the voluntary international certification scheme, and North American installations rely on NRTL listings and the AHJ. Protection concepts such as flameproof, increased safety, intrinsic safety, encapsulation, and pressurisation implement the equipment side, and intrinsic safety with FISCO, FNICO, and Ethernet-APL is the dominant approach for low-power fieldbus and instrument networks. Reliable and safe installations come from a current classification, equipment whose marking covers the gas or dust group, temperature class, and protection level of the area, correct cabling, glands, and bonding, controlled maintenance practice, and complete documentation.

---

**Related Topics**

- IEC 60079 series structure and protection concept standards
- Intrinsic safety design, FISCO, FNICO, and entity parameter calculation
- Ethernet-APL and 10BASE-T1L in hazardous areas
- Cable glands, conduit seals, and cable entry devices for Ex enclosures
- NEC Articles 500 to 506 and CEC Section 18 installation rules
- Dust explosion protection, housekeeping, and dust layer derating
- Optical radiation protection (IEC 60079-28) and fibre optic links in Ex areas
- Pressurised enclosures and purge systems (Ex p)
- Earthing, bonding, and static electricity control in hazardous areas
- Inspection, maintenance, and repair of Ex equipment (IEC 60079-17 and 60079-19)
- Environmental ratings: IP, NEMA, temperature, vibration, chemical, and UV