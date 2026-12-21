## Stochastic Foams and Voronoi Structures


### Overview

A **stochastic (random) cellular structure** has cells that differ in size, shape and connectivity. A **periodic lattice** repeats one unit cell exactly. Natural foams, cancellous (trabecular) bone, sponges and metal foams are stochastic. Additive manufacturing (AM) can print such structures deliberately, most commonly by building them from a **Voronoi tessellation**.

A Voronoi tessellation divides space into cells, one per **seed point**. Each cell contains the region closer to its own seed than to any other seed. Its edges, faces and cells give three printable geometries:

| Geometry | Built from | Resulting structure |
| --- | --- | --- |
| **Strut (edge-based)** | Voronoi edges swept with a radius | Open-cell foam-like network |
| **Shell (face-based)** | Voronoi faces thickened to a wall | Closed-cell foam, or open-cell if some faces are removed |
| **Cell-based** | Whole cells shrunk or offset | Isolated pores, granular or cellular solids |

The strut and shell versions are the usual lattice choices. Relative density, $\bar{\rho} = V_{\text{solid}}/V_{\text{envelope}}$, is the main design variable, as it is for periodic lattices.

| Aspect | Periodic lattice | Stochastic Voronoi foam |
| --- | --- | --- |
| Geometry description | Unit cell plus tessellation | Seed set plus tessellation rule |
| Local property variation | None (apart from boundaries) | Present, set by seed statistics |
| Directional bias | Often strong (cubic axes) | Statistically isotropic for random seeds |
| Boundary treatment | Cut cells at the surface | Seeds can be placed or relaxed to the boundary |
| Grading | Parameter fields over a fixed topology | Seed density and strut or wall thickness fields |
| Reproducibility | Deterministic | Depends on the random seed |
| Biomimicry (bone, foam) | Low | High |

```mermaid
flowchart TD
    A["Design domain and target relative density"] --> B["Choose seed statistics: mean cell size, regularity, density field"]
    B --> C["Generate seeds: Poisson, Poisson-disk, jittered, Lloyd-relaxed"]
    C --> D["Voronoi tessellation clipped to the domain"]
    D --> E{"Geometry type"}
    E --> F["Edges: strut network"]
    E --> G["Faces: thickened walls"]
    F --> H["Merge very short edges and nearby vertices"]
    G --> I["Add vents or remove faces for powder or resin escape"]
    H --> J["Set strut radius from target relative density"]
    I --> K["Set wall thickness from target relative density"]
    J --> L["Boolean union, optional node fillets"]
    K --> L
    L --> M["Mesh, check watertightness, thickness, overhangs"]
    M --> N["Simulation on several random realizations"]
    N --> O["Print coupons, measure as-built, update"]
```

**Key Points**

- Randomness is a design parameter. Seed statistics (density, minimum spacing, relaxation) control cell-size dispersion and therefore stiffness, strength and printability.
- Voronoi edge networks have nodal connectivity $Z = 4$, so they are bending-dominated. Closed-cell Voronoi foams add membrane (wall) action.
- Each random realization is a different part, so properties should be reported as ensemble statistics over several realizations.

---

### Physics of Real Foams

#### Plateau's Rules

Dry soap-film foams in equilibrium follow Plateau's rules, which explain why Voronoi-like topologies are natural:

- Films meet in threes along an edge, at $120^\circ$ to each other.
- Edges (Plateau borders) meet in fours at a vertex, at the tetrahedral angle of about $109.47^\circ$.
- Films have constant mean curvature (zero when the pressure is equal on both sides).

A generic Voronoi tessellation also has three faces per edge and four edges per vertex, so it matches the foam's **topology** (connectivity) even though its face angles and curvatures are not equilibrium values. Surface-energy-minimizing software (for example Surface Evolver) relaxes a Voronoi starting geometry into an equilibrium foam [Unverified: tool availability and versions vary].

#### Ordered Foam References

| Structure | Description | Use |
| --- | --- | --- |
| **Kelvin cell** | Truncated octahedron, one cell per BCC lattice site | Classic periodic foam model, equal-volume cells |
| **Weaire–Phelan** | Two cell types (a 12-sided and a 14-sided cell) | Periodic structure with lower surface area than Kelvin at equal volume |
| **Random (Poisson) Voronoi** | Cells from random seeds | Model for irregular, disordered foams |

