## Laminate Theory for Printed Composites


### Overview

**Laminate theory** predicts the stiffness, deformation, thermal response, and ply-level stresses of a stack of fiber-reinforced layers from the properties of a single layer (a *lamina* or *ply*). The standard framework is **Classical Lamination Theory (CLT)**, which treats each ply as a thin, homogeneous, orthotropic sheet under plane stress and assumes the stack deforms like a single thin plate.

In printed continuous fiber composites, each deposited layer (for example by Fused Filament Fabrication (FFF) co-extrusion of matrix and continuous fiber, or by towpreg placement) plays the role of a ply. The layer height sets the ply thickness, and the fiber angle chosen in the slicer sets the ply orientation. CLT is therefore a natural first-pass design and analysis tool for printed laminates. It must be applied with care because printed laminates depart from the idealized assumptions in several ways:

- Plies are heterogeneous (fiber lanes alternating with matrix lanes).
- Interlayer bonds are imperfect.
- Voids are present.
- Residual thermal stresses are significant.
- Parts are often thick enough that transverse shear deformation matters.

**Key Points**

- CLT converts lamina engineering constants ($E_1$, $E_2$, $G_{12}$, $\nu_{12}$) into the laminate stiffness matrices **A** (extensional), **B** (coupling), and **D** (bending).
- The laminate constitutive law relates force and moment resultants per unit width to mid-plane strains and curvatures.
- Stacking sequence changes **D** strongly while barely changing **A**, so fibers placed far from the mid-plane dominate bending stiffness.
- A symmetric stack has $\mathbf{B} = \mathbf{0}$ and does not warp from in-plane loads or uniform temperature change. An unsymmetric printed stack can warp during cooling.
- CLT does not capture interlaminar stresses, free-edge effects, or transverse shear, which are all relevant for printed parts. Interlayer strength and shear deformation must be checked separately or modeled with shear-deformation theories or finite elements.
- Lamina properties for printed layers should be measured or identified from coupon tests whenever possible, because voids, fiber waviness, and non-uniform fiber volume fraction make handbook micromechanics optimistic.

### Printed Laminates Versus Ideal Laminates

| CLT assumption | Printed reality | Modeling response |
| --- | --- | --- |
| Perfect bonding between plies | Finite interlayer strength, voids at layer interfaces | Check interlaminar shear and normal stress against interlayer strength, use cohesive interfaces in finite element models |
| Homogeneous lamina | Fiber tows separated by matrix lanes, rasters, and gaps | Use smeared (homogenized) properties or model fiber and matrix sublayers separately |
| Uniform ply thickness | Thickness varies with compaction, bead squish, and fiber starvation | Use measured as-built thickness or an effective $t_k$ |
| Constant fiber volume fraction | Varies along the path, higher near turns, lower in unreinforced regions | Calibrate effective lamina properties from tests |
| Straight, aligned fibers | Waviness, curved paths, kinks at corners | Apply an angle-dependent knock-down or use locally varying $\theta(x,y)$ |
| Thin plate (Kirchhoff) | Many printed parts are thick and have low transverse shear modulus | Use first-order shear deformation theory (FSDT) or higher-order theories |
| Linear elastic | Nonlinear shear response, viscoelasticity in thermoplastic matrices | Use nonlinear shear laws, time-dependent properties |
| No residual stress | Thermal contraction during layer-wise cooling gives significant residual stress | Include thermal resultants, check warpage |
| Plane stress away from edges | Perimeter walls and free edges generate interlaminar stress | Model edges with 3D finite elements |

Typical printed constructions include:

