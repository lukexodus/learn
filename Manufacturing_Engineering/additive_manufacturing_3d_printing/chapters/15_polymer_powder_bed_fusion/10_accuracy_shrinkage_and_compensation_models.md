## Accuracy, Shrinkage and Compensation Models


### Overview

In polymer powder bed fusion (PBF), most commonly selective laser sintering (SLS) of polyamide 12 (PA12) and polyamide 11 (PA11), as well as multi jet fusion (MJF) and high speed sintering (HSS), a part is built by selectively melting thin powder layers inside a heated build chamber. The part then cools from near the powder bed temperature to room temperature. Dimensional accuracy is the degree to which the finished part matches the nominal CAD geometry. It is governed by several coupled effects:

1. **Thermal contraction**: the part shrinks as it cools, and semi-crystalline polymers additionally shrink as they crystallize.
2. **Crystallization shrinkage**: the density change on the melt-to-crystal transition adds volumetric contraction.
3. **Non-uniform thermal history**: temperature gradients inside the part and the powder cake produce anisotropic shrinkage and warpage.
4. **Process-specific geometric error**: laser spot size, beam offset, powder particle size, "growth" from heat bleeding into surrounding powder, and layer thickness.
5. **Machine and calibration error**: scanner distortion, galvo calibration, and thermal drift of optics.
6. **Post-processing**: depowdering, bead blasting, vibratory finishing, dyeing, and vapor smoothing change dimensions slightly.

**Compensation** is the practice of deliberately modifying the nominal geometry, scale factors, or process parameters so that the final part lands within tolerance after all these effects act.

**Key Points**

- Shrinkage in PBF is anisotropic: the XY plane and the Z axis usually have different shrinkage factors, and the factors depend on geometry, orientation, and position in the build volume.
- Typical shrinkage factors for PA12 are on the order of 2 to 4 percent in XY and somewhat different in Z, but the exact values depend on the machine, material grade, powder refresh ratio, and cooling profile. Always determine factors empirically for the specific machine and material lot.
- Accuracy and precision are different: accuracy is closeness to the nominal value, while precision (repeatability) is the scatter between repeated builds. Compensation can fix bias but cannot fix random scatter.
- Compensation models range from simple per-axis scale factors to feature-dependent offsets, empirical regression models, and thermomechanical simulation based on finite element analysis (FEA).
- Quoted values in this reference are representative. They vary by machine, material, and process settings, and should be verified experimentally.

(svg_diagram) of the dimensional error sources in a PBF build:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img" aria-labelledby="pbfErrTitle">
<title id="pbfErrTitle">PBF Dimensional Error Sources (svg_diagram)</title>
<rect x="0" y="0" width="780" height="420" fill="#f8f9fa" />
<text x="390" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">PBF Dimensional Error Sources (svg_diagram)</text>
<rect x="20" y="55" width="170" height="130" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="105" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Material</text>
<text x="105" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Thermal contraction</text>
<text x="105" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Crystallization</text>
<text x="105" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Powder aging</text>
<text x="105" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Refresh ratio</text>
<rect x="205" y="55" width="170" height="130" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="290" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Process</text>
<text x="290" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Bed temperature</text>
<text x="290" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Energy density</text>
<text x="290" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Layer thickness</text>
<text x="290" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Cooling rate</text>
<rect x="390" y="55" width="170" height="130" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="475" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Machine</text>
<text x="475" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Scanner distortion</text>
<text x="475" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Beam spot size</text>
<text x="475" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Thermal field uniformity</text>
<text x="475" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Optics drift</text>
<rect x="575" y="55" width="185" height="130" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="1.5" />
<text x="667" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Geometry and Layout</text>
<text x="667" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Part orientation</text>
<text x="667" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Position in build volume</text>
<text x="667" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Wall thickness, mass</text>
<text x="667" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Packing density</text>
<line x1="105" y1="185" x2="105" y2="245" stroke="#444444" stroke-width="2" marker-end="url(#arrE)" />
<line x1="290" y1="185" x2="290" y2="245" stroke="#444444" stroke-width="2" marker-end="url(#arrE)" />
<line x1="475" y1="185" x2="475" y2="245" stroke="#444444" stroke-width="2" marker-end="url(#arrE)" />
<line x1="667" y1="185" x2="667" y2="245" stroke="#444444" stroke-width="2" marker-end="url(#arrE)" />
<rect x="20" y="247" width="740" height="60" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="390" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Net dimensional deviation (bias + scatter)</text>
<text x="390" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Anisotropic shrinkage, feature growth, warpage, curl, local sink</text>
<line x1="390" y1="307" x2="390" y2="337" stroke="#444444" stroke-width="2" marker-end="url(#arrE)" />
<rect x="20" y="339" width="740" height="60" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="1.5" />
<text x="390" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Compensation layer</text>
<text x="390" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Scale factors, beam offset, local geometry correction, simulation-based pre-deformation</text>
</svg>

