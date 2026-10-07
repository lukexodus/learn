## Allergen and Cross-Contamination Control in Tooling Design


### Scope and Definitions

This reference covers how end-effectors, format parts, vacuum paths, tool changers, and supporting handling hardware are designed, selected, segregated, cleaned, verified, and controlled so that they do not transfer unwanted material between products. The main contexts are food and beverage (food allergens, microbial and foreign-material control) and pharmaceutical or nutraceutical packaging (active ingredient carryover, sensitizing and potent compounds, and mix-ups).

| Term | Meaning |
| --- | --- |
| Food allergen | A food protein capable of triggering an immune-mediated adverse reaction in sensitized people. Regulations name specific allergen groups for mandatory labeling. |
| Cross-contact | Unintentional transfer of an allergenic food or its protein into a food that does not intentionally contain it. Often used in food-allergen regulation. Many sources also say "allergen cross-contamination." |
| Cross-contamination | A broader term for the unintended transfer of biological (microbial), chemical, physical, or product-related contaminants from one source to another. |
| Carryover | Residue of a previous product remaining on equipment and entering the next product. |
| Mix-up | Wrong component, label, film, or product entering a pack. In allergen control this is a major cause of undeclared allergens. |
| Precautionary allergen labeling (PAL) | Voluntary "may contain" style statements about unintended allergen presence. Practices and regulations vary by jurisdiction. |
| Reference dose | A dose of allergenic protein used to set action levels. Examples are the ED05, the dose estimated to produce a reaction in about 5 percent of the allergic population, used in frameworks such as VITAL. |
| Hygienic design | Design of equipment so that it can be cleaned to a defined level and does not harbor or release contaminants. |
| Change part (format part) | A tooling component swapped when the product or pack format changes. |
| Allergen changeover | The cleaning and verification procedure performed when switching to a product that must not contain an allergen present in the previous run. |
| PDE / ADE | Permitted (or acceptable) daily exposure. It is a health-based limit used in pharmaceutical shared-facility risk assessment. |
| MACO | Maximum allowable carryover. It is the largest mass of a previous product's residue that may transfer into the next product. |

Tooling can be a contamination vehicle in four ways:

1. **Retention:** residues remain in crevices, porous materials, and hollow sections.
2. **Transfer:** a contaminated surface contacts the next product.
3. **Dispersion:** air jets, vacuum exhaust, dust, and spray move particles to surfaces that were clean.
4. **Misidentification:** the wrong tool, label, or recipe is used.

Each design decision in this reference addresses at least one of these four.

**Key Points**

- Allergens are proteins. Heat, sanitizers, and ultraviolet light do not reliably remove or neutralize them, so control relies on physical removal (cleaning) or segregation.
- Cleaning is verified by tests, never assumed. Visual inspection is necessary but is not sufficient proof of allergen removal.
- The first design question is whether a tool can touch both allergenic and non-allergenic product. If it can, it must be hygienically designed and its cleaning validated. If it cannot be cleaned to a validated limit, it must be dedicated or redesigned.
- Porous, textured, hollow, or crevice-rich tooling is difficult to validate. Open-cell foam, fabric, and sponge-like parts should be avoided or treated as single-use items.
- Vacuum, compressed air, and exhaust paths are cross-contact routes that are easily overlooked.
- Digital controls (tool identity, cleaning status, recipe interlocks, label verification) reduce human error at changeover.
- Calculated limits are only as good as their assumptions (transfer fraction, serving size, reference dose). They set targets and do not guarantee freedom from contamination.

### Regulatory and Standards Framework (Indicative)

| Area | Reference | Relevance to tooling |
| --- | --- | --- |
| US allergen labeling | FALCPA (2004) and FASTER Act (2021) | Nine major allergens (milk, egg, fish, crustacean shellfish, tree nuts, peanuts, wheat, soybeans, sesame) must be declared |
| EU allergen labeling | Regulation (EU) No 1169/2011, Annex II | Fourteen allergen groups are subject to mandatory declaration |
| US food GMP and preventive controls | 21 CFR Part 117 | Requires preventive controls that address allergen cross-contact, as well as sanitary operations, cleaning, and cross-contact prevention in processes |
| Allergen management code | Codex CXC 80-2020 | Code of practice for food allergen management by food businesses |
| Food safety management | ISO 22000, ISO 22002-1, and GFSI-benchmarked schemes (BRCGS, SQF, FSSC 22000, IFS) | Require documented allergen management, segregation, cleaning validation, and verification |
| Machinery hygiene | EN 1672-2, ISO 14159, NSF/ANSI/3-A 14159-1 | Hygiene and cleanability requirements for machinery |
| Hygienic equipment guidance | EHEDG guidelines (for example Doc. 8 and Doc. 13), 3-A Sanitary Standards | Design criteria for cleanability |
| Food-contact materials | 21 CFR 177, Regulation (EC) 1935/2004, (EC) 2023/2006, (EU) 10/2011 | Compliance of polymers, elastomers, and coatings that touch food |
| Lubricants | NSF H1 registration, ISO 21469 | Lubricants with possible incidental food contact |
| Washdown rating | ISO 20653 (IP69K) | High-pressure, high-temperature water ingress protection |
| Compressed air quality | ISO 8573-1 and industry guidance such as BCAS | Particle, water, and oil classes for air that may contact product |
| Combustible dust | NFPA 652, ATEX Directive 2014/34/EU | Powder handling, dust collection, and equipment selection |
| Allergen thresholds | VITAL (Allergen Bureau), FAO/WHO expert consultations on food allergen risk assessment | Reference doses used to set action levels [verify current versions] |
| Pharmaceutical GMP (US) | 21 CFR Parts 210/211, including 211.42, 211.63, 211.67, 211.130 | Facility separation (including penicillin), equipment design, cleaning, and prevention of mix-ups in packaging |
| Pharmaceutical GMP (EU) | EU GMP Chapters 3 and 5 | Prevention of cross-contamination, with risk-based and health-based approaches |
| Health-based exposure limits | EMA guideline on shared facilities (PDE) | Toxicological basis for carryover limits |
| Quality risk management | ICH Q9(R1) | Risk assessment framework |
| Cleaning validation practice | EU GMP Annex 15, ISPE Risk-MaPP, PDA Technical Report 29 | Qualification and validation lifecycle |
| Robot safety | ISO 10218-1/-2, ISO/TS 15066 | Robot cell and collaborative operation |

