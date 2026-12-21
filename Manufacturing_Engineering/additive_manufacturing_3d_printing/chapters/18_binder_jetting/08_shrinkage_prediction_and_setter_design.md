## Shrinkage Prediction and Setter Design


### Overview

In **Binder Jetting (BJ)**, a *green part* of roughly 50–65 % relative density is converted by **sintering** (thermally activated bonding and densification of powder particles below their melting point) into a near-dense component. This densification produces large dimensional change, commonly in the range of about 15–25 % linear for metals, and the part must be printed oversized by a compensating amount. At the same time, the part sits on a **setter** (a flat or profiled support plate) and may rest on **sinter supports** (sacrificial or reusable features that hold overhangs and thin sections) while it is soft at temperature.

Two engineering problems therefore dominate dimensional outcomes:

- **Shrinkage prediction:** estimating how much, in which direction, and how non-uniformly the part shrinks, so that the CAD model can be pre-scaled or morphed.
- **Setter and support design:** controlling friction, gravity-driven creep, thermal gradients, and chemical reaction so that the part shrinks freely and ends up in its intended shape.

**Key Points**

- Isotropic shrinkage follows directly from green and final relative density, but real parts shrink anisotropically because of layer-wise packing, binder distribution, gravity, friction, and thermal gradients.
- Prediction methods form a ladder of fidelity: analytical density-based scaling, empirical per-axis calibration from coupons, and finite element simulation with a continuum viscous sintering model.
- Setter friction, support geometry, orientation, and furnace load layout are design variables that influence distortion as strongly as the thermal cycle.
- Values given below are representative starting points. Behavior varies with powder, binder, furnace, and geometry, and every compensation strategy should be validated with measured coupons.

### Fundamentals of Sintering Shrinkage

#### Density-based shrinkage relation

For isotropic shrinkage with no mass loss, volume is inversely proportional to relative density. With $\rho_g$ and $\rho_s$ the green and sintered relative densities:

$$\frac{\rho_s}{\rho_g} = \left(\frac{L_0}{L}\right)^{3}$$

The linear shrinkage $\varepsilon_L = (L_0 - L)/L_0$ and the CAD scale factor $S$ follow:

$$\varepsilon_L = 1 - \left(\frac{\rho_g}{\rho_s}\right)^{1/3}, \qquad S = \frac{1}{1-\varepsilon_L} = \left(\frac{\rho_s}{\rho_g}\right)^{1/3}$$

The volumetric shrinkage is $\varepsilon_V = 1 - \rho_g/\rho_s$.

**Mass-loss correction.** Binder is removed during debinding, so green density measured with binder included overstates the metal skeleton density. If $w_b$ is the binder mass fraction of the cured green part and $\rho_{g,\text{green}}$ is the measured relative green density (referenced to the fully dense alloy), the skeleton density after burnout is approximately:

$$\rho_{g}' \approx \rho_{g,\text{green}}\,(1 - w_b)$$

Use $\rho_g'$ in the shrinkage equation. The correction is small for typical binder contents of about 1–3 wt % in metals, but is larger for ceramics and sand with higher binder fractions. [Inference] The exact correction depends on binder residue and carbon retained in the part.

**Worked examples**

| Green density (skeleton) | Final density | $\varepsilon_L$ | Scale factor $S$ | $\varepsilon_V$ |
| --- | --- | --- | --- | --- |
| 0.50 | 0.98 | ≈ 20.1 % | ≈ 1.25 | ≈ 49 % |
| 0.55 | 0.98 | ≈ 17.5 % | ≈ 1.21 | ≈ 44 % |
| 0.60 | 0.99 | ≈ 15.4 % | ≈ 1.18 | ≈ 39 % |
| 0.65 | 0.99 | ≈ 13.0 % | ≈ 1.15 | ≈ 34 % |

Higher green density reduces shrinkage, scale factor, and distortion risk, which is why powder packing optimization is a primary lever.

#### Sensitivity to green and final density

Differentiating $S = (\rho_s/\rho_g)^{1/3}$ gives the relative error in the scale factor caused by an error in density:

$$\frac{\delta S}{S} = \frac{1}{3}\left(\frac{\delta\rho_s}{\rho_s} - \frac{\delta\rho_g}{\rho_g}\right)$$

A 1 % variation in green density therefore changes the scale factor by about 0.33 %, which is roughly 0.3 mm on a 100 mm feature. This is often larger than the target tolerance of the sintered part, so green density uniformity from build to build is a dimensional accuracy requirement, not just a strength requirement.

#### Anisotropy

Shrinkage differs among axes because of:

