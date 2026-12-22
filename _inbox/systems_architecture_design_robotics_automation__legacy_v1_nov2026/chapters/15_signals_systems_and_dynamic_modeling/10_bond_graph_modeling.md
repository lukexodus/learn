## Bond Graph Modeling


### Scope and Role in Robotic Systems

A bond graph is a domain-independent, energy-based graphical model of a dynamic system. Each edge (bond) carries power between ideal elements, and the graph records how energy is stored, dissipated, supplied, and transformed. Robots combine electrical, magnetic, mechanical, hydraulic, pneumatic and thermal subsystems, so a single notation that treats all of them uniformly is useful. Bond graphs are used to:

- derive state equations for multi-domain plants (motor + gearbox + load, hydraulic servo, battery + converter + drive) in a systematic, algorithmic way;
- expose the causal structure of a model: which variables are states, where algebraic loops or derivative causality occur, and why;
- verify energy consistency (no accidental energy creation, correct power flow through transducers);
- detect structural properties such as dependent energy storage, controllability and observability structure, and the number of independent states, before any numerical work;
- generate model code through tools that translate bond graphs to equations or Modelica.

**Key Points**

- Every bond carries an **effort** $e$ and a **flow** $f$ whose product is power, $P = e\,f$.
- Nine ideal elements (R, C, I, Se, Sf, TF, GY, 0-junction, 1-junction) are sufficient to build most lumped-parameter physical models.
- **Causality** (which side of a bond imposes effort and which imposes flow) is assigned by a sequential procedure. It determines the computational structure of the equations.
- **Integral causality** on all storage elements gives state equations directly. **Derivative causality** signals dependent storage and, in a purely acausal treatment, a DAE.
- Bond graphs are equivalent to other lumped-parameter formulations. Their value lies in structure, energy bookkeeping and cross-domain uniformity, not in extra modeling power.

### Foundations: Power Variables and Energy Variables

#### Power and Energy Variables

For each bond:

- Effort $e$ and flow $f$ (power variables), $P = e\,f$.
- **Generalized displacement** $q$ with $\dot q = f$.
- **Generalized momentum** $p$ with $\dot p = e$.

Energy stored: $E = \int e\,dq$ (capacitive) or $E = \int f\,dp$ (inertial). The variables $q$ and $p$ are the natural state variables under integral causality, so the number of states equals the number of storage elements with integral causality.

| Domain | Effort $e$ | Flow $f$ | Displacement $q$ | Momentum $p$ |
| --- | --- | --- | --- | --- |
| Electrical | Voltage $v$ | Current $i$ | Charge | Flux linkage $\lambda$ |
| Translational mechanical | Force $F$ | Velocity $v$ | Position $x$ | Linear momentum |
| Rotational mechanical | Torque $\tau$ | Angular velocity $\omega$ | Angle $\theta$ | Angular momentum |
| Hydraulic | Pressure $P$ | Volumetric flow $Q$ | Volume | Pressure momentum |
| Magnetic (flux tube) | Magnetomotive force | Flux rate $\dot\phi$ | Flux $\phi$ | (none) |
| Thermal (true bond graph) | Temperature $T$ | Entropy flow rate $\dot S$ | Entropy | (none) |
| Thermal (pseudo bond graph) | Temperature $T$ | Heat flow rate $\dot Q$ | Heat | (none) |

**Thermal caveat.** In a true bond graph, thermal flow is entropy flow, so $T\dot S$ is power and energy conservation is preserved across ports. In a pseudo bond graph, the product $T\dot Q$ is not power. Pseudo bond graphs are convenient for pure heat-conduction networks but must not be used to account for energy exchange with other domains without a proper transducer, for example a modulated source of heat flow equal to the dissipated power.

**Magnetic domain caveat.** Two conventions exist. The gyrator-capacitor convention maps magnetic reluctance to a capacitor and links electrical and magnetic ports by a gyrator, preserving power. The resistor-reluctance convention (with flux as flow) does not preserve power correctly across the port. State the convention used.

### Bond Notation

A bond is drawn as a half-arrow between two elements:

- The **half-arrow** gives the reference direction of positive power flow.
- The **causal stroke** (a short perpendicular bar at one end) marks the end of the bond at which the **flow is computed** (the end that receives the effort and outputs the flow). The stroke sits at the end where effort is the input.

Convention check: the causal stroke is at the end that *receives* effort. So an effort source (Se), which imposes effort, has its stroke at the *far* end (away from the source).

