## Design of Experiments for Parameter Development


### Overview

In metal Powder Bed Fusion (PBF), a laser or electron beam melts thin powder layers, typically 20–100 µm thick. The quality of the result depends on a large set of coupled process settings: laser power, scan speed, hatch spacing, layer thickness, beam focus, scan strategy, bed temperature, and gas flow. These settings interact, and the response to them is often nonlinear. One-factor-at-a-time (OFAT) testing cannot reveal interactions and uses many builds. **Design of Experiments (DOE)** is the statistical discipline of choosing a small, structured set of test conditions so that the effects of several factors and their interactions can be estimated together, with quantified uncertainty.

Key terms used in this reference:

- **Factor**: an input variable deliberately varied, such as laser power $P$ or scan speed $v$.
- **Level**: a specific value of a factor, for example $P = 180$ W or $220$ W.
- **Response**: a measured output, such as relative density, surface roughness, or dimensional error.
- **Main effect**: the average change in a response when one factor moves from its low to high level.
- **Interaction**: a situation in which the effect of one factor depends on the level of another.
- **Process window**: the region of factor space in which all responses meet their specifications.
- **Relative density**: measured density divided by the theoretical density of the alloy, usually expressed in percent.
- **Lack of fusion (LOF)**: irregular, planar voids caused by insufficient melting or overlap between tracks or layers.
- **Keyhole porosity**: round, deep voids caused by excessive energy density, vapor-driven melt-pool collapse, and trapped gas.
- **Balling**: breakup of a melt track into discrete spheres caused by an unstable melt pool, usually at high scan speed.

**Key Points**

- Parameter development in metal PBF is best organized as a sequence of stages: screening on single tracks, factorial or fractional factorial designs on small coupons, response surface optimization, validation on realistic geometry, and robustness checks.
- Volumetric energy density $E_v$ is a convenient summary but not a sufficient descriptor, because the same $E_v$ can be reached with different power and speed combinations that give different melt-pool regimes. Power and speed should be varied independently.
- Randomization, replication, and blocking protect against build-plate position effects, powder lot differences, and drift in the machine, which are the most common causes of misleading conclusions.
- Center points detect curvature, which signals that a first-order model is inadequate and that a response surface design is needed.
- Hard-to-change factors, such as layer thickness and bed preheat temperature, are fixed per build, which makes many PBF experiments split-plot designs.
- Numerical values in this reference are indicative starting points. Every parameter family must be qualified on the target machine, alloy, powder lot, layer thickness, and atmosphere.

### Factors, Levels and Responses

#### Candidate Factors

| Factor | Symbol / unit | Role | Change difficulty |
| --- | --- | --- | --- |
| Laser power | $P$ (W) | Energy per unit time | Easy (per coupon) |
| Scan speed | $v$ (mm/s) | Dwell time, melt-pool size | Easy (per coupon) |
| Hatch spacing | $h$ (mm) | Track overlap | Easy (per coupon) |
| Layer thickness | $t$ (mm) | Powder volume per layer, penetration required | Hard (per build, may need recoater and powder changes) |
| Focus offset / spot size | $d_s$ (mm) | Power density, melt-pool width | Easy to moderate |
| Scan pattern and rotation | categorical | Stress anisotropy, heat distribution | Easy |
| Stripe or island width | mm | Vector length, heat accumulation | Easy |
| Bed or baseplate preheat | °C | Thermal gradient, residual stress | Hard (per build) |
| Gas flow velocity | m/s | Spatter removal | Hard (per build) |
| Powder lot, size distribution, reuse count | categorical or continuous | Flowability, absorptivity, oxygen content | Hard |

Not every factor is studied in every campaign. A screening stage decides which ones matter before the optimization stage studies the few that do.

#### Candidate Responses

| Response | Typical measurement | Notes |
| --- | --- | --- |
| Relative density | Archimedes method, image analysis of cross-sections, X-ray CT | Primary response in early development |
| Pore type and size distribution | Metallography, CT | Distinguishes LOF from keyhole porosity |
| Surface roughness ($R_a$, $S_a$) | Contact profilometry, optical scanning | Differs for top, side, and downskin surfaces |
| Dimensional accuracy | CMM, optical or CT scanning | Includes beam-offset effects |
| Hardness | Vickers microhardness | Quick proxy for microstructure |
| Tensile properties | Tensile coupons, direction-dependent | Expensive, usually reserved for validation |
| Microstructure | Etched cross-sections, EBSD | Grain size and texture |
| Cracking | Cross-sections, CT | Critical in crack-prone alloys |
| Residual stress or distortion | Cantilever or bridge coupons | Often optimized separately |
| Build rate | Computed | $\dot V = v\,h\,t$ in mm³/s |

The build rate follows directly from three factors:

$$\dot V = v\,h\,t$$

The goal is generally to maximize $\dot V$ subject to constraints on density, roughness, and mechanical properties, which makes parameter development a **multi-response optimization**.

#### Why Energy Density Alone Is Not Enough

The volumetric energy density is:

$$E_v=\frac{P}{v\,h\,t}$$

