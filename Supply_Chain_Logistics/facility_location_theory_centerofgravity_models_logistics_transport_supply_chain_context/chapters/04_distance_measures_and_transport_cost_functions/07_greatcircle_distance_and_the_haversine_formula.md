## Great-Circle Distance and the Haversine Formula

### Overview

A **great circle** is the intersection of a sphere with a plane through its center. On a spherical Earth model, the shortest surface path between two points is the shorter arc of the great circle through them. This **great-circle distance** is the baseline measure for long-haul air, ocean, and pipeline logistics, and for first-pass network screening where road or rail distances are not yet available.

The **haversine formula** computes this distance from two latitude/longitude pairs. It is numerically stable for small separations, where the older spherical law of cosines loses precision.

Historical note: the haversine function was tabulated in the early 1800s (José de Mendoza y Ríos, 1801), and the name "haversine" ("half versed sine") was coined by James Inman in 1835.

For facility location, the great-circle distance serves as:

- a distance metric in weighted center-of-gravity and Weber-type models over large regions
- the base for transport cost functions of the form $C=F+r\,d$
- a lower bound on any surface route length, from which circuity-adjusted distances are built

### Geometric Foundations

**Spherical model.** Points are described by geodetic latitude $\varphi$ (positive north, $-90^\circ$ to $+90^\circ$) and longitude $\lambda$ (positive east). All trigonometric functions below require **radians**.

The **central angle** $c$ between two points is the angle subtended at the Earth's center. On a sphere of radius $R$:

$$d=R\,c$$

The largest possible great-circle distance is half the circumference, $\pi R$, reached at antipodal points.

**Unit-vector form.** Each point maps to a unit vector:

$$\mathbf{u}=(\cos\varphi\cos\lambda,\ \cos\varphi\sin\lambda,\ \sin\varphi)$$

The central angle satisfies $\cos c=\mathbf{u}_1\cdot\mathbf{u}_2$. The chord length is $\lVert\mathbf{u}_1-\mathbf{u}_2\rVert=2\sin(c/2)$.

**Choice of radius.** The Earth is an oblate ellipsoid, so any single $R$ is a compromise.

| Radius | Value (km) | Typical use |
| --- | --- | --- |
| Mean radius $R_1=(2a+b)/3$ (IUGG) | 6371.0088 | Default for general-purpose haversine |
| Equatorial $a$ (WGS-84) | 6378.137 | Slightly overestimates distance away from the equator |
| Polar $b$ (WGS-84) | 6356.752 | Rarely used |
| Legacy rounded mean | 6371.0 | Many libraries; differs from $R_1$ by about 0.0001% |

**Useful conversions** (at $R=6371.0088$ km):

- 1° of arc is about 111.195 km.
- 1° of longitude at latitude $\varphi$ spans about $111.195\cos\varphi$ km. At 14.6°N this is 107.604 km.
- 1 nautical mile is exactly 1.852 km, historically defined as about one arcminute of a great circle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 320" width="460" height="320" role="img">
<title>Spherical Triangle for Great-Circle Distance (svg_diagram)</title>
<text x="230" y="20" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Spherical Triangle for Great-Circle Distance (svg_diagram)</text>
<circle cx="230" cy="175" r="120" fill="#4a90d9" fill-opacity="0.08" stroke="currentColor" stroke-width="1.5" />
<ellipse cx="230" cy="175" rx="120" ry="32" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" />
<path d="M230,55 Q145,105 172,190" fill="none" stroke="#4a90d9" stroke-width="2" />
<path d="M230,55 Q315,100 300,185" fill="none" stroke="#4a90d9" stroke-width="2" />
<path d="M172,190 Q236,222 300,185" fill="none" stroke="#d9534f" stroke-width="3" />
<circle cx="230" cy="55" r="5" fill="currentColor" />
<circle cx="172" cy="190" r="5" fill="#d9534f" />
<circle cx="300" cy="185" r="5" fill="#d9534f" />
<text x="230" y="44" text-anchor="middle" font-size="12" fill="currentColor">P: North Pole</text>
<text x="164" y="210" text-anchor="end" font-size="12" fill="currentColor">A (φ1, λ1)</text>
<text x="308" y="205" text-anchor="start" font-size="12" fill="currentColor">B (φ2, λ2)</text>
<text x="132" y="120" text-anchor="end" font-size="12" fill="currentColor">PA = 90° − φ1</text>
<text x="326" y="112" text-anchor="start" font-size="12" fill="currentColor">PB = 90° − φ2</text>
<text x="232" y="96" text-anchor="middle" font-size="12" fill="currentColor">Δλ</text>
<text x="236" y="244" text-anchor="middle" font-size="12" fill="currentColor">AB = c (central angle), d = R·c</text>
<text x="230" y="284" text-anchor="middle" font-size="12" fill="currentColor">cos c = sin φ1 sin φ2 + cos φ1 cos φ2 cos Δλ</text>
<text x="230" y="304" text-anchor="middle" font-size="11" fill="currentColor">Schematic projection, not to scale</text>
</svg>