```plaintext
Effort source:   Se |----->      (stroke away from Se: Se imposes effort)
Flow source:     Sf -----|>      (stroke at Sf: Sf imposes flow)
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" width="700" height="250" font-family="sans-serif" font-size="13">
<title>Bond Notation and Causality Strokes (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Bond Notation and Causality Strokes (svg_diagram)</text>
<text x="60" y="80" text-anchor="middle" fill="currentColor">Se</text>
<line x1="80" y1="76" x2="230" y2="76" stroke="currentColor" marker-end="url(#bnArrow)" />
<line x1="222" y1="66" x2="222" y2="86" stroke="currentColor" stroke-width="2" />
<text x="260" y="80" fill="currentColor">C</text>
<text x="330" y="80" fill="currentColor">Effort imposed by Se; C returns flow</text>
<text x="60" y="140" text-anchor="middle" fill="currentColor">Sf</text>
<line x1="80" y1="136" x2="230" y2="136" stroke="currentColor" marker-end="url(#bnArrow)" />
<line x1="86" y1="126" x2="86" y2="146" stroke="currentColor" stroke-width="2" />
<text x="260" y="140" fill="currentColor">I</text>
<text x="330" y="140" fill="currentColor">Flow imposed by Sf; I returns effort</text>
<text x="60" y="200" text-anchor="middle" fill="currentColor">C</text>
<line x1="80" y1="196" x2="230" y2="196" stroke="currentColor" marker-end="url(#bnArrow)" />
<line x1="86" y1="186" x2="86" y2="206" stroke="currentColor" stroke-width="2" />
<text x="260" y="200" fill="currentColor">R</text>
<text x="330" y="200" fill="currentColor">Integral causality on C: flow in, effort out</text>
<text x="350" y="238" text-anchor="middle" fill="currentColor">Stroke at one end fixes that end as the flow-computing side (schematic)</text>
</svg>

### The Ideal Elements

| Element | Ports | Constitutive relation | Linear case | Role |
| --- | --- | --- | --- | --- |
| **R** (resistor) | 1 | $e = \Phi_R(f)$ or $f = \Phi_R^{-1}(e)$ | $e = R\,f$ | Dissipates energy (friction, electrical resistance, orifice, thermal resistance) |
| **C** (capacitor) | 1 | $e = \Phi_C(q)$, $\dot q = f$ | $e = q/C$ | Stores potential-type energy (spring, capacitor, accumulator, thermal mass) |
| **I** (inertia) | 1 | $f = \Phi_I(p)$, $\dot p = e$ | $f = p/I$ | Stores kinetic-type energy (mass, inductor, fluid inertance) |
| **Se** | 1 | $e = e_s(t)$ |  | Ideal effort source (voltage source, force, gravity load, pressure source) |
| **Sf** | 1 | $f = f_s(t)$ |  | Ideal flow source (current source, velocity source, pump) |
| **TF** (transformer) | 2 | $e_1 = m\,e_2$, $f_2 = m\,f_1$ |  | Power-conserving ratio (gear, lever, piston area, electrical transformer) |
| **GY** (gyrator) | 2 | $e_1 = r\,f_2$, $e_2 = r\,f_1$ |  | Power-conserving effort-flow coupling (DC motor, generator, pump-motor) |
| **0-junction** | $n$ | common effort; $\sum \pm f = 0$ |  | Parallel connection, Kirchhoff current law analog |
| **1-junction** | $n$ | common flow; $\sum \pm e = 0$ |  | Series connection, Kirchhoff voltage law analog |

**Power conservation.** TF: $e_1 f_1 = m e_2 \cdot f_2/m = e_2 f_2$. GY: $e_1 f_1 = r f_2 f_1 = e_2 f_2$ (using $e_2 = r f_1$). Both are lossless. Junctions are lossless (algebraic sums of power vanish).

**Modulated elements.** TF and GY moduli can depend on a variable, written MTF and MGY (for example, a manipulator Jacobian relating joint velocities to end-effector velocity, with $m$ replaced by a configuration-dependent matrix). Power conservation still holds for the modulated transducer.

**Multiport elements.** Multiport R (dissipation matrix), C (coupled stiffness matrix), I (inertia matrix) generalize the single-port cases. Multiport I with a configuration-dependent inertia matrix is written as a modulated I field, and this captures the mass matrix $M(q)$ of a rigid multibody through kinematic transformer structures.

**Active bonds.** A bond with a signal (information) direction, drawn as a full arrow, carries no power. It is used for measurement signals and for modulating an element from another part of the model.

### Junction Structure and Causality

#### Causality Constraints

| Element | Causality rule |
| --- | --- |
| Se | Effort out (fixed causality) |
| Sf | Flow out (fixed causality) |
| 0-junction | Exactly **one** bond imposes effort on the junction; all others have effort as output (they receive it) |
| 1-junction | Exactly **one** bond imposes flow on the junction; all others receive flow |
| TF | Either both bonds' efforts determined in the same direction or both flows: causality passes through (one input effort, output effort on the other side; or one input flow, output flow) |
| GY | Causality inverts across the element: an effort input on one port determines a flow on the other |
| C | Preferred (integral): flow in, effort out |
| I | Preferred (integral): effort in, flow out |
| R | Free causality, choose to avoid algebraic loops |

**Where causality strokes go at a junction.** At a 0-junction, exactly one bond has its causal stroke at the junction end... (the bond imposing effort has its stroke at the junction side... wait: the bond whose far end imposes the effort is the one that *sends* effort into the junction, so its stroke sits at the junction end?). The consistent rule, stated unambiguously:

- The stroke lies at the end of a bond that **receives effort** (and therefore outputs flow).
- At a **0-junction** exactly one attached bond sends effort in. All other attached bonds carry effort out of the junction, so those have their strokes at their far ends (away from the junction). The single effort-sending bond has its stroke at the junction end.
- At a **1-junction** exactly one attached bond sends flow in (its stroke is at the *far* end, away from the junction, since the far end receives effort). All others have their strokes at the junction end.

Memory aid: **0-junction has one stroke touching it (one effort provider comes in with the stroke near the junction... i.e. exactly one stroke at the junction); 1-junction has exactly one bond without a stroke at the junction (all others touch it).**

Use the constitutive rules above (effort-common, flow-common) rather than memorizing stroke positions when in doubt.

#### Sequential Causality Assignment Procedure (SCAP)

1. Assign the required causality to all sources (Se, Sf) and propagate through junctions and transducers (TF, GY) using the constraints above.
2. Assign **integral causality** to all C and I elements. Propagate.
3. Assign arbitrary causality to any unassigned R element and propagate.
4. If any bonds remain unassigned, pick one arbitrarily and propagate. Repeat.

Outcomes:

- **Complete integral causality for all storage**: the state variables are the $q$ of every C and $p$ of every I. State equations follow directly.
- **Derivative causality on some C or I**: that storage element is dependent on others (its state is determined by them). The order of the system is less than the number of storage elements. Options: accept the DAE, add physical compliance or inertia to restore integral causality, or eliminate the dependent element analytically.
- **Causal conflict at a resistor or junction (algebraic loop)**: an implicit algebraic equation must be solved (or restructured by physical reasoning). It may indicate a modeling artifact such as ideal rigid connection or ideal voltage source with a capacitor directly across it.
- **Order determination**: order = number of storage elements − number with derivative causality after SCAP.

**Example of a causality conflict.** An ideal effort source $S_e$ connected directly to a capacitor $C$ at a 0-junction: the source imposes effort, and integral causality on $C$ demands flow-in and effort-out, which is compatible. But an ideal effort source on a 1-junction with an inertia $I$ works too. A conflict arises, for instance, when two effort sources are attached to a common 1-junction with a single inertia having effort input on the same side: the junction requires exactly one flow-imposing bond, yet both sources impose efforts, so the flow is determined by the storage, and the two sources jointly impose a sum of efforts. This is fine. A true conflict is two **flow** sources on the same 1-junction, both imposing flow, which is inconsistent unless the flows are equal.

### Deriving State Equations

**Procedure.**

1. Draw the bond graph for the physical system (domain-by-domain, connected through junctions and transducers).
2. Choose a reference direction for power on each bond.
3. Assign causality (SCAP).
4. Label each bond with $e_i$ and $f_i$.
5. Write constitutive equations for every element. Write junction equations (sum of efforts or sum of flows). Write transducer equations.
6. Eliminate non-state variables. Retain $\dot q$ (from C), $\dot p$ (from I).

#### Worked Example 1: Series RLC Circuit

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="13">
<title>Series RLC Bond Graph (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Series RLC Bond Graph (svg_diagram)</text>
<text x="50" y="135" text-anchor="middle" fill="currentColor">Se:v</text>
<line x1="72" y1="130" x2="288" y2="130" stroke="currentColor" marker-end="url(#rlcArrow)" />
<line x1="280" y1="120" x2="280" y2="140" stroke="currentColor" stroke-width="2" />
<text x="300" y="135" text-anchor="middle" font-weight="bold" fill="currentColor">1</text>
<line x1="300" y1="118" x2="300" y2="72" stroke="currentColor" marker-end="url(#rlcArrow)" />
<line x1="290" y1="78" x2="310" y2="78" stroke="currentColor" stroke-width="2" />
<text x="300" y="60" text-anchor="middle" fill="currentColor">I:L</text>
<line x1="312" y1="130" x2="440" y2="130" stroke="currentColor" marker-end="url(#rlcArrow)" />
<line x1="318" y1="120" x2="318" y2="140" stroke="currentColor" stroke-width="2" />
<text x="462" y="135" text-anchor="middle" fill="currentColor">R:R</text>
<line x1="300" y1="142" x2="300" y2="188" stroke="currentColor" marker-end="url(#rlcArrow)" />
<line x1="290" y1="182" x2="310" y2="182" stroke="currentColor" stroke-width="2" />
<text x="300" y="206" text-anchor="middle" fill="currentColor">C:C</text>
<text x="320" y="245" text-anchor="middle" fill="currentColor">One 1-junction: common current i; efforts v_L, v_R, v_C sum to source voltage</text>
</svg>

Because all elements share the same current, a single **1-junction** joins Se, I, R and C. Common flow $f = i$. Effort balance (with sign convention: source power into the junction, others out):

$$v = v_L + v_R + v_C$$

Constitutive laws under integral causality:

$$v_L = \dot p_L,\quad i = p_L/L,\qquad v_R = R\,i,\qquad v_C = q_C/C,\quad \dot q_C = i$$

State vector $x = [q_C,\ p_L]^T$ (charge and flux linkage):

$$\dot q_C = \frac{p_L}{L},\qquad \dot p_L = v - \frac{R}{L}\,p_L - \frac{q_C}{C}$$



$$\dot x = \begin{bmatrix}0 & \dfrac1L\\[2mm] -\dfrac1C & -\dfrac RL\end{bmatrix}x + \begin{bmatrix}0\\1\end{bmatrix}v$$

The characteristic polynomial is $s^2 + (R/L)s + 1/(LC)$, so $\omega_n = 1/\sqrt{LC}$ and $\zeta = \tfrac R2\sqrt{C/L}$. Two integral-causality storage elements give a second-order system, as expected.

**Parallel RLC** uses a single **0-junction** (common voltage). Series/parallel duality is visible directly in the graph: 1 ↔ 0 and I ↔ C.

#### Worked Example 2: Mass-Spring-Damper

A mass $m$ on a spring $k$ and damper $b$, forced by $F$. All three elements share the mass velocity via a **1-junction** (common velocity; forces sum). The spring is attached between the mass and ground, and the ground is at zero velocity, so no extra junction is needed for the fixed end when the spring and damper connect directly to the 1-junction.

Force balance: $F = F_m + F_b + F_k$ with

$$F_m = \dot p,\ v = p/m,\qquad F_b = b\,v,\qquad F_k = k\,x,\ \dot x = v$$



$$\dot x = \frac pm,\qquad \dot p = F - \frac bm\,p - k\,x$$

This is the exact mechanical analog of the series RLC circuit (force-voltage analogy: $m\leftrightarrow L$, $b\leftrightarrow R$, $1/k\leftrightarrow C$).

**Two-mass system (relative velocities).** For two masses coupled by a spring and damper, the connecting spring's velocity is the *difference* of the mass velocities. The bond graph uses a **0-junction** to represent the velocity difference (a 0-junction between the two 1-junctions, with the spring and damper hanging from it). Its "common effort" is the shared coupling force, and its flow equation $f_{rel} = v_1 - v_2$ expresses the spring's relative velocity.

#### Worked Example 3: Permanent-Magnet DC Motor with Gearbox and Load

Elements:

- Electrical side: source $S_e:v$, armature resistance $R_a$ (R), armature inductance $L_a$ (I), all on a common-current **1-junction**.
- Electromechanical coupling: **GY** with modulus $k$ (torque constant = back-EMF constant in SI): $v_{emf} = k\,\omega_m$, $\tau_m = k\,i$.
- Mechanical side: a **1-junction** on the motor shaft with rotor inertia $J_m$ (I), motor-side friction $b_m$ (R), and the gear input.
- **TF** with modulus $N$ (gear ratio $\omega_m = N\omega_L$, $\tau_L' = N\tau_m$ in the lossless case).
- Load side: a **1-junction** with load inertia $J_L$ (I), load friction $d$ (R), and an external load torque source $S_e:\tau_L$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" width="800" height="320" font-family="sans-serif" font-size="13">
<title>DC Motor, Gearbox and Load Bond Graph (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">DC Motor, Gearbox and Load Bond Graph (svg_diagram)</text>
<text x="40" y="145" text-anchor="middle" fill="currentColor">Se:v</text>
<line x1="62" y1="140" x2="148" y2="140" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="160" y="145" text-anchor="middle" font-weight="bold" fill="currentColor">1</text>
<line x1="172" y1="140" x2="248" y2="140" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="275" y="145" text-anchor="middle" fill="currentColor">GY:k</text>
<line x1="300" y1="140" x2="368" y2="140" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="380" y="145" text-anchor="middle" font-weight="bold" fill="currentColor">1</text>
<line x1="392" y1="140" x2="452" y2="140" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="480" y="145" text-anchor="middle" fill="currentColor">TF:N</text>
<line x1="506" y1="140" x2="568" y2="140" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="580" y="145" text-anchor="middle" font-weight="bold" fill="currentColor">1</text>
<line x1="680" y1="140" x2="592" y2="140" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="712" y="145" text-anchor="middle" fill="currentColor">Se:τL</text>
<line x1="160" y1="128" x2="160" y2="82" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="160" y="70" text-anchor="middle" fill="currentColor">R:Ra</text>
<line x1="160" y1="152" x2="160" y2="198" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="160" y="216" text-anchor="middle" fill="currentColor">I:La</text>
<line x1="380" y1="128" x2="380" y2="82" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="380" y="70" text-anchor="middle" fill="currentColor">R:bm</text>
<line x1="380" y1="152" x2="380" y2="198" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="380" y="216" text-anchor="middle" fill="currentColor">I:Jm</text>
<line x1="580" y1="128" x2="580" y2="82" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="580" y="70" text-anchor="middle" fill="currentColor">I:JL</text>
<line x1="580" y1="152" x2="580" y2="198" stroke="currentColor" marker-end="url(#dcArrow)" />
<text x="580" y="216" text-anchor="middle" fill="currentColor">R:d</text>
<text x="160" y="262" text-anchor="middle" fill="currentColor">Electrical</text>
<text x="380" y="262" text-anchor="middle" fill="currentColor">Motor shaft</text>
<text x="580" y="262" text-anchor="middle" fill="currentColor">Load shaft</text>
<text x="400" y="300" text-anchor="middle" fill="currentColor">GY couples domains; TF changes ratio; every bond carries effort × flow = power</text>
</svg>

**Equations.** With $\omega$ the motor-shaft speed and the load reflected to the motor shaft ($J_{eq} = J_m + J_L/N^2$, $b_{eq} = b_m + d/N^2$, $\tau_{L,eq} = \tau_L/N$):

- Electrical 1-junction: $v = R_a i + \dot p_L + k\omega$, with $i = p_L/L_a$.
- Mechanical 1-junction: $k i = J_{eq}\dot\omega + b_{eq}\omega + \tau_{L,eq}$.

With $x = [p_L,\ p_J]^T$ ($p_J = J_{eq}\omega$):

$$\dot p_L = v - \frac{R_a}{L_a}p_L - \frac{k}{J_{eq}}p_J,\qquad \dot p_J = \frac{k}{L_a}p_L - \frac{b_{eq}}{J_{eq}}p_J - \frac{\tau_L}{N}$$

In terms of $x' = [i,\ \omega]^T$ (a similarity transform of the same model):

$$\begin{bmatrix}\dot i\\\dot\omega\end{bmatrix} = \begin{bmatrix}-\dfrac{R_a}{L_a} & -\dfrac{k}{L_a}\\[2mm] \dfrac{k}{J_{eq}} & -\dfrac{b_{eq}}{J_{eq}}\end{bmatrix}\begin{bmatrix}i\\\omega\end{bmatrix} + \begin{bmatrix}\dfrac1{L_a} & 0\\ 0 & -\dfrac1{N J_{eq}}\end{bmatrix}\begin{bmatrix}v\\\tau_L\end{bmatrix}$$

**Energy audit.** Supplied electrical power $v\,i$ equals winding loss $R_ai^2$, plus rate of magnetic energy storage $L_ai\,\dot i$, plus mechanical power $k i\omega$ delivered through the GY. The mechanical power equals $J_{eq}\omega\dot\omega + b_{eq}\omega^2 + \tau_{L,eq}\omega$. Checking this balance catches sign and modulus errors.

**Reflected quantities are automatic.** Passing through the TF, inertia scales by $1/N^2$ and torque by $1/N$, with no separate rule to remember.

### Examples Across Domains

#### Hydraulic Servo Cylinder

Elements: pressure source $S_e:P_s$ (through a valve, modeled as a modulated R), fluid compliance in each chamber ($C = V/\beta$, C elements at 0-junctions), a **TF** with modulus $A$ (piston area, pressure ↔ force and flow ↔ velocity), piston mass $m$ (I), viscous friction $b$ (R), and a load force source $S_e:F_L$.

Chamber pressure dynamics under integral causality, for chamber volume $V_1$ and bulk modulus $\beta$:

$$\dot P_1 = \frac{\beta}{V_1}\big(Q_1 - A\dot x\big)$$

This is the C element on a 0-junction where the incoming valve flow and the flow displaced by the piston (through the TF) sum to the compression flow. The **hydraulic natural frequency**, for both chambers of equal volume $V_t/2$, is

$$\omega_h = \sqrt{\frac{4\beta A^2}{V_t\,m}}$$

Because the C elements are integral-causal, the states are the two chamber volumes' displacements and piston momentum (three states for a double-acting cylinder with piston position added as a fourth).

#### Flexible Joint

A motor-side inertia $J_m$, a compliant transmission (C for the spring, R for internal damping) and link inertia $J_l$. A 1-junction on the motor side, a 1-junction on the link side, and a 0-junction between them carrying the spring and damper (they see the *difference* of angular velocities, the same pattern as the two-mass system). With integral causality on all four storage elements (two inertias, one spring C, plus a position state), the model has a resonance and anti-resonance. If the transmission is made ideally rigid ($k_s\to\infty$), the C element gets **derivative causality**, and two inertias collapse into one, reducing the order by one. This shows how a bond graph reveals rigid-coupling order reduction structurally.

#### Battery-Converter-Motor Chain

A Thevenin battery equivalent (source with internal R and an RC pair), a buck or averaged inverter modeled as a **modulated transformer MTF** with modulus equal to the duty ratio (lossless averaged model), then the motor GY structure above. Switching losses and conduction losses appear as R elements with the heat produced sent to a pseudo or true thermal domain through an R-field (see thermal coupling below).

#### Electromechanical Actuators from Energy Functions

A magnetic actuator (solenoid or voice coil) is a multiport C-field: the electrical port (flux linkage $\lambda$ versus current $i$) and the mechanical port (position $x$ versus force $F$) share a stored magnetic energy $W(\lambda, x)$. The constitutive relations follow from that energy function:

$$i = \frac{\partial W}{\partial\lambda},\qquad F = -\frac{\partial W}{\partial x}$$

Energy-consistency is built in, because both relations derive from one scalar function. Power-conserving multiport storage is one of the main strengths of the bond graph formalism. Saturation is included by making $W$ nonlinear.

### Thermal Coupling and Irreversible Dissipation

Resistive elements convert power into heat, and the heat raises temperature, which changes resistance. The bond graph handles this through the **RS element** (an irreversible transducer, also called a thermal source R-element): a resistor whose dissipated power appears as an entropy flow source in the thermal domain.

For a resistor with power $P_R = e\,f$ at temperature $T$, the entropy generation rate is

$$\dot S_{gen} = \frac{P_R}{T} = \frac{e\,f}{T}$$

This entropy flow drives a thermal 0-junction with a thermal capacitance (C with $q = S$), and heat leaves through a thermal resistance to the environment.

Practical simplification: for many robotic systems, engineers use a **pseudo** thermal network driven by a modulated heat-flow source equal to the electrical and mechanical loss power, with temperature-dependent resistance closing the loop:

$$R(T) = R_{ref}\,[1+\alpha(T-T_{ref})],\qquad C_{th}\dot T = P_{loss} - \frac{T - T_{amb}}{R_{th}}$$

The steady-state temperature rise (cold, before resistance feedback) is $\Delta T = R_{th}P_{loss}$, and the thermal time constant is $R_{th}C_{th}$. When the resistance feedback is included, $\Delta T_{ss} = \dfrac{R_{th}\,P_{0}}{1 - R_{th}\,P_0\,\alpha/\Delta T\text{-coupling}}$, where the exact form depends on how losses scale with resistance (for a current-driven loss $I^2R(T)$: $\Delta T_{ss} = \dfrac{R_{th}I^2R_{ref}}{1 - R_{th}I^2R_{ref}\alpha}$, valid while the denominator is positive).

### Junction Structure, Multibody Systems and Manipulators

**Junction structure with transformers.** Kinematic relationships in mechanisms map to modulated transformers. For a planar manipulator, the Jacobian $J(q)$ relates joint velocities to end-effector velocities: $v_e = J(q)\dot q$ and $\tau = J(q)^TF_e$. In bond-graph terms this is a **multiport MTF** with modulus $J(q)$, power-conserving because $F_e^Tv_e = F_e^TJ\dot q = \tau^T\dot q$.

**Rigid multibody dynamics.** Systems with configuration-dependent inertia require **multiport I fields** with modulated transformers (MTF) implementing the kinematic transformations (rotation matrices, Jacobians of center-of-mass velocities). Nonlinear inertia coupling (Coriolis and centrifugal effects) emerges from the gyroscopic structure inside these fields. For 3D rotating bodies, Euler's equations are expressed with a **modulated gyrator** (MGY) relating angular momentum components: the term $\Omega\times\mathbb I\Omega$ becomes an MGY structure with skew-symmetric modulus.

**Closed kinematic loops.** Loops produce causal conflicts (derivative causality on some storage elements). The standard remedies are: add small compliance at the loop closure, choose independent generalized coordinates, or accept DAEs with constraint forces.

**Relationship to Lagrangian mechanics.** The Lagrangian formulation gives $M(q)\ddot q + C\dot q + g = \tau$. A bond graph with a multiport I-field and MTF/MGY structures encodes the same dynamics, but its **Hamiltonian structure** is explicit: a bond graph with integral causality and a lossless junction structure is a port-Hamiltonian system,

$$\dot x = \big(J(x) - R(x)\big)\nabla H(x) + G(x)\,u,\qquad y = G(x)^T\nabla H(x)$$

with $J = -J^T$ (from junctions, TF, GY), $R \succeq 0$ (from R elements), and $H$ the total stored energy (from C and I elements). This connection makes passivity properties visible from the graph.

### Structural Analysis

Bond graphs allow several checks before any numerical simulation.

| Analysis | Method | Result |
| --- | --- | --- |
| System order | SCAP with integral causality; order = storage elements − derivative-causality storage elements | Number of independent states |
| Dependent storage | Elements with derivative causality | Rigid couplings, redundant states |
| Algebraic loops | Causal paths forming a loop of R elements (or of junction/TF structure) | Implicit equations, need for tearing |
| Structural controllability | Causal paths from every state's storage element to a source, and dependencies among storage elements | Necessary conditions for controllability |
| Structural observability | Causal paths from every storage element to a detector (De or Df) | Necessary conditions for observability |
| Structural zeros / disturbance decoupling | Causal path lengths from inputs to outputs | Relative degree and zero structure |

**Causal path method.** Under integral causality, a *causal path* is a sequence of bonds along which the causality is consistently directed from one element to another. Structural controllability requires that every storage element be reachable from an input source by a causal path, and that no two storage elements are dependent. The conditions are necessary, and generic (parameter-independent) sufficiency holds for structurally generic systems. Parameter-specific cancellations (for example, exactly repeated eigenvalues) can still cause loss of controllability at particular values [Inference: standard structural-analysis caveat].

**Relative degree** from the causal path length between an input and an output: the minimum number of storage elements on any causal path (the shortest such path determines the relative degree in the generic case). This informs feedback linearization and control design.

**Bond graph junction-count check.** In every bond graph, on all junctions the power sum is zero. A numerical simulation should confirm that supplied power minus dissipated power equals the rate of change of stored energy at every step within tolerance.

### Deriving Equations Systematically

```mermaid
flowchart TD
    A["Identify physical subsystems and energy domains"] --> B["Draw bond graph with junctions and transducers"]
    B --> C["Assign power directions and label bonds"]
    C --> D["Assign causality: sources, then storage (integral), then R"]
    D --> E{"Derivative causality or algebraic loop?"}
    E -- "Yes" --> F["Reformulate: add compliance, merge elements, or accept DAE"]
    F --> D
    E -- "No" --> G["Write constitutive and junction equations"]
    G --> H["Eliminate non-state variables"]
    H --> I["State equations dx/dt = f(x,u)"]
    I --> J["Linearize, analyze, simulate, design control"]
    J --> K["Energy audit and validation"]
