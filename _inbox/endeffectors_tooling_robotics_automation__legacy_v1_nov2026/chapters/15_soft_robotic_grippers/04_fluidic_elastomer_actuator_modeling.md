## Fluidic Elastomer Actuator Modeling


### Introduction and Scope

A **fluidic elastomer actuator** is a soft body of rubber-like material containing sealed cavities. Pressurizing a working fluid (usually air, sometimes water or oil) inflates the cavities and the body deforms. Geometry, wall thickness, and embedded constraints (strain-limiting layers, fibers) steer the inflation into bending, extension, contraction, or twist. In grippers, these actuators are the fingers or the whole enveloping body.

**Modeling** these actuators means predicting, from geometry, material, and input pressure or volume, the quantities that matter for design and control:

- Deformed shape (bend angle, tip position, curvature)
- Output force (blocked force, force at the contact location, stiffness)
- Internal strain and stress (for burst and fatigue margin)
- Dynamics (fill and release time, viscoelastic lag, hysteresis)

This reference covers:

- Modeling goals and the hierarchy of model fidelity
- Continuum mechanics and hyperelastic constitutive modeling
- Thin-wall and instability analysis
- Energy-based and analytical actuator models
- Reduced-order kinematic and dynamic models for control
- A load-line model for grasp prediction
- Pneumatic circuit and hysteresis dynamics
- Finite element modeling practice and calibration
- Data-driven and hybrid modeling, validation, and uncertainty
- Failure modes, safety, and model selection

Terms used throughout:

- **Gauge pressure** is pressure relative to the surrounding atmosphere.
- **Hyperelastic** describes a material whose stress follows from a strain-energy density function $W$, with nonlinear stress-strain behavior at large strain.
- **Nominal stress** is force per unit undeformed area. **Cauchy (true) stress** is force per unit deformed area.
- **Blocked force** is the tip force measured with the tip prevented from moving. **Free displacement** is the tip motion with no external load.
- The literature often abbreviates "fluidic elastomer actuator" as FEA, which collides with "finite element analysis." This reference writes **FEM** for the finite element method and spells out the actuator name.

**Key Points**

- No single model serves every purpose. Analytical models support early sizing, reduced-order models support real-time control, and nonlinear finite element models support detailed design and strain checks.
- The material model drives accuracy. Fit hyperelastic parameters from tests that include biaxial-like states, not only uniaxial tension, because inflating walls are strained biaxially.
- Free bend angle and blocked force are separate outputs. Predict both.
- Thin-walled inflating cavities can have a **limit point** in the pressure-deformation curve. Pressure-controlled simulations then fail or snap, and volume-controlled formulations are more robust.
- Soft actuators are hysteretic and rate dependent. A model that ignores this is adequate for quasi-static trends but not for precise closed-loop control.
- Every model needs experimental validation. Results depend on material batch, cure conditions, temperature, wall-thickness variation, and bonding quality. Values here are illustrative unless stated otherwise.

---

### Modeling Objectives and Hierarchy

| Level | Typical method | Inputs | Outputs | Cost [Inference] | Primary use |
| --- | --- | --- | --- | --- | --- |
| Scaling and analytical | Thin-wall stress, bilayer curvature, virtual work | Geometry, a few material constants | Order-of-magnitude pressure, bend angle, force | Negligible | Concept sizing |
| Constant-curvature kinematics | Piecewise constant curvature (PCC) with an empirical $\kappa(P)$ map | Measured pressure-curvature data | Tip pose, Jacobian | Microseconds to milliseconds | Control, planning |
| Cosserat rod | 1D continuum with actuation loads | Stiffness, actuation load functions | Shape, internal loads, dynamics | Milliseconds | Dynamics, contact-rich control |
| Nonlinear FEM | Hyperelastic, hybrid elements, contact | CAD, fitted material, loads | Full strain and stress fields, shape, force | Minutes to hours | Design, strain and burst-margin checks |
| Data-driven | Regression, neural networks | Experimental input-output data | Pressure-to-shape or force maps | Training offline, fast inference | Control of a specific built device |
| Hybrid | Physics model plus learned correction | Both | Both | Varies | Production calibration |

```mermaid
flowchart TD
    A["Design question or control need"] --> B{"Need field quantities such as peak strain?"}
    B -->|"Yes"| C["Nonlinear FEM with fitted hyperelastic model"]
    B -->|"No"| D{"Need real-time or embedded model?"}
    D -->|"Yes"| E{"Physics known well enough?"}
    E -->|"Yes"| F["PCC or Cosserat reduced-order model"]
    E -->|"No"| G["Data-driven or hybrid model"]
    D -->|"No"| H["Analytical or energy-based estimate"]
    C --> I["Calibrate and validate on prototypes"]
    F --> I
    G --> I
    H --> I
    I --> J["Refine or accept"]
```

---

### Continuum Mechanics Foundations

#### Kinematics

A material point at reference position $\mathbf{X}$ moves to $\mathbf{x}(\mathbf{X})$. The **deformation gradient** is:

$$\mathbf{F} = \frac{\partial \mathbf{x}}{\partial \mathbf{X}}$$

