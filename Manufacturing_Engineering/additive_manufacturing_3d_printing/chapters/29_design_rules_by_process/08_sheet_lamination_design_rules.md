## Sheet Lamination Design Rules


### Process Overview and Terminology

**Sheet lamination** is the ISO/ASTM 52900 additive manufacturing category in which sheets of material are bonded to form a part. Each sheet is a layer, so the layer thickness is set by the stock thickness and cannot be tuned freely as in vat or powder processes. The design rules differ by process family because the bonding mechanism, cutting method, and waste-handling strategy differ:

| Process family | Sheet material | Bonding | Shaping | Typical use |
| --- | --- | --- | --- | --- |
| Laminated Object Manufacturing (LOM) | Paper, plastic film, composite prepreg | Heat-activated adhesive, roller pressure | Laser or knife cuts each contour | Visual models, casting patterns |
| Selective Deposition Lamination (SDL) | Plain paper | Adhesive deposited selectively, pressed | Blade cuts, optional color printing | Full-color models |
| Ultrasonic Additive Manufacturing (UAM) | Metal foil (Al, Cu, Ti, steel, Ni alloys) | Solid-state ultrasonic welding | Hybrid CNC milling | Embedded electronics, heat exchangers, dissimilar-metal parts |
| Composite-Based Additive Manufacturing (CBAM) | Fiber fabric sheets | Polymer powder patterned per sheet, then heat and pressure | Excess fiber removed after consolidation | Fiber-reinforced parts |
| Ceramic and metal tape lamination | Green tape sheets | Heat and pressure, then debinding and sintering | Cut per layer | Ceramic and cermet parts |
| Laminated tooling | Cut steel or aluminum plate | Bolts, brazing, adhesive, welding | Laser, waterjet or wire-cut plates | Dies, molds, fixtures |

**Terminology refreshers** used below:

- **Stair-stepping:** the discrete surface steps that appear on inclined or curved surfaces because each layer has constant thickness.
- **Kerf:** the width of material removed by the cutting beam or blade.
- **Decubing:** removing the cross-hatched waste cubes that surround and fill a laminated block.
- **Linear weld density (LWD):** for UAM, the percentage of the foil-to-foil interface length that is actually bonded.

**Key Points**

- Z-resolution equals sheet thickness, so part height is quantized.
- Bonded interfaces are the weak plane, so parts are anisotropic and should be oriented to load the XY plane.
- Overhangs are usually not a problem for adhesive-bonded stacks because the surrounding waste supports them, but waste removal is.
- UAM combines welding and milling, so it inherits CNC machining rules as well as bonding rules.
- Numeric limits below are typical ranges and vary by machine, material, and vendor. Verify them against the specific machine's documentation.