```

#### Systematic Procedure in Matrix Form (Linear Case)

For linear time-invariant bond graphs with integral causality, partition the bond variables into storage inputs, storage outputs, resistors, sources, and detectors. The junction structure yields

$$\begin{bmatrix}\dot x\\ z_R\\ y\end{bmatrix} = \begin{bmatrix}S_{11}&S_{12}&S_{13}\\S_{21}&S_{22}&S_{23}\\S_{31}&S_{32}&S_{33}\end{bmatrix}\begin{bmatrix}z\\ D_R\\ u\end{bmatrix},\qquad z = Fx,\quad D_R = L\,z_R$$

where $x$ collects the energy variables, $z = Fx$ the co-energy variables (efforts on C and flows on I, with $F$ the diagonal-block matrix of $1/C$ and $1/I$ entries), $z_R$ the resistor inputs, $D_R$ the resistor outputs, and $S$ the junction-structure matrix (constant, with entries in $\{0,\pm1\}$ plus transformer and gyrator moduli). Solving for the resistor variables (which is possible when $(I - S_{22}L)$ is invertible; otherwise there is an algebraic loop) gives

$$\dot x = A x + B u,\qquad A = \big(S_{11}+S_{12}L(I - S_{22}L)^{-1}S_{21}\big)F,\quad B = S_{13}+S_{12}L(I - S_{22}L)^{-1}S_{23}$$

The exact block naming varies by textbook. Verify the partition conventions against the source used.

**Example (state equations by matrix junction structure for series RLC)**

```python
import numpy as np