Verify the current edition, jurisdictional scope, and customer or scheme requirements before relying on any item for a project.

### Contamination Pathways Through Tooling

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="Arial, sans-serif" font-size="12">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Allergen Cross-Contact Pathways Through Shared Tooling (svg_diagram)</text>
<rect x="25" y="95" width="200" height="110" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="125" y="122" text-anchor="middle" font-weight="bold">Run A</text>
<text x="125" y="144" text-anchor="middle">Allergen-containing</text>
<text x="125" y="162" text-anchor="middle">product (for example</text>
<text x="125" y="180" text-anchor="middle">milk, peanut, wheat)</text>
<rect x="350" y="80" width="200" height="140" fill="#fdf2d9" stroke="#b7791f" stroke-width="2" />
<text x="450" y="104" text-anchor="middle" font-weight="bold">Shared tooling</text>
<text x="450" y="128" text-anchor="middle">Gripper pads and cups</text>
<text x="450" y="148" text-anchor="middle">Vacuum lines and filters</text>
<text x="450" y="168" text-anchor="middle">Guides and starwheels</text>
<text x="450" y="188" text-anchor="middle">Tool changer and storage</text>
<text x="450" y="208" text-anchor="middle">Hollow parts, seals, fasteners</text>
<rect x="675" y="95" width="200" height="110" fill="#e8f5e9" stroke="#2e7d4f" stroke-width="2" />
<text x="775" y="122" text-anchor="middle" font-weight="bold">Run B</text>
<text x="775" y="144" text-anchor="middle">Product without that</text>
<text x="775" y="162" text-anchor="middle">allergen (or with a</text>
<text x="775" y="180" text-anchor="middle">different allergen profile)</text>
<line x1="225" y1="150" x2="348" y2="150" stroke="#c0392b" stroke-width="3" marker-end="url(#arw)" />
<text x="287" y="140" text-anchor="middle" font-size="11">residue</text>
<line x1="550" y1="150" x2="673" y2="150" stroke="#c0392b" stroke-width="3" marker-end="url(#arw)" />
<text x="612" y="140" text-anchor="middle" font-size="11">transfer</text>
<path d="M125 95 C 125 40, 775 40, 775 95" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="7 5" marker-end="url(#arw)" />
<text x="450" y="52" text-anchor="middle" font-size="11">airborne dust, aerosol, and exhaust air</text>
<rect x="270" y="250" width="360" height="34" fill="#eef2f7" stroke="#34495e" stroke-width="2" />
<text x="450" y="272" text-anchor="middle" font-size="11">Personnel, gloves, wipes, brushes, maintenance tools, rework</text>
<line x1="450" y1="250" x2="450" y2="222" stroke="#c0392b" stroke-width="2" marker-end="url(#arw)" />
<text x="450" y="304" text-anchor="middle" font-weight="bold">Controls that interrupt each pathway</text>
<rect x="25" y="315" width="200" height="72" fill="#ffffff" stroke="#34495e" stroke-width="2" />
<text x="125" y="337" text-anchor="middle" font-weight="bold">Design</text>
<text x="125" y="356" text-anchor="middle" font-size="11">Smooth, sealed, drainable,</text>
<text x="125" y="372" text-anchor="middle" font-size="11">no niches or porous parts</text>
<rect x="245" y="315" width="200" height="72" fill="#ffffff" stroke="#34495e" stroke-width="2" />
<text x="345" y="337" text-anchor="middle" font-weight="bold">Segregation</text>
<text x="345" y="356" text-anchor="middle" font-size="11">Dedicated or color-coded</text>
<text x="345" y="372" text-anchor="middle" font-size="11">tools, separate storage</text>
<rect x="465" y="315" width="200" height="72" fill="#ffffff" stroke="#34495e" stroke-width="2" />
<text x="565" y="337" text-anchor="middle" font-weight="bold">Cleaning</text>
<text x="565" y="356" text-anchor="middle" font-size="11">Validated dry or wet clean,</text>
<text x="565" y="372" text-anchor="middle" font-size="11">dry, inspect, release</text>
<rect x="685" y="315" width="200" height="72" fill="#ffffff" stroke="#34495e" stroke-width="2" />
<text x="785" y="337" text-anchor="middle" font-weight="bold">Verification</text>
<text x="785" y="356" text-anchor="middle" font-size="11">Swab or test kit, RFID status,</text>
<text x="785" y="372" text-anchor="middle" font-size="11">label vision check</text>
</svg>

| Pathway | Mechanism | Typical tooling elements | Primary controls |
| --- | --- | --- | --- |
| Direct surface contact | Residue on a gripper pad or guide transfers to the next unit | Pads, fingers, cups, chutes, conveyors, guides, starwheels | Hygienic materials and finish, validated cleaning, dedicated tooling |
| Vacuum or suction path | Product or dust is drawn into cups and tubing, then released onto later picks | Cups, hoses, ejectors, manifolds, filters | Inline filters, dedicated vacuum paths, replaceable hoses, cleaning or replacement schedule |
| Compressed air and blow-off | Jets resuspend dust and move residue to clean surfaces | Blow-off nozzles, ejector exhaust, air knives | Filtered or directed exhaust, avoid air-based cleaning near open product, servo-electric actuation |
| Airborne dust | Fine powders (flour, milk powder, ground nuts) settle on tooling | Open hoppers, pick heads, doors | Enclosures, local extraction, pressure and airflow management, zoning |
| Liquid and aerosol | Wash water and spray carry residue | Any surface during washdown | Controlled washdown sequence, drainage, drying, protection of clean equipment |
| Tool transfer | A tool used with allergenic product is reused on another line | Tool changers, storage racks, carts | Tool identity, segregated storage, cleaning status control |
| Hollow and crevice retention | Residue trapped in tubes, threads, seals, welds | Hollow frames, fasteners, O-ring grooves | Sealed or fully welded sections, sanitary fasteners, flush seals |
| People and cleaning tools | Hands, gloves, brushes, cloths carry residue | Cleaning kits, hand tools | Color-coded and dedicated cleaning tools, glove change rules |
| Maintenance | Parts, lubricants, and tools introduce or spread residues | Spares, hand tools, lubricants | Post-maintenance clean and verify, controlled spares, approved lubricants |
| Rework | Allergen-containing rework re-enters production | Rework hoppers and bins | Rework rules, labeling, segregation |
| Label and film mix-up | Wrong printed material or label | Label applicators, print and coding tooling | Line clearance, vision verification, reconciliation |

