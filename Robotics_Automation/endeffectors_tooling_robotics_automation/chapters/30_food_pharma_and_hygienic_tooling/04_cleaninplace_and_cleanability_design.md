## Clean-in-Place and Cleanability Design


### Overview

**Cleanability** is the ability of a surface, joint, or assembly to be brought to a defined hygienic state by a defined cleaning process. **Clean-in-Place (CIP)** is the cleaning of equipment interiors or product-contact surfaces without disassembly, by circulating or spraying cleaning solutions over the surfaces. In contrast, **Clean-out-of-Place (COP)** removes components and cleans them in a dedicated washer or tank, and **manual cleaning** relies on operators wiping, brushing, or spraying with the equipment in situ.

Classic CIP was developed for closed process equipment such as pipes, tanks, heat exchangers, and fillers. End-effectors are different: they are open, mechanically complex, and often mounted on a moving robot. Consequently, "CIP" for end-effectors usually takes one of these forms:

1. **Wash-in-place (WIP) or automated washdown:** the robot parks in a wash position and fixed nozzles or a washdown cycle cleans the tool.
2. **Internal CIP of fluid paths:** vacuum lines, suction cups, and pneumatic or product channels that are flushed or circulated with cleaning fluid.
3. **Tool-changer-based cleaning:** the end-effector is swapped out and cleaned in a COP station while a spare tool continues production.
4. **Manual or semi-manual cleaning:** operators clean a tool designed for rapid, tool-free disassembly.

Standard numbers, test parameters, and limits below are revised periodically. Verify them against current editions before a compliance or procurement decision.

**Key Points**

- Cleaning is a process with four interacting factors (time, temperature, chemical action, mechanical action). Design determines how much mechanical action and chemical contact the surface can receive.
- A surface that cannot be reached by the cleaning medium cannot be cleaned, regardless of the chemistry used.
- Cleanability must be demonstrated on the final assembly. Component-level evidence does not cover joints, fasteners, and interfaces.
- Cleaning efficacy is distinct from disinfection or sterilization. Cleaning removes soil, and a separate step reduces microbial load.

### Cleaning Fundamentals

#### Sinner's Circle

Sinner's Circle describes cleaning performance as the combined contribution of four factors. Reducing one requires increasing the others to reach the same result.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 340" width="520" height="340" role="img">
<title>Sinner's Circle (svg_diagram)</title>
<rect width="520" height="340" fill="#ffffff" />
<text x="260" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Sinner's Circle (svg_diagram)</text>
<circle cx="260" cy="180" r="110" fill="#f7f7f7" stroke="#555555" stroke-width="2" />
<path d="M260,180 L260,70 A110,110 0 0,1 370,180 Z" fill="#d9edf7" stroke="#555555" />
<path d="M260,180 L370,180 A110,110 0 0,1 260,290 Z" fill="#fcf8e3" stroke="#555555" />
<path d="M260,180 L260,290 A110,110 0 0,1 150,180 Z" fill="#dff0d8" stroke="#555555" />
<path d="M260,180 L150,180 A110,110 0 0,1 260,70 Z" fill="#f2dede" stroke="#555555" />
<text x="315" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">Temperature</text>
<text x="315" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">Chemistry</text>
<text x="205" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">Time</text>
<text x="205" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">Mechanics</text>
<text x="260" y="320" text-anchor="middle" font-family="sans-serif" font-size="11">Total cleaning effect is the combined contribution of all four sectors</text>
</svg>

| Factor | Role | Design influence on end-effectors |
| --- | --- | --- |
| Mechanical action | Shear from flow, spray impact, brushing | Geometry that exposes surfaces to spray and flow; no shadowed pockets |
| Chemical action | Dissolves, saponifies, or oxidizes soil | Compatible materials; surfaces wettable by detergents; no stagnant pockets that exclude chemistry |
| Temperature | Increases reaction rate and fat solubility | Materials tolerant of cleaning temperature; thermal shock management |
| Time | Contact duration | Drainage and wettability so the solution stays in contact where needed |