with $P$ in W, $v$ in mm/s, $h$ and $t$ in mm, giving J/mm³. It is a useful screening axis, but it assumes that power and speed trade off exactly, which they do not. Higher power at higher speed produces a different melt-pool depth-to-width ratio, a different vapor-recoil pressure, and different spatter behavior than lower power at lower speed, even at identical $E_v$. Real windows in the $P$–$v$ plane are bands with a slope that differs from constant $E_v$ lines [empirical]. DOE therefore varies $P$ and $v$ as separate factors, and uses $E_v$ as a derived response or a covariate for communication.

### Sequential Experimental Strategy

Effective campaigns are staged so that cheap experiments narrow the factor space before expensive ones are run.

| Stage | Purpose | Specimen | Typical design |
| --- | --- | --- | --- |
| 0. Objective and constraints | Define responses, specifications, factor ranges | None | Requirements table |
| 1. Single-track screening | Find the stable melt regime in $P$–$v$ | Single tracks on powder layer or plate | Grid or space-filling design |
| 2. Overlap and layer tests | Choose $h$ and $t$ from track geometry | Single-layer pads, small blocks | Small factorial |
| 3. Screening of many factors | Identify the few that matter | Cubes (about 8–10 mm) | Fractional factorial or Plackett–Burman |
| 4. Optimization | Model curvature, locate optimum and window | Cubes | Central composite or Box–Behnken |
| 5. Confirmation | Verify prediction at the chosen point | Cubes plus mixed geometry | Replicated confirmation runs |
| 6. Property and geometry validation | Mechanical, surface, and dimensional performance | Tensile bars, thin walls, overhangs, lattices | Fixed parameter set |
| 7. Robustness and transfer | Sensitivity to plate position, powder lot, machine | Multi-location builds | Blocked or nested design |

#### Stage 1: Single-Track Screening

Single tracks are scanned on a powder layer (more representative, since absorptivity differs from bare metal) over a grid of $P$ and $v$. Cross-sectioning gives melt-pool width $w$ and depth $d$ (measured from the top of the powder layer), and top-view imaging shows continuity.

Typical observed regimes as speed increases at fixed power:

| Regime | Appearance | Cause |
| --- | --- | --- |
| Keyhole / deep penetration | Very deep, narrow pool, voids at the bottom | Energy too high, vapor recoil |
| Stable conduction | Continuous, smooth, semicircular cross-section | Balanced input |
| Irregular or discontinuous | Wavy or interrupted track | Insufficient energy or poor wetting |
| Balling | Row of spheres | Rayleigh-type instability at high speed |

The following quantities help to screen conditions before cubes are built.

The **normalized enthalpy** is a dimensionless measure of the energy delivered relative to the energy required to reach melting:

$$\frac{\Delta H}{h_s}=\frac{A\,P}{\rho\,h_s\sqrt{\pi\,D\,v\,\sigma^{3}}}$$

where $A$ is the absorptivity, $\rho$ the density, $h_s=c_pT_m$ the enthalpy at melting, $D$ the thermal diffusivity, and $\sigma$ the beam radius (definition varies between authors). Experimental studies report that keyhole onset correlates with a normalized enthalpy threshold on the order of 30 for some alloys, but this is an **empirical** threshold that depends on the alloy and optical conditions.

A **geometric lack-of-fusion criterion** treats the cross-section of each track as a half-ellipse of width $w$ and depth $d$ (measured from the top of the powder layer). For the interface point midway between adjacent tracks at the bottom of the powder layer to be melted, the following must hold:

$$\left(\frac{h}{w}\right)^{2}+\left(\frac{t}{d}\right)^{2}\le 1$$

A value above 1 predicts unmelted regions between tracks or layers. This criterion is an idealization. It ignores pool shape irregularity, remelting from neighboring tracks, and powder-bed effects, so it is used for screening and not as an acceptance criterion.

A hatch spacing is often chosen from the track width and a target overlap fraction $\phi_o$:

$$h=w\,(1-\phi_o)$$

with $\phi_o$ commonly in the range 0.2–0.4 [indicative; verify by cross-section].

**Example**

Classify single-track measurements with the geometric criterion and a depth-to-width check, using a layer thickness of 30 µm and a hatch spacing of 100 µm. The depth-to-width threshold of 0.8 is illustrative and must be replaced by a threshold supported by cross-sections of the actual alloy.

```python
# Single-track screening: classify with a geometric lack-of-fusion criterion
tracks = [
    # P_W, v_mm_s, width_um, depth_um (from top of powder layer)
    (150, 1200,  95,  55),
    (200, 1000, 120,  90),
    (250,  800, 150, 140),
    (300,  600, 175, 210),
]
t_um = 30.0
h_um = 100.0
print("P_W  v     w_um  d_um  LOF_index  d/w   verdict")
for P, v, w, d in tracks:
    lof = (h_um / w) ** 2 + (t_um / d) ** 2
    ratio = d / w
    if lof > 1.0:
        verdict = "lack of fusion risk"
    elif ratio > 0.8:
        verdict = "keyhole risk"
    else:
        verdict = "candidate"
    print(f"{P:3d}  {v:4d}  {w:4d}  {d:4d}  {lof:9.2f}  {ratio:4.2f}  {verdict}")
```

**Output**

```text
P_W  v     w_um  d_um  LOF_index  d/w   verdict
150  1200    95    55  1.41  0.58  lack of fusion risk
200  1000   120    90  0.81  0.75  candidate
250   800   150   140  0.49  0.93  keyhole risk
300   600   175   210  0.35  1.20  keyhole risk
```

