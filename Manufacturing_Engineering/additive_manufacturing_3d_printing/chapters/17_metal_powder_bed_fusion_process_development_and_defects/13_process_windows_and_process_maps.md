## Process Windows and Process Maps


### Overview

In metal Powder Bed Fusion (PBF), a laser or electron beam melts thin powder layers, typically 20–100 µm thick, track by track. The outcome of each track and layer depends on a set of coupled settings: laser power $P$, scan speed $v$, hatch spacing $h$, layer thickness $t$, spot size, scan strategy, and thermal environment. Only a limited region of this parameter space gives dense, stable, specification-compliant material. A **process window** is that region, and a **process map** is the graphical or numerical representation that shows where the window lies and what happens outside it.

Key terms used in this reference:

- **Process parameter space**: the multidimensional space spanned by the adjustable settings.
- **Process window**: the subset of the parameter space in which all responses (density, surface finish, cracking, dimensional accuracy, productivity) meet their requirements.
- **Process map**: a plot, typically in a two-dimensional slice such as the $P$–$v$ plane, that labels regions by melt-pool regime, defect type, or measured response.
- **Conduction mode**: a melting regime in which heat enters by surface absorption and spreads by conduction, giving a shallow, roughly semicircular melt pool.
- **Keyhole mode**: a regime in which vapor-recoil pressure opens a deep, narrow vapor cavity. Collapse of that cavity can trap gas and leave round pores.
- **Lack of fusion (LOF)**: irregular, often planar voids from insufficient melting or overlap between adjacent tracks or layers.
- **Balling**: breakup of a melt track into discrete beads because of an unstable, elongated melt pool.
- **Relative density**: measured density divided by the theoretical density of the alloy.

A window is not a single number. It depends on the alloy, powder, machine, layer thickness, hatch spacing, geometry, and the measured response, so a map is only valid for the conditions under which it was generated.

**Key Points**

- Window boundaries are produced by distinct physical mechanisms: LOF on the low-energy side, keyhole porosity on the high-energy side, balling and instability at high speed, and additional alloy-specific limits such as cracking.
- Constant-energy-density lines are only a first approximation of the window shape. Boundaries are bands with slopes that differ from constant $E_v$ lines, so power and speed must be treated as independent axes.
- A feasible region is the intersection of the feasible regions of every requirement. Adding a requirement (roughness, cracking, productivity) can shrink the window sharply.
- The operating point should be selected for **margin** from the boundaries and for productivity, not at the model's point optimum.
- Process maps are built from analytical models, numerical simulation, and experiments, and are refined with in-situ monitoring. Analytical models give trends, and experimental confirmation is required.
- Maps do not transfer unchanged between machines, powder lots, or geometries. Dimensionless variables and calibration artifacts reduce but do not eliminate this effect.

### Types of Process Maps

| Map type | Axes | Shows | Typical source |
| --- | --- | --- | --- |
| Single-track regime map | $P$ vs $v$ | Balling, continuous track, keyhole | Single tracks, cross-sections |
| Melt-pool geometry map | $P$ vs $v$ (contours of $w$, $d$) | Width and depth of the melt pool | Cross-sections, simulation |
| Overlap map | $h$ vs $t$ (at fixed $P$, $v$) | LOF risk from overlap and penetration | Geometric criterion, sections |
| Density / porosity map | $P$ vs $v$ (contours of relative density) | Dense window | Cubes, Archimedes, CT, sections |
| Defect-type map | $P$ vs $v$ | LOF, keyhole, cracking, balling regions | Metallography, CT |
| Surface roughness map | $P$ vs $v$ (contours of $R_a$) | Top, side, or downskin finish | Profilometry |
| Dimensionless map | $\Pi_P$ vs $Pe$ (see below) | Regimes across alloys and machines | Models plus experiments |
| Microstructure map | Thermal gradient $G$ vs growth rate $R$ | Grain morphology and scale | Thermal models, EBSD |
| Constraint overlay (window map) | $P$ vs $v$ | Intersection of all constraints with margin | Combined models |
| In-situ signal map | $P$ vs $v$ (contours of sensor signal) | Signal level tied to regimes | Photodiode, imaging |

### Physical Basis of the Window Boundaries

#### Energy Density Metrics and Their Limits

The linear and volumetric energy densities are:

$$E_l=\frac{P}{v},\qquad E_v=\frac{P}{v\,h\,t}$$