- **Fiber-reinforced skins with matrix-only or chopped-fiber core layers.** The layup is effectively a sandwich, and CLT captures it well when each layer type is entered with its own properties.
- **Concentric or isotropic fiber fill** within each layer, where the angle varies by layer or by region.
- **Perimeter shells** of matrix or fiber loops around an interior fill region.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="330" fill="#fafafa" stroke="#999" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#222">Laminate Coordinates and Ply Stack [0/90]s (svg_diagram)</text>
<rect x="200" y="90" width="220" height="40" fill="#bcd7ee" stroke="#4a7fb0" stroke-width="2" />
<rect x="200" y="130" width="220" height="40" fill="#f5cba7" stroke="#b9770e" stroke-width="2" />
<rect x="200" y="170" width="220" height="40" fill="#f5cba7" stroke="#b9770e" stroke-width="2" />
<rect x="200" y="210" width="220" height="40" fill="#bcd7ee" stroke="#4a7fb0" stroke-width="2" />
<text x="310" y="115" font-size="12" text-anchor="middle" fill="#222">ply 4: 0 deg</text>
<text x="310" y="155" font-size="12" text-anchor="middle" fill="#222">ply 3: 90 deg</text>
<text x="310" y="195" font-size="12" text-anchor="middle" fill="#222">ply 2: 90 deg</text>
<text x="310" y="235" font-size="12" text-anchor="middle" fill="#222">ply 1: 0 deg</text>
<line x1="170" y1="170" x2="450" y2="170" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="455" y="174" font-size="11" fill="#c0392b">mid-plane z = 0</text>
<line x1="150" y1="260" x2="150" y2="72" stroke="#222" stroke-width="1.5" marker-end="url(#arr)" />
<text x="142" y="68" font-size="13" font-weight="bold" fill="#222">z</text>
<text x="428" y="94" font-size="11" fill="#222">z4 = +0.250 mm</text>
<text x="428" y="134" font-size="11" fill="#222">z3 = +0.125 mm</text>
<text x="428" y="214" font-size="11" fill="#222">z1 = -0.125 mm</text>
<text x="428" y="254" font-size="11" fill="#222">z0 = -0.250 mm</text>
<text x="20" y="175" font-size="12" fill="#222">h = 0.5 mm</text>
<text x="20" y="193" font-size="11" fill="#555">t = 0.125 mm per ply</text>
<text x="20" y="285" font-size="12" fill="#222">Blue plies: fibers along x (0 deg). Orange plies: fibers along y (90 deg).</text>
<text x="20" y="305" font-size="12" fill="#222">Strain varies linearly through thickness: e(z) = e0 + z k</text>
</svg>

### Lamina Constitutive Behavior

#### Orthotropic Lamina in Plane Stress

For a lamina in plane stress with material axes 1 (along the fibers) and 2 (transverse), the compliance relation is:

$$\begin{Bmatrix}\varepsilon_1\\ \varepsilon_2\\ \gamma_{12}\end{Bmatrix} = \begin{bmatrix} 1/E_1 & -\nu_{12}/E_1 & 0\\ -\nu_{12}/E_1 & 1/E_2 & 0\\ 0 & 0 & 1/G_{12}\end{bmatrix}\begin{Bmatrix}\sigma_1\\ \sigma_2\\ \tau_{12}\end{Bmatrix}$$

The reciprocity relation $\nu_{21} = \nu_{12}E_2/E_1$ holds. Inverting gives the **reduced stiffness matrix** $\mathbf{Q}$:

$$Q_{11} = \frac{E_1}{1-\nu_{12}\nu_{21}},\quad Q_{22} = \frac{E_2}{1-\nu_{12}\nu_{21}},\quad Q_{12} = \frac{\nu_{12}E_2}{1-\nu_{12}\nu_{21}},\quad Q_{66} = G_{12}$$

#### Off-Axis Transformation

For a ply with fibers at angle $\theta$ to the laminate $x$-axis, define $c = \cos\theta$ and $s = \sin\theta$. The transformed reduced stiffnesses are:

$$\bar{Q}_{11} = Q_{11}c^4 + 2(Q_{12}+2Q_{66})s^2c^2 + Q_{22}s^4$$



$$\bar{Q}_{12} = (Q_{11}+Q_{22}-4Q_{66})s^2c^2 + Q_{12}(c^4+s^4)$$



$$\bar{Q}_{22} = Q_{11}s^4 + 2(Q_{12}+2Q_{66})s^2c^2 + Q_{22}c^4$$



$$\bar{Q}_{16} = (Q_{11}-Q_{12}-2Q_{66})c^3s - (Q_{22}-Q_{12}-2Q_{66})cs^3$$



$$\bar{Q}_{26} = (Q_{11}-Q_{12}-2Q_{66})cs^3 - (Q_{22}-Q_{12}-2Q_{66})c^3s$$



$$\bar{Q}_{66} = (Q_{11}+Q_{22}-2Q_{12}-2Q_{66})s^2c^2 + Q_{66}(s^4+c^4)$$

In matrix form, $\bar{\mathbf{Q}} = \mathbf{T}^{-1}\mathbf{Q}\,\mathbf{R}\,\mathbf{T}\,\mathbf{R}^{-1}$, where $\mathbf{T}$ is the stress transformation matrix and $\mathbf{R} = \text{diag}(1,1,2)$ converts between tensor and engineering shear strain. A non-zero $\bar{Q}_{16}$ or $\bar{Q}_{26}$ means an off-axis ply couples normal and shear response.

#### Supplying Lamina Properties for Printed Layers

For a layer with a homogeneous fiber–matrix mixture, micromechanics gives starting estimates:

$$E_1 = V_f E_f + (1-V_f)E_m,\qquad \nu_{12} = V_f\nu_f + (1-V_f)\nu_m$$

The Halpin–Tsai equations estimate transverse and shear properties. For a property $P$ (which is $E_2$ or $G_{12}$):

$$\frac{P}{P_m} = \frac{1+\xi\eta V_f}{1-\eta V_f},\qquad \eta = \frac{P_f/P_m - 1}{P_f/P_m + \xi}$$

with the fitting parameter $\xi$ commonly taken as 2 for $E_2$ and 1 for $G_{12}$ (circular fibers), though $\xi$ is a calibration choice.

Printed layers are rarely uniform. A layer commonly consists of fiber-reinforced lanes (area fraction $f$) interspersed with matrix lanes. A simple smeared estimate uses a parallel model along the fibers and a series model across them:

$$E_{1,eff} = f\,E_{1,tow} + (1-f)\,E_m,\qquad \frac{1}{E_{2,eff}} = \frac{f}{E_{2,tow}} + \frac{1-f}{E_m}$$

where $E_{1,tow}$ and $E_{2,tow}$ are properties of a fiber-reinforced bead. These estimates are upper bounds in practice because they ignore voids, waviness, and imperfect bonding (void content typically reduces matrix- and interface-dominated properties the most). Properties identified from coupon tests are preferable for design [Inference: the size of the discrepancy depends on the specific printer, material, and settings].

### Classical Lamination Theory

#### Kinematics

CLT adopts the Kirchhoff assumptions: straight lines normal to the mid-plane remain straight, normal, and unstretched. In-plane strain then varies linearly through the thickness:

$$\boldsymbol{\varepsilon}(z) = \boldsymbol{\varepsilon}^0 + z\,\boldsymbol{\kappa}$$

where $\boldsymbol{\varepsilon}^0 = (\varepsilon_x^0, \varepsilon_y^0, \gamma_{xy}^0)^T$ are mid-plane strains and $\boldsymbol{\kappa} = (\kappa_x, \kappa_y, \kappa_{xy})^T$ are curvatures. The stress in ply $k$ in laminate axes is $\boldsymbol{\sigma}^{(k)} = \bar{\mathbf{Q}}^{(k)}(\boldsymbol{\varepsilon}^0 + z\boldsymbol{\kappa})$.

#### Resultants and the ABD Matrix

Force resultants $\mathbf{N}$ (force per unit width) and moment resultants $\mathbf{M}$ (moment per unit width) are integrals of stress through the thickness:

$$\mathbf{N} = \int_{-h/2}^{h/2}\boldsymbol{\sigma}\,dz,\qquad \mathbf{M} = \int_{-h/2}^{h/2}\boldsymbol{\sigma}\,z\,dz$$

Substituting the ply stresses gives the laminate constitutive law:

$$\begin{Bmatrix}\mathbf{N}\\ \mathbf{M}\end{Bmatrix} = \begin{bmatrix}\mathbf{A} & \mathbf{B}\\ \mathbf{B} & \mathbf{D}\end{bmatrix}\begin{Bmatrix}\boldsymbol{\varepsilon}^0\\ \boldsymbol{\kappa}\end{Bmatrix}$$

For an $n$-ply laminate with ply $k$ lying between $z_{k-1}$ and $z_k$ (measured from the mid-plane), the stiffness matrices are:

$$A_{ij} = \sum_{k=1}^{n}\bar{Q}_{ij}^{(k)}(z_k - z_{k-1})$$



$$B_{ij} = \frac{1}{2}\sum_{k=1}^{n}\bar{Q}_{ij}^{(k)}(z_k^2 - z_{k-1}^2)$$



$$D_{ij} = \frac{1}{3}\sum_{k=1}^{n}\bar{Q}_{ij}^{(k)}(z_k^3 - z_{k-1}^3)$$

The terms have distinct physical roles:

- **A** is the in-plane (extensional) stiffness. It depends only on how much of each orientation is present, not on where.
- **B** couples in-plane loads with bending. It is non-zero for unsymmetric stacks.
- **D** is the bending stiffness. Because it weights each ply by $z^3$, outer plies dominate.

#### Laminate Classes

| Class | Condition | Consequence |
| --- | --- | --- |
| Symmetric | Plies and orientations mirror about the mid-plane | $\mathbf{B} = \mathbf{0}$, no in-plane/bending coupling, no warpage from uniform temperature change |
| Balanced | For every $+\theta$ ply there is an equal-thickness $-\theta$ ply | $A_{16} = A_{26} = 0$, no extension–shear coupling |
| Cross-ply | Only 0° and 90° plies | $A_{16}=A_{26}=D_{16}=D_{26}=0$ |
| Angle-ply | Only $\pm\theta$ plies | Strong shear coupling unless balanced, $D_{16}$, $D_{26}$ typically non-zero |
| Quasi-isotropic | Equal angular spacing of at least three orientations (for example 0/±45/90) | In-plane isotropic: $A_{11}=A_{22}$, $A_{66}=(A_{11}-A_{12})/2$, $A_{16}=A_{26}=0$. Bending is generally not isotropic |

