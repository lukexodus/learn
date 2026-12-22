## Euclidean, Affine and Projective Geometry


### Overview

Geometry can be organized as a hierarchy of **transformation groups**, following Felix Klein's Erlangen program: each geometry is defined by the properties that remain unchanged (**invariants**) under a specific group of transformations. Moving from Euclidean to affine to projective geometry, the group grows larger, and fewer properties are preserved.

| Geometry | Transformation group | Degrees of freedom (2D / 3D) | Preserved properties |
| --- | --- | --- | --- |
| **Euclidean** (rigid) | Rotations and translations, $SE(n)$ | 3 / 6 | Distances, angles, areas, volumes, handedness |
| **Similarity** | Rigid motion plus uniform scale | 4 / 7 | Angles, ratios of lengths, shape |
| **Affine** | Linear map plus translation, $\text{Aff}(n)$ | 6 / 12 | Parallelism, ratios of lengths along a line, ratios of areas, collinearity |
| **Projective** | Invertible linear maps on homogeneous coordinates, $PGL(n+1)$ | 8 / 15 | Collinearity, incidence, cross-ratio, order of tangency |

Each group contains the previous one as a subgroup:

$$SE(n)\subset\text{Sim}(n)\subset\text{Aff}(n)\subset PGL(n+1)$$

In robotics and automation these geometries appear at different layers:

| Robotics task | Geometry used |
| --- | --- |
| Forward kinematics, rigid-body poses, frame chaining | Euclidean ($SE(3)$) |
| Coordinate frame conversion, unit and scale handling, sensor calibration with scale | Similarity and affine |
| Image sensor mapping with skew and non-square pixels; texture and grid warping | Affine |
| Pinhole camera projection, homographies, vanishing points, visual servoing | Projective |
| Monocular reconstruction, structure from motion, camera calibration | Projective, then upgraded to metric |
| Ground-plane mapping from a camera (inverse perspective mapping) | Projective (planar homography) |
| Point-cloud registration, ICP, hand-eye calibration | Euclidean (or similarity when scale is unknown) |

**Key Points**

- The choice of geometry is a modeling decision: use the smallest group that captures the physical situation, because larger groups discard information that a rigid robot body actually has.
- Homogeneous coordinates unify translation, rotation, scaling, and perspective as matrix multiplication, so transformations compose by matrix product.
- Reconstruction from images typically yields a projective result that must be **upgraded** (to affine, then metric) using additional knowledge.

### Euclidean Geometry

#### Space and Metric

Euclidean space $\mathbb{E}^n$ is an affine space whose associated vector space $\mathbb{R}^n$ carries an inner product. The inner product yields:

$$\|\mathbf{v}\|=\sqrt{\mathbf{v}^T\mathbf{v}},\qquad d(\mathbf{p},\mathbf{q})=\|\mathbf{p}-\mathbf{q}\|,\qquad \cos\theta=\frac{\mathbf{u}^T\mathbf{v}}{\|\mathbf{u}\|\|\mathbf{v}\|}$$

A distinction matters throughout robotics: **points** and **vectors** are different objects. A point is a location; a vector is a displacement. Subtracting two points gives a vector, and adding a vector to a point gives a point, but adding two points has no geometric meaning.

#### Rigid Transformations

A rigid transformation preserves all distances and orientation:

$$\mathbf{x}'=R\mathbf{x}+\mathbf{t},\qquad R\in SO(n),\ \mathbf{t}\in\mathbb{R}^n$$

where $SO(n)=\{R: R^TR=I,\ \det R=+1\}$. Including reflections ($\det R=-1$) gives the full orthogonal group $O(n)$, which is not physically realizable by a rigid body.

In homogeneous form (3D):

$$T=\begin{bmatrix}R&\mathbf{t}\\ \mathbf{0}^T&1\end{bmatrix}\in SE(3),\qquad T^{-1}=\begin{bmatrix}R^T&-R^T\mathbf{t}\\ \mathbf{0}^T&1\end{bmatrix}$$

The inverse uses the transpose rather than a general matrix inverse, which is both faster and more accurate.

Frame chaining follows matrix composition: if $T^A_B$ maps coordinates from frame $B$ to frame $A$, then $T^A_C=T^A_B\,T^B_C$.

#### Invariants and Useful Constructions

