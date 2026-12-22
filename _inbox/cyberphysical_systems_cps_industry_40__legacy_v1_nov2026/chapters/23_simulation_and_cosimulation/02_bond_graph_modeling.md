## Bond Graph Modeling


### Overview

A **bond graph** is a domain-neutral, energy-based graphical modeling language introduced by Henry Paynter (MIT, 1959) and later formalized by Karnopp, Rosenberg, and others. It represents a physical system as a network of **ideal energy-storing, dissipating, and converting elements** connected by **power bonds** that carry energy between them. The same small set of elements models electrical, mechanical, hydraulic, thermal, magnetic, and chemical subsystems with identical syntax.

This makes bond graphs well suited to **Cyber-Physical Systems (CPS)** and **Industry 4.0**, where the physical plant is multi-domain and must be coupled to controllers, sensors, and other simulators. Typical applications include:

- Servo drives and electric powertrains
- Hydraulic presses and pneumatic actuators
- Robotic manipulators
- Battery thermal-electrical systems
- HVAC and process plants
- Physics-based digital twins for diagnostics and predictive maintenance

**Key Points**

- Every bond carries two conjugate variables, **effort** $e$ and **flow** $f$, whose product is instantaneous power: $P = e\,f$.
- Only nine element types exist in the classical vocabulary: `Se`, `Sf`, `R`, `C`, `I`, `TF`, `GY`, `0`-junction, `1`-junction.
- **Causality** (which side of a bond computes effort and which computes flow) turns the graphical model into computable equations and reveals structural problems such as algebraic loops.
- Bond graphs are power-conserving by construction, which supports thermodynamic consistency and energy-based diagnostics.
- A bond graph's port structure maps naturally to co-simulation interfaces: causality tells you which variables to expose as inputs and outputs.

### Power Variables and Generalized Quantities

Each bond has an **effort** $e(t)$ and a **flow** $f(t)$. Two time-integral **energy variables** are defined:

$$p(t) = \int e\,dt \qquad q(t) = \int f\,dt$$

- $p$ is the **generalized momentum** (impulse variable).
- $q$ is the **generalized displacement**.

Stored energy is obtained by integrating along these variables:

$$E_C = \int e\,dq \qquad E_I = \int f\,dp$$

| Domain | Effort $e$ | Flow $f$ | Momentum $p$ | Displacement $q$ |
| --- | --- | --- | --- | --- |
| Electrical | Voltage $v$ (V) | Current $i$ (A) | Flux linkage $\lambda$ (Wb) | Charge $q$ (C) |
| Translational mechanics | Force $F$ (N) | Velocity $v$ (m/s) | Momentum (N·s) | Position $x$ (m) |
| Rotational mechanics | Torque $\tau$ (N·m) | Angular velocity $\omega$ (rad/s) | Angular momentum (N·m·s) | Angle $\theta$ (rad) |
| Hydraulic | Pressure $P$ (Pa) | Volumetric flow $Q$ (m³/s) | Pressure momentum (Pa·s) | Volume $V$ (m³) |
| Magnetic (gyrator-capacitor form) | Magnetomotive force | Flux rate $d\phi/dt$ | n/a | Flux $\phi$ |
| Thermal (true bond graph) | Temperature $T$ (K) | Entropy flow rate $\dot S$ (W/K) | n/a | Entropy $S$ (J/K) |
| Chemical | Chemical potential $\mu$ (J/mol) | Molar flow $\dot n$ (mol/s) | n/a | Moles $n$ |

**Note on thermal modeling:** a *pseudo bond graph* uses temperature and heat-flow rate $\dot Q$ as the conjugate pair, but their product is not power, so energy conservation is not enforced by the bond. A *true thermodynamic bond graph* uses temperature and entropy flow rate, so $T\dot S$ is power.

### Bond Notation and Power Direction

A bond is drawn as a line with a **half-arrow** (harpoon). The half-arrow marks the direction of positive power flow, and it is a sign convention only. It does not specify causality.

```plaintext
A ─────⇀ B     power counted positive from A to B:   P = e·f
```

A **causal stroke** (a short perpendicular bar at one end of the bond) is added during causality assignment. It marks the end of the bond that *receives effort* (and therefore outputs flow).