with $P$ in W, $v$ in mm/s, and $h$, $t$ in mm, giving J/mm and J/mm³. These metrics are convenient summaries, but they assume that power and speed trade off exactly, which they do not. A constant $E_v$ line in the $P$–$v$ plane is a straight line through the origin, whereas real windows curve away from such lines because the keyhole transition depends on power density, and because vapor recoil, absorptivity, and heat accumulation change with the power–speed combination [empirical].

#### Melt-Pool Size From a Moving Point Source

The classical Rosenthal solution for a moving point source on a semi-infinite body with constant properties gives a closed-form estimate of the maximum melt-pool width:

$$w\approx\sqrt{\frac{8\,A\,P}{\pi\,e\,\rho\,c_p\,v\,(T_m-T_0)}}$$

where $A$ is absorptivity, $\rho$ density, $c_p$ specific heat, $T_m$ melting temperature, $T_0$ the initial (bed) temperature, and $e$ is Euler's number. The depth is approximately $d\approx w/2$ in this conduction-mode idealization. The model ignores latent heat, temperature-dependent properties, convection (including Marangoni flow), powder-bed effects, and vaporization, so it is an order-of-magnitude tool that captures trends but cannot predict keyholing.

Two dimensionless groups make the relationship alloy-independent in form. With beam radius $\sigma$ and thermal diffusivity $D=k/(\rho c_p)$:

$$\Pi_P=\frac{A\,P}{k\,(T_m-T_0)\,\sigma},\qquad Pe=\frac{v\,\sigma}{D}$$

$\Pi_P$ is a dimensionless power and $Pe$ is the Péclet number (ratio of advective to diffusive transport). The Rosenthal width becomes:

$$\left(\frac{w}{\sigma}\right)^{2}=\frac{8}{\pi e}\,\frac{\Pi_P}{Pe}$$

Lines of constant width are therefore lines of slope 1 on a log–log $\Pi_P$ versus $Pe$ plot, which is equivalent to constant $P/v$ (constant linear energy). The conduction-mode width follows $E_l$, while the keyhole boundary does not, which is why the two boundaries cross the map at different slopes.

#### Lack-of-Fusion Boundary

Treating each track cross-section as a half-ellipse of width $w$ and depth $d$ (measured from the top of the powder layer), the interface point midway between adjacent tracks at the bottom of the powder layer is melted only if:

$$\left(\frac{h}{w}\right)^{2}+\left(\frac{t}{d}\right)^{2}\le 1$$

A value above 1 predicts unmelted material. This criterion is an idealization (it ignores pool shape irregularity and remelting from neighboring tracks), so it is used for screening. Consequences for the map: the LOF boundary moves toward higher energy when $t$ or $h$ increases, and the window narrows.

#### Keyhole Boundary

At high power density and low speed, the surface temperature approaches the boiling point, and the recoil pressure of the vapor depresses the pool surface into a deep cavity. When the cavity becomes unstable and collapses, it traps gas, leaving round pores, often at the bottom of the pool. A widely used empirical indicator is the **normalized enthalpy**:

$$\frac{\Delta H}{h_s}=\frac{A\,P}{\rho\,h_s\sqrt{\pi\,D\,v\,\sigma^{3}}},\qquad h_s=c_p\,(T_m-T_0)$$

Experimental studies report keyhole onset at normalized enthalpy values on the order of 30 for some alloys and conditions, but the threshold depends on alloy, optics, and definition of $\sigma$ [empirical, verify for the target process]. A complementary indicator is the melt-pool depth-to-width ratio $d/w$: it is about 0.5 for a semicircular conduction pool and rises as the pool deepens. Cross-sections must confirm any threshold.

#### Balling and Instability

An elongated liquid track behaves like a cylinder of liquid and is subject to the Plateau–Rayleigh instability. In an idealized form, a cylinder of diameter $w$ and length $L$ is unstable when:

$$\frac{L}{w}\gtrsim\pi$$

At high scan speed the pool elongates (larger $L/w$), so balling appears on the high-speed side of the map, and it can occur even at high power. Real behavior also depends on wetting, oxygen content, and the substrate [idealized criterion, empirical in practice].

#### Other Window Boundaries

| Boundary | Cause | Side of the map |
| --- | --- | --- |
| Spatter and excessive vaporization | High power density | High power, low speed |
| Heat accumulation, overheating | High energy with short vectors or small cross-sections | High energy |
| Solidification cracking or strain-age cracking | Alloy-specific, linked to cooling rate and thermal strain | Alloy-dependent, often at high speed or high energy |
| Residual stress and distortion limits | Thermal gradients and constraint | High energy, long vectors |
| Surface roughness limit | Adhered particles, melt-pool width, stair-stepping | Varies with surface orientation |
| Dimensional accuracy limit | Melt-pool width versus beam offset | Varies |
| Minimum productivity | Build-rate requirement $\dot V=v\,h\,t$ | Low speed excluded |

