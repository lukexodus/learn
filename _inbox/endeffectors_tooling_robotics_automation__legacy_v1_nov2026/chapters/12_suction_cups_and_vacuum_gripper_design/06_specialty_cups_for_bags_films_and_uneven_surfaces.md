## Specialty Cups for Bags, Films, and Uneven Surfaces


### Overview

A standard flat suction cup works well on a rigid, smooth, non-porous, flat workpiece. Many real handling tasks do not look like that:

- **Bags and sacks**: flexible, wrinkled, sometimes porous, with a shifting internal mass.
- **Films and foils**: thin, lightweight, easily deformed, prone to wrinkling, and sometimes electrostatically active.
- **Uneven surfaces**: curved, embossed, corrugated, rough, textured, or at an angle to the gripper axis.

Specialty cups address these cases through changes in geometry (bellows, ribs, double lips), material (soft silicone, polyurethane, cellular foam), and system integration (compliant mounting, flow-limiting valves, higher-flow vacuum generation).

**Key Points**

- Holding force is set by vacuum level and sealed area, but on difficult surfaces the achievable vacuum level is limited by leakage and deformation.
- Bags and uneven surfaces usually demand compliance, meaning the cup must follow the workpiece. Films usually demand support, meaning the cup must prevent the workpiece from being pulled into it.
- Porous or leaky surfaces shift the design from "high vacuum, low flow" toward "low vacuum, high flow."
- Cup selection cannot be separated from the vacuum generator, fittings, valves, and filters.

### Physics Refresher: Vacuum Holding Force

A vacuum cup holds a workpiece because atmospheric pressure pushes it against the cup. The theoretical holding force is the pressure differential multiplied by the sealed area:

$$F_{hold} = \Delta P \cdot A_{eff}, \qquad A_{eff} = \eta \cdot \frac{\pi d^2}{4}$$

where $\Delta P$ is the pressure differential (atmospheric minus internal absolute pressure), $d$ is the nominal sealing diameter, and $\eta$ (about 0.6 to 1.0) is an effective-area factor. [Inference] $\eta$ is typically lower for bellows cups, because the bellows can collapse or deform under load, and for cups that deform on soft workpieces. Take actual values from manufacturer data.

The required holding force, including motion and a safety factor $S$, is:

$$F_{req} = S \cdot m \cdot (g + a)$$

where $m$ is the workpiece mass, $g$ is gravitational acceleration, and $a$ is the peak acceleration along the load direction. Manufacturers commonly recommend larger safety factors for vertical (side-on) lifting than for horizontal lifting, and larger still for rough or leaky surfaces. Specific values vary by vendor and application, so confirm them against the datasheet.

**Theoretical force at $\Delta P = 60$ kPa (no derating)**

| Cup diameter | Area (mm²) | Theoretical force (N) |
| --- | --- | --- |
| 4 mm | 12.6 | 0.75 |
| 8 mm | 50.3 | 3.0 |
| 16 mm | 201 | 12.1 |
| 30 mm | 707 | 42.4 |
| 50 mm | 1963 | 117.8 |
| 100 mm | 7854 | 471 |

#### Leakage and Achievable Vacuum

When the seal is imperfect (porous bags, rough surfaces, wrinkles), air leaks into the cup and the vacuum level is set by the balance between the generator's suction capacity and the leakage flow. For a vacuum ejector, a rough first approximation is:

$$\Delta P \approx \Delta P_{max}\left(1 - \frac{Q_{leak}}{Q_{free}}\right)$$

where $\Delta P_{max}$ is the maximum vacuum of the generator, $Q_{free}$ is its free-flow suction capacity, and $Q_{leak}$ is the total leakage flow. [Inference] This linear form is a simplification. Real ejector and pump curves are nonlinear, so use the vendor's flow-versus-vacuum curve for sizing.

Time to reach a target vacuum, assuming a constant effective pump speed, is approximately:

$$t \approx \frac{V}{S_{eff}} \ln\!\left(\frac{P_{atm}}{P_{atm} - \Delta P}\right)$$