Only the second condition survives the screen. It becomes the center region for the next-stage factorial experiment.

### Fundamental Principles of Experimental Design

| Principle | Meaning | PBF application |
| --- | --- | --- |
| Randomization | Assign run order and position at random | Randomize coupon positions on the plate and, where possible, exposure order, so that gas-flow and thermal gradients are not confounded with factors |
| Replication | Repeat conditions independently | Gives an estimate of pure error. Replicates must be separate coupons, not repeated measurements of one coupon |
| Blocking | Group runs by a known nuisance source | Block by build, powder lot, or plate region, so that those differences are removed from the error |
| Orthogonality | Factor columns are uncorrelated | Lets effects be estimated independently with minimal variance |
| Center points | Runs at mid-levels of continuous factors | Detect curvature and give an independent error estimate |
| Coding | Scale factors to $-1$ to $+1$ | Makes coefficients comparable and reduces numerical correlation |
| Sequential experimentation | Use results to guide the next design | Avoids committing most of the budget to one large design |

Coded variables are defined from the factor center $X_0$ and half-range $\Delta X/2$:

$$x=\frac{X-X_0}{\Delta X/2}$$

so that $x=-1$ and $x=+1$ are the low and high levels.

### Design Families

| Design | Runs | Estimates | Typical use in PBF |
| --- | --- | --- | --- |
| Full factorial $2^k$ | $2^k$ | All main effects and interactions | Few factors (3–4) |
| Fractional factorial $2^{k-p}$ | $2^{k-p}$ | Main effects and selected interactions, with aliasing | Screening 5–8 factors |
| Plackett–Burman | Multiple of 4 (e.g., 12) | Main effects only | Rapid screening, many factors |
| Central composite (CCD) | $2^k+2k+n_c$ | Full quadratic model | Optimization of 2–4 factors |
| Box–Behnken | e.g., 15 for $k=3$ | Full quadratic model, no corner runs | Optimization when extreme corners are unsafe |
| Taguchi orthogonal arrays | e.g., L9, L16, L27 | Main effects, signal-to-noise analysis | Robustness-oriented studies |
| Space-filling (Latin hypercube, Sobol) | Chosen by user | Flexible, supports surrogate models | Computer experiments, nonlinear exploration |
| D-optimal | Chosen by user | Model-specific | Constrained regions, irregular factor spaces |
| Split-plot | Depends | Whole-plot and sub-plot effects | Hard-to-change factors fixed per build |

#### Full Factorial and Fractional Factorial Designs

A $2^k$ factorial studies every combination of $k$ factors at two levels each. The number of runs grows quickly: 8 for $k=3$, 16 for $k=4$, 32 for $k=5$.

| $k$ (factors) | Full $2^k$ | Half fraction $2^{k-1}$ | Quarter fraction $2^{k-2}$ |
| --- | --- | --- | --- |
| 3 | 8 | 4 | — |
| 4 | 16 | 8 | — |
| 5 | 32 | 16 | 8 |
| 6 | 64 | 32 | 16 |
| 7 | 128 | 64 | 32 |

Fractional designs reduce runs by **aliasing**: some effects cannot be separated from others. The **resolution** (Roman numeral) summarizes the pattern:

| Resolution | Aliasing pattern |
| --- | --- |
| III | Main effects aliased with two-factor interactions |
| IV | Main effects clear of two-factor interactions, but two-factor interactions aliased with each other |
| V | Main effects and two-factor interactions clear of each other |

For example, a $2^{4-1}$ design with defining relation $I=ABCD$ has resolution IV. Resolution IV is a common compromise for screening in PBF, because power-speed interactions are physically expected and should not be aliased with main effects.

Adding **center points** (typically 3–5) to a two-level design detects curvature. Without them, a design with only corner points can miss an interior optimum, which is common in PBF where density peaks inside the window.

**Example**

A $2^3$ design for power, speed, and hatch spacing with a center point, at a fixed layer thickness of 0.03 mm, with the volumetric energy density computed per run. The run order must be randomized before building.

```python
import itertools
levels = {"P_W": (180, 220), "v_mm_s": (800, 1200), "h_mm": (0.08, 0.12)}
t = 0.030  # mm, fixed
rows = []
for run, combo in enumerate(itertools.product(*levels.values()), 1):
    P, v, h = combo
    rows.append((run, P, v, h, P / (v * h * t)))
# center point
P, v, h = 200, 1000, 0.10
rows.append((9, P, v, h, P / (v * h * t)))
print("run  P_W  v_mm_s  h_mm   Ev_J_mm3")
for r in rows:
    print(f"{r[0]:3d}  {r[1]:3d}  {r[2]:6d}  {r[3]:.2f}  {r[4]:8.1f}")
```

**Output**

```text
run  P_W  v_mm_s  h_mm   Ev_J_mm3
  1  180     800  0.08      93.8
  2  180     800  0.12      62.5
  3  180    1200  0.08      62.5
  4  180    1200  0.12      41.7
  5  220     800  0.08     114.6
  6  220     800  0.12      76.4
  7  220    1200  0.08      76.4
  8  220    1200  0.12      50.9
  9  200    1000  0.10      66.7
```

The runs span $E_v$ from about 42 to 115 J/mm³, and several runs share the same $E_v$ with different $P$, $v$, and $h$ combinations (runs 2 and 3, runs 6 and 7). This is deliberate: it allows the analysis to separate the effect of energy density from the effect of how that energy is delivered.