- **Layer-wise structure.** The powder is spread in layers, giving different particle packing and binder distribution in the build direction (Z) and in the layer plane (XY). It is commonly reported that Z shrinkage differs from XY shrinkage, with the sign and size of the difference depending on powder and process.
- **Binder saturation gradients.** Binder bleed and drying create density variations within and between layers.
- **Gravity.** Near sintering temperature the compact is soft and sags, which adds extra vertical shrinkage for unsupported regions and can bias shrinkage along the gravity axis.
- **Setter friction.** The part's base resists lateral motion, so the contact region shrinks less than the free top, producing a trapezoidal profile (the "elephant foot").
- **Thermal gradients.** Faster-heating regions densify earlier than slower regions.

For a part with principal shrinkages $\varepsilon_x$, $\varepsilon_y$, $\varepsilon_z$, the per-axis scale factors are $S_i = 1/(1-\varepsilon_i)$ and volumetric shrinkage is:

$$\varepsilon_V = 1 - (1-\varepsilon_x)(1-\varepsilon_y)(1-\varepsilon_z)$$

#### Shrinkage-density relation along the cycle

During sintering, density rises as the compact shrinks. At any moment, relative density relates to instantaneous linear shrinkage as:

$$\rho(t) = \frac{\rho_g}{\left(1-\varepsilon_L(t)\right)^{3}}$$

This lets dilatometry data (shrinkage versus temperature) be converted to density versus temperature, which is the input needed for the Master Sintering Curve and continuum model calibration.

### Prediction Methods

```mermaid
flowchart TD
    A[Define part, powder, binder, furnace cycle] --> B{Required accuracy?}
    B -- Coarse, simple geometry --> C[Analytical density-based scale factor]
    B -- Moderate --> D[Empirical per-axis calibration from coupons]
    B -- High, complex geometry --> E[Continuum FE sintering simulation]
    C --> F[Apply uniform or per-axis scaling to CAD]
    D --> F
    E --> G[Predict distorted shape and shrinkage field]
    G --> H[Invert or iterate to compute compensated CAD geometry]
    H --> F
    F --> I[Print, debind, sinter]
    I --> J[Measure by CMM or scanning]
    J --> K{Within tolerance?}
    K -- No --> L[Update calibration, supports, orientation, cycle]
    L --> B
    K -- Yes --> M[Release process window and document]
```

#### Level 1: Analytical scaling

Use the density-based relations above with measured green density and expected final density. This is quick and works for simple, compact shapes with good support, but it neglects anisotropy, gravity, friction, and gradients, so it is typically accurate to a few tenths of a percent at best on an isotropic compact and worse on complex shapes.

#### Level 2: Empirical per-axis calibration

Print and sinter calibration coupons, such as cubes, bars, and stepped blocks, in the orientation and furnace position that production parts will use. Measure green (after cure) and sintered dimensions and compute:

$$S_i = \frac{L_{i,\text{green}}}{L_{i,\text{sintered}}}$$

For a reliable calibration:

- Use at least several coupons per condition, and place them across the build box and furnace load to capture position effects.
- Measure green dimensions after cure and before debinding, since green parts are fragile, using non-contact methods where possible.
- Account for the fact that dimension-dependent effects exist: small features and thin walls often shrink differently from bulk dimensions. [Inference] A pure linear scale factor can leave residual errors that grow with feature size or vary between features, so a dimension-dependent correction (scale plus offset) is sometimes fitted.

A two-parameter linear model for each axis is:

$$L_{\text{sintered}} = \frac{L_{\text{green}}}{S_i} + \delta_i$$

with $\delta_i$ a constant offset capturing edge effects and surface layer behavior. Fit $S_i$ and $\delta_i$ by regression across several sizes of coupon.

#### Level 3: Dilatometry-based prediction of the thermal path

Dilatometry measures length change of a small sample versus temperature and time during the actual cycle. It provides:

- the onset temperature of shrinkage,
- total shrinkage in the dilatometer direction,
- shrinkage rate, which correlates with distortion risk, and
- a data set from which sintering kinetics can be extracted.

The **Master Sintering Curve (MSC)** collapses density data from different heating schedules onto a single curve when one mechanism dominates. With apparent activation energy $Q$, the work of sintering is:

$$\Theta(t,T(t)) = \int_{0}^{t} \frac{1}{T}\exp\left(-\frac{Q}{RT}\right)dt$$

and density becomes a function of $\ln\Theta$ alone. Once fitted, the MSC predicts density, and therefore shrinkage, for a new time-temperature schedule. [Inference] Its accuracy depends on a single dominant mechanism and grain size being a function of density only, so it can fail when liquid forms, when atmosphere changes between runs, or when heating rate changes the mechanism.