### Deriving the Haversine Formula

**The haversine function:**

$$\operatorname{hav}\theta=\sin^2\frac{\theta}{2}=\frac{1-\cos\theta}{2}$$

**Starting point.** Apply the spherical law of cosines to the triangle formed by the North Pole and the two points. The sides adjacent to the pole are $90^\circ-\varphi_1$ and $90^\circ-\varphi_2$, and the included angle is $\Delta\lambda=\lambda_2-\lambda_1$:

$$\cos c=\sin\varphi_1\sin\varphi_2+\cos\varphi_1\cos\varphi_2\cos\Delta\lambda$$

**Rewrite in haversines.** Add and subtract $\cos\varphi_1\cos\varphi_2$ and use $\cos\Delta\varphi=\cos\varphi_1\cos\varphi_2+\sin\varphi_1\sin\varphi_2$:

$$\cos c=\cos\Delta\varphi-\cos\varphi_1\cos\varphi_2\,(1-\cos\Delta\lambda)$$

Substituting $1-\cos\theta=2\operatorname{hav}\theta$ and dividing by 2 gives the **haversine law**:

$$\operatorname{hav}c=\operatorname{hav}\Delta\varphi+\cos\varphi_1\cos\varphi_2\operatorname{hav}\Delta\lambda$$

**Computational form.** Let $a=\operatorname{hav}c$:

$$a=\sin^2\frac{\Delta\varphi}{2}+\cos\varphi_1\cos\varphi_2\sin^2\frac{\Delta\lambda}{2}$$



$$c=2\operatorname{atan2}\left(\sqrt{a},\sqrt{1-a}\right)=2\arcsin\sqrt{a}$$



$$d=R\,c$$

**Key Points**

- The `atan2` form is better conditioned than `arcsin` when $a$ approaches 1 (near-antipodal points). Rounding can also push $a$ slightly above 1, so clamp $a$ to $[0,1]$ before taking square roots.
- The formula is symmetric in the two points and returns 0 for identical points.
- Longitude wrap-around needs no special handling, because $\sin^2(\Delta\lambda/2)$ has period $2\pi$ in $\Delta\lambda$. A difference of 360° gives the same result as 0°.
- The haversine form avoids subtracting two nearly equal numbers (as $\cos c\to1$), which is the cause of the law of cosines' precision loss for short distances.

### Alternative Formulas and Numerical Behavior

| Method | Expression (core idea) | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Spherical law of cosines | $c=\arccos(\ldots)$ | Simplest | Loses precision for very small $c$ because $\arccos$ is ill-conditioned near 1 |
| Haversine | $c=2\operatorname{atan2}(\sqrt a,\sqrt{1-a})$ | Stable at small $c$; simple | Spherical Earth error |
| Spherical Vincenty (atan2 form) | $c=\operatorname{atan2}(\text{cross},\text{dot})$ | Well-conditioned at every separation | Slightly more operations |
| 3D chord | $c=2\arcsin(\lVert\mathbf{u}_1-\mathbf{u}_2\rVert/2)$ | Convenient for vectorized and Cartesian pipelines | Needs unit vectors |
| Equirectangular approximation | $d\approx R\sqrt{(\Delta\lambda\cos\varphi_m)^2+\Delta\varphi^2}$ | Very cheap | Degrades with distance and latitude; unreliable near poles and across the ±180° meridian |
| Vincenty inverse (ellipsoid) | Iterative on the ellipsoid | High accuracy on WGS-84 | Can fail to converge for nearly antipodal points |
| Karney geodesic (GeographicLib) | Series-based, robust | Accuracy on the order of nanometers on WGS-84; handles all cases | Heavier dependency |

