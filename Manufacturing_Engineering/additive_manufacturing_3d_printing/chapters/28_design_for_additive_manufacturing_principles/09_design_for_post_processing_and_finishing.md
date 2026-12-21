## Design for Post Processing and Finishing


### Overview

Almost every additively manufactured part needs some post-processing between the machine and its final use. Typical steps are removing powder or resin, cutting supports, heat treating, machining critical features, smoothing surfaces, and applying coatings. Design for post-processing means shaping the part so these steps are possible, repeatable, and economical. This includes access for tools and fluids, sacrificial material where metal will be removed, datum features for fixturing, and dimensions that already account for material added or removed later.

**Key Points**

- Post-processing can account for a large share of total part cost and lead time, and the share varies widely by process, material, and geometry. Decisions made in CAD determine most of it.
- Order matters. Thermal treatments come before final machining, machining comes before coatings, and inspection comes after the last dimension-changing step.
- A feature that cannot be reached by a tool, fluid, or inspection probe cannot be finished or verified. Internal geometry therefore needs a finishing plan at design time.
- Dimensional compensation (deliberately modifying the print model so the final part lands inside tolerance) must include post-process effects. These are stock removed by machining, coating build-up, and shrinkage during sintering or heat treatment.

### Post-Processing Taxonomy

| Category | Purpose | Typical operations |
| --- | --- | --- |
| Cleaning and depowdering | Remove loose powder, uncured resin, support gel | Compressed air, vibration, tumbling, solvent wash, ultrasonic bath |
| Support removal | Separate the part from supports and build plate | Hand break-away, cutting, wire EDM, band saw, machining |
| Thermal | Relieve stress, densify, set microstructure, cure | Stress relief, hot isostatic pressing (HIP), solution and aging, sintering, UV/thermal post-cure, annealing |
| Machining | Achieve tight tolerance, flatness, threads, sealing faces | Milling, turning, reaming, grinding, tapping |
| Surface finishing | Reduce roughness, remove adhered particles, improve fatigue | Bead/media blasting, vibratory and tumble finishing, chemical etching, vapor smoothing, electropolishing, abrasive flow, shot peening, sanding, polishing |
| Coating and sealing | Protect, color, seal, or functionalize | Anodizing, plating, painting, dyeing, resin or metal infiltration, lacquers |
| Assembly | Join to other components | Inserts, adhesives, welding, brazing, fasteners |
| Inspection | Verify dimensions, density, cleanliness | CMM, scanning, CT, leak and pressure tests |

### Process-Specific Considerations

| Process | Main post-processing needs | Design implications |
| --- | --- | --- |
| FFF/FDM | Support removal, sanding, filler and primer, solvent vapor smoothing (material-dependent), annealing | Orient to minimize supports on visible faces. Annealing can shrink or warp parts, so allow for it |
| SLA/DLP | Resin drainage, solvent wash, support removal, post-cure, sanding, clear coating | Hollow parts need drain holes. Support witness marks need to sit on non-critical faces |
| SLS/MJF (polymer powder) | Depowdering, bead blasting, tumbling, dyeing, vapor smoothing, sealing | Powder must escape from channels and cavities. Dye uptake depends on the material |
| L-PBF (metal) | Depowdering, stress relief on the plate, plate removal, support removal, HIP or heat treat, machining, blasting, electropolishing | Large thermal gradients cause distortion. Machining stock and fixturing features are standard |
| Binder jetting | Depowdering of fragile green parts, debinding, sintering, infiltration, machining | Large sintering shrinkage requires scaled print models and sinter supports |
| DED / WAAM | Heavy machining, heat treatment | Expect large stock allowances because the deposited shape is near-net |
| Material jetting | Support removal (water jet, solvent, manual), light polishing | Delicate features can be damaged by support removal |

### Design Rules by Operation

#### Depowdering and Resin Removal

