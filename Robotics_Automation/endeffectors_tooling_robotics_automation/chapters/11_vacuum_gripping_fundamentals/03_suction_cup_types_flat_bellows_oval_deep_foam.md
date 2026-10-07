## Suction Cup Types


Suction cups are the interface between a vacuum generator and the workpiece. Their geometry, lip design, material, and stiffness determine sealing on different surfaces, holding force, lateral (shear) stability, height compensation, positional accuracy, response time, and marking risk. The main families are flat, bellows, oval, deep, and foam cups; each is a compromise among stiffness, compliance, sealing capability, and volume. Selecting the correct type is often as important as sizing the diameter, because a correctly sized cup of the wrong type can leak, peel, oscillate, or mark the part.

### Fundamentals of Cup Behavior

#### Common Anatomy

- **Sealing lip:** The contact edge that conforms to the workpiece and forms the seal. Lip width, angle, and softness govern sealing on rough or curved surfaces.
- **Cup body (skirt or side wall):** Determines stiffness, volume, and how the cup deforms under vacuum and side load.
- **Internal support ribs or a support plate:** Prevent thin or soft parts from being drawn into the cup and blocking the port, and limit cup collapse.
- **Fitting or mounting interface:** Threaded stud, push-in nipple, quick-change adapter, or spring-loaded plunger (height-compensating) fitting.
- **Vacuum port:** The passage to the generator; its size affects conductance and evacuation time.

#### Selection Parameters Common to All Types

| Parameter | Effect |
| --- | --- |
| Effective sealing diameter | Sets theoretical force through $F = \Delta p \cdot A$ |
| Internal (dead) volume | Larger volume increases evacuation time for a given pumping speed |
| Stiffness (vertical and lateral) | Governs position accuracy, oscillation, and shear stability |
| Lip compliance | Governs sealing on rough, curved, or uneven surfaces |
| Height stroke | Ability to absorb part height variation and contact impact |
| Material | Governs friction, temperature range, chemical resistance, wear, and marking |
| Shape | Round, oval, and special shapes match part geometry |

Cup volume matters for cycle time. Evacuation time for a cavity of volume $V$ at effective pumping speed $S_{eff}$, starting from $p_0$ to a target $p_t$ with ultimate pressure $p_{ult}$, is approximately:

$$t \approx \frac{V}{S_{eff}}\,\ln\!\left(\frac{p_0 - p_{ult}}{p_t - p_{ult}}\right)$$

Real evacuation is usually slower because generator flow falls as vacuum rises. [Inference: use manufacturer evacuation data for final cycle-time estimates.]

### Cup Type Overview

#### Flat Cups

Flat (standard, shallow) cups have a low-profile body with a flat or slightly concave sealing face, often with a small lip and inner support ribs or a grid.

- **Strengths:** High stiffness and precise positioning, minimal dead volume and fast evacuation, strong resistance to lateral loads, low profile, high holding force per diameter on flat surfaces.
- **Limitations:** Minimal height compensation, poor tolerance of curved, uneven, or textured surfaces, and sensitivity to tilt, so parts need a flat, smooth seal area. Impact at contact is transmitted to the part unless the mounting provides compliance.
- **Typical applications:** Flat sheet metal, glass, plastic panels, boards, sealed cartons and cases with smooth faces, and high-speed pick-and-place of flat parts.
- **Design notes:** Supports or inner ribs prevent thin sheets from deforming into the cup. Use spring-loaded (height-compensating) fittings to absorb approach errors and impact. Choose a lip material appropriate for the surface (see the materials section).

#### Bellows Cups

Bellows (concertina) cups have a pleated, accordion-like body that collapses axially under vacuum. Common variants have 1.5, 2.5, or 3.5 convolutions, with more convolutions giving more stroke and more compliance.

