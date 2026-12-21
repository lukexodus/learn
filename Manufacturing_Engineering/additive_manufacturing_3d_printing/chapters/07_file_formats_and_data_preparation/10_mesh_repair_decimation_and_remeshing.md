## Mesh Repair, Decimation and Remeshing


### Overview

Three operations turn a raw geometric file into a printable, efficient model:

- **Mesh repair** restores validity, meaning a closed, consistently oriented surface without self-intersections.
- **Decimation** reduces the triangle count while keeping the shape within a controlled error.
- **Remeshing** rebuilds the triangulation (edge lengths, triangle shapes, density) while approximating the same shape.

They are separate because they solve different problems. A mesh can be valid but enormous (a CAD export with 5 million triangles), or compact but invalid (a hand-sculpted model with holes). A valid, well-sized mesh can still be badly shaped, with sliver triangles from decimation or uneven density from a scan.

**Key Points**

- Repair comes first, because decimation and remeshing assume well-defined topology and can amplify existing defects.
- Every operation moves the surface. Quantify the movement (volume change, Hausdorff distance, minimum wall thickness) instead of trusting the tool.
- Decimation and remeshing can themselves create defects (flipped faces, self-intersections, collapsed thin walls), so re-validate after each geometric operation.
- The accuracy target comes from the process (nozzle width, laser spot, pixel pitch), not from the file. Geometry finer than the process can reproduce only costs memory and slicing time.

### Prerequisites Refresher

- A **triangle mesh** is a set of vertices and triangular faces approximating a surface. STL stores each triangle with its own three coordinate triples and no shared indices. Connectivity must be recovered by **welding** coincident vertices. Indexed formats (OBJ, PLY, 3MF) store shared vertices explicitly.
- A **manifold** (2-manifold) mesh has every edge shared by exactly two faces and every vertex surrounded by a single connected fan of faces. **Watertight** means no boundary edges (no edge with only one face).
- **Consistent winding** means adjacent faces traverse their shared edge in opposite directions. Counter-clockwise ordering seen from outside gives outward normals through the right-hand rule. The **signed volume** $V=\frac{1}{6}\sum_i \mathbf{v}_{i,0}\cdot(\mathbf{v}_{i,1}\times\mathbf{v}_{i,2})$ is positive for a correctly oriented closed mesh.
- For a closed orientable triangle mesh of genus $g$, $V-E+F=2-2g$, $F=2V-4+4g$, and $E=3V-6+6g$. For large meshes of low genus, $F\approx 2V$ and the average vertex valence is approximately 6.
- A **sliver** is a triangle with a very small minimum angle or very large aspect ratio, which makes it numerically fragile.

### Mesh Repair

#### Defect-to-Remedy Map

| Defect | Typical cause | Primary remedy | Caveat |
| --- | --- | --- | --- |
| Unwelded vertices (apparent cracks everywhere) | Raw STL, per-patch export | Merge vertices within tolerance | Tolerance too large collapses thin features |
| Degenerate faces (zero area) | Welding, CAD noise, decimation | Delete, or collapse the short edge | Deleting can open a tiny hole that must be refilled |
| Duplicate faces | Concatenated or double-exported meshes | Delete duplicates | Check for opposite-facing duplicate pairs (internal sheets) |
| Holes / boundary loops | Missing triangles, scan gaps, bad export | Hole filling or stitching | Large non-planar holes need curvature-aware filling |
| Non-manifold edges (3+ faces) | Fins, internal walls, unmerged bodies | Remove extra faces, split edge, or boolean union | Choice of which face to remove affects geometry |
| Non-manifold vertices (bowtie) | Parts touching at a point, bad decimation | Duplicate the vertex per fan, or nudge apart | Splitting separates the fans and may leave them as two shells |
| Flipped faces / inverted mesh | Mirroring, boolean leftovers | Orientation propagation, then global sign by signed volume | Ambiguous at non-manifold edges |
| Self-intersections | Sculpting, offsetting, overlapping bodies | Boolean union, winding-number extraction, or volumetric rebuild | Exact boolean needs near-manifold input |
| Floating shells ("islands") | Scan noise, stray bodies | Delete components below an area or volume threshold | Never delete a shell that is an intended separate part or a cavity |

#### Repair Order

1. **Weld** vertices (indexed formats skip this).
2. **Remove degenerate and duplicate faces**, and unreferenced vertices.
3. **Resolve non-manifold edges and vertices**, then fill holes.
4. **Orient**: propagate consistent winding, then set each shell's sign by signed volume.
5. **Resolve self-intersections** and overlapping shells.
6. **Validate** against the original (volume, bounding box, deviation).

The order matters. Orientation propagation needs manifold edges to be unambiguous, and intersection resolution should run last because earlier steps change which triangles intersect.

#### Hole Filling

