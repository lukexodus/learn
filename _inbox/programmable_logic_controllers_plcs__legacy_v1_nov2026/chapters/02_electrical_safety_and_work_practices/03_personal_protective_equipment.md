## Personal Protective Equipment


### Overview and Scope

**Personal protective equipment (PPE)** is the equipment a worker wears or uses to reduce the severity of injury from a hazard that has not been eliminated. In electrical work, PPE protects against two main hazards:

- **Electric shock**, which is current flowing through the body.
- **Arc flash**, which is a release of thermal energy from an electric arc. Its *incident energy* is the heat energy received at a given working distance, measured in cal/cm² (1 cal/cm² = 4.184 J/cm²).

PPE is the **last** layer in the hierarchy of risk controls. Elimination (de-energizing and verifying absence of voltage), substitution, engineering controls, awareness measures and administrative controls all come before it. PPE does not prevent an arc flash or a shock event. It reduces injury severity, and it can fail if it is wrong for the hazard, damaged, poorly fitted or used incorrectly.

For PLC and control-system personnel, PPE decisions come up whenever work is done inside energized enclosures: troubleshooting a 480 V motor starter, opening a panel door with live parts behind it, measuring voltages at a VFD, or replacing a fuse in a control panel that also holds a 24 VDC PLC.

> **Version note:** Section and table numbers follow recent NFPA 70E editions and may be renumbered in the edition adopted at your site. Behavior of specific products varies by manufacturer, so always read the product label, tag and instructions.

---

### Regulatory and Standards Framework

| Source | Relevance to PPE |
| --- | --- |
| **OSHA 29 CFR 1910.132** | General PPE requirements: hazard assessment and certification, selection, employee training, payment responsibility |
| **OSHA 29 CFR 1910.137** | Electrical protective equipment (insulating gloves, sleeves, blankets, covers, matting): design, in-service care and periodic testing |
| **OSHA 29 CFR 1910.335** | Safeguards for personnel protection when working on or near exposed energized parts |
| **NFPA 70E, Article 130 (esp. 130.7)** | Selection and use of PPE and other protective equipment for electrical hazards, including arc-rated clothing, insulating gloves and PPE categories |
| **ASTM standards** | Test methods and specifications for arc ratings and for electrical insulating products (see table below) |
| **ANSI/ISEA Z87.1, Z89.1, ISEA 125** | Eye and face protection, head protection, and conformity assessment of safety equipment |
| **IEC 61482 series, IEC 60900, IEC 60903** | International arc testing of protective clothing, insulated hand tools and insulating gloves; common in equipment sold outside North America |

#### Key ASTM and Related Standards

| Standard | Subject |
| --- | --- |
| ASTM F1959/F1959M | Test method for determining the arc rating of materials for clothing |
| ASTM F1506 | Performance specification for flame-resistant, arc-rated textile materials for electrical workers' apparel |
| ASTM F1891 | Arc- and flame-resistant rainwear |
| ASTM F2178 | Determining the arc rating and standard specification for face protective products |
| ASTM F2675 | Determining arc ratings of hand protective products |
| ASTM F2621 | Response characteristics and design integrity of arc-rated finished products |
| ASTM F1958/F1958M | Ignitability of non-arc-rated materials by arc exposure (used to evaluate underlayers) |
| ASTM D120 | Rubber insulating gloves |
| ASTM F496 | In-service care of insulating gloves and sleeves |
| ASTM F696 | Leather protectors for rubber insulating gloves |
| ASTM D1051 | Rubber insulating sleeves |
| ASTM D1048 / D1049 / D1050 | Rubber insulating blankets, covers and line hose |
| ASTM D178 | Rubber insulating matting |
| ASTM F1236 | Guide to visual inspection of electrical protective rubber products |
| ASTM F2413 | Performance requirements for protective footwear, including electrical hazard (EH) rating |
| ASTM F1505 | Insulated hand tools |
| ASTM F3050 | Guide for evaluating quality systems and conformity assessment programs for PPE |
| NFPA 2112 | Flame-resistant garments for flash fire protection (a different hazard from arc flash) |

