## Map Projections and Coordinate Reference Systems


Facility location models such as the Weber problem, the center-of-gravity (centroid) method, and transport cost minimization need numerical coordinates and a distance function. The coordinates come from GPS receivers, geocoders, cadastral maps, or national mapping agencies. Each is expressed in a specific **coordinate reference system (CRS)**, and the choice of CRS and projection determines whether the distances, centroids, and areas computed from those coordinates are correct. This reference covers the geodetic foundations, projection mathematics, distance computation, datum transformations, and practical workflows for distance-based logistics modeling.

### Why Coordinates Matter for Facility Location

The planar center-of-gravity method places a facility at the demand-weighted mean of demand-point coordinates:

$$x^* = \frac{\sum_{i=1}^{n} w_i x_i}{\sum_{i=1}^{n} w_i}, \qquad y^* = \frac{\sum_{i=1}^{n} w_i y_i}{\sum_{i=1}^{n} w_i}$$

where $w_i$ is the demand (volume, shipments, or population) at point $i$. The Weber problem generalizes this to minimize total weighted transport cost:

$$C(\mathbf{x}) = \sum_{i=1}^{n} w_i \, f\big(d(\mathbf{x}, \mathbf{a}_i)\big)$$

where $d$ is a distance measure and $f$ is a cost function, often linear in distance. Both formulations assume coordinates on a **flat, orthogonal, metric plane**. Raw latitude and longitude do not satisfy this assumption:

- One degree of longitude shrinks with latitude (about 111.3 km at the equator, about 107.8 km at 14.6°N, and about 105.9 km at 18°N).
- One degree of latitude is roughly 110.6 km near the equator and about 111.7 km near the poles.
- Degrees are angular units, so Euclidean, Manhattan, and $L_p$ distances computed on them have no consistent physical meaning.

**Key Points**

- The CRS defines how numbers map to locations on Earth. A projection is one component of a projected CRS.
- Distance-based models should run on either a suitable projected CRS (units in metres) or true geodesic distances on the ellipsoid.
- Averaging latitude and longitude directly is a first-order approximation. Its error grows with the extent of the study area and the latitude.

### Geodesy Fundamentals

#### Geoid, Ellipsoid, and Datum

| Concept | Definition | Role |
| --- | --- | --- |
| Geoid | Equipotential surface of Earth's gravity field approximating mean sea level | Reference for orthometric (sea-level) heights |
| Reference ellipsoid | Smooth oblate spheroid defined by semi-major axis $a$ and flattening $f$ | Mathematical surface for latitude and longitude |
| Geodetic datum | Ellipsoid plus its position and orientation relative to Earth | Anchors coordinates to the physical Earth |
| Ellipsoidal height $h$ | Height above the reference ellipsoid | Third coordinate of a geographic CRS |

The WGS84 ellipsoid, used by GPS, has $a = 6378137.0$ m and $1/f = 298.257223563$. Its first eccentricity squared is:

$$e^2 = 2f - f^2 \approx 0.00669438$$

Two radii of curvature govern local scale on the ellipsoid:

$$M(\phi) = \frac{a(1 - e^2)}{(1 - e^2\sin^2\phi)^{3/2}}, \qquad N(\phi) = \frac{a}{\sqrt{1 - e^2\sin^2\phi}}$$

$M$ is the meridian radius of curvature (north-south) and $N$ is the prime-vertical radius (east-west). Local ground lengths of one degree are:

$$\Delta s_{\text{lat}} = M(\phi)\,\frac{\pi}{180}, \qquad \Delta s_{\text{lon}} = N(\phi)\cos\phi\,\frac{\pi}{180}$$

**Example**

At $\phi = 18^\circ$N, one degree of longitude spans about 105.9 km, while a naive "1° = 111.32 km" conversion gives 111.3 km. That is a roughly 5% overestimate of east-west distance, and it propagates directly into transport cost.

#### Latitude Types