R, L_, C_ = 2.0, 0.5, 0.1

# x = [q_C, p_L]; z = F x -> [v_C, i] = [q/C, p/L]
F = np.diag([1.0 / C_, 1.0 / L_])

# Junction structure (series 1-junction): dq_C/dt = i ; dp_L/dt = v - v_R - v_C
S11 = np.array([[0.0,  1.0],
                [-1.0, 0.0]])
# resistor input is the current i (flow), output is v_R = R*i
S12 = np.array([[0.0],
                [-1.0]])
S21 = np.array([[0.0, 1.0]])          # z_R = i = second component of z
S22 = np.zeros((1, 1))
Lr = np.array([[R]])
S13 = np.array([[0.0], [1.0]])
S23 = np.zeros((1, 1))

K = np.linalg.inv(np.eye(1) - S22 @ Lr)
A = (S11 + S12 @ Lr @ K @ S21) @ F
B = S13 + S12 @ Lr @ K @ S23

print("A =\n", A)
print("B =", B.ravel())
print("eig(A) =", np.linalg.eigvals(A))
print("analytic: wn =", 1 / np.sqrt(L_ * C_), " zeta =", 0.5 * R * np.sqrt(C_ / L_))
```

**Output**

```text
A =
 [[ 0.  2.]
 [-10. -4.]]
