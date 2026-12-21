## Wall Thickness, Feature Size and Resolution Limits


### Definition and Scope

In additive manufacturing (AM), **resolution** is the smallest detail a process can reproduce, while **minimum feature size** and **minimum wall thickness** are the smallest geometric elements that survive building, cleaning, and post-processing as intended. These quantities are related but not identical. A process may *address* a 20 µm step in the data and still be unable to *produce* a robust 20 µm wall.

Three layers of limit govern what can be built:

- **Addressable resolution:** the smallest increment the machine can position or command (galvo step, stage step, pixel pitch, layer thickness setting).
- **Physical resolution:** the smallest region the energy source or deposited material actually affects (laser spot and melt pool, nozzle bead width, voxel cure width, binder droplet footprint).
- **Functional minimum:** the smallest feature that remains intact through support removal, depowdering, heat treatment, and handling, and meets the application requirement (strength, leak tightness, inspectability).

The functional minimum is always equal to or larger than the physical resolution, which in turn is equal to or larger than the addressable resolution.

**Key Points**

- Resolution is anisotropic. In-plane (XY) resolution and build-direction (Z) resolution are set by different mechanisms.
- Minimum wall thickness, minimum hole diameter, minimum pin diameter, and minimum gap are distinct limits, and each has its own rule of thumb.
- External features, internal features, vertical features, and inclined features behave differently within the same process.
- All numeric values in this reference are typical or illustrative. They vary with machine, material, parameter set, orientation, and acceptance criteria, and must be established with test artifacts on the target system.

### Resolution Hierarchy

```mermaid
flowchart TD
    A["Addressable resolution: layer setting, galvo or stage step, pixel pitch"] --> B["Physical resolution: spot, melt pool, bead width, cure width, droplet footprint"]
    B --> C["As-built feature accuracy: shrinkage, powder adhesion, distortion, stair-stepping"]
    C --> D["Functional minimum: survives cleaning, support removal, post-processing, loads"]
    D --> E["Verified limit: measured on test artifacts, accepted by inspection"]
```

### Sources of Resolution Limits

#### In-Plane (XY) Limits

| Process Family | Dominant XY Limiter | Typical Origin of Limit |
| --- | --- | --- |
| **Laser powder bed fusion (metal)** | Laser spot size plus melt pool width, powder particle size | Melt pool is wider than the spot, and partially fused particles adhere to edges |
| **Powder bed fusion (polymer, laser sintering)** | Spot size plus thermal bleed into surrounding powder | Heat diffusion sinters adjacent powder |
| **Electron beam melting** | Beam diameter, larger powder, higher preheat | Coarser powder and sintered cake raise the minimum |
| **Vat photopolymerization (SLA)** | Laser spot size and cure width | Light scattering and overcure |
| **Vat photopolymerization (DLP/LCD)** | Pixel pitch of the projector or screen, light bleed | Pixel size sets the addressable grid, scattering blurs it |
| **Material extrusion (FFF/FDM)** | Nozzle diameter, bead width, die swell | Extruded bead has a finite width, and thin walls are multiples of it |
| **Material jetting** | Droplet volume and placement accuracy | Droplet spreading on the surface |
| **Binder jetting** | Droplet footprint, powder size, green-part strength | Binder spreading and depowdering fragility |
| **Directed energy deposition** | Melt pool or bead width | Large beam or arc and wide bead |

#### Build-Direction (Z) Limits

Z resolution is set by **layer thickness** $t$. Layer thickness controls stair-stepping on inclined surfaces and the minimum height increment of features. A thinner layer improves surface finish on inclined faces but increases build time, because the number of layers scales as $N_L = H/t$.

For vat photopolymerization, cure depth follows the Jacobs working-curve model:

$$C_d = D_p \ln\!\left(\frac{E_{max}}{E_c}\right)$$

where $C_d$ is the cure depth, $D_p$ the resin penetration depth, $E_{max}$ the peak exposure at the resin surface, and $E_c$ the critical exposure for gelation. The cure depth must exceed the layer thickness for adhesion between layers, and excess cure depth causes overcure that blurs fine features and fills small holes and gaps. The line width follows from the lateral beam profile in the same way:

$$C_w = B\sqrt{\frac{C_d}{2D_p}}$$

with $B$ the beam-spot width at the $1/e^2$ intensity level, assuming a Gaussian profile.

#### Beam and Melt Pool Contribution in Powder Bed Fusion