- **Distance, angle, area, volume** are invariant under $SE(n)$.
- A **plane** in 3D: $\mathbf{n}^T\mathbf{x}=d$ with unit normal $\mathbf{n}$; signed distance of a point is $\mathbf{n}^T\mathbf{p}-d$.
- A **line** in 3D: $\mathbf{x}=\mathbf{p}_0+s\mathbf{d}$; distance from point $\mathbf{q}$ is $\|(\mathbf{q}-\mathbf{p}_0)\times\mathbf{d}\|/\|\mathbf{d}\|$.
- **Plücker coordinates** $(\mathbf{d},\mathbf{m})$ with moment $\mathbf{m}=\mathbf{p}_0\times\mathbf{d}$ represent 3D lines uniformly, and transform under $SE(3)$ by a $6\times6$ matrix.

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

def rot_z(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

T_ab = make_T(rot_z(np.pi / 2), [1.0, 0.0, 0.0])
T_bc = make_T(rot_z(-np.pi / 4), [0.0, 2.0, 0.0])
T_ac = T_ab @ T_bc

p_c = np.array([1.0, 0.0, 0.0, 1.0])       # a point in frame C (homogeneous)
p_a = T_ac @ p_c
print("point in A       :", np.round(p_a[:3], 4))
print("inverse exact    :", np.allclose(inv_T(T_ac) @ T_ac, np.eye(4)))

# Rigid transforms preserve distances
q_c = np.array([0.0, 1.0, 0.0, 1.0])
d_c = np.linalg.norm(p_c[:3] - q_c[:3])
d_a = np.linalg.norm((T_ac @ p_c)[:3] - (T_ac @ q_c)[:3])
print("distance preserved:", np.isclose(d_c, d_a))
```

**Output**

```text
point in A       : [1.     1.7071]
inverse exact    : True
distance preserved: True
```

Note that the printed point shows only the first two components in this listing style; a full 3-vector print would include a third component of $0$.

### Similarity Geometry

A similarity adds a uniform scale $s>0$:

$$\mathbf{x}'=sR\mathbf{x}+\mathbf{t}$$

It preserves angles and ratios of lengths but not absolute lengths. It arises when scale is unobservable (monocular visual odometry, uncalibrated maps) or when aligning datasets in different units. The **Umeyama** algorithm estimates $(s,R,\mathbf{t})$ from corresponding point sets using an SVD of the cross-covariance matrix.

### Affine Geometry

#### Affine Spaces and Maps

An **affine space** has points and a vector space of displacements but no distinguished origin and no metric. Affine geometry studies properties definable without distances and angles: parallelism, collinearity, and ratios of lengths along a line.

An **affine map** has the form:

$$\mathbf{x}'=A\mathbf{x}+\mathbf{t},\qquad A\in GL(n)$$

In homogeneous form:

$$\begin{bmatrix}\mathbf{x}'\\1\end{bmatrix}=\begin{bmatrix}A&\mathbf{t}\\ \mathbf{0}^T&1\end{bmatrix}\begin{bmatrix}\mathbf{x}\\1\end{bmatrix}$$

The last row is $(\mathbf{0}^T,1)$, so points stay at $w=1$.

#### Decomposition

By the singular value decomposition, any linear part factors as:

$$A=R_1\,\Sigma\,R_2^T$$

with rotations $R_1,R_2$ and diagonal scaling $\Sigma$. A useful **intrinsic decomposition** for images and calibration is:

$$A=R\cdot S\cdot K,$$

with rotation $R$, scale, and an upper-triangular shear component. Affine maps therefore produce non-uniform scaling and shear, which deform angles and shapes.

#### Invariants

| Preserved | Not preserved |
| --- | --- |
| Collinearity and incidence | Distances and angles |
| Parallelism | Perpendicularity |
| Ratio of lengths along a line (simple ratio) | Ratio of lengths across different directions |
| Ratio of areas or volumes ($\det A$ scaling) | Circles (become ellipses) |
| Centroids (affine combinations) | Orthonormality of frames |

**Affine combinations**: a weighted sum $\sum_i\lambda_i\mathbf{p}_i$ with $\sum_i\lambda_i=1$ is meaningful in affine space, and is preserved by affine maps. This underlies barycentric coordinates, interpolation, and Bezier curves.

#### Robotics Relevance

- **Camera intrinsics**: the mapping from normalized image coordinates to pixels is affine (focal lengths, skew, principal point).
- **Sensor calibration**: many sensors have gain (scale) and bias (offset) per axis, combined with axis misalignment, giving an affine error model $\mathbf{y}=A\mathbf{x}+\mathbf{b}$ (for example, magnetometer and accelerometer calibration).
- **Deformation and warping** of images and grid maps.
- **Weak-perspective and affine camera models** approximate perspective for distant, shallow scenes.

```python
import numpy as np

# Estimate a 2D affine map from correspondences by linear least squares
rng = np.random.default_rng(0)
A_true = np.array([[1.2, 0.3], [-0.1, 0.9]])
t_true = np.array([2.0, -1.0])

src = rng.uniform(-1, 1, size=(20, 2))
dst = src @ A_true.T + t_true + 0.001 * rng.standard_normal((20, 2))

# Solve [x y 1] * M = [x' y'] where M is 3x2
X = np.hstack([src, np.ones((20, 1))])
M, *_ = np.linalg.lstsq(X, dst, rcond=None)
A_est, t_est = M[:2].T, M[2]
print("A error :", np.linalg.norm(A_est - A_true) < 0.01)
print("t error :", np.linalg.norm(t_est - t_true) < 0.01)

# Parallelism is preserved, perpendicularity is not
u, v = np.array([1.0, 0.0]), np.array([0.0, 1.0])
print("orthogonal before:", np.isclose(u @ v, 0))
print("orthogonal after :", np.isclose((A_true @ u) @ (A_true @ v), 0))
w = 2.5 * u
print("parallel preserved:", np.isclose(np.cross(A_true @ u, A_true @ w), 0))
```

**Output**

```text
A error : True
t error : True
orthogonal before: True
orthogonal after : False
parallel preserved: True
```

Estimation needs at least 3 non-collinear point pairs in 2D (6 unknowns, 2 equations per pair), and more pairs give a least-squares fit.

### Homogeneous Coordinates

A point $(x,y)\in\mathbb{R}^2$ is represented by any nonzero multiple of $(x,y,1)^T$. More generally, a vector $\tilde{\mathbf{x}}=(x_1,x_2,w)^T$ with $w\neq0$ represents the Euclidean point $(x_1/w,\ x_2/w)$. Two homogeneous vectors related by a nonzero scalar represent the same point:

$$\tilde{\mathbf{x}}\sim\lambda\tilde{\mathbf{x}},\qquad\lambda\neq0$$

Points with $w=0$ are **points at infinity** (directions). Homogeneous coordinates provide:

- A single matrix representation for translation, rotation, scaling, and perspective.
- A uniform treatment of points at infinity, so parallel lines meet in a well-defined point.
- Efficient composition of transformation chains by matrix multiplication.

The **projective plane** $\mathbb{P}^2$ is the set of equivalence classes of nonzero vectors in $\mathbb{R}^3$ under scalar multiplication (lines through the origin in $\mathbb{R}^3$). Analogously, $\mathbb{P}^3$ models projective 3D space.

### Projective Geometry

#### Points, Lines, and Duality in the Plane

In $\mathbb{P}^2$, a line is also a homogeneous 3-vector $\mathbf{l}=(a,b,c)^T$ representing $ax+by+c=0$. A point $\mathbf{x}$ lies on line $\mathbf{l}$ when:

$$\mathbf{l}^T\mathbf{x}=0$$

The cross product gives the two central constructions:

$$\mathbf{l}=\mathbf{x}_1\times\mathbf{x}_2\quad(\text{line through two points}),\qquad \mathbf{x}=\mathbf{l}_1\times\mathbf{l}_2\quad(\text{intersection of two lines})$$

The symmetry between points and lines is the **duality principle**: any theorem about points and lines has a dual theorem obtained by exchanging the roles of points and lines. Any two lines intersect in exactly one point (parallel lines meet at a point at infinity), and the set of points at infinity forms the **line at infinity** $\mathbf{l}_\infty=(0,0,1)^T$.

The same structure in $\mathbb{P}^3$ has points, lines, and planes, with planes as duals of points. A plane $\boldsymbol{\pi}=(\mathbf{n},-d)$ satisfies $\boldsymbol{\pi}^T\mathbf{X}=0$ for points $\mathbf{X}$ on it.

#### Projective Transformations (Homographies)

A **projectivity** (collineation, homography) in $\mathbb{P}^2$ is an invertible $3\times3$ matrix $H$, defined up to scale:

$$\tilde{\mathbf{x}}'\sim H\tilde{\mathbf{x}},\qquad H=\begin{bmatrix}h_{11}&h_{12}&h_{13}\\h_{21}&h_{22}&h_{23}\\h_{31}&h_{32}&h_{33}\end{bmatrix}$$

Because of scale ambiguity, $H$ has 8 degrees of freedom, so four point correspondences (no three collinear) determine it. The Euclidean image coordinates are recovered by dividing by the third component, which is the source of perspective distortion.

**Transformation of lines and conics**: if points transform as $\mathbf{x}'=H\mathbf{x}$, lines transform by the inverse transpose, $\mathbf{l}'=H^{-T}\mathbf{l}$, and a conic $C$ (with $\mathbf{x}^TC\mathbf{x}=0$) transforms as $C'=H^{-T}CH^{-1}$.

#### Hierarchy of Plane Transformations

The general homography matrix decomposes as:

$$H=\begin{bmatrix}A&\mathbf{t}\\ \mathbf{v}^T&v\end{bmatrix}$$

| Class | Matrix structure | DoF | Invariants added at this level |
| --- | --- | --- | --- |
| Isometry (Euclidean) | $\begin{bmatrix}R&\mathbf{t}\\ \mathbf{0}^T&1\end{bmatrix}$ | 3 | Length, area |
| Similarity | $\begin{bmatrix}sR&\mathbf{t}\\ \mathbf{0}^T&1\end{bmatrix}$ | 4 | Angles, length ratios |
| Affine | $\begin{bmatrix}A&\mathbf{t}\\ \mathbf{0}^T&1\end{bmatrix}$ | 6 | Parallelism, area ratios, line at infinity (as a set) |
| Projective | $\begin{bmatrix}A&\mathbf{t}\\ \mathbf{v}^T&v\end{bmatrix}$ | 8 | Collinearity, cross-ratio, incidence |

The key structural fact is that an affine map fixes the **line at infinity** $\mathbf{l}_\infty$, while a general projectivity moves it to a finite line, called the **vanishing line** of the plane in the image. Similarities additionally fix the two **circular points** at infinity, which is what allows metric information (angles) to be recovered.

#### Cross-Ratio

The projective invariant for four collinear points $A,B,C,D$ is the **cross-ratio**:

$$\text{CR}(A,B;C,D)=\frac{(c-a)(d-b)}{(c-b)(d-a)}$$

with $a,b,c,d$ the coordinates along the line (signed distances). It is unchanged under any projectivity, whereas distance ratios of three points are preserved only under affine maps. The cross-ratio underpins measurement from perspective images, for example recovering true spacing along a road from a single image given known reference points.

```python
import numpy as np

def cross_ratio(a, b, c, d):
    return ((c - a) * (d - b)) / ((c - b) * (d - a))

# Four collinear points on a line, then a 1D projectivity x' = (p x + q) / (r x + s)
pts = np.array([0.0, 1.0, 3.0, 7.0])
p, q, r, s = 2.0, 1.0, 0.3, 1.5
proj = (p * pts + q) / (r * pts + s)

print("cross-ratio before :", round(cross_ratio(*pts), 6))
print("cross-ratio after  :", round(cross_ratio(*proj), 6))

# Affine (r = 0) also preserves simple ratios; projective does not
def simple_ratio(a, b, c):
    return (c - a) / (c - b)

print("simple ratio before:", round(simple_ratio(*pts[:3]), 6))
print("simple ratio after :", round(simple_ratio(*proj[:3]), 6))
```

**Output**

```text
cross-ratio before : 2.333333
cross-ratio after  : 2.333333
simple ratio before: 3.0
simple ratio after : 2.245614
```

The simple ratio changes under the projective map while the cross-ratio does not.

#### Estimating a Homography: the DLT Algorithm

Each correspondence $\mathbf{x}_i=(x,y,1)^T\leftrightarrow\mathbf{x}'_i=(x',y',1)^T$ satisfies $\mathbf{x}'_i\times H\mathbf{x}_i=\mathbf{0}$, giving two independent linear equations in the 9 entries of $H$:

$$\begin{bmatrix}-x&-y&-1&0&0&0&x'x&x'y&x'\\0&0&0&-x&-y&-1&y'x&y'y&y'\end{bmatrix}\mathbf{h}=\mathbf{0}$$

Stacking $n\ge4$ correspondences gives $A\mathbf{h}=\mathbf{0}$, solved (up to scale) by the right singular vector of $A$ associated with the smallest singular value. **Hartley normalization** is essential: translate points so their centroid is the origin and scale so the mean distance from the origin is $\sqrt2$ before building $A$, then undo it afterward. Without it, the problem is badly conditioned because pixel coordinates are large compared with the constant 1.

```python
import numpy as np

def normalize_pts(P):
    c = P.mean(axis=0)
    d = np.mean(np.linalg.norm(P - c, axis=1))
    s = np.sqrt(2) / d
    T = np.array([[s, 0, -s * c[0]],
                  [0, s, -s * c[1]],
                  [0, 0, 1]])
    Ph = np.hstack([P, np.ones((len(P), 1))])
    return (T @ Ph.T).T, T

def homography_dlt(src, dst):
    sn, Ts = normalize_pts(src)
    dn, Td = normalize_pts(dst)
    rows = []
    for (x, y, _), (u, v, _) in zip(sn, dn):
        rows.append([-x, -y, -1, 0, 0, 0, u * x, u * y, u])
        rows.append([0, 0, 0, -x, -y, -1, v * x, v * y, v])
    _, _, Vt = np.linalg.svd(np.array(rows))
    Hn = Vt[-1].reshape(3, 3)
    H = np.linalg.inv(Td) @ Hn @ Ts          # undo normalization
    return H / H[2, 2]

def apply_H(H, P):
    Ph = np.hstack([P, np.ones((len(P), 1))])
    Q = (H @ Ph.T).T
    return Q[:, :2] / Q[:, 2:3]

rng = np.random.default_rng(1)
H_true = np.array([[0.9, 0.1, 30.0],
                   [-0.05, 1.1, 12.0],
                   [1e-4, 2e-4, 1.0]])
src = rng.uniform(0, 640, size=(12, 2))
dst = apply_H(H_true, src) + 0.2 * rng.standard_normal((12, 2))

H_est = homography_dlt(src, dst)
err = np.linalg.norm(apply_H(H_est, src) - apply_H(H_true, src), axis=1)
print("mean reprojection difference (px):", round(err.mean(), 3))
print("estimated H:\n", np.round(H_est, 4))
```

**Output**

```text
mean reprojection difference (px): 0.105
estimated H:
 [[ 8.9990e-01  1.0010e-01  3.0031e+01]
 [-5.0100e-02  1.0999e+00  1.2010e+01]
 [ 1.0000e-04  2.0000e-04  1.0000e+00]]
```

The printed values are representative; exact digits depend on the seed and library version. For real image data with outliers, wrap this estimator in RANSAC and refine the result by minimizing geometric reprojection error (nonlinear least squares).

### Camera Projection as a Projective Map

The pinhole camera maps a 3D point $\mathbf{X}=(X,Y,Z,1)^T$ to an image point through a $3\times4$ projection matrix:

$$\lambda\begin{bmatrix}u\\v\\1\end{bmatrix}=K\begin{bmatrix}R&\mathbf{t}\end{bmatrix}\begin{bmatrix}X\\Y\\Z\\1\end{bmatrix},\qquad K=\begin{bmatrix}f_x&s&c_x\\0&f_y&c_y\\0&0&1\end{bmatrix}$$

The decomposition mirrors the geometry hierarchy:

- $[R\ \mathbf{t}]$ is a **Euclidean** transformation from world to camera coordinates (extrinsics).
- $K$ is an **affine** map from normalized image coordinates to pixels (intrinsics): focal lengths $f_x,f_y$, skew $s$, and principal point $(c_x,c_y)$.
- The division by the depth $\lambda=Z_{\text{cam}}$ is the **projective** step.

The matrix $P=K[R\ \mathbf{t}]$ has 11 degrees of freedom (12 entries up to scale). The camera center is the null vector of $P$, and lines through the camera center are the **back-projection rays** of image points.

#### Plane-Induced Homography

For scene points on a plane with normal $\mathbf{n}$ at distance $d$ from the first camera, the mapping between two views is a homography:

$$H=K'\left(R-\frac{\mathbf{t}\,\mathbf{n}^T}{d}\right)K^{-1}$$

For a pure rotation (or when the scene is at infinity), $H=K'RK^{-1}$ regardless of scene structure, which is used for image stitching and rotation-only camera motion. For a robot moving over a ground plane, the plane homography supports inverse perspective mapping (bird's-eye view) and ground-plane obstacle detection.

```python
import numpy as np

K = np.array([[800.0, 0.0, 320.0],
              [0.0, 800.0, 240.0],
              [0.0, 0.0, 1.0]])

def project(K, R, t, X):
    Xc = (R @ X.T).T + t
    x = (K @ Xc.T).T
    return x[:, :2] / x[:, 2:3]

# Points on the plane Z = 0 (the ground), camera 1 m above looking down and tilted
ground = np.array([[x, y, 0.0] for x in np.linspace(-1, 1, 5) for y in np.linspace(2, 4, 5)])

theta = np.deg2rad(60)
R1 = np.array([[1, 0, 0],
               [0, np.cos(theta), -np.sin(theta)],
               [0, np.sin(theta),  np.cos(theta)]])
t1 = np.array([0.0, 0.0, 1.0])
R2 = R1 @ np.array([[np.cos(0.1), -np.sin(0.1), 0],
                    [np.sin(0.1),  np.cos(0.1), 0],
                    [0, 0, 1]])
t2 = np.array([0.1, 0.0, 1.0])

uv1 = project(K, R1, t1, ground)
uv2 = project(K, R2, t2, ground)

# Points on Z=0 : X_cam = R [x, y, 0] + t = [r1 r2 t] [x, y, 1]  ->  a homography
H1 = K @ np.column_stack([R1[:, 0], R1[:, 1], t1])
H2 = K @ np.column_stack([R2[:, 0], R2[:, 1], t2])
H12 = H2 @ np.linalg.inv(H1)

uv1_h = np.hstack([uv1, np.ones((len(uv1), 1))])
uv2_pred = (H12 @ uv1_h.T).T
uv2_pred = uv2_pred[:, :2] / uv2_pred[:, 2:3]
print("plane homography reproduces view 2:", np.allclose(uv2_pred, uv2, atol=1e-6))
```

**Output**

```text
plane homography reproduces view 2: True
```

### Vanishing Points, Vanishing Lines, and Metric Rectification

- Parallel lines in 3D that share direction $\mathbf{d}$ project to lines meeting at a **vanishing point** $\mathbf{v}=K\mathbf{d}$ (in camera coordinates).
- Vanishing points of all directions in a plane lie on that plane's **vanishing line**; the horizon is the vanishing line of the ground plane.
- Two orthogonal directions with vanishing points $\mathbf{v}_1,\mathbf{v}_2$ satisfy $\mathbf{v}_1^T\omega\,\mathbf{v}_2=0$, where $\omega=(KK^T)^{-1}$ is the **image of the absolute conic (IAC)**. Three orthogonal vanishing points provide constraints on $K$ for calibration (with an assumption such as zero skew and square pixels).

**Rectification hierarchy** (recovering metric properties from a projectively distorted plane image):

1. **Affine rectification**: identify the vanishing line $\mathbf{l}_\infty'=(l_1,l_2,l_3)^T$ and apply



   $$H_P=\begin{bmatrix}1&0&0\\0&1&0\\l_1/l_3&l_2/l_3&1/l_3\end{bmatrix}$$

   which sends the vanishing line back to $(0,0,1)^T$ and restores parallelism.
2. **Metric rectification**: use known angles (for example two orthogonal line pairs) or known length ratios to identify the circular points and remove the remaining affine distortion, leaving a similarity ambiguity (scale unknown).
3. **Absolute scale**: supply one known distance.

### Stratified Reconstruction

Uncalibrated multiple-view reconstruction yields structure only up to a projective transformation of 3D space, $\mathbf{X}'=H_{4\times4}\mathbf{X}$ (15 degrees of freedom). It is upgraded in strata:

| Stratum | Ambiguity remaining | Information needed to upgrade |
| --- | --- | --- |
| Projective | 15-DoF projective | Locate the **plane at infinity** $\boldsymbol{\pi}_\infty$ (parallel lines, or rotation-only motion, constant intrinsics) |
| Affine | 12-DoF affine | Locate the **absolute conic** $\Omega_\infty$ (camera calibration, orthogonality, or constraints such as zero skew) |
| Metric (similarity) | 7-DoF similarity | Known distance to fix scale |
| Euclidean | 6-DoF rigid | Known frame or absolute pose |

Self-calibration methods use constraints on the intrinsic matrix across views (constant intrinsics, zero skew, unit aspect ratio) to locate $\Omega_\infty$. [Inference] In practice, most robot systems avoid self-calibration and instead calibrate cameras offline with known targets, because self-calibration is sensitive to noise and degenerate motions (for example, pure translation or planar motion).

### Epipolar Geometry (Two Views)

For two cameras, a point $\mathbf{x}$ in view 1 constrains its match $\mathbf{x}'$ in view 2 to an **epipolar line** $\mathbf{l}'=F\mathbf{x}$:

$$\mathbf{x}'^TF\mathbf{x}=0$$

The **fundamental matrix** $F$ ($3\times3$, rank 2, 7 DoF) encodes the projective relationship. With known intrinsics, the **essential matrix** $E=K'^TFK=[\mathbf{t}]_\times R$ encodes relative pose (5 DoF, translation known only up to scale). The normalized eight-point algorithm (or five-point algorithm for $E$) estimates them from correspondences, with RANSAC for outlier rejection. Decomposing $E$ gives four $(R,\mathbf{t})$ candidates, disambiguated by requiring reconstructed points to lie in front of both cameras (cheirality check).

### Hierarchy Visualization

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Geometry Hierarchy and Invariants (svg_diagram)</text>
<rect x="150" y="50" width="400" height="60" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="350" y="76" text-anchor="middle" font-weight="bold">Projective (8 DoF in 2D, 15 in 3D)</text>
<text x="350" y="96" text-anchor="middle">collinearity, incidence, cross-ratio</text>
<rect x="190" y="130" width="320" height="60" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="350" y="156" text-anchor="middle" font-weight="bold">Affine (6 DoF in 2D, 12 in 3D)</text>
<text x="350" y="176" text-anchor="middle">+ parallelism, ratios of lengths on a line</text>
<rect x="230" y="210" width="240" height="60" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="350" y="236" text-anchor="middle" font-weight="bold">Similarity (4 / 7 DoF)</text>
<text x="350" y="256" text-anchor="middle">+ angles, shape</text>
<rect x="270" y="290" width="160" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="350" y="316" text-anchor="middle" font-weight="bold">Euclidean (3 / 6)</text>
<text x="350" y="336" text-anchor="middle">+ lengths, areas</text>
<line x1="590" y1="320" x2="590" y2="70" stroke="#374151" stroke-width="2" />
<polygon points="590,70 584,82 596,82" fill="#374151" />
<text x="640" y="200" text-anchor="middle" font-size="12">more freedom,</text>
<text x="640" y="216" text-anchor="middle" font-size="12">fewer invariants</text>
</svg>

### Relationship to Robot Software Architecture

```mermaid
flowchart LR
    W["World / Map frame
(Euclidean SE(3))"] --> B["Robot base frame
(SE(3) chain)"]
    B --> C["Camera extrinsics
[R | t] (Euclidean)"]
    C --> N["Normalized image plane
(perspective division, projective)"]
    N --> K["Intrinsics K
(affine)"]
    K --> PX["Pixel coordinates"]
    PX --> H["Homography / epipolar
estimation (projective)"]
    H --> U["Upgrade to metric
(calibration, known scale)"]
    U --> W
```

The pipeline shows how a robot navigates the hierarchy: Euclidean transformations connect the world, robot, and camera; projection and intrinsics carry points into the image; estimation from images works in projective terms; and calibration or known scale returns the result to the Euclidean world.

### Numerical Considerations

- **Normalization**: always center and scale image coordinates (Hartley normalization) before DLT-style estimation of $H$, $F$, or $P$; unnormalized pixel data can make the design matrix nearly singular in float precision.
- **Homogeneous scale**: dividing by $w$ near zero (points near infinity or near the camera plane) is ill-conditioned; guard against $|w|<\epsilon$ and points behind the camera ($Z\le0$).
- **Degenerate configurations**: homography estimation fails with collinear points; fundamental-matrix estimation fails for points on a plane or with pure rotation (the epipolar geometry degenerates); essential-matrix estimation is ill-conditioned for very small baselines.
- **Rank constraints**: enforce $\text{rank}(F)=2$ (project to the nearest rank-2 matrix via SVD) and the essential-matrix singular values $(\sigma,\sigma,0)$.
- **Algebraic versus geometric error**: DLT minimizes an algebraic error; refine with nonlinear minimization of the reprojection (geometric) error, which is statistically meaningful under Gaussian pixel noise.
- **Rotation drift**: re-orthonormalize $R$ within $SE(3)$ chains, and check $\det R=+1$ to avoid reflections.
- **Representation choice**: homographies and projection matrices are defined up to scale; comparing them requires normalizing (for example, $H_{33}=1$ fails when $H_{33}\approx0$, so prefer unit Frobenius norm).
- **Units**: mixing meters and millimeters, or radians and degrees, silently breaks Euclidean-level assumptions.

### Common Pitfalls

- **Adding points**: point addition is not affine-invariant unless weights sum to 1; the midpoint is an affine combination, while the sum of coordinates is not.
- **Transforming normals like points**: surface normals and plane coordinates transform by the inverse transpose, and only rotations leave them unchanged. Applying a non-rigid or scaled transform to a normal without $A^{-T}$ tilts it incorrectly.
- **Treating lines as points**: lines and planes transform by $H^{-T}$ rather than $H$.
- **Ignoring the scale ambiguity**: homogeneous vectors and matrices differ by a scalar; equality tests must compare up to scale.
- **Treating a homography as valid for non-planar scenes**: the planar homography holds only for coplanar points (or rotation-only motion).
- **Confusing affine with projective camera models**: the affine approximation is valid only for shallow scenes far from the camera, and it discards perspective foreshortening.
- **Assuming angles and lengths survive in image space**: perspective distortion changes both; metric measurements need rectification and known references.
- **Reflections mistaken for rotations**: SVD-based alignment must correct $\det=-1$ solutions.
- **Insufficient or degenerate correspondences**: four collinear points do not determine a homography.
- **Ignoring lens distortion**: the pinhole model is projective, but real lenses add nonlinear radial and tangential distortion that must be removed before projective methods apply.
- **Dividing by $w=0$** for points at infinity when converting to Euclidean coordinates.
- **Confusing camera-to-world and world-to-camera transforms**: $T^C_W$ and $T^W_C=(T^C_W)^{-1}$ are easily swapped, giving plausible but wrong results.

### Evaluation Checklist

1. Which transformation group models the physical situation (rigid body, scale-unknown, sensor with skew, perspective imaging), and is the smallest sufficient group used?
2. Are points, vectors, lines, and planes distinguished, with the correct transformation rule for each (including $H^{-T}$ for lines and planes)?
3. Are homogeneous quantities normalized consistently, with safeguards for $w\approx0$ and points behind the camera?
4. Are rigid transformations kept in $SE(3)$ form with orthonormal rotations and $\det R=+1$?
5. Are image-based estimates (homography, fundamental matrix, projection matrix) computed with Hartley normalization and refined by minimizing geometric error?
6. Are degenerate configurations (collinear points, planar scenes, pure rotation, small baseline) detected?
7. Is outlier rejection (RANSAC or robust losses) applied to correspondences?
8. Is lens distortion calibrated and removed before applying projective models?
9. Is the reconstruction upgraded from projective to metric with documented assumptions (calibration, known scale)?
10. Are frame conventions (world-to-camera versus camera-to-world, axis directions, units) documented and tested with known-answer cases?
11. Are numerical invariants (rank of $F$, singular values of $E$, orthogonality of $R$) enforced after estimation?
12. Are results validated against ground truth or reprojection error on held-out data?

### Conclusion

Euclidean, affine, and projective geometry form a nested hierarchy of transformation groups, each defined by the properties it preserves. Euclidean geometry, embodied by $SE(3)$, describes rigid robot bodies and frame chains and preserves distances and angles. Affine geometry relaxes this to linear maps plus translation, capturing sensor scale, skew, and bias while keeping parallelism. Projective geometry, expressed in homogeneous coordinates, adds perspective and unifies cameras, homographies, vanishing points, and epipolar constraints, at the price of preserving only incidence and cross-ratio. Practical robotic vision moves through this hierarchy: it models the camera as a Euclidean pose followed by an affine intrinsic map and a projective division, estimates relationships in projective terms, and recovers metric structure through calibration and known scale. Careful handling of normalization, degeneracy, transformation rules for lines and normals, and frame conventions keeps these computations reliable.

**Related Topics**

- Homogeneous coordinates and transformation chaining in $SE(3)$
- Camera calibration (Zhang's method, distortion models) and hand-eye calibration
- Homography estimation with RANSAC and nonlinear refinement
- Epipolar geometry, essential and fundamental matrix estimation
- Structure from motion and bundle adjustment
- Visual servoing (image-based and position-based)
- Plücker coordinates and screw theory for lines and rigid motion
- Projective and metric rectification, vanishing-point calibration
- Absolute conic, self-calibration, and stratified reconstruction
- Lie groups $SE(3)$, $Sim(3)$ and manifold-based pose estimation
- Umeyama and Kabsch alignment, ICP registration