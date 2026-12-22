## Serialization and Track and Trace Mandates

<syllabot_broad_topic/>

### Learning Progression

1. We need **vocabulary and the identifier data model** first, because every mandate is built on a unique code attached to each saleable pack.
2. We need the **three regulatory architecture models** next, because they determine where data lives and who must report.
3. We need **specific regimes** (US, EU, other markets, devices) after that, because requirements and dates differ by jurisdiction.
4. We need the **technical system architecture, aggregation and EPCIS events** after that, because these are how companies actually comply.
5. We then apply everything to **tiered supply chain roles, exception handling, implementation sizing and a worked example**.

### Prerequisite Concepts

**Concrete first:** A pharmacy receives a box of 30 tablets. Every box of that product from every factory looks the same, so nobody can tell a genuine box from a copy, or know whether this exact box has already been sold. Serialization gives every box its own "license plate", a unique code that can be checked against records. Track and trace uses those codes to follow the box from manufacturer to patient.

| Term | Definition | Example |
| --- | --- | --- |
| Serialization | Assigning a unique serial number to each saleable unit and applying it to the pack as a machine-readable code | Each carton gets serial `7KQ9X2M4P1R8` |
| Saleable unit (pack) | The smallest package sold to the dispenser or patient | A carton of 30 tablets |
| GTIN | Global Trade Item Number, the GS1 identifier for a product type and pack size | `00312345678906` |
| Lot (batch) | A quantity made together under one set of conditions | Lot `AB1234` |
| Product identifier | The set of data that identifies a pack: product code, serial number, lot, expiration date | GTIN plus serial plus lot plus expiry |
| 2D Data Matrix | A compact square barcode that holds the product identifier | GS1 DataMatrix printed on the carton |
| Aggregation | Recording which packs are inside which case and which cases are on which pallet (parent-child links) | Pallet P1 contains 40 cases, each containing 48 packs |
| Commissioning | Declaring a serial number as "active" in the data system once it has been correctly applied to a pack | Pack confirmed on the line |
| Decommissioning | Marking a serial number as no longer available for supply | Pack dispensed to a patient |
| Verification | Checking that a pack's identifier matches records for a genuine product | A wholesaler queries the manufacturer |
| Track and trace | Capturing movement events for each pack or aggregate so its path can be reconstructed | Shipped, received, returned |
| Trading partner | A company that buys from or sells to another in the chain | Manufacturer, wholesaler, pharmacy |
| Falsified medicine | A medicine with false identity, source or history | Counterfeit pack |
| Suspect product | A product with indications that it may be counterfeit, diverted, stolen, tampered or otherwise harmful | Pack with mismatched data |
| Illegitimate product | A product confirmed to be counterfeit, diverted, stolen, subject to fraudulent transaction or unfit for distribution | Verified fake pack |

**Tier convention used here:** The focal company is the marketing authorization holder (MAH) or application holder that owns the product. Tier 1 is its direct supplier or partner (for example, a contract packager or third-party logistics provider), and downstream tiers are wholesalers, importers and dispensers.

### Why Mandates Exist

| Problem | Why it matters | What serialization and tracing provide |
| --- | --- | --- |
| Falsified and substandard medicines | They harm patients and erode trust | Pack-level authentication |
| Diversion and theft | Genuine products re-enter supply through illegitimate routes | Event history and ownership checks |
| Recall imprecision | Lot-level recalls are broad and slow | Targeted pack or location-level identification |
| Returns fraud | Returned packs may not be genuine or saleable | Verification before re-entering stock |
| Opaque multi-tier distribution | Multiple intermediaries hide origin | Transaction data passed between partners |

**Trade-offs**

- Mandates add packaging-line equipment, software, data exchange and governance costs, and the costs fall unevenly (small pharmacies and small manufacturers are affected most).
- Each jurisdiction chose a different architecture, so global suppliers must run several compliance systems.
- A code authenticates a *record*, not the contents. A good copy of a genuine code can fool a check unless the system detects duplicates. [Inference: this is why unique serials, verification and exception processes matter together.]

### Core Data Model

**Product identifier elements**

| Element | GS1 Application Identifier | Notes |
| --- | --- | --- |
| Product code (GTIN) | (01) | In the US, the GTIN embeds the National Drug Code (NDC) |
| Expiration date | (17) | Format YYMMDD |
| Lot or batch number | (10) | Variable length |
| Serial number | (21) | Variable length, up to 20 characters |

**Illustrative element string:**



```
(01)00312345678906(17)271130(10)AB1234(21)7KQ9X2M4P1R8
```

This encodes GTIN `00312345678906`, expiry 30 November 2027, lot `AB1234` and serial `7KQ9X2M4P1R8`. In the printed 2D code, a special separator character (FNC1) delimits variable-length fields. The same data also appears in human-readable form on the pack.