#### Open-Cell and Closed-Cell Foams

Gibson–Ashby models describe how foam properties scale with relative density. For a foam with a fraction $\phi$ of its solid in the edges (and $1-\phi$ in the faces):

$$\frac{E^*}{E_s} \approx \phi^2\bar{\rho}^2 + (1-\phi)\bar{\rho}$$



$$\frac{\sigma_{pl}^*}{\sigma_{ys}} \approx 0.3\left(\phi\bar{\rho}\right)^{3/2} + (1-\phi)\bar{\rho}$$

Gas-pressure terms are neglected. Here $E^*$ and $E_s$ are the effective and parent Young's moduli, $\sigma_{pl}^*$ is the plastic collapse stress and $\sigma_{ys}$ the parent yield strength. For an open-cell foam ($\phi = 1$), these reduce to:

$$\frac{E^*}{E_s} \approx C_1\bar{\rho}^2, \qquad \frac{G^*}{E_s} \approx \frac{3}{8}\bar{\rho}^2, \qquad \frac{\sigma_{pl}^*}{\sigma_{ys}} \approx 0.3\,\bar{\rho}^{3/2}$$

with $C_1 \approx 1$ and Poisson's ratio near $1/3$. These are typical literature values and the prefactors vary with topology, material and density range [Unverified: values depend on source and process].

**Example**

For $\bar{\rho} = 0.10$ and $\phi = 0.8$ (80% of the solid in the edges):

$$\frac{E^*}{E_s} \approx 0.64(0.01) + 0.2(0.10) = 0.0264, \qquad \frac{\sigma_{pl}^*}{\sigma_{ys}} \approx 0.3(0.08)^{3/2} + 0.2(0.10) = 0.0268$$

For comparison, an open-cell foam with all material in the edges gives $E^*/E_s \approx 0.01$ at the same density. The membrane contribution of faces raises stiffness and strength at low density, but closed cells trap powder or resin in many AM processes.

---

### Voronoi Tessellation Fundamentals

#### Definition

For a seed set $\{\mathbf{s}_i\}$, the Voronoi cell of seed $i$ is:

$$V_i = \left\{\mathbf{x} : \|\mathbf{x} - \mathbf{s}_i\| \le \|\mathbf{x} - \mathbf{s}_j\|\ \ \forall j \ne i\right\}$$

Each cell is a convex polyhedron, and its faces lie on perpendicular bisector planes between neighboring seeds.

#### Delaunay Duality

The **Delaunay triangulation** (tetrahedralization in 3D) is the dual of the Voronoi tessellation. Seeds that share a Voronoi face are joined by a Delaunay edge. Each Voronoi vertex is the circumcenter of one Delaunay simplex.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 340" width="460" height="340" font-family="sans-serif" font-size="12">
<title>Delaunay-Voronoi duality in 2D (svg_diagram)</title>
<rect x="0" y="0" width="460" height="340" fill="white" />
<text x="230" y="22" text-anchor="middle" font-size="14" font-weight="bold">Delaunay-Voronoi Duality in 2D (svg_diagram)</text>
<circle cx="234.5" cy="190.3" r="121.2" fill="none" stroke="#bbbbbb" stroke-width="1" stroke-dasharray="3,3" />
<polygon points="120,230 340,250 220,70" fill="none" stroke="#1f77b4" stroke-width="2" stroke-dasharray="7,4" />
<line x1="234.5" y1="190.3" x2="225" y2="295" stroke="#d62728" stroke-width="3" />
<line x1="234.5" y1="190.3" x2="326" y2="129.5" stroke="#d62728" stroke-width="3" />
<line x1="234.5" y1="190.3" x2="123" y2="121" stroke="#d62728" stroke-width="3" />
<circle cx="120" cy="230" r="6" fill="#1f77b4" />
<circle cx="340" cy="250" r="6" fill="#1f77b4" />
<circle cx="220" cy="70" r="6" fill="#1f77b4" />
<circle cx="234.5" cy="190.3" r="5" fill="#d62728" />
<text x="102" y="250" font-weight="bold">A</text>
<text x="348" y="270" font-weight="bold">B</text>
<text x="210" y="58" font-weight="bold">C</text>
<text x="244" y="186" fill="#d62728">Voronoi vertex</text>
<text x="244" y="202" fill="#d62728">(circumcenter)</text>
<line x1="20" y1="305" x2="50" y2="305" stroke="#1f77b4" stroke-width="2" stroke-dasharray="7,4" />
<text x="58" y="309">Delaunay edges (seed to seed)</text>
<line x1="250" y1="305" x2="280" y2="305" stroke="#d62728" stroke-width="3" />
<text x="288" y="309">Voronoi edges (perpendicular bisectors)</text>
<text x="230" y="330" text-anchor="middle" font-style="italic">Dashed circle: circumcircle containing no other seed</text>
</svg>

