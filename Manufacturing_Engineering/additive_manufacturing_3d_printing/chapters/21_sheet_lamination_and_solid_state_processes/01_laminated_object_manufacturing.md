## Laminated Object Manufacturing


### Scope and Definitions

**Laminated Object Manufacturing (LOM)** is a sheet lamination additive manufacturing process in which layers of adhesive-coated sheet material (paper, plastic film, composite prepreg, or metal foil) are bonded together and cut to the cross-sectional contour of each layer, building a part from the bottom up. LOM was commercialized by Helisys Inc. (California) in the early 1990s, and the process is standardized under the ISO/ASTM 52900 category **sheet lamination**.

| Term | Meaning |
| --- | --- |
| **Sheet lamination** | AM process category in which sheets of material are bonded to form a part |
| **Laminate / layer** | One sheet (or sheet region) cut to the cross-section of the part at a given height |
| **Hatching (cross-hatching)** | Cutting the waste material into small blocks so it can be removed after the build |
| **Decubing (decubification)** | Removal of the hatched waste blocks to reveal the part |
| **Web / roll feed** | Sheet stock supplied from a supply roll and collected on a take-up roll |
| **Heated roller** | Roller that applies heat and pressure to activate the adhesive and bond the new sheet |
| **Platform / elevator** | Vertically moving build platform that carries the stack |
| **Bonding** | Adhesive activation (thermal) or other joining that fuses sheet to stack |

**Key Points**

- LOM is subtractive-within-additive: each layer is cut from a full sheet, so most of the sheet area becomes waste in sparse geometries.
- Layer thickness is set by the sheet thickness, not by a process parameter, so the stair-step effect is determined by the stock.
- Parts are essentially solid blocks of laminated stock that are decubed after the build. Internal cavities are hard to clear, which limits hollow or highly internal designs.
- The historical LOM (Helisys, paper plus thermal adhesive) is largely a legacy technology. Descendants and related processes (Mcor/Mcor Technologies paper-based color printing, Solidica/Fabrisonic ultrasonic additive manufacturing, composite LOM variants) carry the sheet lamination concept forward [verify current commercial availability by vendor].

### Process Principle

Each layer in classical LOM follows this cycle:

1. The platform lowers or the previous stack position is set, and a new sheet segment is advanced over the stack.
2. A heated roller passes over the sheet, activating the thermoplastic adhesive on the underside and pressing the sheet onto the stack.
3. A laser (typically a CO₂ laser) or a mechanical blade cuts the outline of the part cross-section, and cross-hatches the surrounding waste.
4. The platform indexes by one sheet thickness, the web advances, and the cycle repeats.