#### Response Surface Designs

When curvature is present, a **second-order model** is fitted:

$$y=\beta_0+\sum_{i=1}^{k}\beta_i x_i+\sum_{i<j}\beta_{ij}x_i x_j+\sum_{i=1}^{k}\beta_{ii}x_i^{2}+\varepsilon$$

The coefficients follow from ordinary least squares:

$$\hat{\boldsymbol\beta}=(\mathbf X^{T}\mathbf X)^{-1}\mathbf X^{T}\mathbf y$$

where $\mathbf X$ is the model matrix (columns for the intercept, linear, interaction, and quadratic terms) and $\mathbf y$ is the response vector.

A **central composite design** augments a two-level factorial with $2k$ axial (star) points at distance $\alpha$ from the center, plus center points. The rotatable choice is:

$$\alpha=(2^{k})^{1/4}$$

which gives $\alpha=1.414$ for $k=2$ and $\alpha=1.682$ for $k=3$. The total run count is $N=2^k+2k+n_c$. Axial points lie outside the factorial box, so factor ranges must be physically achievable on the machine. A face-centered variant uses $\alpha=1$ and keeps all points inside the factorial range at the cost of rotatability.

A **Box–Behnken design** places runs at the midpoints of the edges of the factor cube and at the center, so it never tests the extreme corners where several factors are simultaneously at an extreme. That is useful when the corner of the $P$–$v$–$h$ space (high power with low speed) would lead to severe keyholing, overheating, or damage to the recoater.

| $k$ | CCD runs (with typical $n_c$) | Box–Behnken runs |
| --- | --- | --- |
| 2 | 13 ($n_c=5$) | — |
| 3 | 20 ($n_c=6$) | 15 |
| 4 | 31 ($n_c=7$) | 27 |

**Example**

A two-factor CCD on power and speed with synthetic data, fitting the quadratic model and locating the stationary point (a maximum when both eigenvalues of the quadratic form are negative). The data are simulated with a known underlying surface plus noise, so that the example shows the calculation, not real alloy behavior.

```python
import numpy as np

rng = np.random.default_rng(11)
k = 2
alpha = (2**k) ** 0.25           # rotatable axial distance
fact = np.array([[-1,-1],[1,-1],[-1,1],[1,1]], float)
axial = np.array([[-alpha,0],[alpha,0],[0,-alpha],[0,alpha]])
center = np.zeros((5, 2))
D = np.vstack([fact, axial, center])
print(f"alpha = {alpha:.3f}, runs = {len(D)}")

# Actual-unit mapping: P center 200 W (half-range 30 W), v center 1000 mm/s (half-range 200 mm/s)
Pc, dP, vc, dv = 200.0, 30.0, 1000.0, 200.0

def truth(x1, x2):
    return 99.6 + 0.20*x1 - 0.25*x2 - 0.35*x1**2 - 0.30*x2**2 + 0.12*x1*x2

y = truth(D[:,0], D[:,1]) + rng.normal(0, 0.04, len(D))

x1, x2 = D[:,0], D[:,1]
A = np.column_stack([np.ones(len(D)), x1, x2, x1*x2, x1**2, x2**2])
b, *_ = np.linalg.lstsq(A, y, rcond=None)
print("b0, b1, b2, b12, b11, b22 =", np.round(b, 3))

# Stationary point: solve grad = 0
B = np.array([[2*b[4], b[3]], [b[3], 2*b[5]]])
xs = np.linalg.solve(B, -b[1:3])
ys = b[0] + b[1:3] @ xs + 0.5 * xs @ B @ xs
eig = np.linalg.eigvalsh(B)
print("stationary point (coded):", np.round(xs, 3))
print("stationary point (actual): P = %.1f W, v = %.0f mm/s" % (Pc + dP*xs[0], vc + dv*xs[1]))
print("predicted density at optimum = %.2f %%" % ys)
print("Hessian eigenvalues (negative = maximum):", np.round(eig, 3))

# R^2 and adjusted R^2
res = y - A @ b
ss_res = res @ res
ss_tot = ((y - y.mean())**2).sum()
n, p = A.shape
r2 = 1 - ss_res/ss_tot
r2a = 1 - (ss_res/(n-p)) / (ss_tot/(n-1))
print(f"R2 = {r2:.3f}, adj R2 = {r2a:.3f}")
```

**Output**

```text
alpha = 1.414, runs = 13
b0, b1, b2, b12, b11, b22 = [ 9.9608e+01  1.9600e-01 -2.5800e-01  8.9000e-02 -3.5600e-01 -2.9300e-01]
stationary point (coded): [ 0.225 -0.406]
stationary point (actual): P = 206.7 W, v = 919 mm/s
predicted density at optimum = 99.68 %
Hessian eigenvalues (negative = maximum): [-0.759 -0.54 ]
R2 = 0.995, adj R2 = 0.991
```

Both eigenvalues are negative, so the stationary point is a maximum. The model coefficients are close to the synthetic truth (for example $\beta_1=0.20$, $\beta_2=-0.25$). A stationary point is a model prediction and must be confirmed by independent runs. A point at the edge of, or outside, the tested region is an extrapolation and should be treated with caution.

#### Taguchi Orthogonal Arrays