**Spherical Vincenty form** (the same sphere, a numerically robust arrangement):

$$c=\operatorname{atan2}\left(\sqrt{(\cos\varphi_2\sin\Delta\lambda)^2+(\cos\varphi_1\sin\varphi_2-\sin\varphi_1\cos\varphi_2\cos\Delta\lambda)^2},\ \sin\varphi_1\sin\varphi_2+\cos\varphi_1\cos\varphi_2\cos\Delta\lambda\right)$$

**Equirectangular approximation**, with $\varphi_m=(\varphi_1+\varphi_2)/2$:

$$d\approx R\sqrt{\left(\Delta\lambda\cos\varphi_m\right)^2+\left(\Delta\varphi\right)^2}$$

### Implementation

```python
import math

R_MEAN = 6371.0088  # km, IUGG mean radius

def haversine(lat1, lon1, lat2, lon2, r=R_MEAN):
    p1, p2 = math.radians(lat1), math.radians(lat2)
    dphi = p2 - p1
    dlmb = math.radians(lon2 - lon1)
    a = math.sin(dphi / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dlmb / 2) ** 2
    a = min(1.0, max(0.0, a))  # guard against rounding outside [0, 1]
    c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a))
    return r * c

def law_of_cosines(lat1, lon1, lat2, lon2, r=R_MEAN):
    p1, p2 = math.radians(lat1), math.radians(lat2)
    dl = math.radians(lon2 - lon1)
    x = math.sin(p1) * math.sin(p2) + math.cos(p1) * math.cos(p2) * math.cos(dl)
    x = min(1.0, max(-1.0, x))
    return r * math.acos(x)

def equirect(lat1, lon1, lat2, lon2, r=R_MEAN):
    p1, p2 = math.radians(lat1), math.radians(lat2)
    x = math.radians(lon2 - lon1) * math.cos((p1 + p2) / 2)
    y = p2 - p1
    return r * math.hypot(x, y)

def bearing(lat1, lon1, lat2, lon2):
    """Initial bearing in degrees clockwise from north, in [0, 360)."""
    p1, p2 = math.radians(lat1), math.radians(lat2)
    dl = math.radians(lon2 - lon1)
    y = math.sin(dl) * math.cos(p2)
    x = math.cos(p1) * math.sin(p2) - math.sin(p1) * math.cos(p2) * math.cos(dl)
    return (math.degrees(math.atan2(y, x)) + 360) % 360

def midpoint(lat1, lon1, lat2, lon2):
    p1, l1, p2 = math.radians(lat1), math.radians(lon1), math.radians(lat2)
    dl = math.radians(lon2 - lon1)
    bx = math.cos(p2) * math.cos(dl)
    by = math.cos(p2) * math.sin(dl)
    p3 = math.atan2(math.sin(p1) + math.sin(p2), math.hypot(math.cos(p1) + bx, by))
    l3 = l1 + math.atan2(by, math.cos(p1) + bx)
    return math.degrees(p3), (math.degrees(l3) + 540) % 360 - 180

def destination(lat, lon, brg, dist, r=R_MEAN):
    p1, l1 = math.radians(lat), math.radians(lon)
    th, d = math.radians(brg), dist / r
    p2 = math.asin(math.sin(p1) * math.cos(d) + math.cos(p1) * math.sin(d) * math.cos(th))
    l2 = l1 + math.atan2(math.sin(th) * math.sin(d) * math.cos(p1),
                         math.cos(d) - math.sin(p1) * math.sin(p2))
    return math.degrees(p2), (math.degrees(l2) + 540) % 360 - 180
```

**Example**