Geodetic latitude $\phi$ (angle between the ellipsoid normal and the equatorial plane) is what GPS and maps report. Geocentric latitude (angle from the center of the Earth) differs slightly and appears in some spherical formulas. Mixing the two introduces errors of up to about 0.19° (roughly 20 km) at mid-latitudes.

### Coordinate Reference System Taxonomy

| CRS type | Coordinates | Units | Example |
| --- | --- | --- | --- |
| Geographic (geodetic) | $\phi, \lambda$ (optionally $h$) | degrees | WGS84 (EPSG:4326) |
| Projected | $E, N$ (easting, northing) | metres | WGS84 / UTM zone 51N (EPSG:32651) |
| Geocentric (ECEF) | $X, Y, Z$ | metres | WGS84 geocentric (EPSG:4978) |
| Vertical | height or depth | metres | EGM2008 height |
| Compound | horizontal + vertical | mixed | Projected CRS + vertical datum |

A **projected CRS** consists of a base geographic CRS (which carries the datum), a map projection with its parameters, and a coordinate system (axes, units, orientation).

#### Identification and Serialization

- **EPSG codes**: numeric identifiers in the EPSG Geodetic Parameter Registry (for example, EPSG:4326, EPSG:3857).
- **WKT2** (Well-Known Text, ISO 19162): a verbose, unambiguous text definition.
- **PROJ strings**: compact pipelines such as `+proj=utm +zone=51 +datum=WGS84 +units=m`.
- **PROJJSON**: a JSON serialization of the CRS definition.

#### Axis Order

