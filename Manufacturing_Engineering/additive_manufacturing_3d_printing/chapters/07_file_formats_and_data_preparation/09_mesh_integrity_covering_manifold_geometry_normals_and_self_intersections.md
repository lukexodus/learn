## Mesh Integrity Covering Manifold Geometry, Normals and Self Intersections


### Overview

A **triangle mesh** is a set of vertices and triangular faces approximating a solid's boundary surface. It is the dominant exchange representation in additive manufacturing (STL, OBJ, 3MF, AMF, PLY). A **slicer** is the software that cuts this surface with horizontal planes to produce toolpaths. Slicers need the mesh to describe an unambiguous inside and outside, so that every point in space is either material or void.

**Mesh integrity** is the set of topological and geometric properties that guarantee this. Three families of defects dominate in practice:

- **Manifold geometry**: whether the surface is locally a clean 2D sheet that closes on itself without gaps or forks.
- **Normals and orientation**: whether every face consistently declares which side is outside.
- **Self-intersections**: whether the surface passes through itself, creating regions whose inside/outside status is ambiguous.

Unlike CAD solids (B-rep), a mesh has no built-in guarantee of validity. Tessellation, boolean operations, scanning, sculpting and format conversion all introduce defects, so integrity must be verified before slicing.

**Key Points**

- A printable mesh is a **closed, orientable, 2-manifold** with consistent outward-facing winding and no self-intersections, ideally with no degenerate triangles.
- Integrity defects usually do not crash the slicer. They produce silent failures: missing walls, phantom infill, holes in top layers, inverted solids.
- Repair always risks changing geometry, so validate (volume, bounding box, deviation) after any automatic fix.

### Mesh Fundamentals

#### Elements and Connectivity

- **Vertex**: a point $\mathbf{v}=(x,y,z)$.
- **Edge**: a segment between two vertices.
- **Face**: here, a triangle defined by three vertex indices.
- **Shell**: a connected component of the surface. A part may have several shells (an outer surface plus internal cavity surfaces, or separate bodies).

STL stores each triangle independently with three explicit coordinate triples (no shared indices). Connectivity must therefore be **reconstructed by welding** vertices that coincide within a tolerance. Formats such as OBJ, PLY and 3MF use indexed vertices, which makes topology explicit.

STL facts:

- Binary STL layout: an 80-byte header, a 4-byte unsigned triangle count, then 50 bytes per triangle (12 floats for normal plus three vertices as float32, and a 2-byte attribute).
- float32 gives about 7 significant decimal digits, so a 200 mm part resolves about $10^{-5}$ mm. Welding tolerances much tighter than this are meaningless.
- The original STL specification includes the **vertex-to-vertex rule**: every triangle must share two vertices with each adjacent triangle, which forbids T-junctions.

#### Euler Characteristic

For a closed, orientable surface of genus $g$ (the number of "handles" or through-holes), the Euler characteristic is:

$$\chi = V - E + F = 2 - 2g$$

For a closed triangle mesh, each face has 3 edges and each edge borders exactly 2 faces, so $3F = 2E$. Substituting gives:

$$F = 2V - 4 + 4g, \qquad E = 3V - 6 + 6g$$

A sphere-like part ($g=0$) with $V=1000$ vertices must therefore have exactly $F=1996$ faces and $E=2994$ edges. A mismatch between these counts and the observed topology is a quick sanity check, because a hole or a non-manifold fin breaks the relationship.

### Manifold Geometry

#### Definition

A mesh surface is a **2-manifold** (without boundary, i.e. closed) when:

1. **Edge condition**: every edge is shared by exactly two faces.
2. **Vertex condition**: the faces around every vertex form a single connected fan (one topological disk). The faces can be ordered cyclically so that each consecutive pair shares an edge.
3. No face is degenerate and no two faces are duplicates.

**Watertight** usually means condition 1 holds (no boundary edges). A mesh can be watertight yet non-manifold, for example two cubes touching at one corner, where all edges have two faces but the shared vertex has two disjoint fans.