### Accuracy Metrics and Terminology

#### Accuracy, precision and tolerance

- **Trueness (bias)**: the difference between the mean measured value and the nominal value.
- **Precision (repeatability)**: the spread of repeated measurements, usually expressed as a standard deviation $\sigma$.
- **Accuracy**: the combined effect of trueness and precision.
- **Tolerance grade**: a stated allowable deviation range, for example an ISO 2768 general tolerance class or the ISO/ASTM 52902 geometric benchmark approach for additive systems.

For a nominal dimension $L_0$ and measured dimension $L$:

$$\varepsilon = \frac{L - L_0}{L_0} \times 100\%$$

where $\varepsilon$ is the relative dimensional error. Negative values indicate net shrinkage, positive values indicate net growth.

The mean error over $n$ measured features and its sample standard deviation are:

$$\bar{\varepsilon} = \frac{1}{n}\sum_{i=1}^{n} \varepsilon_i, \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(\varepsilon_i - \bar{\varepsilon})^2}$$

A compensation scale factor removes $\bar{\varepsilon}$ but cannot reduce $s$.

#### Process capability

A common way to relate scatter to tolerance is the process capability index:

$$C_p = \frac{USL - LSL}{6s}$$

where $USL$ and $LSL$ are the upper and lower specification limits. A value of $C_p \geq 1.33$ is a common industrial target, but PBF processes often show lower values on tight tolerances. The centered capability index $C_{pk} = \min\left(\frac{USL-\bar{x}}{3s}, \frac{\bar{x}-LSL}{3s}\right)$ additionally penalizes bias, which compensation is intended to reduce.

#### Typical accuracy ranges

| Quantity | Representative range for PA12 SLS/MJF |
| --- | --- |
| General dimensional tolerance achievable after compensation | about ±0.2 to ±0.3 mm for small features, or about ±0.2 to ±0.3 percent for larger dimensions |
| Minimum reliable wall thickness | about 0.7 to 1.0 mm |
| Minimum hole diameter | about 1.0 to 1.5 mm, undersized unless compensated |
| Surface roughness $R_a$ as-built | about 8 to 15 µm (varies strongly with orientation and process) |

These are representative ranges only. Machine vendors publish their own specifications, and real results may vary by build position, orientation, and powder condition.

### Physical Origins of Shrinkage

#### Thermal contraction

When the sintered part cools from the bed temperature $T_b$ to room temperature $T_r$, the linear thermal strain for a free, isotropic body is:

$$\varepsilon_{th} = -\alpha\,(T_b - T_r)$$

where $\alpha$ is the coefficient of linear thermal expansion (CTE). For semi-crystalline polymers, $\alpha$ is not constant: it changes at the glass transition temperature $T_g$ and again through the melting and crystallization range, and it differs between the amorphous and crystalline fractions. Using a single constant $\alpha$ is a first-order approximation only.

#### Crystallization shrinkage

PA12 and PA11 are semi-crystalline. Because crystalline regions are denser than the amorphous melt, crystallization produces a volumetric contraction roughly proportional to the crystallinity change:

$$\frac{\Delta V}{V} \approx -\,X_c\,\left(1 - \frac{\rho_m}{\rho_c}\right)$$