Three routes are evaluated (airport coordinates are approximate): Manila (NAIA) to Mactan-Cebu, New York (JFK) to London (Heathrow), and Singapore (Changi) to Sydney.

```python
routes = {
    "Manila-Cebu": (14.5086, 121.0194, 10.3075, 123.9794),
    "JFK-LHR": (40.6413, -73.7781, 51.4700, -0.4543),
    "Singapore-Sydney": (1.3644, 103.9915, -33.9399, 151.1753),
}
for name, (la1, lo1, la2, lo2) in routes.items():
    h = haversine(la1, lo1, la2, lo2)
    c = law_of_cosines(la1, lo1, la2, lo2)
    e = equirect(la1, lo1, la2, lo2)
    b = bearing(la1, lo1, la2, lo2)
    m = midpoint(la1, lo1, la2, lo2)
    print(f"{name}: haversine={h:.3f} km, cosines={c:.3f} km, equirect={e:.3f} km, "
          f"bearing={b:.2f} deg, midpoint=({m[0]:.4f}, {m[1]:.4f})")
```

**Output**

```text
Manila-Cebu: haversine=567.007 km, cosines=567.007 km, equirect=567.055 km, bearing=145.14 deg, midpoint=(12.4121, 122.5113)
JFK-LHR: haversine=5540.019 km, cosines=5540.019 km, equirect=5784.726 km, bearing=51.35 deg, midpoint=(52.2167, -41.3027)
Singapore-Sydney: haversine=6294.269 km, cosines=6294.269 km, equirect=6385.334 km, bearing=133.21 deg, midpoint=(-17.6706, 125.2581)
```

At these distances the law of cosines and haversine agree to the printed precision. The equirectangular approximation is nearly exact for the 567 km Manila–Cebu leg but overshoots by about 245 km on the transatlantic route.

**Round-trip check with `destination`:**

```python
brg = bearing(14.5086, 121.0194, 10.3075, 123.9794)
dist = haversine(14.5086, 121.0194, 10.3075, 123.9794)
lat, lon = destination(14.5086, 121.0194, brg, dist)
print(f"({lat:.6f}, {lon:.6f})")
```

```text
(10.307500, 123.979400)
```

The bearing and distance reproduce the destination point.

**Short-baseline precision test**, comparing haversine with the law of cosines over true separations of 1 km and 1 m (north-south, near Manila):

```python
lat, lon = 14.5995, 120.9842
for d_km in (1.0, 0.001):
    lat2 = lat + math.degrees(d_km / R_MEAN)
    print(f"true={d_km} km  haversine={haversine(lat, lon, lat2, lon)!r}  "
          f"cosines={law_of_cosines(lat, lon, lat2, lon)!r}")
```

```text
true=1.0 km  haversine=1.0000000000000668  cosines=1.0000000034828231
true=0.001 km  haversine=0.0010000000001606293  cosines=0.0010047021439912355
```

On the 1 m baseline the law of cosines is off by about 4.7 mm (0.47%), while haversine is accurate to roughly 1e-10 relative. Exact digits can differ slightly across platforms and Python versions.

**Antipodal behavior:**

```text
haversine(0, 0, 0, 180)       = 20015.114 km   (equals pi * R)
haversine(0, 0, 0, 179.9999)  = 20015.103 km
```

### Companion Calculations

**Initial bearing** (forward azimuth from point 1 toward point 2):

$$\theta=\operatorname{atan2}\left(\sin\Delta\lambda\cos\varphi_2,\ \cos\varphi_1\sin\varphi_2-\sin\varphi_1\cos\varphi_2\cos\Delta\lambda\right)$$

Along a great circle the bearing changes continuously (except along meridians and the equator). The final bearing at the destination is the reverse bearing plus 180°.

**Midpoint:**

$$B_x=\cos\varphi_2\cos\Delta\lambda,\qquad B_y=\cos\varphi_2\sin\Delta\lambda$$



$$\varphi_m=\operatorname{atan2}\left(\sin\varphi_1+\sin\varphi_2,\ \sqrt{(\cos\varphi_1+B_x)^2+B_y^2}\right),\qquad \lambda_m=\lambda_1+\operatorname{atan2}\left(B_y,\ \cos\varphi_1+B_x\right)$$