#### Soil Types and Cleaning Chemistry

| Soil | Typical source | Effective chemistry (general guidance) |
| --- | --- | --- |
| Fats and oils | Meat, dairy, snack lines | Alkaline detergents (saponification), surfactants, elevated temperature |
| Proteins | Meat, dairy, egg | Alkaline with chlorine or enzymatic detergents |
| Carbohydrates and sugars | Bakery, confectionery, beverage | Hot water, mild alkaline |
| Mineral scale | Hard water, milk stone | Acid cleaners (nitric, phosphoric) |
| Biofilm | Any wet, residue-bearing surface | Mechanical disruption plus oxidizing agents; prevention by design is more effective than removal |
| Pharmaceutical residues (API, excipients) | Solid-dose, sterile fill | Solvent, alkaline, or acid chosen by solubility; swab-validated residue limits |

Thermal effects matter. Heating can bake some proteins onto surfaces and make them harder to remove, so a cold or lukewarm pre-rinse is common before hot caustic. [Inference] Optimal sequence and temperatures depend on the soil, and the plant's validated process governs.

#### Typical Cleaning Sequence

```mermaid
flowchart TD
    A["Dry cleaning: remove gross soil"] --> B["Pre-rinse with water"]
    B --> C["Alkaline detergent or foam: remove fat and protein"]
    C --> D["Intermediate rinse"]
    D --> E["Acid cleaner: remove mineral scale, when required"]
    E --> F["Final rinse with potable or purified water"]
    F --> G["Disinfection or sanitizing step"]
    G --> H["Final rinse or no-rinse, per chemical and regulation"]
    H --> I["Drying and inspection"]
    I --> J{"Verification passed?"}
    J -- "No" --> B
    J -- "Yes" --> K["Release to production"]
```

Not every plant uses every step. Dry-process facilities (for example flour, chocolate, nuts) often avoid water entirely and use dry cleaning, vacuuming, or alcohol wipes, because water introduces microbial growth risk. Choosing a cleaning method is a hygiene decision, and the end-effector must suit it.

### CIP Process Parameters

Closed-circuit CIP is characterized by flow velocity, spray coverage, and chemistry. These parameters are well established for pipes and vessels and give useful reference points for end-effector internal channels such as vacuum and fluid paths.

**Turbulent flow in channels.** The Reynolds number indicates whether flow is laminar or turbulent:

$$Re = \frac{\rho v D}{\mu}$$

**Example**

Water at about 60 °C ($\rho \approx 983\,kg/m^3$, $\mu \approx 0.47 \times 10^{-3}\,Pa \cdot s$) flows at $v = 1.5\,m/s$ through a channel with $D = 10\,mm = 0.01\,m$:

$$Re = \frac{983 \times 1.5 \times 0.01}{0.47 \times 10^{-3}} \approx 31{,}400$$

**Output**

$Re \approx 31{,}400$ is well within the turbulent regime (turbulence is typically considered fully developed above roughly $Re = 4000$, with transition between about 2300 and 4000). Turbulent flow produces higher wall shear than laminar flow, which is why CIP circuits are commonly designed around a minimum velocity (a figure near 1.5 m/s is widely cited for pipework [Verify against site standards]). Small-bore end-effector channels may struggle to reach such velocities at available supply pressure, which is a design limit to check.

**Wall shear stress.** Wall shear stress drives mechanical soil removal. For turbulent flow, it can be estimated from the Darcy friction factor $f$:

$$\tau_w = \frac{f}{8}\rho v^2$$

**Example**

For smooth-pipe turbulent flow at $Re \approx 31{,}400$, the Blasius correlation gives $f \approx 0.316\,Re^{-0.25} \approx 0.0237$. With $\rho = 983\,kg/m^3$ and $v = 1.5\,m/s$:

$$\tau_w = \frac{0.0237}{8} \times 983 \times 1.5^2 \approx 6.6\,Pa$$