#### Defect Catalog

| Defect | Topological signature | Typical origin | Effect on slicing |
| --- | --- | --- | --- |
| **Hole / boundary edge** | Edge with 1 face | Missing triangles, bad export, scan gaps | Open contours in a layer; walls or infill leak; layers may be skipped |
| **Non-manifold edge** | Edge with 3+ faces | Boolean leftovers, merged bodies, internal walls | Ambiguous inside/outside; contour chaining fails or picks wrong branch |
| **Non-manifold vertex (bowtie)** | Vertex whose faces form 2+ separate fans | Parts touching at a point, bad decimation | Contour crosses itself at a point; unpredictable wall paths |
| **T-junction / crack** | Vertex lies on another triangle's edge but is not connected | Adaptive tessellation, independent patch meshing | Edge appears to have 1 face on each side; hairline hole |
| **Duplicate faces** | Two faces with identical vertex sets | Concatenated meshes, double export | Edge with 4 faces; counted twice in parity tests |
| **Degenerate faces** | Zero area (collinear or coincident vertices) | Welding, decimation, CAD export noise | Undefined normal; unstable edge adjacency |
| **Internal faces** | Faces enclosed inside the solid | Unioned primitives never booleaned | Phantom walls inside the part |
| **Isolated vertices / loose edges** | Unreferenced geometry | Editing leftovers | Usually harmless, but inflates counts and can confuse repair |
| **Multiple unwelded vertices** | Coincident but unconnected vertices | Raw STL, per-patch export | Whole mesh appears full of holes until welded |

#### Example Cases

- Two triangles sharing an edge: manifold edge.
- Three triangles sharing an edge (a "fin"): non-manifold edge.
- A triangle with an edge lacking a neighbor: boundary edge.
- Two triangle fans meeting at one vertex: non-manifold (bowtie) vertex.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 300" width="880" height="300" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="880" height="300" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#222222">Edge and Vertex Manifold Classes (svg_diagram)</text>

<polygon points="100,110 100,210 30,170" fill="#bfdcf5" stroke="#333333" stroke-width="1.5" />
<polygon points="100,110 100,210 180,150" fill="#c6efc6" stroke="#333333" stroke-width="1.5" />
<line x1="100" y1="110" x2="100" y2="210" stroke="#1a4d8f" stroke-width="4" />
<text x="105" y="255" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Manifold edge</text>
<text x="105" y="273" text-anchor="middle" font-size="12" fill="#444444">shared by exactly 2 faces</text>

<polygon points="320,110 320,210 250,170" fill="#bfdcf5" stroke="#333333" stroke-width="1.5" />
<polygon points="320,110 320,210 395,160" fill="#c6efc6" stroke="#333333" stroke-width="1.5" />
<polygon points="320,110 320,210 385,75" fill="#f9d29c" stroke="#333333" stroke-width="1.5" />
<line x1="320" y1="110" x2="320" y2="210" stroke="#cc0000" stroke-width="4" />
<text x="322" y="255" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Non-manifold edge</text>
<text x="322" y="273" text-anchor="middle" font-size="12" fill="#444444">shared by 3 or more faces</text>

<polygon points="540,110 540,210 475,165" fill="#bfdcf5" stroke="#333333" stroke-width="1.5" />
<polygon points="540,110 540,210 610,160" fill="#c6efc6" stroke="#333333" stroke-width="1.5" />
<line x1="540" y1="210" x2="610" y2="160" stroke="#cc0000" stroke-width="4" stroke-dasharray="7,4" />
<text x="542" y="255" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Boundary edge</text>
<text x="542" y="273" text-anchor="middle" font-size="12" fill="#444444">only 1 face (crack or hole)</text>

<polygon points="760,160 700,110 700,210" fill="#bfdcf5" stroke="#333333" stroke-width="1.5" />
<polygon points="760,160 820,110 820,210" fill="#c6efc6" stroke="#333333" stroke-width="1.5" />
<circle cx="760" cy="160" r="6" fill="#cc0000" />
<text x="760" y="255" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Non-manifold vertex</text>
<text x="760" y="273" text-anchor="middle" font-size="12" fill="#444444">two separate fans meet at a point</text>
</svg>