- Provide at least two escape holes for any enclosed cavity (one inlet, one outlet), placed at opposite ends or at the lowest and highest points so material can drain.
- Common vendor guidance for escape-hole diameter falls roughly in the range of 3 to 6 mm, depending on process and cavity size. Validate on your machine and powder, because behavior may vary.
- Avoid dead-end pockets and blind internal volumes that trap powder. Slope internal floors toward an exit.
- Hollow polymer parts that are printed with resin need drain holes sized for the viscosity of the resin and the cleaning solvent.
- Trapped powder in metal parts adds uncontrolled mass, can contaminate fluid systems, and may be hazardous. Plan for verification by weighing, CT, or borescope inspection.
- Plan plugging, welding, or sealing of the escape holes if the final part must be closed.

#### Support Strategy and Removal

- Prefer self-supporting geometry. Many processes tolerate overhang angles down to roughly 45 degrees from the build direction, but the threshold varies with process, material, and layer thickness.
- Where supports are unavoidable, put them on non-functional surfaces, because removal leaves witness marks and roughness.
- Design tool access for support removal: clear line of sight for cutters or wire, space for pliers, and flat landing areas.
- Use tapered or perforated support interfaces to reduce contact area and breaking force. Make them strong enough to resist distortion during the build.
- Avoid supports inside narrow channels where they cannot be reached. Redesign channel cross-sections (teardrop, diamond, or arched shapes) so they print without supports.
- For metal parts, anchor with sacrificial tabs to the plate and add cut-off allowance for wire EDM or sawing.

#### Machining Stock and Datums

- Add stock to every surface that will be machined (see the formula below).
- Add datum pads, fixture lugs, tooling holes, or clamp tabs so the part can be located and held repeatably. Remove them in the last operation if necessary.
- Keep machined faces accessible to standard tools, with room for tool runout and no deep, narrow slots.
- Keep walls thick enough to resist cutting forces and clamping distortion. Thin AM walls vibrate and chatter.
- Establish machining datums from features that are stable after thermal treatment and not influenced by support witness marks.
- Drill, ream, or bore critical holes after printing instead of relying on as-built accuracy. Print them undersized to leave stock.

#### Threads, Inserts, and Fasteners

- Small printed threads are weak and imprecise. Tap or thread-mill them after printing, or use inserts (heat-set, press-in, or helical wire).
- Provide enough boss material around an insert hole for the hoop strength and for the expected removal of material.
- Add chamfers or counterbores that guide tools and fasteners and prevent burrs at thread starts.

#### Surface Finishing

- Roughness depends on process, material, orientation, and layer thickness. Faces oriented against the build direction (downskin) are typically rougher than upskin and vertical faces in powder-bed processes.
- Treat internal channels and lattices as unfinishable by line-of-sight methods. Options include abrasive flow machining, chemical or electrochemical polishing, or designing the channel to be good enough as built.
- Blasting and tumbling round sharp edges and remove loose particles, so account for edge breaks on fine features and sealing faces.
- Chemical and electrochemical methods remove material roughly uniformly on exposed surfaces and can erode thin features. Maintain wall thickness margins.
- For fatigue-critical metal parts, as-built surface roughness and sub-surface defects act as crack initiation sites. Machining or polishing the critical regions, and sometimes shot peening, often improves fatigue life.
- Vapor smoothing can seal polymer surfaces for better watertightness and gloss, with small dimensional change. Results depend on the material, and some polymers are not suitable.

#### Coating, Plating, Dyeing, and Infiltration

- Coatings add or alter thickness (see compensation formulas below). Mask threads, sealing faces, and tight-fit bores or compensate for them.
- Anodizing quality on L-PBF aluminum alloys can be limited by high silicon content, so verify the finish on the actual alloy.
- Plating polymer parts typically needs a conductive base layer. Rough surfaces may need smoothing before plating so defects do not telegraph through.
- Dyeing is more uniform on porous polymer surfaces and varies with material. Dye can shift color and slightly change dimensions.
- Infiltration (epoxy, bronze, wax) fills porosity in sintered or binder-jetted parts. Plan for drainage and for any dimensional change.

#### Heat Treatment