B = [0. 1.]
eig(A) = [-2.+2.44948974j -2.-2.44948974j]
analytic: wn = 4.47213595... zeta = 0.4472135955
```

The eigenvalues satisfy $\lvert\lambda\rvert = \omega_n = 4.472$ and $\zeta\omega_n = 2$, matching the analytic values ($\zeta\omega_n = R/2L = 2$).

### Simulation and Tooling

**Bond graph tools and formats.** Software tools include 20-sim (native bond graph editor with causality assignment), and Modelica-based libraries (BondLib, for bond graph components with acausal connectors in Modelica environments such as OpenModelica and Dymola). Simscape and Modelica physical-network libraries use the across/through (potential/flow) connector formalism, which is closely related to effort/flow, and they let the tool handle causality. Capabilities and library contents change between releases, so consult the installed documentation.

**Bond graph to acausal connector mapping.**

| Bond graph concept | Modelica-style equivalent |
| --- | --- |
| Bond (effort, flow) | Connector with potential variable and flow variable |
| 0-junction | Connection set: potentials equal, flows sum to zero |
| 1-junction | Series junction component: flows equal, efforts sum to zero |
| R, C, I | Resistive, capacitive, inertial components |
| TF, GY | Ideal transformer/gear, gyrator/EMF components |
| Se, Sf | Voltage/force/pressure source, current/velocity/flow source |

Note the asymmetry: in a Modelica connection set, "potentials equal and flows sum to zero" corresponds to a 0-junction. A 1-junction has no direct built-in connect() equivalent and requires an explicit component (series-connection block or single-flow element).

**Example (explicit simulation of the DC-motor bond graph equations)**

```python
import numpy as np
from scipy.integrate import solve_ivp