This duality has a practical consequence. A Voronoi edge network and a Delaunay edge network built from the same seeds have very different connectivity (see below).

#### Topology of Random 3D Voronoi Tessellations

For a Poisson (uniformly random) seed set with density $\lambda$ (seeds per unit volume), the mean cell volume is $1/\lambda$. A convenient length scale is the **mean cell size**:

$$\ell = \lambda^{-1/3}$$

Well-known mean values for 3D Poisson–Voronoi cells (counted per cell, with each shared entity counted once per cell it touches) are:

| Quantity | Mean per cell (full count) | Mean per cell (shared count) |
| --- | --- | --- |
| Faces | $\approx 15.54$ | $\approx 7.77$ (each face shared by 2 cells) |
| Edges | $\approx 40.61$ | $\approx 13.54$ (each edge shared by 3 cells) |
| Vertices | $\approx 27.07$ | $\approx 6.77$ (each vertex shared by 4 cells) |

The full counts satisfy Euler's formula for a convex polyhedron, $V - E + F = 2$ ($27.07 - 40.61 + 15.54 \approx 2$). The shared counts satisfy the cell-complex relation, $v - e + f - 1 = 0$ ($6.77 - 13.54 + 7.77 - 1 = 0$).

Each Voronoi vertex has degree 4, so the mean degree of a Voronoi strut network is $Z = 4$. The mean Delaunay vertex degree in 3D Poisson tessellations is about $48\pi^2/35 + 2 \approx 15.5$.

#### Statistics from a Simulation

The following values come from the script later in this section, which tessellates 1500 seeds in a periodic unit cube. They show one random realization, and the Lloyd rows use a Monte Carlo approximation of relaxation.

| Seed set | Cell volume CoV | $L_V/\lambda^{2/3}$ | $S_V/\lambda^{1/3}$ | Edges per cell | Edges shorter than $0.1\ell$ |
| --- | --- | --- | --- | --- | --- |
| Poisson (random) | 0.415 | 5.84 | 2.92 | 13.6 | 15% |
| Lloyd, 5 iterations | 0.142 | 5.57 | 2.77 | 12.9 | 11% |
| Lloyd, 20 iterations | 0.080 | 5.50 | 2.73 | 12.5 | 9% |
| Kelvin (analytic, geometric) | 0 | 5.34 | 2.66 | 12 | 0% |

Here CoV is the coefficient of variation (standard deviation divided by mean) of cell volume, $L_V$ is total Voronoi edge length per unit volume, and $S_V$ is total Voronoi face area per unit volume. The Kelvin values follow directly from the truncated octahedron geometry. The Poisson CoV near 0.42 and about 13.5 edges per cell agree with the known random-tessellation values.

#### Derived Scaling Quantities

Total edge length per volume and face area per volume scale with the seed density:

$$L_V = c_L\,\lambda^{2/3}, \qquad S_V = c_S\,\lambda^{1/3}$$

where $c_L \approx 5.84$ and $c_S \approx 2.92$ for Poisson seeds. Relaxation lowers both constants toward the Kelvin values, so a more regular structure uses slightly less material for the same cell size.

---

### Seed Generation Methods

