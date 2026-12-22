## Units, Dimensional Analysis, and Engineering Modeling Practice


### Overview

Every quantity in engineering is a **number multiplied by a unit**. Units give numbers physical meaning, dimensional analysis uses the structure of units to check, simplify, and even derive physical relationships, and modeling practice turns physical understanding into mathematical and computational representations that can be verified against reality. In Cyber-Physical Systems (CPS) and Industry 4.0, these skills are foundational: sensor data arrives in raw counts and engineering units, controllers and digital twins exchange values across vendors and protocols, and a single unit mismatch can propagate silently through a control loop, a simulation, or an analytics pipeline.

**Key Points**

- A physical equation must be dimensionally homogeneous: every additive term has the same dimensions.
- The International System of Units (SI) is the default for engineering communication; mixed unit systems are a leading source of integration errors.
- Dimensional analysis and dimensionless groups reduce the number of variables needed to describe a problem and enable scale-model testing.
- Good modeling practice states assumptions, separates verification from validation, quantifies uncertainty, and documents units explicitly in code and data schemas.

---

### The International System of Units (SI)

#### Base Units

| Quantity | Symbol (dimension) | SI Base Unit | Unit Symbol |
| --- | --- | --- | --- |
| Length | L | metre | m |
| Mass | M | kilogram | kg |
| Time | T | second | s |
| Electric current | I | ampere | A |
| Thermodynamic temperature | Θ | kelvin | K |
| Amount of substance | N | mole | mol |
| Luminous intensity | J | candela | cd |

Since the 2019 redefinition, the SI base units are defined by fixing the numerical values of seven defining constants (for example, the speed of light $c$, the Planck constant $h$, the elementary charge $e$, and the Boltzmann constant $k_B$) rather than by physical artifacts.

#### Common Derived Units

| Quantity | Unit | Symbol | In Base Units |
| --- | --- | --- | --- |
| Frequency | hertz | Hz | $\mathrm{s^{-1}}$ |
| Force | newton | N | $\mathrm{kg\,m\,s^{-2}}$ |
| Pressure, stress | pascal | Pa | $\mathrm{kg\,m^{-1}\,s^{-2}}$ |
| Energy, work | joule | J | $\mathrm{kg\,m^{2}\,s^{-2}}$ |
| Power | watt | W | $\mathrm{kg\,m^{2}\,s^{-3}}$ |
| Electric charge | coulomb | C | $\mathrm{A\,s}$ |
| Voltage | volt | V | $\mathrm{kg\,m^{2}\,s^{-3}\,A^{-1}}$ |
| Resistance | ohm | Ω | $\mathrm{kg\,m^{2}\,s^{-3}\,A^{-2}}$ |
| Capacitance | farad | F | $\mathrm{kg^{-1}\,m^{-2}\,s^{4}\,A^{2}}$ |
| Inductance | henry | H | $\mathrm{kg\,m^{2}\,s^{-2}\,A^{-2}}$ |
| Magnetic flux density | tesla | T | $\mathrm{kg\,s^{-2}\,A^{-1}}$ |

#### SI Prefixes

| Prefix | Symbol | Factor | Prefix | Symbol | Factor |
| --- | --- | --- | --- | --- | --- |
| tera | T | $10^{12}$ | milli | m | $10^{-3}$ |
| giga | G | $10^{9}$ | micro | µ | $10^{-6}$ |
| mega | M | $10^{6}$ | nano | n | $10^{-9}$ |
| kilo | k | $10^{3}$ | pico | p | $10^{-12}$ |

The kilogram is the only base unit with a prefix in its name; prefixes are applied to the gram. Prefixes are not combined (write nm, not mµm), and exponents apply to the whole prefixed unit: $1\ \mathrm{cm^2} = 10^{-4}\ \mathrm{m^2}$, not $10^{-2}\ \mathrm{m^2}$.

#### Writing Conventions

- A space separates number and unit (`5 V`, `20 °C`); unit symbols are not pluralized.
- Symbols named after people are capitalized (N, Pa, Hz); others are lowercase (m, s, kg), with the litre commonly written L to avoid confusion with the numeral 1.
- Quantity symbols are italic ($m$, $v$); unit symbols are upright.
- Compound units use a middle dot or space: `N·m` or `N m`. Avoid ambiguous slashes such as `J/kg/K`; use `J/(kg·K)`.

---

### Non-SI Units and Conversion

#### Common Engineering Units

| Quantity | Unit | Exact or Approximate SI Equivalent |
| --- | --- | --- |
| Length | inch | 25.4 mm (exact) |
| Length | foot | 0.3048 m (exact) |
| Mass | pound-mass (lbm) | 0.45359237 kg (exact) |
| Force | pound-force (lbf) | 4.4482216 N (approx.) |
| Pressure | bar | $10^5$ Pa (exact) |
| Pressure | psi | ≈ 6894.76 Pa |
| Pressure | atm | 101325 Pa (exact) |
| Energy | kWh | 3.6 MJ (exact) |
| Energy | BTU (IT) | ≈ 1055.06 J |
| Power | horsepower (mechanical) | ≈ 745.7 W |
| Temperature | degree Celsius | $T_K = T_C + 273.15$ |
| Temperature | degree Fahrenheit | $T_C = (T_F - 32)/1.8$ |
| Angle | degree | $\pi/180$ rad |
| Rotational speed | rpm | $2\pi/60\ \mathrm{rad/s}$ |
| Volume flow | L/min | $1.667\times10^{-5}\ \mathrm{m^3/s}$ |