Taguchi designs use standard orthogonal arrays such as L9 (up to four factors at three levels in nine runs) and a **signal-to-noise (S/N) ratio** to rank settings by both level and variability. Two common forms are:

$$\text{S/N}_{\text{larger-better}}=-10\log_{10}\!\left(\frac{1}{n}\sum_{i=1}^{n}\frac{1}{y_i^{2}}\right)$$



$$\text{S/N}_{\text{smaller-better}}=-10\log_{10}\!\left(\frac{1}{n}\sum_{i=1}^{n}y_i^{2}\right)$$

The first suits responses such as relative density and tensile strength, the second suits roughness or porosity. Taguchi arrays are economical and popular in PBF literature, but they confound interactions heavily in small arrays, and the S/N ratio can mask which factor drives the mean versus which drives the spread. Many practitioners prefer fractional factorials or response surface designs with separate models for the mean and variance [engineering judgment].

#### Space-Filling and Optimal Designs

When the response is strongly nonlinear, or when the factor region is irregular (for example, only certain $P$–$v$ combinations are physically valid), space-filling designs such as **Latin hypercube sampling** and **Sobol sequences** cover the region evenly. The data are then fitted with flexible models such as Gaussian processes or polynomial regressions with higher-order terms. **D-optimal** designs choose runs to minimize the volume of the confidence region for the coefficients of a stated model, and they handle constraints such as excluded regions of the $P$–$v$ plane.

### Split-Plot Structure and Build-Plate Layout

#### Hard-to-Change Factors

Some factors cannot change within a build. Layer thickness, preheat temperature, shielding gas flow rate, and powder lot are examples. Factors that are easy to change within a build, such as $P$, $v$, $h$, and scan strategy, can be assigned coupon by coupon. The resulting structure is a **split-plot design**:

- **Whole-plot factors** (hard to change) vary between builds and are tested against the whole-plot error, which has few degrees of freedom.
- **Sub-plot factors** (easy to change) vary between coupons in the same build and are tested against the sub-plot error.

Analyzing a split-plot experiment as if it were completely randomized tends to overstate the significance of the whole-plot factors, so a mixed model with a random build effect should be used.

#### Layout Considerations

| Nuisance source | Effect | Countermeasure |
| --- | --- | --- |
| Gas-flow direction | Downstream coupons see more spatter and condensate | Randomize position, or block by position along the flow |
| Laser field position (multi-laser or galvo) | Spot shape and incident power vary across the field | Block by field region, use a calibrated machine |
| Number of parts per layer | Changes inter-layer time and heat accumulation | Keep the same layout and part count across builds |
| Neighboring part shadowing | Spatter and plume interference | Space coupons, avoid placing one directly downwind of another |
| Edge of build plate | Different thermal boundary conditions | Keep coupons away from plate edges, or block by region |
| Powder aging and layer position | Powder condition varies over a long build | Randomize, and record powder lot and reuse count |
| Recoater state | Wear or damage affects spreading | Inspect between builds, log recoater events |

A **Latin square** or **randomized complete block** layout is commonly used to assign factor combinations to plate positions, so that each combination is seen in a range of positions. Record the plate coordinates of every coupon as a covariate and test it in the analysis.

### Measurement and Responses

#### Density Measurement

The Archimedes method derives density from the mass in air and in a fluid:

$$\rho_{meas}=\frac{m_{air}}{m_{air}-m_{fluid}}\,\rho_{fluid}$$

with a small correction for air buoyancy in precise work. Relative density is $\rho_{rel}=\rho_{meas}/\rho_{th}$. Limitations to keep in mind:

- Surface-connected porosity lets fluid enter and biases the result high, unless the surface is sealed.
- A single scalar value gives no information on pore type. LOF and keyhole porosity call for opposite parameter changes, so cross-sectional imaging or CT is needed.
- Lack-of-fusion voids are planar and often lie in the $XY$ plane, so a vertical cross-section ($XZ$ or $YZ$) shows them better than a horizontal one.
- Image analysis results depend on polishing quality, image magnification, threshold choice, and the sampled area. Use consistent protocols and several sections per coupon.
- At relative densities above about 99.5%, differences become small compared with measurement uncertainty, so replicate counts and measurement repeatability must be quantified.

Applicable guidance includes ASTM B962 (density by Archimedes principle) and ISO/ASTM 52904 (metal PBF process characteristics for critical applications) [verify current editions].

#### Transformations

Porosity is bounded at zero and strongly right-skewed. A log transform of the porosity ($100-\rho_{rel}$) often stabilizes the variance and makes residuals closer to normal, so that models fitted to relative density directly may misrepresent the region near full density.

### Statistical Analysis

#### Analysis Sequence

1. **Plot the data**: main-effect plots, interaction plots, and a plot of the response against run order, position, and build.
2. **Fit the model** in coded units, starting with the full model for the design.
3. **Assess effects**: coefficient magnitudes, $t$-ratios, normal plot or Pareto chart of standardized effects, and ANOVA $F$-tests.
4. **Simplify** by removing negligible terms while respecting hierarchy (keep a main effect if its interaction is in the model).
5. **Check the model**: lack-of-fit test (requires replicates), $R^2$ and adjusted $R^2$, prediction $R^2$ from cross-validation, and residual diagnostics.
6. **Check curvature** using center points.
7. **Optimize** and visualize contours, then run confirmation experiments.