- **Strengths:** Height compensation (stroke), adaptation to tilted, curved, or uneven surfaces, and a soft touch on delicate parts. They also lift parts off surfaces where the exact height is uncertain and can reach into recesses.
- **Limitations:** Lower lateral stiffness (the body sways), larger internal volume and slower evacuation, lower positional accuracy, and possible oscillation of the part at speed. Their holding force can be reduced as the bellows collapses, and the part may tilt or swing during acceleration. The collapsing action can also lift or shift a part slightly as vacuum builds.
- **Typical applications:** Packaging of bags, pouches, boxes with slightly curved faces, tubes, bottles, food items, molded parts with shape variation, and pick from an approximate height.
- **Design notes:** Choose fewer convolutions for stiffer, faster applications and more convolutions when height compensation is needed. Limit acceleration or use support ("guide") elements to control swing. Verify that the collapsed bellows still holds the part firmly when the cup is fully compressed.

Approximate axial stroke scales with the number of convolutions; exact stroke and force data should come from the manufacturer's datasheet for the specific size and material.

#### Oval Cups

Oval (elongated) cups have an elliptical or slot-shaped sealing area, with flat or bellows bodies in both cases.

- **Strengths:** A large sealing area along the length of a long, narrow part, resistance to rotation and peel along the long axis, a better fit for narrow parts than a round cup of equal width, and a large footprint on parts where the width is restricted (profiles, rails, strips, narrow panels).
- **Limitations:** Less uniform lip loading than a round cup, orientation must be aligned with the part, and they are less common, so fewer size options exist. Lateral stiffness differs between the long and short axes.
- **Typical applications:** Profiles, extrusions, strips, long narrow sheets, labels, tubes, narrow boards, and any part where the seal must be elongated.
- **Design notes:** Align the long axis with the part's long axis. Use them to increase the moment capacity along the length of a narrow part. Effective area for an elliptical seal:

$$A_{oval} = \frac{\pi\,a\,b}{1} \quad (a,\ b\ \text{semi-axes of the effective seal ellipse})$$

For a slot-shaped (stadium) seal of length $L$ and width $w$, with rounded ends of radius $w/2$:

$$A_{stadium} = \frac{\pi w^2}{4} + w\,(L - w)$$

Use the manufacturer's effective-area data for final sizing.

#### Deep Cups

Deep cups have a tall, cylindrical or conical body with a deeper cavity and a comparatively soft, flexible skirt.

- **Strengths:** Good conformity to strongly curved, convex, cylindrical, or spherical surfaces, tolerance of significant shape variation, and a large lip stroke that lets the cup reach and seal on uneven, rounded, or contoured items. The taller skirt lets the lip roll or deform to follow curvature.
- **Limitations:** Large internal volume (slower evacuation), lower stiffness and positional precision, susceptibility to swaying, and less resistance to shear than shallow cups.
- **Typical applications:** Round objects such as bottles, cans, tubes, fruit and vegetables, curved automotive parts, spheres and rounded packaging, and uneven castings or molded parts.
- **Design notes:** Use a support or guide to limit lateral movement. Consider a smaller volume option where cycle time is critical. Confirm that the lip seals around the maximum curvature encountered.

#### Foam Cups

Foam cups have a compressible open-cell or closed-cell foam sealing layer, typically bonded to a rigid or semi-rigid frame or a vacuum plate, and are often used as multi-zone foam grippers rather than single cups.

- **Strengths:** Sealing on rough, porous, textured, or irregular surfaces, adaptation to gaps and uneven areas, and high tolerance for leakage. Foam grippers handle cartons, corrugated cardboard, wood, and rough castings that ordinary cups cannot seal.
- **Limitations:** Foam absorbs and can clog with dust, oil, or fluids, wears and hardens over time, needs a high-flow generator because of leakage, and gives lower holding force per unit area than a sealed lip cup. Compression set and ageing reduce performance. Foam may shed particles and is unsuitable for cleanrooms without suitable materials.
- **Typical applications:** Cartons and corrugated boxes, paper, uncoated wood, porous or rough surfaces, palletizing and depalletizing of cases, and parts with varying sizes when zoned vacuum is used.
- **Design notes:** Match generator flow to expected leakage rather than to maximum vacuum. Use zone control (individual valves for sections) so only the areas covered by the part are evacuated. Choose foam density and cell structure to balance sealing and compressibility. Plan for inspection and replacement at intervals.

Foam grippers often operate at lower vacuum levels but over larger areas. The force still follows $F = \Delta p \cdot A_{covered}$, where the covered area is the area of the foam region actually in contact with the part, and $\Delta p$ is the reduced vacuum level achieved under leakage.