#### Level 4: Continuum finite element simulation

Part-scale prediction of shrinkage and distortion commonly uses the **Skorohod–Olevsky Viscous Sintering (SOVS)** model. The porous body is treated as a compressible, viscous material whose constitutive law is:

$$\sigma_{ij} = 2\eta_0\left[\varphi\,\dot{e}_{ij} + \left(\psi - \tfrac{1}{3}\varphi\right)\dot{e}\,\delta_{ij}\right] + P_L\,\delta_{ij}$$

where $\sigma_{ij}$ is the Cauchy stress, $\dot{e}_{ij}$ the strain rate tensor, $\dot{e}$ its trace (the volumetric strain rate), $\eta_0$ the shear viscosity of the fully dense material, $\varphi$ and $\psi$ the normalized shear and bulk viscosity functions of porosity, $P_L$ the sintering stress, and $\delta_{ij}$ the Kronecker delta.

Common functional forms for the normalized moduli (for a porosity $\theta = 1-\rho$) are:

$$\varphi = (1-\theta)^{2}, \qquad \psi = \frac{2}{3}\frac{(1-\theta)^{3}}{\theta}$$

and a representative sintering stress for a packing of spheres of radius $a$ is:

$$P_L = \frac{3\,\gamma_{sv}}{a}\,(1-\theta)^{2}$$

[Inference] These forms are widely used in the literature but are not universal. Different porosity-dependence functions exist, and the prefactors are usually fitted from experiments rather than taken from first principles.

The simulation workflow consists of:

1. Calibrate viscosity (including its temperature and grain-size dependence), sintering stress, and grain growth from dilatometry and from sinter-forging or beam-bending (cantilever sagging) tests.
2. Build the finite element mesh of the part, supports, and setter, and assign contact friction between part and setter.
3. Apply gravity as a body force and the measured temperature history as a boundary condition (or couple a thermal solve to capture gradients).
4. Solve for the evolution of density, displacement, and stress.
5. Compare the predicted final shape with the measured shape on validation coupons.

Beam-bending tests are especially informative for sagging, because the deflection rate of a loaded beam directly yields viscosity. For a simply supported beam of span $L$, width $b$, and thickness $h$, with a central load $F$, a Newtonian-viscous analogy to elastic bending gives a mid-span deflection rate of:

$$\dot{\delta} = \frac{F\,L^{3}}{4\,\eta_{\text{eff}}\,b\,h^{3}}$$

where $\eta_{\text{eff}}$ is an effective uniaxial viscosity of the porous compact. [Inference] This analogy neglects shear deformation and the densification occurring simultaneously, so it is best used for relative comparisons or as an initial guess for parameter fitting.

#### Level 5: Compensation and iteration

Given a predicted distorted shape, the **compensated geometry** is computed so that the sintered result matches the nominal CAD. Common approaches include:

- **Inverse mapping.** Apply the negative of the predicted displacement field to the nominal geometry, then re-run the simulation.
- **Iterative morphing.** Repeat: simulate, measure deviation from nominal, morph the input geometry by a fraction of the negative deviation, and repeat until convergence.

$$X_{k+1} = X_{k} - \lambda\,(x_{\text{sim},k} - X_{\text{nominal}})$$

where $X_k$ is the input surface at iteration $k$, $x_{\text{sim},k}$ is the simulated sintered surface, and $\lambda \in (0,1]$ is a relaxation factor that improves stability. Compensation is generally valid only for the same powder, binder, setter, support, orientation, and thermal cycle used for calibration.

#### Comparison of methods

| Method | Inputs | Captures | Misses | Typical use |
| --- | --- | --- | --- | --- |
| Analytical scaling | Green and final density | Isotropic volumetric shrinkage | Anisotropy, gravity, friction | Early estimate, simple compacts |
| Empirical per-axis calibration | Coupon measurements | Anisotropy, process-specific bias | Geometry-specific distortion | Production scaling for families of parts |
| Master Sintering Curve | Dilatometry at several heating rates | Density versus thermal history | Spatial effects, mechanism changes | Cycle optimization |
| Continuum FE (SOVS) | Calibrated viscosity, sintering stress, friction | Sagging, warping, density gradients | Parameter uncertainty, microstructure details | Complex or large parts, support design |
| Data-driven or machine-learning models | Historical build and metrology data | Complex empirical correlations | Extrapolation beyond training data | Process-specific refinement. [Inference] Requires substantial, consistent data. |

### Sources of Distortion