| Method | Description | Regularity | Notes |
| --- | --- | --- | --- |
| **Poisson (uniform random)** | Independent uniform points | Lowest | Wide cell-size spread, many very short edges |
| **Jittered grid** | Grid points plus bounded random offset | Adjustable | Jitter amplitude controls disorder |
| **Poisson-disk / random sequential addition** | Random points with minimum separation $d_{\min}$ | Moderate | Cannot exceed a jamming limit, about 38% sphere volume fraction in 3D for random sequential addition |
| **Lloyd relaxation (centroidal Voronoi, CVT)** | Move each seed to its cell centroid, repeat | High | Converges toward a locally regular, near-uniform tessellation |
| **Density-weighted CVT** | Centroid weighted by a density field | Adjustable | Gives graded cell size |
| **Laguerre (power) tessellation** | Weighted seeds with radii | Adjustable | Controls cell-size distribution directly |
| **Image-derived seeds** | Seeds from micro-CT cell centers | Matches a real sample | Used for bone and foam digital twins |

#### Lloyd Relaxation

With a density function $\rho(\mathbf{x})$, each iteration moves seed $i$ to the weighted centroid of its cell:

$$\mathbf{s}_i \leftarrow \frac{\int_{V_i}\rho(\mathbf{x})\,\mathbf{x}\,d\mathbf{x}}{\int_{V_i}\rho(\mathbf{x})\,d\mathbf{x}}$$

A uniform $\rho$ gives equal-volume tendencies. A larger $\rho$ gives smaller cells. Full convergence is slow, so a small fixed number of iterations (for example 5 to 20) is a common compromise between regularity and randomness.

#### Graded Seed Density by Rejection Sampling

To produce a seed density $\lambda(\mathbf{x})$ that varies in space:

1. Draw a candidate $\mathbf{x}$ uniformly in the domain.
2. Accept it with probability $p = \lambda(\mathbf{x})/\lambda_{\max}$.
3. Repeat until the target seed count is reached.

Mean cell size then follows $\ell(\mathbf{x}) = \lambda(\mathbf{x})^{-1/3}$. A density-weighted Lloyd pass can then smooth the result.

#### Boundary Handling

An unbounded Voronoi cell near the domain edge has infinite extent. Standard fixes are:

- **Clipping** each cell to the domain polyhedron.
- **Mirror seeds**: reflect seeds across each boundary face so cells terminate on the boundary plane.
- **Periodic images**: surround the seed set with translated copies, which is required for homogenization on a representative volume.
- **Boundary seeds** placed on the surface with prescribed spacing.

---

### Voronoi Strut Lattices

#### Relative Density

For circular struts of radius $r$ along all Voronoi edges, in the slender limit:

$$\bar{\rho} \approx \pi r^2 L_V = \pi c_L\,r^2\lambda^{2/3} = \pi c_L\left(\frac{r}{\ell}\right)^2$$

For Poisson seeds, $\pi c_L \approx 18.3$. Solving for the required radius:

$$\frac{r}{\ell} \approx \sqrt{\frac{\bar{\rho}}{\pi c_L}}$$

Node overlap is neglected, so this overestimates $\bar{\rho}$ as $r/\ell$ grows. In a random tessellation, clusters of short edges cause more overlap than in a periodic cell, so the correction is generally larger [Inference]. Always compute $\bar{\rho}$ from the final CAD or mesh volume.

**Example**

Target $\bar{\rho} = 0.10$ with $\ell = 4\ \text{mm}$ and Poisson seeds:

$$\frac{r}{\ell} = \sqrt{\frac{0.10}{18.34}} = 0.0738 \;\Rightarrow\; r = 0.295\ \text{mm},\; d = 0.59\ \text{mm}$$

About 15% of edges are shorter than $0.1\ell = 0.4\ \text{mm}$, which is shorter than the strut diameter. Those edges collapse into lumped, over-thick node regions, so the realized density and local stiffness differ from the formula.

#### Handling Short Edges

Very short edges cause three problems: tiny geometric features that fail to print, merged node blobs that raise local density, and poorly shaped analysis elements. Common remedies:

- **Edge collapse**: merge vertices closer than a threshold, for example a fraction of the strut diameter [Inference: threshold is a design choice, commonly 0.2 to 0.5 strut diameters].
- **Seed regularization**: use Poisson-disk seeds or a few Lloyd iterations, which removes most short edges.
- **Minimum cell-size constraint** in the generator.

#### Connectivity and Stiffness Scaling

Voronoi edge networks have $Z = 4$, below the Maxwell requirement of $Z \ge 6$ for stretching dominance. In the pin-jointed limit the network contains mechanisms, so loads are carried by strut bending and:

$$\frac{E^*}{E_s} \propto \bar{\rho}^{\,2}, \qquad \frac{\sigma_{pl}^*}{\sigma_{ys}} \propto \bar{\rho}^{\,3/2}$$

This matches open-cell foam behavior. Random Voronoi lattices therefore deliver low stiffness for their density but a long, stable stress plateau suitable for energy absorption, followed by densification at approximately $\varepsilon_D \approx 1 - 1.4\bar{\rho}$ (a Gibson–Ashby foam estimate that is approximate for strut lattices).

#### Delaunay Edge Lattices

Placing struts on the Delaunay edges of the same seeds gives a network with mean connectivity of about 15.5. That is above the heuristic $Z = 12$ for stretching-dominated behavior, so a near-linear stiffness-density relationship is expected [Inference: strut-length variance, sliver tetrahedra and long edges may degrade this, so verify by simulation]. Delaunay lattices are denser in struts per cell and typically need smaller radii for the same $\bar{\rho}$. Because the strut count per cell is much higher, the printable minimum strut size sets a larger minimum cell size.

---

### Voronoi Shell and Closed-Cell Structures

#### Relative Density of Thickened Faces

If every Voronoi face is thickened to a wall of thickness $t$, with $t \ll \ell$:

$$\bar{\rho} \approx S_V\,t = c_S\,\lambda^{1/3}\,t = c_S\,\frac{t}{\ell}$$

with $c_S \approx 2.9$ for Poisson seeds. Wall overlaps at edges and vertices are counted multiple times in this first-order estimate, so verify with mesh volume.

**Example**

Target $\bar{\rho} = 0.10$ with $\ell = 4\ \text{mm}$:

$$t \approx \frac{0.10 \times 4}{2.92} = 0.137\ \text{mm}$$

This is thinner than the practical minimum wall of many AM processes (often a few tenths of a millimeter, process dependent). To use a wall of $t = 0.4\ \text{mm}$ at the same density, the mean cell size must increase to about $\ell = 2.92 \times 0.4 / 0.10 \approx 11.7\ \text{mm}$.

#### Open-Cell Shell Variants

- **Face removal**: delete a fraction of faces so cells connect, leaving mainly edge-like Plateau borders. The solid-fraction split $\phi$ between edges and faces then follows the Gibson–Ashby expressions above.
- **Perforated walls**: add holes to every face. Holes lower stiffness but give a drainage path.
- **Vent holes** in closed cells are required for powder bed fusion and vat photopolymerization, otherwise unfused powder or resin remains sealed inside.

Closed-cell Voronoi foams cannot be cleaned unless vents are included in the design, so decide the escape path before choosing wall thickness.

---

### Mechanical Behavior and Randomness

#### Effect of Irregularity

Disorder lowers the effective properties relative to a regular structure of the same relative density:

- **Stiffness**: reduced compared with the ordered Kelvin structure, because irregular cells contain thinner or more-bent struts and non-uniform load paths.
- **Strength**: governed by the weakest cells. Thin struts and large cells fail first, so scatter across realizations is substantial.
- **Plateau behavior**: strain localization in a weak band is more likely than in periodic structures.
- **Fatigue**: cracks tend to initiate at short, thick nodes or at thin struts, depending on loading [Unverified: initiation sites depend on process and material].

Studies of random foams generally report knockdowns in stiffness and strength with increasing cell-size dispersion, though the size depends on the model and the density range [Unverified: quantitative factors vary between studies].

#### Representative Volume and Ensemble Statistics

Because random structures have no repeating cell, effective properties converge only for a large enough **representative volume element (RVE)**.

- A volume containing several cells per dimension is required for stable averages. A common guideline is at least 5 to 10 cells per side [Inference: depends on dispersion and the property of interest].
- Compute properties for multiple independent realizations (different random seeds) and report mean and standard deviation.
- Small specimens show larger variability, and the weakest local region can dominate strength.

For a property $P$ measured over $N_r$ realizations, the standard error of the mean is:

$$\text{SE} = \frac{s_P}{\sqrt{N_r}}$$

where $s_P$ is the sample standard deviation.

#### Isotropy

Random seeds give statistically isotropic properties when the domain is large. The ensemble-average elastic tensor approaches isotropy, so the Zener ratio $A = 2C_{44}/(C_{11} - C_{12})$ tends toward 1 on average [Inference]. Any single finite specimen still shows some anisotropy, and anisotropic seeding (stretched domains or oriented seed distributions) can deliberately introduce it.