Undeclared allergens, often due to labeling errors and cross-contact, are widely reported as a leading cause of food product recalls [verify current statistics for your jurisdiction]. This is why label-handling tooling is part of the allergen control scope.

### Hazard Analysis and Risk Assessment for Tooling

#### Assessment Workflow

```mermaid
flowchart TD
    A["Allergen inventory and product allergen profiles"] --> B["Tooling inventory and contact classification"]
    B --> C["Map pathways: contact, air, vacuum, tool transfer, people"]
    C --> D{"Can this tooling touch both allergenic and non-allergenic product?"}
    D -->|No| E["Segregate by dedicated line or tooling set"]
    D -->|Yes| F{"Can it be cleaned to a validated limit?"}
    F -->|No| G["Redesign or dedicate the tooling"]
    F -->|Yes| H["Define cleaning level, drying, and release criteria"]
    G --> B
    E --> I["Verify and monitor"]
    H --> I
    I --> J["Review on change, complaint, or adverse trend"]
```

#### Hygienic Zoning of Tooling

| Zone | Definition | Tooling examples | Design expectation |
| --- | --- | --- | --- |
| Zone 1 (product contact) | Surfaces that touch product, or from which material can drain or fall into product | Gripper pads, cups, nozzles, chutes, hoppers, guides | Highest. Non-porous hygienic materials, smooth finish, validated cleaning. |
| Zone 2 (near contact) | Surfaces that can transfer material to Zone 1 by drip, splash, or contact | Wrist, tool changer, cable carriers over conveyors | Hygienic design, sloped and drainable, cleanable, sealed |
| Zone 3 (remote) | Surfaces unlikely to contact product | Cabinets, base structures | General sanitary design, cleanable exterior |

Zone definitions and naming differ between guidelines, and a site may add an allergen-specific designation for areas where allergenic powders are open.

#### Risk Scoring

An FMEA-style ranking can prioritize tooling features for redesign or controls:

$$RPN = S \times O \times D$$

Where $S$ is the severity of the failure (for example, an undeclared allergen reaching a consumer), $O$ is the likelihood of occurrence, and $D$ is the difficulty of detecting the failure before release. Each factor is typically scored on a 1 to 10 scale. Severity for allergen failures is usually scored at or near the maximum, so a high RPN is driven by occurrence and detection, which are the variables that tooling design and verification can improve. Scoring scales are site-specific, and a high-severity item generally warrants action regardless of the numerical product.

### Hygienic Design Principles for Tooling

#### Application of Sanitary Design Principles

The ten principles of sanitary equipment design published by the American Meat Institute (and widely adopted in food manufacturing) translate into tooling rules as follows:

| Principle | Tooling application |
| --- | --- |
| Cleanable to a microbiological or defined level | Define the cleaning target (allergen, microbial, or both) and design parts that can reach it |
| Compatible materials | Materials must tolerate cleaning chemicals, temperature, and mechanical action, and comply with food-contact rules |
| Accessible for inspection, maintenance, cleaning | Tool-less removal of fingers, pads, and covers. Visible interiors. |
| No liquid collection | Sloped surfaces, drain holes, open frames, no horizontal ledges that pond water |
| Hollow areas hermetically sealed | Seal-welded tubes, sealed end caps, no open-ended hollow frames |
| No niches | Continuous ground welds, radiused corners, no overlapping plates or exposed threads |
| Sanitary operational performance | Tooling does not create dust, drips, or splash during operation |
| Hygienic design of maintenance enclosures | Smooth enclosures, sealed hinges, sloped tops, no hidden pockets |
| Hygienic compatibility with other systems | Air, water, electrical, and hydraulic connections do not create new contamination routes |
| Validated cleaning and sanitizing protocols | Procedures are written, tested, and verified with data |

#### Geometry and Surface Rules

- **Surface finish:** For food-contact metal, a roughness of $R_a \le 0.8\ \mu\text{m}$ is a commonly cited target. Finer finishes or electropolish may be specified for difficult residues [project- and guideline-specific].
- **Corner radii:** Internal radii of about 3 mm or more are commonly specified to enable effective cleaning [verify the figure in the guideline you follow].
- **Slopes and drainage:** Surfaces slope away from product zones so liquid drains and does not pool. Avoid horizontal flat tops on enclosures over product.
- **Fasteners:** Use sanitary fasteners (acorn or domed nuts, sealed washers, hygienic clamp designs). Avoid hex-head cap screws with exposed threads in Zone 1 and Zone 2.
- **Seals:** Flush-mounted face seals are easier to inspect and clean than deep O-ring grooves. Define replacement intervals.
- **Welds:** Continuous, ground, and polished. Avoid intermittent (stitch) welds.
- **Identification:** Laser-etched marks that do not create crevices. Avoid adhesive labels in Zone 1.
- **Cable and hose routing:** Smooth jackets, minimum bends, clips that stand off the surface, and routing out of splash and drip paths.
- **Tool-less disassembly:** Quick-release fingers, pads, and covers that can be removed and replaced without tools shorten changeover and reduce the chance that an operator skips disassembly.

#### Material Selection