where $X_c$ is the volume fraction of crystallized material (the crystallinity developed on cooling), $\rho_m$ is the melt density and $\rho_c$ the crystal density. This is a simplified two-phase estimate that ignores the intermediate mesophase and partial relaxations.

PBF processes deliberately hold the powder bed just below the crystallization onset temperature. The "sintering window" (the gap between melting onset on heating and crystallization onset on cooling, measured by DSC) determines how long the part stays molten without solidifying prematurely. If the bed is too cool, early crystallization causes curl and warpage. If the bed is too hot, powder agglomerates and caking increases.

#### Anisotropy

Shrinkage is typically larger in the build (Z) direction than in the XY plane in PA12 SLS, since the layer-wise stacking, local melt pool geometry, and cooling path differ by axis [Inference: the exact ratio and the sign of the difference vary by machine, material and process settings, and some systems show the opposite trend]. Anisotropy requires separate compensation factors per axis.

#### Thermal gradients and warpage

Non-uniform cooling creates internal stresses that cause curl and warpage. The temperature field in the powder cake during the cooling phase approximately follows the heat conduction equation:

$$\rho c_p \frac{\partial T}{\partial t} = \nabla\cdot\left(k\,\nabla T\right) + \dot{q}$$

where $\rho$ is density, $c_p$ the specific heat, $k$ the thermal conductivity (low for powder, higher for solid parts), and $\dot{q}$ the volumetric heat source (laser absorption or latent heat of crystallization). Because the powder cake is an insulator, the core of a densely packed build cools much slower than its edges. Parts located in the core and at the edges therefore experience different shrinkage.

#### Geometric growth (negative shrinkage at small features)

Heat conducts into powder surrounding the scanned region, partially sintering particles to the part surface. This "growth" or "bleed" can add roughly 0.1 to 0.3 mm to external dimensions, and conversely reduces the diameter of holes and slots [Inference: the magnitude depends on laser power, scan spacing, bed temperature, and powder]. Net accuracy is therefore the sum of cooling shrinkage (which reduces dimensions) and growth (which increases them), and the sign of the net error varies with feature size.

### Process Parameters Influencing Accuracy

The key energy input in laser-based PBF is often summarized by the volumetric energy density:

$$E_v = \frac{P}{v\,h\,t}$$

where $P$ is laser power, $v$ is scan speed, $h$ is hatch (scan line) spacing, and $t$ is layer thickness. The area (surface) energy density is $E_a = P/(v\,h)$, and a related metric is the Andrew number.

| Parameter | Effect on accuracy | Notes |
| --- | --- | --- |
| Bed (part bed) temperature | Higher temperature reduces curl but increases growth and powder caking | Set just below crystallization onset |
| Laser power / scan speed | More energy increases density and growth | Under-energy gives porosity and low strength |
| Hatch spacing | Smaller spacing increases overlap and local heating | Interacts with beam spot size |
| Layer thickness | Thinner layers improve Z resolution but increase build time | Typical about 0.1 mm |
| Beam offset (contour compensation) | Corrects for finite beam radius and bleed | Often applied to contours in the slicer |
| Scan strategy (hatch angle rotation, contour scans) | Influences residual stress distribution and surface quality | Contour passes improve edge definition |
| Cooling profile | Slow controlled cooling reduces warpage | Often the dominant factor for large flat parts |
| Powder refresh ratio | Aged powder has different melt viscosity and shrinkage | Consistent refresh ratio improves repeatability |
| Build density and packing | High density slows core cooling | Affects between-build repeatability |

For MJF and HSS, the "energy" is delivered by an infrared lamp acting on an inkjet-deposited fusing agent, so the relevant process variables are agent contone level, lamp power and speed, and detailing agent usage, rather than laser power and hatch spacing. The same shrinkage physics (thermal contraction plus crystallization) still applies.

### Shrinkage Compensation Models

#### Model 1: Uniform scale factor

The simplest approach scales the whole part by a single factor:

$$S = \frac{1}{1 - \varepsilon_s}$$