The left Cauchy-Green tensor is $\mathbf{B} = \mathbf{F}\mathbf{F}^{T}$. Its invariants, written with the principal stretches $\lambda_1,\lambda_2,\lambda_3$ (the eigenvalues of $\mathbf{F}$'s stretch part), are:

$$I_1 = \lambda_1^2 + \lambda_2^2 + \lambda_3^2, \qquad I_2 = \lambda_1^2\lambda_2^2 + \lambda_2^2\lambda_3^2 + \lambda_3^2\lambda_1^2, \qquad I_3 = (\lambda_1\lambda_2\lambda_3)^2$$

#### Incompressibility

Elastomers are nearly incompressible (Poisson's ratio close to 0.5). Modeling them as exactly incompressible imposes:

$$J = \det\mathbf{F} = \lambda_1\lambda_2\lambda_3 = 1$$

The stress then contains an indeterminate hydrostatic part $p$ (a Lagrange multiplier). For an incompressible hyperelastic material with energy $W(I_1,I_2)$, the Cauchy stress is:

$$\boldsymbol{\sigma} = -p\,\mathbf{I} + 2\frac{\partial W}{\partial I_1}\mathbf{B} - 2\frac{\partial W}{\partial I_2}\mathbf{B}^{-1}$$

Finite element codes handle this with **hybrid (mixed displacement-pressure) elements** or by assigning a large bulk modulus. Standard displacement-only elements suffer volumetric locking, which makes the model artificially stiff.

#### Pressure Loading and Cavity Volume

Inflation pressure acts as a **follower load**: it always acts normal to the current deformed cavity surface. For a closed cavity of volume $V_c(\mathbf{u})$, a convenient variational statement for a **volume-controlled** problem is the potential:

$$\Pi(\mathbf{u},P) = \int_{\Omega} W(\mathbf{F})\,dV - P\left(V_c(\mathbf{u}) - V_{target}\right)$$

Stationarity with respect to the displacement $\mathbf{u}$ yields equilibrium with the pressure traction. Stationarity with respect to $P$ enforces $V_c = V_{target}$, so $P$ plays the role of a Lagrange multiplier that the solver computes. The cavity volume follows from the divergence theorem, $V_c = \frac{1}{3}\oint \mathbf{x}\cdot\mathbf{n}\,da$, with $\mathbf{n}$ the outward normal of the cavity.

In a **pressure-controlled** problem, $P$ is prescribed and the potential is $\Pi = \int W\,dV - P\,V_c(\mathbf{u})$. This distinction matters for stability, as shown in the instability section below.

---

### Constitutive Modeling

#### Common Strain-Energy Functions

| Model | Strain-energy density | Parameters | Notes |
| --- | --- | --- | --- |
| Neo-Hookean | $W = C_{10}(I_1 - 3)$, with $\mu = 2C_{10}$ | 1 | Moderate strains, no strain stiffening |
| Mooney-Rivlin | $W = C_{10}(I_1-3) + C_{01}(I_2-3)$ | 2 | Moderate-to-large strains |
| Yeoh | $W = C_{10}(I_1-3) + C_{20}(I_1-3)^2 + C_{30}(I_1-3)^3$ | 3 | Widely used for silicone actuators, captures stiffening |
| Ogden | $W = \sum_i \frac{2\mu_i}{\alpha_i^2}\left(\lambda_1^{\alpha_i}+\lambda_2^{\alpha_i}+\lambda_3^{\alpha_i}-3\right)$ | $2N$ | Flexible fit over several deformation modes |
| Gent, Arruda-Boyce | Limiting-chain-extensibility forms | 2 to 3 | Physically motivated stiffening at large stretch |

The initial shear modulus is $\mu_0 = 2C_{10}$ for neo-Hookean and Yeoh, $\mu_0 = 2(C_{10}+C_{01})$ for Mooney-Rivlin, and $\mu_0 = \sum_i \mu_i$ for Ogden. For incompressible materials at small strain, $E \approx 3\mu_0$.

#### Closed-Form Nominal Stress for Homogeneous Tests

Three homogeneous deformation modes are used for calibration. Each assumes incompressibility and a stress-free lateral surface.

| Mode | Stretches | Nominal stress $s$ (Yeoh) | $I_1$ |
| --- | --- | --- | --- |
| Uniaxial tension | $\lambda,\ \lambda^{-1/2},\ \lambda^{-1/2}$ | $2(\lambda-\lambda^{-2})\,W'$ | $\lambda^2 + 2/\lambda$ |
| Equibiaxial tension | $\lambda,\ \lambda,\ \lambda^{-2}$ | $2(\lambda-\lambda^{-5})\,W'$ | $2\lambda^2 + \lambda^{-4}$ |
| Planar (pure shear) | $\lambda,\ 1,\ \lambda^{-1}$ | $2(\lambda-\lambda^{-3})\,W'$ | $\lambda^2 + 1 + \lambda^{-2}$ |

where for Yeoh, with $x = I_1 - 3$:

$$W' = \frac{\partial W}{\partial I_1} = C_{10} + 2C_{20}\,x + 3C_{30}\,x^{2}$$

For Mooney-Rivlin under uniaxial tension, $s = 2(\lambda-\lambda^{-2})\left(C_{10} + C_{01}/\lambda\right)$. For Ogden under uniaxial tension, $s = \sum_i \frac{2\mu_i}{\alpha_i}\left(\lambda^{\alpha_i-1} - \lambda^{-\alpha_i/2-1}\right)$. Cauchy stress follows from $\sigma = \lambda\,s$ in uniaxial tension.

Yeoh stress is **linear** in the coefficients $C_{10},C_{20},C_{30}$, so fitting a Yeoh model to stress-stretch data is a linear least-squares problem.

#### Viscoelasticity, Hysteresis, and Softening

Real silicones and polyurethanes dissipate energy. The consequences for actuator modeling are:

- **Hysteresis:** the inflation and deflation paths differ, so shape depends on pressure history.
- **Creep and stress relaxation:** shape drifts under constant pressure, and force decays under constant deformation.
- **Mullins effect:** the first loading cycle is softer than later cycles. Pre-cycle specimens and actuators before characterization.

A common time-domain description is the **Prony series** for the shear relaxation modulus:

$$G(t) = G_\infty + \sum_{i=1}^{N} G_i\,e^{-t/\tau_i}, \qquad g_i = \frac{G_i}{G_0},\quad G_0 = G_\infty + \sum_i G_i$$

FEM codes typically take the normalized terms $g_i$ and time constants $\tau_i$ alongside the instantaneous hyperelastic response. [Inference] Real elastomers have a broad relaxation spectrum, so two to four terms usually capture the range that matters for a given pressurization rate.

#### Test Methods and Calibration

| Test | Purpose | Reference methods (verify current revision) |
| --- | --- | --- |
| Uniaxial tension | Baseline stress-stretch curve, elongation at break | ASTM D412, ISO 37 |
| Planar tension (pure shear) | Second deformation mode | Specimen wide relative to its length |
| Equibiaxial (bulge or biaxial stretch) | Strain state of inflating walls | Bulge test or biaxial rig |
| Cyclic loading | Hysteresis, Mullins softening | Repeat to a stabilized cycle |
| Stress relaxation | Prony series | Hold at fixed stretch |
| Tear strength | Failure modeling | ASTM D624 |
| Durometer hardness | Quick quality check only | ASTM D2240 |

Fit parameters to **several modes at once** with strain measurement by digital image correlation or video extensometry. Fitting only uniaxial data can give a model that is accurate in tension and wrong in the biaxial states that inflating walls experience.

**Example: Fitting a Yeoh model**

The script below builds the Yeoh design matrix for uniaxial data and recovers the coefficients by linear least squares. It generates synthetic data from known coefficients so that recovery can be checked. Replace the synthetic stress with measured nominal stress to use it on real data.

```python
import numpy as np

def yeoh_uniaxial_matrix(lam):
    """Columns multiply C10, C20, C30; rows give nominal stress s [same units as C]."""
    i1 = lam**2 + 2.0 / lam
    x = i1 - 3.0
    a = 2.0 * (lam - lam**-2)
    return np.column_stack([a, 2.0 * a * x, 3.0 * a * x**2])

def yeoh_equibiaxial_stress(lam, c):
    i1 = 2.0 * lam**2 + lam**-4
    x = i1 - 3.0
    wp = c[0] + 2.0 * c[1] * x + 3.0 * c[2] * x**2
    return 2.0 * (lam - lam**-5) * wp

# Synthetic "measurement" generated from known coefficients [MPa]
c_true = np.array([0.05, 0.002, 0.0001])
lam = np.linspace(1.05, 4.0, 60)
A = yeoh_uniaxial_matrix(lam)
s_meas = A @ c_true

c_fit, *_ = np.linalg.lstsq(A, s_meas, rcond=None)

# Sanity checks: initial moduli and a tangent-stiffness (stability) check
mu0 = 2.0 * c_fit[0]
E0 = 3.0 * mu0
ds = np.gradient(A @ c_fit, lam)
assert np.all(ds > 0), "Fitted model shows softening: re-fit or restrict the strain range"

print(f"C10={c_fit[0]:.5f} C20={c_fit[1]:.5f} C30={c_fit[2]:.5f} MPa")
print(f"mu0={mu0:.4f} MPa  E0={E0:.4f} MPa")
l2 = np.array([2.0])
print(f"uniaxial   lam=2.0  s={(yeoh_uniaxial_matrix(l2) @ c_fit)[0]:.4f} MPa")
print(f"equibiaxial lam=2.0  s={yeoh_equibiaxial_stress(l2, c_fit)[0]:.4f} MPa")
```

**Output**

```plaintext
C10=0.05000 C20=0.00200 C30=0.00010 MPa
mu0=0.1000 MPa  E0=0.3000 MPa
uniaxial   lam=2.0  s=0.2072 MPa
equibiaxial lam=2.0  s=0.3069 MPa
```

The coefficients are recovered exactly because the data are noise-free. The last two lines illustrate that a model fitted in one mode makes a different prediction in another mode at the same stretch, which is why multi-mode data matter. [Inference] With real data, coefficients from unconstrained fits can be non-physical (for example a negative $C_{20}$ that produces softening), so keep the stability check and restrict the fit to the strain range the actuator actually sees.

---

### Thin-Wall and Instability Analysis

#### Membrane Stress Estimates

For a thin-walled pressurized shell with mean radius $r$ and wall thickness $t$, the membrane (Cauchy) stresses are approximately:

$$\sigma_{sphere} = \frac{P\,r}{2\,t}, \qquad \sigma_{\theta,cyl} = \frac{P\,r}{t}, \qquad \sigma_{z,cyl} = \frac{P\,r}{2\,t}\ \text{(closed ends)}$$

**Example: Tube wall stress**

A tube has inner radius 10 mm and outer radius 12 mm, with $P = 100\ \text{kPa}$. The thin-wall hoop stress with the mean radius (11 mm) is:

$$\sigma_\theta \approx \frac{(100\times10^{3})(0.011)}{0.002} = 0.55\ \text{MPa}$$

The small-strain Lamé solution gives an inner-surface hoop stress of $P\,(r_o^2 + r_i^2)/(r_o^2 - r_i^2) \approx 0.554\ \text{MPa}$ and an outer-surface value of about $0.455\ \text{MPa}$. The thin-wall formula is a reasonable screening value here. [Inference] Elastomers strain well beyond the small-strain assumption, so use the thin-wall and Lamé results for stress scaling only and use FEM for design checks.

#### The Limit-Point Instability

Consider a thin spherical neo-Hookean membrane with initial radius $R_0$, initial thickness $t_0$, and shear modulus $\mu$, inflated to radius $r = \lambda R_0$. Equilibrium gives:

$$P = \frac{2\mu\,t_0}{R_0}\left(\lambda^{-1} - \lambda^{-7}\right)$$

The pressure rises, reaches a **maximum** where $dP/d\lambda = 0$, then falls as the membrane thins and stretches further. Setting the derivative to zero gives $\lambda^6 = 7$, so:

$$\lambda_{crit} = 7^{1/6} \approx 1.38, \qquad P_{max} \approx 1.24\,\frac{\mu\,t_0}{R_0}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-label="Balloon pressure versus stretch with limit point (svg_diagram)">

<title>Thin-Wall Balloon Pressure versus Stretch (svg_diagram)</title>

<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Thin-Wall Balloon Pressure versus Stretch (svg_diagram)</text>

<line x1="80" y1="260" x2="590" y2="260" stroke="currentColor" stroke-width="2" />

<line x1="80" y1="260" x2="80" y2="50" stroke="currentColor" stroke-width="2" />

<g stroke="currentColor" stroke-width="1">

<line x1="80" y1="260" x2="80" y2="266" />

<line x1="200" y1="260" x2="200" y2="266" />

<line x1="320" y1="260" x2="320" y2="266" />

<line x1="440" y1="260" x2="440" y2="266" />

<line x1="560" y1="260" x2="560" y2="266" />

<line x1="74" y1="200" x2="80" y2="200" />

<line x1="74" y1="140" x2="80" y2="140" />

<line x1="74" y1="80" x2="80" y2="80" />

</g>

<g font-size="12" fill="currentColor" text-anchor="middle">

<text x="80" y="282">1.0</text>

<text x="200" y="282">1.5</text>

<text x="320" y="282">2.0</text>

<text x="440" y="282">2.5</text>

<text x="560" y="282">3.0</text>

</g>

<g font-size="12" fill="currentColor" text-anchor="end">

<text x="70" y="204">0.2</text>

<text x="70" y="144">0.4</text>

<text x="70" y="84">0.6</text>

</g>

<polyline points="80,260 92,187.5 104,141.2 128,93.7 152,77 171,74 200,77.6 248,90.8 320,112.3 440,140.5 560,160.1" fill="none" stroke="currentColor" stroke-width="3" />

<circle cx="171" cy="74" r="5" fill="currentColor" />

<text x="185" y="62" font-size="12" fill="currentColor">Limit point: λ = 7^(1/6), about 1.38</text>

<text x="95" y="228" font-size="12" fill="currentColor">Rising branch: stable under pressure control</text>

<text x="300" y="190" font-size="12" fill="currentColor">Falling branch: unstable under pressure control</text>

<text x="335" y="305" text-anchor="middle" font-size="12" fill="currentColor">Stretch λ = r / R0</text>

<text x="26" y="155" font-size="12" fill="currentColor" transform="rotate(-90 26 155)" text-anchor="middle">P* = P R0 / (2 μ t0)</text>

<text x="320" y="328" text-anchor="middle" font-size="12" fill="currentColor">Schematic plot of P* = 1/λ − 1/λ^7 for a neo-Hookean thin spherical membrane</text>

</svg>

**Example: Ballooning pressure**

With $\mu = 100\ \text{kPa}$ and $t_0/R_0 = 0.1$:

$$P_{max} \approx 1.24 \times 100\ \text{kPa} \times 0.1 \approx 12.4\ \text{kPa}$$

A thin, weakly supported chamber wall of this proportion balloons locally at low pressure instead of transmitting load through the intended deformation. Designers avoid this by thickening walls, adding fiber or fabric reinforcement, and shaping chambers so that wall contact or geometry takes over before the membrane runs away.

**Implications for modeling**

- Under **pressure control**, the system has no stable equilibrium beyond the limit point. A static solver with a monotonic pressure ramp fails to converge or jumps, and a real actuator can snap or burst.
- Under **volume control**, volume increases monotonically with stretch, so the solver can follow the falling-pressure branch.
- Equilibrium under a pressure source is stable only if the second derivative of the potential is positive. With a generalized coordinate $q$, energy $U(q)$, and cavity volume $V(q)$, that condition is $\frac{d^2U}{dq^2} - P\,\frac{d^2V}{dq^2} > 0$.
- Strain-stiffening models (Yeoh, Gent, Arruda-Boyce) can remove or shift the limit point for real elastomers that stiffen at large stretch. [Inference] Whether a real wall shows the instability depends on its stiffening behavior and on geometry, so check by simulation with a fitted model and by test.

---

### Analytical and Energy-Based Actuator Models

#### Principle of Virtual Work

For a quasi-static actuator driven by pressure $P$ with generalized coordinate $q$ (bend angle, length, and so on), elastic energy $U(q)$, cavity volume $V(q)$, and external generalized force $\tau_{ext}$ acting on $q$, equilibrium requires:

$$P\,\frac{dV}{dq} = \frac{dU}{dq} + \tau_{ext}$$

This single relation gives the free response ($\tau_{ext}=0$), the blocked force, and the full pressure-force-displacement behavior, provided $U(q)$ and $V(q)$ are known. Both can be extracted from FEM or measured: $V(q)$ from fluid displaced into the actuator at several shapes, and $U(q)$ from the pressure-integrated work.

**Example: Linear-spring energy model for a bending finger**

Assume a bending finger with effective cavity volume gradient $c_v = dV/d\theta = 2.0\times10^{-6}\ \text{m}^3/\text{rad}$ (2 mL per radian) and a linear torsional stiffness $k_\theta = 0.05\ \text{N·m/rad}$ so that $U = \tfrac{1}{2}k_\theta\theta^2$. The free response is:

$$P = \frac{k_\theta\,\theta}{c_v}$$

At $\theta = 2$ rad this gives $P = 0.05\times 2 / (2\times10^{-6}) = 50\ \text{kPa}$. For the blocked case, the pressure torque is $P\,c_v$ and the tip force at distance $L$ from the base is:

$$F_b = \frac{P\,c_v}{L}$$

At 50 kPa with $L = 0.10$ m: $F_b = (50\times10^{3})(2\times10^{-6})/0.10 = 1.0\ \text{N}$.

[Inference] Constant $c_v$ and constant $k_\theta$ are strong simplifications. In real actuators both vary with shape and pressure because walls bulge, touch, and stiffen. Treat this model as a skeleton to be filled with FEM- or test-derived functions $V(\theta)$ and $U(\theta)$.

#### Bilayer Curvature

An actuator with an extensible layer and a strain-limiting layer can be approximated as a bilayer with mismatch strain $\varepsilon_m$ between the free layers. For layers of thickness $t_1,t_2$ and modulus $E_1,E_2$, the classical small-strain bilayer (Timoshenko) result for curvature is:

$$\kappa = \frac{6\,\varepsilon_m\,(1+m)^2}{h\left[3(1+m)^2 + (1+mn)\left(m^2 + \dfrac{1}{mn}\right)\right]}, \qquad m = \frac{t_1}{t_2},\ n = \frac{E_1}{E_2},\ h = t_1 + t_2$$

For equal thickness and modulus ($m=n=1$), this reduces to $\kappa = 1.5\,\varepsilon_m/h$, the standard thermal-bimorph result. When the bottom layer is much stiffer than the top ($n \ll 1$), the curvature approaches the inextensible-bottom limit, $\kappa \approx \varepsilon/d$, with $d$ the distance from the bottom layer to the midline of the top layer.

This model is valid for small strains. Inflating chambers reach large strains, so use it for qualitative guidance on how the strain-limiting layer stiffness and thickness affect curvature.

#### Moment-Balance Bending Model

A common approach for fiber-reinforced and chambered bending actuators balances moments at a cross-section at curvature $\kappa$:

$$M_{pressure}(P,\kappa) = M_{elastic}(\kappa) + M_{ext}$$

The pressure moment comes from the pressure force on the cross-sectional cavity area $A_c$ acting at an offset $d_c$ from the neutral axis. The elastic moment comes from bending of the hyperelastic body and the strain-limiting layer, which can be integrated numerically from the constitutive model across the cross-section. [Inference] Models of this type, for example those published for fiber-reinforced bending actuators (Polygerinos et al., IEEE Transactions on Robotics, 2015), usually need an empirical correction factor to match measurements, because axial pressure effects, wall contact, and neutral-axis shift are hard to capture analytically.

#### Fiber-Reinforced Actuators and the Ideal Braid

For an elastomer tube wrapped with inextensible helical fibers of length $b$ making $n$ turns, the fiber angle $\theta_f$ (from the tube axis) sets the geometry:

$$L = b\cos\theta_f, \qquad D = \frac{b\sin\theta_f}{n\pi}, \qquad V = \frac{\pi D^2 L}{4}$$

Virtual work ($F\,(-dL) = P\,dV$) gives the axial force of the ideal case, ignoring wall elasticity and friction:

$$F = \frac{P\,b^{2}}{4\pi n^{2}}\left(3\cos^{2}\theta_f - 1\right)$$

The force changes sign at $\cos^2\theta_f = 1/3$, which is $\theta_f \approx 54.7°$. Below this angle the actuator contracts when pressurized. Above it, the actuator extends.

**Example: Ideal contraction force**

With $b = 0.10$ m, $n = 1$, $\theta_f = 30°$, and $P = 100\ \text{kPa}$:

$$F = \frac{(100\times10^{3})(0.10)^2}{4\pi}\left(3\times0.75 - 1\right) = 79.6 \times 1.25 \approx 99.5\ \text{N}$$

[Inference] This is an upper-bound idealization. Wall elastic energy, fiber slip, end effects, and friction reduce the real force, so measure it.

Bending, extension, and twist modes arise from combinations of fiber angle, fiber handedness, and asymmetric strain limiting. Pairing opposite-handed helical fibers cancels twist, and adding a strain-limiting layer on one side converts extension into bending.

---

### Reduced-Order Kinematic and Dynamic Models

#### Piecewise Constant Curvature

A PCC model treats each soft segment as a circular arc of length $L$, curvature $\kappa$, and bending-plane angle $\phi$ about the base axis. In the bending plane, the tip position is:

$$x = \frac{1-\cos(\kappa L)}{\kappa}, \qquad z = \frac{\sin(\kappa L)}{\kappa}$$

with the limit $(x,z)=(0,L)$ as $\kappa\to0$. In three dimensions the tip orientation is $R_z(\phi)\,R_y(\kappa L)\,R_z(-\phi)$, and the tip position is $\left[\cos\phi\,x,\ \sin\phi\,x,\ z\right]^T$ with $x,z$ as above.

A PCC model is only a kinematic description. It needs a **map from the actuator input to the configuration**, for example $\kappa(P)$ with separate inflation and deflation branches measured from experiments, or from FEM.

**Example: Energy model plus PCC kinematics**

The script below combines the linear-spring energy model with PCC tip kinematics and the blocked-force relation.

```python
import math

def finger_table(c_v=2.0e-6, k_theta=0.05, L=0.100, thetas=(0.5, 1.0, 1.5, 2.0)):
    """Energy model (P = k*theta/c_v) plus constant-curvature tip position."""
    rows = []
    for th in thetas:
        p_pa = k_theta * th / c_v                  # gauge pressure [Pa]
        dv_ml = c_v * th * 1e6                     # added cavity volume [mL]
        kappa = th / L                             # curvature [1/m]
        x_mm = (1.0 - math.cos(th)) / kappa * 1e3  # tip offset toward the load side
        z_mm = math.sin(th) / kappa * 1e3          # tip height along base axis
        rows.append((th, p_pa / 1e3, dv_ml, x_mm, z_mm))
    return rows

def blocked_force(p_kpa, c_v=2.0e-6, L=0.100):
    return p_kpa * 1e3 * c_v / L

if __name__ == "__main__":
    for th, p, dv, x, z in finger_table():
        print(f"theta={th:.2f} rad  P={p:.1f} kPa  dV={dv:.1f} mL  tip x={x:.1f} mm  z={z:.1f} mm")
    print(f"blocked force at 50.0 kPa: {blocked_force(50.0):.2f} N")
```

**Output**

```plaintext
theta=0.50 rad  P=12.5 kPa  dV=1.0 mL  tip x=24.5 mm  z=95.9 mm
theta=1.00 rad  P=25.0 kPa  dV=2.0 mL  tip x=46.0 mm  z=84.1 mm
theta=1.50 rad  P=37.5 kPa  dV=3.0 mL  tip x=62.0 mm  z=66.5 mm
theta=2.00 rad  P=50.0 kPa  dV=4.0 mL  tip x=70.8 mm  z=45.5 mm
blocked force at 50.0 kPa: 1.00 N
```

#### Cosserat Rod Models

A Cosserat rod describes a slender soft body as a centerline $\mathbf{p}(s)$ with a rotating frame, with internal force $\mathbf{n}(s)$ and moment $\mathbf{m}(s)$. Static equilibrium with distributed loads $\mathbf{f}$ and $\mathbf{l}$ is:

$$\frac{d\mathbf{n}}{ds} + \mathbf{f} = \mathbf{0}, \qquad \frac{d\mathbf{m}}{ds} + \frac{d\mathbf{p}}{ds}\times\mathbf{n} + \mathbf{l} = \mathbf{0}$$

The constitutive law relates $\mathbf{n}$ and $\mathbf{m}$ to strain and curvature, with the pressure-generated actuation loads added as extra terms ($\mathbf{n}_a$, $\mathbf{m}_a$) derived from the pressure and chamber geometry. Cosserat models capture gravity, contact, shear, and extension that PCC cannot, and they extend to dynamics. [Inference] Accuracy still depends on identifying the actuation load functions and stiffness from experiments or FEM.

#### Hysteresis Models

A common phenomenological model for input-output hysteresis of pressure $u$ to curvature $y$ is the **Bouc-Wen** model:

$$y = \alpha\,k_g\,u + (1-\alpha)\,k_g\,z, \qquad \dot z = A\,\dot u - \beta\,|\dot u|\,z\,|z|^{n-1} - \gamma\,\dot u\,|z|^{n}$$

The parameters $\alpha, A, \beta, \gamma, n$ are fitted from cyclic pressure data. Prandtl-Ishlinskii operators are an alternative that has an analytic inverse, which helps for feedforward compensation. [Inference] Parameters fitted at one pressurization rate may not transfer to another, because the underlying material hysteresis is rate dependent.

---

### Load-Line Model for Grasp Prediction

An actuator interacting with a load is often summarized by a **load line** between its blocked force $F_b$ and free displacement $\delta_f$ at a given pressure:

$$F(\delta) \approx F_b\left(1 - \frac{\delta}{\delta_f}\right), \qquad k_a = \frac{F_b}{\delta_f}$$

where $k_a$ is the actuator's effective stiffness at that pressure. Against an object of stiffness $k$ whose surface sits a gap $g$ from the undeformed fingertip, the contact force is:

$$F_{grip} = \frac{k\,F_b\left(1 - g/\delta_f\right)}{k + k_a}$$

Limiting cases: a rigid object ($k\to\infty$) gives $F_{grip} = F_b(1 - g/\delta_f)$, and an object with $k = k_a$ gives half of that. Grip force falls as the starting gap grows, because the finger spends part of its travel before contact.

**Example: Grip force prediction**

Using the finger above at 50 kPa, take $F_b = 1.0\ \text{N}$ and a free lateral tip travel $\delta_f = 70.8\ \text{mm}$. Then $k_a = 1.0/0.0708 \approx 14.1\ \text{N/m}$. With a gap $g = 20\ \text{mm}$:

$$1 - \frac{g}{\delta_f} = 1 - \frac{20}{70.8} \approx 0.718$$

For a rigid object, $F_{grip}\approx 0.72\ \text{N}$. For an object with stiffness equal to $k_a$ (14.1 N/m), $F_{grip}\approx 0.36\ \text{N}$.

[Inference] A linear load line is a rough summary. Real actuators have curved load lines that also shift with pressure and contact location, so measure force at the actual contact height and use this model for first-pass selection.

**Grip requirement check**

For a two-finger pinch with friction coefficient $\mu$ and safety factor $SF$, holding mass $m$ under acceleration $a$ requires:

$$2\,\mu\,F_{grip} \ge SF\cdot m\,(g_0 + a)$$

where $g_0 = 9.81\ \text{m/s}^2$. Compare this against the predicted $F_{grip}$ for the full range of object size and stiffness, not only the nominal case.

---

### Pneumatic Circuit and Actuator Dynamics

#### Chamber Pressure Dynamics

For a chamber of volume $V$ with absolute pressure $p$ and a polytropic exponent $n_p$ ($n_p = 1$ for isothermal, $n_p = \gamma \approx 1.4$ for adiabatic air), the pressure rate is:

$$\dot p = \frac{n_p R T}{V}\left(\dot m_{in} - \dot m_{out}\right) - n_p\,\frac{p}{V}\,\dot V$$

where $R = 287\ \text{J/(kg·K)}$ for air and $T$ is the gas temperature. The second term couples the structure to the pneumatics: when the actuator expands ($\dot V>0$), pressure drops for a given gas mass. [Inference] Using one exponent for both terms is a convenient approximation. Real heat exchange with the walls varies with chamber size and speed.

#### Valve Flow

The ISO 6358 flow model for a restriction uses sonic conductance $C$ and critical pressure ratio $b$. With absolute upstream pressure $p_1$ and downstream pressure $p_2$:

$$\dot m = C\,\rho_0\,p_1\sqrt{\frac{T_0}{T_1}}\ \begin{cases} 1 & \dfrac{p_2}{p_1} \le b\ \text{(choked)} \\[2mm] \sqrt{1 - \left(\dfrac{p_2/p_1 - b}{1-b}\right)^{2}} & \dfrac{p_2}{p_1} > b\ \text{(subsonic)} \end{cases}$$

where $\rho_0 = 1.185\ \text{kg/m}^3$ and $T_0 = 293.15\ \text{K}$ are the standard reference conditions. Flow falls toward zero as the actuator approaches supply pressure, which is why real fill times exceed constant-flow estimates.

#### Mechanical Dynamics

A lumped generalized-coordinate model for the structure is:

$$M\ddot q + c\,\dot q + \frac{dU}{dq} + h(q,\dot q) = P\,\frac{dV}{dq} - \tau_{ext}$$

where $h$ collects hysteretic terms. The mass of a soft finger is small relative to its damping, so the structural response is typically **overdamped** and well approximated by a first-order lag with time constant $c/k$. [Inference] The dominant time scales are usually pneumatic filling (tubing, valve, chamber volume) and viscoelastic lag, not inertia.

**Example: Coupled pneumatic-structural simulation**

The following script integrates the pressure and bending dynamics for a fill with an on/off inlet valve. It uses the linear-spring energy model with viscous damping, so its steady state matches the energy model above. Parameters are illustrative and must be replaced by identified values.

```python
import math

R_AIR, T = 287.05, 293.15
P_ATM = 101325.0
RHO0, T0 = 1.185, 293.15

def iso6358_flow(p_up, p_down, C, b):
    """Mass flow [kg/s] through a restriction, absolute pressures [Pa]."""
    if p_up <= p_down:
        return 0.0
    r = p_down / p_up
    base = C * RHO0 * p_up * math.sqrt(T0 / T)
    if r <= b:
        return base
    return base * math.sqrt(max(0.0, 1.0 - ((r - b) / (1.0 - b)) ** 2))

def simulate(t_end=2.0, dt=1e-4, p_supply_g=50e3, v0=15e-6, c_v=2e-6,
             k_theta=0.05, c_theta=0.01, c_in=1e-9, b=0.3, n_poly=1.0):
    p, th = P_ATM, 0.0
    log = []
    for i in range(int(t_end / dt)):
        v = v0 + c_v * th
        p_g = p - P_ATM
        th_dot = (p_g * c_v - k_theta * th) / c_theta     # overdamped bending
        v_dot = c_v * th_dot
        m_in = iso6358_flow(P_ATM + p_supply_g, p, c_in, b)
        p_dot = (n_poly * R_AIR * T / v) * m_in - n_poly * p * v_dot / v
        p += p_dot * dt
        th += th_dot * dt
        log.append((i * dt, p_g, th))
    return log

if __name__ == "__main__":
    log = simulate()
    t, p_g, th = log[-1]
    print(f"t={t:.2f} s  P={p_g/1e3:.1f} kPa  theta={th:.2f} rad")
```

The pressure approaches the 50 kPa supply and the bend angle approaches the energy-model equilibrium of 2.0 rad as the inlet flow tapers off. Run it and compare the pressure and angle traces with a measured step response. Use the comparison to identify $c_{in}$, $c_\theta$, and the effective volume. [Inference] The explicit integration step is stable for these parameters, but a stiffer valve or smaller chamber requires a smaller step or an implicit integrator.

```mermaid
flowchart LR
    A["Valve command"] --> B["ISO 6358 mass flow in and out"]
    B --> C["Chamber pressure ODE"]
    C --> D["Pressure torque P times dV/dq"]
    D --> E["Structural dynamics with hysteresis"]
    E --> F["Shape q and volume V of q"]
    F -->|"volume change term"| C
    F --> G["Tip pose and contact force"]
    H["External load"] --> E
```

---

### Finite Element Modeling Practice

#### Workflow

1. **Geometry.** Build CAD of the chambers, walls, channel, and base. Use symmetry (a half model for planar bending) to reduce cost. Round sharp internal corners as in the real part.
2. **Materials.** Assign the fitted hyperelastic model (and Prony terms if rate effects matter) to each material region, including a separate model for the strain-limiting layer.
3. **Elements.** Use hybrid (mixed displacement-pressure) elements for incompressible materials, for example the hybrid brick and tetrahedral families in common commercial codes (names vary by software). Use at least two to three elements through the thickness of thin walls. [Inference] The needed density depends on element order and wall slenderness, so confirm by convergence testing.
4. **Reinforcement.** Model fabric or paper as shell or membrane elements, or as a stiffer solid layer. Model fibers as embedded truss or rebar elements bonded to the elastomer. Model unbonded or slipping interfaces with contact.
5. **Pressure loading.** Apply pressure as a follower load on all wetted cavity surfaces, or use a cavity (fluid-exchange) formulation that controls cavity volume or mass flow. Cavity formulations exist in major commercial packages. Names and options vary by version.
6. **Contact.** Enable self-contact for walls that touch during inflation, and contact with the grasped object with a measured friction coefficient.
7. **Solver.** Use nonlinear static analysis with large-displacement formulation and load stepping. For limit points, use volume control, arc-length continuation, or automatic stabilization.
8. **Post-processing.** Extract bend angle versus pressure, tip force versus pressure, cavity volume, and peak principal strain and stress.
9. **Verification and validation.** Run a mesh convergence study, then compare with experiments.

#### Solver and Convergence Practice

| Issue | Typical cause | Remedy |
| --- | --- | --- |
| Solver diverges at low pressure | Wall instability or contact chatter | Volume control, smaller steps, small damping |
| Solver diverges at contact onset | Sudden wall-to-wall or object contact | Smooth contact, softened contact stiffness, smaller steps |
| Volumetric locking, over-stiff response | Displacement-only elements for incompressible material | Hybrid elements |
| Element distortion | Large local strain | Finer mesh at thin sections, remeshing, hex-dominant mesh |
| Non-physical softening | Poorly fitted constitutive model | Check the tangent stiffness across the strain range |
| Results depend on stabilization | Excess artificial damping | Compare damping energy to strain energy and reduce damping |

Automatic stabilization can hide real physical instabilities. Check that dissipated stabilization energy is a small fraction of the model strain energy. [Inference] A common practice is to keep it to a few percent, but the acceptable fraction depends on the question being asked.

#### Quasi-Static Versus Dynamic Simulation

- **Implicit quasi-static** analysis is the default for pressure-to-shape and blocked-force studies.
- **Implicit dynamic or explicit** analysis is needed for fast inflation, impact-like contact, or snap-through, with viscoelastic terms included for rate effects.
- Coupling the FEM cavity volume to a pneumatic-circuit model (as in the dynamics section) gives realistic fill times.

#### Software

Commercial general-purpose FEM packages (for example Abaqus, ANSYS, COMSOL) are widely used for soft actuators. Open frameworks used in soft robotics research include SOFA with its soft-robotics plugin and Cosserat-rod libraries such as PyElastica. [Unverified] Feature sets and element or cavity-formulation names vary by software and version, so confirm in the current documentation.

---

### Parameter Identification and Calibration

A practical calibration loop reduces the gap between model and hardware:

1. **Characterize the material** with multi-mode tests and fit a hyperelastic (and viscoelastic) model.
2. **Measure the geometry** of real specimens, especially wall thickness, by sectioning or CT. Nominal CAD thickness often differs from cast or printed parts.
3. **Simulate** and compare pressure-angle, pressure-force, and pressure-volume curves with measurements.
4. **Adjust only the uncertain inputs**: effective wall thickness, bonding or interface stiffness, friction, and a global scaling of the modulus within the measured batch range. Avoid free-fitting every constant to one curve.
5. **Validate on held-out data**: a different pressure path, a different load condition, or a second specimen.

| Quantity to identify | Method |
| --- | --- |
| Hyperelastic coefficients | Multi-mode material tests, least squares |
| Relaxation spectrum | Stress-relaxation test, Prony fit |
| Cavity volume gradient $dV/dq$ | Fluid volume versus shape, or FEM cavity volume |
| Blocked force versus pressure | Load cell at tip or contact location |
| Free displacement versus pressure | Video tracking of markers |
| Valve conductance $C$ and ratio $b$ | Flow test or datasheet, then step-response fit |
| Hysteresis parameters | Cyclic pressure sweeps |
| Friction coefficient | Pad-on-object slip tests |

---

### Data-Driven and Hybrid Modeling

Data-driven models learn the map from pressure history to shape or force from measurements, which suits hard-to-model effects like hysteresis, wall contact, and manufacturing variation.

| Approach | Typical form | Strengths | Limitations |
| --- | --- | --- | --- |
| Static polynomial or lookup (inflation and deflation branches) | $\kappa = f_{up}(P)$ and $f_{down}(P)$ | Simple, fast | No rate dependence |
| NARX or recurrent networks | Past pressure and shape to next shape | Captures dynamics and hysteresis | Needs rich, representative data |
| Gaussian processes | Probabilistic input-output map | Uncertainty estimates | Scales poorly with data size |
| Physics-informed or hybrid | FEM or analytical model plus learned correction | Better extrapolation than pure data-driven | More complex pipeline |

Practices that make data-driven models trustworthy:

- Excite the actuator across the full pressure range with varied rates and hold times, not only slow ramps.
- Hold out entire trajectories for testing, not random samples from the same trajectory.
- Retrain or recalibrate after wear, since softening and creep shift the response. [Inference] Models fitted on a new actuator often degrade as the actuator ages.
- Be cautious outside the training range, because learned models extrapolate poorly.

---

### Validation, Uncertainty, and Sensitivity

#### Validation Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Tip position error | RMS distance between predicted and measured tip, normalized by finger length $L$ | Report across the pressure range |
| Bend angle error | RMS difference in angle | Separate inflation and deflation |
| Pressure error at target angle | Difference in pressure needed to reach a given angle | Useful for feedforward control |
| Blocked force error | Relative error at a defined contact height | Compare at several pressures |
| Hysteresis capture | Area between inflation and deflation loops | Check predicted versus measured |
| Time response error | Rise time and settling time | Include valve and tubing |

#### Sensitivity to Geometry

Wall thickness is usually the dominant uncertainty because walls are thin and cast or printed thickness varies. For a wall deforming mainly in **membrane** action, stiffness scales roughly with $t$. For a wall deforming mainly in **bending**, stiffness scales roughly with $t^3$. A thickness error of $\pm10\%$ then changes stiffness by about $\pm10\%$ in the membrane case and by about $+33\%/-27\%$ in the bending case.

[Inference] Real walls fall between these limits, so the pressure needed for a given bend can vary by tens of percent from thickness variation alone. Measure real wall thickness and include it as a parameter in sensitivity studies.

#### Uncertainty Quantification

- Vary material coefficients, wall thickness, and friction over their measured ranges in a set of FEM runs or a surrogate model, and report the resulting spread in bend angle and force.
- Report mean, standard deviation, and sample size from several physical specimens. Cast actuators vary part to part, so a single prototype is not representative.
- Use a lower tolerance bound on predicted force for design limits, not the mean.
- For grasp success rates with $n$ trials and $s$ successes, use a Wilson or Clopper-Pearson interval.

---

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Remediation |
| --- | --- | --- |
| Model predicts much stiffer finger than measured | Wrong or uncalibrated material, locking, thin real walls | Refit multi-mode, use hybrid elements, measure real thickness |
| Model predicts much softer finger than measured | Wall thicker than nominal, stiffer cure, unmodeled reinforcement | Measure thickness and cure, add reinforcement to the model |
| Simulation diverges during inflation | Limit point, contact onset | Volume control, smaller steps, stabilization with energy check |
| Simulated bend angle correct, force wrong | Force depends on contact location and wall contact | Compare at the real contact height, include contact |
| Good static match, poor dynamic match | Missing valve, tubing, or viscoelastic dynamics | Add pneumatic-circuit model and Prony terms |
| Hysteresis missing in prediction | Purely hyperelastic model | Add viscoelastic terms or a hysteresis operator |
| Predictions drift with use | Mullins softening, creep, wear | Pre-cycle, recalibrate, track drift |
| Fitted constitutive model softens at high strain | Unconstrained coefficient fit | Restrict strain range, constrain coefficients, check the tangent stiffness |
| Large part-to-part variation | Casting or print variation | Process control, per-unit calibration, match finger sets |
| Model good in the lab, poor in service | Temperature and humidity shift stiffness | Characterize over service conditions |

---

### Safety and Practical Considerations

- **Models do not replace burst testing.** Compare FEM peak principal stretch with the measured failure stretch from material tests and apply a generous margin. For cyclic duty, a much lower allowable stretch is needed for fatigue life. [Inference] A strain margin chosen from a single-cycle failure stretch may not protect against fatigue, so verify with cycle tests.
- **Pressure limits belong in hardware.** Use a regulator and a mechanical relief valve set below the validated burst margin, independent of any software model or controller.
- **Burst and overpressure tests** should be done behind a shield with eye protection and a controlled ramp rate.
- **Pneumatic safety.** General safety requirements for pneumatic fluid power systems are given in ISO 4414. [Unverified] Confirm the current revision and its applicability to your system.
- **Robot safety.** End effectors on industrial robots fall under risk assessment per ISO 10218, and ISO/TS 15066 addresses contact force and pressure limits for collaborative operation. A soft actuator reduces contact severity but does not remove the need to assess the arm, speed, payload, and pinch points.
- **Fluid choice.** Hydraulic soft actuators trade higher force and stiffness for leak risk and fluid compatibility concerns, and their modeling uses an incompressible fluid with a prescribed volume instead of the gas dynamics above.
- **Chemical compatibility.** Silicones swell in some oils and solvents, which changes the material parameters the model depends on.

---

### Model Selection Guidance

| Goal | Recommended model | Calibrate with |
| --- | --- | --- |
| Quick feasibility and sizing | Energy-based or thin-wall analytical | A few measured points |
| Choose chamber geometry and walls | Nonlinear FEM | Multi-mode material tests, one prototype |
| Check burst and fatigue margin | Nonlinear FEM with strain extraction | Failure stretch, cycle tests |
| Open-loop feedforward control | Measured $\kappa(P)$ map with hysteresis model | Cyclic pressure sweeps |
| Closed-loop shape control in real time | PCC or Cosserat plus sensor feedback | Step and sweep responses |
| Contact-rich or dynamic manipulation | Cosserat or FEM with contact | Contact tests, friction measurement |
| Production unit-to-unit compensation | Data-driven or hybrid | Per-unit calibration data |

```mermaid
flowchart TD
    A["Fit material model from multi-mode tests"] --> B["Build FEM model with measured geometry"]
    B --> C["Simulate pressure versus angle, force, volume"]
    C --> D["Compare with prototype measurements"]
    D --> E{"Within tolerance?"}
    E -->|"No"| F["Adjust uncertain inputs: thickness, interface, friction"]
    F --> C
    E -->|"Yes"| G["Validate on held-out pressure paths and loads"]
    G --> H{"Prediction holds?"}
    H -->|"No"| I["Refine material, add viscoelasticity or contact"]
    I --> B
    H -->|"Yes"| J["Extract reduced-order or lookup model for control"]
    J --> K["Deploy with hardware pressure limits"]
```

---

**Conclusion**

Fluidic elastomer actuator modeling spans a ladder of fidelity, from closed-form scaling and virtual-work estimates, through constant-curvature and Cosserat reduced-order models, to nonlinear hyperelastic finite element simulation with contact and fluid cavities. Accuracy depends first on the constitutive model, which should be fitted from multi-mode tests and checked for stability, and second on measured geometry, since thin-wall thickness dominates the uncertainty. Pressure-controlled inflation can have a limit point, so volume-controlled formulations and energy-based stability checks are essential tools. For control and grasp prediction, the useful outputs are the pressure-to-shape map, the blocked-force and free-displacement load line, and the pneumatic and viscoelastic dynamics that set response speed. Reliable use requires calibrating against prototypes, validating on held-out conditions, quantifying part-to-part variation, and enforcing pressure limits in hardware.

**Related Topics**

- Hyperelastic and viscoelastic material characterization for silicones and TPU
- Finite element modeling of soft actuators with cavity formulations and contact
- Cosserat rod and Lie-group dynamic models for soft robots
- Piecewise constant curvature kinematics and control
- Hysteresis modeling and compensation (Bouc-Wen, Prandtl-Ishlinskii)
- Pneumatic valve selection, flow modeling, and pressure control loops
- Fiber-reinforced actuator design and fiber-angle programming
- Data-driven and learning-based modeling of soft actuators
- Fatigue, burst, and cycle-life testing of elastomer actuators
- Digital image correlation for soft-material strain measurement