| Material | Hygiene notes | Allergen-related concerns |
| --- | --- | --- |
| 304 / 316L stainless steel (often electropolished) | Non-porous, durable, widely accepted. 316L is preferred where chlorides are present. | Standard for Zone 1. Passivate and inspect for pitting, since pits retain residue. |
| Food-grade silicone | Smooth molded surfaces, flexible, grip-friendly | Can retain fats and oils and may tear. Verify compliance documentation and cleaning compatibility. |
| Polyurethane | Wear resistant, good grip | Can degrade with hot caustic or hydrolysis. Check chemical compatibility. |
| PEEK, POM-C, UHMW-PE | Low porosity when machined to a fine finish, good chemical resistance for most grades | Edge machining marks can trap residue. Use metal-detectable grades where foreign-body control requires it. |
| Open-cell foam | Porous, absorbs liquids and protein | Very difficult to validate. Avoid in allergen changeover contexts or use as single-use with defined replacement. |
| Fabric, felt, brush bristles, sponge | Absorbent or fibrous | Not suitable for shared use in Zone 1 unless dedicated or disposable. |
| Textured or knurled surfaces | High effective surface area, trap particles | Use only if cleaning is validated for that texture. |
| Anodized aluminum | Light, widely used outside Zone 1 | Alkaline cleaners can attack the coating. A damaged coating becomes a residue trap and a particle source. |
| Painted or powder-coated parts | Can chip or peel | Avoid in Zone 1 because flakes are a foreign-body hazard. |
| Additively manufactured polymers or metals | Surface layers and porosity can retain residue | [Inference: cleanability depends on material, post-processing, and sealing or coating.] Validate before use in Zone 1. |
| Wood | Absorbent and non-validatable | Avoid. |
| Elastomer seals (EPDM, FKM, silicone) | Required for sealing | Select compliant grades, smooth flush profiles, and latex-free compounds. |

Metal-detectable and X-ray-detectable polymers (often blue) are used for parts that could break off into food. Color choice and allergen color coding must not conflict, so plan them together.

### End-Effector Design Patterns by Gripper Type

| Gripper type | Allergen and cleanability concerns | Design mitigations |
| --- | --- | --- |
| Smooth bellows or flat vacuum cup | Residue in the lip and bore, product aspirated into the line | Smooth molded cup, quick-release mount, inline filter, replace on interval |
| Foam vacuum pad | Absorbs liquid and protein, hard to clean | Avoid for allergen changeover. If necessary, treat as a consumable. |
| Soft pneumatic fingers | Seams and attachment points can hold residue | Molded one-piece fingers, tool-less removal, smooth interior, check air exhaust path |
| Servo-electric parallel gripper | Joints, slides, and bellows covers can trap residue | Hygienic housing, sealed jaw guides, sloped covers, washdown rating, quick-release finger pads |
| Pneumatic parallel gripper | Exhaust air can resuspend dust, slides need lubrication | Route exhaust through filters or away from open product, sealed construction, H1 lubricant |
| Needle gripper | Fine needles are hard to clean and are a foreign-body risk | Typically not suitable where allergen changeover cleaning must be validated [Inference: depends on product and risk assessment] |
| Bernoulli (non-contact) gripper | Continuous air flow can move dust | Filtered air, enclosed layout, extraction nearby |
| Paddle, scoop, or tray-based tooling | Corners and hinge points retain powder | Radiused corners, hinge-free or removable designs |
| Tool changer interface | Locking balls, pins, and couplings are crevice-rich | Hygienic tool changer with sealed couplings, cover caps, and defined cleaning of the interface |

When a gripper must handle both allergenic and non-allergenic products, the preferred choice is a tool with few parts, no hidden cavities, and finger or pad components that can be removed and washed. Dedicated finger sets mounted on a shared base are a common compromise.

### Vacuum, Compressed Air, and Exhaust Management

Suction and air paths are often missed in allergen assessments because they are hidden inside tubing and manifolds.

| Element | Risk | Control |
| --- | --- | --- |
| Vacuum cups and hoses | Product drawn in during a missed pick, retained inside hoses | Inline filters close to the cup, short smooth hoses, replaceable hoses, scheduled replacement |
| Ejectors and vacuum pumps | Contaminated exhaust, internal retention | Exhaust filtration, directed exhaust away from product, service cleaning, dedicated units for allergen lines where required |
| Filters | Saturated filters shed or become reservoirs | Changed on a schedule, treated as allergen-controlled parts, labeled by line |
| Cyclone separators and dust collectors | Collect allergenic powder, and cross-connection can contaminate other lines | Separate collectors for incompatible allergen groups, sealed ducts, no shared return air |
| Blow-off and air knives | Resuspend dust and move residue | Avoid dry air cleaning of allergen residues where possible. Prefer extraction or vacuum cleaning. |
| Compressed air supply | Oil, water, or particulate contact with product | Specify the ISO 8573-1 classes and filtration appropriate to contact risk [risk-assessment dependent] |
| Air handling and pressure cascade | Dust carried between rooms | Pressure differentials from clean to dirty, separate air handling for allergen areas where required |

**Note:** Vacuum and air lines should be assumed to retain residue unless the design includes a documented cleaning or replacement method. A common approach is to treat them as dedicated per allergen group and replace them at the end of a campaign.

### Dust and Powder Handling

Powders such as flour, milk powder, ground nuts, and spice blends disperse widely and settle on surfaces away from the source.

- **Containment:** Enclose transfer points, use dust-tight hopper lids, and apply local exhaust ventilation at pick and fill points.
- **Airflow direction:** Maintain air movement from clean areas to dirty areas, and avoid shared recirculating air between allergenic and non-allergenic zones.
- **Dry cleaning:** Low-moisture environments commonly rely on dry methods such as vacuuming with HEPA-filtered vacuums and dry wipes, because water introduces microbial growth risk. Dry cleaning is less effective on sticky or fatty residues (for example nut pastes), so some tooling may require validated wet cleaning followed by thorough drying.
- **Dedicated vacuum cleaners:** Cleaning vacuums are allergen-controlled equipment and should be segregated by allergen group.
- **Combustible dust:** Many food powders are combustible. Dust control, equipment selection, and hazardous-area classification follow the applicable explosion protection rules (for example NFPA 652 or ATEX) [site- and product-specific].
- **Static control:** Static charge attracts powders to surfaces. Grounding, humidity control, and dissipative materials reduce deposition.

### Segregation Strategies: Dedicated, Color-Coded, and Shared Tooling

| Strategy | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Dedicated line or cell | A separate line for allergenic products | Strongest segregation, no allergen changeover on the line | Capital cost and floor space |
| Dedicated tooling set | Separate grippers, vacuum lines, and format parts for each allergen group on shared machines | Lower cost than a dedicated line, reduces cleaning burden | Requires strict identification, storage, and control |
| Color-coded tooling | Colors identify allergen group or status. A purple designation for allergen tooling is common in some programs, but there is no universal standard [convention varies]. | Fast visual identification | Colors cannot be the only control. Metal-detectable color needs may conflict. |
| Shared tooling with validated cleaning | The same tool is cleaned between runs | Flexibility and lowest tooling inventory | Highest verification burden, and any failure is a cross-contact event |
| Scheduling by allergen sequence | Production is ordered to minimize changeovers | Reduces cleaning events | Does not remove the need for cleaning and may conflict with delivery schedules |
| Temporal segregation with full clean | Allergenic products run at the end of a shift or week followed by deep clean | Practical for small facilities | Residual risk if cleaning is incomplete |