A **boundary loop** is a closed chain of boundary edges. A genuine defect is a boundary loop on a surface that should be closed. A through-hole in a solid (a bolt hole) is not a mesh hole, because the surrounding surface is closed and has genus greater than 0.

Standard approaches, from simplest to most capable:

- **Planar fan or ear clipping**: connect the loop with triangles. It is fast and adequate for small, nearly flat holes, but produces folds and long slivers on curved or large holes.
- **Minimum-weight triangulation** (Liepa's approach): choose the triangulation of the loop that minimizes a cost such as (largest dihedral angle, then total area). Dynamic programming over loop vertices $i<m<j$:

$$W_{i,j}=\min_{i<m<j}\left(W_{i,m}+W_{m,j}+\omega(i,m,j)\right)$$

This runs in $O(n^3)$ time for a loop of $n$ vertices, so it is applied to the loop's boundary vertices and is cheap in practice.

- **Refine and fair**: after the initial patch, split edges until the patch's edge length matches the surrounding mesh, flip edges to improve quality, then smooth the new vertices by minimizing a membrane or thin-plate energy (solving a Laplacian or bi-Laplacian system with the loop as a boundary condition) so the patch blends with the surface curvature.
- **Implicit filling**: reconstruct a continuous surface (see volumetric repair below) so holes close naturally.

Practical rules:

- Cap by loop size (for example, fill only loops under a maximum edge count). Large loops usually mean a truncated model that needs a deliberate cap, not an automatic fill.
- Do not fill holes that are intentional openings in a thin open surface unless the part is meant to be a solid.
- A hole fill may close the opening at an interface where two separate parts were meant to be distinct. Inspect fill locations.

#### Non-Manifold Resolution

- **Non-manifold edge (fin)**: if the extra face is a dangling sheet, delete it. If it is an internal wall between merged bodies, a boolean union removes it and keeps the outer boundary.
- **Non-manifold vertex (bowtie)**: duplicate the vertex so each fan owns its own copy. The result is manifold but the two fans may now be separate regions touching at a point. If the part is physically meant to be one body, a tiny local thickening (a boolean union with a small bridge) is a better fix than a coordinate nudge.
- **Duplicate and opposite-facing duplicate faces**: an exact duplicate is safe to delete. A pair with opposite winding forms a zero-thickness internal sheet and should be removed together.

#### Orientation Repair

Breadth-first propagation across manifold edges flips any neighbor that traverses the shared edge in the same direction as the current face, in $O(F)$ time per connected component. Then the sign of each component is set from its signed volume. A cavity shell must end up inward-facing relative to the outer body, so shell-by-shell "make everything outward" automation can fill intended internal voids. Verify cavities explicitly. Non-orientable surfaces (Möbius-like topology) cannot be consistently oriented at all.

#### Self-Intersection Resolution

A **self-intersection** is a place where two non-adjacent faces cross. Slicers resolve inside versus outside from contour loops, so crossing surfaces produce contours with ambiguous winding and unintended voids or doubled material.

- **Boolean union (corefinement)**: compute exact intersection curves, retriangulate, and keep the outer boundary. It preserves geometry well but requires reasonably manifold input and exact or adaptive-precision predicates.
- **Generalized winding number**: for a query point $p$, $w(p)=\sum_f \Omega_f(p)/(4\pi)$, where $\Omega_f(p)$ is the solid angle subtended by face $f$ at $p$. For a closed, consistently oriented mesh it is about 1 inside and 0 outside, and it varies smoothly for imperfect meshes (holes, overlaps, flipped patches). Thresholding $w(p)\approx 0.5$ gives a robust inside/outside classification, and the outer surface can then be extracted. Hierarchical approximations (fast winding numbers) make this practical for large meshes.
- **Voxel or distance-field rebuild**: always returns a clean manifold but trades detail for robustness (see the volumetric section).
- **Slicer-side union**: some slicers union overlapping volumes at slice time. This leaves the file unchanged, and the behavior depends on the slicer and version. Verify with a layer preview.

#### Volumetric Repair

Instead of patching the triangle soup, build a volume and re-extract a surface:

1. **Signed distance field (SDF)**: sample the distance to the surface on a grid with spacing $h$ (the voxel size), signed by an inside/outside test (winding number, ray parity, or flood fill from outside).
2. **Surface extraction**: marching cubes places vertices by linear interpolation along grid edges. Dual contouring places vertices by minimizing a quadric error function, which can reproduce sharp edges and corners.
3. **Result**: a manifold, intersection-free, orientable surface by construction.

Trade-offs:

- Details smaller than roughly one voxel are lost, and sharp edges are rounded (marching cubes). [Inference] A common rule of thumb is to choose $h$ at or below the smallest feature you must keep divided by 2 to 3.
- Memory grows as $(L/h)^3$ for a part of extent $L$ (sparse structures such as OpenVDB reduce this).
- Triangle counts after extraction are high and uniform, so decimation usually follows.

**Poisson surface reconstruction** is the other implicit route. Given points with oriented normals, it solves for an indicator function $\chi$ whose gradient best matches the normal field:

$$\Delta\chi=\nabla\cdot\vec{V}$$

and extracts the 0.5 isosurface. It produces a watertight, smooth surface and is well suited to scan point clouds. It needs reliable normal orientation, and its octree depth controls the resolution. It also tends to smooth sharp features and can add spurious sheets (bulges) where data is sparse.

#### Scan-Derived Meshes

Meshes from photogrammetry or 3D scanners usually combine noise, holes, floaters, and over-density:

1. Remove small disconnected components by area or triangle count.
2. Denoise (bilateral or feature-preserving smoothing).
3. Fill holes, or reconstruct (Poisson).
4. Decimate to a sensible density.
5. Re-validate and check that thin features were not eroded.

#### Repair Risks

- Automatic fixes optimize for validity, not fidelity. Measure the change.
- Aggressive welding merges separate thin features. Hole filling can bridge gaps that were deliberately open (vents, clearance gaps between assembled parts).
- Voxelization and Poisson remove fine detail (text, threads, lattice struts).

### Decimation

#### Motivation

- **File size**: binary STL uses $84+50N$ bytes for $N$ triangles, so 1,000,000 triangles is about 50 MB. STL also stores each interior vertex roughly 6 times (once per incident face), where an indexed format stores it once.
- **Slicer and viewer performance**: contour generation, repair, and previews scale with triangle count.
- **Over-tessellation**: CAD exports and marching-cubes output often place many triangles on flat or gently curved regions that contribute no shape information.
- **Process resolution limits**: the printer cannot reproduce detail below its own resolution, so extra triangles do nothing.

#### Algorithms

| Method | Idea | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Vertex clustering** | Overlay a grid of cell size $h$, merge all vertices in a cell into one representative | Very fast, simple, error bounded by the cell diagonal ($\sqrt{3}\,h$ in 3D) | Not topology preserving, can create non-manifold geometry, uniform error |
| **Vertex decimation** | Remove vertices whose neighborhood is nearly planar, retriangulate the hole | Good on flat regions, topology can be preserved | Local planarity criterion only, error not tightly bounded |
| **Edge collapse with quadric error** | Repeatedly collapse the edge with the smallest quadric cost | Best quality-to-cost ratio, adapts density to curvature, easy to bound error | Needs safeguards to avoid flips, thin-wall collapse, and boundary shrink |
| **Planar / coplanar merge** | Merge adjacent faces with nearly equal normals | Zero error on exactly planar regions | Only helps flat surfaces |

#### Quadric Error Metrics

Each triangle's supporting plane is $\mathbf{p}=[a\;b\;c\;d]^T$ with $a^2+b^2+c^2=1$, so the squared distance from a point $\mathbf{v}=[x\;y\;z\;1]^T$ to the plane is $(\mathbf{p}^T\mathbf{v})^2$. The error of a vertex is the sum of squared distances to the planes of its incident faces:

$$\Delta(\mathbf{v})=\sum_{\mathbf{p}}(\mathbf{p}^T\mathbf{v})^2=\mathbf{v}^T\left(\sum_{\mathbf{p}}\mathbf{p}\mathbf{p}^T\right)\mathbf{v}=\mathbf{v}^TQ\mathbf{v}$$

Each vertex stores a symmetric $4\times4$ matrix $Q$. Collapsing an edge $(\mathbf{v}_1,\mathbf{v}_2)$ to a new vertex $\bar{\mathbf{v}}$ gives it $\bar{Q}=Q_1+Q_2$. The optimal position satisfies:

$$\begin{bmatrix}q_{11}&q_{12}&q_{13}&q_{14}\\q_{12}&q_{22}&q_{23}&q_{24}\\q_{13}&q_{23}&q_{33}&q_{34}\\0&0&0&1\end{bmatrix}\bar{\mathbf{v}}=\begin{bmatrix}0\\0\\0\\1\end{bmatrix}$$

If this matrix is singular (a perfectly flat or cylindrical neighborhood), implementations fall back to the best of the two endpoints and the midpoint. The algorithm then proceeds:

1. Compute $Q$ for every vertex and the cost $\Delta(\bar{\mathbf{v}})$ for every valid edge.
2. Keep edges in a min-heap keyed by cost.
3. Pop the cheapest edge, collapse it, and update the costs of affected neighbors.
4. Stop at a target triangle count or when the cheapest cost exceeds an error limit.

Overall complexity is $O(N\log N)$. Collapsing an interior edge of a closed manifold removes 1 vertex, 3 edges, and 2 faces, so the Euler characteristic is unchanged. Edges in perfectly flat regions have zero cost and collapse first, which is why CAD-sourced meshes shrink dramatically with little visible error.

#### Constraints and Safeguards

- **Link condition** (topology preservation): an edge $(u,v)$ may be collapsed without changing topology only if the neighbors common to $u$ and $v$ are exactly the two vertices opposite that edge (the intersection of their vertex links equals the link of the edge itself). Violating it pinches the surface or creates non-manifold vertices.
- **Normal-flip rejection**: reject a collapse if any surviving triangle's normal rotates by more than a threshold (for example, past 90 degrees) relative to its old normal.
- **Boundary preservation**: penalize or forbid moving boundary vertices, otherwise open surfaces shrink. Printable models are closed, but cut or partial models can have boundaries.
- **Feature preservation**: increase cost for edges across sharp dihedral angles so creases and corners are not rounded.
- **Triangle quality limit**: reject collapses that produce triangles below a quality threshold, to avoid slivers.
- **Area-weighted or volume-preserving variants**: help reduce systematic shrinkage.

#### Choosing the Error Tolerance

Drive decimation by **error bound**, not only by target count. The same triangle count is lossless on one model and destructive on another.

For a curved surface with local radius of curvature $R$ and allowed chord error (sagitta) $s$, the maximum edge length is:

$$c=2\sqrt{2Rs-s^2}\approx 2\sqrt{2Rs}$$

and the number of segments around a full circle of radius $R$ is:

$$n\ge\frac{\pi}{\arccos\left(1-s/R\right)}$$

For $R=10$ mm and $s=0.01$ mm, $n=71$ segments and $c\approx 0.88$ mm. Because surface triangle counts scale roughly with $1/c^2$ and $c\propto\sqrt{s}$, halving the allowed error roughly doubles the triangle count on curved surfaces.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="880" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Chord Error and Edge Length (svg_diagram)</title>
<rect x="0" y="0" width="880" height="330" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#222222">Chord Error and Edge Length (svg_diagram)</text>
<path d="M190,109.47 A220,220 0 0 1 410,109.47" fill="none" stroke="#1a4d8f" stroke-width="3" />
<line x1="190" y1="109.47" x2="410" y2="109.47" stroke="#333333" stroke-width="2.5" />
<line x1="300" y1="300" x2="190" y2="109.47" stroke="#888888" stroke-width="1.2" stroke-dasharray="6,4" />
<line x1="300" y1="300" x2="410" y2="109.47" stroke="#888888" stroke-width="1.2" stroke-dasharray="6,4" />
<line x1="300" y1="300" x2="300" y2="80" stroke="#888888" stroke-width="1.2" stroke-dasharray="6,4" />
<line x1="300" y1="80" x2="300" y2="109.47" stroke="#cc0000" stroke-width="5" />
<circle cx="190" cy="109.47" r="5" fill="#1a4d8f" />
<circle cx="410" cy="109.47" r="5" fill="#1a4d8f" />
<circle cx="300" cy="300" r="4" fill="#555555" />
<line x1="300" y1="92" x2="470" y2="60" stroke="#cc0000" stroke-width="1.2" />
<text x="476" y="64" font-size="13" fill="#cc0000">s = sagitta (chord error)</text>
<text x="314" y="132" font-size="13" fill="#222222">chord c</text>
<text x="368" y="208" font-size="13" fill="#222222">R</text>
<text x="170" y="104" text-anchor="end" font-size="12" fill="#444444">mesh vertex</text>
<text x="300" y="320" text-anchor="middle" font-size="12" fill="#444444">circle center</text>
<text x="520" y="110" font-size="14" font-weight="bold" fill="#222222">Relations (n = segments per full circle)</text>
<text x="520" y="140" font-size="13" fill="#222222">Sagitta: s = R(1 − cos(π/n))</text>
<text x="520" y="164" font-size="13" fill="#222222">Chord length: c = 2R·sin(π/n) ≈ 2√(2Rs)</text>
<text x="520" y="188" font-size="13" fill="#222222">Segments needed: n ≥ π / arccos(1 − s/R)</text>
<text x="520" y="224" font-size="13" fill="#222222">Example: R = 10 mm, s = 0.01 mm</text>
<text x="520" y="246" font-size="13" fill="#222222">gives n = 71 segments, c ≈ 0.88 mm</text>
<text x="520" y="274" font-size="12" fill="#444444">Halving s roughly doubles the surface triangle</text>
<text x="520" y="291" font-size="12" fill="#444444">count (count ∝ 1/c², and c ∝ √s).</text>
</svg>

Rule-of-thumb starting points for the maximum allowed surface deviation (before the slicer's own resolution and the printer's accuracy are considered):

| Process | Starting deviation tolerance | Rationale |
| --- | --- | --- |
| FDM / FFF (0.4 mm nozzle) | 0.02 to 0.05 mm | Extrusion width and layer height dominate |
| SLA / DLP resin | 0.01 to 0.02 mm | Pixel pitch and laser spot are tens of micrometers |
| Powder bed fusion | 0.01 to 0.03 mm | Laser spot and powder size limit resolution |

[Inference] These are practical heuristics, not standards. Calibrate against the smallest feature and tightest fit in the part. Most slicers also apply their own contour simplification (a minimum segment length or "resolution" setting), so geometry finer than that tolerance contributes nothing, and the setting name and default vary by slicer and version.

#### Decimation Pitfalls

- **Thin-wall collapse**: if the error limit approaches the wall thickness, opposite faces can merge and walls vanish or pinch. [Inference] Keep the limit well below the thinnest wall (for example, under 10 to 25 percent of it).
- **Feature loss**: embossed text, thread crests, small pins, and snap-fit details are low-area features that quadric cost may remove first.
- **Fit-critical surfaces**: bores, shafts, and mating faces need a tighter local tolerance than cosmetic surfaces. Where the tool lacks per-region control, split the model or protect those regions.
- **Slivers and flips**: decimation creates high-aspect triangles. They are valid but numerically fragile for later boolean or offset operations.
- **Systematic shrinkage**: convex shapes tend to shrink slightly because vertices move inward. Check the volume change.
- **Decimating before repair**: removes the cues that make defects detectable and can lock defects in.

### Remeshing

#### Goals and Quality Metrics

Remeshing recomputes connectivity to improve triangle shape and size distribution. Typical goals:

- **Uniform (isotropic) edge length** near a target $L$, with near-equilateral triangles.
- **Regular valence** (6 for interior vertices, 4 for boundary vertices), which reduces distortion in subsequent smoothing and offsetting.
- **Curvature-adaptive density** (small triangles at tight curvature, large on flats).
- **Anisotropic elements** (stretched along principal curvature directions) when fewer triangles are preferred over equilateral shape.

For a triangle with edge lengths $a,b,c$ and area $A$, a standard normalized quality measure is:

$$q=\frac{4\sqrt{3}\,A}{a^2+b^2+c^2}$$

It equals 1 for an equilateral triangle and tends to 0 for slivers. An equivalent measure is the radius ratio $2r_{in}/r_{circ}$, where $r_{in}=2A/(a+b+c)$ and $r_{circ}=abc/(4A)$. Also track the minimum interior angle and the aspect ratio (longest edge divided by shortest altitude).

#### Isotropic Incremental Remeshing

The classic approach (Botsch and Kobbelt) iterates a small set of local operators until the mesh is uniform at target edge length $L$:

1. **Split** every edge longer than $\frac{4}{3}L$ at its midpoint.
2. **Collapse** every edge shorter than $\frac{4}{5}L$ (rejecting collapses that would create an edge longer than $\frac{4}{3}L$).
3. **Flip** edges when it reduces the total valence deviation, where for the two vertices on the edge and the two opposite vertices the cost is $\sum(\text{valence}-\text{target})^2$.
4. **Relax** each vertex tangentially toward the centroid of its neighbors, then project back onto the original surface:

$$\mathbf{p}'=\mathbf{p}+\lambda\left(I-\mathbf{n}\mathbf{n}^T\right)(\bar{\mathbf{q}}-\mathbf{p})$$

where $\bar{\mathbf{q}}$ is the neighbor centroid, $\mathbf{n}$ the vertex normal, and $0<\lambda\le 1$. The $(I-\mathbf{n}\mathbf{n}^T)$ term removes the normal component, so vertices slide along the surface instead of shrinking it.

Typically 5 to 10 passes suffice. The projection step keeps the result close to the input surface.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 295" width="880" height="295" font-family="Arial, Helvetica, sans-serif">
<title>Isotropic Remeshing Operators (svg_diagram)</title>
<rect x="0" y="0" width="880" height="295" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#222222">Isotropic Remeshing Operators (svg_diagram)</text>
<g transform="translate(20,60)">
<text x="55" y="-8" text-anchor="middle" font-size="11" fill="#666666">before</text>
<text x="225" y="-8" text-anchor="middle" font-size="11" fill="#666666">after</text>
<polygon points="55,10 105,70 55,130 5,70" fill="#bfdcf5" stroke="#333333" stroke-width="1.5" />
<line x1="55" y1="10" x2="55" y2="130" stroke="#cc0000" stroke-width="3.5" />
<line x1="120" y1="70" x2="160" y2="70" stroke="#555555" stroke-width="2" marker-end="url(#opArrow)" />
<polygon points="225,10 275,70 225,130 175,70" fill="#c6efc6" stroke="#333333" stroke-width="1.5" />
<line x1="225" y1="10" x2="225" y2="130" stroke="#333333" stroke-width="1.5" />
<line x1="175" y1="70" x2="275" y2="70" stroke="#333333" stroke-width="1.5" />
<circle cx="225" cy="70" r="5" fill="#cc0000" />
</g>
<g transform="translate(310,60)">
<text x="55" y="-8" text-anchor="middle" font-size="11" fill="#666666">before</text>
<text x="225" y="-8" text-anchor="middle" font-size="11" fill="#666666">after</text>
<polygon points="55,10 105,70 55,130 5,70" fill="#bfdcf5" stroke="#333333" stroke-width="1.5" />
<line x1="55" y1="10" x2="55" y2="130" stroke="#cc0000" stroke-width="3.5" />
<line x1="120" y1="70" x2="160" y2="70" stroke="#555555" stroke-width="2" marker-end="url(#opArrow)" />
<polygon points="225,10 275,70 225,130 175,70" fill="#c6efc6" stroke="#333333" stroke-width="1.5" />
<line x1="175" y1="70" x2="275" y2="70" stroke="#cc0000" stroke-width="3.5" />
</g>
<g transform="translate(600,60)">
<text x="55" y="-8" text-anchor="middle" font-size="11" fill="#666666">before</text>
<text x="225" y="-8" text-anchor="middle" font-size="11" fill="#666666">after</text>
<polygon points="55,10 105,70 55,130 5,70" fill="#bfdcf5" stroke="#333333" stroke-width="1.5" />
<line x1="55" y1="10" x2="35" y2="70" stroke="#333333" stroke-width="1.5" />
<line x1="55" y1="10" x2="75" y2="70" stroke="#333333" stroke-width="1.5" />
<line x1="55" y1="130" x2="35" y2="70" stroke="#333333" stroke-width="1.5" />
<line x1="55" y1="130" x2="75" y2="70" stroke="#333333" stroke-width="1.5" />
<line x1="5" y1="70" x2="35" y2="70" stroke="#333333" stroke-width="1.5" />
<line x1="75" y1="70" x2="105" y2="70" stroke="#333333" stroke-width="1.5" />
<line x1="35" y1="70" x2="75" y2="70" stroke="#cc0000" stroke-width="3.5" />
<line x1="120" y1="70" x2="160" y2="70" stroke="#555555" stroke-width="2" marker-end="url(#opArrow)" />
<polygon points="225,10 275,70 225,130 175,70" fill="#c6efc6" stroke="#333333" stroke-width="1.5" />
<line x1="225" y1="10" x2="225" y2="130" stroke="#333333" stroke-width="1.5" />
<line x1="175" y1="70" x2="275" y2="70" stroke="#333333" stroke-width="1.5" />
<circle cx="225" cy="70" r="5" fill="#cc0000" />
</g>
<text x="160" y="232" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Split</text>
<text x="160" y="250" text-anchor="middle" font-size="12" fill="#444444">edge longer than 4/3 · L</text>
<text x="450" y="232" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Flip</text>
<text x="450" y="250" text-anchor="middle" font-size="12" fill="#444444">reduces valence deviation</text>
<text x="740" y="232" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Collapse</text>
<text x="740" y="250" text-anchor="middle" font-size="12" fill="#444444">edge shorter than 4/5 · L</text>
<text x="440" y="282" text-anchor="middle" font-size="12" fill="#444444">L = target edge length. Each pass also relaxes vertices tangentially and reprojects them to the original surface.</text>
</svg>

#### Adaptive Sizing

Instead of one global $L$, define a **sizing field** $L(\mathbf{p})$ from local curvature $\kappa=1/R$ and a chord-error budget $s$:

$$L(\mathbf{p})\approx 2\sqrt{\frac{2s}{\kappa(\mathbf{p})}}$$

clamped between a minimum and a maximum edge length. Flat regions then get large triangles and tight curves get small ones, which approaches the economy of decimation with the shape quality of remeshing.

#### Feature Preservation

Isotropic remeshing rounds sharp edges unless they are protected:

- Detect **crease edges** with a dihedral angle threshold (often 30 to 45 degrees, tuned per model).
- Mark crease edges and corner vertices as **constrained**: crease edges can be split but not flipped, vertices on creases slide only along the crease, and corner vertices stay fixed.
- Project onto the original surface, including its creases, so the remesh does not drift.

#### Voxel and Volumetric Remeshing

Voxel remeshing (Blender's Voxel Remesh, OpenVDB-based tools) rebuilds the surface from a distance field at voxel size $h$:

- It is the most robust option for badly broken input, because the output is manifold and free of self-intersections by construction.
- The surface is within roughly one voxel of the input, and features smaller than $h$ disappear.
- Sharp edges are rounded unless dual contouring is used.
- It does not preserve vertex ordering, UVs, or any attribute data.

#### Smoothing and Fairing

Remeshed or scanned surfaces often carry noise or stair-stepping:

- **Laplacian smoothing** moves each vertex toward the average of its neighbors. It reduces noise but shrinks the model and rounds features.
- **Taubin smoothing** alternates a shrinking step with factor $\lambda>0$ and an inflating step with factor $\mu<0$, with $\frac{1}{\lambda}+\frac{1}{\mu}\approx 0.1$ giving a low-pass filter that removes high-frequency noise with much less shrinkage. Typical values are $\lambda=0.5$ and $\mu=-0.53$.
- **Feature-preserving (bilateral) smoothing** weights neighbors by normal similarity, so edges survive.

#### Quad-Dominant Remeshing

Quad remeshers (Instant Meshes, QuadriFlow, Blender Quad Remesh) produce edge-flow-aligned quads for sculpting and animation. Printing does not benefit from quads. The slicer only needs a triangulated, valid surface, and quad meshes must be triangulated on export.

#### Remeshing Pitfalls

- **Detail loss**: global $L$ larger than a feature removes it. Choose $L$ from the smallest feature to preserve.
- **Shrinkage** from unprojected smoothing: always reproject or use Taubin.
- **Crease rounding** when features are not constrained.
- **Thin-region bridging**: projection or collapse can merge two nearby sheets.
- **Attribute loss**: colors, UVs, and material IDs (for multi-material 3MF) need explicit transfer.
- **New defects**: remeshing can introduce flipped triangles or small self-intersections where surfaces are close. Always re-validate.

### Integrated Pipeline

```mermaid
flowchart TD
    A["Input mesh: CAD export, scan, sculpt"] --> B["Diagnose: edge counts, orientation, volume, intersections"]
    B --> C["Weld, remove degenerate and duplicate faces"]
    C --> D["Fix topology: holes, non-manifold edges and vertices"]
    D --> E["Fix orientation per shell"]
    E --> F{"Self-intersections or severe damage?"}
    F -- "Mild" --> G["Boolean union or local fix"]
    F -- "Severe" --> H["Volumetric rebuild: winding number, SDF, Poisson"]
    F -- "None" --> I
    G --> I{"Triangle count and quality acceptable?"}
    H --> I
    I -- "Too many triangles" --> J["Decimate: quadric edge collapse with error bound"]
    I -- "Poor shape or uneven density" --> K["Remesh: isotropic or adaptive"]
    I -- "Acceptable" --> L
    J --> L["Re-validate: manifold, orientation, deviation, thin walls"]
    K --> L
    L --> M{"Pass?"}
    M -- "No" --> B
    M -- "Yes" --> N["Export 3MF or STL and test slice"]
```

### Practical Examples

**Example**

Cleanup and decimation with Open3D (method names are stable across recent releases, but verify against your installed version):

```python
import numpy as np
import open3d as o3d

mesh = o3d.io.read_triangle_mesh("scan.stl")

# 1. Weld and remove bad elements
mesh.remove_duplicated_vertices()
mesh.remove_duplicated_triangles()
mesh.remove_degenerate_triangles()
mesh.remove_non_manifold_edges()
mesh.remove_unreferenced_vertices()

# 2. Drop small floating shells (below 1 percent of the largest shell)
labels, counts, _ = mesh.cluster_connected_triangles()
labels, counts = np.asarray(labels), np.asarray(counts)
keep = counts >= 0.01 * counts.max()
mesh.remove_triangles_by_mask(~keep[labels])
mesh.remove_unreferenced_vertices()

# 3. Quadric edge-collapse decimation to roughly 10 percent
target = max(1000, len(mesh.triangles) // 10)
simp = mesh.simplify_quadric_decimation(target_number_of_triangles=target)
simp.remove_degenerate_triangles()
simp.remove_unreferenced_vertices()

# 4. Re-validate before export
print("edge-manifold:", simp.is_edge_manifold(allow_boundary_edges=False))
print("vertex-manifold:", simp.is_vertex_manifold())
print("watertight:", simp.is_watertight())
print("self-intersecting:", simp.is_self_intersecting())

simp.compute_triangle_normals()
o3d.io.write_triangle_mesh("scan_decimated.stl", simp)
```

Repair, isotropic remeshing, and decimation with PyMeshLab (filter names and parameters have changed between releases, so check `ms.print_filter_list()` for your version):

```python
import pymeshlab

ms = pymeshlab.MeshSet()
ms.load_new_mesh("part.stl")

# Repair
ms.meshing_merge_close_vertices(threshold=pymeshlab.PercentageValue(0.001))
ms.meshing_remove_duplicate_faces()
ms.meshing_remove_null_faces()
ms.meshing_repair_non_manifold_edges(method="Remove Faces")
ms.meshing_repair_non_manifold_vertices(vertdispratio=0)
ms.meshing_close_holes(maxholesize=30)
ms.meshing_re_orient_faces_coherentely()

# Remesh to a 0.5 mm target edge length, protecting creases above 30 degrees
ms.meshing_isotropic_explicit_remeshing(
    iterations=6,
    targetlen=pymeshlab.PureValue(0.5),
    featuredeg=30,
    adaptive=False,
)

# Decimate with safeguards
ms.meshing_decimation_quadric_edge_collapse(
    targetfacenum=100000,
    preservenormal=True,
    preserveboundary=True,
    preservetopology=True,
    qualitythr=0.5,
)

ms.save_current_mesh("part_processed.stl")
```

Fidelity and quality check with trimesh (requires the `rtree` package for proximity queries):

```python
import numpy as np
import trimesh

orig = trimesh.load("part.stl", force="mesh")
proc = trimesh.load("part_processed.stl", force="mesh")

# Volume change
dv = abs(proc.volume - orig.volume) / abs(orig.volume)

# One-sided deviation of the processed surface from the original (sampled)
pts, _ = trimesh.sample.sample_surface(proc, 20000)
_, d_fwd, _ = trimesh.proximity.closest_point(orig, pts)

# Reverse direction catches features the processed mesh lost
pts2, _ = trimesh.sample.sample_surface(orig, 20000)
_, d_rev, _ = trimesh.proximity.closest_point(proc, pts2)

# Triangle quality q = 4*sqrt(3)*A / (a^2 + b^2 + c^2)
tri = proc.triangles
e = np.stack([tri[:, 1] - tri[:, 0], tri[:, 2] - tri[:, 1], tri[:, 0] - tri[:, 2]], axis=1)
denom = (e ** 2).sum(axis=(1, 2))
q = np.where(denom > 0, 4 * np.sqrt(3) * proc.area_faces / denom, 0.0)

print(f"faces: {len(orig.faces)} -> {len(proc.faces)}")
print(f"volume change: {dv:.4%}")
print(f"deviation proc->orig: max {d_fwd.max():.4f}, mean {d_fwd.mean():.4f}")
print(f"deviation orig->proc: max {d_rev.max():.4f}, mean {d_rev.mean():.4f}")
print(f"quality: min {q.min():.3f}, mean {q.mean():.3f}")
print("watertight:", proc.is_watertight, "| winding consistent:", proc.is_winding_consistent)
```

**Output**

Illustrative report (values are representative, not from a real file):

```plaintext
faces: 1482334 -> 100000
volume change: 0.0412%
deviation proc->orig: max 0.0187, mean 0.0021
deviation orig->proc: max 0.0203, mean 0.0024
quality: min 0.412, mean 0.931
watertight: True | winding consistent: True
```

Interpretation:

- A 15:1 triangle reduction with a maximum deviation of about 0.02 mm is within typical FDM tolerance.
- Checking both directions matters, because the forward direction alone cannot detect features that the processed mesh no longer contains.
- A minimum quality near 0.4 is acceptable for slicing. Values close to 0 indicate slivers that can trouble later boolean or offset operations.
- Sampled distances underestimate the true maximum deviation. Denser sampling tightens the estimate.

Results depend on library version and mesh condition, so confirm any automated fix with a layer preview in the slicer.

### Verification Checklist

- The mesh is watertight and vertex-manifold, with consistent winding and positive signed volume per outer shell.
- Cavities are inward-facing shells and no intended cavity was filled.
- No self-intersections remain, or the slicer's union behavior has been confirmed.
- Volume change and maximum two-way surface deviation are within the process tolerance.
- The thinnest wall after processing still meets the minimum for the printer and material.
- Fit-critical features (bores, threads, mating faces) were measured, not assumed.
- Triangle quality has no extreme slivers, and edge lengths match the intended sizing.
- A test slice shows continuous walls and expected details at every inspected layer.

**Conclusion**

Repair, decimation, and remeshing form one pipeline with a clear order. Repair makes the surface valid, decimation or remeshing then adjusts its size and shape, and verification closes the loop, because each geometric operation can introduce defects of its own. Drive decimation and remeshing by a deviation tolerance derived from the printing process instead of an arbitrary triangle count. Prefer local, topology-aware fixes when the input is nearly valid, and fall back to volumetric rebuilds (winding number, signed distance field, Poisson) when it is badly broken, accepting the loss of fine detail.

**Related Topics**

- Mesh integrity: manifold geometry, normals, and self-intersections
- STL, OBJ, 3MF, and AMF structure, units, and metadata
- Wall thickness, minimum feature size, and thin-feature analysis
- Surface and solid offsetting, shelling, and hollowing
- Signed distance fields, marching cubes, and dual contouring
- Boolean operations on meshes and robust geometric predicates
- Scan-to-print workflows: photogrammetry, point cloud cleanup, and Poisson reconstruction
- Tessellation settings for CAD export (chord height and angular tolerance)
- Batch validation and automated repair pipelines for print farms