**Example**

A rough, model-based $P$–$v$ map for an illustrative 316L-like alloy using the Rosenthal width, the LOF criterion (with $t=30$ µm, $h=100$ µm, $d=w/2$), and a keyhole threshold on normalized enthalpy. The constants are generic and the keyhole threshold of 30 is illustrative, so the map demonstrates the method and does not predict a real machine's behavior.

```python
import math

# Illustrative 316L-like constants (constant-property model)
rho, cp, k = 7900.0, 500.0, 20.0
Tm, T0 = 1700.0, 353.0           # K (80 C preheat)
A = 0.40                         # assumed absorptivity
sigma = 40e-6                    # beam radius, m
t, h = 30e-6, 100e-6             # layer thickness, hatch spacing, m
D = k / (rho * cp)
hs = cp * (Tm - T0)
KEY = 30.0                       # illustrative keyhole threshold on normalized enthalpy

def width(P, v):
    q = A * P
    return math.sqrt(8 * q / (math.pi * math.e * rho * cp * v * (Tm - T0)))

def enthalpy(P, v):
    return A * P / (rho * hs * math.sqrt(math.pi * D * v * sigma**3))

def classify(P, v):
    w = width(P, v)
    d = w / 2
    lof = (h / w)**2 + (t / d)**2
    if enthalpy(P, v) > KEY:
        return "K"
    if lof > 1.0:
        return "L"
    return "."

speeds = list(range(400, 2200, 200))
powers = list(range(400, 90, -50))
print("P\\v  " + " ".join(f"{s:5d}" for s in speeds))
for P in powers:
    print(f"{P:4d} " + " ".join(f"{classify(P, s/1000):>5s}" for s in speeds))
print()
for P, v in [(200, 1.0), (300, 0.8), (100, 1.5)]:
    print(f"P={P} W, v={v*1000:.0f} mm/s: w={width(P,v)*1e6:6.1f} um, "
          f"normalized enthalpy={enthalpy(P,v):5.1f}")
```

**Output**

```text
P\v    400   600   800  1000  1200  1400  1600  1800  2000
 400     K     K     K     .     .     .     .     .     .
 350     K     K     .     .     .     .     .     .     L
 300     K     .     .     .     .     .     L     L     L
 250     .     .     .     .     .     L     L     L     L
 200     .     .     .     .     L     L     L     L     L
 150     .     .     L     L     L     L     L     L     L
 100     .     L     L     L     L     L     L     L     L

P=200 W, v=1000 mm/s: w= 118.7 um, normalized enthalpy= 14.9
P=300 W, v=800 mm/s: w= 162.5 um, normalized enthalpy= 25.0
P=100 W, v=1500 mm/s: w=  68.5 um, normalized enthalpy=  6.1
```

Here `K` marks predicted keyhole risk, `L` marks predicted lack of fusion, and `.` marks conditions that pass both screens. The acceptable region is a diagonal band: the LOF boundary lies on the high-speed, low-power side, the keyhole boundary lies on the low-speed, high-power side, and both rise with speed. The dotted cells at low power and low speed are not good operating points, because the model ignores heat accumulation and productivity, and because such conditions are slow. They illustrate why a constraint on build rate is added to the map.

### Constructing a Process Map

#### Analytical and Numerical Models

| Approach | Strengths | Limitations |
| --- | --- | --- |
| Rosenthal / Eagar–Tsai analytical solutions | Fast, shows scaling and dimensionless trends | Constant properties, conduction mode only, no powder or fluid flow |
| Finite element thermal models | Layer and scan-strategy effects, preheat | Calibration of absorptivity and source shape required |
| CFD melt-pool models (with recoil pressure, Marangoni flow) | Keyhole formation, balling, spatter | Computationally expensive, many material inputs |
| Data-driven models (logistic regression, Gaussian processes, neural networks) | Fit directly to measured outcomes, flexible | Limited extrapolation, need many labeled samples |

Analytical models are best used to choose the experimental region and to interpret the result. An absorptivity or an effective power fraction is normally fitted to measured melt-pool widths.

#### Experimental Construction