### The Element Vocabulary

#### One-Port Elements

| Element | Name | Constitutive relation (linear) | Role |
| --- | --- | --- | --- |
| `Se` | Source of effort | $e = e_s(t)$ | Voltage source, force source, pressure source |
| `Sf` | Source of flow | $f = f_s(t)$ | Current source, velocity source, pump flow |
| `R` | Resistor | $e = R\,f$ or $f = e/R$ | Dissipates energy (friction, resistance, valve) |
| `C` | Capacitor | $q = C\,e$, i.e. $e = q/C$ | Stores energy in displacement (spring, capacitor, tank) |
| `I` | Inertia | $p = L\,f$, i.e. $f = p/L$ | Stores energy in momentum (mass, inductor, fluid inertance) |

General (nonlinear) constitutive laws are $\Phi_R(e,f)=0$, $\Phi_C(e,q)=0$, and $\Phi_I(f,p)=0$. They may also be **modulated** by a signal.

#### Two-Port Elements

| Element | Relations | Meaning |
| --- | --- | --- |
| `TF` (transformer) | $e_1 = m\,e_2$, $f_2 = m\,f_1$ | Converts efforts to efforts and flows to flows (gear ratio, electrical transformer, lever, piston-area ratio) |
| `GY` (gyrator) | $e_1 = r\,f_2$, $e_2 = r\,f_1$ | Converts flow to effort and vice versa (DC motor, pump, electromagnetic actuator) |

Both are power-conserving: $e_1 f_1 = e_2 f_2$. Their modulated forms, `MTF` and `MGY`, take a signal as modulating parameter. Examples are a variable-ratio transmission and a robot arm's configuration-dependent Jacobian.

#### Junctions (Junction Structure)

| Junction | Constraint | Physical meaning |
| --- | --- | --- |
| `0` (common effort) | $e_1 = e_2 = \dots = e_n$ and $\sum_i s_i f_i = 0$ | Kirchhoff's current law; parallel connection; node with common voltage or pressure |
| `1` (common flow) | $f_1 = f_2 = \dots = f_n$ and $\sum_i s_i e_i = 0$ | Kirchhoff's voltage law; series connection; common velocity or current |

Here $s_i = \pm 1$ depends on whether bond $i$'s half-arrow points into or out of the junction. Junctions are power-conserving: $\sum_i s_i e_i f_i = 0$.

#### Signal (Activated) Bonds

An **activated bond** (full arrow) carries information only and no power. It is used for:

- Sensors (detectors `De` and `Df` measure effort or flow without loading the system)
- Controllers and signal-processing blocks
- Modulating `MTF`, `MGY`, and modulated `R` elements

This is how a bond graph connects to a control law or cyber layer in a CPS.

### Causality

Causality determines the computational direction of every bond. A bond with a causal stroke at one end means that the element at the stroke end **receives effort and outputs flow**, while the other end **outputs effort and receives flow**.

#### Causality Rules per Element

| Element | Causality | Stroke location |
| --- | --- | --- |
| `Se` | Mandatory: outputs effort | At the far end (away from the source) |
| `Sf` | Mandatory: outputs flow | At the source end |
| `C` | Preferred (integral): flow in, effort out | At the far end (away from `C`) |
| `I` | Preferred (integral): effort in, flow out | At the `I` end |
| `R` | Free: either form is valid | Either end |
| `TF` | Different on its two sides: effort in on one bond means effort out on the other | One stroke at `TF`, one away |
| `GY` | Same on its two sides | Both strokes at `GY` or both away |
| `0` | Exactly one bond determines the common effort | Exactly one stroke **at** the junction |
| `1` | Exactly one bond determines the common flow | Exactly one stroke **away from** the junction |

#### Sequential Causality Assignment Procedure (SCAP)

1. Assign mandatory causality to all `Se` and `Sf` sources, then propagate through junctions, `TF`, and `GY` using the rules above.
2. Assign **integral causality** to the `C` and `I` elements and propagate.
3. Assign causality to `R` elements and propagate.
4. If bonds remain unassigned, choose one arbitrarily (preferably at an `R`), assign causality, propagate, and repeat from step 2.

