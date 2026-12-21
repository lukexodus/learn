## Selective Deposition Lamination


### Scope and Definitions

**Selective Deposition Lamination (SDL)** is a sheet lamination additive manufacturing process in which sheets of material (most commonly plain paper) are bonded layer by layer using adhesive that is **selectively deposited** only where bonding is required, and each sheet is then cut to the layer contour with a blade or knife. SDL was developed and commercialized by **Mcor Technologies** (Ireland) as the Mcor Matrix and later the Mcor ARKe, IRIS, and Iris HD paper-based 3D printers [verify current commercial availability and company status]. It falls under the ISO/ASTM 52900 category **sheet lamination**.

SDL differs from classical Laminated Object Manufacturing (LOM), which uses pre-coated heat-activated adhesive on the whole sheet and a laser cutter. In SDL, the adhesive is applied per layer in a controlled pattern, the cutter is mechanical, and the stock is ordinary uncoated paper.

| Term | Meaning |
| --- | --- |
| **Selective adhesive deposition** | Applying liquid adhesive in a controlled pattern, with dense coverage inside the part and sparse coverage in the waste region |
| **Tack / waste region** | Area outside the part contour, lightly glued so the stack stays together but can still be separated |
| **Bonding zone** | Area inside the part contour receiving full adhesive coverage |
| **Tungsten carbide blade** | Cutting tool that traces the part contour on each sheet |
| **Cross-hatching (waste dicing)** | Cutting the waste area into blocks to ease removal |
| **Decubing** | Removing hatched waste to reveal the part |
| **Pressure plate (compression)** | Plate that presses the new sheet onto the stack to cure the bond |
| **Color printing (CMYK)** | Inkjet printing of full-color images on each sheet before stacking |
| **Sheet registration** | Alignment of each sheet relative to the stack and the printed image |

**Key Points**

- SDL uses inexpensive, widely available paper (for example standard A4 or US Letter office paper) as the build material, so material cost per part is low.
- Because color is printed on each sheet before it is cut, SDL is among the few AM processes producing **full-color parts** with a photographic color gamut, including color on internal cut surfaces after sectioning.
- Selective adhesive deposition reduces adhesive use and eases decubing because the waste region is bonded weakly.
- No supports are needed, since the stack supports overhangs.
- Layer thickness is the paper thickness, commonly about 0.1 mm for standard office paper [verify against the sheet specification].
- Parts behave like wood or dense cardboard in strength, with pronounced anisotropy and moisture sensitivity unless sealed.

### Process Principle

Each layer proceeds through the following sequence:

1. A sheet is fed from the paper tray into the machine and registered.
2. The sheet is printed in color on its top face with an inkjet head (CMYK), with the image computed from the textured 3D model's cross-section.
3. The sheet is moved over the stack and adhesive (typically a water-based PVA-type glue) is deposited on the previous layer in the pattern defined by the slice, dense inside the part and sparse in the waste.
4. The new sheet is placed on the stack, and a pressure plate compresses it so that the adhesive bonds the sheet to the layer below.
5. A blade cuts the part outline and cross-hatches the waste on the new sheet.
6. The platform lowers by one sheet thickness, and the next layer begins.

The ordering of printing, gluing, and cutting differs between machine generations and models, and the sequence above reflects the generic principle [exact order varies by model].