**GTIN check digit (worked example)**

The last digit of a GTIN is a check digit that catches typing and scanning errors. Take the first 13 digits `0031234567890`. Counting from the right, multiply alternating digits by 3 and 1, starting with 3, and add:

| Position from right | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Digit | 0 | 9 | 8 | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 3 | 0 | 0 |
| Weight | 3 | 1 | 3 | 1 | 3 | 1 | 3 | 1 | 3 | 1 | 3 | 1 | 3 |
| Product | 0 | 9 | 24 | 7 | 18 | 5 | 12 | 3 | 6 | 1 | 9 | 0 | 0 |

Sum $= 94$. Check digit:

$$c = (10 - (94 \bmod 10)) \bmod 10 = 6$$

The full GTIN-14 is `00312345678906`. In this US-style example, the digits `003` precede a 10-digit NDC `1234567890`, followed by the check digit.

**Serial number uniqueness and guessability**

A serial number must be unique within its product code. Regulators also care that serial numbers cannot easily be guessed, because a counterfeiter who can predict valid serials can print plausible codes. If a serial uses an alphabet of $a$ symbols and length $n$, the serial space is:

$$S = a^{n}$$

If a company has issued $N$ serials for a product, the chance that a random guess hits a valid one is:

$$P = \frac{N}{S}$$

**Worked example (hypothetical):** A 12-digit numeric serial has $S = 10^{12}$. If $N = 10^{6}$ serials are issued, $P = 10^{6}/10^{12} = 10^{-6}$, which is below 1 in 10,000 ($10^{-4}$). The EU delegated regulation requires that the probability of guessing a serial number be negligible and in any case lower than 1 in 10,000, and requires a randomization algorithm. Sequential serials fail this goal, since knowing one reveals the next.

**Symbol quality:** The 2D code must be readable throughout the supply chain, so print quality is graded (using the ISO/IEC 15415 method referenced by GS1 specifications) and inspected on the line. [Unverified: minimum acceptable grade is set in GS1 General Specifications and regulator guidance. Confirm the current requirement.]

### Regulatory Architecture Models

Three broad data architectures exist, and they differ in who holds the data and who must report.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" aria-labelledby="t3 d3">
<title id="t3">Three Track and Trace Architecture Models (svg_diagram)</title>
<desc id="d3">Three panels: distributed data exchange with verification service, verify-at-dispense hub, and government repository with full-lifecycle reporting.</desc>
<rect width="900" height="420" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Three Track and Trace Architecture Models (svg_diagram)</text>
<rect x="15" y="45" width="270" height="330" rx="8" fill="#f8fafc" stroke="#475569" />
<rect x="315" y="45" width="270" height="330" rx="8" fill="#f8fafc" stroke="#475569" />
<rect x="615" y="45" width="270" height="330" rx="8" fill="#f8fafc" stroke="#475569" />
<text x="150" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">A. Distributed exchange</text>
<text x="150" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(US DSCSA-style)</text>
<text x="450" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">B. Verify-at-dispense hub</text>
<text x="450" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(EU FMD-style)</text>
<text x="750" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">C. Government repository</text>
<text x="750" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(national full-lifecycle reporting)</text>
<rect x="35" y="105" width="130" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="100" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Manufacturer</text>
<rect x="35" y="190" width="130" height="44" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="100" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Wholesaler</text>
<rect x="35" y="275" width="130" height="44" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="100" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Dispenser</text>
<line x1="100" y1="149" x2="100" y2="188" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="108" y="174" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">data with product</text>
<line x1="100" y1="234" x2="100" y2="273" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="108" y="259" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">data with product</text>
<rect x="195" y="190" width="75" height="44" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="232" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">VRS</text>
<line x1="165" y1="212" x2="193" y2="212" stroke="#1a1a1a" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr3)" />
<line x1="232" y1="190" x2="167" y2="130" stroke="#1a1a1a" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr3)" />
<text x="150" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">No central store. Verify by query.</text>
<rect x="385" y="100" width="130" height="40" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="450" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Manufacturer</text>
<line x1="450" y1="140" x2="450" y2="188" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="458" y="168" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">uploads identifiers</text>
<rect x="385" y="190" width="130" height="50" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="450" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Hub + national</text>
<text x="450" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">systems</text>
<rect x="330" y="285" width="110" height="44" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="385" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Wholesaler</text>
<text x="385" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">selected checks</text>
<rect x="460" y="285" width="110" height="44" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="515" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Pharmacy</text>
<text x="515" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">verify, decommission</text>
<line x1="420" y1="240" x2="390" y2="283" stroke="#1a1a1a" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr3)" />
<line x1="480" y1="240" x2="510" y2="283" stroke="#1a1a1a" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr3)" />
<text x="450" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Verify and decommission at dispense.</text>
<rect x="630" y="100" width="110" height="40" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="685" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Manufacturer</text>
<rect x="760" y="100" width="110" height="40" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="815" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Importer</text>
<rect x="680" y="180" width="140" height="50" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="750" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Government</text>
<text x="750" y="219" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">repository</text>
<rect x="630" y="285" width="110" height="44" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="685" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Wholesaler</text>
<rect x="760" y="285" width="110" height="44" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="815" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Pharmacy</text>
<line x1="685" y1="140" x2="712" y2="178" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="815" y1="140" x2="788" y2="178" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="685" y1="285" x2="712" y2="232" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="815" y1="285" x2="788" y2="232" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="750" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Every transfer reported to the authority.</text>
<line x1="270" y1="398" x2="320" y2="398" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="330" y="402" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Data or report</text>
<line x1="470" y1="398" x2="520" y2="398" stroke="#1a1a1a" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr3)" />
<text x="530" y="402" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Verification query</text>
</svg>