**Segregation of storage and transport:**

- Store tooling in allergen-specific, labeled racks or shadow boards. Racks should be cleanable and positioned away from dust.
- Use dedicated carts or covered containers for transport.
- Prevent tool movement between allergen zones without a defined cleaning and release step.
- Keep cleaned tools and dirty tools in separate, clearly marked locations.

**Allergen sequencing rule of thumb:** If the allergens in the previous product are a subset of the allergens already declared for the next product, a full allergen changeover is usually unnecessary, provided the next product's labeling covers those allergens and the carryover is acceptable. If the previous product contains an allergen that the next product does not declare, an allergen clean is required. Gluten-containing cereals, sulphites, and other allergens with specific thresholds may need additional consideration [site-specific and jurisdiction-specific].

### Changeover and Cleaning Design

#### Cleaning Fundamentals (Sinner's Circle)

Sinner's circle describes four interacting variables of cleaning: **time**, **temperature**, **chemical action**, and **mechanical action**. If one is reduced, another must be increased to keep the same cleaning result. For tooling this means:

- Mechanical action in a COP washer (spray pressure, flow velocity) or manual scrubbing.
- Chemical action from detergent type, concentration, and pH.
- Temperature within the limits of materials. Very high temperature can bake some proteins onto surfaces, so pre-rinse conditions matter [process-specific].
- Time sufficient for wetting and soil release.

Sanitizing reduces microorganisms but does not reliably remove allergen proteins. The sequence should be: remove gross residue, clean, rinse, dry, inspect, and verify. Sanitize as a separate microbial step when required.

#### Cleaning Levels

| Level | Trigger | Scope | Typical method |
| --- | --- | --- | --- |
| Routine sanitation | Same product or compatible allergen profile | Remove gross debris and sanitize | Dry removal, wipe, sanitize |
| Allergen changeover clean | Next product lacks an allergen in the previous run | Disassemble Zone 1 tooling, clean all contact surfaces, verify | COP wet clean or validated dry clean, rinse, dry, verification test |
| Deep clean | After maintenance, extended campaign, verification failure, or highly sensitive transitions | Full disassembly and inspection of hidden areas | COP wash, detailed inspection, enhanced verification |

Level names and triggers vary by site.

#### Changeover Flow

```mermaid
flowchart TD
    A["Production run ends"] --> B["Compare allergen profile of last and next product"]
    B --> C{"Previous allergens subset of next product allergens?"}
    C -->|Yes| D["Routine sanitation and check that labeling covers carryover"]
    C -->|No| E["Allergen changeover clean"]
    E --> F["Dry removal of gross residue"]
    F --> G["Disassemble tooling and move to COP area"]
    G --> H["Wet clean or validated dry clean"]
    H --> I["Rinse, dry, and inspect"]
    I --> J{"Visual check and verification test pass?"}
    J -->|No| H
    J -->|Yes| K["Reassemble, scan tool ID, release in control system"]
    D --> K
    K --> L["First-product checks and label verification"]
```

#### Cleaning Effectiveness Model

A cleaning train can be approximated as a series of steps, each leaving a fraction $f_i$ of the surface residue:

$$r_{final} = r_0 \prod_{i=1}^{n} f_i$$

Where $r_0$ is the initial surface load and $f_i$ is the fraction remaining after step $i$. [Inference: real cleaning is not strictly multiplicative, because difficult-to-remove soil can behave differently from bulk soil, so this model is a planning aid and does not replace measured data.]

#### Design Features That Support Cleaning

- **Fewer parts in Zone 1:** Every added part and joint is another surface to clean.
- **COP-compatible parts:** Dimensions that fit the washer rack and spray reach, and geometry that does not shadow internal surfaces.
- **Drying and storage:** Drainable orientation, ventilated storage, and covers to prevent recontamination after cleaning.
- **Inspection access:** Parts that can be viewed from all sides, with light-colored materials that show residue.
- **UV tracer aids:** Fluorescent tracers can be applied during development to reveal hard-to-clean zones and confirm cleaning coverage.

### Quantitative Risk and Cleaning Limits

#### Food Allergen Limits

An allergen reference dose $D_{ref}$ (mg of allergenic protein) can be converted to a maximum concentration for the next product by dividing by the serving size $S$ (kg):

$$C_{allow} = \frac{D_{ref}}{S}$$

A surface residue limit follows from the amount that can transfer to one unit. If a tool touches the unit over contact area $A$ with transfer fraction $\tau$, and a safety factor $SF$ is applied:

$$r_{max} = \frac{D_{ref}}{SF \cdot \tau \cdot A}$$

Where $r_{max}$ is the maximum surface residue (mg per cm²), $\tau$ is the fraction of surface residue assumed to transfer to the product on contact, and $A$ is the contact area in cm². This is a per-unit worst-case estimate. Averaging across a large batch can understate risk, because allergen contamination is often unevenly distributed, with localized clumps and hot spots.

#### Pharmaceutical Carryover Limits

A health-based limit uses the PDE of the previous product A, the batch size $B_B$ of the next product, and the maximum daily dose $MDD_B$ of the next product:

$$MACO = \frac{PDE_A \times B_B}{MDD_B}$$

The surface limit for shared equipment of total surface area $A_{shared}$ is then:

$$L_s = \frac{MACO}{A_{shared}}$$

For swab sampling, the analytical concentration at the limit in an extraction volume $V$ is:

$$C_{extract} = \frac{L_s \cdot A_{swab} \cdot RF}{V}$$

Where $A_{swab}$ is the swabbed area and $RF$ is the recovery factor (fraction of residue recovered by the swabbing method). Acceptance criteria are usually the lowest of the health-based limit, a visual residue limit, and any other criteria set by the site.

#### Flushing Flow Regime

For flushing a hollow tooling channel or vacuum line, turbulent flow improves cleaning. The Reynolds number is:

$$Re = \frac{\rho v D}{\mu}$$

Where $\rho$ is fluid density, $v$ is mean velocity, $D$ is the hydraulic diameter, and $\mu$ is dynamic viscosity. Flow in a circular pipe is generally considered turbulent above about $Re = 4000$. Turbulence helps but is not sufficient alone, and dead-end geometry still defeats flushing.

**Example**

The script below calculates a food allergen surface limit, the effect of a cleaning train, a pharmaceutical MACO and swab target, a flushing Reynolds number, and a changeover matrix. All inputs are assumed illustrative values and must be replaced with product-specific data.

```python
import math

def allowable_conc_mg_per_kg(ref_dose_mg, serving_kg):
    """Maximum allergen protein concentration in the next product (mg/kg)."""
    return ref_dose_mg / serving_kg

def surface_limit(ref_dose_mg, safety_factor, transfer_frac, contact_area_cm2):
    """Maximum surface residue (mg/cm2) keeping one unit below the reference dose."""
    return ref_dose_mg / (safety_factor * transfer_frac * contact_area_cm2)

def residue_after_steps(r0, step_factors):
    """Residual surface load after successive cleaning steps (multiplicative model)."""
    r = r0
    for f in step_factors:
        r *= f
    return r

def maco_mg(pde_prev_mg_day, batch_next_mg, mdd_next_mg_day):
    """Maximum allowable carryover (mg) using a PDE-based approach."""
    return pde_prev_mg_day * batch_next_mg / mdd_next_mg_day

def reynolds(rho, v, d, mu):
    return rho * v * d / mu

# 1. Food allergen limits (assumed illustrative values)
ref_dose = 2.0       # mg allergenic protein
serving = 0.030      # kg per unit
c_allow = allowable_conc_mg_per_kg(ref_dose, serving)
print(f"Allowable concentration in next product: {c_allow:.1f} mg/kg")

r_lim = surface_limit(ref_dose, safety_factor=10, transfer_frac=0.1, contact_area_cm2=6.0)
print(f"Surface residue limit on gripper pads: {r_lim:.3f} mg/cm2 ({r_lim * 1000:.0f} ug/cm2)")

# 2. Cleaning train: dry wipe, detergent wash, rinse
r_final = residue_after_steps(50.0, [0.1, 0.01, 0.1])
print(f"Residue after cleaning train: {r_final * 1000:.1f} ug/cm2")
print(f"Margin to limit: {r_lim / r_final:.1f}x")

# 3. Pharmaceutical carryover
pde = 0.01              # mg/day, previous product
batch_b = 200e3 * 1e3   # 200 kg in mg
mdd_b = 1000.0          # mg/day, next product
maco = maco_mg(pde, batch_b, mdd_b)
area_cm2 = 5.0 * 1e4    # 5 m2 shared surface
ls = maco / area_cm2
print(f"MACO: {maco:.0f} mg ({maco / 1000:.1f} g)")
print(f"Surface limit: {ls:.3f} mg/cm2 ({ls * 1000:.0f} ug/cm2)")

swab_area, recovery, extract_ml = 25.0, 0.8, 10.0
conc = ls * swab_area * recovery / extract_ml
print(f"Extract concentration at the limit: {conc * 1000:.0f} ug/mL")

# 4. Flushing flow regime: 60 C water, 50 mm channel, 1.5 m/s
re = reynolds(rho=983.0, v=1.5, d=0.05, mu=4.66e-4)
regime = "turbulent" if re > 4000 else "transitional or laminar"
print(f"Reynolds number: {re:,.0f} ({regime})")

# 5. Allergen changeover matrix (subset rule)
products = {"A": {"milk"}, "B": {"milk", "soy"}, "C": set(), "D": {"peanut"}}
names = list(products)
for p in names:
    needs = [n for n in names if n != p and not products[p].issubset(products[n])]
    print(f"After {p}: allergen clean required before: {', '.join(needs) if needs else 'none'}")
```

**Output**



```
Allowable concentration in next product: 66.7 mg/kg
Surface residue limit on gripper pads: 0.333 mg/cm2 (333 ug/cm2)
Residue after cleaning train: 5.0 ug/cm2
Margin to limit: 66.7x
MACO: 2000 mg (2.0 g)
Surface limit: 0.040 mg/cm2 (40 ug/cm2)
Extract concentration at the limit: 80 ug/mL
Reynolds number: 158,208 (turbulent)
After A: allergen clean required before: C, D
After B: allergen clean required before: A, C, D
After C: allergen clean required before: none
After D: allergen clean required before: A, B, C
```

**Interpretation notes:**

- A calculated limit in the hundreds of micrograms per square centimeter is far above what is visible as a film. Visual cleanliness is therefore the stricter practical criterion in this example, and analytical tests confirm that no residue remains in places that are hard to see.
- The subset-rule matrix assumes that the next product's declared allergens cover any carried-over allergen. If they do not, the allergen clean is required regardless of subset logic.
- The values for reference dose, transfer fraction, safety factor, PDE, and cleaning efficiency are assumptions. Real values must come from toxicological or clinical data, transfer studies, and cleaning validation data.

### Verification and Validation

#### Verification Methods

| Method | Detects | Strengths | Limitations |
| --- | --- | --- | --- |
| Visual inspection | Visible residue | Immediate, no consumables | Cannot detect trace or transparent protein films. Required but not sufficient. |
| ATP bioluminescence | Organic soil and microbial ATP | Rapid hygiene indicator | Not allergen-specific. Some residues or sanitizers give misleading values. |
| Total protein swab (colorimetric) | General protein residue | Fast, broad detection of protein soil | Not specific to a given allergen. Sensitivity depends on the kit [vendor-specific]. |
| Allergen-specific lateral flow device | Specific allergen protein | Fast, on-site, easy to use | Mainly qualitative or semi-quantitative. Detection limits are vendor-specific, and matrix effects can occur. |
| ELISA | Specific allergen protein, quantitative | Sensitive, widely validated kits | Needs laboratory time. Antibody recognition can fall after heat or chemical treatment of proteins. |
| PCR | Allergen DNA | Useful for some processed matrices | Detects DNA and does not directly measure allergenic protein, so it may not track allergen amount. |
| LC-MS/MS | Marker peptides for multiple allergens | Specific, multi-allergen, robust to some processing effects | Costly and needs specialist labs |
| Rinse-water sampling | Residue in hollow or inaccessible parts | Reaches internal channels | Depends on extractability of the residue |
| Fluorescent tracer or UV inspection | Coverage of cleaning | Helps find missed zones during development | A coverage tool, not a measure of allergen concentration |
| Finished-product testing | Final outcome | Confirms the end result | Does not provide strong statistical assurance, because allergen distribution is often non-uniform |

