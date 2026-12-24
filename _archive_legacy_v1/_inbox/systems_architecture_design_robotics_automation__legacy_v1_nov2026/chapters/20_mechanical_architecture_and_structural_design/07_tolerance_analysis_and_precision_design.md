## Tolerance Analysis and Precision Design


### Overview

**Tolerance analysis** is the engineering practice of predicting how the allowable variation of individual dimensions, forms, orientations, and positions of parts accumulates into variation of an assembly-level requirement (a gap, an alignment, a tool-center-point position, a bearing preload). **Precision design** is the broader discipline of architecting a mechanism so that its accuracy, repeatability, and stability are achieved by sound principles (kinematic constraint, error budgeting, thermal management, load-path separation) rather than by simply specifying tighter and tighter tolerances.

In robotics and automation systems, these disciplines matter because:

- **Accuracy is the sum of many small errors**: link lengths, joint axis misalignments, bearing runout, encoder eccentricity, gear transmission error, thermal growth, and structural deflection each contribute to tool-center-point error.
- **Tolerance cost grows steeply**: tightening a tolerance by a factor of 2 can raise manufacturing cost significantly (the exact relationship depends on process and feature), so tolerance should be allocated where it has the greatest effect on function.
- **Assembly and interchangeability**: robots, grippers, fixtures, and end-of-arm tooling must mate repeatably across production lots, spares, and field replacement.
- **Calibration limits**: software calibration can remove repeatable (systematic) geometric errors but not random errors, so mechanical repeatability and stability still set the floor.
- **Reliability**: fits, preloads, and clearances determine wear, friction, noise, and fatigue life.

**Key Points**

- Always start from the **functional requirement** at the assembly level, trace the **dimensional chain** that controls it, then allocate and verify tolerances. Tolerancing parts in isolation, without the chain, leads to over- or under-specification.
- Worst-case, statistical (root-sum-square, RSS), and Monte Carlo analyses answer different questions; the choice depends on production volume, consequence of failure, and process capability.
- Precision comes from **deterministic design**: constrain exactly, avoid over-constraint, keep error sources away from the point of interest, control temperature, and make errors repeatable so that they can be calibrated.
- Figures in tolerance and capability discussions depend on standards, processes, and suppliers; verify against the current standard editions and the supplier's capability data.

### Fundamental Concepts

#### Terminology

| Term | Meaning |
| --- | --- |
| Nominal dimension | The ideal or target size from the drawing |
| Tolerance | The total permissible variation of a dimension (upper limit minus lower limit) |
| Limits | The maximum and minimum permitted sizes |
| Deviation | Difference between an actual size and the nominal |
| Fit | The relationship between mating features: clearance, transition, or interference |
| Datum | A theoretically exact reference (plane, axis, point) established from real features, from which other features are located or oriented |
| Accuracy | Closeness of a measured or achieved value to the true or commanded value |
| Precision / repeatability | Closeness of agreement between repeated results under the same conditions |
| Resolution | The smallest increment a sensor or actuator can detect or command |
| Stability | The ability to hold dimensions or position over time and temperature |

Accuracy, repeatability, and resolution are distinct: a robot can have a fine encoder resolution and good repeatability but poor absolute accuracy if its kinematic parameters are wrong. Standards for robot performance testing (for example, ISO 9283) define procedures for pose accuracy and repeatability.

#### Limits and Fits (ISO 286 System)

The ISO system of limits and fits designates a tolerance by a fundamental deviation letter and an **International Tolerance (IT) grade**. Hole-basis fits keep the hole tolerance zone fixed (letter H) and vary the shaft zone.

| Fit class | Example | Behavior |
| --- | --- | --- |
| Clearance | H7/g6, H8/f7 | Always a gap; sliding or running fits |
| Transition | H7/k6, H7/n6 | May be small clearance or small interference; locating fits |
| Interference | H7/p6, H7/s6 | Always interference; press fits |

Representative IT grade widths for a nominal size range of 18 to 30 mm are about 13 µm (IT6), 21 µm (IT7), and 33 µm (IT8); grades scale with nominal size and are tabulated in the standard. [Unverified] Always take exact values from the current ISO 286 tables.

#### Geometric Dimensioning and Tolerancing (GD&T)

Size tolerances alone do not control form, orientation, and location. GD&T (ASME Y14.5; the ISO equivalents are the Geometrical Product Specifications standards, including ISO 1101 for geometric tolerancing) uses **feature control frames** with a tolerance symbol, a tolerance zone value, material condition modifiers, and datum references.

