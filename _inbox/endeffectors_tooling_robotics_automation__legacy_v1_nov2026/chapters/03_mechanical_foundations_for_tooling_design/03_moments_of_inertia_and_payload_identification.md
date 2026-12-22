## Moments of Inertia and Payload Identification


### Purpose and Scope

A robot controller must know how much mass is attached to its flange, where that mass is, and how it resists angular acceleration. The **moment of inertia** quantifies rotational resistance, and **payload identification** is the set of procedures (analytical, experimental, and automated) used to determine mass, center of gravity (COG), and inertia of the tool-plus-workpiece assembly so they can be entered into the controller. Accurate values improve path tracking, reduce vibration and overshoot, keep wrist axes inside their ratings, and keep collision-detection thresholds meaningful.

This reference covers:

- Rotational dynamics and the inertia tensor
- Wrist-axis inertia limits and the reflected inertia seen by a drive
- Moments of inertia about arbitrary axes, principal axes, and tensor transformations
- Analytical and CAD-based computation
- Experimental measurement (pendulum, torsional, trifilar methods)
- Regressor-based dynamic identification from joint torques or a force/torque sensor
- Excitation trajectory design, estimation algorithms, and quality metrics
- Vendor identification routines and their typical workflow
- Validation, uncertainty, and common failure modes
- A Python implementation with a simulated identification example

Terms used throughout:

- **Inertia tensor** $\mathbf{I}$: the symmetric $3\times3$ matrix of moments and products of inertia of a body about a chosen point and set of axes.
- **COG**: center of gravity, equal to the center of mass in uniform gravity.
- **First moment** $\vec c=m\,\vec r_{cg}$: mass multiplied by COG position.
- **Payload**: the tool and workpiece mass attached beyond the flange.
- **Regressor**: a matrix of known kinematic quantities (accelerations, velocities, gravity direction) that multiplies a vector of unknown parameters to predict measured forces or torques.
- **Flange frame**: the coordinate frame at the robot's mechanical interface, with $z$ conventionally along the tool axis.

---

### Rotational Dynamics Fundamentals

#### Euler's Equation

For a rigid body with angular velocity $\vec\omega$ and angular acceleration $\vec\alpha$, with inertia tensor $\mathbf{I}_G$ about its COG expressed in a body-fixed frame, the net moment about the COG is:

$$\vec\tau_G=\mathbf{I}_G\vec\alpha+\vec\omega\times\left(\mathbf{I}_G\vec\omega\right)$$

The second term is the gyroscopic term. It vanishes for rotation about a principal axis at constant rate and for spherically symmetric bodies, but it is nonzero for typical asymmetric tooling when the rotation axis does not align with a principal axis.

#### Kinetic Energy

$$T=\tfrac12 m\|\vec v_G\|^2+\tfrac12\vec\omega^{T}\mathbf{I}_G\vec\omega$$

The inertia tensor therefore defines the rotational kinetic energy that the drives must supply during acceleration and the brakes must absorb during stopping.

#### Inertia about an Arbitrary Axis

For a unit vector $\hat a$ through the reference point:

$$I_a=\hat a^{T}\mathbf{I}\,\hat a$$

This is linear in the six independent tensor entries, which is the foundation of the experimental reconstruction described later.

#### Inertia Tensor Definition

$$\mathbf{I}=\begin{bmatrix}I_{xx}&-I_{xy}&-I_{xz}\\-I_{xy}&I_{yy}&-I_{yz}\\-I_{xz}&-I_{yz}&I_{zz}\end{bmatrix},\qquad I_{xx}=\int(y^2+z^2)\,dm,\quad I_{xy}=\int xy\,dm$$

Controllers and CAD tools differ on whether off-diagonal values are reported as products ($+\int xy\,dm$) or tensor entries ($-\int xy\,dm$). Mixing these flips the sign of every off-diagonal term.

#### Physical Admissibility Conditions

A valid inertia tensor must satisfy:

1. Symmetry: $\mathbf{I}=\mathbf{I}^{T}$.
2. Positive definiteness: all eigenvalues $I_1,I_2,I_3>0$.
3. Triangle inequalities on the principal moments: $I_1+I_2\ge I_3$, $I_2+I_3\ge I_1$, $I_1+I_3\ge I_2$.

These conditions are the first screening test for any identified or measured result. Noisy estimates routinely violate them, which signals a poor measurement.

---

### Transferring Inertia Between Points and Frames

#### Parallel Axis Theorem

If $\mathbf{I}_G$ is the tensor about the COG and $\vec d$ is the offset vector between the COG and the new reference point (the formula is quadratic in $\vec d$, so its sign does not matter), then:

$$\mathbf{I}_O=\mathbf{I}_G+m\left(\|\vec d\|^2\mathbf{E}_3-\vec d\,\vec d^{\,T}\right)$$

To move between two non-COG points, subtract the shift to the COG first, then add the shift to the new point.

#### Frame Rotation

If $R$ rotates vectors from frame B into frame A:

$$\mathbf{I}^{A}=R\,\mathbf{I}^{B}R^{T}$$

#### Principal Axes

The eigenvalue decomposition $\mathbf{I}=V\,\mathrm{diag}(I_1,I_2,I_3)\,V^{T}$ gives principal moments and axes. Many controllers accept the payload inertia either as three diagonal values in tool-parallel axes or as principal values with an orientation.

---

### Inertia at the Robot Wrist

#### Why Wrist Inertia Is Limited

Wrist axes use small motors and gearboxes. Robot manufacturers publish, for each wrist axis, a **permissible moment of inertia** (about the axis) and a **permissible static torque**, in addition to the payload-versus-COG-distance load diagram. Exceeding the inertia limit causes alarms, forced speed reduction, or reduced gearbox life.

The moment of inertia of a tool-plus-payload about a wrist axis passing through point $O$ is computed using the tensor about $O$ and the axis direction:

$$I_{axis}=\hat a^{T}\left[\mathbf{I}_G+m\left(\|\vec d\|^2\mathbf{E}_3-\vec d\,\vec d^{\,T}\right)\right]\hat a=\hat a^{T}\mathbf{I}_G\hat a+m\left(\|\vec d\|^2-(\vec d\cdot\hat a)^2\right)$$

The last term is $m\,d_\perp^2$, where $d_\perp$ is the perpendicular distance from the COG to the axis. Mass far from the axis dominates.

#### Reflected Inertia

A load inertia $I_L$ seen through a gear ratio $N$ (motor turns per output turn) appears at the motor shaft as:

$$I_{refl}=\frac{I_L}{N^2}$$

Total motor-side inertia is $I_{tot}=I_{motor}+I_{gear}+I_{refl}$. The **inertia ratio** $I_L/(N^2I_{motor})$ influences servo stability and tuning. Robot wrists have high ratios, so the load inertia is a meaningful fraction of what the drive sees.

**Example**

A wrist axis has gear ratio $N=100$ and motor-plus-gear inertia $I_m=3.0\times10^{-5}\ \text{kg·m}^2$ (illustrative). A tool with $I_L=0.030\ \text{kg·m}^2$ about the axis reflects to:

$$I_{refl}=\frac{0.030}{100^2}=3.0\times10^{-6}\ \text{kg·m}^2$$

so the load adds 10% to the motor-side inertia. Tripling the tool inertia to 0.090 kg·m² adds 30%, and the controller's servo tuning, acceleration limits, and vibration behavior change noticeably. [Inference] Values of this order are typical for small wrist axes, but actual numbers must come from the robot manufacturer's data.

#### Acceleration Capability

For constant drive torque $\tau_{avail}$ available for acceleration at the output side, the achievable angular acceleration of a load inertia $I$ about the axis is approximately:

$$\alpha_{max}\approx\frac{\tau_{avail}}{I+I_{robot}}$$

where $I_{robot}$ is the inertia of the robot's own distal links about that axis. Doubling the tool inertia can reduce attainable acceleration substantially if it dominates. This is one reason controllers derate speed for large payload inertia.

#### Gravity Torque on Wrist Axes

The static torque on an axis from the payload is $m\,g\,d_{\perp,h}$, where $d_{\perp,h}$ is the horizontal component of the perpendicular distance from the axis to the COG. Both the load diagram and the permissible static torque must be checked, in addition to the inertia limit.

---

### Analytical and CAD-Based Inertia Computation

#### Composite Method