#### Validation Program Elements

- **Worst-case selection:** Choose the most difficult-to-clean tool, the most adhesive or fatty allergenic product, the longest campaign, and the hardest-to-reach surfaces.
- **Sampling plan:** Define swab locations (including hidden crevices and tool interfaces), swab area, technique, and recovery factor.
- **Recovery studies:** Spike known amounts of allergen onto the material of construction to show that the swab and test method recover it. Recovery varies by surface material and residue type.
- **Replicates:** A common practice is multiple consecutive successful cleaning runs at worst case [site and standard dependent].
- **Acceptance criteria:** Typically no detectable allergen at the validated limit of the method, or a calculated limit, together with visual cleanliness.
- **Revalidation triggers:** New allergen, new tool design or material, changed cleaning chemistry, changed cleaning time or temperature, failed verification, or a customer complaint.
- **Ongoing verification:** Routine swabs after changeover, at a defined frequency based on risk, with trending of results.
- **Method limits:** Heat, detergents, and oxidizers can alter proteins so that a test underestimates what remains. The validation should include the method's response to treated residues [method- and matrix-specific].

### Pharmaceutical Cross-Contamination Considerations

Pharmaceutical packaging adds hazards beyond food allergens. The residue can be a potent active ingredient, a sensitizing compound, or a different strength or product that causes a mix-up.

#### Mechanisms

| Mechanism | Description | Typical tooling concern |
| --- | --- | --- |
| Retention | Residue remains on surfaces | Tablet pick nozzles, feeders, brush boxes, guides |
| Mechanical transfer | Tools, garments, or hands move material | Format parts moved between products, shared tools |
| Airborne transfer | Dust from tablets or powders disperses | Blister feeders, tablet counters, extraction systems |
| Mix-up | Wrong tablet, label, leaflet, or carton | Feeders, label applicators, carton magazines |
| Back-flow or shared utilities | Vacuum, air handling, or drains connect areas | Shared vacuum lines, recirculating air |

#### Controls

- **Dedicated change parts:** Product-specific feeders, nozzles, and guides for high-risk or potent products, or for products requiring dedicated facilities by regulation (for example penicillins).
- **Containment:** Closed transfer, enclosed feeders, isolators, and local extraction for potent compounds. Occupational exposure bands (OEB) guide the containment level and are risk-based.
- **Dust extraction:** HEPA-filtered extraction near blister feeders and tablet pick points, with extraction ducts not shared between incompatible products.
- **Line clearance:** Documented removal of all previous product, packaging, and labels before start-up, with a second-person check.
- **Cleaning validation:** Limits from PDE and MACO methods, with swab or rinse sampling and analytical methods validated for the specific active ingredient.
- **Visual limit:** Many programs use a visual residue criterion in the low micrograms per square centimeter range. The actual visual limit is product-specific and must be demonstrated [verify].
- **Material control:** Tools that cannot be cleaned to the limit are dedicated or disposable.
- **Facility design:** Pressure cascades, airlocks, and dedicated air handling units limit airborne transfer.

#### Packaging-Specific Tooling Points

- Tablet pick-and-place nozzles and vibratory feeders are contact surfaces and need cleaning validation or dedication.
- Blister forming and sealing tools contact foil and film, not product, but dust and fragments can contaminate them, so cleaning and line clearance still apply.
- Cartoners and case packers handle sealed packs, but leaflets, cartons, and labels can be mixed up, so vision verification and reconciliation matter.
- Serialization and aggregation systems add verification that the right product is in the right pack, supporting but not replacing mix-up prevention.

### Control System and Digital Traceability

Procedures fail when people skip steps. Controls that make skipping difficult reduce risk.

- **Tool identity:** Each tool or format set carries a unique identifier (RFID tag, 2D code, or laser-marked ID). Tags must be hygienic and survive cleaning.
- **Status tracking:** A clean/in-use/dirty/quarantine state recorded in the control system or the manufacturing execution system (MES).
- **Recipe interlocks:** The machine verifies that the installed tool matches the product recipe and refuses to start with a mismatched or uncleaned tool.
- **Sequencing:** The MES proposes production order using allergen profiles and flags transitions that need an allergen changeover.
- **Cleaning records:** Results of verification tests are linked to the tool and run, with electronic signatures and audit trail where required (for example 21 CFR Part 11 or EU Annex 11 in regulated settings).
- **Label and film verification:** Vision systems check printed allergen statements, product codes, and film or carton identity against the recipe.
- **Reconciliation:** Counts of labels, cartons, and leaflets issued, used, and returned.
- **Alarms and holds:** A failed verification or a missing cleaning record blocks release.

```mermaid
stateDiagram-v2
    [*] --> Clean_Released
    Clean_Released --> In_Use: scan and match recipe
    In_Use --> Dirty: run ends or tool removed
    Dirty --> Cleaning: sent to COP
    Cleaning --> Verification: cleaned and dried
    Verification --> Clean_Released: pass
    Verification --> Cleaning: fail
    Clean_Released --> Quarantine: damage or mismatch
    In_Use --> Quarantine: fault or breakage
    Quarantine --> Cleaning: inspected and repaired
```

Interlock behavior and data integrity requirements vary by system and jurisdiction, and should be defined in the user requirements specification.

### Maintenance, Lubricants, and Spare Parts