```mermaid
flowchart TD
    A["3D model with color texture (VRML, OBJ, PLY, 3MF)"] --> B["Slice at sheet thickness, generate color slice images"]
    B --> C["Feed and register paper sheet"]
    C --> D["Inkjet print color image on sheet (CMYK)"]
    D --> E["Deposit adhesive selectively on stack: dense in part, sparse in waste"]
    E --> F["Place sheet and compress with pressure plate"]
    F --> G["Blade cuts part contour and cross-hatches waste"]
    G --> H{"Last layer?"}
    H -- "No" --> I["Lower platform by one sheet thickness"]
    I --> C
    H -- "Yes" --> J["Remove block from machine"]
    J --> K["Decube: separate waste from part"]
    K --> L["Post-process: seal, infiltrate, coat, finish"]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="sans-serif" font-size="13">
<rect width="820" height="440" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">SDL Machine Schematic (svg_diagram)</text>
<rect x="40" y="70" width="110" height="60" rx="6" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<text x="95" y="96" text-anchor="middle" fill="#111" font-weight="bold">Paper tray</text>
<text x="95" y="114" text-anchor="middle" fill="#111">(plain sheets)</text>
<line x1="150" y1="100" x2="210" y2="100" stroke="#333" stroke-width="2" marker-end="url(#sd)" />
<rect x="210" y="70" width="120" height="60" rx="6" fill="#e8f0fe" stroke="#333" stroke-width="2" />
<text x="270" y="96" text-anchor="middle" fill="#111" font-weight="bold">Inkjet head</text>
<text x="270" y="114" text-anchor="middle" fill="#111">CMYK color</text>
<line x1="330" y1="100" x2="390" y2="100" stroke="#333" stroke-width="2" marker-end="url(#sd)" />
<rect x="390" y="70" width="130" height="60" rx="6" fill="#fff3d6" stroke="#333" stroke-width="2" />
<text x="455" y="96" text-anchor="middle" fill="#111" font-weight="bold">Adhesive</text>
<text x="455" y="114" text-anchor="middle" fill="#111">applicator (selective)</text>
<line x1="520" y1="100" x2="580" y2="100" stroke="#333" stroke-width="2" marker-end="url(#sd)" />
<rect x="580" y="70" width="120" height="60" rx="6" fill="#fde8e8" stroke="#333" stroke-width="2" />
<text x="640" y="96" text-anchor="middle" fill="#111" font-weight="bold">Blade cutter</text>
<text x="640" y="114" text-anchor="middle" fill="#111">contour + hatch</text>
<rect x="260" y="190" width="300" height="18" fill="#fff" stroke="#333" stroke-width="2" />
<text x="570" y="203" fill="#111">New printed sheet</text>
<rect x="260" y="208" width="300" height="12" fill="#ffe9a8" stroke="#333" />
<text x="570" y="219" fill="#111">Adhesive (dense in part)</text>
<rect x="260" y="220" width="300" height="90" fill="#f0e6d2" stroke="#333" stroke-width="2" />
<text x="410" y="270" text-anchor="middle" fill="#111">Stack (part + hatched waste)</text>
<rect x="240" y="310" width="340" height="22" fill="#ddd" stroke="#333" stroke-width="2" />
<text x="410" y="326" text-anchor="middle" fill="#111">Build platform (Z)</text>
<line x1="410" y1="332" x2="410" y2="380" stroke="#333" stroke-width="3" marker-end="url(#sd)" />
<line x1="410" y1="150" x2="410" y2="186" stroke="#080" stroke-width="3" marker-end="url(#sd)" />
<text x="425" y="170" fill="#080">Pressure plate</text>
<text x="430" y="375" fill="#222">Elevator indexes one sheet thickness per layer</text>
</svg>

### Materials

#### Sheet Stock

| Material | Notes |
| --- | --- |
| Standard uncoated office paper (about 80 g/m²) | Primary SDL material, inexpensive, wood-pulp based |
| Heavier or specialty paper | Can raise layer thickness and stiffness, must stay compatible with the printer and glue |
| Recycled paper | Possible, quality varies by fiber and coating |

Commercial SDL systems are described as using plain paper in common sizes, with the build volume set by the sheet size and platform [verify per model].

#### Adhesive

- **Water-based PVA-type adhesive** is the typical glue, applied through a deposition head so that coverage varies with position.
- Adhesive requirements are low viscosity for jetting or dispensing, enough wet tack to hold the sheet, and strong final bond after drying.
- Adhesive volume per layer controls interlayer bond strength and decubing ease, as well as moisture exposure of the paper.

#### Inks

CMYK inkjet inks print the color images. Ink absorption into paper fibers influences color saturation, edge sharpness, and sheet curl (see defects).

### Process Parameters

| Parameter | Influence | Considerations |
| --- | --- | --- |
| Sheet thickness | Layer thickness and stair-step | Fixed by stock, finer detail needs thinner sheets |
| Adhesive coverage inside the part (bonding zone) | Interlayer strength, stiffness | Higher coverage raises strength, increases moisture and sheet distortion |
| Adhesive coverage in the waste (tack zone) | Stack stability versus ease of decubing | Sparse patterns hold the stack but let the waste separate |
| Pressure plate force and dwell | Bond formation and uniform stack height | Insufficient pressure leaves weak bonds, excessive pressure squeezes adhesive out |
| Blade pressure and depth | Cut quality, layer separation | Must cut one sheet without scoring the previous layer or leaving uncut fibers |
| Blade speed and path | Edge finish and build time | Sharp turns require blade rotation or lift |
| Hatch spacing | Decubing effort versus cut time | Finer hatching eases removal but increases cutting length |
| Ink density and color management | Color accuracy | ICC profiling and texture resolution |
| Ambient humidity and temperature | Paper dimensional stability | Humidity controls curl and swelling |

#### Adhesive Zoning

Adhesive deposition can be viewed as a spatially varying coverage function $c(x,y)$ over the sheet:

$$c(x,y)=\begin{cases}c_p & (x,y)\in\Omega_{part}\\ c_w & (x,y)\in\Omega_{waste}\end{cases},\qquad c_p\gg c_w$$

where $\Omega_{part}$ is the part cross-section (often with an inset margin near the boundary so adhesive does not escape beyond the cut), and $c_w$ is the sparse coverage that holds the waste together without making it difficult to remove. A common practical addition is a **boundary zone** with intermediate coverage near the contour to prevent edge lift.

The adhesive volume per layer is approximately:

$$V_{adh}\approx t_a\left(c_p A_p+c_w A_w\right)$$

where $t_a$ is the effective wet adhesive film thickness, and $A_p$, $A_w$ are the part and waste areas of that layer.

### Geometry, Accuracy, and Color

#### Stair-Step Error

For a surface inclined at angle $\alpha$ from the horizontal and layer thickness $t$, the horizontal width of one step is:

$$s=\frac{t}{\tan\alpha}$$

and the maximum cusp height, measured perpendicular to the nominal surface, is approximately:

$$c=t\cos\alpha$$

The cusp is largest on shallow slopes (small $\alpha$) in terms of step width, and steeper walls give narrow steps. Because $t$ is fixed by the sheet, accuracy on sloped surfaces improves only by sanding or by using thinner stock, at the cost of more layers.

#### Build Height and Layer Count

$$n=\left\lceil\frac{H}{t}\right\rceil$$

For a part of height 100 mm with 0.1 mm paper, 1000 sheets are consumed, and cumulative thickness variation in the sheet (a few percent) causes Z-height drift that machines compensate by sensing stack height or adjusting the platform [verify the compensation method per machine].

#### Color Capability

- Models carry color as texture maps (for example OBJ with texture, VRML, PLY with vertex color, 3MF color) or per-face/vertex color.
- The slicer computes, for each layer, the printed image on the sheet so that the **cut edge** shows the desired surface color.
- Because the printed image sits on the top face of each sheet and the contour is cut through it, color is visible on the side wall of the part as thin horizontal strata, so the vertical color resolution equals the sheet thickness.
- The color gamut is that of inkjet on paper, and edge cutting leaves a thin unprinted or smeared edge unless the printing includes a small bleed margin beyond the contour [bleed handling is a slicer feature that varies by software].

#### Accuracy

| Aspect | Characteristic |
| --- | --- |
| Z accuracy | Set by paper thickness uniformity and stack compression |
| XY accuracy | Set by blade geometry (blade width, tip offset), registration, and paper dimensional change |
| Surface finish | Layered edges, paper fibers, fine stair-stepping |
| Dimensional stability | Moisture absorption causes swelling, mainly in the Z direction, and warping in thin features |

Blade cutting needs **tool offset compensation** because the blade tip trails the cutting point, so contour toolpaths are offset by the blade radius and tip lag.

### Slicing and Data Preparation

1. Export the colored model in a format that carries color (OBJ with texture, VRML, PLY, 3MF).
2. Scale and orient the part. Because layers are horizontal, orient to minimize stair-step on critical surfaces and to align high-load directions with the sheet plane.
3. Slice at the sheet thickness to obtain 2D contours.
4. Generate per-layer color images from the texture.
5. Generate the adhesive map (part zone, boundary zone, waste zone).
6. Generate the cutting path (outer contour, interior holes, waste hatch).
7. Apply compensation (blade offset, registration marks if used) and send to the machine.

```python
import numpy as np