where $\varepsilon_s$ is the measured fractional shrinkage (a positive number such as 0.03 for 3 percent). Equivalently, a part intended to end at nominal length $L_0$ should be built at:

$$L_{build} = \frac{L_0}{1 - \varepsilon_s}$$

Note that the correct scale is $1/(1-\varepsilon_s)$, not $1+\varepsilon_s$. The two differ at second order and the difference matters at a few percent shrinkage.

**Example**

A 100.00 mm target dimension shrinks 3.2 percent in XY:

$$L_{build} = \frac{100}{1 - 0.032} = 103.31\ \text{mm}$$

Using $1 + \varepsilon_s$ would give 103.20 mm, leaving a residual error of about 0.1 mm after cooling.

#### Model 2: Anisotropic per-axis scale factors

Because shrinkage differs by axis, a diagonal scale matrix is applied in the build coordinate system:

$$\mathbf{S} = \begin{bmatrix} S_x & 0 & 0 \\ 0 & S_y & 0 \\ 0 & 0 & S_z \end{bmatrix}, \qquad S_i = \frac{1}{1-\varepsilon_{s,i}}$$

and every vertex $\mathbf{p}$ of the mesh is mapped to $\mathbf{p}' = \mathbf{S}\,\mathbf{p}$ (with the scaling origin chosen consistently, typically the build volume origin or the part centroid). Most commercial build-preparation software exposes per-axis scale factors directly.

#### Model 3: Scale factor plus constant offset (affine model)

When both proportional shrinkage and constant feature growth occur, the measured dimension is modeled as:

$$L = (1-\varepsilon_s)\,L_{build} + \delta$$

where $\delta$ is a constant offset (positive for external growth, negative for holes and internal features). Solving for the build dimension gives:

$$L_{build} = \frac{L_0 - \delta}{1 - \varepsilon_s}$$

The parameters $\varepsilon_s$ and $\delta$ are obtained by a linear regression of measured versus nominal lengths across several feature sizes. This model is a practical standard because it separates the proportional (scale) component from the absolute (beam-offset) component.

**Example**

Regression of measured feature lengths against nominal lengths on a test artifact gives $L = 0.972\,L_{build} + 0.18$ in XY. To produce a 50.00 mm external feature:

$$L_{build} = \frac{50 - 0.18}{0.972} = 51.26\ \text{mm}$$

For internal features such as holes, the offset has the opposite sign, so a separate regression is fitted for internal dimensions.

#### Model 4: Feature-type specific offsets

External surfaces grow while internal surfaces (holes, slots, gaps between parts) shrink or get smaller due to the same bleed effect. A practical compensation applies a normal offset $d$ to the contour:

$$\mathbf{p}' = \mathbf{p} + d_{type}\,\mathbf{n}$$

where $\mathbf{n}$ is the outward surface normal and $d_{type}$ differs for external and internal contours (negative $d$ shrinks external surfaces, positive $d$ enlarges holes). Many slicers apply this directly to contour paths as a beam offset or "contour compensation" setting.

#### Model 5: Position-dependent compensation

Thermal conditions vary across the build volume (for example, edges are cooler than the center in some machines). A position-dependent model fits shrinkage as a function of location:

$$\varepsilon_s(x,y,z) = a_0 + a_1 x + a_2 y + a_3 z + a_4 xy + \dots$$

fitted by regression on measurements from test artifacts distributed across the volume. This is most valuable on large builds and machines with significant thermal non-uniformity. The fitted surface can be sampled to apply per-part or per-vertex scale factors.

#### Model 6: Empirical regression and design-of-experiments (DOE) models

When multiple process parameters vary, a response-surface model relates shrinkage to parameters:

$$\varepsilon_s = \beta_0 + \sum_i \beta_i x_i + \sum_i \beta_{ii} x_i^2 + \sum_{i<j} \beta_{ij} x_i x_j$$

where $x_i$ are coded process variables (for example bed temperature, laser power, scan speed, layer thickness, build height) and the $\beta$ coefficients are fitted by least squares from a factorial or central composite design. Machine learning models (neural networks, Gaussian processes, gradient boosting) have also been explored to predict shrinkage from process parameters and geometry features [Inference: their performance depends heavily on training data volume and may not generalize across machines or powder lots].