**Destination** from $(\varphi_1,\lambda_1)$ with bearing $\theta$ and angular distance $\delta=d/R$:

$$\varphi_2=\arcsin\left(\sin\varphi_1\cos\delta+\cos\varphi_1\sin\delta\cos\theta\right)$$



$$\lambda_2=\lambda_1+\operatorname{atan2}\left(\sin\theta\sin\delta\cos\varphi_1,\ \cos\delta-\sin\varphi_1\sin\varphi_2\right)$$

**Vectorized pairwise matrix** (for demand-to-candidate-site tables; not benchmarked here):

```python
import numpy as np

def haversine_matrix(lat, lon, r=6371.0088):
    phi, lam = np.radians(lat), np.radians(lon)
    dphi = phi[:, None] - phi[None, :]
    dlam = lam[:, None] - lam[None, :]
    a = np.sin(dphi / 2) ** 2 + np.cos(phi)[:, None] * np.cos(phi)[None, :] * np.sin(dlam / 2) ** 2
    return 2 * r * np.arcsin(np.sqrt(np.clip(a, 0.0, 1.0)))
```

### Accuracy and Error Analysis

**Sources of error**

1. **Spherical versus ellipsoidal Earth.** The haversine distance is the exact great-circle distance on a sphere of the chosen radius. Compared with a WGS-84 geodesic, the difference is commonly cited as up to roughly 0.5%, depending on latitude, azimuth, and radius choice. [Inference: this typical bound is not derived here, and your own routes may fall outside it.]
2. **Radius choice.** Changing $R$ rescales every distance proportionally. Using $a$ instead of $R_1$ inflates all distances by about 0.11%.
3. **Coordinate precision.** The fifth decimal place of a degree is about 1.1 m. Rounded coordinates set a floor on accuracy for short distances.
4. **Surface only.** Elevation and altitude are ignored.

**Comparison against an ellipsoidal reference.** The reference values below come from an iterative Vincenty inverse solution on WGS-84, using a hand-written implementation. Cross-check against GeographicLib before relying on them in production.

| Route | Haversine (km) | Vincenty WGS-84 (km) | Haversine error | Equirectangular (km) | Equirectangular error |
| --- | --- | --- | --- | --- | --- |
| Manila–Cebu | 567.007 | 565.272 | +0.31% | 567.055 | +0.32% |
| JFK–LHR | 5540.019 | 5554.909 | −0.27% | 5784.726 | +4.14% |
| Singapore–Sydney | 6294.269 | 6288.768 | +0.09% | 6385.334 | +1.54% |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 320" width="460" height="320" role="img">
<title>Distance Error Versus Ellipsoidal Reference (svg_diagram)</title>
<text x="230" y="18" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Distance Error Versus Ellipsoidal Reference (svg_diagram)</text>
<line x1="40" y1="230" x2="440" y2="230" stroke="currentColor" stroke-width="1.5" />
<text x="14" y="130" text-anchor="middle" font-size="11" fill="currentColor" transform="rotate(-90 14 130)">Error vs Vincenty WGS-84 (%)</text>
<rect x="82" y="216" width="24" height="14" fill="#4a90d9" />
<rect x="114" y="216" width="24" height="14" fill="#d9534f" />
<text x="94" y="210" text-anchor="middle" font-size="11" fill="currentColor">+0.31</text>
<text x="126" y="210" text-anchor="middle" font-size="11" fill="currentColor">+0.32</text>
<rect x="202" y="230" width="24" height="12" fill="#4a90d9" />
<rect x="234" y="44" width="24" height="186" fill="#d9534f" />
<text x="214" y="256" text-anchor="middle" font-size="11" fill="currentColor">−0.27</text>
<text x="246" y="38" text-anchor="middle" font-size="11" fill="currentColor">+4.14</text>
<rect x="322" y="226" width="24" height="4" fill="#4a90d9" />
<rect x="354" y="161" width="24" height="69" fill="#d9534f" />
<text x="334" y="220" text-anchor="middle" font-size="11" fill="currentColor">+0.09</text>
<text x="366" y="155" text-anchor="middle" font-size="11" fill="currentColor">+1.54</text>
<text x="110" y="276" text-anchor="middle" font-size="12" fill="currentColor">Manila–Cebu</text>
<text x="230" y="276" text-anchor="middle" font-size="12" fill="currentColor">JFK–LHR</text>
<text x="350" y="276" text-anchor="middle" font-size="12" fill="currentColor">Singapore–Sydney</text>
<rect x="60" y="292" width="12" height="12" fill="#4a90d9" />
<text x="78" y="302" font-size="12" fill="currentColor">Haversine (R = 6371.0088 km)</text>
<rect x="250" y="292" width="12" height="12" fill="#d9534f" />
<text x="268" y="302" font-size="12" fill="currentColor">Equirectangular</text>
</svg>