**Output**

The estimate of about 6.6 Pa is an idealized smooth-pipe value. Real channels with bends, fittings, and surface roughness differ. It illustrates why geometry features that break up or shadow flow (dead legs, sudden expansions) reduce cleaning, since flow there is far weaker than in the main stream.

**Dead legs.** A dead leg is a branch or cavity where flow does not circulate. The commonly cited hygienic guideline limits branch length to a small multiple of its diameter (often cited as $L/D \le 1$ to 2 for hygienic tubing, with some guidance stating $L/D \le 6$ for older criteria) [Verify against the current EHEDG, 3-A, or ASME BPE text applicable to your industry]. For end-effectors, the principle is to eliminate dead-end bores and blind holes wherever possible.

**Spray devices.** For tanks and larger enclosures, spray balls and rotary jet heads deliver coverage. Static spray balls rely on flow-driven film coverage and are limited in shadowed regions, while rotary jet heads deliver higher impact with defined coverage patterns. [Inference] For a robotic end-effector, the equivalent is a fixed set of wash nozzles in a cleaning station, where nozzle positions, spray angles, and robot motion paths during the wash cycle determine coverage.

**Cleaning solution parameters.** Cleaning concentrations and temperatures are set by validated site procedures and chemical supplier data. Typical industry ranges for caustic and acid CIP solutions exist in the literature [Verify]; specific values are not given here because they depend on the soil, chemistry, equipment materials, and regulations.

### Cleanability by Design

The design principles below align with the hygienic design guidance published by EHEDG, 3-A Sanitary Standards, ISO 14159, EN 1672-2, and ASME BPE. Specific requirements vary by standard and industry, so consult the applicable text.

#### Principle 1: Eliminate Niches, Crevices, and Dead Spaces

| Feature | Problem | Hygienic alternative |
| --- | --- | --- |
| Blind tapped holes | Trap soil and moisture | Through holes with sealed fasteners, or weld studs |
| Sharp internal corners | Soil accumulation and poor wetting | Rounded internal radii (minimum values are set by the applicable standard, with radii of about 3 mm or larger commonly cited for product-contact surfaces [Verify]) |
| Exposed threads | Harbor soil and microorganisms | Enclosed or sealed threaded joints; hygienic fasteners |
| Hollow tubular frames | Hidden contamination reservoirs | Sealed (welded) ends or solid members |
| Overlapping plates and lap joints | Crevices where liquid wicks and soil lodges | Continuous welds, butt joints, or sealed seams |
| Open cable routing | Soil and moisture trap | Smooth, drainable routing, minimal exposed length |
| Bearings and gaps near product | Product and moisture ingress into hidden spaces | Sealed housings positioned outside the product zone |

#### Principle 2: Design for Drainage

- Use sloped or vertical surfaces so liquid sheds without pooling.
- Avoid horizontal flat surfaces and shallow cups that hold liquid.
- Orient the end-effector in its wash position so fingers, cups, and channels drain freely.
- Provide weep or drain holes where cavities are unavoidable, sized and located so that they drain without drawing liquid inward.
- Ensure that liquid flows away from the product zone and does not drip back onto food.

#### Principle 3: Smooth, Non-Porous, Wettable Surfaces

- Product-contact surfaces are commonly specified at a roughness of $Ra \le 0.8\,\mu m$ for stainless steel (about 32 µin), with finer finishes (electropolish, or tighter Ra targets in bioprocess work) where required [Verify against the applicable standard and category].
- Surface roughness matters because microorganisms and soil can lodge in micro-scale valleys. [Unverified] The relationship between Ra and cleanability is not linear, and surface finish alone does not guarantee cleanability, because other features (scratches, grain direction, defects) also matter.
- Avoid porous materials, cracked or crazed polymer surfaces, and coatings that can chip or delaminate.
- Choose surfaces that are readily wetted by cleaning solutions. Highly hydrophobic surfaces (for example some PTFE or silicone) can bead water and may need surfactants or mechanical action to ensure coverage.