#### Detection by Edge Counting

Hash every undirected edge as a sorted vertex-index pair and count occurrences after welding:

- count = 1 → boundary edge (hole)
- count = 2 → manifold
- count ≥ 3 → non-manifold edge

Vertex manifoldness requires walking the fan around each vertex. If the incident faces form more than one connected group (connected through shared edges incident to the vertex), the vertex is non-manifold.

**Welding tolerance matters.** Too small and cracks remain. Too large and distinct thin features collapse together, creating new non-manifold geometry. A common starting point is a fraction of the shortest intended edge, or $\approx 10^{-6}\times$ the bounding-box diagonal. [Inference] This is a rule of thumb, so tune it against the model's smallest real feature.

### Normals and Orientation

#### Face Normals and Winding

For a triangle with vertices $\mathbf{v}_0, \mathbf{v}_1, \mathbf{v}_2$, the geometric normal follows from the right-hand rule:

$$\mathbf{n} = \frac{(\mathbf{v}_1-\mathbf{v}_0)\times(\mathbf{v}_2-\mathbf{v}_0)}{\left\lVert(\mathbf{v}_1-\mathbf{v}_0)\times(\mathbf{v}_2-\mathbf{v}_0)\right\rVert}$$

**Winding order** is the vertex ordering of each triangle. By convention, vertices are listed **counter-clockwise (CCW) when viewed from outside** the solid, so the right-hand-rule normal points outward. The 3MF core specification requires this convention for printable objects, and the STL specification requires the stored normal to agree with it.

Practical points about the normal stored in an STL file:

- Many exporters write a zero or arbitrary vector. Most slicers ignore it and recompute from winding, but some tools trust it. Disagreement between stored normal and winding is itself an integrity warning.
- **Vertex normals** (used for smooth shading) are irrelevant to printing. Only face orientation matters.
- A zero-area triangle has an undefined normal (the cross product is the zero vector), which is why degenerate faces break orientation logic.

#### Orientation Consistency

Two adjacent faces are **consistently oriented** when they traverse their shared edge in **opposite directions**. If face 1 uses $B\rightarrow C$, face 2 must use $C\rightarrow B$. When both use the same direction, one of them is flipped.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="880" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="880" height="330" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#222222">Winding Consistency Across a Shared Edge (svg_diagram)</text>


<text x="220" y="58" text-anchor="middle" font-size="14" font-weight="bold" fill="`#1e7a1e`">Consistent (shared edge traversed in opposite directions)</text>

<polygon points="80,260 200,260 140,120" fill="`#bfdcf5`" stroke="`#333333`" stroke-width="1.5" />

<polygon points="200,260 270,130 140,120" fill="`#c6efc6`" stroke="`#333333`" stroke-width="1.5" />


<line x1="95" y1="252" x2="185" y2="252" stroke="#1a4d8f" stroke-width="2.5" marker-end="url(#arrBlue)" />
<line x1="190" y1="244" x2="152" y2="150" stroke="#1a4d8f" stroke-width="2.5" marker-end="url(#arrBlue)" />
<line x1="136" y1="140" x2="96" y2="236" stroke="#1a4d8f" stroke-width="2.5" marker-end="url(#arrBlue)" />

<line x1="212" y1="244" x2="260" y2="146" stroke="#1e7a1e" stroke-width="2.5" marker-end="url(#arrGreen)" />
<line x1="256" y1="130" x2="156" y2="124" stroke="#1e7a1e" stroke-width="2.5" marker-end="url(#arrGreen)" />
<line x1="150" y1="134" x2="198" y2="238" stroke="#1e7a1e" stroke-width="2.5" marker-end="url(#arrGreen)" />
<text x="70" y="280" font-size="13" fill="#222222">A</text>
<text x="203" y="280" font-size="13" fill="#222222">B</text>
<text x="135" y="112" font-size="13" fill="#222222">C</text>
<text x="275" y="128" font-size="13" fill="#222222">D</text>
<text x="220" y="305" text-anchor="middle" font-size="12" fill="#444444">T1 = (A,B,C) uses B→C; T2 = (B,D,C) uses C→B</text>


