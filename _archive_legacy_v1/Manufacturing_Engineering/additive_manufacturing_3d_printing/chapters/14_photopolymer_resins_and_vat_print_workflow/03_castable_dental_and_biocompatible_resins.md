## Castable, Dental and Biocompatible Resins


### Scope and Definitions

Vat photopolymerization (VPP, as defined in ISO/ASTM 52900) is an additive manufacturing process in which a liquid photopolymer in a vat is selectively cured by light, layer by layer. The common implementations are SLA (laser), DLP (projector) and LCD/MSLA (masked LCD panel). Most VPP resins are free-radical acrylate or methacrylate systems that cure at 365-405 nm.

This topic covers three overlapping resin families that are formulated, validated and regulated for specific end uses:

| Family | Core purpose | Defining requirement |
| --- | --- | --- |
| Castable resins | Sacrificial patterns for investment casting or press-ceramic processes | Clean burnout, low residue, controlled thermal expansion |
| Dental resins | Models, guides, appliances, provisional and permanent restorations, denture components | Accuracy, mechanical strength, regulatory clearance for the intended use |
| Biocompatible resins | Parts contacting skin, mucosa, tissue or bone | Biological safety demonstrated per ISO 10993 for a defined contact type and duration |

These categories are not mutually exclusive. A castable dental resin can be an uncleared pattern material, because the pattern is destroyed before the patient ever sees the part. A denture-base resin must be both a dental material and a biocompatible one.

**Key Points**

- Castable resins are judged by what they leave behind (ash and residue) and how they expand when heated.
- Dental resins are judged by accuracy, mechanical standards and intended-use clearance.
- Biocompatibility applies to the whole validated workflow (resin, printer, wash solvent, post-cure unit, parameters), not to the liquid resin alone.
- Under-cured, solvent-contaminated or unvalidated parts can fail biological and mechanical requirements even when the resin itself is certified.

### Photopolymer Chemistry Refresher

A VPP resin is a formulated mixture. Each component affects castability, mechanical behavior and biological safety.

| Component | Typical examples | Function | Relevance to this topic |
| --- | --- | --- | --- |
| Oligomers | Urethane dimethacrylate (UDMA), Bis-GMA, Bis-EMA, aliphatic urethane acrylates | Backbone of the network; sets toughness and modulus | Determines strength and water sorption |
| Reactive diluents (monomers) | TEGDMA, isobornyl methacrylate, HEMA | Reduce viscosity; tune crosslink density | Residual monomer drives leachables and irritation |
| Photoinitiators | TPO, BAPO (phosphine oxides), camphorquinone plus amine | Generate radicals under light | Must absorb at the printer wavelength; residues matter for toxicology |
| Fillers | Silica, zirconia, glass-ceramic nanoparticles (silane-treated) | Raise stiffness, wear resistance and opacity | Used in permanent crown resins; cause sedimentation and higher viscosity |
| Wax or low-ash components | Wax particles, long-chain acrylates | Soften, melt or burn out cleanly | Characteristic of castable resins |
| Pigments and UV absorbers | Dyes, benzotriazole-type absorbers | Control shade and limit light penetration | Affect cure depth and detail |

Camphorquinone absorbs near 468 nm, so printers at 385 or 405 nm generally depend on phosphine-oxide photoinitiators. Some phosphine-oxide initiators, notably TPO, have been classified as reproductive toxicants under EU chemicals regulation. This has driven reformulation work in several product lines [Unverified for any specific product; check the current safety data sheet].

#### Cure Physics: The Working Curve

The Jacobs working curve relates cure depth $C_d$ to the radiant exposure $H$ delivered at the resin surface:

$$C_d = D_p \ln\left(\frac{H}{H_c}\right)$$

Here $D_p$ is the penetration depth (the depth at which intensity falls to $1/e$) and $H_c$ is the critical exposure at which the resin gels. Radiant exposure is irradiance times time:

$$H = I\,t$$

For reliable layer adhesion, the cure depth must exceed the layer thickness. The exposure needed for a target cure depth $C_d$ is:

$$H = H_c \exp\left(\frac{C_d}{D_p}\right)$$

**Example**

Fit $D_p$ and $H_c$ from measured cure-depth data (synthetic values for illustration).