1. **Single-track grid**: scan tracks over a grid of $P$ and $v$ on a powder layer (more representative than a bare plate), then measure width, depth, and continuity. Boundaries between balling, continuous, and keyhole tracks are identified from cross-sections.
2. **Overlap and layer selection**: choose $h$ and $t$ from the measured track geometry (for example $h=w\,(1-\phi_o)$ with overlap fraction $\phi_o$ around 0.2–0.4 [indicative]), and apply the LOF criterion.
3. **Cube array**: print coupons over the $P$–$v$ plane (often with $h$ and $t$ fixed), randomizing plate positions to avoid confounding with gas flow and field position.
4. **Measure responses**: relative density (Archimedes method together with metallography or X-ray CT, so porosity type is known), surface roughness, dimensional deviation, hardness, and where relevant cracking.
5. **Classify and interpolate**: label each coupon by defect type and fit response surfaces to continuous responses.
6. **Overlay constraints** to obtain the window, then apply margin analysis (below).
7. **Confirm** at the proposed operating point and nearby points, using independent coupons.

For classification outcomes (such as "defect-free" or "LOF-dominated"), a **logistic model** gives a boundary with a quantified probability:

$$\Pr(\text{defect}\mid\mathbf x)=\frac{1}{1+\exp\!\left[-(\beta_0+\boldsymbol\beta^{T}\mathbf x)\right]}$$

The boundary is at probability 0.5, and the window can be defined conservatively as the region where the defect probability is below a chosen risk level. Uncertainty in the boundary is greatest where few coupons were built, so sampling should be denser near the predicted boundaries.

#### Microstructure Maps

Microstructure depends on the local thermal gradient $G$ and the solidification growth rate $R$. The growth rate is related to the scan speed and the angle $\theta$ between the scan direction and the local solidification direction:

$$R=v\cos\theta$$

The cooling rate is $\dot T=G\,R$, which sets the scale of the solidification structure, while the ratio $G/R$ influences the morphology (planar, cellular, columnar dendritic, equiaxed). Plotting predicted $G$–$R$ pairs against known transition lines gives a microstructure map. Because $G$ and $R$ depend on $P$, $v$, preheat, and geometry, microstructure constraints (for example "avoid columnar grains") add to the window boundaries [thermal-model dependent].

### Constraint Overlay and Window Definition

Let $\mathbf x$ be the vector of process parameters and let $g_j(\mathbf x)\le 0$ express each requirement (for example $99.3-\rho_{rel}(\mathbf x)\le 0$ for a minimum density, $R_a(\mathbf x)-R_{a,max}\le 0$ for roughness). The feasible region is the intersection:

$$\mathcal F=\{\mathbf x:\ g_j(\mathbf x)\le 0,\ j=1,\dots,m\}$$

Adding a requirement can only shrink $\mathcal F$, which explains why a window found from density alone is often much larger than the window that also satisfies roughness, residual stress, and productivity limits.

#### Margin and Robustness

The operating point should be far from the boundaries relative to the real variability of the process (powder lot, plate position, drift, power calibration). Two margin definitions are common:

- **Distance margin** in coded units, for a point inside $\mathcal F$:

$$m(\mathbf x)=\min_{\mathbf z\notin\mathcal F}\ \lVert\mathbf x-\mathbf z\rVert$$

- **Scaled constraint margin**, which expresses how far each response is from its limit in units of its own variability $s_j$:

$$m_j(\mathbf x)=\frac{-g_j(\mathbf x)}{s_j}$$

A robust operating point can be defined by maximizing productivity subject to a minimum margin:

$$\max_{\mathbf x}\ \dot V(\mathbf x)=v\,h\,t\quad\text{subject to}\quad m(\mathbf x)\ge m_{min}$$

**Example**

A synthetic window defined by fitted quadratic models for density and roughness (in coded units, with $P=200+30x_1$ W and $v=1000+200x_2$ mm/s). The constraints are density $\ge 99.3\%$ and $R_a\le 12$ µm. The code computes the distance margin for every feasible grid point, then compares three candidate operating points. The response models are synthetic and serve to demonstrate the calculation.