```mermaid
flowchart TD
    A["Slice CAD model into layers (STL / slice file)"] --> B["Advance sheet from supply roll over the stack"]
    B --> C["Heated roller activates adhesive and presses sheet"]
    C --> D["Laser or blade cuts part contour"]
    D --> E["Cross-hatch waste region"]
    E --> F{"Last layer?"}
    F -- "No" --> G["Lower platform by one sheet thickness, advance web"]
    G --> B
    F -- "Yes" --> H["Remove block from machine"]
    H --> I["Decube: separate hatched waste"]
    I --> J["Post-process: sand, seal, coat, infiltrate"]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" font-family="sans-serif" font-size="13">
<rect width="820" height="420" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">LOM Machine Schematic (svg_diagram)</text>
<rect x="60" y="80" width="60" height="60" rx="30" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<text x="90" y="115" text-anchor="middle" fill="#111">Supply</text>
<text x="90" y="160" text-anchor="middle" fill="#111">roll</text>
<rect x="700" y="80" width="60" height="60" rx="30" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<text x="730" y="115" text-anchor="middle" fill="#111">Take-up</text>
<text x="730" y="160" text-anchor="middle" fill="#111">roll</text>
<line x1="90" y1="80" x2="90" y2="70" stroke="#333" stroke-width="2" />
<polyline points="120,95 250,95 570,95 700,95" fill="none" stroke="#999" stroke-width="3" />
<text x="410" y="86" text-anchor="middle" fill="#555">Adhesive-coated sheet web</text>
<rect x="330" y="105" width="160" height="36" rx="18" fill="#fde8e8" stroke="#333" stroke-width="2" />
<text x="410" y="128" text-anchor="middle" fill="#111">Heated roller</text>
<rect x="540" y="40" width="110" height="40" rx="6" fill="#e8f0fe" stroke="#333" stroke-width="2" />
<text x="595" y="64" text-anchor="middle" fill="#111">CO2 laser head</text>
<line x1="595" y1="80" x2="520" y2="150" stroke="#c00" stroke-width="2" stroke-dasharray="5,3" />
<rect x="250" y="190" width="320" height="110" fill="#f0e6d2" stroke="#333" stroke-width="2" />
<text x="410" y="240" text-anchor="middle" fill="#111">Laminated stack (part + waste)</text>
<rect x="250" y="190" width="320" height="10" fill="#d9c8a3" stroke="#333" />
<rect x="230" y="300" width="360" height="22" fill="#ddd" stroke="#333" stroke-width="2" />
<text x="410" y="316" text-anchor="middle" fill="#111">Build platform</text>
<line x1="410" y1="322" x2="410" y2="370" stroke="#333" stroke-width="3" marker-end="url(#a)" />
<text x="430" y="365" fill="#222">Elevator (Z)</text>
</svg>

### Materials

#### Sheet Stock

| Material class | Typical examples | Notes |
| --- | --- | --- |
| Paper | Kraft-type or office paper with heat-activated adhesive | Original and most common LOM material, inexpensive, wood-like finish |
| Plastic film | PVC, PET, polyethylene sheet | Better water resistance, different cutting parameters (melting, fumes) |
| Composite prepreg | Fiber-reinforced tapes/sheets (ceramic or polymer matrix) | Used in research and specialty LOM variants |
| Ceramic green tape | Tape-cast ceramic sheets | Laminated and sintered later (related to LTCC-type processes) |
| Metal foil | Aluminum, steel, titanium foils | Typically bonded by welding, brazing, or ultrasonic methods rather than thermoplastic adhesive |

#### Adhesive Systems

- **Heat-activated (thermoplastic) adhesive:** pre-coated on the back of the sheet, activated by the heated roller. This is the classic LOM mechanism.
- **Liquid adhesive:** applied per layer (e.g., PVA in Mcor-style paper systems).
- **Thermal/ultrasonic metallurgical bonding:** used for metal foils (see ultrasonic additive manufacturing under Related Topics).
- **Binders in ceramic tapes:** polymer binders in green tape are activated by heat and pressure and later removed in debinding and sintering.

### Process Parameters

| Parameter | Influence | Typical considerations |
| --- | --- | --- |
| Sheet thickness | Layer thickness, stair-step error, build time | Fixed by stock, commonly on the order of 0.05–0.2 mm for paper [verify by material] |
| Roller temperature | Adhesive activation and bond strength | Too low gives weak interlayer bonds, too high damages the sheet or smears adhesive |
| Roller pressure | Contact and bond quality | Insufficient pressure causes delamination, excessive pressure can compress the stack |
| Roller speed | Dwell time of heat on the adhesive | Slower speeds raise heat transfer into the sheet |
| Laser power | Cut depth and edge quality | Must cut one sheet without charring or scoring the layer below |
| Cutting speed | Edge quality and cycle time | Trade-off with laser power |
| Hatch spacing | Ease of decubing, waste block size | Finer hatching eases removal but increases cutting time |
| Platform/Z positioning | Layer registration | Must index accurately to the sheet thickness |

#### Laser Cutting Depth Balance

The laser must cut through exactly one sheet. Cut depth scales with absorbed energy per unit length, which is set by laser power $P$ and cutting speed $v$:

$$E_l = \frac{P}{v}$$

where $E_l$ is the line energy (J/mm). Cut depth increases with $E_l$. If $E_l$ is too high, the laser scores into the previous layer and weakens the interlayer bond or damages the part. If too low, the sheet is not fully severed. In practice, a small calibration cut-depth test is run per material lot, and the power is controlled relative to the cutting speed so that $E_l$ stays approximately constant through acceleration and deceleration around corners.

### Geometry and Accuracy

#### Stair-Step Error

For a surface inclined at angle $\theta$ from the horizontal and a layer thickness $t$, the maximum cusp height (deviation from the nominal surface) is approximately:

$$c = t\cos\theta$$

for a stepped (non-compensated) boundary measured perpendicular to the surface. The cusp height is largest for near-vertical walls (small $\theta$ measured from the horizontal means wall steeper) relative to the horizontal extent of each step, and zero only for perfectly vertical surfaces or perfectly horizontal ones. Because LOM thickness comes from the sheet stock, reducing the stair-step requires thinner sheets, which raises layer count and build time.

#### Build Time Estimate

For a part of height $H$, sheet thickness $t$, layer cutting length $L_i$ at layer $i$ (including hatching), and cutting speed $v$:

$$T_{build} \approx \sum_{i=1}^{n}\left(\frac{L_i}{v} + t_{feed} + t_{lam}\right), \qquad n=\frac{H}{t}$$

where $t_{feed}$ is the sheet advance time and $t_{lam}$ is the roller pass time. Because hatching can dominate cutting length $L_i$, hatch strategy has a large effect on cycle time.

#### Accuracy Considerations

- **Z accuracy:** limited by sheet thickness variation and compression of the stack under roller pressure. Cumulative thickness error grows with layer count.
- **XY accuracy:** set by laser kerf and motion system, typically a function of beam width. Kerf compensation (offsetting the cutting path by half the kerf) is applied.
- **Dimensional change:** paper parts absorb moisture and can swell, particularly at the cut edges. Sealing is typically required [specific swelling values vary by paper and humidity].
- **Anisotropy:** properties differ between the in-plane direction (sheet properties) and the build (Z) direction (adhesive bond strength). Interlayer bond is usually the weakest link.

### Part Removal and Post-Processing

#### Decubing

After the build, the block is removed and the cross-hatched waste cubes are separated from the part by hand or with tools. Hatch size trades off cutting time against how easily and cleanly the waste can be removed. Geometries with deep narrow channels or closed internal voids are difficult or impossible to decube.

#### Finishing

1. **Sanding and machining** to remove stair-step and edges.
2. **Sealing** with lacquer, epoxy, or polyurethane to reduce moisture uptake, since paper parts are hygroscopic.
3. **Infiltration** with resin to improve strength and stiffness.
4. **Painting or coating** for appearance and surface protection.
5. **Debinding and sintering** for ceramic and metal-powder tape variants, which burn out the binder and densify the part. Shrinkage during sintering must be compensated in the design.

### Variants and Related Processes

| Process | Material | Bonding | Cutting | Notes |
| --- | --- | --- | --- | --- |
| Classic LOM (Helisys) | Paper or plastic with heat-activated adhesive | Heated roller | CO₂ laser | Cut then bond each layer |
| Mcor-type paper process | Plain paper sheets | Adhesive applied selectively per layer | Blade | Color printing on sheets before stacking [availability varies] |
| Composite LOM | Fiber prepreg, ceramic tapes | Heat and pressure | Laser or blade | Later sintering or curing |
| Ultrasonic additive manufacturing (UAM) | Metal foils | Ultrasonic solid-state welding | CNC milling between layers | Hybrid additive-subtractive, enables embedded sensors and dissimilar metals |
| Selective Deposition Lamination (SDL) | Paper | Adhesive selectively deposited | Blade | Related to the paper-based approach |
| Computer-aided manufacturing of laminated engineering materials (CAM-LEM) | Ceramic and metal tapes | Lamination plus sintering | Laser | Research-origin process for ceramic and composite parts |

**Note on cut-then-bond versus bond-then-cut:** classic LOM bonds the sheet first and then cuts it in place. Some variants cut each sheet separately and then stack them (cut-then-bond), which allows more control over interior features and easier waste handling but requires registration of individual layers.

### Data Preparation and Slicing

1. Export the CAD model as STL (or a native format supported by the slicer).
2. Orient the part to minimize stair-step on critical surfaces and to align high-strength directions with the sheet plane.
3. Slice at the sheet thickness to produce 2D contours per layer.
4. Generate the outer contour toolpath, plus the cross-hatch toolpath for waste and the border (frame) that holds the sheet in place.
5. Apply kerf compensation and laser power scheduling.
6. Generate machine code for the cutting head.

```python
import numpy as np

