## Homogeneous Coordinates


### Overview

Homogeneous coordinates represent points and directions in $n$-dimensional space using $n+1$ coordinates. They are the standard device in robotics, computer vision, and graphics for expressing rigid-body transforms, projections, and camera models as **matrix multiplications**. In ordinary Cartesian coordinates, a rotation is a matrix multiplication but a translation is an addition, so composing motions requires mixing operations. Homogeneous coordinates unify both into a single linear map, so a chain of transforms becomes a product of matrices.

A Cartesian point $\mathbf{p}=(x,y,z)^\top\in\mathbb{R}^3$ is embedded in the projective space $\mathbb{P}^3$ as

$$\tilde{\mathbf{p}} = \begin{bmatrix} x\\ y\\ z\\ 1\end{bmatrix}$$

More generally, any nonzero vector $\tilde{\mathbf{p}}=(X,Y,Z,W)^\top$ represents the same point as $\lambda\tilde{\mathbf{p}}$ for any $\lambda\neq0$ (equality up to scale, written $\tilde{\mathbf{p}}\simeq\lambda\tilde{\mathbf{p}}$). When $W\neq0$ the Cartesian point is recovered by dehomogenization:

$$(x,y,z) = \left(\frac{X}{W},\frac{Y}{W},\frac{Z}{W}\right)$$

When $W=0$, the vector represents a **point at infinity**, that is, a pure direction with no position.

**Key Points**

- Homogeneous coordinates add one extra coordinate and identify vectors that differ by a nonzero scale.
- With $W=1$ they represent finite points; with $W=0$ they represent directions (points at infinity).
- Rigid transforms in $SE(3)$ become $4\times4$ matrices; composition is matrix multiplication.
- Projective transforms (camera projection, homographies) are linear in homogeneous coordinates but nonlinear in Cartesian coordinates.
- Lines, planes, and conics have compact homogeneous representations, and incidence tests reduce to dot and cross products.
- Numerical care is needed near $W\approx0$ and when scaling coordinates for estimation.

---

### Motivation: Why Add a Coordinate

| Operation | Cartesian form | Homogeneous form |
| --- | --- | --- |
| Rotation | $\mathbf{p}'=R\mathbf{p}$ | $\tilde{\mathbf{p}}'=\begin{bmatrix}R&\mathbf{0}\\\mathbf{0}^\top&1\end{bmatrix}\tilde{\mathbf{p}}$ |
| Translation | $\mathbf{p}'=\mathbf{p}+\mathbf{t}$ | $\tilde{\mathbf{p}}'=\begin{bmatrix}I&\mathbf{t}\\\mathbf{0}^\top&1\end{bmatrix}\tilde{\mathbf{p}}$ |
| Rigid transform | $\mathbf{p}'=R\mathbf{p}+\mathbf{t}$ | $\tilde{\mathbf{p}}'=T\tilde{\mathbf{p}}$, $T=\begin{bmatrix}R&\mathbf{t}\\\mathbf{0}^\top&1\end{bmatrix}$ |
| Chained transforms | Nested expressions | $T_{AC}=T_{AB}T_{BC}$ |
| Perspective projection | Division by depth | Linear map followed by one dehomogenization |

The translation is expressed through the fourth column because

$$\begin{bmatrix}R&\mathbf{t}\\\mathbf{0}^\top&1\end{bmatrix}\begin{bmatrix}\mathbf{p}\\1\end{bmatrix}=\begin{bmatrix}R\mathbf{p}+\mathbf{t}\\1\end{bmatrix}$$



---

### Points, Vectors, and Points at Infinity

| Entity | Homogeneous form | Effect of $T$ |
| --- | --- | --- |
| Point | $(\mathbf{p},1)$ | Rotated and translated: $(R\mathbf{p}+\mathbf{t},1)$ |
| Free vector / direction | $(\mathbf{v},0)$ | Rotated only: $(R\mathbf{v},0)$ |
| Point at infinity | $(\mathbf{d},0)$ | Same as a direction; parallel lines meet here |

The fourth component therefore encodes the distinction between positions and displacements:

- point − point = vector: $(\mathbf{p}_1,1)-(\mathbf{p}_2,1)=(\mathbf{p}_1-\mathbf{p}_2,0)$
- point + vector = point: $(\mathbf{p},1)+(\mathbf{v},0)=(\mathbf{p}+\mathbf{v},1)$
- point + point has no geometric meaning unless used as a weighted combination with weights summing to 1 (an affine combination).