For a two-level design with $N$ runs, the estimated effect of a factor is $2\hat\beta$ in coded units, and its variance is:

$$\operatorname{Var}(\text{effect})=\frac{4\sigma^{2}}{N}$$

so the precision improves with more runs and a lower noise level $\sigma$.

**Example**

A $2^3$ design with two replicates and four center points, built on synthetic density data that contain a power–speed interaction and curvature. The code estimates the main effects and interactions and tests for curvature.

```python
import itertools
import numpy as np

rng = np.random.default_rng(7)
# 2^3 full factorial in coded units, 2 replicates, plus 4 center points
base = np.array(list(itertools.product([-1, 1], repeat=3)), dtype=float)
X_f = np.vstack([base, base])
X_c = np.zeros((4, 3))
X = np.vstack([X_f, X_c])

# Synthetic "truth" for relative density (%): P up good, v up bad, h up bad, P*v interaction, curvature
def truth(x):
    P, v, h = x[:, 0], x[:, 1], x[:, 2]
    return 99.30 + 0.30*P - 0.45*v - 0.20*h + 0.15*P*v - 0.25*(1 - (P**2 + v**2 + h**2)/3)

y = truth(X) + rng.normal(0, 0.05, len(X))

# Model: intercept, 3 main effects, 3 two-factor interactions
A = np.column_stack([np.ones(len(X)), X[:, 0], X[:, 1], X[:, 2],
                     X[:, 0]*X[:, 1], X[:, 0]*X[:, 2], X[:, 1]*X[:, 2]])
beta, *_ = np.linalg.lstsq(A, y, rcond=None)
names = ["b0", "P", "v", "h", "P*v", "P*h", "v*h"]
resid = y - A @ beta
dof = len(y) - A.shape[1]
s2 = resid @ resid / dof
cov = s2 * np.linalg.inv(A.T @ A)
se = np.sqrt(np.diag(cov))
print("term   coef    effect(2*coef)   t-ratio")
for n, b, s in zip(names, beta, se):
    eff = 2*b if n != "b0" else float("nan")
    print(f"{n:5s} {b:7.3f}   {eff:12.3f}   {b/s:8.2f}")

# Curvature check: mean of center points vs mean of factorial points
ybar_f = y[:16].mean()
ybar_c = y[16:].mean()
s_c = y[16:].std(ddof=1)
curv = ybar_c - ybar_f
se_curv = s_c * np.sqrt(1/16 + 1/4)
print(f"\nfactorial mean = {ybar_f:.3f}, center mean = {ybar_c:.3f}")
print(f"curvature = {curv:.3f}, t-ratio ~ {curv/se_curv:.2f}")
```

**Output**

```text
term   coef    effect(2*coef)   t-ratio
b0     99.234            nan    2851.87
P       0.303          0.606       7.79
v      -0.435         -0.870     -11.18
h      -0.200         -0.401      -5.15
P*v     0.162          0.324       4.16
P*h     0.003          0.006       0.08
v*h     0.008          0.017       0.21

factorial mean = 99.296, center mean = 98.988
curvature = -0.308, t-ratio ~ -18.53
```

Interpretation: speed has the largest main effect (higher speed lowers density), power increases density, and the power–speed interaction is significant, while the hatch interactions are negligible. The center-point mean is clearly below the factorial mean, so curvature is strong and a first-order model is inadequate. The next step is a response surface design with quadratic terms. The intercept here is biased because the fitted model has no quadratic terms, which is another sign that curvature should be modeled.

#### Replication and Sample Size

For comparing two factor levels with a response standard deviation $\sigma$, a significance level $\alpha$, a power $1-\beta$, and a smallest effect worth detecting $\delta$, the approximate required number of coupons per level is:

$$n\approx\frac{2\,\sigma^{2}\,(z_{1-\alpha/2}+z_{1-\beta})^{2}}{\delta^{2}}$$

**Example**

Required coupons per level for relative density, with $\alpha=0.05$ and power 0.90, for several noise levels and detectable shifts (both in percentage points of density).

```python
from statistics import NormalDist
import math

nd = NormalDist()
alpha, power = 0.05, 0.90
z_a = nd.inv_cdf(1 - alpha/2)
z_b = nd.inv_cdf(power)

print("sigma_pct  delta_pct  n_per_level")
for sigma in (0.05, 0.10, 0.20):
    for delta in (0.10, 0.20, 0.40):
        n = 2 * sigma**2 * (z_a + z_b)**2 / delta**2
        print(f"{sigma:9.2f}  {delta:9.2f}  {math.ceil(n):11d}")
```

**Output**

```text
sigma_pct  delta_pct  n_per_level
     0.05       0.10            6
     0.05       0.20            2
     0.05       0.40            1
     0.10       0.10           22
     0.10       0.20            6
     0.10       0.40            2
     0.20       0.10           85
     0.20       0.20           22
     0.20       0.40            6
```

The required replication depends strongly on the ratio $\delta/\sigma$. If the measurement and process noise are 0.2 percentage points, detecting a 0.1-point shift is impractical. In a factorial design, every run contributes to every effect estimate, so a full factorial with a modest number of runs achieves the power that would require many replicates in a comparison of two single conditions. An estimate of $n=1$ means the formula is a lower bound, and in practice at least two independent coupons per condition (or center-point replicates) should be used to obtain a pure-error estimate.