#### Principle 4: Accessibility

- Surfaces that need cleaning must be reachable by the cleaning medium (spray, brush, wipe) and visible for inspection.
- For manual cleaning, ensure that operators can reach surfaces with standard tools and that product-contact parts can be removed quickly without special tools.
- For automated cleaning, confirm that spray coverage reaches all surfaces in the programmed wash pose. Shadow regions behind fingers, under cups, or inside housings are the typical failure points.

#### Principle 5: Hygienic Joints and Seals

- Prefer continuous, full-penetration, ground-flush welds over bolted joints in product-contact areas.
- Where gaskets or seals are required, use captive, flush designs that bring the seal face level with the adjacent surface and prevent a gap that can trap soil.
- Metal-to-metal stops can control compression so that the seal is not over-crushed or under-compressed.
- Avoid O-ring grooves that open onto the product side. If unavoidable, select seals with an appropriate geometry and replacement interval.

#### Principle 6: Compatible Materials and Cleaning Chemistry

A material that cleans well on day one but degrades under chemicals becomes a cleaning problem later. Corrosion pits, polymer crazing, elastomer swelling, and coating loss all create soil traps.

- Match material choice to the actual cleaning chemistry, temperature, and cycle count.
- Verify elastomer and polymer compatibility with supplier data and with immersion or cycle testing.
- Avoid galvanic couples and crevices that promote corrosion.

#### Principle 7: Separate Lubricated and Product-Contact Zones

- Keep lubricants away from product-contact surfaces and use food-grade (H1) lubricants where incidental contact is possible.
- Seal bearings and guides so that cleaning chemicals do not wash out lubricant and contaminate surroundings.
- Use dry-running polymer bearings in food zones where practical.

### Design Features for End-Effector Components

| Component | Cleanability concern | Design response |
| --- | --- | --- |
| Suction cups and bellows | Folds and convolutions trap soil; the cup-body interface can harbor residue | Smooth, fold-minimized profiles; one-piece or quick-release designs for removal and COP; inspection access |
| Gripper fingers | Pivot joints, grooves, and gaps between fingers and body | Smooth profiles, sealed pivots, minimal part count, removable finger tips |
| Pad plates and conveying surfaces | Fasteners, edges, and seams | Flush fasteners, continuous surfaces, rounded edges |
| Vacuum channels | Dead legs, filter housings, check valves | Short straight channels, drainable layout, cleanable or replaceable filter elements, flush or CIP-compatible ports |
| Pneumatic cylinders | Rod seal film, exhaust ports | Stainless washdown cylinders, rod scrapers, piped exhaust |
| Sensors and cables | Cable entries, face seals, unclean routing | Hygienic sensor housings, smooth routing, sealed entries |
| Tool-changer interface | Mating faces and locking mechanisms hold soil when uncoupled | Protective caps, sealed signal and air passages, positioning in a protected parked location |
| Cutters and blades | Blade-holder gaps, hinge points | Smooth profiles, quick-release for COP, sharp edges protected during cleaning |

#### Modular and Quick-Release Design

Removing the product-contact portion for off-line cleaning is often more effective than trying to clean in place.

- **Quick-change product-contact elements:** suction cups, finger tips, and pads that are released without tools, so that cleaning crews can reach hidden surfaces.
- **Dual-tool strategy:** a second, clean end-effector is swapped in by a tool changer while the first is cleaned at a COP station. [Inference] This can reduce production downtime and enable more thorough cleaning than in-place methods.
- **Disposable or single-use contact parts:** used in some pharmaceutical and high-risk applications where cleaning validation of the part is impractical, subject to the facility's contamination-control rules.

### Automated Cleaning of Robotic Tooling

#### Wash Stations

A **wash station** is a fixed enclosure or zone where the robot presents the end-effector for automated cleaning.

Key design considerations:

- **Nozzle layout:** spray nozzles positioned to cover all surfaces of the tool, including undersides and interior cavities. Because the end-effector's shape governs shadowing, nozzle layout should be developed from the tool's geometry.
- **Robot motion program:** a defined wash pose or motion path (rotation, oscillation) that exposes all surfaces and then drains. Motion paths must avoid collisions with nozzles and enclosure walls.
- **Chemistry delivery:** fixed injection or dosing of detergent and sanitizer into the spray water, or a separate foam stage.
- **Containment and drainage:** an enclosure that contains overspray, drains to a floor drain, and does not splash product areas.
- **Drying:** air knife or warm-air stage to remove residual water. Standing water supports microbial growth.
- **Verification:** sensors for flow, pressure, temperature, and chemical concentration, with recorded cycle parameters for each wash.

#### Internal Path Cleaning

For vacuum and fluid paths inside an end-effector:

- Provide **flush ports** where cleaning fluid can be circulated or pulsed through the channel.
- Include **drain ports** at low points so that fluid and soil do not remain.
- Use **filters and traps** that can be removed or cleaned without disturbing the whole assembly.
- Verify that **check valves** and ejector internals are cleanable or are replaced on a defined schedule. They are common hidden soil traps.
- After flushing, **dry the path** with filtered compressed air where moisture control matters, and confirm that the air meets site purity requirements.

#### Manual Cleaning Support

Manual cleaning remains common. Design for it by:

- providing a defined, safe parking position and lockout so that operators can reach the tool safely;
- documenting disassembly steps with photographs or checklists;
- using fasteners that match a small set of standard tools;
- marking removable parts and orientation so that reassembly errors do not compromise seals.

### Pharmaceutical and Cleanroom Considerations

In pharmaceutical settings, cleaning is a validated process and cleanability links directly to regulatory expectations.

- **Cleaning validation:** a documented demonstration that the cleaning procedure consistently reduces residues (product, detergent, and microbial) to predetermined acceptance limits. Regulatory expectations are reflected in guidance such as 21 CFR 211.67 and, in the EU, GMP Annex 15 [Verify current editions].
- **Worst-case selection:** the validation often targets the hardest-to-clean product, the hardest-to-clean location, and the lowest-solubility residue. Hard-to-clean locations on an end-effector (seal joints, crevices, pivots) are natural worst-case sampling sites.
- **Acceptance limits:** commonly derived from health-based exposure limits (such as the permitted daily exposure, PDE), 10 ppm carryover, and a visually clean criterion. The calculation uses a health-based approach, and the specific method is set by the company's validated procedure and applicable regulation [Verify].
- **Residue sampling:** swab sampling of defined areas (typically with the swab recovery factor determined), rinse sampling, and total organic carbon (TOC) analysis are widely used techniques.
- **Hold times:** documented dirty-hold and clean-hold times define how long equipment can wait before cleaning and before use.
- **Sterilization and decontamination:** CIP/SIP combinations, vaporized hydrogen peroxide (VHP), and steam. Materials must tolerate the cycle count. Cleaning must precede sterilization, because soil shields microorganisms from the sterilant.
- **Cleanroom behavior:** surfaces must be non-shedding and must not generate particles during cleaning and wiping. Cleanroom classification follows ISO 14644-1 and EU GMP grades [Verify].

**Swab residue calculation**

A recovered swab result is corrected by the recovery factor, then scaled by the swabbed area to the total product-contact area.

$$\text{Residue}_{\text{surface}} = \frac{m_{\text{swab}}}{R \times A_{\text{swab}}}$$

where $m_{swab}$ is the measured mass on the swab, $R$ is the recovery factor (as a fraction), and $A_{swab}$ is the swabbed area.

**Example**

A swab of a $25\,cm^2$ area measures $50\,\mu g$ of residue. The validated recovery factor is 80% ($R = 0.80$):

$$\text{Residue}_{\text{surface}} = \frac{50\,\mu g}{0.80 \times 25\,cm^2} = 2.5\,\mu g/cm^2$$