| Source | Mechanism | Typical manifestation |
| --- | --- | --- |
| Gravity and creep | Soft compact deforms under self-weight at temperature | Sagging of overhangs and long spans, bowing of thin plates |
| Setter friction | Base resists lateral shrinkage, generating shear | Elephant foot, warping, cracking in extreme cases |
| Density gradients | Non-uniform green density gives non-uniform shrinkage | Warping, dimensional scatter |
| Thermal gradients | Thick sections lag thin ones | Differential shrinkage, curvature |
| Binder distribution | Binder-rich and binder-lean zones | Local shrinkage differences |
| Debinding residue | Uneven burnout leaves uneven carbon | Local sintering behavior differences |
| Chemical reaction with setter | Part bonds to or reacts with the setter | Surface damage, sticking, tearing on cooling |
| Liquid phase excess | Too much liquid in supersolidus or liquid-phase sintering | Slumping, loss of shape |

#### Gravity sag estimate

For a rectangular cantilever overhang of length $\ell$ and thickness $h$ in the sintering regime, treated as a viscous beam under self-weight, the tip deflection rate scales as:

$$\dot{\delta}_{tip} \propto \frac{\rho_s\,g\,\ell^{4}}{\eta_{\text{eff}}\,h^{2}}$$

with $g$ the gravitational acceleration. Sag rate rises with the fourth power of overhang length and falls with the square of thickness, which explains why long thin overhangs are the first features to fail and why supports under overhangs are essential beyond a modest length. [Inference] The exact exponent and prefactor depend on boundary conditions and on how viscosity evolves as the part densifies.

Viscosity decreases sharply with temperature, because sintering is thermally activated, and increases with density. A rough relation for the effective viscosity of a porous compact is:

$$\eta_{\text{eff}} \approx \eta_0(T)\,\varphi(\theta)$$

so most sag occurs near the end of the ramp and during the hold, when temperature is high but density has not yet risen enough to stiffen the compact.

#### Friction-induced distortion

If a part of base length $L_b$ shrinks by a free strain $\varepsilon$ while its base is held by friction coefficient $\mu_f$ against the setter, the frictional force per unit width that must be overcome scales as:

$$F_f \approx \mu_f\,m\,g$$

where $m$ is the supported mass. The force is small relative to the viscous resistance of a thin or low-viscosity compact only when $\mu_f$ is small. When the compact is stiff (early in the cycle or in large cross-sections), friction can restrain the base, leading to differential shrinkage between base and top. Reducing friction is the primary countermeasure.

### Setter Design

#### Functions of a setter

A setter must:

1. **Support** the part against gravity without introducing local deformation.
2. **Allow free lateral motion** as the part shrinks, with low friction.
3. **Remain chemically inert** to the part and furnace atmosphere.
4. **Maintain flatness** over repeated thermal cycles.
5. **Conduct and radiate heat** in a way that does not create strong thermal gradients.
6. **Resist thermal shock** and handle repeated cycling.

#### Setter materials

| Material | Strengths | Limitations | Representative use |
| --- | --- | --- | --- |
| High-purity alumina ($\text{Al}_2\text{O}_3$) | Chemically stable with many steels and ceramics, widely available, good high-temperature strength | Thermal shock sensitivity, can react with alloys containing strong oxide formers (Ti, Al, Zr) at temperature | Stainless steels, low-alloy steels, copper |
| Zirconia ($\text{ZrO}_2$, often stabilized) | Higher chemical inertness for many metals, high refractoriness | Cost, thermal conductivity lower, phase stability matters | Higher-temperature or more reactive alloys |
| Yttria or yttria-coated ceramics | Very stable with reactive metals | Expensive, coatings can wear | Titanium alloys, nickel superalloys |
| Silicon carbide, silicon nitride | High thermal conductivity, good shock resistance | May react with metals at temperature, may oxidize in air | Specific furnace and alloy combinations |
| Boron nitride (plate or coating) | Low friction, release behavior | Oxidizes in air at high temperature, mechanical weakness | Parting layer or coating in inert, vacuum, or reducing atmospheres |
| Graphite | Low friction, high thermal conductivity, machinable | Carbon pickup by many metals | Carbon-tolerant materials in vacuum or inert furnaces |
| Molybdenum, tungsten | Stable in hydrogen and vacuum, high strength at temperature | Can react with some alloys, oxidize if exposed hot to air | Refractory furnaces, tungsten alloys |

Selection follows chemical compatibility first, then thermal properties, then cost. [Inference] Compatibility charts are a starting point, and each part-setter-atmosphere combination should be verified by a trial run, since impurities and oxide films change reaction behavior.

#### Surface conditions and release layers