```python
import numpy as np

H = np.array([10, 20, 40, 80, 160])                  # radiant exposure, mJ/cm^2
Cd = np.array([51.1, 120.4, 189.7, 259.0, 328.3])    # measured cure depth, um

# Cd = Dp*ln(H) - Dp*ln(Hc)  ->  linear fit of Cd against ln(H)
slope, intercept = np.polyfit(np.log(H), Cd, 1)
Dp = slope
Hc = np.exp(-intercept / slope)

print(f"Dp = {Dp:.2f} um, Hc = {Hc:.2f} mJ/cm^2")

# Exposure for a 100 um cure depth (2x a 50 um layer)
H_target = Hc * np.exp(100 / Dp)
print(f"Exposure for 100 um cure depth: {H_target:.1f} mJ/cm^2")
```

**Output**

```text
Dp = 99.98 um, Hc = 6.00 mJ/cm^2
Exposure for 100 um cure depth: 16.3 mJ/cm^2
```

Real resins show noisier data. Filled and pigmented resins in particular depart from the ideal logarithmic form [Inference: because scattering and absorption both contribute to attenuation]. Manufacturer print profiles already encode a validated exposure, so change exposure only through a documented validation process for regulated parts.

### Castable Resins

#### Purpose and Applications

Castable resins produce sacrificial patterns for lost-wax investment casting. The pattern is invested in a refractory slurry, burned out and replaced by metal (or by pressed ceramic). Typical uses:

- **Jewelry:** rings, pendants and filigree cast in gold, silver, bronze or platinum.
- **Dental metal:** crowns, copings, bridge frameworks and cast partial denture frameworks (for example cobalt-chromium).
- **Press ceramics:** patterns burned out of the investment so lithium disilicate or similar ingots can be pressed into the cavity.
- **Small industrial parts:** prototypes and low-volume metal parts with complex geometry.

#### Material Types

| Type | Concept | Strength | Limitation |
| --- | --- | --- | --- |
| Wax-filled photopolymer | Resin loaded with wax (some commercial products state roughly 20-40% wax by weight; verify on the datasheet) | Wax melts and flows out at low temperature, relieving pressure on the investment | Softer and more fragile; fine features may be delicate |
| Low-ash acrylic or methacrylic | Rigid polymer designed to depolymerize and burn with minimal residue | Strong and crisp detail | Higher expansion risk; needs hollowing or lattice design and a careful schedule |
| Dental castable (PMMA-like or low-residue methacrylate) | Optimized for crown, coping and framework patterns | Compatible with dental phosphate-bonded investments | Clearance and investment compatibility are product-specific |
| Hybrid | Combines wax-like and rigid fractions | Balances handling and burnout | Product-specific behavior |

Linear PMMA tends to unzip to methyl methacrylate vapor at roughly 300-400 °C and burn out cleanly. Highly crosslinked networks pyrolyze less cleanly and leave more char, so they depend more on oxygen access in the mold and on a slow, staged burnout [Inference: general polymer degradation behavior; actual residue varies by formulation and furnace atmosphere].

#### Thermal Expansion and Investment Cracking

On heating, the polymer pattern expands much faster than the surrounding refractory investment. The mismatch loads the investment shell and can crack it, which shows up as fins and flash on the cast metal.

The linear expansion of a feature of length $L$ over a temperature rise $\Delta T$ is:

$$\Delta L = \alpha\, L\, \Delta T$$

**Example**

Illustrative values (not measured data): a polymer with $\alpha \approx 120 \times 10^{-6}\,\mathrm{K^{-1}}$ and an investment with $\alpha \approx 14 \times 10^{-6}\,\mathrm{K^{-1}}$, over a 20 mm feature heated by 150 K:

$$\Delta L_{polymer} = 120\times10^{-6} \times 20 \times 150 = 0.36\ \mathrm{mm}$$



$$\Delta L_{investment} = 14\times10^{-6} \times 20 \times 150 = 0.042\ \mathrm{mm}$$

The pattern tries to grow about 0.32 mm more than the cavity can accommodate. A solid pattern with a large section is the worst case, because the stress concentrates in the thin investment wall around it. The mitigations follow directly from this mismatch:

- **Hollow the pattern** and add a lattice or honeycomb internal structure, similar to the QuickCast build style used in SLA casting workflows.
- **Add drain holes** so uncured resin and gas can escape (drain trapped liquid resin before post-curing).
- **Use a wax-filled resin** so softening and melting happen before expansion peaks.
- **Slow the early ramp** so the pattern softens and the investment dries uniformly.
- **Keep sufficient investment thickness** around the pattern; a common guideline for jewelry flasks is about 6 mm (1/4 in).

#### Pattern Design Rules

| Topic | Guideline |
| --- | --- |
| Wall thickness | Use the manufacturer's stated minimum feature size; hollow thick sections |
| Sprues | Attach at the thickest section so metal flows from heavy to light sections |
| Vents and drains | Place at the lowest and highest points of hollow patterns |
| Orientation | Tilt critical faces (for example 30-45°) to reduce suction forces and visible layer steps on show surfaces |
| Supports | Place on non-critical or hidden surfaces; use fine tips so the contact marks remove easily |
| Layer thickness | Commonly 25-50 µm for jewelry and fine dental detail |
| Surface finish | The investment copies every layer line, so metal surface quality tracks pattern surface quality |

#### Burnout Schedule

Burnout is staged so that moisture leaves first, the pattern softens or melts and drains, and the remaining polymer pyrolyzes without cracking the investment. Schedules vary with resin, investment, flask size and alloy, so the manufacturer's schedule overrides the generic profile shown here.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-labelledby="burnoutTitle">
<title id="burnoutTitle">Illustrative Investment Burnout Profile (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Illustrative Investment Burnout Profile (svg_diagram)</text>
<line x1="70" y1="40" x2="600" y2="40" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="100" x2="600" y2="100" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="160" x2="600" y2="160" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="220" x2="600" y2="220" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="280" x2="600" y2="280" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="280" stroke="currentColor" stroke-width="1.5" />
<text x="62" y="284" text-anchor="end" font-size="11" fill="currentColor">0</text>
<text x="62" y="224" text-anchor="end" font-size="11" fill="currentColor">200</text>
<text x="62" y="164" text-anchor="end" font-size="11" fill="currentColor">400</text>
<text x="62" y="104" text-anchor="end" font-size="11" fill="currentColor">600</text>
<text x="62" y="44" text-anchor="end" font-size="11" fill="currentColor">800</text>
<text x="70" y="298" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="170" y="298" text-anchor="middle" font-size="11" fill="currentColor">2</text>
<text x="270" y="298" text-anchor="middle" font-size="11" fill="currentColor">4</text>
<text x="370" y="298" text-anchor="middle" font-size="11" fill="currentColor">6</text>
<text x="470" y="298" text-anchor="middle" font-size="11" fill="currentColor">8</text>
<text x="570" y="298" text-anchor="middle" font-size="11" fill="currentColor">10</text>
<text x="335" y="322" text-anchor="middle" font-size="12" fill="currentColor">Time (h)</text>
<text transform="rotate(-90 20 160)" x="20" y="160" text-anchor="middle" font-size="12" fill="currentColor">Temperature (°C)</text>
<polyline points="70,272.5 120,235 170,235 245,175 295,175 370,115 420,115 470,61 545,61" fill="none" stroke="#d9534f" stroke-width="3" />
<text x="145" y="226" text-anchor="middle" font-size="11" fill="currentColor">Hold 1</text>
<text x="270" y="166" text-anchor="middle" font-size="11" fill="currentColor">Hold 2</text>
<text x="395" y="106" text-anchor="middle" font-size="11" fill="currentColor">Hold 3</text>
<text x="507" y="52" text-anchor="middle" font-size="11" fill="currentColor">Hold 4</text>
</svg>

The profile above is a generic illustration of the staged shape, not a schedule to copy. A typical logic:

| Stage | Illustrative temperature | Purpose |
| --- | --- | --- |
| Hold 1 | About 150 °C | Dry the investment and soften or melt wax-like components |
| Hold 2 | About 350 °C | Begin controlled polymer breakdown and vapor release |
| Hold 3 | About 550 °C | Remove the majority of carbonaceous residue |
| Hold 4 | About 730 °C (jewelry, gypsum-bonded) or higher (phosphate-bonded dental investments) | Complete burnout and bring the mold to casting temperature |

Slow ramps of a few °C per minute are common in published schedules, and an oxygen-rich, vented furnace atmosphere helps char oxidize [Inference: general practice; verify per resin].

#### Investment and Alloy Compatibility

| Investment | Typical use | Considerations |
| --- | --- | --- |
| Gypsum-bonded | Jewelry casting of gold, silver and bronze | Generally limited to burnout temperatures around 700-750 °C; sulfur compounds released from gypsum above that range can contaminate some alloys and cause porosity |
| Phosphate-bonded | Dental alloys (such as CoCr), platinum, press ceramics | Withstands higher burnout temperatures; expansion behavior is tuned with special liquids |
| Titanium-specific (magnesia-based) | Reactive metals | Requires specialized casting equipment [verify per supplier] |

Resin and investment compatibility is product-specific. Residual uncured resin or photoinitiator on the surface can interfere with investment setting and produce rough, pitted metal surfaces, and some resin and investment pairings are not validated by the supplier.

#### Castable Workflow

```mermaid
flowchart TD
    A["Design pattern: hollow or lattice, sprue and vent planning"] --> B["Print castable resin at 25-50 um layers"]
    B --> C["Wash: validated solvent and time"]
    C --> D["Dry fully and apply controlled post-cure"]
    D --> E["Remove supports and finish surface"]
    E --> F["Assemble pattern tree"]
    F --> G["Invest: vacuum mix and pour"]
    G --> H["Set and dry investment"]
    H --> I["Burnout: staged ramp and holds"]
    I --> J["Cast metal or press ceramic"]
    J --> K["Divest, clean and finish"]
    I -.->|"Residue or cracks found"| L["Inspect flask and adjust pattern or schedule"]
```

Post-processing details specific to castable resins:

- **Wash time:** prolonged isopropyl alcohol (IPA) soaking can soften or swell some wax-filled patterns, so follow the stated limits.
- **Drying:** residual solvent trapped in surface layers can cause bubbles and rough castings.
- **Post-cure:** castable resins often use lighter post-cure than structural resins. Over-curing increases rigidity and crack risk, while under-curing leaves tacky surfaces that inhibit investment [Inference: consistent with typical manufacturer guidance, which differs per product].

**Example**

A jewelry ring pattern (illustrative workflow, not a validated procedure):

| Step | Action |
| --- | --- |
| 1 | Orient the ring at about 40° with supports on the inner band; scale per the resin's calibration profile |
| 2 | Print at 25 µm layers with the manufacturer's castable profile |
| 3 | Wash for the specified time in fresh IPA, then dry thoroughly |
| 4 | Post-cure per the datasheet; remove supports with flush cutters |
| 5 | Sprue the ring to a wax or resin tree; invest under vacuum |
| 6 | Run the manufacturer's burnout cycle; cast at the alloy's recommended temperature |
| 7 | Quench or bench-cool, divest, pickle and polish |

#### Common Castable Defects

| Symptom | Likely cause | Corrective direction |
| --- | --- | --- |
| Black residue or porosity on metal | Incomplete burnout or insufficient oxygen | Extend final hold; improve venting; thin or hollow the pattern |
| Fins or flash on casting | Cracked investment from pattern expansion | Hollow the pattern; slow early ramp; add drains |
| Rough, pitted surface | Residual resin or solvent inhibiting investment; layer lines | Improve wash and dry; adjust post-cure; reduce layer height |
| Incomplete fill | Poor sprue or vent design; casting temperature too low | Re-gate; confirm alloy and flask temperatures |
| Dimensional error | Print compensation, investment expansion, metal shrinkage | Calibrate with a test casting and adjust scaling |
| Gas porosity with high-temperature gypsum burnout | Sulfur compounds from gypsum breakdown | Stay within the investment's rated temperature or switch investment type |

### Dental Resins

#### Application Classes

Dental VPP resins are chosen by intended use. Regulatory classification, contact duration and mechanical demands all vary, so one dental resin rarely fits several categories.

| Application | Material traits | Typical contact and duration | Notes |
| --- | --- | --- | --- |
| Study and ortho models | Rigid, opaque, dimensionally stable | Not patient-contacting | High accuracy matters more than strength; thermoforming (aligner) models need low-moisture, heat-tolerant resin |
| Die models and implant models | Stiff, accurate, sometimes with soft gingiva-mask resin | Not patient-contacting | Margins and implant analogs must remain precise |
| Surgical guides | Rigid, often transparent or tinted | Short-term mucosa or tissue contact | Resin must tolerate the specified sterilization method |
| Custom impression trays | Stiff, easy to trim | Short-term mucosal contact | Dimensional stability matters |
| Occlusal splints and night guards | Tough, wear-resistant, sometimes flexible | Long-term mucosal contact | Fracture resistance and surface finish are critical |
| Provisional crowns and bridges | Shade-matched methacrylate, filled | Short- to medium-term oral contact | Intended wear time is product-specific |
| Permanent crowns, inlays and veneers | Ceramic-filled hybrid resin | Long-term oral contact | Wear, strength and shade stability are essential; supplier-cleared |
| Denture bases and denture teeth | Pink or tooth-shaded; strong and low-sorption | Long-term mucosal contact | Often bi-material; denture bases are subject to polymer standards |
| Indirect bonding trays | Flexible or semi-rigid | Short-term | Accuracy of bracket position is the key metric |
| Direct-printed clear aligners | Shape-memory or thermoplastic-like photopolymer | Long-term mucosal contact | An emerging category; cleared products are specific to a workflow [Unverified for any named product] |

#### Composition and Property Drivers

- **Filled hybrid resins** pair a UDMA or Bis-GMA matrix with silane-treated ceramic nanofillers. Filler loading increases wear resistance and stiffness but raises viscosity and sedimentation, so these resins often need mixing before printing and sometimes heated vats.
- **Water sorption** swells polymer networks and can affect dimensional stability, color and long-term strength. Standards for restorative and denture materials set sorption and solubility limits.
- **Surface roughness** drives plaque retention; a roughness near $R_a = 0.2\ \mu m$ is a widely cited threshold below which further polishing yields little biofilm benefit.
- **Color stability** depends on residual initiator, post-cure temperature and the oxygen barrier used.

#### Standards Frequently Referenced

| Standard | Scope |
| --- | --- |
| ISO 20795-1 | Denture base polymers (flexural properties, residual monomer, water sorption and solubility) |
| ISO 4049 | Polymer-based restorative materials |
| ISO 10477 | Polymer-based crown and veneering materials |
| ISO 7405 | Preclinical biocompatibility evaluation of dental medical devices |
| ISO 10993 series | Biological evaluation of medical devices |
| ISO 13485 | Quality management for medical device manufacturers |
| ISO 14971 | Risk management for medical devices |

For denture base resins, minimum flexural strength is commonly cited around 65 MPa with a modulus around 2,000 MPa for heat-polymerized materials, and some light-activated classes carry different limits. The numbers are edition-dependent, so check the current text of the standard.

#### Dimensional Accuracy

Accuracy is expressed as trueness (closeness to nominal) and precision (repeatability). Typical contributors to error are:

- **Polymerization shrinkage:** volumetric shrinkage for unfilled acrylates is often several percent. For small shrinkage, the linear value is roughly one third of the volumetric value:

$$\epsilon_L \approx \frac{\epsilon_V}{3}$$

For $\epsilon_V = 6\%$, the exact relation gives $\epsilon_L = 1 - (1-0.06)^{1/3} \approx 2.1\%$. In practice, most shrinkage is accommodated during layer-by-layer building, and manufacturers compensate with calibrated scaling in their profiles. Avoid manual scaling of dental parts unless following a validated procedure.

- **Build orientation and supports:** published studies report that orientation changes trueness for crowns, dies and models, with results depending on the printer and resin. A common practice is to place supports on non-critical, non-margin surfaces.
- **Layer thickness:** thinner layers generally improve surface detail but increase print time. Many dental profiles use 50 µm or 100 µm.
- **Post-cure distortion:** thin or asymmetric parts can warp when cured while still unsupported.
- **Marginal fit:** a marginal gap of about 120 µm is a commonly cited clinical acceptability threshold for crowns.

#### Dental Workflow

```mermaid
flowchart TD
    A["Intraoral scan or CAD design"] --> B["Select resin matched to intended use and printer"]
    B --> C["Nest and orient: protect margins, add supports"]
    C --> D["Print with validated profile"]
    D --> E["Two-stage wash: used solvent then fresh solvent"]
    E --> F["Dry fully"]
    F --> G["Post-cure per IFU: wavelength, dose, temperature, atmosphere"]
    G --> H["Support removal and polish"]
    H --> I["Inspect: fit, defects, tackiness"]
    I --> J{"Pass?"}
    J -->|"Yes"| K["Disinfect or sterilize if specified and release with traceability record"]
    J -->|"No"| L["Reprint or rework per procedure"]
    L --> C
```

#### Post-Processing Essentials

| Step | Purpose | Cautions |
| --- | --- | --- |
| Wash (often IPA at high concentration, or a resin-specific solvent) | Remove uncured resin | Excess soak time can swell or crack parts; contaminated solvent leaves residue |
| Drying | Remove solvent before curing | Residual solvent affects cure, color and biocompatibility |
| Post-cure | Raise degree of conversion and mechanical properties | Wavelength, irradiance, time, temperature and atmosphere (air or inert) are all specified; changing units invalidates the validation |
| Oxygen barrier (for example glycerin gel) | Prevent surface tackiness from oxygen inhibition | Rinse thoroughly afterward |
| Finishing and polishing | Reduce roughness, remove support marks | Use dedicated tools to avoid cross-contamination |
| Glaze or coating (where cleared) | Improve gloss and wear | Use only products cleared with the resin |

Post-cure dose is the product of irradiance and time, so a unit delivering 20 mW/cm² for 30 min supplies:

$$H = 20\ \mathrm{mW/cm^2} \times 1800\ \mathrm{s} = 36\ \mathrm{J/cm^2}$$

Measure irradiance with a radiometer, because lamp aging reduces output over time.

**Example**

A surgical guide workflow (illustrative; the resin's instructions for use control):

| Step | Action |
| --- | --- |
| 1 | Design the guide with sleeve positions and inspection windows; check wall thickness against the datasheet |
| 2 | Print on the validated printer using the resin's profile, with supports away from the implant sleeve seat |
| 3 | Two-stage wash, dry, then post-cure in the validated unit |
| 4 | Inspect with a seating check on the printed model; confirm sleeve fit and absence of tackiness |
| 5 | Disinfect or sterilize with the method named in the instructions for use, then log lot and cycle parameters |

**Example**

A permanent crown (ceramic-filled hybrid resin):

| Step | Action |
| --- | --- |
| 1 | Mix the resin as instructed (sedimentation of fillers is common) and bring it to the specified vat temperature |
| 2 | Orient with margins on the non-supported side; print at the stated layer thickness |
| 3 | Wash with the specified solvent and time; dry completely |
| 4 | Post-cure at the stated dose and temperature, often in an inert or heated environment |
| 5 | Remove supports, finish and polish; check marginal fit and occlusion |

#### Troubleshooting

| Symptom | Likely cause | Direction |
| --- | --- | --- |
| Sticky or tacky surface | Oxygen inhibition; under-cure; residual resin | Use oxygen barrier or inert post-cure; check dose and wash |
| Brittle fracture or cracking | Over-cure; excessive solvent soak; unsupported thin sections | Follow wash and cure limits; redesign wall thickness |
| Poor fit | Orientation, support location or scaling error | Reorient; use manufacturer calibration |
| Discoloration | Over-cure, heat or aged resin | Reduce post-cure; replace expired resin |
| Layer delamination | Insufficient exposure or cold resin | Verify irradiance; warm vat if specified |
| Cytotoxicity concerns | Incomplete wash or cure; contaminated equipment | Use fresh solvent, dedicated equipment and measured doses |

### Biocompatible Resins

#### What Biocompatibility Means

Biocompatibility is the ability of a material to perform with an appropriate host response in a specific application. It is a property of the material in its final manufactured form, for a defined contact type and duration, and not a general property of the resin chemistry. "Biocompatible" on a datasheet is only meaningful when backed by a test report stating the standard, endpoints, sample preparation and the exact workflow used.

#### ISO 10993 Framework

ISO 10993-1 sets out a risk-based approach to biological evaluation. The device is categorized by contact type and contact duration, and a biological evaluation plan selects endpoints.

| Contact category | Examples relevant to VPP | Notes |
| --- | --- | --- |
| Surface device: intact skin | Hearing-aid shells, orthotic components | Shortest list of endpoints |
| Surface device: mucosal membrane | Dentures, aligners, splints, short-term guides | Common for dental resins |
| Surface device: breached or compromised surface | Wound-contact aids | More stringent evaluation |
| External communicating: tissue, bone or dentin | Surgical guides contacting bone or tissue | Often limited duration |
| Implant: tissue or bone | Patient-specific implants | Rare for photopolymers; extensive evaluation |

Contact duration classes in ISO 10993-1 are limited (up to 24 hours), prolonged (more than 24 hours up to 30 days) and long-term (more than 30 days).

| Common endpoint | What it evaluates |
| --- | --- |
| Cytotoxicity (ISO 10993-5) | Cell death or inhibited growth from extracts or contact |
| Sensitization (ISO 10993-10) | Allergic response potential |
| Irritation or intracutaneous reactivity (ISO 10993-23) | Local tissue response |
| Acute systemic toxicity (ISO 10993-11) | Systemic effects from leachables |
| Genotoxicity (ISO 10993-3) | DNA damage potential |
| Subchronic and chronic toxicity, implantation (ISO 10993-11, -6) | Needed for longer durations or tissue and bone contact |

The endpoint matrix above is illustrative. The current edition of ISO 10993-1 and the relevant regulator's guidance determine the required set. USP Class VI testing is also cited for some plastics, but it is not a substitute for an ISO 10993 evaluation [Inference: regulators generally expect ISO 10993-based evidence for medical devices].

A modern evaluation increasingly uses chemical characterization (ISO 10993-18, with GC-MS, LC-MS and ICP-MS) and toxicological risk assessment (ISO 10993-17) to justify or reduce biological testing.

#### The Workflow Is Part of the Validation

A biological evaluation holds only for the process it tested. Factors that can change the outcome:

- Printer model and light source (wavelength and irradiance)
- Resin lot and shelf life (an expired resin invalidates the claims)
- Wash solvent type, concentration, contamination level and soak time
- Post-cure unit, dose, temperature and atmosphere
- Support removal, polishing and coatings
- Cross-contamination from non-biocompatible resins in shared vats, wash baths or tools

For regulated parts, dedicate printers, vats, wash baths and curing units to the biocompatible resin, replace solvent on the stated schedule, and keep records.

#### Degree of Conversion and Residuals

Under-cured parts retain unreacted monomers and photoinitiator that can leach into saliva or tissue. The degree of conversion (DC) is the fraction of reactive C=C bonds consumed during polymerization. It is commonly estimated by FTIR, comparing the aliphatic C=C peak near 1637 cm⁻¹ with an internal reference peak (such as an aromatic ring or carbonyl band):

$$DC = \left(1 - \frac{(A_{C=C}/A_{ref})_{cured}}{(A_{C=C}/A_{ref})_{uncured}}\right) \times 100\%$$

Many printed dental resins reach moderate-to-high DC after proper post-cure, but the value varies by formulation and process [Inference]. Residual monomer is also measured by chromatography (HPLC or GC), and extractables and leachables studies quantify what actually migrates out.

#### Sterilization and Disinfection Compatibility

| Method | Typical consideration |
| --- | --- |
| Steam autoclave | Only for resins whose datasheet states validated cycles; heat can deform or yellow others |
| Ethylene oxide | Low temperature but requires aeration and validation |
| Low-temperature hydrogen peroxide plasma | May suit heat-sensitive parts; compatibility is material-specific |
| Gamma or electron beam | Can cause discoloration or embrittlement in some polymers |
| Chemical disinfection | Often used for dental appliances; confirm soak limits to avoid swelling |

#### Regulatory Overview

This summary is not legal advice, and requirements differ by jurisdiction and over time.

| Topic | Summary |
| --- | --- |
| United States (FDA) | Many dental resins are marketed as Class I (exempt) or Class II devices, frequently via 510(k); the clearance often applies to the resin together with a specified workflow |
| European Union (MDR 2017/745) | Classification depends on intended use and contact duration; custom-made devices and in-house manufacture by health institutions follow specific provisions |
| Quality systems | ISO 13485 and ISO 14971 are commonly expected for manufacturers; dental labs follow local rules |
| Claims | "FDA cleared" or "CE marked" applies to a specific product and indication, not to every use of the material |

#### Beyond Dental

- **Hearing-aid shells and orthotic parts:** skin-contact or ear-canal-contact resins with limited or prolonged contact classifications.
- **Anatomical models and surgical planning aids:** often non-contact or short-term-contact resins.
- **Hydrogel bioinks:** gelatin methacryloyl (GelMA) and poly(ethylene glycol) diacrylate (PEGDA) with photoinitiators such as lithium phenyl-2,4,6-trimethylbenzoylphosphinate (LAP) are used in tissue-engineering research; these are research materials and not cleared clinical resins.
- **Bioresorbable photopolymers:** polymer networks such as those based on polycaprolactone or poly(propylene fumarate) are explored for scaffolds and implants; most remain at research stage [Unverified for specific commercial availability].

### Quality System and Traceability

A minimal job record supports audits, recalls and root-cause analysis:

```yaml
job_id: "2026-10-04-0017"
part_type: "surgical_guide"
resin:
  product: "<resin name and version>"
  lot: "<lot number>"
  expiry: "<yyyy-mm-dd>"
printer:
  model: "<model>"
  serial: "<serial>"
  profile_version: "<manufacturer profile>"
  layer_thickness_um: 50
wash:
  solvent: "IPA"
  stage_1_minutes: 3
  stage_2_minutes: 3
  solvent_changed_on: "<yyyy-mm-dd>"
post_cure:
  unit_serial: "<serial>"
  irradiance_mw_cm2: 20
  time_s: 1800
  temperature_c: 60
  atmosphere: "air"
inspection:
  fit_check: "pass"
  tackiness: "none"
  operator: "<initials>"
disinfection_or_sterilization: "<method and cycle>"
```

### Safety and Handling

- **Skin sensitization:** uncured acrylate and methacrylate monomers are sensitizers. Wear appropriate gloves and change them often, because common thin nitrile gloves can be permeated by some monomers within minutes.
- **Solvents:** IPA is flammable and requires ventilation and appropriate storage.
- **Light hazards:** wear eye protection suited to the UV or 405 nm source when servicing or opening equipment.
- **Dust:** sanding and polishing PMMA-like or ceramic-filled parts generates fine particles, so use extraction and respiratory protection.
- **Waste:** cure leftover resin fully and dispose of waste according to local regulations.
- **Burnout fumes:** run furnaces with proper exhaust, because pattern burnout releases vapors and combustion products.

### Selection Guide

| Need | Prefer | Verify |
| --- | --- | --- |
| Jewelry casting with fine detail | Wax-filled or low-ash castable resin | Investment compatibility and burnout schedule |
| Dental metal framework patterns | Dental castable resin | Phosphate-bonded investment compatibility |
| Diagnostic or ortho models | Model resin | Accuracy data on your printer |
| Surgical guide | Cleared guide resin | Sterilization method and validated workflow |
| Occlusal splint | Cleared splint resin | Long-term mucosal contact evidence |
| Permanent crown | Cleared ceramic-filled hybrid resin | Stated indication, shade and wear data |
| Denture base | Cleared denture-base resin | Mechanical standards and workflow |
| Skin-contact device | Resin with documented skin-contact evaluation | Report scope: endpoints and process |

**Conclusion**

Castable, dental and biocompatible resins extend VPP from prototyping into regulated and process-critical manufacturing. Castable resins succeed when burnout is clean and thermal expansion is managed by pattern design and schedule. Dental resins succeed when material, printer, orientation and post-cure form a validated chain that meets accuracy and mechanical requirements. Biocompatible resins succeed when the entire workflow, not only the liquid, is covered by evidence for the intended contact type and duration. Behavior varies by printer, resin lot, furnace and operator practice, so the manufacturer's instructions and your own validation take precedence over any generic guidance here.

**Related Topics**

- Photoinitiator selection, absorption spectra and safety trends
- Working-curve calibration and resin exposure characterization
- Support strategy and orientation optimization for dental accuracy
- Investment casting furnace profiling and alloy selection
- Wash and post-cure unit validation, radiometry and dose mapping
- ISO 10993 biological evaluation planning and chemical characterization
- Sterilization validation for printed medical devices
- Direct-printed aligners and shape-memory photopolymers
- Ceramic-filled and hybrid resin rheology and vat heating
- Point-of-care and in-house medical device manufacturing regulations