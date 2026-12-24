## Rotor Balancing and Dynamic Stability


### Overview

Rotor balancing is the process of correcting the mass distribution of a rotating body so that its geometric axis and its principal inertia axis coincide, thereby minimizing centrifugal forces transmitted to bearings and supports. Dynamic stability refers to the rotor-bearing system's capacity to resist self-excited vibrations that grow without bound under certain operating conditions. Both topics are central to rotating machinery design because unbalance is the most common source of vibration, while instability mechanisms (whirl, whip) can cause catastrophic failure even in a perfectly balanced rotor.

### Sources and Classification of Unbalance

**Key Points**

- Unbalance arises from non-uniform mass distribution about the rotation axis: manufacturing tolerances, material inhomogeneity, thermal distortion, erosion, or deposit buildup.
- Unbalance is classified by how the mass eccentricity is distributed along the rotor axial length.

**Static Unbalance**

The principal inertia axis is displaced parallel to the geometric (shaft) axis. A single correction mass in one plane can eliminate it. This condition can be detected with the rotor at rest, as the heavy point rotates to the bottom under gravity (hence "static").

$$U_s = m \cdot e$$

where $m$ is unbalance mass and $e$ is its eccentricity from the shaft axis.

**Couple Unbalance**

Two equal unbalance masses exist in different axial planes, 180° apart in phase, producing a pure moment with no net radial force at the center of gravity. This cannot be detected statically; the rotor shows no preferred rest position.

**Dynamic (Quasi-Static) Unbalance**

The general case: the principal inertia axis is both displaced from and inclined to the geometric axis. This is a combination of static and couple unbalance and is the condition found in most real rotors. Correction requires masses in at least two planes.

```mermaid
flowchart TD
    A[Unbalance Types] --> B[Static Unbalance]
    A --> C[Couple Unbalance]
    A --> D[Dynamic Unbalance]
    B --> B1["Single-plane correction<br/>Principal axis parallel-offset"]
    C --> C1["Two-plane, 180 deg phase<br/>Pure moment, no net force"]
    D --> D1["Two-plane correction<br/>Combination of static + couple"]
```

### Balancing Theory

**Rotor Classification: Rigid vs. Flexible**

A rotor is classified relative to its operating speed range and the location of critical speeds.

- **Rigid rotor**: operates well below its first bending critical speed (typically below 50–70% of first critical). The rotor's elastic deformation under unbalance load is negligible; unbalance correction in two arbitrarily chosen planes suffices to balance the rotor at all speeds within this range.
- **Flexible rotor**: operates at or above a speed where shaft bending becomes significant relative to rigid-body motion, often near or above the first bending critical speed. Because the mode shape changes with speed, a rotor balanced as rigid can still exhibit large residual vibration at higher-order modes.

**Rigid Rotor Balancing — Two-Plane Method**

For a rigid rotor, unbalance is fully characterized by two vectors resolved in two correction planes (typically near the bearings). The general procedure using the influence coefficient method:

1. Run the rotor and record the baseline (original) vibration vector $V_0$ (amplitude and phase) at each measurement plane, using a vibration transducer and a phase reference (keyphasor/tachometer).
2. Add a known trial mass $m_{t1}$ at a known angular location in plane 1; run again and record $V_1$.
3. Remove the trial mass, add a trial mass $m_{t2}$ in plane 2; run again and record $V_2$.
4. Compute influence coefficients:

$$\alpha_{11} = \frac{V_1 - V_0}{m_{t1}}, \quad \alpha_{21} = \frac{V_2 - V_0}{m_{t1}}$$

(and analogous terms for plane 2 trial runs), where all quantities are complex numbers (amplitude ∠ phase).

5. Solve the resulting complex linear system for the correction masses:

$$\begin{bmatrix} V_0 \\ V_0' \end{bmatrix} = \begin{bmatrix} \alpha_{11} & \alpha_{12} \\ \alpha_{21} & \alpha_{22} \end{bmatrix} \begin{bmatrix} m_{c1} \\ m_{c2} \end{bmatrix}$$