Coupling terms matter in printing:

- $A_{16}, A_{26}$ cause shear deformation under tension.
- $B_{ij}$ causes warpage and bending under in-plane load.
- $D_{16}, D_{26}$ cause twisting under bending.

#### Effective Laminate Properties

For a symmetric laminate, invert **A** to obtain $\mathbf{a} = \mathbf{A}^{-1}$. The effective in-plane engineering constants are:

$$E_x = \frac{1}{h\,a_{11}},\qquad E_y = \frac{1}{h\,a_{22}},\qquad G_{xy} = \frac{1}{h\,a_{66}},\qquad \nu_{xy} = -\frac{a_{12}}{a_{11}}$$

Using $\mathbf{d} = \mathbf{D}^{-1}$, the effective flexural modulus in the $x$ direction (for a symmetric laminate) is:

$$E_x^{f} = \frac{12}{h^3\,d_{11}}$$

These differ from the in-plane values whenever stacking order is non-uniform through the thickness.

### Thermal and Residual Effects

Thermal strains in a ply are $\boldsymbol{\varepsilon}^T = \bar{\boldsymbol{\alpha}}\,\Delta T$, with transformed coefficients of thermal expansion:

$$\alpha_x = \alpha_1 c^2 + \alpha_2 s^2,\qquad \alpha_y = \alpha_1 s^2 + \alpha_2 c^2,\qquad \alpha_{xy} = 2(\alpha_1-\alpha_2)sc$$

Thermal resultants are:

$$\mathbf{N}^T = \sum_k \bar{\mathbf{Q}}^{(k)}\bar{\boldsymbol{\alpha}}^{(k)}\,\Delta T\,(z_k - z_{k-1}),\qquad \mathbf{M}^T = \frac{1}{2}\sum_k \bar{\mathbf{Q}}^{(k)}\bar{\boldsymbol{\alpha}}^{(k)}\,\Delta T\,(z_k^2 - z_{k-1}^2)$$

and the constitutive law becomes $\mathbf{N} + \mathbf{N}^T = \mathbf{A}\boldsymbol{\varepsilon}^0 + \mathbf{B}\boldsymbol{\kappa}$ and $\mathbf{M} + \mathbf{M}^T = \mathbf{B}\boldsymbol{\varepsilon}^0 + \mathbf{D}\boldsymbol{\kappa}$.

In printing, the effective temperature change is a path-dependent cooling history, so this is a first approximation for residual stress and warpage. A symmetric stack under uniform $\Delta T$ develops no curvature, but each ply still carries residual stress because adjacent plies expand differently.

For a printed two-layer strip (for example a fiber-reinforced layer bonded to a matrix-only layer), the Timoshenko bimetal result estimates the curvature from a temperature change $\Delta T$:

$$\kappa = \frac{6(\alpha_2-\alpha_1)\Delta T\,(1+m)^2}{h\left[3(1+m)^2 + (1+mn)\left(m^2 + \dfrac{1}{mn}\right)\right]}$$

where $m = t_1/t_2$ and $n = E_1/E_2$ are the thickness and modulus ratios of the two layers and $h = t_1 + t_2$. Use this as a quick check on whether warpage risk comes from unsymmetric material placement. Moisture swelling can be treated the same way, with hygroscopic expansion coefficients replacing $\bar{\boldsymbol{\alpha}}$.

### Failure Analysis

CLT supports ply-by-ply failure checks. The procedure is:

1. Apply the laminate load to get $\boldsymbol{\varepsilon}^0$ and $\boldsymbol{\kappa}$.
2. Compute ply strains at each ply (top, mid, bottom surfaces), then ply stresses in laminate axes.
3. Transform to material axes: $\boldsymbol{\sigma}_{12} = \mathbf{T}\,\boldsymbol{\sigma}_{xy}$.
4. Evaluate a failure criterion and compute the strength ratio $R$ (the factor by which the load can be scaled before failure).

Common criteria use the lamina strengths $X_t$, $X_c$ (longitudinal tension and compression), $Y_t$, $Y_c$ (transverse), and $S$ (in-plane shear):