For a Gaussian laser beam of $1/e^2$ diameter $d_b$, the as-built track width $w$ is usually larger than $d_b$, because heat conduction widens the molten region:

$$w \approx d_b + 2\,\delta_{th}$$

where $\delta_{th}$ is a lateral thermal-widening term that depends on power, scan speed, and material. A first-order scaling for the melt-pool width for a moving point source follows from the Rosenthal solution, where width increases with the ratio of absorbed power to the product of speed and thermal conductivity. [Inference] The thermal widening term usually makes the physical minimum wall thickness in metal PBF a few times the spot diameter rather than equal to it.

A commonly used consequence is that thin walls are built from one or two contour tracks. A wall built with a single contour pass has thickness roughly equal to the track width, and thicker walls are built from the contour plus hatch tracks. The number of tracks $n_t$ across a wall of thickness $T$, with track width $w$ and hatch overlap fraction $o$, is approximately:

$$n_t \approx 1 + \frac{T - w}{w\,(1 - o)}$$

for $T \ge w$. Walls below one track width cannot be reliably formed, and walls close to one track width are sensitive to parameter variation.

#### Powder and Particle Size

In powder processes, the particle size distribution constrains the feature size from below. A layer thickness lower than the largest particles cannot be spread cleanly, and features smaller than a few particle diameters are ragged. Partially bonded particles at the edges add a roughness and thickness bias on the order of the particle diameter, so rough surfaces mean that the *nominal* wall may differ from the *effective load-bearing* wall.

#### Nozzle-Limited Resolution in Extrusion

In material extrusion, the extruded bead width $w_b$ is approximately the nozzle diameter $d_n$ with a die-swell and squish adjustment, and the layer height $h$ is generally limited to a fraction of the nozzle diameter. A common practice constrains $h$ to roughly 25% to 80% of $d_n$. Wall thickness is best chosen as an integer multiple of the bead width so that the slicer fills the wall with complete perimeters rather than gap-fill:

$$T_{wall} \approx n_p\,w_b,\qquad n_p\in\{1,2,3,\dots\}$$

### Minimum Wall Thickness

#### Typical Starting Values

The values below are common starting points reported in design guides. They are not guarantees, and they differ by machine and material.

| Process | Supported Wall (typical minimum) | Unsupported or Tall Wall (conservative) | Notes |
| --- | --- | --- | --- |
| Metal laser PBF | About 0.3 to 0.5 mm | About 0.5 to 1.0 mm | Tall, thin walls distort and chatter against the recoater |
| Electron beam melting | About 0.6 to 1.0 mm | About 1.0 mm or more | Larger beam and powder |
| Polymer laser sintering (PA12, for example) | About 0.7 to 1.0 mm | About 1.0 to 1.5 mm | Trapped powder and handling damage during depowdering |
| SLA and DLP resins | About 0.2 to 0.5 mm | About 0.5 to 1.0 mm | Resin dependent, brittle thin walls can break during cleaning |
| FFF/FDM | One bead width, commonly 0.4 to 0.5 mm | Two or more perimeters for strength | Walls are quantized by bead width |
| Material jetting | About 0.2 to 0.6 mm | About 0.6 to 1.0 mm | Support material removal limits thin features |
| Binder jetting (metal) | About 1.5 to 3 mm green | Larger for tall walls | Green strength and sintering distortion |
| Directed energy deposition | Several millimeters | Several millimeters | Low resolution, near-net-shape with machining stock |

#### Factors That Raise the Practical Minimum

| Factor | Mechanism |
| --- | --- |
| **Wall height-to-thickness ratio** | Slender walls deflect under recoater force, distort from residual stress, or vibrate during machining |
| **Orientation** | Walls parallel to the build direction behave differently from walls inclined or horizontal |
| **Post-processing** | Blasting, chemical etching, polishing, and electropolishing remove thickness, commonly tens of micrometers per surface |
| **Support removal** | Thin walls tear or deform when supports are cut away |
| **Depowdering or resin cleaning** | Ultrasonic cleaning, air blasting, and solvent washing can fracture fragile walls |
| **Heat treatment, HIP, or sintering** | Shrinkage and distortion alter the final dimension |
| **Functional requirement** | Pressure containment, leak tightness, and fatigue life require margin above the printable minimum |
| **Inspection** | A wall must be thick enough to be measured by the available method (CT voxel size, ultrasonic frequency) |

