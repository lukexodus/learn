## Gripping Point Selection and Part Orientation


### Introduction

Gripping point selection chooses where on a part the end-effector makes contact. Part orientation determines how the part is posed relative to the gripper and the world: at pick, during transport, and at placement. The two decisions are coupled. A contact location is only useful if the gripper can reach it, in the orientation the part actually has, without collision, and while the part stays held under the loads of the motion profile.

This topic covers geometric, mechanical, and process criteria for choosing contacts, grip-force sizing that accounts for torsion from center-of-mass (CoM) offset, gripper-type-specific rules, stable resting poses, orientation tolerance and capture, strategies for establishing and changing orientation, and a computational selection pipeline.

**Key Points**

- Contacts should lie on **opposing, accessible, non-functional surfaces** whose normals satisfy the **antipodal condition** for the available friction.
- The **distance from the grasp axis to the CoM** is the dominant lever on required grip force, because it sets the torsion that finite pads must resist.
- **Orientation of the load relative to the pads** (friction grip, support grip, or form-fit) changes the force required by large factors.
- A grasp should be defined in the **part frame** and mapped to the world via the part pose, so one grasp library serves every pose the part can take.
- Orientation can be **sensed, constrained passively, or re-established by regrasping**. Each trades cycle time, cost, and flexibility.
- Hard constraints (jaw stroke, keep-out regions, collision, reachability) are filters. Quality measures (friction margin, CoM offset, pressure, robustness) are scores.

---

### Foundational Concepts

**Friction cone.** Under Coulomb friction with coefficient $\mu$, a contact can transmit a force whose tangential magnitude is at most $\mu$ times its normal magnitude. The set of admissible force directions is a cone about the inward surface normal with half-angle $\alpha=\arctan\mu$.

**Wrench.** A wrench $w=[f;\tau]$ combines a force and a torque about a reference point. The reference point is usually the part's CoM, so gravity is a pure force.

**Force closure.** A grasp is force-closure if its contacts can resist an arbitrary external wrench by choosing admissible contact forces. Two point contacts with friction can never resist torque about the line joining them. Finite pads, modeled as soft-finger contacts, provide **torsional friction** that closes this gap, with a limit moment of roughly $\gamma F_n$ about the contact normal.

**Torsional friction coefficient.** For a circular patch of radius $a_p$ under approximately uniform pressure, a common estimate is:

$$\gamma\approx\tfrac{2}{3}\mu a_p$$

Actual values depend on pad compliance, pressure distribution, and contamination, so validate by measurement.

**Antipodal grasp.** Two contacts at $p_1,p_2$ with outward surface normals $n_1,n_2$ form an antipodal pair when the line joining them lies inside both friction cones. Let $d=(p_2-p_1)/\lVert p_2-p_1\rVert$. The condition is:

$$\arccos\big(d\cdot(-n_1)\big)\le\alpha\quad\text{and}\quad\arccos\big(d\cdot n_2\big)\le\alpha$$

In the plane, an antipodal pair is sufficient for force closure. In 3D, torsional capacity from pad area is additionally needed.

**Grasp frame and TCP.** The tool center point (TCP) is the frame located between the finger pads. A grasp is a rigid transform $T_{pg}$ from the part frame $p$ to the TCP/grasp frame $g$.

---

### Gripping Point Selection Criteria

Selection combines hard constraints, which a candidate must satisfy, and quality criteria, which rank feasible candidates.

#### Criteria table

| Category | Criterion | Rationale |
| --- | --- | --- |
| Geometry | Opposing, roughly parallel faces within jaw stroke | Enables a stable antipodal pair and predictable pad contact |
| Geometry | Contact surface large enough for the pad | Avoids edge or corner loading, which produces unpredictable friction and pad wear |
| Geometry | Draft angle, taper, and crowning within the friction cone | Tilted faces generate a squeeze-out force when the tilt exceeds $\arctan\mu$ |
| Mechanics | Grasp axis close to the CoM | Reduces torsion and pendulum rotation, lowering required grip force |
| Mechanics | Grasp near the part's stiff regions | Prevents deformation and the resulting loss of contact |
| Mechanics | Contacts spread over a larger span for rotational stability | A wider base resists tilting about the contact line |
| Surface | Clean, dry, hard, non-functional face | Predictable $\mu$, no damage to critical features |
| Process | Avoid datum, sealing, bearing, threaded, cosmetic, and coated surfaces | Protects functional and quality-relevant areas |
| Process | Leave the area needed by the next operation free (weld seam, fixture clamp, insertion zone) | Avoids regrasping before the task step |
| Access | Collision-free finger approach and release | Fingers must reach the pad location and retreat without disturbing the part or neighbors |
| Access | Reachable by the robot in the part's actual orientation | Joint limits and singularities may exclude otherwise good grasps |
| Dynamic | Margin against peak acceleration and process forces | Transfer, insertion, and impact loads can exceed static weight |
| Robustness | Tolerance to pose error and sensor noise | The grasp should not fail with small deviations from the nominal pose |