**Key Points**

- The haversine error depends on latitude and direction. It is positive on some routes and negative on others, so it does not behave as a uniform bias.
- The equirectangular shortcut is acceptable only for short spans away from the poles. Its error grows with separation and latitude.
- For sub-meter or legally binding distances, use an ellipsoidal geodesic algorithm. Planning-grade network design usually tolerates sub-percent spherical error.

### Transport Cost Functions

The great-circle distance enters cost models as the distance argument.

**Distance-proportional cost with a fixed term:**

$$C(d)=F+r\,d$$

Here $F$ is the fixed cost per shipment or trip and $r$ is the rate per unit distance (per tonne-km, for example).

**Surface modes** (road, rail) rarely follow great circles. A **circuity factor** $q\ge1$ adjusts the distance:

$$d_{\text{surface}}\approx q\,d_{\text{GC}}$$

Reported circuity factors for road networks commonly fall around 1.1 to 1.4. [Inference: the value varies with region, terrain, and network density, so calibrate it from local route data.]

**Tapered (distance-decay) rates**, common for freight tariffs, use a concave function such as $C(d)=F+r\,d^{\beta}$ with $0<\beta\le1$. The exponent $\beta$ is an empirical fit parameter.

**Illustrative air-freight example.** The numbers are hypothetical. With $F=1500$ PHP per tonne, $r=4.2$ PHP per tonne-km, and $d=567.007$ km (Manila–Cebu):

$$C=1500+4.2\times567.007\approx3881.43\ \text{PHP per tonne}$$

### Application to Center-of-Gravity Models