#### Interpreting the Result

- **Integral causality on all storage elements:** each `C` and `I` yields a first-order state equation $\dot q = f$ or $\dot p = e$ in explicit form. The state vector is $x = [q_C^\top, p_I^\top]^\top$.
- **Derivative causality on a storage element:** it indicates dependent energy storage. The model then has fewer independent states than storage elements and algebraic constraints appear. Common remedies are to add a small compliance, regroup elements, or use a DAE-capable solver.
- **Causal loop through only `R` elements (an algebraic loop):** simultaneous equations must be solved at every step. Behavior depends on the solver and tool.
- **Causal conflict at a junction:** this means the model is ill-posed. An example is two `Se` sources imposing different efforts on the same `0`-junction.

### Systematic Construction Procedure

```mermaid
flowchart TD
    A["System description / schematic"] --> B["Identify energy domains and ports"]
    B --> C["Draw word bond graph (subsystems + power bonds)"]
    C --> D["Refine: junction structure + R, C, I, Se, Sf, TF, GY"]
    D --> E["Assign power directions (half-arrows)"]
    E --> F["Simplify graph"]
    F --> G["Assign causality (SCAP)"]
    G --> H{"Derivative causality or algebraic loops?"}
    H -->|No| I["Derive state equations"]
    H -->|Yes| J["Revise model: add compliance, regroup, or use DAE solver"]
    J --> G
    I --> K["Simulate, validate, and export (e.g., FMU)"]
```

#### Domain-Specific Recipes

- **Electrical (voltage = effort, current = flow):** each distinct node voltage becomes a `0`-junction. A two-terminal element between two nodes is attached through a `1`-junction that sums the voltage drop. Components in series on one branch share a `1`-junction.
- **Translational mechanical (force = effort, velocity = flow):** each distinct velocity becomes a `1`-junction. Masses attach to their own velocity junction. Springs and dampers between two velocities attach through a `0`-junction, which carries the common force and sums the flow (velocity difference). Elements referenced to a fixed wall share the mass's `1`-junction because the wall velocity is zero.
- **Hydraulic (pressure = effort, volume flow = flow):** each distinct pressure becomes a `0`-junction. Orifices and long lines (resistance and inertance) connect between them through `1`-junctions.

#### Simplification Rules

1. Remove reference (ground) `0`-junctions and their bonds, since the reference effort contributes no flow equation.
2. Remove any junction that has exactly two bonds with consistent orientation (it is a pass-through).
3. Merge two adjacent junctions of the same type.
4. Remove `1`-junctions attached to zero-flow references (fixed points).

### Deriving State Equations

For a causal bond graph with integral causality:

1. Choose states: $q$ for every `C`, $p$ for every `I`.
2. For each `I`: $\dot p = e_I$, where the effort is expressed through junction equations in terms of states and inputs.
3. For each `C`: $\dot q = f_C$ in the same way.
4. Use constitutive relations (e.g. $f_I = p/L$, $e_C = q/C$) to close the equations.

#### General Matrix Form

For a system with storage vector $z = Qx$ (co-energy variables, with $Q$ the storage constitutive matrix), a dissipative field $D_{out} = L\,D_{in}$, and inputs $u$, the junction structure $S$ gives:

$$\begin{bmatrix}\dot x\\ D_{in}\\ y\end{bmatrix}=
\begin{bmatrix}S_{11}&S_{12}&S_{13}\\S_{21}&S_{22}&S_{23}\\S_{31}&S_{32}&S_{33}\end{bmatrix}
\begin{bmatrix}z\\ D_{out}\\ u\end{bmatrix}$$

Eliminating $D_{in}$ and $D_{out}$ gives:

$$\dot x = \Big(S_{11}Q + S_{12}L(I - S_{22}L)^{-1}S_{21}Q\Big)x + \Big(S_{13} + S_{12}L(I - S_{22}L)^{-1}S_{23}\Big)u$$

Here $D_{in}$ collects the variables entering the dissipative (`R`) field and $D_{out}$ the variables it returns. The matrix $(I - S_{22}L)$ must be invertible, which corresponds to the absence of unsolvable algebraic loops among the `R` elements.

