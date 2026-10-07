## Payload and Center of Gravity Identification Procedures

### Overview

**Payload identification** determines the mass properties of everything the robot carries beyond its own mechanical interface: the **mass**, the **center of gravity (COG)**, and the **rotational inertia**. The **flange frame** (mechanical interface frame) is a coordinate frame at the center of the robot's mounting flange, and payload data is normally expressed relative to it or to a tool frame fixed to it.

The controller's dynamic model uses these values for:

- **Gravity compensation and torque feedforward:** accurate motor torque commands during motion.
- **Trajectory planning:** acceleration and speed limits derived from the load.
- **Collision and contact detection:** thresholds on the difference between expected and measured joint torque.
- **Hand guiding and free-drive:** the arm must hold its pose when released.
- **Force-controlled processes:** gravity compensation of a force/torque sensor.
- **Life and overload protection:** wrist torque and inertia limits.

A payload has up to three layers, and each needs its own data or a combined set:

- **Tool load:** gripper, welding torch, spindle, adapter plates, tool changer, and the dress pack (cables and hoses) it carries.
- **Workpiece load:** the part held, which may change during the cycle.
- **Additional (arm-mounted) load:** equipment on the forearm or upper arm, such as a wire feeder. Controllers usually take this as separate data tied to a specific axis.

### Parameters

| Parameter | Symbol | Typical units | Main effect if wrong |
| --- | --- | --- | --- |
| Mass | $m$ | kg | Gravity compensation error, wrong feedforward, false or missed collision detection, sag in hand guiding |
| COG position | $c = (c_x, c_y, c_z)$ | mm, cm, or m (vendor dependent) | Pose-dependent static torque error, strongest on wrist axes |
| Inertia tensor about the COG | $I_{xx}, I_{yy}, I_{zz}$, products | kg·m² (some controllers use kgf·cm·s²) | Wrist overshoot and vibration at high acceleration, wrong acceleration limiting |
| Inertia axis orientation | Euler angles or quaternion | degrees or unitless | Same as inertia |

The effect of a mass error grows with the lever arm. A 0.5 kg error with a 0.6 m horizontal lever arm produces an error of $0.5 \times 9.81 \times 0.6 \approx 2.94$ N·m at the joint that supports it.

### Mathematical Model

**Rigid-body load model.** Let $a$ be the linear acceleration of the flange origin, $\omega$ and $\dot\omega$ the angular velocity and acceleration of the flange, and $g$ the gravity vector, all expressed in the flange frame. Let $I_O$ be the load inertia tensor about the flange origin. The wrench the flange applies to the load is:

$$f = m(a - g) + \dot\omega \times (mc) + \omega \times (\omega \times (mc))$$



$$n = I_O\,\dot\omega + \omega \times (I_O\,\omega) + (mc) \times (a - g)$$

**Linear-in-parameters form.** Both equations are linear in the ten inertial parameters, so the wrench can be written as $w = Y\,\phi$ with:

$$\phi = \begin{bmatrix} m & mc_x & mc_y & mc_z & I_{xx} & I_{xy} & I_{xz} & I_{yy} & I_{yz} & I_{zz} \end{bmatrix}^{T}$$

$Y$ is a $6 \times 10$ regressor built from the measured motion, and $I_{xx}, \dots, I_{zz}$ are elements of $I_O$.

**Static special case.** When the flange is stationary ($a = \omega = \dot\omega = 0$):

$$f = -m\,g, \qquad n = g \times (mc) = [g]_\times (mc)$$

where $[g]_\times$ is the skew-symmetric (cross-product) matrix of $g$. Only four parameters, $m$ and $mc$, are observable from static data. The stacked block for one pose is:

$$A_i = \begin{bmatrix} -g_i & 0_{3\times 3} \\ 0_{3\times 1} & [g_i]_\times \end{bmatrix}, \qquad w_i = A_i \begin{bmatrix} m \\ mc \end{bmatrix}$$

**Observability.**

- $[g]_\times$ has rank 2 and its null space lies along $g$. One orientation cannot reveal the component of $c$ along gravity.
- Each pose therefore needs a different gravity direction in the flange frame. Without sensor bias, two non-parallel directions suffice in theory.
- If sensor offsets (bias) are estimated too, at least three distinct orientations are needed. Practical sets use 6 to 12 poses, such as the flange pointing along $\pm x$, $\pm y$, $\pm z$ plus intermediate tilts.
- Inertia terms require angular acceleration. Static or very slow data cannot identify them.

**Parallel-axis theorem.** To convert inertia about the COG ($I_C$) to inertia about the flange origin, and back:

$$I_O = I_C + m\left(\lVert c\rVert^2 I_3 - c\,c^{T}\right), \qquad I_C = I_O - m\left(\lVert c\rVert^2 I_3 - c\,c^{T}\right)$$

If a component's inertia is given in a different frame, rotate it first: $I' = R\,I\,R^{T}$.

**Combining loads.** For components $k$ with mass $m_k$, COG $c_k$, and inertia $I_{C,k}$, all in the same frame:

$$m = \sum_k m_k, \qquad c = \frac{1}{m}\sum_k m_k\,c_k, \qquad I_O = \sum_k \left[I_{C,k} + m_k\left(\lVert c_k\rVert^2 I_3 - c_k c_k^{T}\right)\right]$$

**Joint-space mapping.** When only motor torques are available, the flange wrench maps to joint torque through the geometric Jacobian $J$ at the flange origin and the flange orientation $R$ in the base frame:

$$\tau = J^{T}\begin{bmatrix} R & 0 \\ 0 & R \end{bmatrix} w$$

**Worst-case static wrist moment and axis-6 inertia.** These feed the rated-capacity checks:

$$M_{max} = m\,g\,\lVert c\rVert, \qquad J_6 = I_{C,zz} + m\left(c_x^2 + c_y^2\right)$$

$J_6$ assumes the flange $z$ axis is the last rotation axis and the inertia axes are aligned with the flange frame.