| Model | Example | Where data lives | Who reports | Strength | Limitation |
| --- | --- | --- | --- | --- | --- |
| A. Distributed exchange | US DSCSA | In each trading partner's systems, exchanged peer to peer | Each partner passes data with the product | No central data owner; scalable | Interoperability depends on standards and partner readiness |
| B. Verify-at-dispense hub | EU FMD | Central hub linked to national systems, run by stakeholder organizations | Manufacturers upload identifiers; pharmacies and some wholesalers verify and decommission | Targets authenticity at the last step | Does not record every movement in between |
| C. Government repository | Saudi Arabia, Turkey, UAE, Russia and others | A national repository | All actors report each movement | Full lifecycle visibility for regulators | Heavy reporting burden; each country has its own interface |
| D. Identification only | India (domestic QR codes for selected brands) | Varies | Not full lifecycle | Lower cost start | Weaker traceability |

### US Drug Supply Chain Security Act (DSCSA)

**What it requires:** The DSCSA (enacted in 2013 as part of the Drug Quality and Security Act) created a national system to identify and trace prescription drugs. Its "enhanced drug distribution security" (EDDS) requirements, with a statutory effective date of 27 November 2023, require electronic, interoperable, package-level exchange of data.

**Core obligations (summary)**

| Obligation | Meaning |
| --- | --- |
| Product identifier on each package and homogeneous case | A serialized identifier in human-readable and machine-readable (2D) form |
| Authorized trading partners (ATPs) | Trade only with partners that hold required licenses or registrations |
| Electronic exchange of transaction data | The industry term "T3" refers to transaction information, transaction history and transaction statement. Under the enhanced requirements the data exchanged with each transfer is the transaction information and statement, and partners must be able to produce the associated history on request. [Unverified: confirm in section 582(g)(1) of the FD&C Act.] |
| Verification | Check product identifiers on suspect products and on saleable returns |
| Suspect and illegitimate product handling | Quarantine, investigate and notify FDA and trading partners when a product is determined illegitimate (the 24-hour notification expectation is widely cited). [Unverified: confirm timing in statute and guidance.] |
| Response to regulatory requests | Provide tracing information promptly (industry sources cite within one business day). [Unverified.] |
| Records | Retention for a statutory period (commonly cited as six years). [Unverified.] |

**Timeline (key points)**

| Date | Event | Status |
| --- | --- | --- |
| 27 Nov 2013 | DSCSA enacted | Established |
| Phased 2015 to 2023 | Lot-level tracing, then product identifier phases for manufacturers, repackagers, wholesalers and dispensers | Established; some dates delayed by FDA enforcement discretion |
| 27 Nov 2023 | EDDS effective | FDA and law firm sources |
| 27 Nov 2024 | One-year stabilization period ended | FDA-referenced; sources agree |
| 2025 | Phased enforcement: manufacturers and repackagers (27 May 2025), wholesale distributors (27 Aug 2025), large dispensers (27 Nov 2025) | [Unverified: from industry sources. Confirm against FDA notices.] |
| 6 Aug 2026 | FDA extended small-dispenser exemptions to 27 Nov 2027 | Confirmed by FDA page updated 26 Aug 2026 |

**Small dispenser exemption (FDA, web-verified):**