- **Smooth, flat, ground surfaces** reduce friction and mechanical interlocking with the part's rough surface. Roughness of the setter should be considered relative to powder particle size, since protrusions comparable to particle size can mechanically lock the base.
- **Ceramic release powder** (alumina, zirconia, yttria) spread as a thin layer acts like "ball bearings" between part and setter. Coarse, rounded powders with high melting points work best. A fine release powder can sinter to the part or setter, and coarse powder can print through into the part's underside.
- **Release coatings** (boron nitride spray or slurry, yttria wash) prevent bonding and reaction. Coatings need to be re-applied and checked between cycles.
- **Textured or grooved setters** reduce contact area, but must not create stress concentrators or print-through that exceed tolerance.

#### Friction estimate

A bound for the friction force on a part of mass $m$ resting on a setter:

$$F_{\mu} = \mu_f\,m\,g$$

For a stainless steel part with $m = 0.5$ kg and $\mu_f = 0.4$ (illustrative for bare ceramic contact), $F_{\mu} \approx 2$ N. With a ceramic release layer reducing the effective $\mu_f$ to about 0.1, $F_{\mu} \approx 0.5$ N. [Inference] Friction coefficients at sintering temperature are poorly characterized and depend on surface roughness, chemistry, and sintering-induced bonding. They are commonly estimated through inclined-plane or push tests at temperature, or fitted from simulation against measured distortion.

#### Setter geometry

| Feature | Design guidance |
| --- | --- |
| Flatness | Maintain flatness well below the part tolerance, since the setter surface imprints onto the part. Check for warpage after repeated cycles. |
| Thickness | Thick enough to resist sag between furnace supports and to avoid warping, but thin enough to limit thermal mass and lag. |
| Support span | Support the setter near its edges and at intermediate points so that it does not bow under load. Verify beam sag of the setter itself at peak temperature. |
| Edges and corners | Chamfer or radius edges to reduce chipping and thermal-shock cracking. |
| Venting | For large flat parts, leave gas paths beneath the part so binder products can escape and so the part does not sit on a sealed surface that traps gas. |
| Profiled (cradle) setters | Match the part's underside contour to support curved or inclined surfaces. The cradle surface must still permit sliding, so it is typically shaped to follow the part's shrinkage path rather than its green shape. |

#### Profiled setters and shrinkage compensation of the setter

Because the part shrinks and a cradle does not, a cradle machined to the green contour supports the part correctly only at the start. A cradle sized to the final (sintered) contour supports it only at the end. Practical designs either use:

- **Low-friction flat setters with distributed sinter supports**, or
- **Cradles scaled to an intermediate contour**, or
- **Cradles made from the same powder and shrinking at a similar rate** (sometimes printed in the same build or from the same material in a pre-sintered state with matched shrinkage), so the support and part shrink together.

The last option removes relative sliding and friction, but only works if the support's shrinkage curve closely matches the part's.

### Sinter Support Design

#### Support types

| Support type | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Printed same-material supports | Supports printed in the same build as the part | Shrinks with part, no thermal mismatch | Must be removed after sintering, leaves witness marks |
| Printed ceramic or sacrificial supports | Supports in a different material (for example ceramic) printed or placed separately | No bonding, easy removal | Shrinkage mismatch, requires a separate process |
| Machined ceramic supports and fixtures | Reusable ceramic blocks, rods, or cradles | Reusable, stable | Do not shrink, so relative motion and friction need management |
| Powder bed support | Part sintered while partly embedded in ceramic powder | Distributes support evenly | Powder can sinter to the part or contaminate it, and the powder bed is difficult to clean |
| Break-away tabs and ribs | Thin, designed features connecting part to a setter | Simple | Local stress, scarring after removal |

#### Support placement principles

1. Support the **center of mass** of every region and the **ends of any overhang** beyond a critical length.
2. Support **thin, flat, and long** sections along their length to prevent bowing.
3. Prefer **many small, distributed contacts** over few large ones to limit local friction and thermal shielding.
4. Keep supports **short and rigid**, because tall supports can buckle or rock.
5. Use **breakaway geometry** (narrow, tapered contacts) where supports must be removed.
6. Maintain **line of sight** to heating elements where possible, since shielding by supports and setters creates thermal lag.
7. Provide **sliding clearance** so that the part's base can contract without catching on supports.

#### Critical overhang length

A rule of thumb for the maximum unsupported overhang length is derived from the beam sag scaling. If $\delta_{allow}$ is the allowable sag and the beam behaves as a viscous cantilever:

$$\ell_{crit} \propto \left(\frac{\delta_{allow}\,\eta_{\text{eff}}\,h^{2}}{\rho_s\,g\,t_{hold}}\right)^{1/4}$$