#### Conversion Method (Factor-Label)

Multiply by ratios equal to one so that undesired units cancel:

$$60\ \frac{\mathrm{mi}}{\mathrm{h}} \times \frac{1609.344\ \mathrm{m}}{1\ \mathrm{mi}} \times \frac{1\ \mathrm{h}}{3600\ \mathrm{s}} = 26.82\ \mathrm{m/s}$$

**Example: Pressure and Force Conversion**

A pneumatic cylinder is supplied at 90 psi with a piston diameter of 2.0 in. Find the force in newtons.

$$p = 90 \times 6894.76 = 6.205\times10^{5}\ \mathrm{Pa}$$



$$A = \frac{\pi (2.0 \times 0.0254)^2}{4} = 2.027\times10^{-3}\ \mathrm{m^2}$$



$$F = pA = (6.205\times10^{5})(2.027\times10^{-3}) \approx 1258\ \mathrm{N}$$

**Output**

The theoretical force is approximately 1.26 kN, ignoring friction and pressure gauge versus absolute considerations (this is gauge pressure).

#### Pitfalls with Non-SI Systems

- **Mass versus force**: in US customary units, lbm and lbf differ, and Newton's second law needs the conversion constant $g_c = 32.174\ \mathrm{lbm\,ft/(lbf\,s^2)}$: $F = ma/g_c$.
- **Temperature differences versus absolute temperature**: a 10 °C rise equals a 10 K rise, but $10\ ^\circ\mathrm{C} \ne 10\ \mathrm{K}$; multiplying by temperature requires kelvin.
- **Gauge versus absolute pressure**: $p_{abs} = p_{gauge} + p_{atm}$; gas laws require absolute pressure.
- **Logarithmic units**: dB, dBm, and Np are ratio-based; 0 dB does not mean zero quantity.
- **Ambiguous names**: "ton" (short, long, metric), "gallon" (US versus imperial), "BTU" (several definitions), and "mil" (thousandth of an inch versus milliradian).

#### Historical Case

In 1999 the Mars Climate Orbiter was lost when one software component produced impulse data in pound-force seconds while another expected newton-seconds. The event is a standard cautionary example of why units must be explicit at every interface.

---

### Dimensions and Dimensional Homogeneity

#### Dimensional Notation

The dimension of a quantity $q$ is written $[q]$ as a product of powers of base dimensions:

$$[q] = \mathrm{M^{a}\,L^{b}\,T^{c}\,I^{d}\,\Theta^{e}\,N^{f}\,J^{g}}$$

| Quantity | Dimension |
| --- | --- |
| Velocity | $\mathrm{L\,T^{-1}}$ |
| Acceleration | $\mathrm{L\,T^{-2}}$ |
| Force | $\mathrm{M\,L\,T^{-2}}$ |
| Energy | $\mathrm{M\,L^{2}\,T^{-2}}$ |
| Power | $\mathrm{M\,L^{2}\,T^{-3}}$ |
| Pressure | $\mathrm{M\,L^{-1}\,T^{-2}}$ |
| Dynamic viscosity | $\mathrm{M\,L^{-1}\,T^{-1}}$ |
| Kinematic viscosity | $\mathrm{L^{2}\,T^{-1}}$ |
| Voltage | $\mathrm{M\,L^{2}\,T^{-3}\,I^{-1}}$ |
| Thermal conductivity | $\mathrm{M\,L\,T^{-3}\,\Theta^{-1}}$ |

Dimension and unit are different concepts: length is a dimension; metre, inch, and light-year are units of it. Angles, strain, and Reynolds number are dimensionless, though angles still carry named units (rad, deg) that must be handled explicitly.

#### The Principle of Dimensional Homogeneity

In any physically meaningful equation:

1. All terms added or subtracted share identical dimensions.
2. Arguments of transcendental functions ($\sin$, $\exp$, $\ln$) are dimensionless.
3. Both sides of an equality have equal dimensions.

**Example: Checking an Equation**

Verify the kinetic-energy-plus-work relation $W = \tfrac{1}{2} m v^2 + m g h$:

$$[m v^2] = \mathrm{M\,(L\,T^{-1})^2} = \mathrm{M\,L^2\,T^{-2}},\qquad [m g h] = \mathrm{M\,(L\,T^{-2})\,L} = \mathrm{M\,L^2\,T^{-2}}$$

**Output**

Both terms have the dimension of energy, so the equation is dimensionally consistent. Consistency is necessary but not sufficient for correctness: dropped numerical factors (such as the $\tfrac{1}{2}$) are invisible to dimensional checking.

**Example: Detecting an Error**