- FDA is exempting small dispensers (for example, pharmacies) and, where applicable, their trading partners from certain section 582 requirements until **27 November 2027**.
- A dispenser counts as small if, **as of 27 November 2026**, the company that owns it has 25 or fewer full-time employees who are licensed pharmacists or qualified pharmacy technicians. This determination date is 12 days from today's date.
- Small dispensers do not need to submit anything to FDA to use the exemption. FDA encouraged them to complete its assessment survey by 22 September 2026.
- The exemption covers specific enhanced requirements (mainly electronic, interoperable, package-level exchange and verification). It does not remove other DSCSA obligations, and FDA urges small dispensers to keep implementing.
- Trading partners that do not qualify can request a waiver, exception or exemption (WEER) through the CDER NextGen portal or, for some biologics, through the channels FDA specifies, and are expected to keep working toward compliance until FDA decides.

**Technical expectations:** FDA strongly recommends EPCIS (the GS1 standard for exchanging event data) for data capture and exchange. Industry has largely moved to EPCIS 2.0. [Unverified: whether a specific EPCIS version is mandated.] A **Verification Router Service (VRS)** is an industry-developed method, referenced in FDA materials, for routing verification queries (notably for saleable returns) to the right manufacturer.

### EU Falsified Medicines Directive and European Verification System

**Legal basis:** Directive 2011/62/EU (the Falsified Medicines Directive, FMD) and Commission Delegated Regulation (EU) 2016/161, in application since 9 February 2019. Some member states with existing systems (for example Greece) had transition periods that ended 9 February 2025. [Unverified: confirm the full list and dates.]

**Safety features:** Two features on the outer packaging (or direct packaging where there is no outer packaging):

1. A **unique identifier** (2D barcode) containing product code, serial number, batch number and expiry date, plus a national reimbursement or identification number where a member state requires it.
2. An **anti-tampering device**.

| Scope rule | Detail |
| --- | --- |
| Prescription medicines | In scope, except those listed in Annex I of the delegated regulation |
| Non-prescription medicines | Out of scope, except those listed in Annex II (certain omeprazole strengths are the commonly cited example). [Unverified: confirm current annex contents.] |
| Member state extension | Member states may extend, but not reduce, the scope for reimbursement, pharmacovigilance or patient safety purposes |

**Product code:** A GTIN or another code that complies with ISO/IEC 15459 (such as national trade item numbers).

**System architecture:** Manufacturers upload identifiers through a central **European Hub**, operated by the European Medicines Verification Organisation (EMVO), to **National Medicines Verification Systems (NMVS)** run by national organizations. The system is funded and governed by stakeholders, not by a government repository.

**Verification and decommissioning**

| Actor | Obligation |
| --- | --- |
| MAH | Apply features, upload data to the hub |
| Pharmacies and hospitals | Verify the authenticity of the unique identifier and **decommission** it before supplying the medicine to the patient |
| Wholesalers | Verify identifiers in specified cases (for example, returned products and products not obtained directly from the manufacturer or its designated wholesaler) and decommission in specified cases such as supplying to certain entities |
| Parallel importers and repackagers | Replace safety features with equivalent ones |

**Alerts:** A failed verification (identifier not found or already decommissioned) triggers an alert in the system, and the pack must not be supplied until investigated.

**Northern Ireland and the UK:** Under the Windsor Framework, which applies from 1 January 2025, prescription medicines for the UK market, including Northern Ireland, must not carry EU safety features (Regulation (EU) 2023/1182). Great Britain did not adopt FMD after Brexit. [Unverified: confirm GB position and any later changes.]

**EU Pharma Package (reform status, web-verified):** The Council adopted its first-reading position on the reformed EU pharmaceutical legislation on 28 September 2026. The texts then need European Parliament approval, and sources suggest application around late 2028. [Unverified: whether and how it changes safety feature rules. Monitor the final texts.]

**Neighboring alignment:** Ukraine has introduced a national medicines verification system aligned with EU rules (Ministry Order No. 1734 took effect on 1 January 2026).

### Comparison of the Two Anchor Regimes

| Aspect | US DSCSA | EU FMD |
| --- | --- | --- |
| Model | Distributed exchange | Verify-at-dispense hub |
| Chain movement data | Exchanged at each transfer | Not systematically recorded |
| Case-level identification | Homogeneous cases carry the product identifier | Not required (aggregation optional) |
| Dispenser role | Receive data, verify as required | Verify and decommission at dispense |
| Governing data store | Trading partners | Stakeholder-run hub and national systems |
| Verification | Query via manufacturer/VRS | Query against national system |
| Typical failure mode | Data mismatch between partners | Unknown or already decommissioned identifier |

### Other National and Regional Mandates