**Output**

The corrected surface residue is $2.5\,\mu g/cm^2$. This value is then compared with the site's acceptance limit per unit area, which is derived from the product's health-based limit and shared-equipment surface area.

### Verifying Cleanability and Cleaning Efficacy

Two distinct questions must be answered: whether the design is *cleanable* (a design attribute), and whether a given cleaning procedure *is cleaning* the equipment (a process outcome).

| Method | What it shows | Notes |
| --- | --- | --- |
| Visual inspection | Gross soil, damage, residue | Use adequate lighting and inspection aids such as borescopes and mirrors. Visual-clean criterion is often part of acceptance but never sufficient alone |
| ATP bioluminescence | Rapid indicator of organic residue and microbial presence | Fast and widely used, but results depend on the soil and the sanitizers present. Treat as a relative indicator, not an absolute microbial count |
| Protein or carbohydrate swabs | Residual organic soil on surfaces | Rapid colorimetric kits for allergen and residue control. Sensitivity varies by kit |
| Allergen-specific tests (ELISA or lateral flow) | Allergen carryover | Needed where changeovers involve allergens |
| Microbiological swabs and contact plates | Viable microbial counts | Delayed results. Used in environmental monitoring programs |
| Rinse-water sampling | Residue or conductivity in final rinse water | Good for internal paths and closed circuits |
| Conductivity and pH of rinse | Confirms removal of detergent | Indicates chemical removal, not soil removal |
| Total organic carbon (TOC) | Quantitative organic residue | Common in pharma, for both swab and rinse samples |
| Fluorescent or visible tracer soil | Maps cleaning coverage | See below |
| EHEDG-style cleanability test | Compares equipment against a reference under controlled soiling | Used for formal certification of hygienic design |

**Tracer-soil coverage testing**

A practical, low-cost development method is to apply a visible or fluorescent tracer (or a standard test soil) to the end-effector, run the actual wash cycle, and inspect where residue remains. Under UV light, a fluorescent tracer reveals missed surfaces. [Inference] This highlights shadowed areas and tests the nozzle layout and robot wash motion. The tracer must be a material that can be safely used in the facility, and the test should be carried out during development or commissioning, not on a running food line without approval.

**EHEDG-style cleanability testing**

EHEDG publishes test methods for evaluating the cleanability of equipment, including in-place cleaning tests for closed equipment and a method for open or manual-cleaning equipment [Verify current document numbers and scope]. The general approach is to soil the equipment with a defined test soil, clean it under defined, reproducible conditions, and compare the residual soil with that of a reference. Test details differ by method. Consult the current EHEDG guidelines before planning a test.

**Sampling plan considerations**

- Include worst-case locations: seal joints, fastener heads, pivots, bellows folds, filter housings, and tool-changer interfaces.
- Sample after cleaning but before sanitizing where the aim is to evaluate soil removal.
- Define acceptance criteria before testing, not after.
- Repeat on several cycles, because a single clean result does not demonstrate consistency.

### Cleaning Validation Lifecycle

```mermaid
flowchart TD
    A["Define cleaning requirements: soil, hazards, allergens, regulations"] --> B["Design for cleanability: geometry, materials, access"]
    B --> C["Develop cleaning procedure: method, chemistry, time, temperature, mechanics"]
    C --> D["Laboratory and tracer testing on prototype"]
    D --> E["Define sampling plan and acceptance criteria"]
    E --> F["Execute validation runs, replicate cycles"]
    F --> G{"Acceptance criteria met on all runs?"}
    G -- "No" --> H["Root cause: design change or procedure change"]
    H --> C
    G -- "Yes" --> I["Document validated procedure and parameters"]
    I --> J["Routine verification: visual, ATP, swabs, trending"]
    J --> K{"Change in product, chemistry, equipment, or process?"}
    K -- "Yes" --> L["Change control and revalidation"]
    L --> C
    K -- "No" --> J
```

### Common Failure Modes