**Affine combination:** for weights $\sum_i w_i=1$, the homogeneous sum $\sum_i w_i(\mathbf{p}_i,1)=(\sum_i w_i\mathbf{p}_i,1)$ is a valid point, which is why centroids and interpolations work in homogeneous form.

---

### Transformation Hierarchy

Homogeneous matrices form a hierarchy of geometric transformation groups, each preserving progressively fewer properties.

| Transformation | Matrix structure ($3\times3$ block $A$, 2D example uses $3\times3$ total) | DOF (2D / 3D) | Preserves |
| --- | --- | --- | --- |
| Rigid (Euclidean, $SE(n)$) | $\begin{bmatrix}R&\mathbf{t}\\\mathbf{0}^\top&1\end{bmatrix}$, $R\in SO(n)$ | 3 / 6 | Lengths, angles, handedness |
| Similarity | $\begin{bmatrix}sR&\mathbf{t}\\\mathbf{0}^\top&1\end{bmatrix}$ | 4 / 7 | Angles, length ratios |
| Affine | $\begin{bmatrix}A&\mathbf{t}\\\mathbf{0}^\top&1\end{bmatrix}$, $A$ invertible | 6 / 12 | Parallelism, ratios along lines |
| Projective (homography) | $\begin{bmatrix}A&\mathbf{t}\\\mathbf{v}^\top&v_0\end{bmatrix}$ | 8 / 15 | Collinearity, cross-ratio |

A projective matrix is defined only up to scale, which is why an $n$-dimensional projective transform has $(n+1)^2-1$ degrees of freedom.

**Inverse of a rigid transform** (exploits orthogonality, avoiding a general $4\times4$ inversion):

$$T^{-1}=\begin{bmatrix}R^\top&-R^\top\mathbf{t}\\\mathbf{0}^\top&1\end{bmatrix}$$

**Composition and non-commutativity:** in general $T_1T_2\neq T_2T_1$. Reading $T_{AB}T_{BC}$ right-to-left applies $T_{BC}$ first, converting coordinates from frame $C$ to $B$, then $T_{AB}$ from $B$ to $A$.

---

### Lines and Planes

#### 2D Lines

A line $ax+by+c=0$ is represented by $\tilde{\mathbf{l}}=(a,b,c)^\top$. A point $\tilde{\mathbf{p}}=(x,y,1)^\top$ lies on the line iff

$$\tilde{\mathbf{l}}^\top\tilde{\mathbf{p}}=0$$

Duality gives two elegant constructions with the cross product:

$$\tilde{\mathbf{l}}=\tilde{\mathbf{p}}_1\times\tilde{\mathbf{p}}_2 \quad(\text{line through two points}), \qquad \tilde{\mathbf{p}}=\tilde{\mathbf{l}}_1\times\tilde{\mathbf{l}}_2 \quad(\text{intersection of two lines})$$

If the two lines are parallel, the cross product yields a point with $W=0$, the point at infinity along their common direction. No special case is needed.

**Transforming lines:** if points transform as $\tilde{\mathbf{p}}'=H\tilde{\mathbf{p}}$, lines transform by the inverse transpose:

$$\tilde{\mathbf{l}}'=H^{-\top}\tilde{\mathbf{l}}$$

which preserves incidence, since $\tilde{\mathbf{l}}'^\top\tilde{\mathbf{p}}'=\tilde{\mathbf{l}}^\top H^{-1}H\tilde{\mathbf{p}}=0$.

#### 3D Planes

A plane $ax+by+cz+d=0$ is $\boldsymbol{\pi}=(\mathbf{n},d)^\top$ with unit normal $\mathbf{n}$ when normalized. Incidence: $\boldsymbol{\pi}^\top\tilde{\mathbf{p}}=0$. Under $\tilde{\mathbf{p}}'=T\tilde{\mathbf{p}}$, planes transform as $\boldsymbol{\pi}'=T^{-\top}\boldsymbol{\pi}$. The signed distance from a point to a normalized plane is $\boldsymbol{\pi}^\top\tilde{\mathbf{p}}$.

The plane through three non-collinear points is the null vector of the $3\times4$ matrix stacking the points.

#### 3D Lines