#### Effective Wall Thickness After Post-Processing

The designed wall must account for surface material removal and roughness:

$$T_{design}\ge T_{func} + 2\,\delta_{rem} + \Delta_{tol}$$

with $T_{func}$ the functional (load-bearing) thickness required, $\delta_{rem}$ the material removed per surface by post-processing, and $\Delta_{tol}$ the dimensional tolerance allowance. The factor of two assumes both surfaces are processed. For rough as-built surfaces, a conservative approach counts the **effective** thickness as the nominal thickness minus the peak-to-valley roughness on each side:

$$T_{eff}\approx T_{nom} - R_{z,1} - R_{z,2}$$

**Example**

A metal PBF wall must carry a load with a functional thickness of 0.6 mm. Chemical polishing removes 0.04 mm per side, the dimensional tolerance allowance is 0.1 mm, and the as-built roughness is $R_z\approx 0.06$ mm per side.

```python
def design_wall(t_func, removal_per_side, tol, sides=2):
    return t_func + sides * removal_per_side + tol

def effective_wall(t_nom, rz_1, rz_2):
    return t_nom - rz_1 - rz_2

t_design = design_wall(t_func=0.60, removal_per_side=0.04, tol=0.10)
print(f"design thickness   : {t_design:.2f} mm")

# Without post-processing, check what the as-built wall actually carries
t_eff = effective_wall(t_nom=t_design, rz_1=0.06, rz_2=0.06)
print(f"effective as-built : {t_eff:.2f} mm")
```

**Output**

```text
design thickness   : 0.78 mm
effective as-built : 0.66 mm
```

The effective as-built value of 0.66 mm still exceeds the 0.60 mm functional requirement, but only by 0.06 mm. Whether subtracting $R_z$ on both sides is the right conservative estimate depends on the fatigue and load model, and the margin is [Unverified] until confirmed by tensile or pressure tests on representative coupons.

#### Slenderness and Stability of Thin Walls

A tall thin wall of height $H$ and thickness $T$ behaves like a cantilever loaded by the recoater or by machining forces. The tip deflection under a uniform force per unit area $p$ acting on one face of a wall of length $b$ is:

$$\delta=\frac{p\,b\,H^{4}}{8\,E\,I}\quad\text{with}\quad I=\frac{b\,T^{3}}{12}\;\Rightarrow\;\delta=\frac{3\,p\,H^{4}}{2\,E\,T^{3}}$$

Deflection grows with the fourth power of height and falls with the cube of thickness, so doubling the thickness reduces deflection by a factor of eight and doubling the height raises it by sixteen. The simple beam model neglects residual stress and the fact that the wall is only partially solid during the build. It is useful for relative comparisons and for choosing a height-to-thickness ratio $H/T$ limit rather than for absolute predictions.

### Minimum Feature Size

#### Feature Classes and Typical Limits

| Feature | Typical Limit (illustrative) | Governing Phenomenon |
| --- | --- | --- |
| **Minimum positive feature (pin, post)** | Metal PBF about 0.5 to 1.0 mm diameter | Strength through depowdering, support removal, and thermal distortion |
| **Minimum hole (vertical)** | Metal PBF about 0.5 to 1.0 mm, polymer PBF about 1.5 mm | Partial fusion of powder narrows the hole |
| **Minimum horizontal hole** | Larger than vertical, with teardrop above a few mm | Unsupported crown, dross |
| **Minimum slot or gap** | Roughly equal to or larger than minimum wall | Fusion of adjacent walls and powder sintering in the gap |
| **Minimum embossed or engraved detail** | Depth and width of a few tenths of a millimeter, at least a few layer thicknesses | Layer thickness and edge bias |
| **Minimum lattice strut diameter** | Metal PBF about 0.2 to 0.5 mm | Single-track struts with waviness and thickening |
| **Minimum internal channel diameter** | Metal PBF about 1 to 2 mm for reliable cleaning, small channels need access | Powder removal and roughness-induced blockage |
| **Minimum text height** | A few millimeters for legibility, with line width at least the wall limit | Wall limit and surface roughness |

All values vary with process parameters and machine class. Fine-feature machines (micro-PBF, two-photon polymerization, micro-stereolithography) reach substantially smaller features, down to the micrometer and sub-micrometer range for two-photon methods. Their build volumes are small and their cost per volume is high.

#### Positive vs Negative Feature Bias