#### Multi-Response Optimization

Density, roughness, and build rate generally do not peak at the same settings. The **desirability function** approach converts each response to a score between 0 and 1. For a larger-is-better response with lower acceptable limit $L$ and target $T$:

$$d_i=\begin{cases}0 & y<L\\\left(\dfrac{y-L}{T-L}\right)^{s} & L\le y\le T\\1 & y>T\end{cases}$$

and the overall desirability is the geometric mean:

$$D=\left(\prod_{i=1}^{m}d_i\right)^{1/m}$$

The geometric mean forces $D=0$ if any single response is unacceptable. Weights and the exponent $s$ express importance and the shape of the preference. A more transparent alternative is constrained optimization: maximize build rate subject to density, roughness, and cracking limits, with the constraint boundaries drawn on overlaid contour plots.

### Process Window Mapping

The result of a $P$–$v$ study is typically a map of the regimes, and the operating point is chosen **inside** the window with margin, not at the model's point optimum. The window must tolerate powder lot variation, plate position effects, and machine drift.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img" aria-labelledby="map-title">
<title id="map-title">Power-Speed Process Map (svg_diagram)</title>
<rect width="780" height="400" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Power-Speed Process Map (svg_diagram)</text>
<polygon points="80,50 400,50 80,260" fill="#f5b7b1" stroke="none" />
<polygon points="80,260 400,50 520,50 520,100 160,320 80,320" fill="#abebc6" stroke="none" />
<polygon points="160,320 520,100 520,320" fill="#fdebd0" stroke="none" />
<line x1="80" y1="260" x2="400" y2="50" stroke="#922b21" stroke-width="2" stroke-dasharray="6,4" />
<line x1="160" y1="320" x2="520" y2="100" stroke="#935116" stroke-width="2" stroke-dasharray="6,4" />
<rect x="80" y="50" width="440" height="270" fill="none" stroke="#444444" stroke-width="2" />
<ellipse cx="300" cy="200" rx="60" ry="30" fill="none" stroke="#1e8449" stroke-width="2" />
<circle cx="300" cy="200" r="4" fill="#1e8449" />
<text x="300" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1e8449">robust operating region</text>
<text x="170" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#922b21">Keyhole porosity</text>
<text x="170" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#922b21">(too much energy)</text>
<text x="430" y="288" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#935116">Lack of fusion, balling</text>
<text x="430" y="304" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#935116">(too little energy)</text>
<text x="400" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1e8449">Dense process window</text>
<text x="300" y="350" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Scan speed v (increasing to the right)</text>
<text x="30" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111" transform="rotate(-90 30 190)">Laser power P (increasing upward)</text>
<text x="545" y="80" font-family="sans-serif" font-size="12" fill="#111111">Window boundaries are bands,</text>
<text x="545" y="96" font-family="sans-serif" font-size="12" fill="#111111">not exact constant-Ev lines.</text>
<text x="545" y="130" font-family="sans-serif" font-size="12" fill="#111111">Choose the operating point</text>
<text x="545" y="146" font-family="sans-serif" font-size="12" fill="#111111">with margin from both edges.</text>
<text x="545" y="180" font-family="sans-serif" font-size="12" fill="#111111">Window position shifts with</text>
<text x="545" y="196" font-family="sans-serif" font-size="12" fill="#111111">alloy, layer thickness, hatch,</text>
<text x="545" y="212" font-family="sans-serif" font-size="12" fill="#111111">powder, and machine.</text>
</svg>

Practical rules for choosing the operating point:

- Prefer the center of the acceptable region over the model's predicted peak, because the region near a peak is often steep on one side.
- Quantify the distance to each boundary in units of the normal variation of the process (powder lot, position).
- Verify the window shape in the target orientation and geometry, because a window found on cubes can shrink on thin walls, overhangs, and small features.
- Keep productivity in view: a point near the high-speed edge of the window gives the highest build rate but the smallest margin.

### Robustness and Noise Factors

Noise factors vary in production but are not controlled during development: powder lot, powder reuse, plate position, oxygen level, humidity, recoater condition, machine-to-machine differences. Two structured ways to handle them:

| Approach | Method |
| --- | --- |
| Combined array | Include noise factors as additional factors in one design, then estimate control-by-noise interactions. A control setting that reduces the effect of a noise factor is robust. |
| Crossed (inner/outer) array | Run the control-factor design (inner array) under each noise condition (outer array), then analyze both the mean and the variance of the response. |

A simpler route is to run the confirmation experiment at several plate locations and with at least two powder lots, and to report the spread of the responses.

### Sequential and Adaptive Methods

When experiments are expensive, a model-based sequential approach selects the next run using the information collected so far. **Bayesian optimization** fits a probabilistic surrogate (commonly a Gaussian process) with posterior mean $\mu(\mathbf x)$ and standard deviation $s(\mathbf x)$, then chooses the next test point by maximizing an acquisition function such as expected improvement:

$$\text{EI}(\mathbf x)=\left(\mu(\mathbf x)-y^{*}\right)\Phi(z)+s(\mathbf x)\,\varphi(z),\qquad z=\frac{\mu(\mathbf x)-y^{*}}{s(\mathbf x)}$$

