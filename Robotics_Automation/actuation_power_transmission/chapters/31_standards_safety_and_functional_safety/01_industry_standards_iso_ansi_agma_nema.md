## Industry Standards: ISO, ANSI, AGMA, NEMA


### Overview

Industry standards from ISO, ANSI, AGMA, and NEMA provide the common technical language, rating methodologies, tolerance classifications, and safety/performance baselines that allow gears, motors, couplings, and transmission components from different manufacturers to be specified, compared, and interoperate reliably. This item surveys the roles of these four standards bodies as they apply to actuation and power transmission, the general categories of standards each produces, and how they relate to one another — while flagging that specific standard numbers, revision letters, and status (active/withdrawn/under revision) require direct verification against the issuing body's current catalog before being cited in any real engineering document, since these documents are revised and renumbered on an ongoing basis.

**A note on currency:** standards catalogs change continuously. AGMA gearbox classifications represent standards developed by the American Gear Manufacturers Association that provide engineers and manufacturers with specifications for industrial power transmission performance. The specific designations below reflect what current search verification returned; any standard number not explicitly sourced here should be treated as [Unverified] and confirmed against the issuing body's official catalog before use in a real specification, contract, or design document.

### The Four Standards Bodies: Roles and Scope

| Body | Full Name | Primary Role in Actuation/Transmission |
| --- | --- | --- |
| ISO | International Organization for Standardization | International consensus standards for gear geometry, tolerance classification, vibration severity, and general mechanical/electrical interoperability, often developed jointly with national bodies like AGMA |
| ANSI | American National Standards Institute | U.S. national standards body; does not itself write technical gear/motor content but accredits and publishes standards developed by bodies like AGMA and NEMA under the "ANSI/AGMA" or "ANSI/NEMA" joint designation |
| AGMA | American Gear Manufacturers Association | Gear-specific rating, design, tolerance, and nomenclature standards (bevel, spur, helical, worm gearing; flexible couplings; condition monitoring of gear units) |
| NEMA | National Electrical Manufacturers Association | Electrical equipment standards, most notably motor and generator performance, frame sizing, mechanical vibration, and efficiency requirements |

### AGMA Standards

**Key Points**