---

### Related Stochastic Generators

#### Gaussian Random Field (Spinodoid) Structures

An alternative to Voronoi is a Gaussian random field built from a sum of random plane waves:

$$\phi(\mathbf{x}) = \sqrt{\frac{2}{N}}\sum_{n=1}^{N}\cos\left(\gamma_n + \boldsymbol{\beta}_n\cdot\mathbf{x}\right)$$

where $\gamma_n$ are random phases and $\boldsymbol{\beta}_n$ are random wave vectors. The solid is the region $\phi(\mathbf{x}) \ge \phi_0$. With the normalization above, $\phi$ has unit variance, so the solid volume fraction is:

$$\bar{\rho} = \frac{1}{2}\,\text{erfc}\!\left(\frac{\phi_0}{\sqrt{2}}\right)$$

Restricting the wave vector directions to cones around chosen axes produces anisotropic, spinodal-decomposition-like structures. Such fields are smooth and self-supporting-friendly, with no sharp nodes. This is the same implicit approach used for TPMS (triply periodic minimal surface) lattices, but with random instead of periodic phases.

#### Image-Based Foams

Micro-CT of real foams or bone provides seeds, cell sizes and strut thickness distributions that can seed a digital twin. The extracted statistics (cell volume distribution, edge length distribution) can then be matched by tuning seed regularity.

---

### Worked Example: Voronoi Statistics and Strut Radius

**Example**

The script builds a periodic Poisson–Voronoi tessellation with `scipy.spatial.Voronoi`, measures regularity and edge statistics, applies a Monte Carlo approximation of Lloyd relaxation, and computes the strut radius needed for $\bar{\rho} = 0.10$ from the edge length per volume.

```python
import itertools
import numpy as np
from scipy.spatial import Voronoi, ConvexHull, cKDTree

SHIFTS = np.array(list(itertools.product((-1, 0, 1), repeat=3)), float)

def lloyd_mc(pts, iters, rng, m=60000):
    """Approximate periodic Lloyd relaxation using Monte Carlo centroids."""
    n = len(pts)
    for _ in range(iters):
        samp = rng.random((m, 3))
        images = np.vstack([pts + s for s in SHIFTS])      # 27 periodic copies
        _, j = cKDTree(images).query(samp)
        owner = j % n                                       # copy blocks have length n
        disp = np.zeros_like(pts)
        np.add.at(disp, owner, samp - images[j])            # displacement to own image
        cnt = np.bincount(owner, minlength=n)
        pts = (pts + disp / np.maximum(cnt, 1)[:, None]) % 1.0
    return pts

def voronoi_stats(pts):
    """Periodic Voronoi in the unit cube. Returns cell volumes, face area per volume, edge lengths."""
    n = len(pts)
    allp = np.vstack([pts] + [pts + s for s in SHIFTS if np.any(s)])
    vor = Voronoi(allp)
    vols = np.empty(n); areas = np.empty(n)
    for i in range(n):
        hull = ConvexHull(vor.vertices[vor.regions[vor.point_region[i]]])
        vols[i], areas[i] = hull.volume, hull.area
    seen, lens = set(), []
    for rv in vor.ridge_vertices:
        if -1 in rv:
            continue
        for a, b in zip(rv, rv[1:] + rv[:1]):
            key = (min(a, b), max(a, b))
            if key in seen:
                continue
            seen.add(key)
            p, q = vor.vertices[a], vor.vertices[b]
            mid = 0.5 * (p + q)
            if np.all(mid >= 0) and np.all(mid < 1):        # count each edge once per period
                lens.append(np.linalg.norm(p - q))
    return vols, 0.5 * areas.sum(), np.array(lens)

rng = np.random.default_rng(1)
n = 1500
ell = n ** (-1 / 3)                                          # mean cell size = lambda^(-1/3)
sets = {"Poisson": rng.random((n, 3))}
sets["Lloyd x5"] = lloyd_mc(sets["Poisson"], 5, rng)
sets["Lloyd x20"] = lloyd_mc(sets["Poisson"], 20, rng)

print(f"{'seeds':10s} {'CoV(V)':>7} {'L_V/lam^(2/3)':>14} {'S_V/lam^(1/3)':>14} "
      f"{'edges/cell':>11} {'<0.1 ell':>9} {'r/ell @rho=0.10':>16}")
for name, p in sets.items():
    vols, S_V, e = voronoi_stats(p)
    L_V = e.sum()                                            # unit volume
    c = L_V / n ** (2 / 3)
    r_over_ell = np.sqrt(0.10 / (np.pi * c))
    print(f"{name:10s} {vols.std()/vols.mean():7.3f} {c:14.3f} {S_V/n**(1/3):14.3f} "
          f"{len(e)/n:11.2f} {np.mean(e < 0.1*ell):9.3f} {r_over_ell:16.4f}")
```