- Metal L-PBF parts generally carry residual stress. Stress relief before removal from the build plate reduces spring-back after cutting.
- HIP closes internal voids that are not connected to the surface. Surface-connected porosity is not closed unless the part is encapsulated. HIP may change dimensions slightly.
- Sintered parts shrink substantially. If the linear shrinkage fraction is $s$, the as-printed size is $L_{print} = L_{final}/(1-s)$.

### Design-for-Finishing Features Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="sans-serif" font-size="13">
<title>Design for Post-Processing Features (svg_diagram)</title>
<rect width="640" height="380" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Design for Post-Processing Features (svg_diagram)</text>

<rect x="190" y="90" width="260" height="190" rx="8" fill="#d9dee3" stroke="#333" stroke-width="2" />

<rect x="235" y="125" width="170" height="120" rx="6" fill="#ffffff" stroke="#666" stroke-width="2" stroke-dasharray="4,3" />
<text x="320" y="190" text-anchor="middle" fill="#555">Internal cavity</text>

<rect x="300" y="90" width="40" height="35" fill="#ffffff" stroke="#c0392b" stroke-width="2" />
<rect x="300" y="245" width="40" height="35" fill="#ffffff" stroke="#c0392b" stroke-width="2" />

<circle cx="525" cy="185" r="42" fill="none" stroke="#2b6cb0" stroke-width="2" stroke-dasharray="6,4" />
<circle cx="525" cy="185" r="30" fill="#d9dee3" stroke="#333" stroke-width="2" />
<circle cx="525" cy="185" r="14" fill="#ffffff" stroke="#333" stroke-width="2" />
<rect x="450" y="165" width="40" height="40" fill="#d9dee3" stroke="#333" stroke-width="2" />

<rect x="215" y="280" width="50" height="14" fill="#f6ad55" stroke="#7b341e" stroke-width="2" />
<rect x="375" y="280" width="50" height="14" fill="#f6ad55" stroke="#7b341e" stroke-width="2" />

<rect x="120" y="170" width="70" height="30" fill="#f6ad55" stroke="#7b341e" stroke-width="2" />

<text x="320" y="75" text-anchor="middle" fill="#c0392b">Escape hole (top)</text>
<text x="320" y="312" text-anchor="middle" fill="#c0392b">Escape hole (bottom)</text>
<text x="240" y="330" text-anchor="middle" fill="#7b341e">Datum pads (machined later)</text>
<text x="155" y="160" text-anchor="middle" fill="#7b341e">Sacrificial clamp tab</text>
<text x="525" y="252" text-anchor="middle" fill="#2b6cb0">Machining stock</text>
<text x="525" y="268" text-anchor="middle" fill="#2b6cb0">(dashed outline)</text>
<text x="525" y="125" text-anchor="middle" fill="#333">Bore printed undersized</text>
</svg>

### Mathematics of Allowances and Compensation

**Machining stock per surface.** A conservative estimate combines the roughness and defect layer to be removed, expected distortion, and the final-cut margin, scaled by a safety factor:

$$s = k_s\left(R_z + \delta_{dist} + \delta_{cut}\right)$$

where $R_z$ is the as-built peak-to-valley roughness, $\delta_{dist}$ the expected distortion, $\delta_{cut}$ the minimum cut depth needed for a clean finishing pass, and $k_s \ge 1$ a safety factor.

**Dimensions at the print model for machined features.** External features print oversize and internal features print undersize:

$$d_{ext,print} = d_{ext,final} + 2s \qquad d_{bore,print} = d_{bore,final} - 2s$$

**Wall thickness after finishing.** Walls lose material from each finished face:

$$t_{wall,print} \ge t_{wall,min} + s_1 + s_2$$

where $s_1$ and $s_2$ are the removal depths on the two faces.

**Coating compensation.** For a uniform coating of thickness $t_c$ on every surface:

$$d_{ext,pre} = d_{ext,final} - 2t_c \qquad d_{hole,pre} = d_{hole,final} + 2t_c$$

For anodizing, only a fraction $f$ of the layer thickness $t_a$ grows outward from the original surface (commonly around half, depending on the process), so the per-surface dimensional growth is $f\,t_a$.

**Removed volume and mass.** For a machined area $A_m$ and stock $s$:

$$V_{rem} \approx A_m\,s \qquad m_{rem} = \rho\,V_{rem}$$

This is an upper-bound estimate for planning chips, cycle time, and cost.

### Worked Example

**Example**

A titanium L-PBF bracket has a bore finished to 12.000 mm, a boss finished to 20.000 mm, an externally plated 30.000 mm feature, a plated 8.000 mm hole, an anodized 40.00 mm feature, and an anodized 10.00 mm hole. Assume the following values:

- As-built $R_z = 0.06$ mm, expected distortion 0.15 mm, final-cut margin 0.20 mm, safety factor 1.25, rounding up to 0.05 mm
- Plating thickness 0.025 mm per surface
- Anodic layer 0.020 mm thick with 50% outward growth
- Machined area 4500 mm² and Ti-6Al-4V density 4.43 g/cm³

```python
import math

# 1) Machining stock per side
Rz, dist, cut, k = 0.06, 0.15, 0.20, 1.25
raw = (Rz + dist + cut) * k
stock = math.ceil(raw / 0.05) * 0.05
print(f"Raw stock: {raw:.4f} mm -> rounded stock: {stock:.2f} mm per side")

# 2) Print dimensions for machined features
bore_print = 12.000 - 2 * stock
boss_print = 20.000 + 2 * stock
print(f"Bore print dia: {bore_print:.2f} mm (final 12.000)")
print(f"Boss print dia: {boss_print:.2f} mm (final 20.000)")

# 3) Plating compensation
tc = 0.025
ext_pre = 30.000 - 2 * tc
hole_pre = 8.000 + 2 * tc
print(f"Plating pre-coat external: {ext_pre:.3f} mm, hole: {hole_pre:.3f} mm")

# 4) Anodize compensation (50% outward growth of a 0.020 mm layer)
ta, f = 0.020, 0.5
growth = f * ta
ext_an = 40.00 - 2 * growth
hole_an = 10.00 + 2 * growth
print(f"Anodize pre-coat external: {ext_an:.3f} mm, hole: {hole_an:.3f} mm")

# 5) Removed volume and mass
A_m = 4500.0      # mm^2
V = A_m * stock   # mm^3
rho = 4.43        # g/cm^3
m = (V / 1000.0) * rho
print(f"Removed volume: {V:.0f} mm^3, mass (Ti-6Al-4V): {m:.2f} g")
```

**Output**

```text
Raw stock: 0.5125 mm -> rounded stock: 0.55 mm per side
Bore print dia: 10.90 mm (final 12.000)
Boss print dia: 21.10 mm (final 20.000)
Plating pre-coat external: 29.950 mm, hole: 8.050 mm
Anodize pre-coat external: 39.980 mm, hole: 10.020 mm
Removed volume: 2475 mm^3, mass (Ti-6Al-4V): 10.96 g
```

**Interpretation**

- The stock allowance is 0.55 mm per side. The bore is printed at 10.90 mm and finished to 12.000 mm, and the boss is printed at 21.10 mm and machined down to 20.000 mm.
- Plating and anodizing compensations are small, but they matter for tight fits and threads.
- The removed mass is about 11 g, which is useful for estimating machining time and chip handling.
- The stock figures are illustrative. Real values come from measured distortion and roughness on your machine and material.

### Typical Process Sequence for Metal Powder Bed Parts

```mermaid
flowchart TD
    A["Print on build plate"] --> B["Depowder (air, vibration, vacuum)"]
    B --> C["Stress relief on the plate"]
    C --> D["Cut from plate (wire EDM or saw)"]
    D --> E["Remove supports"]
    E --> F["HIP / solution and aging (if required)"]
    F --> G["Machine datums and critical features"]
    G --> H["Surface finishing (blast, tumble, etch, polish)"]
    H --> I["Coating, anodizing, plating, or sealing"]
    I --> J["Clean and verify cleanliness"]
    J --> K["Inspect (CMM, scan, CT, leak test)"]
    K --> L{"Meets drawing and function?"}
    L -->|"Yes"| M["Release"]
    L -->|"No: dimension"| G
    L -->|"No: defect"| N["Rework or scrap"]
```