```python
import numpy as np

# Coded factors: x1 = power, x2 = speed. Actual: P = 200 + 30*x1 (W), v = 1000 + 200*x2 (mm/s)
Pc, dP, vc, dv = 200.0, 30.0, 1000.0, 200.0
h, t = 0.100, 0.030   # mm

def density(x1, x2):      # fitted quadratic model, % (synthetic)
    return 99.6 + 0.20*x1 - 0.25*x2 - 0.35*x1**2 - 0.30*x2**2 + 0.12*x1*x2

def rough(x1, x2):        # fitted model, Ra in um (synthetic)
    return 10.5 + 1.2*x1 - 0.4*x2 + 0.6*x1**2 + 0.3*x2**2

g = np.linspace(-1.5, 1.5, 301)
X1, X2 = np.meshgrid(g, g, indexing="ij")
feas = (density(X1, X2) >= 99.3) & (rough(X1, X2) <= 12.0)

# margin = distance (coded units) from each feasible grid point to nearest infeasible point
inf_pts = np.column_stack([X1[~feas], X2[~feas]])
fe_pts = np.column_stack([X1[feas], X2[feas]])
margin = np.empty(len(fe_pts))
for i in range(0, len(fe_pts), 500):
    chunk = fe_pts[i:i+500]
    d = np.sqrt(((chunk[:, None, :] - inf_pts[None, :, :])**2).sum(-1))
    margin[i:i+500] = d.min(axis=1)

def report(label, idx):
    x1, x2 = fe_pts[idx]
    P, v = Pc + dP*x1, vc + dv*x2
    print(f"{label:28s} P={P:6.1f} W  v={v:6.0f} mm/s  density={density(x1,x2):.2f}%  "
          f"Ra={rough(x1,x2):.2f} um  margin={margin[idx]:.2f}  rate={v*h*t:.1f} mm3/s")

print(f"feasible area fraction of tested square: {feas.mean()*100:.1f} %")
report("max-margin point", margin.argmax())
ok = margin >= 0.30
speeds = np.where(ok, vc + dv*fe_pts[:, 1], -np.inf)
report("fastest with margin >= 0.30", int(np.argmax(speeds)))
pk = np.argmax(density(fe_pts[:,0], fe_pts[:,1]))
report("density peak (no margin check)", pk)
```

**Output**

```text
feasible area fraction of tested square: 31.9 %
max-margin point             P= 199.4 W  v=   924 mm/s  density=99.65%  Ra=10.67 um  margin=0.76  rate=2.8 mm3/s
fastest with margin >= 0.30  P= 211.4 W  v=  1092 mm/s  density=99.47%  Ra=10.92 um  margin=0.30  rate=3.3 mm3/s
density peak (no margin check) P= 206.6 W  v=   926 mm/s  density=99.67%  Ra=10.98 um  margin=0.54  rate=2.8 mm3/s
```

The three points illustrate the trade-off. The max-margin point sits well inside the window, the fastest point with a margin of at least 0.30 gains about 18% build rate at the price of lower density and a smaller margin, and the density peak is not the most robust point because the roughness constraint limits it on one side. The margin threshold of 0.30 coded units corresponds to about 9 W in power and 60 mm/s in speed in this example, and this threshold should be set from the measured variability, such as plate-position and powder-lot spread.

#### Process Capability

Once a candidate point is chosen, repeated coupons over positions and builds give a mean $\mu$ and a standard deviation $s$ of each response. The process capability index for a lower specification limit (LSL) and an upper limit (USL) is:

$$C_{pk}=\min\!\left(\frac{USL-\mu}{3s},\ \frac{\mu-LSL}{3s}\right)$$

**Example**

Comparing the capability of density at a point well inside the window and at a point near the window edge, with eight independent coupons each and a lower specification of 99.30%.

```python
import statistics as st

LSL = 99.30   # lower spec on relative density, %
points = {
    "max-margin point":  [99.66, 99.63, 99.68, 99.61, 99.64, 99.67, 99.62, 99.65],
    "window-edge point": [99.52, 99.38, 99.47, 99.31, 99.55, 99.42, 99.36, 99.49],
}
print("setting             mean    sd     Cpk(lower)")
for name, y in points.items():
    m, s = st.mean(y), st.stdev(y)
    cpk = (m - LSL) / (3 * s)
    print(f"{name:18s}  {m:6.3f}  {s:5.3f}  {cpk:8.2f}")
```

**Output**

```text
setting             mean    sd     Cpk(lower)
max-margin point     99.645  0.024      4.69
window-edge point    99.438  0.084      0.55
```

Near the boundary the scatter increases as well as the mean falling, so capability drops sharply. A $C_{pk}$ below 1 indicates that a meaningful fraction of parts is expected to violate the limit. These values come from synthetic data, and with only eight coupons the sample standard deviation is itself uncertain, so a capability study needs enough independent builds to be credible.