<text x="660" y="58" text-anchor="middle" font-size="14" font-weight="bold" fill="`#cc0000`">Inconsistent (both faces use B→C, one is flipped)</text>

<polygon points="520,260 640,260 580,120" fill="`#bfdcf5`" stroke="`#333333`" stroke-width="1.5" />

<polygon points="640,260 710,130 580,120" fill="`#f5c6c6`" stroke="`#333333`" stroke-width="1.5" />

<line x1="535" y1="252" x2="625" y2="252" stroke="`#1a4d8f`" stroke-width="2.5" marker-end="url(#arrBlue)" />

<line x1="630" y1="244" x2="592" y2="150" stroke="`#1a4d8f`" stroke-width="2.5" marker-end="url(#arrBlue)" />

<line x1="576" y1="140" x2="536" y2="236" stroke="`#1a4d8f`" stroke-width="2.5" marker-end="url(#arrBlue)" />


<line x1="652" y1="244" x2="604" y2="146" stroke="#cc0000" stroke-width="2.5" marker-end="url(#arrRed)" />
<line x1="590" y1="124" x2="696" y2="128" stroke="#cc0000" stroke-width="2.5" marker-end="url(#arrRed)" />
<line x1="704" y1="142" x2="660" y2="238" stroke="#cc0000" stroke-width="2.5" marker-end="url(#arrRed)" />
<text x="510" y="280" font-size="13" fill="#222222">A</text>
<text x="643" y="280" font-size="13" fill="#222222">B</text>
<text x="575" y="112" font-size="13" fill="#222222">C</text>
<text x="715" y="128" font-size="13" fill="#222222">D</text>
<text x="660" y="305" text-anchor="middle" font-size="12" fill="#444444">T1 = (A,B,C) uses B→C; T2 = (B,C,D) also uses B→C</text>
</svg>

Orientation defects come in two flavors:

- **Locally flipped faces**: a few triangles reversed, usually after a boolean operation or mirroring of part of a model. The surface is internally inconsistent.
- **Globally inverted mesh**: every face reversed, so the mesh is consistent but describes the inside-out solid. A mirrored model (negative scale on one axis) commonly causes this, because a reflection reverses handedness.

#### Signed Volume Test

The divergence theorem gives the enclosed volume as a sum over faces of signed tetrahedra formed with the origin:

$$V = \frac{1}{6}\sum_{i=1}^{F} \mathbf{v}_{i,0}\cdot\left(\mathbf{v}_{i,1}\times\mathbf{v}_{i,2}\right)$$

For a closed, consistently oriented mesh with outward normals, $V>0$. A **negative volume** indicates a globally inverted mesh. A volume that is implausibly small compared to the bounding box often indicates a mixture of flipped and unflipped faces whose contributions cancel.

#### Orientation Propagation Algorithm

A standard repair is **breadth-first propagation** over face adjacency:

1. Pick a seed face in each connected component.
2. Visit each neighbor across a shared edge. If it traverses the edge in the same direction as the current face, flip the neighbor.
3. Continue until the component is consistent, which takes $O(F)$ time.
4. Decide the global sign per component using signed volume. If $V<0$, flip the whole component.

This works only on manifold edges. At non-manifold edges the choice of neighbor is ambiguous. **Non-orientable surfaces** (Möbius strip, Klein bottle topology) cannot be consistently oriented at all, and propagation will eventually contradict itself.

#### Nested Shells

When a mesh has several shells, orientation encodes meaning:

- An inner shell with **inward-facing** normals defines a **cavity** (void inside the part).
- An inner shell with **outward-facing** normals defines an **embedded solid** that overlaps the outer body.

Flipping every shell outward, a common "fix everything" automatic step, can therefore silently fill intended internal voids.