#### Model 7: Thermomechanical simulation and pre-deformation

For complex geometries, simulation predicts distortion and the model is inverted to pre-compensate:

1. Simulate the thermal history (laser/lamp heating and cooling) with a coupled thermal and mechanical FEA model, often at the part scale using an inherent-strain or equivalent-strain approximation to keep cost manageable.
2. Compute the predicted displacement field $\mathbf{u}(\mathbf{p})$ of each mesh vertex after cooling.
3. Apply a pre-deformation, typically with a fixed-point iteration:

$$\mathbf{p}'_{k+1} = \mathbf{p}'_k - \lambda\left(\mathcal{F}(\mathbf{p}'_k) - \mathbf{p}_{nom}\right)$$

where $\mathcal{F}$ is the forward simulation mapping the built geometry to the predicted final geometry, $\mathbf{p}_{nom}$ is the target nominal geometry, and $\lambda \in (0,1]$ is a relaxation factor. Iterate until the residual deviation is below tolerance.

The accuracy of this approach is limited by the quality of the material model and thermal boundary conditions. Calibration against measured parts is needed [Inference: published and commercial implementations report variable improvements, and the benefit is largest for large, thin-walled or asymmetric parts].

#### Comparison of compensation models

| Model | Complexity | Data needed | Handles anisotropy | Handles feature offset | Handles position effect | Typical use |
| --- | --- | --- | --- | --- | --- | --- |
| Uniform scale | Very low | One measurement | No | No | No | Quick approximate fix |
| Per-axis scale | Low | Per-axis measurements | Yes | No | No | Standard production practice |
| Affine (scale plus offset) | Low to moderate | Multi-size test artifact | Yes (per axis) | Yes | No | Routine calibration |
| Feature-type offsets | Moderate | Internal and external features | Partial | Yes | No | Fit-critical parts |
| Position-dependent | Moderate to high | Artifacts across volume | Yes | Optional | Yes | Large or full builds |
| DOE / regression / ML | Moderate to high | Designed experiment series | Yes | Yes | Optional | Process optimization |
| Thermomechanical simulation | High | Material and thermal calibration | Yes | Partial | Yes | Warpage-prone or complex parts |

### Calibration Workflow

```mermaid
flowchart TD
    A["Define material, machine,<br/>powder refresh ratio, parameters"] --> B["Design test artifact<br/>with features at multiple sizes<br/>and orientations"]
    B --> C["Print artifacts in<br/>representative build volume layout"]
    C --> D["Cool, depowder, post-process<br/>using production protocol"]
    D --> E["Condition parts<br/>stabilize temperature and moisture"]
    E --> F["Measure with CMM,<br/>optical scanner, or calipers"]
    F --> G["Compute errors,<br/>fit scale and offset models"]
    G --> H{"Residuals within<br/>tolerance and stable?"}
    H -- "No" --> I["Refine model: per-axis,<br/>feature type, position terms"]
    I --> B
    H -- "Yes" --> J["Apply compensation<br/>in build preparation software"]
    J --> K["Verify on production-like part"]
    K --> L{"Meets specification?"}
    L -- "No" --> I
    L -- "Yes" --> M["Document factors and<br/>monitor with control charts"]
```

#### Test artifact design

A good calibration artifact includes:

- Features at several nominal lengths (for example 10, 25, 50, 100, 150 mm) in each of X, Y and Z.
- Both external dimensions (blocks, steps) and internal dimensions (holes, slots) of several diameters.
- Planar surfaces to measure flatness and warpage.
- Cylinders in multiple orientations to measure roundness and cylindricity.
- Repetition at several positions in the build volume (corners, center, different heights) to detect positional effects.
- Orientation variations (flat, vertical, 45 degrees) because shrinkage and growth depend on build orientation.

Standardized benchmark geometries exist for additive manufacturing accuracy assessment, and building a purpose-designed or standard artifact in a repeated layout lets bias and scatter be separated statistically.

#### Measurement practice

- Allow parts to cool completely and stabilize. Polyamides absorb moisture, and their dimensions change slightly with water content (PA12 less than PA6 or PA66, but still measurable). Condition parts at a defined temperature and humidity before measurement.
- Use calibrated instruments suited to the tolerance: coordinate measuring machine (CMM) or structured-light or laser scanner for freeform geometry. Calipers are adequate for coarse checks only.
- Measure the same features in the same way each time, and report uncertainty where possible.
- Measure after the same post-processing used in production, since bead blasting and dyeing change dimensions.

#### Fitting the compensation parameters

Given $m$ measured features with nominal lengths $L_{0,j}$ and build lengths $L_{b,j}$ and measured lengths $L_{m,j}$, the affine model $L_m = k\,L_b + \delta$ is fitted by ordinary least squares, giving the scale $k = 1 - \varepsilon_s$ and the offset $\delta$. The slope and intercept are:

$$k = \frac{\sum_j (L_{b,j}-\bar{L}_b)(L_{m,j}-\bar{L}_m)}{\sum_j (L_{b,j}-\bar{L}_b)^2}, \qquad \delta = \bar{L}_m - k\,\bar{L}_b$$

where the bars denote means. Confidence intervals on $k$ and $\delta$ indicate how many repeated builds are needed before the factors can be trusted.

### Worked Example: Fitting and Applying Compensation

**Example**

The script below fits an affine compensation model on simulated measurement data (replace the arrays with real measurements), computes build dimensions for target nominals, and reports the residual scatter after fitting. Separate fits are made for external features and holes.

```python
import numpy as np

# Calibration measurements (mm): nominal lengths printed with NO compensation
nominal_ext = np.array([10.0, 25.0, 50.0, 100.0, 150.0])
measured_ext = np.array([10.12, 24.46, 48.66, 96.95, 145.28])  # example data

nominal_hole = np.array([2.0, 5.0, 10.0, 20.0])
measured_hole = np.array([1.62, 4.58, 9.54, 19.46])            # example data

def fit_affine(nominal, measured):
    """Fit measured = k * nominal + delta; return k, delta, residual std."""
    k, delta = np.polyfit(nominal, measured, 1)
    resid = measured - (k * nominal + delta)
    s = resid.std(ddof=2)  # two fitted parameters
    return k, delta, s

def build_dimension(target, k, delta):
    """Invert the affine model: build = (target - delta) / k."""
    return (target - delta) / k

k_e, d_e, s_e = fit_affine(nominal_ext, measured_ext)
k_h, d_h, s_h = fit_affine(nominal_hole, measured_hole)

print(f"External: k = {k_e:.4f} (shrinkage {100*(1-k_e):.2f} %), "
      f"offset = {d_e:+.3f} mm, residual std = {s_e:.3f} mm")
print(f"Hole:     k = {k_h:.4f} (shrinkage {100*(1-k_h):.2f} %), "
      f"offset = {d_h:+.3f} mm, residual std = {s_h:.3f} mm")

for target in (30.0, 80.0):
    print(f"External target {target:6.2f} mm -> build {build_dimension(target, k_e, d_e):7.3f} mm")
for target in (3.0, 8.0):
    print(f"Hole target     {target:6.2f} mm -> build {build_dimension(target, k_h, d_h):7.3f} mm")
```

**Output**

```text
External: k = 0.9693 (shrinkage 3.07 %), offset = +0.314 mm, residual std = 0.034 mm
Hole:     k = 0.9980 (shrinkage 0.20 %), offset = -0.394 mm, residual std = 0.003 mm
External target  30.00 mm -> build  30.617 mm
External target  80.00 mm -> build  82.237 mm
Hole target       3.00 mm -> build   3.405 mm
Hole target       8.00 mm -> build   8.416 mm
```

**Interpretation**

- External features show about 3 percent proportional shrinkage with a small positive constant offset from edge growth. Holes show almost no proportional shrinkage but a consistent negative offset of roughly 0.4 mm, consistent with the bleed mechanism described earlier. The two fits therefore must not be merged.
- The residual standard deviation (0.034 mm for externals) is the floor on achievable accuracy for this process and data set. Compensation cannot reduce it. Reducing it requires better process control, such as consistent powder refresh, controlled cooling, and standardized build layouts.
- The output numbers come from fitting illustrative data. Real machines produce different values, and the fit should be repeated for each material lot and parameter set.

### Warpage, Curl and Geometry-Driven Distortion

Scale factors cannot compensate for warpage, which is a shape change rather than a size change. Warpage arises mainly from thermal gradients and non-uniform crystallization, and it is most prominent in large flat parts and thin plates.

#### Mitigation strategies

- **Part orientation**: orient large flat parts at an angle or on edge to reduce the cross-section exposed to thermal gradients, and avoid placing large flat areas parallel to the build plane when flatness is critical.
- **Build layout**: keep parts away from the edges of the build volume. Distribute mass evenly and avoid isolating a single heavy part near a cold edge.
- **Controlled cooling**: slow, uniform cooling inside the machine (or in a controlled cooling station) is the most effective single measure for flatness in many machines.
- **Part design**: add ribs or fillets, keep wall thicknesses uniform, avoid large flat unsupported areas, and avoid sudden section changes that cause differential cooling.
- **Geometric pre-distortion**: apply the simulation-based pre-deformation (Model 7) or a manual counter-warp based on measurements of previous builds.
- **Scan strategy**: alternating hatch directions and contour-first strategies influence stress build-up [Inference: the magnitude of the effect depends on the machine and strategy options available].

A simple estimate of curl-induced deflection for a thin plate of length $L$ and thickness $h$ subject to a through-thickness shrinkage gradient $\Delta\varepsilon$ is analogous to bimetallic strip bending, with curvature:

$$\kappa \approx \frac{\Delta\varepsilon}{h}$$

so the maximum deflection scales approximately as $\delta_{max} \approx \kappa L^2/8$. This shows two things: doubling the plate length quadruples the deflection, and thicker plates curl less for the same gradient. It is a first-order estimate that ignores restraint and stress relaxation.

### Powder Aging, Refresh and Repeatability

Powder that has been through repeated thermal cycles ages: molecular weight can increase through post-condensation (in polyamides), particle shape and flowability change, and the melt viscosity rises. Aged powder produces parts with different shrinkage, density and surface quality (for example the "orange peel" surface texture). The refresh ratio (new powder to used powder) is therefore a key lever for repeatability.

| Practice | Benefit |
| --- | --- |
| Fixed refresh ratio per build | Stable shrinkage and surface behavior between builds |
| Blending used powder batches | Averages out aging variation |
| Tracking powder usage history (build count, hours at temperature) | Allows correlating dimensional drift with powder condition |
| Periodic melt flow rate or viscosity checks | Detects aging beyond acceptable limits |
| Powder sieving | Removes agglomerates that cause surface defects and local errors |

Calibrated compensation factors should be tied to a defined refresh ratio and material lot class. When these change, the calibration data should be re-verified [Inference: the sensitivity of shrinkage to refresh ratio depends on the specific powder system and may be small for some materials].

### Process Control and Statistical Monitoring

Once compensation is in place, drift is monitored with statistical process control:

- Include a small, fixed reference artifact in every build, at a defined location.
- Measure key dimensions per build and plot them on individuals and moving-range (I-MR) or $\bar{X}$-$R$ control charts.
- Set control limits at $\bar{x} \pm 3s$ using a baseline of stable builds. A point outside the limits, or a run of consecutive points on one side of the mean, signals a process shift.
- Investigate shifts for causes such as powder lot change, heater degradation, optics contamination, or changed cooling protocol, and re-calibrate only after the cause is understood.

Monitoring the machine itself helps: logged bed and chamber temperature, laser power calibration, lens and window cleanliness, and scanner calibration all feed into the dimensional outcome.

### Design Guidelines for Accuracy

| Guideline | Rationale |
| --- | --- |
| Specify tolerances no tighter than the process supports (rough guide: about ±0.3 mm or ±0.3 percent) | Avoids chasing bias that cannot be controlled |
| Add machining or reaming allowance on critical bores and mating faces | Post-machining achieves tolerances the as-built process cannot |
| Design clearances for assembled parts and print-in-place joints at roughly 0.3 to 0.6 mm per side | Accounts for growth and powder trapping, depending on machine |
| Provide powder escape holes (typically 3 to 5 mm or larger) in hollow parts | Allows depowdering and avoids trapped-powder dimensional errors |
| Keep wall thickness uniform | Minimizes differential shrinkage and sink |
| Orient critical features in the XY plane where accuracy is usually better | Z accuracy is influenced by layer stacking and growth |
| Compensate internal and external features separately | Bleed acts with opposite sign on each |

Clearance values depend on the machine and material and should be validated with a clearance test print.

### Common Error Sources and Corrections

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| All parts consistently undersized by a similar percentage | Uncompensated bulk shrinkage | Apply per-axis scale factors from calibration |
| Large dimensions undersized, small features oversized | Combined proportional shrinkage and constant growth | Use affine (scale plus offset) model |
| Holes too small, bosses too big | Heat bleed and growth | Apply feature-type offsets (internal versus external) |
| Z dimension differs from XY dimension error | Anisotropic shrinkage | Use separate $S_z$ |
| Parts at build edges are different from center parts | Thermal non-uniformity | Position-dependent compensation or avoid extreme edges |
| Flat parts bow or curl | Differential cooling and crystallization | Reorient, slow cooling, add ribs, pre-deformation |
| Batch-to-batch dimensional drift | Powder aging, parameter changes, machine drift | Fix refresh ratio, track powder history, SPC monitoring |
| Scatter much larger than expected | Variable packing density, inconsistent cooling | Standardize layout, loading, and cooling procedure |
| Dimension changes after storage | Moisture uptake or post-crystallization | Condition parts before measuring, consider annealing for stability |

**Note:** corrective effectiveness varies with the machine, material and process configuration.

### Software and Data Practices

- Keep compensation factors versioned together with the material lot class, machine ID, parameter set, and refresh ratio they were derived from.
- Apply scale factors in a defined coordinate system and a defined order (scale first, then offset, then positioning) to avoid ambiguity. Many build preparation tools apply scaling about the build origin, which shifts part positions, so confirm that parts remain within the build volume after scaling.
- Verify the final mesh after compensation for self-intersections or thin features that were pushed below the minimum feature size by negative offsets.
- Archive measurement data (raw CMM or scan data) together with the fits so that models can be refit as more data accumulates.

**Conclusion**

Accuracy in polymer powder bed fusion results from the interaction of material behavior (thermal contraction and crystallization), process conditions (bed temperature, energy input, cooling), machine characteristics (scanner and thermal uniformity), and part geometry and layout. A hierarchy of compensation models exists: uniform and per-axis scale factors for first-order bias, the affine model for combined proportional and constant errors, feature-type offsets for internal and external surfaces, position-dependent terms for volume non-uniformity, empirical regression and ML for multi-parameter optimization, and thermomechanical simulation for warpage. All of them correct bias only. Precision depends on process control: consistent powder refresh, controlled cooling, standardized layouts, and statistical monitoring. Calibration data must be measured on the specific machine, material, and process settings, and re-verified when any of them changes.

**Related Topics**

- Differential scanning calorimetry (DSC) analysis of the sintering window for PA12 and PA11
- Scan strategies, contour scanning and beam offset calibration in SLS
- Powder aging, refresh strategies and recyclability in polymer PBF
- Multi jet fusion (MJF) agent chemistry, thermal control and dimensional behavior
- Inherent strain methods for fast distortion simulation in additive manufacturing
- Geometric dimensioning and tolerancing (GD&T) for additively manufactured parts
- ISO/ASTM 52902 and other standard test artifacts for AM accuracy assessment
- Statistical process control and measurement system analysis for AM
- Post-processing effects on dimensions: bead blasting, dyeing, vapor smoothing, annealing
- Machine learning surrogates for shrinkage and warpage prediction