### Worked Examples

#### Example 1: Series RLC Circuit

A voltage source $v(t)$ drives a series resistor, inductor, and capacitor. Series connection means one common current, so there is a single `1`-junction.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 300" width="600" height="300" role="img" aria-labelledby="rlcTitle">
<title id="rlcTitle">Series RLC Bond Graph (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="1.5" font-family="sans-serif">
<text x="300" y="18" text-anchor="middle" fill="currentColor" stroke="none" font-size="14" font-weight="bold">Series RLC Bond Graph (svg_diagram)</text>
<text x="118" y="155" text-anchor="end" fill="currentColor" stroke="none" font-size="14">Se : v(t)</text>
<line x1="125" y1="150" x2="286" y2="150" />
<line x1="286" y1="150" x2="275" y2="143" />
<line x1="287" y1="142" x2="287" y2="158" />
<text x="300" y="156" text-anchor="middle" fill="currentColor" stroke="none" font-size="16" font-weight="bold">1</text>
<line x1="314" y1="150" x2="484" y2="150" />
<line x1="484" y1="150" x2="473" y2="143" />
<line x1="485" y1="142" x2="485" y2="158" />
<text x="496" y="155" fill="currentColor" stroke="none" font-size="14">I : L</text>
<line x1="300" y1="136" x2="300" y2="66" />
<line x1="300" y1="66" x2="293" y2="77" />
<line x1="292" y1="135" x2="308" y2="135" />
<text x="300" y="52" text-anchor="middle" fill="currentColor" stroke="none" font-size="14">C : C</text>
<line x1="300" y1="164" x2="300" y2="234" />
<line x1="300" y1="234" x2="293" y2="223" />
<line x1="292" y1="165" x2="308" y2="165" />
<text x="300" y="254" text-anchor="middle" fill="currentColor" stroke="none" font-size="14">R : R</text>
<text x="300" y="288" text-anchor="middle" fill="currentColor" stroke="none" font-size="11">Half-arrow = positive power direction; short bar = causal stroke (integral causality)</text>
</g>
</svg>

**Causality check at the `1`-junction:** `Se` imposes effort (stroke at the junction), `C` outputs effort (stroke at the junction), `R` receives flow and outputs effort (stroke at the junction), and `I` outputs flow (stroke at the `I` end, away from the junction). Exactly one stroke is away from the junction, so the `1`-junction rule is satisfied.

**State variables:** $q$ (charge on `C`) and $p$ (flux linkage of `I`).

$$\dot p = v(t) - e_R - e_C = v(t) - \frac{R}{L}\,p - \frac{1}{C}\,q$$



$$\dot q = f = \frac{p}{L}$$

In matrix form:

$$\begin{bmatrix}\dot q\\ \dot p\end{bmatrix}=
\begin{bmatrix}0 & 1/L\\ -1/C & -R/L\end{bmatrix}
\begin{bmatrix}q\\ p\end{bmatrix}+
\begin{bmatrix}0\\ 1\end{bmatrix}v(t)$$

#### Example 2: Mass-Spring-Damper (Mechanical Analogy)

For a mass $m$ attached to a fixed wall by a spring $k$ and damper $b$, with an applied force $F(t)$, all elements share the mass's velocity. The bond graph has the **same topology as Example 1**: `Se : F`, `I : m`, `R : b`, `C : 1/k` all on one `1`-junction.

$$\dot p = F(t) - b\,\frac{p}{m} - k\,x \qquad \dot x = \frac{p}{m}$$

The structural equivalence $m \leftrightarrow L$, $1/k \leftrightarrow C$, $b \leftrightarrow R$, $F \leftrightarrow v$ is the **force-voltage analogy**. Bond graphs express it directly through identical structure.

#### Example 3: Two-Mass System (0-Junction for the Spring)

Masses $m_1$ and $m_2$ are connected by a spring $k$. Mass 1 has damper $b_1$ to ground and an applied force $F$. Mass 2 has damper $b_2$ to ground. The spring sees the velocity difference $v_1 - v_2$, so it attaches through a `0`-junction between the two velocity `1`-junctions.

```mermaid
flowchart LR
    SeF["Se : F"] --> J1(("1 : v1"))
    J1 --> I1["I : m1"]
    J1 --> R1["R : b1"]
    J1 --> Z0(("0 : spring"))
    Z0 --> C1["C : 1/k"]
    Z0 --> J2(("1 : v2"))
    J2 --> I2["I : m2"]
    J2 --> R2["R : b2"]
```

Let $x_s$ be the spring elongation (the displacement state of the `C` element):

$$\dot p_1 = F - b_1 v_1 - k\,x_s \qquad \dot p_2 = k\,x_s - b_2 v_2 \qquad \dot x_s = v_1 - v_2$$

with $v_i = p_i/m_i$. Three storage elements give three states.

#### Example 4: DC Motor with Mechanical Load (Gyrator)

The armature circuit (resistance $R_a$, inductance $L_a$) is coupled to the shaft (inertia $J$, viscous friction $b$, load torque $\tau_L$) by a gyrator with modulus $k$ (the torque and back-EMF constant). The gyrator links the electrical flow (current) to the mechanical effort (torque) and the mechanical flow (angular velocity) to the electrical effort (back-EMF).

```mermaid
flowchart LR
    SeV["Se : V"] --> JA(("1 : armature"))
    JA --> RA["R : Ra"]
    JA --> IA["I : La"]
    JA --> GY["GY : k"]
    GY --> JS(("1 : shaft"))
    JS --> IJ["I : J"]
    JS --> RB["R : b"]
    JS --> SeL["Se : tau_L"]
```

**Causality:** `Se` imposes $V$; `I : La` outputs current $i$ (integral); the `GY` receives $i$ and outputs torque $\tau = k\,i$ onto the shaft junction; `I : J` outputs $\omega$; the `GY` receives $\omega$ and outputs back-EMF $k\,\omega$ onto the armature junction. All storage elements are in integral causality, so the model is explicit.

**State variables:** $p_L = L_a i$ and $p_J = J\omega$.

$$\dot p_L = V - R_a\,\frac{p_L}{L_a} - k\,\frac{p_J}{J}$$



$$\dot p_J = k\,\frac{p_L}{L_a} - b\,\frac{p_J}{J} - \tau_L$$



$$\begin{bmatrix}\dot p_L\\ \dot p_J\end{bmatrix}=
\begin{bmatrix}-R_a/L_a & -k/J\\ k/L_a & -b/J\end{bmatrix}
\begin{bmatrix}p_L\\ p_J\end{bmatrix}+
\begin{bmatrix}1&0\\0&-1\end{bmatrix}
\begin{bmatrix}V\\ \tau_L\end{bmatrix}$$

**Simulation of the Bond Graph Equations (Python)**

```python
import numpy as np
from scipy.integrate import solve_ivp

# Parameters (SI units)
V, Ra, La = 12.0, 1.0, 0.5e-3
k, J, b, tau_L = 0.1, 0.01, 1e-3, 0.1

def dcmotor_bg(t, x):
    p_L, p_J = x                 # energy variables of the two I elements
    i = p_L / La                 # I constitutive law (flow out, integral causality)
    w = p_J / J
    e_Ra = Ra * i                # R : Ra   (flow in -> effort out)
    e_b = b * w                  # R : b
    e_gy_elec = k * w            # GY: back-EMF (effort onto armature junction)
    e_gy_mech = k * i            # GY: motor torque (effort onto shaft junction)
    dp_L = V - e_Ra - e_gy_elec          # 1-junction: sum of efforts
    dp_J = e_gy_mech - e_b - tau_L       # 1-junction: sum of efforts
    return [dp_L, dp_J]

sol = solve_ivp(dcmotor_bg, (0.0, 10.0), [0.0, 0.0],
                method="Radau", rtol=1e-8, atol=1e-10)
p_L, p_J = sol.y[:, -1]
print(f"i = {p_L / La:.3f} A, omega = {p_J / J:.3f} rad/s")
```

**Output**

The analytical steady state is obtained by setting both derivatives to zero:

$$\omega_{ss} = \frac{kV - R_a\tau_L}{R_a b + k^2} \qquad i_{ss} = \frac{b\,\omega_{ss} + \tau_L}{k}$$

For the parameters above, $\omega_{ss} = 1.1/0.011 = 100$ rad/s and $i_{ss} = 2$ A, so the script is expected to print values close to `i = 2.000 A, omega = 100.000 rad/s`. Exact digits depend on the solver, tolerances, and library version.

#### Example 5: Hydraulic Tank with Valve

A pump delivers volumetric flow $Q_{in}$ into a tank of cross-section $A$ that drains through a linear valve of hydraulic resistance $R_h$. The tank bottom pressure is the common effort, so one `0`-junction connects three elements:

- `Sf : Q_in`
- `C : C_h`
- `R : R_h`

Here $C_h = A/(\rho g)$.

$$\dot V = Q_{in} - \frac{P}{R_h}, \qquad P = \frac{V}{C_h}, \qquad h = \frac{V}{A}$$

At steady state, $P = R_h\,Q_{in}$. A nonlinear turbulent valve is represented by a nonlinear `R`, $Q = K\,\mathrm{sgn}(P)\sqrt{|P|}$, which can also be modulated by a valve-position signal through an activated bond.

### Multiport Fields, Modulation, and Nonlinearity

- **Multiport `C`, `I`, `R` fields:** couple several ports through one constitutive relationship. Examples are a piezoelectric transducer, a thermoelastic solid, or a coupled-coil transformer. Energy-conserving fields satisfy reciprocity (Maxwell symmetry of the constitutive matrix).
- **Modulated elements** (`MTF`, `MGY`, modulated `R`): a signal alters a parameter. A robot joint's transformation between joint and Cartesian space is a typical `MTF`.
- **Nonlinear storage laws:** $e = \phi_C(q)$ for a nonlinear spring or saturating inductor; the energy $\int e\,dq$ remains well-defined.
- **Thermodynamic coupling:** the thermodynamic `R` (sometimes written `RS`) converts dissipated power into entropy flow, $\dot S_{gen} = e f/T$, which feeds a thermal sub-bond graph. This captures friction heating or Joule heating in a power-consistent way.

### Relation to Other Modeling Formalisms

| Formalism | Relationship to bond graphs |
| --- | --- |
| Port-Hamiltonian systems | Bond graphs correspond to port-Hamiltonian systems whose structure is a Dirac structure (the junction structure) plus resistive and storage ports |
| Modelica / acausal equation-based languages | Same acausal, equation-oriented philosophy; Modelica connectors use across/through variable pairs analogous to effort/flow; bond graph libraries exist for Modelica (e.g. BondLib) |
| Signal-flow diagrams (Simulink-style) | Causal and block-oriented; bond graphs yield an equivalent signal-flow form after causality assignment |
| Linear graphs / network analysis | Bond graphs generalize them across domains and include `GY` and `TF` couplings natively |

**Port-Hamiltonian form of Example 1.** Take the Hamiltonian $H = \frac{q^2}{2C} + \frac{p^2}{2L}$ and the state $x = (q, p)^\top$:

$$\dot x = (\mathcal J - \mathcal R)\nabla H + g\,u,\qquad y = g^\top \nabla H$$

with

$$\mathcal J = \begin{bmatrix}0&1\\-1&0\end{bmatrix},\quad \mathcal R = \begin{bmatrix}0&0\\0&R\end{bmatrix},\quad g = \begin{bmatrix}0\\1\end{bmatrix}$$

This reproduces the RLC equations with $u = v(t)$ and $y = i = p/L$. The skew-symmetric $\mathcal J$ is the power-conserving junction structure, and $\mathcal R$ is the dissipation.

### Structural Analysis and Control-Oriented Uses

Because causality is structural, several properties can be read from the graph without computing any matrices:

- **Structural controllability and observability** follow from causal paths between sources or sensors and the storage elements.
- **Relative degree and input-output structure** can be estimated from the lengths of causal paths.
- **Inverse models:** swapping causality at an output detector and an input source (a *bicausal bond*) yields an inverse model usable for feedforward and flatness-based control design.
- **Diagnostics:** analytical redundancy relations (ARRs) are derived from junction constraint equations in which redundant sensors appear. Residuals computed from ARRs support fault detection and isolation in condition monitoring, which is a core Industry 4.0 use case. The detectability of a given fault depends on sensor placement and on parameter uncertainty.

### Bond Graphs in Co-Simulation and Digital Twins

**Co-simulation refresher:** *co-simulation* couples separately developed simulators (subsystem models, each with its own solver) that exchange data at discrete communication points. The **Functional Mock-up Interface (FMI)** is a standard for packaging such models as *FMUs* with declared inputs and outputs.

How bond graphs relate to it:

1. **Interface causality:** at a cut through a bond, one side outputs effort and the other outputs flow. This maps directly onto FMU input/output declarations (for instance, one subsystem outputs force and receives velocity, and the other does the reverse).
2. **Power-consistent coupling:** a bond cut carries power $P = e\,f$. In a discretely coupled simulation with held coupling variables, the mismatch of exchanged power can be integrated as an *energy residual* $\int(P_A + P_B)\,dt$ (with both bonds oriented into their respective subsystems). It is commonly used as an indicator of coupling error, and large values suggest a smaller communication step or a more robust coupling scheme.
3. **Algebraic loops across the interface:** causality conflicts or derivative causality at the interface indicate that a simple explicit (Jacobi or Gauss-Seidel) exchange may be unstable or inaccurate, and iterative or implicit coupling may be needed.
4. **Transmission line modeling (TLM) decoupling:** the physical delay of a wave in a long line (hydraulic line or mechanical compliance) is used to decouple subsystems with a numerically exact delay, since bond-graph-style effort/flow pairs convert into wave variables. The Hopsan simulation tool is an example that uses this principle.
5. **Digital twins:** the physics-based structure, modular ports, and diagnosable causality make bond graphs a convenient basis for twins that combine first-principles models with parameter estimation from plant data.

### Tools

| Tool / Library | Notes |
| --- | --- |
| 20-sim | Commercial environment with a native bond graph editor and code generation |
| Modelica BondLib | Bond graph library for Modelica tools (e.g. Dymola, OpenModelica) |
| BondGraphTools (Python) | Open-source Python library for building and simulating bond graphs, mainly used in systems biology and general modeling; API details may vary by version |
| MS1, SYMBOLS Shakti | Academic and commercial bond graph environments |
| Hopsan | TLM-based simulation tool using a power-port approach related to bond graphs |

Capabilities differ among tools and versions, so consult each tool's documentation.

### Common Pitfalls

- **Sign errors from power direction:** the half-arrow sets the sign of each term in the junction sums. Keep a consistent convention (power into storage elements and out of sources).
- **Missing or extra reference points:** each distinct effort or flow level needs its own junction, and reference junctions must be removed during simplification.
- **Confusing `0` and `1`:** `1` is common flow (series), `0` is common effort (parallel).
- **Mixing effort sources and flow sources on the same junction:** two `Se` on a `0`-junction or two `Sf` on a `1`-junction is a causal conflict.
- **Ignoring derivative causality:** it signals dependent storage elements and may require added compliance or a DAE solver.
- **Pseudo versus true bond graphs:** do not assume energy conservation in thermal models built with temperature and heat flow.

**Conclusion**

Bond graph modeling provides a unified, power-based vocabulary for multi-domain CPS plants. Its main strengths are:

- Systematic equation derivation via causality
- Structural insight (dependencies, loops, diagnosability)
- Power-consistent coupling between domains and between simulators

Its main limits are the learning curve of causality reasoning and the lack of native support in general-purpose simulation tools. Mature tool support exists mainly through dedicated bond graph environments or Modelica libraries.

**Related Topics**

- Port-Hamiltonian systems and Dirac structures
- Modelica acausal modeling and equation-based languages
- FMI and co-simulation master algorithms (Jacobi, Gauss-Seidel, iterative coupling)
- Transmission line modeling (TLM) for decoupled co-simulation
- Energy-residual-based step-size control in co-simulation
- Bond graph-based fault detection and isolation (analytical redundancy relations)
- Multibody dynamics with bond graphs (robotic manipulators)
- Thermodynamic and chemical bond graphs (battery, process systems)
- Bicausal bond graphs and inverse modeling for control design
- Physics-based digital twins and parameter identification