3D lines have four degrees of freedom and are commonly represented by Plücker coordinates $(\mathbf{d},\mathbf{m})$ with direction $\mathbf{d}$ and moment $\mathbf{m}=\mathbf{p}\times\mathbf{d}$ (for any point $\mathbf{p}$ on the line), subject to the constraint $\mathbf{d}\cdot\mathbf{m}=0$. Rigid transforms act as $\mathbf{d}'=R\mathbf{d}$, $\mathbf{m}'=R\mathbf{m}+\mathbf{t}\times R\mathbf{d}$.

---

### Perspective Projection

The pinhole camera model is linear in homogeneous coordinates. A world point $\tilde{\mathbf{X}}_w=(X,Y,Z,1)^\top$ maps to the image through extrinsics $[R|\mathbf{t}]$ (world to camera) and intrinsics $K$:

$$s\begin{bmatrix}u\\v\\1\end{bmatrix}=K\,[R\,|\,\mathbf{t}]\begin{bmatrix}X\\Y\\Z\\1\end{bmatrix}=P\tilde{\mathbf{X}}_w, \qquad K=\begin{bmatrix}f_x&\gamma&c_x\\0&f_y&c_y\\0&0&1\end{bmatrix}$$

The scale $s$ equals the depth $Z_c$ in the camera frame. The pixel coordinates result from dividing the first two components by the third. The projection matrix $P$ is $3\times4$ with 11 degrees of freedom (12 entries minus overall scale).

The camera center $\tilde{\mathbf{C}}$ is the null vector of $P$: $P\tilde{\mathbf{C}}=\mathbf{0}$, and equals $-R^\top\mathbf{t}$ in Cartesian form.

**Back-projection:** a pixel $(u,v)$ defines a ray in the camera frame with direction $K^{-1}(u,v,1)^\top$. The depth is not recoverable from a single image; the ray is a point at infinity along that direction plus the camera center.

#### Homographies

A plane-to-image (or image-to-image) mapping between planes is a $3\times3$ homography:

$$\tilde{\mathbf{x}}'\simeq H\tilde{\mathbf{x}}$$

For a world plane $Z=0$ viewed by a camera, $H=K[\mathbf{r}_1\ \mathbf{r}_2\ \mathbf{t}]$ where $\mathbf{r}_1,\mathbf{r}_2$ are the first two columns of $R$. A homography has 8 degrees of freedom, estimated from at least four point correspondences (no three collinear) via the Direct Linear Transform. Homographies underlie planar calibration targets, image stitching for pure rotation, ground-plane mapping, and inverse perspective mapping in mobile robots.

**Pure-rotation homography:** for a camera rotating about its center, corresponding pixels are related by $H=K_2R_{21}K_1^{-1}$ independent of scene depth.

---

### Vanishing Points and Points at Infinity

Parallel lines in 3D map to lines that intersect at a **vanishing point** in the image. A 3D direction $\mathbf{d}$ has the vanishing point

$$\tilde{\mathbf{v}}\simeq K R\,\mathbf{d}$$

(for camera-frame rotation $R$). Orthogonal direction pairs satisfy $\tilde{\mathbf{v}}_1^\top\omega\,\tilde{\mathbf{v}}_2=0$ with $\omega=K^{-\top}K^{-1}$ (the image of the absolute conic), a constraint used in self-calibration and in estimating camera orientation from man-made scenes.

---