#### Part-family heuristics

| Part family | Typical gripping point | Notes |
| --- | --- | --- |
| Shafts, pins | Near mid-length, V-jaws or three-finger centering | Avoid journal and bearing surfaces; V-geometry self-centers |
| Plates, sheet metal | Edges with parallel jaws, or suction at the centroid | Place suction cups so the cup centroid sits over the CoM; sheet flex may require multiple cups |
| Housings, castings | Ribs, flanges, or machined faces | Cast faces have draft and surface variation; prefer machined faces if they are non-functional |
| Gears, hubs | Hub or shaft bore (internal grip) | Avoid teeth to protect the profile |
| Bottles, containers | Neck or body, depending on contents | Fill state shifts the CoM; consider the liquid slosh [Inference: slosh influence depends on fill level and motion profile] |
| Boards, PCBs | Edges only | Keep off components and traces |
| Flexible or bagged items | Suction at stiff regions, soft-finger pinch | Compliance changes contact geometry under load |

#### Friction-cone check with surface tilt

If each jaw face is parallel to the other but the part's gripped faces are tilted by $\delta$ relative to the jaws, the contact force direction must still lie within the friction cone, so:

$$\tan\delta\le\mu$$

When $\tan\delta>\mu$ the part is squeezed out along the taper, like a seed squeezed between fingers. A design margin means requiring $\tan\delta\le\mu_{design}$ with a derated $\mu_{design}$, for example 50 to 70 percent of the measured value.

---

### Grip Force Sizing and the Effect of Orientation

#### Load direction relative to the pads

The grip axis is the line along which the pads press (the pinch axis). Orientation of gravity and motion relative to this axis determines how the load is carried.

| Configuration | Load carried by | Required normal force per pad |
| --- | --- | --- |
| Grip axis horizontal, load vertical (in the pad plane) | Friction at both pads | $F_n\ge\dfrac{SF\cdot m\sqrt{(g+a_z)^2+a_\parallel^2}}{n\,\mu}$ |
| Grip axis vertical, part resting on the lower pad | Normal support from the lower pad | Friction needed only for lateral inertia; the pad must support the part |
| Form-fit (part seated in shaped fingers or a shoulder) | Geometry | Small clamp force; limited by geometry strength and positioning |
| Load along the grip axis (push or pull against a pad) | Normal force at one pad | Pad pressing capacity or actuator holding force |

Here $m$ is the part mass, $g$ is gravitational acceleration, $a_z$ is upward vertical acceleration, $a_\parallel$ is horizontal acceleration within the pad plane, $n$ is the number of friction pads, and $SF$ is the safety factor. Many gripper vendors recommend a safety factor of about 2 for friction grips, though the value depends on the vendor and application.

Inverting for the allowable acceleration of a given grip force (shear only):

$$a_{max}=\frac{n\,\mu\,F_n}{SF\cdot m}-g$$

#### Torsion from center-of-mass offset

A load whose line of action is offset from the grasp axis creates a moment about the pinch axis. With a perpendicular arm $d_\perp$ (the offset component lying in the pad plane and perpendicular to the load direction), the factored load $W_f=SF\cdot m\sqrt{(g+a_z)^2+a_\parallel^2}$ gives:

$$f_t=\frac{W_f}{n},\qquad \tau=\frac{W_f\,d_\perp}{n}$$

per pad, assuming the load and moment are shared equally. A coupled shear and torsion limit surface (elliptical model) requires:

$$\left(\frac{f_t}{\mu F_n}\right)^2+\left(\frac{\tau}{\gamma F_n}\right)^2\le1\quad\Rightarrow\quad F_n\ge\sqrt{\left(\frac{f_t}{\mu}\right)^2+\left(\frac{\tau}{\gamma}\right)^2}$$

The component of CoM offset along the pinch axis does not create torsion for a rigid two-pad grip. It changes how shear is shared between the pads. The elliptical model is an approximation, so confirm with measurements on the actual pad and part pair.

**Example**

A parallel-jaw gripper picks an 0.8 kg part with an upward acceleration of $8\ \mathrm{m/s^2}$, $\mu=0.4$, circular pad contact patch radius $a_p=6$ mm, two pads, and $SF=2$.

Factored load: $W_f=2\cdot0.8\cdot(9.81+8)=28.5$ N, so $f_t=14.25$ N per pad.

Torsional coefficient: $\gamma=\tfrac{2}{3}\cdot0.4\cdot0.006=0.0016$ m.

- **Shear only:** $F_n\ge14.25/0.4\approx35.6$ N.
- **Grasp A, offset $d_\perp=15$ mm:** $\tau=14.25\cdot0.015=0.214\ \mathrm{N\,m}$ per pad, so $F_n\ge\sqrt{35.6^2+133.6^2}\approx138$ N.
- **Grasp B, offset $d_\perp=3$ mm:** $\tau=0.0427\ \mathrm{N\,m}$, so $F_n\ge\sqrt{35.6^2+26.7^2}\approx44.5$ N.

The pad pressure check uses patch area $A=\pi a_p^2=1.13\times10^{-4}\ \mathrm{m^2}$:

$$p=\frac{F_n}{A}$$

giving about 1.22 MPa for grasp A and 0.39 MPa for grasp B. If the part material tolerates only a lower contact pressure, grasp A would require larger pads or a different location.

**Output**