A student writes the exponential decay of an RC circuit as $v(t) = V_0 e^{-t/RC}$ correctly, and the faulty version $v(t) = V_0 e^{-t R/C}$.

$$[R C] = \Omega\cdot\mathrm{F} = \mathrm{s},\qquad [R/C] = \Omega/\mathrm{F} = \mathrm{s^{-1}\,F^{-2}\cdot\ldots}\ne\text{ time}^{-1}$$

**Output**

$t/(RC)$ is dimensionless, but $tR/C$ is not, so the second expression fails the homogeneity test.

---

### Dimensional Analysis Methods

#### Rayleigh's Method (Indicial)

Assume the dependent variable is a product of power laws of the independent variables, then equate exponents of each base dimension.

**Example: Pendulum Period**

Assume $T = k\,\ell^{a} m^{b} g^{c}$.

$$\mathrm{T} = \mathrm{L^{a}\,M^{b}\,(L\,T^{-2})^{c}} \Rightarrow \begin{cases} \mathrm{M}: & b = 0 \\ \mathrm{L}: & a + c = 0 \\ \mathrm{T}: & -2c = 1 \end{cases}$$

Solving gives $c = -\tfrac12$, $a = \tfrac12$, $b = 0$:

$$T = k\sqrt{\frac{\ell}{g}}$$

**Output**

Dimensional analysis shows that the period is independent of mass and proportional to $\sqrt{\ell/g}$. The constant $k$ must come from theory or experiment (for small angles, $k = 2\pi$).

#### Buckingham Pi Theorem

If a physical relationship involves $n$ variables and the variables contain $k$ independent base dimensions, then the relationship can be rewritten in terms of $n - k$ independent dimensionless groups $\Pi_1, \dots, \Pi_{n-k}$:

$$f(q_1,\dots,q_n) = 0 \quad\Longleftrightarrow\quad F(\Pi_1,\dots,\Pi_{n-k}) = 0$$

**Procedure**

1. List all $n$ relevant variables (including dimensional constants).
2. Determine the number $k$ of independent base dimensions (matrix rank of the dimensional matrix).
3. Choose $k$ repeating variables that together span all base dimensions and are mutually independent.
4. Form each $\Pi_i$ from one non-repeating variable times the repeating variables raised to exponents that make the product dimensionless.
5. Express the result as $\Pi_1 = \phi(\Pi_2,\dots)$ and determine $\phi$ by experiment or simulation.

**Example: Pressure Drop in a Pipe**

Variables: $\Delta p,\ \rho,\ v,\ D,\ \mu,\ L,\ \varepsilon$ (roughness), so $n = 7$, $k = 3$ (M, L, T), giving $n-k = 4$ groups. A standard set is:

$$\Pi_1 = \frac{\Delta p}{\rho v^2},\quad \Pi_2 = \frac{\rho v D}{\mu} = Re,\quad \Pi_3 = \frac{L}{D},\quad \Pi_4 = \frac{\varepsilon}{D}$$

**Output**

The relationship becomes $\dfrac{\Delta p}{\rho v^2} = \phi\!\left(Re,\ \dfrac{L}{D},\ \dfrac{\varepsilon}{D}\right)$, consistent with the Darcy–Weisbach form $\Delta p = f(Re,\varepsilon/D)\,\dfrac{L}{D}\,\dfrac{\rho v^2}{2}$. A seven-variable problem reduces to four groups, sharply cutting the number of experiments needed.

#### Computing Pi Groups with Linear Algebra

The dimensional matrix $\mathbf{A}$ has one column per variable and one row per base dimension. Exponent vectors $\mathbf{x}$ producing dimensionless groups lie in the null space:

$$\mathbf{A}\mathbf{x} = \mathbf{0}$$

```python
import sympy as sp

# Variables: dp, rho, v, D, mu
# Rows: M, L, T
A = sp.Matrix([
    [ 1,  1,  0, 0,  1],   # M
    [-1, -3,  1, 1, -1],   # L
    [-2,  0, -1, 0, -1],   # T
])

null_basis = A.nullspace()
names = ["dp", "rho", "v", "D", "mu"]
for vec in null_basis:
    vec = vec * sp.ilcm(*[term.q for term in vec])   # clear denominators
    group = " * ".join(f"{n}^{e}" for n, e in zip(names, vec) if e != 0)
    print("Pi =", group)
```

**Output**

The two independent groups printed are combinations equivalent to $\Delta p/(\rho v^2)$ and $Re^{-1}$ or $Re$ (the null-space basis is not unique; any product of powers of the basis groups is also a valid group).

---

### Dimensionless Groups in CPS-Relevant Domains