### Illustration: Homogeneous Embedding

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 320" role="img" aria-label="Homogeneous coordinates as rays through the origin (svg_diagram)">
<title>Homogeneous Coordinates as Rays (svg_diagram)</title>
<rect x="0" y="0" width="620" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="310" y="24" font-family="sans-serif" font-size="14" text-anchor="middle" font-weight="bold">2D Points as Rays through the Origin of R^3 (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle">
<line x1="60" y1="270" x2="560" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="270" x2="60" y2="50" stroke="#333" stroke-width="1.5" />
<text x="580" y="274">x, y</text>
<text x="60" y="44">W</text>
<line x1="60" y1="130" x2="560" y2="130" stroke="#999" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="500" y="122" fill="#666">plane W = 1 (Cartesian image)</text>
<line x1="60" y1="270" x2="340" y2="70" stroke="#1f77b4" stroke-width="2" marker-end="url(#hc1)" />
<text x="360" y="70" fill="#1f77b4">ray: all (X, Y, W) ~ (kX, kY, kW)</text>
<circle cx="238" cy="130" r="5" fill="#d62728" />
<text x="238" y="152" fill="#d62728">Cartesian point (x, y)</text>
<line x1="60" y1="270" x2="300" y2="270" stroke="#2ca02c" stroke-width="2.5" marker-end="url(#hc1)" />
<text x="230" y="292" fill="#2ca02c">W = 0: point at infinity (direction)</text>
</g>
</svg>

---

### Architecture in a Robotics Software Stack

```mermaid
flowchart LR
    A[Sensor Data<br/>pixels, points, poses] --> B[Homogeneous Lift<br/>append 1 or 0]
    B --> C[Transform Chain<br/>T_world_base * T_base_sensor]
    C --> D{Projective step?}
    D -- yes --> E[Camera Projection P = K R t]
    E --> F[Dehomogenize<br/>divide by scale]
    D -- no --> G[Drop last coordinate]
    F --> H[Pixel / Feature Output]
    G --> I[Cartesian Point Output]
    H --> J[Estimation<br/>DLT, PnP, bundle adjustment]
    I --> K[Planning / Control]
```

Design guidance:

- Store rigid transforms as a rotation (matrix or quaternion) plus translation and build $4\times4$ matrices only when composing or batch-transforming.
- Apply points as $(\mathbf{p},1)$ and directions or normals as $(\mathbf{v},0)$ to avoid accidentally translating vectors.
- Keep frame-labelled names such as `T_world_cam` so composition order is checkable.
- Batch transforms by stacking points as columns of a $4\times N$ matrix.

---

### Implementation Examples

#### Example: Rigid Transforms, Points vs. Directions (Python)

```python
import numpy as np

def make_T(R, t):
    T = np.eye(4)
    T[:3, :3] = R
    T[:3, 3] = t
    return T

def inv_T(T):
    R, t = T[:3, :3], T[:3, 3]
    Ti = np.eye(4)
    Ti[:3, :3] = R.T
    Ti[:3, 3] = -R.T @ t
    return Ti

def Rz(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

T = make_T(Rz(np.pi / 2), [1.0, 2.0, 3.0])

point = np.array([1.0, 0.0, 0.0, 1.0])       # w = 1
direction = np.array([1.0, 0.0, 0.0, 0.0])   # w = 0

print("Point     ->", np.round(T @ point, 3))
print("Direction ->", np.round(T @ direction, 3))
print("Round trip ok:", np.allclose(inv_T(T) @ (T @ point), point))
```

**Output:**



```
Point     -> [1. 3. 3. 1.]
Direction -> [0. 1. 0. 0.]
Round trip ok: True
```

The point is rotated by 90° about $z$ to $(0,1,0)$ then translated by $(1,2,3)$. The direction is only rotated.

#### Example: Batch Transformation and Dehomogenization

```python
def to_homog(P):
    """P: N x 3 -> 4 x N (columns are homogeneous points)."""
    return np.vstack([P.T, np.ones(P.shape[0])])

def from_homog(Ph):
    """Ph: 4 x N -> N x 3, dividing by the last row."""
    return (Ph[:3] / Ph[3]).T

pts = np.random.default_rng(0).uniform(-1, 1, size=(1000, 3))
pts_out = from_homog(T @ to_homog(pts))
print(pts_out.shape)
```

#### Example: Pinhole Projection

```python
K = np.array([[600.0, 0.0, 320.0],
              [0.0, 600.0, 240.0],
              [0.0, 0.0, 1.0]])

R_cw = np.eye(3)                 # world -> camera rotation
t_cw = np.array([0.0, 0.0, 2.0]) # world origin is 2 m in front of the camera
P = K @ np.hstack([R_cw, t_cw[:, None]])   # 3x4

X_w = np.array([0.1, -0.05, 0.0, 1.0])
x = P @ X_w
u, v = x[0] / x[2], x[1] / x[2]
print(f"pixel = ({u:.1f}, {v:.1f}), depth = {x[2]:.2f} m")
```

**Output:**



```
pixel = (350.0, 225.0), depth = 2.00 m
```

#### Example: Homography Estimation by Direct Linear Transform (DLT)

```python
def normalize_points(x):
    """Hartley normalization: zero mean, average distance sqrt(2)."""
    c = x.mean(axis=0)
    d = np.mean(np.linalg.norm(x - c, axis=1))
    s = np.sqrt(2) / d
    Tn = np.array([[s, 0, -s * c[0]],
                   [0, s, -s * c[1]],
                   [0, 0, 1]])
    xh = np.column_stack([x, np.ones(len(x))]) @ Tn.T
    return xh[:, :2], Tn

def estimate_homography(src, dst):
    s, Ts = normalize_points(src)
    d, Td = normalize_points(dst)
    A = []
    for (x, y), (u, v) in zip(s, d):
        A.append([-x, -y, -1, 0, 0, 0, u * x, u * y, u])
        A.append([0, 0, 0, -x, -y, -1, v * x, v * y, v])
    _, _, Vt = np.linalg.svd(np.array(A))
    Hn = Vt[-1].reshape(3, 3)
    H = np.linalg.inv(Td) @ Hn @ Ts
    return H / H[2, 2]

src = np.array([[0, 0], [1, 0], [1, 1], [0, 1], [0.5, 0.5]], dtype=float)
H_true = np.array([[1.2, 0.1, 5.0], [0.0, 0.9, 3.0], [0.001, 0.002, 1.0]])
dst_h = (H_true @ np.column_stack([src, np.ones(len(src))]).T).T
dst = dst_h[:, :2] / dst_h[:, 2:3]

H_est = estimate_homography(src, dst)
print(np.allclose(H_est, H_true / H_true[2, 2], atol=1e-6))
```

**Output:**



```
True
```

Noise-free correspondences recover the homography exactly; with noisy data, use more than four points, robust estimation (RANSAC), and nonlinear refinement.

#### Example: Lines, Intersections, and Parallel Lines

```python
def line_through(p1, p2):
    return np.cross(p1, p2)

def intersect(l1, l2):
    return np.cross(l1, l2)

l1 = line_through(np.array([0, 0, 1.0]), np.array([1, 0, 1.0]))   # y = 0
l2 = line_through(np.array([0, 1, 1.0]), np.array([1, 1, 1.0]))   # y = 1 (parallel)
p = intersect(l1, l2)
print("Intersection (homogeneous):", p)     # third component 0 -> point at infinity
```

**Output:**



```
Intersection (homogeneous): [-1.  0.  0.]
```

The last component is zero, so the lines meet at infinity in the direction $(1,0)$ (the vector is defined up to sign and scale).

#### Example: Transforming Planes and Normals

```python
plane = np.array([0.0, 0.0, 1.0, -1.0])       # z = 1
plane_new = np.linalg.inv(T).T @ plane         # planes: T^{-T}

pt_on_plane = np.array([0.3, 0.2, 1.0, 1.0])
print(np.isclose(plane @ pt_on_plane, 0.0))
print(np.isclose(plane_new @ (T @ pt_on_plane), 0.0))
```

**Output:**



```
True
True
```

---

### Homogeneous Coordinates in Estimation

Many estimation problems reduce to a homogeneous linear system $A\mathbf{h}=\mathbf{0}$, where $\mathbf{h}$ is defined only up to scale. The standard solution constrains $\|\mathbf{h}\|=1$ and takes the right singular vector of $A$ associated with the smallest singular value.

| Problem | Unknown | Minimum correspondences |
| --- | --- | --- |
| Homography (2D-2D) | $H$ ($3\times3$, 8 DOF) | 4 points |
| Camera projection (DLT) | $P$ ($3\times4$, 11 DOF) | 6 points (3D-2D) |
| Fundamental matrix | $F$ ($3\times3$, rank 2, 7 DOF) | 7 points (8 for the linear method) |
| Essential matrix | $E$ (5 DOF) | 5 points (calibrated cameras) |
| Line fit (2D) | $\tilde{\mathbf{l}}$ | 2 points |
| Plane fit (3D) | $\boldsymbol{\pi}$ | 3 points |

**Hartley normalization** (translating the centroid to the origin and scaling so the average distance is $\sqrt2$) is essential: without it, the columns of $A$ have widely different magnitudes and the SVD solution is poorly conditioned.

**Algebraic vs. geometric error:** the DLT minimizes algebraic error, which has no direct geometric meaning. Refine with nonlinear least squares on reprojection error, using a minimal parameterization (avoid optimizing all 9 entries of $H$ with a redundant scale).

---

### Homogeneous Representation vs. Other Pose Parameterizations

| Representation | Size | Composition | Notes |
| --- | --- | --- | --- |
| $4\times4$ homogeneous matrix | 16 (6 DOF) | Matrix product | Redundant, easy to apply to points, needs re-orthonormalization after many products |
| Quaternion + translation | 7 (6 DOF) | Quaternion product plus rotation of translation | Compact, no singularities, requires normalization |
| Dual quaternion | 8 (6 DOF) | Dual-quaternion product | Screw-consistent blending |
| Twist $\boldsymbol{\xi}\in\mathfrak{se}(3)$ | 6 | Via exp/log | Minimal, for optimization and interpolation |

Homogeneous matrices are best for applying transforms to many points and for chaining frames; minimal parameterizations are better for optimization and uncertainty.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using $w=1$ for directions or normals | Vectors get translated | Use $w=0$ for directions; use $T^{-\top}$ for plane normals in non-rigid cases |
| Forgetting to divide by $w$ after projective maps | Wrong Cartesian coordinates | Always dehomogenize after homographies and projections |
| Dividing by $w\approx0$ | Overflow or huge coordinates | Test $|w|$ against a tolerance; treat as a point at infinity |
| Composition order errors | Transform applied in the wrong frame | Right-to-left reading; frame-labelled names |
| Comparing homogeneous vectors directly | Equal points appear different (scale) | Normalize (e.g., $w=1$ or unit norm) before comparison, or compare via cross product |
| Not normalizing coordinates for DLT | Poor conditioning, inaccurate solutions | Apply Hartley normalization and de-normalize afterward |
| Accumulated numerical drift in rotation part | Non-orthogonal $R$ | Re-orthonormalize (SVD/QR) or renormalize a quaternion source |
| Transforming lines or planes with $T$ | Incidence broken | Use $T^{-\top}$ |
| Points behind the camera | Positive/negative depth ambiguity | Check the sign of the depth $s$ (cheirality) |
| Treating $H$ scale as meaningful | Comparisons or thresholds fail | Normalize, for example $H_{33}=1$ (fails when $H_{33}\approx0$) or $\|H\|_F=1$ |
| Confusing row-vector and column-vector conventions | Transposed transforms | Fix one convention project-wide (column vectors here) |
| Ignoring lens distortion | Projection model errors | Undistort before applying the linear pinhole model |

---

### Verification Checklist

1. **Determinant and orthogonality:** for rigid transforms, $\det R=+1$ and $R^\top R=I$ within tolerance.
2. **Bottom row:** confirm the last row is $(0,0,0,1)$ for rigid and affine transforms.
3. **Round trip:** $T^{-1}T\approx I$ and $\text{from\_homog}(\text{to\_homog}(\mathbf{p}))=\mathbf{p}$.
4. **Point vs. direction test:** verify a $w=0$ input is unaffected by translation.
5. **Known-geometry test:** project a target with known pose and compare against expected pixel positions.
6. **Reprojection error:** after estimation, report RMS reprojection error in pixels and inspect outliers.
7. **Conditioning:** check singular values of the DLT design matrix; the ratio of the last two should indicate a well-defined null vector.
8. **Depth sign:** confirm all reconstructed points lie in front of the camera.

---

**Conclusion**

Homogeneous coordinates embed $n$-dimensional Euclidean space into an $(n+1)$-dimensional representation defined up to scale. This makes translations linear, gives points and directions a uniform treatment through the fourth component, turns rigid, similarity, affine, and projective transforms into matrix products, and expresses the perspective camera model and plane-to-plane homographies as linear maps. Lines and planes gain compact dual representations with cross-product constructions and clean handling of parallelism via points at infinity. In practice, robust use depends on consistent conventions, correct handling of the $w$ component (1 for points, 0 for directions), proper transformation of lines and planes with the inverse transpose, coordinate normalization in estimation, and dehomogenization checks. Numerical behavior and conditioning vary by problem scale and implementation, so validate with known-geometry tests and reprojection error.

**Next Steps**

- Rigid body transformations and the $SE(3)$ group
- Camera models, intrinsics, extrinsics, and distortion
- Epipolar geometry, fundamental and essential matrices
- Perspective-n-Point (PnP) and pose estimation from 3D-2D correspondences
- Direct Linear Transform, RANSAC, and robust homography estimation
- Bundle adjustment and nonlinear refinement on manifolds
- Plücker coordinates and screw theory
- Projective geometry: duality, cross-ratio, conics, and quadrics
- Dual quaternions and Lie group representations of pose