**Refresher.** The center-of-gravity method places a single facility at the demand-weighted mean location of $n$ demand points with weights $w_i$. In a plane this is $\bar{x}=\sum w_ix_i/\sum w_i$ (and likewise for $y$). The Weber problem instead minimizes the weighted sum of distances, $\sum w_i\,d(s,s_i)$. It has no closed form and is solved iteratively (for example with Weiszfeld's algorithm).

Over continental or oceanic spans, treating latitude and longitude as planar coordinates distorts distances. Two spherical alternatives follow.

1. **Normalized 3D mean (spherical center of gravity).** Convert each point to a unit vector, take the weighted mean vector, and normalize. This minimizes $\sum w_i\lVert\mathbf{s}-\mathbf{u}_i\rVert^2$ over unit vectors $\mathbf{s}$, which is the weighted sum of squared chord distances. It is **not** the minimizer of the weighted sum of great-circle distances. The mean vector can be zero or near zero for demand spread symmetrically around the globe, in which case the result is undefined or unstable.
2. **Weber on the sphere.** Run a Weiszfeld-style iteration using haversine distances. [Inference: convergence and uniqueness are not guaranteed for widely dispersed demand, so test several starting points.]

```python
def sphere_cog(points):
    """points: list of (lat, lon, weight). Normalized weighted mean of unit vectors."""
    X = Y = Z = W = 0.0
    for lat, lon, w in points:
        p, l = math.radians(lat), math.radians(lon)
        X += w * math.cos(p) * math.cos(l)
        Y += w * math.cos(p) * math.sin(l)
        Z += w * math.sin(p)
        W += w
    X, Y, Z = X / W, Y / W, Z / W
    return math.degrees(math.atan2(Z, math.hypot(X, Y))), math.degrees(math.atan2(Y, X))

pts = [(14.5995, 120.9842, 500), (10.3157, 123.8854, 300), (7.0731, 125.6128, 200)]
lat, lon = sphere_cog(pts)
tw = sum(w for _, _, w in pts)
plat = sum(la * w for la, _, w in pts) / tw
plon = sum(lo * w for _, lo, w in pts) / tw
print(f"spherical: {lat:.5f}, {lon:.5f}")
print(f"planar:    {plat:.5f}, {plon:.5f}")
```

**Output**

```text
spherical: 11.81594, 122.79995
planar:    11.80908, 122.78028
```

The three demand points (Manila 500, Cebu City 300, Davao 200) lie within about 1,000 km of each other, so the two centers differ by roughly 2.3 km [approximate, from 0.0069° of latitude and 0.0197° of longitude]. For continental-scale or high-latitude demand sets the gap grows, and distance-based evaluation of candidate sites should use haversine or an ellipsoidal geodesic.

### Practical Pitfalls

- **Argument order.** Most libraries use (latitude, longitude). GeoJSON and many GIS formats use (longitude, latitude). Swapped arguments silently give wrong distances.
- **Units.** Convert degrees to radians before calling trigonometric functions, and keep $R$ and the output in the same unit (km, miles, or nautical miles).
- **Clamping.** Clamp $a$ in haversine (and the cosine in the law of cosines) to its valid range to avoid `NaN` from `sqrt` or `acos`.
- **Poles and the date line.** Haversine handles both correctly. The equirectangular shortcut does not, because it needs a $\Delta\lambda$ normalized to $[-180^\circ,180^\circ]$ and has degenerate geometry near the poles.
- **Great-circle is a lower bound for surface routing.** Airspace restrictions, coastlines, canals, and weather make real routes longer.
- **Library choices.** For ellipsoidal accuracy use `pyproj.Geod` or GeographicLib rather than a hand-written Vincenty, which can fail to converge near antipodal pairs.

### Method Selection

```mermaid
flowchart TD
    A["Need distance between two lat/lon points"] --> B{"Required accuracy?"}
    B -- "Sub-metre, survey, legal" --> C["Ellipsoidal geodesic: Karney (GeographicLib) or Vincenty"]
    B -- "Planning-grade" --> D{"Separation and region?"}
    D -- "Under ~10 km, away from poles and the 180 meridian, bulk speed needed" --> E["Equirectangular approximation"]
    D -- "General case" --> F["Haversine with atan2 and clamping"]
    D -- "Near-antipodal pairs" --> G["Spherical Vincenty atan2 form"]
    C --> H["Great-circle or geodesic distance d"]
    E --> H
    F --> H
    G --> H
    H --> I{"Surface mode?"}
    I -- "Road or rail" --> J["Apply circuity factor q to d"]
    I -- "Air or sea corridor" --> K["Use d directly, adjust for routing constraints"]
    J --> L["Feed into cost function C = F + r*d"]
    K --> L
```

**Conclusion**

The great-circle distance is the shortest surface path on a spherical Earth, and the haversine formula computes it stably from latitude/longitude pairs. It is accurate to well under one percent of the ellipsoidal geodesic for typical logistics routes. In practice:

- use the `atan2` form with clamping
- choose a consistent Earth radius
- escalate to an ellipsoidal algorithm only when meter-level accuracy matters
- treat the great-circle distance as a lower bound, scaled by a circuity factor for surface modes

The same distance feeds cost functions, distance matrices, and center-of-gravity or Weber location models.

**Related Topics**

- Ellipsoidal geodesics: Vincenty's formulae and Karney's algorithm
- Rhumb lines (loxodromes) versus great circles
- Euclidean, Manhattan, and Minkowski $L_p$ distance metrics
- Circuity factors and network (route) distance estimation
- Weber problem on the plane and the sphere (Weiszfeld algorithm)
- Distance-decay and tapered transport cost functions
- Map projections and their distortion of distance (Web Mercator, equal-area, azimuthal equidistant)
- Geohash, H3, and other spatial indexes for distance-bounded searches
- Nautical, air, and sea route modeling with routing constraints