| Group | Definition | Physical Meaning | Typical Domain |
| --- | --- | --- | --- |
| Reynolds, $Re$ | $\dfrac{\rho v L}{\mu}$ | Inertial versus viscous forces | Fluid power, cooling flows |
| Mach, $Ma$ | $\dfrac{v}{c_s}$ | Flow speed versus sound speed | Pneumatics, compressible flow |
| Froude, $Fr$ | $\dfrac{v}{\sqrt{gL}}$ | Inertia versus gravity | Free-surface flow |
| Prandtl, $Pr$ | $\dfrac{c_p\mu}{k}$ | Momentum versus thermal diffusivity | Heat transfer |
| Nusselt, $Nu$ | $\dfrac{hL}{k}$ | Convective versus conductive heat transfer | Cooling design |
| Biot, $Bi$ | $\dfrac{hL_c}{k_s}$ | Surface versus internal thermal resistance | Transient conduction |
| Strouhal, $St$ | $\dfrac{fL}{v}$ | Unsteady oscillation versus advection | Flow-induced vibration |
| Damping ratio, $\zeta$ | $\dfrac{c}{2\sqrt{km}}$ | Damping versus critical damping | Mechanical and electrical systems |
| Quality factor, $Q$ | $\dfrac{1}{2\zeta}$ (lightly damped) | Energy stored versus dissipated per cycle | Resonators, filters |
| Per-unit quantities | $\dfrac{\text{actual}}{\text{base}}$ | Normalized electrical values | Power systems, drives |
| Duty cycle | $\dfrac{t_{on}}{T}$ | Fraction of period active | PWM, power electronics |

#### Similitude and Scale Models

A scale model reproduces a full-scale system's behavior if the relevant dimensionless groups match between model (m) and prototype (p):

$$Re_m = Re_p,\qquad Fr_m = Fr_p \ \ (\text{as applicable})$$

**Example: Water-Tunnel Model**

A 1:10 scale model in water is tested to represent a prototype moving at $v_p = 5\ \mathrm{m/s}$ in the same fluid. Matching $Re$ requires

$$v_m = v_p \frac{L_p}{L_m} = 5 \times 10 = 50\ \mathrm{m/s}$$

**Output**

The required model speed is 50 m/s, often impractical; this illustrates why engineers use different fluids, pressurized tunnels, or partial similarity (matching only the dominant groups) and why simulation complements physical scaling.

---

### Nondimensionalization of Models

Scaling governing equations with characteristic values shows which terms dominate and improves numerical conditioning.

**Example: Mass–Spring–Damper**

Starting equation: $m\ddot{x} + c\dot{x} + kx = F(t)$. Define the natural frequency $\omega_n = \sqrt{k/m}$, damping ratio $\zeta = c/(2\sqrt{km})$, a characteristic length $x_c$, and dimensionless time $\tau = \omega_n t$ with $\xi = x/x_c$:

$$\xi'' + 2\zeta\,\xi' + \xi = \frac{F(t)}{k\,x_c}$$

**Output**

The behavior is governed by just two parameters ($\zeta$ and the normalized forcing), independent of the particular mass, stiffness, and damping values. The same equation also describes a series RLC circuit with $\omega_n = 1/\sqrt{LC}$ and $\zeta = \dfrac{R}{2}\sqrt{C/L}$, which demonstrates the analogy between mechanical and electrical domains.

#### Cross-Domain Analogies

| Mechanical (translational) | Electrical (force–voltage) | Thermal | Hydraulic |
| --- | --- | --- | --- |
| Force $F$ | Voltage $V$ | Temperature difference $\Delta T$ | Pressure difference $\Delta p$ |
| Velocity $v$ | Current $I$ | Heat flow $\dot{Q}$ | Volume flow $Q$ |
| Mass $m$ | Inductance $L$ | (thermal inertia differs in form) | Fluid inertance |
| Damper $c$ | Resistance $R$ | Thermal resistance $R_{th}$ | Hydraulic resistance |
| Spring $1/k$ | Capacitance $C$ | Thermal capacitance $C_{th}$ | Hydraulic capacitance |

Effort–flow analogies (and bond-graph modeling) provide a unified language for multi-domain CPS models; mapping choices (force–voltage versus force–current) are conventions, and the pairing must be applied consistently.

---

### Significant Figures, Precision, and Uncertainty

#### Terminology

- **Accuracy**: closeness to the true value; **precision**: repeatability; **resolution**: smallest distinguishable change; **uncertainty**: quantified doubt about a result (see the Guide to the Expression of Uncertainty in Measurement, GUM).
- **Systematic error (bias)** versus **random error**.

#### Significant Figures

Report results with a number of significant figures consistent with their uncertainty. Multiplication and division retain the fewest significant figures among inputs; addition and subtraction retain the fewest decimal places. Carry extra digits during intermediate calculations and round only the final result.

#### Propagation of Uncertainty

For $y = f(x_1,\dots,x_n)$ with independent standard uncertainties $u(x_i)$:

$$u_c(y) = \sqrt{\sum_{i=1}^{n}\left(\frac{\partial f}{\partial x_i}\right)^2 u^2(x_i)}$$

For power-law products $y = x_1^{a}x_2^{b}\cdots$, relative uncertainties combine as:

$$\frac{u_c(y)}{|y|} = \sqrt{a^2\left(\frac{u(x_1)}{x_1}\right)^2 + b^2\left(\frac{u(x_2)}{x_2}\right)^2 + \cdots}$$

**Example: Electrical Power Measurement**