- **Maximum stress**: failure when $\sigma_1 \geq X_t$ (or $|\sigma_1| \geq X_c$ in compression), $\sigma_2 \geq Y_t$ (or $|\sigma_2| \geq Y_c$), or $|\tau_{12}| \geq S$.
- **Tsai–Wu** (interactive, quadratic):

$$F_1\sigma_1 + F_2\sigma_2 + F_{11}\sigma_1^2 + F_{22}\sigma_2^2 + F_{66}\tau_{12}^2 + 2F_{12}\sigma_1\sigma_2 = 1$$

with $F_1 = \frac{1}{X_t}-\frac{1}{X_c}$, $F_{11} = \frac{1}{X_tX_c}$, $F_2 = \frac{1}{Y_t}-\frac{1}{Y_c}$, $F_{22} = \frac{1}{Y_tY_c}$, $F_{66} = \frac{1}{S^2}$, and $F_{12}$ commonly estimated as $-\frac{1}{2}\sqrt{F_{11}F_{22}}$ (an approximation, since $F_{12}$ needs biaxial tests).

- **Hashin-type** (mode-separated): fiber tension $(\sigma_1/X_t)^2 + (\tau_{12}/S)^2 \geq 1$, and matrix tension $(\sigma_2/Y_t)^2 + (\tau_{12}/S)^2 \geq 1$, with separate compression modes.

**First-ply failure** is the load at which the first ply reaches its criterion, and it is conservative. **Progressive failure** analysis degrades the failed ply's stiffness (a "ply discount") and continues loading until last-ply failure. For printed laminates:

- Matrix cracking in off-axis plies often occurs first.
- Lamina strengths should come from tests on printed coupons, since printed transverse and shear strengths depend heavily on void content and interface quality.
- CLT does not predict delamination, which requires interlaminar stress checks against interlayer strength (see below).

### Beyond CLT: Shear, Interlaminar Effects, and Nonlinearity

#### Transverse Shear Deformation

Printed laminates have high $E_1/G_{13}$ ratios, so transverse shear deformation can be significant for thick or short specimens. First-order shear deformation theory (FSDT) adds transverse shear stiffness:

$$A_{ij} = \kappa\sum_k \bar{Q}_{ij}^{(k)}(z_k - z_{k-1}),\quad i,j = 4,5$$

with $Q_{44} = G_{23}$, $Q_{55} = G_{13}$ and a shear correction factor $\kappa$ (5/6 for a homogeneous rectangular section). For a simply supported beam with central load, shear adds deflection and the apparent modulus becomes:

$$\frac{1}{E_{app}} = \frac{1}{E_f} + \frac{h^2}{\kappa\,G_{13}\,L^2}$$

where $E_f$ is the flexural modulus from the laminate $\mathbf{D}$, $L$ is the span, and $h$ is the thickness. Shear deformation therefore lowers apparent flexural modulus at low span-to-depth ratio $L/h$, which is why flexure test results depend on $L/h$ (standard flexure methods such as ASTM D790 and ASTM D7264 specify span-to-depth ratios for this reason).

#### Interlaminar Stresses and Free Edges

CLT predicts only in-plane stresses. Near free edges and geometric discontinuities, interlaminar normal and shear stresses arise from the mismatch in Poisson ratios and coupling between plies. These stresses can drive delamination in printed laminates, where the interlayer bond is often the weakest link. Practical checks:

- Estimate interlaminar shear in bending from the shear force $V$, for example $\tau_{max} \approx \frac{3V}{2bh}$ for a homogeneous rectangular section, and compare against short-beam shear strength (ASTM D2344) from printed coupons.
- Use 3D finite elements or cohesive interface elements at layer boundaries when edge delamination or notch behavior matters.

#### Nonlinear Shear and Time Dependence

Thermoplastic matrices give a nonlinear in-plane shear response. A common fit is the Hahn–Tsai form:

$$\gamma_{12} = \frac{\tau_{12}}{G_{12}} + \beta\,\tau_{12}^3$$

where $\beta$ is a fitted constant. Creep and rate dependence also appear, particularly at elevated temperature, so printed laminates may need time-dependent moduli for sustained loads [behavior varies with matrix, temperature, and humidity].

#### Variable-Angle and Curved-Fiber Laminates

When fibers follow curved paths, the angle varies with position, $\theta(x,y)$. Lamination theory is then applied locally with position-dependent $\mathbf{A}$, $\mathbf{B}$, and $\mathbf{D}$ inside a plate finite element model. Practical curved paths bring local thickness build-up, gaps or overlaps between adjacent paths, and minimum-radius limits that cause fiber buckling or breakage, so local fiber volume fraction and ply thickness should be updated along the path.

#### Infill Cores and Sandwich Behavior