where $V$ is the evacuated volume (cup, fitting, and tubing) and $S_{eff}$ is the effective pumping speed. Bellows cups have larger internal volume than flat cups, which lengthens evacuation time. [Inference] Because ejector speed falls as vacuum deepens, the constant-speed model gives an optimistic estimate.

### Cup Profile Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 230" width="720" height="230" role="img" aria-labelledby="cupTitle">
<title id="cupTitle">Specialty Cup Profiles (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="15" font-family="sans-serif" fill="currentColor">Specialty Cup Profiles (svg_diagram)</text>

<rect x="108" y="40" width="24" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M108 60 L92 72 L108 84 L88 96 L108 108 L82 125 L70 135" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M132 60 L148 72 L132 84 L152 96 L132 108 L158 125 L170 135" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M50 142 Q 80 152 100 142 T 150 142 T 190 142" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5 3" />
<text x="120" y="175" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Bellows cup</text>
<text x="120" y="193" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Height and wrinkle compensation</text>
<text x="120" y="209" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(bags, curved parts)</text>

<rect x="348" y="40" width="24" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M348 60 L330 100 L318 125" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M372 60 L390 100 L402 125" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="318" y1="125" x2="402" y2="125" stroke="currentColor" stroke-width="2" />
<line x1="340" y1="105" x2="340" y2="125" stroke="currentColor" stroke-width="2" />
<line x1="360" y1="105" x2="360" y2="125" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="105" x2="380" y2="125" stroke="currentColor" stroke-width="2" />
<line x1="295" y1="131" x2="425" y2="131" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="360" y="175" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Ribbed film cup</text>
<text x="360" y="193" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Internal supports limit dimpling</text>
<text x="360" y="209" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(films, foils, labels)</text>

<rect x="540" y="50" width="120" height="14" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="600" cy="57" r="3" fill="currentColor" />
<rect x="540" y="64" width="120" height="40" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="2 3" />
<path d="M520 128 L550 116 L580 130 L610 112 L640 128 L680 114" fill="none" stroke="currentColor" stroke-width="2" />
<text x="600" y="175" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Foam pad</text>
<text x="600" y="193" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Leak-tolerant, conforms to roughness</text>
<text x="600" y="209" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(cartons, textured, uneven)</text>
</svg>

### Specialty Cups for Bags

#### Challenges

- **Wrinkles and folds** create leak paths across the sealing lip.
- **Seams, fin seals, and printed or glued regions** have uneven thickness and often leak.
- **Porous materials** such as woven polypropylene sacks, paper sacks, and some non-woven bags allow air to pass through the material itself.
- **Shifting contents** (granules, powders, produce) change the center of gravity during motion and can load the cups in peel mode, where a corner or edge lifts first and breaks the seal.
- **Dust and product particles** can be drawn into the vacuum system and clog filters or valves.

#### Typical Cup Solutions

| Solution | How it helps | Limitations |
| --- | --- | --- |
| Multi-convolution bellows cups (commonly 1.5 to 3.5 folds) | Compress and flex to follow wrinkles, tilt, and height variation | More internal volume, can collapse under high side loads, lower lateral stiffness |
| Soft-lip bag cups with a thin, flexible sealing lip | Lip conforms to small wrinkles and slight curvature | Less wear resistance, can be sucked inward if the bag is very soft |
| Oval or elongated cups | Larger sealing perimeter in one direction, better torque resistance on narrow flat panels | Need alignment with the bag's flat region |
| Foam pads (closed-cell or open-cell) | Tolerate porous or very wrinkled surfaces | Need high-flow vacuum generation; the pad can absorb moisture or dust |
| Cup arrays with individual flow-limiting valves | Cups that miss the bag do not collapse the system vacuum | Added cost and complexity |

#### System-Level Requirements for Bags

- **High-flow vacuum generation**: for porous sacks, consider side-channel blowers or high-capacity multi-stage ejectors that operate at lower vacuum (for example, roughly 10 to 30 kPa differential) but much higher flow. [Inference] The best operating range depends on bag porosity and mass and is usually found by testing.
- **Inline filters** between each cup (or cup group) and the generator, with a clear cleaning interval.
- **Self-closing or flow-limiting valves** in each cup fitting so uncovered cups do not bleed the manifold.
- **Compliant mounting** (spring-loaded or swivel fittings) so cups can settle against a wrinkled surface.
- **Pick-point selection** on the flattest area of the bag, away from seams and above the center of mass. Vision guidance is commonly used to find the flat region.

#### Handling Strategy

1. Approach the bag with a slight overshoot so the bellows compress and the lip seats.
2. Delay lift until the vacuum sensor confirms the threshold level.
3. Lift with moderate initial acceleration so the contents settle before full speed.
4. Use a small blow-off pulse at release to detach the bag cleanly.

### Specialty Cups for Films

#### Challenges

- **Dimpling and deformation**: the pressure differential acts across the cup opening and pulls the film inward. For a thin, clamped circular membrane with in-plane tension $T$ (force per unit length), the small-deflection central displacement is approximately:

$$w_0 \approx \frac{\Delta P \cdot a^2}{4T}$$

where $a$ is the cup opening radius. This holds for small deflections and a uniformly loaded membrane. The practical lesson is that deflection scales with the **square of the cup radius** and linearly with vacuum level. Halving the cup diameter cuts the central deflection to roughly one quarter at the same vacuum and tension.

- **Slack or wrinkled films** have almost no in-plane tension, so a conventional cup may draw the film into the cup interior and fail to seal.
- **Electrostatic charge** causes films to cling to cups, to each other, or to surrounding equipment, which disturbs release.
- **Marking and residue**: some cup materials or surface finishes mark glossy or soft films. Material and finish should be validated on the actual product.
- **Very low mass** means that a small cup is often sufficient for holding, and the real problem is a clean release.

#### Typical Cup Solutions

| Solution | How it helps |
| --- | --- |
| Small-diameter cups (for example, 2 to 15 mm), used in multiples | Reduce dimpling and spread the load |
| Ribbed or star-pattern inner supports | Support the film inside the cup and limit deflection |
| Cups with a perforated or mesh support plate | Distribute the pressure while still passing air |
| Low-volume cups | Fast evacuation and fast release |
| Soft, thin-lip silicone or polyurethane cups | Seal on smooth films with low marking [Inference: marking risk is product-dependent] |
| Antistatic or conductive cup materials | Reduce charge build-up and sticking |

#### Practical Guidance

- Use the **lowest vacuum level that still holds the film** to reduce dimpling and marking. Regulating the vacuum is common for films.
- Choose cup count and spacing so the unsupported film span between cups stays small.
- Use **blow-off at release** (a short air pulse) to overcome adhesion and static cling.
- For very thin or porous films, consider non-contact or alternative principles such as Bernoulli grippers or electroadhesion, which are mentioned briefly at the end of this reference.

### Specialty Cups for Uneven Surfaces

#### Challenges

- **Height variation** across the pick area (for example, a stack of irregular parts).
- **Angular misalignment** between the cup axis and the surface normal.
- **Surface texture** such as embossing, grooves, corrugation, or rough castings, which creates gaps under the sealing lip.
- **Curvature** (convex or concave), which prevents a flat lip from seating evenly.

#### Typical Cup Solutions

| Solution | Best for | Notes |
| --- | --- | --- |
| Bellows cups (1.5 to 8.5 convolutions are commonly offered) | Height variation and moderate angles | More convolutions give more stroke and tilt tolerance but less stiffness |
| Soft, low-Shore-hardness lips | Fine texture and slight curvature | Lower wear resistance |
| Double-lip or multi-lip cups | Rough or slightly dirty surfaces, where the second lip adds sealing redundancy | Smaller effective area per footprint |
| Contoured or shaped cups | Known fixed curvature (for example, tubes or domes) | Part-specific |
| Foam or sponge pads | Rough, porous, or corrugated surfaces such as cartons | Require high flow, lower vacuum |
| Spring-loaded plunger fittings | Height compensation without relying on bellows collapse | Add mass and reduce stiffness at high speed |
| Swivel or ball-joint fittings | Angle compensation | Reduce positional precision and may allow the cup to tilt under side loads |
| Zoned or individually valved cup arrays | Variable part footprints | Higher complexity |

#### Sealing on Textured Surfaces

On textured surfaces the leak path is determined by the gaps between the lip and the surface. A softer lip and a wider contact area help, but a leaky seal is often unavoidable. The vacuum generator must then supply enough flow to maintain the working vacuum despite leakage. This is why cartons and rough castings are often handled by foam pads or large-footprint cups on a high-flow generator rather than by small cups on a low-flow ejector.

### Cup Materials

| Material | Typical hardness (Shore A) | Strengths | Limitations |
| --- | --- | --- | --- |
| NBR (nitrile) | about 50 to 70 | General purpose, oil resistant | Can mark light surfaces |
| Silicone | about 30 to 60 | Soft, conforms well, wide temperature range, food-compliant grades available | Lower abrasion resistance, may leave residue on some surfaces |
| Polyurethane | about 60 to 85 | High wear resistance, strong on rough surfaces | Less compliant, limited temperature range |
| FKM (fluoroelastomer) | about 60 to 80 | Heat and chemical resistance | Higher cost |
| Cellular foam (EPDM, NBR, PE) | Compressible, not rated on Shore A | Leak tolerant | Absorbs contaminants, wear and compression set |

Values are typical and vary by manufacturer and compound, so confirm against the datasheet. For food and pharmaceutical use, verify compliance with the applicable regulations (for example, FDA 21 CFR or EU 1935/2004). Some manufacturers offer metal-detectable or color-coded cups for food lines, though availability varies.

### Selection Flow

```mermaid
flowchart TD
    A["Start: identify workpiece"] --> B{"Is the surface porous or very leaky?"}
    B -- "Yes" --> C["Foam pad or large cup on high-flow generator"]
    B -- "No" --> D{"Is the workpiece a thin film or foil?"}
    D -- "Yes" --> E["Small or ribbed cups, low vacuum, antistatic material, blow-off"]
    D -- "No" --> F{"Is the workpiece a flexible bag?"}
    F -- "Yes" --> G["Bellows or soft-lip bag cups, filters, flow-limiting valves"]
    F -- "No" --> H{"Is the surface uneven or angled?"}
    H -- "Yes" --> I["Bellows, double-lip or contoured cups, compliant fittings"]
    H -- "No" --> J["Standard flat cup"]
    C --> K["Size generator, calculate force, add safety factor"]
    E --> K
    G --> K
    I --> K
    J --> K
```

### Worked Examples

**Example: Bag of granulate**

Handle a 2 kg bag with a vertical lift, a peak acceleration of 5 m/s², a safety factor of 2, a bellows cup with a 50 mm diameter, a working vacuum of 40 kPa, and an effective-area factor of 0.8.

$$F_{req} = 2 \times 2 \times (9.81 + 5) = 59.2\ \text{N}$$



$$F_{cup} = 40000 \times \frac{\pi (0.05)^2}{4} \times 0.8 \approx 62.8\ \text{N}$$

One cup is marginal ($59.2 / 62.8 \approx 0.94$). Use at least two cups to provide redundancy and resist the torque from the shifting contents.

**Example: Corrugated carton with foam pad**

A foam pad of 100 mm × 150 mm operates at 15 kPa differential on a high-flow generator.

$$F_{theoretical} = 15000 \times 0.015 = 225\ \text{N}$$

With an effective-area factor of 0.8, $F \approx 180$ N. With a safety factor of 2, the usable force is 90 N. For a lift acceleration of 3 m/s²:

$$m_{max} = \frac{90}{9.81 + 3} \approx 7.0\ \text{kg}$$

The result is only valid if the generator can sustain 15 kPa against the carton's leakage, which must be verified on the actual flow curve.

**Example: Python sizing helper**

```python
import math

def cups_required(mass_kg, accel_ms2, dp_pa, dia_m, safety, eff=0.8, g=9.81):
    """Return required force, force per cup, and raw cup count."""
    f_req = safety * mass_kg * (g + accel_ms2)
    f_cup = dp_pa * math.pi * dia_m**2 / 4 * eff
    return f_req, f_cup, f_req / f_cup

def evac_time_s(vol_l, speed_l_min, dp_kpa, p_atm_kpa=101.3):
    """Approximate evacuation time assuming constant effective pump speed."""
    return 60 * (vol_l / speed_l_min) * math.log(p_atm_kpa / (p_atm_kpa - dp_kpa))

f_req, f_cup, n_raw = cups_required(2.0, 5.0, 40_000, 0.050, 2.0)
print(f"Required force: {f_req:.1f} N")
print(f"Force per cup:  {f_cup:.1f} N")
print(f"Cups required (raw): {n_raw:.2f} -> {math.ceil(n_raw)}")

t = evac_time_s(vol_l=0.1, speed_l_min=10, dp_kpa=40)
print(f"Evacuation time: {t:.2f} s")
```

**Output**



```
Required force: 59.2 N
Force per cup:  62.8 N
Cups required (raw): 0.94 -> 1
Evacuation time: 0.30 s
```

The raw count of 1 is a minimum. In practice, add a second cup for torque resistance and redundancy. The evacuation time is a lower-bound estimate, because actual effective pump speed decreases as vacuum deepens.

### Integration Considerations

- **Vacuum generator**: match the type to the leakage profile. High-vacuum, low-flow generators suit sealed, non-porous workpieces. High-flow, low-vacuum generators suit porous or leaky workpieces.
- **Vacuum monitoring**: use a vacuum switch or analog sensor to confirm the grip before lifting, and to detect partial or lost seals. For bags, set the threshold lower than for rigid parts.
- **Filters**: place a filter close to the cup for dusty products and specify a cleaning interval.
- **Valves**: flow-limiting or self-closing valves in each cup branch keep the vacuum when some cups are not covered.
- **Release**: add blow-off with adjustable pulse length. Films and light bags need a short, gentle pulse to avoid blowing the product away.
- **Compliance**: choose bellows, spring plungers, or swivel fittings according to whether the main variation is height, angle, or both.
- **Safety**: consider a vacuum reservoir or check valve so that a brief supply interruption does not drop the load. Follow the applicable machinery and pneumatic safety standards (for example, ISO 10218 for industrial robots and ISO 4414 for pneumatic systems).

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Bag slips or peels during acceleration | Contents shifting, cup too close to the edge | Move the pick point inward, add a cup, reduce acceleration |
| Vacuum never reaches threshold on a sack | Porous material, insufficient flow | Use foam pad or high-flow generator, lower the threshold |
| Film dimples or wrinkles when picked | Cup too large, vacuum too high | Use smaller or ribbed cups, lower vacuum |
| Film sticks after release | Static or residual vacuum | Use antistatic cups, add blow-off |
| Intermittent loss of vacuum | Seam under lip, clogged filter | Reposition pick, service filters |
| Marks on the product | Cup material or lip finish | Try a different compound or a softer lip [Inference: result varies by product] |
| Slow cycle time | High internal volume | Use lower-volume cups, shorter tubing, larger generator |

### Alternatives and Complementary Technologies

When a specialty cup is not adequate, other principles may be better suited:

- **Bernoulli grippers** for non-contact handling of thin, delicate films or wafers.
- **Electroadhesion** for thin films and fabrics where suction would deform or leak.
- **Needle grippers** for porous textiles and some bags.
- **Clamp or finger grippers** for sacks with accessible edges or necks.
- **Granular jamming grippers** for very irregular shapes.

**Conclusion**

Specialty vacuum cups extend vacuum gripping to bags, films, and uneven surfaces by adapting geometry, material, and system design to the workpiece. Bags and uneven surfaces call for compliance and tolerance of leakage. Films call for support and low vacuum. In every case the cup, the vacuum generator, the valves, and the filters should be selected together, and the design should be validated with trials on the actual product, since behavior varies with material, humidity, temperature, and supplier.

**Related Topics**

- Vacuum generators: ejectors, side-channel blowers, and pumps
- Flow-versus-vacuum curves and generator sizing
- Foam gripper pads and zoned vacuum grippers
- Compliance devices and tool changers
- Vacuum sensing, grip confirmation, and error handling
- Non-contact and alternative gripping principles (Bernoulli, electroadhesion, needle, jamming)
- Hygienic design and food-grade end-effectors
- Vision-guided pick-point selection for deformable objects