**Output**



```
seeds       CoV(V)  L_V/lam^(2/3)  S_V/lam^(1/3)  edges/cell  <0.1 ell   r/ell @rho=0.10
Poisson      0.415          5.838          2.915       13.60     0.153            0.0738
Lloyd x5     0.142          5.566          2.765       12.87     0.112            0.0756
Lloyd x20    0.080          5.501          2.728       12.52     0.090            0.0761
```

Exact digits depend on the random seed, the number of seeds, the SciPy version and the Monte Carlo sample size. With a different realization the Poisson row varies by a few percent. The trend is stable: relaxation reduces the cell volume CoV, edge length per volume and the fraction of very short edges, and it slightly increases the radius-to-cell-size ratio needed for a given $\bar{\rho}$ because there is less edge length per volume.

---

### Additive Manufacturing Considerations

| Issue | Effect | Mitigation |
| --- | --- | --- |
| **Short edges and node clusters** | Merged blobs, unprintable micro-features | Edge collapse, Poisson-disk or relaxed seeds |
| **Wide strut-angle distribution** | Some struts near horizontal and unsupported in powder bed fusion | Check overhang angle per strut, reorient the part, add supports or bias the seeds [Inference: threshold is process dependent] |
| **Thin struts in large cells** | Underbuilt or broken struts | Impose a minimum radius, limit maximum cell size |
| **Closed cells** | Trapped powder or resin | Vent holes, face removal, open-cell design |
| **As-built diameter error** | Density and stiffness shift (stiffness varies roughly as $\bar{\rho}^2$, so as diameter$^4$) | Calibrate effective diameter with coupons |
| **File size** | Many struts and faces | Beam-graph export, adaptive meshing, decimation with thickness re-check |
| **Reproducibility** | Each seed set is a different part | Store the seed list or RNG seed and software version |

**Sensitivity to diameter error.** For a bending-dominated Voronoi strut lattice, $\bar{\rho} \propto d^2$ and $E^* \propto \bar{\rho}^2$, so a diameter error $\delta$ gives:

$$\frac{E^*_{\text{built}}}{E^*_{\text{CAD}}} \approx (1+\delta)^4$$

A 10% diameter increase raises stiffness by about 46%, and the effect is larger in thin-strut regions where a fixed absolute error is a larger fraction of the diameter. Behavior varies by machine, material and orientation.

#### Biomedical Use

Voronoi and stochastic porous structures are widely used for bone scaffolds and implant coatings because they mimic the irregular pore architecture of trabecular bone. Pore size is a design target, and pore sizes of roughly 100 to 600 micrometers are often cited for bone ingrowth, but the optimal range depends on material, site and study [Unverified: values vary widely]. Matching modulus to bone reduces stress shielding. Cancellous bone has a relative density that spans roughly 0.05 to 0.3, depending on site and individual [Unverified].

---

### Software and Tooling