EPSG:4326 formally defines the order as **latitude, longitude**. Many GIS libraries and file formats (GeoJSON, for example) use **longitude, latitude** (x, y). Swapping them is one of the most common coordinate bugs. Most libraries provide a flag, such as `always_xy=True` in pyproj, that forces x/y ordering. Behavior may vary by library version.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 190" width="100%" role="img">
<title>CRS Construction Pipeline (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">CRS Construction Pipeline (svg_diagram)</text>
<rect x="10" y="60" width="150" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="85" y="95" text-anchor="middle" font-size="13" fill="currentColor">Ellipsoid</text>
<text x="85" y="115" text-anchor="middle" font-size="11" fill="currentColor">semi-major axis a, flattening f</text>
<rect x="185" y="60" width="150" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="260" y="95" text-anchor="middle" font-size="13" fill="currentColor">Datum</text>
<text x="260" y="115" text-anchor="middle" font-size="11" fill="currentColor">ellipsoid + origin/orientation</text>
<rect x="360" y="60" width="150" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="435" y="95" text-anchor="middle" font-size="13" fill="currentColor">Geographic CRS</text>
<text x="435" y="115" text-anchor="middle" font-size="11" fill="currentColor">latitude, longitude (degrees)</text>
<rect x="535" y="60" width="155" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="612" y="95" text-anchor="middle" font-size="13" fill="currentColor">Projected CRS</text>
<text x="612" y="115" text-anchor="middle" font-size="11" fill="currentColor">projection + easting/northing (m)</text>
<line x1="160" y1="100" x2="183" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="335" y1="100" x2="358" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="510" y1="100" x2="533" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
</svg>

### Map Projection Mathematics

A **map projection** is a function from geographic coordinates to plane coordinates:

$$(x, y) = F(\phi, \lambda)$$

Its inverse $F^{-1}$ recovers $(\phi, \lambda)$. Because an ellipsoid is not a developable surface, no projection can preserve all geometric properties (Gauss's *Theorema Egregium*). Every projection distorts at least one of area, shape, distance, or direction.

#### Developable Surfaces and Aspects

- **Cylindrical**: wrap a cylinder around the globe (Mercator, Transverse Mercator, equal-area cylindrical).
- **Conic**: place a cone over the globe (Lambert Conformal Conic, Albers Equal-Area Conic).
- **Azimuthal (planar)**: tangent or secant plane (Lambert Azimuthal Equal-Area, Azimuthal Equidistant).
- **Aspect**: normal, transverse, or oblique orientation of the developable surface relative to the polar axis.
- **Tangent vs. secant**: a secant surface cuts the globe along standard lines or parallels, where scale is exactly 1, which reduces overall distortion.

#### Distortion Measures

Scale factors describe local stretching. Let $h$ be the scale along a meridian and $k$ the scale along a parallel. For an orthogonal graticule (no shear), the **areal scale factor** is $P = h \cdot k$. The **Tissot indicatrix**, an infinitesimal circle on the globe, maps to an ellipse on the plane, and the ellipse's semi-axes $a_T \ge b_T$ show the distortion:

- **Conformal** projection: $a_T = b_T$ everywhere (shapes and angles preserved locally, areas distorted).
- **Equal-area** projection: $a_T \, b_T = 1$ (areas preserved, shapes distorted).
- **Equidistant** projection: scale is true along specific lines (for example, along meridians, or from one or two points).
- **Compromise** projection: balances all distortions without preserving any one exactly.

#### Key Projection Formulas (Spherical Form, Radius $R$)

**Equirectangular** (standard parallel $\phi_1$):

$$x = R(\lambda - \lambda_0)\cos\phi_1, \qquad y = R\,\phi$$

**Mercator** (conformal, scale $k = \sec\phi$):

$$x = R(\lambda - \lambda_0), \qquad y = R\ln\tan\!\left(\frac{\pi}{4} + \frac{\phi}{2}\right)$$

**Lambert Cylindrical Equal-Area** (standard parallel at the equator):

$$x = R(\lambda - \lambda_0), \qquad y = R\sin\phi$$

**Albers Equal-Area Conic** (standard parallels $\phi_1, \phi_2$, origin $\phi_0$, $\lambda_0$):

$$n = \frac{\sin\phi_1 + \sin\phi_2}{2}, \quad C = \cos^2\phi_1 + 2n\sin\phi_1$$



$$\rho = \frac{\sqrt{C - 2n\sin\phi}}{n}, \quad \rho_0 = \frac{\sqrt{C - 2n\sin\phi_0}}{n}, \quad \theta = n(\lambda - \lambda_0)$$



$$x = \rho\sin\theta, \qquad y = \rho_0 - \rho\cos\theta$$

**Azimuthal Equidistant** centered at $(\phi_0, \lambda_0)$: radial distance from the center is true. This makes it useful for single-facility "distance from the depot" analyses.

Production-quality software uses the **ellipsoidal** forms (for Transverse Mercator, Krüger or Redfearn series), which are accurate to millimetres within the intended zone. The spherical forms above are for understanding and quick estimates.

#### Transverse Mercator, UTM, and Philippine Grid Systems

The Transverse Mercator projection is conformal and nearly true to scale along its central meridian. Scale grows with distance from that meridian. A spherical approximation of the scale factor at angular offset $\Delta\lambda$ from the central meridian is:

$$k \approx k_0\left(1 + \frac{(\Delta\lambda\cos\phi)^2}{2}\right)$$

| System | Zone width | Central scale $k_0$ | False easting | Typical use |
| --- | --- | --- | --- | --- |
| UTM | 6° | 0.9996 | 500000 m | Global standard; Philippines lies in zones 50N to 52N (most of Luzon in 51N, EPSG:32651) |
| Philippine Transverse Mercator (PTM) on PRS92 | 2° | 0.99995 | 500000 m | National cadastral and engineering mapping (zones 1 to 5, EPSG:3121 to 3125, central meridians 117°E to 125°E) |

Verify codes and parameters against the EPSG registry or the national mapping authority (NAMRIA) for your software version.

**Example**

For UTM at the zone edge ($\Delta\lambda = 3^\circ$) on the equator:

$$k \approx 0.9996 \times \left(1 + \frac{0.05236^2}{2}\right) \approx 1.0010$$

This is about 1 m of error per kilometre. For PTM at the zone edge ($\Delta\lambda = 1^\circ$):

$$k \approx 0.99995 \times \left(1 + \frac{0.017453^2}{2}\right) \approx 1.0001$$

This is about 0.1 m per kilometre, which is why PTM suits cadastral work. For a nationwide logistics network spanning several PTM zones, however, no single PTM zone is valid and a regional conic or geodesic approach is needed.

#### Why Web Mercator Is Unsuitable for Metric Analysis

Web Mercator (EPSG:3857) is designed for on-screen tiled web maps. Its scale factor is $k = \sec\phi$, so:

- Distances are inflated by about 3.3% at 14.6°N and about 5.1% at 18°N, and by 100% at 60°N.
- Areas are inflated by $\sec^2\phi$ (about 6.8% at 14.6°N).
- A center of gravity computed in EPSG:3857 is weighted incorrectly across latitudes.

**Key Points**

- Use EPSG:3857 only for display. For distance, area, and centroid computation, reproject to a suitable CRS.
- Relative distance error in a projected CRS is approximately $k - 1$, where $k$ is the local scale factor.
- Ground distance and grid distance differ by the combined scale factor (projection scale factor times elevation factor $R/(R+h)$).

### Distance Computation on the Sphere and Ellipsoid

#### Great-Circle Distance (Haversine)

On a sphere of mean radius $R = 6371.0088$ km:

$$a = \sin^2\!\left(\frac{\Delta\phi}{2}\right) + \cos\phi_1\cos\phi_2\sin^2\!\left(\frac{\Delta\lambda}{2}\right), \qquad d = 2R\arcsin\sqrt{a}$$

The spherical assumption yields errors of up to roughly 0.3% to 0.5% relative to the ellipsoidal geodesic.

#### Ellipsoidal Geodesic

The **geodesic** is the shortest path on the ellipsoid. Algorithms include Vincenty's inverse formula (which may fail to converge for nearly antipodal points) and Karney's algorithm (GeographicLib), which is accurate to nanometre level and robust for all point pairs. Use an ellipsoidal geodesic whenever the data are in geographic coordinates and the accuracy requirement is better than about 0.5%.

#### Equirectangular Approximation

For short distances (tens to low hundreds of km):

$$x = \Delta\lambda\cos\phi_m, \qquad y = \Delta\phi, \qquad d \approx R\sqrt{x^2 + y^2}$$

where $\phi_m$ is the mean latitude and angles are in radians. It is fast and adequate for screening, but the error grows with latitude span.

#### Distance Families for Transport Cost Functions

| Metric | Formula (projected metres) | Typical interpretation |
| --- | --- | --- |
| Euclidean ($L_2$) | $\sqrt{\Delta x^2 + \Delta y^2}$ | Straight-line, air, pipeline, or conveyor transport |
| Manhattan ($L_1$) | $\lvert\Delta x\rvert + \lvert\Delta y\rvert$ | Orthogonal grid street networks |
| Minkowski ($L_p$) | $\left(\lvert\Delta x\rvert^p + \lvert\Delta y\rvert^p\right)^{1/p}$ | Fitted compromise for real road networks |
| Circuity-adjusted | $\gamma \cdot d_{\text{geodesic}}$ | Road distance approximated from geodesic via a detour factor $\gamma$ |
| Network | Shortest path on road graph | Routing-based cost |

$L_1$ and $L_p$ metrics depend on axis orientation, so they are meaningful only on a projected CRS with metric units, never on raw degrees. [Inference] Empirically fitted circuity factors $\gamma$ for road networks commonly fall between roughly 1.2 and 1.5, and fitted $L_p$ exponents often fall between roughly 1.5 and 2, but both vary by region and network and should be calibrated against local routing data.

**Example**

Haversine distance from Manila (approximately 14.5995°N, 120.9842°E) to Batac City (approximately 18.0556°N, 120.5639°E), with coordinates rounded to four decimals:

- $\Delta\phi = 3.4561^\circ = 0.06032$ rad, $\Delta\lambda = -0.4203^\circ = -0.007336$ rad
- $\cos\phi_1 \approx 0.96771$, $\cos\phi_2 \approx 0.95076$
- $a \approx 0.000909 + 0.0000124 \approx 0.000922$
- $d = 2 \times 6371.0088 \times \arcsin(\sqrt{0.000922}) \approx 387\ \text{km}$

An ellipsoidal geodesic would differ from this by a fraction of a percent. [Inference] Road distance would likely be noticeably longer because of circuity.

### Center of Gravity on Geographic and Projected Coordinates

#### Three Approaches

1. **Naive degree averaging**: weighted mean of $\phi$ and $\lambda$. This is acceptable only for small, low-latitude areas with modest accuracy needs. It fails across the antimeridian (±180° longitude) and distorts weights because a degree of longitude has different lengths at different latitudes.
2. **Project, compute, inverse-project**: transform all demand points to a suitable projected CRS, compute the planar centroid (or solve the Weber problem), then transform the result back to geographic coordinates. This is the standard approach for regional logistics.
3. **Spherical (3D vector) centroid**: convert each point to a unit vector, average with weights, and normalize:

$$\mathbf{v}_i = \begin{pmatrix}\cos\phi_i\cos\lambda_i \\ \cos\phi_i\sin\lambda_i \\ \sin\phi_i\end{pmatrix}, \qquad \bar{\mathbf{v}} = \frac{\sum_i w_i\mathbf{v}_i}{\left\lVert\sum_i w_i\mathbf{v}_i\right\rVert}$$

The result is then converted back to $(\phi, \lambda)$. This is robust across the antimeridian and independent of any projection. It minimizes the weighted sum of squared **chordal** distances, not geodesic distances.

#### Weiszfeld Iteration for the Weber Point

The centroid minimizes the weighted sum of **squared** Euclidean distances. The Weber point minimizes the weighted sum of **unsquared** distances. In a projected plane it is found by Weiszfeld's iteration:

$$\mathbf{x}^{(t+1)} = \frac{\sum_i w_i\,\mathbf{a}_i / d_i^{(t)}}{\sum_i w_i / d_i^{(t)}}, \qquad d_i^{(t)} = \lVert\mathbf{x}^{(t)} - \mathbf{a}_i\rVert$$

The iteration is undefined if an iterate coincides exactly with a demand point ($d_i = 0$), so implementations add a small guard value. Starting from the centroid is a standard initialization.

#### Python Implementation

**Example**

```python
import numpy as np
from pyproj import Transformer, Geod

# (name, lon, lat, weight) -- coordinates approximate, weights illustrative
demand = [
    ("Manila",      120.9842, 14.5995, 120.0),
    ("Quezon City", 121.0437, 14.6760,  95.0),
    ("Tarlac City", 120.5963, 15.4755,  35.0),
    ("Baguio",      120.5960, 16.4023,  40.0),
    ("Batac",       120.5647, 18.0558,  15.0),
]
lon = np.array([d[1] for d in demand])
lat = np.array([d[2] for d in demand])
w   = np.array([d[3] for d in demand])

# always_xy=True forces (lon, lat) / (easting, northing) order
fwd = Transformer.from_crs("EPSG:4326", "EPSG:32651", always_xy=True)
inv = Transformer.from_crs("EPSG:32651", "EPSG:4326", always_xy=True)
geod = Geod(ellps="WGS84")

x, y = fwd.transform(lon, lat)
xy = np.column_stack([x, y])

def weiszfeld(points, weights, tol=1e-6, max_iter=500):
    p = np.average(points, axis=0, weights=weights)  # start at centroid
    for _ in range(max_iter):
        d = np.maximum(np.linalg.norm(points - p, axis=1), 1e-9)  # avoid /0
        k = weights / d
        p_new = (points * k[:, None]).sum(axis=0) / k.sum()
        if np.linalg.norm(p_new - p) < tol:  # tolerance in metres
            return p_new
        p = p_new
    return p

# 1) Naive degree-average centroid
naive_lon = np.average(lon, weights=w)
naive_lat = np.average(lat, weights=w)

# 2) Projected centroid, inverse-projected
cog_xy = np.average(xy, axis=0, weights=w)
cog_lon, cog_lat = inv.transform(*cog_xy)

# 3) Projected Weber point, inverse-projected
web_xy = weiszfeld(xy, w)
web_lon, web_lat = inv.transform(*web_xy)

def total_geodesic_cost(lon0, lat0):
    _, _, dist = geod.inv(np.full_like(lon, lon0), np.full_like(lat, lat0), lon, lat)
    return float((w * dist).sum())  # weighted metre-units

for label, (lo, la) in {
    "naive":    (naive_lon, naive_lat),
    "centroid": (cog_lon, cog_lat),
    "weber":    (web_lon, web_lat),
}.items():
    print(f"{label:9s} lon={lo:.5f} lat={la:.5f} cost={total_geodesic_cost(lo, la):,.0f}")

# Offset between naive and projected centroid, in metres
_, _, offset = geod.inv(naive_lon, naive_lat, cog_lon, cog_lat)
print(f"naive vs projected centroid offset: {offset:.1f} m")
```

**Output**

The script prints one line per candidate site (longitude, latitude, and total weighted geodesic cost) and the metre-scale offset between the naive and projected centroids. Expect the Weber point to have the lowest total geodesic cost of the three, because it directly minimizes the sum of unsquared distances. The naive-versus-projected offset is typically small for a study area of this extent but grows with latitude span and distance from the zone's central meridian. Behavior may vary with pyproj and PROJ versions, particularly around axis order and transformation selection.

**Key Points**

- Evaluating cost with true geodesic distances, even when the optimization ran in a projected plane, quantifies the projection-induced error.
- For multi-zone or national extents, replace the single UTM zone with a regional equidistant conic or azimuthal equidistant CRS centered on the study region, or optimize directly with geodesic distances.

### Selecting a CRS for Logistics Tasks

| Task | Recommended approach | Rationale |
| --- | --- | --- |
| Local or metropolitan facility siting (within one zone) | Local UTM or national grid (such as PTM) | Conformal, scale error well below 0.1% to 0.1% (zone-dependent), metre units |
| Regional distance matrices (multi-zone) | Azimuthal equidistant or equidistant conic centered on the region, or geodesic distances | Avoids zone boundary discontinuities |
| Demand allocation by area (catchment, density) | Equal-area projection (Albers, Lambert Azimuthal Equal-Area, EASE-Grid) | Area-faithful polygon sums |
| Continental or global network design | Geodesic distances on WGS84 (Karney) | No single projection controls distortion |
| Visualization and web dashboards | Web Mercator for display only | Tile compatibility; not for computation |
| Engineering-grade cadastral integration | The national official CRS (such as PRS92 / PTM) | Legal consistency with survey records |

```mermaid
flowchart TD
    A["Raw coordinates"] --> B{"CRS and datum known?"}
    B -- "No" --> C["Recover from metadata or validate by overlaying a trusted basemap"]
    C --> D
    B -- "Yes" --> D{"Extent of study area"}
    D -- "Local, single zone" --> E["Conformal projected CRS (UTM or PTM)"]
    D -- "Regional or national" --> F["Equidistant or conic CRS centered on region"]
    D -- "Continental or global" --> G["Geodesic distances on ellipsoid"]
    E --> H["Compute centroid or Weiszfeld solution"]
    F --> H
    G --> H
    H --> I["Inverse transform to geographic CRS"]
    I --> J["Report result with datum and CRS identifier"]
```

### Datum Transformations

Moving data between datums (for example, a national datum to WGS84) requires a **datum transformation**, not merely a projection change. Reprojecting between two projected CRSs that sit on different datums without a datum transformation leaves a systematic offset.

#### Helmert (Seven-Parameter) Transformation

In geocentric Cartesian coordinates, using the position vector convention and small rotation angles:

$$\begin{pmatrix}X'\\Y'\\Z'\end{pmatrix} = \begin{pmatrix}T_X\\T_Y\\T_Z\end{pmatrix} + (1 + s)\begin{pmatrix}1 & -R_Z & R_Y\\ R_Z & 1 & -R_X\\ -R_Y & R_X & 1\end{pmatrix}\begin{pmatrix}X\\Y\\Z\end{pmatrix}$$

The parameters are three translations $T$, three rotations $R$, and a scale change $s$. The **coordinate frame** convention uses the opposite sign for the rotations. Applying parameters under the wrong convention is a classic source of errors of several metres. A three-parameter version (translations only) is sometimes used for coarse transformations.

#### Other Methods

- **Molodensky and abridged Molodensky**: direct geographic-coordinate shifts, less accurate than Helmert.
- **Grid-based shifts** (such as NTv2 files): interpolated lat/lon offsets that capture regional distortion in a realization of the datum.
- **Time-dependent transformations** between dynamic reference frames (for example, ITRF realizations) account for plate motion; these matter at centimetre level.

Datum offsets range from sub-metre (between modern realizations) to hundreds of metres (between legacy and modern datums), depending on the pair. Consult the EPSG registry or the national mapping agency for the authoritative transformation and its stated accuracy.

**Key Points**

- Store the CRS identifier with every dataset, and never mix coordinates from different datums in one distance matrix.
- When several candidate transformations exist, prefer the one with the best-documented accuracy and area of use, and record which was applied.

### Common Pitfalls and Quality Checks

- **Swapped axis order**: points land in the wrong hemisphere or ocean. Plot a few points on a basemap to confirm.
- **Degrees treated as metres**: distances and centroids are meaningless. Check that coordinate magnitudes are consistent with the CRS (degrees stay within ±180 and ±90, while UTM eastings sit near 500000).
- **Antimeridian wrap**: longitudes jumping from +179° to -179° break naive averaging. Use the 3D vector centroid or shift longitudes to a continuous range.
- **Web Mercator computations**: inflated distances and areas that vary with latitude.
- **Cross-zone data in a single UTM zone**: forcing points far from the central meridian into one zone increases scale error. Use a regional CRS instead.
- **Datum mismatch**: a constant spatial offset between layers (for example, a depot appearing displaced from its known position).
- **Ground vs. grid distance**: projected distances need division by the combined scale factor for survey-grade work.
- **Coordinate precision**: five decimal places of a degree is about 1.1 m at the equator, so rounding to fewer places adds avoidable positional error.
- **Geometry validity**: invalid polygons or points snapped to the wrong location propagate directly into weights and distances.

**Conclusion**

Reliable center-of-gravity and transport cost calculations depend on explicit CRS handling. Identify the datum and CRS of every input, choose a projection whose distortion properties match the analytical task (conformal or equidistant for distance, equal-area for area), or compute geodesic distances directly. Perform optimization in metric coordinates, convert results back to the reporting CRS, and validate against geodesic distances to quantify residual error.

**Related Topics**

- Geodesic algorithms (Vincenty versus Karney) and error analysis
- Weiszfeld algorithm convergence and spherical Weber problems
- Road network distance, circuity factors, and $L_p$ norm calibration
- Equal-area gridding (hexagonal indexes such as H3 or S2) for demand aggregation
- Grid-to-ground scale factors and elevation corrections
- Geocoding accuracy and positional uncertainty in demand data
- Distance matrix generation and routing engine integration
- Multi-facility location with geographic constraints (p-median in projected space)