| Jurisdiction | System (as reported) | Model | Notes |
| --- | --- | --- | --- |
| India | Barcode or QR codes under the Drugs Rules, 1945 for 300 selected brands from 1 August 2023 | Identification, domestic | The export-specific DGFT "Track and Trace" provisions (public notice dated 31 January 2025) were withdrawn with effect from 1 February 2025, aligning exports with importing countries' rules |
| Russia | MDLP (Chestny ZNAK) | Government repository | [Unverified: coverage phases] |
| Turkey | ITS | Government repository | [Unverified: details] |
| Saudi Arabia | SFDA Drug Track and Trace (RSD) | Government repository, full lifecycle | [Unverified: details] |
| United Arab Emirates | Tatmeen | Government repository | [Unverified: details] |
| China | NMPA traceability requirements under the Drug Administration Law | National coding and traceability | [Unverified: details] |
| South Korea | KPIS | Centralized national system | [Unverified: details] |
| Brazil | ANVISA SNCM | National track and trace | [Unverified: implementation has been delayed several times. Confirm current status.] |
| Egypt | National track and trace | Phased | [Unverified: vendor sources cite 2026 phases. Confirm with the authority.] |

Rows other than India come from industry and vendor sources and may be out of date. Counts of countries with mandates vary by definition ("more than 78" appears in vendor material). [Unverified.]

**Practical impact:** A global manufacturer must maintain market-specific identifiers (different GTINs or national codes, different data carriers and reporting formats) and connect to several national or regional systems.

### Medical Device UDI (Related Mandate)

**Concept:** A Unique Device Identification (UDI) system identifies *device models and production lots*, usually with a **Device Identifier (UDI-DI)** and a **Production Identifier (UDI-PI)** such as lot, serial number or expiry. It differs from drug serialization, which requires a unique serial for every saleable pack.

| Aspect | Drug serialization (DSCSA, FMD) | Device UDI |
| --- | --- | --- |
| Unit of identity | Each pack | Device model (DI) and often lot or serial (PI) |
| Central database | Hub or repository depending on regime | Regulatory database (US GUDID, EU EUDAMED) |
| Chain-of-custody events | Core to US model | Not the primary purpose |
| Verification at dispense | Yes (EU) | No |

**EU EUDAMED status (web-verified):**

- Commission Decision (EU) 2025/2371, published 27 November 2025, declared four EUDAMED modules functional: actor registration, UDI/device registration, notified bodies and certificates, and market surveillance. Their use became **mandatory on 28 May 2026**. The vigilance and clinical investigation modules were not yet mandatory.
- New devices placed on the market from 28 May 2026 must be registered in the UDI/device module before first placement.
- Devices already on the market before that date and still being supplied must be registered by **late November 2026** (sources give 27 or 28 November). This is imminent. [Unverified: confirm the exact date.]
- Certificate backlog registration is due by 28 May 2027.

### Serialization System Architecture

**Five-level architecture (common industry model)**

| Level | Scope | Typical functions | Typical systems |
| --- | --- | --- | --- |
| L1 | Packaging line devices | Print or label codes, camera inspection, reject | Printers, cameras, rejection devices |
| L2 | Line control | Line-level serial handling, aggregation, buffering of serials | Line controller software |
| L3 | Site | Site-wide management of serial pools, batch data, reporting, reconciliation | Site server |
| L4 | Enterprise | Serial number generation and management, master data, partner connectivity, data repository | Enterprise serialization platform integrated with ERP |
| L5 | External network | Regulators, hubs, trading partner exchange, verification services | EMVO hub, FDA-recognized exchange networks, national repositories |

**Lifecycle of a serial number**

```mermaid
flowchart LR
    A["Master data - GTIN, product, site"] --> B["Serial number request and allocation"]
    B --> C["Print and apply 2D code at packaging line"]
    C --> D["Camera verifies code and print quality"]
    D --> E{"Read and data correct?"}
    E -- No --> F["Reject, record status, never reuse serial"]
    E -- Yes --> G["Commission as active"]
    G --> H["Aggregate to case and pallet"]
    H --> I["Release and share data with partners or hub"]
    I --> J["Ship - events and transaction data"]
    J --> K["Receive and verify"]
    K --> L["Dispense or sell - decommission where required"]
    F --> M["Reconcile issued versus used serials"]
    G --> M
```

**Design principles**

- **Serial integrity:** A serial is never reused, even if a pack is rejected or reprinted.
- **Pool management:** Serials are pre-allocated to lines or sites in pools so that production does not stop if the enterprise system is briefly unavailable.
- **Master data accuracy:** GTIN, product description, site identifiers and market data must match across systems, because most exchange failures are data mismatches. [Inference: based on common industry experience.]
- **Validation:** Systems are computerized systems in a regulated environment, so they are validated using risk-based approaches (for example GAMP 5), with data integrity controls and electronic record compliance (such as 21 CFR Part 11 and EU Annex 11).

### Tiered Roles and Responsibilities