Additive processes produce systematic dimensional bias that depends on whether the feature is material (positive) or void (negative):

- **Positive features** (walls, pins, struts) tend to be **oversized** by the partially fused, cured, or adhered material at their boundary.
- **Negative features** (holes, slots, gaps) tend to be **undersized** for the same reason.

For a feature of nominal size $d$ with a one-sided boundary bias $b$:

$$d_{pos}=d+2b,\qquad d_{neg}=d-2b$$

Because $b$ is often roughly constant, relative error is largest for small features. A hole with $d=0.6$ mm and $b=0.1$ mm closes to 0.4 mm, a 33% error, whereas a hole with $d=6$ mm has a 3.3% error from the same bias.

**Example**

Estimate the as-built size and relative error for features of several nominal sizes, and the compensated design value required to hit the target.

```python
b = 0.08  # mm, assumed one-sided boundary bias (illustrative)

def as_built(d_nom, kind, bias=b):
    return d_nom + 2*bias if kind == "pos" else d_nom - 2*bias

def compensated(d_target, kind, bias=b):
    return d_target - 2*bias if kind == "pos" else d_target + 2*bias

print(f"{'kind':<5}{'d_nom':>7}{'as-built':>10}{'err %':>8}{'design':>9}")
for kind in ("pos", "neg"):
    for d in (0.6, 1.0, 3.0, 6.0):
        ab = as_built(d, kind)
        err = 100 * (ab - d) / d
        print(f"{kind:<5}{d:>7.2f}{ab:>10.2f}{err:>8.1f}{compensated(d, kind):>9.2f}")
```

**Output**

```text
kind   d_nom  as-built   err %   design
pos     0.60      0.76    26.7     0.44
pos     1.00      1.16    16.0     0.84
pos     3.00      3.16     5.3     2.84
pos     6.00      6.16     2.7     5.84
neg     0.60      0.44   -26.7     0.76
neg     1.00      0.84   -16.0     1.16
neg     3.00      2.84    -5.3     3.16
neg     6.00      5.84    -2.7     6.16
```

The constant-bias model is a simplification. Real bias depends on feature size, orientation, local thermal history, and position on the build plate, and is calibrated from coupon measurements. Compensation is only valid for the specific machine, material lot, and parameter set.

### Overhangs, Orientation, and Inclined Features

Feature limits depend on orientation relative to the build direction.

| Orientation | Behavior | Design Implication |
| --- | --- | --- |
| **Vertical walls and holes** | Best dimensional accuracy, limited by track width and bias | Preferred orientation for thin features and round holes |
| **Horizontal holes** | Circular crown is an unsupported overhang and droops | Use teardrop or diamond cross-section above a few millimeters |
| **Inclined surfaces** | Stair-stepping and roughness, down-skin quality is worse than up-skin | Keep critical surfaces away from shallow down-facing angles |
| **Horizontal thin plates** | Warping and curling, down-skin dross | Thicken, rib, or tilt the plate relative to the build plane |
| **Fine vertical pins** | Tilting under recoater, thermal distortion | Limit aspect ratio, add temporary supports |

For stair-stepping on a surface inclined at angle $\alpha$ from the horizontal with layer thickness $t$, the geometric cusp height is:

$$c=t\cos\alpha$$

and the self-supporting overhang limit follows from the permissible horizontal overhang per layer $\Delta_{max}$:

$$\alpha_{min}=\arctan\!\left(\frac{t}{\Delta_{max}}\right)$$

A typical self-supporting limit in metal PBF is about 45° from the horizontal, with real values depending on parameters and material. A **teardrop** hole built with 45° sloped sides has its apex at a height above the center of $\sqrt{2}\,r\approx1.414\,r$ for radius $r$.

### Aspect Ratio and Slenderness Limits

Slender features fail through distortion, vibration, or breakage. Practical limits are expressed as aspect ratios, which depend on process and material.

| Feature | Aspect-Ratio Parameter | Typical Guideline (illustrative) |
| --- | --- | --- |
| Free-standing wall | Height to thickness, $H/T$ | Often limited to roughly 10 to 20 in metal PBF without supports, and conservative values apply near the minimum thickness |
| Vertical pin or post | Height to diameter, $H/d$ | Often limited to roughly 5 to 10 without supports |
| Hole | Depth to diameter, $L/d$ | Straight blind holes with large $L/d$ are hard to clean and ream, and values above roughly 10 to 15 need attention |
| Lattice strut | Length to diameter, $\ell/d$ | Slender struts buckle and show waviness, and values commonly stay below about 10 in load-bearing lattices |