| Category | Characteristics |
| --- | --- |
| Form | Flatness, straightness, circularity (roundness), cylindricity |
| Orientation | Perpendicularity, parallelism, angularity |
| Location | Position, concentricity, symmetry |
| Profile | Profile of a line, profile of a surface |
| Runout | Circular runout, total runout |

Important concepts:

- **Datum reference frame**: three mutually perpendicular planes established by a primary, secondary, and tertiary datum, which should mirror how the part is located in the assembly and in the measurement fixture. A primary datum constrains three degrees of freedom (for example, a plane), a secondary two, and a tertiary one.
- **Material condition modifiers**: at **maximum material condition (MMC)**, a positional tolerance can grow by a **bonus tolerance** equal to the departure of the feature from its MMC size. This reflects the functional fact that a smaller pin in a larger hole has more clearance to absorb positional error.
- **Position tolerance zone**: a cylindrical (or width) zone within which the feature axis or center plane must lie, which is more functional than coordinate (plus/minus) tolerancing and permits a circular rather than a square zone.
- **Envelope principle** (Rule #1 in ASME Y14.5; the independency principle is the default in ISO unless otherwise indicated): defines how size limits constrain form.

#### Fastener and Hole-Pattern Tolerances

For bolted joints, positional tolerance for holes is calculated from the clearance between hole and fastener at MMC:

- **Floating fastener** (clearance holes in both parts): $T = H - F$, where $H$ is the minimum clearance-hole diameter (MMC) and $F$ is the maximum fastener diameter (MMC).
- **Fixed fastener** (threaded hole or press-fit stud in one part): $T = (H - F)/2$ for each part, because the clearance must absorb the positional error of both parts.

**Example**: an M6 bolt with maximum shank diameter 6.0 mm through 6.6 mm minimum clearance holes in both parts: floating tolerance $T = 6.6 - 6.0 = 0.6$ mm (diametral position zone at MMC). If one part is tapped, each part receives $0.3$ mm. Reserve some of this allowance for perpendicularity and thread-clearance effects.

### Tolerance Stack-Up Analysis

A **tolerance stack-up** is a calculation of the variation of an assembly-level dimension as a function of the component dimensions in its **dimensional chain**.

#### Linear (One-Dimensional) Model

For an assembly dimension $Y = \sum_i s_i\, x_i$ with direction signs $s_i = \pm 1$ (positive when increasing $x_i$ increases the gap), the nominal value is

$$Y_{nom} = \sum_i s_i\, x_{i,nom}$$

More generally, for a nonlinear relationship $Y = f(x_1, \dots, x_n)$ (angles, lever arms, kinematic loops), a first-order **sensitivity** analysis linearizes about the nominal:

$$\Delta Y \approx \sum_{i=1}^{n} \frac{\partial f}{\partial x_i}\,\Delta x_i$$

and the sensitivity coefficients $a_i = \partial f / \partial x_i$ replace the $\pm 1$ factors in the formulas below.

#### Worst-Case Analysis

Every dimension simultaneously at its limit in the most unfavorable direction:

$$T_Y = \sum_{i} |a_i|\, t_i$$

where $t_i$ is the one-sided (plus/minus) tolerance of dimension $i$. Worst-case guarantees 100 percent of assemblies meet the requirement if all parts are within tolerance, at the price of tight, expensive individual tolerances. It is appropriate for safety-critical interfaces, low-volume or high-consequence assemblies, and when parts cannot be inspected or sorted.

#### Root-Sum-Square (Statistical) Analysis

If dimensions are independent, approximately normally distributed, centered on nominal, and the tolerance equals $\pm 3\sigma$, then variances add:

$$\sigma_Y = \sqrt{\sum_i a_i^2 \sigma_i^2}, \qquad T_Y^{RSS} = \sqrt{\sum_i \left(a_i\, t_i\right)^2}$$

The RSS tolerance is always less than or equal to the worst-case value, and the benefit grows with the number of contributors. About 99.73 percent of assemblies fall within $\pm T_Y^{RSS}$ under the assumptions (centered normal at $\pm 3\sigma$); the actual yield depends on process centering, shape of the distributions, and independence.

#### Modified RSS and Process Shift

Real processes drift. **Bender's correction** multiplies the RSS result by 1.5 (a commonly cited value) to account for mean shift and tool wear:

$$T_Y^{mRSS} = 1.5\sqrt{\sum_i \left(a_i\, t_i\right)^2}$$

[Inference] The factor 1.5 is a rule of thumb; better practice is to model the actual process mean shift and standard deviation using process data.

#### Process Capability

For a dimension with specification limits LSL and USL, process mean $\mu$, and standard deviation $\sigma$:

$$C_p = \frac{USL - LSL}{6\sigma}, \qquad C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\; \frac{\mu - LSL}{3\sigma}\right)$$