Solving for $[m_{c1}, m_{c2}]^T = -[\alpha]^{-1}[V_0, V_0']^T$ gives the complex correction mass vectors (magnitude and angular position) to apply in each plane.

**Single-Plane Method (Static Balancing)**

For narrow rotors (disk-like, axial width small relative to diameter), a single correction plane suffices:

$$m_c = -\frac{V_0}{\alpha}, \quad \alpha = \frac{V_1 - V_0}{m_t}$$

**Flexible Rotor Balancing — Modal Balancing**

When a rotor must pass through or operate near/above bending critical speeds, two-plane rigid balancing is insufficient because higher mode shapes (bow, S-shape, etc.) contribute independent unbalance distributions. Modal balancing addresses each mode individually:

- Balancing masses are distributed to cancel the modal unbalance component of a specific mode without exciting other modes (orthogonality condition relative to other mode shapes).
- Requires measurement at multiple axial locations (proximity probes along the shaft) and often multiple correction planes per mode (three or more planes for the first bending mode, more for higher modes).
- The **N+2 rule** is a common practical guideline: to balance a rotor through its $N$-th critical speed, a minimum of $N+2$ correction planes are generally needed, distributed to independently address rigid-body (2 planes) and each bending mode (1 additional plane per mode) unbalance.

An alternative unified approach is the **Influence Coefficient Method extended to multi-speed, multi-plane** data: vibration data are collected at multiple speeds (including near each critical) and multiple probe locations, and a least-squares solution finds correction masses in several planes that minimize a weighted vibration index across the whole speed range. This has largely superseded classical modal balancing in industrial practice because it does not require explicit mode shape computation.

### Balance Quality Grades (ISO 21940-11, formerly ISO 1940-1)

Balance quality is specified using the grade $G$, defined as the product of the permissible residual specific unbalance and the maximum service angular speed:

$$G = e_{per} \cdot \omega$$

where $e_{per}$ is the permissible eccentricity of the center of mass (mm) and $\omega$ is angular speed (rad/s), giving $G$ in mm/s.

| Grade | Typical Application |
| --- | --- |
| G 0.4 | Precision spindles, gyroscopes |
| G 1 | Grinding machine drives |
| G 2.5 | Gas/steam turbines, machine-tool drives, medium/large electric armatures |
| G 6.3 | Fans, general machinery, pump impellers |
| G 16 | Drive shafts with special requirements |
| G 40 | Wheels, crankshaft drives, agricultural machinery |
| G 250 | Crankshaft drives of rigidly mounted slow diesel engines |

The permissible residual unbalance per correction plane is then derived from $G$, rotor mass, and service speed. [Inference] Exact numeric divisions between rigid and flexible correction planes for a given $G$ depend on rotor geometry and are typically read from standard nomograms in the full ISO document rather than computed from a single closed-form expression.

### Balancing Machines

- **Soft-bearing balancing machines**: support the rotor on flexible supports with natural frequency well below rotor speed, so the rotor essentially spins freely about its own principal axis; measured support motion is proportional to unbalance and largely independent of rotor's own dynamics. Requires calibration per rotor configuration.
- **Hard-bearing balancing machines**: support the rotor on relatively rigid supports (support natural frequency well above balancing speed), measuring the reaction forces directly with load cells; permits calculation of unbalance without a separate calibration run per job, but requires accurate machine calibration constants.
- **In-situ (field) balancing**: performed with the rotor installed in its own bearings and casing, using the influence-coefficient trial-weight method described above, since it captures the actual system dynamics (bearing stiffness, foundation compliance) rather than idealized machine conditions.

### Dynamic Stability of Rotor-Bearing Systems

**Whirl and Whip Phenomena**

**Key Points**

- **Synchronous whirl** is forced vibration at rotational speed caused by unbalance; it is not a stability problem per se but a forced response.
- **Subsynchronous whirl** (oil whirl) and **whip** are self-excited instabilities driven by internal energy sources (typically fluid-film bearing or seal forces) rather than external unbalance forcing.

**Oil Whirl**

In hydrodynamic journal bearings, the oil film generates a circumferential flow that drags the shaft center into an orbital, precessional motion at approximately 0.42–0.48 times shaft rotational speed (roughly half-speed). This arises because the average oil film velocity around the bearing is about half the journal surface speed, and any perturbation is convected around the bearing at this fraction of shaft speed. Oil whirl is generally stable in amplitude at low-to-moderate speeds — the whirl amplitude is bounded by bearing clearance — but grows with speed.

**Oil Whip**

As shaft speed increases, if the whirl frequency (nominally ~0.5× running speed) approaches the rotor's first bending natural frequency, the whirl "locks onto" that natural frequency rather than continuing to track half of running speed. At this point, the vibration becomes a resonant, self-sustained large-amplitude orbit — oil whip — which does not disappear as speed increases further and can rapidly lead to bearing or seal destruction. [Inference] The exact threshold speed at which whirl transitions to whip is system-specific and depends on bearing design, clearance, and support stiffness; it is generally identified via a Campbell diagram or rotordynamic stability analysis rather than a universal formula.

```mermaid
flowchart LR
    A["Shaft Speed increases"] --> B["Oil Whirl<br/>freq approx 0.5x speed"]
    B --> C{"Whirl freq approaches<br/>first bending natural freq?"}
    C -->|No| B
    C -->|Yes| D["Oil Whip<br/>locked to natural freq"]
    D --> E["Large sustained orbit<br/>risk of bearing/seal failure"]
```

**Stability Analysis: Eigenvalue Approach**

The equations of motion for a rotor-bearing system in a rotating reference or fixed reference with bearing stiffness $[K]$ and damping $[C]$ matrices (which may be asymmetric and speed-dependent for fluid-film bearings) are written as:

$$[M]\{\ddot{x}\} + [C(\omega)]\{\dot{x}\} + [K(\omega)]\{x\} = \{F(t)\}$$

Assuming a solution of the form $\{x\} = \{X\}e^{st}$, the characteristic equation is solved for eigenvalues $s = \sigma \pm i\omega_d$:

- If the real part $\sigma$ of every eigenvalue is negative, the system is stable (perturbations decay).
- If any $\sigma > 0$, the system is unstable (perturbations grow — this is the onset of whip/instability).
- The **logarithmic decrement** $\delta = -2\pi\sigma/\omega_d$ is commonly used as a design margin metric; industry practice (e.g., API 617/684) typically requires a minimum positive log decrement (often ≥ 0.1, with more conservative targets for critical machinery) at the maximum continuous operating speed to ensure adequate stability margin. [Inference] Specific acceptance thresholds vary by standard revision and machine class and should be confirmed against the applicable current API/ISO specification for a given project.

**Other Self-Excited Instability Mechanisms**

- **Internal (rotating) damping / hysteretic whirl**: friction or material hysteresis in shrink-fit joints, keyways, or built-up rotors introduces a rotating damping force that becomes destabilizing above the first critical speed, since rotating damping only dissipates energy relative to the rotating frame and can add energy in the fixed frame above resonance.
- **Aerodynamic cross-coupling**: in turbines and compressors, non-uniform tip clearances or seal leakage generate a tangential force component perpendicular to the rotor's radial displacement (the "Alford force" / labyrinth seal cross-coupling), which acts like a negative damping term and can destabilize the rotor, especially in high-pressure, high-power-density turbomachinery.
- **Dry friction whip**: rotor-to-stator rubbing under dry (no-lubricant) contact can induce a self-excited backward or forward whirl driven by friction forces at the contact point.
- **Hydrodynamic bearing instability (general)**: beyond oil whirl/whip, any fluid-film bearing or annular seal exhibits speed-dependent cross-coupled stiffness terms ($K_{xy}, K_{yx}$) that, if asymmetric ($K_{xy} \neq -K_{yx}$), inject net energy into whirl motion.

### Campbell Diagram and Stability Margin

A Campbell diagram plots natural frequencies (and whirl frequencies) against rotor speed, with the synchronous excitation line ($1\times$ speed) overlaid. Critical speeds occur where the synchronous line intersects a natural frequency curve. For stability assessment, the diagram is extended to show the **onset speed of instability (OSI)** — the speed at which a subsynchronous mode's damping crosses zero — which must lie safely above the maximum continuous operating speed with adequate margin.

```mermaid
flowchart TD
    subgraph Campbell_Diagram_svg_diagram["Campbell Diagram Concept (svg_diagram)"]
    A["X-axis: Rotor Speed"] --- B["Y-axis: Frequency"]
    C["1x Synchronous Line"] -.intersects.-> D["Natural Frequency Curves = Critical Speeds"]
    E["Subsynchronous Mode Curve"] -.crosses zero damping at.-> F["Onset Speed of Instability (OSI)"]
    end
```

### Practical Stabilization Measures

**Bearing and Seal Design**

- Tilting-pad journal bearings: each pad pivots freely, eliminating cross-coupled stiffness terms between pads (each pad's reaction force acts nearly radially), which largely eliminates oil whirl/whip tendency compared to plain cylindrical or multi-lobe bearings.
- Increased bearing preload or reduced clearance: raises the effective stiffness asymmetry needed for instability, raising OSI.
- Damper seals / honeycomb seals: designed to add direct damping while minimizing destabilizing cross-coupled stiffness in labyrinth seal locations.
- Squeeze-film dampers: an oil-filled annular clearance around a non-rotating outer race provides supplemental damping without adding steady-state stiffness contribution from journal rotation, decoupling damping from the whirl-inducing rotational drag mechanism.

**Rotor Design**

- Minimizing shrink-fit and built-up joint friction sources, or using positive mechanical locking (keys, pins) to reduce reliance on friction alone, mitigates internal-damping-driven instability.
- Increasing rotor stiffness or optimizing mass distribution to raise the first bending critical speed further above the maximum operating speed, if operating as a rigid rotor is the design intent.

**Operational**

- Avoiding sustained operation near or above the onset of instability speed.
- Monitoring subsynchronous vibration components (via spectral/order analysis) as an early warning indicator, since amplitude growth in the ~0.4–0.48× band signals developing whirl before it locks into whip.

### Worked Example: Two-Plane Rigid Rotor Balancing

**Example**

A rigid rotor runs at 3000 RPM. Baseline vibration at bearing 1 is measured as $V_0 = 80\,\mu m \angle 40°$. A trial mass of $5\,g$ is added at $0°$ in plane 1; the new vibration reads $V_1 = 120\,\mu m \angle 110°$.

Converting to rectangular form:

$$V_0 = 80(\cos 40° + i\sin 40°) = 61.3 + 51.4i$$



$$V_1 = 120(\cos 110° + i\sin 110°) = -41.0 + 112.8i$$

Influence coefficient:

$$\alpha = \frac{V_1 - V_0}{m_t} = \frac{(-41.0 - 61.3) + i(112.8 - 51.4)}{5} = \frac{-102.3 + 61.4i}{5} = -20.5 + 12.3i$$

Converting $\alpha$ to polar: magnitude $\approx 23.9\,\mu m/g$, phase $\approx 149°$.

Required correction mass:

$$m_c = -\frac{V_0}{\alpha}$$

Magnitude of $V_0 = 80\,\mu m$, phase $40°$; magnitude of $\alpha \approx 23.9$, phase $149°$.

$$|m_c| = \frac{80}{23.9} \approx 3.35\,g, \quad \angle m_c = 40° - 149° + 180° = 71°$$

**Output**: Add a correction mass of approximately $3.35\,g$ at an angular position of $71°$ (measured in the same reference convention as the trial mass) in plane 1. A verification run should then be performed to confirm residual vibration is within the target balance grade.

### Related Topics

- Critical speed analysis and Campbell diagram construction
- Fluid-film journal bearing stiffness and damping coefficient derivation
- API 617/684 rotordynamic stability acceptance criteria
- Squeeze-film damper design for gas turbine engines
- Torsional-lateral coupling in geared rotor trains
- Field vibration diagnostics: spectral and orbit analysis for fault identification