| Tier or role | DSCSA obligations (summary) | EU FMD obligations (summary) | Architecture implication |
| --- | --- | --- | --- |
| Marketing authorization or application holder (focal company) | Serialize, send transaction data, respond to verification | Apply safety features, upload to hub | Owns the serialization data and regulatory accountability |
| Contract manufacturer or packager (Tier 1) | As agreed by contract; the holder remains accountable | As agreed by contract | Needs line-level capability, serial pool handling and secure data transmission to the holder |
| Repackager | Serialize repackaged product, exchange data | Replace safety features equivalently | Must link new to old identifiers |
| Third-party logistics provider | Licensed; handle product and data per contract | Support verification and aggregation | Requires aggregation scanning and EPCIS capability |
| Wholesale distributor | Licensed ATP; receive and send data; verify returns | Verify in specified cases, decommission when required | Needs receiving scans, inference and VRS integration |
| Importer or parallel importer | Treated according to role | Reapply features | Needs equivalent-feature compliance |
| Dispenser | Receive data, verify, keep records (small-dispenser exemptions apply until 27 Nov 2027) | Verify and decommission at dispense | Needs scanning at receiving or dispensing |

**Key contractual points for outsourced tiers:** Data ownership (the holder owns the data), who commissions serials, rules for rework and reprint, serial reconciliation duties, audit rights, response times for verification requests, and security of the data connection.

### Aggregation and Inference

**Aggregation** records parent-child relationships (packs in a case, cases on a pallet). **Inference** means using the parent's record to infer information about the children, so a receiving partner can scan one case code instead of every pack. FDA recommends using inference only when the shipping unit's integrity is intact (physical security features unaltered). Aggregation is not required of all trading partners under DSCSA but reduces operational burden. [Unverified: confirm current FDA guidance.]

**Worked example (hypothetical):** A pallet holds 40 cases of 48 packs each.

$$\text{packs per pallet} = 40 \times 48 = 1{,}920$$

- Without aggregation, receiving would need 1,920 pack scans.
- With aggregation and inference, receiving needs 1 pallet scan.

$$\text{reduction} = 1 - \frac{1}{1{,}920} \approx 99.95\%$$

**Risk:** If a case is opened, repacked or a child is removed, the aggregation record is no longer valid. Procedures must disaggregate and re-aggregate and record the change.

### EPCIS Event Data

**EPCIS** (Electronic Product Code Information Services) is the GS1 standard for describing supply chain events in a common format. It answers "what, when, where, why".

| EPCIS element | Meaning | Pharma example |
| --- | --- | --- |
| Event type | Kind of event | Object event (items), aggregation event (parent-child), transaction event, transformation event |
| What | Identifiers | Serialized GTIN (SGTIN) |
| When | Time and time zone offset | Event timestamp |
| Where | Read point and business location | Location identifier (SGLN) |
| Why | Business step and disposition | Commissioning, shipping, receiving; active, inactive, destroyed |

EPCIS 2.0 (a GS1 standard ratified in 2022) adds JSON-LD format and sensor data support, which is relevant to temperature-controlled products.

**Illustrative commissioning event (JSON-LD, simplified, not validated):**

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-10T08:00:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "ObjectEvent",
        "eventTime": "2026-11-10T07:55:00Z",
        "eventTimeZoneOffset": "+00:00",
        "epcList": ["urn:epc:id:sgtin:0312345.067890.7KQ9X2M4P1R8"],
        "action": "ADD",
        "bizStep": "urn:epcglobal:cbv:bizstep:commissioning",
        "disposition": "urn:epcglobal:cbv:disp:active"
      }
    ]
  }
}
```

The EPC corresponds to GTIN-14 `00312345678906`: company prefix `0312345`, indicator digit plus item reference `067890` and serial `7KQ9X2M4P1R8` (the check digit is dropped in the URN form).

### Verification and Exception Handling

**Why exceptions occur:** Most mismatches are caused by data and process problems (late or missing data, scanning errors, aggregation errors, master data differences), not counterfeits. [Inference: based on common operational experience. Treat any mismatch as potentially serious until resolved.]

```mermaid
flowchart TD
    A["Receive shipment"] --> B["Compare physical product with received data"]
    B --> C{"Data and product match?"}
    C -- Yes --> D["Accept into inventory"]
    C -- No --> E["Quarantine the product"]
    E --> F["Check simple causes - late data, scan error, aggregation error"]
    F --> G{"Resolved as a data issue?"}
    G -- Yes --> H["Correct data and release"]
    G -- No --> I["Verify identifiers with the manufacturer or national system"]
    I --> J{"Verification passes?"}
    J -- Yes --> H
    J -- No --> K["Treat as suspect and investigate"]
    K --> L{"Determined illegitimate?"}
    L -- No --> H
    L -- Yes --> M["Notify regulator and trading partners, keep quarantine, document"]