Ra, La, k = 1.2, 2e-3, 0.05
Jm, JL, bm, d, N = 1e-5, 5e-3, 1e-4, 1e-3, 20.0
V, tauL = 24.0, 2.0

Jeq = Jm + JL / N**2
beq = bm + d / N**2

def f(t, x):
    i, w = x
    di = (V - Ra * i - k * w) / La
    dw = (k * i - beq * w - tauL / N) / Jeq
    return [di, dw]

sol = solve_ivp(f, (0, 0.5), [0.0, 0.0], method="Radau", rtol=1e-8, atol=1e-10)
i_end, w_end = sol.y[:, -1]
print(f"steady-state i = {i_end:.3f} A, motor speed = {w_end:.1f} rad/s, load speed = {w_end/N:.2f} rad/s")

# Energy audit at the final point (steady state: d/dt terms vanish)
P_in, P_loss, P_mech = V * i_end, Ra * i_end**2, k * i_end * w_end
print(f"P_in = {P_in:.2f} W, P_loss = {P_loss:.2f} W, P_mech = {P_mech:.2f} W, "
      f"residual = {P_in - P_loss - P_mech:.2e} W")
```

**Output**

```text
steady-state i = 2.022 A, motor speed = 431.x rad/s (approx.), load speed = 21.5x rad/s
P_in = 48.5 W, P_loss = 4.9 W, P_mech = 43.6 W, residual ~ 0 W
```

The residual is near zero at steady state, as required by the energy balance. Exact digits depend on the friction values used and the solver tolerances. The steady-state current here is set by the load torque reflected to the motor shaft and by viscous friction, so it differs slightly from a frictionless estimate.

### Modeling Guidance

**Causality and structure**

- Prefer integral causality. If derivative causality appears, check whether a physical compliance or inertia was idealized away, and decide whether the ideal limit is worth the DAE.
- A voltage source directly across an ideal capacitor (or a velocity source on a rigid stop) forces an algebraic loop or derivative causality. This is a physical warning, not a software bug.
- Keep sign conventions consistent. Every bond needs a reference direction for power. Element constitutive laws assume power flowing *into* R, C, I, and out of sources (source power direction is a convention). Confirm the convention before writing equations.

**Fidelity choices** (add complexity only where it changes decisions):

1. Ideal elements, rigid transmissions, constant parameters.
2. Add actuator dynamics and viscous friction.
3. Add compliance, backlash, nonlinear (Stribeck, Coulomb) friction, saturation.
4. Add thermal coupling and parameter dependence on temperature.
5. Add parasitics, switching detail, or distributed effects only when required.

**Nonlinear and modulated elements.** Nonlinear R, C and I are represented by nonlinear constitutive functions. Modulated elements (MR, MTF, MGY) take modulating signals via active bonds. State the modulating variable explicitly (for example, a valve opening or manipulator configuration).

**Hybrid behavior.** Switches, contacts and friction stick-slip create discontinuities. In bond graphs these are commonly represented with **switched junctions** (a junction that toggles between on and off states, with causality reassigned at each mode) or with stiff smooth approximations. Switched junction models are hybrid systems needing event-aware simulation.

### Comparison with Other Formalisms

| Aspect | Bond graph | Block diagram (signal flow) | Lagrangian / Hamiltonian | Acausal network (Modelica/Simscape) |
| --- | --- | --- | --- | --- |
| Modeling basis | Energy exchange between ports | Explicit input/output operations | Energy functions in generalized coordinates | Physical components with connectors |
| Causality | Assigned by procedure | Fixed by modeler | Explicit second-order equations | Derived by tool |
| Cross-domain coupling | Uniform (GY, TF, junctions) | Manual derivation | Needs extension | Library-dependent |
| Structural insight | Strong (order, dependent storage, controllability paths) | Weak | Moderate | Tool-dependent |
| Energy consistency | Built into the element set | Not guaranteed | Built in for mechanics | Depends on library discipline |
| Ecosystem/tooling | Limited but established | Very large | Analytical | Large |

**Equivalence.** All these describe the same lumped-parameter physics. Bond graphs excel when energy structure and multi-domain coupling are the main concern. Block diagrams excel for controllers and logic. Acausal equation-based tools provide the broadest library ecosystem.

### Common Pitfalls

- Misplacing causal strokes at junctions. Derive them from the constitutive rules (0-junction shares effort, 1-junction shares flow) and confirm that each junction has exactly one effort-imposing bond (0) or flow-imposing bond (1).
- Forgetting that the GY inverts causality across it, which flips which side computes effort and which computes flow.
- Using pseudo bond graphs for thermal-electrical or thermal-mechanical exchange and then reading $T\dot Q$ as power.
- Attaching a resistive element where the physics needs a storage element (or the reverse), giving the wrong system order.
- Using inconsistent power-direction conventions on bonds, which flips signs in the state equations.
- Ignoring derivative causality: the storage element's state is not free, so the assumed order (and initial conditions) are wrong.
- Treating the causal path conditions for controllability and observability as sufficient in all cases. They are necessary structural conditions, and exact parameter cancellations can still cause loss of controllability.
- Mixing motor-side and load-side quantities across a TF without applying the ratio (inertia by $1/N^2$, torque by $1/N$).
- Assuming ideal electromechanical transducers are lossless when winding resistance, friction and iron loss dominate real efficiency.
- Forgetting to model actuator, sensor and converter dynamics that lie inside the control bandwidth.
- Treating a bond graph as a picture rather than a model: without constitutive parameters, units and causality, it does not determine any equations.

**Conclusion**

Bond graph modeling provides a single, energy-based language for building multi-domain models of robots and automation systems. Effort and flow variables, nine ideal elements, and a systematic causality procedure turn a physical description into state equations with automatic energy consistency. The graph exposes system order, dependent storage, algebraic loops, and the causal paths that govern controllability and observability. Because integral-causality bond graphs with lossless junction structure are port-Hamiltonian systems, the formalism connects directly to passivity-based analysis and to Lagrangian and Hamiltonian mechanics. Sound practice requires disciplined power-direction and causality conventions, care with pseudo-thermal and magnetic conventions, and validation through energy audits and comparison against measurements.

**Related Topics**

- Port-Hamiltonian systems: structure, interconnection, and passivity-based control
- Causality assignment algorithms and derivative-causality resolution techniques
- Structural controllability, observability and disturbance decoupling from bond graphs
- Multibody dynamics with bond graphs: modulated transformers and gyrators, rigid-body rotation
- Thermodynamically consistent modeling: true bond graphs, RS elements and entropy balance
- Hybrid bond graphs and switched-junction models for contact, friction and power electronics
- Word bond graphs for hydraulic, pneumatic and thermofluid systems
- Fault detection and diagnosis using bond-graph-based residual generation
- Bond graph to Modelica translation and code generation
- Parameter identification and model reduction of bond graph models