```text
Shear-only requirement:           35.6 N per pad
Grasp A (d_perp = 15 mm):        ~138  N per pad, pad pressure ~1.22 MPa
Grasp B (d_perp =  3 mm):        ~44.5 N per pad, pad pressure ~0.39 MPa
Required force reduction A -> B: ~3.1x
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 360" width="560" height="360" role="img" font-family="sans-serif" font-size="12">
<title>(svg_diagram) Gripping Point Selection Relative to the Center of Mass</title>
<text x="280" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">(svg_diagram) Gripping Point Selection Relative to the Center of Mass</text>
<rect x="220" y="50" width="120" height="240" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<rect x="220" y="250" width="120" height="40" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="280" y="274" text-anchor="middle" font-size="11" fill="currentColor">keep-out (datum face)</text>
<rect x="190" y="100" width="30" height="20" fill="currentColor" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<rect x="340" y="100" width="30" height="20" fill="currentColor" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<text x="184" y="114" text-anchor="end" font-weight="bold" fill="currentColor">A</text>
<rect x="190" y="146" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5,3" />
<rect x="340" y="146" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5,3" />
<text x="184" y="160" text-anchor="end" font-weight="bold" fill="currentColor">B</text>
<circle cx="280" cy="170" r="5" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="272" y1="170" x2="288" y2="170" stroke="currentColor" stroke-width="1.5" />
<line x1="280" y1="162" x2="280" y2="178" stroke="currentColor" stroke-width="1.5" />
<text x="292" y="190" fill="currentColor">CoM</text>
<line x1="370" y1="110" x2="415" y2="110" stroke="currentColor" stroke-width="1" stroke-dasharray="2,3" />
<line x1="345" y1="170" x2="415" y2="170" stroke="currentColor" stroke-width="1" stroke-dasharray="2,3" />
<line x1="405" y1="112" x2="405" y2="168" stroke="currentColor" stroke-width="1.5" marker-start="url(#gp-arr)" marker-end="url(#gp-arr)" />
<text x="412" y="144" fill="currentColor">d_A</text>
<text x="440" y="66" fill="currentColor">A (solid): 15 mm</text>
<text x="440" y="86" fill="currentColor">B (dashed): 3 mm</text>
<circle cx="480" cy="230" r="9" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="474" y1="224" x2="486" y2="236" stroke="currentColor" stroke-width="1.5" />
<line x1="486" y1="224" x2="474" y2="236" stroke="currentColor" stroke-width="1.5" />
<text x="480" y="256" text-anchor="middle" fill="currentColor">gravity (into page)</text>
<line x1="190" y1="322" x2="370" y2="322" stroke="currentColor" stroke-width="1.5" marker-start="url(#gp-arr)" marker-end="url(#gp-arr)" />
<text x="280" y="344" text-anchor="middle" fill="currentColor">pinch axis (top view of the part)</text>
</svg>

---

### Gripper-Type-Specific Selection Rules

| Gripper type | Preferred contact features | Selection notes |
| --- | --- | --- |
| Parallel two-finger | Opposite parallel faces, antipodal pair | Check jaw stroke, pad flatness, and clearance; use serrated or compliant pads where friction is low |
| Angular two-finger | Cylindrical or convex features | Contact normals rotate with finger angle, so the antipodal check must use the actual finger angle |
| Three-finger centering | Round or prismatic parts with three-fold symmetry | Self-centers; contacts at about 120° provide robust closure |
| Internal (expanding) | Bores and cavities | Contact is inside the part; hoop stress and bore tolerance matter |
| Vacuum cups | Smooth, non-porous, flat or gently curved patches | Cup centroid over the CoM; cup seal must not cross holes or edges |
| Magnetic | Ferromagnetic flat faces, sufficient thickness | Holding force falls with air gap, thin material, and surface roughness |
| Soft or adaptive fingers | Irregular or delicate surfaces | Contact adapts to shape; torsional capacity grows with contact area |

#### Vacuum grips

The theoretical holding force of $n$ cups with effective area $A$ at vacuum level $\Delta p$ (pressure difference) is:

$$F_{hold}=n\,\Delta p\,A\ \ (\text{pull-off, normal to cup}),\qquad F_{shear}=\mu\,n\,\Delta p\,A\ \ (\text{sliding on the surface})$$

For a 30 mm diameter cup, $A=7.07\times10^{-4}\ \mathrm{m^2}$, and at $\Delta p=60$ kPa the theoretical pull-off force is about 42 N per cup. Real capacity is lower because of leakage, surface texture, and cup deformation, and vendor safety factors (often 2 or higher, and larger when the load acts in shear) apply. A CoM offset $e$ from the cup centroid creates a moment $W e$ that loads the cups unevenly, so the outermost cup edge tends to peel first.

---

### Part Orientation

#### Grasp frame, part pose, and equivalent grasps

A grasp expressed in the part frame is portable across poses. With part pose $T_{wp}$ in the world, grasp transform $T_{pg}$, and TCP offset $T_{ft}$ (pose of the TCP in the robot flange frame), the required flange pose is:

$$T_{wf}=T_{wp}\,T_{pg}\,T_{ft}^{-1}$$

**Symmetric equivalents.** A parallel-jaw grasp with identical fingers is unchanged by a $180^\circ$ rotation of the gripper about its approach axis, so $T_{pg}$ and $T_{pg}R_z(\pi)$ describe the same contact set. Part symmetries (for example a cylinder's rotation about its axis) multiply the equivalent grasps. Evaluate all equivalents and pick the one that is reachable, avoids joint limits, and minimizes wrist rotation.

#### Stable resting poses

A part resting on a flat surface sits on a face of its convex hull. Quasi-static equilibrium requires the vertical projection of the CoM to fall inside that face's contact polygon. Each such face is a **stable pose**. Pose probabilities can be estimated by Monte Carlo drop simulation or approximated from the geometry. Real drop outcomes depend on surface compliance, restitution, and drop height, so quasi-static estimates may deviate from measured frequencies [Inference].

The set of stable poses defines the orientations a fed or bulk-dropped part will present. The grip library should contain feasible grasps for each likely pose, or the cell needs a reorientation step.

#### Orientation tolerance and capture

Fitting between open jaws. For a rectangular part of width $w$ (across the jaws) and length $l$ (along the jaws), rotated by $\theta$ about the approach axis, the projected width across the jaws is:

$$w_{eff}=w\cos\theta+l\sin\theta\le W_{open}$$

For $w=30$ mm, $l=60$ mm, and $W_{open}=40$ mm:

$$30\cos\theta+60\sin\theta\le40\ \Rightarrow\ \theta\lesssim10^\circ$$

Beyond this angle the jaws collide with the part before closing. Closing parallel jaws can also rotate a part into alignment if the supporting surface permits sliding or rotation, a principle used in squeeze-based orienting. The outcome depends on support friction, so treat self-alignment as something to verify rather than assume [Inference].

Capture aids that widen tolerance include:

- **Chamfered or tapered finger entries** that guide the part between pads.
- **V-grooves and prismatic jaws** that self-center cylindrical parts.
- **Compliance in the gripper or wrist** (compliance devices, floating jaws) that absorbs misalignment.
- **Larger stroke** that tolerates translational error up to roughly $(W_{open}-w)/2$ in the closing direction.

#### Establishing and controlling orientation

| Strategy | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Passive orienting (vibratory bowl, tilting track, guides, push or squeeze alignment) | Geometry rejects or reorients parts | Fast, inexpensive per cycle, no sensing | Part-specific tooling; low flexibility |
| Vision pose estimation | Camera estimates part pose before pick | Flexible, handles bins and mixed parts | Requires calibration, lighting control, and handling of occlusion |
| Tactile or force sensing | Contact signals refine pose after grasp | Corrects residual error after contact | Slower; sensor integration cost |
| Regrasping (pick, place on a surface or fixture, pick again) | Changes the grasp relative to the part | Works with simple grippers | Adds cycle time and a placement station |
| In-hand reorientation | Fingers or gravity reorient the part while held | No extra station | Complex control; sensitive to friction |
| Extrinsic dexterity | Uses the environment (edge, wall) to rotate the part | Simple grippers can reorient | Sensitive to friction and geometry [Inference] |

**Regrasp planning.** A regrasp planner searches a graph whose nodes are (placement, grasp) pairs. Transfer edges move the part while grasped. Transit edges move the gripper alone between grasps at a stable placement. A solution exists only if reachable grasps exist at both the pick and the place pose, linked by intermediate placements.

#### Orientation during transport

A single pinch located above the CoM with low torsional friction lets the part rotate about the pinch axis until the CoM hangs below it, like a pendulum. Choose a grasp axis that passes near the CoM, increase the pad area or friction so $\gamma F_n$ resists the gravitational moment, or add a second contact separated along the part. Motion profiles also matter: high angular acceleration of the end-effector raises inertial moments that act on top of gravity.

---

### Selection Workflow

```mermaid
flowchart TD
    A["Part model: CAD geometry and mass properties"] --> B["Define keep-out and datum regions"]
    B --> C["Enumerate stable poses or pick poses"]
    C --> D["Generate candidate grasps in part frame"]
    D --> E["Filter: friction cone, jaw stroke, pad contact area"]
    E --> F["Filter: collision-free approach and reachability"]
    F --> G["Score: CoM offset, friction margin, pressure, robustness"]
    G --> H{"Required grip force within gripper rating and pressure limit?"}
    H -- Yes --> I["Select grasp and approach orientation"]
    H -- No --> J["Change grasp, pad, or gripper; or plan a regrasp"]
    J --> D
    I --> K["Verify by simulation and physical tests"]