| Failure | Typical cause | Prevention |
| --- | --- | --- |
| Residue at seal joints | Open grooves, gap between seal and surface | Captive flush seals, controlled compression |
| Biofilm in suction cup folds | Deep convolutions and moisture retention | Smooth profiles, removable cups, drying step |
| Contamination from internal vacuum path | Dead legs, uncleaned check valves and filters | Flush ports, drain points, scheduled element replacement |
| Persistent residue under fasteners | Recessed heads, exposed threads | Hygienic fasteners, flush profiles |
| Corrosion pits harboring soil | Chloride attack, wrong stainless grade, poor passivation | Correct material, passivation, chemistry control |
| Elastomer cracking or swelling | Chemical or thermal incompatibility | Compatibility testing and replacement intervals |
| Chemical residues carried into product | Inadequate final rinse, trapped solution in cavities | Drainage, rinse verification (pH, conductivity) |
| Trapped water after cleaning | Poor drainage, no drying step | Drainable orientation, air knife or drying cycle |
| Cleaning shadow regions | Nozzle layout and robot pose do not reach surfaces | Tracer-soil mapping, nozzle and motion redesign |
| Cross-contamination by wash water splash | Poor containment at wash station | Enclosure, directional drainage, separation from product zone |

### Python Example: Validating a Wash Cycle Record

This sketch (Python 3.10 or later) compares logged parameters of a wash cycle against a validated recipe. It is a teaching example. A production system uses the plant's qualified data-acquisition and quality systems.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Recipe:
    min_temp_c: float
    max_temp_c: float
    min_conc_pct: float
    max_conc_pct: float
    min_time_s: float
    min_flow_lpm: float


@dataclass
class Stage:
    name: str
    temp_c: float
    conc_pct: float
    time_s: float
    flow_lpm: float


def check_stage(stage: Stage, recipe: Recipe) -> list[str]:
    issues = []
    if not recipe.min_temp_c <= stage.temp_c <= recipe.max_temp_c:
        issues.append(f"{stage.name}: temperature {stage.temp_c} C outside {recipe.min_temp_c}-{recipe.max_temp_c} C")
    if not recipe.min_conc_pct <= stage.conc_pct <= recipe.max_conc_pct:
        issues.append(f"{stage.name}: concentration {stage.conc_pct}% outside {recipe.min_conc_pct}-{recipe.max_conc_pct}%")
    if stage.time_s < recipe.min_time_s:
        issues.append(f"{stage.name}: contact time {stage.time_s} s below {recipe.min_time_s} s")
    if stage.flow_lpm < recipe.min_flow_lpm:
        issues.append(f"{stage.name}: flow {stage.flow_lpm} L/min below {recipe.min_flow_lpm} L/min")
    return issues


# Illustrative values only, not recommended cleaning parameters.
recipes = {
    "alkaline": Recipe(55.0, 70.0, 1.0, 2.0, 300.0, 12.0),
    "acid": Recipe(40.0, 60.0, 0.5, 1.5, 180.0, 12.0),
}

log = [
    Stage("alkaline", 62.0, 1.5, 320.0, 14.0),
    Stage("acid", 35.0, 1.0, 200.0, 13.0),
]

for stage in log:
    problems = check_stage(stage, recipes[stage.name])
    print(*(problems or [f"{stage.name}: OK"]), sep="\n")