### Indicative Surface Roughness Ranges

The values below are rough indicative ranges for comparison. Actual results vary strongly with process, material, orientation, and the specific finishing parameters, so measure on your own parts.

| Condition | Typical $R_a$ range (indicative) |
| --- | --- |
| L-PBF metal, as-built | Several to about 15 µm |
| L-PBF metal, after bead blasting or tumbling | Roughly 2 to 8 µm |
| L-PBF metal, machined | Roughly 0.4 to 1.6 µm |
| L-PBF metal, electropolished or polished | Sub-micron to a few µm, depending on starting roughness |
| Polymer powder (SLS/MJF), as-built | Roughly 6 to 12 µm |
| Polymer powder, vibratory-finished or vapor-smoothed | Often a few µm or less |
| SLA/DLP, as-built | Roughly 1 to 5 µm (orientation-dependent) |
| FFF/FDM, as-built | Often 10 µm or more, strongly layer-height dependent |

### Process Selection and Cost Considerations

- Specify the lowest finish and tolerance that satisfies function. Each additional step adds cost, time, and risk of dimensional drift.
- Combine operations when possible, for example machining datums and fastener features in a single setup.
- Batch similar parts for tumbling, blasting, dyeing, and coating, since fixed setup cost is shared.
- Use hybrid design: print complex geometry near-net, and machine only the faces that need precision.
- Evaluate whether redesigning (opening up channels, adding access, simplifying a cavity) is cheaper than adding an expensive finishing process.
- Keep the post-processing route in the part documentation, because order and parameters affect final dimensions and properties.

### Quality and Inspection

- Verify the dimensions after the last dimension-changing step. Intermediate measurement helps catch drift before value is added.
- Use CT or borescope inspection for internal passages and powder removal. Surface scanners miss internal features.
- Run cleanliness checks (particle counts, residue testing) for fluid-contact and medical parts.
- Document surface finish at the functional locations, not just on a coupon.
- For critical parts, track witness coupons through the same heat treatment and finishing as the part.

### Safety Considerations

- Metal and polymer powders can be inhalation hazards, and fine reactive metal powders can create dust explosion and fire risks. Use appropriate handling, grounding, and extraction.
- Uncured photopolymer resin can cause skin sensitization. Wash solvents such as isopropanol are flammable, so ventilate and manage waste properly.
- Chemical etching, anodizing, plating, and vapor smoothing use corrosive or toxic chemicals. Follow chemical hygiene and local regulatory requirements.
- Blasting and machining generate fine particulates and noise, so use dust collection and PPE.

### Common Pitfalls

- Closed cavities without escape holes, or with holes too small for powder or resin to leave.
- Supports placed on functional surfaces or in places where tools cannot reach.
- No datum or fixturing features, forcing machining from unreliable as-built surfaces.
- Forgetting coating build-up on threads and tight fits.
- Machining before stress relief, so the part moves after cutting.
- Over-specifying the surface finish for non-critical areas, which drives cost.
- Aggressive chemical or abrasive finishing that thins small features beyond their limits.
- Assuming internal surfaces will match the quality of externally finished surfaces.

**Conclusion**

Good design for post-processing starts with a finishing plan. That means choosing the sequence of operations, then designing in access for fluids, tools, and fixtures, adding stock where material will be removed, and compensating for anything that adds or removes thickness. When the print model carries these decisions, finishing becomes predictable, repeatable, and cheaper, and the part is more likely to meet its tolerance, surface, and performance requirements the first time.

**Related Topics**

- Support Structure Design and Optimization
- Build Orientation Selection
- Tolerances, Fits and Dimensional Compensation
- Residual Stress and Distortion Control
- Hot Isostatic Pressing and Heat Treatment of AM Metals
- Surface Roughness and Fatigue Performance
- Abrasive Flow Machining and Electrochemical Polishing
- Hybrid Additive and Subtractive Manufacturing
- Design of Internal Channels and Lattices for Cleanability
- Quality Assurance and CT Inspection for AM