where $t_{hold}$ is the time at temperature when the compact is soft. [Inference] Because of the strong temperature dependence of $\eta_{\text{eff}}$, the practical limit is highly sensitive to the peak temperature, with a few tens of degrees changing the permissible overhang substantially. Vendor design guides give typical allowable overhang lengths and thicknesses by material, and should be checked for the specific system.

### Part Design and Orientation for Shrinkage

- **Orientation.** Place the largest flat face on the setter, or orient the part so that long features lie in the plane of the setter and are supported. Orientation also changes which axis aligns with the build direction, and therefore which scale factor applies to which feature.
- **Uniform wall thickness.** Uniform sections heat and densify at similar rates. Thick-thin transitions drive differential shrinkage, so gradual tapers and ribbing are preferred.
- **Avoid large flat thin plates.** They warp readily. Add ribs, corrugations, or break the plate into smaller panels where possible.
- **Hollow sections and lattices.** Reduce mass and thermal lag, and include powder-escape holes so that trapped powder does not sinter to the part. Lattice struts have size-dependent shrinkage, and compensation may require a feature-size correction.
- **Fillets and radii.** Round sharp internal corners to reduce stress concentration and local density variation.
- **Datum features.** Include machining allowance on critical surfaces, because final dimensional accuracy often relies on post-sinter machining, grinding, or sizing.
- **Nesting.** Position parts in the build box and furnace to reduce position-dependent density and temperature variation. Keep the same layout when applying a calibrated scale factor.

### Process Variables Affecting Shrinkage

| Variable | Effect on shrinkage and dimensional stability |
| --- | --- |
| Powder size distribution and morphology | Governs packing and green density, and so scale factor |
| Layer thickness and spreading | Affects green density and anisotropy |
| Binder saturation and drying | Alters green density, binder distribution, and green strength |
| Cure completeness | Influences green dimensional change and handling damage |
| Debinding profile and atmosphere | Affects residual carbon and shrinkage onset |
| Peak temperature and hold time | Primary control of final density and total shrinkage |
| Heating rate | Changes the dominant mechanism and thermal gradients |
| Atmosphere | Affects oxide reduction, pore gas, and final-stage densification |
| Powder reuse | Changes flow and packing, shifting green density over time |
| Furnace position and load | Introduces temperature variation across a batch |

### Calibration Procedure

1. **Define the process window.** Fix powder lot (or controlled blend), binder, print parameters, cure, debinding, sintering cycle, setter, and release layer.
2. **Design coupons.** Include a large cube, a long bar in each axis, stepped blocks of several thicknesses, and a thin wall or plate. Include an overhang or bridge feature if the sag will be calibrated.
3. **Print in production orientations and positions** across the build box.
4. **Measure green dimensions** after cure with calipers or optical scanning. Measure mass to compute green density.
5. **Sinter** in a representative furnace load, with witness coupons placed at several locations.
6. **Measure sintered dimensions, density (Archimedes with sealing if open porosity remains), and distortion** (flatness, sag).
7. **Fit** per-axis scale factors and offsets, and quantify scatter (standard deviation and range).
8. **Validate** with a geometry not used in the calibration, then adjust.
9. **Control.** Re-check periodically and after any change in powder lot, binder lot, furnace maintenance, setter replacement, or cycle.

The tolerance achievable is limited by the scatter. If the standard deviation of the shrinkage scale factor is $\sigma_S$, the one-sigma dimensional uncertainty on a feature of length $L$ is approximately $L\,\sigma_S/S$. Reducing $\sigma_S$ through tighter control of green density and thermal uniformity is usually more productive than refining the mean value.

### Metrology

- **Green dimensions.** Optical scanning or non-contact measurement is preferred, since contact can damage fragile parts.
- **Sintered dimensions.** Coordinate measuring machine (CMM) for datums and critical features, optical or structured-light scanning for freeform surfaces, and CT where internal features matter.
- **Density.** Archimedes' method (for example ASTM B962), with sealing or impregnation when surface-connected porosity exists. Geometric density from mass and volume as a check.
- **Flatness and warpage.** Surface scan or CMM on a reference plane, reported as peak-to-valley deviation.
- **Comparison to nominal.** Best-fit alignment (for example, iterative closest point) followed by color-deviation maps and per-feature reports.

Alignment choice affects reported deviation. Aligning to datums mimics the functional condition, while best-fit alignment hides uniform offsets. State the alignment method with any deviation result.