### Self-Intersections

#### Types

- **Face-face intersection**: triangles from different regions of the surface cross each other. Typical sources are sculpting, displacement, offsetting and unmerged assemblies.
- **Overlapping shells**: separate closed bodies that interpenetrate (for example, a boss modeled as a separate body pushed into a plate).
- **Coplanar overlapping faces**: faces lying in the same plane with overlapping area (z-fighting geometry).
- **Touching shells**: shells sharing a face or edge region without overlapping volume, which leads to ambiguous merging.
- **Self-intersecting offset or thickened surfaces**: wall-thickening of concave regions with a radius smaller than the thickness.

#### Why They Break Slicing

Slicing intersects the mesh with a plane at height $z$, producing line segments that are chained into closed polygon loops. A polygon fill rule then decides what is solid:

- **Non-zero winding rule**: a point is inside if the winding number of the loops around it is non-zero. Same-orientation overlaps merge naturally into a union.
- **Even-odd rule**: a point is inside if a ray from it crosses an odd number of loop segments. Overlap regions flip to "outside" and become holes.

When overlapping shells have opposite orientation, or a surface crosses itself, the winding number can be zero in regions that should be solid, and unintended voids appear. Which rule a given slicer applies, and how it unions overlapping volumes, varies by slicer and version. [Unverified] Verify with a test print or layer preview rather than assuming.

#### Detection

The core primitive is the **triangle-triangle intersection test**. A common formulation (Möller, 1997) computes the signed distances of one triangle's vertices to the other's plane:

$$d_i = \mathbf{n}_2\cdot\mathbf{v}_i + c_2, \quad i=0,1,2$$

If all $d_i$ have the same strict sign, there is no intersection. Otherwise, each triangle's intersection with the plane-plane line is an interval, and the triangles intersect if the intervals overlap.

Testing all pairs costs $O(F^2)$. Practical tools use a **bounding volume hierarchy (BVH)** over axis-aligned boxes to reduce the cost to roughly $O(F\log F + k)$, where $k$ is the number of candidate pairs. Triangles adjacent through shared vertices or edges are excluded from the test, because they trivially touch.

Floating-point robustness is a real concern. Near-coplanar or nearly touching triangles can be classified inconsistently, so robust libraries use exact or adaptive-precision predicates.

#### Resolution Strategies

| Strategy | How it works | Strengths | Risks |
| --- | --- | --- | --- |
| **Boolean union of shells** | Compute the exact union (CGAL corefinement, Manifold library, Blender Exact solver, CAD kernels) | Preserves geometry, removes internal faces | Requires near-manifold input; can fail on severely broken meshes |
| **Winding-number inside test** | Evaluate the generalized winding number, then extract the outer surface | Tolerant of holes and flipped faces | Needs a good extraction step; can be slow |
| **Voxel or volumetric remeshing** | Voxelize to a signed distance field and re-extract (marching cubes or dual contouring) | Always yields a manifold, intersection-free result | Loses sharp features and fine detail; voxel size sets the error |
| **Slicer-side union option** | Slicer unions overlapping volumes at slice time | Quick, nondestructive to the file | Does not fix the file itself; limited to what the slicer supports |
| **Manual remodel** | Fix the cause in CAD (merge bodies, remove coincident faces) | Cleanest result | Requires source model access |

The **generalized winding number** at a point $p$ sums the solid angle $\Omega_f(p)$ subtended by each triangle, normalized by $4\pi$:

$$w(p) = \sum_{f} \frac{\Omega_f(p)}{4\pi}$$

It is $\approx 1$ for points inside a consistently oriented closed mesh, $\approx 0$ outside, and it varies smoothly for imperfect meshes. That smoothness is why it is a robust inside/outside criterion for repair.

### Diagnosis and Repair Workflow