[Inference] These ratios are community-reported guidelines that reflect typical experience, not standardized limits, and they should be treated as screening values until verified with process-specific test builds.

### Dimensional Accuracy, Tolerance, and Resolution

Resolution is distinct from accuracy. Typical dimensional tolerances for AM parts are often stated as a fixed term plus a proportional term:

$$\Delta L=\pm\left(a + b\,L\right)$$

where $L$ is the nominal dimension, $a$ is an absolute term (for example a few hundredths to a few tenths of a millimeter) and $b$ is a relative term (for example a fraction of a percent). Typical published values range from roughly $\pm0.05$ to $\pm0.3$ mm for fine metal and polymer processes at small sizes, with a proportional term of order 0.1% to 0.5%. These ranges vary widely between machines and materials.

The practical consequence is that features much smaller than the tolerance are *geometrically meaningless* for functional fits. A 0.1 mm clearance specified between two printed parts cannot be reliably achieved if the process tolerance is $\pm0.1$ mm, so clearances for print-in-place mechanisms and press fits must be sized against the **tolerance stack**, not the layer thickness.

| Fit Type | Design Approach |
| --- | --- |
| **Clearance fit (print-in-place joints)** | Clearance of several times the as-built bias and roughness, commonly 0.3 to 0.5 mm on polymer processes and often larger for metal |
| **Press fit** | Design undersized or oversized to account for bias, then machine or ream the mating surfaces |
| **Threads** | Print oversized and tap or machine, since small as-built threads are rough and imprecise |
| **Sealing faces** | Add machining stock and finish by machining |

### Verification: Test Artifacts and Benchmarks

Design limits come from measured data on the target machine. Standard-style benchmark artifacts include:

| Artifact | Purpose |
| --- | --- |
| **Wall-thickness ladder** | A series of walls of decreasing thickness at fixed height, identifies the minimum survivable and measurable wall |
| **Hole and pin arrays** | Series of holes and pins in a range of diameters at several orientations, measures bias and the minimum open hole |
| **Gap and slot series** | Parallel walls with decreasing gaps, finds the minimum gap that remains open |
| **Overhang and bridge coupons** | Angled surfaces and horizontal bridges of increasing span, finds the self-supporting angle and maximum span |
| **Lattice strut coupons** | Struts of varying diameter and length, measures strut thickening and minimum printable diameter |
| **Positional accuracy plates** | Feature arrays across the build plate, finds position-dependent bias |
| **Combined benchmark parts** | Standardized test geometries that combine many of the above in one build |

ISO/ASTM 52900 provides AM terminology. Standards and guidelines for test artifacts and qualification continue to evolve, so consult the current editions of ISO/ASTM documents and machine manufacturer guidance for applicability.

**Example**

Analysis of a wall-thickness ladder. Nominal and measured thicknesses are compared, and the smallest wall meeting an acceptance criterion is identified.

```python
nominal  = [0.20, 0.30, 0.40, 0.50, 0.60, 0.80]       # mm
measured = [None, 0.37, 0.46, 0.55, 0.65, 0.84]       # None = wall failed/absent
tol_abs  = 0.10   # acceptance: |measured - nominal| <= 0.10 mm

print(f"{'nominal':>8}{'measured':>10}{'error':>8}  result")
smallest_ok = None
for n, m in zip(nominal, measured):
    if m is None:
        print(f"{n:>8.2f}{'--':>10}{'--':>8}  FAIL (not formed)")
        continue
    err = m - n
    ok = abs(err) <= tol_abs
    if ok and smallest_ok is None:
        smallest_ok = n
    print(f"{n:>8.2f}{m:>10.2f}{err:>+8.2f}  {'PASS' if ok else 'FAIL'}")
print(f"smallest passing wall: {smallest_ok} mm")
```

**Output**

```text
 nominal  measured   error  result
    0.20        --      --  FAIL (not formed)
    0.30      0.37   +0.07  PASS
    0.40      0.46   +0.06  PASS
    0.50      0.55   +0.05  PASS
    0.60      0.65   +0.05  PASS
    0.80      0.84   +0.04  PASS
smallest passing wall: 0.3 mm
```