### Governing Geometry

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img">
<title>Sheet Stack Stair-Stepping (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Sheet Stack Stair-Stepping (svg_diagram)</text>
<rect x="100" y="240" width="320" height="30" fill="#4f8cc9" fill-opacity="0.55" stroke="currentColor" />
<rect x="100" y="210" width="290" height="30" fill="#8cc94f" fill-opacity="0.55" stroke="currentColor" />
<rect x="100" y="180" width="260" height="30" fill="#4f8cc9" fill-opacity="0.55" stroke="currentColor" />
<rect x="100" y="150" width="230" height="30" fill="#8cc94f" fill-opacity="0.55" stroke="currentColor" />
<rect x="100" y="120" width="200" height="30" fill="#4f8cc9" fill-opacity="0.55" stroke="currentColor" />
<rect x="100" y="90" width="170" height="30" fill="#8cc94f" fill-opacity="0.55" stroke="currentColor" />
<line x1="450" y1="270" x2="270" y2="90" stroke="#d9534f" stroke-width="2" stroke-dasharray="6 4" />
<line x1="450" y1="270" x2="450" y2="90" stroke="currentColor" stroke-opacity="0.6" stroke-dasharray="3 3" />
<line x1="80" y1="240" x2="80" y2="270" stroke="currentColor" />
<line x1="74" y1="240" x2="86" y2="240" stroke="currentColor" />
<line x1="74" y1="270" x2="86" y2="270" stroke="currentColor" />
<text x="62" y="260" font-size="13" fill="currentColor">t</text>
<line x1="390" y1="240" x2="405" y2="225" stroke="#f0a030" stroke-width="3" />
<line x1="400" y1="232" x2="468" y2="212" stroke="currentColor" stroke-opacity="0.7" />
<text x="472" y="216" font-size="13" fill="currentColor">c = t·sin φ (cusp height)</text>
<text x="438" y="238" font-size="12" fill="currentColor">φ</text>
<text x="110" y="260" font-size="11" fill="currentColor">Sheet 1 (bottom)</text>
<text x="110" y="110" font-size="11" fill="currentColor">Sheet 6</text>
<text x="320" y="305" text-anchor="middle" font-size="12" fill="currentColor">Dashed red: ideal inclined surface. Stepped edge: actual profile. φ: surface angle from the build (Z) axis.</text>
</svg>

**Layer pitch and height quantization.** With sheet thickness $t_s$ and adhesive film thickness $t_a$ (zero for UAM and other adhesive-free processes), the layer pitch and part height are:

$$p = t_s + t_a, \qquad H = n\,p$$

Part heights are only achievable in multiples of $p$, and Z error accumulates across $n$ layers. Adhesive thickness changes under roller pressure and with humidity. Design critical Z dimensions as integer multiples of $p$, or plan a finishing allowance.

**Stair-step cusp height.** For a surface inclined at angle $\varphi$ from the build axis (a vertical wall has $\varphi = 0^\circ$), the horizontal run per layer is $t_s\tan\varphi$ and the cusp height, measured perpendicular to the surface, is:

$$c = t_s \sin\varphi$$

Treating the profile as an ideal sawtooth, the roughness is approximately:

$$R_a \approx \frac{c}{4}$$

This is an idealization, and measured roughness is also affected by cut-edge quality and charring. Vertical walls have no stair-step error, and nearly flat surfaces approach a cusp of one full sheet thickness.

**Kerf compensation.** Cutting removes a band of width $k$ centered on the toolpath, so half the kerf falls on each side. To hit nominal dimensions, offset the path by $k/2$ into the waste side:

- Outer contour of a part: path radius $r + k/2$.
- Hole: path radius $r - k/2$.

Without compensation, outer features shrink by $k/2$ per side and holes grow by $k/2$ per side. For a 0.2 mm kerf, that is 0.1 mm per side, or 0.2 mm on a diameter.

**Laser cutting safety rules.**

- Do not laser-cut PVC or other chlorinated plastics. They release corrosive chlorine-containing gases.
- Paper and film produce smoke and a fire risk, so cutting systems need extraction and cut-depth control.
- Laser power must be tuned to cut the top sheet only, without burning into the stack below.

### Mechanical Behavior and Orientation

Bonded interfaces are the weak plane in every sheet lamination process. In-plane (XY) properties approach those of the sheet stock, while Z-direction tensile and peel strength depend on adhesive or weld quality.

**Orientation rules:**

1. Align primary tensile and bending loads within the XY plane.
2. Avoid features loaded in Z-direction tension or peel, such as hooks and snap fits that load across layers.
3. Place thin, slender features so their long axis lies in the sheet plane. Tall, thin vertical posts are vulnerable to delamination.
4. Keep dominant fiber directions in the sheet plane for composite lamination, because fiber orientation controls strength.

**Why interface bonding matters.** For a stack of $n$ sheets of thickness $t$ and width $b$ bent as a beam, the second moment of area depends on whether the interfaces carry shear:

$$I_{\text{bonded}} = \frac{b\,(nt)^3}{12}, \qquad I_{\text{unbonded}} = n\,\frac{b\,t^3}{12}$$



$$\frac{I_{\text{bonded}}}{I_{\text{unbonded}}} = n^2$$

A 10-sheet stack of 0.1 mm sheets, 20 mm wide, has $I_{\text{bonded}} \approx 1.667\ \text{mm}^4$ and $I_{\text{unbonded}} \approx 0.0167\ \text{mm}^4$, a factor of 100. Partial delamination therefore reduces stiffness sharply.

**Design check for Z-direction loading:**

$$\sigma_z \le \frac{\sigma_{z,\text{bond}}}{FS}$$

Here $\sigma_{z,\text{bond}}$ is the measured interlaminar tensile strength from coupons built on the same machine and material. A factor of safety $FS$ of 2 to 4 for adhesive bonds is a reasonable starting range [Inference]. Coupon testing should replace this estimate wherever the part is structural.

### Design Rules for Laminated Object Manufacturing and Selective Deposition Lamination

| Rule | Typical guideline | Rationale |
| --- | --- | --- |
| Sheet thickness | About 0.05 to 0.25 mm for paper and film; SDL paper is about 0.1 mm | Sets Z-resolution and stair-step error |
| Minimum wall (XY) | At least about 1 mm | Thinner walls break during decubing and handling |
| Minimum slot or hole width | At least about 1 to 2 mm | Narrow gaps trap waste and cannot be cleaned |
| Slot depth-to-width ratio | About 10:1 or lower | Deep narrow slots resist decubing |
| Inside corner radius | At least about 0.5 mm, larger for blade cutters | Blade geometry limits sharp internal corners |
| Cross-hatch cell size | About 3 to 10 mm, smaller in narrow regions | Smaller cells remove more easily from tight spaces but increase cut time |
| Closed internal cavities | Avoid, or provide access holes larger than the cross-hatch cell | Waste cubes must fit through the exit path |
| Overhangs | No support structures needed | Surrounding waste material acts as support |
| Tolerance | About ±0.1 to ±0.3 mm in XY; Z depends on accumulated thickness | Cutter accuracy and adhesive compression |
| Moisture | Seal paper parts after finishing | Paper is hygroscopic and swells, mostly in Z |

**Waste removal (decubing).** The cutter slices the waste into cross-hatched cubes so the block can be disassembled. Design for decubing from the start:

- Open cavities toward a face that can be reached.
- Keep internal channels straight or gently curved where possible.
- Keep exit holes larger than the cross-hatch cell.
- Orient the part so deep pockets open sideways when that eases waste removal.

**Adhesive strategy.** SDL varies adhesive density, applying dense coverage inside the part boundary and sparse coverage in the waste region. This keeps the part strong while letting waste separate easily. A design with very thin walls near the boundary can be starved of adhesive and bond poorly.

**Finishing rules:**

- Sand stair-stepped surfaces, and allow stock for sanding on critical dimensions.
- Seal with lacquer, epoxy, or cyanoacrylate to limit moisture uptake and improve surface hardness.
- Account for sealant thickness on mating surfaces and small holes.

### Design Rules for Ultrasonic Additive Manufacturing

UAM welds metal foils under normal force and ultrasonic vibration (commonly about 20 kHz) using a rotating sonotrode. The four key process parameters are vibration amplitude, normal force, travel speed, and base-plate temperature. A CNC mill then trims each layer or group of layers to the part contour. Because bonding is solid-state, the process stays well below the melting point, which enables embedding and dissimilar-metal joining.

| Rule | Typical guideline | Rationale |
| --- | --- | --- |
| Foil thickness | About 100 to 200 µm, tape width around 25 mm | Sets Z-resolution; machine dependent |
| Material pairs | Soft metals (Al, Cu) bond easily; harder metals (Ti, steel, Ni alloys) need higher force and tuned parameters | Foil must deform to break oxide films |
| Overhangs | Provide support or sacrificial fill beneath unsupported regions | The sonotrode applies a normal force that unsupported foil cannot carry |
| Thin tall walls | Avoid, or thicken the base and add temporary support | Ultrasonic energy makes slender features flex and bond poorly |
| Seam offset | Stagger tape seams between successive layers | Avoids stacking gaps and lines of weakness |
| Internal channels | Rectangular profile is native; keep roof spans modest | Foil over a channel can sag under welding force |
| Machining allowance | Follow CNC rules for tool access, internal radius, and reach | The milling step defines final geometry |
| Embedded parts | Machine a pocket, place the component, cover with foil | Solid-state process keeps temperature low |
| Post-processing | Heat treatment or annealing can improve interlayer properties | Bond quality varies by alloy and parameters |
| Envelope | Large machines reach roughly 1.8 m by 1.8 m by 0.9 m [verify against OEM data] | Vendor dependent |

**Bond quality metric:**

$$\text{LWD} = \frac{L_{\text{bonded}}}{L_{\text{total}}} \times 100\%$$

Well-tuned aluminum builds are commonly reported at LWD above 90%, but reported values vary by alloy and parameters, so treat LWD as a measured quantity for each build.

**Channel design guidance.**

- The roof of a channel is a foil bridge loaded by the sonotrode. Narrower spans collapse less. Collapse limits depend on foil thickness, alloy, and force, so validate with test coupons.
- Filling the channel with a removable sacrificial material during welding allows wider spans. A dissolvable or machinable filler is the usual approach.
- Rounded or arched roof shapes may reduce collapse risk compared with flat roofs [Inference].
- Plan fluid-port locations during the design, since ports must be machined through or into the channel layers.

**Embedding electronics and sensors.**

- The low process temperature allows embedding fiber optics, thermocouples, strain gauges, and some electronics.
- Ultrasonic vibration and welding force can still damage fragile components. Verify each component type with trial builds [Inference].
- Leave clearance around the component, and plan cable or fiber exit paths before the covering layers are added.

### Design Rules for Composite and Ceramic Sheet Lamination

**Composite-based additive manufacturing (CBAM).** Fiber sheets such as carbon, glass, or aramid receive a patterned polymer powder deposit. The stack is then heat-pressed to consolidate, and unbonded fiber is removed. Design rules:

- Strength is dominated by fiber layout. Plan ply orientation per layer where the machine allows.
- Unbonded fiber outside the part must be removable, so avoid sealed internal fiber-filled cavities.
- Thin, delicate features can be damaged during excess-fiber removal.
- Z-direction strength depends on the polymer matrix between plies, which is much lower than in-plane fiber strength.

**Ceramic and metal tape lamination.** Green tape layers are cut, stacked, laminated, debound, and sintered. Because sintering shrinks the part, design and toolpath dimensions must be scaled up. For linear shrinkage $\varepsilon$ in each axis:

$$s_i = \frac{1}{1 - \varepsilon_i}, \qquad i \in \{x, y, z\}$$

Linear shrinkage of 12 to 20% is common for ceramics, but real values depend on powder, binder, and sintering schedule. Shrinkage often differs between the XY plane and Z because of tape-casting orientation, so compensate each axis separately using measured data. Also design for debinding: avoid thick sections that trap gas, and provide uniform wall thickness to limit distortion and cracking.

### Design Rules for Laminated Tooling

Laminated tooling stacks laser-, waterjet-, or wire-cut plates (typically 1 to 6 mm) into dies, molds, and fixtures.

| Rule | Guideline | Rationale |
| --- | --- | --- |
| Registration | Use dowel pins or aligned reference holes through every plate | Controls contour mismatch between plates |
| Surface finish | Leave a machining allowance, often 0.25 to 1 mm, on stepped surfaces | Stair-steps are removed by finish machining |
| Conformal cooling | Align slots across plates to form channels | Channel shape follows the part contour |
| Interface sealing | Braze, weld, or seal the interfaces of fluid channels | Leak paths exist between plates |
| Thermal behavior | Account for thermal resistance at plate interfaces | Reduces heat transfer across bonded joints |
| Clamping | Preload bolts for stiffness and bond-line control | Prevents plate separation under mold pressure |

### Data Preparation and Slicing Considerations

1. **Slice at the actual sheet pitch.** The slicer must use $p$, including compressed adhesive thickness, rather than an arbitrary layer height.
2. **Check watertightness.** Open or non-manifold meshes produce inconsistent contours, which causes extra cuts or failed bonds.
3. **Generate cross-hatch and waste borders.** Region size and cell size affect cut time and decubing difficulty.
4. **Add alignment marks.** Registration marks or holes help sheet feeding and allow vision-based correction.
5. **Apply kerf compensation** in the toolpath rather than modifying the CAD model, so the same geometry can be reused across machines.
6. **Plan the part position.** Keep parts away from sheet edges and from the waste frame so the sheet remains stable.
7. **For color SDL,** keep texture and color files aligned with the slicing coordinates, since the print and cut occur on the same sheet.

### Design Review Workflow

```mermaid
flowchart TD
    A[Part requirements] --> B{Primary need}
    B -->|Visual or fit model| C[LOM or SDL paper]
    B -->|Functional metal with embedded features| D[UAM hybrid]
    B -->|Fiber-reinforced structure| E[CBAM]
    B -->|Tooling or fixture| F[Laminated plates]
    C --> G[Check wall, slot, and decubing access]
    D --> H[Check supports, channel spans, and tool access]
    E --> I[Check fiber layout and excess fiber removal]
    F --> J[Check registration and finishing allowance]
    G --> K[Orient so loads act in the XY plane]
    H --> K
    I --> K
    J --> K
    K --> L[Compute pitch, stair-step, and kerf compensation]
    L --> M[Prototype and measure Z error and bond quality]
    M --> N{Meets requirements}
    N -->|No| K
    N -->|Yes| O[Release design]
```

### Practical Example

**Example:** A paper SDL-style model must be 25 mm tall. Sheet thickness is 0.100 mm and compressed adhesive adds 0.005 mm per layer. A sloped surface is inclined 30 degrees from vertical, and the cutter kerf is 0.2 mm.

```python
import math

def stack_plan(height_mm, sheet_mm, adhesive_mm=0.0):
    pitch = sheet_mm + adhesive_mm
    n = round(height_mm / pitch)
    actual = n * pitch
    return n, actual, actual - height_mm

def cusp_height(sheet_mm, phi_deg):
    return sheet_mm * math.sin(math.radians(phi_deg))

def kerf_path_offset(kerf_mm):
    # Offset the toolpath by half the kerf into the waste side
    return kerf_mm / 2.0

n, actual, err = stack_plan(25.0, 0.100, 0.005)
c = cusp_height(0.100, 30.0)

print(f"sheets={n}, height={actual:.3f} mm, error={err:+.3f} mm")
print(f"cusp={c*1000:.1f} um, Ra~{c*1000/4:.1f} um")
print(f"path offset into waste={kerf_path_offset(0.2):.2f} mm")
```

**Output:**

```text
sheets=238, height=24.990 mm, error=-0.010 mm
cusp=50.0 um, Ra~12.5 um
path offset into waste=0.10 mm
```

The stack reaches 24.990 mm, 0.010 mm short of the target. That is within typical tolerance, and the adhesive compression assumption should be verified against a measured test stack. The sloped surface has a 50 µm cusp and an idealized roughness near 12.5 µm, which light sanding can reduce. The toolpath offsets by 0.10 mm into the waste on each contour.

### Common Failure Modes and Remedies

| Failure | Likely cause | Remedy |
| --- | --- | --- |
| Delamination | Weak adhesive or weld, Z-direction loading | Reorient, increase bond area, or apply sealant or heat treatment |
| Waste will not release | Closed cavity, narrow slot, oversized cross-hatch cells | Add access holes, shrink cells, widen slots |
| Charred or burned edges | Laser power too high or too slow | Tune power and speed; consider a blade cutter |
| Swelling or warping | Moisture uptake in paper | Seal, store dry, allow for Z growth |
| Wrong height | Adhesive compression, accumulated thickness error | Measure pitch; round to integer layers |
| Roof collapse over channel (UAM) | Wide span, welding force | Narrow span, use sacrificial fill, validate with coupons |
| Poor bonding on thin walls (UAM) | Ultrasonic energy absorbed by flexing features | Thicken, support, or add sacrificial structures |
| Plate misalignment (tooling) | Missing or loose registration | Add dowels; tighten hole tolerances |
| Distortion after sintering (ceramic) | Uneven walls, anisotropic shrinkage | Uniform walls; axis-specific scale factors |

### Material Utilization and Cost

**Material efficiency** is the ratio of part volume to consumed stock volume:

$$\eta = \frac{V_{\text{part}}}{V_{\text{stock}}}$$

In LOM and SDL, the surrounding waste block is consumed along with the part, so $\eta$ can be low for sparse parts. In UAM, waste is mostly milled chips, which can be recycled, but foil stock and machine time still dominate cost. Design choices that raise $\eta$ include nesting several parts in one block and shrinking the stock footprint around the part.

**Conclusion**

Sheet lamination design is governed by fixed sheet pitch, a weak bonded interface, and the need to remove or machine away surrounding material. Orient parts so loads act in-plane, quantize heights to the layer pitch, compensate for kerf, and design cavities with exit paths larger than the waste cells. For UAM, add CNC machining rules, support for overhangs, and careful treatment of channel spans and embedded components. Use the numeric limits here as starting points and validate them with coupons built on the target machine and material.

**Related Topics**

- Laminated Object Manufacturing Machine Architecture
- Ultrasonic Welding Parameters and Bond Characterization
- Hybrid Additive and Subtractive Manufacturing
- Conformal Cooling Channel Design
- Embedded Sensors and Electronics
- Ceramic Green Tape Processing and Sintering Shrinkage
- Fiber-Reinforced Composite Lamination
- Interlaminar Strength Testing Methods
- Surface Finishing and Sealing of Laminated Parts