Many printed parts have fiber skins around a matrix infill core. Treat the core as an equivalent homogeneous layer whose modulus scales with relative density $\rho_{rel}$ (Gibson–Ashby scaling): roughly $E_{core} \propto \rho_{rel}$ for stretch-dominated patterns (such as triangular infill in-plane) and $\propto \rho_{rel}^2$ for bending-dominated patterns. The core's low shear modulus can dominate deflection, so include shear deformation as above.

### Design Implications

- **Place fibers where bending demands it.** Fibers at the outer layers maximize $D_{11}$ because bending stiffness weights each ply by $z^3$.
- **Prefer symmetric, balanced stacks** to avoid warpage and coupling unless coupling is intended.
- **Check off-axis plies for transverse and shear failure.** Matrix-dominated cracking typically precedes fiber failure in multiaxial layups.
- **Respect interlayer limits.** Peel and interlaminar shear stresses are limited by layer bonding, not by fiber strength.
- **Use span-to-depth ratios that match the intended use** when comparing CLT predictions to flexure data.
- **Calibrate with coupon tests.** Identify $E_1$ from a 0° tensile test (ASTM D3039), $E_2$ from a 90° test, and $G_{12}$ from a ±45° tensile test using:

$$G_{12} = \frac{\Delta\sigma_x}{2\,(\Delta\varepsilon_x - \Delta\varepsilon_y)}$$

where $\Delta\sigma_x$, $\Delta\varepsilon_x$, and $\Delta\varepsilon_y$ are changes over a chosen linear range (ASTM D3518 describes the ±45° shear method). Then validate predicted laminate response on a different stacking sequence.

```mermaid
flowchart TD
    A["Measure or estimate lamina properties: E1, E2, G12, nu12"] --> B["Choose ply thickness and stacking sequence"]
    B --> C["Compute transformed stiffness Qbar for each ply angle"]
    C --> D["Assemble A, B, D matrices"]
    D --> E{"Symmetric and balanced?"}
    E -->|"Yes"| F["No B coupling, no extension-shear coupling"]
    E -->|"No"| G["Include coupling and warpage effects"]
    F --> H["Apply loads: solve for mid-plane strains and curvatures"]
    G --> H
    H --> I["Recover ply stresses in material axes"]
    I --> J["Apply failure criterion: strength ratio per ply"]
    J --> K{"Thick or short span?"}
    K -->|"Yes"| L["Add transverse shear: FSDT or finite elements"]
    K -->|"No"| M["Check interlayer strength and edges"]
    L --> M
    M --> N["Validate against printed coupon tests"]
```

### Worked Examples

**Example 1: ABD Matrices for a Printed [0/90]s Laminate (Manual Calculation)**

Assume an illustrative printed lamina with $E_1 = 60\ \text{GPa}$, $E_2 = 3\ \text{GPa}$, $G_{12} = 1.5\ \text{GPa}$, $\nu_{12} = 0.30$, and ply thickness $t = 0.125\ \text{mm}$. These values are assumptions for demonstration, not measured data. The stack has four plies ($h = 0.5\ \text{mm}$), listed bottom to top as 0°, 90°, 90°, 0°.

Reciprocity and stiffness:

$$\nu_{21} = 0.30\times\frac{3}{60} = 0.015,\qquad 1-\nu_{12}\nu_{21} = 0.9955$$



$$Q_{11} = 60.271,\quad Q_{22} = 3.014,\quad Q_{12} = 0.904,\quad Q_{66} = 1.5\ \text{GPa}$$

For 0° plies, $\bar{\mathbf{Q}} = \mathbf{Q}$. For 90° plies, $\bar{Q}_{11} = Q_{22}$ and $\bar{Q}_{22} = Q_{11}$, with $\bar{Q}_{12}$ and $\bar{Q}_{66}$ unchanged.

Extensional matrix (units GPa·mm):

$$A_{11} = A_{22} = 0.125\times(2\times 60.271 + 2\times 3.014) = 15.821,\quad A_{12} = 4\times 0.125\times 0.904 = 0.452,\quad A_{66} = 0.75$$

The stack is symmetric, so $\mathbf{B} = \mathbf{0}$. With interface positions $z = -0.25, -0.125, 0, 0.125, 0.25\ \text{mm}$, the bending matrix (GPa·mm³) is:

$$D_{11} = \tfrac{1}{3}\left[60.271\times 0.027344 + 3.014\times 0.003906\right] = 0.5533,\qquad D_{22} = 0.1059$$



$$D_{12} = \tfrac{1}{3}\times 0.904\times 0.03125 = 0.0094,\qquad D_{66} = \tfrac{1}{3}\times 1.5\times 0.03125 = 0.0156$$