A voltage of $24.00\ \mathrm{V}$ ($u = 0.05\ \mathrm{V}$) is applied to a resistor of $12.0\ \Omega$ ($u = 0.1\ \Omega$). Power $P = V^2/R$:

$$P = \frac{24.00^2}{12.0} = 48.0\ \mathrm{W}$$



$$\frac{u(P)}{P} = \sqrt{\left(2\cdot\frac{0.05}{24.00}\right)^2 + \left(\frac{0.1}{12.0}\right)^2} = \sqrt{(0.004167)^2 + (0.008333)^2} \approx 0.00932$$



$$u(P) \approx 0.45\ \mathrm{W}$$

**Output**

$P = 48.0 \pm 0.45\ \mathrm{W}$ (standard uncertainty); reporting $48.00\ \mathrm{W}$ would overstate precision.

#### Sensor and ADC Scaling

Converting raw ADC counts to engineering units is a unit-and-scale operation with quantization uncertainty:

$$x_{eng} = x_{min} + \frac{N}{2^{b}-1}\,(x_{max} - x_{min}),\qquad \text{LSB} = \frac{x_{max}-x_{min}}{2^{b}-1}$$

**Example: 4–20 mA Pressure Transmitter**

A transmitter spans 0–10 bar over 4–20 mA. A 12-bit ADC reads a 250 Ω shunt (1–5 V) with a 0–5 V full-scale reference. Raw count $N = 2048$.

$$V = \frac{2048}{4095}\times 5 = 2.5006\ \mathrm{V},\quad I = \frac{V}{250} = 10.002\ \mathrm{mA}$$



$$p = 10\ \mathrm{bar}\times\frac{I - 4\ \mathrm{mA}}{16\ \mathrm{mA}} = 10\times\frac{6.002}{16} \approx 3.75\ \mathrm{bar}$$

**Output**

The measured pressure is about 3.75 bar. One ADC count corresponds to roughly $1.22\ \mathrm{mV}$, or about $0.0049\ \mathrm{mA}$, or about $0.003\ \mathrm{bar}$, though analog front-end error, reference drift, and sensor accuracy typically dominate over quantization.

---

### Engineering Modeling Practice

#### What a Model Is

A model is a purposeful simplification of a system. It is judged by fitness for a stated purpose (design, control, monitoring, prediction), not by completeness.

#### Model Types

| Type | Description | Example |
| --- | --- | --- |
| First-principles (white-box) | Derived from physical laws | Newton–Euler equations, circuit laws, conservation equations |
| Empirical (black-box) | Fitted to data without physical structure | Neural networks, ARX, regression |
| Gray-box | Physical structure with parameters estimated from data | Motor model with identified inertia and friction |
| Lumped-parameter | Spatially uniform elements, ordinary differential equations | RC thermal network |
| Distributed-parameter | Partial differential equations in space and time | Heat conduction, transmission lines |
| Discrete-event | State changes at events | Conveyor and queue simulation |
| Hybrid | Continuous dynamics plus discrete switching | Thermostat, PLC-controlled process |
| Reduced-order | Simplified from a high-fidelity model | Modal truncation of a finite element model |

#### Modeling Workflow

```mermaid
flowchart TD
    A[Define purpose and requirements] --> B[Identify variables, units, boundaries]
    B --> C[State assumptions and simplifications]
    C --> D[Formulate equations]
    D --> E[Nondimensionalize and check dimensions]
    E --> F[Implement in code or simulation tool]
    F --> G[Verification: solves the equations correctly?]
    G --> H[Parameter estimation and calibration]
    H --> I[Validation: matches reality for intended use?]
    I --> J{Adequate?}
    J -- No --> C
    J -- Yes --> K[Uncertainty and sensitivity analysis]
    K --> L[Documentation, versioning, deployment]
    L --> M[Monitor and update with field data]
    M --> H
```

#### Verification versus Validation

- **Verification**: "Are we solving the equations right?" Includes code testing, unit checks, mesh and time-step convergence studies, and comparison with analytical solutions.
- **Validation**: "Are we solving the right equations?" Compares model predictions to independent experimental data within the intended operating domain.
- **Calibration** (parameter estimation) adjusts parameters to fit data; a calibrated model should be validated on data not used for calibration.

#### Assumptions and Model Fidelity

Document explicitly: operating range, neglected effects (friction, thermal drift, compressibility, saturation, delays), boundary and initial conditions, and the sign and coordinate conventions. Extrapolating beyond the validated range is a common cause of model failure.

#### Order-of-Magnitude and Sanity Checks

- **Back-of-the-envelope estimates** should precede detailed simulation.
- **Limiting cases**: does the model behave correctly as a parameter goes to zero or infinity?
- **Conservation checks**: energy, mass, charge, and momentum balances.
- **Sign checks**: dissipative elements should not create energy.
- **Time-scale separation**: identify fast and slow dynamics to decide on model reduction or stiff solvers.

**Example: Sanity Check of a Motor Sizing Estimate**

A load requires $T = 5\ \mathrm{N\,m}$ at $n = 1500\ \mathrm{rpm}$.