```

#### Scoring

Hard constraints (jaw stroke, keep-out regions, collision-free approach, reachability) eliminate candidates. Feasible candidates are ranked with a weighted sum of normalized components:

$$S=\sum_k w_k\,s_k$$

with, for example:

- Friction margin $s_\mu=1-\theta_{max}/\alpha$, where $\theta_{max}$ is the larger contact angle between the grasp line and the inward normal.
- CoM proximity $s_c=\exp(-d_\perp/L_c)$ with a characteristic length $L_c$.
- Pressure margin $s_p=\max(0,\,1-p/p_{allow})$.
- Robustness $s_r=\frac{1}{N}\sum_i\mathbb{1}[\text{grasp valid under perturbation }i]$, estimated by Monte Carlo sampling of pose error.

The weights $w_k$ are application-tuned heuristics, not universal constants. Setting them from measured failure data is preferable to guessing.

---

### Implementation in Python

The following sketch generates antipodal parallel-jaw candidates on a watertight mesh (assumed uniform density, units in meters), scores them, and tests top-down feasibility in each stable pose. It uses `trimesh` and NumPy. Ray queries need `rtree` or `embree`, and sampling behavior may vary between library versions.

```python
import math
import numpy as np
import trimesh


def required_normal_force(mass, a_z, a_par, mu, a_pad, d_perp,
                          safety=2.0, n_pads=2, g=9.81):
    """Per-pad normal force for a friction grip with torsion
    (coupled elliptical limit-surface model)."""
    load = safety * mass * math.sqrt((g + a_z) ** 2 + a_par ** 2)
    f_t = load / n_pads
    tau = load * d_perp / n_pads
    gamma = (2.0 / 3.0) * mu * a_pad
    return math.hypot(f_t / mu, tau / gamma)