The result describes a single build. A production design limit should include margin above the smallest passing wall, for example by selecting a wall at least 1.5 to 2 times the demonstrated minimum, and should be confirmed across several builds and plate positions to capture variability. The positive bias that decreases with thickness in this data is consistent with the boundary-bias model above.

### Design Rules and Workflow

```mermaid
flowchart TD
    A["Identify functional minimum: strength, leak tightness, inspectability"] --> B["Choose process and material, obtain nominal rule values"]
    B --> C["Add post-processing allowances: removal, roughness, machining stock"]
    C --> D["Select orientation: protect thin features and critical holes"]
    D --> E["Build calibration artifacts: wall ladder, holes, pins, gaps, overhangs"]
    E --> F["Measure: bias, minimum formed size, position dependence"]
    F --> G{"Features within demonstrated limits with margin?"}
    G -- "No" --> H["Thicken, enlarge, add ribs or supports, change orientation, or change process"]
    H --> C
    G -- "Yes" --> I["Apply compensation to design data and freeze rules"]
    I --> J["Inspect first articles, monitor with periodic artifacts"]
```

#### Practical Guidelines

1. **Set the functional minimum first.** Printable does not mean functional, so derive the minimum thickness from strength, fatigue, pressure, or inspection needs, then check it against the process limit.
2. **Use multiples of the process unit.** Choose wall thickness as an integer multiple of bead or track width so that the slicer fills walls completely.
3. **Respect the largest of several limits.** A wall must satisfy the minimum for formation, for handling during cleaning, for support removal, and for post-processing removal.
4. **Keep small holes open by design.** Orient critical holes vertically, enlarge them by the measured bias, and plan to drill or ream where tolerance matters.
5. **Taper or thicken transitions.** Gradual changes in section thickness reduce distortion and cracking from thermal gradients.
6. **Reinforce thin tall walls.** Add ribs, gussets, or temporary supports, and keep $H/T$ within the demonstrated range.
7. **Avoid relying on layer thickness for dimensional claims.** Accuracy is controlled by bias, shrinkage, and distortion, not by the layer setting.
8. **Machine critical features.** Where tolerances are tighter than the process delivers, add stock and finish by milling, reaming, or grinding.
9. **Inspect what you design.** Ensure the smallest features and internal walls can be measured by CT, microscopy, or another method with adequate resolution (generally the inspection resolution should be well below the feature size and tolerance).
10. **Recalibrate after change.** New material lots, parameter sets, machine maintenance, or layer thickness changes shift bias and minimum sizes.

### Common Pitfalls

- **Quoting the layer thickness or spot size as the resolution.** The physical and functional limits are larger and are what matter for design.
- **Copying design rules between machines.** Values are specific to machine, material, and parameter set.
- **Ignoring post-processing removal.** Chemical polishing, blasting, and machining reduce wall thickness and can drop a printable wall below its functional minimum.
- **Neglecting bias on small features.** The same boundary bias that is negligible on a 20 mm feature closes a sub-millimeter hole.
- **Treating the minimum as the design value.** Operating at the demonstrated minimum leaves no margin for build-to-build and position-to-position variation.
- **Overlooking cleaning damage.** Thin walls that survive the build can fail during depowdering, ultrasonic cleaning, or support removal.
- **Specifying unmeasurable features.** A feature smaller than the inspection resolution cannot be verified for acceptance.
- **Forgetting orientation.** The minimum for horizontal, vertical, and inclined features can differ substantially within the same process.

**Conclusion**

Wall thickness, feature size, and resolution limits arise from layered constraints: what the machine can address, what the energy source or deposited material physically resolves, and what survives cleaning, post-processing, and service as a functional feature. Positive features grow and negative features shrink through boundary bias, relative error rises sharply as features approach the process limit, and orientation, aspect ratio, and post-processing removal each shift the practical minimum. Reliable design therefore depends on measured, process-specific limits from calibration artifacts, margin above demonstrated minimums, compensation for systematic bias, and agreement between the smallest designed feature and the available inspection capability.

**Related Topics**

- Design rules and guidelines development from benchmark artifacts
- Overhang, support, and build orientation strategies
- Surface roughness, stair-stepping, and surface finishing methods
- Compensatory design and geometric accuracy correction
- Lattice and cellular structure strut limits
- Powder removal and trapped volume design
- Dimensional tolerance, fits, and GD&T for additive parts
- Micro- and nano-scale additive processes (micro-PBF, two-photon polymerization)