$$\omega = \frac{2\pi \cdot 1500}{60} = 157.1\ \mathrm{rad/s},\qquad P = T\omega = 5\times157.1 \approx 785\ \mathrm{W}$$

**Output**

Mechanical shaft power is about 0.79 kW. Applying a hypothetical drive and motor efficiency of 0.85 gives an electrical input of about 0.92 kW. A simulation result of 79 W or 7.9 kW would immediately signal a unit or scaling error (for example, using rpm where rad/s was required).

#### Sensitivity Analysis

Local sensitivity uses partial derivatives; normalized sensitivity is:

$$S_{i} = \frac{\partial y}{\partial p_i}\,\frac{p_i}{y}$$

Global methods (Sobol indices, Morris screening, Monte Carlo sampling) explore parameter interactions across ranges, and rank which parameters must be measured accurately.

---

### Modeling Dynamic Systems

#### State-Space Form

$$\dot{\mathbf{x}} = \mathbf{A}\mathbf{x} + \mathbf{B}\mathbf{u},\qquad \mathbf{y} = \mathbf{C}\mathbf{x} + \mathbf{D}\mathbf{u}$$

Each state, input, and output should have a documented unit, and the matrix entries inherit mixed units accordingly (for instance, entries relating current to voltage carry $\mathrm{A/V}$ dimensions in a way that keeps $\mathbf{A}\mathbf{x}$ dimensionally consistent with $\dot{\mathbf{x}}$).

#### Example: DC Motor Model

Electrical: $L\dfrac{di}{dt} + Ri + K_e\omega = V$. Mechanical: $J\dfrac{d\omega}{dt} + b\omega = K_t i - T_L$.

| Symbol | Meaning | SI Unit |
| --- | --- | --- |
| $L$ | Armature inductance | H |
| $R$ | Armature resistance | Ω |
| $K_e$ | Back-EMF constant | V·s/rad |
| $K_t$ | Torque constant | N·m/A |
| $J$ | Rotor inertia | kg·m² |
| $b$ | Viscous friction | N·m·s/rad |
| $T_L$ | Load torque | N·m |

In SI, $K_e$ and $K_t$ are numerically equal (they share the unit V·s/rad = N·m/A) for an ideal motor; catalog data in mixed units (V/krpm, oz·in/A) require conversion before use.

```python
import numpy as np
from scipy.integrate import solve_ivp

# Parameters in SI (illustrative)
R, L = 1.2, 2.0e-3          # ohm, H
Ke = Kt = 0.05              # V*s/rad and N*m/A
J, b = 2.0e-5, 1.0e-5       # kg*m^2, N*m*s/rad
V, TL = 24.0, 0.02          # V, N*m

def motor(t, x):
    i, w = x
    di = (V - R*i - Ke*w) / L
    dw = (Kt*i - b*w - TL) / J
    return [di, dw]

sol = solve_ivp(motor, (0, 0.5), [0.0, 0.0], method="LSODA", rtol=1e-8, atol=1e-10)
w_final = sol.y[1, -1]
print(f"Steady speed: {w_final:.1f} rad/s = {w_final*60/(2*np.pi):.0f} rpm")
```

**Output**

The simulation settles to a steady speed of roughly 400 rad/s (approximately 3800 rpm) for these illustrative parameters; the electrical time constant $L/R \approx 1.7\ \mathrm{ms}$ is much faster than the mechanical time constant, so the system is a moderately stiff problem, which motivates the choice of a stiff-capable solver. Exact numerical output depends on solver settings.

#### Discretization and Sampling

Digital controllers work on sampled data. A continuous system must be discretized (zero-order hold, Tustin, or exact matrix exponential) at sample time $T_s$:

$$\mathbf{A}_d = e^{\mathbf{A}T_s},\qquad \mathbf{B}_d = \int_0^{T_s} e^{\mathbf{A}\tau}\,d\tau\,\mathbf{B}$$

Sampling should satisfy the Nyquist criterion $f_s > 2f_{max}$, with practical control loops typically sampling much faster (commonly 10–20 times the closed-loop bandwidth, a rule of thumb [Inference: varies by application]). Time units, sample-period units, and time-stamp resolution must be consistent between plant, controller, and data logger.

---

### Units in Software and Data Systems

#### Failure Modes

| Failure | Example | Consequence |
| --- | --- | --- |
| Unit mismatch at interfaces | m versus mm, psi versus kPa | Wrong actuation, false alarms |
| Implicit units in variable names | `speed` with no unit | Ambiguity across teams |
| Degrees versus radians | `sin(90)` in code expecting radians | Incorrect kinematics |
| Integer overflow and scaling | Fixed-point scaling errors in PLC or MCU | Saturated or wrapped values |
| Time base confusion | ms versus s, UTC versus local | Misaligned data, incorrect derivatives |
| Floating-point precision | Single precision for large offsets (timestamps) | Loss of resolution |
| Sign and frame conventions | Left-handed versus right-handed axes, NED versus ENU | Inverted motion |

#### Good Practice