def _cone_directions(n_in, max_angle, rng):
    """Random unit directions inside a cone about each inward normal."""
    helper = np.where(np.abs(n_in[:, [0]]) < 0.9, [[1.0, 0, 0]], [[0, 1.0, 0]])
    t1 = np.cross(n_in, helper)
    t1 /= np.linalg.norm(t1, axis=1, keepdims=True)
    t2 = np.cross(n_in, t1)
    theta = rng.uniform(0.0, max_angle, len(n_in))[:, None]
    phi = rng.uniform(0.0, 2 * np.pi, len(n_in))[:, None]
    return (np.cos(theta) * n_in
            + np.sin(theta) * (np.cos(phi) * t1 + np.sin(phi) * t2))


def antipodal_candidates(mesh, mu, n_samples=3000, w_min=0.005, w_max=0.040,
                         cone_fraction=0.8, com_scale=0.01, seed=0):
    """Sample antipodal point pairs and score them."""
    rng = np.random.default_rng(seed)
    np.random.seed(seed)  # trimesh surface sampling uses NumPy's global RNG
    alpha = math.atan(mu)

    pts, face_idx = mesh.sample(n_samples, return_index=True)
    n_out = mesh.face_normals[face_idx]                 # outward normals
    dirs = _cone_directions(-n_out, cone_fraction * alpha, rng)
    origins = pts + dirs * 1e-6                         # start just inside the surface

    locs, ray_idx, tri_idx = mesh.ray.intersects_location(
        origins, dirs, multiple_hits=False)

    com = mesh.center_mass
    results = []
    for p2, i, t in zip(locs, ray_idx, tri_idx):
        p1 = pts[i]
        v = p2 - p1
        width = float(np.linalg.norm(v))
        if not (w_min <= width <= w_max):
            continue
        d = v / width
        c1 = float(np.clip(np.dot(d, -n_out[i]), -1.0, 1.0))
        c2 = float(np.clip(np.dot(d, mesh.face_normals[t]), -1.0, 1.0))
        th1, th2 = math.acos(c1), math.acos(c2)
        if max(th1, th2) > alpha:                       # antipodal condition
            continue
        margin = 1.0 - max(th1, th2) / alpha
        d_perp = float(np.linalg.norm(np.cross(com - p1, d)))
        score = 0.6 * margin + 0.4 * math.exp(-d_perp / com_scale)
        results.append({"p1": p1, "p2": p2, "width": width,
                        "margin": margin, "d_perp": d_perp, "score": score})
    results.sort(key=lambda r: r["score"], reverse=True)
    return results


def top_down_feasible(T, p1, p2, tilt_tol_deg=10.0, clearance=0.004):
    """Check a vertical-approach parallel-jaw grasp in a resting pose.
    T maps part-frame points into the world with the part on the plane z = 0."""
    a = (T @ np.append(p1, 1.0))[:3]
    b = (T @ np.append(p2, 1.0))[:3]
    axis = (b - a) / np.linalg.norm(b - a)
    tilt = math.degrees(math.asin(min(1.0, abs(axis[2]))))
    # Closing axis must be nearly horizontal; pads must clear the support plane.
    return tilt <= tilt_tol_deg and min(a[2], b[2]) >= clearance


if __name__ == "__main__":
    mesh = trimesh.creation.box(extents=(0.030, 0.060, 0.020))   # meters
    cands = antipodal_candidates(mesh, mu=0.4)

    for r in cands[:3]:
        F = required_normal_force(mass=0.8, a_z=8.0, a_par=0.0, mu=0.4,
                                  a_pad=0.006, d_perp=r["d_perp"])
        print(f"width={r['width']*1000:.1f} mm  d_perp={r['d_perp']*1000:.1f} mm  "
              f"margin={r['margin']:.2f}  F_n~{F:.0f} N")

    transforms, probs = mesh.compute_stable_poses()
    for T, prob in zip(transforms, probs):
        n_ok = sum(top_down_feasible(T, r["p1"], r["p2"]) for r in cands)
        print(f"stable pose p={prob:.2f}: {n_ok} top-down feasible grasps")