Several design tools include Voronoi lattice generators. One mesh-based DfAM package documents control over the porosity and density of Voronoi lattice structures, and earlier releases added a Voronoi-based tool that generates a randomized lattice with local parameters such as a range of pore sizes. Implicit modeling platforms and Grasshopper-based tools also offer Voronoi or stochastic lattice workflows, and feature sets differ by version and license [Unverified: confirm in current documentation]. [materialise](https://reseller.materialise.com/fr/node/4147)[helpjuice](https://static.helpjuice.com/helpjuice_production/uploads/upload/image/5908/direct/1605719783336-3-matic%2015.0%20-%20Release%20notes.pdf)

Common open-source building blocks:

| Tool | Role |
| --- | --- |
| **SciPy (Qhull)** | Voronoi and Delaunay computation |
| **Voro++** | Fast 3D Voronoi cell computation, per-cell geometry |
| **CGAL** | Robust Voronoi, Delaunay, periodic and weighted triangulations |
| **Neper** | Tessellation (including Laguerre) and meshing for polycrystal-like structures |
| **Gmsh, TetGen, Netgen** | Meshing of the resulting solid geometry |
| **trimesh, PyVista** | Mesh checks, volumes, visualization |
| **Surface Evolver** | Equilibrium foam relaxation |

---

### Design Workflow

1. **Define the domain** and any solid interface regions.
2. **Set the target** $\bar{\rho}$, mean cell size $\ell$, minimum strut or wall thickness, and minimum pore size.
3. **Choose regularity**: Poisson for maximum disorder, Poisson-disk or relaxed seeds for printability.
4. **Generate seeds** (with a density field if graded), and store the RNG seed.
5. **Tessellate** with boundary handling (clip, mirror or periodic).
6. **Select geometry**: struts, thickened faces, or a perforated hybrid.
7. **Clean up**: collapse short edges, enforce minimum feature size, add vents.
8. **Size the thickness** from $r/\ell$ or $t/\ell$ and correct from measured mesh volume.
9. **Analyze** several realizations using beam, solid or voxel finite element models, at a representative volume size.
10. **Print and test** coupons at 3 to 5 or more densities with several replicates, and fit $E^*(\bar{\rho})$ and $\sigma^*(\bar{\rho})$ on as-built density (ISO 13314 for porous and cellular metals).

---

### Verification Checklist

- Watertight, manifold mesh, single connected component.
- Local relative density map compared with the target field.
- Minimum strut or wall thickness above the process limit everywhere.
- Histogram of edge lengths, with short-edge fraction reported.
- Overhang analysis across the full range of strut or wall angles.
- Powder or resin escape path for every enclosed volume.
- Property statistics over at least several independent realizations.
- Comparison of as-built and CAD volume, and of as-built strut or wall thickness.

---

### Common Pitfalls

- Treating one random realization as representative, instead of reporting ensemble statistics.
- Using the periodic-lattice relative-density formula for Voronoi structures, instead of the edge-length-per-volume constants $c_L$ and $c_S$.
- Leaving short edges in place, which creates unprintable features and over-dense nodes.
- Choosing wall thickness without checking it against the process minimum, which pushes closed-cell designs to impractically large cells (as in the $t = 0.137\ \text{mm}$ example).
- Printing closed-cell foams without vents.
- Testing specimens that are too small to contain an RVE, so edge effects and the weakest region dominate.
- Comparing densities computed with different definitions (lattice only versus including skins).
- Forgetting to save the seed set, which makes the part non-reproducible.
- Assuming a Voronoi strut network is stretching-dominated because it looks dense. Its connectivity $Z = 4$ makes it bending-dominated.

**Conclusion**

Stochastic foams and Voronoi structures replace the repeating unit cell with a statistical description: a seed set and a tessellation rule. Voronoi edges give open-cell, bending-dominated strut networks with $Z = 4$ and foam-like scaling ($E^*/E_s \propto \bar{\rho}^2$). Voronoi faces give closed-cell or shell structures whose density follows $\bar{\rho} \approx S_V t$ and whose stiffness gains a membrane contribution. Relative density, regularity and edge-length statistics follow from the seed density and the relaxation level, and these quantities determine strut radius, wall thickness and printability. Successful designs control short edges, specify vents or open paths for powder and resin, test several random realizations in a representative volume, and calibrate against as-built coupons, since behavior varies by process, machine, material and orientation.

---

### Related Topics

- Gibson–Ashby models for open-cell and closed-cell foams
- Centroidal Voronoi tessellations and Lloyd relaxation
- Poisson-disk sampling and blue-noise point sets
- Delaunay triangulation and weighted (Laguerre) tessellations
- Representative volume elements and ensemble homogenization of random media
- Spinodoid and Gaussian random field metamaterials
- Trabecular bone modeling and porous implant design
- Energy absorption of random foams and graded density foams
- Micro-CT characterization and digital twins of foams
- Mesh generation and cleanup for stochastic lattices