where $y^{*}$ is the best response observed so far, and $\Phi$ and $\varphi$ are the standard normal cumulative and density functions. This balances exploiting known good regions and exploring uncertain ones. [Inference] It tends to need fewer builds than a fixed grid when the response is smooth and noise is modest, but it needs careful handling of build-level batching, hard-to-change factors, and categorical factors. Models trained on one machine or powder lot should not be assumed to transfer to another without recalibration.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using $E_v$ as the only variable | Misses the shape of the window | Vary $P$, $v$, $h$ independently |
| No randomization of plate positions | Position effect confounded with factors | Randomize or block by position |
| Replicates that are repeated measurements | Underestimated error, false significance | Replicate by building independent coupons |
| Factor ranges too narrow | Effects hidden by noise | Set ranges from single-track results to span the regime change |
| Factor ranges too wide | Strong nonlinearity, poor model fit | Use stage-wise narrowing, add quadratic terms |
| Ignoring curvature | Optimum missed | Add center points, move to response surface designs |
| Optimizing density only | Poor roughness, low productivity, residual stress | Use a multi-response framework |
| Extrapolating beyond the tested region | Unreliable predictions | Confirm at the predicted point, restrict to the design region |
| Treating a split-plot design as completely randomized | Overstated significance of build-level factors | Use a mixed model with a build effect |
| Cubes only | Window does not transfer to thin walls or overhangs | Validate on representative geometry |
| Changing powder lot or machine mid-study | Confounded effects | Block, or repeat key runs |
| Single density method | Hidden porosity type | Combine Archimedes with sections or CT |

### Documentation and Traceability

Record, for every build: machine ID and software version, optics state and calibration date, powder lot, reuse count and oxygen content, layer thickness, atmosphere and oxygen level, plate position of every coupon, build file and parameter table, scan strategy details, post-processing (stress relief, HIP, surface finishing), and measurement protocols with instrument calibration. Store design matrices in coded and actual units, with the random seed or the randomization record. DOE software commonly used for design generation and analysis includes JMP, Minitab, and Design-Expert, as well as open-source options such as R (packages such as `rsm`, `FrF2`, `AlgDesign`) and Python (`pyDOE2`, `statsmodels`, `scipy.stats.qmc`) [verify current package availability].

### Workflow Diagram

```mermaid
flowchart TD
    A["Define responses, specifications, constraints"] --> B["Choose factors and plausible ranges"]
    B --> C["Stage 1: single-track P-v screening"]
    C --> D["Select window and choose h and t from track geometry"]
    D --> E["Stage 3: fractional factorial screening with center points"]
    E --> F{"Curvature or strong interactions?"}
    F -- No --> G["Fit first-order model, move along steepest ascent"]
    G --> E
    F -- Yes --> H["Stage 4: CCD or Box-Behnken response surface"]
    H --> I["Fit quadratic models, check diagnostics"]
    I --> J{"Model adequate?"}
    J -- No --> K["Transform response, add runs, or revise ranges"]
    K --> H
    J -- Yes --> L["Multi-response optimization and window mapping"]
    L --> M["Confirmation runs at several plate positions"]
    M --> N{"Predictions confirmed?"}
    N -- No --> K
    N -- Yes --> O["Validate on thin walls, overhangs, tensile bars"]
    O --> P["Robustness checks: powder lots, positions, machines"]
    P --> Q["Lock and document parameter set"]
```

### Best-Practice Checklist

- State the objective, the responses, and the acceptance limits before choosing a design.
- Start with single-track and single-layer experiments to set sensible factor ranges.
- Vary $P$, $v$, and $h$ independently, and use $E_v$ only as a derived summary.
- Include center points in every two-level design, and use them to test for curvature.
- Randomize or block coupon positions, and record the plate coordinates of every coupon.
- Replicate with independent coupons, and estimate pure error.
- Model in coded units, check residuals, and verify with a lack-of-fit test.
- Combine density measurement with imaging or CT, so that porosity type is known.
- Optimize several responses together, and report the process window, not just one point.
- Confirm the optimum with independent runs before committing to it.
- Validate on representative geometry, not only on cubes.
- Re-qualify the design when the powder lot, machine optics, layer thickness, or software version changes.

**Conclusion**

Design of Experiments gives parameter development in metal PBF a structured and economical path from broad exploration to a validated, documented process. Single-track studies set the factor ranges, fractional factorials with center points identify the influential factors and detect curvature, response surface designs model the optimum and the process window, and confirmation and robustness runs show that the result holds in realistic conditions. Reliable conclusions depend on randomization, replication, blocking by build and plate position, treatment of hard-to-change factors as a split-plot structure, and measurements that separate the types of porosity. Because the window depends on the machine, alloy, powder, layer thickness, and geometry, every parameter set remains valid only for the conditions in which it was developed and confirmed.

**Related Topics**

- Melt-pool dynamics, keyhole and conduction modes, and balling
- Porosity formation mechanisms: lack of fusion, keyhole, and gas porosity
- Overhangs, downskin and upskin parameter sets
- Thin walls, small features and contour optimization
- Scan strategy optimization (stripe width, island size, layer rotation)
- Residual stress, distortion, and geometric compensation
- Powder characterization, reuse, and its effect on process windows
- Process monitoring and in-situ signatures for window verification
- Surrogate modeling and Bayesian optimization for process development
- Qualification, repeatability, and machine-to-machine transfer of parameter sets