### Defects and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Parts uniformly too small or large | Scale factor from wrong green or final density | Recalibrate with coupons, use skeleton density with binder correction |
| Z dimension error differs from XY error | Anisotropic shrinkage | Apply per-axis scale factors |
| Sagging overhangs | Overhang beyond critical length, temperature too high | Add supports, lower temperature or hold, reorient, thicken |
| Bowed or warped plates | Density or thermal gradients, friction | Add ribs, slower heating, low-friction setter, flatter setter |
| Elephant foot (wider base) | Friction at the setter | Release layer, smoother setter, ceramic powder bed |
| Cracking at the base | High friction restraining shrinkage | Reduce friction, shorten base contact, use cradle with matched shrinkage |
| Part stuck to setter | Chemical reaction or sintering of release powder | Change setter material or coating, use coarser release powder |
| Surface roughness or print-through on the underside | Coarse release powder or textured setter | Finer or smoother release layer, add machining allowance |
| Large part-to-part scatter | Furnace non-uniformity, powder reuse drift | Temperature survey, load layout control, powder blending schedule |
| Small features oversized or undersized | Size-dependent shrinkage | Feature-dependent correction (scale plus offset) |
| Warped setter | Thermal cycling, unsupported span | Replace, support better, increase thickness |
| Simulation does not match measurement | Poorly calibrated viscosity, friction, or grain growth | Recalibrate from beam-bending and dilatometry, validate with coupons |

### Practical Examples

**Example**

*Per-axis scale factors and compensated CAD dimensions.* This script computes scale factors from measured green and sintered coupon dimensions and applies them to a nominal part.

```python
import numpy as np

def scale_factors(green_mm, sintered_mm):
    """Per-axis S = L_green / L_sintered, from mean of repeated coupons."""
    g = np.mean(np.asarray(green_mm, dtype=float), axis=0)
    s = np.mean(np.asarray(sintered_mm, dtype=float), axis=0)
    return g / s

def compensated_dims(nominal_mm, S):
    return np.asarray(nominal_mm, dtype=float) * S

# Rows: coupons. Columns: X, Y, Z (illustrative measurements).
green = [[50.40, 50.38, 50.52],
         [50.35, 50.42, 50.49],
         [50.41, 50.37, 50.55]]
sint  = [[41.30, 41.28, 41.05],
         [41.27, 41.33, 41.01],
         [41.31, 41.26, 41.08]]

S = scale_factors(green, sint)
print("S (X, Y, Z):", np.round(S, 4))
print("Compensated 30 x 20 x 10 mm part:",
      np.round(compensated_dims([30, 20, 10], S), 3))
```

**Output**



```
S (X, Y, Z): [1.2209 1.2214 1.2305]
Compensated 30 x 20 x 10 mm part: [36.627 24.428 12.305]
```

The Z axis scale factor is about 0.8 % higher than XY in this illustrative data set, so a single isotropic factor would leave a Z error of that order. Whether Z shrinks more or less than XY depends on the powder, binder, and process, so only measured values should be used.

**Example**

*Density-based shrinkage with binder correction and sensitivity.* This script computes the isotropic scale factor and its propagated uncertainty.

```python
import numpy as np

def skeleton_density(rho_green_measured, w_binder):
    """Relative density of the metal skeleton after binder removal."""
    return rho_green_measured * (1.0 - w_binder)

def scale_factor(rho_g, rho_s):
    return (rho_s / rho_g) ** (1.0 / 3.0)

def scale_uncertainty(rho_g, rho_s, d_rho_g, d_rho_s):
    """First-order propagation: dS/S = (1/3)(d_rho_s/rho_s - d_rho_g/rho_g),
    combined here in quadrature for independent errors."""
    S = scale_factor(rho_g, rho_s)
    rel = np.sqrt((d_rho_s / (3 * rho_s)) ** 2 + (d_rho_g / (3 * rho_g)) ** 2)
    return S, S * rel

rho_g = skeleton_density(0.570, 0.02)
S, dS = scale_uncertainty(rho_g, 0.985, d_rho_g=0.005, d_rho_s=0.003)
print(f"skeleton green density = {rho_g:.4f}")
print(f"S = {S:.4f} +/- {dS:.4f}")
print(f"Uncertainty on a 100 mm feature = +/- {100*dS:.2f} mm (before rounding S)")
```

**Output**



```
skeleton green density = 0.5586
S = 1.2084 +/- 0.0036
Uncertainty on a 100 mm feature = +/- 0.36 mm (before rounding S)
```

A green-density uncertainty of about 0.9 % (0.005 on 0.559) dominates the scale uncertainty here, which illustrates why green density control matters for accuracy.

**Example**

*Viscosity from a beam-bending (sag) test.* Inverting the viscous-beam relation gives an effective viscosity from the measured mid-span deflection rate.