Effective properties:

$$E_x = \frac{A_{11}A_{22}-A_{12}^2}{h\,A_{22}} = \frac{250.106}{0.5\times 15.821} \approx 31.62\ \text{GPa},\qquad \nu_{xy} = \frac{A_{12}}{A_{22}} \approx 0.0286,\qquad G_{xy} = \frac{A_{66}}{h} = 1.5\ \text{GPa}$$



$$E_x^f = \frac{12}{h^3 d_{11}},\quad d_{11} = \frac{D_{22}}{D_{11}D_{22}-D_{12}^2} \approx 1.810 \;\Rightarrow\; E_x^f \approx 53.03\ \text{GPa}$$

The flexural modulus is much higher than the in-plane modulus because the stiff 0° plies sit at the outer surfaces.

**Example 2: CLT Calculation in Python**

```python
import numpy as np

def reduced_stiffness(E1, E2, G12, nu12):
    nu21 = nu12 * E2 / E1
    d = 1.0 - nu12 * nu21
    return np.array([[E1 / d, nu12 * E2 / d, 0.0],
                     [nu12 * E2 / d, E2 / d, 0.0],
                     [0.0, 0.0, G12]])

def transform_Q(Q, theta_deg):
    th = np.radians(theta_deg)
    c, s = np.cos(th), np.sin(th)
    T = np.array([[c * c, s * s, 2 * c * s],
                  [s * s, c * c, -2 * c * s],
                  [-c * s, c * s, c * c - s * s]])
    R = np.diag([1.0, 1.0, 2.0])
    Rinv = np.diag([1.0, 1.0, 0.5])
    return np.linalg.inv(T) @ Q @ R @ T @ Rinv

def abd(plies, E1, E2, G12, nu12, t):
    """plies listed from bottom (z = -h/2) to top (z = +h/2)."""
    Q = reduced_stiffness(E1, E2, G12, nu12)
    n = len(plies)
    h = n * t
    z = np.linspace(-h / 2, h / 2, n + 1)
    A = np.zeros((3, 3)); B = np.zeros((3, 3)); D = np.zeros((3, 3))
    for k, th in enumerate(plies):
        Qb = transform_Q(Q, th)
        A += Qb * (z[k + 1] - z[k])
        B += 0.5 * Qb * (z[k + 1] ** 2 - z[k] ** 2)
        D += (1.0 / 3.0) * Qb * (z[k + 1] ** 3 - z[k] ** 3)
    return A, B, D, h

def show(name, M):
    M = np.where(np.abs(M) < 1e-9, 0.0, M)
    print(name)
    for row in M:
        print("  " + "  ".join(f"{v:9.4f}" for v in row))

# Illustrative lamina (GPa) and ply thickness (mm)
E1, E2, G12, nu12, t = 60.0, 3.0, 1.5, 0.30, 0.125

A, B, D, h = abd([0, 90, 90, 0], E1, E2, G12, nu12, t)
show("A [GPa.mm]", A)
show("B [GPa.mm^2]", B)
show("D [GPa.mm^3]", D)

a = np.linalg.inv(A)
d = np.linalg.inv(D)
print(f"Ex = {1.0 / (h * a[0, 0]):.2f} GPa")
print(f"nu_xy = {-a[0, 1] / a[0, 0]:.4f}")
print(f"Gxy = {1.0 / (h * a[2, 2]):.2f} GPa")
print(f"Flexural Ex = {12.0 / (h ** 3 * d[0, 0]):.2f} GPa")
```

**Output**



```
A [GPa.mm]
    15.8212     0.4520     0.0000
     0.4520    15.8212     0.0000
     0.0000     0.0000     0.7500
B [GPa.mm^2]
     0.0000     0.0000     0.0000
     0.0000     0.0000     0.0000
     0.0000     0.0000     0.0000
D [GPa.mm^3]
     0.5533     0.0094     0.0000
     0.0094     0.1059     0.0000
     0.0000     0.0000     0.0156
Ex = 31.62 GPa
nu_xy = 0.0286
Gxy = 1.50 GPa
Flexural Ex = 53.03 GPa
```

The script's results match the manual calculation. Last-digit differences can occur from floating-point rounding.

**Example 3: Ply Stresses and First-Ply Failure**

Apply a uniaxial line load $N_x = 100\ \text{N/mm}$ (average stress 200 MPa over $h = 0.5\ \text{mm}$) to the laminate of Example 1. Converting **A** to N/mm gives $A_{11} = A_{22} = 15821$ and $A_{12} = 452$ N/mm. Solving for the strains:

$$\varepsilon_x^0 \approx 6.326\times 10^{-3},\qquad \varepsilon_y^0 \approx -1.81\times 10^{-4}$$