A centered process with $C_p = 1$ has $\sigma = t/3$ for a tolerance $\pm t$. Common minimum targets in industry are $C_{pk} \ge 1.33$ for ordinary characteristics and higher for critical ones. For tolerance analysis, $\sigma_i = t_i/(3 C_{p,i})$ translates capability into standard deviation.

#### Monte Carlo Simulation

Sample each dimension from its assumed distribution (normal, truncated normal, uniform, or measured empirical data), compute the assembly output, and estimate the distribution, yield, and contributions. Monte Carlo handles nonlinear relationships, non-normal distributions, correlated variables, assembly sorting and shimming strategies, and geometric (3D) variation.

#### Comparison of Methods

| Method | Assumptions | Result | Typical use |
| --- | --- | --- | --- |
| Worst-case | Parts only in tolerance | 100 percent conformance, conservative | Safety-critical, small lots, no sampling |
| RSS | Independent, centered, approximately normal | Predicts ±3σ range | High-volume assemblies with capable processes |
| Modified RSS | As RSS plus allowance for shift | Intermediate | Where drift or tool wear is expected |
| Monte Carlo | Any distribution and relationship | Full distribution, yield, sensitivity | Complex or nonlinear chains, 3D, correlated parameters |

### Worked Example: One-Dimensional Stack

**Problem**: A spacer stack inside a housing must leave a gap $G$ between the last spacer and the housing wall (for thermal growth and to avoid binding). The housing internal length is $A = 50.0 \pm 0.10$ mm. Three parts are stacked inside: $B = 12.0 \pm 0.05$, $C = 25.0 \pm 0.05$, $D = 12.5 \pm 0.05$ mm. The gap is

$$G = A - B - C - D$$

with nominal $G = 50.0 - 12.0 - 25.0 - 12.5 = 0.5$ mm. The requirement is $0.2\text{ mm} \le G \le 0.8\text{ mm}$ (no interference, no excessive play).

**Analyses**

- **Worst-case**: $\pm(0.10 + 0.05 + 0.05 + 0.05) = \pm 0.25$ mm, so $G \in [0.25, 0.75]$ mm. Meets the requirement.
- **RSS**: $\sqrt{0.10^2 + 0.05^2 + 0.05^2 + 0.05^2} = \sqrt{0.0175} \approx \pm 0.132$ mm, so $G \in [0.368, 0.632]$ mm at the $\pm 3\sigma$ level.
- **Modified RSS** (factor 1.5): $\approx \pm 0.198$ mm, so $G \in [0.302, 0.698]$ mm.