- **Use SI internally**, converting only at input/output boundaries.
- **Encode units in names or types**: `pressure_kpa`, `speed_rad_s`, or unit-aware types.
- **Use unit-aware libraries** that raise errors on inconsistent operations.
- **Attach units to data schemas**: OPC UA `EUInformation` (engineering unit metadata, using UNECE Recommendation 20 codes), the Asset Administration Shell property definitions, and standardized dictionaries (IEC CDD, ECLASS) carry unit semantics; MQTT/JSON payloads should include unit fields or a documented schema (for example, SenML defines a `u` field for units).
- **Unit-test conversions** with known reference values and round-trip checks.
- **Document coordinate frames and sign conventions** in interface control documents.

#### Unit-Aware Computation in Python (pint)

```python
import pint

ureg = pint.UnitRegistry()
Q_ = ureg.Quantity

pressure = Q_(90, "psi")
diameter = Q_(2.0, "inch")
area = 3.141592653589793 * (diameter / 2) ** 2
force = (pressure * area).to("newton")
print(f"Force: {force:.1f}")          # about 1258 N

# Dimensional checking catches errors:
try:
    bad = pressure + Q_(5, "meter")   # pressure + length is invalid
except pint.DimensionalityError as e:
    print("Caught:", e)

# Temperature differences vs absolute temperatures require care
t1 = Q_(25, "degC")
dt = Q_(10, "delta_degC")
print(t1 + dt)                        # 35 degC
```

**Key Points**

- `pint` (and similar libraries such as `astropy.units`, `unyt`, or Boost.Units and mp-units in C++) turns unit errors into run-time exceptions instead of silent numerical errors.
- Unit libraries add overhead, so many teams use them in modeling, analysis, and test code while deploying plain floats with documented units in tight real-time loops.
- Library behavior and API details can vary by version.

#### Physical-Unit Safety in PLC and Embedded Code

- IEC 61131-3 has no native unit types; use naming conventions (`Pressure_bar`), structured types, and engineering-unit scaling blocks.
- Fixed-point arithmetic requires explicit scaling factors, documented and reviewed (for example, representing 0.01 mm resolution as a signed 32-bit integer in units of 10 µm).
- Range-check inputs and saturate outputs; treat out-of-range sensor values as faults.

---

### Numerical Considerations

- **Floating-point representation**: IEEE 754 double precision has roughly 15–16 significant decimal digits; single precision about 7. Subtracting nearly equal numbers causes catastrophic cancellation.
- **Conditioning and scaling**: large differences in magnitude among state variables (for example, position in metres and current in amperes) can degrade solver accuracy; nondimensionalization or state scaling helps.
- **Stiffness**: widely separated time scales require implicit or stiff solvers (BDF, Rosenbrock, LSODA).
- **Convergence studies**: halve the step size or refine the mesh until results change by less than the required tolerance; Richardson extrapolation estimates discretization error.
- **Event handling**: switching, saturation, and contact events need zero-crossing detection to avoid step-size chattering.

**Example: Time-Step Convergence of Explicit Euler**

For $\dot{x} = -\lambda x$ with $\lambda = 100\ \mathrm{s^{-1}}$, explicit Euler is stable only if $|1 - \lambda h| < 1$, meaning $h < 2/\lambda = 0.02\ \mathrm{s}$.

**Output**

A time step of 0.03 s produces growing oscillations even though the true solution decays; accuracy demands are typically much stricter than the stability bound, which is why the time step must be justified by a convergence study, not chosen by intuition.

---

### Modeling for CPS and Industry 4.0

#### Digital Twins

A digital twin couples a model to a physical asset through continuous data exchange. Requirements include synchronized time bases, consistent units and reference frames, defined update policies, and model-version traceability. Lifecycle steps: build the model, calibrate and validate, connect to sensor streams, estimate states (Kalman or moving-horizon estimators), detect drift, and recalibrate.

#### Co-Simulation and Model Exchange

- **Functional Mock-up Interface (FMI)**: a standard for exchanging (Model Exchange) and co-simulating (Co-Simulation) dynamic models packaged as Functional Mock-up Units (FMUs); variable units are declared in the model description file, enabling automated unit checks.
- **Modelica**: an acausal, equation-based language with unit attributes on variables, enabling built-in dimensional consistency checks in tools such as OpenModelica and Dymola.
- **SysML and SysML v2**: system-level modeling, with unit and quantity-kind libraries (ISO/IEC 80000 quantities).
- **Simulink/Simscape and similar tools**: signal-based and physical-network modeling; unit consistency must be enforced by settings or conventions.

#### Data-Driven and Hybrid Approaches

- Normalize or standardize inputs before training machine learning models; record scaling parameters so deployment inference uses identical transforms.
- **Physics-informed** approaches embed dimensionless groups, conservation laws, or structural knowledge, improving extrapolation and data efficiency [Inference: benefit depends on problem and data quality].
- Feature engineering with dimensionless groups (such as $Re$ or $Nu$) can improve model generalization across scales.

#### Data Quality and Metadata

For each signal, record: quantity kind, unit, sampling rate, sensor range, calibration date, uncertainty, coordinate frame, and timestamp source. Missing metadata makes historical data unusable for validated modeling.