---

### 2027 Edition Developments Affecting PPE

The 2027 edition of NFPA 70E is reported to be the current edition. Several changes are relevant to PPE programs:

- Self-declaration backed by a supplier's declaration of conformity was removed as a method of conformity assessment in the section on PPE standards. [ecmag](https://www.ecmag.com/magazine/articles/article-detail/changes-to-article-130--2027-nfpa-70e-update--part-2)
- The required PPE marking information gained a new item identifying the conformity assessment method used, which helps purchasers make informed decisions. [ecmag](https://www.ecmag.com/magazine/articles/article-detail/changes-to-article-130--2027-nfpa-70e-update--part-2)
- The option to rely solely on a supplier's declaration to demonstrate that arc-rated PPE complies has been removed, reinforcing more robust verification expectations. [buildersbook](https://www.buildersbook.com/nfpa-70e-standard-for-electrical-safety-in-the-workplace.html)
- Other reported 2027 changes include a new additional-person requirement for certain energized work and a new article on DC electrical hazards. [Unverified] The exact trigger conditions and wording should be confirmed in the licensed text. [brainfiller](https://brainfiller.com/classes/2027-nfpa-70e-major-changes/)

Background: A conformity assessment requirement for PPE was added in the 2018 edition, based on ANSI/ISEA 125. The 2027 revision tightens how that conformity is demonstrated. [electricalindustry](https://electricalindustry.ca/latest-articles/4296-the-10-most-important-changes-in-the-2018-nfpa-70e-standard-part-2/)

**Practical implications for purchasing:**

1. Require suppliers to identify the conformity assessment method used for each arc-rated product.
2. Prefer products certified or verified by an accredited third party under a recognized program (for example, one built on ANSI/ISEA 125 or ASTM F3050).
3. Keep documentation (labels, certificates, test reports) in the electrical safety program records.
4. Re-evaluate existing clothing stock against the current edition's marking and conformity expectations.

---

### How PPE Is Selected

PPE selection for electrical work follows from the risk assessment:

1. **Identify the task and equipment** (voltage, equipment type, condition).
2. **Shock risk assessment:** determine the limited and restricted approach boundaries and the voltage-rated protective equipment needed.
3. **Arc flash risk assessment:** determine whether an arc flash hazard exists, the **arc flash boundary** (the distance at which incident energy equals 1.2 cal/cm², the onset of a second-degree burn on unprotected skin) and the incident energy or PPE category.
4. **Select PPE** using one of two methods, and do not mix them on the same piece of equipment [version-dependent]:
   - **Incident energy analysis method:** PPE arc rating must meet or exceed the calculated incident energy at the working distance.
   - **PPE category method:** use the task tables to obtain a PPE category (1 to 4) with a minimum arc rating.
5. **Verify fit, condition and compatibility** of the complete ensemble.
6. **Document** in the job briefing and, where applicable, the energized work permit.

Where the incident energy is below 1.2 cal/cm², no arc-rated PPE is required, which is why the former hazard/risk category 0 was eliminated from the tables. Other protective measures (safety glasses, insulating gloves for shock) may still apply. [aiha](https://synergist.aiha.org/Assessing-Risk-with-NFPA-70E)

Selection criterion in symbols:

$$AR_{system} \ge E_{i}$$

where $AR_{system}$ is the arc rating of the complete worn ensemble in cal/cm² and $E_i$ is the incident energy at the working distance.

```mermaid
flowchart TD
    A["Task and equipment identified"] --> B["Shock risk assessment"]
    A --> C["Arc flash risk assessment"]
    B --> D["Select voltage-rated gloves, tools and barriers"]
    C --> E{"Arc flash hazard exists?"}
    E -->|"No: below 1.2 cal/cm2"| F["Basic PPE: eyes, hearing, shock protection as needed"]
    E -->|"Yes"| G{"Assessment method"}
    G -->|"Incident energy analysis"| H["Arc rating must be at least the incident energy"]
    G -->|"PPE category method"| I["Category 1-4 minimum arc rating"]
    H --> J["Select clothing system, face and head protection, hands, feet, hearing"]
    I --> J
    D --> K["Verify fit, condition, markings and conformity"]
    F --> K
    J --> K
    K --> L["Job briefing and permit as required"]
    L --> M["Don PPE, inspect, perform task"]
    M --> N["Doff, clean, inspect, store, record"]
```

---

### Arc-Rated Clothing

#### Arc Rating Basics

An **arc rating** is the measured performance of a fabric or system when exposed to a laboratory arc, per ASTM F1959. It is reported in cal/cm² as one of two values:

- **ATPV (arc thermal performance value):** the incident energy that gives a 50% probability that enough heat passes through the material to cause a second-degree burn.
- **EBT (energy of breakopen threshold):** the incident energy at which there is a 50% probability that the material will break open (hole formation).

The label reports ATPV or EBT, with the lower of the two applying when both are measured. A 50% probability point means arc rating is not a guarantee of burn-free survival. Wearers can still sustain curable burns, and PPE gives no protection against blast pressure or flying debris.

#### Arc-Rated (AR) versus Flame-Resistant (FR)

These terms are not interchangeable:

- **Flame-resistant (FR)** clothing resists ignition and self-extinguishes, but may carry no tested arc rating.
- **Arc-rated (AR)** clothing has been tested and carries a rating in cal/cm². Only AR clothing counts as electrical arc flash PPE.
- NFPA 70E has long stated that clothing used as PPE must be certified arc-rated, not merely flame-resistant. [mersen](https://ep-ca.mersen.com/sites/mersen_ca/files/2018-11/TT-SCN4-Significant-Changes-to-the-NFPA-70E-Standard-2012-Edition-Tech-Topic.pdf)
- Flash fire garments meeting NFPA 2112 address a different hazard, and are acceptable as arc flash PPE only when they also carry the required arc rating and conformity marking.

#### Fabric Technologies

| Type | Description | Notes |
| --- | --- | --- |
| **Inherently FR fibers** | Aramids, modacrylic blends, PBI | Protection is part of the fiber and cannot wash out |
| **Treated cotton or cotton blends** | Chemically treated to be flame-resistant | Care instructions must be followed to preserve treatment |
| **Arc flash suits** | Multi-layer garments with hood | Used for higher incident energy; heavy and heat-stress prone |

#### Layering

Layering raises protection, but the rating of a layered system must be established by testing of the combination or taken from the manufacturer's tested ensemble. It is **not** the arithmetic sum of individual layer ratings.

Rules of thumb drawn from the standard:

- The rating of a clothing system cannot be increased by adding non-arc-rated clothing. [mersen](https://ep-ca.mersen.com/sites/mersen_ca/files/2018-11/TT-SCN4-Significant-Changes-to-the-NFPA-70E-Standard-2012-Edition-Tech-Topic.pdf)
- Underlayers (T-shirts, base layers, socks) should be **non-melting**: arc-rated undergarments or untreated natural fibers such as cotton, wool or silk are generally acceptable. Fabrics that melt (nylon, polyester, polypropylene, spandex, acetate) must not be worn alone or as underlayers where they could melt onto skin.
- Clothing must be worn **closed** (buttoned or zipped, cuffs and collar fastened) and sized so garments overlap without gaps; shirt tails tucked in; trouser cuffs worn over boots.
- Garments made of non-arc-rated materials should not be worn over arc-rated clothing, because they can ignite and burn.

#### Typical Rating Ranges

Ratings differ by fabric weight, construction and manufacturer, so always use the label on the actual garment. As broad, illustrative ranges:

| Garment Type | Illustrative Range |
| --- | --- |
| Single-layer shirts, pants, coveralls | roughly 4–12 cal/cm² |
| Layered jacket and bib systems | roughly 12–40 cal/cm² |
| Arc flash suits | roughly 25–100+ cal/cm² |

---

### PPE Categories and Minimum Arc Ratings

When the PPE category method is used, each category corresponds to a minimum arc rating:

| PPE Category | Minimum Arc Rating |
| --- | --- |
| 1 | 4 cal/cm² |
| 2 | 8 cal/cm² |
| 3 | 25 cal/cm² |
| 4 | 40 cal/cm² |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="Minimum arc rating by PPE category (svg_diagram)">
<title>Minimum Arc Rating by PPE Category (svg_diagram)</title>
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Minimum Arc Rating by PPE Category (svg_diagram)</text>
<line x1="70" y1="300" x2="590" y2="300" stroke="#333333" stroke-width="2" />
<line x1="70" y1="90" x2="70" y2="300" stroke="#333333" stroke-width="2" />
<text x="22" y="195" font-family="Arial, sans-serif" font-size="12" fill="#333333" transform="rotate(-90 22 195)" text-anchor="middle">Minimum arc rating (cal/cm2)</text>
<line x1="70" y1="294" x2="590" y2="294" stroke="#d9822b" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="585" y="288" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#8a4b08">1.2 cal/cm2: second-degree burn onset</text>
<rect x="110" y="280" width="80" height="20" fill="#63b3ed" stroke="#2b6cb0" />
<text x="150" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">4</text>
<text x="150" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Category 1</text>
<rect x="230" y="260" width="80" height="40" fill="#4299e1" stroke="#2b6cb0" />
<text x="270" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">8</text>
<text x="270" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Category 2</text>
<rect x="350" y="175" width="80" height="125" fill="#ed8936" stroke="#9c4221" />
<text x="390" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">25</text>
<text x="390" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Category 3</text>
<rect x="470" y="100" width="80" height="200" fill="#e53e3e" stroke="#822727" />
<text x="510" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">40</text>
<text x="510" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Category 4</text>
<text x="320" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Bars drawn to scale (5 px per cal/cm2). Ratings are minimums from the PPE category method.</text>
</svg>

#### Typical Ensemble by Category (Illustrative)

| Component | Category 1 | Category 2 | Category 3 | Category 4 |
| --- | --- | --- | --- | --- |
| Arc-rated shirt and pants, or coverall | Yes | Yes | Layered system or suit | Layered system or suit |
| Face and head protection | Arc-rated face shield with wrap-around guarding (or hood) | Arc-rated face shield with balaclava, or arc flash hood | Arc flash suit hood | Arc flash suit hood |
| Hard hat | Yes | Yes | Yes | Yes |
| Safety glasses | Yes | Yes | Yes | Yes |
| Hearing protection | Ear canal inserts | Ear canal inserts | Ear canal inserts | Ear canal inserts |
| Hands | Leather or insulating gloves as the task requires | Leather or insulating gloves as the task requires | Arc-rated or insulating gloves with protectors | Arc-rated or insulating gloves with protectors |
| Footwear | Heavy-duty leather | Heavy-duty leather | Heavy-duty leather | Heavy-duty leather |

> The exact required items, exceptions, "as needed" entries and footnotes differ by edition and equipment. Confirm against the table in the edition in force before issuing PPE.

---

### Head, Face and Eye Protection

| Item | Requirements and Notes |
| --- | --- |
| **Arc-rated face shield** | Tested per ASTM F2178 and rated in cal/cm². Must provide wrap-around coverage of face, chin, forehead, ears and neck, usually combined with an arc-rated balaclava or a head cover to protect the neck and head. Anti-fog and anti-scratch coatings help maintain visibility |
| **Arc flash hood** | Part of an arc flash suit; gives full head and neck coverage with a rated viewing window; may include a ventilation fan for heat stress |
| **Hard hat** | Non-conductive, ANSI/ISEA Z89.1 Class E (rated for 20,000 V test voltage) is typical for electrical work. Arc-rated liners or covers are used where the category requires |
| **Safety glasses** | ANSI/ISEA Z87.1 with side protection, worn under the face shield for secondary eye protection; metal-framed glasses should be avoided around exposed energized parts |
| **Balaclava** | Arc-rated, non-melting; completes neck and head coverage when a face shield alone leaves gaps |

---

### Hand and Arm Protection

#### Rubber Insulating Gloves

Rubber insulating gloves protect against **shock** and are classified by the maximum AC voltage they may be used at:

| Class | Proof-Test Voltage (AC, approx.) | Maximum Use Voltage (AC) |
| --- | --- | --- |
| 00 | 2,500 V | 500 V |
| 0 | 5,000 V | 1,000 V |
| 1 | 10,000 V | 7,500 V |
| 2 | 20,000 V | 17,000 V |
| 3 | 30,000 V | 26,500 V |
| 4 | 40,000 V | 36,000 V |

Selection rule:

$$V_{max,use} \ge V_{system,max}$$

where $V_{system,max}$ is the highest voltage the gloves could encounter. For a nominal 480 V system, a Class 00 glove (500 V maximum use) leaves almost no margin, so Class 0 is commonly chosen [Inference: conservative practice, not a mandatory rule].

Other glove attributes:

- **Type I** gloves are non-ozone-resistant; **Type II** are ozone-resistant.
- Special-property categories (such as A, H, Z, M, C) indicate resistance to acid, oil, ozone, mechanical damage and cold.
- Gloves carry a color-coded label showing class, type, size, manufacturer and test date.

#### Leather Protectors

Leather protectors (ASTM F696) are worn **over** rubber insulating gloves to guard against cuts, abrasion and punctures that would otherwise compromise insulation. They also contribute to arc flash hand protection when used in combination with insulating gloves. Limited exceptions to the protector requirement exist for lower-class gloves under specific conditions, so verify them in the current edition before omitting protectors.

#### Arc-Rated Gloves

Arc-rated gloves (ASTM F2675) are specified where the PPE category or incident energy requires them. Insulating gloves provide shock protection but are not, on their own, arc-rated. Heavy-duty leather gloves are accepted for hand protection in some task and category combinations without separate arc ratings, depending on edition and footnotes [version-dependent].

#### Insulating Sleeves

Rubber insulating sleeves (ASTM D1051) extend shock protection over the arms when reaching into equipment with exposed energized parts, and use the same class designations.

#### Inspection and Testing of Insulating Gloves and Sleeves

**Before every use**, inspect and test:

1. **Visual inspection:** look for cuts, punctures, embedded material, ozone cracking, chemical damage, swelling, tackiness, hardening and discoloration. Stretch small areas gently to expose hidden cracks.
2. **Air test:** roll the cuff toward the palm to trap air, or use a glove inflator, and check for leaks by listening, feeling and observing.
3. **Check the markings:** class, size, test date and that the gloves match the voltage.

**Periodic electrical retesting:** insulating gloves must be retested by an approved laboratory at intervals set by the governing standards and OSHA. A widely applied interval is within about six months of issue, and gloves not issued within about twelve months of testing must be retested before issue [verify the exact intervals in ASTM F496 and 29 CFR 1910.137]. Gloves failing inspection or testing must be removed from service and destroyed or marked and quarantined as the program specifies.

**Care and storage:**

- Store in a glove bag or box, right side out, uncreased and uncrushed, away from heat, direct sunlight, ozone sources, oil and chemicals.
- Never fold or hang gloves over sharp edges.
- Wash with mild soap and water per manufacturer instructions.
- Do not carry gloves loose in toolboxes.

---

### Foot Protection

- **Heavy-duty leather work shoes or boots** are the baseline for electrical work in arc flash categories. Footwear should not melt or ignite readily.
- **Electrical hazard (EH)–rated footwear** per ASTM F2413 provides secondary protection against accidental contact with live circuits through non-conductive soles. EH footwear is not a substitute for insulating gloves or tools.
- **Dielectric overshoes** may be specified for voltage-rated work such as stepping on or near energized floors or mats.
- Keep soles dry and free of embedded metal; wet or damaged EH boots lose protection.
- Metal toe caps are acceptable only when the footwear is EH-rated and the employer's program permits.

---

### Hearing Protection

An arc event produces a pressure wave and very high sound levels, commonly cited as reaching or exceeding 140 dB. Hearing protection reduces injury from the blast but does not eliminate it.

- Use **ear canal inserts** (foam or molded plugs), which fit under hoods and face shields. Muffs may interfere with hoods, so they are less commonly used.
- Inserts should be non-metallic and non-conductive. Avoid cords with conductive elements near exposed energized parts.

---

### Other Protective Equipment (Beyond Worn PPE)

NFPA 70E also covers "other protective equipment" that isolates the worker from the hazard:

| Equipment | Purpose | Standard |
| --- | --- | --- |
| Insulating blankets, covers, line hose | Cover adjacent energized parts so accidental contact cannot occur, a common technique inside crowded control panels | ASTM D1048, D1049, D1050 |
| Insulating matting | Insulated standing surface in front of equipment | ASTM D178 |
| Insulated hand tools | Screwdrivers, pliers, wrenches insulated for live work (commonly rated 1,000 V AC) | ASTM F1505; IEC 60900 |
| Insulating (live-line) tools | Hot sticks and extension tools that keep hands away from hazards | ASTM F711 for fiberglass sticks |
| Non-conductive ladders | Fiberglass ladders around energized equipment | Manufacturer and ladder standards |
| Barricades, signs, tapes, cones | Restrict access and warn unqualified persons | Employer program and signage standards |
| Voltage detectors and test instruments | Detect or verify voltage; instruments must be rated for the category and voltage | IEC 61010 categories |
| Temporary protective grounds | Protect against inadvertent re-energization and induced voltage | ASTM F855 |

A non-contact voltage detector is useful as a preliminary check. It is generally not treated as a replacement for testing with an adequately rated contact meter in the process of verifying absence of voltage [best-practice guidance].

---

### Selection Examples

**Example 1: Incident Energy Analysis**

A motor control center bucket label shows an incident energy of $6.3\ \text{cal/cm}^2$ at a working distance of 455 mm and an arc flash boundary of 900 mm. A technician proposes to wear:

| Item | Label Rating |
| --- | --- |
| Arc-rated shirt | 6 cal/cm² |
| Arc-rated pants | 9 cal/cm² |
| Arc-rated face shield with balaclava | 12 cal/cm² |

Evaluation:

$$AR_{system} = \min(6,\ 9,\ 12) = 6\ \text{cal/cm}^2 < 6.3\ \text{cal/cm}^2$$

The shirt is the limiting element, so the ensemble is **not acceptable**. Substituting a shirt rated 8 cal/cm² or higher gives $AR_{system} = 8 \ge 6.3$, so the ensemble is acceptable. Because the rating is a 50% probability threshold and does not include a built-in margin, many programs select a rating comfortably above the calculated value [Inference: program-specific practice].

**Output**

| Configuration | System Rating | Result |
| --- | --- | --- |
| Shirt 6 / Pants 9 / Face shield 12 | 6 cal/cm² | Not acceptable |
| Shirt 8 / Pants 9 / Face shield 12 | 8 cal/cm² | Acceptable |

**Example 2: PPE Category Method for a PLC Troubleshooting Task**

A technician must measure voltage at the line-side terminals of a 480 V VFD inside a control panel while it is energized. The risk assessment identifies the equipment as properly installed and maintained with parameters within the table assumptions, and the table assigns **Category 2** for the task.

Required ensemble (illustrative):

- Arc-rated shirt and pants (or coverall), minimum **8 cal/cm²**, worn closed
- Arc-rated face shield with wrap-around guarding plus arc-rated balaclava, or an arc flash hood, rated at least 8 cal/cm²
- Hard hat (Class E) and safety glasses under the face shield
- Ear canal hearing inserts
- Class 0 rubber insulating gloves (480 V nominal system) with leather protectors, inspected and air-tested
- Heavy-duty leather EH-rated boots
- Non-melting underlayers; no metal jewelry or watch
- Rated meter (CAT III or CAT IV, as appropriate), fused insulated leads, insulated tools and insulating blankets over adjacent live parts
- Job briefing completed, access restricted, and any additional person or permit required by the program in place

If the VFD fed from a 24 VDC PLC panel shares an enclosure with the 480 V parts, the PPE decision follows the **highest-hazard exposure** within reach, not the lowest-voltage circuit being tested.

---

### PLC-Relevant Task Mapping

| Task | Typical Hazards | PPE and Protective Considerations |
| --- | --- | --- |
| Replacing an I/O module after full lockout and verification | Residual stored energy, foreign voltage | Safety glasses; verify absence of voltage; PPE for arc flash is not required once an electrically safe work condition is verified, but wear PPE while verifying |
| Measuring 24 VDC at sensor terminals in a panel containing 480 V conductors | Accidental contact with adjacent high-voltage parts | Insulating blankets over live parts; insulated tools; arc-rated PPE as determined for the 480 V exposure |
| Opening a hinged door or cover on energized equipment | Arc flash if an internal fault occurs during door operation | PPE per the equipment-operation entry for the task and equipment condition |
| Troubleshooting a VFD or motor starter energized | Shock and arc flash | Arc-rated clothing and face protection, insulating gloves with protectors, rated meter |
| Replacing a control fuse on an energized circuit | Shock, arc flash | Insulated fuse puller, insulating gloves, arc-rated PPE per assessment |
| Infrared thermography through an IR window | Low if enclosure stays closed | Safety glasses; PPE per procedure if covers must be opened |

**ESD (electrostatic discharge) protection versus electrical PPE:** Wrist straps and ESD mats used when handling PLC modules reduce static damage to electronics. They are not shock protection, and conductive wrist straps must not be worn when working on energized circuits above the low voltage the manufacturer permits [follow the manufacturer's instructions].

---

### Fit, Comfort and Human Factors

- **Heat stress:** Layered arc-rated clothing and suits raise body temperature; limit duration, provide breaks, hydration and ventilation (such as hood fans).
- **Visibility and dexterity:** Face shields and thick gloves reduce vision and fine motor control. Choose the lowest PPE that meets the assessed requirement, and add lighting. Over-specifying PPE can create other hazards.
- **Sizing:** Provide a range of sizes, including for smaller wearers; poorly fitted clothing leaves gaps or snags on equipment.
- **Compatibility:** Verify that hard hats, hoods, glasses and hearing protection work together without compromising any element.
- **Accessibility:** Keep PPE storage near the equipment so it is actually used.

---

### Care, Maintenance and Retirement

| Item | Practice |
| --- | --- |
| **Arc-rated clothing** | Launder per the manufacturer's instructions; avoid bleach and fabric softeners where the manufacturer prohibits them; do not dry-clean unless permitted; inspect after each wash |
| **Contamination** | Remove from service garments contaminated with grease, oil, solvents or other flammable substances unless the manufacturer states they can be properly cleaned |
| **Repairs** | Use only arc-rated patches, thread and components approved by the manufacturer |
| **Inspection** | Check for holes, tears, thin spots, frayed edges, broken zippers or snaps, and damaged labels; garments with an unreadable arc rating label should not be used for arc flash protection |
| **Face shields and hoods** | Check for cracks, scratches, discoloration and delamination; replace per manufacturer guidance |
| **Rubber goods** | Inspect and air-test before every use; follow retest intervals; store properly |
| **Records** | Track issue dates, test dates, laundering and retirement |

---

### Employer and Worker Responsibilities

- **Hazard assessment and certification:** The employer must assess the workplace to determine whether hazards require PPE and certify in writing that the assessment was performed (29 CFR 1910.132(d)).
- **Training:** Workers must be trained on when PPE is necessary, what PPE is required, how to put it on, take it off, adjust and wear it, its limitations, and its proper care, maintenance, useful life and disposal (29 CFR 1910.132(f)).
- **Provision and payment:** The employer generally provides and pays for required PPE, subject to specific exceptions in 29 CFR 1910.132(h) [verify current exceptions].
- **Workers:** Use PPE as trained, inspect it before use, report damage, and never modify or substitute items.
- **Host and contract employers:** Contractors entering a site should confirm PPE requirements and share hazard information before work begins.

---

### Common Mistakes

| Mistake | Correction |
| --- | --- |
| Treating "FR" as equal to "arc-rated" | Use only garments with an arc rating label |
| Adding up the ratings of layers | System ratings come from tested combinations |
| Wearing synthetic undergarments | Use non-melting underlayers |
| Using a glove class with no margin | Select a class whose maximum use voltage exceeds the system's highest voltage |
| Skipping glove air tests or ignoring retest dates | Inspect and test before every use; follow retest intervals |
| Selecting PPE for the 24 V circuit only | Select for the highest-hazard exposure within reach |
| Mixing PPE category tables with incident energy values for the same equipment | Use one method per piece of equipment |
| Trusting PPE as the primary control | De-energize first; use PPE as the last layer |
| Ignoring conformity marking | Verify the conformity assessment method on purchased PPE |
| Over-layering for comfort-neglected tasks | Choose PPE that meets the assessed requirement without creating heat or vision hazards |

---

**Key Points**

- PPE reduces injury severity from shock and arc flash but does not prevent the event, and it is the last layer in the hierarchy of risk controls.
- Arc flash PPE must be **arc-rated**; flame-resistant alone is not sufficient.
- The arc rating of the worn system must meet or exceed the incident energy at the working distance, or the minimum rating of the assigned PPE category (4, 8, 25 or 40 cal/cm²).
- Layered system ratings are determined by testing, not by addition, and underlayers must not melt.
- Rubber insulating gloves are selected by class, worn with leather protectors, and must be inspected, air-tested and periodically retested.
- The 2027 edition removes self-declaration by supplier's declaration of conformity as a conformity assessment method and adds the conformity assessment method to required PPE marking. [ecmag](https://www.ecmag.com/magazine/articles/article-detail/changes-to-article-130--2027-nfpa-70e-update--part-2)
- Training, inspection, care, storage and recordkeeping are as important as selecting the right equipment.

**Conclusion**

Effective PPE use in PLC and control-panel work depends on a chain of decisions: assess the hazard, choose the method, select equipment whose rating covers the assessed exposure, verify that the equipment is conforming, inspected and properly fitted, and use it as the last line of defense after elimination and engineering controls.

**Related Topics**

- Arc flash risk assessment and incident energy analysis (IEEE 1584)
- PPE category tables and task-based selection
- Electrically safe work condition and lockout/tagout
- Approach boundaries and shock risk assessment
- Insulated tools and test instruments (CAT ratings)
- Conformity assessment of PPE (ANSI/ISEA 125 and ASTM F3050)
- Heat stress management for arc-rated PPE users
- Hazard assessment and PPE certification under OSHA 1910.132
- Engineering controls for incident energy reduction
- Emergency response, release methods and burn first aid