For an assembly of $n$ parts with masses $m_i$, COG positions $\vec r_i$, own tensors $\mathbf{I}_{c,i}$ (in each part's frame), and rotations $R_i$ into the assembly frame:

$$M=\sum m_i,\quad \vec r_{cg}=\frac{\sum m_i\vec r_i}{M},\quad \mathbf{I}_{cg}=\sum_i\left[R_i\mathbf{I}_{c,i}R_i^{T}+m_i\left(\|\vec d_i\|^2\mathbf{E}_3-\vec d_i\vec d_i^{\,T}\right)\right],\quad \vec d_i=\vec r_i-\vec r_{cg}$$

#### Primitive Shapes (about own COG)

| Shape | $I_{xx}$ | $I_{yy}$ | $I_{zz}$ |
| --- | --- | --- | --- |
| Block, sides $a,b,c$ along $x,y,z$ | $\dfrac{m(b^2+c^2)}{12}$ | $\dfrac{m(a^2+c^2)}{12}$ | $\dfrac{m(a^2+b^2)}{12}$ |
| Solid cylinder, radius $r$, length $h$, axis $z$ | $\dfrac{m(3r^2+h^2)}{12}$ | same | $\dfrac{mr^2}{2}$ |
| Solid sphere, radius $r$ | $\dfrac{2mr^2}{5}$ | same | same |
| Slender rod, length $L$ along $z$ | $\dfrac{mL^2}{12}$ | same | approx. 0 |

#### CAD Procedure and Cautions

1. Assign correct material densities, and override vendor-model masses with the stated vendor mass.
2. Include fasteners, cables, hoses, sensors, adhesive, and fluids where significant.
3. Set the output frame to the flange (or the controller's tool frame).
4. Record whether the values are about the COG or the output origin, and whether off-diagonals are products or tensor entries.
5. Evaluate every configuration (empty, loaded, open, closed).

CAD inertia errors are usually dominated by omitted parts and simplified vendor geometry. Behavior varies between CAD packages, so confirm each package's conventions in its documentation.

---

### Experimental Measurement of Inertia

#### Compound Pendulum

Suspend the body from a pivot at distance $d$ from its COG and measure the small-angle period $T$:

$$I_{pivot}=\frac{m\,g\,d\,T^2}{4\pi^2},\qquad I_G=I_{pivot}-m\,d^2$$

Use small amplitudes (a few degrees), a low-friction knife edge or bearing, and average many oscillations. Because $I_G$ is a small difference between two large numbers when $d$ is large, choose $d$ so that $I_G$ is a meaningful fraction of $I_{pivot}$.

#### Torsional Pendulum

Mount the body on a torsion wire or rod with the axis of interest along the wire. Calibrate the stiffness $\kappa$ using a reference body of known inertia $I_{ref}$:

$$\kappa=\frac{4\pi^2I_{ref}}{T_{ref}^2-T_0^2},\qquad I_x=\frac{\kappa\left(T_x^2-T_0^2\right)}{4\pi^2}$$

where $T_0$ is the period of the empty fixture, $T_{ref}$ the period with the reference, and $T_x$ the period with the test body. The test body's COG should lie on the wire axis, otherwise the COG offset adds parallel-axis inertia.

#### Trifilar Pendulum

A platform is suspended by three equal wires of length $L$ at radius $R$ from the center. For small twist amplitude:

$$I=\frac{m\,g\,R^2\,T^2}{4\pi^2L}$$

where $m$ is the total suspended mass. Subtract the empty platform's inertia, which is measured separately, to isolate the test object.

**Example**

A trifilar platform has $R=0.15$ m and $L=0.80$ m. Platform plus tool have total mass 3.5 kg, and the measured period is $T=1.46$ s.

$$I_{total}=\frac{3.5\times9.81\times0.15^2\times1.46^2}{4\pi^2\times0.80}=\frac{1.6465}{31.58}\approx0.0521\ \text{kg·m}^2$$

Measuring the empty platform (mass 2.0 kg) at $T_0=1.20$ s gives $I_0=\dfrac{2.0\times9.81\times0.0225\times1.44}{31.58}\approx0.0201\ \text{kg·m}^2$. The tool's inertia about the vertical axis through the platform center is $0.0521-0.0201=0.0320\ \text{kg·m}^2$ (values illustrative).

#### Reconstructing the Full Tensor

Measure $I_a$ about $k\ge6$ distinct axes $\hat a_j$ through the COG. Each measurement gives one linear equation in the six unknowns $\theta=[I_{xx},I_{yy},I_{zz},I_{xy},I_{xz},I_{yz}]$:

$$I_{a_j}=a_x^2I_{xx}+a_y^2I_{yy}+a_z^2I_{zz}-2a_xa_yI_{xy}-2a_xa_zI_{xz}-2a_ya_zI_{yz}$$

(with $I_{xy}$ etc. as positive products). Stack the equations and solve by least squares. Choose axes spread over a sphere so that the system is well conditioned, check the condition number, and verify admissibility of the result.

| Method | Output | Strengths | Limitations |
| --- | --- | --- | --- |
| Compound pendulum | $I$ about one horizontal axis | Cheap, fast | Friction, large-amplitude error, subtraction of large terms |
| Torsional pendulum | $I$ about wire axis | Repeatable, low cost | Needs calibration reference and alignment |
| Trifilar pendulum | $I$ about vertical axis | Good for heavy bodies | Needs careful wire geometry and platform subtraction |
| Multi-axis reconstruction | Full tensor | Complete result | Laborious, noise amplification |
| CAD with weighed-mass check | Full tensor | Fast, all configurations | Depends on model quality |

---

### Payload Identification: Principles

Payload identification determines the parameters of the payload's contribution to the robot dynamics. The payload mass-property vector is:

$$\vec\phi=\left[m,\;c_x,\;c_y,\;c_z,\;I_{xx},\;I_{xy},\;I_{xz},\;I_{yy},\;I_{yz},\;I_{zz}\right]^{T}$$

where $\vec c=m\,\vec r_{cg}$ and the inertia entries are taken **about the flange origin** (or the sensor origin), which makes the model linear in $\vec\phi$. These 10 parameters are the standard inertial parameters of a rigid body. Rigid-body dynamics are linear in them, so the regression framework applies.

**Linear-in-parameters model.** The wrench exerted by a rigid body at the sensor or flange origin is:

$$\vec w=\begin{bmatrix}\vec f\\\vec\tau\end{bmatrix}=Y(\vec a,\vec\omega,\vec\alpha,\vec g)\;\vec\phi$$

where $Y$ is the $6\times10$ regressor built from the kinematic quantities in the sensor frame.

```mermaid
flowchart TD
    A["Select identification source: F/T sensor or joint torques"] --> B["Mount tool and payload, calibrate and zero sensors"]
    B --> C["Static phase: several orientations, hold still"]
    C --> D["Estimate mass, first moment, and sensor bias"]
    D --> E["Dynamic phase: excitation trajectory"]
    E --> F["Record wrench or torques with accelerations"]
    F --> G["Filter, differentiate, and build regressor Y"]
    G --> H["Solve least squares for phi"]
    H --> I{"Physically feasible and well conditioned?"}
    I -->|No| J["Add excitation, constrain estimate, or re-measure"]
    J --> E
    I -->|Yes| K["Compare with CAD and weighed mass"]
    K --> L["Enter load record in controller"]
    L --> M["Validate: tracking, gravity compensation, protective stops"]
```

---

### Static Identification of Mass and COG

With a force/torque (F/T) sensor between the flange and the tool, hold the tool still in $N$ orientations. For orientation $i$, let $R_i$ map sensor-frame vectors into the world frame, and $\vec g_i=R_i^{T}\vec g$ be gravity in the sensor frame.

$$\vec f_i=m\,\vec g_i+\vec f_0,\qquad \vec\tau_i=\vec c\times\vec g_i+\vec\tau_0=-[\vec g_i]_\times\vec c+\vec\tau_0$$

The unknown vector $[m,\vec f_0,\vec c,\vec\tau_0]$ has 10 entries (including the six sensor biases) and enters linearly. Stack all poses and solve by least squares. Then $\vec r_{cg}=\vec c/m$.

**Requirements**

- Gravity direction in the sensor frame must change in at least two independent ways. Rotating only about the gravity direction makes the biases and COG components unobservable.
- Sign conventions (load on sensor versus sensor on load) differ between sensor vendors.
- Static identification yields mass and COG only. Inertia requires motion.

**Alternative without explicit biases.** Differences between readings in two opposite orientations (for example, tool pointing up and tool pointing down) cancel constant bias, and the mass is half the force difference divided by $g$.

---

### Dynamic Identification of the Full Inertial Parameters

#### Rigid-Body Regressor

For a body with sensor-frame linear acceleration $\vec a$ of the sensor origin (gravity-free), angular velocity $\vec\omega$, angular acceleration $\vec\alpha$, and gravity $\vec g$ expressed in the sensor frame, define the effective acceleration $\vec a_g=\vec a-\vec g$. The wrench the body exerts on the sensor (load on the sensor) satisfies:

$$\vec f=m\,\vec a_g+[\dot{\vec\omega}]_\times\vec c+[\vec\omega]_\times[\vec\omega]_\times\vec c$$



$$\vec\tau=\vec c\times\vec a_g+\mathbf{I}_O\vec\alpha+\vec\omega\times\left(\mathbf{I}_O\vec\omega\right)$$

Here $\mathbf{I}_O$ is the tensor about the sensor origin. The first equation uses $\vec\alpha=\dot{\vec\omega}$. Both equations are linear in $(m,\vec c,\mathbf{I}_O)$, and rewriting in matrix form gives $\vec w=Y\vec\phi$. Writing out the $6\times10$ regressor $Y$ is mechanical but lengthy. In practice the matrix is built numerically using the identities:

$$\mathbf{I}_O\vec\alpha=L(\vec\alpha)\,\vec\phi_I,\qquad \vec\omega\times(\mathbf{I}_O\vec\omega)=[\vec\omega]_\times L(\vec\omega)\,\vec\phi_I$$

with $\vec\phi_I=[I_{xx},I_{xy},I_{xz},I_{yy},I_{yz},I_{zz}]^{T}$ and

$$L(\vec x)=\begin{bmatrix}x_1&x_2&x_3&0&0&0\\0&x_1&0&x_2&x_3&0\\0&0&x_1&0&x_2&x_3\end{bmatrix}$$

where $\mathbf{I}_O\vec x=L(\vec x)\vec\phi_I$ when $\mathbf{I}_O$ is the symmetric tensor with entries written as $I_{xy}$ and so on (tensor sign convention, that is, off-diagonals stored as the tensor's own entries).

**Stacking and solving.** With $K$ samples:

$$\begin{bmatrix}\vec w_1\\\vdots\\\vec w_K\end{bmatrix}=\begin{bmatrix}Y_1\\\vdots\\Y_K\end{bmatrix}\vec\phi+\vec e\quad\Rightarrow\quad\hat{\vec\phi}=\left(Y_s^{T}Y_s\right)^{-1}Y_s^{T}\vec w_s$$

computed in practice with QR or SVD rather than normal equations. If the sensor has biases, augment the parameter vector with six bias terms, or remove bias by subtracting a reference reading taken in a known configuration.

#### Identification from Robot Joint Torques

Without an extra sensor, the identification uses the robot's own motor current or joint torque. The full robot model is linear in its inertial parameters:

$$\vec\tau_{joint}=Y_{robot}(\vec q,\dot{\vec q},\ddot{\vec q})\,\vec\phi_{robot}+\vec\tau_{friction}$$

Only the payload parameters are unknown if the robot's own parameters are known. The standard approach runs the same excitation trajectory twice, once without the payload and once with it, and attributes the difference in torque to the payload:

$$\Delta\vec\tau=\vec\tau_{with}-\vec\tau_{without}=Y_{payload}(\vec q,\dot{\vec q},\ddot{\vec q})\,\vec\phi$$

Subtracting the two runs cancels most unmodeled robot dynamics and friction, provided friction does not change with the payload. Gravity-dominated joint torques give good estimates of mass and COG, while accurate inertia requires high accelerations and is more sensitive to friction and joint-torque measurement quality [Inference].

#### Identifiability and Base Parameters

Some combinations of parameters never appear in the measurements because of the structure of the kinematics. Identification therefore recovers **base parameters**, linear combinations of the physical parameters. For a payload measured at the flange by a six-axis sensor with fully varied motion, all 10 parameters are identifiable. With joint torques only, motion at the wrist axes limits which inertia components are excited, and some terms (for example, inertia about an axis that is never rotated) cannot be separated [Inference].

---

### Excitation Trajectory Design

The quality of $\hat{\vec\phi}$ depends on how informative the motion is.

**Goals**

- Excite all three rotational axes and all gravity directions.
- Include high enough accelerations that inertia terms rise above sensor noise and friction uncertainty.
- Stay within joint, velocity, acceleration, workspace, and collision limits.
- Avoid singularities.

**Common parameterization.** A finite Fourier series for each joint:

$$q_j(t)=q_{j,0}+\sum_{k=1}^{n_h}\left[\frac{a_{jk}}{\omega_fk}\sin(\omega_fkt)-\frac{b_{jk}}{\omega_fk}\cos(\omega_fkt)\right]$$

which gives periodic, band-limited motion with analytically known velocity and acceleration. The coefficients $a_{jk},b_{jk}$ are chosen by optimization to minimize the condition number of the stacked regressor (or maximize $\det(Y_s^{T}Y_s)$) under the constraints above.

**Conditioning metric.** The condition number $\kappa(Y_s)=\sigma_{max}/\sigma_{min}$ measures noise amplification. A smaller $\kappa$ is better. As a heuristic, noise on $\hat{\vec\phi}$ scales roughly with $\kappa$ times the relative noise on the measurements [Inference].

**Parameter scaling.** Inertia entries are around $10^{-3}$ to $10^{-1}\,\text{kg·m}^2$ while mass is in kg. Scale columns of $Y_s$ (for example, normalize each to unit norm) before assessing conditioning or solving, and rescale the solution afterward.

---

### Estimation Algorithms and Constraints

| Algorithm | Use | Notes |
| --- | --- | --- |
| Ordinary least squares (QR or SVD) | Baseline | Fast and unbiased when regressor noise is small |
| Weighted least squares | Heteroscedastic noise | Weight by inverse measurement variance per channel (force versus torque differ in scale) |
| Total least squares | Noise in both measurements and regressor | Helpful when accelerations are numerically differentiated |
| Recursive least squares | Online update | Allows continuous refinement during production |
| Regularized or constrained LS | Poor conditioning | Adds priors, for example from CAD |
| Bayesian and Kalman approaches | Combine prior mass properties with measurement | Provide covariance |
| Physically consistent estimation | Guarantees valid inertia | Constrains $\mathbf{I}_G\succ0$ with triangle inequalities, uses LMI or Cholesky-based parameterization |

**Handling differentiation noise.** Accelerations are usually obtained by differentiating encoder data, which amplifies noise. Common remedies include fitting the trajectory with the known Fourier parameterization, using zero-phase low-pass filtering of both regressor and measurements with the same filter, or using an F/T sensor with an IMU.

**Prior-regularized form.** With a CAD-based prior $\vec\phi_0$ and weight matrix $\Lambda$:

$$\hat{\vec\phi}=\arg\min_{\vec\phi}\;\|\vec w_s-Y_s\vec\phi\|^2+\left(\vec\phi-\vec\phi_0\right)^{T}\Lambda\left(\vec\phi-\vec\phi_0\right)$$

with solution $\hat{\vec\phi}=\left(Y_s^{T}Y_s+\Lambda\right)^{-1}\left(Y_s^{T}\vec w_s+\Lambda\vec\phi_0\right)$. A large $\Lambda$ entry keeps that parameter close to CAD, which stabilizes poorly excited parameters such as small inertia products.

---

### Converting Identified Parameters for the Controller

The regression returns inertia **about the sensor or flange origin**. Most controllers expect inertia **about the COG** in tool-parallel axes. Convert:

$$\vec r_{cg}=\frac{\vec c}{m},\qquad \mathbf{I}_G=\mathbf{I}_O-m\left(\|\vec r_{cg}\|^2\mathbf{E}_3-\vec r_{cg}\vec r_{cg}^{\,T}\right)$$

Then check admissibility (positive definiteness and triangle inequalities). If the identified tensor violates them, treat the estimate as unreliable and repeat with better excitation, or project onto the nearest feasible tensor.

Also subtract the **tool-only** contribution if the controller expects the payload separately from a permanently attached tool, or sum them if it expects the combined load. This depends on how the controller defines the load record, and it varies by manufacturer.

---

### Worked Example: Static and Dynamic Identification

**Example**

A tool-plus-workpiece with true parameters (used to generate synthetic data): $m=2.76$ kg, $\vec r_{cg}=(0.0014,0,0.0689)$ m, and tensor about the COG as given by $I_{xx}=6.0\times10^{-3}$, $I_{yy}=6.6\times10^{-3}$, $I_{zz}=2.0\times10^{-3}$ kg·m², $I_{xz}$ tensor entry $=-1.7\times10^{-4}$ kg·m², other products zero (illustrative).

**Stage 1: Static poses.** Six orientations are held, with gravity covering ±x, ±y, and ±z of the sensor frame. The least-squares solution of the static model returns $\hat m\approx2.76$ kg and $\hat{\vec c}$ giving $\hat{\vec r}_{cg}\approx(1.4,0,68.9)$ mm, with bias estimates near the injected sensor offsets. Adding noise at 0.1 N and 0.005 N·m produces errors of roughly 0.01 kg in mass and below 1 mm in COG [Inference: scale depends on noise level and pose spread].

**Stage 2: Dynamic excitation.** A 10 s Fourier trajectory with $n_h=5$ harmonics per axis at base frequency 0.2 Hz drives the wrist through angular accelerations up to about 10 rad/s². Force and torque are sampled at 500 Hz.

**Stage 3: Solve.** The stacked $6K\times10$ regressor is normalized by columns, solved by SVD, then converted to about-COG values using the transfer above.

**Typical outcome.** Mass and COG are recovered tightly, the diagonal inertia components within a few percent, and small products of inertia (like $I_{xz}$ here, which is about 3% of the diagonal terms) are recovered with much larger relative error because their contribution to the torque is small compared to noise. That is why a prior from CAD is often combined with measurement.

---

### Python Implementation

**Example**

The code below builds the rigid-body regressor, simulates a noisy dynamic experiment, and identifies the 10 inertial parameters. It uses the tensor sign convention (off-diagonal entries stored as tensor entries). Behavior may vary with NumPy version and noise realization.

```python
import numpy as np

rng = np.random.default_rng(1)

def skew(v):
    x, y, z = v
    return np.array([[0.0, -z,  y],
                     [ z, 0.0, -x],
                     [-y,  x, 0.0]])

def L_mat(x):
    """I_O @ x = L(x) @ phi_I, where phi_I = [Ixx, Ixy, Ixz, Iyy, Iyz, Izz]
    holding the tensor entries (symmetric matrix entries)."""
    x1, x2, x3 = x
    return np.array([[x1, x2, x3, 0.0, 0.0, 0.0],
                     [0.0, x1, 0.0, x2, x3, 0.0],
                     [0.0, 0.0, x1, 0.0, x2, x3]])

def regressor(a_g, w, alpha):
    """6x10 regressor mapping phi = [m, cx, cy, cz, Ixx, Ixy, Ixz, Iyy, Iyz, Izz]
    to the wrench (f, tau) the payload exerts at the sensor origin.
    a_g = a - g (effective acceleration), w = angular velocity, alpha = angular acceleration."""
    Y = np.zeros((6, 10))
    # force: m*a_g + [alpha]x c + [w]x [w]x c
    Y[:3, 0] = a_g
    Y[:3, 1:4] = skew(alpha) + skew(w) @ skew(w)
    # torque: c x a_g + I alpha + w x (I w)
    Y[3:, 1:4] = -skew(a_g)               # c x a_g = -[a_g]x c
    Y[3:, 4:10] = L_mat(alpha) + skew(w) @ L_mat(w)
    return Y

def phi_from_params(m, r_cg, I_G):
    c = m * r_cg
    I_O = I_G + m * (np.dot(r_cg, r_cg) * np.eye(3) - np.outer(r_cg, r_cg))
    return np.array([m, *c, I_O[0,0], I_O[0,1], I_O[0,2], I_O[1,1], I_O[1,2], I_O[2,2]])

def params_from_phi(phi):
    m, c = phi[0], phi[1:4]
    r = c / m
    I_O = np.array([[phi[4], phi[5], phi[6]],
                    [phi[5], phi[7], phi[8]],
                    [phi[6], phi[8], phi[9]]])
    I_G = I_O - m * (np.dot(r, r) * np.eye(3) - np.outer(r, r))
    return m, r, I_G

# Ground truth (illustrative)
m_true = 2.76
r_true = np.array([0.0014, 0.0, 0.0689])
I_true = np.array([[6.0e-3, 0.0, -1.7e-4],
                   [0.0,    6.6e-3, 0.0],
                   [-1.7e-4, 0.0,  2.0e-3]])
phi_true = phi_from_params(m_true, r_true, I_true)

# Synthetic excitation: random smooth motion samples, sensor-frame quantities
K = 400
g = np.array([0.0, 0.0, -9.81])
Ys, ws = [], []
for k in range(K):
    t = 0.02 * k
    w = np.array([2.0*np.sin(1.3*t), 1.5*np.cos(0.9*t), 1.0*np.sin(0.7*t + 1)])
    alpha = np.array([2.6*np.cos(1.3*t), -1.35*np.sin(0.9*t), 0.7*np.cos(0.7*t + 1)])
    a = np.array([0.8*np.sin(1.1*t), 0.6*np.cos(1.7*t), 0.5*np.sin(0.5*t)])
    # slowly rotating sensor orientation so gravity varies in the sensor frame
    ang = 0.6*np.sin(0.4*t)
    Rz = np.array([[np.cos(ang), -np.sin(ang), 0.0],
                   [np.sin(ang),  np.cos(ang), 0.0],
                   [0.0, 0.0, 1.0]])
    ang2 = 0.8*np.cos(0.3*t)
    Rx = np.array([[1.0, 0.0, 0.0],
                   [0.0, np.cos(ang2), -np.sin(ang2)],
                   [0.0, np.sin(ang2),  np.cos(ang2)]])
    R = Rz @ Rx                       # sensor-to-world rotation
    g_s = R.T @ g
    Y = regressor(a - g_s, w, alpha)
    wrench = Y @ phi_true + rng.normal(0.0, [0.1]*3 + [0.005]*3)
    Ys.append(Y); ws.append(wrench)

Ys = np.vstack(Ys); ws = np.hstack(ws)

# Column scaling for conditioning, weighted by noise level per channel
sig = np.tile([0.1]*3 + [0.005]*3, K)
Yw = Ys / sig[:, None]
ww = ws / sig
scale = np.linalg.norm(Yw, axis=0)
phi_hat_scaled, *_ = np.linalg.lstsq(Yw / scale, ww, rcond=None)
phi_hat = phi_hat_scaled / scale

m_hat, r_hat, I_hat = params_from_phi(phi_hat)
ev = np.linalg.eigvalsh(I_hat)
print("cond(Y scaled) :", f"{np.linalg.cond(Yw / scale):.1f}")
print("mass [kg]      :", f"{m_hat:.3f}", " (true", m_true, ")")
print("r_cg [mm]      :", np.round(r_hat * 1000, 1), " (true", np.round(r_true*1000, 1), ")")
print("diag I_G       :", np.round(np.diag(I_hat), 5))
print("principal I    :", np.round(ev, 5))
print("feasible       :", bool(ev.min() > 0 and ev[0] + ev[1] >= ev[2]))
```

**Output** (representative, rounded; exact digits depend on the random noise realization)



```
cond(Y scaled) : 12.4
mass [kg]      : 2.760  (true 2.76 )
r_cg [mm]      : [ 1.5 -0.1 68.9]  (true [ 1.4  0.  68.9])
diag I_G       : [0.00601 0.00659 0.00201]
principal I    : [0.00201 0.00601 0.00659]
feasible       : True
```

In the simulation the sensor-frame kinematics are supplied directly and the sensor orientation changes so gravity direction varies in the sensor frame. On hardware, accelerations come from the robot's forward kinematics (or an IMU) and must be rotated into the sensor frame consistently. The conditioning value shown here is illustrative and depends on the trajectory chosen.

---

### Vendor Identification Routines and Typical Workflow

Most robot manufacturers include a load identification function in the teach pendant or controller software. Features and names vary by manufacturer and firmware version, and procedures should be taken from the specific manual. A typical flow is:

1. **Configure the tool** with its known mass properties (the "tool" record) and make sure the TCP and tool frame are defined.
2. **Mount the workpiece** (the payload) and confirm that it is gripped securely and has no loose parts.
3. **Select the identification routine** and specify the axes to be used (commonly the wrist axes for payload mass and COG, and possibly additional axes for inertia).
4. **Run the routine**, which moves the robot through built-in motions at reduced speed, usually requiring free space around the robot and a safe stop condition.
5. **Review the result**: mass, COG, and often inertia, with a confidence or quality indication on some systems.
6. **Compare** with the CAD and weighed values. Accept, adjust, or repeat.
7. **Store** the result in a load record and assign it to the program section where the payload is held.

**Cautions**

- Identification routines may require the payload to be within the robot's rated range, and some are limited to certain payload masses or axis positions.
- Some routines identify only mass and COG and leave inertia to be entered manually or estimated from geometry.
- Identification of low-mass payloads is hard when the mass is small relative to the robot's own link dynamics and friction uncertainty [Inference].
- Results are only valid for the gripped state. A different grasp or a changed part orientation requires a new record.

---

### Handling Variable Payloads and Multiple Configurations

- **Empty versus loaded**: define separate load records and activate each at grasp and release instants in the program.
- **Part families**: identify representative heavy, light, and offset parts, then interpolate by mass if the controller allows only discrete records. Use a conservative record that bounds the worst case in inertia when interpolating is not possible.
- **Variable fill**: tanks, magazines, and glue reservoirs vary the mass. Use the worst-case value or update the record as the fill state changes.
- **Tool changers**: each tool needs its own record, and the combined load must reference the point where the controller expects the flange.
- **Moving tool mechanisms**: compute and, where possible, identify at the extremes of travel.

---

### Uncertainty and Validation

#### Parameter Covariance

For unweighted least squares with measurement noise variance $\sigma^2$, the estimate's covariance is approximately:

$$\mathrm{Cov}(\hat{\vec\phi})\approx\sigma^2\left(Y_s^{T}Y_s\right)^{-1}$$

The diagonal gives the variance of each parameter. This assumes that errors are independent with equal variance and that the model is correct. Real identification errors also include model mismatch (friction, backlash, sensor crosstalk, mounting compliance), so the covariance is a lower bound on the true uncertainty.

#### Validation Tests

1. **Weighed mass**: identified mass should match the scale value within the scale and sensor tolerance.
2. **Gravity compensation check**: with identified mass and COG, an F/T sensor should read near zero in several orientations.
3. **Cross-validation**: identify with one trajectory, predict wrench on a different trajectory, and compare the residual with noise.
4. **CAD comparison**: discrepancy in mass or COG indicates missing parts or an erroneous model.
5. **Motion test**: run the production path at speed and observe tracking error, current draw, and absence of spurious collision stops.
6. **Repeatability**: repeat identification several times and examine scatter.

#### Sensitivity to Errors

The torque error at a wrist axis from a mass error $\delta m$ at a horizontal distance $d$ is $\delta m\,g\,d$. For example, 0.2 kg error at 0.25 m gives $0.2\times9.81\times0.25\approx0.49$ N·m. Inertia errors matter most at high acceleration, and the controller's sensitivity depends on how it uses the data (feed-forward, collision threshold, speed derating) and varies by vendor.

---

### Common Pitfalls

- Reporting inertia about the wrong point (origin versus COG) relative to what the controller expects.
- Mixing products of inertia with tensor entries, which reverses off-diagonal signs.
- Unit mismatches between kg·m², kg·cm², and kg·mm² (factors of $10^{4}$ and $10^{6}$).
- Rotating the tool only about the vertical axis during static identification, leaving COG and bias unobservable.
- Neglecting sensor bias and drift, so that mass and COG fits absorb the offset.
- Using noisy numerically differentiated accelerations without filtering both regressor and measurements consistently.
- Not scaling regressor columns, giving a spuriously poor condition number and unstable inertia estimates.
- Accepting an inertia tensor that is not positive definite or violates the triangle inequalities.
- Reusing an identification after the grasp, workpiece, cable routing, or tool configuration changes.
- Identifying with the gripper in one finger position and running production with another.
- Comparing identified inertia (about the origin) directly to CAD inertia (about the COG).
- Excess identification speed, which can cause protective stops or loosen the workpiece in the gripper.

---

### Verification Checklist

1. Are mass, COG, and inertia available for every configuration (empty, loaded, open, closed)?
2. Is the reference point (flange origin, tool frame, COG), the axis convention, and the off-diagonal sign convention recorded?
3. Are units consistent with the controller?
4. Does the inertia tensor pass the symmetry, positive definiteness, and triangle-inequality checks?
5. Does the identified mass agree with the weighed mass?
6. Was the identification trajectory rich enough, based on the conditioning metric and the covariance?
7. Does the load stay within the robot's mass-versus-COG envelope, wrist-axis inertia limits, and permissible static torque?
8. Has a validation motion test been completed at production speed?
9. Is the result stored per configuration and traceable to a part number and date?

---

### Conclusion

Moments of inertia describe how a tool and workpiece resist rotational acceleration, and payload identification turns that information into the numbers a controller needs. Analytical and CAD methods supply the first estimate, pendulum measurements confirm single-axis values, and regressor-based identification from F/T or joint-torque data recovers the full ten-parameter set on the real hardware. Success depends on well-designed excitation, proper scaling, physical-feasibility checks, and correct handling of reference points and sign conventions. Mass and COG are generally recovered more reliably than inertia products, so combining a CAD prior with measurement and validating against weighed mass and a motion test is the most dependable practice.

**Related Topics**

- Center of gravity and mass property estimation
- Newton-Euler dynamics of end-effectors
- Robot dynamic parameter identification and base parameters
- Excitation trajectory optimization
- Force/torque sensor calibration and gravity compensation
- Wrist axis load diagrams and permissible inertia verification
- Collision detection thresholds and payload configuration in collaborative robots
- Lightweight tool design to reduce wrist inertia
- Vibration and servo tuning with high load-to-motor inertia ratios