```python
import numpy as np

def eta_eff_from_beam(F_N, L_m, b_m, h_m, ddelta_dt_m_per_s):
    """Effective uniaxial viscosity (Pa s) from the viscous analogy of
    central-load bending: ddelta/dt = F L^3 / (4 eta b h^3)."""
    return F_N * L_m**3 / (4.0 * b_m * h_m**3 * ddelta_dt_m_per_s)

# Illustrative: self-weight load of a beam sintered on two supports.
rho, g = 4400.0, 9.81          # kg/m^3 (porous compact), m/s^2
L, b, h = 0.040, 0.010, 0.003  # span, width, thickness (m)
m = rho * L * b * h
F = m * g                      # equivalent central load (self-weight, simplified)
rate = 2.0e-6                  # measured mid-span deflection rate (m/s)

eta = eta_eff_from_beam(F, L, b, h, rate)
print(f"Equivalent central load = {F:.3f} N")
print(f"eta_eff ~ {eta:.2e} Pa s")
```

**Output**



```
Equivalent central load = 0.052 N
eta_eff ~ 7.35e+09 Pa s
```

This is a screening estimate only. Treating self-weight as an equivalent central load and neglecting concurrent densification limit its accuracy, so the value is best used as a starting guess for fitting a finite element model against measured sag.

**Example**

*Iterative compensation loop (conceptual).* The loop below shows the structure of an iterative geometry compensation using a simulation or measurement function.

```python
import numpy as np

def compensate(X_nominal, simulate, lam=0.7, tol=0.02, max_iter=8):
    """X_nominal: (N, 3) nominal surface points.
    simulate(X_input) -> (N, 3) predicted sintered positions of the same points.
    Returns compensated input geometry after iterative correction."""
    X = X_nominal.copy()
    for k in range(max_iter):
        x_sim = simulate(X)
        err = x_sim - X_nominal
        rms = np.sqrt(np.mean(np.sum(err**2, axis=1)))
        print(f"iter {k}: RMS deviation = {rms:.4f} mm")
        if rms < tol:
            break
        X = X - lam * err
    return X

# Toy model: uniform shrink by 1/1.22 plus a gravity sag in Z proportional to x^2.
def simulate(X):
    S = 1.22
    out = X / S
    out[:, 2] -= 2e-4 * out[:, 0] ** 2
    return out

rng = np.random.default_rng(0)
nominal = rng.uniform(0, 30, size=(500, 3))
comp = compensate(nominal, simulate)
```

**Output**

The deviation falls geometrically with each iteration, since each pass removes a fraction $\lambda$ of the residual. In this toy model the nonlinearity is weak, so convergence takes a few iterations. In practice the simulation is expensive and nonlinear, so the number of iterations is limited and each iteration is validated against measured parts.

**Key Points**

- Isotropic shrinkage follows $S = (\rho_s/\rho_g)^{1/3}$, and green density uniformity from build to build is a primary accuracy lever, since $\delta S/S = \tfrac{1}{3}(\delta\rho_s/\rho_s - \delta\rho_g/\rho_g)$.
- Real parts shrink anisotropically, so production scaling uses per-axis factors (and sometimes feature-size offsets) calibrated from coupons in production orientations and furnace positions.
- Gravity sag scales roughly with $\ell^{4}/h^{2}$ and with the inverse of viscosity, so overhang length, thickness, peak temperature, and hold time control it strongly.
- Setter design minimizes friction (smooth, flat, chemically inert surfaces with ceramic release layers or matched-shrinkage supports) and avoids thermal shielding and gas trapping.
- Finite element simulation with the SOVS model predicts distortion and supports compensation, but its accuracy rests on calibrated viscosity, sintering stress, and friction, and it must be validated against measured parts.

**Conclusion**

Shrinkage prediction and setter design determine whether a binder-jetted part leaves the furnace in the intended shape. Isotropic density-based scaling gives a first estimate, empirical per-axis calibration captures process-specific anisotropy, and continuum simulation addresses the geometry-specific distortion from gravity, friction, and thermal gradients. Setters and sinter supports must supply low-friction, chemically stable, flat support while letting the part shrink freely. Because powder, binder, furnace, and geometry interact, any compensation strategy is valid only within the process window in which it was calibrated, and it should be verified with witness coupons and metrology and re-established whenever the process changes.

**Related Topics**

- Master Sintering Curve construction from dilatometry
- Skorohod–Olevsky viscous sintering model calibration
- Sinter-forging and beam-bending tests for viscosity measurement
- Powder packing, green density control, and spreading
- Furnace temperature uniformity surveys and load layout
- Geometry compensation algorithms and software workflows
- Release layers, ceramic powders, and setter coatings for reactive alloys
- Design guidelines for binder jetting: wall thickness, overhangs, and lattices
- Post-sinter sizing, machining, and hot isostatic pressing
- Metrology and tolerance analysis of sintered parts