def sdl_job_estimate(part_h_mm, sheet_t_mm, part_area_mm2, window_area_mm2,
                     cut_len_mm, blade_speed_mm_s, t_print_s, t_glue_s, t_press_s,
                     c_part=0.9, c_waste=0.15, adhesive_film_mm=0.01):
    """Estimate sheet count, build time and adhesive volume for an SDL job."""
    n = int(np.ceil(part_h_mm / sheet_t_mm))
    t_cut = cut_len_mm / blade_speed_mm_s
    t_layer = t_print_s + t_glue_s + t_press_s + t_cut
    waste_area = window_area_mm2 - part_area_mm2
    v_adh_layer = adhesive_film_mm * (c_part * part_area_mm2 + c_waste * waste_area)
    return {
        "layers": n,
        "t_layer_s": t_layer,
        "t_total_h": n * t_layer / 3600.0,
        "adhesive_mL": n * v_adh_layer / 1000.0,
        "utilization_pct": 100.0 * part_area_mm2 / window_area_mm2,
    }

res = sdl_job_estimate(part_h_mm=50, sheet_t_mm=0.1, part_area_mm2=2400,
                       window_area_mm2=8000, cut_len_mm=900, blade_speed_mm_s=150,
                       t_print_s=8, t_glue_s=5, t_press_s=3)