```mermaid
flowchart TD
    A[Load mesh] --> B[Weld vertices within tolerance]
    B --> C[Remove degenerate and duplicate faces]
    C --> D{Boundary edges present?}
    D -- Yes --> E[Fill holes or stitch cracks]
    D -- No --> F{Non-manifold edges or vertices?}
    E --> F
    F -- Yes --> G[Split or duplicate vertices, remove fins]
    F -- No --> H[Propagate consistent winding]
    G --> H
    H --> I{Signed volume negative?}
    I -- Yes --> J[Flip component normals]
    I -- No --> K{Self-intersections?}
    J --> K
    K -- Yes --> L[Boolean union or volumetric remesh]
    K -- No --> M[Validate: volume, bounding box, deviation]
    L --> M
    M --> N[Export STL or 3MF and re-check in slicer]
```

#### Recommended Order

1. **Weld** before anything else. Most "holes" in raw STLs are simply unwelded vertices.
2. **Remove degenerate and duplicate faces** so adjacency and normals are well defined.
3. **Fix topology** (holes, non-manifold edges and vertices) before orientation, because propagation requires manifold edges.
4. **Fix orientation** (propagate consistency, then set the global sign by signed volume).
5. **Resolve self-intersections** last, since earlier steps can change which triangles intersect.
6. **Validate** against the original (volume change, bounding box, maximum surface deviation) and re-open in the slicer.

#### Tools

| Tool | Typical use |
| --- | --- |
| Blender 3D-Print Toolbox add-on | Checks for non-manifold geometry, intersections, thin walls, overhangs; basic fixes |
| MeshLab / PyMeshLab | Filters for welding, hole filling, selection by non-manifold or self-intersecting faces |
| Meshmixer (Inspector) | Interactive hole closing and shell cleanup |
| Autodesk Netfabb, Materialise Magics | Professional diagnosis and automated repair |
| Slicer auto-repair (e.g., Cura mesh-fix settings, PrusaSlicer load-time repair) | Quick fixes at load time; behavior differs by version |
| Python: trimesh, Open3D, libigl, CGAL bindings | Scriptable batch validation and repair pipelines |

### Practical Examples

**Example**

A scriptable validator that reports edge manifoldness, winding consistency and signed volume using `trimesh` and `numpy`:

```python
import numpy as np
import trimesh

def integrity_report(path, weld=True):
    mesh = trimesh.load(path, force="mesh", process=False)
    if weld:
        mesh.merge_vertices()  # reconstruct connectivity for raw STL

    # Remove degenerate and duplicate faces
    mesh.update_faces(mesh.nondegenerate_faces())
    mesh.update_faces(mesh.unique_faces())
    mesh.remove_unreferenced_vertices()

    # Edge manifoldness: count faces per undirected edge
    edges = mesh.edges_sorted
    _, counts = np.unique(edges, axis=0, return_counts=True)
    boundary = int((counts == 1).sum())
    nonmanifold = int((counts > 2).sum())

    # Orientation: a directed edge used by 2+ faces means inconsistent winding
    _, dcounts = np.unique(mesh.edges, axis=0, return_counts=True)
    inconsistent_dir_edges = int((dcounts > 1).sum())

    # Signed volume via the divergence theorem
    t = mesh.triangles
    signed_volume = np.einsum("ij,ij->i", t[:, 0], np.cross(t[:, 1], t[:, 2])).sum() / 6.0

    return {
        "vertices": len(mesh.vertices),
        "faces": len(mesh.faces),
        "boundary_edges": boundary,
        "nonmanifold_edges": nonmanifold,
        "inconsistent_directed_edges": inconsistent_dir_edges,
        "signed_volume": float(signed_volume),
        "shells": len(mesh.split(only_watertight=False)),
        "is_watertight": bool(mesh.is_watertight),
        "is_winding_consistent": bool(mesh.is_winding_consistent),
    }

print(integrity_report("part.stl"))
```

A basic repair pass using the same library:

```python
import trimesh

mesh = trimesh.load("part.stl", force="mesh", process=False)
mesh.merge_vertices()
mesh.update_faces(mesh.nondegenerate_faces())
mesh.update_faces(mesh.unique_faces())
mesh.remove_unreferenced_vertices()

trimesh.repair.fix_winding(mesh)     # propagate consistent orientation
trimesh.repair.fix_inversion(mesh)   # flip if signed volume is negative
trimesh.repair.fill_holes(mesh)      # fills simple holes only

print(mesh.is_watertight, mesh.is_winding_consistent, mesh.volume)
mesh.export("part_repaired.stl")
```

Self-intersection detection with PyMeshLab (filter names have changed between releases, so check your installed version's filter list):

```python
import pymeshlab

ms = pymeshlab.MeshSet()
ms.load_new_mesh("part.stl")
ms.apply_filter("compute_selection_by_self_intersections_per_face")
print("self-intersecting faces:", ms.current_mesh().selected_face_number())
```

**Output**

Illustrative report for a defective model (values are representative, not from a real file):

```plaintext
{'vertices': 48212, 'faces': 96418, 'boundary_edges': 36,
 'nonmanifold_edges': 4, 'inconsistent_directed_edges': 212,
 'signed_volume': -18342.7, 'shells': 3,
 'is_watertight': False, 'is_winding_consistent': False}
self-intersecting faces: 128
```

Interpretation:

- `boundary_edges: 36` points to a few open holes or cracks.
- `nonmanifold_edges: 4` points to fins or internal walls.
- `inconsistent_directed_edges: 212` indicates locally flipped faces.
- `signed_volume < 0` indicates the mesh is, on balance, inside-out.
- `shells: 3` means some bodies are separate and may overlap (check which are cavities versus embedded bodies).
- `128` self-intersecting faces mean a union or remesh is needed after topology and orientation are fixed.

The scripts above mirror standard library behavior, but exact results (especially hole filling and winding fixes on badly broken meshes) can vary with library version and mesh quality.

### Prevention at the Source

- **Model as solids, not surfaces.** Sheet bodies and zero-thickness faces are the most frequent origin of non-manifold output. Thicken them in CAD.
- **Merge bodies** (boolean union) before export instead of leaving overlapping bodies.
- **Avoid coincident faces** between bodies; offset or merge them.
- **Choose sensible export tessellation.** Chord-height (deviation) tolerances of roughly 0.01 to 0.05 mm and angular tolerances of about 5 to 10 degrees are common starting points for desktop printing, though suitable values depend on part size and required fidelity.
- **Prefer 3MF over STL** where supported. It uses indexed vertices, carries units, and its core specification explicitly requires manifold, outward-oriented model objects.
- **Beware mirroring and negative scale**, which invert winding. Re-check orientation after such operations.
- **Keep float32 in mind** for large or off-origin parts. Large coordinate offsets reduce effective precision, so center the part near the origin before export.

### Verification Checklist

- All edges have exactly two faces (watertight).
- All vertices have a single face fan (vertex-manifold).
- Winding is consistent and signed volume is positive (outward normals).
- No degenerate, duplicate or internal faces.
- No face-face intersections within or between shells (or they are intentionally unioned by the slicer).
- Cavities are inward-facing shells, and embedded bodies are intentionally merged.
- Volume, bounding box and surface deviation are within tolerance of the original after repair.
- The slicer preview shows continuous walls and no unexpected holes at every layer.

**Conclusion**

Mesh integrity is about giving the slicer an unambiguous definition of "inside." Manifold topology makes the surface a well-behaved sheet, consistent outward normals say which side is material, and the absence of self-intersections prevents contradictory inside/outside regions. Diagnose with edge counts, orientation checks, signed volume and intersection tests, repair in the order weld, topology, orientation, intersections, and always validate the result against the original geometry.

**Related Topics**

- STL, OBJ, 3MF and AMF format structure and units
- Mesh decimation, remeshing and tessellation tolerance selection
- Wall thickness, minimum feature size and thin-feature analysis
- Slicer fill rules, shell union and layer contour generation
- Signed distance fields and voxel-based repair
- Boolean operations on meshes (CGAL, Manifold) and robust geometric predicates
- Batch validation pipelines for production print farms