### How the Window Shifts

| Change | Effect on the window | Reason |
| --- | --- | --- |
| Thicker layer $t$ | LOF boundary moves to higher energy, window narrows, productivity rises | More powder must be melted and penetration must increase |
| Larger hatch spacing $h$ | LOF boundary moves to higher energy | Less overlap between tracks |
| Larger spot size or defocus | Keyhole boundary moves to higher power, melt-pool width increases | Lower power density, wider pool |
| Higher bed or baseplate preheat | Window shifts toward lower power, residual stress falls | Smaller temperature rise to reach melting |
| Higher absorptivity (powder, surface, wavelength) | Window shifts toward lower power | More of the delivered power is absorbed |
| Powder size distribution, oxygen level, flowability | Shifts the boundaries and widens scatter | Changes packing, absorptivity, wetting |
| Spatter and plume attenuation, gas flow | Effective power at the bed changes by position | Beam transmission and redeposition vary |
| Scan vector length and inter-layer time | Heat accumulation shifts the keyhole and overheating boundary | Short vectors and small cross-sections retain heat |
| Part geometry (small cross-sections, overhangs) | Different window from bulk cubes | Heat flow is restricted |
| Machine optics and power calibration | Entire map shifts | Delivered power and spot differ from nominal |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img" aria-labelledby="shift-title">
<title id="shift-title">Window Shift With Layer Thickness (svg_diagram)</title>
<rect width="780" height="380" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Window Shift With Layer Thickness (svg_diagram)</text>
<polygon points="80,50 360,50 80,250" fill="#f5b7b1" />
<polygon points="120,320 500,150 500,320" fill="#fdebd0" />
<polygon points="80,250 360,50 500,50 500,150 120,320 80,320" fill="#d5f5e3" />
<polygon points="80,250 360,50 500,50 500,100 120,270 80,288" fill="#82e0aa" />
<line x1="80" y1="250" x2="360" y2="50" stroke="#922b21" stroke-width="2" stroke-dasharray="6,4" />
<line x1="120" y1="320" x2="500" y2="150" stroke="#935116" stroke-width="2" stroke-dasharray="6,4" />
<line x1="120" y1="270" x2="500" y2="100" stroke="#1e8449" stroke-width="2" stroke-dasharray="6,4" />
<rect x="80" y="50" width="420" height="270" fill="none" stroke="#444444" stroke-width="2" />
<text x="170" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#922b21">Keyhole / excess energy</text>
<text x="330" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">t = 60 µm window</text>
<text x="330" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">t = 30 µm only</text>
<text x="370" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#935116">Lack of fusion (both)</text>
<text x="290" y="350" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Scan speed v (increasing to the right)</text>
<text x="30" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111" transform="rotate(-90 30 185)">Laser power P (increasing upward)</text>
<text x="520" y="80" font-family="sans-serif" font-size="12" fill="#111111">Thicker layers raise productivity</text>
<text x="520" y="96" font-family="sans-serif" font-size="12" fill="#111111">but the LOF boundary moves up,</text>
<text x="520" y="112" font-family="sans-serif" font-size="12" fill="#111111">so the window narrows.</text>
<text x="520" y="150" font-family="sans-serif" font-size="12" fill="#111111">The keyhole boundary changes</text>
<text x="520" y="166" font-family="sans-serif" font-size="12" fill="#111111">little with layer thickness.</text>
<text x="520" y="204" font-family="sans-serif" font-size="12" fill="#111111">Schematic only: real boundaries</text>
<text x="520" y="220" font-family="sans-serif" font-size="12" fill="#111111">depend on alloy, machine, and</text>
<text x="520" y="236" font-family="sans-serif" font-size="12" fill="#111111">hatch spacing, and must be</text>
<text x="520" y="252" font-family="sans-serif" font-size="12" fill="#111111">measured for the target process.</text>
</svg>

### Parameter Families and Region-Specific Windows

A single window rarely governs every part of a layer. Build-preparation software commonly assigns different parameter sets to different regions of a part, and each set has its own window and its own priorities.

| Region | Definition | Window priority |
| --- | --- | --- |
| Core (infill) | Interior with solid material above and below | Productivity and full density |
| Contour (border) | Outline scan | Dimensional accuracy and surface finish |
| Downskin | Region with powder beneath it (overhangs) | Limit dross, sagging, and overheating, usually with reduced linear energy |
| Upskin | Region with nothing above it (top surfaces) | Full densification and smooth surface, sometimes with remelting |
| Thin walls and small features | Features comparable to the melt-pool width | Avoid heat accumulation and distortion, control dimensions |
| Support structures | Sacrificial structures | Anchoring, easy removal, low scan time |