- AGMA gear rating standards development has been driven by the needs of the gear industry since the association's first standard was published in 1919. [imagekit](https://ik.imagekit.io/agmamedia/gt/issues/0121x/AGMA-Standards.pdf)
- AGMA maintains a catalog of over 100 standards and information sheets developed across various technical committees, and has helped create dozens of corresponding ISO documents developed by multiple ISO working groups, reflecting close collaboration between AGMA and ISO on gearing standards. [imagekit](https://ik.imagekit.io/agmamedia/gt/issues/0121x/AGMA-Standards.pdf)
- AGMA began collaborating with international standards bodies in the 1990s specifically to update and align gear quality standards, leading to transitions from older AGMA-only standards to newer ISO-compatible versions, with application class designations evolving to represent a wider diversity of industrial applications.

#### Representative AGMA Standard Categories (Verified Current Examples)

| Standard | Subject |
| --- | --- |
| ANSI/AGMA 2003-D19 | Rating the pitting resistance and bending strength of generated straight bevel, zerol bevel and spiral bevel gear teeth, superseding several older individual AGMA bevel gear rating standards. |
| ANSI/AGMA 1010-F14 | Appearance of gear teeth — terminology of wear and failure; a nomenclature standard directly relevant to the failure-mode vocabulary used under root cause failure analysis and failure mode and effects analysis |
| ANSI/AGMA 6022-D19 | Design manual for cylindrical wormgearing |
| ANSI/AGMA 923-C22 | Metallurgical specifications for steel and cast iron gearing, defining metallurgical acceptance criteria for quality grades used across multiple other AGMA rating standards. |
| ANSI/AGMA 6114-B15 (R2025) | Gear power rating for cylindrical shell and trunnion supported equipment, covering spur and helical pinion sets for cylindrical grinding mills, kilns, coolers, and dryers. |
| AGMA 925 | Effect of tribology and lubrication on gear surface distress, directly relevant to the lubrication program management item covered earlier in this curriculum. |
| ANSI/AGMA 2101 | Fundamental rating factors and calculation methods for involute spur and helical gear teeth — a currently active AGMA project area per committee records |
| ANSI/AGMA 9000 / 9110 | Flexible couplings — potential unbalance and mass elastic properties (metric version), relevant to the coupling selection discussion under alignment and installation best practices |

[Unverified] Note that "-D19," "-B22," "-F14," and similar suffixes denote specific revision letters and years that change with each update cycle — any AGMA standard cited in an actual engineering document should be checked against AGMA's or ANSI's current webstore listing to confirm it has not since been superseded or withdrawn, since (as shown above) AGMA standards are actively revised on an ongoing multi-year cycle.

### ISO Gear and Mechanical Standards

**Key Points**

- ISO 1328-1:2013 establishes a tolerance classification system for manufacturing and conformity assessment of tooth flanks of individual cylindrical involute gears, specifying definitions for gear flank tolerance terms and allowable deviation values, and provides gear manufacturers and buyers a mutually agreed reference for uniform tolerances. This is the standard most directly relevant to the gear backlash and precision manufacturing topics discussed under backlash-free transmission design. [uni](https://store.uni.com/iso-1328-1-2013)[scc-ccn](https://scc-ccn.ca/standardsdb/standards/8152348)
- ISO 1328-1:2013 superseded the earlier ISO 1328-1:1995 and remains under periodic review status as of its most recent listed review date. [genorma](https://genorma.com/en/standards/iso-1328-1-2013)
- ISO 21771 addresses cylindrical involute gear geometry and concepts. [Unverified] The 2007 edition specified geometric concepts and parameters for cylindrical gears with involute helicoid tooth flanks, including flank modifications and cylindrical gear pairs with parallel axes and constant gear ratio. Search results indicate this 2007 edition has since been withdrawn and is under active revision as a multi-part replacement, so the current authoritative version should be confirmed directly against ISO's catalog rather than cited from the withdrawn 2007 text. [iteh](https://iteh.es/catalog/standards/iso/d6596c53-21c4-45e0-bf25-726e03df042a/iso-21771-2007)
- ISO 10825 addresses gear wear and damage nomenclature — ISO published ISO 10825-1:2022 covering nomenclature and characteristics of gear tooth wear and damage, directly complementary to the AGMA 1010 gear failure terminology standard and relevant to the failure mode vocabulary used under root cause failure analysis. [geartechnology](https://www.geartechnology.com/agma-technical-committee-activity)

#### ISO Vibration Severity Standards

[Unverified] The ISO 10816 series (mechanical vibration evaluation of machines by measurement on non-rotating parts), referenced under resonance and vibration analysis and vibration analysis and condition monitoring, has historically been in a transition toward the newer ISO 20816 series. At least one part of the ISO 10816 series (Part 3, covering industrial machines above 15 kW and speeds between 120 and 15,000 rpm measured in situ) remains referenced in current standards databases, but the overall status of individual parts (withdrawn vs. still active vs. superseded by ISO 20816) varies by part number and should be verified directly against ISO's current catalog before being cited as the applicable vibration severity reference for a specific machine class, rather than assumed uniformly current or uniformly withdrawn across the whole series. [ndls](https://ndls.org.cn/standard/detail/861635673a9c5971c130ba0f9ecd3df5)

### NEMA Standards

**Key Points**

- NEMA MG 1 is the definitive standard for practical information concerning performance, safety, testing, construction, and manufacture of alternating-current and direct-current motors and generators, produced by NEMA's Motor and Generator Section. [automation](https://www.automation.com/article/nema-publishes-mg-1-2009-motors-and-generators-sta)
- MG 1 has gone through numerous revisions over time: the 2009 edition updated motor efficiency tables for 50 Hz products to align with the IEC IE Code per IEC 60034-30, and revised minimum insulation resistance requirements; the 2009 edition with a 2010 revision featured extensive revisions to Part 7 (mechanical vibration) and additions to Part 14 (application data); and 2018 updates to Parts 7, 12, 30, and 31 specifically harmonized MG 1's mechanical vibration requirements in Part 7 with IEC 60034, providing a technically equivalent set of requirements applicable worldwide. [nema publishes mg 1 2009 motors and generators sta +2](https://www.automation.com/article/nema-publishes-mg-1-2009-motors-and-generators-sta)
- This progressive harmonization with IEC 60034 is a directly relevant example of the international standards alignment pattern also seen in AGMA's collaboration with ISO — a recurring theme where major national/regional standards bodies converge their technical content with international standards over successive revision cycles rather than maintaining fully independent national specifications indefinitely.
- MG 1's mechanical vibration provisions (Part 7) directly inform the motor vibration severity and acceptance criteria referenced under resonance and vibration analysis and vibration analysis and condition monitoring, complementing the ISO 10816/20816 series discussed above for the specific case of electric motors and generators.
- [Unverified] The specific current edition designation of NEMA MG 1 (e.g., "MG 1-2016," "MG 1-2021," or any later edition) and which parts have been most recently revised should be verified directly against NEMA's current publication listing, since — as the revision history above demonstrates — MG 1 is updated on a recurring, multi-year cycle and search results here do not confirm a specific "current as of today" edition number with certainty.

### How the Four Bodies Interrelate

```mermaid
graph TD
    ISO["ISO (International)"] <-->|joint development, harmonization| AGMA["AGMA (Gear-specific, US-based)"]
    ISO <-->|harmonization, e.g. IEC 60034 alignment| NEMA["NEMA (Electrical equipment, US-based)"]
    ANSI["ANSI (US national accreditation body)"] -->|accredits and publishes as ANSI/AGMA| AGMA
    ANSI -->|accredits and publishes as ANSI/NEMA| NEMA
    AGMA -->|gear rating, tolerance, nomenclature standards| Application["Actuation/Transmission Design and Specification"]
    NEMA -->|motor performance, vibration, frame standards| Application
    ISO -->|gear tolerance classes, general vibration severity| Application
```

**Key Points**

- ANSI itself does not typically author the detailed technical content of a gear rating formula or a motor vibration limit — its role is accreditation and publication, which is why AGMA and NEMA standards are commonly cited with the joint "ANSI/AGMA" or "ANSI/NEMA" prefix rather than as pure ANSI documents, as seen consistently in the representative standards listed above.
- A recurring pattern across AGMA-ISO and NEMA-IEC relationships is progressive harmonization: rather than maintaining permanently divergent national and international standards, both AGMA and NEMA have historically revised their standards specifically to align terminology, rating methods, or acceptance criteria with the corresponding international document — relevant context for any organization designing products for both U.S. and international/export markets, since alignment reduces (though does not necessarily eliminate) the need to satisfy two independently-diverging specification sets.

### Practical Application Guidance for This Curriculum's Topics

| Curriculum Topic | Most Relevant Standard Category |
| --- | --- |
| Backlash-free transmission design (gear tolerance/backlash specification) | ISO 1328 series (gear flank tolerance classification) |
| Precision transmission technologies (gear rating, bevel/helical/worm gearing) | AGMA rating standards (e.g., ANSI/AGMA 2003, 2101, 6022) |
| Control loop stability, motor selection | NEMA MG 1 (motor performance, frame, vibration) |
| Resonance and vibration analysis / condition monitoring | ISO 10816/20816 series (general machinery vibration), NEMA MG 1 Part 7 (motor-specific vibration) |
| Root cause failure analysis, FMEA | AGMA 1010 and ISO 10825 (gear wear/failure nomenclature) |
| Lubrication program management | AGMA 925 (tribology and lubrication effects on gear surface distress) |

[Unverified] This mapping identifies the *category* of standard most relevant to each topic based on verified search results; the specific standard number, current revision, and applicability to any particular gear type, motor frame size, or application should always be confirmed against the issuing body's current catalog (AGMA webstore, ANSI webstore, ISO catalog, or NEMA publications listing) before being relied upon in an actual design, specification, or compliance document, since standards numbering, scope, and active/withdrawn status change over time as shown by the multiple superseded and withdrawn documents identified above (e.g., ISO 1328-1:1995 withdrawn and replaced by the 2013 edition; ISO 21771:2007 withdrawn and under multi-part revision).

**Related Topics**

- AGMA gear rating methodology applied to specific gear types (spur, helical, bevel, worm)
- ISO gear tolerance classification and its relationship to backlash specification
- NEMA MG 1 motor vibration and frame standards as inputs to motor selection
- International harmonization trends between US national standards (AGMA, NEMA) and ISO/IEC
- Standards-based failure and wear nomenclature (AGMA 1010, ISO 10825) supporting FMEA and RCFA documentation