**Tolerance allocation insight**: to hold $G$ within $\pm 0.25$ mm using four equal contributors, worst-case allocation would require each tolerance to be $0.25/4 = \pm 0.0625$ mm, while RSS allocation would permit $0.25/\sqrt{4} = \pm 0.125$ mm each. The statistical approach allows tolerances about twice as wide, but with the assumptions and risks described above.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 230" width="640" height="230" role="img">
<title>One-Dimensional Tolerance Chain (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">One-Dimensional Tolerance Chain (svg_diagram)</text>
<rect x="60" y="60" width="20" height="90" fill="#bbb" stroke="#333" />
<rect x="560" y="60" width="20" height="90" fill="#bbb" stroke="#333" />
<rect x="80" y="85" width="120" height="40" fill="#e8f1ff" stroke="#333" />
<text x="140" y="109" text-anchor="middle" font-family="sans-serif" font-size="12">B 12.0 ±0.05</text>
<rect x="200" y="85" width="250" height="40" fill="#fff4e0" stroke="#333" />
<text x="325" y="109" text-anchor="middle" font-family="sans-serif" font-size="12">C 25.0 ±0.05</text>
<rect x="450" y="85" width="125" height="40" fill="#e9f7ea" stroke="#333" />
<text x="512" y="109" text-anchor="middle" font-family="sans-serif" font-size="12">D 12.5 ±0.05</text>
<line x1="80" y1="48" x2="560" y2="48" stroke="#333" marker-end="url(#ta)" marker-start="url(#ta)" />
<text x="320" y="44" text-anchor="middle" font-family="sans-serif" font-size="12">A 50.0 ±0.10 (housing internal length)</text>
<line x1="575" y1="165" x2="575" y2="130" stroke="#c0392b" stroke-width="2" marker-end="url(#ta)" />
<text x="575" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c0392b">gap G = A - B - C - D</text>
<text x="320" y="205" text-anchor="middle" font-family="sans-serif" font-size="11">nominal G = 0.5 mm; worst case ±0.25 mm; RSS ±0.132 mm (not to scale at the gap)</text>
</svg>

```python
import numpy as np

# (name, nominal, +/- tolerance, sign in gap equation)
chain = [("A", 50.0, 0.10, +1), ("B", 12.0, 0.05, -1),
         ("C", 25.0, 0.05, -1), ("D", 12.5, 0.05, -1)]

nominal = sum(s * n for _, n, _, s in chain)
worst = sum(t for _, _, t, _ in chain)
rss = np.sqrt(sum(t**2 for _, _, t, _ in chain))
mrss = 1.5 * rss
print(f"nominal gap = {nominal:.3f} mm")
print(f"worst-case  = +/-{worst:.3f} mm")
print(f"RSS         = +/-{rss:.3f} mm")
print(f"modified RSS= +/-{mrss:.3f} mm")

# ---------- Monte Carlo ----------
rng = np.random.default_rng(0)
N = 1_000_000
Cp = 1.0                       # process capability of each dimension
mean_shift_sigmas = 0.5        # off-centering of every part, in units of its sigma

gap = np.zeros(N)
for name, nom, t, sign in chain:
    sigma = t / (3.0 * Cp)
    # shift in the direction that makes the gap smaller (conservative case)
    mu = nom + (-sign) * mean_shift_sigmas * sigma
    gap += sign * rng.normal(mu, sigma, N)

LSL, USL = 0.2, 0.8
sigma_g, mu_g = gap.std(), gap.mean()
cpk = min(USL - mu_g, mu_g - LSL) / (3 * sigma_g)
yield_pct = 100.0 * np.mean((gap >= LSL) & (gap <= USL))
print(f"MC mean = {mu_g:.3f} mm, sigma = {sigma_g:.4f} mm, "
      f"yield = {yield_pct:.4f} %, Cpk(gap) = {cpk:.2f}")
```

**Output** (approximate): nominal 0.500 mm; worst case ±0.250 mm; RSS ±0.132 mm; modified RSS ±0.198 mm; the Monte Carlo yield is effectively 100 percent with a gap Cpk well above 1.33 for this chain, even with the deliberate 0.5σ mean shift, showing that the worst-case tolerances in this example are conservative for a high-volume, capable process.

### Two- and Three-Dimensional Stack-Ups

Real mechanisms involve angles, offsets, and orientation errors. Methods:

- **Vector loop method**: write the closed kinematic loop as a vector equation in each coordinate direction, with link lengths and angles as variables; the sensitivity coefficients are partial derivatives of the loop equations. This handles planar linkages, cam mechanisms, and assemblies with angular contributors.
- **Homogeneous transformation chains**: represent each part-to-part relationship (nominal plus small errors) as a $4\times 4$ transform; propagate small-error twists (three translations and three rotations) through the chain, with errors in a frame amplified by lever arms to the point of interest.
- **Direct linearization method (DLM) and 3D Monte Carlo**: commercial CAT (computer-aided tolerancing) tools implement these with GD&T-aware tolerance zones and assembly constraints, including mating conditions, floating parts, and contact.

For small angular errors the first-order effect of a rotation $\delta\theta$ at distance $r$ from the pivot is a displacement $r\,\delta\theta$ (the lever-arm effect), which is why angular errors of long links dominate end-point error.

### Error Budgets for Robots and Precision Machines

An **error budget** lists each error source, estimates its magnitude and its effect at the point of interest (usually the tool center point, TCP), classifies it as systematic or random, and combines them. Typical categories:

| Category | Examples |
| --- | --- |
| Geometric (kinematic) | Link length errors, joint axis offsets and non-perpendicularity, base and tool frame errors |
| Compliance | Link bending, joint and gearbox deflection under gravity and payload |
| Transmission | Backlash, gear transmission error, hysteresis, encoder eccentricity and interpolation error |
| Bearing and axis | Radial and axial runout, error motions of linear guides (straightness, pitch, yaw, roll) |
| Thermal | Link growth, motor heating, ambient drift, thermal gradients |
| Dynamic | Residual vibration, servo following error, settling |
| Environmental and process | Cable forces, process reaction forces, tool wear, fixtures |
| Measurement | Sensor resolution, calibration uncertainty, reference artifact accuracy |

#### Combination Rules

- Independent random errors combine by RSS: $E_{tot} = \sqrt{\sum E_i^2}$.
- Systematic errors with known sign add algebraically (and can be calibrated out).
- Systematic errors of unknown sign are added in a worst-case (linear) manner, or bounded conservatively.
- Typically both a "worst-case" and an "expected" budget are produced.

#### Example: Planar Two-Link Arm Accuracy

**Given**: two links of 0.4 m each, fully extended (tip at 0.8 m from joint 1). Joint angle uncertainty of each joint is 0.01° ($1.745\times 10^{-4}$ rad), and link length tolerances of ±0.05 mm each.

- Tip error from joint 1 angle: $0.8 \times 1.745\times10^{-4} \approx 0.140$ mm (perpendicular to the arm)
- Tip error from joint 2 angle: $0.4 \times 1.745\times10^{-4} \approx 0.070$ mm (perpendicular to the arm)
- Link length errors: 0.05 mm each along the arm axis

Worst-case sum is about $0.140 + 0.070 + 0.05 + 0.05 \approx 0.31$ mm. The RSS combination is $\sqrt{0.140^2 + 0.070^2 + 0.05^2 + 0.05^2} \approx 0.17$ mm. The joint-angle contribution dominates because of the long lever arm, which is why precision design places the highest-accuracy encoders and stiffest joints at the proximal joints and keeps reach as short as the application allows.

#### Abbe Principle

The **Abbe principle** states that for minimum measurement error, the measurement axis should be collinear with the axis of motion being measured. With an offset $d$ between them and an angular error $\varepsilon$ of the moving carriage, a first-order position error appears:

$$\Delta_{Abbe} = d \cdot \sin\varepsilon \approx d\,\varepsilon$$

**Example**: an angular (pitch or yaw) error of 5 arcseconds ($2.42\times10^{-5}$ rad) with a 200 mm offset between the scale and the tool point gives about 4.8 µm of error. Mitigations: put the scale in line with the tool point, reduce the offset, reduce angular error of the guide, or compensate using measured angular error maps. The related **cosine error** arises from misalignment $\gamma$ of the measuring axis, with error proportional to $L(1 - \cos\gamma) \approx L\gamma^2/2$ (second order, usually small).

#### Thermal Contribution

Thermal expansion of a member is

$$\Delta L = \alpha\, L\, \Delta T$$

**Example**: a 0.5 m link with a 5 K temperature change grows about 57 µm in aluminum ($\alpha \approx 23\times10^{-6}$/K), about 30 µm in steel ($\alpha \approx 12\times10^{-6}$/K), and about 3 µm in Invar ($\alpha \approx 1.3\times10^{-6}$/K). Because these shifts are usually larger than the achievable mechanical repeatability, precision machines control temperature, use symmetrical and low-expansion structures, separate heat sources from the metrology loop, and compensate with temperature sensors.

### Precision Design Principles

#### Exact Constraint (Kinematic) Design

A rigid body has six degrees of freedom. **Exact constraint design** provides exactly as many independent constraints as the degrees of freedom that must be removed, so the part locates deterministically regardless of small dimensional variation, without internal stress from over-constraint. The general mobility count (Maxwell and Grübler) is

$$M = 6(n - 1 - j) + \sum_{i=1}^{j} f_i$$

for $n$ bodies (including the ground), $j$ joints, and $f_i$ degrees of freedom of joint $i$, valid when constraints are independent and without special geometry; practical designs check for hidden over-constraint.

Classic examples:

- **Kinematic coupling**: three balls on one body seating in three V-grooves (or a cone, a vee, and a flat) on the other, providing six point contacts that constrain all six degrees of freedom deterministically; repeatability is limited by contact stiffness, friction, and surface finish, and can reach the sub-micrometer range for well-made, lubricated or preloaded couplings. [Inference] Achievable repeatability depends on materials, loads, and surface quality.
- **Kelvin clamp**: a ball in a trihedral hole, a ball in a V-groove, and a ball on a flat (3 + 2 + 1 constraints).
- **Locating pins**: one round pin (constrains two translations) and one diamond (relieved) pin (constrains one rotation) locate a plate in a plane without over-constraint, unlike two round pins whose center distance tolerance causes interference.

#### Elastic Averaging

When exact constraint is impractical (high stiffness or load-carrying needs), **elastic averaging** uses many compliant contact features so that individual errors average out; it gives high stiffness and load capacity, but is less deterministic and depends on stiffness and friction. Examples: face-spline couplings, multiple-tooth indexers, and preloaded multi-point contacts.

#### Flexures

Flexure hinges and parallel leaf-spring stages guide motion by elastic deformation of thin sections, providing zero backlash, no friction or stick-slip, and no wear, at the cost of limited stroke, parasitic motion (for example, arc motion of a single parallel guide), cross-axis stiffness limitations, and stress limits. Flexure guides are widely used in nanopositioning stages, force sensors, and compliant grippers.

#### Further Principles

- **Separate functions and error paths**: put structural loads in a separate load path from the metrology frame so deformation does not corrupt measurement.
- **Symmetry**: symmetric structures cancel first-order thermal and gravity-induced errors.
- **Minimize the metrology and structural loop**: shorter loops between the tool and workpiece (and between sensor and measured point) reduce error accumulation and sensitivity to drift.
- **Repeatability over accuracy**: favor designs whose errors are repeatable and measurable, since repeatable errors can be calibrated or compensated.
- **Preload and zero play**: preloaded bearings and guides remove clearance, at the cost of friction and stiffness trade-offs; manage preload variation over temperature.
- **Stability over time**: stress-relieved parts, stable materials (cast iron, granite, mineral cast, ceramics, low-expansion alloys), and controlled joint design reduce long-term drift from creep, relaxation, and microslip.
- **Design for assembly and adjustment**: provide a limited number of intentional adjustment points (shims, eccentric bushings, slotted holes with locking, differential screws) instead of relying on every part meeting a tight tolerance.

### Tolerance Allocation

**Allocation** distributes the assembly-level tolerance among the contributing parts.

1. **Equal allocation**: $t_i = T_Y / \sum |a_i|$ for worst-case (or $T_Y/(\sqrt{n}\,|a_i|)$ for RSS); simple but ignores cost.
2. **Proportional allocation**: scales tolerances in proportion to nominal size or process capability, reflecting that larger features are naturally harder to hold.
3. **Cost-optimal allocation**: minimize total manufacturing cost subject to meeting the assembly requirement, using a cost-tolerance model such as $C_i(t_i) = c_{0,i} + c_{1,i}/t_i^{k}$ (a reciprocal or power model is common). With a worst-case constraint $\sum a_i t_i = T_Y$, the optimum shifts tolerance to the features where cost rises least when loosened.
4. **Sensitivity-weighted allocation**: tight tolerances where the sensitivity $|a_i|$ is high (long lever arms, angular features near the datum) and looser elsewhere.
5. **Process-capability-based allocation**: set tolerances using actual process capability and verify $C_{pk}$ for each characteristic.

#### Typical Process Capability Ranges

[Inference] The following ranges are order-of-magnitude orientation only. Achievable tolerance depends on feature size, material, fixturing, machine condition, and supplier; use the actual supplier's capability data.

| Process | Typical general tolerance range (approx.) | Higher-precision capability (approx.) |
| --- | --- | --- |
| CNC milling | ±0.05 to ±0.1 mm | ±0.01 mm or better with care |
| CNC turning | ±0.02 to ±0.05 mm | ±0.005 mm |
| Grinding | ±0.005 to ±0.01 mm | ±0.001 mm or better |
| Jig boring, honing, lapping | ±0.005 mm | submicron to micron level |
| Die casting | ±0.1 to ±0.3 mm | tighter with machining |
| Sheet metal laser cutting | ±0.1 mm | tighter on small parts |
| Sheet metal bending | ±0.2 to ±0.5 mm (angle ±0.5 to ±1 degree) | tighter with tooling control |
| Injection molding | ±0.05 to ±0.2 mm | tighter with process control |
| Metal additive manufacturing | ±0.1 to ±0.2 mm | with machining of critical features |
| Polymer 3D printing (FDM) | ±0.2 to ±0.5 mm | limited by process |

### Kinematic Calibration

Robot accuracy is much worse than repeatability if the controller uses nominal kinematic parameters. **Kinematic calibration** estimates the true geometric parameters (link lengths, joint offsets, axis orientations) by measuring TCP poses with an external instrument (laser tracker, photogrammetry, CMM, or a touch-probe artifact) and fitting a parametric error model.

Given measured positions $\mathbf{p}_k$ at joint configurations $\mathbf{q}_k$ and a kinematic model $\mathbf{p}(\mathbf{q}, \boldsymbol{\theta})$ with parameter vector $\boldsymbol{\theta}$, solve the nonlinear least-squares problem

$$\min_{\boldsymbol{\theta}} \sum_k \left\| \mathbf{p}_k - \mathbf{p}(\mathbf{q}_k, \boldsymbol{\theta}) \right\|^2$$

typically by Gauss-Newton or Levenberg-Marquardt iteration:

$$\Delta\boldsymbol{\theta} = \left(\mathbf{J}^T\mathbf{J} + \lambda\mathbf{I}\right)^{-1}\mathbf{J}^T\mathbf{e}$$

where $\mathbf{J}$ is the identification Jacobian (sensitivity of predicted position to parameters) and $\mathbf{e}$ the residual vector. Parameters must be identifiable (a parameterization with no redundancy, such as the modified Denavit-Hartenberg or similar minimal conventions) and the measurement poses should be well distributed over the workspace and orientations to avoid poor conditioning.

```python
import numpy as np
from scipy.optimize import least_squares

def fk(q, theta):
    """Planar 2R forward kinematics with parameters
       theta = [l1, l2, off1, off2] (lengths in m, angle offsets in rad)."""
    l1, l2, o1, o2 = theta
    a1 = q[:, 0] + o1
    a12 = q[:, 0] + q[:, 1] + o1 + o2
    x = l1 * np.cos(a1) + l2 * np.cos(a12)
    y = l1 * np.sin(a1) + l2 * np.sin(a12)
    return np.column_stack([x, y])

rng = np.random.default_rng(3)
theta_nom = np.array([0.400, 0.400, 0.0, 0.0])
theta_true = np.array([0.40012, 0.39991, 2.0e-4, -3.0e-4])   # unknown "real" robot

# Measurement poses spread across the workspace
q = np.column_stack([rng.uniform(-1.2, 1.2, 60), rng.uniform(0.3, 2.4, 60)])
meas = fk(q, theta_true) + rng.normal(0, 5e-6, (60, 2))       # 5 um instrument noise

res0 = np.linalg.norm(fk(q, theta_nom) - meas, axis=1)
fit = least_squares(lambda th: (fk(q, th) - meas).ravel(), theta_nom, method="lm")
res1 = np.linalg.norm(fk(q, fit.x) - meas, axis=1)

print("identified parameters:", np.round(fit.x, 6))
print(f"RMS error before calibration: {1e3*np.sqrt(np.mean(res0**2)):.3f} mm")
print(f"RMS error after calibration : {1e3*np.sqrt(np.mean(res1**2)):.4f} mm")
```

**Output** (approximate): the identified parameters approach the true values; the RMS position error drops from a few tenths of a millimeter to a few micrometers, limited by the injected measurement noise. In real robots, residual error after calibration is limited by non-geometric effects (compliance, backlash, thermal drift, encoder errors) and by measurement uncertainty, so achieved accuracy is typically worse than this idealized example.

**Practices**

- Calibrate under representative payload, temperature, and speed conditions, and include compliance (gravity-induced deflection) terms if loads vary.
- Validate on independent poses not used in the fit.
- Re-calibrate after collisions, gearbox or motor replacement, and tool changes.
- Treat the calibrated parameters and measurement conditions as controlled configuration data.

### Measurement, Metrology, and Verification

- **Measurement uncertainty**: a common rule is that the measurement system's uncertainty should be a small fraction (often one tenth, sometimes one quarter to one third in practice) of the tolerance being verified. Uncertainty includes instrument resolution, calibration, temperature, fixturing, probing, and operator effects.
- **Measurement system analysis (MSA/GR&R)**: gauge repeatability and reproducibility studies quantify measurement variation relative to tolerance and process variation.
- **Instruments**: calipers and micrometers (general), height gauges and indicators, coordinate measuring machines (CMMs) for GD&T verification, optical and laser scanners, laser trackers and interferometers for large or axis-level calibration, ball-bar tests for machine contouring, autocollimators and electronic levels for angular errors.
- **Temperature**: dimensional metrology is referenced to 20 °C; parts and instruments should be thermally soaked, and temperature compensation applied for precision work.
- **Datum simulation in inspection**: inspect on the datum reference frame defined by the drawing, using fixtures or CMM alignment that replicate functional constraints.
- **First article and statistical process control (SPC)**: confirm initial conformance and monitor $C_{pk}$ and trends in production, using control charts for critical characteristics.

### Design Workflow

```mermaid
flowchart TD
    A[Define functional requirements at assembly level: gap, alignment, TCP accuracy] --> B[Identify critical characteristics and dimensional chains]
    B --> C[Choose constraint scheme: exact constraint, datums, adjustments]
    C --> D[Build error budget: geometric, thermal, compliance, transmission, measurement]
    D --> E[Allocate tolerances: sensitivity, capability, cost]
    E --> F[Analyze: worst-case, RSS, Monte Carlo, 3D tolerance software]
    F --> G{Requirement met with margin?}
    G -- No --> H[Revise design: datums, adjusters, tolerances, process, calibration]
    H --> D
    G -- Yes --> I[Release GD&T drawings, inspection plan, capability targets]
    I --> J[First article, process capability study, SPC]
    J --> K[Calibrate, compensate, and verify assembly performance]
```

### Strategies to Reduce Dependence on Tight Tolerances

| Strategy | Description | Trade-off |
| --- | --- | --- |
| Adjustment | Shims, eccentric bushings, slotted holes, set screws, differential screws | Added parts and labor; need locking and long-term stability |
| Selective assembly (matched parts) | Measure and sort parts into bins, pair by size | Inventory and logistics complexity |
| Match machining and line boring | Machine mating features together in one setup | Parts become non-interchangeable |
| In-situ finishing | Final machining or grinding after assembly | Cost, process control |
| Floating or compliant mounts | Allow self-alignment (flexible couplings, spherical bearings) | Reduced stiffness, added play |
| Kinematic location | Deterministic positioning regardless of size variation | Limited stiffness and load capacity |
| Software calibration and compensation | Measure errors and correct in the controller | Needs repeatable errors, calibration time, and re-calibration |
| Closed-loop metrology | Direct measurement of end-effector or workpiece position | Sensor cost, line-of-sight and robustness issues |
| Datum features designed into parts | Precision-ground reference surfaces and pin seats on otherwise looser parts | Added operations |

### Common Pitfalls

- Specifying tolerances without identifying the functional requirement and dimensional chain, resulting in either excessive cost or failure to assemble.
- Applying RSS to a small number of dimensions, to non-random errors (systematic, thermal, wear), or to non-independent contributors, and over-claiming yield.
- Ignoring process mean shift and tool wear (assuming perfect centering).
- Datum schemes that do not match assembly constraints or measurement setups, producing parts that inspect well but do not fit.
- Over-constraining assemblies (two round locating pins, multiple redundant guides) so that small dimensional errors cause binding, stress, and wear.
- Neglecting form and orientation errors (flatness, perpendicularity, runout) in the stack, treating dimensions as perfect geometry.
- Overlooking thermal effects, gravity deflection, and joint compliance that dwarf machined tolerances.
- Assuming robot accuracy equals repeatability and skipping calibration, or conversely expecting calibration to correct random errors, backlash, or drift.
- Putting tight tolerances on low-sensitivity features while leaving high-sensitivity features (long lever arms, angular alignments) loose.
- Relying on measurement systems with insufficient resolution or uncontrolled temperature to verify tight tolerances.
- Using tolerance tables from handbooks as guarantees rather than as starting points to confirm with the actual process and supplier.
- Treating the tolerance analysis as a one-time exercise instead of updating it with measured process data and design changes.

### Design Checklist

- Is the assembly-level functional requirement quantified, with acceptance limits and consequence of failure?
- Have all contributors to the dimensional chain (including form, orientation, thermal, and compliance effects) been identified?
- Are sensitivity coefficients known, and are the highest-sensitivity features toleranced and controlled appropriately?
- Does the datum scheme reflect how parts are located in the assembly and measured in inspection?
- Is the constraint scheme deterministic (exact constraint or deliberate elastic averaging), with intentional adjustments where needed?
- Was the analysis method (worst-case, RSS, Monte Carlo) chosen to match volume, risk, and process capability data, and are assumptions documented?
- Is the error budget closed at the TCP, and which errors are calibratable versus random?
- Are thermal expansion, temperature gradients, and stability over time addressed?
- Does the measurement plan have adequate uncertainty and capability metrics ($C_{pk}$ targets) and SPC for critical characteristics?
- Are calibration, re-calibration triggers, and configuration control defined?

**Conclusion**

Tolerance analysis and precision design translate functional accuracy requirements into manufacturable, assemblable, and measurable specifications. Success depends on identifying the dimensional chains that matter, applying the appropriate analysis method (worst-case for high-consequence interfaces, statistical and Monte Carlo where capable processes justify them), and allocating tolerance according to sensitivity and cost. Beyond tolerances, precision comes from design principles: exact constraint, Abbe-compliant layouts, thermal symmetry and low expansion, separation of structural and metrology loops, and repeatable errors that calibration can remove. In robotic systems, long lever arms, compliant joints, and thermal drift make a complete error budget and kinematic calibration essential, while verification with capable metrology and process control keeps production performance aligned with the design.

**Related Topics**

- GD&T and ISO GPS specification practice
- Tolerance analysis software and 3D Monte Carlo methods
- Kinematic calibration and error compensation of robot manipulators
- Flexure design and nanopositioning stages
- Bearings, linear guides, and preload design
- Thermal management and thermal error compensation
- Measurement system analysis and uncertainty evaluation
- Process capability, SPC, and Six Sigma methods
- Link design, stiffness, and deflection
- Vibration, resonance, and damping