The core window is mapped first, because the other sets are derived from a validated dense baseline. A window found on bulk cubes can shrink on thin sections and overhangs, where heat conduction is limited, so confirmation on representative geometry is required.

### Material Considerations

| Alloy family | Window character | Notes |
| --- | --- | --- |
| Aluminium alloys (e.g., AlSi10Mg) | High reflectivity and conductivity, so high power is needed and the window can be narrow | Strong curling, spatter, and gas-flow sensitivity |
| Austenitic stainless steel (e.g., 316L) | Generally wide, forgiving window | Dross at shallow overhangs, spatter at high energy |
| Titanium alloys (e.g., Ti-6Al-4V) | Moderate window, low conductivity means heat accumulation | Oxygen and nitrogen pickup, brittle martensitic microstructure as built |
| Nickel superalloys (e.g., IN718) | Window may be limited by cracking in addition to porosity | Crack-prone grades need extra constraints and often preheat |
| Tool and maraging steels | Moderate porosity window, cracking and hardness constraints | Preheat widens the crack-free window |
| Copper alloys | Very high reflectivity and conductivity, narrow window | May need high power, short wavelength, or special optics |
| Refractory metals | High melting point and brittleness | Often need high preheat to avoid cracking |

These descriptions are qualitative. Absolute power and speed values vary by machine, spot size, layer thickness, and powder, and must be established on the target system.

### Electron Beam PBF

In electron beam PBF, the relevant factors differ: beam current, scan speed (often controlled by a speed function that links speed to current), focus offset, line offset (hatch), and a high-temperature preheated powder bed. Windows are commonly drawn in terms of line energy and focus offset, with boundaries from LOF, swelling (surface bulging from overheating), and smoke or powder-charging events. The details depend strongly on the vendor's control software and process "themes" [machine- and vendor-specific].

### In-Situ Monitoring and Map Refinement

In-situ sensing can verify that a part is being built inside the mapped window and can refine the map over time:

| Sensor | Signal | Use |
| --- | --- | --- |
| Coaxial photodiode | Thermal emission intensity | Detect overheating and lack-of-energy regions |
| Coaxial melt-pool camera | Melt-pool area, shape | Detect keyholing and instabilities |
| Off-axis thermal camera | Layer temperature field | Heat accumulation, hot spots |
| Layer imaging | Powder spreading, super-elevation | Recoating faults |
| Spatter and plume imaging | Spatter counts, plume size | Gas-flow and energy-related drift |

A signal can be mapped over the $P$–$v$ plane and tied to defect classes found by metallography or CT, so that sensor thresholds mark the window boundary. Such thresholds require calibration for each machine and alloy, and the relation between a signal and a defect is statistical, not deterministic [calibration-dependent].

### Transfer Between Machines and Powder Lots

A window established on one machine cannot be assumed to hold on another. Sources of mismatch include actual delivered power, beam diameter and profile, scanner field distortion, gas-flow design, powder absorptivity, and software scan-strategy details. A practical transfer procedure:

1. Measure delivered laser power at the bed with a power meter, and characterize the spot size and profile.
2. Compare dimensionless groups ($\Pi_P$, $Pe$) between the machines to predict how the window should shift, treating the result as an initial estimate.
3. Reproduce a reduced version of the map (single tracks and a small cube array) around the predicted window.
4. Confirm with independent coupons at several plate positions, using at least two powder lots.
5. Re-qualify the full parameter family (contour, downskin, upskin, supports) on the new machine.

### Defect Diagnosis by Map Location