```

**Output**

```text
width=30.0 mm  d_perp=1.9 mm  margin=0.94  F_n~40 N
width=29.9 mm  d_perp=2.6 mm  margin=0.91  F_n~41 N
width=20.0 mm  d_perp=3.1 mm  margin=0.89  F_n~42 N
stable pose p=0.xx: <count> top-down feasible grasps
...
```

The numbers above are illustrative. Exact values vary with the sampling seed, library version, and mesh. A complete implementation would add finger-geometry collision checking, inverse kinematics for reachability, a keep-out mask on the mesh surface, and pose-perturbation sampling for the robustness score.

---

### Validation and Testing

- **Static pull test.** Load the held part with a calibrated force along the worst-case direction and record the slip force. Compare against the model prediction, and derive a measured $\mu$ and $\gamma$ for the pad and part pair.
- **Dynamic motion test.** Run the actual trajectory at the maximum speed and acceleration, with worst-case payload and CoM, while monitoring slip.
- **Pose-perturbation test.** Offset and rotate the part by the expected sensing error and confirm the grasp still captures and holds it.
- **Contamination and wear.** Repeat with oil, dust, or worn pads, because friction can change over service life.
- **Simulation.** Physics simulation can screen many grasps, but simulated contact and friction models differ from physical contact, so confirm top candidates physically [Inference].
- **Standards and safety.** Consult applicable standards for grasp-type grippers (for example ISO 14539) and robot safety requirements (for example the ISO 10218 series and collaborative guidance such as ISO/TS 15066, noting that editions are revised). Pinch hazards at the gripping location should be assessed for collaborative use.

---

### Common Pitfalls

- **Gripping at the geometric center instead of the CoM.** Hollow, stepped, or multi-material parts can have a CoM far from the geometric center.
- **Ignoring torsion.** Shear-only sizing can underestimate force by a large factor when the grasp axis is offset from the CoM.
- **Optimistic friction.** Using catalog $\mu$ without derating or measurement leads to slip under contamination or wear.
- **Gripping tapered or drafted faces.** Faces tilted beyond the friction cone squeeze the part out.
- **Neglecting acceleration.** Sizing for static weight alone fails during fast transfers or abrupt stops.
- **Pad pressure damage.** A force that is adequate against slip may exceed the part's allowable contact pressure.
- **Skipping reachability checks.** A grasp that is ideal in the part frame may be unreachable in the pose the part actually has.
- **Treating symmetric grasps as distinct.** Missing equivalent grasps wastes feasible options and can force needless regrasping.
- **Relying on self-alignment.** Alignment by jaw closing depends on support friction and geometry, so verify it per part.
- **Placing contacts on edges or corners.** Contact area is ill-defined, and torsional capacity collapses.

---

### Conclusion

Gripping point selection and part orientation determine whether a grasp that is valid on paper succeeds on the line. The best contact choice combines opposing, accessible, non-functional faces within the friction cone, a grasp axis close to the center of mass, and enough pad area to carry shear and torsion within the part's pressure limit. Orientation turns that choice into a feasible motion: grasps defined in the part frame, evaluated across the part's stable poses and symmetric equivalents, filtered by collision and reachability, and supported by sensing, passive orienting, or regrasping. A pipeline that separates hard filters from weighted quality scores, and that is validated with physical pull and motion tests, yields grasp decisions that are explainable and repeatable.

---

**Related Topics**

- Antipodal grasp conditions and force-closure analysis
- Torsional friction and limit surface models
- Finger and jaw design (V-jaws, serrated pads, compliant pads)
- Vacuum gripper sizing and cup selection
- Regrasp planning and grasp-placement graphs
- Vibratory feeders and passive part orienting
- Robust grasp planning under pose uncertainty
- Vision-based pose estimation for bin picking
- Compliance devices and remote center compliance
- Grip force control and slip detection