```

**Saleable returns:** Before returned product is resold, the product identifier is verified with the manufacturer (in the US, commonly through a VRS) and linked to transaction data. In the EU, verification and decommission status checks apply to returns by wholesalers.

**Decision rules:** Document who may release a quarantined product, the evidence required, and time limits. Keep records of each investigation.

### Implementation Blueprint and Sizing Math

**Steps**

1. **Regulatory scoping:** List products, markets, regimes and dates.
2. **Master data:** Establish GTINs or national codes per market, location identifiers and product data governance.
3. **Serial number strategy:** Choose generation method (random), allocation pools and reconciliation rules.
4. **Line implementation:** Install and validate printers, cameras, rejection and aggregation stations.
5. **Enterprise platform and connectivity:** Integrate with ERP and connect to regulators, hubs and trading partners.
6. **Partner onboarding:** Test data exchange with each trading partner, including CMOs and 3PLs.
7. **Exception processes:** Write SOPs and train staff.
8. **Validation and go-live:** Execute qualification and run pilot batches.
9. **Operate and improve:** Monitor KPIs and respond to rule changes.

**Serial pool sizing (hypothetical):**

$$\text{Pool} = \text{demand rate} \times \text{replenishment lead time} \times \text{safety factor}$$

- Line speed 300 packs per minute, two lines, 16 hours per day: $300 \times 60 \times 16 = 288{,}000$ per line per day, so $576{,}000$ per day.
- Lead time buffer 7 days, safety factor 1.5:

$$576{,}000 \times 7 \times 1.5 = 6{,}048{,}000 \text{ serials}$$

**Data storage sizing (hypothetical):** 300 million packs per year at 40 bytes per status record is $300{,}000{,}000 \times 40 = 12{,}000{,}000{,}000$ bytes, or 12 GB. If six lifecycle states are stored as history rows, about 72 GB per year, before indexing and event metadata. Retention periods (commonly several years) multiply this.

**Serial reconciliation:** Every serial issued must be accounted for.

$$\text{Issued} = \text{Commissioned} + \text{Rejected or destroyed} + \text{Returned unused}$$

### Governance, Risk and Controls

| Risk | Example | Control |
| --- | --- | --- |
| Duplicate serial | Same code printed twice | Unique allocation, line checks, duplicate detection at repository |
| Data mismatch | Case shipped without data | Pre-shipment data checks, hold shipping until data is sent |
| Aggregation error | Wrong pack in case | Camera-based aggregation checks, disaggregation procedure |
| Partner failure | Trading partner cannot receive EPCIS | Onboarding tests, fallback procedures, WEER request where legally needed |
| Cyber and data integrity | Altered records | Access control, audit trails, backups |
| Regulatory change | Dates and rules shift | Regulatory watch process with owner and review cadence |
| CMO dependency | Contractor cannot serialize | Quality agreement, contingency capacity |

**KPIs**

| KPI | Definition |
| --- | --- |
| First-pass read rate | Packs correctly read at inspection ÷ packs inspected |
| Serial reconciliation variance | Unaccounted serials ÷ issued serials (target zero) |
| EPCIS delivery success | Events accepted by partners ÷ events sent |
| Exception rate | Exceptions per 100,000 packs shipped |
| Mean time to resolve | Average days from quarantine to disposition |
| Verification response time | Time to answer a verification query |

### Emerging Developments

- **EPCIS 2.0 and sensor data:** Allows temperature and other sensor readings to be attached to events, useful for cold chain biologics and vaccines.
- **GS1 Digital Link:** A way to encode identifiers in web-resolvable form. [Unverified: adoption in regulated pharma packaging is limited. Confirm current regulatory acceptance.]
- **Blockchain-based sharing:** Pilots exist. [Speculation: advantages over standard EPCIS exchange depend on governance and data quality at entry points.]
- **AI-assisted exception triage:** [Speculation: potential to prioritize exceptions, but performance claims vary by vendor and are rarely independently benchmarked.]
- **Patient-specific therapies:** Autologous cell and gene therapies need a **chain of identity** (link between patient and product) and **chain of custody** (continuous custody and condition records) rather than pack serialization alone. [Inference: practices vary by product and sponsor.]

### Limitations and Risks

- A serial record shows that a code is valid and unused, not that the contents are genuine.
- Different regimes require different codes and data flows, so one global code and one global system rarely suffice.
- Compliance costs fall heavily on small organizations, which is why regulators grant exemptions and extensions, as FDA has done for small dispensers.
- Dates change. Several mandates have been postponed or extended, so projects must track official sources.
- Data quality drives operational success. Perfect serialization on the line still fails if master data or partner connections are wrong.

### Worked Example: Contract-Manufactured Tablet for US and EU Markets

**Setup (hypothetical):** A holder (focal company) contracts a packager (Tier 1) to produce a batch of 1,200,000 packs. A 3PL and wholesalers handle distribution.

**Step 1: Master data.** The US pack uses an NDC-based GTIN. The EU pack uses a different GTIN or national code and differs in labeling. Separate batches or pack runs are planned for each market.

**Step 2: Serial allocation.** The holder allocates 1,230,000 serials (2.5% buffer) to the packager's site.

**Step 3: Line execution.** The packager commissions 1,196,400 good packs, rejects and destroys 3,600 and returns 30,000 unused serials.

| Reconciliation item | Quantity |
| --- | --- |
| Allocated serials | 1,230,000 |
| Commissioned good packs | 1,196,400 |
| Rejected and destroyed | 3,600 |
| Returned unused | 30,000 |
| Total accounted | $1{,}196{,}400 + 3{,}600 + 30{,}000 = 1{,}230{,}000$ |

The reconciliation balances, so variance is zero.

**Step 4: Aggregation.**

- 48 packs per case: $1{,}196{,}400 / 48 = 24{,}925$ cases.
- 40 cases per pallet: $24{,}925 / 40 = 623.125$, so 623 full pallets and one partial pallet of 5 cases.
- Pallet-level shipping records: 624 instead of 1,196,400 pack-level scans.

**Step 5: Data sharing.** The packager sends commissioning and aggregation events to the holder's enterprise platform. For the US batch, the holder sends transaction data and aggregation relationships to trading partners with each sale. For the EU batch, the holder uploads identifiers to the European Hub.

**Step 6: Exception.** A wholesaler receives a pallet and one case scan fails to match the data. The case is quarantined. Investigation shows the case was received before its data arrived. Data is released, and the case is accepted. The wholesaler records the event as a timing exception, not a suspect product. If verification had failed with the manufacturer, the product would have been treated as suspect.

**Step 7: Dispense (EU).** A pharmacy scans a pack. The national system confirms the identifier is active, and the pharmacy decommissions it and dispenses. A second scan of a copied code returns "already decommissioned", which raises an alert.

### Checkpoints

1. **What is the difference between serialization and track and trace?**

   *Serialization gives each pack a unique identifier applied to the pack. Track and trace uses those identifiers to record and follow movements.*
2. **Calculate the check digit of a GTIN whose first 13 digits are `0031234567890`.**

   *The weighted sum is 94, so the check digit is $(10 - 4) \bmod 10 = 6$.*
3. **In the DSCSA model, where is track and trace data stored?**

   *With the trading partners, exchanged peer to peer. There is no central government repository.*
4. **Which actor decommissions a pack in the EU model?**

   *Normally the pharmacy or hospital at the point of dispense, and in specified cases the wholesaler.*
5. **A pallet has 30 cases of 60 packs. How many pack scans does aggregation with inference avoid?**

   *The pallet holds $30 \times 60 = 1{,}800$ packs. One pallet scan replaces 1,800 scans, avoiding 1,799 scans.*
6. **Why does the small-dispenser determination date of 27 November 2026 matter?**

   *FDA decides small-dispenser status by the number of full-time pharmacists and pharmacy technicians the owning company has as of that date. Dispensers that qualify are exempt from certain enhanced requirements until 27 November 2027.*
7. **Why can sequential serial numbers be a problem?**

   *Knowing one valid serial reveals the next, making it easier for counterfeiters to produce plausible codes. Randomization makes the probability of a successful guess very small.*

**Conclusion**

Serialization and track and trace mandates convert authenticity and traceability goals into design requirements: every saleable pack carries a unique, readable identifier, and supply chain partners exchange or verify data according to the architecture chosen by each regulator. The US distributed exchange model, the EU verify-at-dispense model and national repository models differ in who holds data and who reports, so global companies run market-specific identifiers and connections. Successful programs combine accurate master data, reliable line equipment, aggregation, standards-based data exchange (EPCIS), clear exception handling and contracts that carry obligations through every tier. Because dates, exemptions and national rules change frequently, a regulatory watch process is part of the architecture.

**Related Topics**

- GS1 standards for healthcare (GTIN, SGTIN, SGLN, Digital Link)
- EPCIS 2.0 implementation and Core Business Vocabulary
- Verification Router Services and trading partner onboarding
- Serialization for contract manufacturing and 3PL operations
- Aggregation line design and rework procedures
- Computerized system validation for serialization platforms
- UDI and EUDAMED data management for medical devices
- Cold chain monitoring and sensor data for biologics
- Chain of identity and chain of custody for cell and gene therapies
- Recall management using serialized data