### Comparison of Cup Types

| Attribute | Flat | Bellows | Oval | Deep | Foam |
| --- | --- | --- | --- | --- | --- |
| Positional accuracy | High | Low to moderate | Moderate to high | Low | Moderate |
| Lateral (shear) stability | High | Low | Moderate (axis dependent) | Low | Moderate |
| Height compensation | Minimal | High | Depends on body style | High | Moderate (foam compression) |
| Curved-surface adaptation | Poor | Good | Fair | Very good | Fair to good |
| Internal volume and evacuation speed | Small, fast | Larger, slower | Depends on body | Largest, slowest | Depends on plate and zoning |
| Porous or rough surface capability | Poor | Poor | Poor | Poor | Best |
| Holding force per area on smooth surfaces | High | Moderate | High | Moderate | Lower |
| Best for | Flat, smooth, rigid | Uneven, angled, variable height | Long, narrow parts | Round, strongly curved | Rough, porous, irregular |
| Typical generator need | Low flow, high vacuum | Moderate flow | Moderate flow | Higher flow | High flow |

Ratings are qualitative and depend on size, material, and manufacturer.

### Illustration: Cup Type Profiles

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" font-family="sans-serif" font-size="12">
<title>Suction Cup Type Profiles (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-weight="bold">Suction Cup Type Profiles (svg_diagram)</text>


<text x="70" y="48" text-anchor="middle" font-weight="bold">Flat</text>

<rect x="55" y="58" width="30" height="14" fill="`#90a4ae`" stroke="#333" />

<polygon points="45,72 95,72 110,100 30,100" fill="`#b0bec5`" stroke="#333" />

<rect x="10" y="100" width="120" height="14" fill="`#cfd8dc`" stroke="#333" />

<text x="70" y="140" text-anchor="middle">Stiff, low volume</text>



<text x="215" y="48" text-anchor="middle" font-weight="bold">Bellows</text>

<rect x="200" y="58" width="30" height="12" fill="`#90a4ae`" stroke="#333" />

<polygon points="205,70 225,70 235,80 195,80" fill="`#b0bec5`" stroke="#333" />

<polygon points="195,80 235,80 225,90 205,90" fill="`#b0bec5`" stroke="#333" />

<polygon points="205,90 225,90 235,100 195,100" fill="`#b0bec5`" stroke="#333" />

<polygon points="195,100 235,100 245,118 185,118" fill="`#b0bec5`" stroke="#333" />

<rect x="155" y="118" width="120" height="14" fill="`#cfd8dc`" stroke="#333" />

<text x="215" y="158" text-anchor="middle">Stroke, compliant</text>



<text x="360" y="48" text-anchor="middle" font-weight="bold">Oval</text>

<ellipse cx="360" cy="95" rx="60" ry="22" fill="`#b0bec5`" stroke="#333" />

<ellipse cx="360" cy="95" rx="44" ry="14" fill="`#eceff1`" stroke="#333" />

<circle cx="360" cy="95" r="4" fill="#333" />

<text x="360" y="140" text-anchor="middle">Elongated seal</text>

<text x="360" y="156" text-anchor="middle">(top view)</text>



<text x="505" y="48" text-anchor="middle" font-weight="bold">Deep</text>

<rect x="490" y="58" width="30" height="12" fill="`#90a4ae`" stroke="#333" />

<polygon points="495,70 515,70 540,125 470,125" fill="`#b0bec5`" stroke="#333" />

<ellipse cx="505" cy="140" rx="40" ry="16" fill="`#cfd8dc`" stroke="#333" />

<text x="505" y="170" text-anchor="middle">Tall skirt, conforms</text>

<text x="505" y="186" text-anchor="middle">to curvature</text>



<text x="645" y="48" text-anchor="middle" font-weight="bold">Foam</text>

<rect x="590" y="58" width="110" height="14" fill="`#90a4ae`" stroke="#333" />

<rect x="590" y="72" width="110" height="26" fill="`#ffe0b2`" stroke="#333" />

<circle cx="606" cy="85" r="3" fill="`#ffb74d`" />

<circle cx="626" cy="82" r="3" fill="`#ffb74d`" />

<circle cx="646" cy="88" r="3" fill="`#ffb74d`" />

<circle cx="666" cy="83" r="3" fill="`#ffb74d`" />

<circle cx="686" cy="87" r="3" fill="`#ffb74d`" />

<rect x="580" y="98" width="130" height="14" fill="`#cfd8dc`" stroke="#333" />

<text x="645" y="140" text-anchor="middle">Compressible seal,</text>

<text x="645" y="156" text-anchor="middle">tolerates leakage</text>

<line x1="30" y1="250" x2="690" y2="250" stroke="#333" stroke-width="2" />
<polygon points="690,250 680,245 680,255" fill="#333" />
<text x="70" y="275" text-anchor="middle">Stiffer, precise</text>
<text x="640" y="275" text-anchor="middle">More compliant, leak tolerant</text>
</svg>

### Lip Materials and Cup Construction

| Material | Typical hardness (Shore A) | Strengths | Limitations |
| --- | --- | --- | --- |
| Nitrile (NBR) | About 40 to 70 | Good oil resistance, low cost, good general purpose | Can mark light surfaces, limited ozone and weather resistance |
| Silicone (VMQ) | About 30 to 70 | Wide temperature range, non-marking grades, food-grade options | Lower tear and abrasion resistance; silicone transfer can hurt painting or bonding |
| Polyurethane (PU) | About 50 to 90 | High abrasion and tear resistance, long life, good for rough surfaces | Hydrolysis in hot, humid conditions for some grades; can mark |
| Natural rubber | About 30 to 60 | High friction, soft | Poor oil and ozone resistance |
| EPDM | About 40 to 70 | Weather, ozone, and steam resistance | Poor oil resistance |
| Fluoroelastomer (FKM) | About 60 to 80 | Chemical and heat resistance | Higher cost |
| Conductive or antistatic grades | Varies | ESD control for electronics handling | Carbon fillers may mark or shed |
| Non-marking grades (often light colored) | Varies | Suitable for painted, polished, and cosmetic parts | Can have different friction or wear behavior |

Hardness ranges are typical and vary by manufacturer; verify against datasheets.

Material selection guidelines:

- Softer lips seal better on rough or curved surfaces but wear faster and deform more under shear.
- Harder lips resist shear and wear but need smoother surfaces.
- Select the material against temperature, oils and chemicals, ESD, food-contact, and marking requirements.
- Textured or ribbed lip faces raise friction and can help shear capacity, but may reduce sealing on very smooth parts.

### Fittings, Mounting, and Compliance

- **Fixed (rigid) fittings:** Maximum stiffness and accuracy; require a precisely controlled approach height.
- **Spring-loaded plunger fittings:** Provide axial stroke that cushions contact and compensates height errors; they add mass and some lateral play.
- **Swivel or ball-joint fittings:** Allow the cup to align to tilted or angled surfaces, at the cost of stiffness.
- **Angle compensators and tilting adapters:** Useful for slanted surfaces.
- **Side entry and low-profile fittings:** Save height in confined tooling.
- **Check-valve or flow-limiting fittings:** Shut off individual cups when uncovered, so partly covered gripper arrays keep vacuum on the remaining cups.
- **Quick-change or push-in connectors:** Speed cup replacement.

### Selection Workflow

```mermaid
flowchart TD
    A[Characterize part: surface finish, porosity, curvature, flexibility, geometry] --> B{Surface porous or very rough?}
    B -- Yes --> C[Foam gripper with zoned vacuum and high-flow generator]
    B -- No --> D{Surface flat, smooth, rigid?}
    D -- Yes --> E{Long narrow part?}
    E -- Yes --> F[Oval flat cups aligned to long axis]
    E -- No --> G[Flat cups with height-compensating fittings if needed]
    D -- No --> H{Strongly curved or round?}
    H -- Yes --> I[Deep cups or bellows cups matched to curvature]
    H -- No --> J{Height or angle variation?}
    J -- Yes --> K[Bellows cups or swivel fittings]
    J -- No --> G
    C --> L[Size cups from force requirement and safety factor]
    F --> L
    G --> L
    I --> L
    K --> L
    L --> M[Check evacuation time, shear stability, and marking]
    M --> N{Meets requirements?}
    N -- No --> D
    N -- Yes --> O[Validate on real parts and set vacuum thresholds]
```

### Worked Example

**Example**

A cell must pick three items: (A) a smooth 3.0 kg steel sheet, (B) 0.4 kg plastic bottles with a diameter of about 65 mm, and (C) a 1.5 kg corrugated carton with a slightly rough surface. Working vacuum levels are taken as 60 kPa for A, 50 kPa for B, and 15 kPa for C (foam gripper, leakage-limited). Peak acceleration is $a = 8\ \text{m/s}^2$, and the safety factor is $S = 2$ for all, with the cups on top of each part (normal-load case).

Item A, flat cups (4 cups):

$$F_{req} = 3.0 \times (9.81 + 8) \times 2 = 106.9\ \text{N}$$



$$A_{req} = \frac{106.9}{4 \times 60{,}000} = 4.45 \times 10^{-4}\ \text{m}^2 = 4.45\ \text{cm}^2, \quad d \approx 2.4\ \text{cm}$$

A flat cup of about 25 to 30 mm effective diameter meets the requirement with margin.

Item B, deep or bellows cup (2 cups on the bottle shoulders or side; the normal-load case is used as a first estimate):

$$F_{req} = 0.4 \times 17.81 \times 2 = 14.2\ \text{N}$$



$$A_{req} = \frac{14.2}{2 \times 50{,}000} = 1.42\ \text{cm}^2, \quad d \approx 1.35\ \text{cm}$$

Because the bottle is curved, choose a deep or bellows cup of 20 mm nominal diameter or larger to seal on the curved surface.

Item C, foam gripper:

$$F_{req} = 1.5 \times 17.81 \times 2 = 53.4\ \text{N}$$



$$A_{req} = \frac{53.4}{15{,}000} = 35.6 \times 10^{-4}\ \text{m}^2 = 35.6\ \text{cm}^2$$

The foam contact area covered by the carton must be at least about 36 cm² at 15 kPa, for example a 60 mm by 60 mm foam zone, so a foam pad of at least this size is selected, and the generator must sustain 15 kPa at the leakage rate of the carton surface.

**Output**

| Item | Recommended type | Minimum size (from calculation) |
| --- | --- | --- |
| A: steel sheet | Flat, 4 cups | About 25 to 30 mm effective diameter each |
| B: bottle | Deep or bellows, 2 cups | 20 mm or larger, matched to curvature |
| C: carton | Foam pad, zoned | At least about 36 cm² covered area at 15 kPa |

**Conclusion**

Cup type is chosen first from the surface and geometry, and the diameter or area is then sized from $F = \Delta p \cdot A$ at the vacuum level that the seal can actually sustain. The bottle result is an axial-load estimate; if the bottles are held from the side, the friction-based (shear) sizing must be used instead, which typically requires larger cups. Values are simplified estimates, and actual behavior may vary with surface, leakage, and hardware, so confirm with manufacturer force data and physical tests.

### Interaction with Motion, Shear, and Peel

- **Shear:** Flat cups resist lateral loads best; bellows and deep cups deflect sideways, so limit lateral acceleration or add mechanical support. Shear capacity is limited by friction, $F_{shear,max} = \mu F_{normal}$, and by lip stiffness.
- **Peel and tilt:** Large or long parts produce moments that lift cup edges. Oval cups and widely spaced patterns raise the peel resistance.
- **Oscillation:** Compliant cups act as springs, so the part can swing at the natural frequency of the mass-spring system. A rough estimate of this frequency is $f = \dfrac{1}{2\pi}\sqrt{k/m}$, where $k$ is the effective lateral stiffness of the cups. Keep the motion profile smooth, or use stiffer cups, to avoid excitation.
- **Impact at pick:** Approach at reduced speed; use compliant fittings or bellows to absorb contact.

### Sensing, Thresholds, and Circuit Considerations

- Bellows and deep cups require more time to reach the threshold, so program a suitable delay or monitor the vacuum rise rather than a fixed timer.
- Foam grippers under high leakage need vacuum switches set at the lower working level, and the set point should equal or exceed the level assumed in the sizing.
- Use flow-limiting or self-closing valves in multi-cup and multi-zone arrays so uncovered cups do not collapse the vacuum.
- Blow-off (a short pressurized pulse) speeds release and clears foam and cup surfaces; keep the pressure moderate to avoid part movement.
- Add filters to protect generators, especially with foam and dusty environments.

### Maintenance and Wear

- Inspect lips for cuts, flattening, hardening, cracks, and contamination.
- Clean with compatible agents; some solvents swell or degrade elastomers.
- Replace cups on a schedule based on cycle count, or when evacuation time or minimum vacuum level degrades.
- Replace foam when it is compressed permanently, torn, or contaminated.
- Log cup life and correlate it with drop or mis-pick rates.
- Store spare cups sealed, away from UV, ozone, and heat.

### Common Problems and Mitigations

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Cannot reach the required vacuum | Wrong cup type for surface, leakage, worn lip | Match type to surface, use bellows, deep, or foam cups, replace worn cups |
| Part swings or oscillates | Compliant bellows or deep cups at high acceleration | Slower motion profile, stiffer cups, additional support |
| Cup peels from an edge | Off-center load, large moment, part flex | Wider cup spacing, oval cups, more cups, support plates |
| Thin sheet blocks the port or dimples | Cup too soft or too large for the part | Use cups with support ribs or smaller cups |
| Marks on the part surface | Hard or dark lip material, contamination | Non-marking grade, cleaner surface, softer lip |
| Slow cycle | Large cup volume or narrow tubing | Flat cups, smaller volume, larger tubing, generator near the cup |
| Foam gripper loses vacuum | Uncovered zones, clogged or worn foam | Zone valves, cleaning, foam replacement, higher-flow generator |
| Part slips under side load | Low friction or soft lip deflection | Harder or textured lip, more cups, mechanical stop or support |
| Cup collapses or folds | Bellows over-compressed or misaligned | Adequate stroke design, guides, correct fitting |
| Inconsistent grip with height variation | Rigid cup on an uneven approach | Bellows or spring-loaded fitting |

### Best-Practice Checklist

- Choose cup type from surface finish, porosity, curvature, flexibility, and geometry before sizing diameter.
- Use flat cups for flat, smooth, rigid parts and when speed and accuracy matter.
- Use bellows cups for height variation and tilted or uneven surfaces, accepting lower stiffness.
- Use oval cups for long, narrow parts and to increase peel resistance along the length.
- Use deep cups for round or strongly curved parts, and add support to limit sway.
- Use foam grippers with zoned vacuum and a high-flow generator for porous or rough surfaces.
- Select the lip material for friction, marking, temperature, chemicals, and ESD needs.
- Minimize cup volume and tubing restriction where cycle time is critical.
- Size from $F = \Delta p \cdot A$ using the working vacuum level and manufacturer effective-area data, with appropriate safety factors.
- Check shear, moment, and oscillation, and provide compliance or support as required.
- Validate on real parts, including worst-case surface conditions, and schedule inspection and replacement.

### Standards and References

- Robot and machinery safety for end-effectors: ISO 10218-1/-2, ISO/TS 15066 (collaborative operation), and ISO 12100 (risk assessment).
- Gripper characteristics and object-handling terminology: ISO 14539; confirm the applicable edition and scope.
- Food-contact material compliance for cup elastomers (for example FDA 21 CFR 177.2600 or EU 10/2011-type requirements) applies where relevant; verify with the supplier's declarations.
- Manufacturer datasheets for cups, foam grippers, and fittings are the primary source for effective area, holding force, stroke, hardness, temperature range, and recommended safety factors.

**Related Topics**

- Suction cup materials and elastomer selection
- Holding force calculation and safety factors
- Multi-cup layout, center of mass, and peel moment analysis
- Foam grippers and zoned vacuum plates
- Vacuum generators: ejectors, pumps, and blowers
- Vacuum circuit design, tubing, and evacuation time
- Height-compensating, swivel, and quick-change cup fittings
- Handling porous, rough, and oily surfaces
- Non-marking and cleanroom-compatible suction cups
- Vacuum sensing, switches, and grip verification