## Geodesic Distance on the Ellipsoid (Vincenty and Karney)

### Overview

A geodesic on an ellipsoid of revolution is the locally shortest path between two surface points. On the WGS84 ellipsoid it is the "true" surface distance used by GPS, aviation, and marine navigation. A spherical great-circle model (the haversine formula) ignores Earth's flattening and typically differs from the ellipsoidal geodesic by a few tenths of a percent, which can amount to many kilometers on intercontinental routes.

Two algorithms dominate practice:

- **Vincenty's formulae (1975):** an iterative method accurate to about 0.5 mm that is simple to implement but fails to converge for some nearly antipodal point pairs.
- **Karney's algorithm (2013):** a series-based method, implemented in GeographicLib and PROJ, accurate to about 15 nanometers on WGS84 and convergent for all inputs.

In logistics, these methods matter when distance accuracy has legal, safety, or contractual weight (flight planning, maritime routing, geofencing, geodetic quality control), and as a reference for calibrating cheaper approximations.

### Ellipsoid Geometry

#### WGS84 Parameters

| Quantity | Symbol | Value |
| --- | --- | --- |
| Semi-major axis | $a$ | 6378137 m (exact by definition) |
| Inverse flattening | $1/f$ | 298.257223563 |
| Semi-minor axis | $b=(1-f)a$ | 6356752.314245 m |
| First eccentricity squared | $e^2=f(2-f)$ | 0.00669437999014 |
| Second eccentricity squared | $e'^2=e^2/(1-e^2)$ | 0.00673949674228 |
| Third flattening | $n=f/(2-f)$ | 0.00167922038638 |

#### Latitude Types

- **Geodetic latitude $\varphi$:** the angle between the ellipsoid normal and the equatorial plane. This is the latitude in GPS coordinates.
- **Reduced (parametric) latitude $\beta$:** the latitude of the corresponding point on the auxiliary circle of radius $a$, with $\tan\beta=(1-f)\tan\varphi$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 440 340" width="440" height="340" role="img">
<title>Geodetic and reduced latitude on a meridian section (svg_diagram)</title>
<text x="220" y="22" text-anchor="middle" font-size="15" fill="currentColor">Geodetic vs Reduced Latitude (svg_diagram)</text>
<line x1="30" y1="200" x2="410" y2="200" stroke="currentColor" stroke-width="1" opacity="0.5" />
<line x1="200" y1="40" x2="200" y2="330" stroke="currentColor" stroke-width="1" opacity="0.5" />
<circle cx="200" cy="200" r="150" fill="none" stroke="#2e8b57" stroke-width="1.5" stroke-dasharray="6 4" />
<ellipse cx="200" cy="200" rx="150" ry="120" fill="none" stroke="#3b7dd8" stroke-width="2.5" />
<line x1="200" y1="200" x2="306.07" y2="93.93" stroke="currentColor" stroke-width="1.2" />
<line x1="306.07" y1="93.93" x2="306.07" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" opacity="0.7" />
<line x1="238.19" y1="200" x2="331.1" y2="83.9" stroke="#d9534f" stroke-width="1.8" />
<path d="M 240 200 A 40 40 0 0 0 228.28 171.72" fill="none" stroke="#2e8b57" stroke-width="2" />
<path d="M 266.19 200 A 28 28 0 0 0 255.69 178.13" fill="none" stroke="#d9534f" stroke-width="2" />
<circle cx="306.07" cy="115.15" r="4.5" fill="#3b7dd8" />
<circle cx="306.07" cy="93.93" r="4.5" fill="#2e8b57" />
<text x="218" y="190" font-size="13" fill="#2e8b57">β</text>
<text x="262" y="192" font-size="13" fill="#d9534f">φ</text>
<text x="314" y="124" font-size="12" fill="currentColor">P (on ellipse)</text>
<text x="314" y="90" font-size="12" fill="currentColor">Q (on auxiliary circle)</text>
<text x="338" y="84" font-size="12" fill="#d9534f">normal</text>
<text x="372" y="216" font-size="12" fill="currentColor">a</text>
<text x="206" y="62" font-size="12" fill="currentColor">b</text>
<text x="30" y="326" font-size="11" fill="currentColor">Flattening exaggerated for illustration. Blue: ellipse; green dashed: auxiliary circle of radius a.</text>
</svg>

### Geodesics on an Ellipsoid

#### Differential Equations

Parameterized by arc length $s$, a geodesic satisfies:

$$\frac{d\varphi}{ds}=\frac{\cos\alpha}{M},\qquad\frac{d\lambda}{ds}=\frac{\sin\alpha}{N\cos\varphi},\qquad\frac{d\alpha}{ds}=\frac{\sin\alpha\tan\varphi}{N}$$

where $\alpha$ is the azimuth (clockwise from north), $M=a(1-e^2)/(1-e^2\sin^2\varphi)^{3/2}$ is the meridional radius of curvature, and $N=a/\sqrt{1-e^2\sin^2\varphi}$ is the prime-vertical radius.

#### Clairaut's Relation

Along a geodesic, the quantity $\sin\alpha\cos\beta=\sin\alpha_0$ is constant, where $\alpha_0$ is the azimuth at the equator crossing. This relation reduces the problem to quadratures on an auxiliary sphere: the geodesic maps to a great circle with arc length $\sigma$ and longitude $\omega$ on a sphere using $\beta$ as latitude.

#### Quadrature Forms

With $k=e'\cos\alpha_0$, the ellipsoidal distance and longitude are:

$$s=b\int_0^{\sigma}\sqrt{1+k^2\sin^2\sigma'}\,d\sigma'$$



$$\lambda=\omega-f\sin\alpha_0\int_0^{\sigma}\frac{2-f}{1+(1-f)\sqrt{1+k^2\sin^2\sigma'}}\,d\sigma'$$

Vincenty and Karney differ mainly in how they expand these integrals and how they solve for the unknowns.

#### Direct and Inverse Problems

- **Direct problem:** given a start point, azimuth, and distance, find the end point and end azimuth.
- **Inverse problem:** given two points, find the shortest-geodesic distance and the azimuths at both ends. This is the distance computation used in logistics.

### Vincenty's Formulae

#### Inverse Algorithm

Let $L=\lambda_2-\lambda_1$ and $U_i=\arctan\big((1-f)\tan\varphi_i\big)$. Initialize $\lambda=L$ and iterate:

$$\sin\sigma=\sqrt{(\cos U_2\sin\lambda)^2+(\cos U_1\sin U_2-\sin U_1\cos U_2\cos\lambda)^2}$$



$$\cos\sigma=\sin U_1\sin U_2+\cos U_1\cos U_2\cos\lambda,\qquad\sigma=\mathrm{atan2}(\sin\sigma,\cos\sigma)$$



$$\sin\alpha=\frac{\cos U_1\cos U_2\sin\lambda}{\sin\sigma},\qquad\cos^2\alpha=1-\sin^2\alpha$$



$$\cos2\sigma_m=\cos\sigma-\frac{2\sin U_1\sin U_2}{\cos^2\alpha}\quad(\text{set to }0\text{ if }\cos^2\alpha=0)$$



$$C=\frac{f}{16}\cos^2\alpha\,\big[4+f(4-3\cos^2\alpha)\big]$$



$$\lambda_{\text{new}}=L+(1-C)\,f\sin\alpha\,\Big[\sigma+C\sin\sigma\big(\cos2\sigma_m+C\cos\sigma(-1+2\cos^22\sigma_m)\big)\Big]$$

Repeat until $|\lambda_{\text{new}}-\lambda|$ falls below a tolerance (for example $10^{-12}$ rad). Then:

$$u^2=\cos^2\alpha\,\frac{a^2-b^2}{b^2}$$



$$k_1=1+\frac{u^2}{16384}\big\{4096+u^2[-768+u^2(320-175u^2)]\big\},\quad k_2=\frac{u^2}{1024}\big\{256+u^2[-128+u^2(74-47u^2)]\big\}$$



$$\Delta\sigma=k_2\sin\sigma\Big\{\cos2\sigma_m+\tfrac{k_2}{4}\Big[\cos\sigma(-1+2\cos^22\sigma_m)-\tfrac{k_2}{6}\cos2\sigma_m(-3+4\sin^2\sigma)(-3+4\cos^22\sigma_m)\Big]\Big\}$$



$$s=b\,k_1\,(\sigma-\Delta\sigma)$$

The azimuths follow from:

$$\alpha_1=\mathrm{atan2}(\cos U_2\sin\lambda,\ \cos U_1\sin U_2-\sin U_1\cos U_2\cos\lambda)$$



$$\alpha_2=\mathrm{atan2}(\cos U_1\sin\lambda,\ -\sin U_1\cos U_2+\cos U_1\sin U_2\cos\lambda)$$

Here $\sigma_m$ is the auxiliary-sphere arc from the equator to the midpoint of the line, so $2\sigma_m=2\sigma_1+\sigma$.

#### Properties

- **Accuracy:** about 0.5 mm on the ellipsoid. A test implementation reproduced the classic Flinders Peak to Buninyong benchmark: 54972.271 m with initial azimuth 306.86816°.
- **Typical convergence:** 4 to 5 iterations for ordinary routes (the five routes tested below needed 4 or 5).
- **Special cases:** coincident points need an explicit check ($\sin\sigma=0$). Equatorial lines ($\cos^2\alpha=0$) need the $\cos2\sigma_m=0$ rule.
- **Weakness:** the $\lambda$ iteration converges slowly or not at all when the points are nearly antipodal (see the worked example).

### Karney's Algorithm

Karney (2013, *Journal of Geodesy* 87:43–55) addresses the accuracy and robustness limits of Vincenty's method:

- **Series in the third flattening $n$:** the integrals for distance, longitude, and reduced length are expanded as trigonometric series in $\sigma$ with coefficients that are polynomials in $n$. Series are summed with Clenshaw's method. A sixth-order truncation gives about 15 nanometers accuracy on WGS84 in double precision. Higher orders support larger flattenings or higher-precision arithmetic.
- **Inverse solution by Newton's method:** the inverse problem is posed as a root-finding problem in the azimuth on the auxiliary sphere. Good starting values are used, with a special treatment (an "astroid" construction) for nearly antipodal cases and a bisection fallback so that convergence is guaranteed for all inputs.
- **Additional outputs:** reduced length $m_{12}$, geodesic scales $M_{12}$ and $M_{21}$, and geodesic polygon area $S_{12}$, which support error propagation and service-area calculations.
- **Availability:** GeographicLib (C++ with ports to Python, Java, JavaScript, and others), PROJ's geodesic library (used by `pyproj.Geod`), and libraries built on them, such as `geopy.distance.geodesic`.

### Method Comparison

| Method | Typical error | Notes |
| --- | --- | --- |
| Haversine, mean radius | about 0.1% to 0.3% on the routes below; commonly cited worst case about 0.5% | Spherical model; no iteration |
| Lambert long-line formula | about 1.3 ppm (about 1 m per 1000 km) on tested routes | First-order flattening correction; no iteration |
| Vincenty | about 0.5 mm | Fails to converge for some near-antipodal pairs |
| Karney | about 15 nm | Robust for all inputs; more complex to implement |
| Numerical ODE shooting | limited by integrator tolerance | Reference check only; too slow for production |

### Worked Example

**Example**

Ellipsoidal distances for five routes (WGS84). Haversine uses $R=6371.0088$ km. Lambert is the first-order flattening correction. Vincenty is the iterative solution above.

| Route | Haversine (km) | Lambert (km) | Vincenty (km) | Iterations | $\alpha_1$ | $\alpha_2$ |
| --- | --- | --- | --- | --- | --- | --- |
| Manila to Cebu City | 571.026 | 569.217 | 569.218206 | 5 | 146.0292° | 146.6556° |
| Manila to Singapore | 2392.709 | 2389.646 | 2389.649360 | 5 | 233.7298° | 231.3143° |
| Manila to Tokyo | 2991.803 | 2987.010 | 2987.013896 | 5 | 35.2169° | 43.3415° |
| Manila to Los Angeles | 11743.175 | 11759.478 | 11759.462713 | 4 | 47.6372° | 120.4246° |
| London to New York | 5570.230 | 5585.234 | 5585.233579 | 4 | 288.3690° | 231.2412° |

Deviations from the Vincenty result:

| Route | Haversine minus Vincenty | Lambert minus Vincenty |
| --- | --- | --- |
| Manila to Cebu City | +1807.9 m (+0.318%) | −0.72 m |
| Manila to Singapore | +3059.2 m (+0.128%) | −3.12 m |
| Manila to Tokyo | +4788.9 m (+0.160%) | −4.03 m |
| Manila to Los Angeles | −16287.7 m (−0.139%) | +15.63 m |
| London to New York | −15003.7 m (−0.269%) | +0.18 m |

**Independent check.** For each route, integrating the geodesic differential equations numerically from the first point, using Vincenty's initial azimuth and distance, landed within 0.055 mm of the target point (0.000 to 0.017 mm for the other four routes). Feeding the Manila to Los Angeles azimuth and distance back into the direct formula recovered Los Angeles to display precision.

**Near-antipodal behavior (start at 0°N, 0°E):**

| End point | Vincenty result | Reference (numerical shooting) |
| --- | --- | --- |
| 0.5°N, 179.5°E | converged after 182 iterations: 19936288.579 m, $\alpha_1=25.6719°$ | 19936288.579 m, $\alpha_1=25.671873°$ |
| 0.5°N, 179.6°E | converged after 1841 iterations: 19940667.733 m | not computed |
| 0.5°N, 179.7°E | no convergence ($\lambda$ alternates between about 180.058° and 179.630°) | 19944127.421 m, $\alpha_1=15.556883°$ |
| 0°N, 179.9°E | no convergence | 20003008.422 m, $\alpha_1=9.545673°$ |

In the last case, the equatorial path ($a\Delta\lambda=20026376$ m) is not the shortest. The shortest geodesic leaves the equator and is about 23.4 km shorter. Vincenty's iteration keeps seeking the equatorial solution and never settles. The iteration counts apply to the tolerance of $10^{-12}$ rad used here, and the reference values were computed here by numerically integrating the geodesic equations and solving for azimuth and distance (not by running Karney's code).

**Key Points**

- For routes of ordinary length, Vincenty converges in a handful of iterations and agrees with an independent numerical integration to well under 0.1 mm.
- Haversine on the mean-radius sphere differs from the ellipsoidal result by up to about 16 km on the intercontinental routes shown, and by a few kilometers on regional routes.
- The Lambert correction brings long-line error down to about 1.3 parts per million (about 16 m on the 11,760 km route), which is often enough for logistics screening.
- Near-antipodal pairs are the one regime where Vincenty is unsafe. A production system must either detect non-convergence or use Karney's method.

### Python Implementation

```python
import math
from scipy.integrate import solve_ivp

A = 6378137.0                 # WGS84 semi-major axis, m
F = 1 / 298.257223563         # WGS84 flattening
B = (1 - F) * A               # semi-minor axis, m
E2 = F * (2 - F)              # first eccentricity squared

def vincenty_inverse(lat1, lon1, lat2, lon2, tol=1e-12, max_iter=200):
    """Return (distance_m, azimuth1_deg, azimuth2_deg), or None if the iteration fails to converge."""
    L = math.radians(lon2 - lon1)
    U1 = math.atan((1 - F) * math.tan(math.radians(lat1)))
    U2 = math.atan((1 - F) * math.tan(math.radians(lat2)))
    sU1, cU1, sU2, cU2 = math.sin(U1), math.cos(U1), math.sin(U2), math.cos(U2)
    lam = L
    for _ in range(max_iter):
        sl, cl = math.sin(lam), math.cos(lam)
        ss = math.hypot(cU2 * sl, cU1 * sU2 - sU1 * cU2 * cl)
        if ss == 0:
            return 0.0, 0.0, 0.0                      # coincident points
        cs = sU1 * sU2 + cU1 * cU2 * cl
        sigma = math.atan2(ss, cs)
        sin_a = cU1 * cU2 * sl / ss
        cos2a = 1 - sin_a ** 2
        c2sm = cs - 2 * sU1 * sU2 / cos2a if cos2a != 0 else 0.0   # equatorial line
        C = F / 16 * cos2a * (4 + F * (4 - 3 * cos2a))
        lam_new = L + (1 - C) * F * sin_a * (
            sigma + C * ss * (c2sm + C * cs * (-1 + 2 * c2sm ** 2)))
        done = abs(lam_new - lam) < tol
        lam = lam_new
        if done:
            break
    else:
        return None                                    # no convergence (e.g. near-antipodal)
    u2 = cos2a * (A * A - B * B) / (B * B)
    k1 = 1 + u2 / 16384 * (4096 + u2 * (-768 + u2 * (320 - 175 * u2)))
    k2 = u2 / 1024 * (256 + u2 * (-128 + u2 * (74 - 47 * u2)))
    dsig = k2 * ss * (c2sm + k2 / 4 * (cs * (-1 + 2 * c2sm ** 2)
           - k2 / 6 * c2sm * (-3 + 4 * ss ** 2) * (-3 + 4 * c2sm ** 2)))
    s = B * k1 * (sigma - dsig)
    sl, cl = math.sin(lam), math.cos(lam)
    az1 = math.degrees(math.atan2(cU2 * sl, cU1 * sU2 - sU1 * cU2 * cl)) % 360
    az2 = math.degrees(math.atan2(cU1 * sl, -sU1 * cU2 + cU1 * sU2 * cl)) % 360
    return s, az1, az2

def vincenty_direct(lat1, lon1, az1, s, tol=1e-12):
    """Return (lat2_deg, lon2_deg, azimuth2_deg) for start point, azimuth (deg) and distance (m)."""
    al1 = math.radians(az1)
    sa1, ca1 = math.sin(al1), math.cos(al1)
    tU1 = (1 - F) * math.tan(math.radians(lat1))
    cU1 = 1 / math.sqrt(1 + tU1 ** 2)
    sU1 = tU1 * cU1
    sig1 = math.atan2(tU1, ca1)
    sin_a = cU1 * sa1
    cos2a = 1 - sin_a ** 2
    u2 = cos2a * (A * A - B * B) / (B * B)
    k1 = 1 + u2 / 16384 * (4096 + u2 * (-768 + u2 * (320 - 175 * u2)))
    k2 = u2 / 1024 * (256 + u2 * (-128 + u2 * (74 - 47 * u2)))
    sigma = s / (B * k1)
    for _ in range(200):
        c2sm = math.cos(2 * sig1 + sigma)
        ss, cs = math.sin(sigma), math.cos(sigma)
        dsig = k2 * ss * (c2sm + k2 / 4 * (cs * (-1 + 2 * c2sm ** 2)
               - k2 / 6 * c2sm * (-3 + 4 * ss ** 2) * (-3 + 4 * c2sm ** 2)))
        new = s / (B * k1) + dsig
        done = abs(new - sigma) < tol
        sigma = new
        if done:
            break
    ss, cs = math.sin(sigma), math.cos(sigma)
    c2sm = math.cos(2 * sig1 + sigma)
    tmp = sU1 * ss - cU1 * cs * ca1
    lat2 = math.atan2(sU1 * cs + cU1 * ss * ca1, (1 - F) * math.hypot(sin_a, tmp))
    lam = math.atan2(ss * sa1, cU1 * cs - sU1 * ss * ca1)
    C = F / 16 * cos2a * (4 + F * (4 - 3 * cos2a))
    dlon = lam - (1 - C) * F * sin_a * (sigma + C * ss * (c2sm + C * cs * (-1 + 2 * c2sm ** 2)))
    az2 = math.degrees(math.atan2(sin_a, -tmp)) % 360
    return math.degrees(lat2), (lon1 + math.degrees(dlon) + 540) % 360 - 180, az2

def geodesic_endpoint(lat1, lon1, az1, s):
    """Independent check: integrate the geodesic ODEs (arc-length parameter) numerically."""
    def rhs(_, y):
        phi, lam, al = y
        w = math.sqrt(1 - E2 * math.sin(phi) ** 2)
        M, N = A * (1 - E2) / w ** 3, A / w
        return [math.cos(al) / M, math.sin(al) / (N * math.cos(phi)),
                math.sin(al) * math.tan(phi) / N]
    sol = solve_ivp(rhs, [0, s], [math.radians(lat1), math.radians(lon1), math.radians(az1)],
                    method="DOP853", rtol=1e-13, atol=1e-15)
    phi, lam, _ = sol.y[:, -1]
    return math.degrees(phi), math.degrees(lam)

manila, la = (14.5995, 120.9842), (34.0522, -118.2437)
s, a1, a2 = vincenty_inverse(*manila, *la)
print(round(s / 1000, 6), round(a1, 4), round(a2, 4))   # 11759.462713 47.6372 120.4246
print(vincenty_direct(*manila, a1, s))                   # (34.0522, -118.2437, 120.4246)
print(vincenty_inverse(0, 0, 0.5, 179.7))                # None: no convergence
```

**Output**

```text
54972.271 306.86816 307.17363        # Flinders Peak to Buninyong benchmark
11759.462713 47.6372 120.4246
(34.0522, -118.24369999999999, 120.42459440338718)
(34.052200000000845, 241.75630000059738)   # ODE check; 241.7563 = -118.2437 + 360
None
```

For production use, call a geodesic library rather than a hand-written iteration. The calls below follow the documented APIs and were not executed in the environment used to prepare this material:

```python
from geographiclib.geodesic import Geodesic
r = Geodesic.WGS84.Inverse(lat1, lon1, lat2, lon2)   # keys: s12 (m), azi1, azi2, a12

from pyproj import Geod
az12, az21, dist_m = Geod(ellps="WGS84").inv(lon1, lat1, lon2, lat2)   # note: longitude first
```

### Method Selection

```mermaid
flowchart TD
    A["Need surface distance between geographic coordinates"] --> B{"Required accuracy?"}
    B -- "About 0.5 percent or looser" --> C["Haversine on mean-radius sphere"]
    B -- "About 10 m over thousands of km" --> D["Lambert long-line formula"]
    B -- "Millimetre or better" --> E{"Near-antipodal pairs possible?"}
    E -- "No, and iteration cap enforced" --> F["Vincenty inverse"]
    E -- "Yes or unknown" --> G["Karney geodesic library"]
    F --> H{"Converged?"}
    H -- "No" --> G
    H -- "Yes" --> I["Use distance and azimuths"]
    G --> I
    C --> J["Build distance matrix or cost model"]
    D --> J
    I --> J
```

### Use in Logistics and Facility Location

- **Choosing the accuracy tier:** for freight network design and facility screening, a spherical or Lambert-corrected distance is usually adequate because demand locations, circuity, and cost data carry larger errors. Use ellipsoidal geodesics where the distance itself is binding: flight and voyage planning, contractual distance-based tariffs, geofence boundaries, and geodetic quality control.
- **Two-stage evaluation for large matrices:** a geodesic library called pair by pair is slower than vectorized haversine. A practical pattern is to screen candidate pairs with haversine and recompute only the shortlisted pairs with an ellipsoidal method [Inference: the speed trade-off depends on the implementation and the library used].
- **Exact distances from a service center:** an azimuthal equidistant projection centered on a site preserves geodesic distance from that center, so service radii can be drawn as true circles of exact geodesic radius around it. Distances between other pairs remain distorted.
- **Location models:** the objective $\sum_iw_i\,s(x,p_i)$ with geodesic distances is not convex in general over large regions. Find a starting point with a spherical or planar model, then refine with the ellipsoidal metric.

### Common Pitfalls

- **Unguarded Vincenty calls:** always cap iterations and handle non-convergence. Silent failure on near-antipodal pairs produces missing or wrong distances in a matrix.
- **Non-shortest geodesics:** the equatorial route is a geodesic but ceases to be the shortest for longitude differences beyond about $\pi(1-f)$ (about 179.4°), and any geodesic found by shooting should be checked for minimal length.
- **Latitude type confusion:** geodetic, reduced, and geocentric latitudes differ by up to about 0.19° in mid-latitudes. Formulas written for reduced latitude need the conversion $\tan\beta=(1-f)\tan\varphi$.
- **Argument order:** `pyproj.Geod.inv` takes longitude first, while GeographicLib takes latitude first.
- **Datum mismatch:** coordinates in a local datum can differ from WGS84 by tens of meters or more, which can exceed the ellipsoid-versus-sphere error. Transform to a common datum first.
- **Ellipsoid choice:** WGS84 and GRS80 differ negligibly for transport work, but historical or national ellipsoids (for example Bessel, Clarke) differ more.
- **Azimuth discontinuity near antipodes:** distance varies continuously, but the initial azimuth can change abruptly for tiny input changes.
- **Treating geodesic distance as travel distance:** road, rail, and sea distances are longer. Apply a calibrated circuity factor or a routing engine.
- **Mixing units:** the algorithms work in meters with degrees or radians. Convert once, at the boundary.

**Conclusion**

Ellipsoidal geodesic distance is the accurate surface distance on the WGS84 model of Earth. Vincenty's method gives sub-millimeter results for ordinary routes in a few iterations but can fail for nearly antipodal pairs, as the tested cases at 179.7° and 179.9° longitude difference show. Karney's series-based algorithm removes that failure mode and is accurate to about 15 nanometers, so it is the safer default in production systems. Haversine and Lambert-corrected distances remain valuable for screening, with known and bounded errors.

**Related Topics**

- Great-circle distance and the haversine formula
- Map projections, scale distortion, and azimuthal equidistant projection
- Geodetic datums and coordinate transformations (WGS84, local datums)
- Geodesic polygon area and service-area computation
- Rhumb lines and loxodromes
- Circuity factors and network distance calibration
- Weber problem on the sphere and the ellipsoid
- Geospatial indexing and large-scale distance matrix computation