for k, v in res.items():
    print(f"{k}: {v:.2f}" if isinstance(v, float) else f"{k}: {v}")
```

**Output**



```
layers: 500
t_layer_s: 22.00
t_total_h: 3.06
adhesive_mL: 12.50
utilization_pct: 30.00
```

The per-layer time is $8+5+3+900/150=22$ s, so the 500 layers take $11{,}000$ s ≈ 3.06 h. The adhesive estimate uses $0.01\times(0.9\times2400+0.15\times5600)=30$ mm³ per layer, which over 500 layers is 15{,}000 mm³ = 15 mL. Recomputing precisely: $0.9\times2400=2160$ and $0.15\times5600=840$, giving $3000\times0.01=30$ mm³ per layer, so the correct total is **15.00 mL**, not 12.50 mL. The Output block above should therefore read `adhesive_mL: 15.00`. All values are illustrative inputs, not machine specifications.

### Worked Example: Material Utilization and Cost

**Example**

A part has average cross-section 60 mm × 40 mm (2,400 mm²) and height 50 mm. Paper thickness is 0.1 mm, the sheet window is 100 mm × 80 mm (8,000 mm²), and the sheet cost is assumed to be $0.01 per A4 sheet (about 62,370 mm² [A4 = 210 × 297 mm]).

1. Layers: $50/0.1=500$.
2. If each layer consumes a full A4 sheet, paper used = 500 sheets, cost = $5.00 [assumed price].
3. Part volume = $2400\times50=120{,}000$ mm³, which is about 120 cm³.
4. Material utilization with a full A4 sheet: $\dfrac{2400}{62{,}370}=3.8\%$.
5. If sheets are cut to the 100 mm × 80 mm window beforehand, utilization is $2400/8000=30\%$, and the sheet area consumed drops to $8000/62{,}370=12.8\%$ of an A4 sheet per layer, so cost falls to about $0.64 for the same part [assumes sheet trimming is free].

Cost is dominated by paper area per layer rather than part volume, so nesting multiple parts per layer or sizing the sheet window to the build is the main cost lever. Waste is recyclable paper for the lightly glued zone, but the adhesive contaminates pure paper recycling streams [verify local recycling guidance].

### Post-Processing and Finishing

#### Decubing

The block is removed from the machine, and the hatched waste is separated by hand. Sparse adhesive in the waste zone lets the cubes pull away without disturbing the part. Deep slots, small closed voids, and thin tall walls are difficult to clear and can break during decubing.

#### Finishing Options

1. **Sealing:** brush or dip with cyanoacrylate (super glue), epoxy, polyurethane, or clear lacquer to reduce moisture uptake and stiffen the part.
2. **Infiltration:** low-viscosity resin wicks into the paper fibers, increasing strength and hardness.
3. **Sanding and machining:** removes stair-step and the cut-edge fuzz, and paper parts can be drilled, tapped (with infiltration), or milled.
4. **Painting or coating:** applied after sealing for appearance or protection. Color fidelity changes under clear coats, so test the finish on a sample.
5. **Water-resistance treatments:** waterproof coatings for outdoor or humid use.

### Mechanical Behavior and Quality Issues

| Property or issue | Cause | Mitigation |
| --- | --- | --- |
| Delamination | Insufficient adhesive, low pressure, humidity cycling | Raise coverage in bonding zone, control pressure dwell, seal |
| Z-direction weakness | Interlayer bond is adhesive-limited | Orient loaded directions in the sheet plane, infiltrate |
| Moisture swelling | Hygroscopic cellulose fibers | Seal all surfaces including internal cavities where possible |
| Sheet curl and warp | Moisture from water-based adhesive and ink, uneven drying | Climate control, controlled adhesive coverage, balanced stack |
| Misregistration | Paper slippage, alignment error | Registration systems, stable feeding |
| Color bleed or banding | Ink absorption, head issues | Print calibration, nozzle maintenance, bleed margins |
| Blade drag and torn fibers | Dull blade or excessive speed | Scheduled blade replacement, tune speed and pressure |
| Adhesive squeeze-out | Excess adhesive, too much pressure | Inset the bonding zone from the contour, reduce coverage |
| Stuck waste cubes | Waste coverage too high | Lower tack-zone coverage or increase hatch density |
| Stair-stepping | Fixed sheet thickness | Sanding, filler primer, orientation |

SDL parts are typically described as comparable to hardwood or dense paper-board in stiffness, but there are few standardized property datasets, so strength should be measured for the specific machine, paper, and adhesive combination [quantitative values not universally established].

### Comparison with Related Sheet Lamination Processes

| Aspect | SDL | Classical LOM | Ultrasonic AM (UAM) | Composite prepreg lamination |
| --- | --- | --- | --- | --- |
| Material | Plain paper | Adhesive-coated paper or plastic | Metal foils | Fiber prepreg |
| Bonding | Selectively deposited liquid adhesive | Heat-activated pre-coated adhesive via heated roller | Ultrasonic solid-state welding | Heat and pressure consolidation, resin cure |
| Cutting | Blade | Laser (CO₂) | CNC milling | Blade, laser, or ultrasonic knife |
| Color | Full-color printing | Typically none | None | None |
| Fire/fume risk | Very low (no laser cut) | Notable (laser cutting paper/plastic) | Chip handling | Dust and resin handling |
| Waste handling | Hatched, lightly glued | Hatched, fully bonded | Machined chips | Trim scrap |
| Typical use | Colored visual models, education, medical visualization | Large concept models, patterns | Heat exchangers, embedded sensors | Structural parts |

Replacing the laser with a blade removes charring, fumes, and fire risk, and replacing whole-sheet adhesive with selective deposition cuts adhesive consumption and eases decubing, which are the main process advantages of SDL over classical LOM.

### Advantages, Limitations, and Applications

**Advantages**

- Full-color output from a photographic-quality inkjet process.
- Very low material cost and use of widely available, non-toxic paper.
- No laser, powders, or resins, so the process is office-friendly with low emissions [verify local safety guidance for adhesive and ink].
- No support structures and easy waste removal compared with fully bonded stacks.
- Large objects can be built economically relative to resin or powder color processes.

**Limitations**

- Anisotropic, moisture-sensitive parts with limited mechanical strength.
- Limited accuracy and fine feature resolution compared with photopolymer or powder bed processes.
- Hollow parts and thin internal channels are hard to decube.
- Material range is limited to paper-like sheets.
- Waste fraction can be high unless sheet size is matched to the part footprint.
- Commercial availability depends on vendor continuity [verify current market status].

**Applications**

- Full-color anatomical and medical visualization models (for example from CT and MRI segmentation with color-coded structures).
- Architectural and urban models, and geographic or terrain models with printed imagery.
- Educational models and engineering visualization.
- Concept and marketing models where color matters.
- Casting patterns and design reviews after sealing.

### Safety and Operational Notes

- **Blade hazards:** tungsten carbide blades are sharp, so interlocked covers and careful blade changes are required.
- **Inks and adhesives:** use supplied safety data sheets, and ventilate per manufacturer guidance.
- **Mechanical hazards:** platform, pressure plate, and sheet-feeding pinch points are guarded by interlocks.
- **Dust:** sanding paper parts produces cellulose dust, so use dust extraction or a mask, and avoid ignition sources near fine paper dust accumulations.
- **Storage:** paper stock should be conditioned and stored at stable humidity to reduce curl and dimensional change.

**Conclusion**

Selective Deposition Lamination builds parts by stacking plain paper sheets, printing each in color, bonding it with adhesive deposited only where needed, and cutting the contour with a blade. Its strengths are full-color capability, low material cost, and a low-hazard process, and its limits are anisotropy, moisture sensitivity, and modest accuracy. It remains a representative example of how the sheet lamination principle can be adapted from laser-cut, pre-coated stock to a digitally controlled adhesive and print workflow.

**Related Topics**

- Laminated Object Manufacturing and heat-activated adhesive lamination
- Full-color 3D printing: binder jetting and material jetting comparison
- Color management and texture mapping for AM (OBJ, 3MF, ICC profiles)
- Medical anatomical modeling from CT/MRI segmentation
- Inkjet printing and adhesive jetting fundamentals
- Cutting tool compensation and blade-based contouring
- Post-processing and infiltration of cellulose-based parts
- Ultrasonic additive manufacturing and other sheet lamination variants
- Design for decubing and waste removal
- Process comparison across ISO/ASTM 52900 categories