| Observation | Likely region | Typical response |
| --- | --- | --- |
| Irregular, planar voids between tracks or layers | Low-energy side (LOF) | Increase energy, reduce $h$ or $t$, check powder spreading |
| Round pores, often deep in the melt pool | High power, low speed (keyhole) | Reduce power or increase speed, adjust focus |
| Bead trains, discontinuous tracks | High speed, elongated pools (balling) | Reduce speed or raise power moderately, check oxygen |
| Spatter, rough or beaded surface | High power density | Lower power density, optimize gas flow |
| Cracks | Alloy-dependent, often at high cooling rates | Preheat, reduce speed, change scan strategy, modify alloy composition if possible |
| Density scatter across the plate | Near a boundary, or position effects | Move toward the center of the window, check gas flow and power calibration |
| Good density but poor roughness | Inside the density window, outside the roughness window | Tune contour, downskin, and upskin sets |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Relying on $E_v$ as the only descriptor | Window shape is missed | Vary $P$ and $v$ independently |
| Window defined by density only | Roughness, cracking, and productivity violated | Overlay all constraints |
| Choosing the model optimum | Operating point too close to a boundary | Maximize margin, check capability |
| Mapping only on cubes | Window fails on thin walls and overhangs | Validate on representative geometry |
| Too few points near boundaries | Poorly located boundary | Add sampling near predicted boundaries |
| No randomization across the plate | Position effects mistaken for process effects | Randomize or block coupon positions |
| Single density measurement method | Hidden defect type | Combine Archimedes with sections or CT |
| Applying a map from another machine unchanged | Defects at the supposed optimum | Recalibrate and confirm |
| Ignoring powder aging and lot changes | Window drifts | Track powder state, requalify after changes |
| Trusting analytical models beyond conduction mode | Keyhole and balling not captured | Treat models as guides and verify experimentally |

### Workflow Diagram

```mermaid
flowchart TD
    A["Define requirements: density, roughness, cracking, productivity"] --> B["Estimate window with analytical model: width, LOF, normalized enthalpy"]
    B --> C["Single-track grid on powder layer"]
    C --> D["Select hatch spacing and layer thickness from track geometry"]
    D --> E["Print cube array over P-v with randomized positions"]
    E --> F["Measure density, defect type, roughness, hardness"]
    F --> G["Fit response models and classify defect regions"]
    G --> H["Overlay constraints to obtain feasible region"]
    H --> I["Compute margin and productivity"]
    I --> J{"Margin and capability adequate?"}
    J -- No --> K["Add boundary samples, revise constraints, or adjust h and t"]
    K --> E
    J -- Yes --> L["Select operating point with margin"]
    L --> M["Confirm at several plate positions and powder lots"]
    M --> N["Derive downskin, upskin, contour, and support windows"]
    N --> O["Validate on representative geometry and mechanical tests"]
    O --> P["Lock parameters and monitor in situ for drift"]
```

### Best-Practice Checklist

- Treat power and speed as independent axes, and use energy density only as a summary.
- Start from an analytical estimate of the window, then verify with single tracks and cross-sections.
- Choose hatch spacing and layer thickness from the measured melt-pool geometry and check the overlap criterion.
- Combine several density and defect measurements, so that LOF and keyhole porosity are distinguished.
- Overlay every relevant constraint (density, roughness, cracking, residual stress, productivity) before defining the window.
- Select the operating point from margin and capability, and not only from the predicted optimum.
- Sample more densely near predicted boundaries, and quantify boundary uncertainty.
- Randomize or block plate positions, and test for position and powder-lot effects.
- Derive and validate separate windows for contour, downskin, upskin, thin features, and supports.
- Confirm the final point on representative geometry and with independent coupons.
- Use in-situ monitoring to detect drift away from the window, with thresholds calibrated against defects.
- Re-qualify the map after a change in machine, optics, powder lot, layer thickness, atmosphere, or software version.

**Conclusion**

A process window is the region of the parameter space in which a PBF process meets all of its requirements, and a process map is the tool that locates it and shows what happens outside it. The low-energy boundary is set by lack of fusion, the high-energy boundary by keyholing and instability, and further boundaries come from balling, spatter, cracking, residual stress, surface finish, and productivity. Analytical models such as the Rosenthal width and the normalized enthalpy suggest where the boundaries lie, and experiments on single tracks, cubes, and representative geometry establish where they actually are. Dimensionless variables help compare alloys and machines, but they do not remove the need for calibration. Good practice overlays all constraints, selects an operating point with margin and verified capability, and re-qualifies the map whenever the machine, powder, layer thickness, or geometry changes.

**Related Topics**

- Design of experiments for parameter development
- Melt-pool dynamics, keyhole and conduction modes, and balling
- Porosity formation mechanisms: lack of fusion, keyhole, and gas porosity
- Overhangs, downskin and upskin parameter sets
- Thin walls, small features and contour optimization
- Scan strategy optimization (stripe width, island size, layer rotation)
- Solidification cracking and strain-age cracking in PBF alloys
- Residual stress, distortion, and geometric compensation
- Powder characterization, reuse, and its effect on process windows
- In-situ process monitoring and closed-loop control
- Machine-to-machine transfer and process qualification