Ply stresses in material axes (MPa):

| Ply | $\sigma_1$ | $\sigma_2$ | $\tau_{12}$ |
| --- | --- | --- | --- |
| 0° | 381.1 | 5.2 | 0 |
| 90° | −5.2 | 18.9 | 0 |

A check on equilibrium: $0.125\times(2\times 381.1 + 2\times 18.9) \approx 100\ \text{N/mm}$ ✓.

Using assumed strengths $X_t = 800$ MPa, $Y_t = 30$ MPa, $S = 40$ MPa (illustrative, not measured), the maximum-stress ratios are $381.1/800 = 0.476$ for the 0° plies (fiber direction) and $18.9/30 = 0.630$ for the 90° plies (transverse direction). The 90° plies govern, so the strength ratio is $R = 1/0.630 \approx 1.59$ and first-ply failure occurs near $N_x \approx 159\ \text{N/mm}$ (average stress about 318 MPa). This is matrix cracking in the 90° plies, well below fiber failure.

A simple ply-discount estimate (the failed 90° plies carry no load) gives $E_x \approx 0.25\times 60.27/0.5 \approx 30.1\ \text{GPa}$ and an ultimate load of about $N_x \approx 2\times 0.125\times 800 = 200\ \text{N/mm}$ when the 0° plies reach $X_t$ [Inference: neglects thermal residual stress, 90° ply residual stiffness, and interlaminar effects].

**Example 4: Stacking Order and Shear Deformation**

Swapping the stack to [90/0/0/90] (same plies, same in-plane stiffness) places the 0° plies at the mid-plane. Then $D_{11}$ falls to about 0.1059 GPa·mm³ and the flexural modulus to roughly 10.2 GPa, about one fifth of the 53.0 GPa of the [0/90]s stack, while $E_x$ stays 31.62 GPa.

For shear effects, take the [0/90]s laminate with $E_f = 53.03\ \text{GPa}$, an assumed $G_{13} = 1.5\ \text{GPa}$, $\kappa = 5/6$, and span-to-depth ratio $L/h = 16$:

$$\frac{1}{E_{app}} = \frac{1}{53.03} + \frac{1}{(5/6)(1.5)(16^2)} = 0.01886 + 0.00313 = 0.02198\ \text{GPa}^{-1}\;\Rightarrow\; E_{app} \approx 45.5\ \text{GPa}$$

Transverse shear lowers the apparent modulus by about 14% at this span, so flexure results depend on $L/h$.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using fiber-only properties for the whole layer | Overestimates stiffness | Use smeared layer properties or sublayers with measured $V_f$ |
| Ignoring voids and waviness | Overpredicts transverse and shear properties, and strength | Calibrate with printed coupons |
| Treating unsymmetric stacks as symmetric | Misses warpage and coupling | Check **B**, include thermal resultants |
| Ignoring shear deformation in short beams | Overestimates flexural stiffness | Use FSDT or report span-to-depth ratio |
| Relying on CLT near edges or holes | Misses delamination drivers | Use 3D finite elements or interlayer strength checks |
| Entering plies in the wrong order | Wrong **B** and **D** | Define the stacking convention explicitly (bottom to top from $z = -h/2$) |
| Assuming linear shear response | Underestimates ply strain at higher load | Use a nonlinear shear law |

**Conclusion**

Classical lamination theory gives printed composites a compact, physically transparent model: lamina constants and ply angles produce **A**, **B**, and **D**, which in turn give effective moduli, coupling behavior, ply stresses, and strength ratios. It is most reliable for thin, well-consolidated, symmetric stacks and it shows immediately why fiber placement through the thickness matters for bending stiffness. Its reliability for printed parts depends on realistic lamina properties (calibrated on printed coupons, not taken from fiber-only micromechanics) and on adding what CLT omits: transverse shear deformation, interlaminar and free-edge stresses, nonlinear matrix behavior, and residual thermal stress. Used with those corrections and validated on coupons with a different stacking sequence, it is an efficient basis for layup design and for screening before finite element analysis.

**Related Topics**

- Micromechanics and homogenization of printed fiber-reinforced layers
- Interlaminar fracture and delamination of printed laminates
- Higher-order and layerwise laminate theories
- Finite element modeling of printed composites with cohesive interlayer elements
- Residual stress and warpage prediction in printed laminates
- Variable-angle and curved-fiber path design
- Failure criteria and progressive damage modeling for printed composites
- Fiber–matrix adhesion and void effects on lamina properties
- Mechanical testing standards for printed composite coupons
- Topology and fiber orientation optimization for continuous fiber parts