def lom_layer_plan(part_height_mm, sheet_thickness_mm, avg_cut_length_mm,
                   cut_speed_mm_s, feed_time_s, roller_time_s):
    """Estimate LOM layer count and build time."""
    n_layers = int(np.ceil(part_height_mm / sheet_thickness_mm))
    t_cut = avg_cut_length_mm / cut_speed_mm_s
    t_layer = t_cut + feed_time_s + roller_time_s
    return n_layers, n_layers * t_layer

# Example: 60 mm tall part, 0.1 mm sheet, 800 mm of cutting per layer (outline + hatch),
# 400 mm/s cutting, 4 s feed, 6 s roller pass
layers, t_total = lom_layer_plan(60, 0.1, 800, 400, 4, 6)
print(f"Layers: {layers}")
print(f"Estimated build time: {t_total/3600:.2f} h")
```

**Output**



```
Layers: 600
Estimated build time: 2.00 h
```

In this estimate, the per-layer time is $800/400 + 4 + 6 = 12$ s, giving $600\times12=7200$ s, or 2.00 h. Real machines add overhead for platform motion, sheet alignment, and warm-up, so treat the result as a lower bound.

### Worked Example: Material Utilization

**Example**

A rectangular sheet window covers a build area of 300 mm × 200 mm, and the average part cross-section is 60 mm × 40 mm (2,400 mm²) over a part height of 50 mm, using 0.1 mm sheets.

1. Layers: $50/0.1=500$.
2. Sheet area consumed per layer (full build window): $300\times200=60{,}000$ mm².
3. Part area per layer: $2{,}400$ mm².
4. Material utilization: $\dfrac{2{,}400}{60{,}000}=4\%$, so about 96% of the sheet area becomes waste.

If the sheet is restricted to a tighter bounding window (for example 100 mm × 80 mm = 8,000 mm²), utilization rises to $2{,}400/8{,}000=30\%$. Efficient LOM planning therefore uses part nesting or a minimal build window, and cost per part depends strongly on how much of each sheet is part rather than waste (sheet cost dominates for large footprints).

### Mechanical Properties and Quality Issues

| Property or issue | Cause | Mitigation |
| --- | --- | --- |
| Delamination | Weak adhesive activation, low roller temperature or pressure | Tune roller temperature and pressure, control stock moisture |
| Burn marks and charring | Excess laser energy per length | Reduce $P$ or increase $v$, use power-speed coupling at corners |
| Score marks on previous layer | Laser cutting beyond one sheet thickness | Calibrate cut depth, reduce power |
| Warping and curling | Residual stress from thermal cycling and adhesive shrinkage | Support frames, controlled environment |
| Moisture swelling (paper) | Hygroscopic fibers | Seal with lacquer or resin |
| Anisotropy | Z-direction strength limited by interlayer bond | Orient critical loads in the sheet plane |
| Hatch cube retention | Insufficient hatch separation or sticky adhesive overflow | Adjust hatch spacing, avoid adhesive squeeze-out |
| Fumes | Laser cutting of plastics (for example PVC releases hazardous gases) | Extraction and filtration, avoid chlorinated plastics |

Mechanical strength of paper LOM parts is comparable to wood-like materials in-plane and lower out-of-plane [qualitative, varies significantly by stock and process settings].

### Advantages, Limitations, and Applications

**Advantages**

- Low material cost and use of widely available sheet stock.
- No support structures required because the stack itself supports overhangs.
- Large build volumes are feasible relative to many other AM processes.
- Minimal residual stress and warping compared with melting processes (for paper LOM).
- Safe, inexpensive consumables for paper variants.

**Limitations**

- High waste fraction and labor-intensive decubing.
- Poor suitability for hollow parts and fine internal channels.
- Stair-step and anisotropy limit accuracy and strength.
- Limited material range for classical LOM relative to powder bed and extrusion processes.
- Paper parts are moisture-sensitive without sealing.
- Fire risk when laser-cutting combustible stock, requiring monitoring and extinguishing provisions.

**Applications**

- Large visual models, architectural models, and concept prototypes.
- Patterns for casting (wood-like LOM patterns for sand casting) and tooling inserts.
- Color paper models (Mcor-style) for medical and educational visualization.
- Ceramic and composite component fabrication using tape lamination followed by sintering.
- Embedded-component structures in hybrid sheet lamination (UAM variants).

### Safety and Operational Notes

- **Fire:** laser cutting paper or plastic can ignite stock. Machines include fire detection, shielded cutting zones, and extraction, and operators should not leave machines unattended during long builds.
- **Fumes and dust:** use filtered extraction, particularly for plastics.
- **Laser safety:** Class 1 enclosure in normal operation. Interlocks must not be bypassed.
- **Material storage:** control humidity for paper and prepreg stock.

**Conclusion**

Laminated Object Manufacturing builds parts by stacking, bonding, and cutting sheet material layer by layer. Its strengths are low material cost, support-free building, and large volumes. Its weaknesses are waste, decubing effort, and anisotropy. Although classic Helisys-style LOM has largely been superseded for polymer prototyping, the sheet lamination principle persists in paper-based color printing, ceramic and composite tape lamination, and ultrasonic metal foil processes.

**Related Topics**

- Ultrasonic additive manufacturing (UAM) and solid-state metal foil bonding
- Selective deposition lamination and paper-based color AM
- Ceramic tape lamination, debinding, and sintering
- Composite prepreg lamination and automated tape/fiber placement
- Laser cutting parameters, kerf compensation, and edge quality
- Slicing, hatching strategies, and decubing-aware design
- Hybrid additive-subtractive manufacturing
- Pattern making for sand casting from laminated models
- Post-processing of paper and polymer laminated parts (sealing, infiltration)
- Process comparison across ISO/ASTM 52900 categories