- **Lubricants:** Use NSF H1-registered or ISO 21469-certified lubricants where incidental product contact is possible. Avoid lubricants or release agents derived from allergenic sources (for example soy, peanut, or tree-nut oils) unless the risk assessment permits them [Inference: confirm the lubricant composition with the supplier].
- **Lubricant control:** Apply the minimum necessary amount, wipe excess, and keep lubrication points out of product zones.
- **Spare parts:** Store spares in clean, labeled, allergen-appropriate locations. New parts for Zone 1 are installed from clean packaging and verified before use.
- **Maintenance tools:** Use dedicated or cleaned tools in allergen areas, with tool control (such as shadow boards) to avoid tools left in equipment.
- **Post-maintenance clean and verify:** Any maintenance in Zone 1 or Zone 2 is followed by a defined clean, inspection, and verification before production resumes.
- **Wear management:** Define replacement intervals for pads, cups, hoses, filters, and seals, since worn surfaces crack and retain residue.
- **Latex-free materials:** Elastomers and gloves are latex-free to avoid introducing another allergen.
- **Condition monitoring:** Vacuum-level trends and gripper force profiles can reveal worn or clogged tooling before it fails.

### Failure Modes and Mitigations

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Residue remains on gripper pad after cleaning | Porous or textured pad, crevice at the finger mount, inadequate cleaning | Smooth non-porous pads, tool-less removal, validated COP, swab verification |
| Allergen in vacuum line transfers to later picks | Product aspirated into cup, unfiltered or unreplaced hose | Inline filters, short smooth hoses, replacement schedule, dedicated lines |
| Airborne dust settles on clean tooling | Open transfer, shared air, blow-off cleaning | Enclosures, extraction, pressure control, avoid air cleaning near open product |
| Wrong tool installed for the recipe | Mislabeled or unlabeled tool, human error | Tool ID with recipe interlock, keyed interfaces, color and code marking |
| Tool moved between allergen zones uncleaned | No status control, informal practice | Status tracking, segregated storage, cleaning release before use |
| Hollow part contains trapped residue | Open or poorly sealed hollow section | Sealed or welded sections, inspection, rinse tests |
| Verification test gives a false negative | Protein denatured, poor swab recovery, wrong location | Recovery studies, worst-case sampling, orthogonal methods |
| Cleaning chemicals damage materials | Incompatible detergent, excess temperature | Material compatibility checks, chemical concentration control |
| Maintenance reintroduces contamination | Dirty tools, uncleaned replacement parts | Maintenance clean-and-verify, controlled spares and tools |
| Label or film mix-up | Wrong print stock loaded, poor line clearance | Vision verification, reconciliation, line clearance sign-off |
| Rework added with undeclared allergen | Poor rework control | Rework rules, labeled containers, allergen-aware approval |
| Potent compound carried over (pharma) | Shared change parts without validated cleaning | Dedicated or disposable parts, PDE-based limits, validated cleaning |
| Lubricant or seal material contaminates product | Incorrect lubricant, degraded elastomer | H1 lubricants, approved seals, replacement schedule |

### Design and Audit Checklist

| Area | Questions to resolve |
| --- | --- |
| Allergen scope | Which allergens are present on the line, and which products must be free of them? |
| Contact | Which tools touch product, and which touch both allergenic and non-allergenic product? |
| Materials | Are all Zone 1 materials non-porous, compliant, and compatible with the cleaning chemistry? |
| Geometry | Are there crevices, hollow sections, exposed threads, or flat tops that pool liquid? |
| Vacuum and air | Where does product go on a missed pick, and where does exhaust go? |
| Dust | Are powders contained, extracted, and kept out of shared air? |
| Segregation | Are tools dedicated, color-coded, or validated for shared use, and where are they stored? |
| Cleaning | Is there a written, validated procedure with defined time, temperature, chemistry, and mechanical action? |
| Verification | Which test is used, where are swabs taken, and what is the acceptance criterion? |
| Controls | Do tool ID, recipe interlocks, and label verification prevent wrong-tool and wrong-label events? |
| Maintenance | Are lubricants, spares, and post-maintenance cleaning controlled? |
| Review | What events trigger revalidation or reassessment? |

### Emerging Trends

- **Hygienic and washdown-rated robots and grippers:** Smooth, sealed, sloped designs with fewer crevices, often with high ingress ratings. An ingress rating describes water resistance and does not by itself prove cleanability.
- **Disposable gripper contact parts and covers:** Single-use pads, sleeves, or covers can reduce cleaning validation burden but add consumable cost and waste [Inference: the net benefit depends on changeover frequency].
- **Automated tool washers with recipe-linked cycles:** Washer programs tied to tool ID and product soil type, with recorded parameters.
- **Rapid and in-line detection:** Faster allergen and protein detection and imaging-based residue detection, such as fluorescence or hyperspectral methods, are under development and require validation before reliance [Inference].
- **Digital twins and cleaning simulation:** Computational fluid dynamics for spray coverage and airflow around tooling to predict hard-to-clean zones [Inference: benefits depend on model validation].
- **Additive manufacturing of change parts:** Faster custom parts, but porosity and surface finish need sealing, post-processing, and validation.
- **AI-assisted vision:** Improved label and pack verification and detection of foreign material or missing components, subject to validation of the algorithms.

**Conclusion**

Allergen and cross-contamination control in tooling design depends on closing the pathways that move residue between products: direct contact, vacuum and air paths, airborne dust, tool movement, people, and mix-ups. The most effective measures combine hygienic geometry and non-porous materials, segregation of tools by allergen group where cleaning cannot be validated, defined and verified changeover procedures, and control systems that stop a run when the wrong or uncleaned tool is installed. Calculated limits from reference doses (food) or PDE and MACO (pharmaceutical) set targets, but their value depends on realistic assumptions and measured recovery. Verification must combine visual inspection with suitable analytical methods at worst-case locations. All numerical values, cleaning parameters, and regulatory references in this reference are typical guidance and vary with the product, jurisdiction, equipment, and site risk assessment.

**Related Topics**

- Hygienic design of robot arms, wrists, and tool changers
- Cleaning validation design for end-effectors and format parts
- Allergen management programs and allergen mapping for packaging lines
- VITAL, FAO/WHO reference doses, and precautionary allergen labeling
- Swab method development and recovery studies for protein and allergen residues
- COP washer design and cleaning cycle development for tooling
- Dry cleaning and low-moisture sanitation for powder and nut lines
- Vacuum gripper hygiene, filters, and ejector exhaust management
- PDE, MACO, and Risk-MaPP for shared pharmaceutical equipment
- Containment and OEB-based design for potent compound packaging
- Label and film verification, line clearance, and reconciliation systems
- RFID and MES-based tool identity and cleaning status control
- Combustible dust management for food powders
- Food-grade lubricants and material compliance for incidental contact