---

### Common Modeling Errors

| Error | Consequence | Mitigation |
| --- | --- | --- |
| Unit mixing (SI with US customary) | Order-of-magnitude errors | Standardize on SI internally; automated unit tests |
| Confusing gauge and absolute pressure | Wrong gas-law results | Label the pressure reference |
| Using degrees where radians are expected | Wrong trigonometric results | Name variables with units; use unit libraries |
| Confusing rpm with rad/s or Hz | Off by factors of $2\pi$ or 60 | Convert at boundaries |
| Neglecting dimensionless scaling | Poor numerical conditioning | Nondimensionalize or scale states |
| Overfitting calibration data | Poor generalization | Hold-out validation, cross-validation |
| Assuming a validated range extends everywhere | Unsafe extrapolation | Record and enforce validity limits |
| Ignoring uncertainty | Overconfident decisions | Propagate uncertainty; report confidence intervals |
| Undocumented assumptions | Irreproducible results | Model documentation and version control |
| Mixing coordinate frames or sign conventions | Inverted or mirrored behavior | Interface control documents and frame diagrams |

---

### Diagram: Dimensional Analysis Workflow (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 240" width="760" height="240" font-family="sans-serif" font-size="13">
<title>Dimensional Analysis Workflow (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" font-size="15">Buckingham Pi Workflow (svg_diagram)</text>
<rect x="15" y="70" width="130" height="80" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="80" y="102" text-anchor="middle">List variables</text>
<text x="80" y="122" text-anchor="middle" font-size="11">n variables with units</text>
<rect x="165" y="70" width="130" height="80" rx="8" fill="#e6f4ea" stroke="#333" />
<text x="230" y="102" text-anchor="middle">Dimensional matrix</text>
<text x="230" y="122" text-anchor="middle" font-size="11">rank k of base dims</text>
<rect x="315" y="70" width="130" height="80" rx="8" fill="#fef7e0" stroke="#333" />
<text x="380" y="102" text-anchor="middle">Repeating vars</text>
<text x="380" y="122" text-anchor="middle" font-size="11">choose k independent</text>
<rect x="465" y="70" width="130" height="80" rx="8" fill="#fce8e6" stroke="#333" />
<text x="530" y="102" text-anchor="middle">Form Pi groups</text>
<text x="530" y="122" text-anchor="middle" font-size="11">n - k dimensionless</text>
<rect x="615" y="70" width="130" height="80" rx="8" fill="#f3e8fd" stroke="#333" />
<text x="680" y="102" text-anchor="middle">Fit relation</text>
<text x="680" y="122" text-anchor="middle" font-size="11">experiment or simulation</text>
<line x1="145" y1="110" x2="163" y2="110" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<line x1="295" y1="110" x2="313" y2="110" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<line x1="445" y1="110" x2="463" y2="110" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<line x1="595" y1="110" x2="613" y2="110" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<text x="380" y="200" text-anchor="middle" font-size="11">Result: F(Pi_1, ..., Pi_(n-k)) = 0, fewer variables and scale-independent</text>
</svg>

---

### Practical Checklist

1. Write every quantity with its unit and dimension; convert to a consistent system (SI) before computing.
2. Check dimensional homogeneity of each equation before implementing it.
3. Identify and use dimensionless groups to reduce complexity and generalize results.
4. Perform an order-of-magnitude estimate and limiting-case check before simulating.
5. State assumptions, validity range, coordinate frames, and sign conventions.
6. Separate verification, calibration, and validation, using independent data for validation.
7. Quantify measurement and model uncertainty; report results with appropriate significant figures.
8. Encode units in code, data schemas, and interfaces (OPC UA EUInformation, FMI, SenML, unit-aware libraries).
9. Version-control models, parameters, and datasets; record provenance and calibration dates.
10. Monitor deployed models for drift and re-validate after changes to the physical system.

---

### Conclusion

Units, dimensional analysis, and modeling practice are the connective tissue between physical reality, mathematical description, and software implementation. SI provides a common language; dimensional homogeneity and the Buckingham Pi theorem provide powerful consistency checks and reduce problems to their essential dimensionless parameters; disciplined modeling practice (explicit assumptions, verification, validation, uncertainty quantification) makes models trustworthy. In CPS and Industry 4.0, where models, sensors, controllers, and analytics from many vendors interoperate, carrying units and semantics through every interface is a core engineering requirement.

**Related Topics**

- Metrology, calibration, and measurement uncertainty (GUM)
- Buckingham Pi applications in heat transfer and fluid mechanics
- Bond-graph modeling and multi-domain physical modeling
- System identification and parameter estimation
- Model order reduction and surrogate modeling
- FMI, FMUs, and co-simulation orchestration
- Modelica and equation-based modeling
- OPC UA information models and engineering-unit semantics
- Physics-informed machine learning and hybrid digital twins
- Sensitivity analysis and uncertainty quantification (Monte Carlo, polynomial chaos)
- Numerical methods for stiff and hybrid systems
- Per-unit systems in power engineering