```

**Output**

```text
alkaline: OK
acid: temperature 35.0 C outside 40.0-60.0 C
```

### Worked Example: Designing a Cleanable Vacuum Gripper

**Application data (assumed for illustration):** a vacuum gripper handles raw, fatty, chilled protein. The plant uses a daily alkaline foam, acid rinse, and sanitizing step. The robot parks at an automated wash station at shift end, and cups are also inspected manually each day.

| Design decision | Specification | Rationale |
| --- | --- | --- |
| Cup interface | Tool-free quick-release cups with smooth, shallow-fold geometry | Allows removal for COP and reduces fold-trapped soil |
| Cup material | Compound selected against fats and the plant's chemistry, with food-contact documentation, in a non-food contrasting color | Resists swelling and is visible if fragments occur |
| Pad plate | Continuous 316L plate with rounded edges and flush fasteners | Removes crevices and exposed threads |
| Vacuum path | Short straight channels, a low-point drain port, a flush port, and a removable filter element | Enables internal flushing and drainage, and removes dead legs |
| Check valves and ejector | Cleanable-design or scheduled replacement, mounted outside the splash zone where possible | These components are frequent hidden soil traps |
| Body | Welded stainless body, sealed hollow sections, captive flush seals | Removes seal grooves and hidden cavities |
| Wash pose | Cups facing downward, vacuum ports open to drain, program rotation during rinse | Ensures drainage and exposes shadowed surfaces |
| Wash station | Nozzles arranged from tracer-soil mapping, dosing monitored, air-knife dry stage | Confirms coverage and removes standing water |
| Verification | Tracer mapping at development, then swabs (ATP and microbiological) at worst-case locations over replicate cycles, with a borescope inspection of the vacuum path | Demonstrates cleanability and then checks routine performance |
| Controls | Wash parameters logged, cup replacement interval defined, change control for chemistry or product changes | Keeps the validated state in service |

### Common Pitfalls

- Relying on the chemistry to compensate for geometry that the cleaning medium cannot reach.
- Treating a "CIP-compatible" claim for a component as evidence that the assembled end-effector is cleanable.
- Cleaning validation performed only on easy-to-reach surfaces rather than on worst-case locations.
- Using ATP readings as absolute pass/fail evidence without understanding their limits and the effect of sanitizer residues.
- Ignoring internal vacuum and pneumatic paths, where hidden soil accumulates.
- Skipping the drying step, which leaves moisture that supports microbial growth.
- Adding hygienic seals or covers that themselves create new crevices or cannot be cleaned.
- Assuming a clean visual appearance means that residues, allergens, or chemicals have been removed.
- Changing a detergent, product, or robot wash pose without revalidating.
- Selecting materials by cost without considering cleaning chemistry, leading to corrosion pits and polymer crazing that become soil traps.
- Cleaning after sterilization steps rather than before them, when soil protects microorganisms from the sterilant.

### Conclusion

Clean-in-Place and cleanability design for end-effectors combines process knowledge (Sinner's Circle, soil and chemistry selection, turbulent flow and spray coverage) with geometric and material design (no niches, drainable shapes, smooth surfaces, hygienic joints, compatible materials) and with verification practice (tracer mapping, swabs, ATP, rinse analysis, formal cleanability tests). Since end-effectors are open and mechanically complex, the most reliable strategy usually combines automated wash stations for routine cleaning, internal flush and drain features for fluid paths, and quick-release product-contact parts for thorough off-line cleaning. Define worst-case locations, set acceptance criteria before testing, validate over replicate cycles, and maintain the validated state through change control.

**Next Steps**

- Map each end-effector assembly for shadow regions, crevices, dead legs, and trapped-water locations.
- Obtain the plant's cleaning SSOPs and cleaning chemistry data, and confirm material compatibility.
- Develop a tracer-soil test to optimize nozzle layout and robot wash motion.
- Define worst-case sampling locations, acceptance criteria, and a sampling plan before validation.
- Establish replacement intervals for cups, seals, filters, and check valves, and put chemistry and process changes under change control.

**Related Topics**

- Hygienic Design Principles and EHEDG Guidelines
- Washdown and Ingress Protection
- Food-Grade Seals, Elastomers, and Gaskets
- Cleaning Validation and Residue Acceptance Limits
- Environmental Monitoring and Allergen Control
- Quick-Change Tooling and Tool-Changer Hygiene
- Robot Wash Stations and Automated Cleaning Cells
- Sterilization and Vaporized Hydrogen Peroxide Compatibility
- Surface Finish, Electropolishing, and Passivation