### Payload Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" role="img" font-family="sans-serif" font-size="14">
<title>Payload Mass Properties in the Flange Frame (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" fill="currentColor" font-size="16" font-weight="bold">Payload Mass Properties in the Flange Frame (svg_diagram)</text>
<rect x="250" y="56" width="140" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<text x="240" y="72" text-anchor="end" fill="currentColor">Flange</text>
<rect x="270" y="84" width="100" height="166" fill="none" stroke="currentColor" stroke-width="2" />
<text x="320" y="268" text-anchor="middle" fill="currentColor">Tool and workpiece</text>
<circle cx="320" cy="80" r="4" fill="currentColor" />
<line x1="320" y1="80" x2="432" y2="80" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="440" y="84" text-anchor="start" fill="currentColor">x_f</text>
<line x1="320" y1="80" x2="320" y2="140" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="308" y="150" text-anchor="end" fill="currentColor">z_f</text>
<line x1="320" y1="80" x2="343" y2="162" stroke="currentColor" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#arrowhead)" />
<text x="338" y="118" text-anchor="start" fill="currentColor">c</text>
<circle cx="345" cy="170" r="6" fill="currentColor" />
<text x="385" y="174" text-anchor="start" fill="currentColor">COG (mass m)</text>
<line x1="345" y1="178" x2="345" y2="312" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="357" y="306" text-anchor="start" fill="currentColor">m g</text>
<text x="320" y="346" text-anchor="middle" fill="currentColor" font-size="12">Mass m, COG offset c, and inertia I are all expressed in the flange frame</text>
</svg>

### Identification Procedures

#### Preconditions (all methods)

1. **Mechanical integrity:** the tool, adapter, and workpiece must be rigidly fastened. A loose or sloshing load corrupts every identification method.
2. **Correct installation data:** the robot mounting orientation (floor, ceiling, wall, or tilted) must be configured, because the gravity direction in the base frame is part of the model.
3. **Warm-up:** run a representative program until motor temperature and friction stabilize. Friction changes with temperature, and joint-torque methods are sensitive to it.
4. **Realistic cabling:** route cables and hoses as in production. Cable forces are pose dependent and are not captured by a rigid-body model, so keep them from dominating the data [Inference].
5. **Clear workspace and reduced speed:** identification motions are unusual, so run them in a safe manual or test mode.
6. **Frame and unit awareness:** confirm the reference frame, the units, and the inertia convention that the target controller expects (see the vendor table below).

#### A. Analytical estimate from CAD and datasheets

1. List every attached component, including fasteners, adapter plates, the tool-changer robot side, sensors, and cable mounts.
2. Take mass, COG, and inertia from CAD mass-property tools, or from datasheets where available. Set the CAD material and density values correctly.
3. Express every component in one frame, apply the combination equations above, and shift the result to the form the controller requires.
4. Treat the result as an estimate. CAD often omits cables, fluid in hoses or cylinders, wiring, and adhesives.

This method is fast and gives a good initial value and a sanity reference for the other methods.

#### B. Physical measurement

**Mass:** weigh the complete assembly on a calibrated scale. Weigh the tool and workpiece separately if the payload changes during the cycle.

**COG location** (measure against a datum on the tool mounting face, then transform to the flange frame through the known mounting offsets):

- **Suspension method:** hang the object from one point and mark the plumb line. Repeat from a second and third non-collinear point. The lines intersect at the COG.
- **Two-support reaction method:** place the object on two supports a distance $L$ apart, each with a scale. With $F_1$ and $F_2$ as the readings, the COG lies at a distance $x_c = \dfrac{F_2 L}{F_1 + F_2}$ from support 1 along the axis between them. Repeat in three orientations for a 3D position.
- **Three-scale platform:** with scales at known positions $(x_i, y_i)$, the horizontal COG position is $x_c = \dfrac{\sum F_i x_i}{\sum F_i}$, and similarly for $y_c$. Repeat with the object turned to obtain the third coordinate.

**Inertia** (pendulum methods, with small oscillation angles, average the period $T$ over many cycles, and keep friction low):

- **Bifilar pendulum:** suspend the object from two parallel strings of length $L$ at a distance $a$ from the vertical axis through the COG. The inertia about that axis is $I = \dfrac{m g a^2 T^2}{4\pi^2 L}$.
- **Torsional pendulum:** with a wire or rod of known torsional stiffness $k$, $I = \dfrac{k T^2}{4\pi^2}$.
- **Compound pendulum:** swing the object about a pivot at distance $d$ from the COG. The pivot inertia is $I_{pivot} = \dfrac{m g d T^2}{4\pi^2}$, and $I_C = I_{pivot} - m d^2$.

#### C. Controller automatic identification routines

Many controllers include a routine that moves the robot while it carries the load and computes the load data from joint torques or motor currents. Names, requirements, and the parameters returned vary by vendor, model, and software version.

Generic procedure:

1. Mount the complete load and confirm the mounting data and any existing tool frame.
2. Enter the nominal mass or other required prior values if the routine asks for them.
3. Set the start pose in free space and check the routine's motion range (some routines move mainly the wrist axes, some larger parts of the arm).
4. Run the routine at the recommended speed. Do not interrupt it.
5. Review the returned mass, COG, and inertia against the weighed mass and the CAD estimate.
6. Repeat once or twice and compare the runs. Large run-to-run variation signals friction, thermal, or mounting problems.
7. Store the accepted values in a payload set and run the validation tests.

#### D. Force/torque sensor static identification

When an F/T sensor sits between the flange and the tool, mass and COG can be found from static readings.

1. Mount the complete load beyond the sensor (anything that is not on the load side of the sensor does not contribute).
2. Move the flange to 6 to 12 orientations that spread the gravity direction widely in the flange frame (for example the flange pointing along each of $\pm x$, $\pm y$, $\pm z$, plus tilted poses).
3. At each pose, stop, wait for transients to settle, and average the wrench readings over a fixed window.
4. Build the static blocks $A_i$ from the gravity direction in the flange frame, which comes from the robot's forward kinematics and the mounting data.
5. Solve for $m$, $mc$, and the sensor bias (offset) in one least-squares fit. Estimating the bias in the fit removes the need for a separate zero measurement.
6. Check the residuals and the condition number of the stacked matrix. A large condition number signals a poor pose set.

Sign convention: the model gives the wrench the flange applies to the load. Many F/T sensors report the opposite sign, so flip the readings if needed. A typical outcome for a well-set-up static test is a mass error of a few percent or better [Unverified: depends on the sensor and setup].

#### E. Joint-torque identification (no F/T sensor)

**Differential method.** Run the same joint trajectory twice, once without the load and once with it, and use the torque difference:

$$\Delta\tau = \tau_{loaded} - \tau_{unloaded}$$

This removes the robot's own link dynamics, most friction, and torque-sensor offsets. The difference is explained by the load parameters through the joint-space regressor $\Delta\tau = J^{T}\,\mathrm{blkdiag}(R,R)\,Y\,\phi$.

**Friction cancellation for static and mass/COG data.**

- Move through each pose along a slow constant-velocity sweep in both directions and average the two torque readings at the same joint position. Coulomb and viscous friction, which change sign with velocity, cancel in the average, leaving gravity torque.
- Always approach a stationary pose from the same direction if sweeping is not possible, because stiction produces direction-dependent offsets.

**Dynamic data for inertia.** Inertia needs angular acceleration, so excitation trajectories are used. A common choice is a finite Fourier series per joint:

$$q_j(t) = q_{0,j} + \sum_{k=1}^{N}\left[\frac{a_{jk}}{\omega_f k}\sin(\omega_f k t) - \frac{b_{jk}}{\omega_f k}\cos(\omega_f k t)\right]$$

with fundamental frequency $\omega_f = 2\pi/T_f$, $T_f$ commonly a few seconds to tens of seconds, and $N$ about 3 to 5. The coefficients are chosen to keep joint position, velocity, and acceleration inside limits while minimizing the condition number of the stacked regressor.

| Guideline | Reason |
| --- | --- |
| Excite the distal (wrist) axes strongly | Payload torque is a larger fraction of the total there, so signal-to-noise is better [Inference] |
| Include rotations about at least two non-parallel flange axes | Needed to separate the inertia components |
| Keep the flange orientation varied | The gravity direction in the flange frame must change for $mc$ to be observable |
| Avoid singularities and joint limits | Jacobian conditioning and safety |
| Use smooth, periodic motion and average several periods | Suppresses noise and starts and ends the data capture cleanly |
| Filter and differentiate consistently | Phase lag between filtered torque and kinematic data biases the result |

**Post-processing for physical plausibility.**

- Mass must be positive and close to the weighed value.
- The COG must lie inside the load's bounding volume.
- The inertia about the COG must be symmetric positive definite, and its principal moments must obey the triangle inequality (the largest is at most the sum of the other two).
- When the fit violates these constraints, use constrained estimation, or keep the identified mass and COG and take inertia from CAD.

#### F. Payloads that change during the cycle

Pick-and-place, palletizing, and tool-changing applications have several load states.

1. Define one payload set for each state: empty gripper, gripper with each part type, and gripper with any intermediate state.
2. Identify or calculate each set separately, or compute the loaded sets from the empty gripper plus the workpiece using the combination equations.
3. Switch the active payload in the program, synchronized with the grip and release actions.

| Controller | Typical way to switch payload in a program (names version dependent) |
| --- | --- |
| ABB | `GripLoad` instruction with a `loaddata` value |
| FANUC | `PAYLOAD[i]` instruction selecting a payload schedule |
| Universal Robots | `set_payload(m, [cx, cy, cz])` script function |
| KUKA | Load data assigned through the tool data or in the program [Unverified: syntax differs by version, consult the manual] |

Timing guidance: the payload change should happen when the part is securely held and the arm is not accelerating hard, and the old payload should be restored after release. Some controllers apply a new payload only at the next motion statement, others immediately [Unverified: controller dependent]. An early or late switch produces a torque step that can trigger a collision-detection stop.

#### G. Additional loads on the arm

Equipment mounted on the upper arm or forearm adds gravity and inertia load to proximal axes. Controllers that support this take separate supplementary load data tied to the arm segment, with mass, location relative to that segment's frame, and inertia. Estimate it from CAD and weighing, and enter it separately from the flange payload.

### Workflow

```mermaid
flowchart TD
    A["List payload cases: tool only, tool with workpiece, additional loads"] --> B["Estimate from CAD or datasheets"]
    B --> C["Weigh components and compare with CAD mass"]
    C --> D{"Identification method available?"}
    D -- "Controller routine" --> E["Run automatic load identification"]
    D -- "Force-torque sensor" --> F["Static multi-pose capture and regression"]
    D -- "Neither" --> G["Use CAD and measured values, add margin"]
    E --> H["Check physical plausibility"]
    F --> H
    G --> H
    H --> I{"Plausible and within robot rating?"}
    I -- "No" --> J["Inspect mounting, frames, units, excitation and retry"]
    J --> D
    I -- "Yes" --> K["Enter payload data under a payload set number"]
    K --> L["Validate: free-drive or hold test, torque residuals, collision-detection test"]
    L --> M{"Acceptance criteria met?"}
    M -- "No" --> J
    M -- "Yes" --> N["Program payload switching and document results"]
```

### Implementation

**Regressor, load identification, parallel-axis conversion, and consistency checks (Python, NumPy)**

```python
import numpy as np

def skew(v):
    """Cross-product matrix: skew(a) @ b == np.cross(a, b)."""
    return np.array([[0.0, -v[2], v[1]],
                     [v[2], 0.0, -v[0]],
                     [-v[1], v[0], 0.0]])

def L_mat(x):
    """3x6 matrix such that I @ x == L_mat(x) @ [Ixx, Ixy, Ixz, Iyy, Iyz, Izz]."""
    return np.array([[x[0], x[1], x[2], 0.0, 0.0, 0.0],
                     [0.0, x[0], 0.0, x[1], x[2], 0.0],
                     [0.0, 0.0, x[0], 0.0, x[1], x[2]]])

def regressor(a, w, dw, g):
    """
    6x10 regressor block. Wrench = [force; torque] applied by the flange to the load.
    a:  linear acceleration of the flange origin (flange frame)
    w:  angular velocity, dw: angular acceleration (flange frame)
    g:  gravity vector (flange frame)
    Parameter order: [m, m*cx, m*cy, m*cz, Ixx, Ixy, Ixz, Iyy, Iyz, Izz],
    with the inertia taken about the flange origin.
    """
    a, w, dw, g = (np.asarray(v, dtype=float) for v in (a, w, dw, g))
    ag = a - g
    Y = np.zeros((6, 10))
    Y[0:3, 0] = ag
    Y[0:3, 1:4] = skew(dw) + skew(w) @ skew(w)
    Y[3:6, 1:4] = -skew(ag)
    Y[3:6, 4:10] = L_mat(dw) + skew(w) @ L_mat(w)
    return Y

def identify_load(blocks, wrenches, n_params=4, estimate_bias=True):
    """
    Least-squares load identification from flange-frame wrench data.
    blocks:    list of 6x10 regressor blocks
    wrenches:  list of measured 6-vectors [fx fy fz nx ny nz]
    n_params:  4 for static data (m and m*c), 10 for dynamic data (adds inertia)
    Returns parameters, bias, residuals, condition number.
    """
    Y = np.vstack([b[:, :n_params] for b in blocks])
    w = np.concatenate([np.asarray(x, dtype=float) for x in wrenches])
    if estimate_bias:
        Y = np.hstack([Y, np.tile(np.eye(6), (len(blocks), 1))])
    theta, *_ = np.linalg.lstsq(Y, w, rcond=None)
    residuals = w - Y @ theta
    return theta[:n_params], theta[n_params:], residuals, np.linalg.cond(Y)

def joint_space_block(J_base, R_bf, Y_flange):
    """
    Map a flange-frame regressor block (6x10) to joint torques (6x10).
    J_base: 6x6 geometric Jacobian at the flange origin (base frame, rows [linear; angular])
    R_bf:   3x3 flange orientation in the base frame
    Use with differential torques: dtau = loaded - unloaded.
    """
    T = np.block([[R_bf, np.zeros((3, 3))],
                  [np.zeros((3, 3)), R_bf]])
    return J_base.T @ T @ Y_flange

def inertia_about_cog(I_origin, m, c):
    """Shift an inertia matrix from the flange origin to the COG."""
    c = np.asarray(c, dtype=float)
    return I_origin - m * (c @ c * np.eye(3) - np.outer(c, c))

def inertia_about_origin(I_cog, m, c):
    """Shift an inertia matrix from the COG to the flange origin."""
    c = np.asarray(c, dtype=float)
    return I_cog + m * (c @ c * np.eye(3) - np.outer(c, c))

def combine_loads(loads):
    """
    loads: list of (m, c, I_cog) in one common frame.
    Returns total mass, COG, and inertia about the combined COG.
    """
    m = sum(l[0] for l in loads)
    c = sum(l[0] * np.asarray(l[1], dtype=float) for l in loads) / m
    I_o = sum(inertia_about_origin(np.asarray(l[2], dtype=float), l[0], l[1]) for l in loads)
    return m, c, inertia_about_cog(I_o, m, c)

def inertia_is_physical(I_cog, tol=1e-9):
    """Symmetric positive definite and principal moments obey the triangle inequality."""
    I = 0.5 * (I_cog + I_cog.T)
    ev = np.linalg.eigvalsh(I)
    return bool(ev[0] > tol and ev[2] <= ev[0] + ev[1] + tol)

def fourier_trajectory(t, q0, a, b, wf):
    """
    Finite Fourier-series excitation for one joint.
    a, b: arrays of N coefficients, wf: fundamental frequency in rad/s.
    Returns q, qd, qdd arrays over the time vector t.
    """
    t = np.asarray(t, dtype=float)
    q = np.full_like(t, q0)
    qd = np.zeros_like(t)
    qdd = np.zeros_like(t)
    for k, (ak, bk) in enumerate(zip(a, b), start=1):
        wk = wf * k
        q += ak / wk * np.sin(wk * t) - bk / wk * np.cos(wk * t)
        qd += ak * np.cos(wk * t) + bk * np.sin(wk * t)
        qdd += -ak * wk * np.sin(wk * t) + bk * wk * np.cos(wk * t)
    return q, qd, qdd

def wrist_checks(m, c, I_cog_zz, g=9.81):
    """Worst-case static wrist moment (N*m) and axis-6 inertia (kg*m^2)."""
    c = np.asarray(c, dtype=float)
    return m * g * np.linalg.norm(c), I_cog_zz + m * (c[0] ** 2 + c[1] ** 2)
```

### Worked Example

**Example**

A tool with true mass $m = 4.0$ kg and true COG $c = (0.02, -0.01, 0.12)$ m in the flange frame is measured by an F/T sensor with an unknown bias. Six static poses are used, with gravity along $\pm x$, $\pm y$, and $\pm z$ of the flange frame.

*Hand check for one pose.* With the flange $z$ axis pointing down, $g_f = (0, 0, 9.81)$ and $mc = (0.08, -0.04, 0.48)$ kg·m. Then $f = -m g_f = (0, 0, -39.24)$ N and $n = g_f \times mc = (0.3924, 0.7848, 0)$ N·m. This pose reveals $mc_x$ and $mc_y$ but not $mc_z$, which lies along gravity. A pose with the flange $x$ axis down gives $n_y = -9.81\,mc_z = -4.7088$ N·m and reveals $mc_z = 0.48$.

```python
g = 9.81
m_true = 4.0
c_true = np.array([0.02, -0.01, 0.12])
phi4 = np.concatenate(([m_true], m_true * c_true))
bias = np.array([1.0, -0.5, 2.0, 0.05, 0.02, -0.03])   # N and N*m, unknown to the solver

zero = np.zeros(3)
gravity_dirs = [np.array(v, dtype=float) * g for v in
                [(0, 0, 1), (1, 0, 0), (0, 1, 0), (0, 0, -1), (-1, 0, 0), (0, -1, 0)]]
blocks = [regressor(zero, zero, zero, gi) for gi in gravity_dirs]
wrenches = [blk[:, :4] @ phi4 + bias for blk in blocks]

theta, b_est, resid, cond = identify_load(blocks, wrenches, n_params=4, estimate_bias=True)
m_est = theta[0]
c_est = theta[1:4] / m_est

print(round(float(m_est), 6))
print(np.round(c_est, 6).tolist())
print(np.round(b_est, 6).tolist())
print(bool(np.abs(resid).max() < 1e-9))

# Parallel-axis conversion (inertia about COG, axes aligned with the flange frame)
I_c = np.diag([0.020, 0.025, 0.008])
I_o = inertia_about_origin(I_c, m_true, c_true)
print(np.round(I_o, 4).tolist())

# Combine tool with a 1.0 kg workpiece whose COG is at (0, 0, 0.25) m
m_t, c_t, _ = combine_loads([(m_true, c_true, I_c),
                             (1.0, [0.0, 0.0, 0.25], np.zeros((3, 3)))])
print(m_t, np.round(c_t, 6).tolist())

# Capacity checks for the 4.0 kg tool
M, J6 = wrist_checks(m_true, c_true, I_c[2, 2])
print(round(float(M), 2), round(float(J6), 4))
```

**Output**

Up to floating-point rounding and print formatting:

```plaintext
4.0
[0.02, -0.01, 0.12]
[1.0, -0.5, 2.0, 0.05, 0.02, -0.03]
True
[[0.078, 0.0008, -0.0096], [0.0008, 0.0842, 0.0048], [-0.0096, 0.0048, 0.01]]
5.0 [0.016, -0.008, 0.146]
4.79 0.01
```

**Interpretation**

- The fit recovers mass, COG, and the sensor bias together. The bias would otherwise appear as a spurious mass and COG error.
- The inertia about the flange origin is larger than the inertia about the COG, as the parallel-axis terms show. For example, $I_{zz,O} = 0.008 + 4.0 \times (0.02^2 + 0.01^2) = 0.010$ kg·m².
- Adding a 1.0 kg workpiece at $z = 0.25$ m moves the combined COG outward to $z = 0.146$ m, which raises the worst-case wrist moment from $4.79$ N·m to about $5.0 \times 9.81 \times 0.1418 \approx 6.96$ N·m. Using the empty-gripper payload while carrying the part would therefore under-compensate the wrist.
- Sensitivity: a 0.5 kg mass error acting at a 0.6 m horizontal lever arm gives $0.5 \times 9.81 \times 0.6 \approx 2.94$ N·m of unmodeled torque.

### Checking Against the Robot Rating

Before accepting a payload set, check it against the robot's published limits.

- **Load capacity diagram:** manufacturers publish the allowed mass as a function of the COG distance from the flange (horizontal and vertical offsets). Check that the identified $m$ and $c$ lie inside the allowed region, with some margin.
- **Wrist torque:** compare $M_{max} = m\,g\,\lVert c\rVert$ with the permitted static torque on the wrist axes.
- **Axis-6 inertia:** compare $J_6 = I_{C,zz} + m(c_x^2 + c_y^2)$ with the permitted moment of inertia for the last axis. Check the other wrist axes in the same way.
- **Margin:** keep margin below the limits, because identification error and later changes (new cables, wear) can add load. A margin of 10 to 20 percent is a common practice [Unverified as a universal requirement].
- **Over the limit:** if a limit is exceeded, options are a lighter tool, a shorter COG distance, reduced acceleration, or a larger robot. Behavior such as automatic derating or an overload alarm is controller specific.

### Validation and Acceptance

| Check | How | What it shows |
| --- | --- | --- |
| Scale comparison | Compare identified mass with the weighed mass | Mass accuracy |
| CAD comparison | Compare COG and inertia with CAD estimates | Gross frame, sign, and unit errors |
| Hold test across poses | Hold several orientations not used in the fit and compare measured joint torque (or F/T reading) with the model prediction | Generalization of the fit to new poses |
| Free-drive or hand-guiding test | Release the arm in several poses and watch for drift | Mass and COG errors. A sag suggests the mass is underestimated and an upward drift suggests it is overestimated [Inference: controller dependent] |
| Collision-detection test | Run the production motions at full speed with no obstacles | False stops indicate payload errors or a late payload switch |
| Repeatability | Repeat the identification two or three times | Run-to-run variation from friction, temperature, or loose mounting |
| Process-level test | Run the real cycle with the real part | Behavior under production conditions |

Acceptance example: mass within a few percent of the scale value, COG consistent between runs and with CAD, torque residuals on validation poses within the noise level, and no false collision stops over a full cycle. Set the limits from the application, such as collision-detection sensitivity and path-accuracy needs.

**Uncertainty note.** For least squares with independent noise of standard deviation $\sigma$, the parameter covariance is approximately $\sigma^2 (Y^{T}Y)^{-1}$ [Inference: real data also includes friction, model, and kinematic errors]. A large condition number of $Y$ signals poor excitation.

### Vendor Notes

Data structures, reference frames, units, and routine names differ by controller and software version. Confirm the details in the installed manual.

| Controller | Load data | Typical COG and inertia conventions | Automatic identification |
| --- | --- | --- | --- |
| ABB | `loaddata`: mass, `cog`, `aom` (inertia axes orientation), `ix`, `iy`, `iz` | COG in mm relative to the tool frame. Inertia in kg·m² about the COG along the inertia axes | `LoadIdentify` [Unverified: availability varies by RobotWare version] |
| KUKA | Tool load data: mass, COG position and orientation, inertia (X, Y, Z) | COG relative to the flange frame, in mm and degrees. Inertia in kg·m² | KUKA.LoadDataDetermination technology package [Unverified: licensing and version] |
| FANUC | Payload schedules (several numbered sets): weight, COG X/Y/Z, inertia Ix/Iy/Iz | COG relative to the mechanical interface frame, commonly in cm. Inertia commonly in kgf·cm·s², where 1 kgf·cm·s² is about 0.098 kg·m² [Unverified: confirm in the manual] | Payload identification function on some models [Unverified] |
| Universal Robots | Mass and COG (inertia in newer software) set in the installation settings or by script | COG relative to the tool output flange, in m in scripts and mm in the screen | Payload estimation wizard [Unverified: details vary by version] |

Other vendors (for example Yaskawa, Kawasaki, Denso, Stäubli, Doosan, and Franka) provide equivalent load-setting screens and, on some models, estimation routines [Unverified: availability varies].

**Common pitfalls with vendor data**

- **Wrong frame:** entering COG relative to the tool frame where the controller expects the flange frame, or the reverse. This is the most frequent error after a tool frame is changed.
- **Wrong units:** mm versus m versus cm, and kg·m² versus kgf·cm·s².
- **Wrong inertia reference:** inertia about the COG versus about the flange origin.
- **Missing payload number:** the data is stored but a different payload set is active.

### Safety Considerations

- Payload data feeds collision detection, contact-force limits, and speed limits on many robots. A mass that is too low can make the model treat gravity as an external force, which risks false stops. A mass that is too high can reduce sensitivity to real contacts [Inference: depends on the implementation].
- For collaborative applications, the contact-force limits that justify the risk assessment rely on correct load data. Re-verify after any tool or workpiece change.
- Where payload data is part of a safety configuration with a checksum or approval step, follow the vendor's procedure and record the sign-off.
- Run identification motions in reduced-speed test mode with the area clear, and keep the enabling device in hand. Exceeding the rated load can overload gearboxes and brakes, and brake behavior with a heavy load is a separate commissioning check.
- Treat a suspected loose or dropped tool as a mechanical problem to fix before any identification.

### Error Sources and Mitigation

| Source | Effect | Mitigation |
| --- | --- | --- |
| Loose or flexible mounting | Inconsistent results between runs | Stiffen the mount, tighten fasteners, remove sloshing contents |
| Cable and hose forces | Pose-dependent torque not in the rigid model | Route cables as in production, repeat in several configurations |
| Friction and stiction | Torque offsets in joint-based methods | Differential method, bidirectional averaging, warm-up |
| Sensor bias and drift | Spurious mass and COG | Estimate bias in the fit, re-zero, wait for thermal settling |
| Poor pose diversity | Unobservable COG component, high condition number | Spread gravity directions, increase excitation |
| Wrong mounting angle setting | Incorrect gravity direction in the model | Verify installation data before identification |
| Wrong frame, sign, or unit convention | Large systematic error | Compare with CAD and weighed values before entering |
| Noise differentiation (acceleration estimates) | Poor inertia estimates | Filter consistently, average periods, prefer CAD inertia when poorly excited |
| Payload change not modeled | Torque steps, false stops | Define payload sets and switch in the program |

Inertia is usually the least accurate result of any identification method, and mass is usually the most accurate. When inertia is poorly excited, many users keep the identified mass and COG and take inertia from CAD or a simple shape approximation [Inference].

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Arm sags or climbs in free-drive | Wrong mass or COG | Re-identify, check the weighed mass, check the frame |
| Protective stop right after grasping a part | Payload set late or not set | Switch payload at the right program point |
| Wrist vibration or overshoot at high speed | Inertia underestimated | Update inertia, reduce acceleration, re-check COG distance |
| Identified mass differs from scale by a large amount | Sensor bias, wrong mounting angle, loose tool | Estimate bias, verify installation data, tighten tool |
| COG outside the tool's bounding box | Poor excitation or frame and sign mismatch | Add poses, verify the frame convention |
| Result varies between runs | Temperature, friction, loose parts | Warm up, secure the load, average repeated runs |
| Inertia not physical (negative or violates the triangle inequality) | Noise, poor excitation | Use constrained estimation or CAD inertia |
| Overload alarm | Load beyond the rating at this COG distance | Check the load diagram, reduce mass or COG distance, reduce acceleration |
| Values wrong after a robot relocation or reinstall | Installation data changed | Re-enter mounting data and re-validate |

### Best Practices

- Start from a CAD estimate and a scale measurement, then use an identification method to refine and cross-check them.
- Identify every distinct load state (empty tool, each workpiece, additional loads) and give each its own payload set.
- Use a pose set that spreads the gravity direction over the full sphere, and use rotation about at least two flange axes when identifying inertia.
- Estimate sensor bias in the fit, or use differential measurements.
- Check plausibility (positive mass, COG inside the volume, a physical inertia tensor) before entering values.
- Confirm the reference frame, units, and inertia convention against the controller manual every time.
- Keep the data after any change to the tool, cabling, or mounting, and re-identify when those change.
- Record the method, date, values, and validation results with the tool number, and back up the controller data.
- Re-verify after crashes, tool-changer maintenance, and robot relocation.
- Keep the identified load well inside the robot's rated capacity.

**Key Points**

- Payload identification finds mass, COG, and inertia of the carried load. Mass and COG matter most for gravity compensation, and inertia matters for dynamics at higher acceleration.
- Static data identifies only $m$ and $mc$. Inertia needs angular acceleration, and COG needs varied flange orientations.
- Estimating sensor bias in the fit (or using differential loaded-minus-unloaded measurements) prevents offsets from corrupting the result.
- The parallel-axis theorem and the combination equations convert and merge load data across frames and components.
- Controllers differ in frames, units, and inertia conventions, and mismatches are a frequent source of error.
- Validation on poses not used in the fit, plus process-level tests, should precede acceptance.

**Conclusion**

Reliable payload data comes from combining independent evidence: a CAD estimate, a weighed mass, and a fitted identification with sensible excitation. A fit that passes plausibility checks and validation on new poses, entered in the controller's correct frame and units, and switched correctly during the cycle, supports accurate motion, stable collision detection, and safe operation within the robot's rating. Keeping a record of each payload set and re-identifying after tool or mounting changes keeps the model in step with the real hardware.

**Related Topics**

- Tool frame (TCP) calibration methods and verification
- Force/torque sensor gravity compensation and zeroing
- Robot dynamic model identification and excitation trajectory optimization
- Collision detection tuning and contact-force limits
- Hand guiding and free-drive configuration
- Load capacity diagrams, wrist torque limits, and inertia limits
- Payload switching for pick-and-place and tool-changer applications
- Installation data and gravity direction configuration